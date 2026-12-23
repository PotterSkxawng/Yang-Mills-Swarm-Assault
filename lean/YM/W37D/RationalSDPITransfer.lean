import Init

/-!
# report.RationalSDPITransfer

Self-contained rational (`Rat`, Lean core only, no Mathlib) formalization of two
algebraic cores of the SDPI/transfer Gram-closure consumer chain:

1. **Margin-scale optimization** (report-286, New Theorem 2; `SDPI_GRAM_CLOSE`
   Proposition 3): with fixed coarse ratio `a` (`u0 = 1+a`), Gram margin
   `m > 0`, `u = u0 + m`, and Gram constant
   `K(m) = K0 + 2 K1 + 4 u K1 / m = K0 + 6 K1 + 4 K1 u0 / m`,
   the sign of the objective derivative `d/dm [ log u + 2 K(m)/n0 ]`
   (equivalently `f(m) = -log u - 2 K(m)/n0 = log ϖ(m)`, since
   `min(1/2,1/u) = 1/u` for `u >= 2`) is exactly the sign of
   `-(m^2 - c (m + u0))` with `c = 8 u0 K1 / n0`.
   The boundary threshold is
   `K1* = n0 (1-a)^2 / (16 (1+a))` (`0 <= a < 1`);
   for `K1 <= K1*` the quadratic `g(m) = m^2 - c (m+u0)` is nonnegative on
   `m >= 1-a` (objective nonincreasing on `u >= 2`), while for `K1 > K1*`
   there is a unique positive root `r > 1-a` and `g(m)` is negative below `r`
   and positive above `r` (objective maximizes at `u = u0 + r`).

   The transcendental bridge is elementary and one-line:
   `Real.log x <= x-1` / `Real.log x >= (x-1)/x`, monotonicity of `Real.exp`,
   so no calculus is needed to read off the optimizer from the rational signs.

2. **Dyadic tower summability factor** (report-286 New Theorem 1): exact finite
   geometric-sum identity `(1-q) * sum_{j<k} q^j = 1 - q^k` over `Rat`, the
   bound `sum_{j<k} q^j <= 1/(1-q)` for `0 <= q < 1` (giving the prefactor
   `1/(1-2^{-p})` in `Gamma_k <= exp(K n0^{-p}/(1-2^{-p}))`), and the exact
   specialization `q = 1/2` giving the `2K/n0` factor.

All declarations are fully proved with Lean's kernel and standard axioms only
(`propext`, `Classical.choice`, `Quot.sound` as applicable); no `sorry`,
no `axiom`, no `native_decide`.
-/

namespace YM.W37D

/-! ## Rational helpers -/

theorem rat_sq_nonneg_w37 (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_pow_two_w37 (x : Rat) : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp

theorem rat_pow_nonneg_w37 (q : Rat) (hq : 0 ≤ q) (k : Nat) : 0 ≤ q ^ k := by
  induction k with
  | zero =>
      have hone : (0 : Rat) ≤ 1 := Rat.le_of_lt (by grind)
      simpa using hone
  | succ n ih =>
      rw [Rat.pow_succ]
      exact Rat.mul_nonneg ih hq

theorem rat_div_pos_w37 {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg_w37 {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_le_div_iff_w37 {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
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

theorem rat_div_le_iff_w37 {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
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

theorem rat_div_le_div_right_w37 {a b c : Rat} (h : a ≤ b) (hc : 0 < c) :
    a / c ≤ b / c := by
  rw [Rat.div_def, Rat.div_def]
  exact Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))

theorem rat_div_le_div_left_w37 {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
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
    rw [rat_le_div_iff_w37 hc, Rat.one_mul]
    exact h
  have hmul : a ≤ a * (b / c) := by
    have := Rat.mul_le_mul_of_nonneg_left hbc ha
    rwa [Rat.mul_one] at this
  have heq : a * (b / c) = (a / c) * b := by grind
  rw [rat_div_le_iff_w37 hbpos]
  rw [← heq]
  exact hmul

theorem rat_mul_neg_of_neg_of_pos_w37 {a b : Rat} (ha : a < 0) (hb : 0 < b) :
    a * b < 0 := by
  have hpa : 0 < -a := by grind
  have hpos : 0 < (-a) * b := Rat.mul_pos hpa hb
  have heq : a * b = -((-a) * b) := by grind
  rw [heq]
  grind

/-! ## Margin-scale optimization core -/

/-- `u0 = 1 + a` (the fixed part `1+a` of the edge bound `C_A^0 = 1+a+m`). -/
def u0 (a : Rat) : Rat := 1 + a

/-- Objective-derivative quadratic coefficient `c = 8 u0 K1 / n0`. -/
def cParam (n0 u0 K1 : Rat) : Rat := 8 * u0 * K1 / n0

/-- Gram closure constant `K(m) = K0 + 2 K1 + 4 (u0+m) K1 / m`. -/
def Kfun (K0 K1 u0 m : Rat) : Rat := K0 + 2 * K1 + 4 * (u0 + m) * K1 / m

/-- Stationarity polynomial `g(m) = m^2 - c (m + u0)`. -/
def gPoly (c u0 m : Rat) : Rat := m ^ 2 - c * (m + u0)

/-- Exact boundary threshold `K1* = n0 (1-a)^2 / (16 (1+a))`. -/
def K1star (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- Normalized `K` minus its constant part: `K(m) = K0 + 6 K1 + 4 K1 u0 / m`. -/
theorem Kfun_const (K0 K1 u0 m : Rat) (hm : m ≠ 0) :
    Kfun K0 K1 u0 m = K0 + 6 * K1 + 4 * K1 * u0 / m := by
  unfold Kfun
  simp only [Rat.div_def]
  grind

/-- Exact difference formula: for `m, r ≠ 0`,
`K(m) - K(r) = 4 K1 u0 (1/m - 1/r)` (monotone decreasing in `m` if `K1,u0 ≥ 0`). -/
theorem Kfun_diff (K0 K1 u0 m r : Rat) (hm : m ≠ 0) (hr : r ≠ 0) :
    Kfun K0 K1 u0 m - Kfun K0 K1 u0 r = 4 * K1 * u0 * (1 / m - 1 / r) := by
  rw [Kfun_const K0 K1 u0 m hm, Kfun_const K0 K1 u0 r hr]
  simp only [Rat.div_def]
  grind

/-- Exact derivative-numerator identity:
`c/m^2 - 1/(u0+m) = -g(m) / ((u0+m) m^2)`.
The left side is `d/dm [-log(u0+m) - (2/n0) K(m)]` with `c = 8 u0 K1/n0`. -/
theorem derivative_identity (c u0 m : Rat) (hm : m ≠ 0) (hu : u0 + m ≠ 0) :
    c / m ^ 2 - 1 / (u0 + m) =
      - gPoly c u0 m / ((u0 + m) * m ^ 2) := by
  unfold gPoly
  simp only [Rat.div_def]
  grind

/-- At the boundary `m = 1-a` (`u0 + m = 2`), the stationarity polynomial is
`g(1-a) = (1-a)^2 - 2 c`. -/
theorem gPoly_boundary (n0 a K1 : Rat) :
    gPoly (cParam n0 (u0 a) K1) (u0 a) (1 - a) =
      (1 - a) ^ 2 - 2 * cParam n0 (u0 a) K1 := by
  unfold gPoly cParam u0
  simp only [Rat.div_def]
  grind

/-- **Exact boundary threshold equivalence**: for `n0 > 0`, `a >= 0`,
`g(1-a) >= 0` iff `K1 <= K1*` (where `c = cParam n0 (1+a) K1`). -/
theorem boundary_threshold_iff (n0 a K1 : Rat) (hn0 : 0 < n0) (ha : 0 ≤ a) :
    0 ≤ gPoly (cParam n0 (u0 a) K1) (u0 a) (1 - a) ↔ K1 ≤ K1star n0 a := by
  rw [gPoly_boundary]
  unfold cParam K1star u0
  have h1a : 0 < 16 * (1 + a) := Rat.mul_pos (by grind) (by grind)
  have h2 : 2 * (8 * (1 + a) * K1 / n0) = 16 * (1 + a) * K1 / n0 := by
    simp only [Rat.div_def]; grind
  rw [h2]
  constructor
  · intro h
    have h' := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hn0)
    have hEq : ((1 - a) ^ 2 - 16 * (1 + a) * K1 / n0) * n0 =
        (1 - a) ^ 2 * n0 - 16 * (1 + a) * K1 := by
      simp only [Rat.div_def]
      have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
      grind
    rw [hEq] at h'
    have hmul : 16 * (1 + a) * K1 ≤ (1 - a) ^ 2 * n0 := by
      rw [Rat.le_iff_sub_nonneg]
      grind
    rw [rat_le_div_iff_w37 h1a]
    calc K1 * (16 * (1 + a)) = 16 * (1 + a) * K1 := by grind
      _ ≤ (1 - a) ^ 2 * n0 := hmul
      _ = n0 * (1 - a) ^ 2 := by grind
  · intro hle
    rw [rat_le_div_iff_w37 h1a] at hle
    have hK : 16 * (1 + a) * K1 ≤ (1 - a) ^ 2 * n0 := by grind
    have hdiv : 16 * (1 + a) * K1 / n0 ≤ (1 - a) ^ 2 := by
      rw [rat_div_le_iff_w37 hn0]
      grind
    have hgoal : 0 ≤ (1 - a) ^ 2 - 16 * (1 + a) * K1 / n0 := by
      rw [Rat.le_iff_sub_nonneg]
      grind
    exact hgoal

/-- Factorization at a positive root `r`: if `g(r) = 0` and `r ≠ 0`, then
`g(m) = (m - r) (m + c u0 / r)` for every `m`. -/
theorem gPoly_root_factor (c u0 m r : Rat) (hr : r ≠ 0)
    (hroot : gPoly c u0 r = 0) :
    gPoly c u0 m = (m - r) * (m + c * u0 / r) := by
  have hcu : c * u0 = r ^ 2 - c * r := by
    unfold gPoly at hroot
    grind
  unfold gPoly
  simp only [Rat.div_def] at hcu ⊢
  grind

/-- Nonnegativity of the second factor at a positive root: if `c ≥ 0`,
`u0 ≥ 0`, `r > 0` and `g(r)=0`, then `0 ≤ c u0 / r`. -/
theorem gPoly_second_factor_pos (c u0 r : Rat) (hc : 0 ≤ c) (hu0 : 0 ≤ u0)
    (hr : 0 < r) (hroot : gPoly c u0 r = 0) : 0 ≤ c * u0 / r := by
  have hrne : r ≠ 0 := Rat.ne_of_gt hr
  have hrr : r ^ 2 = r * r := rat_pow_two_w37 r
  have hreq : c * (r + u0) = r ^ 2 := by
    unfold gPoly at hroot
    grind
  have hcpos : 0 < c := by
    rcases Rat.le_iff_lt_or_eq.mp hc with hlt | heq
    · exact hlt
    · exfalso
      have hcz : c = 0 := heq.symm
      rw [hcz, Rat.zero_mul] at hreq
      rw [hrr] at hreq
      rcases Rat.mul_eq_zero.mp hreq.symm with h | h
      · exact hrne h
      · exact hrne h
  exact rat_div_nonneg_w37 (Rat.mul_nonneg (Rat.le_of_lt hcpos) hu0) hr

/-- If `c >= 0`, `u0 >= 0`, `r > 0` is a positive root of `g`, then `g(m) < 0`
for `0 < m < r` and `g(m) > 0` for `m > r`. -/
theorem gPoly_sign_of_root (c u0 m r : Rat) (hc : 0 ≤ c) (hu0 : 0 ≤ u0)
    (hr : 0 < r) (hroot : gPoly c u0 r = 0) :
    (0 < m → m < r → gPoly c u0 m < 0) ∧ (r < m → 0 < gPoly c u0 m) := by
  have hrne : r ≠ 0 := Rat.ne_of_gt hr
  have hfac := gPoly_root_factor c u0 m r hrne hroot
  have hsec := gPoly_second_factor_pos c u0 r hc hu0 hr hroot
  constructor
  · intro hm0 hmr
    rw [hfac]
    have hneg : m - r < 0 := by grind
    have hpos : 0 < m + c * u0 / r := by grind
    exact rat_mul_neg_of_neg_of_pos_w37 hneg hpos
  · intro hrm
    rw [hfac]
    have hpos1 : 0 < m - r := by grind
    have hpos2 : 0 < m + c * u0 / r := by grind
    exact Rat.mul_pos hpos1 hpos2

/-- **Boundary regime theorem (`K1 <= K1*`).** For `0 <= a < 1`, `n0 > 0`,
`K1 >= 0`, `K1 <= K1star n0 a`, the stationarity polynomial is nonnegative on
the whole half-line `m >= 1-a` (so the objective is nonincreasing on `u >= 2`,
hence the optimum is at `u = 2`, `m = 1-a`). -/
theorem gPoly_nonneg_of_le_threshold (n0 a K1 m : Rat)
    (hn0 : 0 < n0) (ha : 0 ≤ a) (ha1 : a < 1) (hK1 : 0 ≤ K1)
    (hle : K1 ≤ K1star n0 a) (hm : 1 - a ≤ m) :
    0 ≤ gPoly (cParam n0 (u0 a) K1) (u0 a) m := by
  let c := cParam n0 (u0 a) K1
  let m2 := 1 - a
  have hm2pos : 0 < m2 := by grind
  have hu0pos : 0 < u0 a := by unfold u0; grind
  have hcge0 : 0 ≤ c := by
    show 0 ≤ cParam n0 (u0 a) K1
    unfold cParam
    exact rat_div_nonneg_w37
      (Rat.mul_nonneg (Rat.mul_nonneg (by grind) (Rat.le_of_lt hu0pos)) hK1) hn0
  have hc_le : c ≤ m2 ^ 2 / 2 := by
    show cParam n0 (u0 a) K1 ≤ m2 ^ 2 / 2
    unfold K1star at hle
    unfold cParam
    have hpos : 0 < 16 * (1 + a) := Rat.mul_pos (by grind) (by grind)
    have hle' : K1 * (16 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
      rw [rat_le_div_iff_w37 hpos] at hle
      grind
    rw [rat_div_le_iff_w37 hn0]
    show 8 * (1 + a) * K1 ≤ (1 - a) ^ 2 / 2 * n0
    have hle'' : 16 * (1 + a) * K1 ≤ (1 - a) ^ 2 * n0 := by grind
    have h2 : 16 * (1 + a) * K1 / 2 ≤ (1 - a) ^ 2 * n0 / 2 :=
      rat_div_le_div_right_w37 hle'' (by grind : (0 : Rat) < 2)
    have h2' : 16 * (1 + a) * K1 / 2 ≤ (1 - a) ^ 2 / 2 * n0 := by
      have heq : (1 - a) ^ 2 * n0 / 2 = (1 - a) ^ 2 / 2 * n0 := by
        simp only [Rat.div_def]; grind
      rwa [heq] at h2
    have h8 : 8 * (1 + a) * K1 ≤ 16 * (1 + a) * K1 / 2 := by
      rw [rat_le_div_iff_w37 (by grind : (0 : Rat) < 2)]
      grind
    exact Rat.le_trans h8 h2'
  have hg2 : 0 ≤ gPoly c (u0 a) m2 := by
    have h := (boundary_threshold_iff n0 a K1 hn0 ha).mpr hle
    have hEq : gPoly (cParam n0 (u0 a) K1) (u0 a) (1 - a) = gPoly c (u0 a) m2 := rfl
    rwa [hEq] at h
  have hdiff : gPoly c (u0 a) m - gPoly c (u0 a) m2 =
      (m - m2) * (m + m2 - c) := by
    unfold gPoly
    grind
  have hm2le1 : m2 ≤ 1 := by grind
  have hsq : m2 ^ 2 ≤ 2 * m2 := by
    have h2 : m2 ^ 2 = m2 * m2 := rat_pow_two_w37 m2
    rw [h2]
    have := Rat.mul_le_mul_of_nonneg_right hm2le1 (Rat.le_of_lt hm2pos)
    grind
  have hhalf : m2 ^ 2 / 2 ≤ m2 := by
    rw [rat_div_le_iff_w37 (by grind : (0 : Rat) < 2)]
    grind
  have hfac_nonneg : 0 ≤ (m - m2) * (m + m2 - c) := by
    apply Rat.mul_nonneg
    · grind
    · have hc2 : c ≤ m2 := Rat.le_trans hc_le hhalf
      grind
  have hsum : gPoly c (u0 a) m = gPoly c (u0 a) m2 + (m - m2) * (m + m2 - c) := by
    grind
  rw [hsum]
  exact Rat.add_nonneg hg2 hfac_nonneg

/-- **Interior regime theorem (`K1 > K1*`).** If `r > 1-a` is any positive
rational root of `g(r) = 0`, then `g(m) < 0` on `0 < m < r` and `g(m) > 0`
on `m > r`; in particular the objective increases up to `r` and decreases
after `r`. -/
theorem interior_root_sandwich (n0 a K1 r : Rat) (hn0 : 0 < n0) (ha : 0 ≤ a)
    (hK1 : 0 ≤ K1) (hr : 0 < r) (_hrgt : 1 - a < r)
    (hroot : gPoly (cParam n0 (u0 a) K1) (u0 a) r = 0) :
    (∀ m : Rat, 0 < m → m < r → gPoly (cParam n0 (u0 a) K1) (u0 a) m < 0) ∧
    (∀ m : Rat, r < m → 0 < gPoly (cParam n0 (u0 a) K1) (u0 a) m) := by
  have hc : 0 ≤ cParam n0 (u0 a) K1 := by
    unfold cParam u0
    exact rat_div_nonneg_w37 (Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) hK1) hn0
  have hu0 : 0 ≤ u0 a := by unfold u0; grind
  constructor
  · intro m hm0 hmr
    exact (gPoly_sign_of_root (cParam n0 (u0 a) K1) (u0 a) m r hc hu0 hr hroot).1 hm0 hmr
  · intro m hrm
    exact (gPoly_sign_of_root (cParam n0 (u0 a) K1) (u0 a) m r hc hu0 hr hroot).2 hrm

/-- Exact threshold value at `a = 0`, `n0 = 2`: `K1* = 1/8`. -/
theorem K1star_a0_n2 : K1star 2 0 = 1 / 8 := by
  unfold K1star
  simp only [Rat.div_def]
  grind

/-- At the boundary `a = 0` (`u0 = 1`), `m = 1`, `u = 2`, the Gram constant is
`K(1) = K0 + 10 K1` (equivalently `K0 + 2 K1 + 8 K1`). -/
theorem Kfun_boundary_a0 (K0 K1 : Rat) :
    Kfun K0 K1 1 1 = K0 + 10 * K1 := by
  unfold Kfun
  simp only [Rat.div_def]
  grind

/-- Exact rational calibration of the interior root bracket for the table row
`K0 = 0, K1 = 1, n0 = 2, a = 0` (`c = 4`): `r_lo = 1207/250 = 4.828` has
`g(r_lo) < 0` and `r_hi = 4829/1000 = 4.829` has `g(r_hi) > 0`. -/
theorem interior_root_bracket :
    gPoly (cParam 2 1 1) 1 (1207 / 250) < 0 ∧
    0 < gPoly (cParam 2 1 1) 1 (4829 / 1000) := by
  constructor
  · unfold gPoly cParam
    simp only [Rat.div_def, rat_pow_two_w37]
    grind
  · unfold gPoly cParam
    simp only [Rat.div_def, rat_pow_two_w37]
    grind

/-- Exact boundary value at the threshold row `K1 = 1/8, n0 = 2, a = 0`:
`g(1) = 0` and `K(1) = K0 + 5/4`. -/
theorem threshold_row_calibration (K0 : Rat) :
    gPoly (cParam 2 1 (1 / 8)) 1 1 = 0 ∧
    Kfun K0 (1 / 8) 1 1 = K0 + 5 / 4 := by
  constructor
  · unfold gPoly cParam
    simp only [Rat.div_def, rat_pow_two_w37]
    grind
  · unfold Kfun
    simp only [Rat.div_def]
    grind

/-- Rational objective-surrogate evaluation at the lower root bracket endpoint:
`K(1207/250) = 2 + 4 * (1207/250 + 1) / (1207/250) = 2414/606`. -/
theorem interior_root_bracket_K :
    Kfun 0 1 1 (1207 / 250) = 8242 / 1207 := by
  unfold Kfun
  simp only [Rat.div_def]
  grind

/-! ## Dyadic tower geometric-sum core -/

/-- Finite geometric sum `sum_{j=0}^{k-1} q^j`. -/
def geomSum (q : Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => geomSum q k + q ^ k

theorem geomSum_succ (q : Rat) (k : Nat) :
    geomSum q (k + 1) = geomSum q k + q ^ k := rfl

theorem geomSum_mul (q : Rat) (k : Nat) :
    (1 - q) * geomSum q k = 1 - q ^ k := by
  induction k with
  | zero =>
      show (1 - q) * 0 = 1 - q ^ 0
      rw [Rat.mul_zero, Rat.pow_zero]
      exact Rat.sub_self.symm
  | succ k ih =>
      rw [geomSum_succ]
      have hpow : q ^ (k + 1) = q ^ k * q := Rat.pow_succ q k
      have hdist : (1 - q) * (geomSum q k + q ^ k) =
          (1 - q) * geomSum q k + (1 - q) * q ^ k := by grind
      rw [hdist, ih, hpow]
      have hq : (1 - q) * q ^ k = q ^ k - q ^ k * q := by grind
      rw [hq]
      grind

theorem geomSum_nonneg (q : Rat) (hq0 : 0 ≤ q) (k : Nat) : 0 ≤ geomSum q k := by
  induction k with
  | zero =>
      show (0 : Rat) ≤ 0
      exact Rat.le_refl
  | succ k ih =>
      rw [geomSum_succ]
      exact Rat.add_nonneg ih (rat_pow_nonneg_w37 q hq0 k)

/-- **Tower-summability geometric factor**: for `0 <= q < 1` and every depth `k`,
`sum_{j=0}^{k-1} q^j <= 1/(1-q)`. With `q = 2^{-p}` this is the exact prefactor
`1/(1-2^{-p})` of `Gamma_k <= exp(K n0^{-p}/(1-2^{-p}))`. -/
theorem geomSum_le_inv (q : Rat) (hq0 : 0 ≤ q) (hq1 : q < 1) (k : Nat) :
    geomSum q k ≤ 1 / (1 - q) := by
  have hpos : 0 < 1 - q := by grind
  rw [rat_le_div_iff_w37 hpos]
  have hmul := geomSum_mul q k
  have hpow : 0 ≤ q ^ k := rat_pow_nonneg_w37 q hq0 k
  have hle : 1 - q ^ k ≤ 1 := by grind
  have hcomm : geomSum q k * (1 - q) = (1 - q) * geomSum q k := Rat.mul_comm _ _
  rw [hcomm, hmul]
  exact hle

/-- Exact specialization `q = 1/2`: `sum_{j<k} 2^{-j} <= 2`, the `2K/n_0`
factor of the `p = 1` dyadic tower bound. -/
theorem geomSum_half_le_two (k : Nat) : geomSum (1 / 2) k ≤ 2 := by
  have h := geomSum_le_inv (1 / 2) (by grind) (by grind) k
  have heq : (1 : Rat) / (1 - 1 / 2) = 2 := by
    simp only [Rat.div_def]; grind
  rwa [heq] at h

/-- Exact finite identity at `q = 1/2`: `geomSum (1/2) k = 2 * (1 - (1/2)^k)`. -/
theorem geomSum_half_identity (k : Nat) :
    geomSum (1 / 2) k = 2 * (1 - (1 / 2) ^ k) := by
  have h := geomSum_mul (1 / 2) k
  have hhalf : (1 : Rat) - 1 / 2 = 1 / 2 := by grind
  rw [hhalf] at h
  have h1 : geomSum (1 / 2) k = 2 * ((1 / 2) * geomSum (1 / 2) k) := by grind
  rw [h1, h]

end YM.W37D
