import Init

/-!
# C23Core

Kernel-checked rational/algebraic core for the C23 certification ledger
("Certification, Lean, and statement-fidelity closure").

This module is a repaired and strengthened version of the abandoned report C23
candidate core, which failed to compile, contained a false theorem
`seam_row_4_eq_trace`, and stated two vacuous tautologies (`series_beta4`,
`series_beta6`).  Every theorem below is checked by the Lean kernel from
`import Init` only: no Mathlib, no `sorry`, no custom `axiom`, no
`native_decide`, no `unsafe`.

Scope: exact rational identities and inequalities, exact integer evaluation of
the seam polynomials, and finite calibration arithmetic.  Transcendental
constants (`delta`, `Phi_MAC`, `Phi_*`, roots, Bessel series coefficients) are
NOT formalized here; the statement-fidelity table and the exact-`Fraction`
replay script cover the analytic layer.  Nothing here is an actual 4D SU(2)
Wilson theorem.
-/

namespace YM.C23Core

/-! ## Helper: squares are nonnegative in `Rat` -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rcases Rat.le_total (a := (0 : Rat)) (b := x) with h | h
  · exact Rat.pow_nonneg h
  · have hnx : 0 ≤ -x := by
      have h' := Rat.neg_le_neg h
      simpa using h'
    have h2 : 0 ≤ (-x) ^ 2 := Rat.pow_nonneg hnx
    have hpow2 : ∀ y : Rat, y ^ 2 = y * y := by
      intro y
      rw [show (2 : Nat) = 1 + 1 from rfl, Rat.pow_succ, Rat.pow_one]
    have he : (-x) ^ 2 = x ^ 2 := by
      rw [hpow2, hpow2, Rat.neg_mul, Rat.mul_neg, Rat.neg_neg]
    rwa [he] at h2

/-! ## A. Sharp `/4` Gram threshold and the superseded lossy `/16` value -/

def K1star (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))
def K1lossy (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- At `(n0,a)=(2,0)` the sharp `/4` threshold is `1/2`, four times the old `/16` value `1/8`. -/
theorem sharp_threshold_at_2_0 : K1star 2 0 = (1 : Rat) / 2 := by
  unfold K1star
  simp only [Rat.div_def]
  grind

theorem lossy_threshold_at_2_0 : K1lossy 2 0 = (1 : Rat) / 8 := by
  unfold K1lossy
  simp only [Rat.div_def]
  grind

theorem sharp_threshold_four_times_lossy :
    K1star 2 0 = 4 * K1lossy 2 0 := by
  unfold K1star K1lossy
  simp only [Rat.div_def]
  grind

theorem lossy_misclassifies_boundary : K1lossy 2 0 ≠ K1star 2 0 := by
  rw [lossy_threshold_at_2_0, sharp_threshold_at_2_0]
  simp only [Rat.div_def]
  grind

/-! ## B. Collapsed seam row sums and Krawtchouk trace -/

def Wactual (n : Rat) : Rat := 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97
def Rw (n : Rat) : Rat := 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15

/-- Exact seam difference identity `W_actual - 16 R_w = 72 n^2 - 200 n + 143`. -/
theorem seam_difference (n : Rat) :
    Wactual n - 16 * Rw n = 72 * n ^ 2 - 200 * n + 143 := by
  unfold Wactual Rw
  grind

/-- Completing the square: `72 n^2 - 200 n + 143 = 72 (n - 25/18)^2 + 37/9`. -/
theorem seam_completed_square (n : Rat) :
    72 * n ^ 2 - 200 * n + 143 = 72 * (n - (25 : Rat) / 18) ^ 2 + (37 : Rat) / 9 := by
  simp only [Rat.div_def]
  grind

/-- The seam difference is strictly positive for every rational `n`. -/
theorem seam_difference_positive (n : Rat) :
    0 < Wactual n - 16 * Rw n := by
  rw [seam_difference, seam_completed_square]
  have hsq : (0 : Rat) ≤ (n - (25 : Rat) / 18) ^ 2 := rat_sq_nonneg _
  have h72 : (0 : Rat) ≤ 72 * (n - (25 : Rat) / 18) ^ 2 := Rat.mul_nonneg (by grind) hsq
  have hpos : (0 : Rat) < (37 : Rat) / 9 := by
    simp only [Rat.div_def]
    grind
  grind

/-- Integer evaluation of the same cubic seam polynomials at `n = 2,4,6,8,10,4`. -/
def WactualI (n : Int) : Int := 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97
def RwI (n : Int) : Int := 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15

/-- Row-sum table `W_actual(2,4,6,8,10) = (47,1535,7439,20831,44783)` (exact integer evaluation). -/
theorem seam_row_values :
    WactualI 2 = 47 ∧ WactualI 4 = 1535 ∧ WactualI 6 = 7439 ∧
    WactualI 8 = 20831 ∧ WactualI 10 = 44783 := by decide

theorem Rw_4 : RwI 4 = 65 := by decide

theorem seam_trace_at_4 : 16 * RwI 4 = 1040 := by decide

/-- Krawtchouk-weighted eigenvalues at `n'=4`: `1535 - 4*91 - 6*25 + 4*5 - 1 = 1040`. -/
theorem krawtchouk_trace_at_4 :
    (1535 : Int) + 4 * (-91) + 6 * (-25) + 4 * 5 + (-1) = 1040 := by decide

/-- The true row-sum/trace gap at `n'=4`: row sum `1535` exceeds trace `1040` by `495`. -/
theorem seam_row_4_minus_trace : WactualI 4 - 16 * RwI 4 = 495 := by decide

theorem seam_row_4_gt_trace : WactualI 4 > 16 * RwI 4 := by decide

/-- Counterexample to the abandoned report C23 core claim `seam_row_4_eq_trace`:
`W_actual(4) = 1535 != 1040 = 16 R_w(4)`. -/
theorem seam_row_4_eq_trace_false : ¬ (WactualI 4 = 16 * RwI 4) := by decide

/-! ## C. Product-Gaussian pair-certificate algebra -/

/-- The explicit numerator certificate from the Wave-38 gate report: for `x,y >= 0` and `c >= 1`,
`(x-y)^2 + (c-1)[c(x+y)+x^2+y^2] >= 0`. -/
theorem pair_certificate_nonneg (x y c : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : 1 ≤ c) :
    0 ≤ (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) := by
  have hxy : (0 : Rat) ≤ x + y := by grind
  have hc0 : (0 : Rat) ≤ c := by grind
  have hmul : (0 : Rat) ≤ c * (x + y) := Rat.mul_nonneg hc0 hxy
  have hsq1 : (0 : Rat) ≤ x ^ 2 := Rat.pow_nonneg hx
  have hsq2 : (0 : Rat) ≤ y ^ 2 := Rat.pow_nonneg hy
  have hc0' : (0 : Rat) ≤ c * (x + y) + x ^ 2 + y ^ 2 :=
    Rat.add_nonneg (Rat.add_nonneg hmul hsq1) hsq2
  have hdiff : (0 : Rat) ≤ (x - y) ^ 2 := rat_sq_nonneg (x - y)
  have hc1 : (0 : Rat) ≤ c - 1 := by grind
  have hprod : (0 : Rat) ≤ (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) :=
    Rat.mul_nonneg hc1 hc0'
  exact Rat.add_nonneg hdiff hprod

/-- Sharp aligned transverse ratio at `n'=4`: new `C=1` gives `1/11`, old `C=2` gives `1/9`. -/
theorem aligned_ratio_4 :
    (2 : Rat) * (1 - 2 / 4) ^ 2 / (3 + 10 / 4) = 1 / 11 ∧
    (2 : Rat) * (1 - 2 / 4) ^ 2 / (1 + 14 / 4) = 1 / 9 ∧
    (1 : Rat) / 9 > 1 / 11 := by
  simp only [Rat.div_def]
  grind

/-- Aligned ratios at `n'=6,8`: `4/21` and `9/34`. -/
theorem aligned_ratios_6_8 :
    (2 : Rat) * (1 - 2 / 6) ^ 2 / (3 + 10 / 6) = 4 / 21 ∧
    (2 : Rat) * (1 - 2 / 8) ^ 2 / (3 + 10 / 8) = 9 / 34 := by
  simp only [Rat.div_def]
  grind

/-! ## D. Exact `beta^16` split, area-16 sum, and Borel ledger arithmetic -/

/-- The exact `beta^16` split: all-half plus mixed term. -/
theorem beta16_split :
    (-4103867 : Rat) / 11415217766400 + (161 : Rat) / 2717908992
      = (-3427667 : Rat) / 11415217766400 := by
  simp only [Rat.div_def]
  grind

/-- Area-16 amplitude sum `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096`. -/
theorem area16_sum :
    (7160 : Rat) / 32768 + (3136 : Rat) / 8192 + (6272 : Rat) / 2048
      = (15007 : Rat) / 4096 := by
  simp only [Rat.div_def]
  grind

/-- Borel `t=2` leading-log cumulative numerator through cost 16: `-8372560`. -/
theorem borel_cumulative_16 :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584)
      + (-11520) + (-10752) = -8372560 := by
  decide

/-- Area-only cumulative numerator `-8350288`. -/
theorem borel_area_cumulative :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584)
      = -8350288 := by
  decide

/-- The `(1/16)^4` vs `1/16384` denominator erratum. -/
theorem sixteenth_power_ne :
    ((1 : Rat) / 16) ^ 4 = 1 / 65536 ∧ ((1 : Rat) / 16) ^ 4 ≠ 1 / 16384 := by
  simp only [Rat.div_def]
  constructor <;> grind

/-! ## E. All-`K` shifted dyadic tower calibration -/

/-- Shifted tower factor at `(n0,K,M)=(2,1,1)` equals `3`. -/
theorem tower_calibration :
    (1 + (1 : Rat) / 2) ^ 1 * ((2 : Rat) * 2 ^ 1 / ((2 : Rat) * 2 ^ 1 - 2 * 1)) = 3 := by
  simp only [Rat.div_def]
  grind

/-- At `M=0` the shifted tower recovers `n0/(n0-2K)` (as a rational identity). -/
theorem tower_M0 (n0 K : Rat) (_hn0 : n0 ≠ 0) (_hden : n0 - 2 * K ≠ 0) :
    (1 + K / n0) ^ 0 * (n0 * 2 ^ 0 / (n0 * 2 ^ 0 - 2 * K)) = n0 / (n0 - 2 * K) := by
  simp

/-! ## F. Exact threshold-ladder and bridge rational identities -/

/-- Uniform `K=3/2` threshold ratio: `1 - delta / ((3/2)(1+delta)) = (3+delta)/(3(1+delta))`. -/
theorem ratio_K3_2 (delta : Rat) (_h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((3 : Rat) / 2 * (1 + delta)) = (3 + delta) / (3 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=5/4` threshold ratio: `(5+delta)/(5(1+delta))`. -/
theorem ratio_K5_4 (delta : Rat) (_h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((5 : Rat) / 4 * (1 + delta)) = (5 + delta) / (5 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=1` threshold ratio: `1/(1+delta)`. -/
theorem ratio_K1 (delta : Rat) (_h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / (1 * (1 + delta)) = 1 / (1 + delta) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=7/8` threshold ratio: `(7-delta)/(7(1+delta))`. -/
theorem ratio_K7_8 (delta : Rat) (_h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((7 : Rat) / 8 * (1 + delta)) = (7 - delta) / (7 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Bridge / two-box constants inherited from the report/report certification ledger. -/
theorem two_box_margin : (0 : Rat) < 2 / 137 - 17 / 4097 := by
  simp only [Rat.div_def]
  grind

theorem two_box_margin_exact :
    (2 : Rat) / 137 - 17 / 4097 = (345 : Rat) / 33017 := by
  simp only [Rat.div_def]
  grind

theorem bridge_threshold_exact :
    (15 : Rat) * ((2 : Rat) / 2055) = (2 : Rat) / 137 := by
  simp only [Rat.div_def]
  grind

theorem cb1_budget_first :
    (2 : Rat) / 8192 - 1 / 4097 = (1 : Rat) / 16781312 := by
  simp only [Rat.div_def]
  grind

theorem cb1_budget_second :
    (2 : Rat) / 8192 - 3 / 8192 ^ 2 - 1 / 4097
      = (4093 : Rat) / 274945015808 := by
  simp only [Rat.div_def]
  grind

#print axioms rat_sq_nonneg
#print axioms sharp_threshold_at_2_0
#print axioms lossy_threshold_at_2_0
#print axioms sharp_threshold_four_times_lossy
#print axioms lossy_misclassifies_boundary
#print axioms seam_difference
#print axioms seam_completed_square
#print axioms seam_difference_positive
#print axioms seam_row_values
#print axioms Rw_4
#print axioms seam_trace_at_4
#print axioms krawtchouk_trace_at_4
#print axioms seam_row_4_minus_trace
#print axioms seam_row_4_gt_trace
#print axioms seam_row_4_eq_trace_false
#print axioms pair_certificate_nonneg
#print axioms aligned_ratio_4
#print axioms aligned_ratios_6_8
#print axioms beta16_split
#print axioms area16_sum
#print axioms borel_cumulative_16
#print axioms borel_area_cumulative
#print axioms sixteenth_power_ne
#print axioms tower_calibration
#print axioms tower_M0
#print axioms ratio_K3_2
#print axioms ratio_K5_4
#print axioms ratio_K1
#print axioms ratio_K7_8
#print axioms two_box_margin
#print axioms two_box_margin_exact
#print axioms bridge_threshold_exact
#print axioms cb1_budget_first
#print axioms cb1_budget_second

end YM.C23Core
