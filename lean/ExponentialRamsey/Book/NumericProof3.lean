/-
# The numerical conditions hold for large `k` (conclusion)

`eventually_numeric`: for every `µ₀ ∈ (0, 1/2]`, all the conditions in `Numeric µ₀ k ℓ` hold
for all sufficiently large `k` and all `ℓ` with `µ₀ k ≤ ℓ ≤ k`.
-/
import ExponentialRamsey.Book.NumericProof2

namespace ExponentialRamsey

open Real Filter Topology

/-- The numerical conditions of Lemma 4.1. -/
theorem eventually_lemma41 {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k →
      ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 → ∀ n : ℕ, ramsey k (ell34 ℓ) < n →
        0 < μ - ell23 ℓ / n ∧ (ell14 ℓ : ℝ) ≤ (μ - ell23 ℓ / n) * ell23 ℓ / 2 ∧ ell23 ℓ < n ∧
          0 < ell23 ℓ ∧
          μ ^ ell14 ℓ * n / 2 ≤ (μ - ell23 ℓ / n) ^ ell14 ℓ *
            exp (-(ell14 ℓ : ℝ) ^ 2 / ((μ - ell23 ℓ / n) * ell23 ℓ)) * (n - ell23 ℓ) := by
  -- conditions on `ℓ`
  have hA : ∀ᶠ ℓ : ℕ in atTop, (ℓ : ℝ) ^ (1 / 4 : ℝ) + 1 ≤ μ₀ / 4 * (ℓ : ℝ) ^ (2 / 3 : ℝ) := by
    have h1 := eventually_ge_rpow (c := 8 / μ₀) (r := 2 / 3 - 1 / 4) (by norm_num)
    filter_upwards [h1, eventually_ge_atTop 1] with ℓ hℓ hℓ1
    have hℓ1' : (1 : ℝ) ≤ ℓ := by exact_mod_cast hℓ1
    have hℓ0 : (0 : ℝ) < ℓ := by linarith
    have h14 : (1 : ℝ) ≤ (ℓ : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hℓ1' (by norm_num)
    have e : (ℓ : ℝ) ^ (2 / 3 : ℝ) = (ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (2 / 3 - 1 / 4 : ℝ) := by
      rw [← Real.rpow_add hℓ0]; norm_num
    rw [e]
    have : μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (8 / μ₀)) = 2 * (ℓ : ℝ) ^ (1 / 4 : ℝ) := by
      field_simp; ring
    have h2 : μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (8 / μ₀)) ≤
        μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (2 / 3 - 1 / 4 : ℝ)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact mul_le_mul_of_nonneg_left hℓ (by positivity)
    linarith
  have hB : ∀ᶠ ℓ : ℕ in atTop, 40 / μ₀ ≤ (ℓ : ℝ) ^ (1 / 6 : ℝ) := eventually_ge_rpow (by norm_num)
  have hE : ∀ᶠ k : ℕ in atTop, ((k : ℝ) ^ (1 / 4 : ℝ) + 1) / (μ₀ * k) ≤ 1 / 5 := by
    have h1 := eventually_ge_rpow (c := 10 / μ₀) (r := 3 / 4) (by norm_num)
    filter_upwards [h1, eventually_ge_atTop 1] with k hk hk1
    have hk1' : (1 : ℝ) ≤ k := by exact_mod_cast hk1
    have hk0 : (0 : ℝ) < k := by linarith
    have h14 : (1 : ℝ) ≤ (k : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hk1' (by norm_num)
    rw [div_le_iff₀ (by positivity)]
    have e : (k : ℝ) = (k : ℝ) ^ (1 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) := by
      rw [← Real.rpow_add hk0]; norm_num
    have : 1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (10 / μ₀))) = 2 * (k : ℝ) ^ (1 / 4 : ℝ) := by
      field_simp; ring
    have h2 : 1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (10 / μ₀))) ≤
        1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ))) := by
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hk (by positivity)) hμ₀.le
    rw [← e] at h2
    linarith
  filter_upwards [eventually_of_ell hμ₀ hA, eventually_of_ell hμ₀ hB,
    eventually_of_ell hμ₀ (eventually_ge_atTop 1), lemma_5_6 hμ₀, hE,
    eventually_ge_atTop ⌈2 / μ₀⌉₊, eventually_ge_atTop 5] with
    k hA hB hℓ1 h56 hE hkμ hk5
  intro ℓ hℓ hℓk μ hμ hμ2 n hn
  have hA := hA ℓ hℓ
  have hB := hB ℓ hℓ
  have hℓ1 := hℓ1 ℓ hℓ
  have hk5' : (5 : ℝ) ≤ k := by exact_mod_cast hk5
  have hk0 : (0 : ℝ) < k := by linarith
  have hkμ' : 2 / μ₀ ≤ k := (Nat.le_ceil _).trans (by exact_mod_cast hkμ)
  have hinvk : 1 / (k : ℝ) ≤ μ₀ / 2 := by
    rw [div_le_iff₀ hk0]; rw [div_le_iff₀ hμ₀] at hkμ'; linarith
  have hℓ1' : (1 : ℝ) ≤ ℓ := by exact_mod_cast hℓ1
  set a := ell23 ℓ
  set b := ell14 ℓ
  have ha1 : 1 ≤ a := Nat.one_le_iff_ne_zero.2 (by
    show ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≠ 0
    rw [Ne, Nat.ceil_eq_zero, not_le]; exact Real.rpow_pos_of_pos (by linarith) _)
  have hak : a ≤ k := ell_rpow_le_k hℓk (by norm_num) (by norm_num)
  have haℓ : (ℓ : ℝ) ^ (2 / 3 : ℝ) ≤ a := Nat.le_ceil _
  have hbℓ : (b : ℝ) ≤ (ℓ : ℝ) ^ (1 / 4 : ℝ) + 1 := (Nat.ceil_lt_add_one (by positivity)).le
  -- `n > k^6`
  have hR1 : (1 : ℝ) ≤ ramsey k a := by
    have := one_le_ramsey (k := k) (m := a) (by omega) ha1; exact_mod_cast this
  have hn6 : (k : ℝ) ^ 6 < n := by
    have h1 := h56 ℓ hℓ hℓk
    have h2 : (ramsey k (ell34 ℓ) : ℝ) < n := by exact_mod_cast hn
    have h3 : (k : ℝ) ^ 6 ≤ (k : ℝ) ^ 6 * ramsey k a := le_mul_of_one_le_right (by positivity) hR1
    linarith
  have hn0 : (0 : ℝ) < n := lt_trans (by positivity) hn6
  have hk1 : (1 : ℝ) ≤ k := by linarith
  have hkk : (k : ℝ) * k ≤ (k : ℝ) ^ 6 := by
    calc (k : ℝ) * k = (k : ℝ) ^ 2 := by ring
      _ ≤ (k : ℝ) ^ 6 := pow_le_pow_right₀ hk1 (by norm_num)
  -- `a / n ≤ 1/k`
  have hakR : (a : ℝ) ≤ k := by exact_mod_cast hak
  have han : (a : ℝ) / n ≤ 1 / k := by
    rw [div_le_div_iff₀ hn0 hk0, one_mul]; nlinarith
  have hσ : μ₀ / 2 ≤ μ - a / n := by linarith
  have hσ0 : 0 < μ - a / n := by linarith
  have haR : (1 : ℝ) ≤ a := by exact_mod_cast ha1
  refine ⟨hσ0, ?_, ?_, by omega, ?_⟩
  · -- `b ≤ σ a / 2`
    have : μ₀ / 4 * (a : ℝ) ≤ (μ - a / n) * a / 2 := by nlinarith
    have : μ₀ / 4 * (ℓ : ℝ) ^ (2 / 3 : ℝ) ≤ μ₀ / 4 * a := mul_le_mul_of_nonneg_left haℓ (by positivity)
    linarith
  · have : (a : ℝ) < n := by nlinarith
    exact_mod_cast this
  · -- the main inequality
    set σ := μ - a / n with hσdef
    have hμ0 : 0 < μ := by linarith
    -- `σ ≥ µ (1 - x)` with `x = 1/(µ k)`
    set x := 1 / (μ * k)
    have hx : x ≤ 1 / (μ₀ * k) := one_div_le_one_div_of_le (by positivity)
      (mul_le_mul_of_nonneg_right hμ hk0.le)
    have hσx : μ * (1 - x) ≤ σ := by
      have : μ * (1 - x) = μ - 1 / k := by simp only [x]; field_simp
      rw [this]; linarith
    have hx0 : 0 ≤ x := by positivity
    have hx1 : x ≤ 1 := by
      have : 1 / (μ₀ * k) ≤ 1 := by
        rw [div_le_one (by positivity)]
        have : 2 ≤ μ₀ * k := by rw [div_le_iff₀ hμ₀] at hkμ'; linarith
        linarith
      linarith
    -- `b x ≤ 1/5`
    have hbx : (b : ℝ) * x ≤ 1 / 5 := by
      have hb2 : (b : ℝ) ≤ (k : ℝ) ^ (1 / 4 : ℝ) + 1 := by
        have : (ℓ : ℝ) ^ (1 / 4 : ℝ) ≤ (k : ℝ) ^ (1 / 4 : ℝ) :=
          Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) (by norm_num)
        linarith
      calc (b : ℝ) * x ≤ ((k : ℝ) ^ (1 / 4 : ℝ) + 1) * (1 / (μ₀ * k)) :=
            mul_le_mul hb2 hx hx0 (by positivity)
        _ = ((k : ℝ) ^ (1 / 4 : ℝ) + 1) / (μ₀ * k) := by ring
        _ ≤ 1 / 5 := hE
    -- `σ^b ≥ µ^b (1 - b x) ≥ (4/5) µ^b`
    have hσb : (4 / 5 : ℝ) * μ ^ b ≤ σ ^ b := by
      have h1 : 1 + b * (-x) ≤ (1 + -x) ^ b := one_add_mul_le_pow (by linarith) b
      have h2 : (μ * (1 - x)) ^ b ≤ σ ^ b := pow_le_pow_left₀ (by nlinarith) hσx b
      rw [mul_pow] at h2
      have h3 : (4 / 5 : ℝ) ≤ (1 - x) ^ b := by
        have : (1 + -x) = 1 - x := by ring
        rw [this] at h1; linarith
      have := mul_le_mul_of_nonneg_left h3 (pow_nonneg hμ0.le b)
      linarith
    -- `exp(-b²/(σa)) ≥ 4/5`
    have hexp : (4 / 5 : ℝ) ≤ exp (-(b : ℝ) ^ 2 / (σ * a)) := by
      have h1 : 1 + -(b : ℝ) ^ 2 / (σ * a) ≤ exp (-(b : ℝ) ^ 2 / (σ * a)) := by
        linarith [Real.add_one_le_exp (-(b : ℝ) ^ 2 / (σ * a))]
      -- `b² / (σ a) ≤ 2 b² / (µ₀ a) ≤ 8 ℓ^{1/2} / (µ₀ ℓ^{2/3}) ≤ 1/5`
      have hℓ0 : (0 : ℝ) < ℓ := by linarith
      have h14 : (1 : ℝ) ≤ (ℓ : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hℓ1' (by norm_num)
      have hb2 : (b : ℝ) ^ 2 ≤ 4 * (ℓ : ℝ) ^ (1 / 2 : ℝ) := by
        have : (b : ℝ) ≤ 2 * (ℓ : ℝ) ^ (1 / 4 : ℝ) := by linarith
        have h' : (b : ℝ) ^ 2 ≤ (2 * (ℓ : ℝ) ^ (1 / 4 : ℝ)) ^ 2 :=
          pow_le_pow_left₀ (Nat.cast_nonneg _) this 2
        have e : (2 * (ℓ : ℝ) ^ (1 / 4 : ℝ)) ^ 2 = 4 * (ℓ : ℝ) ^ (1 / 2 : ℝ) := by
          rw [mul_pow, ← Real.rpow_natCast ((ℓ : ℝ) ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hℓ0.le]
          norm_num
        linarith
      have hsa : μ₀ / 2 * (ℓ : ℝ) ^ (2 / 3 : ℝ) ≤ σ * a :=
        mul_le_mul hσ haℓ (by positivity) hσ0.le
      have e2 : (ℓ : ℝ) ^ (2 / 3 : ℝ) = (ℓ : ℝ) ^ (1 / 2 : ℝ) * (ℓ : ℝ) ^ (1 / 6 : ℝ) := by
        rw [← Real.rpow_add hℓ0]; norm_num
      have h12 : 0 < (ℓ : ℝ) ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hℓ0 _
      have h20 : 20 * (ℓ : ℝ) ^ (1 / 2 : ℝ) ≤ μ₀ / 2 * (ℓ : ℝ) ^ (2 / 3 : ℝ) := by
        rw [e2]
        have h1 := mul_le_mul_of_nonneg_left hB (by positivity :
          (0 : ℝ) ≤ μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ))
        have h2 : μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ) * (40 / μ₀) = 20 * (ℓ : ℝ) ^ (1 / 2 : ℝ) := by
          field_simp; ring
        have h3 : μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ) * (ℓ : ℝ) ^ (1 / 6 : ℝ) =
            μ₀ / 2 * ((ℓ : ℝ) ^ (1 / 2 : ℝ) * (ℓ : ℝ) ^ (1 / 6 : ℝ)) := by ring
        linarith
      have hσa0 : 0 < σ * a := by positivity
      have hfrac : (b : ℝ) ^ 2 / (σ * a) ≤ 1 / 5 := by
        rw [div_le_iff₀ hσa0]
        linarith
      have : -(b : ℝ) ^ 2 / (σ * a) = -((b : ℝ) ^ 2 / (σ * a)) := by ring
      rw [this] at h1 ⊢
      linarith
    -- `n - a ≥ (4/5) n`
    have hna : (4 / 5 : ℝ) * n ≤ n - a := by
      have : (a : ℝ) ≤ n / 5 := by
        have : (a : ℝ) / n ≤ 1 / 5 := han.trans (by
          rw [div_le_div_iff₀ hk0 (by norm_num)]; linarith)
        rwa [div_le_iff₀ hn0, div_mul_eq_mul_div, one_mul] at this
      linarith
    have hμb : 0 ≤ μ ^ b := pow_nonneg hμ0.le b
    calc μ ^ b * n / 2 ≤ ((4 / 5) * μ ^ b) * (4 / 5) * ((4 / 5) * n) := by nlinarith
      _ ≤ σ ^ b * exp (-(b : ℝ) ^ 2 / (σ * a)) * (n - a) := by
          apply mul_le_mul (mul_le_mul hσb hexp (by norm_num) (pow_nonneg hσ0.le _)) hna
            (by positivity) (mul_nonneg (pow_nonneg hσ0.le _) (Real.exp_pos _).le)

/-- All the numerical conditions of Sections 4–8 hold for large `k`, uniformly in
`ℓ ∈ [µ₀ k, k]`. -/
theorem eventually_numeric {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → Numeric μ₀ k ℓ := by
  have hδ : 0 < min (1 / 16) (μ₀ / 2) := lt_min (by norm_num) (by linarith)
  have hjump1 := eventually_log_le_rpow (r := 3 / 4) (c := 1 / 4) (by norm_num) (by norm_num)
  have hjump2 := eventually_ge_rpow (r := 1 / 8) (c := 8) (by norm_num)
  have hjump3 := eventually_ge_rpow (r := 1 / 4) (c := 4) (by norm_num)
  filter_upwards [eventually_uu_le _ hδ, eventually_ge_atTop 256,
    eventually_ge_atTop ⌈1 / μ₀⌉₊, lemma_5_6 hμ₀, eventually_lemma41 hμ₀,
    hjump1, hjump2, hjump3] with k hu hk hkμ h56 h41 hj1 hj2 hj3
  intro ℓ hℓ hℓk
  have hk1 : 1 ≤ k := le_trans (by norm_num) hk
  have hk' : (256 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hupos := uu_pos hk1
  have hu16 : uu k ≤ 1 / 16 := hu.trans (min_le_left _ _)
  have huμ : uu k ≤ μ₀ / 2 := hu.trans (min_le_right _ _)
  -- `ε ≥ 1/k`, i.e. `k^{-1/4} ≥ k^{-1}`
  have hεk : 1 / (k : ℝ) ≤ eps k := by
    rw [eps, one_div, ← Real.rpow_neg_one]
    exact Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
  have hε := ExponentialRamsey.eps_pos hk1
  have hk4 : (0 : ℝ) < (k : ℝ) ^ 4 := by positivity
  refine
    { k_ge := hk
      inv_k_le := ?_
      eps_half := ?_
      eps_third := ?_
      two_sqrt_eps_le := ?_
      alpha_lower := ?_
      eps_alpha := ?_
      beta_lower := ?_
      n78 := ?_
      n79 := ?_
      n711a := ?_
      n711b := ?_
      n711c := ?_
      n82 := ?_
      n84 := ?_
      two_eps_quarter := ?_
      jump_bound := ?_
      ramsey_ratio := h56 ℓ hℓ hℓk
      lemma41 := h41 ℓ hℓ hℓk }
  · have : 1 / μ₀ ≤ k := (Nat.le_ceil _).trans (by exact_mod_cast hkμ)
    rw [div_le_iff₀ hk0]; rw [div_le_iff₀ hμ₀] at this
    calc (1 : ℝ) ≤ k * μ₀ := this
      _ = μ₀ * k := mul_comm _ _
  · rw [eps_half_eq hk1]; nlinarith
  · rw [eps_half_eq hk1]; nlinarith
  · rw [eps_half_eq hk1]
    have : uu k ^ 2 ≤ uu k * (1 / 16) := by nlinarith
    linarith
  · -- `4/k^4 < 1/k² ≤ ε/k`
    have h1 : 4 / (k : ℝ) ^ 4 < 1 / k ^ 2 := by
      rw [div_lt_div_iff₀ hk4 (by positivity)]
      have hk2 : (4 : ℝ) < (k : ℝ) ^ 2 := by nlinarith
      have := mul_pos (by positivity : (0 : ℝ) < (k : ℝ) ^ 2) (by linarith : (0 : ℝ) < (k : ℝ) ^ 2 - 4)
      nlinarith
    have h2 : 1 / (k : ℝ) ^ 2 ≤ eps k / k := by
      rw [show 1 / (k : ℝ) ^ 2 = (1 / k) / k by ring]
      exact div_le_div_of_nonneg_right hεk hk0.le
    linarith
  · -- `6/k^4 ≤ 1/k³ ≤ ε²/k`
    have h1 : 6 / (k : ℝ) ^ 4 ≤ 1 / k ^ 3 := by
      rw [div_le_div_iff₀ hk4 (by positivity)]; nlinarith
    have h2 : 1 / (k : ℝ) ^ 3 ≤ eps k * (eps k / k) := by
      rw [show 1 / (k : ℝ) ^ 3 = (1 / k) * ((1 / k) / k) by ring]
      exact mul_le_mul hεk (div_le_div_of_nonneg_right hεk hk0.le) (by positivity) hε.le
    linarith
  · -- `1/k² ≤ ε/(4k)` since `ε k ≥ 4`
    have hεk4 : 4 ≤ eps k * k := by
      rw [eps, ← Real.rpow_add_one hk0.ne']
      have : (256 : ℝ) ^ (-(1 / 4 : ℝ) + 1) ≤ (k : ℝ) ^ (-(1 / 4 : ℝ) + 1) :=
        Real.rpow_le_rpow (by norm_num) hk' (by norm_num)
      have e : (256 : ℝ) ^ (-(1 / 4 : ℝ) + 1) = 64 := by
        rw [show (256 : ℝ) = 4 ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
      linarith
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  · -- `2/k² ≤ ε^{1/2}/k` since `ε^{1/2} k = k^{7/8} ≥ 2`
    have h1 : 2 ≤ eps k ^ (1 / 2 : ℝ) * k := by
      rw [eps_rpow_half, ← Real.rpow_add_one hk0.ne']
      have : (1 : ℝ) ≤ (k : ℝ) ^ (-(1 / 8 : ℝ) + 1 - 7 / 8 + 7 / 8) := by
        apply Real.one_le_rpow (by linarith) (by norm_num)
      have h2 : (2 : ℝ) ≤ (k : ℝ) ^ (7 / 8 : ℝ) := by
        have : (256 : ℝ) ^ (7 / 8 : ℝ) ≤ (k : ℝ) ^ (7 / 8 : ℝ) :=
          Real.rpow_le_rpow (by norm_num) hk' (by norm_num)
        have e : (256 : ℝ) ^ (7 / 8 : ℝ) = 128 := by
          rw [show (256 : ℝ) = 2 ^ (8 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
        linarith
      convert h2 using 2; norm_num
    rw [div_le_div_iff₀ (by positivity) hk0]
    nlinarith
  · rw [eps_three_quarter_eq hk1, eps_neg_quarter_eq hk1, eps_eq_uu hk1]
    exact u_n79 hupos hu16
  · rw [eps_neg_quarter_eq hk1, eps_eq_uu hk1]
    exact u_n711a hupos hu16
  · -- `k^{3/4}/k = ε`
    have hkε : (k : ℝ) ^ (3 / 4 : ℝ) / k = eps k := by
      rw [eps, div_eq_iff hk0.ne', ← Real.rpow_add_one hk0.ne']; norm_num
    rw [mul_div_assoc, hkε, eps_neg_quarter_eq hk1, eps_neg_half_eq hk1, eps_half_eq hk1,
      eps_eq_uu hk1]
    exact u_n711b hupos hu16
  · rw [eps_quarter_eq hk1, uu, ← Real.rpow_add_one hk0.ne']
    exact Real.one_le_rpow (by linarith) (by norm_num)
  · rw [eps_half_eq hk1, eps_neg_quarter_eq hk1, eps_eq_uu hk1]
    exact u_n82 hupos hu16
  · rw [eps_neg_half_eq hk1, eps_eq_uu hk1]
    exact u_n84 hupos hu16
  · rw [eps_quarter_eq hk1]; linarith
  · -- `2 log k / ε ≤ k/2` and `(2ε^{-1/2} + 1) k^{3/4} ≤ k/2`
    have hε1 : 1 / eps k = (k : ℝ) ^ (1 / 4 : ℝ) := by
      rw [eps, one_div, ← Real.rpow_neg (by linarith), neg_neg]
    have hkk : (k : ℝ) ^ (1 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) = k := by
      rw [← Real.rpow_add hk0]; norm_num
    have h1 : 2 * Real.log k / eps k ≤ k / 2 := by
      rw [mul_div_assoc, div_eq_mul_one_div (Real.log k), hε1]
      have : Real.log k * (k : ℝ) ^ (1 / 4 : ℝ) ≤ 1 / 4 * (k : ℝ) ^ (3 / 4 : ℝ) * (k : ℝ) ^ (1 / 4 : ℝ) :=
        mul_le_mul_of_nonneg_right hj1 (by positivity)
      nlinarith
    have h2 : (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * (k : ℝ) ^ (3 / 4 : ℝ) ≤ k / 2 := by
      rw [eps_rpow_neg_half]
      have e : (k : ℝ) ^ (1 / 8 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) * (k : ℝ) ^ (1 / 8 : ℝ) = k := by
        rw [← Real.rpow_add hk0, ← Real.rpow_add hk0]; norm_num
      have h8 : 0 < (k : ℝ) ^ (1 / 8 : ℝ) := Real.rpow_pos_of_pos hk0 _
      have h34 : 0 < (k : ℝ) ^ (3 / 4 : ℝ) := Real.rpow_pos_of_pos hk0 _
      have h14 : 0 < (k : ℝ) ^ (1 / 4 : ℝ) := Real.rpow_pos_of_pos hk0 _
      -- `2 k^{1/8} k^{3/4} ≤ k/4` and `k^{3/4} ≤ k/4`
      have h3 : 2 * (k : ℝ) ^ (1 / 8 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) ≤ k / 4 := by
        have := mul_le_mul_of_nonneg_left hj2 (by positivity :
          (0 : ℝ) ≤ (k : ℝ) ^ (1 / 8 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ))
        nlinarith
      have h4 : (k : ℝ) ^ (3 / 4 : ℝ) ≤ k / 4 := by
        have := mul_le_mul_of_nonneg_left hj3 h34.le
        nlinarith
      nlinarith
    linarith

end ExponentialRamsey
