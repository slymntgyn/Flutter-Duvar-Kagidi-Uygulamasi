import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:senseriduvarkagidi/core/di/providers.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/services/ai_image_service.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/providers/ai_generation_provider.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/screens/ai_generation_screen.dart';
import 'package:senseriduvarkagidi/features/ai_generation/presentation/screens/ai_result_screen.dart';
import 'package:senseriduvarkagidi/features/settings/domain/entities/app_settings.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// AI Stüdyo ekranlarının küçük telefonda, uzun metinli dilde ve büyük yazı
/// boyutunda taşma (RenderFlex overflow) yapmadığını doğrular. Taşma olursa
/// Flutter hata raporlar ve test düşer.

class _MockDio extends Mock implements DioClient {}

class _FakeAIService implements AIImageService {
  final Future<Uint8List> Function() run;
  _FakeAIService(this.run);
  @override
  String get serviceId => 'fake';
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<Uint8List> generateImage(GenerationRequest request) => run();
}

final Uint8List _png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==');

const _request = GenerationRequest(
    prompt: 'Uzayda kedi', style: 'anime', width: 1080, height: 2400);

Future<void> _pump(
  WidgetTester tester, {
  required Widget home,
  required Locale locale,
  double textScale = 1.0,
  Size size = const Size(360, 640),
  AIImageService? service,
}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final dio = _MockDio();
  when(() => dio.get<dynamic>(any(), queryParams: any(named: 'queryParams')))
      .thenThrow(const NetworkException('offline'));
  when(() => dio.post<dynamic>(any(),
          data: any(named: 'data'),
          queryParameters: any(named: 'queryParameters')))
      .thenThrow(const NetworkException('offline'));
  when(() => dio.externalGet<dynamic>(any()))
      .thenThrow(const NetworkException('offline'));

  await tester.pumpWidget(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      dioClientProvider.overrideWithValue(dio),
      deviceIdProvider.overrideWith((ref) async => 'test-device'),
      appSettingsProvider.overrideWith((ref) async => AppSettings.empty),
      if (service != null) aiImageServiceProvider.overrideWithValue(service),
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
    testWidgets('AI Stüdyo taşmaz (${locale.languageCode}, yazı %130)',
        (tester) async {
      await _pump(tester,
          home: const AIGenerationScreen(), locale: locale, textScale: 1.3);
      expect(find.byType(AIGenerationScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Sonuç ekranı: önizleme + 4 eylem taşmaz (de, %130)',
      (tester) async {
    await _pump(tester,
        home: AIResultScreen(historyImage: _png),
        locale: const Locale('de'),
        textScale: 1.3);
    expect(find.byIcon(Icons.wallpaper_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Sonuç ekranı: hata durumu açıklama ve tekrar dene gösterir',
      (tester) async {
    await _pump(
      tester,
      home: AIResultScreen(onRegenerate: () async {}),
      locale: const Locale('de'),
      textScale: 1.3,
      service: _FakeAIService(() async => throw const AIServiceException(
          'offline',
          kind: AIErrorKind.network)),
    );
    final container = ProviderScope.containerOf(
        tester.element(find.byType(AIResultScreen)));
    unawaited(container.read(aiGenerationProvider.notifier).generate(_request));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(container.read(aiGenerationProvider).errorKind, AIErrorKind.network);
    expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
    expect(find.byIcon(Icons.refresh_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Sonuç ekranı: üretim sürerken aşama metni gösterir',
      (tester) async {
    final pending = Completer<Uint8List>();
    await _pump(
      tester,
      home: AIResultScreen(onRegenerate: () async {}),
      locale: const Locale('tr'),
      service: _FakeAIService(() => pending.future),
    );
    final container = ProviderScope.containerOf(
        tester.element(find.byType(AIResultScreen)));
    unawaited(container.read(aiGenerationProvider.notifier).generate(_request));
    await tester.pump(const Duration(milliseconds: 100));

    expect(container.read(aiGenerationProvider).stage, GenerationStage.painting);
    expect(find.text('Duvar kağıdın çiziliyor…'), findsOneWidget);
    expect(tester.takeException(), isNull);

    pending.complete(_png);
    await tester.pump(const Duration(milliseconds: 100));
  });
}
