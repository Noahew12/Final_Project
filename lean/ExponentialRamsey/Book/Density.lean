/-
# Red densities and weights

Basic facts about `p = e_R(X,Y)/(|X||Y|)` and the weights `ω`, including
* [paper: Observation 5.5] `∑_{x,y ∈ X} ω(x, y) ≥ 0`;
* `|ω(x, y)| ≤ 1`;
* the weight bound behind Lemma 5.4 (`weight_ge_of_max`);
* the computation in the proof of Lemma 5.1 (`lemma_5_1`).
-/
import ExponentialRamsey.Book.Height

namespace ExponentialRamsey

open Finset Real

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Basic

theorem redEdges_le (X Y : Finset V) : redEdges G X Y ≤ #X * #Y := by
  unfold redEdges
  calc ∑ x ∈ X, #(redNbhd G x Y) ≤ ∑ x ∈ X, #Y :=
        Finset.sum_le_sum fun x _ => Finset.card_le_card redNbhd_subset
    _ = #X * #Y := by rw [Finset.sum_const, smul_eq_mul]

theorem redDensity_nonneg (X Y : Finset V) : 0 ≤ redDensity G X Y := by
  unfold redDensity; positivity

theorem redDensity_le_one (X Y : Finset V) : redDensity G X Y ≤ 1 := by
  unfold redDensity
  rcases Nat.eq_zero_or_pos (#X * #Y) with h | h
  · have : ((#X : ℝ) * #Y) = 0 := by exact_mod_cast h
    rw [this, div_zero]; norm_num
  · rw [div_le_one (by exact_mod_cast h)]
    exact_mod_cast redEdges_le X Y

theorem redEdges_eq_density_mul {X Y : Finset V} (hX : X.Nonempty) (hY : Y.Nonempty) :
    (redEdges G X Y : ℝ) = redDensity G X Y * #X * #Y := by
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  unfold redDensity
  field_simp

/-- If every vertex of `X` has at least `c|Y|` red neighbours in `Y`, the density is `≥ c`. -/
theorem le_redDensity_of_forall {X Y : Finset V} {c : ℝ} (hX : X.Nonempty) (hY : Y.Nonempty)
    (h : ∀ x ∈ X, c * #Y ≤ (#(redNbhd G x Y) : ℝ)) : c ≤ redDensity G X Y := by
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  unfold redDensity redEdges
  rw [le_div_iff₀ (by positivity)]
  push_cast
  calc c * (#X * #Y) = ∑ x ∈ X, c * #Y := by rw [Finset.sum_const, nsmul_eq_mul]; ring
    _ ≤ _ := Finset.sum_le_sum h

end Basic

section Weights

/-- The number of red paths of length two `x - z - y` with `z ∈ Y`, as a sum over `z`. -/
theorem sum_sum_card_inter (X Y : Finset V) :
    ∑ x ∈ X, ∑ y ∈ X, #(redNbhd G x Y ∩ redNbhd G y Y) =
      ∑ z ∈ Y, #(X.filter fun x => G.Adj x z) ^ 2 := by
  have h1 : ∀ x y, #(redNbhd G x Y ∩ redNbhd G y Y) =
      ∑ z ∈ Y, (if G.Adj x z then 1 else 0) * (if G.Adj y z then 1 else 0) := by
    intro x y
    have : redNbhd G x Y ∩ redNbhd G y Y = Y.filter fun z => G.Adj x z ∧ G.Adj y z := by
      ext z; simp only [redNbhd, Finset.mem_inter, Finset.mem_filter]; tauto
    rw [this, Finset.card_filter]
    refine Finset.sum_congr rfl fun z _ => ?_
    split_ifs <;> simp_all
  simp_rw [h1]
  set f : V → V → ℕ := fun x z => if G.Adj x z then 1 else 0 with hf
  calc ∑ x ∈ X, ∑ y ∈ X, ∑ z ∈ Y, f x z * f y z
      = ∑ x ∈ X, ∑ z ∈ Y, ∑ y ∈ X, f x z * f y z :=
        Finset.sum_congr rfl fun x _ => Finset.sum_comm
    _ = ∑ z ∈ Y, ∑ x ∈ X, ∑ y ∈ X, f x z * f y z := Finset.sum_comm
    _ = ∑ z ∈ Y, (∑ x ∈ X, f x z) * (∑ y ∈ X, f y z) := by simp_rw [Finset.sum_mul_sum]
    _ = _ := by simp_rw [Finset.card_filter, sq, hf]

/-- `e_R(X, Y) = ∑_{z ∈ Y} |N_R(z) ∩ X|`. -/
theorem redEdges_eq_sum_right (X Y : Finset V) :
    redEdges G X Y = ∑ z ∈ Y, #(X.filter fun x => G.Adj x z) := by
  unfold redEdges redNbhd
  simp_rw [Finset.card_filter]
  exact Finset.sum_comm

/-- [paper: Observation 5.5] `∑_{x,y ∈ X} ω(x, y) ≥ 0`. -/
theorem obs_5_5 (X Y : Finset V) : 0 ≤ ∑ x ∈ X, ∑ y ∈ X, pairWeight G X Y x y := by
  rcases Y.eq_empty_or_nonempty with rfl | hY
  · simp [pairWeight]
  rcases X.eq_empty_or_nonempty with rfl | hX
  · simp
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  unfold pairWeight
  simp_rw [← Finset.sum_div]
  apply div_nonneg _ hY'.le
  simp_rw [Finset.sum_sub_distrib]
  rw [sub_nonneg]
  have h1 : ∑ x ∈ X, ∑ y ∈ X, (#(redNbhd G x Y ∩ redNbhd G y Y) : ℝ) =
      ∑ z ∈ Y, (#(X.filter fun x => G.Adj x z) : ℝ) ^ 2 := by
    exact_mod_cast sum_sum_card_inter X Y
  have h2 : ∑ x ∈ X, ∑ _y ∈ X, redDensity G X Y * (#(redNbhd G x Y) : ℝ) =
      redDensity G X Y * #X * redEdges G X Y := by
    simp_rw [Finset.sum_const, nsmul_eq_mul, redEdges, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun x _ => by ring
  rw [h1, h2]
  -- Cauchy–Schwarz
  have hCS := sq_sum_le_card_mul_sum_sq (s := Y)
    (f := fun z => (#(X.filter fun x => G.Adj x z) : ℝ))
  have he : ∑ z ∈ Y, (#(X.filter fun x => G.Adj x z) : ℝ) = redEdges G X Y := by
    exact_mod_cast (redEdges_eq_sum_right X Y).symm
  rw [he] at hCS
  have hp : redDensity G X Y * #X * redEdges G X Y = (redEdges G X Y : ℝ) ^ 2 / #Y := by
    unfold redDensity; field_simp
  rw [hp, div_le_iff₀ hY', mul_comm]
  exact hCS

theorem abs_pairWeight_le_one (X Y : Finset V) (x y : V) : |pairWeight G X Y x y| ≤ 1 := by
  rcases Y.eq_empty_or_nonempty with rfl | hY
  · simp [pairWeight]
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  unfold pairWeight
  rw [abs_div, abs_of_pos hY', div_le_one hY', abs_le]
  have h1 : (#(redNbhd G x Y ∩ redNbhd G y Y) : ℝ) ≤ #Y :=
    by exact_mod_cast Finset.card_le_card (Finset.inter_subset_left.trans redNbhd_subset)
  have h2 : (#(redNbhd G x Y) : ℝ) ≤ #Y := by exact_mod_cast Finset.card_le_card redNbhd_subset
  have h3 := redDensity_nonneg (G := G) X Y
  have h4 := redDensity_le_one (G := G) X Y
  have h5 : (0 : ℝ) ≤ #(redNbhd G x Y ∩ redNbhd G y Y) := Nat.cast_nonneg _
  have h6 : (0 : ℝ) ≤ #(redNbhd G x Y) := Nat.cast_nonneg _
  constructor <;> nlinarith

theorem pairWeight_le_one (X Y : Finset V) (x y : V) : pairWeight G X Y x y ≤ 1 :=
  (abs_le.1 (abs_pairWeight_le_one X Y x y)).2

theorem neg_one_le_pairWeight (X Y : Finset V) (x y : V) : -1 ≤ pairWeight G X Y x y :=
  (abs_le.1 (abs_pairWeight_le_one X Y x y)).1

theorem sum_pairWeight_eq (X Y : Finset V) {x : V} (hx : x ∈ X) :
    ∑ y ∈ X, pairWeight G X Y x y = weight G X Y x + pairWeight G X Y x x := by
  rw [weight, ← Finset.sum_erase_add _ _ hx]

/-- The weight bound behind [paper: Lemma 5.4]: if `x` has maximal weight among the
candidates `cand ⊆ X`, and `N = |X \ cand| ≤ |X|/2`, then `ω(x) ≥ -1 - 2N`. -/
theorem weight_ge_of_max {X Y cand : Finset V} (hcand : cand ⊆ X) {x : V} (hx : x ∈ cand)
    (hmax : ∀ y ∈ cand, weight G X Y y ≤ weight G X Y x) (hN : 2 * #(X \ cand) ≤ #X) :
    -1 - 2 * (#(X \ cand) : ℝ) ≤ weight G X Y x := by
  have h0 := obs_5_5 (G := G) X Y
  have hsplit : ∑ y ∈ X, ∑ z ∈ X, pairWeight G X Y y z =
      ∑ y ∈ cand, ∑ z ∈ X, pairWeight G X Y y z +
        ∑ y ∈ X \ cand, ∑ z ∈ X, pairWeight G X Y y z := by
    rw [← Finset.sum_union Finset.disjoint_sdiff, Finset.union_sdiff_of_subset hcand]
  have hc : ∑ y ∈ cand, ∑ z ∈ X, pairWeight G X Y y z ≤ #cand * (weight G X Y x + 1) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun y hy => ?_
    rw [sum_pairWeight_eq X Y (hcand hy)]
    linarith [hmax y hy, pairWeight_le_one (G := G) X Y y y]
  have hn : ∑ y ∈ X \ cand, ∑ z ∈ X, pairWeight G X Y y z ≤ #(X \ cand) * (#X : ℝ) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun y _ => ?_
    calc ∑ z ∈ X, pairWeight G X Y y z ≤ ∑ _z ∈ X, (1 : ℝ) :=
          Finset.sum_le_sum fun z _ => pairWeight_le_one X Y y z
      _ = #X := by simp
  have hcard : #cand + #(X \ cand) = #X := by
    rw [Finset.card_sdiff_of_subset hcand]; have := Finset.card_le_card hcand; omega
  have hcardR : (#cand : ℝ) + #(X \ cand) = #X := by exact_mod_cast hcard
  have hNR : 2 * (#(X \ cand) : ℝ) ≤ #X := by exact_mod_cast hN
  by_contra hcon
  push Not at hcon
  have hneg : weight G X Y x + 1 < -2 * (#(X \ cand) : ℝ) := by linarith
  -- `|cand| ≥ |X| / 2`
  have hcandR : (#X : ℝ) / 2 ≤ #cand := by linarith
  have hXpos : (0 : ℝ) < #X := by
    have := Finset.card_pos.2 ⟨x, hcand hx⟩; exact_mod_cast this
  have : (#cand : ℝ) * (weight G X Y x + 1) < -(#(X \ cand) : ℝ) * #X := by
    have h1 : (#cand : ℝ) * (weight G X Y x + 1) ≤ (#X / 2) * (weight G X Y x + 1) := by
      apply mul_le_mul_of_nonpos_right hcandR; nlinarith
    have h2 : (#X / 2 : ℝ) * (weight G X Y x + 1) < (#X / 2) * (-2 * #(X \ cand)) :=
      mul_lt_mul_of_pos_left hneg (by positivity)
    linarith
  linarith

/-! ### Red edges between neighbourhoods -/

/-- `X \ {x}` is the disjoint union of `N_R(x) ∩ X` and `N_B(x) ∩ X`. -/
theorem erase_eq_redNbhd_union_blueNbhd (X : Finset V) (x : V) :
    X.erase x = redNbhd G x X ∪ blueNbhd G x X := by
  ext y
  simp only [Finset.mem_erase, Finset.mem_union, mem_redNbhd, mem_blueNbhd,
    SimpleGraph.compl_adj]
  constructor
  · rintro ⟨hne, hy⟩
    by_cases h : G.Adj x y
    · exact Or.inl ⟨hy, h⟩
    · exact Or.inr ⟨hy, Ne.symm hne, h⟩
  · rintro (⟨hy, h⟩ | ⟨hy, hne, h⟩)
    · exact ⟨(G.ne_of_adj h).symm, hy⟩
    · exact ⟨Ne.symm hne, hy⟩

theorem disjoint_redNbhd_blueNbhd (X : Finset V) (x : V) :
    Disjoint (redNbhd G x X) (blueNbhd G x X) := by
  rw [Finset.disjoint_left]
  intro y h1 h2
  exact ((mem_blueNbhd.1 h2).2).2 (mem_redNbhd.1 h1).2

theorem card_redNbhd_add_card_blueNbhd {X : Finset V} {x : V} (hx : x ∈ X) :
    #(redNbhd G x X) + #(blueNbhd G x X) + 1 = #X := by
  rw [← Finset.card_union_of_disjoint (disjoint_redNbhd_blueNbhd X x),
    ← erase_eq_redNbhd_union_blueNbhd, Finset.card_erase_add_one hx]

/-- The red edges from `y` into `N_R(x) ∩ Y`, in terms of `ω(x, y)`. -/
theorem card_redNbhd_redNbhd {X Y : Finset V} (hY : Y.Nonempty) (x y : V) :
    (#(redNbhd G y (redNbhd G x Y)) : ℝ) =
      redDensity G X Y * #(redNbhd G x Y) + pairWeight G X Y x y * #Y := by
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have : redNbhd G y (redNbhd G x Y) = redNbhd G x Y ∩ redNbhd G y Y := by
    ext z; simp only [redNbhd, Finset.mem_filter, Finset.mem_inter]; tauto
  rw [this, pairWeight]
  field_simp
  ring

theorem redEdges_redNbhd {X Y : Finset V} (hY : Y.Nonempty) (x : V) (S : Finset V) :
    (redEdges G S (redNbhd G x Y) : ℝ) =
      redDensity G X Y * #S * #(redNbhd G x Y) + (∑ y ∈ S, pairWeight G X Y x y) * #Y := by
  unfold redEdges
  push_cast
  simp_rw [card_redNbhd_redNbhd (X := X) hY x, Finset.sum_add_distrib, ← Finset.sum_mul,
    Finset.sum_const, nsmul_eq_mul]
  ring

/-- [paper: Lemma 5.1] (the computation) Let `x ∈ X` with `β = |N_B(x) ∩ X| / |X| ≤ 1/2`,
and suppose the red density between `N_R(x) ∩ X` and `N_R(x) ∩ Y` is less than `p - α`
(so no red step is taken). Under mild numerical conditions, `β > 0` and the red density between
`N_B(x) ∩ X` and `N_R(x) ∩ Y` is at least `p + (1 - ε)(1 - β)/β · α`. -/
theorem lemma_5_1 {X Y : Finset V} {x : V} (hx : x ∈ X) (hY : Y.Nonempty) {k : ℕ}
    {α ε : ℝ} (hk : 1 ≤ k)
    (hnotred : redDensity G (redNbhd G x X) (redNbhd G x Y) < redDensity G X Y - α)
    (hβ : 2 * #(blueNbhd G x X) ≤ #X)
    (hw : -(#X : ℝ) / k ^ 5 ≤ weight G X Y x)
    (hNRY : (#Y : ℝ) / (2 * k) ≤ #(redNbhd G x Y))
    (hX5 : (k : ℝ) ^ 5 ≤ #X) (hX3 : 3 ≤ #X)
    (hα0 : 4 / (k : ℝ) ^ 4 < α) (hα1 : α ≤ 1) (hε : 0 ≤ ε) (hεα : 6 / (k : ℝ) ^ 4 ≤ ε * α) :
    0 < #(blueNbhd G x X) ∧
      redDensity G X Y + (1 - ε) * ((1 - #(blueNbhd G x X) / #X) /
        (#(blueNbhd G x X) / #X)) * α ≤
        redDensity G (blueNbhd G x X) (redNbhd G x Y) := by
  set p := redDensity G X Y with hp
  set a := #(redNbhd G x X) with ha
  set b := #(blueNbhd G x X) with hb
  set r := #(redNbhd G x Y) with hr
  set n := #X with hn
  have hab : a + b + 1 = n := card_redNbhd_add_card_blueNbhd (G := G) hx
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have hrpos : (0 : ℝ) < r := lt_of_lt_of_le (by positivity) hNRY
  have hnR : (n : ℝ) = a + b + 1 := by rw [← hab]; push_cast; ring
  have hapos : 0 < a := by omega
  have haR : (0 : ℝ) < a := by exact_mod_cast hapos
  -- weights over the two neighbourhoods
  set SR := ∑ y ∈ redNbhd G x X, pairWeight G X Y x y with hSR
  set SB := ∑ y ∈ blueNbhd G x X, pairWeight G X Y x y with hSB
  have hw_split : weight G X Y x = SR + SB := by
    rw [weight, erase_eq_redNbhd_union_blueNbhd (G := G),
      Finset.sum_union (disjoint_redNbhd_blueNbhd (G := G) X x)]
  -- the red step fails: `SR < -α a r / |Y|`
  have hSR_lt : SR * #Y < -α * a * r := by
    have he := redEdges_redNbhd (G := G) (X := X) hY x (redNbhd G x X)
    rw [← hSR] at he
    have hd : redDensity G (redNbhd G x X) (redNbhd G x Y) = (p * a * r + SR * #Y) / (a * r) := by
      rw [redDensity, he]
    rw [hd, div_lt_iff₀ (by positivity)] at hnotred
    nlinarith
  have hSB_gt : SB * #Y > weight G X Y x * #Y + α * a * r := by
    rw [hw_split]; nlinarith
  -- the numerical bound `|X|/k^5 · |Y| < α a r`
  have hk5 : (0 : ℝ) < (k : ℝ) ^ 5 := by positivity
  have hk4 : (0 : ℝ) < (k : ℝ) ^ 4 := by positivity
  have hnpos : (0 : ℝ) < n := by linarith [show (3 : ℝ) ≤ n by exact_mod_cast hX3]
  have hαpos : 0 < α := lt_trans (by positivity) hα0
  have hbR : (b : ℝ) ≤ n / 2 := by
    have : (2 * b : ℝ) ≤ n := by exact_mod_cast hβ
    linarith
  have haR' : (n : ℝ) / 2 - 1 ≤ a := by linarith
  have hwY : -(n : ℝ) / k ^ 5 * #Y ≤ weight G X Y x * #Y := mul_le_mul_of_nonneg_right hw hY'.le
  -- `b > 0`
  have hbpos : 0 < b := by
    by_contra hb0
    have hb0' : b = 0 := by omega
    have hSB0 : SB = 0 := by
      rw [hSB, show blueNbhd G x X = ∅ from Finset.card_eq_zero.1 hb0', Finset.sum_empty]
    rw [hSB0, zero_mul] at hSB_gt
    -- `α a r ≥ α (n-1) |Y| / (2k) > n |Y| / k^5`
    have haeq : (a : ℝ) = n - 1 := by rw [hnR, hb0']; push_cast; ring
    have h1 : α * a * r ≥ α * (n - 1) * (#Y / (2 * k)) := by
      rw [haeq]; apply mul_le_mul_of_nonneg_left hNRY
      exact mul_nonneg hαpos.le (by linarith [show (3 : ℝ) ≤ n by exact_mod_cast hX3])
    have h2 : α * (n - 1) * (#Y / (2 * k)) > n / k ^ 5 * #Y := by
      have hn1 : (n : ℝ) / 2 ≤ n - 1 := by linarith [show (3 : ℝ) ≤ n by exact_mod_cast hX3]
      have : α * (n / 2) * (#Y / (2 * k)) > n / k ^ 5 * #Y := by
        have h3 : α > 4 / k ^ 4 := hα0
        have : α * (n / 2) * (#Y / (2 * k)) = α * (n * #Y) / (4 * k) := by ring
        rw [this, gt_iff_lt, div_mul_eq_mul_div, div_lt_div_iff₀ hk5 (by positivity)]
        have hαk : 4 * (k : ℝ) < α * k ^ 5 := by
          have h4 := mul_lt_mul_of_pos_right h3 hk5
          have : 4 / (k : ℝ) ^ 4 * k ^ 5 = 4 * k := by field_simp
          linarith
        have hnY := mul_pos hnpos hY'
        calc (n : ℝ) * #Y * (4 * k) = (n * #Y) * (4 * k) := by ring
          _ < (n * #Y) * (α * k ^ 5) := mul_lt_mul_of_pos_left hαk hnY
          _ = α * (n * #Y) * k ^ 5 := by ring
      have : α * (n / 2) * (#Y / (2 * k)) ≤ α * (n - 1) * (#Y / (2 * k)) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left hn1 hαpos.le
      linarith
    have hneg : -(n : ℝ) / k ^ 5 * #Y = -(n / k ^ 5 * #Y) := by ring
    linarith
  have hbR0 : (0 : ℝ) < b := by exact_mod_cast hbpos
  refine ⟨hbpos, ?_⟩
  -- the density between `N_B(x) ∩ X` and `N_R(x) ∩ Y`
  have he := redEdges_redNbhd (G := G) (X := X) hY x (blueNbhd G x X)
  rw [← hSB] at he
  have hd : redDensity G (blueNbhd G x X) (redNbhd G x Y) = (p * b * r + SB * #Y) / (b * r) := by
    rw [redDensity, he]
  rw [hd, le_div_iff₀ (by positivity)]
  -- Set β = b / n
  have hβeq : (1 - (b : ℝ) / n) / (b / n) = (n - b) / b := by
    field_simp
  rw [hβeq]
  -- Goal: (p + (1-ε) (n-b)/b α) * (b r) ≤ p b r + SB |Y|
  -- We have SB |Y| > w |Y| + α a r ≥ -n|Y|/k^5 + α a r, and a = n - b - 1.
  have hmain : (1 - ε) * ((n - b) / b) * α * (b * r) ≤ SB * #Y := by
    have hlhs : (1 - ε) * ((n - b) / b) * α * (b * r) = (1 - ε) * (n - b) * α * r := by
      field_simp
    rw [hlhs]
    -- `n |Y| / k^5 ≤ 2 n r / k^4` since `|Y| ≤ 2 k r`
    have hYr : (#Y : ℝ) ≤ 2 * k * r := by
      rw [div_le_iff₀ (by positivity)] at hNRY; linarith
    have h1 : -(n : ℝ) / k ^ 5 * #Y ≥ -(2 * n * r) / k ^ 4 := by
      rw [ge_iff_le, neg_div, neg_div, neg_mul, neg_le_neg_iff, div_mul_eq_mul_div,
        div_le_div_iff₀ hk5 hk4]
      have : (n : ℝ) * #Y * k ^ 4 ≤ n * (2 * k * r) * k ^ 4 := by
        apply mul_le_mul_of_nonneg_right _ hk4.le
        exact mul_le_mul_of_nonneg_left hYr hnpos.le
      nlinarith
    -- `ε α (n - b) r ≥ (ε α / 2) n r ≥ 3 n r / k^4`, and `α r ≤ r ≤ n r / k^5 · ...`
    have hnb : (n : ℝ) / 2 ≤ n - b := by linarith
    have h2 : 3 * n * r / (k : ℝ) ^ 4 ≤ ε * α * (n - b) * r := by
      have : 3 * n * r / (k : ℝ) ^ 4 = (6 / (k : ℝ) ^ 4) * (n / 2) * r := by
        field_simp; ring
      rw [this]
      have : (6 / (k : ℝ) ^ 4) * (n / 2) * r ≤ ε * α * (n / 2) * r := by
        apply mul_le_mul_of_nonneg_right _ hrpos.le
        exact mul_le_mul_of_nonneg_right hεα (by positivity)
      refine this.trans ?_
      apply mul_le_mul_of_nonneg_right _ hrpos.le
      exact mul_le_mul_of_nonneg_left hnb (mul_nonneg hε hαpos.le)
    have h3 : α * r ≤ n * r / (k : ℝ) ^ 4 := by
      have : (1 : ℝ) ≤ n / k ^ 4 := by
        rw [le_div_iff₀ hk4]
        have : (k : ℝ) ^ 4 ≤ (k : ℝ) ^ 5 := by
          rw [pow_succ]; exact le_mul_of_one_le_right hk4.le hkR
        linarith
      calc α * r ≤ 1 * r := mul_le_mul_of_nonneg_right hα1 hrpos.le
        _ ≤ n / k ^ 4 * r := mul_le_mul_of_nonneg_right this hrpos.le
        _ = n * r / k ^ 4 := by ring
    have haeq : (a : ℝ) = n - b - 1 := by linarith
    rw [haeq] at hSB_gt
    set T := (n : ℝ) * r / k ^ 4 with hT
    have e1 : -(2 * n * r) / (k : ℝ) ^ 4 = -2 * T := by rw [hT]; ring
    have e2 : 3 * n * r / (k : ℝ) ^ 4 = 3 * T := by rw [hT]; ring
    have e3 : α * (n - b - 1) * r = α * (n - b) * r - α * r := by ring
    have e4 : (1 - ε) * (n - b) * α * r = α * (n - b) * r - ε * α * (n - b) * r := by ring
    rw [e1] at h1
    rw [e2] at h2
    rw [e3] at hSB_gt
    rw [e4]
    linarith
  have e5 : (p + (1 - ε) * ((n - b) / b) * α) * (b * r) =
      p * b * r + (1 - ε) * ((n - b) / b) * α * (b * r) := by ring
  rw [e5]
  linarith

end Weights

end ExponentialRamsey
