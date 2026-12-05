import 'package:senseriduvarkagidi/core/utils/platform_features.dart';

/// Uygulama genelinde kullanilan sabitler.
class AppConstants {
  AppConstants._();

  static const String appName = '4K-HD Duvar Kağıtları';

  // Mağaza
  static const String packageName = 'com.benim.ilk.uygulamam.senseriduvarkagidi';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=$packageName';
  static const String playStoreMarketUrl = 'market://details?id=$packageName';

  /// App Store Connect'teki sayısal "Apple ID" (uygulama kaydı açılınca
  /// App Information sayfasında görünür, ör. '6741234567').
  /// TODO(ios): App Store kaydı açılınca doldur. Boşken iOS'ta "Puanla"
  /// gizlenir ve paylaşım metinleri mağaza linki olmadan gider.
  static const String appStoreId = '';
  static const String appStoreUrl = 'https://apps.apple.com/app/id$appStoreId';
  static const String appStoreReviewUrl =
      'itms-apps://itunes.apple.com/app/id$appStoreId?action=write-review';

  /// Çalışılan platformun mağaza linki. iOS'ta Play linki PAYLAŞILMAZ
  /// (App Review başka platform linkini reddeder); App Store ID yoksa ''.
  static String get storeUrl {
    if (PlatformFeatures.isIOS) {
      return appStoreId.isEmpty ? '' : appStoreUrl;
    }
    return playStoreUrl;
  }

  /// "Puanla" için denenecek adresler (sırayla). Boşsa buton gizlenir.
  static List<String> get rateUrls {
    if (PlatformFeatures.isIOS) {
      return appStoreId.isEmpty
          ? const []
          : const [appStoreReviewUrl, appStoreUrl];
    }
    return const [playStoreMarketUrl, playStoreUrl];
  }

  // AI Generation
  static const int defaultAiDailyLimit = 3; // Pro varsayilan gunluk limit
  static const int freeAiDailyLimit = 1; // Ucretsiz kullanici gunluk deneme hakki
  static const int maxGenerationHistory = 10;

  // Retry
  static const int maxRetryAttempts = 3;
  static const List<Duration> retryDelays = [
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 4),
  ];

  // Image
  static const int thumbnailCacheWidth = 400;
  static const int thumbnailCacheHeight = 600;
  static const int fullImageCacheWidth = 800;
  static const int fullImageCacheHeight = 1200;

  /// 2 sutunlu izgaralarda bellege cozulen genislik (px). Sunucudaki 4K
  /// gorseller tam boy cozulurse kaydirma takilir ve bellek sisiyor.
  static const int gridImageCacheWidth = 600;

  // SharedPreferences keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyDeviceId = 'device_unique_id';
  static const String keyDarkMode = 'darkmode';
  static const String keyLastAiGenDate = 'last_wallpaper_date';
  static const String keyAiGenCount = 'daily_wallpaper_count';

  // Splash backgrounds
  static const List<String> splashBackgrounds = [
    'assets/images/bg1.jpeg',
    'assets/images/bg2.jpeg',
    'assets/images/bg3.jpeg',
    'assets/images/bg4.webp',
    'assets/images/bg5.jpeg',
    'assets/images/bg6.jpeg',
    'assets/images/bg7.jpg',
    'assets/images/bg8.jpeg',
  ];

  // AI Styles
  static const List<String> aiStyles = [
    'Gerçekçi',
    'Anime',
    'Soyut',
    'Fantastik',
    'Siberpunk',
    'Doğa',
  ];
}

