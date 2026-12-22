import Mathlib
import YM.W2A.Constants
import YM.W2A.Spectral
import YM.W2A.Definitions
import YM.W2A.Main
import YM.W13A.BlockAlgebra
import YM.W13A.Tower

/-!
# W13A: Interface with W2A One-Cube definitions and spectral gap theorem

This file connects the abstract block-bootstrap algebra (`YM.W13A.BlockAlgebra`,
`YM.W13A.Tower`) to the W2A formalization (`YM.W2A`):

* `abstractBP_iff_BP`: on the subtype of gauge-invariant functions, the
  abstract `AbstractBP` with `(Var, E)` is exactly W2A's `BP`.
* `BP_upward_step_W2A`: Theorem 100(i) stated directly for two W2A
  `CubeData` levels (`BP C0 ϖc` plus an abstract split inequality on
  gauge-invariant functions gives `BP C1 (min (1/C_A) (ϖc/C_B))`).
* `mBP_mono`, `dyadicBound_mono`: monotonicity in the rate parameter.
* `spectral_gap_of_dyadicBound`: W2A's `continuum_limit_gap_mBP`.
* `spectral_gap_tower`, `mass_gap_tower`, `spectral_gap_tower_uniform`,
  `mass_gap_tower_uniform`: compose a `TowerData` (Thm 101 / Cor 102
  constants) with W2A's Def.-44 spectral gap theorem.  The analytic lattice
  bridge `BP ⇒ DyadicBound` is **not** assumed/proved here; it appears as the
  explicit hypothesis `CL.DyadicBound (mBP ... ℓ)`.

No axioms, no `sorry`.
-/

universe u

open MeasureTheory

set_option linter.style.haveILetI false

namespace YM.W13A

open YM.W2A

/-- Variance is nonnegative (integral of a square). -/
lemma Var_nonneg {L : ℕ} {G : Type*} [MeasurableSpace G]
    (μ : MeasureTheory.Measure (Config L G)) (f : Config L G → ℝ) : 0 ≤ Var μ f := by
  unfold Var
  exact MeasureTheory.integral_nonneg (fun U => sq_nonneg _)

/-- On gauge-invariant functions, `AbstractBP` with `(Var, E)` is exactly W2A's
`BP`. -/
lemma abstractBP_iff_BP {G : Type*} [CompactSimpleGroup G] {L n : ℕ}
    (C : CubeData G L n) (ϖ : ℝ) :
    AbstractBP (fun f : {f : Config L G → ℝ // GaugeInvariant f} => Var C.μ f.1)
      (fun f : {f : Config L G → ℝ // GaugeInvariant f} => E C f.1) ϖ ↔
      BP C ϖ := by
  constructor
  · rintro ⟨hpos, h⟩
    refine ⟨hpos, ?_⟩
    intro f hgi _
    exact h ⟨f, hgi⟩
  · rintro ⟨hpos, h⟩
    refine ⟨hpos, ?_⟩
    rintro ⟨f, hgi⟩
    exact h f hgi trivial

/-- **Theorem 100(i) for W2A `CubeData`**: coarse `BP` plus a split inequality
on gauge-invariant function subtypes implies fine `BP` with
`min (1 / C_A) (ϖc / C_B)`. -/
theorem BP_upward_step_W2A {G : Type*} [CompactSimpleGroup G]
    {L0 n0 L1 n1 : ℕ} (C0 : CubeData G L0 n0) (C1 : CubeData G L1 n1)
    {C_A C_B : ℝ} (hCA : 0 < C_A) (hCB : 0 < C_B)
    (R : {f : Config L1 G → ℝ // GaugeInvariant f} →
      {g : Config L0 G → ℝ // GaugeInvariant g})
    (Vblock : {f : Config L1 G → ℝ // GaugeInvariant f} → ℝ)
    (Vdecomp : ∀ f, Var C1.μ f.1 = Vblock f + Var C0.μ (R f).1)
    (Vblock_nonneg : ∀ f, 0 ≤ Vblock f)
    (split : ∀ f, Vblock f / C_A + E C0 (R f).1 / C_B ≤ E C1 f.1)
    {ϖc : ℝ} (hBPc : BP C0 ϖc) :
    BP C1 (min (1 / C_A) (ϖc / C_B)) := by
  let D : SplitData {f : Config L1 G → ℝ // GaugeInvariant f}
      {g : Config L0 G → ℝ // GaugeInvariant g} := {
    C_A := C_A
    C_B := C_B
    hCA := hCA
    hCB := hCB
    Vfine := fun f => Var C1.μ f.1
    Vblock := Vblock
    Vcoarse := fun g => Var C0.μ g.1
    Efine := fun f => E C1 f.1
    Ecoarse := fun g => E C0 g.1
    R := R
    Vdecomp := Vdecomp
    Vblock_nonneg := Vblock_nonneg
    Vcoarse_nonneg := fun g => Var_nonneg C0.μ g.1
    Ecoarse_nonneg := fun g =>
      le_trans (mul_nonneg (le_of_lt hBPc.1) (Var_nonneg C0.μ g.1))
        (hBPc.2 g.1 g.2 trivial)
    split := split }
  have hcoarse : D.CoarseBP ϖc := by
    simpa [SplitData.CoarseBP, D] using (abstractBP_iff_BP C0 ϖc).mpr hBPc
  have hfine : D.FineBP (min (1 / C_A) (ϖc / C_B)) := D.bp_upward_step hcoarse
  have hout := (abstractBP_iff_BP C1 (min (1 / C_A) (ϖc / C_B))).mp ?_
  · exact hout
  · simpa [SplitData.FineBP, D] using hfine

/-- `mBP ϖ ℓ = 16 ϖ / (625 e² ℓ)` is monotone in `ϖ`. -/
lemma mBP_mono {ϖ1 ϖ2 ℓ : ℝ} (hℓ : 0 < ℓ) (h : ϖ1 ≤ ϖ2) :
    mBP ϖ1 ℓ ≤ mBP ϖ2 ℓ := by
  unfold mBP
  apply div_le_div_of_nonneg_right (by linarith)
  have hpos : (0 : ℝ) < 625 * (Real.exp 1) ^ 2 * ℓ := by positivity
  exact le_of_lt hpos

/-- If a Def.-44 limit has `DyadicBound m1` and `m0 ≤ m1`, it has
`DyadicBound m0`. -/
lemma dyadicBound_mono {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {m0 m1 : ℝ} (h : m0 ≤ m1)
    (hbound : CL.DyadicBound m1) : CL.DyadicBound m0 := by
  let := CL.normedAddCommGroup
  let := CL.innerProductSpace
  let := CL.completeSpace
  unfold ContinuumLimitData.DyadicBound
  intro f t ht
  have h1 := hbound f t ht
  have hexp : Real.exp (-m1 * (t : ℝ)) ≤ Real.exp (-m0 * (t : ℝ)) := by
    apply Real.exp_le_exp.mpr
    have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.2
    nlinarith
  have hnorm : 0 ≤ ‖centered CL.Ω (CL.ψ f)‖ ^ 2 := sq_nonneg _
  exact le_trans h1 (mul_le_mul_of_nonneg_right hexp hnorm)

/-- W2A spectral gap theorem: `DyadicBound (mBP ϖ ℓ)` gives
`HasGapAndSimpleZero (mBP ϖ ℓ)`. -/
theorem spectral_gap_of_dyadicBound {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {ϖ ℓ : ℝ}
    (hϖ : 0 < ϖ) (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP ϖ ℓ)) :
    CL.HasGapAndSimpleZero (mBP ϖ ℓ) :=
  YM.W2A.continuum_limit_gap_mBP CL hϖ hℓ hbound

/-- **Tower → W2A spectral gap** (recursive rate): a Def.-44 limit whose
dyadic bound holds at the bootstrap rate `bootRate T.ϖ0 T.CA T.CB K` gets the
spectral gap `mBP (bootRate ...) ℓ`. -/
theorem spectral_gap_tower {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {G : Type*} [CompactSimpleGroup G] {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {ℓ : ℝ} (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ)) :
    CL.HasGapAndSimpleZero (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ) := by
  have hϖ : 0 < bootRate T.ϖ0 T.CA T.CB K := (T.bp_tower K).1
  exact YM.W2A.continuum_limit_gap_mBP CL hϖ hℓ hbound

/-- Mass-gap witness version of `spectral_gap_tower` under nontriviality. -/
theorem mass_gap_tower {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {G : Type*} [CompactSimpleGroup G] {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {ℓ : ℝ} (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ))
    (hnt : CL.Nontrivial) :
    CL.HasMassGapWitness (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ) :=
  YM.W2A.mass_gap_of_nontrivial (spectral_gap_tower T K CL hℓ hbound) hnt

/-- **Tower → W2A spectral gap with Cor 102 constants**: if the dyadic bound
holds at the (larger) bootstrap rate, then the limit has the spectral gap with
the uniform Cor 102 parameter `min ϖ0 (1 / C_A) / Γ`. -/
theorem spectral_gap_tower_uniform {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {CAabs Γ : ℝ} (hCAabs : 0 < CAabs) (hΓ1 : 1 ≤ Γ)
    (hCA_bound : ∀ j ∈ Finset.Icc 1 K, T.CA j ≤ CAabs)
    (hΓ_bound : ∀ j ∈ Finset.Icc 1 K, Gamma T.CB j K ≤ Γ)
    {G : Type*} [CompactSimpleGroup G] {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {ℓ : ℝ} (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ)) :
    CL.HasGapAndSimpleZero (mBP (min T.ϖ0 (1 / CAabs) / Γ) ℓ) := by
  have hminpos : 0 < min T.ϖ0 (1 / CAabs) :=
    lt_min T.hϖ0 (one_div_pos.mpr hCAabs)
  have hΓpos : 0 < Γ := by linarith
  have hϖcor : 0 < min T.ϖ0 (1 / CAabs) / Γ := div_pos hminpos hΓpos
  have hge := bootRate_ge_uniform T K hCAabs hΓ1 hCA_bound hΓ_bound
  have hmle : mBP (min T.ϖ0 (1 / CAabs) / Γ) ℓ ≤
      mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ := mBP_mono hℓ hge
  have hbound' : CL.DyadicBound (mBP (min T.ϖ0 (1 / CAabs) / Γ) ℓ) :=
    dyadicBound_mono CL hmle hbound
  exact YM.W2A.continuum_limit_gap_mBP CL hϖcor hℓ hbound'

/-- Mass-gap witness version with the Cor 102 constants. -/
theorem mass_gap_tower_uniform {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {CAabs Γ : ℝ} (hCAabs : 0 < CAabs) (hΓ1 : 1 ≤ Γ)
    (hCA_bound : ∀ j ∈ Finset.Icc 1 K, T.CA j ≤ CAabs)
    (hΓ_bound : ∀ j ∈ Finset.Icc 1 K, Gamma T.CB j K ≤ Γ)
    {G : Type*} [CompactSimpleGroup G] {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ}
    (CL : ContinuumLimitData G a0 ha0 β) {ℓ : ℝ} (hℓ : 0 < ℓ)
    (hbound : CL.DyadicBound (mBP (bootRate T.ϖ0 T.CA T.CB K) ℓ))
    (hnt : CL.Nontrivial) :
    CL.HasMassGapWitness (mBP (min T.ϖ0 (1 / CAabs) / Γ) ℓ) :=
  YM.W2A.mass_gap_of_nontrivial
    (spectral_gap_tower_uniform T K hCAabs hΓ1 hCA_bound hΓ_bound CL hℓ hbound) hnt

end YM.W13A
