import Mathlib
import YM.W2A.Constants

/-!
# W14A: Tuning-scale abstraction (Theorem 66 / Corollary 102 scale data)

This file packages the scale data of a continuum tuning
`a_k = a0 / 2^k`, `n_k` with `n_k a_k ≤ ℓ`, and proves the physical-time
comparison used in Theorem 66 / Corollary 102 (via
`YM.W2A.physical_time_rational_rate`).  It also constructs the Corollary 102
tuning `n_k = 2^k n0`, `ℓ = n0 a0`.

No axioms, no `sorry`.
-/

namespace YM.W14A

/-- Lattice spacing at step `k`: `a_k = a0 / 2^k`. -/
noncomputable def spacing (a0 : ℝ) (k : ℕ) : ℝ := a0 / (2 : ℝ) ^ k

lemma spacing_pos {a0 : ℝ} (ha0 : 0 < a0) (k : ℕ) : 0 < spacing a0 k := by
  unfold spacing
  positivity

/-- Data of a continuum tuning with fixed `ϖ, ℓ > 0` and `n_k a_k ≤ ℓ`. -/
structure TuningScale where
  a0 : ℝ
  ha0 : 0 < a0
  n : ℕ → ℕ
  hn : ∀ k, 2 ≤ n k
  ϖ : ℝ
  hϖ : 0 < ϖ
  ℓ : ℝ
  hℓ : 0 < ℓ
  hscale : ∀ k, (n k : ℝ) * spacing a0 k ≤ ℓ

namespace TuningScale

variable (T : TuningScale)

lemma mBP_pos : 0 < YM.W2A.mBP T.ϖ T.ℓ :=
  YM.W2A.mBP_pos T.hϖ T.hℓ

/-- Physical-time comparison: for every `τ ≥ 0` and every `k`,
`mBP ϖ ℓ * τ ≤ (τ / a_k) * (16 ϖ / (625 e² n_k))`. -/
lemma physical_time_le (k : ℕ) {τ : ℝ} (hτ : 0 ≤ τ) :
    YM.W2A.mBP T.ϖ T.ℓ * τ ≤
      (τ / spacing T.a0 k) *
        (16 * T.ϖ / (625 * (Real.exp 1) ^ 2 * (T.n k : ℝ))) := by
  apply YM.W2A.physical_time_rational_rate T.hϖ (spacing_pos T.ha0 k)
  · have hn0 : (0 : ℝ) < (T.n k : ℝ) := by
      have := T.hn k
      positivity
    exact hn0
  · exact T.hscale k
  · exact T.hℓ
  · exact hτ

lemma rate_pos (k : ℕ) :
    0 < 16 * T.ϖ / (625 * (Real.exp 1) ^ 2 * (T.n k : ℝ)) := by
  have hϖ : 0 < T.ϖ := T.hϖ
  have hn0 : (0 : ℝ) < (T.n k : ℝ) := by
    have := T.hn k
    positivity
  positivity

end TuningScale

/-- The Corollary 102 tuning: `n_k = 2^k n0`, `a_k = a0 / 2^k`, `ℓ = n0 a0`. -/
noncomputable def cor102Tuning (a0 : ℝ) (ha0 : 0 < a0) (n0 : ℕ) (hn0 : 2 ≤ n0)
    (ϖ : ℝ) (hϖ : 0 < ϖ) : TuningScale where
  a0 := a0
  ha0 := ha0
  n := fun k => 2 ^ k * n0
  hn := by
    intro k
    exact le_trans hn0 (Nat.le_mul_of_pos_left n0 (by positivity : 0 < 2 ^ k))
  ϖ := ϖ
  hϖ := hϖ
  ℓ := (n0 : ℝ) * a0
  hℓ := by
    have hn0pos : (0 : ℝ) < (n0 : ℝ) := by
      have : 0 < n0 := by omega
      exact_mod_cast this
    positivity
  hscale := by
    intro k
    have hpow : ((2 : ℝ) ^ k) ≠ 0 := by positivity
    have hcast : ((2 ^ k * n0 : ℕ) : ℝ) = (2 : ℝ) ^ k * (n0 : ℝ) := by
      push_cast
      ring
    rw [hcast]
    unfold spacing
    have heq : (2 : ℝ) ^ k * (n0 : ℝ) * (a0 / (2 : ℝ) ^ k) = (n0 : ℝ) * a0 := by
      field_simp
    rw [heq]

lemma cor102Tuning_ℓ (a0 : ℝ) (ha0 : 0 < a0) (n0 : ℕ) (hn0 : 2 ≤ n0)
    (ϖ : ℝ) (hϖ : 0 < ϖ) :
    (cor102Tuning a0 ha0 n0 hn0 ϖ hϖ).ℓ = (n0 : ℝ) * a0 := rfl

lemma cor102Tuning_n (a0 : ℝ) (ha0 : 0 < a0) (n0 : ℕ) (hn0 : 2 ≤ n0)
    (ϖ : ℝ) (hϖ : 0 < ϖ) (k : ℕ) :
    (cor102Tuning a0 ha0 n0 hn0 ϖ hϖ).n k = 2 ^ k * n0 := rfl

end YM.W14A
