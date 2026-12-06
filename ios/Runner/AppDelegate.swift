import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Uygulama sahne (UIScene) yaşam döngüsünü kullanır (Info.plist'te
    // UIApplicationSceneManifest). Codemagic Xcode 27 ile derliyor ve iOS 27
    // SDK'sı sahne kullanmayan uygulamaları açılışta kapatıyor (TERS KÖŞE ve
    // Can Dostum'da TestFlight'ta yaşandı). Flutter görünümü burada henüz
    // yok: eklentiler didInitializeImplicitFlutterEngine içinde kaydedilir.
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
