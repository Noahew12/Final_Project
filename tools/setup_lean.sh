#!/usr/bin/env bash
# Install elan (if missing), the pinned Lean toolchain, and Mathlib's prebuilt cache.
# Usage: tools/setup_lean.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if ! command -v elan >/dev/null 2>&1 && [ ! -x "$HOME/.elan/bin/elan" ]; then
  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | bash -s -- -y --default-toolchain none
fi
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
elan toolchain install "$(cat lean-toolchain)"
lake exe cache get      # download prebuilt Mathlib .olean files (avoids hours of compiling)
lake build
