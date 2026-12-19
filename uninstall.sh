#!/usr/bin/env bash
# IR-MB // NETWORK HUB
# KDE Plasma 6 Widget Uninstaller

set -euo pipefail

ID="org.irmb.networkhub"

if ((EUID == 0)); then
    echo "Do not run this script as root."
    exit 1
fi

if ! command -v kpackagetool6 >/dev/null 2>&1; then
    echo "kpackagetool6 is required."
    exit 1
fi

echo
echo "IR-MB // NETWORK HUB"
echo "Widget Uninstaller"
echo
echo "Remove the widget from your panel before uninstalling."
echo

read -rp "Remove IR-MB Network Hub? [y/N]: " answer

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Uninstallation cancelled."
    exit 0
fi

kpackagetool6 \
    --type Plasma/Applet \
    --remove "$ID"

echo
echo "✔ IR-MB Network Hub removed."
echo "Your system network configuration was not modified."
echo
echo "Hello, friend."
