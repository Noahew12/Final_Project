/-
# Section 13, part 1: Theorem 13.2

Definitions (natural logarithms, as in the paper's Section 13):
* `hE p = -p log p - (1-p) log(1-p)` (the entropy function `h*`);
* [paper: (68)] `G*_{µ,γ}(x, y) = γ/(1-γ) log(1/µ) + x log(1/(1-µ)) + y log(µ(x+y)/y)`;
* [paper: (69)] `f*_{ν,θ}(x, y) = (x+y) log(1/ν) + (1+θ-x) h*(θ/(1+θ-x))`.

[paper: Theorem 13.2] For `µ₀ ≤ µ ≤ 1/2 ≤ ν ≤ 1`, if a colouring of `K_n` (here: of a set `U`)
has red density at least `ν` and no red `K_k` and no blue `K_ℓ`, then there are
`0 ≤ x ≤ 1` and `0 ≤ y ≤ µx/(1-µ) + η` with `log n / k ≤ F*_{ν,k,ℓ}(x,y) + η` and
`log n / k ≤ G*_{µ,γ}(x,y) + η`. We state it directly with `f*` in place of `F*`, i.e. combined
with [paper: Observation 13.5] (`F* ≤ f*`, from the Erdős–Szekeres bound and Fact 12.1).
As everywhere in this formalization we assume `ℓ ≥ µ₀ k`.

The proof uses
* [paper: Lemma 13.3] `log n ≤ ℓ log(1/µ) + t log(1/(1-µ)) + s log(µ(s+t)/s) + ηk`;
* [paper: Lemma 13.4] `n ≤ e^{ηk} (1/ν)^{s+t} R(k-t, ℓ)`.
-/
import ExponentialRamsey.OffDiag.Sec10b
import ExponentialRamsey.Diag.Sec12

namespace ExponentialRamsey

open Finset Real Filter

/-- The entropy function `h*(p) = -p log p - (1-p) log(1-p)` (natural logarithm). -/
noncomputable def hE (p : ℝ) : ℝ := -(p * Real.log p) - (1 - p) * Real.log (1 - p)

/-- [paper: (68)] -/
noncomputable def Gstar (μ γ x y : ℝ) : ℝ :=
  γ / (1 - γ) * Real.log (1 / μ) + x * Real.log (1 / (1 - μ)) + y * Real.log (μ * (x + y) / y)

/-- [paper: (69)] -/
noncomputable def fstar (ν θ x y : ℝ) : ℝ :=
  (x + y) * Real.log (1 / ν) + (1 + θ - x) * hE (θ / (1 + θ - x))

theorem hE_eq (p : ℝ) : hE p = h2 p * Real.log 2 := by
  have hl2 : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  unfold hE h2; simp only [Real.logb]; field_simp

/-- [paper: Fact 12.1] in natural logarithms: `log C(a, b) ≤ a h*(b/a)`. -/
theorem log_choose_le {a b : ℕ} (hb : b ≤ a) : Real.log (a.choose b) ≤ a * hE (b / a) := by
  have h := logb_choose_le hb
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rw [hE_eq, ← mul_assoc]
  simp only [Real.logb] at h
  rwa [div_le_iff₀ hl2] at h

/-- The variant of `s_log_bound` for `µ ≥ 1/k`: `s log(µ/β) ≤ s log(µ(s+t)/s) + 2E(4 log k + 2)`. -/
theorem s_log_bound' {k : ℕ} (hk : 1 ≤ k) {s t E μ β : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hμ : 0 < μ) (hμ1 : μ ≤ 1) (hμlog : Real.log (1 / μ) ≤ Real.log k)
    (hβ : 1 / (k : ℝ) ^ 2 ≤ β) (hβμ : β ≤ μ) (hβ1 : β < 1)
    (h85 : s ≤ β / (1 - β) * t + E) :
    s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / s) + 2 * (E * (4 * Real.log k + 2)) := by
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlogk : 0 ≤ Real.log k := Real.log_nonneg hkR
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ
  rcases hs.lt_or_eq with hs | hs
  swap
  · subst hs; simp only [zero_mul, zero_add]; positivity
  have hsE : s - E ≤ β * (s + t) := by
    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      have e : (β / (1 - β) * t + E) * (1 - β) = β * t + E * (1 - β) := by
        have : (1 : ℝ) - β ≠ 0 := by linarith
        field_simp
      linarith
    nlinarith
  by_cases h2E : 2 * E ≤ s
  · have hsE0 : 0 < s - E := by linarith
    have hst : 0 < s + t := by linarith
    have hβ' : (s - E) / (s + t) ≤ β := by rw [div_le_iff₀ hst]; linarith
    have h1 : Real.log (μ / β) ≤ Real.log (μ * (s + t) / (s - E)) := by
      apply Real.log_le_log (by positivity)
      rw [div_le_div_iff₀ hβ0 hsE0]
      have := mul_le_mul_of_nonneg_left hβ' hμ.le
      rw [mul_div_assoc', div_le_iff₀ hst] at this
      linarith
    have h2 : Real.log (μ * (s + t) / (s - E)) =
        Real.log (μ * (s + t) / s) + Real.log (s / (s - E)) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      congr 1
      rw [div_mul_div_comm, mul_comm (μ * (s + t)) s, mul_div_mul_left _ _ hs.ne']
    have h3 : s * Real.log (s / (s - E)) ≤ 2 * E := by
      have := Real.log_le_sub_one_of_pos (show 0 < s / (s - E) by positivity)
      have e : s / (s - E) - 1 = E / (s - E) := by
        rw [div_sub_one hsE0.ne']; congr 1; ring
      rw [e] at this
      have h4 : s * (E / (s - E)) ≤ 2 * E := by
        rw [mul_div_assoc', div_le_iff₀ hsE0]; nlinarith
      nlinarith [mul_le_mul_of_nonneg_left this hs.le]
    calc s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / (s - E)) :=
          mul_le_mul_of_nonneg_left h1 hs.le
      _ = s * Real.log (μ * (s + t) / s) + s * Real.log (s / (s - E)) := by rw [h2]; ring
      _ ≤ s * Real.log (μ * (s + t) / s) + 2 * (E * (4 * Real.log k + 2)) := by nlinarith
  · push Not at h2E
    have h1 : Real.log (μ / β) ≤ 2 * Real.log k := by
      have : μ / β ≤ (k : ℝ) ^ 2 := by
        rw [div_le_iff₀ hβ0]
        have := mul_le_mul_of_nonneg_left hβ (show (0 : ℝ) ≤ (k : ℝ) ^ 2 by positivity)
        rw [mul_one_div_cancel (by positivity)] at this
        linarith
      calc Real.log (μ / β) ≤ Real.log ((k : ℝ) ^ 2) := Real.log_le_log (by positivity) this
        _ = 2 * Real.log k := by rw [Real.log_pow]; norm_num
    have h2 : Real.log μ ≤ Real.log (μ * (s + t) / s) := by
      apply Real.log_le_log hμ
      rw [le_div_iff₀ hs]; nlinarith
    have hlogμ : Real.log μ = -Real.log (1 / μ) := by
      rw [one_div, Real.log_inv, neg_neg]
    have h3 : s * Real.log μ ≥ -(2 * E * Real.log k) := by
      rw [hlogμ]
      have : 0 ≤ Real.log (1 / μ) := Real.log_nonneg (by rw [le_div_iff₀ hμ]; linarith)
      nlinarith
    have h4 : s * Real.log (μ / β) ≤ s * (2 * Real.log k) := mul_le_mul_of_nonneg_left h1 hs.le
    have h5 : s * Real.log μ ≤ s * Real.log (μ * (s + t) / s) := mul_le_mul_of_nonneg_left h2 hs.le
    nlinarith

/-- [paper: Lemmas 13.3 and 13.4] The Book Algorithm with `µ₀ ≤ µ ≤ 1/2`, on `X, Y` with red
density at least `ν ≥ 1/2` and `n ≤ 3|X|, 3|Y|`. -/
theorem lemma_13_3_4 {μ₀ η : ℝ} (hμ₀ : 0 < μ₀) (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → ∀ μ ν : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 →
      1 / 2 ≤ ν → ν ≤ 1 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
        G.CliqueFree k → Gᶜ.CliqueFree ℓ → ∀ X Y : Finset V, Disjoint X Y →
          ν ≤ redDensity G X Y → ∀ n : ℝ, 0 < n → n ≤ 3 * #X → n ≤ 3 * #Y →
          ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ μ / (1 - μ) * t + η * k ∧
            Real.log n ≤ ℓ * Real.log (1 / μ) + t * Real.log (1 / (1 - μ)) +
              s * Real.log (μ * (s + t) / s) + η * k ∧
            Real.log n ≤ (s + t) * Real.log (1 / ν) +
              Real.log ((k - t + ℓ).choose ℓ) + η * k := by
  set θ := η / 4 with hθ
  have hθ0 : 0 < θ := by positivity
  filter_upwards [book_algorithm.{0} hμ₀, errX_ge hθ0, ramsey34_le hθ0, err85_le hθ0,
    err85_mul_log_le (show 0 < θ / 2 by positivity), err85_nonneg,
    pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hθ0, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) (Real.log 3) hθ0,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (1 / μ₀)] with
    k hbook herrX hR34 hE hElog hE0 hpow hk1 hlog3 hkμ
  simp only [Real.rpow_zero, mul_one] at hlog3
  intro ℓ hℓ hℓk μ ν hμ hμ2 hν hν1 V _ G _ hred hblue X Y hXY hp n hn hnX hnY
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hμ0 : 0 < μ := lt_of_lt_of_le hμ₀ hμ
  obtain ⟨t, s, β, ht, hs, hβ1, hβ2, h85, hXb, hYb⟩ :=
    hbook ℓ hℓ hℓk μ hμ hμ2 G hred hblue X Y hXY (by linarith)
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  have hsR : (0 : ℝ) ≤ s := Nat.cast_nonneg _
  have htR : (0 : ℝ) ≤ t := Nat.cast_nonneg _
  refine ⟨t, s, ht, ?_, ?_, ?_⟩
  · -- `s ≤ µt/(1-µ) + ηk`
    have : β / (1 - β) * t ≤ μ / (1 - μ) * t := by
      apply mul_le_mul_of_nonneg_right _ htR
      rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith
    have : Context.err85 k ≤ η * k := by nlinarith
    linarith
  · -- Lemma 13.3
    have hR := hR34 ℓ hℓk
    have hX0 : (0 : ℝ) < #X := by linarith
    have hmain : errX k * μ ^ ℓ * (1 - μ) ^ t * (β / μ) ^ s * #X ≤ exp (θ * k) := hXb.trans hR
    have hlog := Real.log_le_log (by
      have := le_trans (exp_pos _).le herrX
      have : 0 < errX k := lt_of_lt_of_le (exp_pos _) herrX
      have : (0 : ℝ) < 1 - μ := by linarith
      positivity) hmain
    rw [Real.log_mul (by
        have : 0 < errX k := lt_of_lt_of_le (exp_pos _) herrX
        have : (0 : ℝ) < 1 - μ := by linarith
        positivity) hX0.ne',
      Real.log_mul (by
        have : 0 < errX k := lt_of_lt_of_le (exp_pos _) herrX
        have : (0 : ℝ) < 1 - μ := by linarith
        positivity) (by positivity),
      Real.log_mul (by
        have : 0 < errX k := lt_of_lt_of_le (exp_pos _) herrX
        have : (0 : ℝ) < 1 - μ := by linarith
        positivity) (by
        have : (0 : ℝ) < 1 - μ := by linarith
        positivity),
      Real.log_mul (lt_of_lt_of_le (exp_pos _) herrX).ne' (by positivity), Real.log_exp,
      Real.log_pow, Real.log_pow, Real.log_pow] at hlog
    have herr : -(θ * k) ≤ Real.log (errX k) := by
      rw [← Real.log_exp (-(θ * k))]; exact Real.log_le_log (exp_pos _) herrX
    have hn3 : Real.log n ≤ Real.log 3 + Real.log #X := by
      rw [← Real.log_mul (by norm_num) hX0.ne']; exact Real.log_le_log hn hnX
    have e1 : Real.log μ = -Real.log (1 / μ) := by rw [one_div, Real.log_inv, neg_neg]
    have e2 : Real.log (1 - μ) = -Real.log (1 / (1 - μ)) := by rw [one_div, Real.log_inv, neg_neg]
    have e3 : Real.log (β / μ) = -Real.log (μ / β) := by
      rw [← Real.log_inv, inv_div]
    -- `s log(µ/β) ≤ s log(µ(s+t)/s) + θ k`
    have hμlog : Real.log (1 / μ) ≤ Real.log k := by
      apply Real.log_le_log (by positivity)
      rw [div_le_iff₀ hμ0]
      have := mul_le_mul_of_nonneg_left hμ hk0.le
      rw [div_le_iff₀ hμ₀] at hkμ
      linarith
    have hsl := s_log_bound' hk1 hsR htR hE0 hμ0 (by linarith) hμlog hβ1 hβ2 (by linarith) h85
    rw [e1, e2, e3] at hlog
    push_cast at hlog
    nlinarith
  · -- Lemma 13.4
    have hR' : (ramsey (k - t) ℓ : ℝ) ≤ (k - t + ℓ).choose ℓ := by
      exact_mod_cast ramsey_le_choose (k - t) ℓ
    have hp1 : redDensity G X Y ≤ 1 := redDensity_le_one X Y
    have h1 := hpow (redDensity G X Y) (by linarith) hp1 (s + t) (by omega)
    have h2 : ν ^ (s + t) ≤ redDensity G X Y ^ (s + t) := pow_le_pow_left₀ (by linarith) hp (s + t)
    have hY0 : (0 : ℝ) ≤ #Y := Nat.cast_nonneg _
    have h3 : ν ^ (s + t) * exp (-(θ * k)) * (n / 3) < (k - t + ℓ).choose ℓ := by
      calc ν ^ (s + t) * exp (-(θ * k)) * (n / 3) ≤
          redDensity G X Y ^ (s + t) * exp (-(θ * k)) * #Y :=
            mul_le_mul (mul_le_mul_of_nonneg_right h2 (exp_pos _).le) (by linarith) (by positivity)
              (by have := redDensity_nonneg (G := G) X Y; positivity)
        _ ≤ (redDensity G X Y - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * #Y :=
            mul_le_mul_of_nonneg_right h1 hY0
        _ < ramsey (k - t) ℓ := hYb
        _ ≤ _ := hR'
    have hlog := Real.log_le_log (by positivity) h3.le
    rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_pow, Real.log_exp, Real.log_div hn.ne' (by norm_num)] at hlog
    have e1 : Real.log ν = -Real.log (1 / ν) := by rw [one_div, Real.log_inv, neg_neg]
    rw [e1] at hlog
    push_cast at hlog ⊢
    have : θ * k = η / 4 * k := by rw [hθ]
    linarith

end ExponentialRamsey
