/-
# Erdős's lower bound `R(m, m) > 2^{m/2}`

Used (in place of the biased random colouring in the paper) to prove Lemma 5.6. We count
colourings of `E(K_n)`, encoded as subsets `E` of the edge set `U` of `K_n` (red edges = `E`),
and apply a union bound over the `m`-subsets of the vertices.
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Finset

section Counting

variable {α : Type*} [DecidableEq α]

/-- The subsets of `U` containing `F` are in bijection with the subsets of `U \ F`. -/
theorem card_filter_powerset_superset {U F : Finset α} (hF : F ⊆ U) :
    #(U.powerset.filter fun E => F ⊆ E) = 2 ^ (#U - #F) := by
  have h : U.powerset.filter (fun E => F ⊆ E) = (U \ F).powerset.image (· ∪ F) := by
    ext E
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.mem_image]
    constructor
    · rintro ⟨hEU, hFE⟩
      refine ⟨E \ F, Finset.sdiff_subset_sdiff hEU subset_rfl, Finset.sdiff_union_of_subset hFE⟩
    · rintro ⟨E', hE', rfl⟩
      exact ⟨Finset.union_subset (hE'.trans Finset.sdiff_subset) hF, Finset.subset_union_right⟩
  rw [h, Finset.card_image_of_injOn, Finset.card_powerset, Finset.card_sdiff_of_subset hF]
  intro A hA B hB hAB
  simp only [Finset.coe_powerset, Set.mem_preimage, Set.mem_powerset_iff, Finset.coe_subset]
    at hA hB
  have hA' : Disjoint A F := Finset.disjoint_of_subset_left hA Finset.sdiff_disjoint
  have hB' : Disjoint B F := Finset.disjoint_of_subset_left hB Finset.sdiff_disjoint
  have := congrArg (· \ F) hAB
  simp only at this
  rwa [Finset.union_sdiff_cancel_right hA', Finset.union_sdiff_cancel_right hB'] at this

/-- The subsets of `U` disjoint from `F` are exactly the subsets of `U \ F`. -/
theorem card_filter_powerset_disjoint {U F : Finset α} (hF : F ⊆ U) :
    #(U.powerset.filter fun E => Disjoint F E) = 2 ^ (#U - #F) := by
  have h : U.powerset.filter (fun E => Disjoint F E) = (U \ F).powerset := by
    ext E
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_sdiff]
    tauto
  rw [h, Finset.card_powerset, Finset.card_sdiff_of_subset hF]

end Counting

section Edges

variable {n : ℕ}

/-- The edges of `K_n`: the non-diagonal elements of `Sym2 (Fin n)`. -/
def allEdges (n : ℕ) : Finset (Sym2 (Fin n)) := Finset.univ.filter fun e => ¬ e.IsDiag

/-- The edges inside a vertex set `S`. -/
def edgesIn (S : Finset (Fin n)) : Finset (Sym2 (Fin n)) := S.sym2.filter fun e => ¬ e.IsDiag

theorem edgesIn_subset (S : Finset (Fin n)) : edgesIn S ⊆ allEdges n := by
  intro e he
  simp only [edgesIn, allEdges, Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢
  exact he.2

theorem card_edgesIn (S : Finset (Fin n)) : #(edgesIn S) = (#S).choose 2 := by
  have hdiag : S.sym2.filter (fun e => e.IsDiag) = S.image Sym2.diag := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_sym2_iff]
    constructor
    · rintro ⟨hS, hd⟩
      induction e using Sym2.ind with
      | _ a b =>
        rw [Sym2.mk_isDiag_iff] at hd
        subst hd
        exact ⟨a, hS a (Sym2.mem_mk_left _ _), rfl⟩
    · rintro ⟨a, ha, rfl⟩
      refine ⟨fun b hb => ?_, Sym2.diag_isDiag a⟩
      rcases Sym2.mem_iff.1 hb with rfl | rfl <;> exact ha
  have h1 := Finset.card_filter_add_card_filter_not (s := S.sym2) (fun e => e.IsDiag)
  have h2 : (#S + 1).choose 2 = #S + (#S).choose 2 := by
    rw [show (2 : ℕ) = 1 + 1 from rfl, Nat.choose_succ_succ', Nat.choose_one_right]
  rw [hdiag, Finset.card_image_of_injective _ Sym2.diag_injective, Finset.card_sym2, h2] at h1
  unfold edgesIn
  omega

/-- The colouring with red edge set `E`. -/
def graphOf (E : Finset (Sym2 (Fin n))) : SimpleGraph (Fin n) :=
  SimpleGraph.fromEdgeSet (E : Set (Sym2 (Fin n)))

theorem isClique_graphOf_iff {E : Finset (Sym2 (Fin n))} {S : Finset (Fin n)} :
    (graphOf E).IsClique (S : Set (Fin n)) ↔ edgesIn S ⊆ E := by
  constructor
  · intro h e he
    simp only [edgesIn, Finset.mem_filter, Finset.mem_sym2_iff] at he
    induction e using Sym2.ind with
    | _ a b =>
      rw [Sym2.mk_isDiag_iff] at he
      have := h (he.1 a (Sym2.mem_mk_left _ _)) (he.1 b (Sym2.mem_mk_right _ _)) he.2
      rw [graphOf, SimpleGraph.fromEdgeSet_adj] at this
      exact_mod_cast this.1
  · intro h a ha b hb hab
    rw [graphOf, SimpleGraph.fromEdgeSet_adj]
    refine ⟨?_, hab⟩
    have : s(a, b) ∈ edgesIn S := by
      simp only [edgesIn, Finset.mem_filter, Finset.mem_sym2_iff, Sym2.mk_isDiag_iff]
      refine ⟨fun c hc => ?_, hab⟩
      rcases Sym2.mem_iff.1 hc with rfl | rfl
      · exact ha
      · exact hb
    exact_mod_cast h this

theorem isClique_compl_graphOf_iff {E : Finset (Sym2 (Fin n))} {S : Finset (Fin n)} :
    (graphOf E)ᶜ.IsClique (S : Set (Fin n)) ↔ Disjoint (edgesIn S) E := by
  rw [Finset.disjoint_left]
  constructor
  · intro h e he heE
    simp only [edgesIn, Finset.mem_filter, Finset.mem_sym2_iff] at he
    induction e using Sym2.ind with
    | _ a b =>
      rw [Sym2.mk_isDiag_iff] at he
      have := h (he.1 a (Sym2.mem_mk_left _ _)) (he.1 b (Sym2.mem_mk_right _ _)) he.2
      rw [SimpleGraph.compl_adj, graphOf, SimpleGraph.fromEdgeSet_adj] at this
      exact this.2 ⟨by exact_mod_cast heE, he.2⟩
  · intro h a ha b hb hab
    rw [SimpleGraph.compl_adj, graphOf, SimpleGraph.fromEdgeSet_adj]
    refine ⟨hab, fun ⟨hE, _⟩ => h ?_ (by exact_mod_cast hE)⟩
    simp only [edgesIn, Finset.mem_filter, Finset.mem_sym2_iff, Sym2.mk_isDiag_iff]
    refine ⟨fun c hc => ?_, hab⟩
    rcases Sym2.mem_iff.1 hc with rfl | rfl
    · exact ha
    · exact hb

end Edges

/-- `2^{m+2} < (m!)²` for `m ≥ 3`. -/
theorem two_pow_lt_factorial_sq : ∀ m : ℕ, 3 ≤ m → 2 ^ (m + 2) < (m.factorial) ^ 2 := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => decide
  | succ m hm ih =>
    rw [Nat.factorial_succ, mul_pow, pow_succ]
    have : 2 ≤ (m + 1) ^ 2 := by nlinarith
    nlinarith

/-- **Erdős (1947)**: if `m ≥ 3` and `n ≤ 2^{m/2}`, then there is a colouring of `E(K_n)` with no
monochromatic `K_m`. -/
theorem not_ramseyProp_of_le {m n : ℕ} (hm : 3 ≤ m) (hn : (n : ℝ) ≤ 2 ^ ((m : ℝ) / 2)) :
    ¬ RamseyProp n m m := by
  classical
  set U := allEdges n
  -- the colourings with a monochromatic `K_m`
  set bad := (Finset.univ.powersetCard m).biUnion fun S =>
    U.powerset.filter (fun E => edgesIn S ⊆ E) ∪ U.powerset.filter (fun E => Disjoint (edgesIn S) E)
  have hbad : (#bad : ℝ) ≤ n.choose m * (2 * 2 ^ (#U - m.choose 2)) := by
    have h1 := Finset.card_biUnion_le (s := Finset.univ.powersetCard m) (t := fun S =>
      U.powerset.filter (fun E => edgesIn S ⊆ E) ∪
        U.powerset.filter (fun E => Disjoint (edgesIn S) E))
    have h2 : ∀ S ∈ (Finset.univ : Finset (Fin n)).powersetCard m,
        #(U.powerset.filter (fun E => edgesIn S ⊆ E) ∪
          U.powerset.filter (fun E => Disjoint (edgesIn S) E)) ≤ 2 * 2 ^ (#U - m.choose 2) := by
      intro S hS
      rw [Finset.mem_powersetCard] at hS
      have hc : #(edgesIn S) = m.choose 2 := by rw [card_edgesIn, hS.2]
      refine (Finset.card_union_le _ _).trans ?_
      rw [card_filter_powerset_superset (edgesIn_subset S),
        card_filter_powerset_disjoint (edgesIn_subset S), hc]
      exact (two_mul _).symm.le
    have h3 := (h1.trans (Finset.sum_le_sum h2))
    rw [Finset.sum_const, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin,
      smul_eq_mul] at h3
    exact_mod_cast h3
  -- the numerical estimate `C(n, m) · 2^{1 - C(m,2)} < 1`
  have hnum : (n.choose m : ℝ) * (2 * 2 ^ (#U - m.choose 2)) < 2 ^ #U := by
    rcases Nat.lt_or_ge n m with hnm | hnm
    · rw [Nat.choose_eq_zero_of_lt hnm]; simp
    have hU : #U = n.choose 2 := by
      have hUe : U = edgesIn (Finset.univ : Finset (Fin n)) := by
        ext e; simp [U, allEdges, edgesIn]
      rw [hUe, card_edgesIn, Finset.card_univ, Fintype.card_fin]
    have hmU : m.choose 2 ≤ #U := by rw [hU]; exact Nat.choose_le_choose 2 hnm
    have hpow : (2 : ℝ) ^ (#U - m.choose 2) = 2 ^ #U / 2 ^ m.choose 2 := by
      rw [pow_sub₀ _ (by norm_num) hmU, div_eq_mul_inv]
    rw [hpow]
    have hchoose : (n.choose m : ℝ) ≤ (n : ℝ) ^ m / m.factorial := Nat.choose_le_pow_div m n
    have hnm' : (n : ℝ) ^ m ≤ 2 ^ ((m : ℝ) * m / 2) := by
      calc (n : ℝ) ^ m ≤ (2 ^ ((m : ℝ) / 2)) ^ m :=
            pow_le_pow_left₀ (Nat.cast_nonneg _) hn m
        _ = 2 ^ ((m : ℝ) * m / 2) := by
            rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; ring_nf
    have hm2 : (m.choose 2 : ℝ) = m * (m - 1) / 2 := by
      rw [Nat.cast_choose_two]
    -- `n^m / m! · 2 / 2^{C(m,2)} ≤ 2^{1 + m/2} / m! < 1`
    have hkey : (n : ℝ) ^ m / m.factorial * 2 / 2 ^ m.choose 2 < 1 := by
      have hf : (0 : ℝ) < m.factorial := by exact_mod_cast Nat.factorial_pos m
      have h2c : (2 : ℝ) ^ m.choose 2 = 2 ^ ((m : ℝ) * (m - 1) / 2) := by
        rw [← hm2, Real.rpow_natCast]
      rw [h2c, div_lt_one (by positivity), div_mul_eq_mul_div, div_lt_iff₀ hf]
      have e1 : (2 : ℝ) ^ ((m : ℝ) * m / 2) * 2 = 2 ^ ((m : ℝ) * (m - 1) / 2) * 2 ^ ((m : ℝ) / 2 + 1) := by
        rw [← Real.rpow_add (by norm_num), show (2 : ℝ) ^ ((m : ℝ) * m / 2) * 2 =
          2 ^ ((m : ℝ) * m / 2 + 1) by rw [Real.rpow_add (by norm_num), Real.rpow_one]]
        congr 1; ring
      have hsq : (2 : ℝ) ^ ((m : ℝ) / 2 + 1) < m.factorial := by
        have := two_pow_lt_factorial_sq m hm
        have hsq' : ((2 : ℝ) ^ ((m : ℝ) / 2 + 1)) ^ 2 = 2 ^ (m + 2) := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_natCast]
          push_cast; ring_nf
        have h' : ((2 : ℝ) ^ ((m : ℝ) / 2 + 1)) ^ 2 < (m.factorial : ℝ) ^ 2 := by
          rw [hsq']; exact_mod_cast this
        exact lt_of_pow_lt_pow_left₀ 2 hf.le h'
      calc (n : ℝ) ^ m * 2 ≤ 2 ^ ((m : ℝ) * m / 2) * 2 := by gcongr
        _ = 2 ^ ((m : ℝ) * (m - 1) / 2) * 2 ^ ((m : ℝ) / 2 + 1) := e1
        _ < 2 ^ ((m : ℝ) * (m - 1) / 2) * m.factorial := by gcongr
    have h2U : (0 : ℝ) < 2 ^ #U := by positivity
    calc (n.choose m : ℝ) * (2 * (2 ^ #U / 2 ^ m.choose 2))
        ≤ (n : ℝ) ^ m / m.factorial * (2 * (2 ^ #U / 2 ^ m.choose 2)) := by gcongr
      _ = ((n : ℝ) ^ m / m.factorial * 2 / 2 ^ m.choose 2) * 2 ^ #U := by ring
      _ < 1 * 2 ^ #U := by gcongr
      _ = 2 ^ #U := one_mul _
  -- so some colouring is not bad
  have hlt : #bad < #U.powerset := by
    rw [Finset.card_powerset]
    have : (#bad : ℝ) < 2 ^ #U := lt_of_le_of_lt hbad hnum
    exact_mod_cast this
  obtain ⟨E, hE, hEbad⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  intro hR
  rcases hR (graphOf E) with h | h
  · obtain ⟨S, hS⟩ := not_forall_not.1 h
    apply hEbad
    rw [Finset.mem_biUnion]
    refine ⟨S, Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, hS.card_eq⟩, ?_⟩
    exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hE, isClique_graphOf_iff.1 hS.isClique⟩)
  · obtain ⟨S, hS⟩ := not_forall_not.1 h
    apply hEbad
    rw [Finset.mem_biUnion]
    refine ⟨S, Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, hS.card_eq⟩, ?_⟩
    exact Finset.mem_union_right _
      (Finset.mem_filter.2 ⟨hE, isClique_compl_graphOf_iff.1 hS.isClique⟩)

/-- **Erdős (1947)**: `R(m, m) > 2^{m/2}` for `m ≥ 3`. -/
theorem two_rpow_lt_ramsey {m : ℕ} (hm : 3 ≤ m) : (2 : ℝ) ^ ((m : ℝ) / 2) < ramsey m m := by
  by_contra h
  push Not at h
  exact not_ramseyProp_of_le hm h (ramseyProp_ramsey m m)

end ExponentialRamsey
