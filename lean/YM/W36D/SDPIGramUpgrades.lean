import YM.W32D.SDPIGram

/-!
# YM.report.SDPIGramUpgrades

Upgrades to the self-contained rational SDPI/Gram core `YM.report.SDPIGram` (report-77),
collecting the deterministic algebraic upgrades of report-01 (`H2_CROSS`), report-01
(`H2_CROSS_BOUND`), report-24 (`H2_INTERPOLATION`), report-10 (`SDPI_WEAK_UPPER`),
report-112 (`SEAM_TERMS`), and report-05 (`XAVG_DIRECT`).

All statements are over Lean core `Rat`; no Mathlib and no extra logical assumptions.
-/

open YM.W32D
open YM.W32D.Block2

namespace YM.W32D
namespace Block2

/-- Scalar inverse vertical block `alpha_D = ||D^{-1}|| = 1/D`. -/
def alphaD (B : Block2) : Rat := 1 / B.D

/-- Scalar Gram/Schur constant `C_B^Gram(C_A) = beta + deltaSq/(C_A - alpha)`. -/
def gramCB (B : Block2) (Bc CA : Rat) : Rat :=
  B.beta Bc + B.deltaSq Bc / (CA - B.alpha)

/-- Scalar triangle-bound constant `C_B^triangle(C_A) = beta / (1 - alpha/C_A)`. -/
def triangleCB (B : Block2) (Bc CA : Rat) : Rat :=
  B.beta Bc / (1 - B.alpha / CA)

theorem deltaSq_nonneg {B : Block2} {Bc : Rat} (hD : 0 < B.D) (hS : 0 < B.S)
    (hBc : 0 ≤ Bc) : 0 ≤ B.deltaSq Bc := by
  rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
  exact Rat.mul_nonneg
    (Rat.mul_nonneg (Rat.le_of_lt (B.alpha_pos hD hS))
      (B.beta_nonneg hD hS hBc))
    (B.kappa_nonneg hD hS)

/-- **report-01 sharpened cross/leakage identity (scalar block)**:
`deltaSq = alpha_D * beta_0 * kappa / (1 - kappa)^2`. -/
theorem deltaSq_eq_sharp {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) (Bc : Rat) :
    B.deltaSq Bc =
      (B.alphaD * B.beta0 Bc * B.kappa) / (1 - B.kappa) ^ 2 := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hk : 0 < 1 - B.kappa := by
    have := B.kappa_lt_one hD hS
    grind
  have hkne : 0 < (1 - B.kappa) ^ 2 := rat_sq_pos hk
  have hk2ne : (1 - B.kappa) ^ 2 ≠ 0 := Rat.ne_of_gt hkne
  unfold Block2.deltaSq Block2.alphaD Block2.beta0 Block2.kappa Block2.S
  simp only [rat_pow_two, Rat.div_def]
  grind

/-- The sharpened scalar expression also equals `alpha * beta * kappa` (the
exact report-01 identity in scalar blocks). -/
theorem sharp_eq_alpha_beta_kappa {B : Block2}
    (hD : 0 < B.D) (hS : 0 < B.S) (Bc : Rat) :
    (B.alphaD * B.beta0 Bc * B.kappa) / (1 - B.kappa) ^ 2 =
      B.alpha * B.beta Bc * B.kappa := by
  rw [← B.deltaSq_eq_sharp hD hS Bc]
  exact B.deltaSq_eq_alpha_beta_kappa hD hS Bc

/-- report-01 comparison (1.4): the sharpened bound is no larger than the report-01
reduction bound for nonnegative `Bc`. -/
theorem sharp_le_old {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) (Bc : Rat)
    (hBc : 0 ≤ Bc) :
    (B.alphaD * B.beta0 Bc * B.kappa) / (1 - B.kappa) ^ 2 ≤
      B.alpha * B.beta Bc * B.kappa / (1 - B.kappa) := by
  rw [B.sharp_eq_alpha_beta_kappa hD hS Bc]
  have hold := B.deltaSq_le_reduction hD hS hBc
  rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc] at hold
  exact hold

/-- report-01 Lemma 2 lower equivalence (scalar block): if `beta0 >= c0` and
`D <= tau`, then `deltaSq >= (c0/tau) * kappa`. -/
theorem deltaSq_ge_of_beta0_ge {B : Block2} {Bc c0 tau : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hc0 : 0 ≤ c0) (hβ : c0 ≤ B.beta0 Bc) (hτ : B.D ≤ tau) :
    c0 / tau * B.kappa ≤ B.deltaSq Bc := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hk0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hk1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have h1k : 0 < 1 - B.kappa := by grind
  have htau : 0 < tau := by grind
  have hβ0 : 0 ≤ B.beta0 Bc := rat_div_nonneg hBc hA
  have hβnon : 0 ≤ B.beta0 Bc := hβ0
  rw [B.deltaSq_eq_sharp hD hS Bc]
  -- `1/(1-k)^2 >= 1`
  have hk2pos : 0 < (1 - B.kappa) ^ 2 := rat_sq_pos h1k
  have h1k_le : 1 - B.kappa ≤ 1 := by grind
  have hsq_le : (1 - B.kappa) ^ 2 ≤ 1 := by
    rw [rat_pow_two]
    have hnon : 0 ≤ 1 - B.kappa := Rat.le_of_lt h1k
    calc
      (1 - B.kappa) * (1 - B.kappa) ≤ (1 - B.kappa) * 1 :=
        Rat.mul_le_mul_of_nonneg_left h1k_le hnon
      _ = 1 - B.kappa := Rat.mul_one _
      _ ≤ 1 := h1k_le
  have hinv_ge : 1 ≤ 1 / (1 - B.kappa) ^ 2 := by
    rw [rat_le_div_iff hk2pos, Rat.one_mul]
    exact hsq_le
  have had : 0 ≤ B.alphaD := by
    unfold Block2.alphaD
    exact rat_div_nonneg (by grind : (0 : Rat) ≤ 1) hD
  have hDinv : 1 / tau ≤ B.alphaD := by
    unfold Block2.alphaD
    exact rat_div_le_div_left (by grind : (0 : Rat) ≤ 1) hD hτ
  have hc0tau : c0 / tau ≤ B.alphaD * B.beta0 Bc := by
    calc
      c0 / tau = c0 * (1 / tau) := by simp only [Rat.div_def]; grind
      _ ≤ c0 * B.alphaD := Rat.mul_le_mul_of_nonneg_left hDinv hc0
      _ ≤ B.beta0 Bc * B.alphaD := Rat.mul_le_mul_of_nonneg_right hβ had
      _ = B.alphaD * B.beta0 Bc := Rat.mul_comm _ _
  have hbase : c0 / tau * B.kappa ≤ B.alphaD * B.beta0 Bc * B.kappa :=
    Rat.mul_le_mul_of_nonneg_right hc0tau hk0
  have hp0 : 0 ≤ B.alphaD * B.beta0 Bc * B.kappa :=
    Rat.mul_nonneg (Rat.mul_nonneg had hβ0) hk0
  have hp_le : B.alphaD * B.beta0 Bc * B.kappa ≤
      (B.alphaD * B.beta0 Bc * B.kappa) / (1 - B.kappa) ^ 2 := by
    rw [rat_le_div_iff hk2pos]
    calc
      (B.alphaD * B.beta0 Bc * B.kappa) * (1 - B.kappa) ^ 2
          ≤ (B.alphaD * B.beta0 Bc * B.kappa) * 1 :=
            Rat.mul_le_mul_of_nonneg_left hsq_le hp0
      _ = B.alphaD * B.beta0 Bc * B.kappa := Rat.mul_one _
  exact Rat.le_trans hbase hp_le

/-- **Exact scalar Schur/Gram threshold** (report-24 / report-01 scalar form):
for `C_A > alpha`, the Gram PSD criterion is equivalent to
`C_B >= C_B^Gram(C_A) = beta + deltaSq/(C_A - alpha)`. -/
theorem gramPSD_iff_gramCB {B : Block2} {Bc CA CB : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : B.alpha < CA) (hCB : 0 < CB) :
    B.gramPSD Bc CA CB ↔ B.gramCB Bc CA ≤ CB := by
  have hApos := B.alpha_pos hD hS
  have hCApos : 0 < CA := by grind
  have hdiffpos : 0 < CA - B.alpha := by grind
  have hδ0 := B.deltaSq_nonneg hD hS hBc
  have hmarg := B.gramPSD_iff_margins (Bc := Bc) (CA := CA) (CB := CB)
    hD hS hBc hCApos hCB
  constructor
  · intro h
    have hmg := hmarg.mp h
    unfold Block2.gramMargins at hmg
    rcases hmg with ⟨hαle, hβle, hδle⟩
    have hδle' : B.deltaSq Bc ≤ (CB - B.beta Bc) * (CA - B.alpha) := by
      rw [Rat.mul_comm (CB - B.beta Bc) (CA - B.alpha)]
      exact hδle
    have hq : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc :=
      (rat_div_le_iff hdiffpos).mpr hδle'
    unfold Block2.gramCB
    grind
  · intro hle
    unfold Block2.gramCB at hle
    have hq0 : 0 ≤ B.deltaSq Bc / (CA - B.alpha) := rat_div_nonneg hδ0 hdiffpos
    have hβle : B.beta Bc ≤ CB := by grind
    have hqle : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc := by grind
    have hδle : B.deltaSq Bc ≤ (CB - B.beta Bc) * (CA - B.alpha) :=
      (rat_div_le_iff hdiffpos).mp hqle
    have hδle' : B.deltaSq Bc ≤ (CA - B.alpha) * (CB - B.beta Bc) := by
      rw [Rat.mul_comm (CA - B.alpha) (CB - B.beta Bc)]
      exact hδle
    apply hmarg.mpr
    unfold Block2.gramMargins
    exact ⟨Rat.le_of_lt hCA, hβle, hδle'⟩

/-- Conditional Gram constant bound (report-24 (0.12)-(0.13) scalar form):
`alpha <= CA0 - m`, `beta <= 1 + K1/n`, `deltaSq <= m K2/n` imply
`C_B^Gram(CA0) <= 1 + (K1 + K2)/n`. -/
theorem gramCB_le_of_margin {B : Block2} {Bc CA0 m K1 K2 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (_hn : 0 < n) (_hK1 : 0 ≤ K1) (_hK2 : 0 ≤ K2)
    (hα : B.alpha ≤ CA0 - m)
    (hβ : B.beta Bc ≤ 1 + K1 / n)
    (hδ : B.deltaSq Bc ≤ m * K2 / n) :
    B.gramCB Bc CA0 ≤ 1 + (K1 + K2) / n := by
  have hα0 : 0 ≤ B.alpha := Rat.le_of_lt (B.alpha_pos hD hS)
  have hdiff : m ≤ CA0 - B.alpha := by grind
  have hdiffpos : 0 < CA0 - B.alpha := by grind
  have hδ0 := B.deltaSq_nonneg hD hS hBc
  have hterm1 : B.deltaSq Bc / (CA0 - B.alpha) ≤ B.deltaSq Bc / m :=
    rat_div_le_div_left hδ0 hm hdiff
  have hterm2 : B.deltaSq Bc / m ≤ K2 / n := by
    rw [rat_div_le_iff hm]
    have hδ' : B.deltaSq Bc ≤ m * (K2 / n) := by
      have heq : m * K2 / n = m * (K2 / n) := by simp only [Rat.div_def]; grind
      rwa [heq] at hδ
    rw [Rat.mul_comm (K2 / n) m]
    exact hδ'
  have hterm : B.deltaSq Bc / (CA0 - B.alpha) ≤ K2 / n :=
    Rat.le_trans hterm1 hterm2
  have hsum : B.beta Bc + B.deltaSq Bc / (CA0 - B.alpha) ≤
      (1 + K1 / n) + K2 / n := by
    grind
  have heq : (1 + K1 / n) + K2 / n = 1 + (K1 + K2) / n := by
    simp only [Rat.div_def]; grind
  rw [← heq]
  exact hsum

/-- **Conditional positive theorem** (report-24 / report-01): under the three scalar
hypotheses with uniform margin `m`, `C_B = 1 + (K1+K2)/n` gives Gram at `C_A = CA0`. -/
theorem conditional_H2_constants {B : Block2} {Bc CA0 m K1 K2 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hn : 0 < n) (hK1 : 0 ≤ K1) (hK2 : 0 ≤ K2)
    (hα : B.alpha ≤ CA0 - m)
    (hβ : B.beta Bc ≤ 1 + K1 / n)
    (hδ : B.deltaSq Bc ≤ m * K2 / n) :
    B.gramPSD Bc CA0 (1 + (K1 + K2) / n) := by
  have hCA : B.alpha < CA0 := by
    have := Rat.le_of_lt (B.alpha_pos hD hS)
    grind
  have hnum : 0 ≤ K1 + K2 := by grind
  have hq : 0 ≤ (K1 + K2) / n := rat_div_nonneg hnum hn
  have hCBpos : 0 < 1 + (K1 + K2) / n := by grind
  rw [B.gramPSD_iff_gramCB hD hS hBc hCA hCBpos]
  exact B.gramCB_le_of_margin hD hS hBc hm hn hK1 hK2 hα hβ hδ

/-- Elementary endpoint bound `deltaSq <= alpha * beta`. -/
theorem deltaSq_le_alpha_beta {B : Block2} {Bc : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc) :
    B.deltaSq Bc ≤ B.alpha * B.beta Bc := by
  rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
  have hα := Rat.le_of_lt (B.alpha_pos hD hS)
  have hβ := B.beta_nonneg hD hS hBc
  have hk := B.kappa_nonneg hD hS
  have hk1 : B.kappa ≤ 1 := Rat.le_of_lt (B.kappa_lt_one hD hS)
  have hnn : 0 ≤ B.alpha * B.beta Bc := Rat.mul_nonneg hα hβ
  calc
    B.alpha * B.beta Bc * B.kappa ≤ B.alpha * B.beta Bc * 1 :=
      Rat.mul_le_mul_of_nonneg_left hk1 hnn
    _ = B.alpha * B.beta Bc := Rat.mul_one _

/-- Gram bound is no larger than the triangle bound (report-01 / H2_INTERPOLATION). -/
theorem gramCB_le_triangle {B : Block2} {Bc CA : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc) (hCA : B.alpha < CA) :
    B.gramCB Bc CA ≤ B.triangleCB Bc CA := by
  have hApos := B.alpha_pos hD hS
  have hCApos : 0 < CA := by grind
  have hdiff : 0 < CA - B.alpha := by grind
  have hδ := B.deltaSq_le_alpha_beta hD hS hBc
  have hdiv : B.deltaSq Bc / (CA - B.alpha) ≤
      B.alpha * B.beta Bc / (CA - B.alpha) := rat_div_le_div_right hδ hdiff
  have hsum : B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤
      B.beta Bc + B.alpha * B.beta Bc / (CA - B.alpha) := by
    grind
  have htri_pos : 0 < 1 - B.alpha / CA := by
    have hEq : 1 - B.alpha / CA = (CA - B.alpha) / CA := by
      simp only [Rat.div_def]; grind
    rw [hEq]
    exact rat_div_pos hdiff hCApos
  have htri_ne : 1 - B.alpha / CA ≠ 0 := Rat.ne_of_gt htri_pos
  have heq : B.beta Bc + B.alpha * B.beta Bc / (CA - B.alpha) =
      B.triangleCB Bc CA := by
    unfold Block2.triangleCB
    simp only [Rat.div_def]
    grind
  rw [← heq]
  unfold Block2.gramCB
  exact hsum

/-- Triangle criterion suffices for Gram. -/
theorem gramPSD_of_triangle {B : Block2} {Bc CA CB : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : B.alpha < CA) (hCB : 0 < CB)
    (htri : B.triangleCB Bc CA ≤ CB) : B.gramPSD Bc CA CB := by
  rw [B.gramPSD_iff_gramCB hD hS hBc hCA hCB]
  exact Rat.le_trans (B.gramCB_le_triangle hD hS hBc hCA) htri

/-- Exact scalar calibration `gramCB` at the report-01 block `(5,1,3)`, `Bc=2`,
`CA=1`: `C_B^Gram = 4/9`. -/
theorem calibration_gramCB :
    (Block2.mk 5 1 3).gramCB 2 1 = 4 / 9 := by
  unfold Block2.gramCB Block2.beta Block2.deltaSq Block2.alpha Block2.S
  simp only [Rat.div_def]
  grind

end Block2
end YM.W32D

namespace YM.W36D
open YM.W32D
open YM.W32D.Block2

/-! ## Exact rational certificates for the upgraded bounds -/

/-- report-01 scalar interpolation family at `x = 1/4`: `T_x = (1-x)^{-1}[[1, sqrt x],
[sqrt x, 1]]` (coarse first), `B_c = 1`. -/
def sxBlock : Block2 := Block2.mk (4 / 3) (2 / 3) (4 / 3)

theorem sx_alpha : sxBlock.alpha = 1 := by
  unfold sxBlock Block2.alpha Block2.S
  simp only [Rat.div_def]; grind

theorem sx_beta : sxBlock.beta 1 = 1 := by
  unfold sxBlock Block2.beta Block2.S
  simp only [Rat.div_def]; grind

theorem sx_kappa : sxBlock.kappa = 1 / 4 := by
  unfold sxBlock Block2.kappa
  simp only [rat_pow_two, Rat.div_def]; grind

theorem sx_alphaD : sxBlock.alphaD = 3 / 4 := by
  unfold sxBlock Block2.alphaD
  simp only [Rat.div_def]; grind

theorem sx_beta0 : sxBlock.beta0 1 = 3 / 4 := by
  unfold sxBlock Block2.beta0
  simp only [Rat.div_def]; grind

theorem sx_deltaSq : sxBlock.deltaSq 1 = 1 / 4 := by
  unfold sxBlock Block2.deltaSq Block2.S
  simp only [rat_pow_two, Rat.div_def]; grind

/-- At `x = 1/4`, the report-01 sharp expression equals `deltaSq = x` exactly. -/
theorem sx_sharp_eq :
    (sxBlock.alphaD * sxBlock.beta0 1 * sxBlock.kappa) /
      (1 - sxBlock.kappa) ^ 2 = 1 / 4 := by
  rw [sx_alphaD, sx_beta0, sx_kappa]
  simp only [rat_pow_two, Rat.div_def]; grind

/-- The report-01 reduction bound is strictly loose on the same family:
`old = x/(1-x) = 1/3 > 1/4 = deltaSq`. -/
theorem sx_old_loose :
    (1 / 4 : Rat) <
      sxBlock.alpha * sxBlock.beta 1 * sxBlock.kappa / (1 - sxBlock.kappa) := by
  rw [sx_alpha, sx_beta, sx_kappa]
  simp only [Rat.div_def]; grind

/-- report-01 normalized `2 x 2` counterexample block:
`T = [[3/10, 1/5], [1/5, 4/5]]`, `Bc = 1/4`. -/
def ceBlock : Block2 := Block2.mk (3 / 10) (1 / 5) (4 / 5)

theorem ce_alpha : ceBlock.alpha = 3 / 2 := by
  unfold ceBlock Block2.alpha Block2.S
  simp only [rat_pow_two, Rat.div_def]; grind

theorem ce_beta : ceBlock.beta (1 / 4) = 1 := by
  unfold ceBlock Block2.beta Block2.S
  simp only [rat_pow_two, Rat.div_def]; grind

theorem ce_deltaSq : ceBlock.deltaSq (1 / 4) = 1 / 4 := by
  unfold ceBlock Block2.deltaSq Block2.S
  simp only [rat_pow_two, Rat.div_def]; grind

theorem ce_kappa : ceBlock.kappa = 1 / 6 := by
  unfold ceBlock Block2.kappa
  simp only [rat_pow_two, Rat.div_def]; grind

theorem ce_beta0 : ceBlock.beta0 (1 / 4) = 5 / 6 := by
  unfold ceBlock Block2.beta0
  simp only [Rat.div_def]; grind

theorem ce_S : ceBlock.S = 1 / 4 := by
  unfold ceBlock Block2.S
  simp only [rat_pow_two, Rat.div_def]; grind

theorem ce_D_pos : 0 < ceBlock.D := by unfold ceBlock; grind

theorem ce_S_pos : 0 < ceBlock.S := by rw [ce_S]; grind

theorem ce_gramCB_two : ceBlock.gramCB (1 / 4) 2 = 3 / 2 := by
  unfold Block2.gramCB
  rw [ce_beta, ce_deltaSq, ce_alpha]
  simp only [Rat.div_def]; grind

/-- Exact Schur/Gram threshold for the report-01 block at `CA = 2`:
`Gram(2, CB) <-> 3/2 <= CB`. -/
theorem ce_gram_threshold (CB : Rat) (hCB : 0 < CB) :
    ceBlock.gramPSD (1 / 4) 2 CB ↔ (3 / 2 : Rat) ≤ CB := by
  have hCA : ceBlock.alpha < 2 := by rw [ce_alpha]; grind
  have hBc : (0 : Rat) ≤ 1 / 4 := by grind
  rw [ceBlock.gramPSD_iff_gramCB ce_D_pos ce_S_pos hBc hCA hCB, ce_gramCB_two]

theorem ce_gram_at_two : ceBlock.gramPSD (1 / 4) 2 (3 / 2) :=
  (ce_gram_threshold (3 / 2) (by grind)).mpr (by grind)

theorem ce_not_gram_at_one : ¬ ceBlock.gramPSD (1 / 4) 2 1 := by
  have h := (ce_gram_threshold 1 (by grind)).mp
  intro hg
  have hle := h hg
  grind

/-! ## Reflection-positive Gaussian constant-sector certificate (report-01 (0.8)) -/

/-- `Bc = E = 1/31` in the RP Gaussian constant sector. -/
def rpBc : Rat := 1 / 31

/-- `S = A - C^2/D` for the RP constant sector. -/
def rpS (rho : Rat) : Rat := rpA rho - rpCsq rho / rpD rho

/-- Exact scalar `deltaSq = Bc C^2/(D^2 S^2)` expressed using `C^2 = rpCsq`. -/
def rpDeltaSq (rho : Rat) : Rat :=
  (rpBc * rpCsq rho) / ((rpD rho) ^ 2 * (rpS rho) ^ 2)

theorem rp_alpha_1_16 : rpA (1 / 16) / (rpD (1 / 16) * rpS (1 / 16)) = 47 / 2 := by
  simp only [rpS, rpA, rpD, rpCsq, rpR, rat_pow_two, Rat.div_def]; grind

theorem rp_beta_1_16 : rpBc / rpS (1 / 16) = 77 / 62 := by
  simp only [rpS, rpBc, rpA, rpD, rpCsq, rpR, rat_pow_two, Rat.div_def]; grind

theorem rp_beta0_1_16 : rpBc / rpA (1 / 16) = 1472 / 1457 := by
  simp only [rpBc, rpA, rpR, Rat.div_def]; grind

theorem rp_deltaSq_1_16 : rpDeltaSq (1 / 16) = 675 / 124 := by
  simp only [rpDeltaSq, rpS, rpBc, rpA, rpD, rpCsq, rpR, rat_pow_two, Rat.div_def]; grind

/-- report-01 sharpened RHS at `rho=1/16` equals `deltaSq = 675/124`. -/
theorem rp_sharp_rhs_1_16 :
    ((1 / rpD (1 / 16)) * (rpBc / rpA (1 / 16)) * rpKappa (1 / 16)) /
      (1 - rpKappa (1 / 16)) ^ 2 = 675 / 124 := by
  simp only [rpBc, rpA, rpD, rpCsq, rpKappa, rpR, rat_pow_two, Rat.div_def]; grind

/-- report-01 old bound evaluates to `2442825/365056` on the RP Gaussian sector. -/
theorem rp_old_bound_1_16 :
    ((47 : Rat) / 2) * ((77 : Rat) / 62) * ((675 : Rat) / 3619) /
      (1 - (675 : Rat) / 3619) = (2442825 : Rat) / 365056 := by
  simp only [Rat.div_def]; grind

theorem rp_old_bound_loose :
    (675 : Rat) / 124 < (2442825 : Rat) / 365056 := by
  simp only [Rat.div_def]; grind

/-! ## Scalar relative-perturbation stability (report-10 (0.1)) -/

/-- Scalar relative bound `P/T <= (a0+epsA)/(1-epsT)` from
`(1-epsT) T0 <= T` and `P <= (a0+epsA) T0`. -/
theorem relative_perturbation_ratio {T T0 P a0 epsT epsA : Rat}
    (hT0 : 0 < T0) (heps : epsT < 1)
    (hT : (1 - epsT) * T0 ≤ T)
    (hP0 : 0 ≤ a0 + epsA)
    (hP : P ≤ (a0 + epsA) * T0) :
    P / T ≤ (a0 + epsA) / (1 - epsT) := by
  have h1e : 0 < 1 - epsT := by grind
  have hden : 0 < (1 - epsT) * T0 := Rat.mul_pos h1e hT0
  have hTpos : 0 < T := by grind
  have hnum_nonneg : 0 ≤ (a0 + epsA) * T0 := Rat.mul_nonneg hP0 (Rat.le_of_lt hT0)
  have hstep1 : P / T ≤ ((a0 + epsA) * T0) / T := rat_div_le_div_right hP hTpos
  have hstep2 : ((a0 + epsA) * T0) / T ≤
      ((a0 + epsA) * T0) / ((1 - epsT) * T0) :=
    rat_div_le_div_left hnum_nonneg hden hT
  have heq : ((a0 + epsA) * T0) / ((1 - epsT) * T0) =
      (a0 + epsA) / (1 - epsT) := by
    have hT0ne : T0 ≠ 0 := Rat.ne_of_gt hT0
    have h1ene : 1 - epsT ≠ 0 := Rat.ne_of_gt h1e
    simp only [Rat.div_def]; grind
  rw [heq] at hstep2
  exact Rat.le_trans hstep1 hstep2

/-- Scalar relative-perturbation lemma (report-10 (0.1)):
`alpha <= (alpha0+epsA)/(1-epsT)`, `beta <= (beta0+epsB)/(1-epsT)`, and
`alpha*beta <= (alpha0+epsA)(beta0+epsB)/(1-epsT)^2`. -/
theorem relative_perturbation_bounds {T T0 P TB alpha0 beta0 epsT epsA epsB : Rat}
    (hT0 : 0 < T0) (heps : epsT < 1)
    (_hP0non : 0 ≤ P) (hTB0non : 0 ≤ TB)
    (hA0 : 0 ≤ alpha0 + epsA) (hB0 : 0 ≤ beta0 + epsB)
    (hT : (1 - epsT) * T0 ≤ T)
    (hP : P ≤ (alpha0 + epsA) * T0)
    (hTB : TB ≤ (beta0 + epsB) * T0) :
    P / T ≤ (alpha0 + epsA) / (1 - epsT) ∧
      TB / T ≤ (beta0 + epsB) / (1 - epsT) ∧
      (P / T) * (TB / T) ≤
        ((alpha0 + epsA) * (beta0 + epsB)) / (1 - epsT) ^ 2 := by
  have hα := relative_perturbation_ratio hT0 heps hT hA0 hP
  have hβ := relative_perturbation_ratio hT0 heps hT hB0 hTB
  refine ⟨hα, hβ, ?_⟩
  have h1e : 0 < 1 - epsT := by grind
  have hden : 0 < (1 - epsT) * T0 := Rat.mul_pos h1e hT0
  have hTpos : 0 < T := by grind
  have hUα0 : 0 ≤ (alpha0 + epsA) / (1 - epsT) := rat_div_nonneg hA0 h1e
  have hTBdiv : 0 ≤ TB / T := rat_div_nonneg hTB0non hTpos
  have hmul1 : (P / T) * (TB / T) ≤
      ((alpha0 + epsA) / (1 - epsT)) * (TB / T) :=
    Rat.mul_le_mul_of_nonneg_right hα hTBdiv
  have hmul2 : ((alpha0 + epsA) / (1 - epsT)) * (TB / T) ≤
      ((alpha0 + epsA) / (1 - epsT)) * ((beta0 + epsB) / (1 - epsT)) :=
    Rat.mul_le_mul_of_nonneg_left hβ hUα0
  have heq : ((alpha0 + epsA) / (1 - epsT)) * ((beta0 + epsB) / (1 - epsT)) =
      ((alpha0 + epsA) * (beta0 + epsB)) / (1 - epsT) ^ 2 := by
    have h1ene : 1 - epsT ≠ 0 := Rat.ne_of_gt h1e
    simp only [Rat.div_def, rat_pow_two]; grind
  rw [heq] at hmul2
  exact Rat.le_trans hmul1 hmul2

/-! ## X_avg scalar consequences and no-bypass arithmetic (report-95, report-05) -/

/-- If `0 <= S <= A` and `S <= eps*A`, then `S/A <= min(eps,1)`
(scalar content of `||S||/||A|| <= eps_X`). -/
theorem xavg_ratio_sandwich {A S eps : Rat} (hA : 0 < A)
    (hSA : S ≤ A) (hX : S ≤ eps * A) :
    S / A ≤ eps ∧ S / A ≤ 1 := by
  constructor
  · rw [rat_div_le_iff hA]; exact hX
  · rw [rat_div_le_iff hA, Rat.one_mul]; exact hSA

/-- report-05 minimal-torus factor identity:
`(2n'+8)^4 / n' = (2 + 8/n')^4 * n'^3`. -/
theorem noBypass_factor_eq (np : Rat) (hnp : np ≠ 0) :
    ((2 * np + 8) ^ 4) / np = (2 + 8 / np) ^ 4 * np ^ 3 := by
  have h2 : 2 * np + 8 = np * (2 + 8 / np) := by
    simp only [Rat.div_def]; grind
  rw [h2]
  have hpow : (np * (2 + 8 / np)) ^ 4 = np ^ 4 * (2 + 8 / np) ^ 4 := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [hpow]
  simp only [Rat.div_def]
  grind

/-- report-05 factor bound: `(2 + 8/n')^4 <= 256` for `n' >= 4`. -/
theorem noBypass_factor_le_256 (np : Rat) (h4 : 4 ≤ np) :
    (2 + 8 / np) ^ 4 ≤ 256 := by
  have hnp : 0 < np := by grind
  have hdivle : 8 / np ≤ 2 := by
    rw [rat_div_le_iff hnp]
    grind
  have hdiv0 : 0 ≤ 8 / np := rat_div_nonneg (by grind) hnp
  have hq0 : 0 ≤ 2 + 8 / np := by grind
  have hq : 2 + 8 / np ≤ 4 := by grind
  have hx1 : (2 + 8 / np) * (2 + 8 / np) ≤ 4 * (2 + 8 / np) :=
    Rat.mul_le_mul_of_nonneg_right hq hq0
  have hx2 : 4 * (2 + 8 / np) ≤ 4 * 4 :=
    Rat.mul_le_mul_of_nonneg_left hq (by grind)
  have hsq : (2 + 8 / np) * (2 + 8 / np) ≤ 16 :=
    Rat.le_trans hx1 (Rat.le_trans hx2 (by grind))
  have h4eq : (2 + 8 / np) ^ 4 =
      ((2 + 8 / np) * (2 + 8 / np)) * ((2 + 8 / np) * (2 + 8 / np)) := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [h4eq]
  have hsq0 : 0 ≤ (2 + 8 / np) * (2 + 8 / np) := Rat.mul_nonneg hq0 hq0
  have h1 : ((2 + 8 / np) * (2 + 8 / np)) * ((2 + 8 / np) * (2 + 8 / np))
      ≤ 16 * ((2 + 8 / np) * (2 + 8 / np)) :=
    Rat.mul_le_mul_of_nonneg_right hsq hsq0
  have h2 : 16 * ((2 + 8 / np) * (2 + 8 / np)) ≤ 16 * 16 :=
    Rat.mul_le_mul_of_nonneg_left hsq (by grind)
  exact Rat.le_trans h1 (Rat.le_trans h2 (by grind))

/-- report-05 lower factor bound: `16 <= (2 + 8/n')^4` for `n' > 0`. -/
theorem noBypass_factor_ge_16 (np : Rat) (hnp : 0 < np) :
    (16 : Rat) ≤ (2 + 8 / np) ^ 4 := by
  have hdiv0 : 0 ≤ 8 / np := rat_div_nonneg (by grind) hnp
  have hq0 : 0 ≤ 2 + 8 / np := by grind
  have hq : 2 ≤ 2 + 8 / np := by grind
  have hx1 : 2 * (2 + 8 / np) ≤ (2 + 8 / np) * (2 + 8 / np) :=
    Rat.mul_le_mul_of_nonneg_right hq hq0
  have hx2 : 4 ≤ 2 * (2 + 8 / np) := by
    have h := Rat.mul_le_mul_of_nonneg_left hq (by grind : (0 : Rat) ≤ 2)
    grind
  have hsq : 4 ≤ (2 + 8 / np) * (2 + 8 / np) :=
    Rat.le_trans hx2 hx1
  have h4eq : (2 + 8 / np) ^ 4 =
      ((2 + 8 / np) * (2 + 8 / np)) * ((2 + 8 / np) * (2 + 8 / np)) := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [h4eq]
  have hsq0 : 0 ≤ (2 + 8 / np) * (2 + 8 / np) := Rat.mul_nonneg hq0 hq0
  have h1 : 4 * 4 ≤ 4 * ((2 + 8 / np) * (2 + 8 / np)) :=
    Rat.mul_le_mul_of_nonneg_left hsq (by grind)
  have h2 : 4 * ((2 + 8 / np) * (2 + 8 / np)) ≤
      ((2 + 8 / np) * (2 + 8 / np)) * ((2 + 8 / np) * (2 + 8 / np)) := by
    have h := Rat.mul_le_mul_of_nonneg_left hsq hsq0
    rwa [Rat.mul_comm ((2 + 8 / np) * (2 + 8 / np)) 4] at h
  exact Rat.le_trans (by grind : (16 : Rat) ≤ 4 * 4) (Rat.le_trans h1 h2)

/-- report-05 no-bypass implication (scalar form of (0.1) on minimal-side tori):
if `S <= (B/n') A` and `A <= (2n'+8)^4`, then `S <= 256 B n'^3`. -/
theorem xavg_to_BL_minimal {S A B np : Rat}
    (hnp : 0 < np) (h4 : 4 ≤ np) (hB : 0 ≤ B)
    (hSA : S ≤ (B / np) * A)
    (hAbound : A ≤ (2 * np + 8) ^ 4) :
    S ≤ 256 * B * np ^ 3 := by
  have hBnp : 0 ≤ B / np := rat_div_nonneg hB hnp
  have hstep1 : S ≤ (B / np) * (2 * np + 8) ^ 4 :=
    Rat.le_trans hSA (Rat.mul_le_mul_of_nonneg_left hAbound hBnp)
  have hrew : (B / np) * (2 * np + 8) ^ 4 =
      B * (((2 * np + 8) ^ 4) / np) := by
    simp only [Rat.div_def]; grind
  have hfac : ((2 * np + 8) ^ 4) / np = (2 + 8 / np) ^ 4 * np ^ 3 :=
    noBypass_factor_eq np (Rat.ne_of_gt hnp)
  have hfacb : (2 + 8 / np) ^ 4 ≤ 256 := noBypass_factor_le_256 np h4
  have hnp3 : 0 ≤ np ^ 3 := Rat.le_of_lt (Rat.pow_pos (n := 3) hnp)
  have hlefac : (2 + 8 / np) ^ 4 * np ^ 3 ≤ 256 * np ^ 3 :=
    Rat.mul_le_mul_of_nonneg_right hfacb hnp3
  have hmulB : B * ((2 + 8 / np) ^ 4 * np ^ 3) ≤ B * (256 * np ^ 3) :=
    Rat.mul_le_mul_of_nonneg_left hlefac hB
  calc
    S ≤ (B / np) * (2 * np + 8) ^ 4 := hstep1
    _ = B * ((2 + 8 / np) ^ 4 * np ^ 3) := by rw [hrew, hfac]
    _ ≤ B * (256 * np ^ 3) := hmulB
    _ = 256 * B * np ^ 3 := by grind

/-- report-05 direct layer reduction (scalar form of (0.2)):
row bound `S <= CL^2 q^2/(1-rho) * layers` and column bound
`layers <= Csec/n' * A` give `S <= (CL^2 q^2 Csec/(1-rho))/n' * A`. -/
theorem xavg_layer_bound {S layers CL q rho Csec np A : Rat}
    (_hCL : 0 ≤ CL) (_hq : 0 ≤ q) (_hrho : 0 ≤ rho) (hrho1 : rho < 1)
    (_hCsec : 0 ≤ Csec) (_hnp : 0 < np)
    (hrow : S ≤ (CL ^ 2 * q ^ 2 / (1 - rho)) * layers)
    (hcol : layers ≤ (Csec / np) * A) :
    S ≤ ((CL ^ 2 * q ^ 2 * Csec / (1 - rho)) / np) * A := by
  have h1rho : 0 < 1 - rho := by grind
  have hsq : 0 ≤ CL ^ 2 * q ^ 2 :=
    Rat.mul_nonneg (rat_sq_nonneg CL) (rat_sq_nonneg q)
  have hfac : 0 ≤ CL ^ 2 * q ^ 2 / (1 - rho) := rat_div_nonneg hsq h1rho
  have hstep : S ≤ (CL ^ 2 * q ^ 2 / (1 - rho)) * ((Csec / np) * A) :=
    Rat.le_trans hrow (Rat.mul_le_mul_of_nonneg_left hcol hfac)
  have heq : (CL ^ 2 * q ^ 2 / (1 - rho)) * ((Csec / np) * A) =
      ((CL ^ 2 * q ^ 2 * Csec / (1 - rho)) / np) * A := by
    simp only [Rat.div_def]; grind
  rwa [heq] at hstep

/-! ## Exact seam counts (report-112 (0.2)-(0.3)) -/

theorem seam_T_count (n : Rat) : 4 * n ^ 4 = (2 * n) ^ 4 / 4 := by
  simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind

theorem seam_C_count (n : Rat) : 4 * n ^ 3 = (2 * n) ^ 3 / 2 := by
  simp only [rat_pow_three, rat_pow_two, Rat.div_def]; grind

theorem seam_interior_count (n : Rat) :
    4 * n ^ 4 - 4 * n ^ 3 = 4 * n ^ 3 * (n - 1) := by
  simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind

/-- Exact cut fraction `|C(x)|/|T(x)| = 1/n = 2/n'`. -/
theorem seam_cut_ratio (n : Rat) (hn : n ≠ 0) :
    (4 * n ^ 3) / (4 * n ^ 4) = 1 / n := by
  simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind

theorem seam_cut_ratio_fine (n : Rat) (hn : n ≠ 0) :
    (4 * n ^ 3) / (4 * n ^ 4) = 2 / (2 * n) := by
  rw [seam_cut_ratio n hn]
  simp only [Rat.div_def]; grind

theorem offset_class_count : (2 : Rat) ^ 4 = 16 := by
  simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind

/-! ## Tower necessary condition and monotonicity of the Gram frontier -/

/-- report-03 (1.3) scalar necessary condition: if `beta >= 1` and Gram holds
at `(CA0, CB)` with `CB <= 1 + K/n`, then `deltaSq <= (CA0 - alpha) K/n`. -/
theorem deltaSq_le_of_gram_CB {B : Block2} {Bc CA0 CB K n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : B.alpha < CA0) (hCB : 0 < CB)
    (hβ1 : 1 ≤ B.beta Bc)
    (hgram : B.gramPSD Bc CA0 CB)
    (hCBbound : CB ≤ 1 + K / n) :
    B.deltaSq Bc ≤ (CA0 - B.alpha) * (K / n) := by
  have hαpos := B.alpha_pos hD hS
  have hCA0pos : 0 < CA0 := by grind
  have hm := (B.gramPSD_iff_margins hD hS hBc hCA0pos hCB).mp hgram
  unfold Block2.gramMargins at hm
  rcases hm with ⟨hαle, hβle, hδle⟩
  have hCBβ : CB - B.beta Bc ≤ K / n := by grind
  have hdiff0 : 0 ≤ CA0 - B.alpha := by grind
  exact Rat.le_trans hδle (Rat.mul_le_mul_of_nonneg_left hCBβ hdiff0)

/-- The scalar Gram frontier `C_B^Gram(CA)` is nonincreasing in `CA > alpha`. -/
theorem gramCB_antitone {B : Block2} {Bc CA1 CA2 : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (h1 : B.alpha < CA1) (hle : CA1 ≤ CA2) :
    B.gramCB Bc CA2 ≤ B.gramCB Bc CA1 := by
  have hdiff1 : 0 < CA1 - B.alpha := by grind
  have hdiff2 : 0 < CA2 - B.alpha := by grind
  have hδ0 := B.deltaSq_nonneg hD hS hBc
  have hmono : B.deltaSq Bc / (CA2 - B.alpha) ≤ B.deltaSq Bc / (CA1 - B.alpha) :=
    rat_div_le_div_left hδ0 hdiff1 (by grind)
  unfold Block2.gramCB
  grind

end YM.W36D
