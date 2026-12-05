/// AI duvar kagidi stilleri.
/// Pure Dart - ikon/renk gibi gorsel bilgiler sunum katmanindadir.
enum WallpaperStyle {
  realistic(
    'gercekci',
    isPro: false,
    descriptor: 'photorealistic photograph, natural light, shot on a '
        'full-frame camera with a 35mm lens, high dynamic range, '
        'true-to-life colors',
  ),
  anime(
    'anime',
    isPro: false,
    descriptor: 'anime key visual, studio-quality cel shading, clean line '
        'art, vibrant saturated colors, detailed painted background',
  ),
  digitalArt(
    'dijital_sanat',
    isPro: false,
    descriptor: 'digital painting, concept art, dramatic cinematic '
        'lighting, rich color grading, highly polished artwork',
  ),
  fantasy(
    'fantastik',
    isPro: false,
    descriptor: 'epic fantasy art, magical glowing atmosphere, ethereal '
        'light rays, mystical and grand sense of scale',
  ),
  minimalist(
    'minimalist',
    isPro: false,
    descriptor: 'minimalist design, simple shapes, generous negative '
        'space, limited soft color palette, clean flat aesthetic',
  ),
  abstract(
    'soyut',
    isPro: false,
    descriptor: 'abstract art, flowing fluid shapes and smooth gradients, '
        'bold harmonious colors, modern artistic composition',
  ),
  nature(
    'dogal',
    isPro: true,
    descriptor: 'serene nature scenery, lush organic details, soft golden '
        'natural light, peaceful calming atmosphere',
  ),
  space(
    'uzay',
    isPro: true,
    descriptor: 'cosmic space art, glowing nebula clouds, deep blues and '
        'purples, countless sparkling stars',
  ),
  retro(
    'retro',
    isPro: true,
    descriptor: 'retro synthwave aesthetic, 80s vintage vibe, neon glow, '
        'subtle film grain, warm nostalgic tones',
  ),
  watercolor(
    'suluboya',
    isPro: true,
    descriptor: 'delicate watercolor painting, soft bleeding brushstrokes, '
        'visible paper texture, gentle pastel tones',
  );

  const WallpaperStyle(this.id, {required this.isPro, required this.descriptor});

  /// Kalici kimlik (istek ve gecmis kayitlarinda kullanilir).
  final String id;

  /// Yalnizca Pro kullanicilara acik mi?
  final bool isPro;

  /// Modele eklenen Ingilizce stil tarifi.
  final String descriptor;

  /// Kimlikten veya eski ekran adindan ('Gercekci', 'Dijital Sanat',
  /// 'gerçekçi'...) stili bulur. Bulamazsa null.
  static WallpaperStyle? tryParse(String raw) {
    final key = raw
        .trim()
        .toLowerCase()
        .replaceAll('ç', 'c')
        .replaceAll('ğ', 'g')
        .replaceAll('ı', 'i')
        .replaceAll('ö', 'o')
        .replaceAll('ş', 's')
        .replaceAll('ü', 'u')
        .replaceAll(' ', '_');
    const aliases = {'doga': 'dogal'};
    final normalized = aliases[key] ?? key;
    for (final style in WallpaperStyle.values) {
      if (style.id == normalized) return style;
    }
    return null;
  }
}
