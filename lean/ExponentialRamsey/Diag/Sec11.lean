/-
# Section 11: From off-diagonal to diagonal

`sec11`: for every `η > 0` and all large `k` there are `t < k` and `s` with `s ≤ (2/3) t + ηk`
such that (with `µ = 2/5`)
* [paper: Lemma 11.2]
  `log₂ R(k) ≤ k log₂(5/2) + t log₂(5/3) + s log₂(2(s+t)/(5s)) + ηk`;
* [paper: Lemma 11.3] `log₂ R(k) ≤ log₂ R(k, k-t) + s + t + ηk`.

These are the two bounds of [paper: Theorem 11.1], evaluated at the pair `(t, s)` produced by the
Book Algorithm (with `x = t/k`, `y = s/k`).
-/
import ExponentialRamsey.Book.Asymptotic
import ExponentialRamsey.Book.Partition

namespace ExponentialRamsey

open Finset Real Filter

/-- `R(k, k) ≥ k`. -/
theorem le_ramsey_self (k : ℕ) : k ≤ ramsey k k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact Nat.zero_le _
  by_contra h
  push Not at h
  have hR : RamseyProp (k - 1) k k := ramsey_le_iff.1 (by omega)
  rcases hR ⊥ with h' | h'
  · obtain ⟨s, hs⟩ := not_forall_not.1 h'
    have := Finset.card_le_univ s
    rw [hs.card_eq, Fintype.card_fin] at this; omega
  · obtain ⟨s, hs⟩ := not_forall_not.1 h'
    have := Finset.card_le_univ s
    rw [hs.card_eq, Fintype.card_fin] at this; omega

/-- The bound `s log(µ/β) ≤ s log(µ(s+t)/s) + E(4 log k + 2)` used in the proof of Lemma 11.2
(this replaces the case analysis via Lemma 8.6 in the paper). -/
theorem s_log_bound {k : ℕ} (hk : 1 ≤ k) {s t E μ β : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hμ : 0 < μ) (hμ1 : μ ≤ 1) (hμlog : Real.log (1 / μ) ≤ 1)
    (hβ : 1 / (k : ℝ) ^ 2 ≤ β) (hβμ : β ≤ μ) (hβ1 : β < 1)
    (h85 : s ≤ β / (1 - β) * t + E) :
    s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / s) + E * (4 * Real.log k + 2) := by
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlogk : 0 ≤ Real.log k := Real.log_nonneg hkR
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ
  rcases hs.lt_or_eq with hs | hs
  swap
  · subst hs; simp only [zero_mul, zero_add]; positivity
  -- `s - E ≤ β (s + t)`
  have hsE : s - E ≤ β * (s + t) := by
    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      have e : (β / (1 - β) * t + E) * (1 - β) = β * t + E * (1 - β) := by
        have : (1 : ℝ) - β ≠ 0 := by linarith
        field_simp
      linarith
    nlinarith
  by_cases h2E : 2 * E ≤ s
  · -- `β ≥ (s - E)/(s + t)`
    have hsE0 : 0 < s - E := by linarith
    have hst : 0 < s + t := by linarith
    have hβ' : (s - E) / (s + t) ≤ β := by rw [div_le_iff₀ hst]; linarith
    have h1 : Real.log (μ / β) ≤ Real.log (μ * (s + t) / (s - E)) := by
      apply Real.log_le_log (by positivity)
      rw [div_le_div_iff₀ hβ0 hsE0]
      have := mul_le_mul_of_nonneg_left hβ' hμ.le
      rw [mul_div_assoc', div_le_iff₀ hst] at this
      linarith
    have h2 : Real.log (μ * (s + t) / (s - E)) =
        Real.log (μ * (s + t) / s) + Real.log (s / (s - E)) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      congr 1
      rw [div_mul_div_comm, mul_comm (μ * (s + t)) s, mul_div_mul_left _ _ hs.ne']
    have h3 : s * Real.log (s / (s - E)) ≤ 2 * E := by
      have := Real.log_le_sub_one_of_pos (show 0 < s / (s - E) by positivity)
      have e : s / (s - E) - 1 = E / (s - E) := by
        rw [div_sub_one hsE0.ne']; congr 1; ring
      rw [e] at this
      have h4 : s * (E / (s - E)) ≤ 2 * E := by
        rw [mul_div_assoc', div_le_iff₀ hsE0]; nlinarith
      nlinarith [mul_le_mul_of_nonneg_left this hs.le]
    calc s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / (s - E)) :=
          mul_le_mul_of_nonneg_left h1 hs.le
      _ = s * Real.log (μ * (s + t) / s) + s * Real.log (s / (s - E)) := by rw [h2]; ring
      _ ≤ s * Real.log (μ * (s + t) / s) + E * (4 * Real.log k + 2) := by nlinarith
  · push Not at h2E
    -- `s log(µ/β) ≤ s · 2 log k` and `s log(µ(s+t)/s) ≥ s log µ ≥ -2E log(1/µ)`
    have h1 : Real.log (μ / β) ≤ 2 * Real.log k := by
      have : μ / β ≤ (k : ℝ) ^ 2 := by
        rw [div_le_iff₀ hβ0]
        have := mul_le_mul_of_nonneg_left hβ (show (0 : ℝ) ≤ (k : ℝ) ^ 2 by positivity)
        rw [mul_one_div_cancel (by positivity)] at this
        linarith
      calc Real.log (μ / β) ≤ Real.log ((k : ℝ) ^ 2) := Real.log_le_log (by positivity) this
        _ = 2 * Real.log k := by rw [Real.log_pow]; norm_num
    have h2 : Real.log μ ≤ Real.log (μ * (s + t) / s) := by
      apply Real.log_le_log hμ
      rw [le_div_iff₀ hs]; nlinarith
    have hlogμ : Real.log μ = -Real.log (1 / μ) := by
      rw [one_div, Real.log_inv, neg_neg]
    have h3 : s * Real.log μ ≥ -(2 * E) := by
      rw [hlogμ]
      have : 0 ≤ Real.log (1 / μ) := Real.log_nonneg (by rw [le_div_iff₀ hμ]; linarith)
      nlinarith
    have h4 : s * Real.log (μ / β) ≤ s * (2 * Real.log k) := mul_le_mul_of_nonneg_left h1 hs.le
    have h5 : s * Real.log μ ≤ s * Real.log (μ * (s + t) / s) := mul_le_mul_of_nonneg_left h2 hs.le
    nlinarith

/-- The red and blue densities between disjoint nonempty sets add up to one. -/
theorem redDensity_add_compl {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {X Y : Finset V} (hXY : Disjoint X Y) (hX : X.Nonempty) (hY : Y.Nonempty) :
    redDensity G X Y + redDensity Gᶜ X Y = 1 := by
  unfold redDensity redEdges
  have hXR : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hYR : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have : ∀ x ∈ X, #(redNbhd G x Y) + #(redNbhd Gᶜ x Y) = #Y := by
    intro x hx
    have h1 : Y.filter (Gᶜ.Adj x) = Y.filter (fun y => ¬ G.Adj x y) := by
      apply Finset.filter_congr
      intro y hy
      rw [SimpleGraph.compl_adj]
      have : x ≠ y := fun h => Finset.disjoint_left.1 hXY hx (h ▸ hy)
      simp [this]
    rw [redNbhd, redNbhd, h1, Finset.card_filter_add_card_filter_not]
  rw [← add_div, div_eq_one_iff_eq (by positivity), ← Nat.cast_add, ← Finset.sum_add_distrib,
    Finset.sum_congr rfl this, Finset.sum_const, smul_eq_mul]
  push_cast; ring

end ExponentialRamsey

namespace ExponentialRamsey

open Finset Real Filter

/-- The diagonal step: running the Book Algorithm (with `µ = 2/5`) on a colouring of `K_n`,
`n = R(k) - 1`, with no monochromatic `K_k` and red density at least `1/2` between two halves. -/
theorem sec11_core {η₁ : ℝ} (hη₁ : 0 < η₁) :
    ∀ᶠ k : ℕ in atTop, ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.CliqueFree k → Gᶜ.CliqueFree k → ∀ X Y : Finset V, Disjoint X Y → 1 / 2 ≤ redDensity G X Y →
      ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ 2 / 3 * t + η₁ * k ∧
        (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X ≤ exp (4 * η₁ * k) * (2 * (s + t) / (5 * s)) ^ s ∧
        (1 / 2 : ℝ) ^ (s + t) * #Y ≤ exp (η₁ * k) * ramsey k (k - t) := by
  filter_upwards [book_algorithm.{0} (μ₀ := 2 / 5) (by norm_num), errX_ge hη₁,
    ramsey34_le hη₁, err85_le hη₁, err85_mul_log_le hη₁,
    pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hη₁, eventually_ge_atTop 1, err85_nonneg] with
    k hbook herrX hR34 hE hElog hpow hk1 hE0
  intro V _ G _ hred hblue X Y hXY hp
  have hk : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  obtain ⟨t, s, β, ht, hs, hβ1, hβ2, h85, hXb, hYb⟩ :=
    hbook k (by linarith) le_rfl (2 / 5) le_rfl (by norm_num) G hred hblue X Y hXY (by linarith)
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  refine ⟨t, s, ht, ?_, ?_, ?_⟩
  · -- `s ≤ β/(1-β) t + E ≤ (2/3) t + η₁ k`
    have hfrac : β / (1 - β) ≤ 2 / 3 := by
      rw [div_le_iff₀ (by linarith)]; linarith
    have : β / (1 - β) * t ≤ 2 / 3 * t := mul_le_mul_of_nonneg_right hfrac (Nat.cast_nonneg _)
    linarith
  · -- the bound from `|X|`
    have hR := hR34 k le_rfl
    have hmain : errX k * (2 / 5 : ℝ) ^ k * (1 - 2 / 5) ^ t * (β / (2 / 5)) ^ s * #X ≤ exp (η₁ * k) :=
      hXb.trans hR
    have hX0 : (0 : ℝ) ≤ #X := Nat.cast_nonneg _
    -- `(µ/β)^s ≤ (µ(s+t)/s)^s · e^{η₁ k}`
    have hsl := s_log_bound (k := k) hk1 (s := s) (t := t) (E := Context.err85 k) (μ := 2 / 5)
      (β := β) (Nat.cast_nonneg _) (Nat.cast_nonneg _) hE0 (by norm_num) (by norm_num)
      (by rw [show (1 : ℝ) / (2 / 5) = 5 / 2 by norm_num, Real.log_le_iff_le_exp (by norm_num)]
          have := Real.exp_one_gt_d9; linarith)
      hβ1 hβ2 (by linarith) h85
    have hpowβ : ((2 / 5 : ℝ) / β) ^ s ≤ (2 / 5 * (s + t) / s) ^ s * exp (η₁ * k) := by
      rcases Nat.eq_zero_or_pos s with hs0 | hs0
      · subst hs0; simp only [pow_zero, one_mul]; exact Real.one_le_exp (by positivity : (0 : ℝ) ≤ η₁ * k)
      have hsR : (0 : ℝ) < s := by exact_mod_cast hs0
      have hz : 0 < 2 / 5 * ((s : ℝ) + t) / s := by positivity
      rw [← Real.exp_log (show 0 < ((2 / 5 : ℝ) / β) ^ s by positivity),
        ← Real.exp_log (show 0 < (2 / 5 * ((s : ℝ) + t) / s) ^ s by positivity), ← Real.exp_add,
        Real.log_pow, Real.log_pow]
      apply Real.exp_le_exp.2
      linarith
    have hβμ : (β / (2 / 5) : ℝ) ^ s * ((2 / 5 : ℝ) / β) ^ s = 1 := by
      rw [← mul_pow, div_mul_div_comm, mul_comm β, div_self (by positivity), one_pow]
    have h1 : errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤ exp (η₁ * k) * ((2 / 5 : ℝ) / β) ^ s := by
      have := mul_le_mul_of_nonneg_right hmain (by positivity : (0 : ℝ) ≤ ((2 / 5 : ℝ) / β) ^ s)
      calc errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) =
          errX k * (2 / 5 : ℝ) ^ k * (1 - 2 / 5) ^ t * (β / (2 / 5)) ^ s * #X * ((2 / 5 : ℝ) / β) ^ s := by
            rw [show (1 : ℝ) - 2 / 5 = 3 / 5 by norm_num]
            have : errX k * (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * (β / (2 / 5)) ^ s * #X * ((2 / 5 : ℝ) / β) ^ s =
                errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) * ((β / (2 / 5)) ^ s * ((2 / 5 : ℝ) / β) ^ s) := by ring
            rw [this, hβμ, mul_one]
        _ ≤ _ := this
    have h2 : exp (-(η₁ * k)) * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤
        exp (η₁ * k) * ((2 / 5 * (s + t) / s) ^ s * exp (η₁ * k)) := by
      calc exp (-(η₁ * k)) * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤
          errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) :=
            mul_le_mul_of_nonneg_right herrX (by positivity)
        _ ≤ exp (η₁ * k) * ((2 / 5 : ℝ) / β) ^ s := h1
        _ ≤ _ := mul_le_mul_of_nonneg_left hpowβ (exp_pos _).le
    have e1 : (2 / 5 * ((s : ℝ) + t) / s) = 2 * (s + t) / (5 * s) := by ring
    rw [e1] at h2
    have h3 : (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X ≤
        exp (η₁ * k) * exp (η₁ * k) * exp (η₁ * k) * (2 * (s + t) / (5 * s)) ^ s := by
      have hexp : exp (-(η₁ * k)) * exp (η₁ * k) = 1 := by rw [← Real.exp_add]; simp
      have := mul_le_mul_of_nonneg_left h2 (exp_pos (η₁ * k)).le
      rw [← mul_assoc, mul_comm (exp (η₁ * k)) (exp (-(η₁ * k))), hexp, one_mul] at this
      linarith
    calc (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X ≤
        exp (η₁ * k) * exp (η₁ * k) * exp (η₁ * k) * (2 * (s + t) / (5 * s)) ^ s := h3
      _ ≤ exp (4 * η₁ * k) * (2 * (s + t) / (5 * s)) ^ s := by
          apply mul_le_mul_of_nonneg_right _ (by
            rcases Nat.eq_zero_or_pos s with hs0 | hs0
            · subst hs0; simp
            · positivity)
          rw [← Real.exp_add, ← Real.exp_add]
          apply Real.exp_le_exp.2
          have : 0 ≤ η₁ * k := by positivity
          linarith
  · -- the bound from `|Y|`
    have hp1 : redDensity G X Y ≤ 1 := redDensity_le_one X Y
    have hst : s + t ≤ 2 * k := by omega
    have h1 := hpow (redDensity G X Y) (by linarith) hp1 (s + t) hst
    have h2 : (1 / 2 : ℝ) ^ (s + t) ≤ redDensity G X Y ^ (s + t) :=
      pow_le_pow_left₀ (by norm_num) hp (s + t)
    have hYb' : (redDensity G X Y - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * #Y ≤ ramsey k (k - t) := by
      rw [ramsey_comm k (k - t)]; exact hYb.le
    have hY0 : (0 : ℝ) ≤ #Y := Nat.cast_nonneg _
    have h3 : (1 / 2 : ℝ) ^ (s + t) * exp (-(η₁ * k)) * #Y ≤ ramsey k (k - t) := by
      calc (1 / 2 : ℝ) ^ (s + t) * exp (-(η₁ * k)) * #Y ≤
          redDensity G X Y ^ (s + t) * exp (-(η₁ * k)) * #Y := by gcongr
        _ ≤ (redDensity G X Y - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * #Y :=
            mul_le_mul_of_nonneg_right h1 hY0
        _ ≤ _ := hYb'
    have hexp : exp (η₁ * k) * exp (-(η₁ * k)) = 1 := by rw [← Real.exp_add]; simp
    calc (1 / 2 : ℝ) ^ (s + t) * #Y = exp (η₁ * k) * ((1 / 2 : ℝ) ^ (s + t) * exp (-(η₁ * k)) * #Y) := by
          rw [show exp (η₁ * k) * ((1 / 2 : ℝ) ^ (s + t) * exp (-(η₁ * k)) * #Y) =
            (exp (η₁ * k) * exp (-(η₁ * k))) * ((1 / 2 : ℝ) ^ (s + t) * #Y) by ring, hexp, one_mul]
      _ ≤ exp (η₁ * k) * ramsey k (k - t) := mul_le_mul_of_nonneg_left h3 (exp_pos _).le

end ExponentialRamsey

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Lemmas 11.2 and 11.3] (Theorem 11.1 at the pair `(t, s)` from the algorithm,
with `µ = 2/5`). -/
theorem sec11 {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ 2 / 3 * t + η * k ∧
      Real.logb 2 (ramsey k k) ≤ k * Real.logb 2 (5 / 2) + t * Real.logb 2 (5 / 3) +
        s * Real.logb 2 (2 * (s + t) / (5 * s)) + η * k ∧
      Real.logb 2 (ramsey k k) ≤ Real.logb 2 (ramsey k (k - t)) + s + t + η * k := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  set η₁ := η * Real.log 2 / 8 with hη₁
  have hη₁0 : 0 < η₁ := by positivity
  filter_upwards [sec11_core hη₁0, eventually_ge_atTop 16,
    eventually_rpow_le (r := 0) (by norm_num) 2 (show 0 < η / 2 by positivity)] with
    k hcore hk16 hk2
  simp only [Real.rpow_zero, mul_one] at hk2
  have hkR : (16 : ℝ) ≤ k := by exact_mod_cast hk16
  set R := ramsey k k with hR
  have hRk : k ≤ R := le_ramsey_self k
  set n := R - 1 with hn
  have hnot : ¬ RamseyProp n k k := lt_ramsey_iff.1 (by omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  classical
  obtain ⟨X, -, hXc⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
    (n := n / 2) (by simp; omega)
  set Y := Finset.univ \ X
  have hXY : Disjoint X Y := Finset.disjoint_sdiff
  have hYc : #Y = n - n / 2 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, hXc]
  have hXne : X.Nonempty := Finset.card_pos.1 (by omega)
  have hYne : Y.Nonempty := Finset.card_pos.1 (by omega)
  -- the sizes of `X` and `Y` are at least `R/4`
  have hRR : (16 : ℝ) ≤ R := le_trans hkR (by exact_mod_cast hRk)
  have hXR : (R : ℝ) / 4 ≤ #X := by
    rw [hXc]
    have : 4 * (n / 2) + 4 ≥ 2 * n := by omega
    have h2 : (((4 * (n / 2) + 4 : ℕ)) : ℝ) ≥ ((2 * n : ℕ) : ℝ) := by exact_mod_cast this
    have h3 : (n : ℝ) = R - 1 := by rw [hn, Nat.cast_sub (by omega)]; simp
    push_cast at h2; linarith
  have hYR : (R : ℝ) / 4 ≤ #Y := by
    rw [hYc]
    have : 4 * (n - n / 2) + 4 ≥ 2 * n := by omega
    have h2 : ((4 * (n - n / 2) + 4 : ℕ) : ℝ) ≥ 2 * n := by exact_mod_cast this
    have h3 : (n : ℝ) = R - 1 := by rw [hn, Nat.cast_sub (by omega)]; simp
    push_cast at h2; linarith
  -- choose the colour with density at least `1/2`
  obtain ⟨H, _, hH1, hH2, hHp⟩ : ∃ H : SimpleGraph (Fin n), ∃ _ : DecidableRel H.Adj,
      H.CliqueFree k ∧ Hᶜ.CliqueFree k ∧ 1 / 2 ≤ redDensity H X Y := by
    have hsum := redDensity_add_compl G hXY hXne hYne
    by_cases h : 1 / 2 ≤ redDensity G X Y
    · exact ⟨G, inferInstance, hG1, hG2, h⟩
    · refine ⟨Gᶜ, inferInstance, hG2, by rwa [compl_compl], by linarith⟩
  obtain ⟨t, s, ht, hs, hXb, hYb⟩ := hcore H hH1 hH2 X Y hXY hHp
  have hRpos : (0 : ℝ) < R := by linarith
  have hη₁k : η₁ * k / Real.log 2 = η / 8 * k := by rw [hη₁]; field_simp
  refine ⟨t, s, ht, by
    have : η₁ * k ≤ η * k := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [hη₁]
      have : Real.log 2 < 1 := by
        have := Real.log_two_lt_d9; linarith
      nlinarith
    linarith, ?_, ?_⟩
  · -- Lemma 11.2
    have hX0 : (0 : ℝ) < #X := lt_of_lt_of_le (by positivity) hXR
    set z := (2 * ((s : ℝ) + t) / (5 * s))
    have hzs : 0 < z ^ s := by
      rcases Nat.eq_zero_or_pos s with hs0 | hs0
      · subst hs0; simp
      · have : (0 : ℝ) < s := by exact_mod_cast hs0
        positivity
    have hlog := Real.log_le_log (by positivity) hXb
    rw [Real.log_mul (by positivity) hX0.ne', Real.log_mul (by positivity) (by positivity),
      Real.log_pow, Real.log_pow, Real.log_mul (exp_pos _).ne' hzs.ne', Real.log_exp,
      Real.log_pow] at hlog
    have hlogX : Real.log R - Real.log 4 ≤ Real.log #X := by
      rw [← Real.log_div hRpos.ne' (by norm_num)]; exact Real.log_le_log (by positivity) hXR
    -- convert to `logb 2`
    have e1 : Real.log (2 / 5) = -Real.log (5 / 2) := by
      rw [show (2 / 5 : ℝ) = (5 / 2)⁻¹ by norm_num, Real.log_inv]
    have e2 : Real.log (3 / 5) = -Real.log (5 / 3) := by
      rw [show (3 / 5 : ℝ) = (5 / 3)⁻¹ by norm_num, Real.log_inv]
    have e4 : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
    simp only [Real.logb]
    rw [div_le_iff₀ hl2]
    have e : (k * (Real.log (5 / 2) / Real.log 2) + t * (Real.log (5 / 3) / Real.log 2) +
        s * (Real.log z / Real.log 2) + η * k) * Real.log 2 =
        k * Real.log (5 / 2) + t * Real.log (5 / 3) + s * Real.log z + η * k * Real.log 2 := by
      field_simp
    rw [e]
    have : η * k * Real.log 2 = 8 * (η₁ * k) := by rw [hη₁]; ring
    rw [e1, e2] at hlog
    have hk2' : 2 * Real.log 2 ≤ η / 2 * k * Real.log 2 := mul_le_mul_of_nonneg_right hk2 hl2.le
    nlinarith
  · -- Lemma 11.3
    have hY0 : (0 : ℝ) < #Y := lt_of_lt_of_le (by positivity) hYR
    have hpos : 0 < (1 / 2 : ℝ) ^ (s + t) * #Y := by positivity
    have hRk' : (0 : ℝ) < ramsey k (k - t) := by
      have := hpos.trans_le hYb
      exact pos_of_mul_pos_right this (exp_pos _).le
    have hlog := Real.log_le_log hpos hYb
    rw [Real.log_mul (by positivity) hY0.ne', Real.log_pow, Real.log_mul (exp_pos _).ne' hRk'.ne',
      Real.log_exp] at hlog
    have hlogY : Real.log R - Real.log 4 ≤ Real.log #Y := by
      rw [← Real.log_div hRpos.ne' (by norm_num)]; exact Real.log_le_log (by positivity) hYR
    have e3 : Real.log (1 / 2) = -Real.log 2 := by rw [one_div, Real.log_inv]
    have e4 : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
    rw [e3] at hlog
    simp only [Real.logb]
    rw [div_le_iff₀ hl2]
    have e : (Real.log (ramsey k (k - t)) / Real.log 2 + s + t + η * k) * Real.log 2 =
        Real.log (ramsey k (k - t)) + s * Real.log 2 + t * Real.log 2 + η * k * Real.log 2 := by
      field_simp
    rw [e]
    have hk2' : 2 * Real.log 2 ≤ η / 2 * k * Real.log 2 := mul_le_mul_of_nonneg_right hk2 hl2.le
    have : η * k * Real.log 2 = 8 * (η₁ * k) := by rw [hη₁]; ring
    push_cast at hlog ⊢
    nlinarith

end ExponentialRamsey
