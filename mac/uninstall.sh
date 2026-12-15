#!/bin/bash
LABEL="com.presentation.holo"
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null
rm -f "$HOME/Library/LaunchAgents/$LABEL.plist"
rm -rf "$HOME/Library/Application Support/PresentationHolo"
echo "Serveur et fichiers supprimés (Plash / WebViewScreenSaver : brew uninstall --cask plash webviewscreensaver)."
