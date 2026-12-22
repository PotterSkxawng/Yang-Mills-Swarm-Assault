import Mathlib
import YM.W2A.Constants
import YM.W2A.Spectral
import YM.W2A.Definitions

set_option linter.style.haveILetI false

/-!
# WP2-A: Main proved spectral step (conditional on the dyadic two-point bound)

This file proves, with standard axioms only:
* `continuum_limit_gap_of_dyadic_bound` : any Def.-44 limit datum
  (`ContinuumLimitData`, semigroup encoding) satisfying the dyadic centered
  two-point bound (`DyadicBound`) with constant `m > 0` has spectral gap `m`
  and simple zero.
* `continuum_limit_gap_mBP` : the same with `m = mBP ϖ ℓ`, `ϖ > 0`, `ℓ > 0`.
* `mass_gap_of_nontrivial` : under nontriviality (`H ≠ ℂΩ`), there is a
  nonzero vector in `Ω⊥` strictly contracted at every `τ > 0`, with decay
  `e^{-m τ}`.

The lift from `BP_loc` along the tuning to the dyadic two-point bound (via
Corollary 65 / Proposition 669 and the Def.-44 two-point limits) is *not*
assumed as an axiom; the exact target with that bridge is isolated with
`sorry` in `Target.lean`.
-/

open MeasureTheory Filter Topology
open scoped InnerProductSpace NNReal

namespace YM.W2A

/-- Convert a Def.-44 limit datum with a dyadic two-point bound into the
abstract `SpectralLimitData` and apply `spectral_gap_of_dyadic_bound`. -/
theorem continuum_limit_gap_of_dyadic_bound
    {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β)
    {m : ℝ} (hm : 0 < m) (hbound : CL.DyadicBound m) :
    CL.HasGapAndSimpleZero m := by
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  let D : SpectralLimitData := {
    H := CL.H
    normedAddCommGroup := CL.normedAddCommGroup
    innerProductSpace := CL.innerProductSpace
    completeSpace := CL.completeSpace
    semigroup := CL.semigroup
    Ω := CL.Ω
    Ω_norm := CL.Ω_norm
    Ω_fixed := CL.Ω_fixed
    Test := CL.Test
    addCommGroupTest := CL.addCommGroupTest
    moduleTest := CL.moduleTest
    ψ := CL.ψ
    ψ_dense := CL.ψ_dense
    a0 := a0
    ha0 := ha0
    m := m
    hm := hm
    bound := by
      intro f t ht
      exact hbound f t ht }
  have hgap : HasSpectralGapAndSimpleZero D m := spectral_gap_of_dyadic_bound D
  simpa [ContinuumLimitData.HasGapAndSimpleZero, HasSpectralGapAndSimpleZero, D]
    using hgap

/-- Version with the physical-tree constant `mBP ϖ ℓ = 16ϖ/(625 e² ℓ)`. -/
theorem continuum_limit_gap_mBP
    {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β)
    {ϖ ℓ : ℝ} (hϖ : 0 < ϖ) (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP ϖ ℓ)) :
    CL.HasGapAndSimpleZero (mBP ϖ ℓ) :=
  continuum_limit_gap_of_dyadic_bound CL (mBP_pos hϖ hℓ) hbound

/-- Nontriviality gives a nonzero vector in `Ω⊥`. -/
theorem exists_nonzero_orthogonal_of_nontrivial
    {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} {CL : ContinuumLimitData G a0 ha0 β}
    (hnt : CL.Nontrivial) :
    letI := CL.normedAddCommGroup
    letI := CL.innerProductSpace
    letI := CL.completeSpace
    ∃ v : CL.H, v ∈ (Submodule.span ℂ {CL.Ω})ᗮ ∧ v ≠ 0 := by
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  obtain ⟨v, hv⟩ := hnt
  exact exists_nonzero_orthogonal_of_not_mem_span CL.Ω_norm hv

/-- A nontrivial limit satisfying the spectral gap has a nonzero state in
`Ω⊥` which is strictly contracted at every positive time, with explicit decay
`e^{-m τ}`. -/
theorem mass_gap_of_nontrivial
    {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} {CL : ContinuumLimitData G a0 ha0 β}
    {m : ℝ} (hgap : CL.HasGapAndSimpleZero m) (hnt : CL.Nontrivial) :
    CL.HasMassGapWitness m := by
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  obtain ⟨hm, hcontract, _⟩ := hgap
  obtain ⟨v, hv_orth, hv_ne⟩ := exists_nonzero_orthogonal_of_nontrivial hnt
  refine ⟨hm, v, hv_ne, ?_, hcontract v hv_orth⟩
  intro τ hτ
  have hle := hcontract v hv_orth τ
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv_ne
  have hexp_lt : Real.exp (-m * (τ : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    nlinarith
  nlinarith [hle, hexp_lt, hpos]

end YM.W2A
