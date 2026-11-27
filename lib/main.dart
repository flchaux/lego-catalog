import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'data/catalog_database.dart';
import 'data/database.dart';
import 'services/app_paths.dart';
import 'services/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // La fusion ouvre volontairement une seconde base (l'archive importée).
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  try {
    final paths = await AppPaths.resolve();
    final db = AppDatabase.open(paths.collectionDb);
    // Ouvre la base tout de suite : une erreur s'affiche dès le démarrage.
    await db.deviceId();
    final catalog = CatalogDatabase.open(paths.catalogDb);
    final store = SettingsStore(paths.settingsFile);
    final settings = await store.load();
    runApp(
      ProviderScope(
        overrides: [
          appPathsProvider.overrideWithValue(paths),
          databaseProvider.overrideWithValue(db),
          catalogDbProvider.overrideWithValue(catalog),
          settingsStoreProvider.overrideWithValue(store),
          initialSettingsProvider.overrideWithValue(settings),
        ],
        child: const BriquothequeApp(),
      ),
    );
  } catch (e, stack) {
    runApp(StartupErrorApp(error: '$e\n\n$stack'));
  }
}
