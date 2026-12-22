import Init

/-!
# report-329 - Cavalry Lean: exact rational identities from the report wave

Self-contained Lean 4 core file (`import Init` only; no Mathlib, no axioms
beyond Lean's kernel).  Every theorem below is an exact rational identity or
inequality extracted from a `PROVED` finite-algebra claim in the report wave:

* `ScalarEndpoint`  - report-140 §2 / report-01 (H2_CROSS) scalar `T_x` family:
  exact `α = β = 1`, `α_D = β_0 = κ = δ² = x`, equality in the sharpened
  cross bound and strict improvement over the old report bound.
* `FiniteN`         - report-140 §3: normalized 2×2 obstruction, RP Gaussian
  constant-sector exact constants (`δ² = 675/124`), finite-`n` failure
  witnesses, `C_B^min` values, power comparison.
* `ScalarBlocks`    - report-089 §0.3/§0.5/§0.6: two exact block counterexamples
  delimiting weighted coherence vs M2/Schur, exact product-Gaussian weighted
  quotient, Hermite constants, and the sharp `R_coh ≤ C n'^3` weakening.
* `SeriesKills`     - report-022 §2: exact rational coefficient comparisons for
  the single-Wilson, two-coupling and `β^8` mismatch kills.
* `TrialAndMisc`    - report-140 §5 strong-coupling trial constants, report-063
  six-spin fusion polynomial and erratum cancellation, report-140 §4 erratum
  direction and repaired rational interval certificate.

Scope: these are finite rational/algebraic statements only.  No actual 4D
SU(2) Wilson or Tier-1/intermediate claim is formalized or implied here.
-/

namespace W36.Cavalry

/-! ## 0. Rational helpers -/

theorem rat_mul_ne_zero {a b : Rat} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  intro h
  rcases Rat.mul_eq_zero.mp h with h1 | h2
  · exact ha h1
  · exact hb h2

theorem rat_inv_ne_zero (a : Rat) (ha : a ≠ 0) : a⁻¹ ≠ 0 := by
  intro h
  have h1 := Rat.mul_inv_cancel a ha
  rw [h, Rat.mul_zero] at h1
  exact absurd h1 (by grind)

theorem rat_div_ne_zero {a b : Rat} (ha : a ≠ 0) (hb : b ≠ 0) : a / b ≠ 0 := by
  rw [Rat.div_def]
  exact rat_mul_ne_zero ha (rat_inv_ne_zero b hb)

theorem rat_pow_ne_zero (x : Rat) (hx : x ≠ 0) : ∀ n : Nat, x ^ n ≠ 0
  | 0 => by simp
  | n + 1 => by
      rw [Rat.pow_succ]
      exact rat_mul_ne_zero (rat_pow_ne_zero x hx n) hx

theorem rat_div_eq_div_of_mul {a b c d : Rat} (hb : b ≠ 0) (hd : d ≠ 0)
    (h : a * d = c * b) : a / b = c / d := by
  rw [Rat.div_def, Rat.div_def]
  calc a * b⁻¹ = a * b⁻¹ * (d * d⁻¹) := by rw [Rat.mul_inv_cancel d hd, Rat.mul_one]
    _ = (a * d) * (b⁻¹ * d⁻¹) := by grind
    _ = (c * b) * (b⁻¹ * d⁻¹) := by rw [h]
    _ = c * d⁻¹ * (b * b⁻¹) := by grind
    _ = c * d⁻¹ := by rw [Rat.mul_inv_cancel b hb, Rat.mul_one]

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_lt_div_iff {a b c : Rat} (hc : 0 < c) : a < b / c ↔ a * c < b := by
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hc
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel c (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h ((Rat.inv_pos).mpr hc)
    have h2 : (a * c) * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h1

theorem rat_div_lt_iff {a b c : Rat} (hb : 0 < b) : a / b < c ↔ a < c * b := by
  rw [Rat.div_def]
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hb
    have h2 : a * b⁻¹ * b = a := by
      rw [Rat.mul_assoc, Rat.inv_mul_cancel b (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h ((Rat.inv_pos).mpr hb)
    have h2 : c * b * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel b (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h2, h3] at h1

theorem rat_div_lt_div_iff {a b c d : Rat} (hb : 0 < b) (hd : 0 < d) :
    a / b < c / d ↔ a * d < c * b := by
  rw [rat_lt_div_iff hd]
  have hcomm : (a / b) * d = (a * d) / b := by
    rw [Rat.div_def, Rat.div_def]; grind
  rw [hcomm, rat_div_lt_iff hb]

theorem rat_pow_pos (x : Rat) (hx : 0 < x) : ∀ k : Nat, 0 < x ^ k
  | 0 => by rw [Rat.pow_zero]; grind
  | k + 1 => by
      rw [Rat.pow_succ]
      exact Rat.mul_pos (rat_pow_pos x hx k) hx

theorem rat_div_le_div_iff {a b c d : Rat} (hb : 0 < b) (hd : 0 < d) :
    a / b ≤ c / d ↔ a * d ≤ c * b := by
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  have hdne : d ≠ 0 := Rat.ne_of_gt hd
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hd)
    have h2 : (c / d) * d = c := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel d hdne, Rat.mul_one]
    rw [h2] at h1
    have h3 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hb)
    have h4 : (a / b) * d * b = a * d := by rw [Rat.div_def]; grind
    rwa [h4] at h3
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by rw [Rat.mul_assoc, Rat.mul_inv_cancel b hbne, Rat.mul_one]
    rw [h2] at h1
    have h3 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt ((Rat.inv_pos).mpr hd))
    have h4 : a * d * b⁻¹ * d⁻¹ = a * b⁻¹ := by grind
    have h5 : c * d⁻¹ = c / d := rfl
    have h6 : a * b⁻¹ = a / b := rfl
    rwa [h4, h5, h6] at h3

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

/-- Positivity of the 2x2 quadratic form `A x^2 + 2 C x y + D y^2` from a
positive leading entry and positive determinant. -/
theorem psd2_of {A C D : Rat} (hA : 0 < A) (hdet : 0 < A * D - C ^ 2) :
    ∀ x y : Rat, 0 ≤ A * x ^ 2 + 2 * C * x * y + D * y ^ 2 := by
  intro x y
  have hsq1 : 0 ≤ (A * x + C * y) ^ 2 := rat_sq_nonneg (A * x + C * y)
  have hsq2 : 0 ≤ (A * D - C ^ 2) * y ^ 2 :=
    Rat.mul_nonneg (Rat.le_of_lt hdet) (rat_sq_nonneg y)
  have hAq : A * (A * x ^ 2 + 2 * C * x * y + D * y ^ 2) =
      (A * x + C * y) ^ 2 + (A * D - C ^ 2) * y ^ 2 := by grind
  have hnonneg : 0 ≤ A * (A * x ^ 2 + 2 * C * x * y + D * y ^ 2) := by
    rw [hAq]; exact Rat.add_nonneg hsq1 hsq2
  have hinv : 0 ≤ A⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hA)
  have hmul := Rat.mul_nonneg hnonneg hinv
  have hcancel : A * (A * x ^ 2 + 2 * C * x * y + D * y ^ 2) * A⁻¹ =
      A * x ^ 2 + 2 * C * x * y + D * y ^ 2 := by
    rw [Rat.mul_assoc, Rat.mul_comm (A * x ^ 2 + 2 * C * x * y + D * y ^ 2) A⁻¹,
      ← Rat.mul_assoc, Rat.mul_inv_cancel A (Rat.ne_of_gt hA), Rat.one_mul]
  rwa [hcancel] at hmul

/-! ## 1. Scalar block algebra (`C²` denotes the squared off-diagonal) -/

/-- Schur complement `S = A - C²/D`. -/
def S (A C2 D : Rat) : Rat := A - C2 / D
/-- `α = A/(D S)`. -/
def alpha (A _C2 D : Rat) : Rat := A / (D * S A _C2 D)
/-- `β_0 = B_c/A`. -/
def beta0 (A _C2 _D Bc : Rat) : Rat := Bc / A
/-- `κ = C²/(A D)`. -/
def kappa (A C2 D : Rat) : Rat := C2 / (A * D)
/-- `β = B_c/S`. -/
def beta (A C2 D Bc : Rat) : Rat := Bc / S A C2 D
/-- `δ² = B_c C²/(D² S²)`. -/
def deltaSq (A C2 D Bc : Rat) : Rat := Bc * C2 / (D ^ 2 * S A C2 D ^ 2)

/-- Exact scalar identity: the sharpened H2_CROSS bound is an identity in every
scalar block (`PROVED` algebra; report-01 Lemma 1, report-140 §2). -/
theorem deltaSq_eq_sharp {A C2 D Bc : Rat} (hA : A ≠ 0) (hD : D ≠ 0)
    (hS : S A C2 D ≠ 0) :
    deltaSq A C2 D Bc = (1 / D) * beta0 A C2 D Bc * kappa A C2 D /
      (1 - kappa A C2 D) ^ 2 := by
  have hAD : A * D ≠ 0 := rat_mul_ne_zero hA hD
  have h1k : 1 - kappa A C2 D = S A C2 D / A := by
    unfold kappa S
    simp only [Rat.div_def]
    grind
  have h1k_ne : 1 - kappa A C2 D ≠ 0 := by
    rw [h1k]
    exact rat_div_ne_zero hS hA
  unfold deltaSq beta0
  rw [h1k]
  unfold kappa
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

/-! ## 2. Scalar endpoint family `T_x` (report-140 §2 / report-01 H2_CROSS §3.2) -/

/-- `A = D = 1/(1-s²)` for `T_x`, `x = s²`. -/
def txA (s : Rat) : Rat := 1 / (1 - s ^ 2)
/-- `C² = s²/(1-s²)²` for `T_x`. -/
def txC2 (s : Rat) : Rat := s ^ 2 / (1 - s ^ 2) ^ 2

theorem tx_denom_pos {s : Rat} (h1 : s ^ 2 < 1) : 0 < 1 - s ^ 2 := by grind
theorem tx_denom_ne {s : Rat} (h1 : s ^ 2 < 1) : 1 - s ^ 2 ≠ 0 :=
  Rat.ne_of_gt (tx_denom_pos h1)

theorem tx_S {s : Rat} (h1 : s ^ 2 < 1) : S (txA s) (txC2 s) (txA s) = 1 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have h2 : (1 - s ^ 2) ^ 2 ≠ 0 := rat_pow_ne_zero _ hd 2
  unfold S txA txC2
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

theorem tx_alpha {s : Rat} (h1 : s ^ 2 < 1) :
    alpha (txA s) (txC2 s) (txA s) = 1 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have h2 : (1 - s ^ 2) ^ 2 ≠ 0 := rat_pow_ne_zero _ hd 2
  unfold alpha S txA txC2
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

theorem tx_beta {s : Rat} (h1 : s ^ 2 < 1) :
    beta (txA s) (txC2 s) (txA s) 1 = 1 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have h2 : (1 - s ^ 2) ^ 2 ≠ 0 := rat_pow_ne_zero _ hd 2
  unfold beta S txA txC2
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

theorem tx_inv_A {s : Rat} (h1 : s ^ 2 < 1) : 1 / txA s = 1 - s ^ 2 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  unfold txA
  simp only [Rat.div_def, Rat.one_mul]
  grind

theorem tx_beta0 {s : Rat} (h1 : s ^ 2 < 1) :
    beta0 (txA s) (txC2 s) (txA s) 1 = 1 - s ^ 2 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  unfold beta0 txA
  simp only [Rat.div_def, Rat.one_mul]
  grind

theorem tx_kappa {s : Rat} (h1 : s ^ 2 < 1) :
    kappa (txA s) (txC2 s) (txA s) = s ^ 2 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have h2 : (1 - s ^ 2) ^ 2 ≠ 0 := rat_pow_ne_zero _ hd 2
  unfold kappa txA txC2
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

theorem tx_deltaSq {s : Rat} (h1 : s ^ 2 < 1) :
    deltaSq (txA s) (txC2 s) (txA s) 1 = s ^ 2 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have h2 : (1 - s ^ 2) ^ 2 ≠ 0 := rat_pow_ne_zero _ hd 2
  unfold deltaSq S txA txC2
  simp only [Rat.div_def, Rat.one_mul, Rat.pow_succ, Rat.pow_zero]
  grind

/-- On `T_x` the sharpened bound is an equality (`δ² = α_D β_0 κ/(1-κ)²`). -/
theorem tx_sharp_eq {s : Rat} (h1 : s ^ 2 < 1) :
    deltaSq (txA s) (txC2 s) (txA s) 1 =
      (1 / txA s) * beta0 (txA s) (txC2 s) (txA s) 1 *
        kappa (txA s) (txC2 s) (txA s) /
          (1 - kappa (txA s) (txC2 s) (txA s)) ^ 2 := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  rw [tx_deltaSq h1, tx_inv_A h1, tx_beta0 h1, tx_kappa h1]
  have h1k : 1 - s ^ 2 ≠ 0 := hd
  simp only [Rat.div_def]
  grind

/-- Strict improvement of the sharpened bound over the old report bound
`α β κ/(1-κ) = x/(1-x)` on `T_x` (`0 < x = s² < 1`). -/
theorem tx_old_bound_strict {s : Rat} (h0 : 0 < s) (h1 : s ^ 2 < 1) :
    deltaSq (txA s) (txC2 s) (txA s) 1 <
      alpha (txA s) (txC2 s) (txA s) * beta (txA s) (txC2 s) (txA s) 1 *
        kappa (txA s) (txC2 s) (txA s) /
          (1 - kappa (txA s) (txC2 s) (txA s)) := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  have hs2pos : 0 < s ^ 2 := by
    have h2 : s ^ 2 = s * s := by rw [Rat.pow_succ]; simp
    rw [h2]; exact Rat.mul_pos h0 h0
  have hdpos : 0 < 1 - s ^ 2 := tx_denom_pos h1
  rw [tx_deltaSq h1, tx_alpha h1, tx_beta h1, tx_kappa h1, Rat.one_mul, Rat.one_mul,
    rat_lt_div_iff hdpos]
  have h4 : 0 < s ^ 2 * s ^ 2 := Rat.mul_pos hs2pos hs2pos
  grind

/-- Gram/Schur minimal `C_B` on `T_x` with `B_c = 1`: `1 + x/(C_A - 1)`. -/
theorem tx_CBmin {s CA : Rat} (h1 : s ^ 2 < 1) (_hCA : CA ≠ 1) :
    beta (txA s) (txC2 s) (txA s) 1 +
        deltaSq (txA s) (txC2 s) (txA s) 1 /
          (CA - alpha (txA s) (txC2 s) (txA s)) =
      1 + s ^ 2 / (CA - 1) := by
  have hd : 1 - s ^ 2 ≠ 0 := tx_denom_ne h1
  rw [tx_beta h1, tx_deltaSq h1, tx_alpha h1]

/-- For every fixed `K_2, m, x > 0`, the scalar family has an explicit finite-`n`
failure witness for `δ² ≤ m K_2 / n`, namely `n = 2 K_2 m / x`. -/
theorem tx_failure_witness (x K2 m : Rat) (hx : 0 < x) (hK : 0 < K2) (hm : 0 < m) :
    ∃ n : Rat, 0 < n ∧ m * K2 / n < x := by
  refine ⟨2 * K2 * m / x, ?_, ?_⟩
  · exact rat_div_pos (Rat.mul_pos (Rat.mul_pos (by grind : (0 : Rat) < 2) hK) hm) hx
  · have hxne : x ≠ 0 := Rat.ne_of_gt hx
    have hnpos : 0 < (2 * K2 * m) / x := rat_div_pos (by
      have := Rat.mul_pos (Rat.mul_pos (by grind : (0 : Rat) < 2) hK) hm
      exact this) hx
    have hnne : 2 * K2 * m / x ≠ 0 := Rat.ne_of_gt hnpos
    have hval : m * K2 / (2 * K2 * m / x) = x / 2 := by
      apply rat_div_eq_div_of_mul hnne (by grind : (2 : Rat) ≠ 0)
      simp only [Rat.div_def]
      grind
    rw [hval]
    grind

/-- Pythagorean grid table of report-140 §2: `(s, x, α_D=β_0, κ=δ², K_2*(2)=2x, K_2*(16)=16x)`. -/
theorem scalar_grid_1 :
    beta0 (txA (1/3)) (txC2 (1/3)) (txA (1/3)) 1 = 8/9 ∧
    kappa (txA (1/3)) (txC2 (1/3)) (txA (1/3)) = 1/9 ∧
    (2 : Rat) * (1/9) = 2/9 ∧ (16 : Rat) * (1/9) = 16/9 := by
  unfold beta0 kappa txA txC2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

theorem scalar_grid_2 :
    beta0 (txA (3/5)) (txC2 (3/5)) (txA (3/5)) 1 = 16/25 ∧
    kappa (txA (3/5)) (txC2 (3/5)) (txA (3/5)) = 9/25 ∧
    (2 : Rat) * (9/25) = 18/25 ∧ (16 : Rat) * (9/25) = 144/25 := by
  unfold beta0 kappa txA txC2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

theorem scalar_grid_4 :
    beta0 (txA (4/5)) (txC2 (4/5)) (txA (4/5)) 1 = 9/25 ∧
    kappa (txA (4/5)) (txC2 (4/5)) (txA (4/5)) = 16/25 ∧
    (2 : Rat) * (16/25) = 32/25 ∧ (16 : Rat) * (16/25) = 256/25 := by
  unfold beta0 kappa txA txC2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

theorem scalar_grid_12 :
    beta0 (txA (12/13)) (txC2 (12/13)) (txA (12/13)) 1 = 25/169 ∧
    kappa (txA (12/13)) (txC2 (12/13)) (txA (12/13)) = 144/169 ∧
    (2 : Rat) * (144/169) = 288/169 ∧ (16 : Rat) * (144/169) = 2304/169 := by
  unfold beta0 kappa txA txC2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

/-- Fractional Stein profile at `θ = 1/2`: exact rational values at `s = 3/5`
and `s = 4/5` (`C_{1/2}² = (1 + √(1-x))/2`). -/
theorem stein_half_values :
    ((1 : Rat) + (4/5)) / 2 = 9/10 ∧
    ((4/5 : Rat) ^ 2) + (3/5) ^ 2 = 1 ∧
    ((1 : Rat) + (3/5)) / 2 = 4/5 ∧
    ((3/5 : Rat) ^ 2) + (4/5) ^ 2 = 1 := by grind


/-! ## 3. Finite-`n` obstruction exact constants (report-140 §3) -/

/-- Normalized 2x2 obstruction pair `T = [[3/10, 1/5], [1/5, 4/5]]`,
`B_c = 1/4`: exact scalar block values. -/
theorem pair2x2_S : S (3/10) (1/25) (4/5) = 1/4 := by unfold S; grind
theorem pair2x2_alpha : alpha (3/10) (1/25) (4/5) = 3/2 := by unfold alpha S; grind
theorem pair2x2_beta : beta (3/10) (1/25) (4/5) (1/4) = 1 := by unfold beta S; grind
theorem pair2x2_deltaSq : deltaSq (3/10) (1/25) (4/5) (1/4) = 1/4 := by
  unfold deltaSq S; grind
theorem pair2x2_kappa : kappa (3/10) (1/25) (4/5) = 1/6 := by unfold kappa; grind
theorem pair2x2_invD : (1 : Rat) / (4/5) = 5/4 := by grind
theorem pair2x2_beta0 : beta0 (3/10) (1/25) (4/5) (1/4) = 5/6 := by unfold beta0; grind
theorem pair2x2_sharp_eq :
    deltaSq (3/10) (1/25) (4/5) (1/4) =
      (1 / (4/5)) * beta0 (3/10) (1/25) (4/5) (1/4) *
        kappa (3/10) (1/25) (4/5) /
          (1 - kappa (3/10) (1/25) (4/5)) ^ 2 := by
  exact deltaSq_eq_sharp (A := 3/10) (C2 := 1/25) (D := 4/5) (Bc := 1/4)
    (by grind) (by grind) (by unfold S; grind)

/-- `0 < T` (positive quadratic form) for the normalized 2x2 pair. -/
theorem pair2x2_psd : ∀ x y : Rat,
    0 ≤ (3/10) * x ^ 2 + 2 * (1/5) * x * y + (4/5) * y ^ 2 := by
  apply psd2_of (by grind) (by grind)

/-- `T ≤ I` (positive quadratic form of `I - T`). -/
theorem pair2x2_le_I : ∀ x y : Rat,
    0 ≤ (7/10) * x ^ 2 + 2 * (-(1/5)) * x * y + (1/5) * y ^ 2 := by
  apply psd2_of (by grind) (by grind)

/-- With `C_A = 2`, `m = 1/2`, `C_B^min(2) = 3/2`; the target `δ² ≤ mK_2/n`
succeeds at `n=2` (`K_2=1`) and fails at `n=3` and all `n ≥ 3`. -/
theorem pair2x2_CBmin_two :
    beta (3/10) (1/25) (4/5) (1/4) +
        deltaSq (3/10) (1/25) (4/5) (1/4) /
          (2 - alpha (3/10) (1/25) (4/5)) = 3/2 := by
  unfold deltaSq alpha beta S; grind

theorem pair2x2_succeeds_two :
    deltaSq (3/10) (1/25) (4/5) (1/4) ≤ (1/2) * 1 / 2 := by
  unfold deltaSq S; grind

theorem pair2x2_fails_three :
    (1/2) * 1 / 3 < deltaSq (3/10) (1/25) (4/5) (1/4) := by
  unfold deltaSq S; grind

theorem pair2x2_fails_all_ge_three (n : Rat) (hn : 3 ≤ n) :
    (1/2) * 1 / n < deltaSq (3/10) (1/25) (4/5) (1/4) := by
  have hnpos : 0 < n := by grind
  rw [pair2x2_deltaSq]
  rw [rat_div_lt_div_iff hnpos (by grind : (0 : Rat) < 4)]
  grind

/-- `(3/2)^10 = 59049/1024 > 50`. -/
theorem pair2x2_power :
    ((3 : Rat) / 2) ^ 10 = 59049 / 1024 ∧ (50 : Rat) < ((3 : Rat) / 2) ^ 10 := by
  constructor <;> grind

/-! ### RP Gaussian constant-sector exact values (report-140 §0.3 / H2_CROSS (0.8)) -/

/-- `A = 47/1472`, `C² = 675/1472²`, `D = 77/1472`, `B_c = E = 1/31`. -/
theorem rp_S : S (47/1472) (675/1472 ^ 2) (77/1472) = 2/77 := by unfold S; grind
theorem rp_alpha : alpha (47/1472) (675/1472 ^ 2) (77/1472) = 47/2 := by
  unfold alpha S; grind
theorem rp_beta : beta (47/1472) (675/1472 ^ 2) (77/1472) (1/31) = 77/62 := by
  unfold beta S; grind
theorem rp_beta0 : beta0 (47/1472) (675/1472 ^ 2) (77/1472) (1/31) = 1472/1457 := by
  unfold beta0; grind
theorem rp_kappa : kappa (47/1472) (675/1472 ^ 2) (77/1472) = 675/3619 := by
  unfold kappa; grind
theorem rp_invD : (1 : Rat) / (77/1472) = 1472/77 := by grind
theorem rp_deltaSq :
    deltaSq (47/1472) (675/1472 ^ 2) (77/1472) (1/31) = 675/124 := by
  unfold deltaSq S; grind

/-- Sharpened bound is an equality on the RP Gaussian constant sector. -/
theorem rp_sharp_eq :
    deltaSq (47/1472) (675/1472 ^ 2) (77/1472) (1/31) =
      (1 / (77/1472)) * beta0 (47/1472) (675/1472 ^ 2) (77/1472) (1/31) *
        kappa (47/1472) (675/1472 ^ 2) (77/1472) /
          (1 - kappa (47/1472) (675/1472 ^ 2) (77/1472)) ^ 2 := by
  exact deltaSq_eq_sharp (A := 47/1472) (C2 := 675/1472 ^ 2) (D := 77/1472) (Bc := 1/31)
    (by grind) (by grind) (by unfold S; grind)

/-- Old report bound on the RP sector: `α β κ/(1-κ) = 2442825/365056`, strictly
larger than `δ² = 675/124` by the exact factor `3619/2944`. -/
theorem rp_old_bound :
    alpha (47/1472) (675/1472 ^ 2) (77/1472) *
        beta (47/1472) (675/1472 ^ 2) (77/1472) (1/31) *
        kappa (47/1472) (675/1472 ^ 2) (77/1472) /
          (1 - kappa (47/1472) (675/1472 ^ 2) (77/1472)) = 2442825/365056 := by
  unfold alpha beta kappa S; grind

theorem rp_old_new_ratio :
    (2442825 / 365056 : Rat) = (675 / 124) * (3619 / 2944) := by grind

/-- Exact Gram/Schur `C_B^min(C_A)` values on the RP sector. -/
theorem rp_CBmin_24 :
    beta (47/1472) (675/1472 ^ 2) (77/1472) (1/31) +
        deltaSq (47/1472) (675/1472 ^ 2) (77/1472) (1/31) /
          (24 - alpha (47/1472) (675/1472 ^ 2) (77/1472)) = 376/31 := by
  unfold deltaSq alpha beta S; grind

theorem rp_CBmin_50 :
    beta (47/1472) (675/1472 ^ 2) (77/1472) (1/31) +
        deltaSq (47/1472) (675/1472 ^ 2) (77/1472) (1/31) /
          (50 - alpha (47/1472) (675/1472 ^ 2) (77/1472)) = 2378/1643 := by
  unfold deltaSq alpha beta S; grind

theorem rp_CBmin_100 :
    beta (47/1472) (675/1472 ^ 2) (77/1472) (1/31) +
        deltaSq (47/1472) (675/1472 ^ 2) (77/1472) (1/31) /
          (100 - alpha (47/1472) (675/1472 ^ 2) (77/1472)) = 692/527 := by
  unfold deltaSq alpha beta S; grind

/-- At `C_A = 100` (`m = 153/2`), `K_2 = 1` fails for `n > 1054/75`; witness
`n = 16`: `m/n = 153/32 < 675/124 = δ²`, with `K_2*(16) = 600/527 > 1`. -/
theorem rp_threshold_100 :
    (((100 : Rat) - 47/2) / (675/124) = 1054/75) ∧
    ((153/32 : Rat) < 675/124) ∧
    ((16 : Rat) * (675/124) / (153/2) = 600/527) ∧
    ((1 : Rat) < (16 : Rat) * (675/124) / (153/2)) ∧
    ((128 : Rat) * (675/124) / (153/2) = 4800/527) := by
  have h16 : (16 : Rat) * (675/124) / (153/2) = 600/527 := by grind
  refine ⟨by grind, by grind, by grind, ?_, by grind⟩
  rw [h16]; grind

theorem rp_tower_power :
    ((77 : Rat) / 62) ^ 10 > 8 := by
  have h : ((77 : Rat) / 62) ^ 10 = (77 : Rat) ^ 10 / (62 : Rat) ^ 10 := by grind
  rw [h, Rat.div_def]
  have hnat : (77 : Nat) ^ 10 > 8 * 62 ^ 10 := by decide
  have hrat : (77 : Rat) ^ 10 > 8 * (62 : Rat) ^ 10 := by exact_mod_cast hnat
  have hposNat : (0 : Nat) < 62 ^ 10 := by decide
  have hpos : (0 : Rat) < (62 : Rat) ^ 10 := by exact_mod_cast hposNat
  have hlt := Rat.mul_lt_mul_of_pos_right hrat ((Rat.inv_pos).mpr hpos)
  have h8 : (8 * (62 : Rat) ^ 10) * ((62 : Rat) ^ 10)⁻¹ = 8 := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hpos), Rat.mul_one]
  rwa [h8] at hlt


/-! ## 4. Scalar block counterexamples and weighted coherence (report-089) -/

/-- Counterexample 1: weighted coherence holds (`n'^2 C²/A = 1`) while
M2/Schur fails (`κ = 1` for every `n'`; fibre block `D = 1/n'^2 → 0`). -/
theorem weighted_holds_M2_fails (n : Rat) (hn : 0 < n) :
    n ^ 2 * ((1 / n ^ 2) / 1) = 1 ∧
    kappa 1 (1 / n ^ 2) (1 / n ^ 2) = 1 := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hn2 : n ^ 2 ≠ 0 := rat_pow_ne_zero n hnne 2
  unfold kappa
  constructor <;> grind

/-- Counterexample 2: M2/Schur holds (`κ = 1/n'^2`, positive Schur complement
at `α = 1/2` for `n'^2 > 3/2`) while the weighted quotient `n'^2 C²/A = n'^2`
is unbounded. -/
theorem M2_holds_weighted_fails (n : Rat) (hn : 0 < n) :
    kappa 1 1 (n ^ 2) = 1 / n ^ 2 ∧
    (1 / 1 : Rat) * n ^ 2 = n ^ 2 := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hn2 : n ^ 2 ≠ 0 := rat_pow_ne_zero n hnne 2
  unfold kappa
  constructor <;> grind

theorem M2_holds_schur_positive (n : Rat) (hn : (3 : Rat) / 2 < n ^ 2) :
    0 < 1 - 1 / (n ^ 2 - 1 / 2) := by
  have hd1 : (1 : Rat) < n ^ 2 - 1 / 2 := by grind
  have hdpos : 0 < n ^ 2 - 1 / 2 := by grind
  have hlt : 1 / (n ^ 2 - 1 / 2) < 1 := by
    rw [rat_div_lt_iff hdpos, Rat.one_mul]
    exact hd1
  grind

theorem weighted_quotient_unbounded (B : Rat) :
    ∃ n : Rat, 0 < n ∧ B < n ^ 2 := by
  rcases Rat.nonneg_total B with hB | hB
  · refine ⟨B + 2, by grind, ?_⟩
    have hsq : 0 ≤ B ^ 2 := by
      have h2 : B ^ 2 = B * B := by rw [Rat.pow_succ]; simp
      rw [h2]; exact Rat.mul_nonneg hB hB
    grind
  · refine ⟨2, by grind, ?_⟩
    grind

/-- Exact product-Gaussian weighted quotient (report-089 §0.5 / report-083 §B):
`(n'^6/2)/(n'^6 (2 + 1/n')) = n'/(4n'+2) < 1/4`. -/
theorem gaussian_weighted_identity (n : Rat) (hn : 0 < n) :
    (n ^ 6 / 2) / (n ^ 6 * (2 + 1 / n)) = n / (4 * n + 2) := by
  have hn0 : n ≠ 0 := Rat.ne_of_gt hn
  have h2n : (2 + 1 / n) ≠ 0 := by
    intro h
    have h1 : n * (2 + 1 / n) = 2 * n + 1 := by simp [Rat.div_def]; grind
    have h0 : n * (2 + 1 / n) = 0 := by rw [h, Rat.mul_zero]
    rw [h1] at h0; grind
  have hden1 : n ^ 6 * (2 + 1 / n) ≠ 0 := rat_mul_ne_zero (rat_pow_ne_zero n hn0 6) h2n
  have hden2 : 4 * n + 2 ≠ 0 := by grind
  apply rat_div_eq_div_of_mul hden1 hden2
  simp only [Rat.div_def, Rat.one_mul]
  grind

theorem gaussian_weighted_lt_quarter (n : Rat) (hn : 0 < n) :
    n / (4 * n + 2) < (1 / 4 : Rat) := by
  have hden : 0 < 4 * n + 2 := by grind
  rw [rat_div_lt_div_iff hden (by grind : (0 : Rat) < 4)]
  grind

/-- Sharpness of the constant `1/4`: for every `ε > 0` the quotient exceeds
`1/4 - ε` at `n' = 1/(2ε)`. -/
theorem gaussian_weighted_sharp (eps : Rat) (he : 0 < eps) :
    ∃ n : Rat, 0 < n ∧ (1 / 4 : Rat) - eps < n / (4 * n + 2) := by
  refine ⟨1 / (2 * eps), ?_, ?_⟩
  · rw [Rat.div_def]
    exact Rat.mul_pos (by grind) ((Rat.inv_pos).mpr (by grind))
  · have hden : 0 < 4 * (1 / (2 * eps)) + 2 := by
      rw [Rat.div_def]
      have hinv : 0 < (2 * eps)⁻¹ := (Rat.inv_pos).mpr (by grind)
      have : 0 < 4 * ((2 * eps)⁻¹ * 1) :=
        Rat.mul_pos (by grind) (by exact Rat.mul_pos hinv (by grind))
      grind
    rw [rat_lt_div_iff hden]
    have hepsne : eps ≠ 0 := Rat.ne_of_gt he
    rw [Rat.div_def]
    grind

/-- Product-Gaussian `M2` leakage `κ = 1/(4n'^2 + 2n') ≤ 1/(4n'^2)`. -/
theorem gaussian_kappa_le (n : Rat) (hn : 0 < n) :
    (1 : Rat) / (4 * n ^ 2 + 2 * n) ≤ 1 / (4 * n ^ 2) := by
  have hn2 : 0 < n ^ 2 := rat_pow_pos n hn 2
  have h1 : 0 < 4 * n ^ 2 + 2 * n := by grind
  have h2 : 0 < 4 * n ^ 2 := by grind
  rw [rat_div_le_div_iff h1 h2]
  grind

/-- Higher even Hermite modes `He_m`: leading weighted constants
`K_m = (2^{m-1}-1)/2^{2m-2}`; values `1/4, 7/64, 31/1024, 127/16384`,
decreasing from `m=2` onward. -/
def Km (m : Nat) : Rat := ((2 : Rat) ^ (m - 1) - 1) / (2 : Rat) ^ (2 * (m - 1))

theorem hermite_constants :
    Km 2 = 1 / 4 ∧ Km 4 = 7 / 64 ∧ Km 6 = 31 / 1024 ∧ Km 8 = 127 / 16384 ∧
    Km 4 < Km 2 ∧ Km 6 < Km 4 ∧ Km 8 < Km 6 := by
  unfold Km
  grind

/-- Sharp weakening (`report-089 §0.6`): since `D_coh ≤ n'^4 A`, the leakage
satisfies `κ = R_coh D_coh/(n'^8 A) ≤ R_coh/n'^4`. -/
theorem weakening_kappa_le (R D A n : Rat) (hn : 0 < n) (hA : 0 < A)
    (hR : 0 ≤ R) (hDle : D ≤ n ^ 4 * A) :
    R * D / (n ^ 8 * A) ≤ R / n ^ 4 := by
  have h4pos : 0 < n ^ 4 := rat_pow_pos n hn 4
  have h8pos : 0 < n ^ 8 := rat_pow_pos n hn 8
  have hden1 : 0 < n ^ 8 * A := Rat.mul_pos h8pos hA
  rw [rat_div_le_div_iff hden1 h4pos]
  have hmn : n ^ 8 = n ^ 4 * n ^ 4 := by
    simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
    grind
  rw [hmn]
  have hstep : D * n ^ 4 ≤ (n ^ 4 * A) * n ^ 4 :=
    Rat.mul_le_mul_of_nonneg_right hDle (Rat.le_of_lt h4pos)
  have hstep2 : R * (D * n ^ 4) ≤ R * ((n ^ 4 * A) * n ^ 4) :=
    Rat.mul_le_mul_of_nonneg_left hstep hR
  grind

/-- Uniform `R_coh ≤ C n'^3` gives `κ ≤ C/n'`, hence `κ ≤ C/(2 n_{j-1})` for
`n' = 2 n_{j-1}` (the dyadic summability sufficient condition). -/
theorem cubic_Rcoh_gives_kappa (R C n : Rat) (hn : 0 < n) (_hC : 0 ≤ C)
    (hbound : R ≤ C * n ^ 3) :
    R / n ^ 4 ≤ C / n := by
  have h4pos : 0 < n ^ 4 := rat_pow_pos n hn 4
  rw [rat_div_le_div_iff h4pos hn]
  have h3 : 0 ≤ n ^ 3 := Rat.le_of_lt (rat_pow_pos n hn 3)
  have hstep : R * n ≤ (C * n ^ 3) * n := by
    have := Rat.mul_le_mul_of_nonneg_right hbound (Rat.le_of_lt hn)
    exact this
  have hpow : n ^ 4 = n ^ 3 * n := by rw [Rat.pow_succ]
  rw [hpow]
  grind

theorem cubic_Rcoh_dyadic (R C n : Rat) (hn : 0 < n) (hC : 0 ≤ C)
    (hbound : R ≤ C * (2 * n) ^ 3) :
    R / (2 * n) ^ 4 ≤ C / (2 * n) :=
  cubic_Rcoh_gives_kappa R C (2 * n) (by grind) hC hbound

/-! ## 5. Exact formal-series arithmetic kills (report-022 §2) -/

/-- Single-Wilson closure: exact `t^8/432` vs matched Wilson `t^8/128`
(ratio `8/27`; mismatch `19/3456` in favor of Wilson). -/
theorem series_singleWilson :
    ((1 / 432 : Rat) / (1 / 128) = 8 / 27) ∧
    ((1 / 128 : Rat) - 1 / 432 = 19 / 3456) ∧
    ((1 / 432 : Rat) - 1 / 128 = -19 / 3456) ∧
    ((1 / 2 : Rat) * (1 / 8) ^ 2 = 1 / 128) := by
  refine ⟨by grind, by grind, by grind, by grind⟩

/-- `β^8` mismatch conversion: `t = β/2`, so `(19/3456) t^8 = (19/884736) β^8`. -/
theorem series_beta8_mismatch :
    ((19 / 3456 : Rat) / 256 = 19 / 884736) ∧
    ((19 / 3456 : Rat) * (1 / 256) = 19 / 884736) := by
  constructor <;> grind

/-- Two-coupling single-plaquette closure: predicted `E[χ_3] = -5/13824` vs
exact `+1/82944`: ratio `-30`, mismatch `-31/82944`. -/
theorem series_twoCoupling :
    ((-5 / 13824 : Rat) / (1 / 82944) = -30) ∧
    ((-5 / 13824 : Rat) - (1 / 82944) = -31 / 82944) ∧
    ((1 / 82944 : Rat) - (-5 / 13824) = 31 / 82944) := by
  refine ⟨by grind, by grind, by grind⟩

/-! ## 6. Strong-coupling trial, six-spin fusion, cancellation and erratum arithmetic -/

/-- Finite-`n` strong-coupling trial expressions (report-140 §5 / report-07). -/
def Lodd (n β : Rat) : Rat := β ^ 2 * (7 * n ^ 2 + 2) / (256 * n ^ 6)
def Leven (n β : Rat) : Rat := β ^ 4 * (2 * n - 1) ^ 2 / (1024 * n ^ 4)
def K2trial (n β m : Rat) : Rat := n * (Lodd n β + Leven n β) / m

theorem trial_values_at_two :
    K2trial 2 (1 / 10) 1 = 3009 / 81920000 ∧
    K2trial 2 (1 / 5) 1 = 759 / 5120000 ∧
    K2trial 2 1 1 = 39 / 8192 := by
  unfold K2trial Lodd Leven
  grind

/-- Exact concrete monotonicity check of the trial `K_2^*` at `β=1/10, m=1`
(numerical table of report-140 §5: decreasing from the max at `n=2`). -/
theorem trial_decreases_sample :
    K2trial 3 (1 / 10) 1 < K2trial 2 (1 / 10) 1 ∧
    K2trial 4 (1 / 10) 1 < K2trial 3 (1 / 10) 1 ∧
    K2trial 8 (1 / 10) 1 < K2trial 4 (1 / 10) 1 ∧
    K2trial 128 (1 / 10) 1 < K2trial 8 (1 / 10) 1 := by
  unfold K2trial Lodd Leven
  grind

/-- Six-spin fusion vertex for six equal spins `m` (report-063):
`N_e(m^6) = ((m+2)^4 - m^4)/16 = (m^3 + 3m^2 + 4m + 2)/2`. -/
theorem sixSpinFusion (m : Rat) :
    ((m + 2) ^ 4 - m ^ 4) / 16 = (m ^ 3 + 3 * m ^ 2 + 4 * m + 2) / 2 := by
  grind

/-- Bare-factor cancellation in the 2D (`4 log Z_n - log Z_{2n}`) and 4D
(`16 log Z_n - log Z_{2n}`) dual normalisation errata of report-063. -/
theorem erratum_cancel_2d (β n : Rat) :
    4 * (-(β * n ^ 2)) - (-(β * (2 * n) ^ 2)) = 0 := by grind

theorem erratum_cancel_4d (β n : Rat) :
    16 * (6 * β * n ^ 4) - 6 * β * (2 * n) ^ 4 = 0 := by grind

/-- report-140 §4 erratum direction: on `α < 2`, `α ≤ α_max` gives
`1/(2-α) ≤ 1/(2-α_max)`, the wrong direction for a lower bound. -/
theorem erratum_direction {α αmax : Rat} (hα : α < 2) (hmax : αmax < 2)
    (hle : α ≤ αmax) :
    1 / (2 - α) ≤ 1 / (2 - αmax) := by
  have h1 : 0 < 2 - αmax := by grind
  have h2 : 0 < 2 - α := by grind
  rw [rat_div_le_div_iff h2 h1]
  grind

/-- The old displayed certificate value `2.0677357549...` is exactly
`5174/3421 + (453682205760/2306530797493)/(2 - 693240/421219)`, and exceeds
the repaired upper bound `2.0642062507337...`. -/
theorem erratum_old_value :
    (5174 / 3421 : Rat) +
        (453682205760 / 2306530797493) / (2 - 693240 / 421219) =
      412794956616986 / 199636223159659 := by grind

theorem erratum_old_exceeds_repaired :
    (3312015525583380068048526384749493 : Rat) /
        1604498351076167075256982407479296 <
      412794956616986 / 199636223159659 := by grind

/-- Repaired exact interval lower bound `β_lo + δ²_lo/(2-α_lo) > 2`. -/
theorem erratum_repaired_lower :
    (2 : Rat) <
      635906980912029763319345138475606361 /
        308063683407140223628203029721776128 := by grind

theorem erratum_repaired_lower_formula :
    (1664941474719 / 1099511627776 : Rat) +
        ((77043236778926958143327 / 390162681794923669225472) /
          (2 - 3039911398375305715 / 1852540753360715776)) =
      635906980912029763319345138475606361 /
        308063683407140223628203029721776128 := by grind

/-- Repaired `C_B^min(2)` interval upper endpoint is `< 2`; the strict-gap
conclusion `C_B^min(2) < 2 < β + δ²/(2-α)` survives the corrected direction. -/
theorem erratum_CBmin_lt_two :
    (2018204218635 : Rat) / 1099511627776 < 2 := by grind

/-- Anisotropic block-map example `L = (2,3,2,3)`, axial determinant
`3 * 2 * 3 = 18` is not the isotropic scalar `L I` value (report-074 §4). -/
theorem aniso_det_2323 : (3 : Nat) * 2 * 3 = 18 := by decide


/-! ## 7. report-023 series correction and report-049 cube-polymer integer counts -/

/-- report-023 corrections to the one-step marginal coefficients: `t^10`
coefficient `21/32` (not `3/16`) and `t^12` coefficient `77/512` (not
`235/1536`); the report-022 two-coupling kill is unaffected. -/
theorem series_corrections_023 :
    ((21 / 32 : Rat) = 3 / 16 + 15 / 32) ∧
    ((77 / 512 : Rat) = 231 / 1536) ∧
    ((235 / 1536 : Rat) - 77 / 512 = 1 / 384) ∧
    ((77 / 512 : Rat) - 235 / 1536 = -1 / 384) := by
  refine ⟨by grind, by grind, by grind, by grind⟩

/-- Exact integer counts of the local 4D unit-cube polymer graph (report-049):
degree-distribution total `2 * 1062` edges, neighbour split `60 + 18 = 78`,
independent-set count sum `532956`, and shape integrals `2^{-4}, 2^{-8},
2^{-12}`. -/
theorem cube_polymer_counts :
    ((22 : Nat) * 12 + 24 * 48 + 34 * 6 + 42 * 12 = 2 * 1062) ∧
    ((60 : Nat) + 18 = 78) ∧
    ((1 : Nat) + 78 + 1941 + 19624 + 88479 + 183258 + 170107 + 62136 + 7332 = 532956) ∧
    ((1 : Rat) / 2 ^ 4 = 1 / 16 ∧ (1 : Rat) / 2 ^ 8 = 1 / 256 ∧
      (1 : Rat) / 2 ^ 12 = 1 / 4096) := by
  refine ⟨by decide, by decide, by decide, by grind⟩

end W36.Cavalry
