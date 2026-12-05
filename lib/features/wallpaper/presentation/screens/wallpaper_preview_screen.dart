import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:senseriduvarkagidi/core/widgets/wallpaper_preview_overlays.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// Duvar kağıdını telefonun kendisinde, tam ekran ve kilit/ana ekran
/// katmanıyla gösterir: kullanıcı uygulamadan önce görselin ekranı nasıl
/// dolduracağını ve saatin/simgelerin arkasında nasıl duracağını görür.
///
/// Görsele dokununca kontroller gizlenir (saf önizleme). "Uygula"ya basılırsa
/// ekran `true` ile kapanır; çağıran ekran kendi uygulama akışını başlatır.
class WallpaperPreviewScreen extends StatefulWidget {
  final ImageProvider image;

  /// Uygula butonunu gösterir. Kapalıysa yalnızca önizleme yapılır.
  final bool showApply;

  const WallpaperPreviewScreen({
    super.key,
    required this.image,
    this.showApply = true,
  });

  /// Önizlemeyi açar; kullanıcı "Uygula"ya bastıysa true döner.
  static Future<bool> open(BuildContext context, ImageProvider image,
      {bool showApply = true}) async {
    final result = await Navigator.of(context).push<bool>(
      PageRouteBuilder(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, __, ___) =>
            WallpaperPreviewScreen(image: image, showApply: showApply),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
    return result ?? false;
  }

  @override
  State<WallpaperPreviewScreen> createState() => _WallpaperPreviewScreenState();
}

class _WallpaperPreviewScreenState extends State<WallpaperPreviewScreen> {
  PreviewMode _mode = PreviewMode.lockScreen;
  bool _chromeVisible = true;

  void _toggleChrome() {
    HapticFeedback.selectionClick();
    setState(() => _chromeVisible = !_chromeVisible);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _toggleChrome,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image(
                image: widget.image,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.broken_image_outlined,
                      color: Colors.white38, size: 48),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: switch (_mode) {
                  PreviewMode.lockScreen =>
                    const LockScreenOverlay(key: ValueKey('lock')),
                  PreviewMode.homeScreen =>
                    const HomeScreenOverlay(key: ValueKey('home')),
                  PreviewMode.none => const SizedBox.shrink(),
                },
              ),
              IgnorePointer(
                ignoring: !_chromeVisible,
                child: AnimatedOpacity(
                  opacity: _chromeVisible ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: _buildChrome(l10n),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChrome(AppLocalizations l10n) {
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: _GlassButton(
                icon: Icons.close_rounded,
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onTap: () => Navigator.of(context).pop(false),
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ModeSwitch(
                  mode: _mode,
                  lockLabel: l10n.previewLockScreen,
                  homeLabel: l10n.previewHomeScreen,
                  onChanged: (m) {
                    HapticFeedback.selectionClick();
                    setState(() => _mode = m);
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.previewTapHint,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                  ),
                ),
                if (widget.showApply) ...[
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        Navigator.of(context).pop(true);
                      },
                      icon: const Icon(Icons.wallpaper_rounded),
                      label: Text(
                        l10n.previewApply,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Kilit ekranı / Ana ekran seçici (buzlu cam hap).
class _ModeSwitch extends StatelessWidget {
  final PreviewMode mode;
  final String lockLabel;
  final String homeLabel;
  final ValueChanged<PreviewMode> onChanged;

  const _ModeSwitch({
    required this.mode,
    required this.lockLabel,
    required this.homeLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    Widget segment(PreviewMode value, IconData icon, String label) {
      final selected = mode == value;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 18, color: selected ? Colors.black : Colors.white),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(
            children: [
              segment(PreviewMode.lockScreen, Icons.lock_outline_rounded,
                  lockLabel),
              segment(PreviewMode.homeScreen, Icons.apps_rounded, homeLabel),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _GlassButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Material(
            color: Colors.black.withValues(alpha: 0.35),
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
