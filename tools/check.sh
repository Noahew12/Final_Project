#!/usr/bin/env bash
# Build one module (or the whole library) and print only errors and sorry warnings.
# Usage: tools/check.sh [ExponentialRamsey.Basic]
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
lake build "$@" 2>&1 | grep -vE "module system|^⚠|^✔|^info:" \
  | grep -E -A12 "error|sorry|Build completed|failed" | head -${MAXLINES:-80}
