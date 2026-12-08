# CV — Valerii Zhyla

Live CV: [cv.valeriizhyla.com](https://cv.valeriizhyla.com/) ([GitHub Pages](https://valeriizhyla.github.io/cv/))

LaTeX CV sources built locally with [Tectonic](https://tectonic-typesetting.github.io/) (based on [Jake's Resume](https://www.overleaf.com/latex/templates/jakes-resume/syzfjbzwjncs)), paired with a verified truth bank (`facts.md`), an automated 1-page + visual-preview build gate, and an AI agent skill (`.agents/skills/tailor-cv/SKILL.md`) for on-demand surgical tailoring.

## Master Variants

All committed master variants share `style.tex`, stay strictly grounded in `facts.md`, and pass a 1-page + ATS text verification gate:

| Variant | Source | Compiled PDF | Use for |
| --- | --- | --- | --- |
| Backend (EN, default) | `variants/backend.tex` | `dist/Valerii_Zhyla_CV_Backend.pdf` (synced to `CV Valerii Zhyla.pdf` for GitHub Pages) | Senior/Staff Backend, Distributed Systems, Architecture |
| AI & Platform (EN) | `variants/ai-platform.tex` | `dist/Valerii_Zhyla_CV_AI_Platform.pdf` | AI Engineering, MCP/Developer Tooling, Python/FastAPI |
| Backend (DE) | `variants/backend-de.tex` | `dist/Valerii_Zhyla_CV_Backend_DE.pdf` | German-language DACH enterprise/backend roles |

## Local Build

Requires [Tectonic](https://github.com/tectonic-typesetting/tectonic/releases) and [uv](https://docs.astral.sh/uv/) (used by `scripts/verify_pdf.py` to enforce the 1-page gate, check ATS text extraction, and render PNG previews):

```bash
# Build all 3 master variants and sync root CV Valerii Zhyla.pdf
./scripts/build.sh all --preview

# Build a single variant (backend | ai-platform | backend-de)
./scripts/build.sh ai-platform --preview

# Build an on-demand tailored CV (gitignored under tailored/)
./scripts/build.sh tailored/2026-12-company-role/cv.tex --preview
```

## On-Demand Surgical Tailoring

Open this repo with an AI coding agent that reads `AGENTS.md` / `CLAUDE.md` and workspace skills (`.agents/skills/tailor-cv/SKILL.md`), then pass a job posting URL, pasted JD, or [Job Radar](https://github.com/ValeriiZhyla/job-radar) vacancy.

- If an existing master PDF in `dist/` already fits cleanly, the skill recommends sending it as-is.
- Otherwise it writes a minimally tuned `.tex` file, compiles `Valerii_Zhyla_CV.pdf` via `scripts/build.sh --preview`, verifies 1-page layout + PNG preview, and saves `notes.md` (diff rationale + likely interview questions) inside gitignored `tailored/`.

---

## Adapt This Repo for Your Own CV (Human or AI Agent)

You can fork or clone this repository to run the same workflow for your own CV—either manually or by pointing your AI agent at this checklist.

### 1. Prerequisites
Install `tectonic` (single binary from GitHub Releases) and `uv` so `./scripts/build.sh` works locally without a full TeX Live installation.

### 2. Files to replace with your own info
1. **`facts.md`** — Replace everything with your own verified roles, dates, metrics, projects, skill tiers (*Core* vs. *Working Familiarity*), and an *Explicitly Excluded* list (old/unverified metrics or rusty skills you never want an agent to invent or add). Keep private PII (street address, date of birth, IDs) out of `facts.md` if your repo is public.
2. **`style.tex`** — Update `\cvHeading` with your name, contact info, LinkedIn, and GitHub links.
3. **`variants/*.tex`** — Replace the 3 master files with 1–3 role/language archetypes that fit your target jobs (keep `\input{style.tex}` at the top).
4. **`scripts/build.sh` & `index.html`** — Update the variant names and PDF filenames (`dist/<Your_Name>_CV_*.pdf` and the root PDF embedded by `index.html`).
5. **`scripts/verify_pdf.py`** — Update the header sanity-check string (`"Valerii Zhyla"`) to your own name.
6. **`AGENTS.md` & `.agents/skills/tailor-cv/SKILL.md`** — Replace the owner name, variant list, and output filename (`Valerii_Zhyla_CV.pdf`) with yours.
7. **Rebuild & verify** — Delete the old PDFs, run `./scripts/build.sh all --preview`, and inspect the rendered PNGs in `.build/previews/` to confirm clean 1-page layouts.
8. **Optional GitHub Pages hosting** — Enable GitHub Pages from branch `main` (`/`); `.nojekyll` is already included so `index.html` and your default PDF are served cleanly.

### Ready-to-paste prompt for your AI agent
If you want an AI coding agent (Antigravity, Claude Code, Codex, etc.) to migrate this template for you:

```text
Adapt this CV repository for me using the checklist in README.md:
1. Read AGENTS.md, facts.md, style.tex, scripts/build.sh, scripts/verify_pdf.py, and .agents/skills/tailor-cv/SKILL.md.
2. Here is my current CV / background: <paste CV or attach PDF>.
3. Build a clean, honest facts.md (separate Core vs. Working Familiarity skills, and ask me before adding any unconfirmed tech mappings or metrics).
4. Update style.tex, index.html, scripts/build.sh, scripts/verify_pdf.py, AGENTS.md, and .agents/skills/tailor-cv/SKILL.md with my name and target variants.
5. Create my master .tex variants under variants/, run ./scripts/build.sh all --preview, inspect every rendered PNG for 1-page fit and clean wrapping, and remove Valerii's old PDFs.
```
