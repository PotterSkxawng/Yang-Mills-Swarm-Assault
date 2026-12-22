import Mathlib
import YM.W11G.PSTSInstance
import YM.W11G.TuningInstance
import YM.W9A.Endgame
import YM.W9A.Target

/-!
# report: Instances of the W9A limit interfaces

Two things are shown here.

1. **Vacuity of `HasLimitBridge`.**  For *every* tuning `T`, the trivial
   one-dimensional Hilbert space `H = ℂ`, identity semigroup, `Ω = 1`,
   `Test = ℂ`, `ψ = id`, `lat = 0`, `latLim = 0` is a valid
   `TuningLimitData` with tuning `T`.  Hence `HasLimitBridge T` (defined in
   `YM/W9A/Target.lean` without any nontriviality/faithfulness condition) is
   inhabited for every tuning; `spectral_gap_of_bridge` applied to it only
   yields the vacuous `Ω⊥ = {0}` statement.  This is documented as a hidden
   vacuity of the W9A interface.
2. **A nontrivial instance.**  We construct a two-dimensional `TuningLimitData`
   with `H = EuclideanSpace ℂ (Fin 2)`, `Ω = e₀`, and the diagonal contraction
   semigroup `diag(1, e^{-2τ})`, using the explicit tuning `ZhalfTuning`.
   It satisfies `Nontrivial`, and `mass_gap_witness` produces an explicit
   nonzero orthogonal vector strictly contracted at every positive time.
-/

namespace YM.W11G

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A
open YM.W2A

/-- The identity contraction semigroup on `ℂ`. -/
noncomputable def trivialSemigroupC : PosContractionSemigroup ℂ where
  evolve := fun _ => ContinuousLinearMap.id ℂ ℂ
  evolve_zero := rfl
  evolve_add := by
    intro s t
    rfl
  contraction := by
    intro t
    simp
  selfAdjoint := by
    intro t
    rw [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
    intro x y
    simp
  positive := by
    intro t
    exact ContinuousLinearMap.isPositive_id
  strong_continuous := by
    intro v
    simpa using continuous_const (y := v)

/-- The trivial (one-dimensional, zero-observable) `TuningLimitData` for any
tuning `T`.  Every `f` is centered to `0`. -/
noncomputable def trivialLimitData (T : Tuning) : TuningLimitData where
  tuning := T
  H := ℂ
  semigroup := trivialSemigroupC
  Ω := 1
  Ω_norm := by simp
  Ω_fixed := by intro t; rfl
  Test := ℂ
  ψ := LinearMap.id
  ψ_dense := denseRange_id
  lat := fun _ _ _ _ => 0
  latLim := fun _ _ _ => 0
  lat_limit_N := by
    intro p f σ
    exact tendsto_const_nhds
  lat_limit_p := by
    intro f σ
    have hcent : centered (1 : ℂ) ((LinearMap.id : ℂ →ₗ[ℂ] ℂ) f) = 0 := by
      simp [centered]
    have hval : Complex.re
        ⟪centered (1 : ℂ) ((LinearMap.id : ℂ →ₗ[ℂ] ℂ) f),
          trivialSemigroupC.evolve (σ : ℝ≥0)
            (centered (1 : ℂ) ((LinearMap.id : ℂ →ₗ[ℂ] ℂ) f))⟫_ℂ = 0 := by
      rw [hcent]
      simp only [trivialSemigroupC, ContinuousLinearMap.id_apply, inner_zero_left,
        Complex.zero_re]
    rw [hval]
    exact tendsto_const_nhds
  lat_bound := by
    apply Filter.Eventually.of_forall
    intro p
    refine ⟨0, ?_⟩
    intro N hN f σ
    simp

/-- `HasLimitBridge T` is provable for every tuning `T` via the trivial
one-dimensional datum: the W9A interface has no nontriviality or faithfulness
condition. -/
theorem hasLimitBridge_of_tuning (T : Tuning) : HasLimitBridge.{0, 0} T :=
  ⟨trivialLimitData T, rfl⟩

/-- The trivial datum is not nontrivial (`H = ℂΩ`). -/
lemma trivialLimitData_not_nontrivial (T : Tuning) :
    ¬ (trivialLimitData T).Nontrivial := by
  change ¬ ∃ v : ℂ, v ∉ Submodule.span ℂ ({(1 : ℂ)} : Set ℂ)
  rintro ⟨v, hv⟩
  exact hv (Submodule.mem_span_singleton.mpr ⟨v, by simp⟩)

/-- Applying W9A's `spectral_gap_of_bridge` to the trivial bridge gives the
vacuous `Ω⊥ = {0}` gap statement. -/
theorem trivial_spectral_gap_of_bridge (T : Tuning) :
    ∃ D : TuningLimitData.{0, 0}, D.tuning = T ∧
      HasSpectralGapAndSimpleZero D.toSpectralLimitData T.gap :=
  spectral_gap_of_bridge T (hasLimitBridge_of_tuning T)

/-! ## A nontrivial two-dimensional `TuningLimitData` -/

abbrev E := EuclideanSpace ℂ (Fin 2)
noncomputable def diagMat (t : ℝ≥0) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal ![1, ((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ)]
noncomputable def diagCLM (t : ℝ≥0) : E →L[ℂ] E :=
  Matrix.toEuclideanCLM (n := Fin 2) (𝕜 := ℂ) (diagMat t)

lemma diagCLM_apply (t : ℝ≥0) (x : E) (i : Fin 2) :
    (diagCLM t x).ofLp i = (diagMat t) i i * x.ofLp i := by
  simp [diagCLM, diagMat, Matrix.mulVec_diagonal]

lemma diagCLM_apply_zero (t : ℝ≥0) (x : E) :
    (diagCLM t x).ofLp 0 = x.ofLp 0 := by
  rw [diagCLM_apply]
  simp [diagMat]

lemma diagCLM_apply_one (t : ℝ≥0) (x : E) :
    (diagCLM t x).ofLp 1 =
      ((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) * x.ofLp 1 := by
  rw [diagCLM_apply]
  simp [diagMat]

lemma diagCLM_zero : diagCLM 0 = ContinuousLinearMap.id ℂ E := by
  apply ContinuousLinearMap.ext
  intro x
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i
  · change (diagCLM 0 x).ofLp 0 = x.ofLp 0
    simp [diagCLM_apply_zero]
  · change (diagCLM 0 x).ofLp 1 = x.ofLp 1
    simp [diagCLM_apply_one, Real.exp_zero]

lemma diagCLM_add (s t : ℝ≥0) :
    diagCLM (s + t) = (diagCLM s).comp (diagCLM t) := by
  apply ContinuousLinearMap.ext
  intro x
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i
  · change (diagCLM (s + t) x).ofLp 0 = ((diagCLM s) ((diagCLM t) x)).ofLp 0
    simp [diagCLM_apply_zero]
  · change (diagCLM (s + t) x).ofLp 1 = ((diagCLM s) ((diagCLM t) x)).ofLp 1
    rw [diagCLM_apply_one, diagCLM_apply_one, diagCLM_apply_one]
    have hcast : ((s + t : ℝ≥0) : ℝ) = (s : ℝ) + (t : ℝ) := by push_cast; rfl
    rw [hcast, mul_add, Real.exp_add]
    push_cast
    ring

lemma diagCLM_norm_le (t : ℝ≥0) : ‖diagCLM t‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound
  · norm_num
  · intro x
    rw [one_mul]
    have hsq : ‖diagCLM t x‖ ^ 2 ≤ ‖x‖ ^ 2 := by
      rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_two,
        Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one]
      have hc : ‖((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ)‖ ≤ 1 := by
        rw [Complex.norm_real, Real.norm_of_nonneg (le_of_lt (Real.exp_pos _))]
        rw [Real.exp_le_one_iff]
        have ht : (0 : ℝ) ≤ (t : ℝ) := t.property
        linarith
      have h0 : ‖x.ofLp 0‖ ^ 2 = ‖x.ofLp 0‖ ^ 2 := rfl
      have hterm : ‖((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) * x.ofLp 1‖ ^ 2 ≤ ‖x.ofLp 1‖ ^ 2 := by
        rw [norm_mul, mul_pow]
        have := pow_le_pow_left₀ (norm_nonneg _) hc 2
        nlinarith [sq_nonneg ‖x.ofLp 1‖]
      linarith
    exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hsq

lemma diagCLM_selfAdjoint (t : ℝ≥0) : IsSelfAdjoint (diagCLM t) := by
  rw [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
  intro x y
  change ⟪diagCLM t x, y⟫_ℂ = ⟪x, diagCLM t y⟫_ℂ
  simp only [PiLp.inner_apply, Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one,
    RCLike.inner_apply, map_mul, Complex.conj_ofReal]
  ring

lemma diagCLM_positive (t : ℝ≥0) : (diagCLM t).IsPositive := by
  rw [ContinuousLinearMap.isPositive_def]
  constructor
  · have h := diagCLM_selfAdjoint t
    rwa [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric] at h
  · intro x
    rw [ContinuousLinearMap.reApplyInnerSelf_apply]
    change (0 : ℝ) ≤ Complex.re ⟪diagCLM t x, x⟫_ℂ
    rw [PiLp.inner_apply, Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one]
    have h0 : 0 ≤ Complex.re ⟪x.ofLp 0, x.ofLp 0⟫_ℂ := by
      rw [inner_self_eq_norm_sq_to_K, sq]
      simp
      positivity
    have h1 : 0 ≤ Complex.re ⟪x.ofLp 1, x.ofLp 1⟫_ℂ := by
      rw [inner_self_eq_norm_sq_to_K, sq]
      simp
      positivity
    have hc : (0 : ℝ) ≤ Real.exp (-2 * (t : ℝ)) := le_of_lt (Real.exp_pos _)
    rw [Complex.add_re, ← smul_eq_mul, inner_smul_left, Complex.conj_ofReal,
      Complex.re_ofReal_mul]
    exact add_nonneg h0 (mul_nonneg hc h1)

noncomputable def diagSemigroup : PosContractionSemigroup E where
  evolve := diagCLM
  evolve_zero := diagCLM_zero
  evolve_add := diagCLM_add
  contraction := diagCLM_norm_le
  selfAdjoint := diagCLM_selfAdjoint
  positive := diagCLM_positive
  strong_continuous := by
    intro v
    have hcoord : Continuous (fun t : ℝ≥0 => (diagCLM t v).ofLp) := by
      apply continuous_pi
      intro i
      fin_cases i
      · change Continuous (fun t : ℝ≥0 => (diagCLM t v).ofLp 0)
        simpa only [diagCLM_apply_zero] using continuous_const (y := v.ofLp 0)
      · change Continuous (fun t : ℝ≥0 => (diagCLM t v).ofLp 1)
        have h1 : (fun t : ℝ≥0 => (diagCLM t v).ofLp 1) =
            fun t : ℝ≥0 => ((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) * v.ofLp 1 := by
          funext t; rw [diagCLM_apply_one]
        rw [h1]
        fun_prop
    have hfun : (fun t : ℝ≥0 => diagCLM t v) =
        fun t : ℝ≥0 => WithLp.toLp 2 ((diagCLM t v).ofLp) := by
      funext t
      exact (WithLp.toLp_ofLp 2 (diagCLM t v)).symm
    rw [hfun]
    exact (PiLp.continuous_toLp (p := 2) (β := fun _ : Fin 2 => ℂ)).comp hcoord

noncomputable def e0 : E :=
  WithLp.toLp 2 (fun i : Fin 2 => if i = 0 then (1 : ℂ) else 0)
noncomputable def e1 : E :=
  WithLp.toLp 2 (fun i : Fin 2 => if i = 1 then (1 : ℂ) else 0)

lemma e0_zero : e0.ofLp 0 = 1 := by simp [e0]
lemma e0_one : e0.ofLp 1 = 0 := by simp [e0]
lemma e1_zero : e1.ofLp 0 = 0 := by simp [e1]
lemma e1_one : e1.ofLp 1 = 1 := by simp [e1]

lemma e0_norm : ‖e0‖ = 1 := by
  have hsq : ‖e0‖ ^ 2 = 1 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, e0_zero, e0_one]
    norm_num
  nlinarith [norm_nonneg e0]

lemma diagSemigroup_fixed_e0 (t : ℝ≥0) :
    diagSemigroup.evolve t e0 = e0 := by
  change diagCLM t e0 = e0
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i
  · change (diagCLM t e0).ofLp 0 = e0.ofLp 0
    rw [diagCLM_apply_zero]
  · change (diagCLM t e0).ofLp 1 = e0.ofLp 1
    simp [diagCLM_apply_one, e0_one]

lemma norm_sq_eq_of_zero_coord (w : E) (hw : w.ofLp 0 = 0) :
    ‖w‖ ^ 2 = ‖w.ofLp 1‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, hw]
  simp

lemma re_inner_self_eq_norm_sq_C (z : ℂ) :
    Complex.re ⟪z, z⟫_ℂ = ‖z‖ ^ 2 := by
  rw [inner_self_eq_norm_sq_to_K, sq]
  simp
  ring

lemma re_inner_diagCLM (w : E) (hw : w.ofLp 0 = 0) (t : ℝ≥0) :
    Complex.re ⟪w, diagCLM t w⟫_ℂ =
      Real.exp (-2 * (t : ℝ)) * ‖w‖ ^ 2 := by
  rw [PiLp.inner_apply, Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one]
  rw [hw, norm_sq_eq_of_zero_coord w hw]
  simp only [inner_zero_left, zero_add]
  have hre : Complex.re ⟪w.ofLp 1, w.ofLp 1⟫_ℂ = ‖w.ofLp 1‖ ^ 2 :=
    re_inner_self_eq_norm_sq_C (w.ofLp 1)
  rw [← smul_eq_mul, inner_smul_right]
  have hsm : Complex.re (((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) *
      ⟪w.ofLp 1, w.ofLp 1⟫_ℂ) =
      Real.exp (-2 * (t : ℝ)) * Complex.re ⟪w.ofLp 1, w.ofLp 1⟫_ℂ := by
    rw [Complex.re_ofReal_mul]
  rw [hsm, hre]

lemma centered_e0_zero (f : E) :
    (centered e0 f).ofLp 0 = 0 := by
  unfold centered
  have hinner : ⟪e0, f⟫_ℂ = f.ofLp 0 := by
    rw [PiLp.inner_apply, Fin.sum_univ_two, e0_zero, e0_one]
    simp [RCLike.inner_apply]
  rw [hinner]
  simp [e0_zero]

lemma re_inner_self_E (w : E) :
    Complex.re ⟪w, w⟫_ℂ = ‖w‖ ^ 2 := by
  rw [inner_self_eq_norm_sq_to_K, sq]
  simp
  ring

lemma gapLog_le_two : gapLog ≤ 2 := by
  unfold gapLog
  have h := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 63 / 32)
  linarith

lemma ZhalfTuning_gap_le_two : ZhalfTuning.gap ≤ 2 := by
  have hgap : ZhalfTuning.gap = gapLog := by
    simp [YM.W9A.Tuning.gap, ZhalfTuning, gapRate]
  rw [hgap]
  exact gapLog_le_two

noncomputable def diagLimitData : TuningLimitData where
  tuning := ZhalfTuning
  H := E
  semigroup := diagSemigroup
  Ω := e0
  Ω_norm := e0_norm
  Ω_fixed := diagSemigroup_fixed_e0
  Test := E
  ψ := LinearMap.id
  ψ_dense := denseRange_id
  lat := fun _ _ f σ =>
    Complex.re ⟪centered e0 ((LinearMap.id : E →ₗ[ℂ] E) f),
      diagSemigroup.evolve (σ : ℝ≥0) (centered e0 ((LinearMap.id : E →ₗ[ℂ] E) f))⟫_ℂ
  latLim := fun _ f σ =>
    Complex.re ⟪centered e0 ((LinearMap.id : E →ₗ[ℂ] E) f),
      diagSemigroup.evolve (σ : ℝ≥0) (centered e0 ((LinearMap.id : E →ₗ[ℂ] E) f))⟫_ℂ
  lat_limit_N := by
    intro p f σ
    exact tendsto_const_nhds
  lat_limit_p := by
    intro f σ
    exact tendsto_const_nhds
  lat_bound := by
    apply Filter.Eventually.of_forall
    intro p
    refine ⟨0, ?_⟩
    intro N hN f σ
    let w : E := centered e0 ((LinearMap.id : E →ₗ[ℂ] E) f)
    have hw0 : w.ofLp 0 = 0 := centered_e0_zero _
    have hls : Complex.re ⟪w, diagSemigroup.evolve (σ : ℝ≥0) w⟫_ℂ =
        Real.exp (-2 * ((σ : ℝ≥0) : ℝ)) * ‖w‖ ^ 2 := by
      change Complex.re ⟪w, diagCLM (σ : ℝ≥0) w⟫_ℂ = _
      exact re_inner_diagCLM w hw0 (σ : ℝ≥0)
    have hl0 : Complex.re ⟪w, diagSemigroup.evolve (0 : ℝ≥0) w⟫_ℂ = ‖w‖ ^ 2 := by
      change Complex.re ⟪w, diagCLM 0 w⟫_ℂ = ‖w‖ ^ 2
      rw [diagCLM_zero]
      exact re_inner_self_E w
    show Complex.re ⟪w, diagSemigroup.evolve (σ : ℝ≥0) w⟫_ℂ ≤
      Real.exp (-(ZhalfTuning.gap) * ((σ : ℝ≥0) : ℝ)) *
        Complex.re ⟪w, diagSemigroup.evolve (0 : ℝ≥0) w⟫_ℂ
    rw [hls, hl0]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg ‖w‖)
    apply Real.exp_le_exp.mpr
    have hσ : (0 : ℝ) ≤ ((σ : ℝ≥0) : ℝ) := by positivity
    have hgap := ZhalfTuning_gap_le_two
    nlinarith

lemma diagLimitData_nontrivial : diagLimitData.Nontrivial := by
  refine ⟨e1, ?_⟩
  change e1 ∉ Submodule.span ℂ ({e0} : Set E)
  intro hmem
  rw [Submodule.mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  have hcoord := congrArg (fun x : E => x.ofLp 1) hc
  simp [e0_one, e1_one] at hcoord

/-- The explicit nonzero orthogonal vector `e₁` is orthogonal to `Ω = e₀`. -/
lemma e1_mem_orthogonal :
    e1 ∈ (Submodule.span ℂ ({e0} : Set E))ᗮ := by
  rw [mem_orthogonal_span_singleton]
  rw [PiLp.inner_apply, Fin.sum_univ_two, e0_zero, e0_one, e1_zero, e1_one]
  simp [RCLike.inner_apply]

lemma e1_norm : ‖e1‖ = 1 := by
  have hsq : ‖e1‖ ^ 2 = 1 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, e1_zero, e1_one]
    norm_num
  nlinarith [norm_nonneg e1]

lemma diagSemigroup_evolve_e1 (t : ℝ≥0) :
    diagSemigroup.evolve t e1 =
      ((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) • e1 := by
  change diagCLM t e1 = _
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i
  · change (diagCLM t e1).ofLp 0 = (((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) • e1).ofLp 0
    simp [diagCLM_apply_zero, e1_zero]
  · change (diagCLM t e1).ofLp 1 = (((Real.exp (-2 * (t : ℝ)) : ℝ) : ℂ) • e1).ofLp 1
    simp [diagCLM_apply_one, e1_one]

lemma norm_evolve_e1 (t : ℝ≥0) :
    ‖diagSemigroup.evolve t e1‖ = Real.exp (-2 * (t : ℝ)) := by
  rw [diagSemigroup_evolve_e1]
  rw [norm_smul, Complex.norm_real, Real.norm_of_nonneg (le_of_lt (Real.exp_pos _)), e1_norm]
  ring

lemma e1_ne_zero : e1 ≠ 0 := by
  intro h
  have h1 := congrArg (fun x : E => x.ofLp 1) h
  simp [e1_one] at h1

/-- Explicit mass-gap witness in the nontrivial limit datum: `e₁` is a nonzero
vector orthogonal to `Ω` whose norm is `e^{-2τ}`, strictly below `1` for every
`τ > 0`. -/
theorem e1_mass_gap_witness :
    e1 ≠ 0 ∧ e1 ∈ (Submodule.span ℂ ({e0} : Set E))ᗮ ∧
      (∀ τ : ℝ≥0, 0 < τ → ‖diagSemigroup.evolve τ e1‖ < ‖e1‖) ∧
      (∀ τ : ℝ≥0, ‖diagSemigroup.evolve τ e1‖ ≤
        Real.exp ((-diagLimitData.tuning.gap) * (τ : ℝ)) * ‖e1‖) := by
  refine ⟨e1_ne_zero, e1_mem_orthogonal, ?_, ?_⟩
  · intro τ hτ
    rw [norm_evolve_e1, e1_norm, Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    nlinarith
  · intro τ
    rw [norm_evolve_e1, e1_norm, mul_one]
    apply Real.exp_le_exp.mpr
    have hτ : (0 : ℝ) ≤ (τ : ℝ) := τ.property
    have hgap : ZhalfTuning.gap ≤ 2 := ZhalfTuning_gap_le_two
    change -2 * (τ : ℝ) ≤ -(ZhalfTuning.gap) * (τ : ℝ)
    nlinarith

/-- The nontrivial `TuningLimitData` has `Nontrivial` and hence the full W9A
endgame theorems `spectral_gap` and `mass_gap_witness` apply non-vacuously. -/
theorem diagLimitData_endgame :
    diagLimitData.Nontrivial ∧
      HasSpectralGapAndSimpleZero diagLimitData.toSpectralLimitData
        diagLimitData.tuning.gap :=
  ⟨diagLimitData_nontrivial, diagLimitData.hasSpectralGapAndSimpleZero_toSpectralLimitData⟩

end YM.W11G
