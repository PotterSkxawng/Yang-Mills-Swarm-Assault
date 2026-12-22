import Mathlib
import YM.W25A.Core
import YM.W25A.TraceCriterion
import YM.W20A.PurityFlux

/-!
# W25A.SplitFVC - split neutral/flux FVC sufficiency and optimal full-gap FVC

We work with four finite transfer spectra in the SU(2) centre decomposition
(`FluxSpectrum`: one neutral sector and seven non-zero centre-flux sectors).

* `SplitFourTorus` packages four `FluxSpectrum`s with Smith weights `(8,4,2,1)`.
* `tsum_pow_decay` converts an eigenvalue gap `λ ≤ exp(-δ)` into
  `θ(t) ≤ exp(-δ(t - t_ref)) θ(t_ref)`.
* `FVC_flux_sufficient`: zero-flux gap + neutral trace at a shorter time,
  flux gap + flux trace at a shorter time, fed into the sharp single-time
  criterion (Theorem 2.2, flux version).
* `FVC_fullGap_sufficient`, `FVC_fullGap_optimalThreshold` and
  `FVC_fullGap_old2055`: Corollary 2.3 with the exact optimal constant
  `C_opt < 2055`.
* `FVC_uniformFlux_sufficient` and `FVC_twist_sufficient` /
  `FVC_twist_uniform_sufficient`: uniform flux and twist forms (2.10), (2.11).
* sharp necessary consequences under `E`: `b_i ≤ δ_i`, `θ_i ≤ t_i`.

No `sorry`, no axioms.
-/

namespace YM.W25A

open scoped BigOperators
open YM.W20A
open YM.W4B

noncomputable section

/-! ## Generic power-sum decay from a gap -/

lemma tsum_pow_decay {a : ℕ → ℝ} (ha0 : ∀ j, 0 ≤ a j) (ha1 : ∀ j, a j ≤ 1)
    (hsq : Summable fun j => (a j) ^ 2) {tRef t : ℕ} (hRef : 2 ≤ tRef)
    (hle : tRef ≤ t) {δ : ℝ} (hgap : ∀ j, a j ≤ Real.exp (-δ)) :
    (∑' j, (a j) ^ t) ≤
      Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * ∑' j, (a j) ^ tRef := by
  have ht2 : 2 ≤ t := le_trans hRef hle
  have hMeq : t = tRef + (t - tRef) := by omega
  have hsumm_t : Summable fun j => (a j) ^ t :=
    summable_pow_of_sq ha0 ha1 hsq ht2
  have hsumm_ref : Summable fun j => (a j) ^ tRef :=
    summable_pow_of_sq ha0 ha1 hsq hRef
  have hterm : ∀ j, (a j) ^ t ≤
      Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * (a j) ^ tRef := by
    intro j
    have hpow_le : (a j) ^ (t - tRef) ≤ (Real.exp (-δ)) ^ (t - tRef) :=
      pow_le_pow_left₀ (ha0 j) (hgap j) _
    have hexp : (Real.exp (-δ)) ^ (t - tRef) =
        Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) := by
      rw [← Real.exp_natCast_mul]
      congr 1
      ring
    have hpow : (a j) ^ t = (a j) ^ tRef * (a j) ^ (t - tRef) := by
      conv_lhs => rw [hMeq]
      rw [pow_add]
    rw [hpow]
    calc (a j) ^ tRef * (a j) ^ (t - tRef)
        ≤ (a j) ^ tRef * Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) := by
          apply mul_le_mul_of_nonneg_left (le_trans hpow_le (le_of_eq hexp))
            (pow_nonneg (ha0 j) tRef)
      _ = Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * (a j) ^ tRef := by ring
  have hsumm_rhs : Summable fun j =>
      Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * (a j) ^ tRef :=
    hsumm_ref.mul_left _
  calc (∑' j, (a j) ^ t)
      ≤ ∑' j, Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * (a j) ^ tRef :=
        Summable.tsum_le_tsum hterm hsumm_t hsumm_rhs
    _ = Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * ∑' j, (a j) ^ tRef :=
        tsum_mul_left

end

end YM.W25A

/-! ## Decay lemmas for a `FluxSpectrum` -/

namespace YM.W20A.FluxSpectrum

open YM.W25A

variable (F : FluxSpectrum)

lemma theta0_decay {tRef t : ℕ} (hRef : 2 ≤ tRef) (hle : tRef ≤ t)
    {δ : ℝ} (hgap : ∀ j, F.neutral j ≤ Real.exp (-δ)) :
    F.theta0 t ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.theta0 tRef :=
  tsum_pow_decay F.neutral_nonneg F.neutral_le_one F.neutral_sq hRef hle hgap

lemma thetaE_decay (e : Fin 7) {tRef t : ℕ} (hRef : 2 ≤ tRef)
    (hle : tRef ≤ t) {δ : ℝ} (hgap : ∀ j, F.flux e j ≤ Real.exp (-δ)) :
    F.thetaE e t ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaE e tRef :=
  tsum_pow_decay (F.flux_nonneg e) (F.flux_le_one e) (F.flux_sq e) hRef hle hgap

lemma thetaFlux_decay {tRef t : ℕ} (hRef : 2 ≤ tRef) (hle : tRef ≤ t)
    {δ : ℝ} (hgap : ∀ e j, F.flux e j ≤ Real.exp (-δ)) :
    F.thetaFlux t ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaFlux tRef := by
  calc F.thetaFlux t = ∑ e : Fin 7, F.thetaE e t := rfl
    _ ≤ ∑ e : Fin 7, Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaE e tRef := by
        apply Finset.sum_le_sum
        intro e _
        exact F.thetaE_decay e hRef hle (fun j => hgap e j)
    _ = Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * ∑ e : Fin 7, F.thetaE e tRef := by
        rw [Finset.mul_sum]
    _ = Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaFlux tRef := rfl

lemma thetaTot_decay {tRef t : ℕ} (hRef : 2 ≤ tRef) (hle : tRef ≤ t)
    {δ : ℝ}
    (h0 : ∀ j, F.neutral j ≤ Real.exp (-δ))
    (hF : ∀ e j, F.flux e j ≤ Real.exp (-δ)) :
    F.thetaTot t ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaTot tRef := by
  have h0dec : F.theta0 t ≤
      Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.theta0 tRef :=
    F.theta0_decay hRef hle h0
  have hFdec : F.thetaFlux t ≤
      Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaFlux tRef :=
    F.thetaFlux_decay hRef hle hF
  unfold FluxSpectrum.thetaTot
  calc F.theta0 t + F.thetaFlux t
      ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.theta0 tRef +
        Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * F.thetaFlux tRef :=
        add_le_add h0dec hFdec
    _ = Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) *
        (F.theta0 tRef + F.thetaFlux tRef) := by ring

end YM.W20A.FluxSpectrum

namespace YM.W25A

open scoped BigOperators
open YM.W20A
open YM.W4B

noncomputable section

/-! ## Four split tori -/

/-- Four transverse tori with neutral plus seven electric-flux sectors each. -/
structure SplitFourTorus where
  spec : Fin 4 → FluxSpectrum

namespace SplitFourTorus

variable (X : SplitFourTorus)

def theta0 (i : Fin 4) (t : ℕ) : ℝ := (X.spec i).theta0 t
def thetaFlux (i : Fin 4) (t : ℕ) : ℝ := (X.spec i).thetaFlux t
def thetaTot (i : Fin 4) (t : ℕ) : ℝ := (X.spec i).thetaTot t
def Z4 (i : Fin 4) (t : ℕ) : ℝ := 1 + X.thetaTot i t
def b4 (i : Fin 4) (t : ℕ) : ℝ :=
  2 * Real.log (X.Z4 i t) - Real.log (X.Z4 i (2 * t))
def D4 (t : ℕ) : ℝ := ∑ i : Fin 4, torusWeight i * X.b4 i t
def qAct (i : Fin 4) (t : ℕ) : ℝ := X.thetaFlux i t / (1 + X.theta0 i t)

lemma theta0_nonneg (i : Fin 4) (t : ℕ) : 0 ≤ X.theta0 i t :=
  (X.spec i).theta0_nonneg t

lemma thetaFlux_nonneg (i : Fin 4) (t : ℕ) : 0 ≤ X.thetaFlux i t :=
  (X.spec i).thetaFlux_nonneg t

lemma thetaTot_nonneg (i : Fin 4) (t : ℕ) : 0 ≤ X.thetaTot i t :=
  (X.spec i).thetaTot_nonneg t

lemma thetaTot_eq (i : Fin 4) (t : ℕ) :
    X.thetaTot i t = X.theta0 i t + X.thetaFlux i t := rfl

lemma qAct_nonneg (i : Fin 4) (t : ℕ) : 0 ≤ X.qAct i t := by
  unfold qAct
  exact div_nonneg (X.thetaFlux_nonneg i t)
    (by linarith [X.theta0_nonneg i t])

lemma Z4_pos (i : Fin 4) (t : ℕ) : 0 < X.Z4 i t := by
  unfold Z4
  linarith [X.thetaTot_nonneg i t]

lemma Z4_ge_one (i : Fin 4) (t : ℕ) : 1 ≤ X.Z4 i t := by
  unfold Z4
  linarith [X.thetaTot_nonneg i t]

lemma thetaTot_two_mul_le_sq (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.thetaTot i (2 * t) ≤ (X.thetaTot i t) ^ 2 :=
  (X.spec i).thetaTot_two_mul_le_sq ht

lemma thetaTot_two_mul_le_self (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.thetaTot i (2 * t) ≤ X.thetaTot i t :=
  (X.spec i).thetaTot_two_mul_le_self ht

lemma Z4_two_mul_le_sq (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.Z4 i (2 * t) ≤ (X.Z4 i t) ^ 2 := by
  unfold Z4
  have h := X.thetaTot_two_mul_le_sq i ht
  have h0 := X.thetaTot_nonneg i t
  nlinarith

lemma b4_nonneg (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) : 0 ≤ X.b4 i t := by
  have hZ := X.Z4_two_mul_le_sq i ht
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hZ
  have hlog2 : Real.log ((X.Z4 i t) ^ 2) = 2 * Real.log (X.Z4 i t) := by
    rw [Real.log_pow]; norm_num
  unfold b4
  linarith

lemma D4_nonneg {t : ℕ} (ht : 2 ≤ t) : 0 ≤ X.D4 t := by
  unfold D4
  apply Finset.sum_nonneg
  intro i _
  exact mul_nonneg (torusWeight_nonneg i) (X.b4_nonneg i ht)

lemma b4_le_two_log (i : Fin 4) (t : ℕ) :
    X.b4 i t ≤ 2 * Real.log (1 + X.thetaTot i t) := by
  unfold b4 Z4
  have hθ := X.thetaTot_nonneg i (2 * t)
  have hlog : 0 ≤ Real.log (1 + X.thetaTot i (2 * t)) :=
    Real.log_nonneg (by linarith)
  linarith

lemma log_one_add_thetaTot_le_b4 (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    Real.log (1 + X.thetaTot i t) ≤ X.b4 i t := by
  have hle : X.Z4 i (2 * t) ≤ X.Z4 i t := by
    unfold Z4
    have h := X.thetaTot_two_mul_le_self i ht
    linarith
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hle
  unfold b4 Z4 at hlog ⊢
  linarith

lemma fPurity_thetaTot_le_b4 (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    fPurity (X.thetaTot i t) ≤ X.b4 i t := by
  have hZ : X.Z4 i (2 * t) ≤ 1 + (X.thetaTot i t) ^ 2 := by
    unfold Z4
    have h := X.thetaTot_two_mul_le_sq i ht
    linarith
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hZ
  have hlog' : Real.log (1 + X.thetaTot i (2 * t)) ≤
      Real.log (1 + (X.thetaTot i t) ^ 2) := by
    simpa [Z4] using hlog
  unfold b4 Z4 fPurity
  linarith

theorem E_iff_twoTime (t : ℕ) :
    X.D4 t ≤ Dstar ↔
      ∑ i : Fin 4, torusWeight i *
        (2 * Real.log (1 + X.thetaTot i t) -
          Real.log (1 + X.thetaTot i (2 * t))) ≤ Dstar := by
  unfold D4 b4 Z4
  rfl

theorem singleTime_sufficient {t : ℕ} {Y : Fin 4 → ℝ}
    (hθ : ∀ i, X.thetaTot i t ≤ Y i)
    (hsum : ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i)) ≤ Dstar) :
    X.D4 t ≤ Dstar := by
  calc X.D4 t = ∑ i : Fin 4, torusWeight i * X.b4 i t := rfl
    _ ≤ ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i)) := by
        apply Finset.sum_le_sum
        intro i _
        apply mul_le_mul_of_nonneg_left _ (torusWeight_nonneg i)
        have h1 := X.b4_le_two_log i t
        have hpos : 0 < 1 + X.thetaTot i t := by
          have := X.thetaTot_nonneg i t; linarith
        have hlog : Real.log (1 + X.thetaTot i t) ≤ Real.log (1 + Y i) :=
          Real.log_le_log hpos (by linarith [hθ i])
        linarith
    _ ≤ Dstar := hsum

theorem uniform_singleTime_sufficient {t : ℕ} {Y : ℝ} (hY0 : 0 ≤ Y)
    (hθ : ∀ i, X.thetaTot i t ≤ Y) (hY : Y ≤ etaStar) :
    X.D4 t ≤ Dstar := by
  apply X.singleTime_sufficient hθ
  have hsumw : ∑ i : Fin 4, torusWeight i = (15 : ℝ) := sum_torusWeight
  have hlog : Real.log (1 + Y) ≤ Real.log (1 + etaStar) :=
    Real.log_le_log (by linarith) (by linarith [etaStar_pos])
  have h30 : 30 * Real.log (1 + Y) ≤ 30 * Real.log (1 + etaStar) := by linarith
  rw [thirty_log_etaStar] at h30
  calc ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y))
      = (∑ i : Fin 4, torusWeight i) * (2 * Real.log (1 + Y)) := by
        rw [Finset.sum_mul]
    _ = 30 * Real.log (1 + Y) := by rw [hsumw]; ring
    _ ≤ Dstar := h30

theorem E_bracket_le_delta (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) (hE : X.D4 t ≤ Dstar) :
    X.b4 i t ≤ delta i := by
  have hnonneg : ∀ j ∈ (Finset.univ : Finset (Fin 4)),
      0 ≤ torusWeight j * X.b4 j t := by
    intro j _
    exact mul_nonneg (torusWeight_nonneg j) (X.b4_nonneg j ht)
  have hsingle : torusWeight i * X.b4 i t ≤ X.D4 t := by
    unfold D4
    exact Finset.single_le_sum hnonneg (Finset.mem_univ i)
  have hwpos : 0 < torusWeight i := by
    unfold torusWeight; fin_cases i <;> norm_num
  have hle : X.b4 i t ≤ Dstar / torusWeight i := by
    rw [le_div_iff₀ hwpos]
    simpa [mul_comm] using le_trans hsingle hE
  have htw : torusWeight i = dirWeight i := by
    fin_cases i <;> norm_num [torusWeight, dirWeight]
  rw [htw] at hle
  exact hle

theorem E_thetaTot_le_tSharp (i : Fin 4) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    X.thetaTot i t ≤ tSharp i := by
  have hbi := X.E_bracket_le_delta i ht hE
  have hlog := X.log_one_add_thetaTot_le_b4 i ht
  have hlogδ : Real.log (1 + X.thetaTot i t) ≤ delta i := le_trans hlog hbi
  have hexp_lt : Real.exp (delta i) < 2 := by
    have := Real.exp_lt_exp.mpr (delta_lt_log_two i)
    rwa [Real.exp_log (by norm_num : (0 : ℝ) < 2)] at this
  have hθlt : X.thetaTot i t < 1 := by
    have h := Real.exp_le_exp.mpr hlogδ
    rw [Real.exp_log (by linarith [X.thetaTot_nonneg i t])] at h
    linarith
  have hf : fPurity (X.thetaTot i t) ≤ delta i :=
    le_trans (X.fPurity_thetaTot_le_b4 i ht) hbi
  exact (fPurity_le_iff_tSharp (X.thetaTot_nonneg i t) (le_of_lt hθlt)).mp hf

theorem E_neutral_pow_le_tSharp (i : Fin 4) (j : ℕ) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    ((X.spec i).neutral j) ^ t ≤ tSharp i := by
  have h1 : ((X.spec i).neutral j) ^ t ≤ X.theta0 i t :=
    (X.spec i).neutral_pow_le_theta0 j ht
  have h2 : X.theta0 i t ≤ X.thetaTot i t := by
    rw [thetaTot_eq]
    linarith [X.thetaFlux_nonneg i t]
  exact le_trans h1 (le_trans h2 (X.E_thetaTot_le_tSharp i ht hE))

theorem E_flux_pow_le_tSharp (i : Fin 4) (e : Fin 7) (j : ℕ) {t : ℕ}
    (ht : 2 ≤ t) (hE : X.D4 t ≤ Dstar) :
    ((X.spec i).flux e j) ^ t ≤ tSharp i := by
  have h1 : ((X.spec i).flux e j) ^ t ≤ X.thetaFlux i t :=
    (X.spec i).flux_pow_le_thetaFlux e j ht
  have h2 : X.thetaFlux i t ≤ X.thetaTot i t := by
    rw [thetaTot_eq]
    linarith [X.theta0_nonneg i t]
  exact le_trans h1 (le_trans h2 (X.E_thetaTot_le_tSharp i ht hE))

theorem E_qAct_le_tSharp (i : Fin 4) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    X.qAct i t ≤ tSharp i := by
  unfold qAct
  have hden : (1 : ℝ) ≤ 1 + X.theta0 i t := by linarith [X.theta0_nonneg i t]
  have hle : X.thetaFlux i t / (1 + X.theta0 i t) ≤ X.thetaFlux i t :=
    div_le_self (X.thetaFlux_nonneg i t) hden
  have hFl : X.thetaFlux i t ≤ X.thetaTot i t := by
    rw [thetaTot_eq]; linarith [X.theta0_nonneg i t]
  exact le_trans hle (le_trans hFl (X.E_thetaTot_le_tSharp i ht hE))

theorem E_neutral_le_exp_gap (i : Fin 4) (j : ℕ) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    (X.spec i).neutral j ≤
      Real.exp (-(Real.log (1 / tSharp i)) / (t : ℝ)) := by
  have hpow := X.E_neutral_pow_le_tSharp i j ht hE
  have h := le_exp_log_div_of_pow_le ((X.spec i).neutral_nonneg j) (tSharp_pos i)
    (by omega : 0 < t) hpow
  convert h using 2
  rw [show (1 : ℝ) / tSharp i = (tSharp i)⁻¹ from one_div _, Real.log_inv]
  ring

theorem E_flux_le_exp_gap (i : Fin 4) (e : Fin 7) (j : ℕ) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    (X.spec i).flux e j ≤
      Real.exp (-(Real.log (1 / tSharp i)) / (t : ℝ)) := by
  have hpow := X.E_flux_pow_le_tSharp i e j ht hE
  have h := le_exp_log_div_of_pow_le ((X.spec i).flux_nonneg e j) (tSharp_pos i)
    (by omega : 0 < t) hpow
  convert h using 2
  rw [show (1 : ℝ) / tSharp i = (tSharp i)⁻¹ from one_div _, Real.log_inv]
  ring

/-! ## FVC sufficiency: flux and twist forms -/

lemma thetaTot_le_of_gap (i : Fin 4) {tRef t : ℕ} (hRef : 2 ≤ tRef)
    (hle : tRef ≤ t) {δ Θ : ℝ}
    (h0 : ∀ j, (X.spec i).neutral j ≤ Real.exp (-δ))
    (hF : ∀ e j, (X.spec i).flux e j ≤ Real.exp (-δ))
    (htr : X.thetaTot i tRef ≤ Θ) :
    X.thetaTot i t ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) * Θ := by
  have hdec := (X.spec i).thetaTot_decay hRef hle h0 hF
  have hfac : 0 ≤ Real.exp (-(δ * ((t - tRef : ℕ) : ℝ))) := le_of_lt (Real.exp_pos _)
  exact le_trans hdec (mul_le_mul_of_nonneg_left htr hfac)

/-- **FVC sufficiency, split neutral/flux form** (Theorem 2.2). -/
theorem FVC_flux_sufficient (t : ℕ) (_ht : 2 ≤ t)
    (tRef tF : Fin 4 → ℕ)
    (hRef : ∀ i, 2 ≤ tRef i) (hRefle : ∀ i, tRef i ≤ t)
    (hFref : ∀ i, 2 ≤ tF i) (hFle : ∀ i, tF i ≤ t)
    (m Delta : Fin 4 → ℝ) (Theta Phi : Fin 4 → ℝ)
    (h0gap : ∀ i j, (X.spec i).neutral j ≤ Real.exp (-(m i)))
    (hfgap : ∀ i e j, (X.spec i).flux e j ≤ Real.exp (-(Delta i)))
    (h0tr : ∀ i, X.theta0 i (tRef i) ≤ Theta i)
    (hftr : ∀ i, X.thetaFlux i (tF i) ≤ Phi i)
    (hsum : ∑ i : Fin 4, torusWeight i *
        (2 * Real.log (1 +
          (Theta i * Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) +
           Phi i * Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ)))))) ≤ Dstar) :
    X.D4 t ≤ Dstar := by
  apply X.singleTime_sufficient (Y := fun i =>
    Theta i * Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) +
    Phi i * Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))))
  · intro i
    have h0dec := (X.spec i).theta0_decay (hRef i) (hRefle i) (h0gap i)
    have hFdec := (X.spec i).thetaFlux_decay (hFref i) (hFle i) (hfgap i)
    have hfac0 : 0 ≤ Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) :=
      le_of_lt (Real.exp_pos _)
    have hfacF : 0 ≤ Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) :=
      le_of_lt (Real.exp_pos _)
    have h0le : X.theta0 i t ≤
        Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) * Theta i := by
      calc X.theta0 i t
          ≤ Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) * X.theta0 i (tRef i) := h0dec
        _ ≤ Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) * Theta i :=
            mul_le_mul_of_nonneg_left (h0tr i) hfac0
    have hFle' : X.thetaFlux i t ≤
        Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) * Phi i := by
      calc X.thetaFlux i t
          ≤ Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) * X.thetaFlux i (tF i) := hFdec
        _ ≤ Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) * Phi i :=
            mul_le_mul_of_nonneg_left (hftr i) hfacF
    have hsum' := add_le_add h0le hFle'
    have hcomm : Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) * Theta i +
        Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) * Phi i =
        Theta i * Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))) +
        Phi i * Real.exp (-(Delta i * ((t - tF i : ℕ) : ℝ))) := by ring
    rw [thetaTot_eq]
    linarith
  · exact hsum

/-- **FVC sufficiency, twist-weight form**: if zero-flux trace at the box time
is at most `Z_i` and the flux ratio `q_i = θ_flux/(1+θ_0)` is at most `q_i*`,
then the `(1+Z_i)(1+q_i*)` criterion implies `E`. -/
theorem FVC_twist_sufficient (t : ℕ) (Z q : Fin 4 → ℝ)
    (_hZ0 : ∀ i, 0 ≤ Z i) (_hq0 : ∀ i, 0 ≤ q i)
    (hZ : ∀ i, X.theta0 i t ≤ Z i)
    (hq : ∀ i, X.qAct i t ≤ q i)
    (hsum : ∑ i : Fin 4, torusWeight i *
      (2 * Real.log ((1 + Z i) * (1 + q i))) ≤ Dstar) :
    X.D4 t ≤ Dstar := by
  apply X.singleTime_sufficient (Y := fun i => (1 + Z i) * (1 + q i) - 1)
  · intro i
    have hden : 0 < 1 + X.theta0 i t := by linarith [X.theta0_nonneg i t]
    have hqeq : X.thetaFlux i t = X.qAct i t * (1 + X.theta0 i t) := by
      unfold qAct
      field_simp [ne_of_gt hden]
    have hzle : 1 + X.theta0 i t ≤ 1 + Z i := by linarith [hZ i]
    have hqa : 1 + X.qAct i t ≤ 1 + q i := by linarith [hq i]
    have hprod : (1 + X.theta0 i t) * (1 + X.qAct i t) ≤
        (1 + Z i) * (1 + q i) :=
      mul_le_mul hzle hqa (by linarith [X.qAct_nonneg i t]) (by linarith [X.theta0_nonneg i t, hzle])
    have hYeq : X.thetaTot i t = (1 + X.theta0 i t) * (1 + X.qAct i t) - 1 := by
      rw [thetaTot_eq, hqeq]; ring
    rw [hYeq]
    linarith
  · calc ∑ i : Fin 4, torusWeight i *
          (2 * Real.log (1 + ((1 + Z i) * (1 + q i) - 1)))
        = ∑ i : Fin 4, torusWeight i *
          (2 * Real.log ((1 + Z i) * (1 + q i))) := by
          apply Finset.sum_congr rfl
          intro i _
          have h1 : 1 + ((1 + Z i) * (1 + q i) - 1) = (1 + Z i) * (1 + q i) := by ring
          rw [h1]
      _ ≤ Dstar := hsum

/-- **Full-gap FVC, per-torus form** (Corollary 2.3): a full gap `m_i` on every
sector and the total trace at a shorter time `Θ_i`. -/
theorem FVC_fullGap_sufficient (t : ℕ) (_ht : 2 ≤ t)
    (tRef : Fin 4 → ℕ) (hRef : ∀ i, 2 ≤ tRef i) (hRefle : ∀ i, tRef i ≤ t)
    (m Theta : Fin 4 → ℝ)
    (hgap0 : ∀ i j, (X.spec i).neutral j ≤ Real.exp (-(m i)))
    (hgapF : ∀ i e j, (X.spec i).flux e j ≤ Real.exp (-(m i)))
    (htr : ∀ i, X.thetaTot i (tRef i) ≤ Theta i)
    (hsum : ∑ i : Fin 4, torusWeight i *
        (2 * Real.log (1 +
          Theta i * Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))))) ≤ Dstar) :
    X.D4 t ≤ Dstar := by
  apply X.singleTime_sufficient (Y := fun i =>
    Theta i * Real.exp (-(m i * ((t - tRef i : ℕ) : ℝ))))
  · intro i
    have h := X.thetaTot_le_of_gap i (hRef i) (hRefle i) (hgap0 i) (hgapF i) (htr i)
    simpa [mul_comm] using h
  · exact hsum

/-- **Optimal full-gap FVC in physical units** (Corollary 2.3): with
`ℓ0 = t a`, `ℓref = tRef a`, gap `m`, reference trace `Θ > 0`, and the exact
optimal threshold `ℓ0 ≥ ℓref + m⁻¹ (log Θ + log C_opt)`, one has `E`. -/
theorem FVC_fullGap_optimalThreshold (a m ℓ0 ℓref Θ : ℝ) {tRef t : ℕ}
    (_ha : 0 < a) (hm : 0 < m) (hRef : 2 ≤ tRef) (hle : tRef ≤ t)
    (hℓ0 : ℓ0 = (t : ℝ) * a) (hℓref : ℓref = (tRef : ℝ) * a)
    (hΘpos : 0 < Θ)
    (hgap0 : ∀ i j, (X.spec i).neutral j ≤ Real.exp (-(m * a)))
    (hgapF : ∀ i e j, (X.spec i).flux e j ≤ Real.exp (-(m * a)))
    (htr : ∀ i, X.thetaTot i tRef ≤ Θ)
    (hlen : ℓ0 ≥ ℓref + (1 / m) * (Real.log Θ + Real.log Copt)) :
    X.D4 t ≤ Dstar := by
  have hτ : ℓ0 - ℓref ≥ (1 / m) * (Real.log Θ + Real.log Copt) := by linarith
  have hopt := (fullGap_optimal_iff hΘpos hm).mpr hτ
  have hsub : ℓ0 - ℓref = ((t - tRef : ℕ) : ℝ) * a := by
    rw [hℓ0, hℓref, Nat.cast_sub hle]; ring
  have hexp_eq : Real.exp (-(m * a * ((t - tRef : ℕ) : ℝ))) =
      Real.exp (-(m * (ℓ0 - ℓref))) := by
    rw [hsub]; ring_nf
  have hY : ∀ i, X.thetaTot i t ≤ etaStar := by
    intro i
    have hdec := X.thetaTot_le_of_gap i hRef hle (hgap0 i) (hgapF i) (htr i)
    rw [hexp_eq] at hdec
    have hcomm : Real.exp (-(m * (ℓ0 - ℓref))) * Θ =
        Θ * Real.exp (-(m * (ℓ0 - ℓref))) := by ring
    rw [hcomm] at hdec
    exact le_trans hdec hopt
  exact X.uniform_singleTime_sufficient (le_of_lt etaStar_pos) hY (le_refl etaStar)

/-- **Old `2055` full-gap FVC**: the Smith/report condition with `2055`
implies `E` (and is slightly stronger than the optimal `C_opt` threshold). -/
theorem FVC_fullGap_old2055 (a m ℓ0 ℓref Θ : ℝ) {tRef t : ℕ}
    (ha : 0 < a) (hm : 0 < m) (hRef : 2 ≤ tRef) (hle : tRef ≤ t)
    (hℓ0 : ℓ0 = (t : ℝ) * a) (hℓref : ℓref = (tRef : ℝ) * a)
    (hΘpos : 0 < Θ)
    (hgap0 : ∀ i j, (X.spec i).neutral j ≤ Real.exp (-(m * a)))
    (hgapF : ∀ i e j, (X.spec i).flux e j ≤ Real.exp (-(m * a)))
    (htr : ∀ i, X.thetaTot i tRef ≤ Θ)
    (hlen : ℓ0 ≥ ℓref + (1 / m) * Real.log (2055 * Θ)) :
    X.D4 t ≤ Dstar := by
  have hτ : ℓ0 - ℓref ≥ (1 / m) * Real.log (2055 * Θ) := by linarith
  have hoptτ : ℓ0 - ℓref ≥ (1 / m) * (Real.log Θ + Real.log Copt) :=
    old2055_implies_optimal hΘpos hm hτ
  exact X.FVC_fullGap_optimalThreshold a m ℓ0 ℓref Θ ha hm hRef hle hℓ0 hℓref
    hΘpos hgap0 hgapF htr (by linarith)

/-- **Uniform split flux threshold** (2.10): if the zero-flux and flux gaps and
shorter-time traces are uniform and
`Θ e^{-m0 τ0} + Φ e^{-Δ τf} ≤ eta_*`, then `E`. -/
theorem FVC_uniformFlux_sufficient (t : ℕ) (_ht : 2 ≤ t)
    (t0 tf : ℕ) (h0ref : 2 ≤ t0) (h0le : t0 ≤ t)
    (hFref : 2 ≤ tf) (hFle : tf ≤ t)
    (m0 Delta Theta Phi : ℝ)
    (h0gap : ∀ i j, (X.spec i).neutral j ≤ Real.exp (-m0))
    (hfgap : ∀ i e j, (X.spec i).flux e j ≤ Real.exp (-Delta))
    (h0tr : ∀ i, X.theta0 i t0 ≤ Theta)
    (hftr : ∀ i, X.thetaFlux i tf ≤ Phi)
    (hthr : Theta * Real.exp (-(m0 * ((t - t0 : ℕ) : ℝ))) +
      Phi * Real.exp (-(Delta * ((t - tf : ℕ) : ℝ))) ≤ etaStar) :
    X.D4 t ≤ Dstar := by
  have hTheta0 : 0 ≤ Theta := le_trans (X.theta0_nonneg 0 t0) (h0tr 0)
  have hPhi0 : 0 ≤ Phi := le_trans (X.thetaFlux_nonneg 0 tf) (hftr 0)
  let Y : ℝ := Theta * Real.exp (-(m0 * ((t - t0 : ℕ) : ℝ))) +
    Phi * Real.exp (-(Delta * ((t - tf : ℕ) : ℝ)))
  have hY0 : 0 ≤ Y := by
    dsimp [Y]
    positivity
  apply X.uniform_singleTime_sufficient hY0 (Y := Y)
  · intro i
    have h0dec := (X.spec i).theta0_decay h0ref h0le (h0gap i)
    have hFdec := (X.spec i).thetaFlux_decay hFref hFle (hfgap i)
    have hfac0 : 0 ≤ Real.exp (-(m0 * ((t - t0 : ℕ) : ℝ))) := le_of_lt (Real.exp_pos _)
    have hfacF : 0 ≤ Real.exp (-(Delta * ((t - tf : ℕ) : ℝ))) := le_of_lt (Real.exp_pos _)
    have h0le' : X.theta0 i t ≤ Real.exp (-(m0 * ((t - t0 : ℕ) : ℝ))) * Theta :=
      le_trans h0dec (mul_le_mul_of_nonneg_left (h0tr i) hfac0)
    have hFle' : X.thetaFlux i t ≤
        Real.exp (-(Delta * ((t - tf : ℕ) : ℝ))) * Phi :=
      le_trans hFdec (mul_le_mul_of_nonneg_left (hftr i) hfacF)
    have hsum' := add_le_add h0le' hFle'
    have hcomm : Real.exp (-(m0 * ((t - t0 : ℕ) : ℝ))) * Theta +
        Real.exp (-(Delta * ((t - tf : ℕ) : ℝ))) * Phi = Y := by
      dsimp [Y]; ring
    rw [thetaTot_eq]
    linarith
  · exact hthr

/-- **Uniform twist threshold** (2.11): with `Z = Θ e^{-m0 τ0}`, if
`(1+Z)(1+q*) ≤ exp(1/2055)`, then `E`. -/
theorem FVC_twist_uniform_sufficient (t : ℕ) (Z q : ℝ)
    (hZ0 : 0 ≤ Z) (hq0 : 0 ≤ q)
    (hZ : ∀ i, X.theta0 i t ≤ Z)
    (hq : ∀ i, X.qAct i t ≤ q)
    (hexp : (1 + Z) * (1 + q) ≤ Real.exp (1 / 2055)) :
    X.D4 t ≤ Dstar := by
  have hprod1 : 1 ≤ (1 + Z) * (1 + q) := by
    have h1z : 1 ≤ 1 + Z := by linarith
    have h1q : 1 ≤ 1 + q := by linarith
    nlinarith
  have hY0 : 0 ≤ (1 + Z) * (1 + q) - 1 := by linarith
  have hY : (1 + Z) * (1 + q) - 1 ≤ etaStar := by
    unfold etaStar
    linarith
  apply X.uniform_singleTime_sufficient hY0 (Y := (1 + Z) * (1 + q) - 1)
  · intro i
    have hden : 0 < 1 + X.theta0 i t := by linarith [X.theta0_nonneg i t]
    have hqeq : X.thetaFlux i t = X.qAct i t * (1 + X.theta0 i t) := by
      unfold qAct
      field_simp [ne_of_gt hden]
    have hzle : 1 + X.theta0 i t ≤ 1 + Z := by linarith [hZ i]
    have hqa : 1 + X.qAct i t ≤ 1 + q := by linarith [hq i]
    have hprod : (1 + X.theta0 i t) * (1 + X.qAct i t) ≤ (1 + Z) * (1 + q) :=
      mul_le_mul hzle hqa (by linarith [X.qAct_nonneg i t]) (by linarith [hZ0])
    have hYeq : X.thetaTot i t = (1 + X.theta0 i t) * (1 + X.qAct i t) - 1 := by
      rw [thetaTot_eq, hqeq]; ring
    rw [hYeq]
    linarith
  · exact hY

end SplitFourTorus

end

end YM.W25A
