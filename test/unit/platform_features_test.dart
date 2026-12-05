import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:senseriduvarkagidi/core/constants/app_constants.dart';
import 'package:senseriduvarkagidi/core/utils/platform_features.dart';
import 'package:senseriduvarkagidi/core/widgets/saved_to_photos_dialog.dart';
import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// iOS duvar kağıdı ayarlamaya izin vermez; App Review çalışmayan
/// "duvar kağıdı yap" butonunu reddeder. Android davranışı değişmemeli.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('Android: duvar kağıdı uygulanabilir, Play linkleri kullanılır', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(PlatformFeatures.canSetWallpaper, isTrue);
    expect(AppConstants.storeUrl, AppConstants.playStoreUrl);
    expect(AppConstants.rateUrls,
        [AppConstants.playStoreMarketUrl, AppConstants.playStoreUrl]);
  });

  test('iOS: duvar kağıdı butonu yok, Play linki paylaşılmaz', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(PlatformFeatures.canSetWallpaper, isFalse);
    expect(AppConstants.storeUrl, isNot(contains('play.google.com')));
    for (final url in AppConstants.rateUrls) {
      expect(url, isNot(contains('play.google.com')));
      expect(url, isNot(startsWith('market://')));
    }
  });

  testWidgets('Kaydet sonrası iOS talimat penceresi çevrilmiş metni gösterir',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => SavedToPhotosHowToDialog.show(context),
          child: const Text('save'),
        ),
      ),
    ));
    await tester.tap(find.text('save'));
    await tester.pumpAndSettle();
    expect(find.text('Saved to Photos'), findsOneWidget);
    expect(find.textContaining('Use as Wallpaper'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byType(SavedToPhotosHowToDialog), findsNothing);
  });
}
