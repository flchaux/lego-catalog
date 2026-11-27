import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/collection/collection_screen.dart';
import '../features/set/set_detail_screen.dart';
import 'navigation.dart';
import 'providers.dart';
import 'theme.dart';
import 'version.dart';

/// Application Briquothèque.
class BriquothequeApp extends ConsumerStatefulWidget {
  const BriquothequeApp({super.key});

  @override
  ConsumerState<BriquothequeApp> createState() => _BriquothequeAppState();
}

class _BriquothequeAppState extends ConsumerState<BriquothequeApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startup());
  }

  Future<void> _startup() async {
    await ref.read(exchangeServiceProvider).cleanTemp();
    // Relance des téléchargements en attente (images, inventaires...).
    ref.read(downloadTimerProvider);
    final downloads = ref.read(downloadProvider.notifier);
    await downloads.refreshPending();
    if (ref.read(downloadProvider).pending.total > 0) {
      await downloads.run();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [Locale('fr', 'FR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const HomeScreen(),
    );
  }
}

/// Écran principal : liste seule (téléphone) ou liste et fiche côte à côte
/// (PC).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < wideBreakpoint) {
          return const CollectionScreen();
        }
        final listWidth = (constraints.maxWidth * 0.42).clamp(380.0, 560.0);
        return Row(
          children: [
            SizedBox(width: listWidth, child: const CollectionScreen()),
            const VerticalDivider(width: 1),
            const Expanded(child: _DetailPane()),
          ],
        );
      },
    );
  }
}

/// Partie droite sur PC : fiche du set sélectionné, avec sa propre
/// navigation (fiche du set, exemplaire, inventaire).
class _DetailPane extends ConsumerWidget {
  const _DetailPane();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedSetProvider);
    if (selected == null) {
      final theme = Theme.of(context);
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.touch_app_outlined,
                size: 56,
                color: theme.colorScheme.outline,
              ),
              const SizedBox(height: 12),
              Text(
                'Choisis un set dans la liste pour afficher sa fiche.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Navigator(
      key: ValueKey(selected),
      onGenerateInitialRoutes: (navigator, name) => [
        MaterialPageRoute<void>(
          builder: (_) => SetDetailScreen(setId: selected, embedded: true),
        ),
      ],
    );
  }
}

/// Écran affiché si l'application ne peut pas démarrer.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.error});

  final String error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [Locale('fr', 'FR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        appBar: AppBar(title: const Text(appName)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "L'application n'a pas pu ouvrir sa base de données.",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SelectableText(error),
            ],
          ),
        ),
      ),
    );
  }
}
