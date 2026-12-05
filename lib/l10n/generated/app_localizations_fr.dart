// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navExplore => 'Explorer';

  @override
  String get navCategories => 'Catégories';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get premiumSection => 'Premium';

  @override
  String get themeSection => 'Apparence';

  @override
  String get aboutSection => 'À propos';

  @override
  String get themeLight => 'Thème clair';

  @override
  String get themeDark => 'Thème sombre';

  @override
  String get themeAmoled => 'AMOLED (Noir pur)';

  @override
  String themeActivated(String name) {
    return '$name activé';
  }

  @override
  String get appVersion => 'Version de l\'application';

  @override
  String get proUserTitle => 'Utilisateur Pro';

  @override
  String get proUserSubtitle => 'Toutes les fonctionnalités débloquées';

  @override
  String get freePlanTitle => 'Forfait gratuit';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '$remaining/$limit générations IA par jour';
  }

  @override
  String get upgradeToPro => 'Passer à Pro';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle =>
      'Débloquez la génération de fonds d\'écran par IA';

  @override
  String get featureNvidiaTitle => 'Création par IA';

  @override
  String get featureNvidiaDesc =>
      'Créez le fond d\'écran de vos rêves en quelques secondes grâce à l\'IA';

  @override
  String get featureStylesTitle => 'Tous les styles artistiques';

  @override
  String get featureStylesDesc =>
      'Plus de 10 styles débloqués : réaliste, anime, cyberpunk, fantastique et plus';

  @override
  String get featureAdFreeTitle => 'Expérience sans publicité';

  @override
  String get featureAdFreeDesc =>
      'Les bannières et toutes les publicités sont supprimées pour une utilisation ininterrompue';

  @override
  String get featureApplyTitle => 'Appliquer en un geste';

  @override
  String get featureApplyDesc =>
      'Définissez votre création comme fond d\'écran d\'accueil/verrouillage, téléchargez ou partagez';

  @override
  String get aiLockedNotice =>
      'La génération IA est actuellement verrouillée. Débloquez-la avec Pro.';

  @override
  String get monthlyPro => 'Pro mensuel';

  @override
  String get monthlyProSubtitle => 'Facturé une fois par mois';

  @override
  String get yearlyPro => 'Pro annuel';

  @override
  String get yearlyProSubtitle => 'Meilleure offre - 40% d\'économie';

  @override
  String get restorePurchase => 'Restaurer l\'achat';

  @override
  String get subscriptionAutoRenew =>
      'L\'abonnement se renouvelle automatiquement. Annulez à tout moment.';

  @override
  String get productsLoadError =>
      'Impossible de charger les produits. Veuillez vérifier votre connexion Internet.';

  @override
  String get retry => 'Réessayer';

  @override
  String get purchaseInProgress => 'Achat en cours...';

  @override
  String get upgradedToProMessage => 'Vous êtes passé à Pro ! Merci.';

  @override
  String get restoringPurchases => 'Restauration des achats...';

  @override
  String get aiStudioTitle => 'Studio IA';

  @override
  String get aiStudioSubtitle =>
      'Décrivez le fond d\'écran de vos rêves, l\'IA le peint';

  @override
  String get aiPromptHint =>
      'ex. Un coucher de soleil violet derrière des montagnes brumeuses…';

  @override
  String get aiSurpriseMe => 'Inspire-moi';

  @override
  String get aiIdeasTitle => 'Trouver l\'inspiration';

  @override
  String get aiIdeas =>
      'Un coucher de soleil violet derrière des montagnes brumeuses|Une ville futuriste aux néons par une nuit pluvieuse|Un chat astronaute flottant dans l\'espace|Un paisible temple japonais sous les cerisiers en fleurs|Des montgolfières au-dessus de la Cappadoce|Des méduses lumineuses dans les profondeurs de l\'océan|Une forêt enneigée sous les aurores boréales|Des formes abstraites ondulées aux tons pastel|Le Bosphore d\'Istanbul au clair de lune|Un sentier brumeux dans une forêt d\'automne';

  @override
  String get aiStyleTitle => 'Choisir un style';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'Ce style est réservé aux membres Pro';

  @override
  String get aiRecentTitle => 'Vos créations récentes';

  @override
  String get aiGenerate => 'Créer';

  @override
  String get aiStageUnderstanding => 'Compréhension de votre idée…';

  @override
  String get aiStagePainting => 'Peinture de votre fond d\'écran…';

  @override
  String get aiStageHint => 'Cela prend généralement 5 à 15 secondes';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return 'Encore $remaining/$limit créations gratuites aujourd\'hui';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · Encore $remaining/$limit créations aujourd\'hui';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'Création gratuite du jour utilisée · 3 par jour avec Pro';

  @override
  String get aiQuotaExhaustedPro =>
      'Créations du jour épuisées · renouvelées demain';

  @override
  String get aiResultTitle => 'Votre fond d\'écran';

  @override
  String get aiPreviewHint =>
      'Touchez pour afficher/masquer l\'aperçu de l\'écran de verrouillage';

  @override
  String get aiActionApply => 'Appliquer';

  @override
  String get aiActionSave => 'Enregistrer';

  @override
  String get aiActionShare => 'Partager';

  @override
  String get aiActionRegenerate => 'Encore';

  @override
  String get aiApplied => 'Fond d\'écran appliqué !';

  @override
  String get aiApplyFailed =>
      'Impossible d\'appliquer le fond d\'écran. Réessayez.';

  @override
  String get aiSaved => 'Enregistré dans la galerie !';

  @override
  String get aiSaveFailed =>
      'Échec de l\'enregistrement. Vérifiez l\'autorisation.';

  @override
  String get aiShareText => 'Créé avec l\'IA dans 4K-HD Fonds d\'écran ✨';

  @override
  String get aiErrorTitle => 'Impossible de créer l\'image';

  @override
  String get aiErrorNetwork =>
      'Vérifiez votre connexion Internet et réessayez.';

  @override
  String get aiErrorRateLimit =>
      'Trop rapide. Patientez environ 45 secondes puis réessayez.';

  @override
  String get aiErrorUnavailable =>
      'Le service IA est indisponible pour le moment. Réessayez plus tard.';

  @override
  String get aiErrorGeneric =>
      'Un problème est survenu. Pouvez-vous réessayer ?';

  @override
  String get aiNotCharged => 'Pas d\'inquiétude, cela n\'a pas été décompté.';

  @override
  String get aiTryAgain => 'Réessayer';

  @override
  String get styleRealistic => 'Réaliste';

  @override
  String get styleAnime => 'Anime';

  @override
  String get styleDigitalArt => 'Art numérique';

  @override
  String get styleFantasy => 'Fantastique';

  @override
  String get styleMinimalist => 'Minimaliste';

  @override
  String get styleAbstract => 'Abstrait';

  @override
  String get styleNature => 'Nature';

  @override
  String get styleSpace => 'Espace';

  @override
  String get styleRetro => 'Rétro';

  @override
  String get styleWatercolor => 'Aquarelle';

  @override
  String get previewButton => 'Aperçu';

  @override
  String get previewLockScreen => 'Écran de verrouillage';

  @override
  String get previewHomeScreen => 'Écran d\'accueil';

  @override
  String get previewTapHint => 'Touchez pour masquer l\'interface';

  @override
  String get previewApply => 'Appliquer ce fond d’écran';

  @override
  String shareWallpaperText(String url) {
    return 'J\'ai trouvé ce fond d\'écran dans l\'appli 4K-HD Wallpapers 👉 $url';
  }

  @override
  String get supportSection => 'Aide et communauté';

  @override
  String get rateApp => 'Noter l\'appli';

  @override
  String get rateAppSubtitle => 'Vous aimez ? Soutenez-nous avec 5 étoiles';

  @override
  String get shareApp => 'Partager avec des amis';

  @override
  String get shareAppSubtitle => 'Recommandez l\'appli à vos proches';

  @override
  String shareAppText(String url) {
    return 'Des milliers de fonds d\'écran 4K et un studio IA : $url';
  }

  @override
  String get telegramCommunity => 'Communauté Telegram';

  @override
  String get telegramCommunitySubtitle =>
      'Soyez le premier informé des nouveaux fonds d\'écran';

  @override
  String get linkOpenFailed => 'Impossible d\'ouvrir le lien';

  @override
  String get storageSection => 'Stockage';

  @override
  String get clearCache => 'Vider le cache';

  @override
  String cacheSize(String size) {
    return '$size utilisés';
  }

  @override
  String get clearCacheConfirmTitle => 'Vider le cache ?';

  @override
  String get clearCacheConfirmBody =>
      'Les images déjà ouvertes seront supprimées de cet appareil. Vos favoris et réglages sont conservés ; les images seront retéléchargées à l’ouverture.';

  @override
  String get clearCacheAction => 'Vider';

  @override
  String get cancelAction => 'Annuler';

  @override
  String get clearCacheDone => 'Cache vidé';

  @override
  String get savedToPhotosTitle => 'Enregistré dans Photos';

  @override
  String get savedToPhotosHowTo =>
      'Pour en faire votre fond d\'écran, ouvrez l\'image dans l\'app Photos, touchez l\'icône Partager et choisissez « Utiliser comme fond d\'écran ».';

  @override
  String get okAction => 'OK';
}
