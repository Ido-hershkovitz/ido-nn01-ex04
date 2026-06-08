---
name: qa-typeset
description: >-
  Parse the LuaLaTeX log and triage typesetting warnings — overfull/underfull
  boxes, missing characters, undefined references, rerun requests. Separates
  blocking issues from cosmetic ones. Fix the source/CLS, never the PDF.
---

# Skill: qa-typeset (Level-2 detector/fixer)

## What it does
Runs `python tools/check_log.py src/main.log` and classifies every warning:

| Class | Blocking? | Typical fix |
| --- | --- | --- |
| `! ...` LaTeX error | YES | fix the source span the error points to |
| Undefined `\ref`/citation | YES | add the missing `\label` / bib entry, rerun |
| "needs rerun" | YES (process) | run `lualatex` again to settle TOC/refs |
| Overfull `\hbox` (large) | maybe | rephrase line, adjust column/figure width |
| Overfull `\hbox` (< ~6pt) | cosmetic | acceptable; note it |
| Missing character (PDF bookmark) | cosmetic | hyperref outline strings for Hebrew titles; does NOT affect the rendered page |

## Policy
- **Blocking** issues must be driven to zero before submission.
- **Cosmetic** warnings are reported honestly (e.g. in the README) but do not
  block — chasing a sub-point overfull box can harm readability more than it
  helps. This is a deliberate QA decision, not an oversight.

## Reproducible loop
1. `lualatex main.tex` (twice) → 2. `python tools/check_log.py src/main.log`
→ 3. fix the **source/CLS** for any blocking item → 4. repeat. Never edit the PDF.
