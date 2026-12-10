/-
# The error terms are `2^{o(k)}`

* `errX_ge`:   `errX k ≥ e^{-ηk}` for large `k`;
* `err85_le`:  `err85 k ≤ ηk` for large `k`;
* `ramsey34_le`: `R(k, ℓ^{3/4}) ≤ e^{ηk}` for large `k` and all `ℓ ≤ k`;
* `pow_sub_eps_ge`: `(p - 2ε^{1/2})^n ≥ p^n e^{-ηk}` for `n ≤ 2k` and `p ≥ µ₀`.
-/
import ExponentialRamsey.Book.Final
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Real Filter Topology

/-- `c k^r ≤ η k` for large `k`, when `r < 1`. -/
theorem eventually_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r ≤ η * k := by
  filter_upwards [eventually_ge_rpow (r := 1 - r) (c := c / η) (by linarith),
    eventually_ge_atTop 1] with k hk hk1
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have e : (k : ℝ) = (k : ℝ) ^ r * (k : ℝ) ^ (1 - r) := by
    rw [← Real.rpow_add hk0]; norm_num
  have h1 : c ≤ η * (k : ℝ) ^ (1 - r) := by rwa [div_le_iff₀ hη, mul_comm] at hk
  calc c * (k : ℝ) ^ r ≤ η * (k : ℝ) ^ (1 - r) * (k : ℝ) ^ r :=
        mul_le_mul_of_nonneg_right h1 (by positivity)
    _ = η * k := by
        rw [mul_assoc, ← Real.rpow_add hk0, show (1 - r) + r = (1 : ℝ) by ring, Real.rpow_one]

/-- `log k · c k^r ≤ η k` for large `k`, when `r < 1`. -/
theorem eventually_log_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r * Real.log k ≤ η * k := by
  have hs : 0 < (1 - r) / 2 := by linarith
  filter_upwards [eventually_log_le_rpow (r := (1 - r) / 2) (c := 1) hs one_pos,
    eventually_rpow_le (r := r + (1 - r) / 2) (by linarith) (|c|) hη,
    eventually_ge_atTop 1] with k hlog hk hk1
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hlog0 : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  calc c * (k : ℝ) ^ r * Real.log k ≤ |c| * (k : ℝ) ^ r * Real.log k := by
        apply mul_le_mul_of_nonneg_right _ hlog0
        exact mul_le_mul_of_nonneg_right (le_abs_self c) (by positivity)
    _ ≤ |c| * (k : ℝ) ^ r * (1 * (k : ℝ) ^ ((1 - r) / 2)) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)
    _ = |c| * (k : ℝ) ^ (r + (1 - r) / 2) := by
        rw [Real.rpow_add hk0]; ring
    _ ≤ η * k := hk

/-- `e^{-2x} ≤ 1 - x` for `0 ≤ x ≤ 1/2` (restated). -/
theorem exp_neg_two_mul_le' {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-(2 * x)) ≤ 1 - x := by
  have := exp_neg_two_mul_le h0 h1; rwa [neg_mul] at this

theorem errX_ge {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, exp (-(η * k)) ≤ errX k := by
  have hη6 : 0 < η / 6 := by linarith
  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
    eventually_rpow_le (r := 3 / 4) (by norm_num) (Real.log 2 + 2) hη6,
    eventually_log_rpow_le (r := 15 / 16) (by norm_num) 20 hη6,
    eventually_log_rpow_le (r := 3 / 4) (by norm_num) 2 hη6,
    eventually_rpow_le (r := 15 / 16) (by norm_num) 12 hη6,
    eventually_log_rpow_le (r := 0) (by norm_num) 2 hη6,
    eventually_rpow_le (r := 0) (by norm_num) 2 hη6] with k hk2 hu h1 h2 h3 h4 h5 h6
  have hk1 : 1 ≤ k := by omega
  have hk : (2 : ℝ) ≤ k := by exact_mod_cast hk2
  have hk0 : (0 : ℝ) < k := by linarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by linarith)
  have hupos := uu_pos hk1
  set u := uu k
  have hε14 : eps k ^ (1 / 4 : ℝ) = u := eps_quarter_eq hk1
  have hu_def : u = (k : ℝ) ^ (-(1 / 16 : ℝ)) := rfl
  have huk : u * k = (k : ℝ) ^ (15 / 16 : ℝ) := by
    rw [hu_def, ← Real.rpow_add_one hk0.ne']; norm_num
  unfold errX
  rw [hε14]
  -- lower bounds for each factor
  have f1 : exp (-2) ≤ (1 - 1 / (k : ℝ)) ^ k := by
    have h := exp_neg_two_mul_le' (x := 1 / (k : ℝ)) (by positivity)
      (by rw [div_le_iff₀ hk0]; linarith)
    calc exp (-2) = exp (-(2 * (1 / (k : ℝ)))) ^ k := by
          rw [← Real.exp_nat_mul]; congr 1; field_simp
      _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h k
  have f2 : exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) = (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) := by
    rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2) (-(k : ℝ) ^ (3 / 4 : ℝ))]
    congr 1; ring
  have f3 : ∀ x : ℝ, ((k : ℝ) ^ 2) ^ (-x) = exp (-(2 * x * Real.log k)) := by
    intro x
    rw [Real.rpow_def_of_pos (pow_pos hk0 2), Real.log_pow]; ring_nf
  have f4 : exp (-(4 * u * (2 * k + 1))) ≤ (1 - 2 * u) ^ (2 * k + 1) := by
    have h := exp_neg_two_mul_le' (x := 2 * u) (by positivity) (by linarith)
    calc exp (-(4 * u * (2 * k + 1))) = exp (-(2 * (2 * u))) ^ (2 * k + 1) := by
          rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
      _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h _
  rw [f3, f3, ← f2]
  have hpos : 0 < exp (-2) := exp_pos _
  -- the combined exponent
  have e1 : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have e2 : 7 * u * k = 7 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have e3 : 4 * u * (2 * k + 1) ≤ 12 * (k : ℝ) ^ (15 / 16 : ℝ) := by
    have : u ≤ u * k := le_mul_of_one_le_right hupos.le (by linarith)
    have : 4 * u * (2 * k + 1) = 8 * (u * k) + 4 * u := by ring
    rw [this, huk]; nlinarith
  simp only [Real.rpow_zero, mul_one] at h5 h6
  have hE : 2 + (k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2 + 2 * (3 * u * k) * Real.log k +
      4 * u * (2 * k + 1) + 2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k ≤ η * k := by
    rw [e1, e2]
    have hl2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
    have h34 : 0 ≤ (k : ℝ) ^ (3 / 4 : ℝ) := by positivity
    nlinarith
  have hA : exp (-(η * k)) ≤ exp (-2) * exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) *
      exp (-(2 * (3 * u * k) * Real.log k)) * exp (-(4 * u * (2 * k + 1))) *
        exp (-(2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k)) := by
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.2; linarith
  refine hA.trans ?_
  have hb : 0 ≤ 1 - 2 * u := by linarith
  have hB1 : 0 ≤ (1 - 1 / (k : ℝ)) ^ k := pow_nonneg (by
    rw [sub_nonneg, div_le_one hk0]; linarith) _
  set E2 := exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2))
  set E3 := exp (-(2 * (3 * u * k) * Real.log k))
  set E5 := exp (-(2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k))
  have hE2 : 0 ≤ E2 := (exp_pos _).le
  have hE3 : 0 ≤ E3 := (exp_pos _).le
  have hE5 : 0 ≤ E5 := (exp_pos _).le
  have h' : exp (-2) * E2 * E3 ≤ (1 - 1 / (k : ℝ)) ^ k * E2 * E3 :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right f1 hE2) hE3
  have h'' : exp (-2) * E2 * E3 * exp (-(4 * u * (2 * k + 1))) ≤
      (1 - 1 / (k : ℝ)) ^ k * E2 * E3 * (1 - 2 * u) ^ (2 * k + 1) :=
    mul_le_mul h' f4 (exp_pos _).le (mul_nonneg (mul_nonneg hB1 hE2) hE3)
  exact mul_le_mul_of_nonneg_right h'' hE5

theorem err85_le {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ η * k := by
  have hη5 : 0 < η / 5 := by linarith
  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
    eventually_rpow_le (r := 7 / 8) (by norm_num) 16 hη5,
    eventually_log_rpow_le (r := 1 / 4) (by norm_num) 4 hη5,
    eventually_rpow_le (r := 0) (by norm_num) 4 hη5,
    eventually_rpow_le (r := 15 / 16) (by norm_num) 3 hη5] with k hk2 hu h1 h2 h3 h4
  have hk1 : 1 ≤ k := by omega
  have hk0 : (0 : ℝ) < k := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
    linarith
  have hupos := uu_pos hk1
  have hε := ExponentialRamsey.eps_pos hk1
  set u := uu k
  have hs : eps k ^ (1 / 2 : ℝ) = u ^ 2 := eps_half_eq hk1
  have he : eps k = u ^ 4 := eps_eq_uu hk1
  have hq : eps k ^ (1 / 4 : ℝ) = u := eps_quarter_eq hk1
  have hu_def : u = (k : ℝ) ^ (-(1 / 16 : ℝ)) := rfl
  -- `u² k = k^{7/8}`, `u k = k^{15/16}`, `1/ε = k^{1/4}`
  have hu2k : u ^ 2 * k = (k : ℝ) ^ (7 / 8 : ℝ) := by
    rw [hu_def, ← Real.rpow_natCast, ← Real.rpow_mul hk0.le, ← Real.rpow_add_one hk0.ne']; norm_num
  have huk : u * k = (k : ℝ) ^ (15 / 16 : ℝ) := by
    rw [hu_def, ← Real.rpow_add_one hk0.ne']; norm_num
  have hεinv : 1 / eps k = (k : ℝ) ^ (1 / 4 : ℝ) := by
    rw [eps, one_div, ← Real.rpow_neg hk0.le, neg_neg]
  unfold Context.err85 Context.errZ
  rw [hs, hq]
  have hu1 : u ^ 2 ≤ 1 / 2 := by nlinarith
  have hden : 1 / 2 ≤ 1 - u ^ 2 := by linarith
  have hden0 : 0 < 1 - u ^ 2 := by linarith
  -- `(1+ε)²/(1 - u²) - 1 ≤ 8 u²`
  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    set v := u ^ 2 with hv
    have hv0 : 0 < v := by positivity
    have hv1 : v ≤ 1 / 256 := by
      rw [hv]; have := pow_le_pow_left₀ hupos.le hu 2; linarith [show ((1 : ℝ) / 16) ^ 2 = 1 / 256 by norm_num]
    have h4 : u ^ 4 = v ^ 2 := by rw [hv]; ring
    rw [h4]
    have : 10 * v ^ 2 + v ^ 4 ≤ 7 * v := by nlinarith [pow_pos hv0 2, pow_pos hv0 3, pow_pos hv0 4]
    nlinarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  have h2' : 2 * Real.log k / eps k = 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k := by
    rw [div_eq_mul_one_div (2 * Real.log k), hεinv]; ring
  rw [h2']
  have hfrac : (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2) /
      (1 - u ^ 2) ≤ 2 * (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2) := by
    rw [div_le_iff₀ hden0]
    have : 0 ≤ 2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2 := by positivity
    nlinarith
  have hk8 : (k : ℝ) * ((1 + eps k) ^ 2 / (1 - u ^ 2) - 1) ≤ 8 * (k : ℝ) ^ (7 / 8 : ℝ) := by
    rw [← hu2k]
    have := mul_le_mul_of_nonneg_left hrat hk0.le
    linarith
  simp only [Real.rpow_zero, mul_one] at h3
  have : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  linarith

theorem err85_le_explicit :
    ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ 20 * (k : ℝ) ^ (15 / 16 : ℝ) * (1 + Real.log k) := by
  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num)] with k hk2 hu
  have hk1 : 1 ≤ k := by omega
  have hk0 : (0 : ℝ) < k := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
    linarith
  have hupos := uu_pos hk1
  have hε := ExponentialRamsey.eps_pos hk1
  set u := uu k
  have hs : eps k ^ (1 / 2 : ℝ) = u ^ 2 := eps_half_eq hk1
  have he : eps k = u ^ 4 := eps_eq_uu hk1
  have hq : eps k ^ (1 / 4 : ℝ) = u := eps_quarter_eq hk1
  have hu_def : u = (k : ℝ) ^ (-(1 / 16 : ℝ)) := rfl
  -- `u² k = k^{7/8}`, `u k = k^{15/16}`, `1/ε = k^{1/4}`
  have hu2k : u ^ 2 * k = (k : ℝ) ^ (7 / 8 : ℝ) := by
    rw [hu_def, ← Real.rpow_natCast, ← Real.rpow_mul hk0.le, ← Real.rpow_add_one hk0.ne']; norm_num
  have huk : u * k = (k : ℝ) ^ (15 / 16 : ℝ) := by
    rw [hu_def, ← Real.rpow_add_one hk0.ne']; norm_num
  have hεinv : 1 / eps k = (k : ℝ) ^ (1 / 4 : ℝ) := by
    rw [eps, one_div, ← Real.rpow_neg hk0.le, neg_neg]
  unfold Context.err85 Context.errZ
  rw [hs, hq]
  have hu1 : u ^ 2 ≤ 1 / 2 := by nlinarith
  have hden : 1 / 2 ≤ 1 - u ^ 2 := by linarith
  have hden0 : 0 < 1 - u ^ 2 := by linarith
  -- `(1+ε)²/(1 - u²) - 1 ≤ 8 u²`
  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    set v := u ^ 2 with hv
    have hv0 : 0 < v := by positivity
    have hv1 : v ≤ 1 / 256 := by
      rw [hv]; have := pow_le_pow_left₀ hupos.le hu 2; linarith [show ((1 : ℝ) / 16) ^ 2 = 1 / 256 by norm_num]
    have h4 : u ^ 4 = v ^ 2 := by rw [hv]; ring
    rw [h4]
    have : 10 * v ^ 2 + v ^ 4 ≤ 7 * v := by nlinarith [pow_pos hv0 2, pow_pos hv0 3, pow_pos hv0 4]
    nlinarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  have h2' : 2 * Real.log k / eps k = 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k := by
    rw [div_eq_mul_one_div (2 * Real.log k), hεinv]; ring
  rw [h2']
  have hfrac : (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2) /
      (1 - u ^ 2) ≤ 2 * (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2) := by
    rw [div_le_iff₀ hden0]
    have : 0 ≤ 2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k + 2 := by positivity
    nlinarith
  have hk8 : (k : ℝ) * ((1 + eps k) ^ 2 / (1 - u ^ 2) - 1) ≤ 8 * (k : ℝ) ^ (7 / 8 : ℝ) := by
    rw [← hu2k]
    have := mul_le_mul_of_nonneg_left hrat hk0.le
    linarith
  have : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have hk1' : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have p1 : (k : ℝ) ^ (7 / 8 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hk1' (by norm_num)
  have p2 : (k : ℝ) ^ (1 / 4 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hk1' (by norm_num)
  have p3 : (1 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) := Real.one_le_rpow hk1' (by norm_num)
  have p4 : (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k ≤ (k : ℝ) ^ (15 / 16 : ℝ) * Real.log k :=
    mul_le_mul_of_nonneg_right p2 hlog
  have p5 : 0 ≤ (k : ℝ) ^ (15 / 16 : ℝ) * Real.log k := by positivity
  nlinarith


theorem err85_nonneg : ∀ᶠ k : ℕ in atTop, 0 ≤ Context.err85 k := by
  filter_upwards [eventually_ge_atTop 1, eventually_uu_le (1 / 16) (by norm_num)] with k hk1 hu
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hupos := uu_pos hk1
  have hε := ExponentialRamsey.eps_pos hk1
  unfold Context.err85 Context.errZ
  rw [eps_half_eq hk1, eps_quarter_eq hk1]
  have hden : 0 < 1 - uu k ^ 2 := by nlinarith
  have hrat : 0 ≤ (1 + eps k) ^ 2 / (1 - uu k ^ 2) - 1 := by
    rw [sub_nonneg, le_div_iff₀ hden, one_mul]; nlinarith [pow_pos hupos 2]
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  have : 0 ≤ (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) / (1 - uu k ^ 2) := by
    positivity
  positivity

/-- `err85 k · (4 log k + 2) ≤ ηk` for large `k`. -/
theorem err85_mul_log_le {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, Context.err85 k * (4 * Real.log k + 2) ≤ η * k := by
  filter_upwards [err85_le_explicit, eventually_ge_atTop 3,
    eventually_log_le_rpow (r := 1 / 64) (c := 1) (by norm_num) one_pos,
    eventually_rpow_le (r := 15 / 16 + 1 / 32) (by norm_num) 320 hη] with k hE hk3 hlog hk
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast (show 1 ≤ k by omega)
  have hk0 : (0 : ℝ) < k := by linarith
  have hl0 : 0 ≤ Real.log k := Real.log_nonneg hk1
  have hl1 : 1 ≤ Real.log k := by
    rw [Real.le_log_iff_exp_le hk0]
    have := Real.exp_one_lt_d9
    have : (3 : ℝ) ≤ k := by exact_mod_cast hk3
    linarith
  -- `(1 + log k)(4 log k + 2) ≤ 16 (log k)² ≤ 16 k^{1/32}`
  have h1 : (1 + Real.log k) * (4 * Real.log k + 2) ≤ 16 * (k : ℝ) ^ (1 / 32 : ℝ) := by
    have hsq : Real.log k ^ 2 ≤ (k : ℝ) ^ (1 / 32 : ℝ) := by
      have h := pow_le_pow_left₀ hl0 (show Real.log k ≤ (k : ℝ) ^ (1 / 64 : ℝ) by linarith) 2
      calc Real.log k ^ 2 ≤ ((k : ℝ) ^ (1 / 64 : ℝ)) ^ 2 := h
        _ = (k : ℝ) ^ (1 / 32 : ℝ) := by
            rw [← Real.rpow_natCast, ← Real.rpow_mul hk0.le]; norm_num
    nlinarith
  calc Context.err85 k * (4 * Real.log k + 2) ≤ 20 * (k : ℝ) ^ (15 / 16 : ℝ) * (1 + Real.log k) *
        (4 * Real.log k + 2) := mul_le_mul_of_nonneg_right hE (by positivity)
    _ = 20 * (k : ℝ) ^ (15 / 16 : ℝ) * ((1 + Real.log k) * (4 * Real.log k + 2)) := by ring
    _ ≤ 20 * (k : ℝ) ^ (15 / 16 : ℝ) * (16 * (k : ℝ) ^ (1 / 32 : ℝ)) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
    _ = 320 * (k : ℝ) ^ (15 / 16 + 1 / 32 : ℝ) := by
        rw [Real.rpow_add hk0]; ring
    _ ≤ η * k := hk

theorem ramsey34_le {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ ≤ k, (ramsey k (ell34 ℓ) : ℝ) ≤ exp (η * k) := by
  filter_upwards [eventually_ge_atTop 2,
    eventually_log_rpow_le (r := 3 / 4) (by norm_num) 4 hη,
    eventually_log_rpow_le (r := 0) (by norm_num) 4 hη] with k hk2 h1 h2
  intro ℓ hℓk
  have hk : (2 : ℝ) ≤ k := by exact_mod_cast hk2
  have hk0 : (0 : ℝ) < k := by linarith
  have hmon : ramsey k (ell34 ℓ) ≤ ramsey k (ell34 k) :=
    ramsey_mono_right (Nat.ceil_mono (Real.rpow_le_rpow (Nat.cast_nonneg _)
      (by exact_mod_cast hℓk) (by norm_num)))
  have hle : ell34 k ≤ k := ell_rpow_le_k le_rfl (by norm_num) (by norm_num)
  have hup := ramsey_le_two_k_pow hle
  have hc : (ell34 k : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) + 1 :=
    (Nat.ceil_lt_add_one (by positivity)).le
  calc (ramsey k (ell34 ℓ) : ℝ) ≤ ramsey k (ell34 k) := by exact_mod_cast hmon
    _ ≤ (2 * k : ℝ) ^ ell34 k := hup
    _ = exp (ell34 k * Real.log (2 * k)) := by
        rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by positivity)]; ring_nf
    _ ≤ exp (η * k) := by
        apply Real.exp_le_exp.2
        have hl2 : Real.log (2 * k) ≤ 2 * Real.log k := by
          rw [Real.log_mul (by norm_num) hk0.ne']
          have := Real.log_le_log (by norm_num) hk; linarith
        have hlog : 0 ≤ Real.log (2 * k) := Real.log_nonneg (by linarith)
        simp only [Real.rpow_zero, mul_one] at h2
        have := mul_le_mul hc hl2 hlog (by positivity)
        nlinarith

theorem pow_sub_eps_ge {μ₀ η : ℝ} (hμ₀ : 0 < μ₀) (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ p : ℝ, μ₀ ≤ p → p ≤ 1 → ∀ n : ℕ, n ≤ 2 * k →
      p ^ n * exp (-(η * k)) ≤ (p - 2 * eps k ^ (1 / 2 : ℝ)) ^ n := by
  have hδ : 0 < min (1 / 16) (Real.sqrt (μ₀ / 8)) := lt_min (by norm_num) (by positivity)
  filter_upwards [eventually_ge_atTop 1, eventually_uu_le _ hδ,
    eventually_rpow_le (r := 7 / 8) (by norm_num) (16 / μ₀) hη] with k hk1 hu h1
  intro p hp hp1 n hn
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hupos := uu_pos hk1
  set u := uu k
  have hs : eps k ^ (1 / 2 : ℝ) = u ^ 2 := eps_half_eq hk1
  rw [hs]
  have hp0 : 0 < p := hμ₀.trans_le hp
  have hu2 : u ^ 2 ≤ μ₀ / 8 := by
    have h := hu.trans (min_le_right _ _)
    have : u ^ 2 ≤ (Real.sqrt (μ₀ / 8)) ^ 2 := pow_le_pow_left₀ hupos.le h 2
    rwa [Real.sq_sqrt (by positivity)] at this
  -- `p - 2u² = p (1 - x)` with `x = 2u²/p ≤ 1/4`
  set x := 2 * u ^ 2 / p
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x ≤ 1 / 2 := by
    rw [div_le_iff₀ hp0]; nlinarith
  have hpx : p - 2 * u ^ 2 = p * (1 - x) := by simp only [x]; field_simp
  rw [hpx, mul_pow]
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg hp0.le n)
  have h2 := exp_neg_two_mul_le' hx0 hx1
  calc exp (-(η * k)) ≤ exp (-(2 * x)) ^ n := by
        rw [← Real.exp_nat_mul]
        apply Real.exp_le_exp.2
        -- `n · 2x ≤ 2k · 4u²/µ₀ ≤ 16 k^{7/8}/µ₀ ≤ ηk`
        have hu2k : u ^ 2 * k = (k : ℝ) ^ (7 / 8 : ℝ) := by
          simp only [u, uu]
          rw [← Real.rpow_natCast, ← Real.rpow_mul hk0.le, ← Real.rpow_add_one hk0.ne']; norm_num
        have hxμ : x ≤ 2 * u ^ 2 / μ₀ := div_le_div_of_nonneg_left (by positivity) hμ₀ hp
        have hnR : (n : ℝ) ≤ 2 * k := by exact_mod_cast hn
        have : (n : ℝ) * (2 * x) ≤ 2 * k * (2 * (2 * u ^ 2 / μ₀)) :=
          mul_le_mul hnR (by linarith) (by positivity) (by positivity)
        have e : 2 * (k : ℝ) * (2 * (2 * u ^ 2 / μ₀)) = 8 / μ₀ * (u ^ 2 * k) := by ring
        rw [e, hu2k] at this
        have : 8 / μ₀ * (k : ℝ) ^ (7 / 8 : ℝ) ≤ 16 / μ₀ * (k : ℝ) ^ (7 / 8 : ℝ) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact div_le_div_of_nonneg_right (by norm_num) hμ₀.le
        linarith
    _ ≤ (1 - x) ^ n := pow_le_pow_left₀ (exp_pos _).le h2 n

end ExponentialRamsey
