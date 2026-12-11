/-
# Section 9, part 1: Lemmas 9.3 and 9.5

We state these lemmas about the output `(t, s, β)` of the Book Algorithm (`book_algorithm`),
run with `µ = γ = ℓ/(k+ℓ)` on sets `X`, `Y` of sizes `x`, `y` with `e^{-δk} C(k+ℓ, ℓ) ≤ 6x, 6y`
(in the paper: `|X|, |Y| ≥ ⌊n/2⌋` and `n ≥ e^{-δk} C(k+ℓ, ℓ)`; the constant 6 absorbs the
rounding and the case `n = R(k,ℓ) - 1` in Theorem 9.1).

* [paper: Fact 9.4] in the form `1 ≤ e² k ℓ C(k+ℓ, ℓ) γ^ℓ (1-γ)^k`.
* [paper: Lemma 9.3] `t ≥ 2k/3`, for `γ₀ ≤ γ ≤ 1/5`, `δ ≤ γ/20` and `δ ≤ 1/200`.
* [paper: Lemma 9.5] `|Y| (p₀ - 2ε^{1/2})^{s+t} ≥ e^{Φ} C(k-t+ℓ, ℓ)`, where
  `Φ = -δk - θk + (γt/(1-γ)) log(1-γ-η) + t log((1-γ-η)/(1-γ)) + γt²/(2k)` and `θ > 0` is
  arbitrary (this is the paper's `o(k)`).
-/
import ExponentialRamsey.OffDiag.Restrict
import ExponentialRamsey.Book.Asymptotic
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Fact 9.4] `C(k+ℓ, ℓ) ≥ 2^{o(k)} γ^{-ℓ} (1-γ)^{-k}`, in the form
`1 ≤ e² k ℓ C(k+ℓ, ℓ) γ^ℓ (1-γ)^k` with `γ = ℓ/(k+ℓ)`. -/
theorem fact_9_4_mul {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :
    1 ≤ exp 2 * k * ℓ * (k + ℓ).choose ℓ * ((ℓ : ℝ) / (k + ℓ)) ^ ℓ *
      (1 - (ℓ : ℝ) / (k + ℓ)) ^ k := by
  have h := fact_9_4 hk hℓ
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have hℓR : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have hN : (0 : ℝ) < (k : ℝ) + ℓ := by positivity
  have e1 : 1 - (ℓ : ℝ) / (k + ℓ) = k / (k + ℓ) := by field_simp; ring
  rw [e1, div_pow, div_pow]
  push_cast at h
  rw [div_le_iff₀ (by positivity)] at h
  have e2 : exp 2 * k * ℓ * ((k + ℓ).choose ℓ : ℝ) * ((ℓ : ℝ) ^ ℓ / ((k : ℝ) + ℓ) ^ ℓ) *
      ((k : ℝ) ^ k / ((k : ℝ) + ℓ) ^ k) =
      exp 2 * k * ℓ * ((k + ℓ).choose ℓ : ℝ) * ((ℓ : ℝ) ^ ℓ * (k : ℝ) ^ k) /
        ((k : ℝ) + ℓ) ^ (k + ℓ) := by
    rw [pow_add]; field_simp
  rw [e2, le_div_iff₀ (by positivity)]
  linarith

/-- `β log(γ/β) ≤ γ/e` for `β > 0`. -/
theorem mul_log_div_le {β γ : ℝ} (hβ : 0 < β) (hγ : 0 < γ) :
    β * Real.log (γ / β) ≤ γ * exp (-1) := by
  have h := Real.log_le_sub_one_of_pos (show 0 < γ / β * exp (-1) by positivity)
  rw [Real.log_mul (by positivity) (exp_pos _).ne', Real.log_exp] at h
  have : β * (Real.log (γ / β) - 1) ≤ β * (γ / β * exp (-1) - 1) :=
    mul_le_mul_of_nonneg_left (by linarith) hβ.le
  have e : β * (γ / β * exp (-1) - 1) = γ * exp (-1) - β := by field_simp
  linarith

theorem exp_neg_one_lt : exp (-1) < 0.36788 := by
  rw [Real.exp_neg, inv_lt_comm₀ (exp_pos 1) (by norm_num)]
  have := Real.exp_one_gt_d9
  linarith

/-- The numerical heart of Lemma 9.3: if `γ(k - t) ≤ t γ e^{-1}/(1-γ) + δk + 4θk` then
`t ≥ 2k/3`. -/
theorem lemma_9_3_numeric {γ₀ γ δ θ k t : ℝ} (hγ₀ : 0 < γ₀) (hθ : 4 * θ < min γ₀ (1 / 10) / 400)
    (hk : 0 < k) (hγ₀γ : γ₀ ≤ γ) (hγ : γ ≤ 1 / 5) (hδ1 : δ ≤ γ / 20) (hδ2 : δ ≤ 1 / 200)
    (ht0 : 0 ≤ t)
    (h : γ * (k - t) ≤ t * (γ * exp (-1) / (1 - γ)) + δ * k + 4 * θ * k) : 2 * k / 3 ≤ t := by
  by_contra hlt
  push Not at hlt
  have he := exp_neg_one_lt
  have he0 := exp_pos (-1)
  have hγ0 : 0 < γ := lt_of_lt_of_le hγ₀ hγ₀γ
  set W := γ * exp (-1) / (1 - γ) with hW
  have hW0 : 0 ≤ W := by rw [hW]; apply div_nonneg (by positivity); linarith
  -- `γ(k - t) - tW` is decreasing in `t`
  have h1 : γ * k / 3 - 2 * k / 3 * W < δ * k + 4 * θ * k := by
    have : γ * (k - 2 * k / 3) - 2 * k / 3 * W < γ * (k - t) - t * W := by
      have : t * (γ + W) < 2 * k / 3 * (γ + W) := mul_lt_mul_of_pos_right hlt (by linarith)
      linarith
    linarith
  -- the numerical inequality `γ/3 - 2W/3 - δ ≥ 4θ`
  have hmin1 : min γ₀ (1 / 10) ≤ γ₀ := min_le_left _ _
  have hmin2 : min γ₀ (1 / 10) ≤ 1 / 10 := min_le_right _ _
  have h2 : 4 * θ + δ ≤ γ / 3 - 2 / 3 * W := by
    have hWe : W * (1 - γ) = γ * exp (-1) := by
      rw [hW]; exact div_mul_cancel₀ _ (by linarith : (1 - γ) ≠ 0)
    rcases le_total γ (1 / 10) with hγ10 | hγ10
    · -- (51): `δ ≤ γ/20`
      have : W ≤ γ * 0.36788 / (9 / 10) := by
        rw [hW, div_le_div_iff₀ (by linarith) (by norm_num)]
        nlinarith
      nlinarith
    · -- (50): `δ ≤ 1/200`, a quadratic inequality on `[1/10, 1/5]`
      have hq : 0 ≤ (γ - 1 / 10) * (1 / 5 - γ) := mul_nonneg (by linarith) (by linarith)
      have : W * (1 - γ) ≤ γ * 0.36788 := by rw [hWe]; nlinarith
      have h3 : 3 / 10000 * (1 - γ) + (1 / 200) * (1 - γ) ≤ (γ / 3 - 2 / 3 * W) * (1 - γ) := by
        nlinarith
      have h4 : 3 / 10000 + 1 / 200 ≤ γ / 3 - 2 / 3 * W :=
        le_of_mul_le_mul_right (by linarith) (by linarith : (0 : ℝ) < 1 - γ)
      have : 4 * θ < 3 / 10000 := by linarith
      linarith
  have : γ * k / 3 - 2 * k / 3 * W ≥ δ * k + 4 * θ * k := by nlinarith
  linarith

/-- [paper: Lemma 9.3] If the Book Algorithm (with `µ = γ`) is run on `X` with
`e^{-δk} C(k+ℓ, ℓ) ≤ 6|X|`, where `γ₀ ≤ γ ≤ 1/5`, `δ ≤ γ/20` and `δ ≤ 1/200`, then the
number of red steps is `t ≥ 2k/3`. -/
theorem lemma_9_3 {γ₀ : ℝ} (hγ₀ : 0 < γ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ∀ γ δ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) → γ₀ ≤ γ → γ ≤ 1 / 5 →
      0 ≤ δ → δ ≤ γ / 20 → δ ≤ 1 / 200 →
      ∀ t s : ℕ, ∀ β x : ℝ, t ≤ k → 1 / (k : ℝ) ^ 2 ≤ β → β ≤ γ →
        (s : ℝ) ≤ β / (1 - β) * t + Context.err85 k →
        errX k * γ ^ ℓ * (1 - γ) ^ t * (β / γ) ^ s * x ≤ ramsey k (ell34 ℓ) →
        exp (-(δ * k)) * (k + ℓ).choose ℓ ≤ 6 * x → 2 * (k : ℝ) / 3 ≤ t := by
  set θ := min γ₀ (1 / 10) / 2000 with hθ
  have hθ0 : 0 < θ := by positivity
  have hθ4 : 4 * θ < min γ₀ (1 / 10) / 400 := by
    rw [hθ]; have : 0 < min γ₀ (1 / 10) := by positivity
    linarith
  filter_upwards [errX_ge hθ0, ramsey34_le hθ0, err85_mul_log_le hθ0, err85_nonneg,
    eventually_ge_atTop 1,
    eventually_log_rpow_le (r := 0) (by norm_num) 2 (show 0 < θ / 2 by positivity),
    eventually_rpow_le (r := 0) (by norm_num) (Real.log 6 + 2) (show 0 < θ / 2 by positivity)] with
    k herrX hR34 hE hE0 hk1 hlogk hconst
  simp only [Real.rpow_zero, mul_one] at hlogk hconst
  intro ℓ γ δ hγ hγ₀γ hγ5 hδ0 hδ1 hδ2 t s β x htk hβ1 hβγ hs hX hn
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 < γ := lt_of_lt_of_le hγ₀ hγ₀γ
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  have hℓ0 : (0 : ℝ) < ℓ := by
    rcases Nat.eq_zero_or_pos ℓ with h | h
    · subst h; simp at hγ; linarith
    · exact_mod_cast h
  have hℓ1 : 1 ≤ ℓ := by exact_mod_cast hℓ0
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by
      rw [hγ, div_le_iff₀ (by positivity)] at hγ5; linarith
    exact_mod_cast this
  have hγ1 : γ < 1 := by linarith
  have hlogγβ : 0 ≤ Real.log (γ / β) := Real.log_nonneg (by rw [le_div_iff₀ hβ0]; linarith)
  -- Fact 9.4
  have hP := fact_9_4_mul hk1 hℓ1
  rw [← hγ] at hP
  set C := ((k + ℓ).choose ℓ : ℝ) with hC
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  have hx0 : 0 < x := by
    have : 0 < exp (-(δ * k)) * C := by positivity
    linarith
  -- the main inequality (before taking logs)
  have hR := hR34 ℓ hℓk
  have hmain : exp (-(δ * k)) * exp (-(θ * k)) / 6 * (1 / (exp 2 * k ^ 2)) * (β / γ) ^ s ≤
      exp (θ * k) * (1 - γ) ^ (k - t) := by
    have hlow : exp (-(θ * k)) * γ ^ ℓ * (1 - γ) ^ t * (β / γ) ^ s * (exp (-(δ * k)) * C / 6) ≤
        exp (θ * k) := by
      calc exp (-(θ * k)) * γ ^ ℓ * (1 - γ) ^ t * (β / γ) ^ s * (exp (-(δ * k)) * C / 6) ≤
          errX k * γ ^ ℓ * (1 - γ) ^ t * (β / γ) ^ s * x := by
            apply mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_right herrX (by positivity)) (by
                apply pow_nonneg; linarith)) (by positivity)) (by linarith) (by positivity)
            apply mul_nonneg (mul_nonneg (mul_nonneg (le_trans (exp_pos _).le herrX)
              (by positivity)) (by apply pow_nonneg; linarith)) (by positivity)
        _ ≤ ramsey k (ell34 ℓ) := hX
        _ ≤ exp (θ * k) := hR
    have hsplit : (1 - γ) ^ k = (1 - γ) ^ t * (1 - γ) ^ (k - t) := by
      rw [← pow_add, Nat.add_sub_cancel' htk]
    have hPk : 1 / (exp 2 * k ^ 2) ≤ γ ^ ℓ * (1 - γ) ^ k * C := by
      rw [div_le_iff₀ (by positivity)]
      have : exp 2 * k * ℓ ≤ exp 2 * k ^ 2 := by
        rw [sq, ← mul_assoc]
        apply mul_le_mul_of_nonneg_left (by exact_mod_cast hℓk) (by positivity)
      have h0 : 0 ≤ γ ^ ℓ * (1 - γ) ^ k * C := by
        apply mul_nonneg (mul_nonneg (by positivity) (by apply pow_nonneg; linarith)) hC0.le
      calc (1 : ℝ) ≤ exp 2 * k * ℓ * C * γ ^ ℓ * (1 - γ) ^ k := hP
        _ = exp 2 * k * ℓ * (γ ^ ℓ * (1 - γ) ^ k * C) := by ring
        _ ≤ exp 2 * k ^ 2 * (γ ^ ℓ * (1 - γ) ^ k * C) := mul_le_mul_of_nonneg_right this h0
        _ = _ := by ring
    have hq : 0 ≤ (1 - γ) ^ (k - t) := by apply pow_nonneg; linarith
    calc exp (-(δ * k)) * exp (-(θ * k)) / 6 * (1 / (exp 2 * k ^ 2)) * (β / γ) ^ s ≤
        exp (-(δ * k)) * exp (-(θ * k)) / 6 * (γ ^ ℓ * (1 - γ) ^ k * C) * (β / γ) ^ s := by
          gcongr
      _ = (exp (-(θ * k)) * γ ^ ℓ * (1 - γ) ^ t * (β / γ) ^ s * (exp (-(δ * k)) * C / 6)) *
          (1 - γ) ^ (k - t) := by rw [hsplit]; ring
      _ ≤ exp (θ * k) * (1 - γ) ^ (k - t) := mul_le_mul_of_nonneg_right hlow hq
  -- take logs
  have hlog := Real.log_le_log (by positivity) hmain
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_div (by positivity) (by norm_num), Real.log_mul (by positivity) (by positivity),
    Real.log_exp, Real.log_exp, Real.log_pow, Real.log_mul (by positivity) (by positivity),
    Real.log_exp, Real.log_pow, Real.log_div (by norm_num) (by positivity), Real.log_one,
    Real.log_mul (by positivity) (by positivity), Real.log_exp, Real.log_pow,
    Real.log_div hβ0.ne' hγ0.ne'] at hlog
  have hlogγβ' : Real.log (γ / β) = Real.log γ - Real.log β := Real.log_div hγ0.ne' hβ0.ne'
  -- `-log(1-γ) ≥ γ`
  have hL : Real.log (1 - γ) ≤ -γ := by
    have := Real.log_le_sub_one_of_pos (show 0 < 1 - γ by linarith); linarith
  have hkt : ((k - t : ℕ) : ℝ) = k - t := by rw [Nat.cast_sub htk]
  rw [hkt] at hlog
  -- `s log(γ/β) ≤ t γ/(e(1-γ)) + θ k`
  have hsβ : (s : ℝ) * Real.log (γ / β) ≤ t * (γ * exp (-1) / (1 - γ)) + θ * k := by
    have h1 : (s : ℝ) * Real.log (γ / β) ≤ (β / (1 - β) * t + Context.err85 k) * Real.log (γ / β) :=
      mul_le_mul_of_nonneg_right hs hlogγβ
    have h2 : β / (1 - β) * t * Real.log (γ / β) ≤ t * (γ * exp (-1) / (1 - γ)) := by
      have hb : β / (1 - β) ≤ β / (1 - γ) :=
        div_le_div_of_nonneg_left hβ0.le (by linarith) (by linarith)
      have := mul_log_div_le hβ0 hγ0
      calc β / (1 - β) * t * Real.log (γ / β) ≤ β / (1 - γ) * t * Real.log (γ / β) := by
            gcongr
        _ = t * (β * Real.log (γ / β)) / (1 - γ) := by ring
        _ ≤ t * (γ * exp (-1)) / (1 - γ) := by
            apply div_le_div_of_nonneg_right _ (by linarith)
            exact mul_le_mul_of_nonneg_left this (Nat.cast_nonneg _)
        _ = _ := by ring
    have h3 : Context.err85 k * Real.log (γ / β) ≤ θ * k := by
      have hb : Real.log (γ / β) ≤ 2 * Real.log k := by
        rw [← Real.log_rpow hk0, show ((k : ℝ) ^ (2 : ℝ)) = (k : ℝ) ^ 2 by norm_cast]
        apply Real.log_le_log (by positivity)
        rw [div_le_iff₀ hβ0]
        have : 1 ≤ (k : ℝ) ^ 2 * β := by rwa [div_le_iff₀ (by positivity), mul_comm] at hβ1
        linarith
      have hlk : 0 ≤ Real.log k := Real.log_nonneg hkR
      calc Context.err85 k * Real.log (γ / β) ≤ Context.err85 k * (2 * Real.log k) :=
            mul_le_mul_of_nonneg_left hb hE0
        _ ≤ Context.err85 k * (4 * Real.log k + 2) :=
            mul_le_mul_of_nonneg_left (by linarith) hE0
        _ ≤ θ * k := hE
    nlinarith
  -- combine
  have hfin : γ * (k - t) ≤ t * (γ * exp (-1) / (1 - γ)) + δ * k + 4 * θ * k := by
    have hktR : (0 : ℝ) ≤ k - t := by
      have : (t : ℝ) ≤ k := by exact_mod_cast htk
      linarith
    have : γ * (k - t) ≤ -Real.log (1 - γ) * (k - t) := mul_le_mul_of_nonneg_right (by linarith) hktR
    push_cast at hlog
    have e3 : (s : ℝ) * (Real.log β - Real.log γ) = -(s * Real.log (γ / β)) := by rw [hlogγβ']; ring
    have e4 : -Real.log (1 - γ) * (k - t) = -((k - t) * Real.log (1 - γ)) := by ring
    linarith
  exact lemma_9_3_numeric hγ₀ hθ4 hk0 hγ₀γ hγ5 hδ1 hδ2 (Nat.cast_nonneg _) hfin

end ExponentialRamsey
