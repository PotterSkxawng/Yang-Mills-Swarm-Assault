import Mathlib
import YM.W7A.PSTS
import YM.W7A.Ascent

/-!
# report: An explicit non-vacuous finite-spectrum PSTS

We construct the two-sector pure-volume partition function
`Z(a,b,c,d) = 1 + q ^ (a*b*c*d)` on multisets of four side lengths
(`0 ≤ q ≤ 1`).  For a spatial torus `s = (a,b,c)` and time extent `M`,
`Z(s,M) = 1^M * (1 + (q^(a*b*c))^M)`, so the transfer spectrum is finite:
`λ₀ = 1`, `r 0 = 1`, `r 1 = q^(a*b*c)`, and `r i = 0` for `i ≥ 2`.
The partition function is symmetric in all four sides because it is a
function of the multiset product.

Instantiating at `q = 1/2` gives a concrete PSTS with a strictly positive
excited eigenvalue, positive pressure, positive purity defect, and both
`MPrimAt` and `BPrimAt` at `T0 = 3`.  Hence the W7A hypotheses and
conclusions (including `purity_conversion`, `MPrime_implies_BPrime`,
`ascent_gap`, and `ascent_trace_bound`) are non-vacuous.
-/

namespace YM.W11G

open scoped BigOperators
open YM.W7A
open YM.W7A.PSTS

/-- `log(1+x) ≤ x` for `x ≥ 0`, with `x` explicit. -/
lemma log_one_add_le_self (x : ℝ) (hx : 0 ≤ x) : Real.log (1 + x) ≤ x := by
  have hpos : (0 : ℝ) < 1 + x := by linarith only [hx]
  have h := Real.log_le_sub_one_of_pos hpos
  linarith only [h]

lemma prod_ext (s : Spatial) (M : ℕ) :
    Multiset.prod (ext s M) = s 0 * s 1 * s 2 * M := by
  simp [ext, Multiset.prod_cons, Multiset.prod_singleton, mul_assoc]

/-- The normalised eigenvalue sequence of the two-sector pure-volume model. -/
noncomputable def twoSectorR (q : ℝ) (s : Spatial) (i : ℕ) : ℝ :=
  if i = 0 then 1 else if i = 1 then q ^ (s 0 * s 1 * s 2) else 0

/-- Transfer spectrum of the two-sector pure-volume model. -/
noncomputable def twoSectorSpectrum (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (s : Spatial) : TransferSpectrum where
  lam0 := 1
  lam0_pos := by norm_num
  r := twoSectorR q s
  r_zero := by simp [twoSectorR]
  r_nonneg := by
    intro i
    unfold twoSectorR
    split_ifs
    · norm_num
    · exact pow_nonneg hq0 _
    · norm_num
  r_le_one := by
    intro i
    unfold twoSectorR
    split_ifs
    · norm_num
    · exact pow_le_one₀ hq0 hq1
    · norm_num
  r_antitone := by
    apply antitone_nat_of_succ_le
    intro n
    rcases n with _ | _ | n
    · simp [twoSectorR, pow_le_one₀ hq0 hq1]
    · simp [twoSectorR, pow_nonneg hq0]
    · simp [twoSectorR]
  summable_sq := by
    apply summable_of_ne_finset_zero (s := ({0, 1} : Finset ℕ))
    intro i hi
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
    obtain ⟨hi0, hi1⟩ := hi
    simp [twoSectorR, hi0, hi1]

lemma twoSectorSpectrum_lam0 (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (s : Spatial) :
    (twoSectorSpectrum q hq0 hq1 s).lam0 = 1 := rfl

lemma twoSectorSpectrum_r (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (s : Spatial)
    (i : ℕ) :
    (twoSectorSpectrum q hq0 hq1 s).r i = twoSectorR q s i := rfl

/-- The two-sector pure-volume PSTS `Z(a,b,c,d) = 1 + q^(abcd)`. -/
noncomputable def twoSectorPSTS (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) : PSTS where
  part := fun n => 1 + q ^ (Multiset.prod n)
  part_ge_one := by
    intro n _ _
    have hnonneg : 0 ≤ q ^ (Multiset.prod n) := pow_nonneg hq0 _
    linarith
  spec := twoSectorSpectrum q hq0 hq1
  trace_eq := by
    intro s M hs hM
    rw [twoSectorSpectrum_lam0, one_pow, one_mul]
    have hzero : ∀ i ∉ ({0, 1} : Finset ℕ),
        ((twoSectorSpectrum q hq0 hq1 s).r i) ^ M = 0 := by
      intro i hi
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
      obtain ⟨hi0, hi1⟩ := hi
      have hri : ((twoSectorSpectrum q hq0 hq1 s).r i) = 0 := by
        simp [twoSectorSpectrum, twoSectorR, hi0, hi1]
      rw [hri]
      exact zero_pow (by omega)
    rw [tsum_eq_sum hzero]
    simp [twoSectorSpectrum, twoSectorR, prod_ext, ← pow_mul]

lemma twoSectorPSTS_part (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (n : Multiset ℕ) :
    (twoSectorPSTS q hq0 hq1).part n = 1 + q ^ (Multiset.prod n) := rfl

lemma twoSectorPSTS_part_ext (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (s : Spatial) (M : ℕ) :
    (twoSectorPSTS q hq0 hq1).part (ext s M) =
      1 + q ^ (s 0 * s 1 * s 2 * M) := by
  simp [twoSectorPSTS, prod_ext]

lemma twoSectorPSTS_r1 (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (s : Spatial) :
    ((twoSectorPSTS q hq0 hq1).spec s).r 1 = q ^ (s 0 * s 1 * s 2) := by
  simp [twoSectorPSTS, twoSectorSpectrum, twoSectorR]

lemma twoSectorPSTS_r_ge_two (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (s : Spatial) {i : ℕ} (hi : 2 ≤ i) :
    ((twoSectorPSTS q hq0 hq1).spec s).r i = 0 := by
  have h0 : i ≠ 0 := by omega
  have h1 : i ≠ 1 := by omega
  simp [twoSectorPSTS, twoSectorSpectrum, twoSectorR, h0, h1]

lemma twoSectorPSTS_ZS (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (s : Spatial)
    {M : ℕ} (hM : 1 ≤ M) :
    ZS (twoSectorPSTS q hq0 hq1) s M = 1 + (q ^ (s 0 * s 1 * s 2)) ^ M := by
  unfold ZS
  have hzero : ∀ i ∉ ({0, 1} : Finset ℕ),
      ((twoSectorPSTS q hq0 hq1).spec s).r i ^ M = 0 := by
    intro i hi
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
    obtain ⟨hi0, hi1⟩ := hi
    have hzeroi : ((twoSectorPSTS q hq0 hq1).spec s).r i = 0 := by
      simp [twoSectorPSTS, twoSectorSpectrum, twoSectorR, hi0, hi1]
    rw [hzeroi]
    exact zero_pow (by omega)
  rw [tsum_eq_sum hzero]
  simp [twoSectorPSTS, twoSectorSpectrum, twoSectorR]

/-- The concrete instance: `q = 1/2`, hence `Z(s,M) = 1 + 2^(-(abc M))`. -/
noncomputable def Zhalf : PSTS :=
  twoSectorPSTS (1 / 2) (by norm_num) (by norm_num)

lemma Zhalf_r1 (s : Spatial) :
    (Zhalf.spec s).r 1 = (1 / 2 : ℝ) ^ (s 0 * s 1 * s 2) := by
  simpa [Zhalf] using twoSectorPSTS_r1 (1 / 2) (by norm_num) (by norm_num) s

lemma Zhalf_r1_pos (s : Spatial) : 0 < (Zhalf.spec s).r 1 := by
  rw [Zhalf_r1]
  positivity

lemma Zhalf_r1_cube6 : (Zhalf.spec (cube 6)).r 1 = (1 / 2 : ℝ) ^ 216 := by
  rw [Zhalf_r1]
  congr 1

lemma Zhalf_r1_cube6_pos : 0 < (Zhalf.spec (cube 6)).r 1 := by
  rw [Zhalf_r1_cube6]
  positivity

lemma Zhalf_ZS (s : Spatial) {M : ℕ} (hM : 1 ≤ M) :
    ZS Zhalf s M = 1 + ((1 / 2 : ℝ) ^ (s 0 * s 1 * s 2)) ^ M := by
  simpa [Zhalf] using twoSectorPSTS_ZS (1 / 2) (by norm_num) (by norm_num) s hM

lemma Zhalf_ZS_cube6 (M : ℕ) (hM : 1 ≤ M) :
    ZS Zhalf (cube 6) M = 1 + ((1 / 2 : ℝ) ^ 216) ^ M := by
  have h := Zhalf_ZS (cube 6) hM
  have harg : cube 6 0 * cube 6 1 * cube 6 2 = 216 := by
    unfold cube
    norm_num
  rw [harg] at h
  exact h

/-- At `T0 = 3`, the cube pressure is `log(1 + 2^{-648}) ≤ 2^{-648} ≤ 1/8192`. -/
lemma Zhalf_Xc_three_le : Xc Zhalf 3 ≤ 1 / 8192 := by
  unfold Xc X
  have hZS : ZS Zhalf (cube (2 * 3)) 3 = 1 + ((1 / 2 : ℝ) ^ 216) ^ 3 := by
    simpa using Zhalf_ZS_cube6 3 (by norm_num)
  have hdelta : ((1 / 2 : ℝ) ^ 216) ^ 3 = (1 / 2 : ℝ) ^ 648 := by
    rw [← pow_mul]
  rw [hZS, hdelta]
  generalize hδ : (1 / 2 : ℝ) ^ 648 = δ
  change Real.log (1 + δ) ≤ 1 / 8192
  have hδ0 : 0 ≤ δ := by rw [← hδ]; positivity
  have hδle : δ ≤ 1 / 8192 := by
    rw [← hδ]
    calc (1 / 2 : ℝ) ^ 648 ≤ (1 / 2 : ℝ) ^ 13 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by norm_num)
      _ = 1 / 8192 := by norm_num
  exact le_trans (log_one_add_le_self δ hδ0) hδle

lemma Zhalf_part_ext (s : Spatial) (M : ℕ) :
    Zhalf.part (ext s M) = 1 + (1 / 2 : ℝ) ^ (s 0 * s 1 * s 2 * M) := by
  simpa [Zhalf] using
    twoSectorPSTS_part_ext (1 / 2) (by norm_num) (by norm_num) s M

/-- At `T0 = 3`, the purity defect at the `6³` cube is at most
`2 * 2^{-648} ≤ 1/4097`. -/
lemma Zhalf_purity_three_le : purity Zhalf (cube (2 * 3)) 3 ≤ 1 / 4097 := by
  unfold purity
  have harg1 : cube (2 * 3) 0 * cube (2 * 3) 1 * cube (2 * 3) 2 * 3 = 216 * 3 := by
    norm_num [cube]
  have harg2 : cube (2 * 3) 0 * cube (2 * 3) 1 * cube (2 * 3) 2 * (2 * 3) =
      216 * 6 := by
    norm_num [cube]
  have h1 : Zhalf.part (ext (cube (2 * 3)) 3) =
      1 + ((1 / 2 : ℝ) ^ 216) ^ 3 := by
    rw [Zhalf_part_ext, harg1, ← pow_mul]
  have h2 : Zhalf.part (ext (cube (2 * 3)) (2 * 3)) =
      1 + ((1 / 2 : ℝ) ^ 216) ^ 6 := by
    rw [Zhalf_part_ext, harg2, ← pow_mul]
  rw [h1, h2]
  generalize hδ : ((1 / 2 : ℝ) ^ 216) ^ 3 = δ
  generalize hρ : ((1 / 2 : ℝ) ^ 216) ^ 6 = ρ
  change 2 * Real.log (1 + δ) - Real.log (1 + ρ) ≤ 1 / 4097
  have hδ0 : 0 ≤ δ := by rw [← hδ]; positivity
  have hρ0 : 0 ≤ ρ := by rw [← hρ]; positivity
  have hlogδ : Real.log (1 + δ) ≤ δ := log_one_add_le_self δ hδ0
  have hlogρ : 0 ≤ Real.log (1 + ρ) := by
    apply Real.log_nonneg
    exact le_add_of_nonneg_right hρ0
  have hδle : δ ≤ (1 / 2 : ℝ) ^ 14 := by
    rw [← hδ]
    calc ((1 / 2 : ℝ) ^ 216) ^ 3 = (1 / 2 : ℝ) ^ 648 := by rw [← pow_mul]
      _ ≤ (1 / 2 : ℝ) ^ 14 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by norm_num)
  have h2log : 2 * Real.log (1 + δ) ≤ 2 * δ :=
    mul_le_mul_of_nonneg_left hlogδ (by norm_num)
  have hsub : 2 * Real.log (1 + δ) - Real.log (1 + ρ) ≤ 2 * δ := by
    have h := sub_le_sub h2log hlogρ
    simpa using h
  have h14 : 2 * (1 / 2 : ℝ) ^ 14 = 1 / 8192 := by norm_num
  have h8192 : (1 : ℝ) / 8192 ≤ 1 / 4097 := by norm_num
  calc 2 * Real.log (1 + δ) - Real.log (1 + ρ) ≤ 2 * δ := hsub
    _ ≤ 2 * (1 / 2 : ℝ) ^ 14 :=
        mul_le_mul_of_nonneg_left hδle (by norm_num)
    _ = 1 / 8192 := h14
    _ ≤ 1 / 4097 := h8192

/-- The concrete instance satisfies `(M°)` at `T0 = 3`. -/
theorem Zhalf_MPrimAt_three : MPrimAt Zhalf 3 := by
  unfold MPrimAt
  simpa using Zhalf_purity_three_le

/-- The concrete instance satisfies `(B°)` at `T0 = 3` by Lemma 35
(`purity_conversion`), applied nontrivially. -/
theorem Zhalf_BPrimAt_three : BPrimAt Zhalf 3 :=
  PSTS.MPrime_implies_BPrime Zhalf (by norm_num) Zhalf_MPrimAt_three

/-- Direct verification of the same `(B°)` bound without Lemma 35. -/
theorem Zhalf_BPrimAt_three_direct : BPrimAt Zhalf 3 := by
  unfold BPrimAt Xc
  exact Zhalf_Xc_three_le

/-- The excited trace `D` at the `6³` cube is strictly positive. -/
lemma Zhalf_D_cube6_pos : 0 < D Zhalf (cube 6) 3 := by
  unfold D
  rw [Zhalf_ZS_cube6 3 (by norm_num)]
  generalize hδ : ((1 / 2 : ℝ) ^ 216) ^ 3 = δ
  have hδpos : 0 < δ := by rw [← hδ]; positivity
  rw [add_sub_cancel_left]
  exact hδpos

/-- The cube pressure `X_c(3)` is strictly positive. -/
lemma Zhalf_Xc_three_pos : 0 < Xc Zhalf 3 := by
  unfold Xc X
  have hc : cube (2 * 3) = cube 6 := by
    rw [show 2 * 3 = (6 : ℕ) by norm_num]
  rw [hc]
  rw [Zhalf_ZS_cube6 3 (by norm_num)]
  generalize hδ : ((1 / 2 : ℝ) ^ 216) ^ 3 = δ
  change 0 < Real.log (1 + δ)
  have hδpos : 0 < δ := by rw [← hδ]; positivity
  apply Real.log_pos
  exact lt_add_of_pos_right 1 hδpos

/-- `purity_conversion` applies nontrivially to `Zhalf` at the `6³` cube with
`x = 1/8192`. -/
theorem Zhalf_purity_conversion_three :
    purity Zhalf (cube 6) 3 ≤ 2 * (1 / 8192 : ℝ) - 3 * (1 / 8192 : ℝ) ^ 2 ∧
      X Zhalf (cube 6) 3 ≤ 1 / 8192 := by
  have hM : MPrimAt Zhalf 3 := Zhalf_MPrimAt_three
  have hψ : purity Zhalf (cube (2 * 3)) 3 ≤
      2 * (1 / 8192 : ℝ) - 3 * (1 / 8192 : ℝ) ^ 2 :=
    le_trans hM purity_threshold
  have hX : X Zhalf (cube (2 * 3)) 3 ≤ 1 / 8192 :=
    purity_conversion Zhalf (cube (2 * 3)) (cube2_entries (by norm_num)) (by norm_num)
      (by norm_num) (by norm_num) hψ
  exact ⟨hψ, hX⟩

/-- W7A's `ascent_gap` instantiates at `T0 = 3`, `i = 0`, on the `6³` cube. -/
theorem Zhalf_ascent_gap_three :
    (Zhalf.spec (cube 6)).r 1 ≤ Real.exp (-gapLog / 3) ∧
      (Zhalf.spec (cube 6)).r 1 < 1 ∧
      ∀ j : ℕ, j ≠ 0 → (Zhalf.spec (cube 6)).r j ≤ Real.exp (-gapLog / 3) := by
  apply ascent_gap Zhalf (T0 := 3) (i := 0) (t := cube 6) (by norm_num)
    Zhalf_BPrimAt_three
  · intro j; unfold cube; norm_num
  · intro j; unfold cube; norm_num

/-- W7A's `ascent_trace_bound` instantiates at `T0 = 3`, `n = 6`. -/
theorem Zhalf_ascent_trace_bound_three :
    D Zhalf (cube 6) 6 ≤ u ^ ((6 : ℝ) / (2 * (3 : ℝ))) / 4096 :=
  ascent_trace_bound Zhalf (T0 := 3) (n := 6) (by norm_num)
    Zhalf_BPrimAt_three (by norm_num)

end YM.W11G
