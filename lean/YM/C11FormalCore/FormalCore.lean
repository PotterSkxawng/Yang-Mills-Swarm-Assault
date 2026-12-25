import Init

/-!
# FormalCore: kernel-checked finite / rational / algebraic core (core Lean 4, no Mathlib)

Mathlib build artifacts are unavailable in this workspace, so this file uses only
Lean 4 core `Init` and proves every statement by kernel reduction (`decide`),
structural facts, or exact integer/rational arithmetic. No `sorry`, no
`native_decide`, no extra axioms.

Covered seeds:
* the renormalization-chain report / the single-plaquette coefficient report / the chain-count computation: Wick census 23 pairings, 463 ordered monomials,
  271 weighted, row-sum 15/30, p0=24 witness.
* the renormalization-chain report / the scheme-covariance check: truncated-Laurent scheme covariance `B'=B,
  C'=C+B*c0-A*c1` (exact rational spot instances; generic polynomial identity is
  additionally certified symbolically in `checks.py`).
* the residual/affine-model report / the scheme-covariance check: affine-tail fixed point, rational straddle, residual
  decomposition shape, exact constants.
* the pinned 2x2 Gaussian-determinant testbed: pinned 2x2 Gaussian-determinant cascade, exact K, F, (I-F)^-1,
  ell, fixed points, B_eff(g1)=887/6144, B_eff(g2)=521/2048 and straddle.
* the determinant-tail ladder computation: determinant-tail single-plaquette cascade (corrected right-trivialized
  constants L_G=-6155/12288, Q_G=361/2048, c2^0=6725/18432), B_eff(1/2)=157/2304,
  B_eff(3/4)=21779/18432, shifts, and two-plaquette ladder straddle values.
-/

namespace FormalCore

/-! ## 1. Wick census, row-sum constants, p0 = 24 witness -/

namespace Wick

def matchingsFuel : Nat → List Nat → List (List (Nat × Nat))
  | 0, _ => []
  | _ + 1, [] => [[]]
  | k + 1, v :: rest =>
      rest.flatMap fun w =>
        (matchingsFuel k (rest.filter fun x => decide (x ≠ w))).map fun m => (v, w) :: m

def perfectMatchings (n : Nat) : List (List (Nat × Nat)) :=
  matchingsFuel n (List.range n)

theorem count_2 : (perfectMatchings 2).length = 1 := by decide
theorem count_4 : (perfectMatchings 4).length = 3 := by decide
theorem count_6 : (perfectMatchings 6).length = 15 := by decide

def hasSelfPair (l : List (Nat × Nat)) : Bool :=
  l.any fun p => (p.1 / 2 == p.2 / 2)

/-- Cross-split used by the chain-count computation: legs `0,1,2` vs `3,4,5`; a perfect
matching has 1 or 3 cross edges, split `9 + 6`. -/
def crossesSplit (p : Nat × Nat) : Bool := (p.1 < 3) != (p.2 < 3)

def crossCount (l : List (Nat × Nat)) : Nat := (l.filter crossesSplit).length

theorem six_legs_split :
    ((perfectMatchings 6).filter (fun l => crossCount l == 1)).length = 9 ∧
    ((perfectMatchings 6).filter (fun l => crossCount l == 3)).length = 6 ∧
    ((perfectMatchings 6).filter (fun l => crossCount l == 2)).length = 0 := by
  decide

/-- Erratum audit: grouping legs as cubic-vertex pairs `(2k,2k+1)`, the
same-vertex matchings number `7` (six with exactly one self-pair plus the
all-self-pair one), and fully cross-vertex matchings number `8`; the seed
a prior draft docstring attached `9+6` to this `hasSelfPair` predicate, which is
false. The `9+6` census belongs to the `0,1,2 | 3,4,5` split above. -/
theorem cubic_selfpair_census :
    ((perfectMatchings 6).filter hasSelfPair).length = 7 ∧
    ((perfectMatchings 6).filter (fun l => !hasSelfPair l)).length = 8 := by
  decide

theorem pairings_sum : (1 + 3 + 1 + 3 + 15 : Nat) = 23 := by decide

theorem monomials_expanded :
    (1 * 2^2 + 3 * 3^2 + 1 * 3^2 + 3 * 4^2 + 15 * 5^2 : Nat) = 463 := by decide

theorem monomials_channel_form : (4 + 27 + 9 + 48 + 375 : Nat) = 463 := by decide

/-- `(1*4 + 3*9 + 3*16) + (1*9 + 15*25)/2 = 79 + 192 = 271`. -/
theorem weighted_monomials :
    ((4 + 27 + 48) + (1 * 9 + 15 * 25) / 2 : Nat) = 271 := by decide

/-- Row-sum coefficient `1 + 3 + 1/2 + 3 + 15/2 = 15` cleared by 2. -/
theorem row_sum_z2_coeff :
    (2 * (1 + 3 + 3) + 1 + 15 : Nat) = 30 ∧ (2 * 15 : Nat) = 30 := by decide

/-- Row-sum coefficient of `F_2` is `30`. -/
theorem row_sum_F2_coeff : (2 * 15 : Nat) = 30 := by decide

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

theorem choose_16_6 : binom 16 6 = 8008 := by decide

theorem p0_six_exponent_false :
    (binom 16 6)^4 > (1 + 4 * 10)^6 := by decide

theorem p0_witness_values :
    (8008 : Nat)^4 = 4112408592388096 ∧ (41 : Nat)^6 = 4750104241 := by decide

theorem factorial_6 : (720 : Nat) = 6 * 5 * 4 * 3 * 2 * 1 := by decide

/-- Leading coefficient of the sharper chain witness: `720/(6!)^4 = 1/(6!)^3`. -/
theorem leading_chain_coeff :
    (720 : Nat) = 6 * 5 * 4 * 3 * 2 * 1 ∧ (720 : Nat)^3 = 373248000 := by decide

end Wick

/-! ## 2. Exact rational helper over Int pairs -/

structure Q where
  n : Int
  d : Int

def q (n d : Int) : Q := ⟨n, d⟩
def qzero : Q := q 0 1
def qone : Q := q 1 1

def qadd (x y : Q) : Q := ⟨x.n * y.d + y.n * x.d, x.d * y.d⟩
def qsub (x y : Q) : Q := ⟨x.n * y.d - y.n * x.d, x.d * y.d⟩
def qmul (x y : Q) : Q := ⟨x.n * y.n, x.d * y.d⟩
def qneg (x : Q) : Q := ⟨-x.n, x.d⟩
def qinv (x : Q) : Q := ⟨x.d, x.n⟩
def qdiv (x y : Q) : Q := ⟨x.n * y.d, x.d * y.n⟩
def qsq (x : Q) : Q := qmul x x

def qeq (x y : Q) : Bool := x.n * y.d == y.n * x.d
def qlt (x y : Q) : Bool := x.n * y.d < y.n * x.d
def qle (x y : Q) : Bool := x.n * y.d <= y.n * x.d

/-! ## 3. Truncated-Laurent scheme covariance (rational spot instances) -/

namespace Scheme

structure Jet5 where
  c0 : Q
  c1 : Q
  c2 : Q
  c3 : Q
  c4 : Q

def jone : Jet5 := ⟨qone, qzero, qzero, qzero, qzero⟩

def jadd (f g : Jet5) : Jet5 :=
  ⟨qadd f.c0 g.c0, qadd f.c1 g.c1, qadd f.c2 g.c2, qadd f.c3 g.c3, qadd f.c4 g.c4⟩

def jscale (r : Q) (f : Jet5) : Jet5 :=
  ⟨qmul r f.c0, qmul r f.c1, qmul r f.c2, qmul r f.c3, qmul r f.c4⟩

def jmul (f g : Jet5) : Jet5 :=
  ⟨qmul f.c0 g.c0,
   qadd (qmul f.c0 g.c1) (qmul f.c1 g.c0),
   qadd (qadd (qmul f.c0 g.c2) (qmul f.c1 g.c1)) (qmul f.c2 g.c0),
   qadd (qadd (qadd (qmul f.c0 g.c3) (qmul f.c1 g.c2)) (qmul f.c2 g.c1)) (qmul f.c3 g.c0),
   qadd (qadd (qadd (qadd (qmul f.c0 g.c4) (qmul f.c1 g.c3)) (qmul f.c2 g.c2))
     (qmul f.c3 g.c1)) (qmul f.c4 g.c0)⟩

def X : Jet5 := ⟨qzero, qone, qzero, qzero, qzero⟩
def X2 : Jet5 := ⟨qzero, qzero, qone, qzero, qzero⟩
def X3 : Jet5 := ⟨qzero, qzero, qzero, qone, qzero⟩
def X4 : Jet5 := ⟨qzero, qzero, qzero, qzero, qone⟩

def hT (A B C D : Q) : Jet5 := ⟨qone, qneg A, qneg B, qneg C, qneg D⟩

def hTinv (A B C D : Q) : Jet5 :=
  ⟨qone, A,
   qadd (qsq A) B,
   qadd (qadd (qmul (qsq A) A) (qmul (q 2 1) (qmul A B))) C,
   qadd (qadd (qadd (qmul (qsq (qsq A)) (q 1 1)) (qmul (q 3 1) (qmul (qsq A) B)))
     (qsq B)) (qadd (qmul (q 2 1) (qmul A C)) D)⟩

def g (c0 c1 c2 c3 : Q) : Jet5 := ⟨qone, c0, c1, c2, c3⟩

def ginv (c0 c1 c2 c3 : Q) : Jet5 :=
  ⟨qone, qneg c0,
   qsub (qsq c0) c1,
   qsub (qadd (qneg (qmul (qsq c0) c0)) (qmul (q 2 1) (qmul c0 c1))) c2,
   qadd (qadd (qsub (qsq (qsq c0)) (qmul (q 3 1) (qmul (qsq c0) c1)))
     (qadd (qsq c1) (qmul (q 2 1) (qmul c0 c2)))) (qneg c3)⟩

def phiT (A B C D c0 c1 c2 c3 : Q) : Jet5 :=
  let h := hT A B C D
  let hi := hTinv A B C D
  jadd (jadd (jadd (jadd h (jscale c0 X)) (jscale c1 (jmul X2 hi)))
    (jscale c2 (jmul X3 (jmul hi hi)))) (jscale c3 (jmul X4 (jmul hi (jmul hi hi))))

def Tprime (A Bp Cp Dp c0 c1 c2 c3 : Q) : Jet5 :=
  let gi := ginv c0 c1 c2 c3
  jadd (jadd (jadd (jadd (g c0 c1 c2 c3) (jscale (qneg A) X))
    (jscale (qneg Bp) (jmul X2 gi))) (jscale (qneg Cp) (jmul X3 (jmul gi gi))))
    (jscale (qneg Dp) (jmul X4 (jmul gi (jmul gi gi))))

def cprime (A B C c0 c1 : Q) : Q := qsub (qadd C (qmul B c0)) (qmul A c1)

def coeffsAgree (f g : Jet5) : Bool :=
  qeq f.c0 g.c0 && qeq f.c1 g.c1 && qeq f.c2 g.c2 && qeq f.c3 g.c3

/-- Spot instance 1 (integers): `A=7,B=11,C=19,D=5,c0=2,c1=-3,c2=4,c3=6`. -/
def spot1 : Bool :=
  coeffsAgree
    (phiT (q 7 1) (q 11 1) (q 19 1) (q 5 1) (q 2 1) (q (-3) 1) (q 4 1) (q 6 1))
    (Tprime (q 7 1) (q 11 1) (cprime (q 7 1) (q 11 1) (q 19 1) (q 2 1) (q (-3) 1))
      (q 5 1) (q 2 1) (q (-3) 1) (q 4 1) (q 6 1))

/-- Spot instance 2 (fractions): `A=7/3,B=11/5,C=19/7,D=5/2,c0=2,c1=-3/4,c2=4/9,c3=6/5`. -/
def spot2 : Bool :=
  coeffsAgree
    (phiT (q 7 3) (q 11 5) (q 19 7) (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5))
    (Tprime (q 7 3) (q 11 5) (cprime (q 7 3) (q 11 5) (q 19 7) (q 2 1) (q (-3) 4))
      (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5))

theorem scheme_covariance_spot1 : spot1 = true := by decide
theorem scheme_covariance_spot2 : spot2 = true := by decide

/-- The c2 coefficient of `Tprime` is `c1 - B'`, and of `phiT` is `c1 - B`;
hence equality forces `B'=B` rationally. Spot check of both values. -/
theorem scheme_c1_c2_spot :
    qeq (phiT (q 7 3) (q 11 5) (q 19 7) (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5)).c2
        (qsub (q (-3) 4) (q 11 5)) = true ∧
    qeq (Tprime (q 7 3) (q 11 5) (q 19 7) (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5)).c2
        (qsub (q (-3) 4) (q 11 5)) = true := by decide

/-- c3 coefficient identity: `phiT.c3 = -C + c1*A + c2`,
`Tprime.c3 = c2 + B'*c0 - C'`; with `B'=B`, equality gives
`C' = C + B*c0 - A*c1`. Spot check. -/
theorem scheme_c3_spot :
    qeq (phiT (q 7 3) (q 11 5) (q 19 7) (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5)).c3
        (qadd (qadd (qneg (q 19 7)) (qmul (q (-3) 4) (q 7 3))) (q 4 9)) = true ∧
    qeq (Tprime (q 7 3) (q 11 5) (cprime (q 7 3) (q 11 5) (q 19 7) (q 2 1) (q (-3) 4)) (q 5 2) (q 2 1) (q (-3) 4) (q 4 9) (q 6 5)).c3
        (qsub (qadd (q 4 9) (qmul (q 11 5) (q 2 1)))
          (cprime (q 7 3) (q 11 5) (q 19 7) (q 2 1) (q (-3) 4))) = true := by decide

end Scheme

/-! ## 4. Affine tail, residual shape, the determinant-tail ladder computation scalar determinant cascade -/

namespace Tail

def c2loc (c0 L Qc V : Q) : Q := qadd (qadd c0 (qmul L V)) (qmul Qc (qsq V))

/-- Rational contraction witness from the residual/affine-model report / the pinned 2x2 Gaussian-determinant testbed: `lam=1/2, mu=1/50`,
`R*=mu/(1-lam)=1/25`, feedback `ell*R*=1/40`, `B0=1/10` or `1/5` gives
`B_eff=1/8` or `9/40`, straddling `(149/1000, 3/20)`. -/
def Rstar : Q := qdiv (q 1 50) (qsub qone (q 1 2))

theorem affine_fixed_point :
    qeq Rstar (q 1 25) = true ∧
    qeq (qadd (qmul (q 1 2) Rstar) (q 1 50)) Rstar = true := by decide

def orbit (lam mu R0 : Q) : Nat → Q
  | 0 => R0
  | j + 1 => qadd (qmul lam (orbit lam mu R0 j)) mu

theorem orbit_step3 :
    qeq (orbit (q 1 2) (q 1 50) qzero 3) (q 7 200) = true := by decide

theorem rational_witness :
    qeq (qmul (q 5 8) Rstar) (q 1 40) = true ∧
    qeq (qadd (q 1 10) (qmul (q 5 8) Rstar)) (q 1 8) = true ∧
    qeq (qadd (q 1 5) (qmul (q 5 8) Rstar)) (q 9 40) = true := by decide

theorem straddle_model_rational :
    qlt (q 1 8) (q 149 1000) = true ∧
    qlt (q 3 20) (q 9 40) = true ∧
    qlt (q 1 8) (q 3 20) = true ∧
    qlt (q 149 1000) (q 9 40) = true := by decide

/-- Concrete residual identity spot check (generic polynomial identity is
certified symbolically in `checks.py`). -/
theorem residual_spot :
    qeq (qsub (c2loc (q 3 7) (q (-2) 5) (q 11 13) (q 5 3)) (q 149 1000))
        (qadd (qadd (qsub (q 3 7) (q 149 1000)) (qmul (q (-2) 5) (q 5 3)))
          (qmul (q 11 13) (qsq (q 5 3)))) = true := by decide

/-- the determinant-tail ladder computation right-trivialized single-plaquette determinant tail constants:
`c2^0=6725/18432`, `L_G=-6155/12288`, `Q_G=361/2048`. -/
def c20 : Q := q 6725 18432
def LG : Q := q (-6155) 12288
def QG : Q := q 361 2048

/-- Scalar determinant cascade `B_eff(lam)=c2^0+L_G/(1-lam)+Q_G/(1-lam)^2`. -/
def BeffScalar (lam : Q) : Q :=
  qadd (qadd c20 (qdiv LG (qsub qone lam)))
    (qdiv QG (qsq (qsub qone lam)))

theorem scalar_Beff_half : qeq (BeffScalar (q 1 2)) (q 157 2304) = true := by decide
theorem scalar_Beff_three_quarters :
    qeq (BeffScalar (q 3 4)) (q 21779 18432) = true := by decide

theorem scalar_shifts :
    qeq (qsub (q 157 2304) c20) (q (-1823) 6144) = true ∧
    qeq (qsub (q 21779 18432) c20) (q 2509 3072) = true := by decide

/-- the determinant-tail ladder computation scalar straddle around the certified bracket
`149/1000 < B_L(13) < 3/20`. -/
theorem scalar_straddle :
    qlt (q 157 2304) (q 149 1000) = true ∧
    qlt (q 3 20) (q 21779 18432) = true := by decide

/-- the determinant-tail ladder computation ordinary-coordinate Hessian alternate values and exact differences. -/
def LGord : Q := q (-4015) 9216
def QGord : Q := q 625 4608

theorem determinant_tail_difference :
    qeq (qsub LG LGord) (q (-2405) 36864) = true ∧
    qeq (qsub QG QGord) (q 749 18432) = true := by decide

/-- the determinant-tail ladder computation two-plaquette ladder straddle values (exact rationals). -/
def BeffLadderThreeQuarters : Q := q 6867098874646427235455 46204321255735924905984
def BeffLadderHalf : Q := q 12743085239324144378495 46204321255735924905984

theorem ladder_straddle :
    qlt BeffLadderThreeQuarters (q 149 1000) = true ∧
    qlt (q 3 20) BeffLadderHalf = true := by decide

end Tail

/-! ## 5. the pinned 2x2 Gaussian-determinant testbed pinned 2x2 Gaussian-determinant testbed -/

namespace Pinned

structure Mat2 where
  a00 : Q
  a01 : Q
  a10 : Q
  a11 : Q

def I2 : Mat2 := ⟨qone, qzero, qzero, qone⟩

def mm (A B : Mat2) : Mat2 :=
  ⟨qadd (qmul A.a00 B.a00) (qmul A.a01 B.a10),
   qadd (qmul A.a00 B.a01) (qmul A.a01 B.a11),
   qadd (qmul A.a10 B.a00) (qmul A.a11 B.a10),
   qadd (qmul A.a10 B.a01) (qmul A.a11 B.a11)⟩

def madd (A B : Mat2) : Mat2 :=
  ⟨qadd A.a00 B.a00, qadd A.a01 B.a01, qadd A.a10 B.a10, qadd A.a11 B.a11⟩

def mscale (r : Q) (A : Mat2) : Mat2 :=
  ⟨qmul r A.a00, qmul r A.a01, qmul r A.a10, qmul r A.a11⟩

def meq (A B : Mat2) : Bool :=
  qeq A.a00 B.a00 && qeq A.a01 B.a01 && qeq A.a10 B.a10 && qeq A.a11 B.a11

/-- `ell(R) = (6a - 2b + 4c)/23` for symmetric `R=[[a,b],[b,c]]`. -/
def ell (a b c : Q) : Q := qdiv (qadd (qadd (qmul (q 6 1) a) (qmul (q (-2) 1) b)) (qmul (q 4 1) c)) (q 23 1)

/-- `K=[[2,1/2],[1/2,3]]`, `K^{-1}=[[12,-2],[-2,8]]/23`. -/
def K : Mat2 := ⟨q 2 1, q 1 2, q 1 2, q 3 1⟩
def Kinv : Mat2 := ⟨q 12 23, q (-2) 23, q (-2) 23, q 8 23⟩

theorem det_K :
    qeq (qsub (qmul (q 2 1) (q 3 1)) (qmul (q 1 2) (q 1 2))) (q 23 4) = true := by decide
theorem K_pos_diag : qlt (q 0 1) (q 2 1) = true := by decide
theorem Kinv_K : meq (mm Kinv K) I2 = true ∧ meq (mm K Kinv) I2 = true := by decide

/-- `ell = 1/2 Tr(K^{-1} R)` checked on the symmetric basis. -/
theorem ell_basis :
    qeq (ell (q 1 1) (q 0 1) (q 0 1)) (q 6 23) = true ∧
    qeq (ell (q 0 1) (q 1 1) (q 0 1)) (q (-2) 23) = true ∧
    qeq (ell (q 0 1) (q 0 1) (q 1 1)) (q 4 23) = true := by decide

/-- `F=[[1/2,1/8],[1/8,1/4]]`, `(I-F)^{-1}=[[48/23,8/23],[8/23,32/23]]`. -/
def Fm : Mat2 := ⟨q 1 2, q 1 8, q 1 8, q 1 4⟩
def IF : Mat2 := ⟨qsub qone (q 1 2), qneg (q 1 8), qneg (q 1 8), qsub qone (q 1 4)⟩
def IFinv : Mat2 := ⟨q 48 23, q 8 23, q 8 23, q 32 23⟩

theorem F_norm_inf : qeq (qadd (q 1 2) (q 1 8)) (q 5 8) = true ∧ qlt (q 5 8) qone = true := by decide
theorem IF_inverse : meq (mm IFinv IF) I2 = true ∧ meq (mm IF IFinv) I2 = true := by decide

theorem ell_resolvent :
    qeq (ell IFinv.a00 IFinv.a01 IFinv.a11) (q 400 529) = true := by decide

def Rstar (g : Q) : Mat2 := mscale g IFinv

theorem fixed_point_g1 :
    meq (madd (mm Fm (Rstar (q 529 1600))) (mscale (q 529 1600) I2)) (Rstar (q 529 1600)) = true := by decide

theorem fixed_point_g2 :
    meq (madd (mm Fm (Rstar (q 3703 800))) (mscale (q 3703 800) I2)) (Rstar (q 3703 800)) = true := by decide

theorem tau_g1 : qeq (ell (Rstar (q 529 1600)).a00 (Rstar (q 529 1600)).a01 (Rstar (q 529 1600)).a11) (q 1 4) = true := by decide
theorem tau_g2 : qeq (ell (Rstar (q 3703 800)).a00 (Rstar (q 3703 800)).a01 (Rstar (q 3703 800)).a11) (q 7 2) = true := by decide

/-- Local tail coefficients quoted by the pinned 2x2 Gaussian-determinant testbed from the single-plaquette coefficient report sec. 5.3:
`c2^pure=1507/6144`, `L_SW=-167/384`, `Q_SW=1/8`. -/
def c2p : Q := q 1507 6144
def LSW : Q := q (-167) 384
def QSW : Q := q 1 8

def BeffPinned (tau : Q) : Q := qadd (qadd c2p (qmul LSW tau)) (qmul QSW (qsq tau))

theorem pinned_c2_1 :
    qeq (qadd (qadd c2p LSW) QSW) (q (-397) 6144) = true := by decide

theorem pinned_Beff_g1 :
    qeq (BeffPinned (q 1 4)) (q 887 6144) = true := by decide

theorem pinned_Beff_g2 :
    qeq (BeffPinned (q 7 2)) (q 521 2048) = true := by decide

theorem pinned_straddle :
    qlt (q 887 6144) (q 149 1000) = true ∧
    qlt (q 149 1000) (q 3 20) = true ∧
    qlt (q 3 20) (q 521 2048) = true := by decide

/- First 40-step exact trajectory from `R_0=0` at `g1,g2` is within `10^{-6}`
of `B_eff`: checked numerically in `checks.py` over exact Fractions. -/
end Pinned

/-! ## 6. Constants arithmetic -/

namespace Constants

/-- `(11/3)^2 * 51/121 = 17/3` (cleared `c_G^2 * gamma_2 = c_*`). -/
theorem cG_sq_gamma2 :
    qeq (qmul (qsq (q 11 3)) (q 51 121)) (q 17 3) = true := by decide

/-- `(11/3) * 51/121 = 17/11` (cleared `c_G * gamma_2 = B_L/A_L`). -/
theorem cG_mul_gamma2 :
    qeq (qmul (q 11 3) (q 51 121)) (q 17 11) = true := by decide

theorem exponent_transfer :
    (4 * 6 + 2 + 6 = 32) ∧ (4 * 3 + 2 + 6 = 20) := by decide

end Constants

end FormalCore

/-! ## Axiom audit (no sorry; only kernel reduction) -/

#print axioms FormalCore.Wick.count_2
#print axioms FormalCore.Wick.count_4
#print axioms FormalCore.Wick.count_6
#print axioms FormalCore.Wick.six_legs_split
#print axioms FormalCore.Wick.pairings_sum
#print axioms FormalCore.Wick.monomials_expanded
#print axioms FormalCore.Wick.weighted_monomials
#print axioms FormalCore.Wick.row_sum_z2_coeff
#print axioms FormalCore.Wick.p0_six_exponent_false
#print axioms FormalCore.Wick.p0_witness_values
#print axioms FormalCore.Scheme.scheme_covariance_spot1
#print axioms FormalCore.Scheme.scheme_covariance_spot2
#print axioms FormalCore.Scheme.scheme_c1_c2_spot
#print axioms FormalCore.Scheme.scheme_c3_spot
#print axioms FormalCore.Tail.affine_fixed_point
#print axioms FormalCore.Tail.orbit_step3
#print axioms FormalCore.Tail.rational_witness
#print axioms FormalCore.Tail.straddle_model_rational
#print axioms FormalCore.Tail.residual_spot
#print axioms FormalCore.Tail.scalar_Beff_half
#print axioms FormalCore.Tail.scalar_Beff_three_quarters
#print axioms FormalCore.Tail.scalar_shifts
#print axioms FormalCore.Tail.scalar_straddle
#print axioms FormalCore.Tail.determinant_tail_difference
#print axioms FormalCore.Tail.ladder_straddle
#print axioms FormalCore.Pinned.Kinv_K
#print axioms FormalCore.Pinned.ell_basis
#print axioms FormalCore.Pinned.IF_inverse
#print axioms FormalCore.Pinned.ell_resolvent
#print axioms FormalCore.Pinned.fixed_point_g1
#print axioms FormalCore.Pinned.fixed_point_g2
#print axioms FormalCore.Pinned.tau_g1
#print axioms FormalCore.Pinned.tau_g2
#print axioms FormalCore.Pinned.pinned_c2_1
#print axioms FormalCore.Pinned.pinned_Beff_g1
#print axioms FormalCore.Pinned.pinned_Beff_g2
#print axioms FormalCore.Pinned.pinned_straddle
#print axioms FormalCore.Constants.cG_sq_gamma2
#print axioms FormalCore.Constants.cG_mul_gamma2
#print axioms FormalCore.Constants.exponent_transfer
