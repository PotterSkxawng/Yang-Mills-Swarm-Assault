import YM.W14A.Tuning
import YM.W14A.LimitChain
import YM.W14A.Bootstrap

/-!
# W14A: End-to-end algebraic chain for Corollary 102 / Theorem 66

This file packages the Corollary 102 bootstrap data and composes it with the
Def.-44 limit chain:

* `Cor102Data`: tuning data `n_k = 2^k n0`, `ℓ = n0 a0`, a family of towers
  satisfying (H1) and (H2) with uniform constants `ϖ0, CA, Γ`.
* `Cor102Data.bp`: (H1)+(H2) ⇒ `BP` at top scale with
  `ϖ = min ϖ0 (1/CA) / Γ` (for every `k`).
* `Cor102Data.scale`: the associated `TuningScale`.
* `Cor102Data.spectral_gap_of_scaledRateBridge` and
  `Cor102Data.spectral_gap_of_bridge`: any Def.-44 limit satisfying the
  abstract `BP` predicate and the isolated bridge has spectral gap at
  `mBP ϖ ℓ = 16 ϖ / (625 e² (n0 a0))`.
* `Cor102Data.mass_gap_of_nontrivial`: nontriviality gives the mass-gap
  witness.

No axioms, no `sorry`.
-/

universe u

namespace YM.W14A

/-- Corollary 102 rate: `ϖ = min ϖ0 (1/CA) / Γ`. -/
noncomputable def cor102Rate (ϖ0 CA Γ : ℝ) : ℝ := min ϖ0 (1 / CA) / Γ

lemma cor102Rate_pos {ϖ0 CA Γ : ℝ} (hϖ0 : 0 < ϖ0) (hCA : 0 < CA) (hΓ : 1 ≤ Γ) :
    0 < cor102Rate ϖ0 CA Γ := by
  unfold cor102Rate
  have hΓpos : 0 < Γ := by linarith
  exact div_pos (lt_min hϖ0 (one_div_pos.mpr hCA)) hΓpos

/-- Corollary 102 data: tuning, a family of block towers, (H1), and (H2)
with uniform constants `ϖ0, CA, Γ`. -/
structure Cor102Data where
  a0 : ℝ
  ha0 : 0 < a0
  n0 : ℕ
  hn0 : 2 ≤ n0
  ϖ0 : ℝ
  hϖ0 : 0 < ϖ0
  CA : ℝ
  hCA : 0 < CA
  Γ : ℝ
  hΓ : 1 ≤ Γ
  Towers : ℕ → Tower.{u}
  hH1 : ∀ k, AbstractBP ((Towers k).V 0) ((Towers k).E 0) ϖ0
  hH2A : ∀ k j, j < k → (Towers k).CA j ≤ CA
  hH2B : ∀ k j, j ≤ k → (Towers k).tail j k ≤ Γ

namespace Cor102Data

variable (P : Cor102Data)

/-- The Corollary 102 rate `ϖ = min ϖ0 (1/CA) / Γ`. -/
noncomputable def rate : ℝ := cor102Rate P.ϖ0 P.CA P.Γ

lemma rate_pos : 0 < P.rate :=
  cor102Rate_pos P.hϖ0 P.hCA P.hΓ

/-- The associated tuning `n_k = 2^k n0`, `a_k = a0 / 2^k`, `ℓ = n0 a0`. -/
noncomputable def scale : TuningScale :=
  cor102Tuning P.a0 P.ha0 P.n0 P.hn0 P.rate P.rate_pos

lemma scale_a0 : P.scale.a0 = P.a0 := rfl

lemma scale_ϖ : P.scale.ϖ = P.rate := rfl

lemma scale_ℓ : P.scale.ℓ = (P.n0 : ℝ) * P.a0 := rfl

lemma scale_n (k : ℕ) : P.scale.n k = 2 ^ k * P.n0 := rfl

/-- **Corollary 102 BP conclusion**: (H1)+(H2) give `BP` at the top scale for
every `k` with the uniform rate `ϖ = min ϖ0 (1/CA) / Γ`. -/
theorem bp : ∀ k, AbstractBP ((P.Towers k).V k) ((P.Towers k).E k) P.rate :=
  cor102_bp (Towers := P.Towers) (ϖ0 := P.ϖ0) (CA := P.CA) (Γ := P.Γ)
    P.hϖ0 P.hCA P.hΓ P.hH1 P.hH2A P.hH2B

/-- Corollary 102 + scaled-rate bridge ⇒ Def.-44 spectral gap at
`mBP ϖ (n0 a0)`. -/
theorem spectral_gap_of_scaledRateBridge (BP : Def44LimitData → Prop)
    (hbridge : ScaledRateBridge P.scale BP) (D : Def44LimitData)
    (hD : D.a0 = P.a0) (hBP : BP D) :
    D.HasGapAndSimpleZero (YM.W2A.mBP P.rate ((P.n0 : ℝ) * P.a0)) := by
  have hD' : D.a0 = P.scale.a0 := by rw [P.scale_a0]; exact hD
  have h := YM.W14A.spectral_gap_of_scaledRateBridge P.scale BP hbridge D hD' hBP
  rw [P.scale_ϖ, P.scale_ℓ] at h
  exact h

/-- Corollary 102 + direct bridge ⇒ Def.-44 spectral gap at `mBP ϖ (n0 a0)`. -/
theorem spectral_gap_of_bridge (BP : Def44LimitData → Prop)
    (hbridge : AlongTuningBridge P.scale BP) (D : Def44LimitData)
    (hD : D.a0 = P.a0) (hBP : BP D) :
    D.HasGapAndSimpleZero (YM.W2A.mBP P.rate ((P.n0 : ℝ) * P.a0)) := by
  have hD' : D.a0 = P.scale.a0 := by rw [P.scale_a0]; exact hD
  have h := YM.W14A.spectral_gap_of_bridge P.scale BP hbridge D hD' hBP
  rw [P.scale_ϖ, P.scale_ℓ] at h
  exact h

/-- Nontriviality corollary: a nontrivial Def.-44 limit model satisfying the
bridge has a nonzero state strictly contracted at every positive time. -/
theorem mass_gap_of_nontrivial (BP : Def44LimitData → Prop)
    (hbridge : ScaledRateBridge P.scale BP) (D : Def44LimitData)
    (hD : D.a0 = P.a0) (hBP : BP D) (hnt : D.Nontrivial) :
    D.HasMassGapWitness (YM.W2A.mBP P.rate ((P.n0 : ℝ) * P.a0)) :=
  D.mass_gap_of_nontrivial (P.spectral_gap_of_scaledRateBridge BP hbridge D hD hBP) hnt

end Cor102Data

end YM.W14A
