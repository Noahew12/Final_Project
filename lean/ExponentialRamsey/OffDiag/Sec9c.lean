/-
# Section 9, part 3: Lemma 9.2

[paper: Lemma 9.2] Fix `γ₀ > 0`, let `k, ℓ` be sufficiently large with `γ₀ ≤ γ ≤ 1/10`, where
`γ = ℓ/(k+ℓ)`, let `δ = γ/20` and `η ≤ γ/15`. If `n ≥ e^{-δk} C(k+ℓ, ℓ)`, then every red-blue
colouring of `E(K_n)` with red density `1 - γ - η` contains a red `K_k` or a blue `K_ℓ`.

Formal version: for a set `U` of vertices of any colouring with no red `K_k` and no blue `K_ℓ`
inside `U`, if the red density inside `U` is at least `1 - γ - η`, then
`2|U| < e^{-δk} C(k+ℓ, ℓ)` (this is slightly stronger than the paper's statement).
-/
import ExponentialRamsey.OffDiag.Sec9b
import ExponentialRamsey.Prelim.LogBounds

namespace ExponentialRamsey

open Finset Real Filter

/-- The numerical inequality at the end of the proof of Lemma 9.2: the exponent `Φ` in
Lemma 9.5 is nonnegative when `t ≥ 2k/3`, `δ = γ/20`, `η ≤ γ/15` and `γ ≤ 1/10`. -/
theorem lemma_9_2_numeric {γ η θ k t : ℝ} (hk : 0 < k) (hγ0 : 0 < γ) (hγ : γ ≤ 1 / 10)
    (hη0 : 0 ≤ η) (hη : η ≤ γ / 15) (hθ : θ ≤ γ / 120) (ht : 2 * k / 3 ≤ t) (htk : t ≤ k) :
    0 ≤ -(γ / 20 * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - η) +
      t * Real.log ((1 - γ - η) / (1 - γ)) + γ * t ^ 2 / (2 * k) := by
  have hq0 : 0 < 1 - γ - η := by linarith
  have hγ1 : 0 < 1 - γ := by linarith
  have ht0 : 0 ≤ t := by linarith
  -- `log(1-γ-η) ≥ -(2/15)(1-γ)` (footnote 14)
  have h1 : -(2 / 15) * (1 - γ) ≤ Real.log (1 - γ - η) := by
    have h := Real.one_sub_inv_le_log_of_pos hq0
    have e : 1 - (1 - γ - η)⁻¹ = -((γ + η) / (1 - γ - η)) := by field_simp; ring
    have : (γ + η) / (1 - γ - η) ≤ 2 / 15 * (1 - γ) := by
      rw [div_le_iff₀ hq0]
      nlinarith [mul_le_mul (show (9 / 10 : ℝ) ≤ 1 - γ by linarith)
        (show (134 / 150 : ℝ) ≤ 1 - γ - η by linarith) (by norm_num) hγ1.le]
    linarith
  -- `log((1-γ-η)/(1-γ)) ≥ -γ/10`
  have h2 : -(γ / 10) ≤ Real.log ((1 - γ - η) / (1 - γ)) := by
    have h := Real.one_sub_inv_le_log_of_pos (div_pos hq0 hγ1)
    rw [inv_div] at h
    have : 1 - (1 - γ) / (1 - γ - η) = -(η / (1 - γ - η)) := by field_simp; ring
    have h3 : η / (1 - γ - η) ≤ γ / 10 := by
      rw [div_le_iff₀ hq0]; nlinarith
    linarith
  have h1' : γ * t / (1 - γ) * (-(2 / 15) * (1 - γ)) ≤ γ * t / (1 - γ) * Real.log (1 - γ - η) :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  have e1 : γ * t / (1 - γ) * (-(2 / 15) * (1 - γ)) = -(2 / 15) * γ * t := by field_simp
  have h2' : t * (-(γ / 10)) ≤ t * Real.log ((1 - γ - η) / (1 - γ)) :=
    mul_le_mul_of_nonneg_left h2 ht0
  -- `γ(t²/(2k) - 7t/30 - k/20) ≥ γ k/60`
  have hq : 0 ≤ (t - 2 * k / 3) * (t / 2 + k / 10) := mul_nonneg (by linarith) (by positivity)
  have e2 : γ * t ^ 2 / (2 * k) = γ * (t ^ 2 / 2) / k := by ring
  have h4 : γ * (7 * t * k / 30 + k ^ 2 / 15) / k ≤ γ * t ^ 2 / (2 * k) := by
    rw [e2]; apply div_le_div_of_nonneg_right _ hk.le; nlinarith
  have e3 : γ * (7 * t * k / 30 + k ^ 2 / 15) / k = γ * (7 * t / 30 + k / 15) := by
    field_simp
  nlinarith

/-- `6 < e^{-d} C(k+ℓ, ℓ)` for `3 ≤ ℓ ≤ k` and `d ≤ ℓ/20`. -/
theorem six_lt_exp_choose {k ℓ : ℕ} (hℓ : 3 ≤ ℓ) (hℓk : ℓ ≤ k) {d : ℝ} (hd : d ≤ ℓ / 20) :
    6 < exp (-d) * (k + ℓ).choose ℓ := by
  have hℓR : (3 : ℝ) ≤ ℓ := by exact_mod_cast hℓ
  have h1 := pow_le_choose_add k ℓ
  have h2 : (2 : ℝ) ^ ℓ ≤ (((k + ℓ : ℕ) : ℝ) / ℓ) ^ ℓ := by
    apply pow_le_pow_left₀ (by norm_num)
    rw [le_div_iff₀ (by linarith)]; push_cast
    have : (ℓ : ℝ) ≤ k := by exact_mod_cast hℓk
    linarith
  have h3 : exp (-(ℓ / 20 : ℝ)) * 2 ^ ℓ ≤ exp (-d) * (k + ℓ).choose ℓ :=
    mul_le_mul (Real.exp_le_exp.2 (by linarith)) (h2.trans h1) (by positivity) (by positivity)
  have h4 : exp (-(ℓ / 20 : ℝ)) * 2 ^ ℓ = exp (ℓ * (Real.log 2 - 1 / 20)) := by
    rw [mul_sub, Real.exp_sub, ← Real.log_rpow (by norm_num), Real.exp_log (by positivity),
      Real.rpow_natCast, Real.exp_neg]
    field_simp
  have h5 : 6 < exp (ℓ * (Real.log 2 - 1 / 20)) := by
    rw [← Real.exp_log (show (0 : ℝ) < 6 by norm_num)]
    apply Real.exp_lt_exp.2
    have hl2 := Real.log_two_gt_d9
    have hl6 : Real.log 6 < 1.8 := by
      rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
      have := log3_bounds.2; have := Real.log_two_lt_d9; linarith
    nlinarith
  linarith

/-- [paper: Lemma 9.2] -/
theorem lemma_9_2 {γ₀ : ℝ} (hγ₀ : 0 < γ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ∀ γ η : ℝ, γ = (ℓ : ℝ) / (k + ℓ) → γ₀ ≤ γ → γ ≤ 1 / 10 →
      0 ≤ η → η ≤ γ / 15 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        (1 - γ - η) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        2 * (#U : ℝ) < exp (-(γ / 20 * k)) * (k + ℓ).choose ℓ := by
  set γ₁ := min γ₀ (1 / 10) with hγ₁
  have hγ₁0 : 0 < γ₁ := by positivity
  have hγ₁1 : γ₁ ≤ γ₀ := min_le_left _ _
  have hγ₁2 : γ₁ ≤ 1 / 10 := min_le_right _ _
  have hθ : 0 < γ₁ / 120 := by positivity
  filter_upwards [book_algorithm.{0} hγ₁0, lemma_9_3 hγ₁0, lemma_9_5 hθ,
    eventually_ge_atTop 1,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (3 / γ₁)] with k hbook h93 h95 hk1 hk3
  intro ℓ γ η hγ hγ₀γ hγ10 hη0 hη V _ G _ U hred hblue hdens
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 < γ := lt_of_lt_of_le hγ₀ hγ₀γ
  have hγ₁γ : γ₁ ≤ γ := hγ₁1.trans hγ₀γ
  -- `γ k ≤ ℓ`, `γ₁ k ≤ ℓ`, `3 ≤ ℓ ≤ k`
  have hγk : γ * k ≤ ℓ := by
    rw [hγ, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
  have hℓR : γ₁ * k ≤ ℓ := le_trans (mul_le_mul_of_nonneg_right hγ₁γ hk0.le) hγk
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by
      have := mul_le_mul_of_nonneg_left hk3 hγ₁0.le
      rw [mul_div_cancel₀ _ hγ₁0.ne'] at this
      linarith
    exact_mod_cast this
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by
      rw [hγ, div_le_iff₀ (by positivity)] at hγ10; linarith
    exact_mod_cast this
  set C := ((k + ℓ).choose ℓ : ℝ) with hC
  by_contra hcon
  push Not at hcon
  have h6 : 6 < exp (-(γ / 20 * k)) * C :=
    six_lt_exp_choose hℓ3 hℓk (by rw [div_mul_eq_mul_div]; linarith)
  have hU3 : 3 < #U := by
    have : (3 : ℝ) < #U := by linarith
    exact_mod_cast this
  -- the partition `U = X ⊔ Y`
  obtain ⟨X, hXU, hXc, hXd⟩ := exists_partition (G := G) (U := U) (by omega) hdens
  set Y := U \ X with hY
  have hYU : Y ⊆ U := Finset.sdiff_subset
  have hXY : Disjoint X Y := Finset.disjoint_sdiff
  have hYc : #Y = #U - #U / 2 := by rw [hY, Finset.card_sdiff_of_subset hXU, hXc]
  have hX6 : exp (-(γ / 20 * k)) * C ≤ 6 * (#X : ℝ) := by
    have : 2 * #U ≤ 6 * #X := by omega
    have : (2 * #U : ℝ) ≤ 6 * #X := by exact_mod_cast this
    linarith
  have hY6 : exp (-(γ / 20 * k)) * C ≤ 6 * (#Y : ℝ) := by
    have : 2 * #U ≤ 6 * #Y := by omega
    have : (2 * #U : ℝ) ≤ 6 * #Y := by exact_mod_cast this
    linarith
  -- run the Book Algorithm on the colouring restricted to `U`
  have hp : 1 - γ - η ≤ redDensity (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) := by
    rw [redDensity_restr hXU hYU]; exact hXd
  obtain ⟨t, s, β, ht, hs, hβ1, hβ2, h85, hXb, hYb⟩ :=
    hbook ℓ hℓR hℓk γ hγ₁γ (by linarith) (restr G U) (cliqueFree_restr_red hred)
      (cliqueFree_restr_blue hblue) _ _ (disjoint_subtype hXY) (by linarith)
  rw [card_subtype_eq hXU] at hXb
  rw [card_subtype_eq hYU] at hYb
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  -- Lemma 9.3: `t ≥ 2k/3`
  have ht23 := h93 ℓ γ (γ / 20) hγ hγ₁γ (by linarith) (by positivity) le_rfl (by linarith)
    t s β #X ht.le hβ1 hβ2 h85 hXb hX6
  -- Lemma 9.5
  have h5 := h95 ℓ γ (γ / 20) η hγ hη0 (by linarith) t s β _ #Y ht.le (by omega) hβ0 hβ2 h85 hp
    (redDensity_le_one _ _) hY6
  -- the exponent is nonnegative
  have htk : (t : ℝ) ≤ k := by exact_mod_cast ht.le
  have hΦ := lemma_9_2_numeric (θ := γ₁ / 120) hk0 hγ0 hγ10 hη0 hη (by linarith) ht23 htk
  have hR := ramsey_le_choose (k - t) ℓ
  have hR' : (ramsey (k - t) ℓ : ℝ) ≤ (k - t + ℓ).choose ℓ := by exact_mod_cast hR
  have h1 : ((k - t + ℓ).choose ℓ : ℝ) ≤ exp (-(γ / 20 * k) - γ₁ / 120 * k +
      γ * t / (1 - γ) * Real.log (1 - γ - η) + t * Real.log ((1 - γ - η) / (1 - γ)) +
        γ * t ^ 2 / (2 * k)) * (k - t + ℓ).choose ℓ :=
    le_mul_of_one_le_left (Nat.cast_nonneg _) (Real.one_le_exp hΦ)
  have := h1.trans h5
  linarith

end ExponentialRamsey
