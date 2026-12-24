import Init

namespace YM.W38Cert

/-!
# report-381 certified rational power-series core

Self-contained over Lean's core `Int`/`Nat` (no Mathlib import).  The
definitions below implement exact truncated power-series arithmetic in the
formal Bessel parameter `beta` and certify the corrected report/report one-step
character series through degree 16:

  E[chi_1](beta) = beta^4/128 - beta^6/768 + beta^8/1536
    + 509 beta^10/1105920 - 165277 beta^12/849346560
    + 1515833 beta^14/11890851840
    - 3427667 beta^16/11415217766400 + O(beta^18).

The core arithmetic is executable in the Lean kernel; the final theorem is
closed by `decide` (no `native_decide`, no `sorry`, no extra axioms).
-/

/-- A reduced rational pair: numerator `num` and positive denominator `den`. -/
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

/-- Truncation degree: all series are exact modulo `beta^CUT`. -/
def CUT : Nat := 18

abbrev S := List Q

def sget (s : S) (i : Nat) : Q := s.getD i Q.zero

def szero : S := List.replicate CUT Q.zero

def sone : S := Q.one :: List.replicate (CUT - 1) Q.zero

def sadd (a b : S) : S := List.zipWith Q.add a b

def sscale (q : Q) (a : S) : S := a.map (Q.mul q)

def smul (a b : S) : S :=
  (List.range CUT).map fun k =>
    (List.range (k + 1)).foldl
      (fun acc i => Q.add acc (Q.mul (sget a i) (sget b (k - i)))) Q.zero

def spow (a : S) : Nat → S
  | 0 => sone
  | k + 1 => smul (spow a k) a

def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k

/-- `I_m(beta) / beta^m = sum_{k>=0} beta^{2k} / (2^{2k+m} k! (k+m)!)`. -/
def besselShifted (m : Nat) : S :=
  (List.range CUT).map fun i =>
    if i % 2 == 0 then
      let k := i / 2
      Q.norm 1 (2 ^ (i + m) * fact k * fact (k + m))
    else Q.zero

/-- Coefficients of `1 / a` built sequentially; `invList a k` has length `k`. -/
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

/-- Multiply by `beta^(m-1)` (the Bessel-ratio shift). -/
def shiftUp (r : Nat) (a : S) : S :=
  (List.range CUT).map fun i => if i < r then Q.zero else sget a (i - r)

/-- `t_{m/2} = (m/2) * I_m / I_1` for even `m >= 2`. -/
def tParam (m : Nat) : S :=
  let rat := smul (besselShifted m) (serInv (besselShifted 1))
  sscale (Q.norm m 1) (shiftUp (m - 1) rat)

def t : S := tParam 2
def t1 : S := tParam 3
def t32 : S := tParam 4

/-- Corrected all-half area amplitudes (`beta^4` ... `beta^16`). -/
def Eah : S :=
  sadd (sscale (Q.norm 1 8) (spow t 4))
    (sadd (sscale (Q.norm 1 8) (spow t 8))
      (sadd (sscale (Q.norm 21 32) (spow t 10))
        (sadd (sscale (Q.norm 77 512) (spow t 12))
          (sadd (sscale (Q.norm 89 64) (spow t 14))
            (sscale (Q.norm 15007 4096) (spow t 16))))))

def mix1 : S := smul (spow t 4) (spow t1 6)
def mix2 : S := smul (spow t 13) t32

def Efull : S :=
  sadd Eah (sadd (sscale (Q.norm 10 81) mix1) (sscale (Q.norm 3 256) mix2))

/-- Explicit coefficient table for `Efull`, certified by one kernel `decide`. -/
def EfullTable : S :=
  [{ num := 0, den := 1 },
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
    { num := 0, den := 1 }]

set_option maxRecDepth 100000

theorem Efull_eq_table : Efull = EfullTable := by decide

theorem Efull_coeff_4 : sget Efull 4 = Q.mk 1 128 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_6 : sget Efull 6 = Q.mk (-1) 768 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_8 : sget Efull 8 = Q.mk 1 1536 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_10 : sget Efull 10 = Q.mk 509 1105920 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_12 : sget Efull 12 = Q.mk (-165277) 849346560 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_14 : sget Efull 14 = Q.mk 1515833 11890851840 := by
  rw [Efull_eq_table]; decide

theorem Efull_coeff_16 : sget Efull 16 = Q.mk (-3427667) 11415217766400 := by
  rw [Efull_eq_table]; decide

theorem mixed_decomposition :
    sget Eah 16 = Q.mk (-4103867) 11415217766400 ∧
    sget mix1 16 = Q.mk 1 4194304 ∧
    sget mix2 16 = Q.mk 1 393216 := by decide

theorem mixed_contribution :
    Q.add (Q.mul (Q.norm 10 81) (Q.mk 1 4194304))
          (Q.mul (Q.norm 3 256) (Q.mk 1 393216)) = Q.mk 161 2717908992 := by
  decide

end YM.W38Cert
