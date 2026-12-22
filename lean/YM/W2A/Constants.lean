import Mathlib

/-!
# WP2-A: One-Cube constants and algebraic lemmas

This file defines the exact constants of the One Cube core specification
(`research/WP2_STATEMENT_SPEC_CUBE.md` §1):
* `q n = (2 + 1/n)^4`
* `mBP ϖ ℓ = 16 ϖ / (625 e^2 ℓ)`
* `mD α ℓ = log(1/α) / (2 ℓ)`

and proves the mandatory algebraic bounds and comparisons used in
Corollary 65 / Theorem 66.  No axioms, no `sorry`.
-/

namespace YM.W2A

noncomputable def q (n : ℕ) : ℝ := (2 + (1 : ℝ) / (n : ℝ)) ^ 4

noncomputable def mBP (ϖ ℓ : ℝ) : ℝ :=
  16 * ϖ / (625 * (Real.exp 1) ^ 2 * ℓ)

noncomputable def mD (α ℓ : ℝ) : ℝ :=
  Real.log (1 / α) / (2 * ℓ)

lemma q_eq_two : q 2 = (625 : ℝ) / 16 := by
  norm_num [q]

lemma q_bounds {n : ℕ} (hn : 2 ≤ n) :
    16 < q n ∧ q n ≤ (625 : ℝ) / 16 := by
  have hn0 : (0 : ℝ) < (n : ℝ) := by positivity
  have hn2 : (2 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hpos : (0 : ℝ) < 2 + (1 : ℝ) / (n : ℝ) := by positivity
  constructor
  · unfold q
    have hgt : (2 : ℝ) < 2 + 1 / (n : ℝ) := by
      have : (0 : ℝ) < 1 / (n : ℝ) := by positivity
      linarith
    have hpow : (2 : ℝ) ^ 4 < (2 + 1 / (n : ℝ)) ^ 4 := by
      exact pow_lt_pow_left₀ hgt (by norm_num) (by norm_num)
    norm_num at hpow ⊢
    exact hpow
  · unfold q
    have hle : 2 + (1 : ℝ) / (n : ℝ) ≤ 5 / 2 := by
      have hdiv : (1 : ℝ) / (n : ℝ) ≤ 1 / 2 := by
        rw [div_le_div_iff₀ hn0 (by norm_num)]
        linarith
      linarith
    have hpow : (2 + 1 / (n : ℝ)) ^ 4 ≤ (5 / 2 : ℝ) ^ 4 := by
      exact pow_le_pow_left₀ (le_of_lt hpos) hle 4
    norm_num at hpow ⊢
    exact hpow

lemma q_pos {n : ℕ} (hn : 2 ≤ n) : 0 < q n := by
  have := (q_bounds hn).1
  linarith

lemma q_le {n : ℕ} (hn : 2 ≤ n) : q n ≤ (625 : ℝ) / 16 :=
  (q_bounds hn).2

lemma q_gt_sixteen {n : ℕ} (hn : 2 ≤ n) : (16 : ℝ) < q n :=
  (q_bounds hn).1

/-- `q n` written in the form used in Theorem 64. -/
lemma q_eq_formula (n : ℕ) : q n = (2 + (1 : ℝ) / (n : ℝ)) ^ 4 := rfl

lemma exp_one_pos : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1

lemma exp_one_sq_pos : (0 : ℝ) < (Real.exp 1) ^ 2 := by positivity

lemma mBP_pos {ϖ ℓ : ℝ} (hϖ : 0 < ϖ) (hℓ : 0 < ℓ) : 0 < mBP ϖ ℓ := by
  unfold mBP
  positivity

lemma mBP_nonneg {ϖ ℓ : ℝ} (hϖ : 0 ≤ ϖ) (hℓ : 0 < ℓ) : 0 ≤ mBP ϖ ℓ := by
  unfold mBP
  positivity

lemma mD_pos {α ℓ : ℝ} (hα0 : 0 < α) (hα1 : α < 1) (hℓ : 0 < ℓ) :
    0 < mD α ℓ := by
  unfold mD
  have h1 : 1 < 1 / α := by
    rw [lt_div_iff₀ hα0]
    linarith
  have hlog : 0 < Real.log (1 / α) := Real.log_pos h1
  positivity

/-- The stronger lattice rate `m_n = ϖ/(e² q_n n)` dominates the rational rate
`16ϖ/(625 e² n)` for `n ≥ 2` and `ϖ > 0`. -/
lemma rational_rate_le {n : ℕ} (hn : 2 ≤ n) {ϖ : ℝ} (hϖ : 0 < ϖ) :
    16 * ϖ / (625 * (Real.exp 1) ^ 2 * (n : ℝ)) ≤
      ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ)) := by
  have hn0 : (0 : ℝ) < (n : ℝ) := by positivity
  have he2 : (0 : ℝ) < (Real.exp 1) ^ 2 := exp_one_sq_pos
  have hq0 : 0 < q n := q_pos hn
  have hqle : q n ≤ 625 / 16 := q_le hn
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  -- Cross multiply: `16ϖ * (e² q n n) ≤ ϖ * (625 e² n)`.
  have hkey : 16 * q n ≤ 625 := by linarith
  have hpos : 0 < ϖ * (Real.exp 1) ^ 2 * (n : ℝ) := by positivity
  have : ϖ * ((Real.exp 1) ^ 2 * (n : ℝ)) * (16 * q n) ≤
      ϖ * ((Real.exp 1) ^ 2 * (n : ℝ)) * 625 := by
    exact mul_le_mul_of_nonneg_left hkey (le_of_lt (by positivity : 0 < ϖ * ((Real.exp 1) ^ 2 * (n : ℝ))))
  nlinarith [this]

/-- Physical-time comparison: for a lattice spacing `a > 0` and `n a ≤ ℓ`,
`τ * m_* ≤ (τ/a) * (16ϖ/(625 e² n))`. -/
lemma physical_time_rational_rate {ϖ ℓ n a τ : ℝ}
    (hϖ : 0 < ϖ) (ha : 0 < a) (hn : 0 < n) (hnℓ : n * a ≤ ℓ) (_hℓ : 0 < ℓ)
    (hτ : 0 ≤ τ) :
    mBP ϖ ℓ * τ ≤ (τ / a) * (16 * ϖ / (625 * (Real.exp 1) ^ 2 * n)) := by
  unfold mBP
  have he2 : (0 : ℝ) < (Real.exp 1) ^ 2 := exp_one_sq_pos
  have hna : 0 < n * a := mul_pos hn ha
  have h1 : 16 * ϖ / (625 * (Real.exp 1) ^ 2 * ℓ) ≤
      16 * ϖ / (625 * (Real.exp 1) ^ 2 * (n * a)) := by
    apply div_le_div_of_nonneg_left
    · positivity
    · positivity
    · nlinarith
  have h2 : 16 * ϖ / (625 * (Real.exp 1) ^ 2 * (n * a)) =
      (1 / a) * (16 * ϖ / (625 * (Real.exp 1) ^ 2 * n)) := by
    field_simp
  calc
    16 * ϖ / (625 * (Real.exp 1) ^ 2 * ℓ) * τ
        ≤ (16 * ϖ / (625 * (Real.exp 1) ^ 2 * (n * a))) * τ := by
          exact mul_le_mul_of_nonneg_right h1 hτ
    _ = (τ / a) * (16 * ϖ / (625 * (Real.exp 1) ^ 2 * n)) := by
          rw [h2]; ring

/-- Physical-time comparison with the exact Lemma-63 rate `ϖ/(e² q_n n)`. -/
lemma physical_time_exact_rate {n : ℕ} (hn : 2 ≤ n) {ϖ ℓ a τ : ℝ}
    (hϖ : 0 < ϖ) (ha : 0 < a) (hnℓ : (n : ℝ) * a ≤ ℓ) (hℓ : 0 < ℓ)
    (hτ : 0 ≤ τ) :
    mBP ϖ ℓ * τ ≤ (τ / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ))) := by
  have hn0 : (0 : ℝ) < (n : ℝ) := by positivity
  have he2 : (0 : ℝ) < (Real.exp 1) ^ 2 := exp_one_sq_pos
  have hq0 : 0 < q n := q_pos hn
  have hqle : q n ≤ 625 / 16 := q_le hn
  have hna : 0 < (n : ℝ) * a := mul_pos hn0 ha
  -- First compare `1/ℓ ≤ 1/(n a)`, then `1/q n ≥ 16/625`.
  have hstep1 : ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ) * a) ≥
      16 * ϖ / (625 * (Real.exp 1) ^ 2 * ((n : ℝ) * a)) := by
    rw [ge_iff_le, div_le_div_iff₀ (by positivity) (by positivity)]
    have hkey : 16 * q n ≤ 625 := by linarith
    have hmon : 0 < ϖ * ((Real.exp 1) ^ 2 * ((n : ℝ) * a)) := by positivity
    have := mul_le_mul_of_nonneg_left hkey (le_of_lt hmon)
    nlinarith [this]
  have hstep2 : 16 * ϖ / (625 * (Real.exp 1) ^ 2 * ((n : ℝ) * a)) =
      mBP ϖ ℓ * (1 / ((n : ℝ) * a)) * ℓ := by
    unfold mBP
    field_simp
  have hℓle : ℓ⁻¹ ≤ ((n : ℝ) * a)⁻¹ := by
    rw [inv_le_inv₀ hℓ hna]
    exact hnℓ
  have hmain : mBP ϖ ℓ ≤ (1 / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ))) := by
    have hcalc : mBP ϖ ℓ ≤
        (1 / ((n : ℝ) * a)) * (16 * ϖ / (625 * (Real.exp 1) ^ 2)) := by
      unfold mBP
      have : 16 * ϖ / (625 * (Real.exp 1) ^ 2 * ℓ) =
          (1 / ℓ) * (16 * ϖ / (625 * (Real.exp 1) ^ 2)) := by field_simp
      rw [this]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      simpa [one_div] using hℓle
    have hfrac : (1 / ((n : ℝ) * a)) * (16 * ϖ / (625 * (Real.exp 1) ^ 2)) ≤
        (1 / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ))) := by
      have hstep1' : 16 * ϖ / (625 * (Real.exp 1) ^ 2 * ((n : ℝ) * a)) ≤
          ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ) * a) := hstep1
      calc
        (1 / ((n : ℝ) * a)) * (16 * ϖ / (625 * (Real.exp 1) ^ 2))
            = 16 * ϖ / (625 * (Real.exp 1) ^ 2 * ((n : ℝ) * a)) := by ring
        _ ≤ ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ) * a) := hstep1'
        _ = (1 / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ))) := by ring
    linarith
  calc
    mBP ϖ ℓ * τ ≤ ((1 / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ)))) * τ :=
      mul_le_mul_of_nonneg_right hmain hτ
    _ = (τ / a) * (ϖ / ((Real.exp 1) ^ 2 * q n * (n : ℝ))) := by ring

end YM.W2A
