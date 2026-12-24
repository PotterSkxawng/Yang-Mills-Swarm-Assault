import Init

/-!
# YM.W38_382.Seam - exact seam row-sum polynomial identities (report delta)

Pure `Rat` polynomial identities for the report seam/overlap correction:

* `Rcut n = (n-1)^4 - (n-2)^4 = 4 n^3 - 18 n^2 + 28 n - 15`
  (per-offset cut-overlap row sum);
* `Tfull n = 64 n^3 - 216 n^2 + 248 n - 97`
  (closed-link fixed-cube cross-offset row sum);
* `Tfull n = 16 * Rcut n + (72 n^2 - 200 n + 143)` and the correction
  `72 n^2 - 200 n + 143 = 72 (n - 25/18)^2 + 37/9 > 0`, so
  `16 Rcut n < Tfull n` for every rational `n` (no raw-union replacement);
* evaluations `Tfull(2,4,6,8) = (47,1535,7439,20831)`,
  `Rcut(2,4,6) = (1,65,369)`, and the raw-union countervalue `81 ≠ 47`.

The geometric derivation of these polynomials (cut-set overlap / fixed-cube
link counts) is cited from report-361 and report-155/report-159; this file certifies
the exact polynomial algebra and displayed evaluations only, with no claim
about the 4D Wilson measure.
-/

namespace YM.W38_382.Seam

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]
  simp

theorem rat_pow_three (x : Rat) : x ^ 3 = x * x * x := by
  rw [Rat.pow_succ, rat_pow_two]

theorem rat_pow_four (x : Rat) : x ^ 4 = x * x * x * x := by
  rw [Rat.pow_succ, rat_pow_three]

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rw [rat_pow_two]
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hneg : 0 ≤ -x := by grind
    have hm := Rat.mul_nonneg hneg hneg
    have heq : (-x) * (-x) = x * x := by grind
    rwa [heq] at hm

/-- Per-offset cut-overlap row sum. -/
def Rcut (n : Rat) : Rat := (n - 1) ^ 4 - (n - 2) ^ 4

/-- Closed-link fixed-cube cross-offset row sum (report delta). -/
def Tfull (n : Rat) : Rat := 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97

/-- Raw-union polynomial (the rejected convention). -/
def rawUnion (n : Rat) : Rat := (2 * n - 1) ^ 4 - (2 * n - 4) ^ 4

theorem Rcut_eq (n : Rat) :
    Rcut n = 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15 := by
  unfold Rcut
  simp only [rat_pow_four, rat_pow_three, rat_pow_two]
  grind

theorem Tfull_eq_16_Rcut_add (n : Rat) :
    Tfull n = 16 * Rcut n + (72 * n ^ 2 - 200 * n + 143) := by
  unfold Tfull
  rw [Rcut_eq]
  simp only [rat_pow_three, rat_pow_two]
  grind

theorem correction_square (n : Rat) :
    72 * n ^ 2 - 200 * n + 143 = 72 * (n - 25 / 18) ^ 2 + 37 / 9 := by
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem correction_pos (n : Rat) :
    0 < 72 * n ^ 2 - 200 * n + 143 := by
  rw [correction_square]
  have hsq : 0 ≤ (n - 25 / 18) ^ 2 := rat_sq_nonneg (n - 25 / 18)
  have h72 : (0 : Rat) ≤ 72 := by decide
  have hmul : 0 ≤ 72 * (n - 25 / 18) ^ 2 := Rat.mul_nonneg h72 hsq
  have hconst : (0 : Rat) < 37 / 9 := by
    rw [Rat.div_def]
    exact Rat.mul_pos (by decide : (0 : Rat) < 37)
      (Rat.inv_pos.mpr (by decide : (0 : Rat) < 9))
  grind

/-- The raw-union convention overcounts every per-offset row sum. -/
theorem Tfull_gt_16_Rcut (n : Rat) : 16 * Rcut n < Tfull n := by
  rw [Tfull_eq_16_Rcut_add]
  have h := correction_pos n
  grind

theorem rawUnion_eq (n : Rat) :
    rawUnion n = 96 * n ^ 3 - 360 * n ^ 2 + 504 * n - 255 := by
  unfold rawUnion
  simp only [rat_pow_four, rat_pow_three, rat_pow_two]
  grind

theorem Tfull_values :
    Tfull 2 = 47 ∧ Tfull 4 = 1535 ∧ Tfull 6 = 7439 ∧ Tfull 8 = 20831 := by
  constructor
  · unfold Tfull; simp only [rat_pow_three, rat_pow_two]; grind
  constructor
  · unfold Tfull; simp only [rat_pow_three, rat_pow_two]; grind
  constructor
  · unfold Tfull; simp only [rat_pow_three, rat_pow_two]; grind
  · unfold Tfull; simp only [rat_pow_three, rat_pow_two]; grind

theorem Rcut_values :
    Rcut 2 = 1 ∧ Rcut 4 = 65 ∧ Rcut 6 = 369 := by
  constructor
  · rw [Rcut_eq]; simp only [rat_pow_three, rat_pow_two]; grind
  constructor
  · rw [Rcut_eq]; simp only [rat_pow_three, rat_pow_two]; grind
  · rw [Rcut_eq]; simp only [rat_pow_three, rat_pow_two]; grind

theorem rawUnion_at2 : rawUnion 2 = 81 ∧ rawUnion 2 ≠ Tfull 2 := by
  have hT : Tfull 2 = 47 := Tfull_values.1
  constructor
  · rw [rawUnion_eq]; simp only [rat_pow_three, rat_pow_two]; grind
  · rw [hT, rawUnion_eq]
    simp only [rat_pow_three, rat_pow_two]
    grind

end YM.W38_382.Seam
