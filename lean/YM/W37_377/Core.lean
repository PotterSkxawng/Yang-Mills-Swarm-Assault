import YM.W36D.SDPIGramUpgrades

/-!
# YM.W37_377.Core - rational Gram-margin consumer, dyadic-tower bound, and margin-scale optimizer

Additions on top of the campaign's rational SDPI/Gram core
(`lean/YM/report/SDPIGram.lean`, `lean/YM/report/SDPIGramUpgrades.lean`; same
public campaign repository). Imports only `Init` transitively; no Mathlib,
no `sorry`, no `axiom`, no `native_decide`.

All statements are exact rational algebra. They formalize the algebraic
consumer chain of report-286 Theorem 1 (dyadic `p = 1` case) and Theorem 2
(margin-scale tradeoff), and the per-step scalar Gram closure of report/report.
Nothing here is a proof about the actual 4D SU(2) Wilson measure; the
measure-side inputs remain `OPEN`.

Main results:
* `dyadic_prod_bound`: `0 ≤ r`, `2r < 1` ⇒ `∏_{j<J}(1 + r/2^j) ≤ 1/(1 − 2r)`.
* `tower_product_bound`: if `C_B,j ≥ 0` and `C_B,j ≤ 1 + K/(n₀ 2^j)`, then
  `∏_{j<J} C_B,j ≤ n₀/(n₀ − 2K)` (for `0 < n₀`, `2K < n₀`).
* `gram_tower_margin_closure`: per-step scalar Gram margins
  `α ≤ C_A^0 − m`, `β ≤ 1 + K₁/n_j`, `δ² ≤ m K₂/n_j` at `n_j = n₀ 2^j`
  imply `(B j).gramPSD` at `C_B,j = 1 + (K₁+K₂)/n_j` for every step and the
  uniform product bound `∏_{j<J} C_B,j ≤ n₀/(n₀ − 2(K₁+K₂))`.
* `optK_*`, `opt_threshold_iff`, `opt_stationary_unique`,
  `opt_boundary_dominates`: exact `Rat` algebra of the margin-scale
  optimizer `K(m) = K₀ + 2K₁ + 4(u₀+m)K₁/m`, `K₁* = n₀(1−a)²/(16(1+a))`.
-/

namespace YM.W37_377

open YM.W32D
open YM.W32D.Block2

/-! ## Finite products, geometric sums, and powers of two -/

/-- `pow2 j = 2^j` as a rational. -/
def pow2 : Nat → Rat
  | 0 => 1
  | j + 1 => 2 * pow2 j

theorem pow2_pos (j : Nat) : 0 < pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have h2 : (0 : Rat) < 2 := by decide
      exact Rat.mul_pos h2 ih

theorem pow2_ge_one (j : Nat) : (1 : Rat) ≤ pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have hstep : 2 * 1 ≤ 2 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      have hp : pow2 (j + 1) = 2 * pow2 j := rfl
      rw [hp]
      grind

/-- `prod f J = ∏_{j=0}^{J-1} f j`. -/
def prod (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | J + 1 => prod f J * f J

/-- `sum f J = ∑_{j=0}^{J-1} f j`. -/
def sum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | J + 1 => sum f J + f J

theorem prod_congr {f g : Nat → Rat} (h : ∀ j, f j = g j) (J : Nat) :
    prod f J = prod g J := by
  induction J with
  | zero => rfl
  | succ J ih =>
      simp only [prod, ih, h J]

theorem prod_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ prod f J := by
  induction J with
  | zero =>
      simp only [prod]
      decide
  | succ J ih =>
      simp only [prod]
      exact Rat.mul_nonneg ih (hf J)

theorem prod_one (J : Nat) : prod (fun _ : Nat => (1 : Rat)) J = 1 := by
  induction J with
  | zero => rfl
  | succ J ih => simp only [prod, ih, Rat.mul_one]

theorem prod_le_one {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j) (h1 : ∀ j, f j ≤ 1)
    (J : Nat) : prod f J ≤ 1 := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      have hP0 : 0 ≤ prod f J := prod_nonneg h0 J
      have hstep : prod f J * f J ≤ prod f J * 1 :=
        Rat.mul_le_mul_of_nonneg_left (h1 J) hP0
      calc
        prod f J * f J ≤ prod f J * 1 := hstep
        _ = prod f J := Rat.mul_one _
        _ ≤ 1 := ih

theorem prod_le_prod {f g : Nat → Rat} (hf0 : ∀ j, 0 ≤ f j)
    (hfg : ∀ j, f j ≤ g j) (J : Nat) : prod f J ≤ prod g J := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      have hg0 : 0 ≤ prod g J :=
        prod_nonneg (fun j => Rat.le_trans (hf0 j) (hfg j)) J
      have h1 : prod f J * f J ≤ prod g J * f J :=
        Rat.mul_le_mul_of_nonneg_right ih (hf0 J)
      have h2 : prod g J * f J ≤ prod g J * g J :=
        Rat.mul_le_mul_of_nonneg_left (hfg J) hg0
      exact Rat.le_trans h1 h2

theorem prod_mul_prod (f g : Nat → Rat) (J : Nat) :
    prod f J * prod g J = prod (fun j => f j * g j) J := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      calc
        prod f J * f J * (prod g J * g J)
            = (prod f J * prod g J) * (f J * g J) := by grind
        _ = prod (fun j => f j * g j) J * (f J * g J) := by rw [ih]

/-! ## Geometric sum identity and dyadic product bound -/

theorem sum_geom_eq (r : Rat) (J : Nat) :
    sum (fun j => r / pow2 j) J = 2 * r - 2 * r / pow2 J := by
  induction J with
  | zero =>
      simp only [sum, pow2]
      grind
  | succ J ih =>
      have hp : pow2 (J + 1) = 2 * pow2 J := rfl
      have hpos : pow2 J ≠ 0 := Rat.ne_of_gt (pow2_pos J)
      rw [hp]
      simp only [sum, ih, Rat.div_def]
      grind

theorem sum_geom_le {r : Rat} (hr : 0 ≤ r) (J : Nat) :
    sum (fun j => r / pow2 j) J ≤ 2 * r := by
  rw [sum_geom_eq]
  have hden : 0 < pow2 J := pow2_pos J
  have hnum : 0 ≤ 2 * r := by grind
  have hnon : 0 ≤ 2 * r / pow2 J := rat_div_nonneg hnum hden
  grind

theorem sum_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ sum f J := by
  induction J with
  | zero => simp [sum]
  | succ J ih =>
      simp only [sum]
      exact Rat.add_nonneg ih (hf J)

/-- `1 − ∑ a_j ≤ ∏ (1 − a_j)` for `a_j ∈ [0,1]`. -/
theorem prod_one_sub_ge_sum (a : Nat → Rat)
    (h0 : ∀ j, 0 ≤ a j) (h1 : ∀ j, a j ≤ 1) (J : Nat) :
    1 - sum a J ≤ prod (fun j => 1 - a j) J := by
  induction J with
  | zero =>
      simp [sum, prod]
      grind
  | succ J ih =>
      have ha0 : 0 ≤ a J := h0 J
      have ha1 : a J ≤ 1 := h1 J
      have hS0 : 0 ≤ sum a J := sum_nonneg h0 J
      have h1ma : 0 ≤ 1 - a J := by grind
      have hstep := Rat.mul_le_mul_of_nonneg_right ih h1ma
      have hExpand : (1 - sum a J) * (1 - a J) =
          1 - (sum a J + a J) + sum a J * a J := by grind
      have hSa : 0 ≤ sum a J * a J := Rat.mul_nonneg hS0 ha0
      have hle : 1 - (sum a J + a J) ≤
          (1 - sum a J) * (1 - a J) := by
        rw [hExpand]
        grind
      simp only [prod, sum]
      exact Rat.le_trans hle hstep

theorem prod_one_sub_geom_ge {r : Rat} (hr : 0 ≤ r) (h2 : 2 * r ≤ 1) (J : Nat) :
    1 - 2 * r ≤ prod (fun j => 1 - r / pow2 j) J := by
  have hx0 : ∀ j, 0 ≤ r / pow2 j :=
    fun j => rat_div_nonneg hr (pow2_pos j)
  have hxle : ∀ j, r / pow2 j ≤ 1 := by
    intro j
    have h1 : r / pow2 j ≤ r / 1 :=
      rat_div_le_div_left hr (by decide : (0 : Rat) < 1) (pow2_ge_one j)
    have h2' : r / 1 = r := by simp only [Rat.div_def]; grind
    rw [h2'] at h1
    grind
  have hsum := sum_geom_le hr J
  have hprod := prod_one_sub_ge_sum (fun j => r / pow2 j) hx0 hxle J
  grind

theorem prod_plus_mul_minus_le_one (r : Rat) (hr : 0 ≤ r) (h2 : 2 * r ≤ 1)
    (J : Nat) :
    prod (fun j => 1 + r / pow2 j) J *
      prod (fun j => 1 - r / pow2 j) J ≤ 1 := by
  rw [prod_mul_prod]
  have hx0 : ∀ j, 0 ≤ r / pow2 j :=
    fun j => rat_div_nonneg hr (pow2_pos j)
  have hxle : ∀ j, r / pow2 j ≤ 1 := by
    intro j
    have h1 : r / pow2 j ≤ r / 1 :=
      rat_div_le_div_left hr (by decide : (0 : Rat) < 1) (pow2_ge_one j)
    have h2' : r / 1 = r := by simp only [Rat.div_def]; grind
    rw [h2'] at h1
    grind
  have hg0 : ∀ j, 0 ≤ (1 + r / pow2 j) * (1 - r / pow2 j) := by
    intro j
    have h1 : 0 ≤ 1 + r / pow2 j := by grind
    have h2' : 0 ≤ 1 - r / pow2 j := by grind
    exact Rat.mul_nonneg h1 h2'
  have hg1 : ∀ j, (1 + r / pow2 j) * (1 - r / pow2 j) ≤ 1 := by
    intro j
    have hsq : (r / pow2 j) ^ 2 ≥ 0 := rat_sq_nonneg _
    have hEq : (1 + r / pow2 j) * (1 - r / pow2 j) =
        1 - (r / pow2 j) ^ 2 := by
      rw [rat_pow_two]; grind
    rw [hEq]
    grind
  exact prod_le_one hg0 hg1 J

/-- **Rational dyadic product bound**:
for `0 ≤ r`, `2r < 1`, `∏_{j<J} (1 + r/2^j) ≤ 1/(1 − 2r)` for every `J`. -/
theorem dyadic_prod_bound {r : Rat} (hr : 0 ≤ r) (h2 : 2 * r < 1) (J : Nat) :
    prod (fun j => 1 + r / pow2 j) J ≤ 1 / (1 - 2 * r) := by
  have h2le : 2 * r ≤ 1 := Rat.le_of_lt h2
  have hminus_ge := prod_one_sub_geom_ge hr h2le J
  have hminus_pos : 0 < prod (fun j => 1 - r / pow2 j) J := by
    have hpos : 0 < 1 - 2 * r := by grind
    have hle : 0 ≤ prod (fun j => 1 - r / pow2 j) J :=
      Rat.le_trans (Rat.le_of_lt hpos) hminus_ge
    have hne : 0 ≠ prod (fun j => 1 - r / pow2 j) J := by
      intro h0
      have h0' : prod (fun j => 1 - r / pow2 j) J = 0 := h0.symm
      rw [h0'] at hminus_ge
      grind
    exact Rat.lt_of_le_of_ne hle hne
  have hplus_nonneg : 0 ≤ prod (fun j => 1 + r / pow2 j) J := by
    apply prod_nonneg
    intro j
    have hx : 0 ≤ r / pow2 j := rat_div_nonneg hr (pow2_pos j)
    grind
  have hmul := prod_plus_mul_minus_le_one r hr h2le J
  have hden : 0 < 1 - 2 * r := by grind
  rw [rat_le_div_iff hden]
  have hstep : prod (fun j => 1 + r / pow2 j) J * (1 - 2 * r) ≤
      prod (fun j => 1 + r / pow2 j) J *
        prod (fun j => 1 - r / pow2 j) J :=
    Rat.mul_le_mul_of_nonneg_left hminus_ge hplus_nonneg
  exact Rat.le_trans hstep hmul

/-- **Dyadic tower product bound** in tower variables `n₀ 2^j`. -/
theorem dyadic_tower_prod_le {n0 K : Rat} (hn0 : 0 < n0) (hK : 0 ≤ K)
    (h2K : 2 * K < n0) (J : Nat) :
    prod (fun j => 1 + K / (n0 * pow2 j)) J ≤ n0 / (n0 - 2 * K) := by
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  have hr : 0 ≤ K / n0 := rat_div_nonneg hK hn0
  have h2r : 2 * (K / n0) < 1 := by
    have hinv : 0 < n0⁻¹ := Rat.inv_pos.mpr hn0
    have h1 := Rat.mul_lt_mul_of_pos_right h2K hinv
    have heq1 : (2 * K) * n0⁻¹ = 2 * (K / n0) := by
      simp only [Rat.div_def]
      grind
    have heq2 : n0 * n0⁻¹ = 1 := Rat.mul_inv_cancel n0 hn0ne
    rw [heq2] at h1
    rwa [heq1] at h1
  have h := dyadic_prod_bound hr h2r J
  have hf : (fun j : Nat => 1 + K / (n0 * pow2 j)) =
      (fun j : Nat => 1 + (K / n0) / pow2 j) := by
    funext j
    have hp : pow2 j ≠ 0 := Rat.ne_of_gt (pow2_pos j)
    simp only [Rat.div_def]
    grind
  rw [hf]
  have hEq : 1 / (1 - 2 * (K / n0)) = n0 / (n0 - 2 * K) := by
    have hden : 1 - 2 * (K / n0) ≠ 0 := by
      have hpos : 0 < 1 - 2 * (K / n0) := by grind
      exact Rat.ne_of_gt hpos
    simp only [Rat.div_def]
    grind
  rw [← hEq]
  exact h

/-- **Tower product bound for arbitrary nonnegative sequences** dominated by the
dyadic `C_B` schedule `1 + K/(n₀ 2^j)`. -/
theorem tower_product_bound {n0 K : Rat} (hn0 : 0 < n0) (hK : 0 ≤ K)
    (h2K : 2 * K < n0) {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ 1 + K / (n0 * pow2 j)) (J : Nat) :
    prod CB J ≤ n0 / (n0 - 2 * K) := by
  have hle : prod CB J ≤ prod (fun j => 1 + K / (n0 * pow2 j)) J :=
    prod_le_prod hCB0 hCB J
  have hdy := dyadic_tower_prod_le hn0 hK h2K J
  exact Rat.le_trans hle hdy

/-! ## Per-step Gram margins and the tower closure theorem -/

/-- **Scalar Gram step with explicit margins**: if `α ≤ CA0 − m`,
`β ≤ 1 + K₁/n`, `δ² ≤ m K₂/n` (with `m > 0`, `n > 0`, `K₁,K₂ ≥ 0`),
then `C_B^Gram(CA0) ≤ 1 + (K₁+K₂)/n` and `gramPSD` holds at
`C_B = 1 + (K₁+K₂)/n`. -/
theorem gram_step_margins {B : Block2} {Bc CA0 m K1 K2 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hn : 0 < n) (hK1 : 0 ≤ K1) (hK2 : 0 ≤ K2)
    (hα : B.alpha ≤ CA0 - m)
    (hβ : B.beta Bc ≤ 1 + K1 / n)
    (hδ : B.deltaSq Bc ≤ m * K2 / n) :
    B.gramCB Bc CA0 ≤ 1 + (K1 + K2) / n ∧
      B.gramPSD Bc CA0 (1 + (K1 + K2) / n) := by
  constructor
  · exact B.gramCB_le_of_margin hD hS hBc hm hn hK1 hK2 hα hβ hδ
  · exact B.conditional_H2_constants hD hS hBc hm hn hK1 hK2 hα hβ hδ

/-- **Gram tower closure (rational consumer core)**: along the dyadic tower
`n_j = n₀ 2^j`, if every step block `B j` satisfies the scalar Gram margins
with fixed `m,K₁,K₂`, then each step passes `gramPSD` with
`C_B,j = 1 + (K₁+K₂)/n_j`, every `C_B,j ≥ 0`, and the total product is bounded
rationally by `n₀/(n₀ − 2(K₁+K₂))`. -/
theorem gram_tower_margin_closure
    {n0 CA0 m K1 K2 : Rat} (B : Nat → Block2) {Bc : Rat}
    (hn0 : 0 < n0) (hm : 0 < m) (hK1 : 0 ≤ K1) (hK2 : 0 ≤ K2)
    (hBc : 0 ≤ Bc)
    (hD : ∀ j, 0 < (B j).D) (hS : ∀ j, 0 < (B j).S)
    (hα : ∀ j, (B j).alpha ≤ CA0 - m)
    (hβ : ∀ j, (B j).beta Bc ≤ 1 + K1 / (n0 * pow2 j))
    (hδ : ∀ j, (B j).deltaSq Bc ≤ m * K2 / (n0 * pow2 j)) :
    (∀ j, (B j).gramPSD Bc CA0
        (1 + (K1 + K2) / (n0 * pow2 j))) ∧
      (2 * (K1 + K2) < n0 →
        ∀ J, prod (fun j => 1 + (K1 + K2) / (n0 * pow2 j)) J ≤
          n0 / (n0 - 2 * (K1 + K2))) := by
  constructor
  · intro j
    have hn : 0 < n0 * pow2 j := Rat.mul_pos hn0 (pow2_pos j)
    exact (gram_step_margins (B := B j) (Bc := Bc) (CA0 := CA0) (m := m)
      (K1 := K1) (K2 := K2) (n := n0 * pow2 j)
      (hD j) (hS j) hBc hm hn hK1 hK2 (hα j) (hβ j) (hδ j)).2
  · intro h2K J
    have hKsum : 0 ≤ K1 + K2 := by grind
    exact dyadic_tower_prod_le hn0 hKsum h2K J

/-! ## Margin-scale optimizer algebra (report-286 Theorem 2 core) -/

/-- `K(m) = K₀ + 2K₁ + 4(u₀+m)K₁/m`, the Gram-closure constant at margin `m`
and baseline `u₀ = 1+a`. -/
def optK (K0 K1 u0 m : Rat) : Rat := K0 + 2 * K1 + 4 * (u0 + m) * K1 / m

/-- Numerator of `d/dm [−log(u₀+m) − 2K(m)/n₀]` (positive denominator):
`8 u₀ K₁ (u₀+m) − n₀ m²`. -/
def optDerivNum (n0 K1 u0 m : Rat) : Rat := 8 * u0 * K1 * (u0 + m) - n0 * m ^ 2

/-- Boundary/interior threshold `K₁* = n₀(1−a)²/(16(1+a))`. -/
def K1star (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- Stationarity `8u₀K₁(u₀+m) = n₀m²` is equivalent to the quadratic
`m² = c(m+u₀)` with `c = 8u₀K₁/n₀`. -/
theorem opt_stationary_iff {n0 K1 u0 m : Rat} (hn0 : n0 ≠ 0) (hm : m ≠ 0) :
    optDerivNum n0 K1 u0 m = 0 ↔
      m ^ 2 = (8 * u0 * K1 / n0) * (u0 + m) := by
  unfold optDerivNum
  constructor
  · intro h
    have h' : 8 * u0 * K1 * (u0 + m) = n0 * m ^ 2 := by grind
    -- divide by n0
    have := congrArg (fun t => t / n0) h'
    simp only [Rat.div_def] at this ⊢
    grind
  · intro h
    have h' : 8 * u0 * K1 * (u0 + m) = n0 * m ^ 2 := by
      have h2 := congrArg (fun t => t * n0) h
      simp only [Rat.div_def] at h2 ⊢
      grind
    grind

/-- Exact boundary value at `C_A^0 = 2` (`u₀ + m = 2`, `m = 2 − u₀`):
`K = K₀ + 2K₁ + 8K₁/(2−u₀)`. (At `u₀ = 1+a`, `2−u₀ = 1−a`; matches the
erratum-corrected boundary formula of report-291.) -/
theorem optK_at_u2 (K0 K1 u0 : Rat) (hm : 2 - u0 ≠ 0) :
    optK K0 K1 u0 (2 - u0) = K0 + 2 * K1 + 8 * K1 / (2 - u0) := by
  unfold optK
  have hsum : u0 + (2 - u0) = 2 := by grind
  rw [hsum]
  simp only [Rat.div_def]
  grind

/-- `K(m)` is strictly decreasing in the margin `m > 0` when `0 < u₀`, `0 < K₁`. -/
theorem optK_strictAnti {K0 K1 u0 m1 m2 : Rat}
    (hu0 : 0 < u0) (hK1 : 0 < K1) (h1 : 0 < m1) (h12 : m1 < m2) :
    optK K0 K1 u0 m2 < optK K0 K1 u0 m1 := by
  have h1ne : m1 ≠ 0 := Rat.ne_of_gt h1
  have h2ne : m2 ≠ 0 := by grind
  have hdiff : optK K0 K1 u0 m1 - optK K0 K1 u0 m2 =
      4 * u0 * K1 * (m2 - m1) / (m1 * m2) := by
    unfold optK
    simp only [Rat.div_def]
    grind
  have hneg : 4 * u0 * K1 * (m2 - m1) / (m1 * m2) > 0 := by
    apply rat_div_pos
    · apply Rat.mul_pos
      · apply Rat.mul_pos
        · apply Rat.mul_pos
          · grind
          · exact hu0
        · exact hK1
      · grind
    · exact Rat.mul_pos h1 (by grind)
  rw [Rat.lt_iff_sub_pos, hdiff]
  exact hneg

/-- **Exact boundary/interior threshold**: at the boundary margin `m = 1−a`
(where `u₀ = 1+a` gives `u = 2`), the derivative numerator is `≤ 0` iff
`K₁ ≤ K₁* = n₀(1−a)²/(16(1+a))`. -/
theorem opt_threshold_iff {n0 K1 a : Rat} (hn0 : 0 < n0) (ha : 1 + a > 0) :
    optDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔ K1 ≤ K1star n0 a := by
  have hnum : optDerivNum n0 K1 (1 + a) (1 - a) =
      16 * (1 + a) * K1 - n0 * (1 - a) ^ 2 := by
    unfold optDerivNum
    have hsum : (1 + a) + (1 - a) = 2 := by grind
    rw [hsum, rat_pow_two]
    grind
  rw [hnum]
  unfold K1star
  have hden : 0 < 16 * (1 + a) := by grind
  constructor
  · intro h
    have h' : 16 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    rw [rat_le_div_iff hden]
    grind
  · intro h
    have h' : K1 * (16 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
      have := (rat_le_div_iff hden).mp h
      grind
    grind

/-- A positive stationary point `m > 0` (`m² = c(m+u₀)`, `c = 8u₀K₁/n₀ > 0`)
is unique. -/
theorem opt_stationary_unique {n0 K1 u0 m1 m2 : Rat}
    (hn0 : 0 < n0) (hu0 : 0 < u0) (hK1 : 0 < K1) (h1 : 0 < m1) (h2 : 0 < m2)
    (hst1 : optDerivNum n0 K1 u0 m1 = 0)
    (hst2 : optDerivNum n0 K1 u0 m2 = 0) : m1 = m2 := by
  unfold optDerivNum at hst1 hst2
  by_cases hEq : m1 = m2
  · exact hEq
  · exfalso
    have hsub : 8 * u0 * K1 * (u0 + m1) - n0 * m1 ^ 2 =
        8 * u0 * K1 * (u0 + m2) - n0 * m2 ^ 2 := by rw [hst1, hst2]
    have hfactor : (m1 - m2) * (n0 * (m1 + m2) - 8 * u0 * K1) = 0 := by
      rw [rat_pow_two, rat_pow_two] at hsub
      grind
    rcases Rat.mul_eq_zero.mp hfactor with hzero | hzero
    · exact hEq (by grind)
    · have hsum : n0 * (m1 + m2) = 8 * u0 * K1 := by grind
      have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
      have h1eq : 8 * u0 * K1 * (u0 + m1) = n0 * m1 ^ 2 := by grind
      have hkey : n0 * m1 ^ 2 = n0 * (m1 + m2) * (u0 + m1) := by
        rw [← h1eq, ← hsum]
      have hcancel : m1 ^ 2 = (m1 + m2) * (u0 + m1) := by
        have h := congrArg (fun t => t / n0) hkey
        simp only [Rat.div_def] at h
        grind
      have hzero2 : 0 = m1 * m2 + u0 * (m1 + m2) := by
        rw [rat_pow_two] at hcancel
        grind
      have hpos : 0 < m1 * m2 + u0 * (m1 + m2) := by
        have hA : 0 ≤ m1 * m2 := Rat.le_of_lt (Rat.mul_pos h1 h2)
        have hB : 0 < u0 * (m1 + m2) := Rat.mul_pos hu0 (by grind)
        grind
      grind

/-- **Boundary dominance**: for `0 ≤ a < 1`, `n₀ > 0`, if
`K₁ ≤ K₁* = n₀(1−a)²/(16(1+a))`, then at every margin `m ≥ 1−a` the derivative
numerator is `≤ 0`, i.e. the optimum is at the boundary `C_A^0 = 2`. -/
theorem opt_boundary_dominates {n0 K1 a m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) (hK1 : 0 ≤ K1)
    (hK : K1 ≤ K1star n0 a) (hm : 1 - a ≤ m) :
    optDerivNum n0 K1 (1 + a) m ≤ 0 := by
  have hu0 : 0 < 1 + a := by grind
  have hm0 : 0 < 1 - a := by grind
  have hmpos : 0 < m := by grind
  have hb : optDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 :=
    (opt_threshold_iff (n0 := n0) (K1 := K1) (a := a) hn0 hu0).mpr hK
  have hh0 : 0 ≤ n0 * (1 - a) ^ 2 - 8 * (1 + a) * K1 * ((1 + a) + (1 - a)) := by
    unfold optDerivNum at hb
    grind
  have hterm : 0 ≤ 8 * (1 + a) * K1 * (1 + a) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg
      · apply Rat.mul_nonneg
        · grind
        · exact Rat.le_of_lt hu0
      · exact hK1
    · exact Rat.le_of_lt hu0
  have hmul : (8 * (1 + a) * K1) * (1 - a) ≤ (n0 * (1 - a)) * (1 - a) := by
    rw [rat_pow_two] at hh0
    grind
  have hinv : 0 ≤ (1 - a)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hm0)
  have hcancel := Rat.mul_le_mul_of_nonneg_right hmul hinv
  have hm0ne : 1 - a ≠ 0 := Rat.ne_of_gt hm0
  have hcancel' : 8 * (1 + a) * K1 ≤ n0 * (1 - a) := by
    have h1 : ((n0 * (1 - a)) * (1 - a)) * (1 - a)⁻¹ = n0 * (1 - a) := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hm0ne, Rat.mul_one]
    have h2 : ((8 * (1 + a) * K1) * (1 - a)) * (1 - a)⁻¹ = 8 * (1 + a) * K1 := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hm0ne, Rat.mul_one]
    rwa [h1, h2] at hcancel
  have hn0m : 0 ≤ n0 * (m - (1 - a)) :=
    Rat.mul_nonneg (Rat.le_of_lt hn0) (by grind)
  have hlin : 0 ≤ n0 * (m + (1 - a)) - 8 * (1 + a) * K1 := by
    have htwo : 2 * (8 * (1 + a) * K1) ≤ 2 * (n0 * (1 - a)) :=
      Rat.mul_le_mul_of_nonneg_left hcancel' (by decide : (0 : Rat) ≤ 2)
    have htwo_sub : 0 ≤ 2 * (n0 * (1 - a)) - 2 * (8 * (1 + a) * K1) := by grind
    have hpos8 : 0 ≤ 8 * (1 + a) * K1 :=
      Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 8)
        (Rat.le_of_lt hu0)) hK1
    have hrew : n0 * (m + (1 - a)) - 8 * (1 + a) * K1 =
        n0 * (m - (1 - a)) + (2 * (n0 * (1 - a)) - 2 * (8 * (1 + a) * K1)) +
          8 * (1 + a) * K1 := by grind
    rw [hrew]
    grind
  have hdiff : (n0 * m ^ 2 - 8 * (1 + a) * K1 * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 8 * (1 + a) * K1 * ((1 + a) + (1 - a))) =
      (m - (1 - a)) * (n0 * (m + (1 - a)) - 8 * (1 + a) * K1) := by
    simp only [rat_pow_two]
    grind
  have hprod : 0 ≤ (m - (1 - a)) * (n0 * (m + (1 - a)) - 8 * (1 + a) * K1) :=
    Rat.mul_nonneg (by grind) hlin
  have hprod' : 0 ≤ (n0 * m ^ 2 - 8 * (1 + a) * K1 * ((1 + a) + m)) -
      (n0 * (1 - a) ^ 2 - 8 * (1 + a) * K1 * ((1 + a) + (1 - a))) := by
    rw [hdiff]
    exact hprod
  unfold optDerivNum
  grind

/-! ## General dyadic product bound (no small-`K` restriction) -/

theorem pow2_add (m i : Nat) : pow2 (m + i) = pow2 m * pow2 i := by
  induction i with
  | zero => simp [pow2]
  | succ i ih =>
      simp only [Nat.add_succ, pow2, ih]
      grind

theorem prod_add (f : Nat → Rat) (m k : Nat) :
    prod f (m + k) = prod f m * prod (fun i => f (m + i)) k := by
  induction k with
  | zero => simp [prod]
  | succ k ih =>
      have hidx : m + (k + 1) = m + k + 1 := by omega
      rw [hidx]
      simp only [prod, ih]
      grind

theorem prod_le_pow {r : Rat} (hr : 0 ≤ r) (m : Nat) :
    prod (fun j => 1 + r / pow2 j) m ≤ (1 + r) ^ m := by
  induction m with
  | zero => simp [prod]
  | succ m ih =>
      have hfac : 1 + r / pow2 m ≤ 1 + r := by
        have h1 : r / pow2 m ≤ r / 1 :=
          rat_div_le_div_left hr (by decide : (0 : Rat) < 1) (pow2_ge_one m)
        have h2 : r / 1 = r := by simp only [Rat.div_def]; grind
        rw [h2] at h1
        grind
      have hfm0 : 0 ≤ 1 + r / pow2 m := by
        have hx : 0 ≤ r / pow2 m := rat_div_nonneg hr (pow2_pos m)
        grind
      have hpow0 : 0 ≤ (1 + r) ^ m := by
        have h1r : 0 < 1 + r := by grind
        exact Rat.le_of_lt (Rat.pow_pos (n := m) h1r)
      have hstep := rat_mul_le_mul ih hfac hfm0 hpow0
      rw [Rat.pow_succ]
      exact hstep

/-- **General dyadic product bound**: for any `r ≥ 0` and any shift `m` with
`2r < 2^m`, for every `J ≥ m`,
`∏_{j<J} (1 + r/2^j) ≤ (1+r)^m · 2^m/(2^m − 2r)`.
This covers arbitrary density ratio `r = K/n₀` (e.g. report-286's `K=1,n₀=2`
gives `m=1`, bound `3`), unlike the sharper `1/(1−2r)` bound valid for `2r<1`. -/
theorem dyadic_prod_bound_all {r : Rat} (hr : 0 ≤ r) {m J : Nat}
    (hm : 2 * r < pow2 m) (hmJ : m ≤ J) :
    prod (fun j => 1 + r / pow2 j) J ≤
      (1 + r) ^ m * (pow2 m / (pow2 m - 2 * r)) := by
  have hsplit : J = m + (J - m) := by omega
  rw [hsplit, prod_add]
  have htailEq : prod (fun i => (1 + r / pow2 (m + i))) (J - m) =
      prod (fun i => 1 + (r / pow2 m) / pow2 i) (J - m) := by
    apply prod_congr
    intro i
    have hp : pow2 m ≠ 0 := Rat.ne_of_gt (pow2_pos m)
    have hpi : pow2 i ≠ 0 := Rat.ne_of_gt (pow2_pos i)
    rw [pow2_add]
    simp only [Rat.div_def]
    grind
  rw [htailEq]
  have hr' : 0 ≤ r / pow2 m := rat_div_nonneg hr (pow2_pos m)
  have h2' : 2 * (r / pow2 m) < 1 := by
    have hp : 0 < pow2 m := pow2_pos m
    have hpne : pow2 m ≠ 0 := Rat.ne_of_gt hp
    have h1 := Rat.mul_lt_mul_of_pos_right hm (Rat.inv_pos.mpr hp)
    have heq1 : (2 * r) * (pow2 m)⁻¹ = 2 * (r / pow2 m) := by
      simp only [Rat.div_def]
      grind
    have heq2 : pow2 m * (pow2 m)⁻¹ = 1 := Rat.mul_inv_cancel (pow2 m) hpne
    rw [heq2] at h1
    rwa [heq1] at h1
  have htailBound := dyadic_prod_bound hr' h2' (J - m)
  have hEq : 1 / (1 - 2 * (r / pow2 m)) = pow2 m / (pow2 m - 2 * r) := by
    have hp : pow2 m ≠ 0 := Rat.ne_of_gt (pow2_pos m)
    have hd : 1 - 2 * (r / pow2 m) ≠ 0 := by
      have hpos : 0 < 1 - 2 * (r / pow2 m) := by grind
      exact Rat.ne_of_gt hpos
    simp only [Rat.div_def]
    grind
  rw [← hEq]
  have hhead := prod_le_pow hr m
  have htail0 : 0 ≤ prod (fun i => 1 + (r / pow2 m) / pow2 i) (J - m) := by
    apply prod_nonneg
    intro i
    have hx : 0 ≤ (r / pow2 m) / pow2 i := rat_div_nonneg hr' (pow2_pos i)
    grind
  have hpow0 : 0 ≤ (1 + r) ^ m := by
    have h1r : 0 < 1 + r := by grind
    exact Rat.le_of_lt (Rat.pow_pos (n := m) h1r)
  exact rat_mul_le_mul hhead htailBound htail0 hpow0

/-- **General dyadic tower product bound** in tower variables `n₀ 2^j`:
for any `K ≥ 0`, `n₀ > 0`, and any `m` with `2K < n₀ 2^m`, for `J ≥ m`,
`∏_{j<J}(1 + K/(n₀ 2^j)) ≤ (1 + K/n₀)^m · (n₀ 2^m)/(n₀ 2^m − 2K)`. -/
theorem dyadic_tower_prod_le_all {n0 K : Rat} (hn0 : 0 < n0) (hK : 0 ≤ K)
    {m J : Nat} (hm : 2 * K < n0 * pow2 m) (hmJ : m ≤ J) :
    prod (fun j => 1 + K / (n0 * pow2 j)) J ≤
      (1 + K / n0) ^ m * ((n0 * pow2 m) / (n0 * pow2 m - 2 * K)) := by
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  have hr : 0 ≤ K / n0 := rat_div_nonneg hK hn0
  have h2r : 2 * (K / n0) < pow2 m := by
    have h1 := Rat.mul_lt_mul_of_pos_right hm (Rat.inv_pos.mpr hn0)
    have heq1 : (2 * K) * n0⁻¹ = 2 * (K / n0) := by
      simp only [Rat.div_def]
      grind
    have heq2 : (n0 * pow2 m) * n0⁻¹ = pow2 m := by
      rw [Rat.mul_comm n0 (pow2 m), Rat.mul_assoc (pow2 m) n0 n0⁻¹,
        Rat.mul_inv_cancel n0 hn0ne, Rat.mul_one]
    rw [heq2] at h1
    rwa [heq1] at h1
  have hf : (fun j : Nat => 1 + K / (n0 * pow2 j)) =
      (fun j : Nat => 1 + (K / n0) / pow2 j) := by
    funext j
    have hp : pow2 j ≠ 0 := Rat.ne_of_gt (pow2_pos j)
    simp only [Rat.div_def]
    grind
  rw [hf]
  have h := dyadic_prod_bound_all hr h2r hmJ
  have hpne : pow2 m ≠ 0 := Rat.ne_of_gt (pow2_pos m)
  have hEq : pow2 m / (pow2 m - 2 * (K / n0)) =
      (n0 * pow2 m) / (n0 * pow2 m - 2 * K) := by
    have hd : pow2 m - 2 * (K / n0) ≠ 0 := by
      have hpos : 0 < pow2 m - 2 * (K / n0) := by grind
      exact Rat.ne_of_gt hpos
    simp only [Rat.div_def]
    grind
  rw [hEq] at h
  exact h

theorem example_tower_bound_K1_n0_2 (J : Nat) (hJ : 1 ≤ J) :
    prod (fun j => 1 + 1 / (2 * pow2 j)) J ≤ 3 := by
  have h := dyadic_tower_prod_le_all (n0 := 2) (K := 1) (m := 1) (J := J)
    (by decide : (0 : Rat) < 2) (by decide : (0 : Rat) ≤ 1)
    (by simp only [pow2]; grind) hJ
  have hR : (1 + (1 : Rat) / 2) ^ 1 * ((2 * pow2 1) / (2 * pow2 1 - 2 * 1)) = 3 := by
    simp only [pow2, Rat.div_def]
    grind
  rwa [hR] at h

/-! ## Exact rational calibration examples -/

theorem example_K1star : K1star 2 0 = 1 / 8 := by
  unfold K1star
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_optK_10 : optK 0 1 1 1 = 10 := by
  unfold optK
  simp only [Rat.div_def]
  grind

theorem example_optK_u2_10 : optK 0 1 1 (2 - 1) = 10 := by
  unfold optK
  simp only [Rat.div_def]
  grind

theorem example_threshold_strict {n0 K1 a : Rat} (hn0 : 0 < n0) (ha : 1 + a > 0)
    (hgt : K1star n0 a < K1) : 0 < optDerivNum n0 K1 (1 + a) (1 - a) := by
  have hle : ¬ optDerivNum n0 K1 (1 + a) (1 - a) ≤ 0 := by
    intro h
    have h' := (opt_threshold_iff (n0 := n0) (K1 := K1) (a := a) hn0 ha).mp h
    grind
  grind

theorem example_deriv_bracket_lo :
    (0 : Rat) < optDerivNum 2 1 1 (24 / 5) := by
  unfold optDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_deriv_bracket_hi :
    optDerivNum 2 1 1 5 < 0 := by
  unfold optDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem example_stationary_rational :
    optDerivNum 1 (9 / 32) 1 3 = 0 := by
  unfold optDerivNum
  simp only [rat_pow_two, Rat.div_def]
  grind

end YM.W37_377
