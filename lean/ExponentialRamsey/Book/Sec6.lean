/-
# Section 6: Bounding the size of `Y`

* `degStep_density`: removing low-degree vertices boosts the density (used in Lemma 6.4 and
  Observation 7.7);
* `lemma_6_4_*`: [paper: Lemma 6.4];
* `lemma_6_5_*`: [paper: Lemma 6.5];
* `lemma_6_3`: [paper: Lemma 6.3];
* `lemma_6_2`: [paper: Lemma 6.2] `p_j ≥ p₀ - 3ε`;
* `lemma_6_1`: [paper: Lemma 6.1] `|Y_m| ≥ (p₀ - 2ε^{1/2})^{s+t} |Y₀|`.
-/
import ExponentialRamsey.Book.Sec5

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section General

theorem redEdges_union {A B Y : Finset V} (h : Disjoint A B) :
    redEdges G (A ∪ B) Y = redEdges G A Y + redEdges G B Y := by
  unfold redEdges; rw [Finset.sum_union h]

/-- Removing from `X` the vertices with fewer than `(p - ξ)|Y|` red neighbours in `Y`: the
remaining set `X'` is nonempty and has density at least `p + |X \ X'| ξ / |X'|`. -/
theorem degStep_density {X X' Y : Finset V} (hX : X.Nonempty) (hY : Y.Nonempty) {ξ : ℝ}
    (hξ : 0 ≤ ξ)
    (hX' : ∀ x, x ∈ X' ↔ x ∈ X ∧ (redDensity G X Y - ξ) * #Y ≤ (#(redNbhd G x Y) : ℝ)) :
    X'.Nonempty ∧
      redDensity G X Y + #(X \ X') * ξ / #X' ≤ redDensity G X' Y := by
  set p := redDensity G X Y
  have hsub : X' ⊆ X := fun x hx => ((hX' x).1 hx).1
  have hXR : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hYR : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have hsplit : (redEdges G X Y : ℝ) = redEdges G X' Y + redEdges G (X \ X') Y := by
    rw [← Nat.cast_add, ← redEdges_union Finset.disjoint_sdiff, Finset.union_sdiff_of_subset hsub]
  have hlow : (redEdges G (X \ X') Y : ℝ) ≤ #(X \ X') * ((p - ξ) * #Y) := by
    unfold redEdges
    push_cast
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun x hx => ?_
    rw [Finset.mem_sdiff] at hx
    by_contra h
    exact hx.2 ((hX' x).2 ⟨hx.1, (not_le.1 h).le⟩)
  have he : (redEdges G X Y : ℝ) = p * #X * #Y := redEdges_eq_density_mul hX hY
  have hcard : (#X : ℝ) = #X' + #(X \ X') := by
    rw [← Nat.cast_add, Finset.card_sdiff_of_subset hsub, Nat.add_sub_cancel' (Finset.card_le_card hsub)]
  have hX'ne : X'.Nonempty := by
    by_contra hne
    rw [Finset.not_nonempty_iff_eq_empty] at hne
    have h0 : redEdges G X' Y = 0 := by simp [hne, redEdges]
    rw [hne] at hcard
    simp only [Finset.card_empty, Nat.cast_zero, zero_add, Finset.sdiff_empty] at hcard
    rw [hne, Finset.sdiff_empty] at hlow
    rw [h0, Nat.cast_zero, zero_add, hne, Finset.sdiff_empty] at hsplit
    have : p * #X * #Y ≤ #X * ((p - ξ) * #Y) := by linarith
    have : ξ * (#X * #Y) ≤ 0 := by nlinarith
    have hpos : 0 < (#X : ℝ) * #Y := by positivity
    rcases hξ.lt_or_eq with hξ | hξ
    · nlinarith
    · -- `ξ = 0`: then every vertex has degree `< p|Y|`, so the total is `< p|X||Y|`
      subst hξ
      obtain ⟨x, hx⟩ := hX
      have hlt : (redEdges G X Y : ℝ) < p * #X * #Y := by
        unfold redEdges; push_cast
        have : p * #X * #Y = ∑ _x ∈ X, (p - 0) * #Y := by
          rw [Finset.sum_const, nsmul_eq_mul]; ring
        rw [this]
        apply Finset.sum_lt_sum_of_nonempty ⟨x, hx⟩
        intro y hy
        by_contra h
        have : y ∈ X' := (hX' y).2 ⟨hy, not_lt.1 h⟩
        rw [hne] at this; simp at this
      linarith
  refine ⟨hX'ne, ?_⟩
  have hX'R : (0 : ℝ) < #X' := by exact_mod_cast hX'ne.card_pos
  rw [show redDensity G X' Y = (redEdges G X' Y : ℝ) / (#X' * #Y) from rfl,
    le_div_iff₀ (by positivity)]
  have : (redEdges G X' Y : ℝ) ≥ p * #X' * #Y + #(X \ X') * ξ * #Y := by
    nlinarith
  have e : (p + #(X \ X') * ξ / #X') * (#X' * #Y) = p * #X' * #Y + #(X \ X') * ξ * #Y := by
    field_simp
  linarith

/-- A multiplicative accumulation principle. -/
theorem prod_accumulate (f : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c) (T : Finset ℕ) (m : ℕ)
    (hT : T ⊆ Finset.Icc 1 m) (hf0 : 0 ≤ f 0)
    (hstep : ∀ i ∈ Finset.Icc 1 m, (if i ∈ T then c else 1) * f (i - 1) ≤ f i) :
    c ^ #T * f 0 ≤ f m := by
  classical
  have key : ∀ n ≤ m, c ^ #(T.filter (· ≤ n)) * f 0 ≤ f n ∧ 0 ≤ f n := by
    intro n
    induction n with
    | zero =>
      intro _
      have : T.filter (· ≤ 0) = ∅ := by
        ext i
        simp only [Finset.mem_filter, Finset.notMem_empty, iff_false, not_and, nonpos_iff_eq_zero]
        intro hi h0; have := Finset.mem_Icc.1 (hT hi); omega
      rw [this, Finset.card_empty, pow_zero, one_mul]; exact ⟨le_rfl, hf0⟩
    | succ n ih =>
      intro hn
      obtain ⟨h1, h1'⟩ := ih (by omega)
      have h2 := hstep (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      simp only [Nat.add_sub_cancel] at h2
      have hsplit : T.filter (· ≤ n + 1) =
          if n + 1 ∈ T then insert (n + 1) (T.filter (· ≤ n)) else T.filter (· ≤ n) := by
        ext i
        split_ifs with h
        · simp only [Finset.mem_filter, Finset.mem_insert]
          constructor
          · rintro ⟨hi, hle⟩
            rcases Nat.lt_or_ge i (n + 1) with h' | h'
            · exact Or.inr ⟨hi, by omega⟩
            · exact Or.inl (by omega)
          · rintro (rfl | ⟨hi, hle⟩)
            · exact ⟨h, le_rfl⟩
            · exact ⟨hi, by omega⟩
        · simp only [Finset.mem_filter]
          constructor
          · rintro ⟨hi, hle⟩
            refine ⟨hi, ?_⟩
            rcases Nat.lt_or_ge i (n + 1) with h' | h'
            · omega
            · exact absurd (show i = n + 1 by omega ▸ hi) h
          · rintro ⟨hi, hle⟩; exact ⟨hi, by omega⟩
      rw [hsplit]
      split_ifs at h2 ⊢ with h
      · rw [Finset.card_insert_of_notMem (by simp), pow_succ]
        refine ⟨?_, le_trans (mul_nonneg hc h1') h2⟩
        calc c ^ #(T.filter (· ≤ n)) * c * f 0 = c * (c ^ #(T.filter (· ≤ n)) * f 0) := by ring
          _ ≤ c * f n := mul_le_mul_of_nonneg_left h1 hc
          _ ≤ f (n + 1) := h2
      · rw [one_mul] at h2; exact ⟨h1.trans h2, h1'.trans h2⟩
  have := (key m le_rfl).1
  rwa [Finset.filter_true_of_mem fun i hi => (Finset.mem_Icc.1 (hT hi)).2] at this

end General

namespace Context

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G} (C : Context μ₀ k ℓ μ ini)
include C

omit C in
theorem X_subset_of_mem_degSteps {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (state k ℓ μ ini i).X ⊆ (state k ℓ μ ini (i - 1)).X := by
  rw [state_of_mem_degSteps hi]; exact degKeep_subset

theorem lt_finalStep_of_mem_degSteps {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    i - 1 < finalStep k ℓ μ ini := by
  have := mem_degSteps.1 hi; omega

/-- [paper: Lemma 6.4] (degree regularisation steps), together with
[paper: Observation 7.7]: if `i ∈ D` then `X_i` is nonempty and
`p_i - p_{i-1} ≥ |X_{i-1} \ X_i| / |X_i| · ε^{-1/2} α_{h(p_{i-1})}`. -/
theorem obs_7_7 {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (state k ℓ μ ini i).X.Nonempty ∧
      (state k ℓ μ ini (i - 1)).p +
        #((state k ℓ μ ini (i - 1)).X \ (state k ℓ μ ini i).X) *
          (eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p)) /
            #(state k ℓ μ ini i).X ≤ (state k ℓ μ ini i).p := by
  have hlt := C.lt_finalStep_of_mem_degSteps hi
  have hp := p_gt_of_lt hlt
  have hppos : 0 < (state k ℓ μ ini (i - 1)).p := lt_trans (by have := C.k_pos; positivity) hp
  rw [state_of_mem_degSteps hi]
  exact degStep_density (X_nonempty_of_p_pos hppos) (Y_nonempty_of_p_pos hppos)
    (mul_nonneg (Real.rpow_nonneg C.eps_pos.le _) (alpha_nonneg _)) (fun x => mem_degKeep)

/-- [paper: Lemma 6.4] (degree regularisation steps) `p_i ≥ p_{i-1}` for `i ∈ D`. -/
theorem lemma_6_4_deg {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (state k ℓ μ ini (i - 1)).p ≤ (state k ℓ μ ini i).p := by
  obtain ⟨hne, h⟩ := C.obs_7_7 hi
  have : 0 ≤ (#((state k ℓ μ ini (i - 1)).X \ (state k ℓ μ ini i).X) : ℝ) *
      (eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p)) /
        #(state k ℓ μ ini i).X := by
    have := C.eps_pos
    have : 0 ≤ alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) := alpha_nonneg _
    positivity
  linarith

/-- [paper: Lemma 6.4] (red steps) `p_i ≥ p_{i-1} - α_{h(p_{i-1})}` for `i ∈ R`. -/
theorem lemma_6_4_red {i : ℕ} (hi : i ∈ redSteps k ℓ μ ini) :
    (state k ℓ μ ini (i - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤
      (state k ℓ μ ini i).p := by
  obtain ⟨h, hc⟩ := mem_redSteps.1 hi
  rw [state_of_mem_redSteps hi]
  exact hc

/-- [paper: Lemma 6.4] (big blue steps)
`p_i ≥ p_{i-2} - ε^{-1/2} α_{h(p_{i-2})}` for `i ∈ B`. -/
theorem lemma_6_4_blue {i : ℕ} (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    (state k ℓ μ ini (i - 1 - 1)).p -
        eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p) ≤
      (state k ℓ μ ini i).p := by
  have hmain := bigBlueSteps_subset hi
  have hD := sub_one_mem_degSteps hmain
  have hlt : i - 1 < finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hmain; have := two_le_of_mem_mainSteps hmain; omega
  set S := state k ℓ μ ini (i - 1)
  have hstate : state k ℓ μ ini i = S.bigBlueStep μ := state_of_mem_bigBlueSteps hi
  have hS : S = (state k ℓ μ ini (i - 1 - 1)).degStep k ini.p := state_of_mem_degSteps hD
  have hbook := getBook_isBlueBook (G := G) μ S.X
  -- `T` is nonempty
  have hX : S.X.Nonempty :=
    Finset.card_pos.1 (lt_of_le_of_lt (Nat.zero_le _) (card_X_gt_of_lt hlt))
  have hTne : (getBook G μ S.X).2.Nonempty := by
    have h := getBook_card (G := G) μ S.X
    have hXR : (0 : ℝ) < #S.X := by exact_mod_cast hX.card_pos
    have : (0 : ℝ) < #(getBook G μ S.X).2 :=
      lt_of_lt_of_le (by have := C.μ_pos; positivity) h
    exact Finset.card_pos.1 (by exact_mod_cast this)
  have hY : S.Y.Nonempty := C.Y_nonempty_of_lt hlt
  rw [hstate]
  show _ ≤ redDensity G (getBook G μ S.X).2 S.Y
  apply le_redDensity_of_forall hTne hY
  intro x hx
  have hxS : x ∈ S.X := hbook.2.1 hx
  rw [hS] at hxS ⊢
  exact (mem_degKeep.1 hxS).2

/-- [paper: Lemma 6.4] (density-boost steps) `p_i ≥ p_{i-1}` for `i ∈ S`. -/
theorem lemma_6_4_density {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    (state k ℓ μ ini (i - 1)).p ≤ (state k ℓ μ ini i).p := (C.lemma_5_3 hi).1

theorem one_le_eps_rpow_neg_half : 1 ≤ eps k ^ (-(1 / 2 : ℝ)) := by
  rw [eps_rpow_neg_half]
  exact Real.one_le_rpow (by exact_mod_cast C.one_le_k) (by norm_num)

/-- `p - ε^{-1/2} α_{h(p)} ≥ p₀ - ε` for `p ≥ p₀` (used in the proof of Lemma 6.2). -/
theorem sub_alpha_ge {p : ℝ} (hp : ini.p ≤ p) :
    ini.p - eps k ≤ p - eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p p) := by
  have hε := C.eps_pos
  have h1 := (obs_5_7 (p₀ := ini.p) C.one_le_k hp).2
  have h2 : eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p p) ≤
      eps k ^ (1 / 2 : ℝ) * (p - ini.p + 1 / k) := by
    calc eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p p)
        ≤ eps k ^ (-(1 / 2 : ℝ)) * (eps k * (p - ini.p + 1 / k)) :=
          mul_le_mul_of_nonneg_left h1 (Real.rpow_nonneg hε.le _)
      _ = eps k ^ (1 / 2 : ℝ) * (p - ini.p + 1 / k) := by
          rw [← mul_assoc, eps_rpow_neg_half_mul_self C.one_le_k]
  have hs : eps k ^ (1 / 2 : ℝ) ≤ 1 / 2 := C.num.eps_half
  have hs0 : 0 ≤ eps k ^ (1 / 2 : ℝ) := Real.rpow_nonneg hε.le _
  -- `ε^{1/2}/k ≤ ε`
  have hk : eps k ^ (1 / 2 : ℝ) / k ≤ eps k := by
    rw [eps_rpow_half, eps, div_le_iff₀ C.k_pos, ← Real.rpow_add_one (by have := C.k_pos; positivity)]
    apply Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast C.one_le_k); norm_num
  have : eps k ^ (1 / 2 : ℝ) * (p - ini.p + 1 / k) ≤ (p - ini.p) + eps k := by
    have : eps k ^ (1 / 2 : ℝ) * (p - ini.p) ≤ p - ini.p := by nlinarith
    have e : eps k ^ (1 / 2 : ℝ) * (p - ini.p + 1 / k) =
        eps k ^ (1 / 2 : ℝ) * (p - ini.p) + eps k ^ (1 / 2 : ℝ) / k := by ring
    linarith
  linarith

/-- For a step `i` of type 2–5 starting from `p_{i-2} ≥ p₀`, we have `p_i ≥ p₀ - ε`. -/
theorem p_ge_of_main_of_ge {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini)
    (hp : ini.p ≤ (state k ℓ μ ini (i - 1 - 1)).p) : ini.p - eps k ≤ (state k ℓ μ ini i).p := by
  have hD := sub_one_mem_degSteps hi
  have hDp : (state k ℓ μ ini (i - 1 - 1)).p ≤ (state k ℓ μ ini (i - 1)).p := C.lemma_6_4_deg hD
  have h1 := C.one_le_eps_rpow_neg_half
  rcases step_cases (mainSteps_subset_Icc hi) with h | h | h | h
  · exact absurd hi (Finset.disjoint_left.1 disjoint_degSteps_mainSteps h)
  · exact (C.sub_alpha_ge hp).trans (C.lemma_6_4_blue h)
  · refine (C.sub_alpha_ge (hp.trans hDp)).trans (le_trans ?_ (C.lemma_6_4_red h))
    have := alpha_nonneg (k := k) (height k ini.p (state k ℓ μ ini (i - 1)).p)
    nlinarith
  · have := C.sub_alpha_ge hp
    have : 0 ≤ eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p) :=
      mul_nonneg (by linarith) (alpha_nonneg _)
    linarith [C.lemma_6_4_density h]

/-- The set `Z` of (22): steps `i ∈ R ∪ B ∪ S` with `p_i < p_{i-2} ≤ p₀`. -/
noncomputable def setZ (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : Finset ℕ := by
  classical
  exact (mainSteps k ℓ μ ini).filter fun i =>
    (state k ℓ μ ini i).p < (state k ℓ μ ini (i - 1 - 1)).p ∧
      (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p

omit C in
theorem mem_setZ {i : ℕ} : i ∈ setZ k ℓ μ ini ↔ i ∈ mainSteps k ℓ μ ini ∧
    (state k ℓ μ ini i).p < (state k ℓ μ ini (i - 1 - 1)).p ∧
      (state k ℓ μ ini (i - 1 - 1)).p ≤ ini.p := by
  classical
  unfold setZ; rw [Finset.mem_filter]

/-- [paper: Lemma 6.3] `∑_{i ∈ Z} (p_{i-2} - p_i) ≤ 2ε`. -/
theorem lemma_6_3 :
    ∑ i ∈ setZ k ℓ μ ini, ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p) ≤
      2 * eps k := by
  classical
  have hε := C.eps_pos
  have hk := C.k_pos
  set R := redSteps k ℓ μ ini
  set B := bigBlueSteps k ℓ μ ini
  -- the bound for each step
  have hbound : ∀ i ∈ setZ k ℓ μ ini,
      (state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p ≤
        (if i ∈ R then eps k / k else 0) + (if i ∈ B then 1 / (k : ℝ) else 0) := by
    intro i hiZ
    obtain ⟨hmain, hlt, hle⟩ := mem_setZ.1 hiZ
    have hD := sub_one_mem_degSteps hmain
    have hDp := C.lemma_6_4_deg hD
    have hq1 : (state k ℓ μ ini (i - 1 - 1)).p ≤ qh k ini.p 1 := by
      have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
      rw [qh_zero] at this; linarith
    rcases step_cases (mainSteps_subset_Icc hmain) with h | h | h | h
    · exact absurd hmain (Finset.disjoint_left.1 disjoint_degSteps_mainSteps h)
    · -- big blue: `h(p_{i-2}) = 1`
      have hnR : i ∉ R := fun hr => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps h (redSteps_subset hr)
      rw [if_neg hnR, if_pos h, zero_add]
      have h1 := C.lemma_6_4_blue h
      rw [alpha_height_of_le_q1 C.one_le_k hq1] at h1
      have : eps k ^ (-(1 / 2 : ℝ)) * (eps k / k) ≤ 1 / k := by
        rw [← mul_div_assoc, eps_rpow_neg_half_mul_self C.one_le_k]
        apply div_le_div_of_nonneg_right _ hk.le
        linarith [C.num.eps_half]
      linarith
    · -- red
      have hnB : i ∉ B := fun hb => Finset.disjoint_left.1
        disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
      rw [if_pos h, if_neg hnB, add_zero]
      have h1 := C.lemma_6_4_red h
      set p' := (state k ℓ μ ini (i - 1)).p
      by_cases hh : height k ini.p p' = 1
      · rw [hh, alpha_one] at h1; linarith
      · have h2 : 2 ≤ height k ini.p p' := by have := one_le_height (k := k) (p₀ := ini.p) (p := p'); omega
        have hq : qh k ini.p 1 < p' := (lt_height_iff C.one_le_k le_rfl).1 (by omega)
        have hq0 : ini.p ≤ p' := by
          have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
          rw [qh_zero] at this; linarith
        have h3 := (obs_5_7 (p₀ := ini.p) C.one_le_k hq0).2
        have hε1 : eps k ≤ 1 := by linarith [C.eps_le_quarter]
        have e : eps k * (p' - ini.p + 1 / k) = eps k * (p' - ini.p) + eps k / k := by ring
        have hm : 0 ≤ (1 - eps k) * (p' - ini.p) := mul_nonneg (by linarith) (by linarith)
        nlinarith
    · -- density-boost: impossible in `Z`
      exfalso
      have := C.lemma_6_4_density h
      linarith
  refine (Finset.sum_le_sum hbound).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.sum_filter, ← Finset.sum_filter, Finset.sum_const,
    Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
  have hR : (#((setZ k ℓ μ ini).filter (· ∈ R)) : ℝ) ≤ k := by
    have : #((setZ k ℓ μ ini).filter (· ∈ R)) ≤ #R := Finset.card_le_card (fun i hi =>
      (Finset.mem_filter.1 hi).2)
    have h2 := card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red
    exact_mod_cast (this.trans h2.le)
  have hB : (#((setZ k ℓ μ ini).filter (· ∈ B)) : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) := by
    have : #((setZ k ℓ μ ini).filter (· ∈ B)) ≤ #B := Finset.card_le_card (fun i hi =>
      (Finset.mem_filter.1 hi).2)
    exact le_trans (by exact_mod_cast this) C.card_bigBlueSteps_le
  -- `ℓ^{3/4} / k ≤ k^{3/4} / k = ε`
  have hℓ : (ℓ : ℝ) ^ (3 / 4 : ℝ) * (1 / k) ≤ eps k := by
    have h1 : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
      Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast C.ℓ_le) (by norm_num)
    have h2 : (k : ℝ) ^ (3 / 4 : ℝ) * (1 / k) = eps k := by
      rw [eps, mul_one_div, div_eq_iff hk.ne', ← Real.rpow_add_one hk.ne']; norm_num
    rw [← h2]; exact mul_le_mul_of_nonneg_right h1 (by positivity)
  have h1 : (#((setZ k ℓ μ ini).filter (· ∈ R)) : ℝ) * (eps k / k) ≤ eps k := by
    calc (#((setZ k ℓ μ ini).filter (· ∈ R)) : ℝ) * (eps k / k) ≤ k * (eps k / k) :=
          mul_le_mul_of_nonneg_right hR (by positivity)
      _ = eps k := by field_simp
  have h2 : (#((setZ k ℓ μ ini).filter (· ∈ B)) : ℝ) * (1 / k) ≤ eps k :=
    (mul_le_mul_of_nonneg_right hB (by positivity)).trans hℓ
  linarith

/-- The key induction behind [paper: Lemma 6.2]: for even `j ≤ m`, either `p_j ≥ p₀` or
`p_j ≥ p₀ - ε - ∑_{i ∈ Z, i ≤ j} (p_{i-2} - p_i)`. -/
theorem lemma_6_2_aux : ∀ n : ℕ, 2 * n ≤ finalStep k ℓ μ ini →
    ini.p ≤ (state k ℓ μ ini (2 * n)).p ∨
      ini.p - eps k - ∑ i ∈ (setZ k ℓ μ ini).filter (· ≤ 2 * n),
          ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p) ≤
        (state k ℓ μ ini (2 * n)).p := by
  classical
  intro n
  induction n with
  | zero => intro _; left; simp [state_zero]
  | succ n ih =>
    intro hn
    have hε := C.eps_pos
    have ih := ih (by omega)
    set j := 2 * n
    have hmain : 2 * (n + 1) ∈ mainSteps k ℓ μ ini :=
      mem_mainSteps.2 ⟨by omega, hn, ⟨n + 1, by ring⟩⟩
    have hidx : 2 * (n + 1) - 1 - 1 = j := by omega
    have hsum_nonneg : ∀ T : Finset ℕ, T ⊆ setZ k ℓ μ ini →
        0 ≤ ∑ i ∈ T, ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p) := by
      intro T hT
      exact Finset.sum_nonneg fun i hi => by
        have := (mem_setZ.1 (hT hi)).2.1; linarith
    -- the filtered sets
    have hfilt : (setZ k ℓ μ ini).filter (· ≤ 2 * (n + 1)) =
        (setZ k ℓ μ ini).filter (· ≤ j) ∪
          (if 2 * (n + 1) ∈ setZ k ℓ μ ini then {2 * (n + 1)} else ∅) := by
      ext i
      simp only [Finset.mem_filter, Finset.mem_union]
      split_ifs with hZ
      · simp only [Finset.mem_singleton]
        constructor
        · rintro ⟨hi, hle⟩
          by_cases h : i ≤ j
          · exact Or.inl ⟨hi, h⟩
          · right
            -- `i` is even (it is in `mainSteps`), so `i = j + 2`
            obtain ⟨-, -, ⟨a, ha⟩⟩ := mem_mainSteps.1 (mem_setZ.1 hi).1
            omega
        · rintro (⟨hi, hle⟩ | rfl)
          · exact ⟨hi, by omega⟩
          · exact ⟨hZ, le_rfl⟩
      · simp only [Finset.notMem_empty, or_false]
        constructor
        · rintro ⟨hi, hle⟩
          refine ⟨hi, ?_⟩
          by_contra h
          obtain ⟨-, -, ⟨a, ha⟩⟩ := mem_mainSteps.1 (mem_setZ.1 hi).1
          have : i = 2 * (n + 1) := by omega
          exact hZ (this ▸ hi)
        · rintro ⟨hi, hle⟩; exact ⟨hi, by omega⟩
    have hdisj : Disjoint ((setZ k ℓ μ ini).filter (· ≤ j))
        (if 2 * (n + 1) ∈ setZ k ℓ μ ini then {2 * (n + 1)} else ∅) := by
      split_ifs
      · rw [Finset.disjoint_singleton_right, Finset.mem_filter]; omega
      · exact Finset.disjoint_empty_right _
    rw [hfilt, Finset.sum_union hdisj]
    set Sj := ∑ i ∈ (setZ k ℓ μ ini).filter (· ≤ j),
      ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p)
    have hSj : 0 ≤ Sj := hsum_nonneg _ (Finset.filter_subset _ _)
    set pj := (state k ℓ μ ini j).p
    set pj2 := (state k ℓ μ ini (2 * (n + 1))).p
    by_cases hge : ini.p ≤ pj2
    · exact Or.inl hge
    right
    by_cases hZ : 2 * (n + 1) ∈ setZ k ℓ μ ini
    · rw [if_pos hZ, Finset.sum_singleton, hidx]
      have hZ' := (mem_setZ.1 hZ).2
      rw [hidx] at hZ'
      rcases ih with h | h
      · linarith
      · linarith
    · rw [if_neg hZ, Finset.sum_empty, add_zero]
      -- either `p_{j+2} ≥ p_j`, or `p_j > p₀`
      by_cases hinc : pj ≤ pj2
      · rcases ih with h | h
        · linarith
        · linarith
      · push Not at hinc
        have hpj : ini.p < pj := by
          by_contra h
          push Not at h
          exact hZ (mem_setZ.2 ⟨hmain, by rw [hidx]; exact hinc, by rw [hidx]; exact h⟩)
        have := C.p_ge_of_main_of_ge hmain (by rw [hidx]; exact hpj.le)
        linarith

/-- [paper: Lemma 6.2] `p_j ≥ p₀ - 3ε` for every `j ∈ [0, m]`. -/
theorem lemma_6_2 {j : ℕ} (hj : j ≤ finalStep k ℓ μ ini) :
    ini.p - 3 * eps k ≤ (state k ℓ μ ini j).p := by
  classical
  have hε := C.eps_pos
  have h63 := C.lemma_6_3
  have heven : ∀ n, 2 * n ≤ finalStep k ℓ μ ini → ini.p - 3 * eps k ≤ (state k ℓ μ ini (2 * n)).p := by
    intro n hn
    rcases C.lemma_6_2_aux n hn with h | h
    · linarith
    · have hsub : ∑ i ∈ (setZ k ℓ μ ini).filter (· ≤ 2 * n),
            ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p) ≤
          ∑ i ∈ setZ k ℓ μ ini, ((state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p) := by
        apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        intro i hi _
        have := (mem_setZ.1 hi).2.1; linarith
      linarith
  rcases Nat.even_or_odd j with ⟨n, rfl⟩ | ⟨n, rfl⟩
  · rw [← two_mul]; exact heven n (by omega)
  · have hD : 2 * n + 1 ∈ degSteps k ℓ μ ini := mem_degSteps.2 ⟨by omega, hj, ⟨n, rfl⟩⟩
    have := C.lemma_6_4_deg hD
    simp only [Nat.add_sub_cancel] at this
    linarith [heven n (by omega)]

/-- In a red or density-boost step, `|Y_i| ≥ (p₀ - 2ε^{1/2}) |Y_{i-1}|`. -/
theorem card_Y_step {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) :
    (ini.p - 2 * eps k ^ (1 / 2 : ℝ)) * #(state k ℓ μ ini (i - 1)).Y ≤ #(state k ℓ μ ini i).Y := by
  have hmain := redOrDensitySteps_subset hi
  have hD := sub_one_mem_degSteps hmain
  have hlt : i - 1 ≤ finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hmain; omega
  have hlt2 : i - 1 - 1 ≤ finalStep k ℓ μ ini := by omega
  have h58 := C.obs_5_8 hD (centralX_mem hi)
  have hY : #(state k ℓ μ ini i).Y = #(redNbhd G (centralX hi) (state k ℓ μ ini (i - 1)).Y) := by
    rw [← redSteps_union_densitySteps, Finset.mem_union] at hi
    rcases hi with h | h
    · rw [state_of_mem_redSteps h]; rfl
    · rw [state_of_mem_densitySteps h]; rfl
  rw [hY]
  refine le_trans ?_ h58
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  have h62 := C.lemma_6_2 hlt2
  have hs := C.num.eps_third
  have hs0 : 0 ≤ eps k ^ (1 / 2 : ℝ) := Real.rpow_nonneg C.eps_pos.le _
  have hεs : eps k = (eps k ^ (1 / 2 : ℝ)) ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul C.eps_pos.le]; norm_num
  have hp1 : ini.p ≤ 1 := p_le_one ini
  have hp0 := C.p₀_pos
  -- `(1 - √ε)(p₀ - 3ε) ≥ p₀ - 2√ε`
  have h1 : (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) ≤
      (1 - eps k ^ (1 / 2 : ℝ)) * (state k ℓ μ ini (i - 1 - 1)).p :=
    mul_le_mul_of_nonneg_left h62 (by linarith)
  have h2 : ini.p - 2 * eps k ^ (1 / 2 : ℝ) ≤ (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) := by
    have ht2 := hεs
    generalize eps k ^ (1 / 2 : ℝ) = t at ht2 hs hs0 ⊢
    rw [ht2]
    have ha : 0 ≤ t * (2 - 3 * t - ini.p) := mul_nonneg hs0 (by linarith)
    have hb : 0 ≤ t ^ 3 := pow_nonneg hs0 3
    nlinarith
  linarith

/-- [paper: Lemma 6.1] `|Y_m| ≥ (p₀ - 2ε^{1/2})^{s+t} |Y₀|`. -/
theorem lemma_6_1 :
    (ini.p - 2 * eps k ^ (1 / 2 : ℝ)) ^ (#(redSteps k ℓ μ ini) + #(densitySteps k ℓ μ ini)) *
        #ini.Y ≤ #(state k ℓ μ ini (finalStep k ℓ μ ini)).Y := by
  classical
  have hc : 0 ≤ ini.p - 2 * eps k ^ (1 / 2 : ℝ) := by
    linarith [C.num.two_sqrt_eps_le, C.p₀_ge]
  have hc1 : ini.p - 2 * eps k ^ (1 / 2 : ℝ) ≤ 1 := by
    have := p_le_one ini; have := Real.rpow_nonneg C.eps_pos.le (1 / 2 : ℝ); linarith
  have := prod_accumulate (fun i => (#(state k ℓ μ ini i).Y : ℝ)) _ hc
    (redOrDensitySteps k ℓ μ ini) (finalStep k ℓ μ ini)
    (fun i hi => mainSteps_subset_Icc (redOrDensitySteps_subset hi)) (Nat.cast_nonneg _)
    (fun i hi => by
      split_ifs with h
      · exact C.card_Y_step h
      · rw [one_mul]
        -- `Y` does not change in degree regularisation and big blue steps
        rcases step_cases hi with h' | h' | h' | h'
        · rw [state_of_mem_degSteps h']; rfl
        · rw [state_of_mem_bigBlueSteps h']; rfl
        · exact absurd (redSteps_subset h') h
        · exact absurd (densitySteps_subset h') h)
  rw [← redSteps_union_densitySteps, Finset.card_union_of_disjoint
    disjoint_redSteps_densitySteps] at this
  simpa [state_zero] using this

end Context

end ExponentialRamsey
