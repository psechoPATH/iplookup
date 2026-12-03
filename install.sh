#!/usr/bin/env bash
# iplookup — One-line installer
set -e

INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="iplookup"
REPO="https://raw.githubusercontent.com/psechoPATH/iplookup/main/iplookup"

echo "[*] Installing iplookup..."
curl -fsSL "$REPO" -o "/tmp/$SCRIPT_NAME"
sudo mv "/tmp/$SCRIPT_NAME" "$INSTALL_DIR/$SCRIPT_NAME"
sudo chmod +x "$INSTALL_DIR/$SCRIPT_NAME"
echo "[✓] iplookup installed! Run: iplookup --help"
