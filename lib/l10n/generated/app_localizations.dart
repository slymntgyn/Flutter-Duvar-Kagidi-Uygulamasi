import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('th'),
    Locale('tr'),
    Locale('zh')
  ];

  /// No description provided for @navExplore.
  ///
  /// In tr, this message translates to:
  /// **'Keşfet'**
  String get navExplore;

  /// No description provided for @navCategories.
  ///
  /// In tr, this message translates to:
  /// **'Kategoriler'**
  String get navCategories;

  /// No description provided for @navFavorites.
  ///
  /// In tr, this message translates to:
  /// **'Favoriler'**
  String get navFavorites;

  /// No description provided for @navSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get navSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @premiumSection.
  ///
  /// In tr, this message translates to:
  /// **'Premium'**
  String get premiumSection;

  /// No description provided for @themeSection.
  ///
  /// In tr, this message translates to:
  /// **'Görsel Tema'**
  String get themeSection;

  /// No description provided for @aboutSection.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında'**
  String get aboutSection;

  /// No description provided for @themeLight.
  ///
  /// In tr, this message translates to:
  /// **'Açık Tema'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In tr, this message translates to:
  /// **'Koyu Tema'**
  String get themeDark;

  /// No description provided for @themeAmoled.
  ///
  /// In tr, this message translates to:
  /// **'AMOLED (Saf Siyah)'**
  String get themeAmoled;

  /// No description provided for @themeActivated.
  ///
  /// In tr, this message translates to:
  /// **'{name} aktif edildi'**
  String themeActivated(String name);

  /// No description provided for @appVersion.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Sürümü'**
  String get appVersion;

  /// No description provided for @proUserTitle.
  ///
  /// In tr, this message translates to:
  /// **'Pro Kullanıcısı'**
  String get proUserTitle;

  /// No description provided for @proUserSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm özellikler aktif'**
  String get proUserSubtitle;

  /// No description provided for @freePlanTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz Plan'**
  String get freePlanTitle;

  /// No description provided for @dailyAiQuota.
  ///
  /// In tr, this message translates to:
  /// **'Günlük {remaining}/{limit} AI üretim hakkı'**
  String dailyAiQuota(int remaining, int limit);

  /// No description provided for @upgradeToPro.
  ///
  /// In tr, this message translates to:
  /// **'Pro\'ya Yüksel'**
  String get upgradeToPro;

  /// No description provided for @proTitle.
  ///
  /// In tr, this message translates to:
  /// **'4K-HD Pro'**
  String get proTitle;

  /// No description provided for @paywallSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka ile duvar kağıdı üretmenin kilidini aç'**
  String get paywallSubtitle;

  /// No description provided for @featureNvidiaTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay Zekâ ile Üretim'**
  String get featureNvidiaTitle;

  /// No description provided for @featureNvidiaDesc.
  ///
  /// In tr, this message translates to:
  /// **'Hayalindeki duvar kağıdını yapay zekâyla saniyeler içinde oluştur'**
  String get featureNvidiaDesc;

  /// No description provided for @featureStylesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm Sanat Stilleri'**
  String get featureStylesTitle;

  /// No description provided for @featureStylesDesc.
  ///
  /// In tr, this message translates to:
  /// **'10+ stil açılır: gerçekçi, anime, siberpunk, fantastik ve daha fazlası'**
  String get featureStylesDesc;

  /// No description provided for @featureAdFreeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Deneyim'**
  String get featureAdFreeTitle;

  /// No description provided for @featureAdFreeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Banner ve tüm reklamlar kalkar, kesintisiz kullanırsın'**
  String get featureAdFreeDesc;

  /// No description provided for @featureApplyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tek Dokunuşla Uygula'**
  String get featureApplyTitle;

  /// No description provided for @featureApplyDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ürettiğin görseli ana/kilit ekranına uygula, indir veya paylaş'**
  String get featureApplyDesc;

  /// No description provided for @aiLockedNotice.
  ///
  /// In tr, this message translates to:
  /// **'AI duvar kağıdı üretimi şu an kilitli. Pro ile hemen aç.'**
  String get aiLockedNotice;

  /// No description provided for @monthlyPro.
  ///
  /// In tr, this message translates to:
  /// **'Aylık Pro'**
  String get monthlyPro;

  /// No description provided for @monthlyProSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayda bir kez ödeme'**
  String get monthlyProSubtitle;

  /// No description provided for @yearlyPro.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık Pro'**
  String get yearlyPro;

  /// No description provided for @yearlyProSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'En iyi değer - %40 tasarruf'**
  String get yearlyProSubtitle;

  /// No description provided for @restorePurchase.
  ///
  /// In tr, this message translates to:
  /// **'Satın Alımı Geri Yükle'**
  String get restorePurchase;

  /// No description provided for @subscriptionAutoRenew.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik otomatik yenilenir. İstediğiniz zaman iptal edebilirsiniz.'**
  String get subscriptionAutoRenew;

  /// No description provided for @productsLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Ürünler yüklenemedi. Lütfen internet bağlantınızı kontrol edin.'**
  String get productsLoadError;

  /// No description provided for @retry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Dene'**
  String get retry;

  /// No description provided for @purchaseInProgress.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma işlemi sürüyor...'**
  String get purchaseInProgress;

  /// No description provided for @upgradedToProMessage.
  ///
  /// In tr, this message translates to:
  /// **'Pro\'ya yükseltildiniz! Teşekkürler.'**
  String get upgradedToProMessage;

  /// No description provided for @restoringPurchases.
  ///
  /// In tr, this message translates to:
  /// **'Satın alımlar geri yükleniyor...'**
  String get restoringPurchases;

  /// No description provided for @aiStudioTitle.
  ///
  /// In tr, this message translates to:
  /// **'AI Stüdyo'**
  String get aiStudioTitle;

  /// No description provided for @aiStudioSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hayalindeki duvar kağıdını anlat, yapay zekâ çizsin'**
  String get aiStudioSubtitle;

  /// No description provided for @aiPromptHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Sisli dağların ardında mor bir gün batımı…'**
  String get aiPromptHint;

  /// No description provided for @aiSurpriseMe.
  ///
  /// In tr, this message translates to:
  /// **'Bana fikir ver'**
  String get aiSurpriseMe;

  /// No description provided for @aiIdeasTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlham al'**
  String get aiIdeasTitle;

  /// 10 fikir, '|' ile ayrılmış. Çevirirken ayırıcıyı koru.
  ///
  /// In tr, this message translates to:
  /// **'Sisli dağların ardında mor bir gün batımı|Yağmurlu gecede neon ışıklı futuristik şehir|Uzayda süzülen astronot kedi|Kiraz çiçekleri altında huzurlu bir Japon tapınağı|Kapadokya üzerinde süzülen sıcak hava balonları|Okyanus derinliklerinde parlayan denizanaları|Kuzey ışıkları altında karlı bir orman|Pastel tonlarda yumuşak dalgalı soyut şekiller|Ay ışığında İstanbul Boğazı silueti|Sonbahar ormanında sisli bir patika'**
  String get aiIdeas;

  /// No description provided for @aiStyleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Stil seç'**
  String get aiStyleTitle;

  /// No description provided for @aiProBadge.
  ///
  /// In tr, this message translates to:
  /// **'PRO'**
  String get aiProBadge;

  /// No description provided for @aiStyleLocked.
  ///
  /// In tr, this message translates to:
  /// **'Bu stil Pro üyelere özel'**
  String get aiStyleLocked;

  /// No description provided for @aiRecentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Son üretimlerin'**
  String get aiRecentTitle;

  /// No description provided for @aiGenerate.
  ///
  /// In tr, this message translates to:
  /// **'Oluştur'**
  String get aiGenerate;

  /// No description provided for @aiStageUnderstanding.
  ///
  /// In tr, this message translates to:
  /// **'Fikrin anlaşılıyor…'**
  String get aiStageUnderstanding;

  /// No description provided for @aiStagePainting.
  ///
  /// In tr, this message translates to:
  /// **'Duvar kağıdın çiziliyor…'**
  String get aiStagePainting;

  /// No description provided for @aiStageHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu genellikle 5-15 saniye sürer'**
  String get aiStageHint;

  /// No description provided for @aiQuotaFree.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {remaining}/{limit} ücretsiz hakkın var'**
  String aiQuotaFree(int remaining, int limit);

  /// No description provided for @aiQuotaPro.
  ///
  /// In tr, this message translates to:
  /// **'Pro · Bugün {remaining}/{limit} hakkın var'**
  String aiQuotaPro(int remaining, int limit);

  /// No description provided for @aiQuotaExhaustedFree.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü ücretsiz hakkını kullandın · Pro ile günde 3'**
  String get aiQuotaExhaustedFree;

  /// No description provided for @aiQuotaExhaustedPro.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü hakların doldu · yarın yenilenir'**
  String get aiQuotaExhaustedPro;

  /// No description provided for @aiResultTitle.
  ///
  /// In tr, this message translates to:
  /// **'Senin duvar kağıdın'**
  String get aiResultTitle;

  /// No description provided for @aiPreviewHint.
  ///
  /// In tr, this message translates to:
  /// **'Kilit ekranı önizlemesini aç/kapat için dokun'**
  String get aiPreviewHint;

  /// No description provided for @aiActionApply.
  ///
  /// In tr, this message translates to:
  /// **'Uygula'**
  String get aiActionApply;

  /// No description provided for @aiActionSave.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get aiActionSave;

  /// No description provided for @aiActionShare.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get aiActionShare;

  /// No description provided for @aiActionRegenerate.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden'**
  String get aiActionRegenerate;

  /// No description provided for @aiApplied.
  ///
  /// In tr, this message translates to:
  /// **'Duvar kağıdı uygulandı!'**
  String get aiApplied;

  /// No description provided for @aiApplyFailed.
  ///
  /// In tr, this message translates to:
  /// **'Duvar kağıdı uygulanamadı. Tekrar dene.'**
  String get aiApplyFailed;

  /// No description provided for @aiSaved.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye kaydedildi!'**
  String get aiSaved;

  /// No description provided for @aiSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye kaydedilemedi. İzin verdiğinden emin ol.'**
  String get aiSaveFailed;

  /// No description provided for @aiShareText.
  ///
  /// In tr, this message translates to:
  /// **'4K-HD Duvar Kağıtları ile yapay zekâyla oluşturdum ✨'**
  String get aiShareText;

  /// No description provided for @aiErrorTitle.
  ///
  /// In tr, this message translates to:
  /// **'Görsel oluşturulamadı'**
  String get aiErrorTitle;

  /// No description provided for @aiErrorNetwork.
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantını kontrol edip tekrar dene.'**
  String get aiErrorNetwork;

  /// No description provided for @aiErrorRateLimit.
  ///
  /// In tr, this message translates to:
  /// **'Çok hızlı denedin. Yaklaşık 45 saniye bekleyip tekrar dene.'**
  String get aiErrorRateLimit;

  /// No description provided for @aiErrorUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'AI servisi şu an kullanılamıyor. Biraz sonra tekrar dene.'**
  String get aiErrorUnavailable;

  /// No description provided for @aiErrorGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Bir şeyler ters gitti. Tekrar dener misin?'**
  String get aiErrorGeneric;

  /// No description provided for @aiNotCharged.
  ///
  /// In tr, this message translates to:
  /// **'Merak etme, hakkından düşülmedi.'**
  String get aiNotCharged;

  /// No description provided for @aiTryAgain.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get aiTryAgain;

  /// No description provided for @styleRealistic.
  ///
  /// In tr, this message translates to:
  /// **'Gerçekçi'**
  String get styleRealistic;

  /// No description provided for @styleAnime.
  ///
  /// In tr, this message translates to:
  /// **'Anime'**
  String get styleAnime;

  /// No description provided for @styleDigitalArt.
  ///
  /// In tr, this message translates to:
  /// **'Dijital Sanat'**
  String get styleDigitalArt;

  /// No description provided for @styleFantasy.
  ///
  /// In tr, this message translates to:
  /// **'Fantastik'**
  String get styleFantasy;

  /// No description provided for @styleMinimalist.
  ///
  /// In tr, this message translates to:
  /// **'Minimalist'**
  String get styleMinimalist;

  /// No description provided for @styleAbstract.
  ///
  /// In tr, this message translates to:
  /// **'Soyut'**
  String get styleAbstract;

  /// No description provided for @styleNature.
  ///
  /// In tr, this message translates to:
  /// **'Doğa'**
  String get styleNature;

  /// No description provided for @styleSpace.
  ///
  /// In tr, this message translates to:
  /// **'Uzay'**
  String get styleSpace;

  /// No description provided for @styleRetro.
  ///
  /// In tr, this message translates to:
  /// **'Retro'**
  String get styleRetro;

  /// No description provided for @styleWatercolor.
  ///
  /// In tr, this message translates to:
  /// **'Suluboya'**
  String get styleWatercolor;

  /// No description provided for @previewButton.
  ///
  /// In tr, this message translates to:
  /// **'Önizle'**
  String get previewButton;

  /// No description provided for @previewLockScreen.
  ///
  /// In tr, this message translates to:
  /// **'Kilit ekranı'**
  String get previewLockScreen;

  /// No description provided for @previewHomeScreen.
  ///
  /// In tr, this message translates to:
  /// **'Ana ekran'**
  String get previewHomeScreen;

  /// No description provided for @previewTapHint.
  ///
  /// In tr, this message translates to:
  /// **'Arayüzü gizlemek için dokun'**
  String get previewTapHint;

  /// No description provided for @previewApply.
  ///
  /// In tr, this message translates to:
  /// **'Bu duvar kağıdını uygula'**
  String get previewApply;

  /// No description provided for @shareWallpaperText.
  ///
  /// In tr, this message translates to:
  /// **'Bu duvar kağıdını 4K-HD Duvar Kağıtları uygulamasında buldum 👉 {url}'**
  String shareWallpaperText(String url);

  /// No description provided for @supportSection.
  ///
  /// In tr, this message translates to:
  /// **'Destek ve Topluluk'**
  String get supportSection;

  /// No description provided for @rateApp.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı Puanla'**
  String get rateApp;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Beğendiysen 5 yıldızla destek ol'**
  String get rateAppSubtitle;

  /// No description provided for @shareApp.
  ///
  /// In tr, this message translates to:
  /// **'Arkadaşınla Paylaş'**
  String get shareApp;

  /// No description provided for @shareAppSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı sevdiklerine öner'**
  String get shareAppSubtitle;

  /// No description provided for @shareAppText.
  ///
  /// In tr, this message translates to:
  /// **'Binlerce 4K duvar kağıdı ve yapay zekâ stüdyosu: {url}'**
  String shareAppText(String url);

  /// No description provided for @telegramCommunity.
  ///
  /// In tr, this message translates to:
  /// **'Telegram Topluluğu'**
  String get telegramCommunity;

  /// No description provided for @telegramCommunitySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni duvar kağıtlarından ilk sen haberdar ol'**
  String get telegramCommunitySubtitle;

  /// No description provided for @linkOpenFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı açılamadı'**
  String get linkOpenFailed;

  /// No description provided for @storageSection.
  ///
  /// In tr, this message translates to:
  /// **'Depolama'**
  String get storageSection;

  /// No description provided for @clearCache.
  ///
  /// In tr, this message translates to:
  /// **'Önbelleği Temizle'**
  String get clearCache;

  /// No description provided for @cacheSize.
  ///
  /// In tr, this message translates to:
  /// **'{size} kullanılıyor'**
  String cacheSize(String size);

  /// No description provided for @clearCacheConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Önbellek temizlensin mi?'**
  String get clearCacheConfirmTitle;

  /// No description provided for @clearCacheConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Daha önce açtığın görseller cihazdan silinir. Favorilerin ve ayarların korunur; görseller tekrar açıldığında yeniden indirilir.'**
  String get clearCacheConfirmBody;

  /// No description provided for @clearCacheAction.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get clearCacheAction;

  /// No description provided for @cancelAction.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancelAction;

  /// No description provided for @clearCacheDone.
  ///
  /// In tr, this message translates to:
  /// **'Önbellek temizlendi'**
  String get clearCacheDone;

  /// No description provided for @savedToPhotosTitle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraflar\'a kaydedildi'**
  String get savedToPhotosTitle;

  /// iOS: uygulama duvar kağıdı ayarlayamaz; kaydettikten sonra kullanıcıya Fotoğraflar > Paylaş > Duvar Kağıdı Olarak Kullan yolu anlatılır.
  ///
  /// In tr, this message translates to:
  /// **'Duvar kağıdı yapmak için Fotoğraflar uygulamasında görseli aç, Paylaş simgesine dokun ve \"Duvar Kağıdı Olarak Kullan\"ı seç.'**
  String get savedToPhotosHowTo;

  /// No description provided for @okAction.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get okAction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fr',
        'ja',
        'ko',
        'th',
        'tr',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
