import YM.W39_137.SDPIFinite

/-!
# YM.W40_137.Core

Kernel-checked finite-rational additions for the report C07 SDPI Gram campaign:

* the corrected 18-node Cor. 102 dependency DAG (report-128): edge rank certificate,
  sink, open-leaf non-production, and open-leaf antichain checks as finite Nat
  computations;
* the exact spurious-edge witness (`n = 21/20`, `K1 = 11/10`, `r = 3/2`) where
  the `n^{-2}` closure is `661` while the `n^{-1}` denominator is negative;
* finite-horizon `n^{-2}` (`p = 2`) exact rational values from report-124:
  `k = 2` threshold quadratic identity, benchmark rates `Phi_1 = 3/10`,
  `Phi_2 = 9/34`, `Phi_3 = 567/2210`, calibration rates `63/130`, `3213/6682`,
  `255/514`, `52173/105370`, and the exact finite-vs-infinite separation
  counterexample at `K1 = 11/5`, `k = 2` (`q_2(1) = 2684/2821 < 1`,
  `Phi_2(1) = 621/5642 > 51670305/469937846 = Phi_2(129/125)`);
* arbitrary-coarse-rate `h = 1` exact rational boundary values from report-128:
  `R_1(1/2) = 1/6`, `R_1(1/4) = 3/28`, `R_1(11/20) = 99/580`, plus exact
  rational brackets for `sqrt 2`, `2 - sqrt 2`, `3 - 2 sqrt 2`, and `1/sqrt 2`.

Only `Init` is imported transitively (through `YM.W37_377.Core` and
`YM.W39_137.SDPIFinite`); no Mathlib, no `sorry`, no custom axiom, no
`native_decide`. Everything is exact rational algebra or finite Nat arithmetic;
no actual 4D SU(2) Wilson estimate, mass gap, or continuum claim is proved.
-/

namespace YM.W40_137

open YM.W32D
open YM.W32D.Block2
open YM.W37_377
open YM.SDPI137

/-! ## Corrected 18-node Cor. 102 dependency DAG (report-128) -/

/-- Node ranks: 0-7 algebra sources/open leaves, 8-16 conditional nodes,
17 target. Unknown nodes map to 99 so they fail the rank certificate. -/
def w40Rank : Nat → Nat
  | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0
  | 8 => 1 | 9 => 2 | 10 => 2 | 11 => 2 | 12 => 3 | 13 => 3 | 14 => 4
  | 15 => 5 | 16 => 6 | 17 => 7 | _ => 99

/-- Producer -> consumer edges of the corrected 18-node DAG. Nodes:
0 BLOCK_LEMMA, 1 SCHUR_GRAM, 2 OPEN_M1, 3 OPEN_M2, 4 OPEN_M3, 5 OPEN_M4,
6 OPEN_H1, 7 OPEN_A_PRIME, 8 MARGIN_ENVELOPE, 9 SHARP_CLOSURE,
10 NMINUS2_CLOSURE, 11 CRITICAL_CLOSURE, 12 EXACT_PRODUCT_INF,
13 EXACT_PRODUCT_FINITE, 14 ARBITRARY_VARPI_OPT, 15 COR102_BOOTSTRAP_REPAIRED,
16 TOWER_GAP, 17 TARGET_4D_SU2. -/
def w40Edges : List (Nat × Nat) :=
  [(0, 8), (1, 8), (8, 9), (8, 10), (8, 11), (9, 12), (9, 13), (10, 12),
   (11, 15), (12, 14), (12, 15), (13, 14), (13, 15), (14, 15), (15, 16),
   (16, 17), (2, 9), (2, 10), (2, 11), (2, 17), (3, 9), (3, 10), (3, 11),
   (3, 17), (4, 9), (4, 10), (4, 11), (4, 17), (5, 15), (5, 17), (6, 15),
   (6, 17), (7, 16), (7, 17)]

def w40IsCond (n : Nat) : Bool := n = 0 || n = 1 || (8 ≤ n && n ≤ 16)
def w40IsOpenLeaf (n : Nat) : Bool := 2 ≤ n && n ≤ 7

theorem w40_dag_edge_rank_strict :
    w40Edges.all (fun e => decide (w40Rank e.1 < w40Rank e.2)) = true := by decide

theorem w40_dag_rank_bounded :
    (List.range 18).all (fun n => decide (w40Rank n ≤ 7)) = true := by decide

theorem w40_dag_target_sink :
    w40Edges.all (fun e => decide (e.1 ≠ 17)) = true := by decide

theorem w40_dag_no_cond_to_open :
    w40Edges.all (fun e => !(w40IsCond e.1 && w40IsOpenLeaf e.2)) = true := by decide

theorem w40_dag_open_leaves_are_roots :
    w40Edges.all (fun e => !(w40IsOpenLeaf e.2)) = true := by decide

theorem w40_dag_edge_count : w40Edges.length = 34 := by decide

/-! ## Spurious inherited edge `SHARP_CLOSURE -> NMINUS2_CLOSURE` -/

def cbStar (K0 K1 r n : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n - K1))

def cbStar2 (K0 K1 r n : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (n ^ 2 - K1))

theorem w40_spurious_edge_witness :
    (21 / 20 : Rat) ^ 2 > 11 / 10 ∧ (21 / 20 - 11 / 10 : Rat) < 0 ∧
    cbStar2 0 (11 / 10) (3 / 2) (21 / 20) = 661 := by
  refine ⟨?_, ?_, ?_⟩
  · grind
  · grind
  · unfold cbStar2
    simp only [rat_pow_two, Rat.div_def]
    grind

theorem w40_cbStar2_zeroK0 (K1 r n : Rat) :
    cbStar2 0 K1 r n = 1 + r * K1 / (n ^ 2 - K1) := by
  unfold cbStar2
  grind

/-! ## Finite-horizon `n^{-2}` rational core (report-124) -/

/-- Single-level `n^{-2}` closure factor at `K0 = 0`, `u0 = 1`, from a split
level with `C_A = u = 1 + m`, `r = u / m`. -/
def cbf2 (K1 n2 m : Rat) : Rat :=
  1 + ((1 + m) / m) * K1 / (n2 - K1)

/-- Single-level `n^{-1}` closure factor at `K0 = 0`, `u0 = 1`. -/
def cbf1 (K1 n m : Rat) : Rat :=
  1 + ((1 + m) / m) * K1 / (n - K1)

/-- The `k = 2` boundary threshold function `S_2(c) = c/(1+c) + c/(4+c)`. -/
def p2S2 (c : Rat) : Rat := c / (1 + c) + c / (4 + c)

theorem w40_p2_k2_threshold_poly (c : Rat) (h1 : 1 + c ≠ 0) (h4 : 4 + c ≠ 0) :
    p2S2 c - 1 / 2 = (3 * c ^ 2 + 5 * c - 4) / (2 * (1 + c) * (4 + c)) := by
  unfold p2S2
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem w40_p2_k2_root_bracket_values :
    3 * (11813345 / 20000000 : Rat) ^ 2 + 5 * (11813345 / 20000000) - 4 < 0 ∧
    0 < 3 * (1181335 / 2000000 : Rat) ^ 2 + 5 * (1181335 / 2000000) - 4 := by
  constructor <;> (simp only [rat_pow_two, Rat.div_def]; grind)

theorem w40_sqrt73_bracket :
    (854400374 / 100000000 : Rat) ^ 2 < 73 ∧ 73 < (854400375 / 100000000 : Rat) ^ 2 := by
  constructor <;> (simp only [rat_pow_two, Rat.div_def]; grind)

theorem w40_p2_benchmark_k1 :
    1 / (2 * cbf2 1 4 1) = 3 / 10 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_benchmark_k2 :
    1 / (2 * (cbf2 1 4 1 * cbf2 1 16 1)) = 9 / 34 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_benchmark_k3 :
    1 / (2 * (cbf2 1 4 1 * cbf2 1 16 1 * cbf2 1 64 1)) = 567 / 2210 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_calibration_n2_k1 :
    1 / (2 * cbf2 (1 / 16) 4 1) = 63 / 130 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_calibration_n2_k2 :
    1 / (2 * (cbf2 (1 / 16) 4 1 * cbf2 (1 / 16) 16 1)) = 3213 / 6682 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_calibration_n4_k1 :
    1 / (2 * cbf2 (1 / 16) 16 1) = 255 / 514 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_calibration_n4_k2 :
    1 / (2 * (cbf2 (1 / 16) 16 1 * cbf2 (1 / 16) 64 1)) = 52173 / 105370 := by
  unfold cbf2; simp only [Rat.div_def]; grind

/-- Finite-horizon `k = 2` optimizer `q_2^{(2)}` at `u0 = 1`, `n0`, split levels
`n_0^2` and `4 n_0^2`. -/
def q2p2 (K1 n0 m : Rat) : Rat :=
  ((1 + m) / m) *
    ((1 * (K1 / n0 ^ 2)) / (m + 1 * (K1 / n0 ^ 2)) +
     (1 * (K1 / (4 * n0 ^ 2))) / (m + 1 * (K1 / (4 * n0 ^ 2))))

theorem w40_p2_q2_boundary_11_5 :
    q2p2 (11 / 5) 2 1 = 2684 / 2821 ∧ q2p2 (11 / 5) 2 1 < 1 := by
  constructor
  · unfold q2p2; simp only [rat_pow_two, Rat.div_def]; grind
  · unfold q2p2; simp only [rat_pow_two, Rat.div_def]; grind

theorem w40_p2_finite_rate_11_5 :
    1 / (2 * (cbf2 (11 / 5) 4 1 * cbf2 (11 / 5) 16 1)) = 621 / 5642 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_infinite_at_129_125 :
    (125 / 254) / (cbf2 (11 / 5) 4 (129 / 125) * cbf2 (11 / 5) 16 (129 / 125)) =
      51670305 / 469937846 := by
  unfold cbf2; simp only [Rat.div_def]; grind

theorem w40_p2_finite_infinite_gap :
    (51670305 / 469937846 : Rat) < 621 / 5642 := by grind

/-! ## Arbitrary coarse rate `h = 1` rational boundary values (report-128) -/

theorem w40_varpi_h1_half : (1 / 2 : Rat) / cbf1 1 2 1 = 1 / 6 := by
  unfold cbf1; simp only [Rat.div_def]; grind

theorem w40_varpi_h1_quarter : (1 / 4 : Rat) / cbf1 1 2 3 = 3 / 28 := by
  unfold cbf1; simp only [Rat.div_def]; grind

theorem w40_varpi_h1_11_20 : (11 / 20 : Rat) / cbf1 1 2 (9 / 11) = 99 / 580 := by
  unfold cbf1; simp only [Rat.div_def]; grind

theorem w40_sqrt2_bracket :
    (141421356237 / 100000000000 : Rat) ^ 2 < 2 ∧
    2 < (141421356238 / 100000000000 : Rat) ^ 2 := by
  constructor <;> (simp only [rat_pow_two, Rat.div_def]; grind)

theorem w40_inv_sqrt2_bracket :
    2 * (707106781 / 1000000000 : Rat) ^ 2 < 1 ∧
    1 < 2 * (707106782 / 1000000000 : Rat) ^ 2 := by
  constructor <;> (simp only [rat_pow_two, Rat.div_def]; grind)

theorem w40_varpi_star_h1_bracket :
    (5857864376 / 10000000000 : Rat) <
        2 - (141421356238 / 100000000000 : Rat) ∧
      2 - (141421356237 / 100000000000 : Rat) <
        5857864377 / 10000000000 := by
  constructor <;> grind

theorem w40_universal_h1_bracket :
    (1715728750 / 10000000000 : Rat) <
        3 - 2 * (141421356238 / 100000000000 : Rat) ∧
      3 - 2 * (141421356237 / 100000000000 : Rat) <
        1715728753 / 10000000000 := by
  constructor <;> grind

end YM.W40_137
