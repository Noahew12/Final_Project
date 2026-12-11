/-
# Section 13, part 2: Theorem 13.2 and its two applications

* [paper: Theorem 13.2] (with Observation 13.5), for a set `U` of vertices.
* The statements of [paper: Lemma 13.7] and [paper: Lemma 13.8] (purely numerical; proved in
  `NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`), with an explicit margin
  (`1/1000`, resp. `1/2000`) which absorbs the `o(1)` terms.
* `near_diag_A`: if `1/5 ≤ γ ≤ 2/5` and the red density in `U` is at least `1 - 41γ/40`, then
  `|U| ≤ e^{-k/50} C(k+ℓ, ℓ)` (Theorem 13.2 + Lemma 13.7 + Fact 13.6, as in case (a) of the
  proof of Theorem 13.9);
* `near_diag_B`: if `2/5 ≤ γ ≤ 9/19` and the red density in `U` is at least `1 - γ`, then
  `|U| ≤ e^{-k/80} C(k+ℓ, ℓ)` (Theorem 13.2 + Lemma 13.8 + Fact 13.6, case (a) of the proof
  of Theorem 13.1).
-/
import ExponentialRamsey.NearDiag.Sec13a

namespace ExponentialRamsey

open Finset Real Filter

theorem hE_nonneg {p : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ hE p := by
  unfold hE
  have a := Real.log_nonpos h0 h1
  have b := Real.log_nonpos (by linarith : 0 ≤ 1 - p) (by linarith : 1 - p ≤ 1)
  nlinarith [mul_nonneg h0 (neg_nonneg.2 a), mul_nonneg (by linarith : 0 ≤ 1 - p) (neg_nonneg.2 b)]

/-- [paper: Theorem 13.2] (combined with Observation 13.5). -/
theorem theorem_13_2 {μ₀ η : ℝ} (hμ₀ : 0 < μ₀) (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → ∀ μ ν : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 →
      1 / 2 ≤ ν → ν ≤ 1 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        ν * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        ∃ x y : ℝ, 0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ μ / (1 - μ) * x + η ∧
          Real.log #U ≤ k * (fstar ν (ℓ / k) x y + η) ∧
          Real.log #U ≤ k * (Gstar μ (ℓ / (k + ℓ)) x y + η) := by
  filter_upwards [lemma_13_3_4 hμ₀ hη, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) (Real.log 3) hη] with k h134 hk1 hlog3
  simp only [Real.rpow_zero, mul_one] at hlog3
  intro ℓ hℓ hℓk μ ν hμ hμ2 hν hν1 V _ G _ U hred hblue hdens
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hℓ0 : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
  have hμ0 : 0 < μ := lt_of_lt_of_le hμ₀ hμ
  rcases lt_or_ge #U 4 with hU4 | hU4
  · -- small `U`: take `x = y = 0`
    have hlogU : Real.log #U ≤ Real.log 3 := by
      rcases Nat.eq_zero_or_pos #U with h0 | h0
      · rw [h0]; simp; positivity
      · apply Real.log_le_log (by exact_mod_cast h0)
        have : #U ≤ 3 := by omega
        exact_mod_cast this
    refine ⟨0, 0, le_rfl, by norm_num, le_rfl, by
      have : 0 ≤ μ / (1 - μ) * 0 := by simp
      linarith, ?_, ?_⟩
    · have : 0 ≤ fstar ν (ℓ / k) 0 0 := by
        unfold fstar
        simp only [add_zero, zero_mul, zero_add, sub_zero]
        apply mul_nonneg (by positivity)
        apply hE_nonneg (by positivity)
        rw [div_le_one (by positivity)]; linarith
      nlinarith
    · have : 0 ≤ Gstar μ (ℓ / (k + ℓ)) 0 0 := by
        unfold Gstar
        simp only [zero_mul, add_zero]
        apply mul_nonneg
        · apply div_nonneg (by positivity)
          rw [sub_nonneg, div_le_one (by positivity)]; linarith
        · apply Real.log_nonneg; rw [le_div_iff₀ hμ0]; linarith
      nlinarith
  -- the partition and the Book Algorithm
  obtain ⟨X, hXU, hXc, hXd⟩ := exists_partition (G := G) (U := U) (by omega) hdens
  obtain ⟨Y, hY⟩ : ∃ Y, Y = U \ X := ⟨_, rfl⟩
  have hYU : Y ⊆ U := hY ▸ Finset.sdiff_subset
  have hXY : Disjoint X Y := hY ▸ Finset.disjoint_sdiff
  have hYc : #Y = #U - #U / 2 := by rw [hY, Finset.card_sdiff_of_subset hXU, hXc]
  have hnX : (#U : ℝ) ≤ 3 * #(X.subtype (· ∈ U)) := by
    rw [card_subtype_eq hXU]
    have : #U ≤ 3 * #X := by omega
    exact_mod_cast this
  have hnY : (#U : ℝ) ≤ 3 * #(Y.subtype (· ∈ U)) := by
    rw [card_subtype_eq hYU]
    have : #U ≤ 3 * #Y := by omega
    exact_mod_cast this
  have hp : ν ≤ redDensity (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) := by
    rw [redDensity_restr hXU hYU, hY]; exact hXd
  have hU0 : (0 : ℝ) < #U := by
    have : 0 < #U := by omega
    exact_mod_cast this
  obtain ⟨t, s, ht, hs, hG, hF⟩ := h134 ℓ hℓ hℓk μ ν hμ hμ2 hν hν1 (restr G U)
    (cliqueFree_restr_red hred) (cliqueFree_restr_blue hblue) _ _ (disjoint_subtype hXY) hp
    #U hU0 hnX hnY
  have htk : (t : ℝ) < k := by exact_mod_cast ht
  have hsR : (0 : ℝ) ≤ s := Nat.cast_nonneg _
  have htR : (0 : ℝ) ≤ t := Nat.cast_nonneg _
  refine ⟨t / k, s / k, by positivity, by rw [div_le_one hk0]; linarith, by positivity, ?_, ?_, ?_⟩
  · rw [div_le_iff₀ hk0] at *
    have e : (μ / (1 - μ) * (t / k) + η) * k = μ / (1 - μ) * t + η * k := by field_simp
    rw [e]; linarith
  · -- the `f*` bound
    have hkt : ((k - t + ℓ : ℕ) : ℝ) = k - t + ℓ := by
      rw [Nat.cast_add, Nat.cast_sub ht.le]
    have hC := log_choose_le (a := k - t + ℓ) (b := ℓ) (by omega)
    rw [hkt] at hC
    have e1 : (k : ℝ) - t + ℓ = k * (1 + ℓ / k - t / k) := by field_simp; ring
    have e2 : (ℓ : ℝ) / (k - t + ℓ) = ℓ / k / (1 + ℓ / k - t / k) := by
      rw [e1]; field_simp
    have e3 : ((s : ℝ) + t) * Real.log (1 / ν) = k * ((t / k + s / k) * Real.log (1 / ν)) := by
      have := hk0.ne'
      field_simp; ring
    unfold fstar
    rw [e2, e1] at hC
    rw [e3] at hF
    nlinarith
  · -- the `G*` bound
    have e1 : (ℓ : ℝ) / (k + ℓ) / (1 - ℓ / (k + ℓ)) = ℓ / k := by
      have h : (k : ℝ) + ℓ ≠ 0 := by positivity
      have h1 : (1 : ℝ) - ℓ / (k + ℓ) = k / (k + ℓ) := by field_simp; ring
      rw [h1, div_div_div_cancel_right₀ h]
    have e2 : (s : ℝ) * Real.log (μ * (s + t) / s) =
        k * (s / k * Real.log (μ * (t / k + s / k) / (s / k))) := by
      rcases hsR.lt_or_eq with hs0 | hs0
      · have : μ * (t / k + s / k) / (s / k) = μ * (s + t) / s := by field_simp; ring
        rw [this]; field_simp
      · rw [← hs0]; simp
    unfold Gstar
    rw [e1]
    rw [e2] at hG
    have e3 : (ℓ : ℝ) * Real.log (1 / μ) = k * (ℓ / k * Real.log (1 / μ)) := by
      have := hk0.ne'
      field_simp
    have e4 : (t : ℝ) * Real.log (1 / (1 - μ)) = k * (t / k * Real.log (1 / (1 - μ))) := by
      field_simp
    rw [e3, e4] at hG
    nlinarith

/-- [paper: Lemma 13.7] (with margin `1/1000`). Here `µ = γ`, `θ = γ/(1-γ)` and
`ν = 1 - γ - γ/40`. -/
def Lemma_13_7 : Prop :=
  ∀ γ x y : ℝ, 1 / 5 ≤ γ → γ ≤ 2 / 5 → 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 3 / 4 →
    min (fstar (1 - 41 / 40 * γ) (γ / (1 - γ)) x y) (Gstar γ γ x y) ≤
      hE γ / (1 - γ) - 1 / 50 - 1 / 1000

/-- [paper: Lemma 13.8] (with margin `1/2000`). Here `µ = 2/5`, `θ = γ/(1-γ)` and `ν = 1 - γ`. -/
def Lemma_13_8 : Prop :=
  ∀ γ x y : ℝ, 2 / 5 ≤ γ → γ ≤ 9 / 19 → 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 5 / 7 →
    min (fstar (1 - γ) (γ / (1 - γ)) x y) (Gstar (2 / 5) γ x y) ≤
      hE γ / (1 - γ) - 1 / 80 - 1 / 2000

/-- [paper: Fact 13.6] (the lower bound): `log C(k+ℓ, ℓ) ≥ (k+ℓ) h*(γ) - log(e² k ℓ)`. -/
theorem fact_13_6 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hℓk : ℓ ≤ k) :
    (k + ℓ) * hE ((ℓ : ℝ) / (k + ℓ)) - (2 + 2 * Real.log k) ≤ Real.log ((k + ℓ).choose ℓ) := by
  have h := fact_9_4_mul hk hℓ
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hℓR : (1 : ℝ) ≤ ℓ := by exact_mod_cast hℓ
  have hN : (0 : ℝ) < k + ℓ := by positivity
  have hγ0 : 0 < (ℓ : ℝ) / (k + ℓ) := by positivity
  have hγ1 : 0 < 1 - (ℓ : ℝ) / (k + ℓ) := by
    rw [sub_pos, div_lt_one hN]; linarith
  have hC : (0 : ℝ) < (k + ℓ).choose ℓ := by exact_mod_cast Nat.choose_pos (by omega)
  have hlog := Real.log_le_log (by norm_num) h
  rw [Real.log_one, Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) hC.ne',
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_exp, Real.log_pow, Real.log_pow] at hlog
  have hkℓ : (1 : ℝ) - ℓ / (k + ℓ) = k / (k + ℓ) := by field_simp; ring
  have e : ((k : ℝ) + ℓ) * hE ((ℓ : ℝ) / (k + ℓ)) =
      -(ℓ * Real.log ((ℓ : ℝ) / (k + ℓ))) - k * Real.log (1 - (ℓ : ℝ) / (k + ℓ)) := by
    unfold hE; rw [hkℓ]; field_simp
  have hlℓ : Real.log ℓ ≤ Real.log k :=
    Real.log_le_log (by positivity) (by exact_mod_cast hℓk)
  rw [e]
  push_cast at hlog
  linarith

/-- Theorem 13.2 + Lemma 13.7 + Fact 13.6 (case (a) of the proof of Theorem 13.9). -/
theorem near_diag_A (h137 : Lemma_13_7) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, 1 / 5 ≤ (ℓ : ℝ) / (k + ℓ) → (ℓ : ℝ) / (k + ℓ) ≤ 2 / 5 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        (1 - 41 / 40 * ((ℓ : ℝ) / (k + ℓ))) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        (#U : ℝ) ≤ exp (-(k / 50 : ℝ)) * (k + ℓ).choose ℓ := by
  have hη : (0 : ℝ) < 1 / 2000 := by norm_num
  filter_upwards [theorem_13_2 (μ₀ := 1 / 5) (by norm_num) (show (0 : ℝ) < 1 / 12000 by norm_num),
    eventually_ge_atTop 1,
    eventually_log_rpow_le (r := 0) (by norm_num) 2 (show (0 : ℝ) < 1 / 4000 by norm_num),
    eventually_rpow_le (r := 0) (by norm_num) 2 (show (0 : ℝ) < 1 / 4000 by norm_num)] with
    k h132 hk1 hlogk hconst
  simp only [Real.rpow_zero, mul_one] at hlogk hconst
  intro ℓ hγ1 hγ2 V _ G _ U hred hblue hdens
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) := ⟨_, rfl⟩
  rw [← hγ] at hγ1 hγ2 hdens
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  have hγℓ : γ * (k + ℓ) = ℓ := by rw [hγ]; field_simp
  have hℓ1 : (1 / 5 : ℝ) * k ≤ ℓ := by nlinarith
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by nlinarith
    exact_mod_cast this
  have hℓpos : 1 ≤ ℓ := by
    have : (1 : ℝ) ≤ ℓ := by nlinarith
    exact_mod_cast this
  obtain ⟨x, y, hx0, hx1, hy0, hy1, hF, hG⟩ :=
    h132 ℓ hℓ1 hℓk γ (1 - 41 / 40 * γ) hγ1 (by linarith) (by linarith) (by linarith) G U hred
      hblue hdens
  rw [← hγ] at hG
  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    rw [div_eq_div_iff hk0.ne' (by linarith)]
    linarith
  rw [hθ] at hF
  have hy34 : y ≤ 3 / 4 := by
    have : γ / (1 - γ) ≤ 2 / 3 := by rw [div_le_iff₀ (by linarith)]; linarith
    nlinarith
  have hmin := h137 γ x y hγ1 hγ2 hx0 hx1 hy0 hy34
  have hlogU : Real.log #U ≤ k * (hE γ / (1 - γ) - 1 / 50 - 1 / 1000 + 1 / 12000) := by
    rcases min_le_iff.1 hmin with h | h
    · nlinarith
    · nlinarith
  have h136 := fact_13_6 hk1 hℓpos hℓk
  rw [← hγ] at h136
  have hkT : (k : ℝ) * (hE γ / (1 - γ)) = (k + ℓ) * hE γ := by
    have h1 : (k : ℝ) / (1 - γ) = k + ℓ := by
      rw [div_eq_iff (by linarith)]; rw [hγ]; field_simp; ring
    calc (k : ℝ) * (hE γ / (1 - γ)) = (k / (1 - γ)) * hE γ := by ring
      _ = _ := by rw [h1]
  have hC : (0 : ℝ) < (k + ℓ).choose ℓ := by exact_mod_cast Nat.choose_pos (by omega)
  rcases Nat.eq_zero_or_pos #U with h0 | h0
  · rw [h0]; simp; positivity
  have hU0 : (0 : ℝ) < #U := by exact_mod_cast h0
  rw [← Real.exp_log hU0, ← Real.exp_log hC, ← Real.exp_add]
  apply Real.exp_le_exp.2
  nlinarith

/-- Theorem 13.2 + Lemma 13.8 + Fact 13.6 (case (a) of the proof of Theorem 13.1). -/
theorem near_diag_B (h138 : Lemma_13_8) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, 2 / 5 ≤ (ℓ : ℝ) / (k + ℓ) → (ℓ : ℝ) / (k + ℓ) ≤ 9 / 19 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        (1 - (ℓ : ℝ) / (k + ℓ)) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        (#U : ℝ) ≤ exp (-(k / 80 : ℝ)) * (k + ℓ).choose ℓ := by
  filter_upwards [theorem_13_2 (μ₀ := 1 / 5) (by norm_num) (show (0 : ℝ) < 1 / 24000 by norm_num),
    eventually_ge_atTop 1,
    eventually_log_rpow_le (r := 0) (by norm_num) 2 (show (0 : ℝ) < 1 / 8000 by norm_num),
    eventually_rpow_le (r := 0) (by norm_num) 2 (show (0 : ℝ) < 1 / 8000 by norm_num)] with
    k h132 hk1 hlogk hconst
  simp only [Real.rpow_zero, mul_one] at hlogk hconst
  intro ℓ hγ1 hγ2 V _ G _ U hred hblue hdens
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) := ⟨_, rfl⟩
  rw [← hγ] at hγ1 hγ2 hdens
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  have hγℓ : γ * (k + ℓ) = ℓ := by rw [hγ]; field_simp
  have hℓ1 : (1 / 5 : ℝ) * k ≤ ℓ := by nlinarith
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by nlinarith
    exact_mod_cast this
  have hℓpos : 1 ≤ ℓ := by
    have : (1 : ℝ) ≤ ℓ := by nlinarith
    exact_mod_cast this
  obtain ⟨x, y, hx0, hx1, hy0, hy1, hF, hG⟩ :=
    h132 ℓ hℓ1 hℓk (2 / 5) (1 - γ) (by norm_num) (by norm_num) (by linarith) (by linarith) G U
      hred hblue hdens
  rw [← hγ] at hG
  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    rw [div_eq_div_iff hk0.ne' (by linarith)]
    linarith
  rw [hθ] at hF
  have hy57 : y ≤ 5 / 7 := by norm_num at hy1; nlinarith
  have hmin := h138 γ x y hγ1 hγ2 hx0 hx1 hy0 hy57
  have hlogU : Real.log #U ≤ k * (hE γ / (1 - γ) - 1 / 80 - 1 / 2000 + 1 / 24000) := by
    rcases min_le_iff.1 hmin with h | h
    · nlinarith
    · nlinarith
  have h136 := fact_13_6 hk1 hℓpos hℓk
  rw [← hγ] at h136
  have hkT : (k : ℝ) * (hE γ / (1 - γ)) = (k + ℓ) * hE γ := by
    have h1 : (k : ℝ) / (1 - γ) = k + ℓ := by
      rw [div_eq_iff (by linarith)]; rw [hγ]; field_simp; ring
    calc (k : ℝ) * (hE γ / (1 - γ)) = (k / (1 - γ)) * hE γ := by ring
      _ = _ := by rw [h1]
  have hC : (0 : ℝ) < (k + ℓ).choose ℓ := by exact_mod_cast Nat.choose_pos (by omega)
  rcases Nat.eq_zero_or_pos #U with h0 | h0
  · rw [h0]; simp; positivity
  have hU0 : (0 : ℝ) < #U := by exact_mod_cast h0
  rw [← Real.exp_log hU0, ← Real.exp_log hC, ← Real.exp_add]
  apply Real.exp_le_exp.2
  nlinarith

end ExponentialRamsey
