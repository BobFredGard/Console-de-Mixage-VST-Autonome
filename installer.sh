#!/bin/bash
# Console de Mixage : installe (ou met à jour) la dernière version publiée sur GitHub
# (application dans /Applications, plugins VST3 et AU dans /Library/Audio/Plug-Ins). Dans le Terminal :
#   curl -fsSL https://raw.githubusercontent.com/BobFredGard/Console-de-Mixage-VST-Autonome/main/installer.sh | bash
# Le paquet téléchargé par curl n'est pas mis en quarantaine : pas de blocage Gatekeeper malgré l'absence de certificat Apple.
set -e
DEPOT="BobFredGard/Console-de-Mixage-VST-Autonome"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
V=$(curl -fsSL "https://api.github.com/repos/$DEPOT/releases/latest" 2>/dev/null | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -1)
echo "Téléchargement de la Console de Mixage $V depuis GitHub…"
curl -fL --progress-bar -o "$T/cdm.pkg" "https://github.com/$DEPOT/releases/latest/download/Console-de-Mixage-mac.pkg"
echo "Installation (mot de passe de session demandé)…"
sudo installer -pkg "$T/cdm.pkg" -target / </dev/tty
echo
echo "Console de Mixage $V installée : /Applications/Console de Mixage.app, plugins VST3 et AU."
echo "Relancer le logiciel de musique pour qu'il voie les plugins."
