/// Mise en forme des nombres, montants et dates, à la française.
library;

/// 1234 -> « 1 234 » (espace insécable fine).
String formatInt(int? value) {
  if (value == null) return '';
  final negative = value < 0;
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(digits[i]);
  }
  return '${negative ? '-' : ''}$buffer';
}

/// 123456 centimes -> « 1 234,56 € ».
String formatEuros(int? cents, {bool withSymbol = true}) {
  if (cents == null) return '';
  final negative = cents < 0;
  final abs = cents.abs();
  final euros = formatInt(abs ~/ 100);
  final rest = (abs % 100).toString().padLeft(2, '0');
  return '${negative ? '-' : ''}$euros,$rest${withSymbol ? ' €' : ''}';
}

/// Montant pour un fichier CSV : « 1234,56 » (sans séparateur de milliers).
String formatEurosPlain(int? cents) {
  if (cents == null) return '';
  final negative = cents < 0;
  final abs = cents.abs();
  return '${negative ? '-' : ''}${abs ~/ 100},${(abs % 100).toString().padLeft(2, '0')}';
}

/// Lit un montant saisi (« 12,5 », « 1 234,56 € », « 12.50 ») en centimes.
/// Renvoie null si la saisie est vide ; lève FormatException si illisible.
int? parseEuros(String input) {
  var s = input
      .replaceAll('€', '')
      .replaceAll(' ', '')
      .replaceAll(' ', '')
      .replaceAll(' ', '')
      .trim();
  if (s.isEmpty) return null;
  s = s.replaceAll(',', '.');
  // Garde uniquement le dernier point comme séparateur décimal.
  final lastDot = s.lastIndexOf('.');
  if (lastDot >= 0) {
    s = s.substring(0, lastDot).replaceAll('.', '') + s.substring(lastDot);
  }
  final value = double.tryParse(s);
  if (value == null || value.isNaN || value.isInfinite) {
    throw const FormatException('Montant illisible');
  }
  return (value * 100).round();
}

/// « 2026-11-27 » -> « 27/11/2026 ».
String formatIsoDate(String? iso) {
  if (iso == null || iso.length < 10) return iso ?? '';
  final y = iso.substring(0, 4);
  final m = iso.substring(5, 7);
  final d = iso.substring(8, 10);
  return '$d/$m/$y';
}

/// Date -> « 2026-11-27 ».
String toIsoDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// « 2026-11-27 » -> DateTime (heure locale, minuit), ou null.
DateTime? parseIsoDate(String? iso) {
  if (iso == null || iso.length < 10) return null;
  final y = int.tryParse(iso.substring(0, 4));
  final m = int.tryParse(iso.substring(5, 7));
  final d = int.tryParse(iso.substring(8, 10));
  if (y == null || m == null || d == null) return null;
  return DateTime(y, m, d);
}

/// Horodatage en millisecondes -> « 27/11/2026 à 18:00 » (heure locale).
String formatTimestamp(int ms) {
  final t = DateTime.fromMillisecondsSinceEpoch(ms);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(t.day)}/${two(t.month)}/${t.year} à ${two(t.hour)}:${two(t.minute)}';
}

/// Taille de fichier lisible : « 12,4 Mo ».
String formatBytes(int? bytes) {
  if (bytes == null) return '';
  if (bytes < 1024) return '$bytes o';
  const units = ['Ko', 'Mo', 'Go'];
  var value = bytes / 1024;
  var unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit++;
  }
  final text = value >= 100
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(1).replaceAll('.', ',');
  return '$text ${units[unit]}';
}

/// Accorde un nom avec un nombre : « 1 set », « 3 sets ».
String plural(int count, String singular, [String? pluralForm]) =>
    '${formatInt(count)} ${count > 1 ? (pluralForm ?? '${singular}s') : singular}';
