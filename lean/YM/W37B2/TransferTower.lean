import Init

/-!
# YM.W37B2.TransferTower

B2 (breach-independent) rational tower-summability core for the dyadic
SDPI/Gram closure.

Context. `research/SDPI_GRAM_CLOSE.md` (report-01), Lemma 2 and Proposition 3,
proves the per-step conditional Gram closure: at a dyadic step `n' = 2 n`,
assume

  (alpha) `alpha <= CA0 - m`  (`m > 0`),
  (B1)    `beta0 <= 1 + K0/n`,
  (B2)    `kappa <= K1/n`.

Then `S(n', n; CA0, CB)` holds with
`CB = 1 + K/n`, `K = K0 + 2 K1 + 4 CA0 K1 / m`.
The report then bounds the dyadic tower product
`prod_{j=1}^k (1 + K/n_j)` (`n_j = 2^j n0`) by `exp(2K/n0)`.

This file gives an independent, purely rational proof of the summability
conclusion with no `Real.exp` / `Real.log`:

* `gp_bound`: for any finite list of nonnegative rationals `a_j` with total
  `S < 1`, `prod_j (1 + a_j) <= 1 / (1 - S)`.
* `dyadicW_sum`: the dyadic weights `w_j = 1/2^j` satisfy
  `sum_{j=1}^k w_j = 1 - 1/2^k < 1`.
* `tower_product_bound`: for `K >= 0`, `n0 > 0`, `K < n0`,
  `prod_{j=1}^k (1 + K/(2^j n0)) <= 1 / (1 - K/n0)` for every `k`.

Consequently the finite dyadic Gram products are bounded uniformly in `k` by
the explicit rational constant `1/(1 - K/n0)` whenever `0 <= K < n0`
(equivalently `n0 > K`), and the infinite product converges.

Self-contained over Lean core `Rat`; no Mathlib import, no `sorry`, no custom
`axiom`, no `native_decide`.  All declarations are fully proved.
-/

namespace YM.W37B2

/-! ## Rational order/field helpers -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

/-- Rewriting `a ≤ c / b` to `a * b ≤ c` for `b > 0`. -/
theorem rat_le_div_iff' {a b c : Rat} (hb : 0 < b) : a ≤ c / b ↔ a * b ≤ c := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (c / b) * b = c := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b * b⁻¹ ≤ c * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : a * b * b⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : c * b⁻¹ = c / b := rfl
    rwa [h2, h3] at h'

/-- Rewriting `a / b ≤ c` to `a ≤ c * b` for `b > 0`. -/
theorem rat_div_le_iff' {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ hbne, Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have hbinvpos : 0 < b⁻¹ := (Rat.inv_pos).mpr hb
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hbinvpos)
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hbne, Rat.mul_one]
    rw [h2] at h1
    rw [Rat.div_def]
    exact h1

/-- Rewriting `a / b ≤ 1` to `a ≤ b` for `b > 0`. -/
theorem rat_div_le_one_iff {a b : Rat} (hb : 0 < b) : a / b ≤ 1 ↔ a ≤ b := by
  have h := rat_div_le_iff' (a := a) (b := b) (c := 1) hb
  rw [Rat.one_mul] at h
  exact h

/-- Transitivity `a < b ≤ c → a < c` for `Rat`. -/
theorem rat_lt_of_lt_of_le {a b c : Rat} (h : a < b) (hbc : b ≤ c) : a < c := by
  refine Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans (Rat.le_of_lt h) hbc, ?_⟩
  intro hca
  exact (Rat.not_le.mpr h) (Rat.le_trans hbc hca)

/-- Transitivity `a ≤ b < c → a < c` for `Rat`. -/
theorem rat_lt_of_le_of_lt {a b c : Rat} (hab : a ≤ b) (h : b < c) : a < c := by
  refine Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans hab (Rat.le_of_lt h), ?_⟩
  intro hca
  exact (Rat.not_le.mpr h) (Rat.le_trans hca hab)

/-- Positivity of a sum of a positive and a nonnegative rational. -/
theorem rat_add_pos_of_pos_of_nonneg {x y : Rat} (hx : 0 < x) (hy : 0 ≤ y) :
    0 < x + y := by
  have hle : x ≤ x + y := by
    have h := (Rat.add_le_add_left (c := x)).mpr hy
    have hx0 : x + 0 = x := Rat.add_zero x
    rwa [hx0] at h
  have h0le : 0 ≤ x + y := Rat.le_trans (Rat.le_of_lt hx) hle
  refine Rat.lt_of_le_of_ne h0le ?_
  intro h0
  have hxle0 : x ≤ 0 := by
    have h' : x ≤ x + y := hle
    rw [← h0] at h'
    exact h'
  exact (Rat.not_le.mpr hx) hxle0

/-- Positivity of `1 - T` from `T < 1`. -/
theorem one_sub_pos_of_lt_one {T : Rat} (hT : T < 1) : 0 < 1 - T :=
  (Rat.lt_iff_sub_pos T 1).mp hT

/-- Comparison of reciprocals: `1/b ≤ 1/a` when `0 < a ≤ b`. -/
theorem one_div_le_one_div {a b : Rat} (ha : 0 < a) (hab : a ≤ b) :
    1 / b ≤ 1 / a := by
  have hb0 : 0 ≤ b := Rat.le_trans (Rat.le_of_lt ha) hab
  have hbne : (0 : Rat) ≠ b := by
    intro h0
    rw [← h0] at hab
    exact (Rat.ne_of_gt ha) (Rat.le_antisymm hab (Rat.le_of_lt ha))
  have hb : 0 < b := Rat.lt_of_le_of_ne hb0 hbne
  rw [rat_le_div_iff' (a := 1 / b) (b := a) (c := 1) ha]
  have h1 : (1 / b) * a = a / b := by rw [Rat.div_def, Rat.div_def]; grind
  rw [h1]
  rw [rat_div_le_one_iff hb]
  exact hab

/-- Step inequality for the product bound:
`(1+a) * (1/(1-T)) ≤ 1/(1-(a+T))` for `a,T ≥ 0`, `a + T < 1`. -/
theorem one_div_step {a T : Rat} (ha : 0 ≤ a) (hT : 0 ≤ T) (hS1 : a + T < 1) :
    (1 + a) * (1 / (1 - T)) ≤ 1 / (1 - (a + T)) := by
  have h1S : 0 < 1 - (a + T) := one_sub_pos_of_lt_one hS1
  have h1T : 0 < 1 - T := by
    have heq : 1 - T = (1 - (a + T)) + a := by
      rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
      grind
    rw [heq]
    exact rat_add_pos_of_pos_of_nonneg h1S ha
  rw [rat_le_div_iff' (a := (1 + a) * (1 / (1 - T))) (b := 1 - (a + T)) (c := 1) h1S]
  have hEq : (1 + a) * (1 / (1 - T)) * (1 - (a + T))
      = ((1 + a) * (1 - (a + T))) / (1 - T) := by
    rw [Rat.div_def, Rat.div_def]
    grind
  rw [hEq]
  rw [rat_div_le_iff' (a := (1 + a) * (1 - (a + T))) (b := 1 - T) (c := 1) h1T]
  rw [Rat.one_mul]
  have hfact : (1 - T) - (1 + a) * (1 - (a + T)) = a * (a + T) := by
    rw [Rat.sub_eq_add_neg (1) T, Rat.sub_eq_add_neg (1) (a + T), Rat.mul_add, Rat.mul_one,
      Rat.mul_neg, Rat.add_mul, Rat.one_mul]
    grind
  have hprod : 0 ≤ a * (a + T) := Rat.mul_nonneg ha (Rat.add_nonneg ha hT)
  rw [Rat.le_iff_sub_nonneg, hfact]
  exact hprod

/-! ## Finite list product bound -/

/-- Sum of a list of rationals. -/
def lsum : List Rat → Rat
  | [] => 0
  | a :: t => a + lsum t

/-- Product of `(1 + a)` over a list of rationals. -/
def gp : List Rat → Rat
  | [] => 1
  | a :: t => (1 + a) * gp t

/-- All entries of a rational list are nonnegative. -/
def NonnegList : List Rat → Prop
  | [] => True
  | a :: t => 0 ≤ a ∧ NonnegList t

theorem lsum_nonneg {l : List Rat} (h : NonnegList l) : 0 ≤ lsum l := by
  induction l with
  | nil => exact Rat.le_refl
  | cons a t ih =>
    exact Rat.add_nonneg h.1 (ih h.2)

theorem gp_nonneg {l : List Rat} (h : NonnegList l) : 0 ≤ gp l := by
  induction l with
  | nil => exact Rat.le_refl
  | cons a t ih =>
    have h1 : 0 ≤ 1 + a := Rat.add_nonneg (by decide : (0 : Rat) ≤ 1) h.1
    exact Rat.mul_nonneg h1 (ih h.2)

/-- **Elementary product bound.** For nonnegative rationals `a_1,...,a_m`
with total sum `S < 1`,
`prod_j (1 + a_j) <= 1 / (1 - S)`. -/
theorem gp_bound : ∀ (l : List Rat), NonnegList l → lsum l < 1 →
    gp l ≤ 1 / (1 - lsum l) := by
  intro l
  induction l with
  | nil =>
    intro _ _
    have h1 : lsum ([] : List Rat) = 0 := rfl
    have h2 : gp ([] : List Rat) = 1 := rfl
    rw [h1, h2]
    have h3 : (1 : Rat) - 0 = 1 := by grind
    rw [h3]
    have h4 : (1 : Rat) / 1 = 1 := by rw [Rat.div_def]; grind
    rw [h4]
    exact Rat.le_refl
  | cons a t ih =>
    intro hl hlt
    have ha : 0 ≤ a := hl.1
    have ht : NonnegList t := hl.2
    have hsum0 : lsum (a :: t) = a + lsum t := rfl
    have hS_lt1 : a + lsum t < 1 := by rwa [hsum0] at hlt
    have hT_lt1 : lsum t < 1 := by
      have hTnonneg : 0 ≤ lsum t := lsum_nonneg ht
      grind
    have hT_nonneg : 0 ≤ lsum t := lsum_nonneg ht
    have hIh : gp t ≤ 1 / (1 - lsum t) := ih ht hT_lt1
    have h1a : 0 ≤ 1 + a := Rat.add_nonneg (by decide : (0 : Rat) ≤ 1) ha
    have hstep : (1 + a) * gp t ≤ (1 + a) * (1 / (1 - lsum t)) :=
      Rat.mul_le_mul_of_nonneg_left hIh h1a
    have hmain : (1 + a) * (1 / (1 - lsum t)) ≤ 1 / (1 - lsum (a :: t)) := by
      rw [hsum0]
      exact one_div_step ha hT_nonneg hS_lt1
    exact Rat.le_trans hstep hmain

/-! ## Dyadic weights and the tower product -/

/-- Dyadic weights `1/2, 1/2^2, ..., 1/2^k` (prepended recursively). -/
def dyadicW : Nat → List Rat
  | 0 => []
  | k + 1 => (1 / (2 : Rat) ^ (k + 1)) :: dyadicW k

/-- Scaled dyadic weights `K/(n * 2^j)`, `j = 1..k`. -/
def scaledW (K n : Rat) : Nat → List Rat
  | 0 => []
  | k + 1 => (K / (n * (2 : Rat) ^ (k + 1))) :: scaledW K n k

theorem two_pow_pos (k : Nat) : (0 : Rat) < (2 : Rat) ^ k := by
  induction k with
  | zero =>
    have h20 : (2 : Rat) ^ 0 = 1 := rfl
    rw [h20]
    exact Rat.lt_of_le_of_ne (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) ≠ 1)
  | succ k ih =>
    rw [Rat.pow_succ]
    exact Rat.mul_pos ih (by decide : (0 : Rat) < 2)

theorem two_pow_ge_one (k : Nat) : (1 : Rat) ≤ (2 : Rat) ^ k := by
  induction k with
  | zero => exact Rat.le_refl
  | succ k ih =>
    rw [Rat.pow_succ]
    have h1 : (1 : Rat) * 1 ≤ (2 : Rat) ^ k * 1 :=
      Rat.mul_le_mul_of_nonneg_right ih (by decide : (0 : Rat) ≤ 1)
    have h2 : (2 : Rat) ^ k * 1 ≤ (2 : Rat) ^ k * 2 :=
      Rat.mul_le_mul_of_nonneg_left (by decide : (1 : Rat) ≤ 2) (Rat.le_of_lt (two_pow_pos k))
    have h11 : (1 : Rat) * 1 = 1 := Rat.mul_one 1
    have h21 : (2 : Rat) ^ k * 1 = (2 : Rat) ^ k := Rat.mul_one _
    rw [h11, h21] at h1
    rw [h21] at h2
    exact Rat.le_trans h1 h2

theorem rat_div_lt_one {K n : Rat} (_hK : 0 ≤ K) (hn : 0 < n) (hKn : K < n) :
    K / n < 1 := by
  have h1 : K * n⁻¹ < n * n⁻¹ :=
    Rat.mul_lt_mul_of_pos_right hKn ((Rat.inv_pos).mpr hn)
  have h2 : n * n⁻¹ = 1 := Rat.mul_inv_cancel _ (Rat.ne_of_gt hn)
  rw [h2] at h1
  rw [Rat.div_def]
  exact h1

theorem dyadicW_nonneg (k : Nat) : NonnegList (dyadicW k) := by
  induction k with
  | zero => exact True.intro
  | succ k ih =>
    refine ⟨?_, ih⟩
    exact rat_div_nonneg (by decide : (0 : Rat) ≤ 1) (two_pow_pos (k + 1))

theorem scaledW_nonneg {K n : Rat} (hK : 0 ≤ K) (hn : 0 < n) (k : Nat) :
    NonnegList (scaledW K n k) := by
  induction k with
  | zero => exact True.intro
  | succ k ih =>
    refine ⟨?_, ih⟩
    have hden : 0 < n * (2 : Rat) ^ (k + 1) := Rat.mul_pos hn (two_pow_pos (k + 1))
    exact rat_div_nonneg hK hden

/-- Exact finite sum of the dyadic weights: `sum_{j=1}^k 2^{-j} = 1 - 2^{-k}`. -/
theorem dyadicW_sum (k : Nat) :
    lsum (dyadicW k) = 1 - 1 / (2 : Rat) ^ k := by
  induction k with
  | zero =>
    have hp0 : (2 : Rat) ^ 0 = 1 := rfl
    have h1 : (1 : Rat) / (2 : Rat) ^ 0 = 1 := by rw [Rat.div_def]; grind
    have h2 : lsum (dyadicW 0) = 0 := rfl
    rw [h2, h1]
    grind
  | succ k ih =>
    have hpow : (2 : Rat) ^ (k + 1) = (2 : Rat) ^ k * 2 := Rat.pow_succ (2 : Rat) k
    have hpk_pos : 0 < (2 : Rat) ^ k := two_pow_pos k
    have hpk_ne : (2 : Rat) ^ k ≠ 0 := Rat.ne_of_gt hpk_pos
    have h2ne : (2 : Rat) ≠ 0 := by decide
    show 1 / (2 : Rat) ^ (k + 1) + lsum (dyadicW k)
        = 1 - 1 / (2 : Rat) ^ (k + 1)
    rw [ih, hpow]
    simp only [Rat.div_def]
    grind

/-- Exact finite sum of the scaled weights (for `n ≠ 0`). -/
theorem scaledW_sum (K n : Rat) (hn : n ≠ 0) (k : Nat) :
    lsum (scaledW K n k) = (K / n) * (1 - 1 / (2 : Rat) ^ k) := by
  induction k with
  | zero =>
    have h1 : (1 : Rat) / (2 : Rat) ^ 0 = 1 := by rw [Rat.div_def]; grind
    have hz : (1 : Rat) - 1 = 0 := by grind
    show (0 : Rat) = (K / n) * (1 - 1 / (2 : Rat) ^ 0)
    rw [h1, hz, Rat.mul_zero]
  | succ k ih =>
    have hpow : (2 : Rat) ^ (k + 1) = (2 : Rat) ^ k * 2 := Rat.pow_succ (2 : Rat) k
    have hpk_pos : 0 < (2 : Rat) ^ k := two_pow_pos k
    have hpk_ne : (2 : Rat) ^ k ≠ 0 := Rat.ne_of_gt hpk_pos
    have h2ne : (2 : Rat) ≠ 0 := by decide
    show K / (n * (2 : Rat) ^ (k + 1)) + lsum (scaledW K n k)
        = (K / n) * (1 - 1 / (2 : Rat) ^ (k + 1))
    rw [ih, hpow]
    simp only [Rat.div_def]
    grind

/-- The scaled dyadic weights have total `< 1` when `0 <= K < n`. -/
theorem scaledW_sum_lt_one {K n : Rat} (hK : 0 ≤ K) (hn : 0 < n) (hKn : K < n) (k : Nat) :
    lsum (scaledW K n k) < 1 := by
  rw [scaledW_sum K n (Rat.ne_of_gt hn) k]
  have hKn' : K / n < 1 := rat_div_lt_one hK hn hKn
  have hkinv : (0 : Rat) < 1 / (2 : Rat) ^ k :=
    rat_div_pos (by decide : (0 : Rat) < 1) (two_pow_pos k)
  have hle1 : 1 / (2 : Rat) ^ k ≤ 1 := by
    rw [rat_div_le_one_iff (two_pow_pos k)]
    exact two_pow_ge_one k
  have hfac_nonneg : 0 ≤ (1 : Rat) - 1 / (2 : Rat) ^ k := by
    rw [Rat.le_sub_iff, Rat.zero_add]
    exact hle1
  have hfac_lt_one : (1 : Rat) - 1 / (2 : Rat) ^ k < 1 := by
    rw [Rat.lt_iff_sub_pos]
    have heq : 1 - (1 - 1 / (2 : Rat) ^ k) = 1 / (2 : Rat) ^ k := by grind
    rw [heq]
    exact hkinv
  by_cases hfac0 : (1 : Rat) - 1 / (2 : Rat) ^ k = 0
  · rw [hfac0, Rat.mul_zero]
    exact Rat.lt_of_le_of_ne (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) ≠ 1)
  · have hqnonneg : 0 ≤ K / n := rat_div_nonneg hK hn
    have h1' : (K / n) * (1 - 1 / (2 : Rat) ^ k) ≤ (K / n) * 1 :=
      Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hfac_lt_one) hqnonneg
    have h2 : (K / n) * 1 = K / n := Rat.mul_one _
    rw [h2] at h1'
    exact rat_lt_of_le_of_lt h1' hKn'

/-- **Dyadic tower product bound (exact rational form).** For `0 <= K < n0`,
for every finite height `k`, the product
`prod_{j=1}^k (1 + K/(2^j n0))` is bounded by the rational constant
`1 / (1 - K/n0)`, uniformly in `k`. -/
theorem tower_product_bound {K n0 : Rat} (hK : 0 ≤ K) (hn : 0 < n0) (hKn : K < n0)
    (k : Nat) :
    gp (scaledW K n0 k) ≤ 1 / (1 - K / n0) := by
  have hnonneg : NonnegList (scaledW K n0 k) := scaledW_nonneg hK hn k
  have hlt : lsum (scaledW K n0 k) < 1 := scaledW_sum_lt_one hK hn hKn k
  have hb := gp_bound (scaledW K n0 k) hnonneg hlt
  have hk1 : 1 - 1 / (2 : Rat) ^ k ≤ 1 := by
    have hpos : (0 : Rat) < 1 / (2 : Rat) ^ k :=
      rat_div_pos (by decide : (0 : Rat) < 1) (two_pow_pos k)
    grind
  have hqnonneg : 0 ≤ K / n0 := rat_div_nonneg hK hn
  have hsum_le : lsum (scaledW K n0 k) ≤ K / n0 := by
    rw [scaledW_sum K n0 (Rat.ne_of_gt hn) k]
    calc (K / n0) * (1 - 1 / (2 : Rat) ^ k) ≤ (K / n0) * 1 :=
          Rat.mul_le_mul_of_nonneg_left hk1 hqnonneg
      _ = K / n0 := Rat.mul_one _
  have hKn_lt : K / n0 < 1 := rat_div_lt_one hK hn hKn
  have hdenS : 0 < 1 - lsum (scaledW K n0 k) := one_sub_pos_of_lt_one hlt
  have hdenK : 0 < 1 - K / n0 := one_sub_pos_of_lt_one hKn_lt
  have hS_le_K : 1 - K / n0 ≤ 1 - lsum (scaledW K n0 k) := by grind
  have hinv : 1 / (1 - lsum (scaledW K n0 k)) ≤ 1 / (1 - K / n0) :=
    one_div_le_one_div hdenK hS_le_K
  exact Rat.le_trans hb hinv

/-- Per-step Gram constant `K = K0 + 2 K1 + 4 CA0 K1 / m` from
`research/SDPI_GRAM_CLOSE.md` Proposition 3 (report-01). -/
def gramK (CA0 m K0 K1 : Rat) : Rat := K0 + 2 * K1 + 4 * CA0 * K1 / m

theorem gramK_nonneg {CA0 m K0 K1 : Rat} (hCA0 : 0 ≤ CA0) (hm : 0 < m)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) : 0 ≤ gramK CA0 m K0 K1 := by
  unfold gramK
  have h2 : (0 : Rat) ≤ 2 := by decide
  have h4 : (0 : Rat) ≤ 4 := by decide
  have h2K1 : 0 ≤ 2 * K1 := Rat.mul_nonneg h2 hK1
  have hnum : 0 ≤ 4 * CA0 * K1 := Rat.mul_nonneg (Rat.mul_nonneg h4 hCA0) hK1
  have hterm : 0 ≤ 4 * CA0 * K1 / m := rat_div_nonneg hnum hm
  exact Rat.add_nonneg (Rat.add_nonneg hK0 h2K1) hterm

/-- **SDPI dyadic tower bound.** For rational parameters `CA0 ≥ 0`, `m > 0`,
`K0, K1 ≥ 0`, `n0 > 0` with `K := K0 + 2 K1 + 4 CA0 K1 / m < n0`, the finite
product of the per-step Gram constants `1 + K/n_j` along `n_j = 2^j n0` is
bounded uniformly in the height `k` by the rational constant `1/(1 - K/n0)`.
This is the exp-free rational summability counterpart of the per-step
`conditional_gram_closure` (report) and the `exp(2K/n0)` product bound in
`SDPI_GRAM_CLOSE` Proposition 3. -/
theorem sdpi_tower_product_bound {CA0 m K0 K1 n0 : Rat}
    (hCA0 : 0 ≤ CA0) (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n0) (hKn : gramK CA0 m K0 K1 < n0) (k : Nat) :
    gp (scaledW (gramK CA0 m K0 K1) n0 k) ≤
      1 / (1 - gramK CA0 m K0 K1 / n0) :=
  tower_product_bound (gramK_nonneg hCA0 hm hK0 hK1) hn hKn k

/-- A concrete calibration instance: `K = 1`, `n0 = 2` gives
`prod_{j=1}^k (1 + 1/(2^{j+1})) <= 2` for every height `k`. -/
theorem tower_product_calibration (k : Nat) :
    gp (scaledW 1 2 k) ≤ 2 := by
  have h := tower_product_bound (K := 1) (n0 := 2)
    (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) < 2) (by decide : (1 : Rat) < 2) k
  have heq : (1 : Rat) / (1 - 1 / 2) = 2 := by rw [Rat.div_def]; grind
  rwa [heq] at h

end YM.W37B2
