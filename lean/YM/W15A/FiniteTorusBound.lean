import YM.W15A.RiemannCancellation

/-!
# report: uniform finite-torus canonical smeared-field covariance bound

report Theorem A, Step 2, packaged as a structure plus a proved theorem.
For each cut-off `k` we have a finite site type `ι k`, lattice spacing `a k`,
smeared weights `f k, g k`, pairwise covariance kernel `cov k`, and a
nonnegative separation/profile `s k` with the Theorem-64 pairwise bound

  `‖cov k x y‖ ≤ C (1 + s k x y) exp(-m s k x y)`.

The Riemann volume hypothesis `(a k)^4 |ι k| ≤ V` is the only geometric input.
Then `YM.W15A.CanonicalFiniteTorusFamily.uniform_bound` gives the uniform
bound `C V² F G (1 + 1/m)` independent of `k`, with all `a_k^8` and `|ι k|²`
factors absorbed by the Jacobian cancellation of `RiemannCancellation.lean`.

The remaining geometric/analytic tasks (identifying `s k` with the physical
separation and deriving the decay of the profile in the physical time `τ`)
are deliberately left outside this module.
-/

open scoped BigOperators

set_option linter.style.haveILetI false

namespace YM.W15A

/-- A family of finite-torus canonical-field covariance double sums satisfying
the Theorem-64 pairwise covariance bound, the weight sup-norm bounds, and the
Riemann volume bound. -/
structure CanonicalFiniteTorusFamily where
  ι : ℕ → Type*
  instFintype : ∀ k, Fintype (ι k)
  a : ℕ → ℝ
  ha : ∀ k, 0 < a k
  V : ℝ
  F : ℝ
  G : ℝ
  C : ℝ
  m : ℝ
  hm : 0 < m
  hC : 0 ≤ C
  hV : 0 ≤ V
  hF : 0 ≤ F
  hG : 0 ≤ G
  hvol : ∀ k, (a k) ^ 4 *
    (@Fintype.card (ι k) (instFintype k) : ℝ) ≤ V
  f : ∀ k, ι k → ℂ
  g : ∀ k, ι k → ℂ
  cov : ∀ k, ι k → ι k → ℂ
  s : ∀ k, ι k → ι k → ℝ
  hf : ∀ k x, ‖f k x‖ ≤ F
  hg : ∀ k x, ‖g k x‖ ≤ G
  hs : ∀ k x y, 0 ≤ s k x y
  hcov : ∀ k x y, ‖cov k x y‖ ≤
    C * ((1 + s k x y) * Real.exp (-m * s k x y))

namespace CanonicalFiniteTorusFamily

/-- **Uniform finite-torus bound with Jacobian cancellation.**  The physical
smeared two-point double sum at cut-off `k` is bounded by
`C V² F G (1 + 1/m)`, uniformly in `k`. -/
theorem uniform_bound (D : CanonicalFiniteTorusFamily) (k : ℕ) :
    letI := D.instFintype k
    ‖(D.a k) ^ 8 * ∑ x : D.ι k, ∑ y : D.ι k,
        D.f k x * star (D.g k y) * D.cov k x y‖ ≤
      D.C * D.V ^ 2 * D.F * D.G * (1 + 1 / D.m) := by
  letI := D.instFintype k
  exact canonical_double_sum_bound_profile (D.f k) (D.g k) (D.cov k) (D.s k)
    (D.ha k) D.hm D.hC D.hV D.hF D.hG (D.hvol k)
    (D.hf k) (D.hg k) (D.hs k) (D.hcov k)

/-- Unfolded form with the constants exposed. -/
theorem uniform_bound_unfolded (D : CanonicalFiniteTorusFamily) (k : ℕ) :
    letI := D.instFintype k
    ‖(D.a k) ^ 8 * ∑ x : D.ι k, ∑ y : D.ι k,
        D.f k x * star (D.g k y) * D.cov k x y‖ ≤
      D.C * D.V ^ 2 * D.F * D.G * (1 + 1 / D.m) := by
  exact D.uniform_bound k

end CanonicalFiniteTorusFamily

end YM.W15A
