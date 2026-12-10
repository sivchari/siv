#!/usr/bin/env bash
# Import a PDF deck (e.g. downloaded from SpeakerDeck) as an image-based Slidev deck.
#
#   ./scripts/import-pdf.sh <slug> <pdf> <title>
#
# Copies the PDF to decks/<slug>/source.pdf and writes decks/<slug>/slides.md
# with one image slide per page. Speaker notes can be added afterwards inside
# the <!-- --> block of each slide; they are never published (see build-all.sh).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
slug="${1:?usage: import-pdf.sh <slug> <pdf> <title>}"
pdf="${2:?usage: import-pdf.sh <slug> <pdf> <title>}"
title="${3:?usage: import-pdf.sh <slug> <pdf> <title>}"
deck="$root/decks/$slug"

if [[ -e "$deck/slides.md" ]]; then
  echo "decks/$slug/slides.md already exists" >&2
  exit 1
fi

mkdir -p "$deck"
cp "$pdf" "$deck/source.pdf"

info="$(pdfinfo "$deck/source.pdf")"
pages="$(awk '/^Pages:/{print $2}' <<<"$info")"
# "Page size:      960 x 540 pts" -> aspect ratio "960/540"
aspect="$(awk '/^Page size:/{printf "%s/%s", $3, $5}' <<<"$info")"
# pdftoppm zero-pads page numbers to the width of the last page number.
width="${#pages}"

# Escape double quotes for the YAML string.
yaml_title="${title//\"/\\\"}"

{
  for ((i = 1; i <= pages; i++)); do
    # Absolute path: Slidev prefixes it with --base at build time.
    img="$(printf "/pages/p-%0${width}d.jpg" "$i")"
    echo "---"
    if ((i == 1)); then
      echo "title: \"$yaml_title\""
      echo "presenter: dev"
      echo "download: false"
      echo "info: false"
      echo "aspectRatio: $aspect"
      echo "transition: none"
    fi
    echo "layout: image"
    echo "image: $img"
    echo "backgroundSize: contain"
    echo "---"
    echo
    echo "<!--"
    echo "-->"
    echo
  done
} >"$deck/slides.md"

echo "imported $slug ($pages pages, aspect $aspect)"
