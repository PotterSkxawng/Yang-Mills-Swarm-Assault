import YM.W23B.Phi
import YM.W23B.AlongTuning

/-!
# W23B.Main - deterministic core of universal MAC(2)

Summary entry points:

* `universal_MAC_2`: for every PSTS `Z`, `S ≥ 3`, and `x ≥ 0` with
  `X_{(2S)^3}(S) ≤ x`, each of the four Smith brackets at side `2S` satisfies
  the logarithmic MAC(2) bound, and the weighted defect satisfies both
  `D(2S) ≤ Φ(x)` and `D(2S) ≤ 512 x`.
* `BPrimeAt_doubled_defect`: `(B°)` at `S` implies `D(2S) < 2/137`.
* `BPrimeAlong_fixedSide_defect`: `(B°)` along a tuning with parameter `t₀ > 0`
  implies, for any integer `t₁ ≥ 20 t₀`, the Smith-shaped bound
  `D(N (2 t₁)) < 2/137` for all sufficiently large `N` (fixed physical side
  `ℓ₀ = 2 t₁`).

No axioms, no `sorry`.
-/

namespace YM.W23B

open scoped BigOperators
open YM.W7A
open YM.W7A.PSTS
open YM.W4B
open YM.W20B

/-- **Universal MAC(2)** in profile and linear forms. -/
theorem universal_MAC_2 (Z : PSTS) {S : ℕ} (hS : 3 ≤ S) {x : ℝ}
    (hx0 : 0 ≤ x) (hX : Xc Z S ≤ x) :
    (∀ i : Fin 4, bracket Z (2 * S) i ≤
        2 * Real.log (1 +
          (Real.exp ((2 : ℝ) ^ (3 + (i : ℕ)) * x) - 1) ^ 2)) ∧
      smithDefect Z (2 * S) ≤ Phi x ∧
      smithDefect Z (2 * S) ≤ 512 * x := by
  refine ⟨?_, smithDefect_le_Phi Z hS hx0 hX, smithDefect_le_512 Z hS hX⟩
  intro i
  exact mac_bracket_bound Z hS i hx0 hX

/-- `(B°)` at `S` gives the Smith bound at the doubled side `2S`. -/
theorem BPrimeAt_doubled_defect (Z : PSTS) {S : ℕ} (hS : 3 ≤ S)
    (hB : Z.BPrimAt S) :
    smithDefect Z (2 * S) < 2 / 137 :=
  smithDefect_lt_of_BPrimeAt Z hS hB

/-- Along-tuning `(B°)` gives a fixed-physical-side Smith bound. -/
theorem BPrimeAlong_fixedSide_defect (Zsys : ℕ → ℕ → PSTS) {t0 : ℝ}
    (ht0 : 0 < t0) (hB : YM.W9A.BPrimeAlong Zsys t0) {t1 : ℕ}
    (ht1 : 20 * t0 ≤ (t1 : ℝ)) :
    ∀ᶠ p : ℕ in Filter.atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (Zsys p N) (N * (2 * t1)) < 2 / 137 :=
  smithDefect_lt_of_BPrimeAlong_fixedSide Zsys ht0 hB ht1

end YM.W23B
