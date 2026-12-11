/-
# Appendices B and C, part 0: tools and reductions

The numerical Lemmas 13.7 and 13.8 are proved as in the paper: we choose a line `x = x₀(y)`, use
[paper: Observation B.1] (`G*` is increasing in `x`, `f*` is decreasing in `x` for `x ≥ 1/2`)
to reduce to the line, and check the two bounds on the line. The checks on the line still
depend on `γ`; we reduce them to finitely many one-variable checks as follows (writing
`θ = γ/(1-γ)`, `u = 1 - x` and `xlog t = t log t`):

* `f* - h*(γ)/(1-γ) = (x+y) log(1/ν) + xlog(θ+u) - xlog(u) - xlog(1+θ)`, where
  `log(1/ν) = log(1+θ) - log(1 - cθ)` (`c = 1/40` in Lemma 13.7, `c = 0` in Lemma 13.8).
  On an interval `θ ∈ [θ₁, θ₂]` we bound `log(1+θ)` and `-xlog(1+θ)` by tangents, and the convex
  functions `-log(1 - cθ)` and `xlog(θ+u)` by chords; the result is affine in `θ`, so it
  suffices to check the endpoints `θ₁, θ₂` (`f_cell`).
* In Lemma 13.7, `G* - h*(γ)/(1-γ) = (1-x) log(1-γ) + y log(γ(x+y)/y)` is concave in `γ`; we
  bound it by its value at `γ = 1/5` or `γ = 2/5` (where the tangent has the right sign), or by
  Gibbs' inequality `a log(1-γ) + y log γ ≤ a log(a/(a+y)) + y log(y/(a+y))`.
* In Lemma 13.8, `G* - h*(γ)/(1-γ) = m(θ) + x log(5/3) + y log(2(x+y)/(5y))` with
  `m(θ) = θ log(5/2) + xlog θ - xlog(1+θ)` increasing for `θ ≥ 2/3`, so `γ = 9/19` is the
  worst case.

The resulting one-variable inequalities are checked piecewise (in `AppendixB.lean`,
`AppendixC.lean`) using the "shape" lemmas below: on each piece every logarithm is replaced by a
tangent or chord bound, which leaves a convex quadratic, checked at the two endpoints
(with certified rational bounds for the logarithms of the anchor points).
-/
import ExponentialRamsey.NearDiag.Sec13b
import ExponentialRamsey.Diag.AppendixA

namespace ExponentialRamsey

open Real Set

/-- `xlog t = t log t`. -/
noncomputable def xlog (t : ℝ) : ℝ := t * Real.log t

/-! ### Elementary bounds -/

/-- The chord bound for a convex function. -/
theorem convex_chord {f : ℝ → ℝ} {D : Set ℝ} (hf : ConvexOn ℝ D f) {a b x : ℝ} (ha : a ∈ D)
    (hb : b ∈ D) (hab : a < b) (hax : a ≤ x) (hxb : x ≤ b) :
    f x ≤ ((b - x) * f a + (x - a) * f b) / (b - a) := by
  have hba : 0 < b - a := by linarith
  have h := hf.2 ha hb (show 0 ≤ (b - x) / (b - a) by positivity)
    (show 0 ≤ (x - a) / (b - a) by apply div_nonneg <;> linarith)
    (by field_simp; ring)
  simp only [smul_eq_mul] at h
  have e : (b - x) / (b - a) * a + (x - a) / (b - a) * b = x := by field_simp; ring
  rw [e] at h
  calc f x ≤ (b - x) / (b - a) * f a + (x - a) / (b - a) * f b := h
    _ = _ := by field_simp

/-- The chord bound for `xlog` on `[a, b] ⊆ [0, ∞)`, with upper bounds `A ≥ xlog a`,
`B ≥ xlog b`. -/
theorem xlog_le_chord {a b x A B : ℝ} (ha : 0 ≤ a) (hab : a < b) (hax : a ≤ x) (hxb : x ≤ b)
    (hA : xlog a ≤ A) (hB : xlog b ≤ B) :
    xlog x ≤ ((b - x) * A + (x - a) * B) / (b - a) := by
  have h := convex_chord (f := xlog) Real.convexOn_mul_log (show a ∈ Ici (0 : ℝ) from ha)
    (show b ∈ Ici (0 : ℝ) by simp; linarith) hab hax hxb
  refine h.trans ?_
  apply div_le_div_of_nonneg_right _ (by linarith)
  have h1 := mul_le_mul_of_nonneg_left hA (show 0 ≤ b - x by linarith)
  have h2 := mul_le_mul_of_nonneg_left hB (show 0 ≤ x - a by linarith)
  linarith

/-- `-xlog s ≤ -s log s₀ - s + s₀` (from `log s ≥ log s₀ + 1 - s₀/s`). -/
theorem neg_xlog_le {s s₀ : ℝ} (hs : 0 ≤ s) (hs₀ : 0 < s₀) :
    -xlog s ≤ -s * Real.log s₀ - s + s₀ := by
  unfold xlog
  rcases hs.lt_or_eq with hs | hs
  · have h := Real.one_sub_inv_le_log_of_pos (show 0 < s / s₀ by positivity)
    rw [Real.log_div hs.ne' hs₀.ne', inv_div] at h
    have := mul_le_mul_of_nonneg_left h hs.le
    have e : s * (1 - s₀ / s) = s - s₀ := by field_simp
    linarith
  · rw [← hs]; simp; linarith

/-- `y log w ≤ y (log w₀ + w/w₀ - 1)` for `y ≥ 0`. -/
theorem mul_log_le_tangent {y w w₀ : ℝ} (hy : 0 ≤ y) (hw : 0 < w) (hw₀ : 0 < w₀) :
    y * Real.log w ≤ y * (Real.log w₀ + w / w₀ - 1) :=
  mul_le_mul_of_nonneg_left (log_le_tangent hw hw₀) hy

/-- A convex quadratic bounded at the endpoints of an interval is bounded on it. -/
theorem quad_endpoints {q₀ q₁ q₂ T y₁ y₂ y : ℝ} (hq₂ : 0 ≤ q₂)
    (h₁ : q₀ + q₁ * y₁ + q₂ * y₁ ^ 2 ≤ T) (h₂ : q₀ + q₁ * y₂ + q₂ * y₂ ^ 2 ≤ T)
    (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) : q₀ + q₁ * y + q₂ * y ^ 2 ≤ T := by
  -- `Q(y) ≤` the chord, which is `≤ T`
  have hprod : 0 ≤ (y - y₁) * (y₂ - y) := mul_nonneg (by linarith) (by linarith)
  have hchord : q₀ + q₁ * y + q₂ * y ^ 2 ≤
      q₀ + q₁ * y + q₂ * ((y₁ + y₂) * y - y₁ * y₂) := by nlinarith
  have e : q₀ + q₁ * y + q₂ * ((y₁ + y₂) * y - y₁ * y₂) =
      (q₀ - q₂ * y₁ * y₂) + (q₁ + q₂ * (y₁ + y₂)) * y := by ring
  have e₁ : q₀ + q₁ * y₁ + q₂ * y₁ ^ 2 = (q₀ - q₂ * y₁ * y₂) + (q₁ + q₂ * (y₁ + y₂)) * y₁ := by
    ring
  have e₂ : q₀ + q₁ * y₂ + q₂ * y₂ ^ 2 = (q₀ - q₂ * y₁ * y₂) + (q₁ + q₂ * (y₁ + y₂)) * y₂ := by
    ring
  rw [e₁] at h₁; rw [e₂] at h₂
  have := affine_le h₁ h₂ hy₁ hy₂
  linarith

/-- Logarithms of `13`-smooth rationals. -/
theorem log_smooth (a b c d e f : ℤ) :
    Real.log ((2 : ℝ) ^ a * 3 ^ b * 5 ^ c * 7 ^ d * 11 ^ e * 13 ^ f) =
      a * Real.log 2 + b * Real.log 3 + c * Real.log 5 + d * Real.log 7 + e * Real.log 11 +
        f * Real.log 13 := by
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_zpow, Real.log_zpow, Real.log_zpow,
    Real.log_zpow, Real.log_zpow, Real.log_zpow]

/-! ### Shape lemmas for the one-variable checks -/

/-- Shape A: `P₀ + P₁ y + y log(w₀' + w₁' y) - xlog y ≤ T` on `[y₁, y₂] ⊆ [0, ∞)`, using the
tangent of `log` at `w₀` and the bound `-xlog y ≤ -y log v₀ - y + v₀`. -/
theorem shapeA {P₀ P₁ p₀ p₁ w₀' w₁' w₀ Lw v₀ Lv T y₁ y₂ y : ℝ} (hP₀ : P₀ ≤ p₀) (hP₁ : P₁ ≤ p₁)
    (hw₁ : 0 ≤ w₁') (hwpos : 0 < w₀' + w₁' * y₁) (hw₀ : 0 < w₀) (hLw : Real.log w₀ ≤ Lw)
    (hv₀ : 0 < v₀) (hLv : Lv ≤ Real.log v₀) (hy₁0 : 0 ≤ y₁)
    (h₁ : (p₀ + v₀) + (p₁ + Lw - 1 + w₀' / w₀ - Lv - 1) * y₁ + (w₁' / w₀) * y₁ ^ 2 ≤ T)
    (h₂ : (p₀ + v₀) + (p₁ + Lw - 1 + w₀' / w₀ - Lv - 1) * y₂ + (w₁' / w₀) * y₂ ^ 2 ≤ T)
    (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) :
    P₀ + P₁ * y + y * Real.log (w₀' + w₁' * y) - xlog y ≤ T := by
  have hy0 : 0 ≤ y := le_trans hy₁0 hy₁
  have hw : 0 < w₀' + w₁' * y := by nlinarith
  have t1 := mul_log_le_tangent hy0 hw hw₀
  have t2 := neg_xlog_le hy0 hv₀
  have t3 : P₁ * y ≤ p₁ * y := mul_le_mul_of_nonneg_right hP₁ hy0
  have t4 : y * Real.log w₀ ≤ y * Lw := mul_le_mul_of_nonneg_left hLw hy0
  have t5 : y * Lv ≤ y * Real.log v₀ := mul_le_mul_of_nonneg_left hLv hy0
  have hq := quad_endpoints (div_nonneg hw₁ hw₀.le) h₁ h₂ hy₁ hy₂
  have e : y * (Real.log w₀ + (w₀' + w₁' * y) / w₀ - 1) =
      y * Real.log w₀ + (w₀' / w₀ - 1) * y + (w₁' / w₀) * y ^ 2 := by field_simp; ring
  rw [e] at t1
  nlinarith

/-- Shape B (Gibbs pieces): `xlog(a₀ + a₁ y) - xlog(s₀' + s₁ y) + y log(w₀' + w₁' y) ≤ T` on
`[y₁, y₂]`, with `a₁ < 0`, using the chord of `xlog` between `a(y₂)` and `a(y₁)`. -/
theorem shapeB {a₀ a₁ A₁ A₂ s₀' s₁ s₀ Ls w₀' w₁' w₀ Lw T y₁ y₂ y : ℝ} (ha₁ : a₁ < 0)
    (ha₂pos : 0 ≤ a₀ + a₁ * y₂) (hy₁₂ : y₁ < y₂) (hA₁ : xlog (a₀ + a₁ * y₁) ≤ A₁)
    (hA₂ : xlog (a₀ + a₁ * y₂) ≤ A₂) (hspos : 0 ≤ s₀' + s₁ * y₁) (hspos' : 0 ≤ s₀' + s₁ * y₂)
    (hs₀ : 0 < s₀) (hLs : Ls ≤ Real.log s₀)
    (hw₁ : 0 ≤ w₁') (hwpos : 0 < w₀' + w₁' * y₁) (hw₀ : 0 < w₀) (hLw : Real.log w₀ ≤ Lw)
    (hy₁0 : 0 ≤ y₁)
    (h₁ : (A₂ * (a₀ + a₁ * y₁) - A₁ * (a₀ + a₁ * y₂)) / (a₁ * (y₁ - y₂)) +
        (A₁ - A₂) / (a₁ * (y₁ - y₂)) * (a₀ + a₁ * y₁) -
        (s₀' + s₁ * y₁) * Ls - (s₀' + s₁ * y₁) + s₀ +
        y₁ * (Lw + (w₀' + w₁' * y₁) / w₀ - 1) ≤ T)
    (h₂ : (A₂ * (a₀ + a₁ * y₁) - A₁ * (a₀ + a₁ * y₂)) / (a₁ * (y₁ - y₂)) +
        (A₁ - A₂) / (a₁ * (y₁ - y₂)) * (a₀ + a₁ * y₂) -
        (s₀' + s₁ * y₂) * Ls - (s₀' + s₁ * y₂) + s₀ +
        y₂ * (Lw + (w₀' + w₁' * y₂) / w₀ - 1) ≤ T)
    (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) :
    xlog (a₀ + a₁ * y) - xlog (s₀' + s₁ * y) + y * Real.log (w₀' + w₁' * y) ≤ T := by
  have hy0 : 0 ≤ y := le_trans hy₁0 hy₁
  have hw : 0 < w₀' + w₁' * y := by nlinarith
  have hs : 0 ≤ s₀' + s₁ * y := by
    rcases le_total 0 s₁ with h | h <;> nlinarith
  -- chord of `xlog` on `[a(y₂), a(y₁)]`
  have hc := xlog_le_chord (a := a₀ + a₁ * y₂) (b := a₀ + a₁ * y₁) (x := a₀ + a₁ * y) ha₂pos
    (by nlinarith) (by nlinarith) (by nlinarith) hA₂ hA₁
  have e : ((a₀ + a₁ * y₁ - (a₀ + a₁ * y)) * A₂ + (a₀ + a₁ * y - (a₀ + a₁ * y₂)) * A₁) /
      (a₀ + a₁ * y₁ - (a₀ + a₁ * y₂)) =
      (A₂ * (a₀ + a₁ * y₁) - A₁ * (a₀ + a₁ * y₂)) / (a₁ * (y₁ - y₂)) +
        (A₁ - A₂) / (a₁ * (y₁ - y₂)) * (a₀ + a₁ * y) := by
    have : a₁ * (y₁ - y₂) ≠ 0 := by
      have : y₁ - y₂ ≠ 0 := by linarith
      exact mul_ne_zero ha₁.ne this
    field_simp; ring
  rw [e] at hc
  have t2 := neg_xlog_le hs hs₀
  have t2' : -(s₀' + s₁ * y) * Real.log s₀ ≤ -(s₀' + s₁ * y) * Ls := by
    have := mul_le_mul_of_nonneg_left hLs hs; linarith
  have t3 := mul_log_le_tangent hy0 hw hw₀
  have t4 : y * (Real.log w₀ + (w₀' + w₁' * y) / w₀ - 1) ≤ y * (Lw + (w₀' + w₁' * y) / w₀ - 1) :=
    mul_le_mul_of_nonneg_left (by linarith) hy0
  -- the bound is a convex quadratic in `y`
  set c₀ := (A₂ * (a₀ + a₁ * y₁) - A₁ * (a₀ + a₁ * y₂)) / (a₁ * (y₁ - y₂))
  set c₁ := (A₁ - A₂) / (a₁ * (y₁ - y₂))
  have hq := quad_endpoints (q₀ := c₀ + c₁ * a₀ - s₀' * Ls - s₀' + s₀)
    (q₁ := c₁ * a₁ - s₁ * Ls - s₁ + Lw + w₀' / w₀ - 1) (q₂ := w₁' / w₀) (T := T)
    (div_nonneg hw₁ hw₀.le) (by
      have : c₀ + c₁ * a₀ - s₀' * Ls - s₀' + s₀ + (c₁ * a₁ - s₁ * Ls - s₁ + Lw + w₀' / w₀ - 1) * y₁ +
          w₁' / w₀ * y₁ ^ 2 = c₀ + c₁ * (a₀ + a₁ * y₁) - (s₀' + s₁ * y₁) * Ls - (s₀' + s₁ * y₁) +
          s₀ + y₁ * (Lw + (w₀' + w₁' * y₁) / w₀ - 1) := by field_simp; ring
      rw [this]; exact h₁) (by
      have : c₀ + c₁ * a₀ - s₀' * Ls - s₀' + s₀ + (c₁ * a₁ - s₁ * Ls - s₁ + Lw + w₀' / w₀ - 1) * y₂ +
          w₁' / w₀ * y₂ ^ 2 = c₀ + c₁ * (a₀ + a₁ * y₂) - (s₀' + s₁ * y₂) * Ls - (s₀' + s₁ * y₂) +
          s₀ + y₂ * (Lw + (w₀' + w₁' * y₂) / w₀ - 1) := by field_simp; ring
      rw [this]; exact h₂) hy₁ hy₂
  have e2 : c₀ + c₁ * a₀ - s₀' * Ls - s₀' + s₀ + (c₁ * a₁ - s₁ * Ls - s₁ + Lw + w₀' / w₀ - 1) * y +
      w₁' / w₀ * y ^ 2 = c₀ + c₁ * (a₀ + a₁ * y) - (s₀' + s₁ * y) * Ls - (s₀' + s₁ * y) +
      s₀ + y * (Lw + (w₀' + w₁' * y) / w₀ - 1) := by field_simp; ring
  rw [e2] at hq
  have e3 : -(s₀' + s₁ * y) * Ls = -((s₀' + s₁ * y) * Ls) := by ring
  unfold xlog at *
  nlinarith

/-- Shape C (the `f*` checks): `K (p₀ + p₁ y) + xlog(u₀ + u₁ y + e) - xlog(u₀ + u₁ y) + c ≤ T`
on `[y₁, y₂]`, with `u₁ < 0`, `p₀ + p₁ y ≥ 0`, using the chord of `xlog` between the values at
the endpoints and the tangent bound for `-xlog`. -/
theorem shapeC {K Kb p₀ p₁ u₀ u₁ e c cb E₁ E₂ v₀ Lv T y₁ y₂ y : ℝ} (hK : K ≤ Kb)
    (hc : c ≤ cb) (hp : 0 ≤ p₀ + p₁ * y₁) (hp' : 0 ≤ p₀ + p₁ * y₂) (hu₁ : u₁ < 0)
    (hu₂pos : 0 ≤ u₀ + u₁ * y₂) (he : 0 ≤ e) (hy₁₂ : y₁ < y₂)
    (hE₁ : xlog (u₀ + u₁ * y₁ + e) ≤ E₁) (hE₂ : xlog (u₀ + u₁ * y₂ + e) ≤ E₂)
    (hv₀ : 0 < v₀) (hLv : Lv ≤ Real.log v₀)
    (h₁ : Kb * (p₀ + p₁ * y₁) + E₁ - (u₀ + u₁ * y₁) * Lv - (u₀ + u₁ * y₁) + v₀ + cb ≤ T)
    (h₂ : Kb * (p₀ + p₁ * y₂) + E₂ - (u₀ + u₁ * y₂) * Lv - (u₀ + u₁ * y₂) + v₀ + cb ≤ T)
    (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) :
    K * (p₀ + p₁ * y) + xlog (u₀ + u₁ * y + e) - xlog (u₀ + u₁ * y) + c ≤ T := by
  have hp0 : 0 ≤ p₀ + p₁ * y := by
    rcases le_total 0 p₁ with h | h <;> nlinarith
  have hu0 : 0 ≤ u₀ + u₁ * y := by nlinarith
  have hc' := xlog_le_chord (a := u₀ + u₁ * y₂ + e) (b := u₀ + u₁ * y₁ + e) (x := u₀ + u₁ * y + e)
    (by linarith) (by nlinarith) (by nlinarith) (by nlinarith) hE₂ hE₁
  have t2 := neg_xlog_le hu0 hv₀
  have t2' : -(u₀ + u₁ * y) * Real.log v₀ ≤ -(u₀ + u₁ * y) * Lv := by
    have := mul_le_mul_of_nonneg_left hLv hu0; linarith
  have t3 : K * (p₀ + p₁ * y) ≤ Kb * (p₀ + p₁ * y) := mul_le_mul_of_nonneg_right hK hp0
  -- everything is affine in `y`
  set Fy := fun z : ℝ => Kb * (p₀ + p₁ * z) +
    ((u₀ + u₁ * y₁ + e - (u₀ + u₁ * z + e)) * E₂ + (u₀ + u₁ * z + e - (u₀ + u₁ * y₂ + e)) * E₁) /
      (u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e)) - (u₀ + u₁ * z) * Lv - (u₀ + u₁ * z) + v₀ + cb
    with hFy
  have hden : u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e) ≠ 0 := by nlinarith
  have hFaff : ∀ z, Fy z = Fy 0 + (Fy 1 - Fy 0) * z := by
    intro z; simp only [hFy]; field_simp; ring
  have hF₁ : Fy y₁ ≤ T := by
    simp only [hFy]
    have : ((u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₁ + e)) * E₂ + (u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e)) * E₁) /
        (u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e)) = E₁ := by field_simp; ring
    rw [this]; linarith
  have hF₂ : Fy y₂ ≤ T := by
    simp only [hFy]
    have : ((u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e)) * E₂ + (u₀ + u₁ * y₂ + e - (u₀ + u₁ * y₂ + e)) * E₁) /
        (u₀ + u₁ * y₁ + e - (u₀ + u₁ * y₂ + e)) = E₂ := by field_simp; ring
    rw [this]; linarith
  have hFy' : Fy y ≤ T := by
    rw [hFaff] at hF₁ hF₂ ⊢
    exact affine_le hF₁ hF₂ hy₁ hy₂
  simp only [hFy] at hFy'
  unfold xlog at *
  nlinarith

end ExponentialRamsey
