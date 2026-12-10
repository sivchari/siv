#!/usr/bin/env bash
# Present a deck locally with speaker notes.
#
#   ./scripts/dev.sh <slug>
#
# Projector:  http://localhost:3030/
# Your laptop: http://localhost:3030/presenter/  (notes, next slide, timer)
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
slug="${1:?usage: dev.sh <slug>}"
"$root/scripts/render-pages.sh" "$slug"
cd "$root"
exec pnpm exec slidev "decks/$slug/slides.md" --port "${PORT:-3030}"
