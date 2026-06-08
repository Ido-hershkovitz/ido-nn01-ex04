#!/usr/bin/env bash
# Reproducible build for the AI-Agents handbook.
# Produces dist/ai-agents-handbook.pdf from the LaTeX sources.
set -euo pipefail

export PATH="/Library/TeX/texbin:$PATH"
cd "$(dirname "$0")"

echo ">> regenerating figures"
python3 tools/make_figures.py

echo ">> compiling (pass 1/2)"
( cd src && lualatex -interaction=nonstopmode main.tex >/dev/null )
echo ">> compiling (pass 2/2 — resolves TOC & references)"
( cd src && lualatex -interaction=nonstopmode main.tex >/dev/null )

mkdir -p dist
cp src/main.pdf dist/ai-agents-handbook.pdf
pages=$(/Library/TeX/texbin/pdfinfo dist/ai-agents-handbook.pdf 2>/dev/null | awk '/Pages/{print $2}')
echo ">> done: dist/ai-agents-handbook.pdf (${pages:-?} pages)"

echo ">> QA log triage:"
python3 tools/check_log.py src/main.log || true
