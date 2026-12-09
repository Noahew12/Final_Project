#!/usr/bin/env bash
# Build the Lean project. Extra args go to `lake build` (e.g. a module name).
# Usage: tools/build.sh [ExponentialRamsey.Basic]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean" && lake build "$@"
