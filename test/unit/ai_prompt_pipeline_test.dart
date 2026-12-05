import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:senseriduvarkagidi/core/errors/exceptions.dart';
import 'package:senseriduvarkagidi/core/network/dio_client.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/nvidia_ai_service.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/pollinations_ai_service.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/prompt_enhancer.dart';
import 'package:senseriduvarkagidi/features/ai_generation/data/services/prompt_translator.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/generation_request.dart';
import 'package:senseriduvarkagidi/features/ai_generation/domain/entities/wallpaper_style.dart';

class MockDioClient extends Mock implements DioClient {}

Response<dynamic> _json(Map<String, dynamic> data) => Response<dynamic>(
      data: data,
      statusCode: 200,
      requestOptions: RequestOptions(path: ''),
    );

void main() {
  late MockDioClient dio;

  setUpAll(() => registerFallbackValue(ResponseType.bytes));
  setUp(() => dio = MockDioClient());

  group('PromptTranslator', () {
    // Gerçek MyMemory davranışını taklit eder: dil çiftine göre yanıt.
    void mockPairs(Map<String, Map<String, dynamic>> byPair) {
      when(() => dio.externalGet<dynamic>(any())).thenAnswer((inv) async {
        final url = inv.positionalArguments.first as String;
        for (final entry in byPair.entries) {
          if (url.contains('langpair=${Uri.encodeQueryComponent(entry.key)}')) {
            return _json(entry.value);
          }
        }
        throw StateError('beklenmeyen istek: $url');
      });
    }

    Map<String, dynamic> ok(String text) => {
          'responseStatus': 200,
          'responseData': {'translatedText': text},
        };

    test('Türkçe telefonda tek istekte (tr|en) çevirir', () async {
      mockPairs({'tr|en': ok('Sunset over the mountains')});

      final result = await PromptTranslator(dioClient: dio)
          .toEnglish('Dağların üzerinde gün batımı', deviceLanguage: 'tr');

      expect(result, 'Sunset over the mountains');
      verify(() => dio.externalGet<dynamic>(any())).called(1);
    });

    test(
        'Karaktersiz Türkçe İngilizce telefonda da çevrilir '
        '(autodetect Azerice sanıp çevirmese bile)', () async {
      const ascii = 'Sisli daglarin ardinda mor bir gun batimi';
      mockPairs({
        'tr|en': ok('A purple sunset behind misty mountains'),
        // Gerçekte ölçülen hata: autodetect metni hiç değiştirmeden 200 döndürür.
        'autodetect|en': ok(ascii),
      });

      final result = await PromptTranslator(dioClient: dio)
          .toEnglish(ascii, deviceLanguage: 'en');

      expect(result, 'A purple sunset behind misty mountains');
    });

    test('Değişmeden dönen çeviri atlanır: İngilizce telefonda Almanca', () async {
      mockPairs({
        'tr|en': ok('Ein Schloss im Nebel'), // tr|en Türkçe olmayanı aynen bırakır
        'autodetect|en': ok('A Castle in the Mist'),
      });

      final result = await PromptTranslator(dioClient: dio)
          .toEnglish('Ein Schloss im Nebel', deviceLanguage: 'en');

      expect(result, 'A Castle in the Mist');
    });

    test('Almanca telefonda önce de|en denenir', () async {
      mockPairs({'de|en': ok('A Castle in the Mist')});

      final result = await PromptTranslator(dioClient: dio)
          .toEnglish('Ein Schloss im Nebel', deviceLanguage: 'de');

      expect(result, 'A Castle in the Mist');
      verify(() => dio.externalGet<dynamic>(any())).called(1);
    });

    test('Metin zaten İngilizce ise orijinali kullanır', () async {
      mockPairs({
        'tr|en': ok('A cat in space'),
        'autodetect|en': {
          'responseStatus': 403,
          'responseData': {'translatedText': 'PLEASE SELECT TWO DISTINCT LANGUAGES'},
        },
      });

      final result = await PromptTranslator(dioClient: dio)
          .toEnglish('A cat in space', deviceLanguage: 'en');

      expect(result, 'A cat in space');
    });

    test('Ağ hatasında orijinal metni döndürür (üretim durmaz)', () async {
      when(() => dio.externalGet<dynamic>(any()))
          .thenThrow(const NetworkException('offline'));

      final result =
          await PromptTranslator(dioClient: dio).toEnglish('Uzayda kedi');

      expect(result, 'Uzayda kedi');
    });

    test('Kota uyarısı dönerse orijinal metni kullanır', () async {
      when(() => dio.externalGet<dynamic>(any())).thenAnswer((_) async => _json({
            'responseStatus': 200,
            'responseData': {
              'translatedText': 'MYMEMORY WARNING: YOU USED ALL AVAILABLE FREE TRANSLATIONS'
            },
          }));

      final result =
          await PromptTranslator(dioClient: dio).toEnglish('Uzayda kedi');

      expect(result, 'Uzayda kedi');
    });
  });

  group('PromptEnhancer ve stiller', () {
    test('Konu + stil tarifi + duvar kağıdı kompozisyonu içerir', () {
      final prompt = PromptEnhancer.enhance(const GenerationRequest(
        prompt: 'Sunset over the mountains',
        style: 'anime',
        width: 1080,
        height: 2400,
      ));

      expect(prompt, startsWith('Sunset over the mountains, '));
      expect(prompt, contains(WallpaperStyle.anime.descriptor));
      expect(prompt, contains('vertical smartphone wallpaper'));
    });

    test('Eski ekran adları stile eşlenir', () {
      expect(WallpaperStyle.tryParse('Dijital Sanat'), WallpaperStyle.digitalArt);
      expect(WallpaperStyle.tryParse('Gerçekçi'), WallpaperStyle.realistic);
      expect(WallpaperStyle.tryParse('doğa'), WallpaperStyle.nature);
      expect(WallpaperStyle.tryParse('bilinmeyen'), isNull);
    });

    test('Pro stiller işaretli', () {
      expect(WallpaperStyle.realistic.isPro, isFalse);
      expect(WallpaperStyle.space.isPro, isTrue);
    });
  });

  group('Pollinations', () {
    test('402 ücretsiz sınır rateLimit olarak sınıflanır', () async {
      when(() => dio.externalGet<List<int>>(any(),
              responseType: any(named: 'responseType')))
          .thenThrow(const ServerException('Payment Required', statusCode: 402));

      await expectLater(
        PollinationsImageService(dioClient: dio).generateImage(
            const GenerationRequest(
                prompt: 'cat', style: 'anime', width: 1080, height: 2400)),
        throwsA(isA<AIServiceException>()
            .having((e) => e.kind, 'kind', AIErrorKind.rateLimit)),
      );
    });

    test('Seed URL\'e girer: farklı seed farklı istek', () {
      final service = PollinationsImageService(dioClient: dio);
      const base = GenerationRequest(
          prompt: 'cat', style: 'anime', width: 1080, height: 2400, seed: 11);
      final a = service.buildUrl(base, (576, 1024));
      final b = service.buildUrl(base.copyWith(seed: 22), (576, 1024));

      expect(a, contains('seed=11'));
      expect(b, contains('seed=22'));
    });
  });

  test('NVIDIA isteği seed değerini gönderir', () async {
    when(() => dio.externalPost<dynamic>(any(),
            data: any(named: 'data'), headers: any(named: 'headers')))
        .thenAnswer((_) async => Response<dynamic>(
              data: {
                'artifacts': [
                  {'base64': 'aGVsbG8='}
                ]
              },
              statusCode: 200,
              requestOptions: RequestOptions(path: ''),
            ));

    final bytes = await NvidiaImageService(dioClient: dio, apiKey: 'nvapi-x')
        .generateImage(const GenerationRequest(
            prompt: 'cat', style: 'anime', width: 1080, height: 2400, seed: 1234));

    expect(bytes, Uint8List.fromList('hello'.codeUnits));
    final body = verify(() => dio.externalPost<dynamic>(any(),
            data: captureAny(named: 'data'), headers: any(named: 'headers')))
        .captured
        .single as Map;
    expect(body['seed'], 1234);
  });
}
