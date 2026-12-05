// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navExplore => 'استكشاف';

  @override
  String get navCategories => 'الفئات';

  @override
  String get navFavorites => 'المفضلة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get premiumSection => 'بريميوم';

  @override
  String get themeSection => 'المظهر';

  @override
  String get aboutSection => 'حول';

  @override
  String get themeLight => 'الوضع الفاتح';

  @override
  String get themeDark => 'الوضع الداكن';

  @override
  String get themeAmoled => 'AMOLED (أسود نقي)';

  @override
  String themeActivated(String name) {
    return 'تم تفعيل $name';
  }

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get proUserTitle => 'مستخدم برو';

  @override
  String get proUserSubtitle => 'جميع الميزات مفعّلة';

  @override
  String get freePlanTitle => 'الخطة المجانية';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '$remaining/$limit إنشاءات بالذكاء الاصطناعي يوميًا';
  }

  @override
  String get upgradeToPro => 'الترقية إلى برو';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'افتح إنشاء الخلفيات بالذكاء الاصطناعي';

  @override
  String get featureNvidiaTitle => 'الإنشاء بالذكاء الاصطناعي';

  @override
  String get featureNvidiaDesc =>
      'أنشئ خلفية أحلامك في ثوانٍ باستخدام الذكاء الاصطناعي';

  @override
  String get featureStylesTitle => 'جميع الأنماط الفنية';

  @override
  String get featureStylesDesc =>
      'أكثر من 10 أنماط: واقعي، أنمي، سايبربانك، خيالي والمزيد';

  @override
  String get featureAdFreeTitle => 'تجربة بدون إعلانات';

  @override
  String get featureAdFreeDesc =>
      'تُزال البانرات وجميع الإعلانات لاستخدام دون انقطاع';

  @override
  String get featureApplyTitle => 'طبّق بلمسة واحدة';

  @override
  String get featureApplyDesc =>
      'اجعل صورتك خلفية للشاشة الرئيسية/القفل، حمّلها أو شاركها';

  @override
  String get aiLockedNotice =>
      'إنشاء الخلفيات بالذكاء الاصطناعي مقفل حاليًا. افتحه مع برو.';

  @override
  String get monthlyPro => 'برو شهري';

  @override
  String get monthlyProSubtitle => 'الدفع مرة كل شهر';

  @override
  String get yearlyPro => 'برو سنوي';

  @override
  String get yearlyProSubtitle => 'أفضل قيمة - وفّر 40%';

  @override
  String get restorePurchase => 'استعادة الشراء';

  @override
  String get subscriptionAutoRenew =>
      'يتجدد الاشتراك تلقائيًا. يمكنك الإلغاء في أي وقت.';

  @override
  String get productsLoadError =>
      'تعذّر تحميل المنتجات. يرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get purchaseInProgress => 'جارٍ إتمام الشراء...';

  @override
  String get upgradedToProMessage => 'لقد ترقّيت إلى برو! شكرًا لك.';

  @override
  String get restoringPurchases => 'جارٍ استعادة المشتريات...';

  @override
  String get aiStudioTitle => 'استوديو الذكاء الاصطناعي';

  @override
  String get aiStudioSubtitle =>
      'صِف خلفيتك المثالية ودع الذكاء الاصطناعي يرسمها';

  @override
  String get aiPromptHint => 'مثال: غروب بنفسجي خلف جبال ضبابية…';

  @override
  String get aiSurpriseMe => 'ألهمني';

  @override
  String get aiIdeasTitle => 'استلهم فكرة';

  @override
  String get aiIdeas =>
      'غروب بنفسجي خلف جبال ضبابية|مدينة مستقبلية بأضواء النيون في ليلة ممطرة|قطة رائدة فضاء تطفو في الفضاء|معبد ياباني هادئ تحت أزهار الكرز|مناطيد هوائية فوق كابادوكيا|قناديل بحر مضيئة في أعماق المحيط|غابة مثلجة تحت الشفق القطبي|أشكال تجريدية متموجة بألوان الباستيل|أفق مضيق البوسفور في ضوء القمر|ممر ضبابي في غابة خريفية';

  @override
  String get aiStyleTitle => 'اختر نمطًا';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'هذا النمط مخصص لأعضاء Pro';

  @override
  String get aiRecentTitle => 'إبداعاتك الأخيرة';

  @override
  String get aiGenerate => 'إنشاء';

  @override
  String get aiStageUnderstanding => 'جارٍ فهم فكرتك…';

  @override
  String get aiStagePainting => 'جارٍ رسم خلفيتك…';

  @override
  String get aiStageHint => 'يستغرق ذلك عادةً من 5 إلى 15 ثانية';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return 'لديك $remaining/$limit إنشاءات مجانية اليوم';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · لديك $remaining/$limit إنشاءات اليوم';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'استخدمت إنشاء اليوم المجاني · 3 يوميًا مع Pro';

  @override
  String get aiQuotaExhaustedPro => 'نفدت إنشاءات اليوم · تتجدد غدًا';

  @override
  String get aiResultTitle => 'خلفيتك';

  @override
  String get aiPreviewHint => 'انقر لإظهار/إخفاء معاينة شاشة القفل';

  @override
  String get aiActionApply => 'تطبيق';

  @override
  String get aiActionSave => 'حفظ';

  @override
  String get aiActionShare => 'مشاركة';

  @override
  String get aiActionRegenerate => 'مجددًا';

  @override
  String get aiApplied => 'تم تطبيق الخلفية!';

  @override
  String get aiApplyFailed => 'تعذّر تطبيق الخلفية. حاول مرة أخرى.';

  @override
  String get aiSaved => 'تم الحفظ في المعرض!';

  @override
  String get aiSaveFailed => 'تعذّر الحفظ في المعرض. تأكد من منح الإذن.';

  @override
  String get aiShareText => 'أنشأتها بالذكاء الاصطناعي في تطبيق 4K-HD ✨';

  @override
  String get aiErrorTitle => 'تعذّر إنشاء الصورة';

  @override
  String get aiErrorNetwork => 'تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get aiErrorRateLimit =>
      'حاولت بسرعة كبيرة. انتظر نحو 45 ثانية ثم حاول مرة أخرى.';

  @override
  String get aiErrorUnavailable =>
      'خدمة الذكاء الاصطناعي غير متاحة الآن. حاول لاحقًا.';

  @override
  String get aiErrorGeneric => 'حدث خطأ ما. هل تحاول مرة أخرى؟';

  @override
  String get aiNotCharged => 'لا تقلق، لم يُخصم ذلك من رصيدك.';

  @override
  String get aiTryAgain => 'حاول مرة أخرى';

  @override
  String get styleRealistic => 'واقعي';

  @override
  String get styleAnime => 'أنمي';

  @override
  String get styleDigitalArt => 'فن رقمي';

  @override
  String get styleFantasy => 'خيالي';

  @override
  String get styleMinimalist => 'بسيط';

  @override
  String get styleAbstract => 'تجريدي';

  @override
  String get styleNature => 'طبيعة';

  @override
  String get styleSpace => 'فضاء';

  @override
  String get styleRetro => 'ريترو';

  @override
  String get styleWatercolor => 'ألوان مائية';

  @override
  String get previewButton => 'معاينة';

  @override
  String get previewLockScreen => 'شاشة القفل';

  @override
  String get previewHomeScreen => 'الشاشة الرئيسية';

  @override
  String get previewTapHint => 'اضغط لإخفاء الواجهة';

  @override
  String get previewApply => 'تطبيق هذه الخلفية';

  @override
  String shareWallpaperText(String url) {
    return 'وجدت هذه الخلفية في تطبيق 4K-HD Wallpapers 👉 $url';
  }

  @override
  String get supportSection => 'الدعم والمجتمع';

  @override
  String get rateApp => 'قيّم التطبيق';

  @override
  String get rateAppSubtitle => 'أعجبك؟ ادعمنا بخمس نجوم';

  @override
  String get shareApp => 'شارك مع الأصدقاء';

  @override
  String get shareAppSubtitle => 'رشّح التطبيق لمن تحب';

  @override
  String shareAppText(String url) {
    return 'آلاف الخلفيات بدقة 4K واستوديو ذكاء اصطناعي: $url';
  }

  @override
  String get telegramCommunity => 'مجتمع تيليجرام';

  @override
  String get telegramCommunitySubtitle => 'كن أول من يعرف بالخلفيات الجديدة';

  @override
  String get linkOpenFailed => 'تعذّر فتح الرابط';

  @override
  String get storageSection => 'التخزين';

  @override
  String get clearCache => 'مسح ذاكرة التخزين المؤقت';

  @override
  String cacheSize(String size) {
    return 'المستخدم: $size';
  }

  @override
  String get clearCacheConfirmTitle => 'مسح ذاكرة التخزين المؤقت؟';

  @override
  String get clearCacheConfirmBody =>
      'ستُحذف الصور التي فتحتها من هذا الجهاز. تبقى المفضلة والإعدادات كما هي، وتُنزَّل الصور مجددًا عند فتحها.';

  @override
  String get clearCacheAction => 'مسح';

  @override
  String get cancelAction => 'إلغاء';

  @override
  String get clearCacheDone => 'تم مسح ذاكرة التخزين المؤقت';

  @override
  String get savedToPhotosTitle => 'تم الحفظ في الصور';

  @override
  String get savedToPhotosHowTo =>
      'لتعيينها خلفية، افتح الصورة في تطبيق الصور، ثم اضغط على أيقونة المشاركة واختر \"استخدام كخلفية\".';

  @override
  String get okAction => 'حسنًا';
}
