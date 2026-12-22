import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W7A.Exchange
import YM.W7A.Ascent
import YM.W9A.Tuning
import YM.W23B.Phi

/-!
# W23B.AlongTuning - Theorem 13(a) and the along-tuning `(B°) ⇒ D` bound

This file formalizes:

* `Xc_le_u_pow_of_BPrime`: v4 Theorem 13(a) at arbitrary time,
  `Xc Z T₁ ≤ u^{T₁/(2T₀)} / 64` for `T₁ ≥ T₀ ≥ 3` and `(B°)` at `T₀`.
  (This is the same statement as `YM.W20B.AscentGeneral.Xc_le_u_pow_of_BPrime`,
  reproduced here from the `YM.W7A` ascent package so that `YM.W23B` depends
  only on the existing W7A/W9A/W20B oleans.)
* `smithDefect_lt_of_BPrimeAlong`: if a PSTS family satisfies `(B°)` along a
  tuning with parameter `t₀ > 0` (`YM.W9A.BPrimeAlong`) and `t₁` is any integer
  with `20 t₀ ≤ t₁`, then for all sufficiently large `p` and all sufficiently
  large `N`,
  `D(2 N t₁) < 2/137`.
  Equivalently, in Smith's fixed-physical-side notation with `ℓ₀ = 2 t₁`,
  `D(N ℓ₀) < 2/137` for all large `N`.

No axioms, no `sorry`.
-/

namespace YM.W23B

open Filter Topology
open YM.W7A
open YM.W7A.PSTS
open YM.W20B

/-- **v4 Theorem 13(a), arbitrary time**: if `(B°)` holds at `T₀ ≥ 3`, then
for every `T₁ ≥ T₀`,
`Xc Z T₁ ≤ u ^ (T₁ / (2 T₀)) / 64`. -/
theorem Xc_le_u_pow_of_BPrime (Z : PSTS) {T0 T1 : ℕ} (hT0 : 3 ≤ T0)
    (hB : Z.BPrimAt T0) (hT1 : T0 ≤ T1) :
    Xc Z T1 ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 := by
  obtain ⟨j, hj_lo, hj_hi⟩ := exists_dyadic_interval T0 T1 (by omega) hT1
  let Ti : ℕ := 2 ^ j * T0
  have hTi3 : 3 ≤ Ti := by
    have h1 : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    calc 3 ≤ T0 := hT0
      _ = 1 * T0 := (one_mul T0).symm
      _ ≤ 2 ^ j * T0 := Nat.mul_le_mul_right T0 h1
  have hTi2 : 2 ≤ Ti := by omega
  have hTi_le_T1 : Ti ≤ T1 := hj_lo
  let t : Spatial := cube (2 * T1)
  have hEq : 2 ^ (j + 1) * T0 = 2 * Ti := by
    dsimp [Ti]
    rw [pow_succ]
    ring
  have hT1_lt : T1 < 2 * Ti := by
    rw [← hEq]
    exact hj_hi
  have hlo : ∀ k : Fin 3, 2 * Ti ≤ t k := by
    intro k
    unfold t cube
    omega
  have hhi : ∀ k : Fin 3, t k ≤ 4 * Ti := by
    intro k
    unfold t cube
    omega
  have hDti : D Z t Ti ≤ ascentV j :=
    D_le_ascentV_of_sides Z hT0 hB (i := j) (t := t) hlo hhi
  have hDt1 : D Z t T1 ≤ D Z t Ti :=
    D_antitone_time Z t (M := Ti) (N := T1) hTi2 hTi_le_T1
  have hDleV : D Z t T1 ≤ ascentV j := le_trans hDt1 hDti
  have hXleD : Xc Z T1 ≤ D Z t T1 := by
    unfold Xc X
    have hZSpos : 0 < ZS Z t T1 := ZS_pos Z t (by omega)
    have hlog := Real.log_le_sub_one_of_pos hZSpos
    unfold D
    linarith
  have hVleenv : ascentV j ≤ env j := ascentV_le_env j
  have henvle : env j ≤ u ^ (2 ^ j) / 64 := by
    unfold env
    have hpow_nonneg : 0 ≤ u ^ (2 ^ j) := pow_nonneg u_nonneg _
    have hmul : thetaInv * u ^ (2 ^ j) ≤ u ^ (2 ^ j) := by
      have h := mul_le_mul_of_nonneg_right thetaInv_le_one hpow_nonneg
      simpa using h
    have hdiv : thetaInv * u ^ (2 ^ j) / 64 ≤ u ^ (2 ^ j) / 64 :=
      div_le_div_of_nonneg_right hmul (by norm_num)
    simpa using hdiv
  have hpow_le : u ^ (2 ^ j) ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) := by
    rw [← Real.rpow_natCast u (2 ^ j)]
    apply Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one)
    have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
    have hhiR : (T1 : ℝ) < ((2 ^ (j + 1) * T0 : ℕ) : ℝ) := by exact_mod_cast hj_hi
    have hcard : ((2 ^ (j + 1) * T0 : ℕ) : ℝ) =
        2 * ((2 ^ j : ℕ) : ℝ) * (T0 : ℝ) := by
      have hnat : 2 ^ (j + 1) * T0 = 2 * (2 ^ j * T0) := by
        rw [pow_succ]
        ring
      rw [hnat]
      push_cast
      ring
    rw [hcard] at hhiR
    have hden : (0 : ℝ) < 2 * (T0 : ℝ) := by positivity
    rw [div_le_iff₀ hden]
    nlinarith [hhiR]
  calc Xc Z T1 ≤ D Z t T1 := hXleD
    _ ≤ ascentV j := hDleV
    _ ≤ env j := hVleenv
    _ ≤ u ^ (2 ^ j) / 64 := henvle
    _ ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 :=
        div_le_div_of_nonneg_right hpow_le (by norm_num)

/-- Exact numerical constant: `8 (32/63)^10 < 2/137`. -/
lemma eight_mul_u_pow_ten_lt : (8 : ℝ) * u ^ (10 : ℕ) < 2 / 137 := by
  unfold u
  norm_num

/-- **Along-tuning `(B°) ⇒ Smith-shaped D bound`.** If a PSTS family satisfies
`(B°)` along a tuning with `t₀ > 0`, then for any integer `t₁` with
`20 t₀ ≤ t₁`, all sufficiently large `p` and `N ≥ N₀(p)` satisfy
`D(2 N t₁) < 2/137`. -/
theorem smithDefect_lt_of_BPrimeAlong (Zsys : ℕ → ℕ → PSTS) {t0 : ℝ}
    (ht0 : 0 < t0) (hB : YM.W9A.BPrimeAlong Zsys t0) {t1 : ℕ}
    (ht1 : 20 * t0 ≤ (t1 : ℝ)) :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (Zsys p N) (2 * (N * t1)) < 2 / 137 := by
  filter_upwards [hB] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨max N0 1, fun N hN => ?_⟩
  have hNge : N0 ≤ N := le_trans (le_max_left _ _) hN
  have hN1 : 1 ≤ N := le_trans (le_max_right _ _) hN
  have hNpos : 0 < N := by omega
  obtain ⟨T0, hT03, hT0le, hT0B⟩ := hN0 N hNge
  have ht1_pos : 0 < (t1 : ℝ) := by
    have h20 : (0 : ℝ) < 20 * t0 := by positivity
    linarith
  have ht0_le_t1 : t0 ≤ (t1 : ℝ) := by nlinarith
  have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
  have hT0posR : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
  have hT0leSN : T0 ≤ N * t1 := by
    have hreal : (T0 : ℝ) ≤ (N : ℝ) * (t1 : ℝ) := by
      calc (T0 : ℝ) ≤ (N : ℝ) * t0 := hT0le
        _ ≤ (N : ℝ) * (t1 : ℝ) :=
          mul_le_mul_of_nonneg_left ht0_le_t1 (Nat.cast_nonneg N)
    have hcast : ((N * t1 : ℕ) : ℝ) = (N : ℝ) * (t1 : ℝ) := by
      push_cast
      ring
    rw [← hcast] at hreal
    exact_mod_cast hreal
  let S : ℕ := N * t1
  have hSN3 : 3 ≤ S := le_trans hT03 (by simpa [S] using hT0leSN)
  have hSposR : (0 : ℝ) < (S : ℝ) := by
    have hS0 : 0 < S := by omega
    exact_mod_cast hS0
  have hXle : Xc (Zsys p N) S ≤ u ^ ((S : ℝ) / (2 * (T0 : ℝ))) / 64 := by
    dsimp [S]
    exact Xc_le_u_pow_of_BPrime (Zsys p N) hT03 hT0B hT0leSN
  have hExp10 : (10 : ℝ) ≤ (S : ℝ) / (2 * (T0 : ℝ)) := by
    have hScast : (S : ℝ) = (N : ℝ) * (t1 : ℝ) := by
      dsimp [S]
      push_cast
      ring
    have hstep : (S : ℝ) / (2 * ((N : ℝ) * t0)) ≤
        (S : ℝ) / (2 * (T0 : ℝ)) := by
      apply div_le_div_of_nonneg_left (le_of_lt hSposR)
        (by positivity : (0 : ℝ) < 2 * (T0 : ℝ))
      have hT0leR : (T0 : ℝ) ≤ (N : ℝ) * t0 := hT0le
      linarith
    have heq : (S : ℝ) / (2 * ((N : ℝ) * t0)) = (t1 : ℝ) / (2 * t0) := by
      rw [hScast]
      field_simp [ne_of_gt hNposR, ne_of_gt ht0]
    have ht1ge : (10 : ℝ) ≤ (t1 : ℝ) / (2 * t0) := by
      rw [le_div_iff₀ (by positivity : (0 : ℝ) < 2 * t0)]
      linarith
    linarith
  have hpow_le : u ^ ((S : ℝ) / (2 * (T0 : ℝ))) ≤ u ^ (10 : ℕ) := by
    have h := Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one) hExp10
    have h' : u ^ (10 : ℝ) = u ^ (10 : ℕ) := by simp
    rwa [h'] at h
  have hXsmall : Xc (Zsys p N) S ≤ u ^ (10 : ℕ) / 64 :=
    le_trans hXle (div_le_div_of_nonneg_right hpow_le (by norm_num))
  have hD_le : smithDefect (Zsys p N) (2 * S) ≤ 512 * Xc (Zsys p N) S :=
    smithDefect_le_512_mul_Xc (Zsys p N) hSN3
  have hDle8 : smithDefect (Zsys p N) (2 * S) ≤ 8 * u ^ (10 : ℕ) := by
    calc smithDefect (Zsys p N) (2 * S)
        ≤ 512 * Xc (Zsys p N) S := hD_le
      _ ≤ 512 * (u ^ (10 : ℕ) / 64) :=
          mul_le_mul_of_nonneg_left hXsmall (by norm_num)
      _ = 8 * u ^ (10 : ℕ) := by ring
  have hlt : smithDefect (Zsys p N) (2 * S) < 2 / 137 :=
    lt_of_le_of_lt hDle8 eight_mul_u_pow_ten_lt
  simpa [S] using hlt

/-- Fixed-physical-side form: with `ℓ₀ = 2 t₁`, the Smith defect at lattice
side `N ℓ₀` is `< 2/137` for all large `N`. -/
theorem smithDefect_lt_of_BPrimeAlong_fixedSide (Zsys : ℕ → ℕ → PSTS)
    {t0 : ℝ} (ht0 : 0 < t0) (hB : YM.W9A.BPrimeAlong Zsys t0) {t1 : ℕ}
    (ht1 : 20 * t0 ≤ (t1 : ℝ)) :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (Zsys p N) (N * (2 * t1)) < 2 / 137 := by
  filter_upwards [smithDefect_lt_of_BPrimeAlong Zsys ht0 hB ht1] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨N0, fun N hN => ?_⟩
  have h := hN0 N hN
  rwa [show 2 * (N * t1) = N * (2 * t1) by ring] at h

/-- There is always an integer `t₁ ≥ 20 t₀`. -/
lemma exists_t1_ge_twenty_mul {t0 : ℝ} (_ht0 : 0 < t0) :
    ∃ t1 : ℕ, 20 * t0 ≤ (t1 : ℝ) := by
  obtain ⟨n, hn⟩ := exists_nat_gt (20 * t0)
  exact ⟨n, le_of_lt hn⟩

/-- Existential fixed-side along-tuning statement: under `(B°)` along a tuning
there is a fixed physical side `ℓ₀ = 2 t₁` at which `D(N ℓ₀) < 2/137` for all
sufficiently large `p` and `N`. -/
theorem exists_fixedSide_smithDefect_lt_of_BPrimeAlong
    (Zsys : ℕ → ℕ → PSTS) {t0 : ℝ} (ht0 : 0 < t0)
    (hB : YM.W9A.BPrimeAlong Zsys t0) :
    ∃ t1 : ℕ, 20 * t0 ≤ (t1 : ℝ) ∧
      ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
        smithDefect (Zsys p N) (N * (2 * t1)) < 2 / 137 := by
  obtain ⟨t1, ht1⟩ := exists_t1_ge_twenty_mul ht0
  exact ⟨t1, ht1,
    smithDefect_lt_of_BPrimeAlong_fixedSide Zsys ht0 hB ht1⟩

end YM.W23B
