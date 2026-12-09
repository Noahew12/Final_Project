# Sources

| File | What |
|---|---|
| `CGMS-2303.09521v2.pdf` | **The paper** (v2, Aug 2025): Campos, Griffiths, Morris, Sahasrabudhe, *An exponential improvement for diagonal Ramsey*. |
| `arXiv-2303.09521v1.pdf` | v1 of the same paper (Mar 2023). v2 cites it as [5] for the proofs in Appendix D (Facts 9.4, 9.6, 14.4, ...). |
| `arXiv-2407.19026.pdf` | Gupta, Ndiaye, Norin, Wei, *Optimizing the CGMS upper bound on Ramsey numbers* (R(k) ≤ 3.8^k). This is reference [16]: an alternative, induction-based presentation. |
| `paper_summary.md` | Summary of the paper and its dependency structure. |
| `external/exponential-ramsey/` | *(not committed; fetch it with `tools/fetch_references.sh`)* Bhavik Mehta's complete **Lean 3** formalization of Theorem 1.1 (Apache 2.0). |

Other references, available online only:
- Isabelle/HOL formalization by L. C. Paulson, in the Archive of Formal Proofs
  (https://www.isa-afp.org/; search for "exponential improvement diagonal Ramsey").
- Mehta's Lean 3 repository: https://github.com/b-mehta/exponential-ramsey
- Erdős–Szekeres (1935), *A combinatorial problem in geometry*, Compos. Math. 2, 463–470: the
  bound R(k, ℓ) ≤ C(k+ℓ, ℓ).
