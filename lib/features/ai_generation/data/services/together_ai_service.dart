import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/prompt_enhancer.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/services/ai_image_service.dart';

/// Together AI görsel üretim servisi.
///
/// - FLUX.1-schnell **ÜCRETSİZ** endpoint: https://api.together.xyz/v1/images/generations
/// - API key GEREKLİ ama **signup sonrası $1 free credit** veriyor (~20-50 görsel)
/// - OpenAI-compatible `/v1/images/generations` endpoint
/// - Kalite: Pollinations'dan çok daha iyi, FLUX.1-schnell 4 step
class TogetherImageService implements AIImageService {
  final DioClient _dioClient;
  final String _apiKey;

  static const String _baseUrl = 'https://api.together.xyz/v1/images/generations';
  static const String _defaultModel = 'black-forest-labs/FLUX.1-schnell-Free';

  TogetherImageService({
    required DioClient dioClient,
    required String apiKey,
  })  : _dioClient = dioClient,
        _apiKey = apiKey;

  @override
  String get serviceId => 'together';

  @override
  Future<bool> isAvailable() async => _apiKey.isNotEmpty;

  @override
  Future<Uint8List> generateImage(GenerationRequest request) async {
    if (_apiKey.isEmpty) {
      throw const AIServiceException('Together AI API anahtarı tanımlı değil');
    }

    final prompt = PromptEnhancer.enhance(request);
    final size = _resolveSize(request.width, request.height);

    try {
      final response = await _dioClient.externalPost(
        _baseUrl,
        data: {
          'model': _defaultModel,
          'prompt': prompt,
          'width': size.$1,
          'height': size.$2,
          'steps': 4, // FLUX.1-schnell 4 step ister
          'n': 1,
          'response_format': 'b64_json', // Base64 JSON dönsün
        },
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return _extractImageBytes(response.data);
      }

      throw AIServiceException('Together AI API isteği başarısız: ${response.statusCode}');
    } on AIServiceException {
      rethrow;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError) {
        throw AIServiceException(
          'İnternet bağlantısı sorunu: ${error.message ?? 'Ağ hatası'}',
        );
      }
      final statusCode = error.response?.statusCode;
      if (statusCode != null) {
        throw _mapStatus(statusCode);
      }
      throw AIServiceException('Together AI hatası: ${error.message ?? error}');
    } catch (error) {
      throw AIServiceException('Together AI servis hatası: $error');
    }
  }

  AIServiceException _mapStatus(int? statusCode) {
    if (statusCode == 401 || statusCode == 403) {
      return const AIServiceException(
        'Together AI API anahtarı geçersiz veya yetkisiz (401/403)',
      );
    }
    if (statusCode == 429) {
      return const AIServiceException('Together AI: İstek limiti aşıldı veya kredi bitti');
    }
    if (statusCode != null && statusCode >= 500) {
      return AIServiceException(
        'Together AI sunucu hatası ($statusCode). Daha sonra tekrar deneyin.',
      );
    }
    return AIServiceException('Together AI API hatası (${statusCode ?? '-'})');
  }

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

    // Together AI 512-1024 arası, 64'ün katı
    return (_snap(width), _snap(height));
  }

  int _snap(int value) {
    final rounded = (value / 64).round() * 64;
    return rounded.clamp(512, 1024);
  }

  /// Together AI yanıtından base64 görsel çıkarır
  /// Format: { "data": [ { "b64_json": "..." } ] }
  Uint8List _extractImageBytes(dynamic responseData) {
    if (responseData is! Map) {
      throw const AIServiceException('Geçersiz API yanıtı');
    }

    final data = responseData['data'];
    if (data is List && data.isNotEmpty) {
      final first = data.first;
      if (first is Map) {
        final b64 = first['b64_json'];
        if (b64 is String && b64.isNotEmpty) {
          return _decodeBase64(b64);
        }
      }
    }

    throw const AIServiceException('API yanıtında görsel bulunamadı');
  }

  Uint8List _decodeBase64(String raw) {
    try {
      return base64Decode(raw);
    } catch (_) {
      throw const AIServiceException('Geçerli base64 görsel bulunamadı');
    }
  }
}