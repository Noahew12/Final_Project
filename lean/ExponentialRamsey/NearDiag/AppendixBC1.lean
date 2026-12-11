/-
# Appendices B and C, part 1: identities and reductions

* `T_eq`, `gstarB_sub`, `gstarC_sub`, `fstar_eq`: the functions in Lemmas 13.7/13.8 in terms
  of `θ = γ/(1-γ)` and `xlog`.
* `gstar_mono`, `fstar_anti`: [paper: Observation B.1].
* `f_cell`: the reduction of the `f*` bound on `[θ₁, θ₂]` to the endpoints.
* `gB_tangent`, `gibbs`: the reductions of the `G*` bound in Lemma 13.7.
* `mC_le`: the reduction of the `G*` bound in Lemma 13.8 to `γ = 9/19`.
-/
import ExponentialRamsey.NearDiag.AppendixBC0

namespace ExponentialRamsey

open Real Set

theorem xlog_zero : xlog 0 = 0 := by simp [xlog]

/-- `h*(γ)/(1-γ) = xlog(1+θ) - xlog θ` with `θ = γ/(1-γ)`. -/
theorem T_eq {γ : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    hE γ / (1 - γ) = xlog (1 + γ / (1 - γ)) - xlog (γ / (1 - γ)) := by
  have h1' : 0 < 1 - γ := by linarith
  have e1 : 1 + γ / (1 - γ) = 1 / (1 - γ) := by field_simp; ring
  rw [e1]
  unfold hE xlog
  rw [Real.log_div (by positivity) h1'.ne', Real.log_div h0.ne' h1'.ne', Real.log_one]
  field_simp
  ring

/-- `y log(c (x+y)/y) = y log c + y log(x+y) - xlog y` for `c > 0`, `x + y > 0`, `y ≥ 0`. -/
theorem ylog_split {c x y : ℝ} (hc : 0 < c) (hxy : 0 < x + y) (hy : 0 ≤ y) :
    y * Real.log (c * (x + y) / y) = y * Real.log c + y * Real.log (x + y) - xlog y := by
  rcases hy.lt_or_eq with hy | hy
  · unfold xlog
    rw [Real.log_div (by positivity) hy.ne', Real.log_mul hc.ne' hxy.ne']; ring
  · rw [← hy]; simp [xlog]

/-- Lemma 13.7, the `G*` side: `G*_{γ,γ}(x,y) - h*(γ)/(1-γ) = (1-x) log(1-γ) + y log(γ(x+y)/y)`. -/
theorem gstarB_sub {γ x y : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    Gstar γ γ x y - hE γ / (1 - γ) = (1 - x) * Real.log (1 - γ) + y * Real.log (γ * (x + y) / y) := by
  have h1' : 0 < 1 - γ := by linarith
  unfold Gstar hE
  rw [Real.log_div one_ne_zero h0.ne', Real.log_div one_ne_zero h1'.ne', Real.log_one]
  field_simp
  ring

/-- `m(θ) = θ log(5/2) + xlog θ - xlog(1+θ)`. -/
noncomputable def mC (θ : ℝ) : ℝ := θ * Real.log (5 / 2) + xlog θ - xlog (1 + θ)

/-- Lemma 13.8, the `G*` side. -/
theorem gstarC_sub {γ x y : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    Gstar (2 / 5) γ x y - hE γ / (1 - γ) =
      mC (γ / (1 - γ)) + x * Real.log (5 / 3) + y * Real.log (2 / 5 * (x + y) / y) := by
  have h1' : 0 < 1 - γ := by linarith
  rw [T_eq h0 h1]
  unfold Gstar mC
  have e1 : (1 : ℝ) / (2 / 5) = 5 / 2 := by norm_num
  have e2 : (1 : ℝ) / (1 - 2 / 5) = 5 / 3 := by norm_num
  rw [e1, e2]
  ring

/-- `f*_{ν,θ}(x, y) = (x+y) log(1/ν) + xlog(θ+u) - xlog θ - xlog u` with `u = 1 - x`. -/
theorem fstar_eq {ν θ x y : ℝ} (hθ : 0 < θ) (hx : x ≤ 1) :
    fstar ν θ x y = (x + y) * Real.log (1 / ν) + xlog (θ + (1 - x)) - xlog θ - xlog (1 - x) := by
  unfold fstar hE xlog
  have hu : 0 ≤ 1 - x := by linarith
  have hs : 0 < θ + (1 - x) := by linarith
  have e1 : 1 + θ - x = θ + (1 - x) := by ring
  rw [e1]
  have e2 : 1 - θ / (θ + (1 - x)) = (1 - x) / (θ + (1 - x)) := by field_simp; ring
  rw [e2]
  rcases hu.lt_or_eq with hu | hu
  · rw [Real.log_div hθ.ne' hs.ne', Real.log_div hu.ne' hs.ne']
    field_simp
    ring
  · rw [← hu]
    simp only [zero_div, Real.log_zero, mul_zero, sub_zero, add_zero, zero_mul]
    rw [Real.log_div hθ.ne' hθ.ne']
    ring

/-- [paper: Observation B.1(a)] `G*` is increasing in `x`. -/
theorem gstar_mono {μ γ x x' y : ℝ} (hμ0 : 0 < μ) (hμ1 : μ < 1) (hx0 : 0 ≤ x) (hxx' : x ≤ x')
    (hy : 0 ≤ y) (hxy : 0 < x + y) : Gstar μ γ x y ≤ Gstar μ γ x' y := by
  unfold Gstar
  have h1 : 0 ≤ Real.log (1 / (1 - μ)) := by
    apply Real.log_nonneg; rw [le_div_iff₀ (by linarith)]; linarith
  have h2 : x * Real.log (1 / (1 - μ)) ≤ x' * Real.log (1 / (1 - μ)) :=
    mul_le_mul_of_nonneg_right hxx' h1
  rcases hy.lt_or_eq with hy | hy
  · have h3 : Real.log (μ * (x + y) / y) ≤ Real.log (μ * (x' + y) / y) := by
      apply Real.log_le_log (by positivity)
      apply div_le_div_of_nonneg_right _ hy.le
      nlinarith
    nlinarith [mul_le_mul_of_nonneg_left h3 hy.le]
  · rw [← hy]; simp only [zero_mul, add_zero]; linarith

/-- The function `ψ(u) = xlog(θ+u) - xlog u - u L` is monotone on `[0, 1/2]` when
`L ≤ log((θ+u)/u)` there, i.e. when `ν(1 + 2θ) ≥ 1` (`L = log(1/ν)`). -/
theorem psiB_mono {θ ν : ℝ} (hθ : 0 < θ) (hν0 : 0 < ν) (hν : 1 ≤ ν * (1 + 2 * θ)) :
    MonotoneOn (fun u => xlog (θ + u) - xlog u - u * Real.log (1 / ν)) (Icc 0 (1 / 2)) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc 0 (1 / 2))
  · have hc : Continuous fun u : ℝ => xlog (θ + u) - xlog u - u * Real.log (1 / ν) := by
      unfold xlog
      exact ((Real.continuous_mul_log.comp (continuous_const.add continuous_id)).sub
        Real.continuous_mul_log).sub (continuous_id.mul continuous_const)
    exact hc.continuousOn
  · rw [interior_Icc]
    intro u hu
    have hu0 : u ≠ 0 := ne_of_gt hu.1
    have hθu : θ + u ≠ 0 := by linarith [hu.1]
    unfold xlog
    have h1 : DifferentiableAt ℝ (fun u : ℝ => (θ + u) * Real.log (θ + u)) u :=
      ((Real.hasDerivAt_mul_log hθu).comp u ((hasDerivAt_id u).const_add θ)).differentiableAt
    have h2 : DifferentiableAt ℝ (fun u : ℝ => u * Real.log u) u :=
      (Real.hasDerivAt_mul_log hu0).differentiableAt
    exact ((h1.sub h2).sub (differentiableAt_id.mul_const _)).differentiableWithinAt
  · rw [interior_Icc]
    intro u hu
    have hu0 : u ≠ 0 := ne_of_gt hu.1
    have hθu : θ + u ≠ 0 := by linarith [hu.1]
    have hd : HasDerivAt (fun u => xlog (θ + u) - xlog u - u * Real.log (1 / ν))
        ((Real.log (θ + u) + 1) * 1 - (Real.log u + 1) - 1 * Real.log (1 / ν)) u := by
      unfold xlog
      exact (((Real.hasDerivAt_mul_log hθu).comp u ((hasDerivAt_id u).const_add θ)).sub
        (Real.hasDerivAt_mul_log hu0)).sub ((hasDerivAt_id u).mul_const _)
    rw [hd.deriv]
    have hu' : 0 < u := hu.1
    have hu2 : u < 1 / 2 := hu.2
    -- `log((θ+u)/u) ≥ log(1/ν)`
    have h : 1 / ν ≤ (θ + u) / u := by
      rw [div_le_div_iff₀ hν0 hu']
      rcases le_total ν 1 with hν1 | hν1 <;> nlinarith
    have hl := Real.log_le_log (by positivity) h
    rw [Real.log_div (by linarith) hu0] at hl
    linarith

/-- [paper: Observation B.1(b)] `f*` is decreasing in `x` for `1/2 ≤ x ≤ 1`, when
`ν ≥ (1-γ)/(1+γ) = 1/(1+2θ)`. -/
theorem fstar_anti {ν θ x x' y : ℝ} (hθ : 0 < θ) (hν0 : 0 < ν) (hν : 1 ≤ ν * (1 + 2 * θ))
    (hx : 1 / 2 ≤ x) (hxx' : x ≤ x') (hx' : x' ≤ 1) : fstar ν θ x' y ≤ fstar ν θ x y := by
  rw [fstar_eq hθ hx', fstar_eq hθ (hxx'.trans hx')]
  have hm := psiB_mono hθ hν0 hν (show 1 - x' ∈ Icc (0 : ℝ) (1 / 2) by constructor <;> linarith)
    (show 1 - x ∈ Icc (0 : ℝ) (1 / 2) by constructor <;> linarith) (by linarith)
  simp only at hm
  nlinarith

/-- The reduction of the `f*` bound on an interval `[θ₁, θ₂]` of `θ` to its endpoints. -/
theorem f_cell {θ θ₁ θ₂ θ₀ c P u T : ℝ} (hθ₁ : 0 < θ₁) (hθ₁₂ : θ₁ < θ₂) (hθa : θ₁ ≤ θ)
    (hθb : θ ≤ θ₂) (hc : 0 ≤ c) (hcθ : c * θ₂ < 1) (hP : 0 ≤ P) (hu : 0 ≤ u) (hθ₀ : 0 < θ₀)
    (h₁ : P * (Real.log (1 + θ₀) + (θ₁ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₁)) + xlog (u + θ₁) -
      xlog u - (1 + θ₁) * Real.log (1 + θ₀) - (1 + θ₁) + (1 + θ₀) ≤ T)
    (h₂ : P * (Real.log (1 + θ₀) + (θ₂ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₂)) + xlog (u + θ₂) -
      xlog u - (1 + θ₂) * Real.log (1 + θ₀) - (1 + θ₂) + (1 + θ₀) ≤ T) :
    P * (Real.log (1 + θ) - Real.log (1 - c * θ)) + xlog (u + θ) - xlog u - xlog (1 + θ) ≤ T := by
  have hd : 0 < θ₂ - θ₁ := by linarith
  have hcθ' : c * θ ≤ c * θ₂ := mul_le_mul_of_nonneg_left hθb hc
  have hcθ₁ : c * θ₁ ≤ c * θ := mul_le_mul_of_nonneg_left hθa hc
  -- the tangent of `log(1+θ)` at `θ₀`
  have t1 : Real.log (1 + θ) ≤ Real.log (1 + θ₀) + (θ - θ₀) / (1 + θ₀) := by
    have := log_le_tangent (z := 1 + θ) (z₀ := 1 + θ₀) (by linarith) (by linarith)
    have e : (1 + θ) / (1 + θ₀) - 1 = (θ - θ₀) / (1 + θ₀) := by field_simp; ring
    linarith
  -- the chord of `-log(1 - cθ)`
  have t2 : -Real.log (1 - c * θ) ≤
      ((θ₂ - θ) * (-Real.log (1 - c * θ₁)) + (θ - θ₁) * (-Real.log (1 - c * θ₂))) / (θ₂ - θ₁) := by
    rcases hc.lt_or_eq with hc0 | hc0
    · have hconv : ConvexOn ℝ (Ioi (0 : ℝ)) (-Real.log) := strictConcaveOn_log_Ioi.concaveOn.neg
      have h := convex_chord hconv (a := 1 - c * θ₂) (b := 1 - c * θ₁) (x := 1 - c * θ)
        (show (0 : ℝ) < 1 - c * θ₂ by linarith) (show (0 : ℝ) < 1 - c * θ₁ by nlinarith)
        (by nlinarith) (by linarith) (by linarith)
      simp only [Pi.neg_apply] at h
      have e : ((1 - c * θ₁ - (1 - c * θ)) * -Real.log (1 - c * θ₂) +
          (1 - c * θ - (1 - c * θ₂)) * -Real.log (1 - c * θ₁)) / (1 - c * θ₁ - (1 - c * θ₂)) =
          ((θ₂ - θ) * (-Real.log (1 - c * θ₁)) + (θ - θ₁) * (-Real.log (1 - c * θ₂))) / (θ₂ - θ₁) := by
        have : c * (θ₂ - θ₁) ≠ 0 := by positivity
        rw [div_eq_div_iff (by nlinarith) hd.ne']
        ring
      linarith
    · rw [← hc0]; simp
  -- the chord of `xlog(u + θ)`
  have t3 := xlog_le_chord (a := u + θ₁) (b := u + θ₂) (x := u + θ) (by linarith) (by linarith)
    (by linarith) (by linarith) le_rfl le_rfl
  -- the tangent bound for `-xlog(1+θ)`
  have t4 := neg_xlog_le (s := 1 + θ) (s₀ := 1 + θ₀) (by linarith) (by linarith)
  have t12 : P * (Real.log (1 + θ) - Real.log (1 - c * θ)) ≤
      P * (Real.log (1 + θ₀) + (θ - θ₀) / (1 + θ₀) +
        ((θ₂ - θ) * (-Real.log (1 - c * θ₁)) + (θ - θ₁) * (-Real.log (1 - c * θ₂))) / (θ₂ - θ₁)) :=
    mul_le_mul_of_nonneg_left (by linarith) hP
  -- the bound is the convex combination of the endpoint values
  have key : P * (Real.log (1 + θ₀) + (θ - θ₀) / (1 + θ₀) +
      ((θ₂ - θ) * (-Real.log (1 - c * θ₁)) + (θ - θ₁) * (-Real.log (1 - c * θ₂))) / (θ₂ - θ₁)) +
      ((u + θ₂ - (u + θ)) * xlog (u + θ₁) + (u + θ - (u + θ₁)) * xlog (u + θ₂)) /
        (u + θ₂ - (u + θ₁)) - xlog u +
      (-(1 + θ) * Real.log (1 + θ₀) - (1 + θ) + (1 + θ₀)) =
      ((θ₂ - θ) * (P * (Real.log (1 + θ₀) + (θ₁ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₁)) +
          xlog (u + θ₁) - xlog u - (1 + θ₁) * Real.log (1 + θ₀) - (1 + θ₁) + (1 + θ₀)) +
        (θ - θ₁) * (P * (Real.log (1 + θ₀) + (θ₂ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₂)) +
          xlog (u + θ₂) - xlog u - (1 + θ₂) * Real.log (1 + θ₀) - (1 + θ₂) + (1 + θ₀))) /
        (θ₂ - θ₁) := by
    have : (1 : ℝ) + θ₀ ≠ 0 := by linarith
    have hd' : θ₂ - θ₁ ≠ 0 := hd.ne'
    rw [show u + θ₂ - (u + θ₁) = θ₂ - θ₁ by ring]
    field_simp
    ring
  have hfin : ((θ₂ - θ) * (P * (Real.log (1 + θ₀) + (θ₁ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₁)) +
          xlog (u + θ₁) - xlog u - (1 + θ₁) * Real.log (1 + θ₀) - (1 + θ₁) + (1 + θ₀)) +
        (θ - θ₁) * (P * (Real.log (1 + θ₀) + (θ₂ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₂)) +
          xlog (u + θ₂) - xlog u - (1 + θ₂) * Real.log (1 + θ₀) - (1 + θ₂) + (1 + θ₀))) /
        (θ₂ - θ₁) ≤ T := by
    rw [div_le_iff₀ hd]
    have := mul_le_mul_of_nonneg_left h₁ (show 0 ≤ θ₂ - θ by linarith)
    have := mul_le_mul_of_nonneg_left h₂ (show 0 ≤ θ - θ₁ by linarith)
    nlinarith
  have hxl : xlog (1 + θ) = (1 + θ) * Real.log (1 + θ) := rfl
  linarith

/-- The tangent at `e` for the concave function `γ ↦ a log(1-γ) + y log(γ W)`. -/
theorem gB_tangent {e γ a y W : ℝ} (he0 : 0 < e) (he1 : e < 1) (hγ0 : 0 < γ) (hγ1 : γ < 1)
    (ha : 0 ≤ a) (hy : 0 ≤ y) (hW : 0 < W) (hsign : (γ - e) * (y / e - a / (1 - e)) ≤ 0) :
    a * Real.log (1 - γ) + y * Real.log (γ * W) ≤ a * Real.log (1 - e) + y * Real.log (e * W) := by
  have t1 := log_le_tangent (z := γ) (z₀ := e) hγ0 he0
  have t2 := log_le_tangent (z := 1 - γ) (z₀ := 1 - e) (by linarith) (by linarith)
  rw [Real.log_mul hγ0.ne' hW.ne', Real.log_mul he0.ne' hW.ne']
  have h1 := mul_le_mul_of_nonneg_left t1 hy
  have h2 := mul_le_mul_of_nonneg_left t2 ha
  have e1 : y * (Real.log e + γ / e - 1) + a * (Real.log (1 - e) + (1 - γ) / (1 - e) - 1) =
      y * Real.log e + a * Real.log (1 - e) + (γ - e) * (y / e - a / (1 - e)) := by
    have : (1 : ℝ) - e ≠ 0 := by linarith
    field_simp; ring
  nlinarith

/-- Gibbs' inequality: `a log(1-γ) + y log γ ≤ xlog a + xlog y - xlog(a+y)`. -/
theorem gibbs {a y γ : ℝ} (ha : 0 ≤ a) (hy : 0 < y) (hγ0 : 0 < γ) (hγ1 : γ < 1) :
    a * Real.log (1 - γ) + y * Real.log γ ≤ xlog a + xlog y - xlog (a + y) := by
  unfold xlog
  have hay : 0 < a + y := by linarith
  have hγ1' : 0 < 1 - γ := by linarith
  have h2 := Real.log_le_sub_one_of_pos (show 0 < γ * (a + y) / y by positivity)
  rw [Real.log_div (by positivity) hy.ne', Real.log_mul hγ0.ne' hay.ne'] at h2
  have h2' := mul_le_mul_of_nonneg_left h2 hy.le
  have e2 : y * (γ * (a + y) / y - 1) = γ * (a + y) - y := by field_simp
  rcases ha.lt_or_eq with ha | ha
  · have hpos : 0 < (1 - γ) * (a + y) := by positivity
    have h1 := Real.log_le_sub_one_of_pos (show 0 < (1 - γ) * (a + y) / a by positivity)
    rw [Real.log_div hpos.ne' ha.ne', Real.log_mul hγ1'.ne' hay.ne'] at h1
    have h1' := mul_le_mul_of_nonneg_left h1 ha.le
    have e1 : a * ((1 - γ) * (a + y) / a - 1) = (1 - γ) * (a + y) - a := by field_simp
    rw [add_mul]
    nlinarith
  · rw [← ha]
    have hl : Real.log γ < 0 := Real.log_neg hγ0 hγ1
    simp only [zero_mul, zero_add, Real.log_zero, mul_zero, zero_sub]
    nlinarith

/-- `m(θ) ≤ m(9/10)` for `2/3 ≤ θ ≤ 9/10` (`m` is increasing for `θ ≥ 2/3`). -/
theorem mC_le {θ : ℝ} (h1 : 2 / 3 ≤ θ) (h2 : θ ≤ 9 / 10) : mC θ ≤ mC (9 / 10) := by
  have hmono : MonotoneOn mC (Icc (2 / 3) (9 / 10)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · have : Continuous mC := by
        unfold mC xlog
        exact ((continuous_id.mul continuous_const).add Real.continuous_mul_log).sub
          (Real.continuous_mul_log.comp (continuous_const.add continuous_id))
      exact this.continuousOn
    · rw [interior_Icc]
      intro t ht
      have ht0 : t ≠ 0 := by linarith [ht.1]
      have ht1 : 1 + t ≠ 0 := by linarith [ht.1]
      unfold mC xlog
      exact (((differentiableAt_id.mul_const _).add (Real.hasDerivAt_mul_log ht0).differentiableAt).sub
        ((Real.hasDerivAt_mul_log ht1).comp t ((hasDerivAt_id t).const_add 1)).differentiableAt).differentiableWithinAt
    · rw [interior_Icc]
      intro t ht
      have ht0 : t ≠ 0 := by linarith [ht.1]
      have ht1 : 1 + t ≠ 0 := by linarith [ht.1]
      have hd : HasDerivAt mC (1 * Real.log (5 / 2) + (Real.log t + 1) - (Real.log (1 + t) + 1) * 1) t := by
        unfold mC xlog
        exact (((hasDerivAt_id t).mul_const _).add (Real.hasDerivAt_mul_log ht0)).sub
          ((Real.hasDerivAt_mul_log ht1).comp t ((hasDerivAt_id t).const_add 1))
      rw [hd.deriv]
      have ht' : 2 / 3 < t := ht.1
      have h : Real.log (1 + t) ≤ Real.log (5 / 2) + Real.log t := by
        rw [← Real.log_mul (by norm_num) (by linarith)]
        exact Real.log_le_log (by linarith) (by linarith)
      linarith
  exact hmono ⟨h1, h2⟩ ⟨by norm_num, by norm_num⟩ h2

end ExponentialRamsey
