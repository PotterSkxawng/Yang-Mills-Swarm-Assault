import YM.W20A.Basic
import YM.W20A.PurityFlux
import YM.W20A.EConsequences
import YM.W20A.FVC

/-!
# W20A.Main - capstone wrappers for the report deterministic cores

Combines the four-torus Smith defect `D ≤ 2/137` (`E`) with the purity-flux
consequences, and FVC with the consequences, all at the level of finite
transfer spectra.  No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W20A

open scoped BigOperators

noncomputable section

/-- Smith `E` on the four transverse tori (with the all-`ℓ_0` spectrum identified
with `F.thetaTot`) implies the zero-flux gap bound. -/
theorem E_four_implies_zero_flux_gap_exp (X : FourTorusSpectrum) (F : FluxSpectrum)
    {t : ℕ} (ht : 2 ≤ t) (h0 : ∀ s, X.theta4 0 s = F.thetaTot s)
    (hD : X.D4 t ≤ 2 / 137) (j : ℕ) :
    F.neutral j ≤ Real.exp (-(Real.log (1 / qStar)) / (t : ℝ)) :=
  F.zero_flux_gap_exp ht (X.E_four_implies_bTot_le F ht h0 hD) j

/-- Smith `E` implies the electric-flux gap bound in every nonzero flux sector. -/
theorem E_four_implies_flux_gap_exp (X : FourTorusSpectrum) (F : FluxSpectrum)
    {t : ℕ} (ht : 2 ≤ t) (h0 : ∀ s, X.theta4 0 s = F.thetaTot s)
    (hD : X.D4 t ≤ 2 / 137) (e : Fin 7) (j : ℕ) :
    F.flux e j ≤
      Real.exp (-(Real.log (1 / (qStar * (1 + qStar)))) / (t : ℝ)) :=
  F.flux_gap_exp ht (X.E_four_implies_bTot_le F ht h0 hD) e j

/-- Smith `E` implies the factor-7 flux gap under the explicit equal-top-sector
degeneracy hypothesis. -/
theorem E_four_implies_flux_gap_degenerate_exp (X : FourTorusSpectrum)
    (F : FluxSpectrum) {t : ℕ} (ht : 2 ≤ t)
    (h0 : ∀ s, X.theta4 0 s = F.thetaTot s) (hD : X.D4 t ≤ 2 / 137)
    {lam : ℝ} (hlam0 : 0 ≤ lam) (hdeg : ∀ e : Fin 7, F.flux e 0 = lam) :
    lam ≤ Real.exp (-(Real.log (7 / (qStar * (1 + qStar)))) / (t : ℝ)) :=
  F.flux_gap_degenerate_exp ht (X.E_four_implies_bTot_le F ht h0 hD) hlam0 hdeg

/-- Smith `E` implies the twist-ratio lower bound `r ≥ (1-qStar)/(1+qStar)`. -/
theorem E_four_implies_twistRatio_ge (X : FourTorusSpectrum) (F : FluxSpectrum)
    {t : ℕ} (ht : 2 ≤ t) (h0 : ∀ s, X.theta4 0 s = F.thetaTot s)
    (hD : X.D4 t ≤ 2 / 137) (s : Finset (Fin 7)) :
    (1 - qStar) / (1 + qStar) ≤ F.twistRatio t s :=
  F.twistRatio_ge ht (X.E_four_implies_bTot_le F ht h0 hD) s

/-- Smith `E` plus the Kovács-Tomboulis inequality implies the rectangular
Wilson-loop area-law bound. -/
theorem E_four_implies_rectangular_area_law (X : FourTorusSpectrum)
    (F : FluxSpectrum) {t : ℕ} (ht : 2 ≤ t)
    (h0 : ∀ s, X.theta4 0 s = F.thetaTot s) (hD : X.D4 t ≤ 2 / 137)
    (s : Finset (Fin 7)) {α W : ℝ} (hα : 0 ≤ α)
    (hKT : W ≤ 2 * ((1 - F.twistRatio t s) / 2) ^ α) :
    W ≤ 2 * Real.exp (-(Real.log ((1 + qStar) / qStar)) * α) := by
  have hKT' : W ≤ 2 * (F.twistDeficit t s) ^ α := by
    rw [F.one_sub_twistRatio_div_two t s] at hKT
    exact hKT
  exact F.rectangular_area_law_exp_bound ht (X.E_four_implies_bTot_le F ht h0 hD)
    s hα hKT'

/-- FVC (physical units) implies the zero-flux gap bound. -/
theorem FVC_implies_zero_flux_gap_exp (X : FourTorusSpectrum) (F : FluxSpectrum)
    {a m ℓ0 ℓref Θ : ℝ} {tRef t : ℕ}
    (ha : 0 < a) (hm : 0 < m) (htRef : 2 ≤ tRef) (htle : tRef ≤ t)
    (hℓ0 : ℓ0 = (t : ℝ) * a) (hℓref : ℓref = (tRef : ℝ) * a) (hΘ : 0 ≤ Θ)
    (hgap : ∀ i j, X.eig i j ≤ Real.exp (-(m * a)))
    (hshort : ∀ i, X.theta4 i tRef ≤ Θ)
    (hlen : ℓ0 ≥ ℓref + (1 / m) * Real.log (2055 * Θ))
    (h0 : ∀ s, X.theta4 0 s = F.thetaTot s) (j : ℕ) :
    F.neutral j ≤ Real.exp (-(Real.log (1 / qStar)) / (t : ℝ)) := by
  have hD := X.FVC_implies_E_physical ha hm htRef htle hℓ0 hℓref hΘ hgap hshort hlen
  exact F.zero_flux_gap_exp (le_trans htRef htle) (X.E_four_implies_bTot_le F
    (le_trans htRef htle) h0 hD) j

/-- FVC (physical units) implies the flux gap bound. -/
theorem FVC_implies_flux_gap_exp (X : FourTorusSpectrum) (F : FluxSpectrum)
    {a m ℓ0 ℓref Θ : ℝ} {tRef t : ℕ}
    (ha : 0 < a) (hm : 0 < m) (htRef : 2 ≤ tRef) (htle : tRef ≤ t)
    (hℓ0 : ℓ0 = (t : ℝ) * a) (hℓref : ℓref = (tRef : ℝ) * a) (hΘ : 0 ≤ Θ)
    (hgap : ∀ i j, X.eig i j ≤ Real.exp (-(m * a)))
    (hshort : ∀ i, X.theta4 i tRef ≤ Θ)
    (hlen : ℓ0 ≥ ℓref + (1 / m) * Real.log (2055 * Θ))
    (h0 : ∀ s, X.theta4 0 s = F.thetaTot s) (e : Fin 7) (j : ℕ) :
    F.flux e j ≤
      Real.exp (-(Real.log (1 / (qStar * (1 + qStar)))) / (t : ℝ)) := by
  have hD := X.FVC_implies_E_physical ha hm htRef htle hℓ0 hℓref hΘ hgap hshort hlen
  exact F.flux_gap_exp (le_trans htRef htle) (X.E_four_implies_bTot_le F
    (le_trans htRef htle) h0 hD) e j

end

end YM.W20A

#print axioms YM.W20A.qStar
#print axioms YM.W20A.FluxSpectrum.purity_flux_ge
#print axioms YM.W20A.FluxSpectrum.E_bound_thetaTot_le
#print axioms YM.W20A.FluxSpectrum.zero_flux_gap_exp
#print axioms YM.W20A.FluxSpectrum.flux_gap_exp
#print axioms YM.W20A.FluxSpectrum.flux_gap_degenerate_exp
#print axioms YM.W20A.FluxSpectrum.rectangular_area_law_exp_bound
#print axioms YM.W20A.FourTorusSpectrum.FVC_implies_E_core
#print axioms YM.W20A.FourTorusSpectrum.FVC_implies_E_physical
#print axioms YM.W20A.E_four_implies_zero_flux_gap_exp
#print axioms YM.W20A.E_four_implies_flux_gap_exp
#print axioms YM.W20A.E_four_implies_rectangular_area_law
#print axioms YM.W20A.FVC_implies_zero_flux_gap_exp
#print axioms YM.W20A.FVC_implies_flux_gap_exp
