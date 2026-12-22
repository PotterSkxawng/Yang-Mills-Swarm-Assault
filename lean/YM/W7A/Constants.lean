import Mathlib

/-!
# report: constants and exact inequalities for the v4 PSTS short core

Abstract short core of the v4 "Finite Tori" paper (`V4_CORE_AUDIT.md` §2):

* `u = 32/63`
* `theta = 127/126`, `thetaInv = 126/127`
* `gapLog = log(63/32)`, gap rate `gapRate t0 = gapLog / t0`
* `eta = 1/14341`, `xStar = log(2 / (1 + exp(-eta)))`
* the `(M°) -> (B°)` threshold `1/4097 ≤ 2x - 3x²` at `x = 1/8192`.

All inequalities are proved, no axioms, no `sorry`.
-/

namespace YM.W7A

noncomputable section

/-- `u = 32/63`, the ascent decay constant (`log u = -log(63/32)`). -/
def u : ℝ := 32 / 63

/-- `theta = 127/126`, the envelope constant of Theorem 12(a). -/
def theta : ℝ := 127 / 126

/-- `theta⁻¹ = 126/127`. -/
def thetaInv : ℝ := 126 / 127

/-- `eta = 1/14341`, the width constant of Lemma 107. -/
def eta : ℝ := 1 / 14341

/-- `x* = log(2 / (1 + exp(-eta)))`, the pressure threshold of Lemma 107. -/
def xStar : ℝ := Real.log (2 / (1 + Real.exp (-eta)))

/-- `log(63/32)`, the logarithmic gap constant. -/
def gapLog : ℝ := Real.log (63 / 32)

/-- Physical gap rate `Δ = t0^{-1} log(63/32)`. -/
def gapRate (t0 : ℝ) : ℝ := gapLog / t0

lemma u_pos : 0 < u := by unfold u; norm_num

lemma u_nonneg : 0 ≤ u := le_of_lt u_pos

lemma u_lt_one : u < 1 := by unfold u; norm_num

lemma theta_pos : 0 < theta := by unfold theta; norm_num

lemma thetaInv_pos : 0 < thetaInv := by unfold thetaInv; norm_num

lemma thetaInv_le_one : thetaInv ≤ 1 := by unfold thetaInv; norm_num

lemma thetaInv_mul_theta : thetaInv * theta = 1 := by unfold thetaInv theta; norm_num

/-- `theta⁻¹ u / 64 = 1/127`, exactly as in Theorem 12(a). -/
lemma thetaInv_mul_u_div_64 : thetaInv * u / 64 = 1 / 127 := by
  unfold thetaInv u; norm_num

/-- `(252/251) ≤ 127/126`, the numerical comparison in the Theorem 12 envelope. -/
lemma step_factor_le : (252 : ℝ) / 251 ≤ 127 / 126 := by norm_num

/-- `64 / 127² < 1 / 252`, used in the Theorem 12 envelope induction. -/
lemma sixtyfour_div_127_sq_lt : (64 : ℝ) / 127 ^ 2 < 1 / 252 := by norm_num

/-- The `(M°) -> (B°)` rational endpoint: at `x = 1/8192`,
`2x - 3x² = 16381/2^26 ≥ 1/4097`. -/
lemma purity_threshold :
    (1 : ℝ) / 4097 ≤ 2 * ((1 : ℝ) / 8192) - 3 * ((1 : ℝ) / 8192) ^ 2 := by
  norm_num

lemma gapLog_pos : 0 < gapLog := by
  unfold gapLog
  apply Real.log_pos
  norm_num

lemma gapLog_gt_677_1000 : (677 : ℝ) / 1000 < gapLog := by
  unfold gapLog
  rw [← Real.exp_lt_exp, Real.exp_log (by norm_num : (0 : ℝ) < 63 / 32)]
  have hb := Real.exp_bound (x := (677 : ℝ) / 1000) (by norm_num) (n := 12) (by norm_num)
  have hE : |(677 : ℝ) / 1000| ^ 12 *
      (((Nat.succ 12 : ℕ) : ℝ) / (((Nat.factorial 12 : ℕ) : ℝ) * 12)) =
      |(677 : ℝ) / 1000| ^ 12 * (((12 : ℝ) + 1) / (((Nat.factorial 12 : ℕ) : ℝ) * 12)) := by
    norm_num
  have hle : Real.exp ((677 : ℝ) / 1000) ≤
      (∑ m ∈ Finset.range 12, ((677 : ℝ) / 1000) ^ m / ((m.factorial : ℕ) : ℝ)) +
        |(677 : ℝ) / 1000| ^ 12 * (((12 : ℝ) + 1) / (((Nat.factorial 12 : ℕ) : ℝ) * 12)) := by
    have h1 : Real.exp ((677 : ℝ) / 1000) -
        (∑ m ∈ Finset.range 12, ((677 : ℝ) / 1000) ^ m / ((m.factorial : ℕ) : ℝ)) ≤
        |(677 : ℝ) / 1000| ^ 12 * (((12 : ℝ) + 1) / (((Nat.factorial 12 : ℕ) : ℝ) * 12)) := by
      rw [← hE]
      exact (abs_le.mp hb).2
    linarith
  have hnum : (∑ m ∈ Finset.range 12, ((677 : ℝ) / 1000) ^ m / ((m.factorial : ℕ) : ℝ)) +
        |(677 : ℝ) / 1000| ^ 12 * (((12 : ℝ) + 1) / (((Nat.factorial 12 : ℕ) : ℝ) * 12)) < (63 : ℝ) / 32 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

lemma gapRate_pos {t0 : ℝ} (ht0 : 0 < t0) : 0 < gapRate t0 := by
  unfold gapRate
  positivity [gapLog_pos]

/-- Geometric bound `e^y - 1 ≤ y/(1-y)` for `0 ≤ y < 1`. -/
lemma exp_sub_one_le {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1) :
    Real.exp y - 1 ≤ y / (1 - y) := by
  have h := Real.exp_bound_div_one_sub_of_interval h0 h1
  have hpos : 0 < 1 - y := by linarith
  have hsub : y / (1 - y) = 1 / (1 - y) - 1 := by
    field_simp
    ring
  rw [hsub]
  linarith

/-- Upper Taylor bound `e^{-x} ≤ 1 - x + x²/2` for `x ≥ 0`. -/
lemma exp_neg_le_one_sub_add_sq {x : ℝ} (hx : 0 ≤ x) :
    Real.exp (-x) ≤ 1 - x + x ^ 2 / 2 := by
  have hsum := Real.sum_le_exp_of_nonneg hx 3
  have h3 : (∑ i ∈ Finset.range 3, x ^ i / (i.factorial : ℝ)) = 1 + x + x ^ 2 / 2 := by
    simp [Finset.sum_range_succ, Nat.factorial]
  rw [h3] at hsum
  have hbpos : 0 < 1 + x + x ^ 2 / 2 := by positivity
  have hcpos : 0 < 1 - x + x ^ 2 / 2 := by
    nlinarith [sq_nonneg (x - 1)]
  have hexpneg : Real.exp (-x) = (Real.exp x)⁻¹ := Real.exp_neg x
  rw [hexpneg]
  have hinv : (Real.exp x)⁻¹ ≤ (1 + x + x ^ 2 / 2)⁻¹ :=
    (inv_le_inv₀ (Real.exp_pos x) hbpos).mpr hsum
  have hsecond : (1 + x + x ^ 2 / 2)⁻¹ ≤ 1 - x + x ^ 2 / 2 := by
    rw [inv_le_iff_one_le_mul₀ hbpos]
    have hprod : (1 - x + x ^ 2 / 2) * (1 + x + x ^ 2 / 2) = 1 + x ^ 4 / 4 := by ring
    rw [hprod]
    have : 0 ≤ x ^ 4 := by positivity
    linarith
  exact le_trans hinv hsecond

/-- `x* = log(2/(1+e^{-eta})) < 1/8194`, so `2x* < 1/4097`. -/
lemma xStar_lt_one_div_8194 : xStar < 1 / 8194 := by
  unfold xStar eta
  have heta : (0 : ℝ) < 1 / 14341 := by norm_num
  have hetaR : (0 : ℝ) < 1 / 14341 := by norm_num
  have hden : 2 - (1 : ℝ) / 14341 ≤ 1 + Real.exp (-((1 : ℝ) / 14341)) := by
    have h := Real.one_sub_le_exp_neg ((1 : ℝ) / 14341)
    linarith
  have hdenpos : (0 : ℝ) < 2 - (1 : ℝ) / 14341 := by norm_num
  have hfrac : 2 / (1 + Real.exp (-((1 : ℝ) / 14341))) ≤ 2 / (2 - (1 : ℝ) / 14341) := by
    rw [div_le_div_iff₀ (by positivity) hdenpos]
    nlinarith [hden]
  have hlog : Real.log (2 / (1 + Real.exp (-((1 : ℝ) / 14341)))) ≤
      Real.log (2 / (2 - (1 : ℝ) / 14341)) :=
    Real.log_le_log (by positivity) hfrac
  have hval : Real.log (2 / (2 - (1 : ℝ) / 14341)) = -Real.log (1 - (1 : ℝ) / 28682) := by
    have h1 : (2 : ℝ) / (2 - (1 : ℝ) / 14341) = (1 - (1 : ℝ) / 28682)⁻¹ := by
      field_simp
      norm_num
    rw [h1, Real.log_inv]
  have hbound : -Real.log (1 - (1 : ℝ) / 28682) ≤
      ((1 : ℝ) / 28682) / (1 - (1 : ℝ) / 28682) := by
    have hpos : (0 : ℝ) < (1 - (1 : ℝ) / 28682)⁻¹ := by positivity
    have hl := Real.log_le_sub_one_of_pos hpos
    have hlog2 : Real.log (1 - (1 : ℝ) / 28682) = -Real.log ((1 - (1 : ℝ) / 28682)⁻¹) := by
      rw [Real.log_inv]
      ring
    rw [hlog2]
    have hsub : (1 - (1 : ℝ) / 28682)⁻¹ - 1 =
        ((1 : ℝ) / 28682) / (1 - (1 : ℝ) / 28682) := by
      field_simp
      ring
    linarith
  have hrat : ((1 : ℝ) / 28682) / (1 - (1 : ℝ) / 28682) < 1 / 8194 := by norm_num
  linarith

lemma two_mul_xStar_lt : 2 * xStar < 1 / 4097 := by
  have h := xStar_lt_one_div_8194
  linarith

end

end YM.W7A
