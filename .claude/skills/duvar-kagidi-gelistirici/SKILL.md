---
name: duvar-kagidi-gelistirici
description: 4K-HD Duvar Kağıtları Flutter uygulamasının (senseriduvarkagidi, Google Play'de yayında) mimari haritası, geliştirme kuralları ve Play Store yayınlama süreci. C:\Projects\Flutter-Duvar-Kagidi-Uygulamasi altında HERHANGİ bir iş yaparken MUTLAKA kullan — yeni özellik, hata düzeltme, AI görsel üretimi, premium/satın alma, favoriler, kategori/duvar kağıdı ekranları, Riverpod provider, sürüm yükseltme, appbundle build, Play Store yayını, AdMob, api.suleymanturan.com backend entegrasyonu konularının herhangi biri geçtiğinde tetiklenir. Kullanıcı "duvar kağıdı uygulaması", "release al", "play store'a yükle", "versiyon artır" dese bile kullan.
---

# 4K-HD Duvar Kağıtları — Geliştirici Rehberi

Google Play'de yayında, gerçek kullanıcı tabanı olan Flutter duvar kağıdı uygulaması.
**Her değişiklik geriye dönük uyumlu olmalı.** Paket: `com.benim.ilk.uygulamam.senseriduvarkagidi`.

> NOT: `.github/copilot-instructions.md` içindeki klasör yapısı (lib/models, providers, ChangeNotifier) ESKİDİR.
> Güncel mimari aşağıdadır; çelişki olursa bu skill geçerlidir.

## Teknoloji Yığını
- Flutter 3.32.x / Dart null-safety
- State: **Riverpod** (`flutter_riverpod`) — yeni kod Riverpod ile yazılır; `provider` paketi legacy, migration sonrası kalkacak
- Mimari: Clean Architecture (feature bazlı: `data / domain / presentation`)
- HTTP: `dio` (core/network/dio_client.dart), görsel cache: `cached_network_image`
- Lokal depo: `shared_preferences` (anahtarlar `AppConstants.keyXxx`)
- Monetizasyon: `google_mobile_ads` (AdMob, App ID AndroidManifest'te) + `in_app_purchase` (premium abonelik)
- Test: `flutter_test` + `mocktail`

## Klasör Haritası (güncel)
```
lib/
├── main.dart
├── core/
│   ├── constants/        # api_constants.dart (tüm endpoint'ler), app_constants.dart
│   ├── di/providers.dart # Riverpod DI — servis/repo bağlama noktası
│   ├── errors/           # exceptions, failures, Result tipi
│   ├── network/          # dio_client, network_info
│   ├── theme/            # Material 3 tema + theme_provider
│   └── widgets/          # error_view, loading_overlay, wallpaper_location_dialog
├── features/
│   ├── ai_generation/    # AI Stüdyo (çeviri → zenginleştirme → NVIDIA/Pollinations zinciri)
│   ├── favorites/        # Favoriler
│   ├── home/             # Ana ekran (explore / categories / favorites sekmeleri)
│   ├── premium/          # Premium durum + paywall
│   ├── purchase/         # in_app_purchase servisi
│   ├── settings/         # Uygulama ayarları
│   ├── splash/           # Açılış
│   ├── user/             # Cihaz ID bazlı kullanıcı
│   └── wallpaper/        # Kategori + görsel listeleme + detay
├── ek/, model/, Screens/ # LEGACY — mümkünse dokunma, yeni kod features/ altına
test/
├── unit/                 # birim testler
└── *.dart                # provider/kural testleri
```

## Backend / API
- Tek host: `https://api.suleymanturan.com` (`ApiConstants.baseUrl`) — tüm endpoint'ler `lib/core/constants/api_constants.dart` içinde tanımlı, yeni endpoint oraya eklenir.
- Kullanıcı kimliği cihaz ID (`device_info_plus`), backend'de `/api/kullanici/{deviceId}`.

## AI Görsel Üretimi (AI Stüdyo)

**Boru hattı** (`AIGenerationNotifier.generate`):
1. `PromptTranslator` — kullanıcının fikri İngilizce'ye çevrilir (MyMemory, anahtarsız; hata/kota
   olursa orijinal metinle devam eder). Sıra: `<cihaz dili>|en` (tr/en değilse) → `tr|en` →
   `autodetect|en`; sonuç girdiyle aynıysa sonrakine geçer. **`autodetect` karaktersiz Türkçe'yi
   Azerice sanıp çevirmeden 200 döndürüyor — `tr|en` her zaman ondan önce kalmalı.** Kritik:
   modeller Türkçe'yi anlamıyor — "Dağların üzerinde gün batımı" alakasız bir kadın portresi
   üretti, aynı sahne İngilizce + şablonla konuya tam uydu.
2. `PromptEnhancer` — konu + `WallpaperStyle.descriptor` + duvar kağıdı kompozisyonu (dikey,
   üstte saat için sakin alan). Tüm sağlayıcılar bunu kullanır.
3. `aiImageServiceProvider` = `ChainedImageService[NVIDIA → Pollinations]`: NVIDIA anahtarı
   yoksa/403 ise Pollinations'a düşer.
4. Başarıda notifier kotayı + geçmişi günceller (`_recordSuccess`); hatada hak DÜŞMEZ.
- **Seed her üretimde rastgele** (`GenerationRequest.seed`). Sabit seed = aynı prompt hep aynı
  görsel; "Yeniden" butonu yeni seed'le aynı isteği tekrarlar.
- Hatalar tiplidir: `AIServiceException.kind` (`AIErrorKind.network/rateLimit/unavailable/...`).
  Ekranda mesaj metninde kelime ARAMA — türe göre seç. `DioClient` HTTP hatalarını
  `ServerException`, bağlantı hatalarını `NetworkException`'a çevirir; servisler bunları yakalamalı.
- Stiller: `domain/entities/wallpaper_style.dart` (id + isPro + İngilizce tarif). İkon/renk/ad
  `presentation/widgets/style_visuals.dart`'ta. Pro stiller: doğa, uzay, retro, suluboya.

**Sağlayıcı durumu (2026-10-17 ölçümü):**
- **NVIDIA** (`nvidia_ai_service.dart`, flux.1-dev): backend'deki anahtar **403 — ölü** (görsel ve
  LLM). Yeni anahtar konursa zincir otomatik onu kullanır. flux.1-schnell bu hesapta askıda kalıyordu.
- **Pollinations** anonim (`image.pollinations.ai/prompt`): IP başına ~45 sn'de 1 görsel (aşınca
  402 FREE_LIMIT), çıktı ~0.6 MP'ye düşer (768x1344 → 580x1015), sağ altta zorunlu filigran,
  arkadaki model "sana". Ancak yedek olarak kabul edilebilir.
- `huggingface_ai_service.dart`, `together_ai_service.dart`: yazılmış ama BAĞLANMAMIŞ, test edilmemiş
  (2026-09 denemesi, commit edilmedi).

**GÜVENLİK (çözülmedi):** AI anahtarı herkese açık `GET /api/ayar` ile dönüyor — kimlik doğrulaması
olmadan `curl` ile okunabiliyor. Ücretli bir anahtarı bu yolla koymak onu internete vermek
demek (Pollinations dokümanı da gizli `sk_` anahtarının mobil uygulamaya konmamasını söylüyor).
Doğru çözüm: backend'de `POST /api/ai/generate` proxy'si (anahtar sunucuda, günlük limit sunucuda).

**UI:** `ai_generation_screen.dart` (AI Stüdyo, koyu sürükleyici tema, alt kısımda sabit "Oluştur"
çubuğu + kota) ve `ai_result_screen.dart` (telefon çerçevesinde kilit ekranı önizlemesi, aşamalı
yükleme, Uygula/Kaydet/Paylaş/Yeniden). Renkler `StudioColors`. Metinler l10n'da (`ai*`, `style*`).
Pro kullanıcıya AI Stüdyo'da banner reklam GÖSTERİLMEZ (`premium.adFree`).
- Paywall AI vaadi sağlayıcıdan bağımsızdır ("Yapay Zekâ ile Üretim"); belirli bir marka
  (NVIDIA vb.) yazma — sağlayıcı değişince yanlış vaat olur.
- Duvar kağıdı uygulama sonucu: eklenti başarıda "Wallpaper set successfully" döner; başarıyı
  `null || isEmpty || contains('success')` ile kontrol et (eski AI ekranı `isEmpty` bekliyordu ve
  başarılı uygulamada "ayarlanamadı" hatası gösteriyordu).

## Kullanıcı Özellikleri (duvar kağıdı tarafı)
- **Önizleme:** `wallpaper_preview_screen.dart` (`WallpaperPreviewScreen.open(context, imageProvider)`
  → `true` dönerse çağıran uygulama akışını başlatır). Kilit/ana ekran katmanları ortak
  `core/widgets/wallpaper_preview_overlays.dart`'ta (AI sonuç ekranı da `LockScreenOverlay` kullanır).
  Detay ekranında üst çubuktaki "Önizle" butonu açar; "Uygula" → `WallpaperLocationDialog`.
- **Paylaşım:** görsel dosyası (`DefaultCacheManager().getSingleFile`) + `AppConstants.playStoreUrl`;
  hata olursa metin + URL'ye düşer. Mağaza adresleri `AppConstants` içinde — elle yazma.
- **Ayarlar:** Destek ve Topluluk (Puanla: önce `market://`, sonra https; Paylaş; Telegram yalnız
  backend `TELEGRAM BUTON ACIK MI`=1 ve link doluysa) + Depolama (önbellek boyutu
  `imageCacheSizeProvider`, `temp/libCachedImageData` klasörünü sayar; ana ekranda Ayarlar sekmesine
  her girişte invalidate edilir). Ayarlar ana ekranın sekmesidir: `automaticallyImplyLeading: false`,
  liste altı 100 px boşluk (extendBody alt menü + FAB).
- **Görsel çözme boyutu:** sunucuda küçük önizleme YOK, her görsel 1–4 MB 4K. Izgaralarda
  `memCacheWidth: AppConstants.gridImageCacheWidth` (600); Keşfet tam ekran → `memCacheHeight` =
  ekranın fiziksel yüksekliği. **Yalnız TEK boyut ver** — genişlik+yükseklik birlikte en-boy oranını bozar.
- **Açılış (splash):** ayarlar önce (bakım kontrolü), sonra kullanıcı/duvar kağıtları/kategoriler
  `Future.wait` ile paralel. Duvar kağıdı ve kategoriler `wallpapersProvider`/`categoriesProvider`
  üzerinden yüklenir — repo'yu doğrudan çağırma; ana ekran aynı provider'ı izlediği için aksi halde
  liste ikinci kez inip "yukleniyor" penceresi çıkıyordu. Yapay `Future.delayed` ekleme.
- **Loglar:** release'de `debugPrint` `main.dart`'ta susturulur (legacy restful sunucu cevaplarını
  ayar değerleriyle birlikte basıyordu). Log için `print` değil `debugPrint` kullan.

## Premium / Limit modeli
- **Ücretsiz: günde 1** AI üretim denemesi (`AppConstants.freeAiDailyLimit`). **Pro: günde 3** (`defaultAiDailyLimit`, backend `dailyLimit` ile override).
- İki sayaç var: `premiumProvider` (PremiumStatus) ve `dailyLimitProvider` — ikisi de free=1/pro=3 kuralına göre hizalı tutulmalı; birini değiştirirsen diğerini de kontrol et.
- Free hakkı bitince üret butonu paywall'a yönlendirir; Pro bitince "yarın tekrar deneyin" uyarısı.
- Paywall vaatleri koda bağlı ve **dürüst olmalı** (Play politikası): "sınırsız"/"4K" gibi karşılığı olmayan vaatler yazma. Mevcut vaatler: NVIDIA AI üretim, tüm stiller, reklamsız, tek dokunuşla uygula.

## Çoklu Dil (i18n)
- Flutter resmi `gen-l10n` sistemi. Yapılandırma: `l10n.yaml` (synthetic-package: false, çıktı `lib/l10n/generated/`).
- Çeviri dosyaları: `lib/l10n/app_<dil>.arb`. Şablon **app_tr.arb** (Türkçe kaynak). Desteklenen: tr, en, de, fr, es, ar, ja, ko, th, zh.
- Dil seçimi cihaz diline göre otomatik (`main.dart` → `localeResolutionCallback`), desteklenmeyen dilde **Türkçe yedek**.
- Metin kullanımı: `final l10n = AppLocalizations.of(context);` sonra `l10n.anahtarAdi`. Placeholder'lı: `l10n.dailyAiQuota(remaining, limit)`.
- **Yeni metin ekleme:** önce `app_tr.arb`'ye anahtar+değer ekle (placeholder varsa `@anahtar` metadata), sonra 9 çeviri dosyasına da ekle, `flutter gen-l10n` çalıştır. Eksik çeviri build'i kırmaz ama o dilde Türkçe/şablon görünür.
- **Lokalize EDİLEN ekranlar:** alt menü (home_screen), Ayarlar (settings_screen), Premium/paywall, AI Stüdyo + sonuç ekranı, önizleme ekranı, detaydaki "Önizle" + paylaşım metni. **Henüz Türkçe sabit:** ana sekmeler (explore/categories/favorites_tab), detay ekranı, splash, `WallpaperLocationDialog`. Bunları çevirirken aynı pattern'i uygula.
- Liste metinleri (ör. `aiIdeas`) tek anahtarda `|` ile ayrılır; çeviride ayırıcı korunmalı.
- Emülatörde test: cihaz dilini değiştir (veya varsayılan en-US emülatörde app otomatik İngilizce açılır). Root yoksa `setprop locale` çalışmaz; farklı dili Ayarlar UI'dan seç.

## Kod Kuralları
- `var` yerine açık tip; `final` tercih et
- Her `async` fonksiyonda hata yakalama; hatalar `core/errors` tiplerine map edilir, kullanıcıya Türkçe mesaj (`error_message_mapper.dart`)
- Async gap sonrası `BuildContext` kullanma — `mounted` kontrol et
- Mümkün her yerde `const` constructor; her Controller/StreamSubscription `dispose()` edilmeli
- API anahtarı / AdMob ID string literal yazılmaz
- Kullanıcıya görünen metinler Türkçe

## Doğrulama (her değişiklikten sonra)
```
flutter analyze          # sıfır issue beklenir (~1-2 dk sürer)
flutter test             # tüm testler geçmeli
```
Yeni hata düzeltmesi/özellik için mümkünse `test/unit/` altına test ekle.
**UI değiştiren her işte** kod doğru derlense bile emülatörde görsel olarak doğrula
(aşağıdaki bölüm) — analyze/test layout taşması, güvenli-alan sorunu, hizalama
bozukluğu gibi kullanıcının gördüğü hataları YAKALAMAZ.

## Emülatörde Çalıştırma ve Görsel Doğrulama (UI ÖNEMLİDİR)

Kullanıcı görünümü öncelikli — her UI değişikliği emülatörde gerçek ekranda görülmeli.

**Ortam:**
- Emülatör: `Medium_Phone_API_36` (Android 16 / API 36, 1080x2400). Başlat:
  `flutter emulators --launch Medium_Phone_API_36`
- adb yolu (PATH'te değil): `C:\Users\Suleyman\AppData\Local\Android\Sdk\platform-tools\adb.exe`
- Git Bash'te adb'ye shell yolu geçerken `MSYS_NO_PATHCONV=1` kullan (yoksa `/data` → `C:/Program Files/...` olur).

**Kurulum tuzağı:** Bu emülatörün `/data` bölümü küçük (~5.8G) ve sık dolu olur;
`flutter run` "not enough space / Requested internal only" ile install aşamasında patlayabilir.
Çözüm: APK'yı ayrı derleyip doğrudan kur (streamed install daha az geçici alan ister):
```
flutter build apk --debug
ADB="C:/Users/Suleyman/AppData/Local/Android/Sdk/platform-tools/adb.exe"
MSYS_NO_PATHCONV=1 "$ADB" -s emulator-5554 install -r -d build/app/outputs/flutter-apk/app-debug.apk
MSYS_NO_PATHCONV=1 "$ADB" -s emulator-5554 shell monkey -p com.benim.ilk.uygulamam.senseriduvarkagidi -c android.intent.category.LAUNCHER 1
```
Debug (210 MB) ve profile (~53 MB) APK genelde sığmaz; **release x64** kullan:
`flutter build apk --release --target-platform android-x64` (27 MB). `-r` ile sığmazsa önce
uygulamayı `uninstall` et (yalnız bu uygulamanın verisi gider). Release'de `debugPrint` susturulduğu
için geçici teşhis gerekirse `print` ekle ve İŞ BİTİNCE SİL.
Alan dolarsa `pm trim-caches` genelde işe yaramaz; gerekirse eski test APK'larını kaldır
(kullanıcının diğer uygulamalarının verisini silmek riskli — önce kullanıcıya sor).

**Ekran görüntüsü alıp gezinme:**
```
MSYS_NO_PATHCONV=1 "$ADB" -s emulator-5554 shell screencap -p /sdcard/ss.png
MSYS_NO_PATHCONV=1 "$ADB" -s emulator-5554 pull /sdcard/ss.png <scratchpad>/ss.png
MSYS_NO_PATHCONV=1 "$ADB" -s emulator-5554 shell input tap <x> <y>   # koordinat = cihazın gerçek px'i (1080x2400)
```
`adb exec-out screencap -p > dosya.png` tek adımda çeker. `uiautomator dump` animasyonlu ekranda
(splash, Keşfet) dakikalarca bekleyebilir — süre ölçümünde kullanma; uygulamanın aktivitesi
`<paket>/.MainActivity` (com.example... DEĞİL).
Alt nav sekmeleri (gerçek px): Keşfet ~110,2280 · Kategoriler ~342,2274 · Favoriler ~735,2280 · Ayarlar ~960,2280 · AI FAB (orta) ~540,2170.

**UI kalite kontrol listesi (her ekranda bak):**
- Debug build'de kırmızı/sarı **"BOTTOM/RIGHT OVERFLOWED BY N PIXELS"** taşma bandı var mı?
- Sabit `height` + `SafeArea`/gesture-nav kombinasyonu taşma yapıyor mu? (alt inset'i yüksekliğe ekle: `height: 80 + MediaQuery.of(context).padding.bottom`)
- Kayan/örtüşen widget'lar (FAB metnin üstüne biniyor mu?)
- Ekranda gösterilen dinamik veri sabit kodlanmış mı? (ör. sürüm, sayaç)
- Açık/Koyu/AMOLED temaların üçünde de okunaklı mı?

## Play Store Yayınlama Süreci

İmzalama hazırdır: `android/key.properties` + `android/app/upload-keystore.jks` (repoya commit etme, .gitignore'da olmalı).

1. **Sürüm artır** — `pubspec.yaml` içindeki `version: X.Y.Z+N`:
   - Hata düzeltme → patch artar (1.0.39 → 1.0.40), özellik → minor artar
   - Build numarası `+N` HER yayında mutlaka +1 artar (Play Console aynı versionCode'u reddeder)
2. **Doğrula** — `flutter analyze` + `flutter test` temiz olmalı
3. **Build al**:
   ```
   flutter build appbundle --release
   ```
   Çıktı: `build\app\outputs\bundle\release\app-release.aab`
4. **Commit + tag** — sürüm artışını commit et (mevcut gelenek: kısa Türkçe mesajlar)
5. **Play Console'a yükle** — kullanıcı https://play.google.com/console üzerinden .aab dosyasını
   yeni sürüm (production/internal test) olarak yükler; sürüm notlarını Türkçe hazırla ve kullanıcıya ver.
   Claude Play Console'a otomatik yükleme yapmaz — dosya yolunu ve sürüm notlarını hazırlayıp teslim eder.

### Play politika hatırlatmaları
- targetSdk 36 / minSdk 24 — Play'in güncel targetSdk şartını sürüm yükseltmeden önce kontrol et
- İzinsiz arka plan veri toplama yok; reklam içerik gibi gösterilmez; telifsiz görsel kullanılmaz
- Premium/abonelik akışı değişirse Play Billing politikalarını gözden geçir
- **Medya izinleri (KRİTİK):** Uygulama kullanıcı medyasını OKUMAZ, yalnızca görsel
  KAYDEDER. Galeriye kaydetme `gal` paketi + `GallerySaver` ile yapılır (MediaStore,
  READ_MEDIA_* istemez). **`photo_manager`'ı GERİ EKLEME** — READ_MEDIA_IMAGES/VIDEO
  beyan ediyor ve Play "Foto/Video izin politikası" ile sürümü REDDEDER (2026-07'de oldu).
  AndroidManifest'te READ_MEDIA_*, READ_EXTERNAL_STORAGE bulunmamalı; WRITE_EXTERNAL_STORAGE
  yalnız `maxSdkVersion="28"` ile olabilir. `wallpaper_manager_plus` READ_EXTERNAL_STORAGE
  ekliyor → manifest'te `tools:node="remove"` ile kaldırılmış durumda; koru.
  Build sonrası `merged_manifest/release/.../AndroidManifest.xml` içinde READ_MEDIA/READ_EXTERNAL
  olmadığını doğrula.

## iOS / App Store (Codemagic)
- Mac yok: iOS derlemesi `codemagic.yaml` ile Codemagic'te (kişisel hesap, `mac_mini_m2`).
  `ios-check` = imzasız derleme kontrolü, `ios-testflight` = imzalı IPA + TestFlight.
  Flutter sürümü yaml'da sabit (3.47.7) — yerel SDK değişirse orayı da güncelle.
- Bundle ID Android'le aynı: `com.benim.ilk.uygulamam.senseriduvarkagidi`. Min iOS 15.0
  (pbxproj + `ios/Podfile`), yalnız iPhone (`TARGETED_DEVICE_FAMILY = 1`), yalnız dikey.
- **iOS duvar kağıdı ayarlamaya izin vermez.** `PlatformFeatures.canSetWallpaper` (yalnız Android)
  false iken tüm "Duvar Kağıdı Yap/Uygula" butonları gizlenir; Kaydet sonrası
  `SavedToPhotosHowToDialog` (Fotoğraflar → Paylaş → Duvar Kağıdı Olarak Kullan) açılır.
  Yeni bir "uygula" butonu eklersen aynı koşulu koy — yoksa App Review reddeder.
- Mağaza linkleri: `AppConstants.storeUrl` / `rateUrls` platforma göre seçer; iOS'ta Play linki
  paylaşma. `AppConstants.appStoreId` = 6843751692 (App Store Connect kaydı "Turan Duvar Kağıdı", SKU senseriduvarkagidi).
- AdMob: Info.plist `GADApplicationIdentifier` şimdilik Google TEST kimliği — gerçek iOS App ID ile
  değiştir. iOS reklam birimleri backend'de `IOS BANNER REKLAM ID` / `IOS ODULLU REKLAM ID`;
  boşsa iOS'ta reklam yüklenmez. ATT istenmiyor (IDFA yok, kişiselleştirilmemiş reklam).
- **UIScene zorunlu:** Codemagic Xcode 27 ile derliyor; iOS 27 SDK'sı sahne yaşam döngüsü olmayan
  uygulamayı açılışta kapatıyor (TERS KÖŞE ve Can Dostum TestFlight'ta çöktü). Info.plist'te
  `UIApplicationSceneManifest` (FlutterSceneDelegate) var; eklentiler `AppDelegate` içinde
  `didInitializeImplicitFlutterEngine`'de kaydedilir — `didFinishLaunching`'e GERİ TAŞIMA.
- **SPM kapalı** (`pubspec.yaml` → `flutter: config: enable-swift-package-manager: false`):
  google_mobile_ads 5.x yalnız CocoaPods. Bu yüzden `ios/Podfile` gerekli; SPM'e geçilirse
  (google_mobile_ads yükseltilince) Podfile silinmeli, yoksa "sandbox is not in sync" hatası.
- iOS simgeleri Android'in 192 px simgesinden büyütüldü (bulanık); 1024x1024 orijinal gelince yenile.

## Bilinen Tuzaklar
- **`MainActivity.kt` önbellekli Flutter motoru kullanır — düz `FlutterActivity()`'ye geri DÖNDÜRME.**
  Android 12+ duvar kağıdı değişince Material You renkleri değişir ve aktivite yeniden başlatılır
  (manifest `configChanges` bunu engelleyemez). Varsayılan FlutterActivity motoru da yok ettiği için
  uygulama splash'ten baştan açılıyor, "uygulandı" mesajı hiç görünmüyordu. Motor yalnız
  `isChangingConfigurations` iken korunur; normal çıkışta yok edilip önbellekten silinir.
  Test: `adb shell settings put secure font_weight_adjustment 300` aktiviteyi zorla yeniden başlatır
  (sonra `0` ile geri al) — uygulama bulunduğu ekranda kalmalı.
- Taşma testleri: `test/widget/ai_studio_layout_test.dart` ve `ux_features_layout_test.dart`
  (önizleme + Ayarlar) ekranları 360x640, %130 yazı, tr/de/ar
  ile çizer; taşma olursa düşer. Emülatörde debug APK (210 MB) yer yetmediği için kurulamıyor —
  görsel kontrol release APK ile, taşma kontrolü bu testle yapılır.
- `lib/ek/`, `lib/model/`, `lib/Screens/` legacy klasörlerdir; buradaki kod `features/` ile paralel yaşıyor — davranış değiştirirken iki tarafı da kontrol et.
- Bazı kullanıcı metinleri bilinçli olarak Türkçe karaktersiz yazılmış ("Gunluk limitiniz doldu") — mevcut dosyanın stilini koru, toplu "düzeltme" yapma.
- `wallpaper_manager_plus` major sürüm geride (1.x kullanılıyor, 2.x mevcut) — yükseltme davranış kırabilir, bilinçli karar olmadan yükseltme.
- Ekranda gösterilen sürüm bir dönem `settings_screen.dart` içinde sabit kodluydu; artık `appVersionProvider` (package_info_plus) ile pubspec'ten dinamik okunuyor — tekrar sabit string yazma.
