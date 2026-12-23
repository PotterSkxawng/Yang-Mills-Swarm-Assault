import Init

/-!
# YM.W38_134.Core - Campaign C08 rational/finite core

Formalization/reproducibility deliverable (report-134, F1) for Campaign C08
(constructive RG, `(CF)_SN`, spin-network positivity, terminal landing).

Everything here is pure Lean core (`Init`, `Rat`, `Nat`, `Bool`): no Mathlib,
no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`.  Every theorem
is a closed rational/polynomial/finite-combinatorial identity or inequality
that is the exact arithmetic core of the campaign's finite claims.  No theorem
here states anything about the actual 4D SU(2) Wilson measure; the measure-side
targets `(CB0)`/`(CB1)`, `(CF)_SN`, `(UCA*)`, `E` remain `OPEN`.

Main groups:
* `a1_beta8_surface_sum`, `beta_eff_*`, `wilson_prediction_beta8`,
  `ratio_exact_over_wilson`, `mismatch_beta8`: one-step coarse action at
  order `β^8` (planar + 16 bumped surfaces, Wilson mismatch `8/27` and
  `19/884736`).
* `two_coupling_*`: two-coupling single-plaquette kill (`-30`, `-31/82944`).
* `cb1_*`, `rank2_psi_*`: exact `(CB1)` threshold identities and the rank-2
  `X≤1/8192` vs `ψ≤1/4097` separation certificate.
* `C_star_identity`, `q_*`, `wrapping_factor_17`, `bulk_cancellation`,
  `uca_literal_*`, `n0crit*`: KP consumer constants, common-spec bulk
  cancellation, literal-`(UCA)` counterexample arithmetic, and rational cores
  of the `n_0^crit` threshold certificates at `n=18,19`.
* `link_tensor_spin_projector_form`: exact identity over all `2^8 = 256`
  index tuples expressing the 4-fundamental link tensor in the positive
  spin-projector basis `P0⊗P0 + (1/3) P1⊗P1` (basis-qualified recoupling
  positivity).
* `sixj_*`: exact Racah-formula 6j values (`6j = S * sqrt(D2)`), including
  `{1/2 1/2 1; 1/2 3/2 1} = {1/2 1/2 1; 1 1 1/2} = -1/3`,
  `{1/2 1/2 1; 1/2 1/2 1} = {1 1 1; 1 1 1} = +1/6`, and the negative
  all-positive example `{2 2 2; 2 2 2} = -3/70`.
* `fusion_rank*`: exact `N_e(m^6) = ((m+2)^4 - m^4)/16 = (m+1)(m^2+2m+2)/2`.
-/

namespace YM.W38_134

/-! ## 1. Terminal landing: one-step coarse action and `(CB1)` arithmetic -/

theorem a1_beta8_surface_sum :
    (1 : Rat) / 6144 + (1 : Rat) / 2048 = (1 : Rat) / 1536 := by grind

theorem beta_eff_beta4 :
    ((1 : Rat) / 64) / 2 = (1 : Rat) / 128 := by grind

theorem beta_eff_beta6 :
    (-(1 : Rat) / 384) / 2 = -(1 : Rat) / 768 := by grind

theorem beta_eff_beta8 :
    ((1 : Rat) / 768) / 2 = (1 : Rat) / 1536 := by grind

theorem wilson_prediction_beta8 :
    3 * (((1 : Rat) / 64) ^ 2 / 24) = (1 : Rat) / 32768 := by grind

theorem ratio_exact_over_wilson :
    ((1 : Rat) / 110592) / ((1 : Rat) / 32768) = (8 : Rat) / 27 := by grind

theorem mismatch_beta8 :
    (1 : Rat) / 32768 - (1 : Rat) / 110592 = (19 : Rat) / 884736 := by grind

theorem two_coupling_ratio :
    (-(5 : Rat) / 13824) / ((1 : Rat) / 82944) = -30 := by grind

theorem two_coupling_mismatch :
    (-(5 : Rat) / 13824) - (1 : Rat) / 82944 = -(31 : Rat) / 82944 := by grind

theorem cb1_linear_identity :
    (2 : Rat) / 8192 - (1 : Rat) / 4097 = (1 : Rat) / 16781312 := by grind

theorem cb1_linear_pos :
    (0 : Rat) < (1 : Rat) / 16781312 := by grind

theorem cb1_quadratic_identity :
    (2 : Rat) * ((1 : Rat) / 8192) - (3 : Rat) * ((1 : Rat) / 8192) ^ 2
        - (1 : Rat) / 4097
      = (4093 : Rat) / 274945015808 := by grind

theorem cb1_quadratic_pos :
    (0 : Rat) < (4093 : Rat) / 274945015808 := by grind

theorem rank2_psi_certificate :
    (2 : Rat) * ((1 : Rat) / 8192)
        - ((1 : Rat) / 8192) ^ 2 / ((1 : Rat) - (1 : Rat) / 8192) ^ 2
        - (1 : Rat) / 4097
      = (50311169 : Rat) / 1125899856515072 := by grind

theorem rank2_psi_pos :
    (0 : Rat) < (50311169 : Rat) / 1125899856515072 := by grind

/-! ## 2. KP consumer constants, wrapping factor, and literal-`(UCA)` core -/

theorem C_star_identity :
    ((1708 : Rat) / 25) * ((2 : Rat) / 137) = (3416 : Rat) / 3425 := by grind

theorem q_lt_one :
    (3416 : Rat) / 3425 < 1 := by grind

theorem q_complement :
    1 - (3416 : Rat) / 3425 = (9 : Rat) / 3425 := by grind

/-- Abstract wrapping-factor `17` inequality: if `|a|,|b| ≤ M` then
`|16a − b| ≤ 17M`. -/
theorem wrapping_factor_17 {a b M : Rat}
    (ha1 : -M ≤ a) (ha2 : a ≤ M) (hb1 : -M ≤ b) (hb2 : b ≤ M) :
    -(17 * M) ≤ 16 * a - b ∧ 16 * a - b ≤ 17 * M := by grind

/-- Bulk cancellation at the two fixed tori `n_0` and `2 n_0` when a single
translation-invariant activity family with free-energy density `f` is used. -/
theorem bulk_cancellation (n0 f : Rat) :
    16 * n0 ^ 4 * f - (2 * n0) ^ 4 * f = 0 := by grind

/-- Rational surrogate for the literal-`(UCA)` counterexample at `n_0 = 2`,
`u = 1/100`: using `log(1+u) > u - u^2/2`, the exact defect exceeds `2/137`. -/
theorem uca_literal_value :
    (16 : Rat) * (2 : Rat) ^ 4 * ((1 : Rat) / 100 - ((1 : Rat) / 100) ^ 2 / 2)
      = (1592 : Rat) / 625 := by grind

theorem uca_literal_exceeds_threshold :
    (2 : Rat) / 137
      < 16 * (2 : Rat) ^ 4 * ((1 : Rat) / 100 - ((1 : Rat) / 100) ^ 2 / 2) := by grind

/-- Rational core of the `n_0^crit(1,1,1) = 19` certificate: with `e > 27/10`,
`17 * 19^4 * e^{-19} < 2/137`. -/
theorem n0crit19_rational_core :
    17 * (19 : Rat) ^ 4 ≤ ((2 : Rat) / 137) * ((27 : Rat) / 10) ^ 19 := by grind

/-- Rational core of the `n=18` failure: with `e < 272/100`,
`17 * 18^4 * e^{-18} > 2/137`. -/
theorem n0crit18_rational_core :
    ((2 : Rat) / 137) * ((272 : Rat) / 100) ^ 18 < 17 * (18 : Rat) ^ 4 := by grind

/-! ## 3. Recoupling: fundamental link tensor in the spin-projector basis -/

/-- Kronecker delta on `Bool = {0,1}` (as `Int`). -/
def dlt (i j : Bool) : Int := if i = j then 1 else 0

/-- Levi-Civita `ε` on two indices, `ε_{01}=1, ε_{10}=-1`. -/
def lvc (i j : Bool) : Int :=
  if i = false ∧ j = true then 1
  else if i = true ∧ j = false then -1
  else 0

/-- `6 * T4` in the delta/epsilon pairing basis (`T4 = 1/3 S1 + 1/3 S2 - 1/6 S3 - 1/6 S4`). -/
def T4n (a b c d e f g h : Bool) : Int :=
  2 * dlt a e * dlt c g * dlt b f * dlt d h
    + 2 * lvc a c * lvc e g * lvc b d * lvc f h
    - lvc a c * lvc e g * dlt b f * dlt d h
    - dlt a e * dlt c g * lvc b d * lvc f h

/-- `2 * P0` as an integer kernel (`P0 = (1/2) ε ε`). -/
def p0n (a c e g : Bool) : Int := lvc a c * lvc e g

/-- `2 * P1` as an integer kernel (`P1 = δδ − P0`). -/
def p1n (a c e g : Bool) : Int :=
  2 * dlt a e * dlt c g - p0n a c e g

/-- Exact identity `2*T4 = 3*P0⊗P0 + P1⊗P1` on all `2^8 = 256` tuples:
the 4-fundamental link tensor is the positive spin-projector combination
`P0⊗P0 + (1/3) P1⊗P1`. -/
theorem link_tensor_spin_projector_form :
    ∀ a b c d e f g h : Bool,
      2 * T4n a b c d e f g h
        = 3 * (p0n a c e g * p0n b d f h) + p1n a c e g * p1n b d f h := by
  decide

/-! ## 4. Exact Racah 6j rational values (doubled spins) -/

/-- Factorial on `Nat`. -/
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

/-- Triangle condition on doubled spins `a,b,c`. -/
def triOk (a b c : Nat) : Bool :=
  (a + b + c) % 2 == 0 && a + b ≥ c && b + c ≥ a && c + a ≥ b

/-- Squared triangle coefficient `Δ(a,b,c)^2` (doubled spins). -/
def deltaSq (a b c : Nat) : Rat :=
  if triOk a b c then
    (((fact ((a + b - c) / 2) * fact ((a - b + c) / 2)
        * fact ((b + c - a) / 2) : Nat)) : Rat)
      / ((fact ((a + b + c) / 2 + 1) : Nat) : Rat)
  else 0

/-- Sign `(-1)^z` as a rational. -/
def sgnRat (z : Nat) : Rat := if z % 2 == 0 then 1 else -1

/-- One Racah summand with all factorial arguments guarded by the four lower
triangle bounds and the three upper bounds. -/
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

/-- Bounded sum of `racahTerm` over `z = z0, ..., zmax`. -/
def sumRacah (A B C D E F z zmax : Nat) : Nat → Rat
  | 0 => 0
  | fuel + 1 =>
      if z ≤ zmax then racahTerm A B C D E F z + sumRacah A B C D E F (z + 1) zmax fuel
      else 0

/-- Racah sum `S(A,B,C,D,E,F)` for doubled spins; `6j = S * sqrt(D2)`. -/
def racahSum (A B C D E F : Nat) : Rat :=
  let zmin := max (max ((A + B + C) / 2) ((A + E + F) / 2))
      (max ((D + B + F) / 2) ((D + E + C) / 2))
  let zmax := min (min ((A + B + D + E) / 2) ((A + C + D + F) / 2))
      ((B + C + E + F) / 2)
  sumRacah A B C D E F zmin zmax (zmax + 1)

/-- Product of four squared triangle coefficients `D2`. -/
def sixjD2 (A B C D E F : Nat) : Rat :=
  deltaSq A B C * deltaSq A E F * deltaSq D B F * deltaSq D E C

/-- `{1/2 1/2 1; 1/2 3/2 1} = -1/3` exactly (doubled spins `(1,1,2,1,3,2)`):
Racah sum `S = -24`, `D2 = 1/5184`, so `6j = S * sqrt(D2) = -1/3`. -/
theorem sixj_half_half_1_half_3half_1 :
    racahSum 1 1 2 1 3 2 = -24 ∧ sixjD2 1 1 2 1 3 2 = (1 : Rat) / 5184 := by
  constructor
  · simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  · simp [sixjD2, deltaSq, triOk, fact]
    grind

/-- `{1/2 1/2 1; 1 1 1/2} = -1/3` exactly (doubled spins `(1,1,2,2,2,1)`):
`S = -24`, `D2 = 1/5184`. -/
theorem sixj_half_half_1_1_1_half :
    racahSum 1 1 2 2 2 1 = -24 ∧ sixjD2 1 1 2 2 2 1 = (1 : Rat) / 5184 := by
  constructor
  · simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  · simp [sixjD2, deltaSq, triOk, fact]
    grind

/-- Positive control `{1/2 1/2 1; 1/2 1/2 1} = +1/6`: `S = 6`, `D2 = 1/1296`. -/
theorem sixj_half_half_1_control :
    racahSum 1 1 2 1 1 2 = 6 ∧ sixjD2 1 1 2 1 1 2 = (1 : Rat) / 1296 := by
  constructor
  · simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  · simp [sixjD2, deltaSq, triOk, fact]
    grind

/-- Integer-spin control `{1 1 1; 1 1 1} = +1/6`: `S = 96`, `D2 = 1/331776`. -/
theorem sixj_1_1_1_control :
    racahSum 2 2 2 2 2 2 = 96 ∧ sixjD2 2 2 2 2 2 2 = (1 : Rat) / 331776 := by
  constructor
  · simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  · simp [sixjD2, deltaSq, triOk, fact]
    grind

/-- Negative all-positive example `{2 2 2; 2 2 2} = -3/70`:
`S = -17010`, `D2 = 1/157529610000`. -/
theorem sixj_2_2_2_neg :
    racahSum 4 4 4 4 4 4 = -17010 ∧
      sixjD2 4 4 4 4 4 4 = (1 : Rat) / 157529610000 := by
  constructor
  · simp [racahSum, sumRacah, racahTerm, sgnRat, fact]
    grind
  · simp [sixjD2, deltaSq, triOk, fact]
    grind

/-! ## 5. Fusion rank `N_e(m^6)` -/

/-- Exact fusion rank `N_e(m^6) = ((m+2)^4 − m^4)/16 = (m+1)(m^2+2m+2)/2`. -/
theorem fusion_rank (m : Rat) :
    ((m + 2) ^ 4 - m ^ 4) / 16 = (m + 1) * (m ^ 2 + 2 * m + 2) / 2 := by grind

theorem fusion_rank_1 : ((1 + 2 : Rat) ^ 4 - 1 ^ 4) / 16 = 5 := by grind

theorem fusion_rank_2 : ((2 + 2 : Rat) ^ 4 - 2 ^ 4) / 16 = 15 := by grind

theorem fusion_rank_3 : ((3 + 2 : Rat) ^ 4 - 3 ^ 4) / 16 = 34 := by grind

end YM.W38_134
