# arXiv Technical Report

A simple two-column technical-report / conference-paper layout, using the
bundled `simpleConference.sty` (based on the classic `latex8.sty`).

- **Engine:** pdflatex
- **Style:** `simpleConference.sty` — bundled in this download (not a CTAN
  package; distributed from its own GitHub repo, so there is no TeX Live
  copy to fall back to)
- **Licence:** MIT, (c) 2017 Ruoho Ruotsi — verified in the repo's own
  `LICENSE` file.

Not the same template as the already-catalogued "arxiv-style" (a
single-column NeurIPS-derived preprint look) — this one is a distinct
two-column layout aimed at technical reports and conference papers.

## Notes

- This is a `\usepackage`, not a document class: it restyles the plain
  `article` class rather than replacing it.
- Two-column output only becomes visually obvious once a section has
  enough text to wrap — a very short starter can look accidentally
  single-column while it is not; this starter's body text is long enough
  to show the real column layout.
- The upstream sample hardcoded the original author's personal email —
  replaced with a placeholder here.
- The upstream sample also included a raster `\includegraphics{figure.pdf}`
  demo, which is **not** part of this starter (no external asset
  dependency).
- Bibliography uses classic `bibtex` with the standard `abbrv` style — the
  `.sty`'s own comment recommends a `simpleConference.bst` that does not
  actually exist in the upstream repo (confirmed absent); `abbrv` is what
  upstream's own sample document uses, and what this starter follows.
