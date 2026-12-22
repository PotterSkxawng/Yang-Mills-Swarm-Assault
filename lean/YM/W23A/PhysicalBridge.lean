import Mathlib
import YM.W9A.Target
import YM.W9A.Endgame
import YM.W9A.Tuning
import YM.W7A.PSTS

/-!
# report: corrected physical-cube limit bridge (fixing report GAP-2)

`YM.W18A.ConcreteLimitBridge` tied the finite-lattice smear to the cube
transfer spectrum at spatial cube side `1` (`excitedTrace ... 1 ...`), which
lies outside the domain `sides ≥ 3, M ≥ 3` where `YM.W7A.PSTS.trace_eq`
identifies the normalized transfer trace with the partition function.

Here the transfer tie is required at an explicit physical cube
`(side, baseTime)` with `3 ≤ side` and `3 ≤ baseTime`, and every value in the
tie is at time `baseTime + σ ≥ 3`, hence entirely inside the domain of
`PSTS.trace_eq`.  We also prove that on this domain the trace ratio is exactly
a ratio of physical partition functions (divided by the leading eigenvalue
powers).

All results use only standard axioms and no `sorry`.
-/

namespace YM.W23A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A

set_option linter.style.haveILetI false

/-- Normalized excited trace `D_Z(cube L, M) = ZS_Z(cube L, M) - 1`
of the cube transfer spectrum of a PSTS. -/
noncomputable def excitedTrace (Z : YM.W7A.PSTS) (L M : ℕ) : ℝ :=
  YM.W7A.PSTS.D Z (YM.W7A.cube L) M

/-- On the physical PSTS domain (`side ≥ 3`, time `M ≥ 3`), the excited
cube trace is the partition-function trace divided by the leading eigenvalue
power, minus `1`. -/
lemma excitedTrace_eq_part (Z : YM.W7A.PSTS) {L M : ℕ}
    (hL : 3 ≤ L) (hM : 3 ≤ M) :
    excitedTrace Z L M =
      Z.part (YM.W7A.ext (YM.W7A.cube L) M) /
        (Z.spec (YM.W7A.cube L)).lam0 ^ M - 1 := by
  have h := Z.trace_eq (YM.W7A.cube L) M (fun _ => hL) hM
  have hlam : (Z.spec (YM.W7A.cube L)).lam0 ^ M ≠ 0 :=
    pow_ne_zero M (ne_of_gt (Z.spec (YM.W7A.cube L)).lam0_pos)
  have hZS : YM.W7A.PSTS.ZS Z (YM.W7A.cube L) M =
      Z.part (YM.W7A.ext (YM.W7A.cube L) M) /
        (Z.spec (YM.W7A.cube L)).lam0 ^ M := by
    unfold YM.W7A.PSTS.ZS
    rw [h]
    field_simp [hlam]
  unfold excitedTrace YM.W7A.PSTS.D
  rw [hZS]

/-- At a physical spatial cube `side ≥ 3`, the ratio of excited traces at
times `M + σ` and `M ≥ 3` is exactly the corresponding ratio of physical
partition-function traces (with the leading eigenvalue powers removed). -/
lemma physical_ratio_eq_part_ratio (Z : YM.W7A.PSTS) {L M σ : ℕ}
    (hL : 3 ≤ L) (hM : 3 ≤ M) :
    excitedTrace Z L (M + σ) / excitedTrace Z L M =
      (Z.part (YM.W7A.ext (YM.W7A.cube L) (M + σ)) /
          (Z.spec (YM.W7A.cube L)).lam0 ^ (M + σ) - 1) /
        (Z.part (YM.W7A.ext (YM.W7A.cube L) M) /
          (Z.spec (YM.W7A.cube L)).lam0 ^ M - 1) := by
  have hM' : M ≤ M + σ := Nat.le_add_right M σ
  rw [excitedTrace_eq_part Z hL (le_trans hM hM'), excitedTrace_eq_part Z hL hM]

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

/-- Transfer-matrix realization at a physical PSTS cube `(L0, M0)`:
the finite-lattice smear equals the squared centered norm times the ratio of
excited cube traces at times `M0 + σ` and `M0`. -/
def TransferRealizedAt (T : YM.W9A.Tuning) (L0 M0 : ℕ) (f : D.Test) : Prop :=
  ∀ (p N σ : ℕ),
    D.lat p N f σ =
      SmearNormSq D f *
        (excitedTrace (T.Zsys p N) L0 (M0 + σ) /
          excitedTrace (T.Zsys p N) L0 M0)

end Data

/-- A transfer tie certified to live in the physical PSTS domain:
both the spatial side and the baseline time are at least `3`, and the excited
trace at the baseline is strictly positive for every `(p, N)`. -/
structure PhysicalTransferTie (T : YM.W9A.Tuning) (D : YM.W9A.TuningLimitData)
    (f : D.Test) where
  side : ℕ
  side_ge_three : 3 ≤ side
  baseTime : ℕ
  baseTime_ge_three : 3 ≤ baseTime
  transfer_nondegenerate : ∀ (p N : ℕ),
    0 < excitedTrace (T.Zsys p N) side baseTime
  transfer_realization : TransferRealizedAt D T side baseTime f

/-- On the physical domain, the transfer tie is a ratio of physical
partition functions (normalized by the leading eigenvalue powers). -/
theorem PhysicalTransferTie.partition_form (T : YM.W9A.Tuning)
    (D : YM.W9A.TuningLimitData) (f : D.Test)
    (tie : PhysicalTransferTie T D f) :
    ∀ (p N σ : ℕ),
      D.lat p N f σ =
        SmearNormSq D f *
          (((T.Zsys p N).part
                (YM.W7A.ext (YM.W7A.cube tie.side) (tie.baseTime + σ)) /
              ((T.Zsys p N).spec (YM.W7A.cube tie.side)).lam0 ^
                (tie.baseTime + σ) - 1) /
            ((T.Zsys p N).part (YM.W7A.ext (YM.W7A.cube tie.side) tie.baseTime) /
              ((T.Zsys p N).spec (YM.W7A.cube tie.side)).lam0 ^
                tie.baseTime - 1)) := by
  intro p N σ
  rw [tie.transfer_realization p N σ]
  congr 1
  exact physical_ratio_eq_part_ratio (T.Zsys p N) tie.side_ge_three
    tie.baseTime_ge_three

/-- A concrete, non-vacuous limit bridge whose transfer tie is restricted to
the physical PSTS cube domain. -/
structure ConcretePhysicalBridge.{u, v} (T : YM.W9A.Tuning) where
  base : YM.W9A.TuningLimitData.{u, v}
  htuning : base.tuning = T
  test : base.Test
  test_nonvacuum : SmearNonvacuum base test
  tie : PhysicalTransferTie T base test
  nontrivial : NontrivialLimit base
  gap_transfer : GapTransfer base T

/-- The corrected physical-cube limit bridge. -/
def HasPhysicalLimitBridge.{u, v} (T : YM.W9A.Tuning) : Prop :=
  Nonempty (ConcretePhysicalBridge.{u, v} T)

/-- Predicate on an old `TuningLimitData` expressing all corrected physical
bridge conditions. -/
def SatisfiesPhysicalConditions.{u, v} (T : YM.W9A.Tuning)
    (D : YM.W9A.TuningLimitData.{u, v}) : Prop :=
  D.tuning = T ∧ NontrivialLimit D ∧ GapTransfer D T ∧
    ∃ f : D.Test, SmearNonvacuum D f ∧ Nonempty (PhysicalTransferTie T D f)

theorem hasPhysicalLimitBridge_iff_conditions.{u, v} (T : YM.W9A.Tuning) :
    HasPhysicalLimitBridge.{u, v} T ↔
      ∃ D : YM.W9A.TuningLimitData.{u, v}, SatisfiesPhysicalConditions T D := by
  constructor
  · rintro ⟨B⟩
    exact ⟨B.base, B.htuning, B.nontrivial, B.gap_transfer, B.test,
      B.test_nonvacuum, ⟨B.tie⟩⟩
  · rintro ⟨D, hT, hnt, hgap, f, hf, ⟨tie⟩⟩
    exact ⟨⟨D, hT, f, hf, tie, hnt, hgap⟩⟩

/-- If the old datum is nontrivial, the explicit spectral-gap transfer is
automatic at the tuning rate (from W9A's `mass_gap_witness`). -/
theorem gapTransfer_of_nontrivial (T : YM.W9A.Tuning)
    (D : YM.W9A.TuningLimitData) (hT : D.tuning = T)
    (hnt : NontrivialLimit D) : GapTransfer D T := by
  classical
  have hnt9 : D.Nontrivial := by
    obtain ⟨v, hv⟩ := hnt
    exact ⟨v, hv⟩
  obtain ⟨_, v, hv0, hvorth, _, hvcontract⟩ := D.mass_gap_witness hnt9
  refine ⟨v, hv0, hvorth, ?_⟩
  intro τ
  have h := hvcontract τ
  rw [hT] at h
  exact h

/-- The corrected bridge yields the W2A spectral-gap conclusion at the tuning
rate. -/
theorem physical_spectral_gap_of_bridge.{u, v} (T : YM.W9A.Tuning)
    (h : HasPhysicalLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧
      YM.W2A.HasSpectralGapAndSimpleZero D.toSpectralLimitData T.gap := by
  obtain ⟨B⟩ := h
  refine ⟨B.base, B.htuning, ?_⟩
  have hgap :=
    YM.W9A.TuningLimitData.hasSpectralGapAndSimpleZero_toSpectralLimitData B.base
  simpa [B.htuning] using hgap

/-- The corrected bridge yields an explicit nontrivial spectral-gap-transfer
witness at the tuning rate. -/
theorem physical_bridge_gap_transfer.{u, v} (T : YM.W9A.Tuning)
    (h : HasPhysicalLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧ 0 < T.gap ∧
      GapTransfer D T := by
  obtain ⟨B⟩ := h
  refine ⟨B.base, B.htuning, ?_, B.gap_transfer⟩
  rw [← B.htuning]
  exact B.base.tuning.gap_pos

/-- The corrected bridge excludes the one-dimensional vacuum limit. -/
theorem physical_bridge_nontriviality.{u, v} (T : YM.W9A.Tuning)
    (h : HasPhysicalLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}), D.tuning = T ∧ D.Nontrivial := by
  obtain ⟨B⟩ := h
  obtain ⟨v, hv⟩ := B.nontrivial
  exact ⟨B.base, B.htuning, ⟨v, hv⟩⟩

/-- The corrected bridge exposes a transfer tie on an actual physical cube:
`3 ≤ side`, `3 ≤ baseTime`, positive excited trace, and realization. -/
theorem physical_bridge_physical_tie.{u, v} (T : YM.W9A.Tuning)
    (h : HasPhysicalLimitBridge.{u, v} T) :
    ∃ (D : YM.W9A.TuningLimitData.{u, v}) (f : D.Test) (side baseTime : ℕ),
      D.tuning = T ∧ 3 ≤ side ∧ 3 ≤ baseTime ∧
        (∀ p N : ℕ, 0 < excitedTrace (T.Zsys p N) side baseTime) ∧
        TransferRealizedAt D T side baseTime f := by
  obtain ⟨B⟩ := h
  exact ⟨B.base, B.test, B.tie.side, B.tie.baseTime, B.htuning,
    B.tie.side_ge_three, B.tie.baseTime_ge_three,
    B.tie.transfer_nondegenerate, B.tie.transfer_realization⟩

end YM.W23A
