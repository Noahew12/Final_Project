/-
Basic definitions: two-colour Ramsey numbers for complete graphs.

A red/blue colouring of the edges of `K_n` is encoded as a simple graph `G` on `Fin n`:
the red edges are the edges of `G` and the blue edges are the edges of `Gᶜ`.
-/
import Mathlib

namespace ExponentialRamsey

open SimpleGraph

/-- `RamseyProp n k ℓ`: every red/blue colouring of `E(K_n)` contains a red `K_k`
or a blue `K_ℓ`. -/
def RamseyProp (n k ℓ : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), ¬ G.CliqueFree k ∨ ¬ Gᶜ.CliqueFree ℓ

/-- The Ramsey number `R(k, ℓ)`: the least `n` such that `RamseyProp n k ℓ` holds.
(`sInf ∅ = 0`, so this is only meaningful once we know the set is nonempty;
that follows from the Erdős–Szekeres bound below.) -/
noncomputable def ramsey (k ℓ : ℕ) : ℕ := sInf {n | RamseyProp n k ℓ}

/-- The diagonal Ramsey number `R(k) = R(k, k)`. -/
noncomputable abbrev diagRamsey (k : ℕ) : ℕ := ramsey k k

/-- Sanity check, proved: every colouring contains a red `K_0` (the empty clique). -/
theorem ramseyProp_zero_left (n ℓ : ℕ) : RamseyProp n 0 ℓ :=
  fun G => Or.inl (fun h => h ∅ (by simp [isNClique_iff]))

/-- [paper: Erdős–Szekeres bound (1)]
Every colouring of `K_N` with `N = C(k+ℓ, ℓ)` has a red `K_k` or a blue `K_ℓ`. -/
theorem ramseyProp_choose (k ℓ : ℕ) : RamseyProp ((k + ℓ).choose ℓ) k ℓ := by
  sorry

/-- [paper: Erdős–Szekeres bound (1), number form] `R(k, ℓ) ≤ C(k+ℓ, ℓ)`. -/
theorem ramsey_le_choose (k ℓ : ℕ) : ramsey k ℓ ≤ (k + ℓ).choose ℓ :=
  Nat.sInf_le (ramseyProp_choose k ℓ)

end ExponentialRamsey
