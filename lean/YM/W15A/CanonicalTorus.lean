import YM.W15A.CovarianceToGap

/-!
# report: canonical smeared-field diagonal limit ⇒ spectral gap (Theorem A)

This file packages the diagonal-limit data of report Theorem A, Steps 2-4:

* `Cseq k f g t` is the finite-torus connected covariance of the canonical
  smeared fields at cut-off `k` and dyadic physical time `t`;
* `uniform_bound` is the uniform polynomial-exponential bound obtained from
  the finite-sum Riemann/Jacobian cancellation (Steps 1-2; see
  `RiemannCancellation.lean` and `FiniteTorusBound.lean`);
* `diagonal_limit` is the assumed convergence of the scaled finite-torus
  two-point functions to the Def.-44 limit object.

From these structure fields (the only analytic inputs) we construct a
`PolyDecayData`, hence, using `YM.W2A.spectral_gap_of_dyadic_bound` and
`YM.W4B.covariance_decay_of_dyadic_bound`, obtain:

* `spectral_gap_of_canonical_torus_limit`: exact rate `m`, simple zero;
* `covariance_decay_of_canonical_torus_limit`: centered covariance decay;
* `mass_gap_of_nontrivial`: nontriviality gives the mass-gap witness.

No `sorry`, no axioms, no `native_decide`.
-/

open scoped InnerProductSpace NNReal
open Filter Topology

set_option maxHeartbeats 1000000

namespace YM.W15A

open YM.W2A

/-- Abstract diagonal-limit datum for canonical smeared bounded local fields. -/
structure CanonicalTorusLimit where
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  a0 : ℝ
  ha0 : 0 < a0
  m : ℝ
  hm : 0 < m
  /-- Scaled connected finite-torus two-point functions at cut-off `k`. -/
  Cseq : ℕ → Test → Test → ℝ≥0 → ℂ
  /-- Uniform-in-`k` polynomial prefactors `C(f,g)`. -/
  C : Test → Test → ℝ
  hC : ∀ f g : Test, 0 ≤ C f g
  /-- Step 2 output: uniform polynomial-exponential bound at dyadic times. -/
  uniform_bound : ∀ (f g : Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    ∀ᶠ k in atTop,
      ‖Cseq k f g t‖ ≤
        C f g * (1 + (t : ℝ)) * Real.exp (-m * (t : ℝ))
  /-- Diagonal convergence to the semigroup matrix elements of the limit. -/
  diagonal_limit : ∀ (f g : Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    Tendsto (fun k => Cseq k f g t) atTop
      (𝓝 ⟪centered Ω (ψ f), semigroup.evolve t (centered Ω (ψ g))⟫_ℂ)

namespace CanonicalTorusLimit

variable (L : CanonicalTorusLimit)

local instance : NormedAddCommGroup L.H := L.normedAddCommGroup
local instance : InnerProductSpace ℂ L.H := L.innerProductSpace
local instance : CompleteSpace L.H := L.completeSpace
local instance : AddCommGroup L.Test := L.addCommGroupTest
local instance : Module ℂ L.Test := L.moduleTest

/-- Test-function constant after dividing by the squared norm of the centered
limit vector (so that the constant-`1` W2A bound applies). -/
noncomputable def centeredC (f : L.Test) : ℝ :=
  L.C f f / ‖centered L.Ω (L.ψ f)‖ ^ 2

lemma centeredC_nonneg (f : L.Test) : 0 ≤ L.centeredC f := by
  dsimp [centeredC]
  exact div_nonneg (L.hC f f) (sq_nonneg _)

/-- The limit centered diagonal quadratic form inherits the polynomial-
exponential bound from `uniform_bound` and `diagonal_limit`. -/
lemma poly_bound (f : L.Test) (t : ℝ≥0) (ht : DyadicMultiple L.a0 (t : ℝ)) :
    Complex.re ⟪centered L.Ω (L.ψ f),
        L.semigroup.evolve t (centered L.Ω (L.ψ f))⟫_ℂ ≤
      L.centeredC f * (1 + (t : ℝ)) * Real.exp (-L.m * (t : ℝ)) *
        ‖centered L.Ω (L.ψ f)‖ ^ 2 := by
  let v : L.H := centered L.Ω (L.ψ f)
  by_cases hv : v = 0
  · have hleft : Complex.re ⟪centered L.Ω (L.ψ f),
        L.semigroup.evolve t (centered L.Ω (L.ψ f))⟫_ℂ = 0 := by
      change Complex.re ⟪v, L.semigroup.evolve t v⟫_ℂ = 0
      rw [hv]
      simp
    rw [hleft]
    have hzero : ‖centered L.Ω (L.ψ f)‖ = 0 := by
      change ‖v‖ = 0
      rw [hv]
      simp
    rw [hzero]
    simp
  · have hn2 : ‖v‖ ^ 2 ≠ 0 :=
      pow_ne_zero 2 (norm_ne_zero_iff.mpr hv)
    have hlim := L.diagonal_limit f f t ht
    have hnormlim : Tendsto (fun k : ℕ => ‖L.Cseq k f f t‖) atTop
        (𝓝 ‖⟪centered L.Ω (L.ψ f),
          L.semigroup.evolve t (centered L.Ω (L.ψ f))⟫_ℂ‖) :=
      (continuous_norm.tendsto _).comp hlim
    have hle_norm : ‖⟪centered L.Ω (L.ψ f),
          L.semigroup.evolve t (centered L.Ω (L.ψ f))⟫_ℂ‖ ≤
        L.C f f * (1 + (t : ℝ)) * Real.exp (-L.m * (t : ℝ)) :=
      le_of_tendsto hnormlim (L.uniform_bound f f t ht)
    have hre : Complex.re ⟪centered L.Ω (L.ψ f),
          L.semigroup.evolve t (centered L.Ω (L.ψ f))⟫_ℂ ≤
        L.C f f * (1 + (t : ℝ)) * Real.exp (-L.m * (t : ℝ)) :=
      le_trans (Complex.re_le_norm _) hle_norm
    have hCval : L.centeredC f = L.C f f / ‖v‖ ^ 2 := by
      dsimp [centeredC]
    rw [hCval]
    have hrhs : (L.C f f / ‖v‖ ^ 2) * (1 + (t : ℝ)) *
          Real.exp (-L.m * (t : ℝ)) * ‖v‖ ^ 2 =
        L.C f f * (1 + (t : ℝ)) * Real.exp (-L.m * (t : ℝ)) := by
      field_simp [hn2]
    rw [hrhs]
    exact hre

/-- View a canonical diagonal-limit datum as `PolyDecayData`. -/
noncomputable def toPolyDecayData : PolyDecayData where
  H := L.H
  normedAddCommGroup := L.normedAddCommGroup
  innerProductSpace := L.innerProductSpace
  completeSpace := L.completeSpace
  semigroup := L.semigroup
  Ω := L.Ω
  Ω_norm := L.Ω_norm
  Ω_fixed := L.Ω_fixed
  Test := L.Test
  addCommGroupTest := L.addCommGroupTest
  moduleTest := L.moduleTest
  ψ := L.ψ
  ψ_dense := L.ψ_dense
  a0 := L.a0
  ha0 := L.ha0
  m := L.m
  hm := L.hm
  C := L.centeredC
  hC := L.centeredC_nonneg
  bound := L.poly_bound

/-- **Unpacked Theorem A spectral conclusion**: exact rate `L.m`, contraction
on `Ω⊥`, and simple zero. -/
theorem spectral_gap_unpacked :
    0 < L.m ∧
    (∀ v : L.H, v ∈ (Submodule.span ℂ {L.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖L.semigroup.evolve τ v‖ ≤ Real.exp (-L.m * (τ : ℝ)) * ‖v‖) ∧
    (∀ v : L.H, (∀ τ : ℝ≥0, L.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {L.Ω}) := by
  have h := PolyDecayData.hasGapAndSimpleZero_of_poly L.toPolyDecayData
  obtain ⟨hm, hcontract, hfixed⟩ := h
  refine ⟨hm, ?_, ?_⟩
  · intro v hv τ
    exact hcontract v hv τ
  · intro v hv
    exact hfixed v hv

/-- **Theorem A (canonical smeared fields), spectral gap form.** -/
theorem spectral_gap_of_canonical_torus_limit :
    L.toPolyDecayData.HasGapAndSimpleZero :=
  PolyDecayData.hasGapAndSimpleZero_of_poly L.toPolyDecayData

/-- **Centered covariance decay** for the canonical limit fields. -/
theorem covariance_decay_of_canonical_torus_limit (f g : L.Test) (n : ℕ) :
    ‖⟪centered L.Ω (L.ψ f),
        L.semigroup.evolve (n : ℝ≥0) (centered L.Ω (L.ψ g))⟫_ℂ‖ ≤
      Real.exp (-L.m * (n : ℝ)) * ‖centered L.Ω (L.ψ f)‖ *
        ‖centered L.Ω (L.ψ g)‖ := by
  have h := PolyDecayData.covariance_decay_of_poly L.toPolyDecayData f g n
  exact h

/-- Nontriviality of the diagonal limit. -/
def Nontrivial : Prop :=
  letI := L.normedAddCommGroup
  letI := L.innerProductSpace
  ∃ v : L.H, v ∉ Submodule.span ℂ {L.Ω}

/-- Semigroup mass-gap witness at exact rate `L.m`. -/
def HasMassGapWitness : Prop :=
  letI := L.normedAddCommGroup
  letI := L.innerProductSpace
  letI := L.completeSpace
  0 < L.m ∧ ∃ v : L.H, v ≠ 0 ∧
    (∀ τ : ℝ≥0, 0 < τ → ‖L.semigroup.evolve τ v‖ < ‖v‖) ∧
    (∀ τ : ℝ≥0, ‖L.semigroup.evolve τ v‖ ≤
      Real.exp (-L.m * (τ : ℝ)) * ‖v‖)

/-- Nontriviality gives the mass-gap witness. -/
theorem mass_gap_of_nontrivial (hnt : L.Nontrivial) : L.HasMassGapWitness := by
  have hnt' : L.toPolyDecayData.Nontrivial := by
    obtain ⟨v, hv⟩ := hnt
    exact ⟨v, hv⟩
  have h := PolyDecayData.mass_gap_of_nontrivial L.toPolyDecayData hnt'
  exact h

end CanonicalTorusLimit

end YM.W15A
