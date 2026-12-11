/-
# Section 14, part 3: the proof of Lemma 14.2
-/
import ExponentialRamsey.NearDiag.Sec14b

namespace ExponentialRamsey

open Finset Real Filter

/-- `M (k+1) ≤ e^{ck}` for large `k`. -/
theorem eventually_exp_ge {c : ℝ} (hc : 0 < c) (M : ℝ) :
    ∀ᶠ k : ℕ in atTop, M * ((k : ℝ) + 1) ≤ exp (c * k) := by
  filter_upwards [eventually_ge_atTop 1,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (4 * (|M| + 1) / c ^ 2)] with k hk1 hk
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hq := Real.quadratic_le_exp_of_nonneg (show 0 ≤ c * k by positivity)
  have h1 : 4 * (|M| + 1) ≤ c ^ 2 * k := by
    rw [div_le_iff₀ (by positivity)] at hk; linarith
  have h2 : M * ((k : ℝ) + 1) ≤ (|M| + 1) * (2 * k) := by
    have := le_abs_self M
    nlinarith [abs_nonneg M]
  have h3 : (|M| + 1) * (2 * k) ≤ (c * k) ^ 2 / 2 := by
    have : (c * k) ^ 2 / 2 = c ^ 2 * k * k / 2 := by ring
    rw [this]; nlinarith
  nlinarith [sq_nonneg (c * k)]

/-- A blue book `(S, T)` together with a blue `K_j` in `T` gives a blue `K_{|S| + j}`. -/
theorem hasClique_of_book {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {X S T : Finset V} (h : IsBlueBook G X S T) {j : ℕ} (hT : HasClique Gᶜ j T) :
    HasClique Gᶜ (#S + j) X := by
  obtain ⟨hSX, hTX, hST, hS, hSTadj⟩ := h
  obtain ⟨Q, hQT, hQ⟩ := hT
  have hdisj : Disjoint S Q := hST.mono_right hQT
  refine ⟨S ∪ Q, Finset.union_subset hSX (hQT.trans hTX), ?_, ?_⟩
  · rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
    refine ⟨hS, hQ.isClique, fun a ha b hb _ => ?_⟩
    have := hSTadj a ha b (hQT hb)
    exact ⟨this, this.symm⟩
  · rw [Finset.card_union_of_disjoint hdisj, hQ.card_eq]

/-- The lower bound for `|T|` in the proof of Lemma 14.2. -/
theorem lemma_14_2_lower {σ₀ γ θ k N C C' a T : ℝ} {b : ℕ} (hk : 0 < k) (hγ0 : 0 < γ)
    (hσ₀0 : 0 ≤ σ₀)
    (hσ : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b) (ha : 3 / 4 * k ≤ a) (hNa : N / 2 ≤ N - a)
    (hN : exp (-(k / 400)) * C / 2 ≤ N)
    (h145 : (1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C' ≤ C) (hC' : 0 ≤ C')
    (hT : σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) * (N - a) ≤ T) :
    exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 2) * C' ≤ T := by
  have ha0 : 0 < a := by linarith
  have hE : exp (-((b : ℝ) ^ 2 / k)) ≤ exp (-3 * (b : ℝ) ^ 2 / (4 * a)) := by
    apply Real.exp_le_exp.2
    rw [neg_mul, neg_div, neg_le_neg_iff, div_le_div_iff₀ (by positivity) hk]
    nlinarith [sq_nonneg (b : ℝ)]
  have hγb : γ ^ b * (1 / γ) ^ b = 1 := by rw [← mul_pow, mul_one_div_cancel hγ0.ne', one_pow]
  have hNa' : 0 ≤ N - a := le_trans (by
    have : 0 ≤ exp (-(k / 400)) * C / 2 := by
      have hC : 0 ≤ C := le_trans (by positivity) h145
      positivity
    linarith) hNa
  have hNpos : 0 ≤ N := by
    have hC : 0 ≤ C := le_trans (by positivity) h145
    have : 0 ≤ exp (-(k / 400)) * C / 2 := by positivity
    linarith
  -- chain of inequalities
  have h1 : γ ^ b * exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) * (N / 2) ≤ T := by
    refine le_trans ?_ hT
    apply mul_le_mul (mul_le_mul hσ hE (exp_pos _).le (by positivity)) hNa (by positivity)
      (by positivity)
  have h2 : γ ^ b * exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) *
      (exp (-(k / 400)) * ((1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C') / 4) ≤ T := by
    refine le_trans ?_ h1
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    have := mul_le_mul_of_nonneg_left h145 (exp_pos (-(k / 400))).le
    linarith
  have e : γ ^ b * exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) *
      (exp (-(k / 400)) * ((1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C') / 4) =
      exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 1 / 2) * C' / 4 := by
    have : exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 1 / 2) =
        exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) * exp (-(k / 400)) *
          exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) := by
      simp only [← Real.exp_add]; congr 1; field_simp; ring
    rw [this]
    calc γ ^ b * exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) *
        (exp (-(k / 400)) * ((1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C') / 4) =
        (γ ^ b * (1 / γ) ^ b) * (exp (-(θ * k)) * exp (-((b : ℝ) ^ 2 / k)) * exp (-(k / 400)) *
          exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2)) * C' / 4 := by ring
      _ = _ := by rw [hγb, one_mul]
  rw [e] at h2
  have h3 : exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 2) * C' ≤
      exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 1 / 2) * C' / 4 := by
    have e2 : exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 2) =
        exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 1 / 2) * exp (-(3 / 2)) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [e2]
    have : exp (-(3 / 2) : ℝ) ≤ 1 / 4 := by
      rw [Real.exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
      have h1 := Real.exp_one_gt_d9
      have h2 := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 1 / 2 by norm_num)
      have e : exp (3 / 2 : ℝ) = exp 1 * exp (1 / 2) := by rw [← Real.exp_add]; norm_num
      rw [e]; norm_num at h2 ⊢; nlinarith
    have hpos := exp_pos (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 1 / 2)
    nlinarith [mul_nonneg hpos.le hC']
  linarith

/-- In the proof of Lemma 14.2: `R(k, a) ≤ C(k+a, a) ≤ 2^{-(ℓ-a)} C(k+ℓ, ℓ) ≤ n/10000 - 1`. -/
theorem ramsey_count_bound {k a ℓ : ℕ} {C N : ℝ} (hC : C = ((k + ℓ).choose ℓ : ℝ)) (haℓ : a ≤ ℓ)
    (hℓk : ℓ ≤ k) (hℓa : (9 : ℝ) * k / 100 - 1 ≤ (ℓ - a : ℕ))
    (F1 : 40000 * 2 * ((k : ℝ) + 1) ≤ exp (1 / 20 * k)) (hk : (10000 : ℝ) ≤ k)
    (hN : exp (-(k / 400 : ℝ)) * C ≤ 2 * N) (hEC : 1000000 * ((k : ℝ) + 1) ≤ exp (-(k / 400)) * C) :
    (ramsey k a : ℝ) ≤ N / 10000 - 1 := by
  have h1 : (ramsey k a : ℝ) ≤ (k + a).choose a := by exact_mod_cast ramsey_le_choose k a
  have h2 : (2 : ℝ) ^ (ℓ - a) * (k + a).choose a ≤ C := by
    rw [hC]; exact_mod_cast two_pow_mul_choose_le haℓ hℓk
  have h3 : 40000 * exp ((k : ℝ) / 400) ≤ (2 : ℝ) ^ (ℓ - a) := by
    have hl2 : (0.69 : ℝ) ≤ Real.log 2 := by have := Real.log_two_gt_d9; linarith
    have e : (2 : ℝ) ^ (ℓ - a) = exp ((ℓ - a : ℕ) * Real.log 2) := by
      rw [← Real.log_rpow (by norm_num), Real.exp_log (by positivity), Real.rpow_natCast]
    rw [e]
    have h40 : (40000 : ℝ) ≤ exp (1 / 20 * k) := by nlinarith
    have : 40000 * exp ((k : ℝ) / 400) ≤ exp (1 / 20 * k) * exp (k / 400) :=
      mul_le_mul_of_nonneg_right h40 (exp_pos _).le
    refine this.trans ?_
    rw [← Real.exp_add]; apply Real.exp_le_exp.2
    have h5 : (0.69 : ℝ) * ((9 : ℝ) * k / 100 - 1) ≤ 0.69 * ((ℓ - a : ℕ) : ℝ) :=
      mul_le_mul_of_nonneg_left hℓa (by norm_num)
    have h6 : (0.69 : ℝ) * ((ℓ - a : ℕ) : ℝ) ≤ (ℓ - a : ℕ) * Real.log 2 := by
      rw [mul_comm]; exact mul_le_mul_of_nonneg_left hl2 (Nat.cast_nonneg _)
    linarith
  have h4 : ((k + a).choose a : ℝ) ≤ exp (-(k / 400 : ℝ)) * C / 40000 := by
    have e : exp (-(k / 400 : ℝ)) * exp (k / 400) = 1 := by rw [← Real.exp_add]; simp
    have h7 := mul_le_mul_of_nonneg_right h3 (Nat.cast_nonneg ((k + a).choose a))
    have h8 : 40000 * exp ((k : ℝ) / 400) * ((k + a).choose a : ℝ) ≤ C := by linarith
    rw [le_div_iff₀ (by norm_num)]
    have h9 := mul_le_mul_of_nonneg_left h8 (exp_pos (-(k / 400 : ℝ))).le
    have e2 : exp (-(k / 400 : ℝ)) * (40000 * exp ((k : ℝ) / 400) * ((k + a).choose a : ℝ)) =
        40000 * ((k + a).choose a : ℝ) * (exp (-(k / 400 : ℝ)) * exp (k / 400)) := by ring
    rw [e2, e] at h9
    linarith
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith
  linarith

/-- `σ₀^b ≥ γ^b e^{-θk}` in the proof of Lemma 14.2. -/
theorem pow_lower {σ₀ γ x θ k : ℝ} {b : ℕ} (hγ : 0 < γ) (hx0 : 0 ≤ x) (hx : x ≤ 1 / 4000)
    (hb : (b : ℝ) ≤ k / 10 + 1) (hk : 10000 ≤ k) (hθ : θ = 1 / 5000) (he : σ₀ = γ * (1 - x)) :
    γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by
  rw [he, mul_pow]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have h1 := exp_neg_two_mul_le hx0 (by linarith)
  calc exp (-(θ * k)) ≤ exp (-2 * x) ^ b := by
        rw [← Real.exp_nat_mul]; apply Real.exp_le_exp.2
        have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg _
        rw [hθ]; nlinarith
    _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h1 b

set_option maxHeartbeats 800000 in
/-- [paper: Lemma 14.2] (assuming Lemmas 13.7 and 13.8, through Theorem 13.1). -/
theorem lemma_14_2 (h137 : Lemma_13_7) (h138 : Lemma_13_8) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, 9 / 10 * (k : ℝ) ≤ ℓ → ℓ ≤ k →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        (ℓ : ℝ) / (k + ℓ) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) →
        2 * (#U : ℝ) < exp (-(k / 400 : ℝ)) * (k + ℓ).choose ℓ := by
  set θ : ℝ := 1 / 5000 with hθ
  filter_upwards [theorem_13_1 h137 h138 (show (0 : ℝ) < θ by norm_num),
    eventually_ge_atTop 10000,
    eventually_exp_ge (c := 1 / 20) (by norm_num) (40000 * 2),
    eventually_exp_ge (c := 1 / 10) (by norm_num) 1000000,
    eventually_exp_ge (c := 1 / 10000) (by norm_num) 1000] with
    k h131 hk F1 F2 F3
  intro ℓ hℓ hℓk V _ G _ U hred hblue hdens
  have hkR : (10000 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hℓR : (ℓ : ℝ) ≤ k := by exact_mod_cast hℓk
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = (ℓ : ℝ) / (k + ℓ) := ⟨_, rfl⟩
  rw [← hγ] at hdens
  have hkℓ0 : (0 : ℝ) < k + ℓ := by positivity
  have hγ919 : 9 / 19 ≤ γ := by rw [hγ, le_div_iff₀ hkℓ0]; linarith
  have hγ1 : γ ≤ 1 / 2 := by rw [hγ, div_le_iff₀ hkℓ0]; linarith
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  have hCexp : exp ((ℓ : ℝ) / 2) ≤ C := hC ▸ exp_half_le_choose hℓk
  by_contra hcon
  push Not at hcon
  set N : ℝ := (#U : ℝ) with hN
  -- `e^{-k/400} C` is huge
  have hbig : 1000000 * ((k : ℝ) + 1) * exp (k / 400) ≤ exp (-(k / 400)) * C * exp (k / 400) := by
    have h1 : exp (-(k / 400 : ℝ)) * C * exp (k / 400) = C := by
      rw [mul_comm _ C, mul_assoc, ← Real.exp_add]; simp
    rw [h1]
    refine le_trans ?_ hCexp
    have : 1000000 * ((k : ℝ) + 1) * exp (k / 400) ≤ exp (1 / 10 * k) * exp (k / 400) :=
      mul_le_mul_of_nonneg_right F2 (exp_pos _).le
    refine this.trans ?_
    rw [← Real.exp_add]; apply Real.exp_le_exp.2; linarith
  have hEC : 1000000 * ((k : ℝ) + 1) ≤ exp (-(k / 400)) * C :=
    le_of_mul_le_mul_right hbig (exp_pos _)
  have hNbig : 500000 * ((k : ℝ) + 1) ≤ N := by linarith
  have hN0 : 0 < N := by nlinarith
  -- the parameters `a = ⌊9ℓ/10⌋`, `ℓ₁ = ⌊9k/10⌋` and `b = ℓ - ℓ₁`
  obtain ⟨a, ha⟩ : ∃ a, a = 9 * ℓ / 10 := ⟨_, rfl⟩
  obtain ⟨ℓ₁, hℓ₁⟩ : ∃ ℓ₁, ℓ₁ = 9 * k / 10 := ⟨_, rfl⟩
  have hℓ₁ℓ : ℓ₁ ≤ ℓ := by
    have : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    have : 9 * k ≤ 10 * ℓ := by exact_mod_cast this
    omega
  obtain ⟨b, hb⟩ : ∃ b, b = ℓ - ℓ₁ := ⟨_, rfl⟩
  have haℓ : a ≤ ℓ := by omega
  have hb7 : 7 * b ≤ a := by
    have : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    have : 9 * k ≤ 10 * ℓ := by exact_mod_cast this
    omega
  have ha0 : 0 < a := by
    have : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    have : 9 * k ≤ 10 * ℓ := by exact_mod_cast this
    omega
  have haR : 3 / 4 * (k : ℝ) ≤ a := by
    have h1 : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    have h2 : 9 * k ≤ 10 * ℓ := by exact_mod_cast h1
    have : 3 * k ≤ 4 * a := by omega
    have : (3 * k : ℝ) ≤ 4 * a := by exact_mod_cast this
    linarith
  have haR' : (a : ℝ) ≤ k := by exact_mod_cast (show a ≤ k by omega)
  have hbR : (b : ℝ) ≤ k / 10 + 1 := by
    have : 10 * b ≤ k + 10 := by omega
    have : (10 * b : ℝ) ≤ k + 10 := by exact_mod_cast this
    linarith
  have hℓ₁R : 9 * (k : ℝ) / 10 - 1 ≤ ℓ₁ := by
    have : 9 * k ≤ 10 * ℓ₁ + 10 := by omega
    have : (9 * k : ℝ) ≤ 10 * ℓ₁ + 10 := by exact_mod_cast this
    linarith
  have hℓa : (9 : ℝ) * k / 100 - 1 ≤ (ℓ - a : ℕ) := by
    have h1 : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    have h2 : 9 * k ≤ 10 * ℓ := by exact_mod_cast h1
    have : 9 * k ≤ 100 * (ℓ - a) + 100 := by omega
    have : (9 * k : ℝ) ≤ 100 * ((ℓ - a : ℕ) : ℝ) + 100 := by exact_mod_cast this
    linarith
  -- many vertices of high blue degree
  set ε : ℝ := 1 / 20000 with hε
  have hW := many_high_blue (G := G) (U := U) (γ := γ) (ε := ε) (by rw [hε]; norm_num)
    (by rw [hε]; linarith) (by linarith) hdens
  have hRa : (ramsey k a : ℝ) ≤ 2 * ε * N - 1 := by
    have : 2 * ε * N - 1 = N / 10000 - 1 := by rw [hε]; ring
    rw [this]
    exact ramsey_count_bound hC haℓ hℓk hℓa F1 hkR (by linarith) hEC
  have hW' : ramsey k a ≤ #(U.filter fun x => (γ - 2 * ε) * #U ≤ (#(blueNbhd G x U) : ℝ)) := by
    have : (ramsey k a : ℝ) ≤ #(U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) :=
      hRa.trans hW
    exact_mod_cast this
  -- the book
  set σ₀ := γ - 2 * ε - a / N with hσ₀
  have haN : (a : ℝ) / N ≤ 1 / 100000 := by
    rw [div_le_iff₀ hN0]; nlinarith
  have hσ₀1 : 7 / 15 ≤ σ₀ := by
    have : (0 : ℝ) ≤ a / N := by positivity
    rw [hσ₀]; linarith
  rcases lemma_14_3 G (X := U) (k := k) (a := a) (b := b) (μ := γ - 2 * ε) (σ₀ := σ₀) hW' hσ₀1
    (le_refl _) hb7 (by
      have : (a : ℝ) < (#U : ℝ) := by rw [← hN]; nlinarith
      exact_mod_cast this) ha0 with hcl | ⟨S, T, hST, hSc, hT⟩
  · exact hred hcl
  -- `T` contains no red `K_k` and no blue `K_{ℓ₁}`
  have hTU : T ⊆ U := hST.2.1
  have hTR : (#T : ℝ) < ramsey k ℓ₁ := by
    by_contra h
    push Not at h
    rcases hasClique_of_ramsey_le G (X := T) (by exact_mod_cast h) with h1 | h1
    · exact hred (h1.mono_set hTU)
    · have := hasClique_of_book hST h1
      rw [hSc, hb, Nat.sub_add_cancel hℓ₁ℓ] at this
      exact hblue this
  have hR := h131 ℓ₁ (by
    have : 10 * ℓ₁ ≤ 9 * k := by omega
    have : (10 * ℓ₁ : ℝ) ≤ 9 * k := by exact_mod_cast this
    linarith)
  obtain ⟨C', hC'⟩ : ∃ C' : ℝ, C' = ((k + ℓ₁).choose ℓ₁ : ℝ) := ⟨_, rfl⟩
  rw [← hC'] at hR
  have hC'0 : 0 < C' := by rw [hC']; exact_mod_cast Nat.choose_pos (by omega)
  -- the lower bound for `|T|`
  have hσb : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by
    have hx0 : 0 ≤ (2 * ε + a / N) / γ := by
      have : (0 : ℝ) ≤ a / N := by positivity
      apply div_nonneg (by rw [hε]; linarith) (by linarith)
    have hx : (2 * ε + a / N) / γ ≤ 1 / 4000 := by
      rw [div_le_iff₀ (by linarith)]; rw [hε] at *; linarith
    exact pow_lower (by linarith) hx0 hx hbR hkR hθ (by rw [hσ₀]; field_simp; ring)
  have h145 := fact_14_5 (k := k) (ℓ := ℓ) (b := b) (by omega) hℓk (by omega)
  rw [show ℓ - b = ℓ₁ by omega, ← hC', ← hC] at h145
  have h145' : (1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C' ≤ C := by
    have : 1 / γ = ((k : ℝ) + ℓ) / ℓ := by rw [hγ, one_div_div]
    rw [this]; exact h145
  have hlow := lemma_14_2_lower (σ₀ := σ₀) (γ := γ) (θ := θ) (N := N) (C := C) (C' := C')
    (a := a) (T := #T) hk0 (by linarith) (by linarith) hσb haR (by nlinarith) (by linarith) h145' hC'0.le hT
  have hnum := lemma_14_2_numeric hkR (Nat.cast_nonneg b) hbR hℓ₁R (le_refl θ)
  have hup : (#T : ℝ) < exp (-(ℓ₁ : ℝ) / 80 + θ * k) * C' := lt_of_lt_of_le hTR hR
  have : exp (-(ℓ₁ : ℝ) / 80 + θ * k) * C' ≤
      exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 2) * C' := by
    apply mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 _) hC'0.le
    rw [neg_div]; linarith
  linarith

end ExponentialRamsey
