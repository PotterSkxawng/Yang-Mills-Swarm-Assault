import YM.W37_377.Core

/-!
# YM.SharpGram.Core

Kernel-checkable rational core for the sharp Gram frontier:

* the sharp single-step closure `C_B^*(n) = (1 + K0/n) (1 + (u/m) K1/(n - K1))`
  (first-order constant `r K1`, `r = u/m`), with only `n > K1`;
* the exact scalar-Gram frontier identity and the sharp converse: an explicit
  rational `2 x 2` block attains the frontier, so no smaller `C_B` works in the
  three-scalar-bound box;
* dominance over the older lossy closure constant
  `1 + (K0 + 2 K1 + 4 u K1/m)/n` under `K0 + 2 K1 <= n`;
* the leading-exponent margin optimizer threshold `K1* = n0 (1-a)^2/[4(1+a)]`
  (four times the older `/16` threshold) and the exact finite-`n` boundary
  quadratic `16 K1^2 + 12 n0 K1 - 3 n0^2 = 0` with rational root bracket;
* the single-edge Hermite sector leakage bound
  `kappa(p, delta) <= kappa(1/2, delta) = 1/(16 n^2 + 8 n + 1)` for
  `delta = 1/(2n)`, including a formal counterexample to the mis-typed
  intermediate formula `1/((n')^2 + 2 n' + 1) = 1/25` at `n = 2`.

Imports only `Init` transitively (base rational block core plus the public
tower-product core); no Mathlib, no `sorry`, no custom `axiom`, no
`native_decide`. Everything here is exact rational algebra/conditional
consumer algebra; no actual 4D SU(2) Wilson estimate or mass-gap statement is
proved.
-/

namespace YM.SharpGram

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-! ## Sharp closure constant and elementary identities -/

/-- Sharp closure constant with explicit ratio `r`: `(1 + K0/n)(1 + r K1/(n-K1))`. -/
def sharpCB_r (K0 K1 n r : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n - K1))

/-- Sharp closure constant in split-margin variables `u`, `m`: `r = u/m`. -/
def sharpCB (K0 K1 n u m : Rat) : Rat :=
  sharpCB_r K0 K1 n (u / m)

/-- Closed-form ratio identity
`(1 + r K1/(n-K1)) = (1 - K1/n + r(K1/n))/(1 - K1/n)`. -/
theorem sharpCB_r_closed (K0 K1 n r : Rat) (hn : n ≠ 0) (hK : n - K1 ≠ 0) :
    sharpCB_r K0 K1 n r =
      (1 + K0 / n) * ((1 + (r - 1) * (K1 / n)) / (1 - K1 / n)) := by
  unfold sharpCB_r
  have hid : 1 + r * K1 / (n - K1) =
      (1 - K1 / n + r * (K1 / n)) / (1 - K1 / n) := by
    simp only [Rat.div_def]
    grind
  rw [hid]
  have hnum : 1 - K1 / n + r * (K1 / n) = 1 + (r - 1) * (K1 / n) := by grind
  rw [hnum]

theorem sharpCB_eq_alt (K0 K1 n u m : Rat) (hn : n ≠ 0) (hK : n - K1 ≠ 0) :
    sharpCB K0 K1 n u m =
      (1 + K0 / n) * ((1 + (u / m - 1) * (K1 / n)) / (1 - K1 / n)) := by
  unfold sharpCB
  exact sharpCB_r_closed K0 K1 n (u / m) hn hK

/-- Exact scalar Gram frontier: with `alpha < CA`, Gram PSD at `CB > 0`
is equivalent to the one-dimensional frontier inequality
`beta + deltaSq/(CA - alpha) <= CB`. -/
theorem gram_frontier_iff {B : Block2} {Bc CA CB : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : 0 < CA) (hCB : 0 < CB) (hαlt : B.alpha < CA) :
    B.gramPSD Bc CA CB ↔ B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤ CB := by
  have hA := B.A_pos_of hD hS
  have hαpos := B.alpha_pos hD hS
  have hβnon := B.beta_nonneg hD hS hBc
  have hκnon := B.kappa_nonneg hD hS
  have hden : 0 < CA - B.alpha := by grind
  have hδeq := B.deltaSq_eq_alpha_beta_kappa hD hS Bc
  have hδnon : 0 ≤ B.deltaSq Bc := by
    rw [hδeq]
    exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hαpos) hβnon) hκnon
  rw [B.gramPSD_iff_margins hD hS hBc hCA hCB]
  constructor
  · intro h
    have hβle : B.beta Bc ≤ CB := h.2.1
    have hδle : B.deltaSq Bc ≤ (CA - B.alpha) * (CB - B.beta Bc) := h.2.2
    have hδle' : B.deltaSq Bc ≤ (CB - B.beta Bc) * (CA - B.alpha) := by
      rw [Rat.mul_comm]
      exact hδle
    have hdiv : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc :=
      (rat_div_le_iff hden).mpr hδle'
    grind
  · intro hle
    have hdivle : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc := by grind
    have hδle : B.deltaSq Bc ≤ (CB - B.beta Bc) * (CA - B.alpha) :=
      (rat_div_le_iff hden).mp hdivle
    have hδle' : B.deltaSq Bc ≤ (CA - B.alpha) * (CB - B.beta Bc) := by
      rw [Rat.mul_comm]
      exact hδle
    have hβle : B.beta Bc ≤ CB := by
      have hnon : 0 ≤ B.deltaSq Bc / (CA - B.alpha) := rat_div_nonneg hδnon hden
      grind
    exact ⟨by grind, hβle, hδle'⟩

/-- Elementary monotonicity of the split ratio `alpha/(CA-alpha)`. -/
theorem alpha_ratio_le (α CA m : Rat) (hCA : 0 < CA) (hm : 0 < m)
    (hα : α ≤ CA - m) :
    α / (CA - α) ≤ (CA - m) / m := by
  have hden : 0 < CA - α := by grind
  rw [rat_div_le_iff hden]
  have hrhs : ((CA - m) / m) * (CA - α) = (CA - m) * (CA - α) / m := by
    simp only [Rat.div_def]
    grind
  rw [hrhs, rat_le_div_iff hm]
  have hnon : 0 ≤ CA * (CA - m - α) :=
    Rat.mul_nonneg (Rat.le_of_lt hCA) (by grind)
  grind

/-- Scalar frontier bound under the three sharp hypotheses
`alpha <= u - m`, `beta0 <= 1 + K0/n`, `kappa <= K1/n` with `n > K1`. -/
theorem sharp_frontier_le {B : Block2} {Bc CA m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n)
    (hK1n : K1 < n) (hα : B.alpha ≤ CA - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n) (hκ : B.kappa ≤ K1 / n) :
    B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤ sharpCB K0 K1 n CA m := by
  have hA := B.A_pos_of hD hS
  have hαpos := B.alpha_pos hD hS
  have hCA : 0 < CA := by grind
  have hαlt : B.alpha < CA := by grind
  have hβnon := B.beta_nonneg hD hS hBc
  have hκnon := B.kappa_nonneg hD hS
  have hκlt := B.kappa_lt_one hD hS
  have hβ0non : 0 ≤ B.beta0 Bc := by
    unfold Block2.beta0
    exact rat_div_nonneg hBc hA
  have hκmaxnon : 0 ≤ K1 / n := rat_div_nonneg hK1 hn
  have h1submax : 1 - K1 / n = (n - K1) / n := by
    simp only [Rat.div_def]
    grind
  have hκmaxlt : K1 / n < 1 := by
    have hpos : 0 < (n - K1) / n := rat_div_pos (by grind) hn
    rw [← h1submax] at hpos
    grind
  have hκmpos : 0 < 1 - K1 / n := by grind
  have hκpos : 0 < 1 - B.kappa := by grind
  have hβeq := B.beta_eq hD hS Bc
  have hδeq := B.deltaSq_eq_alpha_beta_kappa hD hS Bc
  -- beta upper bound
  have hβ_div : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [hβeq]
    exact rat_div_le_div_right hβ0 hκpos
  -- r = CA/m >= 1
  have hr_ge : 1 ≤ CA / m := by
    rw [rat_le_div_iff hm]
    grind
  have hratio := alpha_ratio_le B.alpha CA m hCA hm hα
  have hβκ_non : 0 ≤ B.beta Bc * B.kappa := Rat.mul_nonneg hβnon hκnon
  have hstep1 : (B.alpha / (CA - B.alpha)) * (B.beta Bc * B.kappa) ≤
      ((CA - m) / m) * (B.beta Bc * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hratio hβκ_non
  have hκle : B.beta Bc * B.kappa ≤ B.beta Bc * (K1 / n) :=
    Rat.mul_le_mul_of_nonneg_left hκ hβnon
  have hratio_non : 0 ≤ (CA - m) / m := rat_div_nonneg (by grind) hm
  have hstep2 : ((CA - m) / m) * (B.beta Bc * B.kappa) ≤
      ((CA - m) / m) * (B.beta Bc * (K1 / n)) :=
    Rat.mul_le_mul_of_nonneg_left hκle hratio_non
  have hr_eq : (CA - m) / m = CA / m - 1 := by
    simp only [Rat.div_def]
    grind
  have hδdiv : B.deltaSq Bc / (CA - B.alpha) ≤
      (CA / m - 1) * B.beta Bc * (K1 / n) := by
    rw [hδeq]
    have hrew : B.alpha * B.beta Bc * B.kappa / (CA - B.alpha) =
        (B.alpha / (CA - B.alpha)) * (B.beta Bc * B.kappa) := by
      simp only [Rat.div_def]
      grind
    rw [hrew]
    have h := Rat.le_trans hstep1 hstep2
    rw [hr_eq] at h
    have hrew2 : ((CA / m - 1) * B.beta Bc) * (K1 / n) =
        (CA / m - 1) * (B.beta Bc * (K1 / n)) := by grind
    rw [← hrew2] at h
    exact h
  have hfac_non : 0 ≤ 1 + (CA / m - 1) * (K1 / n) := by
    have hnon : 0 ≤ (CA / m - 1) * (K1 / n) :=
      Rat.mul_nonneg (by grind) hκmaxnon
    grind
  have hfront1 : B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤
      B.beta Bc * (1 + (CA / m - 1) * (K1 / n)) := by
    have hsum : B.beta Bc + (CA / m - 1) * B.beta Bc * (K1 / n) =
        B.beta Bc * (1 + (CA / m - 1) * (K1 / n)) := by grind
    grind
  have hβ_mul : B.beta Bc * (1 + (CA / m - 1) * (K1 / n)) ≤
      (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n)) / (1 - B.kappa)) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hβ_div hfac_non
    have hrew : ((1 + K0 / n) / (1 - B.kappa)) * (1 + (CA / m - 1) * (K1 / n)) =
        (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n)) / (1 - B.kappa)) := by
      simp only [Rat.div_def]
      grind
    rw [hrew] at h1
    exact h1
  have hmono : (1 + (CA / m - 1) * (K1 / n)) / (1 - B.kappa) ≤
      (1 + (CA / m - 1) * (K1 / n)) / (1 - K1 / n) :=
    rat_div_le_div_left hfac_non hκmpos (by grind)
  have hβ0max : 0 ≤ 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hstep3 : (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n)) / (1 - B.kappa)) ≤
      (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n)) / (1 - K1 / n)) :=
    Rat.mul_le_mul_of_nonneg_left hmono hβ0max
  have hclosed := sharpCB_eq_alt K0 K1 n CA m (Rat.ne_of_gt hn) (by grind : n - K1 ≠ 0)
  have hstep3' : (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n)) / (1 - K1 / n)) =
      sharpCB K0 K1 n CA m := hclosed.symm
  rw [hstep3'] at hstep3
  exact Rat.le_trans (Rat.le_trans hfront1 hβ_mul) hstep3

theorem sharp_gramPSD {B : Block2} {Bc CA m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n)
    (hK1n : K1 < n) (hα : B.alpha ≤ CA - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n) (hκ : B.kappa ≤ K1 / n)
    (hCA : 0 < CA) :
    B.gramPSD Bc CA (sharpCB K0 K1 n CA m) := by
  have hA := B.A_pos_of hD hS
  have hαpos := B.alpha_pos hD hS
  have hαlt : B.alpha < CA := by grind
  have hden : 0 < CA - B.alpha := by grind
  have hra_pos : 0 < CA / m := rat_div_pos hCA hm
  have hden_pos : 0 < n - K1 := by grind
  have hterm_non : 0 ≤ (CA / m) * K1 / (n - K1) :=
    rat_div_nonneg (Rat.mul_nonneg (Rat.le_of_lt hra_pos) hK1) hden_pos
  have hfactor : 0 < 1 + (CA / m) * K1 / (n - K1) := by grind
  have hfirst : 0 < 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hCBpos : 0 < sharpCB K0 K1 n CA m := by
    unfold sharpCB sharpCB_r
    exact Rat.mul_pos hfirst hfactor
  rw [gram_frontier_iff hD hS hBc hCA hCBpos hαlt]
  exact sharp_frontier_le hD hS hBc hm hK0 hK1 hn hK1n hα hβ0 hκ

/-! ## The `n^{-2}` leakage variant (consumer for weighted coherence) -/

/-- Sharp `n^{-2}`-leakage closure constant
`(1 + K0/n)(1 + (u/m) K1/(n^2 - K1))`. -/
def sharpCB2 (K0 K1 n u m : Rat) : Rat :=
  (1 + K0 / n) * (1 + (u / m) * K1 / (n ^ 2 - K1))

theorem sharpCB2_eq_alt (K0 K1 n u m : Rat) (hn : n ≠ 0) (hK : n ^ 2 - K1 ≠ 0) :
    sharpCB2 K0 K1 n u m =
      (1 + K0 / n) * ((1 + (u / m - 1) * (K1 / n ^ 2)) / (1 - K1 / n ^ 2)) := by
  unfold sharpCB2
  have hid : 1 + (u / m) * K1 / (n ^ 2 - K1) =
      (1 - K1 / n ^ 2 + (u / m) * (K1 / n ^ 2)) / (1 - K1 / n ^ 2) := by
    simp only [Rat.div_def]
    grind
  rw [hid]
  have hnum : 1 - K1 / n ^ 2 + (u / m) * (K1 / n ^ 2) =
      1 + (u / m - 1) * (K1 / n ^ 2) := by grind
  rw [hnum]

theorem sharp_frontier_le2 {B : Block2} {Bc CA m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n)
    (hK1n : K1 < n ^ 2) (hα : B.alpha ≤ CA - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n) (hκ : B.kappa ≤ K1 / n ^ 2) :
    B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤ sharpCB2 K0 K1 n CA m := by
  have hA := B.A_pos_of hD hS
  have hαpos := B.alpha_pos hD hS
  have hCA : 0 < CA := by grind
  have hαlt : B.alpha < CA := by grind
  have hβnon := B.beta_nonneg hD hS hBc
  have hκnon := B.kappa_nonneg hD hS
  have hκlt := B.kappa_lt_one hD hS
  have hβ0non : 0 ≤ B.beta0 Bc := by
    unfold Block2.beta0
    exact rat_div_nonneg hBc hA
  have hn2pos : 0 < n ^ 2 := rat_sq_pos hn
  have hκmaxnon : 0 ≤ K1 / n ^ 2 := rat_div_nonneg hK1 hn2pos
  have h1submax : 1 - K1 / n ^ 2 = (n ^ 2 - K1) / n ^ 2 := by
    simp only [Rat.div_def]
    grind
  have hκmpos : 0 < 1 - K1 / n ^ 2 := by
    have hpos : 0 < (n ^ 2 - K1) / n ^ 2 := rat_div_pos (by grind) hn2pos
    rw [← h1submax] at hpos
    grind
  have hκpos : 0 < 1 - B.kappa := by grind
  have hβeq := B.beta_eq hD hS Bc
  have hδeq := B.deltaSq_eq_alpha_beta_kappa hD hS Bc
  have hβ_div : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [hβeq]
    exact rat_div_le_div_right hβ0 hκpos
  have hr_ge : 1 ≤ CA / m := by
    rw [rat_le_div_iff hm]
    grind
  have hratio := alpha_ratio_le B.alpha CA m hCA hm hα
  have hβκ_non : 0 ≤ B.beta Bc * B.kappa := Rat.mul_nonneg hβnon hκnon
  have hstep1 : (B.alpha / (CA - B.alpha)) * (B.beta Bc * B.kappa) ≤
      ((CA - m) / m) * (B.beta Bc * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hratio hβκ_non
  have hκle : B.beta Bc * B.kappa ≤ B.beta Bc * (K1 / n ^ 2) :=
    Rat.mul_le_mul_of_nonneg_left hκ hβnon
  have hratio_non : 0 ≤ (CA - m) / m := rat_div_nonneg (by grind) hm
  have hstep2 : ((CA - m) / m) * (B.beta Bc * B.kappa) ≤
      ((CA - m) / m) * (B.beta Bc * (K1 / n ^ 2)) :=
    Rat.mul_le_mul_of_nonneg_left hκle hratio_non
  have hr_eq : (CA - m) / m = CA / m - 1 := by
    simp only [Rat.div_def]
    grind
  have hδdiv : B.deltaSq Bc / (CA - B.alpha) ≤
      (CA / m - 1) * B.beta Bc * (K1 / n ^ 2) := by
    rw [hδeq]
    have hrew : B.alpha * B.beta Bc * B.kappa / (CA - B.alpha) =
        (B.alpha / (CA - B.alpha)) * (B.beta Bc * B.kappa) := by
      simp only [Rat.div_def]
      grind
    rw [hrew]
    have h := Rat.le_trans hstep1 hstep2
    rw [hr_eq] at h
    have hrew2 : ((CA / m - 1) * B.beta Bc) * (K1 / n ^ 2) =
        (CA / m - 1) * (B.beta Bc * (K1 / n ^ 2)) := by grind
    rw [← hrew2] at h
    exact h
  have hfac_non : 0 ≤ 1 + (CA / m - 1) * (K1 / n ^ 2) := by
    have hnon : 0 ≤ (CA / m - 1) * (K1 / n ^ 2) :=
      Rat.mul_nonneg (by grind) hκmaxnon
    grind
  have hfront1 : B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤
      B.beta Bc * (1 + (CA / m - 1) * (K1 / n ^ 2)) := by
    have hsum : B.beta Bc + (CA / m - 1) * B.beta Bc * (K1 / n ^ 2) =
        B.beta Bc * (1 + (CA / m - 1) * (K1 / n ^ 2)) := by grind
    grind
  have hβ_mul : B.beta Bc * (1 + (CA / m - 1) * (K1 / n ^ 2)) ≤
      (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - B.kappa)) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hβ_div hfac_non
    have hrew : ((1 + K0 / n) / (1 - B.kappa)) * (1 + (CA / m - 1) * (K1 / n ^ 2)) =
        (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - B.kappa)) := by
      simp only [Rat.div_def]
      grind
    rw [hrew] at h1
    exact h1
  have hmono : (1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - B.kappa) ≤
      (1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - K1 / n ^ 2) :=
    rat_div_le_div_left hfac_non hκmpos (by grind)
  have hβ0max : 0 ≤ 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hstep3 : (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - B.kappa)) ≤
      (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - K1 / n ^ 2)) :=
    Rat.mul_le_mul_of_nonneg_left hmono hβ0max
  have hn0 : n ≠ 0 := Rat.ne_of_gt hn
  have hKneq : n ^ 2 - K1 ≠ 0 := by grind
  have hclosed := sharpCB2_eq_alt K0 K1 n CA m hn0 hKneq
  have hstep3' : (1 + K0 / n) * ((1 + (CA / m - 1) * (K1 / n ^ 2)) / (1 - K1 / n ^ 2)) =
      sharpCB2 K0 K1 n CA m := hclosed.symm
  rw [hstep3'] at hstep3
  exact Rat.le_trans (Rat.le_trans hfront1 hβ_mul) hstep3

theorem sharp_gramPSD2 {B : Block2} {Bc CA m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n)
    (hK1n : K1 < n ^ 2) (hα : B.alpha ≤ CA - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n) (hκ : B.kappa ≤ K1 / n ^ 2)
    (hCA : 0 < CA) :
    B.gramPSD Bc CA (sharpCB2 K0 K1 n CA m) := by
  have hA := B.A_pos_of hD hS
  have hαpos := B.alpha_pos hD hS
  have hαlt : B.alpha < CA := by grind
  have hra_pos : 0 < CA / m := rat_div_pos hCA hm
  have hn2pos : 0 < n ^ 2 := rat_sq_pos hn
  have hden_pos : 0 < n ^ 2 - K1 := by grind
  have hterm_non : 0 ≤ (CA / m) * K1 / (n ^ 2 - K1) :=
    rat_div_nonneg (Rat.mul_nonneg (Rat.le_of_lt hra_pos) hK1) hden_pos
  have hfactor : 0 < 1 + (CA / m) * K1 / (n ^ 2 - K1) := by grind
  have hfirst : 0 < 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hCBpos : 0 < sharpCB2 K0 K1 n CA m := by
    unfold sharpCB2
    exact Rat.mul_pos hfirst hfactor
  rw [gram_frontier_iff hD hS hBc hCA hCBpos hαlt]
  exact sharp_frontier_le2 hD hS hBc hm hK0 hK1 hn hK1n hα hβ0 hκ

theorem example_sharpCB2_two : sharpCB2 0 1 2 2 1 = 5 / 3 := by
  unfold sharpCB2
  simp only [Rat.div_def]
  grind

theorem example_sharpCB2_four : sharpCB2 0 1 4 2 1 = 17 / 15 := by
  unfold sharpCB2
  simp only [Rat.div_def]
  grind

/-- For `n >= 1`, the `n^{-2}` closure constant is no larger than the `n^{-1}`
closure constant (same three scalar hypotheses with `kappa <= K1/n^2`). -/
theorem sharpCB2_le_sharpCB {K0 K1 n u m : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 1 ≤ n) (hK1n : K1 < n) (hm : 0 < m) (hu : 0 ≤ u) :
    sharpCB2 K0 K1 n u m ≤ sharpCB K0 K1 n u m := by
  have hden1 : 0 < n - K1 := by grind
  have hden2 : 0 < n ^ 2 - K1 := by
    have : n <= n ^ 2 := by
      have hnm1 : 0 ≤ n - 1 := by grind
      have hmul := Rat.mul_nonneg (Rat.le_of_lt (by grind : (0 : Rat) < n)) hnm1
      have hid : n * (n - 1) = n ^ 2 - n := by grind
      grind
    grind
  have hle_den : n - K1 ≤ n ^ 2 - K1 := by
    have : n <= n ^ 2 := by
      have hnm1 : 0 ≤ n - 1 := by grind
      have hmul := Rat.mul_nonneg (Rat.le_of_lt (by grind : (0 : Rat) < n)) hnm1
      have hid : n * (n - 1) = n ^ 2 - n := by grind
      grind
    grind
  have hrK1_non : 0 ≤ (u / m) * K1 :=
    Rat.mul_nonneg (rat_div_nonneg hu hm) hK1
  have hdiv_le : (u / m) * K1 / (n ^ 2 - K1) ≤ (u / m) * K1 / (n - K1) :=
    rat_div_le_div_left hrK1_non hden1 hle_den
  have hfac1 : 1 + (u / m) * K1 / (n ^ 2 - K1) ≤ 1 + (u / m) * K1 / (n - K1) := by
    grind
  have hfirst_non : 0 ≤ 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 (by grind)
    grind
  unfold sharpCB2 sharpCB sharpCB_r
  exact Rat.mul_le_mul_of_nonneg_left hfac1 hfirst_non

/-! ## Explicit scalar attainer and sharp converse -/

/-- Explicit positive rational scalar block attaining `alpha = u - m`,
`beta0 = 1 + K0/n`, `kappa = K1/n` for `0 < K1 < n`, `0 < u - m`. -/
def attainerBlock (_K0 K1 n m u : Rat) : Block2 :=
  let t := u - m
  { A := t * K1 * (n - K1), C := K1, D := n / (t * (n - K1)) }

/-- Coarse block weight `Bc = (1 + K0/n) A` for the attainer. -/
def attainerBc (K0 K1 n m u : Rat) : Rat :=
  (1 + K0 / n) * (attainerBlock K0 K1 n m u).A

theorem attainer_A_pos (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) : 0 < (attainerBlock K0 K1 n m u).A := by
  unfold attainerBlock
  exact Rat.mul_pos (Rat.mul_pos ht hK1) (by grind)

theorem attainer_D_pos (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) : 0 < (attainerBlock K0 K1 n m u).D := by
  unfold attainerBlock
  apply rat_div_pos
  · grind
  · exact Rat.mul_pos ht (by grind)

theorem attainer_S_eq (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) :
    (attainerBlock K0 K1 n m u).S = (u - m) * K1 * (n - K1) ^ 2 / n := by
  have hn : n ≠ 0 := by grind
  have hkn : n - K1 ≠ 0 := by grind
  have ht0 : u - m ≠ 0 := Rat.ne_of_gt ht
  have hK1ne : K1 ≠ 0 := Rat.ne_of_gt hK1
  unfold Block2.S attainerBlock
  simp only [Rat.div_def]
  grind

theorem attainer_S_pos (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) : 0 < (attainerBlock K0 K1 n m u).S := by
  rw [attainer_S_eq K0 K1 n m u hK1 hK1n ht]
  apply rat_div_pos
  · apply Rat.mul_pos
    · exact Rat.mul_pos ht hK1
    · exact rat_sq_pos (by grind)
  · grind

theorem attainer_alpha (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) : (attainerBlock K0 K1 n m u).alpha = u - m := by
  have hn : n ≠ 0 := by grind
  have hkn : n - K1 ≠ 0 := by grind
  have ht0 : u - m ≠ 0 := Rat.ne_of_gt ht
  have hK1ne : K1 ≠ 0 := Rat.ne_of_gt hK1
  unfold Block2.alpha
  rw [attainer_S_eq K0 K1 n m u hK1 hK1n ht]
  unfold attainerBlock
  simp only [Rat.div_def]
  grind

theorem attainer_kappa (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) : (attainerBlock K0 K1 n m u).kappa = K1 / n := by
  have hn : n ≠ 0 := by grind
  have hkn : n - K1 ≠ 0 := by grind
  have ht0 : u - m ≠ 0 := Rat.ne_of_gt ht
  have hK1ne : K1 ≠ 0 := Rat.ne_of_gt hK1
  unfold Block2.kappa attainerBlock
  simp only [Rat.div_def]
  grind

theorem attainer_beta0 (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) :
    (attainerBlock K0 K1 n m u).beta0 (attainerBc K0 K1 n m u) = 1 + K0 / n := by
  have hAne : (attainerBlock K0 K1 n m u).A ≠ 0 :=
    Rat.ne_of_gt (attainer_A_pos K0 K1 n m u hK1 hK1n ht)
  unfold Block2.beta0 attainerBc
  simp only [Rat.div_def]
  grind

theorem attainer_beta (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (ht : 0 < u - m) :
    (attainerBlock K0 K1 n m u).beta (attainerBc K0 K1 n m u) =
      (1 + K0 / n) / (1 - K1 / n) := by
  have hD := attainer_D_pos K0 K1 n m u hK1 hK1n ht
  have hS := attainer_S_pos K0 K1 n m u hK1 hK1n ht
  rw [(attainerBlock K0 K1 n m u).beta_eq hD hS (attainerBc K0 K1 n m u)]
  rw [attainer_beta0 K0 K1 n m u hK1 hK1n ht, attainer_kappa K0 K1 n m u hK1 hK1n ht]

theorem attainer_frontier (K0 K1 n m u : Rat) (hK1 : 0 < K1) (hK1n : K1 < n)
    (hm : 0 < m) (ht : 0 < u - m) :
    (attainerBlock K0 K1 n m u).beta (attainerBc K0 K1 n m u) +
        (attainerBlock K0 K1 n m u).deltaSq (attainerBc K0 K1 n m u) /
          (u - (attainerBlock K0 K1 n m u).alpha) = sharpCB K0 K1 n u m := by
  have hD := attainer_D_pos K0 K1 n m u hK1 hK1n ht
  have hS := attainer_S_pos K0 K1 n m u hK1 hK1n ht
  rw [attainer_alpha K0 K1 n m u hK1 hK1n ht]
  have hsub : u - (u - m) = m := by grind
  rw [hsub]
  rw [(attainerBlock K0 K1 n m u).deltaSq_eq_alpha_beta_kappa hD hS
    (attainerBc K0 K1 n m u)]
  rw [attainer_alpha K0 K1 n m u hK1 hK1n ht, attainer_beta K0 K1 n m u hK1 hK1n ht,
    attainer_kappa K0 K1 n m u hK1 hK1n ht]
  have hn : n ≠ 0 := by grind
  have hm0 : m ≠ 0 := by grind
  have hkn : n - K1 ≠ 0 := by grind
  rw [sharpCB_eq_alt K0 K1 n u m hn hkn]
  simp only [Rat.div_def]
  grind

/-- **Sharp converse**: for every admissible parameter tuple there is an
explicit scalar block for which Gram at `(u, CB)` holds iff `CB >= C_B^*`. -/
theorem sharp_converse {K0 K1 n m u CB : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 < K1)
    (hK1n : K1 < n) (hm : 0 < m) (hmu : m < u) (hCB : 0 < CB) :
    (attainerBlock K0 K1 n m u).gramPSD (attainerBc K0 K1 n m u) u CB ↔
      sharpCB K0 K1 n u m ≤ CB := by
  have ht : 0 < u - m := by grind
  have hD := attainer_D_pos K0 K1 n m u hK1 hK1n ht
  have hS := attainer_S_pos K0 K1 n m u hK1 hK1n ht
  have hA := attainer_A_pos K0 K1 n m u hK1 hK1n ht
  have hfirst : 0 < 1 + K0 / n := by
    have hnon : 0 ≤ K0 / n := rat_div_nonneg hK0 (by grind)
    grind
  have hBcpos : 0 < attainerBc K0 K1 n m u := by
    unfold attainerBc
    exact Rat.mul_pos hfirst hA
  have hBcnon : 0 ≤ attainerBc K0 K1 n m u := Rat.le_of_lt hBcpos
  have hu : 0 < u := by grind
  have hαlt : (attainerBlock K0 K1 n m u).alpha < u := by
    rw [attainer_alpha K0 K1 n m u hK1 hK1n ht]
    grind
  rw [gram_frontier_iff hD hS hBcnon hu hCB hαlt]
  rw [attainer_frontier K0 K1 n m u hK1 hK1n hm ht]

theorem sharp_converse_fail {K0 K1 n m u CB : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 < K1)
    (hK1n : K1 < n) (hm : 0 < m) (hmu : m < u) (hCB : 0 < CB)
    (hlt : CB < sharpCB K0 K1 n u m) :
    ¬ (attainerBlock K0 K1 n m u).gramPSD (attainerBc K0 K1 n m u) u CB := by
  intro h
  have hle := (sharp_converse hK0 hK1 hK1n hm hmu hCB).mp h
  grind

/-! ## Dominance over the older lossy closure constant -/

/-- Older lossy closure constant `1 + (K0 + 2 K1 + 4 u K1/m)/n`. -/
def oldCB (K0 K1 u m n : Rat) : Rat :=
  1 + (K0 + 2 * K1 + 4 * u * K1 / m) / n

theorem sharpCB_le_old {K0 K1 u m n : Rat} (hn : 0 < n) (hu : 0 ≤ u) (hm : 0 < m)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hKn : K0 + 2 * K1 ≤ n) :
    sharpCB K0 K1 n u m ≤ oldCB K0 K1 u m n := by
  have hden_non : 0 ≤ n - K1 := by grind
  have hden_pos : 0 < n - K1 := by
    by_cases hK1z : K1 = 0
    · rw [hK1z]; grind
    · have : 0 < K1 := by grind
      grind
  have hr_non : 0 ≤ u / m := rat_div_nonneg hu hm
  have hrK1_non : 0 ≤ (u / m) * K1 := Rat.mul_nonneg hr_non hK1
  have hnK : n + K0 ≤ 2 * (n - K1) := by grind
  have h1 : (u / m) * K1 * (n + K0) / (n - K1) ≤ (u / m) * K1 * 2 := by
    rw [rat_div_le_iff hden_pos]
    have h2 := Rat.mul_le_mul_of_nonneg_left hnK hrK1_non
    have h3 : (u / m) * K1 * 2 * (n - K1) = 2 * ((u / m) * K1) * (n - K1) := by grind
    have h4 : (u / m) * K1 * 2 = 2 * ((u / m) * K1) := by grind
    grind
  have hnum : K0 + (u / m) * K1 * (n + K0) / (n - K1) ≤
      K0 + 2 * K1 + 4 * (u / m) * K1 := by
    have hstep : 2 * ((u / m) * K1) ≤ 2 * K1 + 4 * ((u / m) * K1) := by
      have : 0 ≤ 2 * K1 + 2 * ((u / m) * K1) := by
        have hA : 0 ≤ 2 * K1 := by grind
        have hB : 0 ≤ 2 * ((u / m) * K1) := by grind
        grind
      grind
    grind
  have hdiv := rat_div_le_div_right hnum hn
  -- show sharpCB = 1 + (K0 + (u/m)*K1*(n+K0)/(n-K1))/n and oldCB = 1 + (K0+2K1+4(u/m)K1)/n
  have hsharp_eq : sharpCB K0 K1 n u m =
      1 + (K0 + (u / m) * K1 * (n + K0) / (n - K1)) / n := by
    have hn0 : n ≠ 0 := Rat.ne_of_gt hn
    have hkn : n - K1 ≠ 0 := Rat.ne_of_gt hden_pos
    unfold sharpCB sharpCB_r
    simp only [Rat.div_def]
    grind
  have hold_eq : oldCB K0 K1 u m n =
      1 + (K0 + 2 * K1 + 4 * (u / m) * K1) / n := by
    unfold oldCB
    have hneq : 0 < n := hn
    have hmm : m ≠ 0 := Rat.ne_of_gt hm
    have hn0 : n ≠ 0 := Rat.ne_of_gt hn
    have hrew : 4 * u * K1 / m = 4 * (u / m) * K1 := by
      simp only [Rat.div_def]
      grind
    rw [hrew]
  rw [hsharp_eq, hold_eq]
  grind

/-! ## Leading-exponent optimizer threshold (sharp /4 vs old /16) -/

/-- Sharp leading-exponent boundary threshold `n0 (1-a)^2 / (4 (1+a))`. -/
def K1starSharp (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (4 * (1 + a))

theorem four_mul_K1star {n0 a : Rat} (h : 1 + a ≠ 0) :
    4 * K1star n0 a = K1starSharp n0 a := by
  unfold K1star K1starSharp
  simp only [Rat.div_def]
  grind

theorem K1starSharp_pos {n0 a : Rat} (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) :
    0 < K1starSharp n0 a := by
  unfold K1starSharp
  apply rat_div_pos
  · exact Rat.mul_pos hn0 (rat_sq_pos (by grind))
  · exact Rat.mul_pos (by decide) (by grind)

theorem K1star_lt_sharp {n0 a : Rat} (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) :
    K1star n0 a < K1starSharp n0 a := by
  have h4 := four_mul_K1star (n0 := n0) (a := a) (by grind : 1 + a ≠ 0)
  have hpos : 0 < K1starSharp n0 a := K1starSharp_pos hn0 ha0 ha1
  have hposold : 0 < K1star n0 a := by
    unfold K1star
    apply rat_div_pos
    · exact Rat.mul_pos hn0 (rat_sq_pos (by grind))
    · exact Rat.mul_pos (by decide) (by grind)
  grind

/-- Boundary-stationarity algebraic equivalence: the stationary condition
`n0 (1-a)^2 = 2 K1 (1+a)((1+a)+(1-a))` is exactly `K1 = K1starSharp`. -/
theorem lead_boundary_stationary_iff (n0 K1 a : Rat) (h1a : 1 + a ≠ 0) :
    n0 * (1 - a) ^ 2 = 2 * K1 * (1 + a) * ((1 + a) + (1 - a)) ↔
      K1 = K1starSharp n0 a := by
  unfold K1starSharp
  constructor
  · intro h
    have h' : n0 * (1 - a) ^ 2 = 4 * K1 * (1 + a) := by grind
    simp only [Rat.div_def]
    grind
  · intro h
    rw [h]
    simp only [Rat.div_def]
    grind

/-- The leading-exponent interior optimizer equation `n0 m^2 = 2 K1 u0 (u0+m)`
has at most one positive solution. -/
theorem lead_stationary_unique {n0 K1 u0 m1 m2 : Rat} (hn0 : 0 < n0)
    (_hK1 : 0 ≤ K1) (hu0 : 0 < u0) (hm1 : 0 < m1) (hm2 : 0 < m2)
    (h1 : n0 * m1 ^ 2 = 2 * K1 * u0 * (u0 + m1))
    (h2 : n0 * m2 ^ 2 = 2 * K1 * u0 * (u0 + m2)) :
    m1 = m2 := by
  by_cases hEq : m1 = m2
  · exact hEq
  · exfalso
    have hsub : (m1 - m2) * (n0 * (m1 + m2) - 2 * K1 * u0) = 0 := by grind
    have hposdiff : m1 - m2 ≠ 0 := by intro hz; apply hEq; grind
    have hsum : n0 * (m1 + m2) = 2 * K1 * u0 := by
      rcases Rat.mul_eq_zero.mp hsub with h | h
      · exact absurd h hposdiff
      · grind
    have hinner_pos : 0 < (m1 + m2) * (u0 + m1) - m1 ^ 2 := by
      have h1p : 0 < m1 * u0 := Rat.mul_pos hm1 hu0
      have h2p : 0 < m2 * u0 := Rat.mul_pos hm2 hu0
      have h3p : 0 < m2 * m1 := Rat.mul_pos hm2 hm1
      have hrew : (m1 + m2) * (u0 + m1) - m1 ^ 2 =
          m1 * u0 + m2 * u0 + m2 * m1 := by grind
      rw [hrew]
      grind
    have hprod_pos : 0 < n0 * ((m1 + m2) * (u0 + m1) - m1 ^ 2) :=
      Rat.mul_pos hn0 hinner_pos
    have hzero : n0 * ((m1 + m2) * (u0 + m1) - m1 ^ 2) = 0 := by
      have htmp : n0 * ((m1 + m2) * (u0 + m1)) = n0 * m1 ^ 2 := by
        calc n0 * ((m1 + m2) * (u0 + m1))
            = (n0 * (m1 + m2)) * (u0 + m1) := by grind
          _ = (2 * K1 * u0) * (u0 + m1) := by rw [hsum]
          _ = n0 * m1 ^ 2 := h1.symm
      grind
    grind

/-! ## Exact finite-n rigorous-bound switch and rational bracket -/

/-- Finite-`n` rigorous-bound parameter `C = 2 K1/n0 + 8 K1^2/(3 n0^2)`. -/
def rigC (n0 K1 : Rat) : Rat :=
  2 * K1 / n0 + 8 * K1 ^ 2 / (3 * n0 ^ 2)

/-- Boundary polynomial `16 K1^2 + 12 n0 K1 - 3 n0^2`. -/
def bdPoly (n0 K1 : Rat) : Rat :=
  16 * K1 ^ 2 + 12 * n0 * K1 - 3 * n0 ^ 2

theorem rigC_half_iff (n0 K1 : Rat) (hn0 : n0 ≠ 0) :
    rigC n0 K1 = 1 / 2 ↔ bdPoly n0 K1 = 0 := by
  unfold rigC bdPoly
  simp only [Rat.div_def]
  constructor <;> intro h <;> grind

theorem bdPoly_lt_of_lt {n0 K1 K2 : Rat} (hn0 : 0 < n0) (h0 : 0 ≤ K1)
    (h12 : K1 < K2) : bdPoly n0 K1 < bdPoly n0 K2 := by
  unfold bdPoly
  have hdiff : 16 * K2 ^ 2 + 12 * n0 * K2 - 3 * n0 ^ 2 -
      (16 * K1 ^ 2 + 12 * n0 * K1 - 3 * n0 ^ 2) =
      (K2 - K1) * (16 * (K1 + K2) + 12 * n0) := by grind
  have hpos : 0 < (K2 - K1) * (16 * (K1 + K2) + 12 * n0) := by
    apply Rat.mul_pos (by grind)
    have hK2 : 0 ≤ K2 := by grind
    have hsum : 0 ≤ K1 + K2 := by grind
    have h1 : 0 ≤ 16 * (K1 + K2) := Rat.mul_nonneg (by decide) hsum
    have h2 : 0 < 12 * n0 := Rat.mul_pos (by decide) hn0
    grind
  grind

theorem bdPoly_at_quarter {n0 : Rat} : bdPoly n0 (n0 / 4) = n0 ^ 2 := by
  unfold bdPoly
  simp only [Rat.div_def]
  grind

theorem bdRoot_lt_leading {n0 K1 : Rat} (hn0 : 0 < n0) (_hK1 : 0 ≤ K1)
    (hroot : bdPoly n0 K1 = 0) : K1 < n0 / 4 := by
  by_cases h : K1 < n0 / 4
  · exact h
  · exfalso
    have hle : n0 / 4 ≤ K1 := by grind
    have hquarter_nonneg : 0 ≤ n0 / 4 := by
      have : 0 < n0 / 4 := rat_div_pos hn0 (by decide)
      grind
    have hmono : bdPoly n0 (n0 / 4) ≤ bdPoly n0 K1 := by
      by_cases heq : K1 = n0 / 4
      · rw [heq]
        exact Rat.le_refl
      · have hlt : n0 / 4 < K1 := by grind
        exact Rat.le_of_lt (bdPoly_lt_of_lt hn0 hquarter_nonneg hlt)
    rw [hroot, bdPoly_at_quarter] at hmono
    have hsqpos : 0 < n0 ^ 2 := rat_sq_pos hn0
    grind

theorem bdPoly_two_lo : bdPoly 2 (79 / 200) < 0 := by
  unfold bdPoly
  simp only [Rat.div_def]
  grind

theorem bdPoly_two_hi : 0 < bdPoly 2 (99 / 250) := by
  unfold bdPoly
  simp only [Rat.div_def]
  grind

/-- Any nonnegative rational root of the `n0 = 2` boundary quadratic lies in
the certified bracket `(79/200, 99/250)`; the decimal root is `0.3956439...`. -/
theorem bdRoot_two_bracket {K1 : Rat} (hK1 : 0 ≤ K1) (hroot : bdPoly 2 K1 = 0) :
    79 / 200 < K1 ∧ K1 < 99 / 250 := by
  constructor
  · by_cases h : 79 / 200 < K1
    · exact h
    · exfalso
      have hle : K1 ≤ 79 / 200 := by grind
      have hmono : bdPoly 2 K1 ≤ bdPoly 2 (79 / 200) := by
        by_cases heq : K1 = 79 / 200
        · rw [heq]
          exact Rat.le_refl
        · have hlt : K1 < 79 / 200 := by grind
          exact Rat.le_of_lt (bdPoly_lt_of_lt (by decide) hK1 hlt)
      rw [hroot] at hmono
      have hlo := bdPoly_two_lo
      grind
  · by_cases h : K1 < 99 / 250
    · exact h
    · exfalso
      have hle : 99 / 250 ≤ K1 := by grind
      have hmono : bdPoly 2 (99 / 250) ≤ bdPoly 2 K1 := by
        by_cases heq : K1 = 99 / 250
        · rw [heq]
          exact Rat.le_refl
        · have hlt : 99 / 250 < K1 := by grind
          exact Rat.le_of_lt (bdPoly_lt_of_lt (by decide)
            (by simp only [Rat.div_def]; grind) hlt)
      rw [hroot] at hmono
      have hhi := bdPoly_two_hi
      grind

/-! ## Single-edge Hermite sector leakage bound and erratum witness -/

/-- `q(p) = p (1-p)`, maximized at `p = 1/2` with value `1/4`. -/
def sectorQ (p : Rat) : Rat := p * (1 - p)

/-- Rational sector leakage function `kappa = q delta^2/(1 + delta + q delta^2)`. -/
def sectorKappaQ (q delta : Rat) : Rat :=
  q * delta ^ 2 / (1 + delta + q * delta ^ 2)

/-- Single-edge Hermite sector leakage in the variable `p`. -/
def sectorKappa (p delta : Rat) : Rat := sectorKappaQ (sectorQ p) delta

theorem sectorQ_le_quarter (p : Rat) : sectorQ p ≤ 1 / 4 := by
  unfold sectorQ
  have hsq : 0 ≤ (p - 1 / 2) ^ 2 := rat_sq_nonneg (p - 1 / 2)
  have hid : 1 / 4 - p * (1 - p) = (p - 1 / 2) ^ 2 := by grind
  grind

theorem sectorQ_nonneg {p : Rat} (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ sectorQ p := by
  unfold sectorQ
  exact Rat.mul_nonneg h0 (by grind)

theorem sectorQ_half : sectorQ (1 / 2) = 1 / 4 := by
  unfold sectorQ
  simp only [Rat.div_def]
  grind

theorem sectorKappaQ_mono {q q' delta : Rat} (hq : 0 ≤ q) (hqq : q ≤ q')
    (hdelta : 0 < delta) : sectorKappaQ q delta ≤ sectorKappaQ q' delta := by
  unfold sectorKappaQ
  have hd : 0 < 1 + delta + q * delta ^ 2 := by
    have hqδ : 0 ≤ q * delta ^ 2 := Rat.mul_nonneg hq (rat_sq_nonneg delta)
    grind
  have hd' : 0 < 1 + delta + q' * delta ^ 2 := by
    have hqδ : 0 ≤ q' * delta ^ 2 := Rat.mul_nonneg (by grind) (rat_sq_nonneg delta)
    grind
  rw [rat_div_le_iff hd]
  have hmul : q' * delta ^ 2 / (1 + delta + q' * delta ^ 2) * (1 + delta + q * delta ^ 2) =
      q' * delta ^ 2 * (1 + delta + q * delta ^ 2) / (1 + delta + q' * delta ^ 2) := by
    simp only [Rat.div_def]
    grind
  rw [hmul, rat_le_div_iff hd']
  have hdiff : q' * delta ^ 2 * (1 + delta + q * delta ^ 2) -
      q * delta ^ 2 * (1 + delta + q' * delta ^ 2) =
      (q' - q) * delta ^ 2 * (1 + delta) := by grind
  have hnon : 0 ≤ (q' - q) * delta ^ 2 * (1 + delta) := by
    apply Rat.mul_nonneg
    · exact Rat.mul_nonneg (by grind) (rat_sq_nonneg delta)
    · grind
  grind

theorem sectorKappa_le {p delta : Rat} (h0 : 0 ≤ p) (h1 : p ≤ 1) (hd : 0 < delta) :
    sectorKappa p delta ≤ sectorKappa (1 / 2) delta := by
  unfold sectorKappa
  have hq := sectorQ_nonneg h0 h1
  have hqle := sectorQ_le_quarter p
  rw [sectorQ_half]
  exact sectorKappaQ_mono hq hqle hd

theorem sectorKappa_half_eq (delta : Rat) :
    sectorKappa (1 / 2) delta = delta ^ 2 / (4 + 4 * delta + delta ^ 2) := by
  unfold sectorKappa sectorKappaQ sectorQ
  simp only [Rat.div_def]
  grind

/-- Exact single-edge maximum at `p = 1/2` and `delta = 1/(2n)`:
`kappa = 1/(16 n^2 + 8 n + 1)`. -/
theorem sectorKappa_erratum {n : Rat} (hn : 0 < n) :
    sectorKappa (1 / 2) (1 / (2 * n)) = 1 / (16 * n ^ 2 + 8 * n + 1) := by
  rw [sectorKappa_half_eq]
  have hn0 : n ≠ 0 := Rat.ne_of_gt hn
  simp only [Rat.div_def]
  grind

theorem sectorKappa_square_form {n : Rat} (hn : 0 < n) :
    sectorKappa (1 / 2) (1 / (2 * n)) = 1 / (4 * n + 1) ^ 2 := by
  rw [sectorKappa_erratum hn]
  simp only [Rat.div_def]
  grind

theorem sectorKappa_le_n {n : Rat} (hn : 0 < n) :
    sectorKappa (1 / 2) (1 / (2 * n)) ≤ 1 / (16 * n ^ 2) := by
  rw [sectorKappa_erratum hn]
  have hd1 : 0 < 16 * n ^ 2 := Rat.mul_pos (by decide) (rat_sq_pos hn)
  have hle : 16 * n ^ 2 ≤ 16 * n ^ 2 + 8 * n + 1 := by
    have h8 : 0 < 8 * n := Rat.mul_pos (by decide) hn
    grind
  have h := rat_div_le_div_left (a := (1 : Rat)) (c := 16 * n ^ 2)
    (b := 16 * n ^ 2 + 8 * n + 1) (by decide) hd1 hle
  exact h

/-- Formal counterexample to the mis-typed intermediate formula
`1/((n')^2 + 2 n' + 1)` at `n' = 2n = 4`: the true value is `1/81`, while
that expression evaluates to `1/25`. -/
theorem sector_erratum_witness :
    sectorKappa (1 / 2) (1 / 4) = 1 / 81 ∧ (1 : Rat) / 81 ≠ 1 / 25 := by
  constructor
  · have h := sectorKappa_erratum (n := (2 : Rat)) (by decide)
    have harg : (1 : Rat) / (2 * 2) = 1 / 4 := by
      simp only [Rat.div_def]; grind
    have hpow : (2 : Rat) ^ 2 = 4 := by decide
    rw [← harg]
    rw [hpow] at h
    have hval : (16 : Rat) * 4 + 8 * 2 + 1 = 81 := by grind
    simpa [hval] using h
  · simp only [Rat.div_def]
    grind

/-! ## Concrete calibrations -/

theorem example_sharpCB_eq : sharpCB 0 (1 / 2) 2 2 1 = 5 / 3 := by
  unfold sharpCB sharpCB_r
  simp only [Rat.div_def]
  grind

theorem example_oldCB_eq : oldCB 0 (1 / 2) 2 1 2 = 7 / 2 := by
  unfold oldCB
  simp only [Rat.div_def]
  grind

theorem example_sharp_le_old : sharpCB 0 (1 / 2) 2 2 1 ≤ oldCB 0 (1 / 2) 2 1 2 := by
  rw [example_sharpCB_eq, example_oldCB_eq]
  simp only [Rat.div_def]
  grind

theorem example_K1starSharp_two_zero : K1starSharp 2 0 = 1 / 2 := by
  unfold K1starSharp
  simp only [Rat.div_def]
  grind

theorem example_K1star_old_two_zero : K1star 2 0 = 1 / 8 := by
  unfold K1star
  simp only [Rat.div_def]
  grind

/-- Exact rational extremizer block `(A,C,D,Bc) = (1, 1/3, 10/9, 11/10)`. -/
def calBlock : Block2 := { A := 1, C := 1 / 3, D := 10 / 9 }

theorem calBlock_alpha : calBlock.alpha = 1 := by
  unfold calBlock Block2.alpha Block2.S
  simp only [Rat.div_def]
  grind

theorem calBlock_kappa : calBlock.kappa = 1 / 10 := by
  unfold calBlock Block2.kappa
  simp only [Rat.div_def]
  grind

theorem calBlock_beta0 : calBlock.beta0 (11 / 10) = 11 / 10 := by
  unfold calBlock Block2.beta0
  simp only [Rat.div_def]
  grind

theorem calBlock_frontier :
    calBlock.beta (11 / 10) +
        calBlock.deltaSq (11 / 10) / ((4 / 3) - calBlock.alpha) =
      sharpCB 1 1 10 (4 / 3) (1 / 3) := by
  unfold calBlock Block2.beta Block2.deltaSq Block2.alpha Block2.S
  unfold sharpCB sharpCB_r
  simp only [Rat.div_def]
  grind

theorem calBlock_frontier_value :
    sharpCB 1 1 10 (4 / 3) (1 / 3) = 143 / 90 := by
  unfold sharpCB sharpCB_r
  simp only [Rat.div_def]
  grind

theorem calBlock_gram : calBlock.gramPSD (11 / 10) (4 / 3) (143 / 90) := by
  have hD : 0 < calBlock.D := by
    unfold calBlock; simp only [Rat.div_def]; grind
  have hS : 0 < calBlock.S := by
    unfold calBlock Block2.S; simp only [Rat.div_def]; grind
  have hBc : 0 ≤ (11 : Rat) / 10 := by simp only [Rat.div_def]; grind
  have hCA : 0 < (4 : Rat) / 3 := by simp only [Rat.div_def]; grind
  have hCB : 0 < (143 : Rat) / 90 := by simp only [Rat.div_def]; grind
  rw [calBlock.gramPSD_iff_margins hD hS hBc hCA hCB]
  unfold Block2.gramMargins Block2.alpha Block2.beta Block2.deltaSq Block2.S
  unfold calBlock
  simp only [Rat.div_def]
  grind

theorem calBlock_gram_fail : ¬ calBlock.gramPSD (11 / 10) (4 / 3) 1 := by
  have hD : 0 < calBlock.D := by
    unfold calBlock; simp only [Rat.div_def]; grind
  have hS : 0 < calBlock.S := by
    unfold calBlock Block2.S; simp only [Rat.div_def]; grind
  have hBc : 0 ≤ (11 : Rat) / 10 := by simp only [Rat.div_def]; grind
  have hCA : 0 < (4 : Rat) / 3 := by simp only [Rat.div_def]; grind
  have hCB : 0 < (1 : Rat) := by decide
  have hαlt : calBlock.alpha < 4 / 3 := by
    rw [calBlock_alpha]; simp only [Rat.div_def]; grind
  rw [gram_frontier_iff hD hS hBc hCA hCB hαlt]
  rw [calBlock_frontier, calBlock_frontier_value]
  simp only [Rat.div_def]
  grind

end YM.SharpGram
