/// Erreur renvoyée par un service en ligne (Rebrickable, Brickset, images).
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.invalidKey = false});

  final String message;
  final int? statusCode;

  /// La clé API est refusée.
  final bool invalidKey;

  /// Ressource absente (set inconnu du service, image supprimée).
  bool get notFound =>
      statusCode == 404 || statusCode == 410 || statusCode == 403;

  @override
  String toString() => message;
}
