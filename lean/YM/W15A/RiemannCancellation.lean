import YM.W15A.Basic

/-!
# report: finite-sum Riemann/Jacobian cancellation arithmetic

This file isolates the arithmetic core of Theorem A, Step 2 of
`research/M3_PROBE.md`:

* a smeared canonical field `∑_{x} a^4 f(a x) Φ_x` over `N` lattice sites has
  total support size at most `N * S0` (where `S0` is the fixed local support
  bound of one translate `Φ_x`);
* the double sum of pairwise covariances carries the two volume Jacobians
  `a^8 = a^4 * a^4`; the naive whole-field pair-count prefactor
  `|S|² = (N S0)²` times `a^8` equals `(a^4 N)² S0² ≤ (V S0)²` whenever the
  Riemann volume bound `a^4 N ≤ V` holds.

The second theorem proves the corresponding uniform bound for an arbitrary
finite double sum, with polynomial-exponential local profile
`(1 + s) exp(-m s)`.  No gauge dynamics, no lattice geometry, and no
`sorry`.
-/

open scoped BigOperators

namespace YM.W15A

/-! ## Jacobian versus support-size arithmetic -/

lemma jacobian_mul_card_sq (a N : ℝ) :
    a ^ 8 * N ^ 2 = (a ^ 4 * N) ^ 2 := by
  ring

lemma smeared_support_sq (N S0 : ℝ) :
    (N * S0) ^ 2 = N ^ 2 * S0 ^ 2 := by
  ring

/-- **Jacobian cancellation.**  If a smeared field is a sum of `N` translates
of a local observable of support `S0` and the lattice spacing `a` satisfies the
Riemann volume bound `a^4 N ≤ V`, then `a^8 |S|² ≤ (V S0)²` uniformly in the
lattice spacing and number of sites. -/
lemma jacobian_cancellation {a N S0 V : ℝ}
    (hN : 0 ≤ N) (_hS0 : 0 ≤ S0) (hvol : a ^ 4 * N ≤ V) :
    a ^ 8 * (N * S0) ^ 2 ≤ (V * S0) ^ 2 := by
  have ha4 : 0 ≤ a ^ 4 := by positivity
  have hV : 0 ≤ V := le_trans (mul_nonneg ha4 hN) hvol
  have hsq : (a ^ 4 * N) ^ 2 ≤ V ^ 2 :=
    pow_le_pow_left₀ (mul_nonneg ha4 hN) hvol 2
  calc
    a ^ 8 * (N * S0) ^ 2
        = (a ^ 4 * N) ^ 2 * S0 ^ 2 := by ring
    _ ≤ V ^ 2 * S0 ^ 2 := by
            exact mul_le_mul_of_nonneg_right hsq (sq_nonneg S0)
    _ = (V * S0) ^ 2 := by ring

/-- Whole-field pair-count prefactor: `(|S|)^2 = (N * S0)^2`; after the two
volume Jacobians `a^8`, this is bounded by `V^2 S0^2`. -/
lemma whole_field_prefactor_le {a N S0 V : ℝ}
    (hN : 0 ≤ N) (hS0 : 0 ≤ S0) (hvol : a ^ 4 * N ≤ V) :
    a ^ 8 * (N * S0) ^ 2 ≤ V ^ 2 * S0 ^ 2 := by
  have h := jacobian_cancellation hN hS0 hvol
  nlinarith [h]

/-! ## Finite double-sum bound (Riemann sum with cancellation) -/

/-- **Uniform finite double-sum bound.**  Let `ι` be the finite set of lattice
sites (`N = |ι|`), `f, g` the smeared-field test weights, `cov` the pairwise
covariance kernel, and `b` a nonnegative local profile bounded by `B`.
Assume `‖cov x y‖ ≤ C * b x y`, `‖f x‖ ≤ F`, `‖g y‖ ≤ G`, and the Riemann
volume bound `a^4 |ι| ≤ V`.  Then

  `‖a^8 ∑_x ∑_y f x conj(g y) cov x y‖ ≤ C V^2 F G B`,

uniformly in `a` and `|ι|`.  The `a^8` Jacobian cancels the `|ι|²` number of
pairs: `a^8 |ι|² = (a^4 |ι|)² ≤ V²`. -/
theorem canonical_double_sum_bound {ι : Type*} [Fintype ι]
    (f g : ι → ℂ) (cov : ι → ι → ℂ) (b : ι → ι → ℝ)
    {a C V F G B : ℝ}
    (ha : 0 < a) (hC : 0 ≤ C) (_hV : 0 ≤ V) (hF : 0 ≤ F) (hG : 0 ≤ G)
    (hB : 0 ≤ B)
    (hvol : a ^ 4 * (Fintype.card ι : ℝ) ≤ V)
    (hf : ∀ x, ‖f x‖ ≤ F) (hg : ∀ x, ‖g x‖ ≤ G)
    (_hb0 : ∀ x y, 0 ≤ b x y) (hb : ∀ x y, b x y ≤ B)
    (hcov : ∀ x y, ‖cov x y‖ ≤ C * b x y) :
    ‖a ^ 8 * ∑ x, ∑ y, f x * star (g y) * cov x y‖ ≤
      C * V ^ 2 * F * G * B := by
  have ha8_nonneg : (0 : ℝ) ≤ a ^ 8 := by positivity
  let N : ℝ := (Fintype.card ι : ℝ)
  have hN_nonneg : (0 : ℝ) ≤ N := by positivity
  have hK_nonneg : (0 : ℝ) ≤ F * G * (C * B) := by
    exact mul_nonneg (mul_nonneg hF hG) (mul_nonneg hC hB)
  have hinner : ∀ x : ι,
      ‖∑ y : ι, f x * star (g y) * cov x y‖ ≤ N * (F * G * (C * B)) := by
    intro x
    calc
      ‖∑ y : ι, f x * star (g y) * cov x y‖
          ≤ ∑ y : ι, ‖f x * star (g y) * cov x y‖ := norm_sum_le _ _
      _ ≤ ∑ _y : ι, (F * G * (C * B)) := by
            apply Finset.sum_le_sum
            intro y _hy
            have h1 : ‖f x * star (g y) * cov x y‖ =
                ‖f x‖ * ‖g y‖ * ‖cov x y‖ := by
              rw [norm_mul, norm_mul, norm_star]
            rw [h1]
            have hfg : ‖f x‖ * ‖g y‖ ≤ F * G :=
              mul_le_mul (hf x) (hg y) (norm_nonneg _) hF
            have hcb : C * b x y ≤ C * B :=
              mul_le_mul_of_nonneg_left (hb x y) hC
            have hcovB : ‖cov x y‖ ≤ C * B := le_trans (hcov x y) hcb
            exact mul_le_mul hfg hcovB (norm_nonneg _) (mul_nonneg hF hG)
      _ = N * (F * G * (C * B)) := by
            rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have hnorm_a8 : ‖(a : ℂ) ^ 8‖ = a ^ 8 := by
    rw [norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ha]
  have hsum1 :
      ‖∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖ ≤
        N * (N * (F * G * (C * B))) := by
    calc
      ‖∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖
          ≤ ∑ x : ι, ‖∑ y : ι, f x * star (g y) * cov x y‖ := norm_sum_le _ _
      _ ≤ ∑ _x : ι, (N * (F * G * (C * B))) :=
            Finset.sum_le_sum (fun x _hx => hinner x)
      _ = N * (N * (F * G * (C * B))) := by
            rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have hfactor :
      ‖a ^ 8 * ∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖ =
        a ^ 8 * ‖∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖ := by
    rw [norm_mul, hnorm_a8]
  calc
    ‖a ^ 8 * ∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖
        = a ^ 8 * ‖∑ x : ι, ∑ y : ι, f x * star (g y) * cov x y‖ := hfactor
    _ ≤ a ^ 8 * (N * (N * (F * G * (C * B)))) :=
          mul_le_mul_of_nonneg_left hsum1 ha8_nonneg
    _ = (a ^ 4 * N) ^ 2 * (F * G * (C * B)) := by ring
    _ ≤ V ^ 2 * (F * G * (C * B)) := by
          apply mul_le_mul_of_nonneg_right _ hK_nonneg
          exact pow_le_pow_left₀ (mul_nonneg (by positivity) hN_nonneg) hvol 2
    _ = C * V ^ 2 * F * G * B := by ring

/-- Version with the explicit local polynomial-exponential covariance profile
`(1 + s) exp(-m s)` of Theorem 64 (Step 1 of Theorem A). -/
theorem canonical_double_sum_bound_profile {ι : Type*} [Fintype ι]
    (f g : ι → ℂ) (cov : ι → ι → ℂ) (s : ι → ι → ℝ)
    {a C V F G m : ℝ}
    (ha : 0 < a) (hm : 0 < m) (hC : 0 ≤ C) (hV : 0 ≤ V)
    (hF : 0 ≤ F) (hG : 0 ≤ G)
    (hvol : a ^ 4 * (Fintype.card ι : ℝ) ≤ V)
    (hf : ∀ x, ‖f x‖ ≤ F) (hg : ∀ x, ‖g x‖ ≤ G)
    (hs : ∀ x y, 0 ≤ s x y)
    (hcov : ∀ x y, ‖cov x y‖ ≤
      C * ((1 + s x y) * Real.exp (-m * s x y))) :
    ‖a ^ 8 * ∑ x, ∑ y, f x * star (g y) * cov x y‖ ≤
      C * V ^ 2 * F * G * (1 + 1 / m) := by
  have hB : (0 : ℝ) ≤ 1 + 1 / m := by positivity
  exact canonical_double_sum_bound f g cov (fun x y => (1 + s x y) * Real.exp (-m * s x y))
    ha hC hV hF hG hB hvol hf hg
    (fun x y => poly_exp_nonneg (hs x y))
    (fun x y => poly_exp_le hm (hs x y))
    hcov

end YM.W15A
