/-
# Lemma 6.5: how the height changes

* `lemma_6_5_red`:     `h(p_i) ≥ h(p_{i-1}) - 2`                 for `i ∈ R`;
* `lemma_6_5_mono`:    `h(p_i) ≥ h(p_{i-1})`                     for `i ∈ S ∪ D`;
* `lemma_6_5_blue`:    `h(p_i) ≥ h(p_{i-2}) - 2ε^{-1/2} - 1`     for `i ∈ B`.

(The paper states the last bound without the `- 1`; it treats `ε^{-1/2}` as an integer. The
weaker bound is all that is needed.)
-/
import ExponentialRamsey.Book.Sec6

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Heights

variable {k : ℕ} {p₀ : ℝ}

/-- `q_{h-1} - α_h ≥ q_{h-3}` for `h ≥ 4` (when `ε (1 + ε) ≤ 1`). -/
theorem qh_sub_alpha_ge (hk : 1 ≤ k) (hε : eps k * (1 + eps k) ≤ 1) {h : ℕ} (hh : 4 ≤ h) :
    qh k p₀ (h - 3) ≤ qh k p₀ (h - 1) - alpha k h := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hh
  -- write `h = (j + 2) + 2`, where `j + 2 ≥ 1`
  have e1 : qh k p₀ (4 + j - 1) - qh k p₀ (4 + j - 1 - 1) = alpha k (4 + j - 1) :=
    qh_sub_pred (by omega)
  have e2 : qh k p₀ (4 + j - 1 - 1) - qh k p₀ (4 + j - 3) = alpha k (4 + j - 2) := by
    have := qh_sub_pred (k := k) (p₀ := p₀) (h := 4 + j - 2) (by omega)
    rwa [show 4 + j - 2 - 1 = 4 + j - 3 by omega, show 4 + j - 2 = 4 + j - 1 - 1 by omega] at this
  have a1 : alpha k (4 + j - 1) = (1 + eps k) * alpha k (4 + j - 2) := by
    rw [show 4 + j - 1 = (4 + j - 2) + 1 by omega, alpha_add (by omega), pow_one]
  have a2 : alpha k (4 + j) = (1 + eps k) ^ 2 * alpha k (4 + j - 2) := by
    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega),
      show 4 + j - 2 + 2 - 2 = 4 + j - 2 by omega]
  have hpos := alpha_nonneg (k := k) (4 + j - 2)
  have hε0 := eps_nonneg (k := k)
  rw [show 4 + j - 2 = 4 + j - 1 - 1 by omega] at e2 a1 a2 hpos
  have : (1 + eps k) ^ 2 * alpha k (4 + j - 1 - 1) ≤
      (1 + eps k) * alpha k (4 + j - 1 - 1) + alpha k (4 + j - 1 - 1) := by
    have : (1 + eps k) ^ 2 ≤ (1 + eps k) + 1 := by nlinarith
    nlinarith
  linarith

end Heights

namespace Context

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G} (C : Context μ₀ k ℓ μ ini)
include C

theorem eps_mul_one_add_le : eps k * (1 + eps k) ≤ 1 := by
  have := C.eps_le_quarter; have := C.eps_pos; nlinarith

/-- [paper: Lemma 6.5] (red steps) `h(p_{i-1}) ≤ h(p_i) + 2` for `i ∈ R`. -/
theorem lemma_6_5_red {i : ℕ} (hi : i ∈ redSteps k ℓ μ ini) :
    height k ini.p (state k ℓ μ ini (i - 1)).p ≤ height k ini.p (state k ℓ μ ini i).p + 2 := by
  set h := height k ini.p (state k ℓ μ ini (i - 1)).p
  by_cases hh : h ≤ 3
  · have := one_le_height (k := k) (p₀ := ini.p) (p := (state k ℓ μ ini i).p); omega
  push Not at hh
  have hq := qh_height_sub_one_lt (p₀ := ini.p) (p := (state k ℓ μ ini (i - 1)).p)
    C.one_le_k (by omega)
  have h1 := C.lemma_6_4_red hi
  have h2 := qh_sub_alpha_ge (p₀ := ini.p) C.one_le_k C.eps_mul_one_add_le (show 4 ≤ h by omega)
  have h3 : qh k ini.p (h - 3) < (state k ℓ μ ini i).p := by linarith
  have := (lt_height_iff C.one_le_k (show 1 ≤ h - 3 by omega)).2 h3
  omega

/-- [paper: Lemma 6.5] (degree regularisation steps) `h(p_i) ≥ h(p_{i-1})` for `i ∈ D`. -/
theorem lemma_6_5_deg {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    height k ini.p (state k ℓ μ ini (i - 1)).p ≤ height k ini.p (state k ℓ μ ini i).p :=
  height_mono C.one_le_k (C.lemma_6_4_deg hi)

/-- [paper: Lemma 6.5] (density-boost steps) `h(p_i) ≥ h(p_{i-1})` for `i ∈ S`. -/
theorem lemma_6_5_density {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    height k ini.p (state k ℓ μ ini (i - 1)).p ≤ height k ini.p (state k ℓ μ ini i).p :=
  height_mono C.one_le_k (C.lemma_6_4_density hi)

/-- `(1 + ε)^{2ε^{-1/2}} (1 - ε^{1/2}) ≥ 1`. -/
theorem one_le_rpow_mul : 1 ≤ (1 + eps k) ^ (2 * eps k ^ (-(1 / 2 : ℝ))) * (1 - eps k ^ (1 / 2 : ℝ)) := by
  have hε := C.eps_pos
  have hK : 1 ≤ 2 * eps k ^ (-(1 / 2 : ℝ)) := by
    have := C.one_le_eps_rpow_neg_half; linarith
  have hB := one_add_mul_self_le_rpow_one_add (show -1 ≤ eps k by linarith) hK
  have hKε : 2 * eps k ^ (-(1 / 2 : ℝ)) * eps k = 2 * eps k ^ (1 / 2 : ℝ) := by
    rw [mul_assoc, eps_rpow_neg_half_mul_self C.one_le_k]
  rw [hKε] at hB
  have hs := C.num.eps_half
  have hs0 : 0 ≤ eps k ^ (1 / 2 : ℝ) := Real.rpow_nonneg hε.le _
  have h1 : 0 ≤ 1 - eps k ^ (1 / 2 : ℝ) := by linarith
  calc (1 : ℝ) ≤ (1 + 2 * eps k ^ (1 / 2 : ℝ)) * (1 - eps k ^ (1 / 2 : ℝ)) := by nlinarith
    _ ≤ _ := mul_le_mul_of_nonneg_right hB h1

/-- [paper: Lemma 6.5] (big blue steps) `h(p_i) ≥ h(p_{i-2}) - 2ε^{-1/2} - 1` for `i ∈ B`. -/
theorem lemma_6_5_blue {i : ℕ} (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    (height k ini.p (state k ℓ μ ini (i - 1 - 1)).p : ℝ) ≤
      height k ini.p (state k ℓ μ ini i).p + 2 * eps k ^ (-(1 / 2 : ℝ)) + 1 := by
  set h := height k ini.p (state k ℓ μ ini (i - 1 - 1)).p
  set K := eps k ^ (-(1 / 2 : ℝ))
  have hε := C.eps_pos
  have hK1 : 1 ≤ K := C.one_le_eps_rpow_neg_half
  have hhi : (1 : ℝ) ≤ height k ini.p (state k ℓ μ ini i).p := by
    exact_mod_cast one_le_height
  by_cases hh : (h : ℝ) ≤ 2 * K + 2
  · linarith
  push Not at hh
  have h2 : 2 ≤ h := by
    have : (2 : ℝ) ≤ h := by linarith
    exact_mod_cast this
  -- `p_{i-2} > q_{h-1}`
  have hq := qh_height_sub_one_lt (p₀ := ini.p) (p := (state k ℓ μ ini (i - 1 - 1)).p)
    C.one_le_k h2
  have h1 := C.lemma_6_4_blue hi
  -- `j = ⌊h - 1 - 2K⌋`
  set j := ⌊(h : ℝ) - 1 - 2 * K⌋₊ with hj
  have hjpos : (0 : ℝ) ≤ (h : ℝ) - 1 - 2 * K := by linarith
  have hj1 : (j : ℝ) ≤ (h : ℝ) - 1 - 2 * K := Nat.floor_le hjpos
  have hj2 : (h : ℝ) - 1 - 2 * K < j + 1 := Nat.lt_floor_add_one _
  have hjh : j ≤ h - 1 := by
    have : (j : ℝ) ≤ (h - 1 : ℕ) := by
      rw [Nat.cast_sub (by omega)]; push_cast; linarith
    exact_mod_cast this
  have hj1' : 1 ≤ j := by
    have : (1 : ℝ) < j + 1 := by linarith
    have : (0 : ℝ) < j := by linarith
    exact_mod_cast this
  -- `p_i > q_j`
  have hk := C.k_pos
  have hpow : (1 + eps k) ^ j ≤ (1 + eps k) ^ (h - 1) * (1 - eps k ^ (1 / 2 : ℝ)) := by
    have h3 := C.one_le_rpow_mul
    have h4 : (1 + eps k) ^ j * (1 + eps k) ^ (2 * K) ≤ (1 + eps k) ^ (h - 1) := by
      rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_add (by linarith)]
      apply Real.rpow_le_rpow_of_exponent_le (by linarith)
      rw [Nat.cast_sub (by omega)]; push_cast; linarith
    have h5 : 0 ≤ (1 + eps k) ^ j := by positivity
    calc (1 + eps k) ^ j ≤ (1 + eps k) ^ j * ((1 + eps k) ^ (2 * K) * (1 - eps k ^ (1 / 2 : ℝ))) :=
          le_mul_of_one_le_right h5 h3
      _ = ((1 + eps k) ^ j * (1 + eps k) ^ (2 * K)) * (1 - eps k ^ (1 / 2 : ℝ)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h4 (by linarith [C.num.eps_half])
  have hqj : qh k ini.p j < (state k ℓ μ ini i).p := by
    have e : qh k ini.p (h - 1) - K * alpha k h =
        ini.p + ((1 + eps k) ^ (h - 1) * (1 - eps k ^ (1 / 2 : ℝ)) - 1) / k := by
      simp only [qh, alpha]
      have : K * eps k = eps k ^ (1 / 2 : ℝ) := eps_rpow_neg_half_mul_self C.one_le_k
      field_simp
      rw [show eps k * (1 + eps k) ^ (h - 1) * K = (K * eps k) * (1 + eps k) ^ (h - 1) by ring,
        this]
      ring
    have h6 : qh k ini.p j ≤ qh k ini.p (h - 1) - K * alpha k h := by
      rw [e]; unfold qh
      have := div_le_div_of_nonneg_right (sub_le_sub_right hpow 1) hk.le
      linarith
    have hK0 : 0 ≤ K := by linarith
    have h7 : qh k ini.p (h - 1) - K * alpha k h < (state k ℓ μ ini (i - 1 - 1)).p - K * alpha k h := by
      linarith
    linarith
  have := (lt_height_iff C.one_le_k hj1').2 hqj
  have : (j : ℝ) + 1 ≤ height k ini.p (state k ℓ μ ini i).p := by exact_mod_cast this
  linarith

end Context

end ExponentialRamsey
