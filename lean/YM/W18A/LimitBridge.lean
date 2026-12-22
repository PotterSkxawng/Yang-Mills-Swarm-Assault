import Mathlib
import YM.W9A.Target
import YM.W9A.Endgame
import YM.W9A.Tuning
import YM.W7A.PSTS

/-!
# report: A non-vacuous limit bridge for W9A

The report fidelity audit found that `YM.W9A.HasLimitBridge` is vacuous: the
one-dimensional datum `H = ℂ`, identity semigroup, `Ω = 1`, `ψ = id`,
`lat = latLim = 0` inhabits `TuningLimitData` for every tuning.

This file defines a refined predicate `YM.W18A.HasLimitBridge` (and its
underlying structure `ConcreteLimitBridge`) which ties a `TuningLimitData` to
concrete transfer-matrix and continuum-limit data:

* **Wilson-limit / transfer existence.** There is a non-vacuum test vector
  `test` whose finite-lattice diagonal smears are the normalized excited trace
  of the tuning's cube transfer spectrum `T.Zsys p N` at spatial cube `1` and
  lattice time `σ+1`; moreover that excited trace is strictly positive at every
  `(p,N)`.
* **Nontriviality.** The continuum Hilbert space is not the vacuum line
  `ℂΩ`.
* **Spectral-gap transfer.** There is a nonzero vector in `Ω⊥` contracted at
  the tuning rate `T.gap = gapRate T.t0 = log(63/32)/T.t0`.

From the refined predicate we recover the W2A spectral-gap theorem, and from
nontriviality the explicit mass-gap witness. No axioms, no `sorry`.
-/

namespace YM.W18A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A

/-- Concrete normalized excited trace of the cube transfer spectrum of a PSTS:
`D_Z(cube L, M) = ZS_Z(cube L, M) - 1 = ∑' i, (r_{i+1})^M`. -/
noncomputable def excitedTrace (Z : YM.W7A.PSTS) (L M : ℕ) : ℝ :=
  YM.W7A.PSTS.D Z (YM.W7A.cube L) M

lemma excitedTrace_nonneg (Z : YM.W7A.PSTS) (L : ℕ) {M : ℕ} (hM : 2 ≤ M) :
    0 ≤ excitedTrace Z L M :=
  YM.W7A.PSTS.D_nonneg Z (YM.W7A.cube L) hM

section Data

variable (D : YM.W9A.TuningLimitData)

local instance : NormedAddCommGroup D.H := D.normedAddCommGroup
local instance : InnerProductSpace ℂ D.H := D.innerProductSpace
local instance : CompleteSpace D.H := D.completeSpace
local instance : AddCommGroup D.Test := D.addCommGroupTest
local instance : Module ℂ D.Test := D.moduleTest

/-- Squared norm of the centered continuum smear of `f`. -/
noncomputable def SmearNormSq (f : D.Test) : ℝ :=
  ‖YM.W2A.centered D.Ω (D.ψ f)‖ ^ 2

/-- The test vector `f` has a genuinely non-vacuum continuum smear. -/
def SmearNonvacuum (f : D.Test) : Prop :=
  D.ψ f ∉ Submodule.span ℂ ({D.Ω} : Set D.H)

/-- Nontriviality: the continuum Hilbert space is not the vacuum line. -/
def NontrivialLimit : Prop :=
  ∃ v : D.H, v ∉ Submodule.span ℂ ({D.Ω} : Set D.H)

/-- Spectral-gap transfer: a nonzero orthogonal vector contracted at the
tuning rate `T.gap`. -/
def GapTransfer (T : YM.W9A.Tuning) : Prop :=
  ∃ v : D.H, v ≠ 0 ∧ v ∈ (Submodule.span ℂ ({D.Ω} : Set D.H))ᗮ ∧
    ∀ τ : ℝ≥0, ‖D.semigroup.evolve τ v‖ ≤
      Real.exp (-(T.gap) * (τ : ℝ)) * ‖v‖

/-- Transfer-matrix realization of one finite-lattice diagonal smear: its
finite-lattice value is the squared centered norm times the normalized
excited transfer trace of `T.Zsys p N` at spatial cube `1` and lattice time
`σ + 1` (normalized by the unit-time value). -/
def TransferRealized (T : YM.W9A.Tuning) (f : D.Test) : Prop :=
  ∀ (p N σ : ℕ),
    D.lat p N f σ =
      SmearNormSq D f *
        (excitedTrace (T.Zsys p N) 1 (σ + 1) /
          excitedTrace (T.Zsys p N) 1 1)

end Data

/-- A concrete, non-vacuous limit bridge for a tuning `T`. -/
structure ConcreteLimitBridge.{u, v} (T : YM.W9A.Tuning) where
  base : YM.W9A.TuningLimitData.{u, v}
  htuning : base.tuning = T
  test : base.Test
  test_nonvacuum : SmearNonvacuum base test
  transfer_nondegenerate : ∀ (p N : ℕ), 0 < excitedTrace (T.Zsys p N) 1 1
  transfer_realization : TransferRealized base T test
  nontrivial : NontrivialLimit base
  gap_transfer : GapTransfer base T

/-- The refined W9A limit bridge: existence of a `ConcreteLimitBridge T`. -/
def HasLimitBridge.{u, v} (T : YM.W9A.Tuning) : Prop :=
  Nonempty (ConcreteLimitBridge.{u, v} T)

/-- Predicate on an old `TuningLimitData` expressing all refined conditions. -/
def SatisfiesRefinedConditions.{u, v} (T : YM.W9A.Tuning)
    (D : YM.W9A.TuningLimitData.{u, v}) : Prop :=
  D.tuning = T ∧ NontrivialLimit D ∧ GapTransfer D T ∧
    ∃ f : D.Test, SmearNonvacuum D f ∧
      (∀ (p N : ℕ), 0 < excitedTrace (T.Zsys p N) 1 1) ∧
      TransferRealized D T f

theorem hasLimitBridge_iff_refined.{u, v} (T : YM.W9A.Tuning) :
    HasLimitBridge.{u, v} T ↔
      ∃ D : YM.W9A.TuningLimitData.{u, v}, SatisfiesRefinedConditions T D := by
  constructor
  · rintro ⟨B⟩
    exact ⟨B.base, B.htuning, B.nontrivial, B.gap_transfer, B.test,
      B.test_nonvacuum, B.transfer_nondegenerate, B.transfer_realization⟩
  · rintro ⟨D, hT, hnt, hgap, f, hf, hnd, htr⟩
    exact ⟨⟨D, hT, f, hf, hnd, htr, hnt, hgap⟩⟩

/-- If the old datum is nontrivial, the explicit spectral-gap transfer is
automatic at the tuning rate (from W9A's `mass_gap_witness`). -/
theorem gapTransfer_of_nontrivial (T : YM.W9A.Tuning)
    (D : YM.W9A.TuningLimitData) (hT : D.tuning = T)
    (hnt : NontrivialLimit D) : GapTransfer D T := by
  classical
  -- transport the nontriviality witness to W9A's `TuningLimitData.Nontrivial`
  have hnt9 : D.Nontrivial := by
    obtain ⟨v, hv⟩ := hnt
    exact ⟨v, hv⟩
  obtain ⟨_, v, hv0, hvorth, _, hvcontract⟩ := D.mass_gap_witness hnt9
  refine ⟨v, hv0, hvorth, ?_⟩
  intro τ
  have h := hvcontract τ
  rw [hT] at h
  exact h

/-- **Corrected implication to the W2A gap theorem**: the refined bridge
produces a `TuningLimitData` with tuning `T` and the W2A
`HasSpectralGapAndSimpleZero` at rate `T.gap`. -/
theorem spectral_gap_of_bridge.{u, v} (T : YM.W9A.Tuning)
    (h : HasLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧
      YM.W2A.HasSpectralGapAndSimpleZero D.toSpectralLimitData T.gap := by
  obtain ⟨B⟩ := h
  refine ⟨B.base, B.htuning, ?_⟩
  have hgap := YM.W9A.TuningLimitData.hasSpectralGapAndSimpleZero_toSpectralLimitData B.base
  simpa [B.htuning] using hgap

/-- The refined bridge also yields the explicit nontrivial spectral-gap
transfer witness at the tuning rate. -/
theorem bridge_gap_transfer.{u, v} (T : YM.W9A.Tuning)
    (h : HasLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧ 0 < T.gap ∧
      GapTransfer D T := by
  obtain ⟨B⟩ := h
  refine ⟨B.base, B.htuning, ?_, B.gap_transfer⟩
  rw [← B.htuning]
  exact B.base.tuning.gap_pos

/-- The refined bridge excludes the vacuum one-dimensional limit: its
nontriviality field is exactly the negation of `D.Nontrivial` being false. -/
theorem bridge_nontriviality.{u, v} (T : YM.W9A.Tuning)
    (h : HasLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧ D.Nontrivial := by
  obtain ⟨B⟩ := h
  obtain ⟨v, hv⟩ := B.nontrivial
  exact ⟨B.base, B.htuning, ⟨v, hv⟩⟩

end YM.W18A
