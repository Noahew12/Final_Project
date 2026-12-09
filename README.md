# Formalizing "An exponential improvement for diagonal Ramsey" in Lean 4

Class project: formalize (part of) Campos, Griffiths, Morris and Sahasrabudhe,
*An exponential improvement for diagonal Ramsey* (arXiv:2303.09521), in Lean 4 with Mathlib,
working with AI assistance.

## Layout

| Directory | Contents |
|---|---|
| `lean/` | Lean 4 + Mathlib project (`lakefile.toml`, `lean-toolchain`, library `ExponentialRamsey/`). |
| `sources/` | The paper, related references, and `paper_summary.md` (summary + dependency map). |
| `tools/` | Helper scripts: setup, build, Mathlib updates, progress report, text extraction. |

## Getting started

```bash
tools/setup_lean.sh        # install elan + toolchain, download the Mathlib cache, build
tools/build.sh             # rebuild
python3 tools/progress.py  # list `sorry`s and tagged paper results
```

Tag each Lean declaration that formalizes a numbered result with `[paper: Lemma 5.1]` in its
docstring, so that `tools/progress.py` can track it.

Network hosts this needs: `releases.lean-lang.org`, `github.com`, `raw.githubusercontent.com`
and `cache.mathlib.org` (Mathlib build cache).

## Status

- Builds cleanly against the pinned Mathlib (3 `sorry`s, no errors).
- `lean/ExponentialRamsey/Basic.lean`: Ramsey numbers `R(k, ℓ)` for 2-colourings of `K_n`. The
  Erdős–Szekeres bound is stated but not proved yet (`sorry`).
- `lean/ExponentialRamsey/MainResults.lean`: Theorems 1.1 and 1.2 are stated but not proved yet (`sorry`).
