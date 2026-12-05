import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:senseriduvarkagidi/core/constants/app_constants.dart';
import 'package:senseriduvarkagidi/core/di/providers.dart';
import 'package:senseriduvarkagidi/core/theme/app_theme.dart';
import 'package:senseriduvarkagidi/features/premium/domain/entities/premium_status.dart';
import 'package:senseriduvarkagidi/features/premium/presentation/providers/premium_provider.dart';
import 'package:senseriduvarkagidi/features/premium/presentation/screens/premium_paywall_screen.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Uygulama surumunu (pubspec'ten build'e gomulen) dinamik olarak okur.
/// Sabit string yerine kullanilir; her surumde otomatik guncellenir.
final appVersionProvider = FutureProvider<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version} (${info.buildNumber})';
});

/// cached_network_image'in (DefaultCacheManager) diskte kapladigi alan, byte.
/// Klasor adi flutter_cache_manager'in varsayilan anahtaridir.
final imageCacheSizeProvider = FutureProvider.autoDispose<int>((ref) async {
  final tempDir = await getTemporaryDirectory();
  final cacheDir = Directory('${tempDir.path}/${DefaultCacheManager.key}');
  if (!await cacheDir.exists()) return 0;
  int total = 0;
  await for (final entity in cacheDir.list(recursive: true)) {
    if (entity is File) {
      try {
        total += await entity.length();
      } catch (_) {
        // Silinmekte olan dosya olabilir; atla.
      }
    }
  }
  return total;
});

String _formatBytes(int bytes) {
  const int mb = 1024 * 1024;
  if (bytes < mb) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  if (bytes < 1024 * mb) return '${(bytes / mb).toStringAsFixed(1)} MB';
  return '${(bytes / (1024 * mb)).toStringAsFixed(2)} GB';
}

/// Uygulama ayarlari ekrani.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _applyTheme(
    BuildContext context,
    WidgetRef ref,
    AppThemeMode mode,
    String label,
  ) {
    ref.read(themeProvider.notifier).setTheme(mode);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).themeActivated(label)),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _openExternal(BuildContext context, List<String> urls) async {
    final messenger = ScaffoldMessenger.of(context);
    final failText = AppLocalizations.of(context).linkOpenFailed;
    for (final url in urls) {
      try {
        if (await launchUrl(Uri.parse(url),
            mode: LaunchMode.externalApplication)) {
          return;
        }
      } catch (_) {
        // Sonraki adresi dene (or. market:// yoksa https).
      }
    }
    messenger.showSnackBar(
      SnackBar(content: Text(failText), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _clearCache(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.clearCacheConfirmTitle),
        content: Text(l10n.clearCacheConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancelAction),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.clearCacheAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await DefaultCacheManager().emptyCache();
    } catch (_) {
      // Kismen silinmis olabilir; boyut yine de yeniden hesaplanir.
    }
    PaintingBinding.instance.imageCache.clear();
    ref.invalidate(imageCacheSizeProvider);
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.clearCacheDone),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final currentTheme = ref.watch(themeProvider);
    final premium = ref.watch(premiumProvider);
    final appSettings = ref.watch(appSettingsProvider).valueOrNull;
    final telegramLink = appSettings?.telegramLink.trim() ?? '';
    final showTelegram =
        (appSettings?.isTelegramEnabled ?? false) && telegramLink.isNotEmpty;
    final items = <Widget>[
      // ---- PREMIUM ----
      _SectionHeader(title: l10n.premiumSection),
      const SizedBox(height: 8),
      _PremiumCard(premium: premium),
      const SizedBox(height: 24),

      // ---- TEMA ----
      _SectionHeader(title: l10n.themeSection),
      const SizedBox(height: 8),
      _ThemeOptionTile(
        label: l10n.themeLight,
        icon: Icons.light_mode_rounded,
        isSelected: currentTheme == AppThemeMode.light,
        onTap: () =>
            _applyTheme(context, ref, AppThemeMode.light, l10n.themeLight),
      ),
      const SizedBox(height: 8),
      _ThemeOptionTile(
        label: l10n.themeDark,
        icon: Icons.dark_mode_rounded,
        isSelected: currentTheme == AppThemeMode.dark,
        onTap: () =>
            _applyTheme(context, ref, AppThemeMode.dark, l10n.themeDark),
      ),
      const SizedBox(height: 8),
      _ThemeOptionTile(
        label: l10n.themeAmoled,
        icon: Icons.phone_android_rounded,
        isSelected: currentTheme == AppThemeMode.amoled,
        onTap: () =>
            _applyTheme(context, ref, AppThemeMode.amoled, l10n.themeAmoled),
      ),
      const SizedBox(height: 24),

      // ---- DESTEK VE TOPLULUK ----
      _SectionHeader(title: l10n.supportSection),
      const SizedBox(height: 8),
      if (AppConstants.rateUrls.isNotEmpty) ...[
        _ActionTile(
          icon: Icons.star_rounded,
          iconColor: const Color(0xFFFFB300),
          title: l10n.rateApp,
          subtitle: l10n.rateAppSubtitle,
          onTap: () => _openExternal(context, AppConstants.rateUrls),
        ),
        const SizedBox(height: 8),
      ],
      _ActionTile(
        icon: Icons.share_rounded,
        iconColor: const Color(0xFF26A69A),
        title: l10n.shareApp,
        subtitle: l10n.shareAppSubtitle,
        onTap: () => Share.share(l10n.shareAppText(AppConstants.storeUrl).trim()),
      ),
      if (showTelegram) ...[
        const SizedBox(height: 8),
        _ActionTile(
          icon: Icons.send_rounded,
          iconColor: const Color(0xFF29B6F6),
          title: l10n.telegramCommunity,
          subtitle: l10n.telegramCommunitySubtitle,
          onTap: () => _openExternal(context, [telegramLink]),
        ),
      ],
      const SizedBox(height: 24),

      // ---- DEPOLAMA ----
      _SectionHeader(title: l10n.storageSection),
      const SizedBox(height: 8),
      _ActionTile(
        icon: Icons.cleaning_services_rounded,
        iconColor: const Color(0xFF7E57C2),
        title: l10n.clearCache,
        subtitle: ref.watch(imageCacheSizeProvider).maybeWhen(
              data: (bytes) => l10n.cacheSize(_formatBytes(bytes)),
              orElse: () => '...',
            ),
        onTap: () => _clearCache(context, ref),
      ),
      const SizedBox(height: 24),

      // ---- HAKKINDA ----
      _SectionHeader(title: l10n.aboutSection),
      const SizedBox(height: 8),
      ListTile(
        leading: const Icon(Icons.info_rounded),
        title: Text(l10n.appVersion),
        subtitle: Text(
          ref.watch(appVersionProvider).maybeWhen(
                data: (version) => version,
                orElse: () => '...',
              ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      const SizedBox(height: 32),
    ];

    return Scaffold(
      appBar: AppBar(
        // Ana ekranin bir sekmesi; geri oku anlamsiz (route yigininda alt
        // sayfa varsa Flutter otomatik ekliyordu).
        automaticallyImplyLeading: false,
        title: Text(l10n.settingsTitle),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
      ),
      body: ListView.builder(
        // Alt bosluk: ana ekranda alt menu + AI butonu listenin ustune biner
        // (extendBody); diger sekmelerdeki 100 px ile ayni.
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: items.length,
        itemBuilder: (context, index) => items[index],
      ),
    );
  }
}

// ---- Yardimci Widgetler ----

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Premium Card
// ---------------------------------------------------------------------------

class _PremiumCard extends StatelessWidget {
  final PremiumStatus premium;
  const _PremiumCard({required this.premium});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (premium.isPro) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFD700), Color(0xFFFF8C00)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.workspace_premium_rounded,
                  color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.proUserTitle,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  Text(
                    l10n.proUserSubtitle,
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(Icons.check_circle_rounded,
                color: Colors.white, size: 28),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.workspace_premium_rounded,
                    color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.freePlanTitle,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                    Text(
                      l10n.dailyAiQuota(
                          premium.remainingAiGenerations, premium.dailyAiLimit),
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const PremiumPaywallScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF764ba2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.arrow_upward_rounded, size: 18),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      l10n.upgradeToPro,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOptionTile({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.outline.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
          color: isSelected
              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.2)
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded,
                  color: theme.colorScheme.primary, size: 20),
          ],
        ),
      ),
    );
  }
}

