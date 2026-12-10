#!/usr/bin/env bash
# Build every deck under decks/ into <outdir>/slides/<slug>/ for publishing.
#
#   ./scripts/build-all.sh <outdir>     (e.g. ../public after `hugo`)
#
# Speaker notes are ALWAYS stripped (--without-notes); check-notes.sh verifies it.
# Per-deck SPA rewrites are merged into <outdir>/_redirects, because Cloudflare
# Pages only reads _redirects at the site root.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
outdir="${1:?usage: build-all.sh <outdir>}"
mkdir -p "$outdir"
outdir="$(cd "$outdir" && pwd)"
jobs="${JOBS:-4}"

build_one() {
  local root="$1" outdir="$2" slug="$3"
  local dest="$outdir/slides/$slug"
  "$root/scripts/render-pages.sh" "$slug"
  if ! (cd "$root" && pnpm exec slidev build "decks/$slug/slides.md" \
    --without-notes --base "/slides/$slug/" --out "$dest") >"$root/.build-$slug.log" 2>&1; then
    cat "$root/.build-$slug.log" >&2
    echo "FAILED: $slug" >&2
    return 1
  fi
  rm -f "$root/.build-$slug.log"
  echo "built $slug"
}
export -f build_one

# A deck is a directory with slides.md; directories starting with "_" are templates.
find "$root/decks" -mindepth 2 -maxdepth 2 -name slides.md ! -path '*/decks/_*' |
  xargs -n1 dirname | xargs -n1 basename | sort |
  xargs -P "$jobs" -I{} bash -c 'build_one "$@"' _ "$root" "$outdir" {}

# SPA rewrites, one per deck, appended to the site-wide _redirects.
# Slidev's own per-deck _redirects targets .../index.html, which Pages answers
# with a 308 to the directory, so the rewrite never applies. Target the
# directory instead and drop Slidev's file.
# Pages applies _redirects before static assets, so a splat (/*) would also
# rewrite pages/*.jpg and assets/*.js to HTML. :page matches one path segment
# only (/slides/<slug>/12, /overview), leaving nested assets untouched.
for dir in "$outdir"/slides/*/; do
  slug="$(basename "$dir")"
  rm -f "$dir/_redirects"
  printf '/slides/%s/:page /slides/%s/ 200\n' "$slug" "$slug" >>"$outdir/_redirects"
done
