/-
# Section 10, part 1: Lemma 10.2

[paper: Lemma 10.2] Let `k, ℓ` be sufficiently large with `1/10 ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`.
If `n ≥ e^{-k/200} C(k+ℓ, ℓ)` (53), then every red-blue colouring of `E(K_n)` with red density
at least `1 - γ` contains a red `K_k` or a blue `K_ℓ`.

Formal version (as for Lemma 9.2): for a set `U` with no red `K_k` and no blue `K_ℓ` inside it
and red density at least `1 - γ` inside it, `2|U| < e^{-k/200} C(k+ℓ, ℓ)`.
-/
import ExponentialRamsey.OffDiag.Sec9d

namespace ExponentialRamsey

open Finset Real Filter

/-- The numerical inequality at the end of the proof of Lemma 10.2: with
`(1-γ)^{1/(1-γ)} = e^{-1/3 + ξ}`, we have `ξ > 3/(400γ)` on `[1/10, 1/5]`, so that the
exponent in (55) is nonnegative for `t ≥ 2k/3`. -/
theorem lemma_10_2_numeric {γ θ k t : ℝ} (hk : 0 < k) (hγ1 : 1 / 10 ≤ γ) (hγ2 : γ ≤ 1 / 5)
    (hθ : θ ≤ 1 / 10000) (ht : 2 * k / 3 ≤ t) :
    0 ≤ -(1 / 200 * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - 0) +
      t * Real.log ((1 - γ - 0) / (1 - γ)) + γ * t ^ 2 / (2 * k) := by
  have hq : 0 < 1 - γ := by linarith
  rw [sub_zero, div_self hq.ne', Real.log_one, mul_zero, add_zero]
  have ht0 : 0 ≤ t := by linarith
  -- `A := γ log(1-γ)/(1-γ)` satisfies `(2/3)(A + γ/3) ≥ 1/200 + 2/10000`
  set A := γ / (1 - γ) * Real.log (1 - γ) with hA
  have hAξ : 1 / 200 + 2 / 10000 ≤ 2 / 3 * (A + γ / 3) := by
    rcases le_total γ (3 / 20) with h | h
    · -- `log(1-γ) ≥ 1 - 1/(1-γ)`
      have hl := Real.one_sub_inv_le_log_of_pos hq
      have e : 1 - (1 - γ)⁻¹ = -(γ / (1 - γ)) := by field_simp; ring
      have hB : γ / (1 - γ) ≤ 20 / 17 * γ := by
        rw [div_le_iff₀ hq]; nlinarith
      have hB0 : 0 ≤ γ / (1 - γ) := by positivity
      have : A ≥ -(γ / (1 - γ)) ^ 2 := by
        rw [hA, sq, ← mul_neg]
        exact mul_le_mul_of_nonneg_left (by linarith) hB0
      nlinarith
    · -- `log(1-γ) ≥ log(4/5) = 2 log 2 - log 5`
      have hl : Real.log (4 / 5) ≤ Real.log (1 - γ) := Real.log_le_log (by norm_num) (by linarith)
      have h45 : -0.2231435594 ≤ Real.log (4 / 5) := by
        rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
          Real.log_pow]
        have := Real.log_two_gt_d9; have := log5_bounds.2
        push_cast; linarith
      have hB : γ / (1 - γ) ≤ 5 / 4 * γ := by
        rw [div_le_iff₀ hq]; nlinarith
      have hB0 : 0 ≤ γ / (1 - γ) := by positivity
      have : A ≥ γ / (1 - γ) * (-0.2231435594) := by
        rw [hA]; exact mul_le_mul_of_nonneg_left (by linarith) hB0
      nlinarith
  -- `Φ ≥ t(A + γ/3) - k/200 - θk ≥ (2k/3)(A + γ/3) - k/200 - θk ≥ 0`
  have hA0 : 0 ≤ A + γ / 3 := by nlinarith
  have h1 : γ * t / (1 - γ) * Real.log (1 - γ) = t * A := by rw [hA]; ring
  have h2 : γ * t / 3 ≤ γ * t ^ 2 / (2 * k) := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    have : 0 ≤ γ * t := by positivity
    nlinarith
  have h3 : 2 * k / 3 * (A + γ / 3) ≤ t * (A + γ / 3) := mul_le_mul_of_nonneg_right ht hA0
  nlinarith

/-- [paper: Lemma 10.2] -/
theorem lemma_10_2 :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ∀ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) → 1 / 10 ≤ γ → γ ≤ 1 / 5 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        (1 - γ) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        2 * (#U : ℝ) < exp (-(1 / 200 * k)) * (k + ℓ).choose ℓ := by
  have hγ₁0 : (0 : ℝ) < 1 / 10 := by norm_num
  have hθ : (0 : ℝ) < 1 / 10000 := by norm_num
  filter_upwards [book_algorithm.{0} hγ₁0, lemma_9_3 hγ₁0, lemma_9_5 hθ,
    eventually_ge_atTop 30] with k hbook h93 h95 hk30
  intro ℓ γ hγ hγ1 hγ2 V _ G _ U hred hblue hdens
  have hkR : (30 : ℝ) ≤ k := by exact_mod_cast hk30
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 < γ := by linarith
  have hγk : γ * k ≤ ℓ := by
    rw [hγ, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
  have hℓR : (1 / 10 : ℝ) * k ≤ ℓ := by nlinarith
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by
      rw [hγ, div_le_iff₀ (by positivity)] at hγ2; linarith
    exact_mod_cast this
  by_contra hcon
  push Not at hcon
  have h6 : 6 < exp (-(1 / 200 * k)) * (k + ℓ).choose ℓ :=
    six_lt_exp_choose hℓ3 hℓk (by linarith)
  have hU3 : 3 < #U := by
    have : (3 : ℝ) < #U := by linarith
    exact_mod_cast this
  obtain ⟨X, hXU, hXc, hXd⟩ := exists_partition (G := G) (U := U) (by omega) hdens
  obtain ⟨Y, hY⟩ : ∃ Y, Y = U \ X := ⟨_, rfl⟩
  have hYU : Y ⊆ U := hY ▸ Finset.sdiff_subset
  have hXY : Disjoint X Y := hY ▸ Finset.disjoint_sdiff
  have hYc : #Y = #U - #U / 2 := by rw [hY, Finset.card_sdiff_of_subset hXU, hXc]
  have hX6 : exp (-(1 / 200 * k)) * (k + ℓ).choose ℓ ≤ 6 * (#X : ℝ) := by
    have : 2 * #U ≤ 6 * #X := by omega
    have : (2 * #U : ℝ) ≤ 6 * #X := by exact_mod_cast this
    linarith
  have hY6 : exp (-(1 / 200 * k)) * (k + ℓ).choose ℓ ≤ 6 * (#Y : ℝ) := by
    have : 2 * #U ≤ 6 * #Y := by omega
    have : (2 * #U : ℝ) ≤ 6 * #Y := by exact_mod_cast this
    linarith
  have hp : 1 - γ - 0 ≤ redDensity (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) := by
    rw [redDensity_restr hXU hYU, hY]; linarith
  obtain ⟨t, s, β, ht, hs, hβ1, hβ2, h85, hXb, hYb⟩ :=
    hbook ℓ hℓR hℓk γ hγ1 (by linarith) (restr G U) (cliqueFree_restr_red hred)
      (cliqueFree_restr_blue hblue) _ _ (disjoint_subtype hXY) (by linarith)
  rw [card_subtype_eq hXU] at hXb
  rw [card_subtype_eq hYU] at hYb
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  -- Lemma 9.3 (with `δ = 1/200`): `t ≥ 2k/3`
  have ht23 := h93 ℓ γ (1 / 200) hγ hγ1 hγ2 (by norm_num) (by linarith) le_rfl
    t s β #X ht.le hβ1 hβ2 h85 hXb hX6
  -- Lemma 9.5 (with `η = 0`)
  have h5 := h95 ℓ γ (1 / 200) 0 hγ le_rfl (by linarith) t s β _ #Y ht.le (by omega) hβ0 hβ2
    h85 hp (redDensity_le_one _ _) hY6
  have hΦ := lemma_10_2_numeric (θ := 1 / 10000) hk0 hγ1 hγ2 le_rfl ht23
  have hR' : (ramsey (k - t) ℓ : ℝ) ≤ (k - t + ℓ).choose ℓ := by
    exact_mod_cast ramsey_le_choose (k - t) ℓ
  have h1 := le_mul_of_one_le_left (Nat.cast_nonneg ((k - t + ℓ).choose ℓ)) (Real.one_le_exp hΦ)
  have := h1.trans h5
  linarith

end ExponentialRamsey
