import Init

/-!
# C23CoverCore

Formalization/Reproducibility 1 (F1) for Campaign C23
("Certification, Lean, and statement-fidelity closure").

Standalone Lean 4.37.0-rc2 core (`import Init` only; no Mathlib; no `sorry`;
no custom `axiom`; no `native_decide`; no `unsafe`).

This file formalizes the exact rational/algebraic skeleton of the C23
certification ledger and a kernel-checked finite certificate for the
fractional Fano cover catalogue and shape-slice cover lists.

Scope: exact rational identities/inequalities, finite integer enumeration, and
finite cover-catalogue arithmetic only. Transcendental constants (`delta`,
`Phi_MAC`, `Phi_*`, roots) are NOT formalized here; they are covered by exact
Python dyadic certificates. Nothing here is an actual 4D SU(2) Wilson theorem;
all actual-Wilson statements remain OPEN.
-/

namespace YM.C23Cover

/-! ## 0. Rational square helper -/

theorem rat_sq_mul (a : Rat) : a ^ 2 = a * a := by
  rw [Rat.pow_succ]
  simp

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rw [rat_sq_mul]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

/-! ## A. Sharp `/4` Gram threshold and superseded lossy `/16` value -/

def K1star (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))
def K1lossy (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

/-- At `(n0,a)=(2,0)` the sharp `/4` threshold is `1/2`, four times the old `/16` value `1/8`. -/
theorem sharp_threshold_at_2_0 : K1star 2 0 = (1 : Rat) / 2 := by
  unfold K1star
  simp only [Rat.div_def]
  grind

theorem lossy_threshold_at_2_0 : K1lossy 2 0 = (1 : Rat) / 8 := by
  unfold K1lossy
  simp only [Rat.div_def]
  grind

theorem sharp_threshold_four_times_lossy :
    K1star 2 0 = 4 * K1lossy 2 0 := by
  unfold K1star K1lossy
  simp only [Rat.div_def]
  grind

theorem lossy_misclassifies_boundary : K1lossy 2 0 ≠ K1star 2 0 := by
  rw [lossy_threshold_at_2_0, sharp_threshold_at_2_0]
  simp only [Rat.div_def]
  grind

/-! ## B. Collapsed seam row sums and Krawtchouk trace -/

def Wactual (n : Rat) : Rat := 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97
def Rw (n : Rat) : Rat := 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15

/-- Exact seam difference identity `W_actual - 16 R_w = 72 n^2 - 200 n + 143`. -/
theorem seam_difference (n : Rat) :
    Wactual n - 16 * Rw n = 72 * n ^ 2 - 200 * n + 143 := by
  unfold Wactual Rw
  grind

/-- Completing the square: `72 n^2 - 200 n + 143 = 72 (n - 25/18)^2 + 37/9`. -/
theorem seam_completed_square (n : Rat) :
    72 * n ^ 2 - 200 * n + 143 = 72 * (n - (25 : Rat) / 18) ^ 2 + (37 : Rat) / 9 := by
  simp only [Rat.div_def]
  grind

/-- The seam difference is strictly positive for every rational `n`. -/
theorem seam_difference_positive (n : Rat) :
    0 < Wactual n - 16 * Rw n := by
  rw [seam_difference, seam_completed_square]
  have hsq : (0 : Rat) ≤ (n - (25 : Rat) / 18) ^ 2 := rat_sq_nonneg _
  have hnonneg : (0 : Rat) ≤ 72 * (n - (25 : Rat) / 18) ^ 2 :=
    Rat.mul_nonneg (by decide : (0 : Rat) ≤ 72) hsq
  have hpos : (0 : Rat) < (37 : Rat) / 9 := by
    simp only [Rat.div_def]
    grind
  grind

/-- Row-sum table `W_actual(2,4,6,8,10) = (47,1535,7439,20831,44783)`. -/
theorem seam_row_values :
    Wactual 2 = 47 ∧ Wactual 4 = 1535 ∧ Wactual 6 = 7439 ∧
    Wactual 8 = 20831 ∧ Wactual 10 = 44783 := by
  unfold Wactual
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem Rw_4 : Rw 4 = (65 : Rat) := by
  unfold Rw
  grind

theorem seam_trace_at_4 : 16 * Rw 4 = (1040 : Rat) := by
  rw [Rw_4]
  grind

/-- Krawtchouk-weighted eigenvalues at `n'=4`: `1535 - 4*91 - 6*25 + 4*5 - 1 = 1040`. -/
theorem krawtchouk_trace_at_4 :
    (1535 : Int) + 4 * (-91) + 6 * (-25) + 4 * 5 + (-1) = 1040 := by
  decide

/-- Corrected strict inequality: the row sum at `n'=4` is `1535`, strictly above the
collapsed trace `1040`; in particular the two are not equal. -/
theorem seam_row_4_gt_trace :
    Wactual 4 = 1535 ∧ 16 * Rw 4 = 1040 ∧ 16 * Rw 4 < Wactual 4 := by
  have h1 : Wactual 4 = 1535 := seam_row_values.2.1
  have h2 : 16 * Rw 4 = 1040 := seam_trace_at_4
  rw [h1, h2]
  decide

theorem seam_row_4_ne_trace : Wactual 4 ≠ 16 * Rw 4 := by
  have h1 : Wactual 4 = 1535 := seam_row_values.2.1
  have h2 : 16 * Rw 4 = 1040 := seam_trace_at_4
  rw [h1, h2]
  decide

/-! ## C. Product-Gaussian pair-certificate algebra -/

/-- The explicit numerator certificate for the product-Gaussian pair algebra: for `x,y >= 0` and `c >= 1`,
`(x-y)^2 + (c-1)[c(x+y)+x^2+y^2] >= 0`. -/
theorem pair_certificate_nonneg (x y c : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : 1 ≤ c) :
    0 ≤ (x - y) ^ 2 + (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) := by
  have hxy : (0 : Rat) ≤ x + y := Rat.add_nonneg hx hy
  have hsq1 : (0 : Rat) ≤ x ^ 2 := rat_sq_nonneg x
  have hsq2 : (0 : Rat) ≤ y ^ 2 := rat_sq_nonneg y
  have hc0 : (0 : Rat) ≤ c * (x + y) + x ^ 2 + y ^ 2 := by
    have hcx : (0 : Rat) ≤ c * (x + y) :=
      Rat.mul_nonneg (by grind) hxy
    exact Rat.add_nonneg (Rat.add_nonneg hcx hsq1) hsq2
  have hdiff : (0 : Rat) ≤ (x - y) ^ 2 := rat_sq_nonneg (x - y)
  have hc1 : (0 : Rat) ≤ c - 1 := by grind
  have hprod : (0 : Rat) ≤ (c - 1) * (c * (x + y) + x ^ 2 + y ^ 2) :=
    Rat.mul_nonneg hc1 hc0
  exact Rat.add_nonneg hdiff hprod

/-- Sharp aligned transverse ratio at `n'=4`: new `C=1` gives `1/11`, old `C=2` gives `1/9`. -/
theorem aligned_ratio_4 :
    (2 : Rat) * (1 - 2 / 4) ^ 2 / (3 + 10 / 4) = 1 / 11 ∧
    (2 : Rat) * (1 - 2 / 4) ^ 2 / (1 + 14 / 4) = 1 / 9 ∧
    (1 : Rat) / 9 > 1 / 11 := by
  simp only [Rat.div_def]
  grind

/-- Aligned ratios at `n'=6,8`: `4/21` and `9/34`. -/
theorem aligned_ratios_6_8 :
    (2 : Rat) * (1 - 2 / 6) ^ 2 / (3 + 10 / 6) = 4 / 21 ∧
    (2 : Rat) * (1 - 2 / 8) ^ 2 / (3 + 10 / 8) = 9 / 34 := by
  simp only [Rat.div_def]
  grind

/-! ## D. Exact `beta^16` split, area-16 distribution, and Borel ledger -/

/-- The exact `beta^16` split: all-half plus mixed term. -/
theorem beta16_split :
    (-4103867 : Rat) / 11415217766400 + (161 : Rat) / 2717908992
      = (-3427667 : Rat) / 11415217766400 := by
  simp only [Rat.div_def]
  grind

/-- Area-16 amplitude sum `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096`. -/
theorem area16_sum :
    (7160 : Rat) / 32768 + (3136 : Rat) / 8192 + (6272 : Rat) / 2048
      = (15007 : Rat) / 4096 := by
  simp only [Rat.div_def]
  grind

/-- The area-16 support counts sum to `16568` and support-weight sum to `15007/4096`. -/
theorem area16_support_count :
    (7160 : Int) + 3136 + 6272 = 16568 := by
  decide

/-- Borel `t=2` leading-log cumulative numerator through cost 16: `-8372560`. -/
theorem borel_cumulative_16 :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584)
      + (-11520) + (-10752) = -8372560 := by
  decide

/-- Area-only cumulative numerator `-8350288`. -/
theorem borel_area_cumulative :
    (-16 : Int) + (-512) + (-13440) + (-14784) + (-637952) + (-7683584)
      = -8350288 := by
  decide

/-- The `(1/16)^4` vs `1/16384` denominator erratum. -/
theorem sixteenth_power_ne :
    ((1 : Rat) / 16) ^ 4 = 1 / 65536 ∧ ((1 : Rat) / 16) ^ 4 ≠ 1 / 16384 := by
  simp only [Rat.div_def]
  constructor <;> grind

/-! ## E. All-`K` shifted dyadic tower calibration -/

/-- Shifted tower factor at `(n0,K,M)=(2,1,1)` equals `3`. -/
theorem tower_calibration :
    (1 + (1 : Rat) / 2) ^ 1 * ((2 : Rat) * 2 ^ 1 / ((2 : Rat) * 2 ^ 1 - 2 * 1)) = 3 := by
  simp only [Rat.div_def]
  grind

/-- At `M=0` the shifted tower recovers `n0/(n0-2K)` (as a rational identity for `n0 ≠ 0`,
`n0 ≠ 2K`). -/
theorem tower_M0 (n0 K : Rat) (_hn0 : n0 ≠ 0) (_hden : n0 - 2 * K ≠ 0) :
    (1 + K / n0) ^ 0 * (n0 * 2 ^ 0 / (n0 * 2 ^ 0 - 2 * K)) = n0 / (n0 - 2 * K) := by
  simp

/-! ## F. Exact threshold-ladder and bridge rational identities -/

/-- Uniform `K=3/2` threshold ratio: `1 - delta / ((3/2)(1+delta)) = (3+delta)/(3(1+delta))`. -/
theorem ratio_K3_2 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((3 : Rat) / 2 * (1 + delta)) = (3 + delta) / (3 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=5/4` threshold ratio: `(5+delta)/(5(1+delta))`. -/
theorem ratio_K5_4 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((5 : Rat) / 4 * (1 + delta)) = (5 + delta) / (5 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=1` threshold ratio: `1/(1+delta)`. -/
theorem ratio_K1 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / (1 * (1 + delta)) = 1 / (1 + delta) := by
  simp only [Rat.div_def]
  grind

/-- Uniform `K=7/8` threshold ratio: `(7-delta)/(7(1+delta))`. -/
theorem ratio_K7_8 (delta : Rat) (h : 1 + delta ≠ 0) :
    (1 : Rat) - delta / ((7 : Rat) / 8 * (1 + delta)) = (7 - delta) / (7 * (1 + delta)) := by
  simp only [Rat.div_def]
  grind

/-- Bridge / two-box constants inherited from the certification ledger. -/
theorem two_box_margin : (0 : Rat) < 2 / 137 - 17 / 4097 := by
  simp only [Rat.div_def]
  grind

theorem two_box_margin_exact :
    (2 : Rat) / 137 - 17 / 4097 = (345 : Rat) / 33017 := by
  simp only [Rat.div_def]
  grind

theorem bridge_threshold_exact :
    (15 : Rat) * ((2 : Rat) / 2055) = (2 : Rat) / 137 := by
  simp only [Rat.div_def]
  grind

theorem cb1_budget_first :
    (2 : Rat) / 8192 - 1 / 4097 = (1 : Rat) / 16781312 := by
  simp only [Rat.div_def]
  grind

theorem cb1_budget_second :
    (2 : Rat) / 8192 - 3 / 8192 ^ 2 - 1 / 4097
      = (4093 : Rat) / 274945015808 := by
  simp only [Rat.div_def]
  grind

/-! ## G. Finite Fano-plane fractional cover catalogue (finite kernel certificate) -/

def pts : List Nat := [1, 2, 3, 4, 5, 6, 7]

def b0 (n : Nat) : Nat := n % 2
def b1 (n : Nat) : Nat := (n / 2) % 2
def b2 (n : Nat) : Nat := (n / 4) % 2

/-- `F_2^3` dot product on nonzero elements `1..7`. -/
def fdot (e k : Nat) : Nat := (b0 e * b0 k + b1 e * b1 k + b2 e * b2 k) % 2

def wAt (w : List Nat) (k : Nat) : Nat := w.getD (k - 1) 0

def coverSum (e : Nat) (w : List Nat) : Nat :=
  (pts.map (fun k => if fdot e k = 1 then wAt w k else 0)).sum

/-- A scaled-by-8 weight vector is a feasible fractional Fano cover iff every nonzero flux
constraint sums to at least `1/2`, i.e. at least `4` in scaled integers. -/
def feasible (w : List Nat) : Bool :=
  pts.all (fun e => decide (4 ≤ coverSum e w))

def vsum (w : List Nat) : Nat := w.sum

/-- The 7 Fano lines in the `F_2^3` model `{1,...,7}`. -/
def fanoLines : List (List Nat) :=
  [[1, 2, 3], [1, 4, 5], [1, 6, 7], [2, 4, 6], [2, 5, 7], [3, 4, 7], [3, 5, 6]]

def triples : List (List Nat) :=
  pts.flatMap (fun a => pts.flatMap (fun b => pts.flatMap (fun c =>
    if a < b ∧ b < c then [[a, b, c]] else ([] : List (List Nat)))))

/-- The 28 bases of `F_2^3`: all sorted 3-subsets that are not Fano lines. -/
def bases : List (List Nat) :=
  triples.filter (fun B => !(fanoLines.contains B))

/-- Scaled-by-8 weights: uniform `(1/8,...,1/8)`. -/
def unifVec : List Nat := pts.map (fun _ => 1)

/-- Scaled-by-8 weights: `1/4` on the 4-cap complement of a line. -/
def capVec (L : List Nat) : List Nat :=
  pts.map (fun k => if L.contains k then 0 else 2)

/-- Scaled-by-8 weights: `1/4` on line `L`, `1/2` on point `j` outside `L`. -/
def lpVec (L : List Nat) (j : Nat) : List Nat :=
  pts.map (fun k => if L.contains k then 2 else if k == j then 4 else 0)

/-- Scaled-by-8 weights: `1/2` on a basis `B`. -/
def basisVec (B : List Nat) : List Nat :=
  pts.map (fun k => if B.contains k then 4 else 0)

/-- The 64-entry fractional Fano cover catalogue (scaled by 8). -/
def cat : List (List Nat) :=
  [unifVec] ++ (fanoLines.map capVec)
  ++ (fanoLines.flatMap (fun L =>
        (pts.filter (fun j => !(L.contains j))).map (fun j => lpVec L j)))
  ++ (bases.map basisVec)

theorem fanoLines_length : fanoLines.length = 7 := by decide
theorem fanoLines_nodup : fanoLines.Nodup := by decide
theorem triples_length : triples.length = 35 := by decide
theorem bases_length : bases.length = 28 := by decide
theorem bases_nodup : bases.Nodup := by decide

theorem catalog_length : cat.length = 64 := by decide
theorem catalog_nodup : cat.Nodup := by decide
theorem catalog_all_feasible : cat.all feasible = true := by decide

/-- Orbit-size distribution by scaled cover sum: `1×7/8, 7×1, 28×5/4, 28×3/2`. -/
theorem catalog_sum_distribution :
    (cat.filter (fun w => vsum w == 7)).length = 1 ∧
    (cat.filter (fun w => vsum w == 8)).length = 7 ∧
    (cat.filter (fun w => vsum w == 10)).length = 28 ∧
    (cat.filter (fun w => vsum w == 12)).length = 28 := by decide

def inMask (mask k : Nat) : Bool := (mask / 2 ^ (k - 1)) % 2 == 1

def supported (w : List Nat) (mask : Nat) : Bool :=
  pts.all (fun k => (wAt w k == 0) || inMask mask k)

def minPos : List Nat → Nat
  | [] => 0
  | x :: xs => xs.foldl (fun acc y => if y < acc then y else acc) x

/-- Minimum scaled sum over catalogue covers supported in `mask`; `0` means no cover
(the blind / non-spanning case). -/
def kval (mask : Nat) : Nat :=
  minPos ((cat.filter (fun w => supported w mask)).map vsum)

def hasLine (S : List Nat) : Bool :=
  fanoLines.any (fun L => L.all (fun k => S.contains k))

/-- The 9-orbit `K_S` table as a function of subset size and Fano-line containment:
blind (0) for rank `< 3`; `12` for bases; `10` for 4-sets containing a line;
`8` for 4-caps, 5-sets and 6-sets; `7` for the full 7-set. -/
def expectedK (mask : Nat) : Nat :=
  let S := pts.filter (fun k => inMask mask k)
  if S.length ≤ 2 then 0
  else if S.length = 3 then (if fanoLines.contains S then 0 else 12)
  else if S.length = 4 then (if hasLine S then 10 else 8)
  else if S.length = 5 then 8
  else if S.length = 6 then 8
  else if S.length = 7 then 7
  else 0

set_option maxRecDepth 100000

/-- Kernel-checked 127-subset uniform-slice table: the catalogue minimum equals the
corrected 9-orbit `K_S` table for every nonempty subset of the 7 twists. -/
theorem ks_table_all_127 :
    (List.range 127).all (fun i => kval (i + 1) == expectedK (i + 1)) = true := by
  decide +kernel

theorem k_uniform_7 : kval 127 = 7 := by decide
theorem k_basis_11 : kval 11 = 12 := by decide

/-! ## H. Shape-saturated S3 cubic and S2 rectangle slice cover certificates -/

/-- S3 cubic symmetric cover vertices, scaled by 8: 5 vectors, sums `12,8,8,10,7`. -/
def s3Covers : List (List Nat) :=
  [[12, 0, 0], [4, 4, 0], [6, 0, 2], [0, 6, 4], [3, 3, 1]]

/-- S3 covering constraints from the exact `C3` coefficient matrix
`[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`, cleared to integer form `≥ 24, 24, 8`. -/
def s3Feasible (Y : List Nat) : Bool :=
  let y1 := Y.getD 0 0
  let y2 := Y.getD 1 0
  let y3 := Y.getD 2 0
  decide (2 * y1 + 4 * y2 + 6 * y3 ≥ 24 ∧
          4 * y1 + 4 * y2 ≥ 24 ∧
          2 * y1 + 2 * y3 ≥ 8)

theorem s3_cover_certificate :
    s3Covers.length = 5 ∧ s3Covers.Nodup ∧ s3Covers.all s3Feasible = true ∧
    (s3Covers.filter (fun Y => vsum Y == 12)).length = 1 ∧
    (s3Covers.filter (fun Y => vsum Y == 8)).length = 2 ∧
    (s3Covers.filter (fun Y => vsum Y == 10)).length = 1 ∧
    (s3Covers.filter (fun Y => vsum Y == 7)).length = 1 := by decide

/-- S2 rectangle symmetric cover vertices, scaled by 8 (14 vectors). -/
def s2Covers : List (List Nat) :=
  [[0, 0, 4, 2, 4], [0, 0, 8, 0, 4], [0, 2, 2, 2, 2], [0, 4, 0, 2, 4],
   [0, 4, 4, 0, 0], [0, 8, 0, 0, 4], [1, 2, 2, 1, 1], [2, 0, 4, 0, 2],
   [2, 2, 2, 2, 0], [2, 4, 0, 0, 2], [4, 0, 4, 2, 0], [4, 0, 8, 0, 0],
   [4, 4, 0, 2, 0], [4, 8, 0, 0, 0]]

/-- S2 covering constraints from the exact integer `C2` matrix, `Σ_j C[i][j] Y_j ≥ 8`. -/
def s2Feasible (Y : List Nat) : Bool :=
  let y1 := Y.getD 0 0
  let y2 := Y.getD 1 0
  let y3 := Y.getD 2 0
  let y4 := Y.getD 3 0
  let y5 := Y.getD 4 0
  decide ((2 * y1 + 2 * y3 + 2 * y5 ≥ 8) ∧
          (y2 + y3 + 2 * y4 + 2 * y5 ≥ 8) ∧
          (2 * y1 + y2 + y3 + 2 * y4 ≥ 8) ∧
          (2 * y2 + 2 * y3 ≥ 8) ∧
          (2 * y1 + 2 * y2 + 2 * y5 ≥ 8))

theorem s2_cover_certificate :
    s2Covers.length = 14 ∧ s2Covers.Nodup ∧ s2Covers.all s2Feasible = true ∧
    (s2Covers.filter (fun Y => vsum Y == 12)).length = 4 ∧
    (s2Covers.filter (fun Y => vsum Y == 10)).length = 4 ∧
    (s2Covers.filter (fun Y => vsum Y == 8)).length = 5 ∧
    (s2Covers.filter (fun Y => vsum Y == 7)).length = 1 := by decide

end YM.C23Cover
