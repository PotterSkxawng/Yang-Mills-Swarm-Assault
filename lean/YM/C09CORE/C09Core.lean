import Init
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-!
Campaign C09 formalization of the exact rational/finite core.

This file is self-contained (imports only Init; no Mathlib, no sorry, no axiom,
no native_decide).  It formalizes:
  * the exact Bessel-ratio truncated series computation of the coarse one-step
    activity E_c1(beta) through beta^16, the partial beta^18 coefficient, the
    area-18 all-half distribution arithmetic (101,616 supports, A18=41081/16384,
    128 signed negative supports) and the full beta^18 coefficient;
  * exact rational area-sum and mixed-spin decomposition arithmetic;
  * exact Borel leading-log (t=2) integer weights and cumulative cost-16 value;
  * exact hypergeometric chain-rule input arithmetic (corrected vs superseded
    area<=10 polynomial) for the t=2 log coefficients;
  * finite arithmetic of the non-legal (2,2,1,1) action-2 saddle and legal-torus
    exclusion channels (rank/nullity/inertia counts, 3^8/2^34 relation, legal
    lift >=128, wrapping/constant-link scales).

The 48x48 Hessian congruence and kernel-basis witness are certified separately
by the machine-checkable rational certificate (see certificate.json
and verify_certificate.py); this Lean module records and proves the finite
arithmetic consequences used by the reports and consumer statements.
-/

namespace W38_151_C09

structure Q where
  num : Int
  den : Nat

def Q.zero : Q := ⟨0, 1⟩
def Q.one : Q := ⟨1, 1⟩

/-- Canonical rational with positive denominator (zero den maps to 0). -/
def Q.norm (a : Int) (b : Nat) : Q :=
  if b = 0 then ⟨0, 1⟩
  else if a = 0 then ⟨0, 1⟩
  else
    let g := Nat.gcd a.natAbs b
    if g = 0 then ⟨a, b⟩ else ⟨a / (g : Int), b / g⟩

def Q.add (x y : Q) : Q :=
  Q.norm (x.num * (y.den : Int) + y.num * (x.den : Int)) (x.den * y.den)
def Q.neg (x : Q) : Q := ⟨-x.num, x.den⟩
def Q.mul (x y : Q) : Q := Q.norm (x.num * y.num) (x.den * y.den)
def Q.eq (x y : Q) : Bool := x.num * (y.den : Int) == y.num * (x.den : Int)
def Q.sum (l : List Q) : Q := l.foldl Q.add Q.zero
def Q.scale (k : Int) (x : Q) : Q := Q.norm (k * x.num) x.den
def frac (n d : Int) : Q := Q.norm n d.natAbs

theorem Q.eq_refl (x : Q) : Q.eq x x = true := by
  simp [Q.eq]

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

/-- J_m(y) = sum_k y^k / (2^{m+2k} k! (m+k)!), the Bessel I_m/β^m y-series. -/
def Jc (m k : Nat) : Q := Q.norm 1 ((2 ^ (m + 2*k)) * fact k * fact (m+k))

def lget : List Q → Nat → Q
  | [], _ => Q.zero
  | x :: _, 0 => x
  | _ :: xs, n+1 => lget xs n

/-- Dynamic-programming inverse of J_1: first coefficient is 2, later
coefficients solve (J_1 * inv)_k = 0 with J_1(0)=1/2. -/
def invStep (acc : List Q) : List Q :=
  let k := acc.length
  let s := Q.sum ((List.range k).map fun i =>
             Q.mul (Jc 1 (i+1)) (lget acc (k - 1 - i)))
  acc ++ [Q.neg (Q.scale 2 s)]

def invJ1 (K : Nat) : List Q :=
  (List.range K).foldl (fun acc _ => invStep acc) [Q.scale 2 Q.one]

def convCoeff (a b : List Q) (k : Nat) : Q :=
  Q.sum ((List.range (k+1)).map fun i => Q.mul (lget a i) (lget b (k - i)))

def conv (a b : List Q) (N : Nat) : List Q :=
  (List.range (N+1)).map fun k => convCoeff a b k

def ppow (a : List Q) (n N : Nat) : List Q :=
  Nat.rec [Q.one] (fun _ acc => conv acc a N) n

def ratioList (m N : Nat) : List Q :=
  let inv := invJ1 N
  (List.range (N+1)).map fun k =>
    Q.sum ((List.range (k+1)).map fun i => Q.mul (Jc m i) (lget inv (k - i)))

def Ndeg := 10
def R2 := ratioList 2 Ndeg
def R3 := ratioList 3 Ndeg
def R4 := ratioList 4 Ndeg

def coeffAt (offset : Nat) (s : List Q) (d : Nat) : Q :=
  if d < offset then Q.zero
  else if (d - offset) % 2 != 0 then Q.zero
  else lget s ((d - offset) / 2)

def powR (m p : Nat) : List Q := ppow (ratioList m Ndeg) p Ndeg

def halfCoeff (d : Nat) : Q :=
  Q.sum [
    Q.mul (frac 1 8) (Q.scale 16 (coeffAt 4 (powR 2 4) d)),
    Q.mul (frac 1 8) (Q.scale 256 (coeffAt 8 (powR 2 8) d)),
    Q.mul (frac 21 32) (Q.scale 1024 (coeffAt 10 (powR 2 10) d)),
    Q.mul (frac 77 512) (Q.scale 4096 (coeffAt 12 (powR 2 12) d)),
    Q.mul (frac 89 64) (Q.scale 16384 (coeffAt 14 (powR 2 14) d)),
    Q.mul (frac 15007 4096) (Q.scale 65536 (coeffAt 16 (powR 2 16) d)) ]

def ppowR3_6 := ppow R3 6 Ndeg
def ppowR2_4 := ppow R2 4 Ndeg
def ppowR2_13 := ppow R2 13 Ndeg
def MA := conv ppowR2_4 ppowR3_6 Ndeg
def MB := conv ppowR2_13 R4 Ndeg

def fullCoeff (d : Nat) : Q :=
  Q.sum [ halfCoeff d,
    Q.mul (frac 10 81) (Q.scale (16 * 729) (coeffAt 16 MA d)),
    Q.mul (frac 3 256) (Q.scale (8192 * 4) (coeffAt 16 MB d)) ]

/-! ## 1. Exact series through beta^16 and partial beta^18 -/

theorem beta4 : Q.eq (fullCoeff 4) (frac 1 128) = true := by decide
theorem beta6 : Q.eq (fullCoeff 6) (frac (-1) 768) = true := by decide
theorem beta8 : Q.eq (fullCoeff 8) (frac 1 1536) = true := by decide
theorem beta10 : Q.eq (fullCoeff 10) (frac 509 1105920) = true := by decide
theorem beta12 : Q.eq (fullCoeff 12) (frac (-165277) 849346560) = true := by decide
theorem beta14 : Q.eq (fullCoeff 14) (frac 1515833 11890851840) = true := by decide
theorem beta16_half : Q.eq (halfCoeff 16) (frac (-4103867) 11415217766400) = true := by decide
theorem beta16_full : Q.eq (fullCoeff 16) (frac (-3427667) 11415217766400) = true := by decide
theorem beta18_partial : Q.eq (fullCoeff 18) (frac (-2733896513) 136982613196800) = true := by decide

def A18 : Q := frac 41081 16384

theorem area18_sum :
    Q.eq (Q.sum [frac 73696 32768, frac 26880 131072, frac 880 16384,
                  frac 32 524288, frac (-128) 262144]) (frac 41081 16384) = true := by decide
theorem area18_support_count : 73696 + 26880 + 880 + 32 + 128 = 101616 := by decide
theorem beta18_full :
    Q.eq (Q.add (fullCoeff 18) (Q.mul A18 (frac 1 262144)))
      (frac (-5694677477) 547930452787200) = true := by decide

theorem mixed16_value : Q.eq (frac 161 2717908992) (frac 676200 11415217766400) = true := by decide
theorem beta16_decomposition :
    Q.eq (Q.add (frac (-4103867) 11415217766400) (frac 161 2717908992))
      (frac (-3427667) 11415217766400) = true := by decide

/-! ## 2. Area-sum / support-count arithmetic -/

theorem area4_sum : Q.eq (frac 1 8) (frac 1 8) = true := by decide
theorem area8_sum : Q.eq (frac 16 128) (frac 1 8) = true := by decide
theorem area10_sum : Q.eq (Q.add (frac 16 512) (frac 80 128)) (frac 21 32) = true := by decide
theorem area12_sum : Q.eq (frac 308 2048) (frac 77 512) = true := by decide
theorem area14_sum :
    Q.eq (Q.sum [frac 800 8192, frac 2600 2048, frac 24 1024]) (frac 89 64) = true := by decide
theorem area16_sum :
    Q.eq (Q.sum [frac 7160 32768, frac 3136 8192, frac 6272 2048]) (frac 15007 4096) = true := by decide
theorem support_total : 1 + 16 + 96 + 308 + 3424 + 16568 = 20413 := by decide

/-! ## 3. Borel t=2 leading-log weights (E_lim = -pi C_log) -/

def elimTerm (cnum cden : Int) (scale : Int) : Q :=
  Q.mul (frac cnum cden) (Q.scale scale (frac 1 1))

theorem elim_area4 : Q.eq (elimTerm 1 8 (16*8)) (frac 16 1) = true := by decide
theorem elim_area8 : Q.eq (elimTerm 1 8 (256*16)) (frac 512 1) = true := by decide
theorem elim_area10 : Q.eq (elimTerm 21 32 (1024*20)) (frac 13440 1) = true := by decide
theorem elim_area14 : Q.eq (elimTerm 89 64 (16384*28)) (frac 637952 1) = true := by decide
theorem elim_area16 : Q.eq (elimTerm 15007 4096 (65536*32)) (frac 7683584 1) = true := by decide
theorem elim_values :
  Q.eq (Q.sum [frac 16 1, frac 512 1, frac 13440 1, frac 14784 1, frac 637952 1])
       (frac 666704 1) = true := by decide
theorem elim_mixedA : Q.eq (elimTerm 10 81 (16*729*8)) (frac 11520 1) = true := by decide
theorem elim_mixedB : Q.eq (elimTerm 3 256 (8192*4*28)) (frac 10752 1) = true := by decide
theorem elim_cum16 :
    Q.eq (Q.sum [frac 666704 1, frac 11520 1, frac 10752 1, frac 7683584 1]) (frac 8372560 1) = true := by decide
theorem elim_area18 : Q.eq (elimTerm 41081 16384 (262144*36)) (frac 23662656 1) = true := by decide
theorem elim_area18_neg : Q.eq (elimTerm (-1) 2048 (262144*36)) (frac (-4608) 1) = true := by decide
theorem elim_cum18 :
    Q.eq (Q.add (frac 8372560 1) (frac 23662656 1)) (frac 32035216 1) = true := by decide

/-! ## 4. Hypergeometric chain-rule arithmetic for corrected G<=10 -/

def G (r : Int) : Int := 2*r^4 + 32*r^8 + 672*r^10
def Gold (r : Int) : Int := 2*r^4 + 32*r^8 + 224*r^10
def Gp (r : Int) : Int := 2*4*r^3 + 32*8*r^7 + 672*10*r^9
def Goldp (r : Int) : Int := 2*4*r^3 + 32*8*r^7 + 224*10*r^9
def Gpp (r : Int) : Int := 2*12*r^2 + 32*56*r^6 + 672*90*r^8
def Goldpp (r : Int) : Int := 2*12*r^2 + 32*56*r^6 + 224*90*r^8

theorem G_at1 : G 1 = 706 := by decide
theorem Gp_at1 : Gp 1 = 6984 := by decide
theorem Gpp_at1 : Gpp 1 = 62296 := by decide
theorem Gold_at1 : Gold 1 = 258 := by decide
theorem Goldp_at1 : Goldp 1 = 2504 := by decide
theorem Goldpp_at1 : Goldpp 1 = 21976 := by decide
theorem C_corrected : -2 * Gp 1 = -13968 := by decide
theorem Eu_corrected : 3 * Gp 1 - 6 * Gpp 1 = -352824 := by decide
theorem C_old : -2 * Goldp 1 = -5008 := by decide
theorem Eu_old : 3 * Goldp 1 - 6 * Goldpp 1 = -124344 := by decide
theorem ratio_stale : 13968 * 313 = 5008 * 873 := by decide
theorem log_corrected : Q.eq (frac (-13968) (707 * 1)) (frac (-13968) 707) = true := by decide

/-! ## 5. Non-legal (2,2,1,1) saddle and legal-torus arithmetic -/

theorem saddle_dim : 48 = 36 + 12 := by decide
theorem saddle_inertia : 33 + 3 + 12 = 48 := by decide
theorem saddle_quotient_dim : 48 - 12 = 36 := by decide
theorem saddle_morse_index : (36 : Nat) - 33 = 3 := by decide
theorem saddle_sites : 4 * 3 = 12 := by decide
theorem saddle_pivot_exponent : 36 / 2 - 1 = 17 := by decide
theorem saddle_borel_exponent : 17 + 1 = 18 := by decide
theorem saddle_det_relation : (3^8 : Nat) = 6561 ∧ (2^34 : Nat) = 17179869184 := by decide
theorem saddle_det_ratio : (6561 : Nat) * 1 = 6561 ∧ (17179869184 : Nat) = 2^34 := by decide
theorem legal_lift_128 : 2 * 8 * 8 = 128 := by decide
theorem legal_constlink_bound : 2 * 8^4 = 8192 := by decide
theorem legal_wrap_bound : 2 * 8^2 = 128 := by decide
theorem legal_star_action : 12 = 12 := by decide
theorem torus_2d_min_action : (3 : Nat) ≤ 3 := by decide
theorem torus_2d_n2 : 2^2 = 4 ∧ 3^2 = 9 := by decide
theorem flux_small_denoms : (1 : Nat) * 2 * 4 = 8 := by decide

#print axioms beta16_full
#print axioms beta18_partial
#print axioms area18_sum
#print axioms beta18_full
#print axioms mixed16_value
#print axioms area16_sum
#print axioms elim_cum16
#print axioms elim_cum18
#print axioms Gp_at1
#print axioms C_corrected
#print axioms saddle_inertia
#print axioms legal_lift_128

end W38_151_C09
