#!/usr/bin/env bash
#
# Render the built /resume/ page to a PDF with headless Chrome.
#
# Usage: scripts/build-resume-pdf.sh [SITE_DIR] [BASE_PATH]
#   SITE_DIR   Jekyll output directory (default: _site)
#   BASE_PATH  Site baseurl, e.g. "" or "/blog" (default: "")
#
# Run after `bundle exec jekyll build`. Writes SITE_DIR/assets/files/resume.pdf,
# which the "Download PDF" button on the resume page links to.

set -euo pipefail

SITE_DIR="${1:-_site}"
BASE_PATH="${2:-}"
OUTPUT="${SITE_DIR}/assets/files/resume.pdf"
PORT="${RESUME_PDF_PORT:-4567}"

if [[ ! -f "${SITE_DIR}/resume/index.html" ]]; then
  echo "error: ${SITE_DIR}/resume/index.html not found; run 'bundle exec jekyll build' first" >&2
  exit 1
fi

find_chrome() {
  local candidates=(
    "${CHROME_BIN:-}"
    google-chrome
    google-chrome-stable
    chromium
    chromium-browser
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    "/Applications/Chromium.app/Contents/MacOS/Chromium"
  )
  local c
  for c in "${candidates[@]}"; do
    [[ -z "$c" ]] && continue
    if command -v "$c" >/dev/null 2>&1 || [[ -x "$c" ]]; then
      echo "$c"
      return 0
    fi
  done
  return 1
}

CHROME="$(find_chrome)" || {
  echo "error: Chrome/Chromium not found; set CHROME_BIN" >&2
  exit 1
}

# The site uses root-relative URLs, so serve it over HTTP rather than file://.
# Mirror the baseurl so asset paths resolve.
SERVE_ROOT="$(mktemp -d)"
cleanup() {
  if [[ -n "${SERVER_PID:-}" ]]; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
  rm -rf "$SERVE_ROOT"
}
trap cleanup EXIT
mkdir -p "${SERVE_ROOT}${BASE_PATH}"
cp -R "${SITE_DIR}/." "${SERVE_ROOT}${BASE_PATH}/"

python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$SERVE_ROOT" >/dev/null 2>&1 &
SERVER_PID=$!

URL="http://127.0.0.1:${PORT}${BASE_PATH}/resume/"
for _ in $(seq 1 30); do
  curl -sf -o /dev/null "$URL" && break
  sleep 0.5
done
curl -sf -o /dev/null "$URL" || { echo "error: local server did not start" >&2; exit 1; }

mkdir -p "$(dirname "$OUTPUT")"
"$CHROME" \
  --headless=new \
  --disable-gpu \
  --no-sandbox \
  --no-pdf-header-footer \
  --run-all-compositor-stages-before-draw \
  --virtual-time-budget=10000 \
  --print-to-pdf="$OUTPUT" \
  "$URL" 2>/dev/null

if [[ ! -s "$OUTPUT" ]]; then
  echo "error: PDF was not generated" >&2
  exit 1
fi

echo "Generated ${OUTPUT} ($(wc -c <"$OUTPUT" | tr -d ' ') bytes)"
