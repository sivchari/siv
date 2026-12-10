#!/usr/bin/env bash
# Render decks/<slug>/source.pdf into decks/<slug>/public/pages/p-NN.jpg.
# Decks without source.pdf (written in Markdown) are skipped.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
slug="${1:?usage: render-pages.sh <slug>}"
deck="$root/decks/$slug"
pdf="$deck/source.pdf"

[[ -f "$pdf" ]] || exit 0

out="$deck/public/pages"
rm -rf "$out"
mkdir -p "$out"
pdftoppm -jpeg -jpegopt quality=85 -scale-to-x 1920 -scale-to-y -1 "$pdf" "$out/p"
