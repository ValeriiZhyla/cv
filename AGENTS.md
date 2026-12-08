# CV Repository: Agent Guide

## Purpose & Layout

This repository holds Valerii Zhyla's LaTeX CV sources, shared layout (`style.tex`), verified factual ground truth (`facts.md`), three committed master PDF variants (`dist/`), and the root `CV Valerii Zhyla.pdf` served by GitHub Pages (`index.html`).

- **Committed masters (`variants/` -> `dist/`):**
  - `variants/backend.tex` -> `dist/Valerii_Zhyla_CV_Backend.pdf` (also copied to `CV Valerii Zhyla.pdf` for `index.html`)
  - `variants/ai-platform.tex` -> `dist/Valerii_Zhyla_CV_AI_Platform.pdf`
  - `variants/backend-de.tex` -> `dist/Valerii_Zhyla_CV_Backend_DE.pdf`
- **Local-only tailored CVs (`tailored/`, gitignored):** per-application surgical variants created on demand via [`.agents/skills/tailor-cv/SKILL.md`](.agents/skills/tailor-cv/SKILL.md). Never commit anything inside `tailored/`, and never modify `variants/`, `dist/`, `style.tex`, or `facts.md` during a tailoring run.
- **Forking / adapting guide (`docs/adapting.md`):** step-by-step instructions when another user asks an agent to customize this template for their own CV.

## Core Invariants

1. **Zero fabrication:** Every skill, metric, role, date, and project must come strictly from `facts.md` or the existing master `.tex` files. Never invent metrics, inflate scope, add unverified skills, or attach technologies to roles/bullets where `facts.md` does not confirm them.
2. **Exact 1-page layout:** Every compiled CV must fit on **exactly 1 A4 page** with balanced whitespace and clean ATS-readable text. Always verify via `./scripts/build.sh ... --preview` and inspect the rendered PNG before finishing.
3. **Surgical edits & tone:** When tailoring for a job posting, prefer sending an unmodified master PDF if it already fits well. When tailoring is warranted, keep changes minimal, matter-of-fact, and interview-defensible. For German CVs, use natural German *Nominalstil* (never translated verb-first English cadence) and Duden/DACH conventions (`heute`, `Juli`, `teameigene`, `Softwarearchitektur`, `Deutsch` first).
4. **Overleaf compatibility:** Keep `style.tex` compatible with both `tectonic` (local default) and `pdflatex`/Overleaf (`\ifPDFTeX` guard).
5. **Git hygiene:** Do not push to `origin` without explicit user approval. Keep `CV Valerii Zhyla.pdf` synced with `dist/Valerii_Zhyla_CV_Backend.pdf` whenever `variants/backend.tex` changes.

## Commands

```bash
# Build and verify all 3 master variants (+ PNG previews in .build/previews/)
./scripts/build.sh all --preview

# Build a single master variant (backend | ai-platform | backend-de)
./scripts/build.sh ai-platform --preview

# Build and verify a tailored CV
./scripts/build.sh tailored/2026-12-company-role/cv.tex --preview
```
