import 'dart:io';

/// Nom affiché de l'application.
const String appName = 'Briquothèque';

/// Version de l'application, fournie à la compilation par le workflow GitHub
/// (--dart-define=APP_VERSION=1.2.3).
const String appVersion = String.fromEnvironment(
  'APP_VERSION',
  defaultValue: '1.0.0',
);

/// Type d'appareil, inscrit dans le manifeste des exports.
String get deviceName {
  if (Platform.isAndroid) return 'Android';
  if (Platform.isWindows) return 'Windows';
  return Platform.operatingSystem;
}
