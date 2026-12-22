import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic
import YM.W5B.TubeCore
import YM.W5B.ReferenceOrbit

/-!
# Isolated unproved targets for report (plain `Prop` definitions; no `sorry`, no `axiom`)

`RG_LEMMA_SPEC` labels Corollary 4.2(2) (the `O(1)` log-log formula and the tuned-window
bound (4.7)) as `PROOF SKETCH WITH GAPS`, and the propagation of one-step `(H4)` to
continuity/strict monotonicity of the `N`-step terminal map is not written out in full.
These statements are recorded here as plain `Prop` definitions only, so that no proof
placeholder is needed in the proved modules and the gap is explicit.

Both statements are true targets for follow-up work; neither is assumed as an `axiom`.
-/

namespace YM.W5B

/-- Corollary 4.2(2), formula (4.6): for the exact reference orbit ending at `h`,
the bare coupling `y_0^*` agrees with
`h + A N + (B/A) log ((h + A N)/h)` up to a constant `C_1(h)` uniform in `N ≥ 0`. -/
def TwoLoopLogLogEstimate : Prop :=
  ∀ (A B h : ℝ), 0 < A → 0 ≤ B → 0 < h →
    ∃ C1 : ℝ, 0 ≤ C1 ∧ ∀ N : ℕ,
      |refOrbitExact A B h N 0 -
        (h + (N : ℝ) * A + (B / A) * Real.log ((h + (N : ℝ) * A) / h))| ≤ C1

/-- Corollary 4.2(2), formula (4.7): any exact-shooting tube orbit ending at `h ≥ X_*`
has initial value within `C_0(h)` of the two-loop tuned bare coupling, uniformly in
`N ≥ 1`. -/
def TwoLoopTunedWindow : Prop :=
  ∀ (P : TubeParams) (h : ℝ), P.X ≤ h →
    ∃ C0 : ℝ, 0 ≤ C0 ∧ ∀ (N : ℕ), 1 ≤ N → ∀ (x r : ℕ → ℝ),
      (∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1))) →
      (∀ k ≤ N, Tube P (x k) (r k)) → x N = h →
      |x 0 - (h + (N : ℝ) * P.A +
          (P.B / P.A) * Real.log ((h + (N : ℝ) * P.A) / h))| ≤ C0

end YM.W5B
