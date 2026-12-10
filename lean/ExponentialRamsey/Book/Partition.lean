/-
# Choosing the initial sets `X` and `Y`

In Sections 9–13 the paper chooses "disjoint sets of vertices `X` and `Y` with
`|X|, |Y| ≥ ⌊n/2⌋` and `e_R(X,Y)/(|X||Y|) ≥ p`", where `p` is the density of red edges of the
colouring. We prove that such a partition exists by averaging over all `X` of size `⌊n/2⌋`.

`exists_partition`: if `∑_{u ∈ U} |N_R(u) ∩ U| ≥ c |U| (|U| - 1)` (i.e. the red density in `U`
is at least `c`), then `U = X ⊔ Y` with `|X| = ⌊|U|/2⌋` and red density at least `c` between
`X` and `Y`.
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Finset Real

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The number of `a`-subsets of `U` containing `x` but not `y` (for `x ≠ y` in `U`). -/
theorem card_powersetCard_mem_not_mem {U : Finset V} {x y : V} (hx : x ∈ U) (hy : y ∈ U)
    (hxy : x ≠ y) {a : ℕ} (ha : 1 ≤ a) :
    #((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X) = (#U - 2).choose (a - 1) := by
  have hsub : ((U.erase x).erase y).powersetCard (a - 1) =
      ((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X).image (·.erase x) := by
    ext Z
    simp only [Finset.mem_powersetCard, Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨hZ, hZc⟩
      have hxZ : x ∉ Z := fun h => by
        have := hZ h; simp at this
      refine ⟨insert x Z, ⟨⟨Finset.insert_subset hx (hZ.trans ((Finset.erase_subset _ _).trans
        (Finset.erase_subset _ _))), by rw [Finset.card_insert_of_notMem hxZ]; omega⟩,
        Finset.mem_insert_self _ _, ?_⟩, Finset.erase_insert hxZ⟩
      rw [Finset.mem_insert, not_or]
      exact ⟨hxy.symm, fun h => by have := hZ h; simp at this⟩
    · rintro ⟨X, ⟨⟨hXU, hXc⟩, hxX, hyX⟩, rfl⟩
      refine ⟨?_, by rw [Finset.card_erase_of_mem hxX, hXc]⟩
      intro z hz
      rw [Finset.mem_erase] at hz ⊢
      refine ⟨fun h => hyX (h ▸ hz.2), Finset.mem_erase.2 ⟨hz.1, hXU hz.2⟩⟩
  have hinj : Set.InjOn (·.erase x) (((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X) :
      Set (Finset V)) := by
    intro X hX Y hY h
    simp only [Finset.coe_filter, Set.mem_setOf_eq] at hX hY
    have := congrArg (insert x) h
    simp only at this
    rwa [Finset.insert_erase hX.2.1, Finset.insert_erase hY.2.1] at this
  rw [← Finset.card_image_of_injOn hinj, ← hsub, Finset.card_powersetCard,
    Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨hxy.symm, hy⟩), Finset.card_erase_of_mem hx]
  congr 1

/-- Double counting: `∑_{|X| = a} e(X, U \ X) = D · C(|U| - 2, a - 1)`, where
`D = ∑_{u ∈ U} |N_R(u) ∩ U|`. -/
theorem sum_redEdges_compl (U : Finset V) {a : ℕ} (ha : 1 ≤ a) :
    ∑ X ∈ U.powersetCard a, redEdges G X (U \ X) =
      (∑ u ∈ U, #(redNbhd G u U)) * (#U - 2).choose (a - 1) := by
  classical
  -- write both sides as sums over ordered pairs `(x, y)`
  have hL : ∀ X ∈ U.powersetCard a, redEdges G X (U \ X) =
      ∑ x ∈ U, ∑ y ∈ U, if x ∈ X ∧ y ∉ X ∧ G.Adj x y then 1 else 0 := by
    intro X hX
    rw [Finset.mem_powersetCard] at hX
    unfold redEdges redNbhd
    rw [← Finset.sum_filter_add_sum_filter_not U (· ∈ X)]
    have h1 : U.filter (· ∈ X) = X := Finset.filter_mem_eq_inter.trans (Finset.inter_eq_right.2 hX.1)
    rw [h1]
    have h2 : ∑ x ∈ U.filter (· ∉ X), ∑ y ∈ U, (if x ∈ X ∧ y ∉ X ∧ G.Adj x y then 1 else 0) = 0 := by
      apply Finset.sum_eq_zero; intro x hx
      apply Finset.sum_eq_zero; intro y _
      rw [Finset.mem_filter] at hx; simp [hx.2]
    rw [h2, add_zero]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [Finset.card_filter]
    rw [← Finset.sum_filter_add_sum_filter_not U (· ∈ X)]
    have h3 : ∑ y ∈ U.filter (· ∈ X), (if x ∈ X ∧ y ∉ X ∧ G.Adj x y then 1 else 0) = 0 := by
      apply Finset.sum_eq_zero; intro y hy
      rw [Finset.mem_filter] at hy; simp [hy.2]
    rw [h3, zero_add]
    have h4 : U.filter (· ∉ X) = U \ X := by ext; simp [Finset.mem_sdiff]
    rw [h4]
    refine Finset.sum_congr rfl fun y hy => ?_
    rw [Finset.mem_sdiff] at hy
    simp [hx, hy.2]
  rw [Finset.sum_congr rfl hL, Finset.sum_comm]
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Finset.sum_comm, redNbhd, Finset.card_filter, Finset.sum_mul]
  refine Finset.sum_congr rfl fun y hy => ?_
  by_cases hxy : G.Adj x y
  · have hne : x ≠ y := G.ne_of_adj hxy
    rw [if_pos hxy, one_mul, ← card_powersetCard_mem_not_mem hx hy hne ha, Finset.card_filter]
    refine Finset.sum_congr rfl fun X _ => ?_
    simp only [hxy, and_true]
  · rw [if_neg hxy, zero_mul]
    apply Finset.sum_eq_zero
    intro X _
    simp [hxy]

/-- The identity `C(n-2, a-1) · n (n-1) = C(n, a) · a (n-a)`. -/
theorem choose_identity {n a : ℕ} (ha : 1 ≤ a) (han : a + 1 ≤ n) :
    ((n - 2).choose (a - 1) : ℝ) * (n * (n - 1)) = (n.choose a : ℝ) * (a * (n - a)) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have hb : b ≤ m := by omega
  have h1 : (((m + 1 + 1) * (m + 1).choose b : ℕ) : ℝ) = (((m + 1 + 1).choose (b + 1) * (b + 1) : ℕ) : ℝ) := by
    rw [Nat.add_one_mul_choose_eq]
  have h2 : ((m.choose b * (m + 1) : ℕ) : ℝ) = (((m + 1).choose b * (m + 1 - b) : ℕ) : ℝ) := by
    rw [Nat.choose_mul_succ_eq]
  have hc : (((m + 1 - b : ℕ)) : ℝ) = m + 1 - b := by rw [Nat.cast_sub (by omega)]; push_cast; ring
  push_cast at h1 h2 ⊢
  rw [hc] at h2
  rw [show (m : ℝ) + 2 - 1 = m + 1 by ring, show (m : ℝ) + 2 - (b + 1) = m + 1 - b by ring]
  have h1' : ((m + 2).choose (b + 1) : ℝ) * (b + 1) = (m + 2) * (m + 1).choose b := by
    rw [show m + 2 = m + 1 + 1 by ring]; push_cast; linarith
  calc (m.choose b : ℝ) * ((m + 2) * (m + 1)) = (m + 2) * ((m.choose b : ℝ) * (m + 1)) := by ring
    _ = (m + 2) * (((m + 1).choose b : ℝ) * (m + 1 - b)) := by rw [h2]
    _ = ((m + 2).choose (b + 1) : ℝ) * (b + 1) * (m + 1 - b) := by rw [h1']; ring
    _ = _ := by ring

/-- The averaging argument: there is `X ⊆ U` with `|X| = ⌊|U|/2⌋` such that the red density
between `X` and `U \ X` is at least `c` whenever `∑_{u ∈ U} |N_R(u) ∩ U| ≥ c |U| (|U| - 1)`. -/
theorem exists_partition {U : Finset V} (hU : 2 ≤ #U) {c : ℝ}
    (hc : c * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ)) :
    ∃ X ⊆ U, #X = #U / 2 ∧ c ≤ redDensity G X (U \ X) := by
  classical
  set n := #U
  set a := n / 2
  have ha : 1 ≤ a := by omega
  have han : a + 1 ≤ n := by omega
  have hne : (U.powersetCard a).Nonempty := Finset.powersetCard_nonempty.2 (by omega)
  obtain ⟨X, hX, hXmax⟩ := Finset.exists_max_image (U.powersetCard a)
    (fun X => (redEdges G X (U \ X) : ℝ)) hne
  rw [Finset.mem_powersetCard] at hX
  refine ⟨X, hX.1, hX.2, ?_⟩
  have hXc : #(U \ X) = n - a := by rw [Finset.card_sdiff_of_subset hX.1, hX.2]
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hU
  have haR : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hnaR : ((n - a : ℕ) : ℝ) = n - a := by rw [Nat.cast_sub (by omega)]
  have hna : (1 : ℝ) ≤ n - a := by
    have : (a + 1 : ℝ) ≤ n := by exact_mod_cast han
    linarith
  -- the sum over all `X`, and its average
  have hsum := sum_redEdges_compl (G := G) U ha
  have hsumR : ∑ X ∈ U.powersetCard a, (redEdges G X (U \ X) : ℝ) =
      (∑ u ∈ U, (#(redNbhd G u U) : ℝ)) * ((n - 2).choose (a - 1) : ℝ) := by
    exact_mod_cast hsum
  have hmax : ∑ X ∈ U.powersetCard a, (redEdges G X (U \ X) : ℝ) ≤
      #(U.powersetCard a) * (redEdges G X (U \ X) : ℝ) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun Y hY => hXmax Y hY
  rw [Finset.card_powersetCard] at hmax
  have hid := choose_identity ha han
  have hCpos : (0 : ℝ) < n.choose a := by exact_mod_cast Nat.choose_pos (by omega)
  have hC2 : (0 : ℝ) ≤ (n - 2).choose (a - 1) := Nat.cast_nonneg _
  unfold redDensity
  rw [hX.2, hXc, hnaR, le_div_iff₀ (by nlinarith)]
  -- `c a (n-a) C(n,a) = c n (n-1) C(n-2,a-1) ≤ D C(n-2,a-1) ≤ C(n,a) e(X, U \ X)`
  have h1 : c * (a * (n - a)) * n.choose a = c * (n * (n - 1)) * (n - 2).choose (a - 1) := by
    rw [mul_assoc, mul_comm (a * (n - a) : ℝ), ← hid]; ring
  have h2 : c * (n * (n - 1)) * (n - 2).choose (a - 1) ≤
      (∑ u ∈ U, (#(redNbhd G u U) : ℝ)) * (n - 2).choose (a - 1) :=
    mul_le_mul_of_nonneg_right hc hC2
  have h3 : c * (a * (n - a)) * n.choose a ≤ n.choose a * redEdges G X (U \ X) := by
    linarith
  have := le_of_mul_le_mul_right (by linarith : c * (a * (n - a)) * n.choose a ≤
    redEdges G X (U \ X) * n.choose a) hCpos
  linarith

end ExponentialRamsey
