import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/prompt_enhancer.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/services/ai_image_service.dart';

/// Hugging Face Inference Providers görsel üretim servisi.
///
/// - **Ücretsiz** aylık inference kredisi (email ile signup yeterli)
/// - Model: FLUX.1-dev, FLUX.1-schnell, SDXL, SD 3.5, ve 100+ model
/// - Router endpoint: https://router.huggingface.co/v1/images/generations (OpenAI-compatible)
/// - Veya doğrudan model endpoint: https://api-inference.huggingface.co/models/{model}
/// - API key: `hf_...` token (Settings → Access Tokens)
class HuggingFaceImageService implements AIImageService {
  final DioClient _dioClient;
  final String _apiKey;
  final String _model;

  // Router endpoint (OpenAI-compatible, birden fazla model desteği)
  static const String _routerUrl = 'https://router.huggingface.co/v1/images/generations';

  // Popüler ücretsiz modeller
  static const String _defaultModel = 'black-forest-labs/FLUX.1-dev';

  HuggingFaceImageService({
    required DioClient dioClient,
    required String apiKey,
    String model = _defaultModel,
  })  : _dioClient = dioClient,
        _apiKey = apiKey,
        _model = model;

  @override
  String get serviceId => 'huggingface';

  @override
  Future<bool> isAvailable() async => _apiKey.isNotEmpty;

  @override
  Future<Uint8List> generateImage(GenerationRequest request) async {
    if (_apiKey.isEmpty) {
      throw const AIServiceException('Hugging Face API anahtarı (hf_...) tanımlı değil');
    }

    final prompt = PromptEnhancer.enhance(request);
    final size = _resolveSize(request.width, request.height);

    try {
      // Router endpoint (OpenAI-compatible)
      final response = await _dioClient.externalPost(
        _routerUrl,
        data: {
          'model': _model,
          'prompt': prompt,
          'width': size.$1,
          'height': size.$2,
          'n': 1,
          'response_format': 'b64_json',
        },
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return await _extractImageBytesRouter(response.data);
      }

      // Router başarıs olursa doğrudan model endpoint'ini dene (fallback)
      return await _tryDirectModelEndpoint(prompt, size);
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
      throw AIServiceException('Hugging Face hatası: ${error.message ?? error}');
    } catch (error) {
      throw AIServiceException('Hugging Face servis hatası: $error');
    }
  }

  /// Doğrudan model endpoint'ini dener (router down/indisponible ise)
  Future<Uint8List> _tryDirectModelEndpoint(String prompt, (int, int) size) async {
    final modelUrl = 'https://api-inference.huggingface.co/models/$_model';

    try {
      final response = await _dioClient.externalPost(
        modelUrl,
        data: {
          'inputs': prompt,
          'parameters': {
            'width': size.$1,
            'height': size.$2,
            'num_inference_steps': _model.contains('schnell') ? 4 : 25,
          },
        },
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
          'Accept': 'image/png',
        },
        // DioClient.externalPost options parametresi desteklemiyor, responseType header ile yapılır
      );

      if (response.statusCode == 200) {
        final raw = response.data;
        if (raw is Uint8List) return raw;
        if (raw is List<int>) return Uint8List.fromList(raw);
      }

      throw AIServiceException('HF doğrudan endpoint hatası: ${response.statusCode}');
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;
      if (statusCode != null) {
        throw _mapStatus(statusCode);
      }
      rethrow;
    }
  }

  AIServiceException _mapStatus(int? statusCode) {
    if (statusCode == 401 || statusCode == 403) {
      return const AIServiceException(
        'Hugging Face API anahtarı geçersiz/yetkisiz (401/403). hf_ token kontrol edin.',
      );
    }
    if (statusCode == 429) {
      return const AIServiceException('Hugging Face: Rate limit aşıldı veya aylık kredi bitti');
    }
    if (statusCode == 503) {
      return const AIServiceException('Model yükleniyor (503), biraz bekleyip tekrar deneyin');
    }
    if (statusCode != null && statusCode >= 500) {
      return AIServiceException('Hugging Face sunucu hatası ($statusCode)');
    }
    return AIServiceException('Hugging Face API hatası (${statusCode ?? '-'})');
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

    return (_snap(width), _snap(height));
  }

  int _snap(int value) {
    final rounded = (value / 64).round() * 64;
    return rounded.clamp(512, 1024);
  }

  /// Router endpoint yanıtı: { "data": [ { "b64_json": "..." } ] }
  Future<Uint8List> _extractImageBytesRouter(dynamic responseData) async {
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
        // Bazen URL döner
        final url = first['url'];
        if (url is String && url.isNotEmpty) {
          return await _downloadImage(url);
        }
      }
    }

    throw const AIServiceException('API yanıtında görsel bulunamadı');
  }

  Future<Uint8List> _downloadImage(String url) async {
    final response = await _dioClient.externalGet<List<int>>(
      url,
      responseType: ResponseType.bytes,
    );
    final raw = response.data;
    if (raw is Uint8List) return raw;
    if (raw is List<int>) return Uint8List.fromList(raw);
    throw const AIServiceException('Görsel indirilemedi');
  }

  Uint8List _decodeBase64(String raw) {
    try {
      return base64Decode(raw);
    } catch (_) {
      throw const AIServiceException('Geçerli base64 görsel bulunamadı');
    }
  }
}