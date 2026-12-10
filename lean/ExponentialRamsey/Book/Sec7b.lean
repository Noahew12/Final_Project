/-
# Section 7, part 2: degree regularisation steps

* `lemma_7_8`:  [paper: Lemma 7.8]  `|X_i| ≥ |X_{i-1}| / k²` for `i ∈ D`;
* `lemma_7_9`:  [paper: Lemma 7.9];
* `lemma_7_11`: [paper: Lemma 7.11];
* `lemma_7_12`: [paper: Lemma 7.12].
-/
import ExponentialRamsey.Book.Sec7a

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- For a quantity `f` which does not decrease in degree regularisation steps,
`∑_{i ∈ R ∪ B ∪ S} (f i - f (i - 2)) ≤ f m - f 0`. -/
theorem sum_main_le (f : ℕ → ℝ)
    (hf : ∀ i ∈ degSteps k ℓ μ ini, f (i - 1) ≤ f i) :
    ∑ i ∈ mainSteps k ℓ μ ini, (f i - f (i - 1 - 1)) ≤ f (finalStep k ℓ μ ini) - f 0 := by
  classical
  have hsplit : ∀ i, f i - f (i - 1 - 1) = (f i - f (i - 1)) + (f (i - 1) - f (i - 1 - 1)) := by
    intro i; ring
  simp_rw [hsplit]
  rw [Finset.sum_add_distrib]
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
      have := hf j hj; linarith
  have htot := sum_Icc_sub f (finalStep k ℓ μ ini)
  rw [← degSteps_union_mainSteps, Finset.sum_union disjoint_degSteps_mainSteps] at htot
  linarith

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

/-- [paper: Lemma 7.8] `|X_i| ≥ |X_{i-1}| / k²` for `i ∈ D`. -/
theorem lemma_7_8 {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (#(state k ℓ μ ini (i - 1)).X : ℝ) ≤ (k : ℝ) ^ 2 * #(state k ℓ μ ini i).X := by
  obtain ⟨hne, h⟩ := C.obs_7_7 hi
  set Xp := (state k ℓ μ ini (i - 1)).X
  set Xi := (state k ℓ μ ini i).X
  have hsub : Xi ⊆ Xp := X_subset_of_mem_degSteps hi
  have hXi : (0 : ℝ) < #Xi := by exact_mod_cast hne.card_pos
  have hk := C.k_pos
  have hε := C.eps_pos
  -- `ε^{-1/2} α ≥ ε^{1/2}/k ≥ 2/k²`
  have hα : 2 / (k : ℝ) ^ 2 ≤ eps k ^ (-(1 / 2 : ℝ)) *
      alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) := by
    have h1 := eps_div_le_alpha_height (p₀ := ini.p) (p := (state k ℓ μ ini (i - 1)).p) C.one_le_k
    have h2 : eps k ^ (-(1 / 2 : ℝ)) * (eps k / k) = eps k ^ (1 / 2 : ℝ) / k := by
      rw [← mul_div_assoc, eps_rpow_neg_half_mul_self C.one_le_k]
    calc 2 / (k : ℝ) ^ 2 ≤ eps k ^ (1 / 2 : ℝ) / k := C.num.n78
      _ = eps k ^ (-(1 / 2 : ℝ)) * (eps k / k) := h2.symm
      _ ≤ _ := mul_le_mul_of_nonneg_left h1 (Real.rpow_nonneg hε.le _)
  have hp1 := p_le_one (state k ℓ μ ini i)
  have hp0 := p_nonneg (state k ℓ μ ini (i - 1))
  have hdiff : (#(Xp \ Xi) : ℝ) * (2 / (k : ℝ) ^ 2) ≤ #Xi := by
    have h3 : (#(Xp \ Xi) : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) *
        alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p)) / #Xi ≤ 1 := by linarith
    rw [div_le_one hXi] at h3
    exact le_trans (mul_le_mul_of_nonneg_left hα (Nat.cast_nonneg _)) h3
  have hcard : (#Xp : ℝ) = #Xi + #(Xp \ Xi) := by
    rw [Finset.card_sdiff_of_subset hsub, Nat.cast_sub (Finset.card_le_card hsub)]; ring
  have hk2 : (2 : ℝ) ≤ (k : ℝ) ^ 2 := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast le_trans (by norm_num) C.num.k_ge
    nlinarith
  have : (#(Xp \ Xi) : ℝ) ≤ (k : ℝ) ^ 2 / 2 * #Xi := by
    have e : (#(Xp \ Xi) : ℝ) = #(Xp \ Xi) * (2 / (k : ℝ) ^ 2) * ((k : ℝ) ^ 2 / 2) := by
      field_simp
    rw [e]
    have := mul_le_mul_of_nonneg_right hdiff (show 0 ≤ (k : ℝ) ^ 2 / 2 by positivity)
    linarith
  nlinarith

/-- [paper: Lemma 7.9] If `i ∈ D`, `p_{i-1} ≥ p₀` and `h(p_i) ≤ h(p_{i-1}) + ε^{-1/4}`, then
`|X_i| ≥ (1 - 2ε^{1/4}) |X_{i-1}|`. -/
theorem lemma_7_9 {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) (hp : ini.p ≤ (state k ℓ μ ini (i - 1)).p)
    (hh : hgt k ℓ μ ini i ≤ hgt k ℓ μ ini (i - 1) + eps k ^ (-(1 / 4 : ℝ))) :
    (1 - 2 * eps k ^ (1 / 4 : ℝ)) * #(state k ℓ μ ini (i - 1)).X ≤ #(state k ℓ μ ini i).X := by
  obtain ⟨hne, h77⟩ := C.obs_7_7 hi
  set Xp := (state k ℓ μ ini (i - 1)).X
  set Xi := (state k ℓ μ ini i).X
  set pp := (state k ℓ μ ini (i - 1)).p
  set pi := (state k ℓ μ ini i).p
  set h := height k ini.p pp
  set h' := height k ini.p pi
  have hsub : Xi ⊆ Xp := X_subset_of_mem_degSteps hi
  have hXi : (0 : ℝ) < #Xi := by exact_mod_cast hne.card_pos
  have hk := C.k_pos
  have hε := C.eps_pos
  have hmono : pp ≤ pi := C.lemma_6_4_deg hi
  have hhh : h ≤ h' := height_mono C.one_le_k hmono
  -- `p_i - p_{i-1} ≤ q_{h'} - q_{h-1} ≤ 2 ε^{-1/4} α_h`
  have hq1 : pi ≤ qh k ini.p h' := le_qh_height C.one_le_k
  have hq2 : qh k ini.p (h - 1) ≤ pp := qh_height_sub_one_le C.one_le_k hp
  have hh1 : 1 ≤ h := one_le_height
  have hdiff : qh k ini.p h' - qh k ini.p (h - 1) =
      alpha k h / eps k * ((1 + eps k) ^ (h' - h + 1) - 1) := by
    simp only [qh, alpha]
    have : (1 + eps k) ^ h' = (1 + eps k) ^ (h - 1) * (1 + eps k) ^ (h' - h + 1) := by
      rw [← pow_add]; congr 1; omega
    rw [this]
    field_simp
    ring
  have hpow : (1 + eps k) ^ (h' - h + 1) ≤ 1 + 2 * eps k ^ (3 / 4 : ℝ) := by
    refine le_trans ?_ C.num.n79
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le (by linarith)
    have : ((h' - h + 1 : ℕ) : ℝ) = h' - h + 1 := by
      rw [Nat.cast_add, Nat.cast_sub hhh]; push_cast; ring
    rw [this]
    unfold hgt at hh
    linarith
  have hαpos : 0 < alpha k h := alpha_pos C.one_le_k h
  have hup : pi - pp ≤ 2 * eps k ^ (-(1 / 4 : ℝ)) * alpha k h := by
    have h1 : pi - pp ≤ alpha k h / eps k * (2 * eps k ^ (3 / 4 : ℝ)) := by
      have := mul_le_mul_of_nonneg_left (sub_le_sub_right hpow 1)
        (show 0 ≤ alpha k h / eps k by positivity)
      rw [← hdiff] at this
      linarith
    have h2 : alpha k h / eps k * (2 * eps k ^ (3 / 4 : ℝ)) =
        2 * eps k ^ (-(1 / 4 : ℝ)) * alpha k h := by
      have : eps k ^ (3 / 4 : ℝ) / eps k = eps k ^ (-(1 / 4 : ℝ)) := by
        rw [div_eq_iff hε.ne', ← Real.rpow_add_one hε.ne']; norm_num
      rw [← this]; ring
    linarith
  -- combine with Observation 7.7
  have hK : eps k ^ (-(1 / 2 : ℝ)) * alpha k h > 0 := by positivity
  have h3 : (#(Xp \ Xi) : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) / #Xi ≤
      2 * eps k ^ (-(1 / 4 : ℝ)) * alpha k h := by linarith
  rw [div_le_iff₀ hXi] at h3
  -- `|X_{i-1} \ X_i| ≤ 2ε^{1/4} |X_i|`
  have h4 : (#(Xp \ Xi) : ℝ) ≤ 2 * eps k ^ (1 / 4 : ℝ) * #Xi := by
    have e : 2 * eps k ^ (-(1 / 4 : ℝ)) * alpha k h * #Xi =
        (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * (2 * eps k ^ (1 / 4 : ℝ) * #Xi) := by
      have : eps k ^ (-(1 / 4 : ℝ)) = eps k ^ (-(1 / 2 : ℝ)) * eps k ^ (1 / 4 : ℝ) := by
        rw [← Real.rpow_add hε]; norm_num
      rw [this]; ring
    rw [e] at h3
    have h3' : (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * #(Xp \ Xi) ≤
        (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * (2 * eps k ^ (1 / 4 : ℝ) * #Xi) := by linarith
    exact le_of_mul_le_mul_left h3' hK
  have hcard : (#Xp : ℝ) = #Xi + #(Xp \ Xi) := by
    rw [Finset.card_sdiff_of_subset hsub, Nat.cast_sub (Finset.card_le_card hsub)]; ring
  have h5 : (#Xi : ℝ) ≤ #Xp := by rw [hcard]; linarith [Nat.cast_nonneg (α := ℝ) #(Xp \ Xi)]
  have h14 : 0 ≤ eps k ^ (1 / 4 : ℝ) := Real.rpow_nonneg hε.le _
  nlinarith

/-- `q* = p₀ + ε^{-1/4} α₁`, the threshold in the proof of Lemma 7.11. -/
noncomputable def qstar (k : ℕ) (ini : Config G) : ℝ := ini.p + eps k ^ (-(1 / 4 : ℝ)) * alpha k 1

omit C in
theorem height_qstar_le (hk : 1 ≤ k) :
    height k ini.p (qstar k ini) ≤ ⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ := by
  have hε := ExponentialRamsey.eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have h1 : 1 ≤ ⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ := by
    rw [Nat.one_le_ceil_iff]; positivity
  apply height_le hk h1
  refine le_trans ?_ (qh_ge hk _)
  unfold qstar
  rw [alpha_one]
  have := Nat.le_ceil (eps k ^ (-(1 / 4 : ℝ)))
  have : eps k ^ (-(1 / 4 : ℝ)) * (eps k / k) ≤ ⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ * eps k / k := by
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_right this (by positivity)
  linarith

/-- [paper: Lemma 7.11]
`|{i ∈ R ∪ S : p_{i-1} ≥ p_{i-2} + ε^{-1/4} α₁ and p_{i-2} ≤ p₀}| ≤ 4 ε^{1/4} k`. -/
theorem lemma_7_11 :
    (#((redOrDensitySteps k ℓ μ ini).filter fun i =>
      (state k ℓ μ ini (i - 1 - 1)).p + eps k ^ (-(1 / 4 : ℝ)) * alpha k 1 ≤
        (state k ℓ μ ini (i - 1)).p ∧ (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p) : ℝ) ≤
      4 * eps k ^ (1 / 4 : ℝ) * k := by
  classical
  set T := (redOrDensitySteps k ℓ μ ini).filter fun i =>
      (state k ℓ μ ini (i - 1 - 1)).p + eps k ^ (-(1 / 4 : ℝ)) * alpha k 1 ≤
        (state k ℓ μ ini (i - 1)).p ∧ (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p with hT
  set q := qstar k ini
  set f : ℕ → ℝ := fun i => min (state k ℓ μ ini i).p q
  set H0 := ⌈eps k ^ (-(1 / 4 : ℝ))⌉₊
  set K0 := ⌈2 * eps k ^ (-(1 / 2 : ℝ))⌉₊
  set A := alpha k (H0 + 2)
  set AB := eps k ^ (-(1 / 2 : ℝ)) * alpha k (H0 + K0 + 1)
  set J := eps k ^ (-(1 / 4 : ℝ)) * alpha k 1
  have hε := C.eps_pos
  have hk := C.k_pos
  have hJ : 0 < J := by have := alpha_pos C.one_le_k 1; positivity
  have hH : height k ini.p q ≤ H0 := height_qstar_le C.one_le_k
  -- the steps
  have hD : ∀ i ∈ degSteps k ℓ μ ini, f (i - 1) ≤ f i := fun i hi =>
    min_le_min_right _ (C.lemma_6_4_deg hi)
  have hS : ∀ i ∈ densitySteps k ℓ μ ini, f (i - 1) ≤ f i := fun i hi =>
    min_le_min_right _ (C.lemma_6_4_density hi)
  have hheight : ∀ i, (state k ℓ μ ini i).p < q → height k ini.p (state k ℓ μ ini i).p ≤ H0 :=
    fun i hi => (height_mono C.one_le_k hi.le).trans hH
  have hR : ∀ i ∈ redSteps k ℓ μ ini, f (i - 1) - A ≤ f i := by
    intro i hi
    by_cases hq : q ≤ (state k ℓ μ ini i).p
    · have : f i = q := min_eq_right hq
      have : f (i - 1) ≤ q := min_le_right _ _
      have : 0 ≤ A := alpha_nonneg _
      linarith
    push Not at hq
    have h1 := C.lemma_6_4_red hi
    have h2 := C.lemma_6_5_red hi
    have h3 := hheight i hq
    have h4 : alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤ A :=
      alpha_mono C.one_le_k (by omega)
    have : f i = (state k ℓ μ ini i).p := min_eq_left hq.le
    have : f (i - 1) ≤ (state k ℓ μ ini (i - 1)).p := min_le_left _ _
    linarith
  have hB : ∀ i ∈ bigBlueSteps k ℓ μ ini, f (i - 1 - 1) - AB ≤ f i := by
    intro i hi
    by_cases hq : q ≤ (state k ℓ μ ini i).p
    · have : f i = q := min_eq_right hq
      have : f (i - 1 - 1) ≤ q := min_le_right _ _
      have : 0 ≤ AB := mul_nonneg (Real.rpow_nonneg hε.le _) (alpha_nonneg _)
      linarith
    push Not at hq
    have h1 := C.lemma_6_4_blue hi
    have h2 := C.lemma_6_5_blue hi
    have h3 := hheight i hq
    have h5 : height k ini.p (state k ℓ μ ini (i - 1 - 1)).p ≤ H0 + K0 + 1 := by
      have : (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p : ℝ) ≤ H0 + K0 + 1 := by
        have h6 : (height k ini.p (state k ℓ μ ini i).p : ℝ) ≤ H0 := by exact_mod_cast h3
        have h7 : 2 * eps k ^ (-(1 / 2 : ℝ)) ≤ K0 := Nat.le_ceil _
        linarith
      exact_mod_cast this
    have h4 : eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p) ≤
        AB := mul_le_mul_of_nonneg_left (alpha_mono C.one_le_k h5) (Real.rpow_nonneg hε.le _)
    have : f i = (state k ℓ μ ini i).p := min_eq_left hq.le
    have : f (i - 1 - 1) ≤ (state k ℓ μ ini (i - 1 - 1)).p := min_le_left _ _
    linarith
  -- lower bound for the sum over main steps
  have hlow : ∀ i ∈ mainSteps k ℓ μ ini,
      (if i ∈ T then J else 0) - (if i ∈ redSteps k ℓ μ ini then A else 0) -
        (if i ∈ bigBlueSteps k ℓ μ ini then AB else 0) ≤ f i - f (i - 1 - 1) := by
    intro i hi
    have hDi := sub_one_mem_degSteps hi
    have hfD := hD _ hDi
    have hTbound : (if i ∈ T then J else 0) ≤ f (i - 1) - f (i - 1 - 1) := by
      split_ifs with hiT
      · rw [hT, Finset.mem_filter] at hiT
        obtain ⟨-, h1, h2⟩ := hiT
        have hq0 : (state k ℓ μ ini (i - 1 - 1)).p + J ≤ q := by
          show _ ≤ qstar k ini; unfold qstar; linarith
        have : f (i - 1 - 1) = (state k ℓ μ ini (i - 1 - 1)).p :=
          min_eq_left (by linarith)
        rw [this]
        have : (state k ℓ μ ini (i - 1 - 1)).p + J ≤ f (i - 1) := le_min h1 hq0
        linarith
      · linarith
    rcases step_cases (mainSteps_subset_Icc hi) with h | h | h | h
    · exact absurd hi (Finset.disjoint_left.1 disjoint_degSteps_mainSteps h)
    · have hnT : i ∉ T := fun hiT => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps h (Finset.filter_subset _ _ hiT)
      have hnR : i ∉ redSteps k ℓ μ ini := fun hr => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps h (redSteps_subset hr)
      rw [if_neg hnT, if_neg hnR, if_pos h]
      have := hB i h; linarith
    · have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
      rw [if_pos h, if_neg hnB]
      have := hR i h; linarith
    · have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps hb (densitySteps_subset h)
      have hnR : i ∉ redSteps k ℓ μ ini := fun hr => Finset.disjoint_left.1
        disjoint_redSteps_densitySteps hr h
      rw [if_neg hnR, if_neg hnB]
      have := hS i h; linarith
  have hsum := Finset.sum_le_sum hlow
  have hup := sum_main_le (ini := ini) (k := k) (ℓ := ℓ) (μ := μ) f hD
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.sum_filter, ← Finset.sum_filter,
    ← Finset.sum_filter, Finset.sum_const, Finset.sum_const, Finset.sum_const, nsmul_eq_mul,
    nsmul_eq_mul, nsmul_eq_mul] at hsum
  have hTf : (mainSteps k ℓ μ ini).filter (· ∈ T) = T :=
    Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2
      ((Finset.filter_subset _ _).trans redOrDensitySteps_subset))
  have hRf : (mainSteps k ℓ μ ini).filter (· ∈ redSteps k ℓ μ ini) = redSteps k ℓ μ ini :=
    Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2
      (redSteps_subset.trans redOrDensitySteps_subset))
  have hBf : (mainSteps k ℓ μ ini).filter (· ∈ bigBlueSteps k ℓ μ ini) = bigBlueSteps k ℓ μ ini :=
    Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2 bigBlueSteps_subset)
  rw [hTf, hRf, hBf] at hsum
  -- `f m - f 0 ≤ q - p₀ = J`
  have hfm : f (finalStep k ℓ μ ini) ≤ q := min_le_right _ _
  have hf0 : f 0 = ini.p := by
    show min (state k ℓ μ ini 0).p q = ini.p
    rw [state_zero]; apply min_eq_left
    show ini.p ≤ qstar k ini; unfold qstar; linarith
  have hqJ : q - ini.p = J := by show qstar k ini - ini.p = J; unfold qstar; ring
  -- the error terms
  have ht : (#(redSteps k ℓ μ ini) : ℝ) ≤ k := by
    exact_mod_cast (card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red).le
  have hAt : (#(redSteps k ℓ μ ini) : ℝ) * A ≤ 2 * eps k := by
    have hA : A ≤ 2 * eps k / k := by
      show eps k * (1 + eps k) ^ (H0 + 2 - 1) / k ≤ 2 * eps k / k
      rw [show H0 + 2 - 1 = H0 + 1 by omega]
      apply div_le_div_of_nonneg_right _ hk.le
      have := C.num.n711a
      nlinarith
    calc (#(redSteps k ℓ μ ini) : ℝ) * A ≤ k * (2 * eps k / k) :=
          mul_le_mul ht hA (alpha_nonneg _) hk.le
      _ = 2 * eps k := by field_simp
  have hABB : (#(bigBlueSteps k ℓ μ ini) : ℝ) * AB ≤ eps k := by
    have hBk : (#(bigBlueSteps k ℓ μ ini) : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
      C.card_bigBlueSteps_le.trans (Real.rpow_le_rpow (Nat.cast_nonneg _)
        (by exact_mod_cast C.ℓ_le) (by norm_num))
    have hAB : AB = eps k ^ (1 / 2 : ℝ) * (1 + eps k) ^ (H0 + K0) / k := by
      show eps k ^ (-(1 / 2 : ℝ)) * (eps k * (1 + eps k) ^ (H0 + K0 + 1 - 1) / k) = _
      rw [show H0 + K0 + 1 - 1 = H0 + K0 by omega, ← mul_div_assoc, ← mul_assoc,
        eps_rpow_neg_half_mul_self C.one_le_k]
    have hAB0 : 0 ≤ AB := mul_nonneg (Real.rpow_nonneg hε.le _) (alpha_nonneg _)
    calc (#(bigBlueSteps k ℓ μ ini) : ℝ) * AB ≤ (k : ℝ) ^ (3 / 4 : ℝ) * AB :=
          mul_le_mul_of_nonneg_right hBk hAB0
      _ = eps k ^ (1 / 2 : ℝ) * (1 + eps k) ^ (H0 + K0) * (k : ℝ) ^ (3 / 4 : ℝ) / k := by
          rw [hAB]; ring
      _ ≤ eps k := C.num.n711b
  -- conclude
  have hmain : J * #T ≤ J + 3 * eps k := by linarith
  have hJeq : J = eps k ^ (3 / 4 : ℝ) / k := by
    show eps k ^ (-(1 / 4 : ℝ)) * alpha k 1 = _
    rw [alpha_one, ← mul_div_assoc]
    congr 1
    rw [← Real.rpow_add_one hε.ne']; norm_num
  have h3 : 3 * eps k / J = 3 * eps k ^ (1 / 4 : ℝ) * k := by
    rw [hJeq]
    have hsplit : eps k ^ (1 / 4 : ℝ) * eps k ^ (3 / 4 : ℝ) = eps k := by
      rw [← Real.rpow_add hε]; norm_num
    have h34 : 0 < eps k ^ (3 / 4 : ℝ) := Real.rpow_pos_of_pos hε _
    rw [div_div_eq_mul_div, div_eq_iff h34.ne']
    calc 3 * eps k * k = 3 * (eps k ^ (1 / 4 : ℝ) * eps k ^ (3 / 4 : ℝ)) * k := by rw [hsplit]
      _ = 3 * eps k ^ (1 / 4 : ℝ) * k * eps k ^ (3 / 4 : ℝ) := by ring
  have hT1 : (#T : ℝ) ≤ 1 + 3 * eps k / J := by
    have : (#T : ℝ) ≤ (J + 3 * eps k) / J := by rw [le_div_iff₀ hJ]; linarith
    rw [add_div, div_self hJ.ne'] at this
    exact this
  rw [h3] at hT1
  linarith [C.num.n711c]

/-- [paper: Lemma 7.12]
`|{i ∈ R ∪ S : |X_{i-1}| < (1 - 2ε^{1/4}) |X_{i-2}|}| ≤ 7 ε^{1/4} k`. -/
theorem lemma_7_12 :
    (#((redOrDensitySteps k ℓ μ ini).filter fun i =>
      (#(state k ℓ μ ini (i - 1)).X : ℝ) < (1 - 2 * eps k ^ (1 / 4 : ℝ)) *
        #(state k ℓ μ ini (i - 1 - 1)).X) : ℝ) ≤ 7 * eps k ^ (1 / 4 : ℝ) * k := by
  classical
  set T := (redOrDensitySteps k ℓ μ ini).filter fun i =>
      (#(state k ℓ μ ini (i - 1)).X : ℝ) < (1 - 2 * eps k ^ (1 / 4 : ℝ)) *
        #(state k ℓ μ ini (i - 1 - 1)).X
  set T1 := (redOrDensitySteps k ℓ μ ini).filter fun i =>
      (state k ℓ μ ini (i - 1 - 1)).p + eps k ^ (-(1 / 4 : ℝ)) * alpha k 1 ≤
        (state k ℓ μ ini (i - 1)).p ∧ (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p
  set T2 := (redOrDensitySteps k ℓ μ ini).filter fun i =>
      hgt k ℓ μ ini (i - 1 - 1) + eps k ^ (-(1 / 4 : ℝ)) ≤ hgt k ℓ μ ini (i - 1)
  have hε := C.eps_pos
  have hsub : T ⊆ T1 ∪ T2 := by
    intro i hi
    rw [Finset.mem_filter] at hi
    obtain ⟨hRS, hX⟩ := hi
    have hmain := redOrDensitySteps_subset hRS
    have hD := sub_one_mem_degSteps hmain
    have hidx : i - 1 - 1 = (i - 1) - 1 := rfl
    rw [Finset.mem_union]
    by_cases hp : (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p
    · left
      rw [Finset.mem_filter]
      refine ⟨hRS, ?_, hp⟩
      -- Observation 7.7 at step `i - 1`
      obtain ⟨hne, h77⟩ := C.obs_7_7 hD
      set Xp := (state k ℓ μ ini (i - 1 - 1)).X
      set Xi := (state k ℓ μ ini (i - 1)).X
      have hsub' : Xi ⊆ Xp := X_subset_of_mem_degSteps hD
      have hXi : (0 : ℝ) < #Xi := by exact_mod_cast hne.card_pos
      have hcard : (#(Xp \ Xi) : ℝ) = #Xp - #Xi := by
        rw [Finset.card_sdiff_of_subset hsub', Nat.cast_sub (Finset.card_le_card hsub')]
      have h1 : 2 * eps k ^ (1 / 4 : ℝ) * #Xi ≤ #(Xp \ Xi) := by
        rw [hcard]
        have : (#Xi : ℝ) ≤ #Xp := by exact_mod_cast Finset.card_le_card hsub'
        have h14 : 0 ≤ eps k ^ (1 / 4 : ℝ) := Real.rpow_nonneg hε.le _
        nlinarith
      have hα := eps_div_le_alpha_height (p₀ := ini.p) (p := (state k ℓ μ ini (i - 1 - 1)).p)
        C.one_le_k
      rw [← alpha_one] at hα
      have hK0 : 0 ≤ eps k ^ (-(1 / 2 : ℝ)) := Real.rpow_nonneg hε.le _
      have h2 : 2 * eps k ^ (1 / 4 : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) * alpha k 1) ≤
          (#(Xp \ Xi) : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) *
            alpha k (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p)) / #Xi := by
        rw [le_div_iff₀ hXi]
        calc 2 * eps k ^ (1 / 4 : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) * alpha k 1) * #Xi
            = (2 * eps k ^ (1 / 4 : ℝ) * #Xi) * (eps k ^ (-(1 / 2 : ℝ)) * alpha k 1) := by ring
          _ ≤ #(Xp \ Xi) * (eps k ^ (-(1 / 2 : ℝ)) *
                alpha k (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p)) :=
              mul_le_mul h1 (mul_le_mul_of_nonneg_left hα hK0)
                (mul_nonneg hK0 (alpha_nonneg _)) (Nat.cast_nonneg _)
      have h3 : 2 * eps k ^ (1 / 4 : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) * alpha k 1) =
          2 * (eps k ^ (-(1 / 4 : ℝ)) * alpha k 1) := by
        have : eps k ^ (1 / 4 : ℝ) * eps k ^ (-(1 / 2 : ℝ)) = eps k ^ (-(1 / 4 : ℝ)) := by
          rw [← Real.rpow_add hε]; norm_num
        rw [← this]; ring
      have h4 : 0 ≤ eps k ^ (-(1 / 4 : ℝ)) * alpha k 1 :=
        mul_nonneg (Real.rpow_nonneg hε.le _) (alpha_nonneg _)
      rw [hidx] at h77 ⊢
      linarith
    · right
      rw [Finset.mem_filter]
      refine ⟨hRS, ?_⟩
      push Not at hp
      by_contra hh
      push Not at hh
      have := C.lemma_7_9 hD (by rw [hidx] at hp; exact hp.le) (by rw [hidx] at hh; exact hh.le)
      rw [hidx] at hX
      linarith
  have h1 := C.lemma_7_11
  have h2 := C.lemma_7_10
  calc (#T : ℝ) ≤ #(T1 ∪ T2) := by exact_mod_cast Finset.card_le_card hsub
    _ ≤ #T1 + #T2 := by exact_mod_cast Finset.card_union_le _ _
    _ ≤ 4 * eps k ^ (1 / 4 : ℝ) * k + 3 * eps k ^ (1 / 4 : ℝ) * k := add_le_add h1 h2
    _ = 7 * eps k ^ (1 / 4 : ℝ) * k := by ring

end Context

end ExponentialRamsey
