/-
# Section 13, part 4: Theorem 13.1

[paper: Theorem 13.1] `R(k, ℓ) ≤ e^{-ℓ/80 + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ 9k/10` (assuming Lemmas
13.7 and 13.8). If `ℓ ≤ 2k/3` this is Theorem 13.9; otherwise take blue steps until either
`ℓ - m = ⌊2k/3⌋` (then apply Theorem 13.9) or the red density in `U` is at least `1 - γ'`
(then apply Theorem 13.2 and Lemma 13.8, i.e. `near_diag_B`).
-/
import ExponentialRamsey.NearDiag.Sec13c

namespace ExponentialRamsey

open Finset Real Filter

/-- To bound `R(k, ℓ) ≤ B` (with `B ≥ 2`) it suffices to show that no colouring of `K_n` with
`2n ≥ B` avoids a red `K_k` and a blue `K_ℓ` (we apply this with `n = R(k, ℓ) - 1`). -/
theorem ramsey_le_of {k ℓ : ℕ} {B : ℝ} (hB : 2 ≤ B)
    (h : ∀ n : ℕ, B ≤ 2 * n → ∀ G : SimpleGraph (Fin n), G.CliqueFree k → Gᶜ.CliqueFree ℓ → False) :
    (ramsey k ℓ : ℝ) ≤ B := by
  by_contra hcon
  push Not at hcon
  obtain ⟨N, hN⟩ : ∃ N, N = ramsey k ℓ := ⟨_, rfl⟩
  rw [← hN] at hcon
  have hN1 : 1 ≤ N := by
    have : (1 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  have hnR : ((N - 1 : ℕ) : ℝ) = N - 1 := by rw [Nat.cast_sub hN1]; simp
  have hnot : ¬ RamseyProp (N - 1) k ℓ := lt_ramsey_iff.1 (by rw [← hN]; omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  exact h (N - 1) (by rw [hnR]; linarith) G hG1 hG2

/-- [paper: Theorem 13.1] (assuming Lemmas 13.7 and 13.8). -/
theorem theorem_13_1 (h137 : Lemma_13_7) (h138 : Lemma_13_8) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, (ℓ : ℝ) ≤ 9 / 10 * k →
      (ramsey k ℓ : ℝ) ≤ exp (-(ℓ : ℝ) / 80 + η * k) * (k + ℓ).choose ℓ := by
  filter_upwards [theorem_13_9 h137 (show 0 < η / 2 by positivity), near_diag_B h138,
    eventually_big2, eventually_ge_atTop 2000,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (2 * Real.log 8 / η)] with
    k h139 hB' hbig hk hkη
  intro ℓ hℓ
  have hkR : (2000 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hηk : Real.log 8 ≤ η / 2 * k := by
    have := mul_le_mul_of_nonneg_left hkη (show 0 ≤ η / 2 by positivity)
    rwa [show η / 2 * (2 * Real.log 8 / η) = Real.log 8 by field_simp] at this
  have h8 : 8 ≤ exp (η / 2 * k) := by
    rw [← Real.exp_log (show (0 : ℝ) < 8 by norm_num)]; exact Real.exp_le_exp.2 hηk
  have hηk0 : 0 ≤ η / 2 * k := by positivity
  have hℓR : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by linarith
    exact_mod_cast this
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  rcases le_or_gt (ℓ : ℝ) (2 / 3 * k) with hℓ23 | hℓ23
  · -- `ℓ ≤ 2k/3`: Theorem 13.9
    have h := h139 ℓ hℓ23
    rw [← hC] at h
    refine h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hC0.le)
    have : -(ℓ : ℝ) / 50 ≤ -(ℓ : ℝ) / 80 := by
      rw [neg_div, neg_div, neg_le_neg_iff]
      exact div_le_div_of_nonneg_left hℓR (by norm_num) (by norm_num)
    linarith
  -- `2k/3 < ℓ ≤ 9k/10`: blue steps
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  have hB6 : 6 < exp (-(ℓ : ℝ) / 80 + η * k) * C := by
    have h := six_lt_exp_choose hℓ3 hℓk (d := ℓ / 80) (by linarith)
    rw [← hC] at h
    calc (6 : ℝ) < exp (-((ℓ : ℝ) / 80)) * C := h
      _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by
          have : 0 ≤ η * k := by positivity
          rw [neg_div]; linarith)) hC0.le
  apply ramsey_le_of (by linarith)
  intro n hBn G hG1 hG2
  classical
  set ℓ₀ := 2 * k / 3 with hℓ₀
  have hℓ₀R : 2 * (k : ℝ) / 3 - 1 < ℓ₀ ∧ (ℓ₀ : ℝ) ≤ 2 * k / 3 := by
    constructor
    · have : 2 * k < 3 * ℓ₀ + 3 := by omega
      have : (2 * k : ℝ) < 3 * ℓ₀ + 3 := by exact_mod_cast this
      linarith
    · have : 3 * ℓ₀ ≤ 2 * k := by omega
      have : (3 * ℓ₀ : ℝ) ≤ 2 * k := by exact_mod_cast this
      linarith
  have hℓ₀ℓ : ℓ₀ < ℓ := by
    have : (ℓ₀ : ℝ) < ℓ := by linarith [hℓ₀R.2]
    exact_mod_cast this
  obtain ⟨m, S, hmℓ, hSc, hSb, hthr, hcase⟩ := blue_steps (n := n) (k := k) (r := 1)
    hℓ₀ℓ.le (by norm_num) (fun m _ => by
      rw [one_mul, div_le_one (by positivity)]
      have : (0 : ℝ) ≤ k := Nat.cast_nonneg _
      linarith) G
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
  have hthrm : esThr 1 n k ℓ m = n * 1 ^ m * C' / C := by
    unfold esThr; rw [← hℓ', hC', hC]
  rw [hthrm] at hthr
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hmk : m ≤ k := by omega
  have hBe : exp (-(ℓ : ℝ) / 80 + η * k) =
      exp (-((ℓ : ℝ) / 80 - η / 2 * k)) * exp (η / 2 * k) := by
    rw [← Real.exp_add]; congr 1; ring
  have hfin : 2 * (n : ℝ) < exp (-(ℓ : ℝ) / 80 + η * k) * C := by
    rw [hBe]
    have hbigC : ∀ ℓ'' : ℕ, ℓ'' ≤ k → (k : ℝ) / 4 ≤ ℓ'' →
        2 * ((m : ℝ) + 1) * exp ((ℓ : ℝ) / 80 - η / 2 * k) ≤ (k + ℓ'').choose ℓ'' := by
      intro ℓ'' h1 h2
      refine le_trans ?_ (exp_half_le_choose h1)
      refine le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2
        (by linarith : (ℓ : ℝ) / 80 - η / 2 * k ≤ k / 50)) (by positivity))
        ((hbig m hmk).trans (Real.exp_le_exp.2 ?_))
      linarith
    rcases hcase with hb | ⟨hlt, hdeg⟩
    · -- (b): `ℓ - m = ⌊2k/3⌋`, Theorem 13.9 inside `U`
      have hℓ'0 : ℓ' = ℓ₀ := by omega
      have hR := h139 ℓ' (by rw [hℓ'0]; linarith [hℓ₀R.2])
      rw [← hC'] at hR
      have hUR : (#U : ℝ) < ramsey k ℓ' := by
        by_contra h
        push Not at h
        rcases hasClique_of_ramsey_le G (X := U) (by exact_mod_cast h) with h1 | h1
        · exact hredU h1
        · exact hblueU h1
      have hglue := thr_glue (j := m) hC0 hC'0 hthr (lt_of_lt_of_le hUR hR).le
      rw [one_pow, mul_one] at hglue
      have hE : exp (-(ℓ' : ℝ) / 50 + η / 2 * k) ≤ 3 * exp (-((ℓ : ℝ) / 80 - η / 2 * k)) := by
        have : exp (-(ℓ' : ℝ) / 50 + η / 2 * k) ≤ exp (-((ℓ : ℝ) / 80 - η / 2 * k)) := by
          apply Real.exp_le_exp.2
          rw [hℓ'0]; linarith [hℓ₀R.1]
        linarith [exp_pos (-((ℓ : ℝ) / 80 - η / 2 * k))]
      exact fin_glue hC0 hC'0 (Nat.cast_nonneg _) hglue hE
        (hC' ▸ hbigC ℓ' hℓ'k (by rw [hℓ'0]; linarith [hℓ₀R.1])) h8
    · -- (a): Lemma 13.8 inside `U`, via Theorem 13.2
      have hℓ'gt : 2 * (k : ℝ) / 3 < ℓ' := by
        have : ℓ₀ + 1 ≤ ℓ' := by omega
        have : (ℓ₀ : ℝ) + 1 ≤ ℓ' := by exact_mod_cast this
        linarith [hℓ₀R.1]
      have hℓ'ℓ : (ℓ' : ℝ) ≤ ℓ := by exact_mod_cast (show ℓ' ≤ ℓ by omega)
      have hγ'1 : (2 / 5 : ℝ) ≤ (ℓ' : ℝ) / (k + ℓ') := by
        rw [le_div_iff₀ (by positivity)]; linarith
      have hγ'2 : (ℓ' : ℝ) / (k + ℓ') ≤ 9 / 19 := by
        rw [div_le_iff₀ (by positivity)]; linarith
      rw [one_mul] at hdeg
      have hdens := red_sum_of_blue_sum hdeg
      have hU := hB' ℓ' hγ'1 hγ'2 G U hredU hblueU (by push_cast at hdens ⊢; linarith)
      rw [← hC'] at hU
      have hglue := thr_glue (j := m) hC0 hC'0 hthr hU
      rw [one_pow, mul_one] at hglue
      have hE : exp (-(k / 80 : ℝ)) ≤ 3 * exp (-((ℓ : ℝ) / 80 - η / 2 * k)) := by
        have : exp (-(k / 80 : ℝ)) ≤ exp (-((ℓ : ℝ) / 80 - η / 2 * k)) :=
          Real.exp_le_exp.2 (by linarith)
        linarith [exp_pos (-((ℓ : ℝ) / 80 - η / 2 * k))]
      exact fin_glue hC0 hC'0 (Nat.cast_nonneg _) hglue hE
        (hC' ▸ hbigC ℓ' hℓ'k (by linarith)) h8
  linarith

end ExponentialRamsey
