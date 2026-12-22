import Mathlib
import YM.W2A.Spectral
import YM.W9A.Bridge

/-!
# report: Absorbing polynomial/constant prefactors in the semigroup two-point bound

`YM.W2A.SpectralLimitData` asks for the centered diagonal quadratic-form bound
with constant `1`:
`Re ⟪w, U t w⟫ ≤ exp(-m t) ‖w‖²` at dyadic times.

Theorem A of `research/M3_PROBE.md` (Steps 2-4) only delivers a bound with a
polynomial-exponential prefactor:
`|C_k^{f,f}(t)| ≤ C (1 + t) exp(-m_* t)`
(and, at the finite-torus level, a uniform constant depending on `f`).
Passing to the diagonal limit gives
`Re ⟪w, U t w⟫ ≤ C_f (1 + t) exp(-m_* t)`
without the factor `‖w‖²`.

This file proves that such a bound still implies the exact constant-`1`
dyadic bound with the **same** rate `m_*`, using only midpoint log-convexity
of `t ↦ Re ⟪w, U t w⟫` (`YM.W9A.evolve_midpoint_sq_le`) and a large-time
doubling/root argument.  No spectral theorem and no `sorry`.

Main results:
* `dyadic_bound_of_const_mul`: a constant prefactor `C` can be removed at the
  same rate by doubling (`2^j t`) and taking `2^j`-th roots.
* `one_add_le_div_mul_exp`: polynomial absorption `1 + t ≤ (1/η + 1) e^{η t}`.
* `dyadic_bound_of_poly`: `C (1+t) e^{-m t} ‖w‖²` at dyadic times implies
  `e^{-m t} ‖w‖²` at all dyadic times (same rate `m`, no loss).
* `PolySpectralLimitData` / `spectral_gap_of_poly_bound`: the W2A spectral-gap
  conclusion from the polynomial-prefactor version of the bound.
-/

open scoped InnerProductSpace NNReal
open Filter Topology

namespace YM.W12T

open YM.W2A

/-- Multiplying a dyadic multiple of `a0` by `2^j` keeps it a dyadic multiple. -/
lemma dyadicMultiple_mul_two_pow {a0 : ℝ} {t : ℝ≥0}
    (ht : DyadicMultiple a0 (t : ℝ)) (j : ℕ) :
    DyadicMultiple a0 ((((2 ^ j : ℕ) : ℝ≥0) * t : ℝ≥0) : ℝ) := by
  obtain ⟨m, k, hmk⟩ := ht
  refine ⟨m * (2 ^ j : ℤ), k, ?_⟩
  rw [NNReal.coe_mul, NNReal.coe_natCast]
  have hmk' : (t : ℝ) = (m : ℝ) * a0 / (2 : ℝ) ^ k := hmk
  rw [hmk']
  push_cast
  ring

/-- The diagonal form is nonnegative (already in W9A, repeated as a local
interface lemma). -/
lemma diag_nonneg {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (t : ℝ≥0) :
    0 ≤ Complex.re ⟪w, S.evolve t w⟫_ℂ :=
  YM.W9A.evolve_re_inner_self_nonneg S w t

/-- Midpoint log-convexity (W9A bridge lemma). -/
lemma diag_midpoint_sq_le {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (s t : ℝ≥0) :
    (Complex.re ⟪w, S.evolve ((s + t) / 2) w⟫_ℂ) ^ 2 ≤
      Complex.re ⟪w, S.evolve s w⟫_ℂ * Complex.re ⟪w, S.evolve t w⟫_ℂ :=
  YM.W9A.evolve_midpoint_sq_le S w s t

/-- Doubling power bound:
`g(t)^(2^j) ≤ g(0)^(2^j - 1) * g(2^j t)` for `j ≥ 1`. -/
lemma diag_pow_two_pow_le {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (t : ℝ≥0) :
    ∀ j : ℕ, 1 ≤ j →
      (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ j) ≤
        (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ j - 1) *
          Complex.re ⟪w, S.evolve (((2 ^ j : ℕ) : ℝ≥0) * t) w⟫_ℂ := by
  intro j hj
  induction j with
  | zero => omega
  | succ j ih =>
      cases j with
      | zero =>
          -- j = 1: midpoint of 0 and 2 t
          have hmid := diag_midpoint_sq_le S w 0 (((2 ^ 1 : ℕ) : ℝ≥0) * t)
          have hhalf : (0 + (((2 ^ 1 : ℕ) : ℝ≥0) * t)) / 2 = t := by
            apply NNReal.coe_injective
            push_cast
            ring
          rw [hhalf] at hmid
          simpa using hmid
      | succ j =>
          -- j + 2: square the previous bound and use midpoint of 0 and 2^(j+2) t
          have hjpos : 1 ≤ j + 1 := Nat.succ_le_succ (Nat.zero_le _)
          have hprev := ih hjpos
          have hnonneg_l : 0 ≤ (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1)) :=
            pow_nonneg (diag_nonneg S w t) _
          have hsq := pow_le_pow_left₀ hnonneg_l hprev 2
          let N : ℕ := 2 ^ (j + 1)
          let s2 : ℝ≥0 := (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t)
          have hmid := diag_midpoint_sq_le S w 0 s2
          have hmid_arg : (0 + s2) / 2 = ((N : ℝ≥0) * t) := by
            dsimp [s2, N]
            apply NNReal.coe_injective
            push_cast
            rw [pow_succ, pow_succ]
            ring
          rw [hmid_arg] at hmid
          have hmid' : (Complex.re ⟪w, S.evolve (((2 ^ (j + 1) : ℕ) : ℝ≥0) * t) w⟫_ℂ) ^ 2 ≤
              Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ := by
            simpa [N, s2] using hmid
          have hstep := mul_le_mul_of_nonneg_left hmid'
            (sq_nonneg (Complex.re ⟪w, S.evolve 0 w⟫_ℂ ^ (2 ^ (j + 1) - 1)))
          have hcomb : ((Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1))) ^ 2 ≤
              ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1)) ^ 2 *
                (Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                  Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ) := by
            calc ((Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1))) ^ 2
                ≤ ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1) *
                    Complex.re ⟪w, S.evolve (((2 ^ (j + 1) : ℕ) : ℝ≥0) * t) w⟫_ℂ) ^ 2 := hsq
              _ = ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1)) ^ 2 *
                    (Complex.re ⟪w, S.evolve (((2 ^ (j + 1) : ℕ) : ℝ≥0) * t) w⟫_ℂ) ^ 2 := by
                    rw [mul_pow]
              _ ≤ ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1)) ^ 2 *
                    (Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                      Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ) := hstep
          have hexp : 2 * (2 ^ (j + 1) - 1) + 1 = 2 ^ (j + 2) - 1 := by
            rw [pow_succ, pow_succ]
            have h1 : 1 ≤ 2 ^ (j + 1) := Nat.one_le_two_pow
            omega
          have hleft : ((Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1))) ^ 2 =
              (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 2)) := by
            have h2 : 2 ^ (j + 2) = 2 ^ (j + 1) + 2 ^ (j + 1) := by
              rw [show j + 2 = (j + 1) + 1 by omega, pow_succ]
              ring
            calc ((Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1))) ^ 2
                = (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1)) *
                    (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1)) := by ring
              _ = (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 1) + 2 ^ (j + 1)) := by
                    rw [← pow_add]
              _ = (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ (j + 2)) := by rw [h2]
          have hright : ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1)) ^ 2 *
                (Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                  Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ) =
              (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 2) - 1) *
                Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ := by
            calc ((Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 1) - 1)) ^ 2 *
                  (Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                    Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ)
                = (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ ((2 ^ (j + 1) - 1) * 2) *
                  (Complex.re ⟪w, S.evolve 0 w⟫_ℂ *
                    Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ) := by
                    rw [pow_mul]
              _ = (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ ((2 ^ (j + 1) - 1) * 2 + 1) *
                    Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ := by
                    rw [pow_succ]
                    ring
              _ = (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ (j + 2) - 1) *
                    Complex.re ⟪w, S.evolve (((2 ^ (j + 2) : ℕ) : ℝ≥0) * t) w⟫_ℂ := by
                    have hexp' : (2 ^ (j + 1) - 1) * 2 + 1 = 2 ^ (j + 2) - 1 := by
                      rw [mul_comm]
                      exact hexp
                    rw [hexp']
          rw [hleft, hright] at hcomb
          exact hcomb

/-- **Constant-prefactor removal.**  If the diagonal quadratic form satisfies
`g(t) ≤ C e^{-m t} ‖w‖²` at all dyadic times, with `C ≥ 0`, then the same
bound holds with constant `1` (same rate `m`). -/
theorem dyadic_bound_of_const_mul {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (S : PosContractionSemigroup H) (w : H) {a0 m C : ℝ} (_hC : 0 ≤ C)
    (hbound : ∀ t : ℝ≥0, DyadicMultiple a0 (t : ℝ) →
      Complex.re ⟪w, S.evolve t w⟫_ℂ ≤ C * Real.exp (-m * (t : ℝ)) * ‖w‖ ^ 2)
    (t : ℝ≥0) (ht : DyadicMultiple a0 (t : ℝ)) :
    Complex.re ⟪w, S.evolve t w⟫_ℂ ≤ Real.exp (-m * (t : ℝ)) * ‖w‖ ^ 2 := by
  by_cases hw : ‖w‖ = 0
  · have hw0 : w = 0 := norm_eq_zero.mp hw
    simp [hw0]
  · have hpos : 0 < ‖w‖ := lt_of_le_of_ne (norm_nonneg w) (Ne.symm hw)
    have hg0norm : 0 < ‖w‖ ^ 2 := by positivity
    have hg0 : Complex.re ⟪w, S.evolve 0 w⟫_ℂ = ‖w‖ ^ 2 := by
      rw [S.evolve_zero]
      change Complex.re ⟪w, w⟫_ℂ = ‖w‖ ^ 2
      simpa using (inner_self_eq_norm_sq (𝕜 := ℂ) (x := w))
    let g0 : ℝ := ‖w‖ ^ 2
    let a : ℝ := Real.exp (-m * (t : ℝ)) * g0
    have hapos : 0 < a := by positivity
    by_contra hnot
    have hlt : a < Complex.re ⟪w, S.evolve t w⟫_ℂ := by
      simpa [a, g0] using not_le.mp hnot
    have hr : 1 < Complex.re ⟪w, S.evolve t w⟫_ℂ / a := by
      rw [one_lt_div hapos]
      exact hlt
    have hratio0 : Complex.re ⟪w, S.evolve t w⟫_ℂ / a ≤ C := by
      rw [div_le_iff₀ hapos]
      calc Complex.re ⟪w, S.evolve t w⟫_ℂ
          ≤ C * Real.exp (-m * (t : ℝ)) * ‖w‖ ^ 2 := hbound t ht
        _ = C * a := by simp [a, g0]; ring
    -- For every j ≥ 1, `(g(t)/a)^(2^j) ≤ C`.
    have hratio : ∀ j : ℕ, 1 ≤ j →
        (Complex.re ⟪w, S.evolve t w⟫_ℂ / a) ^ (2 ^ j) ≤ C := by
      intro j hj
      have hp := diag_pow_two_pow_le S w t j hj
      have harg : DyadicMultiple a0 (((((2 ^ j : ℕ) : ℝ≥0) * t : ℝ≥0)) : ℝ) :=
        dyadicMultiple_mul_two_pow ht j
      have hb := hbound (((2 ^ j : ℕ) : ℝ≥0) * t) harg
      have hpow : (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ j) ≤
          C * a ^ (2 ^ j) := by
        calc (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ j)
            ≤ (Complex.re ⟪w, S.evolve 0 w⟫_ℂ) ^ (2 ^ j - 1) *
                Complex.re ⟪w, S.evolve (((2 ^ j : ℕ) : ℝ≥0) * t) w⟫_ℂ := hp
          _ ≤ g0 ^ (2 ^ j - 1) *
                (C * Real.exp (-m * ((((2 ^ j : ℕ) : ℝ≥0) * t : ℝ≥0) : ℝ)) * g0) := by
                rw [hg0]
                apply mul_le_mul_of_nonneg_left ?_
                  (pow_nonneg (by positivity : (0 : ℝ) ≤ g0) _)
                simpa [g0] using hb
          _ = C * (Real.exp (-m * (t : ℝ)) * g0) ^ (2 ^ j) := by
                have hcoe : ((((2 ^ j : ℕ) : ℝ≥0) * t : ℝ≥0) : ℝ) =
                    (2 ^ j : ℝ) * (t : ℝ) := by
                  push_cast
                  ring
                have hexp : Real.exp (-m * ((((2 ^ j : ℕ) : ℝ≥0) * t : ℝ≥0) : ℝ)) =
                    (Real.exp (-m * (t : ℝ))) ^ (2 ^ j) := by
                  rw [hcoe]
                  rw [show -m * ((2 ^ j : ℝ) * (t : ℝ)) =
                    ((2 ^ (j : ℕ) : ℕ) : ℝ) * (-m * (t : ℝ)) by push_cast; ring]
                  rw [Real.exp_natCast_mul]
                rw [hexp]
                have hpowg : g0 ^ (2 ^ j - 1) * g0 = g0 ^ (2 ^ j) := by
                  rw [← pow_succ]
                  congr 1
                  have h1 : 1 ≤ 2 ^ j := Nat.one_le_two_pow
                  omega
                calc g0 ^ (2 ^ j - 1) * (C * (Real.exp (-m * (t : ℝ))) ^ (2 ^ j) * g0)
                    = C * ((Real.exp (-m * (t : ℝ))) ^ (2 ^ j) * (g0 ^ (2 ^ j - 1) * g0)) := by ring
                  _ = C * ((Real.exp (-m * (t : ℝ))) ^ (2 ^ j) * g0 ^ (2 ^ j)) := by rw [hpowg]
                  _ = C * (Real.exp (-m * (t : ℝ)) * g0) ^ (2 ^ j) := by rw [mul_pow]
      have hdiv : (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ j) / a ^ (2 ^ j) ≤ C := by
        rw [div_le_iff₀ (pow_pos hapos _)]
        exact hpow
      have hrule : (Complex.re ⟪w, S.evolve t w⟫_ℂ) ^ (2 ^ j) / a ^ (2 ^ j) =
          (Complex.re ⟪w, S.evolve t w⟫_ℂ / a) ^ (2 ^ j) := by
        rw [div_pow]
      rwa [← hrule]
    -- Let r = g(t)/a > 1; then r^(2^j) → ∞, contradicting the uniform bound C.
    let r : ℝ := Complex.re ⟪w, S.evolve t w⟫_ℂ / a
    have htend1 : Tendsto (fun n : ℕ => r ^ n) atTop atTop :=
      tendsto_pow_atTop_atTop_of_one_lt hr
    have htend2 : Tendsto (fun j : ℕ => 2 ^ j) atTop atTop :=
      tendsto_pow_atTop_atTop_of_one_lt one_lt_two
    have htend : Tendsto (fun j : ℕ => r ^ (2 ^ j)) atTop atTop :=
      htend1.comp htend2
    have hev : ∀ᶠ j : ℕ in atTop, C < r ^ (2 ^ j) :=
      htend.eventually_gt_atTop C
    obtain ⟨j, hj⟩ := hev.exists
    have hj1 : 1 ≤ j := by
      by_contra h0
      have hj0 : j = 0 := by omega
      subst hj0
      exact not_lt.mpr hratio0 (by simpa [r] using hj)
    exact not_lt.mpr (hratio j hj1) hj

/-- Elementary polynomial absorption: for `η > 0` and `s ≥ 0`,
`1 + s ≤ (1/η + 1) exp(η s)`. -/
lemma one_add_le_div_mul_exp {η : ℝ} (hη : 0 < η) {s : ℝ} (hs : 0 ≤ s) :
    1 + s ≤ (1 / η + 1) * Real.exp (η * s) := by
  have hconst : (0 : ℝ) ≤ 1 / η + 1 := by positivity
  rcases le_total η 1 with hle | hge
  · have hinv : (1 : ℝ) ≤ 1 / η := by
      rw [le_div_iff₀ hη]
      simpa using hle
    have h1 : 1 + s ≤ (1 / η) * (1 + η * s) := by
      have : (1 / η) * (1 + η * s) = 1 / η + s := by field_simp [hη.ne']
      rw [this]
      nlinarith
    have h2 : (1 / η) * (1 + η * s) ≤ (1 / η) * Real.exp (η * s) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      have h := Real.add_one_le_exp (η * s)
      linarith
    have h3 : (1 / η) * Real.exp (η * s) ≤ (1 / η + 1) * Real.exp (η * s) := by
      apply mul_le_mul_of_nonneg_right _ (le_of_lt (Real.exp_pos _))
      linarith
    exact le_trans h1 (le_trans h2 h3)
  · -- η ≥ 1
    have h1 : 1 + s ≤ Real.exp s := by
      have h := Real.add_one_le_exp s
      linarith
    have h2 : Real.exp s ≤ Real.exp (η * s) := by
      apply Real.exp_le_exp.mpr
      nlinarith
    have h3 : Real.exp (η * s) ≤ (1 / η + 1) * Real.exp (η * s) := by
      have hexp : 0 < Real.exp (η * s) := Real.exp_pos _
      have : (1 : ℝ) ≤ 1 / η + 1 := by
        have : 0 ≤ 1 / η := by positivity
        linarith
      nlinarith
    exact le_trans h1 (le_trans h2 h3)

/-- **Polynomial-prefactor absorption.**  If at dyadic times
`Re ⟪w, U t w⟫ ≤ C (1 + t) e^{-m t} ‖w‖²` with `m > 0`, `C ≥ 0`, then the
constant-`1` bound `Re ⟪w, U t w⟫ ≤ e^{-m t} ‖w‖²` holds at all dyadic
times, with the *same* rate `m` (no loss). -/
theorem dyadic_bound_of_poly {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (S : PosContractionSemigroup H) (w : H) {a0 m C : ℝ} (hm : 0 < m) (hC : 0 ≤ C)
    (hbound : ∀ t : ℝ≥0, DyadicMultiple a0 (t : ℝ) →
      Complex.re ⟪w, S.evolve t w⟫_ℂ ≤
        C * (1 + (t : ℝ)) * Real.exp (-m * (t : ℝ)) * ‖w‖ ^ 2)
    (t : ℝ≥0) (ht : DyadicMultiple a0 (t : ℝ)) :
    Complex.re ⟪w, S.evolve t w⟫_ℂ ≤ Real.exp (-m * (t : ℝ)) * ‖w‖ ^ 2 := by
  let g : ℝ≥0 → ℝ := fun s => Complex.re ⟪w, S.evolve s w⟫_ℂ
  let g0 : ℝ := ‖w‖ ^ 2
  have hg0_nonneg : 0 ≤ g0 := by positivity
  -- For every η ∈ (0, m), we get the constant-1 bound at rate m - η.
  have hstep : ∀ η : ℝ, 0 < η → η < m →
      g t ≤ Real.exp (-(m - η) * (t : ℝ)) * g0 := by
    intro η hη hηm
    have hCη : 0 ≤ C * (1 / η + 1) := by positivity
    have hb : ∀ s : ℝ≥0, DyadicMultiple a0 (s : ℝ) →
        g s ≤ (C * (1 / η + 1)) * Real.exp (-(m - η) * (s : ℝ)) * ‖w‖ ^ 2 := by
      intro s hs
      have hpoly := one_add_le_div_mul_exp hη s.property
      have hmain := hbound s hs
      have hC_nonneg : 0 ≤ C := hC
      have hsq : 0 ≤ ‖w‖ ^ 2 := by positivity
      calc g s ≤ C * (1 + (s : ℝ)) * Real.exp (-m * (s : ℝ)) * ‖w‖ ^ 2 := hmain
        _ ≤ C * ((1 / η + 1) * Real.exp (η * (s : ℝ))) *
              Real.exp (-m * (s : ℝ)) * ‖w‖ ^ 2 := by
            have h1 : C * (1 + (s : ℝ)) ≤ C * ((1 / η + 1) * Real.exp (η * (s : ℝ))) :=
              mul_le_mul_of_nonneg_left hpoly hC_nonneg
            have h2 := mul_le_mul_of_nonneg_right h1 (le_of_lt (Real.exp_pos (-m * (s : ℝ))))
            exact mul_le_mul_of_nonneg_right h2 hsq
        _ = (C * (1 / η + 1)) * Real.exp (-(m - η) * (s : ℝ)) * ‖w‖ ^ 2 := by
            have hexp : Real.exp (η * (s : ℝ)) * Real.exp (-m * (s : ℝ)) =
                Real.exp (-(m - η) * (s : ℝ)) := by
              rw [← Real.exp_add]
              congr 1
              ring
            calc C * ((1 / η + 1) * Real.exp (η * (s : ℝ))) *
                  Real.exp (-m * (s : ℝ)) * ‖w‖ ^ 2
                = (C * (1 / η + 1)) *
                    (Real.exp (η * (s : ℝ)) * Real.exp (-m * (s : ℝ))) * ‖w‖ ^ 2 := by ring
              _ = (C * (1 / η + 1)) * Real.exp (-(m - η) * (s : ℝ)) * ‖w‖ ^ 2 := by
                    rw [hexp]
    simpa [g, g0] using dyadic_bound_of_const_mul S w hCη hb t ht
  -- Take η_n = m / (n + 2) → 0 and pass to the limit in the exponential.
  have hηpos : ∀ n : ℕ, 0 < m / ((n : ℝ) + 2) := by
    intro n
    positivity
  have hηlt : ∀ n : ℕ, m / ((n : ℝ) + 2) < m := by
    intro n
    have hden : (1 : ℝ) < (n : ℝ) + 2 := by
      have : (0 : ℝ) ≤ (n : ℝ) := by positivity
      linarith
    exact div_lt_self hm hden
  have hbound_n : ∀ n : ℕ,
      g t ≤ Real.exp (-(m - m / ((n : ℝ) + 2)) * (t : ℝ)) * g0 := by
    intro n
    exact hstep (m / ((n : ℝ) + 2)) (hηpos n) (hηlt n)
  have hlim_arg : Tendsto (fun n : ℕ => -(m - m / ((n : ℝ) + 2)) * (t : ℝ))
      atTop (𝓝 (-m * (t : ℝ))) := by
    have hzero : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) := by
      have hbase : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_one_div_add_atTop_nhds_zero_nat
      have hcomp : Tendsto (fun n : ℕ => (1 : ℝ) / (((n + 1 : ℕ) : ℝ) + 1)) atTop (𝓝 0) :=
        hbase.comp (tendsto_add_atTop_nat 1)
      have hcomp' : (fun n : ℕ => (1 : ℝ) / (((n + 1 : ℕ) : ℝ) + 1)) =
          (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 2)) := by
        funext n
        congr 1
        push_cast
        ring
      rw [← hcomp']
      exact hcomp
    have hmul : Tendsto (fun n : ℕ => m * ((1 : ℝ) / ((n : ℝ) + 2))) atTop (𝓝 0) := by
      simpa using Tendsto.const_mul m hzero
    have hinner : Tendsto (fun n : ℕ => m - m * ((1 : ℝ) / ((n : ℝ) + 2)))
        atTop (𝓝 (m - 0)) := Tendsto.const_sub m hmul
    have harg : Tendsto (fun n : ℕ => -(m - m * ((1 : ℝ) / ((n : ℝ) + 2))) * (t : ℝ))
        atTop (𝓝 (-(m - 0) * (t : ℝ))) :=
      (hinner.neg).mul_const (t : ℝ)
    have heq : (fun n : ℕ => -(m - m / ((n : ℝ) + 2)) * (t : ℝ)) =
        (fun n : ℕ => -(m - m * ((1 : ℝ) / ((n : ℝ) + 2))) * (t : ℝ)) := by
      funext n
      rw [div_eq_mul_one_div]
    rw [heq]
    simpa using harg
  have hlim : Tendsto (fun n : ℕ =>
        Real.exp (-(m - m / ((n : ℝ) + 2)) * (t : ℝ)) * g0)
      atTop (𝓝 (Real.exp (-m * (t : ℝ)) * g0)) :=
    (Real.continuous_exp.tendsto _).comp hlim_arg |>.mul_const g0
  exact ge_of_tendsto hlim (Eventually.of_forall hbound_n)

/-- Polynomial-prefactor version of `YM.W2A.SpectralLimitData`: the same
Def.-44 limit data, but with a `(1+t)` prefactor and a test-dependent constant
`C f ≥ 0` instead of the normalized constant `1`. -/
structure PolySpectralLimitData where
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  a0 : ℝ
  ha0 : 0 < a0
  m : ℝ
  hm : 0 < m
  C : Test → ℝ
  hC : ∀ f : Test, 0 ≤ C f
  bound : ∀ (f : Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    Complex.re ⟪centered Ω (ψ f), semigroup.evolve t (centered Ω (ψ f))⟫_ℂ ≤
      C f * (1 + (t : ℝ)) * Real.exp (-m * (t : ℝ)) *
        ‖centered Ω (ψ f)‖ ^ 2

namespace PolySpectralLimitData

variable (P : PolySpectralLimitData)

local instance : NormedAddCommGroup P.H := P.normedAddCommGroup
local instance : InnerProductSpace ℂ P.H := P.innerProductSpace
local instance : CompleteSpace P.H := P.completeSpace
local instance : AddCommGroup P.Test := P.addCommGroupTest
local instance : Module ℂ P.Test := P.moduleTest

/-- The polynomial bound at dyadic times implies the normalized spectral-gap
bound at the same rate. -/
def toSpectralLimitData : SpectralLimitData where
  H := P.H
  normedAddCommGroup := P.normedAddCommGroup
  innerProductSpace := P.innerProductSpace
  completeSpace := P.completeSpace
  semigroup := P.semigroup
  Ω := P.Ω
  Ω_norm := P.Ω_norm
  Ω_fixed := P.Ω_fixed
  Test := P.Test
  addCommGroupTest := P.addCommGroupTest
  moduleTest := P.moduleTest
  ψ := P.ψ
  ψ_dense := P.ψ_dense
  a0 := P.a0
  ha0 := P.ha0
  m := P.m
  hm := P.hm
  bound := by
    intro f t ht
    exact dyadic_bound_of_poly P.semigroup (centered P.Ω (P.ψ f)) P.hm (P.hC f)
      (P.bound f) t ht

/-- Unpacked form of `spectral_gap_of_poly_bound` directly in terms of the
fields of `P`. -/
theorem spectral_gap_of_poly_bound_unpacked :
    0 < P.m ∧
    (∀ v : P.H, v ∈ (Submodule.span ℂ {P.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖P.semigroup.evolve τ v‖ ≤ Real.exp (-P.m * (τ : ℝ)) * ‖v‖) ∧
    (∀ v : P.H, (∀ τ : ℝ≥0, P.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {P.Ω}) := by
  have h : HasSpectralGapAndSimpleZero P.toSpectralLimitData P.m :=
    spectral_gap_of_dyadic_bound P.toSpectralLimitData
  unfold HasSpectralGapAndSimpleZero at h
  dsimp only [toSpectralLimitData] at h
  exact h

end PolySpectralLimitData

/-- **Spectral gap from a polynomial-prefactor two-point bound** (Theorem A,
Step 4): any `PolySpectralLimitData` at rate `m > 0` gives
`HasSpectralGapAndSimpleZero` at the same rate `m`. -/
theorem spectral_gap_of_poly_bound (P : PolySpectralLimitData) :
    HasSpectralGapAndSimpleZero P.toSpectralLimitData P.m :=
  spectral_gap_of_dyadic_bound P.toSpectralLimitData

end YM.W12T
