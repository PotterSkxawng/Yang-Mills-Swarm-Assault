import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-!
# report: free-U(1) scaling eigenvalue toy `L^{4-d}` (`RG_BRIDGE_ATTEMPT` §3.3)

Under a block rescaling `x = L x'` with canonical field rescaling, a gauge-invariant
local operator of dimension `d` enters the action with coefficient scaled by
`λ(L,d) = L^{4-d}`. This file formalizes:

* the eigenvalue algebra: `λ(L,4) = 1`, `λ(L,6) = L^{-2}`, `λ(L,8) = L^{-4}`;
* monotonicity/contraction: for `L ≥ 1` and `d ≥ 6`, `λ(L,d) ≤ L^{-2} ≤ 1`, and
  strictly `< 1` when `L > 1`;
* the quadratic derivative tower `d = 2 + 2 m` (`m ≥ 1`), with marginal `m = 1`
  and irrelevant `m ≥ 2` contracting at least as `L^{-2}`;
* explicit values at `L = 2, 3, 4`: `1/4, 1/9, 1/16` (dimension 6) and
  `1/16, 1/81, 1/256` (dimension 8);
* the interacting perturbation threshold (3.10)-(3.11):
  `λ + c_g / X < 1` whenever `λ < 1`, `X > c_g / (1 - λ)`.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W13B

noncomputable section

/-- Scaling eigenvalue `λ(L,d) = L^{4-d}` of a local operator of dimension `d`. -/
def gradingEigenvalue (L d : ℝ) : ℝ := L ^ (4 - d)

/-- Action-coefficient transformation `c_d ↦ L^{4-d} c_d`. -/
def scaledCoefficient (L d c : ℝ) : ℝ := gradingEigenvalue L d * c

lemma grading_dim4 (L : ℝ) : gradingEigenvalue L 4 = 1 := by
  unfold gradingEigenvalue
  norm_num

lemma grading_dim6 (L : ℝ) (_hL : 0 < L) :
    gradingEigenvalue L 6 = L ^ (-(2 : ℝ)) := by
  unfold gradingEigenvalue
  norm_num

lemma grading_dim8 (L : ℝ) (_hL : 0 < L) :
    gradingEigenvalue L 8 = L ^ (-(4 : ℝ)) := by
  unfold gradingEigenvalue
  norm_num

/-- **Irrelevant monotonicity**: for `L ≥ 1` and `d ≥ 6`, `L^{4-d} ≤ L^{-2}`. -/
lemma grading_irrelevant_le {L d : ℝ} (hL : 1 ≤ L) (hd : 6 ≤ d) :
    gradingEigenvalue L d ≤ L ^ (-(2 : ℝ)) := by
  unfold gradingEigenvalue
  exact Real.rpow_le_rpow_of_exponent_le hL (by linarith)

/-- `L^{-2} < 1` for `L > 1`. -/
lemma rpow_neg_two_lt_one {L : ℝ} (hL : 1 < L) : L ^ (-(2 : ℝ)) < 1 := by
  have hLpos : 0 < L := lt_trans zero_lt_one hL
  have hpos : 0 ≤ L := le_of_lt hLpos
  rw [show (-(2 : ℝ)) = -(2 : ℝ) by ring, Real.rpow_neg hpos (2 : ℝ),
    Real.rpow_two]
  apply inv_lt_one_of_one_lt₀
  nlinarith

/-- **Irrelevant contraction**: for `L > 1` and `d ≥ 6`, `L^{4-d} < 1`. -/
lemma grading_irrelevant_lt_one {L d : ℝ} (hL : 1 < L) (hd : 6 ≤ d) :
    gradingEigenvalue L d < 1 := by
  exact lt_of_le_of_lt (grading_irrelevant_le (le_of_lt hL) hd) (rpow_neg_two_lt_one hL)

/-- Explicit dimension-6 values from §3.3. -/
lemma grading_dim6_L2 : gradingEigenvalue 2 6 = 1 / 4 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

lemma grading_dim6_L3 : gradingEigenvalue 3 6 = 1 / 9 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

lemma grading_dim6_L4 : gradingEigenvalue 4 6 = 1 / 16 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

/-- Explicit dimension-8 values from §3.3. -/
lemma grading_dim8_L2 : gradingEigenvalue 2 8 = 1 / 16 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

lemma grading_dim8_L3 : gradingEigenvalue 3 8 = 1 / 81 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

lemma grading_dim8_L4 : gradingEigenvalue 4 8 = 1 / 256 := by
  norm_num [gradingEigenvalue, Real.rpow_neg, Real.rpow_natCast]

/-- Quadratic gauge-invariant operator tower `O_{2+2m} = (∂^{m-1} F)^2` has
dimension `d = 2 + 2m` (`m ≥ 1`). -/
def quadraticDimension (m : ℕ) : ℝ := 2 + 2 * (m : ℝ)

lemma grading_quadratic_tower (L : ℝ) (m : ℕ) :
    gradingEigenvalue L (quadraticDimension m) = L ^ (2 - 2 * (m : ℝ)) := by
  unfold gradingEigenvalue quadraticDimension
  congr 1
  ring

lemma grading_quadratic_marginal (L : ℝ) :
    gradingEigenvalue L (quadraticDimension 1) = 1 := by
  unfold gradingEigenvalue quadraticDimension
  norm_num

lemma grading_quadratic_irrelevant_le {L : ℝ} (hL : 1 ≤ L) {m : ℕ} (hm : 2 ≤ m) :
    gradingEigenvalue L (quadraticDimension m) ≤ L ^ (-(2 : ℝ)) := by
  unfold gradingEigenvalue quadraticDimension
  have hmR : (2 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
  apply Real.rpow_le_rpow_of_exponent_le hL
  linarith

/-- Coefficient fixed point in the marginal dimension `d = 4`. -/
lemma scaledCoefficient_marginal (L c : ℝ) :
    scaledCoefficient L 4 c = c := by
  unfold scaledCoefficient
  rw [grading_dim4, one_mul]

/-- Contraction of the coefficient map in dimensions `d ≥ 6` for `L > 1`. -/
lemma scaledCoefficient_contracts {L d c : ℝ} (hL : 1 < L) (hd : 6 ≤ d) :
    |scaledCoefficient L d c| ≤ L ^ (-(2 : ℝ)) * |c| ∧
      |scaledCoefficient L d c| ≤ |c| := by
  unfold scaledCoefficient
  have hlam0 : 0 ≤ gradingEigenvalue L d := Real.rpow_nonneg (le_of_lt (lt_trans zero_lt_one hL)) _
  have hlam1 : gradingEigenvalue L d < 1 := grading_irrelevant_lt_one hL hd
  have hlamle : gradingEigenvalue L d ≤ L ^ (-(2 : ℝ)) :=
    grading_irrelevant_le (le_of_lt hL) hd
  rw [abs_mul, abs_of_nonneg hlam0]
  constructor
  · exact mul_le_mul_of_nonneg_right hlamle (abs_nonneg c)
  · exact mul_le_of_le_one_left (abs_nonneg c) (le_of_lt hlam1)

/-- **Interacting perturbation threshold `(3.10)-(3.11)`**: if the free linearized
eigenvalue `λ` is `< 1` and the perturbation obeys `c_g / x`, then
`x > c_g / (1 - lam)` implies `lam + c_g / x < 1`. -/
theorem interacting_threshold {lam cg X : ℝ} (_hlam0 : 0 ≤ lam) (hlam1 : lam < 1)
    (hcg : 0 ≤ cg) (hX : cg / (1 - lam) < X) :
    lam + cg / X < 1 := by
  have hden : 0 < 1 - lam := by linarith
  have hXpos : 0 < X := lt_of_le_of_lt (div_nonneg hcg hden.le) hX
  have hmul : cg < X * (1 - lam) := (div_lt_iff₀ hden).mp hX
  have hdiv : cg / X < 1 - lam := (div_lt_iff₀ hXpos).mpr (by linarith)
  linarith

/-- Dimension-6 specialization: contraction holds for `X > c_g / (1 - L^{-2})`. -/
theorem interacting_threshold_dim6 {L cg X : ℝ} (hL : 1 < L) (hcg : 0 ≤ cg)
    (hX : cg / (1 - L ^ (-(2 : ℝ))) < X) :
    L ^ (-(2 : ℝ)) + cg / X < 1 := by
  have hLpos : 0 < L := lt_trans zero_lt_one hL
  have hlampos : 0 ≤ L ^ (-(2 : ℝ)) := Real.rpow_nonneg hLpos.le _
  have hlam1 : L ^ (-(2 : ℝ)) < 1 := rpow_neg_two_lt_one hL
  exact interacting_threshold hlampos hlam1 hcg hX

end

end YM.W13B
