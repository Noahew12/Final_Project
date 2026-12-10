/-
# Section 12: the proof of Theorem 1.1

* `h2`: the binary entropy function `h(p) = -p log₂ p - (1-p) log₂(1-p)`;
* `logb_choose_le`: [paper: Fact 12.1] `log₂ C(a, b) ≤ a h(b/a)`;
* `f1`, `f2`, `ff` (= the paper's `f`), `gg` (= the paper's `g = G_{2/5}`), (65), (66);
* `corollary_12_2`: [paper: Corollary 12.2] `log₂ R(k, k-t) + t + s ≤ k f(t/k, s/k) + 2`;
* `diagonal_ramsey_of`: [paper: Theorem 1.1] from Theorem 10.1 and Lemma 12.3.
-/
import ExponentialRamsey.Diag.Sec11
import ExponentialRamsey.OffDiag.Statements
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Real Filter

/-- The binary entropy function `h(p) = -p log₂ p - (1-p) log₂ (1-p)`. -/
noncomputable def h2 (p : ℝ) : ℝ := -(p * Real.logb 2 p) - (1 - p) * Real.logb 2 (1 - p)

theorem h2_symm (p : ℝ) : h2 (1 - p) = h2 p := by
  unfold h2; rw [sub_sub_cancel]; ring

/-- [paper: Fact 12.1] `log₂ C(a, b) ≤ a h(b/a)`. -/
theorem logb_choose_le {a b : ℕ} (hb : b ≤ a) :
    Real.logb 2 (a.choose b) ≤ a * h2 (b / a) := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · have : b = 0 := by omega
    subst this; simp
  have haR : (0 : ℝ) < a := by exact_mod_cast ha
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · simp [h2]
  rcases eq_or_lt_of_le hb with rfl | hba
  · simp [h2, div_self haR.ne']
  have hC : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos hb
  set p := (b : ℝ) / a with hp
  have hp0 : 0 ≤ p := by positivity
  have hp1 : p ≤ 1 := by rw [hp, div_le_one haR]; exact_mod_cast hb
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h := choose_mul_pow_le_one a b hp0 hp1
  unfold h2
  simp only [Real.logb]
  rw [div_le_iff₀ hl2]
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hpos : 0 < p := by positivity
  have hp1' : p < 1 := by rw [hp, div_lt_one haR]; exact_mod_cast hba
  have hab : ((a - b : ℕ) : ℝ) = a * (1 - p) := by
    rw [Nat.cast_sub hb, hp]; field_simp
  have hbap : (b : ℝ) = a * p := by rw [hp]; field_simp
  have hlog := Real.log_le_log (by positivity) h
  rw [Real.log_one, Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, hab, hbap] at hlog
  have e : a * (-(p * (Real.log p / Real.log 2)) - (1 - p) * (Real.log (1 - p) / Real.log 2)) *
      Real.log 2 = a * (-(p * Real.log p) - (1 - p) * Real.log (1 - p)) := by
    field_simp
  rw [e]
  nlinarith

/-- `f₁(x, y) = x + y + (2 - x) h(1/(2-x))`, (65). -/
noncomputable def f1 (x y : ℝ) : ℝ := x + y + (2 - x) * h2 (1 / (2 - x))

/-- `f₂(x, y) = x + y + (2 - x) h(1/(2-x)) - (log₂ e/40)(1-x)/(2-x) + η`, (66). -/
noncomputable def f2 (η x y : ℝ) : ℝ :=
  x + y + (2 - x) * h2 (1 / (2 - x)) - Real.logb 2 (exp 1) / 40 * ((1 - x) / (2 - x)) + η

/-- `f = f₁` for `x < 3/4` and `f = f₂` for `x ≥ 3/4` (Corollary 12.2). -/
noncomputable def ff (η x y : ℝ) : ℝ := if x < 3 / 4 then f1 x y else f2 η x y

/-- `g(x, y) = G_{2/5}(x, y) = log₂(5/2) + x log₂(5/3) + y log₂(2(x+y)/(5y))`. -/
noncomputable def gg (x y : ℝ) : ℝ :=
  Real.logb 2 (5 / 2) + x * Real.logb 2 (5 / 3) + y * Real.logb 2 (2 * (x + y) / (5 * y))

/-- The constant `η` used for `f₂` in Lemma 12.3. -/
noncomputable def etaA : ℝ := 1 / 100000

/-- The statement of [paper: Lemma 12.3] (with `δ = 2^{-11}`). -/
def Lemma_12_3 : Prop :=
  ∀ x y : ℝ, 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 3 / 4 → min (ff etaA x y) (gg x y) ≤ 2 - 1 / 2048

/-- `log₂ R(k, k-t) ≤ (2k - t) h(1/(2 - t/k))`, from the Erdős–Szekeres bound. -/
theorem logb_ramsey_le_ES {k t : ℕ} (htk : t < k) :
    Real.logb 2 (ramsey k (k - t)) ≤ k * ((2 - (t : ℝ) / k) * h2 (1 / (2 - (t : ℝ) / k))) := by
  have hk : (0 : ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  have hR : (0 : ℝ) < ramsey k (k - t) := by
    have := one_le_ramsey (k := k) (m := k - t) (by omega) (by omega); exact_mod_cast this
  have h1 : (ramsey k (k - t) : ℝ) ≤ (k + (k - t)).choose (k - t) := by
    exact_mod_cast ramsey_le_choose k (k - t)
  have h2' := logb_choose_le (a := k + (k - t)) (b := k - t) (by omega)
  have hle := Real.logb_le_logb_of_le (b := 2) (by norm_num) hR h1
  refine hle.trans (h2'.trans (le_of_eq ?_))
  have hc : ((k + (k - t) : ℕ) : ℝ) = 2 * k - t := by
    rw [Nat.cast_add, Nat.cast_sub htk.le]; ring
  have hc' : ((k - t : ℕ) : ℝ) = k - t := by rw [Nat.cast_sub htk.le]
  rw [hc, hc']
  have hpos : (0 : ℝ) < 2 * k - t := by
    have : (t : ℝ) < k := by exact_mod_cast htk
    linarith
  have e2 : (2 : ℝ) - t / k = (2 * k - t) / k := by field_simp
  have e0 : 1 / (2 - (t : ℝ) / k) = k / (2 * k - t) := by rw [e2, one_div_div]
  have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - (t : ℝ) / k) := by
    rw [e0, one_sub_div hpos.ne']; congr 1; ring
  rw [e1, h2_symm, e2]
  field_simp

/-- [paper: Corollary 12.2] If Theorem 10.1 holds then, for large `k`,
`log₂ R(k, k-t) + t + s ≤ k f(t/k, s/k) + 2` for all `t < k` and all `s`. -/
theorem corollary_12_2 (h10 : Theorem_10_1) :
    ∀ᶠ k : ℕ in atTop, ∀ t s : ℕ, t < k →
      Real.logb 2 (ramsey k (k - t)) + t + s ≤ k * ff etaA ((t : ℝ) / k) ((s : ℝ) / k) + 2 := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hle : 0 < Real.logb 2 (exp 1) := Real.logb_pos (by norm_num) (by
    have := Real.exp_one_gt_d9; linarith)
  set γ₀ := 40 * etaA / Real.logb 2 (exp 1)
  have hγ₀ : 0 < γ₀ := div_pos (by unfold etaA; norm_num) hle
  filter_upwards [h10 γ₀ hγ₀, eventually_ge_atTop 1] with k h10k hk1
  intro t s htk
  have hk : (0 : ℝ) < k := by exact_mod_cast hk1
  set x := (t : ℝ) / k
  have hxk : (t : ℝ) = k * x := by simp only [x]; field_simp
  have hsk : (s : ℝ) = k * ((s : ℝ) / k) := by field_simp
  have hES := logb_ramsey_le_ES htk
  have hx1 : x < 1 := by simp only [x]; rw [div_lt_one hk]; exact_mod_cast htk
  have hx0 : 0 ≤ x := by positivity
  -- `γ = (k - t)/(2k - t) = (1-x)/(2-x)`
  set γ := (1 - x) / (2 - x)
  have hγ : ((k - t : ℕ) : ℝ) / (k + (k - t : ℕ)) = γ := by
    rw [Nat.cast_sub htk.le]; simp only [γ, x]; field_simp; ring
  unfold ff
  split_ifs with h34
  · -- `x < 3/4`: the Erdős–Szekeres bound
    calc Real.logb 2 (ramsey k (k - t)) + t + s
        ≤ k * ((2 - x) * h2 (1 / (2 - x))) + k * x + k * ((s : ℝ) / k) := by
          rw [← hxk, ← hsk]; linarith
      _ = k * f1 x ((s : ℝ) / k) := by unfold f1; ring
      _ ≤ k * f1 x ((s : ℝ) / k) + 2 := by linarith
  · push Not at h34
    unfold f2
    by_cases hγγ : γ₀ ≤ γ
    · -- Theorem 10.1
      have hγ5 : γ ≤ 1 / 5 := by
        simp only [γ]; rw [div_le_iff₀ (by linarith)]; linarith
      have h := h10k (k - t) (by rw [hγ]; exact hγγ) (by rw [hγ]; exact hγ5)
      rw [hγ] at h
      have hR : (0 : ℝ) < ramsey k (k - t) := by
        have := one_le_ramsey (k := k) (m := k - t) (by omega) (by omega); exact_mod_cast this
      have hC : (0 : ℝ) < (k + (k - t)).choose (k - t) := by exact_mod_cast Nat.choose_pos (by omega)
      have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) hR h
      rw [Real.logb_mul (exp_pos _).ne' hC.ne'] at hlog
      have hle' : Real.logb 2 (exp (-γ * k / 40 + 1)) = (-γ * k / 40 + 1) / Real.log 2 := by
        rw [Real.logb, Real.log_exp]
      rw [hle'] at hlog
      -- `log₂ C(2k-t, k-t) ≤ k (2-x) h(1/(2-x))`
      have hC2 : Real.logb 2 ((k + (k - t)).choose (k - t)) ≤
          k * ((2 - x) * h2 (1 / (2 - x))) := by
        have h2' := logb_choose_le (a := k + (k - t)) (b := k - t) (by omega)
        refine h2'.trans (le_of_eq ?_)
        have hc : ((k + (k - t) : ℕ) : ℝ) = 2 * k - t := by
          rw [Nat.cast_add, Nat.cast_sub htk.le]; ring
        have hc' : ((k - t : ℕ) : ℝ) = k - t := by rw [Nat.cast_sub htk.le]
        rw [hc, hc']
        have hpos : (0 : ℝ) < 2 * k - t := by
          have : (t : ℝ) < k := by exact_mod_cast htk
          linarith
        have e2 : (2 : ℝ) - x = (2 * k - t) / k := by simp only [x]; field_simp
        have e0 : 1 / (2 - x) = k / (2 * k - t) := by rw [e2, one_div_div]
        have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - x) := by
          rw [e0, one_sub_div hpos.ne']; congr 1; ring
        rw [e1, h2_symm, e2]
        field_simp
      have hlog2e : Real.logb 2 (exp 1) = 1 / Real.log 2 := by
        rw [Real.logb, Real.log_exp]
      have e2 : (-γ * k / 40 + 1) / Real.log 2 = -(Real.logb 2 (exp 1) / 40 * γ) * k +
          Real.logb 2 (exp 1) := by
        rw [hlog2e]; field_simp
      rw [e2] at hlog
      have hetaA : 0 ≤ etaA := by unfold etaA; norm_num
      have hl2e : Real.logb 2 (exp 1) ≤ 2 := by
        rw [hlog2e, div_le_iff₀ hl2]
        have := Real.log_two_gt_d9; linarith
      calc Real.logb 2 (ramsey k (k - t)) + t + s
          ≤ -(Real.logb 2 (exp 1) / 40 * γ) * k + Real.logb 2 (exp 1) +
              k * ((2 - x) * h2 (1 / (2 - x))) + k * x + k * ((s : ℝ) / k) := by
            rw [← hxk, ← hsk]; linarith
        _ = k * (x + (s : ℝ) / k + (2 - x) * h2 (1 / (2 - x)) - Real.logb 2 (exp 1) / 40 *
              ((1 - x) / (2 - x)) + etaA) + Real.logb 2 (exp 1) - k * etaA := by ring
        _ ≤ _ := by
            have : 0 ≤ k * etaA := mul_nonneg hk.le hetaA
            linarith
    · -- `γ < γ₀`: then `f₁ ≤ f₂`, and the Erdős–Szekeres bound suffices
      push Not at hγγ
      have : Real.logb 2 (exp 1) / 40 * γ ≤ etaA := by
        have := mul_lt_mul_of_pos_left hγγ (show 0 < Real.logb 2 (exp 1) / 40 by positivity)
        have e : Real.logb 2 (exp 1) / 40 * γ₀ = etaA := by
          simp only [γ₀]; field_simp
        linarith
      have hetaA : 0 ≤ etaA := by unfold etaA; norm_num
      calc Real.logb 2 (ramsey k (k - t)) + t + s
          ≤ k * ((2 - x) * h2 (1 / (2 - x))) + k * x + k * ((s : ℝ) / k) := by
            rw [← hxk, ← hsk]; linarith
        _ ≤ k * ((2 - x) * h2 (1 / (2 - x))) + k * x + k * ((s : ℝ) / k) +
              k * (etaA - Real.logb 2 (exp 1) / 40 * γ) := by
            have : 0 ≤ etaA - Real.logb 2 (exp 1) / 40 * γ := by linarith
            have := mul_nonneg hk.le this
            linarith
        _ = k * (x + (s : ℝ) / k + (2 - x) * h2 (1 / (2 - x)) - Real.logb 2 (exp 1) / 40 *
              ((1 - x) / (2 - x)) + etaA) := by ring
        _ ≤ _ := by linarith

/-- `k g(t/k, s/k) = k log₂(5/2) + t log₂(5/3) + s log₂(2(s+t)/(5s))`. -/
theorem k_mul_gg {k : ℕ} (hk : 0 < k) (t s : ℕ) :
    k * gg ((t : ℝ) / k) ((s : ℝ) / k) = k * Real.logb 2 (5 / 2) + t * Real.logb 2 (5 / 3) +
      s * Real.logb 2 (2 * (s + t) / (5 * s)) := by
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  unfold gg
  rcases Nat.eq_zero_or_pos s with rfl | hs
  · simp; field_simp
  have hsR : (0 : ℝ) < s := by exact_mod_cast hs
  have e : 2 * ((t : ℝ) / k + s / k) / (5 * (s / k)) = 2 * (s + t) / (5 * s) := by
    field_simp; ring
  rw [e]
  field_simp

/-- [paper: Theorem 1.1] from Theorem 10.1 and Lemma 12.3. -/
theorem diagonal_ramsey_of (h10 : Theorem_10_1) (h123 : Lemma_12_3) :
    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (ramsey k k : ℝ) ≤ (4 - ε) ^ k := by
  set c : ℝ := 2 - 1 / 4096
  have hc : (2 : ℝ) ^ c < 4 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num]
    exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
  refine ⟨4 - 2 ^ c, by linarith, ?_⟩
  have hη : (0 : ℝ) < 1 / 16384 := by norm_num
  filter_upwards [sec11 hη, corollary_12_2 h10, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) 2 (show (0 : ℝ) < 1 / 16384 by norm_num)] with
    k h11 h12 hk1 hk2
  simp only [Real.rpow_zero, mul_one] at hk2
  obtain ⟨t, s, htk, hs, hg, hf⟩ := h11
  have hk : (0 : ℝ) < k := by exact_mod_cast hk1
  have hR : (0 : ℝ) < ramsey k k := by
    have := one_le_ramsey (k := k) (m := k) hk1 hk1; exact_mod_cast this
  -- the two bounds
  have hg' : Real.logb 2 (ramsey k k) ≤ k * gg ((t : ℝ) / k) ((s : ℝ) / k) + 1 / 16384 * k := by
    rw [k_mul_gg hk1]; exact hg
  have hf' : Real.logb 2 (ramsey k k) ≤ k * ff etaA ((t : ℝ) / k) ((s : ℝ) / k) + 2 +
      1 / 16384 * k := by
    have := h12 t s htk; linarith
  -- Lemma 12.3 at `x = t/k ∈ [0, 1]`, `y = s/k ∈ [0, 3/4]`
  have hx0 : 0 ≤ (t : ℝ) / k := by positivity
  have hx1 : (t : ℝ) / k ≤ 1 := by rw [div_le_one hk]; exact_mod_cast htk.le
  have hy0 : 0 ≤ (s : ℝ) / k := by positivity
  have hy1 : (s : ℝ) / k ≤ 3 / 4 := by
    rw [div_le_iff₀ hk]
    have : (t : ℝ) ≤ k := by exact_mod_cast htk.le
    linarith
  have hmin := h123 _ _ hx0 hx1 hy0 hy1
  have hlog : Real.logb 2 (ramsey k k) ≤ c * k := by
    rcases min_le_iff.1 (le_refl (min (ff etaA ((t : ℝ) / k) ((s : ℝ) / k))
      (gg ((t : ℝ) / k) ((s : ℝ) / k)))) with h | h
    · have : min (ff etaA ((t : ℝ) / k) ((s : ℝ) / k)) (gg ((t : ℝ) / k) ((s : ℝ) / k)) =
          ff etaA ((t : ℝ) / k) ((s : ℝ) / k) := le_antisymm (min_le_left _ _) h
      rw [this] at hmin
      have := mul_le_mul_of_nonneg_left hmin hk.le
      simp only [c]; nlinarith
    · have : min (ff etaA ((t : ℝ) / k) ((s : ℝ) / k)) (gg ((t : ℝ) / k) ((s : ℝ) / k)) =
          gg ((t : ℝ) / k) ((s : ℝ) / k) := le_antisymm (min_le_right _ _) h
      rw [this] at hmin
      have := mul_le_mul_of_nonneg_left hmin hk.le
      simp only [c]; nlinarith
  -- convert back from `log₂`
  calc (ramsey k k : ℝ) = 2 ^ Real.logb 2 (ramsey k k) := (Real.rpow_logb (by norm_num)
        (by norm_num) hR).symm
    _ ≤ 2 ^ (c * k) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hlog
    _ = (2 ^ c) ^ k := by rw [Real.rpow_mul (by norm_num), Real.rpow_natCast]
    _ = (4 - (4 - 2 ^ c)) ^ k := by ring

end ExponentialRamsey
