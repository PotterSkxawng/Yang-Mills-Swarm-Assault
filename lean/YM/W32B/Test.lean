import Init

namespace YM.W32B

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

def qform (A C D x y : Rat) : Rat := A * x ^ 2 + 2 * C * x * y + D * y ^ 2
def PSD2 (A C D : Rat) : Prop := ∀ x y : Rat, 0 ≤ qform A C D x y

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
          have hCpos : 0 ≤ 2 * C := h1
          have hCneg : 2 * C ≤ 0 := by
            have := (Rat.neg_le_neg_iff (a := 0) (b := 2 * C)).mp (by
              rw [Rat.neg_zero]
              exact h2)
            exact this
          have h2C0 : 2 * C = 0 := Rat.le_antisymm hCneg hCpos
          have := (Rat.mul_eq_zero.mp h2C0)
          rcases this with hzero | hCz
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
