import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:senseriduvarkagidi/core/di/providers.dart';
import 'package:senseriduvarkagidi/features/settings/domain/entities/app_settings.dart';

AppSettings _settings({required String key}) => AppSettings(
      imageServerUrl: '',
      isMaintenanceMode: false,
      isRewardedAdEnabled: false,
      rewardedAdId: '',
      bannerAdId: '',
      isBannerAdEnabled: false,
      telegramLink: '',
      aiApiKey: key,
      aiDailyLimit: 3,
    );

void main() {
  test('Anahtar varsa önce NVIDIA, sonra Pollinations denenir', () async {
    final container = ProviderContainer(overrides: [
      appSettingsProvider
          .overrideWith((ref) async => _settings(key: 'nvapi-test-key')),
    ]);
    addTearDown(container.dispose);
    await container.read(appSettingsProvider.future);

    final service = container.read(aiImageServiceProvider);
    expect(service.serviceId, 'chained(nvidia, pollinations)');
    expect(await container.read(nvidiaImageServiceProvider).isAvailable(), isTrue);
  });

  test('Anahtar yoksa NVIDIA atlanır ama üretim Pollinations ile çalışır',
      () async {
    final container = ProviderContainer(overrides: [
      appSettingsProvider.overrideWith((ref) async => _settings(key: '')),
    ]);
    addTearDown(container.dispose);
    await container.read(appSettingsProvider.future);

    expect(await container.read(nvidiaImageServiceProvider).isAvailable(), isFalse);
    expect(await container.read(aiImageServiceProvider).isAvailable(), isTrue);
  });
}
