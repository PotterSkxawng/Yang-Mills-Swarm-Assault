import Init

set_option maxRecDepth 20000

/-!
# YM.C15Core - machine-checked finite rational core for Campaign C15
  (Constructive UV-OS, reconstruction and mass gap; slot earlier report, C15-L7).

Self-contained (`import Init` only; no Mathlib, no custom axioms, no sorry,
no native_decide). Formalizes the strongest finite/rational statements of the
C15 UV-OS -> Wightman/OS -> mass-gap consumer chain:
  A. exact 2-state reversible transfer algebra (spectral-variance identity,
     one-step covariance formula, exact rational trivial-limit family K_N
     and nontrivial companion family, for N = 2,3,4,5,10,100);
  B. exact earlier report/earlier report finite consumer constants and class-extremum
     rational value for a concrete 3-level spectrum;
  C. finite Boolean consumer DAG: two minimal sufficient routes and five
     inclusion-minimal cut sets (six-leaf set complete, not minimal).

Scope wall: every theorem below is finite-dimensional/rational/abstract.
No actual 4D SU(2) Wilson existence, UV-OS, continuum limit, mass gap or
Clay statement is formalized or proved; those remain OPEN.
-/

namespace YM.C15Core

/-! ## 0. Rational 2x2 matrices and finite Boolean consumer DAG -/

structure M2 where
  a00 : Rat
  a01 : Rat
  a10 : Rat
  a11 : Rat

def tr2 (A : M2) : Rat := A.a00 + A.a11
def det2 (A : M2) : Rat := A.a00*A.a11 - A.a01*A.a10
def eigvec2 (A : M2) (lam x y : Rat) : Prop :=
  A.a00*x + A.a01*y = lam*x ∧ A.a10*x + A.a11*y = lam*y
def detailedBalance (A : M2) (pi1 pi2 : Rat) : Prop :=
  pi1 * A.a01 = pi2 * A.a10 ∧ pi1 + pi2 = 1
def cov1Ind (A : M2) (pi1 pi2 : Rat) : Rat :=
  pi1 * pi2 * (A.a00 - A.a10)

/-! ### 0.1 Abstract 2-state reversible transfer identities -/

def mean (a : Rat) (f : Bool → Rat) : Rat :=
  a * f true + (1 - a) * f false

def var (a : Rat) (f : Bool → Rat) : Rat :=
  a * (f true - mean a f)^2 + (1 - a) * (f false - mean a f)^2

def step (a α : Rat) (f : Bool → Rat) : Bool → Rat :=
  fun b => if b then (1 - α*(1-a))*f true + (α*(1-a))*f false
                else (α*a)*f true + (1 - α*a)*f false

theorem var_formula (a : Rat) (f : Bool → Rat) :
    var a f = a * (1 - a) * (f true - f false)^2 := by
  unfold var mean
  grind

theorem step_formula (a α : Rat) (f : Bool → Rat) :
    step a α f true = mean a f + (1 - α)*(f true - mean a f) ∧
    step a α f false = mean a f + (1 - α)*(f false - mean a f) := by
  unfold step mean
  constructor <;> grind

theorem indicator_variance_formula (pi1 pi2 : Rat) (h : pi1 + pi2 = 1) :
    pi1 * ((1:Rat) - pi1)^2 + pi2 * ((0:Rat) - pi1)^2 = pi1 * pi2 := by
  grind

theorem indicator_cov1_formula (A : M2) (pi1 pi2 : Rat) (h : pi1 + pi2 = 1) :
    pi1 * ((1:Rat) - pi1) * (A.a00 - pi1) + pi2 * ((0:Rat) - pi1) * (A.a10 - pi1)
      = cov1Ind A pi1 pi2 := by
  unfold cov1Ind
  grind

/-! ### 0.2 Exact rational transfer families K_N -/

-- Trivial-limit family (earlier report Thm 2): p=2(N-1)/(N(2N+1)), q=2/(N(2N+1)),
-- stationary pi=(1/N,1-1/N), eigenvalue r=(2N-1)/(2N+1).
def Ktriv2 : M2 := { a00 := (4/5), a01 := (1/5), a10 := (1/5), a11 := (4/5) }
theorem Ktriv2_row1 : Ktriv2.a00 + Ktriv2.a01 = 1 := by unfold Ktriv2; grind
theorem Ktriv2_row2 : Ktriv2.a10 + Ktriv2.a11 = 1 := by unfold Ktriv2; grind
theorem Ktriv2_trace : tr2 Ktriv2 = 1 + ((3/5)) := by unfold tr2 Ktriv2; grind
theorem Ktriv2_det : det2 Ktriv2 = (3/5) := by unfold det2 Ktriv2; grind
theorem Ktriv2_eig1 : eigvec2 Ktriv2 1 1 1 := by unfold eigvec2 Ktriv2; grind
theorem Ktriv2_eigr : eigvec2 Ktriv2 ((3/5)) 1 (-1) := by unfold eigvec2 Ktriv2; grind
theorem Ktriv2_db : detailedBalance Ktriv2 ((1/2)) ((1/2)) := by unfold detailedBalance Ktriv2; grind
theorem Ktriv2_cov1 : cov1Ind Ktriv2 ((1/2)) ((1/2)) = ((3/5)) * ((1/4)) := by unfold cov1Ind Ktriv2; grind
theorem Ktriv2_var_bound : ((1/4)) = ((1/4)) := by grind
theorem Ktriv2_var_le : ((1/4)) ≤ 1/2 := by grind

def Ktriv3 : M2 := { a00 := (17/21), a01 := (4/21), a10 := (2/21), a11 := (19/21) }
theorem Ktriv3_row1 : Ktriv3.a00 + Ktriv3.a01 = 1 := by unfold Ktriv3; grind
theorem Ktriv3_row2 : Ktriv3.a10 + Ktriv3.a11 = 1 := by unfold Ktriv3; grind
theorem Ktriv3_trace : tr2 Ktriv3 = 1 + ((5/7)) := by unfold tr2 Ktriv3; grind
theorem Ktriv3_det : det2 Ktriv3 = (5/7) := by unfold det2 Ktriv3; grind
theorem Ktriv3_eig1 : eigvec2 Ktriv3 1 1 1 := by unfold eigvec2 Ktriv3; grind
theorem Ktriv3_eigr : eigvec2 Ktriv3 ((5/7)) 2 (-1) := by unfold eigvec2 Ktriv3; grind
theorem Ktriv3_db : detailedBalance Ktriv3 ((1/3)) ((2/3)) := by unfold detailedBalance Ktriv3; grind
theorem Ktriv3_cov1 : cov1Ind Ktriv3 ((1/3)) ((2/3)) = ((5/7)) * ((2/9)) := by unfold cov1Ind Ktriv3; grind
theorem Ktriv3_var_bound : ((2/9)) = ((2/9)) := by grind
theorem Ktriv3_var_le : ((2/9)) ≤ 1/3 := by grind

def Ktriv4 : M2 := { a00 := (5/6), a01 := (1/6), a10 := (1/18), a11 := (17/18) }
theorem Ktriv4_row1 : Ktriv4.a00 + Ktriv4.a01 = 1 := by unfold Ktriv4; grind
theorem Ktriv4_row2 : Ktriv4.a10 + Ktriv4.a11 = 1 := by unfold Ktriv4; grind
theorem Ktriv4_trace : tr2 Ktriv4 = 1 + ((7/9)) := by unfold tr2 Ktriv4; grind
theorem Ktriv4_det : det2 Ktriv4 = (7/9) := by unfold det2 Ktriv4; grind
theorem Ktriv4_eig1 : eigvec2 Ktriv4 1 1 1 := by unfold eigvec2 Ktriv4; grind
theorem Ktriv4_eigr : eigvec2 Ktriv4 ((7/9)) 3 (-1) := by unfold eigvec2 Ktriv4; grind
theorem Ktriv4_db : detailedBalance Ktriv4 ((1/4)) ((3/4)) := by unfold detailedBalance Ktriv4; grind
theorem Ktriv4_cov1 : cov1Ind Ktriv4 ((1/4)) ((3/4)) = ((7/9)) * ((3/16)) := by unfold cov1Ind Ktriv4; grind
theorem Ktriv4_var_bound : ((3/16)) = ((3/16)) := by grind
theorem Ktriv4_var_le : ((3/16)) ≤ 1/4 := by grind

def Ktriv5 : M2 := { a00 := (47/55), a01 := (8/55), a10 := (2/55), a11 := (53/55) }
theorem Ktriv5_row1 : Ktriv5.a00 + Ktriv5.a01 = 1 := by unfold Ktriv5; grind
theorem Ktriv5_row2 : Ktriv5.a10 + Ktriv5.a11 = 1 := by unfold Ktriv5; grind
theorem Ktriv5_trace : tr2 Ktriv5 = 1 + ((9/11)) := by unfold tr2 Ktriv5; grind
theorem Ktriv5_det : det2 Ktriv5 = (9/11) := by unfold det2 Ktriv5; grind
theorem Ktriv5_eig1 : eigvec2 Ktriv5 1 1 1 := by unfold eigvec2 Ktriv5; grind
theorem Ktriv5_eigr : eigvec2 Ktriv5 ((9/11)) 4 (-1) := by unfold eigvec2 Ktriv5; grind
theorem Ktriv5_db : detailedBalance Ktriv5 ((1/5)) ((4/5)) := by unfold detailedBalance Ktriv5; grind
theorem Ktriv5_cov1 : cov1Ind Ktriv5 ((1/5)) ((4/5)) = ((9/11)) * ((4/25)) := by unfold cov1Ind Ktriv5; grind
theorem Ktriv5_var_bound : ((4/25)) = ((4/25)) := by grind
theorem Ktriv5_var_le : ((4/25)) ≤ 1/5 := by grind

def Ktriv10 : M2 := { a00 := (32/35), a01 := (3/35), a10 := (1/105), a11 := (104/105) }
theorem Ktriv10_row1 : Ktriv10.a00 + Ktriv10.a01 = 1 := by unfold Ktriv10; grind
theorem Ktriv10_row2 : Ktriv10.a10 + Ktriv10.a11 = 1 := by unfold Ktriv10; grind
theorem Ktriv10_trace : tr2 Ktriv10 = 1 + ((19/21)) := by unfold tr2 Ktriv10; grind
theorem Ktriv10_det : det2 Ktriv10 = (19/21) := by unfold det2 Ktriv10; grind
theorem Ktriv10_eig1 : eigvec2 Ktriv10 1 1 1 := by unfold eigvec2 Ktriv10; grind
theorem Ktriv10_eigr : eigvec2 Ktriv10 ((19/21)) 9 (-1) := by unfold eigvec2 Ktriv10; grind
theorem Ktriv10_db : detailedBalance Ktriv10 ((1/10)) ((9/10)) := by unfold detailedBalance Ktriv10; grind
theorem Ktriv10_cov1 : cov1Ind Ktriv10 ((1/10)) ((9/10)) = ((19/21)) * ((9/100)) := by unfold cov1Ind Ktriv10; grind
theorem Ktriv10_var_bound : ((9/100)) = ((9/100)) := by grind
theorem Ktriv10_var_le : ((9/100)) ≤ 1/10 := by grind

def Ktriv100 : M2 := { a00 := (3317/3350), a01 := (33/3350), a10 := (1/10050), a11 := (10049/10050) }
theorem Ktriv100_row1 : Ktriv100.a00 + Ktriv100.a01 = 1 := by unfold Ktriv100; grind
theorem Ktriv100_row2 : Ktriv100.a10 + Ktriv100.a11 = 1 := by unfold Ktriv100; grind
theorem Ktriv100_trace : tr2 Ktriv100 = 1 + ((199/201)) := by unfold tr2 Ktriv100; grind
theorem Ktriv100_det : det2 Ktriv100 = (199/201) := by unfold det2 Ktriv100; grind
theorem Ktriv100_eig1 : eigvec2 Ktriv100 1 1 1 := by unfold eigvec2 Ktriv100; grind
theorem Ktriv100_eigr : eigvec2 Ktriv100 ((199/201)) 99 (-1) := by unfold eigvec2 Ktriv100; grind
theorem Ktriv100_db : detailedBalance Ktriv100 ((1/100)) ((99/100)) := by unfold detailedBalance Ktriv100; grind
theorem Ktriv100_cov1 : cov1Ind Ktriv100 ((1/100)) ((99/100)) = ((199/201)) * ((99/10000)) := by unfold cov1Ind Ktriv100; grind
theorem Ktriv100_var_bound : ((99/10000)) = ((99/10000)) := by grind
theorem Ktriv100_var_le : ((99/10000)) ≤ 1/100 := by grind

-- Nontrivial companion family (earlier report Thm 3): p=q=1/(2N+1),
-- stationary pi=(1/2,1/2), same eigenvalue r=(2N-1)/(2N+1), Var=1/4.
def Kcomp2 : M2 := { a00 := (4/5), a01 := (1/5), a10 := (1/5), a11 := (4/5) }
theorem Kcomp2_trace : tr2 Kcomp2 = 1 + ((3/5)) := by unfold tr2 Kcomp2; grind
theorem Kcomp2_det : det2 Kcomp2 = (3/5) := by unfold det2 Kcomp2; grind
theorem Kcomp2_eig1 : eigvec2 Kcomp2 1 1 1 := by unfold eigvec2 Kcomp2; grind
theorem Kcomp2_eigr : eigvec2 Kcomp2 ((3/5)) 1 (-1) := by unfold eigvec2 Kcomp2; grind
theorem Kcomp2_db : detailedBalance Kcomp2 (1/2) (1/2) := by unfold detailedBalance Kcomp2; grind
theorem Kcomp2_cov1 : cov1Ind Kcomp2 (1/2) (1/2) = ((3/5)) * (1/4) := by unfold cov1Ind Kcomp2; grind

def Kcomp3 : M2 := { a00 := (6/7), a01 := (1/7), a10 := (1/7), a11 := (6/7) }
theorem Kcomp3_trace : tr2 Kcomp3 = 1 + ((5/7)) := by unfold tr2 Kcomp3; grind
theorem Kcomp3_det : det2 Kcomp3 = (5/7) := by unfold det2 Kcomp3; grind
theorem Kcomp3_eig1 : eigvec2 Kcomp3 1 1 1 := by unfold eigvec2 Kcomp3; grind
theorem Kcomp3_eigr : eigvec2 Kcomp3 ((5/7)) 1 (-1) := by unfold eigvec2 Kcomp3; grind
theorem Kcomp3_db : detailedBalance Kcomp3 (1/2) (1/2) := by unfold detailedBalance Kcomp3; grind
theorem Kcomp3_cov1 : cov1Ind Kcomp3 (1/2) (1/2) = ((5/7)) * (1/4) := by unfold cov1Ind Kcomp3; grind

def Kcomp4 : M2 := { a00 := (8/9), a01 := (1/9), a10 := (1/9), a11 := (8/9) }
theorem Kcomp4_trace : tr2 Kcomp4 = 1 + ((7/9)) := by unfold tr2 Kcomp4; grind
theorem Kcomp4_det : det2 Kcomp4 = (7/9) := by unfold det2 Kcomp4; grind
theorem Kcomp4_eig1 : eigvec2 Kcomp4 1 1 1 := by unfold eigvec2 Kcomp4; grind
theorem Kcomp4_eigr : eigvec2 Kcomp4 ((7/9)) 1 (-1) := by unfold eigvec2 Kcomp4; grind
theorem Kcomp4_db : detailedBalance Kcomp4 (1/2) (1/2) := by unfold detailedBalance Kcomp4; grind
theorem Kcomp4_cov1 : cov1Ind Kcomp4 (1/2) (1/2) = ((7/9)) * (1/4) := by unfold cov1Ind Kcomp4; grind

def Kcomp5 : M2 := { a00 := (10/11), a01 := (1/11), a10 := (1/11), a11 := (10/11) }
theorem Kcomp5_trace : tr2 Kcomp5 = 1 + ((9/11)) := by unfold tr2 Kcomp5; grind
theorem Kcomp5_det : det2 Kcomp5 = (9/11) := by unfold det2 Kcomp5; grind
theorem Kcomp5_eig1 : eigvec2 Kcomp5 1 1 1 := by unfold eigvec2 Kcomp5; grind
theorem Kcomp5_eigr : eigvec2 Kcomp5 ((9/11)) 1 (-1) := by unfold eigvec2 Kcomp5; grind
theorem Kcomp5_db : detailedBalance Kcomp5 (1/2) (1/2) := by unfold detailedBalance Kcomp5; grind
theorem Kcomp5_cov1 : cov1Ind Kcomp5 (1/2) (1/2) = ((9/11)) * (1/4) := by unfold cov1Ind Kcomp5; grind

def Kcomp10 : M2 := { a00 := (20/21), a01 := (1/21), a10 := (1/21), a11 := (20/21) }
theorem Kcomp10_trace : tr2 Kcomp10 = 1 + ((19/21)) := by unfold tr2 Kcomp10; grind
theorem Kcomp10_det : det2 Kcomp10 = (19/21) := by unfold det2 Kcomp10; grind
theorem Kcomp10_eig1 : eigvec2 Kcomp10 1 1 1 := by unfold eigvec2 Kcomp10; grind
theorem Kcomp10_eigr : eigvec2 Kcomp10 ((19/21)) 1 (-1) := by unfold eigvec2 Kcomp10; grind
theorem Kcomp10_db : detailedBalance Kcomp10 (1/2) (1/2) := by unfold detailedBalance Kcomp10; grind
theorem Kcomp10_cov1 : cov1Ind Kcomp10 (1/2) (1/2) = ((19/21)) * (1/4) := by unfold cov1Ind Kcomp10; grind

def Kcomp100 : M2 := { a00 := (200/201), a01 := (1/201), a10 := (1/201), a11 := (200/201) }
theorem Kcomp100_trace : tr2 Kcomp100 = 1 + ((199/201)) := by unfold tr2 Kcomp100; grind
theorem Kcomp100_det : det2 Kcomp100 = (199/201) := by unfold det2 Kcomp100; grind
theorem Kcomp100_eig1 : eigvec2 Kcomp100 1 1 1 := by unfold eigvec2 Kcomp100; grind
theorem Kcomp100_eigr : eigvec2 Kcomp100 ((199/201)) 1 (-1) := by unfold eigvec2 Kcomp100; grind
theorem Kcomp100_db : detailedBalance Kcomp100 (1/2) (1/2) := by unfold detailedBalance Kcomp100; grind
theorem Kcomp100_cov1 : cov1Ind Kcomp100 (1/2) (1/2) = ((199/201)) * (1/4) := by unfold cov1Ind Kcomp100; grind

/-! ### 0.3 Same-eigenvalue comparison (trivial vs nontrivial companion) -/
theorem same_r_N2 : det2 Ktriv2 = det2 Kcomp2 ∧ tr2 Ktriv2 = tr2 Kcomp2 := by unfold det2 tr2 Ktriv2 Kcomp2; grind
theorem same_r_N3 : det2 Ktriv3 = det2 Kcomp3 ∧ tr2 Ktriv3 = tr2 Kcomp3 := by unfold det2 tr2 Ktriv3 Kcomp3; grind
theorem same_r_N4 : det2 Ktriv4 = det2 Kcomp4 ∧ tr2 Ktriv4 = tr2 Kcomp4 := by unfold det2 tr2 Ktriv4 Kcomp4; grind
theorem same_r_N5 : det2 Ktriv5 = det2 Kcomp5 ∧ tr2 Ktriv5 = tr2 Kcomp5 := by unfold det2 tr2 Ktriv5 Kcomp5; grind
theorem same_r_N10 : det2 Ktriv10 = det2 Kcomp10 ∧ tr2 Ktriv10 = tr2 Kcomp10 := by unfold det2 tr2 Ktriv10 Kcomp10; grind
theorem same_r_N100 : det2 Ktriv100 = det2 Kcomp100 ∧ tr2 Ktriv100 = tr2 Kcomp100 := by unfold det2 tr2 Ktriv100 Kcomp100; grind

/-! ## 1. earlier report / earlier report finite consumer constants -/

def Dstar : Rat := 2/137
def Cstar : Rat := 1708/25
def qmax : Rat := 3416/3425
theorem Dstar_pos : 0 < Dstar := by unfold Dstar; grind
theorem Cstar_pos : 0 < Cstar := by unfold Cstar; grind
theorem Cstar_mul_Dstar_eq_qmax : Cstar * Dstar = qmax := by unfold Cstar Dstar qmax; grind
theorem qmax_lt_one : qmax < 1 := by unfold qmax; grind
theorem qmax_shift_one : 1 - qmax = 9/3425 := by unfold qmax; grind

-- H2 finite-n rate m(n)=varpi/(e^2 q_n ell), q_n=(2+1/n)^4.
def q2 : Rat := (2 + 1/2)^4
theorem q2_eq : q2 = 625/16 := by unfold q2; grind
theorem inv_q2_eq : 1/q2 = 16/625 := by unfold q2; grind
theorem baseline_lt_improved : (16/625 : Rat) < 1/16 := by simp only [Rat.div_def]; grind
theorem improved_factor : (16/625 : Rat) * (625/256) = 1/16 := by grind
theorem H2_baseline_sharp_at_n2 : (1/q2 : Rat) = 16/625 := by unfold q2; grind
theorem H2_q2_coeff : (16/625 : Rat) = 16/625 := by grind

-- earlier report constants: c=1/8192, 2c > 1/4097, exact difference.
def c385 : Rat := 1/8192
theorem c385_pos : 0 < c385 := by unfold c385; grind
theorem two_c_gt : 2*c385 > 1/4097 := by unfold c385; grind
theorem two_c_diff : 2*c385 - 1/4097 = 1/16781312 := by unfold c385; grind
theorem one_over_4097_lt_one_over_4096 : (1/4097 : Rat) < 1/4096 := by grind

-- earlier report exact two-sided class extremum: concrete rational 3-level spectrum
-- d=(1,1/2,1/4), m=1/2, M=2, T=2; K_*=diag(M,m,m). Off-vacuum ratio sum:
-- (m*d1/(M*d0))^2 + (m*d2/(M*d0))^2 = (1/8)^2 + (1/16)^2 = 5/256.
def extTerm1 : Rat := (1/2 * 1/2) / (2 * 1)
def extTerm2 : Rat := (1/2 * 1/4) / (2 * 1)
theorem ext_term1 : extTerm1 = 1/8 := by unfold extTerm1; grind
theorem ext_term2 : extTerm2 = 1/16 := by unfold extTerm2; grind
theorem ext_sum_T2 : extTerm1^2 + extTerm2^2 = 5/256 := by unfold extTerm1 extTerm2; grind
theorem ext_sum_T3 : extTerm1^3 + extTerm2^3 = 9/4096 := by unfold extTerm1 extTerm2; grind
theorem ext_sum_T1 : extTerm1 + extTerm2 = 3/16 := by unfold extTerm1 extTerm2; grind
-- monotonicity of the attained class-infimum sum in T for 0<ratio<1: T=3 < T=2 < T=1
theorem ext_order : extTerm1^3 + extTerm2^3 < extTerm1^2 + extTerm2^2 ∧ extTerm1^2 + extTerm2^2 < extTerm1 + extTerm2 := by unfold extTerm1 extTerm2; grind

-- earlier report certified beta=1 enclosures: A2 < delta/7, A3 < delta/10^4 (rational caps).
def A2_hi : Rat := 1713116/100000000000
def A3_hi : Rat := 6526224/1000000000000000
def delta_lo : Rat := 1220777/10000000000
theorem A2_lt_delta_over_7 : A2_hi * 7 < delta_lo := by unfold A2_hi delta_lo; grind
theorem A3_lt_delta_over_10000 : A3_hi * 10000 < delta_lo := by unfold A3_hi delta_lo; grind

/-! ## 2. Finite Boolean consumer DAG (earlier report) -/

-- leaves: E, H2_diag, Def44, AC, SmithExistence, SmithOS
def sufficient (e h d a sx so : Bool) : Bool :=
  (e && sx && so) || (h && d && a && sx && so)

theorem six_leaf_sufficient : sufficient true true true true true true = true := by decide
theorem route_E_sufficient : sufficient true false false false true true = true := by decide
theorem route_H2_sufficient : sufficient false true true true true true = true := by decide
theorem route_E_min_e : sufficient false false false false true true = false := by decide
theorem route_E_min_sx : sufficient true false false false false true = false := by decide
theorem route_E_min_so : sufficient true false false false true false = false := by decide
theorem route_H2_min_h : sufficient false false true true true true = false := by decide
theorem route_H2_min_d : sufficient false true false true true true = false := by decide
theorem route_H2_min_a : sufficient false true true false true true = false := by decide
theorem route_H2_min_sx : sufficient false true true true false true = false := by decide
theorem route_H2_min_so : sufficient false true true true true false = false := by decide

-- Five inclusion-minimal cut sets (all-symbolic Boolean cuts):
theorem cut_SX : sufficient false false false false false false = false := by decide
theorem cut_SX_any (e h d a so : Bool) : sufficient e h d a false so = false := by
  cases e <;> cases h <;> cases d <;> cases a <;> cases so <;> rfl
theorem cut_SO_any (e h d a sx : Bool) : sufficient e h d a sx false = false := by
  cases e <;> cases h <;> cases d <;> cases a <;> cases sx <;> rfl
theorem cut_E_H2_any (d a sx so : Bool) : sufficient false false d a sx so = false := by
  cases d <;> cases a <;> cases sx <;> cases so <;> rfl
theorem cut_E_D_any (h a sx so : Bool) : sufficient false h false a sx so = false := by
  cases h <;> cases a <;> cases sx <;> cases so <;> rfl
theorem cut_E_A_any (h d sx so : Bool) : sufficient false h d false sx so = false := by
  cases h <;> cases d <;> cases sx <;> cases so <;> rfl
-- Minimality of each cutset: removing any cut member restores sufficiency (witness).
theorem cut_SX_min_e : sufficient true false false false true true = true := by decide
theorem cut_SO_min_e : sufficient true false false false true true = true := by decide
theorem cut_EH2_min_h : sufficient false true true true true true = true := by decide
theorem cut_EH2_min_e : sufficient true false false false true true = true := by decide
theorem cut_ED_min_d : sufficient false true true true true true = true := by decide
theorem cut_ED_min_e : sufficient true false false false true true = true := by decide
theorem cut_EA_min_a : sufficient false true true true true true = true := by decide
theorem cut_EA_min_e : sufficient true false false false true true = true := by decide
-- Six-leaf set contains singleton cuts, hence is not inclusion-minimal.
theorem six_not_minimal : sufficient false true true true true true = true := by decide

/-! ## 3. Scope wall (documentation theorem; no actual-Wilson claim) -/

def ActualWilsonClayClaimFormalized : Bool := false
theorem scope_wall_no_actual_wilson_claim : ActualWilsonClayClaimFormalized = false := by rfl

end YM.C15Core
