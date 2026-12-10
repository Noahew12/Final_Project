/-
# Section 4: Big blue steps

* `fact_4_2`: the lower bound in Fact 4.2, `σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`.
* `exists_blueBook_of_clique`: the core of the proof of Lemma 4.1 (averaging over random
  `b`-subsets `S` of a blue clique `U`, using convexity).
* `lemma_4_1`: Lemma 4.1 in explicit form (the numerical conditions, which hold for large `ℓ`,
  are hypotheses here and are checked in `Book/Asymptotics.lean`).
-/
import ExponentialRamsey.Book.Run

namespace ExponentialRamsey

open Finset Real

/-! ### Fact 4.2 -/

/-- The generalised binomial coefficient `C(x, b) = x(x-1)⋯(x-b+1)/b!` for real `x`. -/
noncomputable def gbinom (x : ℝ) (b : ℕ) : ℝ := (descPochhammer ℝ b).eval x / b.factorial

theorem gbinom_natCast (a b : ℕ) : gbinom a b = a.choose b := by
  rw [gbinom, Nat.cast_choose_eq_descPochhammer_div]

theorem gbinom_eq_prod (x : ℝ) (b : ℕ) :
    gbinom x b = (∏ j ∈ range b, (x - j)) / b.factorial := by
  rw [gbinom, descPochhammer_eval_eq_prod_range]

/-- `e^{-2x} ≤ 1 - x` for `0 ≤ x ≤ 1/2`. -/
theorem exp_neg_two_mul_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-2 * x) ≤ 1 - x := by
  have hpos : 0 < 1 + 2 * x := by linarith
  have h : 1 + 2 * x ≤ exp (2 * x) := by linarith [add_one_le_exp (2 * x)]
  have h2 : exp (-2 * x) ≤ 1 / (1 + 2 * x) := by
    rw [show -2 * x = -(2 * x) by ring, exp_neg, ← one_div]
    exact one_div_le_one_div_of_le hpos h
  refine h2.trans ?_
  rw [div_le_iff₀ hpos]
  nlinarith

/-- [paper: Fact 4.2] (lower bound) If `b ≤ σa/2` then
`σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`. -/
theorem fact_4_2 {a b : ℕ} {σ : ℝ} (hσ0 : 0 < σ) (hσ1 : σ ≤ 1) (hb : (b : ℝ) ≤ σ * a / 2) :
    σ ^ b * a.choose b * exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ gbinom (σ * a) b := by
  rcases Nat.eq_zero_or_pos b with rfl | hbpos
  · simp [gbinom_eq_prod]
  have ha : (0 : ℝ) < a := by
    have : (0 : ℝ) < b := by exact_mod_cast hbpos
    by_contra h
    push Not at h
    nlinarith
  have hσa : 0 < σ * a := mul_pos hσ0 ha
  rw [← gbinom_natCast, gbinom_eq_prod, gbinom_eq_prod]
  -- compare the products factor by factor
  have hfac : ∀ j ∈ range b,
      σ * ((a : ℝ) - j) * exp (-2 * j / (σ * a)) ≤ σ * a - j := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have hx0 : 0 ≤ (j : ℝ) / (σ * a) := by positivity
    have hx1 : (j : ℝ) / (σ * a) ≤ 1 / 2 := by
      rw [div_le_iff₀ hσa]; linarith
    have h1 := exp_neg_two_mul_le hx0 hx1
    have h2 : σ * ((a : ℝ) - j) ≤ σ * a := by
      have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      nlinarith
    calc σ * ((a : ℝ) - j) * exp (-2 * j / (σ * a))
        ≤ σ * a * exp (-2 * j / (σ * a)) := by
          apply mul_le_mul_of_nonneg_right h2 (exp_pos _).le
      _ ≤ σ * a * (1 - j / (σ * a)) := by
          apply mul_le_mul_of_nonneg_left _ hσa.le
          rw [show -2 * (j : ℝ) / (σ * a) = -2 * (j / (σ * a)) by ring]
          exact h1
      _ = σ * a - j := by field_simp
  have hnonneg : ∀ j ∈ range b, 0 ≤ σ * ((a : ℝ) - j) * exp (-2 * j / (σ * a)) := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have : (j : ℝ) ≤ a := by nlinarith
    have : 0 ≤ (a : ℝ) - j := by linarith
    positivity
  have hprod := Finset.prod_le_prod₀ hnonneg hfac
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range,
    ← Real.exp_sum] at hprod
  have hsum : ∑ j ∈ range b, (-2 * (j : ℝ) / (σ * a)) = -((b : ℝ) * (b - 1)) / (σ * a) := by
    rw [← Finset.sum_div, ← Finset.mul_sum]
    have := Finset.sum_range_id_mul_two b
    have h' : (∑ j ∈ range b, (j : ℝ)) * 2 = b * (b - 1) := by
      rcases Nat.eq_zero_or_pos b with h | h
      · simp [h]
      have : ((∑ i ∈ range b, i) * 2 : ℕ) = b * (b - 1) := this
      have hcast : (((∑ i ∈ range b, i) * 2 : ℕ) : ℝ) = ((b * (b - 1) : ℕ) : ℝ) := by
        rw [this]
      push_cast [Nat.cast_sub (show 1 ≤ b from h)] at hcast
      linarith
    rw [show (-2 : ℝ) * ∑ j ∈ range b, (j : ℝ) = -((∑ j ∈ range b, (j : ℝ)) * 2) by ring, h']
  rw [hsum] at hprod
  have hexp : exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ exp (-((b : ℝ) * (b - 1)) / (σ * a)) := by
    apply exp_le_exp.2
    apply div_le_div_of_nonneg_right _ hσa.le
    nlinarith
  have hfact : (0 : ℝ) < b.factorial := by exact_mod_cast Nat.factorial_pos b
  have hP : 0 ≤ ∏ j ∈ range b, ((a : ℝ) - j) := by
    apply Finset.prod_nonneg
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    nlinarith
  calc σ ^ b * ((∏ j ∈ range b, ((a : ℝ) - j)) / b.factorial) * exp (-(b : ℝ) ^ 2 / (σ * a))
      = (σ ^ b * (∏ j ∈ range b, ((a : ℝ) - j)) * exp (-(b : ℝ) ^ 2 / (σ * a))) /
          b.factorial := by ring
    _ ≤ (σ ^ b * (∏ j ∈ range b, ((a : ℝ) - j)) *
          exp (-((b : ℝ) * (b - 1)) / (σ * a))) / b.factorial := by
        apply div_le_div_of_nonneg_right _ hfact.le
        exact mul_le_mul_of_nonneg_left hexp (by positivity)
    _ ≤ (∏ j ∈ range b, (σ * a - (j : ℝ))) / b.factorial :=
        div_le_div_of_nonneg_right hprod hfact.le

/-- `σ ↦ σ^b exp(-b²/(σa))` is monotone on `σ > 0`. -/
theorem fact_4_2_mono {a b : ℕ} {σ σ' : ℝ} (hσ : 0 < σ) (hσσ' : σ ≤ σ') (ha : 0 < (a : ℝ)) :
    σ ^ b * exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ σ' ^ b * exp (-(b : ℝ) ^ 2 / (σ' * a)) := by
  have hσ' : 0 < σ' := hσ.trans_le hσσ'
  apply mul_le_mul (pow_le_pow_left₀ hσ.le hσσ' b) _ (exp_pos _).le (by positivity)
  apply exp_le_exp.2
  rw [neg_div, neg_div, neg_le_neg_iff]
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  exact mul_le_mul_of_nonneg_right hσσ' ha.le

/-! ### Averaging over `b`-subsets of a blue clique -/

section Averaging

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The common blue neighbourhood of `S` inside `X'`. -/
def commonBlue (S X' : Finset V) : Finset V := X'.filter fun v => ∀ s ∈ S, Gᶜ.Adj s v

/-- Double counting: summing the common blue neighbourhoods over all `b`-subsets of `U`. -/
theorem sum_card_commonBlue (U X' : Finset V) (b : ℕ) :
    ∑ S ∈ U.powersetCard b, #(commonBlue G S X') =
      ∑ v ∈ X', (#(U.filter fun u => Gᶜ.Adj u v)).choose b := by
  have h1 : ∀ S : Finset V, #(commonBlue G S X') =
      ∑ v ∈ X', if (∀ s ∈ S, Gᶜ.Adj s v) then 1 else 0 := fun S => Finset.card_filter _ _
  simp_rw [h1]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [← Finset.card_filter, ← Finset.card_powersetCard]
  congr 1
  ext S
  simp only [Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_iff]
  constructor
  · rintro ⟨⟨hSU, hS⟩, h⟩
    exact ⟨fun x hx => ⟨hSU hx, h x hx⟩, hS⟩
  · rintro ⟨hS, hc⟩
    exact ⟨⟨fun x hx => (hS hx).1, hc⟩, fun x hx => (hS hx).2⟩

/-- Jensen's inequality for the binomial coefficients `C(d_v, b)`. -/
theorem jensen_choose (X' : Finset V) (hX' : X'.Nonempty) (d : V → ℕ) (b : ℕ)
    (havg : (b : ℝ) - 1 ≤ (∑ v ∈ X', (d v : ℝ)) / #X') :
    #X' * gbinom ((∑ v ∈ X', (d v : ℝ)) / #X') b ≤ ∑ v ∈ X', ((d v).choose b : ℝ) := by
  have hcard : (0 : ℝ) < #X' := by exact_mod_cast hX'.card_pos
  have h := descPochhammer_eval_div_factorial_le_sum_choose (n := b) (t := X') d
    (fun _ => 1 / (#X' : ℝ)) (fun _ _ => by positivity)
    (by rw [Finset.sum_const, nsmul_eq_mul]; field_simp)
    (by rw [← Finset.mul_sum, one_div_mul_eq_div]; exact havg)
  rw [← Finset.mul_sum, one_div_mul_eq_div, ← Finset.mul_sum] at h
  rw [gbinom]
  calc (#X' : ℝ) * ((descPochhammer ℝ b).eval ((∑ v ∈ X', (d v : ℝ)) / #X') / b.factorial)
      ≤ #X' * (1 / #X' * ∑ v ∈ X', ((d v).choose b : ℝ)) :=
        mul_le_mul_of_nonneg_left h hcard.le
    _ = ∑ v ∈ X', ((d v).choose b : ℝ) := by field_simp

/-- The core of the proof of Lemma 4.1: if `U ⊆ X` is a blue clique of size `a` all of whose
vertices have at least `μ|X|` blue neighbours in `X`, then there is a blue book `(S, T)` in `X`
with `|S| = b` and `|T| ≥ σ₀^b exp(-b²/(σ₀a)) (|X| - a)`, for any `0 < σ₀ ≤ μ - a/|X|`
with `b ≤ σ₀a/2`. -/
theorem exists_blueBook_of_clique {X U : Finset V} {a b : ℕ} {μ σ₀ : ℝ} (hUX : U ⊆ X)
    (hU : Gᶜ.IsNClique a U) (hdeg : ∀ u ∈ U, μ * #X ≤ (#(blueNbhd G u X) : ℝ))
    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2)
    (hXa : a < #X) (ha0 : 0 < a) :
    ∃ S T, IsBlueBook G X S T ∧ #S = b ∧
      σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a)) * (#X - a) ≤ (#T : ℝ) := by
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
  have hF := fact_4_2 hσpos hσ1 hbσ
  have hmono := fact_4_2_mono (b := b) hσ₀ hσ₀σ ha
  -- The average of `|commonBlue S X'|` over the `C(a,b)` subsets `S`
  have hsumS : (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) * (a.choose b) ≤
      ∑ S ∈ U.powersetCard b, (#(commonBlue G S X') : ℝ) := by
    rw [← Nat.cast_sum, sum_card_commonBlue, Nat.cast_sum]
    refine le_trans ?_ hJ
    calc (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) * (a.choose b)
        ≤ #X' * (σ ^ b * exp (-(b : ℝ) ^ 2 / (σ * a))) * (a.choose b) := by
          apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
          exact mul_le_mul_of_nonneg_left hmono (Nat.cast_nonneg _)
      _ = #X' * (σ ^ b * a.choose b * exp (-(b : ℝ) ^ 2 / (σ * a))) := by ring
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
  have hbest : (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) ≤ #(commonBlue G S X') := by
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

/-- [paper: Lemma 4.1] (explicit form) If at least `R(k, a)` vertices of `X` have at least
`μ|X|` blue neighbours in `X`, then `X` contains a red `K_k` or a blue book `(S, T)` with
`|S| = b` and `|T| ≥ μ^b |X| / 2`. The numerical conditions (which hold when `a = ℓ^{2/3}`,
`b = ℓ^{1/4}` and `ℓ` is large) are hypotheses. -/
theorem lemma_4_1 {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {X : Finset V} {k a b : ℕ} {μ σ₀ : ℝ}
    (hW : ramsey k a ≤ #(X.filter fun x => μ * #X ≤ (#(blueNbhd G x X) : ℝ)))
    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2) (hXa : a < #X)
    (ha0 : 0 < a) (hnum : μ ^ b * #X / 2 ≤ σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a)) * (#X - a)) :
    HasClique G k X ∨ ∃ S T, IsBlueBook G X S T ∧ #S = b ∧ μ ^ b * #X / 2 ≤ (#T : ℝ) := by
  classical
  rcases hasClique_of_ramsey_le G hW with h | ⟨U, hUW, hU⟩
  · exact Or.inl (h.mono_set (Finset.filter_subset _ _))
  right
  have hUX : U ⊆ X := hUW.trans (Finset.filter_subset _ _)
  obtain ⟨S, T, hST, hS, hT⟩ := exists_blueBook_of_clique G hUX hU
    (fun u hu => (Finset.mem_filter.1 (hUW hu)).2) hσ₀ hσ₀μ hb hXa ha0
  exact ⟨S, T, hST, hS, hnum.trans hT⟩

end ExponentialRamsey
