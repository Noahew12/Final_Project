/-
# Section 14, part 2: Lemma 14.2

[paper: Lemma 14.2] Let `k, ℓ` be sufficiently large with `9k/10 ≤ ℓ ≤ k`. If
`n ≥ e^{-k/400} C(k+ℓ, ℓ)`, then every red-blue colouring of `E(K_n)` with blue density at least
`γ = ℓ/(k+ℓ)` contains a red `K_k` or a blue `K_ℓ`.

Formal version (for a set `U`, as for Lemmas 9.2 and 10.2): if `U` contains no red `K_k` and
no blue `K_ℓ` and the blue density in `U` is at least `γ`, then `2|U| < e^{-k/400} C(k+ℓ, ℓ)`.
We use Theorem 13.1, hence this depends on Lemmas 13.7 and 13.8.

Deviation: the paper counts the vertices of blue degree at least `(γ - 2ε)n` with
`ε = k^{-1/4}`; we use the constant `ε = 1/2000`, which is small enough for the final
numerical inequality (`b²/k + k/400 - b²/(4k) ≤ k/100 < (ℓ - b)/80`).
-/
import ExponentialRamsey.NearDiag.Sec14a

namespace ExponentialRamsey

open Finset Real Filter

/-- `2^{ℓ-a} C(k+a, a) ≤ C(k+ℓ, ℓ)` for `a ≤ ℓ ≤ k` (each step at most halves). -/
theorem two_pow_mul_choose_le {k a ℓ : ℕ} (haℓ : a ≤ ℓ) (hℓk : ℓ ≤ k) :
    2 ^ (ℓ - a) * (k + a).choose a ≤ (k + ℓ).choose ℓ := by
  obtain ⟨d, rfl⟩ : ∃ d, ℓ = a + d := ⟨ℓ - a, by omega⟩
  rw [show a + d - a = d by omega]
  induction d with
  | zero => simp
  | succ d ih =>
    have ih := ih (by omega) (by omega)
    have h := Nat.add_one_mul_choose_eq (k + (a + d)) (a + d)
    rw [show k + (a + d) + 1 = k + (a + (d + 1)) by omega,
      show a + d + 1 = a + (d + 1) by omega] at h
    have h2 : 2 * (a + (d + 1)) ≤ k + (a + d) + 1 := by omega
    have h3 : 2 * (k + (a + d)).choose (a + d) * (a + (d + 1)) ≤
        (k + (a + (d + 1))).choose (a + (d + 1)) * (a + (d + 1)) := by
      rw [← h]; nlinarith
    have h4 : 2 * (k + (a + d)).choose (a + d) ≤ (k + (a + (d + 1))).choose (a + (d + 1)) :=
      Nat.le_of_mul_le_mul_right h3 (by omega)
    calc 2 ^ (d + 1) * (k + a).choose a = 2 * (2 ^ d * (k + a).choose a) := by ring
      _ ≤ 2 * (k + (a + d)).choose (a + d) := by omega
      _ ≤ _ := h4

/-- The counting step in the proof of Lemma 14.2: if the blue density in `U` is at least `γ`,
then at least `2ε|U| - 1` vertices have blue degree at least `(γ - 2ε)|U|`. -/
theorem many_high_blue {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {U : Finset V} {γ ε : ℝ} (hε : 0 ≤ ε) (hεγ : 2 * ε ≤ γ) (hγ1 : γ ≤ 1)
    (hsum : γ * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ)) :
    2 * ε * #U - 1 ≤ #(U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) := by
  classical
  obtain ⟨W, hW⟩ : ∃ W, W = U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ) :=
    ⟨_, rfl⟩
  rw [← hW]
  have hN0 : (0 : ℝ) ≤ #U := Nat.cast_nonneg _
  have hdeg : ∀ x ∈ U, (#(redNbhd Gᶜ x U) : ℝ) ≤ #U := fun x _ => by
    have := Finset.card_le_card (redNbhd_subset (G := Gᶜ) (x := x) (S := U))
    exact_mod_cast this
  have hsplit := Finset.sum_filter_add_sum_filter_not U
    (fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) (fun u => (#(redNbhd Gᶜ u U) : ℝ))
  rw [← hW] at hsplit
  have h1 : ∑ u ∈ W, (#(redNbhd Gᶜ u U) : ℝ) ≤ #W * #U := by
    calc ∑ u ∈ W, (#(redNbhd Gᶜ u U) : ℝ) ≤ ∑ u ∈ W, (#U : ℝ) :=
          Finset.sum_le_sum fun x hx => hdeg x (by rw [hW] at hx; exact (Finset.mem_filter.1 hx).1)
      _ = #W * #U := by rw [Finset.sum_const, nsmul_eq_mul]
  obtain ⟨W', hW'⟩ : ∃ W', W' = U.filter fun x => ¬ (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ) :=
    ⟨_, rfl⟩
  rw [← hW'] at hsplit
  have hc : (#W' : ℝ) = #U - #W := by
    have := Finset.card_filter_add_card_filter_not (s := U)
      (fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ))
    rw [← hW, ← hW'] at this
    have : ((#W + #W' : ℕ) : ℝ) = #U := by rw [this]
    push_cast at this; linarith
  have h2 : ∑ u ∈ W', (#(redNbhd Gᶜ u U) : ℝ) ≤ (#U - #W) * ((γ - 2 * ε) * #U) := by
    calc ∑ u ∈ W', (#(redNbhd Gᶜ u U) : ℝ) ≤ ∑ u ∈ W', (γ - 2 * ε) * (#U : ℝ) :=
          Finset.sum_le_sum fun x hx => by
            rw [hW'] at hx; exact (not_le.1 (Finset.mem_filter.1 hx).2).le
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul, hc]
  have hWN : (#W : ℝ) ≤ #U := by
    rw [hW]; exact_mod_cast Finset.card_le_card (Finset.filter_subset _ _)
  rcases hN0.lt_or_eq with hN | hN
  · have key : γ * (#U * (#U - 1)) ≤ #W * #U + (#U - #W) * ((γ - 2 * ε) * #U) := by linarith
    have key' : (γ * (#U - 1)) * #U ≤ (#W + (#U - #W) * (γ - 2 * ε)) * #U := by nlinarith
    have k2 := le_of_mul_le_mul_right key' hN
    nlinarith
  · rw [← hN]; have : (0 : ℝ) ≤ #W := Nat.cast_nonneg _
    linarith

/-- The final numerical inequality in the proof of Lemma 14.2: since `b ≤ k/10 + 1` and
`ℓ - b ≥ 9k/10 - 1`, we have `b²/k + k/400 - b²/(4k) ≤ k/100 + O(1) < (ℓ-b)/80 - O(θk)`. -/
theorem lemma_14_2_numeric {k b ℓ₁ θ : ℝ} (hk : 10000 ≤ k) (hb0 : 0 ≤ b) (hb : b ≤ k / 10 + 1)
    (hℓ₁ : 9 * k / 10 - 1 ≤ ℓ₁) (hθ : θ ≤ 1 / 5000) :
    -(ℓ₁ / 80) + θ * k ≤ -(2 * θ * k) - (3 / 4) * (b ^ 2 / k) - k / 400 - 4 := by
  have hk0 : 0 < k := by linarith
  have hb2 : b ^ 2 / k ≤ k / 100 + 1 / 5 + 1 / k := by
    rw [div_le_iff₀ hk0]
    have : (1 / k) * k = 1 := by field_simp
    have h2 : b ^ 2 ≤ (k / 10 + 1) ^ 2 := pow_le_pow_left₀ hb0 hb 2
    nlinarith
  have h1k : 1 / k ≤ 1 / 10000 := by
    rw [div_le_div_iff₀ hk0 (by norm_num)]; linarith
  nlinarith

end ExponentialRamsey
