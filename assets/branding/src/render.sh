#!/usr/bin/env bash
# Exporte l'identité visuelle VHP en PNG/PDF avec Chrome headless.
# Usage (Git Bash, depuis la racine du dépôt) : bash assets/branding/src/render.sh
set -euo pipefail

CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
SRC="$(cd "$(dirname "$0")" && pwd -W 2>/dev/null || pwd)"
OUT="$SRC/.."
TMP="$SRC/_tmp"
mkdir -p "$TMP"

shot() { # html largeur hauteur échelle sortie
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --no-first-run \
    --virtual-time-budget=10000 --window-size="$2,$3" --force-device-scale-factor="$4" \
    --screenshot="$5" "file:///$1" 2>/dev/null
}

# Logo : on enveloppe le SVG dans une page HTML pour charger les polices Google.
{
  echo '<!DOCTYPE html><html><head><meta charset="utf-8">'
  echo '<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@700&family=JetBrains+Mono:wght@500&display=block" rel="stylesheet">'
  echo '<style>html,body{margin:0;background:transparent}svg{display:block}</style></head><body>'
  cat "$SRC/logo.svg"
  echo '</body></html>'
} > "$TMP/logo.html"

shot "$TMP/logo.html"     1024 1024 1 "$OUT/logo.png"
shot "$SRC/banner.html"   1920  640 1 "$OUT/banner.png"
shot "$SRC/poster.html"   1123 1587 3 "$OUT/poster-a3.png"

"$CHROME" --headless=new --disable-gpu --no-first-run --virtual-time-budget=10000 \
  --no-pdf-header-footer --print-to-pdf="$OUT/poster-a3.pdf" "file:///$SRC/poster.html" 2>/dev/null

rm -rf "$TMP"
echo "OK : logo.png, banner.png, poster-a3.png, poster-a3.pdf"
