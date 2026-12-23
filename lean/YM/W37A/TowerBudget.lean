import Init

/-!
# YM.report.TowerBudget

Standalone rational cores bridging the SDPI/Gram transfer budget to the
consumer tower and the margin-scale optimization.

Self-contained over Lean's core `Rat` (no Mathlib, no extra axioms).

Contents:
* `rsum`, `rprod`: finite rational sum/product telescopes.
* `rprod_mul_one_sub_le_one` and `rprod_le_inv`: for nonnegative excesses
  `a_j`, `∏_{j<k}(1+a_j) ≤ 1/(1-Σ_{j<k}a_j)` whenever the sum is below 1.
* `geom_sum_mul`, `geom_sum_le`: finite geometric sums.
* `geom_prod_bound`: geometric/dyadic tower product constant in pure rational
  arithmetic (a rational analogue of the exponential tower bound).
* `budgetK`, `k1Star`: the SDPI Gram margin budget and the exact boundary
  threshold `K_1^* = n0 (1-a)^2 / (16 (1+a))`.
* `budgetK_antitone`, `margin_poly_nonneg`,
  `budget_slope_nonpos_of_K1_le_star`, `k1Star_slope_eq`: boundary optimality
  algebra for the margin-scale optimization.
-/

namespace YM.W37A

/-! ## Basic rational division helpers -/

theorem rat_div_le_div_iff {a b c d : Rat} (hb : 0 < b) (hd : 0 < d) :
    a / b ≤ c / d ↔ a * d ≤ c * b := by
  constructor
  · intro h
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.mul_pos hb hd))
    have hbne := Rat.ne_of_gt hb
    have hdne := Rat.ne_of_gt hd
    have hl : a / b * (b * d) = a * d := by
      simp only [Rat.div_def]; grind
    have hr : c / d * (b * d) = c * b := by
      simp only [Rat.div_def]; grind
    rwa [hl, hr] at hm
  · intro h
    have hinv : 0 < b⁻¹ * d⁻¹ :=
      Rat.mul_pos (Rat.inv_pos.mpr hb) (Rat.inv_pos.mpr hd)
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hinv)
    have hbne := Rat.ne_of_gt hb
    have hdne := Rat.ne_of_gt hd
    have hl : a * d * (b⁻¹ * d⁻¹) = a / b := by
      simp only [Rat.div_def]; grind
    have hr : c * b * (b⁻¹ * d⁻¹) = c / d := by
      simp only [Rat.div_def]; grind
    rwa [hl, hr] at hm

theorem rat_div_le_div_left {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
    a / b ≤ a / c := by
  have hb : 0 < b := by grind
  rw [rat_div_le_div_iff hb hc]
  exact Rat.mul_le_mul_of_nonneg_left h ha

theorem rat_pow_nonneg {x : Rat} (hx : 0 ≤ x) : ∀ n : Nat, 0 ≤ x ^ n
  | 0 => by rw [Rat.pow_zero]; grind
  | n + 1 => by
      rw [Rat.pow_succ]
      exact Rat.mul_nonneg (rat_pow_nonneg hx n) hx

theorem rat_inv_le_inv_of_le {A B : Rat} (hA : 0 < A) (hAB : A ≤ B) :
    B⁻¹ ≤ A⁻¹ := by
  have hB : 0 < B := by grind
  have h1 : (1 : Rat) / B ≤ 1 / A := by
    rw [rat_div_le_div_iff hB hA]
    grind
  simpa [Rat.div_def] using h1

/-! ## Finite rational sums and products -/

/-- Finite sum `a 0 + ... + a (k-1)`. -/
def rsum (a : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => rsum a k + a k

/-- Finite product `∏_{j<k} (1 + a j)`. -/
def rprod (a : Nat → Rat) : Nat → Rat
  | 0 => 1
  | k + 1 => rprod a k * (1 + a k)

theorem rsum_nonneg {a : Nat → Rat} (ha : ∀ i, 0 ≤ a i) :
    ∀ k, 0 ≤ rsum a k
  | 0 => by
      show (0 : Rat) ≤ 0
      grind
  | k + 1 => by
      show (0 : Rat) ≤ rsum a k + a k
      exact Rat.add_nonneg (rsum_nonneg ha k) (ha k)

theorem rprod_nonneg {a : Nat → Rat} (ha : ∀ i, 0 ≤ a i) :
    ∀ k, 0 ≤ rprod a k
  | 0 => by
      show (0 : Rat) ≤ 1
      grind
  | k + 1 => by
      show (0 : Rat) ≤ rprod a k * (1 + a k)
      exact Rat.mul_nonneg (rprod_nonneg ha k) (by grind [ha k])

/-- Telescoping product bound: `∏_{j<k}(1+a_j) · (1 - Σ_{j<k} a_j) ≤ 1`. -/
theorem rprod_mul_one_sub_le_one {a : Nat → Rat} (ha : ∀ i, 0 ≤ a i) :
    ∀ k, rprod a k * (1 - rsum a k) ≤ 1
  | 0 => by
      show (1 : Rat) * (1 - 0) ≤ 1
      grind
  | k + 1 => by
      have hS : 0 ≤ rsum a k := rsum_nonneg ha k
      have hak : 0 ≤ a k := ha k
      have hp : 0 ≤ rprod a k := rprod_nonneg ha k
      have ih : rprod a k * (1 - rsum a k) ≤ 1 :=
        rprod_mul_one_sub_le_one ha k
      have hnon : 0 ≤ rprod a k * a k * (rsum a k + a k) :=
        Rat.mul_nonneg (Rat.mul_nonneg hp hak) (Rat.add_nonneg hS hak)
      have heq :
          rprod a k * (1 + a k) * (1 - (rsum a k + a k)) =
            rprod a k * (1 - rsum a k) -
              rprod a k * a k * (rsum a k + a k) := by grind
      have hsub :
          rprod a k * (1 - rsum a k) -
              rprod a k * a k * (rsum a k + a k) ≤
            rprod a k * (1 - rsum a k) := by grind
      rw [rprod, rsum, heq]
      exact Rat.le_trans hsub ih

/-- Rational tower product bound: if `Σ_{j<k} a_j < 1`, then
`∏_{j<k}(1+a_j) ≤ 1/(1 - Σ_{j<k} a_j)`. -/
theorem rprod_le_inv {a : Nat → Rat} (ha : ∀ i, 0 ≤ a i) (k : Nat)
    (hS : rsum a k < 1) :
    rprod a k ≤ 1 / (1 - rsum a k) := by
  have hpos : 0 < 1 - rsum a k := by grind
  have hne : 1 - rsum a k ≠ 0 := Rat.ne_of_gt hpos
  have hbase := rprod_mul_one_sub_le_one ha k
  have hinvpos : 0 ≤ (1 - rsum a k)⁻¹ :=
    Rat.le_of_lt (Rat.inv_pos.mpr hpos)
  have hmul := Rat.mul_le_mul_of_nonneg_right hbase hinvpos
  have hleft : rprod a k * (1 - rsum a k) * (1 - rsum a k)⁻¹ =
      rprod a k := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hne, Rat.mul_one]
  have hright : (1 : Rat) * (1 - rsum a k)⁻¹ = 1 / (1 - rsum a k) := rfl
  rwa [hleft, hright] at hmul

/-! ## Geometric sums and geometric tower product bound -/

/-- Exact finite geometric sum identity:
`(Σ_{j<k} x r^j)(1-r) = x (1-r^k)`. -/
theorem geom_sum_mul (x r : Rat) :
    ∀ k, rsum (fun j => x * r ^ j) k * (1 - r) = x * (1 - r ^ k)
  | 0 => by
      show (0 : Rat) * (1 - r) = x * (1 - r ^ 0)
      rw [Rat.pow_zero]
      grind
  | k + 1 => by
      have ih := geom_sum_mul x r k
      show (rsum (fun j => x * r ^ j) k + x * r ^ k) * (1 - r) =
        x * (1 - r ^ (k + 1))
      rw [Rat.pow_succ]
      grind

theorem geom_sum_le {x r : Rat} (hx : 0 ≤ x) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    ∀ k, rsum (fun j => x * r ^ j) k ≤ x / (1 - r)
  | 0 => by
      show (0 : Rat) ≤ x / (1 - r)
      have hden : 0 < 1 - r := by grind
      have : 0 ≤ x * (1 - r)⁻¹ :=
        Rat.mul_nonneg hx (Rat.le_of_lt (Rat.inv_pos.mpr hden))
      simpa [Rat.div_def] using this
  | k + 1 => by
      have hpowk : 0 ≤ r ^ k := rat_pow_nonneg hr0 k
      have h1 : 1 - r ^ (k + 1) ≤ 1 := by
        rw [Rat.pow_succ]
        have hmul : 0 ≤ r ^ k * r := Rat.mul_nonneg hpowk hr0
        grind
      have hle : x * (1 - r ^ (k + 1)) ≤ x := by
        have hm := Rat.mul_le_mul_of_nonneg_left h1 hx
        rwa [Rat.mul_one] at hm
      have hid := geom_sum_mul x r (k + 1)
      have hden : 0 < 1 - r := by grind
      have hsum : rsum (fun j => x * r ^ j) (k + 1) * (1 - r) ≤ x := by
        rw [hid]
        exact hle
      have hmul := Rat.mul_le_mul_of_nonneg_right hsum
        (Rat.le_of_lt (Rat.inv_pos.mpr hden))
      have hleft : rsum (fun j => x * r ^ j) (k + 1) * (1 - r) * (1 - r)⁻¹ =
          rsum (fun j => x * r ^ j) (k + 1) := by
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hden), Rat.mul_one]
      have hright : x * (1 - r)⁻¹ = x / (1 - r) := rfl
      rwa [hleft, hright] at hmul

/-- Rational geometric tower product bound: for `0 ≤ x`, `0 ≤ r < 1` with
`x/(1-r) < 1`, every finite geometric tower product satisfies
`∏_{j<k}(1 + x r^j) ≤ 1/(1 - x/(1-r))`. -/
theorem geom_prod_bound {x r : Rat} (hx : 0 ≤ x) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hlt : x / (1 - r) < 1) :
    ∀ k, rprod (fun j => x * r ^ j) k ≤ 1 / (1 - x / (1 - r)) := by
  intro k
  have ha : ∀ i, 0 ≤ x * r ^ i := fun i =>
    Rat.mul_nonneg hx (rat_pow_nonneg hr0 i)
  have hSle : rsum (fun j => x * r ^ j) k ≤ x / (1 - r) :=
    geom_sum_le hx hr0 hr1 k
  have hSlt : rsum (fun j => x * r ^ j) k < 1 := by grind
  have hbound := rprod_le_inv ha k hSlt
  have hposS : 0 < 1 - rsum (fun j => x * r ^ j) k := by grind
  have hposL : 0 < 1 - x / (1 - r) := by grind
  have hA : 1 - x / (1 - r) ≤ 1 - rsum (fun j => x * r ^ j) k := by grind
  have hinv := rat_inv_le_inv_of_le hposL hA
  have hrew : 1 / (1 - rsum (fun j => x * r ^ j) k) ≤
      1 / (1 - x / (1 - r)) := by
    simpa [Rat.div_def] using hinv
  exact Rat.le_trans hbound hrew

/-! ## SDPI Gram margin budget and exact boundary threshold -/

/-- Scalar Gram closure budget `K(m) = K0 + 2 K1 + 4 u K1 / m` from
`SDPI_GRAM_CLOSE` Prop. 3, with `u = 1 + a + m`. -/
def budgetK (K0 K1 u m : Rat) : Rat :=
  K0 + 2 * K1 + 4 * u * K1 / m

/-- Exact boundary threshold `K_1^* = n0 (1-a)^2 / (16 (1+a))` for `0 ≤ a < 1`. -/
def k1Star (n0 a : Rat) : Rat :=
  n0 * ((1 - a) * (1 - a)) / (16 * (1 + a))

/-- `budgetK` rewritten at `u = 1+a+m`:
`K(m) = K0 + 6 K1 + 4 K1 (1+a)/m`. -/
theorem budgetK_eq (K0 K1 a m : Rat) (hm : m ≠ 0) :
    budgetK K0 K1 (1 + a + m) m =
      K0 + 6 * K1 + 4 * K1 * (1 + a) / m := by
  unfold budgetK
  simp only [Rat.div_def]
  have hm2 : m * m⁻¹ = 1 := Rat.mul_inv_cancel m hm
  grind

/-- `budgetK` is nonincreasing in the margin `m` for `K1 ≥ 0`, `a ≥ 0`. -/
theorem budgetK_antitone {K0 K1 a m1 m2 : Rat} (ha : 0 ≤ a) (hK1 : 0 ≤ K1)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (hle : m1 ≤ m2) :
    budgetK K0 K1 (1 + a + m2) m2 ≤ budgetK K0 K1 (1 + a + m1) m1 := by
  rw [budgetK_eq K0 K1 a m2 (Rat.ne_of_gt hm2),
    budgetK_eq K0 K1 a m1 (Rat.ne_of_gt hm1)]
  have h1a : 0 ≤ 1 + a := by grind
  have hnum : 0 ≤ 4 * K1 * (1 + a) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) hK1) h1a
  have hdiv : 4 * K1 * (1 + a) / m2 ≤ 4 * K1 * (1 + a) / m1 :=
    rat_div_le_div_left hnum hm1 hle
  grind

/-- Polynomial core of the boundary threshold: for `0 ≤ a < 1` and
`m ≥ 1-a`, `(1-a)^2 (1+a+m) ≤ 2 m^2`. -/
theorem margin_poly_nonneg {a m : Rat} (ha0 : 0 ≤ a) (ha1 : a < 1)
    (hm : 1 - a ≤ m) :
    (1 - a) * (1 - a) * (1 + a + m) ≤ 2 * (m * m) := by
  let d : Rat := 1 - a
  let t : Rat := m - (1 - a)
  have hd0 : 0 ≤ d := by unfold d; grind
  have hd1 : d ≤ 1 := by unfold d; grind
  have ht0 : 0 ≤ t := by unfold t; grind
  have hfac : 2 * (m * m) - (1 - a) * (1 - a) * (1 + a + m) =
      t * (4 * d + 2 * t - d * d) := by
    unfold d t
    grind
  have hdd : 0 ≤ d * (4 - d) :=
    Rat.mul_nonneg hd0 (by grind)
  have h4d : 4 * d + 2 * t - d * d = d * (4 - d) + 2 * t := by grind
  have hsecond : 0 ≤ 4 * d + 2 * t - d * d := by
    rw [h4d]
    exact Rat.add_nonneg hdd (by grind)
  have hprod : 0 ≤ t * (4 * d + 2 * t - d * d) :=
    Rat.mul_nonneg ht0 hsecond
  have hnon : 0 ≤ 2 * (m * m) - (1 - a) * (1 - a) * (1 + a + m) := by
    rw [hfac]
    exact hprod
  grind

/-- Exact boundary slope condition: if `K1 ≤ K1^*` and `m ≥ 1-a`, the
derivative of `log ϖ` in the `u≥2` regime is nonpositive,
`8 K1 (1+a)/(n0 m^2) ≤ 1/(1+a+m)`. -/
theorem budget_slope_nonpos_of_K1_le_star {n0 a K1 m : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) (hm : 1 - a ≤ m)
    (_hK1 : 0 ≤ K1) (hK1le : K1 ≤ k1Star n0 a) :
    8 * K1 * (1 + a) / (n0 * (m * m)) ≤ 1 / (1 + a + m) := by
  have h1a : 0 < 1 + a := by grind
  have hd : 0 ≤ 1 - a := by grind
  have hm0 : 0 < m := by grind
  have hden1 : 0 < n0 * (m * m) := Rat.mul_pos hn0 (Rat.mul_pos hm0 hm0)
  have hden2 : 0 < 1 + a + m := by grind
  rw [rat_div_le_div_iff hden1 hden2]
  have h16 : 0 < 16 * (1 + a) := Rat.mul_pos (by grind) h1a
  have hmul := Rat.mul_le_mul_of_nonneg_right hK1le (Rat.le_of_lt h16)
  have hK1bound : K1 * (16 * (1 + a)) ≤ n0 * ((1 - a) * (1 - a)) := by
    unfold k1Star at hmul
    have hne : 16 * (1 + a) ≠ 0 := Rat.ne_of_gt h16
    have heq : n0 * ((1 - a) * (1 - a)) / (16 * (1 + a)) * (16 * (1 + a)) =
        n0 * ((1 - a) * (1 - a)) := by
      simp only [Rat.div_def]
      have hmul' : (16 * (1 + a)) * (16 * (1 + a))⁻¹ = 1 :=
        Rat.mul_inv_cancel _ hne
      grind
    rwa [heq] at hmul
  have hfac2 : 0 ≤ (1 + a + m) * (1 / 2 : Rat) := by
    have h12 : (0:Rat) ≤ 1 / 2 := by grind
    have hpos : (0:Rat) ≤ 1 + a + m := by grind
    exact Rat.mul_nonneg hpos h12
  have hmul2 := Rat.mul_le_mul_of_nonneg_right hK1bound hfac2
  have hleft : K1 * (16 * (1 + a)) * ((1 + a + m) * (1 / 2 : Rat)) =
      8 * K1 * (1 + a) * (1 + a + m) := by
    have h2ne : (2 : Rat) ≠ 0 := by grind
    simp only [Rat.div_def] at *
    grind
  have hright : n0 * ((1 - a) * (1 - a)) * ((1 + a + m) * (1 / 2 : Rat)) =
      n0 * ((1 - a) * (1 - a)) * (1 + a + m) / 2 := by
    have h2ne : (2 : Rat) ≠ 0 := by grind
    simp only [Rat.div_def]
    grind
  rw [hleft, hright] at hmul2
  have hpoly := margin_poly_nonneg ha0 ha1 hm
  have hpoly_n0 : n0 * ((1 - a) * (1 - a) * (1 + a + m)) ≤
      n0 * (2 * (m * m)) :=
    Rat.mul_le_mul_of_nonneg_left hpoly (Rat.le_of_lt hn0)
  have hfin : n0 * ((1 - a) * (1 - a)) * (1 + a + m) / 2 ≤ n0 * (m * m) := by
    have hb2 : (0 : Rat) < 2 := by grind
    have hb1 : (0 : Rat) < 1 := by grind
    have hq := (rat_div_le_div_iff hb2 hb1).mpr (by
      have : n0 * ((1 - a) * (1 - a)) * (1 + a + m) * 1 =
          n0 * ((1 - a) * (1 - a) * (1 + a + m)) := by grind
      have h2 : n0 * (m * m) * 2 = n0 * (2 * (m * m)) := by grind
      rw [this, h2]
      exact hpoly_n0)
    have hone : n0 * (m * m) / 1 = n0 * (m * m) := by
      simp only [Rat.div_def]; grind
    rw [hone] at hq
    exact hq
  have hcomp := Rat.le_trans hmul2 hfin
  simpa using hcomp

/-- At the boundary `m = 1-a`, `K1 = K1^*` gives exact slope equality:
`8 K1 (1+a)/(n0 (1-a)^2) = 1/2`. -/
theorem k1Star_slope_eq {n0 a : Rat} (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) :
    8 * k1Star n0 a * (1 + a) / (n0 * ((1 - a) * (1 - a))) = 1 / 2 := by
  have h1a : 1 + a ≠ 0 := by grind
  have hd : 1 - a ≠ 0 := by grind
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  unfold k1Star
  simp only [Rat.div_def]
  grind

end YM.W37A

#print axioms YM.W37A.rprod_mul_one_sub_le_one
#print axioms YM.W37A.rprod_le_inv
#print axioms YM.W37A.geom_sum_mul
#print axioms YM.W37A.geom_sum_le
#print axioms YM.W37A.geom_prod_bound
#print axioms YM.W37A.budgetK_eq
#print axioms YM.W37A.budgetK_antitone
#print axioms YM.W37A.margin_poly_nonneg
#print axioms YM.W37A.budget_slope_nonpos_of_K1_le_star
#print axioms YM.W37A.k1Star_slope_eq
