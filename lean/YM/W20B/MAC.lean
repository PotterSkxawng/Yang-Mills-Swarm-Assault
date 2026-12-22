import Mathlib
import YM.W20B.Defs
import YM.W7A.Exchange

/-!
# report: mixed-aspect comparison (MAC) for every PSTS

For an arbitrary PSTS `Z`, side `S ≥ 3`, and `x ≥ 0` with
`X_{(2S)^3}(S) = Xc Z S ≤ x`, we prove the deterministic mixed-aspect
comparison at doubled side `2S`:

* each bracket satisfies
  `b_i(2S) ≤ 2 log (1 + (exp (2^{3+i} x) - 1)^2)`;
* for `x ≤ 1/8192`, `b_i(2S) ≤ 8 (2^{3+i} x)^2`;
* the weighted Smith defect satisfies `D(2S) ≤ 61440 x^2`, and hence
  `D(2S) < 2/137` whenever `Xc Z S ≤ x ≤ 1/8192`.

This formalizes the general MAC route of `[internal archive]`
(which strengthens report Round 3): apply v4 Theorem 11 (`box_bound_cube`)
at time `S` to the doubled-side spatial tori, then use positivity/time
squaring (`D_add_le`) to reach time `2S`.

No axioms, no `sorry`.
-/

namespace YM.W20B

open scoped BigOperators
open YM.W7A
open YM.W7A.PSTS
open YM.W4B

/-- Volume coefficient `2^{3+i}` of the doubled-side torus `s_i(2S)`. -/
lemma two_pow_three_add_le_sixtyfour (i : Fin 4) :
    (2 : ℝ) ^ (3 + (i : ℕ)) ≤ 64 := by
  fin_cases i <;> norm_num

/-- `X_{(2S)^3}(S)` is nonnegative for `S ≥ 3`. -/
lemma Xc_nonneg (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) : 0 ≤ Xc Z S := by
  unfold Xc X
  exact Real.log_nonneg (ZS_ge_one Z (cube (2 * S)) (by omega))

/-- **MAC, logarithmic bracket form.** For any PSTS `Z`, `S ≥ 3`, `i : Fin 4`,
and `x ≥ 0` with `Xc Z S ≤ x`,
`b_i(2S) ≤ 2 log (1 + (exp (2^{3+i} x) - 1)^2)`. -/
theorem mac_bracket_bound (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) (i : Fin 4)
    {x : ℝ} (hx0 : 0 ≤ x) (hX : Xc Z S ≤ x) :
    bracket Z (2 * S) i ≤
      2 * Real.log (1 + (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2) := by
  let t : Spatial := sideTorus (2 * S) i
  have ht3 : ∀ j : Fin 3, 3 ≤ t j := sideTorus_entries (by omega : 3 ≤ 2 * S) i
  have ht_ge : ∀ j : Fin 3, 2 * S ≤ t j := by
    intro j
    exact two_mul_le_sideTorus_double S i j
  have hlog := box_bound_cube Z hS ht_ge
  have hvol : vol3 t / (S : ℝ) ^ 3 = (2 : ℝ) ^ (3 + (i : ℕ)) := by
    have h := sideTorus_vol_double S i
    unfold vol3 at h ⊢
    change ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (S : ℝ) ^ 3 = _
    rw [show (t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ) =
        (2 : ℝ) ^ (3 + (i : ℕ)) * (S : ℝ) ^ 3 from h]
    have hSne : ((S : ℝ) ^ 3) ≠ 0 := by positivity
    field_simp
  let y : ℝ := (2 : ℝ) ^ (3 + (i : ℕ)) * x
  have hlog2 : Real.log (ZS Z t S) ≤ y := by
    have hlog' : Real.log (ZS Z t S) ≤
        ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (S : ℝ) ^ 3 * Xc Z S := hlog
    have hstep : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (S : ℝ) ^ 3 * Xc Z S
        ≤ (2 : ℝ) ^ (3 + (i : ℕ)) * x := by
      have hv : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (S : ℝ) ^ 3 =
          (2 : ℝ) ^ (3 + (i : ℕ)) := hvol
      rw [hv]
      exact mul_le_mul_of_nonneg_left hX (by positivity)
    exact le_trans hlog' hstep
  have hy0 : 0 ≤ y := by
    have : (0 : ℝ) ≤ (2 : ℝ) ^ (3 + (i : ℕ)) := by positivity
    exact mul_nonneg this hx0
  have hD1 : D Z t S ≤ Real.exp y - 1 := by
    have hZSpos : 0 < ZS Z t S := ZS_pos Z t (by omega)
    have hZSle : ZS Z t S ≤ Real.exp y := by
      rw [← Real.exp_log hZSpos]
      exact Real.exp_le_exp.mpr hlog2
    unfold D
    linarith
  have hD1_nonneg : 0 ≤ D Z t S := D_nonneg Z t (by omega)
  have hYnonneg : 0 ≤ Real.exp y - 1 := by
    have h := Real.one_le_exp hy0
    linarith
  have hD2 : D Z t (2 * S) ≤ (Real.exp y - 1) ^ 2 := by
    have hsum : 2 * S = S + S := by omega
    calc D Z t (2 * S) = D Z t (S + S) := by rw [hsum]
      _ ≤ D Z t S * D Z t S := D_add_le Z t (by omega) (by omega)
      _ ≤ (Real.exp y - 1) * (Real.exp y - 1) :=
          mul_le_mul hD1 hD1 hD1_nonneg hYnonneg
      _ = (Real.exp y - 1) ^ 2 := by ring
  have hD2_nonneg : 0 ≤ D Z t (2 * S) := D_nonneg Z t (by omega)
  have hX2 : X Z t (2 * S) ≤ Real.log (1 + (Real.exp y - 1) ^ 2) := by
    have hZS2 : ZS Z t (2 * S) = 1 + D Z t (2 * S) := by unfold D; ring
    unfold X
    rw [hZS2]
    apply Real.log_le_log
    · linarith
    · have hsq : 0 ≤ (Real.exp y - 1) ^ 2 := sq_nonneg _
      linarith
  have hpur := purity_eq_X Z t ht3 (by omega : 3 ≤ 2 * S)
  unfold bracket
  rw [hpur]
  have hX4_nonneg : 0 ≤ X Z t (2 * (2 * S)) := X_nonneg Z t (by omega)
  have hX2' : X Z t (2 * S) ≤
      Real.log (1 + (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2) := by
    dsimp [y] at hX2
    exact hX2
  linarith

/-- **MAC, quadratic bracket form** under `x ≤ 1/8192`:
`b_i(2S) ≤ 8 (2^{3+i} x)^2`. -/
theorem mac_bracket_bound_sq (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) (i : Fin 4)
    {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 8192) (hX : Xc Z S ≤ x) :
    bracket Z (2 * S) i ≤ 8 * ((2 : ℝ) ^ (3 + (i : ℕ)) * x) ^ 2 := by
  have hbase := mac_bracket_bound Z hS i hx0 hX
  let y : ℝ := (2 : ℝ) ^ (3 + (i : ℕ)) * x
  have hy0 : 0 ≤ y := by
    have : (0 : ℝ) ≤ (2 : ℝ) ^ (3 + (i : ℕ)) := by positivity
    exact mul_nonneg this hx0
  have hy64 : (2 : ℝ) ^ (3 + (i : ℕ)) ≤ 64 := two_pow_three_add_le_sixtyfour i
  have hy1 : y ≤ 1 := by
    have h1 : y ≤ 64 * x := mul_le_mul_of_nonneg_right hy64 hx0
    have h2 : 64 * x ≤ 64 * (1 / 8192) :=
      mul_le_mul_of_nonneg_left hx1 (by norm_num)
    have h3 : (64 : ℝ) * (1 / 8192) ≤ 1 := by norm_num
    dsimp [y] at h1 ⊢
    linarith
  have habs : |y| ≤ 1 := by
    rw [abs_of_nonneg hy0]
    exact hy1
  have hexp_abs := Real.abs_exp_sub_one_le habs
  have hexp_nonneg : 0 ≤ Real.exp y - 1 := by
    have h := Real.one_le_exp hy0
    linarith
  have hexp_le : Real.exp y - 1 ≤ 2 * y := by
    rw [abs_of_nonneg hy0] at hexp_abs
    rw [abs_of_nonneg hexp_nonneg] at hexp_abs
    exact hexp_abs
  have hsq_le : (Real.exp y - 1) ^ 2 ≤ (2 * y) ^ 2 :=
    pow_le_pow_left₀ hexp_nonneg hexp_le 2
  have hlog_le : Real.log (1 + (Real.exp y - 1) ^ 2) ≤ (Real.exp y - 1) ^ 2 := by
    have hpos : (0 : ℝ) < 1 + (Real.exp y - 1) ^ 2 := by positivity
    have h := Real.log_le_sub_one_of_pos hpos
    linarith
  have h2y_sq : (2 * y) ^ 2 = 4 * y ^ 2 := by ring
  have hfinal : 2 * Real.log (1 + (Real.exp y - 1) ^ 2) ≤ 8 * y ^ 2 := by
    nlinarith [hlog_le, hsq_le, h2y_sq]
  exact le_trans hbase hfinal

/-- **Universal MAC defect bound**: for every PSTS, `S ≥ 3`, and
`0 ≤ x ≤ 1/8192`, `Xc Z S ≤ x` implies
`D(2S) ≤ 61440 x^2`. -/
theorem mac_defect_bound (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 8192) (hX : Xc Z S ≤ x) :
    smithDefect Z (2 * S) ≤ 61440 * x ^ 2 := by
  unfold smithDefect
  have hterm : ∀ i : Fin 4,
      dirWeight i * bracket Z (2 * S) i ≤
        dirWeight i * (8 * ((2 : ℝ) ^ (3 + (i : ℕ)) * x) ^ 2) := by
    intro i
    apply mul_le_mul_of_nonneg_left _ (dirWeight_nonneg i)
    exact mac_bracket_bound_sq Z hS i hx0 hx1 hX
  calc (∑ i : Fin 4, dirWeight i * bracket Z (2 * S) i)
      ≤ ∑ i : Fin 4, dirWeight i * (8 * ((2 : ℝ) ^ (3 + (i : ℕ)) * x) ^ 2) :=
        Finset.sum_le_sum (fun i _ => hterm i)
    _ = 61440 * x ^ 2 := by
        rw [Fin.sum_univ_four]
        simp [dirWeight]
        ring

/-- **MAC at the v4 threshold**: if `Xc Z S ≤ x ≤ 1/8192` then
`D(2S) < 2/137`. -/
theorem smithDefect_lt_of_Xc_le (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 8192) (hX : Xc Z S ≤ x) :
    smithDefect Z (2 * S) < 2 / 137 := by
  have hb := mac_defect_bound Z hS hx0 hx1 hX
  have hx2 : x ^ 2 ≤ (1 / 8192 : ℝ) ^ 2 := pow_le_pow_left₀ hx0 hx1 2
  have hb2 : 61440 * x ^ 2 ≤ 61440 * (1 / 8192 : ℝ) ^ 2 :=
    mul_le_mul_of_nonneg_left hx2 (by norm_num)
  have hnum : (61440 : ℝ) * (1 / 8192 : ℝ) ^ 2 < 2 / 137 := by norm_num
  linarith

/-- `(B°)` at `S` implies the Smith defect bound at the doubled side `2S`. -/
theorem smithDefect_lt_of_BPrimeAt (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    (hB : Z.BPrimAt S) :
    smithDefect Z (2 * S) < 2 / 137 := by
  apply smithDefect_lt_of_Xc_le Z hS (x := 1 / 8192)
  · norm_num
  · rfl
  · exact hB

end YM.W20B
