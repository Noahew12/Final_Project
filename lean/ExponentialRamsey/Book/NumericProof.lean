/-
# The numerical conditions hold for large `k`

`eventually_numeric`: for every `µ₀ > 0`, all the conditions in `Numeric µ₀ k ℓ` hold for all
sufficiently large `k` and all `ℓ` with `µ₀ k ≤ ℓ ≤ k`.

Most of the conditions are statements about `ε = k^{-1/4}` being small; we substitute
`u = k^{-1/16}`, so that `ε = u⁴`, and check them for `0 < u ≤ 1/16`.
-/
import ExponentialRamsey.Book.Context
import ExponentialRamsey.Prelim.ErdosLower

namespace ExponentialRamsey

open Real Filter Topology

section ULemmas

/-- `(1 + x)^y ≤ e^{xy}` for `x, y ≥ 0`. -/
theorem one_add_rpow_le_exp {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (1 + x) ^ y ≤ exp (x * y) := by
  rw [Real.exp_mul]
  exact Real.rpow_le_rpow (by linarith) (by linarith [add_one_le_exp x]) hy

theorem one_add_pow_le_exp {x : ℝ} (hx : 0 ≤ x) (n : ℕ) : (1 + x) ^ n ≤ exp (x * n) := by
  rw [← Real.rpow_natCast]; exact one_add_rpow_le_exp hx (Nat.cast_nonneg _)

theorem exp_half_le_two : exp (1 / 2) ≤ 2 := by
  have h := Real.exp_one_lt_d9
  have : exp (1 / 2) ^ 2 = exp 1 := by rw [← Real.exp_nat_mul]; norm_num
  nlinarith [Real.exp_pos (1 / 2)]

variable {u : ℝ} (hu : 0 < u) (hu' : u ≤ 1 / 16)
include hu hu'

theorem u_n79 : (1 + u ^ 4) ^ (u⁻¹ + 1) ≤ 1 + 2 * u ^ 3 := by
  have hinv : 0 ≤ u⁻¹ + 1 := by positivity
  refine (one_add_rpow_le_exp (by positivity) hinv).trans ?_
  have e : u ^ 4 * (u⁻¹ + 1) = u ^ 3 + u ^ 4 := by field_simp
  rw [e]
  set z := u ^ 3 + u ^ 4
  have hz0 : 0 ≤ z := by positivity
  have hu3 : u ^ 3 ≤ 1 / 16 := by
    calc u ^ 3 ≤ (1 / 16) ^ 3 := pow_le_pow_left₀ hu.le hu' 3
      _ ≤ 1 / 16 := by norm_num
  have hu4 : u ^ 4 ≤ u ^ 3 * (1 / 16) := by
    rw [pow_succ]; exact mul_le_mul_of_nonneg_left hu' (by positivity)
  have hz1 : |z| ≤ 1 := by rw [abs_of_nonneg hz0]; linarith
  have h := Real.abs_exp_sub_one_sub_id_le hz1
  have h2 : exp z ≤ 1 + z + z ^ 2 := by
    have := (abs_le.1 h).2; linarith
  -- `z + z² ≤ 2u³`
  have hz2 : z ^ 2 ≤ (2 * u ^ 3) ^ 2 := pow_le_pow_left₀ hz0 (by linarith) 2
  have hz3 : (2 * u ^ 3) ^ 2 = u ^ 3 * (4 * u ^ 3) := by ring
  have : u ^ 3 * (4 * u ^ 3) ≤ u ^ 3 * (1 / 4) := mul_le_mul_of_nonneg_left (by linarith)
    (by positivity)
  linarith

theorem u_n711a : (1 + u ^ 4) ^ (⌈u⁻¹⌉₊ + 1) ≤ 2 := by
  refine (one_add_pow_le_exp (by positivity) _).trans ?_
  refine le_trans (Real.exp_le_exp.2 ?_) exp_half_le_two
  have hc : (⌈u⁻¹⌉₊ : ℝ) < u⁻¹ + 1 := Nat.ceil_lt_add_one (by positivity)
  push_cast
  have : u ^ 4 * (⌈u⁻¹⌉₊ + 1) ≤ u ^ 4 * (u⁻¹ + 2) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have e : u ^ 4 * (u⁻¹ + 2) = u ^ 3 + 2 * u ^ 4 := by field_simp
  have hu3 : u ^ 3 ≤ 1 / 16 := by
    calc u ^ 3 ≤ (1 / 16) ^ 3 := pow_le_pow_left₀ hu.le hu' 3
      _ ≤ 1 / 16 := by norm_num
  have hu4 : u ^ 4 ≤ 1 / 16 := by
    calc u ^ 4 ≤ (1 / 16) ^ 4 := pow_le_pow_left₀ hu.le hu' 4
      _ ≤ 1 / 16 := by norm_num
  linarith

theorem u_n84 : (1 + u ^ 4) ^ (2 * (u ^ 2)⁻¹ + 1) ≤ 2 := by
  refine (one_add_rpow_le_exp (by positivity) (by positivity)).trans ?_
  refine le_trans (Real.exp_le_exp.2 ?_) exp_half_le_two
  have e : u ^ 4 * (2 * (u ^ 2)⁻¹ + 1) = 2 * u ^ 2 + u ^ 4 := by field_simp
  rw [e]
  have hu2 : u ^ 2 ≤ 1 / 16 := by
    calc u ^ 2 ≤ (1 / 16) ^ 2 := pow_le_pow_left₀ hu.le hu' 2
      _ ≤ 1 / 16 := by norm_num
  have hu4 : u ^ 4 ≤ 1 / 16 := by
    calc u ^ 4 ≤ (1 / 16) ^ 4 := pow_le_pow_left₀ hu.le hu' 4
      _ ≤ 1 / 16 := by norm_num
  linarith

theorem u_n82 : (1 - u ^ 2) * (1 + u ^ 4) ^ u⁻¹ ≤ 1 - u ^ 4 := by
  have h1 : (1 + u ^ 4) ^ u⁻¹ ≤ exp (u ^ 3) := by
    refine (one_add_rpow_le_exp (by positivity) (by positivity)).trans (le_of_eq ?_)
    congr 1; field_simp
  have hz1 : |u ^ 3| ≤ 1 := by
    rw [abs_of_nonneg (by positivity)]
    calc u ^ 3 ≤ (1 / 16) ^ 3 := pow_le_pow_left₀ hu.le hu' 3
      _ ≤ 1 := by norm_num
  have h2 : exp (u ^ 3) ≤ 1 + u ^ 3 + (u ^ 3) ^ 2 := by
    have := (abs_le.1 (Real.abs_exp_sub_one_sub_id_le hz1)).2; linarith
  have hu2 : 0 ≤ 1 - u ^ 2 := by
    have : u ^ 2 ≤ 1 := by
      calc u ^ 2 ≤ (1 / 16) ^ 2 := pow_le_pow_left₀ hu.le hu' 2
        _ ≤ 1 := by norm_num
    linarith
  calc (1 - u ^ 2) * (1 + u ^ 4) ^ u⁻¹ ≤ (1 - u ^ 2) * (1 + u ^ 3 + (u ^ 3) ^ 2) :=
        mul_le_mul_of_nonneg_left (h1.trans h2) hu2
    _ ≤ 1 - u ^ 4 := by
        -- `(1 - u²)(1 + u³ + u⁶) ≤ 1 - u⁴` iff `u² (u + u² + u⁴ - 1 + u³ ... ) ≤ 0`
        have h3 : u + u ^ 2 + u ^ 4 ≤ 1 := by nlinarith
        nlinarith [pow_pos hu 2, pow_pos hu 3, pow_pos hu 5, pow_pos hu 6, pow_pos hu 8]

theorem u_n711b :
    u ^ 2 * (1 + u ^ 4) ^ (⌈u⁻¹⌉₊ + ⌈2 * (u ^ 2)⁻¹⌉₊) * u ^ 4 ≤ u ^ 4 := by
  have h1 : (1 + u ^ 4) ^ (⌈u⁻¹⌉₊ + ⌈2 * (u ^ 2)⁻¹⌉₊) ≤ 2 := by
    refine (one_add_pow_le_exp (by positivity) _).trans ?_
    refine le_trans (Real.exp_le_exp.2 ?_) exp_half_le_two
    have hc1 : (⌈u⁻¹⌉₊ : ℝ) < u⁻¹ + 1 := Nat.ceil_lt_add_one (by positivity)
    have hc2 : (⌈2 * (u ^ 2)⁻¹⌉₊ : ℝ) < 2 * (u ^ 2)⁻¹ + 1 := Nat.ceil_lt_add_one (by positivity)
    push_cast
    have : u ^ 4 * (⌈u⁻¹⌉₊ + ⌈2 * (u ^ 2)⁻¹⌉₊) ≤ u ^ 4 * (u⁻¹ + 1 + (2 * (u ^ 2)⁻¹ + 1)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have e : u ^ 4 * (u⁻¹ + 1 + (2 * (u ^ 2)⁻¹ + 1)) = u ^ 3 + 2 * u ^ 2 + 2 * u ^ 4 := by
      field_simp; ring
    have hu2 : u ^ 2 ≤ 1 / 16 := by
      calc u ^ 2 ≤ (1 / 16) ^ 2 := pow_le_pow_left₀ hu.le hu' 2
        _ ≤ 1 / 16 := by norm_num
    have hu3 : u ^ 3 ≤ 1 / 16 := by
      calc u ^ 3 ≤ (1 / 16) ^ 3 := pow_le_pow_left₀ hu.le hu' 3
        _ ≤ 1 / 16 := by norm_num
    have hu4 : u ^ 4 ≤ 1 / 16 := by
      calc u ^ 4 ≤ (1 / 16) ^ 4 := pow_le_pow_left₀ hu.le hu' 4
        _ ≤ 1 / 16 := by norm_num
    linarith
  have hu2 : u ^ 2 * 2 ≤ 1 := by
    have : u ^ 2 ≤ (1 / 16) ^ 2 := pow_le_pow_left₀ hu.le hu' 2
    nlinarith
  calc u ^ 2 * (1 + u ^ 4) ^ (⌈u⁻¹⌉₊ + ⌈2 * (u ^ 2)⁻¹⌉₊) * u ^ 4 ≤ u ^ 2 * 2 * u ^ 4 := by
        gcongr
    _ ≤ 1 * u ^ 4 := by gcongr
    _ = u ^ 4 := one_mul _

end ULemmas

section EpsU

/-- `u = k^{-1/16}`, so that `ε = u⁴`. -/
noncomputable def uu (k : ℕ) : ℝ := (k : ℝ) ^ (-(1 / 16 : ℝ))

variable {k : ℕ}

theorem uu_pos (hk : 1 ≤ k) : 0 < uu k := Real.rpow_pos_of_pos (by exact_mod_cast hk) _

theorem eps_rpow_eq (hk : 1 ≤ k) (r : ℝ) : eps k ^ r = uu k ^ (4 * r) := by
  have hk' : (0 : ℝ) ≤ k := Nat.cast_nonneg _
  rw [eps, uu, ← Real.rpow_mul hk', ← Real.rpow_mul hk']; ring_nf

theorem eps_eq_uu (hk : 1 ≤ k) : eps k = uu k ^ 4 := by
  have := eps_rpow_eq hk 1
  rw [Real.rpow_one] at this; rw [this]; norm_num

theorem eps_half_eq (hk : 1 ≤ k) : eps k ^ (1 / 2 : ℝ) = uu k ^ 2 := by
  rw [eps_rpow_eq hk]; norm_num

theorem eps_quarter_eq (hk : 1 ≤ k) : eps k ^ (1 / 4 : ℝ) = uu k := by
  rw [eps_rpow_eq hk]; norm_num

theorem eps_three_quarter_eq (hk : 1 ≤ k) : eps k ^ (3 / 4 : ℝ) = uu k ^ 3 := by
  rw [eps_rpow_eq hk]; norm_num

theorem eps_neg_quarter_eq (hk : 1 ≤ k) : eps k ^ (-(1 / 4 : ℝ)) = (uu k)⁻¹ := by
  rw [eps_rpow_eq hk, show 4 * (-(1 / 4 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]

theorem eps_neg_half_eq (hk : 1 ≤ k) : eps k ^ (-(1 / 2 : ℝ)) = (uu k ^ 2)⁻¹ := by
  rw [eps_rpow_eq hk, show 4 * (-(1 / 2 : ℝ)) = -2 by norm_num, Real.rpow_neg (uu_pos hk).le]
  norm_num

theorem tendsto_uu : Tendsto uu atTop (𝓝 0) :=
  (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 16)).comp tendsto_natCast_atTop_atTop

theorem eventually_uu_le (δ : ℝ) (hδ : 0 < δ) : ∀ᶠ k : ℕ in atTop, uu k ≤ δ :=
  (tendsto_uu.eventually (ge_mem_nhds hδ))

end EpsU

section Asymptotics

/-- An eventual statement about `ℓ` gives an eventual statement about `k`, uniformly over
`ℓ ≥ µ₀ k`. -/
theorem eventually_of_ell {μ₀ : ℝ} (hμ₀ : 0 < μ₀) {P : ℕ → Prop}
    (h : ∀ᶠ ℓ : ℕ in atTop, P ℓ) : ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → P ℓ := by
  obtain ⟨L, hL⟩ := eventually_atTop.1 h
  obtain ⟨K, hK⟩ := exists_nat_gt (L / μ₀)
  refine eventually_atTop.2 ⟨K, fun k hk ℓ hℓ => hL ℓ ?_⟩
  have : (L : ℝ) ≤ ℓ := by
    have h1 : L / μ₀ < k := lt_of_lt_of_le hK (by exact_mod_cast hk)
    rw [div_lt_iff₀ hμ₀] at h1
    linarith
  exact_mod_cast this

theorem eventually_ge_rpow {r c : ℝ} (hr : 0 < r) :
    ∀ᶠ k : ℕ in atTop, c ≤ (k : ℝ) ^ r :=
  ((tendsto_rpow_atTop hr).comp tendsto_natCast_atTop_atTop).eventually (eventually_ge_atTop c)

/-- `log x ≤ c x^r` for large `x`. -/
theorem eventually_log_le_rpow {r c : ℝ} (hr : 0 < r) (hc : 0 < c) :
    ∀ᶠ k : ℕ in atTop, Real.log k ≤ c * (k : ℝ) ^ r := by
  have h := (isLittleO_log_rpow_atTop hr).bound hc
  have h2 := tendsto_natCast_atTop_atTop.eventually h
  filter_upwards [h2, eventually_ge_atTop 1] with k hk hk1
  have hk1' : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  rw [Real.norm_of_nonneg (Real.log_nonneg hk1'),
    Real.norm_of_nonneg (Real.rpow_nonneg (by linarith) _)] at hk
  exact hk

end Asymptotics

end ExponentialRamsey
