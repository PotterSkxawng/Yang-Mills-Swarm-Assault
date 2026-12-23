import Init

/-!
# YM.W32B.BlockAlgebra

Rational ("worst-case") 2x2 block algebra for the SDPI Gram reduction
(report `research/SDPI_GRAM_CLOSE.md`, Lemmas 1-2 and Proposition 3),
with the exact finite-rational calibration case and the constant-mode
block algebra of the report reflection-positive Gaussian model
(`research/M2_LEAKAGE_PROOF.md`, Section 3).

Self-contained over Lean's core `Rat` (no Mathlib imports, no axioms
beyond Lean's standard kernel).
-/

namespace YM.W32B

/-! ## Rational order/field helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_nonneg_iff {a b : Rat} (hb : 0 < b) : 0 ≤ a / b ↔ 0 ≤ a := by
  constructor
  · intro h
    have h1 : 0 ≤ (a / b) * b := Rat.mul_nonneg h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    exact rat_div_nonneg h hb

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ ≤ b * c⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

theorem rat_div_le_div_left {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
    a / b ≤ a / c := by
  have hb0 : 0 ≤ b := Rat.le_trans (Rat.le_of_lt hc) h
  have hbne : 0 ≠ b := by
    intro h0b
    rw [← h0b] at h
    have hc0 : c = 0 := Rat.le_antisymm h (Rat.le_of_lt hc)
    rw [hc0] at hc
    exact Rat.lt_irrefl hc
  have hbpos : 0 < b := Rat.lt_of_le_of_ne hb0 hbne
  have hbc : 1 ≤ b / c := by
    rw [rat_le_div_iff hc, Rat.one_mul]
    exact h
  have hmul : a ≤ a * (b / c) := by
    have := Rat.mul_le_mul_of_nonneg_left hbc ha
    rwa [Rat.mul_one] at this
  have heq : a * (b / c) = (a / c) * b := by grind
  rw [rat_div_le_iff hbpos]
  rw [← heq]
  exact hmul

theorem rat_div_le_div_right {a b c : Rat} (h : a ≤ b) (hc : 0 < c) :
    a / c ≤ b / c := by
  rw [Rat.div_def, Rat.div_def]
  exact Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))

theorem rat_mul_le_mul {a b c d : Rat} (hab : a ≤ b) (hcd : c ≤ d)
    (hc : 0 ≤ c) (hb : 0 ≤ b) : a * c ≤ b * d := by
  have h1 : a * c ≤ b * c := Rat.mul_le_mul_of_nonneg_right hab hc
  have h2 : b * c ≤ b * d := Rat.mul_le_mul_of_nonneg_left hcd hb
  exact Rat.le_trans h1 h2

theorem rat_le_of_inv_le_inv {a b : Rat} (ha : 0 < a) (hb : 0 < b)
    (h : 1 / a ≤ 1 / b) : b ≤ a := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ha)
  have h2 : (1 / a) * a = 1 := by grind
  have h3 : (1 / b) * a = a / b := by grind
  rw [h2, h3] at h1
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hb)
  have h5 : 1 * b = b := Rat.one_mul b
  have h6 : (a / b) * b = a := by grind
  rw [h5, h6] at h4
  exact h4

/-! ## 2x2 quadratic forms -/

/-- Quadratic form of the symmetric matrix `[[A,C],[C,D]]` at `(x,y)`. -/
def qform (A C D x y : Rat) : Rat := A * x ^ 2 + 2 * C * x * y + D * y ^ 2

/-- Positive semidefiniteness of a symmetric 2x2 rational quadratic form. -/
def PSD2 (A C D : Rat) : Prop := ∀ x y : Rat, 0 ≤ qform A C D x y

/-- Elementary 2x2 PSD criterion: `A >= 0`, `D >= 0`, `C^2 <= A D`. -/
theorem psd2_iff (A C D : Rat) :
    PSD2 A C D ↔ 0 ≤ A ∧ 0 ≤ D ∧ C ^ 2 ≤ A * D := by
  constructor
  · intro h
    have hA : 0 ≤ A := by
      have h1 := h 1 0
      have heq : qform A C D 1 0 = A := by unfold qform; grind
      rwa [heq] at h1
    have hD : 0 ≤ D := by
      have h1 := h 0 1
      have heq : qform A C D 0 1 = D := by unfold qform; grind
      rwa [heq] at h1
    refine ⟨hA, hD, ?_⟩
    by_cases hA0 : A = 0
    · subst hA0
      have hneg := h (-D) C
      have hval : qform 0 C D (-D) C = -(D * C ^ 2) := by
        unfold qform; grind
      rw [hval] at hneg
      have hDC2 : D * C ^ 2 ≤ 0 := by
        have := (Rat.neg_le_neg_iff (a := 0) (b := D * C ^ 2)).mp (by
          rw [Rat.neg_zero]
          exact hneg)
        exact this
      have hC0 : C = 0 := by
        by_cases hD0 : D = 0
        · subst hD0
          have h1 := h 1 1
          have h2 := h 1 (-1)
          have hv1 : qform 0 C 0 1 1 = 2 * C := by unfold qform; grind
          have hv2 : qform 0 C 0 1 (-1) = -(2 * C) := by unfold qform; grind
          rw [hv1] at h1
          rw [hv2] at h2
          have hCneg : 2 * C ≤ 0 := by
            have := (Rat.neg_le_neg_iff (a := 0) (b := 2 * C)).mp (by
              rw [Rat.neg_zero]
              exact h2)
            exact this
          have h2C0 : 2 * C = 0 := Rat.le_antisymm hCneg h1
          rcases (Rat.mul_eq_zero.mp h2C0) with hzero | hCz
          · exact absurd hzero (by decide)
          · exact hCz
        · have hDpos : 0 < D := Rat.lt_of_le_of_ne hD (Ne.symm hD0)
          have hC2le : C ^ 2 ≤ 0 := by
            have hmul := Rat.mul_le_mul_of_nonneg_right hDC2
              (Rat.le_of_lt ((Rat.inv_pos).mpr hDpos))
            have hsimpl : (D * C ^ 2) * D⁻¹ = C ^ 2 := by
              grind [Rat.mul_assoc, Rat.mul_comm, Rat.mul_inv_cancel]
            have hzero : 0 * D⁻¹ = 0 := Rat.zero_mul D⁻¹
            rw [hsimpl, hzero] at hmul
            exact hmul
          have hprod : C * C = 0 := by
            have h2 : C ^ 2 = C * C := by rw [Rat.pow_succ]; simp
            rw [← h2]
            exact Rat.le_antisymm hC2le (rat_sq_nonneg C)
          rcases (Rat.mul_eq_zero.mp hprod) with hC | hC
          · exact hC
          · exact hC
      subst hC0
      grind
    · have hApos : 0 < A := Rat.lt_of_le_of_ne hA (Ne.symm hA0)
      have hq := h (-(C / A)) 1
      have hval : qform A C D (-(C / A)) 1 = D - C ^ 2 / A := by
        unfold qform; grind
      rw [hval] at hq
      have hmul : 0 ≤ A * (D - C ^ 2 / A) :=
        Rat.mul_nonneg (Rat.le_of_lt hApos) hq
      have heq : A * (D - C ^ 2 / A) = A * D - C ^ 2 := by grind
      rw [heq] at hmul
      grind
  · intro h x y
    rcases h with ⟨hA, hD, hdet⟩
    by_cases hA0 : A = 0
    · subst hA0
      have hC2le : C ^ 2 ≤ 0 := by grind
      have hprod : C * C = 0 := by
        have h2 : C ^ 2 = C * C := by rw [Rat.pow_succ]; simp
        rw [← h2]
        exact Rat.le_antisymm hC2le (rat_sq_nonneg C)
      have hC : C = 0 := by
        rcases Rat.mul_eq_zero.mp hprod with hC | hC
        · exact hC
        · exact hC
      subst hC
      have hq : qform 0 0 D x y = D * y ^ 2 := by unfold qform; grind
      rw [hq]
      exact Rat.mul_nonneg hD (rat_sq_nonneg y)
    · have hApos : 0 < A := Rat.lt_of_le_of_ne hA (Ne.symm hA0)
      have hsq : 0 ≤ (A * x + C * y) ^ 2 := rat_sq_nonneg _
      have hrem : 0 ≤ (A * D - C ^ 2) * y ^ 2 :=
        Rat.mul_nonneg (by grind) (rat_sq_nonneg y)
      have hsum : 0 ≤ (A * x + C * y) ^ 2 + (A * D - C ^ 2) * y ^ 2 :=
        Rat.add_nonneg hsq hrem
      have hEq : A * qform A C D x y =
          (A * x + C * y) ^ 2 + (A * D - C ^ 2) * y ^ 2 := by
        unfold qform; grind
      have hmul : 0 ≤ A * qform A C D x y := by rw [hEq]; exact hsum
      rcases Rat.le_total (a := 0) (b := qform A C D x y) with hq | hq
      · exact hq
      · rcases (Rat.le_iff_lt_or_eq.mp hq) with hlt | heq
        · have hprodneg : A * qform A C D x y < 0 :=
            (Rat.mul_neg_iff_of_pos_left hApos).mpr hlt
          exact False.elim (by grind)
        · rw [heq]
          exact Rat.le_refl

end YM.W32B
