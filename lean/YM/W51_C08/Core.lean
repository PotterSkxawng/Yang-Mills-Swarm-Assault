import Init

/-!
# YM.W51_157.W51Core - rational/finite-algebraic core for Campaign C08 (Wave 51)

Self-contained Lean 4 (`Init`/`Rat` only, no Mathlib) machine-checked core for
the post-report report/report adjudicated C08 material:

* C08-L2: corrected exterior-`tau` posterior moments `rho_K` for the sign
  character (raw configuration sum for `K = 1..4`, binomial-count form for
  `K = 6, 8`), the refutation `m^2 rho_2(1/2) = 1/10 > 1/16 = m^4` of the
  earlier report `m^4` phase bound, corrected geometry-specific/uniform `BP_loc`
  rates `1 - m^2 Lambda^2 rho_K`, legal-domain/rate arithmetic (`63/64`,
  `15/16`, `323/324`), and the D8 `chi_2` coherent-sum erratum E-report-C08-1
  (`Lambda^2 = 1/4` vs single-mode `beta_2^2 = 1/8`, `beta_4^2 = 1/32`;
  `rho_4(D8,1/4) = 159053/734720 > 1/8`, hence `m^2 Lambda^2 rho_240 >
  m^2 beta_4^2 = 1/512` under the inherited martingale monotonicity
  `rho_240 >= rho_4`).
* C08-L4: exact 1D Z2 `4 -> 2` four-block `W`-floor generalized Rayleigh
  certificates `2/3` (Haar) and `6/7` (holonomy weights `(3,1)`) on the
  explicit 2x2 Gram matrices in the basis `{f_0, f_1}`, plus the four-block
  Schur/completing-the-square algebra.
* C08-L7: corrected zero-coupling sharp margin `1 + 2/n` vs `(1 + 1/n)^2`
  with anchor count `n^3(n+2)` vs four-corner `(n+1)^2 n^2`, difference
  `n^2` and quotient overcount `1/n^2`; separator coefficients
  `(b^2-1)^2/b^4`; positive-`beta` coefficient ratio `3/(16n')` vs
  `3/(4 n'^4)`.

No `sorry`, no new axioms.  Nothing here is an actual 4D SU(2) Wilson
theorem: all statements are exact rational/finite-dimensional algebra, and
unproved model hypotheses (martingale monotonicity, Parseval, operator
definitions) are named explicitly in the report's fidelity table.
-/

namespace YM.W51_157

/-! ## 0. Rational helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_lt_or_gt_of_ne {a b : Rat} (h : a ≠ b) : a < b ∨ b < a := by
  rcases (Rat.le_total (a := a) (b := b)) with hab | hba
  · exact Or.inl (Rat.lt_iff_le_and_ne.mpr ⟨hab, h⟩)
  · exact Or.inr (Rat.lt_iff_le_and_ne.mpr ⟨hba, fun h0 => h h0.symm⟩)

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem rat_pow_four_ne_zero {n : Rat} (hn : n ≠ 0) : n ^ 4 ≠ 0 := by
  have hpos : 0 < n ^ 4 := by
    rcases rat_lt_or_gt_of_ne hn with hlt | hgt
    · have hneg : 0 < -n := by grind
      have hp := Rat.pow_pos hneg (n := 4)
      have heq : (-n) ^ 4 = n ^ 4 := by grind
      grind
    · exact Rat.pow_pos hgt
  exact Rat.ne_of_gt hpos

/-! ## 1. C08-L2: sign-character exterior-`tau` posterior moments `rho_K` -/

def lsum : List Rat → Rat
  | [] => 0
  | a :: t => a + lsum t

/-- Per-configuration posterior-square term `E[delta^2]` for a configuration
with `tau=+` weight `wp` and `tau=-` weight `wm`: `delta = (wp-wm)/(wp+wm)`. -/
def ettTerm (wp wm : Rat) : Rat := (wp - wm) ^ 2 / (wp + wm)

/-- Raw configuration average over exterior sign patterns.  Since the sum of
`wp + wm` over all `2^K` patterns is `2^(K+1)`, this equals
`2^{-(K+1)} sum (wp-wm)^2/(wp+wm)`. -/
def rhoTerms (ts : List (Rat × Rat)) : Rat :=
  (1 / lsum (ts.map (fun q => q.1 + q.2))) *
    lsum (ts.map (fun q => ettTerm q.1 q.2))

/-- Exterior-sign configuration pairs `(A,B) = (prod_i (1+m y_i), prod_i (1-m y_i))`. -/
def phasePairs (m : Rat) : Nat → List (Rat × Rat)
  | 0 => [(1, 1)]
  | k + 1 =>
      (phasePairs m k).flatMap (fun q =>
        [(q.1 * (1 + m), q.2 * (1 - m)), (q.1 * (1 - m), q.2 * (1 + m))])

/-- Sign-character posterior factor `rho_K(m)` by explicit `2^K` enumeration. -/
def rhoK (m : Rat) (k : Nat) : Rat := rhoTerms (phasePairs m k)

/-- `K = 1` is degenerate: `rho_1(m) = m^2` (the old two-line check `K=1`
could not detect the `m^4` error because `m^2 E[delta^2] = m^4`). -/
theorem rhoK_one (m : Rat) : rhoK m 1 = m ^ 2 := by
  simp [rhoK, phasePairs, rhoTerms, ettTerm, lsum]; grind

/-- `K = 2` general closed form `rho_2(m) = 2 m^2 / (1 + m^2)`. -/
theorem rhoK_two (m : Rat) : rhoK m 2 = 2 * m ^ 2 / (1 + m ^ 2) := by
  simp [rhoK, phasePairs, rhoTerms, ettTerm, lsum]; grind

theorem rho1_half : rhoK (1 / 2) 1 = 1 / 4 := by
  rw [rhoK_one]; grind

theorem rho2_half : rhoK (1 / 2) 2 = 2 / 5 := by
  rw [rhoK_two]; grind

theorem rho3_half : rhoK (1 / 2) 3 = 29 / 56 := by
  simp [rhoK, phasePairs, rhoTerms, ettTerm, lsum]; grind

theorem rho4_half : rhoK (1 / 2) 4 = 124 / 205 := by
  simp [rhoK, phasePairs, rhoTerms, ettTerm, lsum]; grind

/-- **report phase erratum witness**: `m^2 rho_2(1/2) = 1/10 > 1/16 = m^4`.
This refutes the earlier report Lemma 2.3 per-cube bound `||P_x phi||^2 <= m^4`
in the constrained layered sign-character model; the valid ceiling is `m^2`. -/
theorem phase_m4_refuted :
    (1 / 2 : Rat) ^ 2 * rhoK (1 / 2) 2 > (1 / 2 : Rat) ^ 4 := by
  rw [rho2_half]; grind

theorem phase_m4_witness_value :
    (1 / 2 : Rat) ^ 2 * rhoK (1 / 2) 2 = 1 / 10 := by
  rw [rho2_half]; grind

theorem phase_overstate_ratio :
    ((1 / 2 : Rat) ^ 2 * rhoK (1 / 2) 2) / ((1 / 2 : Rat) ^ 4) = 8 / 5 := by
  rw [rho2_half]; grind

/-- Binomial coefficient (Pascal recursion, core `Init` has no `Nat.choose`). -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- One binomial-weight term of the exact `rho_K` count formula for the sign
character: `(A-B)^2/(A+B)` with `A = (1+m)^n (1-m)^(K-n)`, `B` swapped. -/
def rhoTerm (m : Rat) (K n : Nat) : Rat :=
  let A := (1 + m) ^ n * (1 - m) ^ (K - n)
  let B := (1 - m) ^ n * (1 + m) ^ (K - n)
  (A - B) ^ 2 / (A + B)

/-- Closed binomial-count form for `K = 6` (`sum_n C(6,n) ... / 2^7`). -/
def rho6Count (m : Rat) : Rat :=
  (1 / (2 : Rat) ^ 7) * (
    (1 : Rat) * rhoTerm m 6 0 + 6 * rhoTerm m 6 1 + 15 * rhoTerm m 6 2 +
    20 * rhoTerm m 6 3 + 15 * rhoTerm m 6 4 + 6 * rhoTerm m 6 5 + 1 * rhoTerm m 6 6)

/-- Closed binomial-count form for `K = 8`. -/
def rho8Count (m : Rat) : Rat :=
  (1 / (2 : Rat) ^ 9) * (
    (1 : Rat) * rhoTerm m 8 0 + 8 * rhoTerm m 8 1 + 28 * rhoTerm m 8 2 +
    56 * rhoTerm m 8 3 + 70 * rhoTerm m 8 4 + 56 * rhoTerm m 8 5 +
    28 * rhoTerm m 8 6 + 8 * rhoTerm m 8 7 + 1 * rhoTerm m 8 8)

theorem rho6_half : rho6Count (1 / 2) = 10942 / 14965 := by
  simp [rho6Count, rhoTerm]; grind

theorem rho8_half : rho8Count (1 / 2) = 7990648 / 9820033 := by
  simp [rho8Count, rhoTerm]; grind

theorem rho8_gt_eighth : (1 / 8 : Rat) < rho8Count (1 / 2) := by
  rw [rho8_half]; grind

/-- Corrected geometry-specific `BP_loc` rate `1 - m^2 Lambda^2 rho_K`. -/
def bplocRate (m lamSq rho : Rat) : Rat := 1 - m ^ 2 * lamSq * rho

/-- Sign character at `m=1/2`, `K=2`: geometry-specific rate `9/10`. -/
theorem sign_rate_K2_half :
    bplocRate (1 / 2) 1 (rhoK (1 / 2) 2) = 9 / 10 := by
  simp [bplocRate, rho2_half]; grind

/-- Sign character at `m=1/2`, `K=1`: `1 - m^2 rho_1 = 15/16`. -/
theorem sign_rate_K1_half :
    bplocRate (1 / 2) 1 (rhoK (1 / 2) 1) = 15 / 16 := by
  simp [bplocRate, rho1_half]; grind

/-- Uniform sign-character rate `1 - m^2 = 3/4` at `m = 1/2` (valid earlier report
Theorem 1, unaffected by the operator-norm erratum). -/
theorem sign_rate_uniform_half : (1 : Rat) - (1 / 2) ^ 2 = 3 / 4 := by grind

/-- SU(2) `Tr_fund` (`Lambda^2 = 1/4`, `Gmax = 2`) at legal interior
`m = 1/4`: uniform rate `1 - m^2 v/4 = 1 - 1/64 = 63/64`. -/
theorem su2_fund_rate_legal : (1 : Rat) - (1 / 4) ^ 2 * (1 / 4) = 63 / 64 := by grind

/-- SU(2) `Tr_fund` boundary limit `m -> 1/2`: uniform rate `15/16`, not
the withdrawn earlier report `127/128`. -/
theorem su2_fund_rate_boundary : (1 : Rat) - (1 / 2) ^ 2 * (1 / 4) = 15 / 16 := by grind

/-- SU(2) adjoint (`Lambda = 1/3`, `Gmax = 3`) at legal `m = 1/6`: `323/324`. -/
theorem su2_adjoint_rate : (1 : Rat) - (1 / 6) ^ 2 * (1 / 9) = 323 / 324 := by grind

/-- U(1) cosine class (`v = 1/2`, `Lambda = 1/2`, `Gmax = 1`) at `m = 1/2`:
uniform rate `1 - m^2 v/4 = 15/16`. -/
theorem u1_cos_rate : (1 : Rat) - (1 / 2) ^ 2 * (1 / 4) = 15 / 16 := by grind

/-! ### Legal-domain and withdrawn-rate arithmetic (E-report-C08-1) -/

theorem legal_m_quarter_fund : (1 / 4 : Rat) * 2 < 1 := by grind

theorem boundary_m_half_fund : (1 / 2 : Rat) * 2 = 1 := by grind

theorem withdrawn_127_overstates_boundary : (127 / 128 : Rat) - 15 / 16 = 7 / 128 := by grind

theorem withdrawn_127_overstates_legal : (127 / 128 : Rat) - 63 / 64 = 1 / 128 := by grind

theorem withdrawn_511_overstates_boundary : (15 / 16 : Rat) < 511 / 512 := by grind

theorem beta4_sq_value : (1 : Rat) / 32 = 1 / 32 := by grind

theorem m2_beta4_sq : (1 / 4 : Rat) ^ 2 * (1 / 32) = 1 / 512 := by grind

/-! ### D8 `chi_2` coherent-sum erratum: `Lambda` vs single-mode `beta_n` -/

/-- `Lambda^2 = (c/d)^2` with `c = 1`, `d = 2`: `1/4`. -/
theorem d8_lambda_sq : ((1 : Rat) / 2) ^ 2 = 1 / 4 := by grind

/-- Single chain mode norm squared `beta_2^2 = c^2/d^3 = 1/8`. -/
theorem d8_beta2_sq : (1 : Rat) / 2 ^ 3 = 1 / 8 := by grind

/-- Single chain mode norm squared `beta_4^2 = c^2/d^5 = 1/32`. -/
theorem d8_beta4_sq : (1 : Rat) / 2 ^ 5 = 1 / 32 := by grind

/-- Operator-norm / single-mode ratio `Lambda^2/beta_2^2 = d^(n-1) = 2`. -/
theorem d8_ratio_two : ((1 : Rat) / 2 ^ 2) / (1 / 2 ^ 3) = 2 := by grind

/-- Operator-norm / single-mode ratio `Lambda^2/beta_4^2 = d^(n-1) = 8`. -/
theorem d8_ratio_four : ((1 : Rat) / 2 ^ 2) / (1 / 2 ^ 5) = 8 := by grind

/-- The coherent block has `d^(n-1)` identical intermediate modes; normalized
sum of `N` identical mode images amplifies squared norm by `N`:
`8 * beta_4^2 = Lambda^2` and `2 * beta_2^2 = Lambda^2`. -/
theorem d8_coherent_gain_two : (2 : Rat) * (1 / 8) = 1 / 4 := by grind

theorem d8_coherent_gain_four : (8 : Rat) * (1 / 32) = 1 / 4 := by grind

/-- Exact D8 `chi_2` posterior moment at `m = 1/4` via the group-value count
distribution (`g = +2` weight `(1+2m)`, `-2` weight `(1-2m)`, `0` on 6
elements); `d8Inner`/`d8Sum` sum over `(n_+, n_-, n_0)`. -/
def d8Inner (m : Rat) (K nplus : Nat) : (r : Nat) → Rat
  | 0 => 0
  | r + 1 =>
      let nminus := r
      let n0 := K - nplus - nminus
      let A := (1 + 2 * m) ^ nplus * (1 - 2 * m) ^ nminus
      let B := (1 - 2 * m) ^ nplus * (1 + 2 * m) ^ nminus
      let count := choose K nplus * choose (K - nplus) nminus * 6 ^ n0
      d8Inner m K nplus r + (count : Rat) * (A - B) ^ 2 / (A + B)

def d8Sum (m : Rat) (K : Nat) : (r : Nat) → Rat
  | 0 => 0
  | r + 1 => d8Sum m K r + d8Inner m K r (K - r + 1)

def rhoD8 (m : Rat) (K : Nat) : Rat :=
  (1 / (2 * (8 : Rat) ^ K)) * d8Sum m K (K + 1)

theorem rhoD8_one : rhoD8 (1 / 4) 1 = 1 / 16 := by
  simp [rhoD8, d8Sum, d8Inner, choose]; grind

theorem rhoD8_two : rhoD8 (1 / 4) 2 = 19 / 160 := by
  simp [rhoD8, d8Sum, d8Inner, choose]; grind

theorem rhoD8_four : rhoD8 (1 / 4) 4 = 159053 / 734720 := by
  simp [rhoD8, d8Sum, d8Inner, choose]; grind

/-- `rho_4(D8 chi_2, m=1/4) = 159053/734720 > 1/8 = beta_4^2/Lambda^2`. -/
theorem rhoD8_four_gt_eighth : (1 / 8 : Rat) < rhoD8 (1 / 4) 4 := by
  rw [rhoD8_four]; grind

theorem rhoD8_one_eq_m2v : rhoD8 (1 / 4) 1 = (1 / 4 : Rat) ^ 2 := by
  rw [rhoD8_one]; grind

/-- **E-report-C08-1 counterexample core**: given the inherited martingale
monotonicity `rho_240 >= rho_4` for the D8 `chi_2` posterior at `m = 1/4`,
the geometry-specific cube bound `m^2 Lambda^2 rho_240` exceeds the claimed
`m^2 beta_4^2 = 1/512`. -/
theorem d8_beta4_counterexample {rho240 : Rat}
    (hmono : rho240 ≥ rhoD8 (1 / 4) 4) :
    (1 / 4 : Rat) ^ 2 * (1 / 4) * rho240 > (1 / 4 : Rat) ^ 2 * (1 / 32) := by
  have h1 : (1 / 4 : Rat) ^ 2 * (1 / 4) * rho240 ≥
      (1 / 4 : Rat) ^ 2 * (1 / 4) * rhoD8 (1 / 4) 4 := by
    have hpos : (0 : Rat) ≤ (1 / 4 : Rat) ^ 2 * (1 / 4) := by grind
    exact Rat.mul_le_mul_of_nonneg_left hmono hpos
  rw [rhoD8_four] at h1
  have hstrict : (1 / 4 : Rat) ^ 2 * (1 / 4) * (159053 / 734720) >
      (1 / 4 : Rat) ^ 2 * (1 / 32) := by grind
  have hle : (1 / 4 : Rat) ^ 2 * (1 / 32) ≤
      (1 / 4 : Rat) ^ 2 * (1 / 4) * rho240 :=
    Rat.le_trans (Rat.le_of_lt hstrict) h1
  have hne : (1 / 4 : Rat) ^ 2 * (1 / 4) * rho240 ≠
      (1 / 4 : Rat) ^ 2 * (1 / 32) := by
    intro heq
    grind
  exact Rat.lt_of_le_of_ne hle (fun h0 => hne h0.symm)

/-! ## 2. C08-L4: four-block `W`-floors `2/3` and `6/7` -/

/-- Coordinates `(x,y)` are coefficients in the `W`-basis `{f_0,f_1}` where
`f_0(U) = (-1)^{U_0+U_1}`, `f_1(U) = (-1)^{U_2+U_3}` on the 1D Z2 `M=4->2`
ring.  Haar weights `(1,1)`: Gram `I`, `W`-block `L = (3/2) I`, `T_c = I`. -/
def haarT (x y : Rat) : Rat := x ^ 2 + y ^ 2

def haarL (x y : Rat) : Rat := (3 / 2) * (x ^ 2 + y ^ 2)

/-- Haar `W`-floor: `max <f,T_c f>/<f,L' f> = 2/3`, attained by every
nonzero vector (in particular `(1,0)`). -/
theorem haar_W_floor (x y : Rat) :
    haarT x y ≤ (2 / 3) * haarL x y := by
  simp [haarT, haarL]; grind

theorem haar_W_floor_attained :
    haarT 1 0 = (2 / 3) * haarL 1 0 ∧ 0 < haarL 1 0 := by
  simp [haarT, haarL]; grind

/-- Holonomy-sector weights `(w_0,w_1) = (3,1)` (gauge-invariant weight, one
sector with holonomy 1): Gram `[[1,1/2],[1/2,1]]`, `W`-block
`L = [[11/8,1/2],[1/2,11/8]]`, `T_c = (3/4) I`. -/
def w31T (x y : Rat) : Rat := (3 / 4) * (x ^ 2 + y ^ 2)

def w31L (x y : Rat) : Rat := (11 / 8) * (x ^ 2 + y ^ 2) + x * y

/-- Exact completing-the-square identity: `(6/7) L - T = (3/7)(x+y)^2`. -/
theorem w31_floor_identity (x y : Rat) :
    (6 / 7) * w31L x y - w31T x y = (3 / 7) * (x + y) ^ 2 := by
  simp [w31L, w31T]; grind

/-- Weights `(3,1)` `W`-floor: `T_c <= (6/7) L'` on all of `W`. -/
theorem w31_W_floor (x y : Rat) :
    w31T x y ≤ (6 / 7) * w31L x y := by
  have h := w31_floor_identity x y
  have hsq : 0 ≤ (3 / 7 : Rat) * (x + y) ^ 2 :=
    Rat.mul_nonneg (by grind) (rat_sq_nonneg (x + y))
  grind

/-- `6/7` is attained at `(1,-1)` and `L'(1,-1) > 0`, so the maximum
generalized ratio on `W` is exactly `6/7`. -/
theorem w31_W_floor_attained :
    w31T 1 (-1) = (6 / 7) * w31L 1 (-1) ∧ 0 < w31L 1 (-1) := by
  simp [w31L, w31T]; grind

/-- **Corrected four-block Schur criterion (sufficiency core).**  For the
`W ⊕ K_g` block quadratic form `alpha x^2 + 2 beta xy + gamma y^2` (with
`alpha = L_W - C_B^{-1} T_W`, `beta = B`, `gamma = L_K - C_A^{-1}` in scalar
model form), `gamma > 0` and `0 <= alpha - beta^2/gamma` imply nonnegativity
on all `(x,y)`.  This is the completing-the-square proof of the repaired
criterion replacing the refuted two-block formula. -/
theorem four_block_schur_suff {alpha beta gamma x y : Rat}
    (hg : 0 < gamma) (hschur : 0 ≤ alpha - beta ^ 2 / gamma) :
    0 ≤ alpha * x ^ 2 + 2 * beta * x * y + gamma * y ^ 2 := by
  have hsq : 0 ≤ (y + beta * x / gamma) ^ 2 := rat_sq_nonneg (y + beta * x / gamma)
  have hsqx : 0 ≤ x ^ 2 := rat_sq_nonneg x
  have h1 : 0 ≤ gamma * (y + beta * x / gamma) ^ 2 := Rat.mul_nonneg (Rat.le_of_lt hg) hsq
  have h2 : 0 ≤ (alpha - beta ^ 2 / gamma) * x ^ 2 := Rat.mul_nonneg hschur hsqx
  have hid : alpha * x ^ 2 + 2 * beta * x * y + gamma * y ^ 2 =
      gamma * (y + beta * x / gamma) ^ 2 + (alpha - beta ^ 2 / gamma) * x ^ 2 := by
    have hgne : gamma ≠ 0 := Rat.ne_of_gt hg
    grind
  rw [hid]
  exact Rat.add_nonneg h1 h2

/-- Necessity core: nonnegativity of the block quadratic form for all `x,y`
forces `0 <= gamma` and, when `gamma != 0`, `0 <= gamma*alpha - beta^2`
(equivalently `alpha >= beta^2/gamma` for `gamma > 0`). -/
theorem four_block_schur_nec {alpha beta gamma : Rat}
    (h : ∀ x y, 0 ≤ alpha * x ^ 2 + 2 * beta * x * y + gamma * y ^ 2) :
    0 ≤ gamma ∧ (gamma ≠ 0 → 0 ≤ gamma * alpha - beta ^ 2) := by
  constructor
  · have h01 := h 0 1
    grind
  · intro hgne
    rcases rat_lt_or_gt_of_ne hgne with hneg | hpos
    · have h01 := h 0 1
      grind
    · have hx := h 1 (-beta / gamma)
      have hEq : alpha * 1 ^ 2 + 2 * beta * 1 * (-beta / gamma) +
          gamma * (-beta / gamma) ^ 2 = alpha - beta ^ 2 / gamma := by
        have hg0 : gamma ≠ 0 := Rat.ne_of_gt hpos
        grind
      rw [hEq] at hx
      have hm := Rat.mul_nonneg (Rat.le_of_lt hpos) hx
      have hEq2 : gamma * (alpha - beta ^ 2 / gamma) = gamma * alpha - beta ^ 2 := by
        have hg0 : gamma ≠ 0 := Rat.ne_of_gt hpos
        grind
      rwa [hEq2] at hm

/-- Sign of the `K_g` `C_A`-floor term: the corrected criterion requires the
`K_g` block `gamma = L_K - C_A^{-1}` and the Schur complement of the `W`
block `alpha - beta^2/gamma >= 0`, with the `W` `C_B^{-1} T_W` term inside
`alpha`. -/
theorem four_block_criterion_form {LW TW B LK CAinv CBinv : Rat}
    (hLK : 0 < LK - CAinv)
    (hW : 0 ≤ (LW - CBinv * TW) - B ^ 2 / (LK - CAinv))
    (x y : Rat) :
    0 ≤ (LW - CBinv * TW) * x ^ 2 + 2 * B * x * y + (LK - CAinv) * y ^ 2 :=
  four_block_schur_suff hLK hW

/-! ## 3. C08-L7: zero-coupling sharp margin `1+2/n`, anchor counts, coefficients -/

/-- Actual plaquette anchor union count `n^3(n+2) = ((n+1)^2-1)n^2`. -/
def anchorCount (n : Nat) : Nat := n ^ 3 * (n + 2)

/-- Four-corner overcount `(n+1)^2 n^2`. -/
def fourCornerCount (n : Nat) : Nat := (n + 1) ^ 2 * n ^ 2

/-- Exact anchor identity: the four-corner count exceeds the true three-base
anchor union by exactly `n^2`. -/
theorem anchor_identity_nat (n : Nat) :
    fourCornerCount n = anchorCount n + n ^ 2 := by
  simp [fourCornerCount, anchorCount]; grind

theorem anchor_identity_rat (n : Rat) :
    (n + 1) ^ 2 * n ^ 2 - n ^ 3 * (n + 2) = n ^ 2 := by grind

theorem anchor_identity_rat' (n : Rat) :
    (n + 1) ^ 2 * n ^ 2 = n ^ 3 * (n + 2) + n ^ 2 := by grind

/-- Quotient identity: `n^3(n+2)/n^4 = 1 + 2/n`. -/
theorem zero_coupling_quotient (n : Rat) (hn : n ≠ 0) :
    (n ^ 3 * (n + 2)) / n ^ 4 = 1 + 2 / n := by
  have hn4 : n ^ 4 ≠ 0 := rat_pow_four_ne_zero hn
  grind

/-- Quotient overcount: `(1+1/n)^2 - (1+2/n) = 1/n^2`. -/
theorem four_corner_overcount (n : Rat) (hn : n ≠ 0) :
    (1 + 1 / n) ^ 2 - (1 + 2 / n) = 1 / n ^ 2 := by
  have hn2 : n ^ 2 ≠ 0 := by
    intro h; exact hn (by grind)
  grind

/-- Corrected zero-coupling sharp margin `1+2/n` is strictly below the earlier report
overcount `(1+1/n)^2` for every `n > 0`; the overestimate is `1/n^2`. -/
theorem zero_coupling_sharp_lt_old (n : Rat) (hn : 0 < n) :
    1 + 2 / n < (1 + 1 / n) ^ 2 := by
  have h := four_corner_overcount n (Rat.ne_of_gt hn)
  have hn2 : 0 < n ^ 2 := Rat.pow_pos hn
  have hpos : 0 < 1 / n ^ 2 := rat_div_pos (by grind) hn2
  grind

theorem zero_margin_two : (1 : Rat) + 2 / 2 = 2 := by grind
theorem zero_margin_three : (1 : Rat) + 2 / 3 = 5 / 3 := by grind
theorem zero_margin_four : (1 : Rat) + 2 / 4 = 3 / 2 := by grind
theorem zero_margin_eight : (1 : Rat) + 2 / 8 = 5 / 4 := by grind
theorem zero_margin_sixteen : (1 : Rat) + 2 / 16 = 9 / 8 := by grind

theorem four_corner_two : (1 + 1 / 2 : Rat) ^ 2 = 9 / 4 := by grind
theorem overcount_two : (9 / 4 : Rat) - 2 = 1 / 4 := by grind

theorem anchor_two : anchorCount 2 = 32 := by decide
theorem four_corner_count_two : fourCornerCount 2 = 36 := by decide
theorem anchor_three : anchorCount 3 = 135 := by decide
theorem four_corner_count_three : fourCornerCount 3 = 144 := by decide
theorem anchor_four : anchorCount 4 = 384 := by decide
theorem four_corner_count_four : fourCornerCount 4 = 400 := by decide
theorem anchor_eight : anchorCount 8 = 5120 := by decide
theorem four_corner_count_eight : fourCornerCount 8 = 5184 := by decide

/-! ### Positive-`beta` coefficient correction `3/(16n')` vs `3/(4 n'^4)` -/

theorem coeff_ratio_two :
    ((3 : Rat) / (16 * 2)) / (3 / (4 * (2 : Rat) ^ 4)) = 2 := by grind

theorem coeff_ratio_three :
    ((3 : Rat) / (16 * 3)) / (3 / (4 * (3 : Rat) ^ 4)) = 27 / 4 := by grind

theorem coeff_ratio_four :
    ((3 : Rat) / (16 * 4)) / (3 / (4 * (4 : Rat) ^ 4)) = 16 := by grind

/-- `3/(16 n') > 3/(4 n'^4)` for `n' >= 2` (strict for `n' > 1`). -/
theorem sharp_coeff_gt_old {n : Rat} (hn : 2 ≤ n) :
    3 / (4 * n ^ 4) < 3 / (16 * n) := by
  have hnpos : 0 < n := by grind
  have hn2 : 0 < n ^ 2 := Rat.pow_pos hnpos
  have hn4 : 0 < n ^ 4 := by
    have h : n ^ 4 = n ^ 2 * n ^ 2 := by grind
    rw [h]; exact Rat.mul_pos hn2 hn2
  have hdm2 : 0 ≤ n - 2 := by grind
  have hdp2 : 0 ≤ n + 2 := by grind
  have hmul := Rat.mul_nonneg hdm2 hdp2
  have hexp : (n - 2) * (n + 2) = n ^ 2 - 4 := by grind
  have hn2ge : (4 : Rat) ≤ n ^ 2 := by grind
  have hn3ge : (8 : Rat) ≤ n ^ 3 := by
    have h1 : 0 ≤ n - 2 := hdm2
    have h2 : 0 ≤ n ^ 2 + 2 * n + 4 := by grind
    have hm := Rat.mul_nonneg h1 h2
    have hexp2 : (n - 2) * (n ^ 2 + 2 * n + 4) = n ^ 3 - 8 := by grind
    grind
  have hnum : 0 < 3 * (n ^ 3 - 4) := by grind
  have hden : 0 < 16 * n ^ 4 := Rat.mul_pos (by grind) hn4
  have hdiff : 3 / (16 * n) - 3 / (4 * n ^ 4) = (3 * (n ^ 3 - 4)) / (16 * n ^ 4) := by
    have hn0 : n ≠ 0 := Rat.ne_of_gt hnpos
    have hn40 : n ^ 4 ≠ 0 := Rat.ne_of_gt hn4
    grind
  have hpos : 0 < 3 / (16 * n) - 3 / (4 * n ^ 4) := by
    rw [hdiff]
    exact rat_div_pos hnum hden
  grind

/-! ### Separator / rate coefficient arithmetic `(b^2-1)^2/b^4` -/

theorem separator_coeff_two : ((2 : Rat) ^ 2 - 1) ^ 2 / (2 : Rat) ^ 4 = 9 / 16 := by grind

theorem separator_coeff_four : ((4 : Rat) ^ 2 - 1) ^ 2 / (4 : Rat) ^ 4 = 225 / 256 := by grind

theorem separator_coeff_eight : ((8 : Rat) ^ 2 - 1) ^ 2 / (8 : Rat) ^ 4 = 3969 / 4096 := by grind

theorem separator_coeff_two_capacity :
    ((2 : Rat) ^ 2 - 1) ^ 2 / (2 : Rat) ^ 4 * (1 / 2) ^ 2 * 1 = 9 / 64 := by grind

/-- `[(b^2-1)^2/b^4] = (1 - 1/b^2)^2` and is at most 1 for `b >= 1`. -/
theorem sharp_ceiling (b : Rat) (hb : b ≠ 0) :
    (1 - 1 / b ^ 2) ^ 2 = (b ^ 2 - 1) ^ 2 / b ^ 4 := by
  have hb2 : b ^ 2 ≠ 0 := by
    intro h; exact hb (by grind)
  grind

/-- SU(2) universal arithmetic core: with Parseval `v = c^2` and any irrep
dimension `d >= 2`, `Lambda^2 = c^2/d^2 <= v/4`.  (Parseval itself is an
inherited class-function theorem, not formalized here.) -/
theorem su2_universal_arithmetic {c d v : Rat} (hv : v = c ^ 2)
    (hd : 2 ≤ d) : c ^ 2 / d ^ 2 ≤ v / 4 := by
  have hc2 : 0 ≤ c ^ 2 := rat_sq_nonneg c
  have hdpos : 0 < d := by grind
  have hd2pos : 0 < d ^ 2 := Rat.pow_pos hdpos
  have hdm2 : 0 ≤ d - 2 := by grind
  have hdp2 : 0 ≤ d + 2 := by grind
  have hmul := Rat.mul_nonneg hdm2 hdp2
  have hexp : (d - 2) * (d + 2) = d ^ 2 - 4 := by grind
  have hd2ge : (4 : Rat) ≤ d ^ 2 := by grind
  have hle : c ^ 2 * 4 ≤ c ^ 2 * d ^ 2 :=
    Rat.mul_le_mul_of_nonneg_left hd2ge hc2
  have hden4d : 0 < 4 * d ^ 2 := Rat.mul_pos (by grind) hd2pos
  have hinv : 0 ≤ 1 / (4 * d ^ 2) :=
    Rat.le_of_lt (rat_div_pos (by grind) hden4d)
  have hm := Rat.mul_le_mul_of_nonneg_right hle hinv
  have e1 : c ^ 2 * 4 * (1 / (4 * d ^ 2)) = c ^ 2 / d ^ 2 := by
    have hd20 : d ^ 2 ≠ 0 := Rat.ne_of_gt hd2pos
    grind
  have e2 : c ^ 2 * d ^ 2 * (1 / (4 * d ^ 2)) = c ^ 2 / 4 := by
    have hd20 : d ^ 2 ≠ 0 := Rat.ne_of_gt hd2pos
    grind
  rw [e1, e2] at hm
  rw [hv]
  exact hm

end YM.W51_157
