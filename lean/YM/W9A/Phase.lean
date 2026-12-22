import Mathlib

/-!
# report: abstract phase-coincidence (variance) lemma (Theorem 14/15, Step 3)

In the passage from `(W)` to Theorem 14(iii), the averaged connected function
dominates the phase-space variance of each smear,
`Var_ν(S_χ(c)) ≤ S̄_c(c; σ) ≤ C e^{-Δ σ}`.  Hence the variance vanishes and,
if the smear is continuous and `ν` has full support, `S_χ(c)` is independent of
`χ`.

This file proves that measure-theoretic step in isolation (no axioms, no
`sorry`).  It does not formalize the identification of smears/Schwinger
functions or Lemma 13.
-/

namespace YM.W9A

open MeasureTheory Filter Topology

/-- Full support of a measure: every nonempty open set has positive measure. -/
def FullSupport {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    (μ : Measure X) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → 0 < μ U

/-- If a nonnegative real `V` satisfies `V ≤ C n` for all `n` and
`C n → 0`, then `V = 0`. -/
lemma eq_zero_of_le_tendsto_zero {V : ℝ} (hV : 0 ≤ V) {C : ℕ → ℝ}
    (hC : Tendsto C atTop (𝓝 0)) (hbound : ∀ n : ℕ, V ≤ C n) : V = 0 := by
  have hle : V ≤ 0 := by
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hC
    filter_upwards with n
    exact hbound n
  exact le_antisymm hle hV

/-- Vanishing variance with a `C n → 0` dominating sequence implies almost-everywhere
constancy. -/
theorem ae_const_of_variance_tendsto_zero {X : Type*} [MeasurableSpace X]
    {μ : Measure X} [IsProbabilityMeasure μ] {S : X → ℝ} {C : ℕ → ℝ}
    (hInt : Integrable (fun x => (S x - ∫ y, S y ∂μ) ^ 2) μ)
    (hC : Tendsto C atTop (𝓝 0))
    (hbound : ∀ n : ℕ,
      ∫ x, (S x - ∫ y, S y ∂μ) ^ 2 ∂μ ≤ C n) :
    S =ᵐ[μ] fun _ => ∫ y, S y ∂μ := by
  let c : ℝ := ∫ y, S y ∂μ
  let f : X → ℝ := fun x => (S x - c) ^ 2
  have hf_nonneg : 0 ≤ f := fun x => sq_nonneg _
  have hvar_zero : ∫ x, (S x - c) ^ 2 ∂μ = 0 :=
    eq_zero_of_le_tendsto_zero (integral_nonneg hf_nonneg) hC (by
      intro n
      simpa [c, f] using hbound n)
  have hae_zero : f =ᵐ[μ] 0 :=
    (integral_eq_zero_iff_of_nonneg hf_nonneg hInt).mp hvar_zero
  filter_upwards [hae_zero] with x hx
  have hx' : (S x - c) ^ 2 = 0 := hx
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp hx')

/-- Continuity + full support + almost-everywhere constancy gives pointwise
constancy. -/
theorem eq_const_of_ae_const_of_continuous {X : Type*} [TopologicalSpace X]
    [MeasurableSpace X] {μ : Measure X} {S : X → ℝ} {c : ℝ}
    (hcont : Continuous S) (hae : S =ᵐ[μ] fun _ => c) (hfs : FullSupport μ) :
    ∀ x, S x = c := by
  intro x
  by_contra hx
  have hne : S x - c ≠ 0 := sub_ne_zero.mpr hx
  have hpos : 0 < |S x - c| := abs_pos.mpr hne
  let U : Set X := {y | |S x - c| / 2 < |S y - c|}
  have hUopen : IsOpen U :=
    isOpen_lt continuous_const (hcont.sub continuous_const).abs
  have hxU : x ∈ U := by
    show |S x - c| / 2 < |S x - c|
    linarith
  have hUpos : 0 < μ U := hfs U hUopen ⟨x, hxU⟩
  have hdiff : {y | S y ≠ c} = {y | ¬ S y = c} := by ext y; simp
  have hμzero : μ {y | S y ≠ c} = 0 := by
    rw [hdiff]
    exact ae_iff.mp hae
  have hsub : U ⊆ {y | S y ≠ c} := by
    intro y hy
    show S y ≠ c
    intro hyc
    have habs0 : |S y - c| = 0 := by simp [hyc]
    have hy' : |S x - c| / 2 < |S y - c| := hy
    rw [habs0] at hy'
    linarith
  have hle : μ U ≤ μ {y | S y ≠ c} := measure_mono hsub
  have hle0 : μ U ≤ 0 := by rwa [hμzero] at hle
  exact (not_lt.mpr hle0) hUpos

/-- Combined phase-coincidence lemma: variance vanishes and the smear is
continuous, so it is constant on all of `X` when `ν` has full support. -/
theorem phase_independent_of_variance_tendsto_zero {X : Type*} [TopologicalSpace X]
    [MeasurableSpace X] {ν : Measure X} [IsProbabilityMeasure ν] {S : X → ℝ}
    {C : ℕ → ℝ}
    (hcont : Continuous S)
    (hfs : FullSupport ν)
    (hInt : Integrable (fun x => (S x - ∫ y, S y ∂ν) ^ 2) ν)
    (hC : Tendsto C atTop (𝓝 0))
    (hbound : ∀ n : ℕ, ∫ x, (S x - ∫ y, S y ∂ν) ^ 2 ∂ν ≤ C n) :
    ∃ c : ℝ, ∀ x, S x = c := by
  refine ⟨∫ y, S y ∂ν, ?_⟩
  exact eq_const_of_ae_const_of_continuous hcont
    (ae_const_of_variance_tendsto_zero hInt hC hbound) hfs

end YM.W9A
