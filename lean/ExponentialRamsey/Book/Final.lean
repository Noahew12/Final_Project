/-
# The output of the Book Algorithm

`book_algorithm`: the summary of Sections 3–8 used in Sections 9–14. If `χ` has no red `K_k`
and no blue `K_ℓ`, and `X, Y` are disjoint with red density `p₀ ≥ µ₀` between them, then running
the Book Algorithm we obtain `t` (red steps), `s` (density-boost steps) and `β` with
* `t < k`, `s < ℓ`, `1/k² ≤ β ≤ µ`;
* [Lemma 8.5] `s ≤ β t / (1 - β) + err85 k`;
* [Lemma 7.1 + the stopping rule] `|X| errX(k) µ^ℓ (1-µ)^t (β/µ)^s ≤ R(k, ℓ^{3/4})`;
* [Lemma 6.1 + the final book] `(p₀ - 2ε^{1/2})^{s+t} |Y| < R(k - t, ℓ)`.
-/
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.Book.NumericProof3

namespace ExponentialRamsey

open Finset Real Filter Config

universe u

/-- The final book: `A` together with a red `K_{k-t}` in `Y` would give a red `K_k`. -/
theorem final_book_bound {V : Type u} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {k ℓ : ℕ} (hred : G.CliqueFree k) (hblue : Gᶜ.CliqueFree ℓ) (C : Config G) {t : ℕ}
    (ht : t ≤ #C.A) : #C.Y < ramsey (k - t) ℓ := by
  classical
  by_contra h
  push Not at h
  rcases hasClique_of_ramsey_le G h with ⟨S, hSY, hS⟩ | ⟨S, -, hS⟩
  · -- `A ∪ S` is a red clique with at least `k` vertices
    have hdisj : Disjoint C.A S := (C.hYA.mono_left hSY).symm
    have hclique : G.IsClique ((C.A ∪ S : Finset V) : Set V) := by
      rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
      refine ⟨C.redA, hS.isClique, fun a ha s hs _ => ?_⟩
      have := C.redXYA a ha s (Finset.mem_union_right _ (hSY hs))
      exact ⟨this, this.symm⟩
    have hcard : k ≤ #(C.A ∪ S) := by
      rw [Finset.card_union_of_disjoint hdisj, hS.card_eq]; omega
    exact absurd (card_lt_of_cliqueFree hred hclique) (not_lt.2 hcard)
  · exact hblue S hS

/-- The summary of the Book Algorithm (Sections 3–8). -/
theorem book_algorithm {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 →
      ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
        G.CliqueFree k → Gᶜ.CliqueFree ℓ → ∀ X Y : Finset V, Disjoint X Y →
          μ₀ ≤ redDensity G X Y →
          ∃ t s : ℕ, ∃ β : ℝ, t < k ∧ s < ℓ ∧ 1 / (k : ℝ) ^ 2 ≤ β ∧ β ≤ μ ∧
            (s : ℝ) ≤ β / (1 - β) * t + Context.err85 k ∧
            errX k * μ ^ ℓ * (1 - μ) ^ t * (β / μ) ^ s * #X ≤ ramsey k (ell34 ℓ) ∧
            (redDensity G X Y - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * #Y <
              ramsey (k - t) ℓ := by
  -- `p ≥ p₀ - 3ε > 1/k` throughout
  have hstop : ∀ᶠ k : ℕ in atTop, 3 * eps k + 1 / (k : ℝ) < μ₀ := by
    have h1 : Tendsto (fun k : ℕ => 3 * eps k + 1 / (k : ℝ)) atTop (nhds 0) := by
      have h2 : Tendsto (fun k : ℕ => eps k) atTop (nhds 0) :=
        (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp tendsto_natCast_atTop_atTop
      have h3 : Tendsto (fun k : ℕ => 1 / (k : ℝ)) atTop (nhds 0) :=
        tendsto_one_div_atTop_nhds_zero_nat
      simpa using (h2.const_mul 3).add h3
    exact h1.eventually (gt_mem_nhds hμ₀)
  filter_upwards [eventually_numeric hμ₀, hstop] with k hnum hstop
  intro ℓ hℓ hℓk μ hμ hμ2 V _ G _ hred hblue X Y hXY hp
  set ini : Config G := Config.start X Y hXY
  have hC : Context μ₀ k ℓ μ ini :=
    { num := hnum ℓ hℓ hℓk, red := hred, blue := hblue, μ₀_pos := hμ₀, μ₀_le := hμ,
      μ_le := hμ2, p₀_ge := hp, ℓ_le := hℓk, ℓ_ge := hℓ }
  refine ⟨#(redSteps k ℓ μ ini), #(densitySteps k ℓ μ ini), betaAvg k ℓ μ ini,
    card_redSteps_lt hred, ?_, hC.betaAvg_ge, hC.betaAvg_le, hC.lemma_8_5, ?_, ?_⟩
  · have := card_bigBlue_add_density_lt (ini := ini) hC.one_le_k hC.one_le_ℓ hC.μ_pos.le hblue
    omega
  · -- `|X_m| ≤ R(k, ℓ^{3/4})`
    have h71 := hC.lemma_7_1
    have hstops := stops_finalStep (ini := ini) hC.one_le_k hC.one_le_ℓ hC.μ_pos.le
    have hpm := hC.lemma_6_2 (le_refl (finalStep k ℓ μ ini))
    have hX : #(state k ℓ μ ini (finalStep k ℓ μ ini)).X ≤ ramsey k (ell34 ℓ) := by
      rcases hstops with h | h
      · exact h
      · exfalso
        have : ini.p = redDensity G X Y := rfl
        linarith
    exact h71.trans (by exact_mod_cast hX)
  · -- `|Y_m| < R(k - t, ℓ)`
    have h61 := hC.lemma_6_1
    have hA := card_redSteps_le (k := k) (ℓ := ℓ) (μ := μ) (ini := ini)
    have hfinal := final_book_bound hred hblue (state k ℓ μ ini (finalStep k ℓ μ ini))
      (t := #(redSteps k ℓ μ ini)) (by omega)
    rw [add_comm (#(densitySteps k ℓ μ ini))]
    exact lt_of_le_of_lt h61 (by exact_mod_cast hfinal)

end ExponentialRamsey
