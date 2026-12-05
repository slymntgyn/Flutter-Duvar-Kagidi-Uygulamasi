import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'package:senseriduvarkagidi/ek/ayarlar.dart';
import 'package:senseriduvarkagidi/ek/genel.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_history_entry.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/wallpaper_style.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/ai_generation_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/daily_limit_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/generation_history_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/screens/ai_result_screen.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/widgets/style_visuals.dart';
import 'package:senseriduvarkagidi/features/premium/domain/entities/premium_status.dart';
import 'package:senseriduvarkagidi/features/premium/presentation/providers/premium_provider.dart';
import 'package:senseriduvarkagidi/features/premium/presentation/screens/premium_paywall_screen.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// AI Stüdyo: kullanıcı fikrini yazar (ya da hazır bir fikir seçer), stil
/// seçer ve "Oluştur"a basar. Üret butonu her zaman ekranın altında sabittir;
/// sonuç ayrı bir tam ekran önizlemede açılır (bkz. [AIResultScreen]).
class AIGenerationScreen extends ConsumerStatefulWidget {
  const AIGenerationScreen({super.key});

  @override
  ConsumerState<AIGenerationScreen> createState() => _AIGenerationScreenState();
}

class _AIGenerationScreenState extends ConsumerState<AIGenerationScreen> {
  final TextEditingController _promptController = TextEditingController();
  final FocusNode _promptFocus = FocusNode();
  final Random _random = Random();

  WallpaperStyle _style = WallpaperStyle.realistic;
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;

  bool get _hasPrompt => _promptController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _promptController.addListener(() => setState(() {}));
    // Pro kullanıcıya "Reklamsız Deneyim" vaat edildi: reklam yüklenmez.
    if (!ref.read(premiumProvider).adFree) _initBannerAd();
  }

  @override
  void dispose() {
    _promptController.dispose();
    _promptFocus.dispose();
    _bannerAd?.dispose();
    super.dispose();
  }

  void _initBannerAd() {
    if (!Platform.isAndroid && !Platform.isIOS) return;
    // Reklam birimi tanımlı değilse (ör. iOS için henüz yok) istek atma.
    if (LegacyAyarlar.bannerAdUnitId.isEmpty) return;
    _bannerAd = BannerAd(
      adUnitId: LegacyAyarlar.bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isBannerAdReady = true);
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('Banner ad failed: ${err.message}');
          ad.dispose();
        },
      ),
    )..load();
  }

  // ---------------------------------------------------------------------------
  // Eylemler
  // ---------------------------------------------------------------------------

  List<String> _ideas(AppLocalizations l10n) => l10n.aiIdeas
      .split('|')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  void _usePrompt(String text) {
    HapticFeedback.selectionClick();
    _promptController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _surpriseMe(AppLocalizations l10n) {
    final ideas = _ideas(l10n)
      ..remove(_promptController.text.trim());
    if (ideas.isEmpty) return;
    _usePrompt(ideas[_random.nextInt(ideas.length)]);
  }

  void _selectStyle(WallpaperStyle style, PremiumStatus premium) {
    if (style.isPro && !premium.canUseProStyles) {
      HapticFeedback.mediumImpact();
      _snack(AppLocalizations.of(context).aiStyleLocked);
      _openPaywall();
      return;
    }
    HapticFeedback.selectionClick();
    setState(() => _style = style);
  }

  void _openPaywall() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PremiumPaywallScreen()),
    );
  }

  /// Günlük hak bitti mi? Bittiyse ücretsizde paywall'a, Pro'da uyarıya yönlendirir.
  bool _hasQuota() {
    if (!ref.read(dailyLimitProvider).isExhausted) return true;
    HapticFeedback.mediumImpact();
    if (ref.read(premiumProvider).isPro) {
      _snack(AppLocalizations.of(context).aiQuotaExhaustedPro);
    } else {
      _openPaywall();
    }
    return false;
  }

  int _newSeed() => _random.nextInt(1 << 30);

  Future<void> _onGenerate() async {
    if (!_hasPrompt) {
      _promptFocus.requestFocus();
      return;
    }
    if (ref.read(aiGenerationProvider).isGenerating) return;
    FocusScope.of(context).unfocus();
    if (!_hasQuota()) return;

    HapticFeedback.mediumImpact();
    final request = GenerationRequest(
      prompt: _promptController.text.trim(),
      style: _style.id,
      width: Genel.width,
      height: Genel.height,
      seed: _newSeed(),
      deviceLanguage: Localizations.localeOf(context).languageCode,
    );

    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, __, ___) => AIResultScreen(onRegenerate: _regenerate),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween(begin: 0.96, end: 1.0).animate(
                CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
    await ref.read(aiGenerationProvider.notifier).generate(request);
  }

  /// Aynı fikir ve stil, yeni seed: farklı bir yorum.
  Future<void> _regenerate() async {
    final last = ref.read(aiGenerationProvider).lastRequest;
    if (last == null || ref.read(aiGenerationProvider).isGenerating) return;
    if (!_hasQuota()) return;
    await ref
        .read(aiGenerationProvider.notifier)
        .generate(last.copyWith(seed: _newSeed()));
  }

  Future<void> _openHistory(GenerationHistoryEntry entry) async {
    final file = File(entry.filePath);
    if (!await file.exists()) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AIResultScreen(historyImage: bytes)),
    );
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF2E2A4F),
      ));
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final premium = ref.watch(premiumProvider);
    final limit = ref.watch(dailyLimitProvider);
    final isGenerating = ref.watch(aiGenerationProvider).isGenerating;
    final history = ref.watch(generationHistoryProvider);
    final showAd = !premium.adFree && _isBannerAdReady && _bannerAd != null;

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
              stops: [0.0, 0.45],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(l10n),
                Expanded(
                  child: GestureDetector(
                    onTap: () => FocusScope.of(context).unfocus(),
                    behavior: HitTestBehavior.translucent,
                    child: ListView(
                      padding: const EdgeInsets.only(top: 4, bottom: 16),
                      children: [
                        if (showAd)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: _bannerAd!.size.width.toDouble(),
                                height: _bannerAd!.size.height.toDouble(),
                                child: AdWidget(ad: _bannerAd!),
                              ),
                            ),
                          ),
                        _buildPromptCard(l10n),
                        const SizedBox(height: 22),
                        _SectionTitle(l10n.aiIdeasTitle),
                        _buildIdeas(l10n),
                        const SizedBox(height: 22),
                        _SectionTitle(l10n.aiStyleTitle),
                        _buildStyles(l10n, premium),
                        if (history.isNotEmpty) ...[
                          const SizedBox(height: 22),
                          _SectionTitle(l10n.aiRecentTitle),
                          _buildHistory(history),
                        ],
                      ],
                    ),
                  ),
                ),
                _buildBottomBar(l10n, premium, limit, isGenerating),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 20, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ShaderMask(
                      shaderCallback: (r) => StudioColors.accent.createShader(r),
                      child: const Icon(Icons.auto_awesome,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.aiStudioTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.aiStudioSubtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptCard(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: StudioColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _promptFocus.hasFocus
                ? StudioColors.accentEnd.withValues(alpha: 0.8)
                : StudioColors.border,
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Focus(
              onFocusChange: (_) => setState(() {}),
              child: TextField(
                controller: _promptController,
                focusNode: _promptFocus,
                minLines: 3,
                maxLines: 5,
                maxLength: 300,
                textCapitalization: TextCapitalization.sentences,
                cursorColor: StudioColors.highlight,
                style: const TextStyle(
                    color: Colors.white, fontSize: 16, height: 1.4),
                decoration: InputDecoration(
                  hintText: l10n.aiPromptHint,
                  hintStyle: const TextStyle(color: Colors.white38),
                  border: InputBorder.none,
                  counterText: '',
                  contentPadding: const EdgeInsets.fromLTRB(18, 16, 18, 4),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
              child: Row(
                children: [
                  TextButton.icon(
                    onPressed: () => _surpriseMe(l10n),
                    style: TextButton.styleFrom(
                      foregroundColor: StudioColors.highlight,
                      shape: const StadiumBorder(),
                    ),
                    icon: const Icon(Icons.casino_rounded, size: 18),
                    label: Text(
                      l10n.aiSurpriseMe,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const Spacer(),
                  if (_hasPrompt)
                    IconButton(
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        _promptController.clear();
                      },
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white38, size: 20),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdeas(AppLocalizations l10n) {
    final ideas = _ideas(l10n);
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: ideas.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final selected = _promptController.text.trim() == ideas[i];
          return GestureDetector(
            onTap: () => _usePrompt(ideas[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? StudioColors.accentEnd.withValues(alpha: 0.25)
                    : StudioColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected ? StudioColors.accentEnd : StudioColors.border,
                ),
              ),
              child: Text(
                ideas[i],
                style: TextStyle(
                  color: selected ? Colors.white : Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStyles(AppLocalizations l10n, PremiumStatus premium) {
    const styles = WallpaperStyle.values;
    return SizedBox(
      height: 124,
      child: ListView.separated(
        // Seçili kartın parıltısı liste sınırında kesilmesin.
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: styles.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final style = styles[i];
          final visual = style.visual;
          final selected = style == _style;
          final locked = style.isPro && !premium.canUseProStyles;
          return GestureDetector(
            onTap: () => _selectStyle(style, premium),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 92,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: visual.colors,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected ? Colors.white : Colors.transparent,
                  width: 2.5,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: visual.colors.last.withValues(alpha: 0.55),
                          blurRadius: 16,
                        ),
                      ]
                    : null,
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Opacity(
                      opacity: locked ? 0.55 : 1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(visual.icon, color: Colors.white, size: 32),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              style.label(l10n),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                height: 1.15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (style.isPro)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (locked)
                              const Padding(
                                padding: EdgeInsets.only(right: 2),
                                child: Icon(Icons.lock_rounded,
                                    color: Color(0xFFFFD54F), size: 10),
                              ),
                            Text(
                              l10n.aiProBadge,
                              style: const TextStyle(
                                color: Color(0xFFFFD54F),
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (selected)
                    const Positioned(
                      top: 6,
                      left: 6,
                      child: Icon(Icons.check_circle_rounded,
                          color: Colors.white, size: 18),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHistory(List<GenerationHistoryEntry> history) {
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: history.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final file = File(history[i].filePath);
          return GestureDetector(
            onTap: () => _openHistory(history[i]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 74,
                color: StudioColors.surface,
                child: file.existsSync()
                    ? Image.file(file, fit: BoxFit.cover, cacheWidth: 220)
                    : const Icon(Icons.image_not_supported_outlined,
                        color: Colors.white24),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar(
    AppLocalizations l10n,
    PremiumStatus premium,
    DailyLimitState limit,
    bool isGenerating,
  ) {
    final exhausted = limit.isExhausted;
    final quotaText = exhausted
        ? (premium.isPro ? l10n.aiQuotaExhaustedPro : l10n.aiQuotaExhaustedFree)
        : (premium.isPro
            ? l10n.aiQuotaPro(limit.remaining, limit.limit)
            : l10n.aiQuotaFree(limit.remaining, limit.limit));
    final enabled = _hasPrompt && !isGenerating;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: const BoxDecoration(
        color: StudioColors.background,
        border: Border(top: BorderSide(color: StudioColors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                exhausted ? Icons.lock_clock_rounded : Icons.bolt_rounded,
                color: exhausted ? StudioColors.warning : StudioColors.highlight,
                size: 16,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  quotaText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: exhausted ? StudioColors.warning : Colors.white70,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: enabled ? 1 : 0.45,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: StudioColors.accent,
                borderRadius: BorderRadius.circular(18),
                boxShadow: enabled
                    ? [
                        BoxShadow(
                          color: StudioColors.accentEnd.withValues(alpha: 0.45),
                          blurRadius: 22,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: isGenerating ? null : _onGenerate,
                  child: SizedBox(
                    height: 56,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isGenerating)
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2.5, color: Colors.white),
                          )
                        else
                          const Icon(Icons.auto_awesome,
                              color: Colors.white, size: 22),
                        const SizedBox(width: 10),
                        Text(
                          l10n.aiGenerate,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
