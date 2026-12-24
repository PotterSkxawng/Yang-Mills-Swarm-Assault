import Init

/-!
# YM.W38_379.Coherence - exact rational core for product-Gaussian coherence C = 1

Init-only Lean 4 formalization of the exact arithmetic steps in the repaired
product-Gaussian coherence proof (report-419 / report-154 / report-117):
* the reduced pair-certificate identity
  `c ((1+y)/(c+x) + (1+x)/(c+y)) - 2
     = ((x-y)^2 + (c-1)(c(x+y)+x^2+y^2))/((c+x)(c+y)) >= 0`
  for `c >= 1`, `x,y >= 0`;
* the aligned transverse pair formula
  `R_coh/n'^3 = 2 (1 - 2/n')^2 / (3 + 10/n')`, its values `1/11, 4/21, 9/34`
  at `n' = 4, 6, 8`, the bound `<= 1` for `n' >= 1`, and the strict
  refutation of the old `C = 2` formula `2 (1 - 2/n')^2 / (1 + 14/n')`.

No `sorry`, no custom `axiom`, no `native_decide`.  Nothing here proves the
actual 4D SU(2) Wilson coherence estimate; that remains `OPEN`.
-/

namespace YM.W38_379

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]
  simp

theorem sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rw [rat_pow_two]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem div_mul_cancel {a b : Rat} (hb : 0 < b) : (a / b) * b = a := by
  rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]

/-- `a / b <= c ↔ a <= c * b` for `b > 0`. -/
theorem div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := div_mul_cancel hb
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

/-- `a / b < c` from `a / b <= c` and `a / b ≠ c`. -/
theorem div_lt_of_le_ne {a b c : Rat} (hle : a / b ≤ c)
    (hne : a / b ≠ c) : a / b < c := by
  exact Rat.lt_of_le_of_ne hle hne

/-! ## Pair-certificate identity and inequality -/

theorem pair_cert_identity {c x y : Rat} (hc : c + x ≠ 0) (hd : c + y ≠ 0) :
    c * ((1 + y) / (c + x) + (1 + x) / (c + y)) - 2 =
      ((x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2)) /
        ((c + x) * (c + y)) := by
  rw [rat_pow_two, rat_pow_two, rat_pow_two]
  simp only [Rat.div_def] at hc hd ⊢
  grind

theorem pair_cert_denom_pos {c x y : Rat} (hc : 1 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 < (c + x) * (c + y) := by
  have h1 : 0 < c + x := by grind
  have h2 : 0 < c + y := by grind
  exact Rat.mul_pos h1 h2

theorem pair_cert_numerator_nonneg {c x y : Rat}
    (hc : 1 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) := by
  have hA : 0 ≤ (x - y) ^ 2 := sq_nonneg (x - y)
  have hc1 : 0 ≤ c - 1 := by grind
  have hB : 0 ≤ c * (x + y) + x ^ 2 + y ^ 2 := by
    have hcx : 0 ≤ c * (x + y) :=
      Rat.mul_nonneg (by grind) (by grind)
    have hx2 : 0 ≤ x ^ 2 := sq_nonneg x
    have hy2 : 0 ≤ y ^ 2 := sq_nonneg y
    grind
  have hC : 0 ≤ (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) :=
    Rat.mul_nonneg hc1 hB
  grind

/-- **Reduced pair-certificate inequality**: for `c >= 1`, `x,y >= 0`,
`c ((1+y)/(c+x) + (1+x)/(c+y)) >= 2`.  This is the exact reduced algebraic
inequality closing the pair certificate (PC) in report-419 Section 2. -/
theorem pair_cert_ge_two {c x y : Rat} (hc : 1 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    2 ≤ c * ((1 + y) / (c + x) + (1 + x) / (c + y)) := by
  have hden : 0 < (c + x) * (c + y) := pair_cert_denom_pos hc hx hy
  have hcx : c + x ≠ 0 := by grind
  have hcy : c + y ≠ 0 := by grind
  have hid := pair_cert_identity (c := c) (x := x) (y := y) hcx hcy
  have hnum := pair_cert_numerator_nonneg (c := c) (x := x) (y := y) hc hx hy
  have hq : 0 ≤ ((x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2)) /
      ((c + x) * (c + y)) := div_nonneg hnum hden
  have hsub : 0 ≤ c * ((1 + y) / (c + x) + (1 + x) / (c + y)) - 2 := by
    rw [hid]
    exact hq
  grind

/-! ## Aligned transverse pair formula and C = 2 refutation -/

/-- Exact aligned-pair value `R_coh/n'^3 = 2(1 - 2/n')^2/(3 + 10/n')`. -/
def alignedPair (n : Rat) : Rat :=
  2 * (1 - 2 / n) ^ 2 / (3 + 10 / n)

/-- The refuted old `C = 2` formula `2(1 - 2/n')^2/(1 + 14/n')`. -/
def c2Claim (n : Rat) : Rat :=
  2 * (1 - 2 / n) ^ 2 / (1 + 14 / n)

theorem alignedPair_four : alignedPair 4 = 1 / 11 := by
  unfold alignedPair
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem alignedPair_six : alignedPair 6 = 4 / 21 := by
  unfold alignedPair
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem alignedPair_eight : alignedPair 8 = 9 / 34 := by
  unfold alignedPair
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem alignedPair_simplified {n : Rat} (hn : n ≠ 0) :
    alignedPair n = 2 * (n - 2) ^ 2 / (3 * n ^ 2 + 10 * n) := by
  unfold alignedPair
  rw [rat_pow_two, rat_pow_two]
  have hn2 : n * n ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hn h0
    · exact hn h0
  simp only [Rat.div_def] at hn hn2 ⊢
  grind

/-- The aligned-pair formula is `<= 1` (`R_coh <= n'^3`) for every `n' >= 1`. -/
theorem alignedPair_le_one {n : Rat} (hn : 1 ≤ n) : alignedPair n ≤ 1 := by
  have hnpos : 0 < n := by grind
  have hnne : n ≠ 0 := Rat.ne_of_gt hnpos
  rw [alignedPair_simplified hnne]
  have hden : 0 < 3 * n ^ 2 + 10 * n := by
    have h1 : 0 ≤ n ^ 2 := sq_nonneg n
    grind
  rw [div_le_iff hden]
  have hsq : n ≤ n ^ 2 := by
    rw [rat_pow_two]
    have hnm := Rat.mul_le_mul_of_nonneg_right hn (by grind : (0 : Rat) ≤ n)
    have hEq : (1 : Rat) * n = n := Rat.one_mul n
    rwa [hEq] at hnm
  have hdiff : 3 * n ^ 2 + 10 * n - 2 * (n - 2) ^ 2 =
      n ^ 2 + 18 * n - 8 := by
    rw [rat_pow_two, rat_pow_two]
    grind
  have hnonneg : 0 ≤ 3 * n ^ 2 + 10 * n - 2 * (n - 2) ^ 2 := by
    rw [hdiff]
    grind
  have hle : 2 * (n - 2) ^ 2 ≤ 1 * (3 * n ^ 2 + 10 * n) := by grind
  exact hle

/-- Exact difference between the old `C = 2` formula and the aligned-pair
formula: `c2Claim n - alignedPair n = 2(1 - 2/n)^2 (2 - 4/n)/((1+14/n)(3+10/n))`. -/
theorem c2_sub_aligned_exact {n : Rat} (hn : 0 < n) :
    c2Claim n - alignedPair n =
      2 * (1 - 2 / n) ^ 2 * (2 - 4 / n) /
        ((1 + 14 / n) * (3 + 10 / n)) := by
  unfold c2Claim alignedPair
  rw [rat_pow_two]
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hd1 : 1 + 14 / n ≠ 0 := by
    have h : 0 < 1 + 14 / n := by
      have := div_pos (a := 14) (b := n) (by decide) hn
      grind
    exact Rat.ne_of_gt h
  have hd2 : 3 + 10 / n ≠ 0 := by
    have h : 0 < 3 + 10 / n := by
      have := div_pos (a := 10) (b := n) (by decide) hn
      grind
    exact Rat.ne_of_gt h
  simp only [Rat.div_def] at hnne hd1 hd2 ⊢
  grind

/-- **Refutation of the old `C = 2` formula**: for every `n' > 2`,
`alignedPair n' < c2Claim n'`.  In particular at `n' = 4`, `1/11 < 1/9`. -/
theorem c2Claim_gt_aligned {n : Rat} (hn : 2 < n) :
    alignedPair n < c2Claim n := by
  have hnpos : 0 < n := by grind
  have hnne : n ≠ 0 := Rat.ne_of_gt hnpos
  have hd1pos : 0 < 1 + 14 / n := by
    have h : 0 < 14 / n := div_pos (by decide) hnpos
    grind
  have hd2pos : 0 < 3 + 10 / n := by
    have h : 0 < 10 / n := div_pos (by decide) hnpos
    grind
  have hfactor1 : 0 < 1 - 2 / n := by
    have hle : 2 / n ≤ 1 := (div_le_iff hnpos).mpr (by grind)
    have hne : 2 / n ≠ 1 := by
      intro h
      have h2 : (2 / n) * n = 1 * n := by rw [h]
      have hc : (2 / n) * n = 2 := div_mul_cancel hnpos
      grind
    have hlt : 2 / n < 1 := div_lt_of_le_ne hle hne
    grind
  have hfactor2 : 0 < 2 - 4 / n := by
    have hle : 4 / n ≤ 2 := (div_le_iff hnpos).mpr (by grind)
    have hne : 4 / n ≠ 2 := by
      intro h
      have h2 : (4 / n) * n = 2 * n := by rw [h]
      have hc : (4 / n) * n = 4 := div_mul_cancel hnpos
      grind
    have hlt : 4 / n < 2 := div_lt_of_le_ne hle hne
    grind
  have hnumpos : 0 < 2 * (1 - 2 / n) ^ 2 := by
    have hsq : 0 < (1 - 2 / n) ^ 2 := by
      rw [rat_pow_two]
      exact Rat.mul_pos hfactor1 hfactor1
    exact Rat.mul_pos (by decide) hsq
  have hnum2pos : 0 < 2 * (1 - 2 / n) ^ 2 * (2 - 4 / n) :=
    Rat.mul_pos hnumpos hfactor2
  have hdenpos : 0 < (1 + 14 / n) * (3 + 10 / n) :=
    Rat.mul_pos hd1pos hd2pos
  have hdiffpos : 0 < c2Claim n - alignedPair n := by
    rw [c2_sub_aligned_exact hnpos]
    exact div_pos hnum2pos hdenpos
  grind

theorem alignedPair_four_lt_c2 : alignedPair 4 < c2Claim 4 :=
  c2Claim_gt_aligned (by decide : (2 : Rat) < 4)

theorem c2Claim_four_value : c2Claim 4 = 1 / 9 := by
  unfold c2Claim
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

end YM.W38_379
