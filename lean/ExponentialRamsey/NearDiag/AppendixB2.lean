/-
# Appendix B, part 2: the proof of Lemma 13.7

We use the line `x₀(y) = 117/200 + 11y/20` (the paper uses `x(y) = 4(y+1)/7`; with our
margin `1/1000` a slightly different line is more convenient). If `x ≤ x₀(y)` we bound `G*`
(Observation B.1(a)), otherwise `f*` (Observation B.1(b)).
-/
import ExponentialRamsey.NearDiag.AppendixB1

namespace ExponentialRamsey

open Real Set

/-- The `G*` bound on the line, for `0 ≤ y ≤ 3/4` and `1/5 ≤ γ ≤ 2/5`. -/
theorem lemma_13_7_G {γ y : ℝ} (hγ1 : 1 / 5 ≤ γ) (hγ2 : γ ≤ 2 / 5) (hy0 : 0 ≤ y) (hy1 : y ≤ 3 / 4) :
    (1 - (117 / 200 + 11 / 20 * y)) * Real.log (1 - γ) +
      y * Real.log (γ * ((117 / 200 + 11 / 20 * y) + y) / y) ≤ -21 / 1000 := by
  have hγ0 : 0 < γ := by linarith
  have hγl : γ < 1 := by linarith
  have ha : 0 ≤ 1 - (117 / 200 + 11 / 20 * y) := by linarith
  have eA : 1 - (117 / 200 + 11 / 20 * y) = (83 / 200 : ℝ) + (-11 / 20 : ℝ) * y := by ring
  have eW : (117 / 200 + 11 / 20 * y) + y = (117 / 200 : ℝ) + (31 / 20 : ℝ) * y := by ring
  rcases hy0.lt_or_eq with hy | hy
  swap
  · rw [← hy]
    have := Real.log_le_sub_one_of_pos (show 0 < 1 - γ by linarith)
    simp only [zero_mul, add_zero, mul_zero]
    nlinarith
  have hxy : 0 < (117 / 200 + 11 / 20 * y) + y := by linarith
  have hW : 0 < ((117 / 200 + 11 / 20 * y) + y) / y := by positivity
  have e1 : ∀ c : ℝ, c * ((117 / 200 + 11 / 20 * y) + y) / y =
      c * (((117 / 200 + 11 / 20 * y) + y) / y) := fun c => by rw [mul_div_assoc]
  rcases le_total y (9 / 100) with hya | hya
  · -- the tangent at `γ = 1/5`
    have t := gB_tangent (e := 1 / 5) (γ := γ) (a := 1 - (117 / 200 + 11 / 20 * y)) (y := y)
      (W := ((117 / 200 + 11 / 20 * y) + y) / y) (by norm_num) (by norm_num) hγ0 hγl ha hy.le hW
      (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by
        rw [sub_nonpos, div_le_div_iff₀ (by norm_num) (by norm_num)]; nlinarith))
    rw [← e1, ← e1] at t
    have hs := ylog_split (c := 1 / 5) (by norm_num) hxy hy.le
    have hc := chkGB1 hy.le hya
    rw [eA, eW] at t
    rw [eW] at hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 1 / 5 = 4 / 5 by norm_num] at t
    linarith
  rcases le_total y (21 / 100) with hyb | hyb
  · -- Gibbs' inequality
    have g := gibbs (a := 1 - (117 / 200 + 11 / 20 * y)) (y := y) (γ := γ) ha hy hγ0 hγl
    have hs := ylog_split (c := γ) hγ0 hxy hy.le
    have hc := chkGB2 hya hyb
    rw [eA] at g
    rw [eW] at hs
    rw [eA, eW]
    rw [show (83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + y = (83 / 200 : ℝ) + (9 / 20 : ℝ) * y by ring] at g
    linarith
  · -- the tangent at `γ = 2/5`
    have t := gB_tangent (e := 2 / 5) (γ := γ) (a := 1 - (117 / 200 + 11 / 20 * y)) (y := y)
      (W := ((117 / 200 + 11 / 20 * y) + y) / y) (by norm_num) (by norm_num) hγ0 hγl ha hy.le hW
      (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by
        rw [sub_nonneg, div_le_div_iff₀ (by norm_num) (by norm_num)]; nlinarith))
    rw [← e1, ← e1] at t
    have hs := ylog_split (c := 2 / 5) (by norm_num) hxy hy.le
    have hc := chkGB3 hyb hy1
    rw [eA, eW] at t
    rw [eW] at hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 2 / 5 = 3 / 5 by norm_num] at t
    linarith

/-- The `f*` bound on the line, for `0 ≤ y ≤ 3/4` and `1/4 ≤ θ ≤ 2/3`. -/
theorem lemma_13_7_F {θ y : ℝ} (hθ1 : 1 / 4 ≤ θ) (hθ2 : θ ≤ 2 / 3) (hy0 : 0 ≤ y) (hy1 : y ≤ 3 / 4) :
    ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) * (Real.log (1 + θ) - Real.log (1 - 1 / 40 * θ)) +
      xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + θ) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) -
      xlog (1 + θ) ≤ -21 / 1000 := by
  have hP : (0 : ℝ) ≤ (117 / 200 : ℝ) + (31 / 20 : ℝ) * y := by linarith
  have hu : (0 : ℝ) ≤ (83 / 200 : ℝ) + (-11 / 20 : ℝ) * y := by linarith
  set P : ℝ := (117 / 200 : ℝ) + (31 / 20 : ℝ) * y with hPdef
  rcases le_total θ (2 / 5) with h1 | h1
  · have c0 := chkFB00 hy0 hy1
    have c1 := chkFB01 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 25 / 77) + (1 / 4 - 25 / 77) / (1 + 25 / 77) -
      Real.log (1 - 1 / 40 * (1 / 4)))
    have m1 := mul_comm P (Real.log (1 + 25 / 77) + (2 / 5 - 25 / 77) / (1 + 25 / 77) -
      Real.log (1 - 1 / 40 * (2 / 5)))
    exact f_cell (θ₁ := 1 / 4) (θ₂ := 2 / 5) (θ₀ := 25 / 77) (by norm_num) (by norm_num) hθ1 h1
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  rcases le_total θ (11 / 20) with h2 | h2
  · have c0 := chkFB10 hy0 hy1
    have c1 := chkFB11 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 115 / 242) + (2 / 5 - 115 / 242) / (1 + 115 / 242) -
      Real.log (1 - 1 / 40 * (2 / 5)))
    have m1 := mul_comm P (Real.log (1 + 115 / 242) + (11 / 20 - 115 / 242) / (1 + 115 / 242) -
      Real.log (1 - 1 / 40 * (11 / 20)))
    exact f_cell (θ₁ := 2 / 5) (θ₂ := 11 / 20) (θ₀ := 115 / 242) (by norm_num) (by norm_num) h1 h2
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  · have c0 := chkFB20 hy0 hy1
    have c1 := chkFB21 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 115 / 189) + (11 / 20 - 115 / 189) / (1 + 115 / 189) -
      Real.log (1 - 1 / 40 * (11 / 20)))
    have m1 := mul_comm P (Real.log (1 + 115 / 189) + (2 / 3 - 115 / 189) / (1 + 115 / 189) -
      Real.log (1 - 1 / 40 * (2 / 3)))
    exact f_cell (θ₁ := 11 / 20) (θ₂ := 2 / 3) (θ₀ := 115 / 189) (by norm_num) (by norm_num) h2 hθ2
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)

/-- [paper: Lemma 13.7] -/
theorem lemma_13_7 : Lemma_13_7 := by
  intro γ x y hγ1 hγ2 hx0 hx1 hy0 hy1
  have hγ0 : 0 < γ := by linarith
  have hγl : γ < 1 := by linarith
  have hγ1' : 0 < 1 - γ := by linarith
  have hT : hE γ / (1 - γ) - 1 / 50 - 1 / 1000 = hE γ / (1 - γ) + -21 / 1000 := by ring
  rw [hT]
  rcases le_total x (117 / 200 + 11 / 20 * y) with hx | hx
  · -- the `G*` side
    refine (min_le_right _ _).trans ?_
    have hmono := gstar_mono (μ := γ) (γ := γ) (y := y) hγ0 hγl hx0 hx hy0
    have hid := gstarB_sub (x := 117 / 200 + 11 / 20 * y) (y := y) hγ0 hγl
    have hG := lemma_13_7_G hγ1 hγ2 hy0 hy1
    linarith
  · -- the `f*` side
    refine (min_le_left _ _).trans ?_
    set θ := γ / (1 - γ) with hθ
    have hθ0 : 0 < θ := by positivity
    have hθ1 : 1 / 4 ≤ θ := by rw [hθ, le_div_iff₀ hγ1']; linarith
    have hθ2 : θ ≤ 2 / 3 := by rw [hθ, div_le_iff₀ hγ1']; linarith
    have hν0 : 0 < 1 - 41 / 40 * γ := by linarith
    have hν : 1 ≤ (1 - 41 / 40 * γ) * (1 + 2 * θ) := by
      rw [hθ, show (1 : ℝ) + 2 * (γ / (1 - γ)) = (1 + γ) / (1 - γ) by field_simp; ring,
        mul_div_assoc', le_div_iff₀ hγ1']
      nlinarith
    have hanti := fstar_anti (y := y) hθ0 hν0 hν (show 1 / 2 ≤ 117 / 200 + 11 / 20 * y by linarith)
      hx hx1
    rw [fstar_eq (x := 117 / 200 + 11 / 20 * y) hθ0 (by linarith)] at hanti
    have hTe := T_eq hγ0 hγl
    rw [← hθ] at hTe
    -- `log(1/ν) = log(1+θ) - log(1 - θ/40)`
    have hlog : Real.log (1 / (1 - 41 / 40 * γ)) = Real.log (1 + θ) - Real.log (1 - 1 / 40 * θ) := by
      have hθ' : 0 < 1 - 1 / 40 * θ := by linarith
      rw [← Real.log_div (by linarith) hθ'.ne']
      congr 1
      rw [hθ]; field_simp; ring
    rw [hlog] at hanti
    have hF := lemma_13_7_F hθ1 hθ2 hy0 hy1
    have eu : 1 - (117 / 200 + 11 / 20 * y) = (83 / 200 : ℝ) + (-11 / 20 : ℝ) * y := by ring
    have eP : 117 / 200 + 11 / 20 * y + y = (117 / 200 : ℝ) + (31 / 20 : ℝ) * y := by ring
    rw [eu, eP, add_comm θ] at hanti
    linarith

end ExponentialRamsey
