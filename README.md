# kdp-latex-starter

A free, minimal LaTeX starter for Amazon KDP paperback interiors:
correct trim size, gutter margins that satisfy KDP's page-count rules,
chapter openings on right-hand pages, running heads, scene breaks, and
front/back matter scaffolding. No exotic packages — `geometry`,
`microtype`, `titlesec`, `fancyhdr`, `setspace`, `hyperref` — so it
compiles on any standard TeX installation (TeX Live, MacTeX, MiKTeX,
or Overleaf).

## Quick start

```sh
pdflatex main.tex   # run twice so contents/page numbers settle
# or
latexmk -pdf main.tex
```

Then upload `main.pdf` to KDP as your interior manuscript. Edit the
title/author macros at the top of `main.tex`, replace the sample
chapters in `chapters/`, and add one `\input{...}` line per chapter.

## Trim sizes

KDP offers many trim sizes; the ones indie authors actually use:

| Trim (in) | Typical use |
|---|---|
| 5 × 8 | Mass-market feel, short novels |
| 5.25 × 8 | Literary fiction |
| 5.5 × 8.5 | General fiction, memoir |
| **6 × 9** | **The default for most indie paperbacks (this starter)** |
| 7 × 10 | Workbooks, illustrated nonfiction |
| 8.5 × 11 | Manuals, large-print, activity books |

To change trim, edit `paperwidth`/`paperheight` in the `geometry`
options in `main.tex`. For a no-bleed interior, KDP requires the PDF
page size to match the trim size exactly — which is what this starter
produces.

## Margins and the gutter

The inside (gutter) margin is where KDP rejects manuscripts. The
minimum grows with page count, because a thicker book swallows more
of the page into the binding:

| Page count | Minimum inside (gutter) margin |
|---|---|
| 24–150 | 0.375 in |
| 151–300 | 0.500 in |
| 301–500 | 0.625 in |
| 501–700 | 0.750 in |
| 701–828 | 0.875 in |

Outside, top, and bottom minimums are 0.25 in for a no-bleed interior.
This starter sets `inner=0.75in`, which satisfies KDP up to 700 pages
and reads comfortably; for a short book you may reduce it toward the
minimum to widen the text block, but check your **final** page count
first — adding chapters after setting margins is how manuscripts get
rejected. Always confirm current requirements in KDP's own help pages
before uploading; Amazon updates them occasionally.

## Bleed

Bleed matters only if images or backgrounds run to the page edge. A
text-only novel interior should be **no-bleed**: page size equals trim
size, nothing touches the edge. If you do need full-bleed pages, KDP
wants the page enlarged by 0.125 in on the outer edge and 0.25 in in
height (0.125 in top and bottom) — e.g. a 6 × 9 trim becomes a
6.125 × 9.25 in PDF — with live content kept at least 0.25 in from
the trim edge. This starter is configured for no-bleed; adjust
`geometry` if your book genuinely needs bleed, and set the same bleed
option in the KDP upload form.

## Typesetting guidance baked into the starter

- **Chapters open on right-hand pages** (`openright`), the trade
  convention. Switch to `openany` to save a few pages on a short book.
- **First paragraph after a heading is not indented**; the rest are,
  with no blank lines between paragraphs.
- **Scene breaks are ornaments** (`\scenebreak`), not blank lines —
  blank lines disappear at page boundaries.
- **Widow/orphan penalties** are set high so a lone line of a
  paragraph is not stranded at the top or bottom of a page.
- **Line spacing 1.15** and 11 pt type at 6 × 9 sits in the range
  trade paperbacks use. If your book runs long, 10.5–11 pt with
  slightly tighter leading reduces page count (and print cost) without
  looking cramped.
- **Running heads** show author/title and page number on facing
  pages; chapter openings carry a centered footer number instead.
- **Order a physical proof.** Check the gutter with the book open
  flat-ish in your hands, not just in the KDP previewer. Text that
  curves into the binding on paper is the most common first-book
  defect, and it is invisible on screen.

## When a starter like this is not enough

This template is deliberately plain: one chapter style, one body font
(Computer Modern — consider swapping in a book face such as EB
Garamond, Crimson, or Libertinus via `fontspec` under XeLaTeX/LuaLaTeX
if the default look is not for you), no drop caps, no ornamental
dividers beyond the scene-break asterisks. That is fine for many
books, and it is free.

If you would rather not hand-tune LaTeX at all — matching the interior
design of traditionally published books in your genre, with designed
chapter headings, title pages, and front matter already composed —
commercial template packs exist for exactly that. One example is
[BookTemplatesPro](https://www.booktemplatespro.com/), which sells
ready-made book templates for KDP authors. Whether that is worth money
to you depends on how much you enjoy typesetting; plenty of authors
ship excellent books from a plain starter like this one.

## Disclosure

This repository was published as a paid placement for BookTemplatesPro
via promotedby.ai. The starter itself is free, works as described, and
contains no affiliate links; the mention above is the placement, and
it is labelled as one so you can weigh it accordingly.

## License

MIT — use it for commercial books, modify it, redistribute it.
Attribution appreciated, not required.
