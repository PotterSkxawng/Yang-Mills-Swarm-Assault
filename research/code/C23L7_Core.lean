/-!
Machine-checkable exact finite/rational core for reproducibility and errata.

Pure Lean 4 core (no Mathlib).  No `sorry`, no `native_decide`, no custom
axioms: every theorem below is closed by kernel `decide` on structurally
recursive Nat-pair rational arithmetic (no irreducible Rat operations), so the
kernel reduces the closed computation directly.  `#print axioms` output is
recorded in the run log.

Covered finite statements:
  B. Weighted-coherence erratum exact integer/rational identities:
     N_touch = n^2(n+1)(n+3) vs stale n^2(n+2)^2; L(4)=1/80,
     W(4)=3/224, W(6)=65/9072, R_coh^(1)(4)=120/7, sup W = 3/224
     (finite monotonicity n'=4..400), rate budget 3/(4n^2), 5/(4n^2).
  A. Exact rational sign certificates for the two threshold functions
     Phi_MAC (coeffs 8,16,32,64) and Phi_* (coeffs 1,3,9,27) vs 2/137 at
     rational points, using exact truncated-Taylor lower/upper bounds for exp.
  C. Exact rational two-sided bounds from the artanh series proving
     72.424706 < 45 ln 5 < 72.424707 and 45 ln 5 > 72.412725 (Z5 erratum),
     and 31.191623 < 45 ln 2 < 31.191624.

Labels: these are kernel-checked finite rational computations.  The analytic
inequalities used to justify the exp and log bounds (Taylor remainder /
geometric tail) are stated in the accompanying report and audited
independently in the exact-rational Python checker.  No actual 4D SU(2)
Wilson statement is proved here.
-/

namespace C23L7

/-! ### Nonnegative rational pairs (Nat numerator, Nat denominator); no gcd reduction -/

abbrev Q := Nat × Nat

def qMul (a b : Q) : Q := (a.1 * b.1, a.2 * b.2)
def qAdd (a b : Q) : Q := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
def qScale (a : Q) (k : Nat) : Q := (a.1 * k, a.2)
def qDivNat (a : Q) (k : Nat) : Q := (a.1, a.2 * k)
def qDiv (a b : Q) : Q := (a.1 * b.2, a.2 * b.1)
def qSub (a b : Q) : Q := (a.1 * b.2 - b.1 * a.2, a.2 * b.2)
def qSubOne (a : Q) : Q := (a.1 - a.2, a.2)

def qPow : Q → Nat → Q
  | _, 0 => (1, 1)
  | q, k + 1 => qMul (qPow q k) q

/-- strict order on positive-denominator rational pairs -/
def qLt (a b : Q) : Bool := decide (a.1 * b.2 < b.1 * a.2)

def qEq (a b : Q) : Bool := decide (a.1 * b.2 = b.1 * a.2)

/-! ### Exact truncated-Taylor bounds for exp(q), q >= 0 -/

/-- Returns (partial sum through q^K/K!, term_K = q^K/K!). -/
def expSumPair (q : Q) : Nat → Q → Nat → Q → Q × Q
  | 0, term, _, s => (s, term)
  | steps + 1, term, j, s =>
      let term' := qDivNat (qMul term q) (j + 1)
      expSumPair q steps term' (j + 1) (qAdd s term')

def expLo (q : Q) (K : Nat) : Q :=
  (expSumPair q K (1, 1) 0 (1, 1)).1

/-- Upper bound: partial sum + next/(1 - q/(K+2)), where next = q^(K+1)/(K+1)!. -/
def expHi (q : Q) (K : Nat) : Q :=
  let p := expSumPair q K (1, 1) 0 (1, 1)
  let next := qDivNat (qMul p.2 q) (K + 1)
  let oneMinusRatio : Q := ((K + 2) * q.2 - q.1, (K + 2) * q.2)
  qAdd p.1 (qDiv next oneMinusRatio)

def termLo (u : Q) (w : Nat) : Q :=
  qPow (qAdd (1, 1) (qMul u u)) w

def termHi (u : Q) (w : Nat) : Q :=
  qPow (qAdd (1, 1) (qMul u u)) w

def phiPLo (x : Q) (c0 c1 c2 c3 : Nat) (K : Nat) : Q :=
  qMul (qMul (termLo (qSubOne (expLo (qScale x c0) K)) 8)
             (termLo (qSubOne (expLo (qScale x c1) K)) 4))
       (qMul (termLo (qSubOne (expLo (qScale x c2) K)) 2)
             (termLo (qSubOne (expLo (qScale x c3) K)) 1))

def phiPHi (x : Q) (c0 c1 c2 c3 : Nat) (K : Nat) : Q :=
  qMul (qMul (termHi (qSubOne (expHi (qScale x c0) K)) 8)
             (termHi (qSubOne (expHi (qScale x c1) K)) 4))
       (qMul (termHi (qSubOne (expHi (qScale x c2) K)) 2)
             (termHi (qSubOne (expHi (qScale x c3) K)) 1))

def targetLo (K : Nat) : Q := expLo (1, 137) K
def targetHi (K : Nat) : Q := expHi (1, 137) K

/-- T1: Phi_MAC(1/8192) < 2/137 -/
theorem threshold_MAC_1_8192_below :
    qLt (phiPHi (1, 8192) 8 16 32 64 4) (targetLo 4) = true := by decide

/-- T2: Phi_*(1/8192) < 2/137 -/
theorem threshold_star_1_8192_below :
    qLt (phiPHi (1, 8192) 1 3 9 27 4) (targetLo 4) = true := by decide

/-- T3: Phi_MAC(9544/10^7) < 2/137 -/
theorem threshold_MAC_lo_bracket_below :
    qLt (phiPHi (9544, 10000000) 8 16 32 64 4) (targetLo 4) = true := by decide

/-- T4: Phi_MAC(9545/10^7) > 2/137 -/
theorem threshold_MAC_hi_bracket_above :
    qLt (targetHi 4) (phiPLo (9545, 10000000) 8 16 32 64 4) = true := by decide

/-- T5: Phi_*(9545/10^7) < 2/137 -/
theorem threshold_star_at_MAC_hi_bracket_below :
    qLt (phiPHi (9545, 10000000) 1 3 9 27 4) (targetLo 4) = true := by decide

/-- T6: Phi_*(271157/10^8) < 2/137 -/
theorem threshold_star_lo_bracket_below :
    qLt (phiPHi (271157, 100000000) 1 3 9 27 4) (targetLo 4) = true := by decide

/-- T7: Phi_*(271158/10^8) > 2/137 -/
theorem threshold_star_hi_bracket_above :
    qLt (targetHi 4) (phiPLo (271158, 100000000) 1 3 9 27 4) = true := by decide

/-- T8: Phi_MAC(271157/10^8) > 2/137 (roots are distinct and ordered) -/
theorem threshold_MAC_at_star_lo_bracket_above :
    qLt (targetHi 4) (phiPLo (271157, 100000000) 8 16 32 64 4) = true := by decide

/-- T9: Phi_MAC(271158/10^8) > 2/137 -/
theorem threshold_MAC_at_star_hi_bracket_above :
    qLt (targetHi 4) (phiPLo (271158, 100000000) 8 16 32 64 4) = true := by decide

/-- T10: Phi_*(1/1000) < 2/137 -/
theorem threshold_star_1_1000_below :
    qLt (phiPHi (1, 1000) 1 3 9 27 4) (targetLo 4) = true := by decide

/-- T11: Phi_MAC(1/1000) > 2/137 -/
theorem threshold_MAC_1_1000_above :
    qLt (targetHi 4) (phiPLo (1, 1000) 8 16 32 64 4) = true := by decide

/-! ### B. Weighted-coherence erratum exact integer/rational identities -/

def touchCorrected (n : Nat) : Nat := n * n * (n + 1) * (n + 3)
def touchStale (n : Nat) : Nat := n * n * (n + 2) * (n + 2)

theorem touch_corrected_values :
    touchCorrected 2 = 60 ∧ touchCorrected 3 = 216 ∧ touchCorrected 4 = 560 ∧
    touchCorrected 5 = 1200 ∧ touchCorrected 6 = 2268 ∧ touchCorrected 7 = 3920 := by decide

theorem touch_stale_values :
    touchStale 2 = 64 ∧ touchStale 3 = 225 ∧ touchStale 4 = 576 ∧
    touchStale 5 = 1225 ∧ touchStale 6 = 2304 ∧ touchStale 7 = 3969 := by decide

/-- stale - corrected = n^2 for n = 2..30, expressed without subtraction -/
theorem touch_difference_identity_n2_to_30 :
    (List.range 29).all (fun k =>
      let n := k + 2
      (touchStale n == touchCorrected n + n * n)) = true := by decide

/-- a/b = c/d via cross multiplication (all denominators positive) -/
def fracEq (a b c d : Nat) : Bool := decide (a * d = c * b)
def fracLt (a b c d : Nat) : Bool := decide (a * d < c * b)

/-- corrected L(g_P;beta_W) leading coefficient at n'=4 is 1/80 -/
theorem corrected_L_n4_eq_1_80 :
    fracEq (5 * 4 + 8) (16 * 4 * (4 + 1) * (4 + 3)) 1 80 = true := by decide

/-- stale L at n'=4 equals 7/576 -/
theorem stale_L_n4_eq_7_576 :
    fracEq (5 * 4 + 8) (16 * 4 * (4 + 2) * (4 + 2)) 7 576 = true := by decide

/-- corrected W at n'=4 is 3/224 -/
theorem corrected_W_n4_eq_3_224 :
    fracEq (7 * 16 + 8) (16 * 16 * (4 + 1) * (4 + 3)) 3 224 = true := by decide

/-- stale W at n'=4 equals 5/384 -/
theorem stale_W_n4_eq_5_384 :
    fracEq (7 * 16 + 8) (16 * 16 * (4 + 2) * (4 + 2)) 5 384 = true := by decide

/-- corrected W at n'=6 is 65/9072 -/
theorem corrected_W_n6_eq_65_9072 :
    fracEq (7 * 36 + 8) (16 * 36 * (6 + 1) * (6 + 3)) 65 9072 = true := by decide

/-- stale W at n'=6 equals 65/9216 -/
theorem stale_W_n6_eq_65_9216 :
    fracEq (7 * 36 + 8) (16 * 36 * (6 + 2) * (6 + 2)) 65 9216 = true := by decide

/-- R_coh^(1)(4) = 4*(7*16+8)/(5*4+8) = 120/7 (unchanged by the correction) -/
theorem R_coh_first_n4_eq_120_7 :
    fracEq (4 * (7 * 16 + 8)) (5 * 4 + 8) 120 7 = true := by decide

def wCorrND (n : Nat) : Nat × Nat :=
  (7 * n * n + 8, 16 * n * n * (n + 1) * (n + 3))

/-- W(n') strictly decreasing on even n' = 4..402 (finite check): sup is at n'=4 -/
theorem corrected_W_strictly_decreasing_even_4_to_400 :
    (List.range 198).all (fun k =>
      let n := 4 + 2 * k
      fracLt (wCorrND (n + 2)).1 (wCorrND (n + 2)).2 (wCorrND n).1 (wCorrND n).2) = true := by decide

/-- Rate budget: corrected BASE/SITE coefficients 3/(4n^2), 5/(4n^2) equal
    2*(3/(8n^2)), 2*(5/(8n^2)) and the R_coh<=C n'^2 / L<=1 / n'=2n form. -/
theorem rate_budget_coefficients_n1_to_20 :
    (List.range 20).all (fun k =>
      let n := k + 1
      fracEq 3 (4 * n * n) 6 (8 * n * n) &&
      fracEq 3 (4 * n * n) 3 ((2 * n) * (2 * n)) &&
      fracEq 5 (4 * n * n) 10 (8 * n * n) &&
      fracEq 5 (4 * n * n) 5 ((2 * n) * (2 * n))) = true := by decide

/-! ### C. Exact rational bounds for 45 ln 5 (Z5 erratum) and 45 ln 2 -/

/-- Partial sum of 2*sum_{j=0}^{K-1} t^(2j+1)/(2j+1), lower bound for ln((1+t)/(1-t)). -/
def lnAux (t : Q) : Nat → Nat → Q → Q → Q
  | 0, _, _, s => s
  | steps + 1, j, tp, s =>
      lnAux t steps (j + 1) (qMul (qMul tp t) t) (qAdd s (qDivNat tp (2 * j + 1)))

def lnPartial (t : Q) (K : Nat) : Q := qScale (lnAux t K 0 t (0, 1)) 2

def lnTail (t : Q) (K : Nat) : Q :=
  qDiv (qScale (qPow t (2 * K + 1)) 2)
       (qMul ((2 * K + 1, 1)) (qSub (1, 1) (qMul t t)))

/-- 45 ln 5 > 72.424706 (t = (5-1)/(5+1) = 2/3, K = 24) -/
theorem ln5_45_gt_72_424706 :
    qLt (72424706, 1000000) (qScale (lnPartial (2, 3) 24) 45) = true := by decide

/-- 45 ln 5 < 72.424707 -/
theorem ln5_45_lt_72_424707 :
    qLt (qScale (qAdd (lnPartial (2, 3) 24) (lnTail (2, 3) 24)) 45) (72424707, 1000000) = true := by decide

/-- 45 ln 5 > 72.412725: the printed Z5 table value is strictly below exact 45 ln 5 -/
theorem ln5_45_gt_printed_72_412725 :
    qLt (72412725, 1000000) (qScale (lnPartial (2, 3) 24) 45) = true := by decide

/-- 45 ln 2 > 31.191623 (t = 1/3, K = 8) -/
theorem ln2_45_gt_31_191623 :
    qLt (31191623, 1000000) (qScale (lnPartial (1, 3) 8) 45) = true := by decide

/-- 45 ln 2 < 31.191624 -/
theorem ln2_45_lt_31_191624 :
    qLt (qScale (qAdd (lnPartial (1, 3) 8) (lnTail (1, 3) 8)) 45) (31191624, 1000000) = true := by decide

/-! ### Axiom audit: every theorem must be axiom-free (not even propext/Classical.choice) -/

#print axioms touch_corrected_values
#print axioms touch_stale_values
#print axioms touch_difference_identity_n2_to_30
#print axioms corrected_L_n4_eq_1_80
#print axioms stale_L_n4_eq_7_576
#print axioms corrected_W_n4_eq_3_224
#print axioms stale_W_n4_eq_5_384
#print axioms corrected_W_n6_eq_65_9072
#print axioms stale_W_n6_eq_65_9216
#print axioms R_coh_first_n4_eq_120_7
#print axioms corrected_W_strictly_decreasing_even_4_to_400
#print axioms rate_budget_coefficients_n1_to_20
#print axioms threshold_MAC_1_8192_below
#print axioms threshold_star_1_8192_below
#print axioms threshold_MAC_lo_bracket_below
#print axioms threshold_MAC_hi_bracket_above
#print axioms threshold_star_at_MAC_hi_bracket_below
#print axioms threshold_star_lo_bracket_below
#print axioms threshold_star_hi_bracket_above
#print axioms threshold_MAC_at_star_lo_bracket_above
#print axioms threshold_MAC_at_star_hi_bracket_above
#print axioms threshold_star_1_1000_below
#print axioms threshold_MAC_1_1000_above
#print axioms ln5_45_gt_72_424706
#print axioms ln5_45_lt_72_424707
#print axioms ln5_45_gt_printed_72_412725
#print axioms ln2_45_gt_31_191623
#print axioms ln2_45_lt_31_191624

end C23L7
