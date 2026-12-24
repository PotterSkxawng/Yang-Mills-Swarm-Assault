import Init

/-!
# YM.W38_387.Core

report-387 (Campaign C23, Bridge/Consumer 1) kernel-checked rational/combinatorial
core for the report formalization and statement-fidelity audit.

Standalone: imports only `Init`; no Mathlib, no `sorry`, no custom `axiom`,
no `native_decide`.  Every declaration is proved with Lean's kernel-checked
tactics and audited in `AxiomAudit.lean`.

Main results:
* Closed-link seam row-sum adjudication: exact 16-offset weight sum
  `rowSum n = 64 n^3 - 216 n^2 + 248 n - 97`; exact overcount of report-161's
  raw union `rawUnion n = (2n-1)^4 - (2n-4)^4` with proof of strict excess
  for all `n >= 2`; correction of report-157's printed `R_w` polynomial.
* report-175 sharp `/4` Gram-margin threshold vs W37_377's old `/16` formula:
  exact factor-4 identity, both threshold equivalences, derivative identity,
  and concrete rational counterexample `(n0,K1,a)=(2,1/4,0)` showing the old
  `/16` threshold is not exact.
* Exact inherited `beta^16` / area-16 / cost-16 Borel-log rational arithmetic
  from report-140/report-363.

No statement here is a proof about the actual 4D SU(2) Wilson measure.
-/

namespace YM.W38_387

/-! ## I. Closed-link seam row-sum adjudication -/

/-- `s = n - 1` is the side `n' - 1` appearing in the cross-offset overlap
formula `N_h = 4 s^3 - C(4-h,2) s^2 + C(4-h,3) s - C(4-h,4)`. -/
def s (n : Int) : Int := n - 1

/-- Hamming-distance `h` cross-offset overlap count (closed-link convention). -/
def Nh (n : Int) : Nat → Int
  | 0 => 4 * (s n) ^ 3 - 6 * (s n) ^ 2 + 4 * (s n) - 1
  | 1 => 4 * (s n) ^ 3 - 3 * (s n) ^ 2 + (s n)
  | 2 => 4 * (s n) ^ 3 - (s n) ^ 2
  | _ => 4 * (s n) ^ 3

/-- Binomial multiplicities `(1,4,6,4,1)` of the 4-cube Hamming scheme. -/
def hWeight : Nat → Int
  | 0 => 1
  | 1 => 4
  | 2 => 6
  | 3 => 4
  | _ => 1

/-- Exact fixed-cube closed-link cut-overlap row sum over the 16 offsets. -/
def rowSum (n : Int) : Int :=
  hWeight 0 * Nh n 0 + hWeight 1 * Nh n 1 + hWeight 2 * Nh n 2 +
  hWeight 3 * Nh n 3 + hWeight 4 * Nh n 4

/-- report-161's raw union of fixed-path anchor differences. -/
def rawUnion (n : Int) : Int := (2 * n - 1) ^ 4 - (2 * n - 4) ^ 4

/-- Correct same-offset weight `R_w = (n-1)^4 - (n-2)^4` (report-157/report-196). -/
def Rw (n : Int) : Int := (n - 1) ^ 4 - (n - 2) ^ 4

/-- report-157's printed (typo) polynomial `4 n^3 - 6 n^2 + 4 n - 1`. -/
def RwPrinted (n : Int) : Int := 4 * n ^ 3 - 6 * n ^ 2 + 4 * n - 1

theorem rowSum_eq_poly (n : Int) :
    rowSum n = 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97 := by
  unfold rowSum hWeight Nh s
  grind

theorem rowSum_eq_s (n : Int) :
    rowSum n = 64 * (n - 1) ^ 3 - 24 * (n - 1) ^ 2 + 8 * (n - 1) - 1 := by
  unfold rowSum hWeight Nh s
  grind

theorem rowSum_eq_shift (m : Int) :
    rowSum (m + 2) = 64 * m ^ 3 + 168 * m ^ 2 + 152 * m + 47 := by
  rw [rowSum_eq_poly]
  grind

theorem rowSum_values :
    rowSum 2 = 47 ∧ rowSum 4 = 1535 ∧ rowSum 6 = 7439 ∧
      rowSum 8 = 20831 ∧ rowSum 10 = 44783 := by
  unfold rowSum hWeight Nh s
  decide

theorem rowSum_le_64_cube (n : Int) (hn : 1 ≤ n) :
    rowSum n ≤ 64 * n ^ 3 := by
  have hdiff : 64 * n ^ 3 - rowSum n =
      216 * (n - 1) ^ 2 + 184 * (n - 1) + 65 := by
    rw [rowSum_eq_poly]
    grind
  have hm : 0 ≤ n - 1 := by omega
  have hm2 : 0 ≤ (n - 1) ^ 2 := Int.sq_nonneg (n - 1)
  have h1 : 0 ≤ 216 * (n - 1) ^ 2 := Int.mul_nonneg (by decide) hm2
  have h2 : 0 ≤ 184 * (n - 1) := Int.mul_nonneg (by decide) hm
  omega

theorem rawUnion_eq_poly (n : Int) :
    rawUnion n = 96 * n ^ 3 - 360 * n ^ 2 + 504 * n - 255 := by
  unfold rawUnion
  grind

theorem rawUnion_excess_eq (n : Int) :
    rawUnion n - rowSum n =
      32 * (n - 2) ^ 3 + 48 * (n - 2) ^ 2 + 64 * (n - 2) + 34 := by
  rw [rawUnion_eq_poly, rowSum_eq_poly]
  grind

theorem rawUnion_excess_values :
    rawUnion 2 - rowSum 2 = 34 ∧ rawUnion 4 - rowSum 4 = 610 := by
  unfold rawUnion rowSum hWeight Nh s
  decide

/-- **Strict overcount theorem**: for every `n >= 2`, report-161's raw union
strictly overcounts the exact fixed-cube closed-link row sum. -/
theorem rawUnion_gt_rowSum (n : Int) (hn : 2 ≤ n) :
    rowSum n < rawUnion n := by
  have hm : 0 ≤ n - 2 := by omega
  have hm2 : 0 ≤ (n - 2) ^ 2 := Int.sq_nonneg (n - 2)
  have hm3 : 0 ≤ (n - 2) ^ 3 := Int.pow_nonneg (n := n - 2) (m := 3) hm
  have h1 : 0 ≤ 32 * (n - 2) ^ 3 := Int.mul_nonneg (by decide) hm3
  have h2 : 0 ≤ 48 * (n - 2) ^ 2 := Int.mul_nonneg (by decide) hm2
  have h3 : 0 ≤ 64 * (n - 2) := Int.mul_nonneg (by decide) hm
  have hex : 0 < rawUnion n - rowSum n := by
    rw [rawUnion_excess_eq]
    omega
  omega

theorem Rw_eq_poly (n : Int) :
    Rw n = 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15 := by
  unfold Rw
  grind

theorem Rw_values :
    Rw 4 = 65 ∧ Rw 6 = 369 ∧ Rw 8 = 1105 := by
  unfold Rw
  decide

/-- report-157's printed `R_w` polynomial is a typo: at `n=4` it gives `175`,
not the correct `65`. -/
theorem RwPrinted_4_eq_175 : RwPrinted 4 = 175 := by
  unfold RwPrinted
  decide

theorem RwPrinted_ne_Rw_at_4 : RwPrinted 4 ≠ Rw 4 := by
  unfold RwPrinted Rw
  decide

theorem sixteen_Rw_le_64_cube (n : Int) (hn : 1 ≤ n) :
    16 * Rw n ≤ 64 * n ^ 3 := by
  have hdiff : 64 * n ^ 3 - 16 * Rw n =
      288 * (n - 1) ^ 2 + 128 * (n - 1) + 80 := by
    rw [Rw_eq_poly]
    grind
  have hm : 0 ≤ n - 1 := by omega
  have hm2 : 0 ≤ (n - 1) ^ 2 := Int.sq_nonneg (n - 1)
  have h1 : 0 ≤ 288 * (n - 1) ^ 2 := Int.mul_nonneg (by decide) hm2
  have h2 : 0 ≤ 128 * (n - 1) := Int.mul_nonneg (by decide) hm
  omega

/-! ## II. Sharp `/4` vs old `/16` Gram-margin threshold (report-175 vs W37_377) -/

def K1starOld (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))
def K1starSharp (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))
def oldNum (n0 K1 a : Rat) : Rat := 16 * (1 + a) * K1 - n0 * (1 - a) ^ 2
def sharpNum (n0 K1 a : Rat) : Rat := 4 * (1 + a) * K1 - n0 * (1 - a) ^ 2

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rcases Rat.nonneg_total x with h | h
  · exact Rat.pow_nonneg h
  · have h2 : 0 ≤ (-x) ^ 2 := Rat.pow_nonneg h
    have heq : (-x) ^ 2 = x ^ 2 := by grind
    rwa [heq] at h2

private theorem rat_le_div_iff {x y d : Rat} (hd : 0 < d) :
    x ≤ y / d ↔ x * d ≤ y := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hd)
    have hc : y / d * d = y := Rat.div_mul_cancel (Rat.ne_of_gt hd)
    rwa [hc] at h1
  · intro h
    have hinv : 0 ≤ d⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hd)
    have h1 := Rat.mul_le_mul_of_nonneg_right h hinv
    rw [Rat.mul_assoc, Rat.mul_inv_cancel d (Rat.ne_of_gt hd), Rat.mul_one] at h1
    exact h1

theorem sharp_eq_four_old (n0 a : Rat) :
    K1starSharp n0 a = 4 * K1starOld n0 a := by
  unfold K1starSharp K1starOld
  grind

theorem old_threshold_iff {n0 K1 a : Rat} (_hn0 : 0 < n0) (ha : 1 + a > 0) :
    oldNum n0 K1 a ≤ 0 ↔ K1 ≤ K1starOld n0 a := by
  unfold oldNum K1starOld
  have hden : 0 < 16 * (1 + a) :=
    Rat.mul_pos (by decide : (0 : Rat) < 16) ha
  constructor
  · intro h
    have h' : 16 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    have h'' : K1 * (16 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by grind
    exact (rat_le_div_iff (x := K1) (y := n0 * (1 - a) ^ 2)
      (d := 16 * (1 + a)) hden).mpr h''
  · intro h
    have h' : K1 * (16 * (1 + a)) ≤ n0 * (1 - a) ^ 2 :=
      (rat_le_div_iff (x := K1) (y := n0 * (1 - a) ^ 2)
        (d := 16 * (1 + a)) hden).mp h
    grind

theorem sharp_threshold_iff {n0 K1 a : Rat} (_hn0 : 0 < n0) (ha : 1 + a > 0) :
    sharpNum n0 K1 a ≤ 0 ↔ K1 ≤ K1starSharp n0 a := by
  unfold sharpNum K1starSharp
  have hden : 0 < 4 * (1 + a) :=
    Rat.mul_pos (by decide : (0 : Rat) < 4) ha
  constructor
  · intro h
    have h' : 4 * (1 + a) * K1 ≤ n0 * (1 - a) ^ 2 := by grind
    have h'' : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by grind
    exact (rat_le_div_iff (x := K1) (y := n0 * (1 - a) ^ 2)
      (d := 4 * (1 + a)) hden).mpr h''
  · intro h
    have h' : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 :=
      (rat_le_div_iff (x := K1) (y := n0 * (1 - a) ^ 2)
        (d := 4 * (1 + a)) hden).mp h
    grind

/-- Exact derivative identity at the boundary `m = 1-a`, `u = 2`:
`sharpNum = 2 n0 (1-a)^2 *(-1/2 + 2 K1 (1+a)/(n0 (1-a)^2))`. -/
theorem sharpNum_deriv_identity {n0 K1 a : Rat} (hn0 : n0 ≠ 0) (ha : 1 - a ≠ 0) :
    sharpNum n0 K1 a =
      2 * n0 * (1 - a) ^ 2 *
        (-(1 / 2) + 2 * K1 * (1 + a) / (n0 * (1 - a) ^ 2)) := by
  unfold sharpNum
  grind

/-- The sharp `/4` threshold is exactly four times the old `/16` threshold;
for `0 ≤ n0`, `1 + a > 0` the old sufficient threshold is therefore weaker. -/
theorem sharp_threshold_four_times_old (n0 : Rat) (a : Rat)
    (hn0 : 0 ≤ n0) (hn : 0 < 1 + a) :
    K1starSharp n0 a = 4 * K1starOld n0 a ∧
      K1starOld n0 a ≤ K1starSharp n0 a := by
  have h4 := sharp_eq_four_old n0 a
  constructor
  · exact h4
  · rw [h4]
    have hden : 0 < 16 * (1 + a) :=
      Rat.mul_pos (by decide : (0 : Rat) < 16) hn
    have hsq : 0 ≤ (1 - a) ^ 2 := rat_sq_nonneg (1 - a)
    have hnum : 0 ≤ n0 * (1 - a) ^ 2 := Rat.mul_nonneg hn0 hsq
    have hdiv : 0 ≤ (n0 * (1 - a) ^ 2) / (16 * (1 + a)) := by
      rw [Rat.div_def]
      exact Rat.mul_nonneg hnum (Rat.le_of_lt (Rat.inv_pos.mpr hden))
    have h3 : 0 ≤ 3 * ((n0 * (1 - a) ^ 2) / (16 * (1 + a))) :=
      Rat.mul_nonneg (by decide : (0 : Rat) ≤ 3) hdiv
    have hEq : 4 * (n0 * (1 - a) ^ 2 / (16 * (1 + a))) -
        n0 * (1 - a) ^ 2 / (16 * (1 + a)) =
        3 * (n0 * (1 - a) ^ 2 / (16 * (1 + a))) := by grind
    unfold K1starOld
    grind

/-- **Certified counterexample**: at `n0 = 2, a = 0, K1 = 1/4`, the old `/16`
criterion fails (`oldNum = 2 > 0`) while the sharp `/4` criterion holds
(`sharpNum = -1 < 0`).  Thus the old `/16` threshold in W37_377 is not exact;
it underestimates the boundary-dominance threshold by a factor 4. -/
theorem old_threshold_not_exact :
    oldNum 2 (1 / 4) 0 = 2 ∧ sharpNum 2 (1 / 4) 0 = -1 ∧
      K1starOld 2 0 = 1 / 8 ∧ K1starSharp 2 0 = 1 / 2 ∧
      (oldNum 2 (1 / 4) 0 ≤ 0 ↔ False) ∧
      (sharpNum 2 (1 / 4) 0 ≤ 0 ↔ True) := by
  unfold oldNum sharpNum K1starOld K1starSharp
  grind

/-! ## III. Exact inherited `beta^16` / area-16 / cost-16 arithmetic -/

theorem beta16_decomposition :
    (-4103867 : Rat) / 11415217766400 + 161 / 2717908992 =
      -3427667 / 11415217766400 := by
  grind

theorem area16_amplitude_sum :
    (7160 : Rat) / 32768 + 3136 / 8192 + 6272 / 2048 = 15007 / 4096 := by
  grind

theorem area16_clog_numerator : 2 * 16 * 240112 = (7683584 : Int) := by
  decide

theorem cost16_bulk_numerator :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584) =
      -8350288 := by
  decide

theorem cost16_total_numerator :
    (-8350288 : Int) + (-11520) + (-10752) = -8372560 := by
  decide

theorem cost16_chain :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584) +
      (-11520) + (-10752) = -8372560 := by
  decide

end YM.W38_387
