// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navExplore => 'Entdecken';

  @override
  String get navCategories => 'Kategorien';

  @override
  String get navFavorites => 'Favoriten';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get premiumSection => 'Premium';

  @override
  String get themeSection => 'Darstellung';

  @override
  String get aboutSection => 'Über';

  @override
  String get themeLight => 'Helles Design';

  @override
  String get themeDark => 'Dunkles Design';

  @override
  String get themeAmoled => 'AMOLED (Reines Schwarz)';

  @override
  String themeActivated(String name) {
    return '$name aktiviert';
  }

  @override
  String get appVersion => 'App-Version';

  @override
  String get proUserTitle => 'Pro-Nutzer';

  @override
  String get proUserSubtitle => 'Alle Funktionen freigeschaltet';

  @override
  String get freePlanTitle => 'Kostenloser Plan';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '$remaining/$limit tägliche KI-Erstellungen';
  }

  @override
  String get upgradeToPro => 'Auf Pro upgraden';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'KI-Hintergrundbilderstellung freischalten';

  @override
  String get featureNvidiaTitle => 'KI-gestützte Erstellung';

  @override
  String get featureNvidiaDesc =>
      'Erstelle in Sekunden dein Traum-Hintergrundbild mit KI';

  @override
  String get featureStylesTitle => 'Alle Kunststile';

  @override
  String get featureStylesDesc =>
      '10+ Stile freigeschaltet: realistisch, Anime, Cyberpunk, Fantasy und mehr';

  @override
  String get featureAdFreeTitle => 'Werbefreies Erlebnis';

  @override
  String get featureAdFreeDesc =>
      'Banner und alle Anzeigen werden entfernt für ununterbrochene Nutzung';

  @override
  String get featureApplyTitle => 'Mit einem Tipp anwenden';

  @override
  String get featureApplyDesc =>
      'Setze dein Bild als Start-/Sperrbildschirm, lade es herunter oder teile es';

  @override
  String get aiLockedNotice =>
      'Die KI-Erstellung ist derzeit gesperrt. Schalte sie mit Pro frei.';

  @override
  String get monthlyPro => 'Monatlich Pro';

  @override
  String get monthlyProSubtitle => 'Einmal monatlich abgerechnet';

  @override
  String get yearlyPro => 'Jährlich Pro';

  @override
  String get yearlyProSubtitle => 'Bester Wert - 40% sparen';

  @override
  String get restorePurchase => 'Kauf wiederherstellen';

  @override
  String get subscriptionAutoRenew =>
      'Das Abo verlängert sich automatisch. Jederzeit kündbar.';

  @override
  String get productsLoadError =>
      'Produkte konnten nicht geladen werden. Bitte prüfe deine Internetverbindung.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get purchaseInProgress => 'Kauf wird verarbeitet...';

  @override
  String get upgradedToProMessage => 'Du hast auf Pro upgegradet! Danke.';

  @override
  String get restoringPurchases => 'Käufe werden wiederhergestellt...';

  @override
  String get aiStudioTitle => 'KI-Studio';

  @override
  String get aiStudioSubtitle =>
      'Beschreibe dein Traum-Hintergrundbild und lass die KI es malen';

  @override
  String get aiPromptHint =>
      'z. B. Ein lila Sonnenuntergang hinter nebligen Bergen…';

  @override
  String get aiSurpriseMe => 'Inspirier mich';

  @override
  String get aiIdeasTitle => 'Lass dich inspirieren';

  @override
  String get aiIdeas =>
      'Ein lila Sonnenuntergang hinter nebligen Bergen|Eine neonbeleuchtete futuristische Stadt in einer Regennacht|Eine Astronautenkatze, die im All schwebt|Ein friedlicher japanischer Tempel unter Kirschblüten|Heißluftballons über Kappadokien|Leuchtende Quallen in der Tiefsee|Ein verschneiter Wald unter Nordlichtern|Weiche, wellige abstrakte Formen in Pastelltönen|Die Skyline am Bosporus im Mondlicht|Ein nebliger Pfad durch einen Herbstwald';

  @override
  String get aiStyleTitle => 'Stil wählen';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'Dieser Stil ist Pro-Mitgliedern vorbehalten';

  @override
  String get aiRecentTitle => 'Deine letzten Kreationen';

  @override
  String get aiGenerate => 'Erstellen';

  @override
  String get aiStageUnderstanding => 'Deine Idee wird verstanden…';

  @override
  String get aiStagePainting => 'Dein Hintergrundbild wird gemalt…';

  @override
  String get aiStageHint => 'Das dauert meist 5-15 Sekunden';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return 'Heute noch $remaining/$limit kostenlose Erstellungen';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · Heute noch $remaining/$limit Erstellungen';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'Heutige Gratis-Erstellung verbraucht · Mit Pro 3 pro Tag';

  @override
  String get aiQuotaExhaustedPro =>
      'Heutige Erstellungen verbraucht · morgen wieder verfügbar';

  @override
  String get aiResultTitle => 'Dein Hintergrundbild';

  @override
  String get aiPreviewHint =>
      'Tippen, um die Sperrbildschirm-Vorschau umzuschalten';

  @override
  String get aiActionApply => 'Anwenden';

  @override
  String get aiActionSave => 'Speichern';

  @override
  String get aiActionShare => 'Teilen';

  @override
  String get aiActionRegenerate => 'Neu';

  @override
  String get aiApplied => 'Hintergrundbild angewendet!';

  @override
  String get aiApplyFailed =>
      'Hintergrundbild konnte nicht angewendet werden. Bitte erneut versuchen.';

  @override
  String get aiSaved => 'In der Galerie gespeichert!';

  @override
  String get aiSaveFailed =>
      'Speichern fehlgeschlagen. Bitte Berechtigung prüfen.';

  @override
  String get aiShareText => 'Mit KI erstellt in 4K-HD Hintergrundbilder ✨';

  @override
  String get aiErrorTitle => 'Bild konnte nicht erstellt werden';

  @override
  String get aiErrorNetwork =>
      'Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get aiErrorRateLimit =>
      'Zu schnell versucht. Bitte etwa 45 Sekunden warten und erneut versuchen.';

  @override
  String get aiErrorUnavailable =>
      'Der KI-Dienst ist gerade nicht verfügbar. Bitte später erneut versuchen.';

  @override
  String get aiErrorGeneric =>
      'Etwas ist schiefgelaufen. Versuchst du es nochmal?';

  @override
  String get aiNotCharged =>
      'Keine Sorge, das wurde nicht von deinem Limit abgezogen.';

  @override
  String get aiTryAgain => 'Erneut versuchen';

  @override
  String get styleRealistic => 'Realistisch';

  @override
  String get styleAnime => 'Anime';

  @override
  String get styleDigitalArt => 'Digitale Kunst';

  @override
  String get styleFantasy => 'Fantasy';

  @override
  String get styleMinimalist => 'Minimalistisch';

  @override
  String get styleAbstract => 'Abstrakt';

  @override
  String get styleNature => 'Natur';

  @override
  String get styleSpace => 'Weltraum';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleWatercolor => 'Aquarell';

  @override
  String get previewButton => 'Vorschau';

  @override
  String get previewLockScreen => 'Sperrbildschirm';

  @override
  String get previewHomeScreen => 'Startbildschirm';

  @override
  String get previewTapHint => 'Tippen, um die Oberfläche auszublenden';

  @override
  String get previewApply => 'Dieses Hintergrundbild anwenden';

  @override
  String shareWallpaperText(String url) {
    return 'Ich habe dieses Hintergrundbild in der App 4K-HD Wallpapers gefunden 👉 $url';
  }

  @override
  String get supportSection => 'Support & Community';

  @override
  String get rateApp => 'App bewerten';

  @override
  String get rateAppSubtitle =>
      'Gefällt sie dir? Unterstütze uns mit 5 Sternen';

  @override
  String get shareApp => 'Mit Freunden teilen';

  @override
  String get shareAppSubtitle => 'Empfiehl die App deinen Liebsten';

  @override
  String shareAppText(String url) {
    return 'Tausende 4K-Hintergrundbilder und ein KI-Studio: $url';
  }

  @override
  String get telegramCommunity => 'Telegram-Community';

  @override
  String get telegramCommunitySubtitle =>
      'Erfahre als Erste·r von neuen Hintergrundbildern';

  @override
  String get linkOpenFailed => 'Link konnte nicht geöffnet werden';

  @override
  String get storageSection => 'Speicher';

  @override
  String get clearCache => 'Cache leeren';

  @override
  String cacheSize(String size) {
    return '$size belegt';
  }

  @override
  String get clearCacheConfirmTitle => 'Cache leeren?';

  @override
  String get clearCacheConfirmBody =>
      'Bereits geöffnete Bilder werden von diesem Gerät entfernt. Favoriten und Einstellungen bleiben erhalten; Bilder werden beim Öffnen neu geladen.';

  @override
  String get clearCacheAction => 'Leeren';

  @override
  String get cancelAction => 'Abbrechen';

  @override
  String get clearCacheDone => 'Cache geleert';

  @override
  String get savedToPhotosTitle => 'In Fotos gespeichert';

  @override
  String get savedToPhotosHowTo =>
      'Um es als Hintergrundbild festzulegen, öffne das Bild in der Fotos-App, tippe auf das Teilen-Symbol und wähle „Als Hintergrundbild verwenden“.';

  @override
  String get okAction => 'OK';
}
