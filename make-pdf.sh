#!/usr/bin/env bash
# Render the portfolio to a print-ready A4 PDF using headless Chrome/Edge.
#   ./make-pdf.sh                                  # local index.html -> portfolio.pdf
#   ./make-pdf.sh https://jame447.github.io/portfolio/ out.pdf
set -euo pipefail

SRC="${1:-file://$(cygpath -m "$(pwd)")/index.html}"
OUT="${2:-portfolio.pdf}"
OUT="$(cygpath -m "$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")")"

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

# @page in styles.css supplies A4 + margins; no header/footer chrome.
"$BROWSER" --headless=new --disable-gpu --no-pdf-header-footer \
  --virtual-time-budget=8000 \
  --print-to-pdf="$OUT" "$SRC" 2>/dev/null

echo "wrote $OUT"
