/-
# Appendix A: the proof of Lemma 12.3

We follow the paper: on the line `x(y) = 3y/5 + 0.5454` we bound `g` (Claim A.2), `f₁`
(Claim A.3) and `f₂` (Claim A.4), and then use the monotonicity of `f` and `g` in `x`
(Observation A.1).

To verify the claims we replace the paper's "can be checked by computer" by explicit linear upper
bounds: `log z ≤ log z₀ + z/z₀ - 1` (tangent lines of the concave function `log`) and chords of the
convex function `1/a`. Each claim then reduces to finitely many inequalities between explicit
numbers and `log 2, log 3, log 5, log 7, log 11, log 13`, which are checked using
`Prelim/LogBounds.lean`.
-/
import ExponentialRamsey.Diag.Sec12
import ExponentialRamsey.Prelim.LogBounds

namespace ExponentialRamsey

open Real Set

/-! ### Elementary bounds -/

theorem log_le_tangent {z z₀ : ℝ} (hz : 0 < z) (hz₀ : 0 < z₀) :
    Real.log z ≤ Real.log z₀ + z / z₀ - 1 := by
  have := Real.log_le_sub_one_of_pos (show 0 < z / z₀ by positivity)
  rw [Real.log_div hz.ne' hz₀.ne'] at this
  linarith

/-- The chord of the convex function `1/t` on `[b, b']`. -/
theorem inv_le_chord {b b' t : ℝ} (hb : 0 < b) (hbt : b ≤ t) (htb' : t ≤ b') :
    1 / t ≤ 1 / b + 1 / b' - t / (b * b') := by
  have ht : 0 < t := hb.trans_le hbt
  have hb' : 0 < b' := ht.trans_le htb'
  rw [div_le_iff₀ ht]
  have e : (1 / b + 1 / b' - t / (b * b')) * t = 1 + (t - b) * (b' - t) / (b * b') := by
    field_simp; ring
  rw [e]
  have : 0 ≤ (t - b) * (b' - t) / (b * b') := by
    apply div_nonneg _ (by positivity); nlinarith
  linarith

/-- An affine function bounded at the endpoints of an interval is bounded on the interval. -/
theorem affine_le {α β x₁ x₂ x T : ℝ} (h₁ : α + β * x₁ ≤ T) (h₂ : α + β * x₂ ≤ T)
    (hx₁ : x₁ ≤ x) (hx₂ : x ≤ x₂) : α + β * x ≤ T := by
  rcases le_total 0 β with hβ | hβ
  · have := mul_le_mul_of_nonneg_left hx₂ hβ; linarith
  · have := mul_le_mul_of_nonpos_left hx₁ hβ; linarith

/-- `φ(a) = a log a - (a - 1) log (a - 1)`. -/
noncomputable def phiA (a : ℝ) : ℝ := a * Real.log a - (a - 1) * Real.log (a - 1)

/-- `a h(1/a) = φ(a) / log 2` for `a ≥ 1`. -/
theorem mul_h2_inv {a : ℝ} (ha : 1 ≤ a) : a * h2 (1 / a) = phiA a / Real.log 2 := by
  have ha0 : 0 < a := by linarith
  unfold h2 phiA Real.logb
  rcases eq_or_lt_of_le ha with rfl | ha1
  · simp
  have h1 : (1 : ℝ) - 1 / a = (a - 1) / a := by field_simp
  have e1 : Real.log (1 / a) = -Real.log a := by rw [one_div, Real.log_inv]
  have e2 : Real.log ((a - 1) / a) = Real.log (a - 1) - Real.log a :=
    Real.log_div (by linarith) ha0.ne'
  rw [h1, e1, e2]
  field_simp
  ring

/-- The tangent-line bound for `φ`: for `a ≥ 1`, `a₀ > 1`, `u₀ = a₀/(a₀ - 1)`,
`φ(a) ≤ log a₀ + a/a₀ - 1 + (a - 1) log u₀ + a/u₀ - (a - 1)`. -/
theorem phiA_le {a a₀ : ℝ} (ha : 1 ≤ a) (ha₀ : 1 < a₀) :
    phiA a ≤ Real.log a₀ + a / a₀ - 1 + (a - 1) * Real.log (a₀ / (a₀ - 1)) +
      a / (a₀ / (a₀ - 1)) - (a - 1) := by
  have ha0 : 0 < a := by linarith
  have hu0 : 0 < a₀ / (a₀ - 1) := div_pos (by linarith) (by linarith)
  have h1 := log_le_tangent ha0 (show 0 < a₀ by linarith)
  rcases eq_or_lt_of_le ha with rfl | ha1
  · unfold phiA
    simp only [sub_self, zero_mul, sub_zero, Real.log_one, mul_zero]
    have : 1 / (a₀ / (a₀ - 1)) = (a₀ - 1) / a₀ := by rw [one_div_div]
    rw [this]
    have e : 1 / a₀ + (a₀ - 1) / a₀ = 1 := by field_simp; ring
    have : 0 < Real.log a₀ := Real.log_pos ha₀
    linarith
  -- `φ(a) = log a + (a-1) log(a/(a-1))`
  have hφ : phiA a = Real.log a + (a - 1) * Real.log (a / (a - 1)) := by
    unfold phiA; rw [Real.log_div ha0.ne' (by linarith)]; ring
  have h2 := log_le_tangent (show 0 < a / (a - 1) by positivity) hu0
  have h3 : (a - 1) * Real.log (a / (a - 1)) ≤
      (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
    have := mul_le_mul_of_nonneg_left h2 (show (0 : ℝ) ≤ a - 1 by linarith)
    have e : (a - 1) * (Real.log (a₀ / (a₀ - 1)) + a / (a - 1) / (a₀ / (a₀ - 1)) - 1) =
        (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
      field_simp
    linarith
  rw [hφ]; linarith

/-! ### Observation A.1: monotonicity -/

/-- `ψ_c(a) = -a + φ(a)/log 2 + c/a`. -/
noncomputable def psiA (c a : ℝ) : ℝ := -a + phiA a / Real.log 2 + c / a

theorem psiA_hasDerivAt (c : ℝ) {a : ℝ} (ha0 : a ≠ 0) (ha1 : a - 1 ≠ 0) :
    HasDerivAt (psiA c) (-1 + ((Real.log a + 1) - (Real.log (a - 1) + 1)) / Real.log 2 +
      (-c / a ^ 2)) a := by
  have h1 : HasDerivAt (fun x => x * Real.log x) (Real.log a + 1) a := hasDerivAt_mul_log ha0
  have hs : HasDerivAt (fun x : ℝ => x - 1) 1 a := (hasDerivAt_id a).sub_const 1
  have hl : HasDerivAt (fun x : ℝ => Real.log (x - 1)) (1 / (a - 1)) a := by
    have := hs.log ha1; simpa using this
  have h2 : HasDerivAt (fun x => (x - 1) * Real.log (x - 1)) (Real.log (a - 1) + 1) a := by
    have := hs.mul hl
    convert this using 1; field_simp
  have h3 : HasDerivAt (fun x : ℝ => c / x) (-c / a ^ 2) a := by
    have := (hasDerivAt_inv ha0).const_mul c
    convert this using 1
    · ext x; rw [div_eq_mul_inv]
    · field_simp
  have := ((hasDerivAt_neg a).add ((h1.sub h2).div_const (Real.log 2))).add h3
  exact this

theorem psiA_monotoneOn {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 1 / 2) :
    MonotoneOn (psiA c) (Icc 1 (3 / 2)) := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  apply monotoneOn_of_deriv_nonneg (convex_Icc 1 (3 / 2))
  · -- continuity
    have hφ : Continuous phiA := by
      unfold phiA
      exact continuous_mul_log.sub (continuous_mul_log.comp (continuous_sub_right 1))
    have : ContinuousOn (fun a : ℝ => -a + phiA a / Real.log 2 + c / a) (Icc 1 (3 / 2)) := by
      apply ContinuousOn.add
      · exact (continuous_neg.add (hφ.div_const _)).continuousOn
      · apply ContinuousOn.div continuousOn_const continuousOn_id
        intro a ha; exact ne_of_gt (lt_of_lt_of_le one_pos ha.1)
    exact this
  · rw [interior_Icc]
    intro a ha
    have ha0 : a ≠ 0 := by linarith [ha.1]
    have ha1 : a - 1 ≠ 0 := by linarith [ha.1]
    exact (psiA_hasDerivAt c ha0 ha1).differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro a ha
    have ha0 : a ≠ 0 := by linarith [ha.1]
    have ha1 : a - 1 ≠ 0 := by linarith [ha.1]
    rw [(psiA_hasDerivAt c ha0 ha1).deriv]
    have ha' : 1 < a := ha.1
    have ha'' : a < 3 / 2 := ha.2
    have hlog : Real.log 3 ≤ Real.log a - Real.log (a - 1) := by
      rw [← Real.log_div ha0 ha1]
      apply Real.log_le_log (by norm_num)
      rw [le_div_iff₀ (by linarith)]; linarith
    have h3 := log3_bounds
    have h2 := log2_lb; have h2' := log2_ub
    have hca : c / a ^ 2 ≤ c := by
      have ha2 : 1 ≤ a ^ 2 := by nlinarith
      rw [div_le_iff₀ (by positivity)]; nlinarith [mul_le_mul_of_nonneg_left ha2 hc0]
    have hc2 : c * Real.log 2 ≤ 1 / 2 * Real.log 2 := mul_le_mul_of_nonneg_right hc hl2.le
    have : 1 + c ≤ (Real.log a - Real.log (a - 1)) / Real.log 2 := by
      rw [le_div_iff₀ hl2]; linarith [h3.1]
    have e : ((Real.log a + 1) - (Real.log (a - 1) + 1)) / Real.log 2 =
        (Real.log a - Real.log (a - 1)) / Real.log 2 := by ring
    rw [e]
    have : -c / a ^ 2 = -(c / a ^ 2) := by ring
    rw [this]
    linarith

/-- `log₂ e / 40 = 1 / (40 log 2)`. -/
theorem logb_exp_div : Real.logb 2 (exp 1) / 40 = 1 / (40 * Real.log 2) := by
  rw [Real.logb, Real.log_exp]; field_simp

theorem f1_eq {x y : ℝ} (hx : x ≤ 1) : f1 x y = 2 + y + psiA 0 (2 - x) := by
  unfold f1 psiA
  rw [mul_h2_inv (by linarith)]; ring

theorem f2_eq {η x y : ℝ} (hx : x ≤ 1) :
    f2 η x y = 2 + y - 1 / (40 * Real.log 2) + η + psiA (1 / (40 * Real.log 2)) (2 - x) := by
  unfold f2 psiA
  rw [mul_h2_inv (by linarith), logb_exp_div]
  have : (2 : ℝ) - x ≠ 0 := by linarith
  field_simp; ring

theorem c40_bounds : 0 ≤ 1 / (40 * Real.log 2) ∧ 1 / (40 * Real.log 2) ≤ 1 / 2 := by
  have := log2_lb
  constructor
  · positivity
  · rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith

/-- [paper: Observation A.1 (b)] `f` is decreasing in `x` on `[1/2, 1]`. -/
theorem ff_antitone {y x₁ x₂ : ℝ} (h₁ : 1 / 2 ≤ x₁) (h₁₂ : x₁ ≤ x₂) (h₂ : x₂ ≤ 1) :
    ff etaA x₂ y ≤ ff etaA x₁ y := by
  have hc := c40_bounds
  have hmono0 := psiA_monotoneOn (c := 0) le_rfl (by norm_num)
  have hmonoc := psiA_monotoneOn hc.1 hc.2
  have hmem₁ : 2 - x₁ ∈ Icc (1 : ℝ) (3 / 2) := ⟨by linarith, by linarith⟩
  have hmem₂ : 2 - x₂ ∈ Icc (1 : ℝ) (3 / 2) := ⟨by linarith, by linarith⟩
  have hle : 2 - x₂ ≤ 2 - x₁ := by linarith
  have hf1 : f1 x₂ y ≤ f1 x₁ y := by
    rw [f1_eq (by linarith), f1_eq (by linarith)]
    linarith [hmono0 hmem₂ hmem₁ hle]
  have hf2 : f2 etaA x₂ y ≤ f2 etaA x₁ y := by
    rw [f2_eq (by linarith), f2_eq (by linarith)]
    linarith [hmonoc hmem₂ hmem₁ hle]
  -- `f₂ ≤ f₁` for `x ≤ 3/4`
  have hf21 : x₁ < 3 / 4 → f2 etaA x₁ y ≤ f1 x₁ y := by
    intro hx
    unfold f2 f1
    rw [logb_exp_div]
    have : 1 / 5 ≤ (1 - x₁) / (2 - x₁) := by
      rw [le_div_iff₀ (by linarith)]; linarith
    have hl := log2_ub
    have : etaA ≤ 1 / (40 * Real.log 2) * ((1 - x₁) / (2 - x₁)) := by
      unfold etaA
      calc (1 : ℝ) / 100000 ≤ 1 / (40 * Real.log 2) * (1 / 5) := by
            rw [div_mul_div_comm, div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
        _ ≤ _ := mul_le_mul_of_nonneg_left this hc.1
    linarith
  unfold ff
  split_ifs with ha hb hb
  · exact hf1
  · linarith
  · exact hf2.trans (hf21 hb)
  · exact hf2

/-- [paper: Observation A.1 (a)] `g` is increasing in `x`. -/
theorem gg_mono {y x₁ x₂ : ℝ} (hy : 0 ≤ y) (h₁ : 0 ≤ x₁) (h₁₂ : x₁ ≤ x₂) :
    gg x₁ y ≤ gg x₂ y := by
  have hl53 : 0 ≤ Real.logb 2 (5 / 3) := Real.logb_nonneg (by norm_num) (by norm_num)
  unfold gg
  rcases eq_or_lt_of_le hy with rfl | hy
  · simp only [zero_mul, add_zero]; nlinarith
  have : Real.logb 2 (2 * (x₁ + y) / (5 * y)) ≤ Real.logb 2 (2 * (x₂ + y) / (5 * y)) :=
    Real.logb_le_logb_of_le (by norm_num) (by positivity) (by gcongr)
  nlinarith

end ExponentialRamsey
