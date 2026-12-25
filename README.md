# Console de Mixage et Séquenceur 48 Pistes

La WONG, console de mixage logicielle : 40 canaux, 8 aux, bus, matrices, DCA, effets (réverbes, délais, modulations, égaliseurs, compresseurs, combinés), en application autonome et en plugin VST3 (et AU sur Mac).

Ce dépôt ne contient que l'application, prête à installer.

![La WONG en 3D](images/wong-3d.jpg)

![Accueil : la chaîne du canal sélectionné, son égaliseur avec le spectre en temps réel, et les tranches](images/accueil.jpg)

| Mixview : tous les canaux d'un coup d'œil, avec la vraie courbe de chaque EQ | Les faders en pleine page |
|---|---|
| ![Mixview](images/mixview.jpg) | ![Faders en pleine page](images/faders.jpg) |

## Mixer depuis une tablette

Le bouton **TABLETTE** de l'application donne une adresse à ouvrir dans le navigateur d'une tablette du même Wi-Fi. L'écran **ESSENTIEL** s'y ouvre directement sur le mixage, couché ou debout : on glisse le doigt sur une colonne pour régler son niveau, plusieurs à la fois si on veut. Il s'ouvre aussi sur l'ordinateur, par le bouton ESSENTIEL.

| Mixage | Voie |
|---|---|
| ![Écran ESSENTIEL : mixage](images/essentiel-mixage.jpg) | ![Écran ESSENTIEL : une voie](images/essentiel-voie.jpg) |

## Égaliseurs

Un clic change le modèle d'égaliseur d'une voie : WONG EQ, SOUL Analogue, EVEN 88, EVEN 84, FORTISSIMO 110, PULSAR, MACH EQ4. La petite courbe de chaque voie montre la réponse réelle du modèle chargé, et des barres sous la courbe montrent en temps réel le contenu de la voie, après son égaliseur.

## Effets dans les inserts

La page **INSERT** d'une voie montre l'effet et ses réglages : on le règle, on change son type, on le dose ou on le retire sans passer par la page des effets. Si l'insert est vide, on choisit un type et WONG prend lui-même un emplacement FX libre. C'est pareil sur l'écran de la WONG 3D, dans la console à plat et dans ESSENTIEL.

## Comparer avec et sans traitements

Le bouton **BYPASS** coupe d'un coup tous les gates, égaliseurs, compresseurs, effets et plugins de toutes les voies, puis les remet, sans changer aucun réglage. Les filtres d'entrée, faders et panoramiques restent actifs. L'export audio garde toujours les effets.

## Le rack Mes Amps

Huit effets de studio en plus, à choisir sur **toutes les voies** (canaux, aux, bus, mains et matrices) comme les autres modèles : cinq en dynamique (compresseur de bus, vari-mu, optique, FET, limiteur de crête) et trois en égaliseur (passif à lampes, console, six bandes avec coupures jusqu'à 48 dB par octave).

**Ces huit effets n'existent que dans l'application : ils ne peuvent pas être exportés vers une vraie console WING.** C'est écrit sur chaque face et dans les listes. Dans une scène écrite pour la console, l'emplacement garde l'effet de la scène de base, arrêté, et le rapport le signale.

![Les huit effets du rack Mes Amps](images/rack-mes-amps.jpg)

## La WONG en 3D

Quand CONFIG définit la console complète (40 canaux, 8 aux, 16 bus, 4 mains, 8 matrices), le bouton **WONG 3D** ouvre la console entière en 3D : faders, touches de couches, vumètres et écran tactile actifs, où tout ce que l'appli sait faire se règle au doigt ou à la molette. Glisser fait tourner la console autour du point sous la souris ; un double clic zoome sur la zone visée (quatre faders, afficheurs, section), un second revient.

| De dessus | De côté |
|---|---|
| ![La WONG en 3D, de dessus](images/wong-3d-dessus.jpg) | ![La WONG en 3D, de côté](images/wong-3d-cote.jpg) |

Le bouton **FINITION**, en haut de la vue 3D, passe de la console grise à la console noire :

![La WONG en 3D, finition noire](images/wong-3d-noire.jpg)

![Les tranches : noms, couleurs et dessins des voies, vumètres, couches de faders](images/wong-3d-tranches.jpg)

| Écran : HOME | Écran : EQ, avec le spectre de la voie |
|---|---|
| ![Page HOME](images/ecran-home.jpg) | ![Page EQ](images/ecran-eq.jpg) |

| Écran : METERS | Écran : GATE |
|---|---|
| ![Page METERS](images/ecran-meters.jpg) | ![Page GATE](images/ecran-gate.jpg) |

| Écran : ICON/COLOR (couleur et dessin de la voie, 7 familles d'icônes) | Écran : MAIN, outil stéréo |
|---|---|
| ![Page ICON/COLOR](images/ecran-icon-color.jpg) | ![Outil stéréo](images/ecran-stereo.jpg) |

## Séquenceur

![Séquenceur : tempo, clic, grille, réglages de la région choisie](images/sequenceur.jpg)

Une piste par canal et par aux : enregistrement, import WAV, FLAC, MP3 et OGG, automation, repères, boucle et punch. La seconde ligne règle le **tempo** et la mesure, le **clic** (niveau et sortie audio au choix, jamais enregistré), la **grille** à la noire, à la croche ou à la double croche, et l'**aimant** qui y accroche les régions, leurs bords, la boucle et la tête de lecture (Cmd ou Ctrl en glissant : sans aimant).

La troisième ligne règle les régions choisies : gain, muet, **fondus** (ou en tirant leurs coins hauts), **fondu enchaîné**, choix entre les **prises** superposées, copier, coller, dupliquer. Maj + clic en choisit plusieurs, Maj + glisser les entoure. Tout s'annule et se rétablit (Cmd+Z, Ctrl+Z sous Windows).

**Couper, raccourcir, étirer** : S coupe à la tête de lecture, tirer un bord raccourcit ou rallonge, et **Alt + tirer un bord** (ou bouton ÉTIRER) étire le même son, plus lent ou plus rapide, de ×0,25 à ×4 ; les régions choisies ensemble suivent. HAUTEUR allumé, la note reste la même et les attaques restent nettes ; éteint, elle suit la vitesse, comme une bande. Les fichiers ne sont jamais modifiés.

Le tempo se tape avec TAP, ou suit celui du logiciel hôte dans le plugin ; les **délais** des effets peuvent s'y caler (page EFFETS, liste Tempo). Un **décompte** d'une ou deux mesures peut précéder l'enregistrement. **EXPORTER** écrit le mixage en WAV 16, 24 ou 32 bits, avec les effets et l'automation, et au choix un fichier par piste et par bus.

## Écran ou faders en pleine page

En vue 2D, trois boutons en haut à droite montrent l'écran seul (séquenceur ou toute autre page), l'écran et les faders, ou les faders seuls.

## Sessions

LIBRARY > SESSIONS enregistre toute la console (réglages, routage, effets, plugins) et la séquence dans un dossier, à rouvrir plus tard. Dans l'application, Cmd+S (Ctrl+S sous Windows) enregistre la session en cours.

## Scènes de la vraie console

LIBRARY > **IMPORTER UNE SCÈNE WONG** lit un fichier `.snap` de la console ou de WING-Edit et en fait une scène de l'application. **ÉCRIRE POUR LA WONG** fait l'inverse : la console telle qu'elle est, dans une copie d'une vraie scène, où seuls les réglages différents changent. Rien n'est envoyé à la console : le fichier se charge par WING-Edit ou par clé USB.

## Installation

L'installation télécharge toujours la dernière version publiée sur GitHub ; pour mettre à jour, il suffit de la refaire.

### Windows 10 / 11 (64 bits)
- Télécharger et lancer **[Installer-Console-de-Mixage.exe](https://github.com/BobFredGard/Console-de-Mixage-VST-Autonome/releases/latest/download/Installer-Console-de-Mixage.exe)**, puis accepter la demande d'administrateur.
  Le logiciel n'a pas de certificat de signature : si Windows affiche « Windows a protégé votre ordinateur », cliquer sur « Informations complémentaires » puis « Exécuter quand même ».
- Ou, dans PowerShell :
  ```
  irm https://raw.githubusercontent.com/BobFredGard/Console-de-Mixage-VST-Autonome/main/installer.ps1 | iex
  ```

L'application est sur le Bureau et dans le Menu Démarrer ; le plugin VST3 est dans `C:\Program Files\Common Files\VST3`. Désinstallation : Paramètres > Applications > Console de Mixage.

### macOS 11 ou plus récent (Apple Silicon et Intel)
- Dans le Terminal (le mot de passe de session est demandé) :
  ```
  curl -fsSL https://raw.githubusercontent.com/BobFredGard/Console-de-Mixage-VST-Autonome/main/installer.sh | bash
  ```
- Ou télécharger **[Console-de-Mixage-mac.pkg](https://github.com/BobFredGard/Console-de-Mixage-VST-Autonome/releases/latest/download/Console-de-Mixage-mac.pkg)** et l'ouvrir. Le paquet n'est pas signé par un certificat Apple : au premier essai, macOS le refuse ; aller dans Réglages Système > Confidentialité et sécurité, cliquer sur « Ouvrir quand même », puis relancer le paquet.

L'application va dans /Applications, les plugins VST3 et AU dans /Library/Audio/Plug-Ins (pour tous les utilisateurs).

### Sans connexion
Les paquets complets restent disponibles : [Console-de-Mixage-Windows.zip](https://github.com/BobFredGard/Console-de-Mixage-VST-Autonome/releases/latest/download/Console-de-Mixage-Windows.zip) (décompresser, puis lancer « Installer Console de Mixage.bat ») et [Console-de-Mixage-mac.dmg](https://github.com/BobFredGard/Console-de-Mixage-VST-Autonome/releases/latest/download/Console-de-Mixage-mac.dmg) (voir le LISEZMOI de l'image disque).

Au premier lancement, accepter l'accès au micro (ce sont les entrées de l'interface audio), puis choisir l'interface audio dans Options > réglages audio.

## Faces des effets

Si le logiciel WING-Edit est sur l'ordinateur, la console affiche les faces des effets avec ses images, lues sur place au lancement : aucune image n'est fournie avec la Console de Mixage. Sans WING-Edit, la console affiche ses propres faces redessinées.

WING-Edit est cherché dans cet ordre :
1. dans le dossier de la Console de Mixage : sous Windows, poser `WING-Edit.exe` dans `C:\Program Files\Console de Mixage` (l'application et le plugin VST3 l'y trouvent) ; sur Mac, poser `WING-Edit.app` à côté de `Console de Mixage.app` ;
2. là où l'installeur de WING-Edit le met (Program Files, /Applications) ;
3. sous Windows, sur le Bureau, dans Téléchargements ou dans Documents.

## Mentions

WING et WING-Edit sont des marques de Music Tribe (Behringer). Ce projet est indépendant : il n'est ni affilié à Music Tribe, ni approuvé par elle.
