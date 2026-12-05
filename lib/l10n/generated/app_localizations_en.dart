// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navExplore => 'Explore';

  @override
  String get navCategories => 'Categories';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navSettings => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get premiumSection => 'Premium';

  @override
  String get themeSection => 'Appearance';

  @override
  String get aboutSection => 'About';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeAmoled => 'AMOLED (Pure Black)';

  @override
  String themeActivated(String name) {
    return '$name enabled';
  }

  @override
  String get appVersion => 'App Version';

  @override
  String get proUserTitle => 'Pro User';

  @override
  String get proUserSubtitle => 'All features unlocked';

  @override
  String get freePlanTitle => 'Free Plan';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '$remaining/$limit daily AI generations';
  }

  @override
  String get upgradeToPro => 'Upgrade to Pro';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'Unlock AI wallpaper generation';

  @override
  String get featureNvidiaTitle => 'AI-Powered Creation';

  @override
  String get featureNvidiaDesc =>
      'Create the wallpaper of your dreams in seconds with AI';

  @override
  String get featureStylesTitle => 'All Art Styles';

  @override
  String get featureStylesDesc =>
      '10+ styles unlocked: realistic, anime, cyberpunk, fantasy and more';

  @override
  String get featureAdFreeTitle => 'Ad-Free Experience';

  @override
  String get featureAdFreeDesc =>
      'Banners and all ads are removed for uninterrupted use';

  @override
  String get featureApplyTitle => 'Apply in One Tap';

  @override
  String get featureApplyDesc =>
      'Set your creation as home/lock wallpaper, download or share it';

  @override
  String get aiLockedNotice =>
      'AI wallpaper generation is currently locked. Unlock it with Pro.';

  @override
  String get monthlyPro => 'Monthly Pro';

  @override
  String get monthlyProSubtitle => 'Billed once a month';

  @override
  String get yearlyPro => 'Yearly Pro';

  @override
  String get yearlyProSubtitle => 'Best value - save 40%';

  @override
  String get restorePurchase => 'Restore Purchase';

  @override
  String get subscriptionAutoRenew =>
      'Subscription renews automatically. Cancel anytime.';

  @override
  String get productsLoadError =>
      'Could not load products. Please check your internet connection.';

  @override
  String get retry => 'Try Again';

  @override
  String get purchaseInProgress => 'Purchase in progress...';

  @override
  String get upgradedToProMessage => 'You\'ve upgraded to Pro! Thank you.';

  @override
  String get restoringPurchases => 'Restoring purchases...';

  @override
  String get aiStudioTitle => 'AI Studio';

  @override
  String get aiStudioSubtitle =>
      'Describe your dream wallpaper and let AI paint it';

  @override
  String get aiPromptHint => 'e.g. A purple sunset behind misty mountains…';

  @override
  String get aiSurpriseMe => 'Inspire me';

  @override
  String get aiIdeasTitle => 'Get inspired';

  @override
  String get aiIdeas =>
      'A purple sunset behind misty mountains|A neon-lit futuristic city on a rainy night|An astronaut cat floating in space|A peaceful Japanese temple under cherry blossoms|Hot air balloons drifting over Cappadocia|Glowing jellyfish in the deep ocean|A snowy forest under the northern lights|Soft wavy abstract shapes in pastel tones|Istanbul Bosphorus skyline in the moonlight|A misty path through an autumn forest';

  @override
  String get aiStyleTitle => 'Choose a style';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'This style is for Pro members';

  @override
  String get aiRecentTitle => 'Your recent creations';

  @override
  String get aiGenerate => 'Create';

  @override
  String get aiStageUnderstanding => 'Understanding your idea…';

  @override
  String get aiStagePainting => 'Painting your wallpaper…';

  @override
  String get aiStageHint => 'This usually takes 5-15 seconds';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return '$remaining/$limit free creations left today';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · $remaining/$limit creations left today';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'You\'ve used today\'s free creation · Get 3 a day with Pro';

  @override
  String get aiQuotaExhaustedPro =>
      'Today\'s creations are used up · they renew tomorrow';

  @override
  String get aiResultTitle => 'Your wallpaper';

  @override
  String get aiPreviewHint => 'Tap to toggle the lock screen preview';

  @override
  String get aiActionApply => 'Apply';

  @override
  String get aiActionSave => 'Save';

  @override
  String get aiActionShare => 'Share';

  @override
  String get aiActionRegenerate => 'Again';

  @override
  String get aiApplied => 'Wallpaper applied!';

  @override
  String get aiApplyFailed =>
      'Could not apply the wallpaper. Please try again.';

  @override
  String get aiSaved => 'Saved to gallery!';

  @override
  String get aiSaveFailed =>
      'Could not save to gallery. Make sure permission is granted.';

  @override
  String get aiShareText => 'Created with AI in 4K-HD Wallpapers ✨';

  @override
  String get aiErrorTitle => 'Couldn\'t create the image';

  @override
  String get aiErrorNetwork => 'Check your internet connection and try again.';

  @override
  String get aiErrorRateLimit =>
      'You tried too quickly. Please wait about 45 seconds and try again.';

  @override
  String get aiErrorUnavailable =>
      'The AI service is unavailable right now. Please try again later.';

  @override
  String get aiErrorGeneric => 'Something went wrong. Could you try again?';

  @override
  String get aiNotCharged =>
      'Don\'t worry, this didn\'t count against your limit.';

  @override
  String get aiTryAgain => 'Try again';

  @override
  String get styleRealistic => 'Realistic';

  @override
  String get styleAnime => 'Anime';

  @override
  String get styleDigitalArt => 'Digital Art';

  @override
  String get styleFantasy => 'Fantasy';

  @override
  String get styleMinimalist => 'Minimalist';

  @override
  String get styleAbstract => 'Abstract';

  @override
  String get styleNature => 'Nature';

  @override
  String get styleSpace => 'Space';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleWatercolor => 'Watercolor';

  @override
  String get previewButton => 'Preview';

  @override
  String get previewLockScreen => 'Lock screen';

  @override
  String get previewHomeScreen => 'Home screen';

  @override
  String get previewTapHint => 'Tap to hide the interface';

  @override
  String get previewApply => 'Apply this wallpaper';

  @override
  String shareWallpaperText(String url) {
    return 'I found this wallpaper in the 4K-HD Wallpapers app 👉 $url';
  }

  @override
  String get supportSection => 'Support & Community';

  @override
  String get rateApp => 'Rate the App';

  @override
  String get rateAppSubtitle => 'Enjoying it? Support us with 5 stars';

  @override
  String get shareApp => 'Share with Friends';

  @override
  String get shareAppSubtitle => 'Recommend the app to people you love';

  @override
  String shareAppText(String url) {
    return 'Thousands of 4K wallpapers and an AI studio: $url';
  }

  @override
  String get telegramCommunity => 'Telegram Community';

  @override
  String get telegramCommunitySubtitle =>
      'Be the first to hear about new wallpapers';

  @override
  String get linkOpenFailed => 'Couldn\'t open the link';

  @override
  String get storageSection => 'Storage';

  @override
  String get clearCache => 'Clear Cache';

  @override
  String cacheSize(String size) {
    return '$size in use';
  }

  @override
  String get clearCacheConfirmTitle => 'Clear the cache?';

  @override
  String get clearCacheConfirmBody =>
      'Images you have opened will be removed from this device. Your favorites and settings are kept; images download again when you open them.';

  @override
  String get clearCacheAction => 'Clear';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get clearCacheDone => 'Cache cleared';

  @override
  String get savedToPhotosTitle => 'Saved to Photos';

  @override
  String get savedToPhotosHowTo =>
      'To set it as your wallpaper, open the image in the Photos app, tap the Share icon and choose \"Use as Wallpaper\".';

  @override
  String get okAction => 'OK';
}
