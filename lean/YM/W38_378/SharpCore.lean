import YM.W37_377.Core

/-!
# YM.W38_378.SharpCore - sharp R9 Gram closure and corrected `/4` threshold

Formalizes the algebraic core of report-175 (R9 optimized Gram margin) on the
public rational Gram core `YM.W37_377.Core` / `YM.report`.  It corrects the
superseded `/16` threshold and lossy closure constants still exposed by
`YM.W37_377.Core` (`K1star`, `optK`, `optDerivNum`):
report-175 proved the sharp `/4` threshold and the sharp closure `sharpCB`
(valid for `n > K1` only, with first-order constant `K_inf = K0 + r K1`).

All statements are exact `Rat` algebra; imports only `Init` transitively;
no Mathlib, no `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W38_378

open YM.W32D
open YM.W32D.Block2

/-- Sharp conditional Gram constant (report-175 eq. (2.2)):
`(1 + K0/n) * (1 + r*K1/(n-K1))`, where `r = u/m`. -/
def sharpCB (K0 K1 r n : Rat) : Rat :=
  (1 + K0 / n) * (1 + (r * K1) / (n - K1))

/-- First-order sharp leakage constant `K_inf = K0 + r K1` (report-175 eq. (2.3)). -/
def sharpKinf (K0 K1 r : Rat) : Rat := K0 + r * K1

/-- Old linear Gram constant from `YM.W37_377`/report-286,
`1 + (K0 + 2K1 + 4r K1)/n`. -/
def oldLeanCB (K0 K1 r n : Rat) : Rat :=
  1 + (K0 + (2 + 4 * r) * K1) / n

/-- Exact finite-`n` tail identity (report-175 eq. (2.3)). -/
theorem sharp_tail_identity {K0 K1 r n : Rat} (hn0 : 0 < n) (hK : K1 < n) :
    n * (sharpCB K0 K1 r n - 1) =
      sharpKinf K0 K1 r + r * (K0 + K1) * K1 / (n - K1) := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn0
  have hdne : n - K1 ≠ 0 := by grind
  unfold sharpCB sharpKinf
  simp only [Rat.div_def]
  grind

/-- `sharpCB ≥ 1` for nonnegative `K0,K1`, `r ≥ 1`, `n > K1 > 0`. -/
theorem sharpCB_ge_one {K0 K1 r n : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hr : 1 ≤ r) (hn0 : 0 < n) (hK : K1 < n) : 1 ≤ sharpCB K0 K1 r n := by
  have hden : 0 < n - K1 := by grind
  have hx : 0 ≤ K0 / n := rat_div_nonneg hK0 hn0
  have hr0 : 0 ≤ r := by grind
  have hy : 0 ≤ (r * K1) / (n - K1) :=
    rat_div_nonneg (Rat.mul_nonneg hr0 hK1) hden
  have h2 : 1 ≤ 1 + (r * K1) / (n - K1) := by grind
  have h1 : 0 ≤ 1 + K0 / n := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left h2 h1
  have h1le : 1 ≤ 1 + K0 / n := by grind
  unfold sharpCB
  rw [Rat.mul_one] at hm
  exact Rat.le_trans h1le hm

theorem sharpCB_pos {K0 K1 r n : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hr : 1 ≤ r) (hn0 : 0 < n) (hK : K1 < n) : 0 < sharpCB K0 K1 r n := by
  have hden : 0 < n - K1 := by grind
  have hx : 0 ≤ K0 / n := rat_div_nonneg hK0 hn0
  have hr0 : 0 ≤ r := by grind
  have hy : 0 ≤ (r * K1) / (n - K1) :=
    rat_div_nonneg (Rat.mul_nonneg hr0 hK1) hden
  have h1 : 0 < 1 + K0 / n := by grind
  have h2 : 0 < 1 + (r * K1) / (n - K1) := by grind
  unfold sharpCB
  exact Rat.mul_pos h1 h2

/-- `sharpCB` is no larger than the old linear Lean closure whenever
`n ≥ K0 + 2 K1`, `K0,K1 ≥ 0`, `r ≥ 1`, `n > K1 > 0`. -/
theorem sharpCB_le_oldLeanCB {K0 K1 r n : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 1 ≤ r)
    (hn0 : 0 < n) (hnK : K1 < n) (hn : K0 + 2 * K1 ≤ n) :
    sharpCB K0 K1 r n ≤ oldLeanCB K0 K1 r n := by
  have hden : 0 < n - K1 := by grind
  have hnn : 0 < n * (n - K1) := Rat.mul_pos hn0 hden
  have hdiff : oldLeanCB K0 K1 r n - sharpCB K0 K1 r n =
      K1 * ((2 + 3 * r) * n - r * K0 - (2 + 4 * r) * K1) / (n * (n - K1)) := by
    unfold sharpCB oldLeanCB
    simp only [Rat.div_def]
    grind
  have hbracket : 0 ≤ (2 + 3 * r) * n - r * K0 - (2 + 4 * r) * K1 := by
    have hr0 : 0 ≤ r := by grind
    have hle1 : (2 + 3 * r) * (K0 + 2 * K1) ≤ (2 + 3 * r) * n :=
      Rat.mul_le_mul_of_nonneg_left hn (by grind)
    have hEq : (2 + 3 * r) * (K0 + 2 * K1) - r * K0 - (2 + 4 * r) * K1 =
        2 * (1 + r) * K0 + (2 + 2 * r) * K1 := by grind
    have hnon1 : 0 ≤ 2 * (1 + r) * K0 :=
      Rat.mul_nonneg (by grind) hK0
    have hnon2 : 0 ≤ (2 + 2 * r) * K1 :=
      Rat.mul_nonneg (by grind) hK1
    have hsum : 0 ≤ 2 * (1 + r) * K0 + (2 + 2 * r) * K1 :=
      Rat.add_nonneg hnon1 hnon2
    grind
  have hnum : 0 ≤ K1 * ((2 + 3 * r) * n - r * K0 - (2 + 4 * r) * K1) :=
    Rat.mul_nonneg hK1 hbracket
  have hquot : 0 ≤ K1 * ((2 + 3 * r) * n - r * K0 - (2 + 4 * r) * K1) /
      (n * (n - K1)) := rat_div_nonneg hnum hnn
  rw [Rat.le_iff_sub_nonneg, hdiff]
  exact hquot

/-- Ratio monotonicity lemma: `κ ≤ K1/n < 1` implies
`κ/(1-κ) ≤ K1/(n-K1)`. -/
theorem kappa_ratio_le {κ K1 n : Rat}
    (hκ0 : 0 ≤ κ) (hκlt : κ < 1) (hK1 : 0 ≤ K1) (hn0 : 0 < n)
    (hKn : K1 < n) (hκ : κ ≤ K1 / n) :
    κ / (1 - κ) ≤ K1 / (n - K1) := by
  have h1κ : 0 < 1 - κ := by grind
  have hnK : 0 < n - K1 := by grind
  have hK1n_nonneg : 0 ≤ K1 / n := rat_div_nonneg hK1 hn0
  have hdenK : 0 < 1 - K1 / n := by
    have heq : 1 - K1 / n = (n - K1) / n := by
      simp only [Rat.div_def]; grind
    rw [heq]
    exact rat_div_pos hnK hn0
  have hstep1 : κ / (1 - κ) ≤ (K1 / n) / (1 - κ) :=
    rat_div_le_div_right hκ h1κ
  have hdenle : 1 - K1 / n ≤ 1 - κ := by grind
  have hstep2 : (K1 / n) / (1 - κ) ≤ (K1 / n) / (1 - K1 / n) :=
    rat_div_le_div_left hK1n_nonneg hdenK hdenle
  have heq : (K1 / n) / (1 - K1 / n) = K1 / (n - K1) := by
    have hnne : n ≠ 0 := Rat.ne_of_gt hn0
    have hdne : n - K1 ≠ 0 := by grind
    simp only [Rat.div_def]
    grind
  rw [heq] at hstep2
  exact Rat.le_trans hstep1 hstep2

/-- **Sharp scalar Gram step** (report-175 §2): under
`alpha ≤ u - m` (`m>0`), `beta0 ≤ 1 + K0/n`, `kappa ≤ K1/n`, and `n > K1`,
the Gram quadratic form passes at `C_A = u`,
`C_B = sharpCB K0 K1 (u/m) n`. -/
theorem sharp_gram_step {B : Block2} {Bc u m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hnK : K1 < n)
    (hα : B.alpha ≤ u - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramCB Bc u ≤ sharpCB K0 K1 (u / m) n ∧
      B.gramPSD Bc u (sharpCB K0 K1 (u / m) n) := by
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hκ_nonneg : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκ_lt1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have hβ_nonneg : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
  have hδ_nonneg : 0 ≤ B.deltaSq Bc := B.deltaSq_nonneg hD hS hBc
  have hum : 0 < u - m := by grind
  have hmu : m < u := by grind
  have hαu : B.alpha < u := by grind
  have hr_gt1 : 1 < u / m := by
    have hdiff : u / m - 1 = (u - m) / m := by
      simp only [Rat.div_def]; grind
    rw [Rat.lt_iff_sub_pos, hdiff]
    exact rat_div_pos hum hm
  have hr1 : 1 ≤ u / m := by grind
  have hr0 : 0 ≤ u / m := by grind
  have h1κ : 0 < 1 - B.kappa := by grind
  have hβ_le : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [B.beta_eq hD hS Bc]
    exact rat_div_le_div_right hβ0 h1κ
  have hudiff : 0 < u - B.alpha := by grind
  have hm_le : m ≤ u - B.alpha := by grind
  have hδ_div1 : B.deltaSq Bc / (u - B.alpha) ≤ B.deltaSq Bc / m :=
    rat_div_le_div_left hδ_nonneg hm hm_le
  have hδ_eq : B.deltaSq Bc = B.alpha * B.beta Bc * B.kappa :=
    B.deltaSq_eq_alpha_beta_kappa hD hS Bc
  have hα_le_r : B.alpha / m ≤ u / m - 1 := by
    have hnum : 0 ≤ u - m - B.alpha := by
      have := (Rat.le_iff_sub_nonneg B.alpha (u - m)).mp hα
      grind
    have hdiff : u / m - 1 - B.alpha / m = (u - m - B.alpha) / m := by
      simp only [Rat.div_def]; grind
    rw [Rat.le_iff_sub_nonneg, hdiff]
    exact rat_div_nonneg hnum hm
  have hβκ_nonneg : 0 ≤ B.beta Bc * B.kappa :=
    Rat.mul_nonneg hβ_nonneg hκ_nonneg
  have hmul_r := Rat.mul_le_mul_of_nonneg_right hα_le_r hβκ_nonneg
  have hδ_div2 : B.deltaSq Bc / m ≤ (u / m - 1) * B.beta Bc * B.kappa := by
    have he1 : B.deltaSq Bc / m = (B.alpha / m) * (B.beta Bc * B.kappa) := by
      rw [hδ_eq]
      simp only [Rat.div_def]
      grind
    have he2 : (u / m - 1) * (B.beta Bc * B.kappa) =
        (u / m - 1) * B.beta Bc * B.kappa := (Rat.mul_assoc _ _ _).symm
    rw [he1, ← he2]
    exact hmul_r
  have hδ_div : B.deltaSq Bc / (u - B.alpha) ≤
      (u / m - 1) * B.beta Bc * B.kappa := Rat.le_trans hδ_div1 hδ_div2
  have hγ : B.gramCB Bc u ≤
      B.beta Bc * (1 + (u / m - 1) * B.kappa) := by
    unfold Block2.gramCB
    have hadd := (Rat.add_le_add_left
      (a := B.deltaSq Bc / (u - B.alpha))
      (b := (u / m - 1) * B.beta Bc * B.kappa)
      (c := B.beta Bc)).mpr hδ_div
    have heq : B.beta Bc + (u / m - 1) * B.beta Bc * B.kappa =
        B.beta Bc * (1 + (u / m - 1) * B.kappa) := by grind
    rwa [heq] at hadd
  have hfac_nonneg : 0 ≤ 1 + (u / m - 1) * B.kappa := by
    have h1 : 0 ≤ (u / m - 1) * B.kappa :=
      Rat.mul_nonneg (by grind) hκ_nonneg
    grind
  have hstep1 := Rat.mul_le_mul_of_nonneg_right hβ_le hfac_nonneg
  have hstep2 : ((1 + K0 / n) / (1 - B.kappa)) *
      (1 + (u / m - 1) * B.kappa) =
      (1 + K0 / n) * ((1 + (u / m - 1) * B.kappa) / (1 - B.kappa)) := by
    simp only [Rat.div_def]; grind
  have hratio_eq : (1 + (u / m - 1) * B.kappa) / (1 - B.kappa) =
      1 + (u / m) * B.kappa / (1 - B.kappa) := by
    have h1κne : 1 - B.kappa ≠ 0 := Rat.ne_of_gt h1κ
    simp only [Rat.div_def]
    grind
  have hκ_ratio : B.kappa / (1 - B.kappa) ≤ K1 / (n - K1) :=
    kappa_ratio_le hκ_nonneg hκ_lt1 hK1 hn hnK hκ
  have hstep3a := Rat.mul_le_mul_of_nonneg_left hκ_ratio hr0
  have hstep3b : (u / m) * B.kappa / (1 - B.kappa) =
      (u / m) * (B.kappa / (1 - B.kappa)) := by
    simp only [Rat.div_def]; grind
  have hstep3c : 1 + (u / m) * B.kappa / (1 - B.kappa) ≤
      1 + (u / m) * (K1 / (n - K1)) := by
    rw [hstep3b]
    have hadd := (Rat.add_le_add_left
      (a := (u / m) * (B.kappa / (1 - B.kappa)))
      (b := (u / m) * (K1 / (n - K1)))
      (c := (1 : Rat))).mpr hstep3a
    exact hadd
  have hstep3 : (1 + (u / m - 1) * B.kappa) / (1 - B.kappa) ≤
      1 + (u / m) * (K1 / (n - K1)) := by
    rw [hratio_eq]
    exact hstep3c
  have hK0fac : 0 ≤ 1 + K0 / n := by
    have := rat_div_nonneg hK0 hn
    grind
  have hstep4 := Rat.mul_le_mul_of_nonneg_left hstep3 hK0fac
  have hstep2b : B.beta Bc * (1 + (u / m - 1) * B.kappa) ≤
      (1 + K0 / n) * ((1 + (u / m - 1) * B.kappa) / (1 - B.kappa)) := by
    rw [← hstep2]
    exact hstep1
  have hsharp_eq : (1 + K0 / n) *
      (1 + (u / m) * (K1 / (n - K1))) = sharpCB K0 K1 (u / m) n := by
    unfold sharpCB
    simp only [Rat.div_def]
    grind
  have hCB : B.gramCB Bc u ≤ sharpCB K0 K1 (u / m) n := by
    calc
      B.gramCB Bc u ≤ B.beta Bc * (1 + (u / m - 1) * B.kappa) := hγ
      _ ≤ (1 + K0 / n) * ((1 + (u / m - 1) * B.kappa) / (1 - B.kappa)) := hstep2b
      _ ≤ (1 + K0 / n) * (1 + (u / m) * (K1 / (n - K1))) := hstep4
      _ = sharpCB K0 K1 (u / m) n := hsharp_eq
  constructor
  · exact hCB
  · have hCBpos : 0 < sharpCB K0 K1 (u / m) n :=
      sharpCB_pos hK0 hK1 hr1 hn hnK
    exact (B.gramPSD_iff_gramCB hD hS hBc hαu hCBpos).mpr hCB

end YM.W38_378
