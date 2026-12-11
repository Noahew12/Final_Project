/-
# Section 14, part 4: Theorem 14.1 and Theorem 1.2

[paper: Theorem 14.1] `R(k, ℓ) ≤ e^{-ℓ/400 + o(k)} C(k+ℓ, ℓ)` for all `ℓ ≤ k`.

If `ℓ ≤ 9k/10` this is Theorem 13.1. Otherwise take red Erdős–Szekeres steps (72) (our
`blue_steps` applied to the complementary colouring) until either the blue density in
`U = N_R(x_1) ∩ ⋯ ∩ N_R(x_m)` is at least `γ' = ℓ/(k-m+ℓ)`, or `m = k - ℓ`; in either case
apply Lemma 14.2 inside `U` (in the second case to whichever colour has density `≥ 1/2`).

Theorem 1.2 follows with `δ = 1/400` (all of this assumes Lemmas 13.7 and 13.8, proved in
`NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`).
-/
import ExponentialRamsey.NearDiag.Sec14c

namespace ExponentialRamsey

open Finset Real Filter

/-- Lemma 14.2, in a form that is uniform in the "`k`" of the lemma (which will be `k - m`). -/
theorem lemma_14_2_unif (h137 : Lemma_13_7) (h138 : Lemma_13_8) :
    ∃ K : ℕ, ∀ k' ≥ K, ∀ ℓ : ℕ, 9 / 10 * (k' : ℝ) ≤ ℓ → ℓ ≤ k' →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k' U → ¬ HasClique Gᶜ ℓ U →
        (ℓ : ℝ) / (k' + ℓ) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) →
        2 * (#U : ℝ) < exp (-(k' / 400 : ℝ)) * (k' + ℓ).choose ℓ :=
  eventually_atTop.1 (lemma_14_2 h137 h138)

/-- [paper: Theorem 14.1] (assuming Lemmas 13.7 and 13.8). -/
theorem theorem_14_1 (h137 : Lemma_13_7) (h138 : Lemma_13_8) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ℓ ≤ k →
      (ramsey k ℓ : ℝ) ≤ exp (-(ℓ : ℝ) / 400 + η * k) * (k + ℓ).choose ℓ := by
  obtain ⟨K, hK⟩ := lemma_14_2_unif h137 h138
  filter_upwards [theorem_13_1 h137 h138 hη, eventually_big2, eventually_ge_atTop (2 * K + 2000),
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (2 * Real.log 8 / η)] with
    k h131 hbig hk hkη
  intro ℓ hℓk
  have hkR : (2000 : ℝ) ≤ k := by
    have : 2000 ≤ k := by omega
    exact_mod_cast this
  have hk0 : (0 : ℝ) < k := by linarith
  have hηk : Real.log 8 ≤ η / 2 * k := by
    have := mul_le_mul_of_nonneg_left hkη (show 0 ≤ η / 2 by positivity)
    rwa [show η / 2 * (2 * Real.log 8 / η) = Real.log 8 by field_simp] at this
  have h8 : 8 ≤ exp (η / 2 * k) := by
    rw [← Real.exp_log (show (0 : ℝ) < 8 by norm_num)]; exact Real.exp_le_exp.2 hηk
  have hηk0 : 0 ≤ η / 2 * k := by positivity
  have hℓR : (ℓ : ℝ) ≤ k := by exact_mod_cast hℓk
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  rcases le_or_gt (ℓ : ℝ) (9 / 10 * k) with h910 | h910
  · -- `ℓ ≤ 9k/10`: Theorem 13.1
    have h := h131 ℓ h910
    rw [← hC] at h
    refine h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hC0.le)
    have : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
    rw [neg_div, neg_div]; linarith
  -- `9k/10 < ℓ ≤ k`: red steps
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  have hB6 : 6 < exp (-(ℓ : ℝ) / 400 + η * k) * C := by
    have h := six_lt_exp_choose hℓ3 hℓk (d := ℓ / 400) (by
      have : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
      linarith)
    rw [← hC] at h
    calc (6 : ℝ) < exp (-((ℓ : ℝ) / 400)) * C := h
      _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by
          have : 0 ≤ η * k := by positivity
          rw [neg_div]; linarith)) hC0.le
  apply ramsey_le_of (by linarith)
  intro n hBn G hG1 hG2
  classical
  -- red steps: `blue_steps` for the complementary colouring, with the roles of `k, ℓ` swapped
  obtain ⟨m, S, hmℓ, hSc, hSb, hthr, hcase⟩ := blue_steps (n := n) (k := ℓ) (ℓ := k) (ℓ₀ := ℓ)
    (r := 1) hℓk (by norm_num) (fun m _ => by
      rw [one_mul, div_le_one (by positivity)]
      have : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
      linarith) Gᶜ
  obtain ⟨U, hU⟩ : ∃ U, U = blueCore Gᶜ S := ⟨_, rfl⟩
  rw [← hU] at hthr hcase
  have hmk : m < k ∨ m = k := by omega
  obtain ⟨k', hk'⟩ : ∃ k', k' = k - m := ⟨_, rfl⟩
  rw [← hk'] at hcase
  have hℓk' : ℓ ≤ k' := by omega
  -- `U` contains no red `K_{k'}` and no blue `K_ℓ`
  have hredU : ¬ HasClique G k' U := by
    intro h
    have h' : HasClique Gᶜᶜ k' (blueCore Gᶜ S) := by rw [compl_compl, ← hU]; exact h
    have := hasClique_of_blueCore hSb h'
    have hmk' : m + k' = k := by omega
    rw [hSc, hmk', compl_compl] at this
    exact hasClique_iff_not_cliqueFree.1 this hG1
  have hblueU : ¬ HasClique Gᶜ ℓ U := fun h =>
    hasClique_iff_not_cliqueFree.1 (h.mono_set (Finset.subset_univ _)) hG2
  have hℓ9 : 9 * k ≤ 10 * ℓ := by
    have : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    exact_mod_cast this
  have hk'K : K ≤ k' := by omega
  have hk'R : 9 / 10 * (k' : ℝ) ≤ ℓ := by
    have : (k' : ℝ) ≤ k := by exact_mod_cast (show k' ≤ k by omega)
    linarith
  -- Lemma 14.2 inside `U`
  have h142 : 2 * (#U : ℝ) < exp (-(k' / 400 : ℝ)) * (k' + ℓ).choose ℓ := by
    rcases hcase with hb | ⟨hlt, hdeg⟩
    · -- (b): `k - m = ℓ`; one of the two colours has density at least `1/2`
      have hk'ℓ : k' = ℓ := by omega
      rw [hk'ℓ] at hredU ⊢
      have hsum : ∑ u ∈ U, ((#(redNbhd G u U) : ℝ) + #(redNbhd Gᶜ u U)) = #U * (#U - 1) := by
        rw [Finset.sum_congr rfl fun u hu => (show ((#(redNbhd G u U) : ℝ) + #(redNbhd Gᶜ u U)) =
          #U - 1 by have := red_add_blue_nbhd (G := G) hu; rw [← this]; push_cast; ring)]
        rw [Finset.sum_const, nsmul_eq_mul]
      rw [Finset.sum_add_distrib] at hsum
      have hhalf : (ℓ : ℝ) / (ℓ + ℓ) = 1 / 2 := by
        have : (ℓ : ℝ) ≠ 0 := by positivity
        field_simp; ring
      by_cases hblue2 : 1 / 2 * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ)
      · exact hK ℓ (by omega) ℓ (by linarith) le_rfl G U hredU hblueU (by rw [hhalf]; exact hblue2)
      · push Not at hblue2
        have hcc : ∑ u ∈ U, (#(redNbhd Gᶜᶜ u U) : ℝ) = ∑ u ∈ U, (#(redNbhd G u U) : ℝ) := by
          apply Finset.sum_congr rfl
          intro u _
          congr 2
          ext v; simp [redNbhd]
        have h := hK ℓ (by omega) ℓ (by linarith) le_rfl Gᶜ U hblueU
          (by rw [compl_compl]; exact hredU) (by rw [hhalf, hcc]; linarith)
        exact h
    · -- (a): the blue density in `U` is at least `γ' = ℓ/(k'+ℓ)`
      rw [one_mul] at hdeg
      have hdens := red_sum_of_blue_sum hdeg
      have e : 1 - (k' : ℝ) / (ℓ + k') = ℓ / (k' + ℓ) := by
        have : (ℓ : ℝ) + k' ≠ 0 := by positivity
        field_simp; ring
      rw [e] at hdens
      exact hK k' hk'K ℓ hk'R hℓk' G U hredU hblueU hdens
  -- the threshold (72)
  obtain ⟨C', hC'⟩ : ∃ C' : ℝ, C' = ((k' + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC'] at h142
  have hC'0 : 0 < C' := by rw [hC']; exact_mod_cast Nat.choose_pos (by omega)
  have hthrm : esThr 1 n ℓ k m = n * 1 ^ m * C' / C := by
    unfold esThr
    rw [← hk', hC', hC, add_comm ℓ k', Nat.choose_symm_add, add_comm ℓ k, Nat.choose_symm_add]
  rw [hthrm] at hthr
  have hglue := thr_glue (j := m) hC0 hC'0 hthr (u := #U) (E := exp (-(k' / 400 : ℝ)) / 2)
    (by linarith)
  rw [one_pow, mul_one] at hglue
  have hBe : exp (-(ℓ : ℝ) / 400 + η * k) =
      exp (-((ℓ : ℝ) / 400 - η / 2 * k)) * exp (η / 2 * k) := by
    rw [← Real.exp_add]; congr 1; ring
  have hE : exp (-(k' / 400 : ℝ)) / 2 ≤ 3 * exp (-((ℓ : ℝ) / 400 - η / 2 * k)) := by
    have hℓk'R : (ℓ : ℝ) ≤ k' := by exact_mod_cast hℓk'
    have : exp (-(k' / 400 : ℝ)) ≤ exp (-((ℓ : ℝ) / 400 - η / 2 * k)) :=
      Real.exp_le_exp.2 (by linarith)
    linarith [exp_pos (-(k' / 400 : ℝ))]
  have hbigC : 2 * ((m : ℝ) + 1) * exp ((ℓ : ℝ) / 400 - η / 2 * k) ≤ C' := by
    refine le_trans ?_ (hC' ▸ exp_half_le_choose hℓk')
    refine le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2
      (by linarith : (ℓ : ℝ) / 400 - η / 2 * k ≤ k / 50)) (by positivity))
      ((hbig m (by omega)).trans (Real.exp_le_exp.2 ?_))
    linarith
  have hfin := fin_glue hC0 hC'0 (Nat.cast_nonneg _) hglue hE hbigC h8
  rw [← hBe] at hfin
  linarith

/-- [paper: Theorem 1.2] with `δ = 1/400`, assuming Lemmas 13.7 and 13.8. -/
theorem off_diagonal_ramsey_of (h137 : Lemma_13_7) (h138 : Lemma_13_8) :
    ∃ δ > (0 : ℝ), ∀ η > (0 : ℝ), ∀ᶠ k : ℕ in atTop, ∀ ℓ ≤ k,
      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ := by
  refine ⟨1 / 400, by norm_num, fun η hη => ?_⟩
  filter_upwards [theorem_14_1 h137 h138 hη] with k hk ℓ hℓ
  have := hk ℓ hℓ
  rwa [show -(1 / 400 : ℝ) * ℓ = -(ℓ : ℝ) / 400 by ring]

end ExponentialRamsey
