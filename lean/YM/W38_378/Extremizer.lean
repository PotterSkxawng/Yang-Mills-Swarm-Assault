import YM.W38_378.SharpCore

namespace YM.W38_378
open YM.W32D
open YM.W32D.Block2

/-- The sharp scalar extremizer of report-175 §1.2 / report-306:
`[[9/100, 1/10], [1/10, 10/9]]`, coarse `Bc = 99/1000`. -/
def extremizerBlock : Block2 := { A := 9 / 100, C := 1 / 10, D := 10 / 9 }

theorem extremizer_alpha : extremizerBlock.alpha = 1 := by
  unfold extremizerBlock Block2.alpha Block2.S
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem extremizer_beta0 : extremizerBlock.beta0 (99 / 1000) = 11 / 10 := by
  unfold extremizerBlock Block2.beta0
  simp only [Rat.div_def]
  grind

theorem extremizer_kappa : extremizerBlock.kappa = 1 / 10 := by
  unfold extremizerBlock Block2.kappa
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem extremizer_gramCB :
    extremizerBlock.gramCB (99 / 1000) 3 = 77 / 60 := by
  unfold extremizerBlock Block2.gramCB Block2.beta Block2.deltaSq Block2.alpha Block2.S
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem sharpCB_extremizer : sharpCB 1 1 (3 / 2) 10 = 77 / 60 := by
  unfold sharpCB
  simp only [Rat.div_def]
  grind

/-- Sharpness/equality witness: at the report-306 scalar extremizer the sharp
Gram-step theorem applies with `u = 3, m = 2, K0 = 1, K1 = 1, n = 10`, and
`sharpCB 1 1 (3/2) 10 = 77/60 = gramCB`; `gramPSD` holds at `77/60`. -/
theorem sharp_gram_step_extremizer :
    extremizerBlock.gramCB (99 / 1000) 3 = 77 / 60 ∧
    sharpCB 1 1 (3 / 2) 10 = 77 / 60 ∧
    extremizerBlock.gramPSD (99 / 1000) 3 (77 / 60) := by
  have hD : 0 < extremizerBlock.D := by unfold extremizerBlock; grind
  have hS : 0 < extremizerBlock.S := by
    unfold extremizerBlock Block2.S
    simp only [rat_pow_two, Rat.div_def]
    grind
  have hBc : 0 ≤ (99 / 1000 : Rat) := by simp only [Rat.div_def]; grind
  have hm : (0 : Rat) < 2 := by decide
  have hn : (0 : Rat) < 10 := by decide
  have hK0 : (0 : Rat) ≤ 1 := by decide
  have hK1 : (0 : Rat) ≤ 1 := by decide
  have hnK : (1 : Rat) < 10 := by decide
  have hα : extremizerBlock.alpha ≤ (3 : Rat) - 2 := by
    rw [extremizer_alpha]; grind
  have hβ0 : extremizerBlock.beta0 (99 / 1000) ≤ 1 + (1 : Rat) / 10 := by
    rw [extremizer_beta0]; simp only [Rat.div_def]; grind
  have hκ : extremizerBlock.kappa ≤ (1 : Rat) / 10 := by
    rw [extremizer_kappa]
    grind
  have h := sharp_gram_step (B := extremizerBlock) (Bc := 99 / 1000)
    (u := 3) (m := 2) (K0 := 1) (K1 := 1) (n := 10)
    hD hS hBc hm hn hK0 hK1 hnK hα hβ0 hκ
  have hCB := h.1
  have hPSD := h.2
  have hCBval := extremizer_gramCB
  have hsharpval := sharpCB_extremizer
  rw [hsharpval] at hCB hPSD
  exact ⟨hCBval, hsharpval, hPSD⟩

end YM.W38_378
