import 'package:flutter/material.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/wallpaper_style.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// AI Stüdyo'nun koyu, sürükleyici renk paleti.
class StudioColors {
  StudioColors._();

  static const Color background = Color(0xFF0D0A1E);
  static const Color backgroundTop = Color(0xFF1A1340);
  static const Color surface = Color(0x14FFFFFF); // %8 beyaz
  static const Color border = Color(0x1FFFFFFF); // %12 beyaz
  static const Color accentStart = Color(0xFF667EEA);
  static const Color accentEnd = Color(0xFF9F5AFD);
  static const Color highlight = Color(0xFFF093FB);
  static const Color warning = Color(0xFFFFB86B);

  static const LinearGradient accent = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [accentStart, accentEnd, highlight],
    stops: [0.0, 0.6, 1.0],
  );
}

/// Bir stilin kartta nasıl göründüğü.
class StyleVisual {
  final IconData icon;
  final List<Color> colors;
  const StyleVisual(this.icon, this.colors);
}

extension WallpaperStyleVisuals on WallpaperStyle {
  StyleVisual get visual => switch (this) {
        WallpaperStyle.realistic => const StyleVisual(
            Icons.photo_camera_rounded, [Color(0xFF2B5876), Color(0xFF4E4376)]),
        WallpaperStyle.anime => const StyleVisual(
            Icons.auto_awesome_rounded, [Color(0xFFFF7EB3), Color(0xFF7A5CFA)]),
        WallpaperStyle.digitalArt => const StyleVisual(
            Icons.brush_rounded, [Color(0xFF00C9FF), Color(0xFF6A3DE8)]),
        WallpaperStyle.fantasy => const StyleVisual(
            Icons.castle_rounded, [Color(0xFFB06AB3), Color(0xFF4568DC)]),
        WallpaperStyle.minimalist => const StyleVisual(
            Icons.crop_square_rounded, [Color(0xFF8E9EAB), Color(0xFF4B5563)]),
        WallpaperStyle.abstract => const StyleVisual(
            Icons.blur_on_rounded, [Color(0xFFFF512F), Color(0xFFDD2476)]),
        WallpaperStyle.nature => const StyleVisual(
            Icons.landscape_rounded, [Color(0xFF11998E), Color(0xFF38EF7D)]),
        WallpaperStyle.space => const StyleVisual(
            Icons.rocket_launch_rounded, [Color(0xFF0F2027), Color(0xFF5B2C83)]),
        WallpaperStyle.retro => const StyleVisual(
            Icons.wb_twilight_rounded, [Color(0xFFFC466B), Color(0xFF3F5EFB)]),
        WallpaperStyle.watercolor => const StyleVisual(
            Icons.water_drop_rounded, [Color(0xFF89F7FE), Color(0xFF66A6FF)]),
      };

  String label(AppLocalizations l10n) => switch (this) {
        WallpaperStyle.realistic => l10n.styleRealistic,
        WallpaperStyle.anime => l10n.styleAnime,
        WallpaperStyle.digitalArt => l10n.styleDigitalArt,
        WallpaperStyle.fantasy => l10n.styleFantasy,
        WallpaperStyle.minimalist => l10n.styleMinimalist,
        WallpaperStyle.abstract => l10n.styleAbstract,
        WallpaperStyle.nature => l10n.styleNature,
        WallpaperStyle.space => l10n.styleSpace,
        WallpaperStyle.retro => l10n.styleRetro,
        WallpaperStyle.watercolor => l10n.styleWatercolor,
      };
}
