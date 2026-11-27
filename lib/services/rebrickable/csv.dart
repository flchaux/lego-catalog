/// Lecture et écriture de fichiers CSV.
library;

/// Découpe un texte CSV (séparateur virgule par défaut, guillemets doubles,
/// guillemets doublés à l'intérieur d'un champ, retours à la ligne permis
/// dans un champ entre guillemets).
List<List<String>> parseCsv(String text, {String separator = ','}) {
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var inQuotes = false;
  var fieldStarted = false;
  final sep = separator.codeUnitAt(0);
  const quote = 0x22; // "
  const cr = 0x0D;
  const lf = 0x0A;

  void endField() {
    row.add(field.toString());
    field.clear();
    fieldStarted = false;
  }

  void endRow() {
    endField();
    if (!(row.length == 1 && row.first.isEmpty)) rows.add(row);
    row = <String>[];
  }

  var start = 0;
  // Ignore l'éventuelle marque d'ordre des octets (BOM).
  if (text.isNotEmpty && text.codeUnitAt(0) == 0xFEFF) start = 1;

  for (var i = start; i < text.length; i++) {
    final c = text.codeUnitAt(i);
    if (inQuotes) {
      if (c == quote) {
        if (i + 1 < text.length && text.codeUnitAt(i + 1) == quote) {
          field.writeCharCode(quote);
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        field.writeCharCode(c);
      }
      continue;
    }
    if (c == quote && !fieldStarted) {
      inQuotes = true;
      fieldStarted = true;
    } else if (c == sep) {
      endField();
    } else if (c == lf) {
      endRow();
    } else if (c == cr) {
      if (i + 1 < text.length && text.codeUnitAt(i + 1) == lf) i++;
      endRow();
    } else {
      field.writeCharCode(c);
      fieldStarted = true;
    }
  }
  if (field.isNotEmpty || row.isNotEmpty || fieldStarted) endRow();
  return rows;
}

/// Tableau CSV avec accès aux colonnes par leur nom (première ligne).
class CsvTable {
  CsvTable(String text) {
    final rows = parseCsv(text);
    if (rows.isEmpty) {
      header = const [];
      this.rows = const [];
      return;
    }
    header = rows.first.map((h) => h.trim().toLowerCase()).toList();
    this.rows = rows.sublist(1);
  }

  late final List<String> header;
  late final List<List<String>> rows;

  /// Position d'une colonne, ou lève une erreur si elle manque.
  int column(String name) {
    final i = header.indexOf(name.toLowerCase());
    if (i < 0) {
      throw FormatException('Colonne « $name » absente du fichier CSV.');
    }
    return i;
  }

  int? optionalColumn(String name) {
    final i = header.indexOf(name.toLowerCase());
    return i < 0 ? null : i;
  }
}

/// Valeur d'une cellule, ou chaîne vide si la ligne est trop courte.
String cell(List<String> row, int? index) =>
    index == null || index >= row.length ? '' : row[index];

/// Échappe une valeur pour un CSV à séparateur point-virgule (Excel français).
String csvEscape(String value, {String separator = ';'}) {
  final needsQuotes =
      value.contains(separator) ||
      value.contains('"') ||
      value.contains('\n') ||
      value.contains('\r');
  if (!needsQuotes) return value;
  return '"${value.replaceAll('"', '""')}"';
}
