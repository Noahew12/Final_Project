/-
# Section 7, part 4: Lemma 7.1

`lemma_7_1`: `|X_m| ≥ E(k) µ^ℓ (1 - µ)^t (β/µ)^s |X_0|`, where `E(k) = errX k` collects the
losses of Lemmas 7.2 (red steps), 7.3 (big blue steps), 7.4 (density-boost steps) and
7.6 (degree regularisation steps).
-/
import ExponentialRamsey.Book.Sec7c

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- The error factor in Lemma 7.1 (a function of `k` only), which is `2^{-o(k)}`. -/
noncomputable def errX (k : ℕ) : ℝ :=
  (1 - 1 / (k : ℝ)) ^ k * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) *
    ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) *
    (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
    ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1))

/-- The factor by which `|X|` shrinks (at most) in step `i`. -/
noncomputable def cX (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℝ := by
  classical
  exact if i ∈ degSteps k ℓ μ ini then
      (if (1 - 2 * eps k ^ (1 / 4 : ℝ)) * #(state k ℓ μ ini (i - 1)).X ≤ #(state k ℓ μ ini i).X
        then 1 - 2 * eps k ^ (1 / 4 : ℝ) else 1 / (k : ℝ) ^ 2)
    else if i ∈ bigBlueSteps k ℓ μ ini then
      μ ^ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 / 2
    else if i ∈ redSteps k ℓ μ ini then (1 - μ) * (1 - 1 / (k : ℝ))
    else if h : i ∈ densitySteps k ℓ μ ini then beta (densitySteps_subset h)
    else 1

theorem rpow_neg_le_one_div_pow {a : ℝ} (ha : 1 ≤ a) {n : ℕ} {x : ℝ} (hx : (n : ℝ) ≤ x) :
    a ^ (-x) ≤ (1 / a) ^ n := by
  rw [one_div, inv_pow, ← Real.rpow_natCast a n, ← Real.rpow_neg (by linarith)]
  exact Real.rpow_le_rpow_of_exponent_le ha (by linarith)

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem k6_lt_card_X {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    (k : ℝ) ^ 6 < #(state k ℓ μ ini i).X := by
  have hX := card_X_gt_of_lt hi
  have hR1 : (1 : ℝ) ≤ ramsey k (ell23 ℓ) := by
    have := one_le_ramsey (m := ell23 ℓ) C.one_le_k (Nat.one_le_iff_ne_zero.2 (by
      unfold ell23; rw [Ne, Nat.ceil_eq_zero, not_le]
      exact Real.rpow_pos_of_pos (by exact_mod_cast C.one_le_ℓ) _))
    exact_mod_cast this
  have h1 := C.num.ramsey_ratio
  have h2 : (ramsey k (ell34 ℓ) : ℝ) < #(state k ℓ μ ini i).X := by exact_mod_cast hX
  have h3 : (k : ℝ) ^ 6 ≤ (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) :=
    le_mul_of_one_le_right (by have := C.k_pos; positivity) hR1
  linarith

theorem one_sub_two_eps_nonneg : 0 ≤ 1 - 2 * eps k ^ (1 / 4 : ℝ) := by
  linarith [C.num.two_eps_quarter]

/-- Each step shrinks `X` by a factor of at most `cX i`. -/
theorem cX_step {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    0 ≤ cX k ℓ μ ini i ∧
      cX k ℓ μ ini i * #(state k ℓ μ ini (i - 1)).X ≤ #(state k ℓ μ ini i).X := by
  classical
  have hk := C.k_pos
  have hμ := C.μ_pos
  have hμ2 := C.μ_le
  unfold cX
  rcases step_cases hi with h | h | h | h
  · rw [if_pos h]
    split_ifs with hg
    · exact ⟨C.one_sub_two_eps_nonneg, hg⟩
    · refine ⟨by positivity, ?_⟩
      have := C.lemma_7_8 h
      have hk2 : (0 : ℝ) < (k : ℝ) ^ 2 := by positivity
      rw [one_div_mul_eq_div, div_le_iff₀ hk2]; linarith
  · have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD (bigBlueSteps_subset h)
    rw [if_neg hnD, if_pos h]
    refine ⟨by positivity, ?_⟩
    rw [state_of_mem_bigBlueSteps h]
    have := getBook_card (G := G) μ (state k ℓ μ ini (i - 1)).X
    show _ ≤ (#(getBook G μ (state k ℓ μ ini (i - 1)).X).2 : ℝ)
    linarith
  · have hmain := redOrDensitySteps_subset (redSteps_subset h)
    have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD hmain
    have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
      disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
    rw [if_neg hnD, if_neg hnB, if_pos h]
    refine ⟨mul_nonneg (by linarith) (by
      rw [sub_nonneg, div_le_one hk]; exact_mod_cast C.one_le_k), ?_⟩
    have hlt : i - 1 < finalStep k ℓ μ ini := by
      have := le_finalStep_of_mem_mainSteps hmain
      have := two_le_of_mem_mainSteps hmain; omega
    have hX6 := C.k6_lt_card_X hlt
    set X := (state k ℓ μ ini (i - 1)).X
    set x := centralX (redSteps_subset h)
    have hx : x ∈ X := centralX_mem _
    have hcand := (mem_candidates.1 ((state k ℓ μ ini (i - 1)).centralVertex_mem_candidates μ
      (candidates_nonempty_of_mem (redSteps_subset h)))).2
    have hsplit := card_redNbhd_add_card_blueNbhd (G := G) hx
    rw [state_of_mem_redSteps h]
    show _ ≤ (#(redNbhd G x X) : ℝ)
    have hs : (#(redNbhd G x X) : ℝ) = #X - 1 - #(blueNbhd G x X) := by
      have : (#(redNbhd G x X) : ℝ) + #(blueNbhd G x X) + 1 = #X := by exact_mod_cast hsplit
      linarith
    rw [hs]
    have hXk : (k : ℝ) ≤ (1 - μ) * #X := by
      have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast le_trans (by norm_num) C.num.k_ge
      have h6 : (k : ℝ) ^ 2 ≤ (k : ℝ) ^ 6 := pow_le_pow_right₀ (by linarith) (by norm_num)
      have h2k : 2 * (k : ℝ) ≤ (k : ℝ) ^ 2 := by nlinarith
      have hX0 : (0 : ℝ) ≤ #X := Nat.cast_nonneg _
      have : (1 / 2 : ℝ) * #X ≤ (1 - μ) * #X := mul_le_mul_of_nonneg_right (by linarith) hX0
      linarith
    have : (1 - μ) * (1 - 1 / (k : ℝ)) * #X = (1 - μ) * #X - (1 - μ) * #X / k := by
      field_simp
    have h1 : (1 : ℝ) ≤ (1 - μ) * #X / k := by rw [le_div_iff₀ hk]; linarith
    show _ ≤ (#X : ℝ) - 1 - #(blueNbhd G x X)
    rw [this]
    have : (#(blueNbhd G x X) : ℝ) ≤ μ * #X := hcand
    linarith
  · have hmain := redOrDensitySteps_subset (densitySteps_subset h)
    have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD hmain
    have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
      disjoint_bigBlueSteps_redOrDensitySteps hb (densitySteps_subset h)
    have hnR : i ∉ redSteps k ℓ μ ini := fun hr => Finset.disjoint_left.1
      disjoint_redSteps_densitySteps hr h
    rw [if_neg hnD, if_neg hnB, if_neg hnR, dif_pos h]
    refine ⟨C.beta_nonneg _, ?_⟩
    rw [state_of_mem_densitySteps h]
    show _ ≤ (#(blueNbhd G (centralX (densitySteps_subset h)) (state k ℓ μ ini (i - 1)).X) : ℝ)
    unfold beta
    have hX : (0 : ℝ) < #(state k ℓ μ ini (i - 1)).X := by
      have := Finset.card_pos.2 ⟨_, centralX_mem (densitySteps_subset h)⟩; exact_mod_cast this
    rw [div_mul_cancel₀ _ hX.ne']

/-- The product of the factors over the red steps. -/
theorem prod_cX_red :
    ∏ i ∈ redSteps k ℓ μ ini, cX k ℓ μ ini i =
      ((1 - μ) * (1 - 1 / (k : ℝ))) ^ #(redSteps k ℓ μ ini) := by
  classical
  rw [← Finset.prod_const]
  refine Finset.prod_congr rfl fun i h => ?_
  have hmain := redOrDensitySteps_subset (redSteps_subset h)
  have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
    Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD hmain
  have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
    disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
  unfold cX; rw [if_neg hnD, if_neg hnB, if_pos h]

/-- [paper: Lemma 7.3] The product of the factors over the big blue steps is at least
`µ^{ℓ - s} 2^{-|B|}`. -/
theorem prod_cX_blue :
    μ ^ (ℓ - #(densitySteps k ℓ μ ini)) * (1 / 2) ^ #(bigBlueSteps k ℓ μ ini) ≤
      ∏ i ∈ bigBlueSteps k ℓ μ ini, cX k ℓ μ ini i := by
  classical
  have hμ := C.μ_pos
  have hμ1 : μ ≤ 1 := by linarith [C.μ_le]
  have heq : ∏ i ∈ bigBlueSteps k ℓ μ ini, cX k ℓ μ ini i =
      ∏ i ∈ bigBlueSteps k ℓ μ ini, (μ ^ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 * (1 / 2)) := by
    refine Finset.prod_congr rfl fun i h => ?_
    have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD (bigBlueSteps_subset h)
    unfold cX; rw [if_neg hnD, if_pos h]; ring
  rw [heq, Finset.prod_mul_distrib, Finset.prod_const, Finset.prod_pow_eq_pow_sum]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply pow_le_pow_of_le_one hμ.le hμ1
  -- `∑_{i ∈ B} |S_i| ≤ ℓ - s`
  have h1 := sum_addedB_le (k := k) (ℓ := ℓ) (μ := μ) (ini := ini)
  have h2 := card_lt_of_cliqueFree C.blue (state k ℓ μ ini (finalStep k ℓ μ ini)).blueB
  rw [Finset.sum_union disjoint_bigBlueSteps_densitySteps] at h1
  have h3 : ∑ i ∈ densitySteps k ℓ μ ini, addedB k ℓ μ ini i = #(densitySteps k ℓ μ ini) := by
    rw [Finset.card_eq_sum_ones]
    refine Finset.sum_congr rfl fun i hi => ?_
    unfold addedB
    rw [if_neg (Finset.disjoint_right.1 disjoint_bigBlueSteps_densitySteps hi), if_pos hi]
  have h4 : ∑ i ∈ bigBlueSteps k ℓ μ ini, addedB k ℓ μ ini i =
      ∑ i ∈ bigBlueSteps k ℓ μ ini, #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 := by
    refine Finset.sum_congr rfl fun i hi => ?_
    unfold addedB; rw [if_pos hi]
  omega

/-- [paper: Lemma 7.4] The product over the density-boost steps is at least
`β^s k^{-6 ε^{1/4} k}`. -/
theorem prod_cX_density :
    betaAvg k ℓ μ ini ^ #(densitySteps k ℓ μ ini) *
        ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) ≤
      ∏ i ∈ densitySteps k ℓ μ ini, cX k ℓ μ ini i := by
  classical
  have hk := C.k_pos
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
  have hβ0 := C.betaAvg_pos
  have hβ1 : betaAvg k ℓ μ ini ≤ 1 := by linarith [C.betaAvg_le, C.μ_le]
  have heq : ∀ i ∈ densitySteps k ℓ μ ini, cX k ℓ μ ini i =
      if h : i ∈ densitySteps k ℓ μ ini then beta (densitySteps_subset h) else 1 := by
    intro i h
    have hmain := redOrDensitySteps_subset (densitySteps_subset h)
    have hnD : i ∉ degSteps k ℓ μ ini := fun hD =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps hD hmain
    have hnB : i ∉ bigBlueSteps k ℓ μ ini := fun hb => Finset.disjoint_left.1
      disjoint_bigBlueSteps_redOrDensitySteps hb (densitySteps_subset h)
    have hnR : i ∉ redSteps k ℓ μ ini := fun hr => Finset.disjoint_left.1
      disjoint_redSteps_densitySteps hr h
    unfold cX; rw [if_neg hnD, if_neg hnB, if_neg hnR]
  rw [Finset.prod_congr rfl heq]
  set f : ℕ → ℝ := fun i =>
    if h : i ∈ densitySteps k ℓ μ ini then beta (densitySteps_subset h) else 1
  have hsplit := Finset.prod_sdiff (f := f) (moderateSteps_subset (k := k) (ℓ := ℓ) (μ := μ)
    (ini := ini))
  rw [← hsplit]
  -- the moderate steps
  have hmod : betaAvg k ℓ μ ini ^ #(densitySteps k ℓ μ ini) ≤
      ∏ i ∈ moderateSteps k ℓ μ ini, f i := by
    have h1 := C.prod_moderate_ge
    have h2 : ∏ i ∈ moderateSteps k ℓ μ ini, f i = ∏ i ∈ (moderateSteps k ℓ μ ini).attach,
        beta (densitySteps_subset (moderateSteps_subset i.2)) := by
      rw [← Finset.prod_attach]
      refine Finset.prod_congr rfl fun i _ => ?_
      simp only [f, dif_pos (moderateSteps_subset i.2)]
    rw [h2]
    refine le_trans ?_ h1
    exact pow_le_pow_of_le_one hβ0.le hβ1 (Finset.card_le_card moderateSteps_subset)
  -- the immoderate steps
  have himm : ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) ≤
      ∏ i ∈ densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini, f i := by
    have h1 : ∏ i ∈ densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini, (1 / (k : ℝ) ^ 2) ≤
        ∏ i ∈ densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini, f i := by
      apply Finset.prod_le_prod₀ (fun _ _ => by positivity)
      intro i hi
      have h := (Finset.mem_sdiff.1 hi).1
      simp only [f, dif_pos h]
      exact (C.lemma_5_3 h).2
    refine le_trans ?_ h1
    rw [Finset.prod_const]
    apply rpow_neg_le_one_div_pow (by nlinarith)
    have := C.lemma_7_5
    linarith
  calc betaAvg k ℓ μ ini ^ #(densitySteps k ℓ μ ini) * ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k))
      ≤ (∏ i ∈ moderateSteps k ℓ μ ini, f i) *
          ∏ i ∈ densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini, f i :=
        mul_le_mul hmod himm (by positivity) (Finset.prod_nonneg fun i _ => by
          simp only [f]; split_ifs with h
          · exact C.beta_nonneg _
          · norm_num)
    _ = _ := by rw [mul_comm]

/-- [paper: Lemma 7.6] The product over the degree regularisation steps is at least
`(1 - 2ε^{1/4})^{2k+1} k^{-2(7ε^{1/4}k + k^{3/4} + 1)}`. -/
theorem prod_cX_deg :
    (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
        ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1)) ≤
      ∏ i ∈ degSteps k ℓ μ ini, cX k ℓ μ ini i := by
  classical
  have hk := C.k_pos
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
  set good : ℕ → Prop := fun i =>
    (1 - 2 * eps k ^ (1 / 4 : ℝ)) * #(state k ℓ μ ini (i - 1)).X ≤ #(state k ℓ μ ini i).X
  have heq : ∀ i ∈ degSteps k ℓ μ ini, cX k ℓ μ ini i =
      if good i then 1 - 2 * eps k ^ (1 / 4 : ℝ) else 1 / (k : ℝ) ^ 2 := by
    intro i h; unfold cX; rw [if_pos h]
  rw [Finset.prod_congr rfl heq, Finset.prod_ite, Finset.prod_const, Finset.prod_const]
  set nG := #((degSteps k ℓ μ ini).filter good)
  set nB := #((degSteps k ℓ μ ini).filter fun i => ¬ good i)
  have hc0 := C.one_sub_two_eps_nonneg
  have hc1 : 1 - 2 * eps k ^ (1 / 4 : ℝ) ≤ 1 := by
    have := Real.rpow_nonneg C.eps_pos.le (1 / 4 : ℝ); linarith
  -- good steps: at most `|D| ≤ 2k + 1`
  have hG : nG ≤ 2 * k + 1 := by
    have h1 := card_degSteps_le_add (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.one_le_k
      C.one_le_ℓ C.μ_pos.le C.red C.blue
    have h2 : nG ≤ #(degSteps k ℓ μ ini) := Finset.card_filter_le _ _
    have := C.ℓ_le; omega
  have h1 : (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) ≤ (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ nG :=
    pow_le_pow_of_le_one hc0 hc1 hG
  -- bad steps: at most `7ε^{1/4}k + |B| + 1`
  have hbad : (nB : ℝ) ≤ 7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1 := by
    set T12 := (redOrDensitySteps k ℓ μ ini).filter fun i =>
      (#(state k ℓ μ ini (i - 1)).X : ℝ) < (1 - 2 * eps k ^ (1 / 4 : ℝ)) *
        #(state k ℓ μ ini (i - 1 - 1)).X
    have hsub : (degSteps k ℓ μ ini).filter (fun i => ¬ good i) ⊆
        T12.image (· - 1) ∪ (bigBlueSteps k ℓ μ ini).image (· - 1) ∪ {finalStep k ℓ μ ini} := by
      intro j hj
      rw [Finset.mem_filter] at hj
      obtain ⟨hjD, hjg⟩ := hj
      have hjD' := mem_degSteps.1 hjD
      rw [Finset.mem_union, Finset.mem_union, Finset.mem_singleton]
      by_cases hjm : j = finalStep k ℓ μ ini
      · exact Or.inr hjm
      left
      have hmain : j + 1 ∈ mainSteps k ℓ μ ini :=
        mem_mainSteps.2 ⟨by omega, by omega, hjD'.2.2.add_one⟩
      rw [← bigBlueSteps_union_redOrDensitySteps, Finset.mem_union] at hmain
      rcases hmain with hB | hRS
      · exact Or.inr (Finset.mem_image.2 ⟨j + 1, hB, by omega⟩)
      · left
        refine Finset.mem_image.2 ⟨j + 1, Finset.mem_filter.2 ⟨hRS, ?_⟩, by omega⟩
        simp only [Nat.add_sub_cancel]
        exact not_le.1 hjg
    have h1 := Finset.card_le_card hsub
    have h2 := Finset.card_union_le (T12.image (· - 1) ∪ (bigBlueSteps k ℓ μ ini).image (· - 1))
      {finalStep k ℓ μ ini}
    have h3 := Finset.card_union_le (T12.image (· - 1)) ((bigBlueSteps k ℓ μ ini).image (· - 1))
    have h4 := Finset.card_image_le (s := T12) (f := (· - 1))
    have h5 := Finset.card_image_le (s := bigBlueSteps k ℓ μ ini) (f := (· - 1))
    have h6 : nB ≤ #T12 + #(bigBlueSteps k ℓ μ ini) + 1 := by
      rw [Finset.card_singleton] at h2; omega
    have h7 := C.lemma_7_12
    have h8 := C.card_bigBlueSteps_le
    have h9 : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
      Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast C.ℓ_le) (by norm_num)
    have : (nB : ℝ) ≤ #T12 + #(bigBlueSteps k ℓ μ ini) + 1 := by exact_mod_cast h6
    linarith
  have h2 : ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1)) ≤
      (1 / (k : ℝ) ^ 2) ^ nB := by
    apply rpow_neg_le_one_div_pow (by nlinarith)
    linarith
  exact mul_le_mul h1 h2 (by positivity) (pow_nonneg hc0 _)

/-- [paper: Lemma 7.1] `|X_m| ≥ 2^{o(k)} µ^ℓ (1 - µ)^t (β/µ)^s |X_0|`, with the explicit
error factor `errX k`. -/
theorem lemma_7_1 :
    errX k * μ ^ ℓ * (1 - μ) ^ #(redSteps k ℓ μ ini) *
        (betaAvg k ℓ μ ini / μ) ^ #(densitySteps k ℓ μ ini) * #ini.X ≤
      #(state k ℓ μ ini (finalStep k ℓ μ ini)).X := by
  classical
  have hk := C.k_pos
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
  have hμ := C.μ_pos
  have hμ2 := C.μ_le
  have hβ := C.betaAvg_pos
  have hacc := prod_accumulate' (fun i => (#(state k ℓ μ ini i).X : ℝ)) (cX k ℓ μ ini)
    (finalStep k ℓ μ ini) (fun i hi => (C.cX_step hi).1) (Nat.cast_nonneg _)
    (fun i hi => (C.cX_step hi).2)
  simp only [state_zero] at hacc
  refine le_trans ?_ hacc
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  -- decompose the product over the four types of step
  rw [← degSteps_union_mainSteps, Finset.prod_union disjoint_degSteps_mainSteps,
    ← bigBlueSteps_union_redOrDensitySteps,
    Finset.prod_union disjoint_bigBlueSteps_redOrDensitySteps, ← redSteps_union_densitySteps,
    Finset.prod_union disjoint_redSteps_densitySteps, prod_cX_red C]
  have hD := C.prod_cX_deg
  have hB := C.prod_cX_blue
  have hS := C.prod_cX_density
  set t := #(redSteps k ℓ μ ini)
  set s := #(densitySteps k ℓ μ ini)
  set b := #(bigBlueSteps k ℓ μ ini)
  have ht : t ≤ k := (card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red).le
  have hsℓ : s ≤ ℓ := by
    have := card_bigBlue_add_density_lt (ini := ini) C.one_le_k C.one_le_ℓ hμ.le C.blue; omega
  have h1k : 0 ≤ 1 - 1 / (k : ℝ) := by rw [sub_nonneg, div_le_one hk]; exact hk1
  have h1k' : 1 - 1 / (k : ℝ) ≤ 1 := by have : 0 ≤ 1 / (k : ℝ) := by positivity
                                        linarith
  -- the red factor
  have hR : (1 - 1 / (k : ℝ)) ^ k * (1 - μ) ^ t ≤ ((1 - μ) * (1 - 1 / (k : ℝ))) ^ t := by
    rw [mul_pow, mul_comm]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one h1k h1k' ht) (by
      have : 0 ≤ 1 - μ := by linarith
      positivity)
  -- the big blue factor
  have hBk : (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) ≤ (1 / 2) ^ b := by
    rw [one_div, inv_pow, ← Real.rpow_natCast, ← Real.rpow_neg (by norm_num)]
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    have := C.card_bigBlueSteps_le
    have : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
      Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast C.ℓ_le) (by norm_num)
    linarith
  -- `µ^{ℓ - s} β^s = µ^ℓ (β/µ)^s`
  have hμs : μ ^ ℓ * (betaAvg k ℓ μ ini / μ) ^ s = μ ^ (ℓ - s) * betaAvg k ℓ μ ini ^ s := by
    rw [div_pow, ← mul_div_assoc, show ℓ = (ℓ - s) + s by omega, pow_add, Nat.add_sub_cancel]
    field_simp
  -- combine
  have hc1 : 0 ≤ (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) := pow_nonneg C.one_sub_two_eps_nonneg _
  have hpos1 : 0 ≤ ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) := by positivity
  have hpos2 : 0 ≤ ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1)) := by
    positivity
  have hpos3 : (0 : ℝ) ≤ (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) := by positivity
  calc errX k * μ ^ ℓ * (1 - μ) ^ t * (betaAvg k ℓ μ ini / μ) ^ s
      = ((1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
          ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1))) *
        ((μ ^ (ℓ - s) * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ))) *
        ((1 - 1 / (k : ℝ)) ^ k * (1 - μ) ^ t *
        (betaAvg k ℓ μ ini ^ s * ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k))))) := by
        unfold errX
        rw [show (1 - 1 / (k : ℝ)) ^ k * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) *
            ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) *
            (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
            ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1)) * μ ^ ℓ *
            (1 - μ) ^ t * (betaAvg k ℓ μ ini / μ) ^ s =
          (1 - 1 / (k : ℝ)) ^ k * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) *
            ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) *
            (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
            ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1)) *
            (1 - μ) ^ t * (μ ^ ℓ * (betaAvg k ℓ μ ini / μ) ^ s) by ring, hμs]
        ring
    _ ≤ (∏ i ∈ degSteps k ℓ μ ini, cX k ℓ μ ini i) *
        ((∏ i ∈ bigBlueSteps k ℓ μ ini, cX k ℓ μ ini i) *
        (((1 - μ) * (1 - 1 / (k : ℝ))) ^ t * ∏ i ∈ densitySteps k ℓ μ ini, cX k ℓ μ ini i)) := by
        have h1μ : 0 ≤ 1 - μ := by linarith
        have hA : 0 ≤ μ ^ (ℓ - s) * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) :=
          mul_nonneg (pow_nonneg hμ.le _) hpos3
        have hBB : 0 ≤ (1 - 1 / (k : ℝ)) ^ k * (1 - μ) ^ t *
            (betaAvg k ℓ μ ini ^ s * ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k))) :=
          mul_nonneg (mul_nonneg (pow_nonneg h1k _) (pow_nonneg h1μ _))
            (mul_nonneg (pow_nonneg hβ.le _) hpos1)
        apply mul_le_mul hD _ (mul_nonneg hA hBB) (Finset.prod_nonneg fun i hi =>
          (C.cX_step (degSteps_subset_Icc hi)).1)
        apply mul_le_mul _ _ hBB (Finset.prod_nonneg fun i hi =>
          (C.cX_step (bigBlueSteps_subset_Icc hi)).1)
        · exact le_trans (mul_le_mul_of_nonneg_left hBk (by positivity)) hB
        · apply mul_le_mul hR hS (mul_nonneg (pow_nonneg hβ.le _) hpos1) (by
            have : 0 ≤ 1 - μ := by linarith
            exact pow_nonneg (mul_nonneg this h1k) _)
    _ = _ := by ring

end Context

end ExponentialRamsey
