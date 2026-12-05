import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/prompt_enhancer.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/services/ai_image_service.dart';

/// Pollinations.ai görsel üretim servisi (anahtarsız, yedek sağlayıcı).
///
/// Anonim (ücretsiz) kullanımın sınırları (2026-10'da ölçüldü):
/// - IP başına ~45 sn'de 1 görsel; aşılırsa 402 FREE_LIMIT döner.
/// - Çıktı ~0.6 MP'ye düşürülür (768x1344 istenince 580x1015 geldi).
/// - Sağ alta zorunlu "pollinations.ai" filigranı basılır.
/// Bu yüzden birincil değil, yedek sağlayıcı olarak kullanılır.
class PollinationsImageService implements AIImageService {
  final DioClient _dioClient;

  static const String _baseUrl = 'https://image.pollinations.ai/prompt';
  static const String _defaultModel = 'flux';

  PollinationsImageService({required DioClient dioClient})
      : _dioClient = dioClient;

  @override
  String get serviceId => 'pollinations';

  @override
  Future<bool> isAvailable() async => true; // Anahtar gerekmez

  @override
  Future<Uint8List> generateImage(GenerationRequest request) async {
    final size = _resolveSize(request.width, request.height);

    try {
      final response = await _dioClient.externalGet<List<int>>(
        buildUrl(request, size),
        responseType: ResponseType.bytes,
      );

      final raw = response.data;
      if (raw is Uint8List && raw.isNotEmpty) return raw;
      if (raw is List<int> && raw.isNotEmpty) return Uint8List.fromList(raw);

      throw const AIServiceException('Pollinations: Geçersiz yanıt formatı',
          kind: AIErrorKind.server);
    } on AIServiceException {
      rethrow;
    } on NetworkException catch (error) {
      // DioClient bağlantı/zaman aşımı hatalarını NetworkException'a çevirir.
      throw AIServiceException('İnternet bağlantısı sorunu: ${error.message}',
          kind: AIErrorKind.network);
    } on ServerException catch (error) {
      // DioClient HTTP hata kodlarını ServerException'a çevirir.
      throw mapStatus(error.statusCode);
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;
      if (statusCode != null) throw mapStatus(statusCode);
      throw AIServiceException('İnternet bağlantısı sorunu: ${error.message}',
          kind: AIErrorKind.network);
    } catch (error) {
      throw AIServiceException('Pollinations servis hatası: $error');
    }
  }

  /// İstek URL'i. Prompt ortak [PromptEnhancer] ile zenginleştirilir.
  String buildUrl(GenerationRequest request, (int, int) size) {
    final prompt = Uri.encodeComponent(PromptEnhancer.enhance(request));
    return '$_baseUrl/$prompt'
        '?width=${size.$1}&height=${size.$2}'
        '&model=$_defaultModel'
        '&seed=${request.seed}'
        '&nologo=true';
  }

  static AIServiceException mapStatus(int? statusCode) {
    if (statusCode == 402 || statusCode == 429) {
      return const AIServiceException(
        'Pollinations: Ücretsiz üretim sınırı (IP başına ~45 sn\'de 1 görsel)',
        kind: AIErrorKind.rateLimit,
      );
    }
    if (statusCode == 401 || statusCode == 403) {
      return const AIServiceException('Pollinations: Erişim reddedildi',
          kind: AIErrorKind.unavailable);
    }
    if (statusCode != null && statusCode >= 500) {
      return AIServiceException('Pollinations sunucu hatası ($statusCode)',
          kind: AIErrorKind.server);
    }
    return AIServiceException('Pollinations API hatası (${statusCode ?? '-'})',
        kind: AIErrorKind.server);
  }

  /// Dikey duvar kağıdı oranını koruyarak 64'ün katına ve 512-1024
  /// aralığına sıkıştırır.
  (int, int) _resolveSize(double reqWidth, double reqHeight) {
    final w = reqWidth > 0 ? reqWidth : 1080;
    final h = reqHeight > 0 ? reqHeight : 1920;
    final aspect = w / h;

    int width;
    int height;
    if (aspect <= 1) {
      height = 1024;
      width = (1024 * aspect).round();
    } else {
      width = 1024;
      height = (1024 / aspect).round();
    }
    return (_snap(width), _snap(height));
  }

  int _snap(int value) {
    final rounded = (value / 64).round() * 64;
    return rounded.clamp(512, 1024);
  }
}
