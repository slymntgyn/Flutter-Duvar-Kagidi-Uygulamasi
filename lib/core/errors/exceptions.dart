/// Sunucu kaynaklı exception.
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException(this.message, {this.statusCode});

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

/// Ag baglanti exception.
class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}

/// Cache/storage exception.
class CacheException implements Exception {
  final String message;
  const CacheException(this.message);

  @override
  String toString() => 'CacheException: $message';
}

/// AI servis hatasinin turu. Ekran kullaniciya gosterecegi mesaji bu ture
/// gore secer (mesaj metninde kelime aramak yerine).
enum AIErrorKind {
  /// Internet yok / zaman asimi.
  network,

  /// Saglayici anahtari yok, gecersiz veya yetkisiz (401/403).
  unavailable,

  /// Cok sik istek / ucretsiz kota (429, 402).
  rateLimit,

  /// Saglayici tarafinda gecici hata (5xx) veya gecersiz yanit.
  server,

  /// Siniflandirilamayan hata.
  unknown,
}

/// AI servis exception.
class AIServiceException implements Exception {
  final String message;
  final AIErrorKind kind;
  const AIServiceException(this.message, {this.kind = AIErrorKind.unknown});

  @override
  String toString() => 'AIServiceException: $message';
}

