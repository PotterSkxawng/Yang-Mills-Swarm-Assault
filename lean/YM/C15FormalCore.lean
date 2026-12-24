import Init

/-!
# YM.W39_297.C15Core

Formalization/Reproducibility 1 (F1) for Campaign C15
("Dilation defect, (UPT), (CB0)/(CB1), and positive towers").

Kernel-checked rational/algebraic core of the C15 seed corpus
(report-324, report-325, report-327, report-329, report-336, report-494).
Imports only `Init`; no Mathlib; no `sorry`; no custom `axiom`;
no `native_decide`.  Every theorem below is checked by the Lean kernel.

Scope: exact rational identities, rational inequalities, cleared-denominator
tower identities, and integer counts.  Analytic statements (limits, zeta,
log, exp, the numerical constant C_D^*) are NOT formalized here; their
certified rational brackets live in `cert.py`, and the statement-fidelity
audit is `STATEMENT_FIDELITY.md`.  Nothing here is an actual-Wilson theorem.
-/

namespace YM.W39_297

/-! ## A. Exact rational constants of the C15 bridge algebra -/

/-- C15-L2/L7: the constant-family threshold `15 c = 2/137` at `c = 2/2055`. -/
theorem bridge_threshold : (15 : Rat) * ((2 : Rat) / 2055) = (2 : Rat) / 137 := by
  simp only [Rat.div_def]; grind

/-- C15-L2/L7: the rational comparison `2/137 < 693/1000`; `cert.py` certifies
`ln 2 > 693/1000`, so the constant-family counterexample `c = ln 2 / 15`
has `D = ln 2 > 2/137`. -/
theorem bridge_margin : (2 : Rat) / 137 < (693 : Rat) / 1000 := by
  simp only [Rat.div_def]; grind

/-- C15-L1: subquartic inverse constants `1/(16-2^p)` for `p=0,1,2,3`. -/
theorem p0_inverse : ((16 : Rat) - 2 ^ 0) * (1 / 15) = 1 := by
  simp only [Rat.div_def]; grind
theorem p1_inverse : ((16 : Rat) - 2 ^ 1) * (1 / 14) = 1 := by
  simp only [Rat.div_def]; grind
theorem p2_inverse : ((16 : Rat) - 2 ^ 2) * (1 / 12) = 1 := by
  simp only [Rat.div_def]; grind
theorem p3_inverse : ((16 : Rat) - 2 ^ 3) * (1 / 8) = 1 := by
  simp only [Rat.div_def]; grind

/-- C15-L1: `p=4` resonance `16 - 2^4 = 0`. -/
theorem p4_resonance : (16 : Rat) - 2 ^ 4 = 0 := by
  grind

/-- C15-L1/L4: forward constants `16+2^p` and the `p=0` round trip `17/15`. -/
theorem p0_forward : (16 : Rat) + 2 ^ 0 = 17 := by
  grind
theorem p1_forward : (16 : Rat) + 2 ^ 1 = 18 := by
  grind
theorem p2_forward : (16 : Rat) + 2 ^ 2 = 20 := by
  grind
theorem p3_forward : (16 : Rat) + 2 ^ 3 = 24 := by
  grind
theorem round_trip : (17 : Rat) * (1 / 15) = 17 / 15 := by
  simp only [Rat.div_def]; grind

/-- C15-L5/L2: sharp two-box constant `17 = 16+1`, admissible error
`(2/137)/17 = 2/2329`, and positive margin `2/137 - 17/4097 > 0`. -/
theorem two_box_constant : (16 : Rat) + 1 = 17 := by
  grind
theorem two_box_admissible : ((2 : Rat) / 137) / 17 = 2 / 2329 := by
  simp only [Rat.div_def]; grind
theorem two_box_margin : (0 : Rat) < 2 / 137 - 17 / 4097 := by
  simp only [Rat.div_def]; grind

/-- C15-L5: exact `(CB1)` budget constants. -/
theorem cb1_budget_first :
    (2 : Rat) / 8192 - 1 / 4097 = 1 / 16781312 := by
  simp only [Rat.div_def]; grind
theorem cb1_budget_second :
    (2 : Rat) / 8192 - 3 / 8192 ^ 2 - 1 / 4097 = 4093 / 274945015808 := by
  simp only [Rat.div_def]; grind
theorem cb1_budget_positive : (0 : Rat) < 4093 / 274945015808 := by
  simp only [Rat.div_def]; grind

/-- C15-L1/L5: transfer window table at `γ = 19/10` and `s=3/2` gap `1/40`. -/
theorem s_max_one : (1 : Rat) + (19 / 10) / 1 = 29 / 10 := by
  simp only [Rat.div_def]; grind
theorem s_max_two : (1 : Rat) + (19 / 10) / 2 = 39 / 20 := by
  simp only [Rat.div_def]; grind
theorem s_max_three : (1 : Rat) + (19 / 10) / 3 = 49 / 30 := by
  simp only [Rat.div_def]; grind
theorem s_max_four : (1 : Rat) + (19 / 10) / 4 = 59 / 40 := by
  simp only [Rat.div_def]; grind
theorem window_gap : (3 : Rat) / 2 - 59 / 40 = 1 / 40 := by
  simp only [Rat.div_def]; grind

/-- C15-L6: cyclic realization arithmetic `M ≤ n^4` for `n = 1027, 1028`. -/
theorem cyclic_counts : 1028 ≤ 1027 ^ 4 ∧ 1029 ≤ 1028 ^ 4 := by decide

/-! ## B. Universal algebraic identities (checked symbolically) -/

/-- C15-L7: constant-family defect identity `16c - c = 15c`. -/
theorem constant_family_defect (c : Rat) :
    (16 : Rat) * c - c = 15 * c := by
  grind

/-- C15-L3: exact inverse recursion `ρ_j = (1/16)(δ_j + ρ_{j+1})` in cleared form. -/
theorem inverse_recursion (δ ρj ρj1 : Rat) (h : (16 : Rat) * ρj - ρj1 = δ) :
    (16 : Rat) * ρj = δ + ρj1 := by
  grind

/-! ## C. C15-L6: exact restricted-flat phase boundary `1027/1028`
(restated and kernel-rechecked from report-494 Core; same rational certificates) -/

def x0 : Rat := (2 : Rat) / 2055
def s3 : Rat := x0 + (x0 * x0) / 2 + ((x0 * x0) * x0) / 6
def tail3 : Rat := ((((x0 * x0) * x0) * x0) / 24) / (1 - x0 / 5)

/-- Taylor upper bound for `exp(x0)-1`: `e^{2/2055}-1 < 1/1027`. -/
theorem exp_upper_lt_inv1027 : s3 + tail3 < (1 : Rat) / 1027 := by
  unfold s3 tail3 x0
  simp only [Rat.div_def]; grind

/-- Lower bound `1/1028 < 2/2055`. -/
theorem exp_lower_gt_inv1028 : (1 : Rat) / 1028 < x0 := by
  unfold x0
  simp only [Rat.div_def]; grind

/-- `n=1027`: `log(1+1/1027) > 2/2055`, hence `D(1028) > 2/137`. -/
def log1027_s4 : Rat :=
  let u : Rat := (1 : Rat) / 1027
  u - (u * u) / 2 + ((u * u) * u) / 3 - (((u * u) * u) * u) / 4

theorem d1027_fail : (2 : Rat) / 2055 < log1027_s4 := by
  unfold log1027_s4
  simp only [Rat.div_def]; grind

/-- `n=1028`: `log(1+1/1028) < 2/2055`, hence `D(1029) < 2/137`. -/
def log1028_upper : Rat :=
  let u : Rat := (1 : Rat) / 1028
  u - (u * u) / 2 + ((u * u) * u) / 3

theorem d1028_hold : log1028_upper < (2 : Rat) / 2055 := by
  unfold log1028_upper
  simp only [Rat.div_def]; grind

/-- `n=1026`: the two-term lower bound already exceeds `2/2055`. -/
theorem d1026_fail :
    (2 : Rat) / 2055 < (1 : Rat) / 1026 - ((1 : Rat) / 1026) * ((1 : Rat) / 1026) / 2 := by
  simp only [Rat.div_def]; grind

/-- Certified rational bracket for `x*` and the `α=0.9999` derivative sign
certificate (report-494): `2(1+xh^2) < 10001 xl(1+xl)`. -/
def xl : Rat := (4868549 : Rat) / 10 ^ 10
def xh : Rat := (4868550 : Rat) / 10 ^ 10

theorem endpoint_derivative_negative :
    (2 : Rat) * (1 + xh * xh) < (10001 : Rat) * xl * (1 + xl) := by
  unfold xl xh
  simp only [Rat.div_def]; grind

end YM.W39_297
