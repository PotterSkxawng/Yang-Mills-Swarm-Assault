import Init

namespace YM.W32D

/-!
# YM.report.BlockAlgebra

Rational ("worst-case") 2x2 block algebra for the SDPI Gram reduction
(report-01 `research/SDPI_GRAM_CLOSE.md`, Lemmas 1-2 and Proposition 3),
with the exact finite-rational calibration case and the constant-mode
block algebra of the report-02 reflection-positive Gaussian model
(`research/M2_LEAKAGE_PROOF.md`, Section 3).

Self-contained over Lean's core `Rat` (no Mathlib imports, no axioms
beyond Lean's standard kernel).
-/


/-! ## Rational order/field helpers -/

theorem rat_sq_pos {x : Rat} (h : 0 < x) : 0 < x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  exact Rat.mul_pos h h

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


/-! Free-variable rational identities used by the block proofs. -/

theorem rat_mul_inv_cancel_right (a x : Rat) (ha : a ≠ 0) : (a * x) * a⁻¹ = x := by
  rw [Rat.mul_assoc, Rat.mul_comm x a⁻¹, ← Rat.mul_assoc,
    Rat.mul_inv_cancel _ ha, Rat.one_mul]

theorem rat_beta_diff (A C D Bc : Rat) (hA : A ≠ 0) (hD : D ≠ 0)
    (hS : A - C ^ 2 / D ≠ 0) :
    Bc / (A - C ^ 2 / D) - Bc / A =
      Bc * C ^ 2 / (A * D * (A - C ^ 2 / D)) := by
  simp only [Rat.div_def]
  grind

theorem rat_alpha_diff (A C D : Rat) (hA : A ≠ 0) (hD : D ≠ 0)
    (hS : A - C ^ 2 / D ≠ 0) :
    A / (D * (A - C ^ 2 / D)) - 1 / D =
      C ^ 2 / (D ^ 2 * (A - C ^ 2 / D)) := by
  simp only [Rat.div_def]
  grind

theorem rat_gram_identity (A C D Bc CA CB : Rat) (hA : A ≠ 0) (hD : D ≠ 0)
    (hS : A - C ^ 2 / D ≠ 0) (hCA : CA ≠ 0) (hCB : CB ≠ 0) :
    (CA - A / (D * (A - C ^ 2 / D))) * (CB - Bc / (A - C ^ 2 / D))
      - Bc * C ^ 2 / (D ^ 2 * (A - C ^ 2 / D) ^ 2) =
    CA * CB / (D * (A - C ^ 2 / D)) *
      ((A - Bc / CB) * (D - 1 / CA) - C ^ 2) := by
  simp only [Rat.div_def]
  grind

/-- A symmetric rational 2x2 block `[[A,C],[C,D]]`. -/
structure Block2 where
  A : Rat
  C : Rat
  D : Rat

namespace Block2

/-- Schur complement `S = A - C^2 / D`. -/
def S (B : Block2) : Rat := B.A - B.C ^ 2 / B.D

/-- Determinant `det = A D - C^2`. -/
def det (B : Block2) : Rat := B.A * B.D - B.C ^ 2

/-- Vertical ratio `alpha = A / (D S) = A^2 / det`. -/
def alpha (B : Block2) : Rat := B.A / (B.D * B.S)

/-- Coarse-only ratio `beta0 = Bc / A`. -/
def beta0 (B : Block2) (Bc : Rat) : Rat := Bc / B.A

/-- Relative Schur loss `kappa = C^2 / (A D)`. -/
def kappa (B : Block2) : Rat := B.C ^ 2 / (B.A * B.D)

/-- Full Schur ratio `beta = Bc / S`. -/
def beta (B : Block2) (Bc : Rat) : Rat := Bc / B.S

/-- Cross/leakage square `deltaSq = Bc C^2 / (D^2 S^2)`. -/
def deltaSq (B : Block2) (Bc : Rat) : Rat := Bc * B.C ^ 2 / (B.D ^ 2 * B.S ^ 2)

/-- The Gram quadratic-form inequality `T - T_B/CB - T_A/CA >= 0`. -/
def gramPSD (B : Block2) (Bc CA CB : Rat) : Prop :=
  PSD2 (B.A - Bc / CB) B.C (B.D - 1 / CA)

/-- The scalar Gram margin criterion
`deltaSq <= (CA - alpha) (CB - beta)` with `alpha <= CA`, `beta <= CB`. -/
def gramMargins (B : Block2) (Bc CA CB : Rat) : Prop :=
  B.alpha ≤ CA ∧ B.beta Bc ≤ CB ∧
    B.deltaSq Bc ≤ (CA - B.alpha) * (CB - B.beta Bc)

theorem A_pos_of {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) : 0 < B.A := by
  have hC2 : 0 ≤ B.C ^ 2 / B.D := rat_div_nonneg (rat_sq_nonneg B.C) hD
  have heq : B.A = B.S + B.C ^ 2 / B.D := by unfold Block2.S; grind
  rw [heq]
  have h := Rat.add_nonneg (Rat.le_of_lt hS) hC2
  have hne : 0 ≠ B.S + B.C ^ 2 / B.D := by
    intro h0
    have hsum0 : B.S + B.C ^ 2 / B.D = 0 := h0.symm
    have hSle : B.S ≤ 0 := by grind
    have hS0 : B.S = 0 := Rat.le_antisymm hSle (Rat.le_of_lt hS)
    rw [hS0] at hS
    exact Rat.lt_irrefl hS
  exact Rat.lt_of_le_of_ne h hne

theorem beta_nonneg {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S)
    {Bc : Rat} (hBc : 0 ≤ Bc) : 0 ≤ B.beta Bc := by
  unfold Block2.beta
  exact rat_div_nonneg hBc hS

theorem alpha_pos {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) :
    0 < B.alpha := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  unfold Block2.alpha
  exact rat_div_pos hA (Rat.mul_pos hD hS)

theorem kappa_nonneg {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) :
    0 ≤ B.kappa := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  unfold Block2.kappa
  exact rat_div_nonneg (rat_sq_nonneg B.C) (Rat.mul_pos hA hD)

theorem one_sub_kappa {B : Block2} (hA : B.A ≠ 0) (hD : B.D ≠ 0) :
    1 - B.kappa = B.S / B.A := by
  unfold Block2.kappa Block2.S
  grind

theorem kappa_lt_one {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) :
    B.kappa < 1 := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have h := B.one_sub_kappa (Rat.ne_of_gt hA) (Rat.ne_of_gt hD)
  rw [Rat.lt_iff_sub_pos]
  rw [h]
  exact rat_div_pos hS hA

/-- Exact Schur identity `beta = beta0 / (1 - kappa)`. -/
theorem beta_eq {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) (Bc : Rat) :
    B.beta Bc = B.beta0 Bc / (1 - B.kappa) := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hk := B.one_sub_kappa (Rat.ne_of_gt hA) (Rat.ne_of_gt hD)
  unfold Block2.beta Block2.beta0
  rw [hk]
  grind

/-- Exact cross identity `deltaSq = alpha * beta * kappa`. -/
theorem deltaSq_eq_alpha_beta_kappa {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S)
    (Bc : Rat) :
    B.deltaSq Bc = B.alpha * B.beta Bc * B.kappa := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  unfold Block2.deltaSq Block2.alpha Block2.beta Block2.kappa
  simp only [Rat.div_def]
  grind

/-- Scalar version of the report-01 Lemma 2 reduction bound
`deltaSq <= alpha * beta * kappa / (1 - kappa)`. -/
theorem deltaSq_le_reduction {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S)
    {Bc : Rat} (hBc : 0 ≤ Bc) :
    B.deltaSq Bc ≤ B.alpha * B.beta Bc * B.kappa / (1 - B.kappa) := by
  have hα0 : 0 ≤ B.alpha := Rat.le_of_lt (B.alpha_pos hD hS)
  have hβ0 : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
  have hk0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hk1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have hx0 : 0 ≤ B.alpha * B.beta Bc * B.kappa :=
    Rat.mul_nonneg (Rat.mul_nonneg hα0 hβ0) hk0
  have hden : 0 < 1 - B.kappa := by
    rw [Rat.lt_iff_sub_pos]
    grind
  rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
  rw [rat_le_div_iff hden]
  have hxk : 0 ≤ (B.alpha * B.beta Bc * B.kappa) * B.kappa :=
    Rat.mul_nonneg hx0 hk0
  have heq : (B.alpha * B.beta Bc * B.kappa) - (B.alpha * B.beta Bc * B.kappa) * B.kappa =
      (B.alpha * B.beta Bc * B.kappa) * (1 - B.kappa) := by grind
  have : (B.alpha * B.beta Bc * B.kappa) * (1 - B.kappa) ≤
      B.alpha * B.beta Bc * B.kappa := by grind
  exact this

theorem beta0_le_beta {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S)
    {Bc : Rat} (hBc : 0 ≤ Bc) : B.beta0 Bc ≤ B.beta Bc := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hdiff : B.beta Bc - B.beta0 Bc = Bc * B.C ^ 2 / (B.A * B.D * B.S) := by
    unfold Block2.beta Block2.beta0 Block2.S
    exact rat_beta_diff B.A B.C B.D Bc hAne hDne (by
      show B.A - B.C ^ 2 / B.D ≠ 0
      exact hSne)
  have hnonneg : 0 ≤ B.beta Bc - B.beta0 Bc := by
    rw [hdiff]
    exact rat_div_nonneg (Rat.mul_nonneg hBc (rat_sq_nonneg B.C))
      (Rat.mul_pos (Rat.mul_pos hA hD) hS)
  rw [Rat.le_iff_sub_nonneg]
  exact hnonneg

theorem inv_D_le_alpha {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S) :
    1 / B.D ≤ B.alpha := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hdiff : B.alpha - 1 / B.D = B.C ^ 2 / (B.D ^ 2 * B.S) := by
    unfold Block2.alpha Block2.S
    exact rat_alpha_diff B.A B.C B.D hAne hDne (by
      show B.A - B.C ^ 2 / B.D ≠ 0
      exact hSne)
  have hnonneg : 0 ≤ B.alpha - 1 / B.D := by
    rw [hdiff]
    exact rat_div_nonneg (rat_sq_nonneg B.C) (Rat.mul_pos (rat_sq_pos hD) hS)
  rw [Rat.le_iff_sub_nonneg]
  exact hnonneg

theorem mA_eq (B : Block2) (Bc CB : Rat) (hCB : CB ≠ 0) :
    B.A - Bc / CB = (B.A * CB - Bc) / CB := by
  grind

theorem mD_eq (B : Block2) (CA : Rat) (hCA : CA ≠ 0) :
    B.D - 1 / CA = (B.D * CA - 1) / CA := by
  grind

theorem mA_nonneg_iff {B : Block2} {Bc CB : Rat} (hA : 0 < B.A) (hCB : 0 < CB) :
    0 ≤ B.A - Bc / CB ↔ B.beta0 Bc ≤ CB := by
  have hsub : (0 ≤ B.A - Bc / CB) ↔ (Bc / CB ≤ B.A) :=
    (Rat.le_iff_sub_nonneg (Bc / CB) B.A).symm
  rw [hsub, rat_div_le_iff hCB]
  unfold Block2.beta0
  rw [rat_div_le_iff hA]
  rw [Rat.mul_comm B.A CB]

theorem mD_nonneg_iff {B : Block2} {CA : Rat} (hD : 0 < B.D) (hCA : 0 < CA) :
    0 ≤ B.D - 1 / CA ↔ 1 / B.D ≤ CA := by
  have hsub : (0 ≤ B.D - 1 / CA) ↔ (1 / CA ≤ B.D) :=
    (Rat.le_iff_sub_nonneg (1 / CA) B.D).symm
  rw [hsub, rat_div_le_iff hCA, rat_div_le_iff hD]
  rw [Rat.mul_comm B.D CA]

/-- The Gram determinant identity linking the Loewner determinant to the
margin product:
`(CA - alpha)(CB - beta) - deltaSq
   = CA*CB/(D*S) * ((A - Bc/CB)(D - 1/CA) - C^2)`. -/
theorem gram_margin_det_identity {B : Block2} (hD : 0 < B.D) (hS : 0 < B.S)
    {Bc CA CB : Rat} (hCA : 0 < CA) (hCB : 0 < CB) :
    (CA - B.alpha) * (CB - B.beta Bc) - B.deltaSq Bc =
      (CA * CB / (B.D * B.S)) *
        ((B.A - Bc / CB) * (B.D - 1 / CA) - B.C ^ 2) := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hCAne : CA ≠ 0 := Rat.ne_of_gt hCA
  have hCBne : CB ≠ 0 := Rat.ne_of_gt hCB
  unfold Block2.alpha Block2.beta Block2.deltaSq Block2.S
  exact rat_gram_identity B.A B.C B.D Bc CA CB hAne hDne (by
    show B.A - B.C ^ 2 / B.D ≠ 0
    exact hSne) hCAne hCBne

/-- **Gram criterion equivalence** (report-01/report-01 Lemma B), scalar 2x2 form:
the Loewner inequality `[[A - Bc/CB, C],[C, D - 1/CA]] >= 0` is equivalent
to the scalar margin conditions `alpha <= CA`, `beta <= CB`,
`deltaSq <= (CA - alpha)(CB - beta)`. -/
theorem gramPSD_iff_margins {B : Block2} {Bc CA CB : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : 0 < CA) (hCB : 0 < CB) :
    B.gramPSD Bc CA CB ↔ B.gramMargins Bc CA CB := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hCAne : CA ≠ 0 := Rat.ne_of_gt hCA
  have hCBne : CB ≠ 0 := Rat.ne_of_gt hCB
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hfactorpos : 0 < CA * CB / (B.D * B.S) :=
    rat_div_pos (Rat.mul_pos hCA hCB) (Rat.mul_pos hD hS)
  unfold Block2.gramPSD Block2.gramMargins
  rw [psd2_iff]
  constructor
  · rintro ⟨hMA, hMD, hdet⟩
    have hMA_le : B.A - Bc / CB ≤ B.A := by
      have hnon : 0 ≤ Bc / CB := rat_div_nonneg hBc hCB
      grind
    have hMD_le : B.D - 1 / CA ≤ B.D := by
      have hnon : 0 ≤ 1 / CA := Rat.le_of_lt (rat_div_pos (by grind : (0 : Rat) < 1) hCA)
      grind
    have hC2_div_MA : B.C ^ 2 / B.D ≤ B.A - Bc / CB := by
      have hle : B.C ^ 2 ≤ (B.A - Bc / CB) * B.D := by
        have h1 : (B.A - Bc / CB) * (B.D - 1 / CA) ≤
            (B.A - Bc / CB) * B.D :=
          Rat.mul_le_mul_of_nonneg_left hMD_le hMA
        exact Rat.le_trans hdet h1
      exact (rat_div_le_iff hD).mpr hle
    have hβ_le : B.beta Bc ≤ CB := by
      have hBcCB : Bc / CB ≤ B.S := by
        unfold Block2.S
        grind
      have hBc_le : Bc ≤ B.S * CB := (rat_div_le_iff hCB).mp hBcCB
      unfold Block2.beta
      rw [rat_div_le_iff hS, Rat.mul_comm CB B.S]
      exact hBc_le
    have hC2_div_MD : B.C ^ 2 / B.A ≤ B.D - 1 / CA := by
      have hle : B.C ^ 2 ≤ B.A * (B.D - 1 / CA) := by
        have h1 : (B.A - Bc / CB) * (B.D - 1 / CA) ≤
            B.A * (B.D - 1 / CA) :=
          Rat.mul_le_mul_of_nonneg_right hMA_le hMD
        exact Rat.le_trans hdet h1
      have hle' : B.C ^ 2 ≤ (B.D - 1 / CA) * B.A := by
        rwa [Rat.mul_comm B.A (B.D - 1 / CA)] at hle
      exact (rat_div_le_iff hA).mpr hle'
    have hinv_eq : B.D - B.C ^ 2 / B.A = 1 / B.alpha := by
      unfold Block2.alpha Block2.S
      simp only [Rat.div_def]
      grind
    have hinv_le : 1 / CA ≤ 1 / B.alpha := by
      have hle : B.D - (B.D - 1 / CA) ≤ B.D - B.C ^ 2 / B.A := by grind
      rw [hinv_eq] at hle
      have h1 : 1 / CA = B.D - (B.D - 1 / CA) := by grind
      rw [h1]
      exact hle
    have hα_le : B.alpha ≤ CA := rat_le_of_inv_le_inv hCA hαpos hinv_le
    refine ⟨hα_le, hβ_le, ?_⟩
    have hid := B.gram_margin_det_identity (Bc := Bc) hD hS hCA hCB
    have hdet' : 0 ≤ (B.A - Bc / CB) * (B.D - 1 / CA) - B.C ^ 2 :=
      (Rat.le_iff_sub_nonneg (B.C ^ 2)
        ((B.A - Bc / CB) * (B.D - 1 / CA))).mp hdet
    have hrhs := Rat.mul_nonneg (Rat.le_of_lt hfactorpos) hdet'
    rw [Rat.le_iff_sub_nonneg, hid]
    exact hrhs
  · rintro ⟨hα_le, hβ_le, hmarg⟩
    have hMA : 0 ≤ B.A - Bc / CB :=
      (B.mA_nonneg_iff hA hCB).mpr
        (Rat.le_trans (B.beta0_le_beta hD hS hBc) hβ_le)
    have hMD : 0 ≤ B.D - 1 / CA :=
      (B.mD_nonneg_iff hD hCA).mpr
        (Rat.le_trans (B.inv_D_le_alpha hD hS) hα_le)
    have hid := B.gram_margin_det_identity (Bc := Bc) hD hS hCA hCB
    have hmarg0 : 0 ≤ (CA - B.alpha) * (CB - B.beta Bc) - B.deltaSq Bc :=
      (Rat.le_iff_sub_nonneg (B.deltaSq Bc)
        ((CA - B.alpha) * (CB - B.beta Bc))).mp hmarg
    rw [hid] at hmarg0
    have hfacne : CA * CB / (B.D * B.S) ≠ 0 := Rat.ne_of_gt hfactorpos
    have hm := Rat.mul_nonneg hmarg0 (Rat.le_of_lt ((Rat.inv_pos).mpr hfactorpos))
    have hcancel : (CA * CB / (B.D * B.S) *
          ((B.A - Bc / CB) * (B.D - 1 / CA) - B.C ^ 2)) *
        (CA * CB / (B.D * B.S))⁻¹ =
        (B.A - Bc / CB) * (B.D - 1 / CA) - B.C ^ 2 :=
      rat_mul_inv_cancel_right _ _ hfacne
    rw [hcancel] at hm
    have hcle : B.C ^ 2 ≤ (B.A - Bc / CB) * (B.D - 1 / CA) :=
      (Rat.le_iff_sub_nonneg (B.C ^ 2)
        ((B.A - Bc / CB) * (B.D - 1 / CA))).mpr hm
    exact ⟨hMA, hMD, hcle⟩

/-- Arithmetic ratio bound used in Proposition 3:
if `K0 + 2 K1 ≤ n` then
`(1 + K0/n) / (1 - K1/n) ≤ 1 + (K0 + 2 K1)/n`. -/
theorem ratio_bound {K0 K1 n : Rat} (hn : 0 < n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hK : K0 + 2 * K1 ≤ n) :
    (1 + K0 / n) / (1 - K1 / n) ≤ 1 + (K0 + 2 * K1) / n := by
  have hK1div : 0 ≤ K1 / n := rat_div_nonneg hK1 hn
  have h2K : 2 * K1 ≤ n := by grind
  have hxle : K1 / n ≤ 1 / 2 := by
    rw [rat_div_le_iff hn]
    have h := Rat.mul_le_mul_of_nonneg_left h2K
      (show (0 : Rat) ≤ 1 / 2 by grind)
    calc
      K1 = (1 / 2) * (2 * K1) := by grind
      _ ≤ (1 / 2) * n := h
  have hx : 0 < 1 - K1 / n := by grind
  rw [rat_div_le_iff hx]
  have hdiff : (1 + (K0 + 2 * K1) / n) * (1 - K1 / n) - (1 + K0 / n)
      = (K1 / n) * (1 - (K0 + 2 * K1) / n) := by
    simp only [Rat.div_def]
    grind
  have hle1 : (K0 + 2 * K1) / n ≤ 1 := by
    rw [rat_div_le_iff hn, Rat.one_mul]
    exact hK
  have hnonneg : 0 ≤ (K1 / n) * (1 - (K0 + 2 * K1) / n) := by
    apply Rat.mul_nonneg hK1div
    grind
  rw [Rat.le_iff_sub_nonneg]
  rw [hdiff]
  exact hnonneg

/-- **Conditional Gram closure** (report-01 Proposition 3, scalar block form):
fixed margin `alpha <= CA0 - m`, `beta0 <= 1 + K0/n`, `kappa <= K1/n`
with `n >= max(2 K1, K0 + 2 K1)` give Gram with
`CB = 1 + K/n`, `K = K0 + 2 K1 + 4 CA0 K1 / m`. -/
theorem conditional_gram_closure {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA0 : 0 < CA0) (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hK1n : 2 * K1 ≤ n) (hKn : K0 + 2 * K1 ≤ n)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramPSD Bc CA0
      (1 + (K0 + 2 * K1 + 4 * CA0 * K1 / m) / n) := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSne : B.S ≠ 0 := Rat.ne_of_gt hS
  have hmne : m ≠ 0 := Rat.ne_of_gt hm
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hα0 : 0 ≤ B.alpha := Rat.le_of_lt (B.alpha_pos hD hS)
  have hβ0nonneg : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
  have hK1div : 0 ≤ K1 / n := rat_div_nonneg hK1 hn
  have hxle : K1 / n ≤ 1 / 2 := by
    rw [rat_div_le_iff hn]
    have h := Rat.mul_le_mul_of_nonneg_left hK1n
      (show (0 : Rat) ≤ 1 / 2 by grind)
    calc
      K1 = (1 / 2) * (2 * K1) := by grind
      _ ≤ (1 / 2) * n := h
  have hκhalf : B.kappa ≤ 1 / 2 := Rat.le_trans hκ hxle
  have hden : 0 < 1 - K1 / n := by grind
  have hdenκ : 0 < 1 - B.kappa := by grind
  have hβ_ratio : B.beta Bc ≤ (1 + K0 / n) / (1 - K1 / n) := by
    rw [B.beta_eq hD hS Bc]
    have hnum : 0 ≤ 1 + K0 / n := by
      have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
      grind
    have h1 : B.beta0 Bc / (1 - B.kappa) ≤ (1 + K0 / n) / (1 - B.kappa) :=
      rat_div_le_div_right hβ0 hdenκ
    have h2 : (1 + K0 / n) / (1 - B.kappa) ≤
        (1 + K0 / n) / (1 - K1 / n) :=
      rat_div_le_div_left hnum hden (by grind)
    exact Rat.le_trans h1 h2
  have hβ_bound : B.beta Bc ≤ 1 + (K0 + 2 * K1) / n :=
    Rat.le_trans hβ_ratio (ratio_bound hn hK0 hK1 hKn)
  have hβ2 : B.beta Bc ≤ 2 := by
    have h1 : (K0 + 2 * K1) / n ≤ 1 := by
      rw [rat_div_le_iff hn, Rat.one_mul]
      exact hKn
    grind
  have hαCA0 : B.alpha ≤ CA0 := by grind
  let K : Rat := K0 + 2 * K1 + 4 * CA0 * K1 / m
  have hKdef : K = K0 + 2 * K1 + 4 * CA0 * K1 / m := rfl
  have hterm_nonneg : 0 ≤ 4 * CA0 * K1 / m := by
    apply rat_div_nonneg
    · apply Rat.mul_nonneg
      · apply Rat.mul_nonneg
        · grind
        · exact Rat.le_of_lt hCA0
      · exact hK1
    · exact hm
  have hKge : K0 + 2 * K1 ≤ K := by
    rw [hKdef]
    grind
  have hKnonneg : 0 ≤ K := by grind
  have hβ_CB : B.beta Bc ≤ 1 + K / n := by
    have hdivle : (K0 + 2 * K1) / n ≤ K / n :=
      rat_div_le_div_right hKge hn
    grind
  have hδ : B.deltaSq Bc ≤ 4 * CA0 * K1 / n := by
    rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
    have hαβ : B.alpha * B.beta Bc ≤ CA0 * 2 := by
      have h1 : B.alpha * B.beta Bc ≤ CA0 * B.beta Bc :=
        Rat.mul_le_mul_of_nonneg_right hαCA0 hβ0nonneg
      have h2 : CA0 * B.beta Bc ≤ CA0 * 2 :=
        Rat.mul_le_mul_of_nonneg_left hβ2 (Rat.le_of_lt hCA0)
      exact Rat.le_trans h1 h2
    have hstep1 : B.alpha * B.beta Bc * B.kappa ≤
        (B.alpha * B.beta Bc) * (K1 / n) :=
      Rat.mul_le_mul_of_nonneg_left hκ (Rat.mul_nonneg hα0 hβ0nonneg)
    have hstep2 : (B.alpha * B.beta Bc) * (K1 / n) ≤
        (CA0 * 2) * (K1 / n) :=
      Rat.mul_le_mul_of_nonneg_right hαβ hK1div
    have hxnon : 0 ≤ (CA0 * 2) * (K1 / n) :=
      Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos hCA0 (by grind))) hK1div
    have hstep3 : (CA0 * 2) * (K1 / n) ≤ 4 * CA0 * K1 / n := by
      have heq : 4 * CA0 * K1 / n = 2 * ((CA0 * 2) * (K1 / n)) := by
        simp only [Rat.div_def]
        grind
      rw [heq]
      grind
    exact Rat.le_trans (Rat.le_trans hstep1 hstep2) hstep3
  have hgapα : m ≤ CA0 - B.alpha := by grind
  have hgapβ : 4 * CA0 * K1 / (m * n) ≤ 1 + K / n - B.beta Bc := by
    have hKexpr : K / n =
        (K0 + 2 * K1) / n + (4 * CA0 * K1 / m) / n := by
      rw [hKdef]
      simp only [Rat.div_def]
      grind
    have hterm : 4 * CA0 * K1 / (m * n) = (4 * CA0 * K1 / m) / n := by
      simp only [Rat.div_def]
      grind
    rw [hterm, hKexpr]
    grind
  have hterm2_nonneg : 0 ≤ 4 * CA0 * K1 / (m * n) := by
    apply rat_div_nonneg
    · apply Rat.mul_nonneg
      · apply Rat.mul_nonneg
        · grind
        · exact Rat.le_of_lt hCA0
      · exact hK1
    · exact Rat.mul_pos hm hn
  have hprod : m * (4 * CA0 * K1 / (m * n)) ≤
      (CA0 - B.alpha) * (1 + K / n - B.beta Bc) :=
    rat_mul_le_mul hgapα hgapβ hterm2_nonneg (by grind)
  have hmul_eq : m * (4 * CA0 * K1 / (m * n)) = 4 * CA0 * K1 / n := by
    simp only [Rat.div_def]
    grind
  have hmarg : B.deltaSq Bc ≤
      (CA0 - B.alpha) * (1 + K / n - B.beta Bc) := by
    grind
  have hCBpos : 0 < 1 + K / n := by
    have : 0 ≤ K / n := rat_div_nonneg hKnonneg hn
    grind
  have hfin : B.gramPSD Bc CA0 (1 + K / n) :=
    (B.gramPSD_iff_margins hD hS hBc hCA0 hCBpos).mpr
      ⟨hαCA0, hβ_CB, hmarg⟩
  exact hfin

/-- **report-01 exact 2x2 calibration family**: `A=5, C=1, D=3, Bc=2` gives
`S=14/3`, `beta0=2/5`, `kappa=1/15`, `beta=3/7`, `alpha=5/14`,
`deltaSq=1/98`. -/
theorem calibration_family :
    (Block2.mk 5 1 3).S = 14 / 3 ∧
    (Block2.mk 5 1 3).beta0 2 = 2 / 5 ∧
    (Block2.mk 5 1 3).kappa = 1 / 15 ∧
    (Block2.mk 5 1 3).beta 2 = 3 / 7 ∧
    (Block2.mk 5 1 3).alpha = 5 / 14 ∧
    (Block2.mk 5 1 3).deltaSq 2 = 1 / 98 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.beta0, Rat.div_def] <;> grind
  · simp only [Block2.kappa, Rat.div_def] <;> grind
  · simp only [Block2.beta, Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.alpha, Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.deltaSq, Block2.S, Rat.div_def] <;> grind

/-- Concrete conditional-closure instance (`CA0=1`, `CB0=2`, block from the
calibration family) satisfies the Gram criterion. -/
theorem calibration_gram :
    (Block2.mk 5 1 3).gramPSD 2 1 2 := by
  unfold Block2.gramPSD
  rw [psd2_iff]
  grind

end Block2

/-! ## Leakage scalar reductions and X_avg algebra -/

/-!
# YM.report.LeakageXAvg

Rational scalar reductions for the M2 leakage/coherence bound
(report-02 `research/M2_LEAKAGE_PROOF.md`) and the averaged
exterior-information `(X_avg)` theorem of report-03 (`research/XAVG_RP.md`):
`(BL) + (BP_f) => (X_avg)` with `ε_X = C_∂ / (ϖ n')`, the exact 4D
boundary counts, and the exact first-chaos iid-Gaussian obstruction
`ε_X = 1/(n'+1)` (p = 1, no p = 2).

Self-contained over core `Rat` plus `YM.report.BlockAlgebra`; no Mathlib.
-/


/-! ## Rational power helpers -/

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]; simp

theorem rat_pow_three (x : Rat) : x ^ 3 = x ^ 2 * x := by
  rw [Rat.pow_succ]

theorem rat_pow_four (x : Rat) : x ^ 4 = x ^ 3 * x := by
  rw [Rat.pow_succ]

/-! ## M2: contraction and conditional-covariance reductions -/

/-- One-mode contraction inequality: for `0 <= m <= 1` and `r >= 0`,
`m (1 - m) r <= (1 - m) r` (the scalar content of
`M_x (I - M_x) <= I - M_x` in report-02 (1.5)). -/
theorem contraction_single (m r : Rat) (hm0 : 0 ≤ m) (hm1 : m ≤ 1) (hr : 0 ≤ r) :
    m * (1 - m) * r ≤ (1 - m) * r := by
  have hnon : 0 ≤ (1 - m) * r := Rat.mul_nonneg (by grind) hr
  have h := Rat.mul_le_mul_of_nonneg_right hm1 hnon
  calc
    m * (1 - m) * r = m * ((1 - m) * r) := Rat.mul_assoc _ _ _
    _ ≤ 1 * ((1 - m) * r) := h
    _ = (1 - m) * r := Rat.one_mul _

/-- Basic M2 leakage bound: with `sumWx <= n4 * A` (where `n4 = n'^4`) and
diagonal coherence `sumNorm <= Rcoh * sumWx`, the Schur loss obeys
`α * ||C*g||^2 / A <= α * Rcoh / n4`, where
`||C*g||^2 = sumNorm / (n4 * n4)` (`n'^8 = n4^2`). -/
theorem m2_leakage_bound_basic {n4 α Rcoh A sumWx sumNorm : Rat}
    (hn4 : 0 < n4) (hα : 0 ≤ α) (hR : 0 ≤ Rcoh) (hA : 0 < A)
    (hW0 : 0 ≤ sumWx)
    (hW : sumWx ≤ n4 * A)
    (hCoh : sumNorm ≤ Rcoh * sumWx) :
    α * (sumNorm / (n4 * n4)) / A ≤ α * Rcoh / n4 := by
  have hWAb : sumNorm ≤ Rcoh * (n4 * A) :=
    Rat.le_trans hCoh (Rat.mul_le_mul_of_nonneg_left hW hR)
  have hWAb' : sumNorm ≤ Rcoh * n4 * A := by
    rwa [← Rat.mul_assoc Rcoh n4 A] at hWAb
  have hden : 0 < n4 * n4 := Rat.mul_pos hn4 hn4
  have hdiv : sumNorm / (n4 * n4) ≤ Rcoh * A / n4 := by
    have h1 : sumNorm / (n4 * n4) ≤ (Rcoh * n4 * A) / (n4 * n4) :=
      rat_div_le_div_right hWAb' hden
    have heq : (Rcoh * n4 * A) / (n4 * n4) = Rcoh * A / n4 := by
      simp only [Rat.div_def]
      grind
    rwa [heq] at h1
  have hdivα : α * (sumNorm / (n4 * n4)) ≤ α * (Rcoh * A / n4) :=
    Rat.mul_le_mul_of_nonneg_left hdiv hα
  have hdivide : α * (sumNorm / (n4 * n4)) / A ≤
      α * (Rcoh * A / n4) / A :=
    rat_div_le_div_right hdivα hA
  have heqR : α * (Rcoh * A / n4) / A = α * Rcoh / n4 := by
    simp only [Rat.div_def]
    grind
  rwa [heqR] at hdivide

/-- Refined M2 bound with the single-cube exterior contraction constant
`rho2` (`(X)` / conditional covariance bound `sumWx <= rho2 * n'^4 * A`). -/
theorem m2_leakage_bound_refined {n4 α rho2 Rcoh A sumWx sumNorm : Rat}
    (hn4 : 0 < n4) (hα : 0 ≤ α) (hρ : 0 ≤ rho2) (hR : 0 ≤ Rcoh) (hA : 0 < A)
    (hW0 : 0 ≤ sumWx)
    (hW : sumWx ≤ rho2 * n4 * A)
    (hCoh : sumNorm ≤ Rcoh * sumWx) :
    α * (sumNorm / (n4 * n4)) / A ≤ α * rho2 * Rcoh / n4 := by
  have hWAb : sumNorm ≤ Rcoh * (rho2 * n4 * A) :=
    Rat.le_trans hCoh (Rat.mul_le_mul_of_nonneg_left hW hR)
  have hWAb' : sumNorm ≤ Rcoh * rho2 * n4 * A := by
    have hcomm : Rcoh * (rho2 * n4 * A) = Rcoh * rho2 * n4 * A := by grind
    rwa [hcomm] at hWAb
  have hden : 0 < n4 * n4 := Rat.mul_pos hn4 hn4
  have hdiv : sumNorm / (n4 * n4) ≤ Rcoh * rho2 * A / n4 := by
    have h1 : sumNorm / (n4 * n4) ≤ (Rcoh * rho2 * n4 * A) / (n4 * n4) :=
      rat_div_le_div_right hWAb' hden
    have heq : (Rcoh * rho2 * n4 * A) / (n4 * n4) = Rcoh * rho2 * A / n4 := by
      simp only [Rat.div_def]
      grind
    rwa [heq] at h1
  have hdivα : α * (sumNorm / (n4 * n4)) ≤ α * (Rcoh * rho2 * A / n4) :=
    Rat.mul_le_mul_of_nonneg_left hdiv hα
  have hdivide : α * (sumNorm / (n4 * n4)) / A ≤
      α * (Rcoh * rho2 * A / n4) / A :=
    rat_div_le_div_right hdivα hA
  have heqR : α * (Rcoh * rho2 * A / n4) / A = α * rho2 * Rcoh / n4 := by
    simp only [Rat.div_def]
    grind
  rw [heqR] at hdivide
  have heq2 : α * rho2 * Rcoh / n4 = α * rho2 * Rcoh / n4 := rfl
  exact hdivide

/-- Conditional coherence consequence (report-02 (C2) ⇒ M2): if
`Rcoh <= C * n2` with `n4 = n2 * n2`, then
`α * rho2 * Rcoh / n4 <= α * rho2 * C / n2`. -/
theorem m2_conditional_coherence {n2 α rho2 Rcoh C : Rat}
    (hn2 : 0 < n2) (hα : 0 ≤ α) (hρ : 0 ≤ rho2) (hR : 0 ≤ Rcoh)
    (hCohBound : Rcoh ≤ C * n2) :
    α * rho2 * Rcoh / (n2 * n2) ≤ α * rho2 * C / n2 := by
  have hden : 0 < n2 * n2 := Rat.mul_pos hn2 hn2
  rw [rat_div_le_iff hden]
  have hαR : 0 ≤ α * rho2 := Rat.mul_nonneg hα hρ
  have h1 : (α * rho2) * Rcoh ≤ (α * rho2) * (C * n2) :=
    Rat.mul_le_mul_of_nonneg_left hCohBound hαR
  have heq : (α * rho2 * C / n2) * (n2 * n2) = (α * rho2) * (C * n2) := by
    simp only [Rat.div_def]
    grind
  rw [heq]
  have heq2 : α * rho2 * Rcoh = (α * rho2) * Rcoh := by grind
  rw [heq2]
  exact h1

/-! ## report-03: X_avg from (BL) + (BP_f) -/

/-- Purely algebraic content of report-03 Theorem 2.1:
`||F||^2 * (BL) + (BP_f) ⇒ (X_avg)` with `ε_X = C_∂ / (ϖ n')`. -/
theorem xavg_of_BL_BP {np varpi Cpartial SF normSq sumG : Rat}
    (hnp : 0 < np) (hvarpi : 0 < varpi) (hC : 0 ≤ Cpartial)
    (hnorm : 0 ≤ normSq)
    (hBL : SF ≤ Cpartial * np ^ 3 * normSq)
    (hBP : varpi * normSq ≤ sumG / np ^ 4) :
    SF ≤ (Cpartial / (varpi * np)) * sumG := by
  have hden4 : 0 < np ^ 4 := (Rat.pow_pos (n := 4) hnp)
  have hBP' : (varpi * normSq) * np ^ 4 ≤ sumG := (rat_le_div_iff hden4).mp hBP
  have hfacnonneg : 0 ≤ Cpartial / (varpi * np) :=
    rat_div_nonneg hC (Rat.mul_pos hvarpi hnp)
  have hmul := Rat.mul_le_mul_of_nonneg_left hBP' hfacnonneg
  have hLHS : (Cpartial / (varpi * np)) * ((varpi * normSq) * np ^ 4) =
      Cpartial * np ^ 3 * normSq := by
    have h4 : np ^ 4 = np ^ 3 * np := rat_pow_four np
    rw [Rat.div_def, h4]
    have hnne : np ≠ 0 := Rat.ne_of_gt hnp
    have hvne : varpi ≠ 0 := Rat.ne_of_gt hvarpi
    grind [Rat.mul_assoc, Rat.mul_comm, Rat.inv_mul_cancel, Rat.mul_inv_cancel]
  rw [hLHS] at hmul
  exact Rat.le_trans hBL hmul

/-- Exact 4D `T(x)`-membership count: `2 n'^3 (n'-1) - n'^3 (n'-2) = n'^4`. -/
theorem boundary_T_count (n : Rat) :
    2 * n ^ 3 * (n - 1) - n ^ 3 * (n - 2) = n ^ 4 := by
  rw [rat_pow_three, rat_pow_four]
  grind

/-- Exact 4D boundary-cut count: `2 (n'^3(n'-1) - n'^3(n'-2)) = 2 n'^3`. -/
theorem boundary_cut_count (n : Rat) :
    2 * (n ^ 3 * (n - 1) - n ^ 3 * (n - 2)) = 2 * n ^ 3 := by
  grind

/-! ## report-03: exact iid Gaussian first-chaos constant and p=2 obstruction -/

/-- First-chaos iid block-average Gaussian: denominator
`(n'+1) * (1/2)` per block, numerator `2 * (1/4)` (two cut cubes),
giving `ε_X = 1/(n'+1)` exactly. -/
theorem iid_first_chaos_epsilon (n' : Rat) (hn : 0 < n' + 1) :
    (2 * ((1 : Rat) / 4)) / ((n' + 1) * ((1 : Rat) / 2)) =
      1 / (n' + 1) := by
  simp only [Rat.div_def]
  grind

/-- Exact identity `n'^2 * ε_X = n' - 1 + 1/(n'+1)` for `ε_X = 1/(n'+1)`. -/
theorem iid_nsquare_eps_identity (n : Rat) (hn : n + 1 ≠ 0) :
    n ^ 2 * (1 / (n + 1)) = n - 1 + 1 / (n + 1) := by
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

/-- Therefore `n'^2 ε_X >= n' - 1` for `n' >= 0`; in particular no uniform
`p = 2` bound `ε_X <= B / n'^2` can hold. -/
theorem iid_nsquare_eps_ge (n : Rat) (hn : 0 ≤ n) :
    n - 1 ≤ n ^ 2 * (1 / (n + 1)) := by
  have hne : n + 1 ≠ 0 := by grind
  rw [iid_nsquare_eps_identity n hne]
  have hpos : 0 < n + 1 := by grind
  have hinv : 0 ≤ 1 / (n + 1) := Rat.le_of_lt (rat_div_pos (by grind : (0 : Rat) < 1) hpos)
  grind

/-- For every rational bound `B` there is `n >= 0` with
`n^2 * ε_X > B` (`ε_X = 1/(n+1)`), refuting any uniform `p >= 2` bound. -/
theorem iid_p2_unbounded (B : Rat) (hB : 0 ≤ B) :
    ∃ n : Rat, 0 ≤ n ∧ B < n ^ 2 * (1 / (n + 1)) := by
  refine ⟨B + 2, by grind, ?_⟩
  have hle := iid_nsquare_eps_ge (B + 2) (by grind)
  grind

/-! ## Worst-case reflection-positive Gaussian block algebra -/

/-!
# YM.report.WorstCaseRP

Exact rational worst-case block algebra of the report-02 reflection-positive
Gaussian block/fibre model (`research/M2_LEAKAGE_PROOF.md`, Section 3):
the constant-mode blocks `A, C, D`, the Schur loss
`kappa = (1-r)^2 / ((1+r)(5+r))` with `r = rho/(3-2 rho)`, the value
`kappa = 675/3619` at `rho = 1/16`, and the BULK trial ratio
`1472/1457 > 1`.
-/


/-- `r = gamma / rho = rho / (3 - 2 rho)`. -/
def rpR (rho : Rat) : Rat := rho / (3 - 2 * rho)

/-- Constant coarse mode block `A = (rho + gamma)/2`. -/
def rpA (rho : Rat) : Rat := (rho + rho * rpR rho) / 2

/-- Squared off-diagonal block `C^2 = (-rho + gamma)^2 / 12`. -/
def rpCsq (rho : Rat) : Rat := (-rho + rho * rpR rho) ^ 2 / 12

/-- Constant vertical mode block `D = (5 rho + gamma)/6`. -/
def rpD (rho : Rat) : Rat := (5 * rho + rho * rpR rho) / 6

/-- Schur loss `kappa = C^2 / (A D)`. -/
def rpKappa (rho : Rat) : Rat := rpCsq rho / (rpA rho * rpD rho)

/-- Coarse-only BULK trial ratio `2(3 - 2 rho) / ((2 - rho)(3 - rho))`. -/
def rpTrial (rho : Rat) : Rat :=
  2 * (3 - 2 * rho) / ((2 - rho) * (3 - rho))

theorem rat_div_mul_right_comm' (a b c : Rat) : a / c * b = a * b / c := by
  rw [Rat.div_def, Rat.div_def]
  calc
    a * c⁻¹ * b = a * (c⁻¹ * b) := Rat.mul_assoc _ _ _
    _ = a * (b * c⁻¹) := by rw [Rat.mul_comm c⁻¹ b]
    _ = a * b * c⁻¹ := (Rat.mul_assoc _ _ _).symm

theorem rat_div_eq_iff_mul_right' {a b c : Rat} (hb : b ≠ 0) :
    a / b = c ↔ a = c * b := by
  constructor
  · intro h
    have h' := congrArg (fun t => t * b) h
    rw [Rat.div_mul_cancel hb] at h'
    exact h'
  · intro h
    rw [h]
    exact Rat.mul_div_cancel hb

theorem rat_div_eq_div_iff' {a b c d : Rat} (hb : b ≠ 0) (hd : d ≠ 0) :
    a / b = c / d ↔ a * d = c * b := by
  rw [rat_div_eq_iff_mul_right' hb]
  constructor
  · intro h
    have h' := congrArg (fun t => t * d) h
    have hcomm : (c / d * b) * d = c * b := by
      calc
        (c / d * b) * d = (c / d) * (b * d) := Rat.mul_assoc _ _ _
        _ = (c / d) * (d * b) := by rw [Rat.mul_comm b d]
        _ = ((c / d) * d) * b := (Rat.mul_assoc _ _ _).symm
        _ = c * b := by rw [Rat.div_mul_cancel hd]
    rw [hcomm] at h'
    exact h'
  · intro h
    rw [rat_div_mul_right_comm' c b d, ← h]
    exact (Rat.mul_div_cancel hd).symm

theorem rat_div_cancel_left {c a b : Rat} (hc : c ≠ 0) (hb : b ≠ 0) :
    (c * a) / (c * b) = a / b := by
  have hcb : c * b ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hc h
    · exact hb h
  rw [rat_div_eq_div_iff' hcb hb]
  calc
    c * a * b = c * (a * b) := Rat.mul_assoc _ _ _
    _ = c * (b * a) := by rw [Rat.mul_comm a b]
    _ = c * b * a := (Rat.mul_assoc _ _ _).symm
    _ = a * (c * b) := Rat.mul_comm _ _

/-- Exact formula `kappa = (1-r)^2 / ((1+r)(5+r))`. -/
theorem rp_kappa_formula (rho : Rat)
    (h3 : 3 - 2 * rho ≠ 0)
    (hA : rho + rho * rpR rho ≠ 0)
    (hD : 5 * rho + rho * rpR rho ≠ 0)
    (h1r : 1 + rpR rho ≠ 0)
    (h5r : 5 + rpR rho ≠ 0) :
    rpKappa rho =
      (1 - rpR rho) ^ 2 / ((1 + rpR rho) * (5 + rpR rho)) := by
  have hrho : rho ≠ 0 := by
    intro h0
    subst h0
    exact hA (by unfold rpR; grind)
  have h2 : rho ^ 2 = rho * rho := by rw [Rat.pow_succ]; simp
  have hAeq : rpA rho = rho * (1 + rpR rho) / 2 := by unfold rpA; grind
  have hCeq : rpCsq rho = rho ^ 2 * (1 - rpR rho) ^ 2 / 12 := by
    unfold rpCsq
    have hsq : (1 - rpR rho) ^ 2 = (rpR rho - 1) ^ 2 := by grind
    rw [hsq, h2]
    grind
  have hDeq : rpD rho = rho * (5 + rpR rho) / 6 := by unfold rpD; grind
  rw [rpKappa, hAeq, hCeq, hDeq]
  have hden : (rho * (1 + rpR rho) / 2) * (rho * (5 + rpR rho) / 6) =
      rho ^ 2 * ((1 + rpR rho) * (5 + rpR rho)) / 12 := by
    rw [h2]; simp only [Rat.div_def]; grind
  rw [hden]
  have hnum : rho ^ 2 * (1 - rpR rho) ^ 2 / 12 =
      (rho ^ 2 / 12) * (1 - rpR rho) ^ 2 := by
    simp only [Rat.div_def]; grind
  have hden2 : rho ^ 2 * ((1 + rpR rho) * (5 + rpR rho)) / 12 =
      (rho ^ 2 / 12) * ((1 + rpR rho) * (5 + rpR rho)) := by
    simp only [Rat.div_def]; grind
  rw [hnum, hden2]
  have hb : (1 + rpR rho) * (5 + rpR rho) ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact h1r h
    · exact h5r h
  have hc : rho ^ 2 / 12 ≠ 0 := by
    intro h0
    have hzero : rho ^ 2 * (12 : Rat)⁻¹ = 0 := h0
    rcases Rat.mul_eq_zero.mp hzero with h | h
    · have hrr : rho * rho = 0 := by
        rw [← h2]; exact h
      rcases Rat.mul_eq_zero.mp hrr with hh | hh
      · exact hrho hh
      · exact hrho hh
    · have hpos : (0 : Rat) < (12 : Rat)⁻¹ := (Rat.inv_pos).mpr (by grind)
      exact Rat.ne_of_gt hpos h
  exact rat_div_cancel_left hc hb

/-- At `rho = 1/16`, the Schur loss equals `675/3619`. -/
theorem rp_kappa_1_16 : rpKappa (1 / 16) = 675 / 3619 := by
  unfold rpKappa rpA rpCsq rpD rpR
  simp only [Rat.div_def]
  grind

theorem rp_kappa_1_16_pos : (0 : Rat) < rpKappa (1 / 16) := by
  rw [rp_kappa_1_16]
  grind

/-- `r = 1/46` at `rho = 1/16`. -/
theorem rp_r_1_16 : rpR (1 / 16) = 1 / 46 := by
  unfold rpR
  simp only [Rat.div_def]
  grind

/-- The constant-mode block at `rho = 1/16` is strictly positive:
`A > 0`, `D > 0`, and `A D - C^2 > 0`. -/
theorem rp_block_pos_1_16 :
    0 < rpA (1 / 16) ∧ 0 < rpD (1 / 16) ∧
      rpCsq (1 / 16) < rpA (1 / 16) * rpD (1 / 16) := by
  unfold rpA rpCsq rpD rpR
  simp only [Rat.div_def]
  grind

/-- The BULK trial ratio at `rho = 1/16` equals `1472/1457 > 1`. -/
theorem rp_trial_1_16 : rpTrial (1 / 16) = 1472 / 1457 := by
  unfold rpTrial
  simp only [Rat.div_def]
  grind

theorem rp_trial_gt_one : (1 : Rat) < rpTrial (1 / 16) := by
  rw [rp_trial_1_16]
  grind

/-- Positivity of the 2x2 coarse/fibre covariance block
`[[2,1],[1,2]]`: `2x^2 + 2xy + 2y^2 >= 0`. -/
theorem rp_cov_psd (x y : Rat) :
    0 ≤ 2 * x ^ 2 + 2 * x * y + 2 * y ^ 2 := by
  have hsqx : 0 ≤ x ^ 2 := rat_sq_nonneg x
  have hsqy : 0 ≤ y ^ 2 := rat_sq_nonneg y
  have hsqxy : 0 ≤ (x + y) ^ 2 := rat_sq_nonneg (x + y)
  have hx2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  have hy2 : y ^ 2 = y * y := by rw [Rat.pow_succ]; simp
  have hxy2 : (x + y) ^ 2 = (x + y) * (x + y) := by rw [Rat.pow_succ]; simp
  have heq : 2 * x ^ 2 + 2 * x * y + 2 * y ^ 2 =
      (x + y) ^ 2 + x ^ 2 + y ^ 2 := by
    rw [hx2, hy2, hxy2]
    grind
  rw [heq]
  exact Rat.add_nonneg (Rat.add_nonneg hsqxy hsqx) hsqy

end YM.W32D
