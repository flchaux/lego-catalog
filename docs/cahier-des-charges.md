# Cahier des charges : Briquothèque, application de collection de sets

## Objectif et périmètre

L'application gère une collection personnelle de sets de construction (Lego et autres marques), sur le modèle d'Ant Movie Collector. Elle fonctionne sur PC Windows et sur Android, entièrement hors ligne, sans serveur ni compte utilisateur.

- Plateformes : Windows 10 et 11, Android 8 ou plus récent. Pas de version web.
- Données : une base SQLite locale sur chaque appareil, avec les photos et les PDF dans un dossier à côté.
- Échange entre appareils : export d'une archive .zip, puis import avec fusion sur l'autre appareil.
- Saisie : sur les deux appareils. Le téléphone sert aussi à ajouter un set en magasin par scan du code-barres ou saisie du numéro.
- Langue de l'interface : français.
- Le nom de l'application ne contient pas le mot LEGO, qui est une marque déposée. Nom retenu : **Briquothèque**.

## Choix techniques

L'application est écrite en Flutter (langage Dart), avec un seul code pour Windows et Android. Les bibliothèques ci-dessous sont les plus utilisées dans leur domaine.

| Besoin | Bibliothèque |
| --- | --- |
| Interface Material | material_ui (sorti du SDK Flutter depuis la version 3.47) |
| Base de données SQLite | drift + sqlite3 (version 3, successeur de sqlite3_flutter_libs, abandonné) |
| État de l'application | riverpod |
| Identifiants uniques | uuid |
| Scan de code-barres (Android) | mobile_scanner |
| Réduction des photos | flutter_image_compress (Android), image (Windows, où flutter_image_compress ne fonctionne pas) |
| Prise de photo (Android) | image_picker |
| Archive d'export | archive |
| Choix d'un fichier à importer | file_picker |
| Partage de l'archive (Android) | share_plus |
| Dossiers de l'application | path_provider |
| Ouverture des PDF et des liens | open_filex, url_launcher |
| Appels à l'API Rebrickable | http |

Règles pour le développement :

- Tests automatiques (flutter test) pour la base, l'import du catalogue et la fusion des exports.
- Aucun chemin absolu enregistré en base : les fichiers sont rangés sous le dossier de l'application et référencés par un chemin relatif.
- La clé API Rebrickable est saisie dans les réglages, jamais écrite dans le code.

## Modèle de données

La base distingue la fiche du set, identique pour tous, et l'exemplaire que l'on possède. Un même set peut avoir plusieurs exemplaires.

Toutes les tables ont trois colonnes communes : `id` (UUID), `updated_at` (date et heure de dernière modification) et `deleted` (booléen). Une suppression met `deleted` à vrai au lieu d'effacer la ligne, pour que la fusion la transmette à l'autre appareil.

### Table set (fiche catalogue)

| Champ | Type | Remarque |
| --- | --- | --- |
| created_at | horodatage | Date d'ajout (tri « date d'ajout ») |
| brand | texte | Lego par défaut, liste modifiable (Cobi, Bluebrixx, Mega...) |
| set_number | texte | Avec suffixe de version : 75192-1 |
| name | texte | Nom officiel |
| theme | texte | Thème Rebrickable |
| subtheme | texte | Sous-thème, facultatif |
| year | entier | Année de sortie |
| piece_count | entier | Nombre de pièces officiel |
| minifig_count | entier | Nombre de minifigs |
| description | texte | Description officielle |
| image_path | texte | Image officielle, chemin relatif |
| source | liste | rebrickable ou manuel |
| image_url | texte | Adresse de l'image officielle tant qu'elle n'est pas téléchargée |
| inventory_loaded | booléen | Inventaire téléchargé de Rebrickable |
| brickset_checked | booléen | Description déjà cherchée sur Brickset |

### Table copy (exemplaire)

| Champ | Type | Remarque |
| --- | --- | --- |
| created_at | horodatage | Date d'ajout |
| set_id | UUID | Lien vers la fiche |
| status | liste | Possédé, souhaité, vendu |
| origin | liste | Provenance : achat neuf, achat d'occasion, cadeau, autre |
| purchase_place | texte | Magasin ou site |
| purchase_date | date | |
| purchase_price_cents | entier | En centimes d'euro (évite les erreurs d'arrondi) |
| estimated_value_cents | entier | En centimes d'euro, saisie manuelle d'après le guide des prix BrickLink |
| condition | liste | Neuf scellé, neuf ouvert, monté, démonté trié, démonté en vrac, incomplet |
| box_state | liste | Absente, abîmée, bon état, scellée |
| instructions_state | liste | Absente, abîmée, bon état |
| stickers_applied | booléen | Autocollants posés ou non (vide : non renseigné) |
| extras | texte | Éléments supplémentaires, texte libre |
| storage_location | texte | Lieu de rangement |
| pc_folder_path | texte | Chemin d'un dossier sur le PC, masqué sur Android |
| notes | texte | Notes personnelles |

### Autres tables

| Table | Contenu |
| --- | --- |
| attachment | Liens et fichiers d'un set ou d'un exemplaire : type (lien, PDF, vidéo), libellé, adresse ou chemin relatif, ordre. Nombre illimité. |
| photo | Photos d'un exemplaire : chemin relatif, ordre. Nombre illimité. |
| set_part | Inventaire officiel d'un set importé de Rebrickable : référence de pièce, couleur, quantité, pièce de rechange ou non, références BrickLink de la pièce et de la couleur. |
| missing_part | Pièces manquantes d'un exemplaire : référence, couleur, quantité manquante. |
| brand | Liste des marques modifiable par l'utilisateur. |
| barcode | Codes-barres mémorisés : code EAN ou UPC de la boîte, numéro du set. |

Une table `meta` contient le numéro de version du schéma et l'identifiant de l'appareil. Elle n'est pas fusionnée.

Les lignes qui peuvent être créées séparément sur les deux appareils pour la même chose (fiche d'un set du catalogue, marque, pièce d'inventaire, pièce manquante, code-barres) reçoivent un UUID calculé à partir de leur contenu (UUID version 5). Les deux appareils produisent alors le même identifiant, et la fusion ne crée pas de doublon. Une modification ne recule jamais `updated_at`, même si l'horloge de l'appareil a reculé.

## Écrans

L'application compte six écrans. Sur PC, la liste et la fiche s'affichent côte à côte. Sur téléphone, la fiche s'ouvre par-dessus la liste.

| Écran | Contenu |
| --- | --- |
| Liste de la collection | Vignette, numéro, nom, thème, année, état. Recherche par numéro ou nom, filtres (marque, thème, statut, état, année), tri. Affichage en liste ou en grille. Compteurs en tête : nombre de sets, total des pièces, valeur d'achat, valeur estimée. |
| Fiche d'un set | Image, données catalogue, liste des exemplaires possédés, pièces jointes, bouton « Voir sur BrickLink ». |
| Fiche d'un exemplaire | Tous les champs de la table copy, photos, pièces jointes, accès à l'inventaire. |
| Ajout d'un set | Saisie du numéro ou scan (Android), recherche dans le catalogue, puis création de la fiche et d'un premier exemplaire. Saisie manuelle complète si le set est absent du catalogue. |
| Inventaire | Liste des pièces du set avec image et couleur. Tri au choix, mémorisé sur l'appareil : couleur (par défaut, pièces regroupées sous un titre par couleur, couleurs voisines côte à côte, du noir au blanc puis de l'arc-en-ciel, transparentes à la fin), nom, référence, quantité prévue, manquantes en premier. Les pièces de rechange restent à la fin. Pour chaque pièce, saisie de la quantité manquante. Export des pièces manquantes au format Wanted List de BrickLink. |
| Réglages | Clé API Rebrickable, mise à jour du catalogue, export, import, liste des marques. |

## Catalogue Rebrickable

La recherche d'un set fonctionne hors ligne grâce à une copie locale de la liste des sets. Le détail (image, inventaire) est téléchargé à la demande, puis conservé.

1. Mise à jour du catalogue, lancée depuis les réglages : téléchargement des fichiers sets.csv et themes.csv de la page [Rebrickable Downloads](https://rebrickable.com/downloads/), puis chargement dans une base de recherche séparée de la collection (fichier catalog.sqlite, ni exporté ni fusionné). Les petits fichiers inventories.csv et inventory_minifigs.csv servent à compter les minifigs de chaque set. L'ensemble pèse quelques mégaoctets.
2. Ajout d'un set : recherche locale par numéro ou par nom, puis copie des données dans la table set.
3. Au même moment, si l'appareil est connecté : téléchargement de l'image officielle (adresse fournie par sets.csv, sans clé) et appel de l'API Rebrickable v3 pour l'inventaire des pièces, pièces des minifigs comprises (clé API saisie dans les réglages). Sans connexion, ces téléchargements restent en attente et sont relancés au démarrage, toutes les 10 minutes, ou par un bouton.
4. Les fichiers d'inventaire complets de Rebrickable (plusieurs centaines de mégaoctets) ne sont pas importés.

Le scan du code-barres (téléphone) lit le code EAN ou UPC de la boîte. Rebrickable ne permet pas de retrouver un set par son code-barres. Correspondance retenue :

1. l'application cherche d'abord dans ses codes-barres mémorisés (table barcode, échangée entre appareils) ;
2. sinon, si une clé API Brickset est saisie dans les réglages, elle interroge Brickset (méthode getSets) ;
3. sinon, l'utilisateur tape le numéro imprimé sur la boîte, une seule fois : le code est mémorisé.

Avec la même clé, Brickset fournit aussi la description officielle des sets, absente de Rebrickable.

Les images de Rebrickable servent à un usage personnel. Leurs conditions d'utilisation sont à relire avant toute diffusion publique de l'application.

### BrickLink

BrickLink n'est pas interrogé par l'application : son API est réservée aux vendeurs et n'accepte que des adresses IP fixes déclarées à l'avance. Il est utilisé de deux façons sans API.

- Bouton « Voir sur BrickLink » sur la fiche du set : ouvre `https://www.bricklink.com/v2/catalog/catalogitem.page?S=<numéro du set>` dans le navigateur. L'utilisateur y lit le guide des prix et recopie la valeur estimée.
- Export des pièces manquantes d'un exemplaire en fichier XML au format Wanted List de BrickLink (éléments ITEMTYPE, ITEMID, COLOR, MINQTY). L'utilisateur l'importe sur BrickLink pour commander les pièces. Les références BrickLink des pièces et des couleurs viennent de Rebrickable, qui fournit la correspondance. Une pièce sans correspondance est listée à part dans un message après l'export.

## Export, import et fusion

L'échange passe par une archive .zip transférée à la main (câble USB, Google Drive, partage Android). À l'import, l'application fusionne l'archive avec sa propre base : on peut donc saisir sur les deux appareils.

### Contenu de l'archive

```
collection-2026-11-27-1800.zip
  manifest.json      version du schéma, version de l'application, appareil, date, PDF inclus ou non
  collection.sqlite  copie de la base
  images/            images officielles
  photos/            photos des exemplaires
  files/             PDF et autres pièces jointes
```

À l'export, une case « Inclure les PDF » est décochée par défaut, car une notice pèse souvent 20 à 50 Mo. Les photos sont réduites à 2000 pixels de côté en JPEG dès leur ajout.

### Règles d'import

1. L'application refuse une archive dont la version de schéma est plus récente que la sienne, et demande de mettre à jour l'application.
2. Elle copie la base actuelle dans un dossier de sauvegarde avant toute modification. Les 5 dernières sauvegardes sont conservées, et un bouton permet de revenir à la précédente.
3. Pour chaque ligne de chaque table, repérée par son UUID : si elle n'existe pas localement, elle est ajoutée. Si elle existe, la version dont `updated_at` est la plus récente remplace l'autre, ligne entière.
4. Une ligne marquée supprimée suit la même règle et supprime donc la ligne sur l'autre appareil.
5. Les fichiers (images, photos, PDF) absents localement sont copiés. Les fichiers déjà présents ne sont pas remplacés.
6. Un résumé s'affiche à la fin : nombre de fiches ajoutées, modifiées, supprimées.

Un mode « Remplacer toute la collection » existe aussi, avec confirmation, pour repartir d'une archive sans fusion.

Limite connue : si le même exemplaire est modifié sur les deux appareils entre deux échanges, seule la modification la plus récente est gardée. La règle fonctionne si les horloges des deux appareils sont à l'heure.

## Compilation en ligne

Les deux versions sont compilées par GitHub Actions, sans PC Windows ni Android Studio en local. Le code est dans un dépôt GitHub, et chaque version publiée produit un .zip pour Windows et un .apk pour Android, téléchargeables depuis la page Releases du dépôt.

| Job | Machine | Commande | Résultat |
| --- | --- | --- | --- |
| Windows | windows-latest | flutter build windows --release | Installateur .exe (Inno Setup, sans droits d'administrateur) et dossier Release compressé en .zip portable, avec les bibliothèques Visual C++ |
| Android | ubuntu-latest | flutter build apk --release | .apk signé |
| Tests | ubuntu-latest | flutter test | Bloque la publication en cas d'échec |

- Déclenchement : à chaque envoi sur `main`, compilation complète (fichiers dans l'onglet Actions). À chaque tag `v*` (v1.0.0, v1.1.0...) ou lancement manuel avec une version, publication dans la page Releases.
- Signature Android : une clé créée une fois, stockée dans les secrets du dépôt. Il faut toujours la même clé, sinon Android refuse d'installer une mise à jour par-dessus la version précédente. Une copie de la clé est à garder hors de GitHub.
- Coût : gratuit et sans limite sur un dépôt public. Sur un dépôt privé, le compte gratuit dispose d'un quota mensuel, et une minute sur Windows en consomme deux ([documentation GitHub](https://docs.github.com/en/billing/managing-billing-for-github-actions/about-billing-for-github-actions)). Le quota suffit pour plusieurs dizaines de compilations par mois.
- Claude Code peut développer sur n'importe quelle machine, y compris dans le cloud : il lance les tests en local et laisse GitHub produire les exécutables.

Installation : sur Windows, lancer l'installateur (ou décompresser le .zip portable et lancer briquotheque.exe). Sur Android, ouvrir le .apk et autoriser l'installation depuis cette source.

## Ordre de développement

Le développement se fait en six lots. Chaque lot se termine par une version installée et testée sur le PC et le téléphone avant de passer au suivant.

1. Fondations : projet Flutter, dépôt GitHub, compilation automatique, base de données avec le schéma complet et ses tests. Fin du lot : une application vide s'installe sur les deux appareils.
2. Saisie manuelle : liste, fiche set, fiche exemplaire, photos, pièces jointes, marques. Fin du lot : on peut saisir toute sa collection à la main.
3. Catalogue Rebrickable : mise à jour du catalogue, recherche, ajout automatique avec image. Fin du lot : un set s'ajoute en tapant son numéro.
4. Export et import : archive, fusion, sauvegardes avant import. Fin du lot : une modification faite sur le téléphone apparaît sur le PC après échange, et inversement.
5. Inventaire : téléchargement de la liste des pièces, saisie des pièces manquantes, export Wanted List BrickLink.
6. Compléments : scan du code-barres, compteurs et statistiques, export de la collection en CSV.

## Points tranchés

- [x] Origine : c'est bien la provenance (achat neuf, achat d'occasion, cadeau, autre).
- [x] Éléments supplémentaires : texte libre.
- [x] Dépôt GitHub : public (flchaux/lego-catalog), compilations gratuites et illimitées.
- [x] Nom de l'application : Briquothèque. Le nom technique du paquet reste collection_briques (identifiant Android fr.chaux.collection_briques, à ne plus modifier).
- [x] Code-barres : codes mémorisés, puis Brickset si une clé est saisie, sinon saisie unique du numéro (voir « Catalogue Rebrickable »).
- [x] Bibliothèques ajoutées avec accord : image_picker, image, sqlite3 version 3 (à la place de sqlite3_flutter_libs).
- [x] Signature Android : clé générée pour l'utilisateur, à ranger dans les quatre secrets du dépôt.
