import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Transfer-purity defect: scalar and weighted algebraic core

This file formalizes the elementary scalar/positivity core of the
transfer-purity identity written down in `research/E_ROUTES.md` §2.1:

* for `x ≥ 1`, `y ≥ 1`, `y ≤ x^2`, the one-direction defect
  `2 log x - log y` is nonnegative, and it is strictly positive iff `y < x^2`;
* equivalently `2 log x - log y = log (x^2 / y)`;
* packaging over the four coordinate directions with weights `2^{3-i}` gives
  `weightedPurityDefect ≥ 0`, and `> 0` if a single direction is strict;
* trace bracketing for a positive transfer matrix with excited trace `θ` and
  doubled-time trace `θ₂ ≤ θ^2`:
  `log (1+θ) ≤ b(θ,θ₂) ≤ 2 log(1+θ) ≤ 2θ`, hence the weighted bound
  `D ≤ 30 M` and the weight-sharpened inversion `θ_i ≤ exp(D / 2^{3-i}) - 1`.

No `axiom`, no `sorry`.  All declarations are fully proved.
-/

namespace YM.W4B

noncomputable section

/-- One-direction purity defect `2 log x - log y`. -/
def purityDefect (x y : ℝ) : ℝ := 2 * Real.log x - Real.log y

/-- Weight `2^{3-i}` for the four coordinate directions `i = 0,1,2,3`. -/
def dirWeight (i : Fin 4) : ℝ := (2 : ℝ) ^ (3 - (i : ℕ))

/-- Weighted sum of the four per-direction purity defects. -/
def weightedPurityDefect (x y : Fin 4 → ℝ) : ℝ :=
  ∑ i : Fin 4, dirWeight i * purityDefect (x i) (y i)

lemma dirWeight_pos (i : Fin 4) : 0 < dirWeight i := by
  unfold dirWeight
  positivity

lemma dirWeight_nonneg (i : Fin 4) : 0 ≤ dirWeight i := (dirWeight_pos i).le

/-- The weights are `8, 4, 2, 1` and sum to `15`. -/
lemma sum_dirWeight : ∑ i : Fin 4, dirWeight i = 15 := by
  unfold dirWeight
  norm_num [Fin.sum_univ_four]

/-- `dirWeight 0 = 8`, `dirWeight 1 = 4`, `dirWeight 2 = 2`, `dirWeight 3 = 1`. -/
lemma dirWeight_zero : dirWeight 0 = 8 := by
  unfold dirWeight; norm_num
lemma dirWeight_one : dirWeight 1 = 4 := by
  unfold dirWeight; norm_num
lemma dirWeight_two : dirWeight 2 = 2 := by
  unfold dirWeight; norm_num
lemma dirWeight_three : dirWeight 3 = 1 := by
  unfold dirWeight; norm_num

/-- Logarithmic form of the purity defect: `2 log x - log y = log (x^2 / y)`. -/
theorem purityDefect_eq_log_div {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    purityDefect x y = Real.log (x ^ 2 / y) := by
  unfold purityDefect
  rw [Real.log_div (pow_ne_zero 2 hx.ne') hy.ne', Real.log_pow]
  norm_num

/-- Fundamental scalar inequality: `x ≥ 1`, `y ≥ 1`, `y ≤ x^2` gives
`2 log x - log y ≥ 0`. -/
theorem purityDefect_nonneg {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hxy : y ≤ x ^ 2) :
    0 ≤ purityDefect x y := by
  unfold purityDefect
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hlog : Real.log y ≤ Real.log (x ^ 2) := Real.log_le_log hy0 hxy
  rw [Real.log_pow] at hlog
  norm_num at hlog
  linarith

/-- Strict version: `y < x^2` gives strict positivity of the defect. -/
theorem purityDefect_pos {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hxy : y < x ^ 2) :
    0 < purityDefect x y := by
  unfold purityDefect
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hlog : Real.log y < Real.log (x ^ 2) := Real.log_lt_log hy0 hxy
  rw [Real.log_pow] at hlog
  norm_num at hlog
  linarith

/-- Opposite boundary: `y ≥ x^2` makes the defect nonpositive. -/
theorem purityDefect_nonpos {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hxy : x ^ 2 ≤ y) :
    purityDefect x y ≤ 0 := by
  unfold purityDefect
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hlog : Real.log (x ^ 2) ≤ Real.log y := Real.log_le_log (pow_pos hx0 2) hxy
  rw [Real.log_pow] at hlog
  norm_num at hlog
  linarith

/-- Strict opposite boundary: `x^2 < y` makes the defect negative. -/
theorem purityDefect_neg {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hxy : x ^ 2 < y) :
    purityDefect x y < 0 := by
  unfold purityDefect
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hlog : Real.log (x ^ 2) < Real.log y := Real.log_lt_log (pow_pos hx0 2) hxy
  rw [Real.log_pow] at hlog
  norm_num at hlog
  linarith

/-- The defect vanishes exactly on the boundary `y = x^2`. -/
theorem purityDefect_eq_zero_iff {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    purityDefect x y = 0 ↔ y = x ^ 2 := by
  constructor
  · intro h
    have hx0 : 0 < x := by linarith
    have hx2pos : 0 < x ^ 2 := pow_pos hx0 2
    have hlog : Real.log y = Real.log (x ^ 2) := by
      have h' : Real.log y = 2 * Real.log x := by
        unfold purityDefect at h
        linarith
      rw [h', Real.log_pow]
      norm_num
    have hexp := congrArg Real.exp hlog
    rw [Real.exp_log (by linarith : 0 < y), Real.exp_log hx2pos] at hexp
    exact hexp
  · intro h
    subst h
    unfold purityDefect
    rw [Real.log_pow]
    norm_num

/-- Strict positivity is equivalent to `y < x^2` (for `x,y ≥ 1`). -/
theorem purityDefect_pos_iff {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    0 < purityDefect x y ↔ y < x ^ 2 := by
  constructor
  · intro h
    by_contra hge
    have hge' : x ^ 2 ≤ y := le_of_not_gt hge
    have hnp := purityDefect_nonpos hx hy hge'
    linarith
  · intro h
    exact purityDefect_pos hx hy h

/-- Nonnegativity is equivalent to `y ≤ x^2` (for `x,y ≥ 1`). -/
theorem purityDefect_nonneg_iff {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    0 ≤ purityDefect x y ↔ y ≤ x ^ 2 := by
  constructor
  · intro h
    by_contra hlt
    have hlt' : x ^ 2 < y := lt_of_not_ge hlt
    have hneg := purityDefect_neg hx hy hlt'
    linarith
  · intro h
    exact purityDefect_nonneg hx hy h

/-! ## Weighted sum over the four coordinate directions -/

/-- Packaged per-direction nonnegativity: if `x_i ≥ 1`, `y_i ≥ 1`, and
`y_i ≤ x_i^2` for `i = 0,1,2,3`, then
`∑ i, 2^{3-i} (2 log x_i - log y_i) ≥ 0`. -/
theorem weightedPurityDefect_nonneg (x y : Fin 4 → ℝ)
    (hx : ∀ i, 1 ≤ x i) (hy : ∀ i, 1 ≤ y i) (hxy : ∀ i, y i ≤ (x i) ^ 2) :
    0 ≤ weightedPurityDefect x y := by
  unfold weightedPurityDefect
  apply Finset.sum_nonneg
  intro i _
  exact mul_nonneg (dirWeight_nonneg i)
    (purityDefect_nonneg (hx i) (hy i) (hxy i))

/-- Strict weighted positivity if at least one direction is strict. -/
theorem weightedPurityDefect_pos (x y : Fin 4 → ℝ)
    (hx : ∀ i, 1 ≤ x i) (hy : ∀ i, 1 ≤ y i) (hxy : ∀ i, y i ≤ (x i) ^ 2)
    (i0 : Fin 4) (hlt : y i0 < (x i0) ^ 2) :
    0 < weightedPurityDefect x y := by
  unfold weightedPurityDefect
  have hterm : 0 < dirWeight i0 * purityDefect (x i0) (y i0) :=
    mul_pos (dirWeight_pos i0) (purityDefect_pos (hx i0) (hy i0) hlt)
  have hrest : 0 ≤ ∑ j ∈ Finset.univ.erase i0,
      dirWeight j * purityDefect (x j) (y j) := by
    apply Finset.sum_nonneg
    intro j _
    exact mul_nonneg (dirWeight_nonneg j)
      (purityDefect_nonneg (hx j) (hy j) (hxy j))
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i0)]
  exact add_pos_of_pos_of_nonneg hterm hrest

/-- Weighted positivity when every direction is strict. -/
theorem weightedPurityDefect_pos_of_all (x y : Fin 4 → ℝ)
    (hx : ∀ i, 1 ≤ x i) (hy : ∀ i, 1 ≤ y i) (hxy : ∀ i, y i < (x i) ^ 2) :
    0 < weightedPurityDefect x y := by
  refine weightedPurityDefect_pos x y hx hy (fun i => (hxy i).le) 0 (hxy 0)

/-! ## Trace bracketing and weight-sharpened bounds (E_ROUTES (2.2), (2.3)) -/

/-- Per-direction trace defect `b(θ, θ₂) = 2 log (1+θ) - log (1+θ₂)`. -/
def traceDefect (θ θ₂ : ℝ) : ℝ := purityDefect (1 + θ) (1 + θ₂)

/-- Scalar bracketing: for `0 ≤ θ ≤ 1` and `0 ≤ θ₂ ≤ θ^2`,
`log (1+θ) ≤ b(θ,θ₂) ≤ 2 log (1+θ) ≤ 2θ`. -/
theorem traceDefect_bracket {θ θ₂ : ℝ} (hθ0 : 0 ≤ θ) (hθ1 : θ ≤ 1)
    (hθ₂0 : 0 ≤ θ₂) (hθ₂ : θ₂ ≤ θ ^ 2) :
    Real.log (1 + θ) ≤ traceDefect θ θ₂ ∧
    traceDefect θ θ₂ ≤ 2 * Real.log (1 + θ) ∧
    2 * Real.log (1 + θ) ≤ 2 * θ := by
  have hθ₂_le : θ₂ ≤ θ := by
    have hsq : θ ^ 2 ≤ θ := by nlinarith
    linarith
  have h1θ : 0 < 1 + θ := by linarith
  have h1θ₂ : 0 < 1 + θ₂ := by linarith
  have hlogθ₂_nonneg : 0 ≤ Real.log (1 + θ₂) := Real.log_nonneg (by linarith)
  have hlog_mono : Real.log (1 + θ₂) ≤ Real.log (1 + θ) :=
    Real.log_le_log h1θ₂ (by linarith)
  have hlogθ_le : Real.log (1 + θ) ≤ θ := by
    have h := Real.log_le_sub_one_of_pos h1θ
    linarith
  unfold traceDefect purityDefect
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Nonnegativity of the per-direction trace defect from the transfer-matrix
hypotheses `0 ≤ θ₂ ≤ θ²` (no upper bound on `θ` needed). -/
theorem traceDefect_nonneg {θ θ₂ : ℝ} (hθ0 : 0 ≤ θ) (hθ₂0 : 0 ≤ θ₂)
    (hθ₂ : θ₂ ≤ θ ^ 2) : 0 ≤ traceDefect θ θ₂ := by
  apply purityDefect_nonneg (by linarith : (1 : ℝ) ≤ 1 + θ) (by linarith : (1 : ℝ) ≤ 1 + θ₂)
  have hsq : θ ^ 2 + 1 ≤ (1 + θ) ^ 2 := by nlinarith
  linarith

/-- Weighted trace defect `∑ i, 2^{3-i} [2 log(1+θ_i) - log(1+θ₂_i)]`. -/
def weightedTraceDefect (θ θ₂ : Fin 4 → ℝ) : ℝ :=
  ∑ i : Fin 4, dirWeight i * traceDefect (θ i) (θ₂ i)

/-- Weighted trace defect is nonnegative under the transfer hypotheses. -/
theorem weightedTraceDefect_nonneg (θ θ₂ : Fin 4 → ℝ)
    (hθ0 : ∀ i, 0 ≤ θ i) (hθ₂0 : ∀ i, 0 ≤ θ₂ i)
    (hθ₂ : ∀ i, θ₂ i ≤ (θ i) ^ 2) :
    0 ≤ weightedTraceDefect θ θ₂ := by
  unfold weightedTraceDefect
  apply Finset.sum_nonneg
  intro i _
  exact mul_nonneg (dirWeight_nonneg i) (traceDefect_nonneg (hθ0 i) (hθ₂0 i) (hθ₂ i))

/--
Weighted bracketing (E_ROUTES (2.2) and lower bound): under
`0 ≤ θ_i ≤ 1`, `0 ≤ θ₂_i ≤ θ_i^2`,
`∑ 2^{3-i} log(1+θ_i) ≤ D ≤ 2 ∑ 2^{3-i} log(1+θ_i) ≤ 2 ∑ 2^{3-i} θ_i`.
-/
theorem weightedTraceDefect_bounds (θ θ₂ : Fin 4 → ℝ)
    (hθ0 : ∀ i, 0 ≤ θ i) (hθ1 : ∀ i, θ i ≤ 1)
    (hθ₂0 : ∀ i, 0 ≤ θ₂ i) (hθ₂ : ∀ i, θ₂ i ≤ (θ i) ^ 2) :
    (∑ i : Fin 4, dirWeight i * Real.log (1 + θ i)) ≤ weightedTraceDefect θ θ₂ ∧
    weightedTraceDefect θ θ₂ ≤
      2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + θ i) ∧
    2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + θ i) ≤
      2 * ∑ i : Fin 4, dirWeight i * θ i := by
  have hbr := fun i => traceDefect_bracket (hθ0 i) (hθ1 i) (hθ₂0 i) (hθ₂ i)
  have hlow : (∑ i : Fin 4, dirWeight i * Real.log (1 + θ i)) ≤
      weightedTraceDefect θ θ₂ := by
    unfold weightedTraceDefect
    apply Finset.sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_left (hbr i).1 (dirWeight_nonneg i)
  have hup : weightedTraceDefect θ θ₂ ≤
      2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + θ i) := by
    unfold weightedTraceDefect
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    calc dirWeight i * traceDefect (θ i) (θ₂ i)
        ≤ dirWeight i * (2 * Real.log (1 + θ i)) :=
          mul_le_mul_of_nonneg_left (hbr i).2.1 (dirWeight_nonneg i)
      _ = 2 * (dirWeight i * Real.log (1 + θ i)) := by ring
  have hup2 : 2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + θ i) ≤
      2 * ∑ i : Fin 4, dirWeight i * θ i := by
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply Finset.sum_le_sum
    intro i _
    have hlogθ : Real.log (1 + θ i) ≤ θ i := by
      linarith [(hbr i).2.2]
    exact mul_le_mul_of_nonneg_left hlogθ (dirWeight_nonneg i)
  exact ⟨hlow, hup, hup2⟩

/-- Uniform `30 M` bound of E_ROUTES (2.2): if all `θ_i ≤ M` (`M ≥ 0`) and
`0 ≤ θ_i ≤ 1`, `0 ≤ θ₂_i ≤ θ_i^2`, then `D ≤ 30 M`. -/
theorem weightedTraceDefect_le_thirty_mul (θ θ₂ : Fin 4 → ℝ) (M : ℝ)
    (_hM : 0 ≤ M)
    (hθ0 : ∀ i, 0 ≤ θ i) (hθ1 : ∀ i, θ i ≤ 1) (hθM : ∀ i, θ i ≤ M)
    (hθ₂0 : ∀ i, 0 ≤ θ₂ i) (hθ₂ : ∀ i, θ₂ i ≤ (θ i) ^ 2) :
    weightedTraceDefect θ θ₂ ≤ 30 * M := by
  have hball := weightedTraceDefect_bounds θ θ₂ hθ0 hθ1 hθ₂0 hθ₂
  have hb : weightedTraceDefect θ θ₂ ≤ 2 * ∑ i : Fin 4, dirWeight i * θ i := by
    linarith [hball.2.1, hball.2.2]
  have hsumθ : (∑ i : Fin 4, dirWeight i * θ i) ≤ 15 * M := by
    calc ∑ i : Fin 4, dirWeight i * θ i
        ≤ ∑ i : Fin 4, dirWeight i * M := by
          apply Finset.sum_le_sum
          intro i _
          exact mul_le_mul_of_nonneg_left (hθM i) (dirWeight_nonneg i)
      _ = (∑ i : Fin 4, dirWeight i) * M := by rw [Finset.sum_mul]
      _ = 15 * M := by rw [sum_dirWeight]
  linarith

/-- **Weight-sharpened inversion (E_ROUTES (2.3))**: under the same transfer
hypotheses, with `D = weightedTraceDefect θ θ₂`, every direction satisfies
`θ_i ≤ exp(D / 2^{3-i}) - 1`. -/
theorem theta_le_exp_of_weightedTraceDefect (θ θ₂ : Fin 4 → ℝ)
    (hθ0 : ∀ i, 0 ≤ θ i) (hθ1 : ∀ i, θ i ≤ 1)
    (hθ₂0 : ∀ i, 0 ≤ θ₂ i) (hθ₂ : ∀ i, θ₂ i ≤ (θ i) ^ 2)
    (i : Fin 4) :
    θ i ≤ Real.exp (weightedTraceDefect θ θ₂ / dirWeight i) - 1 := by
  have hb := (weightedTraceDefect_bounds θ θ₂ hθ0 hθ1 hθ₂0 hθ₂).1
  have hlog_nonneg : ∀ j : Fin 4, 0 ≤ dirWeight j * Real.log (1 + θ j) := by
    intro j
    apply mul_nonneg (dirWeight_nonneg j)
    exact Real.log_nonneg (by linarith [hθ0 j])
  have hsingle : dirWeight i * Real.log (1 + θ i) ≤ weightedTraceDefect θ θ₂ := by
    have hle : dirWeight i * Real.log (1 + θ i) ≤
        ∑ j : Fin 4, dirWeight j * Real.log (1 + θ j) :=
      Finset.single_le_sum (fun j _ => hlog_nonneg j) (Finset.mem_univ i)
    linarith
  have hwpos : 0 < dirWeight i := dirWeight_pos i
  have hlog_le : Real.log (1 + θ i) ≤ weightedTraceDefect θ θ₂ / dirWeight i := by
    rw [le_div_iff₀ hwpos]
    linarith
  have harg : 0 < 1 + θ i := by linarith [hθ0 i]
  have hexp : 1 + θ i ≤ Real.exp (weightedTraceDefect θ θ₂ / dirWeight i) := by
    calc 1 + θ i = Real.exp (Real.log (1 + θ i)) := (Real.exp_log harg).symm
      _ ≤ Real.exp (weightedTraceDefect θ θ₂ / dirWeight i) :=
        Real.exp_le_exp.mpr hlog_le
  linarith

/-! ## Normalized-spectrum purity (trace-class shadow) -/

/-- For nonnegative finite weights `a_i` with `S = ∑ a_i > 0`, the normalized
purity satisfies `∑ (a_i / S)^2 ≤ 1`.  This is the finite-spectrum reason why
`Tr A^2 ≤ (Tr A)^2` for a positive trace-class operator. -/
theorem normalized_purity_le_one {ι : Type*} [Fintype ι] (a : ι → ℝ)
    (ha : ∀ i, 0 ≤ a i) (hsum : 0 < ∑ i, a i) :
    ∑ i, (a i / (∑ j, a j)) ^ 2 ≤ 1 := by
  have hsq : ∑ i, a i ^ 2 ≤ (∑ i, a i) ^ 2 :=
    Finset.sum_sq_le_sq_sum_of_nonneg (fun i _ => ha i)
  have hrewrite : ∑ i, (a i / (∑ j, a j)) ^ 2 =
      (∑ i, a i ^ 2) / (∑ i, a i) ^ 2 := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [div_pow]
  rw [hrewrite, div_le_one (by positivity)]
  exact hsq

end

end YM.W4B
