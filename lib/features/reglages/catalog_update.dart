import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../services/rebrickable/catalog_updater.dart';
import '../../widgets/common.dart';
import '../../widgets/progress_dialog.dart';

/// Télécharge la liste des sets de Rebrickable et recharge le catalogue
/// local. Renvoie vrai en cas de succès.
Future<bool> updateCatalog(BuildContext context, WidgetRef ref) async {
  try {
    final count = await runWithProgress<int>(
      context,
      title: 'Mise à jour du catalogue',
      task: (progress) =>
          CatalogUpdater(
            db: ref.read(catalogDbProvider),
            client: ref.read(httpClientProvider),
          ).update(
            onProgress: (step, fraction) =>
                progress.value = ProgressInfo(step, fraction),
          ),
    );
    ref.invalidate(catalogInfoProvider);
    if (context.mounted) {
      showMessage(context, 'Catalogue à jour : ${formatInt(count)} sets.');
    }
    return true;
  } catch (e) {
    if (context.mounted) {
      showMessage(
        context,
        'Mise à jour impossible. Vérifie la connexion internet puis réessaie. ($e)',
        error: true,
      );
    }
    return false;
  }
}
