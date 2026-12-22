import Mathlib
import YM.W18A.LimitBridge
import YM.W11G.TuningInstance

/-!
# report: Positive (non-vacuous) witness for the refined bridge

We instantiate the refined bridge for the concrete two-sector tuning
`YM.W11G.ZhalfTuning` on `H = EuclideanSpace ℂ (Fin 2)`, with vacuum
`Ω = e₀` and diagonal contraction semigroup `diag(1, exp(-log 2 · τ))`.
The finite-lattice diagrammatic data are the continuum diagonal correlators,
which are exactly the normalized excited transfer trace
`excitedTrace Zhalf (cube 1) (σ+1) / excitedTrace Zhalf (cube 1) 1 = 2^{-σ}`.
This proves that the corrected `HasLimitBridge` is non-vacuous, yields the
W2A spectral-gap theorem, and produces the nontrivial mass-gap witness.

No axioms, no `sorry`.
-/

namespace YM.W18A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A
open YM.W2A
open YM.W11G

abbrev E := EuclideanSpace ℂ (Fin 2)

noncomputable def diagMat (t : ℝ≥0) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal ![1, ((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ)]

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
      ((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ) * x.ofLp 1 := by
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

lemma log2_nonneg : 0 ≤ Real.log 2 := le_of_lt (Real.log_pos (by norm_num))

lemma diagCLM_norm_le (t : ℝ≥0) : ‖diagCLM t‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound
  · norm_num
  · intro x
    rw [one_mul]
    have hsq : ‖diagCLM t x‖ ^ 2 ≤ ‖x‖ ^ 2 := by
      rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_two,
        Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one]
      have hc : ‖((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ)‖ ≤ 1 := by
        rw [Complex.norm_real, Real.norm_of_nonneg (le_of_lt (Real.exp_pos _))]
        rw [Real.exp_le_one_iff]
        have ht : (0 : ℝ) ≤ (t : ℝ) := t.property
        nlinarith [log2_nonneg]
      have hterm : ‖((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ) * x.ofLp 1‖ ^ 2 ≤
          ‖x.ofLp 1‖ ^ 2 := by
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
    have hc : (0 : ℝ) ≤ Real.exp (-(Real.log 2) * (t : ℝ)) := le_of_lt (Real.exp_pos _)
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
            fun t : ℝ≥0 => ((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ) * v.ofLp 1 := by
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

lemma e1_norm : ‖e1‖ = 1 := by
  have hsq : ‖e1‖ ^ 2 = 1 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, e1_zero, e1_one]
    norm_num
  nlinarith [norm_nonneg e1]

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
      Real.exp (-(Real.log 2) * (t : ℝ)) * ‖w‖ ^ 2 := by
  rw [PiLp.inner_apply, Fin.sum_univ_two, diagCLM_apply_zero, diagCLM_apply_one]
  rw [hw, norm_sq_eq_of_zero_coord w hw]
  simp only [inner_zero_left, zero_add]
  have hre : Complex.re ⟪w.ofLp 1, w.ofLp 1⟫_ℂ = ‖w.ofLp 1‖ ^ 2 :=
    re_inner_self_eq_norm_sq_C (w.ofLp 1)
  rw [← smul_eq_mul, inner_smul_right]
  have hsm : Complex.re (((Real.exp (-(Real.log 2) * (t : ℝ)) : ℝ) : ℂ) *
      ⟪w.ofLp 1, w.ofLp 1⟫_ℂ) =
      Real.exp (-(Real.log 2) * (t : ℝ)) * Complex.re ⟪w.ofLp 1, w.ofLp 1⟫_ℂ := by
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

lemma centered_e0_e1 : centered e0 e1 = e1 := by
  unfold centered
  have hinner : ⟪e0, e1⟫_ℂ = 0 := by
    rw [PiLp.inner_apply, Fin.sum_univ_two, e0_zero, e0_one, e1_zero, e1_one]
    simp [RCLike.inner_apply]
  rw [hinner, zero_smul, sub_zero]

lemma e1_not_mem_span_e0 : e1 ∉ Submodule.span ℂ ({e0} : Set E) := by
  intro hmem
  rw [Submodule.mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  have hcoord := congrArg (fun x : E => x.ofLp 1) hc
  simp [e0_one, e1_one] at hcoord

lemma re_inner_self_E (w : E) :
    Complex.re ⟪w, w⟫_ℂ = ‖w‖ ^ 2 := by
  rw [inner_self_eq_norm_sq_to_K, sq]
  simp
  ring

lemma gapLog_le_log2 : gapLog ≤ Real.log 2 := by
  unfold gapLog
  have h : Real.log ((63 : ℝ) / 32) ≤ Real.log 2 :=
    Real.log_le_log (by norm_num) (by norm_num)
  simpa using h

lemma ZhalfTuning_gap_le_log2 : ZhalfTuning.gap ≤ Real.log 2 := by
  have hgap : ZhalfTuning.gap = gapLog := by
    simp [YM.W9A.Tuning.gap, ZhalfTuning, gapRate]
  rw [hgap]
  exact gapLog_le_log2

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
        Real.exp (-(Real.log 2) * ((σ : ℝ≥0) : ℝ)) * ‖w‖ ^ 2 := by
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
    have hgap := ZhalfTuning_gap_le_log2
    nlinarith

lemma diagLimitData_nontrivial : NontrivialLimit diagLimitData := by
  refine ⟨e1, ?_⟩
  change e1 ∉ Submodule.span ℂ ({e0} : Set E)
  exact e1_not_mem_span_e0

lemma diagSmearNonvacuum : SmearNonvacuum diagLimitData e1 := by
  unfold SmearNonvacuum
  change (LinearMap.id : E →ₗ[ℂ] E) e1 ∉ Submodule.span ℂ ({e0} : Set E)
  simpa using e1_not_mem_span_e0

lemma excitedTrace_Zhalf_cube1 (M : ℕ) (hM : 1 ≤ M) :
    excitedTrace Zhalf 1 M = (1 / 2 : ℝ) ^ M := by
  unfold excitedTrace YM.W7A.PSTS.D
  rw [YM.W11G.Zhalf_ZS (YM.W7A.cube 1) hM]
  have harg : YM.W7A.cube 1 0 * YM.W7A.cube 1 1 * YM.W7A.cube 1 2 = 1 := by
    unfold YM.W7A.cube
    norm_num
  rw [harg, pow_one]
  ring

lemma half_pow_eq_exp_log2 (n : ℕ) :
    (1 / 2 : ℝ) ^ n = Real.exp (-(Real.log 2) * (n : ℝ)) := by
  have hrew : -(Real.log 2) * (n : ℝ) = (n : ℝ) * (-(Real.log 2)) := by ring
  rw [hrew, Real.exp_natCast_mul, Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  rw [one_div]

lemma ZhalfTuning_Zsys (p N : ℕ) : ZhalfTuning.Zsys p N = Zhalf := rfl

lemma diag_transfer_nondegenerate (p N : ℕ) :
    0 < excitedTrace (ZhalfTuning.Zsys p N) 1 1 := by
  rw [ZhalfTuning_Zsys, excitedTrace_Zhalf_cube1 1 (by norm_num)]
  norm_num

lemma diag_transfer_realization :
    TransferRealized diagLimitData ZhalfTuning e1 := by
  intro p N σ
  -- left side
  have hleft : diagLimitData.lat p N e1 σ =
      Real.exp (-(Real.log 2) * (σ : ℝ)) := by
    change Complex.re ⟪centered e0 ((LinearMap.id : E →ₗ[ℂ] E) e1),
      diagCLM (σ : ℝ≥0) (centered e0 ((LinearMap.id : E →ₗ[ℂ] E) e1))⟫_ℂ = _
    simp only [LinearMap.id_apply]
    rw [centered_e0_e1]
    have hre := re_inner_diagCLM e1 e1_zero (σ : ℝ≥0)
    simpa [e1_norm] using hre
  -- right side
  have hsq : SmearNormSq diagLimitData e1 = 1 := by
    unfold SmearNormSq
    change ‖centered e0 ((LinearMap.id : E →ₗ[ℂ] E) e1)‖ ^ 2 = 1
    simp only [LinearMap.id_apply]
    rw [centered_e0_e1]
    have h := e1_norm
    rw [h]
    norm_num
  have hratio : excitedTrace (ZhalfTuning.Zsys p N) 1 (σ + 1) /
      excitedTrace (ZhalfTuning.Zsys p N) 1 1 = (1 / 2 : ℝ) ^ σ := by
    rw [ZhalfTuning_Zsys, excitedTrace_Zhalf_cube1 (σ + 1) (by omega),
      excitedTrace_Zhalf_cube1 1 (by norm_num)]
    rw [pow_succ]
    field_simp
  have hratio' : excitedTrace (ZhalfTuning.Zsys p N) 1 (σ + 1) /
      excitedTrace (ZhalfTuning.Zsys p N) 1 1 = Real.exp (-(Real.log 2) * (σ : ℝ)) := by
    rw [hratio, half_pow_eq_exp_log2]
  rw [hsq, one_mul, hratio', hleft]

noncomputable def diagBridge : ConcreteLimitBridge.{0, 0} ZhalfTuning where
  base := diagLimitData
  htuning := rfl
  test := e1
  test_nonvacuum := diagSmearNonvacuum
  transfer_nondegenerate := diag_transfer_nondegenerate
  transfer_realization := diag_transfer_realization
  nontrivial := diagLimitData_nontrivial
  gap_transfer := gapTransfer_of_nontrivial ZhalfTuning diagLimitData rfl
    diagLimitData_nontrivial

/-- The refined bridge is satisfied by the explicit non-vacuous witness. -/
theorem diag_hasLimitBridge : HasLimitBridge.{0, 0} ZhalfTuning :=
  ⟨diagBridge⟩

/-- Corrected implication applied to the explicit witness: the W2A spectral
gap and simple zero hold at the tuning rate. -/
theorem diag_spectral_gap :
    ∃ (D : TuningLimitData.{0, 0}), D.tuning = ZhalfTuning ∧
      HasSpectralGapAndSimpleZero D.toSpectralLimitData ZhalfTuning.gap :=
  spectral_gap_of_bridge ZhalfTuning diag_hasLimitBridge

/-- The nontrivial mass-gap witness obtained from the corrected bridge. -/
theorem diag_mass_gap :
    ∃ (D : TuningLimitData.{0, 0}), D.tuning = ZhalfTuning ∧ 0 < ZhalfTuning.gap ∧
      GapTransfer D ZhalfTuning :=
  bridge_gap_transfer ZhalfTuning diag_hasLimitBridge

end YM.W18A
