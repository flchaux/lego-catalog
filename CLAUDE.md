# CLAUDE.md

Ce dépôt contient **Briquothèque**, une application Flutter de gestion de collection de sets de construction (Lego et autres marques), pour Windows et Android. Elle fonctionne hors ligne, sans serveur ni compte. Les deux appareils s'échangent la collection par une archive .zip avec fusion à l'import.

## Documents de référence

- `docs/cahier-des-charges.md` : choix techniques, modèle de données, écrans, catalogue Rebrickable, Brickset, BrickLink, export et fusion, compilation. C'est la référence en cas de doute.
- `docs/fonctionnalites.md` : description des fonctions côté utilisateur. Les libellés de l'interface doivent correspondre à ce document.

Lire les deux documents en entier avant toute évolution.

## État

Les six lots du cahier des charges sont livrés (version v1.0.0). Les points ouverts ont été tranchés avec l'utilisateur (voir la fin du cahier des charges). Version v1.1.0 : tri de l'inventaire (couleur par défaut, nom, référence, quantité prévue, manquantes en premier), dans `lib/features/inventaire/inventory_sort.dart`.

## Méthode de travail

- Avant une évolution : présenter un plan court (fichiers créés ou modifiés, tests prévus) et attendre la validation de l'utilisateur, sauf s'il demande explicitement d'enchaîner.
- À la fin : `flutter analyze` sans aucun message (le workflow échoue aussi sur les « info »), `flutter test` au vert, commit, puis expliquer la livraison en termes de fonctions visibles.
- Un point non prévu par le cahier des charges : poser la question plutôt que décider seul.
- L'utilisateur ne relit pas le code. Il juge l'application installée. Expliquer chaque livraison en français simple, sans tirets cadratins.

## Pile technique

Flutter 3.50.1 (canal stable, version fixée dans le workflow), Dart 3.14.

- Interface : `package:material_ui/material_ui.dart` (Material est sorti du SDK depuis Flutter 3.47 ; `package:flutter/material.dart` est obsolète). Localisation : `GlobalMaterialLocalizations.delegates`, langue française.
- Bibliothèques : drift + sqlite3 (version 3, qui remplace sqlite3_flutter_libs abandonné), flutter_riverpod, uuid, mobile_scanner, flutter_image_compress (Android), image (réduction des photos sous Windows), image_picker (appareil photo), archive, file_picker, share_plus, path_provider, open_filex, url_launcher, http. Pas d'autre dépendance sans le demander.
- Sous Linux (tests uniquement), sqlite3 utilise la bibliothèque du système (`hooks.user_defines` dans pubspec.yaml).
- Android : compilation avec Java 21 (AGP 9). Lors d'une montée de version de Flutter, surveiller l'avertissement « plugins that apply Kotlin Gradle Plugin » visant flutter_image_compress : s'il devient bloquant, réduire les photos Android avec les options maxWidth et maxHeight d'image_picker.

## Organisation du code

```
lib/
  main.dart            ouverture des bases, démarrage
  app/                 application, thème, navigation PC/téléphone, providers riverpod,
                       modèle de la liste (filtres, tri, totaux), mise en forme française
  data/                base drift (tables.dart, database.dart, queries.dart),
                       catalogue (catalog_database.dart), identifiants, horloge, listes de valeurs
  services/            chemins, fichiers (photos, PDF), Rebrickable (catalogue CSV, API),
                       Brickset, téléchargements en attente, export/import/fusion/sauvegardes,
                       export CSV, BrickLink (lien, Wanted List), réglages locaux
  features/            un dossier par écran : collection, set, exemplaire, ajout, inventaire, reglages
  widgets/             éléments communs (images, pièces jointes, boîtes de dialogue)
test/                  tests unitaires et d'interface
test_screens/          captures d'écran de contrôle (hors workflow)
tool/make_icons.py     génération des icônes Android et Windows
windows/installer/     script Inno Setup de l'installateur
docs/                  cahier des charges et fonctionnalités
```

## Règles impératives

- Toutes les tables de la collection ont `id` (UUID texte), `updated_at` (millisecondes UTC, mis à jour à chaque modification, jamais en recul : `Clock.touch`) et `deleted` (booléen). Ne jamais effacer une ligne : passer `deleted` à vrai.
- Les lignes qui peuvent être créées sur les deux appareils pour la même chose ont un UUID version 5 calculé (`Ids` : set du catalogue, marque, pièce d'inventaire, pièce manquante, code-barres), pour que la fusion ne crée pas de doublon.
- Aucun chemin absolu en base. Photos, images et PDF sont rangés sous le dossier de données de l'application et référencés par un chemin relatif (`photos/<uuid>.jpg`). Un nouveau contenu reçoit toujours un nouveau nom de fichier (l'import ne remplace jamais un fichier existant).
- Le champ `pc_folder_path` est masqué sur Android.
- La table `meta` porte la version du schéma (`AppDatabase.currentSchemaVersion`). Toute modification du schéma passe par une migration drift et une incrémentation de cette version. La fusion migre d'abord la base importée.
- Les clés API Rebrickable et Brickset sont saisies dans les réglages et stockées localement (`settings.json`, non exporté). Jamais de clé dans le code ni dans le dépôt.
- BrickLink n'est jamais appelé par API : uniquement le lien vers la page du set et l'export XML Wanted List.
- Interface entièrement en français.
- Le nom de l'application ne contient pas le mot LEGO.

## Commandes

```
flutter pub get
dart run build_runner build      # génération drift
flutter analyze
flutter test
flutter test --update-goldens test_screens/screenshots_test.dart   # captures de contrôle
flutter run -d windows           # sur un PC Windows uniquement
```

Les exécutables sont produits par GitHub Actions (`.github/workflows/ci.yml`) : à chaque envoi sur `main` (fichiers dans l'onglet Actions), et à chaque tag `v*` ou lancement manuel avec une version (publication dans Releases : installateur .exe, .zip portable, .apk). Inutile de compiler Windows ou Android en local.

Dans les tests d'interface, créer la base et l'écrire dans la zone du test (pas dans `tester.runAsync`), sinon drift et le temps simulé se bloquent mutuellement.
