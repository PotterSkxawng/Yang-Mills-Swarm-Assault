import Init
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-!
# Machine-checked rational and finite-cell core for Campaign C17 (corrected connected-odd sector)

Self-contained Lean 4 module (imports only `Init`; no Mathlib, no unfinished
proofs, no extra assumptions, no native evaluation shortcut, no floats).

It formalizes:
1. The exact Bessel-ratio power-series computation of the corrected connected-odd
   one-step coarse activity `E_c1(beta)` through `beta^18`:
   `beta^4..beta^18 = 1/128, -1/768, 1/1536, 1153/2211840, -185797/849346560,
   1692667/11890851840, 51396613/11415217766400, -7963164917/547930452787200`,
   including the nine cost<=16 missing even-spin monomials and five cost-18
   connected-odd monomial sums.
2. The exact rational `t=2` Borel-Stokes jet ledger through corrected cost<=18
   (`Q0..Q3`, `G0,G1`), the leading-log formula
   `Q0 = -2 C prod_f (n_f+1)^{m_f} N_odd`, cumulative signs (no finite-order
   cancellation), the Stokes ratio, and the cost<=16/partial-cost<=18 checks.
3. The finite cube-cochain parity exclusion: a singleton odd-face support is
   incompatible with even parity on every cube boundary containing it.

Scope: finite rational spin-network/Borel algebra and finite cubical parity only.
No actual 4D SU(2) Wilson existence, mass-gap, H2, O4c or continuum statement is
formalized or claimed here.
-/

namespace YM.W51.C17

/-! ## Rational ledger with cross-multiplication equality -/

structure Q where
  num : Int
  den : Nat

def Q.zero : Q := ⟨0, 1⟩
def Q.one : Q := ⟨1, 1⟩

/-- Canonical rational with positive denominator (zero maps to 0/1). -/
def Q.norm (a : Int) (b : Nat) : Q :=
  if b = 0 then ⟨0, 1⟩
  else if a = 0 then ⟨0, 1⟩
  else
    let g := Nat.gcd a.natAbs b
    if g = 0 then ⟨a, b⟩ else ⟨a / (g : Int), b / g⟩

def Q.add (x y : Q) : Q :=
  Q.norm (x.num * (y.den : Int) + y.num * (x.den : Int)) (x.den * y.den)

def Q.neg (x : Q) : Q := ⟨-x.num, x.den⟩

def Q.mul (x y : Q) : Q :=
  Q.norm (x.num * y.num) (x.den * y.den)

def Q.eq (x y : Q) : Bool :=
  x.num * (y.den : Int) == y.num * (x.den : Int)

def Q.sum (l : List Q) : Q := l.foldl Q.add Q.zero

def Q.scale (k : Int) (x : Q) : Q := Q.norm (k * x.num) x.den

def frac (n d : Int) : Q := Q.norm n d.natAbs

theorem Q.eq_refl (x : Q) : Q.eq x x = true := by
  simp [Q.eq]

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

/-! ## Bessel-ratio power series in `y = beta^2`

`Jc m k = 1 / (2^{m+2k} k! (m+k)!)` is the `y^k` coefficient of
`I_m(beta) / beta^m`. `ratioList m` is `(I_m/beta^m) / (I_1/beta)`.
`rho_{n/2} = (n+1) * S_{n+1}/S_1` with `S_m = I_m/I_1`. -/

def Jc (m k : Nat) : Q := Q.norm 1 ((2 ^ (m + 2*k)) * fact k * fact (m+k))

def lget : List Q → Nat → Q
  | [], _ => Q.zero
  | x :: _, 0 => x
  | _ :: xs, n+1 => lget xs n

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
def P2 (p : Nat) : List Q := ppow R2 p Ndeg
def P3 (p : Nat) : List Q := ppow R3 p Ndeg
def P4 (p : Nat) : List Q := ppow R4 p Ndeg

def coeffAt (offset : Nat) (s : List Q) (d : Nat) : Q :=
  if d < offset then Q.zero
  else if (d - offset) % 2 != 0 then Q.zero
  else lget s ((d - offset) / 2)

def mono (offset factor : Nat) (pow : List Q) (d : Nat) : Q :=
  Q.scale (factor : Int) (coeffAt offset pow d)

/-! ### Old boundary-support terms -/

def area4 (d : Nat) : Q := Q.mul (frac 1 8) (mono 4 (2^4) (P2 4) d)
def area8 (d : Nat) : Q := Q.mul (frac 1 8) (mono 8 (2^8) (P2 8) d)
def area10 (d : Nat) : Q := Q.mul (frac 21 32) (mono 10 (2^10) (P2 10) d)
def area12 (d : Nat) : Q := Q.mul (frac 77 512) (mono 12 (2^12) (P2 12) d)
def area14 (d : Nat) : Q := Q.mul (frac 89 64) (mono 14 (2^14) (P2 14) d)
def area16 (d : Nat) : Q := Q.mul (frac 15007 4096) (mono 16 (2^16) (P2 16) d)
def area18 (d : Nat) : Q := Q.mul (frac 41081 16384) (mono 18 (2^18) (P2 18) d)

def prodA : List Q := conv (P2 4) (P3 6) Ndeg
def prodB : List Q := conv (P2 13) (P4 1) Ndeg
def mixedA (d : Nat) : Q := Q.mul (frac 10 81) (mono 16 (2^4 * 3^6) prodA d)
def mixedB (d : Nat) : Q := Q.mul (frac 3 256) (mono 16 (2^13 * 4) prodB d)

/-! ### Nine missing even-spin monomials (cost<=16) and five cost-18 monomials -/

def prodM1 : List Q := conv (P2 8) (P3 1) Ndeg
def prodM2 : List Q := conv (P2 10) (P3 2) Ndeg
def prodM3 : List Q := conv (P2 12) (P3 1) Ndeg
def prodM4 : List Q := conv (P2 4) (P3 5) Ndeg
def prodM5 : List Q := conv (P2 10) (P3 3) Ndeg
def prodM6 : List Q := conv (P2 12) (P3 2) Ndeg
def prodM7 : List Q := conv (P2 14) (P3 1) Ndeg
def prodM8 : List Q := conv (P2 8) (P3 4) Ndeg
def prodM9 : List Q := conv (conv (P2 3) (P3 5) Ndeg) (P4 1) Ndeg

def miss1 (d : Nat) : Q := Q.mul (frac 1 8) (mono 10 (2^8 * 3) prodM1 d)
def miss2 (d : Nat) : Q := Q.mul (frac 1 32) (mono 14 (2^10 * 3^2) prodM2 d)
def miss3 (d : Nat) : Q := Q.mul (frac 9 32) (mono 14 (2^12 * 3) prodM3 d)
def miss4 (d : Nat) : Q := Q.mul (frac 2 81) (mono 14 (2^4 * 3^5) prodM4 d)
def miss5 (d : Nat) : Q := Q.mul (frac 1 144) (mono 16 (2^10 * 3^3) prodM5 d)
def miss6 (d : Nat) : Q := Q.mul (frac 7 48) (mono 16 (2^12 * 3^2) prodM6 d)
def miss7 (d : Nat) : Q := Q.mul (frac 349 256) (mono 16 (2^14 * 3) prodM7 d)
def miss8 (d : Nat) : Q := Q.mul (frac 1 108) (mono 16 (2^8 * 3^4) prodM8 d)
def miss9 (d : Nat) : Q := Q.mul (frac 2 81) (mono 16 (2^3 * 3^5 * 4) prodM9 d)

def prodN1 : List Q := conv (P2 8) (P3 5) Ndeg
def prodN2 : List Q := conv (P2 10) (P3 4) Ndeg
def prodN3 : List Q := conv (P2 12) (P3 3) Ndeg
def prodN4 : List Q := conv (P2 14) (P3 2) Ndeg
def prodN5 : List Q := conv (P2 16) (P3 1) Ndeg

def new1 (d : Nat) : Q := Q.mul (frac 10 243) (mono 18 (2^8 * 3^5) prodN1 d)
def new2 (d : Nat) : Q := Q.mul (frac 29 1296) (mono 18 (2^10 * 3^4) prodN2 d)
def new3 (d : Nat) : Q := Q.mul (frac 7 1152) (mono 18 (2^12 * 3^3) prodN3 d)
def new4 (d : Nat) : Q := Q.mul (frac 3 32) (mono 18 (2^14 * 3^2) prodN4 d)
def new5 (d : Nat) : Q := Q.mul (frac 275 512) (mono 18 (2^16 * 3) prodN5 d)

def oldFull (d : Nat) : Q :=
  Q.sum [area4 d, area8 d, area10 d, area12 d, area14 d, area16 d,
         area18 d, mixedA d, mixedB d]

def missFull (d : Nat) : Q :=
  Q.sum [miss1 d, miss2 d, miss3 d, miss4 d, miss5 d,
         miss6 d, miss7 d, miss8 d, miss9 d]

def newFull (d : Nat) : Q :=
  Q.sum [new1 d, new2 d, new3 d, new4 d, new5 d]

def correctedFull (d : Nat) : Q :=
  Q.add (Q.add (oldFull d) (missFull d)) (newFull d)

theorem beta4 : Q.eq (correctedFull 4) (frac 1 128) = true := by decide
theorem beta6 : Q.eq (correctedFull 6) (frac (-1) 768) = true := by decide
theorem beta8 : Q.eq (correctedFull 8) (frac 1 1536) = true := by decide
theorem beta10 : Q.eq (correctedFull 10) (frac 1153 2211840) = true := by decide
theorem beta12 : Q.eq (correctedFull 12) (frac (-185797) 849346560) = true := by decide
theorem beta14 : Q.eq (correctedFull 14) (frac 1692667 11890851840) = true := by decide
theorem beta16 : Q.eq (correctedFull 16) (frac 51396613 11415217766400) = true := by decide
theorem beta18 : Q.eq (correctedFull 18) (frac (-7963164917) 547930452787200) = true := by decide

theorem old_beta18 : Q.eq (oldFull 18) (frac (-5694677477) 547930452787200) = true := by decide
theorem miss_tail18 : Q.eq (missFull 18) (frac (-12025021) 2283043553280) = true := by decide
theorem new_lead18 : Q.eq (newFull 18) (frac 36757 32614907904) = true := by decide

/-! ## Area-sum arithmetic (area 4..18) -/

theorem area16_sum :
    Q.eq (Q.sum [frac 7160 32768, frac 3136 8192, frac 6272 2048])
      (frac 15007 4096) = true := by decide

theorem area18_sum :
    Q.eq (Q.sum [frac 73696 32768, frac 26880 131072, frac 880 16384,
                  frac 32 524288, frac (-128) 262144])
      (frac 41081 16384) = true := by decide

theorem area18_positive_only :
    Q.eq (Q.sum [frac 73696 32768, frac 26880 131072, frac 880 16384,
                  frac 32 524288])
      (frac 41089 16384) = true := by decide

theorem area18_signed_correction :
    Q.eq (Q.add (frac 41089 16384) (frac (-8) 16384)) (frac 41081 16384) = true := by decide

theorem area18_support_count : 73696 + 26880 + 880 + 32 + 128 = 101616 := by decide

/-! ## Borel t=2 jet ledger (Q_N = pi A_N) through corrected cost<=18

Each term record carries `(coeff, (a,b,c), q1,q2,q3,g0,g1)` where `(a,b,c)` are
multiplicities of `rho_{1/2}`, `rho_1`, `rho_{3/2}`. `q0` is computed from the
leading-log formula in Lean, not stored. -/

structure Term where
  coeff : Q
  a : Nat
  b : Nat
  c : Nat
  q1 : Q
  q2 : Q
  q3 : Q
  g0 : Q
  g1 : Q

def Term.weight (t : Term) : Nat := (2 ^ t.a) * (3 ^ t.b) * (4 ^ t.c)
/-- Half-integer faces are `rho_{1/2}` (`n=1`, odd) and `rho_{3/2}` (`n=3`,
odd); `rho_1` has even `n=2` and does not enter the leading log. -/
def Term.nodd (t : Term) : Nat := t.a + t.c
def Term.q0 (t : Term) : Q :=
  Q.scale (-2 * (t.nodd : Int)) (Q.mul t.coeff (Q.scale (t.weight : Int) Q.one))

def oldTerms : List Term := [
  ⟨frac 1 8, 4, 0, 0, frac (-120) 1, frac (-165) 1, frac (-85) 2, frac 2 1, frac (-12) 1⟩,
  ⟨frac 1 8, 8, 0, 0, frac (-9984) 1, frac (-43680) 1, frac (-73680) 1, frac 32 1, frac (-384) 1⟩,
  ⟨frac 21 32, 10, 0, 0, frac (-342720) 1, frac (-2013480) 1, frac (-4758180) 1, frac 672 1, frac (-10080) 1⟩,
  ⟨frac 77 512, 12, 0, 0, frac (-465696) 1, frac (-3434508) 1, frac (-10425030) 1, frac 616 1, frac (-11088) 1⟩,
  ⟨frac 89 64, 14, 0, 0, frac (-23923200) 1, frac (-212318400) 1, frac (-786774240) 1, frac 22784 1, frac (-478464) 1⟩,
  ⟨frac 15007 4096, 16, 0, 0, frac (-334235904) 1, frac (-3467697504) 1, frac (-15170516272) 1,
    frac 240112 1, frac (-5762688) 1⟩,
  ⟨frac 10 81, 4, 6, 0, frac (-777600) 1, frac (-12042000) 1, frac (-76902600) 1, frac 1440 1, frac (-43200) 1⟩,
  ⟨frac 3 256, 13, 0, 1, frac (-523008) 1, frac (-6161184) 1, frac (-30906000) 1, frac 384 1, frac (-10368) 1⟩,
  ⟨frac 41081 16384, 18, 0, 0, frac (-1171301472) 1, frac (-13909204980) 1, frac (-70148683170) 1,
    frac 657296 1, frac (-17746992) 1⟩
]

def missTerms : List Term := [
  ⟨frac 1 8, 8, 1, 0, frac (-43776) 1, frac (-286560) 1, frac (-752400) 1, frac 96 1, frac (-1536) 1⟩,
  ⟨frac 1 32, 10, 2, 0, frac (-248256) 1, frac (-2528712) 1, frac (-10742004) 1, frac 288 1, frac (-6624) 1⟩,
  ⟨frac 9 32, 12, 1, 0, frac (-3331584) 1, frac (-31669056) 1, frac (-125655840) 1, frac 3456 1, frac (-76032) 1⟩,
  ⟨frac 2 81, 4, 5, 0, frac (-44160) 1, frac (-578160) 1, frac (-3093400) 1, frac 96 1, frac (-2496) 1⟩,
  ⟨frac 1 144, 10, 3, 0, frac (-199296) 1, frac (-2462256) 1, frac (-12810680) 1, frac 192 1, frac (-5184) 1⟩,
  ⟨frac 7 48, 12, 2, 0, frac (-6300672) 1, frac (-73368960) 1, frac (-360158400) 1, frac 5376 1, frac (-139776) 1⟩,
  ⟨frac 349 256, 14, 1, 0, frac (-86440320) 1, frac (-950089680) 1, frac (-4403556360) 1, frac 67008 1, frac (-1675200) 1⟩,
  ⟨frac 1 108, 8, 4, 0, frac (-170496) 1, frac (-2243520) 1, frac (-12401632) 1, frac 192 1, frac (-5376) 1⟩,
  ⟨frac 2 81, 3, 5, 1, frac (-102144) 1, frac (-1629792) 1, frac (-10992080) 1, frac 192 1, frac (-6144) 1⟩
]

def newTerms : List Term := [
  ⟨frac 10 243, 8, 5, 0, frac (-2641920) 1, frac (-40614400) 1, frac (-792198400) 3, frac 2560 1, frac (-81920) 1⟩,
  ⟨frac 29 1296, 10, 4, 0, frac (-2253184) 1, frac (-32732880) 1, frac (-604948120) 3, frac 1856 1, frac (-57536) 1⟩,
  ⟨frac 7 1152, 12, 3, 0, frac (-927360) 1, frac (-12786480) 1, frac (-74853240) 1, frac 672 1, frac (-20160) 1⟩,
  ⟨frac 3 32, 14, 2, 0, frac (-21150720) 1, frac (-277347456) 1, frac (-1544830272) 1, frac 13824 1, frac (-400896) 1⟩,
  ⟨frac 275 512, 16, 1, 0, frac (-175718400) 1, frac (-2192889600) 1, frac (-11624870400) 1, frac 105600 1, frac (-2956800) 1⟩
]

def allTerms : List Term := oldTerms ++ missTerms ++ newTerms

def totalQ0 (l : List Term) : Q := Q.sum (l.map Term.q0)
def totalQ1 (l : List Term) : Q := Q.sum (l.map fun t => t.q1)
def totalQ2 (l : List Term) : Q := Q.sum (l.map fun t => t.q2)
def totalQ3 (l : List Term) : Q := Q.sum (l.map fun t => t.q3)
def totalG0 (l : List Term) : Q := Q.sum (l.map fun t => t.g0)
def totalG1 (l : List Term) : Q := Q.sum (l.map fun t => t.g1)

theorem q0_old : Q.eq (totalQ0 oldTerms) (frac (-32035216) 1) = true := by decide
theorem q0_miss : Q.eq (totalQ0 missTerms) (frac (-2104704) 1) = true := by decide
theorem q0_new : Q.eq (totalQ0 newTerms) (frac (-3860480) 1) = true := by decide
theorem q0_all : Q.eq (totalQ0 allTerms) (frac (-38000400) 1) = true := by decide

theorem q1_all : Q.eq (totalQ1 allTerms) (frac (-1831151992) 1) = true := by decide
theorem q2_all : Q.eq (totalQ2 allTerms) (frac (-21234143413) 1) = true := by decide
theorem q3_all : Q.eq (totalQ3 allTerms) (frac (-629276828575) 6) = true := by decide
theorem g0_all : Q.eq (totalG0 allTerms) (frac 1124746 1) = true := by decide
theorem g1_all : Q.eq (totalG1 allTerms) (frac (-29498956) 1) = true := by decide

def cost16Terms : List Term := oldTerms.take 8 ++ missTerms
theorem q0_cost16 : Q.eq (totalQ0 cost16Terms) (frac (-10477264) 1) = true := by decide
theorem q1_cost16 : Q.eq (totalQ1 cost16Terms) (frac (-457158936) 1) = true := by decide
theorem q2_cost16 : Q.eq (totalQ2 cost16Terms) (frac (-4768567617) 1) = true := by decide
theorem g0_cost16 : Q.eq (totalG0 cost16Terms) (frac 342938 1) = true := by decide
theorem g1_cost16 : Q.eq (totalG1 cost16Terms) (frac (-8234652) 1) = true := by decide

def partial18Terms : List Term := oldTerms ++ missTerms
theorem q0_partial18 : Q.eq (totalQ0 partial18Terms) (frac (-34139920) 1) = true := by decide
theorem q1_partial18 : Q.eq (totalQ1 partial18Terms) (frac (-1628460408) 1) = true := by decide
theorem q2_partial18 : Q.eq (totalQ2 partial18Terms) (frac (-18677772597) 1) = true := by decide
theorem g0_partial18 : Q.eq (totalG0 partial18Terms) (frac 1000234 1) = true := by decide
theorem g1_partial18 : Q.eq (totalG1 partial18Terms) (frac (-25981644) 1) = true := by decide

/-- Ratio `E_u / (2 C_log) = Q1 / (2 Q0)` for the full corrected cost<=18 jet. -/
theorem stokes_ratio_all :
    Q.eq (Q.mul (totalQ1 allTerms) (frac 1 1))
      (Q.mul (Q.mul (frac 2 1) (totalQ0 allTerms)) (frac 228893999 9500100)) = true := by decide

/-- Leading lateral magnitude `2 |Q0| = 76000800`. -/
theorem leading_magnitude_all :
    Q.eq (Q.scale (-2) (totalQ0 allTerms)) (frac 76000800 1) = true := by decide

theorem no_cancellation_cost16 : (totalQ0 cost16Terms).num < 0 ∧
    (totalQ1 cost16Terms).num < 0 ∧ (totalQ2 cost16Terms).num < 0 := by decide

theorem no_cancellation_all : (totalQ0 allTerms).num < 0 ∧
    (totalQ1 allTerms).num < 0 ∧ (totalQ2 allTerms).num < 0 ∧
    (totalQ3 allTerms).num < 0 := by decide

/-! ## Cube-cochain parity exclusion

A cube boundary row lists its incident plaquette faces (six distinct faces in
the 4D cubical complex). A central-sign assignment `s` is a 2-cocycle if every
cube boundary carries an even number of `-I` faces. A singleton `-I` support
cannot satisfy that condition on any cube containing the face. -/

def oddOn (b0 : Nat) (x : Nat) : Nat := if x = b0 then 1 else 0

def lsum : List Nat → Nat
  | [] => 0
  | x :: xs => x + lsum xs

theorem lsum_map_oddOn_none (b0 : Nat) :
    ∀ (row : List Nat), b0 ∉ row →
      lsum (row.map (fun x => oddOn b0 x)) = 0
  | [], _ => rfl
  | x :: xs, h => by
      have hx : x ≠ b0 := by
        intro hxb
        apply h
        rw [← hxb]
        exact List.mem_cons_self ..
      have hxs : b0 ∉ xs := fun hm => h (List.mem_cons_of_mem x hm)
      have hx0 : oddOn b0 x = 0 := by simp [oddOn, hx]
      have ih := lsum_map_oddOn_none b0 xs hxs
      change oddOn b0 x + lsum (xs.map (fun y => oddOn b0 y)) = 0
      rw [hx0, ih]

theorem lsum_map_oddOn_mem (b0 : Nat) :
    ∀ (row : List Nat), row.Nodup → b0 ∈ row →
      lsum (row.map (fun x => oddOn b0 x)) % 2 = 1
  | [], _, hm => by simp at hm
  | x :: xs, hnd, hm => by
      have hnd' : xs.Nodup := (List.nodup_cons.mp hnd).2
      have hxnot : x ∉ xs := (List.nodup_cons.mp hnd).1
      by_cases hx : x = b0
      · have hbnot : b0 ∉ xs := by
          rw [← hx]; exact hxnot
        have hzero := lsum_map_oddOn_none b0 xs hbnot
        have hx1 : oddOn b0 x = 1 := by simp [oddOn, hx]
        change (oddOn b0 x + lsum (xs.map (fun y => oddOn b0 y))) % 2 = 1
        rw [hx1, hzero]
      · have hmem : b0 ∈ xs := by
          rcases List.mem_cons.mp hm with h | h
          · exact absurd h.symm hx
          · exact h
        have ih := lsum_map_oddOn_mem b0 xs hnd' hmem
        have hx0 : oddOn b0 x = 0 := by simp [oddOn, hx]
        change (oddOn b0 x + lsum (xs.map (fun y => oddOn b0 y))) % 2 = 1
        rw [hx0, Nat.zero_add]
        exact ih

/-- No cube-boundary parity cocycle can be the singleton at `b0` whenever some
cube boundary row is noduplicate and contains `b0`. -/
theorem singleton_odd_face_forbidden
    (rows : List (List Nat)) (b0 : Nat)
    (hcocycle : ∀ row ∈ rows, lsum (row.map (oddOn b0)) % 2 = 0)
    (row0 : List Nat) (hrow : row0 ∈ rows) (hnd : row0.Nodup) (hmem : b0 ∈ row0) :
    False := by
  have hodd := lsum_map_oddOn_mem b0 row0 hnd hmem
  have heven := hcocycle row0 hrow
  rw [hodd] at heven
  exact absurd heven (by decide)

/-- A 4D cube has six distinct incident plaquettes; the count is even. -/
theorem cube_six_faces_even : 6 % 2 = 0 := by decide

end YM.W51.C17
