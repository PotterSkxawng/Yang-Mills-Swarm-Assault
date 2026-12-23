import YM.W38_202.Core

/-!
# YM.W38_202.Optimizer - /4 margin-scale optimizer algebra

Exact rational algebra for the sharp closure optimizer of report-175:
`K1* = n0(1-a)^2/(4(1+a))`, stationarity `2 u0 K1 (u0+m) = n0 m^2`,
boundary dominance and uniqueness, plus exact comparison with the old
`W37_377.K1star` (`/16` threshold): `K1starSharp = 4 * K1star`.

No calculus/exp/log is formalized; these are the exact rational/algebraic
statements about the stationarity numerator and threshold.
-/

namespace YM.W38_202

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- Boundary/interior threshold for the sharp closure:
`K1* = n0 (1-a)^2 / (4 (1+a))`. -/
def K1starSharp (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))

/-- Sharp `Kinf = K0 + r K1` at margin `m`, baseline `u0 = 1+a`
(r = (u0+m)/m). -/
def sharpKinf (K0 K1 u0 m : Rat) : Rat := K0 + (u0 + m) * K1 / m

/-- Numerator of `d/dm[-log(u0+m) - 2*sharpKinf/n0]` (positive denominator):
`2 u0 K1 (u0+m) - n0 m^2`. -/
def sharpDerivNum (n0 K1 u0 m : Rat) : Rat :=
  2 * u0 * K1 * (u0 + m) - n0 * m ^ 2

/-- Boundary value of `sharpKinf` at `u0 = 1+a`, `m = 1-a` (so `u = 2`):
`K0 + 2 K1/(1-a)`. -/
theorem sharpKinf_boundary (K0 K1 a : Rat) (ha : 1 - a ≠ 0) :
    sharpKinf K0 K1 (1 + a) (1 - a) = K0 + 2 * K1 / (1 - a) := by
  unfold sharpKinf
  have hsum : (1 + a) + (1 - a) = 2 := by grind
  rw [hsum]

/-- `K1starSharp = 4 * (old /16 threshold)`. -/
theorem K1starSharp_eq_four (n0 a : Rat) :
    K1starSharp n0 a = 4 * K1star n0 a := by
  unfold K1starSharp K1star
  simp only [Rat.div_def]
  grind

/-- Stationarity `2 u0 K1 (u0+m) = n0 m^2` is equivalent to
`m^2 = (2 u0 K1/n0)(u0+m)`. -/
theorem sharp_stationary_iff {n0 K1 u0 m : Rat} (hn0 : n0 ≠ 0) (hm : m ≠ 0) :
    sharpDerivNum n0 K1 u0 m = 0 ↔
      m ^ 2 = (2 * u0 * K1 / n0) * (u0 + m) := by
  unfold sharpDerivNum
  constructor
  · intro h
    have h' : 2 * u0 * K1 * (u0 + m) = n0 * m ^ 2 := by grind
    have := congrArg (fun t => t / n0) h'
    simp only [Rat.div_def] at this ⊢
    grind
  · intro h
    have h' : 2 * u0 * K1 * (u0 + m) = n0 * m ^ 2 := by
      have h2 := congrArg (fun t => t * n0) h
      simp only [Rat.div_def] at h2 ⊢
      grind
    grind

/-- **Sharp threshold equivalence**: at the boundary margin `m = 1-a`
(`u0 = 1+a`, `u = 2`), the derivative numerator is `<= 0` iff
`K1 <= K1starSharp n0 a = n0(1-a)^2/(4(1+a))`. -/
theorem sharp_threshold_iff {n0 K1 a : Rat} (hn0 : 0 < n0) (ha : 1 + a > 0) :
    sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔
      K1 ≤ K1starSharp n0 a := by
  have hnum : sharpDerivNum n0 K1 (1 + a) (1 - a) =
      4 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by
    unfold sharpDerivNum
    have hsum : (1 + a) + (1 - a) = 2 := by grind
    rw [hsum, rat_pow_two]
    grind
  rw [hnum]
  unfold K1starSharp
  have hden : 0 < 4 * (1 + a) := by grind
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

/-- A positive stationary point `m > 0` (`2 u0 K1 (u0+m) = n0 m^2`) is unique. -/
theorem sharp_stationary_unique {n0 K1 u0 m1 m2 : Rat}
    (hn0 : 0 < n0) (hu0 : 0 < u0) (hK1 : 0 < K1) (h1 : 0 < m1) (h2 : 0 < m2)
    (hst1 : sharpDerivNum n0 K1 u0 m1 = 0)
    (hst2 : sharpDerivNum n0 K1 u0 m2 = 0) : m1 = m2 := by
  unfold sharpDerivNum at hst1 hst2
  by_cases hEq : m1 = m2
  · exact hEq
  · exfalso
    have hsub : 2 * u0 * K1 * (u0 + m1) - n0 * m1 ^ 2 =
        2 * u0 * K1 * (u0 + m2) - n0 * m2 ^ 2 := by rw [hst1, hst2]
    have hfactor : (m1 - m2) * (n0 * (m1 + m2) - 2 * u0 * K1) = 0 := by
      rw [rat_pow_two, rat_pow_two] at hsub
      grind
    rcases Rat.mul_eq_zero.mp hfactor with hzero | hzero
    · exact hEq (by grind)
    · have hsum : n0 * (m1 + m2) = 2 * u0 * K1 := by grind
      have h1eq : 2 * u0 * K1 * (u0 + m1) = n0 * m1 ^ 2 := by grind
      have hkey : n0 * m1 ^ 2 = n0 * (m1 + m2) * (u0 + m1) := by
        rw [← h1eq, ← hsum]
      have hcancel : m1 ^ 2 = (m1 + m2) * (u0 + m1) := by
        have h := congrArg (fun t => t / n0) hkey
        have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
        simp only [Rat.div_def] at h ⊢
        grind
      have hzero2 : 0 = m1 * m2 + u0 * (m1 + m2) := by
        rw [rat_pow_two] at hcancel
        grind
      have hpos : 0 < m1 * m2 + u0 * (m1 + m2) := by
        have hA : 0 ≤ m1 * m2 := Rat.le_of_lt (Rat.mul_pos h1 h2)
        have hB : 0 < u0 * (m1 + m2) := Rat.mul_pos hu0 (by grind)
        grind
      grind

/-- **Boundary dominance**: for `0 <= a < 1`, `n0 > 0`, if
`K1 <= K1starSharp n0 a`, then at every margin `m >= 1-a` the derivative
numerator is `<= 0`, so the boundary `u = 2` dominates. -/
theorem sharp_boundary_dominates {n0 K1 a m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) (hK1 : 0 ≤ K1)
    (hK : K1 ≤ K1starSharp n0 a) (hm : 1 - a ≤ m) :
    sharpDerivNum n0 K1 (1 + a) m ≤ 0 := by
  have hu0 : 0 < 1 + a := by grind
  have hc0 : 0 < 1 - a := by grind
  have hmpos : 0 < m := by grind
  have hb : sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 :=
    (sharp_threshold_iff (n0 := n0) (K1 := K1) (a := a) hn0 hu0).mpr hK
  have hb' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by
    unfold sharpDerivNum at hb
    have hsum : (1 + a) + (1 - a) = 2 := by grind
    rw [hsum] at hb
    grind
  have hc_le : (1 - a) ^ 2 ≤ 2 * (1 - a) := by
    rw [rat_pow_two]
    have h1 : (1 - a) * (1 - a) ≤ 1 * (1 - a) :=
      Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
    have h2 : (1 * (1 - a) : Rat) = 1 - a := Rat.one_mul _
    grind
  have hlin : 2 * (1 + a) * K1 ≤ n0 * (1 - a) := by
    have h1 : 4 * (1 + a) * K1 ≤ n0 * (2 * (1 - a)) := by
      calc
        4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := hb'
        _ ≤ n0 * (2 * (1 - a)) :=
          Rat.mul_le_mul_of_nonneg_left hc_le (Rat.le_of_lt hn0)
    grind
  have hlin_m : 2 * (1 + a) * K1 ≤ n0 * (m + (1 - a)) := by
    have h1 : n0 * (1 - a) ≤ n0 * (m + (1 - a)) :=
      Rat.mul_le_mul_of_nonneg_left (by grind) (Rat.le_of_lt hn0)
    grind
  have hdiff : (n0 * m ^ 2 - 2 * (1 + a) * K1 * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 2 * (1 + a) * K1 * ((1 + a) + (1 - a))) =
      (m - (1 - a)) * (n0 * (m + (1 - a)) - 2 * (1 + a) * K1) := by
    simp only [rat_pow_two]
    grind
  have hprod_nonneg : 0 ≤ (m - (1 - a)) *
      (n0 * (m + (1 - a)) - 2 * (1 + a) * K1) :=
    Rat.mul_nonneg (by grind) (by grind)
  have hprod' : 0 ≤ (n0 * m ^ 2 - 2 * (1 + a) * K1 * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 2 * (1 + a) * K1 * ((1 + a) + (1 - a))) := by
    rw [hdiff]
    exact hprod_nonneg
  unfold sharpDerivNum
  grind

/-! ## Exact rational calibrations -/

theorem example_sharpK1star : K1starSharp 2 0 = 1 / 2 := by
  unfold K1starSharp
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_sharpK1star_four :
    K1starSharp 2 0 = 4 * YM.W37_377.K1star 2 0 := by
  rw [K1starSharp_eq_four 2 0, YM.W37_377.example_K1star]

theorem example_sharpDeriv_bracket_lo :
    (0 : Rat) < sharpDerivNum 2 1 1 1 := by
  unfold sharpDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_sharpDeriv_bracket_hi :
    sharpDerivNum 2 1 1 2 < 0 := by
  unfold sharpDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_sharp_stationary_rational :
    sharpDerivNum 2 (9 / 4) 1 3 = 0 := by
  unfold sharpDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

end YM.W38_202
