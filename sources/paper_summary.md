# Summary: "An exponential improvement for diagonal Ramsey"

Campos, Griffiths, Morris, Sahasrabudhe. arXiv:2303.09521v2 (Aug 2025), 59 pages.
File: `CGMS-2303.09521v2.pdf`.

## The main results

- **R(k)** is the least n such that every red/blue colouring of the edges of K_n has a
  monochromatic K_k. **R(k, ℓ)** is the least n such that every colouring has a red K_k or a
  blue K_ℓ.
- Erdős–Szekeres (1935): R(k, ℓ) ≤ C(k+ℓ, ℓ), so R(k) ≤ 4^k. Before this paper, the best
  improvement was only sub-exponential: 4^{k − c(log k)²} (Sah, building on Thomason and Conlon).

**Theorem 1.1 (headline result).** There is an ε > 0 with R(k) ≤ (4 − ε)^k for all
sufficiently large k. The first proof (Sections 3–12) gives ε = 2^{-10}. The second proof
(via Section 14) gives ε = 2^{-7}.

**Theorem 1.2 (second main result).** There is a δ > 0 with
R(k, ℓ) ≤ e^{−δℓ + o(k)} C(k+ℓ, ℓ) for all ℓ ≤ k. This is an exponential improvement on
Erdős–Szekeres for off-diagonal numbers. The explicit version is Theorem 14.1 (δ = 1/400).

## Core idea: the Book Algorithm (Section 3)

A *book* (S, T) is a set S together with a set T where every edge touching S has the same
colour. If you find a red book with |T| ≥ R(k, k − |S|), you get a monochromatic K_k.

The algorithm keeps four disjoint vertex sets X, Y, A, B with these properties:
- A is a red clique, and every edge from A to X ∪ Y is red.
- B is a blue clique, and every edge from B to X is blue.

It also tracks p, the red density between X and Y. Each round does one of these steps:

1. **Degree regularisation.** Remove from X the vertices with too few red neighbours in Y.
2. **Big blue step.** If many vertices of X have blue degree ≥ µ|X|, find a big blue book
   (S, T) inside X. Then set B ← B ∪ S and X ← T.
3. **Choose a central vertex.** Pick x of low blue degree that maximises a weight ω(x).
4. **Red step.** If the red density between N_R(x)∩X and N_R(x)∩Y is still ≥ p − α_h, set
   A ← A ∪ {x}, X ← N_R(x)∩X and Y ← N_R(x)∩Y.
5. **Density-boost step.** Otherwise set B ← B ∪ {x}, X ← N_B(x)∩X and Y ← N_R(x)∩Y.
   This step *increases* p.

The size of the allowed density drop α_h depends on the "height" h(p), with ε = k^{-1/4}.
This scaling is what makes the analysis work.

## How the paper proves Theorem 1.1

| Section | Content | Needed for Thm 1.1? |
|---|---|---|
| 1–2 | Introduction and informal outline | no (motivation) |
| 3 | Defines the Book Algorithm and its parameters (ε, h(p), q_h, α_h, ω) | **yes** |
| 4 | Big blue steps are big (Lemma 4.1, a probabilistic/convexity argument); there are few of them (Lemma 4.3); step counts (Obs 4.4) | **yes** |
| 5 | Density-boost steps boost the density (Lemmas 5.1–5.4). Uses convexity (Obs 5.5) and a weak Ramsey comparison R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3}) (Lemma 5.6, by a random colouring) | **yes** |
| 6 | Lower bound on \|Y\|: \|Y\| ≥ 2^{o(k)} p0^{s+t} \|Y0\| (Lemma 6.1) | **yes** |
| 7 | Lower bound on \|X\| in terms of t, s and β (Lemma 7.1) | **yes** |
| 8 | **Zigzag Lemma** (8.1): Σ_{moderate boosts} (1−β_i)/β_i ≤ t + k^{1−c}; hence s ≤ β/(1−β)·t + o(k) (Lemma 8.5) | **yes** (the hardest part) |
| 9 | Off-diagonal bound R(k,ℓ) ≤ e^{−δk} C(k+ℓ,ℓ) for ℓ/(k+ℓ) ≤ 1/10 (Thm 9.1) | **yes** (used in Section 10) |
| 10 | Same kind of bound for ℓ/(k+ℓ) ≤ 1/5 (Thm 10.1). This is the bound (2) | **yes** |
| 11 | Diagonal vs off-diagonal: log₂R(k)/k ≤ max min(F_k, G_µ) + η (Thm 11.1) | **yes** |
| 12 | Proof of Thm 1.1 from Thm 10.1, Thm 11.1 and a numerical lemma (Lemma 12.3) | **yes** |
| 13 | Ramsey numbers near the diagonal (Thms 13.1, 13.2, 13.9) | no (Thm 1.2 only) |
| 14 | Proof of Thm 1.2 / Thm 14.1 (second proof of 1.1) | no |
| App. A | Proof of the numerical Lemma 12.3 (max min(f, g) < 2 − 2^{-11}) | **yes** |
| App. B, C | Numerical Lemmas 13.7, 13.8 | no |
| App. D | Simple inequalities (Facts 4.2, 9.4, 9.6, ...); full proofs are in v1 (`arXiv-2303.09521v1.pdf`) | **yes** (some) |

Short form of the dependency chain:

```
Book Algorithm (§3)
  ├─ §4 big blue steps ─┐
  ├─ §5 density boost ──┼─> §6 |Y| bound ─┐
  │                     └─> §7 |X| bound ─┼─> §8 Zigzag ─> Lemma 8.5/8.6
  │                                       │
  ├─> §9 off-diagonal (γ ≤ 1/10) ─> §10 off-diagonal (γ ≤ 1/5) ─┐
  └─> §11 diagonal ≤ max min(F_k, G_µ) ──────────────────────────┼─> §12 + App. A ─> Thm 1.1
```

## Mathematical prerequisites a formalization needs

- Ramsey numbers and the Erdős–Szekeres bound R(k, ℓ) ≤ C(k+ℓ, ℓ).
- A first-moment lower bound for R(k, ℓ) (random colourings), for Lemma 5.6.
- Convexity / Jensen-type inequalities, and averaging over random b-subsets (Lemma 4.1).
- Binomial-coefficient estimates (Facts 4.2 and 12.1, Stirling-type bounds).
- Real analysis with logs and binary entropy; asymptotic o(k) bookkeeping.
- A certified numerical optimisation (Lemma 12.3 / Appendix A).

## Existing formalizations (important for scoping the project)

- **Lean 3 (complete):** Bhavik Mehta, `b-mehta/exponential-ramsey` (2023). This proves
  `R(k) ≤ (4 − 2^{-10})^k` for large k, about 17.5k lines plus Mathlib additions. It follows
  the first proof (Sections 3–12 and App. A). A local clone is in `external/` (see `README.md`).
  It is **Lean 3 / mathlib3**, so it does not compile with Lean 4 / Mathlib.
- **Isabelle/HOL:** Lawrence Paulson, AFP entry "An Exponential Improvement for Diagonal
  Ramsey" (2024).
- Mathlib (Lean 4) has cliques and `CliqueFree` for simple graphs. It has no ready-made
  two-colour Ramsey number for graphs with the Erdős–Szekeres bound, so that is a natural
  first milestone.
