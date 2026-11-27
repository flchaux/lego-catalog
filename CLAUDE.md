# CLAUDE.md

Ce dépôt contient une application Flutter de gestion de collection de sets de construction (Lego et autres marques), pour Windows et Android. Elle fonctionne hors ligne, sans serveur ni compte. Les deux appareils s'échangent la collection par une archive .zip avec fusion à l'import.

## Documents de référence

- `docs/cahier-des-charges.md` : choix techniques, modèle de données, écrans, catalogue Rebrickable, BrickLink, export et fusion, compilation, ordre des lots. C'est la référence en cas de doute.
- `docs/fonctionnalites.md` : description des fonctions côté utilisateur. Les libellés de l'interface doivent correspondre à ce document.

Lire les deux documents en entier avant de commencer un lot.

## Méthode de travail

- Le développement suit les six lots de la section « Ordre de développement » du cahier des charges, dans l'ordre.
- Avant chaque lot : présenter un plan court (fichiers créés ou modifiés, tests prévus) et attendre la validation de l'utilisateur.
- À la fin de chaque lot : `flutter analyze` sans erreur, `flutter test` au vert, commit, puis demander à l'utilisateur de tester la version compilée sur son PC et son téléphone. Ne pas commencer le lot suivant sans son accord.
- Un point non prévu par le cahier des charges : poser la question plutôt que décider seul. Les points encore ouverts sont listés à la fin du cahier des charges.
- L'utilisateur ne relit pas le code. Il juge l'application installée. Expliquer chaque livraison en termes de fonctions visibles, en français simple.

## Pile technique

Flutter (canal stable), Dart. Bibliothèques : drift + sqlite3_flutter_libs, riverpod, uuid, mobile_scanner, flutter_image_compress, archive, file_picker, share_plus, path_provider, open_filex, url_launcher, http. Pas d'autre dépendance sans le demander.

## Organisation du code

```
lib/
  main.dart
  app/          thème, navigation, mise en page PC (liste + fiche côte à côte) et téléphone
  data/         base drift : tables, migrations, requêtes
  services/     rebrickable, export_import, fusion, fichiers (photos, PDF), bricklink (lien et Wanted List)
  features/     un dossier par écran : collection, set, exemplaire, ajout, inventaire, reglages
test/           tests unitaires : base, import du catalogue, export, fusion, Wanted List
docs/           cahier des charges et fonctionnalités
```

## Règles impératives

- Toutes les tables ont `id` (UUID texte), `updated_at` (horodatage UTC, mis à jour à chaque modification) et `deleted` (booléen). Ne jamais effacer une ligne : passer `deleted` à vrai.
- Aucun chemin absolu en base. Photos, images et PDF sont rangés sous le dossier de données de l'application et référencés par un chemin relatif (`photos/<uuid>.jpg`).
- Le champ `pc_folder_path` est masqué sur Android.
- La table `meta` porte la version du schéma. Toute modification du schéma passe par une migration drift et une incrémentation de cette version.
- La clé API Rebrickable est saisie dans les réglages et stockée localement. Jamais de clé dans le code ni dans le dépôt.
- BrickLink n'est jamais appelé par API : uniquement le lien vers la page du set et l'export XML Wanted List.
- Interface entièrement en français.
- Le nom de l'application ne contient pas le mot LEGO.

## Commandes

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # génération drift
flutter analyze
flutter test
flutter run -d windows        # sur un PC Windows uniquement
```

Les exécutables sont produits par GitHub Actions (`.github/workflows/ci.yml`) à chaque tag `v*` : un .zip Windows et un .apk Android, publiés dans les Releases du dépôt. Inutile de compiler Windows en local.

## Lot 1 : premières actions

1. `flutter create --org fr.chaux --project-name collection_briques --platforms windows,android .` à la racine du dépôt, sans écraser `CLAUDE.md`, `README.md`, `docs/` ni `.github/`.
2. Configurer la signature Android dans `android/app/build.gradle` (ou `.kts`) : lire `android/key.properties` s'il existe, sinon signer en debug. Le workflow crée `key.properties` et le fichier de clé à partir des secrets `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`. Ces deux fichiers sont dans `.gitignore`.
3. Créer le schéma drift complet décrit dans le cahier des charges, avec ses tests.
4. Vérifier que le workflow passe, puis poser le tag `v0.1.0`.
