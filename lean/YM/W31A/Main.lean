import YM.W31A.OperatorCore
import YM.W31A.SplitTheorem
import YM.W31A.Constants

/-!
# YM.W31A.Main

Capstone wrappers for the deterministic conditional H2 chain:

* `conditional_H2_p1`: conditional one-step `S(n',n; C_A, C_B)` with
  `C_A ≤ 2 C_F⁰` and `C_B ≤ 1 + K1(B,C_R,C_F⁰)/√n'` under
  `(X_avg)` with `ε_X ≤ B/n'`, `(F)` with `C_F ≤ C_F⁰`, `(D)` with
  `R ≤ C_R (n')⁴`, and the smallness hypothesis
  `B/n' + √(B C_R C_F⁰)/√n' ≤ 1/2`.
* `dyadic_product_K1`: along a dyadic tower the product of the
  `C_{B,j} ≤ 1 + K1/√n_j` bounds is bounded by
  `exp((2+√2) K1/√n_j)`.
* kernel axiom audit (`#print axioms`) for the main results.

No `sorry`, no axioms beyond Lean's standard axioms.
-/

open scoped BigOperators RealInnerProductSpace

namespace YM.W31A

section ConditionalH2

variable {ι Hc Hf : Type*} [Fintype ι]
  [NormedAddCommGroup Hc] [InnerProductSpace ℝ Hc] [CompleteSpace Hc]
  [NormedAddCommGroup Hf] [InnerProductSpace ℝ Hf] [CompleteSpace Hf]

/-- Conditional one-step H2 from `(X_avg)` (or `(BL)+(BP_f)` via
`CubeFamily.xAvg_of_BL_and_BP`), `(F)`, `(D)`, with explicit `p=1`-type
constants. -/
theorem conditional_H2_p1 (S : SplitSystem ι Hc Hf) (Ecoarse : Hc → ℝ)
    (hcoarse : ∀ F : Hc, Ecoarse F ≤ (1 / S.n' ^ 4) * S.Sigma0 F)
    (hEcoarse0 : ∀ F : Hc, 0 ≤ Ecoarse F)
    {CF0 B CR R CF ε η : ℝ}
    (hF : S.Fhyp CF) (hX : S.fam.XAvg ε) (hD : S.Dhyp R)
    (hCF0 : 0 ≤ CF0) (hCFle : CF ≤ CF0) (hCFpos : 0 < CF)
    (hB0 : 0 ≤ B) (hCR0 : 0 ≤ CR) (hR0 : 0 ≤ R) (hε0 : 0 ≤ ε)
    (hη0 : 0 ≤ η)
    (hεB : ε ≤ B / S.n')
    (hRCR : R ≤ CR * S.n' ^ 4)
    (hηbound : η ≤ Real.sqrt (B * CR * CF0) / Real.sqrt S.n')
    (hprod : ε * R * CF ≤ η ^ 2 * S.n' ^ 4)
    (hsmall : B / S.n' + Real.sqrt (B * CR * CF0) / Real.sqrt S.n' ≤ 1 / 2)
    (hn1 : 1 ≤ S.n') :
    ∃ CA CB : ℝ, 0 < CA ∧ 0 < CB ∧ CA ≤ 2 * CF0 ∧
      CB ≤ 1 + K1 B CR CF0 / Real.sqrt S.n' ∧
      ∀ f : Hf,
        ‖S.k f‖ ^ 2 / CA + Ecoarse (S.Econd f) / CB ≤ S.Eprime f := by
  have hnpos : 0 < S.n' := S.hn'
  have hK0_nonneg : 0 ≤ Real.sqrt (B * CR * CF0) := Real.sqrt_nonneg _
  have hεnonneg : 0 ≤ B / S.n' := div_nonneg hB0 (le_of_lt hnpos)
  have hη_le_half : η ≤ 1 / 2 := by
    have hηle : η ≤ Real.sqrt (B * CR * CF0) / Real.sqrt S.n' := hηbound
    have h1 : Real.sqrt (B * CR * CF0) / Real.sqrt S.n' ≤
        B / S.n' + Real.sqrt (B * CR * CF0) / Real.sqrt S.n' := by
      linarith [hεnonneg]
    linarith
  have hεη : ε + η < 1 := by
    have h1 : ε ≤ B / S.n' := hεB
    linarith
  have hη1 : η < 1 := by linarith
  have hηp : 0 < 1 - η := by linarith
  have hεη_pos : 0 < 1 - ε - η := by linarith
  have hCApos : 0 < CF / (1 - η) := div_pos hCFpos hηp
  have hCAle : CF / (1 - η) ≤ 2 * CF0 :=
    CA_bound_two hCFpos hCFle hη0 hη_le_half
  have hsplit := S.split_S Ecoarse hcoarse hF hX hD hε0 hR0 hCFpos hη0 hprod
    hη1 hεη
  have hCBexact_le : 1 / (1 - ε - η) ≤ 1 + K1 B CR CF0 / Real.sqrt S.n' := by
    have h := CB_bound_p1 (ε := ε) (η := η) (B := B)
      (K0 := Real.sqrt (B * CR * CF0)) (n := S.n') hn1 hε0 hη0 hB0 hK0_nonneg
      hεB hηbound hsmall
    simpa [K1] using h
  have hCBbound_pos : 0 < 1 + K1 B CR CF0 / Real.sqrt S.n' := by
    have hK1_nonneg : 0 ≤ K1 B CR CF0 := by
      unfold K1
      have h1 : 0 ≤ 2 * B := by linarith
      have h2 : 0 ≤ 2 * Real.sqrt (B * CR * CF0) := by
        have := Real.sqrt_nonneg (B * CR * CF0)
        linarith
      linarith
    have hsqrtpos : 0 < Real.sqrt S.n' := Real.sqrt_pos.mpr hnpos
    have hnonneg : 0 ≤ K1 B CR CF0 / Real.sqrt S.n' :=
      div_nonneg hK1_nonneg (le_of_lt hsqrtpos)
    linarith
  have hCBexact_pos : 0 < 1 / (1 - ε - η) := one_div_pos.mpr hεη_pos
  refine ⟨CF / (1 - η), 1 + K1 B CR CF0 / Real.sqrt S.n', hCApos,
    hCBbound_pos, hCAle, le_rfl, ?_⟩
  intro f
  have hf := hsplit f
  have hdiv : Ecoarse (S.Econd f) / (1 + K1 B CR CF0 / Real.sqrt S.n') ≤
      Ecoarse (S.Econd f) / (1 / (1 - ε - η)) := by
    rw [div_le_div_iff₀ hCBbound_pos hCBexact_pos]
    have hE0 : 0 ≤ Ecoarse (S.Econd f) := hEcoarse0 (S.Econd f)
    nlinarith [hCBexact_le, hE0]
  linarith

/-- Along a dyadic tower the `C_{B,j} ≤ 1 + K/√n_j` product is bounded by
`exp((2+√2) K / √n_j)` (summable dyadic product). -/
theorem dyadic_product_K1 {n0 K : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ K)
    {CB : ℕ → ℝ} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ 1 + K / Real.sqrt (dyadic n0 j))
    (j m : ℕ) :
    ∏ t ∈ Finset.range (m + 1), CB (j + t)
      ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt (dyadic n0 j)) :=
  dyadic_product_range hn0 hK hCB0 hCB j m

end ConditionalH2

end YM.W31A

#print axioms YM.W31A.CubeFamily.xAvg_of_BL_and_BP
#print axioms YM.W31A.SplitSystem.split_inequality
#print axioms YM.W31A.SplitSystem.split_S
#print axioms YM.W31A.conditional_H2_p1
#print axioms YM.W31A.dyadic_product_range
#print axioms YM.W31A.dyadic_product_K1
