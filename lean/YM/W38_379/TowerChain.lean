import YM.W37_377.Core

/-!
# YM.W38_379.TowerChain - end-to-end sharp Gram-margin dyadic tower closure

Init-only Lean 4 module importing only the public baseline `YM.W37_377.Core`
(transitively `YM.report.SDPIGramUpgrades`, `YM.report.SDPIGram`).  It composes the
sharp scalar 2x2 block closure (scalar specialization of report-175/report-202)
with the dyadic product bound to produce an end-to-end rational tower consumer:

* `sharp_gram_step`: per-step `gramPSD` at the sharp constant
  `C_B^*=(1+K0/n)(1+r K1/(n-K1))`, `r=u/m`, under only `n > K1`;
* `sharp_tower_prod_le`: finite dyadic product bound for the sharp schedule;
* `sharp_gram_tower_closure`: for blocks `B j` along `n_j = n0 2^j` satisfying
  the sharp margins at every step, every step passes `gramPSD` at the sharp
  constant and the total product is bounded uniformly rationally.

No `sorry`, no custom `axiom`, no `native_decide`.  No actual 4D SU(2) Wilson
input is proved; the measure-side margins remain `OPEN`.
-/

namespace YM.W38_379

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- Sharp closure constant `C_B^*(n) = (1 + K0/n)(1 + r K1/(n-K1))`, `r = u/m`. -/
def sharpCB (K0 K1 n r : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n - K1))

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

theorem sharpCB_first_order (K0 K1 n r : Rat) (hn : n ≠ 0) (hKn : n - K1 ≠ 0) :
    n * (sharpCB K0 K1 n r - 1) =
      (K0 + r * K1) + r * (K0 + K1) * K1 / (n - K1) := by
  unfold sharpCB
  simp only [Rat.div_def] at hn hKn ⊢
  grind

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

/-- **Sharp Gram step** (scalar 2x2 rational block; report-175 Sections 1-2
specialization as proved in report-202, independently reconstructed here). -/
theorem sharp_gram_step {B : Block2} {Bc u m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hKn : K1 < n) (hα : B.alpha ≤ u - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramCB Bc u ≤ sharpCB K0 K1 n (u / m) ∧
      B.gramPSD Bc u (sharpCB K0 K1 n (u / m)) := by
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

/-- Sharp closure constant bounded by the affine schedule for `n >= n0 > 0`,
`n >= 2K1`. -/
theorem sharpCB_le_affine {K0 K1 r n n0 : Rat}
    (hn0 : 0 < n0) (hn : 0 < n) (hn0n : n0 ≤ n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hr : 0 ≤ r) (h2K1 : 2 * K1 ≤ n) :
    sharpCB K0 K1 n r ≤
      1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n := by
  have hdenK : 0 < n - K1 := by grind
  have hdiff : (2 / n) * (n - K1) - 1 = (n - 2 * K1) / n := by
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    simp only [Rat.div_def] at hnne ⊢
    grind
  have hge : 1 ≤ (2 / n) * (n - K1) := by
    rw [Rat.le_iff_sub_nonneg, hdiff]
    exact rat_div_nonneg (by grind) hn
  have hinvle : 1 / (n - K1) ≤ 2 / n := by
    rw [rat_div_le_iff hdenK]
    exact hge
  have hrK1 : 0 ≤ r * K1 := Rat.mul_nonneg hr hK1
  have hfactor : 1 + r * K1 / (n - K1) ≤ 1 + (2 * r * K1) / n := by
    have h1 : r * K1 / (n - K1) = (r * K1) * (1 / (n - K1)) := by
      simp only [Rat.div_def]
      grind
    have h2 : (2 * r * K1) / n = (r * K1) * (2 / n) := by
      simp only [Rat.div_def]
      grind
    rw [h1, h2]
    have hmul := Rat.mul_le_mul_of_nonneg_left hinvle hrK1
    grind
  have hK0div : 0 ≤ 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have hprod : sharpCB K0 K1 n r ≤ (1 + K0 / n) * (1 + (2 * r * K1) / n) := by
    unfold sharpCB
    exact Rat.mul_le_mul_of_nonneg_left hfactor hK0div
  have hlast : (1 + K0 / n) * (1 + (2 * r * K1) / n) ≤
      1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n := by
    have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    have hdiff2 : (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n) -
        (1 + K0 / n) * (1 + (2 * r * K1) / n) =
        K0 * (2 * r * K1) * (n - n0) / (n0 * n ^ 2) := by
      simp only [Rat.div_def, rat_pow_two] at hn0ne hnne ⊢
      grind
    have hB0 : 0 ≤ 2 * r * K1 :=
      Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1
    have hnum : 0 ≤ K0 * (2 * r * K1) * (n - n0) :=
      Rat.mul_nonneg (Rat.mul_nonneg hK0 hB0) (by grind)
    have hden : 0 < n0 * n ^ 2 := Rat.mul_pos hn0 (rat_sq_pos hn)
    have hnonneg : 0 ≤ (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n) -
        (1 + K0 / n) * (1 + (2 * r * K1) / n) := by
      rw [hdiff2]
      exact rat_div_nonneg hnum hden
    rw [Rat.le_iff_sub_nonneg]
    exact hnonneg
  exact Rat.le_trans hprod hlast

/-- Finite dyadic product bound for the sharp schedule. -/
theorem sharp_tower_prod_le {n0 K0 K1 r : Rat}
    (hn0 : 0 < n0) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (h2K1 : 2 * K1 ≤ n0) {m J : Nat}
    (hm : 2 * (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) < n0 * pow2 m)
    (hmJ : m ≤ J) :
    prod (fun j => sharpCB K0 K1 (n0 * pow2 j) r) J ≤
      (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n0) ^ m *
        ((n0 * pow2 m) /
          (n0 * pow2 m - 2 * (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0))) := by
  let Keff := K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0
  have hKeff0 : 0 ≤ Keff := by
    have hB0 : 0 ≤ 2 * r * K1 :=
      Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1
    have hC0 : 0 ≤ 2 * r * K0 * K1 / n0 := by
      have hnum : 0 ≤ 2 * r * K0 * K1 :=
        Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK0) hK1
      exact rat_div_nonneg hnum hn0
    unfold Keff
    grind
  have hstep : ∀ j : Nat, sharpCB K0 K1 (n0 * pow2 j) r ≤
      1 + Keff / (n0 * pow2 j) := by
    intro j
    have hpow0 : 0 < pow2 j := pow2_pos j
    have hpow1 : 1 ≤ pow2 j := pow2_ge_one j
    have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hpow0
    have hn0j : n0 ≤ n0 * pow2 j := by
      have h := Rat.mul_le_mul_of_nonneg_left hpow1 (Rat.le_of_lt hn0)
      have hEq : n0 * 1 = n0 := Rat.mul_one n0
      rwa [hEq] at h
    have h2j : 2 * K1 ≤ n0 * pow2 j := by
      have hmul : (2 * K1) * pow2 j ≤ n0 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_right h2K1 (Rat.le_of_lt hpow0)
      have h2 : 2 * K1 ≤ (2 * K1) * pow2 j := by
        have h := Rat.mul_le_mul_of_nonneg_left hpow1
          (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hK1)
        have hEq : (2 * K1) * 1 = 2 * K1 := Rat.mul_one (2 * K1)
        rwa [hEq] at h
      exact Rat.le_trans h2 hmul
    exact sharpCB_le_affine hn0 hnj hn0j hK0 hK1 hr h2j
  have hCB0 : ∀ j : Nat, 0 ≤ sharpCB K0 K1 (n0 * pow2 j) r := by
    intro j
    apply Rat.le_of_lt
    apply sharpCB_pos (K0 := K0) (K1 := K1) (n := n0 * pow2 j) (r := r)
    · exact Rat.mul_pos hn0 (pow2_pos j)
    · exact hK0
    · exact hK1
    · exact hr
    · have hpow0 : 0 < pow2 j := pow2_pos j
      have hpow1 : 1 ≤ pow2 j := pow2_ge_one j
      have h2j : 2 * K1 ≤ n0 * pow2 j := by
        have hmul : (2 * K1) * pow2 j ≤ n0 * pow2 j :=
          Rat.mul_le_mul_of_nonneg_right h2K1 (Rat.le_of_lt hpow0)
        have h2 : 2 * K1 ≤ (2 * K1) * pow2 j := by
          have h := Rat.mul_le_mul_of_nonneg_left hpow1
            (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hK1)
          have hEq : (2 * K1) * 1 = 2 * K1 := Rat.mul_one (2 * K1)
          rwa [hEq] at h
        exact Rat.le_trans h2 hmul
      have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hpow0
      by_cases hzero : K1 = 0
      · subst hzero
        exact hnj
      · have hpos : 0 < K1 := Rat.lt_of_le_of_ne hK1 (Ne.symm hzero)
        have hlt : K1 < 2 * K1 := by grind
        grind
  have hprod : prod (fun j => sharpCB K0 K1 (n0 * pow2 j) r) J ≤
      prod (fun j => 1 + Keff / (n0 * pow2 j)) J :=
    prod_le_prod hCB0 hstep J
  have hdy := dyadic_tower_prod_le_all (n0 := n0) (K := Keff)
    hn0 hKeff0 hm hmJ
  exact Rat.le_trans hprod hdy

/-- **End-to-end sharp dyadic tower closure (rational consumer theorem)**:
along `n_j = n0 2^j`, if every block `B j` satisfies the sharp margins
`alpha <= CA0 - m`, `beta0 <= 1 + K0/n_j`, `kappa <= K1/n_j` with
`2 K1 <= n0` and a shift `mShift` with `2 K_eff < n0 2^mShift`, then every
step passes `gramPSD` at the sharp closure constant
`sharpCB K0 K1 n_j (CA0/m)` and every finite product through level `J >= mShift`
is bounded rationally by the shifted dyadic product bound. -/
theorem sharp_gram_tower_closure
    {n0 CA0 m K0 K1 Bc : Rat} (B : Nat → Block2)
    (hn0 : 0 < n0) (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (h2K1 : 2 * K1 ≤ n0) (hBc : 0 ≤ Bc)
    (hD : ∀ j, 0 < (B j).D) (hS : ∀ j, 0 < (B j).S)
    (hα : ∀ j, (B j).alpha ≤ CA0 - m)
    (hβ0 : ∀ j, (B j).beta0 Bc ≤ 1 + K0 / (n0 * pow2 j))
    (hκ : ∀ j, (B j).kappa ≤ K1 / (n0 * pow2 j))
    {mShift J : Nat}
    (hk : 2 * (K0 + 2 * (CA0 / m) * K1 + 2 * (CA0 / m) * K0 * K1 / n0) <
      n0 * pow2 mShift)
    (hmJ : mShift ≤ J) :
    (∀ j : Nat, (B j).gramPSD Bc CA0
        (sharpCB K0 K1 (n0 * pow2 j) (CA0 / m))) ∧
      prod (fun j => sharpCB K0 K1 (n0 * pow2 j) (CA0 / m)) J ≤
        (1 + (K0 + 2 * (CA0 / m) * K1 + 2 * (CA0 / m) * K0 * K1 / n0) / n0) ^ mShift *
          ((n0 * pow2 mShift) /
            (n0 * pow2 mShift - 2 * (K0 + 2 * (CA0 / m) * K1 +
              2 * (CA0 / m) * K0 * K1 / n0))) := by
  have hαpos0 : 0 < (B 0).alpha := (B 0).alpha_pos (hD 0) (hS 0)
  have hCA0gtm : m < CA0 := by
    have h := hα 0
    grind
  have hCA0pos : 0 < CA0 := by grind
  have hr0 : 0 ≤ CA0 / m := rat_div_nonneg (Rat.le_of_lt hCA0pos) hm
  constructor
  · intro j
    have hpow0 : 0 < pow2 j := pow2_pos j
    have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hpow0
    have hK1lt : K1 < n0 * pow2 j := by
      have hp1 : 1 ≤ pow2 j := pow2_ge_one j
      have hle : n0 ≤ n0 * pow2 j := by
        have h := Rat.mul_le_mul_of_nonneg_left hp1 (Rat.le_of_lt hn0)
        have hEq : n0 * 1 = n0 := Rat.mul_one n0
        rwa [hEq] at h
      by_cases hzero : K1 = 0
      · subst hzero
        exact hnj
      · have hpos : 0 < K1 := Rat.lt_of_le_of_ne hK1 (Ne.symm hzero)
        have hlt : K1 < 2 * K1 := by grind
        grind
    exact ((sharp_gram_step (B := B j) (Bc := Bc) (u := CA0) (m := m)
      (K0 := K0) (K1 := K1) (n := n0 * pow2 j)
      (hD j) (hS j) hBc hm hnj hK0 hK1 hK1lt (hα j) (hβ0 j) (hκ j)).2)
  · exact sharp_tower_prod_le (n0 := n0) (K0 := K0) (K1 := K1)
      (r := CA0 / m) hn0 hK0 hK1 hr0 h2K1 hk hmJ

end YM.W38_379
