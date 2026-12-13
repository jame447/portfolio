#!/usr/bin/env bash
# Render the portfolio to a print-ready A4 PDF using headless Chrome/Edge.
#   ./make-pdf.sh                                  # local index.html -> portfolio.pdf
#   ./make-pdf.sh https://jame447.github.io/portfolio/ out.pdf
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SITE_URI="${SITE_URI:-https://jame447.github.io/portfolio}"
SRC="${1:-$ROOT/index.html}"
OUT="${2:-$ROOT/portfolio.pdf}"

BROWSER=""
for c in \
  "/c/Program Files/Google/Chrome/Application/chrome.exe" \
  "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe" \
  "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" \
  "/c/Program Files/Microsoft/Edge/Application/msedge.exe" \
  "$(command -v google-chrome || true)" \
  "$(command -v chromium || true)"; do
  [ -n "$c" ] && [ -x "$c" ] && BROWSER="$c" && break
done
[ -n "$BROWSER" ] || { echo "No Chrome/Edge found" >&2; exit 1; }

if [ "${SRC#http}" = "$SRC" ]; then
  # Local build: asset hrefs live in data.js as page-relative paths, so a plain
  # file:// render bakes unusable file:// links into the PDF. Point the page at
  # the deployed origin via <base> and pin CSS/JS to the local copies.
  M="$(cygpath -m "$(cd "$(dirname "$SRC")" && pwd)")"
  BUILD_TMP="$(mktemp -d)"
  trap 'rm -rf "$BUILD_TMP"' EXIT
  sed -e "s|<head>|<head><base href=\"$SITE_URI/\">|" \
      -e "s|href=\"styles.css\"|href=\"file:///$M/styles.css\"|" \
      -e "s|src=\"data.js\"|src=\"file:///$M/data.js\"|" \
      -e "s|src=\"app.js\"|src=\"file:///$M/app.js\"|" \
      "$SRC" > "$BUILD_TMP/index.html"
  SRC="file:///$(cygpath -m "$BUILD_TMP")/index.html"
fi

OUT="$(cygpath -m "$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")")"

# @page in styles.css supplies A4 + margins; no header/footer chrome.
"$BROWSER" --headless=new --disable-gpu --no-pdf-header-footer \
  --virtual-time-budget=8000 \
  --print-to-pdf="$OUT" "$SRC" 2>/dev/null

echo "wrote $OUT"
