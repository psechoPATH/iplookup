#!/usr/bin/env bash
# ============================================================
#  iplookup — Installer
#  https://github.com/psechoPATH/iplookup
# ============================================================

set -e

REPO="https://raw.githubusercontent.com/psechoPATH/iplookup/main"
INSTALL_DIR="/usr/local/bin"
NAME="iplookup"

echo ""
echo "  🌍 iplookup v2.0.0 — Installer"
echo "  ─────────────────────────────────"

# Check curl
command -v curl &>/dev/null || { echo "[ERROR] curl required: sudo apt install curl"; exit 1; }

# Verify integrity
echo "  [*] Downloading..."
curl -fsSL "${REPO}/${NAME}" -o "/tmp/${NAME}"
curl -fsSL "${REPO}/${NAME}.sha256" -o "/tmp/${NAME}.sha256"

echo "  [*] Verifying integrity..."
cd /tmp
if sha256sum -c "${NAME}.sha256" --status 2>/dev/null; then
  echo "  [✓] Integrity check passed"
else
  echo "  [✗] Integrity check FAILED — aborting!"
  rm -f "/tmp/${NAME}" "/tmp/${NAME}.sha256"
  exit 1
fi

# Install
echo "  [*] Installing to ${INSTALL_DIR}/${NAME}..."
sudo mv "/tmp/${NAME}" "${INSTALL_DIR}/${NAME}"
sudo chmod +x "${INSTALL_DIR}/${NAME}"
rm -f "/tmp/${NAME}.sha256"

echo "  [✓] iplookup installed successfully!"
echo ""
echo "  Next step — configure your API keys:"
echo "  $ iplookup --setup"
echo ""
echo "  Then try:"
echo "  $ iplookup --full 8.8.8.8"
echo ""
