// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get navExplore => '둘러보기';

  @override
  String get navCategories => '카테고리';

  @override
  String get navFavorites => '즐겨찾기';

  @override
  String get navSettings => '설정';

  @override
  String get settingsTitle => '설정';

  @override
  String get premiumSection => '프리미엄';

  @override
  String get themeSection => '화면 테마';

  @override
  String get aboutSection => '정보';

  @override
  String get themeLight => '밝은 테마';

  @override
  String get themeDark => '어두운 테마';

  @override
  String get themeAmoled => 'AMOLED (완전 검정)';

  @override
  String themeActivated(String name) {
    return '$name 적용됨';
  }

  @override
  String get appVersion => '앱 버전';

  @override
  String get proUserTitle => 'Pro 사용자';

  @override
  String get proUserSubtitle => '모든 기능 사용 가능';

  @override
  String get freePlanTitle => '무료 플랜';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '하루 AI 생성 $remaining/$limit';
  }

  @override
  String get upgradeToPro => 'Pro로 업그레이드';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'AI 배경화면 생성 잠금 해제';

  @override
  String get featureNvidiaTitle => 'AI로 만들기';

  @override
  String get featureNvidiaDesc => 'AI로 원하는 배경화면을 몇 초 만에 만드세요';

  @override
  String get featureStylesTitle => '모든 아트 스타일';

  @override
  String get featureStylesDesc => '10가지 이상 스타일: 사실적, 애니메, 사이버펑크, 판타지 등';

  @override
  String get featureAdFreeTitle => '광고 없는 경험';

  @override
  String get featureAdFreeDesc => '배너와 모든 광고가 제거되어 끊김 없이 사용할 수 있습니다';

  @override
  String get featureApplyTitle => '한 번에 적용';

  @override
  String get featureApplyDesc => '만든 이미지를 홈/잠금 화면으로 설정하거나 다운로드·공유하세요';

  @override
  String get aiLockedNotice => 'AI 배경화면 생성이 현재 잠겨 있습니다. Pro로 잠금을 해제하세요.';

  @override
  String get monthlyPro => '월간 Pro';

  @override
  String get monthlyProSubtitle => '매월 1회 결제';

  @override
  String get yearlyPro => '연간 Pro';

  @override
  String get yearlyProSubtitle => '최고의 가치 - 40% 절약';

  @override
  String get restorePurchase => '구매 복원';

  @override
  String get subscriptionAutoRenew => '구독은 자동으로 갱신됩니다. 언제든지 취소할 수 있습니다.';

  @override
  String get productsLoadError => '상품을 불러오지 못했습니다. 인터넷 연결을 확인하세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get purchaseInProgress => '구매 진행 중...';

  @override
  String get upgradedToProMessage => 'Pro로 업그레이드되었습니다! 감사합니다.';

  @override
  String get restoringPurchases => '구매 복원 중...';

  @override
  String get aiStudioTitle => 'AI 스튜디오';

  @override
  String get aiStudioSubtitle => '꿈꾸는 배경화면을 설명하면 AI가 그려드려요';

  @override
  String get aiPromptHint => '예: 안개 낀 산 너머의 보랏빛 노을…';

  @override
  String get aiSurpriseMe => '아이디어 주세요';

  @override
  String get aiIdeasTitle => '영감 얻기';

  @override
  String get aiIdeas =>
      '안개 낀 산 너머의 보랏빛 노을|비 오는 밤 네온이 빛나는 미래 도시|우주를 떠다니는 우주비행사 고양이|벚꽃 아래 고요한 일본 사찰|카파도키아 위를 떠다니는 열기구|깊은 바다에서 빛나는 해파리|오로라 아래 눈 덮인 숲|파스텔 톤의 부드러운 물결 추상|달빛 아래 이스탄불 보스포루스 풍경|가을 숲속 안개 낀 오솔길';

  @override
  String get aiStyleTitle => '스타일 선택';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'Pro 회원 전용 스타일입니다';

  @override
  String get aiRecentTitle => '최근 작품';

  @override
  String get aiGenerate => '만들기';

  @override
  String get aiStageUnderstanding => '아이디어를 이해하는 중…';

  @override
  String get aiStagePainting => '배경화면을 그리는 중…';

  @override
  String get aiStageHint => '보통 5~15초 걸려요';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return '오늘 무료 생성 $remaining/$limit회 남음';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · 오늘 $remaining/$limit회 남음';
  }

  @override
  String get aiQuotaExhaustedFree => '오늘 무료 생성을 사용했어요 · Pro는 하루 3회';

  @override
  String get aiQuotaExhaustedPro => '오늘 생성 횟수를 모두 사용했어요 · 내일 초기화';

  @override
  String get aiResultTitle => '나의 배경화면';

  @override
  String get aiPreviewHint => '탭하여 잠금 화면 미리보기 전환';

  @override
  String get aiActionApply => '적용';

  @override
  String get aiActionSave => '저장';

  @override
  String get aiActionShare => '공유';

  @override
  String get aiActionRegenerate => '다시';

  @override
  String get aiApplied => '배경화면이 적용되었어요!';

  @override
  String get aiApplyFailed => '배경화면을 적용하지 못했어요. 다시 시도해 주세요.';

  @override
  String get aiSaved => '갤러리에 저장했어요!';

  @override
  String get aiSaveFailed => '저장하지 못했어요. 권한을 확인해 주세요.';

  @override
  String get aiShareText => '4K-HD 배경화면 앱에서 AI로 만들었어요 ✨';

  @override
  String get aiErrorTitle => '이미지를 만들지 못했어요';

  @override
  String get aiErrorNetwork => '인터넷 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get aiErrorRateLimit => '너무 빨리 시도했어요. 약 45초 후 다시 시도해 주세요.';

  @override
  String get aiErrorUnavailable => '지금은 AI 서비스를 사용할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get aiErrorGeneric => '문제가 발생했어요. 다시 시도해 주시겠어요?';

  @override
  String get aiNotCharged => '걱정 마세요, 횟수가 차감되지 않았어요.';

  @override
  String get aiTryAgain => '다시 시도';

  @override
  String get styleRealistic => '사실적';

  @override
  String get styleAnime => '애니메';

  @override
  String get styleDigitalArt => '디지털 아트';

  @override
  String get styleFantasy => '판타지';

  @override
  String get styleMinimalist => '미니멀';

  @override
  String get styleAbstract => '추상';

  @override
  String get styleNature => '자연';

  @override
  String get styleSpace => '우주';

  @override
  String get styleRetro => '레트로';

  @override
  String get styleWatercolor => '수채화';

  @override
  String get previewButton => '미리보기';

  @override
  String get previewLockScreen => '잠금 화면';

  @override
  String get previewHomeScreen => '홈 화면';

  @override
  String get previewTapHint => '탭하여 화면 요소 숨기기';

  @override
  String get previewApply => '이 배경화면 적용';

  @override
  String shareWallpaperText(String url) {
    return '4K-HD Wallpapers 앱에서 이 배경화면을 찾았어요 👉 $url';
  }

  @override
  String get supportSection => '지원 및 커뮤니티';

  @override
  String get rateApp => '앱 평가하기';

  @override
  String get rateAppSubtitle => '마음에 드셨다면 별 5개로 응원해 주세요';

  @override
  String get shareApp => '친구에게 공유';

  @override
  String get shareAppSubtitle => '소중한 사람에게 앱을 추천하세요';

  @override
  String shareAppText(String url) {
    return '수천 개의 4K 배경화면과 AI 스튜디오: $url';
  }

  @override
  String get telegramCommunity => '텔레그램 커뮤니티';

  @override
  String get telegramCommunitySubtitle => '새 배경화면 소식을 가장 먼저 받아보세요';

  @override
  String get linkOpenFailed => '링크를 열 수 없습니다';

  @override
  String get storageSection => '저장공간';

  @override
  String get clearCache => '캐시 삭제';

  @override
  String cacheSize(String size) {
    return '$size 사용 중';
  }

  @override
  String get clearCacheConfirmTitle => '캐시를 삭제할까요?';

  @override
  String get clearCacheConfirmBody =>
      '열어 본 이미지가 이 기기에서 삭제됩니다. 즐겨찾기와 설정은 유지되며, 이미지는 다시 열면 새로 내려받습니다.';

  @override
  String get clearCacheAction => '삭제';

  @override
  String get cancelAction => '취소';

  @override
  String get clearCacheDone => '캐시를 삭제했습니다';

  @override
  String get savedToPhotosTitle => '사진에 저장됨';

  @override
  String get savedToPhotosHowTo =>
      '배경화면으로 설정하려면 사진 앱에서 이미지를 열고 공유 아이콘을 탭한 다음 \'배경화면으로 사용\'을 선택하세요.';

  @override
  String get okAction => '확인';
}
