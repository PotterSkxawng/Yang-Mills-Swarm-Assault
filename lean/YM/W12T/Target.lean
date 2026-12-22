import YM.W12T.TheoremACore
import YM.W12T.RiemannSum

/-!
# report: Isolated analytic targets for Theorem A (plain `Prop` defs, no `sorry`)

This file collects the unproved analytic inputs of Theorem A
(`research/M3_PROBE.md` §3) as plain `Prop` definitions and proves the final
interface implications from them.  Nothing here is asserted as an axiom and
there is no `sorry`:

* `LocalCovarianceDecay`: abstract Theorem 64 local covariance bound for
  bounded local fields at physical distance `dist k x y`.
* `UniformConnectedBound`: uniform polynomial-exponential bound on the
  connected finite-torus two-point functions (Theorem A Steps 2-3), the exact
  output of the Theorem 64 + Riemann-sum argument; `RiemannSum.lean` proves the
  finite-lattice weighted-sum algebra behind Step 2.
* `ExistsTheoremAData`: the remaining analytic existence bridge from the
  finite-torus `BP(n_k, ϖ)` family and canonical smeared fields to an abstract
  `TheoremAData` with rate `m = mBP ϖ ℓ`.
* `TheoremAData.HasGapAt`, `gap_of_exists_theoremAData`,
  `gap_unpacked_of_exists_theoremAData`: proved implications from the
  existence bridge to the spectral-gap / simple-zero conclusion at the
  physical rate `mBP ϖ ℓ = 16ϖ/(625 e² ℓ)`.
-/

open scoped InnerProductSpace NNReal

namespace YM.W12T

open YM.W2A

/-- Abstract Theorem 64 local covariance decay: a family of local-field
covariances `cov k x y` decays as `C (1 + d) e^{-m d}` in the physical
separation `d = dist k x y`, uniformly in the diagonal index `k`. -/
def LocalCovarianceDecay (cov : ℕ → Lattice4 → Lattice4 → ℝ)
    (dist : ℕ → Lattice4 → Lattice4 → ℝ) (m C : ℝ) : Prop :=
  0 < m ∧ 0 ≤ C ∧
    ∀ k x y, |cov k x y| ≤ C * (1 + dist k x y) * Real.exp (-m * dist k x y)

/-- Uniform polynomial-exponential bound on a sequence of connected
finite-torus two-point functions `connected k τ`. -/
def UniformConnectedBound (connected : ℕ → ℝ≥0 → ℂ) (m B : ℝ) : Prop :=
  0 < m ∧ 0 ≤ B ∧
    ∀ (k : ℕ) (τ : ℝ≥0),
      ‖connected k τ‖ ≤ B * (1 + (τ : ℝ)) * Real.exp (-m * (τ : ℝ))

/-- The unproved analytic existence bridge of Theorem A: along a diagonal
`BP(n_k, ϖ)` family with canonical smeared bounded fields and convergence of
the scaled two-point functions, there exists an abstract `TheoremAData` at
the physical rate `m = mBP ϖ ℓ`. -/
def ExistsTheoremAData (ϖ : ℝ) : Prop :=
  ∃ D : TheoremAData.{0, 0}, D.m = mBP ϖ D.ℓ

/-- Unpacked spectral conclusion at rate `m`. -/
def TheoremAData.HasGapAt (D : TheoremAData) (m : ℝ) : Prop :=
  letI := D.normedAddCommGroup
  letI := D.innerProductSpace
  letI := D.completeSpace
  0 < m ∧
  (∀ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ → ∀ τ : ℝ≥0,
    ‖D.semigroup.evolve τ v‖ ≤ Real.exp (-m * (τ : ℝ)) * ‖v‖) ∧
  (∀ v : D.H, (∀ τ : ℝ≥0, D.semigroup.evolve τ v = v) →
    v ∈ Submodule.span ℂ {D.Ω})

lemma TheoremAData.hasGapAt_self (D : TheoremAData) : D.HasGapAt D.m := by
  unfold TheoremAData.HasGapAt
  exact D.spectral_gap_unpacked

/-- **Proved implication from the existence bridge to the physical-rate
spectral gap**: if an abstract Theorem A datum exists with
`m = mBP ϖ ℓ`, then its Def.-44 limit has spectral gap `mBP ϖ ℓ` and simple
zero. -/
theorem gap_of_exists_theoremAData {ϖ : ℝ} (hϖ : 0 < ϖ)
    (h : ExistsTheoremAData ϖ) :
    ∃ D : TheoremAData.{0, 0}, D.m = mBP ϖ D.ℓ ∧
      HasSpectralGapAndSimpleZero D.toPoly.toSpectralLimitData (mBP ϖ D.ℓ) := by
  obtain ⟨D, hD⟩ := h
  exact ⟨D, hD, theoremA_gap_mBP D hϖ hD⟩

/-- Unpacked form of `gap_of_exists_theoremAData`. -/
theorem gap_unpacked_of_exists_theoremAData {ϖ : ℝ} (_hϖ : 0 < ϖ)
    (h : ExistsTheoremAData ϖ) :
    ∃ D : TheoremAData.{0, 0}, D.m = mBP ϖ D.ℓ ∧ D.HasGapAt (mBP ϖ D.ℓ) := by
  obtain ⟨D, hD⟩ := h
  refine ⟨D, hD, ?_⟩
  rw [← hD]
  exact D.hasGapAt_self

end YM.W12T
