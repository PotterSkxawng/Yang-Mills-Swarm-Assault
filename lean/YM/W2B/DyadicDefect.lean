import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic

/-!
# Dyadic defect doubling (Smith, Lemma 10.75 / Proposition 10.76, deterministic core)

This file formalizes the deterministic arithmetic/analysis core of the
dyadic-doubling step in Smith's conditional mass-gap reduction:

* constants `C_* = 1708/25`, `s_* = 2/137`, `q_max = C_* s_* = 3416/3425`;
* the iteration `δ_{j+1} ≤ C_* δ_j^2` for a nonnegative sequence `δ` with
  `δ_0 ≤ s_*` gives `0 ≤ δ_j ≤ C_*⁻¹ q^{2^j}`, `q = C_* δ_0`, and
  `δ_j ≤ s_*` for all `j`;
* `q ≤ q_max < 1`, hence `log(3425/3416) ≤ log(1/q)` and the gap lower
  bound `ℓ₀⁻¹ log(3425/3416) > 0`;
* `2 δ_{j-1} ≤ (50/1708) q^{2^{j-1}}` for `j ≥ 1`.

No `axiom`, no `sorry`. Everything in this file is fully proved.
-/

namespace YM.W2B

noncomputable section

/-- `C_* = 1708/25` (Smith, Lemma 10.75). -/
def Cstar : ℝ := 1708 / 25

/-- `s_* = 2/137` (Smith, Lemma 10.75). -/
def sStar : ℝ := 2 / 137

/-- `q_max = C_* s_* = 3416/3425`. -/
def qMax : ℝ := 3416 / 3425

lemma Cstar_pos : 0 < Cstar := by unfold Cstar; norm_num
lemma sStar_pos : 0 < sStar := by unfold sStar; norm_num
lemma qMax_pos : 0 < qMax := by unfold qMax; norm_num
lemma qMax_lt_one : qMax < 1 := by unfold qMax; norm_num
lemma Cstar_mul_sStar : Cstar * sStar = qMax := by unfold Cstar sStar qMax; norm_num
lemma Cstar_inv_eq : Cstar⁻¹ = 25 / 1708 := by unfold Cstar; norm_num
lemma two_mul_Cstar_inv : 2 * Cstar⁻¹ = 50 / 1708 := by rw [Cstar_inv_eq]; norm_num
lemma Cstar_inv_nonneg : 0 ≤ Cstar⁻¹ := inv_nonneg.mpr Cstar_pos.le

/--
Exact dyadic defect bound (Lemma 10.75(a)).
If `δ` is a nonnegative real sequence with `δ_{j+1} ≤ C_* δ_j^2` and
`δ_0 ≤ s_*`, then for every `j`,
`0 ≤ δ_j ≤ C_*⁻¹ q^{2^j}` with `q = C_* δ_0`.
-/
theorem dyadic_defect_bound (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (_h0 : δ 0 ≤ sStar) :
    ∀ j : ℕ, 0 ≤ δ j ∧ δ j ≤ Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j) := by
  intro j
  induction j with
  | zero =>
      constructor
      · exact hδ 0
      · simp only [pow_zero, pow_one]
        have hC : Cstar ≠ 0 := ne_of_gt Cstar_pos
        have : Cstar⁻¹ * (Cstar * δ 0) = δ 0 := by
          rw [← mul_assoc, inv_mul_cancel₀ hC, one_mul]
        rw [this]
  | succ j ih =>
      constructor
      · exact hδ (j + 1)
      · calc
          δ (j + 1) ≤ Cstar * (δ j) ^ 2 := hstep j
          _ ≤ Cstar * (Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j)) ^ 2 := by
                apply mul_le_mul_of_nonneg_left _ Cstar_pos.le
                exact pow_le_pow_left₀ (hδ j) ih.2 2
          _ = Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ (j + 1)) := by
                have hC : Cstar ≠ 0 := ne_of_gt Cstar_pos
                have hexp : 2 ^ (j + 1) = 2 ^ j * 2 := pow_succ 2 j
                rw [hexp, pow_mul]
                field_simp [hC]

/--
Every `δ_j` stays below the smallness threshold `s_*` (used in the induction
of Lemma 10.75(a)).
-/
theorem dyadic_defect_le_sStar (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (h0 : δ 0 ≤ sStar) :
    ∀ j : ℕ, δ j ≤ sStar := by
  intro j
  have hb := (dyadic_defect_bound δ hδ hstep h0 j).2
  have hq0 : 0 ≤ Cstar * δ 0 := mul_nonneg Cstar_pos.le (hδ 0)
  have hq1 : Cstar * δ 0 ≤ 1 := by
    calc Cstar * δ 0 ≤ Cstar * sStar :=
          mul_le_mul_of_nonneg_left h0 Cstar_pos.le
      _ = qMax := Cstar_mul_sStar
      _ ≤ 1 := le_of_lt qMax_lt_one
  have hone : 1 ≤ 2 ^ j := by
    have hpos : 0 < 2 ^ j := pow_pos (by norm_num) j
    omega
  have hle : (Cstar * δ 0) ^ (2 ^ j) ≤ (Cstar * δ 0) ^ 1 :=
    pow_le_pow_of_le_one hq0 hq1 hone
  rw [pow_one] at hle
  calc
    δ j ≤ Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j) := hb
    _ ≤ Cstar⁻¹ * (Cstar * δ 0) :=
        mul_le_mul_of_nonneg_left hle Cstar_inv_nonneg
    _ = δ 0 := by
        have hC : Cstar ≠ 0 := ne_of_gt Cstar_pos
        rw [← mul_assoc, inv_mul_cancel₀ hC, one_mul]
    _ ≤ sStar := h0

/-- Rational upper bound for `q = C_* δ_0`. -/
theorem q_le_qMax (δ : ℕ → ℝ) (_hδ0 : 0 ≤ δ 0) (h0 : δ 0 ≤ sStar) :
    Cstar * δ 0 ≤ qMax := by
  calc Cstar * δ 0 ≤ Cstar * sStar :=
        mul_le_mul_of_nonneg_left h0 Cstar_pos.le
    _ = qMax := Cstar_mul_sStar

/-- Strict unit bound `q = C_* δ_0 < 1`. -/
theorem q_lt_one (δ : ℕ → ℝ) (hδ0 : 0 ≤ δ 0) (h0 : δ 0 ≤ sStar) :
    Cstar * δ 0 < 1 := lt_of_le_of_lt (q_le_qMax δ hδ0 h0) qMax_lt_one

/--
Gap lower bound from Lemma 10.75(b) / Proposition 10.76:
for `q = C_* δ_0 ≤ C_* s_* = 3416/3425` and `δ_0 > 0`,
`log(3425/3416) ≤ log(1/q)`.
-/
theorem log_gap_bound (δ : ℕ → ℝ)
    (hδ0_pos : 0 < δ 0) (h0 : δ 0 ≤ sStar) :
    Real.log (3425 / 3416) ≤ Real.log (1 / (Cstar * δ 0)) := by
  have hq0 : 0 < Cstar * δ 0 := mul_pos Cstar_pos hδ0_pos
  have hqle : Cstar * δ 0 ≤ 3416 / 3425 := by
    simpa [qMax] using q_le_qMax δ hδ0_pos.le h0
  apply Real.log_le_log (by norm_num)
  rw [le_div_iff₀ hq0]
  have hmul : (3425 / 3416 : ℝ) * (Cstar * δ 0) ≤ (3425 / 3416) * (3416 / 3425) :=
    mul_le_mul_of_nonneg_left hqle (by norm_num)
  have hone : (3425 / 3416 : ℝ) * (3416 / 3425) = 1 := by norm_num
  linarith

/-- `0 < log(3425/3416)`. -/
theorem log_gap_bound_pos : 0 < Real.log (3425 / 3416) := by
  apply Real.log_pos
  norm_num

/-- Gap bound with the inverse box side `ℓ₀⁻¹` of Proposition 10.76. -/
theorem gap_m_le (ℓ0 : ℝ) (hℓ0 : 0 < ℓ0) (δ : ℕ → ℝ)
    (hδ0_pos : 0 < δ 0) (h0 : δ 0 ≤ sStar) :
    ℓ0⁻¹ * Real.log (3425 / 3416) ≤ ℓ0⁻¹ * Real.log (1 / (Cstar * δ 0)) :=
  mul_le_mul_of_nonneg_left (log_gap_bound δ hδ0_pos h0) (inv_nonneg.mpr hℓ0.le)

/-- Strict positivity `ℓ₀⁻¹ log(3425/3416) > 0` for `ℓ₀ > 0`. -/
theorem gap_m_pos (ℓ0 : ℝ) (hℓ0 : 0 < ℓ0) :
    0 < ℓ0⁻¹ * Real.log (3425 / 3416) :=
  mul_pos (inv_pos.mpr hℓ0) log_gap_bound_pos

/--
Excited-trace bound of Lemma 10.75(c) / Proposition 10.76(a):
`2 δ_{j-1} ≤ (50/1708) q^{2^{j-1}}` for `j ≥ 1`, `q = C_* δ_0`.
(As stated the inequality also holds at `j = 0` by definition of truncated
subtraction; the hypothesis `1 ≤ j` is kept for fidelity to the paper.)
-/
theorem excited_trace_bound (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (h0 : δ 0 ≤ sStar) {j : ℕ} (_hj : 1 ≤ j) :
    2 * δ (j - 1) ≤ (50 / 1708) * (Cstar * δ 0) ^ (2 ^ (j - 1)) := by
  have hb := (dyadic_defect_bound δ hδ hstep h0 (j - 1)).2
  calc
    2 * δ (j - 1) ≤ 2 * (Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ (j - 1))) :=
        mul_le_mul_of_nonneg_left hb (by norm_num)
    _ = (2 * Cstar⁻¹) * (Cstar * δ 0) ^ (2 ^ (j - 1)) := by ring
    _ = (50 / 1708) * (Cstar * δ 0) ^ (2 ^ (j - 1)) := by rw [two_mul_Cstar_inv]

/--
Uniform-in-cutoff form with the worst-case `q_max = 3416/3425`:
`δ_j ≤ C_*⁻¹ q_max^{2^j}`.
-/
theorem dyadic_defect_bound_qMax (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (h0 : δ 0 ≤ sStar) :
    ∀ j : ℕ, δ j ≤ Cstar⁻¹ * qMax ^ (2 ^ j) := by
  intro j
  have hb := (dyadic_defect_bound δ hδ hstep h0 j).2
  have hq0 : 0 ≤ Cstar * δ 0 := mul_nonneg Cstar_pos.le (hδ 0)
  have hqle : Cstar * δ 0 ≤ qMax := q_le_qMax δ (hδ 0) h0
  calc
    δ j ≤ Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j) := hb
    _ ≤ Cstar⁻¹ * qMax ^ (2 ^ j) :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hq0 hqle (2 ^ j)) Cstar_inv_nonneg

/--
Conditional `2^{-2^j}/C_*` form.  Under the *additional* hypothesis
`q = C_* δ_0 ≤ 1/2` one has `δ_j ≤ C_*⁻¹ (1/2)^{2^j}`.  (This extra
hypothesis is *not* implied by `δ_0 ≤ 2/137`, since `q_max = 3416/3425 > 1/2`.)
-/
theorem dyadic_defect_bound_half (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (h0 : δ 0 ≤ sStar) (hqhalf : Cstar * δ 0 ≤ 1 / 2) :
    ∀ j : ℕ, δ j ≤ Cstar⁻¹ * (1 / 2 : ℝ) ^ (2 ^ j) := by
  intro j
  have hb := (dyadic_defect_bound δ hδ hstep h0 j).2
  have hq0 : 0 ≤ Cstar * δ 0 := mul_nonneg Cstar_pos.le (hδ 0)
  calc
    δ j ≤ Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j) := hb
    _ ≤ Cstar⁻¹ * (1 / 2 : ℝ) ^ (2 ^ j) :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hq0 hqhalf (2 ^ j)) Cstar_inv_nonneg

/-- The rational majorant `q_max = 3416/3425` is strictly larger than `1/2`,
so `2^{-2^j}/C_*` does not follow from `δ_0 ≤ 2/137` alone. -/
theorem qMax_gt_half : (1 / 2 : ℝ) < qMax := by unfold qMax; norm_num

/--
Excited-trace bound with an arbitrary upper bound `q ≥ C_* δ_0`
(Proposition 10.76(a) uses `q = C_* sup_{N≥K} D_N ≥ C_* δ_0`).
-/
theorem excited_trace_bound_mono (δ : ℕ → ℝ)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (h0 : δ 0 ≤ sStar) {q : ℝ} (hq : Cstar * δ 0 ≤ q)
    {j : ℕ} (hj : 1 ≤ j) :
    2 * δ (j - 1) ≤ (50 / 1708) * q ^ (2 ^ (j - 1)) := by
  have hbase := excited_trace_bound δ hδ hstep h0 hj
  have hq0 : 0 ≤ Cstar * δ 0 := mul_nonneg Cstar_pos.le (hδ 0)
  have hpow : (Cstar * δ 0) ^ (2 ^ (j - 1)) ≤ q ^ (2 ^ (j - 1)) :=
    pow_le_pow_left₀ hq0 hq (2 ^ (j - 1))
  calc
    2 * δ (j - 1) ≤ (50 / 1708) * (Cstar * δ 0) ^ (2 ^ (j - 1)) := hbase
    _ ≤ (50 / 1708) * q ^ (2 ^ (j - 1)) :=
        mul_le_mul_of_nonneg_left hpow (by norm_num)

/--
Packaged deterministic consequences of Lemma 10.75 / Proposition 10.76(a).
-/
theorem lemma10_75_summary (δ : ℕ → ℝ) (ℓ0 : ℝ) (hℓ0 : 0 < ℓ0)
    (hδ : ∀ j, 0 ≤ δ j)
    (hstep : ∀ j, δ (j + 1) ≤ Cstar * (δ j) ^ 2)
    (hδ0_pos : 0 < δ 0) (h0 : δ 0 ≤ sStar) :
    0 < Cstar * δ 0 ∧
    Cstar * δ 0 ≤ qMax ∧
    (∀ j : ℕ, 0 ≤ δ j ∧ δ j ≤ Cstar⁻¹ * (Cstar * δ 0) ^ (2 ^ j)) ∧
    (∀ j : ℕ, δ j ≤ sStar) ∧
    0 < ℓ0⁻¹ * Real.log (3425 / 3416) ∧
    ℓ0⁻¹ * Real.log (3425 / 3416) ≤ ℓ0⁻¹ * Real.log (1 / (Cstar * δ 0)) ∧
    (∀ j : ℕ, 1 ≤ j →
      2 * δ (j - 1) ≤ (50 / 1708) * (Cstar * δ 0) ^ (2 ^ (j - 1))) := by
  refine ⟨mul_pos Cstar_pos hδ0_pos, q_le_qMax δ hδ0_pos.le h0,
    dyadic_defect_bound δ hδ hstep h0, dyadic_defect_le_sStar δ hδ hstep h0,
    gap_m_pos ℓ0 hℓ0, gap_m_le ℓ0 hℓ0 δ hδ0_pos h0, ?_⟩
  intro j hj
  exact excited_trace_bound δ hδ hstep h0 hj

end

end YM.W2B
