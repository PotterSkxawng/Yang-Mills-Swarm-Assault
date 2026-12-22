import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W7A.Exchange
import YM.W20B.Defs
import YM.W20B.MAC

/-!
# W23B.Phi - the universal MAC(2) defect profile and the linear 512x bound

For an arbitrary positive symmetric torus system (`YM.W7A.PSTS`), side `S ≥ 3`,
and `x ≥ 0` with `X_{(2S)^3}(S) ≤ x`, we prove two forms of universal MAC(2):

* the logarithmic/quadratic profile bound
  `D(2S) ≤ Φ(x) := 2 ∑ᵢ 2^{3-i} log (1 + (exp(2^{3+i} x) - 1)^2)`;
* the linear bound `D(2S) ≤ 512 x` (in fact `D(2S) ≤ 512 X_{(2S)^3}(S)`).

As corollaries, for `x ≤ 1/8192`, `Φ(x) ≤ 61440 x^2`, hence `D(2S) < 2/137`
whenever `X_{(2S)^3}(S) ≤ x ≤ 1/8192`; in particular `(B°)` at `S` gives
`D(2S) < 2/137` for every PSTS.

The definitions `sideTorus`, `bracket`, `smithDefect`, and `dirWeight` are
reused from `YM.W20B.Defs` / `YM.W4B`, and `mac_bracket_bound` from
`YM.W20B.MAC`. No axioms, no `sorry`.
-/

namespace YM.W23B

open scoped BigOperators
open YM.W7A
open YM.W7A.PSTS
open YM.W4B
open YM.W20B

/-- The universal MAC(2) defect profile
`Φ(x) = 2 ∑_{i=0}^3 2^{3-i} log (1 + (exp(2^{3+i} x) - 1)^2)`. -/
noncomputable def Phi (x : ℝ) : ℝ :=
  2 * ∑ i : Fin 4, dirWeight i *
    Real.log (1 + (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2)

lemma Phi_nonneg {x : ℝ} (hx : 0 ≤ x) : 0 ≤ Phi x := by
  unfold Phi
  apply mul_nonneg (by norm_num)
  apply Finset.sum_nonneg
  intro i _
  apply mul_nonneg (dirWeight_nonneg i)
  apply Real.log_nonneg
  have hx' : 0 ≤ (2 : ℝ) ^ (3 + (i : ℕ)) * x :=
    mul_nonneg (by positivity) hx
  have hexp : 1 ≤ Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) := Real.one_le_exp hx'
  have hsq : 0 ≤ (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2 := sq_nonneg _
  linarith

/-- **Universal MAC(2), profile form**: if `X_{(2S)^3}(S) ≤ x`, then
`D(2S) ≤ Φ(x)`. -/
theorem smithDefect_le_Phi (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) {x : ℝ}
    (hx0 : 0 ≤ x) (hX : Xc Z S ≤ x) :
    smithDefect Z (2 * S) ≤ Phi x := by
  unfold smithDefect Phi
  have hterm : ∀ i : Fin 4,
      dirWeight i * bracket Z (2 * S) i ≤
        dirWeight i *
          (2 * Real.log (1 +
            (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2)) := by
    intro i
    exact mul_le_mul_of_nonneg_left (mac_bracket_bound Z hS i hx0 hX)
      (dirWeight_nonneg i)
  calc ∑ i : Fin 4, dirWeight i * bracket Z (2 * S) i
      ≤ ∑ i : Fin 4, dirWeight i *
          (2 * Real.log (1 +
            (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2)) :=
        Finset.sum_le_sum (fun i _ => hterm i)
    _ = 2 * ∑ i : Fin 4, dirWeight i *
          Real.log (1 +
            (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        ring

/-- Volume ratio `V(s_i(2S)) / S^3 = 2^{3+i}` for `S > 0`. -/
lemma vol3_sideTorus_double_div {S : ℕ} (hS : 0 < S) (i : Fin 4) :
    vol3 (sideTorus (2 * S) i) / (S : ℝ) ^ 3 =
      (2 : ℝ) ^ (3 + (i : ℕ)) := by
  rw [sideTorus_vol_double S i]
  have hSpos : (0 : ℝ) < (S : ℝ) := by exact_mod_cast hS
  have hSne : ((S : ℝ) ^ 3) ≠ 0 := pow_ne_zero 3 (ne_of_gt hSpos)
  field_simp

/-- **Universal MAC(2), linear form against the actual pressure**:
`D(2S) ≤ 512 X_{(2S)^3}(S)`. -/
theorem smithDefect_le_512_mul_Xc (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) :
    smithDefect Z (2 * S) ≤ 512 * Xc Z S := by
  have hS0 : 0 < S := by omega
  have hterm : ∀ i : Fin 4,
      dirWeight i * bracket Z (2 * S) i ≤
        dirWeight i * (2 * ((2 : ℝ) ^ (3 + (i : ℕ)) * Xc Z S)) := by
    intro i
    apply mul_le_mul_of_nonneg_left _ (dirWeight_nonneg i)
    let t : Spatial := sideTorus (2 * S) i
    have ht3 : ∀ j : Fin 3, 3 ≤ t j := sideTorus_entries (by omega : 3 ≤ 2 * S) i
    have ht_ge : ∀ j : Fin 3, 2 * S ≤ t j := fun j =>
      two_mul_le_sideTorus_double S i j
    have hbox := box_bound_cube Z hS ht_ge
    have hvol : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (S : ℝ) ^ 3 =
        (2 : ℝ) ^ (3 + (i : ℕ)) := by
      simpa [t, vol3] using vol3_sideTorus_double_div hS0 i
    have hlog : X Z t S ≤ (2 : ℝ) ^ (3 + (i : ℕ)) * Xc Z S := by
      unfold X
      rw [hvol] at hbox
      exact hbox
    have hX2S_le : X Z t (2 * S) ≤ X Z t S := by
      unfold X
      apply Real.log_le_log (ZS_pos Z t (by omega : 2 ≤ 2 * S))
      exact ZS_antitone_time Z t (by omega : 2 ≤ S) (by omega : S ≤ 2 * S)
    have hX4_nonneg : 0 ≤ X Z t (2 * (2 * S)) :=
      X_nonneg Z t (by omega : 3 ≤ 2 * (2 * S))
    have hpur := purity_eq_X Z t ht3 (by omega : 3 ≤ 2 * S)
    unfold bracket
    rw [hpur]
    have h1 : 2 * X Z t (2 * S) ≤
        2 * ((2 : ℝ) ^ (3 + (i : ℕ)) * Xc Z S) := by
      have h := mul_le_mul_of_nonneg_left (le_trans hX2S_le hlog)
        (by norm_num : (0 : ℝ) ≤ 2)
      simpa [mul_assoc] using h
    linarith
  calc smithDefect Z (2 * S)
      = ∑ i : Fin 4, dirWeight i * bracket Z (2 * S) i := rfl
    _ ≤ ∑ i : Fin 4,
          dirWeight i * (2 * ((2 : ℝ) ^ (3 + (i : ℕ)) * Xc Z S)) :=
        Finset.sum_le_sum (fun i _ => hterm i)
    _ = 512 * Xc Z S := by
        rw [Fin.sum_univ_four]
        simp [dirWeight]
        ring

/-- **Universal MAC(2), linear `512 x` form**: if `X_{(2S)^3}(S) ≤ x`, then
`D(2S) ≤ 512 x`. -/
theorem smithDefect_le_512 (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) {x : ℝ}
    (hX : Xc Z S ≤ x) :
    smithDefect Z (2 * S) ≤ 512 * x := by
  calc smithDefect Z (2 * S) ≤ 512 * Xc Z S :=
        smithDefect_le_512_mul_Xc Z hS
    _ ≤ 512 * x := mul_le_mul_of_nonneg_left hX (by norm_num)

/-- Elementary bound `e^y - 1 ≤ 2y` for `0 ≤ y ≤ 1`. -/
lemma exp_sub_one_le_two_mul {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1) :
    Real.exp y - 1 ≤ 2 * y := by
  have habs : |y| ≤ 1 := by rwa [abs_of_nonneg hy0]
  have h := Real.abs_exp_sub_one_le habs
  have hnonneg : 0 ≤ Real.exp y - 1 := by
    have := Real.one_le_exp hy0
    linarith
  rw [abs_of_nonneg hy0, abs_of_nonneg hnonneg] at h
  exact h

/-- For `0 ≤ x ≤ 1/8192`, `Φ(x) ≤ 61440 x^2`. -/
theorem Phi_le_61440_mul_sq {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 8192) :
    Phi x ≤ 61440 * x ^ 2 := by
  unfold Phi
  have hterm : ∀ i : Fin 4,
      dirWeight i * Real.log (1 +
          (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2) ≤
        dirWeight i * (4 * ((2 : ℝ) ^ (3 + (i : ℕ)) * x) ^ 2) := by
    intro i
    apply mul_le_mul_of_nonneg_left _ (dirWeight_nonneg i)
    let y : ℝ := (2 : ℝ) ^ (3 + (i : ℕ)) * x
    have hy0 : 0 ≤ y :=
      mul_nonneg (by positivity) hx0
    have hy1 : y ≤ 1 := by
      have hpow : (2 : ℝ) ^ (3 + (i : ℕ)) ≤ 64 := by
        fin_cases i <;> norm_num
      have h1 : y ≤ 64 * x := by
        dsimp [y]
        exact mul_le_mul_of_nonneg_right hpow hx0
      have h2 : 64 * x ≤ 64 * (1 / 8192) :=
        mul_le_mul_of_nonneg_left hx1 (by norm_num)
      have h3 : (64 : ℝ) * (1 / 8192) ≤ 1 := by norm_num
      linarith
    have hexp := exp_sub_one_le_two_mul hy0 hy1
    have hexp0 : 0 ≤ Real.exp y - 1 := by
      have := Real.one_le_exp hy0
      linarith
    have hsq : (Real.exp y - 1) ^ 2 ≤ (2 * y) ^ 2 :=
      pow_le_pow_left₀ hexp0 hexp 2
    have hlog : Real.log (1 + (Real.exp y - 1) ^ 2) ≤ (Real.exp y - 1) ^ 2 := by
      have hpos : (0 : ℝ) < 1 + (Real.exp y - 1) ^ 2 := by positivity
      have h := Real.log_le_sub_one_of_pos hpos
      linarith
    have h2y : (2 * y) ^ 2 = 4 * y ^ 2 := by ring
    have hmain : Real.log (1 + (Real.exp y - 1) ^ 2) ≤ 4 * y ^ 2 := by
      nlinarith [hlog, hsq, h2y]
    dsimp [y] at hmain ⊢
    exact hmain
  calc 2 * ∑ i : Fin 4, dirWeight i *
        Real.log (1 + (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2)
      ≤ 2 * ∑ i : Fin 4,
          dirWeight i * (4 * ((2 : ℝ) ^ (3 + (i : ℕ)) * x) ^ 2) := by
        apply mul_le_mul_of_nonneg_left (Finset.sum_le_sum (fun i _ => hterm i))
          (by norm_num)
    _ = 61440 * x ^ 2 := by
        rw [Fin.sum_univ_four]
        simp [dirWeight]
        ring

lemma Phi_one_div_8192_lt : Phi (1 / 8192) < 2 / 137 := by
  have hle := Phi_le_61440_mul_sq (by norm_num) (le_rfl)
  have hnum : (61440 : ℝ) * (1 / 8192) ^ 2 < 2 / 137 := by norm_num
  linarith

/-- At `x ≤ 1/8192`, universal MAC(2) yields `D(2S) < 2/137`. -/
theorem smithDefect_lt_of_Xc_le (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 8192) (hX : Xc Z S ≤ x) :
    smithDefect Z (2 * S) < 2 / 137 := by
  have hPhi := smithDefect_le_Phi Z hS hx0 hX
  have hbound := Phi_le_61440_mul_sq hx0 hx1
  have hx2 : x ^ 2 ≤ (1 / 8192 : ℝ) ^ 2 := pow_le_pow_left₀ hx0 hx1 2
  have h2 : 61440 * x ^ 2 ≤ 61440 * (1 / 8192 : ℝ) ^ 2 :=
    mul_le_mul_of_nonneg_left hx2 (by norm_num)
  have hnum : (61440 : ℝ) * (1 / 8192) ^ 2 < 2 / 137 := by norm_num
  linarith

/-- `(B°)` at `S` implies the Smith defect bound at the doubled side `2S`. -/
theorem smithDefect_lt_of_BPrimeAt (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    (hB : Z.BPrimAt S) :
    smithDefect Z (2 * S) < 2 / 137 :=
  smithDefect_lt_of_Xc_le Z hS (by norm_num) (by norm_num) hB

end YM.W23B
