import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic

/-!
# Thermal-weight vanishing (Smith, Proposition 10.76(b), abstract real-sequence core)

With `a_N = L^{-N}` (`L > 1`), `q ∈ (0,1)`, `p ≥ 0`, and a sequence `j : ℕ → ℕ`
with `j N ≥ 1` and `N / 2^{j N} → 0`, the thermal weight

`a_N^{-p} · ϑ_N`,  where `ϑ_N ≤ (50/1708) q^{2^{j_N - 1}}`,

tends to `0`.

We prove:
* the single-`N` identity `a_N^{-p} q^k = exp(p N log L - k log(1/q))`;
* the exponent tends to `-∞`, hence its exponential tends to `0`;
* the squeeze conclusion for `ϑ_N`.

No `axiom`, no `sorry`. Everything in this file is fully proved.
-/

namespace YM.W2B

open Filter
open scoped Topology

noncomputable section

/-- `a_N = L^{-N}` written as `(L^N)⁻¹`. -/
def aN (L : ℝ) (N : ℕ) : ℝ := (L ^ N)⁻¹

lemma aN_pos {L : ℝ} (hL : 0 < L) (N : ℕ) : 0 < aN L N :=
  inv_pos.mpr (pow_pos hL N)

/-- `a_N^{-p} = exp(p N log L)` for `L > 0`. -/
theorem rpow_aN_neg_eq_exp (L : ℝ) (hL : 0 < L) (p : ℝ) (N : ℕ) :
    (aN L N) ^ (-p) = Real.exp (p * (N : ℝ) * Real.log L) := by
  unfold aN
  rw [Real.rpow_def_of_pos (inv_pos.mpr (pow_pos hL N)), Real.log_inv, Real.log_pow]
  congr 1
  ring

/-- `q^k = exp(-(k log(1/q)))` for `q > 0`. -/
theorem pow_eq_exp_neg_log_one_div (q : ℝ) (hq : 0 < q) (k : ℕ) :
    q ^ k = Real.exp (-((k : ℝ) * Real.log (1 / q))) := by
  calc
    q ^ k = Real.exp (Real.log (q ^ k)) := (Real.exp_log (pow_pos hq k)).symm
    _ = Real.exp ((k : ℝ) * Real.log q) := by rw [Real.log_pow]
    _ = Real.exp (-((k : ℝ) * Real.log (1 / q))) := by
        congr 1
        rw [one_div, Real.log_inv]
        ring

/-- The single-cutoff exponential identity behind the thermal bound. -/
theorem thermal_weight_factor_eq (q L : ℝ) (hq : 0 < q) (hL : 0 < L)
    (p : ℝ) (N k : ℕ) :
    (aN L N) ^ (-p) * q ^ k =
      Real.exp (p * (N : ℝ) * Real.log L - (k : ℝ) * Real.log (1 / q)) := by
  rw [rpow_aN_neg_eq_exp L hL p N, pow_eq_exp_neg_log_one_div q hq k, ← Real.exp_add]
  congr 1

/-- `2^{j-1} = 2^j / 2` for `j ≥ 1`. -/
lemma two_pow_sub_one_eq_div_two {j : ℕ} (hj : 1 ≤ j) :
    (2 : ℝ) ^ (j - 1) = (2 : ℝ) ^ j / 2 := by
  have h : (j - 1) + 1 = j := Nat.sub_add_cancel hj
  calc
    (2 : ℝ) ^ (j - 1) = (2 : ℝ) ^ (j - 1) * 2 / 2 := by ring
    _ = (2 : ℝ) ^ ((j - 1) + 1) / 2 := by rw [pow_succ]
    _ = (2 : ℝ) ^ j / 2 := by rw [h]

/-- If `N / 2^{j N} → 0` then `2^{j N} → ∞`. -/
lemma two_pow_tendsto_atTop_of_ratio (j : ℕ → ℕ)
    (hN : Tendsto (fun N : ℕ => (N : ℝ) / (2 : ℝ) ^ (j N)) atTop (𝓝 0)) :
    Tendsto (fun N : ℕ => (2 : ℝ) ^ (j N)) atTop atTop := by
  rw [Filter.tendsto_atTop_atTop]
  intro K
  let M : ℝ := max K 0
  have hKle : K ≤ M := le_max_left _ _
  have hM0 : 0 ≤ M := le_max_right _ _
  have hM1 : 0 < M + 1 := by linarith
  have hε : 0 < (1 : ℝ) / (2 * (M + 1)) := by positivity
  obtain ⟨N0, hN0⟩ := Metric.tendsto_atTop.mp hN _ hε
  refine ⟨max N0 1, fun N hNge => ?_⟩
  have hN0le : N0 ≤ N := le_trans (le_max_left _ _) hNge
  have hN1 : 1 ≤ N := le_trans (le_max_right _ _) hNge
  have hr : (N : ℝ) / (2 : ℝ) ^ (j N) < 1 / (2 * (M + 1)) := by
    have h := hN0 N hN0le
    rw [Real.dist_eq, sub_zero] at h
    exact lt_of_le_of_lt (le_abs_self _) h
  have hpowpos : (0 : ℝ) < (2 : ℝ) ^ (j N) := pow_pos (by norm_num) _
  have hmul : (N : ℝ) < (1 / (2 * (M + 1))) * (2 : ℝ) ^ (j N) := by
    have := (div_lt_iff₀ hpowpos).mp hr
    simpa [mul_comm] using this
  have h1N : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN1
  have h1 : (1 : ℝ) < (1 / (2 * (M + 1))) * (2 : ℝ) ^ (j N) := by linarith
  have hpos2 : 0 < 2 * (M + 1) := by linarith
  have h2 : (2 : ℝ) * (M + 1) < (2 : ℝ) ^ (j N) := by
    have h := mul_lt_mul_of_pos_left h1 hpos2
    field_simp [ne_of_gt hpos2] at h
    linarith
  linarith

/--
If `N / 2^{j N} → 0` and `q ∈ (0,1)`, then the thermal exponent
`p N log L - 2^{j N - 1} log(1/q)` tends to `-∞`.
-/
theorem thermal_exponent_tendsto_atBot
    (q L p : ℝ) (j : ℕ → ℕ)
    (hq0 : 0 < q) (hq1 : q < 1) (hL : 1 < L) (hp : 0 ≤ p)
    (hj : ∀ N, 1 ≤ j N)
    (hN : Tendsto (fun N : ℕ => (N : ℝ) / (2 : ℝ) ^ (j N)) atTop (𝓝 0)) :
    Tendsto (fun N : ℕ =>
      p * (N : ℝ) * Real.log L - (2 : ℝ) ^ (j N - 1) * Real.log (1 / q))
      atTop atBot := by
  have hc : 0 < Real.log (1 / q) := by
    apply Real.log_pos
    rw [lt_div_iff₀ hq0]
    simpa using hq1
  have hLpos : 0 < Real.log L := Real.log_pos hL
  let d : ℝ := p * Real.log L
  have hd : 0 ≤ d := mul_nonneg hp hLpos.le
  let c : ℝ := Real.log (1 / q)
  have hcpos : 0 < c := hc
  have hd1 : 0 < d + 1 := by linarith
  let ε : ℝ := c / (4 * (d + 1))
  have hεpos : 0 < ε := by positivity
  obtain ⟨N0, hN0⟩ := Metric.tendsto_atTop.mp hN ε hεpos
  have hB2top : Tendsto (fun N : ℕ => (2 : ℝ) ^ (j N)) atTop atTop :=
    two_pow_tendsto_atTop_of_ratio j hN
  rw [Filter.tendsto_atTop_atBot]
  intro b
  let K : ℝ := max 0 (-2 * b / c)
  have hK0 : 0 ≤ K := le_max_left _ _
  have hKbound : -(c / 2) * K ≤ b := by
    have hc2 : 0 < c / 2 := by positivity
    by_cases hb : 0 ≤ b
    · have hneg : -(c / 2) * K ≤ 0 := by nlinarith
      linarith
    · push Not at hb
      have hKval : K = -2 * b / c := by
        unfold K
        rw [max_eq_right]
        exact div_nonneg (by linarith) hcpos.le
      rw [hKval]
      field_simp [ne_of_gt hcpos]
      exact le_refl b
  obtain ⟨N1, hN1⟩ := (Filter.tendsto_atTop_atTop.mp hB2top) (2 * K)
  refine ⟨max N0 (max N1 1), fun N hNge => ?_⟩
  have hN0le : N0 ≤ N := le_trans (le_max_left _ _) hNge
  have hN1le : N1 ≤ N := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hNge
  have hNge1 : 1 ≤ N := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hNge
  have hr : (N : ℝ) / (2 : ℝ) ^ (j N) < ε := by
    have h := hN0 N hN0le
    rw [Real.dist_eq, sub_zero] at h
    exact lt_of_le_of_lt (le_abs_self _) h
  have h2dr : 2 * d * ((N : ℝ) / (2 : ℝ) ^ (j N)) < c / 2 := by
    by_cases hd0 : d = 0
    · rw [hd0]
      have hzero : (2 : ℝ) * 0 * ((N : ℝ) / (2 : ℝ) ^ (j N)) = 0 := by ring
      rw [hzero]
      linarith [hcpos]
    · have hdpos : 0 < d := lt_of_le_of_ne hd (Ne.symm hd0)
      have hmul : 2 * d * ((N : ℝ) / (2 : ℝ) ^ (j N)) < 2 * d * ε :=
        mul_lt_mul_of_pos_left hr (by positivity)
      have hεbound : 2 * d * ε ≤ c / 2 := by
        unfold ε
        have hpos4 : 0 < 4 * (d + 1) := by positivity
        have heq : 2 * d * (c / (4 * (d + 1))) = (2 * d * c) / (4 * (d + 1)) := by ring
        rw [heq, div_le_iff₀ hpos4]
        nlinarith [mul_nonneg hd hcpos.le]
      linarith
  have hB : (2 : ℝ) ^ (j N - 1) = (2 : ℝ) ^ (j N) / 2 :=
    two_pow_sub_one_eq_div_two (hj N)
  have hfactor : p * (N : ℝ) * Real.log L - (2 : ℝ) ^ (j N - 1) * c
      = (2 : ℝ) ^ (j N - 1) * (2 * d * ((N : ℝ) / (2 : ℝ) ^ (j N)) - c) := by
    unfold d
    rw [hB]
    have hpowne : (2 : ℝ) ^ (j N) ≠ 0 := ne_of_gt (pow_pos (by norm_num) _)
    field_simp [hpowne]
  have hBNpos : 0 < (2 : ℝ) ^ (j N - 1) := pow_pos (by norm_num) _
  have hstep1 : (2 * d * ((N : ℝ) / (2 : ℝ) ^ (j N)) - c) ≤ -(c / 2) := by linarith
  have hstep2 : (2 : ℝ) ^ (j N - 1) * (2 * d * ((N : ℝ) / (2 : ℝ) ^ (j N)) - c)
      ≤ (2 : ℝ) ^ (j N - 1) * (-(c / 2)) :=
    mul_le_mul_of_nonneg_left hstep1 hBNpos.le
  have hBN : K ≤ (2 : ℝ) ^ (j N - 1) := by
    have hB2 : 2 * K ≤ (2 : ℝ) ^ (j N) := hN1 N hN1le
    rw [hB]
    linarith
  have hstep3 : (2 : ℝ) ^ (j N - 1) * (-(c / 2)) ≤ b := by
    have hmul : (c / 2) * K ≤ (c / 2) * (2 : ℝ) ^ (j N - 1) :=
      mul_le_mul_of_nonneg_left hBN (by positivity)
    have h3a : (2 : ℝ) ^ (j N - 1) * (-(c / 2)) = -((c / 2) * (2 : ℝ) ^ (j N - 1)) := by ring
    rw [h3a]
    linarith
  change p * (N : ℝ) * Real.log L - (2 : ℝ) ^ (j N - 1) * c ≤ b
  rw [hfactor]
  exact le_trans hstep2 hstep3

/--
Thermal-weight vanishing (Proposition 10.76(b), abstract form):
if `0 < q < 1`, `1 < L`, `p ≥ 0`, `j N ≥ 1`, `N / 2^{j N} → 0`, `ϑ N ≥ 0`, and
`ϑ N ≤ (50/1708) q^{2^{j N - 1}}`, then
`a_N^{-p} ϑ_N → 0` with `a_N = L^{-N}`.
-/
theorem thermal_weight_vanishes
    (q L p : ℝ) (j : ℕ → ℕ) (ϑ : ℕ → ℝ)
    (hq0 : 0 < q) (hq1 : q < 1) (hL : 1 < L) (hp : 0 ≤ p)
    (hj : ∀ N, 1 ≤ j N)
    (hN : Tendsto (fun N : ℕ => (N : ℝ) / (2 : ℝ) ^ (j N)) atTop (𝓝 0))
    (hϑ0 : ∀ N, 0 ≤ ϑ N)
    (hϑ : ∀ N, ϑ N ≤ (50 / 1708) * q ^ (2 ^ (j N - 1))) :
    Tendsto (fun N : ℕ => (aN L N) ^ (-p) * ϑ N) atTop (𝓝 0) := by
  have hLpos : 0 < L := by linarith
  have hExp := thermal_exponent_tendsto_atBot q L p j hq0 hq1 hL hp hj hN
  have hExp0 : Tendsto (fun N : ℕ =>
      Real.exp (p * (N : ℝ) * Real.log L -
        (2 : ℝ) ^ (j N - 1) * Real.log (1 / q))) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp hExp
  have hUpper : Tendsto (fun N : ℕ =>
      (50 / 1708) * Real.exp (p * (N : ℝ) * Real.log L -
        (2 : ℝ) ^ (j N - 1) * Real.log (1 / q))) atTop (𝓝 0) := by
    have := hExp0.const_mul (50 / 1708)
    simpa using this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hUpper ?_ ?_
  · intro N
    exact mul_nonneg (Real.rpow_nonneg (aN_pos hLpos N).le (-p)) (hϑ0 N)
  · intro N
    have hA0 : 0 ≤ (aN L N) ^ (-p) := Real.rpow_nonneg (aN_pos hLpos N).le (-p)
    calc
      (aN L N) ^ (-p) * ϑ N
          ≤ (aN L N) ^ (-p) * ((50 / 1708) * q ^ (2 ^ (j N - 1))) :=
            mul_le_mul_of_nonneg_left (hϑ N) hA0
      _ = (50 / 1708) * ((aN L N) ^ (-p) * q ^ (2 ^ (j N - 1))) := by ring
      _ = (50 / 1708) * Real.exp (p * (N : ℝ) * Real.log L -
            ((2 ^ (j N - 1) : ℕ) : ℝ) * Real.log (1 / q)) := by
            rw [thermal_weight_factor_eq q L hq0 hLpos p N (2 ^ (j N - 1))]
      _ = (50 / 1708) * Real.exp (p * (N : ℝ) * Real.log L -
            (2 : ℝ) ^ (j N - 1) * Real.log (1 / q)) := by
            push_cast
            ring

/-- The thermal condition (10.55) for the family `a_N = L^{-N}`. -/
def ThermalCondition (L : ℝ) (ϑ : ℕ → ℝ) : Prop :=
  ∀ p : ℝ, 0 ≤ p →
    Tendsto (fun N : ℕ => (aN L N) ^ (-p) * ϑ N) atTop (𝓝 0)

/-- Proposition 10.76(b) thermal condition from the seed trace bound. -/
theorem thermal_condition_of_bound
    (q L : ℝ) (j : ℕ → ℕ) (ϑ : ℕ → ℝ)
    (hq0 : 0 < q) (hq1 : q < 1) (hL : 1 < L)
    (hj : ∀ N, 1 ≤ j N)
    (hN : Tendsto (fun N : ℕ => (N : ℝ) / (2 : ℝ) ^ (j N)) atTop (𝓝 0))
    (hϑ0 : ∀ N, 0 ≤ ϑ N)
    (hϑ : ∀ N, ϑ N ≤ (50 / 1708) * q ^ (2 ^ (j N - 1))) :
    ThermalCondition L ϑ := by
  intro p hp
  exact thermal_weight_vanishes q L p j ϑ hq0 hq1 hL hp hj hN hϑ0 hϑ

end

end YM.W2B
