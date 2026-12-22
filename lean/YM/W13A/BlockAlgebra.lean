import Mathlib

/-!
# W13A: Abstract block-bootstrap algebra (Thm 100)

This file formalizes the abstract algebra behind Theorems 100(i)-(iii) of the
One Cube source (`research/CORE_REDERIVATION.md` §1.8, §2.7):

* `AbstractBP V E ϖ`: the abstract averaged bound `ϖ * V f ≤ E f` for all `f`,
  with `0 < ϖ`.  Here `V` is any "variance" functional and `E` any "energy"
  functional; no probability measure is needed for the algebra.
* `SplitData X Y`: a one-step coarse/fine split inequality
  `S(n',n; C_A, C_B)` together with the variance decomposition
  `Vfine f = Vblock f + Vcoarse (R f)`, nonnegativity of `Vblock`,
  `Vcoarse`, `Ecoarse`, and the split inequality.
* `bp_upward_step` (Thm 100(i)): coarse `BP` with parameter `ϖc` plus
  `S(..; C_A, C_B)` implies fine `BP` with
  `min (1 / C_A) (ϖc / C_B)`.
* `bp_sum_step` (Thm 100(ii)): separate inequalities `(A)` and `(B)` plus
  coarse `BP` imply fine `BP` with `(C_A + C_B / ϖc)⁻¹`.
* `bp_fine_implies_ineqA` (Thm 100(iii)): fine `BP` with `ϖ'` implies
  inequality `(A)` with `C_A = 1 / ϖ'`.

No axioms, no `sorry`.
-/

universe u v

namespace YM.W13A

/-- Abstract averaged bound: a positive parameter `ϖ` with `ϖ * V f ≤ E f`
for every `f`. -/
def AbstractBP {X : Type u} (V E : X → ℝ) (ϖ : ℝ) : Prop :=
  0 < ϖ ∧ ∀ f : X, ϖ * V f ≤ E f

/-- If `BP` holds with parameter `ϖ`, `0 < ϖ' ≤ ϖ`, and `V ≥ 0`, then `BP`
holds with `ϖ'`. -/
theorem AbstractBP.mono {X : Type u} {V E : X → ℝ} {ϖ ϖ' : ℝ}
    (hV : ∀ f : X, 0 ≤ V f) (h : AbstractBP V E ϖ)
    (h0 : 0 < ϖ') (hle : ϖ' ≤ ϖ) : AbstractBP V E ϖ' := by
  refine ⟨h0, fun f => ?_⟩
  have h1 : ϖ' * V f ≤ ϖ * V f := mul_le_mul_of_nonneg_right hle (hV f)
  exact le_trans h1 (h.2 f)

/-- One-step split data: fine functions on `X`, coarse functions on `Y`,
coarse-graining map `R : X → Y`, variance decomposition and the split
inequality `S(n',n; C_A, C_B)`. -/
structure SplitData (X : Type u) (Y : Type v) where
  C_A : ℝ
  C_B : ℝ
  hCA : 0 < C_A
  hCB : 0 < C_B
  Vfine : X → ℝ
  Vblock : X → ℝ
  Vcoarse : Y → ℝ
  Efine : X → ℝ
  Ecoarse : Y → ℝ
  R : X → Y
  Vdecomp : ∀ f, Vfine f = Vblock f + Vcoarse (R f)
  Vblock_nonneg : ∀ f, 0 ≤ Vblock f
  Vcoarse_nonneg : ∀ g, 0 ≤ Vcoarse g
  Ecoarse_nonneg : ∀ g, 0 ≤ Ecoarse g
  split : ∀ f, Vblock f / C_A + Ecoarse (R f) / C_B ≤ Efine f

namespace SplitData

variable {X : Type u} {Y : Type v} (D : SplitData X Y)

/-- The coarse averaged bound `BP_{μ^c}(n, ϖc)`. -/
def CoarseBP (ϖc : ℝ) : Prop :=
  AbstractBP D.Vcoarse D.Ecoarse ϖc

/-- The fine averaged bound `BP_{μ'}(n', ϖ')`. -/
def FineBP (ϖ' : ℝ) : Prop :=
  AbstractBP D.Vfine D.Efine ϖ'

/-- Separate inequality (A): block variance controlled by fine energy. -/
def IneqA (C_A : ℝ) : Prop :=
  ∀ f, D.Vblock f ≤ C_A * D.Efine f

/-- Separate inequality (B): coarse energy controlled by fine energy. -/
def IneqB (C_B : ℝ) : Prop :=
  ∀ f, D.Ecoarse (D.R f) ≤ C_B * D.Efine f

/-- `Vfine` is nonnegative (from the decomposition). -/
lemma Vfine_nonneg (f : X) : 0 ≤ D.Vfine f := by
  rw [D.Vdecomp f]
  exact add_nonneg (D.Vblock_nonneg f) (D.Vcoarse_nonneg (D.R f))

/-- The split inequality implies (A) with constant `C_A`. -/
lemma ineqA_of_split : D.IneqA D.C_A := by
  intro f
  have hsplit := D.split f
  have h1 : D.Vblock f / D.C_A ≤
      D.Vblock f / D.C_A + D.Ecoarse (D.R f) / D.C_B := by
    have h2 : 0 ≤ D.Ecoarse (D.R f) / D.C_B :=
      div_nonneg (D.Ecoarse_nonneg (D.R f)) (le_of_lt D.hCB)
    linarith
  have h3 : D.Vblock f / D.C_A ≤ D.Efine f := le_trans h1 hsplit
  have h4 := mul_le_mul_of_nonneg_right h3 (le_of_lt D.hCA)
  rw [div_mul_cancel₀ _ D.hCA.ne'] at h4
  simpa [mul_comm] using h4

/-- The split inequality implies (B) with constant `C_B`. -/
lemma ineqB_of_split : D.IneqB D.C_B := by
  intro f
  have hsplit := D.split f
  have h1 : D.Ecoarse (D.R f) / D.C_B ≤
      D.Vblock f / D.C_A + D.Ecoarse (D.R f) / D.C_B := by
    have h2 : 0 ≤ D.Vblock f / D.C_A :=
      div_nonneg (D.Vblock_nonneg f) (le_of_lt D.hCA)
    linarith
  have h3 : D.Ecoarse (D.R f) / D.C_B ≤ D.Efine f := le_trans h1 hsplit
  have h4 := mul_le_mul_of_nonneg_right h3 (le_of_lt D.hCB)
  rw [div_mul_cancel₀ _ D.hCB.ne'] at h4
  simpa [mul_comm] using h4

/-- **Theorem 100(i)** (upward step, split form): coarse `BP` with parameter
`ϖc` and split inequality `S(..; C_A, C_B)` imply fine `BP` with
`min (1 / C_A) (ϖc / C_B)`. -/
theorem bp_upward_step {ϖc : ℝ} (hBPc : D.CoarseBP ϖc) :
    D.FineBP (min (1 / D.C_A) (ϖc / D.C_B)) := by
  refine ⟨lt_min (one_div_pos.mpr D.hCA) (div_pos hBPc.1 D.hCB), fun f => ?_⟩
  have h1 : min (1 / D.C_A) (ϖc / D.C_B) * D.Vblock f ≤
      (1 / D.C_A) * D.Vblock f :=
    mul_le_mul_of_nonneg_right (min_le_left _ _) (D.Vblock_nonneg f)
  have h2 : min (1 / D.C_A) (ϖc / D.C_B) * D.Vcoarse (D.R f) ≤
      (ϖc / D.C_B) * D.Vcoarse (D.R f) :=
    mul_le_mul_of_nonneg_right (min_le_right _ _) (D.Vcoarse_nonneg (D.R f))
  have h3 : (ϖc / D.C_B) * D.Vcoarse (D.R f) ≤
      (1 / D.C_B) * D.Ecoarse (D.R f) := by
    have hCBinv : 0 < 1 / D.C_B := one_div_pos.mpr D.hCB
    have hp := hBPc.2 (D.R f)
    calc
      (ϖc / D.C_B) * D.Vcoarse (D.R f)
          = (1 / D.C_B) * (ϖc * D.Vcoarse (D.R f)) := by ring
      _ ≤ (1 / D.C_B) * D.Ecoarse (D.R f) :=
          mul_le_mul_of_nonneg_left hp (le_of_lt hCBinv)
  calc
    min (1 / D.C_A) (ϖc / D.C_B) * D.Vfine f
        = min (1 / D.C_A) (ϖc / D.C_B) * D.Vblock f +
          min (1 / D.C_A) (ϖc / D.C_B) * D.Vcoarse (D.R f) := by
            rw [D.Vdecomp f]; ring
    _ ≤ (1 / D.C_A) * D.Vblock f + (1 / D.C_B) * D.Ecoarse (D.R f) :=
          add_le_add h1 (le_trans h2 h3)
    _ = D.Vblock f / D.C_A + D.Ecoarse (D.R f) / D.C_B := by ring
    _ ≤ D.Efine f := D.split f

/-- **Theorem 100(ii)** (upward step, separate inequalities): if
`Vblock f ≤ C_A E' f`, `Ecoarse (R f) ≤ C_B E' f`, and coarse `BP` holds with
parameter `ϖc`, then fine `BP` holds with `(C_A + C_B / ϖc)⁻¹`. -/
theorem bp_sum_step {ϖc CA CB : ℝ} (hBPc : D.CoarseBP ϖc)
    (hCA : 0 < CA) (hCB : 0 < CB)
    (hA : D.IneqA CA) (hB : D.IneqB CB) :
    D.FineBP (CA + CB / ϖc)⁻¹ := by
  have hsum : 0 < CA + CB / ϖc := by
    have : 0 < CB / ϖc := div_pos hCB hBPc.1
    linarith
  refine ⟨inv_pos.mpr hsum, fun f => ?_⟩
  have hstep1 : D.Vfine f ≤ CA * D.Efine f + (1 / ϖc) * D.Ecoarse (D.R f) := by
    rw [D.Vdecomp f]
    have hVc : D.Vcoarse (D.R f) ≤ (1 / ϖc) * D.Ecoarse (D.R f) := by
      have hp := hBPc.2 (D.R f)
      have hinv : 0 < 1 / ϖc := one_div_pos.mpr hBPc.1
      calc
        D.Vcoarse (D.R f) = (1 / ϖc) * (ϖc * D.Vcoarse (D.R f)) := by
          field_simp [hBPc.1.ne']
        _ ≤ (1 / ϖc) * D.Ecoarse (D.R f) :=
            mul_le_mul_of_nonneg_left hp (le_of_lt hinv)
    exact add_le_add (hA f) hVc
  have hstep2 : (1 / ϖc) * D.Ecoarse (D.R f) ≤ (CB / ϖc) * D.Efine f := by
    have hinv : 0 < 1 / ϖc := one_div_pos.mpr hBPc.1
    have := mul_le_mul_of_nonneg_left (hB f) (le_of_lt hinv)
    calc
      (1 / ϖc) * D.Ecoarse (D.R f) ≤ (1 / ϖc) * (CB * D.Efine f) := this
      _ = (CB / ϖc) * D.Efine f := by ring
  have hbound : D.Vfine f ≤ (CA + CB / ϖc) * D.Efine f := by
    calc
      D.Vfine f ≤ CA * D.Efine f + (1 / ϖc) * D.Ecoarse (D.R f) := hstep1
      _ ≤ CA * D.Efine f + (CB / ϖc) * D.Efine f := by linarith
      _ = (CA + CB / ϖc) * D.Efine f := by ring
  have hmul := mul_le_mul_of_nonneg_left hbound (le_of_lt (inv_pos.mpr hsum))
  rw [← mul_assoc, inv_mul_cancel₀ hsum.ne', one_mul] at hmul
  exact hmul

/-- **Theorem 100(iii)**: fine `BP` with parameter `ϖ'` implies inequality
`(A)` with constant `1 / ϖ'`. -/
theorem bp_fine_implies_ineqA {ϖ' : ℝ} (h : D.FineBP ϖ') :
    D.IneqA (1 / ϖ') := by
  intro f
  have hle : D.Vblock f ≤ D.Vfine f := by
    rw [D.Vdecomp f]
    exact le_add_of_nonneg_right (D.Vcoarse_nonneg (D.R f))
  have hmul : ϖ' * D.Vblock f ≤ D.Efine f :=
    le_trans (mul_le_mul_of_nonneg_left hle (le_of_lt h.1)) (h.2 f)
  have hmul' : D.Vblock f * ϖ' ≤ D.Efine f := by
    rwa [mul_comm] at hmul
  have hdiv : D.Vblock f ≤ D.Efine f / ϖ' := (le_div_iff₀ h.1).mpr hmul'
  calc
    D.Vblock f ≤ D.Efine f / ϖ' := hdiv
    _ = (1 / ϖ') * D.Efine f := by ring

end SplitData

/-- The Theorem 100(ii) rate `(C_A + C_B / ϖc)⁻¹` is no larger than the
Theorem 100(i) rate `min (1 / C_A) (ϖc / C_B)`. -/
lemma sum_rate_le_min_rate {ϖc CA CB : ℝ}
    (hϖ : 0 < ϖc) (hCA : 0 < CA) (hCB : 0 < CB) :
    (CA + CB / ϖc)⁻¹ ≤ min (1 / CA) (ϖc / CB) := by
  have hdivpos : 0 < CB / ϖc := div_pos hCB hϖ
  apply le_min
  · have hle : CA ≤ CA + CB / ϖc := le_add_of_nonneg_right (le_of_lt hdivpos)
    have h := inv_anti₀ hCA hle
    simpa [one_div] using h
  · have hle : CB / ϖc ≤ CA + CB / ϖc := le_add_of_nonneg_left (le_of_lt hCA)
    have h := inv_anti₀ hdivpos hle
    simpa [one_div, inv_div] using h

end YM.W13A
