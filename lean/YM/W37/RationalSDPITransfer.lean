import Init

/-!
# YM.report.RationalSDPITransfer

Self-contained rational core (imports only `Init`, no Mathlib, no `axiom`,
no `sorry`) for three exact pieces of the existence-side theorem package:

1. **Dyadic tower-product bound** (`dyadic_prod_bound`): for nonnegative
   rational excesses `x_j = K / (n0 * 2^j)` with `2 K < n0`,
   `lprod (1 + x_j) * (1 - 2 K / n0) <= 1`, the rational form of the
   dyadic product bound (report-286 Thm. 1(a), p = 1).  Also proves the exact
   finite geometric sum `dyadicTermSum K n0 k = (K/n0) (2 - 2 (1/2)^k)`.

2. **Margin-scale trade-off core** (`Kof`, `Kstar`, `Kof_boundary`,
   `Kof_strictAnti`, `threshold_equiv`, `calibration_K`,
   `calibration_Kstar`): exact rational identities for
   `K(m) = K_0 + 2 K_1 + 4 (1 + a + m) K_1 / m`, including the corrected
   boundary value at `m = 1 - a`:
   `K(1-a) = K_0 + 2 K_1 + 8 K_1 / (1-a)` (not
   `K_0 + 2 K_1 + 4 K_1 (1+a)/(1-a)`; see report-291 referee erratum to
   report-286 eq. (3.8)), and the exact boundary/interior threshold
   `K_1^* = n0 (1-a)^2 / (16 (1+a))`.

3. **Two-state rational transfer / chi-square SDPI core**
   (`TwoState`, `twoState_meanZero_eq_scale`,
   `twoState_chiSq_contraction`, `twoState_half_contraction`): for the
   reversible two-state Markov kernel with transitions `a`, `d` (and
   `b = 1-a`, `c = 1-d`), every mean-zero observable is an eigenvector of
   the kernel with eigenvalue `lambda = a + d - 1`, so its stationary
   variance contracts by exactly `lambda^2` (the exact chi-square strong
   data processing inequality constant of the two-state transfer step).
-/

namespace YM.W37.RationalSDPITransfer

/-! ## Basic rational helpers -/

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]; simp

theorem rat_pow_three (x : Rat) : x ^ 3 = x ^ 2 * x := by
  rw [Rat.pow_succ]

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rw [rat_pow_two]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_sq_pos {x : Rat} (h : 0 < x) : 0 < x ^ 2 := by
  rw [rat_pow_two]
  exact Rat.mul_pos h h

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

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

/-! ## List sums and products -/

/-- Sum of a rational list. -/
def lsum : List Rat → Rat
  | [] => 0
  | x :: xs => x + lsum xs

/-- Product of a rational list. -/
def lprod : List Rat → Rat
  | [] => 1
  | x :: xs => x * lprod xs

theorem rat_le_of_mul_le_mul_right {a b c : Rat} (hc : 0 < c) (h : a * c ≤ b * c) :
    a ≤ b := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
  have h2 : a * c * c⁻¹ = a := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
  have h3 : b * c * c⁻¹ = b := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
  rwa [h2, h3] at h1

theorem lsum_append_single (xs : List Rat) (x : Rat) :
    lsum (xs ++ [x]) = lsum xs + x := by
  induction xs with
  | nil => simp [lsum]; grind
  | cons y ys ih =>
    simp only [List.cons_append, lsum]
    rw [ih]
    grind

theorem lsum_nonneg {xs : List Rat} (hx : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ lsum xs := by
  induction xs with
  | nil => simp [lsum]
  | cons y ys ih =>
    simp only [lsum]
    have hy : 0 ≤ y := hx y (by simp)
    have hys : ∀ x ∈ ys, 0 ≤ x := fun x hxmem => hx x (by simp [hxmem])
    exact Rat.add_nonneg hy (ih hys)

theorem lprod_map_one_add_append (xs : List Rat) (x : Rat) :
    lprod ((xs ++ [x]).map (fun t => 1 + t)) =
      lprod (xs.map (fun t => 1 + t)) * (1 + x) := by
  induction xs with
  | nil => simp [lprod]
  | cons y ys ih =>
    simp only [List.cons_append, List.map, lprod]
    rw [ih]
    grind

theorem lprod_nonneg_of_one_add {xs : List Rat} (hx : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ lprod (xs.map (fun t => 1 + t)) := by
  induction xs with
  | nil => simp [lprod]; grind
  | cons y ys ih =>
    simp only [List.map, lprod]
    have hy : 0 ≤ y := hx y (by simp)
    have hys : ∀ x ∈ ys, 0 ≤ x := fun x hxmem => hx x (by simp [hxmem])
    have h1 : 0 ≤ 1 + y := by grind
    exact Rat.mul_nonneg h1 (ih hys)

/-- **Finite geometric product bound.** For nonnegative rationals `x_j` with
sum `< 1`, `prod_j (1 + x_j) * (1 - sum_j x_j) <= 1`. -/
theorem prod_one_add_le_inv (xs : List Rat) (hx : ∀ x ∈ xs, 0 ≤ x)
    (hS : lsum xs < 1) :
    lprod (xs.map (fun t => 1 + t)) * (1 - lsum xs) ≤ 1 := by
  induction xs with
  | nil => simp [lprod, lsum]; grind
  | cons y ys ih =>
    have hy : 0 ≤ y := hx y (by simp)
    have hys : ∀ x ∈ ys, 0 ≤ x := fun x hxmem => hx x (by simp [hxmem])
    have hSys : lsum ys < 1 := by
      have : lsum (y :: ys) = y + lsum ys := rfl
      have hsum : y + lsum ys < 1 := by simpa [lsum] using hS
      have hy0 : 0 ≤ y := hy
      grind
    have hind := ih hys hSys
    have hPnon : 0 ≤ lprod (ys.map (fun t => 1 + t)) :=
      lprod_nonneg_of_one_add hys
    have hden : 0 < 1 - lsum ys := by grind
    -- Multiply the induction hypothesis by the positive factor `(1+y)/(1-S)`.
    have hPle : lprod (ys.map (fun t => 1 + t)) ≤ 1 / (1 - lsum ys) := by
      rw [rat_le_div_iff hden]
      simpa [Rat.mul_comm] using hind
    have h1y : 0 ≤ 1 + y := by grind
    have hmul : lprod (ys.map (fun t => 1 + t)) * (1 + y) ≤
        (1 / (1 - lsum ys)) * (1 + y) :=
      Rat.mul_le_mul_of_nonneg_right hPle h1y
    -- It remains to show `((1+y)/(1-S)) * (1 - S - y) <= 1`.
    have hSx : lsum (y :: ys) = y + lsum ys := rfl
    have hrem : 0 < 1 - (y + lsum ys) := by grind
    have hkey : ((1 / (1 - lsum ys)) * (1 + y)) * (1 - (y + lsum ys)) ≤ 1 := by
      have hEq : ((1 / (1 - lsum ys)) * (1 + y)) * (1 - (y + lsum ys)) * (1 - lsum ys) =
          (1 + y) * (1 - lsum ys - y) := by
        simp only [Rat.div_def]
        grind
      have hnon1 : 0 ≤ y * lsum ys :=
        Rat.mul_nonneg hy (lsum_nonneg hys)
      have hnon2 : 0 ≤ y * y := Rat.mul_nonneg hy hy
      have hExp : (1 + y) * (1 - lsum ys - y) = (1 - lsum ys) - y * lsum ys - y * y := by
        grind
      have hle : ((1 / (1 - lsum ys)) * (1 + y)) * (1 - (y + lsum ys)) * (1 - lsum ys) ≤
          1 * (1 - lsum ys) := by
        rw [hEq, hExp]
        have hone : 1 * (1 - lsum ys) = 1 - lsum ys := Rat.one_mul _
        rw [hone]
        grind
      exact rat_le_of_mul_le_mul_right hden hle
    have hstep := Rat.mul_le_mul_of_nonneg_right hmul (Rat.le_of_lt hrem)
    have hrew : lprod (ys.map (fun t => 1 + t)) * (1 + y) * (1 - (y + lsum ys)) =
        lprod ((y :: ys).map (fun t => 1 + t)) * (1 - lsum (y :: ys)) := by
      simp only [List.map, lprod, lsum]
      grind
    rw [← hrew]
    exact Rat.le_trans hstep hkey

/-! ## Dyadic terms and geometric sum -/

/-- `geomTail k = sum_{j=0}^{k-1} (1/2)^j`. -/
def geomTail : Nat → Rat
  | 0 => 0
  | k + 1 => ((1 : Rat) / 2) ^ k + geomTail k

/-- `dyadicTermSum K n0 k = sum_{j=0}^{k-1} K / (n0 * 2^j)`. -/
def dyadicTermSum (K n0 : Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => (K / n0) * ((1 : Rat) / 2) ^ k + dyadicTermSum K n0 k

/-- The explicit list of the first `k` dyadic terms. -/
def dlist (K n0 : Rat) : Nat → List Rat
  | 0 => []
  | k + 1 => dlist K n0 k ++ [K / (n0 * (2 : Rat) ^ k)]

/-- `2^k * (1/2)^k = 1` over `Rat`. -/
theorem two_pow_mul_half_pow (k : Nat) :
    (2 : Rat) ^ k * ((1 : Rat) / 2) ^ k = 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ (2 : Rat) k, Rat.pow_succ ((1 : Rat) / 2) k]
    grind

/-- Termwise identity `K/(n0 2^k) = (K/n0) (1/2)^k`. -/
theorem dyadic_term_eq (K n0 : Rat) (k : Nat) :
    K / (n0 * (2 : Rat) ^ k) = (K / n0) * ((1 : Rat) / 2) ^ k := by
  have h := two_pow_mul_half_pow k
  have hpow : (0 : Rat) < (2 : Rat) ^ k :=
    Rat.pow_pos (a := (2 : Rat)) (n := k) (by grind)
  have hne : (2 : Rat) ^ k ≠ 0 := Rat.ne_of_gt hpow
  simp only [Rat.div_def]
  grind

/-- Exact finite geometric sum:
`sum_{j<k} (1/2)^j = 2 - 2 (1/2)^k`. -/
theorem geomTail_eq (k : Nat) :
    geomTail k = 2 - 2 * ((1 : Rat) / 2) ^ k := by
  induction k with
  | zero => simp [geomTail]; grind
  | succ k ih =>
    simp only [geomTail]
    rw [ih, Rat.pow_succ]
    grind

/-- Exact finite dyadic sum:
`sum_{j<k} K/(n0 2^j) = (K/n0) (2 - 2 (1/2)^k)`. -/
theorem dyadicTermSum_eq (K n0 : Rat) (_hn0 : n0 ≠ 0) (k : Nat) :
    dyadicTermSum K n0 k = (K / n0) * (2 - 2 * ((1 : Rat) / 2) ^ k) := by
  induction k with
  | zero => simp [dyadicTermSum]; grind
  | succ k ih =>
    simp only [dyadicTermSum]
    rw [ih, Rat.pow_succ]
    grind

theorem dyadicTermSum_nonneg (K n0 : Rat) (hK : 0 ≤ K) (hn0 : 0 < n0) (k : Nat) :
    0 ≤ dyadicTermSum K n0 k := by
  induction k with
  | zero => simp [dyadicTermSum]
  | succ k ih =>
    simp only [dyadicTermSum]
    have hpow2pos : (0 : Rat) < (2 : Rat) ^ k :=
      Rat.pow_pos (a := (2 : Rat)) (n := k) (by grind)
    have hden : 0 < n0 * (2 : Rat) ^ k := Rat.mul_pos hn0 hpow2pos
    have hrew : (K / n0) * ((1 : Rat) / 2) ^ k = K / (n0 * (2 : Rat) ^ k) :=
      (dyadic_term_eq K n0 k).symm
    rw [hrew]
    exact Rat.add_nonneg (rat_div_nonneg hK hden) ih

/-- Each dyadic term is a genuine nonnegative excess: `0 <= K/(n0 2^j)`. -/
theorem dlist_nonneg (K n0 : Rat) (hK : 0 ≤ K) (hn0 : 0 < n0) (k : Nat) :
    ∀ x ∈ dlist K n0 k, 0 ≤ x := by
  induction k with
  | zero => intro x hx; simp [dlist] at hx
  | succ k ih =>
    intro x hx
    simp only [dlist, List.mem_append, List.mem_singleton] at hx
    rcases hx with h | h
    · exact ih x h
    · subst h
      have hpow2pos : (0 : Rat) < (2 : Rat) ^ k :=
        Rat.pow_pos (a := (2 : Rat)) (n := k) (by grind)
      exact rat_div_nonneg hK (Rat.mul_pos hn0 hpow2pos)

theorem lsum_dlist (K n0 : Rat) (k : Nat) :
    lsum (dlist K n0 k) = dyadicTermSum K n0 k := by
  induction k with
  | zero => simp [dlist, dyadicTermSum, lsum]
  | succ k ih =>
    simp only [dlist]
    rw [lsum_append_single, ih, dyadic_term_eq K n0 k]
    simp only [dyadicTermSum]
    grind

/-- **Dyadic tower-product bound (rational form of report-286 Thm. 1(a), p = 1).**
If `0 <= K`, `0 < n0`, `2 K < n0`, then for every depth `k`,
`prod_{j<k} (1 + K/(n0 2^j)) * (1 - 2K/n0) <= 1`. -/
theorem dyadic_prod_bound (K n0 : Rat) (k : Nat) (hK : 0 ≤ K) (hn0 : 0 < n0)
    (hsmall : 2 * K < n0) :
    lprod ((dlist K n0 k).map (fun t => 1 + t)) * (1 - 2 * K / n0) ≤ 1 := by
  have hx := dlist_nonneg K n0 hK hn0 k
  have hSsum : lsum (dlist K n0 k) ≤ 2 * K / n0 := by
    rw [lsum_dlist, dyadicTermSum_eq K n0 (Rat.ne_of_gt hn0) k]
    have hKn : 0 ≤ K / n0 := rat_div_nonneg hK hn0
    have hpos : 0 ≤ ((1 : Rat) / 2) ^ k :=
      Rat.pow_nonneg (a := (1 : Rat) / 2) (n := k) (by grind)
    have hgeom : 2 - 2 * ((1 : Rat) / 2) ^ k ≤ 2 := by grind
    have h := Rat.mul_le_mul_of_nonneg_left hgeom hKn
    have hEq : (K / n0) * 2 = 2 * K / n0 := by simp only [Rat.div_def]; grind
    rwa [hEq] at h
  have h2 : 2 * K / n0 < 1 := by
    have hEq : 1 - 2 * K / n0 = (n0 - 2 * K) / n0 := by
      simp only [Rat.div_def]; grind
    have hpos : 0 < 1 - 2 * K / n0 := by
      rw [hEq]
      exact rat_div_pos (by grind) hn0
    grind
  have hSlt : lsum (dlist K n0 k) < 1 := by grind
  have hprod := prod_one_add_le_inv (dlist K n0 k) hx hSlt
  have hPnon : 0 ≤ lprod ((dlist K n0 k).map (fun t => 1 + t)) :=
    lprod_nonneg_of_one_add hx
  have hfactor : 1 - 2 * K / n0 ≤ 1 - lsum (dlist K n0 k) := by grind
  have hnon : 0 ≤ 1 - 2 * K / n0 := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hfactor hPnon
  exact Rat.le_trans hmul hprod

/-! ## Margin-scale optimization core (report-286 Thm. 2; report-291 correction) -/

/-- `K(m) = K0 + 2 K1 + 4 (1 + a + m) K1 / m` (report-286 eq. (3.1)). -/
def Kof (K0 K1 a m : Rat) : Rat :=
  K0 + 2 * K1 + 4 * (1 + a + m) * K1 / m

/-- Boundary/interior threshold `K1* = n0 (1-a)^2 / (16 (1+a))`. -/
def Kstar (n0 a : Rat) : Rat :=
  n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- The exact boundary value at `u = 2`, i.e. `m = 1 - a`. -/
theorem Kof_boundary (K0 K1 a : Rat) (_ha : 1 - a ≠ 0) :
    Kof K0 K1 a (1 - a) = K0 + 2 * K1 + 8 * K1 / (1 - a) := by
  unfold Kof
  have h1 : 1 + a + (1 - a) = 2 := by grind
  rw [h1]
  simp only [Rat.div_def]
  grind

/-- **Erratum core (report-291 vs report-286 eq. (3.8)).** At `a = 0` the boundary
value is `K0 + 10 K1`, not `K0 + 6 K1`. -/
theorem Kof_boundary_a0 (K0 K1 : Rat) :
    Kof K0 K1 0 1 = K0 + 10 * K1 := by
  unfold Kof
  simp only [Rat.div_def]
  grind

/-- The printed report-286 eq. (3.8) boundary expression `K0 + 2 K1 + 4 K1 (1+a)/(1-a)`
disagrees with the exact `Kof` boundary value by `4 K1` unless `a = 1` or `K1 = 0`. -/
theorem boundary_formula_diff (K0 K1 a : Rat) (ha : 1 - a ≠ 0) :
    (K0 + 2 * K1 + 4 * K1 * (1 + a) / (1 - a)) =
      (K0 + 2 * K1 + 8 * K1 / (1 - a)) - 4 * K1 := by
  simp only [Rat.div_def]
  grind

/-- Calibration: `K0 = 0`, `K1 = 1/8`, `a = 0`, `m = 1` gives exact `K = 5/4`. -/
theorem calibration_K :
    Kof 0 (1 / 8) 0 1 = 5 / 4 := by
  unfold Kof
  simp only [Rat.div_def]
  grind

/-- Calibration: `Kstar n0 a` at `n0 = 2`, `a = 0` equals `1/8`. -/
theorem calibration_Kstar :
    Kstar 2 0 = 1 / 8 := by
  unfold Kstar
  simp only [Rat.div_def]
  grind

/-- `K(m)` is strictly decreasing on `m > 0` when `K1 > 0`, `1 + a > 0`. -/
theorem Kof_strictAnti (K0 K1 a m1 m2 : Rat) (ha : 0 < 1 + a) (hK1 : 0 < K1)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (h12 : m1 < m2) :
    Kof K0 K1 a m2 < Kof K0 K1 a m1 := by
  have hdiff : Kof K0 K1 a m1 - Kof K0 K1 a m2 =
      4 * (1 + a) * K1 * (1 / m1 - 1 / m2) := by
    unfold Kof
    simp only [Rat.div_def]
    grind
  have hpos : 0 < 1 / m1 - 1 / m2 := by
    have hEq : 1 / m1 - 1 / m2 = (m2 - m1) / (m1 * m2) := by
      simp only [Rat.div_def]
      grind
    rw [hEq]
    exact rat_div_pos (by grind) (Rat.mul_pos hm1 hm2)
  have hfac : 0 < 4 * (1 + a) * K1 :=
    Rat.mul_pos (Rat.mul_pos (by grind) ha) hK1
  have hprod : 0 < 4 * (1 + a) * K1 * (1 / m1 - 1 / m2) := Rat.mul_pos hfac hpos
  rw [Rat.lt_iff_sub_pos]
  rw [hdiff]
  exact hprod

/-- **Exact threshold equivalence** (report-286 Thm. 2): for `0 <= a < 1`,
`n0 > 0`, `K1 >= 0`, the boundary case `K1 <= K1*` is equivalent to the
derivative-at-boundary inequality `8 (1+a) K1 / (n0 (1-a)^2) <= 1/2`. -/
theorem threshold_equiv (n0 a K1 : Rat) (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1)
    (_hK1 : 0 ≤ K1) :
    K1 ≤ Kstar n0 a ↔ 8 * (1 + a) * K1 / (n0 * (1 - a) ^ 2) ≤ 1 / 2 := by
  unfold Kstar
  have h1a : 0 < 1 - a := by grind
  have h1apos : 0 < 1 + a := by grind
  have hden : 0 < 16 * (1 + a) := Rat.mul_pos (by grind) h1apos
  have hnum : 0 ≤ n0 * (1 - a) ^ 2 := Rat.mul_nonneg (Rat.le_of_lt hn0) (rat_sq_nonneg _)
  constructor
  · intro h
    have hmul : K1 ≤ n0 * (1 - a) ^ 2 * (16 * (1 + a))⁻¹ := h
    have hstep : K1 * (16 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
      simpa [Rat.div_def, Rat.mul_comm, Rat.mul_assoc] using (rat_le_div_iff hden).mp h
    have hL : 8 * (1 + a) * K1 = (1 / 2) * (K1 * (16 * (1 + a))) := by grind
    have hR : (1 / 2) * (n0 * (1 - a) ^ 2) = (1 / 2) * (n0 * (1 - a) ^ 2) := rfl
    have hineq : 8 * (1 + a) * K1 ≤ (1 / 2) * (n0 * (1 - a) ^ 2) := by
      rw [hL]
      have := Rat.mul_le_mul_of_nonneg_left hstep (by grind : (0 : Rat) ≤ 1 / 2)
      exact this
    have hposden : 0 < n0 * (1 - a) ^ 2 := Rat.mul_pos hn0 (rat_sq_pos h1a)
    exact (rat_div_le_iff hposden).mpr (by simpa [Rat.mul_comm] using hineq)
  · intro h
    have hposden : 0 < n0 * (1 - a) ^ 2 := Rat.mul_pos hn0 (rat_sq_pos h1a)
    have hineq := (rat_div_le_iff hposden).mp h
    have h2 : (8 * (1 + a) * K1) * 2 ≤ ((1 / 2) * (n0 * (1 - a) ^ 2)) * 2 :=
      Rat.mul_le_mul_of_nonneg_right hineq (by grind : (0 : Rat) ≤ 2)
    have hL : (8 * (1 + a) * K1) * 2 = K1 * (16 * (1 + a)) := by grind
    have hR : ((1 / 2) * (n0 * (1 - a) ^ 2)) * 2 = n0 * (1 - a) ^ 2 := by grind
    rw [hL, hR] at h2
    exact (rat_le_div_iff hden).mpr (by simpa [Rat.mul_comm] using h2)

/-! ## Two-state rational transfer / chi-square SDPI core -/

/-- A reversible two-state Markov kernel with transitions
`P = [[a, 1-a], [1-d, d]]`. -/
structure TwoState where
  a : Rat
  d : Rat

namespace TwoState

/-- Off-diagonal transition out of state 0. -/
def b (T : TwoState) : Rat := 1 - T.a

/-- Off-diagonal transition out of state 1. -/
def c (T : TwoState) : Rat := 1 - T.d

/-- Second eigenvalue `lambda = a + d - 1 = a - c = d - b`. -/
def lam (T : TwoState) : Rat := T.a + T.d - 1

/-- Stationary weights `pi0 = c/(b+c)`, `pi1 = b/(b+c)`. -/
def pi0 (T : TwoState) : Rat := T.c / (T.b + T.c)
def pi1 (T : TwoState) : Rat := T.b / (T.b + T.c)

/-- Action of the kernel on an observable `(x, y)`. -/
def P0 (T : TwoState) (x y : Rat) : Rat := T.a * x + T.b * y
def P1 (T : TwoState) (x y : Rat) : Rat := T.c * x + T.d * y

/-- Stationarity `pi0 a + pi1 c = pi0` (and `pi0 b + pi1 d = pi1`). -/
theorem stationary (T : TwoState) (_hbc : T.b + T.c ≠ 0) :
    T.pi0 * T.a + T.pi1 * T.c = T.pi0 ∧
    T.pi0 * T.b + T.pi1 * T.d = T.pi1 := by
  unfold pi0 pi1 b c
  constructor
  · simp only [Rat.div_def]
    grind
  · simp only [Rat.div_def]
    grind

/-- Mean-zero observables in the two-state model are scalar multiples of
`(b, -c)`. -/
theorem meanZero_scale (T : TwoState) (hb : T.b ≠ 0) (hbc : T.b + T.c ≠ 0)
    (x y : Rat) (hmz : T.pi0 * x + T.pi1 * y = 0) :
    x = (x / T.b) * T.b ∧ y = -((x / T.b) * T.c) := by
  have hcore : T.c * x + T.b * y = 0 := by
    unfold pi0 pi1 at hmz
    simp only [Rat.div_def] at hmz
    have hsum : (T.b + T.c) ≠ 0 := hbc
    have hmul := congrArg (fun t => t * (T.b + T.c)) hmz
    have h1 : (T.c * (T.b + T.c)⁻¹ * x + T.b * (T.b + T.c)⁻¹ * y) * (T.b + T.c) =
        T.c * x + T.b * y := by
      have hinv : (T.b + T.c) * (T.b + T.c)⁻¹ = 1 := Rat.mul_inv_cancel _ hsum
      grind
    rw [h1, Rat.zero_mul] at hmul
    exact hmul
  constructor
  · simp only [Rat.div_def]
    grind
  · have hx := (show x = (x / T.b) * T.b by simp only [Rat.div_def]; grind)
    rw [hx] at hcore
    have hfac : T.c * ((x / T.b) * T.b) + T.b * y = T.b * (T.c * (x / T.b) + y) := by grind
    rw [hfac] at hcore
    have hdiv : T.c * (x / T.b) + y = 0 := by
      rcases Rat.mul_eq_zero.mp hcore with h | h
      · exact absurd h hb
      · exact h
    grind

/-- **Exact two-state chi-square SDPI / transfer contraction theorem.**
Every mean-zero observable is an eigenvector of the transfer kernel with
eigenvalue `lambda = a + d - 1`; hence its stationary variance contracts by
exactly `lambda^2`. -/
theorem eigenmode (T : TwoState) (hb : T.b ≠ 0) (hbc : T.b + T.c ≠ 0)
    (x y : Rat) (hmz : T.pi0 * x + T.pi1 * y = 0) :
    T.P0 x y = T.lam * x ∧ T.P1 x y = T.lam * y := by
  obtain ⟨hx, hy⟩ := T.meanZero_scale hb hbc x y hmz
  have hlam : T.lam = T.a - T.c := by unfold lam c; grind
  have hlamb : T.lam = T.d - T.b := by unfold lam b; grind
  constructor
  · unfold P0
    rw [hx, hy, hlam]
    grind
  · unfold P1
    rw [hx, hy, hlamb]
    grind

theorem chiSq_contraction (T : TwoState) (hb : T.b ≠ 0) (hbc : T.b + T.c ≠ 0)
    (x y : Rat) (hmz : T.pi0 * x + T.pi1 * y = 0) :
    T.pi0 * (T.P0 x y) ^ 2 + T.pi1 * (T.P1 x y) ^ 2 =
      T.lam ^ 2 * (T.pi0 * x ^ 2 + T.pi1 * y ^ 2) := by
  obtain ⟨h0, h1⟩ := T.eigenmode hb hbc x y hmz
  rw [h0, h1]
  simp only [rat_pow_two]
  grind

/-- For any stochastic two-state kernel (`0 <= a,d <= 1`), `lambda^2 <= 1`. -/
theorem lam_sq_le_one (T : TwoState) (ha0 : 0 ≤ T.a) (ha1 : T.a ≤ 1)
    (hd0 : 0 ≤ T.d) (hd1 : T.d ≤ 1) : T.lam ^ 2 ≤ 1 := by
  rw [rat_pow_two]
  have h1 : 0 ≤ 1 - T.lam := by unfold lam; grind
  have h2 : 0 ≤ 1 + T.lam := by unfold lam; grind
  have hprod := Rat.mul_nonneg h1 h2
  have hEq : (1 - T.lam) * (1 + T.lam) = 1 - T.lam * T.lam := by grind
  rw [hEq] at hprod
  grind

/-- Calibration kernel `a = d = 3/4`: stationary weights `(1/2, 1/2)`,
second eigenvalue `1/2`, and the mean-zero vector `(1, -1)` contracts by
exactly `1/4`. -/
def halfKernel : TwoState := ⟨3 / 4, 3 / 4⟩

theorem halfKernel_data :
    halfKernel.pi0 = 1 / 2 ∧ halfKernel.pi1 = 1 / 2 ∧
      halfKernel.lam = 1 / 2 ∧
      halfKernel.P0 1 (-1) = 1 / 2 ∧ halfKernel.P1 1 (-1) = -1 / 2 := by
  unfold halfKernel pi0 pi1 lam P0 P1 b c
  simp only [Rat.div_def]
  grind

theorem halfKernel_contraction :
    halfKernel.pi0 * (halfKernel.P0 1 (-1)) ^ 2 +
        halfKernel.pi1 * (halfKernel.P1 1 (-1)) ^ 2 =
      (1 / 4) * (halfKernel.pi0 * (1 : Rat) ^ 2 +
        halfKernel.pi1 * ((-1 : Rat)) ^ 2) := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := halfKernel_data
  rw [h0, h1, h3, h4]
  simp only [rat_pow_two]
  grind

end TwoState

/-! ## Axiom audit for capstone declarations (`#print axioms` output) -/

#print axioms dyadic_prod_bound
#print axioms geomTail_eq
#print axioms dyadicTermSum_eq
#print axioms Kof_boundary
#print axioms Kof_boundary_a0
#print axioms boundary_formula_diff
#print axioms calibration_K
#print axioms calibration_Kstar
#print axioms Kof_strictAnti
#print axioms threshold_equiv
#print axioms TwoState.eigenmode
#print axioms TwoState.chiSq_contraction
#print axioms TwoState.lam_sq_le_one
#print axioms TwoState.halfKernel_contraction

end YM.W37.RationalSDPITransfer
