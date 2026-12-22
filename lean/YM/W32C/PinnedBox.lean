import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W9A.Tuning
import YM.W20B.AlongTuning

/-!
# W32C.PinnedBox - moving-box `(B_tun)` and pinned-box `(B°)` equivalence

Formalizes the pinned-box replacement of `research/PRINCIPAL_BOX_ATTACK.md`
(report §1.1, eqs. (1.7)-(1.8)), using v4 Theorem 13(a) as formalized in
`YM.W20B.AscentGeneral.Xc_le_u_pow_of_BPrime` (see also `YM.W23B.AlongTuning`).

`BPrimeAlong Zsys t0` is the moving-box `(B_tun)` statement of `YM.W9A`:
for all sufficiently large tuning indices `p` and all large `N`, there is
`3 ≤ T0 ≤ N t0` with `(B°)` at `T0`, i.e. `Xc (Zsys p N) T0 ≤ 1/8192`.

`PinnedB Zsys s` fixes a physical box scale `s > 0` and uses the pinned
integer cubic-box schedule `T_N = ⌈N s⌉ = sideIndex s N`:

```
∀ᶠ p, ∃ N0, ∀ N ≥ N0, Xc (Zsys p N) (sideIndex s N) ≤ 1/8192.
```

Main result: `bTun_iff_pinned`:
`(∃ t0 > 0, BPrimeAlong Zsys t0) ↔ ∃ s > 0, PinnedB Zsys s`.

Forward direction: v4 Theorem 13(a) gives, for `s = 16 t0`,
`Xc (Zsys p N) (sideIndex s N) ≤ u^{T_N/(2T0)}/64 ≤ u^8/64 < 1/8192`
where `u = 32/63`; this is a slight strengthening of report's
`u^{(15/2)}/64 < 1/8192` (which uses `s = 15 t0`).
Reverse direction: `sideIndex s N ≤ N (s+1)` and `sideIndex s N ≥ 3`
eventually, so the pinned bound implies `BPrimeAlong Zsys (s+1)`.

No axioms, no `sorry`.
-/

namespace YM.W32C

open Filter Topology
open YM.W7A
open YM.W7A.PSTS
open YM.W9A
open YM.W20B

noncomputable section

/-- `u^8 / 64 < 1/8192` (the explicit decay margin in the pinned-box
replacement). -/
lemma u_pow_eight_div_lt : u ^ (8 : ℕ) / 64 < (1 : ℝ) / 8192 := by
  unfold u
  norm_num

/-- Pinned cubic-box `(B°)` bound at physical scale `s` with constant `c`. -/
def PinnedBound (Zsys : ℕ → ℕ → PSTS) (s c : ℝ) : Prop :=
  ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
    Xc (Zsys p N) (sideIndex s N) ≤ c

/-- Pinned cubic-box `(B°)` at physical scale `s` (threshold `1/8192`). -/
def PinnedB (Zsys : ℕ → ℕ → PSTS) (s : ℝ) : Prop :=
  PinnedBound Zsys s (1 / 8192)

/-- **Forward pinned-box replacement**: moving-box `(B_tun)` at scale `t0`
implies a fixed-scale pinned bound with the explicit decay margin
`u^8/64` at `s = 16 t0`. -/
theorem pinnedBound_of_bTun (Zsys : ℕ → ℕ → PSTS) {t0 : ℝ} (ht0 : 0 < t0)
    (hB : BPrimeAlong Zsys t0) :
    ∃ s > 0, PinnedBound Zsys s (u ^ (8 : ℕ) / 64) := by
  refine ⟨16 * t0, mul_pos (by norm_num : (0 : ℝ) < 16) ht0, ?_⟩
  filter_upwards [hB] with p hp
  obtain ⟨N0, hN0⟩ := hp
  refine ⟨max N0 1, fun N hN => ?_⟩
  have hN1 : 1 ≤ N := le_trans (le_max_right _ _) hN
  obtain ⟨T0, hT0, hT0le, hB0⟩ :=
    hN0 N (le_trans (le_max_left _ _) hN)
  let T1 : ℕ := sideIndex (16 * t0) N
  have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
  have hT1ge : (16 : ℝ) * (T0 : ℝ) ≤ (T1 : ℝ) := by
    calc (16 : ℝ) * (T0 : ℝ) ≤ 16 * ((N : ℝ) * t0) := by nlinarith [hT0le]
      _ = (N : ℝ) * (16 * t0) := by ring
      _ ≤ (T1 : ℝ) := le_sideIndex (16 * t0) N
  have hT0leT1 : T0 ≤ T1 := by
    have hR : (T0 : ℝ) ≤ (T1 : ℝ) := by nlinarith
    exact_mod_cast hR
  have hexp : (8 : ℝ) ≤ (T1 : ℝ) / (2 * (T0 : ℝ)) := by
    rw [le_div_iff₀ (mul_pos (by norm_num : (0 : ℝ) < 2) hT0pos)]
    nlinarith [hT1ge]
  have hbase := Xc_le_u_pow_of_BPrime (Zsys p N) hT0 hB0 hT0leT1
  have hpow : u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) ≤ u ^ (8 : ℕ) := by
    rw [← Real.rpow_natCast u 8]
    exact Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one) hexp
  exact le_trans hbase (div_le_div_of_nonneg_right hpow (by norm_num))

/-- **Reverse pinned-box replacement**: a pinned `(B°)` bound at scale `s > 0`
implies moving-box `(B_tun)` with parameter `t0 = s + 1`. -/
theorem bPrimeAlong_of_pinned (Zsys : ℕ → ℕ → PSTS) {s : ℝ} (hs : 0 < s)
    (hP : PinnedB Zsys s) :
    ∃ t0 > 0, BPrimeAlong Zsys t0 := by
  refine ⟨s + 1, by linarith, ?_⟩
  filter_upwards [hP] with p hp
  obtain ⟨N0, hN0⟩ := hp
  obtain ⟨N1, hN1⟩ := exists_nat_gt (3 / s)
  refine ⟨max N0 (max N1 1), fun N hN => ?_⟩
  have hN0le : N0 ≤ N := le_trans (le_max_left _ _) hN
  have hNmax : max N1 1 ≤ N := le_trans (le_max_right _ _) hN
  have hN1le : N1 ≤ N := le_trans (le_max_left _ _) hNmax
  have hNge1 : 1 ≤ N := le_trans (le_max_right _ _) hNmax
  let T0 : ℕ := sideIndex s N
  have hside_ge : (N : ℝ) * s ≤ (T0 : ℝ) := le_sideIndex s N
  have hN1leR : (N1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN1le
  have hNs : (3 : ℝ) < (N : ℝ) * s := by
    have h1 : (3 : ℝ) / s < (N : ℝ) := lt_of_lt_of_le hN1 hN1leR
    have hm := mul_lt_mul_of_pos_right h1 hs
    rwa [div_mul_cancel₀ (3 : ℝ) (ne_of_gt hs)] at hm
  have hT0ge3 : 3 ≤ T0 := by
    have hceil : (3 : ℝ) < (T0 : ℝ) := lt_of_lt_of_le hNs hside_ge
    exact_mod_cast (le_of_lt hceil)
  have hT0le : (T0 : ℝ) ≤ (N : ℝ) * (s + 1) := by
    have hlt := sideIndex_lt_add_one (le_of_lt hs) N
    have hNreal : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hNge1
    nlinarith
  exact ⟨T0, hT0ge3, hT0le, hN0 N hN0le⟩

/-- **Principal-box pinned equivalence (report (1.8))**:
moving-box `(B_tun)` is equivalent to a fixed-scale pinned cubic-box `(B°)`
along `T_N = ⌈N s⌉`. -/
theorem bTun_iff_pinned (Zsys : ℕ → ℕ → PSTS) :
    (∃ t0 > 0, BPrimeAlong Zsys t0) ↔ ∃ s > 0, PinnedB Zsys s := by
  constructor
  · rintro ⟨t0, ht0, hB⟩
    obtain ⟨s, hs, hbd⟩ := pinnedBound_of_bTun Zsys ht0 hB
    refine ⟨s, hs, ?_⟩
    filter_upwards [hbd] with p hp
    obtain ⟨N0, hN0⟩ := hp
    exact ⟨N0, fun N hN => le_trans (hN0 N hN) (le_of_lt u_pow_eight_div_lt)⟩
  · rintro ⟨s, hs, hP⟩
    exact bPrimeAlong_of_pinned Zsys hs hP

/-- The pinned schedule `sideIndex s N = ⌈N s⌉` converges to the physical
scale `s` in the lattice units `T_N / N`. -/
lemma tendsto_sideIndex_div {s : ℝ} (hs : 0 ≤ s) :
    Tendsto (fun N : ℕ => (sideIndex s N : ℝ) / (N : ℝ)) atTop (𝓝 s) := by
  have hupper : Tendsto (fun N : ℕ => s + 1 / (N : ℝ)) atTop (𝓝 s) := by
    simpa using (tendsto_const_nhds (x := s)).add
      (tendsto_const_div_atTop_nhds_zero_nat (𝕜 := ℝ) (1 : ℝ))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
    (tendsto_const_nhds (x := s)) hupper ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
    have hge := le_sideIndex s N
    exact (le_div_iff₀ hNpos).mpr (by nlinarith [hge])
  · filter_upwards [eventually_ge_atTop 1] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
    have hlt := sideIndex_lt_add_one hs N
    rw [div_le_iff₀ hNpos]
    have hmul : (s + 1 / (N : ℝ)) * (N : ℝ) = (N : ℝ) * s + 1 := by
      rw [add_mul, div_mul_cancel₀ (1 : ℝ) hNpos.ne', one_mul, mul_comm s (N : ℝ)]
    rw [hmul]
    linarith

end

end YM.W32C
