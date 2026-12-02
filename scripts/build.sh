#!/usr/bin/env bash
# Wraps index.html in a full HTML document for hosting (claude.ai adds this wrapper itself).
set -euo pipefail
out="${1:-_site}"
mkdir -p "$out"
# A version stamp the app compares against version.txt to notice a newer deploy.
VERSION="$(git rev-parse --short HEAD 2>/dev/null || echo dev)-$(date -u +%Y%m%d%H%M%S)"
printf '%s' "$VERSION" > "$out/version.txt"
{
  printf '%s\n' '<!doctype html>' '<html lang="en"><head>' \
    '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">' \
    '<meta name="theme-color" content="#0b0705">' \
    '<meta name="apple-mobile-web-app-capable" content="yes">' \
    '<meta name="mobile-web-app-capable" content="yes">' \
    '<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">' \
    '<meta name="apple-mobile-web-app-title" content="LifeHax">' \
    '<link rel="manifest" href="manifest.webmanifest">' \
    '<link rel="icon" type="image/png" sizes="192x192" href="assets/icon-192.png">' \
    '<link rel="apple-touch-icon" href="assets/apple-touch-icon.png">' \
    "<meta name=\"lifehax-version\" content=\"$VERSION\">" \
    '<style>:root{padding-top:env(safe-area-inset-top,0px)}</style>' \
    '</head><body>'
  cat index.html
  printf '%s\n' '</body></html>'
} > "$out/index.html"
cp firebase-config.js manifest.webmanifest "$out/"
mkdir -p "$out/assets" && cp assets/* "$out/assets/"
# The training guide, wrapped the same way, served at guide.html
sed -n '1,/<body>/p' "$out/index.html" > "$out/guide.html"
cat training-guide.html >> "$out/guide.html"
printf '%s\n' '</body></html>' >> "$out/guide.html"
echo "Built $out/index.html"
