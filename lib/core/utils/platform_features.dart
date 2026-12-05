import 'package:flutter/foundation.dart';

/// Platforma göre açılıp kapanan özellikler.
///
/// iOS, uygulamaların duvar kağıdını değiştirmesine izin vermez
/// (`wallpaper_manager_plus` yalnız Android'dir). App Review "duvar kağıdı
/// yap" butonu olan ama çalışmayan uygulamayı reddeder; iOS'ta bu butonlar
/// gizlenir, görsel Fotoğraflar'a kaydedilir ve kullanıcıya nasıl duvar
/// kağıdı yapacağı anlatılır.
///
/// `defaultTargetPlatform` kullanılır (dart:io `Platform` değil): testlerde
/// `debugDefaultTargetPlatformOverride` ile iOS davranışı denenebilir.
class PlatformFeatures {
  PlatformFeatures._();

  /// Uygulama içinden duvar kağıdı ayarlanabilir mi? Yalnız Android.
  static bool get canSetWallpaper =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// iOS mu? (Mağaza linkleri, reklam kimlikleri gibi ayrımlar için.)
  static bool get isIOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
}
