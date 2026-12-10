# Console de Mixage

Console de mixage logicielle inspirée de la console numérique WING : 40 canaux, 8 aux, bus, matrices, DCA, effets (réverbes, délais, modulations, égaliseurs, compresseurs, combinés), en application autonome et en plugin VST3 (et AU sur Mac).

Ce dépôt ne contient que l'application, prête à installer.

![La console en vue 3D](images/console-3d.jpg)

![Accueil : la chaîne du canal sélectionné et les tranches](images/accueil.jpg)

| Mixview : tous les canaux d'un coup d'œil | Routage : entrées, sources et sorties |
|---|---|
| ![Mixview](images/mixview.jpg) | ![Routage](images/routage.jpg) |

## Téléchargement

| Système | Fichier |
|---|---|
| Windows 10 / 11 (64 bits) | [Console-de-Mixage-Windows.zip](Console-de-Mixage-Windows.zip) |
| macOS 11 ou plus récent (Apple Silicon et Intel) | [Console-de-Mixage-mac.dmg](Console-de-Mixage-mac.dmg) |

## Installation

### Windows
1. Décompresser le zip.
2. Double-cliquer sur « Installer Console de Mixage.bat » et accepter la demande d'administrateur.
3. L'application est sur le Bureau et dans le Menu Démarrer ; le plugin VST3 est dans `C:\Program Files\Common Files\VST3`.

### macOS
1. Ouvrir l'image disque.
2. Le logiciel n'est pas signé par un certificat Apple : ouvrir le Terminal, taper `bash ` (avec une espace), glisser « Installer.command » dans la fenêtre, puis Entrée.
3. L'application va dans /Applications, le VST3 et l'AU dans ~/Library/Audio/Plug-Ins. Le fichier LISEZMOI de l'image disque donne le détail.

Au premier lancement, accepter l'accès au micro (ce sont les entrées de l'interface audio), puis choisir l'interface audio dans Options > réglages audio.

## Faces des effets

Si le logiciel WING-Edit est sur l'ordinateur, la console affiche les faces des effets avec ses images, lues sur place au lancement : aucune image n'est fournie avec la Console de Mixage. Sans WING-Edit, la console affiche ses propres faces redessinées.

WING-Edit est cherché dans cet ordre :
1. dans le dossier de la Console de Mixage : sous Windows, poser `WING-Edit.exe` dans `C:\Program Files\Console de Mixage` (l'application et le plugin VST3 l'y trouvent) ; sur Mac, poser `WING-Edit.app` à côté de `Console de Mixage.app` ;
2. là où l'installeur de WING-Edit le met (Program Files, /Applications) ;
3. sous Windows, sur le Bureau, dans Téléchargements ou dans Documents.

## Mentions

WING et WING-Edit sont des marques de Music Tribe (Behringer). Ce projet est indépendant : il n'est ni affilié à Music Tribe, ni approuvé par elle.
