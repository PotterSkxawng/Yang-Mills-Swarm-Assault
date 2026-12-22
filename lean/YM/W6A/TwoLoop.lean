import YM.W5B.Targets
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Two-loop log-log estimate (4.6) and two-loop-tuned window (4.7)

This file proves the two targets isolated by report in `YM/W5B/Targets.lean`
(Corollary 4.2(2) of `RG_LEMMA_SPEC` §4.3), together with their analytic ingredients:

* `sub_log_one_add_bounds`: `0 ≤ x - log(1+x) ≤ x^2` for `x ≥ 0`.
* `log_one_add_le_two_sqrt_one_add`: `log(1+x) ≤ 2√(1+x)` for `x ≥ 0`, giving the
  summable majorant for the `(B/A) log` term in the two-loop reference comparison.
* `refSeq` (from report), approximated value `refW A B h j = h + jA + (B/A) log((h+jA)/h)`,
  error `refE = refSeq - refW`; `refQ` is the nonnegative forcing term in the
  discrete Gronwall recurrence. The forcing series is summable (`summable_refQ`),
  using summability of `j ↦ √j / j^2` and `j ↦ 1 / j^2`.
* `refE_bound`: discrete-Gronwall/log-sum estimate for the explicit-recursion
  sequence `refSeq`: `|refSeq A B h N - refW A B h N| ≤ C` uniformly in `N`.
* `refOrbit_loglog_bound`: the same for the exact backward two-loop orbit
  `refOrbitExact`, by transfer from `refSeqOrbit_close_to_exact` (report): this proves
  formula (4.6) of the spec for arbitrary `A > 0`, `B ≥ 0`, `h > 0`.
* `twoLoopLogLogEstimate_proved : YM.W5B.TwoLoopLogLogEstimate`.
* `tube_orbit_sum_rpow_le` + `exists_partial_sum_rpow_neg_bound`: the `∑ x_j^{-s} = O(1)`
  bound for `s ≥ 2` along any tube orbit ending at `h`, from the one-step decrement
  bound `x_j ≥ h + (N-j)A/2`.
* `twoLoopTunedWindow_proved : YM.W5B.TwoLoopTunedWindow`: Corollary 4.2(2), formula
  (4.7), by combining `comparison_with_refOrbitExact` with (4.6) and the tube-orbit
  remainder sum bound.

All declarations are fully proved; no placeholders, no additional assumptions, no native evaluation.
-/

namespace YM.W6A
noncomputable section
open scoped BigOperators
open YM.W5B

lemma log_one_add_le_two_sqrt_one_add (x : ℝ) (hx : 0 ≤ x) :
    Real.log (1 + x) ≤ 2 * Real.sqrt (1 + x) := by
  have h := Real.log_le_rpow_div (show 0 ≤ 1 + x by linarith) (show (0 : ℝ) < 1 / 2 by norm_num)
  have h1 : (1 + x) ^ (1 / 2 : ℝ) = Real.sqrt (1 + x) := by
    rw [Real.sqrt_eq_rpow]
  rw [h1] at h
  have h2 : Real.sqrt (1 + x) / (1 / 2 : ℝ) = 2 * Real.sqrt (1 + x) := by ring
  linarith

lemma log_one_add_le (x : ℝ) (hx : 0 ≤ x) : Real.log (1 + x) ≤ x := by
  have h := Real.log_le_sub_one_of_pos (by linarith : (0 : ℝ) < 1 + x)
  linarith

lemma log_one_add_ge_div (x : ℝ) (hx : 0 ≤ x) : x / (1 + x) ≤ Real.log (1 + x) := by
  have hpos : 0 < 1 + x := by linarith
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
  rw [Real.log_inv] at h
  have hsub : (1 + x)⁻¹ - 1 = -(x / (1 + x)) := by
    field_simp [hpos.ne']; ring
  rw [hsub] at h
  linarith

lemma sub_log_one_add_bounds (x : ℝ) (hx : 0 ≤ x) :
    0 ≤ x - Real.log (1 + x) ∧ x - Real.log (1 + x) ≤ x ^ 2 := by
  constructor
  · linarith [log_one_add_le x hx]
  · have hge := log_one_add_ge_div x hx
    have h1 : x - Real.log (1 + x) ≤ x - x / (1 + x) := by linarith
    have h2 : x - x / (1 + x) = x ^ 2 / (1 + x) := by
      field_simp [show (1 : ℝ) + x ≠ 0 by linarith]; ring
    have h3 : x ^ 2 / (1 + x) ≤ x ^ 2 := by
      rw [div_le_iff₀ (by linarith : (0 : ℝ) < 1 + x)]
      nlinarith [sq_nonneg x]
    linarith

lemma summable_inv_sq_nat : Summable (fun j : ℕ => (1 : ℝ) / (j : ℝ) ^ 2) :=
  (Real.summable_one_div_nat_pow (p := 2)).mpr (by norm_num)

lemma summable_sqrt_div_sq : Summable (fun j : ℕ => Real.sqrt (j : ℝ) / (j : ℝ) ^ 2) := by
  have hbase : Summable (fun j : ℕ => ((j : ℝ) ^ (3 / 2 : ℝ))⁻¹) :=
    (Real.summable_nat_rpow_inv (p := (3 / 2 : ℝ))).mpr (by norm_num)
  refine hbase.congr ?_
  intro j
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · simp
  · have hjpos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast hj
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast (j : ℝ) 2, ← Real.rpow_sub hjpos,
      ← Real.rpow_neg hjpos.le]
    congr 1
    norm_num

def refP (A h : ℝ) (j : ℕ) : ℝ := h + (j : ℝ) * A

def refL (A B h : ℝ) (j : ℕ) : ℝ := (B / A) * Real.log (refP A h j / h)

def refW (A B h : ℝ) (j : ℕ) : ℝ := refP A h j + refL A B h j

def refDelta (A B h : ℝ) (j : ℕ) : ℝ :=
  B / refP A h j - (B / A) * Real.log (1 + A / refP A h j)

def refE (A B h : ℝ) (j : ℕ) : ℝ := refSeq A B h j - refW A B h j

def refQ (A B h : ℝ) (j : ℕ) : ℝ :=
  B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j

lemma refP_pos (A h : ℝ) (hA : 0 < A) (hh : 0 < h) (j : ℕ) : 0 < refP A h j := by
  unfold refP
  exact add_pos_of_pos_of_nonneg hh (mul_nonneg (Nat.cast_nonneg j) hA.le)

lemma refP_ge_h (A h : ℝ) (hA : 0 < A) (_hh : 0 < h) (j : ℕ) : h ≤ refP A h j := by
  unfold refP
  have := mul_nonneg (Nat.cast_nonneg j) hA.le
  linarith

lemma refSeq_ge_refP (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    refP A h j ≤ refSeq A B h j := by
  unfold refP
  exact refSeq_ge_linear A B h hA hB hh j

lemma refL_nonneg (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    0 ≤ refL A B h j := by
  unfold refL
  have hge : h ≤ refP A h j := refP_ge_h A h hA hh j
  have hdiv : 1 ≤ refP A h j / h := (one_le_div hh).mpr hge
  have hlog : 0 ≤ Real.log (refP A h j / h) := Real.log_nonneg hdiv
  exact mul_nonneg (div_nonneg hB hA.le) hlog

lemma refL_zero (A B h : ℝ) (hh : 0 < h) : refL A B h 0 = 0 := by
  unfold refL refP
  simp only [Nat.cast_zero, zero_mul, add_zero]
  rw [div_self hh.ne', Real.log_one, mul_zero]

lemma refDelta_eq (A B h : ℝ) (hA : 0 < A) (hh : 0 < h) (j : ℕ) :
    refDelta A B h j =
      (B / A) * (A / refP A h j - Real.log (1 + A / refP A h j)) := by
  unfold refDelta
  have hp := refP_pos A h hA hh j
  field_simp [hp.ne', hA.ne']

lemma refDelta_nonneg (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    0 ≤ refDelta A B h j := by
  rw [refDelta_eq A B h hA hh j]
  have hp := refP_pos A h hA hh j
  have hx : 0 ≤ A / refP A h j := div_nonneg hA.le hp.le
  exact mul_nonneg (div_nonneg hB hA.le) (sub_log_one_add_bounds _ hx).1

lemma refDelta_le (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    refDelta A B h j ≤ B * A / (refP A h j) ^ 2 := by
  rw [refDelta_eq A B h hA hh j]
  have hp := refP_pos A h hA hh j
  have hx : 0 ≤ A / refP A h j := div_nonneg hA.le hp.le
  have hb := (sub_log_one_add_bounds _ hx).2
  have hmul : (B / A) * (A / refP A h j - Real.log (1 + A / refP A h j)) ≤
      (B / A) * (A / refP A h j) ^ 2 :=
    mul_le_mul_of_nonneg_left hb (div_nonneg hB hA.le)
  have heq : (B / A) * (A / refP A h j) ^ 2 = B * A / (refP A h j) ^ 2 := by
    field_simp [hA.ne', hp.ne']
  rwa [heq] at hmul

lemma refW_succ (A B h : ℝ) (hA : 0 < A) (hh : 0 < h) (j : ℕ) :
    refW A B h (j + 1) = refW A B h j + A + B / refP A h j - refDelta A B h j := by
  have hp := refP_pos A h hA hh j
  have hp1 := refP_pos A h hA hh (j + 1)
  have hPsucc : refP A h (j + 1) = refP A h j + A := by
    unfold refP; push_cast; ring
  have hlogeq : Real.log (refP A h (j + 1) / h) - Real.log (refP A h j / h) =
      Real.log (1 + A / refP A h j) := by
    have h1 : Real.log (refP A h (j + 1) / h) =
        Real.log (refP A h (j + 1)) - Real.log h := Real.log_div hp1.ne' hh.ne'
    have h2 : Real.log (refP A h j / h) =
        Real.log (refP A h j) - Real.log h := Real.log_div hp.ne' hh.ne'
    have h3 : Real.log (refP A h (j + 1)) - Real.log (refP A h j) =
        Real.log (refP A h (j + 1) / refP A h j) := by
      rw [Real.log_div hp1.ne' hp.ne']
    have h4 : refP A h (j + 1) / refP A h j = 1 + A / refP A h j := by
      rw [hPsucc]; field_simp [hp.ne']
    rw [h1, h2]
    calc Real.log (refP A h (j + 1)) - Real.log h - (Real.log (refP A h j) - Real.log h)
        = Real.log (refP A h (j + 1)) - Real.log (refP A h j) := by ring
      _ = Real.log (refP A h (j + 1) / refP A h j) := h3
      _ = Real.log (1 + A / refP A h j) := by rw [h4]
  have hL : (B / A) * Real.log (refP A h (j + 1) / h) =
      (B / A) * Real.log (refP A h j / h) + (B / A) * Real.log (1 + A / refP A h j) := by
    rw [← hlogeq]; ring
  unfold refW refL
  rw [hL, hPsucc]
  unfold refDelta
  ring

lemma refE_zero (A B h : ℝ) (hh : 0 < h) : refE A B h 0 = 0 := by
  unfold refE refW refP
  rw [show refSeq A B h 0 = h from rfl]
  simp only [Nat.cast_zero, zero_mul, add_zero]
  rw [refL_zero A B h hh]
  ring

lemma refE_succ (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    refE A B h (j + 1) =
      (1 - B / (refSeq A B h j * refP A h j)) * refE A B h j
        - B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j := by
  have hs := refSeq_succ A B h j
  have hw := refW_succ A B h hA hh j
  have hp := refP_pos A h hA hh j
  have hspos := refSeq_pos A B h hA hB hh j
  unfold refE
  rw [hs, hw]
  unfold refW
  field_simp [hspos.ne', hp.ne']
  ring

lemma refQ_nonneg (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    0 ≤ refQ A B h j := by
  unfold refQ
  have hp := refP_pos A h hA hh j
  have hspos := refSeq_pos A B h hA hB hh j
  have hL := refL_nonneg A B h hA hB hh j
  have hd := refDelta_nonneg A B h hA hB hh j
  have h1 : 0 ≤ B * refL A B h j / (refSeq A B h j * refP A h j) :=
    div_nonneg (mul_nonneg hB hL) (mul_pos hspos hp).le
  linarith

lemma refL_le_sqrt (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h)
    (j : ℕ) (hj : 1 ≤ j) :
    refL A B h j ≤ (B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)) := by
  unfold refL
  have hp := refP_pos A h hA hh j
  have hratio : refP A h j / h = 1 + (j : ℝ) * A / h := by
    unfold refP
    field_simp [hh.ne']
  have hx : 0 ≤ (j : ℝ) * A / h :=
    div_nonneg (mul_nonneg (Nat.cast_nonneg j) hA.le) hh.le
  have hlog1 : Real.log (refP A h j / h) ≤ 2 * Real.sqrt (refP A h j / h) := by
    rw [hratio]
    exact log_one_add_le_two_sqrt_one_add ((j : ℝ) * A / h) hx
  have hle : refP A h j / h ≤ (j : ℝ) * (1 + A / h) := by
    rw [hratio]
    have hj1 : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast hj
    have hAh : 0 ≤ A / h := div_nonneg hA.le hh.le
    have hEq : (j : ℝ) * (1 + A / h) - (1 + (j : ℝ) * A / h) = (j : ℝ) - 1 := by ring
    linarith
  have hsqrtle : Real.sqrt (refP A h j / h) ≤ Real.sqrt ((j : ℝ) * (1 + A / h)) :=
    Real.sqrt_le_sqrt hle
  have hsqrtmul : Real.sqrt ((j : ℝ) * (1 + A / h)) =
      Real.sqrt (j : ℝ) * Real.sqrt (1 + A / h) :=
    Real.sqrt_mul (Nat.cast_nonneg j) (1 + A / h)
  have hlog2 : Real.log (refP A h j / h) ≤
      2 * (Real.sqrt (j : ℝ) * Real.sqrt (1 + A / h)) := by
    calc Real.log (refP A h j / h) ≤ 2 * Real.sqrt (refP A h j / h) := hlog1
      _ ≤ 2 * Real.sqrt ((j : ℝ) * (1 + A / h)) := by
          exact mul_le_mul_of_nonneg_left hsqrtle (by norm_num)
      _ = 2 * (Real.sqrt (j : ℝ) * Real.sqrt (1 + A / h)) := by rw [hsqrtmul]
  have hBA : 0 ≤ B / A := div_nonneg hB hA.le
  calc (B / A) * Real.log (refP A h j / h)
      ≤ (B / A) * (2 * (Real.sqrt (j : ℝ) * Real.sqrt (1 + A / h))) :=
        mul_le_mul_of_nonneg_left hlog2 hBA
    _ = (B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)) := by ring

lemma refQ_le_majorant (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h)
    (j : ℕ) (hj : 1 ≤ j) :
    refQ A B h j ≤
      (2 * B ^ 2 / A ^ 3 * Real.sqrt (1 + A / h)) *
          (Real.sqrt (j : ℝ) / (j : ℝ) ^ 2)
        + (B / A) * (1 / (j : ℝ) ^ 2) := by
  unfold refQ
  have hp := refP_pos A h hA hh j
  have hspos := refSeq_pos A B h hA hB hh j
  have hge : refP A h j ≤ refSeq A B h j := refSeq_ge_refP A B h hA hB hh j
  have hLnonneg := refL_nonneg A B h hA hB hh j
  have hjpos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast (lt_of_lt_of_le zero_lt_one hj)
  have hjne : (j : ℝ) ≠ 0 := hjpos.ne'
  have hden : (refP A h j) ^ 2 ≤ refSeq A B h j * refP A h j := by
    have hprod := mul_le_mul_of_nonneg_right hge hp.le
    nlinarith [hprod, sq_nonneg (refP A h j)]
  have hfrac1 : B * refL A B h j / (refSeq A B h j * refP A h j) ≤
      B * refL A B h j / (refP A h j) ^ 2 :=
    div_le_div_of_nonneg_left (mul_nonneg hB hLnonneg)
      (pow_pos hp 2) hden
  have hLbound := refL_le_sqrt A B h hA hB hh j hj
  have hnum2 : B * refL A B h j ≤
      B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ))) :=
    mul_le_mul_of_nonneg_left hLbound hB
  have hfrac2 : B * refL A B h j / (refP A h j) ^ 2 ≤
      (B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)))) /
        (refP A h j) ^ 2 :=
    div_le_div_of_nonneg_right hnum2 (sq_nonneg (refP A h j))
  have hp_lin : (j : ℝ) * A ≤ refP A h j := by
    unfold refP
    have := mul_nonneg (Nat.cast_nonneg j) hA.le
    linarith
  have hden2 : ((j : ℝ) * A) ^ 2 ≤ (refP A h j) ^ 2 := by
    have h0 : 0 ≤ (j : ℝ) * A := mul_nonneg (Nat.cast_nonneg j) hA.le
    exact pow_le_pow_left₀ h0 hp_lin 2
  have hnum3nonneg : 0 ≤ B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ))) := by
    have hBA : 0 ≤ B / A := div_nonneg hB hA.le
    have hsqrt1 : 0 ≤ Real.sqrt (1 + A / h) := Real.sqrt_nonneg _
    have hsqrtj : 0 ≤ Real.sqrt (j : ℝ) := Real.sqrt_nonneg _
    positivity
  have hfrac3 : (B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)))) /
        (refP A h j) ^ 2 ≤
      (B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)))) /
        ((j : ℝ) * A) ^ 2 :=
    div_le_div_of_nonneg_left hnum3nonneg (pow_pos (mul_pos hjpos hA) 2) hden2
  have hkey1 : (B * ((B / A) * (2 * Real.sqrt (1 + A / h) * Real.sqrt (j : ℝ)))) /
      ((j : ℝ) * A) ^ 2 =
      (2 * B ^ 2 / A ^ 3 * Real.sqrt (1 + A / h)) *
          (Real.sqrt (j : ℝ) / (j : ℝ) ^ 2) := by
    field_simp [hA.ne', hjne]
  have hdelta1 := refDelta_le A B h hA hB hh j
  have hdelta2 : B * A / (refP A h j) ^ 2 ≤ B * A / ((j : ℝ) * A) ^ 2 :=
    div_le_div_of_nonneg_left (mul_nonneg hB hA.le) (pow_pos (mul_pos hjpos hA) 2) hden2
  have hkey2 : B * A / ((j : ℝ) * A) ^ 2 = (B / A) * (1 / (j : ℝ) ^ 2) := by
    field_simp [hA.ne', hjne]
  have h1 := hfrac1.trans (hfrac2.trans (hfrac3.trans_eq hkey1))
  have h2 := hdelta1.trans (hdelta2.trans_eq hkey2)
  linarith

lemma summable_refQ_shift (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    Summable (fun j : ℕ => refQ A B h (j + 1)) := by
  have hsq : Summable (fun j : ℕ =>
      Real.sqrt (((j + 1 : ℕ) : ℝ)) / (((j + 1 : ℕ) : ℝ)) ^ 2) := by
    have h := (summable_nat_add_iff
      (f := fun n : ℕ => Real.sqrt (n : ℝ) / (n : ℝ) ^ 2) 1).mpr summable_sqrt_div_sq
    simpa using h
  have hinv : Summable (fun j : ℕ => 1 / (((j + 1 : ℕ) : ℝ)) ^ 2) := by
    have h := (summable_nat_add_iff
      (f := fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) 1).mpr summable_inv_sq_nat
    simpa using h
  have hmaj : Summable (fun j : ℕ =>
      (2 * B ^ 2 / A ^ 3 * Real.sqrt (1 + A / h)) *
          (Real.sqrt (((j + 1 : ℕ) : ℝ)) / (((j + 1 : ℕ) : ℝ)) ^ 2)
        + (B / A) * (1 / (((j + 1 : ℕ) : ℝ)) ^ 2)) :=
    (hsq.mul_left _).add (hinv.mul_left _)
  refine Summable.of_nonneg_of_le (fun j => ?_) (fun j => ?_) hmaj
  · exact refQ_nonneg A B h hA hB hh (j + 1)
  · exact refQ_le_majorant A B h hA hB hh (j + 1) (by omega)

lemma summable_refQ (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    Summable (fun j : ℕ => refQ A B h j) :=
  (summable_nat_add_iff 1).mp (summable_refQ_shift A B h hA hB hh)

lemma refE_succ_abs (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (j : ℕ) :
    |refE A B h (j + 1)| ≤
      |1 - B / (refSeq A B h j * refP A h j)| * |refE A B h j| + refQ A B h j := by
  rw [refE_succ A B h hA hB hh j]
  unfold refQ
  have hp := refP_pos A h hA hh j
  have hs := refSeq_pos A B h hA hB hh j
  have hL := refL_nonneg A B h hA hB hh j
  have hd := refDelta_nonneg A B h hA hB hh j
  have hdterm : 0 ≤ B * refL A B h j / (refSeq A B h j * refP A h j) :=
    div_nonneg (mul_nonneg hB hL) (mul_pos hs hp).le
  have htri : |(1 - B / (refSeq A B h j * refP A h j)) * refE A B h j
      - B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j| ≤
      |(1 - B / (refSeq A B h j * refP A h j)) * refE A B h j| +
        |-(B * refL A B h j / (refSeq A B h j * refP A h j)) + refDelta A B h j| := by
    have htri0 := abs_add_le ((1 - B / (refSeq A B h j * refP A h j)) * refE A B h j)
      (-(B * refL A B h j / (refSeq A B h j * refP A h j)) + refDelta A B h j)
    have heq : (1 - B / (refSeq A B h j * refP A h j)) * refE A B h j +
        (-(B * refL A B h j / (refSeq A B h j * refP A h j)) + refDelta A B h j) =
        (1 - B / (refSeq A B h j * refP A h j)) * refE A B h j
          - B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j := by ring
    rwa [heq] at htri0
  have hlast : |-(B * refL A B h j / (refSeq A B h j * refP A h j)) + refDelta A B h j| ≤
      B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j := by
    rw [show -(B * refL A B h j / (refSeq A B h j * refP A h j)) + refDelta A B h j =
        refDelta A B h j - B * refL A B h j / (refSeq A B h j * refP A h j) by ring]
    calc |refDelta A B h j - B * refL A B h j / (refSeq A B h j * refP A h j)|
        ≤ |refDelta A B h j| + |B * refL A B h j / (refSeq A B h j * refP A h j)| := abs_sub _ _
      _ = refDelta A B h j + B * refL A B h j / (refSeq A B h j * refP A h j) := by
          rw [abs_of_nonneg hd, abs_of_nonneg hdterm]
      _ = B * refL A B h j / (refSeq A B h j * refP A h j) + refDelta A B h j := by ring
  have hmul : |(1 - B / (refSeq A B h j * refP A h j)) * refE A B h j| =
      |1 - B / (refSeq A B h j * refP A h j)| * |refE A B h j| := abs_mul _ _
  linarith

theorem refE_bound (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    ∃ C1 : ℝ, 0 ≤ C1 ∧ ∀ N : ℕ, |refE A B h N| ≤ C1 := by
  obtain ⟨J, hJ⟩ := exists_nat_ge (2 * B / (h * A))
  let K : ℝ := 1 + B / h ^ 2
  have hK1 : 1 ≤ K := by
    have hdiv : 0 ≤ B / h ^ 2 := div_nonneg hB (sq_nonneg h)
    show 1 ≤ 1 + B / h ^ 2
    linarith
  have hKpos : 0 < K := lt_of_lt_of_le zero_lt_one hK1
  have hc_nonneg : ∀ j : ℕ, 0 ≤ B / (refSeq A B h j * refP A h j) := by
    intro j
    exact div_nonneg hB (mul_pos (refSeq_pos A B h hA hB hh j) (refP_pos A h hA hh j)).le
  have hc_le_K : ∀ j : ℕ, |1 - B / (refSeq A B h j * refP A h j)| ≤ K := by
    intro j
    set c : ℝ := B / (refSeq A B h j * refP A h j) with hcdef
    have hc0 : 0 ≤ c := hc_nonneg j
    have hp := refP_pos A h hA hh j
    have hs := refSeq_pos A B h hA hB hh j
    have hge := refSeq_ge_refP A B h hA hB hh j
    have hph : h ≤ refP A h j := refP_ge_h A h hA hh j
    have hsq : h ^ 2 ≤ refSeq A B h j * refP A h j := by
      have h1 : h * h ≤ refP A h j * refSeq A B h j :=
        mul_le_mul hph (le_trans hph hge) hh.le hp.le
      nlinarith [h1, hph, hh, hp]
    have hc_le : c ≤ B / h ^ 2 :=
      div_le_div_of_nonneg_left hB (pow_pos hh 2) hsq
    have habs : |1 - c| ≤ 1 + c := by
      rw [abs_le]
      constructor <;> linarith
    show |1 - c| ≤ K
    unfold K
    linarith
  have hc_le_half : ∀ j : ℕ, J ≤ j → |1 - B / (refSeq A B h j * refP A h j)| ≤ 1 := by
    intro j hj
    set c : ℝ := B / (refSeq A B h j * refP A h j) with hcdef
    have hc0 : 0 ≤ c := hc_nonneg j
    have hp := refP_pos A h hA hh j
    have hs := refSeq_pos A B h hA hB hh j
    have hge := refSeq_ge_refP A B h hA hB hh j
    have hph : h ≤ refP A h j := refP_ge_h A h hA hh j
    have hjJ : (J : ℝ) ≤ (j : ℝ) := by exact_mod_cast hj
    have hJA : 2 * B ≤ h * A * (J : ℝ) := by
      have hprod : 0 < h * A := mul_pos hh hA
      have hJmul := mul_le_mul_of_nonneg_left hJ hprod.le
      have hcancel : h * A * (2 * B / (h * A)) = 2 * B := by
        field_simp [hprod.ne']
      linarith
    have hlin : (j : ℝ) * A ≤ refP A h j := by
      unfold refP
      have := mul_nonneg (Nat.cast_nonneg j) hA.le
      linarith
    have h2B : 2 * B ≤ refSeq A B h j * refP A h j := by
      have hstep1 : h * A * (J : ℝ) ≤ h * A * (j : ℝ) :=
        mul_le_mul_of_nonneg_left hjJ (mul_pos hh hA).le
      have hstep2 : h * A * (j : ℝ) = h * ((j : ℝ) * A) := by ring
      have hstep3 : h * ((j : ℝ) * A) ≤ h * refP A h j :=
        mul_le_mul_of_nonneg_left hlin hh.le
      have hstep4 : h * refP A h j ≤ refP A h j * refP A h j := by
        have := mul_le_mul_of_nonneg_right hph hp.le
        nlinarith [this]
      have hstep5 : refP A h j * refP A h j ≤ refSeq A B h j * refP A h j :=
        mul_le_mul_of_nonneg_right hge hp.le
      linarith
    have hc_le : c ≤ 1 / 2 := by
      rw [div_le_iff₀ (mul_pos hs hp)]
      linarith
    have h1c : 0 ≤ 1 - c := by linarith
    rw [abs_of_nonneg h1c]
    linarith
  let S : ℕ → ℝ := fun m => ∑ j ∈ Finset.range m, refQ A B h j
  have hQ0 : ∀ j : ℕ, 0 ≤ refQ A B h j := refQ_nonneg A B h hA hB hh
  have hmain : ∀ m : ℕ, |refE A B h m| ≤ K ^ (min m J) * S m := by
    intro m
    induction m with
    | zero =>
        have h0 : refE A B h 0 = 0 := refE_zero A B h hh
        simp [S, h0]
    | succ m ih =>
        have hstep := refE_succ_abs A B h hA hB hh m
        have hSsucc : S (m + 1) = S m + refQ A B h m :=
          Finset.sum_range_succ (fun j => refQ A B h j) m
        have hS0 : 0 ≤ S m := Finset.sum_nonneg (fun j _ => hQ0 j)
        have hq0 : 0 ≤ refQ A B h m := hQ0 m
        by_cases hmJ : m < J
        · have hmin0 : min m J = m := by omega
          have hmin1 : min (m + 1) J = m + 1 := by omega
          have ha : |1 - B / (refSeq A B h m * refP A h m)| ≤ K := hc_le_K m
          have hpow1 : 1 ≤ K ^ (m + 1) := one_le_pow₀ hK1
          have hcalc : |refE A B h (m + 1)| ≤ K ^ (m + 1) * (S m + refQ A B h m) := by
            calc |refE A B h (m + 1)|
                ≤ |1 - B / (refSeq A B h m * refP A h m)| * |refE A B h m| +
                    refQ A B h m := hstep
              _ ≤ K * (K ^ m * S m) + refQ A B h m := by
                  have hh1 := mul_le_mul ha ih (abs_nonneg _) (le_of_lt hKpos)
                  rw [hmin0] at hh1
                  linarith
              _ = K ^ (m + 1) * S m + refQ A B h m := by
                  rw [pow_succ']; ring
              _ ≤ K ^ (m + 1) * S m + K ^ (m + 1) * refQ A B h m := by
                  have := mul_le_mul_of_nonneg_right hpow1 hq0
                  linarith
              _ = K ^ (m + 1) * (S m + refQ A B h m) := by ring
          rw [hmin1, hSsucc]
          exact hcalc
        · have hmJge : J ≤ m := by omega
          have hmin0 : min m J = J := by omega
          have hmin1 : min (m + 1) J = J := by omega
          have ha : |1 - B / (refSeq A B h m * refP A h m)| ≤ 1 := hc_le_half m hmJge
          have hpow1 : 1 ≤ K ^ J := one_le_pow₀ hK1
          have hcalc : |refE A B h (m + 1)| ≤ K ^ J * (S m + refQ A B h m) := by
            calc |refE A B h (m + 1)|
                ≤ |1 - B / (refSeq A B h m * refP A h m)| * |refE A B h m| +
                    refQ A B h m := hstep
              _ ≤ 1 * (K ^ J * S m) + refQ A B h m := by
                  have hh1 := mul_le_mul ha ih (abs_nonneg _) zero_le_one
                  rw [hmin0] at hh1
                  linarith
              _ = K ^ J * S m + refQ A B h m := by ring
              _ ≤ K ^ J * S m + K ^ J * refQ A B h m := by
                  have := mul_le_mul_of_nonneg_right hpow1 hq0
                  linarith
              _ = K ^ J * (S m + refQ A B h m) := by ring
          rw [hmin1, hSsucc]
          exact hcalc
  have hQsum := summable_refQ A B h hA hB hh
  let T : ℝ := ∑' j : ℕ, refQ A B h j
  have hT0 : 0 ≤ T := tsum_nonneg hQ0
  refine ⟨K ^ J * T, mul_nonneg (pow_nonneg (le_of_lt hKpos) J) hT0, ?_⟩
  intro N
  have hb := hmain N
  have hSN0 : 0 ≤ S N := Finset.sum_nonneg (fun j _ => hQ0 j)
  have hSNT : S N ≤ T := hQsum.sum_le_tsum (Finset.range N) (fun j _ => hQ0 j)
  have hpowle : K ^ (min N J) ≤ K ^ J := pow_le_pow_right₀ hK1 (min_le_right N J)
  have hpow0 : 0 ≤ K ^ (min N J) := pow_nonneg (le_of_lt hKpos) _
  calc |refE A B h N| ≤ K ^ (min N J) * S N := hb
    _ ≤ K ^ J * S N := mul_le_mul_of_nonneg_right hpowle hSN0
    _ ≤ K ^ J * T := mul_le_mul_of_nonneg_left hSNT (pow_nonneg (le_of_lt hKpos) J)

lemma error_point_le (P : TubeParams) {x r : ℝ} (hx : 0 < x)
    (hr0 : 0 ≤ r) (hr : r ≤ P.η * x ^ (-P.q)) :
    P.Cx * (x ^ (-P.p) + x ^ (-(2 : ℝ)) * r + x ^ (-(3 : ℝ)) * r ^ 2) ≤
      P.Cx * (x ^ (-P.p) + P.η * x ^ (-(P.q + 2)) +
        P.η ^ 2 * x ^ (-(2 * P.q + 3))) := by
  have hηpos := P.eta_pos
  have hq0 := P.hq0
  have ht2 : x ^ (-(2 : ℝ)) * r ≤ P.η * x ^ (-(P.q + 2)) := by
    have h0 : 0 ≤ x ^ (-(2 : ℝ)) := Real.rpow_nonneg hx.le (-2)
    calc x ^ (-(2 : ℝ)) * r ≤ x ^ (-(2 : ℝ)) * (P.η * x ^ (-P.q)) :=
          mul_le_mul_of_nonneg_left hr h0
      _ = P.η * (x ^ (-(2 : ℝ)) * x ^ (-P.q)) := by ring
      _ = P.η * x ^ (-(P.q + 2)) := by rw [rpow_neg_two_mul_rpow_neg x hx P.q]
  have hr_sq : r ^ 2 ≤ P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by
    calc r ^ 2 ≤ (P.η * x ^ (-P.q)) ^ 2 := pow_le_pow_left₀ hr0 hr 2
      _ = P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by ring
  have ht3 : x ^ (-(3 : ℝ)) * r ^ 2 ≤ P.η ^ 2 * x ^ (-(2 * P.q + 3)) := by
    have h0 : 0 ≤ x ^ (-(3 : ℝ)) := Real.rpow_nonneg hx.le (-3)
    calc x ^ (-(3 : ℝ)) * r ^ 2
        ≤ x ^ (-(3 : ℝ)) * (P.η ^ 2 * (x ^ (-P.q)) ^ 2) :=
          mul_le_mul_of_nonneg_left hr_sq h0
      _ = P.η ^ 2 * (x ^ (-(3 : ℝ)) * (x ^ (-P.q)) ^ 2) := by ring
      _ = P.η ^ 2 * x ^ (-(2 * P.q + 3)) := by
          rw [rpow_neg_sq x hx P.q]
          have h3 : x ^ (-(3 : ℝ)) * x ^ (-(2 * P.q)) = x ^ (-(2 * P.q + 3)) := by
            rw [← Real.rpow_add hx]
            congr 1
            ring
          rw [h3]
  apply mul_le_mul_of_nonneg_left _ P.hCx
  linarith

lemma tube_orbit_back_bound (P : TubeParams) (N : ℕ) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube : ∀ k ≤ N, Tube P (x k) (r k)) :
    ∀ m ≤ N, (m : ℝ) * (P.A / 2) ≤ x (N - m) := by
  intro m hm
  induction m with
  | zero =>
      have hXN : P.X ≤ x N := (htube N le_rfl).1
      have hpos : 0 < x N := lt_of_lt_of_le P.hX0 hXN
      simpa using le_of_lt hpos
  | succ m ih =>
      have hmN : m ≤ N := Nat.le_of_succ_le hm
      have hih := ih hmN
      have hjlt : N - (m + 1) < N := by omega
      have hjeq : N - (m + 1) + 1 = N - m := by omega
      have htub := htube (N - (m + 1)) (le_of_lt hjlt)
      obtain ⟨-, hhi, -, -⟩ :=
        one_step_bounds P htub (hstep (N - (m + 1))).1 (hstep (N - (m + 1))).2
      have hxstep : x (N - (m + 1) + 1) = x (N - m) := by rw [hjeq]
      have hcast : ((m + 1 : ℕ) : ℝ) * (P.A / 2) = (m : ℝ) * (P.A / 2) + P.A / 2 := by
        push_cast; ring
      rw [hcast]
      linarith

lemma tube_orbit_sum_rpow_le (P : TubeParams) (N : ℕ) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube : ∀ k ≤ N, Tube P (x k) (r k)) {s : ℝ} (hs : 0 < s) :
    ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-s) ≤
      (P.A / 2) ^ (-s) * ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-s) := by
  have hback := tube_orbit_back_bound P N x r hstep htube
  have hA2pos : 0 < P.A / 2 := by linarith [P.hA]
  have hrefl : ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-s)
      = ∑ m ∈ Finset.Ico 1 (N + 1), (x (N - m)) ^ (-s) := by
    have h := Finset.sum_Ico_reflect (f := fun m : ℕ => (x (N - m)) ^ (-s)) 0
      (m := N) (n := N) (by omega)
    have hleft : ∑ j ∈ Finset.Ico 0 N, (x (N - (N - j))) ^ (-s) =
        ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-s) := by
      apply Finset.sum_congr rfl
      intro j hj
      have hjN : j ≤ N := le_of_lt (Finset.mem_Ico.mp hj).2
      rw [Nat.sub_sub_self hjN]
    rw [hleft] at h
    simpa using h
  have hterm : ∀ m ∈ Finset.Ico 1 (N + 1),
      (x (N - m)) ^ (-s) ≤ (m : ℝ) ^ (-s) * (P.A / 2) ^ (-s) := by
    intro m hm
    have hm1 : 1 ≤ m := (Finset.mem_Ico.mp hm).1
    have hmN : m ≤ N := by have := (Finset.mem_Ico.mp hm).2; omega
    have hge : (m : ℝ) * (P.A / 2) ≤ x (N - m) := by
      have hbm := hback m hmN
      linarith
    have hmpos : 0 < (m : ℝ) := by
      exact_mod_cast (lt_of_lt_of_le zero_lt_one hm1)
    have hbasepos : 0 < (m : ℝ) * (P.A / 2) := mul_pos hmpos hA2pos
    have hle := Real.rpow_le_rpow_of_nonpos hbasepos hge (by linarith : -s ≤ 0)
    have hsplit : ((m : ℝ) * (P.A / 2)) ^ (-s) =
        (m : ℝ) ^ (-s) * (P.A / 2) ^ (-s) :=
      Real.mul_rpow (x := (m : ℝ)) (y := P.A / 2) (z := -s)
        (Nat.cast_nonneg m) hA2pos.le
    rwa [hsplit] at hle
  calc ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-s)
      = ∑ m ∈ Finset.Ico 1 (N + 1), (x (N - m)) ^ (-s) := hrefl
    _ ≤ ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-s) * (P.A / 2) ^ (-s) :=
        Finset.sum_le_sum hterm
    _ = (P.A / 2) ^ (-s) * ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-s) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro m _
        ring

lemma exists_partial_sum_rpow_neg_bound (s : ℝ) (hs : 2 ≤ s) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ N : ℕ,
      ∑ m ∈ Finset.Ico 1 (N + 1), (m : ℝ) ^ (-s) ≤ C := by
  have hsumm : Summable (fun m : ℕ => (m : ℝ) ^ (-s)) := by
    rw [Real.summable_nat_rpow]
    linarith
  refine ⟨∑' m : ℕ, (m : ℝ) ^ (-s),
    tsum_nonneg (fun m => Real.rpow_nonneg (Nat.cast_nonneg m) _), ?_⟩
  intro N
  exact hsumm.sum_le_tsum (Finset.Ico 1 (N + 1))
    (fun m _ => Real.rpow_nonneg (Nat.cast_nonneg m) _)

theorem refOrbit_loglog_bound (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    ∃ C1 : ℝ, 0 ≤ C1 ∧ ∀ N : ℕ,
      |refOrbitExact A B h N 0 -
        (h + (N : ℝ) * A + (B / A) * Real.log ((h + (N : ℝ) * A) / h))| ≤ C1 := by
  obtain ⟨C, hC0, hC⟩ := refE_bound A B h hA hB hh
  let E : ℝ := Real.exp (2 * B / (A * h) + B / h ^ 2) * (B / h)
  have hE0 : 0 ≤ E := by
    apply mul_nonneg (Real.exp_pos _).le
    exact div_nonneg hB hh.le
  refine ⟨C + E, by linarith, ?_⟩
  intro N
  have hclose0 := refSeqOrbit_close_to_exact A B h hA hB hh N
  have hseq : refSeqOrbit A B h N 0 = refSeq A B h N := by
    simp [refSeqOrbit]
  rw [hseq] at hclose0
  have h1 : |refOrbitExact A B h N 0 - refSeq A B h N| ≤ E := by
    rw [← abs_sub_comm]
    exact hclose0
  have h2 : |refSeq A B h N - refW A B h N| ≤ C := by
    simpa [refE] using hC N
  have hW : refW A B h N =
      h + (N : ℝ) * A + (B / A) * Real.log ((h + (N : ℝ) * A) / h) := rfl
  have htri : |refOrbitExact A B h N 0 -
      (h + (N : ℝ) * A + (B / A) * Real.log ((h + (N : ℝ) * A) / h))| ≤
      |refOrbitExact A B h N 0 - refSeq A B h N| +
        |refSeq A B h N - refW A B h N| := by
    rw [← hW]
    have htri0 := abs_add_le (refOrbitExact A B h N 0 - refSeq A B h N)
      (refSeq A B h N - refW A B h N)
    have heq : refOrbitExact A B h N 0 - refSeq A B h N +
        (refSeq A B h N - refW A B h N) = refOrbitExact A B h N 0 - refW A B h N := by ring
    rwa [heq] at htri0
  linarith

theorem twoLoopLogLogEstimate_proved : YM.W5B.TwoLoopLogLogEstimate := by
  intro A B h hA hB hh
  exact refOrbit_loglog_bound A B h hA hB hh

theorem twoLoopTunedWindow_proved : YM.W5B.TwoLoopTunedWindow := by
  intro P h hXh
  have hA := P.hA
  have hB : 0 ≤ P.B := P.hB.le
  have hh : 0 < h := lt_of_lt_of_le P.hX0 hXh
  obtain ⟨C1, hC10, hC1⟩ := refOrbit_loglog_bound P.A P.B h hA hB hh
  obtain ⟨Sp, hSp0, hSp⟩ := exists_partial_sum_rpow_neg_bound P.p (by linarith [P.hp])
  obtain ⟨Sq, hSq0, hSq⟩ := exists_partial_sum_rpow_neg_bound (P.q + 2) (by linarith [P.hq0])
  obtain ⟨S3, hS30, hS3⟩ :=
    exists_partial_sum_rpow_neg_bound (2 * P.q + 3) (by linarith [P.hq0])
  let E : ℝ := Real.exp (2 * P.B / (P.A * h) + P.B / h ^ 2)
  let M : ℝ := P.Cx * ((P.A / 2) ^ (-P.p) * Sp +
      P.η * ((P.A / 2) ^ (-(P.q + 2)) * Sq) +
      P.η ^ 2 * ((P.A / 2) ^ (-(2 * P.q + 3)) * S3))
  have hA2pos : 0 < P.A / 2 := by linarith [P.hA]
  have hM0 : 0 ≤ M := by
    have hη := P.eta_pos
    have h1 : 0 ≤ (P.A / 2) ^ (-P.p) := Real.rpow_nonneg hA2pos.le _
    have h2 : 0 ≤ (P.A / 2) ^ (-(P.q + 2)) := Real.rpow_nonneg hA2pos.le _
    have h3 : 0 ≤ (P.A / 2) ^ (-(2 * P.q + 3)) := Real.rpow_nonneg hA2pos.le _
    have h12 : 0 ≤ (P.A / 2) ^ (-P.p) * Sp := mul_nonneg h1 hSp0
    have h22 : 0 ≤ P.η * ((P.A / 2) ^ (-(P.q + 2)) * Sq) :=
      mul_nonneg hη.le (mul_nonneg h2 hSq0)
    have h32 : 0 ≤ P.η ^ 2 * ((P.A / 2) ^ (-(2 * P.q + 3)) * S3) :=
      mul_nonneg (sq_nonneg P.η) (mul_nonneg h3 hS30)
    exact mul_nonneg P.hCx (by linarith)
  have hE0 : 0 ≤ E := (Real.exp_pos _).le
  refine ⟨E * M + C1, add_nonneg (mul_nonneg hE0 hM0) hC10, ?_⟩
  intro N _hN x r hstep htube hxN
  choose e he hbound using fun k => (hstep k).1
  have hxpos : ∀ k ≤ N, 0 < x k := fun k hk => lt_of_lt_of_le P.hX0 (htube k hk).1
  have hrec : ∀ k < N, x (k + 1) = x k - P.A - P.B / x k + e k := fun k _ => he k
  have hcmp := comparison_with_refOrbitExact P.A P.B h hA hB hh N x e hrec hxN hxpos
    0 (Nat.zero_le N)
  rw [hxN, sub_self, abs_zero, zero_add] at hcmp
  have hsumE : ∑ j ∈ Finset.Ico 0 N, |e j| ≤ M := by
    have hterm : ∀ j ∈ Finset.Ico 0 N, |e j| ≤
        P.Cx * ((x j) ^ (-P.p) + P.η * (x j) ^ (-(P.q + 2)) +
          P.η ^ 2 * (x j) ^ (-(2 * P.q + 3))) := by
      intro j hj
      have hjN : j < N := (Finset.mem_Ico.mp hj).2
      have hxposj : 0 < x j := hxpos j (le_of_lt hjN)
      have htj : Tube P (x j) (r j) := htube j (le_of_lt hjN)
      exact (hbound j).trans (error_point_le P hxposj htj.2.1 htj.2.2)
    have hsum_le : ∑ j ∈ Finset.Ico 0 N, |e j| ≤
        P.Cx * (∑ j ∈ Finset.Ico 0 N, (x j) ^ (-P.p) +
          P.η * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(P.q + 2)) +
          P.η ^ 2 * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(2 * P.q + 3))) := by
      have hsum0 := Finset.sum_le_sum hterm
      have heq : ∑ j ∈ Finset.Ico 0 N,
            P.Cx * ((x j) ^ (-P.p) + P.η * (x j) ^ (-(P.q + 2)) +
              P.η ^ 2 * (x j) ^ (-(2 * P.q + 3))) =
          P.Cx * (∑ j ∈ Finset.Ico 0 N, (x j) ^ (-P.p) +
            P.η * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(P.q + 2)) +
            P.η ^ 2 * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(2 * P.q + 3))) := by
        simp only [mul_add, Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [heq] at hsum0
      exact hsum0
    have hsum_p := tube_orbit_sum_rpow_le P N x r hstep htube (s := P.p)
      (by linarith [P.hp])
    have hsum_q := tube_orbit_sum_rpow_le P N x r hstep htube (s := P.q + 2)
      (by linarith [P.hq0])
    have hsum_3 := tube_orbit_sum_rpow_le P N x r hstep htube (s := 2 * P.q + 3)
      (by linarith [P.hq0])
    have hAp : 0 ≤ (P.A / 2) ^ (-P.p) := Real.rpow_nonneg hA2pos.le _
    have hAq : 0 ≤ (P.A / 2) ^ (-(P.q + 2)) := Real.rpow_nonneg hA2pos.le _
    have hA3 : 0 ≤ (P.A / 2) ^ (-(2 * P.q + 3)) := Real.rpow_nonneg hA2pos.le _
    have hbp : ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-P.p) ≤ (P.A / 2) ^ (-P.p) * Sp :=
      hsum_p.trans (mul_le_mul_of_nonneg_left (hSp N) hAp)
    have hbq : ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(P.q + 2)) ≤
        (P.A / 2) ^ (-(P.q + 2)) * Sq :=
      hsum_q.trans (mul_le_mul_of_nonneg_left (hSq N) hAq)
    have hb3 : ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(2 * P.q + 3)) ≤
        (P.A / 2) ^ (-(2 * P.q + 3)) * S3 :=
      hsum_3.trans (mul_le_mul_of_nonneg_left (hS3 N) hA3)
    have hcomb : ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-P.p) +
          P.η * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(P.q + 2)) +
          P.η ^ 2 * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(2 * P.q + 3)) ≤
        (P.A / 2) ^ (-P.p) * Sp +
          P.η * ((P.A / 2) ^ (-(P.q + 2)) * Sq) +
          P.η ^ 2 * ((P.A / 2) ^ (-(2 * P.q + 3)) * S3) := by
      have hq' := mul_le_mul_of_nonneg_left hbq P.eta_pos.le
      have h3' := mul_le_mul_of_nonneg_left hb3 (sq_nonneg P.η)
      linarith
    calc ∑ j ∈ Finset.Ico 0 N, |e j|
        ≤ P.Cx * (∑ j ∈ Finset.Ico 0 N, (x j) ^ (-P.p) +
            P.η * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(P.q + 2)) +
            P.η ^ 2 * ∑ j ∈ Finset.Ico 0 N, (x j) ^ (-(2 * P.q + 3))) := hsum_le
      _ ≤ M := mul_le_mul_of_nonneg_left hcomb P.hCx
  have hxbound : |x 0 - refOrbitExact P.A P.B h N 0| ≤ E * M := by
    have h1 : |x 0 - refOrbitExact P.A P.B h N 0| ≤
        E * ∑ j ∈ Finset.Ico 0 N, |e j| := by
      simpa [E] using hcmp
    calc |x 0 - refOrbitExact P.A P.B h N 0|
        ≤ E * ∑ j ∈ Finset.Ico 0 N, |e j| := h1
      _ ≤ E * M := mul_le_mul_of_nonneg_left hsumE hE0
  have h2 : |refOrbitExact P.A P.B h N 0 -
      (h + (N : ℝ) * P.A + (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h))| ≤ C1 :=
    hC1 N
  have htri : |x 0 - (h + (N : ℝ) * P.A +
        (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h))| ≤
      |x 0 - refOrbitExact P.A P.B h N 0| +
        |refOrbitExact P.A P.B h N 0 -
          (h + (N : ℝ) * P.A + (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h))| := by
    have htri0 := abs_add_le (x 0 - refOrbitExact P.A P.B h N 0)
      (refOrbitExact P.A P.B h N 0 -
        (h + (N : ℝ) * P.A + (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h)))
    have heq : x 0 - refOrbitExact P.A P.B h N 0 +
        (refOrbitExact P.A P.B h N 0 -
          (h + (N : ℝ) * P.A + (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h))) =
        x 0 - (h + (N : ℝ) * P.A +
          (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h)) := by ring
    rwa [heq] at htri0
  linarith

end
end YM.W6A
