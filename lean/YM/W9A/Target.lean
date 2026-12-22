import Mathlib
import YM.W9A.Tuning
import YM.W9A.Endgame

/-!
# report: Isolated open target (plain `Prop`, no `sorry`)

The conditional continuum endgame is proved in `YM/W9A/Endgame.lean`.
The remaining open analytic input is the production, for a given PSTS tuning
`T` satisfying `(M°)` along the tuning, of the Hilbert-space/semigroup limit
datum `TuningLimitData` (transfer Hilbert space, vacuum, dense test vectors,
iterated convergence of zero-temperature lattice diagonal smears, and the
lattice diagonal bound of Theorem 14(ii) + Lemma 12).

We isolate it as the plain `Prop` `HasLimitBridge T`; nothing here asserts that
it holds for the Wilson tuning (that additionally needs Prop. 29, Lemma 12,
Lemma 14, and `(W)`/`(W_lim)`).
-/

namespace YM.W9A

open scoped InnerProductSpace NNReal
open YM.W2A

universe u v

/-- The unproved continuum-limit bridge for a tuning `T`: existence of a
`TuningLimitData` with tuning `T`. -/
def HasLimitBridge (T : Tuning) : Prop :=
  ∃ (D : TuningLimitData.{u, v}), D.tuning = T

/-- If the bridge exists for `T`, the W2A spectral conclusion holds with rate
`Δ = T.gap = t0⁻¹ log(63/32)`. -/
theorem spectral_gap_of_bridge (T : Tuning) (h : HasLimitBridge.{u, v} T) :
    ∃ (D : TuningLimitData.{u, v}), D.tuning = T ∧
      HasSpectralGapAndSimpleZero D.toSpectralLimitData T.gap := by
  obtain ⟨D, hD⟩ := h
  refine ⟨D, hD, ?_⟩
  rw [← hD]
  exact spectral_gap_of_dyadic_bound D.toSpectralLimitData

end YM.W9A
