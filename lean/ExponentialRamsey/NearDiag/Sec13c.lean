/-
# Section 13, part 3: blue steps and Theorem 13.9

* `blue_steps`: the existence of the sequence `x_1, …, x_m` in the proofs of Theorems 13.9, 13.1
  (and, applied to the complementary colouring, Theorem 14.1): a blue clique `S` of size `m`
  with `|N_B(S)| ≥ n r^m ∏_{i<m} (ℓ-i)/(k+ℓ-i) - m` (70)/(71) such that either
  (a) `m < ℓ - ℓ₀` and the blue density in `U = N_B(S)` is at most `r γ'`, or (b) `m = ℓ - ℓ₀`.
* [paper: Theorem 13.9] `R(k, ℓ) ≤ e^{-ℓ/50 + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ 2k/3`
  (assuming Lemma 13.7).
-/
import ExponentialRamsey.NearDiag.Sec13b

namespace ExponentialRamsey

open Finset Real Filter

/-- The sequence of blue Erdős–Szekeres steps. -/
theorem blue_steps {n k ℓ ℓ₀ : ℕ} {r : ℝ} (hℓ₀ : ℓ₀ ≤ ℓ) (hr0 : 0 ≤ r)
    (hr : ∀ m, m < ℓ - ℓ₀ → r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) ≤ 1)
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    ∃ m : ℕ, ∃ S : Finset (Fin n), m ≤ ℓ - ℓ₀ ∧ #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
      esThr r n k ℓ m - m ≤ #(blueCore G S) ∧
      (m = ℓ - ℓ₀ ∨ (m < ℓ - ℓ₀ ∧ ∑ u ∈ blueCore G S, (#(redNbhd Gᶜ u (blueCore G S)) : ℝ) ≤
        r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) *
          (#(blueCore G S) * (#(blueCore G S) - 1)))) := by
  classical
  let P : ℕ → Prop := fun m => ∃ S : Finset (Fin n), #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
    esThr r n k ℓ m - m ≤ #(blueCore G S)
  have hP0 : P 0 := ⟨∅, by simp, by simp, by
    rw [esThr_zero, blueCore_empty, Finset.card_univ, Fintype.card_fin]; simp⟩
  obtain ⟨m, hm⟩ : ∃ m, m = Nat.findGreatest P (ℓ - ℓ₀) := ⟨_, rfl⟩
  have hPm : P m := hm ▸ Nat.findGreatest_spec (Nat.zero_le _) hP0
  have hmℓ : m ≤ ℓ - ℓ₀ := hm ▸ Nat.findGreatest_le _
  have hmax : ∀ j, m < j → j ≤ ℓ - ℓ₀ → ¬ P j := fun j h1 h2 =>
    Nat.findGreatest_is_greatest (hm ▸ h1) h2
  obtain ⟨S, hSc, hSb, hthr⟩ := hPm
  refine ⟨m, S, hmℓ, hSc, hSb, hthr, ?_⟩
  rcases eq_or_lt_of_le hmℓ with h | h
  · exact Or.inl h
  refine Or.inr ⟨h, ?_⟩
  by_contra hcase
  push Not at hcase
  obtain ⟨y, hy, hydeg⟩ := exists_blue_deg hcase
  have hg1 := hr m h
  have hg0 : 0 ≤ r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) := by positivity
  apply hmax (m + 1) (by omega) (by omega)
  refine ⟨insert y S, ?_, isClique_insert_blueCore hSb hy, ?_⟩
  · rw [Finset.card_insert_of_notMem (not_mem_of_mem_blueCore hy), hSc]
  · rw [blueCore_insert hy, esThr_succ _ _ _ _ _ (by omega), mul_assoc]
    push_cast
    exact thr_step hthr hydeg hg0 hg1 (Nat.cast_nonneg _)

/-- `C(k+ℓ, ℓ) ≥ e^{ℓ/2}` when `ℓ ≤ k`. -/
theorem exp_half_le_choose {k ℓ : ℕ} (h : ℓ ≤ k) : exp ((ℓ : ℝ) / 2) ≤ (k + ℓ).choose ℓ := by
  rcases Nat.eq_zero_or_pos ℓ with h0 | h0
  · subst h0; simp
  have hℓ : (0 : ℝ) < ℓ := by exact_mod_cast h0
  have hkℓ : (ℓ : ℝ) ≤ k := by exact_mod_cast h
  have h2 : exp (1 / 2) ≤ ((k + ℓ : ℕ) : ℝ) / ℓ := by
    have := Real.exp_bound_div_one_sub_of_interval (show (0 : ℝ) ≤ 1 / 2 by norm_num)
      (by norm_num)
    rw [le_div_iff₀ hℓ]; push_cast
    norm_num at this; nlinarith
  calc exp ((ℓ : ℝ) / 2) = exp (1 / 2) ^ ℓ := by rw [← Real.exp_nat_mul]; ring_nf
    _ ≤ (((k + ℓ : ℕ) : ℝ) / ℓ) ^ ℓ := pow_le_pow_left₀ (exp_pos _).le h2 ℓ
    _ ≤ _ := pow_le_choose_add k ℓ

/-- `(41/40)^j ≥ e^{j/50}` (i.e. `1 + ξ ≥ e^{1/50}` for `ξ = 1/40`). -/
theorem exp_le_pow_41_40 (j : ℕ) : exp ((j : ℝ) / 50) ≤ (41 / 40 : ℝ) ^ j := by
  have h : 1 / 41 ≤ Real.log (41 / 40) := by
    have := Real.one_sub_inv_le_log_of_pos (show (0 : ℝ) < 41 / 40 by norm_num)
    norm_num at this ⊢; linarith
  rw [← Real.exp_log (show (0 : ℝ) < (41 / 40) ^ j by positivity), Real.log_pow]
  apply Real.exp_le_exp.2
  have : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  nlinarith

/-- `2(j+1) e^{k/50} ≤ e^{k/8 - 1/2}` for `j ≤ k` and `k` large. -/
theorem eventually_big2 :
    ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, j ≤ k → 2 * ((j : ℝ) + 1) * exp (k / 50) ≤ exp (k / 8 - 1 / 2) := by
  filter_upwards [eventually_ge_atTop 2000] with k hk j hj
  have hkR : (2000 : ℝ) ≤ k := by exact_mod_cast hk
  have hjR : (j : ℝ) ≤ k := by exact_mod_cast hj
  have hq := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 21 * k / 200 - 1 / 2 by linarith)
  have e : exp ((k : ℝ) / 8 - 1 / 2) = exp (k / 50) * exp (21 * k / 200 - 1 / 2) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e, mul_comm _ (exp _)]
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  nlinarith

/-- The final estimate in the proofs of Theorems 13.9 and 13.1: from
`n r^m C'/C - m ≤ |U| ≤ E C'` we get `n r^m ≤ E C + m C/C'`. -/
theorem thr_glue {n C C' u m E r : ℝ} {j : ℕ} (hC : 0 < C) (hC' : 0 < C')
    (hthr : n * r ^ j * C' / C - m ≤ u) (hu : u ≤ E * C') :
    n * r ^ j ≤ E * C + m * C / C' := by
  have h1 : n * r ^ j * C' / C ≤ E * C' + m := by linarith
  rw [div_le_iff₀ hC] at h1
  have key : n * r ^ j * C' ≤ (E * C + m * C / C') * C' := by
    rw [add_mul, div_mul_cancel₀ _ hC'.ne']
    linarith [h1, show (E * C' + m) * C = E * C * C' + m * C by ring]
  exact le_of_mul_le_mul_right key hC'

/-- The last step of the proofs of Theorems 13.9 and 13.1: if `n ≤ E C + m C/C'` with
`E ≤ 3 e^{-L}`, `2(m+1) e^L ≤ C'` and `F ≥ 8`, then `2n < e^{-L} F C`. -/
theorem fin_glue {n C C' m L E F : ℝ} (hC : 0 < C) (hC' : 0 < C') (hm : 0 ≤ m)
    (hn : n ≤ E * C + m * C / C') (hE : E ≤ 3 * exp (-L)) (hbig : 2 * (m + 1) * exp L ≤ C')
    (hF : 8 ≤ F) : 2 * n < exp (-L) * F * C := by
  have he : exp (-L) * exp L = 1 := by rw [← Real.exp_add]; simp
  have heL := exp_pos (-L)
  have h1 : m * C / C' ≤ exp (-L) * C / 2 := by
    rw [div_le_iff₀ hC', div_mul_eq_mul_div, le_div_iff₀ (by norm_num : (0 : ℝ) < 2)]
    have : 2 * m * exp L ≤ C' := by nlinarith [exp_pos L]
    have h2 : 2 * m ≤ C' * exp (-L) := by
      have := mul_le_mul_of_nonneg_right this heL.le
      rw [mul_assoc, mul_comm (exp L), he, mul_one] at this; linarith
    nlinarith
  have h2 : E * C ≤ 3 * exp (-L) * C := mul_le_mul_of_nonneg_right hE hC.le
  have h3 : 8 * (exp (-L) * C) ≤ F * (exp (-L) * C) :=
    mul_le_mul_of_nonneg_right hF (by positivity)
  have h4 : 0 < exp (-L) * C := by positivity
  nlinarith

/-- Absorbing the factor `(41/40)^m ≥ e^{m/50}`. -/
theorem pow_glue {n C Y m ℓ' : ℝ} {j : ℕ} (hn : 0 ≤ n) (hC : 0 ≤ C) (hY : 0 ≤ Y) (hjm : (j : ℝ) = m)
    (h : n * (41 / 40) ^ j ≤ exp (-ℓ' / 50 + 1) * C + Y) :
    n ≤ exp (-(ℓ' + m) / 50 + 1) * C + Y := by
  have h41 := exp_le_pow_41_40 j
  rw [hjm] at h41
  have e : exp (-ℓ' / 50 + 1) = exp (-(ℓ' + m) / 50 + 1) * exp (m / 50) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e] at h
  have h2 : n * exp (m / 50) ≤ exp (-(ℓ' + m) / 50 + 1) * exp (m / 50) * C + Y :=
    le_trans (mul_le_mul_of_nonneg_left h41 hn) h
  have h3 : Y ≤ Y * exp (m / 50) := le_mul_of_one_le_right hY (Real.one_le_exp (by
    have : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    rw [hjm] at this; positivity))
  have h4 : n * exp (m / 50) ≤ (exp (-(ℓ' + m) / 50 + 1) * C + Y) * exp (m / 50) := by
    nlinarith
  exact le_of_mul_le_mul_right h4 (exp_pos _)

/-- [paper: Theorem 13.9] (assuming Lemma 13.7). -/
theorem theorem_13_9 (h137 : Lemma_13_7) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, (ℓ : ℝ) ≤ 2 / 3 * k →
      (ramsey k ℓ : ℝ) ≤ exp (-(ℓ : ℝ) / 50 + η * k) * (k + ℓ).choose ℓ := by
  filter_upwards [theorem_10_1 (min (25 * η) (1 / 10)) (by positivity),
    theorem_10_1 (1 / 10) (by norm_num), near_diag_A h137, eventually_big2,
    eventually_ge_atTop 2000,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (Real.log 8 / η)] with
    k h101 h101' hA hbig hk hkη
  intro ℓ hℓ
  have hkR : (2000 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hηk : Real.log 8 ≤ η * k := by
    have := mul_le_mul_of_nonneg_left hkη hη.le
    rwa [mul_div_cancel₀ _ hη.ne'] at this
  have h8 : 8 ≤ exp (η * k) := by
    rw [← Real.exp_log (show (0 : ℝ) < 8 by norm_num)]; exact Real.exp_le_exp.2 hηk
  have hℓR : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by linarith
    exact_mod_cast this
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  have hRC : (ramsey k ℓ : ℝ) ≤ C := by rw [hC]; exact_mod_cast ramsey_le_choose k ℓ
  -- the case `ℓ ≤ 50ηk` is trivial
  by_cases hsmall : (ℓ : ℝ) / 50 ≤ η * k
  · refine hRC.trans (le_mul_of_one_le_left hC0.le (Real.one_le_exp (by linarith)))
  push Not at hsmall
  rcases le_or_gt (ℓ : ℝ) (k / 4) with hℓ4 | hℓ4
  · -- `ℓ ≤ k/4`: Theorem 10.1
    have hγ5 : (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5 := by rw [div_le_iff₀ hkℓ0]; linarith
    have hγ0 : min (25 * η) (1 / 10) ≤ (ℓ : ℝ) / (k + ℓ) := by
      refine (min_le_left _ _).trans ?_
      rw [le_div_iff₀ hkℓ0]; nlinarith
    have h := h101 ℓ hγ0 hγ5
    rw [← hC] at h
    refine h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hC0.le)
    -- `γk = (1-γ)ℓ ≥ 4ℓ/5`
    have e : (ℓ : ℝ) / (k + ℓ) * k = ℓ - (ℓ : ℝ) / (k + ℓ) * ℓ := by field_simp; ring
    have h45 : (ℓ : ℝ) / (k + ℓ) * ℓ ≤ 1 / 5 * ℓ := mul_le_mul_of_nonneg_right hγ5 hℓR
    have : (1 : ℝ) ≤ η * k := by
      have : Real.log 8 ≥ 1 := by
        have := Real.log_two_gt_d9
        rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]; push_cast; linarith
      linarith
    nlinarith
  -- `k/4 < ℓ ≤ 2k/3`: blue steps with `ξ = 1/40`
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  obtain ⟨B, hB⟩ : ∃ B : ℝ, B = exp (-(ℓ : ℝ) / 50 + η * k) * C := ⟨_, rfl⟩
  rw [← hB]
  have hB6 : 6 < B := by
    have h := six_lt_exp_choose hℓ3 hℓk (d := ℓ / 50) (by linarith)
    rw [← hC] at h
    rw [hB]
    calc (6 : ℝ) < exp (-((ℓ : ℝ) / 50)) * C := h
      _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by
          have : 0 ≤ η * k := by positivity
          rw [neg_div]; linarith)) hC0.le
  by_contra hcon
  push Not at hcon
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
  set ℓ₀ := k / 4 with hℓ₀
  have hℓ₀R : (k : ℝ) / 4 - 1 < ℓ₀ ∧ (ℓ₀ : ℝ) ≤ k / 4 := by
    constructor
    · have : k < 4 * ℓ₀ + 4 := by omega
      have : (k : ℝ) < 4 * ℓ₀ + 4 := by exact_mod_cast this
      linarith
    · have : 4 * ℓ₀ ≤ k := by omega
      have : (4 * ℓ₀ : ℝ) ≤ k := by exact_mod_cast this
      linarith
  have hℓ₀ℓ : ℓ₀ < ℓ := by
    have : (ℓ₀ : ℝ) < ℓ := by linarith [hℓ₀R.2]
    exact_mod_cast this
  -- `γ' ≤ γ ≤ 2/5`, so `(41/40)γ' ≤ 1`
  have hγ'le : ∀ m, m ≤ ℓ → (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) ≤ 2 / 5 := by
    intro m hm
    have hc : ((ℓ - m : ℕ) : ℝ) ≤ ℓ := by exact_mod_cast Nat.sub_le ℓ m
    rw [div_le_iff₀ (by positivity)]; linarith
  obtain ⟨m, S, hmℓ, hSc, hSb, hthr, hcase⟩ := blue_steps (n := n) (k := k) (r := 41 / 40)
    hℓ₀ℓ.le (by norm_num) (fun m hm => by have := hγ'le m (by omega); linarith) G
  obtain ⟨U, hU⟩ : ∃ U, U = blueCore G S := ⟨_, rfl⟩
  rw [← hU] at hthr hcase
  have hmℓ' : m < ℓ := by omega
  have hredU : ¬ HasClique G k U := fun h =>
    hasClique_iff_not_cliqueFree.1 (h.mono_set (Finset.subset_univ _)) hG1
  obtain ⟨ℓ', hℓ'⟩ : ∃ ℓ', ℓ' = ℓ - m := ⟨_, rfl⟩
  rw [← hℓ'] at hcase
  have hblueU : ¬ HasClique Gᶜ ℓ' U := by
    intro h
    have := hasClique_of_blueCore hSb (hU ▸ h)
    rw [hSc, hℓ', Nat.add_sub_cancel' hmℓ'.le] at this
    exact hasClique_iff_not_cliqueFree.1 this hG2
  have hℓ'k : ℓ' ≤ k := by omega
  obtain ⟨C', hC'⟩ : ∃ C' : ℝ, C' = ((k + ℓ').choose ℓ' : ℝ) := ⟨_, rfl⟩
  have hC'0 : 0 < C' := by rw [hC']; exact_mod_cast Nat.choose_pos (by omega)
  have hthrm : esThr (41 / 40) n k ℓ m = n * (41 / 40) ^ m * C' / C := by
    unfold esThr; rw [← hℓ', hC', hC]
  rw [hthrm] at hthr
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hmR : (m : ℝ) ≤ k := by exact_mod_cast (show m ≤ k by omega)
  have hpow1 : (1 : ℝ) ≤ (41 / 40) ^ m := one_le_pow₀ (by norm_num)
  have hfin : 2 * (n : ℝ) < B := by
    rcases hcase with hb | ⟨hlt, hdeg⟩
    · -- (b): `ℓ - m = ⌊k/4⌋`, Theorem 10.1 inside `U`
      have hℓ'0 : ℓ' = ℓ₀ := by omega
      have hγ'1 : (1 / 10 : ℝ) ≤ (ℓ' : ℝ) / (k + ℓ') := by
        rw [le_div_iff₀ (by positivity), hℓ'0]; linarith [hℓ₀R.1]
      have hγ'2 : (ℓ' : ℝ) / (k + ℓ') ≤ 1 / 5 := by
        rw [div_le_iff₀ (by positivity), hℓ'0]; linarith [hℓ₀R.2]
      have hR := h101' ℓ' hγ'1 hγ'2
      rw [← hC'] at hR
      have hUR : (#U : ℝ) < ramsey k ℓ' := by
        by_contra h
        push Not at h
        rcases hasClique_of_ramsey_le G (X := U) (by exact_mod_cast h) with h1 | h1
        · exact hredU h1
        · exact hblueU h1
      -- `γ'k/40 ≥ ℓ'/50`
      have hγ'k : (ℓ' : ℝ) / 50 ≤ (ℓ' : ℝ) / (k + ℓ') * k / 40 := by
        have e : (ℓ' : ℝ) / (k + ℓ') * k = ℓ' - (ℓ' : ℝ) / (k + ℓ') * ℓ' := by
          have : (k : ℝ) + ℓ' ≠ 0 := by positivity
          field_simp; ring
        have := mul_le_mul_of_nonneg_right hγ'2 (Nat.cast_nonneg ℓ' : (0 : ℝ) ≤ ℓ')
        rw [e]; linarith
      have hE : exp (-((ℓ' : ℝ) / (k + ℓ')) * k / 40 + 1) ≤ exp (-(ℓ' : ℝ) / 50 + 1) :=
        Real.exp_le_exp.2 (by linarith)
      have hglue := thr_glue (j := m) hC0 hC'0 hthr
        ((lt_of_lt_of_le hUR hR).le.trans (mul_le_mul_of_nonneg_right hE hC'0.le))
      have hsum : (ℓ' : ℝ) + m = ℓ := by rw [hℓ']; push_cast [Nat.cast_sub hmℓ'.le]; ring
      have h1 := pow_glue hn0 hC0.le (by positivity) rfl hglue
      rw [hsum] at h1
      have hbigC : 2 * ((m : ℝ) + 1) * exp ((ℓ : ℝ) / 50) ≤ C' := by
        refine le_trans ?_ (hC' ▸ exp_half_le_choose hℓ'k)
        refine le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith : (ℓ : ℝ) / 50 ≤ k / 50))
          (by positivity)) ((hbig m (by omega)).trans (Real.exp_le_exp.2 ?_))
        rw [hℓ'0]; linarith [hℓ₀R.1]
      have he3 : exp (-(ℓ : ℝ) / 50 + 1) ≤ 3 * exp (-((ℓ : ℝ) / 50)) := by
        rw [Real.exp_add, neg_div]; have := Real.exp_one_lt_d9
        nlinarith [exp_pos (-((ℓ : ℝ) / 50))]
      have hBe : B = exp (-((ℓ : ℝ) / 50)) * exp (η * k) * C := by
        rw [hB, Real.exp_add, neg_div]
      rw [hBe]
      exact fin_glue hC0 hC'0 (Nat.cast_nonneg _) h1 he3 hbigC h8
    · -- (a): Lemma 13.7 inside `U`, via Theorem 13.2
      have hℓ'gt : (k : ℝ) / 4 < ℓ' := by
        have : ℓ₀ + 1 ≤ ℓ' := by omega
        have : (ℓ₀ : ℝ) + 1 ≤ ℓ' := by exact_mod_cast this
        linarith [hℓ₀R.1]
      have hγ'1 : (1 / 5 : ℝ) ≤ (ℓ' : ℝ) / (k + ℓ') := by
        rw [le_div_iff₀ (by positivity)]; linarith
      have hγ'2 : (ℓ' : ℝ) / (k + ℓ') ≤ 2 / 5 := by rw [hℓ']; exact hγ'le m hmℓ'.le
      have hdens := red_sum_of_blue_sum hdeg
      have hU := hA ℓ' hγ'1 hγ'2 G U hredU hblueU (by
        rw [show (1 : ℝ) - 41 / 40 * ((ℓ' : ℝ) / (k + ℓ')) =
          1 - 41 / 40 * ((ℓ' : ℝ) / (k + ℓ')) by ring]; push_cast at hdens ⊢; linarith)
      rw [← hC'] at hU
      have hglue := thr_glue (j := m) hC0 hC'0 hthr hU
      have h1 : (n : ℝ) ≤ exp (-(k / 50 : ℝ)) * C + m * C / C' :=
        le_trans (le_mul_of_one_le_right hn0 hpow1) hglue
      have hbigC : 2 * ((m : ℝ) + 1) * exp ((ℓ : ℝ) / 50) ≤ C' := by
        refine le_trans ?_ (hC' ▸ exp_half_le_choose hℓ'k)
        refine le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith : (ℓ : ℝ) / 50 ≤ k / 50))
          (by positivity)) ((hbig m (by omega)).trans (Real.exp_le_exp.2 ?_))
        linarith
      have hk50 : exp (-(k / 50 : ℝ)) ≤ 3 * exp (-((ℓ : ℝ) / 50)) := by
        have : exp (-(k / 50 : ℝ)) ≤ exp (-((ℓ : ℝ) / 50)) := Real.exp_le_exp.2 (by linarith)
        linarith [exp_pos (-((ℓ : ℝ) / 50))]
      have hBe : B = exp (-((ℓ : ℝ) / 50)) * exp (η * k) * C := by
        rw [hB, Real.exp_add, neg_div]
      rw [hBe]
      exact fin_glue hC0 hC'0 (Nat.cast_nonneg _) h1 hk50 hbigC h8
  linarith

end ExponentialRamsey
