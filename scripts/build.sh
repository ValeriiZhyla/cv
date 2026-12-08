#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$HOME/.local/bin:$PATH"

if ! command -v tectonic >/dev/null 2>&1; then
  echo "ERROR: 'tectonic' not found on PATH." >&2
  echo "Install it to ~/.local/bin/tectonic from https://github.com/tectonic-typesetting/tectonic/releases" >&2
  exit 1
fi

if ! command -v uv >/dev/null 2>&1; then
  echo "ERROR: 'uv' not found on PATH (used for scripts/verify_pdf.py)." >&2
  exit 1
fi

PREVIEW=0
ARGS=()
for arg in "$@"; do
  if [[ "$arg" == "--preview" ]]; then
    PREVIEW=1
  else
    ARGS+=("$arg")
  fi
done

compile_one() {
  local tex_path="$1"
  local out_pdf="$2"
  local preview_png="${3:-}"

  local out_dir
  out_dir="$(dirname "$out_pdf")"
  mkdir -p "$out_dir"

  local tmp_dir
  tmp_dir="$(mktemp -d)"

  local status=0
  if tectonic -Z "search-path=$REPO_ROOT" --outdir "$tmp_dir" "$tex_path"; then
    local stem
    stem="$(basename "$tex_path" .tex)"
    cp "$tmp_dir/${stem}.pdf" "$out_pdf"

    local verify_args=("$out_pdf")
    if [[ -n "$preview_png" ]]; then
      verify_args+=(--render "$preview_png")
    fi
    uv run "$REPO_ROOT/scripts/verify_pdf.py" "${verify_args[@]}" || status=$?
  else
    status=$?
  fi

  rm -rf "$tmp_dir"
  return "$status"
}

build_masters() {
  local preview_dir="$REPO_ROOT/.build/previews"

  compile_one \
    "$REPO_ROOT/variants/backend.tex" \
    "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$preview_dir/backend.png" || true)"

  cp "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend.pdf" "$REPO_ROOT/CV Valerii Zhyla.pdf"

  compile_one \
    "$REPO_ROOT/variants/ai-platform.tex" \
    "$REPO_ROOT/dist/Valerii_Zhyla_CV_AI_Platform.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$preview_dir/ai-platform.png" || true)"

  compile_one \
    "$REPO_ROOT/variants/backend-de.tex" \
    "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend_DE.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$preview_dir/backend-de.png" || true)"
}

if [[ ${#ARGS[@]} -eq 0 || "${ARGS[0]}" == "all" ]]; then
  build_masters
elif [[ "${ARGS[0]}" == "backend" ]]; then
  compile_one "$REPO_ROOT/variants/backend.tex" "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$REPO_ROOT/.build/previews/backend.png" || true)"
  cp "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend.pdf" "$REPO_ROOT/CV Valerii Zhyla.pdf"
elif [[ "${ARGS[0]}" == "ai-platform" ]]; then
  compile_one "$REPO_ROOT/variants/ai-platform.tex" "$REPO_ROOT/dist/Valerii_Zhyla_CV_AI_Platform.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$REPO_ROOT/.build/previews/ai-platform.png" || true)"
elif [[ "${ARGS[0]}" == "backend-de" ]]; then
  compile_one "$REPO_ROOT/variants/backend-de.tex" "$REPO_ROOT/dist/Valerii_Zhyla_CV_Backend_DE.pdf" \
    "$([[ $PREVIEW -eq 1 ]] && echo "$REPO_ROOT/.build/previews/backend-de.png" || true)"
else
  tex_file="${ARGS[0]}"
  if [[ ! -f "$tex_file" ]]; then
    echo "ERROR: TeX file not found: $tex_file" >&2
    exit 1
  fi
  out_pdf="${ARGS[1]:-$(dirname "$tex_file")/Valerii_Zhyla_CV.pdf}"
  preview_png=""
  if [[ $PREVIEW -eq 1 ]]; then
    preview_png="${out_pdf%.pdf}.png"
  fi
  compile_one "$tex_file" "$out_pdf" "$preview_png"
fi
