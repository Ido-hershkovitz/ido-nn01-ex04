---
name: qa-img
description: >-
  Detect and fix figure/image problems in the LaTeX sources — missing graphics
  files, oversized images, missing captions/labels, float placement. Fix the
  source (or regenerate the figure), never the PDF.
---

# Skill: qa-img (Level-2 detector/fixer)

## What it checks
- `File 'figures/x.pdf' not found` — the figure was not generated. Run
  `python tools/make_figures.py` to (re)create the vector PDFs.
- Images wider than the text block (Overfull `\hbox`) — clamp with
  `\includegraphics[width=0.9\textwidth]{...}`.
- Figures without `\caption{...}` (Hebrew) and `\label{fig:...}`, or referenced
  with `\ref` but never labelled.
- Bad float placement pushing figures far from their text — use `[h]`/`[ht]` and
  `\clearpage` where needed.

## How to fix (reproducible)
1. Regenerate figures from `tools/make_figures.py` (figures are produced as
   vector PDF for crisp output; labels in English, captions in Hebrew via LaTeX).
2. Set a `width` relative to `\textwidth`; add caption + label.
3. Re-run `lualatex`. **Never edit the .pdf.**

## Verify
All `\includegraphics` resolve; no figure-related Overfull; every figure has a
caption and label.
