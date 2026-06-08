# PLAN — Implementation plan

> How the PRD becomes the repository. Group **ido-nn01**, exercise **ex04**.

## 1. Architecture
```
  tools/make_figures.py ──> src/figures/*.pdf   (matplotlib vector figures)
                                  |
  src/chapters/*.tex  ─┐         |
  src/main.tex  ───────┼─────────┴──> lualatex ×2 ──> dist/ai-agents-handbook.pdf
  src/hebrew-academic.cls (custom class: BiDi, boxes, tables, bib)
                                  |
                       tools/check_log.py  (qa-typeset triage)
                                  |
        .claude/agents/qa-super  ──dispatch──>  .claude/skills/qa-*  (fix at source)
```

## 2. The custom class — `hebrew-academic.cls`
- Base `report`; `geometry` A4 margins.
- **BiDi:** `babel` with `bidi=basic` (LuaTeX's Unicode BiDi) — chosen over
  polyglossia, which reversed embedded English runs. `\babelprovide` Hebrew
  (main) + English; `\babelfont` maps Hebrew→Noto Serif/Sans Hebrew,
  English→Latin Modern. `AutoFakeBold` + a `\hebtitlefont` give Hebrew bold.
- **Macros:** `\en{}` (LTR), `\he{}`, `\mixedcell{}`, `\fancyhdrow`/`\hc{}` for
  coloured table headers, an `english` environment.
- **Environments:** `notebox` / `warningbox` / `keybox` (tcolorbox, breakable),
  `pythonbox` (`\lstnewenvironment`, verbatim, LTR).
- **Bibliography:** `ieeebib` (numeric IEEE style, no external tool).
- **hyperref:** unicode bookmarks; `\pdfstringdefDisableCommands` makes custom
  macros transparent in bookmark strings.

## 3. Toolchain decisions
- **BasicTeX** (not full MacTeX) + targeted `tlmgr install`: `tcolorbox`,
  `titlesec`, `pdfcol`, `luabidi` (and deps). Documented for reproducibility.
- **Fonts:** Noto Serif/Sans Hebrew via Homebrew casks (Latin via Latin Modern,
  bundled with TeX).
- **Figures:** matplotlib → vector PDF (English labels; Hebrew captions live in
  LaTeX). Compiler: `lualatex` run twice (TOC + refs).

## 4. Content plan (12 chapters + appendix)
1 intro · 2 vectors/tokens/embeddings · 3 RAG & context window · 4 prompt
engineering · 5 Skills · 6 API/MCP · 7 security/OAuth · 8 orchestration ·
9 project: broken telephone · 10 project: inbox scheduler · 11 LaTeX/CLS/QA
(meta) · 12 summary · Appendix (architecture diagrams + glossary) · IEEE refs.

## 5. QA model (Lecture 07 §§10–12)
- **L0** `qa-super` orchestrator → **L1/L2** skills `qa-bidi`, `qa-table`,
  `qa-code`, `qa-img`, `qa-typeset`, `qa-infra`.
- **Reproducibility rule:** fixes go to source/CLS/skill, then recompile —
  never the PDF. `tools/check_log.py` separates blocking vs cosmetic warnings.

## 6. Build order (executed)
1. Class skeleton → validate with 2 chapters (cover, BiDi, boxes, table, code,
   figure, bibliography) before scaling. *(Caught & fixed: polyglossia reversed
   English → switched to babel `bidi=basic`; `\noalign` from double `\rowcolor`;
   non-verbatim code box; Hebrew-mono error; bold-Hebrew fallback.)*
2. Generate figures (matplotlib).
3. Write remaining 10 chapters (parallel authoring under a strict CLS style
   guide) + appendix.
4. QA skills + `qa-super` + `check_log.py`; `build.sh`.
5. Compile to a clean 31-page PDF; triage log.
6. Docs (PRD/PLAN/TODO/README); publish public repo; Moodle PDF.

## 7. Risks & mitigations
| Risk | Mitigation |
| --- | --- |
| Hebrew BiDi reversal in LuaLaTeX | babel `bidi=basic` (validated visually). |
| Missing TeX packages on a fresh machine | documented `tlmgr` set + `qa-infra`. |
| Bold Hebrew dropping to a Latin font | `AutoFakeBold` + `\hebtitlefont`; `\hc` white (no bold). |
| Cosmetic bookmark warnings | reported as non-blocking; do not affect the page. |
| Reproducibility drift | single `build.sh`; figures regenerated each build. |
