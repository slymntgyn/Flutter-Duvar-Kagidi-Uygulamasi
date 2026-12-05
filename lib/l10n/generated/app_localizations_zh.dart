// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navExplore => '发现';

  @override
  String get navCategories => '分类';

  @override
  String get navFavorites => '收藏';

  @override
  String get navSettings => '设置';

  @override
  String get settingsTitle => '设置';

  @override
  String get premiumSection => '高级会员';

  @override
  String get themeSection => '外观';

  @override
  String get aboutSection => '关于';

  @override
  String get themeLight => '浅色主题';

  @override
  String get themeDark => '深色主题';

  @override
  String get themeAmoled => 'AMOLED（纯黑）';

  @override
  String themeActivated(String name) {
    return '已启用$name';
  }

  @override
  String get appVersion => '应用版本';

  @override
  String get proUserTitle => 'Pro 用户';

  @override
  String get proUserSubtitle => '已解锁全部功能';

  @override
  String get freePlanTitle => '免费方案';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '每日 AI 生成 $remaining/$limit';
  }

  @override
  String get upgradeToPro => '升级到 Pro';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => '解锁 AI 壁纸生成';

  @override
  String get featureNvidiaTitle => 'AI 生成';

  @override
  String get featureNvidiaDesc => '用 AI 数秒生成你梦想中的壁纸';

  @override
  String get featureStylesTitle => '全部艺术风格';

  @override
  String get featureStylesDesc => '解锁 10+ 种风格：写实、动漫、赛博朋克、奇幻等';

  @override
  String get featureAdFreeTitle => '无广告体验';

  @override
  String get featureAdFreeDesc => '移除横幅和所有广告，畅享不间断使用';

  @override
  String get featureApplyTitle => '一键应用';

  @override
  String get featureApplyDesc => '将作品设为主屏/锁屏壁纸，下载或分享';

  @override
  String get aiLockedNotice => 'AI 壁纸生成当前已锁定。升级 Pro 立即解锁。';

  @override
  String get monthlyPro => '包月 Pro';

  @override
  String get monthlyProSubtitle => '每月扣费一次';

  @override
  String get yearlyPro => '包年 Pro';

  @override
  String get yearlyProSubtitle => '超值之选 - 省 40%';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get subscriptionAutoRenew => '订阅将自动续费，可随时取消。';

  @override
  String get productsLoadError => '无法加载商品，请检查网络连接。';

  @override
  String get retry => '重试';

  @override
  String get purchaseInProgress => '购买处理中...';

  @override
  String get upgradedToProMessage => '您已升级到 Pro！谢谢。';

  @override
  String get restoringPurchases => '正在恢复购买...';

  @override
  String get aiStudioTitle => 'AI 工作室';

  @override
  String get aiStudioSubtitle => '描述你梦想中的壁纸，让 AI 为你绘制';

  @override
  String get aiPromptHint => '例如：薄雾群山后的紫色日落…';

  @override
  String get aiSurpriseMe => '给我灵感';

  @override
  String get aiIdeasTitle => '获取灵感';

  @override
  String get aiIdeas =>
      '薄雾群山后的紫色日落|雨夜中霓虹闪烁的未来城市|漂浮在太空中的宇航员猫|樱花下宁静的日本寺庙|卡帕多奇亚上空飘浮的热气球|深海中发光的水母|北极光下的雪林|柔和波浪的粉彩抽象形状|月光下的伊斯坦布尔博斯普鲁斯海峡|秋日森林中的雾中小径';

  @override
  String get aiStyleTitle => '选择风格';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => '此风格仅限 Pro 会员';

  @override
  String get aiRecentTitle => '最近的作品';

  @override
  String get aiGenerate => '生成';

  @override
  String get aiStageUnderstanding => '正在理解你的想法…';

  @override
  String get aiStagePainting => '正在绘制你的壁纸…';

  @override
  String get aiStageHint => '通常需要 5-15 秒';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return '今日免费生成剩余 $remaining/$limit 次';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · 今日剩余 $remaining/$limit 次';
  }

  @override
  String get aiQuotaExhaustedFree => '今日免费次数已用完 · Pro 每天 3 次';

  @override
  String get aiQuotaExhaustedPro => '今日次数已用完 · 明天重置';

  @override
  String get aiResultTitle => '你的壁纸';

  @override
  String get aiPreviewHint => '点击切换锁屏预览';

  @override
  String get aiActionApply => '应用';

  @override
  String get aiActionSave => '保存';

  @override
  String get aiActionShare => '分享';

  @override
  String get aiActionRegenerate => '再来';

  @override
  String get aiApplied => '壁纸已应用！';

  @override
  String get aiApplyFailed => '无法应用壁纸，请重试。';

  @override
  String get aiSaved => '已保存到相册！';

  @override
  String get aiSaveFailed => '无法保存到相册，请确认已授予权限。';

  @override
  String get aiShareText => '使用 4K-HD 壁纸应用的 AI 创作 ✨';

  @override
  String get aiErrorTitle => '无法生成图片';

  @override
  String get aiErrorNetwork => '请检查网络连接后重试。';

  @override
  String get aiErrorRateLimit => '操作太快了，请等待约 45 秒后重试。';

  @override
  String get aiErrorUnavailable => 'AI 服务暂时不可用，请稍后再试。';

  @override
  String get aiErrorGeneric => '出了点问题，要再试一次吗？';

  @override
  String get aiNotCharged => '别担心，本次未扣除次数。';

  @override
  String get aiTryAgain => '重试';

  @override
  String get styleRealistic => '写实';

  @override
  String get styleAnime => '动漫';

  @override
  String get styleDigitalArt => '数字艺术';

  @override
  String get styleFantasy => '奇幻';

  @override
  String get styleMinimalist => '极简';

  @override
  String get styleAbstract => '抽象';

  @override
  String get styleNature => '自然';

  @override
  String get styleSpace => '太空';

  @override
  String get styleRetro => '复古';

  @override
  String get styleWatercolor => '水彩';

  @override
  String get previewButton => '预览';

  @override
  String get previewLockScreen => '锁屏';

  @override
  String get previewHomeScreen => '主屏幕';

  @override
  String get previewTapHint => '轻触隐藏界面';

  @override
  String get previewApply => '应用此壁纸';

  @override
  String shareWallpaperText(String url) {
    return '我在 4K-HD Wallpapers 应用里发现了这张壁纸 👉 $url';
  }

  @override
  String get supportSection => '支持与社区';

  @override
  String get rateApp => '为应用评分';

  @override
  String get rateAppSubtitle => '喜欢的话，请给我们五星支持';

  @override
  String get shareApp => '分享给朋友';

  @override
  String get shareAppSubtitle => '把应用推荐给你在乎的人';

  @override
  String shareAppText(String url) {
    return '数千张 4K 壁纸和 AI 工作室：$url';
  }

  @override
  String get telegramCommunity => 'Telegram 社区';

  @override
  String get telegramCommunitySubtitle => '第一时间获取新壁纸';

  @override
  String get linkOpenFailed => '无法打开链接';

  @override
  String get storageSection => '存储';

  @override
  String get clearCache => '清除缓存';

  @override
  String cacheSize(String size) {
    return '已使用 $size';
  }

  @override
  String get clearCacheConfirmTitle => '要清除缓存吗？';

  @override
  String get clearCacheConfirmBody => '已打开过的图片将从此设备删除。收藏和设置会保留；再次打开时会重新下载图片。';

  @override
  String get clearCacheAction => '清除';

  @override
  String get cancelAction => '取消';

  @override
  String get clearCacheDone => '缓存已清除';

  @override
  String get savedToPhotosTitle => '已保存到照片';

  @override
  String get savedToPhotosHowTo => '要设为墙纸，请在“照片”App 中打开图片，轻点共享图标并选择“用作墙纸”。';

  @override
  String get okAction => '好';
}
