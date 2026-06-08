---
name: qa-code
description: >-
  Detect and fix code-listing problems in the LaTeX sources — underscores read
  as math, non-verbatim code boxes, \par inside lstnewenvironment, monospace
  font errors in RTL. Fix the source/CLS, never the PDF.
---

# Skill: qa-code (Level-2 detector/fixer)

## What it checks
- `Missing $ inserted` on code containing `_` — the code box is not truly
  verbatim. The class defines `pythonbox` via `\lstnewenvironment` (real
  verbatim) so `_`, `{`, `&` are literal.
- `Paragraph ended before \lstnewenvironment@ was complete` — a `\par` (blank
  line) inside the environment's begin/end code; keep that code `\par`-free.
- `polyglossia/babel ... monospace font ... does not contain Hebrew` — `\ttfamily`
  invoked in Hebrew mode; the class defines `\hebrewfonttt` and sets the box
  caption via `\en{...}` (LTR) to avoid it.
- Code block rendered RTL — code must read left-to-right (the lexer keeps it LTR).

## How to fix (reproducible)
1. Wrap code in `\begin{pythonbox}[Caption]...\end{pythonbox}` (never raw text).
2. Keep ASCII code; no `\par` in the environment definition.
3. Re-run `lualatex`. **Never edit the .pdf.**

## Verify
No `Missing $` / monospace errors; code reads LTR with line numbers.
