# Briquothèque

Application de gestion d'une collection de sets de construction (Lego et autres marques) pour Windows et Android. Elle fonctionne hors ligne, sans compte ni serveur. Le PC et le téléphone s'échangent la collection par un fichier .zip, avec fusion à l'import.

Documents : `docs/fonctionnalites.md` (ce que fait l'application) et `docs/cahier-des-charges.md` (comment elle est construite).

## Télécharger et installer

Les fichiers de chaque version sont sur la page [Releases](https://github.com/flchaux/lego-catalog/releases) :

| Fichier | Pour |
| --- | --- |
| `briquotheque-setup-vX.Y.Z.exe` | Windows : installateur (recommandé) |
| `briquotheque-vX.Y.Z-windows-portable.zip` | Windows sans installation : décompresser, puis lancer `briquotheque.exe` |
| `briquotheque-vX.Y.Z.apk` | Android 8 ou plus récent |

- **Windows** : l'installateur n'est pas signé. Si Windows affiche « Windows a protégé votre ordinateur », cliquer sur « Informations complémentaires » puis « Exécuter quand même ». Aucun droit d'administrateur n'est demandé. La désinstallation (Paramètres > Applications) ne supprime pas la collection.
- **Android** : télécharger le .apk sur le téléphone, l'ouvrir, puis autoriser l'installation depuis cette source.
- **Mise à jour** : installer la nouvelle version par-dessus l'ancienne. La collection est conservée.

## Première utilisation

1. Réglages > **Mettre à jour le catalogue** : télécharge la liste de tous les sets Lego (quelques Mo). La recherche fonctionne ensuite sans connexion.
2. Réglages > **Clé API Rebrickable** (gratuite, compte sur rebrickable.com, puis Profil > Paramètres > API) : inventaires des pièces et nombre de minifigs.
3. Réglages > **Clé API Brickset** (gratuite, à demander sur brickset.com) : recherche par code-barres et description officielle des sets. Facultative : sans elle, un code-barres inconnu se tape une fois et l'application le retient.
4. Bouton **Ajouter un set** : taper un numéro (75192) ou un nom, ou scanner le code-barres de la boîte sur le téléphone.

Échange entre appareils : Réglages > **Exporter la collection** sur un appareil, transférer le .zip (câble USB, Google Drive, e-mail, partage Android), puis Réglages > **Importer une archive** sur l'autre.

## Compilation (GitHub Actions)

Le workflow `.github/workflows/ci.yml` compile tout en ligne, sans PC Windows ni Android Studio :

- à chaque envoi sur `main` : tests, puis .apk, installateur .exe et .zip Windows, téléchargeables dans l'onglet Actions (rubrique « Artifacts » de la compilation) ;
- à chaque tag `v*` (par exemple `v1.1.0`) : même chose, puis publication dans la page Releases ;
- bouton **Run workflow** (onglet Actions > CI) : compilation à la demande ; en indiquant une version (`v1.1.0`), la Release est créée ou mise à jour.

Le dépôt est public : les compilations sont gratuites et illimitées.

### Signature Android

Pour qu'une nouvelle version de l'.apk s'installe par-dessus l'ancienne, il faut toujours la même clé de signature. Elle est rangée dans quatre secrets du dépôt (Settings > Secrets and variables > Actions) :

- `ANDROID_KEYSTORE_BASE64` : le fichier .jks encodé en base64 ;
- `ANDROID_KEYSTORE_PASSWORD` ;
- `ANDROID_KEY_ALIAS` : `upload` ;
- `ANDROID_KEY_PASSWORD`.

Garder une copie du fichier .jks et des mots de passe hors de GitHub. Sans ces secrets, l'.apk est signé avec une clé temporaire (les notes de la version le signalent) : il faudrait alors désinstaller l'application avant chaque mise à jour.

Pour créer une nouvelle clé (une seule fois, sur un poste où Java est installé) :

```
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Encodage en base64 : `base64 -w0 upload-keystore.jks` sous Linux, `[Convert]::ToBase64String([IO.File]::ReadAllBytes("upload-keystore.jks"))` sous PowerShell.

## Développement

```
flutter pub get
dart run build_runner build      # génération du code drift
flutter analyze
flutter test
flutter run -d windows           # sur un PC Windows uniquement
```

Captures d'écran de contrôle (rendu avec les vraies polices, sans appareil) :

```
flutter test --update-goldens test_screens/screenshots_test.dart
```

Les images sont écrites dans `test_screens/goldens/`. Sous Linux, les tests utilisent la bibliothèque SQLite du système (`libsqlite3-dev`).
