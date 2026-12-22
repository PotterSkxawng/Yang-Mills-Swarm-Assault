import Mathlib

/-!
# YM.W31A.OperatorCore

Abstract Hilbert-space core of the averaged exterior-information identity
`(X_avg)` of report (`research/XAVG_RP.md`, Prop. 1) and the boundary-layer /
Fine-Poincaré implication `(BL) + (BP_f) ⇒ (X_avg)` with
`ε_X ≤ C_∂ / (ϖ n')` (report Thm. 2.1).

Everything is stated for real Hilbert spaces with orthogonal projections;
no measure theory is needed for the deterministic algebra.

Main definitions and results:

* `OrthProj`: orthogonal projection on a real Hilbert space.
* `CoarseEmbedding`: isometric embedding `U : Hc →L[ℝ] Hf`.
* `CompressionData`: one cube with projections `P'`, `P_T`, compatibility
  `P' (U (P_T h)) = U (P_T h)`, Markov compression `M = U† P' U`, and
  innovation operator `D = M - P_T`.
* `CubeFamily`: finite family of cubes with `D x`, `S = ∑ D x`,
  `A = ∑ (I - P_T x)`.
* `CubeFamily.S_quad`, `CubeFamily.A_quad`: exact quadratic-form identities
  `⟨F,SF⟩ = ∑ ‖P'_x(U (F-P_T F))‖²`, `⟨F,AF⟩ = ∑ ‖F-P_T F‖²`.
* `CubeFamily.xAvg_iff_quadratic`: `(X_avg)` is equivalent to
  `⟨F,SF⟩ ≤ ε_X ⟨F,AF⟩`.
* `CubeFamily.xAvg_of_BL_and_BP`: `(BL)` with constant `C_∂ n'^3` and
  `(BP_f)` with constant `ϖ > 0` imply `(X_avg)` with
  `ε_X = C_∂ / (ϖ n')`.

No `sorry`, no axioms.
-/

open scoped BigOperators RealInnerProductSpace

namespace YM.W31A

section Basic

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- An orthogonal projection on a real inner product space, represented as a
continuous linear map with `P ∘ P = P` and `P` self-adjoint. -/
structure OrthProj (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H] where
  P : H →L[ℝ] H
  idem : ∀ x, P (P x) = P x
  inner_eq : ∀ x y, ⟪P x, y⟫ = ⟪x, P y⟫

namespace OrthProj

variable (P : OrthProj H)

lemma apply_idem (x : H) : P.P (P.P x) = P.P x := P.idem x

lemma inner_self_nonneg (x : H) : 0 ≤ ⟪x, P.P x⟫ := by
  have h : ⟪x, P.P x⟫ = ⟪P.P x, P.P x⟫ := by
    simpa [P.idem x] using (P.inner_eq x (P.P x)).symm
  rw [h, real_inner_self_eq_norm_sq]
  positivity

lemma inner_apply_eq (x y : H) : ⟪P.P x, P.P y⟫ = ⟪P.P x, y⟫ := by
  rw [P.inner_eq x y, P.inner_eq x (P.P y), P.idem]

lemma inner_sub_apply_eq_zero (x y : H) : ⟪x - P.P x, P.P y⟫ = 0 := by
  rw [inner_sub_left, P.inner_apply_eq x y, ← P.inner_eq x y, sub_self]

lemma apply_sub_apply_inner_eq_zero (x y : H) : ⟪P.P x, y - P.P y⟫ = 0 := by
  rw [inner_sub_right, P.inner_apply_eq x y, sub_self]

lemma inner_apply_eq_norm_sq (x : H) : ⟪x, P.P x⟫ = ‖P.P x‖ ^ 2 := by
  have hz : ⟪x - P.P x, P.P x⟫ = 0 := P.inner_sub_apply_eq_zero x x
  have hh : x = P.P x + (x - P.P x) := by abel
  have h1 : ⟪x, P.P x⟫ = ⟪P.P x + (x - P.P x), P.P x⟫ :=
    congrArg (fun y => ⟪y, P.P x⟫) hh
  calc
    ⟪x, P.P x⟫ = ⟪P.P x + (x - P.P x), P.P x⟫ := h1
    _ = ⟪P.P x, P.P x⟫ + ⟪x - P.P x, P.P x⟫ := by rw [inner_add_left]
    _ = ‖P.P x‖ ^ 2 := by rw [hz, add_zero, real_inner_self_eq_norm_sq]

lemma norm_sq_eq_apply_add_sub (x : H) :
    ‖x‖ ^ 2 = ‖P.P x‖ ^ 2 + ‖x - P.P x‖ ^ 2 := by
  have horth : ⟪P.P x, x - P.P x⟫ = 0 := P.apply_sub_apply_inner_eq_zero x x
  have hx : P.P x + (x - P.P x) = x := by abel
  calc
    ‖x‖ ^ 2 = ‖P.P x + (x - P.P x)‖ ^ 2 := by rw [hx]
    _ = ‖P.P x‖ ^ 2 + 2 * ⟪P.P x, x - P.P x⟫ + ‖x - P.P x‖ ^ 2 :=
      norm_add_sq_real _ _
    _ = ‖P.P x‖ ^ 2 + ‖x - P.P x‖ ^ 2 := by rw [horth]; ring

lemma norm_sub_apply_sq_le (x : H) : ‖x - P.P x‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have h := P.norm_sq_eq_apply_add_sub x
  nlinarith [sq_nonneg ‖P.P x‖]

/-- The complementary orthogonal projection `I - P`. -/
def compl : OrthProj H where
  P := ContinuousLinearMap.id ℝ H - P.P
  idem := by
    intro x
    change (x - P.P x) - P.P (x - P.P x) = x - P.P x
    rw [map_sub, P.idem, sub_self, sub_zero]
  inner_eq := by
    intro x y
    change ⟪x - P.P x, y⟫ = ⟪x, y - P.P y⟫
    rw [inner_sub_left, inner_sub_right, P.inner_eq x y]

lemma compl_apply (x : H) : P.compl.P x = x - P.P x := rfl

lemma apply_compl_apply_eq_zero (x : H) : P.P (P.compl.P x) = 0 := by
  change P.P (x - P.P x) = 0
  rw [map_sub, P.idem, sub_self]

lemma compl_apply_apply_eq_zero (x : H) : P.compl.P (P.P x) = 0 := by
  change P.P x - P.P (P.P x) = 0
  rw [P.idem, sub_self]

lemma compl_quad (x : H) : ⟪x, P.compl.P x⟫ = ‖P.compl.P x‖ ^ 2 := by
  have horth : ⟪P.P x, P.compl.P x⟫ = 0 := by
    have h := P.apply_sub_apply_inner_eq_zero x x
    simpa [compl_apply] using h
  have hx : P.P x + P.compl.P x = x := by
    change P.P x + (x - P.P x) = x
    abel
  have h1 : ⟪x, P.compl.P x⟫ = ⟪P.P x + P.compl.P x, P.compl.P x⟫ :=
    congrArg (fun y => ⟪y, P.compl.P x⟫) hx.symm
  calc
    ⟪x, P.compl.P x⟫ = ⟪P.P x + P.compl.P x, P.compl.P x⟫ := h1
    _ = ⟪P.P x, P.compl.P x⟫ + ⟪P.compl.P x, P.compl.P x⟫ := by rw [inner_add_left]
    _ = ‖P.compl.P x‖ ^ 2 := by rw [horth, zero_add, real_inner_self_eq_norm_sq]

end OrthProj

/-- A linear isometric embedding `U : Hc →L[ℝ] Hf` ("coarse functions as fine
functions"). -/
structure CoarseEmbedding (Hc Hf : Type*) [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc]
    [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] where
  U : Hc →L[ℝ] Hf
  inner_map : ∀ x y, ⟪U x, U y⟫ = ⟪x, y⟫

namespace CoarseEmbedding

variable {Hc Hf : Type*} [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc]
  [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf]

lemma norm_map (E : CoarseEmbedding Hc Hf) (x : Hc) : ‖E.U x‖ = ‖x‖ := by
  have hs : ‖E.U x‖ ^ 2 = ‖x‖ ^ 2 := by
    simpa [real_inner_self_eq_norm_sq] using E.inner_map x x
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hs

end CoarseEmbedding

end Basic

section Hilbert

variable {Hc Hf : Type*} [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
  [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf]

/-- Data for one fine cube `x`: an isometric coarse embedding `U`, a fine cube
exterior projection `P'`, a coarse outside-`T(x)` projection `P_T`, and the
compatibility that coarse exterior functions are fine exterior measurable. -/
structure CompressionData (Hc Hf : Type*) [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc]
    [CompleteSpace Hc] [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf] where
  emb : CoarseEmbedding Hc Hf
  P' : OrthProj Hf
  PT : OrthProj Hc
  compat : ∀ h : Hc, P'.P (emb.U (PT.P h)) = emb.U (PT.P h)

namespace CompressionData

variable (C : CompressionData Hc Hf)

lemma U_adjoint_U (x : Hc) : C.emb.U.adjoint (C.emb.U x) = x := by
  refine ext_inner_left ℝ (fun v => ?_)
  rw [ContinuousLinearMap.adjoint_inner_right]
  exact C.emb.inner_map v x

/-- The fine cube heat-bath followed by coarse-graining: `M = U† P' U`. -/
noncomputable def M : Hc →L[ℝ] Hc :=
  C.emb.U.adjoint.comp (C.P'.P.comp C.emb.U)

lemma M_apply (h : Hc) : C.M h = C.emb.U.adjoint (C.P'.P (C.emb.U h)) := rfl

lemma M_selfAdjoint (x y : Hc) : ⟪C.M x, y⟫ = ⟪x, C.M y⟫ := by
  rw [M_apply, M_apply, ContinuousLinearMap.adjoint_inner_left, C.P'.inner_eq,
    ← ContinuousLinearMap.adjoint_inner_right C.emb.U x (C.P'.P (C.emb.U y))]

lemma M_PT (h : Hc) : C.M (C.PT.P h) = C.PT.P h := by
  rw [M_apply, C.compat h, C.U_adjoint_U]

lemma PT_M (h : Hc) : C.PT.P (C.M h) = C.PT.P h := by
  refine ext_inner_left ℝ (fun v => ?_)
  rw [← C.PT.inner_eq v (C.M h), ← C.M_selfAdjoint (C.PT.P v) h, C.M_PT v,
    C.PT.inner_eq]

lemma M_quad (h : Hc) : ⟪h, C.M h⟫ = ‖C.P'.P (C.emb.U h)‖ ^ 2 := by
  rw [M_apply, ContinuousLinearMap.adjoint_inner_right C.emb.U h (C.P'.P (C.emb.U h))]
  exact C.P'.inner_apply_eq_norm_sq (C.emb.U h)

/-- Innovation operator `D = M - P_T = (I-P_T) M (I-P_T)`. -/
noncomputable def D : Hc →L[ℝ] Hc := C.M - C.PT.P

lemma D_apply (h : Hc) : C.D h = C.M h - C.PT.P h := rfl

lemma D_eq_sandwich (h : Hc) :
    C.D h = C.PT.compl.P (C.M (C.PT.compl.P h)) := by
  have hM_split : C.M (C.PT.compl.P h) = C.M h - C.PT.P h := by
    change C.M (h - C.PT.P h) = C.M h - C.PT.P h
    rw [map_sub, C.M_PT]
  have hzero : C.PT.P (C.M h - C.PT.P h) = 0 := by
    rw [map_sub, C.PT_M, C.PT.idem, sub_self]
  change C.M h - C.PT.P h = C.M (C.PT.compl.P h) - C.PT.P (C.M (C.PT.compl.P h))
  rw [hM_split, hzero, sub_zero]

lemma D_selfAdjoint (x y : Hc) : ⟪C.D x, y⟫ = ⟪x, C.D y⟫ := by
  change ⟪C.M x - C.PT.P x, y⟫ = ⟪x, C.M y - C.PT.P y⟫
  rw [inner_sub_left, inner_sub_right, C.M_selfAdjoint, C.PT.inner_eq]

lemma D_quad (h : Hc) :
    ⟪h, C.D h⟫ = ‖C.P'.P (C.emb.U (C.PT.compl.P h))‖ ^ 2 := by
  have hU_split : C.emb.U h =
      C.emb.U (C.PT.P h) + C.emb.U (C.PT.compl.P h) := by
    have hh : h = C.PT.P h + C.PT.compl.P h := by
      change h = C.PT.P h + (h - C.PT.P h); abel
    simpa [map_add] using congrArg C.emb.U hh
  have hP'_split : C.P'.P (C.emb.U h) =
      C.emb.U (C.PT.P h) + C.P'.P (C.emb.U (C.PT.compl.P h)) := by
    conv_lhs => rw [hU_split]
    rw [map_add, C.compat h]
  have horth : ⟪C.emb.U (C.PT.P h), C.P'.P (C.emb.U (C.PT.compl.P h))⟫ = 0 := by
    calc
      ⟪C.emb.U (C.PT.P h), C.P'.P (C.emb.U (C.PT.compl.P h))⟫
          = ⟪C.P'.P (C.emb.U (C.PT.P h)), C.emb.U (C.PT.compl.P h)⟫ := by
            rw [C.P'.inner_eq]
      _ = ⟪C.emb.U (C.PT.P h), C.emb.U (C.PT.compl.P h)⟫ := by rw [C.compat h]
      _ = ⟪C.PT.P h, C.PT.compl.P h⟫ := by rw [C.emb.inner_map]
      _ = 0 := by
        have h0 : ⟪C.PT.P h, h - C.PT.P h⟫ = 0 := C.PT.apply_sub_apply_inner_eq_zero h h
        simpa [OrthProj.compl_apply] using h0
  have hnorm_split : ‖C.P'.P (C.emb.U h)‖ ^ 2 =
      ‖C.emb.U (C.PT.P h)‖ ^ 2 + ‖C.P'.P (C.emb.U (C.PT.compl.P h))‖ ^ 2 := by
    rw [hP'_split, norm_add_sq_real, horth]
    ring
  have hUPT : ‖C.emb.U (C.PT.P h)‖ ^ 2 = ‖C.PT.P h‖ ^ 2 := by
    rw [C.emb.norm_map]
  change ⟪h, C.M h - C.PT.P h⟫ = _
  rw [inner_sub_right, C.M_quad, C.PT.inner_apply_eq_norm_sq, hnorm_split, hUPT]
  ring

end CompressionData

/-- A finite family of cubes with a compatible exterior-projection system. -/
structure CubeFamily (ι Hc Hf : Type*) [Fintype ι]
    [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
    [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf] where
  emb : CoarseEmbedding Hc Hf
  P' : ι → OrthProj Hf
  PT : ι → OrthProj Hc
  compat : ∀ x h, (P' x).P (emb.U ((PT x).P h)) = emb.U ((PT x).P h)

namespace CubeFamily

variable {ι Hc Hf : Type*} [Fintype ι]
  [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
  [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf]
  (F : CubeFamily ι Hc Hf)

/-- Single-cube compression data at cube `x`. -/
noncomputable def cube (x : ι) : CompressionData Hc Hf where
  emb := F.emb
  P' := F.P' x
  PT := F.PT x
  compat := F.compat x

/-- `M_x = U† P'_x U`. -/
noncomputable def M (x : ι) : Hc →L[ℝ] Hc := (F.cube x).M

/-- `D_x = M_x - P_{T(x)}`. -/
noncomputable def D (x : ι) : Hc →L[ℝ] Hc := (F.cube x).D

/-- `S = ∑_x D_x`. -/
noncomputable def S : Hc →L[ℝ] Hc := ∑ x, F.D x

/-- `A = ∑_x (I - P_{T(x)})`. -/
noncomputable def A : Hc →L[ℝ] Hc := ∑ x, (F.PT x).compl.P

/-- Coarse innovation `g_x(F) = (I - P_{T(x)}) F`. -/
noncomputable def g (x : ι) (Fc : Hc) : Hc := (F.PT x).compl.P Fc

lemma g_eq (x : ι) (Fc : Hc) : F.g x Fc = Fc - (F.PT x).P Fc := rfl

/-- Quadratic-form identity `⟨F,SF⟩ = ∑_x ‖P'_x(g_x(F)∘c)‖²`. -/
lemma S_quad (Fc : Hc) :
    ⟪Fc, F.S Fc⟫ = ∑ x, ‖(F.P' x).P (F.emb.U (F.g x Fc))‖ ^ 2 := by
  unfold CubeFamily.S
  rw [sum_apply, inner_sum]
  apply Finset.sum_congr rfl
  intro x _
  exact (F.cube x).D_quad Fc

/-- Quadratic-form identity `⟨F,AF⟩ = ∑_x ‖g_x(F)‖²`. -/
lemma A_quad (Fc : Hc) :
    ⟪Fc, F.A Fc⟫ = ∑ x, ‖F.g x Fc‖ ^ 2 := by
  unfold CubeFamily.A CubeFamily.g
  rw [sum_apply, inner_sum]
  apply Finset.sum_congr rfl
  intro x _
  exact (F.PT x).compl_quad Fc

/-- Averaged exterior-information inequality `(X_avg)` with constant `ε_X`. -/
def XAvg (ε : ℝ) : Prop :=
  ∀ Fc : Hc, ∑ x, ‖(F.P' x).P (F.emb.U (F.g x Fc))‖ ^ 2
    ≤ ε * ∑ x, ‖F.g x Fc‖ ^ 2

/-- `(X_avg)` is exactly the quadratic-form operator inequality
`S ≤ ε_X A`. -/
lemma xAvg_iff_quadratic (ε : ℝ) :
    F.XAvg ε ↔ ∀ Fc : Hc, ⟪Fc, F.S Fc⟫ ≤ ε * ⟪Fc, F.A Fc⟫ := by
  constructor
  · intro h Fc
    simpa [F.S_quad Fc, F.A_quad Fc] using h Fc
  · intro h Fc
    simpa [F.S_quad Fc, F.A_quad Fc] using h Fc

/-- `(BL) + (BP_f) ⇒ (X_avg)` with `ε_X = C_∂ / (ϖ n')` (report Thm. 2.1). -/
theorem xAvg_of_BL_and_BP {n' ϖ Cdel : ℝ} (hn' : 0 < n') (hϖ : 0 < ϖ)
    (hCdel : 0 ≤ Cdel)
    (hBL : ∀ Fc : Hc, ⟪Fc, F.S Fc⟫ ≤ Cdel * n' ^ 3 * ‖Fc‖ ^ 2)
    (hBP : ∀ Fc : Hc, ϖ * ‖Fc‖ ^ 2 ≤ (1 / n' ^ 4) * ∑ x, ‖F.g x Fc‖ ^ 2) :
    F.XAvg (Cdel / (ϖ * n')) := by
  intro Fc
  have hBP' : ϖ * n' ^ 4 * ‖Fc‖ ^ 2 ≤ ∑ x, ‖F.g x Fc‖ ^ 2 := by
    have hmul := mul_le_mul_of_nonneg_left (hBP Fc) (le_of_lt (pow_pos hn' 4))
    have hR : n' ^ 4 * ((1 / n' ^ 4) * ∑ x, ‖F.g x Fc‖ ^ 2)
        = ∑ x, ‖F.g x Fc‖ ^ 2 := by
      have hn0 : n' ^ 4 ≠ 0 := by positivity
      field_simp
    rw [hR] at hmul
    nlinarith [hmul]
  have hfactor : 0 ≤ Cdel / (ϖ * n') :=
    div_nonneg hCdel (le_of_lt (mul_pos hϖ hn'))
  have hmul2 := mul_le_mul_of_nonneg_left hBP' hfactor
  have heq : (Cdel / (ϖ * n')) * (ϖ * n' ^ 4 * ‖Fc‖ ^ 2)
      = Cdel * n' ^ 3 * ‖Fc‖ ^ 2 := by
    have hϖ0 : ϖ ≠ 0 := ne_of_gt hϖ
    have hn0 : n' ≠ 0 := ne_of_gt hn'
    field_simp
  rw [heq] at hmul2
  rw [← F.S_quad Fc]
  exact le_trans (hBL Fc) hmul2

end CubeFamily

end Hilbert

end YM.W31A
