/-
# Ramsey numbers: definitions and basic facts

A red/blue colouring of the edges of the complete graph on a vertex type `V` is encoded as a
simple graph `G` on `V`: the **red** edges are the edges of `G`, the **blue** edges are the edges
of the complement `Gᶜ`. A red `K_k` is a `k`-clique of `G`, a blue `K_ℓ` is an `ℓ`-clique of `Gᶜ`.

Main contents:
* `HasClique G k X`: the vertex set `X` contains a `k`-clique of `G`.
* `RamseyProp n k ℓ`, `ramsey k ℓ` (= `R(k, ℓ)`), `diagRamsey k` (= `R(k)`).
* `ramseyProp_choose`: the Erdős–Szekeres bound, equation (1) of the paper.
* Transfer lemmas: a set of at least `R(k, ℓ)` vertices in any colouring contains a red `K_k`
  or a blue `K_ℓ` (`hasClique_of_ramsey_le`).
-/
import Mathlib

namespace ExponentialRamsey

open SimpleGraph Finset

section HasClique

variable {V : Type*} [DecidableEq V]

/-- `HasClique G k X`: the set `X` contains a `k`-clique of `G`. -/
def HasClique (G : SimpleGraph V) (k : ℕ) (X : Finset V) : Prop :=
  ∃ s ⊆ X, G.IsNClique k s

variable {G H : SimpleGraph V} {k : ℕ} {X Y : Finset V}

theorem HasClique.mono_set (h : HasClique G k X) (hXY : X ⊆ Y) : HasClique G k Y :=
  let ⟨s, hs, hc⟩ := h; ⟨s, hs.trans hXY, hc⟩

theorem HasClique.mono_graph (h : HasClique G k X) (hGH : G ≤ H) : HasClique H k X :=
  let ⟨s, hs, hc⟩ := h; ⟨s, hs, hc.mono hGH⟩

theorem hasClique_zero (G : SimpleGraph V) (X : Finset V) : HasClique G 0 X :=
  ⟨∅, Finset.empty_subset _, by simp⟩

/-- Cliques of smaller size: a `k`-clique contains an `m`-clique for `m ≤ k`. -/
theorem HasClique.of_le {m : ℕ} (h : HasClique G k X) (hm : m ≤ k) : HasClique G m X := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨t, hts, htc⟩ := Finset.exists_subset_card_eq (hc.card_eq.symm ▸ hm : m ≤ #s)
  exact ⟨t, hts.trans hs, ⟨hc.isClique.subset (by simpa using hts), htc⟩⟩

/-- Extending a clique of the common neighbourhood of `x` by `x`. -/
theorem HasClique.insert [DecidableRel G.Adj] {x : V} (h : HasClique G k (X.filter (G.Adj x)))
    (hx : x ∈ Y) (hXY : X ⊆ Y) : HasClique G (k + 1) Y := by
  obtain ⟨s, hs, hc⟩ := h
  refine ⟨(Insert.insert x s : Finset V), ?_, hc.insert fun b hb => (Finset.mem_filter.1 (hs hb)).2⟩
  exact Finset.insert_subset hx (hs.trans ((Finset.filter_subset _ _).trans hXY))

theorem hasClique_iff_not_cliqueFree [Fintype V] :
    HasClique G k Finset.univ ↔ ¬ G.CliqueFree k := by
  simp [HasClique, CliqueFree]

end HasClique

/-- `RamseyProp n k ℓ`: every red/blue colouring of `E(K_n)` contains a red `K_k` or a
blue `K_ℓ`. -/
def RamseyProp (n k ℓ : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), ¬ G.CliqueFree k ∨ ¬ Gᶜ.CliqueFree ℓ

/-- The Ramsey number `R(k, ℓ)`: the least `n` such that `RamseyProp n k ℓ` holds.
(`sInf ∅ = 0`, but the set is nonempty by the Erdős–Szekeres bound `ramseyProp_choose`.) -/
noncomputable def ramsey (k ℓ : ℕ) : ℕ := sInf {n | RamseyProp n k ℓ}

/-- The diagonal Ramsey number `R(k) = R(k, k)`. -/
noncomputable abbrev diagRamsey (k : ℕ) : ℕ := ramsey k k

section Transfer

variable {V : Type*} [DecidableEq V]

/-- For an injective map, taking complements commutes with pulling back. -/
theorem compl_comap_of_injective {W : Type*} (G : SimpleGraph W) (f : V ↪ W) :
    (G.comap f)ᶜ = Gᶜ.comap f := by
  ext a b
  simp [f.injective.ne_iff]

/-- Transfer: if `RamseyProp n k ℓ` holds then any colouring of any vertex type, restricted to
any set `X` of at least `n` vertices, contains a red `K_k` or a blue `K_ℓ` inside `X`. -/
theorem RamseyProp.hasClique {n k ℓ : ℕ} (h : RamseyProp n k ℓ) (G : SimpleGraph V)
    {X : Finset V} (hX : n ≤ #X) : HasClique G k X ∨ HasClique Gᶜ ℓ X := by
  obtain ⟨t, htX, htn⟩ := Finset.exists_subset_card_eq hX
  let e : Fin n ≃ t := (t.equivFin.trans (finCongr htn)).symm
  let f : Fin n ↪ V := e.toEmbedding.trans (Function.Embedding.subtype _)
  have hft : ∀ s : Finset (Fin n), s.map f ⊆ X := by
    intro s y hy
    obtain ⟨a, -, rfl⟩ := Finset.mem_map.1 hy
    exact htX (e a).2
  rcases h (G.comap f) with h₁ | h₂
  · left
    obtain ⟨s, hs⟩ := not_forall_not.1 h₁
    exact ⟨s.map f, hft s, (hs.map (f := f)).mono (map_comap_le _ _)⟩
  · right
    obtain ⟨s, hs⟩ := not_forall_not.1 h₂
    rw [compl_comap_of_injective] at hs
    exact ⟨s.map f, hft s, (hs.map (f := f)).mono (map_comap_le _ _)⟩

/-- Conversely, `RamseyProp n k ℓ` follows from the statement for sets of exactly `n` vertices
in `Fin n`. (This is just the definition, phrased with `HasClique`.) -/
theorem ramseyProp_of_hasClique {n k ℓ : ℕ}
    (h : ∀ G : SimpleGraph (Fin n), HasClique G k Finset.univ ∨ HasClique Gᶜ ℓ Finset.univ) :
    RamseyProp n k ℓ := by
  intro G
  simpa only [hasClique_iff_not_cliqueFree] using h G

/-- `RamseyProp` is monotone in the number of vertices. -/
theorem RamseyProp.mono {n m k ℓ : ℕ} (h : RamseyProp n k ℓ) (hnm : n ≤ m) :
    RamseyProp m k ℓ :=
  ramseyProp_of_hasClique fun G => h.hasClique G (by simpa using hnm)

/-- `RamseyProp` is symmetric in the two colours. -/
theorem RamseyProp.symm {n k ℓ : ℕ} (h : RamseyProp n k ℓ) : RamseyProp n ℓ k := by
  intro G
  rcases h Gᶜ with h | h
  · exact Or.inr h
  · exact Or.inl (by simpa using h)

theorem ramseyProp_comm {n k ℓ : ℕ} : RamseyProp n k ℓ ↔ RamseyProp n ℓ k :=
  ⟨RamseyProp.symm, RamseyProp.symm⟩

end Transfer

section ErdosSzekeres

variable {V : Type*} [DecidableEq V]

/-- The Erdős–Szekeres argument, for sets of vertices: a set of at least `C(k+ℓ, ℓ)` vertices
contains a red `K_k` or a blue `K_ℓ`. -/
theorem hasClique_of_choose_le (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∀ k ℓ : ℕ, ∀ X : Finset V, (k + ℓ).choose ℓ ≤ #X → HasClique G k X ∨ HasClique Gᶜ ℓ X := by
  intro k
  induction k with
  | zero => intro ℓ X _; exact Or.inl (hasClique_zero G X)
  | succ k ihk =>
    intro ℓ
    induction ℓ with
    | zero => intro X _; exact Or.inr (hasClique_zero _ X)
    | succ ℓ ihl =>
      intro X hX
      -- `C(k+ℓ+2, ℓ+1) = C(k+ℓ+1, ℓ+1) + C(k+ℓ+1, ℓ)`
      have hsplit : (k + 1 + (ℓ + 1)).choose (ℓ + 1)
          = (k + (ℓ + 1)).choose (ℓ + 1) + (k + 1 + ℓ).choose ℓ := by
        rw [show k + 1 + (ℓ + 1) = (k + (ℓ + 1)) + 1 by omega, Nat.choose_succ_succ',
          show k + (ℓ + 1) = k + 1 + ℓ by omega, add_comm ((k + 1 + ℓ).choose ℓ)]
      have hpos : 0 < #X := lt_of_lt_of_le (Nat.choose_pos (by omega)) hX
      obtain ⟨x, hx⟩ := Finset.card_pos.1 hpos
      -- red and blue neighbourhoods of `x` in `X`
      set R := (X.erase x).filter (G.Adj x) with hR
      set B := (X.erase x).filter (fun y => ¬ G.Adj x y) with hB
      have hRB : #R + #B = #X - 1 := by
        rw [hR, hB, Finset.card_filter_add_card_filter_not, Finset.card_erase_of_mem hx]
      have hcases : (k + (ℓ + 1)).choose (ℓ + 1) ≤ #R ∨ (k + 1 + ℓ).choose ℓ ≤ #B := by
        by_contra hcon
        push Not at hcon
        omega
      rcases hcases with hRc | hBc
      · -- many red neighbours: apply induction on `k`
        rcases ihk (ℓ + 1) R hRc with h | h
        · left
          refine HasClique.insert ?_ hx (Finset.erase_subset x X)
          obtain ⟨s, hs, hc⟩ := h
          refine ⟨s, fun y hy => ?_, hc⟩
          have := hs hy
          rw [hR, Finset.mem_filter] at this
          exact Finset.mem_filter.2 this
        · exact Or.inr (h.mono_set ((Finset.filter_subset _ _).trans (Finset.erase_subset _ _)))
      · -- many blue neighbours: apply induction on `ℓ`
        rcases ihl B hBc with h | h
        · exact Or.inl (h.mono_set ((Finset.filter_subset _ _).trans (Finset.erase_subset _ _)))
        · right
          refine HasClique.insert ?_ hx (Finset.erase_subset x X)
          obtain ⟨s, hs, hc⟩ := h
          refine ⟨s, fun y hy => ?_, hc⟩
          have := hs hy
          rw [hB, Finset.mem_filter, Finset.mem_erase] at this
          refine Finset.mem_filter.2 ⟨Finset.mem_erase.2 this.1, ?_⟩
          rw [compl_adj]
          exact ⟨fun h => this.1.1 h.symm, this.2⟩

/-- [paper: Erdős–Szekeres bound (1)]
Every colouring of `K_N` with `N = C(k+ℓ, ℓ)` has a red `K_k` or a blue `K_ℓ`. -/
theorem ramseyProp_choose (k ℓ : ℕ) : RamseyProp ((k + ℓ).choose ℓ) k ℓ := by
  classical
  exact ramseyProp_of_hasClique fun G => hasClique_of_choose_le G k ℓ _ (by simp)

end ErdosSzekeres

section RamseyNumber

theorem ramsey_nonempty (k ℓ : ℕ) : {n | RamseyProp n k ℓ}.Nonempty :=
  ⟨_, ramseyProp_choose k ℓ⟩

/-- `R(k, ℓ)` itself has the Ramsey property. -/
theorem ramseyProp_ramsey (k ℓ : ℕ) : RamseyProp (ramsey k ℓ) k ℓ :=
  Nat.sInf_mem (ramsey_nonempty k ℓ)

theorem ramsey_le_iff {n k ℓ : ℕ} : ramsey k ℓ ≤ n ↔ RamseyProp n k ℓ :=
  ⟨fun h => (ramseyProp_ramsey k ℓ).mono h, fun h => Nat.sInf_le h⟩

theorem lt_ramsey_iff {n k ℓ : ℕ} : n < ramsey k ℓ ↔ ¬ RamseyProp n k ℓ := by
  rw [← not_le, ramsey_le_iff]

/-- [paper: Erdős–Szekeres bound (1), number form] `R(k, ℓ) ≤ C(k+ℓ, ℓ)`. -/
theorem ramsey_le_choose (k ℓ : ℕ) : ramsey k ℓ ≤ (k + ℓ).choose ℓ :=
  Nat.sInf_le (ramseyProp_choose k ℓ)

theorem ramsey_comm (k ℓ : ℕ) : ramsey k ℓ = ramsey ℓ k := by
  simp only [ramsey, ramseyProp_comm (k := k)]

/-- Main transfer lemma: any set of at least `R(k, ℓ)` vertices, in any colouring, contains a
red `K_k` or a blue `K_ℓ`. -/
theorem hasClique_of_ramsey_le {V : Type*} [DecidableEq V] (G : SimpleGraph V) {k ℓ : ℕ}
    {X : Finset V} (hX : ramsey k ℓ ≤ #X) : HasClique G k X ∨ HasClique Gᶜ ℓ X :=
  (ramseyProp_ramsey k ℓ).hasClique G hX

theorem ramseyProp_zero_left (n ℓ : ℕ) : RamseyProp n 0 ℓ :=
  ramseyProp_of_hasClique fun G => Or.inl (hasClique_zero G _)

theorem ramsey_zero_left (ℓ : ℕ) : ramsey 0 ℓ = 0 :=
  Nat.eq_zero_of_le_zero (Nat.sInf_le (ramseyProp_zero_left 0 ℓ))

/-- `R(k, ℓ)` is monotone in both arguments. -/
theorem RamseyProp.mono_left {n k k' ℓ : ℕ} (h : RamseyProp n k ℓ) (hk : k' ≤ k) :
    RamseyProp n k' ℓ := by
  classical
  refine ramseyProp_of_hasClique fun G => ?_
  rcases h.hasClique G (X := Finset.univ) (by simp) with h | h
  · exact Or.inl (h.of_le hk)
  · exact Or.inr h

theorem ramsey_mono_left {k k' ℓ : ℕ} (hk : k' ≤ k) : ramsey k' ℓ ≤ ramsey k ℓ :=
  ramsey_le_iff.2 ((ramseyProp_ramsey k ℓ).mono_left hk)

theorem ramsey_mono_right {k ℓ ℓ' : ℕ} (hl : ℓ' ≤ ℓ) : ramsey k ℓ' ≤ ramsey k ℓ := by
  rw [ramsey_comm k, ramsey_comm k]; exact ramsey_mono_left hl

end RamseyNumber

end ExponentialRamsey
