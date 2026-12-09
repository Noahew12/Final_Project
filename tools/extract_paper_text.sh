#!/usr/bin/env bash
# Dump the paper to plain text (layout preserved) so it can be grepped / fed to an AI.
# Usage: tools/extract_paper_text.sh [pdf] [out.txt]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PDF="${1:-$ROOT/sources/CGMS-2303.09521v2.pdf}"
OUT="${2:-$ROOT/sources/CGMS-2303.09521v2.txt}"
pdftotext -layout "$PDF" "$OUT"
echo "wrote $OUT"
