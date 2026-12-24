import Init

/-!
# YM.W38_383.Core - certified algebra for the sharp R9 margin threshold and the report-222 pair certificate

Self-contained Lean 4 core file (imports only `Init`; no Mathlib, no `sorry`,
no custom `axiom`, no `native_decide`).

Two kernel-checked algebraic cores:

1. `sharp_threshold_iff`, `sharp_boundary_dominates`, and the explicit
   rational witness `old16_witness`: the sharp R9 boundary/interior threshold is
   `K1starSharp n0 a = n0 (1-a)^2 / (4 (1+a))` (report-175; reconfirmed report-222),
   four times the lossy `/16` value still printed in the public `W37_377`
   Lean core/report. The new derivative numerator is
   `2 K1 u0 (u0+m) - n0 m^2`; the old `/16` condition is strictly weaker and
   is refuted as a necessary condition by the rational witness
   `n0=2, a=0, K1=1/4`.

2. `pair_identity`, `pairNum_nonneg`, `pair_cert_reduced`, and
   `pair_exp_ge`: the exact rational identity and nonnegativity certificate at
   the heart of the report-222 (Campaign C14) pair certificate (PC) repairing the
   product-Gaussian all-chaos coherence theorem `R_coh <= n'^3` (sharp C=1):
   `c ((1+y)/(c+x) + (1+x)/(c+y)) - 2 = ((x-y)^2 + (c-1)(c(x+y)+x^2+y^2))/((c+x)(c+y)) >= 0`.
-/

namespace YM.W38_383

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ ≤ b * c⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp

/-! ## Part 1: sharp R9 margin-scale threshold (/4), erratum to public /16 -/

/-- Numerator of `d/dm [-log(u0+m) - 2 K_inf(m)/n0]` with
`K_inf(m) = K0 + K1 + K1 u0 / m`: `2 K1 u0 (u0+m) - n0 m^2`. -/
def sharpDerivNum (n0 K1 u0 m : Rat) : Rat :=
  2 * K1 * u0 * (u0 + m) - n0 * m ^ 2

/-- Sharp report-175 boundary/interior threshold `n0 (1-a)^2 / (4(1+a))`. -/
def K1starSharp (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (4 * (1 + a))

/-- Lossy report-286/report-377 `/16` threshold retained for comparison only. -/
def K1starOld (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- Exact threshold equivalence at the boundary `u0 = 1+a`, `m = 1-a`
(`u = 2`). -/
theorem sharp_threshold_iff {n0 K1 a : Rat} (_hn0 : 0 < n0) (_ha : 0 < 1 + a) :
    sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔ K1 ≤ K1starSharp n0 a := by
  have hnum : sharpDerivNum n0 K1 (1 + a) (1 - a) =
      4 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by
    unfold sharpDerivNum
    have hsum : (1 + a) + (1 - a) = 2 := by grind
    rw [hsum, rat_pow_two]
    grind
  rw [hnum]
  unfold K1starSharp
  have hden : 0 < 4 * (1 + a) := by grind
  constructor
  · intro h
    have h' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    rw [rat_le_div_iff hden]
    grind
  · intro h
    have h' : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
      have := (rat_le_div_iff hden).mp h
      grind
    grind

/-- Boundary dominance for the sharp objective: if `0 ≤ a < 1` and
`K1 ≤ K1starSharp n0 a`, then the derivative numerator is `≤ 0` for every
`m ≥ 1-a` (so the boundary `m = 1-a` dominates the interior). -/
theorem sharp_boundary_dominates {n0 K1 a m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1)
    (hK : K1 ≤ K1starSharp n0 a) (hm : 1 - a ≤ m) :
    sharpDerivNum n0 K1 (1 + a) m ≤ 0 := by
  have hu0 : 0 < 1 + a := by grind
  have hbase : sharpDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 :=
    (sharp_threshold_iff hn0 hu0).mpr hK
  have hfac : sharpDerivNum n0 K1 (1 + a) m =
      sharpDerivNum n0 K1 (1 + a) (1 - a) +
        (m - (1 - a)) * (2 * K1 * (1 + a) - n0 * (m + (1 - a))) := by
    unfold sharpDerivNum
    rw [rat_pow_two, rat_pow_two]
    grind
  have hnonneg : 0 ≤ m - (1 - a) := by grind
  have hlin : 2 * K1 * (1 + a) - n0 * (m + (1 - a)) ≤ 0 := by
    have hmul := Rat.mul_le_mul_of_nonneg_left hK (by grind : 0 ≤ 2 * (1 + a))
    have hthr : 2 * K1starSharp n0 a * (1 + a) = n0 * (1 - a) ^ 2 / 2 := by
      unfold K1starSharp
      rw [rat_pow_two]
      have hden : 4 * (1 + a) ≠ 0 := by grind
      simp only [Rat.div_def]
      grind
    have h1 : 2 * K1 * (1 + a) ≤ n0 * (1 - a) ^ 2 / 2 := by
      calc
        2 * K1 * (1 + a) ≤ 2 * K1starSharp n0 a * (1 + a) := by grind
        _ = n0 * (1 - a) ^ 2 / 2 := hthr
    have h2 : n0 * (1 - a) ^ 2 / 2 ≤ n0 * (1 - a) := by
      have hpos : 0 < 1 - a := by grind
      have hsq : (1 - a) ^ 2 ≤ 2 * (1 - a) := by
        rw [rat_pow_two]
        have h1le : 1 - a ≤ 2 := by grind
        have := Rat.mul_le_mul_of_nonneg_right h1le (by grind : 0 ≤ 1 - a)
        grind
      have hmul2 : n0 * (1 - a) ^ 2 ≤ 2 * (n0 * (1 - a)) := by
        have := Rat.mul_le_mul_of_nonneg_left hsq (Rat.le_of_lt hn0)
        grind
      simp only [Rat.div_def]
      grind
    have h3 : n0 * (1 - a) ≤ n0 * (m + (1 - a)) := by
      have : 2 * (1 - a) ≤ m + (1 - a) := by grind
      have h2le : 1 - a ≤ 2 * (1 - a) := by grind
      exact Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h2le this) (Rat.le_of_lt hn0)
    grind
  have hprod : (m - (1 - a)) * (2 * K1 * (1 + a) - n0 * (m + (1 - a))) ≤ 0 := by
    have hneg : 0 ≤ -(2 * K1 * (1 + a) - n0 * (m + (1 - a))) := by grind
    have h := Rat.mul_nonneg hnonneg hneg
    grind
  rw [hfac]
  grind

/-- Exact relation: the sharp `/4` threshold is four times the old `/16`
threshold (when `1+a ≠ 0`). -/
theorem sharp_eq_four_mul_old {n0 a : Rat} (ha : 1 + a ≠ 0) :
    K1starSharp n0 a = 4 * K1starOld n0 a := by
  unfold K1starSharp K1starOld
  have h4 : 16 * (1 + a) ≠ 0 := by grind
  simp only [Rat.div_def]
  grind

/-- Explicit kernel checked counterexample showing the old `/16` threshold
is not a necessary boundary condition: at `n0=2, a=0, K1=1/4` the old
condition fails (`1/4 > 1/8`) while the sharp condition holds (`1/4 ≤ 1/2`)
and the derivative numerator equals `-1`. -/
theorem old16_witness :
    ¬ ((1 / 4 : Rat) ≤ K1starOld 2 0) ∧
      (1 / 4 : Rat) ≤ K1starSharp 2 0 ∧
      sharpDerivNum 2 (1 / 4) 1 1 = -1 ∧
      K1starSharp 2 0 = 4 * K1starOld 2 0 := by
  unfold K1starOld K1starSharp sharpDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem sharp_calibration :
    K1starSharp 2 0 = 1 / 2 ∧ K1starOld 2 0 = 1 / 8 ∧
      sharpDerivNum 2 (1 / 2) 1 1 = 0 ∧
      2 * (1 / 2) * (1 + 1) - 2 * (1 - 0) ^ 2 / 2 = 0 := by
  unfold K1starOld K1starSharp sharpDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

/-! ## Part 2: report-222 pair certificate algebra (sharp coherence repair) -/

/-- The numerator identity behind report-222's pair certificate (PC). -/
def pairNum (c x y : Rat) : Rat :=
  (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2)

theorem pair_identity {c x y : Rat} (hx : c + x ≠ 0) (hy : c + y ≠ 0) :
    c * ((1 + y) / (c + x) + (1 + x) / (c + y)) - 2 =
      pairNum c x y / ((c + x) * (c + y)) := by
  unfold pairNum
  simp only [Rat.pow_succ]
  simp only [Rat.div_def]
  grind

theorem pairNum_nonneg {c x y : Rat} (hc : 1 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ pairNum c x y := by
  unfold pairNum
  have h1 : 0 ≤ (x - y) ^ 2 := rat_sq_nonneg (x - y)
  have h2 : 0 ≤ c - 1 := by grind
  have h3 : 0 ≤ c * (x + y) + x ^ 2 + y ^ 2 := by
    have hx2 : 0 ≤ x ^ 2 := rat_sq_nonneg x
    have hy2 : 0 ≤ y ^ 2 := rat_sq_nonneg y
    have hsum : 0 ≤ x + y := by grind
    have hcx : 0 ≤ c * (x + y) := Rat.mul_nonneg (by grind) hsum
    grind
  exact Rat.add_nonneg h1 (Rat.mul_nonneg h2 h3)

/-- Reduced pair-certificate inequality: for `c ≥ 1`, `x,y ≥ 0`
(and positive denominators),
`c ((1+y)/(c+x) + (1+x)/(c+y)) ≥ 2`. -/
theorem pair_cert_reduced {c x y : Rat} (hc : 1 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hcx : c + x ≠ 0) (hcy : c + y ≠ 0) :
    2 ≤ c * ((1 + y) / (c + x) + (1 + x) / (c + y)) := by
  have hid := pair_identity (c := c) (x := x) (y := y) hcx hcy
  have hnum := pairNum_nonneg hc hx hy
  have hdx : 0 < c + x := by grind
  have hdy : 0 < c + y := by grind
  have hden : 0 < (c + x) * (c + y) := Rat.mul_pos hdx hdy
  have hnonneg : 0 ≤ pairNum c x y / ((c + x) * (c + y)) :=
    rat_div_nonneg hnum hden
  have hdiff : 0 ≤ c * ((1 + y) / (c + x) + (1 + x) / (c + y)) - 2 := by
    rw [hid]
    exact hnonneg
  grind

/-- `2^n ≥ 1 + n` over `Rat`. -/
def pow2R : Nat → Rat
  | 0 => 1
  | n + 1 => 2 * pow2R n

theorem pow2R_ge_one_add (n : Nat) :
    (1 : Rat) + (n : Rat) ≤ pow2R n := by
  induction n with
  | zero =>
      have h : ((0 : Nat) : Rat) = 0 := rfl
      rw [h, pow2R, Rat.add_zero]
      exact Rat.le_refl
  | succ n ih =>
      have hcast : ((n + 1 : Nat) : Rat) = (n : Rat) + 1 := by
        simp
      have hp : pow2R (n + 1) = 2 * pow2R n := rfl
      rw [hcast, hp]
      have h2 : 2 * ((1 : Rat) + n) ≤ 2 * pow2R n :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      grind

/-- Exponential form used in report-222: for natural `c ≥ 1, x, y ≥ 0`,
`c (2^y/(c+x) + 2^x/(c+y)) ≥ 2`. -/
theorem pair_exp_ge (c x y : Nat) (hc : 1 ≤ c) :
    2 ≤ (c : Rat) *
      (pow2R y / ((c : Rat) + (x : Rat)) + pow2R x / ((c : Rat) + (y : Rat))) := by
  have hx : (0 : Rat) ≤ (x : Rat) := Rat.natCast_nonneg
  have hy : (0 : Rat) ≤ (y : Rat) := Rat.natCast_nonneg
  have hcR : (1 : Rat) ≤ (c : Rat) := by exact_mod_cast hc
  have hpx := pow2R_ge_one_add x
  have hpy := pow2R_ge_one_add y
  have hcx : (c : Rat) + (x : Rat) ≠ 0 := by
    have : 0 < (c : Rat) + (x : Rat) := by grind
    exact Rat.ne_of_gt this
  have hcy : (c : Rat) + (y : Rat) ≠ 0 := by
    have : 0 < (c : Rat) + (y : Rat) := by grind
    exact Rat.ne_of_gt this
  have hred := pair_cert_reduced (c := (c : Rat)) (x := (x : Rat)) (y := (y : Rat))
    hcR hx hy hcx hcy
  have hdx : 0 < (c : Rat) + (x : Rat) := by grind
  have hdy : 0 < (c : Rat) + (y : Rat) := by grind
  have h1 : (1 + (y : Rat)) / ((c : Rat) + (x : Rat)) ≤
      pow2R y / ((c : Rat) + (x : Rat)) := by
    rw [Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right hpy
      (Rat.le_of_lt ((Rat.inv_pos).mpr hdx))
  have h2 : (1 + (x : Rat)) / ((c : Rat) + (y : Rat)) ≤
      pow2R x / ((c : Rat) + (y : Rat)) := by
    rw [Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right hpx
      (Rat.le_of_lt ((Rat.inv_pos).mpr hdy))
  have hsum : (1 + (y : Rat)) / ((c : Rat) + (x : Rat)) +
      (1 + (x : Rat)) / ((c : Rat) + (y : Rat)) ≤
      pow2R y / ((c : Rat) + (x : Rat)) + pow2R x / ((c : Rat) + (y : Rat)) := by
    grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hsum
    (Rat.le_of_lt (by grind : (0 : Rat) < (c : Rat)))
  exact Rat.le_trans hred hmul

end YM.W38_383
