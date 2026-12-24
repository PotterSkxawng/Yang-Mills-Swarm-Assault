import Init

/-!
# YM.W38_406.Core

Machine-checked rational/finite core compiled by the report-406 replication thread.
Self-contained over Lean core `Init`; no Mathlib import, no `sorry`, no custom
`axiom`, no `native_decide`.

Conventions: closed rational identities are stated as integer cross-multiplied
or common-denominator identities (each comment gives the rational reading), so
the kernel `decide` checks them directly without Rat-normalization overhead.
Universal polynomial identities are proved by `grind`.

Scope: finite/exact algebra only.  No actual 4D SU(2) Wilson statement.
-/

namespace YM.RatCert

/-! ## 1. Two-block compression theorem (C02): scalar completion of square -/

/-- Multiplying the scalar quadratic form by `2a-b` completes a square. -/
theorem two_block_completion (a b e : Int) :
    (2 * a - b) * (2 * a * b * e) - (2 * a - b) ^ 2 * b * e ^ 2
      = a ^ 2 * b - b * ((2 * a - b) * e - a) ^ 2 := by
  grind

/-- At `e = a/(2a-b)`, after clearing `2a-b`: value `a^2 b/(2a-b)`. -/
theorem two_block_optimal_cleared (a b : Int) :
    2 * a * b * a * (2 * a - b) - b * (2 * a - b) * a ^ 2
      = a ^ 2 * b * (2 * a - b) := by
  grind

/-! ## 2. Product-Gaussian pair certificate (C10/C14): exact algebra -/

/-- Pair-certificate numerator identity (report-222 Lemma). -/
theorem pair_certificate_algebra (c x y : Int) :
    c * ((1 + y) * (c + y) + (1 + x) * (c + x)) - 2 * (c + x) * (c + y)
      = (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) := by
  grind

/-- Elementary exponential bound underlying `2^t >= 1+t` for natural `t`. -/
theorem two_pow_ge_succ : ∀ n : Nat, n + 1 ≤ 2 ^ n := by
  intro n
  induction n with
  | zero => decide
  | succ k ih =>
      have h : 2 ^ (k + 1) = 2 ^ k * 2 := by rw [Nat.pow_succ, Nat.mul_comm]
      omega

/-! ## 3. Sharp tail factor (C02) -/

/-- `(2-s)(2s+s^2)=s(4-s^2)`: the sharp-tail ratio factor `1/(4-r)`, `r=s^2`. -/
theorem sharp_tail_algebra (s : Int) :
    (2 - s) * (2 * s + s ^ 2) = s * (4 - s ^ 2) := by
  grind

theorem square_difference (s : Int) : (2 - s) * (2 + s) = 4 - s ^ 2 := by
  grind

/-! ## 4. Closed arithmetic certificates (integer-cleared rational identities) -/

/-- C09: `11415217766400 = 2717908992 * 4200`; all-half + mixed = total. -/
theorem c09_beta16_denominator : (11415217766400 : Int) = 2717908992 * 4200 := by decide
theorem c09_beta16_numerators :
    (-4103867 : Int) + 161 * 4200 = -3427667 := by decide

/-- C09: area-16 distribution over denominator 32768: `7160 + 4*3136 + 16*6272 = 8*15007`. -/
theorem c09_area16_distribution :
    (7160 : Nat) + 3136 * 4 + 6272 * 16 = 15007 * 8 := by decide

/-- C09: cumulative Borel leading-log coefficient `-8372560/pi`. -/
theorem c09_borel_cumulative :
    (-16 : Int) + -512 + -13440 + -14784 + -637952 + -7683584 + -11520 + -10752
      = -8372560 := by decide

/-- C09: corrected area-16 support count. -/
theorem c09_area16_count : 7160 + 3136 + 6272 = 16568 := by decide

/-- C14: aligned-pair `2(n-2)^2/[n(3n+10)]` at `n=4,6,8` equals `1/11,4/21,9/34`. -/
theorem c14_aligned_pair_4 : (2 : Nat) * (4 - 2) ^ 2 * 11 = 4 * (3 * 4 + 10) * 1 := by decide
theorem c14_aligned_pair_6 : (2 : Nat) * (6 - 2) ^ 2 * 21 = 6 * (3 * 6 + 10) * 4 := by decide
theorem c14_aligned_pair_8 : (2 : Nat) * (8 - 2) ^ 2 * 34 = 8 * (3 * 8 + 10) * 9 := by decide

/-- C14: dense RP Gaussian `3M(N-V)/(3N-V)` at `(16,1,16)` equals `720/47`. -/
theorem c14_dense_rp : (3 : Nat) * 16 * 15 * 47 = (3 * 16 - 1) * 720 := by decide

/-- C02: seam row sum `W_actual(n')=64n'^3-216n'^2+248n'-97` at `n'=2,4,6,8`. -/
theorem c02_seam_n2 : (64 : Int) * 2 ^ 3 - 216 * 2 ^ 2 + 248 * 2 - 97 = 47 := by decide
theorem c02_seam_n4 : (64 : Int) * 4 ^ 3 - 216 * 4 ^ 2 + 248 * 4 - 97 = 1535 := by decide
theorem c02_seam_n6 : (64 : Int) * 6 ^ 3 - 216 * 6 ^ 2 + 248 * 6 - 97 = 7439 := by decide
theorem c02_seam_n8 : (64 : Int) * 8 ^ 3 - 216 * 8 ^ 2 + 248 * 8 - 97 = 20831 := by decide
theorem c02_Rw_n4 : (4 : Int) * 4 ^ 3 - 18 * 4 ^ 2 + 28 * 4 - 15 = 65 := by decide

/-- C12: scalar-block extremizer exact invariants, integer-cleared:
    `S = 9/100 - (1/100)/(10/9) = 81/1000`  (`9*10 - 1*9 = 81` over 1000),
    `beta = (99/1000)/(81/1000) = 11/9`  (`99*9 = 81*11`),
    `beta_0 = (99/1000)/(9/100) = 11/10`  (`99*10 = 90*11`),
    `beta + delta2/(3-alpha) = 11/9 + 11/180 = 77/60` (`231*60 = 180*77`). -/
theorem c12_extremizer :
    (9 * 10 - 1 * 9 = 81 ∧ 99 * 9 = 81 * 11 ∧ 99 * 10 = 90 * 11 ∧ 231 * 60 = 180 * 77 : Prop) := by
  decide

/-- C14/purity: `15^2 - 14*4^2 = 1`. -/
theorem purity_unit : (15 : Int) ^ 2 - 14 * 4 ^ 2 = 1 := by decide

/-- C04: GL(3,2) orbit partition counts of the 127 nonempty twist subsets. -/
theorem c04_orbit_counts :
    7 + 21 + 28 + 7 + 28 + 7 + 21 + 7 + 1 = 127 ∧ (127 - 35 = 92) := by
  decide

end YM.RatCert
