/-
# Tools for Sections 9 and 10

* Restricting a colouring to a set of vertices `U` (as a graph on the subtype `↥U`), which
  preserves red densities and turns "no red `K_k` inside `U`" into `CliqueFree k`.
* Blue "Erdős–Szekeres" steps: the common blue neighbourhood of a blue clique `S`, and how a
  blue clique inside it extends `S`.
* Binomial identities and bounds:
  `C(k + ℓ - m - 1, ℓ - m - 1) (k + ℓ - m) = C(k + ℓ - m, ℓ - m) (ℓ - m)` and
  `C(k + r, r) ≥ ((k + r)/r)^r`.
-/
import ExponentialRamsey.Book.Final
import ExponentialRamsey.Book.Partition

namespace ExponentialRamsey

open Finset Real

section Restrict

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V)

/-- The colouring restricted to `U`, as a graph on the subtype `↥U`. -/
abbrev restr : SimpleGraph {x // x ∈ U} := G.comap (Function.Embedding.subtype (· ∈ U))

instance restr_decRel : DecidableRel (restr G U).Adj := fun a b =>
  inferInstanceAs (Decidable (G.Adj a b))

variable {G U}

theorem map_subtype_eq {X : Finset V} (hX : X ⊆ U) :
    (X.subtype (· ∈ U)).map (Function.Embedding.subtype (· ∈ U)) = X :=
  Finset.subtype_map_of_mem fun _ hx => hX hx

theorem card_subtype_eq {X : Finset V} (hX : X ⊆ U) : #(X.subtype (· ∈ U)) = #X := by
  conv_rhs => rw [← map_subtype_eq hX]
  rw [Finset.card_map]

theorem redNbhd_restr {Y : Finset V} (hY : Y ⊆ U) (x : {x // x ∈ U}) :
    #(redNbhd (restr G U) x (Y.subtype (· ∈ U))) = #(redNbhd G x Y) := by
  have : (redNbhd (restr G U) x (Y.subtype (· ∈ U))).map (Function.Embedding.subtype (· ∈ U)) =
      redNbhd G x Y := by
    unfold redNbhd
    conv_rhs => rw [← map_subtype_eq hY]
    rw [Finset.filter_map]
    rfl
  rw [← this, Finset.card_map]

theorem redEdges_restr {X Y : Finset V} (hX : X ⊆ U) (hY : Y ⊆ U) :
    redEdges (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) = redEdges G X Y := by
  unfold redEdges
  conv_rhs => rw [← map_subtype_eq hX]
  rw [Finset.sum_map]
  exact Finset.sum_congr rfl fun x _ => redNbhd_restr hY x

theorem redDensity_restr {X Y : Finset V} (hX : X ⊆ U) (hY : Y ⊆ U) :
    redDensity (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) = redDensity G X Y := by
  unfold redDensity
  rw [redEdges_restr hX hY, card_subtype_eq hX, card_subtype_eq hY]

theorem disjoint_subtype {X Y : Finset V} (h : Disjoint X Y) :
    Disjoint (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) := by
  rw [Finset.disjoint_left]
  intro a ha hb
  rw [Finset.mem_subtype] at ha hb
  exact Finset.disjoint_left.1 h ha hb

/-- A clique of the restricted graph is a clique of `G` inside `U`. -/
theorem cliqueFree_restr {H : SimpleGraph V} {k : ℕ} (h : ¬ HasClique H k U) :
    (H.comap (Function.Embedding.subtype (· ∈ U))).CliqueFree k := by
  intro s hs
  apply h
  refine ⟨s.map (Function.Embedding.subtype (· ∈ U)), ?_, ?_⟩
  · intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.1 hx
    exact y.2
  · refine ⟨?_, by rw [Finset.card_map, hs.card_eq]⟩
    intro x hx y hy hxy
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hx)
    obtain ⟨b, hb, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hy)
    have hab : a ≠ b := fun h => hxy (h ▸ rfl)
    exact hs.isClique (Finset.mem_coe.2 ha) (Finset.mem_coe.2 hb) hab

theorem cliqueFree_restr_red {k : ℕ} (h : ¬ HasClique G k U) : (restr G U).CliqueFree k :=
  cliqueFree_restr h

theorem cliqueFree_restr_blue {ℓ : ℕ} (h : ¬ HasClique Gᶜ ℓ U) : (restr G U)ᶜ.CliqueFree ℓ := by
  rw [compl_comap_of_injective]
  exact cliqueFree_restr h

end Restrict

section Degrees

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- Red and blue degrees inside `U` add up to `|U| - 1`. -/
theorem red_add_blue_nbhd {U : Finset V} {u : V} (hu : u ∈ U) :
    #(redNbhd G u U) + #(redNbhd Gᶜ u U) + 1 = #U := by
  have h1 : U.filter (Gᶜ.Adj u) = (U.erase u).filter (fun y => ¬ G.Adj u y) := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_erase, SimpleGraph.compl_adj]
    constructor
    · rintro ⟨hy, hne, hadj⟩; exact ⟨⟨hne.symm, hy⟩, hadj⟩
    · rintro ⟨⟨hne, hy⟩, hadj⟩; exact ⟨hy, hne.symm, hadj⟩
  have h2 : U.filter (G.Adj u) = (U.erase u).filter (G.Adj u) := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_erase]
    constructor
    · rintro ⟨hy, hadj⟩; exact ⟨⟨fun h => by subst h; exact G.irrefl hadj, hy⟩, hadj⟩
    · rintro ⟨⟨-, hy⟩, hadj⟩; exact ⟨hy, hadj⟩
  rw [redNbhd, redNbhd, h1, h2, Finset.card_filter_add_card_filter_not, Finset.card_erase_of_mem hu]
  have : 0 < #U := Finset.card_pos.2 ⟨u, hu⟩
  omega

/-- If the blue degrees in `U` sum to at most `c |U|(|U|-1)` then the red degrees sum to at
least `(1 - c)|U|(|U|-1)`. -/
theorem red_sum_of_blue_sum {U : Finset V} {c : ℝ}
    (h : ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) ≤ c * (#U * (#U - 1))) :
    (1 - c) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) := by
  have : ∑ u ∈ U, ((#(redNbhd G u U) : ℝ) + #(redNbhd Gᶜ u U)) = #U * (#U - 1) := by
    rw [Finset.sum_congr rfl fun u hu => (show ((#(redNbhd G u U) : ℝ) + #(redNbhd Gᶜ u U)) =
      #U - 1 by have := red_add_blue_nbhd (G := G) hu; rw [← this]; push_cast; ring)]
    rw [Finset.sum_const, nsmul_eq_mul]
  rw [Finset.sum_add_distrib] at this
  linarith

/-- If the blue degrees in `U` sum to more than `c |U| (|U| - 1)`, some vertex has blue degree at
least `c (|U| - 1)`. -/
theorem exists_blue_deg {U : Finset V} {c : ℝ}
    (h : c * (#U * (#U - 1)) < ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ)) :
    ∃ u ∈ U, c * (#U - 1) ≤ #(redNbhd Gᶜ u U) := by
  by_contra hne
  push Not at hne
  have hU : U.Nonempty := by
    rcases U.eq_empty_or_nonempty with h0 | h0
    · subst h0; simp at h
    · exact h0
  have := Finset.sum_lt_sum_of_nonempty hU hne
  rw [Finset.sum_const, nsmul_eq_mul] at this
  linarith

end Degrees

section BlueSteps

variable {V : Type*} [DecidableEq V] [Fintype V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The common blue neighbourhood `N_B(x_1) ∩ ⋯ ∩ N_B(x_m)` of `S = {x_1, …, x_m}`. -/
def blueCore (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : Finset V :=
  Finset.univ.filter fun y => ∀ x ∈ S, Gᶜ.Adj x y

theorem blueCore_empty : blueCore G ∅ = Finset.univ := by
  ext; simp [blueCore]

theorem not_mem_of_mem_blueCore {S : Finset V} {y : V} (hy : y ∈ blueCore G S) : y ∉ S := by
  intro h
  have := (Finset.mem_filter.1 hy).2 y h
  exact Gᶜ.irrefl this

/-- Adding a vertex of the common blue neighbourhood keeps a blue clique. -/
theorem isClique_insert_blueCore {S : Finset V} (hS : Gᶜ.IsClique (S : Set V)) {y : V}
    (hy : y ∈ blueCore G S) : Gᶜ.IsClique ((insert y S : Finset V) : Set V) := by
  rw [Finset.coe_insert]
  exact hS.insert fun b hb _ => ((Finset.mem_filter.1 hy).2 b hb).symm

theorem blueCore_insert {S : Finset V} {y : V} (hy : y ∈ blueCore G S) :
    blueCore G (insert y S) = redNbhd Gᶜ y (blueCore G S) := by
  ext z
  simp only [blueCore, redNbhd, Finset.mem_filter, Finset.mem_univ, true_and,
    Finset.mem_insert, forall_eq_or_imp]
  tauto

/-- A blue `K_j` in the common blue neighbourhood of a blue clique `S` gives a blue
`K_{|S| + j}`. -/
theorem hasClique_of_blueCore {S : Finset V} (hS : Gᶜ.IsClique (S : Set V)) {j : ℕ}
    (h : HasClique Gᶜ j (blueCore G S)) : HasClique Gᶜ (#S + j) Finset.univ := by
  obtain ⟨T, hT, hTc⟩ := h
  have hdisj : Disjoint S T := by
    rw [Finset.disjoint_right]
    intro y hy
    exact not_mem_of_mem_blueCore (hT hy)
  refine ⟨S ∪ T, Finset.subset_univ _, ?_, ?_⟩
  · rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
    refine ⟨hS, hTc.isClique, fun a ha b hb _ => ?_⟩
    have := (Finset.mem_filter.1 (hT hb)).2 a ha
    exact ⟨this, this.symm⟩
  · rw [Finset.card_union_of_disjoint hdisj, hTc.card_eq]

end BlueSteps

section Binomial

/-- `C(N, r) r = C(N - 1, r - 1) N` in the form used for the blue steps:
`C(k + (ℓ - m), ℓ - m) (ℓ - m) = C(k + (ℓ - (m+1)), ℓ - (m+1)) (k + ℓ - m)` for `m < ℓ`. -/
theorem choose_blue_step (k ℓ m : ℕ) (hm : m < ℓ) :
    ((k + (ℓ - (m + 1))).choose (ℓ - (m + 1)) : ℝ) * (k + (ℓ - m) : ℕ) =
      ((k + (ℓ - m)).choose (ℓ - m) : ℝ) * (ℓ - m : ℕ) := by
  have h := Nat.add_one_mul_choose_eq (k + (ℓ - (m + 1))) (ℓ - (m + 1))
  rw [show k + (ℓ - (m + 1)) + 1 = k + (ℓ - m) by omega,
    show ℓ - (m + 1) + 1 = ℓ - m by omega] at h
  rw [mul_comm]
  exact_mod_cast h

/-- `C(k + r, r) ≥ ((k + r)/r)^r`. -/
theorem pow_le_choose_add (k r : ℕ) : (((k + r : ℕ) : ℝ) / r) ^ r ≤ (k + r).choose r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rcases Nat.eq_zero_or_pos r with hr | hr
    · subst hr; simp
    have hrR : (0 : ℝ) < r := by exact_mod_cast hr
    have h := Nat.add_one_mul_choose_eq (k + r) r
    rw [show k + r + 1 = k + (r + 1) by omega] at h
    have hR : ((k + (r + 1)).choose (r + 1) : ℝ) * (r + 1) = (k + r + 1) * (k + r).choose r := by
      have : (((k + (r + 1)).choose (r + 1) * (r + 1) : ℕ) : ℝ) = (((k + r + 1) * (k + r).choose r : ℕ) : ℝ) := by
        rw [← h, show k + r + 1 = k + (r + 1) by omega]
      push_cast at this; linarith
    have hmono : (((k + (r + 1) : ℕ) : ℝ) / (r + 1 : ℕ)) ^ r ≤ (((k + r : ℕ) : ℝ) / r) ^ r := by
      apply pow_le_pow_left₀ (by positivity)
      push_cast
      rw [div_le_div_iff₀ (by positivity) hrR]
      nlinarith
    have hpos : (0 : ℝ) < (r + 1 : ℕ) := by positivity
    rw [pow_succ]
    calc (((k + (r + 1) : ℕ) : ℝ) / (r + 1 : ℕ)) ^ r * (((k + (r + 1) : ℕ) : ℝ) / (r + 1 : ℕ)) ≤
        ((k + r).choose r : ℝ) * (((k + (r + 1) : ℕ) : ℝ) / (r + 1 : ℕ)) :=
          mul_le_mul_of_nonneg_right (hmono.trans ih) (by positivity)
      _ = (k + (r + 1)).choose (r + 1) := by
          rw [mul_div_assoc', div_eq_iff hpos.ne']
          push_cast
          linarith

end Binomial

end ExponentialRamsey
