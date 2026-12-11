/-
# Section 14, part 1: Facts 14.4, 14.5 and Lemma 14.3

* [paper: Fact 14.4] If `b ≤ a/7` and `σ ≥ 7/15` then `C(σa, b) ≥ exp(-3b²/(4a)) σ^b C(a, b)`.
* [paper: Fact 14.5] `C(k+ℓ-b, ℓ-b) ≤ exp(-b²/(4k) + 1/2) γ^b C(k+ℓ, ℓ)` for `b ≤ ℓ ≤ k`.
* [paper: Lemma 14.3] the variant of Lemma 4.1 ("jumping" away from the diagonal): if at least
  `R(k, a)` vertices of `X` have at least `µ|X|` blue neighbours, then there is a red `K_k` or a
  blue book `(S, T)` with `|S| = b` and `|T| ≥ σ₀^b exp(-3b²/(4a)) (|X| - a)`, for any
  `7/15 ≤ σ₀ ≤ µ - a/|X|` and `7b ≤ a`.
-/
import ExponentialRamsey.NearDiag.Sec13d

namespace ExponentialRamsey

open Finset Real

/-- `e^{-3x/2} ≤ 1 - 4x/3` for `0 ≤ x ≤ 1/7` (by convexity of `exp`). -/
theorem exp_neg_three_halves_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 7) :
    exp (-(3 / 2) * x) ≤ 1 - 4 / 3 * x := by
  have hc := convexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (-(3 / 14 : ℝ)))
    (show 0 ≤ 1 - 7 * x by linarith) (show 0 ≤ 7 * x by linarith) (by ring)
  simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one] at hc
  have he : exp (-(3 / 14 : ℝ)) ≤ 17 / 21 := by
    rw [Real.exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
    have := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 3 / 14 by norm_num)
    norm_num at this ⊢; linarith
  rw [show 7 * x * -(3 / 14 : ℝ) = -(3 / 2) * x by ring] at hc
  nlinarith

/-- [paper: Fact 14.4] -/
theorem fact_14_4 {a b : ℕ} {σ : ℝ} (hσ0 : 7 / 15 ≤ σ) (hσ1 : σ ≤ 1) (hb : 7 * b ≤ a) :
    σ ^ b * a.choose b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) ≤ gbinom (σ * a) b := by
  rcases Nat.eq_zero_or_pos b with rfl | hbpos
  · simp [gbinom_eq_prod]
  have hbR : (7 : ℝ) * b ≤ a := by exact_mod_cast hb
  have ha : (0 : ℝ) < a := by
    have : (0 : ℝ) < b := by exact_mod_cast hbpos
    linarith
  have hσpos : 0 < σ := by linarith
  rw [← gbinom_natCast, gbinom_eq_prod, gbinom_eq_prod]
  have hfac : ∀ j ∈ range b,
      σ * ((a : ℝ) - j) * exp (-(3 / 2) * (j / a)) ≤ σ * a - j := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have hx0 : 0 ≤ (j : ℝ) / a := by positivity
    have hx1 : (j : ℝ) / a ≤ 1 / 7 := by
      rw [div_le_iff₀ ha]; linarith
    have h1 := exp_neg_three_halves_le hx0 hx1
    have hja : (j : ℝ) ≤ a := by linarith
    calc σ * ((a : ℝ) - j) * exp (-(3 / 2) * (j / a))
        ≤ σ * ((a : ℝ) - j) * (1 - 4 / 3 * (j / a)) :=
          mul_le_mul_of_nonneg_left h1 (by nlinarith)
      _ ≤ σ * a - j := by
          -- `σ(a - j)(1 - 4j/(3a)) ≤ σa - j` since `1/σ ≤ 15/7 ≤ 7/3 - 4j/(3a)`
          have e : σ * ((a : ℝ) - j) * (1 - 4 / 3 * (j / a)) =
              σ * a - σ * j * (7 / 3 - 4 / 3 * (j / a)) := by field_simp; ring
          rw [e]
          have : 1 ≤ σ * (7 / 3 - 4 / 3 * (j / a)) := by nlinarith
          have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
          nlinarith
  have hnonneg : ∀ j ∈ range b, 0 ≤ σ * ((a : ℝ) - j) * exp (-(3 / 2) * (j / a)) := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have : 0 ≤ (a : ℝ) - j := by linarith
    positivity
  have hprod := Finset.prod_le_prod₀ hnonneg hfac
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range,
    ← Real.exp_sum] at hprod
  have hsum : ∑ j ∈ range b, (-(3 / 2) * ((j : ℝ) / a)) = -(3 * ((b : ℝ) * (b - 1))) / (4 * a) := by
    rw [← Finset.mul_sum, ← Finset.sum_div]
    have := Finset.sum_range_id_mul_two b
    have h' : (∑ j ∈ range b, (j : ℝ)) * 2 = b * (b - 1) := by
      have : ((∑ i ∈ range b, i) * 2 : ℕ) = b * (b - 1) := this
      have hcast : (((∑ i ∈ range b, i) * 2 : ℕ) : ℝ) = ((b * (b - 1) : ℕ) : ℝ) := by
        rw [this]
      push_cast [Nat.cast_sub (show 1 ≤ b from hbpos)] at hcast
      linarith
    field_simp
    linarith
  rw [hsum] at hprod
  have hexp : exp (-3 * (b : ℝ) ^ 2 / (4 * a)) ≤ exp (-(3 * ((b : ℝ) * (b - 1))) / (4 * a)) := by
    apply exp_le_exp.2
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith
  have hfact : (0 : ℝ) < b.factorial := by exact_mod_cast Nat.factorial_pos b
  have hP : 0 ≤ ∏ j ∈ range b, ((a : ℝ) - j) := by
    apply Finset.prod_nonneg
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    linarith
  calc σ ^ b * ((∏ j ∈ range b, ((a : ℝ) - j)) / b.factorial) * exp (-3 * (b : ℝ) ^ 2 / (4 * a))
      = (σ ^ b * (∏ j ∈ range b, ((a : ℝ) - j)) * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) /
          b.factorial := by ring
    _ ≤ (σ ^ b * (∏ j ∈ range b, ((a : ℝ) - j)) *
          exp (-(3 * ((b : ℝ) * (b - 1))) / (4 * a))) / b.factorial := by
        apply div_le_div_of_nonneg_right _ hfact.le
        exact mul_le_mul_of_nonneg_left hexp (by positivity)
    _ ≤ (∏ j ∈ range b, (σ * a - (j : ℝ))) / b.factorial :=
        div_le_div_of_nonneg_right hprod hfact.le

/-- [paper: Fact 14.5] For `b ≤ ℓ ≤ k` and `γ = ℓ/(k+ℓ)`:
`γ^{-b} exp(b²/(4k) - 1/2) C(k+ℓ-b, ℓ-b) ≤ C(k+ℓ, ℓ)`. -/
theorem fact_14_5 {k ℓ b : ℕ} (hbℓ : b ≤ ℓ) (hℓk : ℓ ≤ k) (hℓ : 1 ≤ ℓ) :
    (((k : ℝ) + ℓ) / ℓ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) *
      ((k + (ℓ - b)).choose (ℓ - b) : ℝ) ≤ (k + ℓ).choose ℓ := by
  have h := fact_9_6 (k := ℓ) (ℓ := k) (t := b) hℓ hbℓ
  have hℓR : (1 : ℝ) ≤ ℓ := by exact_mod_cast hℓ
  have hkR : (ℓ : ℝ) ≤ k := by exact_mod_cast hℓk
  have e1 : ((k + (ℓ - b)).choose (ℓ - b) : ℝ) = ((ℓ - b + k).choose k : ℝ) := by
    rw [show k + (ℓ - b) = ℓ - b + k by omega, Nat.choose_symm_add]
  have e2 : ((ℓ + k).choose k : ℝ) = ((k + ℓ).choose ℓ : ℝ) := by
    rw [add_comm ℓ k, Nat.choose_symm_add]
  rw [e1, ← e2]
  refine le_trans ?_ h
  have hk0 : (0 : ℝ) < k := by linarith
  rw [show ((k : ℝ) + ℓ) = ℓ + k by ring]
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.2
  have hb0 : (0 : ℝ) ≤ (b : ℝ) ^ 2 := by positivity
  have : (b : ℝ) ^ 2 / (4 * k) ≤ (k : ℝ) / (ℓ + k) * b ^ 2 / (2 * ℓ) := by
    have h1 : 1 / 2 ≤ (k : ℝ) / (ℓ + k) := by rw [le_div_iff₀ (by positivity)]; linarith
    have h2 : (b : ℝ) ^ 2 / (2 * k) ≤ b ^ 2 / (2 * ℓ) :=
      div_le_div_of_nonneg_left hb0 (by positivity) (by linarith)
    calc (b : ℝ) ^ 2 / (4 * k) = 1 / 2 * ((b : ℝ) ^ 2 / (2 * k)) := by field_simp; ring
      _ ≤ (k : ℝ) / (ℓ + k) * ((b : ℝ) ^ 2 / (2 * ℓ)) :=
          mul_le_mul h1 h2 (by positivity) (by positivity)
      _ = _ := by ring
  linarith

section Averaging

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The core of Lemma 14.3 (as in `exists_blueBook_of_clique`, with Fact 14.4 in place of
Fact 4.2). -/
theorem exists_blueBook_of_clique' {X U : Finset V} {a b : ℕ} {μ σ₀ : ℝ} (hUX : U ⊆ X)
    (hU : Gᶜ.IsNClique a U) (hdeg : ∀ u ∈ U, μ * #X ≤ (#(blueNbhd G u X) : ℝ))
    (hσ₀' : 7 / 15 ≤ σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb7 : 7 * b ≤ a)
    (hXa : a < #X) (ha0 : 0 < a) :
    ∃ S T, IsBlueBook G X S T ∧ #S = b ∧
      σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) * (#X - a) ≤ (#T : ℝ) := by
  have hσ₀ : 0 < σ₀ := by linarith
  have hb7R : 7 * (b : ℝ) ≤ a := by exact_mod_cast hb7
  have hb : (b : ℝ) ≤ σ₀ * a / 2 := by nlinarith
  classical
  set X' := X \ U with hX'
  have hUcard : #U = a := hU.card_eq
  have hX'card : #X' = #X - a := by rw [hX', Finset.card_sdiff_of_subset hUX, hUcard]
  have hX'cardR : (#X' : ℝ) = #X - a := by rw [hX'card, Nat.cast_sub (by omega)]
  have hX'pos : 0 < #X' := by omega
  have hX'ne : X'.Nonempty := Finset.card_pos.1 hX'pos
  have hXpos : (0 : ℝ) < #X := by exact_mod_cast (show 0 < #X by omega)
  -- `d v` = number of blue neighbours of `v ∈ X'` in `U`
  set d : V → ℕ := fun v => #(U.filter fun u => Gᶜ.Adj u v) with hd
  have ha : (0 : ℝ) < a := by exact_mod_cast ha0
  -- Total number of blue edges between `U` and `X'`
  have hsum_d : (a : ℝ) * (μ * #X - a) ≤ ∑ v ∈ X', (d v : ℝ) := by
    have h1 : ∑ v ∈ X', (d v : ℝ) = ∑ u ∈ U, (#(blueNbhd G u X') : ℝ) := by
      simp_rw [hd, blueNbhd, Finset.card_filter]
      push_cast
      rw [Finset.sum_comm]
    rw [h1]
    have h2 : ∀ u ∈ U, μ * #X - a ≤ (#(blueNbhd G u X') : ℝ) := by
      intro u hu
      have hsub : blueNbhd G u X ⊆ blueNbhd G u X' ∪ U := by
        intro v hv
        rw [mem_blueNbhd] at hv
        by_cases hvU : v ∈ U
        · exact Finset.mem_union_right _ hvU
        · exact Finset.mem_union_left _ (mem_blueNbhd.2 ⟨Finset.mem_sdiff.2 ⟨hv.1, hvU⟩, hv.2⟩)
      have := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
      have h3 : (#(blueNbhd G u X) : ℝ) ≤ #(blueNbhd G u X') + a := by
        rw [← hUcard]; exact_mod_cast this
      linarith [hdeg u hu]
    calc (a : ℝ) * (μ * #X - a) = ∑ u ∈ U, (μ * #X - a) := by
          rw [Finset.sum_const, hUcard, nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum h2
  -- the average blue degree `σ a` into `U`
  set σ := (∑ v ∈ X', (d v : ℝ)) / #X' / a with hσ
  have hσa : σ * a = (∑ v ∈ X', (d v : ℝ)) / #X' := by
    rw [hσ]; field_simp
  have hσ₀σ : σ₀ ≤ σ := by
    rw [hσ, le_div_iff₀ ha, div_eq_mul_inv]
    have hX'R : (0 : ℝ) < #X' := by exact_mod_cast hX'pos
    rw [← div_eq_mul_inv, le_div_iff₀ hX'R]
    calc σ₀ * a * #X' ≤ (μ - a / #X) * a * #X' := by
          apply mul_le_mul_of_nonneg_right _ hX'R.le
          exact mul_le_mul_of_nonneg_right hσ₀μ ha.le
      _ ≤ (μ - a / #X) * a * #X := by
          apply mul_le_mul_of_nonneg_left (by rw [hX'cardR]; linarith)
          nlinarith
      _ = a * (μ * #X - a) := by field_simp
      _ ≤ _ := hsum_d
  have hσpos : 0 < σ := hσ₀.trans_le hσ₀σ
  have hσ1 : σ ≤ 1 := by
    rw [hσ, div_le_one ha, div_le_iff₀ (by exact_mod_cast hX'pos)]
    calc ∑ v ∈ X', (d v : ℝ) ≤ ∑ v ∈ X', (a : ℝ) := by
          apply Finset.sum_le_sum
          intro v _
          rw [hd, ← hUcard]
          exact_mod_cast Finset.card_filter_le _ _
      _ = a * #X' := by rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
  have hbσ : (b : ℝ) ≤ σ * a / 2 := hb.trans (by nlinarith)
  -- Jensen
  have hJ := jensen_choose X' hX'ne d b (by rw [← hσa]; nlinarith)
  rw [← hσa] at hJ
  have hF := fact_14_4 (le_trans hσ₀' hσ₀σ) hσ1 hb7
  have hmono : σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) ≤ σ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) :=
    mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hσ₀.le hσ₀σ b) (exp_pos _).le
  -- The average of `|commonBlue S X'|` over the `C(a,b)` subsets `S`
  have hsumS : (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b) ≤
      ∑ S ∈ U.powersetCard b, (#(commonBlue G S X') : ℝ) := by
    rw [← Nat.cast_sum, sum_card_commonBlue, Nat.cast_sum]
    refine le_trans ?_ hJ
    calc (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b)
        ≤ #X' * (σ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b) := by
          apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
          exact mul_le_mul_of_nonneg_left hmono (Nat.cast_nonneg _)
      _ = #X' * (σ ^ b * a.choose b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) := by ring
      _ ≤ #X' * gbinom (σ * a) b := mul_le_mul_of_nonneg_left hF (Nat.cast_nonneg _)
  -- pick the best subset
  have hbU : b ≤ #U := by
    rw [hUcard]
    have : (b : ℝ) ≤ a := by nlinarith
    exact_mod_cast this
  have hne : (U.powersetCard b).Nonempty := Finset.powersetCard_nonempty.2 hbU
  obtain ⟨S, hS, hSmax⟩ := Finset.exists_max_image (U.powersetCard b)
    (fun S => (#(commonBlue G S X') : ℝ)) hne
  have hcardP : (#(U.powersetCard b) : ℝ) = a.choose b := by
    rw [Finset.card_powersetCard, hUcard]
  have hbest : (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) ≤ #(commonBlue G S X') := by
    have hle : ∑ T ∈ U.powersetCard b, (#(commonBlue G T X') : ℝ) ≤
        #(U.powersetCard b) * (#(commonBlue G S X') : ℝ) := by
      rw [← nsmul_eq_mul, ← Finset.sum_const]
      exact Finset.sum_le_sum hSmax
    rw [hcardP] at hle
    have hpos : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos (by omega)
    nlinarith
  rw [Finset.mem_powersetCard] at hS
  refine ⟨S, commonBlue G S X', ⟨hS.1.trans hUX, (Finset.filter_subset _ _).trans
    Finset.sdiff_subset, ?_, ?_, ?_⟩, hS.2, ?_⟩
  · rw [Finset.disjoint_left]
    intro s hs ht
    exact (Finset.mem_sdiff.1 (Finset.mem_filter.1 ht).1).2 (hS.1 hs)
  · exact hU.isClique.subset (by simpa using hS.1)
  · intro s hs t ht
    exact (Finset.mem_filter.1 ht).2 s hs
  · rw [← hX'cardR]; linarith

end Averaging

/-- [paper: Lemma 14.3] -/
theorem lemma_14_3 {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {X : Finset V} {k a b : ℕ} {μ σ₀ : ℝ}
    (hW : ramsey k a ≤ #(X.filter fun x => μ * #X ≤ (#(blueNbhd G x X) : ℝ)))
    (hσ₀ : 7 / 15 ≤ σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : 7 * b ≤ a) (hXa : a < #X) (ha0 : 0 < a) :
    HasClique G k X ∨ ∃ S T, IsBlueBook G X S T ∧ #S = b ∧
      σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) * (#X - a) ≤ (#T : ℝ) := by
  classical
  rcases hasClique_of_ramsey_le G hW with h | ⟨U, hUW, hU⟩
  · exact Or.inl (h.mono_set (Finset.filter_subset _ _))
  right
  have hUX : U ⊆ X := hUW.trans (Finset.filter_subset _ _)
  exact exists_blueBook_of_clique' G hUX hU
    (fun u hu => (Finset.mem_filter.1 (hUW hu)).2) hσ₀ hσ₀μ hb hXa ha0

end ExponentialRamsey
