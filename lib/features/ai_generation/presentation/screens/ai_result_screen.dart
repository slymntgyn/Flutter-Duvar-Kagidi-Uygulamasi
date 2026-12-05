import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wallpaper_manager_plus/wallpaper_manager_plus.dart';

import 'package:senseriduvarkagidi/core/constants/app_constants.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/utils/gallery_saver.dart';
import 'package:senseriduvarkagidi/core/utils/platform_features.dart';
import 'package:senseriduvarkagidi/core/widgets/saved_to_photos_dialog.dart';
import 'package:senseriduvarkagidi/core/widgets/wallpaper_location_dialog.dart';
import 'package:senseriduvarkagidi/core/widgets/wallpaper_preview_overlays.dart';
import 'package:senseriduvarkagidi/ek/genel.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/ai_generation_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/widgets/style_visuals.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';
import 'package:senseriduvarkagidi/model/kullanici_model.dart';

/// Üretilen duvar kağıdını telefon çerçevesinde, kilit ekranı önizlemesiyle
/// gösterir. Üretim sürerken aşamalı ilerleme, hata olursa net bir açıklama
/// ve tekrar deneme sunar.
///
/// [historyImage] verilirse geçmişten açılmıştır: sağlayıcı izlenmez ve
/// "Yeniden" eylemi gösterilmez.
class AIResultScreen extends ConsumerStatefulWidget {
  final Future<void> Function()? onRegenerate;
  final Uint8List? historyImage;

  const AIResultScreen({super.key, this.onRegenerate, this.historyImage});

  @override
  ConsumerState<AIResultScreen> createState() => _AIResultScreenState();
}

class _AIResultScreenState extends ConsumerState<AIResultScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _showLockOverlay = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  bool get _isHistory => widget.historyImage != null;

  Uint8List? _currentImage(AIGenerationState state) =>
      widget.historyImage ?? state.generatedImageBytes;

  // ---------------------------------------------------------------------------
  // Eylemler
  // ---------------------------------------------------------------------------

  Future<void> _apply(Uint8List bytes) async {
    final l10n = AppLocalizations.of(context);
    final location = await WallpaperLocationDialog.show(context);
    if (location == null || !mounted) return;

    setState(() => _busy = true);
    try {
      final file = File('${Directory.systemTemp.path}/'
          'ai_wallpaper_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      final result =
          await WallpaperManagerPlus().setWallpaper(file, location.value);
      if (await file.exists()) await file.delete();
      if (!mounted) return;

      // Eklenti başarıda "Wallpaper set successfully" döner; bazı sürümler
      // null/boş döndürür (bkz. WallpaperRepositoryImpl).
      final ok = result == null ||
          result.isEmpty ||
          result.toLowerCase().contains('success');
      if (ok) {
        HapticFeedback.heavyImpact();
        _toast(l10n.aiApplied);
        try {
          await Kullanici.logAction(
              context, Genel.deviceId, 'AI Duvar Kagidi Yapma', 0);
        } catch (_) {}
      } else {
        _toast(l10n.aiApplyFailed, isError: true);
      }
    } catch (_) {
      if (mounted) _toast(l10n.aiApplyFailed, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save(Uint8List bytes) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    final saved = await GallerySaver.saveImage(
      bytes,
      name: 'ai_wallpaper_${DateTime.now().millisecondsSinceEpoch}',
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved) {
      HapticFeedback.mediumImpact();
      if (PlatformFeatures.canSetWallpaper) {
        _toast(l10n.aiSaved);
      } else {
        await SavedToPhotosHowToDialog.show(context);
        if (!mounted) return;
      }
      try {
        await Kullanici.logAction(context, Genel.deviceId, 'AI Download', 0);
      } catch (_) {}
    } else {
      _toast(l10n.aiSaveFailed, isError: true);
    }
  }

  Future<void> _share(Uint8List bytes) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = File('${Directory.systemTemp.path}/'
          'ai_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(file.path)],
          text: '${l10n.aiShareText}\n${AppConstants.storeUrl}'.trim());
    } catch (_) {
      if (mounted) _toast(l10n.aiErrorGeneric, isError: true);
    }
  }

  Future<void> _regenerate() async {
    final onRegenerate = widget.onRegenerate;
    if (onRegenerate == null) return;
    HapticFeedback.selectionClick();
    setState(() => _showLockOverlay = true);
    await onRegenerate();
  }

  void _toast(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isError ? const Color(0xFFB3261E) : const Color(0xFF2E2A4F),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      ));
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = _isHistory
        ? const AIGenerationState()
        : ref.watch(aiGenerationProvider);

    if (!_isHistory) {
      ref.listen<AIGenerationState>(aiGenerationProvider, (prev, next) {
        if (prev?.isGenerating == true && next.generatedImageBytes != null) {
          HapticFeedback.heavyImpact();
        }
      });
    }

    final image = _currentImage(state);
    final isLoading = !_isHistory && state.isGenerating;
    final hasError = !_isHistory && !isLoading && state.errorKind != null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: StudioColors.background,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [StudioColors.backgroundTop, StudioColors.background],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                _TopBar(title: l10n.aiResultTitle),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 8),
                      child: _PhoneFrame(
                        child: isLoading
                            ? _buildLoading(l10n, state.stage)
                            : hasError
                                ? _buildError(l10n, state.errorKind!)
                                : image != null
                                    ? _buildPreview(image)
                                    : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
                if (image != null && !isLoading && !hasError) ...[
                  Text(
                    l10n.aiPreviewHint,
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                  const SizedBox(height: 14),
                  _buildActions(l10n, image),
                ] else
                  const SizedBox(height: 96),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreview(Uint8List image) {
    return GestureDetector(
      onTap: () => setState(() => _showLockOverlay = !_showLockOverlay),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.memory(image, fit: BoxFit.cover, gaplessPlayback: true),
          AnimatedOpacity(
            opacity: _showLockOverlay ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: const LockScreenOverlay(),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading(AppLocalizations l10n, GenerationStage stage) {
    final text = stage == GenerationStage.understanding
        ? l10n.aiStageUnderstanding
        : l10n.aiStagePainting;
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final t = _pulse.value;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1 + 2 * t, -1),
              end: Alignment(1 + 2 * t, 1),
              colors: const [
                Color(0xFF241B52),
                Color(0xFF3B2A7A),
                Color(0xFF241B52),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.scale(
                scale: 0.9 + 0.1 * math.sin(t * 2 * math.pi),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: StudioColors.accent,
                    boxShadow: [
                      BoxShadow(
                        color: StudioColors.accentEnd.withValues(alpha: 0.5),
                        blurRadius: 32,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.auto_awesome,
                      color: Colors.white, size: 34),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    text,
                    key: ValueKey(text),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.aiStageHint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildError(AppLocalizations l10n, AIErrorKind kind) {
    final (icon, message) = switch (kind) {
      AIErrorKind.network => (Icons.wifi_off_rounded, l10n.aiErrorNetwork),
      AIErrorKind.rateLimit => (Icons.hourglass_bottom_rounded, l10n.aiErrorRateLimit),
      AIErrorKind.unavailable => (Icons.cloud_off_rounded, l10n.aiErrorUnavailable),
      AIErrorKind.server ||
      AIErrorKind.unknown =>
        (Icons.error_outline_rounded, l10n.aiErrorGeneric),
    };
    // Küçük telefonda çerçeve kısa kalabilir: içerik sığmazsa kaydırılır.
    return Container(
      color: const Color(0xFF1C1638),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints:
                BoxConstraints(minHeight: constraints.maxHeight - 40),
            child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: StudioColors.warning, size: 44),
          const SizedBox(height: 16),
          Text(
            l10n.aiErrorTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 13.5),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.aiNotCharged,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white38, fontSize: 12),
          ),
          if (widget.onRegenerate != null) ...[
            const SizedBox(height: 20),
            _GradientButton(
              icon: Icons.refresh_rounded,
              label: l10n.aiTryAgain,
              onTap: _regenerate,
            ),
          ],
        ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(AppLocalizations l10n, Uint8List image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // iOS duvar kağıdı ayarlamaya izin vermez: orada Kaydet birincildir.
          if (PlatformFeatures.canSetWallpaper)
            _ActionButton(
              icon: Icons.wallpaper_rounded,
              label: l10n.aiActionApply,
              primary: true,
              onTap: _busy ? null : () => _apply(image),
            ),
          _ActionButton(
            icon: Icons.download_rounded,
            label: l10n.aiActionSave,
            primary: !PlatformFeatures.canSetWallpaper,
            onTap: _busy ? null : () => _save(image),
          ),
          _ActionButton(
            icon: Icons.ios_share_rounded,
            label: l10n.aiActionShare,
            onTap: _busy ? null : () => _share(image),
          ),
          if (!_isHistory && widget.onRegenerate != null)
            _ActionButton(
              icon: Icons.casino_rounded,
              label: l10n.aiActionRegenerate,
              onTap: _busy ? null : _regenerate,
            ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Parçalar
// -----------------------------------------------------------------------------

class _TopBar extends StatelessWidget {
  final String title;
  const _TopBar({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 20),
          ),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Telefon oranında (9:19.5), yuvarlak köşeli, hafif parlayan çerçeve.
class _PhoneFrame extends StatelessWidget {
  final Widget child;
  const _PhoneFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 9 / 19.5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          border: Border.all(color: Colors.white24, width: 3),
          boxShadow: [
            BoxShadow(
              color: StudioColors.accentEnd.withValues(alpha: 0.35),
              blurRadius: 40,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(31),
          child: child,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool primary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    return Opacity(
      opacity: disabled ? 0.5 : 1,
      child: GestureDetector(
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.lightImpact();
                onTap!();
              },
        child: SizedBox(
          width: 72,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: primary ? StudioColors.accent : null,
                  color: primary ? null : StudioColors.surface,
                  border: primary ? null : Border.all(color: StudioColors.border),
                  boxShadow: primary
                      ? [
                          BoxShadow(
                            color: StudioColors.accentEnd.withValues(alpha: 0.45),
                            blurRadius: 18,
                          ),
                        ]
                      : null,
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _GradientButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: StudioColors.accent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
