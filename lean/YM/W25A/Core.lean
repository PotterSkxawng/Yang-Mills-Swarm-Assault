import Mathlib
import YM.W20A.Basic
import YM.W20A.FVC
import YM.W4B.TransferPurity

/-!
# W25A.Core - sharp FVC constants and the exact purity root

This module collects the scalar half of the exact finite-volume confinement
criterion of `research/FVC_THEOREM.md`:

* `Dstar = 2/137`;
* the uniform single-time threshold `etaStar = exp(1/2055) - 1` and its
  reciprocal `Copt = 1/etaStar < 2055`;
* the exact optimal full-gap threshold
  `Theta exp(-delta tau) <= etaStar`
  `↔ tau >= delta⁻¹ (log Theta + log Copt)`;
* the sharp per-torus root `tSharp i` of `fPurity t = Dstar / dirWeight i`
  and its twist-ratio equivalent `sqrt(2 exp(-delta i) - 1)`.

No `sorry`, no axioms.
-/

namespace YM.W25A

open scoped BigOperators
open YM.W20A
open YM.W4B

noncomputable section

/-! ## The target defect and the uniform threshold -/

/-- Smith's defect threshold `D_* = 2/137`. -/
def Dstar : ℝ := 2 / 137

lemma Dstar_pos : 0 < Dstar := by norm_num [Dstar]

lemma Dstar_eq : Dstar = 2 / 137 := rfl

lemma Dstar_lt_log_two : Dstar < Real.log 2 := by
  have hc : (2 : ℝ) / 137 < 0.6931471803 := by norm_num
  unfold Dstar
  linarith [Real.log_two_gt_d9]

/-- The sharp uniform single-time threshold `eta_* = exp(1/2055) - 1`. -/
noncomputable def etaStar : ℝ := Real.exp (1 / 2055) - 1

/-- The optimal full-gap constant `C_opt = 1/eta_*`. -/
noncomputable def Copt : ℝ := 1 / etaStar

lemma etaStar_pos : 0 < etaStar := by
  unfold etaStar
  have h := Real.add_one_lt_exp (by norm_num : (1 / 2055 : ℝ) ≠ 0)
  linarith

lemma one_add_etaStar : 1 + etaStar = Real.exp (1 / 2055) := by
  unfold etaStar; ring

lemma log_one_add_etaStar : Real.log (1 + etaStar) = 1 / 2055 := by
  rw [one_add_etaStar, Real.log_exp]

lemma thirty_log_etaStar : 30 * Real.log (1 + etaStar) = 2 / 137 := by
  rw [log_one_add_etaStar]
  norm_num

lemma etaStar_lt_one : etaStar < 1 := by
  have hx : (1 / 2055 : ℝ) < Real.log 2 := by
    have hc : (1 : ℝ) / 2055 < 0.6931471803 := by norm_num
    linarith [Real.log_two_gt_d9]
  have h1 : Real.exp (1 / 2055) < Real.exp (Real.log 2) := Real.exp_lt_exp.mpr hx
  rw [Real.exp_log (by norm_num : (0 : ℝ) < 2)] at h1
  unfold etaStar
  linarith

lemma etaStar_gt_one_div_2055 : (1 / 2055 : ℝ) < etaStar := by
  unfold etaStar
  have h := Real.add_one_lt_exp (by norm_num : (1 / 2055 : ℝ) ≠ 0)
  linarith

lemma Copt_pos : 0 < Copt := by
  unfold Copt
  exact div_pos one_pos etaStar_pos

lemma Copt_gt_one : 1 < Copt := by
  unfold Copt
  rw [one_lt_div etaStar_pos]
  exact etaStar_lt_one

lemma Copt_eq : Copt = 1 / etaStar := rfl

lemma Copt_lt_2055 : Copt < 2055 := by
  unfold Copt
  rw [div_lt_iff₀ etaStar_pos]
  have h := etaStar_gt_one_div_2055
  have hmul : (2055 : ℝ) * (1 / 2055) < 2055 * etaStar :=
    mul_lt_mul_of_pos_left h (by norm_num)
  have hone : (2055 : ℝ) * (1 / 2055) = 1 := by norm_num
  linarith

lemma log_Copt : Real.log Copt = -Real.log etaStar := by
  unfold Copt
  rw [one_div, Real.log_inv]

lemma log_etaStar_neg : Real.log etaStar = -Real.log Copt := by
  rw [log_Copt]; ring

/-- Uniform single-time criterion: for `X ≥ 0`,
`30 log (1 + X) ≤ 2/137` iff `X ≤ etaStar`. -/
lemma uniform_singleTime_iff {X : ℝ} (hX : 0 ≤ X) :
    30 * Real.log (1 + X) ≤ Dstar ↔ X ≤ etaStar := by
  have h1X : 0 < 1 + X := by linarith
  have h1e : 0 < 1 + etaStar := by linarith [etaStar_pos]
  constructor
  · intro h
    have h' : 30 * Real.log (1 + X) ≤ 30 * Real.log (1 + etaStar) := by
      rw [thirty_log_etaStar]; exact h
    have hlog : Real.log (1 + X) ≤ Real.log (1 + etaStar) := by linarith
    have hexp := Real.exp_le_exp.mpr hlog
    rw [Real.exp_log h1X, Real.exp_log h1e] at hexp
    linarith
  · intro h
    have hlog : Real.log (1 + X) ≤ Real.log (1 + etaStar) :=
      Real.log_le_log h1X (by linarith)
    have h' : 30 * Real.log (1 + X) ≤ 30 * Real.log (1 + etaStar) := by linarith
    rwa [thirty_log_etaStar] at h'

/-- **Optimal full-gap threshold** (FVC Theorem 2.2 / Corollary 2.3): for
`Theta > 0`, `delta > 0`,
`Theta exp(-delta tau) ≤ eta_*` iff
`tau ≥ delta⁻¹ (log Theta + log C_opt)`. -/
lemma fullGap_optimal_iff {Theta delta tau : ℝ} (hTheta : 0 < Theta)
    (hdelta : 0 < delta) :
    Theta * Real.exp (-(delta * tau)) ≤ etaStar ↔
      tau ≥ (1 / delta) * (Real.log Theta + Real.log Copt) := by
  have hexp_pos : 0 < Real.exp (-(delta * tau)) := Real.exp_pos _
  have hlog_iff : Theta * Real.exp (-(delta * tau)) ≤ etaStar ↔
      Real.log Theta + (-(delta * tau)) ≤ Real.log etaStar := by
    constructor
    · intro h
      have hpos : 0 < Theta * Real.exp (-(delta * tau)) := mul_pos hTheta hexp_pos
      calc Real.log Theta + (-(delta * tau))
          = Real.log (Theta * Real.exp (-(delta * tau))) := by
            rw [Real.log_mul hTheta.ne' hexp_pos.ne', Real.log_exp]
        _ ≤ Real.log etaStar := Real.log_le_log hpos h
    · intro h
      have hpos : 0 < Theta * Real.exp (-(delta * tau)) := mul_pos hTheta hexp_pos
      have h2 : Real.log (Theta * Real.exp (-(delta * tau))) ≤ Real.log etaStar := by
        rw [Real.log_mul hTheta.ne' hexp_pos.ne', Real.log_exp]; exact h
      have hexp := Real.exp_le_exp.mpr h2
      rwa [Real.exp_log hpos, Real.exp_log etaStar_pos] at hexp
  rw [hlog_iff, log_etaStar_neg]
  constructor
  · intro h
    have hmul : Real.log Theta + Real.log Copt ≤ delta * tau := by linarith
    have hrew : (1 / delta) * (Real.log Theta + Real.log Copt) =
        (Real.log Theta + Real.log Copt) / delta := by ring
    rw [hrew, ge_iff_le, div_le_iff₀ hdelta]
    nlinarith [hmul]
  · intro h
    have hrew : (1 / delta) * (Real.log Theta + Real.log Copt) =
        (Real.log Theta + Real.log Copt) / delta := by ring
    rw [hrew] at h
    have h2 : (Real.log Theta + Real.log Copt) / delta ≤ tau := by
      rwa [ge_iff_le] at h
    have hmul : Real.log Theta + Real.log Copt ≤ delta * tau := by
      have := (div_le_iff₀ hdelta).mp h2
      nlinarith [this]
    linarith

/-- The older `2055` threshold is stronger than the optimal `C_opt` threshold,
because `C_opt < 2055`. -/
lemma old2055_implies_optimal {Theta delta tau : ℝ} (hTheta : 0 < Theta)
    (hdelta : 0 < delta)
    (h : tau ≥ (1 / delta) * Real.log (2055 * Theta)) :
    tau ≥ (1 / delta) * (Real.log Theta + Real.log Copt) := by
  have h2055pos : (0 : ℝ) < 2055 := by norm_num
  have hlog2055 : Real.log (2055 * Theta) = Real.log 2055 + Real.log Theta :=
    Real.log_mul h2055pos.ne' hTheta.ne'
  have hlogle : Real.log Copt ≤ Real.log 2055 :=
    Real.log_le_log Copt_pos (le_of_lt Copt_lt_2055)
  rw [hlog2055] at h
  have hstep : (1 / delta) * (Real.log Theta + Real.log Copt) ≤
      (1 / delta) * (Real.log 2055 + Real.log Theta) := by
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith
  linarith

/-! ## Sharp per-torus purity roots -/

/-- Per-torus threshold `δ_i = D_* / w_i`, with `w_i = 2^{3-i}`. -/
noncomputable def delta (i : Fin 4) : ℝ := Dstar / dirWeight i

lemma dirWeight_ge_one (i : Fin 4) : (1 : ℝ) ≤ dirWeight i := by
  fin_cases i <;> norm_num [dirWeight]

lemma delta_pos (i : Fin 4) : 0 < delta i := by
  unfold delta
  exact div_pos Dstar_pos (dirWeight_pos i)

lemma delta_le_Dstar (i : Fin 4) : delta i ≤ Dstar := by
  unfold delta
  rw [div_le_iff₀ (dirWeight_pos i)]
  have h := dirWeight_ge_one i
  nlinarith [Dstar_pos]

lemma delta_lt_log_two (i : Fin 4) : delta i < Real.log 2 :=
  lt_of_le_of_lt (delta_le_Dstar i) Dstar_lt_log_two

/-- General existence of a root of `fPurity` in `(0,1)` for any
`0 < δ < log 2`. -/
lemma exists_fPurity_root {d : ℝ} (hd0 : 0 < d) (hd1 : d < Real.log 2) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ fPurity t = d := by
  have hmem : d ∈ Set.Icc (fPurity 0) (fPurity 1) := by
    rw [fPurity_zero, fPurity_one]
    exact ⟨le_of_lt hd0, le_of_lt hd1⟩
  obtain ⟨t, htIcc, htval⟩ :=
    intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) continuousOn_fPurity hmem
  have ht0 : 0 < t := by
    rcases eq_or_lt_of_le htIcc.1 with h | h
    · exfalso
      rw [← h, fPurity_zero] at htval
      linarith
    · exact h
  have ht1 : t < 1 := by
    rcases eq_or_lt_of_le htIcc.2 with h | h
    · exfalso
      rw [h, fPurity_one] at htval
      linarith
    · exact h
  exact ⟨t, ht0, ht1, htval⟩

/-- The sharp per-torus root `t_i = f^{-1}(D_*/w_i)`. -/
noncomputable def tSharp (i : Fin 4) : ℝ :=
  Classical.choose (exists_fPurity_root (delta_pos i) (delta_lt_log_two i))

lemma tSharp_pos (i : Fin 4) : 0 < tSharp i :=
  (Classical.choose_spec (exists_fPurity_root (delta_pos i) (delta_lt_log_two i))).1

lemma tSharp_lt_one (i : Fin 4) : tSharp i < 1 :=
  (Classical.choose_spec (exists_fPurity_root (delta_pos i) (delta_lt_log_two i))).2.1

lemma tSharp_eq (i : Fin 4) : fPurity (tSharp i) = delta i :=
  (Classical.choose_spec (exists_fPurity_root (delta_pos i) (delta_lt_log_two i))).2.2

lemma tSharp_le_one (i : Fin 4) : tSharp i ≤ 1 := le_of_lt (tSharp_lt_one i)

lemma tSharp_nonneg (i : Fin 4) : 0 ≤ tSharp i := le_of_lt (tSharp_pos i)

/-- Exact inversion: on `[0,1]`, `fPurity x ≤ δ_i ↔ x ≤ t_i`. -/
lemma fPurity_le_iff_tSharp {i : Fin 4} {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    fPurity x ≤ delta i ↔ x ≤ tSharp i := by
  constructor
  · intro h
    by_contra hgt
    have hlt : tSharp i < x := lt_of_not_ge hgt
    have hstrict := fPurity_lt_of_lt (tSharp_nonneg i) (tSharp_le_one i) hx0 hx1 hlt
    rw [tSharp_eq i] at hstrict
    linarith
  · intro hle
    rcases eq_or_lt_of_le hle with h | hlt
    · rw [h, tSharp_eq i]
    · exact le_of_lt (by
        have hstrict := fPurity_lt_of_lt hx0 hx1 (tSharp_nonneg i) (tSharp_le_one i) hlt
        rw [tSharp_eq i] at hstrict
        exact hstrict)

/-- At `i = 0`, `tSharp` is the `qStar` of `YM.W20A.Basic`. -/
lemma delta_zero_eq : delta 0 = 1 / 548 := by
  norm_num [delta, Dstar, dirWeight]

lemma tSharp_zero_eq_qStar : tSharp 0 = qStar := by
  have hd : fPurity (tSharp 0) = 1 / 548 := by
    rw [tSharp_eq 0, delta_zero_eq]
  have hq : fPurity qStar = 1 / 548 := fPurity_qStar
  rcases lt_trichotomy (tSharp 0) qStar with h | h | h
  · have hlt := fPurity_lt_of_lt (tSharp_nonneg 0) (tSharp_le_one 0)
      qStar_nonneg qStar_le_one h
    linarith
  · exact h
  · have hlt := fPurity_lt_of_lt qStar_nonneg qStar_le_one
      (tSharp_nonneg 0) (tSharp_le_one 0) h
    linarith

/-- Sharp twist ratio `r_min,i = (1 - t_i)/(1 + t_i)`. -/
noncomputable def rMin (i : Fin 4) : ℝ :=
  (1 - tSharp i) / (1 + tSharp i)

lemma rMin_pos (i : Fin 4) : 0 < rMin i := by
  unfold rMin
  have hnum : 0 < 1 - tSharp i := by linarith [tSharp_lt_one i]
  have hden : 0 < 1 + tSharp i := by linarith [tSharp_pos i]
  exact div_pos hnum hden

lemma exp_neg_delta_eq (i : Fin 4) :
    Real.exp (-delta i) = (1 + (tSharp i) ^ 2) / (1 + tSharp i) ^ 2 := by
  set t := tSharp i
  have h1t : 0 < 1 + t := by linarith [tSharp_pos i]
  have h1t2 : 0 < 1 + t ^ 2 := by positivity
  have hlog : delta i = Real.log ((1 + t) ^ 2 / (1 + t ^ 2)) := by
    rw [← tSharp_eq i]
    unfold fPurity
    rw [Real.log_div (by positivity) (by positivity), Real.log_pow]
    norm_num
    ring
  rw [hlog, Real.exp_neg, Real.exp_log (div_pos (by positivity) h1t2)]
  field_simp [ne_of_gt h1t, ne_of_gt h1t2]

lemma two_exp_neg_delta_sub_one_eq_sq (i : Fin 4) :
    2 * Real.exp (-delta i) - 1 = rMin i ^ 2 := by
  rw [exp_neg_delta_eq i]
  unfold rMin
  have h1t : (1 + tSharp i) ≠ 0 := by linarith [tSharp_pos i]
  field_simp [h1t]
  ring

lemma rMin_eq_sqrt (i : Fin 4) :
    rMin i = Real.sqrt (2 * Real.exp (-delta i) - 1) := by
  have hsq := two_exp_neg_delta_sub_one_eq_sq i
  have hpos := rMin_pos i
  have hnonneg : 0 ≤ 2 * Real.exp (-delta i) - 1 := by
    rw [hsq]; positivity
  rw [hsq, Real.sqrt_sq_eq_abs, abs_of_nonneg (le_of_lt hpos)]

end

end YM.W25A
