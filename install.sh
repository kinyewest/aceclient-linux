#!/usr/bin/env bash
set -euo pipefail

REPO="kinyewest/aceclient-linux"
TAG="rv1"
BASE="https://github.com/${REPO}/releases/download/${TAG}"

echo "==> Installing Ace Client (${TAG}) for Linux..."

if command -v pacman >/dev/null 2>&1; then
  echo "==> Detected Arch Linux / Omarchy (pacman)"
  TMP_PKG="/tmp/Ace-Client-${TAG}-x86_64.pkg.tar.zst"
  curl -fL "${BASE}/Ace-Client-${TAG}-x86_64.pkg.tar.zst" -o "${TMP_PKG}"
  sudo pacman -U --noconfirm "${TMP_PKG}"
  rm -f "${TMP_PKG}"
  echo ""
  echo "Done! Launch Ace Client from your app menu or run: ace-client"
  exit 0
fi

if command -v apt-get >/dev/null 2>&1; then
  echo "==> Detected Debian / Ubuntu (apt)"
  TMP_DEB="/tmp/Ace-Client-${TAG}-Linux.deb"
  curl -fL "${BASE}/Ace-Client-${TAG}-Linux.deb" -o "${TMP_DEB}"
  sudo apt-get update
  sudo apt-get install -y "${TMP_DEB}"
  rm -f "${TMP_DEB}"
  echo ""
  echo "Done! Launch Ace Client from your app menu or run: ace-launcher"
  exit 0
fi

echo "==> Installing portable AppImage to ~/.local/bin/ace-client"
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"
APP="$HOME/.local/bin/Ace-Client-${TAG}-Linux.AppImage"
curl -fL "${BASE}/Ace-Client-${TAG}-Linux.AppImage" -o "${APP}"
chmod +x "${APP}"
cat > "$HOME/.local/bin/ace-client" << 'EOF'
#!/usr/bin/env bash
export WEBKIT_DISABLE_DMABUF_RENDERER=1
export APPIMAGE_EXTRACT_AND_RUN=1
exec "$HOME/.local/bin/Ace-Client-rv1-Linux.AppImage" "$@"
EOF
chmod +x "$HOME/.local/bin/ace-client"
echo ""
echo "Done! Run: ~/.local/bin/ace-client"
