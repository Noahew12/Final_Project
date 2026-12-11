/-
Statements of the main theorems of Campos–Griffiths–Morris–Sahasrabudhe,
"An exponential improvement for diagonal Ramsey" (arXiv:2303.09521).
-/
import ExponentialRamsey.Diag.AppendixA2
import ExponentialRamsey.OffDiag.Sec10b
import ExponentialRamsey.NearDiag.Sec14d
import ExponentialRamsey.NearDiag.AppendixB2
import ExponentialRamsey.NearDiag.AppendixC2

namespace ExponentialRamsey

open Filter

/-- [paper: Theorem 1.1] There is `ε > 0` with `R(k) ≤ (4 - ε)^k` for all large `k`. -/
theorem diagonal_ramsey :
    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k :=
  diagonal_ramsey_of theorem_10_1 lemma_12_3

/-- [paper: Theorem 1.2] There is `δ > 0` with `R(k, ℓ) ≤ e^{-δℓ + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ k`.
The `o(k)` term is expressed as: for every `η > 0`, the error is at most `η k` once `k` is large. -/
theorem off_diagonal_ramsey :
    ∃ δ > (0 : ℝ), ∀ η > (0 : ℝ), ∀ᶠ k : ℕ in atTop, ∀ ℓ ≤ k,
      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ :=
  off_diagonal_ramsey_of lemma_13_7 lemma_13_8

end ExponentialRamsey
