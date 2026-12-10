# Läsypohja

Replaces the old `booklet` package, which no longer works with current LaTeX
kernels (TeX Live 2025+). The build is now split into two steps that run
automatically in a single compile.

## Files

| File | Role |
|------|------|
| `booklet.tex` | **Main document.** Imposes the half-pages into print-ready sheets and draws the cover. |
| `pages.tex` | The content: program, songs, table of contents. Has no document class line, so it cannot be compiled on its own. |
| `latexmkrc` | Build recipe: typesets `pages.tex` into `main.pdf`, then compiles `booklet.tex`. |
| `ohjelma.tex` | Program page, included by `pages.tex`. |
| `lasy_kansi.pdf` | Cover, drawn over the whole of sheet 1 by `booklet.tex`. |

## How it works

1. **Compile** `booklet.tex` (keep it as the project's main document).
2. `latexmkrc` first runs `pdflatex` twice on `pages.tex` (via a generated
   document class line, output named `main.pdf`). Each page of `main.pdf` is
   half a sheet: 138.43 × 391.57 mm. Page 1 is an empty placeholder for the cover.
3. `booklet.tex` then reads `main.pdf` and places two pages per sheet
   (276.86 × 391.57 mm) in booklet order:
   `[N,1] [2,N-1] [N-2,3] [N-3,4] ...`
   Blank pages are added so the page count becomes a multiple of 4.
4. The cover is overlaid on sheet 1 only.

Result: `booklet.pdf`, the print-ready sheets.

## Editing

- **Content:** edit `pages.tex` (and `ohjelma.tex`). Page 1 must stay the empty placeholder.
- **Page geometry:** the `geometry` options in `pages.tex`. Sheet size is in `booklet.tex`.
- **Cover position:** `\coverx` and `\covery` in `booklet.tex` (positive = right / up).
- **Cover file or typeset PDF name:** `\cover` and `\songs` in `booklet.tex`.

## Notes

- Errors in your songs appear in the log as errors from the inner `pages.tex` run.
- Overleaf treats any file containing the document class command as a compilable document. That is why only `booklet.tex` contains it, and why `latexmkrc` builds the string in two pieces. Do not add one to `pages.tex` or `latexmkrc`.
- To see the single half-pages instead of the sheets, compile `pages.tex` with a document class line added temporarily, or open `main.pdf` from a local build.
- Local build: `latexmk -r latexmkrc -pdf booklet.tex`
