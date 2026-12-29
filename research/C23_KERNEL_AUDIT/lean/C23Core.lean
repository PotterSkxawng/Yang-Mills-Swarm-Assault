import Init

/-!
# C23Core

Computation/Certification 2 (E2) for Campaign C23
("Certification, Lean, and statement-fidelity closure").

Fresh, self-contained Lean 4 (`import Init` only) rational/algebraic core of
the C23 certification ledger.  It repairs every failing theorem of the earlier report
predecessor `W40_457_C23Core.lean` (8 compile errors, including the false
equality `Wactual 4 = 16 * Rw 4`; the true relation is the strict inequality
`16 * Rw 4 = 1040 < 1535 = Wactual 4`), and it states the pair-certificate
algebra in the stronger reduced form (from earlier report) rather than only its
numerator nonnegativity.

No Mathlib; no `sorry`; no custom `axiom`; no `native_decide`; no `unsafe`.
Every theorem is checked by the Lean kernel; `AxiomAudit.lean` prints
the axioms of every declaration.

Scope: exact rational identities, rational inequalities, integer sums, and
finite calibration arithmetic.  Transcendental constants (`delta`, `Phi_MAC`,
`Phi_*`, roots) are not formalized here; they are covered by the certified
interval replay lane (C23-L1).  Nothing here is an actual 4D SU(2) Wilson
theorem.
-/

namespace YM.C23Core

/-! ## 0. Basic rational square nonnegativity -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

/-! ## A. Sharp `/4` Gram threshold and the superseded lossy `/16` value -/

def K1star (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))
def K1lossy (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- At `(n0,a)=(2,0)` the sharp `/4` threshold is `1/2`. -/
theorem sharp_threshold_at_2_0 : K1star 2 0 = (1 : Rat) / 2 := by
  unfold K1star
  simp only [Rat.div_def]
  grind

/-- The superseded lossy `/16` value at `(2,0)` is `1/8`. -/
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

/-- Explicit witness: `K1 = 1/4` at `(n0,a)=(2,0)` satisfies the sharp `/4`
threshold but violates the superseded `/16` threshold. -/
theorem lossy_witness :
    ¬ ((1 : Rat) / 4 ≤ K1lossy 2 0) ∧ ((1 : Rat) / 4 ≤ K1star 2 0) := by
  rw [lossy_threshold_at_2_0, sharp_threshold_at_2_0]
  simp only [Rat.div_def]
  grind

/-- Rational identity `K1* = 4 K1_old` for every `n0` and `a ≠ -1`. -/
theorem sharp_eq_four_mul_lossy (n0 a : Rat) (ha : 1 + a ≠ 0) :
    K1star n0 a = 4 * K1lossy n0 a := by
  unfold K1star K1lossy
  have h4 : 16 * (1 + a) ≠ 0 := by grind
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
    72 * n ^ 2 - 200 * n + 143 =
      72 * (n - (25 : Rat) / 18) ^ 2 + (37 : Rat) / 9 := by
  simp only [Rat.div_def]
  grind

/-- The seam difference is strictly positive for every rational `n`. -/
theorem seam_difference_positive (n : Rat) :
    0 < Wactual n - 16 * Rw n := by
  rw [seam_difference n, seam_completed_square n]
  have hsq : (0 : Rat) ≤ (n - (25 : Rat) / 18) ^ 2 := rat_sq_nonneg _
  have hpos : (0 : Rat) < (37 : Rat) / 9 := by
    simp only [Rat.div_def]
    grind
  grind

theorem seam_row_2 : Wactual 2 = 47 := by
  unfold Wactual; grind

theorem seam_row_4 : Wactual 4 = 1535 := by
  unfold Wactual; grind

theorem seam_row_6 : Wactual 6 = 7439 := by
  unfold Wactual; grind

theorem seam_row_8 : Wactual 8 = 20831 := by
  unfold Wactual; grind

theorem seam_row_10 : Wactual 10 = 44783 := by
  unfold Wactual; grind

/-- Row-sum table `W_actual(2,4,6,8,10) = (47,1535,7439,20831,44783)`. -/
theorem seam_row_values :
    Wactual 2 = 47 ∧ Wactual 4 = 1535 ∧ Wactual 6 = 7439 ∧
    Wactual 8 = 20831 ∧ Wactual 10 = 44783 :=
  ⟨seam_row_2, seam_row_4, seam_row_6, seam_row_8, seam_row_10⟩

theorem Rw_4 : Rw 4 = (65 : Rat) := by
  unfold Rw; grind

theorem seam_trace_at_4 : 16 * Rw 4 = (1040 : Rat) := by
  rw [Rw_4]; grind

/-- Krawtchouk-weighted eigenvalues at `n'=4`:
`1535 + 4(-91) + 6(-25) + 4(5) + (-1) = 1040 = 16 R_w(4)`. -/
theorem krawtchouk_trace_at_4 :
    (1535 : Int) + 4 * (-91) + 6 * (-25) + 4 * 5 + (-1) = 1040 := by
  decide

/-- Erratum repair of earlier report: at `n'=4` the closed-link row sum `1535`
strictly exceeds the trace `16 R_w(4) = 1040`. -/
theorem seam_row4_gt_trace : 16 * Rw 4 < Wactual 4 := by
  rw [seam_trace_at_4, seam_row_4]
  grind

/-- Explicit negation of the false earlier report equality. -/
theorem seam_row4_ne_trace : Wactual 4 ≠ 16 * Rw 4 := by
  have h := seam_row4_gt_trace
  grind

/-! ## C. Product-Gaussian pair-certificate algebra -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

def pairNum (c x y : Rat) : Rat :=
  (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2)

/-- Numerator certificate: for `x,y ≥ 0` and `c ≥ 1`,
`(x-y)^2 + (c-1)[c(x+y)+x^2+y^2] ≥ 0`. -/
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

/-- The numerator identity behind the earlier report pair certificate. -/
theorem pair_identity {c x y : Rat} (hx : c + x ≠ 0) (hy : c + y ≠ 0) :
    c * ((1 + y) / (c + x) + (1 + x) / (c + y)) - 2 =
      pairNum c x y / ((c + x) * (c + y)) := by
  unfold pairNum
  simp only [Rat.pow_succ]
  simp only [Rat.div_def]
  grind

/-- Reduced pair-certificate inequality: for `c ≥ 1`, `x,y ≥ 0` and positive
denominators, `c ((1+y)/(c+x) + (1+x)/(c+y)) ≥ 2`. -/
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

/-- Sharp aligned transverse ratio at `n'=4`: new `C=1` gives `1/11`, old
`C=2` gives `1/9`; the old value is strictly larger (refuted). -/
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

/-! ## D. Exact `beta^16`, area-16, and Borel ledger arithmetic -/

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

/-- At `M=0` the shifted tower recovers `n0/(n0-2K)` for `n0 ≠ 0`,
`n0 ≠ 2K`. -/
theorem tower_M0 (n0 K : Rat) (hn0 : n0 ≠ 0) (hden : n0 - 2 * K ≠ 0) :
    (1 + K / n0) ^ 0 * (n0 * 2 ^ 0 / (n0 * 2 ^ 0 - 2 * K)) = n0 / (n0 - 2 * K) := by
  simp

/-! ## F. Exact threshold-ladder and bridge rational identities -/

theorem ratio_K3_2 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((3 : Rat) / 2 * (1 + delta)) = (3 + delta) / (3 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

theorem ratio_K5_4 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((5 : Rat) / 4 * (1 + delta)) = (5 + delta) / (5 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

theorem ratio_K1 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / (1 * (1 + delta)) = 1 / (1 + delta) := by
  simp only [Rat.div_def]
  grind

theorem ratio_K7_8 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((7 : Rat) / 8 * (1 + delta)) = (7 - delta) / (7 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

theorem two_box_admissible : ((2 : Rat) / 137) / 17 = 2 / 2329 := by
  simp only [Rat.div_def]
  grind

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

theorem cb1_budget_positive : (0 : Rat) < 4093 / 274945015808 := by
  simp only [Rat.div_def]
  grind

end YM.C23Core
