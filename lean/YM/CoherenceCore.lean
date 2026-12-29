import Init

/-!
# YM.CoherenceCore

Kernel-checked rational/finite/algebraic core of the product-Gaussian
all-chaos coherence `C = 1` repair (`R_coh(g) ≤ n'^3`).

Scope: exact rational algebra and finite computation only.  The probabilistic
identification of the Gaussian Wick inner products with the matrix `K`, the
Hermite scaling identity, the cube-anchor count `n'^3`, and all actual 4D
SU(2) Wilson coherence statements are NOT formalized here and remain OPEN /
model-class inputs as stated in the coherence repair report.

Imports only `Init`; no Mathlib, no `sorry`, no custom `axiom`,
no `native_decide`.
-/

namespace YM.CoherenceCore

/-! ## Part 1. Powers of two, growth bound, and rational order helpers -/

/-- `2^n` as a rational. -/
def pow2 : Nat → Rat
  | 0 => 1
  | n + 1 => 2 * pow2 n

theorem zero_lt_one_rat : (0 : Rat) < 1 := by grind

theorem pow2_pos (n : Nat) : 0 < pow2 n := by
  induction n with
  | zero => simp [pow2]; exact zero_lt_one_rat
  | succ n ih =>
      show 0 < 2 * pow2 n
      exact Rat.mul_pos (by decide : (0 : Rat) < 2) ih

/-- The exponential bound `2^t ≥ 1 + t` used in the pair certificate. -/
theorem pow2_ge_succ (n : Nat) : (n : Rat) + 1 ≤ pow2 n := by
  induction n with
  | zero => simp [pow2]; grind
  | succ n ih =>
      have h2 : (n : Rat) + 1 + 1 ≤ 2 * ((n : Rat) + 1) := by grind
      have hmul : 2 * ((n : Rat) + 1) ≤ 2 * pow2 n :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      have hcast : ((Nat.succ n : Nat) : Rat) + 1 = (n : Rat) + 1 + 1 := by
        push_cast; grind
      show ((Nat.succ n : Nat) : Rat) + 1 ≤ 2 * pow2 n
      rw [hcast]
      exact Rat.le_trans h2 hmul

/-- Inverse dyadic weight `2^{-x}`. -/
def invPow2 (x : Nat) : Rat := (pow2 x)⁻¹

/-- `2^{-x} (1 + x) ≤ 1`, the form in which the growth bound enters (PC). -/
theorem invPow2_mul_succ (x : Nat) : invPow2 x * ((x : Rat) + 1) ≤ 1 := by
  unfold invPow2
  have hpos := pow2_pos x
  have hne : pow2 x ≠ 0 := Rat.ne_of_gt hpos
  have h := pow2_ge_succ x
  have hinvpos : 0 < (pow2 x)⁻¹ := (Rat.inv_pos (a := pow2 x)).mpr hpos
  have hinv : 0 ≤ (pow2 x)⁻¹ := Rat.le_of_lt hinvpos
  have hm := Rat.mul_le_mul_of_nonneg_left h hinv
  have hc := Rat.inv_mul_cancel (pow2 x) hne
  rw [hc] at hm
  exact hm

/-- If `a * c ≤ b` and `c > 0` then `a ≤ b / c`. -/
theorem rat_le_of_mul_le {a b c : Rat} (hc : 0 < c) (h : a * c ≤ b) : a ≤ b / c := by
  have hcne : c ≠ 0 := Rat.ne_of_gt hc
  rw [Rat.le_iff_lt_or_eq] at h ⊢
  rcases h with hlt | heq
  · left
    rw [Rat.lt_div_iff hc]
    exact hlt
  · right
    rw [Rat.div_def]
    have hb : b = a * c := heq.symm
    rw [hb, Rat.mul_assoc, Rat.mul_inv_cancel c hcne]
    grind

/-- Common-denominator identity for two rational quotients. -/
theorem rat_div_add_div (x y a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) :
    x / a + y / b = (x * b + y * a) / (a * b) := by
  simp only [Rat.div_def, Rat.inv_mul_rev]
  have hca := Rat.mul_inv_cancel a ha
  have hcb := Rat.mul_inv_cancel b hb
  grind

/-- A scalar can be pulled into a quotient. -/
theorem rat_mul_div_common (c x a b : Rat) :
    c * (x / (a * b)) = (c * x) / (a * b) := by
  simp only [Rat.div_def]
  grind

/-- Addition is monotone for the rational order. -/
theorem rat_add_le_add {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) :
    a + c ≤ b + d := by
  rw [Rat.le_iff_sub_nonneg] at h1 h2 ⊢
  have hadd := Rat.add_nonneg h1 h2
  grind

/-! ## Part 2. Pair growth and the abstract pair certificate (PC) -/

/-- Cleared-denominator pair growth:
`2 (c+x)(c+y) ≤ c ((1+y)(c+y) + (1+x)(c+x))` for `c ≥ 1`.
Its numerator is the exact nonnegative expression
`(x-y)^2 + (c-1)(c(x+y) + x^2 + y^2)` from the repair report §1.3. -/
theorem pair_growth_identity (c x y : Nat) :
    (c : Rat) * (((1 + y : Nat) : Rat) * ((c + y : Nat) : Rat) +
        ((1 + x : Nat) : Rat) * ((c + x : Nat) : Rat)) -
      2 * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) =
      ((x : Rat) - (y : Rat)) * ((x : Rat) - (y : Rat)) +
        ((c : Rat) - 1) * ((c : Rat) * ((x : Rat) + (y : Rat)) +
          (x : Rat) * (x : Rat) + (y : Rat) * (y : Rat)) := by
  push_cast
  grind

theorem pair_growth_cleared (c x y : Nat) (hc : 1 ≤ c) :
    (2 : Rat) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) ≤
      (c : Rat) * (((1 + y : Nat) : Rat) * ((c + y : Nat) : Rat) +
        ((1 + x : Nat) : Rat) * ((c + x : Nat) : Rat)) := by
  have hid := pair_growth_identity c x y
  have hx0 : 0 ≤ (x : Rat) := Rat.natCast_nonneg (a := x)
  have hy0 : 0 ≤ (y : Rat) := Rat.natCast_nonneg (a := y)
  have hsq : 0 ≤ ((x : Rat) - (y : Rat)) * ((x : Rat) - (y : Rat)) := by
    have hle := Rat.le_total (a := (0 : Rat)) (b := (x : Rat) - (y : Rat))
    rcases hle with h | h
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -((x : Rat) - (y : Rat)) := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have hc1 : 0 ≤ (c : Rat) - 1 := by
    have hc1r : (1 : Rat) ≤ (c : Rat) := by exact_mod_cast hc
    grind
  have hmid : 0 ≤ (c : Rat) * ((x : Rat) + (y : Rat)) +
        (x : Rat) * (x : Rat) + (y : Rat) * (y : Rat) := by
    have hxx := Rat.mul_nonneg hx0 hx0
    have hyy := Rat.mul_nonneg hy0 hy0
    have hxy : 0 ≤ (x : Rat) + (y : Rat) := Rat.add_nonneg hx0 hy0
    have hc0 : 0 ≤ (c : Rat) := Rat.natCast_nonneg (a := c)
    have hcc := Rat.mul_nonneg hc0 hxy
    exact Rat.add_nonneg (Rat.add_nonneg hcc hxx) hyy
  have hprod := Rat.mul_nonneg hc1 hmid
  have hnum := Rat.add_nonneg hsq hprod
  have h2 : 2 * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) +
      (((x : Rat) - (y : Rat)) * ((x : Rat) - (y : Rat)) +
        ((c : Rat) - 1) * ((c : Rat) * ((x : Rat) + (y : Rat)) +
          (x : Rat) * (x : Rat) + (y : Rat) * (y : Rat))) =
      (c : Rat) * (((1 + y : Nat) : Rat) * ((c + y : Nat) : Rat) +
        ((1 + x : Nat) : Rat) * ((c + x : Nat) : Rat)) := by
    grind
  rw [← h2, Rat.le_iff_sub_nonneg]
  grind

/-- **Pair certificate (PC), cleared form.** For `c = |A∩B| ≥ 1`,
`x = |A\B|`, `y = |B\A|`, `P = P(A∩B) ∈ (0,1]`, `Q_A = P(A)/P`,
`Q_B = P(B)/P` with `Q_A (1+x) ≤ 1`, `Q_B (1+y) ≤ 1`:
`2 K_{ij} a b ≤ c (d_i b + d_j a)` with `K_{ij} = P Q_A Q_B (1-P)`,
`d_i = P Q_A (1 - P Q_A)`, `d_j = P Q_B (1 - P Q_B)`, `a = c+x`, `b = c+y`. -/
theorem pair_certificate_cleared
    (P QA QB : Rat) (c x y : Nat) (hc : 1 ≤ c)
    (hP0 : 0 < P) (hP1 : P ≤ 1)
    (hQA0 : 0 < QA) (hQB0 : 0 < QB)
    (hQA : QA * ((x : Rat) + 1) ≤ 1)
    (hQB : QB * ((y : Rat) + 1) ≤ 1) :
    (2 : Rat) * (P * QA * QB * (1 - P)) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) ≤
      (c : Rat) * ((P * QA * (1 - P * QA)) * ((c + y : Nat) : Rat) +
        (P * QB * (1 - P * QB)) * ((c + x : Nat) : Rat)) := by
  -- step 1: Q_A ≤ 1 and Q_B ≤ 1
  have hx1 : (1 : Rat) ≤ (x : Rat) + 1 := by
    have := Rat.natCast_nonneg (a := x); grind
  have hy1 : (1 : Rat) ≤ (y : Rat) + 1 := by
    have := Rat.natCast_nonneg (a := y); grind
  have hQA0le : 0 ≤ QA := Rat.le_of_lt hQA0
  have hQB0le : 0 ≤ QB := Rat.le_of_lt hQB0
  have hQA1 : QA ≤ 1 := by
    have hm := Rat.mul_le_mul_of_nonneg_left hx1 hQA0le
    have h1 : QA * 1 ≤ QA * ((x : Rat) + 1) := by grind
    exact Rat.le_trans (by grind : QA ≤ QA * 1) (Rat.le_trans hm hQA)
  have hQB1 : QB ≤ 1 := by
    have hm := Rat.mul_le_mul_of_nonneg_left hy1 hQB0le
    have h1 : QB * 1 ≤ QB * ((y : Rat) + 1) := by grind
    exact Rat.le_trans (by grind : QB ≤ QB * 1) (Rat.le_trans hm hQB)
  -- step 2: core inequality 2 QA QB a b ≤ c (QA b + QB a)
  have hpair := pair_growth_cleared c x y hc
  have hQAQB0 : 0 ≤ QA * QB := Rat.mul_nonneg hQA0le hQB0le
  have hpair' := Rat.mul_le_mul_of_nonneg_right hpair hQAQB0
  -- hpair' : 2ab * (QA QB) ≤ c((1+y)b + (1+x)a) * (QA QB)
  have hc0 : 0 ≤ (c : Rat) := Rat.natCast_nonneg (a := c)
  have ha0 : 0 ≤ ((c + x : Nat) : Rat) := Rat.natCast_nonneg (a := c + x)
  have hb0 : 0 ≤ ((c + y : Nat) : Rat) := Rat.natCast_nonneg (a := c + y)
  -- upper bound each term of the growth RHS times QA QB
  have hterm1 : (c : Rat) * (((1 + y : Nat) : Rat) * ((c + y : Nat) : Rat)) * (QA * QB) ≤
      (c : Rat) * (QA * ((c + y : Nat) : Rat)) := by
    have hm := Rat.mul_le_mul_of_nonneg_left hQB hc0
    -- hm : c * (QB (1+y)) ≤ c * 1
    -- multiply by QA * b
    have hQAb0 : 0 ≤ QA * ((c + y : Nat) : Rat) := Rat.mul_nonneg hQA0le hb0
    have hm2 := Rat.mul_le_mul_of_nonneg_right hm hQAb0
    grind
  have hterm2 : (c : Rat) * (((1 + x : Nat) : Rat) * ((c + x : Nat) : Rat)) * (QA * QB) ≤
      (c : Rat) * (QB * ((c + x : Nat) : Rat)) := by
    have hm := Rat.mul_le_mul_of_nonneg_left hQA hc0
    have hQBa0 : 0 ≤ QB * ((c + x : Nat) : Rat) := Rat.mul_nonneg hQB0le ha0
    have hm2 := Rat.mul_le_mul_of_nonneg_right hm hQBa0
    grind
  have hsum := rat_add_le_add hterm1 hterm2
  have hstep1 : (2 : Rat) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) * (QA * QB) ≤
      (c : Rat) * (QA * ((c + y : Nat) : Rat) + QB * ((c + x : Nat) : Rat)) := by
    grind
  -- rewrite left as 2 QA QB a b
  have hcore : (2 : Rat) * QA * QB * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) ≤
      (c : Rat) * (QA * ((c + y : Nat) : Rat) + QB * ((c + x : Nat) : Rat)) := by
    grind
  -- step 3: multiply by P*(1-P) ≥ 0 and use d_A, d_B lower bounds
  have h1P : 0 ≤ 1 - P := by rw [Rat.le_iff_sub_nonneg]; grind
  have hPle : 0 ≤ P := Rat.le_of_lt hP0
  have hP1P : 0 ≤ P * (1 - P) := Rat.mul_nonneg hPle h1P
  have hcoreP := Rat.mul_le_mul_of_nonneg_right hcore hP1P
  -- lower bounds on d_A, d_B
  have hPQA_le_P : P * QA ≤ P := by
    have hm := Rat.mul_le_mul_of_nonneg_left hQA1 hPle
    grind
  have hQA_le1 : 0 ≤ 1 - P * QA := by
    rw [← Rat.le_iff_sub_nonneg]
    exact Rat.le_trans hPQA_le_P hP1
  have hdA : P * QA * (1 - P) ≤ P * QA * (1 - P * QA) := by
    have hm := Rat.mul_le_mul_of_nonneg_left (by rw [← Rat.le_iff_sub_nonneg]; exact hPQA_le_P)
      (Rat.mul_nonneg hPle hQA0le)
    grind
  have hPQB_le_P : P * QB ≤ P := by
    have hm := Rat.mul_le_mul_of_nonneg_left hQB1 hPle
    grind
  have hQB_le1 : 0 ≤ 1 - P * QB := by
    rw [← Rat.le_iff_sub_nonneg]
    exact Rat.le_trans hPQB_le_P hP1
  have hdB : P * QB * (1 - P) ≤ P * QB * (1 - P * QB) := by
    have hm := Rat.mul_le_mul_of_nonneg_left (by rw [← Rat.le_iff_sub_nonneg]; exact hPQB_le_P)
      (Rat.mul_nonneg hPle hQB0le)
    grind
  have hdAb0 : 0 ≤ ((c + y : Nat) : Rat) := hb0
  have hda0 : 0 ≤ ((c + x : Nat) : Rat) := ha0
  have hb1 := Rat.mul_le_mul_of_nonneg_right hdA hdAb0
  have hb2 := Rat.mul_le_mul_of_nonneg_right hdB hda0
  have hb3 := Rat.mul_le_mul_of_nonneg_left (rat_add_le_add hb1 hb2) hc0
  -- hcoreP : 2 QA QB a b * (P(1-P)) ≤ c(QA b + QB a) * P(1-P)
  -- hb3 : c(P QA(1-P) b + P QB(1-P) a) ≤ c(dA b + dB a)
  have hmid_eq : (c : Rat) * (QA * ((c + y : Nat) : Rat) + QB * ((c + x : Nat) : Rat)) * (P * (1 - P)) =
      (c : Rat) * ((P * QA * (1 - P)) * ((c + y : Nat) : Rat) +
        (P * QB * (1 - P)) * ((c + x : Nat) : Rat)) := by grind
  have hcoreP2 : (2 : Rat) * (QA * QB * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) * (P * (1 - P)) ≤
      (c : Rat) * ((P * QA * (1 - P)) * ((c + y : Nat) : Rat) +
        (P * QB * (1 - P)) * ((c + x : Nat) : Rat)) := by
    rw [hmid_eq] at hcoreP
    simpa only [Rat.mul_assoc] using hcoreP
  have hL : (2 : Rat) * (P * QA * QB * (1 - P)) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) =
      (2 : Rat) * (QA * QB * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) * (P * (1 - P)) := by
    grind
  rw [hL]
  exact Rat.le_trans hcoreP2 hb3

/-- **Pair certificate (PC), divided form**:
`C_{ij} = c (d_i/a + d_j/b) ≥ 2 K_{ij}`. -/
theorem pair_certificate_divided
    (P QA QB : Rat) (c x y : Nat) (hc : 1 ≤ c)
    (hP0 : 0 < P) (hP1 : P ≤ 1)
    (hQA0 : 0 < QA) (hQB0 : 0 < QB)
    (hQA : QA * ((x : Rat) + 1) ≤ 1)
    (hQB : QB * ((y : Rat) + 1) ≤ 1) :
    (2 : Rat) * (P * QA * QB * (1 - P)) ≤
      (c : Rat) * ((P * QA * (1 - P * QA)) / ((c + x : Nat) : Rat) +
        (P * QB * (1 - P * QB)) / ((c + y : Nat) : Rat)) := by
  have h := pair_certificate_cleared P QA QB c x y hc hP0 hP1 hQA0 hQB0 hQA hQB
  have hapos : 0 < ((c + x : Nat) : Rat) := by
    have hc1r : (1 : Rat) ≤ (c : Rat) := by exact_mod_cast hc
    have hx0 : 0 ≤ (x : Rat) := Rat.natCast_nonneg (a := x)
    have hcast : ((c + x : Nat) : Rat) = (c : Rat) + (x : Rat) := by push_cast; rfl
    rw [hcast]; grind
  have hbpos : 0 < ((c + y : Nat) : Rat) := by
    have hc1r : (1 : Rat) ≤ (c : Rat) := by exact_mod_cast hc
    have hy0 : 0 ≤ (y : Rat) := Rat.natCast_nonneg (a := y)
    have hcast : ((c + y : Nat) : Rat) = (c : Rat) + (y : Rat) := by push_cast; rfl
    rw [hcast]; grind
  have hprodpos : 0 < ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) :=
    Rat.mul_pos hapos hbpos
  have hcomm : (2 : Rat) * (P * QA * QB * (1 - P)) * (((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) ≤
      (c : Rat) * ((P * QA * (1 - P * QA)) * ((c + y : Nat) : Rat) +
        (P * QB * (1 - P * QB)) * ((c + x : Nat) : Rat)) := by
    grind
  have h2 := rat_le_of_mul_le hprodpos hcomm
  -- rewrite RHS of rat_le_of_mul_le to the claimed quotient sum
  have hane : ((c + x : Nat) : Rat) ≠ 0 := Rat.ne_of_gt hapos
  have hbne : ((c + y : Nat) : Rat) ≠ 0 := Rat.ne_of_gt hbpos
  have heq : ((c : Rat) * ((P * QA * (1 - P * QA)) * ((c + y : Nat) : Rat) +
        (P * QB * (1 - P * QB)) * ((c + x : Nat) : Rat))) /
        (((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) =
      (c : Rat) * ((P * QA * (1 - P * QA)) / ((c + x : Nat) : Rat) +
        (P * QB * (1 - P * QB)) / ((c + y : Nat) : Rat)) := by
    rw [rat_div_add_div _ _ _ _ hane hbne]
    rw [rat_mul_div_common]
  rw [heq] at h2
  exact h2

/-! ## Part 3. Exact Gram matrix for k = 2, m = (1,1) -/

/-- The eight cut types `(A, σ)` for two coarse edges (`A` nonempty, signs on `A`). -/
inductive T11 : Type
  | e0p | e0m | e1p | e1m | e01pp | e01pm | e01mp | e01mm
  deriving DecidableEq, Repr

/-- Membership of edge 0 in the cut support `A`. -/
def in0 : T11 → Bool
  | .e0p => true | .e0m => true
  | .e1p => false | .e1m => false
  | .e01pp => true | .e01pm => true | .e01mp => true | .e01mm => true

/-- Membership of edge 1 in the cut support `A`. -/
def in1 : T11 → Bool
  | .e0p => false | .e0m => false
  | .e1p => true | .e1m => true
  | .e01pp => true | .e01pm => true | .e01mp => true | .e01mm => true

/-- Sign on edge 0 (`true = +`), relevant when `in0 = true`. -/
def s0 : T11 → Bool
  | .e0p => true | .e0m => false
  | .e1p => false | .e1m => false
  | .e01pp => true | .e01pm => true | .e01mp => false | .e01mm => false

/-- Sign on edge 1 (`true = +`), relevant when `in1 = true`. -/
def s1 : T11 → Bool
  | .e0p => false | .e0m => false
  | .e1p => true | .e1m => false
  | .e01pp => true | .e01pm => false | .e01mp => true | .e01mm => false

/-- Dyadic edge weight `μ_e = 1/2` for `m_e = 1` (`1` on absence). -/
def pe (b : Bool) : Rat := if b then (1 : Rat) / 2 else 1

/-- `P(A) = ∏_{e ∈ A} 2^{-m_e}` at `m = (1,1)`. -/
def Pw (t : T11) : Rat := pe (in0 t) * pe (in1 t)

/-- `P(A ∪ B)`. -/
def Pun (i j : T11) : Rat := pe (in0 i || in0 j) * pe (in1 i || in1 j)

/-- Sign agreement on the intersection `A ∩ B`. -/
def agree (i j : T11) : Bool :=
  (!in0 i || !in0 j || (s0 i == s0 j)) && (!in1 i || !in1 j || (s1 i == s1 j))

/-- Exact Gram formula (G) §1.2 of the repair report:
`K_{ij} = P(A ∪ B) 1[σ = τ on A ∩ B] - P(A) P(B)`. -/
def K11 (i j : T11) : Rat :=
  (if agree i j then Pun i j else 0) - Pw i * Pw j

/-- Explicit sum over the eight types of `T11`. -/
def sumT11 (f : T11 → Rat) : Rat :=
  f .e0p + f .e0m + f .e1p + f .e1m + f .e01pp + f .e01pm + f .e01mp + f .e01mm

/-- Cross-`A` Gram entry `K_{(e,+),(ef,++)} = 1/8` at `m=(1,1)`, the cross-`A`
counterexample to literal `A`-seam orthogonality. -/
theorem K11_crossA : K11 .e0p .e01pp = (1 : Rat) / 8 := by
  simp only [K11, agree, Pun, Pw, pe, in0, in1, s0, s1]; simp; grind

/-- Same-`A` opposite-sign entry is `-P(A)^2 = -1/4`. -/
theorem K11_e0p_e0m : K11 .e0p .e0m = -(1 : Rat) / 4 := by
  simp only [K11, agree, Pun, Pw, pe, in0, in1, s0, s1]; simp; grind

/-- Disjoint supports give zero. -/
theorem K11_disjoint : K11 .e0p .e1p = 0 := by
  simp only [K11, agree, Pun, Pw, pe, in0, in1, s0, s1]; simp; grind

/-- Diagonal formula `K_{ii} = d_i = P(A_i)(1 - P(A_i))` for all eight types
(`1/4` for single-edge types, `3/16` for two-edge types). -/
theorem K11_diag (i : T11) : K11 i i = Pw i * (1 - Pw i) := by
  cases i <;> simp only [K11, agree, Pun, Pw, pe, in0, in1, s0, s1] <;> simp <;> grind

/-- The full exact rational `8 × 8` Gram matrix at `k=2, m=(1,1)` (row order
`e0p, e0m, e1p, e1m, e01pp, e01pm, e01mp, e01mm`), matching the inherited exact-`Fraction` checks. -/
theorem K11_full_table :
    [K11 .e0p .e0p, K11 .e0p .e0m, K11 .e0p .e1p, K11 .e0p .e1m,
      K11 .e0p .e01pp, K11 .e0p .e01pm, K11 .e0p .e01mp, K11 .e0p .e01mm] =
      [(1 : Rat)/4, -(1 : Rat)/4, 0, 0, (1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8, -(1 : Rat)/8] ∧
    [K11 .e0m .e0p, K11 .e0m .e0m, K11 .e0m .e1p, K11 .e0m .e1m,
      K11 .e0m .e01pp, K11 .e0m .e01pm, K11 .e0m .e01mp, K11 .e0m .e01mm] =
      [-(1 : Rat)/4, (1 : Rat)/4, 0, 0, -(1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8, (1 : Rat)/8] ∧
    [K11 .e1p .e0p, K11 .e1p .e0m, K11 .e1p .e1p, K11 .e1p .e1m,
      K11 .e1p .e01pp, K11 .e1p .e01pm, K11 .e1p .e01mp, K11 .e1p .e01mm] =
      [0, 0, (1 : Rat)/4, -(1 : Rat)/4, (1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8] ∧
    [K11 .e1m .e0p, K11 .e1m .e0m, K11 .e1m .e1p, K11 .e1m .e1m,
      K11 .e1m .e01pp, K11 .e1m .e01pm, K11 .e1m .e01mp, K11 .e1m .e01mm] =
      [0, 0, -(1 : Rat)/4, (1 : Rat)/4, -(1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8] ∧
    [K11 .e01pp .e0p, K11 .e01pp .e0m, K11 .e01pp .e1p, K11 .e01pp .e1m,
      K11 .e01pp .e01pp, K11 .e01pp .e01pm, K11 .e01pp .e01mp, K11 .e01pp .e01mm] =
      [(1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8,
        (3 : Rat)/16, -(1 : Rat)/16, -(1 : Rat)/16, -(1 : Rat)/16] ∧
    [K11 .e01pm .e0p, K11 .e01pm .e0m, K11 .e01pm .e1p, K11 .e01pm .e1m,
      K11 .e01pm .e01pp, K11 .e01pm .e01pm, K11 .e01pm .e01mp, K11 .e01pm .e01mm] =
      [(1 : Rat)/8, -(1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8,
        -(1 : Rat)/16, (3 : Rat)/16, -(1 : Rat)/16, -(1 : Rat)/16] ∧
    [K11 .e01mp .e0p, K11 .e01mp .e0m, K11 .e01mp .e1p, K11 .e01mp .e1m,
      K11 .e01mp .e01pp, K11 .e01mp .e01pm, K11 .e01mp .e01mp, K11 .e01mp .e01mm] =
      [-(1 : Rat)/8, (1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8,
        -(1 : Rat)/16, -(1 : Rat)/16, (3 : Rat)/16, -(1 : Rat)/16] ∧
    [K11 .e01mm .e0p, K11 .e01mm .e0m, K11 .e01mm .e1p, K11 .e01mm .e1m,
      K11 .e01mm .e01pp, K11 .e01mm .e01pm, K11 .e01mm .e01mp, K11 .e01mm .e01mm] =
      [-(1 : Rat)/8, (1 : Rat)/8, -(1 : Rat)/8, (1 : Rat)/8,
        -(1 : Rat)/16, -(1 : Rat)/16, -(1 : Rat)/16, (3 : Rat)/16] := by
  simp only [K11, agree, Pun, Pw, pe, in0, in1, s0, s1]
  simp
  grind

/-! ## Part 4. Sharpness ratio, aligned-pair ratio, and dense-RP evaluation -/

/-- Nonnegative quotient of a nonnegative and a positive rational. -/
theorem rat_div_nonneg' {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  have hbi : 0 < b⁻¹ := (Rat.inv_pos).mpr hb
  exact Rat.mul_nonneg ha (Rat.le_of_lt hbi)

/-- Positive quotient of two positive rationals. -/
theorem rat_div_pos' {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  have hbi : 0 < b⁻¹ := (Rat.inv_pos).mpr hb
  exact Rat.mul_pos ha hbi

/-- Equality of quotients from a cross-multiplied identity and nonzero denominators. -/
theorem rat_div_eq_div (a b c d : Rat) (hb : b ≠ 0) (hd : d ≠ 0) (h : a * d = c * b) :
    a / b = c / d := by
  simp only [Rat.div_def]
  have hb' := Rat.mul_inv_cancel b hb
  have hd' := Rat.mul_inv_cancel d hd
  grind

/-- Quotient subtraction with common denominator. -/
theorem rat_div_sub_div (a b c d : Rat) (hb : b ≠ 0) (hd : d ≠ 0) :
    a / b - c / d = (a * d - c * b) / (b * d) := by
  simp only [Rat.div_def]
  have hb' := Rat.mul_inv_cancel b hb
  have hd' := Rat.mul_inv_cancel d hd
  have hinv : (b * d)⁻¹ = d⁻¹ * b⁻¹ := Rat.inv_mul_rev b d
  rw [hinv]
  grind

theorem pow2_ge_one (n : Nat) : (1 : Rat) ≤ pow2 n := by
  induction n with
  | zero => simp [pow2]
  | succ n ih =>
      show (1 : Rat) ≤ 2 * pow2 n
      have := pow2_pos n
      grind

theorem pow2_ge_two (n : Nat) (hn : 1 ≤ n) : (2 : Rat) ≤ pow2 n := by
  cases n with
  | zero => omega
  | succ k =>
      show (2 : Rat) ≤ 2 * pow2 k
      have h1 := pow2_ge_one k
      have := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
      grind

/-- Single-edge sharpness ratio `(2^m - 2)/(2^m - 1)` written in terms of
`μ = 2^{-m}` (`g = He_m(c_e)` at `n'^3` anchors per sign). -/
def sharpFormula (m : Nat) : Rat := (pow2 m - 2) / (pow2 m - 1)

/-- `(1 - 2μ)/(1 - μ) = (2^m - 2)/(2^m - 1)`, the sharpness formula. -/
theorem sharp_single_edge (m : Nat) (hm : 1 ≤ m) :
    (1 - 2 * invPow2 m) / (1 - invPow2 m) = sharpFormula m := by
  unfold invPow2 sharpFormula
  have hge := pow2_ge_two m hm
  have hpos := pow2_pos m
  have hne1 : pow2 m ≠ 0 := Rat.ne_of_gt hpos
  have hcancel : (pow2 m)⁻¹ * pow2 m = 1 := Rat.inv_mul_cancel (pow2 m) hne1
  have hne2 : pow2 m - 1 ≠ 0 := by grind
  have hne3 : 1 - (pow2 m)⁻¹ ≠ 0 := by grind
  apply rat_div_eq_div _ _ _ _ hne3 hne2
  grind

theorem sharp_lt_one (m : Nat) (hm : 1 ≤ m) : sharpFormula m < 1 := by
  unfold sharpFormula
  have hden : 0 < pow2 m - 1 := by
    have := pow2_ge_two m hm
    grind
  rw [Rat.div_lt_iff hden]
  grind

theorem sharp_nonneg (m : Nat) (hm : 1 ≤ m) : 0 ≤ sharpFormula m := by
  unfold sharpFormula
  apply rat_div_nonneg'
  · have := pow2_ge_two m hm; grind
  · have := pow2_ge_two m hm; grind

/-- Exact monotonicity increment: `sharpFormula (m+1) - sharpFormula m =
2^m / ((2^{m+1}-1)(2^m-1)) > 0`, so the sharpness ratio increases to `1`. -/
theorem sharp_mono (m : Nat) (hm : 1 ≤ m) :
    sharpFormula m + pow2 m / ((pow2 (m + 1) - 1) * (pow2 m - 1)) = sharpFormula (m + 1) := by
  have hge := pow2_ge_two m hm
  have hpos := pow2_pos m
  have hne1 : pow2 m - 1 ≠ 0 := by grind
  have hne2 : pow2 (m + 1) - 1 ≠ 0 := by
    show 2 * pow2 m - 1 ≠ 0
    grind
  have h2 : sharpFormula (m + 1) - sharpFormula m =
      pow2 m / ((pow2 (m + 1) - 1) * (pow2 m - 1)) := by
    unfold sharpFormula
    rw [rat_div_sub_div _ _ _ _ hne2 hne1]
    have hden : (pow2 (m + 1) - 1) * (pow2 m - 1) ≠ 0 := by
      have hpos1 : 0 < pow2 m - 1 := by grind
      have hpos2 : 0 < pow2 (m + 1) - 1 := by
        show 0 < 2 * pow2 m - 1
        grind
      exact Rat.ne_of_gt (Rat.mul_pos hpos2 hpos1)
    apply rat_div_eq_div _ _ _ _ hden hden
    simp only [pow2]
    grind
  rw [← h2]
  grind

theorem sharp_values :
    sharpFormula 1 = 0 ∧ sharpFormula 2 = (2 : Rat) / 3 ∧ sharpFormula 3 = (6 : Rat) / 7 ∧
    sharpFormula 4 = (14 : Rat) / 15 ∧ sharpFormula 10 = (1022 : Rat) / 1023 ∧
    sharpFormula 14 = (16382 : Rat) / 16383 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (simp [sharpFormula, pow2, Rat.div_def]; grind)

/-- Aligned-pair ratio `2(1 - 2/n')^2 / (3 + 10/n')` (erratum to the
`C=2` claim: limit `2/3`, values `1/11, 4/21, 9/34` at `n'=4,6,8`). -/
def alignedRatio (n : Rat) : Rat := 2 * (1 - 2 / n) * (1 - 2 / n) / (3 + 10 / n)

theorem alignedRatio_vals :
    alignedRatio 4 = (1 : Rat) / 11 ∧ alignedRatio 6 = (4 : Rat) / 21 ∧
    alignedRatio 8 = (9 : Rat) / 34 := by
  unfold alignedRatio
  simp only [Rat.div_def]
  grind

theorem alignedRatio_diff (n : Rat) (hn : n ≠ 0) (hd : 3 + 10 / n ≠ 0) :
    alignedRatio n - (2 : Rat) / 3 = (24 - 44 * n) / (3 * n * (3 * n + 10)) := by
  unfold alignedRatio
  simp only [Rat.div_def] at hd ⊢
  have h1 := Rat.mul_inv_cancel n hn
  have h2 := Rat.mul_inv_cancel (3 + 10 * n⁻¹) hd
  grind

/-- Dense restricted-product Gaussian counterexample evaluation at `N=16, V=1, M=16`:
`R_coh = 3M(N-V)/(3N-V) = 720/47`. -/
theorem denseRP_16_1_16 :
    (3 * 16 * (16 - 1)) / (3 * 16 - 1) = (720 : Rat) / 47 := by
  simp only [Rat.div_def]
  grind

/-! ## Part 5. Quantifier-free quadratic certificate for k = 2, m = (1,1) -/

/-- Diagonal values `d_i = P(A_i)(1 - P(A_i))` at `m=(1,1)`. -/
def dT (i : T11) : Rat :=
  match i with
  | .e0p => (1 : Rat)/4 | .e0m => (1 : Rat)/4 | .e1p => (1 : Rat)/4 | .e1m => (1 : Rat)/4
  | .e01pp => (3 : Rat)/16 | .e01pm => (3 : Rat)/16 | .e01mp => (3 : Rat)/16 | .e01mm => (3 : Rat)/16

/-- Capacity slack at cut edge/sign (cap0p). -/
def cap0p (u : T11 → Rat) : Rat := 1 - (u .e0p + u .e01pp + u .e01pm)

/-- Capacity slack at cut edge/sign (cap0m). -/
def cap0m (u : T11 → Rat) : Rat := 1 - (u .e0m + u .e01mp + u .e01mm)

/-- Capacity slack at cut edge/sign (cap1p). -/
def cap1p (u : T11 → Rat) : Rat := 1 - (u .e1p + u .e01pp + u .e01mp)

/-- Capacity slack at cut edge/sign (cap1m). -/
def cap1m (u : T11 → Rat) : Rat := 1 - (u .e1m + u .e01pm + u .e01mm)

/-- Nonnegative input `0 ≤ a`, `0 ≤ x`, `0 ≤ y` gives `0 ≤ a x y`. -/
theorem nonneg_three {a x y : Rat} (ha : 0 ≤ a) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ a * x * y := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg ha hx) hy
  grind

/-- Per-type capacity-slack contribution `(d_i/|A_i|) u_i Σ_{e∈A_i} cap_{e,σ_i(e)}`. -/
def edgeSlack (u : T11 → Rat) : T11 → Rat
  | .e0p => (1 : Rat)/4 * u .e0p * cap0p u
  | .e0m => (1 : Rat)/4 * u .e0m * cap0m u
  | .e1p => (1 : Rat)/4 * u .e1p * cap1p u
  | .e1m => (1 : Rat)/4 * u .e1m * cap1m u
  | .e01pp => (3 : Rat)/32 * u .e01pp * (cap0p u + cap1p u)
  | .e01pm => (3 : Rat)/32 * u .e01pm * (cap0p u + cap1m u)
  | .e01mp => (3 : Rat)/32 * u .e01mp * (cap0m u + cap1p u)
  | .e01mm => (3 : Rat)/32 * u .e01mm * (cap0m u + cap1m u)

/-- Pair-margin contribution `Σ_{i<j} (C_ij - 2 K_ij) u_i u_j` (zero margins omitted). -/
def pairSlack (u : T11 → Rat) : Rat :=
  ((1 : Rat)/2) * u .e0p * u .e0m + ((3 : Rat)/32) * u .e0p * u .e01pp +
    ((3 : Rat)/32) * u .e0p * u .e01pm + ((1 : Rat)/4) * u .e0p * u .e01mp +
    ((1 : Rat)/4) * u .e0p * u .e01mm + ((1 : Rat)/4) * u .e0m * u .e01pp +
    ((1 : Rat)/4) * u .e0m * u .e01pm + ((3 : Rat)/32) * u .e0m * u .e01mp +
    ((3 : Rat)/32) * u .e0m * u .e01mm + ((1 : Rat)/2) * u .e1p * u .e1m +
    ((3 : Rat)/32) * u .e1p * u .e01pp + ((1 : Rat)/4) * u .e1p * u .e01pm +
    ((3 : Rat)/32) * u .e1p * u .e01mp + ((1 : Rat)/4) * u .e1p * u .e01mm +
    ((1 : Rat)/4) * u .e1m * u .e01pp + ((3 : Rat)/32) * u .e1m * u .e01pm +
    ((1 : Rat)/4) * u .e1m * u .e01mp + ((3 : Rat)/32) * u .e1m * u .e01mm +
    ((5 : Rat)/16) * u .e01pp * u .e01pm + ((5 : Rat)/16) * u .e01pp * u .e01mp +
    ((1 : Rat)/8) * u .e01pp * u .e01mm + ((1 : Rat)/8) * u .e01pm * u .e01mp +
    ((5 : Rat)/16) * u .e01pm * u .e01mm + ((5 : Rat)/16) * u .e01mp * u .e01mm

/-- **Exact slack decomposition** (finite-sum assembly, k=2, m=(1,1)):
`Σ_i d_i u_i - Σ_{i,j} K_ij u_i u_j = Σ_i (edgeSlack u i) + pairSlack u`. -/
theorem K11_quadratic_decomp (u : T11 → Rat) :
    sumT11 (fun i => u i * dT i) -
      sumT11 (fun i => sumT11 (fun j => u i * K11 i j * u j)) =
    sumT11 (fun i => edgeSlack u i) + pairSlack u := by
  simp only [sumT11, edgeSlack, pairSlack, cap0p, cap0m, cap1p, cap1m, dT, K11,
    agree, Pun, Pw, pe, in0, in1, s0, s1]
  simp
  grind

/-- Every edge-slack and pair-slack summand is nonnegative under the capacity
constraints and `u ≥ 0`; hence `u^T K u ≤ Σ_i u_i d_i` ((R)+(PC)). -/
theorem K11_quadratic_le (u : T11 → Rat)
    (hu : ∀ i, 0 ≤ u i)
    (h0p : u .e0p + u .e01pp + u .e01pm ≤ 1)
    (h0m : u .e0m + u .e01mp + u .e01mm ≤ 1)
    (h1p : u .e1p + u .e01pp + u .e01mp ≤ 1)
    (h1m : u .e1m + u .e01pm + u .e01mm ≤ 1) :
    sumT11 (fun i => sumT11 (fun j => u i * K11 i j * u j)) ≤
      sumT11 (fun i => u i * dT i) := by
  have hc0p : 0 ≤ cap0p u := by rw [cap0p, ← Rat.le_iff_sub_nonneg]; exact h0p
  have hc0m : 0 ≤ cap0m u := by rw [cap0m, ← Rat.le_iff_sub_nonneg]; exact h0m
  have hc1p : 0 ≤ cap1p u := by rw [cap1p, ← Rat.le_iff_sub_nonneg]; exact h1p
  have hc1m : 0 ≤ cap1m u := by rw [cap1m, ← Rat.le_iff_sub_nonneg]; exact h1m
  have h_e0p : 0 ≤ edgeSlack u .e0p := by
    simp only [edgeSlack]
    exact nonneg_three (by grind : (0:Rat) ≤ (1:Rat)/4) (hu .e0p) hc0p
  have h_e0m : 0 ≤ edgeSlack u .e0m := by
    simp only [edgeSlack]
    exact nonneg_three (by grind : (0:Rat) ≤ (1:Rat)/4) (hu .e0m) hc0m
  have h_e1p : 0 ≤ edgeSlack u .e1p := by
    simp only [edgeSlack]
    exact nonneg_three (by grind : (0:Rat) ≤ (1:Rat)/4) (hu .e1p) hc1p
  have h_e1m : 0 ≤ edgeSlack u .e1m := by
    simp only [edgeSlack]
    exact nonneg_three (by grind : (0:Rat) ≤ (1:Rat)/4) (hu .e1m) hc1m
  have h_e01pp : 0 ≤ edgeSlack u .e01pp := by
    simp only [edgeSlack]
    have hcap : 0 ≤ cap0p u + cap1p u := Rat.add_nonneg hc0p hc1p
    exact nonneg_three (by grind : (0:Rat) ≤ (3:Rat)/32) (hu .e01pp) hcap
  have h_e01pm : 0 ≤ edgeSlack u .e01pm := by
    simp only [edgeSlack]
    have hcap : 0 ≤ cap0p u + cap1m u := Rat.add_nonneg hc0p hc1m
    exact nonneg_three (by grind : (0:Rat) ≤ (3:Rat)/32) (hu .e01pm) hcap
  have h_e01mp : 0 ≤ edgeSlack u .e01mp := by
    simp only [edgeSlack]
    have hcap : 0 ≤ cap0m u + cap1p u := Rat.add_nonneg hc0m hc1p
    exact nonneg_three (by grind : (0:Rat) ≤ (3:Rat)/32) (hu .e01mp) hcap
  have h_e01mm : 0 ≤ edgeSlack u .e01mm := by
    simp only [edgeSlack]
    have hcap : 0 ≤ cap0m u + cap1m u := Rat.add_nonneg hc0m hc1m
    exact nonneg_three (by grind : (0:Rat) ≤ (3:Rat)/32) (hu .e01mm) hcap
  have hp_e0p_e0m : 0 ≤ ((1 : Rat)/2) * u .e0p * u .e0m := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/2)) (hu .e0p) (hu .e0m)
  have hp_e0p_e01pp : 0 ≤ ((3 : Rat)/32) * u .e0p * u .e01pp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e0p) (hu .e01pp)
  have hp_e0p_e01pm : 0 ≤ ((3 : Rat)/32) * u .e0p * u .e01pm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e0p) (hu .e01pm)
  have hp_e0p_e01mp : 0 ≤ ((1 : Rat)/4) * u .e0p * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e0p) (hu .e01mp)
  have hp_e0p_e01mm : 0 ≤ ((1 : Rat)/4) * u .e0p * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e0p) (hu .e01mm)
  have hp_e0m_e01pp : 0 ≤ ((1 : Rat)/4) * u .e0m * u .e01pp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e0m) (hu .e01pp)
  have hp_e0m_e01pm : 0 ≤ ((1 : Rat)/4) * u .e0m * u .e01pm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e0m) (hu .e01pm)
  have hp_e0m_e01mp : 0 ≤ ((3 : Rat)/32) * u .e0m * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e0m) (hu .e01mp)
  have hp_e0m_e01mm : 0 ≤ ((3 : Rat)/32) * u .e0m * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e0m) (hu .e01mm)
  have hp_e1p_e1m : 0 ≤ ((1 : Rat)/2) * u .e1p * u .e1m := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/2)) (hu .e1p) (hu .e1m)
  have hp_e1p_e01pp : 0 ≤ ((3 : Rat)/32) * u .e1p * u .e01pp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e1p) (hu .e01pp)
  have hp_e1p_e01pm : 0 ≤ ((1 : Rat)/4) * u .e1p * u .e01pm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e1p) (hu .e01pm)
  have hp_e1p_e01mp : 0 ≤ ((3 : Rat)/32) * u .e1p * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e1p) (hu .e01mp)
  have hp_e1p_e01mm : 0 ≤ ((1 : Rat)/4) * u .e1p * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e1p) (hu .e01mm)
  have hp_e1m_e01pp : 0 ≤ ((1 : Rat)/4) * u .e1m * u .e01pp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e1m) (hu .e01pp)
  have hp_e1m_e01pm : 0 ≤ ((3 : Rat)/32) * u .e1m * u .e01pm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e1m) (hu .e01pm)
  have hp_e1m_e01mp : 0 ≤ ((1 : Rat)/4) * u .e1m * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/4)) (hu .e1m) (hu .e01mp)
  have hp_e1m_e01mm : 0 ≤ ((3 : Rat)/32) * u .e1m * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((3 : Rat)/32)) (hu .e1m) (hu .e01mm)
  have hp_e01pp_e01pm : 0 ≤ ((5 : Rat)/16) * u .e01pp * u .e01pm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((5 : Rat)/16)) (hu .e01pp) (hu .e01pm)
  have hp_e01pp_e01mp : 0 ≤ ((5 : Rat)/16) * u .e01pp * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((5 : Rat)/16)) (hu .e01pp) (hu .e01mp)
  have hp_e01pp_e01mm : 0 ≤ ((1 : Rat)/8) * u .e01pp * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/8)) (hu .e01pp) (hu .e01mm)
  have hp_e01pm_e01mp : 0 ≤ ((1 : Rat)/8) * u .e01pm * u .e01mp := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((1 : Rat)/8)) (hu .e01pm) (hu .e01mp)
  have hp_e01pm_e01mm : 0 ≤ ((5 : Rat)/16) * u .e01pm * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((5 : Rat)/16)) (hu .e01pm) (hu .e01mm)
  have hp_e01mp_e01mm : 0 ≤ ((5 : Rat)/16) * u .e01mp * u .e01mm := by
    exact nonneg_three (by grind : (0:Rat) ≤ ((5 : Rat)/16)) (hu .e01mp) (hu .e01mm)
  -- assemble: every summand of `sumT11 (edgeSlack u) + pairSlack u` is nonnegative
  have hedge : 0 ≤ sumT11 (fun i => edgeSlack u i) := by
    simp only [sumT11]
    repeat apply Rat.add_nonneg
    all_goals assumption
  have hpair : 0 ≤ pairSlack u := by
    simp only [pairSlack]
    repeat apply Rat.add_nonneg
    all_goals assumption
  have hsum : 0 ≤ sumT11 (fun i => edgeSlack u i) + pairSlack u := Rat.add_nonneg hedge hpair
  have hid := K11_quadratic_decomp u
  rw [Rat.le_iff_sub_nonneg, hid]
  exact hsum

end YM.CoherenceCore
