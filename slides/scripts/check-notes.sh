#!/usr/bin/env bash
# Fail if any speaker note text from decks/*/slides.md appears in the built output.
#
#   ./scripts/check-notes.sh <outdir>
#
# Notes are rendered from Markdown, so each note line is split on Markdown/HTML
# punctuation and every fragment of 8+ characters is searched literally.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
outdir="${1:?usage: check-notes.sh <outdir>}"
leaked=0

for md in "$root"/decks/*/slides.md; do
  slug="$(basename "$(dirname "$md")")"
  [[ "$slug" == _* ]] && continue
  built="$outdir/slides/$slug"
  if [[ ! -d "$built" ]]; then
    echo "missing build output for $slug: $built" >&2
    leaked=1
    continue
  fi

  # Collect text inside <!-- ... --> blocks (Slidev treats them as notes).
  while IFS= read -r fragment; do
    if grep -rqF -- "$fragment" "$built"; then
      echo "LEAK in $slug: $fragment" >&2
      leaked=1
    fi
  done < <(
    awk '/<!--/{inside=1} inside{print} /-->/{inside=0}' "$md" |
      sed -e 's/<!--//g' -e 's/-->//g' |
      tr '*_`#<>[]()|' '\n' |
      sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' |
      awk 'length($0) >= 8' | sort -u
  )
done

if ((leaked)); then
  echo "speaker notes leaked into the published build" >&2
  exit 1
fi
echo "no speaker notes in published build"
