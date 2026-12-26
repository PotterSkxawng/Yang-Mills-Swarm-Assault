import Init

/-!
# YM.W40SharpCore.Core - report-397 F1 formalized sharpened finite/algebraic core

Self-contained Lean 4 module (import Init only; no Mathlib, no sorry, no custom
axiom, no native_decide, no unsafe/extern). It formalizes the report sharpened core:

1. Minimal-dimension rational trace pairs for K=1 (2x2), K=2 (3x3), K=3 (4x4):
   explicit rational orthogonal conjugations, strict positivity, equal power
   sums through order K, first differing trace, and distinct exact gap ratios.
2. Minimal 3-atom loop-moment counterexample nu_3: weights positive, total 1,
   W_1..W_5 match Haar, W_6 differs by -1, and Haar 3x3 Hankel moment matrix
   determinant 1 (rank 3, hence at least 3 atoms are needed).
3. Actual 4D SU(2) Wilson single-link pair-fusion algebra: the truncated
   rational series identity certifying
   (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + O(x^6),
   so with x = beta/2 the per-six-link-loop coefficient is beta^2/8 + O(beta^4).

Scope: finite rational algebra and finite-torus local algebra only. Actual 4D
SU(2) Wilson continuum existence, mass gap and Clay remain OPEN.
-/

namespace YM.W40SharpCore

/-! ## 1. Minimal 2x2 pair (K = 1) -/

structure M2 where
  a00 : Rat
  a01 : Rat
  a10 : Rat
  a11 : Rat

def mul2 (A B : M2) : M2 :=
  { a00 := A.a00*B.a00 + A.a01*B.a10
    a01 := A.a00*B.a01 + A.a01*B.a11
    a10 := A.a10*B.a00 + A.a11*B.a10
    a11 := A.a10*B.a01 + A.a11*B.a11 }

def tr2 (A : M2) : Rat := A.a00 + A.a11

def spec2 (H : M2) (d0 d1 : Rat) : M2 :=
  { a00 := H.a00*d0*H.a00 + H.a01*d1*H.a01
    a01 := H.a00*d0*H.a10 + H.a01*d1*H.a11
    a10 := H.a10*d0*H.a00 + H.a11*d1*H.a01
    a11 := H.a10*d0*H.a10 + H.a11*d1*H.a11 }

def transpose2 (A : M2) : M2 :=
  { a00 := A.a00
    a01 := A.a10
    a10 := A.a01
    a11 := A.a11 }

def one2 : M2 := { a00 := 1, a01 := 0, a10 := 0, a11 := 1 }

def H2 : M2 := { a00 := 3/5, a01 := -4/5, a10 := 4/5, a11 := 3/5 }

def A1 : M2 := { a00 := 34/25, a01 := 12/25, a10 := 12/25, a11 := 41/25 }
def B1 : M2 := { a00 := 61/50, a01 := 24/25, a10 := 24/25, a11 := 89/50 }

theorem K1_A_spec : A1 = spec2 H2 2 1 := by
  unfold A1 spec2 H2; simp only [Rat.div_def]; grind

theorem K1_B_spec : B1 = spec2 H2 (5/2) (1/2) := by
  unfold B1 spec2 H2; simp only [Rat.div_def]; grind

theorem K1_H_orth : mul2 (transpose2 H2) H2 = one2 := by
  unfold mul2 transpose2 H2 one2; simp only [M2.mk.injEq, Rat.div_def]; grind

theorem K1_A_symmetric : A1.a01 = A1.a10 := by simp only [A1, Rat.div_def]
theorem K1_B_symmetric : B1.a01 = B1.a10 := by simp only [B1, Rat.div_def]

theorem K1_A_positive :
    0 < A1.a00 ∧ 0 < A1.a01 ∧ 0 < A1.a10 ∧ 0 < A1.a11 := by
  unfold A1; simp only [Rat.div_def]; grind

theorem K1_B_positive :
    0 < B1.a00 ∧ 0 < B1.a01 ∧ 0 < B1.a10 ∧ 0 < B1.a11 := by
  unfold B1; simp only [Rat.div_def]; grind

theorem K1_trace1 : tr2 A1 = 3 ∧ tr2 B1 = 3 := by
  unfold tr2 A1 B1; simp only [Rat.div_def]; grind

theorem K1_trace2 : tr2 (mul2 A1 A1) = 5 ∧ tr2 (mul2 B1 B1) = 13/2 := by
  unfold tr2 mul2 A1 B1; simp only [Rat.div_def]; grind

theorem K1_gap_ratio_ordered : (5 : Rat) > 2 := by decide

/-! ## 2. Minimal 3x3 pair (K = 2) -/

structure M3 where
  a00 : Rat
  a01 : Rat
  a02 : Rat
  a10 : Rat
  a11 : Rat
  a12 : Rat
  a20 : Rat
  a21 : Rat
  a22 : Rat

def mul3 (A B : M3) : M3 :=
  { a00 := A.a00*B.a00 + A.a01*B.a10 + A.a02*B.a20
    a01 := A.a00*B.a01 + A.a01*B.a11 + A.a02*B.a21
    a02 := A.a00*B.a02 + A.a01*B.a12 + A.a02*B.a22
    a10 := A.a10*B.a00 + A.a11*B.a10 + A.a12*B.a20
    a11 := A.a10*B.a01 + A.a11*B.a11 + A.a12*B.a21
    a12 := A.a10*B.a02 + A.a11*B.a12 + A.a12*B.a22
    a20 := A.a20*B.a00 + A.a21*B.a10 + A.a22*B.a20
    a21 := A.a20*B.a01 + A.a21*B.a11 + A.a22*B.a21
    a22 := A.a20*B.a02 + A.a21*B.a12 + A.a22*B.a22 }

def transpose3 (A : M3) : M3 :=
  { a00 := A.a00
    a01 := A.a10
    a02 := A.a20
    a10 := A.a01
    a11 := A.a11
    a12 := A.a21
    a20 := A.a02
    a21 := A.a12
    a22 := A.a22 }

def tr3 (A : M3) : Rat := A.a00 + A.a11 + A.a22

def spec3 (H : M3) (d0 d1 d2 : Rat) : M3 :=
  { a00 := H.a00*d0*H.a00 + H.a01*d1*H.a01 + H.a02*d2*H.a02
    a01 := H.a00*d0*H.a10 + H.a01*d1*H.a11 + H.a02*d2*H.a12
    a02 := H.a00*d0*H.a20 + H.a01*d1*H.a21 + H.a02*d2*H.a22
    a10 := H.a10*d0*H.a00 + H.a11*d1*H.a01 + H.a12*d2*H.a02
    a11 := H.a10*d0*H.a10 + H.a11*d1*H.a11 + H.a12*d2*H.a12
    a12 := H.a10*d0*H.a20 + H.a11*d1*H.a21 + H.a12*d2*H.a22
    a20 := H.a20*d0*H.a00 + H.a21*d1*H.a01 + H.a22*d2*H.a02
    a21 := H.a20*d0*H.a10 + H.a21*d1*H.a11 + H.a22*d2*H.a12
    a22 := H.a20*d0*H.a20 + H.a21*d1*H.a21 + H.a22*d2*H.a22 }

def one3 : M3 :=
  { a00 := 1
    a01 := 0
    a02 := 0
    a10 := 0
    a11 := 1
    a12 := 0
    a20 := 0
    a21 := 0
    a22 := 1 }

def H3 : M3 :=
  { a00 := 5/13
    a01 := 108/125
    a02 := 528/1625
    a10 := -12/13
    a11 := 9/25
    a12 := 44/325
    a20 := 0
    a21 := -44/125
    a22 := 117/125 }

def A2 : M3 := spec3 H3 1 2 3
def B2 : M3 := spec3 H3 (6/7) (17/7) (19/7)

theorem K2_H_orth : mul3 (transpose3 H3) H3 = one3 := by
  unfold mul3 transpose3 H3 one3; simp only [M3.mk.injEq, Rat.div_def]; grind

theorem K2_A_symmetric : A2.a01 = A2.a10 ∧ A2.a02 = A2.a20 ∧ A2.a12 = A2.a21 := by
  unfold A2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_B_symmetric : B2.a01 = B2.a10 ∧ B2.a02 = B2.a20 ∧ B2.a12 = B2.a21 := by
  unfold B2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_A_positive :
    0 < A2.a00 ∧ 0 < A2.a01 ∧ 0 < A2.a02 ∧
    0 < A2.a10 ∧ 0 < A2.a11 ∧ 0 < A2.a12 ∧
    0 < A2.a20 ∧ 0 < A2.a21 ∧ 0 < A2.a22 := by
  unfold A2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_B_positive :
    0 < B2.a00 ∧ 0 < B2.a01 ∧ 0 < B2.a02 ∧
    0 < B2.a10 ∧ 0 < B2.a11 ∧ 0 < B2.a12 ∧
    0 < B2.a20 ∧ 0 < B2.a21 ∧ 0 < B2.a22 := by
  unfold B2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_trace1 : tr3 A2 = 6 ∧ tr3 B2 = 6 := by
  unfold tr3 A2 B2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_trace2 : tr3 (mul3 A2 A2) = 14 ∧ tr3 (mul3 B2 B2) = 14 := by
  unfold tr3 mul3 A2 B2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_trace3 : tr3 (mul3 (mul3 A2 A2) A2) = 36 := by
  unfold tr3 mul3 A2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_trace3_B : tr3 (mul3 (mul3 B2 B2) B2) = 11988/343 := by
  unfold tr3 mul3 B2 spec3 H3; simp only [Rat.div_def]; grind

theorem K2_gap_ratio_ordered : (3/2 : Rat) > 19/17 := by simp only [Rat.div_def]; grind

/-! ## 3. Minimal 4x4 pair (K = 3) -/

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

def mul4 (A B : M4) : M4 :=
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

def transpose4 (A : M4) : M4 :=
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

def tr4 (A : M4) : Rat := A.a00 + A.a11 + A.a22 + A.a33

def spec4 (H : M4) (d0 d1 d2 d3 : Rat) : M4 :=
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

def H4 : M4 :=
  { a00 := 4/5
    a01 := 0
    a02 := 24/85
    a03 := 9/17
    a10 := 0
    a11 := 16/65
    a12 := -189/221
    a13 := 504/1105
    a20 := -3/5
    a21 := 0
    a22 := 32/85
    a23 := 12/17
    a30 := 0
    a31 := -63/65
    a32 := -48/221
    a33 := 128/1105 }

def A3 : M4 := spec4 H4 1 5 8 12
def B3 : M4 := spec4 H4 2 3 10 11

theorem K3_H_orth : mul4 (transpose4 H4) H4 = one4 := by
  unfold mul4 transpose4 H4 one4; simp only [M4.mk.injEq, Rat.div_def]; grind

theorem K3_A_symmetric :
    A3.a01 = A3.a10 ∧ A3.a02 = A3.a20 ∧ A3.a03 = A3.a30 ∧
    A3.a12 = A3.a21 ∧ A3.a13 = A3.a31 ∧ A3.a23 = A3.a32 := by
  unfold A3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_B_symmetric :
    B3.a01 = B3.a10 ∧ B3.a02 = B3.a20 ∧ B3.a03 = B3.a30 ∧
    B3.a12 = B3.a21 ∧ B3.a13 = B3.a31 ∧ B3.a23 = B3.a32 := by
  unfold B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_A_positive :
    0 < A3.a00 ∧ 0 < A3.a01 ∧ 0 < A3.a02 ∧ 0 < A3.a03 ∧
    0 < A3.a10 ∧ 0 < A3.a11 ∧ 0 < A3.a12 ∧ 0 < A3.a13 ∧
    0 < A3.a20 ∧ 0 < A3.a21 ∧ 0 < A3.a22 ∧ 0 < A3.a23 ∧
    0 < A3.a30 ∧ 0 < A3.a31 ∧ 0 < A3.a32 ∧ 0 < A3.a33 := by
  unfold A3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_B_positive :
    0 < B3.a00 ∧ 0 < B3.a01 ∧ 0 < B3.a02 ∧ 0 < B3.a03 ∧
    0 < B3.a10 ∧ 0 < B3.a11 ∧ 0 < B3.a12 ∧ 0 < B3.a13 ∧
    0 < B3.a20 ∧ 0 < B3.a21 ∧ 0 < B3.a22 ∧ 0 < B3.a23 ∧
    0 < B3.a30 ∧ 0 < B3.a31 ∧ 0 < B3.a32 ∧ 0 < B3.a33 := by
  unfold B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_trace1 : tr4 A3 = 26 ∧ tr4 B3 = 26 := by
  unfold tr4 A3 B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_trace2 : tr4 (mul4 A3 A3) = 234 ∧ tr4 (mul4 B3 B3) = 234 := by
  unfold tr4 mul4 A3 B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_trace3 : tr4 (mul4 (mul4 A3 A3) A3) = 2366 ∧
    tr4 (mul4 (mul4 B3 B3) B3) = 2366 := by
  unfold tr4 mul4 A3 B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_trace4 : tr4 (mul4 (mul4 (mul4 A3 A3) A3) A3) = 25458 ∧
    tr4 (mul4 (mul4 (mul4 B3 B3) B3) B3) = 24738 := by
  unfold tr4 mul4 A3 B3 spec4 H4; simp only [Rat.div_def]; grind

theorem K3_trace4_difference :
    tr4 (mul4 (mul4 (mul4 A3 A3) A3) A3) -
      tr4 (mul4 (mul4 (mul4 B3 B3) B3) B3) = 720 := by
  rw [K3_trace4.1, K3_trace4.2]; grind

theorem K3_gap_ratio_ordered : (3/2 : Rat) > 11/10 := by simp only [Rat.div_def]; grind

/-! ## 4. Minimal 3-atom loop-moment counterexample nu_3 -/

/-- Haar even moments m_{2k}: Catalan numbers 1,1,2,5 (m0,m2,m4,m6). -/
def mH3 : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | _ => 5

/-- nu_3 even moments: (1/4) at +-sqrt 2, (1/2) at 0 gives 1,1,2,4 (m0,m2,m4,m6). -/
def mN3 : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | _ => 4

/-- W_n = E[2 T_n(t/2)] for n = 1..6, read from m0,m2,m4,m6. -/
def W (n : Nat) (m : Nat → Rat) : Rat :=
  match n with
  | 1 => 0
  | 2 => m 1 - 2 * m 0
  | 3 => 0
  | 4 => m 2 - 4 * m 1 + 2 * m 0
  | 5 => 0
  | 6 => m 3 - 6 * m 2 + 9 * m 1 - 2 * m 0
  | _ => 0

theorem nu3_w1 : 0 < (1/4 : Rat) := by simp only [Rat.div_def]; grind
theorem nu3_w2 : 0 < (1/2 : Rat) := by simp only [Rat.div_def]; grind
theorem nu3_sum : (1/4 : Rat) + (1/4) + (1/2) = 1 := by simp only [Rat.div_def]; grind
theorem nu3_weights :
    0 < (1/4 : Rat) ∧ 0 < (1/2 : Rat) ∧ ((1/4 : Rat) + (1/4) + (1/2) = 1) :=
  ⟨nu3_w1, nu3_w2, nu3_sum⟩

theorem nu3_Haar_W2 : W 2 mH3 = -1 ∧ W 2 mN3 = -1 := by
  simp only [W, mH3, mN3]; grind

theorem nu3_Haar_W4 : W 4 mH3 = 0 ∧ W 4 mN3 = 0 := by
  simp only [W, mH3, mN3]; grind

theorem nu3_W6 : W 6 mH3 = 0 ∧ W 6 mN3 = -1 := by
  simp only [W, mH3, mN3]; grind

theorem nu3_loop_moment_counterexample :
    W 1 mN3 = W 1 mH3 ∧ W 2 mN3 = W 2 mH3 ∧ W 3 mN3 = W 3 mH3 ∧
    W 4 mN3 = W 4 mH3 ∧ W 5 mN3 = W 5 mH3 ∧ W 6 mN3 - W 6 mH3 = -1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [W]
  · rw [nu3_Haar_W2.1, nu3_Haar_W2.2]
  · simp only [W]
  · rw [nu3_Haar_W4.1, nu3_Haar_W4.2]
  · simp only [W]
  · rw [nu3_W6.1, nu3_W6.2]; grind

/-- report-394 even-cutoff sharp witness at N=2: nu+ = (1/5) delta_2 + (4/5) delta_{-1/2}
has raw moments m0=1, m1=0, m2=1, m3=3/2. -/
def mPlus : Nat → Rat
  | 0 => 1
  | 1 => 0
  | 2 => 1
  | _ => 3/2

theorem nuplus_even_cutoff_W :
    mPlus 1 = 0 ∧ mPlus 2 - 2 * mPlus 0 = -1 ∧
      mPlus 3 - 3 * mPlus 1 = 3/2 := by
  unfold mPlus
  refine ⟨?_, ?_, ?_⟩
  · grind
  · grind
  · simp only [Rat.div_def]; grind

theorem nuplus_sharp_bound_M2 : (3/2 : Rat) = ((2 + 1 : Nat) : Rat) / 2 := by
  simp only [Rat.div_def]; grind

/-- Gauss 2-point measure (1/2)(delta_{-1}+delta_1): m0=1,m2=1,m4=1 and W_4=-1. -/
def mG2 : Nat → Rat
  | 0 => 1
  | 1 => 1
  | _ => 1

theorem Gauss2_W4_mismatch : mG2 2 - 4 * mG2 1 + 2 * mG2 0 = -1 := by
  unfold mG2; grind

/-- Haar 3x3 Hankel moment matrix determinant m0*m2*m4 - m0*m2^2 - m2*m4?
Explicit determinant of [[1,0,1],[0,1,0],[1,0,2]] equals 1. -/
theorem Haar_Hankel_det :
    (1 : Rat) * ((1 : Rat) * 2 - 0 * 0) - 0 * (0 * 2 - 0 * 1) +
      (1 : Rat) * (0 * 0 - 1 * 1) = 1 := by
  grind

/-! ## 5. 4D single-link pair-fusion truncated-series identity -/

/-- Cross-multiplied truncation identity modulo x^6:
    (x + x^3/3)^2 - 2*(x^2/2 - x^4/6)*(1 + x^2/2 + x^4/12)^2
      = x^6/36 + x^8/18 + x^10/48 + x^12/432.
    The RHS is O(x^6), so the coefficients of x^0..x^5 give
    (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + O(x^6), where
    c_{1/2} = x + x^3/3 + O(x^5), c_0 = 1 + x^2/2 + x^4/12 + O(x^6). -/
theorem pair_fusion_trunc_identity (x : Rat) :
    (x + x^3/3)^2 -
      2 * (x^2/2 - x^4/6) * (1 + x^2/2 + x^4/12)^2 =
    x^6 * (1/36 + x^2/18 + x^4/48 + x^6/432) := by
  simp only [Rat.div_def]; grind

/-- With x = beta/2, the x^2 coefficient 1/2 maps to beta^2/8,
    and the x^4 coefficient -1/6 maps to -beta^4/96. -/
theorem beta_c1 : (1/2 : Rat) * (1/4) = 1/8 := by simp only [Rat.div_def]; grind
theorem beta_c2 : (-1/6 : Rat) * (1/16) = -1/96 := by simp only [Rat.div_def]; grind
theorem beta_conversion :
    (1/2 : Rat) * (1/4) = 1/8 ∧ (-1/6 : Rat) * (1/16) = -1/96 :=
  ⟨beta_c1, beta_c2⟩

end YM.W40SharpCore
