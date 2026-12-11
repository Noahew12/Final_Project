/-
# Certified bounds for `log 17`, `log 19`, and logarithms of `19`-smooth rationals

Used by the generated numerical checks in `NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`.
-/
import ExponentialRamsey.NearDiag.AppendixBC1

namespace ExponentialRamsey

open Real

/-- `log 17 = 4 log 2 - log(1 - 1/17)`. -/
theorem log17_bounds : 2.83321334 < Real.log 17 ∧ Real.log 17 < 2.83321335 := by
  have e : Real.log 17 = 4 * Real.log 2 - Real.log (1 - 1 / 17) := by
    rw [show (1 : ℝ) - 1 / 17 = 2 ^ 4 / 17 by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_pow]; push_cast; ring
  have h := log_one_sub_bound (x := 1 / 17) (by norm_num) (by norm_num) 8
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  rw [e]
  constructor <;> nlinarith [h.1, h.2]

/-- `log 19 = 2 log 2 + log 5 + log(1 - 1/20)`. -/
theorem log19_bounds : 2.9444389 < Real.log 19 ∧ Real.log 19 < 2.944439 := by
  have e : Real.log 19 = 2 * Real.log 2 + Real.log 5 + Real.log (1 - 1 / 20) := by
    rw [show (1 : ℝ) - 1 / 20 = 19 / (2 ^ 2 * 5) by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; push_cast; ring
  have h := log_one_sub_bound (x := 1 / 20) (by norm_num) (by norm_num) 8
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub; obtain ⟨h5a, h5b⟩ := log5_bounds
  norm_num at e
  rw [e]
  constructor <;> nlinarith [h.1, h.2]

/-- Logarithms of `19`-smooth rationals. -/
theorem log_smooth8 (a b c d e f g h : ℤ) :
    Real.log ((2 : ℝ) ^ a * 3 ^ b * 5 ^ c * 7 ^ d * 11 ^ e * 13 ^ f * 17 ^ g * 19 ^ h) =
      a * Real.log 2 + b * Real.log 3 + c * Real.log 5 + d * Real.log 7 + e * Real.log 11 +
        f * Real.log 13 + g * Real.log 17 + h * Real.log 19 := by
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    log_smooth, Real.log_zpow, Real.log_zpow]

theorem xlog_le_of {s U : ℝ} (hs : 0 ≤ s) (h : Real.log s ≤ U) : xlog s ≤ s * U :=
  mul_le_mul_of_nonneg_left h hs

theorem neg_log_one_sub_le {z : ℝ} (h0 : 0 ≤ z) (h1 : z < 1) : -Real.log (1 - z) ≤ z / (1 - z) := by
  have := Real.one_sub_inv_le_log_of_pos (show 0 < 1 - z by linarith)
  have e : 1 - (1 - z)⁻¹ = -(z / (1 - z)) := by
    have : (1 : ℝ) - z ≠ 0 := by linarith
    field_simp; ring
  linarith

end ExponentialRamsey
