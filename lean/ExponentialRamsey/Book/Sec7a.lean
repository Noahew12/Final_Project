/-
# Section 7, part 1: large jumps in the height are rare

* `sum_height_le`: equations (29), (30), (32): `∑_{i ∈ R ∪ S} (h(p_i) - h(p_{i-2})) ≤ o(k)`;
* `card_jumps_le`: the common argument behind Lemmas 7.5 and 7.10;
* `lemma_7_5`: [paper: Lemma 7.5] `|S \ S*| ≤ 3 ε^{1/4} k`;
* `lemma_7_10`: [paper: Lemma 7.10].
-/
import ExponentialRamsey.Book.Sec65

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- Telescoping: `∑_{i=1}^{n} (f i - f (i-1)) = f n - f 0`. -/
theorem sum_Icc_sub (f : ℕ → ℝ) : ∀ n : ℕ, ∑ i ∈ Icc 1 n, (f i - f (i - 1)) = f n - f 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega), ih, Nat.add_sub_cancel]; ring

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- `h_i = h(p_i)`, as a real number. -/
noncomputable def hgt (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℝ :=
  height k ini.p (state k ℓ μ ini i).p

/-- The set `S*` of moderate density-boost steps, (26). -/
noncomputable def moderateSteps (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : Finset ℕ := by
  classical
  exact (densitySteps k ℓ μ ini).filter fun i =>
    hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1) ≤ eps k ^ (-(1 / 4 : ℝ))

theorem mem_moderateSteps {i : ℕ} : i ∈ moderateSteps k ℓ μ ini ↔
    i ∈ densitySteps k ℓ μ ini ∧ hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1) ≤ eps k ^ (-(1 / 4 : ℝ)) := by
  classical
  unfold moderateSteps; rw [Finset.mem_filter]

theorem moderateSteps_subset : moderateSteps k ℓ μ ini ⊆ densitySteps k ℓ μ ini :=
  fun _ hi => (mem_moderateSteps.1 hi).1

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem hgt_mono_deg {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    hgt k ℓ μ ini (i - 1) ≤ hgt k ℓ μ ini i := by
  unfold hgt; exact_mod_cast C.lemma_6_5_deg hi

/-- The sum of the height changes over pairs of steps `(i - 1, i)` with `i ∈ R ∪ B ∪ S` is at
most the total change `h(p_m) - h(p_0)`, by (30). -/
theorem sum_main_hgt_le :
    ∑ i ∈ mainSteps k ℓ μ ini, (hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) ≤
      hgt k ℓ μ ini (finalStep k ℓ μ ini) - hgt k ℓ μ ini 0 := by
  classical
  set f := hgt k ℓ μ ini
  have hsplit : ∀ i, f i - f (i - 1 - 1) = (f i - f (i - 1)) + (f (i - 1) - f (i - 1 - 1)) := by
    intro i; ring
  simp_rw [hsplit]
  rw [Finset.sum_add_distrib]
  -- the second sum is over `D' = {i - 1 : i ∈ main} ⊆ D`
  have h2 : ∑ i ∈ mainSteps k ℓ μ ini, (f (i - 1) - f (i - 1 - 1)) ≤
      ∑ j ∈ degSteps k ℓ μ ini, (f j - f (j - 1)) := by
    have hinj : Set.InjOn (· - 1) (mainSteps k ℓ μ ini : Set ℕ) := by
      intro a ha b hb hab
      have := two_le_of_mem_mainSteps ha; have := two_le_of_mem_mainSteps hb
      simp only at hab; omega
    rw [← Finset.sum_image (f := fun j => f j - f (j - 1)) hinj]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro j hj
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
      exact sub_one_mem_degSteps hi
    · intro j hj _
      have := C.hgt_mono_deg hj; linarith
  have htot := sum_Icc_sub f (finalStep k ℓ μ ini)
  rw [← degSteps_union_mainSteps, Finset.sum_union disjoint_degSteps_mainSteps] at htot
  linarith

/-- The big blue steps decrease the height by at most `(2ε^{-1/2} + 1)|B|` in total (32). -/
theorem sum_blue_hgt_ge :
    -((2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * #(bigBlueSteps k ℓ μ ini)) ≤
      ∑ i ∈ bigBlueSteps k ℓ μ ini, (hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) := by
  rw [← neg_mul, mul_comm, ← nsmul_eq_mul, ← Finset.sum_const]
  apply Finset.sum_le_sum
  intro i hi
  have := C.lemma_6_5_blue hi
  unfold hgt; linarith

/-- Equations (29), (30), (32) combined:
`∑_{i ∈ R ∪ S} (h(p_i) - h(p_{i-2})) ≤ h(p_m) - h(p_0) + (2ε^{-1/2} + 1) |B|`. -/
theorem sum_redOrDensity_hgt_le :
    ∑ i ∈ redOrDensitySteps k ℓ μ ini, (hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) ≤
      hgt k ℓ μ ini (finalStep k ℓ μ ini) - hgt k ℓ μ ini 0 +
        (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * #(bigBlueSteps k ℓ μ ini) := by
  have h1 := C.sum_main_hgt_le
  have h2 := C.sum_blue_hgt_ge
  rw [← bigBlueSteps_union_redOrDensitySteps,
    Finset.sum_union disjoint_bigBlueSteps_redOrDensitySteps] at h1
  linarith

/-- The common counting argument of Lemmas 7.5 and 7.10: if every step `i` of a set
`T ⊆ R ∪ S` has `h(p_i) - h(p_{i-2}) ≥ J - 2·[i ∈ R]`, then
`J |T| ≤ 2t + h(p_m) - h(p_0) + (2ε^{-1/2} + 1)|B|`. -/
theorem card_jumps_le {T : Finset ℕ} (hT : T ⊆ redOrDensitySteps k ℓ μ ini) {J : ℝ} (hJ : 0 ≤ J)
    (hjump : ∀ i ∈ T, J - (if i ∈ redSteps k ℓ μ ini then 2 else 0) ≤
      hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) :
    J * #T ≤ 2 * #(redSteps k ℓ μ ini) + (hgt k ℓ μ ini (finalStep k ℓ μ ini) - hgt k ℓ μ ini 0) +
      (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * #(bigBlueSteps k ℓ μ ini) := by
  classical
  have hlow : ∀ i ∈ redOrDensitySteps k ℓ μ ini,
      (if i ∈ T then J else 0) - (if i ∈ redSteps k ℓ μ ini then 2 else 0) ≤
        hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1) := by
    intro i hi
    by_cases hiT : i ∈ T
    · rw [if_pos hiT]; exact hjump i hiT
    rw [if_neg hiT, zero_sub]
    split_ifs with hR
    · -- `i ∈ R \ T`: `h_i ≥ h_{i-1} - 2 ≥ h_{i-2} - 2`
      have h1 := C.lemma_6_5_red hR
      have h2 := C.hgt_mono_deg (sub_one_mem_degSteps (redOrDensitySteps_subset hi))
      unfold hgt at h2 ⊢
      have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
          height k ini.p (state k ℓ μ ini i).p + 2 := by exact_mod_cast h1
      linarith
    · -- `i ∈ S \ T`
      rw [neg_zero]
      have hS : i ∈ densitySteps k ℓ μ ini := by
        rw [← redSteps_union_densitySteps, Finset.mem_union] at hi
        tauto
      have h1 := C.lemma_6_5_density hS
      have h2 := C.hgt_mono_deg (sub_one_mem_degSteps (redOrDensitySteps_subset hi))
      unfold hgt at h2 ⊢
      have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
          height k ini.p (state k ℓ μ ini i).p := by exact_mod_cast h1
      linarith
  have hsum := Finset.sum_le_sum hlow
  rw [Finset.sum_sub_distrib, ← Finset.sum_filter, ← Finset.sum_filter, Finset.sum_const,
    Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul] at hsum
  have hTf : (redOrDensitySteps k ℓ μ ini).filter (· ∈ T) = T :=
    Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2 hT)
  have hRf : (redOrDensitySteps k ℓ μ ini).filter (· ∈ redSteps k ℓ μ ini) = redSteps k ℓ μ ini :=
    Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2 redSteps_subset)
  rw [hTf, hRf] at hsum
  have := C.sum_redOrDensity_hgt_le
  nlinarith

/-- The total height change is at most `2 log k / ε`. -/
theorem hgt_final_sub_le :
    hgt k ℓ μ ini (finalStep k ℓ μ ini) - hgt k ℓ μ ini 0 ≤ 2 * Real.log k / eps k := by
  have h1 := height_le_log (p₀ := ini.p) (p := (state k ℓ μ ini (finalStep k ℓ μ ini)).p)
    C.one_le_k (p_le_one _) C.inv_k_le_p₀
  have h0 : (1 : ℝ) ≤ hgt k ℓ μ ini 0 := by unfold hgt; exact_mod_cast one_le_height
  unfold hgt at h0 ⊢
  linarith

/-- The bound `|T| ≤ 3 ε^{1/4} k` for a set of steps with jumps `≥ ε^{-1/4}`
(from `card_jumps_le` and the numerical condition `jump_bound`). -/
theorem card_jumps_le' {T : Finset ℕ} (hT : T ⊆ redOrDensitySteps k ℓ μ ini)
    (hjump : ∀ i ∈ T, eps k ^ (-(1 / 4 : ℝ)) - (if i ∈ redSteps k ℓ μ ini then 2 else 0) ≤
      hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) :
    (#T : ℝ) ≤ 3 * eps k ^ (1 / 4 : ℝ) * k := by
  have hε := C.eps_pos
  have hJ : 0 ≤ eps k ^ (-(1 / 4 : ℝ)) := Real.rpow_nonneg hε.le _
  have h1 := C.card_jumps_le hT hJ hjump
  have ht : (#(redSteps k ℓ μ ini) : ℝ) ≤ k := by
    exact_mod_cast (card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red).le
  have hB := C.card_bigBlueSteps_le
  have hℓ : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
    Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast C.ℓ_le) (by norm_num)
  have h2 := C.hgt_final_sub_le
  have hK : 0 ≤ 2 * eps k ^ (-(1 / 2 : ℝ)) + 1 := by
    have := Real.rpow_nonneg hε.le (-(1 / 2 : ℝ)); linarith
  have hnum := C.num.jump_bound
  -- `ε^{-1/4} |T| ≤ 2k + 2 log k/ε + (2ε^{-1/2} + 1) k^{3/4} ≤ 3k`
  have h3 : eps k ^ (-(1 / 4 : ℝ)) * #T ≤ 3 * k := by
    have hBk : (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * #(bigBlueSteps k ℓ μ ini) ≤
        (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * (k : ℝ) ^ (3 / 4 : ℝ) :=
      mul_le_mul_of_nonneg_left (hB.trans hℓ) hK
    linarith
  have hinv : eps k ^ (1 / 4 : ℝ) * eps k ^ (-(1 / 4 : ℝ)) = 1 := by
    rw [← Real.rpow_add hε]; norm_num
  have h14 : 0 ≤ eps k ^ (1 / 4 : ℝ) := Real.rpow_nonneg hε.le _
  calc (#T : ℝ) = eps k ^ (1 / 4 : ℝ) * (eps k ^ (-(1 / 4 : ℝ)) * #T) := by
        rw [← mul_assoc, hinv, one_mul]
    _ ≤ eps k ^ (1 / 4 : ℝ) * (3 * k) := mul_le_mul_of_nonneg_left h3 h14
    _ = 3 * eps k ^ (1 / 4 : ℝ) * k := by ring

/-- [paper: Lemma 7.5] `|S \ S*| ≤ 3 ε^{1/4} k`. -/
theorem lemma_7_5 :
    (#(densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini) : ℝ) ≤ 3 * eps k ^ (1 / 4 : ℝ) * k := by
  apply C.card_jumps_le' (Finset.sdiff_subset.trans densitySteps_subset)
  intro i hi
  rw [Finset.mem_sdiff, mem_moderateSteps] at hi
  have hnR : i ∉ redSteps k ℓ μ ini := fun h =>
    Finset.disjoint_left.1 disjoint_redSteps_densitySteps h hi.1
  rw [if_neg hnR, sub_zero]
  have h1 : eps k ^ (-(1 / 4 : ℝ)) < hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1) := by
    push Not at hi; exact hi.2 hi.1
  have h2 := C.hgt_mono_deg (sub_one_mem_degSteps (redOrDensitySteps_subset
    (densitySteps_subset hi.1)))
  linarith

/-- [paper: Lemma 7.10]
`|{i ∈ R ∪ S : h(p_{i-1}) ≥ h(p_{i-2}) + ε^{-1/4}}| ≤ 3 ε^{1/4} k`. -/
theorem lemma_7_10 :
    (#((redOrDensitySteps k ℓ μ ini).filter fun i =>
      hgt k ℓ μ ini (i - 1 - 1) + eps k ^ (-(1 / 4 : ℝ)) ≤ hgt k ℓ μ ini (i - 1)) : ℝ) ≤
      3 * eps k ^ (1 / 4 : ℝ) * k := by
  apply C.card_jumps_le' (Finset.filter_subset _ _)
  intro i hi
  rw [Finset.mem_filter] at hi
  split_ifs with hR
  · have h1 := C.lemma_6_5_red hR
    have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
        height k ini.p (state k ℓ μ ini i).p + 2 := by exact_mod_cast h1
    unfold hgt at hi ⊢
    linarith
  · have hS : i ∈ densitySteps k ℓ μ ini := by
      have := hi.1
      rw [← redSteps_union_densitySteps, Finset.mem_union] at this
      tauto
    have h1 := C.lemma_6_5_density hS
    have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
        height k ini.p (state k ℓ μ ini i).p := by exact_mod_cast h1
    unfold hgt at hi ⊢
    linarith

end Context

end ExponentialRamsey
