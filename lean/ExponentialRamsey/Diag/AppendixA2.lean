/-
# Appendix A (continued): Claims A.2–A.4 and Lemma 12.3

On the line `x = 3y/5 + 0.5454` (equivalently `y = 5x/3 - 0.909`):
* `claim_A2`: `g(x(y), y) ≤ 2 - 2^{-11}` for `0 ≤ y ≤ 3/4`;
* `claim_A3`: `f₁(x, y(x)) ≤ 2 - 2^{-11}` for `0.5454 ≤ x ≤ 3/4`;
* `claim_A4`: `f₂(x, y(x)) ≤ 2 - 2^{-11}` for `3/4 ≤ x ≤ 0.9954` (in six pieces);
* `lemma_12_3`: [paper: Lemma 12.3].
-/
import ExponentialRamsey.Diag.AppendixA

namespace ExponentialRamsey

open Real Set

/-! ### Upper bounds for the logarithms that occur -/

theorem log_6_5_le : Real.log (6 / 5) ≤ 0.18232159 := by
  rw [show (6 / 5 : ℝ) = 2 * 3 / 5 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2, log5_bounds.1]
theorem log_6_le : Real.log 6 ≤ 1.79175949 := by
  rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2]
theorem log_13_11_le : Real.log (13 / 11) ≤ 0.16705413 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log11_bounds.1]
theorem log_13_2_le : Real.log (13 / 2) ≤ 1.8718022 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log2_lb]
theorem log_7_6_le : Real.log (7 / 6) ≤ 0.15415071 := by
  rw [show (7 / 6 : ℝ) = 7 / (2 * 3) by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log7_bounds.2, log2_lb, log3_bounds.1]
theorem log_7_le : Real.log 7 ≤ 1.94591017 := log7_bounds.2.le
theorem log_9_8_le : Real.log (9 / 8) ≤ 0.11778306 := by
  rw [show (9 / 8 : ℝ) = 3 ^ 2 / 2 ^ 3 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow, Real.log_pow]
  push_cast; linarith [log3_bounds.2, log2_lb]
theorem log_9_le : Real.log 9 ≤ 2.1972246 := by
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.log_pow]; push_cast; linarith [log3_bounds.2]
theorem log_11_10_le : Real.log (11 / 10) ≤ 0.09531022 := by
  rw [show (11 / 10 : ℝ) = 11 / (2 * 5) by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log11_bounds.2, log2_lb, log5_bounds.1]
theorem log_11_le : Real.log 11 ≤ 2.3978953 := log11_bounds.2.le
theorem log_5_4_le : Real.log (5 / 4) ≤ 0.22314356 := by
  rw [show (5 / 4 : ℝ) = 5 / 2 ^ 2 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow]
  push_cast; linarith [log5_bounds.2, log2_lb]
theorem log_5_le : Real.log 5 ≤ 1.60943792 := log5_bounds.2.le
theorem log_5_2_le : Real.log (5 / 2) ≤ 0.9162907397 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log5_bounds.2, log2_lb]
theorem log_5_3_le : Real.log (5 / 3) ≤ 0.51082564 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log5_bounds.2, log3_bounds.1]
theorem log_8_7_le : Real.log (8 / 7) ≤ 0.1335314124 := by
  rw [show (8 / 7 : ℝ) = 2 ^ 3 / 7 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow]
  push_cast; linarith [log2_ub, log7_bounds.1]

/-- An affine function of `z` that is `≤ 0` at the endpoints is `≤ 0` in between. -/
theorem affine_nonpos (E : ℝ → ℝ) (hE : ∀ z, E z = E 0 + (E 1 - E 0) * z) {x₁ x₂ x : ℝ}
    (h₁ : E x₁ ≤ 0) (h₂ : E x₂ ≤ 0) (hx₁ : x₁ ≤ x) (hx₂ : x ≤ x₂) : E x ≤ 0 := by
  rw [hE] at h₁ h₂ ⊢
  exact affine_le h₁ h₂ hx₁ hx₂

/-! ### Claim A.4 -/

/-- The bound on one piece `[x₁, x₂]` of the line, using the tangent at `a₀` and a chord. -/
theorem f2_piece {x₁ x₂ a₀ La Lu x : ℝ} (hx₁ : 1 / 2 ≤ x₁) (hxx₁ : x₁ ≤ x) (hxx₂ : x ≤ x₂)
    (hx₂ : x₂ < 1) (ha₀ : 1 < a₀) (hLa : Real.log a₀ ≤ La) (hLu : Real.log (a₀ / (a₀ - 1)) ≤ Lu)
    (h₁ : (8 / 3 * x₁ - 909 / 1000 + 1 / 100000 - (2 - 1 / 2048)) * 0.6931471803 + La +
      (2 - x₁) / a₀ - 1 + (1 - x₁) * Lu + (2 - x₁) * (a₀ - 1) / a₀ - (1 - x₁) - 1 / 40 +
      1 / 40 * (1 / (2 - x₂) + 1 / (2 - x₁) - (2 - x₁) / ((2 - x₂) * (2 - x₁))) ≤ 0)
    (h₂ : (8 / 3 * x₂ - 909 / 1000 + 1 / 100000 - (2 - 1 / 2048)) * 0.6931471803 + La +
      (2 - x₂) / a₀ - 1 + (1 - x₂) * Lu + (2 - x₂) * (a₀ - 1) / a₀ - (1 - x₂) - 1 / 40 +
      1 / 40 * (1 / (2 - x₂) + 1 / (2 - x₁) - (2 - x₂) / ((2 - x₂) * (2 - x₁))) ≤ 0) :
    f2 etaA x (5 / 3 * x - 909 / 1000) ≤ 2 - 1 / 2048 := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2b := log2_lb
  set a := 2 - x with ha
  have ha1 : 1 ≤ a := by linarith
  -- `f₂ log 2 = (x + y) log 2 + φ(a) - (1/40)(1 - 1/a) + η log 2`
  have hf : f2 etaA x (5 / 3 * x - 909 / 1000) * Real.log 2 =
      (8 / 3 * x - 909 / 1000 + etaA) * Real.log 2 + phiA a - 1 / 40 + 1 / 40 * (1 / a) := by
    have h2x : (2 : ℝ) - x ≠ 0 := by linarith
    unfold f2
    rw [mul_h2_inv ha1, logb_exp_div]
    have : (1 - x) / (2 - x) = 1 - 1 / a := by
      rw [ha, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq h2x]; ring
    rw [this]
    field_simp
    ring
  -- the tangent bound for `φ` and the chord bound for `1/a`
  have hφ := phiA_le ha1 ha₀
  have hu : a / (a₀ / (a₀ - 1)) = a * (a₀ - 1) / a₀ := by
    field_simp
  rw [hu] at hφ
  have hφ' : phiA a ≤ La + a / a₀ - 1 + (a - 1) * Lu + a * (a₀ - 1) / a₀ - (a - 1) := by
    have := mul_le_mul_of_nonneg_left hLu (show (0 : ℝ) ≤ a - 1 by linarith)
    linarith
  have hc := inv_le_chord (b := 2 - x₂) (b' := 2 - x₁) (t := a) (by linarith) (by linarith)
    (by linarith)
  -- the coefficient of `log 2` is negative
  have hcoef : 8 / 3 * x - 909 / 1000 + etaA - (2 - 1 / 2048) ≤ 0 := by
    unfold etaA; linarith
  have hlog : (8 / 3 * x - 909 / 1000 + etaA - (2 - 1 / 2048)) * Real.log 2 ≤
      (8 / 3 * x - 909 / 1000 + etaA - (2 - 1 / 2048)) * 0.6931471803 :=
    mul_le_mul_of_nonpos_left hl2b.le hcoef
  -- the affine function `E`
  set E : ℝ → ℝ := fun z => (8 / 3 * z - 909 / 1000 + 1 / 100000 - (2 - 1 / 2048)) * 0.6931471803 +
      La + (2 - z) / a₀ - 1 + (1 - z) * Lu + (2 - z) * (a₀ - 1) / a₀ - (1 - z) - 1 / 40 +
      1 / 40 * (1 / (2 - x₂) + 1 / (2 - x₁) - (2 - z) / ((2 - x₂) * (2 - x₁))) with hEdef
  have hEaff : ∀ z, E z = E 0 + (E 1 - E 0) * z := by
    intro z; simp only [hEdef]; ring
  have hEx := affine_nonpos E hEaff h₁ h₂ hxx₁ hxx₂
  -- conclude
  rw [← mul_le_mul_iff_of_pos_right hl2]
  rw [hf]
  have : (1 : ℝ) / 40 * (1 / a) ≤ 1 / 40 * (1 / (2 - x₂) + 1 / (2 - x₁) - a / ((2 - x₂) * (2 - x₁))) :=
    mul_le_mul_of_nonneg_left hc (by norm_num)
  simp only [hEdef] at hEx
  unfold etaA at hlog ⊢
  rw [ha] at hφ' this
  nlinarith

/-- [paper: Claim A.4] -/
theorem claim_A4 {x : ℝ} (hx₁ : 3 / 4 ≤ x) (hx₂ : x ≤ 0.9954) :
    f2 etaA x (5 / 3 * x - 909 / 1000) ≤ 2 - 1 / 2048 := by
  by_cases h1 : x ≤ 0.79
  · exact f2_piece (x₁ := 0.75) (x₂ := 0.79) (a₀ := 6 / 5) (by norm_num) (by linarith) h1
      (by norm_num) (by norm_num) log_6_5_le (by norm_num; exact log_6_le) (by norm_num)
      (by norm_num)
  by_cases h2 : x ≤ 0.81
  · exact f2_piece (x₁ := 0.79) (x₂ := 0.81) (a₀ := 6 / 5) (by norm_num) (by linarith) h2
      (by norm_num) (by norm_num) log_6_5_le (by norm_num; exact log_6_le) (by norm_num)
      (by norm_num)
  by_cases h3 : x ≤ 0.83
  · exact f2_piece (x₁ := 0.81) (x₂ := 0.83) (a₀ := 13 / 11) (by norm_num) (by linarith) h3
      (by norm_num) (by norm_num) log_13_11_le (by norm_num; exact log_13_2_le) (by norm_num)
      (by norm_num)
  by_cases h4 : x ≤ 0.86
  · exact f2_piece (x₁ := 0.83) (x₂ := 0.86) (a₀ := 7 / 6) (by norm_num) (by linarith) h4
      (by norm_num) (by norm_num) log_7_6_le (by norm_num; exact log_7_le) (by norm_num)
      (by norm_num)
  by_cases h5 : x ≤ 0.9
  · exact f2_piece (x₁ := 0.86) (x₂ := 0.9) (a₀ := 9 / 8) (by norm_num) (by linarith) h5
      (by norm_num) (by norm_num) log_9_8_le (by norm_num; exact log_9_le) (by norm_num)
      (by norm_num)
  · exact f2_piece (x₁ := 0.9) (x₂ := 0.9954) (a₀ := 11 / 10) (by norm_num) (by linarith) hx₂
      (by norm_num) (by norm_num) log_11_10_le (by norm_num; exact log_11_le) (by norm_num)
      (by norm_num)

/-! ### Claim A.3 -/

/-- [paper: Claim A.3] -/
theorem claim_A3 {x : ℝ} (hx₁ : 0.5454 ≤ x) (hx₂ : x ≤ 3 / 4) :
    f1 x (5 / 3 * x - 909 / 1000) ≤ 2 - 1 / 2048 := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2b := log2_lb
  set a := 2 - x with ha
  have ha1 : 1 ≤ a := by linarith
  have hf : f1 x (5 / 3 * x - 909 / 1000) * Real.log 2 =
      (8 / 3 * x - 909 / 1000) * Real.log 2 + phiA a := by
    unfold f1
    rw [mul_h2_inv ha1]
    field_simp; ring
  have hφ := phiA_le ha1 (show (1 : ℝ) < 5 / 4 by norm_num)
  rw [show (5 / 4 : ℝ) / (5 / 4 - 1) = 5 by norm_num] at hφ
  have hφ' : phiA a ≤ 0.22314356 + a / (5 / 4) - 1 + (a - 1) * 1.60943792 + a / 5 - (a - 1) := by
    have := mul_le_mul_of_nonneg_left log_5_le (show (0 : ℝ) ≤ a - 1 by linarith)
    linarith [log_5_4_le]
  have hcoef : 8 / 3 * x - 909 / 1000 - (2 - 1 / 2048) ≤ 0 := by linarith
  have hlog : (8 / 3 * x - 909 / 1000 - (2 - 1 / 2048)) * Real.log 2 ≤
      (8 / 3 * x - 909 / 1000 - (2 - 1 / 2048)) * 0.6931471803 :=
    mul_le_mul_of_nonpos_left hl2b.le hcoef
  set E : ℝ → ℝ := fun z => (8 / 3 * z - 909 / 1000 - (2 - 1 / 2048)) * 0.6931471803 +
      0.22314356 + (2 - z) / (5 / 4) - 1 + (1 - z) * 1.60943792 + (2 - z) / 5 - (1 - z) with hEdef
  have hEaff : ∀ z, E z = E 0 + (E 1 - E 0) * z := by intro z; simp only [hEdef]; ring
  have hEx := affine_nonpos E hEaff (x₁ := 0.5454) (x₂ := 3 / 4) (by norm_num) (by norm_num)
    hx₁ hx₂
  rw [← mul_le_mul_iff_of_pos_right hl2, hf]
  simp only [hEdef] at hEx
  rw [ha] at hφ'
  nlinarith

/-! ### Claim A.2 -/

/-- [paper: Claim A.2] -/
theorem claim_A2 {y : ℝ} (hy₀ : 0 ≤ y) (hy₁ : y ≤ 3 / 4) :
    gg (3 / 5 * y + 0.5454) y ≤ 2 - 1 / 2048 := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2b := log2_lb
  set xl := 3 / 5 * y + 0.5454 with hxl
  -- `y log Q ≤ y log(8/7) + (7/20)(x + y) - y`, `Q = 2(x+y)/(5y)`
  have hQ : y * Real.log (2 * (xl + y) / (5 * y)) ≤
      y * Real.log (8 / 7) + 7 / 20 * (xl + y) - y := by
    rcases eq_or_lt_of_le hy₀ with rfl | hy
    · simp [hxl]; norm_num
    have hQ0 : 0 < 2 * (xl + y) / (5 * y) := by
      have : 0 < xl := by rw [hxl]; linarith
      positivity
    have h := log_le_tangent hQ0 (show (0 : ℝ) < 8 / 7 by norm_num)
    have := mul_le_mul_of_nonneg_left h hy.le
    have e : y * (Real.log (8 / 7) + 2 * (xl + y) / (5 * y) / (8 / 7) - 1) =
        y * Real.log (8 / 7) + 7 / 20 * (xl + y) - y := by field_simp; ring
    linarith
  have hg : gg xl y * Real.log 2 =
      Real.log (5 / 2) + xl * Real.log (5 / 3) + y * Real.log (2 * (xl + y) / (5 * y)) := by
    unfold gg Real.logb; field_simp
  rw [← mul_le_mul_iff_of_pos_right hl2, hg]
  have hxl0 : 0 ≤ xl := by rw [hxl]; linarith
  have h1 := log_5_2_le
  have h2 := mul_le_mul_of_nonneg_left log_5_3_le hxl0
  have h3 := mul_le_mul_of_nonneg_left log_8_7_le hy₀
  set E : ℝ → ℝ := fun z => 0.9162907397 + (3 / 5 * z + 0.5454) * 0.51082564 +
      z * 0.1335314124 + 7 / 20 * ((3 / 5 * z + 0.5454) + z) - z -
      (2 - 1 / 2048) * 0.6931471803 with hEdef
  have hEaff : ∀ z, E z = E 0 + (E 1 - E 0) * z := by intro z; simp only [hEdef]; ring
  have hEx := affine_nonpos E hEaff (x₁ := 0) (x₂ := 3 / 4) (by norm_num) (by norm_num) hy₀ hy₁
  simp only [hEdef] at hEx
  nlinarith

/-! ### Lemma 12.3 -/

/-- [paper: Lemma 12.3] `min(f(x, y), g(x, y)) ≤ 2 - 2^{-11}` on `[0, 1] × [0, 3/4]`. -/
theorem lemma_12_3 : Lemma_12_3 := by
  intro x y hx₀ hx₁ hy₀ hy₁
  set xl := 3 / 5 * y + 0.5454 with hxl
  by_cases hcase : x ≤ xl
  · -- `g(x, y) ≤ g(x(y), y)`
    exact (min_le_right _ _).trans ((gg_mono hy₀ hx₀ hcase).trans (claim_A2 hy₀ hy₁))
  · push Not at hcase
    have hxl1 : (1 : ℝ) / 2 ≤ xl := by rw [hxl]; linarith
    refine (min_le_left _ _).trans ((ff_antitone hxl1 hcase.le hx₁).trans ?_)
    have hy : y = 5 / 3 * xl - 909 / 1000 := by rw [hxl]; ring
    unfold ff
    split_ifs with h34
    · rw [hy]; exact claim_A3 (by rw [hxl]; linarith) h34.le
    · push Not at h34
      rw [hy]; exact claim_A4 h34 (by rw [hxl]; linarith)

end ExponentialRamsey
