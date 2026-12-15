#!/bin/bash
# Installation macOS : serveur local en arrière-plan + fond d'écran animé (Plash) + économiseur d'écran (WebViewScreenSaver)
set -euo pipefail

PORT=8765
LABEL="com.presentation.holo"
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/Library/Application Support/PresentationHolo"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
URL="http://localhost:$PORT/?mode=fond"

echo "→ Copie de la présentation dans $DEST"
mkdir -p "$DEST"
rsync -a --delete --exclude .git --exclude mac "$SRC/" "$DEST/"

echo "→ Serveur local (démarre à la connexion, relancé s'il plante)"
mkdir -p "$HOME/Library/LaunchAgents"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key><array>
    <string>/usr/bin/python3</string><string>-m</string><string>http.server</string>
    <string>$PORT</string><string>--bind</string><string>127.0.0.1</string>
  </array>
  <key>WorkingDirectory</key><string>$DEST</string>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardErrorPath</key><string>/tmp/$LABEL.log</string>
</dict></plist>
PL
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"
sleep 1
curl -fsS -o /dev/null "http://localhost:$PORT/" && echo "   serveur OK sur $URL"

echo "→ Synchronisation horaire des chiffres HubSpot (git pull + copie)"
SYNC_LABEL="com.presentation.holo.sync"
SYNC_PLIST="$HOME/Library/LaunchAgents/$SYNC_LABEL.plist"
cat > "$SYNC_PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>$SYNC_LABEL</string>
  <key>ProgramArguments</key><array>
    <string>/bin/bash</string><string>-c</string>
    <string>cd "$SRC" &amp;&amp; /usr/bin/git pull --ff-only -q &amp;&amp; /usr/bin/rsync -a --delete --exclude .git --exclude mac "$SRC/" "$DEST/"</string>
  </array>
  <key>StartInterval</key><integer>3600</integer>
  <key>RunAtLoad</key><true/>
  <key>StandardErrorPath</key><string>/tmp/$SYNC_LABEL.log</string>
</dict></plist>
PL
launchctl bootout "gui/$(id -u)/$SYNC_LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$SYNC_PLIST"

if ! command -v brew >/dev/null; then
  echo "✗ Homebrew absent. Installe-le (https://brew.sh) puis relance ce script,"
  echo "  ou installe Plash et WebViewScreenSaver à la main."
  exit 1
fi

echo "→ Installation de Plash (fond d'écran) et WebViewScreenSaver (économiseur)"
brew install --cask plash webviewscreensaver

echo "→ Ajout du fond d'écran dans Plash"
open -a Plash
sleep 2
open "plash:add?url=$(python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1],safe=''))" "$URL")&title=Presentation" || true

printf '%s' "$URL" | pbcopy
cat <<MSG

✓ Terminé. L'URL est dans ton presse-papiers :
  $URL

Reste à faire (une fois) :
  1. Fond d'écran : si Plash n'a pas ajouté le site seul, icône Plash (barre de menus)
     → Add Website… → coller l'URL. Coche « Launch at login » dans ses réglages.
  2. Économiseur : Réglages Système → Fond d'écran → Économiseur d'écran →
     WebViewScreenSaver → Options → coller l'URL.
MSG
