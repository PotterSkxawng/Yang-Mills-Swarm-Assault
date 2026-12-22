import YM.W20A.PurityFlux

/-!
# W20A.EConsequences - gaps, twist ratio, Wilson loops, finite-volume area law

Deterministic finite-transfer-spectrum consequences of the bracket bound
`b(t) ≤ 1/548` (equivalently Smith `E` at the all-`ℓ_0` torus):

* zero-flux gap: `λ_{0,j}^t ≤ qStar`, i.e. `Δ_0 ≥ (1/(ta)) log(1/qStar)`;
* electric-flux gap: `λ_{e,j}^t ≤ qStar(1+qStar)` for every flux sector,
  i.e. `Δ_flux ≥ (1/(ta)) log(1/(qStar(1+qStar)))`;
* the factor-`7` degenerate version under the explicit assumption that all
  seven flux sectors have the same top eigenvalue;
* winding Wilson-loop spectral decay (`winding_correlator_decay`,
  `winding_flux_decay`);
* the Kovács-Tomboulis rectangular area-law consequence, with the
  reflection-positivity inequality as an explicit hypothesis.

No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W20A

open scoped BigOperators

noncomputable section

/-- General elementary scalar lemma: `x^t ≤ M` with `x ≥ 0`, `M > 0`, `t > 0`
implies `x ≤ exp((log M)/t)`. -/
lemma le_exp_log_div_of_pow_le {x M : ℝ} {t : ℕ} (hx : 0 ≤ x) (_hM : 0 < M)
    (ht : 0 < t) (h : x ^ t ≤ M) :
    x ≤ Real.exp (Real.log M / (t : ℝ)) := by
  by_cases hx0 : x = 0
  · rw [hx0]
    exact le_of_lt (Real.exp_pos _)
  · have hxpos : 0 < x := lt_of_le_of_ne hx (Ne.symm hx0)
    have hp : 0 < x ^ t := pow_pos hxpos t
    have hlog := Real.log_le_log hp h
    rw [Real.log_pow] at hlog
    have htpos : (0 : ℝ) < (t : ℝ) := by exact_mod_cast ht
    have hdiv : Real.log x ≤ Real.log M / (t : ℝ) := by
      rw [le_div_iff₀ htpos]
      linarith
    calc x = Real.exp (Real.log x) := (Real.exp_log hxpos).symm
      _ ≤ Real.exp (Real.log M / (t : ℝ)) := Real.exp_le_exp.mpr hdiv

/-- `M^n = exp(-n log(1/M))` for `M > 0`. -/
lemma pow_eq_exp_neg_log_one_div {M : ℝ} (hM : 0 < M) (n : ℕ) :
    M ^ n = Real.exp (-(n : ℝ) * Real.log (1 / M)) := by
  have hlog : Real.log (1 / M) = -Real.log M := by
    rw [one_div, Real.log_inv]
  rw [hlog]
  have harg : -(n : ℝ) * (-Real.log M) = (n : ℝ) * Real.log M := by ring
  symm
  rw [harg, Real.exp_natCast_mul, Real.exp_log hM]

namespace FluxSpectrum

variable (F : FluxSpectrum)

/-! ### Zero-flux gap -/

lemma zero_flux_gap_pow {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) (j : ℕ) :
    (F.neutral j) ^ t ≤ qStar :=
  le_trans (F.neutral_pow_le_theta0 j ht) (F.E_bound_theta0_le ht hb)

lemma zero_flux_gap_exp {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548) (j : ℕ) :
    F.neutral j ≤ Real.exp (-(Real.log (1 / qStar)) / (t : ℝ)) := by
  have hpow := F.zero_flux_gap_pow ht hb j
  have h := le_exp_log_div_of_pow_le (F.neutral_nonneg j) qStar_pos (by omega : 0 < t) hpow
  convert h using 2
  rw [show (1 : ℝ) / qStar = qStar⁻¹ from one_div _, Real.log_inv]
  ring

/-! ### Electric-flux gap -/

lemma flux_gap_pow {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (e : Fin 7) (j : ℕ) :
    (F.flux e j) ^ t ≤ qStar * (1 + qStar) :=
  le_trans (F.flux_pow_le_thetaFlux e j ht) (F.E_bound_thetaFlux_le ht hb)

lemma flux_gap_exp {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (e : Fin 7) (j : ℕ) :
    F.flux e j ≤
      Real.exp (-(Real.log (1 / (qStar * (1 + qStar)))) / (t : ℝ)) := by
  have hMpos : 0 < qStar * (1 + qStar) := mul_pos qStar_pos (by linarith [qStar_pos])
  have hpow := F.flux_gap_pow ht hb e j
  have h := le_exp_log_div_of_pow_le (F.flux_nonneg e j) hMpos (by omega : 0 < t) hpow
  convert h using 2
  rw [show (1 : ℝ) / (qStar * (1 + qStar)) = (qStar * (1 + qStar))⁻¹ from one_div _,
    Real.log_inv]
  ring

/-- **Factor-7 flux gap under degeneracy.**  If all seven nonzero centre-flux
sectors have the same top eigenvalue `lam`, then `7 lam^t ≤ θ_flux ≤
qStar(1+qStar)`, giving the sharper report constant `log(7/(qStar(1+qStar)))`.
Without this equal-top (degeneracy) hypothesis only the multiplicity-one bound
above is valid. -/
lemma flux_gap_degenerate_pow {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    {lam : ℝ} (hdeg : ∀ e : Fin 7, F.flux e 0 = lam) :
    lam ^ t ≤ qStar * (1 + qStar) / 7 := by
  have h1 : ∑ e : Fin 7, (F.flux e 0) ^ t = 7 * lam ^ t := by
    rw [show (fun e : Fin 7 => (F.flux e 0) ^ t) = fun _ : Fin 7 => lam ^ t by
      funext e
      exact congrArg (fun x : ℝ => x ^ t) (hdeg e)]
    simp
  have h2 : ∑ e : Fin 7, (F.flux e 0) ^ t ≤ F.thetaFlux t := by
    rw [show F.thetaFlux t = ∑ e : Fin 7, F.thetaE e t from rfl]
    exact Finset.sum_le_sum (fun e _ => F.flux_pow_le_thetaE e 0 ht)
  have h3 : 7 * lam ^ t ≤ F.thetaFlux t := by
    rw [← h1]
    exact h2
  have hM := F.E_bound_thetaFlux_le ht hb
  rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 7)]
  linarith

lemma flux_gap_degenerate_exp {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    {lam : ℝ} (hlam0 : 0 ≤ lam) (hdeg : ∀ e : Fin 7, F.flux e 0 = lam) :
    lam ≤ Real.exp (-(Real.log (7 / (qStar * (1 + qStar)))) / (t : ℝ)) := by
  have hMpos : 0 < qStar * (1 + qStar) := mul_pos qStar_pos (by linarith [qStar_pos])
  have hM7pos : 0 < qStar * (1 + qStar) / 7 := by positivity
  have hpow := F.flux_gap_degenerate_pow ht hb hdeg
  have h := le_exp_log_div_of_pow_le hlam0 hM7pos (by omega : 0 < t) hpow
  convert h using 2
  have heq : Real.log (qStar * (1 + qStar) / 7) =
      - Real.log (7 / (qStar * (1 + qStar))) := by
    rw [Real.log_div (ne_of_gt hMpos) (by norm_num),
      Real.log_div (by norm_num) (ne_of_gt hMpos)]
    ring
  rw [heq]

/-! ### Winding Wilson-loop decay -/

/-- Generic spectral decay of a positive spectral weight against energies
bounded below by `Δ`.  This is the deterministic core of report Theorem 3.1(2):
`∑ c_j e^{-t E_j} ≤ e^{-t Δ} ∑ c_j`. -/
lemma winding_correlator_decay {c E : ℕ → ℝ} {Δ t S : ℝ}
    (hc : ∀ j, 0 ≤ c j) (hsum : Summable c) (hS : ∑' j, c j ≤ S)
    (hΔ : ∀ j, Δ ≤ E j) (hΔ0 : 0 ≤ Δ) (ht : 0 ≤ t) :
    ∑' j, c j * Real.exp (-t * E j) ≤ Real.exp (-t * Δ) * S := by
  have hsumm_lhs : Summable fun j => c j * Real.exp (-t * E j) := by
    refine Summable.of_nonneg_of_le (f := c)
      (g := fun j => c j * Real.exp (-t * E j)) ?_ ?_ hsum
    · intro j
      exact mul_nonneg (hc j) (le_of_lt (Real.exp_pos _))
    · intro j
      have hE0 : 0 ≤ E j := le_trans hΔ0 (hΔ j)
      have hexp_le : Real.exp (-t * E j) ≤ 1 := by
        rw [Real.exp_le_one_iff]
        nlinarith [ht, hE0]
      calc c j * Real.exp (-t * E j) ≤ c j * 1 :=
            mul_le_mul_of_nonneg_left hexp_le (hc j)
        _ = c j := mul_one _
  have hterm : ∀ j, c j * Real.exp (-t * E j) ≤ Real.exp (-t * Δ) * c j := by
    intro j
    have hle : Real.exp (-t * E j) ≤ Real.exp (-t * Δ) := by
      apply Real.exp_le_exp.mpr
      nlinarith [ht, hΔ j]
    calc c j * Real.exp (-t * E j) ≤ c j * Real.exp (-t * Δ) :=
          mul_le_mul_of_nonneg_left hle (hc j)
      _ = Real.exp (-t * Δ) * c j := by ring
  have hsumm_rhs : Summable fun j => Real.exp (-t * Δ) * c j := hsum.mul_left _
  calc ∑' j, c j * Real.exp (-t * E j)
      ≤ ∑' j, Real.exp (-t * Δ) * c j :=
        Summable.tsum_le_tsum hterm hsumm_lhs hsumm_rhs
    _ = Real.exp (-t * Δ) * ∑' j, c j := tsum_mul_left
    _ ≤ Real.exp (-t * Δ) * S :=
        mul_le_mul_of_nonneg_left hS (le_of_lt (Real.exp_pos _))

/-- Discrete-time winding-loop decay in a fixed electric-flux sector: a
spectral weight `c` supported on `flux e` decays by at least
`exp(-n log(1/(qStar(1+qStar))))` after `n` time slabs of length `t`. -/
lemma winding_flux_decay {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (e : Fin 7) {c : ℕ → ℝ} (hc : ∀ j, 0 ≤ c j) (hsum : Summable c)
    {S : ℝ} (hS : ∑' j, c j ≤ S) (nstep : ℕ) :
    ∑' j, c j * (F.flux e j) ^ (t * nstep) ≤
      Real.exp (-(nstep : ℝ) * Real.log (1 / (qStar * (1 + qStar)))) * S := by
  set M : ℝ := qStar * (1 + qStar) with hM_def
  have hMpos : 0 < M := by
    rw [hM_def]
    exact mul_pos qStar_pos (by linarith [qStar_pos])
  have hsumm_lhs : Summable fun j => c j * (F.flux e j) ^ (t * nstep) := by
    refine Summable.of_nonneg_of_le (f := c)
      (g := fun j => c j * (F.flux e j) ^ (t * nstep)) ?_ ?_ hsum
    · intro j
      exact mul_nonneg (hc j) (pow_nonneg (F.flux_nonneg e j) _)
    · intro j
      have hle1 : (F.flux e j) ^ (t * nstep) ≤ 1 :=
        pow_le_one₀ (F.flux_nonneg e j) (F.flux_le_one e j)
      calc c j * (F.flux e j) ^ (t * nstep) ≤ c j * 1 :=
            mul_le_mul_of_nonneg_left hle1 (hc j)
        _ = c j := mul_one _
  have hterm : ∀ j, c j * (F.flux e j) ^ (t * nstep) ≤ M ^ nstep * c j := by
    intro j
    have hpow : (F.flux e j) ^ t ≤ M := by
      rw [hM_def]
      exact F.flux_gap_pow ht hb e j
    have hpow2 : ((F.flux e j) ^ t) ^ nstep ≤ M ^ nstep :=
      pow_le_pow_left₀ (pow_nonneg (F.flux_nonneg e j) t) hpow nstep
    have heq : ((F.flux e j) ^ t) ^ nstep = (F.flux e j) ^ (t * nstep) := by
      rw [pow_mul]
    rw [← heq]
    calc c j * ((F.flux e j) ^ t) ^ nstep ≤ c j * M ^ nstep :=
          mul_le_mul_of_nonneg_left hpow2 (hc j)
      _ = M ^ nstep * c j := by ring
  have hsumm_rhs : Summable fun j => M ^ nstep * c j := hsum.mul_left _
  have hsum_le : ∑' j, c j * (F.flux e j) ^ (t * nstep) ≤ M ^ nstep * ∑' j, c j := by
    calc ∑' j, c j * (F.flux e j) ^ (t * nstep)
        ≤ ∑' j, M ^ nstep * c j :=
          Summable.tsum_le_tsum hterm hsumm_lhs hsumm_rhs
      _ = M ^ nstep * ∑' j, c j := tsum_mul_left
  have hMexp : M ^ nstep = Real.exp (-(nstep : ℝ) * Real.log (1 / M)) :=
    pow_eq_exp_neg_log_one_div hMpos nstep
  calc ∑' j, c j * (F.flux e j) ^ (t * nstep)
      ≤ M ^ nstep * ∑' j, c j := hsum_le
    _ = Real.exp (-(nstep : ℝ) * Real.log (1 / M)) * ∑' j, c j := by rw [hMexp]
    _ ≤ Real.exp (-(nstep : ℝ) * Real.log (1 / M)) * S :=
        mul_le_mul_of_nonneg_left hS (le_of_lt (Real.exp_pos _))
    _ = Real.exp (-(nstep : ℝ) * Real.log (1 / (qStar * (1 + qStar)))) * S := by
        rw [hM_def]

/-! ### Rectangular Wilson-loop area law -/

/-- **Kovács-Tomboulis area-law consequence.**  If the reflection-positivity
inequality `W ≤ 2 (twistDeficit)^α` holds (Kovács-Tomboulis eq. (11)), then
`W ≤ 2 (qStar/(1+qStar))^α`. -/
lemma rectangular_area_law_bound {t : ℕ} (ht : 2 ≤ t) (hb : F.bTot t ≤ 1 / 548)
    (s : Finset (Fin 7)) {α W : ℝ} (hα : 0 ≤ α)
    (hKT : W ≤ 2 * (F.twistDeficit t s) ^ α) :
    W ≤ 2 * (qStar / (1 + qStar)) ^ α := by
  have hd := F.twistDeficit_le_qStar ht hb s
  have hd0 := F.twistDeficit_nonneg t s
  have hpow := Real.rpow_le_rpow hd0 hd hα
  calc W ≤ 2 * (F.twistDeficit t s) ^ α := hKT
    _ ≤ 2 * (qStar / (1 + qStar)) ^ α :=
        mul_le_mul_of_nonneg_left hpow (by norm_num)

/-- Same with the twist ratio form of the Kovács-Tomboulis inequality
`W ≤ 2 ((1-r)/2)^α`. -/
lemma rectangular_area_law_bound_of_ratio {t : ℕ} (ht : 2 ≤ t)
    (hb : F.bTot t ≤ 1 / 548) (s : Finset (Fin 7)) {α W : ℝ} (hα : 0 ≤ α)
    (hKT : W ≤ 2 * ((1 - F.twistRatio t s) / 2) ^ α) :
    W ≤ 2 * (qStar / (1 + qStar)) ^ α := by
  rw [F.one_sub_twistRatio_div_two t s] at hKT
  exact F.rectangular_area_law_bound ht hb s hα hKT

/-- Exponential form of the area-law bound:
`W ≤ 2 exp(-log((1+qStar)/qStar) α)`. -/
lemma rectangular_area_law_exp_bound {t : ℕ} (ht : 2 ≤ t)
    (hb : F.bTot t ≤ 1 / 548) (s : Finset (Fin 7)) {α W : ℝ} (hα : 0 ≤ α)
    (hKT : W ≤ 2 * (F.twistDeficit t s) ^ α) :
    W ≤ 2 * Real.exp (-(Real.log ((1 + qStar) / qStar)) * α) := by
  have h := F.rectangular_area_law_bound ht hb s hα hKT
  have hbase_pos : 0 < qStar / (1 + qStar) :=
    div_pos qStar_pos (by linarith [qStar_pos])
  have hratio_pos : 0 < (1 + qStar) / qStar :=
    div_pos (by linarith [qStar_pos]) qStar_pos
  have hrpow : (qStar / (1 + qStar)) ^ α =
      Real.exp (-(Real.log ((1 + qStar) / qStar)) * α) := by
    rw [Real.rpow_def_of_pos hbase_pos]
    have hlog : Real.log (qStar / (1 + qStar)) =
        -Real.log ((1 + qStar) / qStar) := by
      rw [show qStar / (1 + qStar) = ((1 + qStar) / qStar)⁻¹ by rw [inv_div]]
      rw [Real.log_inv]
    rw [hlog]
  rwa [hrpow] at h

end FluxSpectrum

end

end YM.W20A
