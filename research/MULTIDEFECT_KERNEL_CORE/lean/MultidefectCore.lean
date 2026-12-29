import Init
import Data

/-!
# MultidefectCore

Independent Proof/Breach 2 (P2) kernel core for C23-L2:
the finite rational/algebraic core of the earlier report multi-defect fractional
Fano cover catalogue (`the working archive/earlier report/REPORT.md`, Theorems 1-2 and the
sharpness/gain/S3-S2 slices).

`import Init` only; no Mathlib, no `sorry`, no custom `axiom`,
no `native_decide`; every theorem is kernel-checked.  This is a finite
centre-graded algebra statement, not an actual 4D SU(2) Wilson theorem.
-/

namespace YM.MultidefectCore

set_option maxRecDepth 1000000

/-! ## Basic Z_2^3 Walsh dictionary (independent copy of standard definitions) -/

def bit (n i : Nat) : Nat := (n / 2 ^ i) % 2

def dotN (k e : Nat) : Nat :=
  (bit k 0 * bit e 0 + bit k 1 * bit e 1 + bit k 2 * bit e 2) % 2

def chi (e k : Nat) : Rat := if dotN k e = 0 then (1 : Rat) else (-1 : Rat)

def sum8 (f : Nat → Rat) : Rat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

def sum7 (f : Nat → Rat) : Rat :=
  f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

def ind (b : Bool) : Rat := if b then 1 else 0

def IsProb (p : Nat → Rat) : Prop :=
  (∀ e, e < 8 → 0 ≤ p e) ∧ sum8 p = 1

def pflux (p : Nat → Rat) : Rat :=
  sum8 (fun e => ind (e != 0) * p e)

/-- Twist defect `d_k = 2 sum_{e: k.e=1} p_e`. -/
def d (p : Nat → Rat) (k : Nat) : Rat :=
  2 * sum8 (fun e => ind (dotN k e == 1) * p e)

/-! ## Catalogue checks for the 64 fractional Fano covers (weights scaled by 8) -/

def wAt (w : List Nat) (k : Nat) : Nat := w.getD (k - 1) 0

def coverLHS8 (w : List Nat) (e : Nat) : Nat :=
  (if dotN 1 e == 1 then wAt w 1 else 0) +
  (if dotN 2 e == 1 then wAt w 2 else 0) +
  (if dotN 3 e == 1 then wAt w 3 else 0) +
  (if dotN 4 e == 1 then wAt w 4 else 0) +
  (if dotN 5 e == 1 then wAt w 5 else 0) +
  (if dotN 6 e == 1 then wAt w 6 else 0) +
  (if dotN 7 e == 1 then wAt w 7 else 0)

def isCover8 (w : List Nat) : Bool :=
  (decide (w.length = 7) &&
   (List.range 7).all (fun i => decide (w.getD i 0 ≤ 4))) &&
  (List.range 8).all (fun e => decide (e = 0) || decide (4 ≤ coverLHS8 w e))

def sumW (w : List Nat) : Nat :=
  wAt w 1 + wAt w 2 + wAt w 3 + wAt w 4 + wAt w 5 + wAt w 6 + wAt w 7

def suppSize (w : List Nat) : Nat :=
  (if wAt w 1 > 0 then 1 else 0) + (if wAt w 2 > 0 then 1 else 0) +
  (if wAt w 3 > 0 then 1 else 0) + (if wAt w 4 > 0 then 1 else 0) +
  (if wAt w 5 > 0 then 1 else 0) + (if wAt w 6 > 0 then 1 else 0) +
  (if wAt w 7 > 0 then 1 else 0)

def countIf (pred : List Nat → Bool) (l : List (List Nat)) : Nat :=
  (l.filter pred).length

def catalogueBasicCheck : Bool :=
  catalogue8.length == 64 &&
  decide catalogue8.Nodup &&
  catalogue8.all isCover8

theorem catalogueBasic_true : catalogueBasicCheck = true := by decide +kernel

theorem catalogue_length : catalogue8.length = 64 := by
  have h := catalogueBasic_true
  simp only [catalogueBasicCheck, Bool.and_eq_true] at h
  exact beq_iff_eq.mp h.1.1

theorem catalogue_nodup : catalogue8.Nodup := by
  have h := catalogueBasic_true
  simp only [catalogueBasicCheck, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1.2

theorem catalogue_all_isCover : catalogue8.all isCover8 = true := by
  have h := catalogueBasic_true
  simp only [catalogueBasicCheck, Bool.and_eq_true] at h
  exact h.2

theorem catalogue_isCover {w : List Nat} (hw : w ∈ catalogue8) : isCover8 w = true :=
  (List.all_eq_true.mp catalogue_all_isCover) w hw

/-- Sum histogram: 1 uniform (sum 7), 7 caps (sum 8), 28 line-plus-point (sum 10),
28 bases (sum 12), in eighths. -/
theorem count_sum_7 : countIf (fun w => sumW w == 7) catalogue8 = 1 := by decide +kernel
theorem count_sum_8 : countIf (fun w => sumW w == 8) catalogue8 = 7 := by decide +kernel
theorem count_sum_10 : countIf (fun w => sumW w == 10) catalogue8 = 28 := by decide +kernel
theorem count_sum_12 : countIf (fun w => sumW w == 12) catalogue8 = 28 := by decide +kernel
theorem count_supp_7 : countIf (fun w => suppSize w == 7) catalogue8 = 1 := by decide +kernel
theorem count_supp_4 : countIf (fun w => suppSize w == 4) catalogue8 = 35 := by decide +kernel
theorem count_supp_3 : countIf (fun w => suppSize w == 3) catalogue8 = 28 := by decide +kernel

theorem catalogue_sum_histogram :
    countIf (fun w => sumW w == 7) catalogue8 = 1 ∧
    countIf (fun w => sumW w == 8) catalogue8 = 7 ∧
    countIf (fun w => sumW w == 10) catalogue8 = 28 ∧
    countIf (fun w => sumW w == 12) catalogue8 = 28 :=
  ⟨count_sum_7, count_sum_8, count_sum_10, count_sum_12⟩

theorem catalogue_support_histogram :
    countIf (fun w => suppSize w == 7) catalogue8 = 1 ∧
    countIf (fun w => suppSize w == 4) catalogue8 = 35 ∧
    countIf (fun w => suppSize w == 3) catalogue8 = 28 :=
  ⟨count_supp_7, count_supp_4, count_supp_3⟩

def catalogueOrbitCheck : Bool :=
  orbitLists8.map List.length == [1, 7, 28, 28] &&
  orbitLists8.all (fun o => decide o.Nodup &&
    o.all (fun w => catalogue8.any (fun v => v == w))) &&
  decide orbitLists8.flatten.Nodup &&
  orbitLists8.flatten.length == 64

theorem catalogue_orbit_sizes : orbitLists8.map List.length = [1, 7, 28, 28] := by decide +kernel

theorem catalogueOrbitCheck_true : catalogueOrbitCheck = true := by decide +kernel

/-! ## Rational weight, cover inequality and multi-defect frontier -/

def wRat (w : List Nat) (k : Nat) : Rat :=
  ind (decide (1 ≤ k) && decide (k ≤ 7)) * ((wAt w k : Nat) : Rat) / 8

def dualLHS (w : List Nat) (e : Nat) : Rat :=
  sum8 (fun k => ind (dotN k e == 1) * wRat w k)

theorem lt8_cases {n : Nat} (h : n < 8) :
    n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by omega

theorem range_all_true {p : Nat → Bool} {n i : Nat}
    (h : (List.range n).all p = true) (hi : i < n) : p i = true := by
  have hmem : i ∈ List.range n := List.mem_range.mpr hi
  exact (List.all_eq_true.mp h) i hmem

theorem dualLHS_zero (w : List Nat) : dualLHS w 0 = 0 := by
  simp [dualLHS, sum8, wRat, ind, dotN, bit]
  grind

theorem dualLHS_eq_coverLHS8_div4 (w : List Nat) (e : Nat) (he : e < 8) (he0 : e ≠ 0) :
    2 * dualLHS w e = (coverLHS8 w e : Rat) / 4 := by
  rcases lt8_cases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first | omega | (
      simp [dualLHS, coverLHS8, wRat, wAt, sum8, ind, dotN, bit]
      grind)

theorem cover_dual_of_isCover {w : List Nat} (h : isCover8 w = true)
    {e : Nat} (he : e < 8) (he0 : e ≠ 0) : 1 ≤ 2 * dualLHS w e := by
  simp only [isCover8, Bool.and_eq_true] at h
  have h3 := range_all_true h.2 he
  have hne : (decide (e = 0)) = false := by simp [he0]
  rw [hne] at h3
  simp at h3
  have h4 : 4 ≤ coverLHS8 w e := h3
  rw [dualLHS_eq_coverLHS8_div4 w e he he0]
  have h4r : (4 : Rat) ≤ (coverLHS8 w e : Nat) := by exact_mod_cast h4
  simp only [Rat.div_def]
  grind

theorem sum8_congr {f g : Nat → Rat} (h : ∀ i, i < 8 → f i = g i) :
    sum8 f = sum8 g := by
  simp only [sum8]
  rw [h 0 (by decide), h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 5 (by decide), h 6 (by decide), h 7 (by decide)]

theorem sum8_mono {f g : Nat → Rat} (h : ∀ i, i < 8 → f i ≤ g i) : sum8 f ≤ sum8 g := by
  have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide)
  have h3 := h 3 (by decide); have h4 := h 4 (by decide); have h5 := h 5 (by decide)
  have h6 := h 6 (by decide); have h7 := h 7 (by decide)
  simp only [sum8]
  grind

/-- Exact rational cover inequality: every catalogue cover `w` bounds `p_flux`
by `sum_k w_k d_k` for every nonnegative sector data. -/
theorem cover_bound (w : List Nat) (hcov : isCover8 w = true)
    (p : Nat → Rat) (hp0 : ∀ e, e < 8 → 0 ≤ p e) :
    pflux p ≤ sum8 (fun k => wRat w k * d p k) := by
  have hterm : ∀ e, e < 8 → ind (e != 0) * p e ≤ p e * (2 * dualLHS w e) := by
    intro e he
    by_cases he0 : e = 0
    · subst he0
      rw [dualLHS_zero]
      simp [ind]
    · have h1 := cover_dual_of_isCover hcov he he0
      have hp := hp0 e he
      have hmul := Rat.mul_le_mul_of_nonneg_left h1 hp
      have hind : ind (e != 0) = 1 := by simp [ind, he0]
      rw [hind, Rat.one_mul]
      simpa [Rat.mul_comm] using hmul
  have hA : pflux p ≤ sum8 (fun e => p e * (2 * dualLHS w e)) := by
    apply sum8_mono
    intro e he
    exact hterm e he
  have hswap : sum8 (fun e => p e * (2 * dualLHS w e))
      = sum8 (fun k => wRat w k * d p k) := by
    simp only [sum8, dualLHS, d, wRat, ind, dotN, bit]
    grind
  calc pflux p ≤ sum8 (fun e => p e * (2 * dualLHS w e)) := hA
    _ = sum8 (fun k => wRat w k * d p k) := hswap

/-- Unconditional cover inequality for every one of the 64 catalogue covers. -/
theorem catalogue_cover_bound {w : List Nat} (hw : w ∈ catalogue8)
    (p : Nat → Rat) (hp0 : ∀ e, e < 8 → 0 ≤ p e) :
    pflux p ≤ sum8 (fun k => wRat w k * d p k) :=
  cover_bound w (catalogue_isCover hw) p hp0

/-! ## Exact non-uniform gain: tau_all = 1e-5 vs uniform K_7 max eps = 8.75e-3 -/

def epsGainNum (k : Nat) : Nat := if k = 1 then 1000 else if 1 ≤ k ∧ k ≤ 7 then 1 else 0

def epsGain (k : Nat) : Rat := (epsGainNum k : Rat) / 100000

def score (w : List Nat) (eps : Nat → Rat) : Rat :=
  sum8 (fun k => wRat w k * eps k)

def scoreGain8 (w : List Nat) : Nat :=
  wAt w 1 * epsGainNum 1 + wAt w 2 * epsGainNum 2 + wAt w 3 * epsGainNum 3 +
  wAt w 4 * epsGainNum 4 + wAt w 5 * epsGainNum 5 + wAt w 6 * epsGainNum 6 +
  wAt w 7 * epsGainNum 7

theorem scoreGain_eq (w : List Nat) : score w epsGain = (scoreGain8 w : Rat) / 800000 := by
  simp only [score, epsGain, epsGainNum, scoreGain8, wRat, wAt, sum8, ind]
  grind

def gainMinCheck : Bool :=
  catalogue8.all (fun w => decide (8 ≤ scoreGain8 w))

theorem gainMinCheck_true : gainMinCheck = true := by decide +kernel

theorem gain_all_covers_ge {w : List Nat} (hw : w ∈ catalogue8) :
    (1 : Rat) / 100000 ≤ score w epsGain := by
  have hbool := (List.all_eq_true.mp gainMinCheck_true) w hw
  have hnat : 8 ≤ scoreGain8 w := of_decide_eq_true hbool
  rw [scoreGain_eq]
  have h8 : (8 : Rat) ≤ (scoreGain8 w : Rat) := by exact_mod_cast hnat
  simp only [Rat.div_def]
  grind

theorem scoreGain8_cap : scoreGain8 [0, 0, 0, 2, 2, 2, 2] = 8 := by decide

theorem gain_min_attained_cap :
    score [0, 0, 0, 2, 2, 2, 2] epsGain = (1 : Rat) / 100000 := by
  rw [scoreGain_eq, scoreGain8_cap]
  simp only [Rat.div_def]; grind

theorem uniform_rule_value : ((7 : Rat) / 8) * (1 / 100) = 7 / 800 := by
  simp only [Rat.div_def]; grind

theorem gain_ratio_875 : ((7 : Rat) / 800) / (1 / 100000) = 875 := by
  simp only [Rat.div_def]; grind

/-- The rational surrogate `delta_q = 122077763383771/10^18` for `exp(1/8192)-1`. -/
theorem surrogate_multidefect_certifies :
    (1 : Rat) / 100000 ≤ deltaProxy / (1 + deltaProxy) := by
  unfold deltaProxy
  simp only [Rat.div_def]
  grind

theorem surrogate_uniform_rule_fails :
    deltaProxy / (1 + deltaProxy) < (7 : Rat) / 800 := by
  unfold deltaProxy
  simp only [Rat.div_def]
  grind

/-- Division-free threshold criterion in the linear variables `(z, p_flux)`. -/
theorem frontier_threshold (z A delta pflux : Rat)
    (_hAδ : A ≤ delta) (hz : z ≤ A)
    (hp : (1 + delta) * pflux ≤ delta - A) :
    z + (1 + delta) * pflux ≤ delta := by
  grind

/-- At `A = 0`, the multi-defect value `1e-5` certifies `X <= c` for the rational
surrogate while the uniform all-7 rule `7/800` fails. -/
theorem nonuniform_gain_threshold_separation :
    (1 + deltaProxy) * ((1 : Rat) / 100000) ≤ deltaProxy ∧
    ¬ ((1 + deltaProxy) * ((7 : Rat) / 800) ≤ deltaProxy) := by
  unfold deltaProxy
  simp only [Rat.div_def]
  constructor <;> grind

/-! ## Sharpness boundary algebra and kernel construction (symbolic) -/

/-- Exact boundary trace identity: if `p_flux = (delta-A)/(1+delta)` and
`Z = (1+A)/(1-p_flux)` with nonzero denominators, then `Z = 1+delta`. -/
theorem boundary_Z_identity (A delta pflux Z : Rat)
    (hδ : 1 + delta ≠ 0) (hA : 1 + A ≠ 0)
    (hp : pflux = (delta - A) / (1 + delta))
    (hZ : Z = (1 + A) / (1 - pflux)) :
    Z = 1 + delta := by
  rw [hZ, hp]
  simp only [Rat.div_def] at *
  grind

/-- Symbolic group-circulant kernel entry for a sector probability `p` and
zero-flux weight `p0`: `kappa(g) = (p0 + sum_{e != 0} p_e chi_e(g))/(8 p0)`. -/
def kernelKappa (p : Nat → Rat) (p0 : Rat) (g : Nat) : Rat :=
  (p0 + sum8 (fun e => ind (e != 0) * p e * chi e g)) / (8 * p0)

/-- Exact row-sum identity for the group-circulant kernel: every row sums to 1
(zero modes cancel by character orthogonality). -/
theorem kernelKappa_row_sum (p : Nat → Rat) (p0 : Rat) (hp0 : p0 ≠ 0) :
    sum8 (fun g => kernelKappa p p0 g) = 1 := by
  simp only [kernelKappa, sum8, chi, ind, dotN, bit]
  simp only [Rat.div_def]
  grind

/-- Trace identity: for a probability vector with `p0 = p 0`, the 8x8 symmetric
group-circulant kernel has trace `8 * kappa(0) = 1/p0`. -/
theorem kernelKappa_trace (p : Nat → Rat) (p0 : Rat)
    (hprob : sum8 p = 1) (hpzero : p 0 = p0) (hp0 : p0 ≠ 0) :
    8 * kernelKappa p p0 0 = 1 / p0 := by
  simp [kernelKappa, sum8, chi, ind, dotN, bit]
  simp [sum8] at hprob hpzero
  simp only [Rat.div_def]
  grind

/-- Twist-ratio identity of the group-circulant kernel:
`kappa(k)/kappa(0) = 1 - d_k(p)` (and `Tr(T_k K)/Tr K = kappa(k)/kappa(0)`). -/
theorem kernelKappa_ratio (p : Nat → Rat) (p0 : Rat)
    (hprob : sum8 p = 1) (hpzero : p 0 = p0) (hp0 : p0 ≠ 0)
    (k : Nat) (hk : k < 8) (hk0 : k ≠ 0) :
    kernelKappa p p0 k / kernelKappa p p0 0 = 1 - d p k := by
  have htr := kernelKappa_trace p p0 hprob hpzero hp0
  have hk0ne : kernelKappa p p0 0 ≠ 0 := by
    intro h
    rw [h, Rat.mul_zero] at htr
    simp only [Rat.div_def] at htr
    grind
  rcases lt8_cases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · contradiction
  all_goals (
    simp only [kernelKappa, d, sum8, chi, ind, dotN, bit]
    simp only [sum8] at hprob hpzero
    simp only [Rat.div_def] at *
    grind)

/-! ## Shape-saturated S3 (cubic) and S2 (rectangular) slices -/

def sum3 (y : List Nat) : Nat := y.getD 0 0 + y.getD 1 0 + y.getD 2 0
def sum5 (y : List Nat) : Nat :=
  y.getD 0 0 + y.getD 1 0 + y.getD 2 0 + y.getD 3 0 + y.getD 4 0

/-- S3 cover feasibility in scaled variables `y = y8/8`:
`y1+2y2+3y3 >= 24`, `y1+y2 >= 12`, `y1+y3 >= 8`. -/
def s3Feas (y : List Nat) : Bool :=
  decide (12 ≤ y.getD 0 0 + 2 * y.getD 1 0 + 3 * y.getD 2 0) &&
  decide (6 ≤ y.getD 0 0 + y.getD 1 0) &&
  decide (4 ≤ y.getD 0 0 + y.getD 2 0)

/-- S2 cover feasibility in scaled variables `y = y8/8`:
row matrix `[[2,0,2,0,2],[0,1,1,2,2],[2,1,1,2,0],[0,2,2,0,0],[2,2,0,0,2]]`. -/
def s2Feas (y : List Nat) : Bool :=
  decide (4 ≤ y.getD 0 0 + y.getD 2 0 + y.getD 4 0) &&
  decide (8 ≤ y.getD 1 0 + y.getD 2 0 + 2 * y.getD 3 0 + 2 * y.getD 4 0) &&
  decide (8 ≤ 2 * y.getD 0 0 + y.getD 1 0 + y.getD 2 0 + 2 * y.getD 3 0) &&
  decide (4 ≤ y.getD 1 0 + y.getD 2 0) &&
  decide (4 ≤ y.getD 0 0 + y.getD 1 0 + y.getD 4 0)

def s3Check : Bool :=
  s3Vertices8.length == 5 &&
  decide s3Vertices8.Nodup &&
  s3Vertices8.all s3Feas &&
  countIf (fun y => sum3 y == 12) s3Vertices8 == 1 &&
  countIf (fun y => sum3 y == 10) s3Vertices8 == 1 &&
  countIf (fun y => sum3 y == 8) s3Vertices8 == 2 &&
  countIf (fun y => sum3 y == 7) s3Vertices8 == 1

def s2Check : Bool :=
  s2Vertices8.length == 14 &&
  decide s2Vertices8.Nodup &&
  s2Vertices8.all s2Feas &&
  countIf (fun y => sum5 y == 12) s2Vertices8 == 4 &&
  countIf (fun y => sum5 y == 10) s2Vertices8 == 4 &&
  countIf (fun y => sum5 y == 8) s2Vertices8 == 5 &&
  countIf (fun y => sum5 y == 7) s2Vertices8 == 1

theorem s3Check_true : s3Check = true := by decide +kernel
theorem s2Check_true : s2Check = true := by decide +kernel

def supportSubset3 (mask : Nat) (y : List Nat) : Bool :=
  (bit mask 0 == 1 || y.getD 0 0 == 0) &&
  (bit mask 1 == 1 || y.getD 1 0 == 0) &&
  (bit mask 2 == 1 || y.getD 2 0 == 0)

def supportSubset5 (mask : Nat) (y : List Nat) : Bool :=
  (bit mask 0 == 1 || y.getD 0 0 == 0) &&
  (bit mask 1 == 1 || y.getD 1 0 == 0) &&
  (bit mask 2 == 1 || y.getD 2 0 == 0) &&
  (bit mask 3 == 1 || y.getD 3 0 == 0) &&
  (bit mask 4 == 1 || y.getD 4 0 == 0)

def minList (l : List Nat) : Nat := l.foldl Nat.min 1000

def kS3 (mask : Nat) : Nat :=
  minList ((s3Vertices8.filter (fun y => supportSubset3 mask y)).map sum3)
def blindS3 (mask : Nat) : Bool :=
  (s3Vertices8.filter (fun y => supportSubset3 mask y)).isEmpty

def kS2 (mask : Nat) : Nat :=
  minList ((s2Vertices8.filter (fun y => supportSubset5 mask y)).map sum5)
def blindS2 (mask : Nat) : Bool :=
  (s2Vertices8.filter (fun y => supportSubset5 mask y)).isEmpty

def masksFrom (n : Nat) : List Nat := (List.range n).map (fun i => i + 1)

def countMasksK (blind : Nat → Bool) (kf : Nat → Nat) (nmask target : Nat) : Nat :=
  ((masksFrom nmask).filter (fun m => !blind m && kf m == target)).length

def countMasksBlind (blind : Nat → Bool) (nmask : Nat) : Nat :=
  ((masksFrom nmask).filter (fun m => blind m)).length

def s3ProfileOk : Bool :=
  blindS3 2 && blindS3 4 &&
  kS3 1 == 12 && kS3 3 == 8 && kS3 5 == 8 && kS3 6 == 10 && kS3 7 == 7 &&
  countMasksBlind blindS3 7 == 2 &&
  countMasksK blindS3 kS3 7 12 == 1 &&
  countMasksK blindS3 kS3 7 10 == 1 &&
  countMasksK blindS3 kS3 7 8 == 2 &&
  countMasksK blindS3 kS3 7 7 == 1

def s2ProfileOk : Bool :=
  countMasksBlind blindS2 31 == 11 &&
  countMasksK blindS2 kS2 31 12 == 4 &&
  countMasksK blindS2 kS2 31 10 == 4 &&
  countMasksK blindS2 kS2 31 8 == 11 &&
  countMasksK blindS2 kS2 31 7 == 1 &&
  kS2 3 == 12 && kS2 5 == 12 && kS2 6 == 8 && kS2 18 == 12 && kS2 20 == 12

theorem s3ProfileOk_true : s3ProfileOk = true := by decide +kernel
theorem s2ProfileOk_true : s2ProfileOk = true := by decide +kernel

/-- Extract a named slice equality from a Bool profile proof. -/
theorem s3_K_all : kS3 7 = 7 ∧ kS3 1 = 12 ∧ kS3 6 = 10 := by
  decide +kernel

theorem s2_K_pairs :
    kS2 3 = 12 ∧ kS2 5 = 12 ∧ kS2 6 = 8 ∧ kS2 18 = 12 ∧ kS2 20 = 12 := by
  decide +kernel

end YM.MultidefectCore
