import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W7A.Ascent
import YM.W2A.Spectral
import YM.W9A.Tuning
import YM.W9A.Bridge

/-!
# report: Continuum endgame - Theorem 14/15 from a tuning plus limit interface

We package a continuum tuning (`Tuning`: a sequence of PSTS with `(B°)` along
the tuning with constant `t0 > 0`, covering `(M°)` via `Tuning.ofMPrime`)
together with the Hilbert-space limit
interface of the continuum two-point functions (W2A semigroup encoding) and the
lattice diagonal bound (Theorem 14(ii) + Lemma 12 with `s1 = 0`).  Everything
analytic that is *not* proved here (existence of the transfer Hilbert space,
the lattice-to-continuum convergence of zero-temperature smears, Lemma 12) is
an explicit field of `TuningLimitData`, never an axiom.

Main theorem `TuningLimitData.spectral_gap`: the semigroup contracts `Ω⊥` at
rate `e^{-Δ τ}` with `Δ = gapRate t0 = t0⁻¹ log(63/32) > 0.677/t0`, and every
globally fixed vector lies in `ℂΩ` (simple zero).  This is the semigroup form
of `σ(H) ⊂ {0} ∪ [Δ, ∞)`, `ker H = ℂΩ` of v4 Theorems 14(iii)/15(iii).

No axioms, no `sorry`.
-/

namespace YM.W9A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W7A.PSTS
open YM.W2A

/-- Continuum limit data for a tuning: Hilbert space with positive contraction
semigroup, vacuum `Ω`, dense test vectors, lattice diagonal two-point smears
`lat p N f σ` with iterated limit `lim_p lim_N`, and the eventual lattice bound
`lat p N f σ ≤ exp(-Δ σ) lat p N f 0` (Theorem 14(ii) + Lemma 12, `s1 = 0`). -/
structure TuningLimitData where
  tuning : Tuning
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
  /-- Lattice centered diagonal two-point smears at integer physical time `σ`. -/
  lat : ℕ → ℕ → Test → ℕ → ℝ
  /-- Inner limit of `lat p N` as `N → ∞` for fixed `p`. -/
  latLim : ℕ → Test → ℕ → ℝ
  lat_limit_N : ∀ (p : ℕ) (f : Test) (σ : ℕ),
    Tendsto (fun N : ℕ => lat p N f σ) atTop (𝓝 (latLim p f σ))
  /-- Outer limit `lim_p lim_N` equals the continuum semigroup matrix element. -/
  lat_limit_p : ∀ (f : Test) (σ : ℕ),
    Tendsto (fun p : ℕ => latLim p f σ) atTop
      (𝓝 (Complex.re ⟪centered Ω (ψ f),
        semigroup.evolve (σ : ℝ≥0) (centered Ω (ψ f))⟫_ℂ))
  /-- Eventually along the tuning, the lattice diagonal two-point bound with
  physical gap rate `Δ = tuning.gap` (constant 1). -/
  lat_bound : ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
    ∀ (f : Test) (σ : ℕ),
      lat p N f σ ≤
        Real.exp (-(tuning.gap) * (σ : ℝ)) * lat p N f 0

namespace TuningLimitData

variable (D : TuningLimitData)

local instance : NormedAddCommGroup D.H := D.normedAddCommGroup
local instance : InnerProductSpace ℂ D.H := D.innerProductSpace
local instance : CompleteSpace D.H := D.completeSpace
local instance : AddCommGroup D.Test := D.addCommGroupTest
local instance : Module ℂ D.Test := D.moduleTest

/-- The continuum diagonal bound at integer physical times `σ : ℕ`. -/
theorem integer_bound (f : D.Test) (σ : ℕ) :
    Complex.re ⟪centered D.Ω (D.ψ f),
      D.semigroup.evolve (σ : ℝ≥0) (centered D.Ω (D.ψ f))⟫_ℂ ≤
      Real.exp (-(D.tuning.gap) * (σ : ℝ)) *
        ‖centered D.Ω (D.ψ f)‖ ^ 2 := by
  let w : D.H := centered D.Ω (D.ψ f)
  let C : ℝ := Real.exp (-(D.tuning.gap) * (σ : ℝ))
  have hInner : ∀ᶠ p : ℕ in atTop, D.latLim p f σ ≤ C * D.latLim p f 0 := by
    filter_upwards [D.lat_bound] with p hp
    obtain ⟨N0, hN0⟩ := hp
    have hσ_lim : Tendsto (fun N : ℕ => D.lat p N f σ) atTop
        (𝓝 (D.latLim p f σ)) := D.lat_limit_N p f σ
    have h0_lim : Tendsto (fun N : ℕ => D.lat p N f 0) atTop
        (𝓝 (D.latLim p f 0)) := D.lat_limit_N p f 0
    have hR : Tendsto (fun N : ℕ => C * D.lat p N f 0) atTop
        (𝓝 (C * D.latLim p f 0)) := h0_lim.const_mul C
    have hev : ∀ᶠ N : ℕ in atTop, D.lat p N f σ ≤ C * D.lat p N f 0 := by
      filter_upwards [eventually_ge_atTop N0] with N hN
      have h := hN0 N hN f σ
      simpa [C, mul_comm] using h
    exact le_of_tendsto_of_tendsto hσ_lim hR hev
  have houter_left : Tendsto (fun p => D.latLim p f σ) atTop
      (𝓝 (Complex.re ⟪w, D.semigroup.evolve (σ : ℝ≥0) w⟫_ℂ)) := by
    simpa [w] using D.lat_limit_p f σ
  have hlim0 : Complex.re ⟪w, D.semigroup.evolve (0 : ℝ≥0) w⟫_ℂ = ‖w‖ ^ 2 := by
    have h0 : D.semigroup.evolve (0 : ℝ≥0) w = w := by
      rw [D.semigroup.evolve_zero]
      rfl
    rw [h0]
    simpa using (inner_self_eq_norm_sq (𝕜 := ℂ) (x := w))
  have houter_right : Tendsto (fun p => C * D.latLim p f 0) atTop
      (𝓝 (C * ‖w‖ ^ 2)) := by
    have h0p : Tendsto (fun p => D.latLim p f 0) atTop
        (𝓝 (Complex.re ⟪w, D.semigroup.evolve (0 : ℝ≥0) w⟫_ℂ)) := by
      simpa [w] using D.lat_limit_p f 0
    rw [hlim0] at h0p
    exact h0p.const_mul C
  have hle := le_of_tendsto_of_tendsto houter_left houter_right hInner
  simpa [C, w] using hle

/-- The W2A `SpectralLimitData` extracted from a `TuningLimitData`, with
`a0 = 1` and `m = Δ = tuning.gap`. -/
noncomputable abbrev toSpectralLimitData : SpectralLimitData where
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
  a0 := 1
  ha0 := by norm_num
  m := D.tuning.gap
  hm := D.tuning.gap_pos
  bound := by
    intro f t ht
    exact dyadic_bound_of_nat_bound D.semigroup (centered D.Ω (D.ψ f))
      (fun n => D.integer_bound f n) t ht

/-- The extracted W2A `SpectralLimitData` satisfies `HasSpectralGapAndSimpleZero`
with rate `Δ = D.tuning.gap` (direct W2A compatibility statement). -/
theorem hasSpectralGapAndSimpleZero_toSpectralLimitData :
    HasSpectralGapAndSimpleZero D.toSpectralLimitData D.tuning.gap := by
  have h := spectral_gap_of_dyadic_bound D.toSpectralLimitData
  simpa [toSpectralLimitData, neg_mul] using h

/-- **Continuum endgame (semigroup form of Theorems 14(iii)/15(iii))**:
the limiting semigroup contracts `Ω⊥` at rate `e^{-Δ τ}`, `Δ = t0⁻¹ log(63/32)`,
and every globally fixed vector lies in `ℂΩ` (simple zero). -/
theorem spectral_gap :
    0 < D.tuning.gap ∧
    (∀ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖D.semigroup.evolve τ v‖ ≤
        Real.exp ((-D.tuning.gap) * (τ : ℝ)) * ‖v‖) ∧
    (∀ v : D.H, (∀ τ : ℝ≥0, D.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {D.Ω}) := by
  have h := spectral_gap_of_dyadic_bound D.toSpectralLimitData
  simpa [HasSpectralGapAndSimpleZero, toSpectralLimitData, neg_mul] using h

/-- The cavity gap rate exceeds `0.677 / t0`. -/
theorem spectral_gap_gt_677 :
    (677 : ℝ) / 1000 / D.tuning.t0 < D.tuning.gap :=
  D.tuning.gap_gt_677

/-- Nontriviality of the limit (`H ≠ ℂΩ`). -/
def Nontrivial : Prop :=
  ∃ v : D.H, v ∉ Submodule.span ℂ {D.Ω}

/-- Under nontriviality, the gap produces a nonzero vector in `Ω⊥` strictly
contracted at every positive time, with explicit decay `e^{-Δ τ}`. -/
theorem mass_gap_witness (hnt : D.Nontrivial) :
    0 < D.tuning.gap ∧ ∃ v : D.H, v ≠ 0 ∧ v ∈ (Submodule.span ℂ {D.Ω})ᗮ ∧
      (∀ τ : ℝ≥0, 0 < τ → ‖D.semigroup.evolve τ v‖ < ‖v‖) ∧
      (∀ τ : ℝ≥0, ‖D.semigroup.evolve τ v‖ ≤
        Real.exp ((-D.tuning.gap) * (τ : ℝ)) * ‖v‖) := by
  obtain ⟨hm, hcontract, _⟩ := D.spectral_gap
  obtain ⟨v, hv⟩ := hnt
  obtain ⟨w, hw_orth, hw_ne⟩ :=
    exists_nonzero_orthogonal_of_not_mem_span (Ω := D.Ω) D.Ω_norm hv
  refine ⟨hm, w, hw_ne, hw_orth, ?_, hcontract w hw_orth⟩
  intro τ hτ
  have hle := hcontract w hw_orth τ
  have hpos : 0 < ‖w‖ := norm_pos_iff.mpr hw_ne
  have hexp_lt : Real.exp ((-D.tuning.gap) * (τ : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    have hprod : 0 < D.tuning.gap * (τ : ℝ) := mul_pos hm hτpos
    have hneg : (-D.tuning.gap) * (τ : ℝ) = -(D.tuning.gap * (τ : ℝ)) := by ring
    rw [hneg]
    linarith
  have hmul : Real.exp ((-D.tuning.gap) * (τ : ℝ)) * ‖w‖ < 1 * ‖w‖ :=
    mul_lt_mul_of_pos_right hexp_lt hpos
  linarith

end TuningLimitData

end YM.W9A
