// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get navExplore => '見つける';

  @override
  String get navCategories => 'カテゴリー';

  @override
  String get navFavorites => 'お気に入り';

  @override
  String get navSettings => '設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get premiumSection => 'プレミアム';

  @override
  String get themeSection => '外観';

  @override
  String get aboutSection => 'アプリについて';

  @override
  String get themeLight => 'ライトテーマ';

  @override
  String get themeDark => 'ダークテーマ';

  @override
  String get themeAmoled => 'AMOLED（真の黒）';

  @override
  String themeActivated(String name) {
    return '$nameを有効にしました';
  }

  @override
  String get appVersion => 'アプリのバージョン';

  @override
  String get proUserTitle => 'Proユーザー';

  @override
  String get proUserSubtitle => 'すべての機能が利用可能';

  @override
  String get freePlanTitle => '無料プラン';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '1日のAI生成 $remaining/$limit';
  }

  @override
  String get upgradeToPro => 'Proにアップグレード';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'AI壁紙生成のロックを解除';

  @override
  String get featureNvidiaTitle => 'AIで作成';

  @override
  String get featureNvidiaDesc => 'AIで理想の壁紙を数秒で作成';

  @override
  String get featureStylesTitle => 'すべてのアートスタイル';

  @override
  String get featureStylesDesc => '10種類以上のスタイル：リアル、アニメ、サイバーパンク、ファンタジーなど';

  @override
  String get featureAdFreeTitle => '広告なしの体験';

  @override
  String get featureAdFreeDesc => 'バナーとすべての広告が削除され、快適に使えます';

  @override
  String get featureApplyTitle => 'ワンタップで適用';

  @override
  String get featureApplyDesc => '作成した画像をホーム／ロック画面に設定、ダウンロード、共有できます';

  @override
  String get aiLockedNotice => 'AI壁紙生成は現在ロックされています。Proで解除しましょう。';

  @override
  String get monthlyPro => '月額Pro';

  @override
  String get monthlyProSubtitle => '毎月1回のお支払い';

  @override
  String get yearlyPro => '年額Pro';

  @override
  String get yearlyProSubtitle => '最もお得 - 40%割引';

  @override
  String get restorePurchase => '購入を復元';

  @override
  String get subscriptionAutoRenew => 'サブスクは自動更新されます。いつでも解約できます。';

  @override
  String get productsLoadError => '商品を読み込めませんでした。インターネット接続を確認してください。';

  @override
  String get retry => '再試行';

  @override
  String get purchaseInProgress => '購入処理中...';

  @override
  String get upgradedToProMessage => 'Proにアップグレードしました！ありがとうございます。';

  @override
  String get restoringPurchases => '購入を復元しています...';

  @override
  String get aiStudioTitle => 'AIスタジオ';

  @override
  String get aiStudioSubtitle => '理想の壁紙を言葉で伝えれば、AIが描きます';

  @override
  String get aiPromptHint => '例：霧の山の向こうの紫色の夕焼け…';

  @override
  String get aiSurpriseMe => 'おまかせ';

  @override
  String get aiIdeasTitle => 'インスピレーション';

  @override
  String get aiIdeas =>
      '霧の山の向こうの紫色の夕焼け|雨の夜のネオンきらめく未来都市|宇宙に浮かぶ宇宙飛行士の猫|桜の下の静かな日本の寺|カッパドキア上空を漂う熱気球|深海で光るクラゲ|オーロラの下の雪の森|パステルカラーの柔らかな波の抽象形|月明かりに浮かぶイスタンブールのボスポラス海峡|秋の森の霧に包まれた小道';

  @override
  String get aiStyleTitle => 'スタイルを選択';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'このスタイルはPro会員限定です';

  @override
  String get aiRecentTitle => '最近の作品';

  @override
  String get aiGenerate => '作成';

  @override
  String get aiStageUnderstanding => 'アイデアを理解中…';

  @override
  String get aiStagePainting => '壁紙を描いています…';

  @override
  String get aiStageHint => '通常5〜15秒かかります';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return '今日の無料作成：残り$remaining/$limit';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · 今日の残り$remaining/$limit';
  }

  @override
  String get aiQuotaExhaustedFree => '今日の無料作成は使用済み · Proなら1日3回';

  @override
  String get aiQuotaExhaustedPro => '今日の作成回数は終了 · 明日リセットされます';

  @override
  String get aiResultTitle => 'あなたの壁紙';

  @override
  String get aiPreviewHint => 'タップでロック画面プレビューを切り替え';

  @override
  String get aiActionApply => '適用';

  @override
  String get aiActionSave => '保存';

  @override
  String get aiActionShare => '共有';

  @override
  String get aiActionRegenerate => 'もう一度';

  @override
  String get aiApplied => '壁紙を適用しました！';

  @override
  String get aiApplyFailed => '壁紙を適用できませんでした。もう一度お試しください。';

  @override
  String get aiSaved => 'ギャラリーに保存しました！';

  @override
  String get aiSaveFailed => '保存できませんでした。権限を確認してください。';

  @override
  String get aiShareText => '4K-HD壁紙アプリでAIを使って作成 ✨';

  @override
  String get aiErrorTitle => '画像を作成できませんでした';

  @override
  String get aiErrorNetwork => 'インターネット接続を確認して、もう一度お試しください。';

  @override
  String get aiErrorRateLimit => '操作が速すぎます。45秒ほど待ってからもう一度お試しください。';

  @override
  String get aiErrorUnavailable => 'AIサービスは現在利用できません。後でもう一度お試しください。';

  @override
  String get aiErrorGeneric => '問題が発生しました。もう一度お試しいただけますか？';

  @override
  String get aiNotCharged => 'ご安心ください。回数は消費されていません。';

  @override
  String get aiTryAgain => '再試行';

  @override
  String get styleRealistic => 'リアル';

  @override
  String get styleAnime => 'アニメ';

  @override
  String get styleDigitalArt => 'デジタルアート';

  @override
  String get styleFantasy => 'ファンタジー';

  @override
  String get styleMinimalist => 'ミニマル';

  @override
  String get styleAbstract => '抽象';

  @override
  String get styleNature => '自然';

  @override
  String get styleSpace => '宇宙';

  @override
  String get styleRetro => 'レトロ';

  @override
  String get styleWatercolor => '水彩';

  @override
  String get previewButton => 'プレビュー';

  @override
  String get previewLockScreen => 'ロック画面';

  @override
  String get previewHomeScreen => 'ホーム画面';

  @override
  String get previewTapHint => 'タップでUIを非表示';

  @override
  String get previewApply => 'この壁紙を設定';

  @override
  String shareWallpaperText(String url) {
    return '4K-HD Wallpapers アプリでこの壁紙を見つけました 👉 $url';
  }

  @override
  String get supportSection => 'サポートとコミュニティ';

  @override
  String get rateApp => 'アプリを評価';

  @override
  String get rateAppSubtitle => '気に入ったら星5つで応援してください';

  @override
  String get shareApp => '友だちに共有';

  @override
  String get shareAppSubtitle => '大切な人にアプリをおすすめ';

  @override
  String shareAppText(String url) {
    return '数千枚の4K壁紙とAIスタジオ: $url';
  }

  @override
  String get telegramCommunity => 'Telegramコミュニティ';

  @override
  String get telegramCommunitySubtitle => '新しい壁紙をいち早くチェック';

  @override
  String get linkOpenFailed => 'リンクを開けませんでした';

  @override
  String get storageSection => 'ストレージ';

  @override
  String get clearCache => 'キャッシュを削除';

  @override
  String cacheSize(String size) {
    return '$size 使用中';
  }

  @override
  String get clearCacheConfirmTitle => 'キャッシュを削除しますか？';

  @override
  String get clearCacheConfirmBody =>
      '一度開いた画像がこの端末から削除されます。お気に入りと設定はそのままです。画像は再度開くと再ダウンロードされます。';

  @override
  String get clearCacheAction => '削除';

  @override
  String get cancelAction => 'キャンセル';

  @override
  String get clearCacheDone => 'キャッシュを削除しました';

  @override
  String get savedToPhotosTitle => '写真に保存しました';

  @override
  String get savedToPhotosHowTo =>
      '壁紙に設定するには、写真アプリで画像を開き、共有アイコンをタップして「壁紙に設定」を選んでください。';

  @override
  String get okAction => 'OK';
}
