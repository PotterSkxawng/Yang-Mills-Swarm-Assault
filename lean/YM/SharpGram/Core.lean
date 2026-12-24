import YM.W36D.SDPIGramUpgrades
import YM.W37_377.Core

/-!
# Sharp Gram closure and optimizer algebra (rational core)

Self-contained exact rational algebra upgrading the scalar Gram closure of the
public rational block-algebra core to the sharper general-block closure

  `C_B^sharp(n) = (1 + K0/n) * (1 + r*K1/(n - K1))`,  `r = u/m`,

valid for every `n > K1`, together with its exact first-order expansion, its
strict comparison with the older `1 + (K0 + 2K1 + 4rK1)/n` constant, and the
`4x`-sharper optimizer threshold `K1* = n0 (1-a)^2/(4(1+a))`.
All statements are exact finite-rational statements; no measure-theoretic or
4D Wilson claim is formalized here.
-/

namespace YM.SharpGram

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- Budget ratio `r = u/m` (`u = CA0`, `m` the margin). -/
def rOf (u m : Rat) : Rat := u / m

/-- Sharp conditional Gram constant
`C_B^sharp(n) = (1 + K0/n) * (1 + r K1/(n - K1))`. -/
def cSharp (K0 K1 r n : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n - K1))

/-- Equivalent expanded form of `cSharp`. -/
def cSharpAlt (K0 K1 r n : Rat) : Rat :=
  (1 + K0 / n) * (1 + (r - 1) * K1 / n) / (1 - K1 / n)

/-- Older scalar closure constant `1 + (K0 + 2K1 + 4 r K1)/n`. -/
def cOld (K0 K1 r n : Rat) : Rat :=
  1 + (K0 + 2 * K1 + 4 * r * K1) / n

/-- First-order constant `K_inf = K0 + r K1`. -/
def Kinf (K0 K1 r : Rat) : Rat := K0 + r * K1

/-- Sharp boundary/interior threshold `K1* = n0 (1-a)^2/(4(1+a))`. -/
def K1starSharp (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (4 * (1 + a))

/-- The earlier threshold `n0 (1-a)^2/(16(1+a))`. -/
def K1starOld (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- Optimizer form `K_inf(m) = K0 + K1 + K1 u0 / m`. -/
def optKinf (K0 K1 u0 m : Rat) : Rat :=
  K0 + K1 + K1 * u0 / m

/-- Derivative numerator (positive denominator) of
`-log(u0+m) - 2*K_inf(m)/n0`: `2 K1 u0 (u0+m) - n0 m^2`. -/
def optDerivSharp (n0 K1 u0 m : Rat) : Rat :=
  2 * K1 * u0 * (u0 + m) - n0 * m ^ 2

/-- `r = u/m` is positive when `u > m > 0`. -/
theorem rOf_pos {u m : Rat} (hm : 0 < m) (hum : m < u) : 0 < rOf u m := by
  unfold rOf
  exact rat_div_pos (by grind) hm

/-- `r = u/m > 1` when `u > m > 0`. -/
theorem one_lt_rOf {u m : Rat} (hm : 0 < m) (hum : m < u) : 1 < rOf u m := by
  unfold rOf
  rw [Rat.lt_iff_sub_pos]
  have hdiff : u / m - 1 = (u - m) / m := by
    simp only [Rat.div_def]
    grind
  rw [hdiff]
  exact rat_div_pos (by grind) hm

/-- `cSharp` is positive under the natural sign conditions. -/
theorem cSharp_pos {K0 K1 r n : Rat} (hn : 0 < n) (hK1n : K1 < n)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) :
    0 < cSharp K0 K1 r n := by
  unfold cSharp
  apply Rat.mul_pos
  · have hterm : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  · have hd : 0 < n - K1 := by grind
    have hterm : 0 ≤ r * K1 / (n - K1) :=
      rat_div_nonneg (Rat.mul_nonneg hr hK1) hd
    grind

/-- `cSharp >= 1` under the natural sign conditions. -/
theorem one_le_cSharp {K0 K1 r n : Rat} (hn : 0 < n) (hK1n : K1 < n)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) :
    1 ≤ cSharp K0 K1 r n := by
  unfold cSharp
  have hf1 : 1 ≤ 1 + K0 / n := by
    have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hd : 0 < n - K1 := by grind
  have hf2 : 1 ≤ 1 + r * K1 / (n - K1) := by
    have : 0 ≤ r * K1 / (n - K1) :=
      rat_div_nonneg (Rat.mul_nonneg hr hK1) hd
    grind
  have hf1non : 0 ≤ 1 + K0 / n := by
    have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hf2non : 0 ≤ 1 + r * K1 / (n - K1) := by
    have : 0 ≤ r * K1 / (n - K1) :=
      rat_div_nonneg (Rat.mul_nonneg hr hK1) hd
    grind
  have hmul := rat_mul_le_mul hf1 hf2 (by decide : (0 : Rat) ≤ 1) hf1non
  grind

/-- Expanded-form identity for `cSharp`. -/
theorem cSharp_eq_alt {K0 K1 r n : Rat} (hn : n ≠ 0) (hKn : n - K1 ≠ 0) :
    cSharp K0 K1 r n = cSharpAlt K0 K1 r n := by
  unfold cSharp cSharpAlt
  simp only [Rat.div_def]
  grind

/-- Exact first-order expansion:
`n (cSharp - 1) = K_inf + r (K0 + K1) K1/(n - K1)`. -/
theorem cSharp_first_order {K0 K1 r n : Rat} (hn : n ≠ 0) (hKn : n - K1 ≠ 0) :
    n * (cSharp K0 K1 r n - 1) =
      Kinf K0 K1 r + r * (K0 + K1) * K1 / (n - K1) := by
  unfold cSharp Kinf
  simp only [Rat.div_def]
  grind

/-- `cSharp` is antitone in `n` for `K0,K1,r >= 0` and `n > K1`. -/
theorem cSharp_antitone {K0 K1 r n1 n2 : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (hK1n1 : K1 < n1) (hn12 : n1 ≤ n2) :
    cSharp K0 K1 r n2 ≤ cSharp K0 K1 r n1 := by
  have hn1 : 0 < n1 := by grind
  have hn1K : 0 < n1 - K1 := by grind
  have hn2K : 0 ≤ n2 - K1 := by grind
  unfold cSharp
  have hf1 : 1 + K0 / n2 ≤ 1 + K0 / n1 := by
    have h := rat_div_le_div_left hK0 hn1 hn12
    grind
  have hf2 : 1 + r * K1 / (n2 - K1) ≤ 1 + r * K1 / (n1 - K1) := by
    have h := rat_div_le_div_left (Rat.mul_nonneg hr hK1) hn1K (by grind : n1 - K1 ≤ n2 - K1)
    grind
  have hf2non : 0 ≤ 1 + r * K1 / (n2 - K1) := by
    have h := rat_div_nonneg (Rat.mul_nonneg hr hK1) (by grind : 0 < n2 - K1)
    grind
  have hf1non : 0 ≤ 1 + K0 / n1 := by
    have h := rat_div_nonneg hK0 hn1
    grind
  exact rat_mul_le_mul hf1 hf2 hf2non hf1non

/-- Exact improvement over the older closure constant for `n >= K0 + 2K1`. -/
theorem cSharp_le_old {K0 K1 r n : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (hn : 0 < n) (hK1n : K1 < n) (hKn : K0 + 2 * K1 ≤ n) :
    cSharp K0 K1 r n ≤ cOld K0 K1 r n := by
  have hK1nn : 0 < n - K1 := by grind
  have hden : 0 < n * (n - K1) := Rat.mul_pos hn hK1nn
  rw [Rat.le_iff_sub_nonneg]
  have hdiff : cOld K0 K1 r n - cSharp K0 K1 r n =
      K1 * (n * (2 + 3 * r) - r * K0 - (2 + 4 * r) * K1) / (n * (n - K1)) := by
    unfold cSharp cOld
    simp only [Rat.div_def]
    grind
  rw [hdiff]
  apply rat_div_nonneg _ hden
  have hnum : 0 ≤ K1 * (n * (2 + 3 * r) - r * K0 - (2 + 4 * r) * K1) := by
    have hmul : 0 ≤ (n - (K0 + 2 * K1)) * (2 + 3 * r) :=
      Rat.mul_nonneg (by grind) (by grind)
    have hrew : K1 * (n * (2 + 3 * r) - r * K0 - (2 + 4 * r) * K1) =
        K1 * ((n - (K0 + 2 * K1)) * (2 + 3 * r) + (K0 + K1) * (2 + 2 * r)) := by
      grind
    rw [hrew]
    apply Rat.mul_nonneg hK1
    have h2 : 0 ≤ (K0 + K1) * (2 + 2 * r) :=
      Rat.mul_nonneg (by grind) (by grind)
    grind
  exact hnum

/-! ## Sharp scalar Gram closure -/

/-- Monotonicity of `a/(1-a)` for `0 ≤ a ≤ b < 1`. -/
theorem ratio_one_sub_mono {a b : Rat} (_ha0 : 0 ≤ a) (hab : a ≤ b) (hb1 : b < 1) :
    a / (1 - a) ≤ b / (1 - b) := by
  have h1a : 0 < 1 - a := by grind
  have h1b : 0 < 1 - b := by grind
  rw [Rat.le_iff_sub_nonneg]
  have hdiff : b / (1 - b) - a / (1 - a) =
      (b - a) / ((1 - b) * (1 - a)) := by
    simp only [Rat.div_def]
    grind
  rw [hdiff]
  exact rat_div_nonneg (by grind) (Rat.mul_pos h1b h1a)

/-- **Sharp conditional Gram-constant bound**: under
`alpha <= CA0 - m`, `beta0 <= 1 + K0/n`, `kappa <= K1/n` with
`m > 0`, `K0,K1 >= 0`, `n > K1`,
`C_B^Gram(CA0) <= (1 + K0/n) (1 + r K1/(n - K1))` with `r = CA0/m`. -/
theorem gramCB_le_sharp {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hK1n : K1 < n)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramCB Bc CA0 ≤ cSharp K0 K1 (rOf CA0 m) n := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hα0 : 0 ≤ B.alpha := Rat.le_of_lt hαpos
  have hCA0pos : 0 < CA0 := by grind
  have hCA0ge : m < CA0 := by grind
  have hune : CA0 - m > 0 := by grind
  have hκ0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκlt : B.kappa < 1 := B.kappa_lt_one hD hS
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hK1nne : n - K1 ≠ 0 := by grind
  have hκden : 0 < 1 - B.kappa := by grind
  have hknlt1 : K1 / n < 1 := by
    rw [Rat.lt_iff_sub_pos]
    have hdiff : 1 - K1 / n = (n - K1) / n := by
      simp only [Rat.div_def]
      grind
    rw [hdiff]
    exact rat_div_pos (by grind) hn
  have hκ_le_kn : B.kappa ≤ K1 / n := hκ
  have hK1div0 : 0 ≤ K1 / n := rat_div_nonneg hK1 hn
  have hβ_eq : B.beta Bc = B.beta0 Bc / (1 - B.kappa) :=
    B.beta_eq hD hS Bc
  have hnum_nonneg : 0 ≤ 1 + K0 / n := by
    have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hβ_le_ratio : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [hβ_eq]
    exact rat_div_le_div_right hβ0 hκden
  have hrpos : 0 < rOf CA0 m := rOf_pos hm hCA0ge
  have hr1 : 1 < rOf CA0 m := one_lt_rOf hm hCA0ge
  have hr0 : 0 ≤ rOf CA0 m := Rat.le_of_lt hrpos
  have hgap_pos : 0 < CA0 - B.alpha := by grind
  have halpha_ratio : B.alpha / (CA0 - B.alpha) ≤ rOf CA0 m - 1 := by
    have h1 : B.alpha / (CA0 - B.alpha) ≤ B.alpha / m :=
      rat_div_le_div_left hα0 hm (by grind : m ≤ CA0 - B.alpha)
    have h2 : B.alpha / m ≤ (CA0 - m) / m :=
      rat_div_le_div_right hα hm
    have h3 : (CA0 - m) / m = rOf CA0 m - 1 := by
      unfold rOf
      simp only [Rat.div_def]
      grind
    exact Rat.le_trans h1 (by rwa [h3] at h2)
  have h_term_le : B.alpha * B.kappa / (CA0 - B.alpha) ≤
      (rOf CA0 m - 1) * B.kappa := by
    have heq : B.alpha * B.kappa / (CA0 - B.alpha) =
        (B.alpha / (CA0 - B.alpha)) * B.kappa := by
      simp only [Rat.div_def]
      grind
    rw [heq]
    exact Rat.mul_le_mul_of_nonneg_right halpha_ratio hκ0
  have hfactor0 : 0 ≤ 1 + (rOf CA0 m - 1) * B.kappa := by
    have hm1 : 0 ≤ rOf CA0 m - 1 := by grind
    have := Rat.mul_nonneg hm1 hκ0
    grind
  have hgram_eq : B.gramCB Bc CA0 =
      B.beta Bc * (1 + B.alpha * B.kappa / (CA0 - B.alpha)) := by
    unfold Block2.gramCB
    rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
    simp only [Rat.div_def]
    grind
  have hstep1 : B.gramCB Bc CA0 ≤
      B.beta Bc * (1 + (rOf CA0 m - 1) * B.kappa) := by
    rw [hgram_eq]
    apply Rat.mul_le_mul_of_nonneg_left _ (B.beta_nonneg hD hS hBc)
    grind
  have hβnon := B.beta_nonneg hD hS hBc
  have hstep2 : B.beta Bc * (1 + (rOf CA0 m - 1) * B.kappa) ≤
      ((1 + K0 / n) / (1 - B.kappa)) * (1 + (rOf CA0 m - 1) * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hβ_le_ratio hfactor0
  have hstep3 : ((1 + K0 / n) / (1 - B.kappa)) *
      (1 + (rOf CA0 m - 1) * B.kappa) ≤
      (1 + K0 / n) * (1 + rOf CA0 m * B.kappa / (1 - B.kappa)) := by
    have hrew : ((1 + K0 / n) / (1 - B.kappa)) *
        (1 + (rOf CA0 m - 1) * B.kappa) =
        (1 + K0 / n) * ((1 + (rOf CA0 m - 1) * B.kappa) / (1 - B.kappa)) := by
      simp only [Rat.div_def]
      grind
    rw [hrew]
    apply Rat.mul_le_mul_of_nonneg_left _ hnum_nonneg
    have hratio_eq : (1 + (rOf CA0 m - 1) * B.kappa) / (1 - B.kappa) =
        1 + rOf CA0 m * B.kappa / (1 - B.kappa) := by
      simp only [Rat.div_def]
      grind
    rw [hratio_eq]
    exact Rat.le_refl
  have hratio_mono : B.kappa / (1 - B.kappa) ≤
      (K1 / n) / (1 - K1 / n) :=
    ratio_one_sub_mono hκ0 hκ_le_kn hknlt1
  have hstep4 : rOf CA0 m * B.kappa / (1 - B.kappa) ≤
      rOf CA0 m * (K1 / n) / (1 - K1 / n) := by
    have h1 : rOf CA0 m * (B.kappa / (1 - B.kappa)) ≤
        rOf CA0 m * ((K1 / n) / (1 - K1 / n)) :=
      Rat.mul_le_mul_of_nonneg_left hratio_mono hr0
    have h2 : rOf CA0 m * (B.kappa / (1 - B.kappa)) =
        rOf CA0 m * B.kappa / (1 - B.kappa) := by
      simp only [Rat.div_def]; grind
    have h3 : rOf CA0 m * ((K1 / n) / (1 - K1 / n)) =
        rOf CA0 m * (K1 / n) / (1 - K1 / n) := by
      simp only [Rat.div_def]; grind
    rwa [h2, h3] at h1
  have hstep5 : rOf CA0 m * (K1 / n) / (1 - K1 / n) =
      rOf CA0 m * K1 / (n - K1) := by
    simp only [Rat.div_def]
    grind
  have hfinal_le : 1 + rOf CA0 m * B.kappa / (1 - B.kappa) ≤
      1 + rOf CA0 m * K1 / (n - K1) := by
    rw [← hstep5]
    grind
  have hfull : (1 + K0 / n) * (1 + rOf CA0 m * B.kappa / (1 - B.kappa)) ≤
      cSharp K0 K1 (rOf CA0 m) n := by
    unfold cSharp
    exact Rat.mul_le_mul_of_nonneg_left hfinal_le hnum_nonneg
  exact Rat.le_trans hstep1 (Rat.le_trans hstep2 (Rat.le_trans hstep3 hfull))

/-- **Sharp conditional Gram closure (PSD form)**: the same hypotheses yield
`gramPSD Bc CA0 (cSharp K0 K1 (CA0/m) n)`; only `n > K1` is required. -/
theorem gramPSD_sharp {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hK1n : K1 < n)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramPSD Bc CA0 (cSharp K0 K1 (rOf CA0 m) n) := by
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hCA0 : 0 < CA0 := by grind
  have hαlt : B.alpha < CA0 := by grind
  have hrnon : 0 ≤ rOf CA0 m :=
    Rat.le_of_lt (rOf_pos hm (by grind : m < CA0))
  have hCBpos : 0 < cSharp K0 K1 (rOf CA0 m) n :=
    cSharp_pos hn hK1n hK0 hK1 hrnon
  exact (B.gramPSD_iff_gramCB hD hS hBc hαlt hCBpos).mpr
    (gramCB_le_sharp hD hS hBc hm hK0 hK1 hn hK1n hα hβ0 hκ)

/-- Statement-fidelity check: with `r = CA0/m`, `cOld` is exactly the earlier
closure constant `1 + (K0 + 2K1 + 4 CA0 K1/m)/n`. -/
theorem cOld_eq_optK_form {K0 K1 CA0 m n : Rat} (_hm : m ≠ 0) :
    cOld K0 K1 (rOf CA0 m) n =
      1 + (K0 + 2 * K1 + 4 * CA0 * K1 / m) / n := by
  unfold cOld rOf
  simp only [Rat.div_def]
  grind

/-! ## Sharpness witness: rational 2x2 block attaining `cSharp` -/

/-- Scalar extremizer block `(A,C,D) = (9/100, 1/10, 10/9)`. -/
def extBlock : Block2 := Block2.mk (9 / 100) (1 / 10) (10 / 9)

/-- Coarse weight `Bc = 99/1000`. -/
def extBc : Rat := 99 / 1000

theorem ext_S : extBlock.S = 81 / 1000 := by
  unfold extBlock Block2.S
  simp only [Rat.div_def]
  grind

theorem ext_alpha : extBlock.alpha = 1 := by
  unfold extBlock Block2.alpha Block2.S
  simp only [Rat.div_def]
  grind

theorem ext_kappa : extBlock.kappa = 1 / 10 := by
  unfold extBlock Block2.kappa
  simp only [Rat.div_def]
  grind

theorem ext_beta0 : extBlock.beta0 extBc = 11 / 10 := by
  unfold extBlock extBc Block2.beta0
  simp only [Rat.div_def]
  grind

theorem ext_beta : extBlock.beta extBc = 11 / 9 := by
  unfold extBlock extBc Block2.beta Block2.S
  simp only [Rat.div_def]
  grind

theorem ext_deltaSq : extBlock.deltaSq extBc = 11 / 90 := by
  unfold extBlock extBc Block2.deltaSq Block2.S
  simp only [Rat.div_def]
  grind

theorem ext_gramCB : extBlock.gramCB extBc 3 = 77 / 60 := by
  unfold Block2.gramCB
  rw [ext_beta, ext_deltaSq, ext_alpha]
  simp only [Rat.div_def]
  grind

theorem ext_cSharp : cSharp 1 1 (rOf 3 2) 10 = 77 / 60 := by
  unfold cSharp rOf
  simp only [Rat.div_def]
  grind

theorem ext_cOld : cOld 1 1 (rOf 3 2) 10 = 19 / 10 := by
  unfold cOld rOf
  simp only [Rat.div_def]
  grind

/-- The extremizer saturates the sharp closure constant exactly. -/
theorem ext_attains_cSharp :
    extBlock.gramCB extBc 3 = cSharp 1 1 (rOf 3 2) 10 := by
  rw [ext_gramCB, ext_cSharp]

/-- The sharp constant is strictly smaller than the old closure constant on the
extremizer (`77/60 < 19/10`). -/
theorem ext_sharp_strict_old :
    cSharp 1 1 (rOf 3 2) 10 < cOld 1 1 (rOf 3 2) 10 := by
  rw [ext_cSharp, ext_cOld]
  simp only [Rat.div_def]
  grind

/-- The extremizer satisfies the sharp Gram hypotheses at
`(K0,K1,n,m,CA0) = (1,1,10,2,3)`. -/
theorem ext_gramPSD : extBlock.gramPSD extBc 3 (77 / 60) := by
  have hD : 0 < extBlock.D := by
    unfold extBlock
    exact rat_div_pos (by decide : (0 : Rat) < 10) (by decide : (0 : Rat) < 9)
  have hS : 0 < extBlock.S := by
    rw [ext_S]
    exact rat_div_pos (by decide : (0 : Rat) < 81) (by decide : (0 : Rat) < 1000)
  have hBc : 0 ≤ extBc := by
    unfold extBc
    exact rat_div_nonneg (by decide : (0 : Rat) ≤ 99) (by decide : (0 : Rat) < 1000)
  have h := gramPSD_sharp (B := extBlock) (Bc := extBc) (CA0 := 3) (m := 2)
    (K0 := 1) (K1 := 1) (n := 10)
    hD hS hBc
    (by decide) (by decide) (by decide) (by decide) (by decide)
    (by rw [ext_alpha]; grind)
    (by rw [ext_beta0]; grind)
    (by rw [ext_kappa]; exact Rat.le_refl)
  rw [ext_cSharp] at h
  exact h

/-- Exact Gram threshold of the extremizer: for every `CB > 0`,
`gramPSD` holds iff `77/60 <= CB`. -/
theorem ext_gram_threshold (CB : Rat) (hCB : 0 < CB) :
    extBlock.gramPSD extBc 3 CB ↔ 77 / 60 ≤ CB := by
  have hD : 0 < extBlock.D := by
    unfold extBlock
    exact rat_div_pos (by decide : (0 : Rat) < 10) (by decide : (0 : Rat) < 9)
  have hS : 0 < extBlock.S := by
    rw [ext_S]
    exact rat_div_pos (by decide : (0 : Rat) < 81) (by decide : (0 : Rat) < 1000)
  have hBc : 0 ≤ extBc := by
    unfold extBc
    exact rat_div_nonneg (by decide : (0 : Rat) ≤ 99) (by decide : (0 : Rat) < 1000)
  have hαlt : extBlock.alpha < 3 := by rw [ext_alpha]; grind
  have hiff := extBlock.gramPSD_iff_gramCB (Bc := extBc) (CA := 3) (CB := CB)
    hD hS hBc hαlt hCB
  rw [hiff, ext_gramCB]

/-! ## Sharp optimizer algebra and the `4x` threshold -/

/-- `x^2 <= x` for `0 <= x <= 1`. -/
theorem sq_le_self_of_zero_one {x : Rat} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    x ^ 2 ≤ x := by
  rw [rat_pow_two]
  have h := Rat.mul_le_mul_of_nonneg_left h1 h0
  grind

/-- Boundary value of the sharp optimizer budget:
`K_inf = K0 + 2 K1/(1-a)` at `u0 = 1+a`, `m = 1-a`. -/
theorem optKinf_boundary {K0 K1 a : Rat} (ha : 1 - a ≠ 0) :
    optKinf K0 K1 (1 + a) (1 - a) = K0 + 2 * K1 / (1 - a) := by
  unfold optKinf
  have hsum : 1 - a + (1 + a) = 2 := by grind
  have hrew : K1 * (1 + a) / (1 - a) + K1 = 2 * K1 / (1 - a) := by
    have h := congrArg (fun t => K1 * t / (1 - a)) hsum
    simp only [Rat.div_def] at h ⊢
    grind
  grind

/-- `K_inf(m) = K0 + r K1` with `r = (u0+m)/m`. -/
theorem optKinf_eq_Kinf {K0 K1 u0 m : Rat} (hm : m ≠ 0) :
    optKinf K0 K1 u0 m = Kinf K0 K1 ((u0 + m) / m) := by
  unfold optKinf Kinf
  simp only [Rat.div_def]
  grind

/-- Stationarity equation for `optDerivSharp`:
`2 K1 u0 (u0+m) = n0 m^2` iff `m^2 = (2 K1 u0/n0)(u0+m)`. -/
theorem optDerivSharp_stationary_iff {n0 K1 u0 m : Rat}
    (hn0 : n0 ≠ 0) (_hm : m ≠ 0) :
    optDerivSharp n0 K1 u0 m = 0 ↔
      m ^ 2 = (2 * K1 * u0 / n0) * (u0 + m) := by
  unfold optDerivSharp
  constructor
  · intro h
    have h' : 2 * K1 * u0 * (u0 + m) = n0 * m ^ 2 := by grind
    have := congrArg (fun t => t / n0) h'
    simp only [Rat.div_def] at this ⊢
    grind
  · intro h
    have h' : 2 * K1 * u0 * (u0 + m) = n0 * m ^ 2 := by
      have h2 := congrArg (fun t => t * n0) h
      simp only [Rat.div_def] at h2 ⊢
      grind
    grind

/-- Explicit boundary value of the derivative numerator at
`u0 = 1+a`, `m = 1-a`:
`optDerivSharp n0 K1 (1+a) (1-a) = 4(1+a)K1 - n0(1-a)^2`. -/
theorem optDerivSharp_boundary (n0 K1 a : Rat) :
    optDerivSharp n0 K1 (1 + a) (1 - a) =
      4 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by
  unfold optDerivSharp
  have hsum : (1 + a) + (1 - a) = 2 := by grind
  rw [hsum, rat_pow_two]
  grind

/-- **Exact `4x` boundary/interior threshold**: at `m = 1-a`, the derivative
numerator is `<= 0` iff `K1 <= K1starSharp n0 a = n0(1-a)^2/(4(1+a))`. -/
theorem optDerivSharp_threshold_iff {n0 K1 a : Rat}
    (_hn0 : 0 < n0) (ha : 1 + a > 0) :
    optDerivSharp n0 K1 (1 + a) (1 - a) ≤ 0 ↔
      K1 ≤ K1starSharp n0 a := by
  rw [optDerivSharp_boundary]
  unfold K1starSharp
  have hden : 0 < 4 * (1 + a) := by grind
  constructor
  · intro h
    have h' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    rw [rat_le_div_iff hden]
    grind
  · intro h
    have h' := (rat_le_div_iff hden).mp h
    grind

/-- The sharp threshold is exactly four times the earlier threshold. -/
theorem K1starSharp_eq_four_mul_old {n0 a : Rat} (ha : 1 + a ≠ 0) :
    K1starSharp n0 a = 4 * K1starOld n0 a := by
  unfold K1starSharp K1starOld
  simp only [Rat.div_def]
  grind

/-- Exact calibration: `n0 = 2, a = 0` gives `K1* = 1/2` (old value `1/8`). -/
theorem K1starSharp_two_zero : K1starSharp 2 0 = 1 / 2 := by
  unfold K1starSharp
  simp only [Rat.div_def]
  grind

theorem K1starOld_two_zero : K1starOld 2 0 = 1 / 8 := by
  unfold K1starOld
  simp only [Rat.div_def]
  grind

/-- **Boundary dominance for the sharp threshold**: for `0 <= a < 1`,
`n0 > 0`, `K1 >= 0`, `K1 <= K1starSharp n0 a`, the derivative numerator is
`<= 0` at every margin `m >= 1-a`; the optimum lies on the boundary `u = 2`. -/
theorem opt_boundary_dominates_sharp {n0 K1 a m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) (hK1 : 0 ≤ K1)
    (hK : K1 ≤ K1starSharp n0 a) (hm : 1 - a ≤ m) :
    optDerivSharp n0 K1 (1 + a) m ≤ 0 := by
  have hu0 : 0 < 1 + a := by grind
  have hbase0 : 0 ≤ 1 - a := by grind
  have hbase1 : 1 - a ≤ 1 := by grind
  have hbasepos : 0 < 1 - a := by grind
  have hmpos : 0 < m := by grind
  have hden : 0 < 4 * (1 + a) := by grind
  have hK' : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
    have h := (rat_le_div_iff hden).mp hK
    grind
  have hK'' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) := by
    have hsq : (1 - a) ^ 2 ≤ 1 - a := sq_le_self_of_zero_one hbase0 hbase1
    have hmul : n0 * (1 - a) ^ 2 ≤ n0 * (1 - a) :=
      Rat.mul_le_mul_of_nonneg_left hsq (Rat.le_of_lt hn0)
    grind
  have hlin : (1 + a) * K1 ≤ n0 * (1 - a) := by
    have hxnon : 0 ≤ (1 + a) * K1 :=
      Rat.mul_nonneg (by grind) hK1
    have hx4 : (1 + a) * K1 ≤ 4 * ((1 + a) * K1) := by grind
    have h4eq : 4 * ((1 + a) * K1) = 4 * (1 + a) * K1 := by grind
    have hx4' : (1 + a) * K1 ≤ 4 * (1 + a) * K1 := by
      rw [← h4eq]
      exact hx4
    exact Rat.le_trans hx4' hK''
  have hbracket : 2 * K1 * (1 + a) - n0 * (m + (1 - a)) ≤ 0 := by
    have h2 : 2 * K1 * (1 + a) ≤ 2 * (n0 * (1 - a)) := by
      have := Rat.mul_le_mul_of_nonneg_left hlin (by decide : (0 : Rat) ≤ 2)
      grind
    have hmge : 2 * (1 - a) ≤ m + (1 - a) := by grind
    have hmul : n0 * (2 * (1 - a)) ≤ n0 * (m + (1 - a)) :=
      Rat.mul_le_mul_of_nonneg_left hmge (Rat.le_of_lt hn0)
    grind
  have hb : optDerivSharp n0 K1 (1 + a) (1 - a) ≤ 0 :=
    (optDerivSharp_threshold_iff (n0 := n0) (K1 := K1) (a := a) hn0 hu0).mpr hK
  have hdiff : optDerivSharp n0 K1 (1 + a) m =
      optDerivSharp n0 K1 (1 + a) (1 - a) +
        (m - (1 - a)) * (2 * K1 * (1 + a) - n0 * (m + (1 - a))) := by
    unfold optDerivSharp
    simp only [rat_pow_two]
    grind
  rw [hdiff]
  have hprod : (m - (1 - a)) *
      (2 * K1 * (1 + a) - n0 * (m + (1 - a))) ≤ 0 := by
    have hbr2 : 0 ≤ n0 * (m + (1 - a)) - 2 * K1 * (1 + a) := by grind
    have hprod2 : 0 ≤ (m - (1 - a)) *
        (n0 * (m + (1 - a)) - 2 * K1 * (1 + a)) :=
      Rat.mul_nonneg (by grind) hbr2
    have heq : (m - (1 - a)) *
        (2 * K1 * (1 + a) - n0 * (m + (1 - a))) =
        -((m - (1 - a)) *
          (n0 * (m + (1 - a)) - 2 * K1 * (1 + a))) := by grind
    rw [heq]
    grind
  grind

/-- Stationary-point identity:
if `m^2 = (2 K1 u0/n0)(u0+m)` with `n0,u0,m > 0`, then
`2 K_inf(m)/n0 = 2K0/n0 + m/u0`. -/
theorem optKinf_stationary_identity {n0 K0 K1 u0 m : Rat}
    (hn0 : 0 < n0) (hu0 : 0 < u0) (hm : 0 < m)
    (hst : m ^ 2 = (2 * K1 * u0 / n0) * (u0 + m)) :
    2 * optKinf K0 K1 u0 m / n0 = 2 * K0 / n0 + m / u0 := by
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  have hu0ne : u0 ≠ 0 := Rat.ne_of_gt hu0
  have hmne : m ≠ 0 := Rat.ne_of_gt hm
  have humne : u0 + m ≠ 0 := by grind
  unfold optKinf
  simp only [Rat.div_def] at hst ⊢
  grind

/-! ## Dyadic tower summability with the sharp closure -/

/-- Under `n >= 2 K1`, `K1/(n-K1) <= 2 K1/n`. -/
theorem kappa_le_two_kappa {K1 n : Rat} (hn : 0 < n) (hK1 : 0 ≤ K1)
    (h2 : 2 * K1 ≤ n) : K1 / (n - K1) ≤ 2 * K1 / n := by
  have hK1n : K1 < n := by grind
  have hden1 : 0 < n - K1 := by grind
  have hden2 : 0 < n * (n - K1) := Rat.mul_pos hn hden1
  rw [Rat.le_iff_sub_nonneg]
  have hdiff : 2 * K1 / n - K1 / (n - K1) =
      K1 * (n - 2 * K1) / (n * (n - K1)) := by
    simp only [Rat.div_def]
    grind
  rw [hdiff]
  exact rat_div_nonneg (Rat.mul_nonneg hK1 (by grind)) hden2

/-- Split bound: for `n >= 2 K1`, `cSharp` is bounded by the product of two
elementary dyadic factors. -/
theorem cSharp_le_split {K0 K1 r n : Rat}
    (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (h2 : 2 * K1 ≤ n) :
    cSharp K0 K1 r n ≤ (1 + K0 / n) * (1 + 2 * r * K1 / n) := by
  unfold cSharp
  have hK1n : K1 < n := by grind
  have hmono : r * (K1 / (n - K1)) ≤ r * (2 * K1 / n) :=
    Rat.mul_le_mul_of_nonneg_left (kappa_le_two_kappa hn hK1 h2) hr
  have hleft : r * K1 / (n - K1) = r * (K1 / (n - K1)) := by
    simp only [Rat.div_def]; grind
  have hright : 2 * r * K1 / n = r * (2 * K1 / n) := by
    simp only [Rat.div_def]; grind
  have hfac : 1 + r * K1 / (n - K1) ≤ 1 + 2 * r * K1 / n := by
    rw [hleft, hright]
    grind
  have hnum : 0 ≤ 1 + K0 / n := by
    have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  exact Rat.mul_le_mul_of_nonneg_left hfac hnum

/-- **Sharp dyadic tower summability**: along `n_j = n0 * 2^j`, if
`2 K1 <= n0`, `2 K0 < n0`, `4 r K1 < n0`, every tower constant bounded by
`cSharp K0 K1 r n_j` has total product bounded by
`n0/(n0 - 2K0) * n0/(n0 - 4rK1)`. -/
theorem sharp_tower_product_le {n0 K0 K1 r : Rat}
    (hn0 : 0 < n0) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (h2K1 : 2 * K1 ≤ n0)
    (h2K0 : 2 * K0 < n0) (h4rK1 : 4 * r * K1 < n0)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ cSharp K0 K1 r (n0 * pow2 j)) (J : Nat) :
    prod CB J ≤ (n0 / (n0 - 2 * K0)) * (n0 / (n0 - 4 * r * K1)) := by
  let f : Nat → Rat := fun j => 1 + K0 / (n0 * pow2 j)
  let g : Nat → Rat := fun j => 1 + (2 * r * K1) / (n0 * pow2 j)
  have hpoint : ∀ j, CB j ≤ f j * g j := by
    intro j
    have hp : 0 < pow2 j := pow2_pos j
    have hp1 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
    have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hp
    have h2 : 2 * K1 ≤ n0 * pow2 j := by
      have hmul : 2 * K1 * 1 ≤ 2 * K1 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_left hp1 (by grind : (0 : Rat) ≤ 2 * K1)
      have hnp : n0 * 1 ≤ n0 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_left hp1 (Rat.le_of_lt hn0)
      grind
    have hs := cSharp_le_split (K0 := K0) (K1 := K1) (r := r)
      (n := n0 * pow2 j) hnj hK0 hK1 hr h2
    have hfg : f j * g j =
        (1 + K0 / (n0 * pow2 j)) * (1 + 2 * r * K1 / (n0 * pow2 j)) := rfl
    exact Rat.le_trans (hCB j) (by rw [hfg]; exact hs)
  have hle : prod CB J ≤ prod (fun j => f j * g j) J :=
    prod_le_prod hCB0 hpoint J
  have hmul : prod (fun j => f j * g j) J = prod f J * prod g J :=
    (prod_mul_prod f g J).symm
  rw [hmul] at hle
  have hf := dyadic_tower_prod_le (n0 := n0) (K := K0) hn0 hK0 h2K0 J
  have hK2 : 0 ≤ 2 * r * K1 := Rat.mul_nonneg (Rat.mul_nonneg (by decide) hr) hK1
  have h4eq : 2 * (2 * r * K1) = 4 * r * K1 := by grind
  have hg := dyadic_tower_prod_le (n0 := n0) (K := 2 * r * K1) hn0 hK2
    (by rw [h4eq]; exact h4rK1) J
  rw [h4eq] at hg
  have hf0 : 0 ≤ prod f J := by
    apply prod_nonneg
    intro j
    have h : 0 ≤ K0 / (n0 * pow2 j) :=
      rat_div_nonneg hK0 (Rat.mul_pos hn0 (pow2_pos j))
    have h' : f j = 1 + K0 / (n0 * pow2 j) := rfl
    rw [h']; grind
  have hg0 : 0 ≤ prod g J := by
    apply prod_nonneg
    intro j
    have h : 0 ≤ (2 * r * K1) / (n0 * pow2 j) :=
      rat_div_nonneg hK2 (Rat.mul_pos hn0 (pow2_pos j))
    have h' : g j = 1 + (2 * r * K1) / (n0 * pow2 j) := rfl
    rw [h']; grind
  have hbf : 0 ≤ n0 / (n0 - 2 * K0) :=
    Rat.le_of_lt (rat_div_pos hn0 (by grind))
  have hprod := rat_mul_le_mul hf hg hg0 hbf
  exact Rat.le_trans hle hprod
