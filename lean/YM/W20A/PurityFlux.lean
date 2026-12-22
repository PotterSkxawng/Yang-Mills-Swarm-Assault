import YM.W20A.Basic

/-!
# W20A.PurityFlux - the sharp purity-flux lemma and its `E` consequences

Formalizes the deterministic core of `E_WILSON_LOOPS.md` §2.1-2.2 at the level
of finite transfer spectra:

* `purity_flux_ge`: `f(θ_flux/(1+θ_0)) ≤ b`, the sharp local purity-flux bound.
* `E_bound_thetaTot_le`: a bracket bound `b ≤ 1/548` forces `θ_tot ≤ qStar`.
* `E_bound_theta0_le`, `E_bound_thetaFlux_le`: neutral and flux trace bounds.
* `twistDeficit`, `twistRatio` and the bounds
  `twistDeficit ≤ qStar/(1+qStar)`,
  `twistRatio ≥ (1-qStar)/(1+qStar)`.

No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W20A

open scoped BigOperators

noncomputable section

namespace FluxSpectrum

variable (F : FluxSpectrum)

/-- Sharp purity-flux inequality: `f(θ_flux/(1+θ_0)) ≤ b`. -/
lemma purity_flux_ge {t : ℕ} (ht : 2 ≤ t) :
    fPurity (F.thetaFlux t / (1 + F.theta0 t)) ≤ F.bTot t := by
  set q : ℝ := F.thetaFlux t / (1 + F.theta0 t) with hq_def
  have hden_pos : 0 < 1 + F.theta0 t := by linarith [F.theta0_nonneg t]
  have hq_nonneg : 0 ≤ q := by
    rw [hq_def]
    exact div_nonneg (F.thetaFlux_nonneg t) (le_of_lt hden_pos)
  have h_c_eq : F.thetaFlux t = q * (1 + F.theta0 t) := by
    rw [hq_def]
    field_simp [ne_of_gt hden_pos]
  have hZt : F.Ztot t = (1 + F.theta0 t) * (1 + q) := by
    unfold FluxSpectrum.Ztot FluxSpectrum.thetaTot
    rw [h_c_eq]
    ring
  have hZ2t_le : F.Ztot (2 * t) ≤ (1 + F.theta0 t) ^ 2 + (F.thetaFlux t) ^ 2 := by
    unfold FluxSpectrum.Ztot FluxSpectrum.thetaTot
    have h1 := F.theta0_two_mul_le_sq ht
    have h2 := F.thetaFlux_two_mul_le_sq ht
    have h0 := F.theta0_nonneg t
    have hsq : (1 + F.theta0 t) ^ 2 = 1 + 2 * F.theta0 t + (F.theta0 t) ^ 2 := by ring
    nlinarith
  have hsum_sq : (1 + F.theta0 t) ^ 2 + (F.thetaFlux t) ^ 2 =
      (1 + F.theta0 t) ^ 2 * (1 + q ^ 2) := by
    rw [h_c_eq]
    ring
  have hlog_le : Real.log (F.Ztot (2 * t)) ≤
      2 * Real.log (1 + F.theta0 t) + Real.log (1 + q ^ 2) := by
    have h := Real.log_le_log (F.Ztot_pos (2 * t)) hZ2t_le
    have hpos1 : 0 < (1 + F.theta0 t) ^ 2 := pow_pos hden_pos 2
    have hpos2 : 0 < 1 + q ^ 2 := by positivity
    calc Real.log (F.Ztot (2 * t))
        ≤ Real.log ((1 + F.theta0 t) ^ 2 + (F.thetaFlux t) ^ 2) := h
      _ = Real.log ((1 + F.theta0 t) ^ 2 * (1 + q ^ 2)) := by rw [hsum_sq]
      _ = Real.log ((1 + F.theta0 t) ^ 2) + Real.log (1 + q ^ 2) :=
            Real.log_mul (ne_of_gt hpos1) (ne_of_gt hpos2)
      _ = 2 * Real.log (1 + F.theta0 t) + Real.log (1 + q ^ 2) := by
            rw [Real.log_pow]
            norm_num
  have hlog_Zt : Real.log (F.Ztot t) =
      Real.log (1 + F.theta0 t) + Real.log (1 + q) := by
    rw [hZt, Real.log_mul (ne_of_gt hden_pos) (by positivity)]
  rw [hq_def]
  unfold fPurity FluxSpectrum.bTot
  rw [hlog_Zt]
  linarith

/-- Total-trace version of the sharp purity bound: `f(θ_tot) ≤ b` (for any `θ_tot`). -/
lemma purity_total_ge {t : ℕ} (ht : 2 ≤ t) :
    fPurity (F.thetaTot t) ≤ F.bTot t := by
  have hZt : F.Ztot t = 1 + F.thetaTot t := rfl
  have hZ2t_le : F.Ztot (2 * t) ≤ 1 + (F.thetaTot t) ^ 2 := by
    unfold FluxSpectrum.Ztot
    have h := F.thetaTot_two_mul_le_sq ht
    linarith
  have hlog := Real.log_le_log (F.Ztot_pos (2 * t)) hZ2t_le
  have hlogZt : Real.log (F.Ztot t) = Real.log (1 + F.thetaTot t) := by rw [hZt]
  unfold fPurity FluxSpectrum.bTot
  rw [hlogZt]
  linarith

/-- `log Z(t) ≤ b(t)`: the bracket dominates the thermal pressure when the trace
does not increase with time. -/
lemma log_Ztot_le_bTot {t : ℕ} (ht : 2 ≤ t) :
    Real.log (F.Ztot t) ≤ F.bTot t := by
  unfold FluxSpectrum.bTot
  have hθ := F.thetaTot_two_mul_le_self ht
  have hZle : F.Ztot (2 * t) ≤ F.Ztot t := by
    unfold FluxSpectrum.Ztot
    linarith
  have hlog := Real.log_le_log (F.Ztot_pos (2 * t)) hZle
  linarith

/-- **E-bound ⇒ total trace small**: if `b(t) ≤ 1/548` then `θ_tot(t) ≤ qStar`. -/
lemma E_bound_thetaTot_le {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) :
    F.thetaTot t ≤ qStar := by
  by_cases hθ1 : F.thetaTot t ≤ 1
  · have hge := F.purity_total_ge ht
    have hqb : fPurity (F.thetaTot t) ≤ 1 / 548 := le_trans hge hb
    exact (fPurity_le_iff_le_qStar (F.thetaTot_nonneg t) hθ1).mp hqb
  · have hgt : 1 < F.thetaTot t := lt_of_not_ge hθ1
    have hlogZ := F.log_Ztot_le_bTot ht
    have hZgt : 2 < F.Ztot t := by
      unfold FluxSpectrum.Ztot
      linarith
    have hlog2 : Real.log 2 < Real.log (F.Ztot t) :=
      Real.log_lt_log (by norm_num) hZgt
    have hlog2gt : (1 : ℝ) / 548 < Real.log 2 := by
      have hc : (1 : ℝ) / 548 < 0.6931471803 := by norm_num
      linarith [Real.log_two_gt_d9]
    linarith

lemma E_bound_theta0_le {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) :
    F.theta0 t ≤ qStar := by
  have htot := F.E_bound_thetaTot_le ht hb
  have hf := F.thetaFlux_nonneg t
  unfold FluxSpectrum.thetaTot at htot
  linarith

lemma fluxRatio_le_qStar {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) :
    F.thetaFlux t / (1 + F.theta0 t) ≤ qStar := by
  have htot := F.E_bound_thetaTot_le ht hb
  have hθ0 := F.theta0_nonneg t
  have hc_nonneg := F.thetaFlux_nonneg t
  have hc_le_tot : F.thetaFlux t ≤ F.thetaTot t := by
    unfold FluxSpectrum.thetaTot
    linarith
  have hc_le_q : F.thetaFlux t ≤ qStar := le_trans hc_le_tot htot
  have hden : (1 : ℝ) ≤ 1 + F.theta0 t := by linarith
  exact le_trans (div_le_self hc_nonneg hden) hc_le_q

lemma E_bound_thetaFlux_le {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) :
    F.thetaFlux t ≤ qStar * (1 + qStar) := by
  have hq := F.fluxRatio_le_qStar ht hb
  have hden_pos : 0 < 1 + F.theta0 t := by linarith [F.theta0_nonneg t]
  have hc_eq : F.thetaFlux t = (F.thetaFlux t / (1 + F.theta0 t)) * (1 + F.theta0 t) := by
    field_simp [ne_of_gt hden_pos]
  rw [hc_eq]
  calc (F.thetaFlux t / (1 + F.theta0 t)) * (1 + F.theta0 t)
      ≤ qStar * (1 + F.theta0 t) := mul_le_mul_of_nonneg_right hq (by linarith)
    _ ≤ qStar * (1 + qStar) := by
        apply mul_le_mul_of_nonneg_left _ (le_of_lt qStar_pos)
        have h0le : F.theta0 t ≤ qStar := F.E_bound_theta0_le ht hb
        linarith

/-! ### Twist ratios -/

/-- Signed flux weight in a subset of sectors (the groups inverted by a
nontrivial centre twist). -/
noncomputable def twistC (t : ℕ) (s : Finset (Fin 7)) : ℝ :=
  ∑ e ∈ s, F.thetaE e t

lemma twistC_nonneg (t : ℕ) (s : Finset (Fin 7)) : 0 ≤ F.twistC t s :=
  Finset.sum_nonneg (fun e _ => F.thetaE_nonneg e t)

lemma twistC_le_thetaFlux (t : ℕ) (s : Finset (Fin 7)) :
    F.twistC t s ≤ F.thetaFlux t := by
  unfold twistC FluxSpectrum.thetaFlux
  simpa using Finset.sum_le_sum_of_subset_of_nonneg (f := fun e : Fin 7 => F.thetaE e t)
    (Finset.subset_univ s) (fun e _ _ => F.thetaE_nonneg e t)

/-- Twist deficit `(1-r)/2 = C/(1+θ_tot)`. -/
noncomputable def twistDeficit (t : ℕ) (s : Finset (Fin 7)) : ℝ :=
  F.twistC t s / (1 + F.thetaTot t)

/-- Twist ratio `r = 1 - 2 C/(1+θ_tot)`. -/
noncomputable def twistRatio (t : ℕ) (s : Finset (Fin 7)) : ℝ :=
  1 - 2 * F.twistDeficit t s

lemma one_add_thetaTot_pos (t : ℕ) : 0 < 1 + F.thetaTot t := by
  linarith [F.thetaTot_nonneg t]

lemma twistDeficit_nonneg (t : ℕ) (s : Finset (Fin 7)) : 0 ≤ F.twistDeficit t s :=
  div_nonneg (F.twistC_nonneg t s) (le_of_lt (F.one_add_thetaTot_pos t))

lemma twistDeficit_le_qStar {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (s : Finset (Fin 7)) :
    F.twistDeficit t s ≤ qStar / (1 + qStar) := by
  have hq := F.fluxRatio_le_qStar ht hb
  have hC := F.twistC_le_thetaFlux t s
  have hden0 : 0 < 1 + F.theta0 t := by linarith [F.theta0_nonneg t]
  have hdenT : 0 < 1 + F.thetaTot t := F.one_add_thetaTot_pos t
  have hstep1 : F.twistDeficit t s ≤ F.thetaFlux t / (1 + F.thetaTot t) := by
    unfold twistDeficit
    exact div_le_div_of_nonneg_right hC (le_of_lt hdenT)
  have hx_nonneg : 0 ≤ F.thetaFlux t / (1 + F.theta0 t) :=
    div_nonneg (F.thetaFlux_nonneg t) (le_of_lt hden0)
  have hstep2 : F.thetaFlux t / (1 + F.thetaTot t) ≤ qStar / (1 + qStar) := by
    have heq : F.thetaFlux t / (1 + F.thetaTot t) =
        (F.thetaFlux t / (1 + F.theta0 t)) /
          (1 + F.thetaFlux t / (1 + F.theta0 t)) := by
      have h1q_pos : 0 < 1 + F.thetaFlux t / (1 + F.theta0 t) := by
        have hq0 := div_nonneg (F.thetaFlux_nonneg t) (le_of_lt hden0)
        linarith
      unfold FluxSpectrum.thetaTot
      field_simp [ne_of_gt hden0, ne_of_gt h1q_pos]
      ring
    rw [heq]
    rw [div_le_div_iff₀ (by linarith) (by linarith)]
    nlinarith [hq, hx_nonneg, qStar_nonneg]
  exact le_trans hstep1 hstep2

lemma twistRatio_ge {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (s : Finset (Fin 7)) :
    (1 - qStar) / (1 + qStar) ≤ F.twistRatio t s := by
  have hd := F.twistDeficit_le_qStar ht hb s
  unfold twistRatio
  have hv : 1 - 2 * (qStar / (1 + qStar)) = (1 - qStar) / (1 + qStar) := by
    have hpos : (1 + qStar) ≠ 0 := by linarith [qStar_pos]
    field_simp [hpos]
    ring
  linarith

lemma one_sub_twistRatio_div_two (t : ℕ) (s : Finset (Fin 7)) :
    (1 - F.twistRatio t s) / 2 = F.twistDeficit t s := by
  unfold twistRatio
  ring

end FluxSpectrum

end

end YM.W20A
