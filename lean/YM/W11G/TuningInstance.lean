import Mathlib
import YM.W11G.PSTSInstance
import YM.W9A.Tuning

/-!
# report: A non-vacuous W9A `Tuning` from the explicit PSTS family

The constant family `Zsys p N = Zhalf` satisfies `(M°)` along the tuning
with `t0 = 1` at `T0 = 3` for every `p, N` once `N ≥ 3`; hence it also
satisfies `(B°)` along the tuning by W9A's `MPrimeAlong_implies_BPrimeAlong`.
We instantiate both `Tuning.ofMPrime` and the direct `Tuning` constructor, and
specialise W9A's physical gap and trace theorems (`cube_gap_physical`,
`cube_trace_physical`) to the example.
-/

namespace YM.W11G

open Filter Topology
open YM.W7A
open YM.W7A.PSTS
open YM.W9A

/-- The constant family of two-sector PSTS, indexed by `(p, N)`. -/
noncomputable def ZhalfFamily : ℕ → ℕ → PSTS := fun _ _ => Zhalf

lemma ZhalfFamily_MPrimAt (p N : ℕ) : (ZhalfFamily p N).MPrimAt 3 := by
  simpa [ZhalfFamily] using Zhalf_MPrimAt_three

/-- `(M°)` along the tuning with `t0 = 1`: `T0 = 3` works for all `N ≥ 3`. -/
theorem ZhalfFamily_MPrimeAlong : MPrimeAlong ZhalfFamily 1 := by
  apply Filter.Eventually.of_forall
  intro p
  refine ⟨3, ?_⟩
  intro N hN
  refine ⟨3, by norm_num, ?_, ZhalfFamily_MPrimAt p N⟩
  have hNr : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  simpa using hNr

/-- `(B°)` along the tuning by W9A's Lemma 35 (`MPrimeAlong_implies_BPrimeAlong`). -/
theorem ZhalfFamily_BPrimeAlong : BPrimeAlong ZhalfFamily 1 :=
  MPrimeAlong_implies_BPrimeAlong ZhalfFamily_MPrimeAlong

/-- The `Tuning` obtained through `Tuning.ofMPrime`. -/
noncomputable def ZhalfTuningOfMPrime : Tuning :=
  Tuning.ofMPrime ZhalfFamily 1 (by norm_num) ZhalfFamily_MPrimeAlong

/-- The `Tuning` obtained directly from `(B°)`. -/
noncomputable def ZhalfTuning : Tuning where
  Zsys := ZhalfFamily
  t0 := 1
  ht0 := by norm_num
  hB := ZhalfFamily_BPrimeAlong

lemma ZhalfTuning_gap_pos : 0 < ZhalfTuning.gap := ZhalfTuning.gap_pos

lemma ZhalfTuning_gap_gt_677 : (677 : ℝ) / 1000 < ZhalfTuning.gap := by
  simpa [ZhalfTuning] using ZhalfTuning.gap_gt_677

/-- W9A Theorem 14(i),(ii) along the tuning (`Tuning.eventually_gap_and_trace`)
applies to `ZhalfTuning`. -/
theorem ZhalfTuning_eventually_gap_and_trace :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → 0 < N →
      ∃ T0 : ℕ, 3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * ZhalfTuning.t0 ∧
        (∀ n : ℕ, 2 * T0 ≤ n → ∀ j : ℕ, j ≠ 0 →
          ((ZhalfTuning.Zsys p N).spec (cube n)).r j ≤
            Real.exp (-(ZhalfTuning.gap) / (N : ℝ))) ∧
        (∀ L : ℕ, 2 * ZhalfTuning.t0 ≤ (L : ℝ) →
          D (ZhalfTuning.Zsys p N) (cube (N * L)) (N * L) ≤
            Real.exp (-(ZhalfTuning.gap) * (L : ℝ) / 2) / 4096) :=
  ZhalfTuning.eventually_gap_and_trace

/-- Specialisation of W9A's `cube_gap_physical` to `Zhalf` at `T0 = 3`,
`N = 3`, `t0 = 1`, cube side `6`. -/
theorem Zhalf_cube_gap_physical_three :
    ∀ j : ℕ, j ≠ 0 →
      (Zhalf.spec (cube 6)).r j ≤ Real.exp (-(gapRate 1) / 3) := by
  have h := cube_gap_physical Zhalf (T0 := 3) (n := 6) (N := 3) (t0 := 1)
    (by norm_num) Zhalf_MPrimAt_three (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  intro j hj
  simpa using h j hj

/-- Specialisation of W9A's `cube_trace_physical` to `Zhalf` at `T0 = 3`,
`N = 3`, `L = 2`, `t0 = 1` (cube side `6`, physical time `6`). -/
theorem Zhalf_cube_trace_physical_six :
    D Zhalf (cube 6) 6 ≤
      Real.exp (-(gapRate 1) * (2 : ℝ) / 2) / 4096 := by
  have h := cube_trace_physical Zhalf (T0 := 3) (N := 3) (L := 2) (t0 := 1)
    (by norm_num) Zhalf_MPrimAt_three (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  simpa using h

end YM.W11G
