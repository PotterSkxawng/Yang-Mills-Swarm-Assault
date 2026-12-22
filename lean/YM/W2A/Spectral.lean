import Mathlib

/-!
# WP2-A: Abstract semigroup spectral theorem (One Cube core, §3.5)

This file gives a fully proved, self-contained abstract version of the
spectral-gap step of the One Cube core specification
(`research/WP2_STATEMENT_SPEC_CUBE.md` §2.5, §3.5), using the
semigroup encoding `e^{-τH}` recommended in the spec.

Main objects:
* `DyadicMultiple a0 τ` : dyadic rational multiples of `a0`.
* `PosContractionSemigroup H` : strongly continuous positive self-adjoint
  contraction semigroup on a complex Hilbert space.
* `centered Ω x = x - ⟪Ω, x⟫ • Ω`.
* `SpectralLimitData` : Def.-44-style limit data (Hilbert space, semigroup,
  unit fixed vacuum `Ω`, dense linear `ψ` on a complex test space) together
  with the dyadic two-point quadratic-form bound
  `re ⟪centered ψ f, U t (centered ψ f)⟫ ≤ e^{-m t} ‖centered ψ f‖²`.
* `HasSpectralGapAndSimpleZero D m` : The semigroup contracts `Ω⊥` at rate
  `e^{-m τ}` and every fixed vector lies in `ℂΩ`.

Main theorem `spectral_gap_of_dyadic_bound` proves that if `SpectralLimitData`
carries a dyadic bound with constant `m > 0`, then
`HasSpectralGapAndSimpleZero D m`.

No axioms, no `sorry`.
-/

open scoped InnerProductSpace NNReal
open Filter Topology

namespace YM.W2A

/-- Dyadic rational multiples of `a0`: `τ = m * a0 / 2^k` with `m : ℤ`, `k : ℕ`. -/
def DyadicMultiple (a0 τ : ℝ) : Prop :=
  ∃ (m : ℤ) (k : ℕ), τ = (m : ℝ) * a0 / (2 : ℝ) ^ k

/-- A strongly continuous semigroup of positive self-adjoint contractions on a
complex Hilbert space. -/
structure PosContractionSemigroup (H : Type*)
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H] where
  evolve : ℝ≥0 → H →L[ℂ] H
  evolve_zero : evolve 0 = 1
  evolve_add : ∀ s t : ℝ≥0, evolve (s + t) = (evolve s).comp (evolve t)
  contraction : ∀ t : ℝ≥0, ‖evolve t‖ ≤ 1
  selfAdjoint : ∀ t : ℝ≥0, IsSelfAdjoint (evolve t)
  positive : ∀ t : ℝ≥0, (evolve t).IsPositive
  strong_continuous : ∀ v : H, Continuous (fun t : ℝ≥0 => evolve t v)

/-- `H →L[ℂ] H` is the Loewner-ordered ring of bounded operators, so
`0 ≤ T` and `T ≤ 1` are also available; we record the positivity field in the
`IsPositive` form for ease of use. -/
lemma PosContractionSemigroup.zero_le {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (t : ℝ≥0) :
    (0 : H →L[ℂ] H) ≤ S.evolve t := by
  rw [ContinuousLinearMap.le_def]
  simpa using S.positive t

/-- Centered vector `x - ⟪Ω, x⟫ • Ω`. -/
noncomputable def centered {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Ω x : H) : H :=
  x - ⟪Ω, x⟫_ℂ • Ω

lemma centered_sub {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Ω x : H) : centered Ω x = x - ⟪Ω, x⟫_ℂ • Ω := rfl

lemma centered_add {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Ω x y : H) : centered Ω (x + y) = centered Ω x + centered Ω y := by
  simp [centered, inner_add_right, add_smul, sub_eq_add_neg, add_assoc, add_comm, add_left_comm]

lemma centered_smul {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Ω x : H) (c : ℂ) : centered Ω (c • x) = c • centered Ω x := by
  simp [centered, inner_smul_right, smul_sub, smul_smul]

lemma centered_map_zero {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Ω : H) : centered Ω 0 = 0 := by
  simp [centered]

/-- The linear map `ψ f ↦ centered Ω (ψ f)`. -/
noncomputable def centeredMap {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {T : Type*} [AddCommGroup T] [Module ℂ T] (Ω : H) (ψ : T →ₗ[ℂ] H) : T →ₗ[ℂ] H where
  toFun f := centered Ω (ψ f)
  map_add' f g := by
    simp [centered, map_add, inner_add_right, add_smul, sub_eq_add_neg, add_assoc, add_comm,
      add_left_comm]
  map_smul' c f := by
    simp [centered, map_smul, inner_smul_right, smul_sub, smul_smul]

/-- Norm-one vector `Ω` gives `⟪Ω, Ω⟫ = 1`. -/
lemma inner_self_eq_one_of_norm_eq_one {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] {Ω : H} (hΩ : ‖Ω‖ = 1) : ⟪Ω, Ω⟫_ℂ = 1 := by
  rw [inner_self_eq_norm_sq_to_K, hΩ]
  norm_num

/-- `v` is orthogonal to `span{Ω}` iff `⟪Ω, v⟫ = 0`. -/
lemma mem_orthogonal_span_singleton {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] (Ω v : H) :
    v ∈ (Submodule.span ℂ {Ω})ᗮ ↔ ⟪Ω, v⟫_ℂ = 0 := by
  rw [Submodule.mem_orthogonal]
  constructor
  · intro h
    exact h Ω (Submodule.mem_span_singleton.mpr ⟨1, one_smul ℂ Ω⟩)
  · intro h u hu
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hu
    rw [inner_smul_left, h, mul_zero]

/-- A centered vector is orthogonal to `Ω` (and hence to `span{Ω}`). -/
lemma centered_mem_orthogonal {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] {Ω x : H} (hΩ : ‖Ω‖ = 1) :
    centered Ω x ∈ (Submodule.span ℂ {Ω})ᗮ := by
  rw [mem_orthogonal_span_singleton]
  have h : ⟪Ω, centered Ω x⟫_ℂ = ⟪Ω, x⟫_ℂ - ⟪Ω, x⟫_ℂ * ⟪Ω, Ω⟫_ℂ := by
    simp [centered, inner_sub_right, inner_smul_right]
  rw [h, inner_self_eq_one_of_norm_eq_one hΩ, mul_one, sub_self]

/-- Data for the abstract Def.-44 continuum limit with the dyadic two-point
quadratic-form bound.  The hypothesis `bound` is the only analytic input; the
theorem below extracts the spectral gap from it. -/
structure SpectralLimitData where
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  a0 : ℝ
  ha0 : 0 < a0
  m : ℝ
  hm : 0 < m
  bound : ∀ (f : Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    Complex.re ⟪centered Ω (ψ f), semigroup.evolve t (centered Ω (ψ f))⟫_ℂ ≤
      Real.exp (-m * (t : ℝ)) * ‖centered Ω (ψ f)‖ ^ 2

namespace SpectralLimitData

variable (D : SpectralLimitData)

local instance : NormedAddCommGroup D.H := D.normedAddCommGroup
local instance : InnerProductSpace ℂ D.H := D.innerProductSpace
local instance : CompleteSpace D.H := D.completeSpace
local instance : AddCommGroup D.Test := D.addCommGroupTest
local instance : Module ℂ D.Test := D.moduleTest

/-- All `k : ℕ` satisfy `k ≤ 2^k`. -/
lemma nat_le_two_pow : ∀ k : ℕ, k ≤ 2 ^ k
  | 0 => by norm_num
  | k + 1 => by
      have ih := nat_le_two_pow k
      have h1 : (1 : ℕ) ≤ 2 ^ k := Nat.one_le_two_pow
      calc
        k + 1 ≤ 2 ^ k + 1 := by omega
        _ ≤ 2 ^ k + 2 ^ k := by omega
        _ = 2 ^ (k + 1) := by ring

/-- The set of dyadic rational multiples of `a0` is dense in `ℝ≥0`. -/
lemma dyadicMultiple_dense {a0 : ℝ} (ha0 : 0 < a0) :
    Dense {t : ℝ≥0 | DyadicMultiple a0 (t : ℝ)} := by
  rw [Metric.dense_iff]
  intro x r hr
  have hratio : 0 < r / a0 := by positivity
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hratio
  set k : ℕ := N + 1
  have hkpos : (0 : ℝ) < (k : ℝ) := by positivity
  have hk_le_pow : (k : ℝ) ≤ (2 : ℝ) ^ k := by
    exact_mod_cast nat_le_two_pow k
  have hpowpos : (0 : ℝ) < (2 : ℝ) ^ k := by positivity
  have hstep : a0 / (2 : ℝ) ^ k ≤ a0 / (k : ℝ) := by
    apply div_le_div_of_nonneg_left (le_of_lt ha0) hkpos hk_le_pow
  have hstep' : a0 / (k : ℝ) < r := by
    have h1 : a0 * (1 / ((N : ℝ) + 1)) < a0 * (r / a0) :=
      mul_lt_mul_of_pos_left hN ha0
    have h2 : a0 * (r / a0) = r := by field_simp [ha0.ne']
    have h3 : a0 * (1 / ((N : ℝ) + 1)) = a0 / ((N : ℝ) + 1) := by ring
    rw [h3, h2] at h1
    simpa [k] using h1
  have hrk : a0 / (2 : ℝ) ^ k < r := lt_of_le_of_lt hstep hstep'
  -- nearest dyadic floor to x
  let m : ℤ := Int.floor (((x : ℝ) * (2 : ℝ) ^ k) / a0)
  have hx0 : (0 : ℝ) ≤ (x : ℝ) := x.property
  have hm_nonneg : 0 ≤ m := by
    apply Int.floor_nonneg.mpr
    positivity
  let yR : ℝ := (m : ℝ) * a0 / (2 : ℝ) ^ k
  have hyR_nonneg : 0 ≤ yR := by
    apply div_nonneg
    · exact mul_nonneg (by exact_mod_cast hm_nonneg) (le_of_lt ha0)
    · positivity
  let y : ℝ≥0 := ⟨yR, hyR_nonneg⟩
  have hfloor_le : ((m : ℤ) : ℝ) ≤ ((x : ℝ) * (2 : ℝ) ^ k) / a0 := by
    exact Int.floor_le _
  have hlt_floor : ((x : ℝ) * (2 : ℝ) ^ k) / a0 < (m : ℝ) + 1 := by
    exact Int.lt_floor_add_one _
  have hmul := mul_le_mul_of_nonneg_right hfloor_le (by positivity : (0 : ℝ) ≤ a0 / (2 : ℝ) ^ k)
  have hmul' : yR ≤ (x : ℝ) := by
    dsimp [yR]
    field_simp [ha0.ne'] at hmul ⊢
    linarith
  have hx_lt : (x : ℝ) < yR + a0 / (2 : ℝ) ^ k := by
    have htmp := mul_lt_mul_of_pos_right hlt_floor (by positivity : (0 : ℝ) < a0 / (2 : ℝ) ^ k)
    dsimp [yR]
    field_simp [ha0.ne'] at htmp ⊢
    linarith
  have hdistR : |yR - (x : ℝ)| < r := by
    rw [abs_lt]
    constructor <;> linarith
  have hdist : dist y x < r := by
    -- `dist` on `ℝ≥0` is the absolute difference of coercions
    rw [NNReal.dist_eq]
    change |yR - (x : ℝ)| < r
    exact hdistR
  refine ⟨y, ?_⟩
  rw [Set.mem_inter_iff, Metric.mem_ball]
  refine ⟨hdist, ?_⟩
  show DyadicMultiple a0 yR
  exact ⟨m, k, rfl⟩

/-- The dyadic quadratic-form bound extends to all `t : ℝ≥0` for each
generator `centered Ω (ψ f)`. -/
lemma bound_all_time (f : D.Test) (t : ℝ≥0) :
    Complex.re ⟪centered D.Ω (D.ψ f),
      D.semigroup.evolve t (centered D.Ω (D.ψ f))⟫_ℂ ≤
      Real.exp (-D.m * (t : ℝ)) * ‖centered D.Ω (D.ψ f)‖ ^ 2 := by
  let g : D.H := centered D.Ω (D.ψ f)
  let S : Set ℝ≥0 :=
    {t | Complex.re ⟪g, D.semigroup.evolve t g⟫_ℂ ≤
      Real.exp (-D.m * (t : ℝ)) * ‖g‖ ^ 2}
  have hcont_g : Continuous (fun t : ℝ≥0 => D.semigroup.evolve t g) :=
    D.semigroup.strong_continuous g
  have hclosed : IsClosed S := by
    apply isClosed_le
    · have hinner : Continuous (fun t : ℝ≥0 => ⟪g, D.semigroup.evolve t g⟫_ℂ) :=
        continuous_const.inner hcont_g
      exact Complex.continuous_re.comp hinner
    · have hexp_cont : Continuous (fun t : ℝ≥0 => Real.exp (-D.m * (t : ℝ))) :=
        Real.continuous_exp.comp (continuous_const.mul NNReal.continuous_coe)
      exact hexp_cont.mul continuous_const
  have hdense : Dense {t : ℝ≥0 | DyadicMultiple D.a0 (t : ℝ)} :=
    dyadicMultiple_dense D.ha0
  have hsub : {t : ℝ≥0 | DyadicMultiple D.a0 (t : ℝ)} ⊆ S := by
    intro t ht
    exact D.bound f t ht
  have hS : Set.univ ⊆ S := by
    have := (hclosed.closure_subset_iff).mpr hsub
    rwa [hdense.closure_eq] at this
  have ht : t ∈ S := hS (Set.mem_univ t)
  simpa [S, g] using ht

/-- The bound holds for every vector in the range of the centered map. -/
lemma bound_of_mem_range (v : D.H) (hv : v ∈ LinearMap.range (centeredMap D.Ω D.ψ))
    (t : ℝ≥0) :
    Complex.re ⟪v, D.semigroup.evolve t v⟫_ℂ ≤
      Real.exp (-D.m * (t : ℝ)) * ‖v‖ ^ 2 := by
  obtain ⟨f, rfl⟩ := hv
  exact bound_all_time D f t

/-- Orthogonal complement of the range of the centered map is `span{Ω}`. -/
lemma range_centered_orthogonal :
    (LinearMap.range (centeredMap D.Ω D.ψ))ᗮ = Submodule.span ℂ {D.Ω} := by
  apply le_antisymm
  · intro w hw
    have hinner : ∀ f : D.Test, ⟪D.ψ f, centered D.Ω w⟫_ℂ = 0 := by
      intro f
      have hw' : ⟪centered D.Ω (D.ψ f), w⟫_ℂ = 0 := by
        exact (Submodule.mem_orthogonal _ _).mp hw (centered D.Ω (D.ψ f)) ⟨f, rfl⟩
      have hrel : ⟪D.ψ f, w⟫_ℂ = ⟪D.ψ f, D.Ω⟫_ℂ * ⟪D.Ω, w⟫_ℂ := by
        have h1 : ⟪centered D.Ω (D.ψ f), w⟫_ℂ =
            ⟪D.ψ f, w⟫_ℂ - star (⟪D.Ω, D.ψ f⟫_ℂ) * ⟪D.Ω, w⟫_ℂ := by
          simp [centered, inner_sub_left, inner_smul_left]
        rw [h1] at hw'
        have hconj : star (⟪D.Ω, D.ψ f⟫_ℂ) = ⟪D.ψ f, D.Ω⟫_ℂ := by
          simp
        rw [hconj] at hw'
        exact sub_eq_zero.mp hw'
      have h2 : ⟪D.ψ f, centered D.Ω w⟫_ℂ =
          ⟪D.ψ f, w⟫_ℂ - ⟪D.Ω, w⟫_ℂ * ⟪D.ψ f, D.Ω⟫_ℂ := by
        simp [centered, inner_sub_right, inner_smul_right]
      rw [h2, hrel]
      ring
    have hz : centered D.Ω w = 0 :=
      DenseRange.eq_zero_of_inner_right (𝕜 := ℂ) D.ψ_dense hinner
    rw [Submodule.mem_span_singleton]
    refine ⟨⟪D.Ω, w⟫_ℂ, ?_⟩
    have hw_eq : w = ⟪D.Ω, w⟫_ℂ • D.Ω := sub_eq_zero.mp hz
    exact hw_eq.symm
  · rw [Submodule.span_le]
    intro u hu
    rw [Set.mem_singleton_iff] at hu
    subst hu
    show D.Ω ∈ (LinearMap.range (centeredMap D.Ω D.ψ))ᗮ
    rw [Submodule.mem_orthogonal]
    intro v hv
    obtain ⟨f, rfl⟩ := hv
    have h2 : ⟪D.Ω, centered D.Ω (D.ψ f)⟫_ℂ = 0 := by
      have h := centered_mem_orthogonal (Ω := D.Ω) (x := D.ψ f) D.Ω_norm
      exact (Submodule.mem_orthogonal _ _).mp h D.Ω
        (Submodule.mem_span_singleton.mpr ⟨1, one_smul ℂ D.Ω⟩)
    have h1 : ⟪centered D.Ω (D.ψ f), D.Ω⟫_ℂ = 0 := by
      simpa using congrArg star h2
    change ⟪centered D.Ω (D.ψ f), D.Ω⟫_ℂ = 0
    exact h1

/-- The closure of the range of the centered map is the orthogonal complement
of `Ω`. -/
lemma range_centered_closure_eq_orthogonal :
    (LinearMap.range (centeredMap D.Ω D.ψ)).topologicalClosure =
      (Submodule.span ℂ {D.Ω})ᗮ := by
  rw [← Submodule.orthogonal_orthogonal_eq_closure]
  rw [range_centered_orthogonal]

/-- The quadratic-form bound extends by continuity to every `v ⟂ Ω`. -/
lemma bound_all_orthogonal (v : D.H) (hv : v ∈ (Submodule.span ℂ {D.Ω})ᗮ)
    (t : ℝ≥0) :
    Complex.re ⟪v, D.semigroup.evolve t v⟫_ℂ ≤
      Real.exp (-D.m * (t : ℝ)) * ‖v‖ ^ 2 := by
  let S : Set D.H :=
    {v | Complex.re ⟪v, D.semigroup.evolve t v⟫_ℂ ≤
      Real.exp (-D.m * (t : ℝ)) * ‖v‖ ^ 2}
  have hcont_u : Continuous (fun v : D.H => D.semigroup.evolve t v) :=
    (D.semigroup.evolve t).continuous
  have hclosed : IsClosed S := by
    apply isClosed_le
    · have hinner : Continuous (fun v : D.H => ⟪v, D.semigroup.evolve t v⟫_ℂ) :=
        continuous_id.inner hcont_u
      exact Complex.continuous_re.comp hinner
    · exact continuous_const.mul ((continuous_norm.pow 2))
  have hW : (LinearMap.range (centeredMap D.Ω D.ψ) : Set D.H) ⊆ S := by
    intro w hw
    exact bound_of_mem_range D w hw t
  have hclosure : ((LinearMap.range (centeredMap D.Ω D.ψ)).topologicalClosure : Set D.H) ⊆ S :=
    (hclosed.closure_subset_iff).mpr hW
  have hmem : v ∈ (LinearMap.range (centeredMap D.Ω D.ψ)).topologicalClosure := by
    rw [range_centered_closure_eq_orthogonal]
    exact hv
  exact hclosure hmem

/-- From the quadratic-form bound on `Ω⊥` to the operator norm bound. -/
lemma norm_evolve_le (v : D.H) (hv : v ∈ (Submodule.span ℂ {D.Ω})ᗮ) (t : ℝ≥0) :
    ‖D.semigroup.evolve t v‖ ≤ Real.exp (-D.m * (t : ℝ)) * ‖v‖ := by
  let U : ℝ≥0 → D.H →L[ℂ] D.H := D.semigroup.evolve
  have hq : Complex.re ⟪v, U (t + t) v⟫_ℂ ≤
      Real.exp (-D.m * ((t + t : ℝ≥0) : ℝ)) * ‖v‖ ^ 2 :=
    bound_all_orthogonal D v hv (t + t)
  have hinner_eq : ⟪U t v, U t v⟫_ℂ = ⟪v, U (t + t) v⟫_ℂ := by
    calc
      ⟪U t v, U t v⟫_ℂ = ⟪(ContinuousLinearMap.adjoint (U t)) v, U t v⟫_ℂ := by
        rw [(D.semigroup.selfAdjoint t).adjoint_eq]
      _ = ⟪v, U t (U t v)⟫_ℂ := ContinuousLinearMap.adjoint_inner_left (U t) (U t v) v
      _ = ⟪v, U (t + t) v⟫_ℂ := by
        have hcomp : U t (U t v) = U (t + t) v := by
          change D.semigroup.evolve t (D.semigroup.evolve t v) =
            D.semigroup.evolve (t + t) v
          rw [D.semigroup.evolve_add t t]
          rfl
        rw [hcomp]
  have hsq : ‖U t v‖ ^ 2 = Complex.re ⟪v, U (t + t) v⟫_ℂ := by
    rw [← hinner_eq]
    exact (inner_self_eq_norm_sq (𝕜 := ℂ) (x := U t v)).symm
  have hexp : Real.exp (-D.m * ((t + t : ℝ≥0) : ℝ)) =
      (Real.exp (-D.m * (t : ℝ))) ^ 2 := by
    have hcoe : ((t + t : ℝ≥0) : ℝ) = (t : ℝ) + (t : ℝ) := by simp
    rw [hcoe, mul_add, Real.exp_add]
    ring
  have hsq_le : ‖U t v‖ ^ 2 ≤ (Real.exp (-D.m * (t : ℝ)) * ‖v‖) ^ 2 := by
    rw [hsq]
    calc
      Complex.re ⟪v, U (t + t) v⟫_ℂ
          ≤ Real.exp (-D.m * ((t + t : ℝ≥0) : ℝ)) * ‖v‖ ^ 2 := hq
      _ = (Real.exp (-D.m * (t : ℝ)) * ‖v‖) ^ 2 := by rw [hexp]; ring
  have hleft : 0 ≤ ‖U t v‖ := norm_nonneg _
  have hright : 0 ≤ Real.exp (-D.m * (t : ℝ)) * ‖v‖ := by positivity
  nlinarith [hsq_le, hleft, hright]

end SpectralLimitData

/-- `Ω` is a simple zero-energy eigenvalue and the semigroup contracts the
orthogonal complement at rate `e^{-m τ}`. -/
def HasSpectralGapAndSimpleZero (D : SpectralLimitData) (m : ℝ) : Prop :=
  let := D.normedAddCommGroup
  let := D.innerProductSpace
  let := D.completeSpace
  0 < m ∧
  (∀ v : D.H, v ∈ (Submodule.span ℂ {D.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖D.semigroup.evolve τ v‖ ≤ Real.exp (-m * (τ : ℝ)) * ‖v‖) ∧
  (∀ v : D.H, (∀ τ : ℝ≥0, D.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {D.Ω})

/-- **Abstract spectral-gap theorem** (semigroup form of the Def.-44 step):
a dyadic two-point quadratic-form bound for dense centered vectors implies
`HasSpectralGapAndSimpleZero`. -/
theorem spectral_gap_of_dyadic_bound (D : SpectralLimitData) :
    HasSpectralGapAndSimpleZero D D.m := by
  let := D.normedAddCommGroup
  let := D.innerProductSpace
  let := D.completeSpace
  refine ⟨D.hm, ?_, ?_⟩
  · intro v hv τ
    exact SpectralLimitData.norm_evolve_le D v hv τ
  · intro v hv_fixed
    -- w = centered Ω v is still fixed and lies in Ω⊥.
    let w : D.H := centered D.Ω v
    have hw_orth : w ∈ (Submodule.span ℂ {D.Ω})ᗮ :=
      centered_mem_orthogonal (Ω := D.Ω) (x := v) D.Ω_norm
    have hw_fixed : ∀ τ : ℝ≥0, D.semigroup.evolve τ w = w := by
      intro τ
      simp [w, centered, map_sub, map_smul, hv_fixed τ, D.Ω_fixed τ]
    have hle := SpectralLimitData.norm_evolve_le D w hw_orth 1
    rw [hw_fixed 1] at hle
    have hexp_lt : Real.exp (-D.m * ((1 : ℝ≥0) : ℝ)) < 1 := by
      rw [Real.exp_lt_one_iff]
      simp
      linarith [D.hm]
    have hw0 : w = 0 := by
      have hn : ‖w‖ = 0 := by
        by_contra hne
        have hpos : 0 < ‖w‖ := norm_pos_iff.mpr (by simpa using hne)
        nlinarith [hle, hexp_lt, hpos]
      exact norm_eq_zero.mp hn
    rw [Submodule.mem_span_singleton]
    refine ⟨⟪D.Ω, v⟫_ℂ, ?_⟩
    have hv_eq : v = ⟪D.Ω, v⟫_ℂ • D.Ω := sub_eq_zero.mp hw0
    exact hv_eq.symm

/-- Nontriviality: for a unit vacuum, if some vector is outside `ℂΩ`, then
there is a nonzero vector in `Ω⊥`. -/
lemma exists_nonzero_orthogonal_of_not_mem_span {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] {Ω v : H} (hΩ : ‖Ω‖ = 1)
    (hv : v ∉ Submodule.span ℂ {Ω}) :
    ∃ w : H, w ∈ (Submodule.span ℂ {Ω})ᗮ ∧ w ≠ 0 := by
  refine ⟨centered Ω v, centered_mem_orthogonal (Ω := Ω) (x := v) hΩ, ?_⟩
  intro hw
  apply hv
  rw [Submodule.mem_span_singleton]
  have hv_eq : v = ⟪Ω, v⟫_ℂ • Ω := sub_eq_zero.mp hw
  exact ⟨⟪Ω, v⟫_ℂ, hv_eq.symm⟩

end YM.W2A
