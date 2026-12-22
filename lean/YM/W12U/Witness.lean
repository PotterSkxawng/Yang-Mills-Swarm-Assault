import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic
import YM.W12U.FiniteTransfer

/-!
# report: Telescoping identity and explicit finite transfer-matrix witness

This file contains:

1. The algebraic telescoping identity behind `research/E_ROUTES.md` (2.1):
   if `b_i = 2 log z_i - log z_{i+1}` for `i = 0,1,2,3`, then
   `16 log z_0 - log z_4 = ∑_i 2^{3-i} b_i`.
   Positive prefactors cancel in each per-direction defect.
2. An explicit non-vacuous finite transfer-matrix witness: four symmetric
   `2 × 2` stochastic transfer matrices `T_i` with eigenvectors
   `(1,1)` (eigenvalue `1`) and `(1,-1)` (eigenvalue `r_i`), for
   `r_i = 1/2, 3/4, 7/8, 15/16`, with exact rational-log purity defect and
   strict positivity.
3. The same witness as a finite excited spectrum in `YM.W12U.FiniteTransfer`,
   showing `matrixDefect = spectrumDefect`, the exact four-log value, and an
   explicit four-step telescoping partition-function instance.

No `axiom`, no `sorry`.
-/

namespace YM.W12U

open YM.W4B

noncomputable section

/-! ## Telescoping identity (E_ROUTES (2.1)) -/

/-- Scalar telescoping identity for four doublings:
`16 log z0 - log z4 = 8 b0 + 4 b1 + 2 b2 + b3` whenever
`b_i = 2 log z_i - log z_{i+1}`. -/
theorem telescoping_identity (z0 z1 z2 z3 z4 b0 b1 b2 b3 : ℝ)
    (h0 : b0 = 2 * Real.log z0 - Real.log z1)
    (h1 : b1 = 2 * Real.log z1 - Real.log z2)
    (h2 : b2 = 2 * Real.log z2 - Real.log z3)
    (h3 : b3 = 2 * Real.log z3 - Real.log z4) :
    16 * Real.log z0 - Real.log z4 = 8 * b0 + 4 * b1 + 2 * b2 + b3 := by
  linarith

/-- Telescoping identity in the four-direction weight notation
`D = ∑_{i=0}^3 2^{3-i} b_i` of `research/E_ROUTES.md` (2.1). -/
theorem telescoping_identity_weighted (z : Fin 5 → ℝ) (b : Fin 4 → ℝ)
    (h0 : b 0 = 2 * Real.log (z 0) - Real.log (z 1))
    (h1 : b 1 = 2 * Real.log (z 1) - Real.log (z 2))
    (h2 : b 2 = 2 * Real.log (z 2) - Real.log (z 3))
    (h3 : b 3 = 2 * Real.log (z 3) - Real.log (z 4)) :
    16 * Real.log (z 0) - Real.log (z 4) =
      ∑ i : Fin 4, dirWeight i * b i := by
  have h := telescoping_identity (z 0) (z 1) (z 2) (z 3) (z 4)
    (b 0) (b 1) (b 2) (b 3) h0 h1 h2 h3
  rw [h, Fin.sum_univ_four]
  norm_num [dirWeight]

/-- Prefactor cancellation: if `Z = p * Tr A`, `Z' = p^2 * Tr A^2` with
positive `p, Tr A, Tr A^2`, then
`2 log Z - log Z' = 2 log Tr A - log Tr A^2`. -/
theorem perDirection_defect_of_prefactors (p A1 A2 : ℝ) (hp : 0 < p)
    (hA1 : 0 < A1) (hA2 : 0 < A2) :
    2 * Real.log (p * A1) - Real.log (p ^ 2 * A2) =
      2 * Real.log A1 - Real.log A2 := by
  rw [Real.log_mul hp.ne' hA1.ne', Real.log_mul (pow_pos hp 2).ne' hA2.ne',
    Real.log_pow]
  ring

/-! ## Explicit `2 × 2` transfer matrices -/

/-- Symmetric `2 × 2` transfer matrix with eigenvalues `1` and `r`:
diagonal entries `(1+r)/2`, off-diagonal entries `(1-r)/2`. -/
def T2 (r : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j => if i = j then (1 + r) / 2 else (1 - r) / 2

/-- Trace of a `2 × 2` matrix. -/
def tr2 (M : Matrix (Fin 2) (Fin 2) ℝ) : ℝ := M 0 0 + M 1 1

lemma T2_mulVec_const (r : ℝ) :
    (T2 r).mulVec (fun _ : Fin 2 => (1 : ℝ)) = fun _ => (1 : ℝ) := by
  ext i
  fin_cases i <;>
    simp [T2, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

lemma T2_mulVec_antisym (r : ℝ) :
    (T2 r).mulVec (fun i : Fin 2 => if i = 0 then (1 : ℝ) else -1) =
      r • (fun i : Fin 2 => if i = 0 then (1 : ℝ) else -1) := by
  ext i
  fin_cases i <;>
    simp [T2, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

/-- The trace of `T2 r` is `1 + r`. -/
lemma tr2_T2 (r : ℝ) : tr2 (T2 r) = 1 + r := by
  simp [tr2, T2]

/-- The trace of `T2 r ^ 2` is `1 + r^2`. -/
lemma tr2_T2_sq (r : ℝ) : tr2 (T2 r * T2 r) = 1 + r ^ 2 := by
  simp [tr2, T2, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- The four witness eigenvalue ratios `1/2, 3/4, 7/8, 15/16`. -/
def witnessR : Fin 4 → ℝ := ![1 / 2, 3 / 4, 7 / 8, 15 / 16]

lemma witnessR_zero : witnessR 0 = 1 / 2 := by norm_num [witnessR]
lemma witnessR_one : witnessR 1 = 3 / 4 := by norm_num [witnessR]
lemma witnessR_two : witnessR 2 = 7 / 8 := by norm_num [witnessR]
lemma witnessR_three : witnessR 3 = 15 / 16 := by norm_num [witnessR]

lemma witnessR_nonneg (i : Fin 4) : 0 ≤ witnessR i := by
  fin_cases i <;> norm_num [witnessR]

lemma witnessR_le_one (i : Fin 4) : witnessR i ≤ 1 := by
  fin_cases i <;> norm_num [witnessR]

/-- The four explicit witness transfer matrices. -/
def witnessMatrix (i : Fin 4) : Matrix (Fin 2) (Fin 2) ℝ := T2 (witnessR i)

/-- Per-direction witness defect `b_i = 2 log Tr T_i - log Tr T_i^2`. -/
def witnessB (i : Fin 4) : ℝ :=
  2 * Real.log (tr2 (T2 (witnessR i))) -
    Real.log (tr2 ((T2 (witnessR i)) ^ 2))

/-- Four-direction purity defect computed directly from the four transfer
matrices as `∑_i 2^{3-i} (2 log Tr T_i - log Tr T_i^2)`. -/
def matrixDefect : ℝ :=
  ∑ i : Fin 4, dirWeight i * witnessB i

/-- One-point finite spectrum `(r_i)` with the same excited eigenvalues as
the four witness matrices. -/
def witnessSpectrum (i : Fin 4) : Fin 1 → ℝ := fun _ => witnessR i

/-- One-point spectrum defect at `n = 1` written with `1 + r_i`. -/
lemma spectrumDefect_onePoint_at_one (r : Fin 4 → ℝ) :
    spectrumDefect (fun i => fun _ : Fin 1 => r i) 1 =
      ∑ i : Fin 4, dirWeight i *
        (2 * Real.log (1 + r i) - Real.log (1 + (r i) ^ 2)) := by
  unfold spectrumDefect purityDefect
  apply Finset.sum_congr rfl
  intro i _
  have h1 : fullTrace (fun _ : Fin 1 => r i) 1 = 1 + r i := by
    simp [fullTrace, excTrace]
  have h2 : fullTrace (fun _ : Fin 1 => r i) (2 * 1) = 1 + (r i) ^ 2 := by
    norm_num [fullTrace, excTrace]
  rw [h1, h2]

/-- The finite-spectrum witness agrees with the transfer-matrix witness. -/
theorem matrixDefect_eq_spectrumDefect :
    matrixDefect = spectrumDefect witnessSpectrum 1 := by
  unfold matrixDefect spectrumDefect
  apply Finset.sum_congr rfl
  intro i _
  unfold purityDefect witnessB
  have h1 : tr2 (T2 (witnessR i)) = fullTrace (witnessSpectrum i) 1 := by
    simp [tr2_T2, witnessSpectrum, fullTrace, excTrace]
  have h2 : tr2 ((T2 (witnessR i)) ^ 2) = fullTrace (witnessSpectrum i) (2 * 1) := by
    simp [pow_two, tr2_T2_sq, witnessSpectrum, fullTrace, excTrace]
  rw [h1, h2]

/-- Auxiliary identity `2 log(1+r) - log(1+r^2) = log((1+r)^2/(1+r^2))`. -/
lemma two_log_sub_log_eq_log_div {r : ℝ} (h1 : 0 < 1 + r) (h2 : 0 < 1 + r ^ 2) :
    2 * Real.log (1 + r) - Real.log (1 + r ^ 2) =
      Real.log (((1 + r) ^ 2) / (1 + r ^ 2)) := by
  rw [Real.log_div (pow_ne_zero 2 h1.ne') h2.ne', Real.log_pow]
  ring

/-- Exact rational-log value of the witness defect at `n = 1`. -/
theorem witness_spectrumDefect_value :
    spectrumDefect witnessSpectrum 1 =
      8 * Real.log (9 / 5) + 4 * Real.log (49 / 25) +
        2 * Real.log (225 / 113) + Real.log (961 / 481) := by
  change spectrumDefect (fun i => fun _ : Fin 1 => witnessR i) 1 = _
  rw [spectrumDefect_onePoint_at_one, Fin.sum_univ_four,
    dirWeight_zero, dirWeight_one, dirWeight_two, dirWeight_three,
    witnessR_zero, witnessR_one, witnessR_two, witnessR_three]
  have h0 : 2 * Real.log (1 + (1 / 2 : ℝ)) - Real.log (1 + (1 / 2) ^ 2) =
      Real.log (9 / 5) := by
    rw [two_log_sub_log_eq_log_div (by norm_num) (by norm_num)]
    congr 1
    norm_num
  have h1 : 2 * Real.log (1 + (3 / 4 : ℝ)) - Real.log (1 + (3 / 4) ^ 2) =
      Real.log (49 / 25) := by
    rw [two_log_sub_log_eq_log_div (by norm_num) (by norm_num)]
    congr 1
    norm_num
  have h2 : 2 * Real.log (1 + (7 / 8 : ℝ)) - Real.log (1 + (7 / 8) ^ 2) =
      Real.log (225 / 113) := by
    rw [two_log_sub_log_eq_log_div (by norm_num) (by norm_num)]
    congr 1
    norm_num
  have h3 : 2 * Real.log (1 + (15 / 16 : ℝ)) - Real.log (1 + (15 / 16) ^ 2) =
      Real.log (961 / 481) := by
    rw [two_log_sub_log_eq_log_div (by norm_num) (by norm_num)]
    congr 1
    norm_num
  rw [h0, h1, h2, h3]
  ring

/-- Transfer-matrix witness value. -/
theorem witness_matrixDefect_value :
    matrixDefect =
      8 * Real.log (9 / 5) + 4 * Real.log (49 / 25) +
        2 * Real.log (225 / 113) + Real.log (961 / 481) := by
  rw [matrixDefect_eq_spectrumDefect, witness_spectrumDefect_value]

/-- **Non-vacuous positivity witness**: the explicit four-matrix transfer
model has strictly positive defect `D > 0`. -/
theorem witness_pos : 0 < matrixDefect := by
  rw [witness_matrixDefect_value]
  have h0 : 0 < Real.log (9 / 5 : ℝ) := Real.log_pos (by norm_num)
  have h1 : 0 < Real.log (49 / 25 : ℝ) := Real.log_pos (by norm_num)
  have h2 : 0 < Real.log (225 / 113 : ℝ) := Real.log_pos (by norm_num)
  have h3 : 0 < Real.log (961 / 481 : ℝ) := Real.log_pos (by norm_num)
  linarith

/-- The general strict-positivity theorem also applies to the witness. -/
theorem witness_pos_via_general :
    0 < spectrumDefect witnessSpectrum 1 :=
  spectrumDefect_pos witnessSpectrum
    (fun i _ => witnessR_nonneg i) 1 0 0
    (by norm_num [witnessSpectrum, witnessR])

/-- The weight-sharpened inversion holds for the witness. -/
theorem witness_theta_bound :
    excTrace (witnessSpectrum 0) 1 ≤
      Real.exp (spectrumDefect witnessSpectrum 1 / dirWeight 0) - 1 :=
  excTrace_le_exp_of_spectrumDefect witnessSpectrum
    (fun i _ => witnessR_nonneg i) (fun i _ => witnessR_le_one i) 1 0

/-- The purity lower bound holds for the witness. -/
theorem witness_purity_bound :
    Real.exp (-(spectrumDefect witnessSpectrum 1 / dirWeight 0)) ≤
      tracePurity (witnessSpectrum 0) 1 :=
  tracePurity_ge_exp_neg_of_spectrumDefect witnessSpectrum
    (fun i _ => witnessR_nonneg i) 1 0

/-! ## Explicit four-step telescoping partition-function instance -/

/-- Explicit doubling chain with `z0 = 1` and visible eigenvalues `b_i`:
`z_{i+1} = z_i^2 * exp(-b_i)`. -/
def witnessZ : Fin 5 → ℝ :=
  ![1,
    Real.exp (-witnessB 0),
    Real.exp (-(2 * witnessB 0 + witnessB 1)),
    Real.exp (-(4 * witnessB 0 + 2 * witnessB 1 + witnessB 2)),
    Real.exp (-(8 * witnessB 0 + 4 * witnessB 1 + 2 * witnessB 2 + witnessB 3))]

/-- Concrete four-step telescoping instance:
`16 log z0 - log z4 = matrixDefect` with `z0 = 1`. -/
theorem witness_telescoping :
    16 * Real.log (witnessZ 0) - Real.log (witnessZ 4) = matrixDefect := by
  have hb0 : witnessB 0 = 2 * Real.log (witnessZ 0) - Real.log (witnessZ 1) := by
    simp [witnessZ, Real.log_exp]
  have hb1 : witnessB 1 = 2 * Real.log (witnessZ 1) - Real.log (witnessZ 2) := by
    simp [witnessZ, Real.log_exp]
  have hb2 : witnessB 2 = 2 * Real.log (witnessZ 2) - Real.log (witnessZ 3) := by
    simp [witnessZ, Real.log_exp]
    ring
  have hb3 : witnessB 3 = 2 * Real.log (witnessZ 3) - Real.log (witnessZ 4) := by
    simp [witnessZ, Real.log_exp]
    ring
  have h := telescoping_identity_weighted witnessZ witnessB hb0 hb1 hb2 hb3
  rw [h]
  rfl

end

end YM.W12U
