/-
# Section 7, part 3: the lower bound on `|X|`

* `betaAvg` = `β`, defined in (25);
* `lemma_7_1`: [paper: Lemma 7.1]
  `|X_m| ≥ E(k) µ^ℓ (1 - µ)^t (β/µ)^s |X_0|`, with an explicit error factor `E(k) = 2^{-o(k)}`
  (`errX`), obtained from Lemmas 7.2, 7.3, 7.4 and 7.6.
-/
import ExponentialRamsey.Book.Sec7b

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- AM-GM: `∏ z_i ≤ (∑ z_i / n)^n` for nonnegative `z_i`. -/
theorem prod_le_avg_pow {ι : Type*} (s : Finset ι) (z : ι → ℝ) (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ≤ ((∑ i ∈ s, z i) / #s) ^ #s := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  have hn : (0 : ℝ) < #s := by exact_mod_cast hs.card_pos
  have h := Real.geom_mean_le_arith_mean_weighted s (fun _ => 1 / (#s : ℝ)) z
    (fun _ _ => by positivity) (by rw [Finset.sum_const, nsmul_eq_mul]; field_simp) hz
  rw [← Finset.mul_sum, one_div_mul_eq_div] at h
  have h0 : 0 ≤ ∏ i ∈ s, z i ^ (1 / (#s : ℝ)) :=
    Finset.prod_nonneg fun i hi => Real.rpow_nonneg (hz i hi) _
  calc ∏ i ∈ s, z i = (∏ i ∈ s, z i ^ (1 / (#s : ℝ))) ^ #s := by
        rw [← Finset.prod_pow]
        refine Finset.prod_congr rfl fun i hi => ?_
        rw [← Real.rpow_natCast, ← Real.rpow_mul (hz i hi), one_div_mul_cancel hn.ne',
          Real.rpow_one]
    _ ≤ _ := pow_le_pow_left₀ h0 h _

/-- A multiplicative accumulation principle with varying factors. -/
theorem prod_accumulate' (f c : ℕ → ℝ) (m : ℕ) (hc : ∀ i ∈ Icc 1 m, 0 ≤ c i) (hf0 : 0 ≤ f 0)
    (hstep : ∀ i ∈ Icc 1 m, c i * f (i - 1) ≤ f i) :
    (∏ i ∈ Icc 1 m, c i) * f 0 ≤ f m := by
  have key : ∀ n ≤ m, (∏ i ∈ Icc 1 n, c i) * f 0 ≤ f n ∧ 0 ≤ f n := by
    intro n
    induction n with
    | zero => intro _; simp [hf0]
    | succ n ih =>
      intro hn
      obtain ⟨h1, h2⟩ := ih (by omega)
      have h3 := hstep (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      have h4 := hc (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      simp only [Nat.add_sub_cancel] at h3
      rw [Finset.prod_Icc_succ_top (by omega)]
      refine ⟨?_, le_trans (mul_nonneg h4 h2) h3⟩
      calc (∏ i ∈ Icc 1 n, c i) * c (n + 1) * f 0 = c (n + 1) * ((∏ i ∈ Icc 1 n, c i) * f 0) := by
            ring
        _ ≤ c (n + 1) * f n := mul_le_mul_of_nonneg_left h1 h4
        _ ≤ f (n + 1) := h3
  exact (key m le_rfl).1

/-- The parameter `β` of (25): `1/β` is the average of `1/β_i` over the moderate density-boost
steps (and `β = µ` if there are none). -/
noncomputable def betaAvg (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : ℝ := by
  classical
  exact if (moderateSteps k ℓ μ ini).Nonempty then
    #(moderateSteps k ℓ μ ini) / ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
      1 / beta (densitySteps_subset (moderateSteps_subset i.2))
  else μ

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem beta_pos_of_mem {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    0 < beta (densitySteps_subset hi) := (C.lemma_5_2 hi).1

/-- `β ≤ µ`. -/
theorem betaAvg_le : betaAvg k ℓ μ ini ≤ μ := by
  classical
  unfold betaAvg
  split_ifs with h
  · set M := moderateSteps k ℓ μ ini
    have hM : (0 : ℝ) < #M := by exact_mod_cast h.card_pos
    have hsum : (#M : ℝ) / μ ≤ ∑ i ∈ M.attach, 1 / beta (densitySteps_subset (moderateSteps_subset i.2)) := by
      have : (#M : ℝ) / μ = ∑ _i ∈ M.attach, 1 / μ := by
        rw [Finset.sum_const, Finset.card_attach, nsmul_eq_mul]; ring
      rw [this]
      refine Finset.sum_le_sum fun i _ => ?_
      have hb := C.beta_pos_of_mem (moderateSteps_subset i.2)
      exact one_div_le_one_div_of_le hb (C.beta_le _)
    have hpos : 0 < ∑ i ∈ M.attach, 1 / beta (densitySteps_subset (moderateSteps_subset i.2)) :=
      lt_of_lt_of_le (div_pos hM C.μ_pos) hsum
    rw [div_le_iff₀ hpos]
    have := mul_le_mul_of_nonneg_left hsum C.μ_pos.le
    rw [mul_div_cancel₀ _ C.μ_pos.ne'] at this
    linarith
  · exact le_rfl

theorem betaAvg_pos : 0 < betaAvg k ℓ μ ini := by
  classical
  unfold betaAvg
  split_ifs with h
  · apply div_pos (by exact_mod_cast h.card_pos)
    apply Finset.sum_pos _ (by simpa using h)
    intro i _
    exact one_div_pos.2 (C.beta_pos_of_mem (moderateSteps_subset i.2))
  · exact C.μ_pos

/-- `β ≥ 1/k²` (from Lemma 5.3). -/
theorem betaAvg_ge : 1 / (k : ℝ) ^ 2 ≤ betaAvg k ℓ μ ini := by
  classical
  unfold betaAvg
  split_ifs with h
  · set M := moderateSteps k ℓ μ ini
    have hM : (0 : ℝ) < #M := by exact_mod_cast h.card_pos
    have hk : (0 : ℝ) < (k : ℝ) ^ 2 := by have := C.k_pos; positivity
    have hsum : ∑ i ∈ M.attach, 1 / beta (densitySteps_subset (moderateSteps_subset i.2)) ≤
        #M * (k : ℝ) ^ 2 := by
      have : (#M : ℝ) * (k : ℝ) ^ 2 = ∑ _i ∈ M.attach, (k : ℝ) ^ 2 := by
        rw [Finset.sum_const, Finset.card_attach, nsmul_eq_mul]
      rw [this]
      refine Finset.sum_le_sum fun i _ => ?_
      have h1 := (C.lemma_5_3 (moderateSteps_subset i.2)).2
      have hb := C.beta_pos_of_mem (moderateSteps_subset i.2)
      exact (one_div_le hb hk).2 h1
    have hpos : 0 < ∑ i ∈ M.attach, 1 / beta (densitySteps_subset (moderateSteps_subset i.2)) := by
      apply Finset.sum_pos _ (by simpa using h)
      intro i _
      exact one_div_pos.2 (C.beta_pos_of_mem (moderateSteps_subset i.2))
    rw [le_div_iff₀ hpos]
    calc 1 / (k : ℝ) ^ 2 * ∑ i ∈ M.attach, 1 / beta (densitySteps_subset (moderateSteps_subset i.2))
        ≤ 1 / (k : ℝ) ^ 2 * (#M * (k : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hsum (by positivity)
      _ = #M := by rw [mul_comm, mul_assoc, mul_one_div_cancel hk.ne', mul_one]
  · have h1 := C.μ₀_le
    have h2 := C.num.inv_k_le
    have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
    have : 1 / (k : ℝ) ^ 2 ≤ 1 / k := by
      apply one_div_le_one_div_of_le C.k_pos; nlinarith
    linarith

/-- AM-GM for the moderate steps: `∏_{i ∈ S*} β_i ≥ β^{|S*|}`. -/
theorem prod_moderate_ge :
    betaAvg k ℓ μ ini ^ #(moderateSteps k ℓ μ ini) ≤
      ∏ i ∈ (moderateSteps k ℓ μ ini).attach,
        beta (densitySteps_subset (moderateSteps_subset i.2)) := by
  classical
  rcases (moderateSteps k ℓ μ ini).eq_empty_or_nonempty with h | h
  · rw [Finset.card_eq_zero.2 h, pow_zero]
    apply le_of_eq; symm
    apply Finset.prod_eq_one
    intro i _
    have := i.2
    simp only [h, Finset.notMem_empty] at this
  set M := moderateSteps k ℓ μ ini
  set b : M → ℝ := fun i => beta (densitySteps_subset (moderateSteps_subset i.2))
  have hb : ∀ i, 0 < b i := fun i => C.beta_pos_of_mem (moderateSteps_subset i.2)
  have hAM := prod_le_avg_pow M.attach (fun i => 1 / b i) (fun i _ => (one_div_pos.2 (hb i)).le)
  rw [Finset.card_attach] at hAM
  have hβ : betaAvg k ℓ μ ini = #M / ∑ i ∈ M.attach, 1 / b i := by
    unfold betaAvg; rw [if_pos h]
  have hsum : 0 < ∑ i ∈ M.attach, 1 / b i :=
    Finset.sum_pos (fun i _ => one_div_pos.2 (hb i)) (by simpa using h)
  have hM : (0 : ℝ) < #M := by exact_mod_cast h.card_pos
  have hprod : 0 < ∏ i ∈ M.attach, b i := Finset.prod_pos fun i _ => hb i
  rw [Finset.prod_div_distrib, Finset.prod_const_one] at hAM
  have e : (∑ i ∈ M.attach, 1 / b i) / #M = 1 / betaAvg k ℓ μ ini := by
    rw [hβ, one_div_div]
  rw [e, one_div_pow] at hAM
  have hβpos := C.betaAvg_pos
  rw [div_le_div_iff₀ hprod (by positivity), one_mul, one_mul] at hAM
  exact hAM

end Context

end ExponentialRamsey
