---
name: qa-infra
description: >-
  Verify the project's build infrastructure — TeX toolchain, required packages,
  Hebrew fonts, repo structure, and the compile recipe. Ensures the document
  builds reproducibly from a clean checkout. Fix config/scripts, never the PDF.
---

# Skill: qa-infra (Level-1 family / project health)

## What it checks
- **Toolchain:** `lualatex` is on `PATH` (`/Library/TeX/texbin`), and required
  packages exist: `polyglossia`/`babel`, `tcolorbox`, `pdfcol`, `luabidi`,
  `tikz`, `listings`, `titlesec`. Missing → `tlmgr install <pkg>`.
- **Fonts:** Hebrew fonts (`Noto Serif Hebrew`, `Noto Sans Hebrew`) are
  installed and visible to `luaotfload`.
- **Structure:** `src/hebrew-academic.cls`, `src/main.tex`,
  `src/chapters/*.tex`, `src/figures/*.pdf`, `tools/*.py` all present.
- **Recipe:** the documented build (`lualatex` ×2) reproduces the PDF from a
  clean tree; figures regenerate via `tools/make_figures.py`.

## How to fix (reproducible)
1. Install any missing package/font; regenerate figures.
2. Use the canonical build (see `build.sh` / README) so anyone reproduces the
   same `dist/handbook.pdf`. **Never hand-edit the PDF.**

## Verify
A clean `git clone` + `bash build.sh` produces the full 30+ page PDF with no
blocking issues from `qa-typeset`.
