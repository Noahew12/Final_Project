/-
# Section 4: counting the steps

* how `|A|` and `|B|` grow during the algorithm;
* [paper: Observation 4.4] `|R| ≤ k`, `|B| + |S| ≤ ℓ`, `|D| ≤ k + ℓ + 1`;
* [paper: Lemma 4.3] `|B| ≤ ℓ^{3/4}`, given that every big blue step adds at least `ℓ^{1/4}`
  vertices to `B` (which is what Lemma 4.1 provides).
-/
import ExponentialRamsey.Book.Sec4

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- A clique in a `K_k`-free graph has fewer than `k` vertices. -/
theorem card_lt_of_cliqueFree {k : ℕ} (hG : G.CliqueFree k) {s : Finset V}
    (hs : G.IsClique (s : Set V)) : #s < k := by
  by_contra h
  push Not at h
  obtain ⟨t, -, ht⟩ := (show HasClique G #s s from ⟨s, subset_rfl, ⟨hs, rfl⟩⟩).of_le h
  exact hG t ht

/-- A general accumulation principle: if a quantity `f` grows by at least `c i` in every step
`i ∈ T`, and never decreases, then `∑_{i ∈ T} c i + f 0 ≤ f m`. -/
theorem sum_le_of_accumulate (f c : ℕ → ℕ) (T : Finset ℕ) (m : ℕ) (hT : T ⊆ Icc 1 m)
    (hstep : ∀ i ∈ Icc 1 m, f (i - 1) + (if i ∈ T then c i else 0) ≤ f i) :
    ∑ i ∈ T, c i + f 0 ≤ f m := by
  classical
  have key : ∀ n ≤ m, ∑ i ∈ T.filter (· ≤ n), c i + f 0 ≤ f n := by
    intro n
    induction n with
    | zero =>
      intro _
      have : T.filter (· ≤ 0) = ∅ := by
        ext i
        simp only [Finset.mem_filter, Finset.notMem_empty, iff_false, not_and, nonpos_iff_eq_zero]
        intro hi h0
        have := Finset.mem_Icc.1 (hT hi)
        omega
      rw [this, Finset.sum_empty, zero_add]
    | succ n ih =>
      intro hn
      have h1 := ih (by omega)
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
      · rw [Finset.sum_insert (by simp)]
        omega
      · omega
  have := key m le_rfl
  rwa [Finset.filter_true_of_mem fun i hi => (Finset.mem_Icc.1 (hT hi)).2] at this

section Growth

variable {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

theorem degSteps_subset_Icc : degSteps k ℓ μ ini ⊆ Icc 1 (finalStep k ℓ μ ini) :=
  Finset.filter_subset _ _

theorem mainSteps_subset_Icc : mainSteps k ℓ μ ini ⊆ Icc 1 (finalStep k ℓ μ ini) :=
  Finset.filter_subset _ _

theorem mem_degSteps_or_mainSteps {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    i ∈ degSteps k ℓ μ ini ∨ i ∈ mainSteps k ℓ μ ini := by
  rw [← Finset.mem_union, degSteps_union_mainSteps]; exact hi

/-- Every step `i ∈ [m]` is of exactly one of the four types. -/
theorem step_cases {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    i ∈ degSteps k ℓ μ ini ∨ i ∈ bigBlueSteps k ℓ μ ini ∨ i ∈ redSteps k ℓ μ ini ∨
      i ∈ densitySteps k ℓ μ ini := by
  rcases mem_degSteps_or_mainSteps hi with h | h
  · exact Or.inl h
  rw [← bigBlueSteps_union_redOrDensitySteps, Finset.mem_union,
    ← redSteps_union_densitySteps, Finset.mem_union] at h
  tauto

/-- The size of `A` grows by one in each red step, and is unchanged otherwise. -/
theorem card_A_step {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    #(state k ℓ μ ini (i - 1)).A + (if i ∈ redSteps k ℓ μ ini then 1 else 0) ≤
      #(state k ℓ μ ini i).A := by
  classical
  rcases step_cases hi with h | h | h | h
  · have hr : i ∉ redSteps k ℓ μ ini := fun hr =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps h
        (redOrDensitySteps_subset (redSteps_subset hr))
    rw [if_neg hr, state_of_mem_degSteps h]; rfl
  · have hr : i ∉ redSteps k ℓ μ ini := fun hr =>
      Finset.disjoint_left.1 disjoint_bigBlueSteps_redOrDensitySteps h (redSteps_subset hr)
    rw [if_neg hr, state_of_mem_bigBlueSteps h]; rfl
  · rw [if_pos h, state_of_mem_redSteps h]
    show _ ≤ #(insert _ _)
    rw [Finset.card_insert_of_notMem]
    exact Finset.disjoint_left.1 (state k ℓ μ ini (i - 1)).hXA (centralX_mem _)
  · have hr : i ∉ redSteps k ℓ μ ini := fun hr =>
      Finset.disjoint_left.1 disjoint_redSteps_densitySteps hr h
    rw [if_neg hr, state_of_mem_densitySteps h]; simp; rfl

/-- The number of vertices added to `B` in step `i`: `|S|` in a big blue step, `1` in a
density-boost step, and `0` otherwise. -/
noncomputable def addedB (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℕ := by
  classical
  exact if i ∈ bigBlueSteps k ℓ μ ini then #(getBook G μ (state k ℓ μ ini (i - 1)).X).1
    else if i ∈ densitySteps k ℓ μ ini then 1 else 0

theorem card_B_step {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    #(state k ℓ μ ini (i - 1)).B + addedB k ℓ μ ini i ≤ #(state k ℓ μ ini i).B := by
  classical
  unfold addedB
  rcases step_cases hi with h | h | h | h
  · have hb : i ∉ bigBlueSteps k ℓ μ ini := fun hb =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps h (bigBlueSteps_subset hb)
    have hd : i ∉ densitySteps k ℓ μ ini := fun hd =>
      Finset.disjoint_left.1 disjoint_degSteps_mainSteps h
        (redOrDensitySteps_subset (densitySteps_subset hd))
    rw [if_neg hb, if_neg hd, state_of_mem_degSteps h]; rfl
  · rw [if_pos h, state_of_mem_bigBlueSteps h]
    show _ ≤ #(_ ∪ _)
    rw [Finset.card_union_of_disjoint]
    exact ((state k ℓ μ ini (i - 1)).hXB.mono_left
      (getBook_isBlueBook μ (state k ℓ μ ini (i - 1)).X).1).symm
  · have hb : i ∉ bigBlueSteps k ℓ μ ini := fun hb =>
      Finset.disjoint_left.1 disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
    have hd : i ∉ densitySteps k ℓ μ ini := fun hd =>
      Finset.disjoint_left.1 disjoint_redSteps_densitySteps h hd
    rw [if_neg hb, if_neg hd, state_of_mem_redSteps h]; simp; rfl
  · have hb : i ∉ bigBlueSteps k ℓ μ ini := fun hb =>
      Finset.disjoint_left.1 disjoint_bigBlueSteps_redOrDensitySteps hb (densitySteps_subset h)
    rw [if_neg hb, if_pos h, state_of_mem_densitySteps h]
    show _ ≤ #(insert _ _)
    rw [Finset.card_insert_of_notMem]
    exact Finset.disjoint_left.1 (state k ℓ μ ini (i - 1)).hXB (centralX_mem _)

/-- `t + |A₀| ≤ |A_m|`. -/
theorem card_redSteps_le :
    #(redSteps k ℓ μ ini) + #ini.A ≤ #(state k ℓ μ ini (finalStep k ℓ μ ini)).A := by
  have := sum_le_of_accumulate (fun i => #(state k ℓ μ ini i).A) (fun _ => 1)
    (redSteps k ℓ μ ini) (finalStep k ℓ μ ini)
    (fun i hi => mainSteps_subset_Icc (redOrDensitySteps_subset (redSteps_subset hi)))
    (fun i hi => card_A_step hi)
  simpa [state_zero] using this

theorem redSteps_subset_Icc : redSteps k ℓ μ ini ⊆ Icc 1 (finalStep k ℓ μ ini) :=
  fun _ hi => mainSteps_subset_Icc (redOrDensitySteps_subset (redSteps_subset hi))

theorem densitySteps_subset_Icc : densitySteps k ℓ μ ini ⊆ Icc 1 (finalStep k ℓ μ ini) :=
  fun _ hi => mainSteps_subset_Icc (redOrDensitySteps_subset (densitySteps_subset hi))

theorem bigBlueSteps_subset_Icc : bigBlueSteps k ℓ μ ini ⊆ Icc 1 (finalStep k ℓ μ ini) :=
  fun _ hi => mainSteps_subset_Icc (bigBlueSteps_subset hi)

/-- `∑_{i ∈ B} |S_i| + s + |B₀| ≤ |B_m|`. -/
theorem sum_addedB_le :
    ∑ i ∈ bigBlueSteps k ℓ μ ini ∪ densitySteps k ℓ μ ini, addedB k ℓ μ ini i + #ini.B ≤
      #(state k ℓ μ ini (finalStep k ℓ μ ini)).B := by
  classical
  have := sum_le_of_accumulate (fun i => #(state k ℓ μ ini i).B) (addedB k ℓ μ ini)
    (bigBlueSteps k ℓ μ ini ∪ densitySteps k ℓ μ ini) (finalStep k ℓ μ ini)
    (Finset.union_subset bigBlueSteps_subset_Icc densitySteps_subset_Icc)
    (fun i hi => by
      have h := card_B_step (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) hi
      split_ifs with h'
      · exact h
      · have : addedB k ℓ μ ini i = 0 := by
          unfold addedB
          rw [Finset.mem_union, not_or] at h'
          rw [if_neg h'.1, if_neg h'.2]
        omega)
  simpa [state_zero] using this

theorem disjoint_bigBlueSteps_densitySteps :
    Disjoint (bigBlueSteps k ℓ μ ini) (densitySteps k ℓ μ ini) :=
  disjoint_bigBlueSteps_redOrDensitySteps.mono_right densitySteps_subset

/-- `b |B| + s + |B₀| ≤ |B_m|` if every big blue step adds at least `b` vertices. -/
theorem card_bigBlue_mul_add_le {b : ℕ}
    (hb : ∀ i ∈ bigBlueSteps k ℓ μ ini, b ≤ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1) :
    b * #(bigBlueSteps k ℓ μ ini) + #(densitySteps k ℓ μ ini) + #ini.B ≤
      #(state k ℓ μ ini (finalStep k ℓ μ ini)).B := by
  classical
  refine le_trans ?_ sum_addedB_le
  rw [Finset.sum_union disjoint_bigBlueSteps_densitySteps]
  have h1 : b * #(bigBlueSteps k ℓ μ ini) ≤ ∑ i ∈ bigBlueSteps k ℓ μ ini, addedB k ℓ μ ini i := by
    rw [mul_comm, ← smul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun i hi => ?_
    unfold addedB; rw [if_pos hi]; exact hb i hi
  have h2 : #(densitySteps k ℓ μ ini) = ∑ i ∈ densitySteps k ℓ μ ini, addedB k ℓ μ ini i := by
    rw [Finset.card_eq_sum_ones]
    refine Finset.sum_congr rfl fun i hi => ?_
    unfold addedB
    rw [if_neg (Finset.disjoint_right.1 disjoint_bigBlueSteps_densitySteps hi), if_pos hi]
  omega

/-- A big blue step adds at least one vertex to `B` (for `k, ℓ ≥ 1`, `μ ≥ 0`). -/
theorem one_le_card_getBook (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) {i : ℕ}
    (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    1 ≤ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 := by
  classical
  have hB := (mem_bigBlueSteps.1 hi).2
  have hpos : 0 < (state k ℓ μ ini (i - 1)).numBigBlue μ :=
    lt_of_lt_of_le (one_le_ramsey hk (Nat.one_le_iff_ne_zero.2 (by
      rw [Ne, Nat.ceil_eq_zero, not_le]
      exact Real.rpow_pos_of_pos (by exact_mod_cast hℓ) _))) hB
  unfold numBigBlue at hpos
  obtain ⟨x, hx⟩ := Finset.card_pos.1 hpos
  rw [Finset.mem_filter] at hx
  exact Finset.card_pos.2 (getBook_fst_nonempty hμ hx.1 hx.2)

/-- [paper: Observation 4.4] (first part) `|R| ≤ k - 1` if there is no red `K_k`. -/
theorem card_redSteps_lt (hG : G.CliqueFree k) : #(redSteps k ℓ μ ini) < k :=
  lt_of_le_of_lt (le_trans (Nat.le_add_right _ _) card_redSteps_le)
    (card_lt_of_cliqueFree hG (state k ℓ μ ini _).redA)

/-- [paper: Observation 4.4] (second part) `|B| + |S| < ℓ` if there is no blue `K_ℓ`. -/
theorem card_bigBlue_add_density_lt (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ)
    (hG : Gᶜ.CliqueFree ℓ) :
    #(bigBlueSteps k ℓ μ ini) + #(densitySteps k ℓ μ ini) < ℓ := by
  have := card_bigBlue_mul_add_le (b := 1) (k := k) (ℓ := ℓ) (μ := μ) (ini := ini)
    (fun i hi => one_le_card_getBook hk hℓ hμ hi)
  have h2 := card_lt_of_cliqueFree hG (state k ℓ μ ini (finalStep k ℓ μ ini)).blueB
  omega

/-- The odd and even indices in `[m]`: `|D| ≤ |R ∪ B ∪ S| + 1`. -/
theorem card_degSteps_le : #(degSteps k ℓ μ ini) ≤ #(mainSteps k ℓ μ ini) + 1 := by
  classical
  -- `i ↦ i + 1` maps `D \ {m}` into the even indices
  have h : (degSteps k ℓ μ ini).erase (finalStep k ℓ μ ini) ⊆
      (mainSteps k ℓ μ ini).image (· - 1) := by
    intro i hi
    rw [Finset.mem_erase, mem_degSteps] at hi
    rw [Finset.mem_image]
    refine ⟨i + 1, mem_mainSteps.2 ⟨by omega, by omega, ?_⟩, by omega⟩
    exact hi.2.2.2.add_one
  have h1 := (Finset.card_le_card h).trans Finset.card_image_le
  have h2 := Finset.pred_card_le_card_erase (s := degSteps k ℓ μ ini)
    (a := finalStep k ℓ μ ini)
  omega

theorem card_mainSteps_eq : #(mainSteps k ℓ μ ini) = #(bigBlueSteps k ℓ μ ini) +
    #(redSteps k ℓ μ ini) + #(densitySteps k ℓ μ ini) := by
  rw [← bigBlueSteps_union_redOrDensitySteps, Finset.card_union_of_disjoint
    disjoint_bigBlueSteps_redOrDensitySteps, ← redSteps_union_densitySteps,
    Finset.card_union_of_disjoint disjoint_redSteps_densitySteps, add_assoc]

/-- [paper: Observation 4.4] (third part) `|D| ≤ k + ℓ + 1`. -/
theorem card_degSteps_le_add (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) (hG : G.CliqueFree k)
    (hG' : Gᶜ.CliqueFree ℓ) : #(degSteps k ℓ μ ini) ≤ k + ℓ + 1 := by
  have h1 := card_degSteps_le (k := k) (ℓ := ℓ) (μ := μ) (ini := ini)
  have h2 := card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) hG
  have h3 := card_bigBlue_add_density_lt (ini := ini) hk hℓ hμ hG'
  rw [card_mainSteps_eq] at h1
  omega

/-- [paper: Lemma 4.3] If every big blue step adds at least `b ≥ ℓ^{1/4}` vertices to `B`
and there is no blue `K_ℓ`, then `|B| ≤ ℓ^{3/4}`. -/
theorem lemma_4_3 {b : ℕ} (hbℓ : (ℓ : ℝ) ^ (1 / 4 : ℝ) ≤ b)
    (hb : ∀ i ∈ bigBlueSteps k ℓ μ ini, b ≤ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1)
    (hG : Gᶜ.CliqueFree ℓ) :
    (#(bigBlueSteps k ℓ μ ini) : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) := by
  have h1 := card_bigBlue_mul_add_le hb
  have h2 := card_lt_of_cliqueFree hG (state k ℓ μ ini (finalStep k ℓ μ ini)).blueB
  have h3 : b * #(bigBlueSteps k ℓ μ ini) ≤ ℓ := by omega
  rcases Nat.eq_zero_or_pos ℓ with hℓ | hℓ
  · subst hℓ; omega
  have hℓR : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have hpow : (ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (3 / 4 : ℝ) = ℓ := by
    rw [← Real.rpow_add hℓR]; norm_num
  have h4 : (b : ℝ) * #(bigBlueSteps k ℓ μ ini) ≤ ℓ := by exact_mod_cast h3
  have hq : 0 < (ℓ : ℝ) ^ (1 / 4 : ℝ) := Real.rpow_pos_of_pos hℓR _
  by_contra hcon
  push Not at hcon
  have : (ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (3 / 4 : ℝ) <
      (b : ℝ) * #(bigBlueSteps k ℓ μ ini) :=
    mul_lt_mul' hbℓ hcon (Real.rpow_nonneg hℓR.le _) (hq.trans_le hbℓ)
  linarith

end Growth

end ExponentialRamsey
