# PRD — AI-Agents Handbook via LuaLaTeX + Custom CLS

> Product Requirements Document for assignment **ex04**, group **ido-nn01**,
> course *Advanced AI Systems* (Bar-Ilan, Dr. Yoram Segal). Derived from the
> Lecture 07 summary (*Generating PDFs with LaTeX & Skill Architecture*, §14)
> and the course's standard rules.

## 1. Goal
Produce a professional, multi-chapter **PDF document** in **LuaLaTeX** driven by
a **custom `.cls`**, and the surrounding agentic tooling (a custom document
class + QA skills + an orchestrator) that builds it **reproducibly**.

## 2. Hard requirements (Lecture 07 §14)
| # | Requirement | Status |
| --- | --- | --- |
| R-1 | Length ≥ 50 pages (English) **or** ≥ 30 pages (Hebrew–English mixed) | ✅ 31 pages, Hebrew–English |
| R-2 | Content: images, graphs, summaries, texts | ✅ 4 figures + tables + prose |
| R-3 | Structure: chapters, table of contents, IEEE bibliography | ✅ 12 chapters + appendix + TOC + IEEE refs |
| R-4 | Technology: LaTeX with **LuaLaTeX** + a **custom CLS** | ✅ `hebrew-academic.cls`, LuaLaTeX |
| R-5 | Deliver source `.tex`, the `.cls`, and the final `.pdf` | ✅ `src/`, `dist/ai-agents-handbook.pdf` |

## 3. "Level up" requirements (Lecture 07 §§10–12, for the bonus)
- **Custom CLS** that separates behaviour from content (R-4) — done.
- **QA Skills** (`qa-bidi`, `qa-table`, `qa-code`, `qa-img`, `qa-typeset`,
  `qa-infra`) — automated detection/fixing of LaTeX problem classes.
- **Hierarchical orchestrator** (`qa-super`, Level 0) dispatching to the skills.
- **Reproducibility principle:** never edit the PDF; fix the source/CLS/skill and
  recompile. The whole build is a deterministic Agentic Workflow.

## 4. Subject of the document
A bilingual **"Practitioner's Handbook to AI Agents"** that doubles as a course
summary: vectors/tokens/embeddings, RAG & context window, prompt engineering,
Skills, API/MCP, security/OAuth, orchestration, the two projects built earlier
(broken-telephone translation chain; Gmail→Calendar inbox scheduler), and a
meta-chapter on producing this very document with LaTeX/CLS/QA.

## 5. Non-goals
- Not a LaTeX package for public distribution; a single project class.
- Not a print-shop-grade typographic study — a clean, correct academic PDF.
- No external bibliography toolchain (BibTeX/Biber): IEEE references are a
  reproducible inline `thebibliography`.

## 6. Non-functional requirements
- **Reproducibility:** `bash build.sh` on a clean checkout regenerates figures
  and compiles the exact PDF (LuaLaTeX ×2). No manual PDF edits.
- **BiDi correctness:** Hebrew RTL and English LTR both render correctly
  (babel `bidi=basic`).
- **Warning policy:** zero blocking issues (errors / undefined refs). Cosmetic
  warnings (≤6pt overfull boxes; hyperref bookmark missing-chars) are reported
  honestly, not hidden.
- **Portability:** BasicTeX + a documented `tlmgr` package set + Noto Hebrew
  fonts.

## 7. Success metrics
- ≥ 30 pages; clean `qa-typeset` verdict (no blocking issues).
- Every figure resolves; TOC and cross-references settle in two passes.
- A grader can `git clone` and `bash build.sh` to reproduce the PDF.

## 8. Deliverables (course rules)
- Public GitHub repo with `docs/PRD.md`, `docs/PLAN.md`, `docs/TODO.md` and a
  detailed root `README.md`.
- `src/` (`.tex` + `hebrew-academic.cls`), `dist/ai-agents-handbook.pdf`,
  `.claude/` (skills + orchestrator), `tools/` (figures + log checker).
- A Moodle submission PDF `ido-nn01-ex04.pdf` from the Word template.
