/-
  FrameSourceCore.lean - earlier report / Campaign C06-L7 machine-checked finite/rational core for SD_FRAME.

  Fresh, self-contained Lean 4 core file (import Init only; no Mathlib, no sorry,
  no admit, no axiom declaration, no native_decide).  Scope is exact finite /
  rational algebra, finite enumerations, and exact integer inequalities only.

  It does NOT prove or refute Smith's analytic source condition (SD) for
  actual 4D SU(2) Wilson; the G53-06 actual-Wilson leaf remains OPEN.
-/

import Init

set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option exponentiation.threshold 4096
set_option maxRecDepth 1000000
set_option maxHeartbeats 4000000

namespace FrameSourceCore

/-! ## 1. Statement-locked 11-leaf consumer DAG (B_ex^SL) -/

inductive Node where
  | B5_READING | B6_READING | SMITH_4_5 | SMITH_5_11 | R47 | E_HYP | I2_STRESS
  | SD_FRAME | WARD_FRAME | AN_FRAME | SHARP_TIME
  | BAL_FULL | OS_BASE | E1_SCALAR | E1_FRAME | WIGHTMAN_ALL
  | EXIST_AXIOMATIC_SU2 | GAP_TARGET | CLAY_SU2
  deriving DecidableEq, Repr

def leafBit : Node → Nat
  | .B5_READING => 0
  | .B6_READING => 1
  | .SMITH_4_5 => 2
  | .SMITH_5_11 => 3
  | .R47 => 4
  | .E_HYP => 5
  | .I2_STRESS => 6
  | .SD_FRAME => 7
  | .WARD_FRAME => 8
  | .AN_FRAME => 9
  | .SHARP_TIME => 10
  | _ => 99

def rank : Node → Nat
  | .BAL_FULL => 1
  | .OS_BASE => 2
  | .E1_SCALAR => 3
  | .E1_FRAME => 4
  | .WIGHTMAN_ALL => 5
  | .EXIST_AXIOMATIC_SU2 => 6
  | .GAP_TARGET => 1
  | .CLAY_SU2 => 7
  | _ => 0

structure Rule where
  inputs : List Node
  out : Node
  deriving DecidableEq, Repr

/-- The statement-locked earlier report 11-leaf B_ex^SL rules. -/
def rules : List Rule :=
  [ ⟨[.B5_READING, .B6_READING, .SMITH_4_5, .SMITH_5_11], .BAL_FULL⟩,
    ⟨[.BAL_FULL, .R47], .OS_BASE⟩,
    ⟨[.OS_BASE, .E_HYP, .I2_STRESS], .E1_SCALAR⟩,
    ⟨[.E1_SCALAR, .SD_FRAME, .WARD_FRAME, .AN_FRAME], .E1_FRAME⟩,
    ⟨[.E1_FRAME, .SHARP_TIME], .WIGHTMAN_ALL⟩,
    ⟨[.WIGHTMAN_ALL], .EXIST_AXIOMATIC_SU2⟩,
    ⟨[.E_HYP], .GAP_TARGET⟩,
    ⟨[.EXIST_AXIOMATIC_SU2, .GAP_TARGET], .CLAY_SU2⟩ ]

def maskClosed (m : Nat) : Node → Bool :=
  fun n => ((m >>> leafBit n) &&& 1) == 1

def init (closed : Node → Bool) (n : Node) : Bool := closed n

def step (closed : Node → Bool) (f : Node → Bool) (n : Node) : Bool :=
  init closed n || rules.any (fun r => decide (r.out = n) && r.inputs.all f)

def iter (closed : Node → Bool) : Nat → (Node → Bool)
  | 0 => init closed
  | k + 1 => step closed (iter closed k)

def derives (m : Nat) (n : Node) : Bool := iter (maskClosed m) 8 n

/-- Every rule strictly increases rank, hence the 8-step closure is the fixed point. -/
theorem dag_rank_acyclic :
    rules.all (fun r => r.inputs.all (fun i => decide (rank i < rank r.out))) = true := by
  decide

/-- Full 11-leaf statement-locked bundle B_ex^SL derives CLAY_SU2. -/
theorem dag_full_derives_clay : derives 2047 .CLAY_SU2 = true := by decide

/-- Exhaustive 2^11 = 2048 subset enumeration: the ONLY subset of the 11 leaves
    that derives CLAY_SU2 is the full set 2047.  This certifies both sufficiency
    and inclusion-minimality (every one of the 11 leaves is load-bearing). -/
theorem dag_unique_clay_bundle_all_subsets :
    (List.range 2048).filter (fun m => derives m .CLAY_SU2) = [2047] := by decide

/-- All 11 single-leaf deletions fail to derive CLAY_SU2. -/
theorem dag_all_eleven_singleton_cuts :
    (List.range 11).all (fun k => !(derives (2047 ^^^ (1 <<< k)) .CLAY_SU2)) = true := by
  decide

/-- SD_FRAME (bit 7) is a singleton cut for every downstream target. -/
theorem dag_sd_frame_singleton_cut :
    derives (2047 ^^^ (1 <<< 7)) .SD_FRAME = false ∧
    derives (2047 ^^^ (1 <<< 7)) .E1_FRAME = false ∧
    derives (2047 ^^^ (1 <<< 7)) .WIGHTMAN_ALL = false ∧
    derives (2047 ^^^ (1 <<< 7)) .EXIST_AXIOMATIC_SU2 = false ∧
    derives (2047 ^^^ (1 <<< 7)) .CLAY_SU2 = false := by decide

/-- SD_FRAME is not derived by any rule (it is a primitive input leaf). -/
theorem dag_no_rule_concludes_sd_frame :
    rules.all (fun r => decide (r.out ≠ .SD_FRAME)) = true := by decide

/-- Without SD_FRAME (all other ten leaves present) the scalar and gap targets
    still derive; SD_FRAME is not an ancestor of E1_SCALAR or GAP_TARGET. -/
theorem dag_sd_not_needed_for_scalar_or_gap :
    derives (2047 ^^^ (1 <<< 7)) .E1_SCALAR = true ∧
    derives (2047 ^^^ (1 <<< 7)) .GAP_TARGET = true := by decide

/-- Without SD_FRAME the scalar targets remain, but the frame targets are blocked. -/
theorem dag_scalar_gap_yes_frame_no :
    derives (2047 ^^^ (1 <<< 7)) .E1_SCALAR = true ∧
    derives (2047 ^^^ (1 <<< 7)) .GAP_TARGET = true ∧
    derives (2047 ^^^ (1 <<< 7)) .E1_FRAME = false ∧
    derives (2047 ^^^ (1 <<< 7)) .WIGHTMAN_ALL = false := by decide

/-! ## 2. Source-scope quantifier abstraction of Smith (SD) (earlier report) -/

structure Sig where
  s : Nat
  j : Nat
  w : Nat
  d : Nat
  sep : Nat
  deriving DecidableEq, Repr

def sigUniverse : List Sig :=
  (List.range 2).flatMap fun s =>
    (List.range 4).flatMap fun j =>
      (List.range 2).flatMap fun w =>
        (List.range 2).flatMap fun d =>
          (List.range 3).map fun sep => ⟨s, j, w, d, sep⟩

/-- sep codes: 0 = SEP (general separated), 1 = REFL (hyperplane reflected), 2 = NON. -/
def verifiedSig (x : Sig) : Bool :=
  let n := x.j + x.w + x.d
  if n == 0 then true
  else if n == 1 && (x.sep == 0 || x.sep == 1) then true
  else if x.j == 2 && x.w == 0 && x.d == 0 && x.sep == 1 then true
  else false

def twoFrameScalar (x : Sig) : Bool :=
  x.j == 2 && x.w == 0 && x.d == 0

theorem sig_universe_card : sigUniverse.length = 96 := by decide

theorem sig_verified_card : (sigUniverse.filter verifiedSig).length = 20 := by decide

theorem sig_two_frame_card : (sigUniverse.filter twoFrameScalar).length = 6 := by decide

theorem sig_two_frame_verified_card :
    (sigUniverse.filter (fun x => twoFrameScalar x && verifiedSig x)).length = 2 := by
  decide

/-- Exact list of the four two-frame-plus-scalar signatures left unverified by
    Proposition s07:prop:SD (general separated and non-separated, s = 0,1). -/
theorem sig_two_frame_unverified_exact :
    (sigUniverse.filter (fun x => twoFrameScalar x && !verifiedSig x)) =
      [⟨0, 2, 0, 0, 0⟩, ⟨0, 2, 0, 0, 2⟩, ⟨1, 2, 0, 0, 0⟩, ⟨1, 2, 0, 0, 2⟩] := by
  decide

theorem sig_two_frame_unverified_card :
    (sigUniverse.filter (fun x => twoFrameScalar x && !verifiedSig x)).length = 4 := by
  decide

theorem sig_unverified_card :
    (sigUniverse.filter (fun x => !verifiedSig x)).length = 76 := by decide

theorem sig_witness_general_two_frame :
    twoFrameScalar ⟨0, 2, 0, 0, 0⟩ = true ∧ verifiedSig ⟨0, 2, 0, 0, 0⟩ = false := by
  decide

theorem sig_witness_coincident_two_frame :
    twoFrameScalar ⟨0, 2, 0, 0, 2⟩ = true ∧ verifiedSig ⟨0, 2, 0, 0, 2⟩ = false := by
  decide

theorem sig_witness_two_frame_plus_ward :
    verifiedSig ⟨0, 2, 1, 0, 0⟩ = false := by decide

/-! ## 3. Exact Smith/Wall constants and delta-10 / delta-11 brackets -/

theorem smith_Cstar_times_sseed :
    (1708 : Int) * 2 * 3425 = 3416 * 25 * 137 := by decide

theorem smith_one_minus_q : (3416 : Int) + 9 = 3425 := by decide

theorem smith_seed_fraction_sum :
    (3 + 1) * 137 = 2 * 274 := by decide

theorem smith_ratio_512_35072 : (512 : Int) * 137 = 2 * 35072 := by decide

theorem smith_wall2_ratio : (625 : Int) * 16 * 16 = 256 * 625 := by decide

theorem smith_q_lt_one : (3416 : Int) < 3425 := by decide

/-- Exact cross-multiplied inequality
    (25/1708)*(3416/3425)^1024 > 1/8192. -/
theorem smith_delta10_gt_inv8192 :
    25 * (3416 : Int) ^ 1024 * 8192 > 1708 * (3425 : Int) ^ 1024 := by decide

/-- Exact cross-multiplied inequality
    (25/1708)*(3416/3425)^2048 < 1/8192. -/
theorem smith_delta11_lt_inv8192 :
    25 * (3416 : Int) ^ 2048 * 8192 < 1708 * (3425 : Int) ^ 2048 := by decide

/-! ## 4. earlier report 0D SU(2) single-plaquette x=1, N=4 pencil and all 22 principal minors -/

abbrev Poly := List Int

def pcoeff (p : Poly) (n : Nat) : Int := p.getD n 0

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: padd p q

def pscale (c : Int) : Poly → Poly
  | [] => []
  | a :: p => (c * a) :: pscale c p

def psub (p q : Poly) : Poly := padd p (pscale (-1) q)

def pmul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => padd (pscale a q) (0 :: pmul p q)

def peqUpTo (d : Nat) (p q : Poly) : Bool :=
  (List.range (d + 1)).all (fun n => pcoeff p n == pcoeff q n)

def evalScaled : Poly → Int → Int → Int
  | [], _, _ => 0
  | c :: rest, num, den => c * den ^ rest.length + num * evalScaled rest num den

def det2 (a b c d : Poly) : Poly := psub (pmul a d) (pmul b c)

def det3 (a b c d e f g h i : Poly) : Poly :=
  padd (psub (pmul a (det2 e f h i)) (pmul b (det2 d f g i)))
       (pmul c (det2 d e g h))

def det4 (a00 a01 a02 a03 a10 a11 a12 a13
          a20 a21 a22 a23 a30 a31 a32 a33 : Poly) : Poly :=
  let m0 := det3 a11 a12 a13 a21 a22 a23 a31 a32 a33
  let m1 := det3 a10 a12 a13 a20 a22 a23 a30 a32 a33
  let m2 := det3 a10 a11 a13 a20 a21 a23 a30 a31 a33
  let m3 := det3 a10 a11 a12 a20 a21 a22 a30 a31 a32
  psub (padd (pmul a00 m0) (pmul a02 m2)) (padd (pmul a01 m1) (pmul a03 m3))

/-- Affine pencil m_k(s) for x=1, N=4 (low-to-high coefficients). -/
def mPoly : Nat → Poly
  | 0 => [1]
  | 1 => [0, 1]
  | 2 => [4, -3]
  | 3 => [-12, 16]
  | 4 => [76, -84]
  | 5 => [-456, 532]
  | 6 => [3304, -3804]
  | _ => []

def mPrev : Nat → Poly
  | 0 => []
  | k + 1 => mPoly k

def ibpRes (k : Nat) : Poly :=
  padd (pscale (4 * (k : Int)) (mPrev k))
    (padd (pscale (-((k : Int) + 3)) (mPoly (k + 1)))
      (padd (pscale 4 (mPoly k)) (pscale (-1) (mPoly (k + 2)))))

def Hentry (i j : Nat) : Poly := mPoly (i + j)

def Lentry (i j : Nat) : Poly :=
  padd (pscale 4 (mPoly (i + j))) (pscale (-1) (mPoly (i + j + 2)))

def Hpair (i j : Nat) : Poly :=
  det2 (Hentry i i) (Hentry i j) (Hentry j i) (Hentry j j)

def Htriple (i j k : Nat) : Poly :=
  det3 (Hentry i i) (Hentry i j) (Hentry i k)
       (Hentry j i) (Hentry j j) (Hentry j k)
       (Hentry k i) (Hentry k j) (Hentry k k)

def Lpair (i j : Nat) : Poly :=
  det2 (Lentry i i) (Lentry i j) (Lentry j i) (Lentry j j)

def H3det : Poly :=
  det4 (Hentry 0 0) (Hentry 0 1) (Hentry 0 2) (Hentry 0 3)
       (Hentry 1 0) (Hentry 1 1) (Hentry 1 2) (Hentry 1 3)
       (Hentry 2 0) (Hentry 2 1) (Hentry 2 2) (Hentry 2 3)
       (Hentry 3 0) (Hentry 3 1) (Hentry 3 2) (Hentry 3 3)

def L2det : Poly :=
  det3 (Lentry 0 0) (Lentry 0 1) (Lentry 0 2)
       (Lentry 1 0) (Lentry 1 1) (Lentry 1 2)
       (Lentry 2 0) (Lentry 2 1) (Lentry 2 2)

def pH : Poly := [976, -1944, 648, 342, -1]
def pL : Poly := [28, -62, 23, 13]

theorem ibp_all_zero :
    (List.range 5).all (fun k => peqUpTo 8 (ibpRes k) []) = true := by decide

theorem H3det_factor : peqUpTo 8 H3det (pscale 36 pH) = true := by decide

theorem L2det_factor : peqUpTo 8 L2det (pscale 2160 pL) = true := by decide

def allPos (ps : List Poly) (num den : Int) : Bool :=
  ps.all (fun p => decide (evalScaled p num den > 0))

/-- All 15 principal minors of H_3(s0) at s0=4331/5000 are strictly positive. -/
theorem H3_all_15_principal_minors_positive :
    allPos [Hentry 0 0, Hentry 1 1, Hentry 2 2, Hentry 3 3,
            Hpair 0 1, Hpair 0 2, Hpair 0 3, Hpair 1 2, Hpair 1 3, Hpair 2 3,
            Htriple 0 1 2, Htriple 0 1 3, Htriple 0 2 3, Htriple 1 2 3,
            H3det] 4331 5000 = true := by decide

/-- All 7 principal minors of L_2(s0) at s0=4331/5000 are strictly positive. -/
theorem L2_all_7_principal_minors_positive :
    allPos [Lentry 0 0, Lentry 1 1, Lentry 2 2,
            Lpair 0 1, Lpair 0 2, Lpair 1 2, L2det] 4331 5000 = true := by decide

theorem pL_A0_neg : evalScaled pL 866001 1000000 < 0 := by decide
theorem pL_A1_pos : evalScaled pL 866002 1000000 > 0 := by decide
theorem pH_B0_pos : evalScaled pH 866387 1000000 > 0 := by decide
theorem pH_B1_neg : evalScaled pH 866388 1000000 < 0 := by decide

theorem interval_order :
    (866001 : Int) < 866002 ∧
    866002 * 5000 < 4331 * 1000000 ∧
    4331 * 1000000 < 866387 * 5000 ∧
    (866387 : Int) < 866388 := by decide

def W6poly : Poly :=
  psub (padd (mPoly 6) (padd (pscale (-6) (mPoly 4))
    (padd (pscale 9 (mPoly 2)) (pscale (-2) (mPoly 0))))) []

theorem W6_eq_affine : peqUpTo 4 W6poly [2882, -3327] = true := by decide

theorem W6_lower_bracket :
    (2882 * 1000000 - 3327 * 866388) * 250000 ≥ (-118219) * 1000000 := by decide

theorem W6_upper_bracket :
    2882 * 1000000 - 3327 * 866001 ≤ 814673 := by decide

/-! ## 5. SL2(Z) Fricke/CH samples and rational SU(2) quaternion witness -/

structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def M2.mul (x y : M2) : M2 :=
  ⟨x.a*y.a + x.b*y.c, x.a*y.b + x.b*y.d,
   x.c*y.a + x.d*y.c, x.c*y.b + x.d*y.d⟩

def M2.tr (x : M2) : Int := x.a + x.d

def M2.det (x : M2) : Int := x.a*x.d - x.b*x.c

def M2.inv (x : M2) : M2 := ⟨x.d, -x.b, -x.c, x.a⟩

def frickeL (A B : M2) : Int :=
  M2.tr (M2.mul (M2.mul (M2.mul A B) (M2.inv A)) (M2.inv B)) +
  M2.tr (M2.mul (M2.mul (M2.mul A B) A) (M2.inv B)) -
  M2.tr (M2.mul A A) - 2

def A1 : M2 := ⟨1, 1, 0, 1⟩
def B1 : M2 := ⟨1, 0, 1, 1⟩
def A2 : M2 := ⟨1, 2, 0, 1⟩
def B2 : M2 := ⟨1, 0, 2, 1⟩

theorem fricke_sample_A1B1 :
    M2.det A1 = 1 ∧ M2.det B1 = 1 ∧ frickeL A1 B1 = 0 := by decide

theorem fricke_sample_A2B2 :
    M2.det A2 = 1 ∧ M2.det B2 = 1 ∧ frickeL A2 B2 = 0 := by decide

theorem cayley_hamilton_sample_A1B1 :
    M2.tr A1 * M2.tr B1 = M2.tr (M2.mul A1 B1) + M2.tr (M2.mul (M2.inv A1) B1) := by
  decide

/-- Exact integer quaternions (numerator over denominator 5 for A, B). -/
abbrev Q := Int × Int × Int × Int

def qmul (x y : Q) : Q :=
  let (a,b,c,d) := x
  let (e,f,g,h) := y
  (a*e - b*f - c*g - d*h,
   a*f + b*e + c*h - d*g,
   a*g - b*h + c*e + d*f,
   a*h + b*g - c*f + d*e)

def qconj (x : Q) : Q :=
  let (a,b,c,d) := x
  (a, -b, -c, -d)

def qA : Q := (3, 4, 0, 0)
def qB : Q := (3, 0, 4, 0)

/-- Rational SU(2) witness A=(3+4i)/5, B=(3+4j)/5: trace numerators over 625
    satisfy 226 + 674 - (-350) - 1250 = 0. -/
theorem su2_quaternion_fricke_witness :
    (qmul (qmul (qmul qA qB) (qconj qA)) (qconj qB)).1 = 113 ∧
    (qmul (qmul (qmul qA qB) qA) (qconj qB)).1 = 337 ∧
    (qmul qA qA).1 = -7 ∧
    2 * 113 + 2 * 337 - 25 * (2 * (-7)) - 2 * 625 = 0 := by decide

/-! ## 6. 4D Z2 open-box and periodic 2^4 torus exact counts -/

theorem open_box_counts :
    2 ^ 17 = 131072 ∧ 4 * 16 = 64 ∧ 4 * 8 = 32 ∧ 6 * 4 = 24 ∧ 32 - 15 = 17 := by
  decide

theorem periodic_torus_counts :
    2 ^ 49 = 562949953421312 ∧ 4 * 16 = 64 ∧ 6 * 16 = 96 ∧ 64 - 15 = 49 := by
  decide

theorem incidence_open_vs_periodic :
    3 * 32 = 4 * 24 ∧ 6 * 64 = 4 * 96 := by decide

theorem partition_Z :
    769554812890625 % 2 = 1 ∧
    4 * 769554812890625 = 3078219251562500 := by decide

theorem loop_row_counts :
    32 * 4613 = 147616 ∧ 33 * 4613 = 152229 ∧ 152229 > 131072 ∧ 153 < 131072 := by
  decide

theorem l4_rank_counts :
    25 + 32 * 25 = 825 ∧ 131072 - 825 = 130247 ∧ 32768 * 4 = 131072 := by
  decide

theorem epsilon_shift_identity :
    (32768 : Int) * 4 = 131072 ∧ (32768 : Int) * 4 = 2 ^ 17 := by decide

theorem perturb_pos (W : Int) (h : 1 ≤ W) :
    0 < 4 * W - 1 ∧ 0 < 4 * W + 1 := by omega

theorem perturb_min (W : Int) (h : 1 ≤ W) :
    3 ≤ 4 * W - 1 ∧ 3 ≤ 4 * W + 1 := by omega

/-! ## 7. earlier report Theorem C finite-model separation core (exact dyadic) -/

def D (N : Nat) : Nat := 2 ^ (N * N)
def F2 (N : Nat) : Nat := 2 ^ (N * N)
def S2 (N : Nat) : Nat := 2 ^ N * 2 ^ N

theorem pow4 (n : Nat) : 4 ^ n = 2 ^ n * 2 ^ n := by
  rw [← Nat.mul_pow]

theorem mul_self_nonneg (x : Int) : 0 ≤ x * x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have h' : 0 ≤ -x := by omega
    have h2 : 0 ≤ (-x) * (-x) := Int.mul_nonneg h' h'
    rwa [Int.neg_mul_neg] at h2

theorem sq_add_ineq (a b : Nat) : 2 * a * b ≤ a * a + b * b := by
  by_cases h : a ≤ b
  · let d := b - a
    have hb : b = a + d := by omega
    rw [hb]
    have hd : 2 * a * (a + d) + d * d = a * a + (a + d) * (a + d) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm,
        ← Nat.mul_assoc, Nat.mul_two]
      omega
    omega
  · let d := a - b
    have ha : a = b + d := by omega
    rw [ha]
    have hd : 2 * (b + d) * b + d * d = (b + d) * (b + d) + b * b := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm,
        ← Nat.mul_assoc, Nat.mul_two]
      omega
    omega

theorem finite_model_two_point_exact (N : Nat) : F2 N = D N := rfl

theorem finite_model_two_frame_scalar_exact (N : Nat) :
    F2 N * S2 N = D N * 4 ^ N := by
  rw [pow4 N]
  rfl

theorem finite_model_unbounded (M : Nat) : ∃ N : Nat, M < S2 N := by
  refine ⟨M + 1, ?_⟩
  have h1 : M < 2 ^ (M + 1) := by
    have := Nat.lt_two_pow_self (n := M + 1)
    omega
  have h2 : 2 ^ (M + 1) ≤ 4 ^ (M + 1) :=
    Nat.pow_le_pow_left (by decide : 2 ≤ 4) (M + 1)
  have h3 : 4 ^ (M + 1) = S2 (M + 1) := pow4 (M + 1)
  omega

theorem D_pos (N : Nat) : 0 < D N := by
  unfold D
  exact Nat.two_pow_pos (N * N)

theorem finite_model_reflection_positive (N : Nat) (q0 q1 q2 : Int) :
    0 ≤ (2 * ((D N : Int) - 1)) * (q0 * q0) + q1 * q1 + q2 * q2 := by
  have hDnat : 1 ≤ D N := D_pos N
  have hD : (1 : Int) ≤ (D N : Int) := Int.ofNat_le.mpr hDnat
  have hc : 0 ≤ 2 * ((D N : Int) - 1) := by omega
  have h0 : 0 ≤ (2 * ((D N : Int) - 1)) * (q0 * q0) :=
    Int.mul_nonneg hc (mul_self_nonneg q0)
  exact Int.add_nonneg (Int.add_nonneg h0 (mul_self_nonneg q1)) (mul_self_nonneg q2)

/-- Canonical scalar exponent inequality 4*j*N ≤ j^2 + 4*N^2
    (equiv. jN - N^2 ≤ j^2/4). -/
theorem finite_model_scalar_exponent (N j : Nat) :
    4 * j * N ≤ j * j + 4 * N * N := by
  have h := sq_add_ineq j (2 * N)
  have e1 : 2 * j * (2 * N) = 4 * j * N := by
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have e2 : (2 * N) * (2 * N) = 4 * N * N := by
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [e1, e2] at h
  exact h

/-- Canonical one-frame exponent inequality 2*l*N ≤ l^2 + N^2
    (equiv. -N^2/2 + lN ≤ l^2/2). -/
theorem finite_model_one_frame_exponent (N l : Nat) :
    2 * l * N ≤ l * l + N * N := sq_add_ineq l N

end FrameSourceCore
