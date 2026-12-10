/-
# The parameters `ε`, `q_h`, `α_h` and the height `h(p)`

Basic properties of the quantities defined in (6) and (7), and Observation 5.7.
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Real

section Eps

variable {k : ℕ}

theorem eps_pos (hk : 1 ≤ k) : 0 < eps k :=
  Real.rpow_pos_of_pos (by exact_mod_cast hk) _

theorem eps_le_one (hk : 1 ≤ k) : eps k ≤ 1 :=
  Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast hk) (by norm_num)

theorem eps_nonneg : 0 ≤ eps k := Real.rpow_nonneg (Nat.cast_nonneg _) _

/-- `ε^{1/2} = k^{-1/8}`. -/
theorem eps_rpow_half : eps k ^ (1 / 2 : ℝ) = (k : ℝ) ^ (-(1 / 8 : ℝ)) := by
  rw [eps, ← Real.rpow_mul (Nat.cast_nonneg _)]; norm_num

/-- `ε^{-1/2} = k^{1/8}`. -/
theorem eps_rpow_neg_half : eps k ^ (-(1 / 2 : ℝ)) = (k : ℝ) ^ (1 / 8 : ℝ) := by
  rw [eps, ← Real.rpow_mul (Nat.cast_nonneg _)]; norm_num

theorem eps_rpow_neg_half_mul_rpow_half (hk : 1 ≤ k) :
    eps k ^ (-(1 / 2 : ℝ)) * eps k ^ (1 / 2 : ℝ) = 1 := by
  rw [← Real.rpow_add (eps_pos hk)]; norm_num

theorem eps_rpow_neg_half_mul_self (hk : 1 ≤ k) :
    eps k ^ (-(1 / 2 : ℝ)) * eps k = eps k ^ (1 / 2 : ℝ) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  rw [eps_rpow_neg_half, eps_rpow_half, eps, ← Real.rpow_add hk']; norm_num

end Eps

section Q

variable {k : ℕ} {p₀ : ℝ}

theorem qh_zero : qh k p₀ 0 = p₀ := by simp [qh]

theorem qh_succ_sub (h : ℕ) : qh k p₀ (h + 1) - qh k p₀ h = alpha k (h + 1) := by
  simp only [qh, alpha, Nat.add_sub_cancel, pow_succ]
  ring

theorem qh_sub_pred {h : ℕ} (hh : 1 ≤ h) : qh k p₀ h - qh k p₀ (h - 1) = alpha k h := by
  obtain ⟨h, rfl⟩ := Nat.exists_eq_add_of_le hh
  rw [add_comm, Nat.add_sub_cancel, qh_succ_sub]

theorem alpha_pos (hk : 1 ≤ k) (h : ℕ) : 0 < alpha k h := by
  have := eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  unfold alpha; positivity

theorem alpha_nonneg (h : ℕ) : 0 ≤ alpha k h := by
  have := eps_nonneg (k := k)
  unfold alpha; positivity

theorem alpha_one : alpha k 1 = eps k / k := by simp [alpha]

/-- `α_h = ε (q_{h-1} - q_0 + 1/k)`, used in Observation 5.7. -/
theorem alpha_eq {h : ℕ} (hh : 1 ≤ h) (hk : 1 ≤ k) :
    alpha k h = eps k * (qh k p₀ (h - 1) - p₀ + 1 / k) := by
  have hk' : (k : ℝ) ≠ 0 := by positivity
  simp only [alpha, qh]
  field_simp
  ring

theorem alpha_mono (hk : 1 ≤ k) {h h' : ℕ} (hhh : h ≤ h') : alpha k h ≤ alpha k h' := by
  unfold alpha
  have := eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  gcongr
  linarith

theorem alpha_le_alpha_succ (hk : 1 ≤ k) (h : ℕ) : alpha k h ≤ alpha k (h + 1) :=
  alpha_mono hk (Nat.le_succ h)

/-- `α_{h+j} = (1+ε)^j α_h` for `h ≥ 1`. -/
theorem alpha_add {h : ℕ} (hh : 1 ≤ h) (j : ℕ) :
    alpha k (h + j) = (1 + eps k) ^ j * alpha k h := by
  unfold alpha
  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]
  ring

theorem qh_mono (hk : 1 ≤ k) {h h' : ℕ} (hhh : h ≤ h') : qh k p₀ h ≤ qh k p₀ h' := by
  unfold qh
  have := eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  gcongr
  linarith

theorem strictMono_qh (hk : 1 ≤ k) : StrictMono (qh k p₀) := by
  apply strictMono_nat_of_lt_succ
  intro h
  have := qh_succ_sub (k := k) (p₀ := p₀) h
  have := alpha_pos hk (h + 1)
  linarith

/-- `q_h ≥ p₀ + h ε / k` (Bernoulli's inequality). -/
theorem qh_ge (hk : 1 ≤ k) (h : ℕ) : p₀ + h * eps k / k ≤ qh k p₀ h := by
  unfold qh
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have := one_add_mul_le_pow (show (-2 : ℝ) ≤ eps k by linarith [eps_pos hk]) h
  have : (h : ℝ) * eps k / k ≤ ((1 + eps k) ^ h - 1) / k := by
    apply div_le_div_of_nonneg_right _ hk'.le; linarith
  linarith

theorem exists_le_qh (hk : 1 ≤ k) (p : ℝ) : ∃ h : ℕ, p ≤ qh k p₀ (h + 1) := by
  obtain ⟨h, hh⟩ := exists_nat_gt ((p - p₀) * k / eps k)
  refine ⟨h, le_trans ?_ (qh_ge hk (h + 1))⟩
  have hε := eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  rw [div_lt_iff₀ hε] at hh
  have : (p - p₀) * k ≤ (h + 1 : ℕ) * eps k := by push_cast; nlinarith
  have : p - p₀ ≤ (h + 1 : ℕ) * eps k / k := by
    rw [le_div_iff₀ hk']; linarith
  linarith

end Q

section Height

variable {k : ℕ} {p₀ p : ℝ}

theorem height_eq (hk : 1 ≤ k) :
    height k p₀ p = Nat.find (exists_le_qh (p₀ := p₀) hk p) + 1 := by
  classical
  rw [height, dif_pos (exists_le_qh hk p)]

theorem one_le_height : 1 ≤ height k p₀ p := by
  classical
  unfold height; split_ifs <;> omega

/-- `p ≤ q_{h(p)}`. -/
theorem le_qh_height (hk : 1 ≤ k) : p ≤ qh k p₀ (height k p₀ p) := by
  classical
  rw [height_eq hk]
  exact Nat.find_spec (exists_le_qh hk p)

/-- `h(p)` is the least `h ≥ 1` with `p ≤ q_h`. -/
theorem height_le (hk : 1 ≤ k) {h : ℕ} (hh : 1 ≤ h) (hp : p ≤ qh k p₀ h) :
    height k p₀ p ≤ h := by
  classical
  rw [height_eq hk]
  obtain ⟨h, rfl⟩ := Nat.exists_eq_add_of_le hh
  rw [add_comm] at hp
  have := Nat.find_min' (exists_le_qh (p₀ := p₀) hk p) hp
  omega

/-- If `h(p) ≥ 2` then `q_{h(p)-1} < p`. -/
theorem qh_height_sub_one_lt (hk : 1 ≤ k) (h2 : 2 ≤ height k p₀ p) :
    qh k p₀ (height k p₀ p - 1) < p := by
  by_contra hcon
  push Not at hcon
  have := height_le hk (by omega) hcon
  omega

theorem lt_height_iff (hk : 1 ≤ k) {h : ℕ} (hh : 1 ≤ h) : h < height k p₀ p ↔ qh k p₀ h < p := by
  constructor
  · intro hlt
    by_contra hcon; push Not at hcon
    have := height_le hk hh hcon; omega
  · intro hq
    by_contra hcon; push Not at hcon
    have := qh_mono hk hcon (p₀ := p₀)
    have := le_qh_height (p₀ := p₀) (p := p) hk
    linarith

theorem height_mono (hk : 1 ≤ k) {p p' : ℝ} (hpp : p ≤ p') : height k p₀ p ≤ height k p₀ p' :=
  height_le hk one_le_height (hpp.trans (le_qh_height hk))

theorem height_eq_one (hk : 1 ≤ k) (hp : p ≤ qh k p₀ 1) : height k p₀ p = 1 :=
  le_antisymm (height_le hk le_rfl hp) one_le_height

/-- `q_{h(p) - 1} ≤ p` whenever `p ≥ p₀`. -/
theorem qh_height_sub_one_le (hk : 1 ≤ k) (hp : p₀ ≤ p) : qh k p₀ (height k p₀ p - 1) ≤ p := by
  rcases Nat.lt_or_ge (height k p₀ p) 2 with h | h
  · have : height k p₀ p = 1 := le_antisymm (by omega) one_le_height
    rw [this]; simpa [qh_zero] using hp
  · exact (qh_height_sub_one_lt hk h).le

/-- [paper: Observation 5.7] `ε/k ≤ α_{h(p)} ≤ ε (p - q₀ + 1/k)` for all `p ≥ q₀`. -/
theorem obs_5_7 (hk : 1 ≤ k) (hp : p₀ ≤ p) :
    eps k / k ≤ alpha k (height k p₀ p) ∧
      alpha k (height k p₀ p) ≤ eps k * (p - p₀ + 1 / k) := by
  refine ⟨?_, ?_⟩
  · rw [← alpha_one]; exact alpha_mono hk one_le_height
  · rw [alpha_eq one_le_height hk]
    have := qh_height_sub_one_le (p₀ := p₀) hk hp
    have := eps_pos hk
    nlinarith

/-- [paper: Observation 5.7] (lower bound, for all `p`) `α_{h(p)} ≥ ε/k`. -/
theorem eps_div_le_alpha_height (hk : 1 ≤ k) : eps k / k ≤ alpha k (height k p₀ p) := by
  rw [← alpha_one]; exact alpha_mono hk one_le_height

/-- [paper: Observation 5.7] (second part) If `p ≤ q₁` then `α_{h(p)} = α₁ = ε/k`. -/
theorem alpha_height_of_le_q1 (hk : 1 ≤ k) (hp : p ≤ qh k p₀ 1) :
    alpha k (height k p₀ p) = eps k / k := by
  rw [height_eq_one hk hp, alpha_one]

/-- `log(1 + x) ≥ x/2` for `0 ≤ x ≤ 1`. -/
theorem half_le_log_one_add {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : x / 2 ≤ Real.log (1 + x) := by
  rw [Real.le_log_iff_exp_le (by linarith)]
  -- `e^{x/2} ≤ 1 + x` on `[0, 1]`, using `e^y ≤ 1/(1-y)` for `y < 1`
  have hy : x / 2 < 1 := by linarith
  have h2 := Real.exp_bound_div_one_sub_of_interval (by linarith : 0 ≤ x / 2) hy
  refine h2.trans ?_
  rw [div_le_iff₀ (by linarith)]
  nlinarith

/-- The height is at most `2 log k / ε + 1` for `p ≤ 1`, provided `p₀ ≥ 1/k`. -/
theorem height_le_log (hk : 1 ≤ k) (hp : p ≤ 1) (hp₀ : 1 / k ≤ p₀) :
    (height k p₀ p : ℝ) ≤ 2 * Real.log k / eps k + 1 := by
  have hε := eps_pos hk
  have hε1 := eps_le_one hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  set h := ⌈2 * Real.log k / eps k⌉₊ with hh
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk)
  have hpow : (k : ℝ) ≤ (1 + eps k) ^ h := by
    rw [← Real.exp_log hk', ← Real.rpow_natCast, Real.rpow_def_of_pos (by linarith)]
    apply Real.exp_le_exp.2
    have h1 := half_le_log_one_add hε.le hε1
    have h2 : 2 * Real.log k / eps k ≤ h := Nat.le_ceil _
    have h3 : Real.log k ≤ h * (eps k / 2) := by
      rw [div_le_iff₀ hε] at h2; linarith
    calc Real.log k ≤ h * (eps k / 2) := h3
      _ ≤ Real.log (1 + eps k) * h := by
          rw [mul_comm]; exact mul_le_mul_of_nonneg_right h1 (Nat.cast_nonneg _)
  have hq : p ≤ qh k p₀ (max h 1) := by
    refine le_trans ?_ (qh_mono hk (le_max_left h 1))
    unfold qh
    have : ((k : ℝ) - 1) / k ≤ ((1 + eps k) ^ h - 1) / k :=
      div_le_div_of_nonneg_right (by linarith) hk'.le
    have : ((k : ℝ) - 1) / k = 1 - 1 / k := by field_simp
    linarith
  have := height_le hk (le_max_right h 1) hq
  have hceil : (h : ℝ) < 2 * Real.log k / eps k + 1 := Nat.ceil_lt_add_one (by positivity)
  calc (height k p₀ p : ℝ) ≤ (max h 1 : ℕ) := by exact_mod_cast this
    _ ≤ 2 * Real.log k / eps k + 1 := by
        rcases le_total h 1 with h' | h'
        · rw [max_eq_right h']; push_cast; linarith [show (0 : ℝ) ≤ 2 * Real.log k / eps k by positivity]
        · rw [max_eq_left h']; exact hceil.le

end Height

end ExponentialRamsey
