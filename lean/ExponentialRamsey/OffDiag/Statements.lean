/-
# Statements of the off-diagonal results used for Theorem 1.1

* `theorem_10_1`: [paper: Theorem 10.1] For `γ₀ > 0` and `k, ℓ` large with
  `γ₀ ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`: `R(k, ℓ) ≤ e^{-γk/40 + 1} C(k+ℓ, ℓ)`.

(The proof is in `OffDiag/Sec10.lean`; this file only fixes the statement so that it can be
used in `Diag/Sec12.lean`.)
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Real Filter

/-- The statement of Theorem 10.1. -/
def Theorem_10_1 : Prop :=
  ∀ γ₀ : ℝ, 0 < γ₀ → ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ : ℝ) / (k + ℓ) →
    (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5 →
      (ramsey k ℓ : ℝ) ≤ exp (-((ℓ : ℝ) / (k + ℓ)) * k / 40 + 1) * (k + ℓ).choose ℓ

end ExponentialRamsey
