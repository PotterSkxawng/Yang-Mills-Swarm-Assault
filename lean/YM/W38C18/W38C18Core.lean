import Init

/-!
# W38C18Core

Self-contained Lean 4 core (`Init` only, no Mathlib) for the rational/finite core
of the Balaban (B4) coupling locks and adjacent scope obstructions studied in
Campaign C18 (UV-OS transfer, constructive continuum, Balaban/Smith print locks).

Contents:
* `R1 b = b(2+b) = (1+b)^2 - 1`, `R2 b = 1 - (1+b)^{-2} = R1 b/(1+b)^2`;
  positivity, zero set, and the forced-positivity lemma: if `D' > 0`, `γ > 0`,
  `0 ≤ b` and `D' γ^2 ≤ R1 b`, then `0 < b` (so downstream `0 ≤ β_B`
  hypotheses together with (4.28) are logically harmless).
* The two exact comparison steps used in the proof of Proposition 4.30
  (`s03:prop:uv`): `1 + x t ≤ (1+x)t ≤ (1+b)^2 t` for `t ≥ 1`, and
  `(1 - 2Eγ^2)^{-1} ≤ (1+b)^2` from `2Eγ^2 ≤ R2 b`.
* The power-sum identity `g^κ + C g^{κ-2} = (g^2 + C) g^{κ-2}` (`κ ≥ 2`).
* The exact inherited rational witness (C18 trajectory lock), checked in Lean:
  `A_L = 3/2, c_G = 1/2, E = 1/100, D' = 227/100, β_B = 1/7, κ = 8, θ_B = 1,
  C_1 = 10^{-14}, γ = 10^{-5}`, with `R1 = 15/49`, `R2 = 15/64`, `C_κ = 32/9`.
  The logarithmic condition `C_1 γ^2 (1 + log(1/γ))^20 ≤ A_L/2` is certified here
  in the exact rational envelope `1 + log(1/γ) ≤ 15`, i.e.
  `C_1 γ^2 15^20 ≤ A_L/2`; the analytic bound `e^14 > 10^5` is certified with
  rational partial sums in `certify.py`.
* `no_uniform_gamma`: if the one-loop argument `A_n` is unbounded (as
  `A_L = c_G log L` is), then for every fixed `γ > 0` and `β > 0` some scale
  violates `D'(n) γ^2 ≤ R1 β`; this is the exact quantifier/order lock L4.
* `two_sided_bound_allows_big_ratio`: a finite rational certificate that
  pointwise state-independent `O(N)` two-sided bounds (`(0.1)`-shape with
  `E_± = log 2`) allow partition-function ratios growing like `2^N`; hence
  extensive (0.1) bounds alone cannot imply a volume-uniform finite-size
  defect bound such as `D_N ≤ 2/137`.
-/

namespace YM.W38C18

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

theorem rat_div_lt_iff {a b c : Rat} (hc : 0 < c) : a / c < b ↔ a < b * c := by
  constructor
  · intro h
    have hm := Rat.mul_lt_mul_of_pos_right h hc
    have h2 : (a / c) * c = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at hm
  · intro h
    have hm := Rat.mul_lt_mul_of_pos_right h (Rat.inv_pos.mpr hc)
    have h2 : (b * c) * c⁻¹ = b := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : a * c⁻¹ = a / c := rfl
    rwa [h2, h3] at hm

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

/-! ## Part 1: the beta_B comparison constants -/

/-- `R1 b = b(2+b) = (1+b)^2 - 1`: `(2.6)` first comparison allowance. -/
def R1 (b : Rat) : Rat := b * (2 + b)

/-- `R2 b = 1 - (1+b)^{-2} = R1 b / (1+b)^2`: `(2.6)` second allowance. -/
def R2 (b : Rat) : Rat := 1 - (1 + b)⁻¹ * (1 + b)⁻¹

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

/-- **Forced positivity**: `0 ≤ b` together with the first (4.28) inequality
`D' γ^2 ≤ R1 b` (`D' > 0`, `γ > 0`) forces `0 < b`. -/
theorem beta_pos_of_R1_pos {b : Rat} (hb : 0 ≤ b) (h : 0 < R1 b) : 0 < b := by
  rcases Rat.le_iff_lt_or_eq.mp hb with hlt | heq
  · exact hlt
  · exfalso
    have hb0 : b = 0 := heq.symm
    rw [hb0] at h
    unfold R1 at h
    simp at h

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

/-- First comparison chain of Proposition `s03:prop:uv`:
for `t ≥ 1`, `1 + x t ≤ (1+x) t ≤ (1+b)^2 t` when `x = D'γ^2 ≤ R1 b`. -/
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

/-- Second comparison chain of Proposition `s03:prop:uv`: `2Eγ^2 ≤ R2 b` gives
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

/-- Power-sum telescoping identity: `g^κ + C g^{κ-2} = (g^2 + C) g^{κ-2}`
for every `κ ≥ 2` (used in `s03:prop:uv`). -/
theorem power_sum_identity (g C : Rat) (κ : Nat) (hκ : 2 ≤ κ) :
    g ^ κ + C * g ^ (κ - 2) = (g ^ 2 + C) * g ^ (κ - 2) := by
  have hk : κ = (κ - 2) + 2 := by omega
  rw [hk, rat_pow_two_add]
  grind

/-! ## Part 2: exact rational witness (C18 trajectory lock) -/

def AL : Rat := 3 / 2
def cG : Rat := 1 / 2
def Ew : Rat := 1 / 100
def Dp : Rat := 3 / 2 * AL + 2 * Ew
def bW : Rat := 1 / 7
def gW : Rat := 1 / 100000
def Cw : Rat := 32 / 9
def C1w : Rat := 1 / 100000000000000

theorem Dp_wit : Dp = 227 / 100 := by
  unfold Dp AL Ew
  simp only [Rat.div_def]
  grind

theorem bW_pos : 0 < bW := by
  unfold bW
  simp only [Rat.div_def]
  grind

theorem gW_pos : 0 < gW := by
  unfold gW
  simp only [Rat.div_def]
  grind

theorem Dp_pos : 0 < Dp := by
  rw [Dp_wit]
  grind

theorem R1_wit : R1 bW = 15 / 49 := by
  unfold R1 bW
  simp only [Rat.div_def]
  grind

theorem R2_wit : R2 bW = 15 / 64 := by
  rw [R2_eq_div (by unfold bW; simp only [Rat.div_def]; grind)]
  unfold R1 bW
  simp only [Rat.div_def, Rat.pow_succ]
  grind

theorem witness_first : Dp * gW ^ 2 ≤ R1 bW := by
  rw [Dp_wit, R1_wit]
  unfold gW
  simp only [Rat.div_def, Rat.pow_succ]
  grind

theorem witness_second : 2 * Ew * gW ^ 2 ≤ R2 bW := by
  rw [R2_wit]
  unfold Ew gW
  simp only [Rat.div_def, Rat.pow_succ]
  grind

theorem witness_theta : (gW ^ 2 + Cw) * gW ^ 4 ≤ 1 := by
  unfold gW Cw
  simp only [Rat.div_def, Rat.pow_succ]
  grind

theorem witness_log_envelope : C1w * gW ^ 2 * (15 ^ 20) ≤ AL / 2 := by
  unfold C1w gW AL
  simp only [Rat.div_def, Rat.pow_succ]
  grind

/-- The exact rational witness certificate: every hypothesis of (4.28) and the
exact numerical values at `β_B = 1/7, γ = 10^{-5}` hold. -/
theorem witness_certificate :
    Dp = 227 / 100 ∧ R1 bW = 15 / 49 ∧ R2 bW = 15 / 64 ∧
    Dp * gW ^ 2 ≤ R1 bW ∧ 2 * Ew * gW ^ 2 ≤ R2 bW ∧
    (gW ^ 2 + Cw) * gW ^ 4 ≤ 1 ∧ C1w * gW ^ 2 * (15 ^ 20) ≤ AL / 2 :=
  ⟨Dp_wit, R1_wit, R2_wit, witness_first, witness_second, witness_theta,
    witness_log_envelope⟩

/-- Instantiated first comparison for the witness (`t ≥ 1`). -/
theorem witness_comparison_first {t : Rat} (ht : 1 ≤ t) :
    1 + (Dp * gW ^ 2) * t ≤ (1 + bW) ^ 2 * t :=
  comparison_first ht witness_first

/-- Instantiated second comparison for the witness. -/
theorem witness_comparison_second :
    (0 < 1 - 2 * Ew * gW ^ 2) ∧ ((1 - 2 * Ew * gW ^ 2)⁻¹ ≤ (1 + bW) ^ 2) :=
  comparison_second (by unfold Ew; simp only [Rat.div_def]; grind) gW_pos bW_pos
    witness_second

/-! ## Part 3: quantifier/order lock L4 (no all-scale uniform γ) -/

/-- **No uniform `γ` across an unbounded one-loop scale.** If `A : Nat → Rat`
is unbounded (as `A_L = c_G log L` is with `c_G > 0`), then for every fixed
`γ > 0` and `b > 0` there is a scale `n` where
`( (3/2) (c A_n) + 2E ) γ^2 > R1 b`, i.e. (4.28) fails. -/
theorem no_uniform_gamma
    (A : Nat → Rat) (hunb : ∀ B : Rat, ∃ n : Nat, B < A n)
    (c E γ b : Rat) (hc : 0 < c) (hE : 0 < E) (hγ : 0 < γ) :
    ∃ n : Nat, R1 b < (3 / 2 * (c * A n) + 2 * E) * γ ^ 2 := by
  let d : Rat := 3 / 2 * c
  have hd : 0 < d := by unfold d; exact Rat.mul_pos (by grind) hc
  let z : Rat := R1 b / γ ^ 2
  let B : Rat := z / d
  obtain ⟨n, hn⟩ := hunb B
  refine ⟨n, ?_⟩
  have hdB : d * B = z := rat_mul_div_cancel z d (Rat.ne_of_gt hd)
  have hn1 : z < d * A n := by
    have hm := Rat.mul_lt_mul_of_pos_left hn hd
    rwa [hdB] at hm
  have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
  have h1 : R1 b < (d * A n) * γ ^ 2 := by
    have h := (rat_div_lt_iff hγ2).mp hn1
    exact h
  have hd_eq : d * A n = 3 / 2 * (c * A n) := by
    unfold d
    simp only [Rat.div_def]
    grind
  have hle1 : d * A n ≤ d * A n + 2 * E := by grind
  have hle2 : (d * A n) * γ ^ 2 ≤ (d * A n + 2 * E) * γ ^ 2 :=
    Rat.mul_le_mul_of_nonneg_right hle1 (Rat.le_of_lt hγ2)
  have hgoal : (d * A n + 2 * E) * γ ^ 2 = (3 / 2 * (c * A n) + 2 * E) * γ ^ 2 := by
    rw [hd_eq]
  rw [hgoal] at hle2
  grind

/-! ## Part 4: rational certificate for the scope obstruction to (0.1) -/

theorem two_le_two_pow (N : Nat) (hN : 1 ≤ N) : (2 : Rat) ≤ (2 : Rat) ^ N := by
  cases N with
  | zero => omega
  | succ k =>
      rw [Rat.pow_succ]
      have h := rat_pow_one_le (2 : Rat) rat_one_le_two k
      have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt rat_two_pos)
      rwa [Rat.one_mul] at hm

/-- In the two-sided extensive-bound class `2^{-N} ≤ w ≤ 2^N` (the rational
form of `(0.1)` with `E_± = log 2`, `|T| = N`, `χ = 1`, `A = 0`), one can
take `w_0 = 2^N` and `w_1 = 1`; both satisfy the two-sided bound, and
`w_0 / w_1 = 2^N` grows without bound.  (The free-energy defect is
`log(w_0/w_1) = N log 2 ≥ log 2 > 2/137`.) -/
theorem two_sided_bound_allows_big_ratio (N : Nat) (hN : 1 ≤ N) :
    ∃ w0 w1 : Rat, 0 < w0 ∧ 0 < w1 ∧
      w0 ≤ (2 : Rat) ^ N ∧ ((2 : Rat) ^ N)⁻¹ ≤ w0 ∧
      w1 ≤ (2 : Rat) ^ N ∧ ((2 : Rat) ^ N)⁻¹ ≤ w1 ∧
      w0 / w1 = (2 : Rat) ^ N ∧ (2 : Rat) ≤ (2 : Rat) ^ N := by
  have hpowpos : 0 < (2 : Rat) ^ N := rat_pow_pos 2 rat_two_pos N
  have hpow1 : 1 ≤ (2 : Rat) ^ N := rat_pow_one_le 2 rat_one_le_two N
  have hinv1 : ((2 : Rat) ^ N)⁻¹ ≤ 1 :=
    rat_inv_le_of_one_le_mul hpowpos (by rw [Rat.one_mul]; exact hpow1)
  refine ⟨(2 : Rat) ^ N, 1, hpowpos, Rat.lt_of_le_of_ne (Rat.le_of_lt rat_one_pos) (by grind),
    ?_, ?_, ?_, ?_, ?_, two_le_two_pow N hN⟩
  · grind
  · exact Rat.le_trans hinv1 hpow1
  · exact hpow1
  · exact hinv1
  · rw [Rat.div_def]
    have hinvone : (1 : Rat)⁻¹ = 1 := by
      have h := Rat.mul_inv_cancel (1 : Rat) (by grind)
      rwa [Rat.one_mul] at h
    rw [hinvone, Rat.mul_one]

end YM.W38C18
