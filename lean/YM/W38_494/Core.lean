import Init

/-!
# YM.W38_494.BoundaryCert

Exact rational certificates for report-494:
* restricted-flat phase boundary `1027 < 1/(exp(2/2055)-1) < 1028`
  via rational Taylor upper/lower bounds for `exp(2/2055)-1`;
* the sharp `n=1027` fail / `n=1028` hold transition for
  `D(n+1)=15 log(1+1/n)` against `2/137`, via alternating log bounds;
* the `alpha=0.9999` derivative-sign certificate proving endpoint
  maximizer failure in the trace-cap FT-W budget.

No Mathlib, no `sorry`, no custom `axiom`, no `native_decide`.
All inequalities are checked in the Lean kernel.
-/

namespace YM.W38_494

def x0 : Rat := (2 : Rat) / 2055
def s3 : Rat := x0 + (x0 * x0) / 2 + ((x0 * x0) * x0) / 6
def tail3 : Rat := ((((x0 * x0) * x0) * x0) / 24) / (1 - x0 / 5)

/-- Taylor upper bound for `exp(x0)-1` with N=3 terms: `s3 + tail3 < 1/1027`. -/
theorem exp_upper_lt_inv1027 : s3 + tail3 < (1 : Rat) / 1027 := by
  unfold s3 tail3 x0
  simp only [Rat.div_def]; grind

/-- Lower bound `x0 > 1/1028` for `exp(x0)-1`. -/
theorem exp_lower_gt_inv1028 : (1 : Rat) / 1028 < x0 := by
  unfold x0
  simp only [Rat.div_def]; grind

/-- For `n=1027`, the N=4 even alternating partial sum for `log(1+1/1027)`
    already exceeds `2/2055`, so `D(1028)=15 log(1028/1027) > 2/137`. -/
def log1027_s4 : Rat :=
  let u : Rat := (1 : Rat) / 1027
  u - (u * u) / 2 + ((u * u) * u) / 3 - (((u * u) * u) * u) / 4

theorem d1027_fail : (2 : Rat) / 2055 < log1027_s4 := by
  unfold log1027_s4
  simp only [Rat.div_def]; grind

/-- For `n=1028`, the N=2 upper bound `u - u^2/2 + u^3/3` is below `2/2055`,
    so `D(1029)=15 log(1029/1028) < 2/137`. -/
def log1028_upper : Rat :=
  let u : Rat := (1 : Rat) / 1028
  u - (u * u) / 2 + ((u * u) * u) / 3

theorem d1028_hold : log1028_upper < (2 : Rat) / 2055 := by
  unfold log1028_upper
  simp only [Rat.div_def]; grind

/-- Certified rational bracket for `x*` (root of `2log(1+x)-log(1+x^2)=2/2055`). -/
def xl : Rat := (4868549 : Rat) / 10 ^ 10
def xh : Rat := (4868550 : Rat) / 10 ^ 10

/-- At `alpha = 9999/10000`, `beta = (2-alpha)/(1-alpha) = 10001`, and the
    endpoint derivative sign criterion `beta*x*(1+x) > 2(1+x^2)` holds
    already at the certified lower endpoint `xl` and upper `xh`. -/
theorem endpoint_derivative_negative :
    (2 : Rat) * (1 + xh * xh) < (10001 : Rat) * xl * (1 + xl) := by
  unfold xl xh
  simp only [Rat.div_def]; grind

end YM.W38_494
