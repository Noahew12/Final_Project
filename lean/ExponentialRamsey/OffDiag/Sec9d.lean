/-
# Section 9, part 4: Theorem 9.1

[paper: Theorem 9.1] Fix `γ₀ > 0`, and let `k, ℓ` be sufficiently large with
`γ₀ ≤ γ ≤ 1/10`, where `γ = ℓ/(k+ℓ)`. Then `R(k, ℓ) ≤ e^{-δk} C(k+ℓ, ℓ)` with `δ = γ/20`.

The proof takes a maximal sequence of blue "Erdős–Szekeres" steps `x_1, …, x_m` with
`|N_B(x_1) ∩ ⋯ ∩ N_B(x_m)| ≥ n (1+ξ)^m ∏_{i<m} (ℓ-i)/(k+ℓ-i)` (52), `ξ = 1/16`, and then either
applies the Erdős–Szekeres bound (if `γ' ≤ γ²`) or Lemma 9.2 (if `γ' ≥ γ²`) inside the common
blue neighbourhood `U`, where `γ' = (ℓ-m)/(k+ℓ-m)`. We write the threshold in (52) as
`n (1+ξ)^m C(k+ℓ-m, ℓ-m)/C(k+ℓ, ℓ)` (`esThr`), which is the same number.
-/
import ExponentialRamsey.OffDiag.Sec9c

namespace ExponentialRamsey

open Finset Real Filter

/-- The threshold `n r^m C(k+ℓ-m, ℓ-m)/C(k+ℓ, ℓ)` (that is, `n r^m ∏_{i<m} (ℓ-i)/(k+ℓ-i)`). -/
noncomputable def esThr (r : ℝ) (n k ℓ m : ℕ) : ℝ :=
  n * r ^ m * ((k + (ℓ - m)).choose (ℓ - m) : ℝ) / (k + ℓ).choose ℓ

theorem esThr_zero (r : ℝ) (n k ℓ : ℕ) : esThr r n k ℓ 0 = n := by
  have : (0 : ℝ) < (k + ℓ).choose ℓ := by exact_mod_cast Nat.choose_pos (by omega)
  unfold esThr; field_simp; simp

theorem esThr_succ (r : ℝ) (n k ℓ m : ℕ) (hm : m < ℓ) :
    esThr r n k ℓ (m + 1) = esThr r n k ℓ m * r * ((ℓ - m : ℕ) / (k + (ℓ - m) : ℕ)) := by
  have h := choose_blue_step k ℓ m hm
  have hpos : (0 : ℝ) < (k + (ℓ - m) : ℕ) := by
    have : 0 < k + (ℓ - m) := by omega
    exact_mod_cast this
  have h' : ((k + (ℓ - (m + 1))).choose (ℓ - (m + 1)) : ℝ) =
      ((k + (ℓ - m)).choose (ℓ - m) : ℝ) * (ℓ - m : ℕ) / (k + (ℓ - m) : ℕ) := by
    rw [eq_div_iff hpos.ne', h]
  unfold esThr
  rw [h', pow_succ]
  ring

/-- `(17/16)^j ≥ e^{j/17}`. -/
theorem exp_le_pow_17_16 (j : ℕ) : exp ((j : ℝ) / 17) ≤ (17 / 16 : ℝ) ^ j := by
  have h : 1 / 17 ≤ Real.log (17 / 16) := by
    have := Real.one_sub_inv_le_log_of_pos (show (0 : ℝ) < 17 / 16 by norm_num)
    norm_num at this ⊢; linarith
  rw [← Real.exp_log (show (0 : ℝ) < (17 / 16) ^ j by positivity), Real.log_pow]
  apply Real.exp_le_exp.2
  have : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  nlinarith

/-- `γ' ≤ γ` and `γ - γ' ≤ m/k`, where `γ = ℓ/(k+ℓ)` and `γ' = (ℓ-m)/(k+ℓ-m)`. -/
theorem gamma_prime_le {k ℓ m : ℝ} (hk : 0 < k) (hm0 : 0 ≤ m) (hmℓ : m ≤ ℓ) :
    (ℓ - m) / (k + (ℓ - m)) ≤ ℓ / (k + ℓ) ∧ (ℓ / (k + ℓ) - (ℓ - m) / (k + (ℓ - m))) * k ≤ m := by
  have h1 : 0 < k + (ℓ - m) := by linarith
  have h2 : 0 < k + ℓ := by linarith
  constructor
  · rw [div_le_div_iff₀ h1 h2]; nlinarith
  · have e : ℓ / (k + ℓ) - (ℓ - m) / (k + (ℓ - m)) = m * k / ((k + ℓ) * (k + (ℓ - m))) := by
      field_simp; ring
    rw [e, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    have : k * k ≤ (k + ℓ) * (k + (ℓ - m)) := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left this (mul_nonneg hm0 hk.le)]

/-- If `γ' ≤ γ²` then `m ≥ γ k` (since `ℓ - m ≤ γ ℓ` and `(1-γ)ℓ = γk`). -/
theorem m_ge_of_gamma_prime {k ℓ m : ℝ} (hk : 0 < k) (hm0 : 0 ≤ m) (hmℓ : m ≤ ℓ)
    (h : (ℓ - m) / (k + (ℓ - m)) ≤ (ℓ / (k + ℓ)) ^ 2) : ℓ / (k + ℓ) * k ≤ m := by
  have h1 : 0 < k + (ℓ - m) := by linarith
  have h2 : 0 < k + ℓ := by linarith
  rw [div_le_iff₀ h1] at h
  have h3 : (ℓ / (k + ℓ)) ^ 2 * (k + (ℓ - m)) ≤ (ℓ / (k + ℓ)) ^ 2 * (k + ℓ) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have e1 : (ℓ / (k + ℓ)) ^ 2 * (k + ℓ) = ℓ / (k + ℓ) * ℓ := by field_simp
  have e2 : ℓ / (k + ℓ) * k = ℓ - ℓ / (k + ℓ) * ℓ := by field_simp; ring
  linarith

theorem two_n_lt_of {n C γ k : ℝ} (hC : 0 < C) (h : 2 * n * exp (γ / 20 * k) < C) :
    2 * n < exp (-(γ / 20 * k)) * C := by
  rw [Real.exp_neg, ← div_eq_inv_mul, lt_div_iff₀ (exp_pos _)]; linarith

/-- Theorem 9.1, case `γ' ≤ γ²`. -/
theorem thm91_case1 {n C C' u γ k : ℝ} {m : ℕ} (hC : 0 < C) (hC' : 0 < C') (hn : 0 ≤ n)
    (hthr : n * (17 / 16) ^ m * C' ≤ u * C) (hu : u < C') (hm : γ * k ≤ m)
    (hγk : 800 ≤ γ * k) : 2 * n < exp (-(γ / 20 * k)) * C := by
  have h1 : n * (17 / 16) ^ m < C := by
    have : n * (17 / 16) ^ m * C' < C * C' := by
      calc n * (17 / 16) ^ m * C' ≤ u * C := hthr
        _ < C' * C := mul_lt_mul_of_pos_right hu hC
        _ = C * C' := by ring
    exact lt_of_mul_lt_mul_right this hC'.le
  have h2 : 2 * exp (γ / 20 * k) ≤ (17 / 16) ^ m := by
    have : 2 * exp (γ / 20 * k) ≤ exp ((m : ℝ) / 17) := by
      rw [← Real.exp_log (show (0 : ℝ) < 2 by norm_num), ← Real.exp_add]
      apply Real.exp_le_exp.2
      have := Real.log_two_lt_d9
      nlinarith
    linarith [exp_le_pow_17_16 m]
  apply two_n_lt_of hC
  nlinarith [exp_pos (γ / 20 * k)]

/-- Theorem 9.1, case `γ' > γ²` and `|U| < 256`. -/
theorem thm91_case2a {n C C' u γ k : ℝ} {m ℓ' ℓ : ℕ} (hC : 0 < C) (hn : 0 ≤ n)
    (hℓ : ℓ = m + ℓ') (h1 : (17 / 16 : ℝ) ^ ℓ' ≤ C') (hthr : n * (17 / 16) ^ m * C' ≤ u * C)
    (hu : u < 256) (hγkℓ : γ * k ≤ ℓ) (hℓ800 : (800 : ℝ) ≤ ℓ) :
    2 * n < exp (-(γ / 20 * k)) * C := by
  have h2 : (17 / 16 : ℝ) ^ ℓ ≤ (17 / 16) ^ m * C' := by
    rw [hℓ, pow_add]
    exact mul_le_mul_of_nonneg_left h1 (by positivity)
  have h3 : 512 * exp (γ / 20 * k) ≤ (17 / 16 : ℝ) ^ ℓ := by
    have h := exp_le_pow_17_16 ℓ
    have : 512 * exp (γ / 20 * k) ≤ exp ((ℓ : ℝ) / 17) := by
      rw [show (512 : ℝ) = 2 ^ 9 by norm_num, ← Real.exp_log (show (0 : ℝ) < 2 ^ 9 by norm_num),
        ← Real.exp_add, Real.log_pow]
      apply Real.exp_le_exp.2
      have := Real.log_two_lt_d9
      push_cast
      nlinarith
    linarith
  have h4 : n * (512 * exp (γ / 20 * k)) < 256 * C := by
    calc n * (512 * exp (γ / 20 * k)) ≤ n * ((17 / 16) ^ m * C') :=
          mul_le_mul_of_nonneg_left (h3.trans h2) hn
      _ = n * (17 / 16) ^ m * C' := by ring
      _ ≤ u * C := hthr
      _ < 256 * C := mul_lt_mul_of_pos_right hu hC
  apply two_n_lt_of hC
  nlinarith

/-- Theorem 9.1, case `γ' > γ²`, after applying Lemma 9.2 inside `U`. -/
theorem thm91_case2b {n C C' u γ γ' k : ℝ} {m : ℕ} (hC : 0 < C) (hC' : 0 < C') (hn : 0 ≤ n)
    (hthr : n * (17 / 16) ^ m * C' ≤ u * C) (h92 : 2 * u < exp (-(γ' / 20 * k)) * C')
    (hγγ' : (γ - γ') * k ≤ m) : 2 * n < exp (-(γ / 20 * k)) * C := by
  have h1 : 2 * n * (17 / 16) ^ m < exp (-(γ' / 20 * k)) * C := by
    have : 2 * n * (17 / 16) ^ m * C' < exp (-(γ' / 20 * k)) * C * C' := by
      calc 2 * n * (17 / 16) ^ m * C' ≤ 2 * u * C := by linarith
        _ < exp (-(γ' / 20 * k)) * C' * C := mul_lt_mul_of_pos_right h92 hC
        _ = exp (-(γ' / 20 * k)) * C * C' := by ring
    exact lt_of_mul_lt_mul_right this hC'.le
  have h2 : exp ((γ - γ') * k / 20) ≤ (17 / 16 : ℝ) ^ m := by
    refine le_trans (Real.exp_le_exp.2 ?_) (exp_le_pow_17_16 m)
    have : (0 : ℝ) ≤ m := Nat.cast_nonneg _
    linarith
  have e : exp (-(γ' / 20 * k)) = exp (-(γ / 20 * k)) * exp ((γ - γ') * k / 20) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e] at h1
  have h4 : 2 * n * exp ((γ - γ') * k / 20) < exp (-(γ / 20 * k)) * C *
      exp ((γ - γ') * k / 20) := by
    calc 2 * n * exp ((γ - γ') * k / 20) ≤ 2 * n * (17 / 16) ^ m :=
          mul_le_mul_of_nonneg_left h2 (by positivity)
      _ < _ := by linarith
  exact lt_of_mul_lt_mul_right h4 (exp_pos _).le

/-- The blue degrees in `U` sum to at most `(16γ'/15)|U|(|U|-1)` when each is below
`T (17/16) γ'` with `T ≤ |U|` and `|U| ≥ 256`. -/
theorem blue_sum_bound {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {U : Finset V} {T γ' : ℝ} (hdeg : ∀ y ∈ U, (#(redNbhd Gᶜ y U) : ℝ) < T * (17 / 16) * γ')
    (hT : T ≤ #U) (hU : 256 ≤ (#U : ℝ)) (hγ' : 0 < γ') :
    ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) ≤ 16 * γ' / 15 * (#U * (#U - 1)) := by
  have h1 : ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) ≤ ∑ u ∈ U, T * (17 / 16) * γ' :=
    Finset.sum_le_sum fun u hu => (hdeg u hu).le
  rw [Finset.sum_const, nsmul_eq_mul] at h1
  have hU0 : (0 : ℝ) ≤ #U := by linarith
  have h2 : (#U : ℝ) * (T * (17 / 16) * γ') ≤ #U * (#U * (17 / 16) * γ') := by
    apply mul_le_mul_of_nonneg_left _ hU0
    apply mul_le_mul_of_nonneg_right _ hγ'.le
    linarith
  have h3 : (#U : ℝ) * (#U * (17 / 16) * γ') ≤ 16 * γ' / 15 * (#U * (#U - 1)) := by
    have : (#U : ℝ) * (17 / 16) ≤ 16 / 15 * (#U - 1) := by linarith
    nlinarith [mul_le_mul_of_nonneg_left this (mul_nonneg hU0 hγ'.le)]
  linarith

/-- [paper: Theorem 9.1] -/
theorem theorem_9_1 {γ₀ : ℝ} (hγ₀ : 0 < γ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ : ℝ) / (k + ℓ) → (ℓ : ℝ) / (k + ℓ) ≤ 1 / 10 →
      (ramsey k ℓ : ℝ) ≤ exp (-((ℓ : ℝ) / (k + ℓ) / 20 * k)) * (k + ℓ).choose ℓ := by
  set γ₁ := min γ₀ (1 / 10) with hγ₁
  have hγ₁0 : 0 < γ₁ := by positivity
  have hγ₁1 : γ₁ ≤ γ₀ := min_le_left _ _
  have hγ₁2 : γ₁ ≤ 1 / 10 := min_le_right _ _
  filter_upwards [lemma_9_2 (γ₀ := γ₁ ^ 2) (by positivity), eventually_ge_atTop 1,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (800 / γ₁)] with k h92 hk1 hk800
  intro ℓ hγ₀γ hγ10
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) := ⟨_, rfl⟩
  rw [← hγ] at hγ₀γ hγ10 ⊢
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 < γ := lt_of_lt_of_le hγ₀ hγ₀γ
  have hγ₁γ : γ₁ ≤ γ := hγ₁1.trans hγ₀γ
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  have hγk : γ * k = (1 - γ) * ℓ := by rw [hγ]; field_simp; ring
  have hγℓ : γ * (k + ℓ) = ℓ := by rw [hγ]; field_simp
  have hγk800 : 800 ≤ γ * k := by
    have := mul_le_mul_of_nonneg_left hk800 hγ₁0.le
    rw [mul_div_cancel₀ _ hγ₁0.ne'] at this
    nlinarith
  have hγkℓ : γ * k ≤ ℓ := by nlinarith
  have hℓ800 : (800 : ℝ) ≤ ℓ := by linarith
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by nlinarith
    exact_mod_cast this
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  obtain ⟨B, hB⟩ : ∃ B : ℝ, B = exp (-(γ / 20 * k)) * C := ⟨_, rfl⟩
  rw [← hB]
  have hB6 : 6 < B := by
    rw [hB, hC]; exact six_lt_exp_choose hℓ3 hℓk (by rw [div_mul_eq_mul_div]; linarith)
  by_contra hcon
  push Not at hcon
  -- a colouring of `K_n`, `n = R(k, ℓ) - 1`, with no red `K_k` and no blue `K_ℓ`
  obtain ⟨N, hN⟩ : ∃ N, N = ramsey k ℓ := ⟨_, rfl⟩
  rw [← hN] at hcon
  have hN1 : 1 ≤ N := by
    have : (1 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  obtain ⟨n, hn⟩ : ∃ n, n = N - 1 := ⟨_, rfl⟩
  have hnR : (n : ℝ) = N - 1 := by rw [hn, Nat.cast_sub hN1]; simp
  have hBn : B ≤ 2 * n := by rw [hnR]; linarith
  have hnot : ¬ RamseyProp n k ℓ := lt_ramsey_iff.1 (by rw [← hN]; omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  classical
  -- the maximal sequence of blue steps
  let P : ℕ → Prop := fun m => ∃ S : Finset (Fin n), #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
    esThr (17 / 16) n k ℓ m ≤ #(blueCore G S)
  have hP0 : P 0 := ⟨∅, by simp, by simp, by
    rw [esThr_zero, blueCore_empty, Finset.card_univ, Fintype.card_fin]⟩
  obtain ⟨m, hm⟩ : ∃ m, m = Nat.findGreatest P ℓ := ⟨_, rfl⟩
  have hPm : P m := hm ▸ Nat.findGreatest_spec (Nat.zero_le _) hP0
  have hmℓ : m ≤ ℓ := hm ▸ Nat.findGreatest_le ℓ
  have hmax : ∀ j, m < j → j ≤ ℓ → ¬ P j := fun j h1 h2 =>
    Nat.findGreatest_is_greatest (hm ▸ h1) h2
  obtain ⟨S, hSc, hSb, hthr⟩ := hPm
  obtain ⟨U, hU⟩ : ∃ U, U = blueCore G S := ⟨_, rfl⟩
  rw [← hU] at hthr
  have hmlt : m < ℓ := by
    rcases lt_or_eq_of_le hmℓ with h | h
    · exact h
    · exfalso; exact hG2 S ⟨hSb, by rw [hSc, h]⟩
  have hredU : ¬ HasClique G k U := fun h =>
    hasClique_iff_not_cliqueFree.1 (h.mono_set (Finset.subset_univ _)) hG1
  have hblueU : ¬ HasClique Gᶜ (ℓ - m) U := by
    intro h
    have := hasClique_of_blueCore hSb (hU ▸ h)
    rw [hSc, Nat.add_sub_cancel' hmℓ] at this
    exact hasClique_iff_not_cliqueFree.1 this hG2
  -- maximality: every `y ∈ U` has fewer than `esThr (m+1)` blue neighbours in `U`
  have hdeg : ∀ y ∈ U, (#(redNbhd Gᶜ y U) : ℝ) < esThr (17 / 16) n k ℓ (m + 1) := by
    intro y hy
    by_contra hge
    push Not at hge
    apply hmax (m + 1) (by omega) (by omega)
    refine ⟨insert y S, ?_, isClique_insert_blueCore hSb (hU ▸ hy), ?_⟩
    · rw [Finset.card_insert_of_notMem (not_mem_of_mem_blueCore (hU ▸ hy)), hSc]
    · rw [blueCore_insert (hU ▸ hy), ← hU]; exact hge
  -- the parameters `ℓ' = ℓ - m`, `γ' = ℓ'/(k+ℓ')`
  obtain ⟨ℓ', hℓ'⟩ : ∃ ℓ', ℓ' = ℓ - m := ⟨_, rfl⟩
  rw [← hℓ'] at hblueU
  have hℓ'1 : 1 ≤ ℓ' := by omega
  have hℓ'R : (ℓ' : ℝ) = ℓ - m := by rw [hℓ', Nat.cast_sub hmℓ]
  have hmR : (m : ℝ) ≤ ℓ := by exact_mod_cast hmℓ
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  obtain ⟨γ', hγ'⟩ : ∃ γ' : ℝ, γ' = (ℓ' : ℝ) / (k + ℓ') := ⟨_, rfl⟩
  have hkℓ'0 : (0 : ℝ) < k + ℓ' := by positivity
  have hγ'0 : 0 < γ' := by
    rw [hγ']; have : (1 : ℝ) ≤ ℓ' := by exact_mod_cast hℓ'1
    positivity
  obtain ⟨hγ'γ, hγγ'⟩ := gamma_prime_le hk0 hm0 hmR
  rw [← hℓ'R, ← hγ', ← hγ] at hγ'γ hγγ'
  obtain ⟨C', hC'⟩ : ∃ C' : ℝ, C' = ((k + ℓ').choose ℓ' : ℝ) := ⟨_, rfl⟩
  have hC'0 : 0 < C' := by rw [hC']; exact_mod_cast Nat.choose_pos (by omega)
  have hthrm : esThr (17 / 16) n k ℓ m = n * (17 / 16) ^ m * C' / C := by
    unfold esThr; rw [← hℓ', hC', hC]
  have hthr1 : esThr (17 / 16) n k ℓ (m + 1) = esThr (17 / 16) n k ℓ m * (17 / 16) * γ' := by
    rw [esThr_succ _ _ _ _ _ hmlt, ← hℓ', hγ']; push_cast; ring
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hUthr : (n : ℝ) * (17 / 16) ^ m * C' ≤ #U * C := by
    rw [hthrm, div_le_iff₀ hC0] at hthr; exact hthr
  have hfin : 2 * (n : ℝ) < B := by
    rw [hB]
    rcases le_or_gt γ' (γ ^ 2) with hcase | hcase
    · -- Case `γ' ≤ γ²`: the Erdős–Szekeres bound inside `U`
      have hUC : (#U : ℝ) < C' := by
        by_contra h
        push Not at h
        have h' : (k + ℓ').choose ℓ' ≤ #U := by rw [hC'] at h; exact_mod_cast h
        rcases hasClique_of_choose_le G k ℓ' U h' with h1 | h1
        · exact hredU h1
        · exact hblueU h1
      have hmγk : γ * k ≤ m := by
        have := m_ge_of_gamma_prime hk0 hm0 hmR
        rw [← hℓ'R, ← hγ', ← hγ] at this
        exact this hcase
      exact thm91_case1 hC0 hC'0 hn0 hUthr hUC hmγk hγk800
    · rcases lt_or_ge (#U : ℝ) 256 with hU256 | hU256
      · -- `U` is small
        have h1 : (17 / 16 : ℝ) ^ ℓ' ≤ C' := by
          have h := pow_le_choose_add k ℓ'
          have h10 : (17 / 16 : ℝ) ≤ ((k + ℓ' : ℕ) : ℝ) / ℓ' := by
            have : γ' ≤ 1 / 10 := hγ'γ.trans hγ10
            rw [hγ', div_le_iff₀ hkℓ'0] at this
            have hℓ'0 : (0 : ℝ) < ℓ' := by exact_mod_cast hℓ'1
            rw [le_div_iff₀ hℓ'0]; push_cast; linarith
          rw [hC']
          exact (pow_le_pow_left₀ (by norm_num) h10 ℓ').trans h
        exact thm91_case2a hC0 hn0 (by omega) h1 hUthr hU256 hγkℓ hℓ800
      · -- apply Lemma 9.2 inside `U`, with `η = γ'/15`
        have hblue := blue_sum_bound (G := G) (U := U) (T := esThr (17 / 16) n k ℓ m)
          (fun y hy => by rw [← hthr1]; exact hdeg y hy) hthr hU256 hγ'0
        have hdens := red_sum_of_blue_sum hblue
        have hγ'2 : γ₁ ^ 2 ≤ γ' := by
          have : γ₁ ^ 2 ≤ γ ^ 2 := pow_le_pow_left₀ hγ₁0.le hγ₁γ 2
          linarith
        have h92' := h92 ℓ' γ' (γ' / 15) hγ' hγ'2 (hγ'γ.trans hγ10) (by positivity) le_rfl G U
          hredU hblueU (by rw [show 1 - γ' - γ' / 15 = 1 - 16 * γ' / 15 by ring]; exact hdens)
        rw [← hC'] at h92'
        exact thm91_case2b hC0 hC'0 hn0 hUthr h92' hγγ'
  linarith

end ExponentialRamsey
