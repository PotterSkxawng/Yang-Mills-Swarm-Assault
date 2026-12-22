import YM.W14A.EndToEnd

/-!
# W14A: Isolated open analytic targets (plain `Prop`s)

No `sorry`, no `axiom`.  The missing analytic/lattice bridge
(BP along a tuning ⇒ transfer gap ⇒ lattice covariance decay) is represented
only as explicit plain `Prop` predicates; the proved theorems are conditional
implications from those predicates to the spectral-gap conclusion.
-/

namespace YM.W14A

/-- Open analytic target (BP along tuning ⇒ lattice covariance bound). -/
def TunedBPLimitTarget (T : TuningScale) (BP : Def44LimitData → Prop) : Prop :=
  AlongTuningBridge T BP

/-- Open analytic target in scaled-rate (Corollary 65 transfer-gap) form. -/
def TunedScaledRateTarget (T : TuningScale) (BP : Def44LimitData → Prop) : Prop :=
  ScaledRateBridge T BP

/-- Open target for a Corollary 102 data package. -/
def Cor102Target (P : Cor102Data) (BP : Def44LimitData → Prop) : Prop :=
  ScaledRateBridge P.scale BP

/-- Conditional theorem: scaled-rate target ⇒ Def.-44 spectral gap at
`mBP ϖ ℓ`. -/
theorem spectral_gap_of_tunedScaledRateTarget {T : TuningScale}
    {BP : Def44LimitData → Prop} (h : TunedScaledRateTarget T BP) (D : Def44LimitData)
    (ha0 : D.a0 = T.a0) (hBP : BP D) :
    D.HasGapAndSimpleZero (YM.W2A.mBP T.ϖ T.ℓ) :=
  spectral_gap_of_scaledRateBridge T BP h D ha0 hBP

/-- Conditional theorem: Corollary 102 tower hypotheses + open target ⇒
Def.-44 spectral gap at `mBP ϖ (n0 a0)` with `ϖ = min ϖ0 (1/CA)/Γ`. -/
theorem cor102_spectral_gap_of_target (P : Cor102Data) (BP : Def44LimitData → Prop)
    (h : Cor102Target P BP) (D : Def44LimitData) (hD : D.a0 = P.a0) (hBP : BP D) :
    D.HasGapAndSimpleZero (YM.W2A.mBP P.rate ((P.n0 : ℝ) * P.a0)) :=
  P.spectral_gap_of_scaledRateBridge BP h D hD hBP

/-- Nontriviality corollary of `cor102_spectral_gap_of_target`. -/
theorem cor102_mass_gap_of_target_of_nontrivial (P : Cor102Data)
    (BP : Def44LimitData → Prop) (h : Cor102Target P BP) (D : Def44LimitData)
    (hD : D.a0 = P.a0) (hBP : BP D) (hnt : D.Nontrivial) :
    D.HasMassGapWitness (YM.W2A.mBP P.rate ((P.n0 : ℝ) * P.a0)) :=
  P.mass_gap_of_nontrivial BP h D hD hBP hnt

end YM.W14A
