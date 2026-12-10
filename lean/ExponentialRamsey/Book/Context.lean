/-
# The standing assumptions of Sections 4–8

The paper assumes (10): `0 < µ₀ ≤ µ ≤ 1/2 ≤ p₀` (or, by footnote 9, just `p₀ ≥ µ₀`), that `k` and
`ℓ` are sufficiently large, and that `χ` has no red `K_k` and no blue `K_ℓ`. In every application
of the Book Algorithm in the paper we also have `ℓ ≥ µ₀ k`; we include this assumption.

"Sufficiently large" is made precise by `Numeric µ₀ k ℓ`: a list of explicit numerical
inequalities, each of which holds for all large `k` and all `ℓ ∈ [µ₀k, k]`
(`eventually_numeric`, proved in `Book/NumericProof.lean`). Every lemma in Sections 4–8 assumes
`Context µ₀ k ℓ µ ini`, which bundles `Numeric µ₀ k ℓ` with the other assumptions.
-/
import ExponentialRamsey.Book.Count
import ExponentialRamsey.Book.Density

namespace ExponentialRamsey

open Real

/-- `⌈ℓ^{1/4}⌉`, the size of the books found in Lemma 4.1 (the paper's `b`). -/
noncomputable def ell14 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (1 / 4 : ℝ)⌉₊

/-- `⌈ℓ^{2/3}⌉`, the threshold for big blue steps (the paper's `a`). -/
noncomputable def ell23 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊

/-- `⌈ℓ^{3/4}⌉`, the threshold in the stopping condition. -/
noncomputable def ell34 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (3 / 4 : ℝ)⌉₊

/-- The numerical inequalities used in Sections 4–8. All of them hold when `k` is large and
`µ₀ k ≤ ℓ ≤ k`. -/
structure Numeric (μ₀ : ℝ) (k ℓ : ℕ) : Prop where
  k_ge : 256 ≤ k
  inv_k_le : 1 / (k : ℝ) ≤ μ₀
  eps_half : eps k ^ (1 / 2 : ℝ) ≤ 1 / 2
  eps_third : eps k ^ (1 / 2 : ℝ) ≤ 1 / 3
  two_sqrt_eps_le : 2 * eps k ^ (1 / 2 : ℝ) ≤ μ₀
  alpha_lower : 4 / (k : ℝ) ^ 4 < eps k / k
  eps_alpha : 6 / (k : ℝ) ^ 4 ≤ eps k * (eps k / k)
  beta_lower : 1 / (k : ℝ) ^ 2 ≤ eps k / k / 4
  /-- Used in Lemma 7.8. -/
  n78 : 2 / (k : ℝ) ^ 2 ≤ eps k ^ (1 / 2 : ℝ) / k
  /-- Used in Lemma 7.9. -/
  n79 : (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ)) + 1) ≤ 1 + 2 * eps k ^ (3 / 4 : ℝ)
  /-- Used in Lemma 7.11. -/
  n711a : (1 + eps k) ^ (⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ + 1) ≤ 2
  n711b : eps k ^ (1 / 2 : ℝ) * (1 + eps k) ^ (⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ +
    ⌈2 * eps k ^ (-(1 / 2 : ℝ))⌉₊) * (k : ℝ) ^ (3 / 4 : ℝ) / k ≤ eps k
  n711c : 1 ≤ eps k ^ (1 / 4 : ℝ) * k
  /-- Used in Claim 8.2. -/
  n82 : (1 - eps k ^ (1 / 2 : ℝ)) * (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ))) ≤ 1 - eps k
  /-- Used in Claim 8.4. -/
  n84 : (1 + eps k) ^ (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) ≤ 2
  /-- Used in Lemma 7.6. -/
  two_eps_quarter : 2 * eps k ^ (1 / 4 : ℝ) ≤ 1
  /-- Used in Lemmas 7.5 and 7.10. -/
  jump_bound : 2 * k + 2 * Real.log k / eps k +
    (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * (k : ℝ) ^ (3 / 4 : ℝ) ≤ 3 * k
  /-- [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})`. -/
  ramsey_ratio : (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) ≤ ramsey k (ell34 ℓ)
  /-- The numerical conditions in Lemma 4.1. -/
  lemma41 : ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 → ∀ n : ℕ, ramsey k (ell34 ℓ) < n →
    0 < μ - ell23 ℓ / n ∧ (ell14 ℓ : ℝ) ≤ (μ - ell23 ℓ / n) * ell23 ℓ / 2 ∧ ell23 ℓ < n ∧
      0 < ell23 ℓ ∧
      μ ^ ell14 ℓ * n / 2 ≤ (μ - ell23 ℓ / n) ^ ell14 ℓ *
        exp (-(ell14 ℓ : ℝ) ^ 2 / ((μ - ell23 ℓ / n) * ell23 ℓ)) * (n - ell23 ℓ)

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The standing assumptions of Sections 4–8. -/
structure Context (μ₀ : ℝ) (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : Prop where
  num : Numeric μ₀ k ℓ
  red : G.CliqueFree k
  blue : Gᶜ.CliqueFree ℓ
  μ₀_pos : 0 < μ₀
  μ₀_le : μ₀ ≤ μ
  μ_le : μ ≤ 1 / 2
  p₀_ge : μ₀ ≤ ini.p
  ℓ_le : ℓ ≤ k
  ℓ_ge : μ₀ * k ≤ ℓ

namespace Context

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G} (C : Context μ₀ k ℓ μ ini)
include C

theorem one_le_k : 1 ≤ k := le_trans (by norm_num) C.num.k_ge

theorem k_pos : (0 : ℝ) < k := by exact_mod_cast C.one_le_k

theorem μ_pos : 0 < μ := C.μ₀_pos.trans_le C.μ₀_le

theorem one_le_ℓ : 1 ≤ ℓ := by
  have h1 : (1 : ℝ) ≤ μ₀ * k := by
    have := C.num.inv_k_le
    rw [div_le_iff₀ C.k_pos] at this; linarith
  have : (1 : ℝ) ≤ ℓ := h1.trans C.ℓ_ge
  exact_mod_cast this

theorem eps_pos : 0 < eps k := ExponentialRamsey.eps_pos C.one_le_k

theorem eps_le_quarter : eps k ≤ 1 / 4 := by
  have h := C.num.eps_half
  have hε := C.eps_pos
  have : eps k = (eps k ^ (1 / 2 : ℝ)) ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hε.le]; norm_num
  rw [this]
  have h0 : 0 ≤ eps k ^ (1 / 2 : ℝ) := Real.rpow_nonneg hε.le _
  nlinarith

theorem p₀_pos : 0 < ini.p := C.μ₀_pos.trans_le C.p₀_ge

theorem inv_k_le_p₀ : 1 / (k : ℝ) ≤ ini.p := C.num.inv_k_le.trans C.p₀_ge

end Context

end ExponentialRamsey
