#!/usr/bin/env bash
# Compile one module directly with `lean` (bypassing `lake build`, whose own memory use can blow
# up on deep targets in small containers). Dependencies must already be compiled.
# Usage: tools/compile.sh ExponentialRamsey.NearDiag.Sec13b
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
mod="$1"
path="${mod//.//}"
out=".lake/build/lib/lean/$path"
mkdir -p "$(dirname "$out")"
lake env lean -o "$out.olean" -i "$out.ilean" "$path.lean" 2>&1 | grep -v "module system" \
  | grep -E -A6 "error|sorry" | head -${MAXLINES:-80}
echo "exit: ${PIPESTATUS[0]}"
