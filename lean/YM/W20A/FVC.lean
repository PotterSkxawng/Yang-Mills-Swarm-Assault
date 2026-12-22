import YM.W20A.EConsequences

/-!
# W20A.FVC - the finite-volume confinement package implies Smith's defect `E`

At the level of four finite transfer spectra (`FourTorusSpectrum`, one for each
transverse torus of side lengths `(2S,2S,2S)`, `(2S,2S,S)`, `(2S,S,S)`,
`(S,S,S)` with telescoping weights `8,4,2,1`), this module formalizes the
deterministic implication of `E_WILSON_LOOPS.md` §4.2 (Smith Lemma 10.80(b)):

If on all four tori the excited spectrum is gapped by `δ = m a` (`λ_j ≤ e^{-δ}`)
and the short-time excited trace satisfies `θ(t_ref) ≤ Θ`, with
`ℓ_0 ≥ ℓ_ref + m^{-1} log(2055 Θ)`, then
`D = ∑ w_i b_i(t) ≤ 30 Θ e^{-m(ℓ_0-ℓ_ref)} ≤ 2/137`.

No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W20A

open scoped BigOperators

noncomputable section

/-- Telescoping weights of the four transverse tori (Smith Prop. 4.36). -/
def torusWeight : Fin 4 → ℝ := ![8, 4, 2, 1]

lemma torusWeight_nonneg (i : Fin 4) : 0 ≤ torusWeight i := by
  fin_cases i <;> norm_num [torusWeight]

lemma sum_torusWeight : ∑ i : Fin 4, torusWeight i = 15 := by
  simp [Fin.sum_univ_four, torusWeight]
  norm_num

/-- Four finite transfer spectra (excited eigenvalues only; the vacuum
eigenvalue `1` is implicit). -/
structure FourTorusSpectrum where
  eig : Fin 4 → ℕ → ℝ
  eig_nonneg : ∀ i j, 0 ≤ eig i j
  eig_le_one : ∀ i j, eig i j ≤ 1
  eig_sq : ∀ i, Summable fun j => (eig i j) ^ 2

namespace FourTorusSpectrum

variable (X : FourTorusSpectrum)

/-- Excited trace `θ_i(t)` on torus `i`. -/
noncomputable def theta4 (i : Fin 4) (t : ℕ) : ℝ := ∑' j, (X.eig i j) ^ t

/-- Normalized thermal trace `Z_i(t) = 1 + θ_i(t)`. -/
noncomputable def Z4 (i : Fin 4) (t : ℕ) : ℝ := 1 + X.theta4 i t

/-- Bracket `b_i(t) = 2 log Z_i(t) - log Z_i(2t)`. -/
noncomputable def b4 (i : Fin 4) (t : ℕ) : ℝ :=
  2 * Real.log (X.Z4 i t) - Real.log (X.Z4 i (2 * t))

/-- Smith defect `D(t) = ∑_i w_i b_i(t)` with weights `(8,4,2,1)`. -/
noncomputable def D4 (t : ℕ) : ℝ :=
  ∑ i : Fin 4, torusWeight i * X.b4 i t

lemma summable_eig_pow (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    Summable fun j => (X.eig i j) ^ t :=
  summable_pow_of_sq (X.eig_nonneg i) (X.eig_le_one i) (X.eig_sq i) ht

lemma theta4_nonneg (i : Fin 4) (t : ℕ) : 0 ≤ X.theta4 i t :=
  tsum_nonneg (fun j => pow_nonneg (X.eig_nonneg i j) t)

lemma Z4_pos (i : Fin 4) (t : ℕ) : 0 < X.Z4 i t := by
  unfold Z4
  linarith [X.theta4_nonneg i t]

lemma Z4_ge_one (i : Fin 4) (t : ℕ) : 1 ≤ X.Z4 i t := by
  unfold Z4
  linarith [X.theta4_nonneg i t]

lemma theta4_two_mul_le_sq (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.theta4 i (2 * t) ≤ (X.theta4 i t) ^ 2 := by
  unfold theta4
  have hsumm : Summable fun j => (X.eig i j) ^ t := X.summable_eig_pow i ht
  have hfun : (fun j => (X.eig i j) ^ (2 * t)) =
      fun j => ((X.eig i j) ^ t) ^ 2 := by
    funext j
    rw [mul_comm 2 t, pow_mul]
  rw [hfun]
  exact tsum_sq_le_sq_tsum (fun j => pow_nonneg (X.eig_nonneg i j) t) hsumm

lemma Z4_two_mul_le_sq (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.Z4 i (2 * t) ≤ (X.Z4 i t) ^ 2 := by
  unfold Z4
  have h := X.theta4_two_mul_le_sq i ht
  have h0 := X.theta4_nonneg i t
  nlinarith

/-- Nonnegativity of each bracket `b_i(t)`. -/
lemma b4_nonneg (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) : 0 ≤ X.b4 i t := by
  have hZ := X.Z4_two_mul_le_sq i ht
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hZ
  have hlog2 : Real.log ((X.Z4 i t) ^ 2) = 2 * Real.log (X.Z4 i t) := by
    rw [Real.log_pow]
    norm_num
  unfold b4
  linarith

lemma D4_nonneg {t : ℕ} (ht : 2 ≤ t) : 0 ≤ X.D4 t := by
  unfold D4
  apply Finset.sum_nonneg
  intro i _
  exact mul_nonneg (torusWeight_nonneg i) (X.b4_nonneg i ht)

/-- Elementary upper bound `b_i(t) ≤ 2 θ_i(t)` using `log(1+x) ≤ x`. -/
lemma b4_le_two_theta4 (i : Fin 4) (t : ℕ) :
    X.b4 i t ≤ 2 * X.theta4 i t := by
  unfold b4 Z4
  have hlog_nonneg : 0 ≤ Real.log (1 + X.theta4 i (2 * t)) :=
    Real.log_nonneg (by linarith [X.theta4_nonneg i (2 * t)])
  have hlog_le : Real.log (1 + X.theta4 i t) ≤ X.theta4 i t := by
    have h := Real.log_le_sub_one_of_pos
      (by linarith [X.theta4_nonneg i t] : 0 < 1 + X.theta4 i t)
    linarith
  linarith

/-- Spectral decay from a gap `δ` per time step: `θ_i(t) ≤ e^{-δ(t-t_ref)} θ_i(t_ref)`. -/
lemma theta4_decay (i : Fin 4) {tRef t : ℕ} (htRef : 2 ≤ tRef) (ht : tRef ≤ t)
    {δ : ℝ} (hgap : ∀ j, X.eig i j ≤ Real.exp (-δ)) :
    X.theta4 i t ≤ Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * X.theta4 i tRef := by
  have ht2 : 2 ≤ t := le_trans htRef ht
  have hMeq : t = tRef + (t - tRef) := by omega
  have hterm : ∀ j, (X.eig i j) ^ t ≤
      Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * (X.eig i j) ^ tRef := by
    intro j
    have hbase : X.eig i j ≤ Real.exp (-δ) := hgap j
    have hpow_le : (X.eig i j) ^ (t - tRef) ≤ (Real.exp (-δ)) ^ (t - tRef) :=
      pow_le_pow_left₀ (X.eig_nonneg i j) hbase _
    have hexp : (Real.exp (-δ)) ^ (t - tRef) =
        Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) := by
      rw [← Real.exp_natCast_mul]
      congr 1
      ring
    have hpow : (X.eig i j) ^ t = (X.eig i j) ^ tRef * (X.eig i j) ^ (t - tRef) := by
      conv_lhs => rw [hMeq]
      rw [pow_add]
    rw [hpow]
    calc (X.eig i j) ^ tRef * (X.eig i j) ^ (t - tRef)
        ≤ (X.eig i j) ^ tRef * Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) := by
          apply mul_le_mul_of_nonneg_left (le_trans hpow_le (le_of_eq hexp))
            (pow_nonneg (X.eig_nonneg i j) tRef)
      _ = Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * (X.eig i j) ^ tRef := by ring
  have hsumm_f : Summable fun j => (X.eig i j) ^ t := X.summable_eig_pow i ht2
  have hsumm_ref : Summable fun j => (X.eig i j) ^ tRef := X.summable_eig_pow i htRef
  have hsumm_rhs : Summable fun j =>
      Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * (X.eig i j) ^ tRef :=
    hsumm_ref.mul_left _
  calc X.theta4 i t = ∑' j, (X.eig i j) ^ t := rfl
    _ ≤ ∑' j, Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * (X.eig i j) ^ tRef :=
        Summable.tsum_le_tsum hterm hsumm_f hsumm_rhs
    _ = Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * ∑' j, (X.eig i j) ^ tRef :=
        tsum_mul_left
    _ = Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * X.theta4 i tRef := rfl

lemma theta4_decay_le (i : Fin 4) {tRef t : ℕ} (htRef : 2 ≤ tRef) (ht : tRef ≤ t)
    {δ Θ : ℝ} (hgap : ∀ j, X.eig i j ≤ Real.exp (-δ))
    (hshort : X.theta4 i tRef ≤ Θ) :
    X.theta4 i t ≤ Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * Θ := by
  have hdec := X.theta4_decay i htRef ht hgap
  exact le_trans hdec (mul_le_mul_of_nonneg_left hshort (le_of_lt (Real.exp_pos _)))

/-- **FVC ⇒ E (per-step transfer-spectrum form).** -/
theorem FVC_implies_E_core {tRef t : ℕ} (htRef : 2 ≤ tRef) (htle : tRef ≤ t)
    {δ Θ : ℝ} (hΘ : 0 ≤ Θ)
    (hgap : ∀ i j, X.eig i j ≤ Real.exp (-δ))
    (hshort : ∀ i, X.theta4 i tRef ≤ Θ)
    (hlen : Real.log (2055 * Θ) ≤ δ * ((t - tRef : ℕ) : ℝ)) :
    X.D4 t ≤ 2 / 137 := by
  have hθ_bound : ∀ i, X.theta4 i t ≤ 1 / 2055 := by
    intro i
    have hdec := X.theta4_decay_le i htRef htle (hgap i) (hshort i)
    by_cases hΘ0 : Θ = 0
    · rw [hΘ0, mul_zero] at hdec
      have hnn := X.theta4_nonneg i t
      linarith
    · have hΘpos : 0 < Θ := lt_of_le_of_ne hΘ (Ne.symm hΘ0)
      have h2055pos : 0 < 2055 * Θ := mul_pos (by norm_num) hΘpos
      have hexp_le : Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) ≤ 1 / (2055 * Θ) := by
        have hle : Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) ≤
            Real.exp (- Real.log (2055 * Θ)) := by
          apply Real.exp_le_exp.mpr
          linarith
        have hexp_neglog : Real.exp (- Real.log (2055 * Θ)) = 1 / (2055 * Θ) := by
          rw [Real.exp_neg, Real.exp_log h2055pos, one_div]
        rwa [hexp_neglog] at hle
      have hmul : Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * Θ ≤ 1 / 2055 := by
        calc Real.exp (-δ * ((t - tRef : ℕ) : ℝ)) * Θ
            ≤ (1 / (2055 * Θ)) * Θ :=
              mul_le_mul_of_nonneg_right hexp_le (le_of_lt hΘpos)
          _ = 1 / 2055 := by
              field_simp [ne_of_gt hΘpos]
      exact le_trans hdec hmul
  have hb_le : ∀ i, X.b4 i t ≤ 2 / 2055 := by
    intro i
    have h1 := X.b4_le_two_theta4 i t
    have h2 := hθ_bound i
    linarith
  calc X.D4 t = ∑ i : Fin 4, torusWeight i * X.b4 i t := rfl
    _ ≤ ∑ i : Fin 4, torusWeight i * (2 / 2055) := by
        apply Finset.sum_le_sum
        intro i _
        exact mul_le_mul_of_nonneg_left (hb_le i) (torusWeight_nonneg i)
    _ = (∑ i : Fin 4, torusWeight i) * (2 / 2055) := by rw [Finset.sum_mul]
    _ = 2 / 137 := by
        rw [sum_torusWeight]
        norm_num

/-- **FVC ⇒ E (physical units form).**  `ℓ0 = t a`, `ℓref = tRef a`, gap `m`,
reference thermal trace `Θ`, and `ℓ0 ≥ ℓref + m^{-1} log(2055 Θ)`. -/
theorem FVC_implies_E_physical {a m ℓ0 ℓref Θ : ℝ} {tRef t : ℕ}
    (_ha : 0 < a) (hm : 0 < m)
    (htRef : 2 ≤ tRef) (htle : tRef ≤ t)
    (hℓ0 : ℓ0 = (t : ℝ) * a) (hℓref : ℓref = (tRef : ℝ) * a)
    (hΘ : 0 ≤ Θ)
    (hgap : ∀ i j, X.eig i j ≤ Real.exp (-(m * a)))
    (hshort : ∀ i, X.theta4 i tRef ≤ Θ)
    (hlen : ℓ0 ≥ ℓref + (1 / m) * Real.log (2055 * Θ)) :
    X.D4 t ≤ 2 / 137 := by
  apply X.FVC_implies_E_core htRef htle hΘ hgap hshort
  have hsub : ℓ0 - ℓref = ((t - tRef : ℕ) : ℝ) * a := by
    rw [hℓ0, hℓref, Nat.cast_sub htle]
    ring
  have h1 : (1 / m) * Real.log (2055 * Θ) ≤ ℓ0 - ℓref := by linarith
  have h2 : m * ((1 / m) * Real.log (2055 * Θ)) ≤ m * (ℓ0 - ℓref) :=
    mul_le_mul_of_nonneg_left h1 (le_of_lt hm)
  have hmul_eq : m * ((1 / m) * Real.log (2055 * Θ)) = Real.log (2055 * Θ) := by
    field_simp [ne_of_gt hm]
  have h3 : Real.log (2055 * Θ) ≤ m * (ℓ0 - ℓref) := by linarith
  rw [hsub] at h3
  have h4 : m * (((t - tRef : ℕ) : ℝ) * a) = (m * a) * ((t - tRef : ℕ) : ℝ) := by ring
  rw [h4] at h3
  exact h3

/-- Weight-8 projection of `D ≤ 2/137`: the all-`ℓ_0` bracket is at most `1/548`. -/
lemma D4_le_implies_b4_zero_le {t : ℕ} (ht : 2 ≤ t) (hD : X.D4 t ≤ 2 / 137) :
    X.b4 0 t ≤ 1 / 548 := by
  have hterm_nonneg : ∀ i ∈ Finset.univ, 0 ≤ torusWeight i * X.b4 i t := by
    intro i _
    exact mul_nonneg (torusWeight_nonneg i) (X.b4_nonneg i ht)
  have hsingle : torusWeight 0 * X.b4 0 t ≤ X.D4 t := by
    unfold D4
    exact Finset.single_le_sum hterm_nonneg (Finset.mem_univ 0)
  have hw0 : torusWeight 0 = 8 := by norm_num [torusWeight]
  rw [hw0] at hsingle
  linarith

/-- If the total excited trace on the all-`ℓ_0` torus is the union of the
neutral and seven flux sectors of `F`, then `D ≤ 2/137` transfers the bracket
bound `b ≤ 1/548` to `F`. -/
theorem E_four_implies_bTot_le (F : FluxSpectrum) {t : ℕ} (ht : 2 ≤ t)
    (h0 : ∀ s, X.theta4 0 s = F.thetaTot s) (hD : X.D4 t ≤ 2 / 137) :
    F.bTot t ≤ 1 / 548 := by
  have hb := X.D4_le_implies_b4_zero_le ht hD
  have hb4 : X.b4 0 t = F.bTot t := by
    unfold FourTorusSpectrum.b4 FourTorusSpectrum.Z4
      FluxSpectrum.bTot FluxSpectrum.Ztot
    rw [h0 t, h0 (2 * t)]
  rwa [hb4] at hb

end FourTorusSpectrum

end

end YM.W20A
