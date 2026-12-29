/-
  CharCore.lean - earlier report / Campaign report-C13 (T2_CHAR_RG): finite rational core.

  Self-contained Lean 4 core (import Init only; no Mathlib; no sorry/admit/axiom;
  no native_decide; no unsafe/partial/opaque).

  Canonical SU(2) Wilson character expansion (report-C13 DIRECTIVES items 8, 14):
    w_beta(U) = exp(beta cos theta) = sum_{n>=0} (n+1) c_n(beta) chi_n(U),
    c_n(beta) = 2 I_{n+1}(beta)/beta,
    t_n(beta) = (n+1) I_{n+1}(beta)/I_1(beta),  t_1 = 2 I_2/I_1, t_2 = 3 I_3/I_1,
    u(beta) = 2 I_1(beta)/beta - 1,  w_cube(beta) = 4 (I_2/I_1)^6 = t_1^6/16.

  Exact finite content (all numeric claims kernel-checked by `decide`):
    (A) SU(2) character-ring fusion and gauge-invariant multiplicities
        (seed convention 1,3,6,5 = 15; spin-label 1,3,9,15 = 28);
    (B) Clebsch-Gordan / Bessel binomial identity feeding c_n;
    (C) exact small-beta Taylor coefficients of t_1, t_2, u;
    (D) certified rational enclosures of I_m, t_1, t_2, u, w_cube by positive-term
        Bessel series with explicit geometric tail (Nat cross-multiplied Q pairs);
    (E) threshold bracket certificates (20 e u = 1; 78 e w_cube = 1) and
        specific positive-activity walls at beta = 11/5;
    (F) truncation-positivity tail certificates delta_N(beta) < 1;
    (G) fixed-order positivity wall q_1(pi) < 0 < q_2(pi) at beta = 11/5.

  Scope firewall: finite/rational arithmetic and finite enumeration only.  This
  file proves no actual 4D SU(2) Wilson secondary-tier theorem and no no-go statement;
  H1/H2/BP_loc/E/mass gap remain OPEN.  See REPORT.md for the analytic transfer
  lemmas (positive-series geometric tail, monotonicity of Bessel ratios).
-/

import Init

namespace CharCore

/-! ## A. Executable finite arithmetic and SU(2) character ring -/

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- Descending list `[n, n-1, ..., 0]` of length `n`. -/
def range : Nat → List Nat
  | 0 => []
  | n + 1 => n :: range n

def cnt (x : Nat) : List Nat → Nat
  | [] => 0
  | y :: ys => (if x = y then 1 else 0) + cnt x ys

def maxList : List Nat → Nat
  | [] => 0
  | x :: xs => xs.foldr max x

def sumSqCnts (L : List Nat) : Nat :=
  (range (maxList L + 1)).foldl (fun acc k => acc + cnt k L * cnt k L) 0

/-- Seed convention (n = 2j, dim n+1): chi_a * chi_b = sum_{k=0}^{min a b} chi_{a+b-2k}. -/
def fuseSeed (a b : Nat) : List Nat :=
  (range (min a b + 1)).map (fun k => a + b - 2 * k)

/-- Spin-label convention (dim 2j+1): chi_a * chi_b = sum_{c=|a-b|}^{a+b} chi_c. -/
def fuseSpin (a b : Nat) : List Nat :=
  (range (a + b + 1)).filter (fun c => decide (c + b ≥ a ∧ c + a ≥ b))

def tensorAll (step : Nat → Nat → List Nat) : List Nat → List Nat
  | [] => [0]
  | a :: rest =>
      let bs := tensorAll step rest
      bs.foldr (fun b acc => step a b ++ acc) []

/-- dim Inv(End(V_{a1}) ⊗ ... ⊗ End(V_{ak})) = sum_irrep (multiplicity)^2. -/
def invDim (step : Nat → Nat → List Nat) (labels : List Nat) : Nat :=
  sumSqCnts (tensorAll step labels)

def seedTable : List (List Nat × Nat) :=
  [ ([0,0,0], invDim fuseSeed [0,0,0])
  , ([1,0,0], invDim fuseSeed [1,0,0])
  , ([1,1,0], invDim fuseSeed [1,1,0])
  , ([1,1,1], invDim fuseSeed [1,1,1]) ]

def spinTable : List (List Nat × Nat) :=
  [ ([0,0,0], invDim fuseSpin [0,0,0])
  , ([1,0,0], invDim fuseSpin [1,0,0])
  , ([1,1,0], invDim fuseSpin [1,1,0])
  , ([1,1,1], invDim fuseSpin [1,1,1]) ]

theorem seed_000 : invDim fuseSeed [0,0,0] = 1 := by decide
theorem seed_100 : invDim fuseSeed [1,0,0] = 1 := by decide
theorem seed_110 : invDim fuseSeed [1,1,0] = 2 := by decide
theorem seed_111 : invDim fuseSeed [1,1,1] = 5 := by decide
theorem spin_000 : invDim fuseSpin [0,0,0] = 1 := by decide
theorem spin_100 : invDim fuseSpin [1,0,0] = 1 := by decide
theorem spin_110 : invDim fuseSpin [1,1,0] = 3 := by decide
theorem spin_111 : invDim fuseSpin [1,1,1] = 15 := by decide

theorem seed_total_15 :
    1 * invDim fuseSeed [0,0,0] + 3 * invDim fuseSeed [1,0,0]
  + 3 * invDim fuseSeed [1,1,0] + invDim fuseSeed [1,1,1] = 15 := by decide

theorem spin_total_28 :
    1 * invDim fuseSpin [0,0,0] + 3 * invDim fuseSpin [1,0,0]
  + 3 * invDim fuseSpin [1,1,0] + invDim fuseSpin [1,1,1] = 28 := by decide

theorem seedTable_eq : seedTable = [([0,0,0],1),([1,0,0],1),([1,1,0],2),([1,1,1],5)] := by decide
theorem spinTable_eq : spinTable = [([0,0,0],1),([1,0,0],1),([1,1,0],3),([1,1,1],15)] := by decide

/-! ## B. Clebsch-Gordan / Bessel binomial identity -/

/-- For m = n + 2k:  C(m,k) - C(m,k-1) = (n+1) m! / (k! (n+1+k)!). -/
def clebschTerm (n k : Nat) : Nat :=
  (n + 1) * fact (n + 2 * k) / (fact k * fact (n + 1 + k))

def clebschOK (n k : Nat) : Bool :=
  let m := n + 2 * k
  let lhs := choose m k - (if k = 0 then 0 else choose m (k - 1))
  (lhs == clebschTerm n k) && (lhs * (fact k * fact (n + 1 + k)) == (n + 1) * fact m)

def clebschTableOK : Bool :=
  (range 11).all (fun n => (range 9).all (fun k => clebschOK n k))

theorem clebsch_table_OK : clebschTableOK = true := by decide

theorem clebsch_sample_n5_k2 :
    choose 9 2 - choose 9 1 = clebschTerm 5 2 := by decide

/-! ## C. Certified rational interval enclosures (Nat cross-multiplied Q pairs) -/

abbrev Q := Nat × Nat

def qmul (x y : Q) : Q := (x.1 * y.1, x.2 * y.2)
def qadd (x y : Q) : Q := (x.1 * y.2 + y.1 * x.2, x.2 * y.2)

/-- `a/b < x`. -/
abbrev ltQ (a b : Nat) (x : Q) : Prop := a * x.2 < x.1 * b

/-- `x < a/b`. -/
abbrev qLt (x : Q) (a b : Nat) : Prop := x.1 * b < a * x.2

/-- `a/b < lo` and `hi < c/d`. -/
abbrev inBracket (lo hi : Q) (a b c d : Nat) : Prop :=
  a * lo.2 < lo.1 * b ∧ hi.1 * d < c * hi.2

/-- Denominator of Bessel term k: q^(m+2k) 2^(m+2k) k! (m+k)!. -/
def tden (m k q : Nat) : Nat :=
  q ^ (m + 2 * k) * 2 ^ (m + 2 * k) * fact k * fact (m + k)

/-- Lower partial sum numerator of I_m(p/q), common denominator tden m K q. -/
def bloNum (m K p q : Nat) : Nat :=
  let D := tden m K q
  (range K).foldl (fun acc k => acc + p ^ (m + 2 * k) * (D / tden m k q)) 0

def bloDen (m K _p q : Nat) : Nat := tden m K q

def fourQTerm (m K q : Nat) : Nat := 4 * q ^ 2 * (K + 1) * (m + K + 1)

/-- Delta = den*(1 - rho_K) > 0. -/
def hiDel (m K p q : Nat) : Nat := fourQTerm m K q - p ^ 2

def bhiDen (m K p q : Nat) : Nat := tden m K q * hiDel m K p q

def bhiNum (m K p q : Nat) : Nat :=
  bloNum m K p q * hiDel m K p q + p ^ (m + 2 * K) * fourQTerm m K q

/-- Enclosure of t_n(p/q) = (n+1) I_{n+1}/I_1, n >= 1. -/
def tnLo (n K p q : Nat) : Q :=
  ((n + 1) * bloNum (n + 1) K p q * bhiDen 1 K p q,
   bloDen (n + 1) K p q * bhiNum 1 K p q)

def tnHi (n K p q : Nat) : Q :=
  ((n + 1) * bhiNum (n + 1) K p q * bloDen 1 K p q,
   bhiDen (n + 1) K p q * bloNum 1 K p q)

/-- Enclosure of u(p/q) = 2 I_1(p/q)/(p/q) - 1. -/
def uLo (K p q : Nat) : Q :=
  (2 * q * bloNum 1 K p q - p * bloDen 1 K p q, p * bloDen 1 K p q)

def uHi (K p q : Nat) : Q :=
  (2 * q * bhiNum 1 K p q - p * bhiDen 1 K p q, p * bhiDen 1 K p q)

/-- Enclosure of w_cube(p/q) = 4 (I_2/I_1)^6 = t_1^6/16. -/
def wcLo (K p q : Nat) : Q :=
  let t := tnLo 1 K p q
  (t.1 ^ 6, 16 * t.2 ^ 6)

def wcHi (K p q : Nat) : Q :=
  let t := tnHi 1 K p q
  (t.1 ^ 6, 16 * t.2 ^ 6)

/-- Enclosure of e = sum_{j>=0} 1/j!: lo = partial through J-1, hi adds tail (J+1)/(J*J!). -/
def esumFact (J : Nat) : Nat :=
  (range J).foldl (fun acc j => acc + fact J / fact j) 0

def eLo (J : Nat) : Q := (esumFact J, fact J)

def eHi (J : Nat) : Q := (esumFact J * J + (J + 1), J * fact J)

/-- Enclosure of exp(x) for rational x = p/q > 0, common denominator q^(J-1)*(J-1)!. -/
def expLoNum (J p q : Nat) : Nat :=
  let D := q ^ (J - 1) * fact (J - 1)
  (range J).foldl (fun acc j => acc + p ^ j * (D / (q ^ j * fact j))) 0

def expLoDen (J _p q : Nat) : Nat := q ^ (J - 1) * fact (J - 1)

def expLoQ (J p q : Nat) : Q := (expLoNum J p q, expLoDen J p q)

def expHiQ (J p q : Nat) : Q :=
  (expLoNum J p q * J * (q * (J + 1) - p) + p ^ J * (J + 1),
   q ^ (J - 1) * fact J * (q * (J + 1) - p))

/-- 20 e * u upper and lower rational enclosures. -/
def fKPlo (K J p q : Nat) : Q := qmul (20, 1) (qmul (eLo J) (uLo K p q))
def fKPhi (K J p q : Nat) : Q := qmul (20, 1) (qmul (eHi J) (uHi K p q))

/-- 78 e * w_cube upper and lower rational enclosures. -/
def fCubLo (K J p q : Nat) : Q := qmul (78, 1) (qmul (eLo J) (wcLo K p q))
def fCubHi (K J p q : Nat) : Q := qmul (78, 1) (qmul (eHi J) (wcHi K p q))

/-- Geometric majorant sum_{j>=1} (N+j+1)^2 x^j at x = p/Qd, exact closed form. -/
def geomQ (N p Qd : Nat) : Q :=
  let d := Qd - p
  (p * (Qd + p) * Qd + 2 * (N + 1) * p * Qd * d + (N + 1) ^ 2 * p * d ^ 2, d ^ 3)

/-- Upper bound on c_N(beta) = 2 I_{N+1}(beta)/beta at beta = p/q. -/
def cNUpperQ (N K p q : Nat) : Q :=
  (2 * q * bhiNum (N + 1) K p q, p * bhiDen (N + 1) K p q)

/-- Certified rational upper bound on delta_N(beta) = e^beta sum_{n>N}(n+1)^2 c_n(beta). -/
def deltaUpperQ (N K J p q : Nat) : Q :=
  qmul (eHi J) (qmul (cNUpperQ N K p q) (geomQ N p (2 * q * (N + 2))))

/-! ## E. Kernel-checked certificates -/

-- (E1) Certified brackets at beta = 1, 2, 11/5
theorem u_at_1_bracket :
    inBracket (uLo 20 1 1) (uHi 20 1 1) 130318 1000000 130319 1000000 := by decide

theorem t1_at_1_bracket :
    inBracket (tnLo 1 20 1 1) (tnHi 1 20 1 1) 480386 1000000 480388 1000000 := by decide

theorem u_at_2_bracket :
    inBracket (uLo 20 2 1) (uHi 20 2 1) 5906 10000 5907 10000 := by decide

theorem u_at_2_gt_two_fifths : ltQ 2 5 (uLo 20 2 1) := by decide

theorem t1_at_11_5_bracket :
    inBracket (tnLo 1 20 11 5) (tnHi 1 20 11 5) 9289 10000 9290 10000 := by decide

theorem t2_at_11_5_bracket :
    inBracket (tnLo 2 20 11 5) (tnHi 2 20 11 5) 46647 100000 46648 100000 := by decide

theorem u_at_11_5_bracket :
    inBracket (uLo 20 11 5) (uHi 20 11 5) 74008 100000 74009 100000 := by decide

theorem wcube_at_11_5_bracket :
    inBracket (wcLo 20 11 5) (wcHi 20 11 5) 40165 1000000 40166 1000000 := by decide

theorem u_at_3_gt_seven_tenths : ltQ 7 10 (uLo 20 3 1) := by decide

-- (E2) KP single-plaquette threshold 20 e u = 1 bracket [0.382436596, 0.382436597]
-- beta_lo = 95609149/250000000 = 0.382436596, beta_hi = 382436597/1000000000
theorem beta_KP_left_below :
    qLt (fKPhi 16 16 95609149 250000000) 1 1 := by decide

theorem beta_KP_right_above :
    ltQ 1 1 (fKPlo 16 16 382436597 1000000000) := by decide

-- (E3) cube threshold 78 e w_cube = 1 bracket [1.402595540, 1.402595541]
-- beta_lo = 70129777/50000000 = 1.402595540, beta_hi = 1402595541/1000000000
theorem beta_cube_left_below :
    qLt (fCubHi 20 16 70129777 50000000) 1 1 := by decide

theorem beta_cube_right_above :
    ltQ 1 1 (fCubLo 20 16 1402595541 1000000000) := by decide

-- (E4) specific positive-activity walls at beta = 11/5 (scope-locked: specific majorants only)
theorem wall_20e_u_at_11_5_gt_40 : ltQ 40 1 (fKPlo 20 16 11 5) := by decide
theorem wall_78e_wcube_at_11_5_gt_17_2 : ltQ 17 2 (fCubLo 20 16 11 5) := by decide

-- (F) truncation-positivity tail certificates delta_N(beta) < 1
theorem delta_upper_N8_beta1_lt_1 : qLt (deltaUpperQ 8 20 16 1 1) 1 1 := by decide
theorem delta_upper_N8_beta2_lt_1 : qLt (deltaUpperQ 8 20 16 2 1) 1 1 := by decide
theorem delta_upper_N9_beta3_lt_1 : qLt (deltaUpperQ 9 20 16 3 1) 1 1 := by decide

-- (G) fixed-order positivity wall at beta = 11/5: q_1(pi) < 0 < q_2(pi)
/-- Upper bound of 2 t_1 exceeds 1  ==>  q_1(pi) = 1 - 2 t_1 < 0. -/
abbrev q1Neg (K p q : Nat) : Prop :=
  let t := tnHi 1 K p q
  t.2 < 2 * t.1

/-- Lower bound of 1 - 2 t_1 + 3 t_2 is positive. -/
abbrev q2Pos (K p q : Nat) : Prop :=
  let a := tnHi 1 K p q
  let b := tnLo 2 K p q
  a.2 * b.2 + 3 * b.1 * a.2 > 2 * a.1 * b.2

theorem q1_pi_neg_at_11_5 : q1Neg 20 11 5 := by decide
theorem q2_pi_pos_at_11_5 : q2Pos 20 11 5 := by decide

/-! ## H. Cleared-denominator Taylor-polynomial identities mod beta^21 -/

/-- Rational as (integer numerator, natural denominator). -/
abbrev QI := Int × Nat

def qmulQ (x y : QI) : QI := (x.1 * y.1, x.2 * y.2)

def qaddQ (x y : QI) : QI := (x.1 * (y.2 : Int) + y.1 * (x.2 : Int), x.2 * y.2)

def qeq (x y : QI) : Bool := x.1 * (y.2 : Int) == y.1 * (x.2 : Int)

def qzero : QI := (0, 1)

def listGet (l : List QI) (k : Nat) : QI := l.getD k qzero

/-- Ascending list [0, ..., n-1]. -/
def ascRange : Nat → List Nat
  | 0 => []
  | n + 1 => ascRange n ++ [n]

/-- Coefficient of x^m in the product of two coefficient lists. -/
def convCoeff (a b : List QI) (m : Nat) : QI :=
  (range (m + 1)).foldl (fun acc k => qaddQ acc (qmulQ (listGet a k) (listGet b (m - k)))) qzero

/-- J_1 = I_1(beta)/beta coefficient of beta^{2k}. -/
def j1Coef (k : Nat) : QI := (1, 2 ^ (1 + 2 * k) * fact k * fact (k + 1))

/-- J_2 = I_2(beta)/beta coefficient of beta^{1+2k}. -/
def j2Coef (k : Nat) : QI := (1, 2 ^ (2 + 2 * k) * fact k * fact (k + 2))

/-- J_3 = I_3(beta)/beta coefficient of beta^{2+2k}. -/
def j3Coef (k : Nat) : QI := (1, 2 ^ (3 + 2 * k) * fact k * fact (k + 3))

def t1Coef : List QI :=
  [ (1, 2), (-1, 48), (1, 768), (-1, 11520), (13, 2211840)
  , (-11, 27525120), (647, 23781703680), (-1133, 611529523200)
  , (43213, 342456532992000), (-777013, 90408524709888000) ]

def t2Coef : List QI :=
  [ (1, 8), (-1, 128), (1, 1920), (-13, 368640), (11, 4587520)
  , (-647, 3963617280), (1133, 101921587200), (-43213, 57076088832000)
  , (777013, 15068087451648000), (-2540291, 723268197679104000) ]

def uCoef : List QI :=
  [ (1, 8), (1, 192), (1, 9216), (1, 737280), (1, 88473600)
  , (1, 14863564800), (1, 3329438515200), (1, 958878292377600)
  , (1, 345196185255936000), (1, 151886321512611840000) ]

def j1List : List QI := (ascRange 10).map (fun k => j1Coef k)
def j2List : List QI := (ascRange 10).map (fun k => j2Coef k)
def j3List : List QI := (ascRange 10).map (fun k => j3Coef k)

/-- Coefficient of beta^{2m} in (I_1/beta) * t_1 equals coefficient in 2 I_2/beta. -/
def t1Check : Bool :=
  (range 10).all (fun m => qeq (convCoeff j1List t1Coef m) (qmulQ (2, 1) (listGet j2List m)))

/-- Coefficient of beta^{2m} in (I_1/beta) * t_2 equals coefficient in 3 I_3/beta. -/
def t2Check : Bool :=
  (range 10).all (fun m => qeq (convCoeff j1List t2Coef m) (qmulQ (3, 1) (listGet j3List m)))

/-- u coefficients equal 2*(J_1 coefficient) for k = 1..10. -/
def uCheck : Bool :=
  (range 10).all (fun j =>
    let k := j + 1
    qeq (listGet uCoef j) (qmulQ (2, 1) (j1Coef k)))

theorem t1_taylor_identity_mod_beta21 : t1Check = true := by decide
theorem t2_taylor_identity_mod_beta21 : t2Check = true := by decide
theorem u_taylor_identity_mod_beta21 : uCheck = true := by decide
theorem t1_coeff_beta3 : listGet t1Coef 1 = (-1, 48) := by decide
theorem t2_coeff_beta4 : listGet t2Coef 1 = (-1, 128) := by decide
theorem u_coeff_beta2 : listGet uCoef 0 = (1, 8) := by decide

/-! ## I. Rational wtilde_P bracket and root brackets for t_1, t_2, wtilde_P -/

/-- Enclosure of wtilde_P(p/q) = (p/q) exp(p/q)/(2 I_1(p/q)) - 1. -/
def wtildeLo (K J p q : Nat) : Q :=
  let e := expLoQ J p q
  let n := p * e.1 * bhiDen 1 K p q
  let d := 2 * q * e.2 * bhiNum 1 K p q
  (n - d, d)

def wtildeHi (K J p q : Nat) : Q :=
  let e := expHiQ J p q
  let n := p * e.1 * bloDen 1 K p q
  let d := 2 * q * e.2 * bloNum 1 K p q
  (n - d, d)

theorem wtilde_at_11_5_bracket :
    inBracket (wtildeLo 20 16 11 5) (wtildeHi 20 16 11 5) 4186 1000 4187 1000 := by decide

theorem beta_wtilde_left_below :
    qLt (wtildeHi 20 16 765528217 1000000000) 1 1 := by decide

theorem beta_wtilde_right_above :
    ltQ 1 1 (wtildeLo 20 16 765528218 1000000000) := by decide

theorem beta_t1_left_below :
    qLt (tnHi 1 24 2446918311 1000000000) 1 1 := by decide

theorem beta_t1_right_above :
    ltQ 1 1 (tnLo 1 24 2446918312 1000000000) := by decide

theorem beta_t2_left_below :
    qLt (tnHi 2 24 3906186964 1000000000) 1 1 := by decide

theorem beta_t2_right_above :
    ltQ 1 1 (tnLo 2 24 3906186965 1000000000) := by decide

end CharCore
