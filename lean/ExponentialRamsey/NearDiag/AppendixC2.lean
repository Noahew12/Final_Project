/-
# Appendix C, part 2: the proof of Lemma 13.8

We use the line `x₀(y) = 563/1000 + 23y/40` (the paper uses `x(y) = 3y/5 + 0.552`). If
`x ≤ x₀(y)` we bound `G*` (Observation B.1(a)) and use that `m(θ)` is increasing, so that
`γ = 9/19` is the worst case; otherwise we bound `f*` (Observation B.1(b)).
-/
import ExponentialRamsey.NearDiag.AppendixC1

namespace ExponentialRamsey

open Real Set

/-- The `G*` bound on the line, at `θ = 9/10`. -/
theorem lemma_13_8_G {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 5 / 7) :
    mC (9 / 10) + (563 / 1000 + 23 / 40 * y) * Real.log (5 / 3) +
      y * Real.log (2 / 5 * ((563 / 1000 + 23 / 40 * y) + y) / y) ≤ -13 / 1000 := by
  have hxy : 0 < (563 / 1000 + 23 / 40 * y) + y := by linarith
  have hs := ylog_split (c := 2 / 5) (by norm_num) hxy hy0
  have hc := chkGC hy0 hy1
  have eW : (563 / 1000 + 23 / 40 * y) + y = (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y := by ring
  rw [eW] at hs
  rw [eW, hs]
  unfold mC
  rw [show (1 : ℝ) + 9 / 10 = 19 / 10 by norm_num]
  linarith

/-- The `f*` bound on the line, for `0 ≤ y ≤ 5/7` and `2/3 ≤ θ ≤ 9/10`. -/
theorem lemma_13_8_F {θ y : ℝ} (hθ1 : 2 / 3 ≤ θ) (hθ2 : θ ≤ 9 / 10) (hy0 : 0 ≤ y) (hy1 : y ≤ 5 / 7) :
    ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) * (Real.log (1 + θ) - Real.log (1 - 0 * θ)) +
      xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y + θ) - xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y) -
      xlog (1 + θ) ≤ -13 / 1000 := by
  have hP : (0 : ℝ) ≤ (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y := by linarith
  have hu : (0 : ℝ) ≤ (437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y := by linarith
  set P : ℝ := (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y with hPdef
  rcases le_total θ (3 / 4) with h1 | h1
  · have c0 := chkFC00 hy0 hy1
    have c1 := chkFC01 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 148 / 209) + (2 / 3 - 148 / 209) / (1 + 148 / 209) -
      Real.log (1 - 0 * (2 / 3)))
    have m1 := mul_comm P (Real.log (1 + 148 / 209) + (3 / 4 - 148 / 209) / (1 + 148 / 209) -
      Real.log (1 - 0 * (3 / 4)))
    exact f_cell (θ₁ := 2 / 3) (θ₂ := 3 / 4) (θ₀ := 148 / 209) (by norm_num) (by norm_num) hθ1 h1
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  rcases le_total θ (83 / 100) with h2 | h2
  · have c0 := chkFC10 hy0 hy1
    have c1 := chkFC11 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 113 / 143) + (3 / 4 - 113 / 143) / (1 + 113 / 143) -
      Real.log (1 - 0 * (3 / 4)))
    have m1 := mul_comm P (Real.log (1 + 113 / 143) + (83 / 100 - 113 / 143) / (1 + 113 / 143) -
      Real.log (1 - 0 * (83 / 100)))
    exact f_cell (θ₁ := 3 / 4) (θ₂ := 83 / 100) (θ₀ := 113 / 143) (by norm_num) (by norm_num) h1 h2
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  · have c0 := chkFC20 hy0 hy1
    have c1 := chkFC21 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 250 / 289) + (83 / 100 - 250 / 289) / (1 + 250 / 289) -
      Real.log (1 - 0 * (83 / 100)))
    have m1 := mul_comm P (Real.log (1 + 250 / 289) + (9 / 10 - 250 / 289) / (1 + 250 / 289) -
      Real.log (1 - 0 * (9 / 10)))
    exact f_cell (θ₁ := 83 / 100) (θ₂ := 9 / 10) (θ₀ := 250 / 289) (by norm_num) (by norm_num) h2
      hθ2 (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)

/-- [paper: Lemma 13.8] -/
theorem lemma_13_8 : Lemma_13_8 := by
  intro γ x y hγ1 hγ2 hx0 hx1 hy0 hy1
  have hγ0 : 0 < γ := by linarith
  have hγl : γ < 1 := by linarith
  have hγ1' : 0 < 1 - γ := by linarith
  have hT : hE γ / (1 - γ) - 1 / 80 - 1 / 2000 = hE γ / (1 - γ) + -13 / 1000 := by ring
  rw [hT]
  set θ := γ / (1 - γ) with hθ
  have hθ0 : 0 < θ := by positivity
  have hθ1 : 2 / 3 ≤ θ := by rw [hθ, le_div_iff₀ hγ1']; linarith
  have hθ2 : θ ≤ 9 / 10 := by rw [hθ, div_le_iff₀ hγ1']; linarith
  rcases le_total x (563 / 1000 + 23 / 40 * y) with hx | hx
  · -- the `G*` side
    refine (min_le_right _ _).trans ?_
    have hmono := gstar_mono (μ := 2 / 5) (γ := γ) (y := y) (by norm_num) (by norm_num) hx0 hx hy0
    have hid := gstarC_sub (x := 563 / 1000 + 23 / 40 * y) (y := y) hγ0 hγl
    rw [← hθ] at hid
    have hm := mC_le hθ1 hθ2
    have hG := lemma_13_8_G hy0 hy1
    linarith
  · -- the `f*` side
    refine (min_le_left _ _).trans ?_
    have hν : 1 ≤ (1 - γ) * (1 + 2 * θ) := by
      rw [hθ, show (1 : ℝ) + 2 * (γ / (1 - γ)) = (1 + γ) / (1 - γ) by field_simp; ring,
        mul_div_assoc', le_div_iff₀ hγ1']
      nlinarith
    have hanti := fstar_anti (y := y) hθ0 hγ1' hν (show 1 / 2 ≤ 563 / 1000 + 23 / 40 * y by linarith)
      hx hx1
    rw [fstar_eq (x := 563 / 1000 + 23 / 40 * y) hθ0 (by linarith)] at hanti
    have hTe := T_eq hγ0 hγl
    rw [← hθ] at hTe
    have hlog : Real.log (1 / (1 - γ)) = Real.log (1 + θ) - Real.log (1 - 0 * θ) := by
      rw [zero_mul, sub_zero, Real.log_one, sub_zero]
      congr 1
      rw [hθ]; field_simp; ring
    rw [hlog] at hanti
    have hF := lemma_13_8_F hθ1 hθ2 hy0 hy1
    have eu : 1 - (563 / 1000 + 23 / 40 * y) = (437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y := by ring
    have eP : 563 / 1000 + 23 / 40 * y + y = (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y := by ring
    rw [eu, eP, add_comm θ] at hanti
    linarith

end ExponentialRamsey
