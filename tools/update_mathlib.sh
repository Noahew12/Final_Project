#!/usr/bin/env bash
# Bump Mathlib to the latest master commit, sync the Lean toolchain, refetch the cache.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
SHA=$(git ls-remote https://github.com/leanprover-community/mathlib4 refs/heads/master | cut -f1)
sed -i -E "s/^rev = \".*\"/rev = \"$SHA\"/" lakefile.toml
curl -sSfL "https://raw.githubusercontent.com/leanprover-community/mathlib4/$SHA/lean-toolchain" > lean-toolchain
elan toolchain install "$(cat lean-toolchain)"
lake update mathlib
lake exe cache get
echo "Mathlib -> $SHA, toolchain -> $(cat lean-toolchain)"
