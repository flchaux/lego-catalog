# Collection de briques

Application de gestion de collection de sets de construction pour Windows et Android. Le nom définitif reste à choisir.

Documents : `docs/fonctionnalites.md` (ce que fait l'application) et `docs/cahier-des-charges.md` (comment elle est construite).

## Mise en route

1. Créer un dépôt sur GitHub (public : compilations gratuites sans limite, privé : quota mensuel gratuit), puis y envoyer ce dossier.
2. Créer la clé de signature Android, une seule fois, sur un poste où Java est installé :

   ```
   keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```

   Garder une copie de ce fichier et des mots de passe hors de GitHub. Sans eux, les mises à jour ne s'installeront plus par-dessus l'ancienne version.
3. Dans le dépôt GitHub, Settings > Secrets and variables > Actions, créer quatre secrets :
   - `ANDROID_KEYSTORE_BASE64` : le contenu du fichier .jks encodé en base64 (`base64 -w0 upload-keystore.jks` sous Linux, `[Convert]::ToBase64String([IO.File]::ReadAllBytes("upload-keystore.jks"))` sous PowerShell)
   - `ANDROID_KEYSTORE_PASSWORD`
   - `ANDROID_KEY_ALIAS` : `upload`
   - `ANDROID_KEY_PASSWORD`
4. Ouvrir le dépôt avec Claude Code et lui demander : « Lis CLAUDE.md et les deux documents de docs/, puis propose-moi le plan du lot 1. »

## Versions

Chaque tag `v*` (par exemple `v0.1.0`) déclenche la compilation. Le .zip Windows et le .apk Android apparaissent ensuite dans la page Releases du dépôt.
