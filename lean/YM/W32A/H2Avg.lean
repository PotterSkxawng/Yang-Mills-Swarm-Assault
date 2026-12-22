import YM.W13A.Tower

/-!
# W32A.H2Avg - averaged H2 split theorem, BL→X_avg, dyadic product convergence

This file formalizes the algebraic core of

* `H2_LINKED_CLUSTER` Theorem 3.1:
  `(F) + (X_avg) + (D) ⇒ S(n',n; C_A, C_B)` with
  `η = √(R ε_X C_F) / n'^2`,
  `C_A = C_F / (1 - η)`, `C_B = 1 / (1 - ε_X - η)`;
* `XAVG_RP` Proposition 1 / Theorem 2.1:
  the operator identity `D_x = Q P_x Q - P_T`, the equivalence
  `(X_avg) ↔ ∑⟨F,D_x F⟩ ≤ ε_X ∑‖(1-P_T)F‖²`, and
  `(BL) + (BP_f) ⇒ (X_avg)` with `ε_X = C_∂ / (ϖ n')` (p = 1);
* dyadic tail-product bounds and convergence of `∏_j C_{B,j}` for the
  `1 + K/√n` and `1 + K/n` shapes, plus the `W13A.TowerData` corollary.

The model is the standard abstract real Hilbert-space model of this campaign:
`H` is the fine `L²` space, `Q` the coarse conditional expectation, `P x`
the fine exterior conditional expectation, `PT x` the coarse conditional
expectation outside `T(x)`.  No probability space is needed for the algebra.

No axioms, no `sorry`.
-/

open scoped InnerProductSpace

namespace YM.W32A

universe u v

/-! ## 1. Orthogonal projections -/

/-- An orthogonal projection on a real inner product space: a self-adjoint
idempotent linear map. -/
structure OrthProj (H : Type u) [NormedAddCommGroup H] [InnerProductSpace ℝ H] where
  toLin : H →ₗ[ℝ] H
  idem : ∀ x : H, toLin (toLin x) = toLin x
  symm : ∀ x y : H, ⟪toLin x, y⟫_ℝ = ⟪x, toLin y⟫_ℝ

instance {H : Type u} [NormedAddCommGroup H] [InnerProductSpace ℝ H] :
    CoeFun (OrthProj H) (fun _ => H → H) :=
  ⟨fun P => P.toLin⟩

namespace OrthProj

variable {H : Type u} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

lemma apply_add (P : OrthProj H) (x y : H) : P (x + y) = P x + P y :=
  P.toLin.map_add x y

lemma apply_sub (P : OrthProj H) (x y : H) : P (x - y) = P x - P y :=
  P.toLin.map_sub x y

lemma apply_zero (P : OrthProj H) : P 0 = 0 := P.toLin.map_zero

@[simp]
lemma apply_idem (P : OrthProj H) (x : H) : P (P x) = P x := P.idem x

lemma apply_symm (P : OrthProj H) (x y : H) :
    ⟪P x, y⟫_ℝ = ⟪x, P y⟫_ℝ := P.symm x y

lemma inner_eq_norm_sq (P : OrthProj H) (x : H) :
    ⟪x, P x⟫_ℝ = ‖P x‖ ^ 2 := by
  calc
    ⟪x, P x⟫_ℝ = ⟪x, P (P x)⟫_ℝ := by rw [P.apply_idem]
    _ = ⟪P x, P x⟫_ℝ := (P.apply_symm x (P x)).symm
    _ = ‖P x‖ ^ 2 := real_inner_self_eq_norm_sq (P x)

lemma sub_orth (P : OrthProj H) (x y : H) :
    ⟪x - P x, P y⟫_ℝ = 0 := by
  have h : ⟪P x, P y⟫_ℝ = ⟪x, P y⟫_ℝ := by
    calc
      ⟪P x, P y⟫_ℝ = ⟪x, P (P y)⟫_ℝ := P.apply_symm x (P y)
      _ = ⟪x, P y⟫_ℝ := by rw [P.apply_idem y]
  rw [inner_sub_left, h, sub_self]

lemma inner_sub_orth (P : OrthProj H) (x y : H) :
    ⟪P y, x - P x⟫_ℝ = 0 := by
  rw [real_inner_comm]
  exact P.sub_orth x y

lemma norm_sq_decomp (P : OrthProj H) (x : H) :
    ‖x‖ ^ 2 = ‖P x‖ ^ 2 + ‖x - P x‖ ^ 2 := by
  have horth : ⟪P x, x - P x⟫_ℝ = 0 := P.inner_sub_orth x x
  have hx : x = P x + (x - P x) := by abel
  have h1 : ‖x‖ ^ 2 = ‖P x + (x - P x)‖ ^ 2 := by
    conv_lhs => rw [hx]
  rw [h1, norm_add_sq_real, horth]
  ring

lemma norm_apply_le (P : OrthProj H) (x : H) : ‖P x‖ ≤ ‖x‖ := by
  have h := P.norm_sq_decomp x
  have hx : 0 ≤ ‖x‖ := norm_nonneg x
  have hpx : 0 ≤ ‖P x‖ := norm_nonneg _
  have hsub : 0 ≤ ‖x - P x‖ := norm_nonneg _
  nlinarith [sq_nonneg ‖P x‖, h]

lemma norm_sub_sq_le (P : OrthProj H) (x : H) :
    ‖x - P x‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have h := P.norm_sq_decomp x
  have hpx : 0 ≤ ‖P x‖ ^ 2 := sq_nonneg _
  linarith

end OrthProj

/-! ## 2. H2 geometry and averaged split theorem -/

/-- The coarse/fine projection packet of v7 Definition 107. -/
structure H2Geometry (ι : Type v) [Fintype ι] (H : Type u)
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] where
  Q : OrthProj H
  P : ι → OrthProj H
  PT : ι → OrthProj H
  /-- Coarse functions outside `T(x)` are `Q`-measurable. -/
  PT_coarse : ∀ x v, Q (PT x v) = PT x v
  /-- `P'_x` fixes coarse functions that do not meet cube `x`. -/
  P_fixes_PT : ∀ x v, P x (PT x v) = PT x v

section AvgSplit

variable {ι : Type v} [Fintype ι]
variable {H : Type u} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

namespace H2Geometry

variable (G : H2Geometry ι H)

/-- `g_x(F) = F - P_T(x) F`. -/
def g (x : ι) (F : H) : H := F - G.PT x F

/-- `u_x(F) = P'_x(g_x(F))`. -/
def u (x : ι) (F : H) : H := G.P x (G.g x F)

/-- `w_x(g) = (I - Q) P'_x g`. -/
def w (x : ι) (h : H) : H := G.P x h - G.Q (G.P x h)

/-- Fibre innovation `k = f - Q f`. -/
def k (f : H) : H := f - G.Q f

/-- `Σ_0(F) = ∑_x ‖g_x(F)‖²`. -/
def Sigma0 (F : H) : ℝ := ∑ x : ι, ‖G.g x F‖ ^ 2

/-- The fibre form `Φ(f) = n'^{-4} ∑_x ‖(I - P'_x) k‖²`. -/
noncomputable def Phi (n' : ℝ) (f : H) : ℝ :=
  (∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2) / n' ^ 4

/-- The fine Dirichlet form `E'_{n'}(f) = n'^{-4} ∑_x ‖(I - P'_x) f‖²`. -/
noncomputable def Efine (n' : ℝ) (f : H) : ℝ :=
  (∑ x : ι, ‖f - G.P x f‖ ^ 2) / n' ^ 4

@[simp]
lemma Q_idem (f : H) : G.Q (G.Q f) = G.Q f := (G.Q).apply_idem f

lemma Q_apply_PT (x : ι) (F : H) : G.Q (G.PT x F) = G.PT x F := G.PT_coarse x F

lemma PT_apply_PT (x : ι) (F : H) : G.PT x (G.PT x F) = G.PT x F :=
  (G.PT x).apply_idem F

lemma P_apply_PT (x : ι) (F : H) : G.P x (G.PT x F) = G.PT x F :=
  G.P_fixes_PT x F

lemma Q_k (f : H) : G.Q (f - G.Q f) = 0 := by
  rw [(G.Q).apply_sub, G.Q_idem, sub_self]

lemma g_coarse (x : ι) {F : H} (hF : G.Q F = F) :
    G.Q (G.g x F) = G.g x F := by
  unfold g
  rw [(G.Q).apply_sub, hF, G.Q_apply_PT]

lemma PT_g_zero (x : ι) (F : H) : G.PT x (G.g x F) = 0 := by
  unfold g
  rw [(G.PT x).apply_sub, PT_apply_PT, sub_self]

lemma Sigma0_nonneg (F : H) : 0 ≤ G.Sigma0 F :=
  Finset.sum_nonneg (fun x _ => sq_nonneg ‖G.g x F‖)

lemma Phi_nonneg (n' : ℝ) (f : H) : 0 ≤ G.Phi n' f := by
  unfold Phi
  apply div_nonneg
  · exact Finset.sum_nonneg (fun x _ => sq_nonneg ‖G.k f - G.P x (G.k f)‖)
  · have h4 : n' ^ 4 = (n' ^ 2) ^ 2 := by ring
    rw [h4]
    exact sq_nonneg _

lemma P_F_eq (x : ι) {F : H} (hF : G.Q F = F) :
    G.P x F = G.u x F + G.PT x F := by
  have hdecomp : F = G.g x F + G.PT x F := by
    unfold g
    abel
  rw [hdecomp, (G.P x).apply_add]
  unfold u
  rw [G.P_apply_PT]

lemma inner_g_k_zero (x : ι) (f : H) :
    ⟪G.g x (G.Q f), G.k f⟫_ℝ = 0 := by
  unfold g k
  rw [inner_sub_left]
  have h1 : ⟪G.Q f, f - G.Q f⟫_ℝ = 0 := by
    rw [(G.Q).apply_symm f (f - G.Q f), G.Q_k f, inner_zero_right] <;> rfl
  have h2 : ⟪G.PT x (G.Q f), f - G.Q f⟫_ℝ = 0 := by
    rw [← G.PT_coarse x (G.Q f)]
    rw [(G.Q).apply_symm (G.PT x (G.Q f)) (f - G.Q f), G.Q_k f, inner_zero_right] <;> rfl
  rw [h1, h2, sub_zero] <;> rfl

lemma inner_u_k_eq_w (x : ι) (F : H) (f : H) :
    ⟪G.u x F, G.k f⟫_ℝ = ⟪G.w x (G.g x F), G.k f⟫_ℝ := by
  have hQk : G.Q (G.k f) = 0 := G.Q_k f
  unfold w u
  rw [inner_sub_left, (G.Q).apply_symm (G.P x (G.g x F)) (G.k f),
    hQk, inner_zero_right, sub_zero] <;> rfl

lemma norm_g_sub_u_sq (x : ι) (F : H) :
    ‖G.g x F - G.u x F‖ ^ 2 = ‖G.g x F‖ ^ 2 - ‖G.u x F‖ ^ 2 := by
  have h := (G.P x).norm_sq_decomp (G.g x F)
  unfold u
  linarith

lemma energy_identity (x : ι) (f : H) :
    ‖f - G.P x f‖ ^ 2
      = ‖G.g x (G.Q f)‖ ^ 2 - ‖G.u x (G.Q f)‖ ^ 2
        + ‖G.k f - G.P x (G.k f)‖ ^ 2
        - 2 * ⟪G.w x (G.g x (G.Q f)), G.k f⟫_ℝ := by
  have hFQ : G.Q (G.Q f) = G.Q f := G.Q_idem f
  have hf_decomp : f = G.Q f + G.k f := by
    unfold k
    abel
  have hP_f : G.P x f =
      (G.u x (G.Q f) + G.PT x (G.Q f)) + G.P x (G.k f) := by
    rw [hf_decomp, (G.P x).apply_add, G.P_F_eq x hFQ] <;> rfl
  have hdiff : f - G.P x f =
      (G.g x (G.Q f) - G.u x (G.Q f)) + (G.k f - G.P x (G.k f)) := by
    rw [hP_f, hf_decomp]
    unfold g
    abel
  have hcross :
      ⟪G.g x (G.Q f) - G.u x (G.Q f), G.k f - G.P x (G.k f)⟫_ℝ
        = - ⟪G.w x (G.g x (G.Q f)), G.k f⟫_ℝ := by
    rw [inner_sub_right]
    have h2 : ⟪G.g x (G.Q f) - G.u x (G.Q f), G.P x (G.k f)⟫_ℝ = 0 := by
      have h := (G.P x).sub_orth (G.g x (G.Q f)) (G.k f)
      simpa [u] using h
    rw [inner_sub_left, G.inner_g_k_zero x f, G.inner_u_k_eq_w x (G.Q f) f, h2]
    ring
  rw [hdiff, norm_add_sq_real, hcross, G.norm_g_sub_u_sq x (G.Q f)]
  ring

lemma sum_energy_identity (f : H) :
    (∑ x : ι, ‖f - G.P x f‖ ^ 2)
      = G.Sigma0 (G.Q f)
        - (∑ x : ι, ‖G.u x (G.Q f)‖ ^ 2)
        + (∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2)
        - 2 * ⟪∑ x : ι, G.w x (G.g x (G.Q f)), G.k f⟫_ℝ := by
  calc
    (∑ x : ι, ‖f - G.P x f‖ ^ 2)
        = ∑ x : ι, (‖G.g x (G.Q f)‖ ^ 2 - ‖G.u x (G.Q f)‖ ^ 2
            + ‖G.k f - G.P x (G.k f)‖ ^ 2
            - 2 * ⟪G.w x (G.g x (G.Q f)), G.k f⟫_ℝ) := by
          exact Finset.sum_congr rfl (fun x _ => G.energy_identity x f)
    _ = G.Sigma0 (G.Q f)
        - (∑ x : ι, ‖G.u x (G.Q f)‖ ^ 2)
        + (∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2)
        - 2 * ⟪∑ x : ι, G.w x (G.g x (G.Q f)), G.k f⟫_ℝ := by
          rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_sub_distrib]
          rw [← Finset.mul_sum, ← Finset.sum_inner]
          rfl

end H2Geometry

/-- The averaged split error parameter `η = √(R ε_X C_F)/n'^2`. -/
noncomputable def avgEta (n' C_F eps R : ℝ) : ℝ :=
  Real.sqrt (R * eps * C_F) / n' ^ 2

/-- The split constants `C_A = C_F/(1-η)`, `C_B = 1/(1-ε_X-η)`. -/
noncomputable def splitCA (C_F eta : ℝ) : ℝ := C_F / (1 - eta)
noncomputable def splitCB (eps eta : ℝ) : ℝ := 1 / (1 - eps - eta)

/-- Hypotheses `(F)`, `(X_avg)`, `(D)` of `H2_LINKED_CLUSTER` Theorem 3.1. -/
def FibreBound (G : H2Geometry ι H) (n' C_F : ℝ) : Prop :=
  ∀ f : H, ‖f - G.Q f‖ ^ 2 ≤ C_F * G.Phi n' f

def XAvg (G : H2Geometry ι H) (eps : ℝ) : Prop :=
  ∀ F : H, G.Q F = F →
    (∑ x : ι, ‖G.P x (G.g x F)‖ ^ 2) ≤ eps * G.Sigma0 F

def DBound (G : H2Geometry ι H) (R : ℝ) : Prop :=
  ∀ g : ι → H, (∀ x, G.Q (g x) = g x) → (∀ x, G.PT x (g x) = 0) →
    ‖∑ x : ι, G.w x (g x)‖ ^ 2 ≤ R * ∑ x : ι, ‖G.w x (g x)‖ ^ 2

/-- **Theorem 3.1 (core inequality (16))**: under `(F)`, `(X_avg)`, `(D)` and
`ε_X + η < 1`, every real `f` satisfies
`E'_{n'}(f) ≥ (1-η) Φ(f) + (1-ε_X-η) Σ_0(Q f)/n'^4`. -/
theorem avgSplit_core
    (G : H2Geometry ι H) {n' C_F eps R : ℝ}
    (hn' : 0 < n') (hCF : 0 < C_F) (heps : 0 ≤ eps) (hR : 0 ≤ R)
    (hF : FibreBound G n' C_F) (hX : XAvg G eps) (hD : DBound G R)
    (heta_lt : eps + avgEta n' C_F eps R < 1) :
    ∀ f : H, G.Efine n' f ≥
      (1 - avgEta n' C_F eps R) * G.Phi n' f +
      (1 - eps - avgEta n' C_F eps R) * G.Sigma0 (G.Q f) / n' ^ 4 := by
  intro f
  let s : ℝ := G.Sigma0 (G.Q f)
  let T : ℝ := ∑ x : ι, ‖G.u x (G.Q f)‖ ^ 2
  let Ksum : ℝ := ∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2
  let W : H := ∑ x : ι, G.w x (G.g x (G.Q f))
  let k : H := G.k f
  let PhiVal : ℝ := G.Phi n' f
  let eta : ℝ := avgEta n' C_F eps R
  have hn'4pos : 0 < n' ^ 4 := pow_pos hn' 4
  have hK : Ksum = n' ^ 4 * PhiVal := by
    have hPhi : PhiVal = (∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2) / n' ^ 4 := rfl
    have hKs : Ksum = (∑ x : ι, ‖G.k f - G.P x (G.k f)‖ ^ 2) := rfl
    rw [hKs, hPhi]
    field_simp [hn'4pos.ne'] <;> ring
  have hs0 : 0 ≤ s := G.Sigma0_nonneg (G.Q f)
  have hK0 : 0 ≤ Ksum := Finset.sum_nonneg (fun x _ => sq_nonneg _)
  have hPhi0 : 0 ≤ PhiVal := G.Phi_nonneg n' f
  have heta0 : 0 ≤ eta := by
    unfold eta avgEta
    have hA0 : 0 ≤ R * eps * C_F :=
      mul_nonneg (mul_nonneg hR heps) (le_of_lt hCF)
    exact div_nonneg (Real.sqrt_nonneg _) (pow_nonneg (le_of_lt hn') 2)
  have hTle : T ≤ eps * s := by
    have hFcoarse : G.Q (G.Q f) = G.Q f := G.Q_idem f
    exact hX (G.Q f) hFcoarse
  have hDapp : ‖W‖ ^ 2 ≤
      R * ∑ x : ι, ‖G.w x (G.g x (G.Q f))‖ ^ 2 := by
    have hQ : ∀ x : ι, G.Q (G.g x (G.Q f)) = G.g x (G.Q f) :=
      fun x => G.g_coarse x (G.Q_idem f)
    have hPT : ∀ x : ι, G.PT x (G.g x (G.Q f)) = 0 :=
      fun x => G.PT_g_zero x (G.Q f)
    exact hD (fun x => G.g x (G.Q f)) hQ hPT
  have hw_le_u : (∑ x : ι, ‖G.w x (G.g x (G.Q f))‖ ^ 2) ≤ T := by
    apply Finset.sum_le_sum
    intro x _
    have h := (G.Q).norm_sub_sq_le (G.u x (G.Q f))
    simpa [H2Geometry.w, H2Geometry.u] using h
  have hWsq : ‖W‖ ^ 2 ≤ R * eps * s := by
    calc
      ‖W‖ ^ 2 ≤ R * ∑ x : ι, ‖G.w x (G.g x (G.Q f))‖ ^ 2 := hDapp
      _ ≤ R * T := mul_le_mul_of_nonneg_left hw_le_u hR
      _ ≤ R * (eps * s) := mul_le_mul_of_nonneg_left hTle hR
      _ = R * eps * s := by ring
  have hk_sq : ‖k‖ ^ 2 ≤ C_F * PhiVal := by
    exact hF f
  have hAB : (R * eps * s) * (C_F * PhiVal) = eta ^ 2 * (s * Ksum) := by
    have hA0 : 0 ≤ R * eps * C_F :=
      mul_nonneg (mul_nonneg hR heps) (le_of_lt hCF)
    have heta_sq : eta ^ 2 = (R * eps * C_F) / n' ^ 4 := by
      unfold eta avgEta
      rw [div_pow, Real.sq_sqrt hA0]
      ring
    rw [heta_sq, hK]
    field_simp [hn'4pos.ne'] <;> ring
  have hinner_bound : 2 * |⟪W, k⟫_ℝ| ≤ eta * (s + Ksum) := by
    have hA0 : 0 ≤ R * eps * s := mul_nonneg (mul_nonneg hR heps) hs0
    have hB0 : 0 ≤ C_F * PhiVal := mul_nonneg (le_of_lt hCF) hPhi0
    have hnorm_inner : |⟪W, k⟫_ℝ| ^ 2 ≤ (‖W‖ * ‖k‖) ^ 2 :=
      pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm W k) 2
    have hprod : (‖W‖ * ‖k‖) ^ 2 ≤ (R * eps * s) * (C_F * PhiVal) := by
      rw [mul_pow]
      exact mul_le_mul hWsq hk_sq (sq_nonneg _) hA0
    have hsq2 : |⟪W, k⟫_ℝ| ^ 2 ≤ eta ^ 2 * (s * Ksum) := by
      rw [← hAB]
      exact le_trans hnorm_inner hprod
    have hsum_sq : 4 * s * Ksum ≤ (s + Ksum) ^ 2 := by
      nlinarith [sq_nonneg (s - Ksum)]
    have h2sq : (2 * |⟪W, k⟫_ℝ|) ^ 2 ≤ (eta * (s + Ksum)) ^ 2 := by
      calc
        (2 * |⟪W, k⟫_ℝ|) ^ 2 = 4 * |⟪W, k⟫_ℝ| ^ 2 := by ring
        _ ≤ 4 * (eta ^ 2 * (s * Ksum)) :=
              mul_le_mul_of_nonneg_left hsq2 (by norm_num)
        _ = eta ^ 2 * (4 * s * Ksum) := by ring
        _ ≤ eta ^ 2 * (s + Ksum) ^ 2 :=
              mul_le_mul_of_nonneg_left hsum_sq (sq_nonneg eta)
        _ = (eta * (s + Ksum)) ^ 2 := by ring
    have h2nonneg : 0 ≤ 2 * |⟪W, k⟫_ℝ| :=
      mul_nonneg (by norm_num) (abs_nonneg _)
    have hrhs0 : 0 ≤ eta * (s + Ksum) :=
      mul_nonneg heta0 (add_nonneg hs0 hK0)
    exact (sq_le_sq₀ h2nonneg hrhs0).mp h2sq
  have henergy_sum : (∑ x : ι, ‖f - G.P x f‖ ^ 2)
      = s - T + Ksum - 2 * ⟪W, k⟫_ℝ := by
    exact G.sum_energy_identity f
  have hge : (∑ x : ι, ‖f - G.P x f‖ ^ 2) ≥
      (1 - eta) * Ksum + (1 - eps - eta) * s := by
    have hneg : -2 * ⟪W, k⟫_ℝ ≥ -2 * |⟪W, k⟫_ℝ| := by
      have h := le_abs_self ⟪W, k⟫_ℝ
      linarith
    calc
      (∑ x : ι, ‖f - G.P x f‖ ^ 2) = s - T + Ksum - 2 * ⟪W, k⟫_ℝ := henergy_sum
      _ ≥ s - T + Ksum - 2 * |⟪W, k⟫_ℝ| := by linarith
      _ ≥ s - eps * s + Ksum - (eta * (s + Ksum)) := by linarith [hTle, hinner_bound]
      _ = (1 - eta) * Ksum + (1 - eps - eta) * s := by ring
  have hfinal : (∑ x : ι, ‖f - G.P x f‖ ^ 2) / n' ^ 4 ≥
      (1 - eta) * PhiVal + (1 - eps - eta) * s / n' ^ 4 := by
    have hdiv := div_le_div_of_nonneg_right hge (le_of_lt hn'4pos)
    have heq : ((1 - eta) * Ksum + (1 - eps - eta) * s) / n' ^ 4
        = (1 - eta) * PhiVal + (1 - eps - eta) * s / n' ^ 4 := by
      rw [hK]
      field_simp [hn'4pos.ne'] <;> ring
    rw [← heq]
    exact hdiv
  exact hfinal

/-- **Theorem 3.1 (split inequality (17))**: under `(F)`, `(X_avg)`, `(D)` and
`ε_X + η < 1`, for any coarse energy `Ecoarse` bounded by
`Σ_0(Q f)/n'^4`, the split inequality holds with
`C_A = C_F/(1-η)` and `C_B = 1/(1-ε_X-η)`. -/
theorem h2_split_of_F_Xavg_D
    (G : H2Geometry ι H) {n' C_F eps R : ℝ}
    (hn' : 0 < n') (hCF : 0 < C_F) (heps : 0 ≤ eps) (hR : 0 ≤ R)
    (hF : FibreBound G n' C_F) (hX : XAvg G eps) (hD : DBound G R)
    (heta_lt : eps + avgEta n' C_F eps R < 1)
    (Ecoarse : H → ℝ)
    (hcoarse : ∀ f : H, Ecoarse (G.Q f) ≤ G.Sigma0 (G.Q f) / n' ^ 4) :
    ∀ f : H,
      ‖f - G.Q f‖ ^ 2 / splitCA C_F (avgEta n' C_F eps R) +
        Ecoarse (G.Q f) / splitCB eps (avgEta n' C_F eps R) ≤ G.Efine n' f := by
  intro f
  let eta : ℝ := avgEta n' C_F eps R
  have heta0 : 0 ≤ eta := by
    unfold eta avgEta
    exact div_nonneg (Real.sqrt_nonneg _) (pow_nonneg (le_of_lt hn') 2)
  have h1eta : 0 < 1 - eta := by linarith
  have hCBpos : 0 < 1 - eps - eta := by linarith
  have hCAeq : ∀ a : ℝ, a / splitCA C_F eta = (1 - eta) * a / C_F := by
    intro a
    unfold splitCA
    field_simp [hCF.ne', h1eta.ne'] <;> ring
  have hCBeq : ∀ b : ℝ, b / splitCB eps eta = (1 - eps - eta) * b := by
    intro b
    unfold splitCB
    field_simp [hCBpos.ne'] <;> ring
  rw [hCAeq, hCBeq]
  have htermA : (1 - eta) * ‖f - G.Q f‖ ^ 2 / C_F ≤ (1 - eta) * G.Phi n' f := by
    have h1 : (1 - eta) * ‖f - G.Q f‖ ^ 2 ≤
        (1 - eta) * (C_F * G.Phi n' f) :=
      mul_le_mul_of_nonneg_left (hF f) (le_of_lt h1eta)
    rw [div_le_iff₀ hCF]
    nlinarith
  have htermB : (1 - eps - eta) * Ecoarse (G.Q f) ≤
      (1 - eps - eta) * (G.Sigma0 (G.Q f) / n' ^ 4) :=
    mul_le_mul_of_nonneg_left (hcoarse f) (le_of_lt hCBpos)
  have hcore := avgSplit_core G hn' hCF heps hR hF hX hD heta_lt f
  linarith [htermA, htermB, hcore]

/-- Exact constants `C_A > 0`, `C_B > 0` under `ε_X + η < 1`. -/
lemma splitCA_pos {C_F eta : ℝ} (hCF : 0 < C_F) (heta : eta < 1) :
    0 < splitCA C_F eta := by
  unfold splitCA
  exact div_pos hCF (sub_pos.mpr heta)

lemma splitCB_pos {eps eta : ℝ} (h : eps + eta < 1) :
    0 < splitCB eps eta := by
  unfold splitCB
  exact one_div_pos.mpr (by linarith)

end AvgSplit

/-! ## 3. BL → X_avg operator step -/

section BlXavg

variable {ι : Type v} [Fintype ι]
variable {H : Type u} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

namespace H2Geometry

variable (G : H2Geometry ι H)

/-- `M_x = Q P'_x Q`. -/
def Mx (x : ι) (v : H) : H := G.Q (G.P x (G.Q v))

/-- `D_x = M_x - P_T(x)`. -/
def Dx (x : ι) (v : H) : H := G.Mx x v - G.PT x v

/-- Quadratic form `F ↦ ∑_x ⟨F, D_x F⟩` of `S = ∑_x D_x`. -/
noncomputable def Sq (F : H) : ℝ := ∑ x : ι, ⟪F, G.Dx x F⟫_ℝ

lemma inner_u_PT_zero (x : ι) {F : H} (hF : G.Q F = F) :
    ⟪G.u x F, G.PT x F⟫_ℝ = 0 := by
  have h1 : ⟪G.u x F, G.PT x F⟫_ℝ = ⟪G.g x F, G.PT x F⟫_ℝ := by
    unfold u
    rw [(G.P x).apply_symm (G.g x F) (G.PT x F), G.P_apply_PT] <;> rfl
  have h2 : ⟪G.g x F, G.PT x F⟫_ℝ = 0 := by
    unfold g
    rw [inner_sub_left, (G.PT x).inner_eq_norm_sq F, real_inner_self_eq_norm_sq,
      sub_self] <;> rfl
  rw [h1, h2] <;> rfl

lemma Dx_quad_eq (x : ι) {F : H} (hF : G.Q F = F) :
    ⟪F, G.Dx x F⟫_ℝ = ‖G.P x (G.g x F)‖ ^ 2 := by
  have h1 : ⟪F, G.Q (G.P x (G.Q F))⟫_ℝ = ‖G.P x F‖ ^ 2 := by
    rw [← (G.Q).apply_symm F (G.P x (G.Q F)), hF, (G.P x).inner_eq_norm_sq F] <;> rfl
  have h2 : ⟪F, G.PT x F⟫_ℝ = ‖G.PT x F‖ ^ 2 := (G.PT x).inner_eq_norm_sq F
  have h3 : ‖G.P x F‖ ^ 2 = ‖G.u x F‖ ^ 2 + ‖G.PT x F‖ ^ 2 := by
    have hPF := G.P_F_eq x hF
    have horth := G.inner_u_PT_zero x hF
    have hnorm : ‖G.P x F‖ ^ 2 = ‖G.u x F + G.PT x F‖ ^ 2 := by rw [hPF] <;> rfl
    rw [hnorm, norm_add_sq_real, horth]
    ring
  unfold Dx Mx
  rw [inner_sub_right, h1, h2, h3]
  ring_nf
  rfl

lemma Sq_eq {F : H} (hF : G.Q F = F) :
    G.Sq F = ∑ x : ι, ‖G.P x (G.g x F)‖ ^ 2 := by
  unfold Sq
  exact Finset.sum_congr rfl (fun x _ => G.Dx_quad_eq x hF)

/-- `(X_avg)` is equivalent to the quadratic-form bound `⟨F,SF⟩ ≤ ε_X Σ_0(F)`. -/
theorem xavg_iff_Sq (eps : ℝ) :
    XAvg G eps ↔ ∀ F : H, G.Q F = F → G.Sq F ≤ eps * G.Sigma0 F := by
  constructor
  · intro h F hF
    rw [G.Sq_eq hF]
    exact h F hF
  · intro h F hF
    rw [← G.Sq_eq hF]
    exact h F hF

/-- Boundary-layer operator bound `(BL)` at exponent `n'^3` (quadratic form). -/
def BL (C∂ n' : ℝ) : Prop :=
  ∀ F : H, G.Q F = F → G.Sq F ≤ C∂ * n' ^ 3 * ‖F‖ ^ 2

/-- Fine cube Poincaré `(BP_f)` at scale `n'`. -/
def BPf (ϖ n' : ℝ) : Prop :=
  ∀ F : H, G.Q F = F → ϖ * ‖F‖ ^ 2 ≤ G.Sigma0 F / n' ^ 4

/-- **XAVG_RP Theorem 2.1**: `(BL) + (BP_f) ⇒ (X_avg)` with
`ε_X = C_∂ / (ϖ n')` (the exact p = 1 boundary exponent). -/
theorem BL_BPf_implies_XAvg
    (G : H2Geometry ι H) {n' C∂ ϖ : ℝ}
    (hn' : 0 < n') (hϖ : 0 < ϖ) (hC∂ : 0 ≤ C∂)
    (hBL : BL G C∂ n') (hBP : BPf G ϖ n') :
    XAvg G (C∂ / (ϖ * n')) := by
  intro F hF
  rw [← G.Sq_eq hF]
  have hn'4pos : 0 < n' ^ 4 := pow_pos hn' 4
  have hFnorm : ‖F‖ ^ 2 ≤ G.Sigma0 F / (ϖ * n' ^ 4) := by
    refine (le_div_iff₀ (mul_pos hϖ hn'4pos)).mpr ?_
    have h := (le_div_iff₀ hn'4pos).mp (hBP F hF)
    calc
      (ϖ * n' ^ 4) * ‖F‖ ^ 2 = (ϖ * ‖F‖ ^ 2) * n' ^ 4 := by ring
      _ ≤ G.Sigma0 F := h
  calc
    G.Sq F ≤ C∂ * n' ^ 3 * ‖F‖ ^ 2 := hBL F hF
    _ ≤ C∂ * n' ^ 3 * (G.Sigma0 F / (ϖ * n' ^ 4)) := by
      exact mul_le_mul_of_nonneg_left hFnorm
        (mul_nonneg hC∂ (pow_nonneg (le_of_lt hn') 3))
    _ = (C∂ / (ϖ * n')) * G.Sigma0 F := by
      have hn'4ne : n' ^ 4 ≠ 0 := pow_ne_zero 4 hn'.ne'
      field_simp [hϖ.ne', hn'.ne', hn'4ne] <;> ring

/-- Combined `(BL) + (BP_f)` gives `(X_avg)` with the explicit constant. -/
lemma BL_and_BPf_XAvg
    (G : H2Geometry ι H) {n' C∂ ϖ : ℝ}
    (hn' : 0 < n') (hϖ : 0 < ϖ) (hC∂ : 0 ≤ C∂)
    (hBL : BL G C∂ n') (hBP : BPf G ϖ n') :
    ∀ F : H, G.Q F = F →
      (∑ x : ι, ‖G.P x (G.g x F)‖ ^ 2) ≤ (C∂ / (ϖ * n')) * G.Sigma0 F := by
  have h := BL_BPf_implies_XAvg G hn' hϖ hC∂ hBL hBP
  exact h

end H2Geometry

end BlXavg

/-! ## 4. Dyadic product convergence and tail bounds -/

section Dyadic

/-- Dyadic scale `n_j = n_0 · 2^j`. -/
noncomputable def dyadicScale (n0 : ℝ) (j : ℕ) : ℝ := n0 * (2 : ℝ) ^ j

lemma dyadicScale_pos {n0 : ℝ} (hn0 : 0 < n0) (j : ℕ) :
    0 < dyadicScale n0 j := by
  unfold dyadicScale
  exact mul_pos hn0 (pow_pos (by norm_num) j)

lemma sqrt_two_pow (i : ℕ) :
    Real.sqrt ((2 : ℝ) ^ i) = (Real.sqrt 2) ^ i := by
  induction i with
  | zero => simp
  | succ i ih =>
      rw [pow_succ, Real.sqrt_mul (pow_nonneg (by norm_num) i), ih] <;> rfl

lemma sqrt_dyadicScale {n0 : ℝ} (hn0 : 0 < n0) (j : ℕ) :
    Real.sqrt (dyadicScale n0 j) = Real.sqrt n0 * (Real.sqrt 2) ^ j := by
  unfold dyadicScale
  rw [Real.sqrt_mul (le_of_lt hn0), sqrt_two_pow] <;> rfl

lemma sqrt_dyadicScale_add {n0 : ℝ} (hn0 : 0 < n0) (j i : ℕ) :
    Real.sqrt (dyadicScale n0 (j + i)) =
      Real.sqrt (dyadicScale n0 j) * (Real.sqrt 2) ^ i := by
  rw [sqrt_dyadicScale hn0 (j + i), sqrt_dyadicScale hn0 j, pow_add]
  ring

/-- Finite geometric sum bound for `r = 1/√2`. -/
lemma geom_sum_inv_sqrt_two_le (m : ℕ) :
    (∑ i ∈ Finset.range m, ((Real.sqrt 2)⁻¹) ^ i) ≤ 2 + Real.sqrt 2 := by
  have hs2 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs2sq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2gt1 : 1 < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num : (0 : ℝ) ≤ 1)]
    norm_num
  have hr0 : 0 ≤ (Real.sqrt 2)⁻¹ := inv_nonneg.mpr (le_of_lt hs2)
  have hr1 : (Real.sqrt 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hs2gt1
  have hrne : (Real.sqrt 2)⁻¹ ≠ 1 := ne_of_lt hr1
  have hden : 0 < 1 - (Real.sqrt 2)⁻¹ := sub_pos.mpr hr1
  have hr1ne : (Real.sqrt 2)⁻¹ - 1 ≠ 0 := by
    intro h; linarith
  have hgeom := geom_sum_eq hrne m
  have hrewrite : (∑ i ∈ Finset.range m, ((Real.sqrt 2)⁻¹) ^ i) =
      (1 - ((Real.sqrt 2)⁻¹) ^ m) / (1 - (Real.sqrt 2)⁻¹) := by
    rw [hgeom]
    field_simp [hden.ne', hr1ne] <;> ring
  rw [hrewrite]
  have hpowle : ((Real.sqrt 2)⁻¹) ^ m ≤ 1 :=
    pow_le_one₀ hr0 (le_of_lt hr1) m
  have hnum : 0 ≤ 1 - ((Real.sqrt 2)⁻¹) ^ m := sub_nonneg.mpr hpowle
  have h1 : (1 - ((Real.sqrt 2)⁻¹) ^ m) / (1 - (Real.sqrt 2)⁻¹)
      ≤ 1 / (1 - (Real.sqrt 2)⁻¹) :=
    div_le_div_of_nonneg_right hnum (le_of_lt hden)
  have h2 : 1 / (1 - (Real.sqrt 2)⁻¹) = 2 + Real.sqrt 2 := by
    rw [div_eq_iff hden.ne']
    field_simp [hs2.ne'] <;> nlinarith [hs2sq]
  rw [← h2]
  exact h1

/-- Finite geometric sum bound for ratio `1/2`. -/
lemma geom_sum_half_le (m : ℕ) :
    (∑ i ∈ Finset.range m, ((1 : ℝ) / 2) ^ i) ≤ 2 := by
  have hr0 : 0 ≤ ((1 : ℝ) / 2) := by norm_num
  have hr1 : ((1 : ℝ) / 2) < 1 := by norm_num
  have hrne : ((1 : ℝ) / 2) ≠ 1 := by norm_num
  have hden : 0 < 1 - ((1 : ℝ) / 2) := by norm_num
  have hr1ne : ((1 : ℝ) / 2) - 1 ≠ 0 := by norm_num
  have hgeom := geom_sum_eq hrne m
  have hrewrite : (∑ i ∈ Finset.range m, ((1 : ℝ) / 2) ^ i) =
      (1 - ((1 : ℝ) / 2) ^ m) / (1 - (1 : ℝ) / 2) := by
    rw [hgeom]
    field_simp [hden.ne', hr1ne] <;> ring
  rw [hrewrite]
  have hpowle : ((1 : ℝ) / 2) ^ m ≤ 1 :=
    pow_le_one₀ hr0 (le_of_lt hr1) m
  have hnum : 0 ≤ 1 - ((1 : ℝ) / 2) ^ m := sub_nonneg.mpr hpowle
  have h1 : (1 - ((1 : ℝ) / 2) ^ m) / (1 - (1 : ℝ) / 2)
      ≤ 1 / (1 - (1 : ℝ) / 2) :=
    div_le_div_of_nonneg_right hnum (le_of_lt hden)
  have h2 : 1 / (1 - (1 : ℝ) / 2) = 2 := by norm_num
  rw [h2] at h1
  exact h1

/-- **Dyadic tail-product bound, `1 + K/√n` shape.**  Along
`n_j = n_0 2^j`, tail products of `C_B` are bounded by
`exp ((2+√2) K / √n_j)`. -/
theorem dyadic_tail_prod_bound_sqrt {CB : ℕ → ℝ} {n0 K : ℝ}
    (hn0 : 0 < n0) (hK : 0 ≤ K) (hCB0 : ∀ i, 0 ≤ CB i)
    (hCB : ∀ i, CB i ≤ 1 + K / Real.sqrt (dyadicScale n0 i)) :
    ∀ j k : ℕ, j ≤ k →
      (∏ i ∈ Finset.range (k + 1 - j), CB (j + i)) ≤
        Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt (dyadicScale n0 j)) := by
  intro j k hjk
  have hsqrtj : 0 < Real.sqrt (dyadicScale n0 j) :=
    Real.sqrt_pos.mpr (dyadicScale_pos hn0 j)
  have hs2 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hterm0 : ∀ i : ℕ, 0 ≤ K / Real.sqrt (dyadicScale n0 (j + i)) :=
    fun i => div_nonneg hK (Real.sqrt_nonneg _)
  have hprod1 : (∏ i ∈ Finset.range (k + 1 - j), CB (j + i))
      ≤ ∏ i ∈ Finset.range (k + 1 - j),
          (1 + K / Real.sqrt (dyadicScale n0 (j + i))) :=
    Finset.prod_le_prod₀ (fun i _ => hCB0 (j + i))
      (fun i _ => hCB (j + i))
  have hprod2 : (∏ i ∈ Finset.range (k + 1 - j),
          (1 + K / Real.sqrt (dyadicScale n0 (j + i))))
      ≤ Real.exp (∑ i ∈ Finset.range (k + 1 - j),
          K / Real.sqrt (dyadicScale n0 (j + i))) :=
    Real.prod_one_add_le_exp_sum _ (fun i => hterm0 i)
  have hterm : ∀ i : ℕ,
      K / Real.sqrt (dyadicScale n0 (j + i)) =
        (K / Real.sqrt (dyadicScale n0 j)) *
          ((Real.sqrt 2)⁻¹) ^ i := by
    intro i
    have hs2pow : (Real.sqrt 2) ^ i ≠ 0 := pow_ne_zero i hs2.ne'
    rw [sqrt_dyadicScale_add hn0 j i, inv_pow]
    field_simp [hsqrtj.ne', hs2pow] <;> ring
  have hsum_eq : (∑ i ∈ Finset.range (k + 1 - j),
        K / Real.sqrt (dyadicScale n0 (j + i))) =
      (K / Real.sqrt (dyadicScale n0 j)) *
        (∑ i ∈ Finset.range (k + 1 - j), ((Real.sqrt 2)⁻¹) ^ i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => hterm i)
  have hsum_le : (∑ i ∈ Finset.range (k + 1 - j),
        K / Real.sqrt (dyadicScale n0 (j + i))) ≤
      (2 + Real.sqrt 2) * K / Real.sqrt (dyadicScale n0 j) := by
    rw [hsum_eq]
    have hmul := mul_le_mul_of_nonneg_left (geom_sum_inv_sqrt_two_le (k + 1 - j))
      (div_nonneg hK (le_of_lt hsqrtj))
    calc
      (K / Real.sqrt (dyadicScale n0 j)) *
          (∑ i ∈ Finset.range (k + 1 - j), ((Real.sqrt 2)⁻¹) ^ i)
          ≤ (K / Real.sqrt (dyadicScale n0 j)) * (2 + Real.sqrt 2) := hmul
      _ = (2 + Real.sqrt 2) * K / Real.sqrt (dyadicScale n0 j) := by ring
  exact le_trans hprod1 (le_trans hprod2 (Real.exp_le_exp.mpr hsum_le))

/-- **Dyadic tail-product bound, `1 + K/n` shape.** -/
theorem dyadic_tail_prod_bound_linear {CB : ℕ → ℝ} {n0 K : ℝ}
    (hn0 : 0 < n0) (hK : 0 ≤ K) (hCB0 : ∀ i, 0 ≤ CB i)
    (hCB : ∀ i, CB i ≤ 1 + K / dyadicScale n0 i) :
    ∀ j k : ℕ, j ≤ k →
      (∏ i ∈ Finset.range (k + 1 - j), CB (j + i)) ≤
        Real.exp (2 * K / dyadicScale n0 j) := by
  intro j k hjk
  have hscalej : 0 < dyadicScale n0 j := dyadicScale_pos hn0 j
  have hterm0 : ∀ i : ℕ, 0 ≤ K / dyadicScale n0 (j + i) :=
    fun i => div_nonneg hK (le_of_lt (dyadicScale_pos hn0 (j + i)))
  have hprod1 : (∏ i ∈ Finset.range (k + 1 - j), CB (j + i))
      ≤ ∏ i ∈ Finset.range (k + 1 - j),
          (1 + K / dyadicScale n0 (j + i)) :=
    Finset.prod_le_prod₀ (fun i _ => hCB0 (j + i))
      (fun i _ => hCB (j + i))
  have hprod2 : (∏ i ∈ Finset.range (k + 1 - j),
          (1 + K / dyadicScale n0 (j + i)))
      ≤ Real.exp (∑ i ∈ Finset.range (k + 1 - j),
          K / dyadicScale n0 (j + i)) :=
    Real.prod_one_add_le_exp_sum _ (fun i => hterm0 i)
  have hterm : ∀ i : ℕ,
      K / dyadicScale n0 (j + i) =
        (K / dyadicScale n0 j) * ((1 : ℝ) / 2) ^ i := by
    intro i
    have h2j : (2 : ℝ) ^ j ≠ 0 := pow_ne_zero j (by norm_num)
    have h2i : (2 : ℝ) ^ i ≠ 0 := pow_ne_zero i (by norm_num)
    unfold dyadicScale
    rw [pow_add, one_div, inv_pow]
    field_simp [hn0.ne', h2j, h2i] <;> ring
  have hsum_eq : (∑ i ∈ Finset.range (k + 1 - j),
        K / dyadicScale n0 (j + i)) =
      (K / dyadicScale n0 j) *
        (∑ i ∈ Finset.range (k + 1 - j), ((1 : ℝ) / 2) ^ i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => hterm i)
  have hsum_le : (∑ i ∈ Finset.range (k + 1 - j),
        K / dyadicScale n0 (j + i)) ≤ 2 * K / dyadicScale n0 j := by
    rw [hsum_eq]
    have hmul := mul_le_mul_of_nonneg_left (geom_sum_half_le (k + 1 - j))
      (div_nonneg hK (le_of_lt hscalej))
    calc
      (K / dyadicScale n0 j) *
          (∑ i ∈ Finset.range (k + 1 - j), ((1 : ℝ) / 2) ^ i)
          ≤ (K / dyadicScale n0 j) * 2 := hmul
      _ = 2 * K / dyadicScale n0 j := by ring
  exact le_trans hprod1 (le_trans hprod2 (Real.exp_le_exp.mpr hsum_le))

/-- Infinite dyadic product convergence for the `1 + K/√n` shape:
the partial products are monotone (when `C_B ≥ 1`) and bounded above, hence
converge to a finite limit bounded by `exp((2+√2)K/√n_0)`. -/
theorem dyadic_prod_tendsto_sqrt {CB : ℕ → ℝ} {n0 K : ℝ}
    (hn0 : 0 < n0) (hK : 0 ≤ K)
    (hCB1 : ∀ i, 1 ≤ CB i)
    (hCB : ∀ i, CB i ≤ 1 + K / Real.sqrt (dyadicScale n0 i)) :
    ∃ L : ℝ,
      Tendsto (fun m : ℕ => ∏ i ∈ Finset.range m, CB i) atTop (𝓝 L) ∧
      L ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) := by
  let P : ℕ → ℝ := fun m => ∏ i ∈ Finset.range m, CB i
  have hP0 : ∀ m, 0 ≤ P m := by
    intro m
    unfold P
    exact Finset.prod_nonneg (fun i _ => le_trans zero_le_one (hCB1 i))
  have hPmono : Monotone P := by
    apply monotone_nat_of_le_succ
    intro m
    have hstep : P (m + 1) = P m * CB m := by
      unfold P
      rw [Finset.prod_range_succ]
    rw [hstep]
    calc
      P m = P m * 1 := (mul_one (P m)).symm
      _ ≤ P m * CB m := mul_le_mul_of_nonneg_left (hCB1 m) (hP0 m)
  have hbound_all : ∀ m, P m ≤
      Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) := by
    intro m
    cases m with
    | zero =>
        have hexp1 : 1 ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) := by
          have hs2 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
          have hnum : 0 ≤ (2 + Real.sqrt 2) * K :=
            mul_nonneg (by linarith) hK
          have hden : 0 < Real.sqrt n0 := Real.sqrt_pos.mpr hn0
          have harg : 0 ≤ (2 + Real.sqrt 2) * K / Real.sqrt n0 :=
            div_nonneg hnum (le_of_lt hden)
          calc
            (1 : ℝ) = Real.exp 0 := (Real.exp_zero).symm
            _ ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) :=
                Real.exp_le_exp.mpr harg
        simpa [P] using hexp1
    | succ m =>
        have h := dyadic_tail_prod_bound_sqrt (CB := CB) hn0 hK
          (fun i => le_trans zero_le_one (hCB1 i)) hCB 0 m (Nat.zero_le m)
        have hscale : dyadicScale n0 0 = n0 := by
          unfold dyadicScale
          simp
        have h' : P (m + 1) ≤
            Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt (dyadicScale n0 0)) := by
          simpa [P, hscale] using h
        rwa [hscale] at h'
  have hbdd : BddAbove (Set.range P) := by
    refine ⟨Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0), ?_⟩
    rintro y ⟨m, rfl⟩
    exact hbound_all m
  have htend := tendsto_atTop_ciSup hPmono hbdd
  refine ⟨⨆ m, P m, htend, ?_⟩
  exact (ciSup_le_iff hbdd).mpr hbound_all

/-- Infinite dyadic product convergence for the `1 + K/n` shape. -/
theorem dyadic_prod_tendsto_linear {CB : ℕ → ℝ} {n0 K : ℝ}
    (hn0 : 0 < n0) (hK : 0 ≤ K)
    (hCB1 : ∀ i, 1 ≤ CB i)
    (hCB : ∀ i, CB i ≤ 1 + K / dyadicScale n0 i) :
    ∃ L : ℝ,
      Tendsto (fun m : ℕ => ∏ i ∈ Finset.range m, CB i) atTop (𝓝 L) ∧
      L ≤ Real.exp (2 * K / n0) := by
  let P : ℕ → ℝ := fun m => ∏ i ∈ Finset.range m, CB i
  have hP0 : ∀ m, 0 ≤ P m := by
    intro m
    unfold P
    exact Finset.prod_nonneg (fun i _ => le_trans zero_le_one (hCB1 i))
  have hPmono : Monotone P := by
    apply monotone_nat_of_le_succ
    intro m
    have hstep : P (m + 1) = P m * CB m := by
      unfold P
      rw [Finset.prod_range_succ]
    rw [hstep]
    calc
      P m = P m * 1 := (mul_one (P m)).symm
      _ ≤ P m * CB m := mul_le_mul_of_nonneg_left (hCB1 m) (hP0 m)
  have hbound_all : ∀ m, P m ≤ Real.exp (2 * K / n0) := by
    intro m
    cases m with
    | zero =>
        have hexp1 : 1 ≤ Real.exp (2 * K / n0) := by
          have harg : 0 ≤ 2 * K / n0 := div_nonneg (mul_nonneg (by norm_num) hK) (le_of_lt hn0)
          calc
            (1 : ℝ) = Real.exp 0 := (Real.exp_zero).symm
            _ ≤ Real.exp (2 * K / n0) := Real.exp_le_exp.mpr harg
        simpa [P] using hexp1
    | succ m =>
        have h := dyadic_tail_prod_bound_linear (CB := CB) hn0 hK
          (fun i => le_trans zero_le_one (hCB1 i)) hCB 0 m (Nat.zero_le m)
        have hscale : dyadicScale n0 0 = n0 := by
          unfold dyadicScale
          simp
        have h' : P (m + 1) ≤ Real.exp (2 * K / dyadicScale n0 0) := by
          simpa [P, hscale] using h
        rwa [hscale] at h'
  have hbdd : BddAbove (Set.range P) := by
    refine ⟨Real.exp (2 * K / n0), ?_⟩
    rintro y ⟨m, rfl⟩
    exact hbound_all m
  have htend := tendsto_atTop_ciSup hPmono hbdd
  refine ⟨⨆ m, P m, htend, ?_⟩
  exact (ciSup_le_iff hbdd).mpr hbound_all

/-! ### Connecting to the W13A tower bootstrap (Corollary 102) -/

/-- **Corollary 102 with dyadic `1+K/√n` constants.**  For a W13A tower whose
split constants at step `j` satisfy `C_{A,j} ≤ C_A` and
`C_{B,j} ≤ 1 + K/√(n_0 2^{j-1})`, every level `K` satisfies `BP` with
`min ϖ0 (1/C_A) / exp((2+√2)K/√n_0)`. -/
theorem tower_bp_of_dyadic_sqrt {H : ℕ → Type u} (T : YM.W13A.TowerData H)
    {ϖ0 n0 Kc CAabs : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ Kc) (hCAabs : 0 < CAabs)
    (hCA : ∀ j : ℕ, T.CA j ≤ CAabs)
    (hCB1 : ∀ i : ℕ, 1 ≤ T.CB (i + 1))
    (hCB : ∀ i : ℕ, T.CB (i + 1) ≤ 1 + Kc / Real.sqrt (dyadicScale n0 i)) :
    ∀ K : ℕ, YM.W13A.AbstractBP (T.V K) (T.E K)
      (min ϖ0 (1 / CAabs) /
        Real.exp ((2 + Real.sqrt 2) * Kc / Real.sqrt n0)) := by
  intro K
  let Γ : ℝ := Real.exp ((2 + Real.sqrt 2) * Kc / Real.sqrt n0)
  have hΓ1 : 1 ≤ Γ := by
    unfold Γ
    have hs2 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
    have hnum : 0 ≤ (2 + Real.sqrt 2) * Kc := mul_nonneg (by linarith) hK
    have hden : 0 < Real.sqrt n0 := Real.sqrt_pos.mpr hn0
    have harg : 0 ≤ (2 + Real.sqrt 2) * Kc / Real.sqrt n0 :=
      div_nonneg hnum (le_of_lt hden)
    calc
      (1 : ℝ) = Real.exp 0 := (Real.exp_zero).symm
      _ ≤ Real.exp ((2 + Real.sqrt 2) * Kc / Real.sqrt n0) :=
          Real.exp_le_exp.mpr harg
  have hCA_bound : ∀ j ∈ Finset.Icc 1 K, T.CA j ≤ CAabs := by
    intro j _; exact hCA j
  have hΓ_bound : ∀ j ∈ Finset.Icc 1 K, YM.W13A.Gamma T.CB j K ≤ Γ := by
    intro j hj
    have hj1 : 1 ≤ j := (Finset.mem_Icc.mp hj).1
    have hjK : j ≤ K := (Finset.mem_Icc.mp hj).2
    unfold YM.W13A.Gamma
    -- product `∏ i ∈ range (K+1-j), CB (j+i)` is the tail product from `j-1`
    have hsh : (∏ i ∈ Finset.range (K + 1 - j), T.CB (j + i)) =
        ∏ i ∈ Finset.range (K + 1 - j),
          (fun t => T.CB (t + 1)) ((j - 1) + i) := by
      apply Finset.prod_congr rfl
      intro i _
      congr 1
      omega
    rw [hsh]
    have htail := dyadic_tail_prod_bound_sqrt (CB := fun t => T.CB (t + 1))
      hn0 hK (fun i => le_trans zero_le_one (hCB1 i)) hCB (j - 1) (K - 1) (by omega)
    have hrange : (K - 1) + 1 - (j - 1) = K + 1 - j := by omega
    rw [hrange] at htail
    have hscale_ge : n0 ≤ dyadicScale n0 (j - 1) := by
      unfold dyadicScale
      have hpow : (1 : ℝ) ≤ (2 : ℝ) ^ (j - 1) := by
        have h := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1)
          (by norm_num : (1 : ℝ) ≤ 2) (j - 1)
        simpa using h
      simpa using mul_le_mul_of_nonneg_left hpow (le_of_lt hn0)
    have hsqrt_le : Real.sqrt n0 ≤ Real.sqrt (dyadicScale n0 (j - 1)) :=
      Real.sqrt_le_sqrt hscale_ge
    have hsqrt_pos : 0 < Real.sqrt n0 := Real.sqrt_pos.mpr hn0
    have harg_le : (2 + Real.sqrt 2) * Kc / Real.sqrt (dyadicScale n0 (j - 1)) ≤
        (2 + Real.sqrt 2) * Kc / Real.sqrt n0 := by
      have hnum : 0 ≤ (2 + Real.sqrt 2) * Kc := by
        have hs2 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
        exact mul_nonneg (by linarith) hK
      exact div_le_div_of_nonneg_left hnum hsqrt_pos hsqrt_le
    calc
      (∏ i ∈ Finset.range (K + 1 - j),
          (fun t => T.CB (t + 1)) ((j - 1) + i)) ≤
          Real.exp ((2 + Real.sqrt 2) * Kc / Real.sqrt (dyadicScale n0 (j - 1))) :=
            htail
      _ ≤ Real.exp ((2 + Real.sqrt 2) * Kc / Real.sqrt n0) :=
          Real.exp_le_exp.mpr harg_le
  exact T.bpTower_uniform K hCAabs hΓ1 hCA_bound hΓ_bound

end Dyadic

end YM.W32A
