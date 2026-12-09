#!/usr/bin/env bash
# Clone external reference formalizations into sources/external (git-ignored).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/sources/external"
cd "$ROOT/sources/external"
[ -d exponential-ramsey ] || git clone --depth 1 https://github.com/b-mehta/exponential-ramsey.git
