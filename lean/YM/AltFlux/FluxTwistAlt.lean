import Init

/-!
# Independent integer-scaled check of the all-127 flux/twist certificate

Standalone (`import Init` only; no import of the reference `Core.lean` or its `CertData.lean`).
All rationals from the flux/twist certificate JSON are stored multiplied by `SCALE = 8` as
`Nat`; every certificate inequality is re-verified by a different integer checker than
the reference `Rat` checker.  Scope: finite Z_2^3 rational/algebraic LP certificate table only;
no actual 4D SU(2) Wilson statement is claimed.
-/

namespace AltFlux

/-- Integer scale: stored `y`, `x`, `kval` equal 8 times the rational values. -/
def SCALE : Nat := 8

def bit (n i : Nat) : Nat := (n / 2 ^ i) % 2

def dotN (k e : Nat) : Nat :=
  (bit k 0 * bit e 0 + bit k 1 * bit e 1 + bit k 2 * bit e 2) % 2

def mem (m k : Nat) : Bool :=
  decide (1 ≤ k) && decide (k ≤ 7) && decide ((m / 2 ^ (k - 1)) % 2 = 1)

def sum8 (f : Nat → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

structure ACert where
  mask : Nat
  spanning : Bool
  orth : Nat
  kval : Nat
  y : Nat → Nat
  x : Nat → Nat

def mkA (mask : Nat) (spanning : Bool) (orth : Nat) (kval : Nat) (ys xs : List Nat) : ACert :=
  { mask := mask, spanning := spanning, orth := orth, kval := kval,
     y := fun i => ys.getD i 0, x := fun i => xs.getD i 0 }

/-- Independent transcription of the 127 subset certificates, scaled by 8. -/
def altList : List ACert := [
  mkA 1 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 2 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 3 false 4 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 4 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 5 false 4 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 6 false 4 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 7 false 4 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 8 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 9 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 10 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 11 true 0 12 [0, 4, 4, 0, 4, 0, 0, 0] [0, 4, 4, 0, 4, 0, 0, 0],
  mkA 12 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 13 true 0 12 [0, 4, 0, 4, 4, 0, 0, 0] [0, 0, 4, 4, 4, 0, 0, 0],
  mkA 14 true 0 12 [0, 0, 4, 4, 4, 0, 0, 0] [0, 4, 0, 4, 4, 0, 0, 0],
  mkA 15 true 0 10 [0, 2, 2, 2, 4, 0, 0, 0] [0, 2, 2, 2, 4, 0, 0, 0],
  mkA 16 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 17 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 18 false 5 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 19 true 0 12 [0, 4, 4, 0, 0, 4, 0, 0] [0, 0, 4, 0, 4, 4, 0, 0],
  mkA 20 false 7 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 21 true 0 12 [0, 4, 0, 4, 0, 4, 0, 0] [0, 0, 4, 0, 4, 0, 0, 4],
  mkA 22 true 0 12 [0, 0, 4, 4, 0, 4, 0, 0] [0, 0, 0, 0, 4, 4, 0, 4],
  mkA 23 true 0 10 [0, 2, 2, 2, 0, 4, 0, 0] [0, 0, 2, 0, 4, 2, 0, 2],
  mkA 24 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 25 false 2 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 26 true 0 12 [0, 0, 4, 0, 4, 4, 0, 0] [0, 4, 4, 0, 0, 4, 0, 0],
  mkA 27 true 0 10 [0, 2, 4, 0, 2, 2, 0, 0] [0, 2, 4, 0, 2, 2, 0, 0],
  mkA 28 true 0 12 [0, 0, 0, 4, 4, 4, 0, 0] [0, 0, 4, 4, 0, 0, 0, 4],
  mkA 29 true 0 10 [0, 2, 0, 4, 2, 2, 0, 0] [0, 0, 4, 2, 2, 0, 0, 2],
  mkA 30 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 0, 0, 4, 0, 4, 0, 0],
  mkA 31 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 0, 2, 2, 2, 2, 0, 0],
  mkA 32 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 33 false 6 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 34 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 35 true 0 12 [0, 4, 4, 0, 0, 0, 4, 0] [0, 4, 0, 0, 4, 0, 4, 0],
  mkA 36 false 7 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 37 true 0 12 [0, 4, 0, 4, 0, 0, 4, 0] [0, 0, 0, 0, 4, 0, 4, 4],
  mkA 38 true 0 12 [0, 0, 4, 4, 0, 0, 4, 0] [0, 4, 0, 0, 4, 0, 0, 4],
  mkA 39 true 0 10 [0, 2, 2, 2, 0, 0, 4, 0] [0, 2, 0, 0, 4, 0, 2, 2],
  mkA 40 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 41 true 0 12 [0, 4, 0, 0, 4, 0, 4, 0] [0, 4, 4, 0, 0, 0, 4, 0],
  mkA 42 false 1 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 43 true 0 10 [0, 4, 2, 0, 2, 0, 2, 0] [0, 4, 2, 0, 2, 0, 2, 0],
  mkA 44 true 0 12 [0, 0, 0, 4, 4, 0, 4, 0] [0, 4, 0, 4, 0, 0, 0, 4],
  mkA 45 true 0 8 [0, 2, 0, 2, 2, 0, 2, 0] [0, 0, 0, 4, 0, 0, 4, 0],
  mkA 46 true 0 10 [0, 0, 2, 4, 2, 0, 2, 0] [0, 4, 0, 2, 2, 0, 0, 2],
  mkA 47 true 0 8 [0, 2, 0, 2, 2, 0, 2, 0] [0, 2, 0, 2, 2, 0, 2, 0],
  mkA 48 false 7 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 49 true 0 12 [0, 4, 0, 0, 0, 4, 4, 0] [0, 0, 4, 0, 0, 0, 4, 4],
  mkA 50 true 0 12 [0, 0, 4, 0, 0, 4, 4, 0] [0, 4, 0, 0, 0, 4, 0, 4],
  mkA 51 true 0 8 [0, 2, 2, 0, 0, 2, 2, 0] [0, 0, 0, 0, 0, 4, 4, 0],
  mkA 52 false 7 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 53 true 0 10 [0, 4, 0, 2, 0, 2, 2, 0] [0, 0, 2, 0, 2, 0, 2, 4],
  mkA 54 true 0 10 [0, 0, 4, 2, 0, 2, 2, 0] [0, 2, 0, 0, 2, 2, 0, 4],
  mkA 55 true 0 8 [0, 2, 2, 0, 0, 2, 2, 0] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 56 true 0 12 [0, 0, 0, 0, 4, 4, 4, 0] [0, 4, 4, 0, 0, 0, 0, 4],
  mkA 57 true 0 10 [0, 2, 0, 0, 2, 2, 4, 0] [0, 2, 4, 0, 0, 0, 2, 2],
  mkA 58 true 0 10 [0, 0, 2, 0, 2, 4, 2, 0] [0, 4, 2, 0, 0, 2, 0, 2],
  mkA 59 true 0 8 [0, 2, 2, 0, 0, 2, 2, 0] [0, 2, 2, 0, 0, 2, 2, 0],
  mkA 60 true 0 10 [0, 0, 0, 2, 4, 2, 2, 0] [0, 2, 2, 2, 0, 0, 0, 4],
  mkA 61 true 0 8 [0, 2, 0, 2, 2, 0, 2, 0] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 62 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 2, 0, 2, 0, 2, 0, 2],
  mkA 63 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 2, 2, 0, 2, 0, 0, 2],
  mkA 64 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 65 false 6 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 66 false 5 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 67 true 0 12 [0, 4, 4, 0, 0, 0, 0, 4] [0, 0, 0, 0, 4, 4, 4, 0],
  mkA 68 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 69 true 0 12 [0, 4, 0, 4, 0, 0, 0, 4] [0, 0, 0, 4, 4, 0, 4, 0],
  mkA 70 true 0 12 [0, 0, 4, 4, 0, 0, 0, 4] [0, 0, 0, 4, 4, 4, 0, 0],
  mkA 71 true 0 10 [0, 2, 2, 2, 0, 0, 0, 4] [0, 0, 0, 2, 4, 2, 2, 0],
  mkA 72 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 73 true 0 12 [0, 4, 0, 0, 4, 0, 0, 4] [0, 0, 4, 4, 0, 0, 4, 0],
  mkA 74 true 0 12 [0, 0, 4, 0, 4, 0, 0, 4] [0, 4, 0, 4, 0, 4, 0, 0],
  mkA 75 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 0, 0, 4, 4, 0, 0, 0],
  mkA 76 false 3 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 77 true 0 10 [0, 4, 0, 2, 2, 0, 0, 2] [0, 0, 2, 4, 2, 0, 2, 0],
  mkA 78 true 0 10 [0, 0, 4, 2, 2, 0, 0, 2] [0, 2, 0, 4, 2, 2, 0, 0],
  mkA 79 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 0, 2, 2, 2, 2, 0, 0],
  mkA 80 false 5 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 81 true 0 12 [0, 4, 0, 0, 0, 4, 0, 4] [0, 0, 4, 0, 0, 4, 4, 0],
  mkA 82 false 5 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 83 true 0 10 [0, 4, 2, 0, 0, 2, 0, 2] [0, 0, 2, 0, 2, 4, 2, 0],
  mkA 84 true 0 12 [0, 0, 0, 4, 0, 4, 0, 4] [0, 0, 0, 4, 0, 4, 0, 4],
  mkA 85 true 0 8 [0, 2, 0, 2, 0, 2, 0, 2] [0, 0, 0, 0, 0, 0, 4, 4],
  mkA 86 true 0 10 [0, 0, 2, 4, 0, 2, 0, 2] [0, 0, 0, 2, 2, 4, 0, 2],
  mkA 87 true 0 8 [0, 2, 0, 2, 0, 2, 0, 2] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 88 true 0 12 [0, 0, 0, 0, 4, 4, 0, 4] [0, 0, 4, 4, 0, 4, 0, 0],
  mkA 89 true 0 10 [0, 2, 0, 0, 2, 2, 0, 4] [0, 0, 4, 2, 0, 2, 2, 0],
  mkA 90 true 0 10 [0, 0, 2, 0, 4, 2, 0, 2] [0, 2, 2, 2, 0, 4, 0, 0],
  mkA 91 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 0, 2, 2, 2, 2, 0, 0],
  mkA 92 true 0 10 [0, 0, 0, 2, 2, 4, 0, 2] [0, 0, 2, 4, 0, 2, 0, 2],
  mkA 93 true 0 8 [0, 2, 0, 2, 0, 2, 0, 2] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 94 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 0, 2, 2, 2, 2, 0, 0],
  mkA 95 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 0, 2, 2, 2, 2, 0, 0],
  mkA 96 false 6 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 97 false 6 0 [0, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0],
  mkA 98 true 0 12 [0, 0, 4, 0, 0, 0, 4, 4] [0, 4, 0, 0, 0, 4, 4, 0],
  mkA 99 true 0 10 [0, 2, 4, 0, 0, 0, 2, 2] [0, 2, 0, 0, 2, 2, 4, 0],
  mkA 100 true 0 12 [0, 0, 0, 4, 0, 0, 4, 4] [0, 0, 0, 4, 0, 0, 4, 4],
  mkA 101 true 0 10 [0, 2, 0, 4, 0, 0, 2, 2] [0, 0, 0, 2, 2, 0, 4, 2],
  mkA 102 true 0 8 [0, 0, 2, 2, 0, 0, 2, 2] [0, 0, 0, 0, 0, 4, 0, 4],
  mkA 103 true 0 8 [0, 0, 2, 2, 0, 0, 2, 2] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 104 true 0 12 [0, 0, 0, 0, 4, 0, 4, 4] [0, 4, 0, 4, 0, 0, 4, 0],
  mkA 105 true 0 10 [0, 2, 0, 0, 4, 0, 2, 2] [0, 2, 2, 2, 0, 0, 4, 0],
  mkA 106 true 0 10 [0, 0, 2, 0, 2, 0, 2, 4] [0, 4, 0, 2, 0, 2, 2, 0],
  mkA 107 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 2, 0, 2, 2, 0, 2, 0],
  mkA 108 true 0 10 [0, 0, 0, 2, 2, 0, 4, 2] [0, 2, 0, 4, 0, 0, 2, 2],
  mkA 109 true 0 8 [0, 2, 0, 2, 2, 0, 2, 0] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 110 true 0 8 [0, 0, 2, 2, 0, 0, 2, 2] [0, 2, 0, 2, 0, 2, 0, 2],
  mkA 111 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 2, 0, 2, 2, 0, 2, 0],
  mkA 112 true 0 12 [0, 0, 0, 0, 0, 4, 4, 4] [0, 0, 0, 0, 0, 4, 4, 4],
  mkA 113 true 0 10 [0, 2, 0, 0, 0, 4, 2, 2] [0, 0, 2, 0, 0, 2, 4, 2],
  mkA 114 true 0 10 [0, 0, 2, 0, 0, 2, 4, 2] [0, 2, 0, 0, 0, 4, 2, 2],
  mkA 115 true 0 8 [0, 2, 2, 0, 0, 2, 2, 0] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 116 true 0 10 [0, 0, 0, 2, 0, 2, 2, 4] [0, 0, 0, 2, 0, 2, 2, 4],
  mkA 117 true 0 8 [0, 2, 0, 2, 0, 2, 0, 2] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 118 true 0 8 [0, 0, 2, 2, 0, 0, 2, 2] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 119 true 0 8 [0, 2, 2, 0, 0, 2, 2, 0] [0, 0, 0, 0, 2, 2, 2, 2],
  mkA 120 true 0 8 [0, 0, 0, 0, 2, 2, 2, 2] [0, 0, 0, 4, 0, 0, 0, 4],
  mkA 121 true 0 8 [0, 0, 0, 0, 2, 2, 2, 2] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 122 true 0 8 [0, 0, 0, 0, 2, 2, 2, 2] [0, 2, 0, 2, 0, 2, 0, 2],
  mkA 123 true 0 8 [0, 2, 2, 0, 2, 0, 0, 2] [0, 2, 2, 0, 0, 2, 2, 0],
  mkA 124 true 0 8 [0, 0, 0, 0, 2, 2, 2, 2] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 125 true 0 8 [0, 2, 0, 2, 2, 0, 2, 0] [0, 0, 2, 2, 0, 0, 2, 2],
  mkA 126 true 0 8 [0, 0, 2, 2, 2, 2, 0, 0] [0, 2, 0, 2, 0, 2, 0, 2],
  mkA 127 true 0 7 [0, 1, 1, 1, 1, 1, 1, 1] [0, 1, 1, 1, 1, 1, 1, 1]
]

def checkDualInt (c : ACert) : Bool :=
  (List.range 8).all (fun k => mem c.mask k || c.y k == 0)
  && (List.range 8).all (fun e =>
       decide (e = 0) || decide (SCALE ≤ 2 * sum8 (fun k => if mem c.mask k && (dotN k e == 1) then c.y k else 0)))
  && (c.kval == sum8 (fun k => if mem c.mask k then c.y k else 0))

def checkPrimalInt (c : ACert) : Bool :=
  (List.range 8).all (fun k =>
    if mem c.mask k then decide (2 * sum8 (fun e => if dotN k e == 1 then c.x e else 0) ≤ SCALE) else true)
  && (c.kval == sum8 (fun e => if e != 0 then c.x e else 0))

def checkBlindInt (c : ACert) : Bool :=
  decide (c.orth ≠ 0) && decide (c.orth < 8)
  && (List.range 8).all (fun k => if mem c.mask k then decide (dotN k c.orth = 0) else true)
  && (c.kval == 0)
  && (List.range 8).all (fun k => c.y k == 0 && c.x k == 0)

def verifyA (c : ACert) : Bool :=
  if c.spanning then checkDualInt c && checkPrimalInt c && decide (0 < c.kval) else checkBlindInt c

def masksOK : Bool :=
  (List.range 127).all (fun i => altList.any (fun c => c.mask == i + 1))

def tableOK : Bool :=
  altList.all (fun c =>
    if c.spanning then
      (c.kval == 12 || c.kval == 10 || c.kval == 8 || c.kval == 7)
    else c.kval == 0)

def nWhere (p : ACert → Bool) : Nat := (altList.filter p).length

def countsOK : Bool :=
  (altList.length == 127)
  && (nWhere (fun c => c.spanning && c.kval == 12) == 28)
  && (nWhere (fun c => c.spanning && c.kval == 10) == 28)
  && (nWhere (fun c => c.spanning && c.kval == 8) == 35)
  && (nWhere (fun c => c.spanning && c.kval == 7) == 1)
  && (nWhere (fun c => !c.spanning) == 35)

set_option maxRecDepth 1000000

/-- Kernel check: every one of the 127 entries passes the independent integer verifier. -/
theorem altCertsOK_true : altList.all verifyA = true := by decide +kernel

theorem altMasksOK_true : masksOK = true := by decide +kernel

theorem altTableOK_true : tableOK = true := by decide +kernel

theorem altCountsOK_true : countsOK = true := by decide +kernel

theorem altList_verifies (c : ACert) (hc : c ∈ altList) : verifyA c = true :=
  (List.all_eq_true.mp altCertsOK_true) c hc

theorem altMask_exists (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 127) :
    ∃ c ∈ altList, c.mask = m := by
  have hm : m - 1 < 127 := by omega
  have h := (List.all_eq_true.mp altMasksOK_true) (m - 1) (List.mem_range.mpr hm)
  have h' : (m - 1) + 1 = m := by omega
  rw [h'] at h
  have hx : ∃ c ∈ altList, (c.mask == m) = true := List.any_eq_true.mp h
  rcases hx with ⟨c, hc, hcm⟩
  exact ⟨c, hc, eq_of_beq hcm⟩

end AltFlux
