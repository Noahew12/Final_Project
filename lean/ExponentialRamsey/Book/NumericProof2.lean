/-
# The numerical conditions hold for large `k` (continued)

* `lemma_5_6`: [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})` for large `k` and
  `µ₀k ≤ ℓ ≤ k` (proved with Erdős's bound `R(m, m) > 2^{m/2}`; the paper uses a random colouring
  with blue density `k^{-1/8}`, which also covers `ℓ = o(k)`).
* `eventually_numeric`: all the conditions in `Numeric µ₀ k ℓ` hold eventually.
-/
import ExponentialRamsey.Book.NumericProof

namespace ExponentialRamsey

open Real Filter Topology

section Lemma56

theorem ell_rpow_le_k {k ℓ : ℕ} (hℓk : ℓ ≤ k) {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ⌈(ℓ : ℝ) ^ r⌉₊ ≤ k := by
  rw [Nat.ceil_le]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : ℓ = 0 := by omega
    subst this
    simp [Real.zero_rpow hr0.ne']
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  calc (ℓ : ℝ) ^ r ≤ (k : ℝ) ^ r := Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) hr0.le
    _ ≤ (k : ℝ) ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hk1 hr1
    _ = k := Real.rpow_one _

theorem ramsey_le_two_k_pow {k a : ℕ} (hak : a ≤ k) : (ramsey k a : ℝ) ≤ (2 * k : ℝ) ^ a := by
  have h1 : (ramsey k a : ℝ) ≤ (k + a).choose a := by exact_mod_cast ramsey_le_choose k a
  have h2 : ((k + a).choose a : ℝ) ≤ ((k + a : ℕ) : ℝ) ^ a / a.factorial :=
    Nat.choose_le_pow_div a (k + a)
  have h3 : ((k + a : ℕ) : ℝ) ^ a / a.factorial ≤ ((k + a : ℕ) : ℝ) ^ a :=
    div_le_self (by positivity) (by exact_mod_cast Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero a))
  have h4 : ((k + a : ℕ) : ℝ) ^ a ≤ (2 * k : ℝ) ^ a := by
    apply pow_le_pow_left₀ (Nat.cast_nonneg _)
    push_cast; have : (a : ℝ) ≤ k := by exact_mod_cast hak
    linarith
  linarith

/-- [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})` for large `k` and `µ₀ k ≤ ℓ ≤ k`. -/
theorem lemma_5_6 {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k →
      (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) ≤ ramsey k (ell34 ℓ) := by
  have hc : 0 < μ₀ ^ (3 / 4 : ℝ) * Real.log 2 / 40 := by
    have := Real.log_pos (by norm_num : (1 : ℝ) < 2)
    have := Real.rpow_pos_of_pos hμ₀ (3 / 4 : ℝ)
    positivity
  have hm3 : ∀ᶠ ℓ : ℕ in atTop, (3 : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) := eventually_ge_rpow (by norm_num)
  filter_upwards [eventually_of_ell hμ₀ hm3, eventually_ge_atTop 2,
    eventually_log_le_rpow (r := 1 / 12) (by norm_num) hc] with k hm3 hk2 hlog
  intro ℓ hℓ hℓk
  have hk : (2 : ℝ) ≤ k := by exact_mod_cast hk2
  have hk0 : (0 : ℝ) < k := by linarith
  set m := ell34 ℓ
  set a := ell23 ℓ
  have hm : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ m := Nat.le_ceil _
  have hm3' : 3 ≤ m := by
    have : (3 : ℝ) ≤ m := (hm3 ℓ hℓ).trans hm
    exact_mod_cast this
  have hmk : m ≤ k := ell_rpow_le_k hℓk (by norm_num) (by norm_num)
  have hak : a ≤ k := ell_rpow_le_k hℓk (by norm_num) (by norm_num)
  -- lower bound for `R(k, m)`
  have hlow : (2 : ℝ) ^ ((m : ℝ) / 2) < ramsey k m :=
    (two_rpow_lt_ramsey hm3').trans_le (by exact_mod_cast ramsey_mono_left hmk)
  -- upper bound for `k^6 R(k, a)`
  have hup := ramsey_le_two_k_pow hak
  refine le_trans ?_ hlow.le
  calc (k : ℝ) ^ 6 * ramsey k a ≤ (k : ℝ) ^ 6 * (2 * k : ℝ) ^ a :=
        mul_le_mul_of_nonneg_left hup (by positivity)
    _ ≤ 2 ^ ((m : ℝ) / 2) := by
        -- compare logarithms
        rw [← Real.exp_log (show 0 < (k : ℝ) ^ 6 * (2 * k : ℝ) ^ a by positivity),
          Real.rpow_def_of_pos (by norm_num)]
        apply Real.exp_le_exp.2
        rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow]
        have hl2 : Real.log (2 * k) ≤ 2 * Real.log k := by
          rw [Real.log_mul (by norm_num) hk0.ne']
          have := Real.log_le_log (by norm_num) hk
          linarith
        have hlk : 0 ≤ Real.log k := Real.log_nonneg (by linarith)
        have ha : (a : ℝ) ≤ (k : ℝ) ^ (2 / 3 : ℝ) + 1 := by
          have h1 : (a : ℝ) < (ℓ : ℝ) ^ (2 / 3 : ℝ) + 1 := Nat.ceil_lt_add_one (by positivity)
          have h2 : (ℓ : ℝ) ^ (2 / 3 : ℝ) ≤ (k : ℝ) ^ (2 / 3 : ℝ) :=
            Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) (by norm_num)
          linarith
        have hk23 : (1 : ℝ) ≤ (k : ℝ) ^ (2 / 3 : ℝ) := Real.one_le_rpow (by linarith) (by norm_num)
        have hmℓ : (μ₀ * k) ^ (3 / 4 : ℝ) ≤ m := by
          refine le_trans ?_ hm
          exact Real.rpow_le_rpow (by positivity) hℓ (by norm_num)
        have hmk' : (μ₀ * k) ^ (3 / 4 : ℝ) = μ₀ ^ (3 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) :=
          Real.mul_rpow hμ₀.le hk0.le
        -- `6 log k + a log(2k) ≤ 10 k^{2/3} log k ≤ (m/2) log 2`
        have h1 : 6 * Real.log k + a * Real.log (2 * k) ≤ 10 * (k : ℝ) ^ (2 / 3 : ℝ) * Real.log k := by
          have : (a : ℝ) * Real.log (2 * k) ≤ ((k : ℝ) ^ (2 / 3 : ℝ) + 1) * (2 * Real.log k) :=
            mul_le_mul ha hl2 (Real.log_nonneg (by linarith)) (by positivity)
          nlinarith
        have h2 : 10 * (k : ℝ) ^ (2 / 3 : ℝ) * Real.log k ≤
            10 * (k : ℝ) ^ (2 / 3 : ℝ) * (μ₀ ^ (3 / 4 : ℝ) * Real.log 2 / 40 * (k : ℝ) ^ (1 / 12 : ℝ)) :=
          mul_le_mul_of_nonneg_left hlog (by positivity)
        have h3 : 10 * (k : ℝ) ^ (2 / 3 : ℝ) * (μ₀ ^ (3 / 4 : ℝ) * Real.log 2 / 40 * (k : ℝ) ^ (1 / 12 : ℝ)) =
            Real.log 2 * (μ₀ ^ (3 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ)) / 4 := by
          have : (k : ℝ) ^ (2 / 3 : ℝ) * (k : ℝ) ^ (1 / 12 : ℝ) = (k : ℝ) ^ (3 / 4 : ℝ) := by
            rw [← Real.rpow_add hk0]; norm_num
          rw [← this]; ring
        have h4 : Real.log 2 * (μ₀ ^ (3 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ)) / 4 ≤
            Real.log 2 * ((m : ℝ) / 2) := by
          have hl2' := Real.log_pos (by norm_num : (1 : ℝ) < 2)
          rw [← hmk'] at *
          nlinarith
        push_cast at h1 ⊢
        linarith

end Lemma56

end ExponentialRamsey
