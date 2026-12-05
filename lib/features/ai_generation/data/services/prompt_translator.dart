import 'package:senseriduvarkagidi/core/network/dio_client.dart';

/// Kullanıcının fikrini (Türkçe, Almanca...) İngilizce'ye çevirir.
///
/// Görsel modelleri İngilizce prompt'u çok daha iyi anlar. Ücretsiz ve
/// anahtarsız MyMemory çeviri API'si kullanılır (IP başına günlük ücretsiz
/// kota ~5000 karakter ≈ 100 fikir). Hiçbir durumda üretimi DURDURMAZ:
/// çevrilemezse orijinal metin kullanılır.
///
/// Dil çiftleri sırayla denenir; sonuç girdiyle aynı dönerse "çevrilmedi"
/// sayılıp sonrakine geçilir:
/// 1. `<cihaz dili>|en` — cihaz dili Türkçe/İngilizce değilse (Almanca telefon).
/// 2. `tr|en` — ana kitle Türkçe. Türkçe olmayan metni olduğu gibi bırakır.
///    ÖNEMLİ: `autodetect`, Türkçe karaktersiz yazılmış metni ("Sisli daglarin
///    ardinda...") Azerice sanıp HİÇ çevirmeden 200 ile döndürüyor (2026-10
///    ölçümü) — bu yüzden `tr|en` otomatik algılamadan önce gelir.
/// 3. `autodetect|en` — diğer diller (İngilizce telefonda Almanca yazan).
///    Metin zaten İngilizce ise 403 döner → orijinal kullanılır.
class PromptTranslator {
  final DioClient _dioClient;
  final Duration timeout;

  /// Tüm denemeler için toplam süre bütçesi (yavaş ağda üretimi bekletmesin).
  final Duration budget;

  PromptTranslator({
    required DioClient dioClient,
    this.timeout = const Duration(seconds: 4),
    this.budget = const Duration(seconds: 7),
  }) : _dioClient = dioClient;

  Future<String> toEnglish(String text, {String deviceLanguage = 'tr'}) async {
    final original = text.trim();
    if (original.isEmpty) return original;

    final device = deviceLanguage.toLowerCase();
    final pairs = <String>[
      if (device != 'en' && device != 'tr') '${_myMemoryCode(device)}|en',
      'tr|en',
      'autodetect|en',
    ];

    final clock = Stopwatch()..start();
    for (final pair in pairs) {
      if (clock.elapsed >= budget) break;
      final translated = await _translate(original, pair);
      if (translated != null && _normalize(translated) != _normalize(original)) {
        return translated;
      }
    }
    return original;
  }

  /// Tek bir dil çifti için çeviri; başarısızsa null.
  Future<String?> _translate(String text, String langPair) async {
    try {
      final uri = Uri.https('api.mymemory.translated.net', '/get', {
        'q': text,
        'langpair': langPair,
      });
      final response =
          await _dioClient.externalGet<dynamic>(uri.toString()).timeout(timeout);

      final data = response.data;
      if (data is! Map) return null;
      if (data['responseStatus'].toString() != '200') return null;

      final responseData = data['responseData'];
      final translated =
          (responseData is Map ? responseData['translatedText'] : null)
              ?.toString()
              .trim();
      if (translated == null ||
          translated.isEmpty ||
          translated.toUpperCase().contains('MYMEMORY WARNING')) {
        return null;
      }
      return _decodeEntities(translated);
    } catch (_) {
      return null;
    }
  }

  static String _normalize(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '');

  static String _myMemoryCode(String code) => switch (code) {
        'zh' => 'zh-CN',
        _ => code,
      };

  static String _decodeEntities(String s) => s
      .replaceAll('&#39;', "'")
      .replaceAll('&quot;', '"')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>');
}
