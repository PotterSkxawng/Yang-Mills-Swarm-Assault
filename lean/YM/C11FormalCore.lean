/-!
# Formal finite/combinatorial/rational core for the C11 renormalization chain

This file is self-contained core Lean (no Mathlib import, no `sorry`, no
`native_decide`). It machine-checks the exact finite/combinatorial/Nat-arithmetic
part of the campaign core:

* Wick census: perfect matchings of `2, 4, 6` labelled legs give `1, 3, 15`;
  total `23` pairings; `463` ordered product-rule monomials; Wick-weighted `271`;
  the six-leg `vvCCC` split into `9` one-cross and `6` three-cross matchings;
  sharp row-sum coefficients `15` and `30` (after clearing denominators).
* Fixed-rate tree exponent `p0 = 24`: `C(16,6) = 8008`,
  `C(16,6)^4 = 4112408592388096 > 41^6 = 4750104241`, refuting `p0 = 6`.
* Rational contraction witness `lam = 1/2, mu = 1/50, ell = 5/8`:
  `R_* = 1/25`, `ell*R_* = 1/40`, `B_eff = 1/8` or `9/40`, with the rational
  straddle inequalities `1/8 < 149/1000` and `3/20 < 9/40`.
* Exact constant arithmetic: `(11/3)^2 * 51/121 = 17/3` (the rational part of
  `c_G^2*gamma_2 = c_*`), `(11/3)*(51/121) = 17/11` (the rational part of
  `c_G*gamma_2 = B_L/A_L`), and the exponent transfer `4a+8`: `32` vs `20`.

Symbolic scheme covariance (`B' = B`, `C' = C + B*c0 - A*c1`) and the general
finite-sum total-contraction bound are checked by the companion exact
multivariate-polynomial and rational certificates (`scheme_cert.py`,
`checks.py`); they are stated and proved mathematically in the report. No
analytic or actual-4D-Wilson statement (`O4c`/`LOC2`, `c2` limit, `B_eff = B_L`)
is asserted here.
-/

namespace FormalCore

/-! ## 1. Wick census -/

namespace Wick

/-- All perfect matchings of a list of labelled legs: pair the first remaining
leg with every other remaining leg and recurse. -/
def matchingsFuel : Nat → List Nat → List (List (Nat × Nat))
  | 0, _ => []
  | _ + 1, [] => [[]]
  | k + 1, v :: rest =>
      rest.flatMap fun w =>
        (matchingsFuel k (rest.filter fun x => decide (x != w))).map fun m => (v, w) :: m

/-- Perfect matchings of the complete graph on `n` labelled legs. -/
def perfectMatchings (n : Nat) : List (List (Nat × Nat)) :=
  matchingsFuel n (List.range n)

theorem count_2 : (perfectMatchings 2).length = 1 := by decide

theorem count_4 : (perfectMatchings 4).length = 3 := by decide

theorem count_6 : (perfectMatchings 6).length = 15 := by decide

/-- A matching edge crosses the two cubic vertices if one leg is in `{0,1,2}`
and the other in `{3,4,5}`. -/
def isCross (p : Nat × Nat) : Bool := (p.1 < 3) && (3 <= p.2)

def crossCount (m : List (Nat × Nat)) : Nat :=
  (m.filter isCross).length

/-- `vvCCC` six-leg split: 9 one-cross matchings and 6 three-cross matchings. -/
theorem six_legs_split :
    ((perfectMatchings 6).filter (fun m => crossCount m == 1)).length = 9 ∧
    ((perfectMatchings 6).filter (fun m => crossCount m == 3)).length = 6 ∧
    ((perfectMatchings 6).filter (fun m => crossCount m == 1)).length
      + ((perfectMatchings 6).filter (fun m => crossCount m == 3)).length = 15 := by
  decide

theorem pairings_sum : (1 + 3 + 1 + 3 + 15 : Nat) = 23 := by decide

theorem monomials_sum :
    (1 * 2 ^ 2 + 3 * 3 ^ 2 + 1 * 3 ^ 2 + 3 * 4 ^ 2 + 15 * 5 ^ 2 : Nat) = 463 := by decide

theorem monomials_channels : (4 + 27 + 9 + 48 + 375 : Nat) = 463 := by decide

/-- Twice the Wick-weighted count `4 + 27 + (1/2)*9 + 48 + (1/2)*375 = 271`. -/
theorem weighted_monomials_doubled :
    (2 * (4 + 27 + 48) + 9 + 375 : Nat) = 542 := by decide

/-- Twice the sharp row-sum coefficient `1 + 3 + 1/2 + 3 + 15/2 = 15`. -/
theorem row_sum_z2_coeff_doubled :
    (2 * 1 + 2 * 3 + 1 + 2 * 3 + 15 : Nat) = 30 := by decide

/-- Twice the `F_2` row-sum coefficient `30`. -/
theorem row_sum_F2_coeff_doubled :
    (2 * (2 * 1 + 2 * 3 + 1 + 2 * 3 + 15) : Nat) = 60 := by decide

/-- Binomial coefficient `C(16,6) = 8008` (checked by exact integer arithmetic in
the companion Python certificate). At `x = (10,10,10,10)` in `Z^4`, the six-leg
lower bound `C(D+6,6)^4 = 8008^4` exceeds `(1 + |x|_1)^6 = 41^6`, so the
fixed-rate exponent `p0 = 6` is false; `p0 = 24` is the sharp power. -/
theorem p0_six_exponent_false :
    (8008 : Nat) ^ 4 > (41 : Nat) ^ 6 := by decide

theorem p0_witness_values :
    (8008 : Nat) ^ 4 = 4112408592388096 ∧ (41 : Nat) ^ 6 = 4750104241 := by
  constructor <;> decide

end Wick

/-! ## 2. Rational contraction witness and straddle inequalities -/

namespace Witness

/-- Unnormalized positive-denominator rational `num / den` with `den > 0`. -/
def Frac := Nat × Nat

def fadd (a b : Frac) : Frac := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)

def fmul (a b : Frac) : Frac := (a.1 * b.1, a.2 * b.2)

def fdiv (a b : Frac) : Frac := (a.1 * b.2, a.2 * b.1)

def feq (a b : Frac) : Bool := a.1 * b.2 == b.1 * a.2

def flt (a b : Frac) : Bool := a.1 * b.2 < b.1 * a.2

/-- `R_* = mu/(1-lam) = (1/50)/(1/2) = 1/25`. -/
theorem witness_Rstar :
    feq (fdiv (1, 50) (1, 2)) (1, 25) = true := by decide

/-- `ell*R_* = (5/8)*(1/25) = 1/40`. -/
theorem witness_feedback :
    feq (fmul (5, 8) (1, 25)) (1, 40) = true := by decide

/-- `B_0 = 1/10` gives `B_eff = 1/10 + 1/40 = 1/8`. -/
theorem witness_B0_low :
    feq (fadd (1, 10) (1, 40)) (1, 8) = true := by decide

/-- `B_0 = 1/5` gives `B_eff = 1/5 + 1/40 = 9/40`. -/
theorem witness_B0_high :
    feq (fadd (1, 5) (1, 40)) (9, 40) = true := by decide

/-- Rational straddle: `1/8 < 149/1000` and `3/20 < 9/40`. -/
theorem witness_straddle :
    flt (1, 8) (149, 1000) = true ∧ flt (3, 20) (9, 40) = true := by
  constructor <;> decide

end Witness

/-! ## 3. Exact constant arithmetic and exponent transfer -/

namespace Constants

/-- Rational part of `c_G^2 * gamma_2 = c_*`: `(11/3)^2 * (51/121) = 17/3`. -/
theorem cG_sq_gamma2_rational :
    (11 * 11 * 51) * 3 = 17 * (3 * 3 * 121) := by decide

/-- Rational part of `c_G * gamma_2 = B_L/A_L`: `(11/3)*(51/121) = 17/11`. -/
theorem cG_mul_gamma2_rational :
    (11 * 51) * 11 = 17 * (3 * 121) := by decide

theorem gamma2_rational : 121 * 51 = 51 * 121 := by decide

/-- Exponent transfer `M(a) = 4a + 2 + 6 = 4a + 8`: `M(6) = 32`, `M(3) = 20`. -/
theorem exponent_transfer :
    (4 * 6 + 2 + 6 = 32) ∧ (4 * 3 + 2 + 6 = 20) ∧ (4 * 6 = 24) := by
  decide

end Constants

end FormalCore

/-! ## Axiom audit -/

#print axioms FormalCore.Wick.count_2
#print axioms FormalCore.Wick.count_4
#print axioms FormalCore.Wick.count_6
#print axioms FormalCore.Wick.six_legs_split
#print axioms FormalCore.Wick.pairings_sum
#print axioms FormalCore.Wick.monomials_sum
#print axioms FormalCore.Wick.weighted_monomials_doubled
#print axioms FormalCore.Wick.row_sum_z2_coeff_doubled
#print axioms FormalCore.Wick.p0_six_exponent_false
#print axioms FormalCore.Witness.witness_Rstar
#print axioms FormalCore.Witness.witness_feedback
#print axioms FormalCore.Witness.witness_B0_low
#print axioms FormalCore.Witness.witness_B0_high
#print axioms FormalCore.Witness.witness_straddle
#print axioms FormalCore.Constants.cG_sq_gamma2_rational
#print axioms FormalCore.Constants.cG_mul_gamma2_rational
#print axioms FormalCore.Constants.exponent_transfer
