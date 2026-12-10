/-
# Section 3: The Book Algorithm (definitions)

We fix a red/blue colouring of `E(K_n)`, encoded as a simple graph `G` on a finite type `V`
(red edges = edges of `G`, blue edges = edges of `Gᶜ`).

Notation of the paper and its counterpart here:
* `N_R(x) ∩ S`                     ↦ `redNbhd G x S`
* `N_B(x) ∩ S`                     ↦ `blueNbhd G x S`
* `e_R(X, Y)`                      ↦ `redEdges G X Y`
* `p = e_R(X,Y) / (|X||Y|)`        ↦ `redDensity G X Y`
* `ε = k^{-1/4}`                   ↦ `eps k`
* `q_h = p₀ + ((1+ε)^h - 1)/k`     ↦ `qh k p₀ h`                       (equation (6))
* `h(p)`                           ↦ `height k p₀ p`
* `α_h = ε (1+ε)^{h-1} / k`        ↦ `alpha k h`                        (equation (7))
* `ω(x, y)`, `ω(x)`                ↦ `pairWeight G X Y x y`, `weight G X Y x`   ((4), (5))
* the quadruple `(X, Y, A, B)`     ↦ `Config G`
* the algorithm                    ↦ `algOpt`, with states `state i`, `0 ≤ i ≤ m`.

Indexing follows the paper: the state after step `i` is `state i` (so `X_i = (state i).X`),
step `i ∈ [m]` turns `state (i-1)` into `state i`, and the degree regularisation steps are
exactly the odd steps. The algorithm stops (before any step) as soon as
`|X| ≤ R(k, ℓ^{3/4})` or `p ≤ 1/k`.
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Finset Real

section Neighbourhoods

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- `N_R(x) ∩ S`: the red neighbours of `x` in `S`. -/
def redNbhd (x : V) (S : Finset V) : Finset V := S.filter (G.Adj x)

/-- `N_B(x) ∩ S`: the blue neighbours of `x` in `S`. -/
def blueNbhd (x : V) (S : Finset V) : Finset V := S.filter (Gᶜ.Adj x)

/-- `e_R(X, Y)`: the number of red edges between `X` and `Y` (counted as ordered pairs
`(x, y) ∈ X × Y`, which is the paper's convention for disjoint `X`, `Y`). -/
def redEdges (X Y : Finset V) : ℕ := ∑ x ∈ X, #(redNbhd G x Y)

/-- The density of red edges between `X` and `Y`. -/
noncomputable def redDensity (X Y : Finset V) : ℝ := redEdges G X Y / (#X * #Y)

variable {G}

@[simp] theorem mem_redNbhd {x y : V} {S : Finset V} : y ∈ redNbhd G x S ↔ y ∈ S ∧ G.Adj x y :=
  Finset.mem_filter

@[simp] theorem mem_blueNbhd {x y : V} {S : Finset V} :
    y ∈ blueNbhd G x S ↔ y ∈ S ∧ Gᶜ.Adj x y :=
  Finset.mem_filter

theorem redNbhd_subset {x : V} {S : Finset V} : redNbhd G x S ⊆ S := Finset.filter_subset _ _

theorem blueNbhd_subset {x : V} {S : Finset V} : blueNbhd G x S ⊆ S := Finset.filter_subset _ _

theorem not_mem_redNbhd_self {x : V} {S : Finset V} : x ∉ redNbhd G x S := by simp

theorem not_mem_blueNbhd_self {x : V} {S : Finset V} : x ∉ blueNbhd G x S := by simp

end Neighbourhoods

section Parameters

/-- `ε = k^{-1/4}`. -/
noncomputable def eps (k : ℕ) : ℝ := (k : ℝ) ^ (-(1 / 4 : ℝ))

/-- `q_h = p₀ + ((1 + ε)^h - 1) / k`, equation (6). -/
noncomputable def qh (k : ℕ) (p₀ : ℝ) (h : ℕ) : ℝ := p₀ + ((1 + eps k) ^ h - 1) / k

/-- The height `h(p)`: the least positive integer `h` such that `p ≤ q_h`.
(If there is no such `h`, which only happens in degenerate cases, we set `h(p) = 1`.) -/
noncomputable def height (k : ℕ) (p₀ p : ℝ) : ℕ := by
  classical
  exact if hex : ∃ h : ℕ, p ≤ qh k p₀ (h + 1) then Nat.find hex + 1 else 1

/-- `α_h = ε (1 + ε)^{h-1} / k = q_h - q_{h-1}`, equation (7). -/
noncomputable def alpha (k h : ℕ) : ℝ := eps k * (1 + eps k) ^ (h - 1) / k

end Parameters

section Weights

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The weight `ω(x, y)` of an ordered pair, equation (4). -/
noncomputable def pairWeight (X Y : Finset V) (x y : V) : ℝ :=
  ((#(redNbhd G x Y ∩ redNbhd G y Y) : ℝ) - redDensity G X Y * #(redNbhd G x Y)) / #Y

/-- The weight `ω(x) = ∑_{y ∈ X \ {x}} ω(x, y)` of a vertex, equation (5). -/
noncomputable def weight (X Y : Finset V) (x : V) : ℝ :=
  ∑ y ∈ X.erase x, pairWeight G X Y x y

end Weights

section Config

variable {V : Type*} [DecidableEq V]

/-- The quadruple of disjoint sets `(X, Y, A, B)` maintained by the algorithm, together with
properties (a) and (b) of Section 2:
(a) all edges inside `A` and between `A` and `X ∪ Y` are red;
(b) all edges inside `B` and between `B` and `X` are blue. -/
structure Config (G : SimpleGraph V) where
  X : Finset V
  Y : Finset V
  A : Finset V
  B : Finset V
  hXY : Disjoint X Y
  hXA : Disjoint X A
  hXB : Disjoint X B
  hYA : Disjoint Y A
  hYB : Disjoint Y B
  hAB : Disjoint A B
  redA : G.IsClique (A : Set V)
  redXYA : ∀ a ∈ A, ∀ v ∈ X ∪ Y, G.Adj a v
  blueB : Gᶜ.IsClique (B : Set V)
  blueXB : ∀ b ∈ B, ∀ v ∈ X, Gᶜ.Adj b v

namespace Config

variable {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The current red density `p` between `X` and `Y`. -/
noncomputable def p (C : Config G) : ℝ := redDensity G C.X C.Y

/-- The initial configuration: `A = B = ∅`, and `X`, `Y` given disjoint sets. -/
def start (X Y : Finset V) (h : Disjoint X Y) : Config G where
  X := X
  Y := Y
  A := ∅
  B := ∅
  hXY := h
  hXA := Finset.disjoint_empty_right _
  hXB := Finset.disjoint_empty_right _
  hYA := Finset.disjoint_empty_right _
  hYB := Finset.disjoint_empty_right _
  hAB := Finset.disjoint_empty_right _
  redA := by simp
  redXYA := by simp
  blueB := by simp
  blueXB := by simp

/-- Step 1 (degree regularisation), with `U ⊆ X` the set of vertices that are kept. -/
def degStepBasic (C : Config G) (U : Finset V) (hU : U ⊆ C.X) : Config G where
  X := U
  Y := C.Y
  A := C.A
  B := C.B
  hXY := C.hXY.mono_left hU
  hXA := C.hXA.mono_left hU
  hXB := C.hXB.mono_left hU
  hYA := C.hYA
  hYB := C.hYB
  hAB := C.hAB
  redA := C.redA
  redXYA := fun a ha v hv => C.redXYA a ha v (Finset.union_subset_union hU subset_rfl hv)
  blueB := C.blueB
  blueXB := fun b hb v hv => C.blueXB b hb v (hU hv)

/-- Step 4 (red step) with central vertex `x ∈ X`:
`X → N_R(x) ∩ X`, `Y → N_R(x) ∩ Y`, `A → A ∪ {x}`. -/
def redStep (C : Config G) (x : V) (hx : x ∈ C.X) : Config G where
  X := redNbhd G x C.X
  Y := redNbhd G x C.Y
  A := insert x C.A
  B := C.B
  hXY := (C.hXY.mono_left redNbhd_subset).mono_right redNbhd_subset
  hXA := by
    rw [Finset.disjoint_insert_right]
    exact ⟨not_mem_redNbhd_self, C.hXA.mono_left redNbhd_subset⟩
  hXB := C.hXB.mono_left redNbhd_subset
  hYA := by
    rw [Finset.disjoint_insert_right]
    exact ⟨not_mem_redNbhd_self, C.hYA.mono_left redNbhd_subset⟩
  hYB := C.hYB.mono_left redNbhd_subset
  hAB := by
    rw [Finset.disjoint_insert_left]
    exact ⟨Finset.disjoint_left.1 C.hXB hx, C.hAB⟩
  redA := by
    rw [Finset.coe_insert]
    refine C.redA.insert fun a ha _ => (C.redXYA a ha x (Finset.mem_union_left _ hx)).symm
  redXYA := by
    intro a ha v hv
    rw [Finset.mem_insert] at ha
    rcases ha with rfl | ha
    · rcases Finset.mem_union.1 hv with hv | hv
      · exact (mem_redNbhd.1 hv).2
      · exact (mem_redNbhd.1 hv).2
    · exact C.redXYA a ha v (Finset.union_subset_union redNbhd_subset redNbhd_subset hv)
  blueB := C.blueB
  blueXB := fun b hb v hv => C.blueXB b hb v (redNbhd_subset hv)

/-- Step 5 (density-boost step) with central vertex `x ∈ X`:
`X → N_B(x) ∩ X`, `Y → N_R(x) ∩ Y`, `B → B ∪ {x}`. -/
def densityStep (C : Config G) (x : V) (hx : x ∈ C.X) : Config G where
  X := blueNbhd G x C.X
  Y := redNbhd G x C.Y
  A := C.A
  B := insert x C.B
  hXY := (C.hXY.mono_left blueNbhd_subset).mono_right redNbhd_subset
  hXA := C.hXA.mono_left blueNbhd_subset
  hXB := by
    rw [Finset.disjoint_insert_right]
    exact ⟨not_mem_blueNbhd_self, C.hXB.mono_left blueNbhd_subset⟩
  hYA := C.hYA.mono_left redNbhd_subset
  hYB := by
    rw [Finset.disjoint_insert_right]
    exact ⟨not_mem_redNbhd_self, C.hYB.mono_left redNbhd_subset⟩
  hAB := by
    rw [Finset.disjoint_insert_right]
    exact ⟨Finset.disjoint_left.1 C.hXA hx, C.hAB⟩
  redA := C.redA
  redXYA := fun a ha v hv =>
    C.redXYA a ha v (Finset.union_subset_union blueNbhd_subset redNbhd_subset hv)
  blueB := by
    rw [Finset.coe_insert]
    exact C.blueB.insert fun b hb _ => (C.blueXB b hb x hx).symm
  blueXB := by
    intro b hb v hv
    rw [Finset.mem_insert] at hb
    rcases hb with rfl | hb
    · exact (mem_blueNbhd.1 hv).2
    · exact C.blueXB b hb v (blueNbhd_subset hv)

/-- Step 2 (big blue step) with a blue book `(S, T)` inside `X`:
`X → T`, `B → B ∪ S`. -/
def bookStep (C : Config G) (S T : Finset V) (hS : S ⊆ C.X) (hT : T ⊆ C.X)
    (hST : Disjoint S T) (blueS : Gᶜ.IsClique (S : Set V))
    (blueST : ∀ s ∈ S, ∀ t ∈ T, Gᶜ.Adj s t) : Config G where
  X := T
  Y := C.Y
  A := C.A
  B := C.B ∪ S
  hXY := C.hXY.mono_left hT
  hXA := C.hXA.mono_left hT
  hXB := Finset.disjoint_union_right.2 ⟨C.hXB.mono_left hT, hST.symm⟩
  hYA := C.hYA
  hYB := Finset.disjoint_union_right.2 ⟨C.hYB, (C.hXY.mono_left hS).symm⟩
  hAB := Finset.disjoint_union_right.2 ⟨C.hAB, (C.hXA.mono_left hS).symm⟩
  redA := C.redA
  redXYA := fun a ha v hv => C.redXYA a ha v (Finset.union_subset_union hT subset_rfl hv)
  blueB := by
    rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
    exact ⟨C.blueB, blueS, fun b hb s hs _ =>
      ⟨C.blueXB b hb s (hS hs), (C.blueXB b hb s (hS hs)).symm⟩⟩
  blueXB := by
    intro b hb v hv
    rcases Finset.mem_union.1 hb with hb | hb
    · exact C.blueXB b hb v (hT hv)
    · exact blueST b hb v hv

end Config

end Config

section BlueBooks

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- `(S, T)` is a blue book inside `X`: `S` is a blue clique, all edges between `S` and `T`
are blue, and `S`, `T` are disjoint subsets of `X`. -/
def IsBlueBook (X S T : Finset V) : Prop :=
  S ⊆ X ∧ T ⊆ X ∧ Disjoint S T ∧ Gᶜ.IsClique (S : Set V) ∧ ∀ s ∈ S, ∀ t ∈ T, Gᶜ.Adj s t

/-- The blue books `(S, T)` in `X` with `|T| ≥ μ^{|S|} |X| / 2` (the books allowed in Step 2). -/
noncomputable def usefulBooks (μ : ℝ) (X : Finset V) : Finset (Finset V × Finset V) := by
  classical
  exact (X.powerset ×ˢ X.powerset).filter fun ST =>
    IsBlueBook G X ST.1 ST.2 ∧ μ ^ #ST.1 * #X / 2 ≤ (#ST.2 : ℝ)

variable {G}

theorem mem_usefulBooks {μ : ℝ} {X S T : Finset V} :
    (S, T) ∈ usefulBooks G μ X ↔ IsBlueBook G X S T ∧ μ ^ #S * #X / 2 ≤ (#T : ℝ) := by
  classical
  unfold usefulBooks
  rw [Finset.mem_filter, Finset.mem_product, Finset.mem_powerset, Finset.mem_powerset]
  constructor
  · rintro ⟨-, h⟩; exact h
  · intro h; exact ⟨⟨h.1.1, h.1.2.1⟩, h⟩

theorem usefulBooks_nonempty {μ : ℝ} (X : Finset V) : (usefulBooks G μ X).Nonempty := by
  refine ⟨(∅, X), mem_usefulBooks.2 ⟨⟨Finset.empty_subset _, subset_rfl,
    Finset.disjoint_empty_left _, by simp, by simp⟩, ?_⟩⟩
  simp only [Finset.card_empty, pow_zero, one_mul]
  have : (0 : ℝ) ≤ #X := Nat.cast_nonneg _
  linarith

variable (G)

/-- The blue book chosen in Step 2: a useful blue book with `|S|` as large as possible. -/
noncomputable def getBook (μ : ℝ) (X : Finset V) : Finset V × Finset V :=
  (Finset.exists_max_image (usefulBooks G μ X) (fun ST => #ST.1)
    (usefulBooks_nonempty X)).choose

variable {G}

theorem getBook_mem (μ : ℝ) (X : Finset V) : getBook G μ X ∈ usefulBooks G μ X :=
  (Finset.exists_max_image (usefulBooks G μ X) (fun ST => #ST.1)
    (usefulBooks_nonempty X)).choose_spec.1

theorem getBook_max (μ : ℝ) (X : Finset V) {S T : Finset V} (h : (S, T) ∈ usefulBooks G μ X) :
    #S ≤ #(getBook G μ X).1 :=
  (Finset.exists_max_image (usefulBooks G μ X) (fun ST => #ST.1)
    (usefulBooks_nonempty X)).choose_spec.2 (S, T) h

theorem getBook_isBlueBook (μ : ℝ) (X : Finset V) :
    IsBlueBook G X (getBook G μ X).1 (getBook G μ X).2 :=
  (mem_usefulBooks.1 (getBook_mem μ X)).1

theorem getBook_card (μ : ℝ) (X : Finset V) :
    μ ^ #(getBook G μ X).1 * #X / 2 ≤ (#(getBook G μ X).2 : ℝ) :=
  (mem_usefulBooks.1 (getBook_mem μ X)).2

end BlueBooks

namespace Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- Step 2 (big blue step): replace `X` by `T` and add `S` to `B`, where `(S, T)` is the
book chosen by `getBook`. -/
noncomputable def bigBlueStep (μ : ℝ) (C : Config G) : Config G :=
  C.bookStep (getBook G μ C.X).1 (getBook G μ C.X).2 (getBook_isBlueBook μ C.X).1
    (getBook_isBlueBook μ C.X).2.1 (getBook_isBlueBook μ C.X).2.2.1
    (getBook_isBlueBook μ C.X).2.2.2.1 (getBook_isBlueBook μ C.X).2.2.2.2

/-- The number of vertices `x ∈ X` with `|N_B(x) ∩ X| ≥ μ|X|`. -/
noncomputable def numBigBlue (μ : ℝ) (C : Config G) : ℕ := by
  classical
  exact #(C.X.filter fun x => μ * #C.X ≤ (#(blueNbhd G x C.X) : ℝ))

/-- The candidates for the central vertex (Step 3): `x ∈ X` with `|N_B(x) ∩ X| ≤ μ|X|`. -/
noncomputable def candidates (μ : ℝ) (C : Config G) : Finset V := by
  classical
  exact C.X.filter fun x => (#(blueNbhd G x C.X) : ℝ) ≤ μ * #C.X

theorem mem_candidates {μ : ℝ} {C : Config G} {x : V} :
    x ∈ C.candidates μ ↔ x ∈ C.X ∧ (#(blueNbhd G x C.X) : ℝ) ≤ μ * #C.X := by
  classical
  unfold candidates
  rw [Finset.mem_filter]

/-- Step 3: the central vertex, a candidate of maximal weight. -/
noncomputable def centralVertex (μ : ℝ) (C : Config G) (h : (C.candidates μ).Nonempty) : V :=
  (Finset.exists_max_image (C.candidates μ) (weight G C.X C.Y) h).choose

theorem centralVertex_mem_candidates (μ : ℝ) (C : Config G) (h : (C.candidates μ).Nonempty) :
    C.centralVertex μ h ∈ C.candidates μ :=
  (Finset.exists_max_image (C.candidates μ) (weight G C.X C.Y) h).choose_spec.1

theorem centralVertex_mem (μ : ℝ) (C : Config G) (h : (C.candidates μ).Nonempty) :
    C.centralVertex μ h ∈ C.X :=
  (mem_candidates.1 (C.centralVertex_mem_candidates μ h)).1

theorem centralVertex_max (μ : ℝ) (C : Config G) (h : (C.candidates μ).Nonempty) {y : V}
    (hy : y ∈ C.candidates μ) : weight G C.X C.Y y ≤ weight G C.X C.Y (C.centralVertex μ h) :=
  (Finset.exists_max_image (C.candidates μ) (weight G C.X C.Y) h).choose_spec.2 y hy

/-- The set kept by Step 1: vertices of `X` with at least `(p - ε^{-1/2} α_{h(p)})|Y|` red
neighbours in `Y`. -/
noncomputable def degKeep (k : ℕ) (p₀ : ℝ) (C : Config G) : Finset V := by
  classical
  exact C.X.filter fun x =>
    (C.p - eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k p₀ C.p)) * #C.Y ≤ (#(redNbhd G x C.Y) : ℝ)

theorem mem_degKeep {k : ℕ} {p₀ : ℝ} {C : Config G} {x : V} :
    x ∈ C.degKeep k p₀ ↔ x ∈ C.X ∧
      (C.p - eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k p₀ C.p)) * #C.Y ≤
        (#(redNbhd G x C.Y) : ℝ) := by
  classical
  unfold degKeep
  rw [Finset.mem_filter]

theorem degKeep_subset {k : ℕ} {p₀ : ℝ} {C : Config G} : C.degKeep k p₀ ⊆ C.X :=
  fun _ hx => (mem_degKeep.1 hx).1

/-- Step 1: degree regularisation. -/
noncomputable def degStep (k : ℕ) (p₀ : ℝ) (C : Config G) : Config G :=
  C.degStepBasic (C.degKeep k p₀) degKeep_subset

/-- Steps 2–5, performed after a degree regularisation step. -/
noncomputable def mainStep (k ℓ : ℕ) (μ p₀ : ℝ) (C : Config G) : Config G := by
  classical
  exact
    if ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ C.numBigBlue μ then C.bigBlueStep μ
    else if h : (C.candidates μ).Nonempty then
      if C.p - alpha k (height k p₀ C.p) ≤
          redDensity G (redNbhd G (C.centralVertex μ h) C.X)
            (redNbhd G (C.centralVertex μ h) C.Y)
      then C.redStep (C.centralVertex μ h) (C.centralVertex_mem μ h)
      else C.densityStep (C.centralVertex μ h) (C.centralVertex_mem μ h)
    else C

/-- The stopping condition: `|X| ≤ R(k, ℓ^{3/4})` or `p ≤ 1/k`. -/
def Stops (k ℓ : ℕ) (C : Config G) : Prop :=
  #C.X ≤ ramsey k ⌈(ℓ : ℝ) ^ (3 / 4 : ℝ)⌉₊ ∨ C.p ≤ 1 / k

end Config

open Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The Book Algorithm, as a sequence of states which becomes `none` once the algorithm has
stopped. `algOpt k ℓ μ ini i` is the state after step `i`; the steps with `i` odd are degree
regularisation steps, the steps with `i` even (`i ≥ 2`) are big blue, red or density-boost steps.
The initial density `p₀` is the density of the initial configuration. -/
noncomputable def algOpt (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : ℕ → Option (Config G)
  | 0 => some ini
  | i + 1 => (algOpt k ℓ μ ini i).bind fun C => by
      classical
      exact if C.Stops k ℓ then none
        else some (if Even i then C.degStep k ini.p else C.mainStep k ℓ μ ini.p)

end ExponentialRamsey
