import Init

/-!
# report-385 referee core (Lean 4, `import Init` only, no Mathlib, no `sorry`, no `axiom`, no `native_decide`)

Kernel-checked adversarial-referee formalization for report:

1. `two_pow_ge`: the elementary exponential bound `2^n >= 1 + n` over `Rat`.
2. `poly_core`: the exact sum-of-squares identity
   `c(c+y)(1+y) + c(c+x)(1+x) - 2(c+x)(c+y) = (x-y)^2 + (c-1)(c(x+y)+x^2+y^2) >= 0`
   for integers `c >= 1`, `x,y >= 0`.
3. `cross_bound`: the capacity/power cross-multiplied inequality
   `c(Q_A(c+y) + Q_B(c+x)) >= 2 Q_A Q_B (c+x)(c+y)` under `Q_A(1+x)<=1`, `Q_B(1+y)<=1`.
4. `pair_numer_bound` and `pair_certificate`: the full report-222 pair certificate (PC)
   `c ( d_A/(c+x) + d_B/(c+y) ) >= 2 K_AB` for compatible overlapping cut types,
   with `d_A = P Q_A (1-P Q_A)`, `K_AB = P Q_A Q_B (1-P)`.
5. Kernel-checked `decide` replacements for the three report-117 theorems that were
   proved by `native_decide` (which injects nonstandard native_decide axioms).

The remaining product-Gaussian assembly (capacity double-counting + quadratic
form summation) is checked independently in Python and in the referee report;
no measure-theoretic content is claimed here.
-/

set_option maxHeartbeats 800000

namespace YM.W38_385

/-! Basic rational helper lemmas (Lean core only). -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_zero]; grind
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_nonneg_of_mul_nonneg {x d : Rat} (hd : 0 < d) (h : 0 ≤ x * d) : 0 ≤ x := by
  rcases Rat.nonneg_total x with hx | hx
  · exact hx
  · have hneg : 0 ≤ -(x * d) := by
      have h1 := Rat.mul_nonneg hx (Rat.le_of_lt hd)
      grind
    have hz : x * d = 0 := Rat.le_antisymm (by grind) h
    rcases Rat.mul_eq_zero.mp hz with hx0 | hd0
    · rw [hx0]; grind
    · grind

theorem two_pow_ge (n : Nat) : (2 : Rat) ^ n ≥ 1 + (n : Rat) := by
  induction n with
  | zero =>
    rw [Rat.pow_zero]
    grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have hcast : ((n + 1 : Nat) : Rat) = (n : Rat) + 1 := by grind
    rw [hcast]
    have h2 : (2 : Rat) * (2 ^ n) ≥ 2 * (1 + (n : Rat)) :=
      Rat.mul_le_mul_of_nonneg_left ih (by decide)
    have hstep : (2 : Rat) * (1 + (n : Rat)) ≥ 1 + ((n : Rat) + 1) := by grind
    grind

theorem poly_core (c x y : Nat) (hc : 1 ≤ c) :
    (2 : Rat) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)
      ≤ (c : Rat) * ((c + y : Nat) : Rat) * (1 + (y : Rat))
        + (c : Rat) * ((c + x : Nat) : Rat) * (1 + (x : Rat)) := by
  have hcx : ((c + x : Nat) : Rat) = (c : Rat) + (x : Rat) := by grind
  have hcy : ((c + y : Nat) : Rat) = (c : Rat) + (y : Rat) := by grind
  rw [hcx, hcy]
  have hc1 : (1 : Rat) ≤ (c : Rat) := by exact_mod_cast hc
  have hx0 : (0 : Rat) ≤ (x : Rat) := by exact_mod_cast Nat.zero_le x
  have hy0 : (0 : Rat) ≤ (y : Rat) := by exact_mod_cast Nat.zero_le y
  have hdiff : (c : Rat) * ((c : Rat) + (y : Rat)) * (1 + (y : Rat))
        + (c : Rat) * ((c : Rat) + (x : Rat)) * (1 + (x : Rat))
        - 2 * ((c : Rat) + (x : Rat)) * ((c : Rat) + (y : Rat))
      = ((x : Rat) - (y : Rat))^2
        + ((c : Rat) - 1) * ((c : Rat) * ((x : Rat) + (y : Rat)) + (x : Rat)^2 + (y : Rat)^2) := by grind
  have hsq : 0 ≤ ((x : Rat) - (y : Rat))^2 := rat_sq_nonneg _
  have hcm : 0 ≤ (c : Rat) - 1 := by grind
  have hx2 : 0 ≤ (x : Rat)^2 := rat_sq_nonneg _
  have hy2 : 0 ≤ (y : Rat)^2 := rat_sq_nonneg _
  have hsum : 0 ≤ (c : Rat) * ((x : Rat) + (y : Rat)) + (x : Rat)^2 + (y : Rat)^2 := by
    have hxy : 0 ≤ (x : Rat) + (y : Rat) := Rat.add_nonneg hx0 hy0
    have hm : 0 ≤ (c : Rat) * ((x : Rat) + (y : Rat)) := Rat.mul_nonneg (by grind) hxy
    grind
  have hprod : 0 ≤ ((c : Rat) - 1) * ((c : Rat) * ((x : Rat) + (y : Rat)) + (x : Rat)^2 + (y : Rat)^2) :=
    Rat.mul_nonneg hcm hsum
  have hnonneg : 0 ≤ ((x : Rat) - (y : Rat))^2
        + ((c : Rat) - 1) * ((c : Rat) * ((x : Rat) + (y : Rat)) + (x : Rat)^2 + (y : Rat)^2) :=
    Rat.add_nonneg hsq hprod
  grind

/-- Core cross-multiplied bound: under `QA*(1+x) <= 1`, `QB*(1+y) <= 1`,
`c*(QA*(c+y)+QB*(c+x)) >= 2*QA*QB*(c+x)*(c+y)`. -/
theorem cross_bound (c x y : Nat) (hc : 1 ≤ c) (QA QB : Rat)
    (hQA0 : 0 ≤ QA) (hQB0 : 0 ≤ QB)
    (hQAx : QA * (1 + (x : Rat)) ≤ 1) (hQBy : QB * (1 + (y : Rat)) ≤ 1) :
    (c : Rat) * (QA * ((c + y : Nat) : Rat) + QB * ((c + x : Nat) : Rat))
      ≥ 2 * QA * QB * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) := by
  have hcx : ((c + x : Nat) : Rat) = (c : Rat) + (x : Rat) := by grind
  have hcy : ((c + y : Nat) : Rat) = (c : Rat) + (y : Rat) := by grind
  have hc0 : (0 : Rat) ≤ (c : Rat) := by exact_mod_cast Nat.zero_le c
  have hx0 : (0 : Rat) ≤ (x : Rat) := by exact_mod_cast Nat.zero_le x
  have hy0 : (0 : Rat) ≤ (y : Rat) := by exact_mod_cast Nat.zero_le y
  have hb0 : (0 : Rat) ≤ (c : Rat) + (y : Rat) := Rat.add_nonneg hc0 hy0
  have ha0 : (0 : Rat) ≤ (c : Rat) + (x : Rat) := Rat.add_nonneg hc0 hx0
  have hp := poly_core c x y hc
  rw [hcx, hcy] at hp ⊢
  have hQAQB : 0 ≤ QA * QB := Rat.mul_nonneg hQA0 hQB0
  have hb1 : QA * QB * (1 + (y : Rat)) ≤ QA := by
    have := Rat.mul_le_mul_of_nonneg_right hQBy hQA0
    grind
  have ha1 : QA * QB * (1 + (x : Rat)) ≤ QB := by
    have h := Rat.mul_le_mul_of_nonneg_left hQAx hQB0
    grind
  have hterm1 : (c : Rat) * ((c : Rat) + (y : Rat)) * (QA * QB * (1 + (y : Rat)))
      ≤ (c : Rat) * ((c : Rat) + (y : Rat)) * QA :=
    Rat.mul_le_mul_of_nonneg_left hb1 (Rat.mul_nonneg hc0 hb0)
  have hterm2 : (c : Rat) * ((c : Rat) + (x : Rat)) * (QA * QB * (1 + (x : Rat)))
      ≤ (c : Rat) * ((c : Rat) + (x : Rat)) * QB :=
    Rat.mul_le_mul_of_nonneg_left ha1 (Rat.mul_nonneg hc0 ha0)
  have hsum : 2 * (QA * QB) * ((c : Rat) + (x : Rat)) * ((c : Rat) + (y : Rat))
      ≤ (c : Rat) * ((c : Rat) + (y : Rat)) * QA
        + (c : Rat) * ((c : Rat) + (x : Rat)) * QB := by
    calc 2 * (QA * QB) * ((c : Rat) + (x : Rat)) * ((c : Rat) + (y : Rat))
        = (QA * QB) * (2 * ((c : Rat) + (x : Rat)) * ((c : Rat) + (y : Rat))) := by grind
      _ ≤ (QA * QB) * ((c : Rat) * ((c : Rat) + (y : Rat)) * (1 + (y : Rat))
            + (c : Rat) * ((c : Rat) + (x : Rat)) * (1 + (x : Rat))) :=
          Rat.mul_le_mul_of_nonneg_left hp hQAQB
      _ = (c : Rat) * ((c : Rat) + (y : Rat)) * (QA * QB * (1 + (y : Rat)))
            + (c : Rat) * ((c : Rat) + (x : Rat)) * (QA * QB * (1 + (x : Rat))) := by grind
      _ ≤ (c : Rat) * ((c : Rat) + (y : Rat)) * QA
            + (c : Rat) * ((c : Rat) + (x : Rat)) * QB := by grind
  grind

/-- The report-222 pair certificate in cross-multiplied polynomial form. -/
theorem pair_numer_bound (c x y : Nat) (hc : 1 ≤ c) (P QA QB : Rat)
    (hP0 : 0 ≤ P) (hP1 : P ≤ 1)
    (hQA0 : 0 ≤ QA) (hQB0 : 0 ≤ QB)
    (hQA1 : QA ≤ 1) (hQB1 : QB ≤ 1)
    (hQAx : QA * (2 : Rat) ^ x ≤ 1) (hQBy : QB * (2 : Rat) ^ y ≤ 1) :
    2 * P * QA * QB * (1 - P) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)
      ≤ (c : Rat) * (P * QA * (1 - P * QA) * ((c + y : Nat) : Rat)
          + P * QB * (1 - P * QB) * ((c + x : Nat) : Rat)) := by
  have ha0 : (0 : Rat) ≤ ((c + x : Nat) : Rat) := by exact_mod_cast Nat.zero_le (c+x)
  have hb0 : (0 : Rat) ≤ ((c + y : Nat) : Rat) := by exact_mod_cast Nat.zero_le (c+y)
  have hc0 : (0 : Rat) ≤ (c : Rat) := by exact_mod_cast Nat.zero_le c
  have hx0 : (0 : Rat) ≤ (x : Rat) := by exact_mod_cast Nat.zero_le x
  have hy0 : (0 : Rat) ≤ (y : Rat) := by exact_mod_cast Nat.zero_le y
  have hpowx : (1 + (x : Rat)) ≤ (2 : Rat) ^ x := two_pow_ge x
  have hpowy : (1 + (y : Rat)) ≤ (2 : Rat) ^ y := two_pow_ge y
  have hQAx' : QA * (1 + (x : Rat)) ≤ 1 := by
    have h := Rat.mul_le_mul_of_nonneg_left hpowx hQA0
    grind
  have hQBy' : QB * (1 + (y : Rat)) ≤ 1 := by
    have h := Rat.mul_le_mul_of_nonneg_left hpowy hQB0
    grind
  have hcb := cross_bound c x y hc QA QB hQA0 hQB0 hQAx' hQBy'
  -- monotonicity of 1 - P*QA vs 1 - P
  have hPQA_le : P * QA ≤ P := by
    have h := Rat.mul_le_mul_of_nonneg_left hQA1 hP0
    grind
  have hPQB_le : P * QB ≤ P := by
    have h := Rat.mul_le_mul_of_nonneg_left hQB1 hP0
    grind
  have h1a : 1 - P ≤ 1 - P * QA := by grind
  have h1b : 1 - P ≤ 1 - P * QB := by grind
  have hPQAn : 0 ≤ P * QA := Rat.mul_nonneg hP0 hQA0
  have hPQBn : 0 ≤ P * QB := Rat.mul_nonneg hP0 hQB0
  have hA : P * QA * (1 - P) ≤ P * QA * (1 - P * QA) :=
    Rat.mul_le_mul_of_nonneg_left h1a hPQAn
  have hB : P * QB * (1 - P) ≤ P * QB * (1 - P * QB) :=
    Rat.mul_le_mul_of_nonneg_left h1b hPQBn
  have hAb : P * QA * (1 - P) * ((c + y : Nat) : Rat)
      ≤ P * QA * (1 - P * QA) * ((c + y : Nat) : Rat) :=
    Rat.mul_le_mul_of_nonneg_right hA hb0
  have hBa : P * QB * (1 - P) * ((c + x : Nat) : Rat)
      ≤ P * QB * (1 - P * QB) * ((c + x : Nat) : Rat) :=
    Rat.mul_le_mul_of_nonneg_right hB ha0
  have hsum : P * QA * (1 - P) * ((c + y : Nat) : Rat)
        + P * QB * (1 - P) * ((c + x : Nat) : Rat)
      ≤ P * QA * (1 - P * QA) * ((c + y : Nat) : Rat)
        + P * QB * (1 - P * QB) * ((c + x : Nat) : Rat) := by grind
  have hcsum := Rat.mul_le_mul_of_nonneg_left hsum hc0
  have hP1P : 0 ≤ P * (1 - P) := Rat.mul_nonneg hP0 (by grind)
  have hcross := Rat.mul_le_mul_of_nonneg_left hcb hP1P
  calc 2 * P * QA * QB * (1 - P) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)
      = P * (1 - P) * (2 * QA * QB * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) := by grind
    _ ≤ P * (1 - P) * ((c : Rat) * (QA * ((c + y : Nat) : Rat) + QB * ((c + x : Nat) : Rat))) := hcross
    _ = (c : Rat) * (P * QA * (1 - P) * ((c + y : Nat) : Rat)
          + P * QB * (1 - P) * ((c + x : Nat) : Rat)) := by grind
    _ ≤ (c : Rat) * (P * QA * (1 - P * QA) * ((c + y : Nat) : Rat)
          + P * QB * (1 - P * QB) * ((c + x : Nat) : Rat)) := hcsum

/-- Full pair certificate (PC) of report-222 in division form. -/
theorem pair_certificate (c x y : Nat) (hc : 1 ≤ c) (P QA QB : Rat)
    (hP0 : 0 ≤ P) (hP1 : P ≤ 1)
    (hQA0 : 0 ≤ QA) (hQB0 : 0 ≤ QB)
    (hQA1 : QA ≤ 1) (hQB1 : QB ≤ 1)
    (hQAx : QA * (2 : Rat) ^ x ≤ 1) (hQBy : QB * (2 : Rat) ^ y ≤ 1) :
    (c : Rat) * ((P * QA * (1 - P * QA)) / ((c + x : Nat) : Rat)
        + (P * QB * (1 - P * QB)) / ((c + y : Nat) : Rat))
      ≥ 2 * (P * QA * QB * (1 - P)) := by
  have hcx0 : (0 : Rat) < ((c + x : Nat) : Rat) := by
    have : 0 < c + x := by omega
    exact_mod_cast this
  have hcy0 : (0 : Rat) < ((c + y : Nat) : Rat) := by
    have : 0 < c + y := by omega
    exact_mod_cast this
  have hab : 0 < ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) := Rat.mul_pos hcx0 hcy0
  have hN := pair_numer_bound c x y hc P QA QB hP0 hP1 hQA0 hQB0 hQA1 hQB1 hQAx hQBy
  have hDmul : (0 : Rat) ≤ ((c : Rat) * ((P * QA * (1 - P * QA)) / ((c + x : Nat) : Rat)
        + (P * QB * (1 - P * QB)) / ((c + y : Nat) : Rat))
      - 2 * (P * QA * QB * (1 - P))) * (((c + x : Nat) : Rat) * ((c + y : Nat) : Rat)) := by
    have heq : ((c : Rat) * ((P * QA * (1 - P * QA)) / ((c + x : Nat) : Rat)
        + (P * QB * (1 - P * QB)) / ((c + y : Nat) : Rat))
      - 2 * (P * QA * QB * (1 - P))) * (((c + x : Nat) : Rat) * ((c + y : Nat) : Rat))
      = (c : Rat) * (P * QA * (1 - P * QA) * ((c + y : Nat) : Rat)
          + P * QB * (1 - P * QB) * ((c + x : Nat) : Rat))
        - 2 * P * QA * QB * (1 - P) * ((c + x : Nat) : Rat) * ((c + y : Nat) : Rat) := by
      have hxa : ((c + x : Nat) : Rat) ≠ 0 := by grind
      have hyb : ((c + y : Nat) : Rat) ≠ 0 := by grind
      simp only [Rat.div_def]
      grind
    rw [heq]
    grind
  have hD := rat_nonneg_of_mul_nonneg hab hDmul
  grind

/-- report-117 kernel-checked repair: the same three finite arithmetic facts are
provable by pure kernel `decide` (no `native_decide`, hence no extra axioms). -/
def fact385 : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact385 n

def cubeFamily385 (k : Nat) : Nat := 12 * (fact385 k) ^ 12 * (fact385 (k - 1)) ^ 6

theorem tripled_cube_counterexample_B_kernel :
    12 * (6 * 3 * 2 ^ 5) * 6 ^ 12 = 15045919506432 ∧
    15045919506432 > 3 * 5 ^ 17 := by decide

theorem cubeFamily_k4_kernel :
    cubeFamily385 4 = 20446719959719867318272 ∧
    cubeFamily385 4 > 3 * 5 ^ 23 := by decide

theorem cubeFamily_k5_k7_kernel :
    cubeFamily385 5 > 3 * 5 ^ 29 ∧
    cubeFamily385 6 > 3 * 5 ^ 35 ∧
    cubeFamily385 7 > 3 * 5 ^ 41 := by decide

/-- Concrete report-163/report-222 cross-`A` Gram entry at `mu=1/2`:
`K_{e+, ef++} = P(A u B) - P(A)P(B) = 1/4 - 1/8 = 1/8`, and the pair
certificate margin at `c=1, x=0, y=1, P=1/2, Q_A=1, Q_B=1/2`:
`C = 1/4 + 3/32 = 11/32 >= 2K = 1/4`. -/
theorem cross_A_gram_and_certificate_concrete :
    (1 : Rat) / 4 - (1 : Rat) / 2 * ((1 : Rat) / 4) = 1 / 8 ∧
    (1 : Rat) * (((1 : Rat) / 2) * 1 * (1 - (1 : Rat) / 2 * 1) / 1
        + ((1 : Rat) / 2) * ((1 : Rat) / 2) * (1 - (1 : Rat) / 2 * ((1 : Rat) / 2)) / 2)
      ≥ 2 * ((1 : Rat) / 2 * 1 * ((1 : Rat) / 2) * (1 - (1 : Rat) / 2)) := by
  constructor <;> grind

/-- Sharpness at `m=2`: single-edge ratio `(2^m-2)/(2^m-1) = 2/3`. -/
theorem sharpness_m2 : ((2 : Rat) ^ 2 - 2) / ((2 : Rat) ^ 2 - 1) = 2 / 3 := by
  grind

end YM.W38_385
