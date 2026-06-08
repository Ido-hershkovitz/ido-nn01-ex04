---
name: qa-table
description: >-
  Detect and fix table problems in the LaTeX sources — misplaced \noalign from
  \rowcolor, broken header rows, column overflow, RTL/LTR cell alignment. Fix
  the source/CLS, never the PDF.
---

# Skill: qa-table (Level-2 detector/fixer)

## What it checks
- `Misplaced \noalign` — caused by `\rowcolor` (via `\fancyhdrow`) appearing
  anywhere except the very start of a row. The header pattern must be
  `\fancyhdrow \hc{...} & \hc{...} \\` with `\fancyhdrow` exactly once.
- English/LTR content in a cell not wrapped in `\mixedcell{...}` (mis-aligned).
- Columns wider than the text block → Overfull `\hbox`. Fix by tuning the
  `p{width}` column specs or shortening cell text.
- Header text invisible (Hebrew bold dropped) — the class sets `\hc` to white
  (no bold) to stay glyph-safe.

## How to fix (reproducible)
1. Open the chapter `.tex`; correct the row/column markup per the patterns above.
2. Keep tables to 2–3 columns; sum of `p{}` widths ≤ ~12cm.
3. Re-run `lualatex` and re-check. **Never edit the .pdf.**

## Verify
No `Misplaced \noalign`; table headers visible; relevant Overfull warnings gone.
