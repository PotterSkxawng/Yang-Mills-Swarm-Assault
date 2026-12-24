import Init

/-!
# YM.W39C17.CorrectedPartialSeries

Kernel-checked exact rational certificate for the report-337 F1 formalization lane
(Campaign C17).  Two independent finite cores are certified with `import Init`
only (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`):

1. `corr_eq_table`: the connected-odd corrected-partial coarse activity
   `E_corr = E_old_area<=18 + E_missing(cost<=16)` expanded in `beta` through
   degree 20.  It reproduces the legacy boundary-support table through beta^16
   and beta^18, and adds the nine report-441 missing even-spin monomials; its
   coefficients beta^10..beta^18 equal the report-321/326 corrected-partial
   values.  Scope: this is NOT the full connected-odd beta^18 (cost-18
   even-spin insertions and disconnected closed components are not included).
2. Exact corrected cost<=16 Borel jet integers from the explicit per-term
   table (each derived independently in `certify.py` from hypergeometric log
   coefficients and the product rule): Q0,Q1,Q2,G0,G1 totals and shifts.

The Bessel-ratio Q-pair engine follows the internal report-380/report-381 lineage
with attribution; CUT=21, corrected monomial assembly, tables, and all theorems
below are new in this module.
-/

namespace YM.W39C17

/-- Reduced rational pair: numerator `num`, positive denominator `den`. -/
structure Q where
  num : Int
  den : Nat
  deriving DecidableEq, Repr

def Q.norm (n : Int) (d : Nat) : Q :=
  if _h : d = 0 then ⟨n, 1⟩ else
    let g := Nat.gcd n.natAbs d
    if g = 0 then ⟨n, d⟩ else ⟨n / (Int.ofNat g), d / g⟩

def Q.zero : Q := ⟨0, 1⟩
def Q.one : Q := ⟨1, 1⟩

def Q.add (a b : Q) : Q :=
  Q.norm (a.num * (Int.ofNat b.den) + b.num * (Int.ofNat a.den)) (a.den * b.den)

def Q.neg (a : Q) : Q := ⟨-a.num, a.den⟩

def Q.mul (a b : Q) : Q :=
  Q.norm (a.num * b.num) (a.den * b.den)

def Q.inv (a : Q) : Q :=
  if _h : a.num = 0 then ⟨0, 1⟩
  else if 0 < a.num then ⟨Int.ofNat a.den, a.num.natAbs⟩
  else ⟨-(Int.ofNat a.den), a.num.natAbs⟩

/-- Truncation: exact modulo `beta^CUT` (even degrees 0..20). -/
def CUT : Nat := 21

abbrev S := List Q

def sget (s : S) (i : Nat) : Q := s.getD i Q.zero

def sone : S := Q.one :: List.replicate (CUT - 1) Q.zero

def sadd (a b : S) : S := List.zipWith Q.add a b

def szero : S := List.replicate CUT Q.zero

def ssum (l : List S) : S := l.foldl sadd szero

def sscale (q : Q) (a : S) : S := a.map (Q.mul q)

def smul (a b : S) : S :=
  (List.range CUT).map fun k =>
    (List.range (k + 1)).foldl
      (fun acc i => Q.add acc (Q.mul (sget a i) (sget b (k - i)))) Q.zero

def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k

/-- `I_m(beta)/beta^m = sum_k beta^{2k} / (2^{2k+m} k! (k+m)!). -/
def besselShifted (m : Nat) : S :=
  (List.range CUT).map fun i =>
    if i % 2 == 0 then
      let k := i / 2
      Q.norm 1 (2 ^ (i + m) * fact k * fact (k + m))
    else Q.zero

def invList (a : S) : Nat → S
  | 0 => []
  | k + 1 =>
    let prev := invList a k
    let c : Q :=
      if k = 0 then Q.inv (sget a 0)
      else
        let s := (List.range k).foldl
          (fun acc j => Q.add acc (Q.mul (sget a (j + 1)) (sget prev (k - 1 - j))))
          Q.zero
        Q.neg (Q.mul s (Q.inv (sget a 0)))
    prev ++ [c]

def serInv (a : S) : S := invList a CUT

def shiftUp (r : Nat) (a : S) : S :=
  (List.range CUT).map fun i => if i < r then Q.zero else sget a (i - r)

/-- `t_{m/2} = m * I_m / I_1`.  Note: `tParam 2 = rho_{1/2}`,
`tParam 3 = rho_1`, `tParam 4 = rho_{3/2}` in the report notation. -/
def tParam (m : Nat) : S :=
  let rat := smul (besselShifted m) (serInv (besselShifted 1))
  sscale (Q.norm m 1) (shiftUp (m - 1) rat)

def t : S := tParam 2
def t1 : S := tParam 3
def t32 : S := tParam 4

def T2 : S := smul t t
def T3 : S := smul T2 t
def T4 : S := smul T3 t
def T5 : S := smul T4 t
def T6 : S := smul T5 t
def T7 : S := smul T6 t
def T8 : S := smul T7 t
def T9 : S := smul T8 t
def T10 : S := smul T9 t
def T11 : S := smul T10 t
def T12 : S := smul T11 t
def T13 : S := smul T12 t
def T14 : S := smul T13 t
def T15 : S := smul T14 t
def T16 : S := smul T15 t
def T17 : S := smul T16 t
def T18 : S := smul T17 t
def U2 : S := smul t1 t1
def U3 : S := smul U2 t1
def U4 : S := smul U3 t1
def U5 : S := smul U4 t1
def U6 : S := smul U5 t1

/-- Legacy boundary-support expansion through area 16 plus cost-16 mixed A/B. -/
def old16 : S := ssum [
  sscale (Q.norm 1 8) T4,
  sscale (Q.norm 1 8) T8,
  sscale (Q.norm 21 32) T10,
  sscale (Q.norm 77 512) T12,
  sscale (Q.norm 89 64) T14,
  sscale (Q.norm 15007 4096) T16,
  sscale (Q.norm 10 81) (smul T4 U6),
  sscale (Q.norm 3 256) (smul T13 t32)]

/-- Legacy boundary-support expansion completed with area-18 all-half. -/
def old18 : S := sadd old16 (sscale (Q.norm 41081 16384) T18)

/-- Nine report-441 missing even-spin monomials (costs 10, 14, 16). -/
def missing : S := ssum [
  sscale (Q.norm 1 8) (smul T8 t1),
  sscale (Q.norm 1 32) (smul T10 U2),
  sscale (Q.norm 9 32) (smul T12 t1),
  sscale (Q.norm 2 81) (smul T4 U5),
  sscale (Q.norm 1 144) (smul T10 U3),
  sscale (Q.norm 7 48) (smul T12 U2),
  sscale (Q.norm 349 256) (smul T14 t1),
  sscale (Q.norm 1 108) (smul T8 U4),
  sscale (Q.norm 2 81) (smul (smul T3 U5) t32)]

/-- Corrected-partial connected-odd expansion (known sectors only). -/
def corr : S := sadd old18 missing

def old16Table : S := [
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 1, den := 128 },
  { num := 0, den := 1 },
  { num := -1, den := 768 },
  { num := 0, den := 1 },
  { num := 1, den := 1536 },
  { num := 0, den := 1 },
  { num := 509, den := 1105920 },
  { num := 0, den := 1 },
  { num := -165277, den := 849346560 },
  { num := 0, den := 1 },
  { num := 1515833, den := 11890851840 },
  { num := 0, den := 1 },
  { num := -3427667, den := 11415217766400 },
  { num := 0, den := 1 },
  { num := -2733896513, den := 136982613196800 },
  { num := 0, den := 1 },
  { num := 214536061307, den := 21917218111488000 }
]

def old18Table : S := [
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 1, den := 128 },
  { num := 0, den := 1 },
  { num := -1, den := 768 },
  { num := 0, den := 1 },
  { num := 1, den := 1536 },
  { num := 0, den := 1 },
  { num := 509, den := 1105920 },
  { num := 0, den := 1 },
  { num := -165277, den := 849346560 },
  { num := 0, den := 1 },
  { num := 1515833, den := 11890851840 },
  { num := 0, den := 1 },
  { num := -3427667, den := 11415217766400 },
  { num := 0, den := 1 },
  { num := -5694677477, den := 547930452787200 },
  { num := 0, den := 1 },
  { num := 57308804057, den := 21917218111488000 }
]

def missingTable : S := [
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 1, den := 16384 },
  { num := 0, den := 1 },
  { num := -19, den := 786432 },
  { num := 0, den := 1 },
  { num := 12631, den := 849346560 },
  { num := 0, den := 1 },
  { num := 65267, den := 13589544960 },
  { num := 0, den := 1 },
  { num := -12025021, den := 2283043553280 },
  { num := 0, den := 1 },
  { num := 7075507289, den := 3287582716723200 }
]

def corrTable : S := [
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 0, den := 1 },
  { num := 1, den := 128 },
  { num := 0, den := 1 },
  { num := -1, den := 768 },
  { num := 0, den := 1 },
  { num := 1, den := 1536 },
  { num := 0, den := 1 },
  { num := 1153, den := 2211840 },
  { num := 0, den := 1 },
  { num := -185797, den := 849346560 },
  { num := 0, den := 1 },
  { num := 1692667, den := 11890851840 },
  { num := 0, den := 1 },
  { num := 51396613, den := 11415217766400 },
  { num := 0, den := 1 },
  { num := -8580682517, den := 547930452787200 },
  { num := 0, den := 1 },
  { num := 313436557951, den := 65751654334464000 }
]

set_option maxRecDepth 200000

theorem old16_eq_table : old16 = old16Table := by decide
theorem old18_eq_table : old18 = old18Table := by decide
theorem missing_eq_table : missing = missingTable := by decide
theorem corr_eq_table : corr = corrTable := by decide

theorem old18_coeff_18 :
    sget old18 18 = Q.mk (-5694677477) 547930452787200 := by
  rw [old18_eq_table]; decide

theorem corr_coeff_18 :
    sget corr 18 = Q.mk (-8580682517) 547930452787200 := by
  rw [corr_eq_table]; decide

theorem corr_coeff_10_18 :
    sget corr 10 = Q.mk 1153 2211840 ∧
    sget corr 12 = Q.mk (-185797) 849346560 ∧
    sget corr 14 = Q.mk 1692667 11890851840 ∧
    sget corr 16 = Q.mk 51396613 11415217766400 ∧
    sget corr 18 = Q.mk (-8580682517) 547930452787200 := by
  rw [corr_eq_table]; decide

theorem missing_coeff_10 :
    sget missing 10 = Q.mk 1 16384 := by
  rw [missing_eq_table]; decide

/-- Per-term Borel jet quintuple `(Q0,Q1,Q2,G0,G1)` (coefficient of `1/pi`
for Q_N; integer part for G0,G1).  Derived in `certify.py` from the
hypergeometric log coefficients and product rule. -/
structure JT where
  q0 : Int
  q1 : Int
  q2 : Int
  g0 : Int
  g1 : Int
  deriving DecidableEq, Repr

def jtOld16 : List JT := [
  ⟨-16, -120, -165, 2, -12⟩,
  ⟨-512, -9984, -43680, 32, -384⟩,
  ⟨-13440, -342720, -2013480, 672, -10080⟩,
  ⟨-14784, -465696, -3434508, 616, -11088⟩,
  ⟨-637952, -23923200, -212318400, 22784, -478464⟩,
  ⟨-7683584, -334235904, -3467697504, 240112, -5762688⟩,
  ⟨-11520, -777600, -12042000, 1440, -43200⟩,
  ⟨-10752, -523008, -6161184, 384, -10368⟩
]
def jtArea18 : List JT := [
  ⟨-23662656, -1171301472, -13909204980, 657296, -17746992⟩
]
def jtMissing : List JT := [
  ⟨-1536, -43776, -286560, 96, -1536⟩,
  ⟨-5760, -248256, -2528712, 288, -6624⟩,
  ⟨-82944, -3331584, -31669056, 3456, -76032⟩,
  ⟨-768, -44160, -578160, 96, -2496⟩,
  ⟨-3840, -199296, -2462256, 192, -5184⟩,
  ⟨-129024, -6300672, -73368960, 5376, -139776⟩,
  ⟨-1876224, -86440320, -950089680, 67008, -1675200⟩,
  ⟨-3072, -170496, -2243520, 192, -5376⟩,
  ⟨-1536, -102144, -1629792, 192, -6144⟩
]

def sum0 (l : List JT) : Int := l.foldl (fun a x => a + x.q0) 0
def sum1 (l : List JT) : Int := l.foldl (fun a x => a + x.q1) 0
def sum2 (l : List JT) : Int := l.foldl (fun a x => a + x.q2) 0
def sumg0 (l : List JT) : Int := l.foldl (fun a x => a + x.g0) 0
def sumg1 (l : List JT) : Int := l.foldl (fun a x => a + x.g1) 0

/-- Corrected cost<=16 Borel jet integers. -/
theorem corrected16_jet :
    sum0 (jtOld16 ++ jtMissing) = -10477264 ∧
    sum1 (jtOld16 ++ jtMissing) = -457158936 ∧
    sum2 (jtOld16 ++ jtMissing) = -4768567617 ∧
    sumg0 (jtOld16 ++ jtMissing) = 342938 ∧
    sumg1 (jtOld16 ++ jtMissing) = -8234652 := by decide

/-- Corrected-partial (area<=18 legacy + missing cost<=16) Borel jet integers. -/
theorem corrected_partial_jet :
    sum0 (jtOld16 ++ jtArea18 ++ jtMissing) = -34139920 ∧
    sum1 (jtOld16 ++ jtArea18 ++ jtMissing) = -1628460408 ∧
    sum2 (jtOld16 ++ jtArea18 ++ jtMissing) = -18677772597 ∧
    sumg0 (jtOld16 ++ jtArea18 ++ jtMissing) = 1000234 ∧
    sumg1 (jtOld16 ++ jtArea18 ++ jtMissing) = -25981644 := by decide

/-- Missing-sector shift (old cost<=16 -> corrected cost<=16). -/
theorem missing_jet_shift :
    sum0 jtMissing = -2104704 ∧
    sum1 jtMissing = -96880704 ∧
    sum2 jtMissing = -1064856696 ∧
    sumg0 jtMissing = 76896 ∧
    sumg1 jtMissing = -1918368 := by decide

/-- No finite-order cancellation at corrected cost<=16: all three corrected
log/jet integers are strictly negative. -/
theorem corrected16_negative :
    sum0 (jtOld16 ++ jtMissing) < 0 ∧
    sum1 (jtOld16 ++ jtMissing) < 0 ∧
    sum2 (jtOld16 ++ jtMissing) < 0 := by decide

end YM.W39C17
