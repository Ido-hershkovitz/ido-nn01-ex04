# AI-Agents Handbook — a 31-page PDF built with LuaLaTeX + a custom CLS

**Course:** Advanced AI Systems (Bar-Ilan University, Dr. Yoram Segal)
**Assignment:** ex04 · **Group code:** `ido-nn01`
**Self-score recommendation:** 90

This repository produces a professional, bilingual (Hebrew–English) academic
**PDF** — *"A Practitioner's Handbook to AI Agents"* — entirely from **LaTeX
source** compiled with **LuaLaTeX**, driven by a **custom document class**
(`hebrew-academic.cls`). Around it sits the agentic tooling the lecture calls
for: a set of **QA Skills** and a **hierarchical orchestrator** that build the
document **reproducibly** — fixing the *source*, never the PDF.

**Final document:** [`dist/ai-agents-handbook.pdf`](dist/ai-agents-handbook.pdf)
— **31 pages**, Hebrew–English, 12 chapters + appendix + IEEE bibliography.

---

## 1. What the assignment asked (Lecture 07 §14) and how it's met
| Requirement | This repo |
| --- | --- |
| ≥ 30 pages (Hebrew–English) | **31 pages** |
| Images, graphs, summaries, texts | 4 vector figures, tables, coloured boxes, prose |
| Chapters + table of contents + IEEE bibliography | 12 chapters + appendix, TOC, IEEE refs |
| LaTeX with **LuaLaTeX** + a **custom CLS** | `src/hebrew-academic.cls`, LuaLaTeX ×2 |
| Deliver `.tex`, `.cls`, final `.pdf` | `src/`, `dist/ai-agents-handbook.pdf` |

## 2. Build it (reproducible)
```bash
# one-time toolchain (macOS):
brew install --cask basictex
sudo tlmgr update --self && sudo tlmgr install tcolorbox titlesec pdfcol luabidi
brew install --cask font-noto-serif-hebrew font-noto-sans-hebrew
# then:
bash build.sh            # regenerates figures, runs lualatex ×2, writes dist/ + QA triage
```
`build.sh` produces `dist/ai-agents-handbook.pdf` and prints a QA report.

## 3. The custom class — `hebrew-academic.cls`
Separates **behaviour** from **content** (Lecture 07 §9), so the document is
uniform and reproducible. Highlights:
- **Bidirectional text** via `babel` with `bidi=basic` — LuaTeX's Unicode BiDi
  algorithm renders Hebrew right-to-left and embedded English left-to-right
  correctly. (polyglossia was tried first but **reversed** English runs.)
- **Fonts:** Hebrew → Noto Serif/Sans Hebrew; English → Latin Modern; Hebrew
  bold via `AutoFakeBold` + a dedicated `\hebtitlefont` for box titles.
- **Macros:** `\en{...}` (inline LTR), `\he{...}`, `\mixedcell{...}`,
  `\fancyhdrow`/`\hc{...}` (coloured table headers).
- **Environments:** `notebox` / `warningbox` / `keybox` (tcolorbox),
  `pythonbox` (verbatim, LTR code), `ieeebib` (numeric IEEE references).
- **hyperref:** Unicode bookmarks + `\pdfstringdefDisableCommands`.

## 4. The QA architecture (the "level up", §§10–12)
A hierarchical, multi-agent QA system mirroring the lecture's L0→L1→L2 model:

```
            qa-super  (L0 orchestrator — .claude/agents/qa-super.md)
            /     |        |        |        |        \
       qa-bidi  qa-table  qa-code  qa-img  qa-typeset  qa-infra   (.claude/skills)
```
- Each skill detects and **fixes one class of LaTeX problem at the source**
  (BiDi, tables, code listings, figures, log warnings, infrastructure).
- `tools/check_log.py` parses the LuaLaTeX log and splits **blocking** issues
  (errors, undefined refs) from **cosmetic** ones.
- **The golden rule (§10):** never edit the generated PDF — fix the
  `.tex`/`.cls`/skill and **recompile**. The whole build is a deterministic,
  reviewable Agentic Workflow → reproducibility.

## 5. QA status of the shipped PDF
From `python tools/check_log.py src/main.log`:
- **Errors: 0 · Undefined references: 0 · Needs rerun: no** → no blocking issues.
- Cosmetic, deliberately accepted (and reported, not hidden):
  - **5 overfull `\hbox`**, all ≤ 5.7pt — sub-word slivers; rephrasing to chase
    them would hurt readability more than help.
  - **36 "missing character" warnings** — these come from hyperref building the
    PDF **bookmark** strings for Hebrew chapter titles; they do **not** affect
    the rendered pages (verified visually). Documented in `qa-typeset`.

## 6. Document contents
1. מבוא — anatomy of an agent · 2. וקטורים, טוקנים, embeddings · 3. RAG וזיכרון
· 4. הנדסת פרומפטים · 5. Skills · 6. API, MCP · 7. אבטחה ו-OAuth · 8. אורקסטרציה
· 9. פרויקט: טלפון שבור · 10. פרויקט: Inbox Scheduler · 11. יצירת מסמכים
(LaTeX/CLS/QA — meta) · 12. סיכום · נספח: דיאגרמות + מילון מונחים · ביבליוגרפיה (IEEE).

## 7. Repository layout
```
ido-nn01-ex04/
├── README.md                      # this report
├── build.sh                       # reproducible build (figures + lualatex ×2 + QA)
├── .gitignore                     # ignores LaTeX aux; keeps figures + dist PDF
├── docs/{PRD,PLAN,TODO}.md
├── src/
│   ├── main.tex                   # document root
│   ├── hebrew-academic.cls        # the custom class
│   ├── chapters/01..13 .tex       # 12 chapters + appendix
│   └── figures/*.pdf              # generated vector figures
├── dist/ai-agents-handbook.pdf    # the final deliverable PDF (31 pp)
├── tools/
│   ├── make_figures.py            # matplotlib → figures/*.pdf
│   └── check_log.py               # qa-typeset log triage
└── .claude/
    ├── agents/qa-super.md         # L0 orchestrator
    └── skills/qa-*/SKILL.md       # qa-bidi/table/code/img/typeset/infra
```

## 8. How this maps to the lecture
- **Document formats & LaTeX (§§6–8):** text-based source an agent edits
  directly; LuaLaTeX for Unicode/BiDi; compiler `.tex → .pdf`.
- **CLS templates (§9):** behaviour/content separation in `hebrew-academic.cls`.
- **QA Skills (§10) + orchestration (§11) + single-vs-multi-agent (§12):** the
  `qa-*` skills and `qa-super`, with the reproducibility (never-edit-the-PDF)
  principle throughout.

## 9. Submission notes
- Public GitHub repository (link also in the submission PDF).
- The Moodle PDF (`ido-nn01-ex04.pdf`) is built only from the provided Word
  template — no fields moved, no extra text.
- Submitted individually.
