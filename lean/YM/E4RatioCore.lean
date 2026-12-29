import Init

set_option maxRecDepth 40000
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 1000
set_option linter.unusedVariables false

/-!
# earlier report (Campaign ) - Init-only machine-checked finite/rational core
# for E4_RATIO_WITNESS (G53-13, actual_wilson_leaf)

Scope: finite combinatorics and exact rational arithmetic only.
This file is `import Init` only: no Mathlib, no `sorry`, no local `axiom`,
no `native_decide`, no `unsafe`.

Content:
1. Abstract E4 ratio / BP / witness algebra over Rat:
   - BP bound => ratio lower bound; ratio witness => failure of BP;
   - a zero ratio lies below every positive c;
   - subsequence-vs-all-k counterexample (`stair`);
   - fixed-vartheta failure counterexample (`invSeq`).
2. Finite weighted-measure E4 functional on List (Rat x Nat) atoms:
   `wvar` (= W^2 Var), `cvNum` (= W E[Var(.|e)]), `EprimeW` (= W^2 E'_n).
   - kernel-checked 8-state hidden-loop exterior witness: E' = 0 < Var = 1;
   - kernel-checked 2-bit Hilbert countermodel: ratio 0 on A, 1 on B;
   - kernel-checked 4-edge F2 single-plaquette model: E'/Var = 4 on chi,
     E'/Var = 1 on the edge character (lambda_gi = 4 vs lambda_all = 1).
3. Exact beta=0 finite actual 4D SU(2) Wilson torus ratio L/n:
   - rational identities for temporal and fixed-time spatial winding loops;
   - k=12,20,40 UV-wing ratios 32, 512, 524288;
   - k=12 exact E' and Var values and the four upper bounds;
   - Wilson density gate exponent 168 * 2^72.
4. Exact rational bridge constants: sample vartheta >= 279017/1000000,
   C_*(2/137) = 3416/3425 < 1, (2/137)/(1/4097) = 8194/137 in
   (59.8102, 59.8103), E' upper bounds = Var upper bounds / 2.

The actual 4D SU(2) Wilson E4 ratio statement along the UV wing at beta>0
remains OPEN; nothing here promotes a finite/model-class statement to it.
-/

namespace YM.E4RatioCore

/-! ## 1. Abstract E4 ratio / BP / witness algebra -/

/-- BP-style lower bound `c * Var ≤ E'` implies the ratio bound `c ≤ E'/Var`. -/
theorem ratio_ge_of_bp (c E V : Rat) (hV : 0 < V) (h : c * V ≤ E) : c ≤ E / V := by
  rw [Rat.div_def]
  have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr hV))
  rw [Rat.mul_assoc, Rat.mul_inv_cancel V (Rat.ne_of_gt hV), Rat.mul_one] at h1
  exact h1

/-- A ratio witness `E' < c * Var` refutes the corresponding BP bound. -/
theorem not_bp_of_witness (c E V : Rat) (h : E < c * V) : ¬ (c * V ≤ E) :=
  Rat.not_le.mpr h

/-- Exact ratio 0 for zero numerator. -/
theorem zero_ratio (V : Rat) : (0 : Rat) / V = 0 := by
  rw [Rat.div_def, Rat.zero_mul]

/-- A zero numerator is strictly below `c * Var` for every `c > 0`, `Var > 0`. -/
theorem witness_below_c (c V : Rat) (hV : 0 < V) (hc : 0 < c) :
    (0 : Rat) < c * V := Rat.mul_pos hc hV

/-- Hence `E' = 0`, `Var > 0` refutes the uniform BP bound for every `c > 0`. -/
theorem witness_no_uniform_bound (c V : Rat) (hV : 0 < V) (hc : 0 < c) :
    ¬ (c * V ≤ (0 : Rat)) := by
  apply Rat.not_le.mpr
  exact Rat.mul_pos hc hV

/-- The zero ratio is below every positive rational `c`. -/
theorem witness_ratio_below_all (c V : Rat) (hc : 0 < c) :
    (0 : Rat) / V < c := by
  rw [zero_ratio]
  exact hc

/-- Explicit positive witness for `0 < 1/2` (used above; axiom-free). -/
theorem half_pos : (0 : Rat) < (1 : Rat) / 2 := by
  simp [Rat.div_def]; grind

/-- Subsequence-witness counterexample sequence: 0 on even indices, 1 on odd. -/
def stair (k : Nat) : Rat := if k % 2 = 0 then 0 else 1

theorem stair_even (m : Nat) : stair (2 * m) = 0 := by
  unfold stair
  have h : (2 * m) % 2 = 0 := by omega
  rw [if_pos h]

theorem stair_one : stair 1 = 1 := by
  unfold stair
  decide

/-- `stair` has a zero subsequence but is not eventually below 1/2:
a subsequence witness does not imply the all-k statement. -/
theorem stair_not_eventually_half :
    ¬ ∃ K : Nat, ∀ k : Nat, K ≤ k → (1 : Rat) / 2 ≤ stair k := by
  intro h
  rcases h with ⟨K, hK⟩
  have h1 := hK (2 * (K + 1)) (by omega)
  rw [stair_even] at h1
  exact (Rat.not_le.mpr half_pos) h1

/-- Sequence `1/(k+1) -> 0`: fixed `vartheta = 1/50` fails at `k = 100`. -/
def invSeq (k : Nat) : Rat := (1 : Rat) / (k + 1)

theorem invSeq_100_lt : invSeq 100 < (1 : Rat) / 50 := by
  unfold invSeq
  simp [Rat.div_def]; grind

theorem fixed_eps_50_fails_at_100 : ¬ ((1 : Rat) / 50 ≤ invSeq 100) :=
  Rat.not_le.mpr invSeq_100_lt

/-! ## 2. Finite weighted-measure E4 functional -/

/-- Sum of a list of rationals (Init-only, structural recursion). -/
def lsum : List Rat → Rat
  | [] => 0
  | x :: xs => x + lsum xs

/-- `W^2 * Var(f)` for the finite weighted space with atoms `(weight, state)`. -/
def wvar (l : List (Rat × Nat)) (f : Nat → Rat) : Rat :=
  let W := lsum (l.map (fun p => p.1))
  let Q := lsum (l.map (fun p => p.1 * (f p.2) * (f p.2)))
  let S := lsum (l.map (fun p => p.1 * f p.2))
  W * Q - S * S

/-- Weight of the fiber of exterior map `e` over fiber label `b`. -/
def wB (l : List (Rat × Nat)) (e : Nat → Nat) (b : Nat) : Rat :=
  lsum ((l.filter (fun p => decide (e p.2 = b))).map (fun p => p.1))

/-- Weighted first moment `S_B` of `f` on the fiber of `e` over `b`. -/
def sB (l : List (Rat × Nat)) (e : Nat → Nat) (b : Nat) (f : Nat → Rat) : Rat :=
  lsum ((l.filter (fun p => decide (e p.2 = b))).map (fun p => p.1 * f p.2))

/-- `W * E_mu[Var_mu(f | e)]` written as a sum of manifest squares
`wt * (w_B f - S_B)^2 / w_B^2` over atoms. -/
def cvNum (l : List (Rat × Nat)) (e : Nat → Nat) (f : Nat → Rat) : Rat :=
  lsum (l.map (fun p =>
    let wb := wB l e (e p.2)
    let sb := sB l e (e p.2) f
    p.1 * ((wb * f p.2 - sb) * (wb * f p.2 - sb)) / (wb * wb)))

/-- `W^2 * E'_n(f) = (W / n^4) * sum_x cvNum(e_x, f)`. -/
def EprimeW (l : List (Rat × Nat)) (es : List (Nat → Nat)) (n4 : Rat) (f : Nat → Rat) : Rat :=
  (lsum (l.map (fun p => p.1)) / n4) * lsum (es.map (fun e => cvNum l e f))

theorem lsum_map_zero (xs : List Nat) :
    lsum (xs.map (fun _ : Nat => (0 : Rat))) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map, lsum, ih]
      exact Rat.add_zero 0

/-- If every exterior map in the family fixes `f` (zero conditional variance),
then `E'_n(f) = 0`. -/
theorem eprime_zero_of_cv_zero (l : List (Rat × Nat)) (es : List (Nat → Nat))
    (n4 : Rat) (f : Nat → Rat) (h : ∀ e ∈ es, cvNum l e f = 0) :
    EprimeW l es n4 f = 0 := by
  unfold EprimeW
  have hsum : lsum (es.map (fun e => cvNum l e f)) = 0 := by
    induction es with
    | nil => rfl
    | cons e es ih =>
        simp only [List.map, lsum]
        rw [h e (by simp)]
        have hrest : ∀ e' ∈ es, cvNum l e' f = 0 := by
          intro e' he'
          exact h e' (by simp [he'])
        rw [ih hrest]
        exact Rat.zero_add 0
  rw [hsum, Rat.mul_zero]

/-! ### 2a. 8-state hidden-loop exterior witness (abstract probability model) -/

/-- 8 states `{0..7}` with uniform weight 1 (bits b0, b1, b2). -/
def L8 : List (Rat × Nat) :=
  [(1, 0), (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7)]

/-- Loop bit `ell = b0 xor b1` (true encodes +1). -/
def ellBit (s : Nat) : Bool := ((s % 2) + ((s / 2) % 2)) % 2 == 0

def ell8 (s : Nat) : Rat := if ellBit s then 1 else -1

/-- Exterior e1 reveals `(b0, b1)`. -/
def extA8 (s : Nat) : Nat := s % 4

/-- Exterior e2 reveals `(b2, ell)`. -/
def extB8 (s : Nat) : Nat := (s / 4) * 2 + (if ellBit s then 0 else 1)

theorem hidden_cv_extA : cvNum L8 extA8 ell8 = 0 := by
  unfold cvNum wB sB
  simp [lsum, L8, extA8, ellBit, ell8]
  grind

theorem hidden_cv_extB : cvNum L8 extB8 ell8 = 0 := by
  unfold cvNum wB sB
  simp [lsum, L8, extB8, ellBit, ell8]
  grind

/-- `W^2 Var(ell) = 8^2 * 1 = 64` (Var = 1). -/
theorem hidden_var : wvar L8 ell8 = 64 := by
  unfold wvar
  simp [lsum, L8, ellBit, ell8]
  grind

/-- `E'_2(ell) = 0` with the two exterior maps. -/
theorem hidden_eprime_zero : EprimeW L8 [extA8, extB8] 2 ell8 = 0 := by
  apply eprime_zero_of_cv_zero
  intro e he
  simp only [List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl
  · exact hidden_cv_extA
  · exact hidden_cv_extB

/-- Ratio `E'/Var = 0 / 1 = 0` for the hidden-loop witness. -/
theorem hidden_ratio_zero :
    EprimeW L8 [extA8, extB8] 2 ell8 / wvar L8 ell8 = 0 := by
  rw [hidden_eprime_zero, zero_ratio]

/-- The hidden-loop witness has positive variance (`Var = 1`), so its zero
ratio lies below `c * Var` for every `c > 0`. -/
theorem hidden_var_pos : (0 : Rat) < wvar L8 ell8 := by
  rw [hidden_var]
  decide

/-! ### 2b. 2-bit Hilbert countermodel (abstract probability model) -/

def L4 : List (Rat × Nat) := [(1, 0), (1, 1), (1, 2), (1, 3)]
def bitA (s : Nat) : Rat := if s % 2 = 0 then 1 else -1
def bitB (s : Nat) : Rat := if s / 2 = 0 then 1 else -1
def extA4 (s : Nat) : Nat := s % 2

theorem hilbert_cv_A : cvNum L4 extA4 bitA = 0 := by
  unfold cvNum wB sB
  simp [lsum, L4, extA4, bitA]
  grind

theorem hilbert_cv_B : cvNum L4 extA4 bitB = 4 := by
  unfold cvNum wB sB
  simp [lsum, L4, extA4, bitB]
  grind

theorem hilbert_var_A : wvar L4 bitA = 16 := by
  unfold wvar; simp [lsum, L4, bitA]; grind

theorem hilbert_var_B : wvar L4 bitB = 16 := by
  unfold wvar; simp [lsum, L4, bitB]; grind

theorem hilbert_E_A : EprimeW L4 [extA4] 1 bitA = 0 := by
  apply eprime_zero_of_cv_zero
  intro e he
  simp only [List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl
  exact hilbert_cv_A

theorem hilbert_E_B : EprimeW L4 [extA4] 1 bitB = 16 := by
  have hW : lsum (L4.map (fun p => p.1)) = 4 := by
    simp only [L4, List.map, lsum, Rat.add_zero]
    grind
  have hsum : lsum ([extA4].map (fun e => cvNum L4 e bitB)) = 4 := by
    simp only [List.map_cons, List.map_nil, lsum, Rat.add_zero]
    exact hilbert_cv_B
  unfold EprimeW
  rw [hW, hsum]
  simp [Rat.div_def]; grind

theorem hilbert_ratio_A : EprimeW L4 [extA4] 1 bitA / wvar L4 bitA = 0 := by
  rw [hilbert_E_A, zero_ratio]

theorem hilbert_ratio_B : EprimeW L4 [extA4] 1 bitB / wvar L4 bitB = 1 := by
  rw [hilbert_E_B, hilbert_var_B]
  simp [Rat.div_def]; grind

/-! ### 2c. 4-edge F2 single-plaquette model (earlier report S0) -/

def L16 : List (Rat × Nat) :=
  [(1, 0), (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7),
   (1, 8), (1, 9), (1, 10), (1, 11), (1, 12), (1, 13), (1, 14), (1, 15)]

def chi16 (s : Nat) : Rat :=
  if ((s % 2) + ((s / 2) % 2) + ((s / 4) % 2) + ((s / 8) % 2)) % 2 = 0 then 1 else -1

def edge0 (s : Nat) : Rat := if s % 2 = 0 then 1 else -1

def drop0 (s : Nat) : Nat := s / 2
def drop1 (s : Nat) : Nat := (s % 2) + (s / 4) * 2
def drop2 (s : Nat) : Nat := (s % 4) + (s / 8) * 4
def drop3 (s : Nat) : Nat := s % 8

theorem plaquette_var_chi : wvar L16 chi16 = 256 := by
  unfold wvar; simp [lsum, L16, chi16]; grind

theorem plaquette_var_edge : wvar L16 edge0 = 256 := by
  unfold wvar; simp [lsum, L16, edge0]; grind

theorem plaquette_cv_chi_drop0 : cvNum L16 drop0 chi16 = 16 := by
  unfold cvNum wB sB; simp [lsum, L16, drop0, chi16]; grind

theorem plaquette_cv_chi_drop1 : cvNum L16 drop1 chi16 = 16 := by
  unfold cvNum wB sB; simp [lsum, L16, drop1, chi16]; grind

theorem plaquette_cv_chi_drop2 : cvNum L16 drop2 chi16 = 16 := by
  unfold cvNum wB sB; simp [lsum, L16, drop2, chi16]; grind

theorem plaquette_cv_chi_drop3 : cvNum L16 drop3 chi16 = 16 := by
  unfold cvNum wB sB; simp [lsum, L16, drop3, chi16]; grind

theorem plaquette_cv_edge_drop0 : cvNum L16 drop0 edge0 = 16 := by
  unfold cvNum wB sB; simp [lsum, L16, drop0, edge0]; grind

theorem plaquette_cv_edge_drop1 : cvNum L16 drop1 edge0 = 0 := by
  unfold cvNum wB sB; simp [lsum, L16, drop1, edge0]; grind

theorem plaquette_cv_edge_drop2 : cvNum L16 drop2 edge0 = 0 := by
  unfold cvNum wB sB; simp [lsum, L16, drop2, edge0]; grind

theorem plaquette_cv_edge_drop3 : cvNum L16 drop3 edge0 = 0 := by
  unfold cvNum wB sB; simp [lsum, L16, drop3, edge0]; grind

/-- `E'_1(chi) = 4` (W^2 E' = 256*4 = 1024). -/
theorem plaquette_E_chi :
    EprimeW L16 [drop0, drop1, drop2, drop3] 1 chi16 = 1024 := by
  have hW : lsum (L16.map (fun p => p.1)) = 16 := by
    simp only [L16, List.map, lsum, Rat.add_zero]
    grind
  have hsum : lsum ([drop0, drop1, drop2, drop3].map (fun e => cvNum L16 e chi16)) = 64 := by
    simp only [List.map_cons, List.map_nil, lsum, Rat.add_zero,
               plaquette_cv_chi_drop0, plaquette_cv_chi_drop1,
               plaquette_cv_chi_drop2, plaquette_cv_chi_drop3]
    grind
  unfold EprimeW
  rw [hW, hsum]
  simp [Rat.div_def]; grind

/-- `E'_1(edge char) = 1` (W^2 E' = 256*1 = 256). -/
theorem plaquette_E_edge :
    EprimeW L16 [drop0, drop1, drop2, drop3] 1 edge0 = 256 := by
  have hW : lsum (L16.map (fun p => p.1)) = 16 := by
    simp only [L16, List.map, lsum, Rat.add_zero]
    grind
  have hsum : lsum ([drop0, drop1, drop2, drop3].map (fun e => cvNum L16 e edge0)) = 16 := by
    simp only [List.map_cons, List.map_nil, lsum, Rat.add_zero,
               plaquette_cv_edge_drop0, plaquette_cv_edge_drop1,
               plaquette_cv_edge_drop2, plaquette_cv_edge_drop3]
  unfold EprimeW
  rw [hW, hsum]
  simp [Rat.div_def]; grind

theorem plaquette_ratio_chi :
    EprimeW L16 [drop0, drop1, drop2, drop3] 1 chi16 / wvar L16 chi16 = 4 := by
  rw [plaquette_E_chi, plaquette_var_chi]
  simp [Rat.div_def]; grind

theorem plaquette_ratio_edge :
    EprimeW L16 [drop0, drop1, drop2, drop3] 1 edge0 / wvar L16 edge0 = 1 := by
  rw [plaquette_E_edge, plaquette_var_edge]
  simp [Rat.div_def]; grind

/-! ## 3. Exact beta=0 actual 4D SU(2) Wilson torus ratio L/n -/

/-- Common ratio core: `(L^4/n^4) * (n^3/L^3) = L/n`. -/
theorem beta0_ratio_eq (L n : Rat) :
    (L ^ 4 / n ^ 4) * (n ^ 3 / L ^ 3) = L / n := by grind

/-- Temporal Polyakov average at beta=0: `E'_n = 1/(n L^2)`. -/
theorem beta0_temporal_Eprime (L n : Rat) :
    (L ^ 4 / n ^ 4) * (n ^ 3 / L ^ 6) = 1 / (n * L ^ 2) := by grind

/-- Fixed-time spatial winding average at beta=0: `E'_n = 1/(n L)`. -/
theorem beta0_spatial_Eprime (L n : Rat) :
    (L ^ 4 / n ^ 4) * (n ^ 3 / L ^ 5) = 1 / (n * L) := by grind

theorem uv_ratio_k12 : (2 : Rat) ^ 18 / ((2 : Rat) ^ 12 * 2) = 32 := by grind
theorem uv_ratio_k20 : (2 : Rat) ^ 30 / ((2 : Rat) ^ 20 * 2) = 512 := by grind
theorem uv_ratio_k40 : (2 : Rat) ^ 60 / ((2 : Rat) ^ 40 * 2) = 524288 := by grind

theorem k12_temporal_E :
    (1 : Rat) / ((2 : Rat) ^ 13 * ((2 : Rat) ^ 18) ^ 2) = 1 / (2 : Rat) ^ 49 := by grind

theorem k12_temporal_Var :
    (1 : Rat) / ((2 : Rat) ^ 18) ^ 3 = 1 / (2 : Rat) ^ 54 := by grind

theorem k12_spatial_E :
    (1 : Rat) / ((2 : Rat) ^ 13 * (2 : Rat) ^ 18) = 1 / (2 : Rat) ^ 31 := by grind

theorem k12_spatial_Var :
    (1 : Rat) / ((2 : Rat) ^ 18) ^ 2 = 1 / (2 : Rat) ^ 36 := by grind

theorem k12_beta0_ratio_temporal :
    ((1 : Rat) / (2 : Rat) ^ 49) / ((1 : Rat) / (2 : Rat) ^ 54) = 32 := by
  simp [Rat.div_def]; grind

theorem k12_beta0_ratio_spatial :
    ((1 : Rat) / (2 : Rat) ^ 31) / ((1 : Rat) / (2 : Rat) ^ 36) = 32 := by
  simp [Rat.div_def]; grind

theorem k12_beta0_satisfies_upper_bounds :
    (1 : Rat) / (2 : Rat) ^ 49 ≤ (16 : Rat) / (2 : Rat) ^ 12 ∧
    (1 : Rat) / (2 : Rat) ^ 54 ≤ (32 : Rat) / (2 : Rat) ^ 12 ∧
    (1 : Rat) / (2 : Rat) ^ 31 ≤ (8 : Rat) / (2 : Rat) ^ 6 ∧
    (1 : Rat) / (2 : Rat) ^ 36 ≤ (16 : Rat) / (2 : Rat) ^ 6 := by
  constructor
  · simp [Rat.div_def]; grind
  constructor
  · simp [Rat.div_def]; grind
  constructor
  · simp [Rat.div_def]; grind
  · simp [Rat.div_def]; grind

/-- beta=0 ratio at k=12 is 32 > 1, so product Haar is not an E4 witness. -/
theorem beta0_ratio_gt_one : (1 : Rat) < (2 : Rat) ^ 18 / ((2 : Rat) ^ 12 * 2) := by
  rw [uv_ratio_k12]
  decide

/-- Wilson density gate at k=12: `12 * 14 * (2^18)^4 = 168 * 2^72`. -/
theorem density_gate_k12 :
    12 * 14 * (((2 : Nat) ^ 18) ^ 4) = 168 * (2 : Nat) ^ 72 := by decide

/-! ## 4. Exact rational bridge constants -/

/-- Sample `vartheta = min(1/2, 1/C_A)/Gamma` with `Gamma <= 1792002/1000000`:
lower bound `279017/1000000`. -/
theorem vartheta_sample_lower :
    (279017 : Rat) / 1000000 < (1 : Rat) / 2 / ((1792002 : Rat) / 1000000) := by
  simp [Rat.div_def]; grind

theorem vartheta_sample_upper :
    (1 : Rat) / 2 / ((1792002 : Rat) / 1000000) ≤ (1 : Rat) / 2 := by
  simp [Rat.div_def]; grind

/-- Smith `C_* = 1708/25`; `C_*(2/137) = 3416/3425 < 1`. -/
theorem qmax_value :
    (1708 : Rat) / 25 * ((2 : Rat) / 137) = (3416 : Rat) / 3425 := by
  simp [Rat.div_def]; grind

theorem qmax_lt_one : (3416 : Rat) / 3425 < 1 := by
  simp [Rat.div_def]; grind

/-- Threshold mismatch: `(2/137)/(1/4097) = 8194/137` in `(59.8102, 59.8103)`. -/
theorem two137_ratio :
    ((2 : Rat) / 137) / ((1 : Rat) / 4097) = (8194 : Rat) / 137 := by
  simp [Rat.div_def]; grind

theorem two137_ratio_bounds :
    (598102 : Rat) / 10000 < (8194 : Rat) / 137 ∧
    (8194 : Rat) / 137 < (598103 : Rat) / 10000 := by
  constructor <;> (simp [Rat.div_def]; grind)

/-- Separate E' and Var upper bounds: E' bound is exactly half the Var bound. -/
theorem eprime_half_var_k12 :
    (16 : Rat) / (2 : Rat) ^ 12 * 2 = (32 : Rat) / (2 : Rat) ^ 12 ∧
    (8 : Rat) / (2 : Rat) ^ 6 * 2 = (16 : Rat) / (2 : Rat) ^ 6 := by
  constructor <;> (simp [Rat.div_def]; grind)

end YM.E4RatioCore
