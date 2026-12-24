import Init

/-!
# report-386 adversarial boundary certificates

Self-contained `Init`-only Lean 4 core.  It records two sharp boundary
failures for report rational cores, without Mathlib and without `sorry`:

1. `diag_frontier_zero_denominator_fails`: the report-253 diagonal-mode
   frontier `modeOK`/`DiagHolds` is FALSE if its positivity hypotheses
   `0 < CA, 0 < CB` are weakened to `0 <= CA, 0 <= CB`.  In Lean `Rat`,
   `x / 0 = 0`, so `modeOK <2,0,2> 1 0` and `modeOK <1,1,0> 1 0` both hold:
   the sharp witness at a zero denominator is satisfied for free.  Thus
   `0 < CA, 0 < CB` are load-bearing, not cosmetic.
2. `finite_jet_straddle_boundary_sharp`: the strict upper bracket
   `hi < 3/20` in the finite-jet straddle certificate cannot be relaxed to
   `hi <= 3/20`; at `hi = BL = 3/20` the weak hypotheses hold but the strict
   conclusion fails.

Attribution: definitions mirror `working archive/report-253/GaugeCompressionCore.lean`
(namespace `W38_253`, lines 124-145, 223-240) and the statement mirrors
`working archive/report-270/W38C16_RationalCore.lean` lines 180-187.  Nothing here
formalizes 4D SU(2) Wilson analytic input.
-/

namespace YM.W38_386

/-- Mirror of the report-253 Walsh mode triple (e, p, t). -/
structure Mode where
  e : Rat
  p : Rat
  t : Rat

/-- Mirror of the report-253 diagonal-mode inequality `p/CA + t/CB <= e`. -/
def modeOK (m : Mode) (CA CB : Rat) : Prop :=
  m.p / CA + m.t / CB ≤ m.e

/-- Mirror of the report-253 finite diagonal system interface. -/
structure DiagSystem where
  modes : List Mode
  hOK : ∀ m, m ∈ modes → modeOK m 1 1
  hA : ∃ m, m ∈ modes ∧ m = ⟨1, 1, 0⟩
  hB : ∃ m, m ∈ modes ∧ m = ⟨2, 0, 2⟩
  hnonneg : ∀ m, m ∈ modes → 0 ≤ m.p ∧ 0 ≤ m.t

def DiagHolds (D : DiagSystem) (CA CB : Rat) : Prop :=
  ∀ m, m ∈ D.modes → modeOK m CA CB

/-- The two sharp modes alone form a valid `DiagSystem`. -/
def Dsharp : DiagSystem where
  modes := [⟨1, 1, 0⟩, ⟨2, 0, 2⟩]
  hOK := by
    intro m hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> unfold modeOK <;> grind
  hA := ⟨⟨1, 1, 0⟩, by simp, rfl⟩
  hB := ⟨⟨2, 0, 2⟩, by simp, rfl⟩
  hnonneg := by
    intro m hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> grind

/-- Exact boundary failure: `DiagHolds Dsharp 1 0` holds while `1 <= 0`
fails.  Hence the frontier theorem cannot be restated with nonnegative
constants instead of strictly positive ones. -/
theorem diag_frontier_zero_denominator_fails :
    DiagHolds Dsharp 1 0 ∧ ¬ ((1 : Rat) ≤ 1 ∧ (1 : Rat) ≤ 0) := by
  constructor
  · intro m hm
    simp only [Dsharp, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> unfold modeOK <;> grind
  · grind

/-- The second sharp witness is satisfied at `CB = 0`. -/
theorem modeB_at_zero_CB : modeOK ⟨2, 0, 2⟩ 1 0 := by
  unfold modeOK
  grind

/-- The first sharp witness is satisfied at `CA = 0`. -/
theorem modeA_at_zero_CA : modeOK ⟨1, 1, 0⟩ 0 1 := by
  unfold modeOK
  grind

/-- Sharpness of the strict bracket in the finite-jet straddle certificate:
at `lo = BL = hi = 3/20` all weak inequalities hold, `hi < 3/20` fails, and
the strict conclusion fails. -/
theorem finite_jet_straddle_boundary_sharp :
    ∃ BL lo hi : Rat,
      (149 / 1000 : Rat) < lo ∧ lo ≤ BL ∧ BL ≤ hi ∧
      ¬ (hi < (3 / 20 : Rat)) ∧
      ¬ ((149 / 1000 : Rat) < BL ∧ BL < (3 / 20 : Rat)) := by
  refine ⟨3 / 20, 3 / 20, 3 / 20, by grind, by grind, by grind, by grind, ?_⟩
  intro h
  exact absurd h.2 (by grind)

#print axioms diag_frontier_zero_denominator_fails
#print axioms modeB_at_zero_CB
#print axioms modeA_at_zero_CA
#print axioms finite_jet_straddle_boundary_sharp

end YM.W38_386
