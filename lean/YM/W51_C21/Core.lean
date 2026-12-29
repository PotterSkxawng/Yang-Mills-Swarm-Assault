import Init

/-!
# Machine-checked rational counterexample core for Campaign C21
# (Counterexample and obstruction sweep across report bridge lemmas)

This file formalizes the strongest exact rational/algebraic cores of the
counterexamples and obstructions recorded in the report campaigns C05, C08, C15
and C20, using core Lean 4 only (`import Init`, no Mathlib, no `sorry`, no new
axioms, no `native_decide`):

* C05 weighted coherence (earlier report):
  - 8-edge vertex star: `L = 2/(n'+8)`, `R_w = 2n'/(n'+8)`; Lemma L
    (`L <= 1/n'`) fails exactly for `n' > 8`, with explicit witness `n'=10`
    (`L=1/9 > 1/10`), equality at `n'=8`, table values at `n'=4,6,8,10,12`,
    `R_w < 2` for all finite `n'` and `sup_n' R_w = 2` (rational supremum,
    not attained) -- the exact `K_W >= 2` lower bound.
  - corrected 4-star law and the exact `-n'^3/4` erratum at `n'=4`
    (`R_coh=1044495/16399`, `R_w=1044495/1572608`).
  - dense reflection-positive common-mode witness `R_coh = 3N(N-V)/(3N-V)`
    at `(N,V)=(16,1)`: `720/47`.
  - Wilson `V_2` channel arithmetic: `R_coh^(2)/n'^3 = 25/28` at `n'=4`,
    `q_2(4)=5/896`, and `q_2(n') < 1/64` with exact deficit identity.

* C08 layered sign-character separator (earlier report): exact finite-sum posterior
  `E[delta_out^2]` for `K = M-n` non-hit lines, grouped by the number `p` of
  `+` signs.  The `|T|=1` probe is `m^2 E[delta_out^2]`: exact values
  `1/10` (`(M,n)=(4,2)`), `31/205` (`(6,2)`), `5471/29930` (`(8,2)`),
  `29/224` (`(4,1)`) at `m=1/2`; the inherited `m^4=1/16` bound is refuted by
  `1/10 > 1/16`, the `K=1` two-line case is exactly degenerate (`1/16`).

* C15 `(R_0)=>E` refutation arithmetic (earlier report Proposition 3): the exact
  threshold `15*(2/2055) = 2/137`, the equivalence
  `2/137 < 15*c <-> 2/2055 < c`, rational witness `c=1/100`
  (`15c=3/20 > 2/137`), and the one-sided cutoff witness
  `c=-1/15`, `15c=-1 < 2/137` while `2/137 < |(-1)|`.

* C20 / earlier report Schur-complement/DtN obstruction: a rational-eigenbasis 2x2
  witness `T=[[234/25,12/25],[12/25,241/25]]` with exact eigenvalues
  `10, 9` (relative gap `1/10`), Schur complement `S=T_11-T_12^2/T_22=2250/241`
  and `C=T_12^2/T_22=144/6025`, `C/S = 8/3125 <= 1/100 = 1-epsilon` yet
  `Delta(T)=1/10 < 99/100 = epsilon*delta_S`; plus the original earlier report
  witness polynomial arithmetic, the degenerate `T=I_2` multiplicity witness,
  and the sharp scalar extremal cases `c=1/3` (`Delta=2/3`) and
  `c=9/16` (`Delta=3/4`).

Nothing here is an actual 4D SU(2) Wilson theorem or counterexample: every
statement is exact finite-dimensional/model-class rational algebra, labelled
in the companion report and statement-fidelity table.
-/

namespace YM.W51.C21

/-! ## Archimedean helper for rationals (adapted from companion report C12 core) -/

theorem exists_nat_gt_rat (q : Rat) : ∃ N : Nat, q < (N : Rat) := by
  by_cases hq : q < 0
  · exact ⟨1, by grind⟩
  · have hq0 : 0 ≤ q := by grind
    have hle : q ≤ (q.ceil : Rat) := Rat.le_ceil
    have hcrat : (0 : Rat) ≤ (q.ceil : Rat) := by grind
    have hc0 : 0 ≤ q.ceil := Rat.intCast_nonneg.mp hcrat
    refine ⟨q.ceil.toNat + 1, ?_⟩
    have hto : (q.ceil.toNat : Int) = q.ceil := Int.toNat_of_nonneg hc0
    have hcast : ((q.ceil.toNat + 1 : Nat) : Rat) = (q.ceil : Rat) + 1 := by
      rw [Rat.natCast_add]
      have h1 : ((q.ceil.toNat : Nat) : Rat) = (q.ceil : Rat) := by
        rw [← Rat.intCast_natCast, hto]
      rw [h1]
      simp
    rw [hcast]
    grind

/-! ## C05: 8-edge vertex star, Lemma L counterexample and K_W >= 2 -/

/-- Star-8 `L = D/B = 2/(n'+8)`. -/
def star8L (np : Rat) : Rat := 2 / (np + 8)

/-- Star-8 two-state weighted coherence `R_w = 2n'/(n'+8)`. -/
def star8Rw (np : Rat) : Rat := 2 * np / (np + 8)

theorem star8L_10 : star8L 10 = 1 / 9 := by
  simp [star8L]
  grind

theorem star8_L_witness_10 : (1 : Rat) / 10 < star8L 10 := by
  rw [star8L_10]
  grind

theorem star8_L_eq_at_8 : star8L 8 = 1 / 8 := by
  simp [star8L]
  grind

theorem star8_L_le_inv_of_le_eight (np : Rat) (h0 : 0 < np) (h8 : np ≤ 8) :
    star8L np ≤ 1 / np := by
  have hden : 0 < np * (np + 8) := Rat.mul_pos h0 (by grind)
  have hdiff : star8L np - 1 / np = (np - 8) / (np * (np + 8)) := by
    simp [star8L]
    grind
  have hnonpos : (np - 8) / (np * (np + 8)) ≤ 0 := by
    have hinvnonneg : 0 ≤ ((np * (np + 8)) : Rat)⁻¹ :=
      Rat.le_of_lt (Rat.inv_pos.mpr hden)
    have hneg : 0 ≤ -(np - 8) := by grind
    have hmul : 0 ≤ (-(np - 8)) * ((np * (np + 8)) : Rat)⁻¹ :=
      Rat.mul_nonneg hneg hinvnonneg
    have hrew : -((np - 8) / (np * (np + 8))) =
        (-(np - 8)) * ((np * (np + 8)) : Rat)⁻¹ := by
      simp [Rat.div_def]
      grind
    grind
  grind

theorem star8_L_gt_inv_of_eight_lt (np : Rat) (h0 : 0 < np) (h8 : 8 < np) :
    (1 : Rat) / np < star8L np := by
  have hden : 0 < np * (np + 8) := Rat.mul_pos h0 (by grind)
  have hdiff : star8L np - 1 / np = (np - 8) / (np * (np + 8)) := by
    simp [star8L]
    grind
  have hpos : 0 < (np - 8) / (np * (np + 8)) := by
    have hne : (np * (np + 8)) ≠ 0 := Rat.ne_of_gt hden
    have hposinv : 0 < ((np * (np + 8)) : Rat)⁻¹ := Rat.inv_pos.mpr hden
    have hnum : 0 < np - 8 := by grind
    have := Rat.mul_pos hnum hposinv
    simpa [Rat.div_def] using this
  grind

theorem star8_L_fails_iff (np : Rat) (h0 : 0 < np) :
    (1 : Rat) / np < star8L np ↔ 8 < np := by
  constructor
  · intro hlt
    by_cases h8 : 8 < np
    · exact h8
    · have hle : np ≤ 8 := by grind
      have hle' := star8_L_le_inv_of_le_eight np h0 hle
      grind
  · intro h8
    exact star8_L_gt_inv_of_eight_lt np h0 h8

theorem star8L_table :
    star8L 4 = 1 / 6 ∧ star8L 6 = 1 / 7 ∧ star8L 8 = 1 / 8 ∧
    star8L 10 = 1 / 9 ∧ star8L 12 = 1 / 10 := by
  simp [star8L]
  grind

theorem star8Rw_table :
    star8Rw 4 = 2 / 3 ∧ star8Rw 6 = 6 / 7 ∧ star8Rw 8 = 1 ∧
    star8Rw 10 = 10 / 9 ∧ star8Rw 12 = 6 / 5 := by
  simp [star8Rw]
  grind

theorem star8_Rw_diff (np : Rat) (h0 : 0 < np) : 2 - star8Rw np = 16 / (np + 8) := by
  have hne : np + 8 ≠ 0 := by grind
  simp [star8Rw]
  grind

theorem star8_Rw_lt_two (np : Rat) (h0 : 0 < np) : star8Rw np < 2 := by
  have hden : 0 < np + 8 := by grind
  have hdiff := star8_Rw_diff np h0
  have hpos : 0 < 16 / (np + 8) := by
    have hinv : 0 < ((np + 8) : Rat)⁻¹ := Rat.inv_pos.mpr hden
    have := Rat.mul_pos (show (0 : Rat) < 16 by grind) hinv
    simpa [Rat.div_def] using this
  grind

theorem star8_Rw_gt_one_of_eight_lt (np : Rat) (_h0 : 0 < np) (h8 : 8 < np) :
    (1 : Rat) < star8Rw np := by
  have hden : 0 < np + 8 := by grind
  have hdiff : star8Rw np - 1 = (np - 8) / (np + 8) := by
    simp [star8Rw]
    grind
  have hpos : 0 < (np - 8) / (np + 8) := by
    have hinv : 0 < ((np + 8) : Rat)⁻¹ := Rat.inv_pos.mpr hden
    have hnum : 0 < np - 8 := by grind
    have := Rat.mul_pos hnum hinv
    simpa [Rat.div_def] using this
  grind

/-- Rational supremum `sup_{n'} star8Rw n' = 2`: for every `eps > 0` there is
a finite natural `N` with `2 - eps < star8Rw N`. -/
theorem star8_sup_two (eps : Rat) (heps : 0 < eps) :
    ∃ N : Nat, 2 - eps < star8Rw (N : Rat) := by
  have h16 : (0 : Rat) < 16 := by grind
  have hqpos : (0 : Rat) < 16 / eps := by
    have hinv : 0 < eps⁻¹ := Rat.inv_pos.mpr heps
    have := Rat.mul_pos h16 hinv
    simpa [Rat.div_def] using this
  rcases exists_nat_gt_rat (16 / eps) with ⟨N, hN⟩
  have hNpos : (0 : Rat) < (N : Rat) := by grind
  have hmul : (16 / eps) * eps = 16 := by
    have hne : eps ≠ 0 := Rat.ne_of_gt heps
    exact Rat.div_mul_cancel hne
  have hprod : (16 : Rat) < (N : Rat) * eps := by
    have hm := Rat.mul_lt_mul_of_pos_right hN heps
    grind
  have hden : 0 < (N : Rat) + 8 := by grind
  have hprod2 : (16 : Rat) < ((N : Rat) + 8) * eps := by
    have hle : (N : Rat) * eps ≤ ((N : Rat) + 8) * eps :=
      Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.le_of_lt heps)
    grind
  have hfrac : 16 / ((N : Rat) + 8) < eps :=
    (Rat.div_lt_iff hden).mpr (by grind)
  have hdiff := star8_Rw_diff (N : Rat) hNpos
  refine ⟨N, ?_⟩
  grind

/-! ## C05: corrected 4-star weighted law and erratum -/

def fourStarN (np : Rat) : Rat := np ^ 6 - np ^ 3 / 4 + 15 / 256
def fourStarD (np : Rat) : Rat := np ^ 3 + 15 / 256
def fourStarB (np : Rat) : Rat := np ^ 6 + 2 * np ^ 5 - np ^ 2 / 16

theorem fourStar_erratum_identity (np : Rat) :
    (np ^ 6 + 15 / 256) - fourStarN np = np ^ 3 / 4 := by
  simp [fourStarN]
  grind

theorem fourStar_Rcoh_4 : fourStarN 4 / fourStarD 4 = 1044495 / 16399 := by
  simp [fourStarN, fourStarD]
  grind

theorem fourStar_Rw_4 : fourStarN 4 / fourStarB 4 = 1044495 / 1572608 := by
  simp [fourStarN, fourStarB]
  grind

theorem fourStar_old_Rw_4 : (4 ^ 6 + 15 / 256) / fourStarB 4 = 1048591 / 1572608 := by
  simp [fourStarB]
  grind

theorem fourStar_Rcoh_6 : fourStarN 6 / fourStarD 6 = 3976709 / 18437 := by
  simp [fourStarN, fourStarD]
  grind

theorem fourStar_Rw_6 : fourStarN 6 / fourStarB 6 = 3976709 / 5308224 := by
  simp [fourStarN, fourStarB]
  grind

/-! ## C05: dense RP common-mode witness and Wilson V_2 arithmetic -/

def denseRP (N V : Rat) : Rat := 3 * N * (N - V) / (3 * N - V)

theorem denseRP_16_1 : denseRP 16 1 = 720 / 47 := by
  simp [denseRP]
  grind

def R2 (np : Rat) : Rat := np ^ 2 * (2 * np ^ 2 - 2 * np + 1) / (2 * np - 1)

def q2 (np : Rat) : Rat :=
  (2 * np ^ 2 - 2 * np + 1) / (128 * (np + 1) * (np + 3))

theorem R2_ratio_4 : R2 4 / 4 ^ 3 = 25 / 28 := by
  simp [R2]
  grind

theorem q2_4 : q2 4 = 5 / 896 := by
  simp [q2]
  grind

theorem q2_deficit_identity (np : Rat) (h0 : 0 ≤ np) :
    (1 : Rat) / 64 - q2 np = (10 * np + 5) / (128 * (np + 1) * (np + 3)) := by
  have h1 : np + 1 ≠ 0 := by grind
  have h3 : np + 3 ≠ 0 := by grind
  simp [q2]
  grind

theorem q2_lt_one_sixtyfourth (np : Rat) (h0 : 0 ≤ np) : q2 np < 1 / 64 := by
  have hid := q2_deficit_identity np h0
  have h1 : 0 < np + 1 := by grind
  have h3 : 0 < np + 3 := by grind
  have h128 : (0 : Rat) < 128 := by grind
  have hm1 : 0 < 128 * (np + 1) := Rat.mul_pos h128 h1
  have hden : 0 < 128 * (np + 1) * (np + 3) := Rat.mul_pos hm1 h3
  have hnum : 0 < 10 * np + 5 := by grind
  have hpos : 0 < (10 * np + 5) / (128 * (np + 1) * (np + 3)) := by
    have hinv : 0 < ((128 * (np + 1) * (np + 3)) : Rat)⁻¹ := Rat.inv_pos.mpr hden
    have := Rat.mul_pos hnum hinv
    simpa [Rat.div_def] using this
  grind

/-! ## C08: layered sign-character posterior and the m^4 counterexample -/

/-- Binomial coefficient (core Lean has no `Nat.choose`). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Sum `f 0 + ... + f K`. -/
def sumTo : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n + 1, f => sumTo n f + f (n + 1)

/-- `A_p = (1+m)^p (1-m)^(K-p)`, the product weight on a sign vector with
`p` plus signs. -/
def aPlus (K p : Nat) (m : Rat) : Rat :=
  (1 + m) ^ p * (1 - m) ^ (K - p)

/-- `B_p = (1-m)^p (1+m)^(K-p)`. -/
def aMinus (K p : Nat) (m : Rat) : Rat :=
  (1 - m) ^ p * (1 + m) ^ (K - p)

/-- Even exterior sum `(A_p+B_p)/2`. -/
def evenP (K p : Nat) (m : Rat) : Rat := (aPlus K p m + aMinus K p m) / 2

/-- Odd exterior sum `(A_p-B_p)/2`. -/
def oddP (K p : Nat) (m : Rat) : Rat := (aPlus K p m - aMinus K p m) / 2

/-- Exact posterior second moment `E[delta_out^2]` under the marginal of `K`
non-hit line characters, grouped by the number `p` of `+` signs:
`sum_p C(K,p)/2^K * odd_p^2 / even_p`.  Counting the `C(K,p)` sign vectors
with `p` plus signs turns the full `2^K`-term average into this `K+1`-term
exact sum (equality is also re-checked by full `2^K` enumeration in
`certify.py`). -/
def eDelta2 (K : Nat) (m : Rat) : Rat :=
  sumTo K (fun p =>
    ((binom K p : Rat) / (2 : Rat) ^ K) * (oddP K p m) ^ 2 / evenP K p m)

/-- `||P_x phi||^2` for the single-hit-line mode (`|T|=1`) in the `M`-line
toy with `n` inside links: `m^2 * E[delta_out^2]` with `K = M - n`. -/
def layerProbe (M n : Nat) (m : Rat) : Rat := m ^ 2 * eDelta2 (M - n) m

theorem eDelta2_1 : eDelta2 1 (1 / 2) = 1 / 4 := by
  simp [eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem eDelta2_2 : eDelta2 2 (1 / 2) = 2 / 5 := by
  simp [eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem eDelta2_3 : eDelta2 3 (1 / 2) = 29 / 56 := by
  simp [eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem eDelta2_4 : eDelta2 4 (1 / 2) = 124 / 205 := by
  simp [eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem eDelta2_6 : eDelta2 6 (1 / 2) = 10942 / 14965 := by
  simp [eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem layer_probe_4_2 : layerProbe 4 2 (1 / 2) = 1 / 10 := by
  simp [layerProbe, eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem layer_probe_6_2 : layerProbe 6 2 (1 / 2) = 31 / 205 := by
  simp [layerProbe, eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem layer_probe_8_2 : layerProbe 8 2 (1 / 2) = 5471 / 29930 := by
  simp [layerProbe, eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

theorem layer_probe_4_1 : layerProbe 4 1 (1 / 2) = 29 / 224 := by
  simp [layerProbe, eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

/-- The inherited two-line check `K=1` is exactly degenerate:
`||P_x phi||^2 = m^4 = 1/16`. -/
theorem layer_two_line_degenerate : layerProbe 2 1 (1 / 2) = 1 / 16 := by
  simp [layerProbe, eDelta2, sumTo, binom, oddP, evenP, aPlus, aMinus]
  grind

/-- Counterexample to the earlier report Lemma 2.3 / `BP_loc(n',1-m^4)` phase bound:
`||P_x phi||^2 = 1/10 > 1/16 = m^4` at `(M,n,m)=(4,2,1/2)`. -/
theorem layer_counterexample_m4 :
    (1 : Rat) / 16 < layerProbe 4 2 (1 / 2) ∧
    layerProbe 4 2 (1 / 2) = 1 / 10 := by
  rw [layer_probe_4_2]
  grind

/-- All four exact earlier report probe values exceed `m^4 = 1/16` at `m=1/2`, and
stay below the corrected per-mode ceiling `m^2 = 1/4`. -/
theorem layer_probe_bounds :
    ((1 : Rat) / 16 < layerProbe 4 2 (1 / 2) ∧ layerProbe 4 2 (1 / 2) < 1 / 4) ∧
    ((1 : Rat) / 16 < layerProbe 6 2 (1 / 2) ∧ layerProbe 6 2 (1 / 2) < 1 / 4) ∧
    ((1 : Rat) / 16 < layerProbe 8 2 (1 / 2) ∧ layerProbe 8 2 (1 / 2) < 1 / 4) ∧
    ((1 : Rat) / 16 < layerProbe 4 1 (1 / 2) ∧ layerProbe 4 1 (1 / 2) < 1 / 4) := by
  rw [layer_probe_4_2, layer_probe_6_2, layer_probe_8_2, layer_probe_4_1]
  grind

/-! ## C15: `(R_0) => E` refutation arithmetic -/

theorem R0E_threshold_exact : (15 : Rat) * (2 / 2055) = 2 / 137 := by
  grind

theorem R0E_fail_iff (c : Rat) : (2 / 137 : Rat) < 15 * c ↔ 2 / 2055 < c := by
  grind

theorem R0E_witness_c_bound : (2 / 2055 : Rat) < 1 / 100 := by
  grind

theorem R0E_witness : (2 / 137 : Rat) < 15 * (1 / 100) := by
  grind

theorem R0E_one_sided_witness :
    (15 : Rat) * (-1 / 15) = -1 ∧ (-1 : Rat) < 2 / 137 ∧
    (2 / 137 : Rat) < Rat.abs (-1) := by
  have habs : Rat.abs (-1 : Rat) = 1 := by
    rw [Rat.abs_of_nonpos (by grind)]
    grind
  rw [habs]
  grind

/-! ## C20 / earlier report: Schur-complement / DtN gap-persistence obstruction -/

/-- Action of a rational symmetric 2x2 matrix `[[a,b],[b,d]]` on a vector. -/
def eig2 (a b d x y : Rat) : Rat × Rat := (a * x + b * y, b * x + d * y)

/-- Rational-eigenbasis counterexample to Lemma B1:
`T=[[234/25,12/25],[12/25,241/25]] = 10 u1 u1^T + 9 u2 u2^T` with orthonormal
rational eigenvectors `u1=(3/5,4/5)`, `u2=(-4/5,3/5)`. -/
theorem schur_rot_eig_high :
    eig2 (234 / 25) (12 / 25) (241 / 25) (3 / 5) (4 / 5) =
      (10 * (3 / 5), 10 * (4 / 5)) := by
  simp [eig2]
  grind

theorem schur_rot_eig_low :
    eig2 (234 / 25) (12 / 25) (241 / 25) (-4 / 5) (3 / 5) =
      (9 * (-4 / 5), 9 * (3 / 5)) := by
  simp [eig2]
  grind

theorem schur_rot_basis_det :
    (3 / 5 : Rat) * (3 / 5) - (4 / 5) * (-4 / 5) = 1 := by
  grind

def schurRotS : Rat := 234 / 25 - (12 / 25) ^ 2 / (241 / 25)
def schurRotC : Rat := (12 / 25) ^ 2 / (241 / 25)

theorem schur_rot_S : schurRotS = 2250 / 241 := by
  simp [schurRotS]
  grind

theorem schur_rot_C : schurRotC = 144 / 6025 := by
  simp [schurRotC]
  grind

theorem schur_rot_C_over_S : schurRotC / schurRotS = 8 / 3125 := by
  rw [schur_rot_C, schur_rot_S]
  grind

/-- Full rational counterexample: `0 <= C <= (1-epsilon) S` with
`epsilon=99/100`, `delta_S=1`, yet the relative spectral gap
`Delta(T)=1-9/10=1/10 < 99/100 = epsilon*delta_S`. -/
theorem schur_counterexample :
    (0 : Rat) < 241 / 25 ∧
    (0 : Rat) ≤ schurRotC ∧
    schurRotC / schurRotS = 8 / 3125 ∧
    schurRotC ≤ ((1 : Rat) - 99 / 100) * schurRotS ∧
    (1 : Rat) - 9 / 10 < (99 / 100) * 1 := by
  rw [schur_rot_C, schur_rot_S]
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  constructor
  · -- C <= (1/100) S from C = (8/3125) S
    have hrel : (144 / 6025 : Rat) = (8 / 3125) * (2250 / 241) := by grind
    rw [hrel]
    have hle : (8 / 3125 : Rat) ≤ 1 / 100 := by grind
    have hSpos : (0 : Rat) < 2250 / 241 := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt hSpos)
    have hR : ((1 : Rat) - 99 / 100) = 1 / 100 := by grind
    rw [hR]
    grind
  · grind

/-- Original earlier report witness `T=[[101/100,1/10],[1/10,1]]`: characteristic
polynomial, determinant, trace, discriminant, and rational root-bracket signs. -/
def schurPolyW (lam : Rat) : Rat := lam ^ 2 - (201 / 100) * lam + 1

theorem schur_witness_det : (101 / 100 : Rat) * 1 - (1 / 10) ^ 2 = 1 := by
  grind

theorem schur_witness_trace : (101 / 100 : Rat) + 1 = 201 / 100 := by
  grind

theorem schur_witness_disc :
    (201 / 100 : Rat) ^ 2 - 4 * 1 = 401 / 10000 := by
  grind

theorem schur_witness_poly_one : schurPolyW 1 = -1 / 100 := by
  simp [schurPolyW]
  grind

theorem schur_witness_poly_y : schurPolyW (111 / 100) = 1 / 1000 := by
  simp [schurPolyW]
  grind

theorem schur_witness_y_sq : (111 / 100 : Rat) ^ 2 = 12321 / 10000 ∧
    (12321 / 10000 : Rat) < 5 / 4 := by
  constructor <;> grind

/-- Multiplicity clause also fails: `T = I_2` with `S=D=1, B=C=0`. -/
theorem schur_identity_top_multiplicity :
    eig2 1 0 1 1 0 = (1, 0) ∧ eig2 1 0 1 0 1 = (0, 1) := by
  simp [eig2]
  grind

/-- Sharp scalar extremal cases: `c=1/3` has `Delta=2/3=1-c`; `c=9/16` has
`Delta=3/4`. -/
theorem schur_threshold_1_3 :
    eig2 (4 / 3) (2 / 3) (4 / 3) 1 1 = (2 * 1, 2 * 1) ∧
    eig2 (4 / 3) (2 / 3) (4 / 3) 1 (-1) = ((2 / 3) * 1, (2 / 3) * (-1)) ∧
    (1 : Rat) - (2 / 3) / 2 = 1 - 1 / 3 := by
  simp [eig2]
  grind

theorem schur_pythag_9_16 :
    eig2 (25 / 16) (15 / 16) (25 / 16) 1 1 = ((5 / 2) * 1, (5 / 2) * 1) ∧
    eig2 (25 / 16) (15 / 16) (25 / 16) 1 (-1) = ((5 / 8) * 1, (5 / 8) * (-1)) ∧
    (1 : Rat) - (5 / 8) / (5 / 2) = 3 / 4 := by
  simp [eig2]
  grind

/-- Family certificate identities from earlier report §2.2: for `y = 1+2/m`,
`p_m(y)=3/m^2-2/m^3` and `y^2(1-5/m) = 1-1/m-16/m^2-20/m^3`. -/
theorem schur_family_poly (m : Rat) :
    (1 + 2 / m) ^ 2 - (2 + 1 / m ^ 2) * (1 + 2 / m) + 1 =
      3 / m ^ 2 - 2 / m ^ 3 := by
  grind

theorem schur_family_scale (m : Rat) :
    (1 + 2 / m) ^ 2 * (1 - 5 / m) =
      1 - 1 / m - 16 / m ^ 2 - 20 / m ^ 3 := by
  grind

end YM.W51.C21
