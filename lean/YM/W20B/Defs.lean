import Mathlib
import YM.W7A.PSTS
import YM.W4B.TransferPurity

/-!
# report: Smith side tori, brackets, and the four-direction defect

Deterministic definitions and elementary geometry for the four Smith brackets
`b_i(S) = ψ_{s_i(S)}(S)` on the spatial tori
`s_i(S) = ((2S)^i, S^{3-i})` (`i = 0,1,2,3`), and for the weighted defect
`D(S) = Σ_i 2^{3-i} b_i(S)` of report Round 3 / report.

No axioms, no `sorry`.
-/

namespace YM.W20B

open scoped BigOperators
open YM.W7A
open YM.W7A.PSTS
open YM.W4B

/-- The spatial torus `s_i(S) = ((2S)^i, S^{3-i})`, for `i : Fin 4`:
coordinate `j` has side `2S` iff `j < i`, and `S` otherwise. -/
def sideTorus (S : ℕ) (i : Fin 4) : Spatial :=
  fun j : Fin 3 => if (j : ℕ) < (i : ℕ) then 2 * S else S

/-- Spatial volume `V(s) = s₀ s₁ s₂`, as a real number. -/
def vol3 (s : Spatial) : ℝ := (s 0 : ℝ) * (s 1 : ℝ) * (s 2 : ℝ)

lemma sideTorus_apply (S : ℕ) (i : Fin 4) (j : Fin 3) :
    sideTorus S i j = if (j : ℕ) < (i : ℕ) then 2 * S else S := rfl

lemma sideTorus_entries {S : ℕ} (hS : 3 ≤ S) (i : Fin 4) :
    ∀ j : Fin 3, 3 ≤ sideTorus S i j := by
  intro j
  unfold sideTorus
  split_ifs <;> omega

/-- Every side of `s_i(S)` is either `S` or `2S`. -/
lemma sideTorus_eq_or (S : ℕ) (i : Fin 4) (j : Fin 3) :
    sideTorus S i j = S ∨ sideTorus S i j = 2 * S := by
  unfold sideTorus
  split_ifs <;> simp

/-- For the doubled side `2S`, every side of `s_i(2S)` is at least `2S`. -/
lemma two_mul_le_sideTorus_double (S : ℕ) (i : Fin 4) (j : Fin 3) :
    2 * S ≤ sideTorus (2 * S) i j := by
  unfold sideTorus
  split_ifs <;> omega

/-- Volume formula `V(s_i(S)) = 2^i S^3`. -/
lemma sideTorus_vol (S : ℕ) (i : Fin 4) :
    vol3 (sideTorus S i) = (2 : ℝ) ^ (i : ℕ) * (S : ℝ) ^ 3 := by
  unfold vol3 sideTorus
  fin_cases i <;> simp <;> ring_nf

/-- Doubled-side volume formula `V(s_i(2S)) = 2^{3+i} S^3`. -/
lemma sideTorus_vol_double (S : ℕ) (i : Fin 4) :
    vol3 (sideTorus (2 * S) i) =
      (2 : ℝ) ^ (3 + (i : ℕ)) * (S : ℝ) ^ 3 := by
  rw [sideTorus_vol (2 * S) i]
  have hcast : ((2 * S : ℕ) : ℝ) = 2 * (S : ℝ) := by push_cast; ring
  rw [hcast, mul_pow, pow_add]
  norm_num
  ring_nf

lemma sideTorus_three (S : ℕ) : sideTorus S (3 : Fin 4) = cube (2 * S) := by
  funext j
  have hj := j.isLt
  simp [sideTorus, cube, hj]

lemma sideTorus_zero (S : ℕ) : sideTorus S (0 : Fin 4) = cube S := by
  funext j
  simp [sideTorus, cube]

/-- The `i`-th Smith bracket `b_i(S) = ψ_{s_i(S)}(S)`. -/
noncomputable def bracket (Z : PSTS) (S : ℕ) (i : Fin 4) : ℝ :=
  purity Z (sideTorus S i) S

/-- The weighted four-direction Smith defect `D(S) = Σ_i 2^{3-i} b_i(S)`. -/
noncomputable def smithDefect (Z : PSTS) (S : ℕ) : ℝ :=
  ∑ i : Fin 4, dirWeight i * bracket Z S i

lemma smithDefect_eq_weightedTraceDefect (Z : PSTS) (S : ℕ) (hS : 3 ≤ S) :
    smithDefect Z S =
      weightedTraceDefect
        (fun i : Fin 4 => D Z (sideTorus S i) S)
        (fun i : Fin 4 => D Z (sideTorus S i) (2 * S)) := by
  have hpur : ∀ i : Fin 4, bracket Z S i =
      2 * X Z (sideTorus S i) S - X Z (sideTorus S i) (2 * S) := fun i =>
    purity_eq_X Z (sideTorus S i) (sideTorus_entries hS i) hS
  unfold smithDefect weightedTraceDefect traceDefect purityDefect
  apply Finset.sum_congr rfl
  intro i _
  rw [hpur i]
  have h1 : (1 : ℝ) + D Z (sideTorus S i) S = ZS Z (sideTorus S i) S := by
    unfold D; ring
  have h2 : (1 : ℝ) + D Z (sideTorus S i) (2 * S) =
      ZS Z (sideTorus S i) (2 * S) := by
    unfold D; ring
  rw [h1, h2]
  unfold X
  ring

end YM.W20B
