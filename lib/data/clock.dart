/// Horloge de l'application, remplaçable dans les tests.
///
/// Les horodatages sont des millisecondes depuis le 1er janvier 1970 en UTC.
class Clock {
  Clock._();

  /// Source de l'heure courante. Les tests peuvent la remplacer.
  static int Function() nowMs = () => DateTime.now().millisecondsSinceEpoch;

  /// Heure courante (millisecondes UTC).
  static int now() => nowMs();

  /// Horodatage d'une modification : jamais antérieur ni égal à la version
  /// précédente de la ligne, même si l'horloge de l'appareil a reculé.
  static int touch(int? previous) {
    final n = nowMs();
    if (previous != null && n <= previous) return previous + 1;
    return n;
  }
}
