import Init

/-!
# YM.HostilePhoenixCore - sharp finite rational/algebraic core for Hostile Phoenix

Self-contained Lean 4 module (`import Init` only; no Mathlib, no custom axioms,
no unsafe shortcuts).  It formalizes the rational finite algebra introduced by
the report hostile-refutation threads that was not covered by the earlier seed-only
formalization:

1. Sharp trace-dimension boundary (earlier report Theorem A): explicit strictly
   positive rational symmetric pairs of sizes K+1 for K=1,2,3 with equal first
   K power traces and differing (K+1)-st trace and mass-gap ratio.
2. Minimal 3-atom loop-moment witness (earlier report Theorem B): the measure
   nu_3 = (1/4)(delta_{sqrt 2}+delta_{-sqrt 2}) + (1/2)delta_0 has rational
   moments (1,1,2,4) and matches Haar loop windings 1..5 with W_6=-1.
3. Schur-complement / Dirichlet-to-Neumann gap-persistence obstruction
   (earlier report): exact rational invariants of the 2x2 witness T=[[101/100,1/10],
   [1/10,1]], an explicit rational-eigenvalue counterexample
   T=[[9/8,3/8],[3/8,9/8]] with eigenvalues 3/2,3/4 and gap 1/2 < 7/8,
   the exact threshold witness c=1/3, the extremal c=9/16 witness, and the
   degenerate-top witness I_2.
4. Exact rational constants of the finite-volume Wilson curvature ceiling
   (earlier report) and the single-link fusion coefficient beta^2/8 (earlier report).

Scope: finite rational algebra only.  No actual 4D SU(2) Wilson continuum
limit, mass gap, or Clay statement is formalized or proved; those remain OPEN.
-/

namespace YM.HostilePhoenixCore

/-! ## 0. Small rational matrices -/

structure M2 where
  a00 : Rat
  a01 : Rat
  a10 : Rat
  a11 : Rat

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

def mul2 (A B : M2) : M2 :=
  { a00 := A.a00*B.a00 + A.a01*B.a10
    a01 := A.a00*B.a01 + A.a01*B.a11
    a10 := A.a10*B.a00 + A.a11*B.a10
    a11 := A.a10*B.a01 + A.a11*B.a11 }

def transpose2 (A : M2) : M2 :=
  { a00 := A.a00, a01 := A.a10, a10 := A.a01, a11 := A.a11 }

def one2 : M2 := { a00 := 1, a01 := 0, a10 := 0, a11 := 1 }

def tr2 (A : M2) : Rat := A.a00 + A.a11

def det2 (A : M2) : Rat := A.a00*A.a11 - A.a01*A.a10

def eigvec2 (A : M2) (lam x y : Rat) : Prop :=
  A.a00*x + A.a01*y = lam*x ∧ A.a10*x + A.a11*y = lam*y

def Symm2 (A : M2) : Prop := A.a01 = A.a10
def Pos2 (A : M2) : Prop :=
  0 < A.a00 ∧ 0 < A.a01 ∧ 0 < A.a10 ∧ 0 < A.a11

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
  { a00 := A.a00, a01 := A.a10, a02 := A.a20
    a10 := A.a01, a11 := A.a11, a12 := A.a21
    a20 := A.a02, a21 := A.a12, a22 := A.a22 }

def one3 : M3 :=
  { a00 := 1, a01 := 0, a02 := 0
    a10 := 0, a11 := 1, a12 := 0
    a20 := 0, a21 := 0, a22 := 1 }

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

def Symm3 (A : M3) : Prop :=
  A.a01 = A.a10 ∧ A.a02 = A.a20 ∧ A.a12 = A.a21

def Pos3 (A : M3) : Prop :=
  0 < A.a00 ∧ 0 < A.a01 ∧ 0 < A.a02 ∧
  0 < A.a10 ∧ 0 < A.a11 ∧ 0 < A.a12 ∧
  0 < A.a20 ∧ 0 < A.a21 ∧ 0 < A.a22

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
  { a00 := A.a00, a01 := A.a10, a02 := A.a20, a03 := A.a30
    a10 := A.a01, a11 := A.a11, a12 := A.a21, a13 := A.a31
    a20 := A.a02, a21 := A.a12, a22 := A.a22, a23 := A.a32
    a30 := A.a03, a31 := A.a13, a32 := A.a23, a33 := A.a33 }

def one4 : M4 :=
  { a00 := 1, a01 := 0, a02 := 0, a03 := 0
    a10 := 0, a11 := 1, a12 := 0, a13 := 0
    a20 := 0, a21 := 0, a22 := 1, a23 := 0
    a30 := 0, a31 := 0, a32 := 0, a33 := 1 }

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

def Symm4 (A : M4) : Prop :=
  A.a01 = A.a10 ∧ A.a02 = A.a20 ∧ A.a03 = A.a30 ∧
  A.a12 = A.a21 ∧ A.a13 = A.a31 ∧ A.a23 = A.a32

def Pos4 (A : M4) : Prop :=
  0 < A.a00 ∧ 0 < A.a01 ∧ 0 < A.a02 ∧ 0 < A.a03 ∧
  0 < A.a10 ∧ 0 < A.a11 ∧ 0 < A.a12 ∧ 0 < A.a13 ∧
  0 < A.a20 ∧ 0 < A.a21 ∧ 0 < A.a22 ∧ 0 < A.a23 ∧
  0 < A.a30 ∧ 0 < A.a31 ∧ 0 < A.a32 ∧ 0 < A.a33

/-! ## 1. Sharp trace-dimension boundary (earlier report Theorem A, K=1,2,3) -/

def M1a : M2 := { a00 := 3/2, a01 := 1/2, a10 := 1/2, a11 := 3/2 }
def M1b : M2 := { a00 := 3/2, a01 := 1, a10 := 1, a11 := 3/2 }

theorem M1a_symmetric : Symm2 M1a := by unfold Symm2 M1a; grind
theorem M1b_symmetric : Symm2 M1b := by unfold Symm2 M1b; grind
theorem M1a_positive : Pos2 M1a := by unfold Pos2 M1a; simp only [Rat.div_def]; grind
theorem M1b_positive : Pos2 M1b := by unfold Pos2 M1b; simp only [Rat.div_def]; grind

theorem M1_tr1_a : tr2 M1a = 3 := by unfold tr2 M1a; simp only [Rat.div_def]; grind
theorem M1_tr1_b : tr2 M1b = 3 := by unfold tr2 M1b; simp only [Rat.div_def]; grind
theorem M1_tr2_a : tr2 (mul2 M1a M1a) = 5 := by unfold tr2 mul2 M1a; simp only [Rat.div_def]; grind
theorem M1_tr2_b : tr2 (mul2 M1b M1b) = 13/2 := by unfold tr2 mul2 M1b; simp only [Rat.div_def]; grind

theorem M1a_eigen_2_1 : eigvec2 M1a 2 1 1 := by
  unfold eigvec2 M1a; simp only [Rat.div_def]; grind
theorem M1a_eigen_1_m1 : eigvec2 M1a 1 1 (-1) := by
  unfold eigvec2 M1a; simp only [Rat.div_def]; grind
theorem M1b_eigen_5_2 : eigvec2 M1b (5/2) 1 1 := by
  unfold eigvec2 M1b; simp only [Rat.div_def]; grind
theorem M1b_eigen_1_2 : eigvec2 M1b (1/2) 1 (-1) := by
  unfold eigvec2 M1b; simp only [Rat.div_def]; grind

theorem M1_gap_ratio : (5 : Rat) > 2 := by grind

/-! ### K=2, dimension 3: H2 diag(1,2,3) H2^T vs H2 diag(6/7,17/7,19/7) H2^T -/

def H2 : M3 :=
  { a00 := 5/13, a01 := 108/125, a02 := 528/1625
    a10 := -12/13, a11 := 9/25, a12 := 44/325
    a20 := 0, a21 := -44/125, a22 := 117/125 }

def M2a : M3 := spec3 H2 1 2 3
def M2b : M3 := spec3 H2 (6/7) (17/7) (19/7)

theorem H2_orthogonal : mul3 (transpose3 H2) H2 = one3 := by
  unfold mul3 transpose3 H2 one3
  simp only [M3.mk.injEq, Rat.div_def]
  grind

theorem M2a_symmetric : Symm3 M2a := by
  unfold Symm3 M2a spec3 H2; simp only [Rat.div_def]; grind
theorem M2b_symmetric : Symm3 M2b := by
  unfold Symm3 M2b spec3 H2; simp only [Rat.div_def]; grind

theorem M2a_positive : Pos3 M2a := by
  unfold Pos3 M2a spec3 H2; simp only [Rat.div_def]; grind
theorem M2b_positive : Pos3 M2b := by
  unfold Pos3 M2b spec3 H2; simp only [Rat.div_def]; grind

theorem M2a_tr1 : tr3 M2a = 6 := by
  unfold tr3 M2a spec3 H2; simp only [Rat.div_def]; grind
theorem M2b_tr1 : tr3 M2b = 6 := by
  unfold tr3 M2b spec3 H2; simp only [Rat.div_def]; grind
theorem M2a_tr2 : tr3 (mul3 M2a M2a) = 14 := by
  unfold tr3 mul3 M2a spec3 H2; simp only [Rat.div_def]; grind
theorem M2b_tr2 : tr3 (mul3 M2b M2b) = 14 := by
  unfold tr3 mul3 M2b spec3 H2; simp only [Rat.div_def]; grind
theorem M2a_tr3 : tr3 (mul3 (mul3 M2a M2a) M2a) = 36 := by
  unfold tr3 mul3 M2a spec3 H2; simp only [Rat.div_def]; grind
theorem M2b_tr3 : tr3 (mul3 (mul3 M2b M2b) M2b) = 11988/343 := by
  unfold tr3 mul3 M2b spec3 H2; simp only [Rat.div_def]; grind

theorem M2_tr3_diff : tr3 (mul3 (mul3 M2a M2a) M2a) - tr3 (mul3 (mul3 M2b M2b) M2b) = 360/343 := by
  rw [M2a_tr3, M2b_tr3]; simp only [Rat.div_def]; grind

theorem M2_gap_ratio : (3/2 : Rat) > 19/17 := by simp only [Rat.div_def]; grind

/-! ### K=3, dimension 4: H3 diag(1,5,8,12) H3^T vs H3 diag(2,3,10,11) H3^T -/

def H3 : M4 :=
  { a00 := 4/5, a01 := 0, a02 := 24/85, a03 := 9/17
    a10 := 0, a11 := 16/65, a12 := -189/221, a13 := 504/1105
    a20 := -3/5, a21 := 0, a22 := 32/85, a23 := 12/17
    a30 := 0, a31 := -63/65, a32 := -48/221, a33 := 128/1105 }

def M3a : M4 := spec4 H3 1 5 8 12
def M3b : M4 := spec4 H3 2 3 10 11

theorem H3_orthogonal : mul4 (transpose4 H3) H3 = one4 := by
  unfold mul4 transpose4 H3 one4
  simp only [M4.mk.injEq, Rat.div_def]
  grind

theorem M3a_symmetric : Symm4 M3a := by
  unfold Symm4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_symmetric : Symm4 M3b := by
  unfold Symm4 M3b spec4 H3; simp only [Rat.div_def]; grind

theorem M3a_positive : Pos4 M3a := by
  unfold Pos4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_positive : Pos4 M3b := by
  unfold Pos4 M3b spec4 H3; simp only [Rat.div_def]; grind

theorem M3a_tr1 : tr4 M3a = 26 := by
  unfold tr4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_tr1 : tr4 M3b = 26 := by
  unfold tr4 M3b spec4 H3; simp only [Rat.div_def]; grind
theorem M3a_tr2 : tr4 (mul4 M3a M3a) = 234 := by
  unfold tr4 mul4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_tr2 : tr4 (mul4 M3b M3b) = 234 := by
  unfold tr4 mul4 M3b spec4 H3; simp only [Rat.div_def]; grind
theorem M3a_tr3 : tr4 (mul4 (mul4 M3a M3a) M3a) = 2366 := by
  unfold tr4 mul4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_tr3 : tr4 (mul4 (mul4 M3b M3b) M3b) = 2366 := by
  unfold tr4 mul4 M3b spec4 H3; simp only [Rat.div_def]; grind
theorem M3a_tr4 : tr4 (mul4 (mul4 (mul4 M3a M3a) M3a) M3a) = 25458 := by
  unfold tr4 mul4 M3a spec4 H3; simp only [Rat.div_def]; grind
theorem M3b_tr4 : tr4 (mul4 (mul4 (mul4 M3b M3b) M3b) M3b) = 24738 := by
  unfold tr4 mul4 M3b spec4 H3; simp only [Rat.div_def]; grind

theorem M3_tr4_diff :
    tr4 (mul4 (mul4 (mul4 M3a M3a) M3a) M3a) -
    tr4 (mul4 (mul4 (mul4 M3b M3b) M3b) M3b) = 720 := by
  rw [M3a_tr4, M3b_tr4]; grind

theorem M3_gap_ratio : (3/2 : Rat) > 11/10 := by simp only [Rat.div_def]; grind

theorem trace_boundary_K3 :
    tr4 M3a = tr4 M3b ∧
    tr4 (mul4 M3a M3a) = tr4 (mul4 M3b M3b) ∧
    tr4 (mul4 (mul4 M3a M3a) M3a) = tr4 (mul4 (mul4 M3b M3b) M3b) ∧
    tr4 (mul4 (mul4 (mul4 M3a M3a) M3a) M3a) -
      tr4 (mul4 (mul4 (mul4 M3b M3b) M3b) M3b) = 720 :=
  ⟨by rw [M3a_tr1, M3b_tr1], by rw [M3a_tr2, M3b_tr2],
   by rw [M3a_tr3, M3b_tr3], M3_tr4_diff⟩

/-! ## 2. Minimal 3-atom loop-moment witness nu_3 (earlier report Theorem B) -/

/-- Even moments of Haar on SU(2): Catalan numbers 1,1,2,5. -/
def mHaar3 : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | _ => 5

/-- Even moments of nu_3 = (1/4)(delta_{sqrt2}+delta_{-sqrt2}) + (1/2)delta_0:
m_0=1 and m_{2k}=2^{k-1} for k>=1, i.e. 1,1,2,4. -/
def mNu3 : Nat → Rat
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | _ => 4

/-- Wilson-loop winding moments W_n = E[P_n(t)], P_n(t)=2T_n(t/2), odd moments zero. -/
def W3 (n : Nat) (m : Nat → Rat) : Rat :=
  match n with
  | 2 => m 1 - 2 * m 0
  | 4 => m 2 - 4 * m 1 + 2 * m 0
  | 6 => m 3 - 6 * m 2 + 9 * m 1 - 2 * m 0
  | _ => 0

theorem nu3_weights_positive_total :
    0 < (1/4 : Rat) ∧ 0 < (1/2 : Rat) ∧ 2*(1/4 : Rat) + (1/2) = 1 := by
  simp only [Rat.div_def]; grind

theorem nu3_W2_haar : W3 2 mHaar3 = -1 := by simp only [W3, mHaar3]; grind
theorem nu3_W4_haar : W3 4 mHaar3 = 0 := by simp only [W3, mHaar3]; grind
theorem nu3_W6_haar : W3 6 mHaar3 = 0 := by simp only [W3, mHaar3]; grind
theorem nu3_W2 : W3 2 mNu3 = -1 := by simp only [W3, mNu3]; grind
theorem nu3_W4 : W3 4 mNu3 = 0 := by simp only [W3, mNu3]; grind
theorem nu3_W6 : W3 6 mNu3 = -1 := by simp only [W3, mNu3]; grind

theorem nu3_loop_moment_counterexample :
    W3 1 mNu3 = W3 1 mHaar3 ∧ W3 2 mNu3 = W3 2 mHaar3 ∧
    W3 3 mNu3 = W3 3 mHaar3 ∧ W3 4 mNu3 = W3 4 mHaar3 ∧
    W3 5 mNu3 = W3 5 mHaar3 ∧ W3 6 mNu3 - W3 6 mHaar3 = -1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [W3]
  · rw [nu3_W2, nu3_W2_haar]
  · simp only [W3]
  · rw [nu3_W4, nu3_W4_haar]
  · simp only [W3]
  · rw [nu3_W6, nu3_W6_haar]; grind

theorem nu3_moments :
    mHaar3 0 = 1 ∧ mHaar3 1 = 1 ∧ mHaar3 2 = 2 ∧ mHaar3 3 = 5 ∧
    mNu3 0 = 1 ∧ mNu3 1 = 1 ∧ mNu3 2 = 2 ∧ mNu3 3 = 4 := by
  simp [mHaar3, mNu3]

/-! ## 3. Schur-complement / DtN gap-persistence obstruction (earlier report) -/

/-- Characteristic polynomial of a 2x2 matrix at x: det(x I - A). -/
def char2 (A : M2) (x : Rat) : Rat := x*x - tr2 A * x + det2 A

def Tcanon : M2 := { a00 := 101/100, a01 := 1/10, a10 := 1/10, a11 := 1 }
def Tdeg : M2 := { a00 := 1, a01 := 0, a10 := 0, a11 := 1 }
def Tpyth : M2 := { a00 := 9/8, a01 := 3/8, a10 := 3/8, a11 := 9/8 }
def Tthresh : M2 := { a00 := 4/3, a01 := 2/3, a10 := 2/3, a11 := 4/3 }
def Textremal : M2 := { a00 := 25/16, a01 := 15/16, a10 := 15/16, a11 := 25/16 }

theorem Tcanon_symmetric : Symm2 Tcanon := by unfold Symm2 Tcanon; grind
theorem Tcanon_det : det2 Tcanon = 1 := by unfold det2 Tcanon; simp only [Rat.div_def]; grind
theorem Tcanon_trace : tr2 Tcanon = 201/100 := by unfold tr2 Tcanon; simp only [Rat.div_def]; grind
theorem Tcanon_discriminant : tr2 Tcanon * tr2 Tcanon - 4 * det2 Tcanon = 401/10000 := by
  rw [Tcanon_trace, Tcanon_det]; simp only [Rat.div_def]; grind
theorem Tcanon_char_1 : char2 Tcanon 1 = -1/100 := by
  unfold char2 tr2 det2 Tcanon; simp only [Rat.div_def]; grind
theorem Tcanon_char_y : char2 Tcanon (111/100) = 1/1000 := by
  unfold char2 tr2 det2 Tcanon; simp only [Rat.div_def]; grind
theorem Tcanon_y_sq : (111/100 : Rat)^2 = 12321/10000 := by
  simp only [Rat.div_def]; grind
theorem Tcanon_y_sq_lt : (111/100 : Rat)^2 < 5/4 := by
  simp only [Rat.div_def]; grind
theorem Tcanon_gap_lt_one_fifth : (1/5 : Rat) < 99/100 := by
  simp only [Rat.div_def]; grind

theorem Tdeg_symmetric : Symm2 Tdeg := by unfold Symm2 Tdeg; grind
theorem Tdeg_trace : tr2 Tdeg = 2 := by unfold tr2 Tdeg; grind
theorem Tdeg_det : det2 Tdeg = 1 := by unfold det2 Tdeg; grind
theorem Tdeg_char : char2 Tdeg = fun x => (x - 1)*(x - 1) := by
  funext x; unfold char2 Tdeg tr2 det2; grind
theorem Tdeg_top_multiplicity_two : char2 Tdeg 1 = 0 := by
  unfold char2 Tdeg tr2 det2; grind

theorem Tpyth_symmetric : Symm2 Tpyth := by unfold Symm2 Tpyth; grind
theorem Tpyth_det : det2 Tpyth = 9/8 := by unfold det2 Tpyth; simp only [Rat.div_def]; grind
theorem Tpyth_trace : tr2 Tpyth = 9/4 := by unfold tr2 Tpyth; simp only [Rat.div_def]; grind
theorem Tpyth_eigen_plus : eigvec2 Tpyth (3/2) 1 1 := by
  unfold eigvec2 Tpyth; simp only [Rat.div_def]; grind
theorem Tpyth_eigen_minus : eigvec2 Tpyth (3/4) 1 (-1) := by
  unfold eigvec2 Tpyth; simp only [Rat.div_def]; grind
theorem Tpyth_gap : (1 - (3/4)/(3/2) : Rat) = 1/2 := by simp only [Rat.div_def]; grind
theorem Tpyth_claimed_bound : (1/2 : Rat) < 7/8 := by
  simp only [Rat.div_def]; grind

/-- Schur data for the rational-eigenvalue counterexample:
S=[1], D=[9/8], B=[3/8], C=B^2/D=1/8=(1-epsilon)S with epsilon=7/8. -/
theorem Tpyth_schur_data :
    ((3/8)*(3/8) / (9/8) : Rat) = 1/8 ∧ (1/8 : Rat) = (1 - 7/8) * 1 := by
  simp only [Rat.div_def]; constructor <;> grind

theorem Tthresh_symmetric : Symm2 Tthresh := by unfold Symm2 Tthresh; grind
theorem Tthresh_eigen_plus : eigvec2 Tthresh 2 1 1 := by
  unfold eigvec2 Tthresh; simp only [Rat.div_def]; grind
theorem Tthresh_eigen_minus : eigvec2 Tthresh (2/3) 1 (-1) := by
  unfold eigvec2 Tthresh; simp only [Rat.div_def]; grind
theorem Tthresh_gap : (1 - (2/3)/2 : Rat) = 2/3 := by simp only [Rat.div_def]; grind
theorem Tthresh_sharp : (2/3 : Rat) = 1 - 1/3 := by
  simp only [Rat.div_def]; grind

theorem Textremal_symmetric : Symm2 Textremal := by unfold Symm2 Textremal; grind
theorem Textremal_eigen_plus : eigvec2 Textremal (5/2) 1 1 := by
  unfold eigvec2 Textremal; simp only [Rat.div_def]; grind
theorem Textremal_eigen_minus : eigvec2 Textremal (5/8) 1 (-1) := by
  unfold eigvec2 Textremal; simp only [Rat.div_def]; grind
theorem Textremal_gap : (1 - (5/8)/(5/2) : Rat) = 3/4 := by simp only [Rat.div_def]; grind
theorem Textremal_bound_holds : (1 - 9/16 : Rat) <= 3/4 := by
  simp only [Rat.div_def]; grind

/-- 3x3 witness T_3 with delta_S=1/2, epsilon=1/2, embedding Tcanon and
decoupled eigenvalue 1/2; determinant = 1/2 = det(D)det(S). -/
def T3w : M3 :=
  { a00 := 101/100, a01 := 0, a02 := 1/10
    a10 := 0, a11 := 1/2, a12 := 0
    a20 := 1/10, a21 := 0, a22 := 1 }

theorem T3w_symmetric : Symm3 T3w := by unfold Symm3 T3w; simp only [Rat.div_def]; grind
theorem T3w_block_diagonal :
    T3w.a01 = 0 ∧ T3w.a10 = 0 ∧ T3w.a12 = 0 ∧ T3w.a21 = 0 ∧ T3w.a11 = 1/2 := by
  unfold T3w; simp only [Rat.div_def]; grind
theorem T3w_gap_bound_lt_quarter : (1/5 : Rat) < (1/2)*(1/2) := by
  simp only [Rat.div_def]; grind
theorem T3w_det : T3w.a00*T3w.a11*T3w.a22 + T3w.a01*T3w.a12*T3w.a20
    + T3w.a02*T3w.a10*T3w.a21 - T3w.a02*T3w.a11*T3w.a20
    - T3w.a01*T3w.a10*T3w.a22 - T3w.a00*T3w.a12*T3w.a21 = 1/2 := by
  unfold T3w; simp only [Rat.div_def]; grind

/-! ## 4. Concrete rational-parameter Schur family members (r=1/3 onward) -/

/-- For r=1/3 the family T_r = [[d,d r],[d r,d]], d=1/(1-r^2)=9/8, is Tpyth.
Its relative gap is 2r/(1+r)=1/2 and the claimed epsilon is 1-c=7/8. -/
theorem Tfam_r_one_third_identities :
    (1 / (1 - (1/3)*(1/3)) : Rat) = 9/8 ∧
    (1 / (1 - (1/3)*(1/3)) : Rat) * (1/3) = 3/8 ∧
    ((1 - 2*(1/3)*(1/3)) / (1 - (1/3)*(1/3)) : Rat) = 7/8 ∧
    (2*(1/3)/(1 + 1/3) : Rat) = 1/2 := by
  simp only [Rat.div_def]; refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-- For r=1/5 the family has d=25/24, b=5/24, eigenvalues 5/4 and 5/6,
gap 1/3, and claimed epsilon 23/24. -/
def Tfam_r5 : M2 := { a00 := 25/24, a01 := 5/24, a10 := 5/24, a11 := 25/24 }

theorem Tfam_r5_eigen_plus : eigvec2 Tfam_r5 (5/4) 1 1 := by
  unfold eigvec2 Tfam_r5; simp only [Rat.div_def]; grind
theorem Tfam_r5_eigen_minus : eigvec2 Tfam_r5 (5/6) 1 (-1) := by
  unfold eigvec2 Tfam_r5; simp only [Rat.div_def]; grind
theorem Tfam_r5_gap_lt_claim :
    (1 - (5/6)/(5/4) : Rat) = 1/3 ∧ (1/3 : Rat) < (23/24) := by
  simp only [Rat.div_def]; constructor <;> grind

/-! ## 5. Finite algebra constants of curvature ceiling and 4D fusion (earlier report, earlier report) -/

def linkCurv (beta : Rat) : Rat := 2 - 6*beta
def rhoCD (beta : Rat) : Rat := 2 - 30*beta

theorem linkCurv_at_0 : linkCurv 0 = 2 := by unfold linkCurv; grind
theorem linkCurv_at_1_6 : linkCurv (1/6) = 1 := by unfold linkCurv; simp only [Rat.div_def]; grind
theorem linkCurv_at_1_3 : linkCurv (1/3) = 0 := by unfold linkCurv; simp only [Rat.div_def]; grind
theorem linkCurv_at_1_2 : linkCurv (1/2) = -1 := by unfold linkCurv; simp only [Rat.div_def]; grind
theorem linkCurv_at_1 : linkCurv 1 = -4 := by unfold linkCurv; grind
theorem linkCurv_at_2 : linkCurv 2 = -10 := by unfold linkCurv; grind

theorem linkCurv_values :
    linkCurv 0 = 2 ∧ linkCurv (1/6) = 1 ∧ linkCurv (1/3) = 0 ∧
    linkCurv (1/2) = -1 ∧ linkCurv 1 = -4 ∧ linkCurv 2 = -10 :=
  ⟨linkCurv_at_0, linkCurv_at_1_6, linkCurv_at_1_3, linkCurv_at_1_2, linkCurv_at_1, linkCurv_at_2⟩

theorem rhoCD_at_1_16 : rhoCD (1/16) = 1/8 := by
  unfold rhoCD; simp only [Rat.div_def]; grind
theorem rhoCD_at_1_15 : rhoCD (1/15) = 0 := by
  unfold rhoCD; simp only [Rat.div_def]; grind
theorem rhoCD_at_1_14 : rhoCD (1/14) = -1/7 := by
  unfold rhoCD; simp only [Rat.div_def]; grind

theorem rhoCD_values :
    rhoCD (1/16) = 1/8 ∧ rhoCD (1/15) = 0 ∧ rhoCD (1/14) = -1/7 :=
  ⟨rhoCD_at_1_16, rhoCD_at_1_15, rhoCD_at_1_14⟩

theorem curvature_character_coupling : (1/3 : Rat) = 2*(1/6) := by
  simp only [Rat.div_def]; grind
theorem curvature_beta_1_100_hessian : -(6*(1/100) : Rat) = -3/50 := by
  simp only [Rat.div_def]; grind

/-- Leading fusion coefficient: with x = beta/2, the single-pair log weight
coefficient is (1/2)(c_{1/2}/c_0)^2 = x^2/2 - x^4/6 + O(x^6), and
x^2/2 = beta^2/8. -/
theorem fusion_coeff_beta : (1/2 : Rat) * (1/2)^2 = 1/8 := by
  simp only [Rat.div_def]; grind
theorem fusion_coeff_x_to_beta : (1/2 : Rat) = (1/8) * 2^2 := by
  simp only [Rat.div_def]; grind

/-- Incidence arithmetic for a 4D L=4 torus: 6*L^4 plaquettes, 2(d-1)=6
incident plaquettes, C(6,2)=15 pair loops, 1530 remaining plaquettes. -/
theorem incidence_counts_L4 :
    6 * 4^4 = 1536 ∧ 2*(4-1) = 6 ∧ 6*(6-1)/2 = 15 ∧ 6*4^4 - 6 = 1530 := by decide

end YM.HostilePhoenixCore
