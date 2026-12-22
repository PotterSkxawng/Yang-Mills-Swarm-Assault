import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W7A.Ascent

/-!
# report: Continuum tuning and the lattice gap/trace estimates (Theorem 14(i),(ii))

This file connects the abstract PSTS core of `YM.W7A` to a *continuum tuning*
`(p, N) ↦ Zsys p N` of PSTS satisfying `(B°)` along the tuning with constant
`t0 > 0` (`BPrimeAlong`), or `(M°)` along the tuning (`YM.W7A.MPrimeAlong`,
which implies `(B°)` along the tuning by Lemma 35).

Main results:
* `cube_gap_of_BPrime` / `cube_gap_of_MPrime`: for a PSTS satisfying `(B°)`
  resp. `(M°)` at `T0`, every cube `n³` with `n ≥ 2 T0` has all non-leading
  normalized eigenvalues `r j ≤ exp(-log(63/32) / T0)`.
* `cube_gap_physical`: if also `T0 ≤ N t0`, then
  `r j ≤ exp(-Δ / N)` with `Δ = gapRate t0 = t0⁻¹ log(63/32)`
  (Theorem 14(ii), physical lattice spacing `a_N = 1/N`).
* `cube_trace_physical`: for every `L` with `2 t0 ≤ L`,
  `D_{cube (N L)}(N L) ≤ exp(-Δ L / 2) / 4096` (Theorem 14(i)).
* `Tuning`: structure packaging a sequence of PSTS with `(B°)` along the
  tuning (`Tuning.ofMPrime` covers `(M°)`), and
  `Tuning.eventually_gap_and_trace`: the uniform eventual form of
  Theorem 14(i),(ii) along a tuning.

No axioms, no `sorry`.
-/

namespace YM.W9A

open Filter Topology
open YM.W7A
open YM.W7A.PSTS

/-- `(B°)` holds along a family `Zsys p N` of PSTS with constant `t0 > 0`. -/
def BPrimeAlong (Zsys : ℕ → ℕ → PSTS) (t0 : ℝ) : Prop :=
  ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → ∃ T0 : ℕ,
    3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * t0 ∧ (Zsys p N).BPrimAt T0

/-- `(M°)` along the tuning implies `(B°)` along the tuning (Lemma 35). -/
theorem MPrimeAlong_implies_BPrimeAlong {Zsys : ℕ → ℕ → PSTS} {t0 : ℝ}
    (h : MPrimeAlong Zsys t0) : BPrimeAlong Zsys t0 := by
  filter_upwards [h] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨N0, ?_⟩
  intro N hN
  obtain ⟨T0, hT0, hT0le, hM⟩ := hN0 N hN
  exact ⟨T0, hT0, hT0le, PSTS.MPrime_implies_BPrime (Zsys p N) hT0 hM⟩

/-- For a PSTS satisfying `(B°)` at `T0 ≥ 3`, every cube `n³` with `n ≥ 2 T0`
has all non-leading normalized eigenvalues at most `exp(-log(63/32)/T0)`. -/
theorem cube_gap_of_BPrime (Z : PSTS) {T0 n : ℕ} (hT0 : 3 ≤ T0)
    (hB : Z.BPrimAt T0) (hn : 2 * T0 ≤ n) :
    ∀ j : ℕ, j ≠ 0 → (Z.spec (cube n)).r j ≤ Real.exp (-gapLog / (T0 : ℝ)) := by
  obtain ⟨i, hi_lo, hi_hi⟩ :=
    exists_dyadic_interval (2 * T0) n (by omega) hn
  have hlo : ∀ j : Fin 3, 2 * (2 ^ i * T0) ≤ cube n j := by
    intro j
    have h2 : 2 ^ i * (2 * T0) = 2 * (2 ^ i * T0) := by ring
    rw [h2] at hi_lo
    simpa [cube] using hi_lo
  have hhi : ∀ j : Fin 3, cube n j ≤ 4 * (2 ^ i * T0) := by
    intro j
    have h4 : 2 ^ (i + 1) * (2 * T0) = 4 * (2 ^ i * T0) := by
      rw [pow_succ]; ring
    have h := le_of_lt hi_hi
    rw [h4] at h
    simpa [cube] using h
  exact (ascent_gap Z hT0 hB hlo hhi).2.2

/-- `(M°)` version of `cube_gap_of_BPrime`. -/
theorem cube_gap_of_MPrime (Z : PSTS) {T0 n : ℕ} (hT0 : 3 ≤ T0)
    (hM : Z.MPrimAt T0) (hn : 2 * T0 ≤ n) :
    ∀ j : ℕ, j ≠ 0 → (Z.spec (cube n)).r j ≤ Real.exp (-gapLog / (T0 : ℝ)) :=
  cube_gap_of_BPrime Z hT0 (PSTS.MPrime_implies_BPrime Z hT0 hM) hn

/-- Physical lattice-gap conversion from `(B°)`: if `(B°)` holds at
`T0 ≤ N t0`, then every non-leading normalized eigenvalue of the cube transfer
matrix of any side `n ≥ 2 T0` is at most `exp(-Δ/N)`,
`Δ = gapRate t0 = t0⁻¹ log(63/32)`. -/
theorem cube_gap_physical_of_BPrime (Z : PSTS) {T0 n N : ℕ} {t0 : ℝ} (hT0 : 3 ≤ T0)
    (hB : Z.BPrimAt T0) (ht0 : 0 < t0) (hN : 0 < N)
    (hT0le : (T0 : ℝ) ≤ (N : ℝ) * t0) (hn : 2 * T0 ≤ n) :
    ∀ j : ℕ, j ≠ 0 →
      (Z.spec (cube n)).r j ≤ Real.exp (-(gapRate t0) / (N : ℝ)) := by
  intro j hj
  refine le_trans (cube_gap_of_BPrime Z hT0 hB hn j hj) ?_
  apply Real.exp_le_exp.mpr
  have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hNt0pos : (0 : ℝ) < (N : ℝ) * t0 := mul_pos hNpos ht0
  have hinv : 1 / ((N : ℝ) * t0) ≤ 1 / (T0 : ℝ) :=
    one_div_le_one_div_of_le hT0pos hT0le
  have hlog : gapLog * (1 / ((N : ℝ) * t0)) ≤ gapLog * (1 / (T0 : ℝ)) :=
    mul_le_mul_of_nonneg_left hinv (le_of_lt gapLog_pos)
  have hgap : gapLog / ((N : ℝ) * t0) = gapRate t0 / (N : ℝ) := by
    unfold gapRate
    field_simp [ht0.ne', hNpos.ne']
  have hgap2 : gapLog / (T0 : ℝ) = gapLog * (1 / (T0 : ℝ)) := by ring
  have hgap3 : gapLog / ((N : ℝ) * t0) = gapLog * (1 / ((N : ℝ) * t0)) := by ring
  rw [hgap] at hgap3
  have hge : gapRate t0 / (N : ℝ) ≤ gapLog / (T0 : ℝ) := by
    rw [hgap3, hgap2]
    exact hlog
  have hneg : -gapLog / (T0 : ℝ) ≤ -gapRate t0 / (N : ℝ) := by
    have := neg_le_neg_iff.mpr hge
    simpa [neg_div] using this
  exact hneg

/-- `(M°)` version of `cube_gap_physical_of_BPrime`. -/
theorem cube_gap_physical (Z : PSTS) {T0 n N : ℕ} {t0 : ℝ} (hT0 : 3 ≤ T0)
    (hM : Z.MPrimAt T0) (ht0 : 0 < t0) (hN : 0 < N)
    (hT0le : (T0 : ℝ) ≤ (N : ℝ) * t0) (hn : 2 * T0 ≤ n) :
    ∀ j : ℕ, j ≠ 0 →
      (Z.spec (cube n)).r j ≤ Real.exp (-(gapRate t0) / (N : ℝ)) :=
  cube_gap_physical_of_BPrime Z hT0 (PSTS.MPrime_implies_BPrime Z hT0 hM)
    ht0 hN hT0le hn

/-- Physical thermal-trace bound (Theorem 14(i)) from `(B°)`: if `(B°)` holds
at `T0 ≤ N t0`, `0 < N`, and `2 t0 ≤ L`, then for the cube of side `N L`,
`D_{cube (N L)}(N L) ≤ exp(-Δ L / 2) / 4096`. -/
theorem cube_trace_physical_of_BPrime (Z : PSTS) {T0 N L : ℕ} {t0 : ℝ}
    (hT0 : 3 ≤ T0) (hB : Z.BPrimAt T0) (ht0 : 0 < t0) (hN : 0 < N)
    (hT0le : (T0 : ℝ) ≤ (N : ℝ) * t0) (hL : 2 * t0 ≤ (L : ℝ)) :
    D Z (cube (N * L)) (N * L) ≤
      Real.exp (-(gapRate t0) * (L : ℝ) / 2) / 4096 := by
  have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hLpos : (0 : ℝ) < (L : ℝ) := by
    have : 0 < 2 * t0 := by linarith
    linarith
  -- `2 T0 ≤ N L`
  have hNLreal : (2 * T0 : ℕ) ≤ N * L := by
    have h1 : ((2 * T0 : ℕ) : ℝ) ≤ (N * L : ℕ) := by
      push_cast
      have h2 : 2 * (T0 : ℝ) ≤ 2 * ((N : ℝ) * t0) := by linarith
      have h3 : 2 * ((N : ℝ) * t0) = (N : ℝ) * (2 * t0) := by ring
      have h4 : (N : ℝ) * (2 * t0) ≤ (N : ℝ) * (L : ℝ) :=
        mul_le_mul_of_nonneg_left hL (le_of_lt hNpos)
      linarith
    exact_mod_cast h1
  have htrace := ascent_trace_bound Z hT0 hB hNLreal
  -- exponent comparison `u^{(N L)/(2 T0)} ≤ u^{L/(2 t0)}`
  have hnT : ((N * L : ℕ) : ℝ) / (2 * (T0 : ℝ)) ≥ (L : ℝ) / (2 * t0) := by
    have := hT0le
    have h2T0pos : (0 : ℝ) < 2 * (T0 : ℝ) := by linarith
    have h2t0pos : (0 : ℝ) < 2 * t0 := by linarith
    push_cast
    rw [ge_iff_le, div_le_div_iff₀ h2t0pos h2T0pos]
    -- `L * (2 T0) ≤ (N L) * (2 t0)`
    have hT0le' : (T0 : ℝ) ≤ (N : ℝ) * t0 := hT0le
    have : (L : ℝ) * (2 * (T0 : ℝ)) ≤ (L : ℝ) * (2 * ((N : ℝ) * t0)) :=
      mul_le_mul_of_nonneg_left (by linarith) (le_of_lt hLpos)
    nlinarith
  have hpow_le : u ^ (((N * L : ℕ) : ℝ) / (2 * (T0 : ℝ))) ≤
      u ^ ((L : ℝ) / (2 * t0)) := by
    exact Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one) hnT
  have hexp_eq : u ^ ((L : ℝ) / (2 * t0)) =
      Real.exp (-(gapRate t0) * (L : ℝ) / 2) := by
    have hlogu : Real.log u = -gapLog := by
      unfold u gapLog
      rw [show (32 : ℝ) / 63 = (63 / 32)⁻¹ by norm_num, Real.log_inv]
    rw [Real.rpow_def_of_pos u_pos, hlogu]
    congr 1
    unfold gapRate
    field_simp [ht0.ne']

  calc D Z (cube (N * L)) (N * L)
      ≤ u ^ (((N * L : ℕ) : ℝ) / (2 * (T0 : ℝ))) / 4096 := htrace
    _ ≤ u ^ ((L : ℝ) / (2 * t0)) / 4096 :=
        div_le_div_of_nonneg_right hpow_le (by norm_num)
    _ = Real.exp (-(gapRate t0) * (L : ℝ) / 2) / 4096 := by rw [hexp_eq]

/-- `(M°)` version of `cube_trace_physical_of_BPrime`. -/
theorem cube_trace_physical (Z : PSTS) {T0 N L : ℕ} {t0 : ℝ}
    (hT0 : 3 ≤ T0) (hM : Z.MPrimAt T0) (ht0 : 0 < t0) (hN : 0 < N)
    (hT0le : (T0 : ℝ) ≤ (N : ℝ) * t0) (hL : 2 * t0 ≤ (L : ℝ)) :
    D Z (cube (N * L)) (N * L) ≤
      Real.exp (-(gapRate t0) * (L : ℝ) / 2) / 4096 :=
  cube_trace_physical_of_BPrime Z hT0 (PSTS.MPrime_implies_BPrime Z hT0 hM)
    ht0 hN hT0le hL

/-- **Theorem 14(i),(ii) along a tuning**, directly from `(B°)` along the
tuning. -/
theorem eventually_gap_and_trace_of_BPrimeAlong (Zsys : ℕ → ℕ → PSTS) {t0 : ℝ}
    (ht0 : 0 < t0) (hB : BPrimeAlong Zsys t0) :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → 0 < N →
      ∃ T0 : ℕ, 3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * t0 ∧
        (∀ n : ℕ, 2 * T0 ≤ n → ∀ j : ℕ, j ≠ 0 →
          ((Zsys p N).spec (cube n)).r j ≤
            Real.exp (-(gapRate t0) / (N : ℝ))) ∧
        (∀ L : ℕ, 2 * t0 ≤ (L : ℝ) →
          D (Zsys p N) (cube (N * L)) (N * L) ≤
            Real.exp (-(gapRate t0) * (L : ℝ) / 2) / 4096) := by
  filter_upwards [hB] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨max N0 1, ?_⟩
  intro N hN hNpos
  obtain ⟨T0, hT0, hT0le, hB0⟩ := hN0 N (le_trans (le_max_left _ _) hN)
  refine ⟨T0, hT0, hT0le, ?_, ?_⟩
  · intro n hn j hj
    exact cube_gap_physical_of_BPrime (Zsys p N) hT0 hB0 ht0 hNpos hT0le hn j hj
  · intro L hL
    exact cube_trace_physical_of_BPrime (Zsys p N) hT0 hB0 ht0 hNpos hT0le hL

/-- A continuum tuning of PSTS: a sequence `Zsys p N` (indexed by the
volume/UV parameter `p` and the mesh number `N`, with lattice spacing `a_N =
1/N`) satisfying `(B°)` along the tuning with constant `t0 > 0`.  This covers
both `(M°)` along the tuning (via `Tuning.ofMPrime`, using Lemma 35) and
`(B°)` along the tuning directly. -/
structure Tuning where
  Zsys : ℕ → ℕ → PSTS
  t0 : ℝ
  ht0 : 0 < t0
  hB : BPrimeAlong Zsys t0

namespace Tuning

/-- A tuning satisfying `(M°)` along the tuning gives a `Tuning` (it satisfies
`(B°)` along the tuning by Lemma 35). -/
def ofMPrime (Zsys : ℕ → ℕ → PSTS) (t0 : ℝ) (ht0 : 0 < t0)
    (hM : MPrimeAlong Zsys t0) : Tuning where
  Zsys := Zsys
  t0 := t0
  ht0 := ht0
  hB := MPrimeAlong_implies_BPrimeAlong hM

/-- The physical gap rate `Δ = t0⁻¹ log(63/32)`. -/
noncomputable def gap (T : Tuning) : ℝ := gapRate T.t0

lemma gap_pos (T : Tuning) : 0 < T.gap := gapRate_pos T.ht0

lemma gap_gt_677 (T : Tuning) : (677 : ℝ) / 1000 / T.t0 < T.gap := by
  unfold gap gapRate
  have h := gapLog_gt_677_1000
  have hpos : (0 : ℝ) < T.t0 := T.ht0
  rw [div_lt_div_iff_of_pos_right hpos]
  exact h

/-- **Theorem 14(i),(ii) along a tuning (uniform eventual form).** For all
sufficiently large `p` there is `N0(p)` such that for all `N ≥ N0(p)` there is
`T0` with `3 ≤ T0 ≤ N t0`, and:
* every non-leading normalized eigenvalue of every cube `n³` with `n ≥ 2 T0`
  is at most `exp(-Δ/N)`;
* for every `L` with `2 t0 ≤ L`, the cube `(N L)³` satisfies
  `D(N L) ≤ exp(-Δ L/2) / 4096`. -/
theorem eventually_gap_and_trace (T : Tuning) :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → 0 < N →
      ∃ T0 : ℕ, 3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * T.t0 ∧
        (∀ n : ℕ, 2 * T0 ≤ n → ∀ j : ℕ, j ≠ 0 →
          ((T.Zsys p N).spec (cube n)).r j ≤ Real.exp (-(T.gap) / (N : ℝ))) ∧
        (∀ L : ℕ, 2 * T.t0 ≤ (L : ℝ) →
          D (T.Zsys p N) (cube (N * L)) (N * L) ≤
            Real.exp (-(T.gap) * (L : ℝ) / 2) / 4096) := by
  have h := eventually_gap_and_trace_of_BPrimeAlong T.Zsys T.ht0 T.hB
  simpa [gap] using h

end Tuning

end YM.W9A
