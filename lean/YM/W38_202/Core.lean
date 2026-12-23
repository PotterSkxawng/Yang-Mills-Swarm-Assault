import YM.W37_377.Core

/-!
# YM.W38_202.Core - sharp SDPI Gram closure and /4 optimizer (rational core)

Additions on top of the campaign's rational Gram core and report-377 Core.
Imports only `YM.W37_377.Core` (transitively `Init`); no Mathlib, no `sorry`,
no `axiom`, no `native_decide`.

Scope: exact rational algebra for the scalar 2x2 block reduction of the sharp
cross/leakage bound delta^2 <= alpha*beta*kappa (report-175/166/167) and the
optimized margin-scale algebra K1* = n0(1-a)^2/(4(1+a)).  The measure-side
all-f inputs (M1)-(M4) remain OPEN for actual 4D SU(2) Wilson.
-/

namespace YM.W38_202

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- Sharp conditional Gram closure constant
`C_B^*(n) = (1 + K0/n)(1 + r K1/(n-K1))` with `r = u/m`. -/
def sharpCB (K0 K1 n r : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n - K1))

/-- Sharp closure at margin scale `r = u/m`. -/
def sharpCBum (K0 K1 n u m : Rat) : Rat := sharpCB K0 K1 n (u / m)

/-- First-order constant `Kinf = K0 + r K1`. -/
def Kinf (K0 K1 r : Rat) : Rat := K0 + r * K1

/-- Exact transformed form of the sharp constant. -/
theorem sharpCB_eq_form (K0 K1 n r : Rat) (hn : n ≠ 0) (hKn : n - K1 ≠ 0) :
    sharpCB K0 K1 n r =
      (1 + K0 / n) * (1 + (r - 1) * K1 / n) / (1 - K1 / n) := by
  unfold sharpCB
  have hden : 1 - K1 / n ≠ 0 := by
    intro h0
    apply hKn
    simp only [Rat.div_def] at h0
    grind
  simp only [Rat.div_def] at hn hKn hden ⊢
  grind

/-- Exact first-order identity
`n(C_B^* - 1) = Kinf + r(K0+K1)K1/(n-K1)`. -/
theorem sharpCB_first_order (K0 K1 n r : Rat) (hn : n ≠ 0) (hKn : n - K1 ≠ 0) :
    n * (sharpCB K0 K1 n r - 1) =
      (K0 + r * K1) + r * (K0 + K1) * K1 / (n - K1) := by
  unfold sharpCB
  simp only [Rat.div_def] at hn hKn ⊢
  grind

/-- Positivity of the sharp constant under `n > K1 >= 0`, `K0 >= 0`, `r >= 0`. -/
theorem sharpCB_pos {K0 K1 n r : Rat}
    (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) (hKn : K1 < n) :
    0 < sharpCB K0 K1 n r := by
  unfold sharpCB
  have h1 : 0 < 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have h2 : 0 < 1 + r * K1 / (n - K1) := by
    have hnum : 0 ≤ r * K1 := Rat.mul_nonneg hr hK1
    have hden : 0 < n - K1 := by grind
    have h := rat_div_nonneg hnum hden
    grind
  exact Rat.mul_pos h1 h2

/-- **Sharp Gram step** (scalar 2x2 rational block form of report-175 Sections 1-2):
if `alpha <= u-m`, `beta0 <= 1+K0/n`, `kappa <= K1/n`, with `m,n > 0`,
`K0,K1 >= 0` and `n > K1`, then `gramCB(u) <= sharpCB` and `gramPSD` holds at
`C_B^*`.  No `beta <= 2`, `n >= 4`, or `K0+2K1 <= n` condition is needed. -/
theorem sharp_gram_step {B : Block2} {Bc u m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hKn : K1 < n) (hα : B.alpha ≤ u - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramCB Bc u ≤ sharpCB K0 K1 n (u / m) ∧
      B.gramPSD Bc u (sharpCB K0 K1 n (u / m)) := by
  have hApos : 0 < B.A := B.A_pos_of hD hS
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hκ0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκ1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have h1κ : 0 < 1 - B.kappa := by grind
  have hβnonneg : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
  have hu_pos : 0 < u := by grind
  have hα_lt_u : B.alpha < u := by grind
  have hdenα : 0 < u - B.alpha := by grind
  have hKn_pos : 0 < n - K1 := by grind
  have hr0 : 0 ≤ u / m := rat_div_nonneg (Rat.le_of_lt hu_pos) hm
  have hfrac_sub : (u / m - 1) - B.alpha / (u - B.alpha) =
      u * (u - m - B.alpha) / (m * (u - B.alpha)) := by
    have hmne : m ≠ 0 := Rat.ne_of_gt hm
    have hdene : u - B.alpha ≠ 0 := Rat.ne_of_gt hdenα
    simp only [Rat.div_def] at hmne hdene ⊢
    grind
  have hfrac_nonneg : 0 ≤ u * (u - m - B.alpha) / (m * (u - B.alpha)) :=
    rat_div_nonneg
      (Rat.mul_nonneg (Rat.le_of_lt hu_pos) (by grind))
      (Rat.mul_pos hm hdenα)
  have hfrac : B.alpha / (u - B.alpha) ≤ u / m - 1 := by
    rw [Rat.le_iff_sub_nonneg, hfrac_sub]
    exact hfrac_nonneg
  have hδbound : B.deltaSq Bc / (u - B.alpha) ≤
      B.beta Bc * B.kappa * (u / m - 1) := by
    rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
    have hEq : (B.alpha * B.beta Bc * B.kappa) / (u - B.alpha) =
        (B.beta Bc * B.kappa) * (B.alpha / (u - B.alpha)) := by
      have hdene : u - B.alpha ≠ 0 := Rat.ne_of_gt hdenα
      simp only [Rat.div_def] at hdene ⊢
      grind
    rw [hEq]
    exact Rat.mul_le_mul_of_nonneg_left hfrac (Rat.mul_nonneg hβnonneg hκ0)
  have hgram1 : B.gramCB Bc u ≤
      B.beta Bc * (1 + B.kappa * (u / m - 1)) := by
    unfold Block2.gramCB
    have hadd : B.beta Bc + B.deltaSq Bc / (u - B.alpha) ≤
        B.beta Bc + B.beta Bc * B.kappa * (u / m - 1) := by grind
    have hEq : B.beta Bc + B.beta Bc * B.kappa * (u / m - 1) =
        B.beta Bc * (1 + B.kappa * (u / m - 1)) := by grind
    rwa [hEq] at hadd
  have hbeta_le : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [B.beta_eq hD hS Bc]
    exact rat_div_le_div_right hβ0 h1κ
  have hrm1 : 0 ≤ u / m - 1 := by
    have h1 : 1 ≤ u / m := by
      rw [rat_le_div_iff hm]
      grind
    grind
  have h1kκ_nonneg : 0 ≤ 1 + B.kappa * (u / m - 1) := by
    have hmul : 0 ≤ B.kappa * (u / m - 1) := Rat.mul_nonneg hκ0 hrm1
    grind
  have hgram2 : B.beta Bc * (1 + B.kappa * (u / m - 1)) ≤
      (1 + K0 / n) * (1 + (u / m) * (B.kappa / (1 - B.kappa))) := by
    have hstep := Rat.mul_le_mul_of_nonneg_right hbeta_le h1kκ_nonneg
    have hEq : ((1 + K0 / n) / (1 - B.kappa)) * (1 + B.kappa * (u / m - 1)) =
        (1 + K0 / n) * (1 + (u / m) * (B.kappa / (1 - B.kappa))) := by
      have hne : 1 - B.kappa ≠ 0 := Rat.ne_of_gt h1κ
      simp only [Rat.div_def] at hne ⊢
      grind
    rwa [hEq] at hstep
  have hnκ : n * B.kappa ≤ K1 := by
    have h := Rat.mul_le_mul_of_nonneg_left hκ (Rat.le_of_lt hn)
    have hEq : n * (K1 / n) = K1 := by
      simp only [Rat.div_def]
      have hnne : n ≠ 0 := Rat.ne_of_gt hn
      grind
    rwa [hEq] at h
  have hkratio_sub : K1 / (n - K1) - B.kappa / (1 - B.kappa) =
      (K1 - n * B.kappa) / ((n - K1) * (1 - B.kappa)) := by
    have hne1 : n - K1 ≠ 0 := Rat.ne_of_gt hKn_pos
    have hne2 : 1 - B.kappa ≠ 0 := Rat.ne_of_gt h1κ
    simp only [Rat.div_def] at hne1 hne2 ⊢
    grind
  have hkratio : B.kappa / (1 - B.kappa) ≤ K1 / (n - K1) := by
    rw [Rat.le_iff_sub_nonneg, hkratio_sub]
    exact rat_div_nonneg (by grind) (Rat.mul_pos hKn_pos h1κ)
  have hfactor_le : (u / m) * (B.kappa / (1 - B.kappa)) ≤
      (u / m) * (K1 / (n - K1)) :=
    Rat.mul_le_mul_of_nonneg_left hkratio hr0
  have hK0nonneg : 0 ≤ 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have hgram3 : (1 + K0 / n) * (1 + (u / m) * (B.kappa / (1 - B.kappa))) ≤
      sharpCB K0 K1 n (u / m) := by
    have hleft : 1 + (u / m) * (B.kappa / (1 - B.kappa)) ≤
        1 + (u / m) * (K1 / (n - K1)) := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left hleft hK0nonneg
    have hEq : (1 + K0 / n) * (1 + (u / m) * (K1 / (n - K1))) =
        sharpCB K0 K1 n (u / m) := by
      unfold sharpCB
      have hne : n - K1 ≠ 0 := Rat.ne_of_gt hKn_pos
      simp only [Rat.div_def] at hne ⊢
      grind
    rwa [hEq] at hmul
  have hCB : B.gramCB Bc u ≤ sharpCB K0 K1 n (u / m) :=
    Rat.le_trans hgram1 (Rat.le_trans hgram2 hgram3)
  have hCBpos : 0 < sharpCB K0 K1 n (u / m) :=
    sharpCB_pos hn hK0 hK1 hr0 hKn
  have hPSD : B.gramPSD Bc u (sharpCB K0 K1 n (u / m)) := by
    rw [B.gramPSD_iff_gramCB hD hS hBc hα_lt_u hCBpos]
    exact hCB
  exact ⟨hCB, hPSD⟩

end YM.W38_202
