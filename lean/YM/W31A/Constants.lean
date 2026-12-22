import Mathlib

/-!
# YM.W31A.Constants

Scalar constants and dyadic product convergence for the conditional H2 chain of
report (`research/H2_LINKED_CLUSTER.md`) / report (`research/XAVG_RP.md`):

* `eta_bound_p1`: `ε_X ≤ B/n'`, `R ≤ C_R (n')⁴`, `C_F ≤ C_F⁰` imply
  `√(ε_X R C_F)/(n')² ≤ √(B C_R C_F⁰)/√n'`.
* `CB_bound_p1` / `CB_bound_p2`: if `ε_X ≤ B/n'` (resp. `B/(n')²`) and
  `η ≤ K0/√n'` (resp. `K0/n'`) with sum `≤ 1/2`, then
  `1/(1-ε_X-η) ≤ 1 + (2B+2K0)/√n'` (resp. `1 + (2B+2K0)/n'`).
* `CA_bound`, `CA_bound_two`: `C_A = C_F/(1-η)` monotonicity and `η ≤ 1/2`
  gives `C_A ≤ 2 C_F⁰`.
* `K1 B CR CF0 = 2B + 2√(B CR CF0)` (with `CR = 16` this is the
  `K_1 = 2(B + 4√(B C_F⁰))` of report (19)).
* `prod_one_add_le_exp`, `geom_sum_range_le`, `dyadic_product_bound`,
  `dyadic_product_range`: for `n_j = n₀ 2^j`,
  `∏_{t=0}^m (1 + K/√n_{j+t}) ≤ exp((2+√2) K / √n_j)`, and the p=2 analogue
  `∏_{t=0}^m (1 + K/n_{j+t}) ≤ exp(2K/n_j)`.
* exact fibre arithmetic `ϖ(1/6)=9/32`, `ϖ(1/8)=155/224`, and
  `64/357 < 2/9`.

No `sorry`, no axioms.
-/

open scoped BigOperators RealInnerProductSpace

namespace YM.W31A

/-! ## Constants from `η`, `C_A`, `C_B` -/

/-- The report `K_1` constant `2B + 2√(B C_R C_F⁰)`. -/
noncomputable def K1 (B CR CF0 : ℝ) : ℝ :=
  2 * B + 2 * Real.sqrt (B * CR * CF0)

/-- `η = √(ε_X R C_F)/(n')²` bound in the `p=1` regime. -/
lemma eta_bound_p1 {ε R CF B CR CF0 n : ℝ}
    (hn : 0 < n) (hε0 : 0 ≤ ε) (hR0 : 0 ≤ R) (hCF0 : 0 ≤ CF)
    (hB0 : 0 ≤ B) (hCR0 : 0 ≤ CR) (hCF00 : 0 ≤ CF0)
    (hε : ε ≤ B / n) (hR : R ≤ CR * n ^ 4) (hCF : CF ≤ CF0) :
    Real.sqrt (ε * R * CF) / n ^ 2 ≤
      Real.sqrt (B * CR * CF0) / Real.sqrt n := by
  have hBdiv0 : 0 ≤ B / n := div_nonneg hB0 (le_of_lt hn)
  have hRn0 : 0 ≤ CR * n ^ 4 := mul_nonneg hCR0 (by positivity)
  have h1 : ε * R ≤ (B / n) * (CR * n ^ 4) :=
    mul_le_mul hε hR hR0 hBdiv0
  have h2 : ε * R * CF ≤ ((B / n) * (CR * n ^ 4)) * CF0 :=
    mul_le_mul h1 hCF hCF00 (mul_nonneg hBdiv0 hRn0)
  have h3 : ((B / n) * (CR * n ^ 4)) * CF0 = B * CR * CF0 * n ^ 3 := by
    have hn0 : n ≠ 0 := ne_of_gt hn
    field_simp
  have hprod : ε * R * CF ≤ B * CR * CF0 * n ^ 3 := by
    rw [h3] at h2
    exact h2
  have hn4pos : 0 < n ^ 4 := by positivity
  have hdiv : ε * R * CF / n ^ 4 ≤ B * CR * CF0 / n := by
    rw [div_le_div_iff₀ hn4pos hn]
    have hmul := mul_le_mul_of_nonneg_right hprod (le_of_lt hn)
    have hrew : B * CR * CF0 * n ^ 3 * n = B * CR * CF0 * n ^ 4 := by ring
    rw [hrew] at hmul
    exact hmul
  have hsqrtn4 : Real.sqrt (n ^ 4) = n ^ 2 := by
    have h : n ^ 4 = (n ^ 2) ^ 2 := by ring
    rw [h, Real.sqrt_sq (sq_nonneg n)]
  have ha0 : 0 ≤ ε * R * CF := mul_nonneg (mul_nonneg hε0 hR0) hCF0
  have hL : Real.sqrt (ε * R * CF) / n ^ 2 =
      Real.sqrt (ε * R * CF / n ^ 4) := by
    rw [Real.sqrt_div ha0 (n ^ 4), hsqrtn4]
  have hRside : Real.sqrt (B * CR * CF0) / Real.sqrt n =
      Real.sqrt (B * CR * CF0 / n) := by
    rw [Real.sqrt_div (mul_nonneg (mul_nonneg hB0 hCR0) hCF00) n]
  rw [hL, hRside]
  exact Real.sqrt_le_sqrt hdiv

/-- Elementary `1/(1-v) ≤ 1 + 2v` for `0 ≤ v ≤ 1/2`. -/
lemma inv_one_sub_le_one_add_two_mul {v : ℝ} (hv0 : 0 ≤ v) (hv : v ≤ 1 / 2) :
    1 / (1 - v) ≤ 1 + 2 * v := by
  have hden : 0 < 1 - v := by linarith
  rw [div_le_iff₀ hden]
  nlinarith [sq_nonneg v]

/-- `C_B = 1/(1-ε_X-η) ≤ 1 + (2B+2K0)/√n'` in the `p=1` regime. -/
lemma CB_bound_p1 {ε η B K0 n : ℝ}
    (hn : 1 ≤ n) (hε0 : 0 ≤ ε) (hη0 : 0 ≤ η)
    (hB : 0 ≤ B) (hK0 : 0 ≤ K0)
    (hε : ε ≤ B / n) (hη : η ≤ K0 / Real.sqrt n)
    (hsmall : B / n + K0 / Real.sqrt n ≤ 1 / 2) :
    1 / (1 - ε - η) ≤ 1 + (2 * B + 2 * K0) / Real.sqrt n := by
  have hnpos : 0 < n := by linarith
  have hsqrt_ge_one : 1 ≤ Real.sqrt n := by
    have h1 : (1 : ℝ) ^ 2 ≤ n := by simpa using hn
    rw [← Real.sqrt_one]
    exact Real.sqrt_le_sqrt h1
  have hv0 : 0 ≤ ε + η := add_nonneg hε0 hη0
  have hvle : ε + η ≤ B / n + K0 / Real.sqrt n := add_le_add hε hη
  have hv : ε + η ≤ 1 / 2 := le_trans hvle hsmall
  have h1 : 1 / (1 - (ε + η)) ≤ 1 + 2 * (ε + η) :=
    inv_one_sub_le_one_add_two_mul hv0 hv
  have h2 : 1 / (1 - ε - η) = 1 / (1 - (ε + η)) := by congr 1; ring
  have h3 : 2 * (ε + η) ≤ 2 * (B / n + K0 / Real.sqrt n) := by linarith
  have h4 : B / n ≤ B / Real.sqrt n := by
    rw [div_le_div_iff₀ hnpos (Real.sqrt_pos.mpr hnpos)]
    have hsq : (Real.sqrt n) ^ 2 = n := Real.sq_sqrt (le_of_lt hnpos)
    have hsqrt_le_n : Real.sqrt n ≤ n := by
      nlinarith [sq_nonneg (Real.sqrt n), hsq, hsqrt_ge_one]
    exact mul_le_mul_of_nonneg_left hsqrt_le_n hB
  have h5 : (B / n + K0 / Real.sqrt n) ≤ (B + K0) / Real.sqrt n := by
    rw [add_div]
    exact add_le_add_right h4 _
  have h6 : 1 + 2 * (B / n + K0 / Real.sqrt n) ≤
      1 + (2 * B + 2 * K0) / Real.sqrt n := by
    have h : 2 * (B / n + K0 / Real.sqrt n) ≤ 2 * ((B + K0) / Real.sqrt n) := by
      exact mul_le_mul_of_nonneg_left h5 (by norm_num)
    have hrew : 2 * ((B + K0) / Real.sqrt n) = (2 * B + 2 * K0) / Real.sqrt n := by
      ring
    linarith
  rw [h2]
  linarith

/-- `C_B = 1/(1-ε_X-η) ≤ 1 + (2B+2K0)/n'` in the `p=2` regime. -/
lemma CB_bound_p2 {ε η B K0 n : ℝ}
    (hn : 1 ≤ n) (hε0 : 0 ≤ ε) (hη0 : 0 ≤ η)
    (hB : 0 ≤ B) (hK0 : 0 ≤ K0)
    (hε : ε ≤ B / n ^ 2) (hη : η ≤ K0 / n)
    (hsmall : B / n ^ 2 + K0 / n ≤ 1 / 2) :
    1 / (1 - ε - η) ≤ 1 + (2 * B + 2 * K0) / n := by
  have hnpos : 0 < n := by linarith
  have hv0 : 0 ≤ ε + η := add_nonneg hε0 hη0
  have hvle : ε + η ≤ B / n ^ 2 + K0 / n := add_le_add hε hη
  have hv : ε + η ≤ 1 / 2 := le_trans hvle hsmall
  have h1 : 1 / (1 - (ε + η)) ≤ 1 + 2 * (ε + η) :=
    inv_one_sub_le_one_add_two_mul hv0 hv
  have h2 : 1 / (1 - ε - η) = 1 / (1 - (ε + η)) := by congr 1; ring
  have h3 : 2 * (ε + η) ≤ 2 * (B / n ^ 2 + K0 / n) := by linarith
  have h4 : B / n ^ 2 ≤ B / n := by
    rw [div_le_div_iff₀ (by positivity) hnpos]
    have hn_le_n2 : n ≤ n ^ 2 := by nlinarith [sq_nonneg (n - 1), hn]
    exact mul_le_mul_of_nonneg_left hn_le_n2 hB
  have h5 : B / n ^ 2 + K0 / n ≤ (B + K0) / n := by
    rw [add_div]
    exact add_le_add_right h4 _
  have h6 : 1 + 2 * (B / n ^ 2 + K0 / n) ≤ 1 + (2 * B + 2 * K0) / n := by
    have h : 2 * (B / n ^ 2 + K0 / n) ≤ 2 * ((B + K0) / n) :=
      mul_le_mul_of_nonneg_left h5 (by norm_num)
    have hrew : 2 * ((B + K0) / n) = (2 * B + 2 * K0) / n := by ring
    linarith
  rw [h2]
  linarith

/-- `C_A = C_F/(1-η)` is bounded by `C_F⁰/(1-η)`. -/
lemma CA_bound {CF η CF0 : ℝ} (hCF0 : CF ≤ CF0) (hη : η < 1) :
    CF / (1 - η) ≤ CF0 / (1 - η) := by
  have hden : 0 < 1 - η := by linarith
  exact div_le_div_of_nonneg_right hCF0 (le_of_lt hden)

/-- If `η ≤ 1/2`, then `C_A = C_F/(1-η) ≤ 2 C_F⁰`. -/
lemma CA_bound_two {CF η CF0 : ℝ} (hCF : 0 < CF) (hCF0 : CF ≤ CF0)
    (hη0 : 0 ≤ η) (hη : η ≤ 1 / 2) :
    CF / (1 - η) ≤ 2 * CF0 := by
  have hden : 0 < 1 - η := by linarith
  have hCF0pos : 0 < CF0 := lt_of_lt_of_le hCF hCF0
  have h1 : CF / (1 - η) ≤ CF0 / (1 - η) :=
    div_le_div_of_nonneg_right hCF0 (le_of_lt hden)
  have h2 : CF0 / (1 - η) ≤ 2 * CF0 := by
    rw [div_le_iff₀ hden]
    nlinarith [hCF0pos, hη0, hη]
  exact le_trans h1 h2

/-! ## Dyadic products -/

/-- Dyadic scale sequence `n_j = n₀ 2^j`. -/
noncomputable def dyadic (n0 : ℝ) (j : ℕ) : ℝ := n0 * (2 : ℝ) ^ j

lemma dyadic_pos {n0 : ℝ} (hn0 : 0 < n0) (j : ℕ) : 0 < dyadic n0 j :=
  mul_pos hn0 (by positivity)

lemma dyadic_succ (n0 : ℝ) (j : ℕ) : dyadic n0 (j + 1) = 2 * dyadic n0 j := by
  unfold dyadic
  rw [pow_succ]
  ring

lemma dyadic_add (n0 : ℝ) (j t : ℕ) :
    dyadic n0 (j + t) = dyadic (dyadic n0 j) t := by
  unfold dyadic
  rw [pow_add]
  ring

lemma sqrt_dyadic (n0 : ℝ) (hn0 : 0 ≤ n0) (t : ℕ) :
    Real.sqrt (dyadic n0 t) = Real.sqrt n0 * (Real.sqrt 2) ^ t := by
  unfold dyadic
  rw [Real.sqrt_mul hn0]
  congr 1
  induction t with
  | zero => simp
  | succ t ih =>
      rw [pow_succ, Real.sqrt_mul (by positivity), ih]

lemma one_div_sqrt_dyadic (n0 : ℝ) (hn0 : 0 < n0) (t : ℕ) :
    1 / Real.sqrt (dyadic n0 t) =
      (1 / Real.sqrt n0) * ((Real.sqrt 2)⁻¹) ^ t := by
  have hs : Real.sqrt n0 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hn0)
  have hs2 : Real.sqrt 2 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (by norm_num))
  have hpow2 : (Real.sqrt 2) ^ t ≠ 0 := pow_ne_zero t hs2
  rw [sqrt_dyadic n0 (le_of_lt hn0) t]
  field_simp [hs, hpow2]

/-- `∏ (1 + x_i) ≤ exp (∑ x_i)` for nonnegative `x_i`. -/
lemma prod_one_add_le_exp {α : Type*} (s : Finset α) (x : α → ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) :
    ∏ i ∈ s, (1 + x i) ≤ Real.exp (∑ i ∈ s, x i) := by
  have hterm : ∀ i ∈ s, 1 + x i ≤ Real.exp (x i) := by
    intro i _
    have h := Real.add_one_le_exp (x i)
    linarith
  calc
    ∏ i ∈ s, (1 + x i) ≤ ∏ i ∈ s, Real.exp (x i) := by
      apply Finset.prod_le_prod₀
      · intro i hi; linarith [hx i hi]
      · intro i hi; exact hterm i hi
    _ = Real.exp (∑ i ∈ s, x i) := (Real.exp_sum s x).symm

/-- Geometric sum bound `∑_{t=0}^m r^t ≤ 1/(1-r)` for `0 ≤ r < 1`. -/
lemma geom_sum_range_le {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) (m : ℕ) :
    ∑ t ∈ Finset.range (m + 1), r ^ t ≤ 1 / (1 - r) := by
  have hden : 0 < 1 - r := by linarith
  have hidentity : (1 - r) * ∑ t ∈ Finset.range (m + 1), r ^ t =
      1 - r ^ (m + 1) := by
    induction m with
    | zero => simp
    | succ m ih =>
        rw [Finset.sum_range_succ, mul_add, ih]
        rw [pow_succ (r) (m + 1)]
        ring
  have hle : (1 - r) * ∑ t ∈ Finset.range (m + 1), r ^ t ≤ 1 := by
    rw [hidentity]
    have hpow : 0 ≤ r ^ (m + 1) := pow_nonneg hr0 _
    linarith
  rw [le_div_iff₀ hden]
  linarith

lemma inv_one_sub_inv_sqrt_two :
    1 / (1 - (Real.sqrt 2)⁻¹) = 2 + Real.sqrt 2 := by
  have hpos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hlt : 1 < Real.sqrt 2 := Real.one_lt_sqrt_two
  have hsq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hrlt : (Real.sqrt 2)⁻¹ < 1 := inv_lt_one_of_one_lt hlt
  have hden : 1 - (Real.sqrt 2)⁻¹ ≠ 0 := by linarith
  field_simp [hden, ne_of_gt hpos]
  nlinarith [hsq]

lemma sum_range_inv_sqrt_two_pow_le (m : ℕ) :
    ∑ t ∈ Finset.range (m + 1), ((Real.sqrt 2)⁻¹) ^ t ≤ 2 + Real.sqrt 2 := by
  have hpos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hr0 : 0 ≤ (Real.sqrt 2)⁻¹ := by positivity
  have hr1 : (Real.sqrt 2)⁻¹ < 1 := inv_lt_one_of_one_lt Real.one_lt_sqrt_two
  calc
    ∑ t ∈ Finset.range (m + 1), ((Real.sqrt 2)⁻¹) ^ t
        ≤ 1 / (1 - (Real.sqrt 2)⁻¹) := geom_sum_range_le hr0 hr1 m
    _ = 2 + Real.sqrt 2 := inv_one_sub_inv_sqrt_two

lemma sum_range_inv_two_pow_le (m : ℕ) :
    ∑ t ∈ Finset.range (m + 1), ((2 : ℝ)⁻¹) ^ t ≤ 2 := by
  have hr0 : (0 : ℝ) ≤ (2 : ℝ)⁻¹ := by norm_num
  have hr1 : (2 : ℝ)⁻¹ < 1 := by norm_num
  have h := geom_sum_range_le hr0 hr1 m
  have h1 : (1 : ℝ) - (2 : ℝ)⁻¹ = 1 / 2 := by norm_num
  rw [h1] at h
  have h2 : (1 : ℝ) / (1 / 2) = 2 := by norm_num
  rwa [h2] at h

/-- Dyadic p=1 product bound. -/
lemma dyadic_product_bound {n0 K : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ K) (m : ℕ) :
    ∏ t ∈ Finset.range (m + 1), (1 + K / Real.sqrt (dyadic n0 t))
      ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) := by
  have hsqrtn0 : 0 < Real.sqrt n0 := Real.sqrt_pos.mpr hn0
  have hr0 : 0 ≤ (Real.sqrt 2)⁻¹ := by positivity
  have hx0 : ∀ t ∈ Finset.range (m + 1),
      0 ≤ (1 / Real.sqrt n0) * (K * ((Real.sqrt 2)⁻¹) ^ t) := by
    intro t _
    apply mul_nonneg (by positivity)
    exact mul_nonneg hK (pow_nonneg hr0 t)
  calc
    ∏ t ∈ Finset.range (m + 1), (1 + K / Real.sqrt (dyadic n0 t))
        = ∏ t ∈ Finset.range (m + 1),
            (1 + (1 / Real.sqrt n0) * (K * ((Real.sqrt 2)⁻¹) ^ t)) := by
          apply Finset.prod_congr rfl
          intro t _
          have h1 : K / Real.sqrt (dyadic n0 t) =
              K * ((1 / Real.sqrt n0) * ((Real.sqrt 2)⁻¹) ^ t) := by
            rw [div_eq_mul_inv, ← one_div, one_div_sqrt_dyadic n0 hn0 t]
          rw [h1]
          ring
    _ ≤ Real.exp (∑ t ∈ Finset.range (m + 1),
            (1 / Real.sqrt n0) * (K * ((Real.sqrt 2)⁻¹) ^ t)) :=
          prod_one_add_le_exp _ _ hx0
    _ = Real.exp ((K / Real.sqrt n0) *
            ∑ t ∈ Finset.range (m + 1), ((Real.sqrt 2)⁻¹) ^ t) := by
          congr 1
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro t _
          ring
    _ ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt n0) := by
          apply Real.exp_le_exp.mpr
          have hsum := sum_range_inv_sqrt_two_pow_le m
          have hfac : 0 ≤ K / Real.sqrt n0 := div_nonneg hK (le_of_lt hsqrtn0)
          calc
            (K / Real.sqrt n0) * ∑ t ∈ Finset.range (m + 1),
                ((Real.sqrt 2)⁻¹) ^ t
                ≤ (K / Real.sqrt n0) * (2 + Real.sqrt 2) :=
                  mul_le_mul_of_nonneg_left hsum hfac
            _ = (2 + Real.sqrt 2) * K / Real.sqrt n0 := by ring

/-- Shifted dyadic p=1 product bound from a pointwise `1 + K/√n_j` bound. -/
lemma dyadic_product_range {n0 K : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ K)
    {CB : ℕ → ℝ} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ 1 + K / Real.sqrt (dyadic n0 j))
    (j m : ℕ) :
    ∏ t ∈ Finset.range (m + 1), CB (j + t)
      ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt (dyadic n0 j)) := by
  have hdj : 0 < dyadic n0 j := dyadic_pos hn0 j
  calc
    ∏ t ∈ Finset.range (m + 1), CB (j + t)
        ≤ ∏ t ∈ Finset.range (m + 1),
            (1 + K / Real.sqrt (dyadic (dyadic n0 j) t)) := by
          apply Finset.prod_le_prod₀
          · intro t _; exact hCB0 (j + t)
          · intro t _
            rw [← dyadic_add n0 j t]
            exact hCB (j + t)
    _ ≤ Real.exp ((2 + Real.sqrt 2) * K / Real.sqrt (dyadic n0 j)) :=
          dyadic_product_bound hdj hK m

/-- Dyadic p=2 product bound. -/
lemma dyadic_product_bound_p2 {n0 K : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ K) (m : ℕ) :
    ∏ t ∈ Finset.range (m + 1), (1 + K / dyadic n0 t)
      ≤ Real.exp (2 * K / n0) := by
  have hx0 : ∀ t ∈ Finset.range (m + 1),
      0 ≤ (1 / n0) * (K * ((2 : ℝ)⁻¹) ^ t) := by
    intro t _
    apply mul_nonneg (by positivity)
    exact mul_nonneg hK (pow_nonneg (by norm_num) t)
  have hdiv : ∀ t : ℕ, 1 / dyadic n0 t =
      (1 / n0) * ((2 : ℝ)⁻¹) ^ t := by
    intro t
    unfold dyadic
    have hn0nz : n0 ≠ 0 := ne_of_gt hn0
    have hpow2 : (2 : ℝ) ^ t ≠ 0 := pow_ne_zero t (by norm_num)
    field_simp [hn0nz, hpow2]
  calc
    ∏ t ∈ Finset.range (m + 1), (1 + K / dyadic n0 t)
        = ∏ t ∈ Finset.range (m + 1),
            (1 + (1 / n0) * (K * ((2 : ℝ)⁻¹) ^ t)) := by
          apply Finset.prod_congr rfl
          intro t _
          have h1 : K / dyadic n0 t =
              K * ((1 / n0) * ((2 : ℝ)⁻¹) ^ t) := by
            rw [div_eq_mul_inv, ← one_div, hdiv t]
          rw [h1]
          ring
    _ ≤ Real.exp (∑ t ∈ Finset.range (m + 1),
            (1 / n0) * (K * ((2 : ℝ)⁻¹) ^ t)) :=
          prod_one_add_le_exp _ _ hx0
    _ = Real.exp ((K / n0) *
            ∑ t ∈ Finset.range (m + 1), ((2 : ℝ)⁻¹) ^ t) := by
          congr 1
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro t _
          ring
    _ ≤ Real.exp (2 * K / n0) := by
          apply Real.exp_le_exp.mpr
          have hsum := sum_range_inv_two_pow_le m
          have hfac : 0 ≤ K / n0 := div_nonneg hK (le_of_lt hn0)
          calc
            (K / n0) * ∑ t ∈ Finset.range (m + 1), ((2 : ℝ)⁻¹) ^ t
                ≤ (K / n0) * 2 := mul_le_mul_of_nonneg_left hsum hfac
            _ = 2 * K / n0 := by ring

/-- Shifted dyadic p=2 product bound. -/
lemma dyadic_product_range_p2 {n0 K : ℝ} (hn0 : 0 < n0) (hK : 0 ≤ K)
    {CB : ℕ → ℝ} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ 1 + K / dyadic n0 j)
    (j m : ℕ) :
    ∏ t ∈ Finset.range (m + 1), CB (j + t)
      ≤ Real.exp (2 * K / dyadic n0 j) := by
  have hdj : 0 < dyadic n0 j := dyadic_pos hn0 j
  calc
    ∏ t ∈ Finset.range (m + 1), CB (j + t)
        ≤ ∏ t ∈ Finset.range (m + 1),
            (1 + K / dyadic (dyadic n0 j) t) := by
          apply Finset.prod_le_prod₀
          · intro t _; exact hCB0 (j + t)
          · intro t _
            rw [← dyadic_add n0 j t]
            exact hCB (j + t)
    _ ≤ Real.exp (2 * K / dyadic n0 j) :=
          dyadic_product_bound_p2 hdj hK m

/-! ## Exact fibre arithmetic from report eq. (2.5) -/

lemma varpi_at_sixth :
    1 - (69 * (1 / 6 : ℝ)) / (64 * (1 - (9 / 2 : ℝ) * (1 / 6))) = 9 / 32 := by
  norm_num

lemma varpi_at_eighth :
    1 - (69 * (1 / 8 : ℝ)) / (64 * (1 - (9 / 2 : ℝ) * (1 / 8))) = 155 / 224 := by
  norm_num

lemma ceiling_lt_two_ninths : (64 / 357 : ℝ) < 2 / 9 := by norm_num

end YM.W31A
