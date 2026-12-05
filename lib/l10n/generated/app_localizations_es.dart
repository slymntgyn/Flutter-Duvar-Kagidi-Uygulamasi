// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCategories => 'Categorías';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get premiumSection => 'Premium';

  @override
  String get themeSection => 'Apariencia';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String get themeLight => 'Tema claro';

  @override
  String get themeDark => 'Tema oscuro';

  @override
  String get themeAmoled => 'AMOLED (Negro puro)';

  @override
  String themeActivated(String name) {
    return '$name activado';
  }

  @override
  String get appVersion => 'Versión de la app';

  @override
  String get proUserTitle => 'Usuario Pro';

  @override
  String get proUserSubtitle => 'Todas las funciones desbloqueadas';

  @override
  String get freePlanTitle => 'Plan gratuito';

  @override
  String dailyAiQuota(int remaining, int limit) {
    return '$remaining/$limit generaciones de IA al día';
  }

  @override
  String get upgradeToPro => 'Pasar a Pro';

  @override
  String get proTitle => '4K-HD Pro';

  @override
  String get paywallSubtitle => 'Desbloquea la generación de fondos con IA';

  @override
  String get featureNvidiaTitle => 'Creación con IA';

  @override
  String get featureNvidiaDesc =>
      'Crea el fondo de pantalla de tus sueños en segundos con IA';

  @override
  String get featureStylesTitle => 'Todos los estilos artísticos';

  @override
  String get featureStylesDesc =>
      'Más de 10 estilos desbloqueados: realista, anime, cyberpunk, fantasía y más';

  @override
  String get featureAdFreeTitle => 'Experiencia sin anuncios';

  @override
  String get featureAdFreeDesc =>
      'Se eliminan los banners y todos los anuncios para un uso sin interrupciones';

  @override
  String get featureApplyTitle => 'Aplica con un toque';

  @override
  String get featureApplyDesc =>
      'Usa tu creación como fondo de inicio/bloqueo, descárgala o compártela';

  @override
  String get aiLockedNotice =>
      'La generación con IA está bloqueada. Desbloquéala con Pro.';

  @override
  String get monthlyPro => 'Pro mensual';

  @override
  String get monthlyProSubtitle => 'Cobro una vez al mes';

  @override
  String get yearlyPro => 'Pro anual';

  @override
  String get yearlyProSubtitle => 'Mejor valor: ahorra 40%';

  @override
  String get restorePurchase => 'Restaurar compra';

  @override
  String get subscriptionAutoRenew =>
      'La suscripción se renueva automáticamente. Cancela cuando quieras.';

  @override
  String get productsLoadError =>
      'No se pudieron cargar los productos. Comprueba tu conexión a Internet.';

  @override
  String get retry => 'Reintentar';

  @override
  String get purchaseInProgress => 'Compra en proceso...';

  @override
  String get upgradedToProMessage => '¡Pasaste a Pro! Gracias.';

  @override
  String get restoringPurchases => 'Restaurando compras...';

  @override
  String get aiStudioTitle => 'Estudio IA';

  @override
  String get aiStudioSubtitle =>
      'Describe el fondo de pantalla de tus sueños y deja que la IA lo pinte';

  @override
  String get aiPromptHint =>
      'p. ej. Un atardecer morado tras montañas con niebla…';

  @override
  String get aiSurpriseMe => 'Inspírame';

  @override
  String get aiIdeasTitle => 'Inspírate';

  @override
  String get aiIdeas =>
      'Un atardecer morado tras montañas con niebla|Una ciudad futurista con neones en una noche lluviosa|Un gato astronauta flotando en el espacio|Un templo japonés tranquilo bajo cerezos en flor|Globos aerostáticos sobre Capadocia|Medusas brillantes en las profundidades del océano|Un bosque nevado bajo la aurora boreal|Formas abstractas onduladas en tonos pastel|El Bósforo de Estambul a la luz de la luna|Un sendero con niebla en un bosque otoñal';

  @override
  String get aiStyleTitle => 'Elige un estilo';

  @override
  String get aiProBadge => 'PRO';

  @override
  String get aiStyleLocked => 'Este estilo es para miembros Pro';

  @override
  String get aiRecentTitle => 'Tus creaciones recientes';

  @override
  String get aiGenerate => 'Crear';

  @override
  String get aiStageUnderstanding => 'Entendiendo tu idea…';

  @override
  String get aiStagePainting => 'Pintando tu fondo de pantalla…';

  @override
  String get aiStageHint => 'Suele tardar entre 5 y 15 segundos';

  @override
  String aiQuotaFree(int remaining, int limit) {
    return 'Te quedan $remaining/$limit creaciones gratis hoy';
  }

  @override
  String aiQuotaPro(int remaining, int limit) {
    return 'Pro · Te quedan $remaining/$limit creaciones hoy';
  }

  @override
  String get aiQuotaExhaustedFree =>
      'Ya usaste la creación gratis de hoy · 3 al día con Pro';

  @override
  String get aiQuotaExhaustedPro =>
      'Creaciones de hoy agotadas · se renuevan mañana';

  @override
  String get aiResultTitle => 'Tu fondo de pantalla';

  @override
  String get aiPreviewHint => 'Toca para mostrar/ocultar la vista de bloqueo';

  @override
  String get aiActionApply => 'Aplicar';

  @override
  String get aiActionSave => 'Guardar';

  @override
  String get aiActionShare => 'Compartir';

  @override
  String get aiActionRegenerate => 'Otra vez';

  @override
  String get aiApplied => '¡Fondo de pantalla aplicado!';

  @override
  String get aiApplyFailed =>
      'No se pudo aplicar el fondo. Inténtalo de nuevo.';

  @override
  String get aiSaved => '¡Guardado en la galería!';

  @override
  String get aiSaveFailed =>
      'No se pudo guardar. Asegúrate de conceder el permiso.';

  @override
  String get aiShareText => 'Creado con IA en 4K-HD Fondos de Pantalla ✨';

  @override
  String get aiErrorTitle => 'No se pudo crear la imagen';

  @override
  String get aiErrorNetwork =>
      'Revisa tu conexión a Internet e inténtalo de nuevo.';

  @override
  String get aiErrorRateLimit =>
      'Lo intentaste muy rápido. Espera unos 45 segundos e inténtalo de nuevo.';

  @override
  String get aiErrorUnavailable =>
      'El servicio de IA no está disponible ahora. Inténtalo más tarde.';

  @override
  String get aiErrorGeneric => 'Algo salió mal. ¿Lo intentas de nuevo?';

  @override
  String get aiNotCharged => 'Tranquilo, no se descontó de tu límite.';

  @override
  String get aiTryAgain => 'Reintentar';

  @override
  String get styleRealistic => 'Realista';

  @override
  String get styleAnime => 'Anime';

  @override
  String get styleDigitalArt => 'Arte digital';

  @override
  String get styleFantasy => 'Fantasía';

  @override
  String get styleMinimalist => 'Minimalista';

  @override
  String get styleAbstract => 'Abstracto';

  @override
  String get styleNature => 'Naturaleza';

  @override
  String get styleSpace => 'Espacio';

  @override
  String get styleRetro => 'Retro';

  @override
  String get styleWatercolor => 'Acuarela';

  @override
  String get previewButton => 'Vista previa';

  @override
  String get previewLockScreen => 'Pantalla de bloqueo';

  @override
  String get previewHomeScreen => 'Pantalla de inicio';

  @override
  String get previewTapHint => 'Toca para ocultar la interfaz';

  @override
  String get previewApply => 'Aplicar este fondo';

  @override
  String shareWallpaperText(String url) {
    return 'Encontré este fondo de pantalla en la app 4K-HD Wallpapers 👉 $url';
  }

  @override
  String get supportSection => 'Soporte y comunidad';

  @override
  String get rateApp => 'Valorar la app';

  @override
  String get rateAppSubtitle => '¿Te gusta? Apóyanos con 5 estrellas';

  @override
  String get shareApp => 'Compartir con amigos';

  @override
  String get shareAppSubtitle => 'Recomienda la app a quienes quieres';

  @override
  String shareAppText(String url) {
    return 'Miles de fondos 4K y un estudio de IA: $url';
  }

  @override
  String get telegramCommunity => 'Comunidad de Telegram';

  @override
  String get telegramCommunitySubtitle =>
      'Entérate primero de los nuevos fondos';

  @override
  String get linkOpenFailed => 'No se pudo abrir el enlace';

  @override
  String get storageSection => 'Almacenamiento';

  @override
  String get clearCache => 'Borrar caché';

  @override
  String cacheSize(String size) {
    return '$size en uso';
  }

  @override
  String get clearCacheConfirmTitle => '¿Borrar la caché?';

  @override
  String get clearCacheConfirmBody =>
      'Las imágenes que abriste se eliminarán de este dispositivo. Tus favoritos y ajustes se conservan; las imágenes se descargarán de nuevo al abrirlas.';

  @override
  String get clearCacheAction => 'Borrar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get clearCacheDone => 'Caché borrada';

  @override
  String get savedToPhotosTitle => 'Guardado en Fotos';

  @override
  String get savedToPhotosHowTo =>
      'Para usarla como fondo de pantalla, abre la imagen en la app Fotos, toca el icono Compartir y elige «Usar como fondo de pantalla».';

  @override
  String get okAction => 'Aceptar';
}
