/-
# Section 10, part 2: Theorem 10.1

[paper: Theorem 10.1] Fix `γ₀ > 0`, and let `k, ℓ` be sufficiently large with
`γ₀ ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`. Then `R(k, ℓ) ≤ e^{-δk + 1} C(k+ℓ, ℓ)` with `δ = γ/40`.

If `γ ≤ 1/10` this follows from Theorem 9.1. Otherwise we take blue Erdős–Szekeres steps
`x_1, …, x_m` with `|N_B(x_1) ∩ ⋯ ∩ N_B(x_m)| ≥ n ∏_{i<m} (ℓ-i)/(k+ℓ-i) - m` (56) until either
(a) `γ' ≥ 1/10` and the blue density in `U` is at most `γ'` (then Lemma 10.2 applies in `U`), or
(b) `1/10 - 1/k ≤ γ' ≤ 1/10` (then Theorem 9.1 applies in `U`).
-/
import ExponentialRamsey.OffDiag.Sec10a
import ExponentialRamsey.OffDiag.Statements

namespace ExponentialRamsey

open Finset Real Filter

/-- `C(k+ℓ, ℓ) ≥ e^ℓ` when `ℓ/(k+ℓ) ≤ 1/5`. -/
theorem exp_le_choose {k ℓ : ℕ} (h : (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5) :
    exp ℓ ≤ (k + ℓ).choose ℓ := by
  rcases Nat.eq_zero_or_pos ℓ with h0 | h0
  · subst h0; simp
  have hℓ : (0 : ℝ) < ℓ := by exact_mod_cast h0
  have h5 : exp 1 ≤ ((k + ℓ : ℕ) : ℝ) / ℓ := by
    rw [div_le_iff₀ (by positivity)] at h
    rw [le_div_iff₀ hℓ]; push_cast
    have := Real.exp_one_lt_d9
    nlinarith
  calc exp ℓ = exp 1 ^ ℓ := by rw [← Real.exp_nat_mul, mul_one]
    _ ≤ (((k + ℓ : ℕ) : ℝ) / ℓ) ^ ℓ := pow_le_pow_left₀ (exp_pos 1).le h5 ℓ
    _ ≤ _ := pow_le_choose_add k ℓ

/-- `4(j+1) e^{k/200} ≤ e^{k/20}` for `j ≤ k` and `k` large. -/
theorem eventually_big :
    ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, j ≤ k → 4 * ((j : ℝ) + 1) * exp (k / 200) ≤ exp (k / 20) := by
  filter_upwards [eventually_ge_atTop 5000] with k hk j hj
  have hkR : (5000 : ℝ) ≤ k := by exact_mod_cast hk
  have hjR : (j : ℝ) ≤ k := by exact_mod_cast hj
  have hq := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 9 * k / 200 by positivity)
  have e : exp ((k : ℝ) / 20) = exp (k / 200) * exp (9 * k / 200) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e, mul_comm _ (exp _)]
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  nlinarith

/-- Theorem 10.1, case (a). -/
theorem thm101_a {n C C' u m k γ : ℝ} (hC : 0 < C) (hC' : 0 < C') (hn : 0 ≤ n)
    (hthr : n * C' / C - m ≤ u) (h102 : 2 * u < exp (-(1 / 200 * k)) * C') (hγ : γ ≤ 1 / 5)
    (hk : 0 ≤ k) (hbig : 4 * (m + 1) * exp (k / 200) ≤ C') :
    2 * n < exp (-γ * k / 40 + 1) * C := by
  set E := exp (-(1 / 200 * k)) with hE
  have hE0 : 0 < E := exp_pos _
  have hEi : exp (k / 200) * E = 1 := by rw [hE, ← Real.exp_add]; ring_nf; simp
  have h1 : n * C' ≤ (u + m) * C := by
    have := (sub_le_iff_le_add.1 hthr)
    rw [div_le_iff₀ hC] at this
    linarith
  have h2 : 4 * (m + 1) ≤ C' * E := by
    have := mul_le_mul_of_nonneg_right hbig hE0.le
    rw [mul_assoc, hEi, mul_one] at this; exact this
  have h3 : 2 * n * C' < 3 / 2 * E * C * C' := by nlinarith
  have h4 : 2 * n < 3 / 2 * E * C := lt_of_mul_lt_mul_right h3 hC'.le
  have h5 : E ≤ exp (-γ * k / 40) := by
    rw [hE]; apply Real.exp_le_exp.2; nlinarith
  have h6 : exp (-γ * k / 40 + 1) = exp (-γ * k / 40) * exp 1 := Real.exp_add _ _
  have he := Real.exp_one_gt_d9
  rw [h6]
  calc 2 * n < 3 / 2 * E * C := h4
    _ ≤ 3 / 2 * exp (-γ * k / 40) * C := by gcongr
    _ ≤ exp 1 * exp (-γ * k / 40) * C := by gcongr; linarith
    _ = _ := by ring

/-- Theorem 10.1, case (b). -/
theorem thm101_b {n C C'' u m k γ γ'' : ℝ} (hC : 0 < C) (hC'' : 0 < C'') (hn : 0 ≤ n)
    (hthr : n * C'' / C - (m + 1) ≤ u) (hR : u < exp (-(γ'' / 20 * k)) * C'')
    (hγ'' : 1 / 10 - 1 / k ≤ γ'') (hγ : γ ≤ 1 / 5) (hk : 0 < k)
    (hbig : 4 * (m + 1) * exp (k / 200) ≤ C'') :
    2 * n < exp (-γ * k / 40 + 1) * C := by
  set E := exp (-(1 / 200 * k)) with hE
  have hE0 : 0 < E := exp_pos _
  have hEi : exp (k / 200) * E = 1 := by rw [hE, ← Real.exp_add]; ring_nf; simp
  have h1 : n * C'' ≤ (u + (m + 1)) * C := by
    have := (sub_le_iff_le_add.1 hthr)
    rw [div_le_iff₀ hC] at this
    linarith
  have h2 : 4 * (m + 1) ≤ C'' * E := by
    have := mul_le_mul_of_nonneg_right hbig hE0.le
    rw [mul_assoc, hEi, mul_one] at this; exact this
  -- `e^{-γ''k/20} ≤ e^{1/20} E ≤ (20/19) E`
  have h3 : exp (-(γ'' / 20 * k)) ≤ 20 / 19 * E := by
    have h := Real.exp_bound_div_one_sub_of_interval (show (0 : ℝ) ≤ 1 / 20 by norm_num)
      (by norm_num)
    have : exp (-(γ'' / 20 * k)) ≤ exp (1 / 20) * E := by
      rw [hE, ← Real.exp_add]; apply Real.exp_le_exp.2
      have : γ'' * k ≥ (1 / 10 - 1 / k) * k := mul_le_mul_of_nonneg_right hγ'' hk.le
      rw [sub_mul, div_mul_cancel₀ _ hk.ne'] at this
      nlinarith
    have h' : exp (1 / 20) * E ≤ 20 / 19 * E := by
      apply mul_le_mul_of_nonneg_right _ hE0.le; norm_num at h ⊢; linarith
    linarith
  have hu : u < 20 / 19 * E * C'' := by nlinarith
  have h4 : 2 * n * C'' < (40 / 19 + 1 / 2) * E * C * C'' := by nlinarith
  have h5 : 2 * n < (40 / 19 + 1 / 2) * E * C := lt_of_mul_lt_mul_right h4 hC''.le
  have h6 : E ≤ exp (-γ * k / 40) := by
    rw [hE]; apply Real.exp_le_exp.2; nlinarith
  have h7 : exp (-γ * k / 40 + 1) = exp (-γ * k / 40) * exp 1 := Real.exp_add _ _
  have he := Real.exp_one_gt_d9
  rw [h7]
  calc 2 * n < (40 / 19 + 1 / 2) * E * C := h5
    _ ≤ (40 / 19 + 1 / 2) * exp (-γ * k / 40) * C := by gcongr
    _ ≤ exp 1 * exp (-γ * k / 40) * C := by gcongr; norm_num at he ⊢; linarith
    _ = _ := by ring

theorem thr_step {a u d m g : ℝ} (h1 : a - m ≤ u) (h2 : g * (u - 1) ≤ d) (hg0 : 0 ≤ g)
    (hg1 : g ≤ 1) (hm : 0 ≤ m) : a * g - (m + 1) ≤ d := by
  nlinarith [mul_le_mul_of_nonneg_left h1 hg0, mul_nonneg (sub_nonneg.2 hg1) (by linarith : 0 ≤ m + 1)]

/-- [paper: Theorem 10.1] -/
theorem theorem_10_1 : Theorem_10_1 := by
  intro γ₀ hγ₀
  filter_upwards [theorem_9_1 hγ₀, theorem_9_1 (γ₀ := 1 / 20) (by norm_num), lemma_10_2,
    eventually_ge_atTop 5000, eventually_big] with k h91 h91' h102 hk hbig
  intro ℓ hγ₀γ hγ5
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) := ⟨_, rfl⟩
  rw [← hγ] at hγ₀γ hγ5 ⊢
  have hkR : (5000 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 < γ := lt_of_lt_of_le hγ₀ hγ₀γ
  rcases le_or_gt γ (1 / 10) with hγ10 | hγ10
  · -- `γ ≤ 1/10`: Theorem 9.1
    have := h91 ℓ (hγ ▸ hγ₀γ) (hγ ▸ hγ10)
    rw [← hγ] at this
    refine this.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (Nat.cast_nonneg _))
    have := mul_pos hγ0 hk0
    linarith
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  have hγℓ : γ * (k + ℓ) = ℓ := by rw [hγ]; field_simp
  have hγkℓ : γ * k ≤ ℓ := by
    have := mul_nonneg hγ0.le (Nat.cast_nonneg ℓ : (0 : ℝ) ≤ ℓ)
    have := mul_add γ (k : ℝ) ℓ
    linarith
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by
      have := mul_le_mul_of_nonneg_right hγ10.le hk0.le
      linarith
    exact_mod_cast this
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by
      have := mul_le_mul_of_nonneg_right hγ5 hkℓ0.le
      linarith
    exact_mod_cast this
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  obtain ⟨B, hB⟩ : ∃ B : ℝ, B = exp (-γ * k / 40 + 1) * C := ⟨_, rfl⟩
  rw [← hB]
  have hB6 : 6 < B := by
    have h := six_lt_exp_choose hℓ3 hℓk (d := γ * k / 40) (by linarith)
    rw [← hC] at h
    rw [hB]
    calc (6 : ℝ) < exp (-(γ * k / 40)) * C := h
      _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by linarith)) hC0.le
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
  -- the sequence of blue steps (56)
  let P : ℕ → Prop := fun m => ∃ S : Finset (Fin n), #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
    esThr 1 n k ℓ m - m ≤ #(blueCore G S) ∧ (1 / 10 : ℝ) < ((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))
  have hP0 : P 0 := ⟨∅, by simp, by simp, by
    rw [esThr_zero, blueCore_empty, Finset.card_univ, Fintype.card_fin]; simp, by
    simpa [← hγ] using hγ10⟩
  obtain ⟨m, hm⟩ : ∃ m, m = Nat.findGreatest P ℓ := ⟨_, rfl⟩
  have hPm : P m := hm ▸ Nat.findGreatest_spec (Nat.zero_le _) hP0
  have hmℓ : m ≤ ℓ := hm ▸ Nat.findGreatest_le ℓ
  have hmax : ∀ j, m < j → j ≤ ℓ → ¬ P j := fun j h1 h2 =>
    Nat.findGreatest_is_greatest (hm ▸ h1) h2
  obtain ⟨S, hSc, hSb, hthr, hγ'10⟩ := hPm
  obtain ⟨U, hU⟩ : ∃ U, U = blueCore G S := ⟨_, rfl⟩
  rw [← hU] at hthr
  have hmlt : m < ℓ := by
    rcases lt_or_eq_of_le hmℓ with h | h
    · exact h
    · exfalso; exact hG2 S ⟨hSb, by rw [hSc, h]⟩
  have hredU : ¬ HasClique G k U := fun h =>
    hasClique_iff_not_cliqueFree.1 (h.mono_set (Finset.subset_univ _)) hG1
  obtain ⟨ℓ', hℓ'⟩ : ∃ ℓ', ℓ' = ℓ - m := ⟨_, rfl⟩
  rw [← hℓ'] at hγ'10
  have hblueU : ¬ HasClique Gᶜ ℓ' U := by
    intro h
    have := hasClique_of_blueCore hSb (hU ▸ h)
    rw [hSc, hℓ', Nat.add_sub_cancel' hmℓ] at this
    exact hasClique_iff_not_cliqueFree.1 this hG2
  have hℓ'1 : 1 ≤ ℓ' := by omega
  have hℓ'R : (ℓ' : ℝ) = ℓ - m := by rw [hℓ', Nat.cast_sub hmℓ]
  have hmR : (m : ℝ) ≤ ℓ := by exact_mod_cast hmℓ
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  have hmk : m ≤ k := by omega
  obtain ⟨γ', hγ'⟩ : ∃ γ' : ℝ, γ' = (ℓ' : ℝ) / (k + ℓ') := ⟨_, rfl⟩
  rw [← hγ'] at hγ'10
  have hkℓ'0 : (0 : ℝ) < k + ℓ' := by positivity
  obtain ⟨hγ'γ, -⟩ := gamma_prime_le hk0 hm0 hmR
  rw [← hℓ'R, ← hγ', ← hγ] at hγ'γ
  obtain ⟨C', hC'⟩ : ∃ C' : ℝ, C' = ((k + ℓ').choose ℓ' : ℝ) := ⟨_, rfl⟩
  have hC'0 : 0 < C' := by rw [hC']; exact_mod_cast Nat.choose_pos (by omega)
  have hthrm : esThr 1 n k ℓ m = n * C' / C := by
    unfold esThr; rw [← hℓ', hC', hC, one_pow, mul_one]
  rw [hthrm] at hthr
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hfin : 2 * (n : ℝ) < B := by
    rw [hB]
    by_cases hcase : ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) ≤ γ' * (#U * (#U - 1))
    · -- (a): Lemma 10.2 inside `U`
      have hdens := red_sum_of_blue_sum hcase
      have h := h102 ℓ' γ' hγ' hγ'10.le (hγ'γ.trans hγ5) G U hredU hblueU hdens
      rw [← hC'] at h
      have hbig' : 4 * ((m : ℝ) + 1) * exp (k / 200) ≤ C' := by
        refine (hbig m hmk).trans ((Real.exp_le_exp.2 ?_).trans (hC' ▸ exp_le_choose
          (hγ' ▸ (hγ'γ.trans hγ5))))
        have : γ' * k ≤ ℓ' := by
          rw [hγ', div_mul_eq_mul_div, div_le_iff₀ hkℓ'0]
          have := mul_nonneg (Nat.cast_nonneg ℓ' : (0:ℝ) ≤ ℓ') (Nat.cast_nonneg ℓ' : (0:ℝ) ≤ ℓ')
          linarith
        have := mul_le_mul_of_nonneg_right hγ'10.le hk0.le
        linarith
      exact thm101_a hC0 hC'0 hn0 hthr h (by linarith) hk0.le hbig'
    · -- (b): one more blue step, after which `1/10 - 1/k ≤ γ'' ≤ 1/10`
      push Not at hcase
      obtain ⟨y, hy, hydeg⟩ := exists_blue_deg hcase
      have hU0 : (1 : ℝ) ≤ #U := by
        have : 0 < #U := Finset.card_pos.2 ⟨y, hy⟩
        exact_mod_cast this
      have hγ'1 : γ' ≤ 1 := by linarith
      have hγ'0 : 0 < γ' := by linarith
      -- the threshold for `m + 1`
      have hthr1 : esThr 1 n k ℓ (m + 1) - ((m + 1 : ℕ) : ℝ) ≤ #(blueCore G (insert y S)) := by
        rw [blueCore_insert (hU ▸ hy), ← hU, esThr_succ _ _ _ _ _ hmlt, hthrm, ← hℓ']
        have : ((ℓ' : ℕ) : ℝ) / ((k + ℓ' : ℕ) : ℝ) = γ' := by rw [hγ']; push_cast; rfl
        rw [this, mul_one]
        push_cast
        exact thr_step hthr hydeg hγ'0.le hγ'1 hm0
      -- maximality forces `γ'' ≤ 1/10`
      obtain ⟨ℓ'', hℓ''⟩ : ∃ ℓ'', ℓ'' = ℓ - (m + 1) := ⟨_, rfl⟩
      have hℓ''ℓ' : ℓ'' + 1 = ℓ' := by omega
      obtain ⟨γ'', hγ''⟩ : ∃ γ'' : ℝ, γ'' = (ℓ'' : ℝ) / (k + ℓ'') := ⟨_, rfl⟩
      have hγ''10 : γ'' ≤ 1 / 10 := by
        by_contra h
        push Not at h
        apply hmax (m + 1) (by omega) (by omega)
        refine ⟨insert y S, ?_, isClique_insert_blueCore hSb (hU ▸ hy), hthr1, ?_⟩
        · rw [Finset.card_insert_of_notMem (not_mem_of_mem_blueCore (hU ▸ hy)), hSc]
        · rw [← hℓ'', ← hγ'']; exact h
      have hγ''lb : 1 / 10 - 1 / k ≤ γ'' := by
        have h1 := (gamma_prime_le hk0 (show (0 : ℝ) ≤ 1 by norm_num)
          (show (1 : ℝ) ≤ ℓ' by exact_mod_cast hℓ'1)).2
        have e : (ℓ' : ℝ) - 1 = ℓ'' := by rw [← hℓ''ℓ']; push_cast; ring
        rw [e, ← hγ', ← hγ''] at h1
        have : (γ' - γ'') ≤ 1 / k := by rw [le_div_iff₀ hk0]; linarith
        linarith
      have hγ''20 : 1 / 20 ≤ γ'' := by
        have : 1 / (k : ℝ) ≤ 1 / 20 := by
          rw [div_le_div_iff₀ hk0 (by norm_num)]; linarith
        linarith
      -- Theorem 9.1 inside `U'' = N_B(y) ∩ U`
      have h91'' := h91' ℓ'' (hγ'' ▸ hγ''20) (hγ'' ▸ hγ''10)
      rw [← hγ''] at h91''
      obtain ⟨C'', hC''⟩ : ∃ C'' : ℝ, C'' = ((k + ℓ'').choose ℓ'' : ℝ) := ⟨_, rfl⟩
      rw [← hC''] at h91''
      have hC''0 : 0 < C'' := by rw [hC'']; exact_mod_cast Nat.choose_pos (by omega)
      have hU'' : (#(blueCore G (insert y S)) : ℝ) < ramsey k ℓ'' := by
        by_contra h
        push Not at h
        have h' : ramsey k ℓ'' ≤ #(blueCore G (insert y S)) := by exact_mod_cast h
        rcases hasClique_of_ramsey_le G h' with h1 | h1
        · exact hasClique_iff_not_cliqueFree.1 (h1.mono_set (Finset.subset_univ _)) hG1
        · have := hasClique_of_blueCore (isClique_insert_blueCore hSb (hU ▸ hy)) h1
          rw [Finset.card_insert_of_notMem (not_mem_of_mem_blueCore (hU ▸ hy)), hSc,
            show m + 1 + ℓ'' = ℓ by omega] at this
          exact hasClique_iff_not_cliqueFree.1 this hG2
      have hthr'' : esThr 1 n k ℓ (m + 1) = n * C'' / C := by
        unfold esThr; rw [show ℓ - (m + 1) = ℓ'' by omega, hC'', hC, one_pow, mul_one]
      rw [hthr''] at hthr1
      push_cast at hthr1
      have hbig'' : 4 * ((m : ℝ) + 1) * exp (k / 200) ≤ C'' := by
        refine (hbig m hmk).trans ((Real.exp_le_exp.2 ?_).trans (hC'' ▸ exp_le_choose
          (hγ'' ▸ (by linarith : γ'' ≤ 1 / 5))))
        have hkℓ''0 : (0 : ℝ) < k + ℓ'' := by positivity
        have : γ'' * k ≤ ℓ'' := by
          rw [hγ'', div_mul_eq_mul_div, div_le_iff₀ hkℓ''0]
          have := mul_nonneg (Nat.cast_nonneg ℓ'' : (0:ℝ) ≤ ℓ'') (Nat.cast_nonneg ℓ'' : (0:ℝ) ≤ ℓ'')
          linarith
        have := mul_le_mul_of_nonneg_right hγ''20 hk0.le
        linarith
      exact thm101_b hC0 hC''0 hn0 hthr1 (lt_of_lt_of_le hU'' h91'') hγ''lb hγ5 hk0 hbig''
  linarith

end ExponentialRamsey
