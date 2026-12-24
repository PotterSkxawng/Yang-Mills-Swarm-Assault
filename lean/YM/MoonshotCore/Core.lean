import Init

/-!
# YM.MoonshotCore.Core - finite rational/algebraic core for the hostile moonshot seeds

Self-contained Lean 4 module (import Init only; no Mathlib, no sorry, no custom
axiom, no native_decide, no unsafe/extern).  It formalizes:

1. Explicit strictly positive rational symmetric 4x4 transfer matrices TA, TB
   with exact traces Tr=14, Tr^2=70, and Tr^3 = 368 vs 416, together with
   rational orthogonal conjugations HA, HB certifying the spectra
   {0,3,5,6} and {1,2,4,7}.  This is the concrete K=2 witness for the
   Thue-Morse trace-bootstrap non-identifiability.
2. Finite Thue-Morse Prouhet-Tarry-Escott power-sum identities for m = 1..6
   on explicit index lists (the Python certificate covers m = 1..10 and
   the generating-polynomial identity).
3. The single-plaquette SU(2) loop-moment counterexample: two rational
   moment sequences agree through W_1..W_5 and differ at W_6 by 1/2.

Scope: finite rational algebra/model tests only.  No actual 4D SU(2) Wilson
or Clay statement is formalized or proved; those remain OPEN.
-/

namespace YM.MoonshotCore

/-! ## 1. 4x4 rational matrices and the explicit positive transfer-matrix pair -/

structure M4 where
  a00 : Rat
  a01 : Rat
  a02 : Rat
  a03 : Rat
  a10 : Rat
  a11 : Rat
  a12 : Rat
  a13 : Rat
  a20 : Rat
  a21 : Rat
  a22 : Rat
  a23 : Rat
  a30 : Rat
  a31 : Rat
  a32 : Rat
  a33 : Rat

def mul (A B : M4) : M4 :=
  { a00 := A.a00*B.a00 + A.a01*B.a10 + A.a02*B.a20 + A.a03*B.a30
    a01 := A.a00*B.a01 + A.a01*B.a11 + A.a02*B.a21 + A.a03*B.a31
    a02 := A.a00*B.a02 + A.a01*B.a12 + A.a02*B.a22 + A.a03*B.a32
    a03 := A.a00*B.a03 + A.a01*B.a13 + A.a02*B.a23 + A.a03*B.a33
    a10 := A.a10*B.a00 + A.a11*B.a10 + A.a12*B.a20 + A.a13*B.a30
    a11 := A.a10*B.a01 + A.a11*B.a11 + A.a12*B.a21 + A.a13*B.a31
    a12 := A.a10*B.a02 + A.a11*B.a12 + A.a12*B.a22 + A.a13*B.a32
    a13 := A.a10*B.a03 + A.a11*B.a13 + A.a12*B.a23 + A.a13*B.a33
    a20 := A.a20*B.a00 + A.a21*B.a10 + A.a22*B.a20 + A.a23*B.a30
    a21 := A.a20*B.a01 + A.a21*B.a11 + A.a22*B.a21 + A.a23*B.a31
    a22 := A.a20*B.a02 + A.a21*B.a12 + A.a22*B.a22 + A.a23*B.a32
    a23 := A.a20*B.a03 + A.a21*B.a13 + A.a22*B.a23 + A.a23*B.a33
    a30 := A.a30*B.a00 + A.a31*B.a10 + A.a32*B.a20 + A.a33*B.a30
    a31 := A.a30*B.a01 + A.a31*B.a11 + A.a32*B.a21 + A.a33*B.a31
    a32 := A.a30*B.a02 + A.a31*B.a12 + A.a32*B.a22 + A.a33*B.a32
    a33 := A.a30*B.a03 + A.a31*B.a13 + A.a32*B.a23 + A.a33*B.a33 }

def transpose (A : M4) : M4 :=
  { a00 := A.a00
    a01 := A.a10
    a02 := A.a20
    a03 := A.a30
    a10 := A.a01
    a11 := A.a11
    a12 := A.a21
    a13 := A.a31
    a20 := A.a02
    a21 := A.a12
    a22 := A.a22
    a23 := A.a32
    a30 := A.a03
    a31 := A.a13
    a32 := A.a23
    a33 := A.a33 }

def one4 : M4 :=
  { a00 := 1
    a01 := 0
    a02 := 0
    a03 := 0
    a10 := 0
    a11 := 1
    a12 := 0
    a13 := 0
    a20 := 0
    a21 := 0
    a22 := 1
    a23 := 0
    a30 := 0
    a31 := 0
    a32 := 0
    a33 := 1 }

def tr (A : M4) : Rat := A.a00 + A.a11 + A.a22 + A.a33

/-- Rational orthogonal conjugation `H diag(d0,d1,d2,d3) H^T` entrywise. -/
def spec (H : M4) (d0 d1 d2 d3 : Rat) : M4 :=
  { a00 := H.a00*d0*H.a00 + H.a01*d1*H.a01 + H.a02*d2*H.a02 + H.a03*d3*H.a03
    a01 := H.a00*d0*H.a10 + H.a01*d1*H.a11 + H.a02*d2*H.a12 + H.a03*d3*H.a13
    a02 := H.a00*d0*H.a20 + H.a01*d1*H.a21 + H.a02*d2*H.a22 + H.a03*d3*H.a23
    a03 := H.a00*d0*H.a30 + H.a01*d1*H.a31 + H.a02*d2*H.a32 + H.a03*d3*H.a33
    a10 := H.a10*d0*H.a00 + H.a11*d1*H.a01 + H.a12*d2*H.a02 + H.a13*d3*H.a03
    a11 := H.a10*d0*H.a10 + H.a11*d1*H.a11 + H.a12*d2*H.a12 + H.a13*d3*H.a13
    a12 := H.a10*d0*H.a20 + H.a11*d1*H.a21 + H.a12*d2*H.a22 + H.a13*d3*H.a23
    a13 := H.a10*d0*H.a30 + H.a11*d1*H.a31 + H.a12*d2*H.a32 + H.a13*d3*H.a33
    a20 := H.a20*d0*H.a00 + H.a21*d1*H.a01 + H.a22*d2*H.a02 + H.a23*d3*H.a03
    a21 := H.a20*d0*H.a10 + H.a21*d1*H.a11 + H.a22*d2*H.a12 + H.a23*d3*H.a13
    a22 := H.a20*d0*H.a20 + H.a21*d1*H.a21 + H.a22*d2*H.a22 + H.a23*d3*H.a23
    a23 := H.a20*d0*H.a30 + H.a21*d1*H.a31 + H.a22*d2*H.a32 + H.a23*d3*H.a33
    a30 := H.a30*d0*H.a00 + H.a31*d1*H.a01 + H.a32*d2*H.a02 + H.a33*d3*H.a03
    a31 := H.a30*d0*H.a10 + H.a31*d1*H.a11 + H.a32*d2*H.a12 + H.a33*d3*H.a13
    a32 := H.a30*d0*H.a20 + H.a31*d1*H.a21 + H.a32*d2*H.a22 + H.a33*d3*H.a23
    a33 := H.a30*d0*H.a30 + H.a31*d1*H.a31 + H.a32*d2*H.a32 + H.a33*d3*H.a33 }

def HA : M4 :=
  { a00 := 12/13
    a01 := -60/169
    a02 := 280/2197
    a03 := 165/2197
    a10 := 0
    a11 := 5/13
    a12 := 672/845
    a13 := 396/845
    a20 := -5/13
    a21 := -144/169
    a22 := 672/2197
    a23 := 396/2197
    a30 := 0
    a31 := 0
    a32 := -33/65
    a33 := 56/65 }

def HB : M4 :=
  { a00 := 75/221
    a01 := 180/221
    a02 := -120/289
    a03 := 64/289
    a10 := -48/65
    a11 := 4/13
    a12 := 24/85
    a13 := 9/17
    a20 := 36/65
    a21 := -3/13
    a22 := 32/85
    a23 := 12/17
    a30 := -40/221
    a31 := -96/221
    a32 := -225/289
    a33 := 120/289 }

def TA : M4 :=
  { a00 := 2380550/4826809
    a01 := 114468/371293
    a02 := 5713320/4826809
    a03 := 1848/28561
    a10 := 114468/371293
    a11 := 3515691/714025
    a12 := 1373616/1856465
    a13 := 22176/54925
    a20 := 5713320/4826809
    a21 := 1373616/1856465
    a22 := 13711968/4826809
    a23 := 22176/142805
    a30 := 1848/28561
    a31 := 22176/54925
    a32 := 22176/142805
    a33 := 24261/4225 }

def TB : M4 :=
  { a00 := 34932793/14115049
    a01 := 500112/830297
    a02 := 233316/830297
    a03 := 16482600/14115049
    a10 := 500112/830297
    a11 := 3682007/1221025
    a12 := 3040476/1221025
    a13 := 436584/830297
    a20 := 233316/830297
    a21 := 3040476/1221025
    a22 := 5455618/1221025
    a23 := 813312/830297
    a30 := 16482600/14115049
    a31 := 436584/830297
    a32 := 813312/830297
    a33 := 57046948/14115049 }

theorem TA_spectrum : TA = spec HA 0 3 5 6 := by
  unfold TA spec HA
  simp only [Rat.div_def]
  grind

theorem TB_spectrum : TB = spec HB 1 2 4 7 := by
  unfold TB spec HB
  simp only [Rat.div_def]
  grind

theorem HA_orthogonal : mul (transpose HA) HA = one4 := by
  unfold mul transpose HA one4
  simp only [M4.mk.injEq, Rat.div_def]
  grind

theorem HB_orthogonal : mul (transpose HB) HB = one4 := by
  unfold mul transpose HB one4
  simp only [M4.mk.injEq, Rat.div_def]
  grind

def Symm (A : M4) : Prop :=
  A.a01 = A.a10 ∧ A.a02 = A.a20 ∧ A.a03 = A.a30 ∧
  A.a12 = A.a21 ∧ A.a13 = A.a31 ∧ A.a23 = A.a32

theorem TA_symmetric : Symm TA := by
  unfold Symm TA
  simp only [Rat.div_def]
  grind

theorem TB_symmetric : Symm TB := by
  unfold Symm TB
  simp only [Rat.div_def]
  grind

def Pos (A : M4) : Prop :=
  0 < A.a00 ∧ 0 < A.a01 ∧ 0 < A.a02 ∧ 0 < A.a03 ∧
  0 < A.a10 ∧ 0 < A.a11 ∧ 0 < A.a12 ∧ 0 < A.a13 ∧
  0 < A.a20 ∧ 0 < A.a21 ∧ 0 < A.a22 ∧ 0 < A.a23 ∧
  0 < A.a30 ∧ 0 < A.a31 ∧ 0 < A.a32 ∧ 0 < A.a33

theorem TA_positive : Pos TA := by
  unfold Pos TA
  simp only [Rat.div_def]
  grind

theorem TB_positive : Pos TB := by
  unfold Pos TB
  simp only [Rat.div_def]
  grind

theorem TA_trace1 : tr TA = 14 := by
  unfold tr TA; simp only [Rat.div_def]; grind

theorem TB_trace1 : tr TB = 14 := by
  unfold tr TB; simp only [Rat.div_def]; grind

theorem TA_trace2 : tr (mul TA TA) = 70 := by
  unfold tr mul TA; simp only [Rat.div_def]; grind

theorem TB_trace2 : tr (mul TB TB) = 70 := by
  unfold tr mul TB; simp only [Rat.div_def]; grind

theorem TA_trace3 : tr (mul (mul TA TA) TA) = 368 := by
  unfold tr mul TA; simp only [Rat.div_def]; grind

theorem TB_trace3 : tr (mul (mul TB TB) TB) = 416 := by
  unfold tr mul TB; simp only [Rat.div_def]; grind

theorem TA_TB_moments :
    tr TA = 14 ∧ tr TB = 14 ∧
    tr (mul TA TA) = 70 ∧ tr (mul TB TB) = 70 ∧
    tr (mul (mul TA TA) TA) = 368 ∧ tr (mul (mul TB TB) TB) = 416 :=
  ⟨TA_trace1, TB_trace1, TA_trace2, TB_trace2, TA_trace3, TB_trace3⟩

/-! ## 2. Finite Thue-Morse Prouhet-Tarry-Escott instances, m = 1..6 -/

abbrev A1 : List Nat := [0]
abbrev B1 : List Nat := [1]
abbrev A2 : List Nat := [0, 3]
abbrev B2 : List Nat := [1, 2]
abbrev A3 : List Nat := [0, 3, 5, 6]
abbrev B3 : List Nat := [1, 2, 4, 7]
abbrev A4 : List Nat := [0, 3, 5, 6, 9, 10, 12, 15]
abbrev B4 : List Nat := [1, 2, 4, 7, 8, 11, 13, 14]
abbrev A5 : List Nat := [0, 3, 5, 6, 9, 10, 12, 15, 17, 18, 20, 23, 24, 27, 29, 30]
abbrev B5 : List Nat := [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22, 25, 26, 28, 31]
abbrev A6 : List Nat := [0, 3, 5, 6, 9, 10, 12, 15, 17, 18, 20, 23, 24, 27, 29, 30, 33, 34, 36, 39, 40, 43, 45, 46, 48, 51, 53, 54, 57, 58, 60, 63]
abbrev B6 : List Nat := [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22, 25, 26, 28, 31, 32, 35, 37, 38, 41, 42, 44, 47, 49, 50, 52, 55, 56, 59, 61, 62]

theorem TM1_r0 : (A1.map (fun x => x^0)).sum = (B1.map (fun x => x^0)).sum := by decide
theorem TM1_diff : (B1.map (fun x => x^1)).sum - (A1.map (fun x => x^1)).sum = 1 := by decide
theorem TM2_r0 : (A2.map (fun x => x^0)).sum = (B2.map (fun x => x^0)).sum := by decide
theorem TM2_r1 : (A2.map (fun x => x^1)).sum = (B2.map (fun x => x^1)).sum := by decide
theorem TM2_diff : (A2.map (fun x => x^2)).sum - (B2.map (fun x => x^2)).sum = 4 := by decide
theorem TM3_r0 : (A3.map (fun x => x^0)).sum = (B3.map (fun x => x^0)).sum := by decide
theorem TM3_r1 : (A3.map (fun x => x^1)).sum = (B3.map (fun x => x^1)).sum := by decide
theorem TM3_r2 : (A3.map (fun x => x^2)).sum = (B3.map (fun x => x^2)).sum := by decide
theorem TM3_diff : (B3.map (fun x => x^3)).sum - (A3.map (fun x => x^3)).sum = 48 := by decide
theorem TM4_r0 : (A4.map (fun x => x^0)).sum = (B4.map (fun x => x^0)).sum := by decide
theorem TM4_r1 : (A4.map (fun x => x^1)).sum = (B4.map (fun x => x^1)).sum := by decide
theorem TM4_r2 : (A4.map (fun x => x^2)).sum = (B4.map (fun x => x^2)).sum := by decide
theorem TM4_r3 : (A4.map (fun x => x^3)).sum = (B4.map (fun x => x^3)).sum := by decide
theorem TM4_diff : (A4.map (fun x => x^4)).sum - (B4.map (fun x => x^4)).sum = 1536 := by decide
theorem TM5_r0 : (A5.map (fun x => x^0)).sum = (B5.map (fun x => x^0)).sum := by decide
theorem TM5_r1 : (A5.map (fun x => x^1)).sum = (B5.map (fun x => x^1)).sum := by decide
theorem TM5_r2 : (A5.map (fun x => x^2)).sum = (B5.map (fun x => x^2)).sum := by decide
theorem TM5_r3 : (A5.map (fun x => x^3)).sum = (B5.map (fun x => x^3)).sum := by decide
theorem TM5_r4 : (A5.map (fun x => x^4)).sum = (B5.map (fun x => x^4)).sum := by decide
theorem TM5_diff : (B5.map (fun x => x^5)).sum - (A5.map (fun x => x^5)).sum = 122880 := by decide
theorem TM6_r0 : (A6.map (fun x => x^0)).sum = (B6.map (fun x => x^0)).sum := by decide
theorem TM6_r1 : (A6.map (fun x => x^1)).sum = (B6.map (fun x => x^1)).sum := by decide
theorem TM6_r2 : (A6.map (fun x => x^2)).sum = (B6.map (fun x => x^2)).sum := by decide
theorem TM6_r3 : (A6.map (fun x => x^3)).sum = (B6.map (fun x => x^3)).sum := by decide
theorem TM6_r4 : (A6.map (fun x => x^4)).sum = (B6.map (fun x => x^4)).sum := by decide
theorem TM6_r5 : (A6.map (fun x => x^5)).sum = (B6.map (fun x => x^5)).sum := by decide
theorem TM6_diff : (A6.map (fun x => x^6)).sum - (B6.map (fun x => x^6)).sum = 23592960 := by decide

/-! ## 3. Single-plaquette loop-moment counterexample (W_1..W_5 match, W_6 differs) -/

/-- Even moments m_{2k} = E[t^{2k}] for Haar on SU(2): Catalan numbers. -/
def mH : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | 3 => 5
  | 4 => 14
  | _ => 42

/-- Even moments of the positive atomic measure nu (weights 1/10,1/10,2/5,2/5). -/
def mN : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | 3 => 11/2
  | 4 => 65/4
  | _ => 389/8

/-- Loop moments W_n = E[P_n(t)] with P_n(t)=2T_n(t/2); odd moments vanish. -/
def W : Nat → (Nat → Rat) → Rat
  | 2, m => m 1 - 2 * m 0
  | 4, m => m 2 - 4 * m 1 + 2 * m 0
  | 6, m => m 3 - 6 * m 2 + 9 * m 1 - 2 * m 0
  | _, _ => 0

theorem loop_mH_W2 : W 2 mH = -1 := by simp only [W, mH]; grind
theorem loop_mH_W4 : W 4 mH = 0 := by simp only [W, mH]; grind
theorem loop_mH_W6 : W 6 mH = 0 := by simp only [W, mH]; grind
theorem loop_mN_W2 : W 2 mN = -1 := by simp only [W, mN]; grind
theorem loop_mN_W4 : W 4 mN = 0 := by simp only [W, mN]; grind
theorem loop_mN_W6 : W 6 mN = 1/2 := by simp only [W, mN, Rat.div_def]; grind

theorem loop_moment_counterexample :
    W 1 mN = W 1 mH ∧ W 2 mN = W 2 mH ∧ W 3 mN = W 3 mH ∧
    W 4 mN = W 4 mH ∧ W 5 mN = W 5 mH ∧ W 6 mN - W 6 mH = 1/2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [W]
  · rw [loop_mN_W2, loop_mH_W2]
  · simp only [W]
  · rw [loop_mN_W4, loop_mH_W4]
  · simp only [W]
  · rw [loop_mN_W6, loop_mH_W6]; simp only [Rat.div_def]; grind

theorem nu_weights_positive_total :
    0 < (1/10 : Rat) ∧ 0 < (2/5 : Rat) ∧ 2*(1/10 : Rat) + 2*(2/5) = 1 := by
  simp only [Rat.div_def]; grind

end YM.MoonshotCore
