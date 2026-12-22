import Mathlib
import YM.W23A.PhysicalBridge
import YM.W18A.Negative

/-!
# report: negative witness for the corrected physical-cube bridge

The trivial tuning (`trivialPSTS`, zero excited transfer trace at every cube
and positive time) still fails the corrected bridge.  Now the obstruction is
proved against the physical-cube transfer tie: for any certified physical side
`≥ 3` and baseline time `≥ 3`, the required strictly positive excited trace is
zero.  The old vacuous `YM.W9A.HasLimitBridge` still holds for the same tuning,
contrasting with the corrected physical-cube predicate.

The trivial `TuningLimitData` also fails the corrected predicate because its
continuum Hilbert space is the one-dimensional vacuum line.

No axioms, no `sorry`.
-/

namespace YM.W23A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A

set_option linter.style.haveILetI false

lemma trivial_excitedTrace_any (L M : ℕ) (hM : 1 ≤ M) :
    excitedTrace YM.W18A.trivialPSTS L M = 0 := by
  unfold excitedTrace
  exact YM.W18A.trivialPSTS_excitedTrace L M hM

/-- The corrected physical-cube bridge is false for the trivial tuning:
every physical cube `(side, baseTime)` has zero excited trace, contradicting
`transfer_nondegenerate`. -/
theorem no_physicalBridge_trivialTuning :
    ¬ HasPhysicalLimitBridge.{0, 0} YM.W18A.trivialTuning := by
  intro h
  obtain ⟨B⟩ := h
  have hpos := B.tie.transfer_nondegenerate 0 0
  have hM : 1 ≤ B.tie.baseTime := le_trans (by norm_num) B.tie.baseTime_ge_three
  have hz : excitedTrace (YM.W18A.trivialTuning.Zsys 0 0) B.tie.side B.tie.baseTime = 0 := by
    change excitedTrace YM.W18A.trivialPSTS B.tie.side B.tie.baseTime = 0
    exact trivial_excitedTrace_any B.tie.side B.tie.baseTime hM
  rw [hz] at hpos
  exact lt_irrefl (0 : ℝ) hpos

/-- The old trivial one-dimensional datum fails the corrected physical
conditions (nontriviality fails). -/
theorem trivialLimitData_fails_physicalConditions (T : YM.W9A.Tuning) :
    ¬ SatisfiesPhysicalConditions T (YM.W18A.trivialLimitData T) := by
  rintro ⟨_, hnt, _⟩
  exact YM.W18A.trivialLimitData_not_nontrivial T hnt

/-- Contrast: the old vacuous W9A bridge holds for the trivial tuning, but the
corrected physical-cube bridge does not. -/
theorem old_bridge_trivial_not_physical :
    YM.W9A.HasLimitBridge.{0, 0} YM.W18A.trivialTuning ∧
      ¬ HasPhysicalLimitBridge.{0, 0} YM.W18A.trivialTuning :=
  ⟨YM.W18A.old_hasLimitBridge_all YM.W18A.trivialTuning,
    no_physicalBridge_trivialTuning⟩

/-- The corrected bridge still excludes the vacuum one-dimensional datum
directly through its `NontrivialLimit` field. -/
theorem no_physical_tie_of_vacuum_data (T : YM.W9A.Tuning) :
    ¬ ∃ f : (YM.W18A.trivialLimitData T).Test,
      SmearNonvacuum (YM.W18A.trivialLimitData T) f ∧
        Nonempty (PhysicalTransferTie T (YM.W18A.trivialLimitData T) f) := by
  rintro ⟨f, hf, _⟩
  exact YM.W18A.trivialLimitData_not_smear_nonvacuum T f hf

end YM.W23A
