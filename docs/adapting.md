# Adapting This Repository for Your Own CV

Use this guide (manually or via an AI coding agent) to fork or clone this repository and run the same Tectonic + truth-bank + surgical-tailoring setup for your own CV.

## Prerequisites

Install both tools locally (no full TeX Live installation required):

- **[Tectonic](https://github.com/tectonic-typesetting/tectonic/releases)** (`tectonic` on `PATH` or `~/.local/bin/tectonic`) — compiles `.tex` to PDF and fetches only the needed LaTeX packages on first run.
- **[uv](https://docs.astral.sh/uv/)** — runs `scripts/verify_pdf.py` (PEP 723 script with `pymupdf`) for the exact 1-page check, ATS text check, and PNG preview rendering.

## Files to Customize

1. **`facts.md`**
   - Replace all content with your own verified roles, dates, metrics, education, and projects.
   - Split skills into **Core** (interview-ready) vs. **Working Familiarity** (only include when directly relevant).
   - Add an **Explicitly Excluded** section for old/unverified metrics or rusty skills you never want an agent to claim.
   - If the repository is public, omit private PII (street address, date of birth, student/national IDs).

2. **`style.tex`**
   - Update `\cvHeading` with your name, phone/email, LinkedIn, and GitHub links.
   - Keep the `\ifPDFTeX` guard intact so the layout compiles under both `tectonic` and Overleaf/`pdflatex`.

3. **`variants/*.tex`**
   - Replace the master variants with 1–2 language or role archetypes (e.g., `en.tex` and `de.tex`) that match your target positions.
   - Keep `\input{style.tex}` at the top of every variant (and use `\usepackage[ngerman]{babel}` or the appropriate `babel` option for non-English variants).

4. **`scripts/build.sh` and `index.html`**
   - Update the variant names and PDF filenames in `scripts/build.sh` (`dist/<Your_Name>_CV_*.pdf` and the root PDF synced for GitHub Pages).
   - Update `<title>` and `<embed src="...">` in `index.html` to match your root PDF filename.
   - Remove the old PDFs from `dist/` and the repository root.

5. **`scripts/verify_pdf.py`**
   - Update the expected header sanity-check string (`"Valerii Zhyla"`) to your own name.

6. **`AGENTS.md`, `CLAUDE.md`, and `.agents/skills/tailor-cv/SKILL.md`**
   - Replace the owner name, variant table, and default tailored output filename (`Valerii_Zhyla_CV.pdf`) with yours.

7. **`README.md`**
   - Update the heading, live URL, and master variants table to reflect your setup.

## Verify Locally

```bash
# Build all master variants, check exact 1-page fit + ATS text, and render PNG previews
./scripts/build.sh all --preview
```

Inspect every rendered PNG in `.build/previews/` for balanced margins, clean wrapping, and zero orphan words before committing.

## Optional: GitHub Pages Hosting

1. In GitHub repository settings, enable **Pages** from branch `main` and folder `/` (`.nojekyll` is already included so static files are served without Jekyll).
2. Keep your default master PDF synced with the root PDF referenced in `index.html` (handled automatically by `./scripts/build.sh`).
