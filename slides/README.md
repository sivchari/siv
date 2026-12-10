# slides

Slidev decks published at `https://sivchari.dev/slides/<slug>/<page>`.

```sh
pnpm -C slides install
```

## Present a talk (speaker notes stay local)

```sh
slides/scripts/dev.sh <slug>
```

- Projector: `http://localhost:3030/`
- Laptop: `http://localhost:3030/presenter/` (notes, next slide, timer; page turns stay in sync)

Speaker notes are the `<!-- -->` block at the end of each slide. The published
build always uses `slidev build --without-notes`, and CI runs
`scripts/check-notes.sh` to fail the deploy if any note text reaches `public/`.
The public site has no presenter view.

## Add a deck

- New talk: copy `decks/_template/` to `decks/<slug>/` and write Markdown.
- Existing PDF: `slides/scripts/import-pdf.sh <slug> <pdf> "<title>"`. The PDF is
  kept as `source.pdf`; pages are rendered to images at build time
  (`scripts/render-pages.sh`, needs `pdftoppm` from poppler).

Then add `{{< slides "<slug>" >}}` to `content/{ja,en}/talks/index.md`.

## Build locally

```sh
hugo --gc --minify
slides/scripts/build-all.sh public
slides/scripts/check-notes.sh public
```
