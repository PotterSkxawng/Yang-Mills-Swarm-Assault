import Mathlib
import YM.W2A.Spectral
import YM.W2A.Constants
import YM.W12T.SpectralPoly

/-!
# report: Abstract core of Theorem A (diagonal finite-torus covariance-to-gap)

`research/M3_PROBE.md` §3 proves **Theorem A**: for reflection-positive
finite-torus measures with `BP(n_k, ϖ)` along a diagonal family, any diagonal
continuum limit built from canonical smeared bounded local fields satisfies
`σ(H) ⊂ {0} ∪ [m_*, ∞)` with `m_* = 16ϖ/(625 e² ℓ)` and simple zero `0`.

The analytic inputs of Steps 1-2 (Theorem 64 local covariance decay and the
uniform Riemann-sum bound along the diagonal) are not formalized from first
principles here; they enter as explicit fields of `TheoremAData`:

* diagonal geometry `a k > 0`, `2 ≤ n k`, `n k * a k ≤ ℓ`;
* a Def.-44 limit datum `(H, Ω, semigroup, Test, ψ)` with dense range;
* finite-torus two-point and vacuum sequences `twoPt k f g τ`, `vac k f`
  with diagonal convergence at dyadic `τ`;
* the uniform polynomial-exponential bound on the **connected** finite-torus
  covariance `‖twoPt k f g τ - star(vac k f) * vac k g‖ ≤ B f g (1+τ) e^{-mτ}`.

All fields are hypotheses (structure fields), never axioms.  This file proves:

* `TheoremAData.centered_inner_eq`: the connected limit is the diagonal form of
  the centered vector `centered Ω (ψ f)` in the semigroup.
* `TheoremAData.centered_limit_bound`: the connected Riemann bound passes to
  the diagonal limit, giving `Re ⟪w, U τ w⟫ ≤ B f f (1+τ) e^{-mτ}` at dyadic τ.
* `TheoremAData.toPoly` and `theoremA_spectral_gap`: feeding this bound into
  `YM.W12T.PolySpectralLimitData` removes the constant/polynomial prefactor
  (`SpectralPoly.lean`) and yields `HasSpectralGapAndSimpleZero` at rate `m`.
* `theoremA_mass_gap_witness`: under nontriviality (`H ≠ ℂΩ`), a nonzero
  `Ω⊥` vector is contracted at every positive time with explicit rate `e^{-m τ}`.
* `theoremA_gap_mBP`: the specialization `m = mBP ϖ ℓ = 16ϖ/(625 e² ℓ)`.

No `sorry`, no axioms.
-/

open scoped InnerProductSpace NNReal
open Filter Topology

namespace YM.W12T

open YM.W2A

/-- Explicit hypotheses of the abstract Theorem A core. -/
structure TheoremAData where
  /-- Lattice spacing along the diagonal. -/
  a : ℕ → ℝ
  ha : ∀ k, 0 < a k
  /-- Coarse cube size along the diagonal. -/
  n : ℕ → ℕ
  hn : ∀ k, 2 ≤ n k
  /-- Physical length scale `ℓ`. -/
  ℓ : ℝ
  hℓ : 0 < ℓ
  hna : ∀ k, (n k : ℝ) * a k ≤ ℓ
  /-- Def.-44 limit Hilbert space and positive contraction semigroup. -/
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  /-- Complex test space with dense embedding into `H`. -/
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  /-- Reference scale used for dyadic times. -/
  a0 : ℝ
  ha0 : 0 < a0
  /-- Finite-torus (connected-limit) two-point and vacuum sequences. -/
  twoPt : ℕ → Test → Test → ℝ≥0 → ℂ
  vac : ℕ → Test → ℂ
  twoPt_tendsto : ∀ (f g : Test) (τ : ℝ≥0), DyadicMultiple a0 (τ : ℝ) →
    Tendsto (fun k => twoPt k f g τ) atTop
      (𝓝 ⟪ψ f, semigroup.evolve τ (ψ g)⟫_ℂ)
  vac_tendsto : ∀ (f : Test),
    Tendsto (fun k => vac k f) atTop (𝓝 ⟪Ω, ψ f⟫_ℂ)
  /-- Uniform polynomial-exponential bound for the connected finite-torus
  covariance (Theorem A Step 2, with `B f g` independent of `k`). -/
  B : Test → Test → ℝ
  hB_nonneg : ∀ f g, 0 ≤ B f g
  m : ℝ
  hm : 0 < m
  connected_bound : ∀ (f g : Test) (τ : ℝ≥0), DyadicMultiple a0 (τ : ℝ) →
    ∀ᶠ k in atTop,
      ‖twoPt k f g τ - star (vac k f) * vac k g‖ ≤
        B f g * (1 + (τ : ℝ)) * Real.exp (-m * (τ : ℝ))

namespace TheoremAData

variable (D : TheoremAData)

local instance : NormedAddCommGroup D.H := D.normedAddCommGroup
local instance : InnerProductSpace ℂ D.H := D.innerProductSpace
local instance : CompleteSpace D.H := D.completeSpace
local instance : AddCommGroup D.Test := D.addCommGroupTest
local instance : Module ℂ D.Test := D.moduleTest

/-- The semigroup preserves the inner product with the vacuum. -/
lemma inner_Ω_evolve (τ : ℝ≥0) (x : D.H) :
    ⟪D.Ω, D.semigroup.evolve τ x⟫_ℂ = ⟪D.Ω, x⟫_ℂ := by
  have hAdj : ContinuousLinearMap.adjoint (D.semigroup.evolve τ) = D.semigroup.evolve τ :=
    (D.semigroup.selfAdjoint τ).adjoint_eq
  rw [← ContinuousLinearMap.adjoint_inner_left (D.semigroup.evolve τ) x D.Ω, hAdj,
    D.Ω_fixed τ]

/-- The centered vector is orthogonal to `Ω` (in the conjugate orientation). -/
lemma centered_inner_Ω_zero (f : D.Test) :
    ⟪centered D.Ω (D.ψ f), D.Ω⟫_ℂ = 0 := by
  have h := YM.W2A.centered_mem_orthogonal (Ω := D.Ω) (x := D.ψ f) D.Ω_norm
  rw [YM.W2A.mem_orthogonal_span_singleton] at h
  exact inner_eq_zero_symm.mp h

/-- Connected two-point limit equals the centered diagonal semigroup form. -/
lemma centered_inner_eq (f : D.Test) (τ : ℝ≥0) :
    ⟪centered D.Ω (D.ψ f), D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ =
      ⟪D.ψ f, D.semigroup.evolve τ (D.ψ f)⟫_ℂ -
        star ⟪D.Ω, D.ψ f⟫_ℂ * ⟪D.Ω, D.ψ f⟫_ℂ := by
  let U := D.semigroup.evolve τ
  let α := ⟪D.Ω, D.ψ f⟫_ℂ
  have hc0 : ⟪centered D.Ω (D.ψ f), D.Ω⟫_ℂ = 0 := D.centered_inner_Ω_zero f
  have hUc : U (centered D.Ω (D.ψ f)) = U (D.ψ f) - α • D.Ω := by
    dsimp [U, α]
    rw [YM.W2A.centered, map_sub, map_smul, D.Ω_fixed τ]
  rw [hUc]
  calc ⟪centered D.Ω (D.ψ f), U (D.ψ f) - α • D.Ω⟫_ℂ
      = ⟪centered D.Ω (D.ψ f), U (D.ψ f)⟫_ℂ -
          α * ⟪centered D.Ω (D.ψ f), D.Ω⟫_ℂ := by
        rw [inner_sub_right, inner_smul_right]
    _ = ⟪centered D.Ω (D.ψ f), U (D.ψ f)⟫_ℂ := by
        rw [hc0, mul_zero, sub_zero]
    _ = ⟪D.ψ f - α • D.Ω, U (D.ψ f)⟫_ℂ := rfl
    _ = ⟪D.ψ f, U (D.ψ f)⟫_ℂ - star α * ⟪D.Ω, U (D.ψ f)⟫_ℂ := by
        rw [inner_sub_left, inner_smul_left, starRingEnd_apply]
    _ = ⟪D.ψ f, U (D.ψ f)⟫_ℂ - star α * α := by
        rw [D.inner_Ω_evolve τ (D.ψ f)]

/-- The finite-torus connected covariances converge to the centered diagonal
semigroup form at every dyadic time. -/
lemma connected_tendsto (f : D.Test) (τ : ℝ≥0) (hτ : DyadicMultiple D.a0 (τ : ℝ)) :
    Tendsto (fun k => D.twoPt k f f τ - star (D.vac k f) * D.vac k f) atTop
      (𝓝 ⟪centered D.Ω (D.ψ f),
        D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ) := by
  have h2 : Tendsto (fun k => D.twoPt k f f τ) atTop
      (𝓝 ⟪D.ψ f, D.semigroup.evolve τ (D.ψ f)⟫_ℂ) :=
    D.twoPt_tendsto f f τ hτ
  have hv : Tendsto (fun k => D.vac k f) atTop (𝓝 ⟪D.Ω, D.ψ f⟫_ℂ) :=
    D.vac_tendsto f
  have hstar : Tendsto (fun k => star (D.vac k f)) atTop
      (𝓝 (star ⟪D.Ω, D.ψ f⟫_ℂ)) :=
    (continuous_star.tendsto _).comp hv
  have hprod : Tendsto (fun k => star (D.vac k f) * D.vac k f) atTop
      (𝓝 (star ⟪D.Ω, D.ψ f⟫_ℂ * ⟪D.Ω, D.ψ f⟫_ℂ)) :=
    hstar.mul hv
  have hsub := h2.sub hprod
  have heq : (⟪D.ψ f, D.semigroup.evolve τ (D.ψ f)⟫_ℂ -
        star ⟪D.Ω, D.ψ f⟫_ℂ * ⟪D.Ω, D.ψ f⟫_ℂ) =
      ⟪centered D.Ω (D.ψ f),
        D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ :=
    (D.centered_inner_eq f τ).symm
  rw [heq] at hsub
  exact hsub

/-- Passing the uniform connected bound to the diagonal limit: the real part of
the centered diagonal form is bounded by `B f f (1+τ) e^{-mτ}`. -/
lemma centered_limit_bound (f : D.Test) (τ : ℝ≥0)
    (hτ : DyadicMultiple D.a0 (τ : ℝ)) :
    Complex.re ⟪centered D.Ω (D.ψ f),
        D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ ≤
      D.B f f * (1 + (τ : ℝ)) * Real.exp (-D.m * (τ : ℝ)) := by
  have htend := D.connected_tendsto f τ hτ
  have hnorm_tend : Tendsto
      (fun k => ‖D.twoPt k f f τ - star (D.vac k f) * D.vac k f‖) atTop
      (𝓝 ‖⟪centered D.Ω (D.ψ f),
        D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ‖) :=
    (continuous_norm.tendsto _).comp htend
  have hev := D.connected_bound f f τ hτ
  have hnorm_le : ‖⟪centered D.Ω (D.ψ f),
        D.semigroup.evolve τ (centered D.Ω (D.ψ f))⟫_ℂ‖ ≤
      D.B f f * (1 + (τ : ℝ)) * Real.exp (-D.m * (τ : ℝ)) :=
    le_of_tendsto hnorm_tend hev
  exact le_trans (Complex.re_le_norm _) hnorm_le

/-- Normalized polynomial-prefactor spectral data extracted from `TheoremAData`.
The constant `C f` is `B f f / ‖centered Ω (ψ f)‖²` (homogeneity of degree 2
in the field). -/
noncomputable def toPoly : PolySpectralLimitData where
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
  m := D.m
  hm := D.hm
  C := fun f => D.B f f / ‖centered D.Ω (D.ψ f)‖ ^ 2
  hC := by
    intro f
    exact div_nonneg (D.hB_nonneg f f) (sq_nonneg _)
  bound := by
    intro f τ hτ
    let w : D.H := centered D.Ω (D.ψ f)
    by_cases hw : ‖w‖ = 0
    · have hw0 : w = 0 := norm_eq_zero.mp hw
      simp [w, hw0]
    · have hpos : 0 < ‖w‖ ^ 2 := by
        have : 0 < ‖w‖ := lt_of_le_of_ne (norm_nonneg w) (Ne.symm hw)
        positivity
      have hCeq : (D.B f f / ‖w‖ ^ 2) * ‖w‖ ^ 2 = D.B f f := by
        field_simp [ne_of_gt hpos]
      have hlim := D.centered_limit_bound f τ hτ
      have hR : (D.B f f / ‖w‖ ^ 2) * (1 + (τ : ℝ)) *
              Real.exp (-D.m * (τ : ℝ)) * ‖w‖ ^ 2 =
          ((D.B f f / ‖w‖ ^ 2) * ‖w‖ ^ 2) * (1 + (τ : ℝ)) *
            Real.exp (-D.m * (τ : ℝ)) := by ring
      calc Complex.re ⟪w, D.semigroup.evolve τ w⟫_ℂ
          ≤ D.B f f * (1 + (τ : ℝ)) * Real.exp (-D.m * (τ : ℝ)) := hlim
        _ = (D.B f f / ‖w‖ ^ 2) * (1 + (τ : ℝ)) *
              Real.exp (-D.m * (τ : ℝ)) * ‖w‖ ^ 2 := by
            rw [hR, hCeq]

/-- **Theorem A, diagonal semigroup gap**: the abstract Theorem A data yields
`HasSpectralGapAndSimpleZero` at rate `m`. -/
theorem spectral_gap : HasSpectralGapAndSimpleZero D.toPoly.toSpectralLimitData D.m := by
  have h := spectral_gap_of_poly_bound D.toPoly
  simpa [toPoly] using h

/-- Unpacked form of `TheoremAData.spectral_gap` in terms of the fields of
`D`. -/
theorem spectral_gap_unpacked :
    0 < D.m ∧
    (∀ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖D.semigroup.evolve τ v‖ ≤ Real.exp (-D.m * (τ : ℝ)) * ‖v‖) ∧
    (∀ v : D.H, (∀ τ : ℝ≥0, D.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {D.Ω}) := by
  have h : HasSpectralGapAndSimpleZero D.toPoly.toSpectralLimitData D.m :=
    D.spectral_gap
  unfold HasSpectralGapAndSimpleZero at h
  dsimp only [toPoly, PolySpectralLimitData.toSpectralLimitData] at h
  exact h

/-- Nontriviality of the diagonal limit (`H ≠ ℂΩ`). -/
def Nontrivial : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  ∃ v : D.H, v ∉ Submodule.span ℂ {D.Ω}

/-- Nontriviality produces a nonzero vector orthogonal to `Ω`. -/
theorem exists_nonzero_orthogonal (hnt : D.Nontrivial) :
    ∃ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ ∧ v ≠ 0 := by
  obtain ⟨v, hv⟩ := hnt
  exact YM.W2A.exists_nonzero_orthogonal_of_not_mem_span D.Ω_norm hv

/-- **Mass-gap witness**: a nontrivial diagonal limit satisfying the gap has a
nonzero `Ω⊥` vector contracted at every positive time with rate `e^{-m τ}`. -/
theorem mass_gap_witness (hnt : D.Nontrivial) :
    0 < D.m ∧ ∃ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ ∧ v ≠ 0 ∧
      (∀ τ : ℝ≥0, 0 < τ → ‖D.semigroup.evolve τ v‖ < ‖v‖) ∧
      (∀ τ : ℝ≥0, ‖D.semigroup.evolve τ v‖ ≤
        Real.exp (-D.m * (τ : ℝ)) * ‖v‖) := by
  obtain ⟨hm, hcontract, _⟩ := D.spectral_gap_unpacked
  obtain ⟨v, hv_orth, hv_ne⟩ := D.exists_nonzero_orthogonal hnt
  refine ⟨hm, v, hv_orth, hv_ne, ?_, hcontract v hv_orth⟩
  intro τ hτ
  have hle := hcontract v hv_orth τ
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv_ne
  have hexp_lt : Real.exp (-D.m * (τ : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    nlinarith
  nlinarith [hle, hexp_lt, hpos]

end TheoremAData

/-- **Theorem A core with the physical constant**:
`mBP ϖ ℓ = 16ϖ / (625 e² ℓ)`. -/
theorem theoremA_gap_mBP (D : TheoremAData) {ϖ : ℝ} (_hϖ : 0 < ϖ)
    (hm : D.m = mBP ϖ D.ℓ) :
    HasSpectralGapAndSimpleZero D.toPoly.toSpectralLimitData (mBP ϖ D.ℓ) := by
  rw [← hm]
  exact D.spectral_gap

/-- The physical constant `mBP ϖ ℓ` is positive (`mBP_pos` from W2A). -/
lemma theoremA_mBP_pos (D : TheoremAData) {ϖ : ℝ} (hϖ : 0 < ϖ) :
    0 < mBP ϖ D.ℓ :=
  mBP_pos hϖ D.hℓ

end YM.W12T
