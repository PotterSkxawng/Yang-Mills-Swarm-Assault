import Mathlib
import YM.W2A.Spectral

/-!
# report: From integer-time lattice decay to dyadic semigroup bounds

The lattice Theorem 14(ii) (through Lemma 12 with `s1 = 0`) gives, in the
continuum limit, the diagonal centered two-point bound at **integer** physical
times:
`⟨w, e^{-nH} w⟩ ≤ e^{-Δ n} ‖w‖²` for all `n : ℕ`.

`YM.W2A.SpectralLimitData`, however, asks for the bound at all **dyadic**
multiples of `a0`. This file supplies the missing purely semigroup-theoretic
bridge, with no spectral theorem:

* `evolve_re_inner_self_eq_sq`: `⟨w, U t w⟩ = ‖U (t/2) w‖² ≥ 0`.
* `evolve_midpoint_sq_le`: `⟨w, U ((s+t)/2) w⟩² ≤ ⟨w, U s w⟩ ⟨w, U t w⟩`
  (midpoint log-convexity of the diagonal form).
* `dyadic_bound_of_nat_bound`: integer-time bound with rate `Δ` implies the
  same bound at all dyadic times `t = m / 2^k` (with `a0 = 1`).

No axioms, no `sorry`.
-/

namespace YM.W9A

open scoped InnerProductSpace NNReal
open YM.W2A

/-- Dyadic nonnegative rationals `m / 2^k` as `ℝ≥0`. -/
noncomputable def dyad (m k : ℕ) : ℝ≥0 :=
  ⟨(m : ℝ) / (2 : ℝ) ^ k, by positivity⟩

@[simp] lemma dyad_coe (m k : ℕ) : ((dyad m k : ℝ≥0) : ℝ) = (m : ℝ) / (2 : ℝ) ^ k := rfl

lemma dyad_even (q k : ℕ) : dyad (2 * q) (k + 1) = dyad q k := by
  apply NNReal.coe_injective
  simp only [dyad_coe]
  push_cast
  rw [pow_succ]
  have h2 : (2 : ℝ) ^ k ≠ 0 := by positivity
  field_simp [h2]

lemma dyad_odd (q k : ℕ) : dyad (2 * q + 1) (k + 1) = (dyad q k + dyad (q + 1) k) / 2 := by
  apply NNReal.coe_injective
  simp only [NNReal.coe_div, NNReal.coe_add, dyad_coe]
  push_cast
  rw [pow_succ]
  have h2 : (2 : ℝ) ^ k ≠ 0 := by positivity
  field_simp [h2]
  ring

/-- Every `DyadicMultiple 1 t` with `t : ℝ≥0` is `dyad m k` for some `m k : ℕ`. -/
lemma exists_dyad_of_dyadicMultiple {t : ℝ≥0} (ht : DyadicMultiple 1 (t : ℝ)) :
    ∃ m k : ℕ, t = dyad m k := by
  obtain ⟨m, k, hmk⟩ := ht
  have ht_nonneg : 0 ≤ (t : ℝ) := t.property
  have hm_nonneg : 0 ≤ m := by
    by_contra hneg
    have hm_neg : (m : ℝ) < 0 := by
      have hlt : m < 0 := lt_of_not_ge hneg
      exact_mod_cast hlt
    have hden : (0 : ℝ) < (2 : ℝ) ^ k := by positivity
    have hmk' : (t : ℝ) = (m : ℝ) / (2 : ℝ) ^ k := by
      rw [hmk]
      ring
    have : (t : ℝ) < 0 := by
      rw [hmk']
      exact div_neg_of_neg_of_pos hm_neg hden
    linarith
  refine ⟨m.toNat, k, ?_⟩
  apply NNReal.coe_injective
  rw [dyad_coe]
  have hmcast : ((m.toNat : ℕ) : ℝ) = (m : ℝ) := by
    have h1 : ((m.toNat : ℕ) : ℤ) = m := Int.toNat_of_nonneg hm_nonneg
    exact_mod_cast congrArg (fun z : ℤ => (z : ℝ)) h1
  rw [hmcast, hmk]
  ring

/-- The diagonal form is a squared norm: `⟨w, U t w⟩ = ‖U (t/2) w‖² ≥ 0`. -/
lemma evolve_re_inner_self_eq_sq {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (t : ℝ≥0) :
    Complex.re ⟪w, S.evolve t w⟫_ℂ = ‖S.evolve (t / 2) w‖ ^ 2 := by
  have hsplit : t / 2 + t / 2 = t := by
    apply NNReal.coe_injective
    push_cast
    ring
  have hinner : ⟪w, S.evolve t w⟫_ℂ =
      ⟪S.evolve (t / 2) w, S.evolve (t / 2) w⟫_ℂ := by
    conv_lhs => rw [← hsplit]
    rw [S.evolve_add]
    change ⟪w, S.evolve (t / 2) (S.evolve (t / 2) w)⟫_ℂ =
      ⟪S.evolve (t / 2) w, S.evolve (t / 2) w⟫_ℂ
    have hadj : ContinuousLinearMap.adjoint (S.evolve (t / 2)) = S.evolve (t / 2) :=
      (S.selfAdjoint (t / 2)).adjoint_eq
    have h := ContinuousLinearMap.adjoint_inner_left (S.evolve (t / 2))
      (S.evolve (t / 2) w) w
    rw [hadj] at h
    exact h.symm
  rw [hinner]
  simpa using (inner_self_eq_norm_sq (𝕜 := ℂ) (x := S.evolve (t / 2) w))

lemma evolve_re_inner_self_nonneg {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (t : ℝ≥0) :
    0 ≤ Complex.re ⟪w, S.evolve t w⟫_ℂ := by
  rw [evolve_re_inner_self_eq_sq S w t]
  exact sq_nonneg _

/-- Midpoint log-convexity of `t ↦ ⟨w, U t w⟩`:
`⟨w, U ((s+t)/2) w⟩² ≤ ⟨w, U s w⟩ ⟨w, U t w⟩`. -/
lemma evolve_midpoint_sq_le {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) (s t : ℝ≥0) :
    (Complex.re ⟪w, S.evolve ((s + t) / 2) w⟫_ℂ) ^ 2 ≤
      Complex.re ⟪w, S.evolve s w⟫_ℂ * Complex.re ⟪w, S.evolve t w⟫_ℂ := by
  have hsplit : (s + t) / 2 = s / 2 + t / 2 := by
    apply NNReal.coe_injective
    push_cast
    ring
  have hinner : ⟪w, S.evolve ((s + t) / 2) w⟫_ℂ =
      ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ := by
    rw [hsplit, S.evolve_add]
    change ⟪w, S.evolve (s / 2) (S.evolve (t / 2) w)⟫_ℂ =
      ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ
    have hadj : ContinuousLinearMap.adjoint (S.evolve (s / 2)) = S.evolve (s / 2) :=
      (S.selfAdjoint (s / 2)).adjoint_eq
    have h := ContinuousLinearMap.adjoint_inner_left (S.evolve (s / 2))
      (S.evolve (t / 2) w) w
    rw [hadj] at h
    exact h.symm
  rw [hinner]
  have hnonneg : 0 ≤ Complex.re ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ := by
    have := evolve_re_inner_self_nonneg S w ((s + t) / 2)
    rwa [hinner] at this
  have hre_le : Complex.re ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ ≤
      ‖⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ‖ := Complex.re_le_norm _
  have hcs : ‖⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ‖ ≤
      ‖S.evolve (s / 2) w‖ * ‖S.evolve (t / 2) w‖ := norm_inner_le_norm _ _
  have hsq1 : (Complex.re ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ) ^ 2 ≤
      ‖⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ‖ ^ 2 :=
    pow_le_pow_left₀ hnonneg hre_le 2
  have hsq2 : ‖⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ‖ ^ 2 ≤
      (‖S.evolve (s / 2) w‖ * ‖S.evolve (t / 2) w‖) ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) hcs 2
  have hs := evolve_re_inner_self_eq_sq S w s
  have ht := evolve_re_inner_self_eq_sq S w t
  calc (Complex.re ⟪S.evolve (s / 2) w, S.evolve (t / 2) w⟫_ℂ) ^ 2
      ≤ (‖S.evolve (s / 2) w‖ * ‖S.evolve (t / 2) w‖) ^ 2 := le_trans hsq1 hsq2
    _ = ‖S.evolve (s / 2) w‖ ^ 2 * ‖S.evolve (t / 2) w‖ ^ 2 := by ring
    _ = Complex.re ⟪w, S.evolve s w⟫_ℂ * Complex.re ⟪w, S.evolve t w⟫_ℂ := by
        rw [hs, ht]

/-- Integer-time exponential bound with constant 1 propagates to all dyadic
times `m/2^k` (with `a0 = 1`), via midpoint log-convexity. -/
lemma evolve_dyadic_nat_bound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) {Δ : ℝ}
    (hNat : ∀ n : ℕ,
      Complex.re ⟪w, S.evolve (n : ℝ≥0) w⟫_ℂ ≤
        Real.exp (-Δ * (n : ℝ)) * ‖w‖ ^ 2) :
    ∀ (k m : ℕ),
      Complex.re ⟪w, S.evolve (dyad m k) w⟫_ℂ ≤
        Real.exp (-Δ * (dyad m k : ℝ)) * ‖w‖ ^ 2 := by
  intro k
  induction k with
  | zero =>
      intro m
      have hcoe : dyad m 0 = (m : ℝ≥0) := by
        apply NNReal.coe_injective
        simp only [dyad_coe, NNReal.coe_natCast]
        norm_num
      rw [hcoe]
      simpa only [NNReal.coe_natCast] using hNat m
  | succ k ih =>
      intro m
      rcases Nat.even_or_odd m with ⟨q, hq⟩ | ⟨q, hq⟩
      · have hm : m = 2 * q := by omega
        rw [hm, dyad_even]
        exact ih q
      · have hm : m = 2 * q + 1 := by omega
        rw [hm]
        let s : ℝ≥0 := dyad q k
        let t : ℝ≥0 := dyad (q + 1) k
        let mid : ℝ≥0 := (s + t) / 2
        have hmid : (dyad (2 * q + 1) (k + 1) : ℝ≥0) = mid := dyad_odd q k
        rw [hmid]
        have hmid_sq := evolve_midpoint_sq_le S w s t
        have hs_le := ih q
        have ht_le := ih (q + 1)
        have hprod_le : Complex.re ⟪w, S.evolve s w⟫_ℂ *
            Complex.re ⟪w, S.evolve t w⟫_ℂ ≤
            (Real.exp (-Δ * (s : ℝ)) * ‖w‖ ^ 2) *
              (Real.exp (-Δ * (t : ℝ)) * ‖w‖ ^ 2) := by
          apply mul_le_mul hs_le ht_le
          · exact evolve_re_inner_self_nonneg S w t
          · exact mul_nonneg (le_of_lt (Real.exp_pos _)) (sq_nonneg _)
        have hrhs_nonneg : 0 ≤ Real.exp (-Δ * (mid : ℝ)) * ‖w‖ ^ 2 :=
          mul_nonneg (le_of_lt (Real.exp_pos _)) (sq_nonneg _)
        have hst : ((s : ℝ) + (t : ℝ)) = 2 * (mid : ℝ) := by
          dsimp [mid]
          ring
        have hexp_sq : (Real.exp (-Δ * (s : ℝ)) * ‖w‖ ^ 2) *
            (Real.exp (-Δ * (t : ℝ)) * ‖w‖ ^ 2) =
            (Real.exp (-Δ * (mid : ℝ)) * ‖w‖ ^ 2) ^ 2 := by
          have harg : -Δ * (s : ℝ) + -Δ * (t : ℝ) = 2 * (-Δ * (mid : ℝ)) := by
            calc -Δ * (s : ℝ) + -Δ * (t : ℝ) = -(Δ * ((s : ℝ) + (t : ℝ))) := by ring
              _ = -(Δ * (2 * (mid : ℝ))) := by rw [hst]
              _ = 2 * (-Δ * (mid : ℝ)) := by ring
          calc (Real.exp (-Δ * (s : ℝ)) * ‖w‖ ^ 2) *
                (Real.exp (-Δ * (t : ℝ)) * ‖w‖ ^ 2)
              = Real.exp (-Δ * (s : ℝ) + -Δ * (t : ℝ)) * (‖w‖ ^ 2) ^ 2 := by
                rw [Real.exp_add]; ring
            _ = Real.exp (2 * (-Δ * (mid : ℝ))) * (‖w‖ ^ 2) ^ 2 := by rw [harg]
            _ = (Real.exp (-Δ * (mid : ℝ)) * ‖w‖ ^ 2) ^ 2 := by
                rw [show 2 * (-Δ * (mid : ℝ)) = -Δ * (mid : ℝ) + -Δ * (mid : ℝ) by ring,
                  Real.exp_add]
                ring
        have hsq : (Complex.re ⟪w, S.evolve mid w⟫_ℂ) ^ 2 ≤
            (Real.exp (-Δ * (mid : ℝ)) * ‖w‖ ^ 2) ^ 2 := by
          calc (Complex.re ⟪w, S.evolve mid w⟫_ℂ) ^ 2
              ≤ Complex.re ⟪w, S.evolve s w⟫_ℂ *
                  Complex.re ⟪w, S.evolve t w⟫_ℂ := hmid_sq
            _ ≤ (Real.exp (-Δ * (s : ℝ)) * ‖w‖ ^ 2) *
                  (Real.exp (-Δ * (t : ℝ)) * ‖w‖ ^ 2) := hprod_le
            _ = (Real.exp (-Δ * (mid : ℝ)) * ‖w‖ ^ 2) ^ 2 := hexp_sq
        exact le_of_pow_le_pow_left₀ (by norm_num : (2 : ℕ) ≠ 0) hrhs_nonneg hsq

/-- **Bridge lemma**: integer-time diagonal decay at rate `Δ` implies the
dyadic-time bound required by `YM.W2A.SpectralLimitData` (with `a0 = 1`). -/
theorem dyadic_bound_of_nat_bound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (w : H) {Δ : ℝ}
    (hNat : ∀ n : ℕ,
      Complex.re ⟪w, S.evolve (n : ℝ≥0) w⟫_ℂ ≤
        Real.exp (-Δ * (n : ℝ)) * ‖w‖ ^ 2) :
    ∀ t : ℝ≥0, DyadicMultiple 1 (t : ℝ) →
      Complex.re ⟪w, S.evolve t w⟫_ℂ ≤
        Real.exp (-Δ * (t : ℝ)) * ‖w‖ ^ 2 := by
  intro t ht
  obtain ⟨m, k, rfl⟩ := exists_dyad_of_dyadicMultiple ht
  exact evolve_dyadic_nat_bound S w hNat k m

end YM.W9A
