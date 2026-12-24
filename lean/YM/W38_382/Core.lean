import Init

/-!
# YM.W38_382.Core - sharp (4x) R9 margin-scale optimizer and C_B* closure algebra

report-382 (Campaign C23, Computation/Certification E3).  Self-contained over
Lean core (`Init`, `Rat`); no Mathlib, no `sorry`, no custom `axiom`, no
`native_decide`.

This file formalizes the exact rational algebra of the report-175 sharp R9
closure (which supersedes the older lossy `/16` optimizer already formalized
in `YM.W37_377`):

* sharp closure constant `CBstar = (1 + K0/n)(1 + r K1/(n-K1))`,
  `r = (u0+m)/m`, with the exact identity
  `n (CBstar - 1) = Kinf + r (K0+K1) K1/(n-K1)`, `Kinf = K0 + r K1`;
* sharp optimizer `Kinf(m) = K0 + K1 + K1 u0/m`, derivative numerator
  `dNum(m) = 2 K1 u0 (u0+m) - n0 m^2`, threshold
  `K1star4 = n0 (1-a)^2 / (4(1+a))` (four times the old `/16` threshold);
* stationarity equivalence and unconditional uniqueness of the positive
  stationary margin; strict monotonicity of `Kinf`; boundary dominance and
  boundary value `K0 + 2 K1/(1-a)`;
* old-optimizer erratum (`K0 + 10 K1` at `a=0`, not `K0 + 6 K1`).

All statements are exact rational algebra and say nothing about the actual
4D SU(2) Wilson measure.
-/

namespace YM.W38_382

/-! ## Rational helpers -/

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]
  simp

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  simp only [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  simp only [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) :
    a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have hcne : c ≠ 0 := Rat.ne_of_gt hc
    have hmul : (b / c) * c = b := by
      simp only [Rat.div_def]
      rw [Rat.mul_assoc, Rat.mul_comm c⁻¹ c, Rat.mul_inv_cancel c hcne, Rat.mul_one]
    rwa [hmul] at h1
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr hc))
    have hcne : c ≠ 0 := Rat.ne_of_gt hc
    have ha : a = a * c * c⁻¹ := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel c hcne, Rat.mul_one]
    have hb : b / c = b * c⁻¹ := by simp only [Rat.div_def]
    calc
      a = a * c * c⁻¹ := ha
      _ ≤ b * c⁻¹ := h1
      _ = b / c := hb.symm

theorem rat_mul_le_mul {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d)
    (ha0 : 0 ≤ a) (hd0 : 0 ≤ d) : a * c ≤ b * d := by
  have h2' : a * c ≤ a * d := Rat.mul_le_mul_of_nonneg_left h2 ha0
  have h1' : a * d ≤ b * d := Rat.mul_le_mul_of_nonneg_right h1 hd0
  exact Rat.le_trans h2' h1'

/-! ## Sharp closure constants -/

/-- First-order sharp leakage constant `Kinf = K0 + r K1` with `r = (u0+m)/m`. -/
def Kinf (K0 K1 u0 m : Rat) : Rat := K0 + K1 + K1 * u0 / m

/-- `CBstar = (1 + K0/n)(1 + r K1/(n-K1))`, `r = (u0+m)/m`. -/
def CBstar (K0 K1 u0 m n : Rat) : Rat :=
  (1 + K0 / n) * (1 + ((u0 + m) / m) * K1 / (n - K1))

/-- The older lossy Lean/`SDPIGram` constant `1 + (K0 + 2K1 + 4uK1/m)/n`. -/
def CBlean (K0 K1 u0 m n : Rat) : Rat :=
  1 + (K0 + 2 * K1 + 4 * (u0 + m) * K1 / m) / n

theorem Kinf_eq_ratio (K0 K1 u0 m : Rat) (hm : m ≠ 0) :
    Kinf K0 K1 u0 m = K0 + ((u0 + m) / m) * K1 := by
  unfold Kinf
  simp only [Rat.div_def]
  grind

theorem CBstar_n_minus_one_eq {K0 K1 u0 m n : Rat}
    (hn : n ≠ 0) (hm : m ≠ 0) (hnK : n - K1 ≠ 0) :
    n * (CBstar K0 K1 u0 m n - 1) =
      Kinf K0 K1 u0 m + ((u0 + m) / m) * (K0 + K1) * K1 / (n - K1) := by
  unfold CBstar Kinf
  simp only [Rat.div_def]
  grind

/-- Boundary value of the sharp `Kinf` at `u0 = 1+a`, `m = 1-a`. -/
theorem Kinf_at_boundary (K0 K1 a : Rat) (ha : 1 - a ≠ 0) :
    Kinf K0 K1 (1 + a) (1 - a) = K0 + 2 * K1 / (1 - a) := by
  unfold Kinf
  simp only [Rat.div_def]
  grind

/-! ## Sharp `/4` optimizer -/

/-- Derivative numerator of `-log(u0+m) - (2/n0) Kinf(m)` (positive denominator). -/
def dNum (n0 K1 u0 m : Rat) : Rat :=
  2 * K1 * u0 * (u0 + m) - n0 * m ^ 2

/-- Sharp threshold `K1* = n0(1-a)^2/(4(1+a))` (report-175; 4x the old `/16`). -/
def K1star4 (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (4 * (1 + a))

/-- Old report-286 threshold `n0(1-a)^2/(16(1+a))` (formalized in `YM.W37_377`). -/
def K1starOld (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- Old lossy optimizer `K(m) = K0 + 2K1 + 4(u0+m)K1/m`. -/
def oldK (K0 K1 u0 m : Rat) : Rat :=
  K0 + 2 * K1 + 4 * (u0 + m) * K1 / m

theorem stationary_iff {n0 K1 u0 m : Rat} (hn0 : n0 ≠ 0) (hm : m ≠ 0) :
    dNum n0 K1 u0 m = 0 ↔ m ^ 2 = (2 * K1 * u0 / n0) * (u0 + m) := by
  unfold dNum
  constructor
  · intro h
    have h1 : n0 * m ^ 2 = 2 * K1 * u0 * (u0 + m) := by grind
    have h2 := congrArg (fun t => t / n0) h1
    simp only [Rat.div_def]
    grind
  · intro h
    have h1 : m ^ 2 = (2 * K1 * u0) * n0⁻¹ * (u0 + m) := by
      simpa only [Rat.div_def] using h
    have h2 : n0 * m ^ 2 = 2 * K1 * u0 * (u0 + m) := by
      have h3 : n0 * ((2 * K1 * u0) * n0⁻¹ * (u0 + m)) =
          ((2 * K1 * u0) * (n0 * n0⁻¹)) * (u0 + m) := by grind
      rw [h1, h3, Rat.mul_inv_cancel n0 hn0, Rat.mul_one]
    grind

/-- Threshold equivalence at the boundary margin `m = 1-a`, `u0 = 1+a`. -/
theorem threshold_iff {n0 K1 a : Rat} (hn0 : 0 < n0) (ha : 1 + a > 0) :
    dNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔ K1 ≤ K1star4 n0 a := by
  unfold dNum K1star4
  have hden : 0 < 4 * (1 + a) := by grind
  have hrew : 2 * K1 * (1 + a) * ((1 + a) + (1 - a)) - n0 * (1 - a) ^ 2 =
      4 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by grind
  rw [hrew]
  constructor
  · intro h
    have h' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    rw [rat_le_div_iff hden]
    grind
  · intro h
    have h' : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
      have := (rat_le_div_iff hden).mp h
      grind
    grind

/-- Positive stationary margin is unique (`K1 > 0`, `u0 > 0`). -/
theorem stationary_unique {n0 K1 u0 m1 m2 : Rat}
    (hn0 : 0 < n0) (hu0 : 0 < u0) (hK1 : 0 < K1)
    (h1 : 0 < m1) (h2 : 0 < m2)
    (hst1 : dNum n0 K1 u0 m1 = 0) (hst2 : dNum n0 K1 u0 m2 = 0) :
    m1 = m2 := by
  unfold dNum at hst1 hst2
  by_cases hEq : m1 = m2
  · exact hEq
  · exfalso
    have hsub : 2 * K1 * u0 * (u0 + m1) - n0 * m1 ^ 2 =
        2 * K1 * u0 * (u0 + m2) - n0 * m2 ^ 2 := by rw [hst1, hst2]
    have hfactor : (m1 - m2) * (n0 * (m1 + m2) - 2 * K1 * u0) = 0 := by
      rw [rat_pow_two, rat_pow_two] at hsub
      grind
    rcases Rat.mul_eq_zero.mp hfactor with hzero | hzero
    · exact hEq (by grind)
    · have hsum : n0 * (m1 + m2) = 2 * K1 * u0 := by grind
      have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
      have h1eq : 2 * K1 * u0 * (u0 + m1) = n0 * m1 ^ 2 := by grind
      have hkey : n0 * m1 ^ 2 = n0 * (m1 + m2) * (u0 + m1) := by
        rw [← h1eq, ← hsum]
      have hcancel : m1 ^ 2 = (m1 + m2) * (u0 + m1) := by
        have h := congrArg (fun t => t / n0) hkey
        simp only [Rat.div_def] at h
        grind
      have hzero2 : 0 = m1 * m2 + u0 * (m1 + m2) := by
        rw [rat_pow_two] at hcancel
        grind
      have hpos : 0 < m1 * m2 + u0 * (m1 + m2) := by
        have hA : 0 ≤ m1 * m2 := Rat.le_of_lt (Rat.mul_pos h1 h2)
        have hB : 0 < u0 * (m1 + m2) := Rat.mul_pos hu0 (by grind)
        grind
      grind

/-- `Kinf` is strictly decreasing in `m` for `K1 > 0`, `u0 > 0`. -/
theorem Kinf_strictAnti {K0 K1 u0 m1 m2 : Rat}
    (hK1 : 0 < K1) (hu0 : 0 < u0) (h1 : 0 < m1) (h2 : m1 < m2) :
    Kinf K0 K1 u0 m2 < Kinf K0 K1 u0 m1 := by
  unfold Kinf
  have h2pos : 0 < m2 := by grind
  have hm1ne : m1 ≠ 0 := Rat.ne_of_gt h1
  have hm2ne : m2 ≠ 0 := Rat.ne_of_gt h2pos
  have hdiff : (K0 + K1 + K1 * u0 / m1) - (K0 + K1 + K1 * u0 / m2) =
      K1 * u0 * (m2 - m1) / (m1 * m2) := by
    simp only [Rat.div_def]
    grind
  have hnum : 0 < K1 * u0 * (m2 - m1) :=
    Rat.mul_pos (Rat.mul_pos hK1 hu0) (by grind)
  have hden : 0 < m1 * m2 := Rat.mul_pos h1 h2pos
  have hpos : 0 < K1 * u0 * (m2 - m1) / (m1 * m2) := rat_div_pos hnum hden
  grind

/-- **Boundary dominance** for the sharp `/4` threshold: for `0 ≤ a < 1`,
`K1 ≥ 0`, `K1 ≤ K1star4 n0 a`, the derivative numerator is `≤ 0` at every
`m ≥ 1-a`, so the optimum lies at the boundary `u = 2`. -/
theorem boundary_dominates {n0 K1 a m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) (hK1 : 1 - a ≤ m)
    (hK : K1 ≤ K1star4 n0 a) :
    dNum n0 K1 (1 + a) m ≤ 0 := by
  have hu0 : 0 < 1 + a := by grind
  have hm0 : 0 < 1 - a := by grind
  have hmpos : 0 < m := by grind
  -- sign of K1 is irrelevant for the inequality direction once K1 <= K1star4;
  -- the proof below uses only `K1 ≤ K1star4` and `1-a ≤ m`.
  have hb : dNum n0 K1 (1 + a) (1 - a) ≤ 0 :=
    (threshold_iff (n0 := n0) (K1 := K1) (a := a) hn0 hu0).mpr hK
  unfold dNum at hb ⊢
  -- from hb: `4(1+a)K1 ≤ n0(1-a)^2 ≤ n0(1-a)` (since `0 < 1-a < 1`)
  have hb' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
  have hsq : (1 - a) ^ 2 ≤ 1 - a := by
    rw [rat_pow_two]
    have hm := Rat.mul_le_mul_of_nonneg_left (by grind : (1 : Rat) ≥ 1 - a) (Rat.le_of_lt hm0)
    grind
  have hn0sq : n0 * (1 - a) ^ 2 ≤ n0 * (1 - a) :=
    Rat.mul_le_mul_of_nonneg_left hsq (Rat.le_of_lt hn0)
  have hcancel' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) := Rat.le_trans hb' hn0sq
  have hsmall : 2 * (1 + a) * K1 ≤ n0 * (1 - a) / 2 := by grind
  have hstep0 : n0 * (1 - a) / 2 ≤ n0 * (m + (1 - a)) := by
    have hle : (1 - a) / 2 ≤ m + (1 - a) := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hn0)
    grind
  have hlin : 0 ≤ n0 * (m + (1 - a)) - 2 * (1 + a) * K1 := by grind
  have hdiff : (n0 * m ^ 2 - 2 * K1 * (1 + a) * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 2 * K1 * (1 + a) * ((1 + a) + (1 - a))) =
      (m - (1 - a)) * (n0 * (m + (1 - a)) - 2 * (1 + a) * K1) := by
    simp only [rat_pow_two]
    grind
  have hprod : 0 ≤ (m - (1 - a)) * (n0 * (m + (1 - a)) - 2 * (1 + a) * K1) :=
    Rat.mul_nonneg (by grind) hlin
  have hprod' : 0 ≤ (n0 * m ^ 2 - 2 * K1 * (1 + a) * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 2 * K1 * (1 + a) * ((1 + a) + (1 - a))) := by
    rw [hdiff]; exact hprod
  grind

/-! ## Old `/16` optimizer erratum and `/4 = 4 × /16` relation -/

theorem K1star4_eq_four_mul_old (n0 a : Rat) :
    K1star4 n0 a = 4 * K1starOld n0 a := by
  unfold K1star4 K1starOld
  simp only [Rat.div_def]
  grind

theorem old_boundary_value (K0 K1 a : Rat) (ha : 1 - a ≠ 0) :
    oldK K0 K1 (1 + a) (1 - a) = K0 + 2 * K1 + 8 * K1 / (1 - a) := by
  unfold oldK
  simp only [Rat.div_def]
  grind

theorem old_boundary_a0 :
    oldK 0 1 1 1 = 10 ∧ oldK 0 1 1 1 ≠ 6 := by
  constructor
  · unfold oldK; simp only [Rat.div_def]; grind
  · unfold oldK; simp only [Rat.div_def]; grind

/-! ## Rational calibration examples -/

theorem example_K1star4 : K1star4 2 0 = 1 / 2 := by
  unfold K1star4
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_K1starOld : K1starOld 2 0 = 1 / 8 := by
  unfold K1starOld
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_threshold_ratio : K1star4 2 0 = 4 * K1starOld 2 0 := by
  rw [example_K1star4, example_K1starOld]
  simp only [Rat.div_def]
  grind

theorem example_stationary_rational :
    dNum 2 (9 / 4) 1 3 = 0 := by
  unfold dNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_Kinf_rational : Kinf 0 (9 / 4) 1 3 = 3 := by
  unfold Kinf
  simp only [Rat.div_def]
  grind

theorem example_deriv_bracket_lo : 0 < dNum 2 1 1 (3 / 2) := by
  unfold dNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_deriv_bracket_hi : dNum 2 1 1 2 < 0 := by
  unfold dNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_Kinf_at_boundary_K1_half :
    Kinf 0 (1 / 2) 1 1 = 1 := by
  unfold Kinf
  simp only [Rat.div_def]
  grind

end YM.W38_382
