import Init

/-!
# W39C13Core

Self-contained Lean 4 core (`Init` only, no Mathlib) extending the Campaign C18
rational core (`W38C18Core.lean`) with the formal/algebraic content of Campaign
C13 (UV-OS transfer, constructive continuum, Balaban/Smith print locks):

* Sharp band criterion `D' γ^2 ≤ R1 β` with `R1 β = β(2+β)` and `R2 β = R1 β/(1+β)^2`:
  sufficiency chains and the **corrected** necessity/sharpness statement on the
  admissible band class (the failing inequality for `u_n = γ^{-2}, u_m = u_n + D'`
  is `g_n^2/g_m^2 = u_m/u_n = 1 + D' γ^2 > (1+β)^2`, i.e. the second comparison
  `g_n ≤ (1+β)(n-m)^{1/2} g_m`; the companion `ρ = 2E - A_L/2 > 0` failure is
  `u_m = u_n - ρ`, `g_m^2/g_n^2 = 1/(1-ργ^2) > (1+β)^2`, i.e. the first
  comparison `g_m ≤ (1+β) g_n`).
* Step-invariance closure algebra (C13-L2, conditional on `b_j ≡ b`):
  an Archimedean pinning theorem (`|B_n - n A_L| ≤ E` for all `n ≥ 1` forces
  `b = A_L`), the per-step interval `A_L/2 ≤ 𝔅_{j+1} ≤ 3 A_L/2` from
  `|𝔅_{j+1} - A_L| ≤ A_L/2`, and the all-window bound
  `A_L/2 (n-k) ≤ u_k - u_n ≤ 3 A_L/2 (n-k)` by induction.
* Exact report-refutation witness `(31, 51/2, 29)`: satisfies every band inequality
  and `D'/h_1 ≤ R1(1/10)`, yet `u_0/u_1 = 62/51 > 121/100 = (1+1/10)^2`.
* `E_±` extensive-bound defect interval `±16(E_+ + E_-) S^4` and endpoint
  attainment (`±512` at `S=2, E_±=1`; ratio `35072` to the seed `2/137`).
* Sharpened dyadic-gap constants `C_new = 426149/6250`,
  `q_new = 2 C_new/137 = 426149/428125`, `1-q_new = 1976/428125 > 23/5000 > 9/3416`.
* Inherited `R2(1/1000) = 2001/1002001` erratum certificate.

All statements are exact rational algebra. They do not formalize the analytic
estimates of the construction; actual 4D SU(2) Wilson existence, mass gap,
`E`, `(I1)`, `(I2)` and the Remark 4.7 source reading remain `OPEN`.
-/

namespace YM.W51C13

/-! ## Basic rational helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_sq_pos {x : Rat} (hx : 0 < x) : 0 < x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  exact Rat.mul_pos hx hx

theorem rat_one_pos : (0 : Rat) < 1 := by grind

theorem rat_one_le_two : (1 : Rat) ≤ 2 := by grind

theorem rat_two_pos : (0 : Rat) < 2 := by grind

theorem rat_pow_pos (q : Rat) (hq : 0 < q) (n : Nat) : 0 < q ^ n := by
  induction n with
  | zero => simpa using rat_one_pos
  | succ k ih =>
      rw [Rat.pow_succ]
      exact Rat.mul_pos ih hq

theorem rat_pow_one_le (q : Rat) (hq : 1 ≤ q) (n : Nat) : 1 ≤ q ^ n := by
  induction n with
  | zero => simp
  | succ k ih =>
      rw [Rat.pow_succ]
      have hq0 : 0 ≤ q := Rat.le_trans (Rat.le_of_lt rat_one_pos) hq
      have h1 : q ≤ q ^ k * q := by
        have hm := Rat.mul_le_mul_of_nonneg_right ih hq0
        rwa [Rat.one_mul] at hm
      exact Rat.le_trans hq h1

theorem rat_pow_two_add (g : Rat) (m : Nat) : g ^ (m + 2) = g ^ 2 * g ^ m := by
  induction m with
  | zero => rw [Nat.zero_add, Rat.pow_zero, Rat.mul_one]
  | succ k ih =>
      rw [Nat.succ_add, Rat.pow_succ, ih, Rat.mul_assoc, ← Rat.pow_succ]

theorem rat_inv_le_of_one_le_mul {a b : Rat} (ha : 0 < a) (h : 1 ≤ b * a) :
    a⁻¹ ≤ b := by
  have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr ha))
  have h1 : 1 * a⁻¹ = a⁻¹ := Rat.one_mul _
  have h2 : (b * a) * a⁻¹ = b := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt ha), Rat.mul_one]
  rwa [h1, h2] at hm

theorem rat_mul_div_cancel (z d : Rat) (hd : d ≠ 0) : d * (z / d) = z := by
  rw [Rat.div_def]
  have e : d * (z * d⁻¹) = z * (d * d⁻¹) := by grind
  rw [e, Rat.mul_inv_cancel d hd, Rat.mul_one]

theorem rat_lt_div_iff {a b c : Rat} (hc : 0 < c) : a < b / c ↔ a * c < b :=
  Rat.lt_div_iff hc

theorem rat_div_lt_iff {a b c : Rat} (hc : 0 < c) : a / c < b ↔ a < b * c :=
  Rat.div_lt_iff hc

theorem rat_abs_le_iff_bounds {x c : Rat} : x.abs ≤ c ↔ x ≤ c ∧ -c ≤ x := by
  unfold Rat.abs
  split
  · rename_i h
    constructor
    · intro hx
      exact ⟨hx, by grind⟩
    · intro hb
      exact hb.1
  · rename_i h
    have hx0 : x ≤ 0 := Rat.le_of_lt (Rat.not_le.mp h)
    constructor
    · intro hm
      exact ⟨by grind, by grind⟩
    · intro hb
      grind

/-! ## Part 1: beta_B comparison constants R1, R2 and the sharp band criterion -/

/-- `R1 b = b(2+b) = (1+b)^2 - 1`: first comparison allowance. -/
def R1 (b : Rat) : Rat := b * (2 + b)

/-- `R2 b = 1 - (1+b)^{-2} = R1 b / (1+b)^2`: second allowance. -/
def R2 (b : Rat) : Rat := 1 - (1 + b)⁻¹ * (1 + b)⁻¹

/-- `D' = (3/2) A_L + 2E`: upper band coefficient. -/
def Dp (A E : Rat) : Rat := 3 * A / 2 + 2 * E

theorem R1_eq_sq (b : Rat) : R1 b = (1 + b) ^ 2 - 1 := by
  unfold R1
  have h : (1 + b) ^ 2 = (1 + b) * (1 + b) := by rw [Rat.pow_succ]; simp
  rw [h]
  grind

theorem R1_pos {b : Rat} (hb : 0 < b) : 0 < R1 b := by
  unfold R1
  have h2 : 0 < 2 + b := by grind
  exact Rat.mul_pos hb h2

theorem R1_nonneg {b : Rat} (hb : 0 ≤ b) : 0 ≤ R1 b := by
  unfold R1
  have h2 : 0 ≤ 2 + b := by grind
  exact Rat.mul_nonneg hb h2

theorem R1_eq_zero {b : Rat} (hb : 0 ≤ b) (h : R1 b = 0) : b = 0 := by
  unfold R1 at h
  have h2 : 0 < 2 + b := by grind
  rcases Rat.mul_eq_zero.mp h with hb0 | h20
  · exact hb0
  · grind

theorem beta_pos_of_R1_pos {b : Rat} (hb : 0 ≤ b) (h : 0 < R1 b) : 0 < b := by
  rcases Rat.le_iff_lt_or_eq.mp hb with hlt | heq
  · exact hlt
  · exfalso
    have hb0 : b = 0 := heq.symm
    rw [hb0] at h
    unfold R1 at h
    simp at h

/-- `0 ≤ b` together with `D' γ^2 ≤ R1 b` (`D' > 0`, `γ > 0`) forces `0 < b`. -/
theorem beta_pos_of_condition {D' γ b : Rat} (hD : 0 < D') (hγ : 0 < γ)
    (hb : 0 ≤ b) (h : D' * γ ^ 2 ≤ R1 b) : 0 < b := by
  apply beta_pos_of_R1_pos hb
  have hpos : 0 < D' * γ ^ 2 := Rat.mul_pos hD (rat_sq_pos hγ)
  exact Rat.lt_of_le_of_ne (Rat.le_trans (Rat.le_of_lt hpos) h) (by
    intro h0
    have hR : R1 b = 0 := h0.symm
    rw [hR] at h
    have hp : (0 : Rat) < 0 := by grind
    exact Rat.lt_irrefl hp)

theorem R2_eq_div {b : Rat} (h1 : 1 + b ≠ 0) : R2 b = R1 b / (1 + b) ^ 2 := by
  unfold R2 R1
  have hsq : (1 + b) ^ 2 = (1 + b) * (1 + b) := by rw [Rat.pow_succ]; simp
  rw [hsq]
  simp only [Rat.div_def]
  grind

theorem R2_pos {b : Rat} (hb : 0 < b) : 0 < R2 b := by
  have h1 : 1 + b ≠ 0 := by grind
  rw [R2_eq_div h1]
  have hsqpos : 0 < (1 + b) ^ 2 := rat_sq_pos (by grind : 0 < 1 + b)
  exact Rat.mul_pos (R1_pos hb) (Rat.inv_pos.mpr hsqpos)

theorem R2_nonneg {b : Rat} (hb : 0 ≤ b) : 0 ≤ R2 b := by
  have h1 : 1 + b ≠ 0 := by grind
  rw [R2_eq_div h1]
  have hsqpos : 0 < (1 + b) ^ 2 := rat_sq_pos (by grind : 0 < 1 + b)
  exact Rat.mul_nonneg (R1_nonneg hb) (Rat.le_of_lt (Rat.inv_pos.mpr hsqpos))

/-- First comparison chain `g_m ≤ (1+b) g_n`: for `t ≥ 1`,
`1 + x t ≤ (1+x) t ≤ (1+b)^2 t` when `x = D'γ^2 ≤ R1 b`. -/
theorem comparison_first {D' γ b t : Rat}
    (ht : 1 ≤ t) (h : D' * γ ^ 2 ≤ R1 b) :
    1 + (D' * γ ^ 2) * t ≤ (1 + b) ^ 2 * t := by
  have h1 : 1 + (D' * γ ^ 2) * t ≤ (1 + D' * γ ^ 2) * t := by
    rw [Rat.le_iff_sub_nonneg]
    have e : (1 + D' * γ ^ 2) * t - (1 + (D' * γ ^ 2) * t) = t - 1 := by grind
    rw [e]
    grind
  have hx : 1 + D' * γ ^ 2 ≤ (1 + b) ^ 2 := by
    rw [R1_eq_sq] at h
    grind
  have ht0 : 0 ≤ t := Rat.le_trans (Rat.le_of_lt rat_one_pos) ht
  have h2 := Rat.mul_le_mul_of_nonneg_right hx ht0
  exact Rat.le_trans h1 h2

/-- Second comparison chain `g_n ≤ (1+b) g_m`: `2Eγ^2 ≤ R2 b` gives
positivity of `1 - 2Eγ^2` and `(1 - 2Eγ^2)^{-1} ≤ (1+b)^2`. -/
theorem comparison_second {E γ b : Rat} (hE : 0 < E) (hγ : 0 < γ) (hb : 0 < b)
    (h : 2 * E * γ ^ 2 ≤ R2 b) :
    (0 < 1 - 2 * E * γ ^ 2) ∧ ((1 - 2 * E * γ ^ 2)⁻¹ ≤ (1 + b) ^ 2) := by
  have hEγ : 0 < E * γ ^ 2 := Rat.mul_pos hE (rat_sq_pos hγ)
  have h1b : 0 < 1 + b := by grind
  have h1bne : 1 + b ≠ 0 := Rat.ne_of_gt h1b
  have hinv : 0 < (1 + b)⁻¹ * (1 + b)⁻¹ :=
    Rat.mul_pos (Rat.inv_pos.mpr h1b) (Rat.inv_pos.mpr h1b)
  have hlow : (1 + b)⁻¹ * (1 + b)⁻¹ ≤ 1 - 2 * E * γ ^ 2 := by
    unfold R2 at h
    grind
  have hpos : 0 < 1 - 2 * E * γ ^ 2 := by grind
  have hsqpos : 0 < (1 + b) ^ 2 := rat_sq_pos h1b
  have hmul : (1 + b) ^ 2 * ((1 + b)⁻¹ * (1 + b)⁻¹) = 1 := by
    have hsq : (1 + b) ^ 2 = (1 + b) * (1 + b) := by rw [Rat.pow_succ]; simp
    rw [hsq]
    have h1 : (1 + b) * (1 + b)⁻¹ = 1 := Rat.mul_inv_cancel (1 + b) h1bne
    calc (1 + b) * (1 + b) * ((1 + b)⁻¹ * (1 + b)⁻¹)
        = ((1 + b) * (1 + b)⁻¹) * ((1 + b) * (1 + b)⁻¹) := by grind
      _ = 1 := by rw [h1]; simp
  have hle : (1 + b) ^ 2 * ((1 + b)⁻¹ * (1 + b)⁻¹) ≤
      (1 + b) ^ 2 * (1 - 2 * E * γ ^ 2) :=
    Rat.mul_le_mul_of_nonneg_left hlow (Rat.le_of_lt hsqpos)
  have hone : 1 ≤ (1 + b) ^ 2 * (1 - 2 * E * γ ^ 2) := by
    calc (1 : Rat) = (1 + b) ^ 2 * ((1 + b)⁻¹ * (1 + b)⁻¹) := hmul.symm
      _ ≤ (1 + b) ^ 2 * (1 - 2 * E * γ ^ 2) := hle
  exact And.intro hpos (rat_inv_le_of_one_le_mul hpos hone)

theorem power_sum_identity (g C : Rat) (κ : Nat) (hκ : 2 ≤ κ) :
    g ^ κ + C * g ^ (κ - 2) = (g ^ 2 + C) * g ^ (κ - 2) := by
  have hk : κ = (κ - 2) + 2 := by omega
  rw [hk, rat_pow_two_add]
  grind

/-- **Sharp necessity of `D'γ^2 ≤ R1 β` on the band class** (corrected direction).
The one-step history `u_1 = γ^{-2}`, `u_0 = γ^{-2} + D'` satisfies the band
inequalities `A/2 - 2E ≤ u_0 - u_1 ≤ 3A/2 + 2E = D'` and violates the second
comparison `g_1 ≤ (1+β) g_0`:
`g_1^2 / g_0^2 = u_0/u_1 = 1 + D'γ^2 > (1+β)^2`. -/
theorem sharp_necessity_Dp
    (A E γ β : Rat) (hA : 0 < A) (hE : 0 ≤ E) (hγ : 0 < γ) (_hβ : 0 < β)
    (hfail : R1 β < Dp A E * γ ^ 2) :
    let u1 : Rat := (γ ^ 2)⁻¹
    let u0 : Rat := u1 + Dp A E
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
      (1 + β) ^ 2 < u0 / u1 := by
  intro u1 u0
  have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
  have hu1pos : 0 < u1 := Rat.inv_pos.mpr hγ2
  have hu1γ : u1 * γ ^ 2 = 1 := Rat.inv_mul_cancel (γ ^ 2) (Rat.ne_of_gt hγ2)
  have hu : u0 - u1 = Dp A E := by unfold u0; grind
  constructor
  · constructor
    · rw [hu]; unfold Dp; grind
    · rw [hu]; unfold Dp; grind
  · have hratio : u0 / u1 = 1 + Dp A E * γ ^ 2 := by
      unfold u0
      rw [Rat.div_def]
      have hinv : u1⁻¹ = γ ^ 2 := by
        unfold u1
        exact Rat.inv_inv (γ ^ 2)
      rw [Rat.add_mul, hinv, hu1γ]
    rw [hratio]
    have hsq : (1 + β) ^ 2 = R1 β + 1 := by
      unfold R1
      have hp : (1 + β) ^ 2 = (1 + β) * (1 + β) := by rw [Rat.pow_succ]; simp
      rw [hp]; grind
    rw [hsq]
    grind

/-- **Sharp necessity of the lower threshold** `ρ = 2E - A_L/2 > 0` with
`ρ γ^2 > R2 β`: the one-step history `u_1 = γ^{-2}`, `u_0 = u_1 - ρ` satisfies
the band (with equality `u_0-u_1 = A/2 - 2E = -ρ`) and violates the first
comparison `g_0 ≤ (1+β) g_1`: `g_0^2/g_1^2 = u_1/u_0 = 1/(1-ργ^2) > (1+β)^2`. -/
theorem sharp_necessity_rho
    (A E γ β : Rat) (hA : 0 < A) (_hE : 0 ≤ E) (hγ : 0 < γ) (hβ : 0 < β)
    (hsmall : 4 * E * γ ^ 2 ≤ 1)
    (hrho : 0 < 2 * E - A / 2)
    (hfail : R2 β < (2 * E - A / 2) * γ ^ 2) :
    let rho : Rat := 2 * E - A / 2
    let u1 : Rat := (γ ^ 2)⁻¹
    let u0 : Rat := u1 - rho
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
      (1 + β) ^ 2 < u1 / u0 := by
  intro rho u1 u0
  have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
  have hu1pos : 0 < u1 := Rat.inv_pos.mpr hγ2
  have hu1γ : u1 * γ ^ 2 = 1 := Rat.inv_mul_cancel (γ ^ 2) (Rat.ne_of_gt hγ2)
  have h1bpos : 0 < 1 + β := by grind
  have h1bne : 1 + β ≠ 0 := Rat.ne_of_gt h1bpos
  have hinvpos : 0 < (1 + β)⁻¹ * (1 + β)⁻¹ :=
    Rat.mul_pos (Rat.inv_pos.mpr h1bpos) (Rat.inv_pos.mpr h1bpos)
  have hR2lt1 : R2 β < 1 := by
    unfold R2
    grind
  have hργ_lt1 : rho * γ ^ 2 < 1 := by
    have h2Eγ : 2 * E * γ ^ 2 ≤ 1 / 2 := by grind
    have hrho_le : rho ≤ 2 * E := by unfold rho; grind
    have hle : rho * γ ^ 2 ≤ (2 * E) * γ ^ 2 :=
      Rat.mul_le_mul_of_nonneg_right hrho_le (Rat.le_of_lt hγ2)
    grind
  have hργ_nonneg : 0 ≤ rho * γ ^ 2 := by
    have : 0 ≤ rho := Rat.le_of_lt (by unfold rho; exact hrho)
    exact Rat.mul_nonneg this (Rat.le_of_lt hγ2)
  have hu1_pos' : 0 < rho := by unfold rho; exact hrho
  have hrho_lt_u1 : rho < u1 := by
    have h : (rho * γ ^ 2) * u1 < 1 * u1 :=
      Rat.mul_lt_mul_of_pos_right hργ_lt1 hu1pos
    have e : (rho * γ ^ 2) * u1 = rho := by
      rw [Rat.mul_assoc, Rat.mul_comm (γ ^ 2) u1, hu1γ, Rat.mul_one]
    rw [e, Rat.one_mul] at h
    exact h
  have hu0pos : 0 < u0 := by unfold u0; grind
  -- key inequality: R1 β * u1 < (1+β)^2 * rho
  have hR1_eq : R1 β = (1 + β) ^ 2 * R2 β := by
    have hsq : (1 + β) ^ 2 = (1 + β) * (1 + β) := by rw [Rat.pow_succ]; simp
    have hmul : (1 + β) * (1 + β)⁻¹ = 1 := Rat.mul_inv_cancel (1 + β) h1bne
    unfold R1 R2
    rw [hsq]
    grind
  -- hfail multiplied by (1+β)^2 * u1
  have hstep1 : (1 + β) ^ 2 * R2 β < (1 + β) ^ 2 * (rho * γ ^ 2) :=
    Rat.mul_lt_mul_of_pos_left hfail (rat_sq_pos h1bpos)
  have hstep2 : (1 + β) ^ 2 * (rho * γ ^ 2) * u1 = (1 + β) ^ 2 * rho := by
    have e : (rho * γ ^ 2) * u1 = rho := by
      rw [Rat.mul_assoc, Rat.mul_comm (γ ^ 2) u1, hu1γ, Rat.mul_one]
    rw [Rat.mul_assoc, e]
  have hstep1u : (1 + β) ^ 2 * R2 β * u1 < (1 + β) ^ 2 * rho := by
    have hm := Rat.mul_lt_mul_of_pos_right hstep1 hu1pos
    rwa [hstep2] at hm
  have hR1u : R1 β * u1 < (1 + β) ^ 2 * rho := by
    rw [hR1_eq]
    exact hstep1u
  have hsq_eq : (1 + β) ^ 2 = R1 β + 1 := by
    unfold R1
    have hp : (1 + β) ^ 2 = (1 + β) * (1 + β) := by rw [Rat.pow_succ]; simp
    rw [hp]; grind
  have hsq_u0 : (1 + β) ^ 2 * u0 < u1 := by
    have hexp : (1 + β) ^ 2 * u0 = (1 + β) ^ 2 * u1 - (1 + β) ^ 2 * rho := by
      unfold u0; grind
    have hsq1 : (1 + β) ^ 2 * u1 = R1 β * u1 + u1 := by rw [hsq_eq]; grind
    rw [hexp, hsq1]
    grind
  have hratio_u0 : (1 + β) ^ 2 < u1 / u0 := by
    rw [Rat.lt_div_iff hu0pos]
    exact hsq_u0
  constructor
  · constructor
    · have e : u0 - u1 = -rho := by unfold u0; grind
      rw [e]; unfold rho; grind
    · have e : u0 - u1 = -rho := by unfold u0; grind
      rw [e]; unfold rho; grind
  · exact hratio_u0

/-! ## Part 2: step-invariance closure algebra (C13-L2) -/

/-- Archimedean property for `Rat` (constructive `floor` witness). -/
theorem archimedean_rat (d E : Rat) (hd : 0 < d) (hE : 0 ≤ E) :
    ∃ n : Nat, 1 ≤ n ∧ E < (n : Rat) * d := by
  let x : Rat := E / d
  have hx0 : 0 ≤ x := Rat.mul_nonneg hE (Rat.le_of_lt (Rat.inv_pos.mpr hd))
  have hfl : (0 : Int) ≤ x.floor := (Rat.le_floor_iff).mpr (by simpa using hx0)
  let z : Int := x.floor + 1
  have hzpos : (0 : Int) < z := by omega
  let n : Nat := z.toNat
  have hnz : (n : Int) = z := Int.toNat_of_nonneg (Int.le_of_lt hzpos)
  have hn1 : 1 ≤ n := by
    have h1 : (1 : Int) ≤ (n : Int) := by rw [hnz]; omega
    exact Int.ofNat_le.mp h1
  have hnrat : (n : Rat) = (z : Rat) := by
    rw [← Rat.intCast_natCast, hnz]
  have hxlt : x < (n : Rat) := by
    rw [hnrat]
    exact Rat.lt_floor_add_one x
  have hxd : x * d = E := by
    unfold x
    exact Rat.div_mul_cancel (Rat.ne_of_gt hd)
  refine ⟨n, hn1, ?_⟩
  have h := Rat.mul_lt_mul_of_pos_right hxlt hd
  rwa [hxd] at h

/-- **Step-invariance pinning** (report-293 item 2, exact algebra): if every
increment equals the same `b`, so `B_n = n b`, and the cumulative one-loop bound
`|B_n - n A| ≤ E` holds for all `n ≥ 1`, then `b = A`. -/
theorem constant_increment_pins (b A E : Rat) (hE : 0 ≤ E)
    (h : ∀ n : Nat, 1 ≤ n → (n : Rat) * b - (n : Rat) * A ≤ E ∧
      (n : Rat) * A - (n : Rat) * b ≤ E) : b = A := by
  have hzero : b - A = 0 := by
    rcases Rat.nonneg_total (b - A) with hle | hneg
    · rcases Rat.le_iff_lt_or_eq.mp hle with hlt | heq
      · exfalso
        have habs : (b - A).abs = b - A := Rat.abs_of_nonneg hle
        have hdpos : 0 < (b - A).abs := by rw [habs]; exact hlt
        obtain ⟨n, hn1, hgt⟩ := archimedean_rat (b - A).abs E hdpos hE
        rw [habs] at hgt
        have hb := (h n hn1).1
        have e : (n : Rat) * b - (n : Rat) * A = (n : Rat) * (b - A) := by grind
        rw [e] at hb
        grind
      · exact heq.symm
    · have hle0 : b - A ≤ 0 := by grind
      rcases Rat.le_iff_lt_or_eq.mp hle0 with hlt | heq
      · exfalso
        have habs : (b - A).abs = -(b - A) := Rat.abs_of_nonpos (Rat.le_of_lt hlt)
        have hdpos : 0 < (b - A).abs :=
          Rat.abs_pos_iff.mpr (Rat.ne_of_lt hlt)
        obtain ⟨n, hn1, hgt⟩ := archimedean_rat (b - A).abs E hdpos hE
        rw [habs] at hgt
        have hb := (h n hn1).2
        have e : (n : Rat) * A - (n : Rat) * b = (n : Rat) * (-(b - A)) := by grind
        rw [e] at hb
        grind
      · exact heq
  grind

/-- Per-step increment interval from `|𝔅_{j+1} - A_L| ≤ A_L/2`. -/
theorem increment_bounds {A b : Rat} (h : (b - A).abs ≤ A / 2) :
    A / 2 ≤ b ∧ b ≤ 3 * A / 2 := by
  have hb := (rat_abs_le_iff_bounds).mp h
  constructor <;> grind

/-- **All-window bound by induction** (report-293 item 3): if every increment
`u_j - u_{j+1}` lies in `[A/2, 3A/2]`, then for every `m, k`,
`A/2 · m ≤ u_k - u_{k+m} ≤ 3A/2 · m`. -/
theorem window_bounds_of_increments (u : Nat → Rat) (A : Rat)
    (hstep : ∀ j : Nat, A / 2 ≤ u j - u (j + 1) ∧ u j - u (j + 1) ≤ 3 * A / 2) :
    ∀ m k : Nat, A / 2 * (m : Rat) ≤ u k - u (k + m) ∧
      u k - u (k + m) ≤ 3 * A / 2 * (m : Rat) := by
  intro m
  induction m with
  | zero =>
      intro k
      simp
      constructor <;> grind
  | succ m ih =>
      intro k
      have h1 := ih k
      have h2 := hstep (k + m)
      have hidx : k + (m + 1) = (k + m) + 1 := by omega
      have hcast : ((m + 1 : Nat) : Rat) = (m : Rat) + 1 := by simp
      have e : u k - u ((k + m) + 1) =
          (u k - u (k + m)) + (u (k + m) - u ((k + m) + 1)) := by grind
      rw [hidx, hcast, e]
      constructor
      · calc A / 2 * ((m : Rat) + 1) = A / 2 * (m : Rat) + A / 2 := by grind
          _ ≤ (u k - u (k + m)) + (u (k + m) - u ((k + m) + 1)) := by grind
      · calc (u k - u (k + m)) + (u (k + m) - u ((k + m) + 1))
            ≤ 3 * A / 2 * (m : Rat) + 3 * A / 2 := by grind
          _ = 3 * A / 2 * ((m : Rat) + 1) := by grind

/-- Coupling window bounds `h + A/2 N ≤ u_0 ≤ h + 3A/2 N` when `u_N = h`. -/
theorem coupling_window_bounds (u : Nat → Rat) (A h : Rat) (N : Nat)
    (hstep : ∀ j : Nat, A / 2 ≤ u j - u (j + 1) ∧ u j - u (j + 1) ≤ 3 * A / 2)
    (huN : u N = h) :
    h + A / 2 * (N : Rat) ≤ u 0 ∧ u 0 ≤ h + 3 * A / 2 * (N : Rat) := by
  have hw := window_bounds_of_increments u A hstep N 0
  rw [Nat.zero_add, huN] at hw
  constructor <;> grind

/-- The sharp-band negative last increment `-3/2` (`A_L = E = 1`) passes the old
band but is excluded by the new per-step bound `|𝔅 - A_L| ≤ A_L/2`. -/
theorem negative_witness_excluded :
    let A : Rat := 1
    let E : Rat := 1
    let inc : Rat := -3 / 2
    (A / 2 - 2 * E ≤ inc ∧ inc ≤ 3 * A / 2 + 2 * E) ∧
      ¬ ((inc - A).abs ≤ A / 2) := by
  intro A E inc
  constructor
  · simp only [A, E, inc, Rat.div_def]
    grind
  · intro h
    have hb := (rat_abs_le_iff_bounds).mp h
    simp only [A, inc, Rat.div_def] at hb
    grind

/-! ## Part 3: report refutation witness `(31, 51/2, 29)` -/

/-- The report-299/report-290 witness refuting the claimed uniform `g_*^2 = 1/h_1`
sharpening: with `A_L = 1, E = 2, β = 1/10, γ = 1/5, h_1 = 29`, the history
`u = (31, 51/2, 29)` is admissible, satisfies `D'/h_1 = 11/58 ≤ R1(1/10) = 21/100`,
yet violates the first comparison with `u_0/u_1 = 62/51 > 121/100 = (1+β)^2`. -/
theorem W2_refutation :
    let A : Rat := 1
    let E : Rat := 2
    let β : Rat := 1 / 10
    let γ : Rat := 1 / 5
    let D : Rat := Dp A E
    let u0 : Rat := 31
    let u1 : Rat := 51 / 2
    let u2 : Rat := 29
    D / u2 ≤ R1 β ∧
    (γ ^ 2)⁻¹ = 25 ∧
    (25 ≤ u0 ∧ 25 ≤ u1 ∧ 25 ≤ u2) ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 - 2 * E ≤ u1 - u2 ∧ u1 - u2 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 * 2 - 2 * E ≤ u0 - u2 ∧ u0 - u2 ≤ 3 * A / 2 * 2 + 2 * E) ∧
    (1 + β) ^ 2 < u0 / u1 := by
  intro A E β γ D u0 u1 u2
  simp only [A, E, β, γ, D, u0, u1, u2, Dp, R1, Rat.div_def, Rat.pow_succ]
  grind

/-! ## Part 4: E± extensive-bound defect interval and endpoint attainment -/

/-- From the two-sided extensive bound `-E_- |T| ≤ log Z(T) ≤ E_+ |T|` at `S`
and `2S` (`|T| = S^4`), the finite-size defect
`D_N(S) = 16 log Z(S) - log Z(2S)` lies in the exact interval
`[-16(E_+ + E_-) S^4, 16(E_+ + E_-) S^4]`. -/
theorem Epm_defect_interval (Ep Em S lS l2S : Rat)
    (hlS_lo : -Em * S ^ 4 ≤ lS) (hlS_hi : lS ≤ Ep * S ^ 4)
    (hl2S_lo : -Em * (2 * S) ^ 4 ≤ l2S) (hl2S_hi : l2S ≤ Ep * (2 * S) ^ 4) :
    -16 * (Ep + Em) * S ^ 4 ≤ 16 * lS - l2S ∧
      16 * lS - l2S ≤ 16 * (Ep + Em) * S ^ 4 := by
  have h24 : (2 * S) ^ 4 = 16 * S ^ 4 := by
    simp only [Rat.pow_succ]
    grind
  rw [h24] at hl2S_lo hl2S_hi
  constructor <;> grind

/-- Both endpoints of the interval are attained; at `S = 2, E_+ = E_- = 1` the
endpoints are `±512` and `512 / (2/137) = 35072`. -/
theorem Epm_endpoints_attained :
    let S : Rat := 2
    let lS_up : Rat := 1 * S ^ 4
    let l2S_up : Rat := -1 * (2 * S) ^ 4
    let lS_lo : Rat := -1 * S ^ 4
    let l2S_lo : Rat := 1 * (2 * S) ^ 4
    16 * lS_up - l2S_up = 512 ∧ 16 * lS_lo - l2S_lo = -512 ∧
      (512 : Rat) / (2 / 137) = 35072 := by
  intro S lS_up l2S_up lS_lo l2S_lo
  simp only [S, lS_up, l2S_up, lS_lo, l2S_lo, Rat.div_def, Rat.pow_succ]
  grind

/-! ## Part 5: sharpened dyadic-gap constants and inherited R2 erratum -/

def Cnew : Rat := 426149 / 6250
def qnew : Rat := 426149 / 428125

/-- Exact report-298/report-303 dyadic-gap rational certificate. The remaining
transcendental step `-log q_new > 1 - q_new` is certified with rational log
bounds in `certify.py`. -/
theorem dyadic_constants :
    Cnew = 426149 / 6250 ∧ qnew = 2 * Cnew / 137 ∧
    Cnew < 1708 / 25 ∧ qnew < 1 ∧ 0 < qnew ∧
    1 - qnew = 1976 / 428125 ∧
    (23 : Rat) / 5000 < 1 - qnew ∧
    (9 : Rat) / 3416 < (23 : Rat) / 5000 := by
  unfold Cnew qnew
  simp only [Rat.div_def]
  grind

/-- Corrected inherited table entry: `R2(1/1000) = 2001/1002001`, not
`2001000/1002001` (which exceeds 1). -/
theorem R2_1000_correct :
    R1 (1 / 1000) = 2001 / 1000000 ∧ R2 (1 / 1000) = 2001 / 1002001 ∧
      R2 (1 / 1000) ≠ 2001000 / 1002001 := by
  unfold R1 R2
  simp only [Rat.div_def]
  grind

end YM.W51C13
