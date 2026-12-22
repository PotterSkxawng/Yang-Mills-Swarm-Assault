import Mathlib
import YM.W7A.PSTS

/-!
# W20A.Basic - abstract transfer-spectrum objects and the sharp purity function

This module sets up the deterministic, finite-transfer-spectrum language used to
formalize the report implications of Smith's defect `E`:

* `fPurity q = 2 log (1+q) - log (1+q^2)` and its sharp root `qStar` of
  `fPurity q = 1/548` (the SU(2) constant of `E_WILSON_LOOPS.md` Lemma 2.1).
* `FluxSpectrum`: a zero-flux (neutral) excited eigenvalue sequence and seven
  electric centre-flux eigenvalue sequences, all in `[0,1]` with square-summable
  tails.  Trace functions `theta0`, `thetaE`, `thetaFlux`, `thetaTot`, `Ztot`.
* elementary summability and time-monotonicity lemmas.
* a small bridge to `YM.W7A.TransferSpectrum` (`trace_eq_one_add_excited`).

No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W20A

open scoped BigOperators

noncomputable section

/-! ## The sharp purity-flux function and its root -/

/-- Sharp purity-flux function `f(q) = 2 log (1+q) - log (1+q^2)`. -/
noncomputable def fPurity (q : ℝ) : ℝ :=
  2 * Real.log (1 + q) - Real.log (1 + q ^ 2)

lemma fPurity_zero : fPurity 0 = 0 := by
  simp [fPurity]

lemma fPurity_one : fPurity 1 = Real.log 2 := by
  unfold fPurity
  norm_num
  ring

lemma continuousOn_fPurity : ContinuousOn fPurity (Set.Icc (0 : ℝ) 1) := by
  unfold fPurity
  have h1 : ContinuousOn (fun x : ℝ => 1 + x) (Set.Icc (0 : ℝ) 1) :=
    continuous_const.continuousOn.add continuous_id.continuousOn
  have h2 : ContinuousOn (fun x : ℝ => 1 + x ^ 2) (Set.Icc (0 : ℝ) 1) :=
    continuous_const.continuousOn.add (continuous_id.pow 2).continuousOn
  have hl1 : ContinuousOn (fun x : ℝ => Real.log (1 + x)) (Set.Icc (0 : ℝ) 1) :=
    h1.log (fun x hx => by have := hx.1; linarith)
  have hl2 : ContinuousOn (fun x : ℝ => Real.log (1 + x ^ 2)) (Set.Icc (0 : ℝ) 1) :=
    h2.log (fun x _ => by positivity)
  exact (continuousOn_const.mul hl1).sub hl2

/-- `fPurity` is strictly increasing on `[0,1]`. -/
lemma fPurity_strictMonoOn : StrictMonoOn fPurity (Set.Icc (0 : ℝ) 1) := by
  intro x hx y hy hxy
  unfold fPurity
  have hx0 : 0 ≤ x := hx.1
  have hy0 : 0 ≤ y := le_trans hx0 (le_of_lt hxy)
  have hy1 : y ≤ 1 := hy.2
  have hxlt1 : x < 1 := lt_of_lt_of_le hxy hy1
  have hpos1x : 0 < 1 + x := by linarith
  have hpos1y : 0 < 1 + y := by linarith
  have hposx2 : 0 < 1 + x ^ 2 := by positivity
  have hposy2 : 0 < 1 + y ^ 2 := by positivity
  have hxy_lt : x * y < 1 := by
    have hmul : x * y ≤ x * 1 := mul_le_mul_of_nonneg_left hy1 hx0
    linarith
  have hprod : (1 + x) ^ 2 * (1 + y ^ 2) < (1 + y) ^ 2 * (1 + x ^ 2) := by
    have hfac : (1 + y) ^ 2 * (1 + x ^ 2) - (1 + x) ^ 2 * (1 + y ^ 2) =
        2 * (y - x) * (1 - x * y) := by ring
    have h1 : 0 < y - x := sub_pos.mpr hxy
    have h2 : 0 < 1 - x * y := by linarith
    have hpos : 0 < 2 * (y - x) * (1 - x * y) := by positivity
    linarith
  have hlog := Real.log_lt_log (by positivity : 0 < (1 + x) ^ 2 * (1 + y ^ 2)) hprod
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity)] at hlog
  rw [Real.log_pow (1 + x) 2, Real.log_pow (1 + y) 2] at hlog
  norm_num at hlog
  linarith

lemma fPurity_lt_of_lt {x y : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hy0 : 0 ≤ y)
    (hy1 : y ≤ 1) (hxy : x < y) : fPurity x < fPurity y :=
  fPurity_strictMonoOn ⟨hx0, hx1⟩ ⟨hy0, hy1⟩ hxy

lemma exists_qStar : ∃ q : ℝ, 0 < q ∧ q < 1 ∧ fPurity q = 1 / 548 := by
  have hcont : ContinuousOn fPurity (Set.Icc (0 : ℝ) 1) := continuousOn_fPurity
  have hlog2 : (1 : ℝ) / 548 < Real.log 2 := by
    have hc : (1 : ℝ) / 548 < 0.6931471803 := by norm_num
    linarith [Real.log_two_gt_d9]
  have hmem : (1 / 548 : ℝ) ∈ Set.Icc (fPurity 0) (fPurity 1) := by
    rw [fPurity_zero, fPurity_one]
    exact ⟨by norm_num, le_of_lt hlog2⟩
  obtain ⟨q, hqIcc, hqval⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hcont hmem
  have hq0 : 0 < q := by
    rcases eq_or_lt_of_le hqIcc.1 with h | h
    · exfalso
      rw [← h, fPurity_zero] at hqval
      norm_num at hqval
    · exact h
  have hq1 : q < 1 := by
    rcases eq_or_lt_of_le hqIcc.2 with h | h
    · exfalso
      rw [h, fPurity_one] at hqval
      linarith
    · exact h
  exact ⟨q, hq0, hq1, hqval⟩

/-- The sharp flux/purity constant `q_* = f^{-1}(1/548)` of report. -/
noncomputable def qStar : ℝ := Classical.choose exists_qStar

lemma qStar_spec : 0 < qStar ∧ qStar < 1 ∧ fPurity qStar = 1 / 548 :=
  Classical.choose_spec exists_qStar

lemma qStar_pos : 0 < qStar := qStar_spec.1

lemma qStar_lt_one : qStar < 1 := qStar_spec.2.1

lemma qStar_nonneg : 0 ≤ qStar := le_of_lt qStar_pos

lemma qStar_le_one : qStar ≤ 1 := le_of_lt qStar_lt_one

lemma fPurity_qStar : fPurity qStar = 1 / 548 := qStar_spec.2.2

lemma fPurity_le_iff_le_qStar {q : ℝ} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    fPurity q ≤ 1 / 548 ↔ q ≤ qStar := by
  constructor
  · intro h
    by_contra hgt
    have hlt : qStar < q := lt_of_not_ge hgt
    have hstrict := fPurity_lt_of_lt qStar_nonneg qStar_le_one hq0 hq1 hlt
    rw [fPurity_qStar] at hstrict
    linarith
  · intro hle
    rcases eq_or_lt_of_le hle with h | hlt
    · rw [h, fPurity_qStar]
    · exact le_of_lt (by
        have hstrict := fPurity_lt_of_lt hq0 hq1 qStar_nonneg qStar_le_one hlt
        rw [fPurity_qStar] at hstrict
        exact hstrict)

/-! ## Summability helpers -/

/-- If `a : ℕ → ℝ` is in `[0,1]` and square-summable, then all powers `a^M` with
`M ≥ 2` are summable. -/
lemma summable_pow_of_sq {a : ℕ → ℝ} (h0 : ∀ i, 0 ≤ a i) (h1 : ∀ i, a i ≤ 1)
    (hsq : Summable fun i => (a i) ^ 2) {M : ℕ} (hM : 2 ≤ M) :
    Summable fun i => (a i) ^ M := by
  refine Summable.of_nonneg_of_le (f := fun i => (a i) ^ 2)
    (g := fun i => (a i) ^ M) ?_ ?_ hsq
  · intro i
    exact pow_nonneg (h0 i) M
  · intro i
    obtain ⟨k, hk⟩ : ∃ k, M = 2 + k := ⟨M - 2, by omega⟩
    subst hk
    rw [pow_add]
    have hk1 : (a i) ^ k ≤ 1 := pow_le_one₀ (h0 i) (h1 i)
    have h2 : 0 ≤ (a i) ^ 2 := pow_nonneg (h0 i) 2
    calc (a i) ^ 2 * (a i) ^ k ≤ (a i) ^ 2 * 1 :=
          mul_le_mul_of_nonneg_left hk1 h2
      _ = (a i) ^ 2 := mul_one _

/-- Diagonal bound `∑ aᵢ bᵢ ≤ (∑ aᵢ)(∑ bᵢ)` for nonnegative summable sequences. -/
lemma tsum_mul_diag_le {a b : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i)
    (hsa : Summable a) (hsb : Summable b) :
    ∑' i, a i * b i ≤ (∑' i, a i) * (∑' i, b i) := by
  apply Real.tsum_le_of_sum_range_le
  · intro n
    exact mul_nonneg (ha n) (hb n)
  · intro N
    have hdiag : ∑ i ∈ Finset.range N, a i * b i ≤
        (∑ i ∈ Finset.range N, a i) * (∑ j ∈ Finset.range N, b j) := by
      rw [Finset.sum_mul_sum]
      apply Finset.sum_le_sum
      intro i hi
      exact Finset.single_le_sum (f := fun j => a i * b j)
        (fun j _ => mul_nonneg (ha i) (hb j)) hi
    have hA : ∑ i ∈ Finset.range N, a i ≤ ∑' i, a i :=
      hsa.sum_le_tsum (Finset.range N) (fun i _ => ha i)
    have hB : ∑ j ∈ Finset.range N, b j ≤ ∑' j, b j :=
      hsb.sum_le_tsum (Finset.range N) (fun j _ => hb j)
    have hprod : (∑ i ∈ Finset.range N, a i) * (∑ j ∈ Finset.range N, b j) ≤
        (∑' i, a i) * (∑' j, b j) :=
      mul_le_mul hA hB (Finset.sum_nonneg fun j _ => hb j) (tsum_nonneg ha)
    exact le_trans hdiag hprod

/-- `∑ aᵢ² ≤ (∑ aᵢ)²` for nonnegative summable `a`. -/
lemma tsum_sq_le_sq_tsum {a : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i) (hsa : Summable a) :
    ∑' i, (a i) ^ 2 ≤ (∑' i, a i) ^ 2 := by
  have h := tsum_mul_diag_le ha ha hsa hsa
  simpa [sq] using h

/-- Finite-sum version: `∑ fᵢ² ≤ (∑ fᵢ)²` for nonnegative finite families. -/
lemma finset_sum_sq_le_sq_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    ∑ i ∈ s, (f i) ^ 2 ≤ (∑ i ∈ s, f i) ^ 2 := by
  have h : ∀ i ∈ s, (f i) ^ 2 ≤ f i * ∑ j ∈ s, f j := by
    intro i hi
    have hle : f i ≤ ∑ j ∈ s, f j := Finset.single_le_sum hf hi
    have := mul_le_mul_of_nonneg_left hle (hf i hi)
    simpa [sq] using this
  calc ∑ i ∈ s, (f i) ^ 2 ≤ ∑ i ∈ s, f i * ∑ j ∈ s, f j :=
        Finset.sum_le_sum h
    _ = (∑ i ∈ s, f i) * (∑ j ∈ s, f j) := by rw [Finset.sum_mul]
    _ = (∑ i ∈ s, f i) ^ 2 := by ring

/-! ## Flux-decomposed transfer spectra -/

/-- Excited transfer spectrum decomposed into the zero-flux (neutral) sector and
the seven nonzero electric centre-flux sectors for `SU(2)`.  The vacuum
eigenvalue `1` is implicit (`Ztot = 1 + thetaTot`). -/
structure FluxSpectrum where
  neutral : ℕ → ℝ
  flux : Fin 7 → ℕ → ℝ
  neutral_nonneg : ∀ j, 0 ≤ neutral j
  neutral_le_one : ∀ j, neutral j ≤ 1
  neutral_sq : Summable fun j => (neutral j) ^ 2
  flux_nonneg : ∀ e j, 0 ≤ flux e j
  flux_le_one : ∀ e j, flux e j ≤ 1
  flux_sq : ∀ e, Summable fun j => (flux e j) ^ 2

namespace FluxSpectrum

variable (F : FluxSpectrum)

/-- Neutral excited trace `θ_0(t) = ∑_{j≥1} λ_{0,j}^t`. -/
noncomputable def theta0 (t : ℕ) : ℝ := ∑' j, (F.neutral j) ^ t

/-- Electric-flux sector trace `θ_e(t)`. -/
noncomputable def thetaE (e : Fin 7) (t : ℕ) : ℝ := ∑' j, (F.flux e j) ^ t

/-- Total electric-flux trace `θ_flux(t) = ∑_{e≠0} θ_e(t)`. -/
noncomputable def thetaFlux (t : ℕ) : ℝ := ∑ e : Fin 7, F.thetaE e t

/-- Total excited trace `θ_tot(t) = θ_0(t) + θ_flux(t)`. -/
noncomputable def thetaTot (t : ℕ) : ℝ := F.theta0 t + F.thetaFlux t

/-- Normalized thermal trace `Z(t) = 1 + θ_tot(t)`. -/
noncomputable def Ztot (t : ℕ) : ℝ := 1 + F.thetaTot t

/-- Smith purity bracket `b(t) = 2 log Z(t) - log Z(2t)`. -/
noncomputable def bTot (t : ℕ) : ℝ :=
  2 * Real.log (F.Ztot t) - Real.log (F.Ztot (2 * t))

lemma summable_neutral_pow {t : ℕ} (ht : 2 ≤ t) :
    Summable fun j => (F.neutral j) ^ t :=
  summable_pow_of_sq F.neutral_nonneg F.neutral_le_one F.neutral_sq ht

lemma summable_fluxE_pow (e : Fin 7) {t : ℕ} (ht : 2 ≤ t) :
    Summable fun j => (F.flux e j) ^ t :=
  summable_pow_of_sq (F.flux_nonneg e) (F.flux_le_one e) (F.flux_sq e) ht

lemma theta0_nonneg (t : ℕ) : 0 ≤ F.theta0 t :=
  tsum_nonneg (fun j => pow_nonneg (F.neutral_nonneg j) t)

lemma thetaE_nonneg (e : Fin 7) (t : ℕ) : 0 ≤ F.thetaE e t :=
  tsum_nonneg (fun j => pow_nonneg (F.flux_nonneg e j) t)

lemma thetaFlux_nonneg (t : ℕ) : 0 ≤ F.thetaFlux t :=
  Finset.sum_nonneg (fun e _ => F.thetaE_nonneg e t)

lemma thetaTot_nonneg (t : ℕ) : 0 ≤ F.thetaTot t :=
  add_nonneg (F.theta0_nonneg t) (F.thetaFlux_nonneg t)

lemma Ztot_pos (t : ℕ) : 0 < F.Ztot t := by
  unfold Ztot
  linarith [F.thetaTot_nonneg t]

lemma Ztot_ge_one (t : ℕ) : 1 ≤ F.Ztot t := by
  unfold Ztot
  linarith [F.thetaTot_nonneg t]

lemma thetaE_le_thetaFlux (e : Fin 7) (t : ℕ) : F.thetaE e t ≤ F.thetaFlux t := by
  unfold thetaFlux
  exact Finset.single_le_sum (fun e' _ => F.thetaE_nonneg e' t) (Finset.mem_univ e)

lemma theta0_two_mul_le_sq {t : ℕ} (ht : 2 ≤ t) :
    F.theta0 (2 * t) ≤ (F.theta0 t) ^ 2 := by
  unfold theta0
  have hsumm : Summable fun j => (F.neutral j) ^ t := F.summable_neutral_pow ht
  have hfun : (fun j => (F.neutral j) ^ (2 * t)) =
      fun j => ((F.neutral j) ^ t) ^ 2 := by
    funext j
    rw [mul_comm 2 t, pow_mul]
  rw [hfun]
  exact tsum_sq_le_sq_tsum (fun j => pow_nonneg (F.neutral_nonneg j) t) hsumm

lemma thetaE_two_mul_le_sq (e : Fin 7) {t : ℕ} (ht : 2 ≤ t) :
    F.thetaE e (2 * t) ≤ (F.thetaE e t) ^ 2 := by
  unfold thetaE
  have hsumm : Summable fun j => (F.flux e j) ^ t := F.summable_fluxE_pow e ht
  have hfun : (fun j => (F.flux e j) ^ (2 * t)) =
      fun j => ((F.flux e j) ^ t) ^ 2 := by
    funext j
    rw [mul_comm 2 t, pow_mul]
  rw [hfun]
  exact tsum_sq_le_sq_tsum (fun j => pow_nonneg (F.flux_nonneg e j) t) hsumm

lemma thetaFlux_two_mul_le_sq {t : ℕ} (ht : 2 ≤ t) :
    F.thetaFlux (2 * t) ≤ (F.thetaFlux t) ^ 2 := by
  unfold thetaFlux
  calc ∑ e : Fin 7, F.thetaE e (2 * t)
      ≤ ∑ e : Fin 7, (F.thetaE e t) ^ 2 :=
        Finset.sum_le_sum (fun e _ => F.thetaE_two_mul_le_sq e ht)
    _ ≤ (∑ e : Fin 7, F.thetaE e t) ^ 2 := by
        have h := finset_sum_sq_le_sq_sum Finset.univ (fun e : Fin 7 => F.thetaE e t)
          (fun e _ => F.thetaE_nonneg e t)
        simpa using h

lemma thetaTot_two_mul_le_sq {t : ℕ} (ht : 2 ≤ t) :
    F.thetaTot (2 * t) ≤ (F.thetaTot t) ^ 2 := by
  unfold thetaTot
  have h0 := F.theta0_two_mul_le_sq ht
  have hf := F.thetaFlux_two_mul_le_sq ht
  have hz0 := F.theta0_nonneg t
  have hzf := F.thetaFlux_nonneg t
  have hcross : 0 ≤ F.theta0 t * F.thetaFlux t := mul_nonneg hz0 hzf
  nlinarith

lemma theta0_two_mul_le_self {t : ℕ} (ht : 2 ≤ t) :
    F.theta0 (2 * t) ≤ F.theta0 t := by
  unfold theta0
  apply Summable.tsum_le_tsum (f := fun j => (F.neutral j) ^ (2 * t))
    (g := fun j => (F.neutral j) ^ t)
  · intro j
    exact pow_le_pow_of_le_one (F.neutral_nonneg j) (F.neutral_le_one j) (by omega)
  · exact F.summable_neutral_pow (by omega)
  · exact F.summable_neutral_pow ht

lemma thetaE_two_mul_le_self (e : Fin 7) {t : ℕ} (ht : 2 ≤ t) :
    F.thetaE e (2 * t) ≤ F.thetaE e t := by
  unfold thetaE
  apply Summable.tsum_le_tsum (f := fun j => (F.flux e j) ^ (2 * t))
    (g := fun j => (F.flux e j) ^ t)
  · intro j
    exact pow_le_pow_of_le_one (F.flux_nonneg e j) (F.flux_le_one e j) (by omega)
  · exact F.summable_fluxE_pow e (by omega)
  · exact F.summable_fluxE_pow e ht

lemma thetaFlux_two_mul_le_self {t : ℕ} (ht : 2 ≤ t) :
    F.thetaFlux (2 * t) ≤ F.thetaFlux t := by
  unfold thetaFlux
  exact Finset.sum_le_sum (fun e _ => F.thetaE_two_mul_le_self e ht)

lemma thetaTot_two_mul_le_self {t : ℕ} (ht : 2 ≤ t) :
    F.thetaTot (2 * t) ≤ F.thetaTot t := by
  unfold thetaTot
  exact add_le_add (F.theta0_two_mul_le_self ht) (F.thetaFlux_two_mul_le_self ht)

/-- Each individual neutral eigenvalue contributes at most `theta0`. -/
lemma neutral_pow_le_theta0 (j : ℕ) {t : ℕ} (ht : 2 ≤ t) :
    (F.neutral j) ^ t ≤ F.theta0 t := by
  exact Summable.le_tsum (F.summable_neutral_pow ht) j
    (fun i _ => pow_nonneg (F.neutral_nonneg i) t)

/-- Each individual flux eigenvalue contributes at most `thetaE`. -/
lemma flux_pow_le_thetaE (e : Fin 7) (j : ℕ) {t : ℕ} (ht : 2 ≤ t) :
    (F.flux e j) ^ t ≤ F.thetaE e t := by
  exact Summable.le_tsum (F.summable_fluxE_pow e ht) j
    (fun i _ => pow_nonneg (F.flux_nonneg e i) t)

lemma flux_pow_le_thetaFlux (e : Fin 7) (j : ℕ) {t : ℕ} (ht : 2 ≤ t) :
    (F.flux e j) ^ t ≤ F.thetaFlux t :=
  le_trans (F.flux_pow_le_thetaE e j ht) (F.thetaE_le_thetaFlux e t)

end FluxSpectrum

/-! ## Bridge to the W7A `TransferSpectrum` API -/

lemma trace_eq_one_add_excited (S : YM.W7A.TransferSpectrum) {M : ℕ} (hM : 2 ≤ M) :
    (∑' i, (S.r i) ^ M) = 1 + ∑' j, (S.r (j + 1)) ^ M := by
  rw [Summable.tsum_eq_zero_add (S.summable_pow hM)]
  simp [S.r_zero]

lemma ZS_eq_one_add_excited (Z : YM.W7A.PSTS) (s : YM.W7A.Spatial) {M : ℕ}
    (hM : 2 ≤ M) :
    YM.W7A.PSTS.ZS Z s M = 1 + ∑' j, ((Z.spec s).r (j + 1)) ^ M := by
  unfold YM.W7A.PSTS.ZS
  exact trace_eq_one_add_excited (Z.spec s) hM

end

end YM.W20A
