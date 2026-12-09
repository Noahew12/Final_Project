#!/usr/bin/env python3
"""Report formalization progress for the Lean project.

Convention: put a tag like `[paper: Lemma 5.1]` in the docstring of a Lean
declaration that formalizes a numbered result from the paper. This script lists
every tagged declaration and says whether its body still contains `sorry`. It also
counts `sorry` in each file.

This is a text-level heuristic. For the authoritative check, ask Lean, e.g.
`#print axioms ExponentialRamsey.diagonal_ramsey` (look for `sorryAx`).

Usage: python3 tools/progress.py [lean_dir]
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "lean" / "ExponentialRamsey"

DECL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
                  r"(theorem|lemma|def|abbrev|instance|structure)\s+([^\s:({\[]+)", re.M)
TAG = re.compile(r"\[paper:\s*([^\]]+)\]")
SORRY = re.compile(r"\bsorry\b")


def strip_comments(src: str) -> str:
    """Blank out comments, keeping line structure so offsets still line up."""
    src = re.sub(r"/-.*?-/", lambda m: re.sub(r"[^\n]", " ", m.group()), src, flags=re.S)
    return re.sub(r"--[^\n]*", lambda m: " " * len(m.group()), src)


def main() -> None:
    files = sorted(LEAN_DIR.rglob("*.lean"))
    if not files:
        print(f"no .lean files under {LEAN_DIR}")
        return
    rows, total_sorry = [], 0
    for f in files:
        raw = f.read_text()
        code = strip_comments(raw)
        n = len(SORRY.findall(code))
        total_sorry += n
        decls = list(DECL.finditer(code))
        for i, m in enumerate(decls):
            end = decls[i + 1].start() if i + 1 < len(decls) else len(code)
            # the docstring sits just before the declaration
            prev_end = decls[i - 1].end() if i else 0
            doc = raw[prev_end:m.start()]
            tag = TAG.search(doc.split("/--")[-1]) if "/--" in doc else None
            if tag:
                done = not SORRY.search(code[m.start():end])
                rows.append((tag.group(1).strip(), m.group(2), f.relative_to(ROOT), done))
        print(f"{f.relative_to(ROOT)}: {n} sorry")
    print(f"\nTotal sorry: {total_sorry}\n")
    if rows:
        w = max(len(r[0]) for r in rows)
        for label, name, path, done in rows:
            print(f"[{'x' if done else ' '}] {label:<{w}}  {name}  ({path})")
        print(f"\n{sum(r[3] for r in rows)}/{len(rows)} tagged results sorry-free")


if __name__ == "__main__":
    main()
