/-
# Section 8: The Zigzag Lemma

We follow the proof in the paper: `clip k p₀ h p` is the paper's `p(h)` of (35), and
`W i = ∑_{h ≥ 1} Δ_i(h) / α_h` (the inner sum of (38)).

* `zigzag_upper`: equation (38);
* `W_density_ge` (Claim 8.2), `W_red_ge` (Claim 8.3), `W_blue_ge` (Claim 8.4);
* `lemma_8_1`: [paper: Lemma 8.1, the Zigzag Lemma];
* `lemma_8_5`: [paper: Lemma 8.5] `s ≤ β t / (1 - β) + o(k)`.
-/
import ExponentialRamsey.Book.Sec7d

namespace ExponentialRamsey

open Finset Real Config

section Clip

variable {k : ℕ} {p₀ : ℝ}

/-- `p(h)` from (35): `p(1) = min{p, q₁}` and, for `h ≥ 2`, `p` clamped to `[q_{h-1}, q_h]`. -/
noncomputable def clip (k : ℕ) (p₀ : ℝ) (h : ℕ) (p : ℝ) : ℝ :=
  if h ≤ 1 then min p (qh k p₀ 1) else max (qh k p₀ (h - 1)) (min p (qh k p₀ h))

theorem clip_mono (hk : 1 ≤ k) (h : ℕ) {p p' : ℝ} (hp : p ≤ p') :
    clip k p₀ h p ≤ clip k p₀ h p' := by
  unfold clip; split_ifs
  · exact min_le_min_right _ hp
  · exact max_le_max le_rfl (min_le_min_right _ hp)

/-- The telescoping decomposition (37): `∑_{h=1}^N (p(h) - q_{h-1}) + q₀ = min{p, q_N}`. -/
theorem sum_clip (hk : 1 ≤ k) (p : ℝ) : ∀ N : ℕ, 1 ≤ N →
    ∑ h ∈ Icc 1 N, (clip k p₀ h p - qh k p₀ (h - 1)) + p₀ = min p (qh k p₀ N) := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => simp [clip, qh_zero]
  | succ N hN ih =>
    rw [Finset.sum_Icc_succ_top (by omega), add_right_comm, ih]
    simp only [clip, show ¬ (N + 1 ≤ 1) by omega, if_false, Nat.add_sub_cancel]
    have hq := qh_mono (p₀ := p₀) hk (Nat.le_succ N)
    rcases le_total p (qh k p₀ N) with h | h
    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left h]
      ring
    · rw [min_eq_right h]
      rw [max_eq_right (le_min h hq)]; ring

/-- `∑_{h=1}^N (p'(h) - p(h)) = p' - p` when `p, p' ≤ q_N`. -/
theorem sum_clip_sub (hk : 1 ≤ k) {N : ℕ} (hN : 1 ≤ N) {p p' : ℝ} (hp : p ≤ qh k p₀ N)
    (hp' : p' ≤ qh k p₀ N) :
    ∑ h ∈ Icc 1 N, (clip k p₀ h p' - clip k p₀ h p) = p' - p := by
  have h1 := sum_clip (p₀ := p₀) hk p N hN
  have h2 := sum_clip (p₀ := p₀) hk p' N hN
  rw [min_eq_left hp] at h1
  rw [min_eq_left hp'] at h2
  have : ∑ h ∈ Icc 1 N, (clip k p₀ h p' - clip k p₀ h p) =
      ∑ h ∈ Icc 1 N, (clip k p₀ h p' - qh k p₀ (h - 1)) -
        ∑ h ∈ Icc 1 N, (clip k p₀ h p - qh k p₀ (h - 1)) := by
    rw [← Finset.sum_sub_distrib]; congr 1; ext h; ring
  rw [this]; linarith

/-- If `p, p' ≥ q_h` then `p(h) = p'(h)`. -/
theorem clip_eq_of_ge (hk : 1 ≤ k) {h : ℕ} (hh : 1 ≤ h) {p : ℝ} (hp : qh k p₀ h ≤ p) :
    clip k p₀ h p = qh k p₀ h := by
  unfold clip; split_ifs with h1
  · have : h = 1 := by omega
    subst this; exact min_eq_right hp
  · rw [min_eq_right hp]; exact max_eq_right (qh_mono hk (by omega))

/-- If `p ≤ q_{h-1}` (and `h ≥ 2`) then `p(h) = q_{h-1}`. -/
theorem clip_eq_of_le (hk : 1 ≤ k) {h : ℕ} (hh : 2 ≤ h) {p : ℝ} (hp : p ≤ qh k p₀ (h - 1)) :
    clip k p₀ h p = qh k p₀ (h - 1) := by
  unfold clip; rw [if_neg (by omega)]
  exact max_eq_left ((min_le_left _ _).trans hp)

theorem clip_le (hk : 1 ≤ k) {h : ℕ} (hh : 1 ≤ h) (p : ℝ) : clip k p₀ h p ≤ qh k p₀ h := by
  unfold clip; split_ifs with h1
  · have : h = 1 := by omega
    subst this; exact min_le_right _ _
  · exact max_le (qh_mono hk (by omega)) (min_le_right _ _)

theorem le_clip (hk : 1 ≤ k) {h : ℕ} (hh : 2 ≤ h) (p : ℝ) : qh k p₀ (h - 1) ≤ clip k p₀ h p := by
  unfold clip; rw [if_neg (by omega)]; exact le_max_left _ _

/-- The weighted sum `∑_{h=1}^N (p'(h) - p(h)) / α_h`. -/
noncomputable def wsum (k : ℕ) (p₀ : ℝ) (N : ℕ) (p p' : ℝ) : ℝ :=
  ∑ h ∈ Icc 1 N, (clip k p₀ h p' - clip k p₀ h p) / alpha k h

theorem wsum_nonneg (hk : 1 ≤ k) (N : ℕ) {p p' : ℝ} (hpp : p ≤ p') : 0 ≤ wsum k p₀ N p p' := by
  unfold wsum
  exact Finset.sum_nonneg fun h _ => div_nonneg (sub_nonneg.2 (clip_mono hk h hpp))
    (alpha_nonneg _)

/-- For an increase `p ≤ p' ≤ q_{h₁}`: `∑_h Δ(h)/α_h ≥ (p' - p)/α_{h₁}`. -/
theorem wsum_ge_of_le (hk : 1 ≤ k) {N : ℕ} (hN : 1 ≤ N) {p p' : ℝ} (hpp : p ≤ p')
    (hp' : p' ≤ qh k p₀ N) {h₁ : ℕ} (hh₁ : 1 ≤ h₁) (hp'h : p' ≤ qh k p₀ h₁) :
    (p' - p) / alpha k h₁ ≤ wsum k p₀ N p p' := by
  have hp : p ≤ qh k p₀ N := hpp.trans hp'
  rw [← sum_clip_sub hk hN hp hp', Finset.sum_div]
  unfold wsum
  apply Finset.sum_le_sum
  intro h hh
  rw [Finset.mem_Icc] at hh
  have hΔ : 0 ≤ clip k p₀ h p' - clip k p₀ h p := sub_nonneg.2 (clip_mono hk h hpp)
  by_cases hle : h ≤ h₁
  · exact div_le_div_of_nonneg_left hΔ (alpha_pos hk h) (alpha_mono hk hle)
  · -- `h > h₁`: both `p, p' ≤ q_{h-1}`, so `Δ(h) = 0`
    push Not at hle
    have hq : qh k p₀ h₁ ≤ qh k p₀ (h - 1) := qh_mono hk (by omega)
    rw [clip_eq_of_le hk (by omega) (hp'h.trans hq),
      clip_eq_of_le hk (by omega) ((hpp.trans hp'h).trans hq)]
    simp

/-- For a decrease `p' ≤ p` with `q_h ≤ p'` for all `1 ≤ h < h₀`:
`∑_h Δ(h)/α_h ≥ (p' - p)/α_{h₀}`. -/
theorem wsum_ge_of_ge (hk : 1 ≤ k) {N : ℕ} (hN : 1 ≤ N) {p p' : ℝ} (hpp : p' ≤ p)
    (hp : p ≤ qh k p₀ N) {h₀ : ℕ} (hh₀ : 1 ≤ h₀)
    (hlow : ∀ h, 1 ≤ h → h < h₀ → qh k p₀ h ≤ p') :
    (p' - p) / alpha k h₀ ≤ wsum k p₀ N p p' := by
  have hp' : p' ≤ qh k p₀ N := hpp.trans hp
  rw [← sum_clip_sub hk hN hp hp', Finset.sum_div]
  unfold wsum
  apply Finset.sum_le_sum
  intro h hh
  rw [Finset.mem_Icc] at hh
  have hΔ : clip k p₀ h p' - clip k p₀ h p ≤ 0 := sub_nonpos.2 (clip_mono hk h hpp)
  by_cases hlt : h < h₀
  · have h1 := hlow h hh.1 hlt
    rw [clip_eq_of_ge hk hh.1 h1, clip_eq_of_ge hk hh.1 (h1.trans hpp)]
    simp
  · push Not at hlt
    rw [div_le_div_iff₀ (alpha_pos hk h₀) (alpha_pos hk h)]
    exact mul_le_mul_of_nonpos_left (alpha_mono hk hlt) hΔ

end Clip

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- The number of heights we need: `N = ⌈2 log k / ε⌉ + 1`. -/
noncomputable def Nh (k : ℕ) : ℕ := ⌈2 * Real.log k / eps k⌉₊ + 1

/-- `W_i = ∑_{h=1}^N Δ_i(h)/α_h`. -/
noncomputable def W (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℝ :=
  wsum k ini.p (Nh k) (state k ℓ μ ini (i - 1)).p (state k ℓ μ ini i).p

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem p_le_qN (i : ℕ) : (state k ℓ μ ini i).p ≤ qh k ini.p (Nh k) := by
  have h1 := height_le_log (p₀ := ini.p) (p := (state k ℓ μ ini i).p) C.one_le_k (p_le_one _)
    C.inv_k_le_p₀
  have h2 : height k ini.p (state k ℓ μ ini i).p ≤ Nh k := by
    have : (height k ini.p (state k ℓ μ ini i).p : ℝ) ≤ Nh k := by
      unfold Nh; push_cast
      have := Nat.le_ceil (2 * Real.log k / eps k); linarith
    exact_mod_cast this
  exact (le_qh_height C.one_le_k).trans (qh_mono C.one_le_k h2)

/-- Equation (38): `∑_{i=1}^m W_i ≤ N ≤ 2 log k / ε + 2`. -/
theorem zigzag_upper :
    ∑ i ∈ Icc 1 (finalStep k ℓ μ ini), W k ℓ μ ini i ≤ 2 * Real.log k / eps k + 2 := by
  have hk := C.one_le_k
  unfold W wsum
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_div]
  have hle : ∀ h ∈ Icc 1 (Nh k),
      (∑ i ∈ Icc 1 (finalStep k ℓ μ ini), (clip k ini.p h (state k ℓ μ ini i).p -
        clip k ini.p h (state k ℓ μ ini (i - 1)).p)) / alpha k h ≤ 1 := by
    intro h hh
    rw [Finset.mem_Icc] at hh
    rw [sum_Icc_sub (fun i => clip k ini.p h (state k ℓ μ ini i).p), state_zero,
      div_le_one (alpha_pos hk h)]
    have h1 := clip_le (p₀ := ini.p) hk hh.1 (state k ℓ μ ini (finalStep k ℓ μ ini)).p
    by_cases h2 : h = 1
    · subst h2
      have : clip k ini.p 1 ini.p = ini.p := by
        unfold clip; simp only [le_refl, if_true]
        apply min_eq_left
        have := qh_mono (p₀ := ini.p) hk (show 0 ≤ 1 by norm_num); rwa [qh_zero] at this
      rw [this]
      have := qh_sub_pred (k := k) (p₀ := ini.p) (h := 1) le_rfl
      simp only [Nat.sub_self, qh_zero] at this
      linarith
    · have h3 := le_clip (p₀ := ini.p) hk (show 2 ≤ h by omega) ini.p
      have := qh_sub_pred (k := k) (p₀ := ini.p) (h := h) hh.1
      linarith
  calc ∑ h ∈ Icc 1 (Nh k), (∑ i ∈ Icc 1 (finalStep k ℓ μ ini), (clip k ini.p h (state k ℓ μ ini i).p -
        clip k ini.p h (state k ℓ μ ini (i - 1)).p)) / alpha k h
      ≤ ∑ _h ∈ Icc 1 (Nh k), (1 : ℝ) := Finset.sum_le_sum hle
    _ = Nh k := by simp
    _ ≤ 2 * Real.log k / eps k + 2 := by
        unfold Nh; push_cast
        have := Nat.ceil_lt_add_one (show 0 ≤ 2 * Real.log k / eps k by
          have := C.eps_pos
          have : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk)
          positivity)
        linarith

/-- `W_i ≥ 0` for `i ∈ D`. -/
theorem W_deg_nonneg {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) : 0 ≤ W k ℓ μ ini i :=
  wsum_nonneg C.one_le_k _ (C.lemma_6_4_deg hi)

/-- `W_i ≥ 0` for `i ∈ S`. -/
theorem W_density_nonneg {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) : 0 ≤ W k ℓ μ ini i :=
  wsum_nonneg C.one_le_k _ (C.lemma_6_4_density hi)

/-- [paper: Claim 8.2] (39): `W_i ≥ (1 - ε^{1/2})(1 - β_i)/β_i` for `i ∈ S*`. -/
theorem W_moderate_ge {i : ℕ} (hi : i ∈ moderateSteps k ℓ μ ini) :
    (1 - eps k ^ (1 / 2 : ℝ)) * ((1 - beta (densitySteps_subset (moderateSteps_subset hi))) /
      beta (densitySteps_subset (moderateSteps_subset hi))) ≤ W k ℓ μ ini i := by
  have hS := moderateSteps_subset hi
  have hk := C.one_le_k
  have hε := C.eps_pos
  obtain ⟨hβ, h52⟩ := C.lemma_5_2 hS
  set β := beta (densitySteps_subset hS)
  set pp := (state k ℓ μ ini (i - 1)).p
  set pi := (state k ℓ μ ini i).p
  set h := height k ini.p pp
  set h' := height k ini.p pi
  have hmono : pp ≤ pi := C.lemma_6_4_density hS
  have hhh : h ≤ h' := height_mono hk hmono
  have hw := wsum_ge_of_le (p₀ := ini.p) hk (show 1 ≤ Nh k by unfold Nh; omega) hmono
    (C.p_le_qN i) one_le_height (le_qh_height hk)
  -- `α_{h'} = (1 + ε)^{h' - h} α_h ≤ (1 + ε)^{ε^{-1/4}} α_h`
  have hmod := (mem_moderateSteps.1 hi).2
  have hα : alpha k h' ≤ (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ))) * alpha k h := by
    have e : alpha k h' = (1 + eps k) ^ (h' - h) * alpha k h := by
      rw [← alpha_add one_le_height]; congr 1; omega
    rw [e]
    apply mul_le_mul_of_nonneg_right _ (alpha_nonneg _)
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le (by linarith)
    rw [Nat.cast_sub hhh]
    unfold hgt at hmod
    exact hmod
  have hαpos := alpha_pos hk h
  have hα'pos := alpha_pos hk h'
  have hβ1 : 0 ≤ (1 - β) / β := div_nonneg (by linarith [C.beta_le (densitySteps_subset hS),
    C.μ_le]) hβ.le
  have hnum := C.num.n82
  -- `(p_i - p_{i-1})/α_{h'} ≥ (1-ε)(1-β)/β · α_h / α_{h'} ≥ (1 - ε^{1/2})(1-β)/β`
  refine le_trans ?_ hw
  rw [le_div_iff₀ hα'pos]
  calc (1 - eps k ^ (1 / 2 : ℝ)) * ((1 - β) / β) * alpha k h'
      ≤ (1 - eps k ^ (1 / 2 : ℝ)) * ((1 - β) / β) *
          ((1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ))) * alpha k h) := by
        apply mul_le_mul_of_nonneg_left hα
        exact mul_nonneg (by linarith [C.num.eps_half]) hβ1
    _ = ((1 - eps k ^ (1 / 2 : ℝ)) * (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ)))) *
          ((1 - β) / β) * alpha k h := by ring
    _ ≤ (1 - eps k) * ((1 - β) / β) * alpha k h := by
        apply mul_le_mul_of_nonneg_right _ hαpos.le
        exact mul_le_mul_of_nonneg_right hnum hβ1
    _ ≤ pi - pp := h52

/-- [paper: Claim 8.3] `W_i ≥ -(1 + ε)²` for `i ∈ R`. -/
theorem W_red_ge {i : ℕ} (hi : i ∈ redSteps k ℓ μ ini) : -(1 + eps k) ^ 2 ≤ W k ℓ μ ini i := by
  have hk := C.one_le_k
  have hε := C.eps_pos
  set pp := (state k ℓ μ ini (i - 1)).p
  set pi := (state k ℓ μ ini i).p
  by_cases hinc : pp ≤ pi
  · have := wsum_nonneg (p₀ := ini.p) hk (Nh k) hinc
    have : 0 ≤ (1 + eps k) ^ 2 := by positivity
    unfold W; linarith
  push Not at hinc
  set h := height k ini.p pp
  set h0 := max 1 (h - 2)
  have h65 : h ≤ height k ini.p pi + 2 := C.lemma_6_5_red hi
  have hlow : ∀ j, 1 ≤ j → j < h0 → qh k ini.p j ≤ pi := by
    intro j hj hjh
    have hj2 : j < h - 2 := by
      have := hjh; simp only [h0, lt_max_iff] at this; omega
    have h2 : 2 ≤ height k ini.p pi := by omega
    have := qh_height_sub_one_lt (p₀ := ini.p) (p := pi) hk h2
    exact (qh_mono hk (by omega)).trans this.le
  have hw := wsum_ge_of_ge (p₀ := ini.p) hk (show 1 ≤ Nh k by unfold Nh; omega) hinc.le
    (C.p_le_qN (i - 1)) (le_max_left _ _) hlow
  have h64 := C.lemma_6_4_red hi
  have hα : alpha k h ≤ (1 + eps k) ^ 2 * alpha k h0 := by
    rw [← alpha_add (le_max_left _ _)]
    have : h ≤ h0 + 2 := by have := le_max_right 1 (h - 2); omega
    exact alpha_mono hk this
  have hα0 := alpha_pos hk h0
  unfold W
  refine le_trans ?_ hw
  rw [le_div_iff₀ hα0]
  nlinarith

/-- `W_{i-1} + W_i` is the weighted sum for the pair of steps `(i - 1, i)`. -/
theorem W_pair {i : ℕ} :
    W k ℓ μ ini (i - 1) + W k ℓ μ ini i =
      wsum k ini.p (Nh k) (state k ℓ μ ini (i - 1 - 1)).p (state k ℓ μ ini i).p := by
  unfold W wsum
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun h _ => ?_
  ring

/-- [paper: Claim 8.4] (43): `W_{i-1} + W_i ≥ -2ε^{-1/2}` for `i ∈ B`. -/
theorem W_blue_ge {i : ℕ} (hi : i ∈ bigBlueSteps k ℓ μ ini) :
    -(2 * eps k ^ (-(1 / 2 : ℝ))) ≤ W k ℓ μ ini (i - 1) + W k ℓ μ ini i := by
  have hk := C.one_le_k
  have hε := C.eps_pos
  have hK := C.one_le_eps_rpow_neg_half
  rw [C.W_pair]
  set pp := (state k ℓ μ ini (i - 1 - 1)).p
  set pi := (state k ℓ μ ini i).p
  by_cases hinc : pp ≤ pi
  · have := wsum_nonneg (p₀ := ini.p) hk (Nh k) hinc; linarith
  push Not at hinc
  set h := height k ini.p pp
  set h' := height k ini.p pi
  have hlow : ∀ j, 1 ≤ j → j < h' → qh k ini.p j ≤ pi := by
    intro j hj hjh
    have := qh_height_sub_one_lt (p₀ := ini.p) (p := pi) hk (by omega)
    exact (qh_mono hk (by omega)).trans this.le
  have hw := wsum_ge_of_ge (p₀ := ini.p) hk (show 1 ≤ Nh k by unfold Nh; omega) hinc.le
    (C.p_le_qN (i - 1 - 1)) one_le_height hlow
  have h64 := C.lemma_6_4_blue hi
  have h65 := C.lemma_6_5_blue hi
  -- `α_h ≤ (1 + ε)^{2ε^{-1/2} + 1} α_{h'} ≤ 2 α_{h'}`
  have hα : alpha k h ≤ 2 * alpha k h' := by
    by_cases hhh : h ≤ h'
    · have := alpha_mono hk hhh; have := alpha_nonneg (k := k) h'; linarith
    push Not at hhh
    have e : alpha k h = (1 + eps k) ^ (h - h') * alpha k h' := by
      rw [← alpha_add one_le_height]; congr 1; omega
    rw [e]
    apply mul_le_mul_of_nonneg_right _ (alpha_nonneg _)
    refine le_trans ?_ C.num.n84
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le (by linarith)
    rw [Nat.cast_sub hhh.le]
    linarith
  have hα0 := alpha_pos hk h'
  refine le_trans ?_ hw
  rw [le_div_iff₀ hα0]
  have hKα : eps k ^ (-(1 / 2 : ℝ)) * alpha k h ≤ eps k ^ (-(1 / 2 : ℝ)) * (2 * alpha k h') :=
    mul_le_mul_of_nonneg_left hα (by linarith)
  nlinarith

/-- (45): the lower bound for `∑_i W_i`. -/
theorem zigzag_lower :
    (1 - eps k ^ (1 / 2 : ℝ)) * ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
          beta (densitySteps_subset (moderateSteps_subset i.2))) -
      (1 + eps k) ^ 2 * #(redSteps k ℓ μ ini) -
      2 * eps k ^ (-(1 / 2 : ℝ)) * #(bigBlueSteps k ℓ μ ini) ≤
      ∑ i ∈ Icc 1 (finalStep k ℓ μ ini), W k ℓ μ ini i := by
  classical
  set Wf := W k ℓ μ ini
  -- split `[m] = D ∪ B ∪ R ∪ S`
  rw [← degSteps_union_mainSteps, Finset.sum_union disjoint_degSteps_mainSteps,
    ← bigBlueSteps_union_redOrDensitySteps,
    Finset.sum_union disjoint_bigBlueSteps_redOrDensitySteps, ← redSteps_union_densitySteps,
    Finset.sum_union disjoint_redSteps_densitySteps]
  -- the degree steps preceding big blue steps
  set D' := (bigBlueSteps k ℓ μ ini).image (· - 1)
  have hD' : D' ⊆ degSteps k ℓ μ ini := by
    intro j hj
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
    exact sub_one_mem_degSteps (bigBlueSteps_subset hi)
  have hinj : Set.InjOn (· - 1) (bigBlueSteps k ℓ μ ini : Set ℕ) := by
    intro a ha b hb hab
    have := two_le_of_mem_mainSteps (bigBlueSteps_subset ha)
    have := two_le_of_mem_mainSteps (bigBlueSteps_subset hb)
    simp only at hab; omega
  have hDsum : ∑ i ∈ bigBlueSteps k ℓ μ ini, Wf (i - 1) ≤ ∑ j ∈ degSteps k ℓ μ ini, Wf j := by
    rw [← Finset.sum_image (f := Wf) hinj]
    exact Finset.sum_le_sum_of_subset_of_nonneg hD' fun j hj _ => C.W_deg_nonneg hj
  have hB : -(2 * eps k ^ (-(1 / 2 : ℝ))) * #(bigBlueSteps k ℓ μ ini) ≤
      ∑ i ∈ bigBlueSteps k ℓ μ ini, (Wf (i - 1) + Wf i) := by
    rw [mul_comm, ← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi => C.W_blue_ge hi
  have hR : -((1 + eps k) ^ 2) * #(redSteps k ℓ μ ini) ≤ ∑ i ∈ redSteps k ℓ μ ini, Wf i := by
    rw [mul_comm, ← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi => C.W_red_ge hi
  have hS : (1 - eps k ^ (1 / 2 : ℝ)) * ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
      ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
        beta (densitySteps_subset (moderateSteps_subset i.2))) ≤
      ∑ i ∈ densitySteps k ℓ μ ini, Wf i := by
    rw [Finset.mul_sum]
    calc ∑ i ∈ (moderateSteps k ℓ μ ini).attach, (1 - eps k ^ (1 / 2 : ℝ)) *
          ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
            beta (densitySteps_subset (moderateSteps_subset i.2)))
        ≤ ∑ i ∈ (moderateSteps k ℓ μ ini).attach, Wf i.1 :=
          Finset.sum_le_sum fun i _ => C.W_moderate_ge i.2
      _ = ∑ i ∈ moderateSteps k ℓ μ ini, Wf i := Finset.sum_attach _ _
      _ ≤ ∑ i ∈ densitySteps k ℓ μ ini, Wf i :=
          Finset.sum_le_sum_of_subset_of_nonneg moderateSteps_subset
            fun i hi _ => C.W_density_nonneg hi
  rw [Finset.sum_add_distrib] at hB
  linarith

/-- The error term in the Zigzag Lemma (which is `O(k^{7/8})`). -/
noncomputable def errZ (k : ℕ) : ℝ :=
  k * ((1 + eps k) ^ 2 / (1 - eps k ^ (1 / 2 : ℝ)) - 1) +
    (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) / (1 - eps k ^ (1 / 2 : ℝ))

/-- [paper: Lemma 8.1] (The Zigzag Lemma) `∑_{i ∈ S*} (1 - β_i)/β_i ≤ t + O(k^{7/8})`. -/
theorem lemma_8_1 :
    ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
          beta (densitySteps_subset (moderateSteps_subset i.2))) ≤
      #(redSteps k ℓ μ ini) + errZ k := by
  have h1 := C.zigzag_upper
  have h2 := C.zigzag_lower
  have hε := C.eps_pos
  have hs := C.num.eps_half
  have hs1 : 0 < 1 - eps k ^ (1 / 2 : ℝ) := by linarith
  -- `ε^{-1/2} |B| ≤ k^{1/8} k^{3/4} = k^{7/8}`
  have hB : eps k ^ (-(1 / 2 : ℝ)) * #(bigBlueSteps k ℓ μ ini) ≤ (k : ℝ) ^ (7 / 8 : ℝ) := by
    have h3 := C.card_bigBlueSteps_le
    have h4 : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ (k : ℝ) ^ (3 / 4 : ℝ) :=
      Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast C.ℓ_le) (by norm_num)
    rw [eps_rpow_neg_half]
    have hk0 : (0 : ℝ) ≤ (k : ℝ) ^ (1 / 8 : ℝ) := by positivity
    calc (k : ℝ) ^ (1 / 8 : ℝ) * #(bigBlueSteps k ℓ μ ini) ≤ (k : ℝ) ^ (1 / 8 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) :=
          mul_le_mul_of_nonneg_left (h3.trans h4) hk0
      _ = (k : ℝ) ^ (7 / 8 : ℝ) := by
          rw [← Real.rpow_add (by have := C.k_pos; positivity)]; norm_num
  have ht : (#(redSteps k ℓ μ ini) : ℝ) ≤ k := by
    exact_mod_cast (card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red).le
  set Sg := ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
          beta (densitySteps_subset (moderateSteps_subset i.2)))
  set t := (#(redSteps k ℓ μ ini) : ℝ)
  have h5 : (1 - eps k ^ (1 / 2 : ℝ)) * Sg ≤
      (1 + eps k) ^ 2 * t + 2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2 := by
    linarith
  have h6 : Sg ≤ ((1 + eps k) ^ 2 * t + 2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) /
      (1 - eps k ^ (1 / 2 : ℝ)) := by
    rw [le_div_iff₀ hs1]; linarith
  refine h6.trans ?_
  unfold errZ
  have hrat : 0 ≤ (1 + eps k) ^ 2 / (1 - eps k ^ (1 / 2 : ℝ)) - 1 := by
    rw [sub_nonneg, le_div_iff₀ hs1, one_mul]
    have := Real.rpow_nonneg hε.le (1 / 2 : ℝ); nlinarith
  have e : ((1 + eps k) ^ 2 * t + 2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) /
      (1 - eps k ^ (1 / 2 : ℝ)) = t + t * ((1 + eps k) ^ 2 / (1 - eps k ^ (1 / 2 : ℝ)) - 1) +
        (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) / (1 - eps k ^ (1 / 2 : ℝ)) := by
    field_simp; ring
  rw [e]
  have := mul_le_mul_of_nonneg_right ht hrat
  linarith

/-- The error term in Lemma 8.5. -/
noncomputable def err85 (k : ℕ) : ℝ := errZ k + 3 * eps k ^ (1 / 4 : ℝ) * k

theorem errZ_nonneg : 0 ≤ errZ k := by
  have hε := C.eps_pos
  have hs := C.num.eps_half
  have hs1 : 0 < 1 - eps k ^ (1 / 2 : ℝ) := by linarith
  unfold errZ
  have hrat : 0 ≤ (1 + eps k) ^ 2 / (1 - eps k ^ (1 / 2 : ℝ)) - 1 := by
    rw [sub_nonneg, le_div_iff₀ hs1, one_mul]
    have := Real.rpow_nonneg hε.le (1 / 2 : ℝ); nlinarith
  have : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast C.one_le_k)
  have := C.k_pos
  positivity

/-- [paper: Lemma 8.5] `s ≤ β/(1 - β) · t + O(k^{1-c})`. -/
theorem lemma_8_5 :
    (#(densitySteps k ℓ μ ini) : ℝ) ≤
      betaAvg k ℓ μ ini / (1 - betaAvg k ℓ μ ini) * #(redSteps k ℓ μ ini) + err85 k := by
  classical
  have hβ := C.betaAvg_pos
  have hβ1 : betaAvg k ℓ μ ini ≤ 1 / 2 := C.betaAvg_le.trans C.μ_le
  have hβ1' : 0 < 1 - betaAvg k ℓ μ ini := by linarith
  have himm := C.lemma_7_5
  have hZ := C.lemma_8_1
  have hZ0 := C.errZ_nonneg
  have hsplit : (#(densitySteps k ℓ μ ini) : ℝ) =
      #(moderateSteps k ℓ μ ini) + #(densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini) := by
    rw [Finset.card_sdiff_of_subset moderateSteps_subset,
      Nat.cast_sub (Finset.card_le_card moderateSteps_subset)]; ring
  set t := (#(redSteps k ℓ μ ini) : ℝ)
  set β := betaAvg k ℓ μ ini
  have ht : 0 ≤ t := Nat.cast_nonneg _
  have hfrac : 0 ≤ β / (1 - β) * t := by positivity
  -- the moderate steps: `|S*| (1/β - 1) = ∑ (1 - β_i)/β_i ≤ t + errZ`
  have hmod : (#(moderateSteps k ℓ μ ini) : ℝ) ≤ β / (1 - β) * t + errZ k := by
    rcases (moderateSteps k ℓ μ ini).eq_empty_or_nonempty with h | h
    · rw [h, Finset.card_empty, Nat.cast_zero]; linarith
    have hβdef : β = #(moderateSteps k ℓ μ ini) / ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        1 / beta (densitySteps_subset (moderateSteps_subset i.2)) := by
      show betaAvg k ℓ μ ini = _
      unfold betaAvg; rw [if_pos h]
    have hsum : ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        ((1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
          beta (densitySteps_subset (moderateSteps_subset i.2))) =
        ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
          1 / beta (densitySteps_subset (moderateSteps_subset i.2)) -
            #(moderateSteps k ℓ μ ini) := by
      have hc : ∀ i ∈ (moderateSteps k ℓ μ ini).attach,
          (1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
            beta (densitySteps_subset (moderateSteps_subset i.2)) =
          1 / beta (densitySteps_subset (moderateSteps_subset i.2)) - 1 := by
        intro i _
        have := C.beta_pos_of_mem (moderateSteps_subset i.2)
        field_simp
      rw [Finset.sum_congr rfl hc, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_attach,
        nsmul_eq_mul, mul_one]
    rw [hsum] at hZ
    set S1 := ∑ i ∈ (moderateSteps k ℓ μ ini).attach,
        1 / beta (densitySteps_subset (moderateSteps_subset i.2))
    set M := (#(moderateSteps k ℓ μ ini) : ℝ)
    have hM : 0 < M := by
      show (0 : ℝ) < (#(moderateSteps k ℓ μ ini) : ℝ); exact_mod_cast h.card_pos
    have hS1 : 0 < S1 := by
      apply Finset.sum_pos _ (by simpa using h)
      intro i _; exact one_div_pos.2 (C.beta_pos_of_mem (moderateSteps_subset i.2))
    -- `M = β S1`, so `M (1 - β) = β (S1 - M) ≤ β (t + errZ)`
    have hMβ : M = β * S1 := by rw [hβdef]; field_simp
    have h1 : M * (1 - β) ≤ β * (t + errZ k) := by
      have : M * (1 - β) = β * (S1 - M) := by rw [hMβ]; ring
      rw [this]; exact mul_le_mul_of_nonneg_left hZ hβ.le
    have h2 : M ≤ β * (t + errZ k) / (1 - β) := by rw [le_div_iff₀ hβ1']; exact h1
    have h3 : β / (1 - β) ≤ 1 := by rw [div_le_one hβ1']; linarith
    calc M ≤ β * (t + errZ k) / (1 - β) := h2
      _ = β / (1 - β) * t + β / (1 - β) * errZ k := by ring
      _ ≤ β / (1 - β) * t + 1 * errZ k := by gcongr
      _ = _ := by ring
  unfold err85
  linarith

end Context

end ExponentialRamsey
