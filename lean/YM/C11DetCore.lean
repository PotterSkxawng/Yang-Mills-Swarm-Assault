/-
# Machine-checked rational / finite / algebraic core for C11

Self-contained Lean 4 core (Init only; no Mathlib, no `sorry`, no custom
`axiom`, no `native_decide`). It formalizes the NEW preceding-campaign
rational and finite cores not machine-checked earlier:

* C11-L6: full Gaussian-determinant channel arithmetic (cubic channel
  V_3 O_1 = -967/4608 load-bearing), exact pinned values L_det, Q_det,
  c2_det at m^2 = 1/2, 1, 2, sign non-universality, no-cubic truncation,
  B_eff(0) = 281/1152 > 3/20, exact cascade numerator formula and sample
  values, pinned 2x2 K/F inverse and rational straddle
  887/6144 < 149/1000 < 3/20 < 521/2048.
* C11-L3: N_chain(1) = 237686 > 2401, D=10 lower witness
  2816112748762511231 > 4112408592388096, leading ratio 720,
  simultaneous 15D diagonal saturation arithmetic.
* C11-L4/L5: printed noise-bound counterexample (actual 1/2 vs printed
  1/4), sharp p=1 recursion identity, hidden quadratic visibility exact
  W_4 = -13/12 and W_8 = -641/280, scale-section erratum values
  2,1/2,-1 vs 2,1,0, single-scalar residual witnesses report--report,
  neutral-quadratic history pair 9/100 vs 17/50, CE-1 geometric-factor
  witness (factor 2^n).

Every declaration is audited at the end by `#print axioms`.
-/

namespace C11Core

/-! ## Rational comparison helpers (cross-multiplied integers, positive denominators) -/

abbrev IQ := Int × Int

def iadd (a b : IQ) : IQ := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
def imul (a b : IQ) : IQ := (a.1 * b.1, a.2 * b.2)
def idiv (a b : IQ) : IQ := (a.1 * b.2, a.2 * b.1)
def ieq (a b : IQ) : Bool := a.1 * b.2 == b.1 * a.2
def ilt (a b : IQ) : Bool := a.1 * b.2 < b.1 * a.2

def Bcascade (t : IQ) : IQ :=
  iadd (1507, 6144) (iadd (imul (-653, 6144) t) (imul (967, 9216) (imul t t)))

/-! ## 1. C11-L6 Gaussian-determinant rational core -/

namespace Det

/-- Cubic channel V_3 O_1 load-bearing: 1909/18432 + (-967/4608) = -653/6144. -/
theorem L_det_m1 :
    ieq (iadd (1909, 18432) (-967, 4608)) (-653, 6144) = true := by decide

/-- c_2^det(m^2=1) = L_det + Q_det = -653/6144 + 967/9216 = -25/18432. -/
theorem c2_det_m1 :
    ieq (iadd (-653, 6144) (967, 9216)) (-25, 18432) = true := by decide

/-- Omitting the cubic channel gives the wrong positive value 427/2048. -/
theorem no_cubic_wrong :
    ieq (iadd (1909, 18432) (967, 9216)) (427, 2048) = true := by decide

/-- Pinned m^2=1: B_eff(0) = 1507/6144 - 653/6144 + 967/9216 = 281/1152. -/
theorem Beff_zero_m1 :
    ieq (iadd (1507, 6144) (iadd (-653, 6144) (967, 9216))) (281, 1152) = true := by decide

/-- Pinned m^2=1/2: L+Q = -3541/7776 + 2111/3888 = 227/2592. -/
theorem c2_det_half :
    ieq (iadd (-3541, 7776) (2111, 3888)) (227, 2592) = true := by decide

/-- Pinned m^2=2: L+Q = -38087/1990656 + 20425/995328 = 307/221184. -/
theorem c2_det_two :
    ieq (iadd (-38087, 1990656) (20425, 995328)) (307, 221184) = true := by decide

/-- Sign non-universality: positive at m^2=1/2, negative at m^2=1, positive at m^2=2. -/
theorem sign_nonuniversal :
    ilt (0, 1) (227, 2592) = true ∧
    ilt (-25, 18432) (0, 1) = true ∧
    ilt (0, 1) (307, 221184) = true := by decide

/-- 281/1152 > 3/20. -/
theorem Beff_zero_gt_3_20 : ilt (3, 20) (281, 1152) = true := by decide

/-- Derivative coefficient at t=1: -653/6144 + 2*(967/9216) = 1909/18432 > 0. -/
theorem cascade_deriv_coeff :
    ieq (iadd (-653, 6144) (imul (2, 1) (967, 9216))) (1909, 18432) = true := by decide

/-- Exact rational cascade values B_eff(lambda) = c2^0 + L t + Q t^2, t = 1/(1-lambda). -/
theorem cascade_lambda_zero :
    ieq (Bcascade (1, 1)) (281, 1152) = true := by decide
theorem cascade_lambda_quarter :
    ieq (Bcascade (4, 3)) (48125, 165888) = true := by decide
theorem cascade_lambda_half :
    ieq (Bcascade (2, 1)) (8339, 18432) = true := by decide
theorem cascade_lambda_three_quarter :
    ieq (Bcascade (4, 1)) (27629, 18432) = true := by decide
theorem cascade_lambda_nine_tenths :
    ieq (Bcascade (10, 1)) (178331, 18432) = true := by decide

/-- Exact cascade numerator identity for t = 1 + d/td:
B(t) = (4496 td^2 + 1909 d td + 1934 d^2) / (18432 td^2). -/
theorem cascade_num_formula (d td : Nat) :
    4521 * td ^ 2 + 1934 * (td + d) ^ 2 =
      4496 * td ^ 2 + 1959 * (td + d) * td + 1909 * d * td + 1934 * d ^ 2 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm,
    Nat.mul_left_comm, Nat.pow_two]
  simp only [← Nat.mul_assoc]
  generalize td * td = T
  generalize d * td = U
  generalize d * d = V
  omega

/-- Adj(K) check: K * adj(K) = 23 I for K = [[2,1/2],[1/2,3]],
adj(K) = [[12,-2],[-2,8]]. -/
theorem pinned_K_adj :
    (2 * 12 * 2 + 1 * (-2) = 23 * 2) ∧
    (2 * (-2) * 2 + 1 * 8 = 0) ∧
    (1 * 12 + 3 * (-2) * 2 = 0) ∧
    (1 * (-2) + 3 * 8 * 2 = 23 * 2) := by decide

/-- Pinned F inverse check: (I-F) = (1/8)[[4,-1],[-1,6]],
(I-F)^{-1} = (1/23)[[48,8],[8,32]]. -/
theorem pinned_F_inv :
    (4 * 48 + (-1) * 8 = 184) ∧
    (4 * 8 + (-1) * 32 = 0) ∧
    ((-1) * 48 + 6 * 8 = 0) ∧
    ((-1) * 8 + 6 * 32 = 184) := by decide

/-- ell((I-F)^{-1}) = (6*48 - 2*8 + 4*32)/529 = 400/529. -/
theorem pinned_ell_inv : (6 * 48 + (-2) * 8 + 4 * 32 = 400) := by decide

/-- Fixed-point couplings: g1=529/1600 gives tau*=1/4; g2=3703/800 gives tau*=7/2. -/
theorem pinned_tau_low :
    ieq (imul (400, 529) (529, 1600)) (1, 4) = true := by decide
theorem pinned_tau_high :
    ieq (imul (400, 529) (3703, 800)) (7, 2) = true := by decide

/-- Pinned single-plaquette B_eff values: 887/6144 and 521/2048. -/
theorem pinned_Beff_low :
    ieq (iadd (1507, 6144) (iadd (imul (-167, 384) (1, 4))
      (imul (1, 8) (imul (1, 4) (1, 4))))) (887, 6144) = true := by decide
theorem pinned_Beff_high :
    ieq (iadd (1507, 6144) (iadd (imul (-167, 384) (7, 2))
      (imul (1, 8) (imul (7, 2) (7, 2))))) (521, 2048) = true := by decide

/-- Pinned straddle: 887/6144 < 149/1000 < 3/20 < 521/2048. -/
theorem pinned_straddle :
    ilt (887, 6144) (149, 1000) = true ∧
    ilt (149, 1000) (3, 20) = true ∧
    ilt (3, 20) (521, 2048) = true := by decide

end Det

/-! ## 2. C11-L3 N_chain witness and 15D saturation arithmetic -/

namespace Chain

/-- N_chain(1) = sum_k C_k(1) k! S(6,k), C=(16,65,110,84,24,0),
surjection counts (1,62,540,1560,1800,720), equals 237686. -/
theorem N_chain_one :
    16 * 1 + 65 * 62 + 110 * 540 + 84 * 1560 + 24 * 1800 + 0 * 720 = 237686 := by
  decide

theorem N_chain_one_gt_old : 237686 > 7 ^ 4 := by decide
theorem old_D1_value : (7 : Nat) ^ 4 = 2401 := by decide

/-- D=10 lower witness strictly exceeds the old C(16,6)^4 = 4112408592388096. -/
theorem N_chain_ten_gt_old :
    (2816112748762511231 : Nat) > 4112408592388096 := by decide

/-- Leading coefficient ratio (1/(6!)^3)/(1/(6!)^4) = 6! = 720. -/
theorem leading_ratio : (6 * 5 * 4 * 3 * 2 * 1 : Nat) = 720 := by decide

/-- Simultaneous 15D diagonal saturation: per-coordinate
E[B^2+B^4+(1/2)(B+B^3)^2] = 1+3+(1/2)(1+6+15) = 15 (doubled form 30). -/
theorem diag_single_coordinate :
    2 * (1 + 3) + (1 + 6 + 15) = 2 * 15 := by decide

/-- Doubled channel coefficients qC,rCC,aaC,avCC,vvCCC:
2*1 + 2*3 + 1 + 2*3 + 15 = 30 = 2*15. -/
theorem diag_channels_doubled :
    2 * 1 + 2 * 3 + 1 + 2 * 3 + 15 = 30 := by decide

/-- Partial witnesses (cubic-only 15/2 D, q-only D/2) are strictly below 15D. -/
theorem diag_partial_strict : (15 : Nat) < 30 ∧ (1 : Nat) < 30 := by decide

end Chain

/-! ## 3. C11-L4/L5 finite noise, visibility, scale-section, residual, CE-1 cores -/

namespace Noise

/-- Printed-bound witness: c=(1/2,0), eps=(0,1,0), Delta0=0, u=(4,3,2).
Actual sum Delta0/u0 + Delta1/u1 + Delta2/u2 = 1/2. -/
theorem actual_weighted_sum :
    ieq (iadd (idiv (0, 1) (4, 1))
      (iadd (idiv (0, 1) (3, 1)) (idiv (1, 1) (2, 1)))) (1, 2) = true := by decide

/-- Printed bound right-hand side = (P1*eps1)/u2 = (1/2)/2 = 1/4. -/
theorem printed_bound_value :
    ieq (iadd (idiv (0, 1) (4, 1))
      (iadd (idiv (0, 1) (3, 1))
        (idiv (idiv (1, 2) (1, 1)) (2, 1)))) (1, 4) = true := by decide

/-- The printed bound 1/4 is strictly less than the actual value 1/2. -/
theorem printed_bound_false : ilt (1, 4) (1, 2) = true := by decide

/-- Sharp p=1 recursion numerator identity:
(1 - 1/(j+2)) * j/(j+1) + 1/(j+2) = (j+1)/(j+2). -/
theorem p1_delta_recurrence_numerator (j : Nat) :
    (j + 1) * j + (j + 1) = (j + 1) * (j + 1) := by
  rw [Nat.mul_add]
  simp

/-- Product recurrence P_j=1/(j+1): (1 - 1/(j+2)) * 1/(j+1) = 1/(j+2). -/
theorem p1_product_recurrence_numerator (j : Nat) :
    (j + 1) * 1 = 1 * (j + 1) := by
  rw [Nat.mul_one, Nat.one_mul]

end Noise

namespace Visibility

/-- Hidden quadratic visibility M=diag(1,-1), V_j=(j,(-1)^j):
W_4 = sum_{j<4} j(-1)^j/(5-j) = 0/5 - 1/4 + 2/3 - 3/2 = -13/12. -/
theorem W4_value :
    ieq (iadd (idiv (0, 1) (5, 1))
      (iadd (idiv (-1, 1) (4, 1))
        (iadd (idiv (2, 1) (3, 1)) (idiv (-3, 1) (2, 1))))) (-13, 12) = true := by decide

/-- Alternating formula at N=4: (-1)^4 (4 A_4 - B_4) with A_4=-13/60, B_4=13/60. -/
theorem W4_alternating_formula :
    ieq (iadd (imul (4, 1) (-13, 60)) (-13, 60)) (-13, 12) = true := by decide

/-- W_8 = sum_{j<8} j(-1)^j/(9-j) = -641/280. -/
theorem W8_value :
    ieq (iadd (idiv (0, 1) (9, 1))
      (iadd (idiv (-1, 1) (8, 1))
        (iadd (idiv (2, 1) (7, 1))
          (iadd (idiv (-3, 1) (6, 1))
            (iadd (idiv (4, 1) (5, 1))
              (iadd (idiv (-5, 1) (4, 1))
                (iadd (idiv (6, 1) (3, 1)) (idiv (-7, 1) (2, 1))))))))) (-641, 280) = true := by
  decide

/-- |W_8| > |W_4|, so the hidden-Q weighted sum grows with N. -/
theorem W_growth_witness : ilt (13, 12) (641, 280) = true := by decide

end Visibility

namespace ScaleSection

/-- Corrected seed values b-3*gamma*s at b=2, gamma=1/2, s=0,1,2: 2, 1/2, -1. -/
theorem corrected_values :
    ieq (iadd (2, 1) (imul (-3, 2) (0, 1))) (2, 1) = true ∧
    ieq (iadd (2, 1) (imul (-3, 2) (1, 1))) (1, 2) = true ∧
    ieq (iadd (2, 1) (imul (-3, 2) (2, 1))) (-1, 1) = true := by decide

/-- Prior printed values b-2*gamma*s at the same parameters: 2, 1, 0 (erratum). -/
theorem old_printed_values :
    ieq (iadd (2, 1) (imul (-1, 1) (0, 1))) (2, 1) = true ∧
    ieq (iadd (2, 1) (imul (-1, 1) (1, 1))) (1, 1) = true ∧
    ieq (iadd (2, 1) (imul (-1, 1) (2, 1))) (0, 1) = true := by decide

/-- Exact quadratic cocycle identity (expanded form):
b*t + g*s^2 - g*(s+t)^2 = b*t - g*s*t - g*s*t - g*t^2. -/
theorem cocycle_quadratic (b g s t : Int) :
    b * t + g * (s * s) - g * ((s + t) * (s + t)) =
      b * t - g * (s * t) - g * (s * t) - g * (t * t) := by
  simp only [Int.mul_add, Int.mul_comm]
  generalize s * s = SS
  generalize s * t = ST
  generalize t * t = TT
  omega

/-- Block coefficient b*t - 2*g*s*t - g*t^2 at t=s equals
b*s - 3*g*s^2 = s*(b - 3*g*s). -/
theorem block_section_identity (b g s : Int) :
    b * s - g * (s * s) - g * (s * s) - g * (s * s) =
      s * b - g * (s * s) - g * (s * s) - g * (s * s) := by
  simp only [Int.mul_comm]

end ScaleSection

namespace Residual

/-- report cancellation: R*=1/25, feedback=1/40, B0=1/10, B_eff=1/8;
both R1 (B0=1/8) and R3 (feedback=0) are false, yet delta0+delta_fb=0. -/
theorem W1_cancellation :
    ieq (imul (5, 8) (1, 25)) (1, 40) = true ∧
    ieq (iadd (1, 10) (1, 40)) (1, 8) = true ∧
    ieq (iadd (-1, 40) (1, 40)) (0, 1) = true ∧
    ieq (1, 10) (1, 8) = false ∧
    ieq (1, 40) (0, 1) = false := by decide

/-- report: R1 true, R3 false, B_eff=3/20 != 1/8. -/
theorem W2_R1_only :
    ieq (iadd (1, 8) (1, 40)) (3, 20) = true ∧
    ieq (3, 20) (1, 8) = false := by decide

/-- report: R*=1/50, ell=-1/50, q=1 gives feedback=0, R1 false, B_eff=23/200 != 1/8. -/
theorem W3_R3_only :
    ieq (idiv (1, 100) (1, 2)) (1, 50) = true ∧
    ieq (iadd (imul (-1, 50) (1, 50))
      (imul (1, 1) (imul (1, 50) (1, 50)))) (0, 1) = true ∧
    ieq (23, 200) (1, 8) = false := by decide

/-- report: both R1 and R3 true: feedback = 1/40 - 1/40 = 0, B_eff=1/8. -/
theorem W4_both :
    ieq (iadd (imul (5, 8) (1, 25))
      (imul (-125, 8) (imul (1, 25) (1, 25)))) (0, 1) = true ∧
    ieq (iadd (1, 8) (0, 1)) (1, 8) = true := by decide

/-- Neutral quadratic history model: B_eff(0)=9/100, B_eff(1/2)=17/50, straddling. -/
theorem neutral_histories :
    ieq (iadd (imul (3, 10) (3, 10)) (0, 1)) (9, 100) = true ∧
    ieq (iadd (imul (3, 10) (3, 10)) (imul (1, 2) (1, 2))) (17, 50) = true ∧
    ilt (9, 100) (17, 50) = true := by decide

end Residual

namespace CE1

/-- Printed CE-1 missing 2^n factor at n=1, j=3: geometric sum
1 + 1/2 + 1/4 = (1 - 1/8)/(1 - 1/2) = 2*(1-1/8) = 7/4, while printed 1-1/8 = 7/8. -/
theorem geometric_n1_j3 :
    ieq (iadd (1, 1) (iadd (1, 2) (1, 4))) (7, 4) = true ∧
    ieq (idiv (iadd (1, 1) (-1, 8)) (1, 2)) (7, 4) = true ∧
    ieq (imul (2, 1) (iadd (1, 1) (-1, 8))) (7, 4) = true ∧
    ilt (7, 8) (7, 4) = true := by decide

/-- Same factor at n=2 (lambda=3/4), j=3: sum = 37/16 = 4*(1-27/64), printed 37/64. -/
theorem geometric_n2_j3 :
    ieq (iadd (1, 1) (iadd (3, 4) (9, 16))) (37, 16) = true ∧
    ieq (idiv (iadd (1, 1) (-27, 64)) (1, 4)) (37, 16) = true ∧
    ieq (imul (4, 1) (iadd (1, 1) (-27, 64))) (37, 16) = true ∧
    ilt (37, 64) (37, 16) = true := by decide

end CE1

end C11Core

/-! ## Axiom audit: every declaration above -/

#print axioms C11Core.Det.L_det_m1
#print axioms C11Core.Det.c2_det_m1
#print axioms C11Core.Det.no_cubic_wrong
#print axioms C11Core.Det.Beff_zero_m1
#print axioms C11Core.Det.c2_det_half
#print axioms C11Core.Det.c2_det_two
#print axioms C11Core.Det.sign_nonuniversal
#print axioms C11Core.Det.Beff_zero_gt_3_20
#print axioms C11Core.Det.cascade_deriv_coeff
#print axioms C11Core.Det.cascade_lambda_zero
#print axioms C11Core.Det.cascade_lambda_quarter
#print axioms C11Core.Det.cascade_lambda_half
#print axioms C11Core.Det.cascade_lambda_three_quarter
#print axioms C11Core.Det.cascade_lambda_nine_tenths
#print axioms C11Core.Det.cascade_num_formula
#print axioms C11Core.Det.pinned_K_adj
#print axioms C11Core.Det.pinned_F_inv
#print axioms C11Core.Det.pinned_ell_inv
#print axioms C11Core.Det.pinned_tau_low
#print axioms C11Core.Det.pinned_tau_high
#print axioms C11Core.Det.pinned_Beff_low
#print axioms C11Core.Det.pinned_Beff_high
#print axioms C11Core.Det.pinned_straddle
#print axioms C11Core.Chain.N_chain_one
#print axioms C11Core.Chain.N_chain_one_gt_old
#print axioms C11Core.Chain.old_D1_value
#print axioms C11Core.Chain.N_chain_ten_gt_old
#print axioms C11Core.Chain.leading_ratio
#print axioms C11Core.Chain.diag_single_coordinate
#print axioms C11Core.Chain.diag_channels_doubled
#print axioms C11Core.Chain.diag_partial_strict
#print axioms C11Core.Noise.actual_weighted_sum
#print axioms C11Core.Noise.printed_bound_value
#print axioms C11Core.Noise.printed_bound_false
#print axioms C11Core.Noise.p1_delta_recurrence_numerator
#print axioms C11Core.Noise.p1_product_recurrence_numerator
#print axioms C11Core.Visibility.W4_value
#print axioms C11Core.Visibility.W4_alternating_formula
#print axioms C11Core.Visibility.W8_value
#print axioms C11Core.Visibility.W_growth_witness
#print axioms C11Core.ScaleSection.corrected_values
#print axioms C11Core.ScaleSection.old_printed_values
#print axioms C11Core.ScaleSection.cocycle_quadratic
#print axioms C11Core.ScaleSection.block_section_identity
#print axioms C11Core.Residual.W1_cancellation
#print axioms C11Core.Residual.W2_R1_only
#print axioms C11Core.Residual.W3_R3_only
#print axioms C11Core.Residual.W4_both
#print axioms C11Core.Residual.neutral_histories
#print axioms C11Core.CE1.geometric_n1_j3
#print axioms C11Core.CE1.geometric_n2_j3
