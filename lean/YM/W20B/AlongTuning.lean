import Mathlib
import YM.W20B.MAC
import YM.W20B.AscentGeneral
import YM.W9A.Tuning

/-!
# report: along-tuning `(B°)` ⇒ Smith defect bound at a fixed physical side

Let `BPrimeAlong Zsys t0` be v4 `(B°)` along the tuning with parameter
`t0 > 0`.  Fix `t1 ≥ 17 t0` and put `T1(N) = ⌈N t1⌉`.  Then for all large
`p` and all large `N`:

* `T1(N) ≥ T0(N)` (the tuned scale), so v4 Theorem 13(a) at arbitrary time
  (`Xc_le_u_pow_of_BPrime`) gives
  `Xc (Zsys p N) T1(N) ≤ u^{T1/(2T0)}/64 ≤ u^8/64 ≤ 1/8192`;
* the universal MAC theorem (`smithDefect_lt_of_Xc_le`) gives
  `D(2 T1(N)) < 2/137`;
* `2 T1(N)/N → 2 t1`, so this is Smith's `E` at the fixed physical side
  `2 t1`.

No axioms, no `sorry`.
-/

namespace YM.W20B

open Filter Topology
open YM.W7A
open YM.W7A.PSTS
open YM.W9A

/-- `T1(N) = ⌈N t1⌉`, the tuned side index at the fixed physical scale `t1`. -/
noncomputable def sideIndex (t1 : ℝ) (N : ℕ) : ℕ := Nat.ceil ((N : ℝ) * t1)

lemma le_sideIndex (t1 : ℝ) (N : ℕ) :
    (N : ℝ) * t1 ≤ (sideIndex t1 N : ℝ) :=
  Nat.le_ceil ((N : ℝ) * t1)

lemma sideIndex_lt_add_one {t1 : ℝ} (ht1 : 0 ≤ t1) (N : ℕ) :
    (sideIndex t1 N : ℝ) < (N : ℝ) * t1 + 1 :=
  Nat.ceil_lt_add_one (mul_nonneg (Nat.cast_nonneg N) ht1)

lemma u_pow_eight_div_le : u ^ (8 : ℕ) / 64 ≤ (1 : ℝ) / 8192 := by
  unfold u
  norm_num

/-- The physical side `2 T1(N)/N` tends to `2 t1`. -/
theorem tendsto_two_mul_sideIndex_div (t1 : ℝ) (ht1 : 0 ≤ t1) :
    Tendsto (fun N : ℕ => (2 * (sideIndex t1 N : ℝ)) / (N : ℝ)) atTop (𝓝 (2 * t1)) := by
  have hupper : Tendsto (fun N : ℕ => 2 * t1 + 2 / (N : ℝ)) atTop (𝓝 (2 * t1)) := by
    have h := (tendsto_const_nhds (x := 2 * t1)).add
      (tendsto_const_div_atTop_nhds_zero_nat (𝕜 := ℝ) 2)
    simpa using h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
    tendsto_const_nhds hupper ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
    have hge := le_sideIndex t1 N
    have hdiv : t1 ≤ (sideIndex t1 N : ℝ) / (N : ℝ) := by
      rw [le_div_iff₀ hNpos]
      nlinarith [hge]
    have h2 : (2 * (sideIndex t1 N : ℝ)) / (N : ℝ) =
        2 * ((sideIndex t1 N : ℝ) / (N : ℝ)) := by ring
    rw [h2]
    linarith
  · filter_upwards [eventually_ge_atTop 1] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
    have hlt := sideIndex_lt_add_one ht1 N
    have hdiv : (2 * (sideIndex t1 N : ℝ)) / (N : ℝ) <
        2 * t1 + 2 / (N : ℝ) := by
      rw [div_lt_iff₀ hNpos]
      have hmul : 2 * (sideIndex t1 N : ℝ) <
          2 * ((N : ℝ) * t1 + 1) := by linarith
      have hrhs : (2 * t1 + 2 / (N : ℝ)) * (N : ℝ) =
          2 * ((N : ℝ) * t1 + 1) := by
        field_simp [hNpos.ne']
      rw [hrhs]
      exact hmul
    exact le_of_lt hdiv

/-- **Along-tuning `(B°)` ⇒ Smith defect bound** at the fixed physical side
`2 t1` (with `t1 ≥ 17 t0`), for all sufficiently large `p` and `N`. -/
theorem smithDefect_along_tuning (Zsys : ℕ → ℕ → PSTS) {t0 t1 : ℝ}
    (_ht0 : 0 < t0) (ht1 : 17 * t0 ≤ t1) (hB : BPrimeAlong Zsys t0) :
    ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (Zsys p N) (2 * sideIndex t1 N) < 2 / 137 := by
  filter_upwards [hB] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨max N0 1, ?_⟩
  intro N hN
  have hN1 : 1 ≤ N := le_trans (le_max_right _ _) hN
  obtain ⟨T0, hT0, hT0le, hB0⟩ := hN0 N (le_trans (le_max_left _ _) hN)
  let T1 : ℕ := sideIndex t1 N
  have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
  have hNnonneg : (0 : ℝ) ≤ (N : ℝ) := by positivity
  have hT1ge : (17 : ℝ) * (T0 : ℝ) ≤ (T1 : ℝ) := by
    calc (17 : ℝ) * (T0 : ℝ) ≤ 17 * ((N : ℝ) * t0) := by nlinarith [hT0le]
      _ = (N : ℝ) * (17 * t0) := by ring
      _ ≤ (N : ℝ) * t1 := mul_le_mul_of_nonneg_left ht1 hNnonneg
      _ ≤ (T1 : ℝ) := le_sideIndex t1 N
  have hT1geT0 : (T0 : ℝ) ≤ (T1 : ℝ) := by
    have : (T0 : ℝ) ≤ 17 * (T0 : ℝ) := by nlinarith
    linarith
  have hT0_le_T1 : T0 ≤ T1 := by exact_mod_cast hT1geT0
  have hT1_ge3 : 3 ≤ T1 := le_trans hT0 hT0_le_T1
  have hexp_ge : (8 : ℝ) ≤ (T1 : ℝ) / (2 * (T0 : ℝ)) := by
    have hden : (0 : ℝ) < 2 * (T0 : ℝ) := by positivity
    rw [le_div_iff₀ hden]
    nlinarith [hT1ge]
  have hXbase : Xc (Zsys p N) T1 ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 :=
    Xc_le_u_pow_of_BPrime (Zsys p N) hT0 hB0 hT0_le_T1
  have hpow_le : u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) ≤ u ^ (8 : ℕ) := by
    rw [← Real.rpow_natCast u 8]
    exact Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one) hexp_ge
  have hx_le : u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 ≤ (1 : ℝ) / 8192 := by
    have h1 : u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 ≤ u ^ (8 : ℕ) / 64 :=
      div_le_div_of_nonneg_right hpow_le (by norm_num)
    exact le_trans h1 u_pow_eight_div_le
  let x : ℝ := u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64
  have hx0 : 0 ≤ x := by
    dsimp [x]
    exact div_nonneg (Real.rpow_nonneg u_nonneg _) (by norm_num)
  have hXle : Xc (Zsys p N) T1 ≤ x := hXbase
  have hx1 : x ≤ 1 / 8192 := hx_le
  exact smithDefect_lt_of_Xc_le (Zsys p N) hT1_ge3 hx0 hx1 hXle

/-- **Smith `E` at a fixed physical side from along-tuning `(B°)`**:
defect bound plus convergence of the side `2 T1(N)/N → 2 t1`. -/
theorem smithE_along_tuning (Zsys : ℕ → ℕ → PSTS) {t0 t1 : ℝ}
    (ht0 : 0 < t0) (ht1 : 17 * t0 ≤ t1) (hB : BPrimeAlong Zsys t0) :
    (∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (Zsys p N) (2 * sideIndex t1 N) < 2 / 137) ∧
    Tendsto (fun N : ℕ => (2 * (sideIndex t1 N : ℝ)) / (N : ℝ)) atTop (𝓝 (2 * t1)) := by
  constructor
  · exact smithDefect_along_tuning Zsys ht0 ht1 hB
  · exact tendsto_two_mul_sideIndex_div t1 (by nlinarith)

/-- `Tuning`-packaged form: from a `Tuning` with side at `t1 = 17 t0`,
Smith `E` holds at fixed physical side `34 t0`. -/
theorem smithE_of_Tuning (T : Tuning) :
    (∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
      smithDefect (T.Zsys p N) (2 * sideIndex (17 * T.t0) N) < 2 / 137) ∧
    Tendsto (fun N : ℕ => (2 * (sideIndex (17 * T.t0) N : ℝ)) / (N : ℝ))
      atTop (𝓝 (34 * T.t0)) := by
  have h := smithE_along_tuning T.Zsys T.ht0 (le_refl _) T.hB
  refine ⟨h.1, ?_⟩
  have hlim := h.2
  have harg : 2 * (17 * T.t0) = 34 * T.t0 := by ring
  rwa [harg] at hlim

end YM.W20B
