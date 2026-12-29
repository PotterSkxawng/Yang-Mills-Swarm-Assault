import Init

/-!
# Synthesis rational/finite-algebraic core

Self-contained Lean 4 module (`import Init` only, no Mathlib) for the synthesis
certificate. It collects exact closed rational, finite-arithmetic and
exhaustive finite-list facts behind the public integration cards, with explicit
scope: none of these is an actual 4D SU(2) Wilson theorem. All are exact
rational/algebraic or finite-model identities; actual-Wilson targets remain
OPEN.
-/

/-!
# synthesis synthesis rational/finite-algebraic core

Self-contained Lean 4 module (`import Init` only, no Mathlib) for the synthesis
final-synthesis lane. It collects exact closed rational, finite-arithmetic and
exhaustive finite-list facts used by the wave public integration cards, with
explicit scope: none of these is an actual 4D SU(2) Wilson theorem. All are
`PROVED` rational/algebraic or finite-model identities; actual-Wilson targets
remain `OPEN`.
-/

namespace YM.SynthesisCore

/-! ## 1. Synthesis contract arithmetic -/

/-- The six verdict labels fixed by the wave operating standard. -/
inductive VerdictLabel where
  | proved
  | provedConditional
  | proofSketchWithGaps
  | numerical
  | counterexample
  | open
  deriving DecidableEq, Repr

def verdictContract : List VerdictLabel :=
  [VerdictLabel.proved, VerdictLabel.provedConditional,
   VerdictLabel.proofSketchWithGaps, VerdictLabel.numerical,
   VerdictLabel.counterexample, VerdictLabel.open]

theorem verdictContract_length : verdictContract.length = 6 := by decide

/-- The twenty-four wave campaign labels C01..synthesis. -/
def w40Campaigns : List String :=
  ["C01", "C02", "C03", "C04", "C05", "C06", "C07", "C08",
   "C09", "C10", "C11", "C12", "C13", "C14", "C15", "C16",
   "C17", "C18", "C19", "C20", "C21", "C22", "C23", "synthesis"]

theorem w40Campaigns_length : w40Campaigns.length = 24 := by decide

def w40LedgerRows : Nat := 24 * 8
theorem w40_ledger_rows_eq : w40LedgerRows = 192 := by decide

def w39GlobalRows : Nat := 20
def w40GlobalRows : Nat := 24
theorem w40_global_more_than_w39 : w39GlobalRows + 4 = w40GlobalRows := by decide

/-! ## 2. finite-horizon optimizer finite-horizon n^{-2} SDPI optimizer rational values -/

def gammaStep (c : Rat) : Rat := (1 + c) / (1 - c)
def gamma2 (c : Rat) : Rat := gammaStep c * gammaStep (c / 4)
def gamma3 (c : Rat) : Rat := gamma2 c * gammaStep (c / 16)

def phi1B (c : Rat) : Rat := 1 / (2 * gammaStep c)
def phi2B (c : Rat) : Rat := 1 / (2 * gamma2 c)
def phi3B (c : Rat) : Rat := 1 / (2 * gamma3 c)

theorem w40_124_phi1_bench : phi1B (1 / 4) = 3 / 10 := by
  unfold phi1B gammaStep; grind

theorem w40_124_phi2_bench : phi2B (1 / 4) = 9 / 34 := by
  unfold phi2B gamma2 gammaStep; grind

theorem w40_124_phi3_bench : phi3B (1 / 4) = 567 / 2210 := by
  unfold phi3B gamma3 gamma2 gammaStep; grind

theorem w40_124_phi1_cal_n2 : phi1B (1 / 64) = 63 / 130 := by
  unfold phi1B gammaStep; grind

theorem w40_124_phi2_cal_n2 : phi2B (1 / 64) = 3213 / 6682 := by
  unfold phi2B gamma2 gammaStep; grind

theorem w40_124_phi1_cal_n4 : phi1B (1 / 256) = 255 / 514 := by
  unfold phi1B gammaStep; grind

theorem w40_124_phi2_cal_n4 : phi2B (1 / 256) = 52173 / 105370 := by
  unfold phi2B gamma2 gammaStep; grind

/-- Finite-horizon boundary rate at general horizon-two parameter `m > 0`. -/
def gamma2m (c m : Rat) : Rat :=
  ((m + c) / (m * (1 - c))) * ((m + c / 4) / (m * (1 - c / 4)))

def phi2m (c m : Rat) : Rat := (1 / (1 + m)) / gamma2m c m

theorem w40_124_phi2_boundary_ce : phi2B (11 / 20) = 621 / 5642 := by
  unfold phi2B gamma2 gammaStep; grind

/-- The exact rational comparison `Phi_2(1.032) < Phi_2(1)` at `K_1=11/5`. -/
theorem w40_124_phi2_1032_lt :
    phi2m (11 / 20) (1032 / 1000) < phi2B (11 / 20) := by
  unfold phi2m gamma2m phi2B gamma2 gammaStep; grind

/-! ## 3. residual compensation residual logic, compensation and pinned quadratic -/

/-- Exact one-plaquette `m^2=1` SU(2) Wilson coefficient `c_2(tau)`. -/
def c2 (t : Rat) : Rat :=
  (1507 : Rat) / 6144 - ((167 : Rat) / 384) * t + ((1 : Rat) / 8) * t ^ 2

theorem w40_208_c2_quarter : c2 (1 / 4) = 887 / 6144 := by
  unfold c2; grind

theorem w40_208_c2_one : c2 1 = -397 / 6144 := by
  unfold c2; grind

theorem w40_208_c2_seven_halves : c2 (7 / 2) = 521 / 2048 := by
  unfold c2; grind

theorem w40_208_c2_vertex_value : c2 (167 / 96) = -9805 / 73728 := by
  unfold c2; grind

/-- Completed-square identity showing `tau_v=167/96` is the unique minimizer. -/
theorem w40_208_c2_completed_square (t : Rat) :
    c2 t = ((1 : Rat) / 8) * (t - 167 / 96) ^ 2 - 9805 / 73728 := by
  unfold c2; grind

theorem w40_208_pinned_straddle_1 : (887 : Rat) / 6144 < 149 / 1000 := by grind
theorem w40_208_pinned_straddle_2 : (149 : Rat) / 1000 < 3 / 20 := by grind
theorem w40_208_pinned_straddle_3 : (3 : Rat) / 20 < 521 / 2048 := by grind

/-- Affine compensation model: fixed point `R_* = 1/25`, feedback `ell R_* = 1/40`. -/
def rStarAffine : Rat := ((1 : Rat) / 50) / (1 - 1 / 2)

theorem w40_208_affine_rstar : rStarAffine = 1 / 25 := by
  unfold rStarAffine; grind

theorem w40_208_affine_feedback : ((5 : Rat) / 8) * rStarAffine = 1 / 40 := by
  unfold rStarAffine; grind

/-- Explicit 2x2 matrix algebra for the pinned Gaussian-determinant cascade. -/
structure Mat2 where
  m00 : Rat
  m01 : Rat
  m10 : Rat
  m11 : Rat
  deriving DecidableEq, Repr

def Mat2.mul (A B : Mat2) : Mat2 :=
  { m00 := A.m00 * B.m00 + A.m01 * B.m10
    m01 := A.m00 * B.m01 + A.m01 * B.m11
    m10 := A.m10 * B.m00 + A.m11 * B.m10
    m11 := A.m10 * B.m01 + A.m11 * B.m11 }

def mat2Id : Mat2 := { m00 := 1, m01 := 0, m10 := 0, m11 := 1 }

def Fmat : Mat2 := { m00 := 1 / 2, m01 := 1 / 8, m10 := 1 / 8, m11 := 1 / 4 }
def IFmat : Mat2 := { m00 := 1 / 2, m01 := -1 / 8, m10 := -1 / 8, m11 := 3 / 4 }
def IFmatInv : Mat2 := { m00 := 48 / 23, m01 := 8 / 23, m10 := 8 / 23, m11 := 32 / 23 }

def Kmat : Mat2 := { m00 := 2, m01 := 1 / 2, m10 := 1 / 2, m11 := 3 }
def KmatInv : Mat2 := { m00 := 12 / 23, m01 := -2 / 23, m10 := -2 / 23, m11 := 8 / 23 }

def ell (A : Mat2) : Rat := (A.m00 + A.m11) / 2

theorem w40_208_IFmat_inv_left : IFmat.mul IFmatInv = mat2Id := by
  simp [Mat2.mul, IFmat, IFmatInv, mat2Id]; grind
theorem w40_208_IFmat_inv_right : IFmatInv.mul IFmat = mat2Id := by
  simp [Mat2.mul, IFmat, IFmatInv, mat2Id]; grind
theorem w40_208_Kmat_inv_left : Kmat.mul KmatInv = mat2Id := by
  simp [Mat2.mul, Kmat, KmatInv, mat2Id]; grind
theorem w40_208_Kmat_inv_right : KmatInv.mul Kmat = mat2Id := by
  simp [Mat2.mul, Kmat, KmatInv, mat2Id]; grind
theorem w40_208_ell_IF_inv : ell (KmatInv.mul IFmatInv) = 400 / 529 := by
  simp [ell, Mat2.mul, KmatInv, IFmatInv]; grind

/-! ## 4. weighted coherence weighted product-law coherence constants -/

def KW (mu : Rat) : Rat := 8 * mu * (1 - mu)

theorem w40_083_kw_half : KW (1 / 2) = 2 := by unfold KW; grind
theorem w40_083_kw_quarter : KW (1 / 4) = 3 / 2 := by unfold KW; grind
theorem w40_083_kw_tenth : KW (1 / 10) = 18 / 25 := by unfold KW; grind
theorem w40_083_kw_two_ninths : KW (2 / 9) = 112 / 81 := by unfold KW; grind
theorem w40_083_kw_fifth : KW (1 / 5) = 32 / 25 := by unfold KW; grind

/-- Four-star erratum: the old diagonal-only numerator exceeds the full
cross-`A` numerator by `n'^3/4 = 16` at `n' = 4`. -/
theorem w40_083_four_star_numeral_gap :
    (1048591 : Rat) / 256 - 1044495 / 256 = 16 := by grind

/-! ## 5. weight-6 multiplicity weight-6 multiplicity and kernel arithmetic -/

theorem w40_279_dim_big : 20 + 360 + 400 = (780 : Nat) := by decide
theorem w40_279_dim_bos : 20 + 360 + 210 = (590 : Nat) := by decide
theorem w40_279_dim_actual : 20 + 270 + 210 = (500 : Nat) := by decide
theorem w40_279_kernel_total : 780 - 500 = (280 : Nat) := by decide
theorem w40_279_kernel_split : 90 + 190 = (280 : Nat) := by decide
theorem w40_279_bianchi_module : 6 * 15 = (90 : Nat) := by decide
theorem w40_279_multiplicity_gap : 1373 - 889 = (484 : Nat) := by decide
theorem w40_279_gap_159 : 1048 - 889 = (159 : Nat) := by decide
theorem w40_279_gap_325 : 1373 - 1048 = (325 : Nat) := by decide
theorem w40_279_gap_sum : 159 + 325 = (484 : Nat) := by decide
theorem w40_279_bianchi_159 : 632 - 473 = (159 : Nat) := by decide
theorem w40_279_lambda2_325 : 705 - 380 = (325 : Nat) := by decide
theorem w40_279_ambient_decomp : 36 + 632 + 705 = (1373 : Nat) := by decide
theorem w40_279_bos_decomp : 36 + 632 + 380 = (1048 : Nat) := by decide
theorem w40_279_actual_decomp : 36 + 473 + 380 = (889 : Nat) := by decide

/-! ## 6. principal-box constants / C01 rational consumer constants -/

def cStar : Rat := 1 / 8192

theorem w40_037_two_pow_13 : (2 : Nat) ^ 13 = 8192 := by decide
theorem w40_037_cstar_lt_smith : cStar < (2 : Rat) / 137 := by unfold cStar; grind
theorem w40_037_CstarDstar_eq :
    ((1708 : Rat) / 25) * ((2 : Rat) / 137) = 3416 / 3425 := by grind
theorem w40_037_CstarDstar_lt_one : (3416 : Rat) / 3425 < 1 := by grind
theorem w40_037_pinning8_lt_cstar : ((32 : Rat) / 63) ^ 8 / 64 < cStar := by
  unfold cStar; grind
theorem w40_037_pinning15_lt_cstar : ((32 : Rat) / 63) ^ 15 / 64 < cStar := by
  unfold cStar; grind
theorem w40_037_q16_form : ((32 : Rat) / 63) ^ 8 / 64 = (2 ^ 34 : Rat) / (63 : Rat) ^ 8 := by
  grind

end YM.SynthesisCore

#print axioms YM.SynthesisCore.verdictContract_length
#print axioms YM.SynthesisCore.w40Campaigns_length
#print axioms YM.SynthesisCore.w40_ledger_rows_eq
#print axioms YM.SynthesisCore.w40_global_more_than_w39
#print axioms YM.SynthesisCore.w40_124_phi1_bench
#print axioms YM.SynthesisCore.w40_124_phi2_bench
#print axioms YM.SynthesisCore.w40_124_phi3_bench
#print axioms YM.SynthesisCore.w40_124_phi1_cal_n2
#print axioms YM.SynthesisCore.w40_124_phi2_cal_n2
#print axioms YM.SynthesisCore.w40_124_phi1_cal_n4
#print axioms YM.SynthesisCore.w40_124_phi2_cal_n4
#print axioms YM.SynthesisCore.w40_124_phi2_boundary_ce
#print axioms YM.SynthesisCore.w40_124_phi2_1032_lt
#print axioms YM.SynthesisCore.w40_208_c2_quarter
#print axioms YM.SynthesisCore.w40_208_c2_one
#print axioms YM.SynthesisCore.w40_208_c2_seven_halves
#print axioms YM.SynthesisCore.w40_208_c2_vertex_value
#print axioms YM.SynthesisCore.w40_208_c2_completed_square
#print axioms YM.SynthesisCore.w40_208_pinned_straddle_1
#print axioms YM.SynthesisCore.w40_208_pinned_straddle_2
#print axioms YM.SynthesisCore.w40_208_pinned_straddle_3
#print axioms YM.SynthesisCore.w40_208_affine_rstar
#print axioms YM.SynthesisCore.w40_208_affine_feedback
#print axioms YM.SynthesisCore.w40_208_IFmat_inv_left
#print axioms YM.SynthesisCore.w40_208_IFmat_inv_right
#print axioms YM.SynthesisCore.w40_208_Kmat_inv_left
#print axioms YM.SynthesisCore.w40_208_Kmat_inv_right
#print axioms YM.SynthesisCore.w40_208_ell_IF_inv
#print axioms YM.SynthesisCore.w40_083_kw_half
#print axioms YM.SynthesisCore.w40_083_kw_quarter
#print axioms YM.SynthesisCore.w40_083_kw_tenth
#print axioms YM.SynthesisCore.w40_083_kw_two_ninths
#print axioms YM.SynthesisCore.w40_083_kw_fifth
#print axioms YM.SynthesisCore.w40_083_four_star_numeral_gap
#print axioms YM.SynthesisCore.w40_279_dim_big
#print axioms YM.SynthesisCore.w40_279_dim_bos
#print axioms YM.SynthesisCore.w40_279_dim_actual
#print axioms YM.SynthesisCore.w40_279_kernel_total
#print axioms YM.SynthesisCore.w40_279_kernel_split
#print axioms YM.SynthesisCore.w40_279_bianchi_module
#print axioms YM.SynthesisCore.w40_279_multiplicity_gap
#print axioms YM.SynthesisCore.w40_279_gap_159
#print axioms YM.SynthesisCore.w40_279_gap_325
#print axioms YM.SynthesisCore.w40_279_gap_sum
#print axioms YM.SynthesisCore.w40_279_bianchi_159
#print axioms YM.SynthesisCore.w40_279_lambda2_325
#print axioms YM.SynthesisCore.w40_279_ambient_decomp
#print axioms YM.SynthesisCore.w40_279_bos_decomp
#print axioms YM.SynthesisCore.w40_279_actual_decomp
#print axioms YM.SynthesisCore.w40_037_two_pow_13
#print axioms YM.SynthesisCore.w40_037_cstar_lt_smith
#print axioms YM.SynthesisCore.w40_037_CstarDstar_eq
#print axioms YM.SynthesisCore.w40_037_CstarDstar_lt_one
#print axioms YM.SynthesisCore.w40_037_pinning8_lt_cstar
#print axioms YM.SynthesisCore.w40_037_pinning15_lt_cstar
#print axioms YM.SynthesisCore.w40_037_q16_form
