import Mathlib
import YM.W2A.Constants
import YM.W2A.Spectral
import YM.W14A.Tuning

/-!
# W14A: Def.-44 limit abstraction and the dyadic-bound spectral chain

This file gives a clean abstraction of the Def.-44 limit data used in the
One Cube reduction, and proves the algebraic implication chain

  Def.-44 limit data + lattice covariance bound
    ⇒ dyadic centered two-point bound
    ⇒ `YM.W2A.HasSpectralGapAndSimpleZero` (via `spectral_gap_of_dyadic_bound`).

The unproved analytic/lattice bridge (BP along a tuning ⇒ transfer gap ⇒
lattice covariance bound ⇒ scaled-rate bound on the limit) is isolated as a
plain `Prop` (`ScaledRateBridge`, `AlongTuningBridge`); no axiom or `sorry`
is used.  Nontriviality gives the mass-gap witness.

No axioms, no `sorry`.
-/

open Filter Topology
open scoped InnerProductSpace NNReal

set_option linter.style.haveILetI false

namespace YM.W14A

/-- Abstract Def.-44 continuum-limit data (semigroup encoding) together with
an abstract sequence `qseq k f t` of centered lattice two-point values whose
limit is the centered semigroup matrix element. -/
structure Def44LimitData where
  a0 : ℝ
  ha0 : 0 < a0
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : YM.W2A.PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  qseq : ℕ → Test → ℝ≥0 → ℝ
  tendsto : ∀ (f : Test) (t : ℝ≥0), YM.W2A.DyadicMultiple a0 (t : ℝ) →
    Tendsto (fun k => qseq k f t) atTop
      (𝓝 (Complex.re ⟪YM.W2A.centered Ω (ψ f),
        semigroup.evolve t (YM.W2A.centered Ω (ψ f))⟫_ℂ))

namespace Def44LimitData

/-- The dyadic centered two-point quadratic-form bound on the limit. -/
def DyadicBound (D : Def44LimitData) (m : ℝ) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  ∀ (f : D.Test) (t : ℝ≥0), YM.W2A.DyadicMultiple D.a0 (t : ℝ) →
    Complex.re ⟪YM.W2A.centered D.Ω (D.ψ f),
      D.semigroup.evolve t (YM.W2A.centered D.Ω (D.ψ f))⟫_ℂ ≤
      Real.exp (-m * (t : ℝ)) * ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2

/-- Eventual lattice covariance bound along the tuning, at rate `m`. -/
def LatBound (D : Def44LimitData) (m : ℝ) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  ∀ (f : D.Test) (t : ℝ≥0), YM.W2A.DyadicMultiple D.a0 (t : ℝ) →
    ∀ᶠ k in atTop,
      D.qseq k f t ≤
        Real.exp (-m * (t : ℝ)) * ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2

/-- Semigroup spectral-gap conclusion (`σ(H) ⊂ {0} ∪ [m,∞)`, zero simple). -/
def HasGapAndSimpleZero (D : Def44LimitData) (m : ℝ) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  0 < m ∧
  (∀ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖D.semigroup.evolve τ v‖ ≤ Real.exp (-m * (τ : ℝ)) * ‖v‖) ∧
  (∀ v : D.H, (∀ τ : ℝ≥0, D.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {D.Ω})

/-- Nontriviality of the Def.-44 limit: `H ≠ ℂΩ`. -/
def Nontrivial (D : Def44LimitData) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  ∃ v : D.H, v ∉ Submodule.span ℂ {D.Ω}

/-- Semigroup mass-gap witness from nontriviality and the spectral gap. -/
def HasMassGapWitness (D : Def44LimitData) (m : ℝ) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  0 < m ∧ ∃ v : D.H, v ≠ 0 ∧
    (∀ τ : ℝ≥0, 0 < τ → ‖D.semigroup.evolve τ v‖ < ‖v‖) ∧
    (∀ τ : ℝ≥0, ‖D.semigroup.evolve τ v‖ ≤
      Real.exp (-m * (τ : ℝ)) * ‖v‖)

/-- View a Def.-44 limit with a dyadic bound as W2A `SpectralLimitData`. -/
noncomputable def toSpectralLimitData (D : Def44LimitData) {m : ℝ} (hm : 0 < m)
    (h : D.DyadicBound m) : YM.W2A.SpectralLimitData where
  H := D.H
  normedAddCommGroup := D.normedAddCommGroup
  innerProductSpace := D.innerProductSpace
  completeSpace := D.completeSpace
  semigroup := D.semigroup
  Ω := D.Ω
  Ω_norm := D.Ω_norm
  Ω_fixed := D.Ω_fixed
  Test := D.Test
  addCommGroupTest := D.addCommGroupTest
  moduleTest := D.moduleTest
  ψ := D.ψ
  ψ_dense := D.ψ_dense
  a0 := D.a0
  ha0 := D.ha0
  m := m
  hm := hm
  bound := h

/-- Passing to the limit: eventual lattice bounds give the dyadic bound. -/
theorem dyadic_bound_of_latBound (D : Def44LimitData) {m : ℝ} (h : D.LatBound m) :
    D.DyadicBound m := by
  intro f t ht
  exact le_of_tendsto (D.tendsto f t ht) (h f t ht)

/-- **Dyadic bound ⇒ spectral gap** via `YM.W2A.spectral_gap_of_dyadic_bound`. -/
theorem spectral_gap_of_dyadic_bound (D : Def44LimitData) {m : ℝ} (hm : 0 < m)
    (h : D.DyadicBound m) : D.HasGapAndSimpleZero m := by
  have hgap := YM.W2A.spectral_gap_of_dyadic_bound (D.toSpectralLimitData hm h)
  exact hgap

/-- Lattice covariance bound ⇒ spectral gap (limit passage + W2A theorem). -/
theorem spectral_gap_of_latBound (D : Def44LimitData) {m : ℝ} (hm : 0 < m)
    (h : D.LatBound m) : D.HasGapAndSimpleZero m :=
  spectral_gap_of_dyadic_bound D hm (dyadic_bound_of_latBound D h)

theorem spectral_gap_mBP (D : Def44LimitData) {ϖ ℓ : ℝ} (hϖ : 0 < ϖ) (hℓ : 0 < ℓ)
    (h : D.DyadicBound (YM.W2A.mBP ϖ ℓ)) :
    D.HasGapAndSimpleZero (YM.W2A.mBP ϖ ℓ) :=
  spectral_gap_of_dyadic_bound D (YM.W2A.mBP_pos hϖ hℓ) h

theorem spectral_gap_latBound_mBP (D : Def44LimitData) {ϖ ℓ : ℝ}
    (hϖ : 0 < ϖ) (hℓ : 0 < ℓ) (h : D.LatBound (YM.W2A.mBP ϖ ℓ)) :
    D.HasGapAndSimpleZero (YM.W2A.mBP ϖ ℓ) :=
  spectral_gap_of_latBound D (YM.W2A.mBP_pos hϖ hℓ) h

/-- Nontriviality produces a nonzero vector orthogonal to `Ω`. -/
lemma exists_nonzero_orthogonal_of_nontrivial (D : Def44LimitData) (hnt : D.Nontrivial) :
    letI := D.normedAddCommGroup
    letI := D.innerProductSpace
    ∃ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ ∧ v ≠ 0 := by
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  obtain ⟨v, hv⟩ := hnt
  exact YM.W2A.exists_nonzero_orthogonal_of_not_mem_span D.Ω_norm hv

/-- Nontriviality + spectral gap gives the mass-gap witness. -/
theorem mass_gap_of_nontrivial (D : Def44LimitData) {m : ℝ}
    (hgap : D.HasGapAndSimpleZero m) (hnt : D.Nontrivial) :
    D.HasMassGapWitness m := by
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  obtain ⟨hm, hcontract, _⟩ := hgap
  obtain ⟨v, hv_orth, hv_ne⟩ := D.exists_nonzero_orthogonal_of_nontrivial hnt
  refine ⟨hm, v, hv_ne, ?_, hcontract v hv_orth⟩
  intro τ hτ
  have hle := hcontract v hv_orth τ
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv_ne
  have hexp_lt : Real.exp (-m * (τ : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    nlinarith
  nlinarith [hle, hexp_lt, hpos]

end Def44LimitData

/-- The unproved analytic/lattice bridge in direct form: every Def.-44 limit
of the tuning satisfying the abstract `BP` hypothesis has the lattice
covariance bound at rate `mBP ϖ ℓ`.  This is a plain `Prop`, not an axiom. -/
def AlongTuningBridge (T : TuningScale) (BP : Def44LimitData → Prop) : Prop :=
  ∀ D : Def44LimitData, D.a0 = T.a0 → BP D → D.LatBound (YM.W2A.mBP T.ϖ T.ℓ)

/-- The unproved analytic/lattice bridge in scaled-rate form: Corollary 65
gives the lattice transfer gap `16ϖ/(625 e² n_k)` at step `k`, hence the
centered lattice two-point function decays at rate
`(τ/a_k) · 16ϖ/(625 e² n_k)`. -/
def ScaledRateBridge (T : TuningScale) (BP : Def44LimitData → Prop) : Prop :=
  ∀ (D : Def44LimitData), D.a0 = T.a0 → BP D →
    letI := D.normedAddCommGroup
    letI := D.innerProductSpace
    letI := D.completeSpace
    ∀ (f : D.Test) (τ : ℝ≥0), YM.W2A.DyadicMultiple D.a0 (τ : ℝ) →
      ∀ᶠ k in atTop,
        D.qseq k f τ ≤
          Real.exp (-((τ : ℝ) / spacing T.a0 k) *
            (16 * T.ϖ / (625 * (Real.exp 1) ^ 2 * (T.n k : ℝ)))) *
            ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2

/-- Scaled-rate bridge ⇒ lattice covariance bound at `mBP ϖ ℓ`, using the
physical-time comparison `T.physical_time_le`. -/
theorem latBound_of_scaledRateBridge (T : TuningScale) (BP : Def44LimitData → Prop)
    (hbridge : ScaledRateBridge T BP) (D : Def44LimitData) (ha0 : D.a0 = T.a0)
    (hBP : BP D) : D.LatBound (YM.W2A.mBP T.ϖ T.ℓ) := by
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  intro f τ hτ
  have hev := hbridge D ha0 hBP f τ hτ
  have hτnonneg : (0 : ℝ) ≤ (τ : ℝ) := τ.property
  refine Filter.Eventually.mono hev (fun k hk => ?_)
  have hle := T.physical_time_le k hτnonneg
  have hexp : Real.exp (-((τ : ℝ) / spacing T.a0 k) *
      (16 * T.ϖ / (625 * (Real.exp 1) ^ 2 * (T.n k : ℝ)))) ≤
      Real.exp (-(YM.W2A.mBP T.ϖ T.ℓ * (τ : ℝ))) := by
    apply Real.exp_le_exp.mpr
    linarith
  have hsq : (0 : ℝ) ≤ ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2 := sq_nonneg _
  have hmul := mul_le_mul_of_nonneg_right hexp hsq
  have hrhs : Real.exp (-(YM.W2A.mBP T.ϖ T.ℓ * (τ : ℝ))) *
      ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2 =
      Real.exp (-YM.W2A.mBP T.ϖ T.ℓ * (τ : ℝ)) *
      ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2 := by ring_nf
  rw [hrhs] at hmul
  exact le_trans hk hmul

/-- Scaled-rate bridge ⇒ direct bridge (lattice covariance bound). -/
theorem alongTuningBridge_of_scaledRateBridge (T : TuningScale)
    (BP : Def44LimitData → Prop) (h : ScaledRateBridge T BP) :
    AlongTuningBridge T BP :=
  fun D ha0 hBP => latBound_of_scaledRateBridge T BP h D ha0 hBP

/-- Direct bridge ⇒ Def.-44 spectral gap at the `mBP` rate. -/
theorem spectral_gap_of_bridge (T : TuningScale) (BP : Def44LimitData → Prop)
    (hbridge : AlongTuningBridge T BP) (D : Def44LimitData) (ha0 : D.a0 = T.a0)
    (hBP : BP D) : D.HasGapAndSimpleZero (YM.W2A.mBP T.ϖ T.ℓ) :=
  D.spectral_gap_latBound_mBP T.hϖ T.hℓ (hbridge D ha0 hBP)

/-- Scaled-rate bridge ⇒ Def.-44 spectral gap at the `mBP` rate. -/
theorem spectral_gap_of_scaledRateBridge (T : TuningScale) (BP : Def44LimitData → Prop)
    (hbridge : ScaledRateBridge T BP) (D : Def44LimitData) (ha0 : D.a0 = T.a0)
    (hBP : BP D) : D.HasGapAndSimpleZero (YM.W2A.mBP T.ϖ T.ℓ) :=
  D.spectral_gap_latBound_mBP T.hϖ T.hℓ
    (latBound_of_scaledRateBridge T BP hbridge D ha0 hBP)

/-- Nontriviality corollary of the bridge theorem. -/
theorem mass_gap_of_scaledRateBridge_of_nontrivial (T : TuningScale)
    (BP : Def44LimitData → Prop) (hbridge : ScaledRateBridge T BP)
    (D : Def44LimitData) (ha0 : D.a0 = T.a0) (hBP : BP D) (hnt : D.Nontrivial) :
    D.HasMassGapWitness (YM.W2A.mBP T.ϖ T.ℓ) :=
  D.mass_gap_of_nontrivial (spectral_gap_of_scaledRateBridge T BP hbridge D ha0 hBP) hnt

end YM.W14A
