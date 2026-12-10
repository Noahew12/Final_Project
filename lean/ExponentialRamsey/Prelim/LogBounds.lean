/-
# Certified bounds for the logarithms of small primes

Used in the numerical verification of Lemma 12.3 (Appendix A). All bounds come from the series
`log(1 - x) = -∑ x^{i+1}/(i+1)` with Mathlib's error estimate, and Mathlib's bounds on `log 2`.
-/
import Mathlib

namespace ExponentialRamsey

open Real Finset

theorem log_one_sub_bound {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (n : ℕ) :
    |(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + Real.log (1 - x)| ≤ x ^ (n + 1) / (1 - x) := by
  have h := Real.abs_log_sub_add_sum_range_le (show |x| < 1 by rw [abs_of_nonneg hx0]; exact hx1) n
  rwa [abs_of_nonneg hx0] at h

theorem log2_lb : 0.6931471803 < Real.log 2 := Real.log_two_gt_d9
theorem log2_ub : Real.log 2 < 0.6931471808 := Real.log_two_lt_d9

/-- `log 3 = 2 log 2 + log(1 - 1/4)`. -/
theorem log3_bounds : 1.09861228 < Real.log 3 ∧ Real.log 3 < 1.0986123 := by
  have h3 : Real.log 3 = 2 * Real.log 2 + Real.log (1 - 1 / 4) := by
    rw [show (3 : ℝ) = 2 ^ 2 * (1 - 1 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 4) (by norm_num) (by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  norm_num at *
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 5 = 2 log 2 - log(1 - 1/5)`. -/
theorem log5_bounds : 1.6094379 < Real.log 5 ∧ Real.log 5 < 1.60943792 := by
  have h5 : Real.log 5 = 2 * Real.log 2 - Real.log (1 - 1 / 5) := by
    rw [show (1 : ℝ) - 1 / 5 = 2 ^ 2 / 5 by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 5) (by norm_num) (by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  norm_num at *
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 7 = 3 log 2 + log(1 - 1/8)`. -/
theorem log7_bounds : 1.94591013 < Real.log 7 ∧ Real.log 7 < 1.94591017 := by
  have h7 : Real.log 7 = 3 * Real.log 2 + Real.log (1 - 1 / 8) := by
    rw [show (7 : ℝ) = 2 ^ 3 * (1 - 1 / 8) by norm_num, Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 8) (by norm_num) (by norm_num) 12
  norm_num [Finset.sum_range_succ] at h
  norm_num at *
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 11 = 2 log 2 + log 3 + log(1 - 1/12)`. -/
theorem log11_bounds : 2.39789525 < Real.log 11 ∧ Real.log 11 < 2.3978953 := by
  have h11 : Real.log 11 = 2 * Real.log 2 + Real.log 3 + Real.log (1 - 1 / 12) := by
    rw [show (11 : ℝ) = 2 ^ 2 * 3 * (1 - 1 / 12) by norm_num,
      Real.log_mul (by norm_num) (by norm_num), Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 12) (by norm_num) (by norm_num) 10
  norm_num [Finset.sum_range_succ] at h
  norm_num at *
  rw [abs_le] at h
  have := log2_lb; have := log2_ub; have := log3_bounds
  constructor <;> linarith [h.1, h.2]

/-- `log 13 = 2 log 2 + log 3 - log(1 - 1/13)`. -/
theorem log13_bounds : 2.56494933 < Real.log 13 ∧ Real.log 13 < 2.56494938 := by
  have h13 : Real.log 13 = 2 * Real.log 2 + Real.log 3 - Real.log (1 - 1 / 13) := by
    rw [show (1 : ℝ) - 1 / 13 = 2 ^ 2 * 3 / 13 by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 13) (by norm_num) (by norm_num) 10
  norm_num [Finset.sum_range_succ] at h
  norm_num at *
  rw [abs_le] at h
  have := log2_lb; have := log2_ub; have := log3_bounds
  constructor <;> linarith [h.1, h.2]

end ExponentialRamsey
