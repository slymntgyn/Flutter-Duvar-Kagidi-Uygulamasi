import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:senseriduvarkagidi/core/di/providers.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/daily_limit_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/generation_history_provider.dart';
import 'package:senseriduvarkagidi/features/premium/presentation/providers/premium_provider.dart';

/// Üretimin hangi aşamada olduğu (ekranda ilerleme metni için).
enum GenerationStage {
  idle,

  /// Fikir İngilizce'ye çevriliyor.
  understanding,

  /// Görsel modeli çiziyor.
  painting,
}

/// AI gorsel uretim durumu.
class AIGenerationState {
  final GenerationStage stage;
  final Uint8List? generatedImageBytes;
  final String? error;
  final AIErrorKind? errorKind;

  /// Son başarılı/başarısız istek ("Yeniden oluştur" bunu yeni seed ile tekrarlar).
  final GenerationRequest? lastRequest;

  const AIGenerationState({
    this.stage = GenerationStage.idle,
    this.generatedImageBytes,
    this.error,
    this.errorKind,
    this.lastRequest,
  });

  bool get isGenerating => stage != GenerationStage.idle;
}

/// AI gorsel uretim provider'i.
final aiGenerationProvider =
    StateNotifierProvider<AIGenerationNotifier, AIGenerationState>(
        (ref) => AIGenerationNotifier(ref));

class AIGenerationNotifier extends StateNotifier<AIGenerationState> {
  final Ref _ref;

  AIGenerationNotifier(this._ref) : super(const AIGenerationState());

  Future<void> generate(GenerationRequest request) async {
    state = AIGenerationState(
      stage: GenerationStage.understanding,
      lastRequest: request,
    );

    try {
      final englishPrompt = await _ref
          .read(promptTranslatorProvider)
          .toEnglish(request.prompt, deviceLanguage: request.deviceLanguage);

      if (!mounted) return;
      state = AIGenerationState(
        stage: GenerationStage.painting,
        lastRequest: request,
      );

      final service = _ref.read(aiImageServiceProvider);
      final imageBytes =
          await service.generateImage(request.copyWith(prompt: englishPrompt));

      if (!mounted) return;
      state = AIGenerationState(
        generatedImageBytes: imageBytes,
        lastRequest: request,
      );
      await _recordSuccess(imageBytes);
    } catch (e) {
      if (!mounted) return;
      state = AIGenerationState(
        error: e.toString(),
        errorKind: e is AIServiceException ? e.kind : AIErrorKind.unknown,
        lastRequest: request,
      );
    }
  }

  /// Başarılı üretimi kotaya ve geçmişe işler. Yalnızca başarıda çağrılır:
  /// hata alan kullanıcının hakkı düşmez. Defter tutmadaki bir hata, kullanıcının
  /// gördüğü görseli etkilememeli.
  Future<void> _recordSuccess(Uint8List imageBytes) async {
    try {
      await _ref.read(dailyLimitProvider.notifier).increment();
      await _ref.read(premiumProvider.notifier).incrementUsage();
      await _ref.read(generationHistoryProvider.notifier).addEntry(imageBytes);
    } catch (_) {}
  }

  void reset() {
    state = const AIGenerationState();
  }
}
