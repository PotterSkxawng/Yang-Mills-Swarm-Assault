import YM.W38_378.SharpCore

/-!
# YM.W38_378.ThresholdCore - corrected `/4` margin-scale threshold

Formalizes report-175 §3 boundary optimality and proves that the public
`YM.W37_377.Core` constant `K1star = n0(1−a)^2/(16(1+a))` (and its optimizer
`optK` / `optDerivNum`) is the superseded lossy `/16` value, not the sharp
threshold: the sharp boundary condition is `K1 ≤ n0(1−a)^2/(4(1+a))`.

All statements are exact `Rat` algebra; no Mathlib, no `sorry`, no `axiom`.
-/

namespace YM.W38_378

open YM.W32D
open YM.W32D.Block2

/-- Sharp boundary-derivative numerator of the report-175 objective
`min(1/2, 1/u) exp(-2 K_inf/n0)` with `u0 = 1+a`, `m = u0?`:
at general `(u0,m)` it is `2 u0 K1 (u0+m) - n0 m^2`. -/
def sharpDerivNum (n0 K1 u0 m : Rat) : Rat :=
  2 * u0 * K1 * (u0 + m) - n0 * m ^ 2

/-- Sharp margin-scale threshold `K1* = n0(1−a)^2 / (4(1+a))` (report-175 §3). -/
def sharpK1star (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (4 * (1 + a))

theorem sharp_derivNum_boundary (n0 K1 a : Rat) :
    sharpDerivNum n0 K1 (1 + a) (1 - a) =
      4 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by
  unfold sharpDerivNum
  have hsum : (1 + a) + (1 - a) = 2 := by grind
  rw [hsum, rat_pow_two]
  grind

/-- Exact sharp boundary/interior threshold equivalence (report-175 §3):
at boundary margin `m = 1−a`, the objective derivative numerator is `≤ 0`
iff `K1 ≤ n0(1−a)^2/(4(1+a))`. -/
theorem sharp_threshold_iff {n0 K1 a : Rat} (_hn0 : 0 < n0) (ha : 0 < 1 + a) :
    sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔ K1 ≤ sharpK1star n0 a := by
  rw [sharp_derivNum_boundary]
  unfold sharpK1star
  have hden : 0 < 4 * (1 + a) := Rat.mul_pos (by decide) ha
  constructor
  · intro h
    have hle : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    rw [rat_le_div_iff hden]
    grind
  · intro h
    rw [rat_le_div_iff hden] at h
    grind

/-- The sharp threshold is exactly four times the superseded report-377 `/16`
constant (under `1 + a ≠ 0`). -/
theorem sharpK1star_eq_four_mul_old {n0 a : Rat} (ha : 1 + a ≠ 0) :
    sharpK1star n0 a = 4 * YM.W37_377.K1star n0 a := by
  unfold sharpK1star YM.W37_377.K1star
  simp only [rat_pow_two, Rat.div_def]
  grind

/-- Explicit published-core calibration error at `n0 = 2, a = 0`:
old `K1star = 1/8`, sharp `K1star = 1/2`. -/
theorem threshold_calibration_2_0 :
    YM.W37_377.K1star 2 0 = 1 / 8 ∧ sharpK1star 2 0 = 1 / 2 := by
  constructor
  · unfold YM.W37_377.K1star
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold sharpK1star
    simp only [rat_pow_two, Rat.div_def]
    grind

/-- **Counterexample to the sharpness of the public `/16` threshold**:
at `n0 = 2, a = 0, K1 = 1/4`, the old optimizer's boundary derivative numerator
is positive (`+2`, so it predicts an interior optimum, i.e. `K1` beyond its
threshold `1/8`), while the sharp boundary derivative numerator is negative
(`-1`, inside the sharp threshold `1/2`, boundary optimum). -/
theorem old_threshold_not_sharp :
    YM.W37_377.optDerivNum 2 (1 / 4) 1 1 = 2 ∧
    sharpDerivNum 2 (1 / 4) 1 1 = -1 ∧
    (1 / 4 : Rat) ≤ sharpK1star 2 0 ∧
    ¬ ((1 / 4 : Rat) ≤ YM.W37_377.K1star 2 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold YM.W37_377.optDerivNum
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold sharpDerivNum
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold sharpK1star
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold YM.W37_377.K1star
    simp only [rat_pow_two, Rat.div_def]
    grind

/-- Concrete strict improvement of the sharp closure over the old linear
closure at `K0 = 0, K1 = 1/2, r = 2, n = 4`: `9/7 < 9/4`. -/
theorem sharp_strict_improvement_example :
    sharpCB 0 (1 / 2) 2 4 = 9 / 7 ∧
    oldLeanCB 0 (1 / 2) 2 4 = 9 / 4 ∧
    sharpCB 0 (1 / 2) 2 4 < oldLeanCB 0 (1 / 2) 2 4 := by
  have h1 : sharpCB 0 (1 / 2) 2 4 = 9 / 7 := by
    unfold sharpCB; simp only [Rat.div_def]; grind
  have h2 : oldLeanCB 0 (1 / 2) 2 4 = 9 / 4 := by
    unfold oldLeanCB; simp only [Rat.div_def]; grind
  exact ⟨h1, h2, by rw [h1, h2]; grind⟩

/-- The corrected theorem on `YM.W37_377`'s own boundary variables
`u0 = 1+a, m = 1−a` converts to the sharp condition; stated as a corollary of
`sharp_threshold_iff` for positive `n0, 1+a`. -/
theorem sharp_boundary_condition
    {n0 a K1 : Rat} (hn0 : 0 < n0) (ha : 0 < 1 + a)
    (h : K1 ≤ sharpK1star n0 a) :
    sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 :=
  (sharp_threshold_iff hn0 ha).mpr h

end YM.W38_378
