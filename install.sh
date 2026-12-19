#!/usr/bin/env bash
# IR-MB // NETWORK HUB
# KDE Plasma 6 Widget Installer
# https://github.com/Irmb7108/IR-MB-Network-Hub

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

ID="org.irmb.networkhub"
PACKAGE="$ROOT/package"

DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
TARGET="$DATA_HOME/plasma/plasmoids/$ID"

RED='\033[1;31m'
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

echo -e "${CYAN}"

cat <<'EOF'
    ██╗██████╗       ███╗   ███╗██████╗
    ██║██╔══██╗      ████╗ ████║██╔══██╗
    ██║██████╔╝█████╗██╔████╔██║██████╔╝
    ██║██╔══██╗╚════╝██║╚██╔╝██║██╔══██╗
    ██║██║  ██║      ██║ ╚═╝ ██║██████╔╝
    ╚═╝╚═╝  ╚═╝      ╚═╝     ╚═╝╚═════╝

          N E T W O R K   H U B
          R E D   P R O T O C O L
EOF

echo -e "${RESET}"

if ((EUID == 0)); then
    echo -e "${RED}Do not run this installer as root.${RESET}"
    exit 1
fi

echo -e "${CYAN}Checking dependencies...${RESET}"

for cmd in kpackagetool6 timeout; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo -e "${RED}Missing dependency: $cmd${RESET}"
        exit 1
    fi

    echo -e "${GREEN}  ✔ $cmd${RESET}"
done

for executable in /usr/bin/curl /usr/bin/python; do
    if [[ ! -x "$executable" ]]; then
        echo -e "${RED}Missing executable: $executable${RESET}"
        exit 1
    fi

    echo -e "${GREEN}  ✔ $executable${RESET}"
done

FILES=(
    metadata.json
    contents/config/main.xml
    contents/images/network-globe.svg
    contents/images/network-hub.svg
    contents/ui/main.qml
    contents/ui/NetworkEngine.qml
    contents/ui/HubButton.qml
)

for file in "${FILES[@]}"; do
    if [[ ! -f "$PACKAGE/$file" || -L "$PACKAGE/$file" ]]; then
        echo -e "${RED}Missing or invalid file: $file${RESET}"
        exit 1
    fi
done

STAGE="$(mktemp -d)"
trap 'rm -rf -- "$STAGE"' EXIT

for file in "${FILES[@]}"; do
    mkdir -p "$STAGE/$(dirname "$file")"
    cp -- "$PACKAGE/$file" "$STAGE/$file"
done

/usr/bin/python - "$STAGE/metadata.json" "$ID" <<'PY'
import json
import sys

from pathlib import Path

metadata = json.loads(
    Path(sys.argv[1]).read_text(encoding="utf-8")
)

if metadata["KPlugin"]["Id"] != sys.argv[2]:
    raise SystemExit("Unexpected widget identifier.")
PY

echo
echo -e "${CYAN}Widget dependencies:${RESET}"
echo "  KDE Plasma 6"
echo "  Plasma5Support executable data engine"
echo "  Qt 6 / QtQuick"
echo

echo -e "${YELLOW}Privacy information:${RESET}"
echo "Online requests are disabled by default."
echo "Enabling online mode contacts ipwho.is."
echo "Privacy Mode controls displayed information."
echo

if [[ -L "$TARGET" ]]; then
    echo -e "${RED}Unexpected installation symlink.${RESET}"
    exit 1
fi

if [[ -d "$TARGET" ]]; then
    echo -e "${YELLOW}Existing installation detected.${RESET}"

    read -rp "Upgrade Network Hub? [y/N]: " answer

    if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi

    BACKUP_ROOT="${XDG_STATE_HOME:-$HOME/.local/state}/irmb-networkhub/backups"

    mkdir -p "$BACKUP_ROOT"

    BACKUP="$(mktemp -d "$BACKUP_ROOT/backup-XXXXXXXX")"

    cp -a -- "$TARGET" "$BACKUP/"

    echo -e "${GREEN}Backup: $BACKUP${RESET}"

    kpackagetool6 \
        --type Plasma/Applet \
        --upgrade "$STAGE"
else
    kpackagetool6 \
        --type Plasma/Applet \
        --install "$STAGE"
fi

echo
echo -e "${GREEN}✔ Network Hub installed successfully.${RESET}"
echo
echo "Right-click your panel and select Add Widgets."
echo "Search for: IR-MB Network Hub"
echo
echo "If necessary, log out and back in to refresh Plasma."
echo
echo -e "${CYAN}Hello, friend.${RESET}"
