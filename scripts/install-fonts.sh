#!/usr/bin/env bash
set -euo pipefail

# Install MesloLGS Nerd Font locally (Linux/macOS)
# Note: VS Code in browser uses your local machine fonts.

TMP="$(mktemp -d)"
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

URL_BASE="https://github.com/ryanoasis/nerd-fonts/releases/latest/download"
FONTS=(
  "MesloLGSNerdFont-Regular.ttf"
  "MesloLGSNerdFont-Bold.ttf"
  "MesloLGSNerdFont-Italic.ttf"
  "MesloLGSNerdFont-BoldItalic.ttf"
)

if [[ "$OSTYPE" == "darwin"* ]]; then
  FONT_DIR="$HOME/Library/Fonts"
else
  FONT_DIR="$HOME/.local/share/fonts"
  mkdir -p "$FONT_DIR"
fi

echo "Installing MesloLGS Nerd Font → $FONT_DIR"
for f in "${FONTS[@]}"; do
  curl -fsSL -o "$TMP/$f" "$URL_BASE/$f"
  cp "$TMP/$f" "$FONT_DIR/"
done

if [[ "$OSTYPE" != "darwin"* ]]; then
  fc-cache -fv || true
fi

echo "Done. Set VS Code terminal font to 'MesloLGS NF'."
