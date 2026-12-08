# CV — Valerii Zhyla

LaTeX CV sources built locally with [Tectonic](https://tectonic-typesetting.github.io/), based on [Jake's Resume](https://www.overleaf.com/latex/templates/jakes-resume/syzfjbzwjncs).

## Master Variants

All three master variants share `style.tex` and are verified against `facts.md` and a strict 1-page gate:

| Variant | Source | Compiled PDF | Use for |
| --- | --- | --- | --- |
| Backend (EN, default) | `variants/backend.tex` | `dist/Valerii_Zhyla_CV_Backend.pdf` (synced to `CV Valerii Zhyla.pdf` for GitHub Pages) | Senior/Staff Backend, Distributed Systems, Architecture |
| AI & Platform (EN) | `variants/ai-platform.tex` | `dist/Valerii_Zhyla_CV_AI_Platform.pdf` | AI Engineering, MCP/Developer Tooling, Python/FastAPI |
| Backend (DE) | `variants/backend-de.tex` | `dist/Valerii_Zhyla_CV_Backend_DE.pdf` | German-language DACH enterprise/backend roles |

## Local Build

Requires `tectonic` and `uv` (used by `scripts/verify_pdf.py` for the 1-page check, ATS text check, and PNG preview):

```bash
# Build all 3 master variants and sync root CV Valerii Zhyla.pdf
./scripts/build.sh all --preview

# Build a single variant (backend | ai-platform | backend-de)
./scripts/build.sh ai-platform --preview

# Build an on-demand tailored CV (gitignored under tailored/)
./scripts/build.sh tailored/2026-12-company-role/cv.tex --preview
```

## On-Demand Surgical Tailoring

Open this repo with an agent supporting workspace skills (`.agents/skills/tailor-cv/SKILL.md`) and provide a job posting URL, pasted JD, or Job Radar vacancy. Tailored `.tex` and `.pdf` outputs are written to the gitignored `tailored/` directory and never committed.
