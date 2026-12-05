import 'dart:typed_data';

import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/nvidia_ai_service.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/pollinations_ai_service.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/services/ai_image_service.dart';

/// AI servis zinciri (fallback chain).
///
/// Önce NVIDIA dener, başarısız olursa Pollinations.ai'ye düşer.
/// Bu sayede API key yoksa veya NVIDIA down olsa bile görsel üretim çalışır.
class ChainedImageService implements AIImageService {
  final List<AIImageService> _services;

  ChainedImageService(this._services);

  @override
  String get serviceId => 'chained(${_services.map((s) => s.serviceId).join(', ')})';

  @override
  Future<bool> isAvailable() async {
    for (final service in _services) {
      if (await service.isAvailable()) return true;
    }
    return false;
  }

  @override
  Future<Uint8List> generateImage(GenerationRequest request) async {
    Exception? lastError;

    for (final service in _services) {
      try {
        // Servis kullanılabilir mi kontrol et
        if (!await service.isAvailable()) {
          continue;
        }

        return await service.generateImage(request);
      } catch (e) {
        lastError = e is Exception ? e : Exception(e.toString());
        // Sonraki servise geç
        continue;
      }
    }

    // Hiçbir servis çalışmadı
    throw lastError ?? const AIServiceException('Tüm AI servisleri başarısız oldu');
  }
}

/// ChainedImageService için factory - DI container'dan kullanılacak
class ChainedImageServiceFactory {
  static AIImageService create({
    required NvidiaImageService nvidiaService,
    required PollinationsImageService pollinationsService,
  }) {
    // NVIDIA varsa önce o, sonra Pollinations fallback
    return ChainedImageService([
      nvidiaService,
      pollinationsService,
    ]);
  }

  /// Sadece Pollinations (test/development için)
  static AIImageService createPollinationsOnly(
    PollinationsImageService pollinationsService,
  ) {
    return ChainedImageService([pollinationsService]);
  }
}