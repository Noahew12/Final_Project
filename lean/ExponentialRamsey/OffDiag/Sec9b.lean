/-
# Section 9, part 2: Lemma 9.5

[paper: Lemma 9.5] If `n ≥ e^{-δk} C(k+ℓ, ℓ)` and `p₀ ≥ 1 - γ - η ≥ 1/2`, then at the end of the
Book Algorithm (run with `µ = γ`)
`|Y| ≥ e^{-δk + o(k)} (1-γ-η)^{γt/(1-γ)} ((1-γ-η)/(1-γ))^t exp(γt²/(2k)) C(k-t+ℓ, ℓ)`.

In the formal statement `|Y| (p₀ - 2ε^{1/2})^{s+t}` (the quantity bounded in `book_algorithm`)
takes the place of the final `|Y|` (Lemma 6.1), `y` is the initial size of `Y`, and the `o(k)`
is `-θk` for an arbitrary `θ > 0`.
-/
import ExponentialRamsey.OffDiag.Sec9a

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Lemma 9.5] -/
theorem lemma_9_5 {θ : ℝ} (hθ : 0 < θ) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ∀ γ δ η : ℝ, γ = (ℓ : ℝ) / (k + ℓ) → 0 ≤ η → 1 / 2 ≤ 1 - γ - η →
      ∀ t s : ℕ, ∀ β p y : ℝ, t ≤ k → s ≤ k → 0 < β → β ≤ γ →
        (s : ℝ) ≤ β / (1 - β) * t + Context.err85 k → 1 - γ - η ≤ p → p ≤ 1 →
        exp (-(δ * k)) * (k + ℓ).choose ℓ ≤ 6 * y →
        exp (-(δ * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - η) +
            t * Real.log ((1 - γ - η) / (1 - γ)) + γ * t ^ 2 / (2 * k)) *
          (k - t + ℓ).choose ℓ ≤ (p - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * y := by
  set θ₁ := θ / 3 with hθ₁
  have hθ₁0 : 0 < θ₁ := by positivity
  filter_upwards [pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hθ₁0, err85_mul_log_le hθ₁0,
    err85_nonneg, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) (1 / 2 + Real.log 6) hθ₁0] with
    k hpow hE hE0 hk1 hconst
  simp only [Real.rpow_zero, mul_one] at hconst
  intro ℓ γ δ η hγ hη hq t s β p y htk hsk hβ0 hβγ hs hp hp1 hn
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 ≤ γ := by rw [hγ]; positivity
  have hγ1 : γ < 1 := by linarith
  set q := 1 - γ - η with hqdef
  have hq0 : 0 < q := by linarith
  have hq1 : q ≤ 1 := by linarith
  have hlogq : Real.log q ≤ 0 := Real.log_nonpos hq0.le hq1
  have hlogq2 : -Real.log 2 ≤ Real.log q := by
    rw [← Real.log_inv]; exact Real.log_le_log (by norm_num) (by linarith)
  have hlog2 : Real.log 2 ≤ 2 := by have := Real.log_two_lt_d9; linarith
  -- step 1: `(p - 2ε^{1/2})^{s+t} ≥ p^{s+t} e^{-θ₁ k} ≥ q^{s+t} e^{-θ₁ k}`
  have h1 := hpow p (by linarith) hp1 (s + t) (by omega)
  have h2 : q ^ (s + t) ≤ p ^ (s + t) := pow_le_pow_left₀ hq0.le hp (s + t)
  -- step 2: `(s + t) log q ≥ γt/(1-γ) log q - θ₁ k + t log q`
  have h3 : γ * t / (1 - γ) * Real.log q - θ₁ * k + t * Real.log q ≤ ((s + t : ℕ) : ℝ) * Real.log q := by
    have hsγ : (s : ℝ) ≤ γ * t / (1 - γ) + Context.err85 k := by
      have : β / (1 - β) * t ≤ γ * t / (1 - γ) := by
        rw [div_mul_eq_mul_div, div_le_div_iff₀ (by linarith) (by linarith)]
        have ht0 : (0 : ℝ) ≤ t := Nat.cast_nonneg _
        nlinarith [mul_nonneg ht0 (sub_nonneg.2 hβγ)]
      linarith
    have ha : (γ * t / (1 - γ) + Context.err85 k) * Real.log q ≤ s * Real.log q :=
      mul_le_mul_of_nonpos_right hsγ hlogq
    have hb : -(θ₁ * k) ≤ Context.err85 k * Real.log q := by
      have hlk : 0 ≤ Real.log k := Real.log_nonneg hkR
      have : Context.err85 k * Real.log 2 ≤ Context.err85 k * (4 * Real.log k + 2) :=
        mul_le_mul_of_nonneg_left (by linarith) hE0
      nlinarith
    push_cast
    nlinarith
  have h3' : exp (γ * t / (1 - γ) * Real.log q - θ₁ * k + t * Real.log q) ≤ q ^ (s + t) := by
    rw [← Real.exp_log (pow_pos hq0 (s + t)), Real.log_pow]
    exact Real.exp_le_exp.2 h3
  -- step 3: Fact 9.6
  have h5 := fact_9_6 (ℓ := ℓ) hk1 htk
  rw [← hγ] at h5
  have hkl : ((k : ℝ) + ℓ) / k = (1 - γ)⁻¹ := by
    have := hk0.ne'
    rw [hγ]; field_simp; ring_nf; field_simp
  rw [hkl, inv_pow, ← Real.exp_log (show 0 < (1 - γ) ^ t by apply pow_pos; linarith),
    Real.log_pow, ← Real.exp_neg, ← Real.exp_add] at h5
  -- step 4: assemble
  have hlq : Real.log (q / (1 - γ)) = Real.log q - Real.log (1 - γ) :=
    Real.log_div hq0.ne' (by linarith)
  rw [hlq]
  set C' := ((k - t + ℓ).choose ℓ : ℝ)
  have hC'0 : 0 ≤ C' := Nat.cast_nonneg _
  set D := exp (-(↑t * Real.log (1 - γ)) + (γ * ↑t ^ 2 / (2 * ↑k) - 1 / 2)) with hD
  have hsplit : exp (-(δ * k) - θ * k + γ * t / (1 - γ) * Real.log q +
      t * (Real.log q - Real.log (1 - γ)) + γ * t ^ 2 / (2 * k)) * C' =
      exp (-(δ * k)) * (D * C') *
        exp (γ * t / (1 - γ) * Real.log q - θ₁ * k + t * Real.log q) * exp (-(θ₁ * k)) *
          exp (1 / 2 - θ₁ * k) := by
    have e : ∀ a b c d f : ℝ, exp a * (exp b * C') * exp c * exp d * exp f =
        exp (a + b + c + d + f) * C' := by
      intros; simp only [Real.exp_add]; ring
    rw [hD, e, show θ = 3 * θ₁ by rw [hθ₁]; ring]
    congr 2
    ring
  have h6 : exp (1 / 2 - θ₁ * k) ≤ 1 / 6 := by
    rw [show (1 : ℝ) / 6 = exp (-Real.log 6) by rw [Real.exp_neg, Real.exp_log (by norm_num)]; ring]
    exact Real.exp_le_exp.2 (by linarith)
  have hy : 0 ≤ y := by
    have : 0 ≤ exp (-(δ * k)) * (k + ℓ).choose ℓ := by positivity
    linarith
  rw [hsplit]
  calc exp (-(δ * k)) * (D * C') * exp (γ * t / (1 - γ) * Real.log q - θ₁ * k + t * Real.log q) *
        exp (-(θ₁ * k)) * exp (1 / 2 - θ₁ * k) ≤
      exp (-(δ * k)) * (k + ℓ).choose ℓ * q ^ (s + t) * exp (-(θ₁ * k)) * (1 / 6) := by
        gcongr
    _ ≤ 6 * y * q ^ (s + t) * exp (-(θ₁ * k)) * (1 / 6) := by gcongr
    _ = y * (q ^ (s + t) * exp (-(θ₁ * k))) := by ring
    _ ≤ y * (p ^ (s + t) * exp (-(θ₁ * k))) := by gcongr
    _ ≤ y * (p - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) := mul_le_mul_of_nonneg_left h1 hy
    _ = _ := by ring

end ExponentialRamsey
