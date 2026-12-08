# CV — Valerii Zhyla

Live CV: [cv.valeriizhyla.com](https://cv.valeriizhyla.com/) ([GitHub Pages](https://valeriizhyla.github.io/cv/))

LaTeX CV sources built locally with [Tectonic](https://tectonic-typesetting.github.io/) (based on [Jake's Resume](https://www.overleaf.com/latex/templates/jakes-resume/syzfjbzwjncs)), paired with a verified facts bank (`facts.md`), an automated 1-page + visual-preview build check, and an on-demand AI tailoring skill.

## Master variants

| Variant | Source | PDF | Focus |
| --- | --- | --- | --- |
| Backend (EN, default) | `variants/backend.tex` | `dist/Valerii_Zhyla_CV_Backend.pdf` | Senior/Staff Backend, Distributed Systems, Architecture |
| AI & Platform (EN) | `variants/ai-platform.tex` | `dist/Valerii_Zhyla_CV_AI_Platform.pdf` | AI Engineering, MCP/Developer Tooling, Python/FastAPI |
| Backend (DE) | `variants/backend-de.tex` | `dist/Valerii_Zhyla_CV_Backend_DE.pdf` | German-language DACH backend & architecture roles |

## Build locally

```bash
./scripts/build.sh all --preview
```

## Use this setup for your own CV

Fork or clone this repo and hand it to your AI coding agent (Antigravity, Claude Code, Codex, etc.) with your current CV:

```text
Follow docs/adapting.md to adapt this CV repository for me using my current CV below.
Ask me before assuming any unconfirmed tech mappings or metrics, and visually verify every generated 1-page PDF.
```

## Documentation

### For humans
- [Adapting this repository](docs/adapting.md) — prerequisites, file-by-file customization checklist, verification, and GitHub Pages setup
- [Facts bank](facts.md) — verified career facts, skill tiers, and explicit exclusions

### For AI agents
- [AGENTS.md](AGENTS.md) — repository contract, invariants, and build commands (imported by `CLAUDE.md`)
- [Tailor CV skill](.agents/skills/tailor-cv/SKILL.md) — on-demand surgical tailoring workflow into gitignored `tailored/` (pairs cleanly with [Job Radar](https://github.com/ValeriiZhyla/job-radar))
