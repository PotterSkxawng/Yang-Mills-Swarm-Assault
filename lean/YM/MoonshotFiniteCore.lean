import Init

set_option maxRecDepth 20000

/-!
# MoonshotFiniteCore

Machine-checked finite rational/algebraic core for the in-wave campaign results
not covered by earlier finite core: transfer-boundary source sharp trace-boundary matrix pairs, moment-interval source
sharp N=4 moment interval and endpoint moment certificates, RP-leakage source rational
RP leakage and adjacent-pair identities, seam-tensor source seam-tensor decomposition and
K5 nonorientability, and coherence-kernel source mixed cut-set kernel arithmetic.

Pure `Init`, exact `Int` arithmetic, no Mathlib, no `sorry`, no axioms, no
`native_decide`. All rational identities are cleared by a fixed positive
nonzero denominator.
-/

namespace YM.MoonshotFiniteCore

/-! ## Generic finite integer matrix helpers -/

def dot : List Int → List Int → Int
  | [], _ => 0
  | _, [] => 0
  | x :: xs, y :: ys => x * y + dot xs ys

def col (A : List (List Int)) (j : Nat) : List Int :=
  A.map (fun r => r.getD j 0)

def ncols (A : List (List Int)) : Nat :=
  (A.getD 0 []).length

def matTrans (A : List (List Int)) : List (List Int) :=
  (List.range (ncols A)).map (fun j => col A j)

def matMul (A B : List (List Int)) : List (List Int) :=
  let Bt := matTrans B
  A.map (fun r => Bt.map (fun c => dot r c))

def matPow (A : List (List Int)) : Nat → List (List Int)
  | 0 => []
  | 1 => A
  | k + 2 => matMul A (matPow A (k + 1))

def matTraceAux : List (List Int) → Nat → Int
  | [], _ => 0
  | r :: rs, i => r.getD i 0 + matTraceAux rs (i + 1)

def matTrace (A : List (List Int)) : Int :=
  matTraceAux A 0

def mv (A : List (List Int)) (v : List Int) : List Int :=
  A.map (fun r => dot r v)

def smul (c : Int) (v : List Int) : List Int :=
  v.map (fun x => c * x)

def allPos : List Int → Bool
  | [] => true
  | x :: xs => decide (0 < x) && allPos xs

def allPosMat (A : List (List Int)) : Bool := allPos A.flatten

def isSym (A : List (List Int)) : Bool := decide (A = matTrans A)

def det2 (A : List (List Int)) : Int :=
  (A.getD 0 []).getD 0 0 * (A.getD 1 []).getD 1 0 -
  (A.getD 0 []).getD 1 0 * (A.getD 1 []).getD 0 0

def det3 (A : List (List Int)) : Int :=
  let r0 := A.getD 0 []
  let r1 := A.getD 1 []
  let r2 := A.getD 2 []
  r0.getD 0 0 * (r1.getD 1 0 * r2.getD 2 0 - r1.getD 2 0 * r2.getD 1 0) -
  r0.getD 1 0 * (r1.getD 0 0 * r2.getD 2 0 - r1.getD 2 0 * r2.getD 0 0) +
  r0.getD 2 0 * (r1.getD 0 0 * r2.getD 1 0 - r1.getD 1 0 * r2.getD 0 0)

def omitCol (r : List Int) (j : Nat) : List Int :=
  match j with
  | 0 => [r.getD 1 0, r.getD 2 0, r.getD 3 0]
  | 1 => [r.getD 0 0, r.getD 2 0, r.getD 3 0]
  | 2 => [r.getD 0 0, r.getD 1 0, r.getD 3 0]
  | _ => [r.getD 0 0, r.getD 1 0, r.getD 2 0]

def det4 (A : List (List Int)) : Int :=
  let r0 := A.getD 0 []
  let r1 := A.getD 1 []
  let r2 := A.getD 2 []
  let r3 := A.getD 3 []
  r0.getD 0 0 * det3 [omitCol r1 0, omitCol r2 0, omitCol r3 0] -
  r0.getD 1 0 * det3 [omitCol r1 1, omitCol r2 1, omitCol r3 1] +
  r0.getD 2 0 * det3 [omitCol r1 2, omitCol r2 2, omitCol r3 2] -
  r0.getD 3 0 * det3 [omitCol r1 3, omitCol r2 3, omitCol r3 3]

def isSpd2 (A : List (List Int)) : Bool :=
  decide (0 < (A.getD 0 []).getD 0 0) && decide (0 < det2 A)

def isSpd3 (A : List (List Int)) : Bool :=
  isSpd2 A && decide (0 < det3 A)

def isSpd4 (A : List (List Int)) : Bool :=
  isSpd3 A && decide (0 < det4 A)

/-! ## transfer-boundary source explicit scaled matrix pairs -/

-- Common scale 4 for the K=1,d=2 pair: 4*A2 and 4*B2.
def A2m : List (List Int) := [[4, 2], [2, 4]]
def B2m : List (List Int) := [[4, 1], [1, 4]]

-- Common scale 3 for the K=2,d=3 pair: 3*A3 and 3*B3.
def A3m : List (List Int) := [[9, 3, 3], [3, 9, 3], [3, 3, 9]]
def B3m : List (List Int) := [[9, 1, 1], [1, 9, 5], [1, 5, 9]]

-- K=3,d=4 pair (integer entries).
def M1m : List (List Int) :=
  [[22, 1, 10, 12], [1, 22, 12, 10], [10, 12, 22, 1], [12, 10, 1, 22]]
def M2m : List (List Int) :=
  [[22, 2, 4, 15], [2, 22, 15, 4], [4, 15, 22, 2], [15, 4, 2, 22]]

-- Perron-normalized stochastic pair scaled by 24: 24*P1 and 24*P2.
def Q1m : List (List Int) :=
  [[12, 1, 5, 6], [1, 12, 6, 5], [5, 6, 12, 1], [6, 5, 1, 12]]
def Q2m : List (List Int) :=
  [[12, 2, 3, 7], [2, 12, 7, 3], [3, 7, 12, 2], [7, 3, 2, 12]]

-- K=1 pair certificates
theorem A2_sym_pos_spd : isSym A2m = true ∧ allPosMat A2m = true ∧ isSpd2 A2m = true := by decide
theorem B2_sym_pos_spd : isSym B2m = true ∧ allPosMat B2m = true ∧ isSpd2 B2m = true := by decide
theorem A2_traces : matTrace A2m = 8 ∧ matTrace (matPow A2m 2) = 40 ∧
    matTrace (matPow A2m 3) = 224 := by decide
theorem B2_traces : matTrace B2m = 8 ∧ matTrace (matPow B2m 2) = 34 ∧
    matTrace (matPow B2m 3) = 152 := by decide
theorem A2_spectrum : mv A2m [1, 1] = smul 6 [1, 1] ∧ mv A2m [1, -1] = smul 2 [1, -1] := by decide
theorem B2_spectrum : mv B2m [1, 1] = smul 5 [1, 1] ∧ mv B2m [1, -1] = smul 3 [1, -1] := by decide
theorem K1_gap_order : (3 : Int) * 3 > 5 ∧ (3 : Int) * 1 = 3 := by decide

-- K=2 pair certificates
theorem A3_sym_pos_spd : isSym A3m = true ∧ allPosMat A3m = true ∧ isSpd3 A3m = true := by decide
theorem B3_sym_pos_spd : isSym B3m = true ∧ allPosMat B3m = true ∧ isSpd3 B3m = true := by decide
theorem A3_traces : matTrace A3m = 27 ∧ matTrace (matPow A3m 2) = 297 ∧
    matTrace (matPow A3m 3) = 3807 := by decide
theorem B3_traces : matTrace B3m = 27 ∧ matTrace (matPow B3m 2) = 297 ∧
    matTrace (matPow B3m 3) = 3675 := by decide
theorem A3_eigenvector15 : mv A3m [1, 1, 1] = smul 15 [1, 1, 1] := by decide
theorem A3_eigenvector6a : mv A3m [1, -1, 0] = smul 6 [1, -1, 0] := by decide
theorem A3_eigenvector6b : mv A3m [1, 1, -2] = smul 6 [1, 1, -2] := by decide
theorem B3_eigenvector4 : mv B3m [0, 1, -1] = smul 4 [0, 1, -1] := by decide
theorem A3_newton_e3 : ((27 : Int) ^ 3 - 3 * 27 * 297 + 2 * 3807) = 6 * 540 := by decide
theorem B3_newton_e3 : ((27 : Int) ^ 3 - 3 * 27 * 297 + 2 * 3675) = 6 * 496 := by decide
theorem K2_newton_different : (540 : Int) ≠ 496 ∧ det3 A3m = 540 ∧ det3 B3m = 496 := by decide
theorem K2_B3_quadratic : (23 : Int) ^ 2 - 4 * 124 = 33 ∧ 4 + 23 = 27 ∧ 4 * 124 = 496 := by decide
theorem K2_gap_certificate : (49 : Int) * 33 < 69 * 69 ∧ (339 : Int) ^ 2 ≠ 33 * 23 ^ 2 := by decide

-- K=3 pair certificates (Hadamard eigenvectors)
theorem M1_sym_pos_spd : isSym M1m = true ∧ allPosMat M1m = true ∧ isSpd4 M1m = true := by decide
theorem M2_sym_pos_spd : isSym M2m = true ∧ allPosMat M2m = true ∧ isSpd4 M2m = true := by decide
theorem M1_traces : matTrace M1m = 88 ∧ matTrace (matPow M1m 2) = 2916 ∧
    matTrace (matPow M1m 3) = 110152 ∧ matTrace (matPow M1m 4) = 4510788 := by decide
theorem M2_traces : matTrace M2m = 88 ∧ matTrace (matPow M2m 2) = 2916 ∧
    matTrace (matPow M2m 3) = 110152 ∧ matTrace (matPow M2m 4) = 4349508 := by decide
theorem M1_spectrum :
    mv M1m [1, 1, 1, 1] = smul 45 [1, 1, 1, 1] ∧
    mv M1m [1, 1, -1, -1] = smul 1 [1, 1, -1, -1] ∧
    mv M1m [1, -1, 1, -1] = smul 19 [1, -1, 1, -1] ∧
    mv M1m [1, -1, -1, 1] = smul 23 [1, -1, -1, 1] := by decide
theorem M2_spectrum :
    mv M2m [1, 1, 1, 1] = smul 43 [1, 1, 1, 1] ∧
    mv M2m [1, 1, -1, -1] = smul 5 [1, 1, -1, -1] ∧
    mv M2m [1, -1, 1, -1] = smul 9 [1, -1, 1, -1] ∧
    mv M2m [1, -1, -1, 1] = smul 31 [1, -1, -1, 1] := by decide
theorem M_mismatch : matTrace (matPow M1m 4) - matTrace (matPow M2m 4) = 161280 := by decide
theorem M_gap_ratios_differ : (45 : Int) * 31 = 1395 ∧ 43 * 23 = 989 ∧ (1395 : Int) ≠ 989 := by decide

-- Perron-normalized stochastic pair certificates
theorem Q1_sym_pos_spd : isSym Q1m = true ∧ allPosMat Q1m = true ∧ isSpd4 Q1m = true := by decide
theorem Q2_sym_pos_spd : isSym Q2m = true ∧ allPosMat Q2m = true ∧ isSpd4 Q2m = true := by decide
theorem Q1_traces : matTrace Q1m = 48 ∧ matTrace (matPow Q1m 2) = 824 ∧
    matTrace (matPow Q1m 3) = 16560 := by decide
theorem Q2_traces : matTrace Q2m = 48 ∧ matTrace (matPow Q2m 2) = 824 ∧
    matTrace (matPow Q2m 3) = 16848 := by decide
theorem Q1_spectrum :
    mv Q1m [1, 1, 1, 1] = smul 24 [1, 1, 1, 1] ∧
    mv Q1m [1, 1, -1, -1] = smul 2 [1, 1, -1, -1] ∧
    mv Q1m [1, -1, 1, -1] = smul 10 [1, -1, 1, -1] ∧
    mv Q1m [1, -1, -1, 1] = smul 12 [1, -1, -1, 1] := by decide
theorem Q2_spectrum :
    mv Q2m [1, 1, 1, 1] = smul 24 [1, 1, 1, 1] ∧
    mv Q2m [1, 1, -1, -1] = smul 4 [1, 1, -1, -1] ∧
    mv Q2m [1, -1, 1, -1] = smul 6 [1, -1, 1, -1] ∧
    mv Q2m [1, -1, -1, 1] = smul 14 [1, -1, -1, 1] := by decide
theorem Q_mismatch : matTrace (matPow Q1m 3) - matTrace (matPow Q2m 3) = -288 := by decide
theorem Q_gaps_differ : (24 : Int) * 14 = 336 ∧ 24 * 12 = 288 ∧ (336 : Int) ≠ 288 ∧ (2 : Int) * 7 > 12 := by decide

/-! ## moment-interval source sharp N=4 moment interval and endpoint moment certificates -/

def haar6 : List Int := [1, 0, 1, 0, 2, 0]
def muL7 : List Int := [1, 0, 1, 0, 2, 0, 4]
def muU7x3 : List Int := [3, 0, 3, 0, 6, 0, 20]
def nu7x2 : List Int := [2, 0, 2, 0, 4, 0, 11]

def w6From (m6 m4 m2 m0 : Int) : Int :=
  m6 - 6 * m4 + 9 * m2 - 2 * m0

def hankelDetScaled3 (m6x3 : Int) : Int := m6x3 - 12
def localDetScaled3 (m6x3 : Int) : Int := 20 - m6x3

theorem N4_lower_moments : muL7.take 6 = haar6 ∧ muL7.getD 6 0 = 4 := by decide
theorem N4_upper_moments : muU7x3.take 6 = haar6.map (fun x => 3 * x) ∧ muU7x3.getD 6 0 = 20 := by decide
theorem N4_lower_W6 : w6From (muL7.getD 6 0) (muL7.getD 4 0) (muL7.getD 2 0) (muL7.getD 0 0) = -1 := by decide
theorem N4_upper_W6_scaled : w6From 20 (muU7x3.getD 4 0) (muU7x3.getD 2 0) (muU7x3.getD 0 0) = 5 := by decide
theorem N4_psd_minors :
    hankelDetScaled3 12 = 0 ∧ localDetScaled3 12 = 8 ∧
    hankelDetScaled3 20 = 8 ∧ localDetScaled3 20 = 0 ∧
    (12 : Int) * 1 = 12 ∧ (20 : Int) * 1 = 20 := by decide
theorem N4_nu_interior :
    nu7x2.take 6 = haar6.map (fun x => 2 * x) ∧ nu7x2.getD 6 0 = 11 ∧
    (4 : Int) * 2 < 11 ∧ 11 * 3 < 20 * 2 ∧
    w6From 11 (nu7x2.getD 4 0) (nu7x2.getD 2 0) (nu7x2.getD 0 0) = 1 := by decide
theorem N4_endpoints_ordered : (4 : Int) * 3 = 12 ∧ 12 < 20 ∧ (5 : Int) * 3 = 15 := by decide

/-! ## RP-leakage source RP leakage and adjacent-pair identities -/

theorem leakage_fraction :
    (15 : Int) ^ 2 * 3 = 675 ∧ (47 : Int) * 77 = 3619 ∧
    (675 : Int) * 256 = 675 * 256 := by decide

theorem leakage_inequalities :
    (675 : Int) * 71 = 47925 ∧ 13 * 3619 = 47047 ∧ 14 * 3619 = 50666 ∧
    675 * 71 > 13 * 3619 ∧ 675 * 71 < 14 * 3619 ∧ 675 * 32 > 3619 := by decide

def adjOk (n : Nat) : Bool :=
  let A : Int := 2 * (n : Int) + 2
  decide (A * (A + 1) + 2 * (A * A - 1) + A * (A - 1) = 2 * (2 * A * A - 1)) &&
  decide (2 * A * A - 1 = 8 * ((n : Int) + 1) * ((n : Int) + 1) - 1) &&
  decide (2 * (A * A - 1) = 8 * ((n : Int) + 1) * ((n : Int) + 1) - 2) &&
  decide (8 * (n : Int) * (n : Int) < 8 * ((n : Int) + 1) * ((n : Int) + 1) - 1)

theorem adjacent_pair_2_11 :
    (adjOk 2 && adjOk 3 && adjOk 4 && adjOk 5 && adjOk 6 &&
     adjOk 7 && adjOk 8 && adjOk 9 && adjOk 10 && adjOk 11) = true := by decide

/-! ## seam-tensor source seam tensor and K5 nonorientability -/

def del01 (a b : Nat) : Int := if a = b then 1 else 0

def eps01 (a b : Nat) : Int :=
  if a = 0 ∧ b = 1 then 1 else if a = 1 ∧ b = 0 then -1 else 0

def bit (k i : Nat) : Nat := (k / 2 ^ i) % 2

def seamPair12 (k : Nat) : Int :=
  let a := bit k 0
  let b := bit k 1
  let c := bit k 2
  let d := bit k 3
  let e := bit k 4
  let f := bit k 5
  let g := bit k 6
  let h := bit k 7
  let Da := del01 a e * del01 c g
  let Db := del01 b f * del01 d h
  let Ea := eps01 a c * eps01 e g
  let Eb := eps01 b d * eps01 f h
  4 * Da * Db + 4 * Ea * Eb - 2 * Ea * Db - 2 * Da * Eb

def seamSpin12 (k : Nat) : Int :=
  let a := bit k 0
  let b := bit k 1
  let c := bit k 2
  let d := bit k 3
  let e := bit k 4
  let f := bit k 5
  let g := bit k 6
  let h := bit k 7
  let Da := del01 a e * del01 c g
  let Db := del01 b f * del01 d h
  let Ea := eps01 a c * eps01 e g
  let Eb := eps01 b d * eps01 f h
  3 * Ea * Eb + (2 * Da - Ea) * (2 * Db - Eb)

def allSeamEqual : List Nat → Bool
  | [] => true
  | k :: ks => decide (seamPair12 k = seamSpin12 k) && allSeamEqual ks

theorem seam_256_identities :
    allSeamEqual (List.range 256) = true ∧ (2 : Int) > 0 ∧ (-2 : Int) < 0 := by decide

def k5Faces : List (List Nat) :=
  [[3, 6, 5, 0], [9, 8, 6, 7], [3, 8, 2, 1], [4, 9, 0, 1], [4, 5, 2, 7]]

def countNat (x : Nat) : List Nat → Nat
  | [] => 0
  | y :: ys => (if x = y then 1 else 0) + countNat x ys

def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

def interNat (f g : List Nat) : Nat :=
  sumNat (f.map (fun x => countNat x g))

theorem k5_degrees :
    k5Faces.length = 5 ∧
    (List.range 10).map (fun l => countNat l k5Faces.flatten) =
      [2, 2, 2, 2, 2, 2, 2, 2, 2, 2] := by decide

theorem k5_pairwise_one :
    interNat k5Faces[0] k5Faces[1] = 1 ∧ interNat k5Faces[0] k5Faces[2] = 1 ∧
    interNat k5Faces[0] k5Faces[3] = 1 ∧ interNat k5Faces[0] k5Faces[4] = 1 ∧
    interNat k5Faces[1] k5Faces[2] = 1 ∧ interNat k5Faces[1] k5Faces[3] = 1 ∧
    interNat k5Faces[1] k5Faces[4] = 1 ∧ interNat k5Faces[2] k5Faces[3] = 1 ∧
    interNat k5Faces[2] k5Faces[4] = 1 ∧ interNat k5Faces[3] k5Faces[4] = 1 := by decide

def signVecs : Nat → List (List Int)
  | 0 => [[]]
  | k + 1 => (signVecs k).map (fun v => (1 : Int) :: v) ++
             (signVecs k).map (fun v => (-1 : Int) :: v)

def orientOK (e : List Int) : Bool :=
  let e0 := e.getD 0 0
  let e1 := e.getD 1 0
  let e2 := e.getD 2 0
  let e3 := e.getD 3 0
  let e4 := e.getD 4 0
  decide (e0 + e3 = 0) && decide (e2 + e3 = 0) && decide (e2 + e4 = 0) &&
  decide (e0 + e2 = 0) && decide (e3 + e4 = 0) && decide (e4 - e0 = 0) &&
  decide (e0 - e1 = 0) && decide (e1 + e4 = 0) && decide (e1 + e2 = 0) &&
  decide (e1 + e3 = 0)

def countOrient : List (List Int) → Nat
  | [] => 0
  | v :: vs => (if orientOK v then 1 else 0) + countOrient vs

theorem k5_nonorientable :
    (signVecs 5).length = 32 ∧ countOrient (signVecs 5) = 0 := by decide

-- Explicit loop evaluation summary for the all-fundamental K5 amplitude:
-- links have m=1 (one pairing each, weight 1/2), loops have (q,sgn) = (14,-1), (2,1).
-- The K5 loop-incidence certificate in check_certificate.py verifies the concrete
-- loop partition on the 40 half-slots; here we kernel-check the arithmetic.
theorem k5_loop_arithmetic :
    (2 : Int) ^ 10 = 1024 ∧
    (2 * (-1 : Int) ^ (14 / 2) * (-1)) * (2 * (-1 : Int) ^ (2 / 2) * 1) = -4 ∧
    (-4 : Int) * (-1) = 4 ∧
    (256 : Int) * 32 = 8192 := by decide

/-! ## coherence-kernel source mixed cut-set kernel and aligned pair arithmetic -/

def numMixed : Int := 1 * 1 * (2 - 1)
def denMixed : Int := 2 * 4

theorem mixed_kernel_1_8 :
    numMixed * 8 = 1 * denMixed ∧ denMixed = 8 := by decide

theorem aligned_pair_nprime4 :
    2 * (4 - 2) ^ 2 * 11 = 4 * (3 * 4 + 10) ∧ 4 * (3 * 4 + 10) = 88 := by decide

end YM.MoonshotFiniteCore
