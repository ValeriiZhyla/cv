#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = [
#   "pymupdf>=1.24",
# ]
# ///
"""Verify a compiled CV PDF: exact 1-page gate, ATS text check, optional PNG render."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import pymupdf


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path, help="Path to compiled PDF")
    parser.add_argument(
        "--max-pages",
        type=int,
        default=1,
        help="Required exact page count (default: 1)",
    )
    parser.add_argument(
        "--render",
        type=Path,
        default=None,
        help="Optional PNG output path for visual inspection of page 1",
    )
    parser.add_argument(
        "--dpi",
        type=int,
        default=150,
        help="DPI for PNG rendering (default: 150)",
    )
    args = parser.parse_args()

    if not args.pdf.is_file():
        print(f"ERROR: PDF not found: {args.pdf}", file=sys.stderr)
        return 1

    doc = pymupdf.open(args.pdf)
    try:
        pages = len(doc)
        if pages != args.max_pages:
            print(
                f"FAIL: {args.pdf.name} has {pages} page(s), expected {args.max_pages}.",
                file=sys.stderr,
            )
            return 1

        page = doc[0]
        text = page.get_text("text").strip()
        words = text.split()
        if len(words) < 100:
            print(
                f"FAIL: {args.pdf.name} extracted only {len(words)} words (ATS text layer may be broken).",
                file=sys.stderr,
            )
            return 1

        if "Valerii Zhyla" not in text:
            print(
                f"FAIL: {args.pdf.name} missing expected header text 'Valerii Zhyla'.",
                file=sys.stderr,
            )
            return 1

        # Compute bottom content margin to flag near-overflow or excessive whitespace
        blocks = page.get_text("blocks")
        max_y = max((b[3] for b in blocks), default=0.0)
        fill_pct = (max_y / page.rect.height) * 100.0

        if args.render is not None:
            args.render.parent.mkdir(parents=True, exist_ok=True)
            pix = page.get_pixmap(dpi=args.dpi)
            pix.save(args.render)

        print(
            f"OK: {args.pdf} — {pages} page, {len(words)} words, vertical fill {fill_pct:.1f}%"
            + (f", preview -> {args.render}" if args.render else "")
        )
        return 0
    finally:
        doc.close()


if __name__ == "__main__":
    raise SystemExit(main())
