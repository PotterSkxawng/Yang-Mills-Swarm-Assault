import Init

/-!
# YM.W39_317.W39C16_Core

Self-contained Lean 4 (`import Init` only; no Mathlib, no `sorry`, no custom axiom,
no `native_decide`) rational/finite/algebraic core for Campaign C16
(UV-wing `(GC*)/(CD-poly-W)`: fine/fibre witness or barrier).

It formalizes the finite algebraic cores of the report seed barriers/counterexamples:
* tensor-power eigen bound `q <= k * 1_{q != 0}` used in the all-chaos Gaussian barrier;
* rank-one sharpness ratios `N/(3N-2)` and `N/(2N-1)` with exact excess over `m/M`;
* finite even-parity boundary: covariance `I_3` and singleton-fiber determination;
* exact rational SOS/PSD certificate for the tilted-parity bounded-density case;
* smooth isotropic counterexample residual identity and rational ratio samples.

It is NOT a formalization of the analytic/measure-theoretic steps or of actual
4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)` (all OPEN).
-/

namespace YM.W39_317

/-! ## 1. Tensor-power combinatorial bound (report-341 / report-351) -/

/-- `1_{q != 0}` as a natural number. -/
def indPos (q : Nat) : Nat := if q = 0 then 0 else 1

theorem indPos_le_one (q : Nat) : indPos q ≤ 1 := by
  unfold indPos; split <;> omega

/-- Pointwise eigen-bound `q/k <= 1_{q != 0}` in cleared-denominator form. -/
theorem tensor_power_bound (q k : Nat) (hq : q ≤ k) : q ≤ k * indPos q := by
  unfold indPos
  split <;> omega

theorem tensor_power_bound_zero (k : Nat) : 0 ≤ k * indPos 0 := by
  unfold indPos; simp

/-! ## 2. Rank-one sharpness rational core (report-341 / report-351) -/

/-- Sharpness ratio at `m=1, M=3` (`eps=2`): `N/(3N-2)`. -/
def sharpRatio (N : Nat) : Rat := (N : Rat) / (3 * (N : Rat) - 2)

/-- Sharpness ratio at `m=1, M=2` (`eps=1`): `N/(2N-1)`. -/
def sharpRatioOne (N : Nat) : Rat := (N : Rat) / (2 * (N : Rat) - 1)

theorem sharpRatio_four : sharpRatio 4 = 2 / 5 := by
  unfold sharpRatio; simp only [Rat.div_def]; grind

theorem sharpRatio_eight : sharpRatio 8 = 4 / 11 := by
  unfold sharpRatio; simp only [Rat.div_def]; grind

theorem sharpRatio_sixteen : sharpRatio 16 = 8 / 23 := by
  unfold sharpRatio; simp only [Rat.div_def]; grind

theorem sharpRatio_thirtytwo : sharpRatio 32 = 16 / 47 := by
  unfold sharpRatio; simp only [Rat.div_def]; grind

theorem sharpRatio_1024 : sharpRatio 1024 = 512 / 1535 := by
  unfold sharpRatio; simp only [Rat.div_def]; grind

theorem sharpRatioOne_four : sharpRatioOne 4 = 4 / 7 := by
  unfold sharpRatioOne; simp only [Rat.div_def]; grind

theorem sharpRatioOne_sixteen : sharpRatioOne 16 = 16 / 31 := by
  unfold sharpRatioOne; simp only [Rat.div_def]; grind

theorem sharpRatioOne_64 : sharpRatioOne 64 = 64 / 127 := by
  unfold sharpRatioOne; simp only [Rat.div_def]; grind

theorem sharpRatioOne_256 : sharpRatioOne 256 = 256 / 511 := by
  unfold sharpRatioOne; simp only [Rat.div_def]; grind

/-- Exact excess over the sharp limit `m/M = 1/3`: `N/(3N-2) - 1/3 = 2/(3(3N-2))`. -/
theorem sharpRatio_excess (N : Nat) (h : 1 ≤ N) :
    sharpRatio N - 1 / 3 = 2 / (3 * (3 * (N : Rat) - 2)) := by
  have hN : (1 : Rat) ≤ (N : Rat) := by exact_mod_cast h
  have hd : 3 * (N : Rat) - 2 ≠ 0 := by grind
  unfold sharpRatio
  simp only [Rat.div_def]
  grind

/-! ## 3. Finite even-parity boundary (report-341 / report-351 / report-491) -/

/-- The four even-parity states on `{+1,-1}^3`. -/
def parityStates3 : List (Int × Int × Int) :=
  [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]

def col1 : List Int := parityStates3.map (fun s => s.1)
def col2 : List Int := parityStates3.map (fun s => s.2.1)
def col3 : List Int := parityStates3.map (fun s => s.2.2)
def col1sq : List Int := parityStates3.map (fun s => s.1 * s.1)
def col1x2 : List Int := parityStates3.map (fun s => s.1 * s.2.1)
def col1x3 : List Int := parityStates3.map (fun s => s.1 * s.2.2)
def col2x3 : List Int := parityStates3.map (fun s => s.2.1 * s.2.2)

def sumX1 : Int := col1.sum
def sumX2 : Int := col2.sum
def sumX3 : Int := col3.sum
def sumX1Sq : Int := col1sq.sum
def sumX1X2 : Int := col1x2.sum
def sumX1X3 : Int := col1x3.sum
def sumX2X3 : Int := col2x3.sum

theorem parity3_sum_x1 : sumX1 = 0 := by decide
theorem parity3_sum_x2 : sumX2 = 0 := by decide
theorem parity3_sum_x3 : sumX3 = 0 := by decide
theorem parity3_sum_x1sq : sumX1Sq = 4 := by decide
theorem parity3_sum_x1x2 : sumX1X2 = 0 := by decide
theorem parity3_sum_x1x3 : sumX1X3 = 0 := by decide
theorem parity3_sum_x2x3 : sumX2X3 = 0 := by decide

/-- Exact variance numerator `N*Σx² - (Σx)² = N²` gives `Var(X_1)=1` on 4 states. -/
theorem parity3_var_x1 : 4 * sumX1Sq - sumX1 * sumX1 = 16 := by decide

/-- Exact covariance numerators `N*Σxy - Σx*Σy = 0` give `Cov(X_i,X_j)=0`. -/
theorem parity3_cov_x1x2 : 4 * sumX1X2 - sumX1 * sumX2 = 0 := by decide
theorem parity3_cov_x1x3 : 4 * sumX1X3 - sumX1 * sumX3 = 0 := by decide
theorem parity3_cov_x2x3 : 4 * sumX2X3 - sumX2 * sumX3 = 0 := by decide

/-- Fibers over the conditioning coordinates `(x_2,x_3)` are singletons. -/
def fiber23 (a b : Int) : List (Int × Int × Int) :=
  parityStates3.filter (fun s => s.2.1 = a && s.2.2 = b)

theorem parity3_fibers_singleton :
    parityStates3.all (fun s => decide (fiber23 s.2.1 s.2.2 = [s])) = true := by
  decide

/-- The two-state parity boundary (`a=0` density lower bound failure, report-491). -/
def parityStates2 : List (Int × Int) := [(1, 1), (-1, -1)]
def p2col1 : List Int := parityStates2.map (fun s => s.1)

theorem parity2_sum_x1 : p2col1.sum = 0 := by decide
theorem parity2_var_x1 :
    2 * (p2col1.map (fun x => x * x)).sum - p2col1.sum * p2col1.sum = 4 := by
  decide

def fiber2 (b : Int) : List (Int × Int) := parityStates2.filter (fun s => s.2 = b)

theorem parity2_fibers_singleton :
    parityStates2.all (fun s => decide (fiber2 s.2 = [s])) = true := by
  decide

/-! ## 4. Bounded-density finite PSD certificate (report-491) -/

/-- Exact rational SOS identity for the tilted-parity `N=2, eps=1/2` matrix
`M = Q - (1/3) C` with entries `[[5/12,13/48,1/16],[13/48,5/12,1/16],[1/16,1/16,1/8]]`. -/
theorem tiltedParity_sos_identity (x y z : Rat) :
    (5 / 12) * (x + (13 / 20) * y + (3 / 20) * z) ^ 2
      + (77 / 320) * (y + (1 / 11) * z) ^ 2
      + (5 / 44) * z ^ 2
      = (5 / 12) * x ^ 2 + (13 / 24) * x * y + (1 / 8) * x * z
        + (5 / 12) * y ^ 2 + (1 / 8) * y * z + (1 / 8) * z ^ 2 := by
  simp only [Rat.div_def]; grind

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

/-- Positive-semidefiniteness of the tilted-parity matrix `Q-(a/b)C` on all `(x,y,z):Rat`. -/
theorem tiltedParity_psd (x y z : Rat) :
    0 ≤ (5 / 12) * x ^ 2 + (13 / 24) * x * y + (1 / 8) * x * z
        + (5 / 12) * y ^ 2 + (1 / 8) * y * z + (1 / 8) * z ^ 2 := by
  rw [← tiltedParity_sos_identity]
  have h12 : (0 : Rat) ≤ 5 / 12 := by simp only [Rat.div_def]; grind
  have h320 : (0 : Rat) ≤ 77 / 320 := by simp only [Rat.div_def]; grind
  have h44 : (0 : Rat) ≤ 5 / 44 := by simp only [Rat.div_def]; grind
  have h1 : 0 ≤ (5 / 12) * (x + (13 / 20) * y + (3 / 20) * z) ^ 2 :=
    Rat.mul_nonneg h12 (rat_sq_nonneg _)
  have h2 : 0 ≤ (77 / 320) * (y + (1 / 11) * z) ^ 2 :=
    Rat.mul_nonneg h320 (rat_sq_nonneg _)
  have h3 : 0 ≤ (5 / 44) * z ^ 2 := Rat.mul_nonneg h44 (rat_sq_nonneg _)
  exact Rat.add_nonneg (Rat.add_nonneg h1 h2) h3

/-! ## 5. Smooth isotropic non-Gaussian counterexample arithmetic (report-488) -/

/-- Deterministic residual identity behind `X_1 - X_2 X_3 = Z_1 - Y_2Z_3 - Y_3Z_2 - Z_2Z_3`
on the even-parity support `Y_1 = Y_2 Y_3`. -/
theorem smooth_residual_identity (y1 y2 y3 z1 z2 z3 : Rat) (h : y1 = y2 * y3) :
    (y1 + z1) - (y2 + z2) * (y3 + z3)
      = z1 - y2 * z3 - y3 * z2 - z2 * z3 := by
  rw [h]; grind

theorem smooth_ratio_half :
    (3 * (1 / 2 : Rat) ^ 2 + (1 / 2) ^ 4) / (1 + (1 / 2) ^ 2) = 13 / 20 := by
  simp only [Rat.div_def]; grind

theorem smooth_ratio_tenth :
    (3 * (1 / 10 : Rat) ^ 2 + (1 / 10) ^ 4) / (1 + (1 / 10) ^ 2) = 301 / 10100 := by
  simp only [Rat.div_def]; grind

theorem smooth_ratio_hundredth :
    (3 * (1 / 100 : Rat) ^ 2 + (1 / 100) ^ 4) / (1 + (1 / 100) ^ 2)
      = 30001 / 100010000 := by
  simp only [Rat.div_def]; grind

theorem smooth_ratio_half_lt_one : (13 / 20 : Rat) < 1 := by
  simp only [Rat.div_def]; grind

end YM.W39_317
