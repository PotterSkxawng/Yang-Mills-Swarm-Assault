import Init

set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

/-!
# YM.W51_197.C10Core - Campaign C10 finite/rational/algebraic core (report F1)

Pure `Init` Lean 4 module (no Mathlib, no `sorry`, no custom `axiom`, no
`native_decide`, no `unsafe`).  Every theorem is a closed rational, integer,
or finite-table identity/inequality.  No theorem here states anything about
the actual 4D SU(2) Wilson measure; `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`,
`E`, closed-support lattice positivity, the mass gap and Clay remain `OPEN`.

Groups of results:
* C10-L4 finite spin-network sign core: seam `S_8` positivity and values;
  exact Racah `6j` value `{1/2 1/2 0; 1/2 1/2 0} = -1/2` (`S=-2`, `D2=1/16`);
  pairing-basis coefficients `(+1/3,+1/3,-1/6,-1/6)` and their uniqueness;
  area-18 Möbius finite arithmetic (`V=22,E=40,F=18`, amplitude
  `-2^{V-E}=-1/262144`, `128=4*32` negative supports, `576=572+4`
  edge-manifold audit, cap `+1/65536`, six positive pair-XOR powers,
  `Q_0=-23,662,656`, lowering `4608`, `c_18=41081/16384>0`).
* C10-L5 finite-group thresholds: S3 sharp vertex table (`C=4/3`, `c*=3/4`,
  `Sigma w^2=9/8`), Z3 cyclotomic norm table (max `16/9`), Z4 exact squared
  bound certificate (`3/2` attained), Q8 one-hot boundary weights (`C=1`,
  `Sigma w^2=1`) with the rational counterexample core
  (`eta=919/10000`, `e*eta<1/4`, `4*(27182/10000)*(eta+eta^3/3)>1`).
* C10-L6 all-`n` strip-decimation nonclosure sign theorem: both leading
  mismatch coefficients `stripRes1 n` and `stripRes3 n` are strictly negative
  for every `n >= 2` (repairing the earlier report header/file statement gap).
* C10-L2/L7 supporting exact arithmetic: bent-loop residual `6 r_1^10`
  identity, 2D torus coefficient arithmetic is independently certified in
  `cert.py`.

Definitions of `dlt`, `lvc`, `T4n`, `fact`, `triOk`, `deltaSq`, `sgnRat`,
`racahTerm`, `sumRacah`, `racahSum`, `sixjD2` follow the internal seeds
earlier report (credited), and `wdotI`, `signVecs`, Q8 tables follow earlier report/earlier report.
-/

namespace YM.W51_197

/-! ## 0. Rational helpers -/

theorem sq_nonneg_rat (x : Rat) : 0 ≤ x * x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have h' : x ≤ 0 := by grind
    have h2 : 0 ≤ -x := by grind
    have h3 := Rat.mul_nonneg h2 h2
    grind

/-- If `0 ≤ x < 1` then `x^n < 1` for every positive `n`. -/
theorem rat_pow_lt_one {x : Rat} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∀ {n : Nat}, 0 < n → x ^ n < 1
  | 0, h => by cases h
  | 1, _ => by simpa using hx1
  | n + 2, _ => by
      have ih : x ^ (n + 1) < 1 := rat_pow_lt_one hx0 hx1 (by omega)
      have hpow0 : 0 ≤ x ^ (n + 1) := Rat.pow_nonneg (a := x) (n := n + 1) hx0
      have hxle : x ≤ 1 := Rat.le_of_lt hx1
      rw [Rat.pow_succ]
      have hm : x ^ (n + 1) * x ≤ x ^ (n + 1) * 1 :=
        Rat.mul_le_mul_of_nonneg_left hxle hpow0
      have hle : x ^ (n + 1) * x ≤ x ^ (n + 1) := by grind
      grind

/-- Division positivity helper. -/
theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

/-! ## 1. C10-L4: seam S8 positivity and exact values -/

/-- Seam `S_8` amplitude for spin dimensions `dj=2j+1`, `dk=2k+1`:
`min(dj,dk)/(dj^4 dk^4)`. -/
def s8Amp (dj dk : Rat) : Rat :=
  (if dj ≤ dk then dj else dk) / (dj ^ 4 * dk ^ 4)

theorem s8Amp_pos {dj dk : Rat} (hdj : 0 < dj) (hdk : 0 < dk) :
    0 < s8Amp dj dk := by
  unfold s8Amp
  have hden : 0 < dj ^ 4 * dk ^ 4 :=
    Rat.mul_pos (Rat.pow_pos (a := dj) (n := 4) hdj) (Rat.pow_pos (a := dk) (n := 4) hdk)
  by_cases h : dj ≤ dk
  · simp [h]
    exact rat_div_pos hdj hden
  · simp [h]
    exact rat_div_pos hdk hden

theorem s8_values :
    s8Amp 2 2 = (1 : Rat) / 128 ∧
    s8Amp 3 2 = (1 : Rat) / 648 ∧
    s8Amp 3 3 = (1 : Rat) / 2187 ∧
    s8Amp 4 2 = (1 : Rat) / 2048 ∧
    s8Amp 5 2 = (1 : Rat) / 5000 := by
  unfold s8Amp
  constructor
  · grind
  · constructor
    · grind
    · constructor
      · grind
      · constructor <;> grind

/-! ## 2. C10-L4: exact Racah 6j `{1/2 1/2 0; 1/2 1/2 0} = -1/2` -/

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def triOk (a b c : Nat) : Bool :=
  (a + b + c) % 2 == 0 && a + b ≥ c && b + c ≥ a && c + a ≥ b

def deltaSq (a b c : Nat) : Rat :=
  if triOk a b c then
    (((fact ((a + b - c) / 2) * fact ((a - b + c) / 2)
        * fact ((b + c - a) / 2) : Nat)) : Rat)
      / ((fact ((a + b + c) / 2 + 1) : Nat) : Rat)
  else 0

def sgnRat (z : Nat) : Rat := if z % 2 == 0 then 1 else -1

def racahTerm (A B C D E F z : Nat) : Rat :=
  let d1 := (A + B + C) / 2
  let d2 := (A + E + F) / 2
  let d3 := (D + B + F) / 2
  let d4 := (D + E + C) / 2
  let e1 := (A + B + D + E) / 2
  let e2 := (B + C + E + F) / 2
  let e3 := (A + C + D + F) / 2
  if z ≥ d1 ∧ z ≥ d2 ∧ z ≥ d3 ∧ z ≥ d4 ∧ e1 ≥ z ∧ e2 ≥ z ∧ e3 ≥ z then
    sgnRat z * ((fact (z + 1) : Nat) : Rat)
      / (((fact (z - d1) * fact (z - d2) * fact (z - d3) * fact (z - d4)
          * fact (e1 - z) * fact (e2 - z) * fact (e3 - z) : Nat)) : Rat)
  else 0

def sumRacah (A B C D E F z zmax : Nat) : Nat → Rat
  | 0 => 0
  | fuel + 1 =>
      if z ≤ zmax then racahTerm A B C D E F z + sumRacah A B C D E F (z + 1) zmax fuel
      else 0

def racahSum (A B C D E F : Nat) : Rat :=
  let zmin := max (max ((A + B + C) / 2) ((A + E + F) / 2))
      (max ((D + B + F) / 2) ((D + E + C) / 2))
  let zmax := min (min ((A + B + D + E) / 2) ((A + C + D + F) / 2))
      ((B + C + E + F) / 2)
  sumRacah A B C D E F zmin zmax (zmax + 1)

def sixjD2 (A B C D E F : Nat) : Rat :=
  deltaSq A B C * deltaSq A E F * deltaSq D B F * deltaSq D E C

/-- `{1/2 1/2 0; 1/2 1/2 0} = -1/2`: Racah sum `S=-2`, `D2=1/16`, so
`6j = S * sqrt(D2) = -2 * (1/4) = -1/2`. -/
theorem sixj_half_half_0_neg :
    racahSum 1 1 0 1 1 0 = -2 ∧
    sixjD2 1 1 0 1 1 0 = (1 : Rat) / 16 ∧
    (racahSum 1 1 0 1 1 0) ^ 2 * sixjD2 1 1 0 1 1 0 = (1 : Rat) / 4 ∧
    (racahSum 1 1 0 1 1 0) < 0 := by
  have hS : racahSum 1 1 0 1 1 0 = -2 := by
    simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  have hD : sixjD2 1 1 0 1 1 0 = (1 : Rat) / 16 := by
    simp [sixjD2, deltaSq, triOk, fact]
    grind
  refine ⟨hS, hD, ?_, ?_⟩
  · rw [hS, hD]; grind
  · rw [hS]; grind

/-! ## 3. C10-L4: pairing-basis coefficients `(+1/3,+1/3,-1/6,-1/6)` -/

def dltQ (i j : Bool) : Rat := if i = j then 1 else 0

def lvcQ (i j : Bool) : Rat :=
  if i = false ∧ j = true then 1
  else if i = true ∧ j = false then -1
  else 0

def Q1 (a b c d e f g h : Bool) : Rat := dltQ a e * dltQ c g * dltQ b f * dltQ d h
def Q2 (a b c d e f g h : Bool) : Rat := lvcQ a c * lvcQ e g * lvcQ b d * lvcQ f h
def Q3 (a b c d e f g h : Bool) : Rat := lvcQ a c * lvcQ e g * dltQ b f * dltQ d h
def Q4 (a b c d e f g h : Bool) : Rat := dltQ a e * dltQ c g * lvcQ b d * lvcQ f h

/-- `6*T4` in the delta/epsilon pairing basis (earlier report `T4n` over `Rat`). -/
def T4Q (a b c d e f g h : Bool) : Rat :=
  2 * Q1 a b c d e f g h + 2 * Q2 a b c d e f g h
    - Q3 a b c d e f g h - Q4 a b c d e f g h

/-- Pointwise pairing-basis form: `T4 = (1/3)S1 + (1/3)S2 - (1/6)S3 - (1/6)S4`,
i.e. bracketed coefficients `(+1/3, +1/3, -1/6, -1/6)`. -/
theorem link_tensor_pairing_form :
    ∀ a b c d e f g h : Bool,
      T4Q a b c d e f g h / 6
        = ((1 : Rat) / 3) * Q1 a b c d e f g h
          + ((1 : Rat) / 3) * Q2 a b c d e f g h
          - ((1 : Rat) / 6) * Q3 a b c d e f g h
          - ((1 : Rat) / 6) * Q4 a b c d e f g h := by
  intro a b c d e f g h
  unfold T4Q
  grind

/-- Uniqueness of the pairing-basis coefficients: any rational linear
combination representing `T4` on all 256 tuples must equal
`(1/3, 1/3, -1/6, -1/6)`.  Certified at the unimodular quadruple of tuples
`(00000000), (00101000), (00111001), (00110110)`. -/
theorem link_tensor_pairing_coeffs_unique
    (c1 c2 c3 c4 : Rat)
    (h : ∀ a b c d e f g h' : Bool,
      T4Q a b c d e f g h' / 6
        = c1 * Q1 a b c d e f g h'
          + c2 * Q2 a b c d e f g h'
          + c3 * Q3 a b c d e f g h'
          + c4 * Q4 a b c d e f g h') :
    c1 = (1 : Rat) / 3 ∧ c2 = (1 : Rat) / 3 ∧
    c3 = -(1 : Rat) / 6 ∧ c4 = -(1 : Rat) / 6 := by
  have h0 := h false false false false false false false false
  have h1 := h false false true false true false false false
  have h2 := h false false true true true false false true
  have h3 := h false false true true false true true false
  simp [T4Q, Q1, Q2, Q3, Q4, dltQ, lvcQ] at h0 h1 h2 h3
  grind

/-! ## 4. C10-L4: area-18 Möbius negative-support finite arithmetic -/

theorem mobius_euler : (22 : Rat) - 40 + 18 = 0 := by grind
theorem mobius_link_surplus : (40 : Rat) - 22 = 18 := by grind
theorem mobius_amp_pow2 : (2 : Rat) ^ 18 = 262144 := by grind
theorem mobius_amp_eq : (1 : Rat) / 262144 = (1 : Rat) / ((2 : Rat) ^ 18) := by grind
theorem mobius_amp_neg : -(1 : Rat) / 262144 < 0 := by grind
theorem mobius_negative_count : 4 * 32 = 128 := by decide
theorem edge_manifold_audit : (572 : Nat) + 4 = 576 := by decide

theorem cap_amp_pow2 : (2 : Rat) ^ 16 = 65536 := by grind
theorem cap_amp_pos : (0 : Rat) < (1 : Rat) / 65536 := by grind

/-- Six pair-XOR amplitudes of the four Möbius orbits (all positive). -/
def pairXorAmps : List Rat :=
  [ (1 : Rat) / 262144, (1 : Rat) / 4194304, (1 : Rat) / 65536,
    (1 : Rat) / 16777216, (1 : Rat) / 16777216, (1 : Rat) / 1024 ]

theorem pair_xor_amps_pos :
    0 < (1 : Rat) / 262144 ∧ 0 < (1 : Rat) / 4194304 ∧
    0 < (1 : Rat) / 65536 ∧ 0 < (1 : Rat) / 16777216 ∧
    0 < (1 : Rat) / 16777216 ∧ 0 < (1 : Rat) / 1024 := by
  constructor
  · grind
  · constructor
    · grind
    · constructor
      · grind
      · constructor <;> grind

theorem pair_xor_amps_pow2 :
    (1 : Rat) / 262144 = (1 : Rat) / ((2 : Rat) ^ 18) ∧
    (1 : Rat) / 4194304 = (1 : Rat) / ((2 : Rat) ^ 22) ∧
    (1 : Rat) / 65536 = (1 : Rat) / ((2 : Rat) ^ 16) ∧
    (1 : Rat) / 16777216 = (1 : Rat) / ((2 : Rat) ^ 24) ∧
    (1 : Rat) / 1024 = (1 : Rat) / ((2 : Rat) ^ 10) := by
  constructor
  · grind
  · constructor
    · grind
    · constructor
      · grind
      · constructor <;> grind

theorem c18_value :
    (41081 : Rat) / 16384 > 0 ∧
    ((41081 : Rat) / 16384) * 16384 = 41081 := by
  constructor <;> grind

theorem q0_area18_value :
    (2 : Rat) * 18 * ((2 : Rat) ^ 18) * ((41081 : Rat) / 16384) = 23662656 := by
  grind

theorem aggregate_lowering :
    (23667264 : Rat) - 23662656 = 4608 ∧
    (128 : Rat) * 2 * 18 = 4608 := by
  constructor <;> grind

/-! ## 5. C10-L5: finite-group tables and one-hot boundary counterexample -/

def iabs (x : Int) : Int := if x ≥ 0 then x else -x

def wdotI (xs ys zs : List Int) : Int :=
  (List.zipWith (fun x y => x * y)
    (List.zipWith (fun x y => x * y) xs ys) zs).sum

def dotI (xs ys : List Int) : Int :=
  (List.zipWith (fun x y => x * y) xs ys).sum

def maxInt : List Int → Int
  | [] => 0
  | x :: t => t.foldl (fun a y => if a < y then y else a) x

def countVal (l : List Int) (v : Int) : Nat :=
  (l.filter (fun x => x == v)).length

def signVecs : Nat → List (List Int)
  | 0 => [[]]
  | n + 1 => (signVecs n).flatMap (fun s => [s ++ [1], s ++ [-1]])

/-- S3 class sizes and nontrivial characters `[1,-1,1]` (sign) and
`[2,0,-1]` (standard); order 6. -/
def s3SizesI : List Int := [1, 3, 2]
def s3NtrivI : List (List Int) := [[1, -1, 1], [2, 0, -1]]

def s3VertexNums : List Int :=
  (signVecs 3).map (fun f =>
    (s3NtrivI.map (fun c => iabs (wdotI s3SizesI f c))).sum)

theorem s3_vertex_max : maxInt s3VertexNums = 8 := by decide
theorem s3_vertex_count : s3VertexNums.length = 8 := by decide

theorem s3_unw_value :
    (((maxInt s3VertexNums : Int)) : Rat) / 6 = (4 : Rat) / 3 := by
  have h : maxInt s3VertexNums = 8 := by decide
  rw [h]; grind

theorem s3_threshold_identities :
    ((4 : Rat) / 3) * ((3 : Rat) / 4) = 1 ∧
    2 * ((3 : Rat) / 4) * ((3 : Rat) / 4) = (9 : Rat) / 8 ∧
    ((9 : Rat) / 8) > 1 := by
  constructor
  · grind
  · constructor <;> grind

theorem s3_normalized_sq :
    (((4 : Rat) / 3) * ((4 : Rat) / 3)) / 2 = (8 : Rat) / 9 ∧
    ((8 : Rat) / 9) < 1 := by
  constructor <;> grind

/-- Z3 cyclotomic norm: with `w` a primitive cube root, `|a+bw|^2 = a^2-ab+b^2`.
The sum over the two nontrivial characters of `|hat f|^2`, scaled by `9`, is
`4*(a^2 - a b + b^2)` with `a=f0-f1`, `b=f2-f1`. -/
def z3Score (s0 s1 s2 : Int) : Int :=
  let a := s0 - s1
  let b := s2 - s1
  4 * (a * a - a * b + b * b)

def z3Scores : List Int :=
  (signVecs 3).map (fun f => z3Score (f.getD 0 0) (f.getD 1 0) (f.getD 2 0))

theorem z3_max_score : maxInt z3Scores = 16 := by decide
theorem z3_max_count : countVal z3Scores 16 = 6 := by decide

theorem z3_max_sq_value :
    (((maxInt z3Scores : Int)) : Rat) / 9 = ((4 : Rat) / 3) * ((4 : Rat) / 3) := by
  have h : maxInt z3Scores = 16 := by decide
  rw [h]; grind

theorem z3_threshold_sumsq :
    2 * ((3 : Rat) / 4) * ((3 : Rat) / 4) = (9 : Rat) / 8 ∧
    ((9 : Rat) / 8) > 1 := by
  constructor <;> grind

/-- Z4 exact squared-bound certificate.  For every sign vector `s`, put
`A=(s0-s2)^2+(s3-s1)^2`, `B=(s0-s1+s2-s3)^2`, `n1=A/16`, `n2=B/16`.
The bound `2 sqrt(n1) + sqrt(n2) <= 3/2` is equivalent (after squaring
twice, both sides nonnegative) to `R := 36+4A-B >= 0` and `576 A <= R^2`. -/
def z4A (s0 s1 s2 s3 : Int) : Int :=
  (s0 - s2) * (s0 - s2) + (s3 - s1) * (s3 - s1)

def z4B (s0 s1 s2 s3 : Int) : Int :=
  let t := s0 - s1 + s2 - s3
  t * t

def z4Ok (s0 s1 s2 s3 : Int) : Bool :=
  let A := z4A s0 s1 s2 s3
  let B := z4B s0 s1 s2 s3
  let R := 36 + 4 * A - B
  decide (0 ≤ R ∧ 576 * A ≤ R * R)

theorem z4_all_ok :
    (signVecs 4).all (fun f =>
      z4Ok (f.getD 0 0) (f.getD 1 0) (f.getD 2 0) (f.getD 3 0)) = true := by decide

theorem z4_attainer :
    z4A 1 1 1 (-1) = 4 ∧ z4B 1 1 1 (-1) = 4 := by decide

theorem z4_max_value :
    (1 : Rat) / 4 + (1 : Rat) / 4 = (1 : Rat) / 2 ∧
    2 * ((1 : Rat) / 2) + ((1 : Rat) / 2) = (3 : Rat) / 2 ∧
    2 * ((2 : Rat) / 3) * ((2 : Rat) / 3) = (8 : Rat) / 9 := by
  constructor
  · grind
  · constructor <;> grind

/-- Q8 class sizes and nontrivial character rows. -/
def q8SizesI : List Int := [1, 1, 2, 2, 2]
def q8NtrivI : List (List Int) :=
  [ [1, 1, 1, -1, -1],
    [1, 1, -1, 1, -1],
    [1, 1, -1, -1, 1],
    [2, -2, 0, 0, 0] ]

def q8HClassW (w s : List Int) (k : Nat) : Int :=
  dotI (List.zipWith (fun x y => x * y) s w)
       (q8NtrivI.map (fun c => c.getD k 0))

def q8DualNumW (w s : List Int) : Int :=
  (List.zipWith (fun sz h => sz * iabs h) q8SizesI
    (List.map (q8HClassW w s) [0, 1, 2, 3, 4])).sum

def q8DualMaxW (w : List Int) : Int :=
  maxInt ((signVecs 4).map (q8DualNumW w))

/-- One-hot weights `(1,0,0,0)` on a nontrivial 1D Q8 character:
dual constant numerator `8/8 = 1`, and `Sigma w^2 = 1`. -/
theorem q8_onehot_dual_max : q8DualMaxW [1, 0, 0, 0] = 8 := by decide
theorem q8_onehot_value :
    (((q8DualMaxW [1, 0, 0, 0] : Int)) : Rat) / 8 = 1 := by
  have h : q8DualMaxW [1, 0, 0, 0] = 8 := by decide
  rw [h]; grind
theorem q8_onehot_sumw2 : (1 : Rat) * 1 = 1 ∧ (0 : Rat) * 0 = 0 := by
  constructor <;> grind

/-- Rational core of the earlier report one-hot boundary counterexample:
`eta=919/10000`, `e < 68/25` gives `e*eta < 1/4` (KP clause at `a=1`,
`theta*=1/4`), while `e > 27182/10000`, `atanh(eta) > eta + eta^3/3` gives
`2 atanh(eta) > 1/(2e)`, violating the same-budget weighted CF bound. -/
def etaOneHot : Rat := (919 : Rat) / 10000
def atanhLb : Rat := etaOneHot + etaOneHot ^ 3 / 3

theorem q8_onehot_f_pos : (1 : Rat) - etaOneHot = (9081 : Rat) / 10000 ∧
    0 < (1 : Rat) - etaOneHot := by
  unfold etaOneHot; constructor <;> grind

theorem q8_onehot_kp : ((68 : Rat) / 25) * etaOneHot < (1 : Rat) / 4 := by
  unfold etaOneHot; grind

theorem q8_onehot_atanh_margin :
    (4 : Rat) * ((27182 : Rat) / 10000) * atanhLb > 1 := by
  unfold atanhLb etaOneHot; grind

theorem q8_onehot_budget_contradiction :
    (2 : Rat) * atanhLb > 1 / (2 * ((27182 : Rat) / 10000)) ∧
    (27182 : Rat) / 10000 > 0 := by
  unfold atanhLb etaOneHot
  constructor
  · grind
  · grind

/-! ## 6. C10-L6: all-`n` strip-decimation residual sign theorem -/

/-- Spin-1 mismatch leading coefficient for an `n`-plaquette strip:
`2^{-(2n-1)} ((2/3)^{n-1} - 1)`. -/
def stripRes1 (n : Nat) : Rat :=
  (((2 : Rat) / 3) ^ (n - 1) - 1) / ((2 : Rat) ^ (2 * n - 1))

/-- Spin-3/2 mismatch leading coefficient:
`2^{-(3n-2)} (3^{-n} - 1/3)`. -/
def stripRes3 (n : Nat) : Rat :=
  (((1 : Rat) / 3) ^ n - (1 : Rat) / 3) / ((2 : Rat) ^ (3 * n - 2))

theorem strip_res1_neg : ∀ n : Nat, 2 ≤ n → stripRes1 n < 0 := by
  intro n hn
  unfold stripRes1
  have hn1 : 0 < n - 1 := by omega
  have hpow : ((2 : Rat) / 3) ^ (n - 1) < 1 :=
    rat_pow_lt_one (by grind) (by grind) hn1
  have hden : 0 < (2 : Rat) ^ (2 * n - 1) :=
    Rat.pow_pos (a := 2) (n := 2 * n - 1) (by grind)
  rw [Rat.div_lt_iff hden]
  grind

theorem strip_res3_neg : ∀ n : Nat, 2 ≤ n → stripRes3 n < 0 := by
  intro n hn
  unfold stripRes3
  have hn1 : 0 < n - 1 := by omega
  have hpow : ((1 : Rat) / 3) ^ (n - 1) < 1 :=
    rat_pow_lt_one (by grind) (by grind) hn1
  have hdecomp : ((1 : Rat) / 3) ^ n
      = ((1 : Rat) / 3) ^ (n - 1) * ((1 : Rat) / 3) := by
    have hp : ((1 : Rat) / 3) ^ n = ((1 : Rat) / 3) ^ ((n - 1) + 1) :=
      congrArg (fun m => ((1 : Rat) / 3) ^ m) (by omega : n = (n - 1) + 1)
    rw [hp, Rat.pow_succ]
  have hlt : ((1 : Rat) / 3) ^ (n - 1) * ((1 : Rat) / 3)
      < 1 * ((1 : Rat) / 3) :=
    Rat.mul_lt_mul_of_pos_right hpow (by grind)
  have hnum : ((1 : Rat) / 3) ^ n - (1 : Rat) / 3 < 0 := by
    rw [hdecomp]
    grind
  have hden : 0 < (2 : Rat) ^ (3 * n - 2) :=
    Rat.pow_pos (a := 2) (n := 3 * n - 2) (by grind)
  rw [Rat.div_lt_iff hden]
  grind

/-- Tabulated leading coefficients match earlier report/earlier report for `n=2..6`. -/
theorem strip_res1_table :
    stripRes1 2 = -(1 : Rat) / 24 ∧
    stripRes1 3 = -(5 : Rat) / 288 ∧
    stripRes1 4 = -(19 : Rat) / 3456 ∧
    stripRes1 5 = -(65 : Rat) / 41472 ∧
    stripRes1 6 = -(211 : Rat) / 497664 := by
  unfold stripRes1
  constructor
  · grind
  · constructor
    · grind
    · constructor
      · grind
      · constructor <;> grind

theorem strip_res3_table :
    stripRes3 2 = -(1 : Rat) / 72 ∧
    stripRes3 3 = -(1 : Rat) / 432 ∧
    stripRes3 4 = -(13 : Rat) / 41472 ∧
    stripRes3 5 = -(5 : Rat) / 124416 ∧
    stripRes3 6 = -(121 : Rat) / 23887872 := by
  unfold stripRes3
  constructor
  · grind
  · constructor
    · grind
    · constructor
      · grind
      · constructor <;> grind

/-! ## 7. Supporting exact identity: bent-loop residual -/

theorem bent_residual_identity :
    (6 : Rat) * ((1 : Rat) / 2) ^ 10 = (3 : Rat) / 512 ∧
    1024 * ((3 : Rat) / 524288) = (3 : Rat) / 512 := by
  constructor <;> grind

end YM.W51_197
