/-
# Section 3: running the Book Algorithm

We show that the algorithm terminates, and set up the notation used in Sections 4–8:
* `finalStep` = `m`, the number of steps;
* `state i` = the configuration after step `i` (`X_i = (state i).X`, `p_i = (state i).p`);
* the sets of indices `redSteps` = `R`, `bigBlueSteps` = `B`, `densitySteps` = `S`,
  `degSteps` = `D`, which partition `[m] = {1, …, m}`;
* the central vertex `x_i` and `β_i = |N_B(x_i) ∩ X_{i-1}| / |X_{i-1}|`, equation (9).
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Progress

/-- A threshold used in the stopping condition is at most the other one. -/
theorem ceil_rpow_two_thirds_le (ℓ : ℕ) :
    ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ ⌈(ℓ : ℝ) ^ (3 / 4 : ℝ)⌉₊ := by
  apply Nat.ceil_mono
  rcases Nat.eq_zero_or_pos ℓ with rfl | hℓ
  · simp
  · exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hℓ) (by norm_num)

theorem one_le_ramsey {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) : 1 ≤ ramsey k m := by
  rw [Nat.one_le_iff_ne_zero, Ne, ← Nat.le_zero, ramsey_le_iff]
  intro h
  rcases h ⊥ with h | h
  · exact h (fun s hs => by
      have := Finset.card_le_univ s; rw [hs.card_eq] at this; simp at this; omega)
  · exact h (fun s hs => by
      have := Finset.card_le_univ s; rw [hs.card_eq] at this; simp at this; omega)

/-- If the algorithm has not stopped and no big blue step is taken, there is a candidate for
the central vertex. -/
theorem candidates_nonempty {k ℓ : ℕ} {μ : ℝ} {C : Config G} (hC : ¬ C.Stops k ℓ)
    (hB : ¬ ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ C.numBigBlue μ) :
    (C.candidates μ).Nonempty := by
  classical
  rw [Stops, not_or, not_le] at hC
  rw [not_le] at hB
  have hlt : C.numBigBlue μ < #C.X :=
    hB.trans_le ((ramsey_mono_right (ceil_rpow_two_thirds_le ℓ)).trans hC.1.le)
  by_contra hne
  rw [Finset.not_nonempty_iff_eq_empty] at hne
  apply hlt.not_ge
  unfold numBigBlue
  apply Finset.card_le_card
  intro x hx
  rw [Finset.mem_filter]
  refine ⟨hx, ?_⟩
  by_contra hlt'
  have : x ∈ C.candidates μ := mem_candidates.2 ⟨hx, (not_le.1 hlt').le⟩
  simp [hne] at this

/-- In a big blue step the book has a nonempty spine (assuming `μ ≥ 0`). -/
theorem getBook_fst_nonempty {μ : ℝ} (hμ : 0 ≤ μ) {X : Finset V} {x : V} (hx : x ∈ X)
    (hbig : μ * #X ≤ (#(blueNbhd G x X) : ℝ)) : (getBook G μ X).1.Nonempty := by
  rw [← Finset.card_pos]
  refine lt_of_lt_of_le ?_ (getBook_max μ X (S := {x}) (T := blueNbhd G x X) ?_)
  · simp
  refine mem_usefulBooks.2 ⟨⟨by simpa using hx, blueNbhd_subset, ?_, by simp, ?_⟩, ?_⟩
  · simp
  · intro s hs t ht
    rw [Finset.mem_singleton] at hs
    subst hs
    exact (mem_blueNbhd.1 ht).2
  · simp only [Finset.card_singleton, pow_one]
    have : 0 ≤ μ * #X := mul_nonneg hμ (Nat.cast_nonneg _)
    linarith

/-- The degree regularisation step does not increase `X`. -/
theorem degStep_X_subset (k : ℕ) (p₀ : ℝ) (C : Config G) : (C.degStep k p₀).X ⊆ C.X :=
  degKeep_subset

/-- Steps 2–5 strictly decrease `X`, provided the algorithm has not stopped. -/
theorem mainStep_X_ssubset {k ℓ : ℕ} {μ p₀ : ℝ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ)
    {C : Config G} (hC : ¬ C.Stops k ℓ) : (C.mainStep k ℓ μ p₀).X ⊂ C.X := by
  classical
  unfold mainStep
  split_ifs with hB hc hred
  · -- big blue step
    have hpos : 0 < C.numBigBlue μ :=
      lt_of_lt_of_le (one_le_ramsey hk (Nat.one_le_iff_ne_zero.2 (by
        rw [Ne, Nat.ceil_eq_zero, not_le]
        exact Real.rpow_pos_of_pos (by exact_mod_cast hℓ) _))) hB
    unfold numBigBlue at hpos
    obtain ⟨x, hx⟩ := Finset.card_pos.1 hpos
    rw [Finset.mem_filter] at hx
    obtain ⟨s, hs⟩ := getBook_fst_nonempty hμ hx.1 hx.2
    have hbook := getBook_isBlueBook (G := G) μ C.X
    refine Finset.ssubset_iff_subset_ne.2 ⟨hbook.2.1, fun h => ?_⟩
    have hsT : s ∉ (getBook G μ C.X).2 := Finset.disjoint_left.1 hbook.2.2.1 hs
    exact hsT ((show (C.bigBlueStep μ).X = (getBook G μ C.X).2 from rfl) ▸ h ▸ hbook.1 hs)
  · -- red step
    refine Finset.ssubset_iff_subset_ne.2 ⟨redNbhd_subset, fun h => ?_⟩
    have hx := C.centralVertex_mem μ hc
    exact not_mem_redNbhd_self ((show (C.redStep _ hx).X = redNbhd G _ C.X from rfl) ▸ h ▸ hx)
  · -- density-boost step
    refine Finset.ssubset_iff_subset_ne.2 ⟨blueNbhd_subset, fun h => ?_⟩
    have hx := C.centralVertex_mem μ hc
    exact not_mem_blueNbhd_self
      ((show (C.densityStep _ hx).X = blueNbhd G _ C.X from rfl) ▸ h ▸ hx)
  · exact absurd (candidates_nonempty hC hB) hc

end Progress

section Run

variable (k ℓ : ℕ) (μ : ℝ) (ini : Config G)

theorem algOpt_zero : algOpt k ℓ μ ini 0 = some ini := rfl

theorem algOpt_succ (i : ℕ) :
    algOpt k ℓ μ ini (i + 1) = (algOpt k ℓ μ ini i).bind fun C => by
      classical
      exact if C.Stops k ℓ then none
        else some (if Even i then C.degStep k ini.p else C.mainStep k ℓ μ ini.p) := rfl

variable {k ℓ μ ini}

theorem algOpt_succ_of_some {i : ℕ} {C : Config G} (hi : algOpt k ℓ μ ini i = some C)
    (hC : ¬ C.Stops k ℓ) :
    algOpt k ℓ μ ini (i + 1) =
      some (if Even i then C.degStep k ini.p else C.mainStep k ℓ μ ini.p) := by
  classical
  rw [algOpt_succ, hi, Option.bind_some]
  simp only [hC, if_false]

theorem algOpt_succ_of_stops {i : ℕ} {C : Config G} (hi : algOpt k ℓ μ ini i = some C)
    (hC : C.Stops k ℓ) : algOpt k ℓ μ ini (i + 1) = none := by
  classical
  rw [algOpt_succ, hi, Option.bind_some]
  simp only [hC, if_true]

theorem algOpt_succ_of_none {i : ℕ} (hi : algOpt k ℓ μ ini i = none) :
    algOpt k ℓ μ ini (i + 1) = none := by
  rw [algOpt_succ, hi, Option.bind_none]

theorem algOpt_none_of_le {i j : ℕ} (hij : i ≤ j) (hi : algOpt k ℓ μ ini i = none) :
    algOpt k ℓ μ ini j = none := by
  induction j, hij using Nat.le_induction with
  | base => exact hi
  | succ j _ ih => exact algOpt_succ_of_none ih

/-- The size of `X` decreases by at least one in every second step. -/
theorem card_X_add_le (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) :
    ∀ i : ℕ, ∀ C : Config G, algOpt k ℓ μ ini i = some C → #C.X + i / 2 ≤ #ini.X := by
  intro i
  induction i with
  | zero =>
    intro C hC
    rw [algOpt_zero, Option.some_inj] at hC
    subst hC
    simp
  | succ i ih =>
    intro C' hC'
    classical
    rw [algOpt_succ] at hC'
    cases hi : algOpt k ℓ μ ini i with
    | none => rw [hi, Option.bind_none] at hC'; exact absurd hC' (by simp)
    | some C =>
      rw [hi, Option.bind_some] at hC'
      have hC := ih C hi
      by_cases hstop : C.Stops k ℓ
      · simp [hstop] at hC'
      simp only [hstop, if_false, Option.some_inj] at hC'
      subst hC'
      by_cases he : Even i
      · simp only [he, if_true]
        have h1 := Finset.card_le_card (degStep_X_subset k ini.p C)
        have h2 : (i + 1) / 2 = i / 2 := by
          obtain ⟨j, rfl⟩ := he; omega
        omega
      · simp only [he, if_false]
        have h1 := Finset.card_lt_card (mainStep_X_ssubset (p₀ := ini.p) hk hℓ hμ hstop)
        have h2 : (i + 1) / 2 = i / 2 + 1 := by
          rw [Nat.not_even_iff_odd] at he
          obtain ⟨j, rfl⟩ := he; omega
        omega

/-- The algorithm terminates. -/
theorem algOpt_terminates (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) :
    ∃ i, algOpt k ℓ μ ini (i + 1) = none := by
  refine ⟨2 * #ini.X + 1, ?_⟩
  cases h : algOpt k ℓ μ ini (2 * #ini.X + 1 + 1) with
  | none => rfl
  | some C =>
    have := card_X_add_le hk hℓ hμ _ C h
    omega

variable (k ℓ μ ini)

open Classical in
/-- The number `m` of steps taken by the algorithm (the paper's `m`): the last index with
a state. (Set to `0` in the degenerate cases `k = 0`, `ℓ = 0` or `μ < 0`.) -/
noncomputable def finalStep : ℕ :=
  if h : ∃ i, algOpt k ℓ μ ini (i + 1) = none then Nat.find h else 0

/-- The state after step `i`, for `0 ≤ i ≤ m`. -/
noncomputable def state (i : ℕ) : Config G := (algOpt k ℓ μ ini i).getD ini

variable {k ℓ μ ini}

theorem finalStep_spec (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) :
    algOpt k ℓ μ ini (finalStep k ℓ μ ini + 1) = none := by
  classical
  have h := algOpt_terminates (ini := ini) hk hℓ hμ
  rw [finalStep, dif_pos h]
  exact Nat.find_spec h

theorem algOpt_some_of_lt_succ_finalStep {i : ℕ} (hi : i ≤ finalStep k ℓ μ ini) :
    algOpt k ℓ μ ini i = some (state k ℓ μ ini i) := by
  classical
  have key : ∀ i, i ≤ finalStep k ℓ μ ini → (algOpt k ℓ μ ini i).isSome := by
    intro i hi
    by_cases h : ∃ i, algOpt k ℓ μ ini (i + 1) = none
    · rw [finalStep, dif_pos h] at hi
      cases i with
      | zero => rfl
      | succ i =>
        have := Nat.find_min h (show i < Nat.find h by omega)
        exact Option.isSome_iff_ne_none.2 this
    · push Not at h
      cases i with
      | zero => rfl
      | succ i => exact Option.isSome_iff_ne_none.2 (h i)
  obtain ⟨C, hC⟩ := Option.isSome_iff_exists.1 (key i hi)
  rw [hC, state, hC, Option.getD_some]

theorem state_zero : state k ℓ μ ini 0 = ini := rfl

/-- Before the final step, the algorithm has not stopped. -/
theorem not_stops_of_lt_finalStep {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    ¬ (state k ℓ μ ini i).Stops k ℓ := by
  intro hs
  have h1 := algOpt_succ_of_stops (algOpt_some_of_lt_succ_finalStep hi.le) hs
  have h2 := algOpt_some_of_lt_succ_finalStep (ini := ini) (show i + 1 ≤ _ from hi)
  rw [h1] at h2
  exact absurd h2 (by simp)

/-- At the final step the algorithm has stopped. -/
theorem stops_finalStep (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hμ : 0 ≤ μ) :
    (state k ℓ μ ini (finalStep k ℓ μ ini)).Stops k ℓ := by
  by_contra hs
  have h1 := algOpt_succ_of_some (algOpt_some_of_lt_succ_finalStep le_rfl) hs
  rw [finalStep_spec hk hℓ hμ] at h1
  exact absurd h1 (by simp)

/-- The transition rule for steps `i + 1 ≤ m`. -/
theorem state_succ {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    state k ℓ μ ini (i + 1) =
      if Even i then (state k ℓ μ ini i).degStep k ini.p
      else (state k ℓ μ ini i).mainStep k ℓ μ ini.p := by
  have h1 := algOpt_succ_of_some (algOpt_some_of_lt_succ_finalStep hi.le)
    (not_stops_of_lt_finalStep hi)
  rw [algOpt_some_of_lt_succ_finalStep (show i + 1 ≤ _ from hi), Option.some_inj] at h1
  exact h1

end Run

section Steps

variable (k ℓ : ℕ) (μ : ℝ) (ini : Config G)

/-- `D`: the degree regularisation steps, i.e. the odd indices in `[m]`. -/
noncomputable def degSteps : Finset ℕ :=
  (Finset.Icc 1 (finalStep k ℓ μ ini)).filter fun i => Odd i

/-- The steps `i ∈ [m]` formed by Steps 2–5 (the even indices). -/
noncomputable def mainSteps : Finset ℕ :=
  (Finset.Icc 1 (finalStep k ℓ μ ini)).filter fun i => Even i

/-- `B`: the big blue steps. -/
noncomputable def bigBlueSteps : Finset ℕ := by
  classical
  exact (mainSteps k ℓ μ ini).filter fun i =>
    ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ (state k ℓ μ ini (i - 1)).numBigBlue μ

/-- `R ∪ S`: the steps in which a central vertex is chosen. -/
noncomputable def redOrDensitySteps : Finset ℕ := by
  classical
  exact (mainSteps k ℓ μ ini).filter fun i =>
    ¬ ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ (state k ℓ μ ini (i - 1)).numBigBlue μ

variable {k ℓ μ ini}

theorem mem_degSteps {i : ℕ} : i ∈ degSteps k ℓ μ ini ↔ 1 ≤ i ∧ i ≤ finalStep k ℓ μ ini ∧ Odd i :=
  by simp [degSteps, and_assoc]

theorem mem_mainSteps {i : ℕ} :
    i ∈ mainSteps k ℓ μ ini ↔ 1 ≤ i ∧ i ≤ finalStep k ℓ μ ini ∧ Even i := by
  simp [mainSteps, and_assoc]

theorem mem_bigBlueSteps {i : ℕ} : i ∈ bigBlueSteps k ℓ μ ini ↔ i ∈ mainSteps k ℓ μ ini ∧
    ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ (state k ℓ μ ini (i - 1)).numBigBlue μ := by
  classical
  unfold bigBlueSteps
  rw [Finset.mem_filter]

theorem mem_redOrDensitySteps {i : ℕ} : i ∈ redOrDensitySteps k ℓ μ ini ↔
    i ∈ mainSteps k ℓ μ ini ∧
      ¬ ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ (state k ℓ μ ini (i - 1)).numBigBlue μ := by
  classical
  unfold redOrDensitySteps
  rw [Finset.mem_filter]

/-- Steps in `R ∪ S` have a nonempty set of candidates for the central vertex. -/
theorem candidates_nonempty_of_mem {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) :
    ((state k ℓ μ ini (i - 1)).candidates μ).Nonempty := by
  rw [mem_redOrDensitySteps, mem_mainSteps] at hi
  exact candidates_nonempty (not_stops_of_lt_finalStep (by omega)) hi.2

/-- The central vertex `x_i` of a red or density-boost step `i`. -/
noncomputable def centralX {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) : V :=
  (state k ℓ μ ini (i - 1)).centralVertex μ (candidates_nonempty_of_mem hi)

theorem centralX_mem {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) :
    centralX hi ∈ (state k ℓ μ ini (i - 1)).X :=
  centralVertex_mem _ _ _

variable (k ℓ μ ini)

/-- `R`: the red steps. -/
noncomputable def redSteps : Finset ℕ := by
  classical
  exact (redOrDensitySteps k ℓ μ ini).attach.filter (fun i =>
    (state k ℓ μ ini (i.1 - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i.1 - 1)).p) ≤
      redDensity G (redNbhd G (centralX i.2) (state k ℓ μ ini (i.1 - 1)).X)
        (redNbhd G (centralX i.2) (state k ℓ μ ini (i.1 - 1)).Y)) |>.map
    (Function.Embedding.subtype _)

/-- `S`: the density-boost steps. -/
noncomputable def densitySteps : Finset ℕ := by
  classical
  exact (redOrDensitySteps k ℓ μ ini).attach.filter (fun i =>
    ¬ (state k ℓ μ ini (i.1 - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i.1 - 1)).p) ≤
      redDensity G (redNbhd G (centralX i.2) (state k ℓ μ ini (i.1 - 1)).X)
        (redNbhd G (centralX i.2) (state k ℓ μ ini (i.1 - 1)).Y)) |>.map
    (Function.Embedding.subtype _)

variable {k ℓ μ ini}

/-- The red-step condition of Step 4 at step `i`. -/
def RedCond {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) : Prop :=
  (state k ℓ μ ini (i - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤
    redDensity G (redNbhd G (centralX hi) (state k ℓ μ ini (i - 1)).X)
      (redNbhd G (centralX hi) (state k ℓ μ ini (i - 1)).Y)

theorem mem_redSteps {i : ℕ} :
    i ∈ redSteps k ℓ μ ini ↔ ∃ hi : i ∈ redOrDensitySteps k ℓ μ ini, RedCond hi := by
  classical
  unfold redSteps RedCond
  simp

theorem mem_densitySteps {i : ℕ} :
    i ∈ densitySteps k ℓ μ ini ↔ ∃ hi : i ∈ redOrDensitySteps k ℓ μ ini, ¬ RedCond hi := by
  classical
  unfold densitySteps RedCond
  simp

theorem redSteps_subset : redSteps k ℓ μ ini ⊆ redOrDensitySteps k ℓ μ ini := fun _ h =>
  (mem_redSteps.1 h).1

theorem densitySteps_subset : densitySteps k ℓ μ ini ⊆ redOrDensitySteps k ℓ μ ini := fun _ h =>
  (mem_densitySteps.1 h).1

theorem redOrDensitySteps_subset : redOrDensitySteps k ℓ μ ini ⊆ mainSteps k ℓ μ ini :=
  fun _ h => (mem_redOrDensitySteps.1 h).1

theorem bigBlueSteps_subset : bigBlueSteps k ℓ μ ini ⊆ mainSteps k ℓ μ ini :=
  fun _ h => (mem_bigBlueSteps.1 h).1

/-- The partition `R ∪ S = R ∪ S` (as sets of indices with a central vertex). -/
theorem redSteps_union_densitySteps :
    redSteps k ℓ μ ini ∪ densitySteps k ℓ μ ini = redOrDensitySteps k ℓ μ ini := by
  ext i
  rw [Finset.mem_union, mem_redSteps, mem_densitySteps]
  constructor
  · rintro (⟨h, -⟩ | ⟨h, -⟩) <;> exact h
  · intro h
    by_cases hc : RedCond h
    · exact Or.inl ⟨h, hc⟩
    · exact Or.inr ⟨h, hc⟩

theorem disjoint_redSteps_densitySteps :
    Disjoint (redSteps k ℓ μ ini) (densitySteps k ℓ μ ini) := by
  rw [Finset.disjoint_left]
  rintro i h₁ h₂
  obtain ⟨_, hc⟩ := mem_redSteps.1 h₁
  obtain ⟨_, hc'⟩ := mem_densitySteps.1 h₂
  exact hc' hc

theorem disjoint_bigBlueSteps_redOrDensitySteps :
    Disjoint (bigBlueSteps k ℓ μ ini) (redOrDensitySteps k ℓ μ ini) := by
  rw [Finset.disjoint_left]
  intro i h₁ h₂
  exact (mem_redOrDensitySteps.1 h₂).2 (mem_bigBlueSteps.1 h₁).2

theorem bigBlueSteps_union_redOrDensitySteps :
    bigBlueSteps k ℓ μ ini ∪ redOrDensitySteps k ℓ μ ini = mainSteps k ℓ μ ini := by
  ext i
  rw [Finset.mem_union, mem_bigBlueSteps, mem_redOrDensitySteps]
  tauto

theorem disjoint_degSteps_mainSteps : Disjoint (degSteps k ℓ μ ini) (mainSteps k ℓ μ ini) := by
  rw [Finset.disjoint_left]
  intro i h₁ h₂
  exact Nat.not_even_iff_odd.2 (mem_degSteps.1 h₁).2.2 (mem_mainSteps.1 h₂).2.2

theorem degSteps_union_mainSteps :
    degSteps k ℓ μ ini ∪ mainSteps k ℓ μ ini = Finset.Icc 1 (finalStep k ℓ μ ini) := by
  ext i
  rw [Finset.mem_union, mem_degSteps, mem_mainSteps, Finset.mem_Icc]
  rcases Nat.even_or_odd i with h | h
  · simp [h, Nat.not_odd_iff_even.2 h]
  · simp [h, Nat.not_even_iff_odd.2 h]

/-! ### The effect of each type of step -/

theorem state_of_mem_degSteps {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    state k ℓ μ ini i = (state k ℓ μ ini (i - 1)).degStep k ini.p := by
  obtain ⟨h1, h2, h3⟩ := mem_degSteps.1 hi
  obtain ⟨j, rfl⟩ := h3
  have := state_succ (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) (i := 2 * j) (by omega)
  simpa using this

theorem state_of_mem_mainSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) :
    state k ℓ μ ini i = (state k ℓ μ ini (i - 1)).mainStep k ℓ μ ini.p := by
  obtain ⟨h1, h2, h3⟩ := mem_mainSteps.1 hi
  have hodd : ¬ Even (i - 1) := by
    obtain ⟨j, rfl⟩ := h3
    rw [Nat.not_even_iff_odd]
    exact ⟨j - 1, by omega⟩
  have := state_succ (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) (i := i - 1) (by omega)
  rw [Nat.sub_add_cancel h1] at this
  simpa [hodd] using this

theorem state_of_mem_bigBlueSteps {i : ℕ} (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    state k ℓ μ ini i = (state k ℓ μ ini (i - 1)).bigBlueStep μ := by
  classical
  rw [state_of_mem_mainSteps (bigBlueSteps_subset hi), mainStep,
    if_pos (mem_bigBlueSteps.1 hi).2]

theorem state_of_mem_redSteps {i : ℕ} (hi : i ∈ redSteps k ℓ μ ini) :
    state k ℓ μ ini i =
      (state k ℓ μ ini (i - 1)).redStep (centralX (redSteps_subset hi))
        (centralX_mem (redSteps_subset hi)) := by
  classical
  obtain ⟨h, hc⟩ := mem_redSteps.1 hi
  rw [state_of_mem_mainSteps (redOrDensitySteps_subset h), mainStep,
    if_neg (mem_redOrDensitySteps.1 h).2, dif_pos (candidates_nonempty_of_mem h)]
  exact if_pos hc

theorem state_of_mem_densitySteps {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    state k ℓ μ ini i =
      (state k ℓ μ ini (i - 1)).densityStep (centralX (densitySteps_subset hi))
        (centralX_mem (densitySteps_subset hi)) := by
  classical
  obtain ⟨h, hc⟩ := mem_densitySteps.1 hi
  rw [state_of_mem_mainSteps (redOrDensitySteps_subset h), mainStep,
    if_neg (mem_redOrDensitySteps.1 h).2, dif_pos (candidates_nonempty_of_mem h)]
  exact if_neg hc

/-- `β_i = |N_B(x_i) ∩ X_{i-1}| / |X_{i-1}|`, equation (9). -/
noncomputable def beta {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) : ℝ :=
  #(blueNbhd G (centralX hi) (state k ℓ μ ini (i - 1)).X) / #(state k ℓ μ ini (i - 1)).X

end Steps

end ExponentialRamsey
