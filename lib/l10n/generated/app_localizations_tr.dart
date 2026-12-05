// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navExplore => 'Keşfet';

  @override
  String get navCategories => 'Kategoriler';

  @override
  String get navFavorites => 'Favoriler';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get premiumSection => 'Premium';

  @override
  String get themeSection => 'Görsel Tema';

  @override
  String get aboutSection => 'Hakkında';

  @override
  String get themeLight => 'Açık Tema';

  @override
  String get themeDark => 'Koyu Tema';

  @override
  String get themeAmoled => 'AMOLED (Saf Siyah)';

  @override
  String themeActivated(String name) {
    return '$name aktif edildi';
  }

  @override
  String get appVersion => 'Uygulama Sürümü';

  @override
  String get proUserTitle => 'Pro Kullanıcısı';

  @override
  String get proUserSubtitle => 'Tüm özellikler aktif';

  @override
  String get freePlanTitle => 'Ücretsiz Plan';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return 'Günlük $remaining/$limit AI üretim hakkı';
  }

  @override
  String get upgradeToPro => 'Pro\'ya Yüksel';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle =>
      'Yapay zeka ile duvar kağıdı üretmenin kilidini aç';

  @override
  String get featureNvidiaTitle => 'Yapay Zekâ ile Üretim';

  @override
  String get featureNvidiaDesc =>
      'Hayalindeki duvar kağıdını yapay zekâyla saniyeler içinde oluştur';

  @override
  String get featureStylesTitle => 'Tüm Sanat Stilleri';

  @override
  String get featureStylesDesc =>
      '10+ stil açılır: gerçekçi, anime, siberpunk, fantastik ve daha fazlası';

  @override
  String get featureAdFreeTitle => 'Reklamsız Deneyim';

  @override
  String get featureAdFreeDesc =>
      'Banner ve tüm reklamlar kalkar, kesintisiz kullanırsın';

  @override
  String get featureApplyTitle => 'Tek Dokunuşla Uygula';

  @override
  String get featureApplyDesc =>
      'Ürettiğin görseli ana/kilit ekranına uygula, indir veya paylaş';

  @override
  String get aiLockedNotice =>
      'AI duvar kağıdı üretimi şu an kilitli. Pro ile hemen aç.';

  @override
  String get monthlyPro => 'Aylık Pro';

  @override
  String get monthlyProSubtitle => 'Ayda bir kez ödeme';

  @override
  String get yearlyPro => 'Yıllık Pro';

  @override
  String get yearlyProSubtitle => 'En iyi değer - %40 tasarruf';

  @override
  String get restorePurchase => 'Satın Alımı Geri Yükle';

  @override
  String get subscriptionAutoRenew =>
      'Abonelik otomatik yenilenir. İstediğiniz zaman iptal edebilirsiniz.';

  @override
  String get productsLoadError =>
      'Ürünler yüklenemedi. Lütfen internet bağlantınızı kontrol edin.';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get purchaseInProgress => 'Satın alma işlemi sürüyor...';

  @override
  String get upgradedToProMessage => 'Pro\'ya yükseltildiniz! Teşekkürler.';

  @override
  String get restoringPurchases => 'Satın alımlar geri yükleniyor...';

  @override
  String get aiStudioTitle => 'AI Stüdyo';

  @override
  String get aiStudioSubtitle =>
      'Hayalindeki duvar kağıdını anlat, yapay zekâ çizsin';

  @override
  String get aiPromptHint => 'Örn: Sisli dağların ardında mor bir gün batımı…';

  @override
  String get aiSurpriseMe => 'Bana fikir ver';

  @override
  String get aiIdeasTitle => 'İlham al';

  @override
  String get aiIdeas =>
      'Sisli dağların ardında mor bir gün batımı|Yağmurlu gecede neon ışıklı futuristik şehir|Uzayda süzülen astronot kedi|Kiraz çiçekleri altında huzurlu bir Japon tapınağı|Kapadokya üzerinde süzülen sıcak hava balonları|Okyanus derinliklerinde parlayan denizanaları|Kuzey ışıkları altında karlı bir orman|Pastel tonlarda yumuşak dalgalı soyut şekiller|Ay ışığında İstanbul Boğazı silueti|Sonbahar ormanında sisli bir patika';

  @override
  String get aiStyleTitle => 'Stil seç';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'Bu stil Pro üyelere özel';

  @override
  String get aiRecentTitle => 'Son üretimlerin';

  @override
  String get aiGenerate => 'Oluştur';

  @override
  String get aiStageUnderstanding => 'Fikrin anlaşılıyor…';

  @override
  String get aiStagePainting => 'Duvar kağıdın çiziliyor…';

  @override
  String get aiStageHint => 'Bu genellikle 5-15 saniye sürer';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return 'Bugün $remaining/$limit ücretsiz hakkın var';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · Bugün $remaining/$limit hakkın var';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'Bugünkü ücretsiz hakkını kullandın · Pro ile günde 3';

  @override
  String get aiQuotaExhaustedPro => 'Bugünkü hakların doldu · yarın yenilenir';

  @override
  String get aiResultTitle => 'Senin duvar kağıdın';

  @override
  String get aiPreviewHint => 'Kilit ekranı önizlemesini aç/kapat için dokun';

  @override
  String get aiActionApply => 'Uygula';

  @override
  String get aiActionSave => 'Kaydet';

  @override
  String get aiActionShare => 'Paylaş';

  @override
  String get aiActionRegenerate => 'Yeniden';

  @override
  String get aiApplied => 'Duvar kağıdı uygulandı!';

  @override
  String get aiApplyFailed => 'Duvar kağıdı uygulanamadı. Tekrar dene.';

  @override
  String get aiSaved => 'Galeriye kaydedildi!';

  @override
  String get aiSaveFailed =>
      'Galeriye kaydedilemedi. İzin verdiğinden emin ol.';

  @override
  String get aiShareText =>
      '4K-HD Duvar Kağıtları ile yapay zekâyla oluşturdum ✨';

  @override
  String get aiErrorTitle => 'Görsel oluşturulamadı';

  @override
  String get aiErrorNetwork => 'İnternet bağlantını kontrol edip tekrar dene.';

  @override
  String get aiErrorRateLimit =>
      'Çok hızlı denedin. Yaklaşık 45 saniye bekleyip tekrar dene.';

  @override
  String get aiErrorUnavailable =>
      'AI servisi şu an kullanılamıyor. Biraz sonra tekrar dene.';

  @override
  String get aiErrorGeneric => 'Bir şeyler ters gitti. Tekrar dener misin?';

  @override
  String get aiNotCharged => 'Merak etme, hakkından düşülmedi.';

  @override
  String get aiTryAgain => 'Tekrar dene';

  @override
  String get styleRealistic => 'Gerçekçi';

  @override
  String get styleAnime => 'Anime';

  @override
  String get styleDigitalArt => 'Dijital Sanat';

  @override
  String get styleFantasy => 'Fantastik';

  @override
  String get styleMinimalist => 'Minimalist';

  @override
  String get styleAbstract => 'Soyut';

  @override
  String get styleNature => 'Doğa';

  @override
  String get styleSpace => 'Uzay';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleWatercolor => 'Suluboya';

  @override
  String get previewButton => 'Önizle';

  @override
  String get previewLockScreen => 'Kilit ekranı';

  @override
  String get previewHomeScreen => 'Ana ekran';

  @override
  String get previewTapHint => 'Arayüzü gizlemek için dokun';

  @override
  String get previewApply => 'Bu duvar kağıdını uygula';

  @override
  String shareWallpaperText(String url) {
    return 'Bu duvar kağıdını 4K-HD Duvar Kağıtları uygulamasında buldum 👉 $url';
  }

  @override
  String get supportSection => 'Destek ve Topluluk';

  @override
  String get rateApp => 'Uygulamayı Puanla';

  @override
  String get rateAppSubtitle => 'Beğendiysen 5 yıldızla destek ol';

  @override
  String get shareApp => 'Arkadaşınla Paylaş';

  @override
  String get shareAppSubtitle => 'Uygulamayı sevdiklerine öner';

  @override
  String shareAppText(String url) {
    return 'Binlerce 4K duvar kağıdı ve yapay zekâ stüdyosu: $url';
  }

  @override
  String get telegramCommunity => 'Telegram Topluluğu';

  @override
  String get telegramCommunitySubtitle =>
      'Yeni duvar kağıtlarından ilk sen haberdar ol';

  @override
  String get linkOpenFailed => 'Bağlantı açılamadı';

  @override
  String get storageSection => 'Depolama';

  @override
  String get clearCache => 'Önbelleği Temizle';

  @override
  String cacheSize(String size) {
    return '$size kullanılıyor';
  }

  @override
  String get clearCacheConfirmTitle => 'Önbellek temizlensin mi?';

  @override
  String get clearCacheConfirmBody =>
      'Daha önce açtığın görseller cihazdan silinir. Favorilerin ve ayarların korunur; görseller tekrar açıldığında yeniden indirilir.';

  @override
  String get clearCacheAction => 'Temizle';

  @override
  String get cancelAction => 'Vazgeç';

  @override
  String get clearCacheDone => 'Önbellek temizlendi';

  @override
  String get savedToPhotosTitle => 'Fotoğraflar\'a kaydedildi';

  @override
  String get savedToPhotosHowTo =>
      'Duvar kağıdı yapmak için Fotoğraflar uygulamasında görseli aç, Paylaş simgesine dokun ve \"Duvar Kağıdı Olarak Kullan\"ı seç.';

  @override
  String get okAction => 'Tamam';
}
