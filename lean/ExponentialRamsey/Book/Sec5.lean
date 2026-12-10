/-
# Sections 4–5 at the level of the algorithm

* `card_getBook_ge`: [paper: Lemma 4.1] applied in every big blue step, so `|S| ≥ ℓ^{1/4}`;
* `card_bigBlueSteps_le`: [paper: Lemma 4.3] `|B| ≤ ℓ^{3/4}`;
* `obs_5_8`: [paper: Observation 5.8];
* `weight_centralX_ge`: [paper: Lemma 5.4];
* `lemma_5_2`, `lemma_5_3`: [paper: Lemmas 5.2, 5.3].
-/
import ExponentialRamsey.Book.Context

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

section Indices

theorem two_le_of_mem_mainSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) : 2 ≤ i := by
  obtain ⟨h1, -, ⟨j, rfl⟩⟩ := mem_mainSteps.1 hi; omega

theorem le_finalStep_of_mem_mainSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) :
    i ≤ finalStep k ℓ μ ini := (mem_mainSteps.1 hi).2.1

theorem sub_one_mem_degSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) :
    i - 1 ∈ degSteps k ℓ μ ini := by
  obtain ⟨h1, h2, ⟨j, rfl⟩⟩ := mem_mainSteps.1 hi
  exact mem_degSteps.2 ⟨by omega, by omega, ⟨j - 1, by omega⟩⟩

/-- Before the last step the algorithm has not stopped: `|X_i| > R(k, ℓ^{3/4})` and
`p_i > 1/k`. -/
theorem card_X_gt_of_lt {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    ramsey k (ell34 ℓ) < #(state k ℓ μ ini i).X := by
  have := not_stops_of_lt_finalStep hi
  rw [Stops, not_or, not_le] at this
  exact this.1

theorem p_gt_of_lt {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    1 / (k : ℝ) < (state k ℓ μ ini i).p := by
  have := not_stops_of_lt_finalStep hi
  rw [Stops, not_or, not_le] at this
  exact not_le.1 this.2

theorem Y_nonempty_of_p_pos {C : Config G} (h : 0 < C.p) : C.Y.Nonempty := by
  rw [← Finset.ne_empty_iff_nonempty]
  rintro hY
  simp [Config.p, redDensity, hY] at h

theorem X_nonempty_of_p_pos {C : Config G} (h : 0 < C.p) : C.X.Nonempty := by
  rw [← Finset.ne_empty_iff_nonempty]
  rintro hX
  simp [Config.p, redDensity, hX, redEdges] at h

theorem p_le_one (D : Config G) : D.p ≤ 1 := redDensity_le_one _ _

theorem p_nonneg (D : Config G) : 0 ≤ D.p := redDensity_nonneg _ _

end Indices

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem Y_nonempty_of_lt {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    (state k ℓ μ ini i).Y.Nonempty :=
  Y_nonempty_of_p_pos (lt_trans (by have := C.k_pos; positivity) (p_gt_of_lt hi))

/-- `α_{h(p)} ≤ ε p` whenever `p ≥ 1/k`. -/
theorem alpha_height_le {p : ℝ} (hp : 1 / (k : ℝ) ≤ p) :
    alpha k (height k ini.p p) ≤ eps k * p := by
  have hε := C.eps_pos
  rcases le_or_gt ini.p p with h | h
  · have := (obs_5_7 (p₀ := ini.p) C.one_le_k h).2
    have h1 := C.inv_k_le_p₀
    nlinarith
  · rw [alpha_height_of_le_q1 C.one_le_k]
    · have : eps k / k = eps k * (1 / k) := by ring
      rw [this]; exact mul_le_mul_of_nonneg_left hp hε.le
    · exact h.le.trans (by
        have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
        rwa [qh_zero] at this)

/-- `α_{h(p)} ≤ 1` for `p ≤ 1`. -/
theorem alpha_height_le_one {p : ℝ} (hp1 : p ≤ 1) : alpha k (height k ini.p p) ≤ 1 := by
  have hε := C.eps_pos
  have hε4 := C.eps_le_quarter
  rcases le_or_gt ini.p p with h | h
  · have := (obs_5_7 (p₀ := ini.p) C.one_le_k h).2
    have h1 : 1 / (k : ℝ) ≤ 1 := by
      rw [div_le_one C.k_pos]; exact_mod_cast C.one_le_k
    have h2 := C.p₀_pos
    nlinarith
  · rw [alpha_height_of_le_q1 C.one_le_k]
    · rw [div_le_one C.k_pos]
      have : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
      linarith
    · exact h.le.trans (by
        have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
        rwa [qh_zero] at this)

/-- [paper: Observation 5.8] If `i ∈ D` then every `x ∈ X_i` has at least
`(1 - ε^{1/2}) p_{i-1} |Y_i|` red neighbours in `Y_i`. -/
theorem obs_5_8 {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) {x : V} (hx : x ∈ (state k ℓ μ ini i).X) :
    (1 - eps k ^ (1 / 2 : ℝ)) * (state k ℓ μ ini (i - 1)).p * #(state k ℓ μ ini i).Y ≤
      #(redNbhd G x (state k ℓ μ ini i).Y) := by
  have hi' := mem_degSteps.1 hi
  have hlt : i - 1 < finalStep k ℓ μ ini := by omega
  rw [state_of_mem_degSteps hi] at hx ⊢
  set D := state k ℓ μ ini (i - 1)
  have hkeep := (mem_degKeep.1 hx).2
  refine le_trans ?_ hkeep
  show (1 - eps k ^ (1 / 2 : ℝ)) * D.p * #D.Y ≤
    (D.p - eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p D.p)) * #D.Y
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  have hp := p_gt_of_lt hlt
  have h1 := C.alpha_height_le hp.le
  have hε := C.eps_pos
  have h2 : eps k ^ (-(1 / 2 : ℝ)) * alpha k (height k ini.p D.p) ≤
      eps k ^ (-(1 / 2 : ℝ)) * (eps k * D.p) :=
    mul_le_mul_of_nonneg_left h1 (Real.rpow_nonneg hε.le _)
  rw [← mul_assoc, eps_rpow_neg_half_mul_self C.one_le_k] at h2
  linarith

/-- Equation (18): if `i ∈ R ∪ S` then every `x ∈ X_{i-1}` has at least `|Y_{i-1}|/(2k)` red
neighbours in `Y_{i-1}`. -/
theorem card_redNbhd_ge {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) {x : V}
    (hx : x ∈ (state k ℓ μ ini (i - 1)).X) :
    (#(state k ℓ μ ini (i - 1)).Y : ℝ) / (2 * k) ≤ #(redNbhd G x (state k ℓ μ ini (i - 1)).Y) := by
  have hD := sub_one_mem_degSteps hi
  have h := C.obs_5_8 hD hx
  have h2 := two_le_of_mem_mainSteps hi
  have hlt : i - 1 - 1 < finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hi; omega
  have hp := p_gt_of_lt hlt
  have he := C.num.eps_half
  have hk := C.k_pos
  refine le_trans ?_ h
  have hY : (0 : ℝ) ≤ #(state k ℓ μ ini (i - 1)).Y := Nat.cast_nonneg _
  have : 1 / (2 * (k : ℝ)) ≤ (1 - eps k ^ (1 / 2 : ℝ)) * (state k ℓ μ ini (i - 1 - 1)).p := by
    have : 1 / (2 * (k : ℝ)) = (1 / 2) * (1 / k) := by field_simp
    rw [this]
    apply mul_le_mul (by linarith) hp.le (by positivity) (by linarith)
  calc (#(state k ℓ μ ini (i - 1)).Y : ℝ) / (2 * k) = 1 / (2 * k) * #(state k ℓ μ ini (i - 1)).Y :=
        by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right this hY

/-- [paper: Lemma 4.1] in the algorithm: every big blue step adds at least `ℓ^{1/4}` vertices
to `B`. -/
theorem card_getBook_ge {i : ℕ} (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    ell14 ℓ ≤ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 := by
  classical
  have hmain := bigBlueSteps_subset hi
  have hlt : i - 1 < finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hmain
    have := two_le_of_mem_mainSteps hmain; omega
  set X := (state k ℓ μ ini (i - 1)).X
  have hX := card_X_gt_of_lt hlt
  obtain ⟨hσ, hb, hXa, ha, hnum⟩ := C.num.lemma41 μ C.μ₀_le C.μ_le #X hX
  have hW : ramsey k (ell23 ℓ) ≤ #(X.filter fun x => μ * #X ≤ (#(blueNbhd G x X) : ℝ)) := by
    have := (mem_bigBlueSteps.1 hi).2
    unfold numBigBlue at this
    convert this using 3 <;> rfl
  rcases lemma_4_1 G hW hσ le_rfl hb hXa ha hnum with h | ⟨S, T, hST, hS, hT⟩
  · exfalso
    obtain ⟨s, -, hs⟩ := h
    exact C.red s hs
  · rw [← hS]
    exact getBook_max μ X (mem_usefulBooks.2 ⟨hST, hS ▸ hT⟩)

/-- [paper: Lemma 4.3] `|B| ≤ ℓ^{3/4}`. -/
theorem card_bigBlueSteps_le : (#(bigBlueSteps k ℓ μ ini) : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) :=
  lemma_4_3 (Nat.le_ceil _) (fun _ hi => C.card_getBook_ge hi) C.blue

/-- [paper: Lemma 5.4] The central vertex has weight at least `-|X_{i-1}|/k^5`. -/
theorem weight_centralX_ge {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) :
    -(#(state k ℓ μ ini (i - 1)).X : ℝ) / k ^ 5 ≤
      weight G (state k ℓ μ ini (i - 1)).X (state k ℓ μ ini (i - 1)).Y (centralX hi) := by
  classical
  have hmain := redOrDensitySteps_subset hi
  have hlt : i - 1 < finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hmain
    have := two_le_of_mem_mainSteps hmain; omega
  set S := state k ℓ μ ini (i - 1)
  set cand := S.candidates μ
  have hcand : cand ⊆ S.X := fun x hx => (mem_candidates.1 hx).1
  -- the non-candidates all have large blue degree
  have hN : #(S.X \ cand) ≤ S.numBigBlue μ := by
    unfold numBigBlue
    apply Finset.card_le_card
    intro x hx
    rw [Finset.mem_sdiff] at hx
    rw [Finset.mem_filter]
    refine ⟨hx.1, ?_⟩
    by_contra h
    exact hx.2 (mem_candidates.2 ⟨hx.1, (not_le.1 h).le⟩)
  have hnb : S.numBigBlue μ < ramsey k (ell23 ℓ) := not_le.1 (mem_redOrDensitySteps.1 hi).2
  have hX := card_X_gt_of_lt hlt
  have hratio := C.num.ramsey_ratio
  have hk6 : (1 : ℝ) ≤ (k : ℝ) ^ 6 := one_le_pow₀ (by exact_mod_cast C.one_le_k)
  have hR23 : (ramsey k (ell23 ℓ) : ℝ) * k ^ 6 < #S.X := by
    have : (ramsey k (ell34 ℓ) : ℝ) < #S.X := by exact_mod_cast hX
    linarith
  have hNR : (#(S.X \ cand) : ℝ) + 1 ≤ ramsey k (ell23 ℓ) := by
    have : #(S.X \ cand) + 1 ≤ ramsey k (ell23 ℓ) := by omega
    exact_mod_cast this
  have h2N : 2 * #(S.X \ cand) ≤ #S.X := by
    have hk6' : (2 : ℝ) ≤ (k : ℝ) ^ 6 := by
      have : (2 : ℝ) ≤ k := by exact_mod_cast (le_trans (by norm_num) C.num.k_ge)
      nlinarith [pow_le_pow_right₀ (show (1 : ℝ) ≤ k by linarith) (show 1 ≤ 6 by norm_num)]
    have hRk : 2 * (ramsey k (ell23 ℓ) : ℝ) ≤ ramsey k (ell23 ℓ) * k ^ 6 := by
      have : (0 : ℝ) ≤ ramsey k (ell23 ℓ) := Nat.cast_nonneg _
      nlinarith
    have : (2 * #(S.X \ cand) : ℝ) ≤ #S.X := by linarith
    exact_mod_cast this
  have hw := weight_ge_of_max hcand (S.centralVertex_mem_candidates μ _)
    (fun y hy => S.centralVertex_max μ (candidates_nonempty_of_mem hi) hy) h2N
  refine le_trans ?_ hw
  have hk := C.k_pos
  have hk2 : (2 : ℝ) ≤ k := by
    have := C.num.k_ge; exact_mod_cast (le_trans (by norm_num) this)
  rw [neg_div, neg_le, neg_sub', sub_neg_eq_add, le_div_iff₀ (by positivity)]
  -- `(1 + 2N) k^5 ≤ 2 R k^5 ≤ 2 |X| / k ≤ |X|`
  have hR0 : (0 : ℝ) ≤ ramsey k (ell23 ℓ) := Nat.cast_nonneg _
  have h5 : (2 * (#(S.X \ cand) : ℝ) + 1) * k ^ 5 ≤ 2 * ramsey k (ell23 ℓ) * k ^ 5 := by
    apply mul_le_mul_of_nonneg_right _ (by positivity); linarith
  have h6 : 2 * (ramsey k (ell23 ℓ) : ℝ) * k ^ 5 * k ≤ 2 * #S.X := by
    have : (ramsey k (ell23 ℓ) : ℝ) * k ^ 6 = ramsey k (ell23 ℓ) * k ^ 5 * k := by ring
    linarith
  have h7 : 2 * (#S.X : ℝ) ≤ #S.X * k := by
    have : (0 : ℝ) ≤ #S.X := Nat.cast_nonneg _; nlinarith
  have h8 : 2 * (ramsey k (ell23 ℓ) : ℝ) * k ^ 5 ≤ #S.X := by
    by_contra hc; push Not at hc
    have := mul_lt_mul_of_pos_right hc hk
    linarith
  linarith

/-- The density condition of Step 4 fails in a density-boost step. -/
theorem not_redCond_of_mem_densitySteps {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    redDensity G (redNbhd G (centralX (densitySteps_subset hi)) (state k ℓ μ ini (i - 1)).X)
        (redNbhd G (centralX (densitySteps_subset hi)) (state k ℓ μ ini (i - 1)).Y) <
      (state k ℓ μ ini (i - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) := by
  obtain ⟨h, hc⟩ := mem_densitySteps.1 hi
  exact not_le.1 hc

/-- `β_i ≤ µ ≤ 1/2` for `i ∈ R ∪ S`. -/
theorem beta_le {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) : beta hi ≤ μ := by
  have h := (mem_candidates.1 ((state k ℓ μ ini (i - 1)).centralVertex_mem_candidates μ
    (candidates_nonempty_of_mem hi))).2
  unfold beta
  have hX : (0 : ℝ) < #(state k ℓ μ ini (i - 1)).X := by
    have := Finset.card_pos.2 ⟨_, centralX_mem hi⟩; exact_mod_cast this
  rw [div_le_iff₀ hX]
  exact h

theorem beta_nonneg {i : ℕ} (hi : i ∈ redOrDensitySteps k ℓ μ ini) : 0 ≤ beta hi := by
  unfold beta; positivity

/-- [paper: Lemma 5.2] If `i ∈ S` then `β_i > 0` and
`p_i - p_{i-1} ≥ (1 - ε)(1 - β_i)/β_i · α_{h(p_{i-1})}`. -/
theorem lemma_5_2 {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    0 < beta (densitySteps_subset hi) ∧
      (1 - eps k) * ((1 - beta (densitySteps_subset hi)) / beta (densitySteps_subset hi)) *
          alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤
        (state k ℓ μ ini i).p - (state k ℓ μ ini (i - 1)).p := by
  have hRS := densitySteps_subset hi
  have hmain := redOrDensitySteps_subset hRS
  have hlt : i - 1 < finalStep k ℓ μ ini := by
    have := le_finalStep_of_mem_mainSteps hmain
    have := two_le_of_mem_mainSteps hmain; omega
  set S := state k ℓ μ ini (i - 1) with hS
  set x := centralX hRS
  have hx : x ∈ S.X := centralX_mem hRS
  have hY := C.Y_nonempty_of_lt hlt
  have hX := card_X_gt_of_lt hlt
  have hk := C.k_pos
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
  -- `|X| ≥ k^6 ≥ k^5`
  have hR1 : (1 : ℝ) ≤ ramsey k (ell23 ℓ) := by
    have := one_le_ramsey (m := ell23 ℓ) C.one_le_k (Nat.one_le_iff_ne_zero.2 (by
      unfold ell23; rw [Ne, Nat.ceil_eq_zero, not_le]
      exact Real.rpow_pos_of_pos (by exact_mod_cast C.one_le_ℓ) _))
    exact_mod_cast this
  have hX6 : (k : ℝ) ^ 6 < #S.X := by
    have h1 := C.num.ramsey_ratio
    have h2 : (ramsey k (ell34 ℓ) : ℝ) < #S.X := by exact_mod_cast hX
    have h3 : (k : ℝ) ^ 6 ≤ (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) :=
      le_mul_of_one_le_right (by positivity) hR1
    linarith
  have hX5 : (k : ℝ) ^ 5 ≤ #S.X := by
    have : (k : ℝ) ^ 5 ≤ (k : ℝ) ^ 6 := pow_le_pow_right₀ hk1 (by norm_num)
    linarith
  have hX3 : 3 ≤ #S.X := by
    have : (3 : ℝ) ≤ #S.X := by
      have : (3 : ℝ) ≤ (k : ℝ) ^ 5 := by
        have := C.num.k_ge
        have : (256 : ℝ) ≤ k := by exact_mod_cast this
        have := le_self_pow₀ hk1 (show 5 ≠ 0 by norm_num)
        linarith
      linarith
    exact_mod_cast this
  have hβ : 2 * #(blueNbhd G x S.X) ≤ #S.X := by
    have h1 := C.beta_le hRS
    have h2 := C.μ_le
    unfold beta at h1
    have hXp : (0 : ℝ) < #S.X := lt_of_le_of_lt (by positivity) hX6
    rw [div_le_iff₀ hXp] at h1
    have : (2 * #(blueNbhd G x S.X) : ℝ) ≤ #S.X := by nlinarith
    exact_mod_cast this
  have hp := p_le_one S
  have hα := alpha_height_le_one C (p := S.p) hp
  have hαl := eps_div_le_alpha_height (p₀ := ini.p) (p := S.p) C.one_le_k
  have hα0 : 4 / (k : ℝ) ^ 4 < alpha k (height k ini.p S.p) :=
    lt_of_lt_of_le C.num.alpha_lower hαl
  have hεα : 6 / (k : ℝ) ^ 4 ≤ eps k * alpha k (height k ini.p S.p) :=
    C.num.eps_alpha.trans (mul_le_mul_of_nonneg_left hαl C.eps_pos.le)
  obtain ⟨hb, hdens⟩ := lemma_5_1 hx hY C.one_le_k (C.not_redCond_of_mem_densitySteps hi) hβ
    (C.weight_centralX_ge hRS) (C.card_redNbhd_ge hmain hx) hX5 hX3 hα0 hα C.eps_pos.le hεα
  have hstate : state k ℓ μ ini i = S.densityStep x hx := state_of_mem_densitySteps hi
  refine ⟨?_, ?_⟩
  · unfold beta; have : (0 : ℝ) < #(blueNbhd G x S.X) := by exact_mod_cast hb
    positivity
  · rw [hstate]
    show _ ≤ redDensity G (blueNbhd G x S.X) (redNbhd G x S.Y) - S.p
    unfold beta
    rw [le_sub_iff_add_le, add_comm]
    exact hdens

/-- [paper: Lemma 5.3] If `i ∈ S` then `p_i ≥ p_{i-1}` and `β_i ≥ 1/k²`. -/
theorem lemma_5_3 {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    (state k ℓ μ ini (i - 1)).p ≤ (state k ℓ μ ini i).p ∧
      1 / (k : ℝ) ^ 2 ≤ beta (densitySteps_subset hi) := by
  obtain ⟨hb, h⟩ := C.lemma_5_2 hi
  set β := beta (densitySteps_subset hi)
  set α := alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p)
  have hβμ := C.beta_le (densitySteps_subset hi)
  have hμ := C.μ_le
  have hε := C.eps_le_quarter
  have hαl := eps_div_le_alpha_height (p₀ := ini.p) (p := (state k ℓ μ ini (i - 1)).p) C.one_le_k
  have hαpos : 0 < α := lt_of_lt_of_le (by have := C.eps_pos; have := C.k_pos; positivity) hαl
  have hβ1 : 1 ≤ (1 - β) / β := by rw [le_div_iff₀ hb]; linarith
  have hfac : 0 ≤ (1 - eps k) * ((1 - β) / β) * α := by
    apply mul_nonneg (mul_nonneg (by linarith) (by linarith)) hαpos.le
  refine ⟨by linarith, ?_⟩
  -- `(1 - ε)(1 - β)α/β ≤ p_i - p_{i-1} ≤ 1`
  have hp1 := p_le_one (state k ℓ μ ini i)
  have hp0 := p_nonneg (state k ℓ μ ini (i - 1))
  have hle : (1 - eps k) * ((1 - β) / β) * α ≤ 1 := by linarith
  have : (1 - eps k) * (1 - β) * α ≤ β := by
    have e : (1 - eps k) * ((1 - β) / β) * α = (1 - eps k) * (1 - β) * α / β := by ring
    rw [e, div_le_one hb] at hle; exact hle
  have h4 : eps k / k / 4 ≤ (1 - eps k) * (1 - β) * α := by
    have h1 : (1 / 2 : ℝ) ≤ 1 - eps k := by linarith
    have h2 : (1 / 2 : ℝ) ≤ 1 - β := by linarith
    have hεk : 0 ≤ eps k / k := by have := C.eps_pos; have := C.k_pos; positivity
    calc eps k / k / 4 = (1 / 2) * (1 / 2) * (eps k / k) := by ring
      _ ≤ (1 - eps k) * (1 - β) * α :=
          mul_le_mul (mul_le_mul h1 h2 (by norm_num) (by linarith)) hαl hεk
            (mul_nonneg (by linarith) (by linarith))
  linarith [C.num.beta_lower]

end Context

end ExponentialRamsey
