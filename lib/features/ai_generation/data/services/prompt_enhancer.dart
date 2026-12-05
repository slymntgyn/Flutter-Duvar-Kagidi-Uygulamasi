import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/wallpaper_style.dart';

/// Kullanıcının fikrini görsel modeline uygun, zengin bir İngilizce prompt'a
/// dönüştürür: konu + stil tarifi + duvar kağıdı kompozisyonu.
///
/// Beklenti: [GenerationRequest.prompt] çoktan İngilizce'ye çevrilmiş olur
/// (bkz. PromptTranslator). Modeller Türkçe prompt'u iyi anlamıyor; test
/// ederken "Dağların üzerinde gün batımı" alakasız bir portre üretti, aynı
/// sahnenin İngilizce + bu şablonla yazılmış hali konuya tam uydu.
class PromptEnhancer {
  PromptEnhancer._();

  /// Telefon duvar kağıdı için kompozisyon: dikey kadraj ve saatin
  /// okunabilmesi için üstte sakin alan.
  static const String wallpaperComposition =
      'vertical smartphone wallpaper, portrait 9:16 composition, '
      'balanced framing with a calm uncluttered area at the top, '
      'rich harmonious colors, highly detailed, sharp focus, '
      'without any text or letters';

  static String enhance(GenerationRequest request) {
    final subject = request.prompt.trim();
    final style = WallpaperStyle.tryParse(request.style);
    final descriptor = style?.descriptor ?? 'beautiful artistic illustration';
    return '$subject, $descriptor, $wallpaperComposition';
  }
}
