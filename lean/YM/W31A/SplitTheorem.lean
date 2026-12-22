import YM.W31A.OperatorCore

/-!
# YM.W31A.SplitTheorem

Abstract Hilbert-space form of the averaged one-cube split theorem of
report (`research/H2_LINKED_CLUSTER.md`, Thm. 3.1) / report:

Given fine and coarse real Hilbert spaces with an isometric coarse embedding
`U`, coarse conditional expectation `Econd`, fine exterior projections `P'_x`,
coarse outside-`T(x)` projections `P_{T(x)}`, and projections `Pi_x`
extending `P'_x` and fixing the coarse range, assume

* `(F)`  `‖(I - U Econd) f‖² ≤ C_F Φ(f)`;
* `(X_avg)`  `∑_x ‖P'_x(g_x ∘ c)‖² ≤ ε_X ∑_x ‖g_x‖²`;
* `(D)`  `‖∑_x w_x(g_x)‖² ≤ R ∑_x ‖w_x(g_x)‖²`.

Then for `η ≥ 0` with `ε_X R C_F ≤ η² (n')⁴` and every fine `f`,
\[
 E'_{n'}(f) \ge (1-\eta)\Phi(f) + (1-\varepsilon_X-\eta)\,
   \frac{1}{(n')^4}\sum_x \|g_x(E f)\|^2 ,
\]
and consequently `S(n',n;C_A,C_B)` holds with
`C_A = C_F / (1-η)` and `C_B = 1 / (1-ε_X-η)` whenever
`ε_X + η < 1`.

No `sorry`, no axioms.
-/

open scoped BigOperators RealInnerProductSpace

namespace YM.W31A

section Split

variable {ι Hc Hf : Type*} [Fintype ι]
  [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
  [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf]

/-- Abstract data of the averaged split theorem at one scale. -/
structure SplitSystem (ι Hc Hf : Type*) [Fintype ι]
    [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
    [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf] where
  fam : CubeFamily ι Hc Hf
  Econd : Hf →L[ℝ] Hc
  Econd_U : ∀ F : Hc, Econd (fam.emb.U F) = F
  orth_U : ∀ (f : Hf) (F : Hc),
    ⟪f - fam.emb.U (Econd f), fam.emb.U F⟫ = 0
  Pi : ι → OrthProj Hf
  pi_le : ∀ x f, (Pi x).P ((fam.P' x).P f) = (fam.P' x).P f
  pi_U : ∀ x F, (Pi x).P (fam.emb.U F) = fam.emb.U F
  n' : ℝ
  hn' : 0 < n'

namespace SplitSystem

variable (S : SplitSystem ι Hc Hf)

/-- Vertical part `k = f - U(E f)`. -/
noncomputable def k (f : Hf) : Hf := f - S.fam.emb.U (S.Econd f)

/-- `u_x(g) = P'_x(g ∘ c)` for a coarse vector `g`. -/
noncomputable def uGen (x : ι) (g : Hc) : Hf :=
  (S.fam.P' x).P (S.fam.emb.U g)

/-- `w_x(g) = (I - P_c) P'_x(g ∘ c)`. -/
noncomputable def wGen (x : ι) (g : Hc) : Hf :=
  S.uGen x g - S.fam.emb.U (S.Econd (S.uGen x g))

/-- `u_x(F) = P'_x(g_x(F) ∘ c)` with `g_x = (I - P_T(x)) F`. -/
noncomputable def u (x : ι) (F : Hc) : Hf := S.uGen x (S.fam.g x F)

/-- `w_x(F) = w_x(g_x(F))`. -/
noncomputable def w (x : ι) (F : Hc) : Hf := S.wGen x (S.fam.g x F)

/-- `W = ∑_x w_x(F)`. -/
noncomputable def W (F : Hc) : Hf := ∑ x, S.w x F

/-- `Σ_0(F) = ∑_x ‖g_x(F)‖²`. -/
noncomputable def Sigma0 (F : Hc) : ℝ := ∑ x, ‖S.fam.g x F‖ ^ 2

/-- `Φ(f) = (n')⁻⁴ ∑_x ‖(I - Pi_x) f‖²`. -/
noncomputable def Phi (f : Hf) : ℝ :=
  (1 / S.n' ^ 4) * ∑ x, ‖f - (S.Pi x).P f‖ ^ 2

/-- `E'_{n'}(f) = (n')⁻⁴ ∑_x ‖(I - P'_x) f‖²`. -/
noncomputable def Eprime (f : Hf) : ℝ :=
  (1 / S.n' ^ 4) * ∑ x, ‖f - (S.fam.P' x).P f‖ ^ 2

lemma Phi_nonneg (f : Hf) : 0 ≤ S.Phi f := by
  unfold Phi
  apply mul_nonneg (by positivity)
  exact Finset.sum_nonneg (fun x _ => sq_nonneg _)

lemma Sigma0_nonneg (F : Hc) : 0 ≤ S.Sigma0 F := by
  unfold Sigma0
  exact Finset.sum_nonneg (fun x _ => sq_nonneg _)

lemma Eprime_nonneg (f : Hf) : 0 ≤ S.Eprime f := by
  unfold Eprime
  apply mul_nonneg (by positivity)
  exact Finset.sum_nonneg (fun x _ => sq_nonneg _)

lemma k_orth_U (f : Hf) (F : Hc) : ⟪S.k f, S.fam.emb.U F⟫ = 0 := by
  simpa [SplitSystem.k] using S.orth_U f F

/-- `P_c = U Econd`, the orthogonal projection onto coarse functions. -/
noncomputable def Pc : OrthProj Hf where
  P := S.fam.emb.U.comp S.Econd
  idem := by
    intro f
    change S.fam.emb.U (S.Econd (S.fam.emb.U (S.Econd f))) =
      S.fam.emb.U (S.Econd f)
    rw [S.Econd_U]
  inner_eq := by
    intro f g
    have hf : f = S.k f + S.fam.emb.U (S.Econd f) := by
      unfold SplitSystem.k; abel
    have hg : g = S.k g + S.fam.emb.U (S.Econd g) := by
      unfold SplitSystem.k; abel
    have hkg : ⟪S.fam.emb.U (S.Econd f), S.k g⟫ = 0 := by
      rw [real_inner_comm]
      exact S.k_orth_U g (S.Econd f)
    have hkf : ⟪S.k f, S.fam.emb.U (S.Econd g)⟫ = 0 :=
      S.k_orth_U f (S.Econd g)
    have hleft : ⟪S.fam.emb.U (S.Econd f), g⟫ =
        ⟪S.fam.emb.U (S.Econd f), S.k g⟫ +
          ⟪S.fam.emb.U (S.Econd f), S.fam.emb.U (S.Econd g)⟫ := by
      have h := congrArg (fun z => ⟪S.fam.emb.U (S.Econd f), z⟫) hg
      rw [inner_add_right] at h
      exact h
    have hright : ⟪f, S.fam.emb.U (S.Econd g)⟫ =
        ⟪S.k f, S.fam.emb.U (S.Econd g)⟫ +
          ⟪S.fam.emb.U (S.Econd f), S.fam.emb.U (S.Econd g)⟫ := by
      have h := congrArg (fun z => ⟪z, S.fam.emb.U (S.Econd g)⟫) hf
      rw [inner_add_left] at h
      exact h
    rw [hleft, hright, hkg, hkf, S.fam.emb.inner_map]
    simp

lemma wGen_eq_compl (x : ι) (g : Hc) :
    S.wGen x g = S.Pc.compl.P (S.uGen x g) := rfl

lemma w_norm_sq_le (x : ι) (F : Hc) :
    ‖S.w x F‖ ^ 2 ≤ ‖S.u x F‖ ^ 2 := by
  rw [show S.w x F = S.Pc.compl.P (S.u x F) from rfl]
  exact S.Pc.norm_sub_apply_sq_le (S.u x F)

/-- `(F)` fibre Poincaré / variance inequality. -/
def Fhyp (C_F : ℝ) : Prop :=
  ∀ f : Hf, ‖S.k f‖ ^ 2 ≤ C_F * S.Phi f

/-- `(D)` almost-orthogonality for `w_x(g) = (I-P_c)P'_x(g∘c)`. -/
def Dhyp (R : ℝ) : Prop :=
  ∀ (G : ι → Hc), (∀ x, (S.fam.PT x).P (G x) = 0) →
    ‖∑ x, S.wGen x (G x)‖ ^ 2 ≤ R * ∑ x, ‖S.wGen x (G x)‖ ^ 2

/-- Per-cube Hilbert-space inequality behind Thm. 3.1. -/
lemma per_cube (x : ι) (f : Hf) :
    ‖f - (S.fam.P' x).P f‖ ^ 2 ≥
      ‖f - (S.Pi x).P f‖ ^ 2
        + (‖S.fam.g x (S.Econd f)‖ ^ 2 - ‖S.u x (S.Econd f)‖ ^ 2)
        - 2 * ⟪S.w x (S.Econd f), S.k f⟫ := by
  set F : Hc := S.Econd f with hF
  set kk : Hf := S.k f with hkk
  set gg : Hc := S.fam.g x F with hgg
  set uu : Hf := S.u x F with huu
  set ww : Hf := S.w x F with hww
  set P : Hf →L[ℝ] Hf := (S.fam.P' x).P with hP
  set Q : Hf →L[ℝ] Hf := (S.Pi x).P with hQ
  have hkk_eq : kk = f - S.fam.emb.U F := by
    rw [hkk]
    unfold SplitSystem.k
    rw [← hF]
  have hPgg : P (S.fam.emb.U gg) = uu := by
    rw [hP, huu]
    simp only [SplitSystem.u, SplitSystem.uGen]
    rw [hgg]
  have hF_split : F = (S.fam.PT x).P F + gg := by
    rw [hgg]
    change F = (S.fam.PT x).P F + (F - (S.fam.PT x).P F)
    abel
  have hUF_split : S.fam.emb.U F =
      S.fam.emb.U ((S.fam.PT x).P F) + S.fam.emb.U gg := by
    have h := congrArg S.fam.emb.U hF_split
    rw [map_add] at h
    exact h
  have hPUF : P (S.fam.emb.U F) =
      S.fam.emb.U ((S.fam.PT x).P F) + uu := by
    rw [hUF_split, map_add, hPgg, hP]
    rw [S.fam.compat x F]
  have hmain : f - P f = (kk - P kk) + (S.fam.emb.U gg - uu) := by
    have hf : f = kk + S.fam.emb.U F := by
      rw [hkk_eq]; abel
    have h1 : f - P f = (kk + S.fam.emb.U F) - P (kk + S.fam.emb.U F) :=
      congrArg (fun z => z - P z) hf
    have h2 : (kk + S.fam.emb.U F) - P (kk + S.fam.emb.U F) =
        (kk - P kk) + (S.fam.emb.U F - P (S.fam.emb.U F)) := by
      rw [map_add]; abel
    have h3 : S.fam.emb.U F - P (S.fam.emb.U F) = S.fam.emb.U gg - uu := by
      rw [hPUF, hUF_split]
      abel
    calc
      f - P f = (kk + S.fam.emb.U F) - P (kk + S.fam.emb.U F) := h1
      _ = (kk - P kk) + (S.fam.emb.U F - P (S.fam.emb.U F)) := h2
      _ = (kk - P kk) + (S.fam.emb.U gg - uu) := by rw [h3]
  have hnorm_main : ‖f - P f‖ ^ 2 =
      ‖kk - P kk‖ ^ 2 + ‖S.fam.emb.U gg - uu‖ ^ 2
        + 2 * ⟪kk - P kk, S.fam.emb.U gg - uu⟫ := by
    rw [hmain, norm_add_sq_real]
  have hug_norm : ‖S.fam.emb.U gg - uu‖ ^ 2 = ‖gg‖ ^ 2 - ‖uu‖ ^ 2 := by
    have hdec := (S.fam.P' x).norm_sq_eq_apply_add_sub (S.fam.emb.U gg)
    have hP'gg : (S.fam.P' x).P (S.fam.emb.U gg) = uu := by
      simpa [hP] using hPgg
    rw [hP'gg] at hdec
    have hUnorm : ‖S.fam.emb.U gg‖ ^ 2 = ‖gg‖ ^ 2 := by
      rw [S.fam.emb.norm_map]
    rw [hUnorm] at hdec
    linarith
  have hsecond : ⟪P kk, S.fam.emb.U gg - uu⟫ = 0 := by
    have h := (S.fam.P' x).apply_sub_apply_inner_eq_zero kk (S.fam.emb.U gg)
    have hP'gg : (S.fam.P' x).P (S.fam.emb.U gg) = uu := by
      simpa [hP] using hPgg
    rw [hP'gg] at h
    rw [hP]
    exact h
  have hw_eq : ww = uu - S.fam.emb.U (S.Econd uu) := by
    rw [hww, huu]
    rfl
  have hkg : ⟪kk, S.fam.emb.U gg⟫ = 0 := by
    rw [hkk]
    exact S.k_orth_U f gg
  have hku : ⟪kk, uu⟫ = ⟪ww, kk⟫ := by
    have hsum : uu = ww + S.fam.emb.U (S.Econd uu) := by
      rw [hw_eq]; abel
    have h1 : ⟪kk, uu⟫ = ⟪kk, ww⟫ + ⟪kk, S.fam.emb.U (S.Econd uu)⟫ := by
      have h := congrArg (fun z => ⟪kk, z⟫) hsum
      rw [inner_add_right] at h
      exact h
    have hz : ⟪kk, S.fam.emb.U (S.Econd uu)⟫ = 0 := by
      rw [hkk]
      exact S.k_orth_U f (S.Econd uu)
    rw [h1, hz, add_zero, real_inner_comm]
  have hfirst : ⟪kk, S.fam.emb.U gg - uu⟫ = -⟪ww, kk⟫ := by
    rw [inner_sub_right, hkg, hku, zero_sub]
  have hcross : ⟪kk - P kk, S.fam.emb.U gg - uu⟫ = -⟪ww, kk⟫ := by
    rw [inner_sub_left, hsecond, hfirst]
    ring
  have hQP : Q (P kk) = P kk := by
    have h := S.pi_le x kk
    rw [← hP, ← hQ] at h
    exact h
  have hQidem : Q (Q kk) = Q kk := by
    rw [hQ]
    exact (S.Pi x).idem kk
  have horthQP : ⟪kk - Q kk, Q kk - P kk⟫ = 0 := by
    have hz := (S.Pi x).inner_sub_apply_eq_zero kk (Q kk - P kk)
    rw [← hQ] at hz
    have hfix : Q (Q kk - P kk) = Q kk - P kk := by
      rw [map_sub, hQidem, hQP]
    rwa [hfix] at hz
  have hQP_fix : Q (S.fam.emb.U F) = S.fam.emb.U F := by
    have h := S.pi_U x F
    rw [← hQ] at h
    exact h
  have hnormQP : ‖kk - P kk‖ ^ 2 = ‖kk - Q kk‖ ^ 2 + ‖Q kk - P kk‖ ^ 2 := by
    have hdec : kk - P kk = (kk - Q kk) + (Q kk - P kk) := by abel
    rw [hdec, norm_add_sq_real, horthQP]
    ring
  have hkkQ : kk - Q kk = f - Q f := by
    have hkQ : Q kk = Q f - S.fam.emb.U F := by
      rw [hkk_eq, map_sub, hQP_fix]
    have h1 := congrArg (fun z => z - Q kk) hkk_eq
    have h2 := congrArg (fun z => (f - S.fam.emb.U F) - z) hkQ
    calc
      kk - Q kk = (f - S.fam.emb.U F) - Q kk := h1
      _ = (f - S.fam.emb.U F) - (Q f - S.fam.emb.U F) := h2
      _ = f - Q f := by abel
  have hlower : ‖f - Q f‖ ^ 2 ≤ ‖kk - P kk‖ ^ 2 := by
    rw [hnormQP]
    have hrew : ‖kk - Q kk‖ ^ 2 = ‖f - Q f‖ ^ 2 := by rw [hkkQ]
    rw [← hrew]
    nlinarith [sq_nonneg ‖Q kk - P kk‖]
  rw [hcross, hug_norm] at hnorm_main
  nlinarith [hnorm_main, hlower]

/-- Summed inequality over cubes. -/
lemma sum_main (hX : S.fam.XAvg ε) (f : Hf) :
    ∑ x, ‖f - (S.fam.P' x).P f‖ ^ 2 ≥
      ∑ x, ‖f - (S.Pi x).P f‖ ^ 2
        + (1 - ε) * S.Sigma0 (S.Econd f)
        - 2 * ⟪S.W (S.Econd f), S.k f⟫ := by
  have hsum : ∑ x, ‖f - (S.fam.P' x).P f‖ ^ 2 ≥
      ∑ x, (‖f - (S.Pi x).P f‖ ^ 2
        + (‖S.fam.g x (S.Econd f)‖ ^ 2 - ‖S.u x (S.Econd f)‖ ^ 2)
        - 2 * ⟪S.w x (S.Econd f), S.k f⟫) :=
    Finset.sum_le_sum (fun x _ => S.per_cube x f)
  have hX' : ∑ x, ‖S.u x (S.Econd f)‖ ^ 2 ≤
      ε * S.Sigma0 (S.Econd f) := by
    simpa [SplitSystem.u, SplitSystem.Sigma0] using hX (S.Econd f)
  have hg_diff : ∑ x, (‖S.fam.g x (S.Econd f)‖ ^ 2 -
      ‖S.u x (S.Econd f)‖ ^ 2) ≥ (1 - ε) * S.Sigma0 (S.Econd f) := by
    rw [Finset.sum_sub_distrib]
    unfold SplitSystem.Sigma0
    nlinarith [hX']
  have hinner_sum : ∑ x, ⟪S.w x (S.Econd f), S.k f⟫ =
      ⟪S.W (S.Econd f), S.k f⟫ := by
    have h := sum_inner Finset.univ
      (fun x => S.w x (S.Econd f)) (S.k f)
    simpa [SplitSystem.W] using h.symm
  have hsum_expand : ∑ x, (‖f - (S.Pi x).P f‖ ^ 2
        + (‖S.fam.g x (S.Econd f)‖ ^ 2 - ‖S.u x (S.Econd f)‖ ^ 2)
        - 2 * ⟪S.w x (S.Econd f), S.k f⟫) =
      ∑ x, ‖f - (S.Pi x).P f‖ ^ 2
        + ∑ x, (‖S.fam.g x (S.Econd f)‖ ^ 2 - ‖S.u x (S.Econd f)‖ ^ 2)
        - 2 * ∑ x, ⟪S.w x (S.Econd f), S.k f⟫ := by
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  rw [hsum_expand, hinner_sum] at hsum
  linarith

/-- Scalar Cauchy-Schwarz/AM-GM bound used in the split theorem. -/
lemma abs_inner_le {W k : Hf} {Φ Σ ε R CF η : ℝ} {n : ℝ}
    (hW : ‖W‖ ^ 2 ≤ R * ε * Σ) (hk : ‖k‖ ^ 2 ≤ CF * Φ)
    (hε : 0 ≤ ε) (hR : 0 ≤ R) (hCF : 0 ≤ CF)
    (hΦ : 0 ≤ Φ) (hΣ : 0 ≤ Σ) (hη : 0 ≤ η) (hn : 0 < n)
    (hprod : ε * R * CF ≤ η ^ 2 * n ^ 4) :
    2 * |⟪W, k⟫| ≤ η * Σ + η * n ^ 4 * Φ := by
  have hcs : |⟪W, k⟫| ≤ ‖W‖ * ‖k‖ := abs_real_inner_le_norm W k
  have hsq : (2 * ‖W‖ * ‖k‖) ^ 2 ≤ (η * Σ + η * n ^ 4 * Φ) ^ 2 := by
    have hRεΣ : 0 ≤ R * ε * Σ := mul_nonneg (mul_nonneg hR hε) hΣ
    have h1 : ‖W‖ ^ 2 * ‖k‖ ^ 2 ≤ (R * ε * Σ) * (CF * Φ) :=
      mul_le_mul hW hk (sq_nonneg _) hRεΣ
    have h2 : (R * ε * Σ) * (CF * Φ) = (R * ε * CF) * (Σ * Φ) := by ring
    have h3 : (R * ε * CF) * (Σ * Φ) ≤ (η ^ 2 * n ^ 4) * (Σ * Φ) :=
      mul_le_mul_of_nonneg_right hprod (mul_nonneg hΣ hΦ)
    have h4 : 0 ≤ (η * Σ - η * n ^ 4 * Φ) ^ 2 := sq_nonneg _
    nlinarith [h1, h2, h3, h4]
  have hL0 : 0 ≤ 2 * ‖W‖ * ‖k‖ := by positivity
  have hn4 : 0 ≤ n ^ 4 := pow_nonneg (le_of_lt hn) 4
  have hR0 : 0 ≤ η * Σ + η * n ^ 4 * Φ := by
    have h1 : 0 ≤ η * Σ := mul_nonneg hη hΣ
    have h2 : 0 ≤ η * n ^ 4 * Φ := mul_nonneg (mul_nonneg hη hn4) hΦ
    linarith
  have hsqrt := Real.sqrt_le_sqrt hsq
  have h2ab : 2 * ‖W‖ * ‖k‖ ≤ η * Σ + η * n ^ 4 * Φ := by
    rwa [Real.sqrt_sq hL0, Real.sqrt_sq hR0] at hsqrt
  nlinarith [hcs, h2ab]

/-- The averaged split inequality (report Thm. 3.1), one-sided form. -/
theorem split_inequality {C_F ε R η : ℝ}
    (hF : S.Fhyp C_F) (hX : S.fam.XAvg ε) (hD : S.Dhyp R)
    (hε : 0 ≤ ε) (hR : 0 ≤ R) (hCF : 0 ≤ C_F) (hη0 : 0 ≤ η)
    (hprod : ε * R * C_F ≤ η ^ 2 * (S.n' ^ 4)) :
    ∀ f : Hf,
      S.Eprime f ≥ (1 - η) * S.Phi f
        + (1 - ε - η) * ((1 / S.n' ^ 4) * S.Sigma0 (S.Econd f)) := by
  intro f
  have hsum := S.sum_main hX f
  have hW : ‖S.W (S.Econd f)‖ ^ 2 ≤ R * ε * S.Sigma0 (S.Econd f) := by
    have hG : ∀ x, (S.fam.PT x).P (S.fam.g x (S.Econd f)) = 0 := by
      intro x
      unfold CubeFamily.g
      exact (S.fam.PT x).apply_compl_apply_eq_zero (S.Econd f)
    have hD' := hD (fun x => S.fam.g x (S.Econd f)) hG
    have hsumw : ∑ x, ‖S.w x (S.Econd f)‖ ^ 2 ≤
        ε * S.Sigma0 (S.Econd f) := by
      calc
        ∑ x, ‖S.w x (S.Econd f)‖ ^ 2
            ≤ ∑ x, ‖S.u x (S.Econd f)‖ ^ 2 :=
              Finset.sum_le_sum (fun x _ => S.w_norm_sq_le x (S.Econd f))
        _ ≤ ε * S.Sigma0 (S.Econd f) := by
              simpa [SplitSystem.u, SplitSystem.Sigma0] using hX (S.Econd f)
    calc
      ‖S.W (S.Econd f)‖ ^ 2
          ≤ R * ∑ x, ‖S.w x (S.Econd f)‖ ^ 2 := by
            simpa [SplitSystem.W, SplitSystem.w] using hD'
      _ ≤ R * (ε * S.Sigma0 (S.Econd f)) :=
            mul_le_mul_of_nonneg_left hsumw hR
      _ = R * ε * S.Sigma0 (S.Econd f) := by ring
  have hinner := abs_inner_le (W := S.W (S.Econd f)) (k := S.k f)
    (Φ := S.Phi f) (Σ := S.Sigma0 (S.Econd f))
    (ε := ε) (R := R) (CF := C_F) (η := η) (n := S.n')
    hW (hF f) hε hR hCF (S.Phi_nonneg f) (S.Sigma0_nonneg (S.Econd f))
    hη0 S.hn' hprod
  have hneg : -2 * ⟪S.W (S.Econd f), S.k f⟫ ≥
      -(η * S.Sigma0 (S.Econd f) + η * S.n' ^ 4 * S.Phi f) := by
    have habs : ⟪S.W (S.Econd f), S.k f⟫ ≤
        |⟪S.W (S.Econd f), S.k f⟫| := le_abs_self _
    linarith
  have hPhi_raw : S.n' ^ 4 * S.Phi f =
      ∑ x, ‖f - (S.Pi x).P f‖ ^ 2 := by
    unfold SplitSystem.Phi
    have hn4 : S.n' ^ 4 ≠ 0 := by positivity
    field_simp
  have hraw : ∑ x, ‖f - (S.fam.P' x).P f‖ ^ 2 ≥
      (1 - η) * (∑ x, ‖f - (S.Pi x).P f‖ ^ 2)
        + (1 - ε - η) * S.Sigma0 (S.Econd f) := by
    nlinarith [hsum, hneg, hPhi_raw]
  have hinv : 0 ≤ 1 / S.n' ^ 4 := by positivity
  have hmul := mul_le_mul_of_nonneg_left hraw hinv
  have hrew : (1 / S.n' ^ 4) *
      ((1 - η) * (∑ x, ‖f - (S.Pi x).P f‖ ^ 2) +
        (1 - ε - η) * S.Sigma0 (S.Econd f)) =
      (1 - η) * S.Phi f
        + (1 - ε - η) * ((1 / S.n' ^ 4) * S.Sigma0 (S.Econd f)) := by
    unfold SplitSystem.Phi
    ring
  have hE : S.Eprime f =
      (1 / S.n' ^ 4) * ∑ x, ‖f - (S.fam.P' x).P f‖ ^ 2 := rfl
  rw [hrew] at hmul
  rwa [← hE]

/-- The averaged split theorem in `S(n',n;C_A,C_B)` form with
`C_A = C_F/(1-η)`, `C_B = 1/(1-ε_X-η)`. -/
theorem split_S {C_F ε R η : ℝ} (Ecoarse : Hc → ℝ)
    (hcoarse : ∀ F : Hc, Ecoarse F ≤ (1 / S.n' ^ 4) * S.Sigma0 F)
    (hF : S.Fhyp C_F) (hX : S.fam.XAvg ε) (hD : S.Dhyp R)
    (hε : 0 ≤ ε) (hR : 0 ≤ R) (hCF : 0 < C_F) (hη0 : 0 ≤ η)
    (hprod : ε * R * C_F ≤ η ^ 2 * (S.n' ^ 4))
    (hη1 : η < 1) (hεη : ε + η < 1) :
    ∀ f : Hf,
      ‖S.k f‖ ^ 2 / (C_F / (1 - η))
        + Ecoarse (S.Econd f) / (1 / (1 - ε - η)) ≤ S.Eprime f := by
  intro f
  have hmain := S.split_inequality hF hX hD hε hR (le_of_lt hCF) hη0 hprod f
  have hηp : 0 < 1 - η := by linarith
  have hden : 0 < 1 - ε - η := by linarith
  have hk := hF f
  have hterm1 : ‖S.k f‖ ^ 2 / (C_F / (1 - η)) ≤ (1 - η) * S.Phi f := by
    have hcoef : 0 ≤ (1 - η) / C_F := div_nonneg (le_of_lt hηp) (le_of_lt hCF)
    have h := mul_le_mul_of_nonneg_left hk hcoef
    have hCF0 : C_F ≠ 0 := ne_of_gt hCF
    have h1 : ‖S.k f‖ ^ 2 / (C_F / (1 - η)) =
        ((1 - η) / C_F) * ‖S.k f‖ ^ 2 := by
      field_simp [hCF0, ne_of_gt hηp]
    rw [h1]
    have h2 : ((1 - η) / C_F) * (C_F * S.Phi f) = (1 - η) * S.Phi f := by
      field_simp [hCF0]
    linarith
  have hterm2 : Ecoarse (S.Econd f) / (1 / (1 - ε - η)) ≤
      (1 - ε - η) * ((1 / S.n' ^ 4) * S.Sigma0 (S.Econd f)) := by
    have h1 : Ecoarse (S.Econd f) / (1 / (1 - ε - η)) =
        (1 - ε - η) * Ecoarse (S.Econd f) := by
      field_simp [ne_of_gt hden]
    rw [h1]
    exact mul_le_mul_of_nonneg_left (hcoarse (S.Econd f)) (le_of_lt hden)
  calc
    ‖S.k f‖ ^ 2 / (C_F / (1 - η))
        + Ecoarse (S.Econd f) / (1 / (1 - ε - η))
        ≤ (1 - η) * S.Phi f
          + (1 - ε - η) * ((1 / S.n' ^ 4) * S.Sigma0 (S.Econd f)) :=
            add_le_add hterm1 hterm2
    _ ≤ S.Eprime f := hmain

end SplitSystem

end Split

end YM.W31A
