import YM.W38_202.Core

/-!
# YM.W38_202.Tower - rational dyadic product bound for the sharp schedule

No exp/log: the sharp closure constant is bounded by an affine dyadic
schedule `1 + K_eff/n`, and `W37_377.dyadic_tower_prod_le_all` gives an
explicit rational product bound.
-/

namespace YM.W38_202

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- If `n >= n0 > 0` and `n >= 2K1`, the sharp closure constant is bounded by
the affine schedule `1 + K_eff/n`, `K_eff = K0 + 2rK1 + 2rK0K1/n0`. -/
theorem sharpCB_le_affine {K0 K1 r n n0 : Rat}
    (hn0 : 0 < n0) (hn : 0 < n) (hn0n : n0 ≤ n) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hr : 0 ≤ r) (h2K1 : 2 * K1 ≤ n) :
    sharpCB K0 K1 n r ≤
      1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n := by
  have hdenK : 0 < n - K1 := by grind
  have hdiff : (2 / n) * (n - K1) - 1 = (n - 2 * K1) / n := by
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    simp only [Rat.div_def] at hnne ⊢
    grind
  have hge : 1 ≤ (2 / n) * (n - K1) := by
    rw [Rat.le_iff_sub_nonneg, hdiff]
    exact rat_div_nonneg (by grind) hn
  have hinvle : 1 / (n - K1) ≤ 2 / n := by
    rw [rat_div_le_iff hdenK]
    exact hge
  have hrK1 : 0 ≤ r * K1 := Rat.mul_nonneg hr hK1
  have hfactor : 1 + r * K1 / (n - K1) ≤ 1 + (2 * r * K1) / n := by
    have h1 : r * K1 / (n - K1) = (r * K1) * (1 / (n - K1)) := by
      simp only [Rat.div_def]
      grind
    have h2 : (2 * r * K1) / n = (r * K1) * (2 / n) := by
      simp only [Rat.div_def]
      grind
    rw [h1, h2]
    have hmul := Rat.mul_le_mul_of_nonneg_left hinvle hrK1
    grind
  have hK0div : 0 ≤ 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have hprod : sharpCB K0 K1 n r ≤ (1 + K0 / n) * (1 + (2 * r * K1) / n) := by
    unfold sharpCB
    exact Rat.mul_le_mul_of_nonneg_left hfactor hK0div
  have hlast : (1 + K0 / n) * (1 + (2 * r * K1) / n) ≤
      1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n := by
    have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    have hdiff2 : (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n) -
        (1 + K0 / n) * (1 + (2 * r * K1) / n) =
        K0 * (2 * r * K1) * (n - n0) / (n0 * n ^ 2) := by
      simp only [Rat.div_def, rat_pow_two] at hn0ne hnne ⊢
      grind
    have hB0 : 0 ≤ 2 * r * K1 :=
      Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1
    have hnum : 0 ≤ K0 * (2 * r * K1) * (n - n0) :=
      Rat.mul_nonneg (Rat.mul_nonneg hK0 hB0) (by grind)
    have hden : 0 < n0 * n ^ 2 := Rat.mul_pos hn0 (rat_sq_pos hn)
    have hnonneg : 0 ≤ (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n) -
        (1 + K0 / n) * (1 + (2 * r * K1) / n) := by
      rw [hdiff2]
      exact rat_div_nonneg hnum hden
    rw [Rat.le_iff_sub_nonneg]
    exact hnonneg
  exact Rat.le_trans hprod hlast

/-- **Sharp dyadic tower product bound**: for `2K1 <= n0` and a shift `m`
with `2 K_eff < n0 2^m`, every finite product of sharp constants along
`n_j = n0 2^j` (`j < J`, `J >= m`) is bounded rationally by
`(1+K_eff/n0)^m * (n0 2^m)/(n0 2^m - 2 K_eff)`
with `K_eff = K0 + 2rK1 + 2rK0K1/n0`. -/
theorem sharp_tower_prod_le {n0 K0 K1 r : Rat}
    (hn0 : 0 < n0) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (h2K1 : 2 * K1 ≤ n0) {m J : Nat}
    (hm : 2 * (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) < n0 * pow2 m)
    (hmJ : m ≤ J) :
    prod (fun j => sharpCB K0 K1 (n0 * pow2 j) r) J ≤
      (1 + (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0) / n0) ^ m *
        ((n0 * pow2 m) /
          (n0 * pow2 m - 2 * (K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0))) := by
  let Keff := K0 + 2 * r * K1 + 2 * r * K0 * K1 / n0
  have hKeff0 : 0 ≤ Keff := by
    have hB0 : 0 ≤ 2 * r * K1 :=
      Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1
    have hC0 : 0 ≤ 2 * r * K0 * K1 / n0 := by
      have hnum : 0 ≤ 2 * r * K0 * K1 :=
        Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK0) hK1
      exact rat_div_nonneg hnum hn0
    unfold Keff
    grind
  have hstep : ∀ j : Nat, sharpCB K0 K1 (n0 * pow2 j) r ≤
      1 + Keff / (n0 * pow2 j) := by
    intro j
    have hpow0 : 0 < pow2 j := pow2_pos j
    have hpow1 : 1 ≤ pow2 j := pow2_ge_one j
    have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hpow0
    have hn0j : n0 ≤ n0 * pow2 j := by
      have h := Rat.mul_le_mul_of_nonneg_left hpow1 (Rat.le_of_lt hn0)
      have hEq : n0 * 1 = n0 := Rat.mul_one n0
      rwa [hEq] at h
    have h2j : 2 * K1 ≤ n0 * pow2 j := by
      have hmul : (2 * K1) * pow2 j ≤ n0 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_right h2K1 (Rat.le_of_lt hpow0)
      have h2 : 2 * K1 ≤ (2 * K1) * pow2 j := by
        have h := Rat.mul_le_mul_of_nonneg_left hpow1
          (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hK1)
        have hEq : (2 * K1) * 1 = 2 * K1 := Rat.mul_one (2 * K1)
        rwa [hEq] at h
      exact Rat.le_trans h2 hmul
    exact sharpCB_le_affine hn0 hnj hn0j hK0 hK1 hr h2j
  have hCB0 : ∀ j : Nat, 0 ≤ sharpCB K0 K1 (n0 * pow2 j) r := by
    intro j
    apply Rat.le_of_lt
    apply sharpCB_pos (K0 := K0) (K1 := K1) (n := n0 * pow2 j) (r := r)
    · exact Rat.mul_pos hn0 (pow2_pos j)
    · exact hK0
    · exact hK1
    · exact hr
    · have hpow0 : 0 < pow2 j := pow2_pos j
      have hpow1 : 1 ≤ pow2 j := pow2_ge_one j
      have h2j : 2 * K1 ≤ n0 * pow2 j := by
        have hmul : (2 * K1) * pow2 j ≤ n0 * pow2 j :=
          Rat.mul_le_mul_of_nonneg_right h2K1 (Rat.le_of_lt hpow0)
        have h2 : 2 * K1 ≤ (2 * K1) * pow2 j := by
          have h := Rat.mul_le_mul_of_nonneg_left hpow1
            (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hK1)
          have hEq : (2 * K1) * 1 = 2 * K1 := Rat.mul_one (2 * K1)
          rwa [hEq] at h
        exact Rat.le_trans h2 hmul
      have hnj : 0 < n0 * pow2 j := Rat.mul_pos hn0 hpow0
      by_cases hzero : K1 = 0
      · subst hzero
        exact hnj
      · have hpos : 0 < K1 := Rat.lt_of_le_of_ne hK1 (Ne.symm hzero)
        have hlt : K1 < 2 * K1 := by grind
        grind
  have hprod : prod (fun j => sharpCB K0 K1 (n0 * pow2 j) r) J ≤
      prod (fun j => 1 + Keff / (n0 * pow2 j)) J :=
    prod_le_prod hCB0 hstep J
  have hdy := dyadic_tower_prod_le_all (n0 := n0) (K := Keff)
    hn0 hKeff0 hm hmJ
  exact Rat.le_trans hprod hdy

end YM.W38_202
