import YM.W2A.Spectral

/-!
# Abstract covariance-decay lemma (Proposition 669 core) and W2A bridge

This file formalizes the Hilbert-space/operator core of Smith's
Proposition 669 (see `research/CORE_REDERIVATION.md` and
`research/E_ROUTES.md` §2.2), compatible with `YM/W2A/Spectral.lean`.

Main objects:
* `TransferOperator H`: a bounded self-adjoint contraction `T` on a complex
  Hilbert space `H` with a unit fixed vector `Ω` (`T Ω = Ω`).
* `inner_Ω_iter`: `⟪Ω, T^n v⟫ = ⟪Ω, v⟫`, so `T^n` preserves `Ω⊥`.
* `covariance_decay_of_norm`: given the norm decay
  `‖T^n v‖ ≤ exp(-m n) ‖v‖` on `Ω⊥`, prove the off-diagonal covariance decay
  `‖⟪f, T^n g⟫‖ ≤ exp(-m n) ‖f‖ ‖g‖` for `f, g ⟂ Ω`.
* `covariance_decay_of_quadratic`: same conclusion from the quadratic-form
  (diagonal) bound `Re ⟪v, T^n v⟫ ≤ exp(-m n) ‖v‖²` on `Ω⊥`; the proof uses
  self-adjointness to convert even iterates `2k` into `‖T^k v‖²`.
* `quadratic_bound_of_dense` and `covariance_decay_of_dense_quadratic`:
  extension from a dense subspace `W` with `closure W = Ω⊥` (the discrete
  analogue of the density step in Proposition 669).
* Bridge theorems for `YM.W2A.SpectralLimitData`:
  `inner_Ω_evolve`, `evolve_mem_orthogonal`, `covariance_decay_of_hasSpectralGap`,
  and `covariance_decay_of_dyadic_bound` (applying W2A's
  `spectral_gap_of_dyadic_bound`).

No `axiom`, no `sorry`.  All declarations are fully proved for arbitrary
complex Hilbert spaces (no finite-dimensional restriction needed).
-/

open scoped InnerProductSpace NNReal
open Filter Topology

namespace YM.W4B

noncomputable section

/-! ## Bounded self-adjoint contraction with unit fixed vector -/

/-- A bounded self-adjoint contraction `T` on a complex Hilbert space, with a
unit vector `Ω` fixed by `T`.  This is the discrete-time transfer operator of
Proposition 669. -/
structure TransferOperator (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] where
  T : H →L[ℂ] H
  selfAdjoint : IsSelfAdjoint T
  contraction : ‖T‖ ≤ 1
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : T Ω = Ω

/-- A bounded self-adjoint contraction semigroup with fixed unit vacuum gives
a discrete `TransferOperator` by taking `T = evolve 1`. -/
def TransferOperator.ofSemigroup {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (S : YM.W2A.PosContractionSemigroup H) (Ω : H) (hΩ : ‖Ω‖ = 1)
    (hfix : S.evolve 1 Ω = Ω) : TransferOperator H where
  T := S.evolve 1
  selfAdjoint := S.selfAdjoint 1
  contraction := S.contraction 1
  Ω := Ω
  Ω_norm := hΩ
  Ω_fixed := hfix

section TransferOperator

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
variable (X : TransferOperator H)

lemma inner_Ω_self : ⟪X.Ω, X.Ω⟫_ℂ = 1 := by
  rw [inner_self_eq_norm_sq_to_K, X.Ω_norm]
  norm_num

/-- Self-adjointness of `X.T` moves the operator from the left inner-product
slot to the right slot. -/
theorem inner_T_mul_left (a b : H) : ⟪X.T a, b⟫_ℂ = ⟪a, X.T b⟫_ℂ := by
  have hAdj : ContinuousLinearMap.adjoint X.T = X.T := X.selfAdjoint.adjoint_eq
  calc ⟪X.T a, b⟫_ℂ = ⟪a, (ContinuousLinearMap.adjoint X.T) b⟫_ℂ :=
        (ContinuousLinearMap.adjoint_inner_right X.T a b).symm
    _ = ⟪a, X.T b⟫_ℂ := by rw [hAdj]

/-- `T` preserves orthogonality to the fixed vector `Ω`. -/
theorem inner_Ω_T (v : H) : ⟪X.Ω, X.T v⟫_ℂ = ⟪X.Ω, v⟫_ℂ := by
  have hAdj : ContinuousLinearMap.adjoint X.T = X.T := X.selfAdjoint.adjoint_eq
  rw [← ContinuousLinearMap.adjoint_inner_left X.T v X.Ω, hAdj, X.Ω_fixed]

theorem perp_T_iff (v : H) : ⟪X.Ω, X.T v⟫_ℂ = 0 ↔ ⟪X.Ω, v⟫_ℂ = 0 := by
  rw [inner_Ω_T X]

/-- `T^n` preserves the inner product with `Ω`. -/
theorem inner_Ω_iter (v : H) (n : ℕ) : ⟪X.Ω, (X.T^[n]) v⟫_ℂ = ⟪X.Ω, v⟫_ℂ := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply' X.T n v, inner_Ω_T X, ih]

/-- Every iterate `T^n` maps `Ω⊥` into `Ω⊥`. -/
theorem perp_iter {v : H} (hv : ⟪X.Ω, v⟫_ℂ = 0) (n : ℕ) :
    ⟪X.Ω, (X.T^[n]) v⟫_ℂ = 0 := by
  rw [inner_Ω_iter X, hv]

/-- `T^n` is symmetric: `⟪T^n a, b⟫ = ⟪a, T^n b⟫`. -/
theorem iter_selfAdjoint_move (a b : H) (k : ℕ) :
    ⟪(X.T^[k]) a, b⟫_ℂ = ⟪a, (X.T^[k]) b⟫_ℂ := by
  induction k generalizing b with
  | zero => rfl
  | succ k ih =>
      rw [Function.iterate_succ_apply' X.T k a, inner_T_mul_left X, ih (X.T b),
        Function.iterate_succ_apply X.T k b]

lemma continuous_iter (n : ℕ) : Continuous (fun v : H => (X.T^[n]) v) := by
  induction n with
  | zero =>
      have hfun : (fun v : H => (X.T^[0]) v) = id := rfl
      rw [hfun]
      exact continuous_id
  | succ n ih =>
      have hfun : (fun v : H => (X.T^[n.succ]) v) = fun v => X.T ((X.T^[n]) v) := by
        funext v
        rw [Function.iterate_succ_apply']
      rw [hfun]
      exact X.T.continuous.comp ih

/-- Norm-squared identity converting the `2k`-th iterate quadratic form into
`‖T^k v‖²`. -/
lemma norm_iter_sq_eq (v : H) (k : ℕ) :
    ‖(X.T^[k]) v‖ ^ 2 = Complex.re ⟪v, (X.T^[2 * k]) v⟫_ℂ := by
  have hiter : (X.T^[2 * k]) v = (X.T^[k]) ((X.T^[k]) v) := by
    rw [show 2 * k = k + k by omega, Function.iterate_add_apply]
  rw [hiter, ← iter_selfAdjoint_move X v ((X.T^[k]) v) k]
  exact (inner_self_eq_norm_sq (𝕜 := ℂ) (x := (X.T^[k]) v)).symm

/-! ## Covariance decay from norm or quadratic-form bounds -/

/--
**Covariance decay from the norm bound**: if `‖T^n v‖ ≤ exp(-m n)‖v‖` for
every `v ⟂ Ω`, then for `f, g ⟂ Ω`,
`‖⟪f, T^n g⟫‖ ≤ exp(-m n) ‖f‖ ‖g‖`.
-/
theorem covariance_decay_of_norm {m : ℝ}
    (hnorm : ∀ (n : ℕ) (v : H), ⟪X.Ω, v⟫_ℂ = 0 →
      ‖(X.T^[n]) v‖ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖)
    {f g : H} (_hf : ⟪X.Ω, f⟫_ℂ = 0) (hg : ⟪X.Ω, g⟫_ℂ = 0) (n : ℕ) :
    ‖⟪f, (X.T^[n]) g⟫_ℂ‖ ≤ Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by
  have h1 : ‖⟪f, (X.T^[n]) g⟫_ℂ‖ ≤ ‖f‖ * ‖(X.T^[n]) g‖ := norm_inner_le_norm f _
  have h2 := hnorm n g hg
  calc ‖⟪f, (X.T^[n]) g⟫_ℂ‖
      ≤ ‖f‖ * ‖(X.T^[n]) g‖ := h1
    _ ≤ ‖f‖ * (Real.exp (-m * (n : ℝ)) * ‖g‖) :=
        mul_le_mul_of_nonneg_left h2 (norm_nonneg f)
    _ = Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by ring

/--
**Covariance decay from the quadratic-form bound**: if
`Re ⟪v, T^n v⟫ ≤ exp(-m n)‖v‖²` for all `v ⟂ Ω` and all `n`, then the
off-diagonal bound `‖⟪f, T^n g⟫‖ ≤ exp(-m n) ‖f‖ ‖g‖` holds for `f, g ⟂ Ω`.
-/
theorem covariance_decay_of_quadratic {m : ℝ}
    (hquad : ∀ (n : ℕ) (v : H), ⟪X.Ω, v⟫_ℂ = 0 →
      Complex.re ⟪v, (X.T^[n]) v⟫_ℂ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖ ^ 2)
    {f g : H} (hf : ⟪X.Ω, f⟫_ℂ = 0) (hg : ⟪X.Ω, g⟫_ℂ = 0) (n : ℕ) :
    ‖⟪f, (X.T^[n]) g⟫_ℂ‖ ≤ Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by
  apply covariance_decay_of_norm X (m := m) ?_ hf hg n
  intro k v hv
  have hq := hquad (2 * k) v hv
  have hsq : ‖(X.T^[k]) v‖ ^ 2 ≤ (Real.exp (-m * (k : ℝ)) * ‖v‖) ^ 2 := by
    rw [norm_iter_sq_eq X v k]
    calc Complex.re ⟪v, (X.T^[2 * k]) v⟫_ℂ
        ≤ Real.exp (-m * ((2 * k : ℕ) : ℝ)) * ‖v‖ ^ 2 := hq
      _ = (Real.exp (-m * (k : ℝ)) * ‖v‖) ^ 2 := by
          have hcast : ((2 * k : ℕ) : ℝ) = 2 * (k : ℝ) := by push_cast; ring
          rw [hcast, mul_pow]
          congr 1
          rw [show -m * (2 * (k : ℝ)) = (-m * (k : ℝ)) + (-m * (k : ℝ)) by ring,
            Real.exp_add]
          ring
  have hleft : 0 ≤ ‖(X.T^[k]) v‖ := norm_nonneg _
  have hright : 0 ≤ Real.exp (-m * (k : ℝ)) * ‖v‖ := by positivity
  nlinarith [hsq, hleft, hright]

/-! ## Dense-subspace extension (Proposition 669 density step) -/

/--
If the quadratic-form bound holds on a complex linear subspace `W` whose
topological closure is `Ω⊥`, then it holds on all of `Ω⊥`.
-/
theorem quadratic_bound_of_dense {m : ℝ} (W : Submodule ℂ H)
    (hW : W.topologicalClosure = (Submodule.span ℂ {X.Ω})ᗮ)
    (hquadW : ∀ (n : ℕ) (v : H), v ∈ W →
      Complex.re ⟪v, (X.T^[n]) v⟫_ℂ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖ ^ 2) (n : ℕ) :
    ∀ v : H, v ∈ (Submodule.span ℂ {X.Ω})ᗮ →
      Complex.re ⟪v, (X.T^[n]) v⟫_ℂ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖ ^ 2 := by
  let S : Set H :=
    {v | Complex.re ⟪v, (X.T^[n]) v⟫_ℂ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖ ^ 2}
  have hclosed : IsClosed S := by
    apply isClosed_le
    · have hinner : Continuous (fun v : H => ⟪v, (X.T^[n]) v⟫_ℂ) :=
        continuous_id.inner (continuous_iter X n)
      exact Complex.continuous_re.comp hinner
    · exact continuous_const.mul (continuous_norm.pow 2)
  have hWsub : (W : Set H) ⊆ S := by
    intro v hv
    exact hquadW n v hv
  have hclosure : (W.topologicalClosure : Set H) ⊆ S :=
    (hclosed.closure_subset_iff).mpr hWsub
  intro v hv
  have hvmem : v ∈ W.topologicalClosure := by
    rw [hW]
    exact hv
  exact hclosure hvmem

/--
Dense-subspace version of `covariance_decay_of_quadratic`: a diagonal
quadratic-form bound on a dense subspace `W` with closure `Ω⊥` implies full
off-diagonal covariance decay on `Ω⊥`.
-/
theorem covariance_decay_of_dense_quadratic {m : ℝ} (W : Submodule ℂ H)
    (hW : W.topologicalClosure = (Submodule.span ℂ {X.Ω})ᗮ)
    (hquadW : ∀ (n : ℕ) (v : H), v ∈ W →
      Complex.re ⟪v, (X.T^[n]) v⟫_ℂ ≤ Real.exp (-m * (n : ℝ)) * ‖v‖ ^ 2)
    {f g : H} (hf : ⟪X.Ω, f⟫_ℂ = 0) (hg : ⟪X.Ω, g⟫_ℂ = 0) (n : ℕ) :
    ‖⟪f, (X.T^[n]) g⟫_ℂ‖ ≤ Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by
  apply covariance_decay_of_quadratic X (m := m) ?_ hf hg n
  intro k v hv
  apply quadratic_bound_of_dense X (m := m) W hW hquadW k v
  exact (YM.W2A.mem_orthogonal_span_singleton X.Ω v).mpr hv

end TransferOperator

/-! ## Bridge to `YM.W2A.SpectralLimitData` -/

section SpectralBridge

open YM.W2A

variable (D : SpectralLimitData)

local instance : NormedAddCommGroup D.H := D.normedAddCommGroup
local instance : InnerProductSpace ℂ D.H := D.innerProductSpace
local instance : CompleteSpace D.H := D.completeSpace

/-- The continuous-time semigroup preserves the inner product with `Ω`. -/
lemma inner_Ω_evolve (t : ℝ≥0) (v : D.H) :
    ⟪D.Ω, D.semigroup.evolve t v⟫_ℂ = ⟪D.Ω, v⟫_ℂ := by
  have hAdj : ContinuousLinearMap.adjoint (D.semigroup.evolve t) = D.semigroup.evolve t :=
    (D.semigroup.selfAdjoint t).adjoint_eq
  rw [← ContinuousLinearMap.adjoint_inner_left (D.semigroup.evolve t) v D.Ω, hAdj,
    D.Ω_fixed t]

/-- The semigroup maps `Ω⊥` into `Ω⊥`. -/
lemma evolve_mem_orthogonal {t : ℝ≥0} {v : D.H}
    (hv : v ∈ (Submodule.span ℂ {D.Ω})ᗮ) :
    D.semigroup.evolve t v ∈ (Submodule.span ℂ {D.Ω})ᗮ := by
  rw [YM.W2A.mem_orthogonal_span_singleton] at hv ⊢
  rw [inner_Ω_evolve D t v, hv]

/--
**Continuous-time covariance decay**: `HasSpectralGapAndSimpleZero D m` implies
`‖⟪f, U(n) g⟫‖ ≤ exp(-m n) ‖f‖ ‖g‖` for `f, g ⟂ Ω`.
-/
theorem covariance_decay_of_hasSpectralGap {m : ℝ}
    (hgap : YM.W2A.HasSpectralGapAndSimpleZero D m)
    {f g : D.H} (_hf : ⟪D.Ω, f⟫_ℂ = 0) (hg : ⟪D.Ω, g⟫_ℂ = 0) (n : ℕ) :
    ‖⟪f, D.semigroup.evolve (n : ℝ≥0) g⟫_ℂ‖ ≤
      Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by
  unfold YM.W2A.HasSpectralGapAndSimpleZero at hgap
  have hg' : g ∈ (Submodule.span ℂ {D.Ω})ᗮ :=
    (YM.W2A.mem_orthogonal_span_singleton D.Ω g).mpr hg
  have hbound := hgap.2.1 g hg' (n : ℝ≥0)
  have h1 : ‖⟪f, D.semigroup.evolve (n : ℝ≥0) g⟫_ℂ‖ ≤
      ‖f‖ * ‖D.semigroup.evolve (n : ℝ≥0) g‖ := norm_inner_le_norm f _
  have h2 : ‖f‖ * ‖D.semigroup.evolve (n : ℝ≥0) g‖ ≤
      ‖f‖ * (Real.exp (-m * (n : ℝ)) * ‖g‖) := by
    apply mul_le_mul_of_nonneg_left _ (norm_nonneg f)
    simpa using hbound
  calc ‖⟪f, D.semigroup.evolve (n : ℝ≥0) g⟫_ℂ‖
      ≤ ‖f‖ * ‖D.semigroup.evolve (n : ℝ≥0) g‖ := h1
    _ ≤ ‖f‖ * (Real.exp (-m * (n : ℝ)) * ‖g‖) := h2
    _ = Real.exp (-m * (n : ℝ)) * ‖f‖ * ‖g‖ := by ring

/-- Applying W2A's dyadic-bound spectral-gap theorem gives covariance decay
directly from `SpectralLimitData`'s dyadic quadratic bound. -/
theorem covariance_decay_of_dyadic_bound
    {f g : D.H} (hf : ⟪D.Ω, f⟫_ℂ = 0) (hg : ⟪D.Ω, g⟫_ℂ = 0) (n : ℕ) :
    ‖⟪f, D.semigroup.evolve (n : ℝ≥0) g⟫_ℂ‖ ≤
      Real.exp (-D.m * (n : ℝ)) * ‖f‖ * ‖g‖ :=
  covariance_decay_of_hasSpectralGap D (YM.W2A.spectral_gap_of_dyadic_bound D) hf hg n

end SpectralBridge

end

end YM.W4B
