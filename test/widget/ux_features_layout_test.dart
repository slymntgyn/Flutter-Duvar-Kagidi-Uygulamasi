import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:senseriduvarkagidi/core/di/providers.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/settings/domain/entities/app_settings.dart';
import 'package:senseriduvarkagidi/features/settings/presentation/screens/settings_screen.dart';
import 'package:senseriduvarkagidi/features/wallpaper/presentation/screens/wallpaper_preview_screen.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// Duvar kağıdı önizleme ekranı ve Ayarlar'ın yeni bölümleri küçük telefonda,
/// uzun metinli dilde ve büyük yazıda taşmamalı.

class _MockDio extends Mock implements DioClient {}

final MemoryImage _image = MemoryImage(base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=='));

Future<void> _pump(
  WidgetTester tester, {
  required Widget home,
  required Locale locale,
  double textScale = 1.0,
  AppSettings settings = AppSettings.empty,
}) async {
  tester.view.physicalSize = const Size(360, 640) * 3;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final dio = _MockDio();
  when(() => dio.get<dynamic>(any(), queryParams: any(named: 'queryParams')))
      .thenThrow(const NetworkException('offline'));

  await tester.pumpWidget(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      dioClientProvider.overrideWithValue(dio),
      deviceIdProvider.overrideWith((ref) async => 'test-device'),
      appSettingsProvider.overrideWith((ref) async => settings),
      appVersionProvider.overrideWith((ref) async => '1.2.0 (43)'),
      imageCacheSizeProvider.overrideWith((ref) async => 157 * 1024 * 1024),
    ],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  ));
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  for (final locale in const [Locale('tr'), Locale('de'), Locale('ar')]) {
    testWidgets('Önizleme: kilit + ana ekran modları taşmaz '
        '(${locale.languageCode}, yazı %130)', (tester) async {
      await _pump(tester,
          home: WallpaperPreviewScreen(image: _image),
          locale: locale,
          textScale: 1.3);
      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.previewApply), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text(l10n.previewHomeScreen));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Önizleme: dokununca arayüz gizlenir', (tester) async {
    await _pump(tester,
        home: WallpaperPreviewScreen(image: _image),
        locale: const Locale('tr'));
    final l10n = lookupAppLocalizations(const Locale('tr'));
    expect(find.text(l10n.previewTapHint), findsOneWidget);

    await tester.tapAt(const Offset(180, 300));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(l10n.previewApply).hitTestable(), findsNothing);
  });

  for (final locale in const [Locale('tr'), Locale('de')]) {
    testWidgets('Ayarlar: destek + depolama bölümleri taşmaz '
        '(${locale.languageCode}, yazı %130)', (tester) async {
      await _pump(
        tester,
        home: const SettingsScreen(),
        locale: locale,
        textScale: 1.3,
        settings: AppSettings.empty.copyWith(
          isTelegramEnabled: true,
          telegramLink: 'https://t.me/example',
        ),
      );
      final l10n = lookupAppLocalizations(locale);
      await tester.scrollUntilVisible(find.text(l10n.clearCache), 200);
      expect(find.text(l10n.cacheSize('157.0 MB')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Ayarlar: Telegram kapalıysa satır gizli', (tester) async {
    await _pump(
      tester,
      home: const SettingsScreen(),
      locale: const Locale('tr'),
      settings: AppSettings.empty.copyWith(
        isTelegramEnabled: false,
        telegramLink: 'https://t.me/example',
      ),
    );
    final l10n = lookupAppLocalizations(const Locale('tr'));
    await tester.scrollUntilVisible(find.text(l10n.clearCache), 200);
    expect(find.text(l10n.telegramCommunity), findsNothing);
    expect(find.text(l10n.rateApp), findsOneWidget);
  });
}
