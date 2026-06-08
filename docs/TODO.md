# TODO — Task checklist

Status for assignment **ex04**, group **ido-nn01**.

## Toolchain
- [x] Install BasicTeX (LuaLaTeX) + `tlmgr` packages (tcolorbox, titlesec, pdfcol, luabidi).
- [x] Install Noto Serif/Sans Hebrew fonts.
- [x] Confirm `lualatex` compiles a minimal Hebrew document.

## Custom class
- [x] `src/hebrew-academic.cls` — base, geometry, packages.
- [x] BiDi via babel `bidi=basic` (after polyglossia reversed English).
- [x] Fonts: Hebrew (Noto) + English (Latin Modern); Hebrew bold via AutoFakeBold.
- [x] Macros `\en`/`\he`/`\mixedcell`/`\fancyhdrow`/`\hc`; `english` env.
- [x] Boxes: notebox / warningbox / keybox; code: pythonbox; tables; IEEE bib.
- [x] hyperref unicode bookmarks + `\pdfstringdefDisableCommands`.

## Content (≥ 30 pages, Hebrew–English)
- [x] Validate foundation with 2 chapters before scaling.
- [x] 12 chapters (intro, vectors, RAG, prompts, skills, API/MCP, security, orchestration, 2 projects, LaTeX-meta, summary).
- [x] Appendix: architecture diagrams + bilingual glossary.
- [x] 4 figures via `tools/make_figures.py` (broken-telephone, U-shape, anatomy, hierarchy).
- [x] IEEE bibliography.
- [x] Reached 31 pages.

## QA tooling (the "level up")
- [x] Skills: qa-bidi, qa-table, qa-code, qa-img, qa-typeset, qa-infra.
- [x] `qa-super` orchestrator agent.
- [x] `tools/check_log.py` (blocking vs cosmetic triage).
- [x] `build.sh` reproducible build.
- [x] Clean QA verdict: 0 errors, 0 undefined refs (5 ≤6pt overfull + bookmark warnings are cosmetic).

## Docs & submission
- [x] `docs/PRD.md`, `docs/PLAN.md`, `docs/TODO.md`.
- [x] Root `README.md` report.
- [ ] Commit; create public repo `Ido-hershkovitz/ido-nn01-ex04`; push.
- [ ] Fill Word template → `ido-nn01-ex04.pdf` (solo; self-score 90).
- [ ] Submit GitHub link + PDF in Moodle.

## Possible extensions (not required)
- [ ] Drive the overfull boxes to literally zero (rephrasing).
- [ ] Add `\texorpdfstring` to every title for fully warning-free bookmarks.
- [ ] longtable for a multi-page glossary.
