/-
# Estimates for binomial coefficients

* `factorial_ge`, `factorial_le`: `(n/e)^n ≤ n! ≤ e n (n/e)^n` (from Stirling);
* `fact_9_4`: [paper: Fact 9.4] (lower bound) `C(k+ℓ, ℓ) ≥ γ^{-ℓ}(1-γ)^{-k} / (e² k ℓ)`;
* `fact_9_6`: [paper: Fact 9.6]
  `C(k+ℓ, ℓ) ≥ (1-γ)^{-t} exp(γt²/(2k) - 1/2) C(k-t+ℓ, ℓ)`;
* `choose_le_entropy`: [paper: Fact 12.1] `C(a, b) ≤ p^{-b} (1-p)^{-(a-b)}` with `p = b/a`.
-/
import Mathlib

namespace ExponentialRamsey

open Real Nat

/-- `(n/e)^n ≤ n!`. -/
theorem factorial_ge (n : ℕ) : ((n : ℝ) / exp 1) ^ n ≤ n ! := by
  have h := Real.pow_div_factorial_le_exp (n : ℝ) (Nat.cast_nonneg n) n
  have hf : (0 : ℝ) < n ! := by exact_mod_cast Nat.factorial_pos n
  rw [div_pow, div_le_iff₀ (by positivity), ← Real.exp_nat_mul, mul_comm (n : ℝ) 1, one_mul]
  rw [div_le_iff₀ hf] at h
  linarith

/-- `n! ≤ e √n (n/e)^n` for `n ≥ 1` (Stirling's sequence is decreasing). -/
theorem factorial_le_sqrt {n : ℕ} (hn : 1 ≤ n) :
    (n ! : ℝ) ≤ exp 1 * √n * ((n : ℝ) / exp 1) ^ n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h := Stirling.stirlingSeq'_antitone (Nat.zero_le m)
  simp only [Function.comp_apply, Nat.succ_eq_add_one, zero_add] at h
  rw [Stirling.stirlingSeq_one] at h
  unfold Stirling.stirlingSeq at h
  have hpos : 0 < √(2 * ((1 + m : ℕ) : ℝ)) * (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m) := by
    have : (0 : ℝ) < ((1 + m : ℕ) : ℝ) := by positivity
    positivity
  rw [show m + 1 = 1 + m by ring, div_le_iff₀ hpos] at h
  have hs : √(2 * ((1 + m : ℕ) : ℝ)) = √2 * √((1 + m : ℕ) : ℝ) := by
    rw [Real.sqrt_mul (by norm_num)]
  rw [hs] at h
  have h2 : (0 : ℝ) < √2 := by positivity
  calc ((1 + m) ! : ℝ) ≤ exp 1 / √2 * (√2 * √((1 + m : ℕ) : ℝ) *
      (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m)) := h
    _ = exp 1 * √((1 + m : ℕ) : ℝ) * (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m) := by
        field_simp

/-- `n! ≤ e n (n/e)^n` for `n ≥ 1`. -/
theorem factorial_le {n : ℕ} (hn : 1 ≤ n) : (n ! : ℝ) ≤ exp 1 * n * ((n : ℝ) / exp 1) ^ n := by
  refine (factorial_le_sqrt hn).trans ?_
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have : √(n : ℝ) ≤ n := by
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  apply mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left this (exp_pos 1).le)
  positivity

/-- [paper: Fact 9.4] (the lower bound) For `k, ℓ ≥ 1`,
`(k+ℓ)^{k+ℓ} / (ℓ^ℓ k^k) ≤ e² k ℓ C(k+ℓ, ℓ)`; note `γ^{-ℓ} (1-γ)^{-k} = (k+ℓ)^{k+ℓ}/(ℓ^ℓ k^k)`
for `γ = ℓ/(k+ℓ)`. -/
theorem fact_9_4 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :
    ((k + ℓ : ℕ) : ℝ) ^ (k + ℓ) / ((ℓ : ℝ) ^ ℓ * (k : ℝ) ^ k) ≤
      exp 2 * k * ℓ * (k + ℓ).choose ℓ := by
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have hℓR : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have he := exp_pos 1
  -- `C(k+ℓ, ℓ) ℓ! k! = (k+ℓ)!`
  have hc : ((k + ℓ).choose ℓ : ℝ) * ℓ ! * k ! = (k + ℓ) ! := by
    have := Nat.choose_mul_factorial_mul_factorial (show ℓ ≤ k + ℓ by omega)
    rw [show k + ℓ - ℓ = k by omega] at this
    exact_mod_cast this
  have h1 := factorial_ge (k + ℓ)
  have h2 := factorial_le hℓ
  have h3 := factorial_le hk
  have hN : ((k + ℓ : ℕ) : ℝ) / exp 1 > 0 := by positivity
  -- combine
  have key : ((k + ℓ : ℕ) : ℝ) ^ (k + ℓ) / exp 1 ^ (k + ℓ) ≤
      ((k + ℓ).choose ℓ : ℝ) * (exp 1 * ℓ * ((ℓ : ℝ) / exp 1) ^ ℓ) *
        (exp 1 * k * ((k : ℝ) / exp 1) ^ k) := by
    rw [← div_pow]
    refine h1.trans ?_
    rw [← hc]
    have hcpos : (0 : ℝ) ≤ (k + ℓ).choose ℓ := Nat.cast_nonneg _
    calc ((k + ℓ).choose ℓ : ℝ) * ℓ ! * k ! ≤ ((k + ℓ).choose ℓ : ℝ) * ℓ ! *
          (exp 1 * k * ((k : ℝ) / exp 1) ^ k) :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ ≤ _ := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact mul_le_mul_of_nonneg_left h2 hcpos
  have e1 : ((k + ℓ).choose ℓ : ℝ) * (exp 1 * ℓ * ((ℓ : ℝ) / exp 1) ^ ℓ) *
      (exp 1 * k * ((k : ℝ) / exp 1) ^ k) =
      (exp 2 * k * ℓ * (k + ℓ).choose ℓ) * ((ℓ : ℝ) ^ ℓ * (k : ℝ) ^ k) / exp 1 ^ (k + ℓ) := by
    rw [div_pow, div_pow, pow_add, show exp 2 = exp 1 * exp 1 by rw [← Real.exp_add]; norm_num]
    field_simp
  rw [e1] at key
  rw [div_le_iff₀ (by positivity)]
  rw [div_le_div_iff_of_pos_right (by positivity)] at key
  linarith

/-- `C(m+ℓ, ℓ) (m + ℓ + 1) = C(m+ℓ+1, ℓ) (m + 1)`. -/
theorem choose_step (m ℓ : ℕ) :
    ((m + ℓ).choose ℓ : ℝ) * (m + ℓ + 1) = ((m + 1 + ℓ).choose ℓ : ℝ) * (m + 1) := by
  have := Nat.choose_mul_succ_eq (m + ℓ) ℓ
  rw [show m + ℓ + 1 - ℓ = m + 1 by omega, show m + ℓ + 1 = m + 1 + ℓ by omega] at this
  exact_mod_cast (by rw [show m + ℓ + 1 = m + 1 + ℓ by omega]; exact this)

/-- `1 + x ≥ exp(x / (1 + x))` for `x ≥ 0`. -/
theorem exp_div_le_one_add {x : ℝ} (hx : 0 ≤ x) : exp (x / (1 + x)) ≤ 1 + x := by
  rw [← Real.le_log_iff_exp_le (by linarith)]
  have := Real.one_sub_inv_le_log_of_pos (show 0 < 1 + x by linarith)
  have e : x / (1 + x) = 1 - (1 + x)⁻¹ := by field_simp; ring
  linarith

/-- [paper: Fact 9.6] For `t ≤ k`, with `γ = ℓ/(k+ℓ)`:
`(1 - γ)^{-t} exp(γ t² / (2k) - 1/2) C(k - t + ℓ, ℓ) ≤ C(k + ℓ, ℓ)`. -/
theorem fact_9_6 {k ℓ t : ℕ} (hk : 1 ≤ k) (htk : t ≤ k) :
    ((k + ℓ : ℝ) / k) ^ t * exp ((ℓ : ℝ) / (k + ℓ) * t ^ 2 / (2 * k) - 1 / 2) *
        ((k - t + ℓ).choose ℓ : ℝ) ≤ (k + ℓ).choose ℓ := by
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  set γ := (ℓ : ℝ) / (k + ℓ) with hγ
  have hγ0 : 0 ≤ γ := by positivity
  -- induction on `t`: the claim with `exp(γ t(t-1)/(2k))`
  have key : ∀ t ≤ k, ((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k) *
      ((k - t + ℓ).choose ℓ : ℝ) ≤ (k + ℓ).choose ℓ := by
    intro t
    induction t with
    | zero => intro _; simp
    | succ t ih =>
      intro ht
      have ih := ih (by omega)
      -- `C(k-t+ℓ, ℓ) (k - t) = C(k-t-1+ℓ, ℓ) (k - t + ℓ)`
      have hstep := choose_step (k - (t + 1)) ℓ
      rw [show k - (t + 1) + 1 = k - t by omega] at hstep
      have hkt : (0 : ℝ) < (k - t : ℕ) := by
        have : 0 < k - t := by omega
        exact_mod_cast this
      have hcast : ((k - t : ℕ) : ℝ) = k - t := by rw [Nat.cast_sub (by omega)]
      have hcast' : ((k - (t + 1) : ℕ) : ℝ) = k - t - 1 := by
        rw [Nat.cast_sub (by omega)]; push_cast; ring
      rw [hcast'] at hstep
      -- the new factor `(k+ℓ-t)/(k-t) ≥ ((k+ℓ)/k) exp(γ t / k)`
      have hfac : ((k + ℓ : ℝ) / k) * exp (γ * t / k) ≤ (k + ℓ - t) / (k - t) := by
        have hkt' : (0 : ℝ) < k - t := by rw [← hcast]; exact hkt
        set x := (ℓ : ℝ) * t / ((k - t) * (k + ℓ)) with hx
        have hx0 : 0 ≤ x := by positivity
        have h1 := exp_div_le_one_add hx0
        have e1 : x / (1 + x) = γ * t / (k + ℓ - t) * ((k + ℓ) / k) := by
          rw [hx, hγ]
          have : (k : ℝ) + ℓ - t > 0 := by linarith [show (0 : ℝ) ≤ ℓ from Nat.cast_nonneg ℓ]
          field_simp
          ring
        have e2 : (k + ℓ - t : ℝ) / (k - t) = ((k + ℓ) / k) * (1 + x) := by
          rw [hx]; field_simp; ring
        rw [e2]
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        refine le_trans (Real.exp_le_exp.2 ?_) h1
        rw [e1]
        -- `γ t / k ≤ γ t (k+ℓ) / ((k+ℓ-t) k)`
        have hpos : (0 : ℝ) < k + ℓ - t := by linarith [show (0 : ℝ) ≤ ℓ from Nat.cast_nonneg ℓ]
        have hγt : (0 : ℝ) ≤ γ * t / k := by positivity
        have h1 : (1 : ℝ) ≤ (k + ℓ) / (k + ℓ - t) := by
          rw [le_div_iff₀ hpos]; linarith [show (0 : ℝ) ≤ t from Nat.cast_nonneg t]
        calc γ * t / k ≤ γ * t / k * ((k + ℓ) / (k + ℓ - t)) := le_mul_of_one_le_right hγt h1
          _ = γ * t / (k + ℓ - t) * ((k + ℓ) / k) := by field_simp
      have hC0 : (0 : ℝ) ≤ ((k - (t + 1) + ℓ).choose ℓ : ℝ) := Nat.cast_nonneg _
      push_cast
      -- assemble
      have e3 : ((k + ℓ : ℝ) / k) ^ (t + 1) * exp (γ * ((t + 1) * (t + 1 - 1) / 2) / k) =
          (((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k)) *
            (((k + ℓ : ℝ) / k) * exp (γ * t / k)) := by
        rw [pow_succ, mul_mul_mul_comm, ← Real.exp_add]; congr 2; ring
      rw [e3]
      have hA : 0 ≤ ((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k) := by positivity
      calc ((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k) *
            (((k + ℓ : ℝ) / k) * exp (γ * t / k)) * ((k - (t + 1) + ℓ).choose ℓ : ℝ)
          ≤ ((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k) *
              ((k + ℓ - t) / (k - t)) * ((k - (t + 1) + ℓ).choose ℓ : ℝ) := by
            apply mul_le_mul_of_nonneg_right _ hC0
            exact mul_le_mul_of_nonneg_left hfac hA
        _ = ((k + ℓ : ℝ) / k) ^ t * exp (γ * (t * (t - 1) / 2) / k) *
              ((k - t + ℓ).choose ℓ : ℝ) := by
            have hkt' : (k : ℝ) - t ≠ 0 := by rw [← hcast]; exact hkt.ne'
            have : ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k + ℓ - t) =
                ((k - t + ℓ).choose ℓ : ℝ) * (k - t) := by
              calc ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k + ℓ - t) =
                    ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k - t - 1 + ℓ + 1) := by ring
                _ = ((k - t + ℓ).choose ℓ : ℝ) * (k - t - 1 + 1) := hstep
                _ = ((k - t + ℓ).choose ℓ : ℝ) * (k - t) := by ring
            field_simp
            linarith
        _ ≤ _ := ih
  have h := key t htk
  refine le_trans ?_ h
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.2
  -- `γ t²/(2k) - 1/2 ≤ γ t (t-1) / (2k)`, since `γ t / (2k) ≤ 1/2`
  have hγ1 : γ ≤ 1 := by
    rw [hγ, div_le_one (by positivity)]; linarith
  have htR : (t : ℝ) ≤ k := by exact_mod_cast htk
  have : γ * t / (2 * k) ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : γ * t ≤ 1 * k := mul_le_mul hγ1 htR (Nat.cast_nonneg _) zero_le_one
    linarith
  have e : γ * (t * (t - 1) / 2) / k = γ * t ^ 2 / (2 * k) - γ * t / (2 * k) := by
    field_simp
  rw [e]; linarith

/-- [paper: Fact 12.1] `C(a, b) p^b (1-p)^{a-b} ≤ 1` for `0 ≤ p ≤ 1` (binomial theorem). -/
theorem choose_mul_pow_le_one (a b : ℕ) {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    (a.choose b : ℝ) * p ^ b * (1 - p) ^ (a - b) ≤ 1 := by
  rcases Nat.lt_or_ge a b with h | h
  · rw [Nat.choose_eq_zero_of_lt h]; simp
  have hsum : ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) = 1 := by
    have := (add_pow p (1 - p) a).symm
    rw [show p + (1 - p) = 1 by ring, one_pow] at this
    exact this
  have hterm : (a.choose b : ℝ) * p ^ b * (1 - p) ^ (a - b) =
      p ^ b * (1 - p) ^ (a - b) * (a.choose b : ℝ) := by ring
  rw [hterm]
  have h1p : 0 ≤ 1 - p := by linarith
  calc p ^ b * (1 - p) ^ (a - b) * (a.choose b : ℝ)
      ≤ ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) :=
        Finset.single_le_sum (f := fun m => p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ))
          (fun m _ => mul_nonneg (mul_nonneg (pow_nonneg hp0 _) (pow_nonneg h1p _))
            (Nat.cast_nonneg _)) (Finset.mem_range.2 (by omega))
    _ = 1 := hsum

end ExponentialRamsey
