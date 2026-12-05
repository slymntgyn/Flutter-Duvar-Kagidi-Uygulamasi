/// AI gorsel uretim istegi.
/// Pure Dart - Flutter bagimliligi yoktur.
class GenerationRequest {
  /// Kullanicinin yazdigi fikir (genelde Turkce). Uretimden once
  /// Ingilizce'ye cevrilip zenginlestirilir.
  final String prompt;

  /// [WallpaperStyle.id] degeri (or. 'anime'). Eski ekran adlari da kabul edilir.
  final String style;
  final double width;
  final double height;

  /// Rastgelelik tohumu. Ayni prompt + farkli seed = farkli gorsel.
  /// Sabit kalirsa "tekrar dene" hep ayni gorseli uretir.
  final int seed;

  /// Cihaz dili (ISO 639-1). Çeviride kaynak dil İPUCU olarak kullanılır;
  /// kullanıcı farklı dilde yazsa da çevirici diğer çiftleri dener.
  final String deviceLanguage;

  const GenerationRequest({
    required this.prompt,
    required this.style,
    required this.width,
    required this.height,
    this.seed = 0,
    this.deviceLanguage = 'tr',
  });

  GenerationRequest copyWith({String? prompt, int? seed}) {
    return GenerationRequest(
      prompt: prompt ?? this.prompt,
      style: style,
      width: width,
      height: height,
      seed: seed ?? this.seed,
      deviceLanguage: deviceLanguage,
    );
  }
}
