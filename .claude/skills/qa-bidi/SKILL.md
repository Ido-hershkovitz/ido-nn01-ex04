---
name: qa-bidi
description: >-
  Detect and fix bidirectional (Hebrew RTL / English LTR) rendering problems in
  the LaTeX sources — reversed English runs, Hebrew glyphs landing in a Latin
  font, mis-ordered mixed runs. Fix the source/CLS, never the PDF.
---

# Skill: qa-bidi (Level-2 detector/fixer)

## What it checks
- English words rendered right-to-left (reversed) inside Hebrew text — a sign
  the BiDi engine is off. The class fixes this with `babel` + `bidi=basic`
  (LuaTeX's Unicode BiDi), NOT polyglossia.
- Hebrew characters typeset in a Latin font (log: `Missing character ... in font
  "Latin Modern..."`). Usually Hebrew text accidentally inside `\en{...}` /
  `\mixedcell{...}` / an `english` environment, or bold Hebrew with no Hebrew
  bold face.
- Mixed runs (e.g. `Gmail → Calendar`) whose word order flips — wrap the whole
  run in one `\en{...}`.

## How to fix (reproducible)
1. Locate the offending source span (grep the chapter `.tex`).
2. Wrap inline English in `\en{...}`; ensure Hebrew is NOT inside `\en`/english.
3. For bold-Hebrew gaps, ensure the Hebrew font has a bold (the CLS uses
   `AutoFakeBold` and a dedicated `\hebtitlefont` for box titles).
4. Re-run `lualatex` (twice) and re-check. **Never edit the .pdf.**

## Verify
`python tools/check_log.py src/main.log` → "missing characters" should be 0 for
body text (any residual are cosmetic PDF-bookmark strings, documented as
non-blocking).
