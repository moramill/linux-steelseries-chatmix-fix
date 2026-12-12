#!/usr/bin/env bash
set -euo pipefail

# --- Configuration ---
HOST="raw.githubusercontent.com"
REPO_USER="moramill"
REPO_NAME="linux-steelseries-chatmix-fix"
BRANCH="refs/heads/main"
BASE_URL="https://${HOST}/${REPO_USER}/${REPO_NAME}/${BRANCH}"
# ---------------------

if ! command -v wireplumber &> /dev/null; then
    echo "Error: WirePlumber is not installed on this system."
    exit 1
fi

WP_VERSION=$(wireplumber --version | grep -oE 'libwireplumber [0-9]+\.[0-9]+' | head -n 1 | awk '{print $2}')

if [[ -z "$WP_VERSION" ]]; then
    echo "Error: Could not determine WirePlumber version."
    exit 1
fi

if [[ "$WP_VERSION" == "0.4" ]]; then
    echo "Detected WirePlumber $WP_VERSION (legacy Lua format)..."
    TARGET_DIR="$HOME/.config/wireplumber/main.lua.d"
    FILE="50-arctis.lua"
else
    echo "Detected WirePlumber $WP_VERSION (modern SPA-JSON format)..."
    TARGET_DIR="$HOME/.config/wireplumber/wireplumber.conf.d"
    FILE="50-arctis.conf"
fi

mkdir -p "$TARGET_DIR"

if curl -fsSL "${BASE_URL}/${FILE}" -o "${TARGET_DIR}/${FILE}"; then
    echo "Installed ${FILE} to ${TARGET_DIR}"
else
    echo "Error: Failed to download ${FILE} from ${BASE_URL}/${FILE}"
    exit 1
fi

echo "Restarting WirePlumber..."
systemctl --user restart wireplumber

echo "Done! Your SteelSeries Game and Chat channels will now stay active."
