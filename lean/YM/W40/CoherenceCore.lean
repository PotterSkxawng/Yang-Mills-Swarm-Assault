import Init

/-!
# CoherenceCore: kernel-checked rational/algebraic core for C05

Product-Gaussian straight-path coherence testbed and exact weighted-coherence laws.
Scope: finite-dimensional product-Gaussian testbed ONLY. No actual 4D SU(2) Wilson claim.
No Mathlib, no `sorry`, no new axioms; checked with Lean 4.37.0-rc2 `Init`.
-/

set_option linter.unusedVariables false

/-! ## 1. Elementary rational facts -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x * x := by
  have h : 0 ≤ x ∨ x ≤ 0 := Rat.le_total (a := (0 : Rat)) (b := x)
  cases h with
  | inl hx => exact Rat.mul_nonneg hx hx
  | inr hx =>
    have hnx : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg hnx hnx
    grind

theorem rat_div_pos (a b : Rat) (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem rat_two_pow_pos (m : Nat) : 0 < (2:Rat)^m := by
  cases m with
  | zero => show (0:Rat) < 1; grind
  | succ k =>
    rw [Rat.pow_succ]
    have ih := rat_two_pow_pos k
    have h2 : (0:Rat) < 2 := by grind
    exact Rat.mul_pos ih h2

theorem rat_two_pow_ge_one (m : Nat) : (1:Rat) ≤ (2:Rat)^m := by
  cases m with
  | zero => show (1:Rat) ≤ 1; grind
  | succ k =>
    rw [Rat.pow_succ]
    have ih := rat_two_pow_ge_one k
    have hpos := rat_two_pow_pos k
    grind

theorem rat_two_pow_gt_one (m : Nat) (hm : 1 ≤ m) : (1:Rat) < (2:Rat)^m := by
  cases m with
  | zero => omega
  | succ k =>
    rw [Rat.pow_succ]
    have hge := rat_two_pow_ge_one k
    have hpos := rat_two_pow_pos k
    grind

theorem lt_div_of_mul_lt (a b M : Rat) (hb : 0 < b) (h : M * b < a) : M < a / b := by
  rw [Rat.div_def]
  have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
  have h1 := Rat.mul_lt_mul_of_pos_right h hinv
  have hmul : b * b⁻¹ = 1 := Rat.mul_inv_cancel b (by grind)
  grind

theorem div_lt_of_mul_lt (a b M : Rat) (hb : 0 < b) (h : a < M * b) : a / b < M := by
  rw [Rat.div_def]
  have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
  have h1 := Rat.mul_lt_mul_of_pos_right h hinv
  have hmul : b * b⁻¹ = 1 := Rat.mul_inv_cancel b (by grind)
  grind

theorem div_mul_cancel_gen (X A B : Rat) (hA : A ≠ 0) :
    (X / A) * (A / B) = X / B := by
  have h : A⁻¹ * A = 1 := Rat.inv_mul_cancel A hA
  rw [Rat.div_def]
  grind

theorem div_div_sq (X B n : Rat) (hB : B ≠ 0) (hn : n ≠ 0) :
    (X / B) / n^2 = X / (n^2 * B) := by
  have hrev : (n^2 * B)⁻¹ = B⁻¹ * (n^2)⁻¹ := Rat.inv_mul_rev (n^2) B
  rw [Rat.div_def]
  grind

/-! ## 2. Cross-A Gram factorization (the exact algebraic core of the testbed Gram) -/

theorem cross_gram_compatible (pI pA pB pU : Rat) (hI : pI ≠ 0)
    (hU : pU = pA * pB / pI) :
    pU - pA * pB = pA * pB * (1 / pI - 1) := by
  grind

theorem cross_gram_incompatible (pA pB : Rat) :
    (0 : Rat) - pA * pB = -(pA * pB) := by
  grind

/-! ## 3. Single-edge two-sign family: exact laws and SIG-PACK bound -/

/-- Same-sign two states on one edge (same cut set `{e}` and same sign), weights
`w1,w2`, atom probability `p`.  Then `N = (w1+w2)^2 p(1-p)`, `D = (w1+w2) p(1-p)`. -/
theorem single_edge_same_sign_exact (p w1 w2 : Rat) :
    (w1^2 * (p - p^2) + w2^2 * (p - p^2) + w1*w2 * (p - p^2) + w1*w2 * (p - p^2)
        = (w1 + w2)^2 * (p - p^2)) ∧
    (w1 * (p - p^2) + w2 * (p - p^2) = (w1 + w2) * (p - p^2)) := by
  constructor <;> grind

/-- Opposite-sign two states on one edge share the cut `{e}` but have incompatible
signs: cross Gram entry is `-p^2`. -/
theorem single_edge_opposite_sign_exact (p w1 w2 : Rat) :
    (w1^2 * (p - p^2) + w2^2 * (p - p^2) + w1*w2 * (-(p^2)) + w2*w1 * (-(p^2))
        = (w1^2 + w2^2) * (p - p^2) - 2*w1*w2*p^2) ∧
    (w1 * (p - p^2) + w2 * (p - p^2) = (w1 + w2) * (p - p^2)) := by
  constructor <;> grind

/-- SIG-PACK for the opposite-sign single-edge family: if `0≤w1,w2≤M` and
`0≤p≤1`, then `N ≤ M D`. -/
theorem single_edge_opposite_sign_bound (p w1 w2 M : Rat)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hw1n : 0 ≤ w1) (hw1M : w1 ≤ M)
    (hw2n : 0 ≤ w2) (hw2M : w2 ≤ M) :
    (w1^2 + w2^2) * (p - p^2) - 2*w1*w2*p^2 ≤ M * ((w1 + w2) * (p - p^2)) := by
  have hp : 0 ≤ p - p^2 := by
    have h1 : p - p^2 = p * (1 - p) := by grind
    rw [h1]
    exact Rat.mul_nonneg hp0 (by grind)
  have hw1sq : w1^2 ≤ M * w1 := by
    have h := Rat.mul_le_mul_of_nonneg_right hw1M hw1n
    -- h : w1 * w1 ≤ M * w1
    grind
  have hw2sq : w2^2 ≤ M * w2 := by
    have h := Rat.mul_le_mul_of_nonneg_right hw2M hw2n
    grind
  have hcross : 0 ≤ 2*w1*w2*p^2 := by
    have hw12 : 0 ≤ w1*w2 := Rat.mul_nonneg hw1n hw2n
    have hpp : 0 ≤ p^2 := by
      have := rat_sq_nonneg p
      grind
    have h0 : (0:Rat) ≤ 2 := by grind
    have h2 : 0 ≤ 2 * (w1*w2) := Rat.mul_nonneg h0 hw12
    have := Rat.mul_nonneg h2 hpp
    grind
  have hsum : (w1^2 + w2^2) * (p - p^2) ≤ M * ((w1 + w2) * (p - p^2)) := by
    have hsq : w1^2 + w2^2 ≤ M * (w1 + w2) := by grind
    have := Rat.mul_le_mul_of_nonneg_right hsq hp
    grind
  grind

/-- Equal-weight single-edge ratio `(q-2)/(q-1)` for `p = 1/q`. -/
theorem single_edge_ratio_q (q M : Rat) (hq : q ≠ 0) (hq1 : q ≠ 1) (hM : M ≠ 0) :
    ((2*M^2 * ((1/q) - 2*(1/q)^2)) / (M * (2*M * ((1/q) - (1/q)^2))))
      = (q - 2) / (q - 1) := by
  grind

/-- At `q = 2^m` (`m≥1`), the equal-weight single-edge ratio is `(2^m-2)/(2^m-1)`. -/
theorem single_edge_ratio_pow (m : Nat) (hm : 1 ≤ m) (M : Rat) (hM : M ≠ 0) :
    (let q : Rat := (2:Rat)^m
     (2*M^2 * ((1/q) - 2*(1/q)^2)) / (M * (2*M * ((1/q) - (1/q)^2)))
      = (q - 2) / (q - 1)) := by
  intro q
  have hqpos : 0 < q := rat_two_pow_pos m
  have hqgt : (1:Rat) < q := rat_two_pow_gt_one m hm
  have hq : q ≠ 0 := by grind
  have hq1 : q ≠ 1 := by grind
  exact single_edge_ratio_q q M hq hq1 hM

/-! ## 4. Collinear adjacent pair: exact `n'=2` boundary and `n'=4` saturation -/

/-- `n'=2` collinear boundary.  Exact state counts: `N_I=16`; states
`A={e,f}, sig=(1,0)` count 8, `A={e}, sig=0` count 8, `A={f}, sig=1` count 8.
Then `N=12`, `D=11/2`, `B=30`. -/
theorem collinear_n2_values :
    ((8*8*((1/4:Rat) - (1/4)^2)
        + 8*8*((1/2:Rat) - (1/2)^2)
        + 8*8*((1/2:Rat) - (1/2)^2)
        + 2*8*8*(0 - (1/4)*(1/2))
        + 2*8*8*(0 - (1/4)*(1/2))
        + 2*8*8*((1/4:Rat) - (1/2)*(1/2))) = 12) ∧
    ((8*((1/4:Rat)*(1-1/4)) + 8*((1/2:Rat)*(1-1/2)) + 8*((1/2:Rat)*(1-1/2))) = 11/2) ∧
    ((16 + 8*(1-(1/4:Rat)) + 8*(1-(1/2:Rat)) + 8*(1-(1/2:Rat))) = 30) := by
  refine ⟨?_, ?_, ?_⟩ <;> grind

theorem collinear_n2_ratios :
    (12 : Rat) / (11/2) = 24/11 ∧
    (11/2 : Rat) / 30 = 11/60 ∧
    (12 : Rat) / (4 * 30) = 1/10 ∧
    (12 : Rat) / (11/2) < (2:Rat)^3 := by
  grind

/-- `n'=4` collinear saturation: two single-cut states of count 64, `p_A=1/2`,
`N_I=320`; then `R_coh=64=n'^3`, `L=1/12`, `R_w=1/3`. -/
theorem collinear_n4_saturation :
    (64*64*((1/2:Rat) - (1/2)^2) + 64*64*((1/2:Rat) - (1/2)^2) = 2048) ∧
    (64*((1/2:Rat)*(1-1/2)) + 64*((1/2:Rat)*(1-1/2)) = 32) ∧
    ((320 + 64*(1-(1/2:Rat)) + 64*(1-(1/2:Rat))) = 384) ∧
    ((2048 : Rat) / 32 = 64) ∧
    ((32 : Rat) / 384 = 1/12) ∧
    ((2048 : Rat) / (16 * 384) = 1/3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

/-! ## 5. Eight-edge vertex star: corrected weighted laws, Lemma L false, `K_W >= 2` -/

def star8N (n : Rat) : Rat := 2 * n^6
def star8D (n : Rat) : Rat := 2 * n^3
def star8B (n : Rat) : Rat := n^3 * (n + 8)

/-- Exact state counts map to the star8 closed forms:
`NI = n^3(n+4)`, `D = 8 n^3 (1/4) = 2n^3`, `B = NI + 8 n^3 (1/2) = n^3(n+8)`,
`N = 8 n^6 (1/4) = 2n^6`. -/
theorem star8_from_counts (n : Rat) :
    ((n^3*(n+4)) + 8*n^3*(1/2) = star8B n) ∧
    (8*n^3*(1/4) = star8D n) ∧
    (8*n^6*(1/4) = star8N n) := by
  unfold star8B star8D star8N
  grind

theorem star8_Rcoh (n : Rat) (hn : n ≠ 0) : star8N n / star8D n = n^3 := by
  unfold star8N star8D
  grind

theorem star8_L (n : Rat) (hn : n ≠ 0) (hn8 : n + 8 ≠ 0) :
    star8D n / star8B n = 2 / (n + 8) := by
  unfold star8D star8B
  grind

theorem star8_Rw (n : Rat) (hn : n ≠ 0) (hn8 : n + 8 ≠ 0) :
    star8N n / (n^2 * star8B n) = 2 * n / (n + 8) := by
  unfold star8N star8B
  grind

theorem star8_Rw_deficit (n : Rat) (hn8 : n + 8 ≠ 0) :
    2 - (2 * n) / (n + 8) = 16 / (n + 8) := by
  grind

/-- **Lemma L is false at `n'=10`**: `L = 1/9 > 1/10`. -/
theorem star8_lemmaL_false_n10 :
    star8D 10 / star8B 10 = 1/9 ∧ (1:Rat)/10 < star8D 10 / star8B 10 := by
  constructor
  · unfold star8D star8B; grind
  · unfold star8D star8B; grind

/-- For `n > 8`, star8 weighted coherence exceeds 1 (`K_W >= 1` refuted). -/
theorem star8_Rw_gt_one (n : Rat) (hn : 8 < n) :
    1 < star8N n / (n^2 * star8B n) := by
  have hn0 : n ≠ 0 := by grind
  have hn8 : n + 8 ≠ 0 := by grind
  rw [star8_Rw n hn0 hn8]
  apply lt_div_of_mul_lt
  · grind
  · grind

/-- For `n > 0`, star8 weighted coherence is strictly below 2; deficit `16/(n+8)`.
Hence `K_W >= 2` as supremum over `n'`. -/
theorem star8_Rw_lt_two (n : Rat) (hn : 0 < n) :
    star8N n / (n^2 * star8B n) < 2 := by
  have hn0 : n ≠ 0 := by grind
  have hn8 : n + 8 ≠ 0 := by grind
  rw [star8_Rw n hn0 hn8]
  apply div_lt_of_mul_lt
  · grind
  · grind

/-- Explicit unbounded sequence `n = 8(k+1)`: deficit `2 - R_w = 2/(k+2)`. -/
theorem star8_Rw_seq_deficit (k : Nat) :
    2 - (2 * (8*(k+1):Rat)) / ((8*(k+1):Rat) + 8) = 2 / ((k:Rat) + 2) := by
  grind

/-! ## 6. Four-edge vertex star: corrected weighted laws and prior-certificate erratum -/

def star4Num (n : Rat) : Rat := n^6 - n^3/4 + 15/256
def star4D (n : Rat) : Rat := n^3 + 15/256
def star4B (n : Rat) : Rat := n^4 + 2*n^3 - 1/16
def star4Den (n : Rat) : Rat := n^6 + 2*n^5 - n^2/16

theorem star4_Rcoh_law (n : Rat) (hD : star4D n ≠ 0) :
    star4Num n / star4D n
      = (n^6 - n^3/4 + 15/256) / (n^3 + 15/256) := by
  unfold star4Num star4D; grind

theorem star4_L_law (n : Rat) (hB : star4B n ≠ 0) :
    star4D n / star4B n
      = (n^3 + 15/256) / (n^4 + 2*n^3 - 1/16) := by
  unfold star4D star4B; grind

theorem star4_Rw_relation (n : Rat) (hn : n ≠ 0)
    (hD : star4D n ≠ 0) (hB : star4B n ≠ 0) :
    star4Num n / (n^2 * star4B n) = star4Num n / star4Den n := by
  unfold star4Den
  have hB' : star4B n = n^4 + 2*n^3 - 1/16 := rfl
  -- n^2 * (n^4 + 2 n^3 - 1/16) = n^6 + 2 n^5 - n^2/16
  have hden : n^2 * star4B n = n^6 + 2*n^5 - n^2/16 := by
    unfold star4B; grind
  rw [hden]

/-- Corrected `n'=4` four-star values (`PROVED` exact):
`R_coh = 1044495/16399`, `R_w = 1044495/1572608`, `L = 16399/98288`.
The prior wrong value `1048591/1572608` is strictly larger and WRONG. -/
theorem star4_n4_corrected :
    star4Num 4 / star4D 4 = 1044495/16399 ∧
    star4Num 4 / (4^2 * star4B 4) = 1044495/1572608 ∧
    star4D 4 / star4B 4 = 16399/98288 ∧
    (1044495/1572608 : Rat) ≠ 1048591/1572608 ∧
    (1044495/1572608 : Rat) < 1048591/1572608 := by
  unfold star4Num star4D star4B
  grind

/-! ## 7. Wilson `V_2` channel exact arithmetic (forces `C >= 1`) -/

def v2Ratio (n : Rat) : Rat :=
  (n^2 * (2*n^2 - 2*n + 1)) / (2*n - 1) / n^3

def v2q2 (n : Rat) : Rat :=
  (2*n^2 - 2*n + 1) / (128*(n+1)*(n+3))

theorem v2_ratio_identity (n : Rat) (hn : n ≠ 0) (h2 : 2*n - 1 ≠ 0) :
    v2Ratio n = 1 - (n - 1)/(n*(2*n - 1)) := by
  unfold v2Ratio; grind

theorem v2_ratio_lt_one (n : Rat) (hn : 1 < n) :
    v2Ratio n < 1 := by
  have hn0 : n ≠ 0 := by grind
  have h2 : 2*n - 1 ≠ 0 := by grind
  rw [v2_ratio_identity n hn0 h2]
  have hnpos : 0 < n := by grind
  have h2pos : 0 < 2*n - 1 := by grind
  have hnum : 0 < n - 1 := by grind
  have hden : 0 < n*(2*n - 1) := Rat.mul_pos hnpos h2pos
  have hfrac : 0 < (n - 1)/(n*(2*n - 1)) := rat_div_pos _ _ hnum hden
  grind

theorem v2_q2_identity (n : Rat) (h1 : n+1 ≠ 0) (h3 : n+3 ≠ 0) :
    1/64 - v2q2 n = (10*n + 5)/(128*(n+1)*(n+3)) := by
  unfold v2q2; grind

theorem v2_sample4 :
    v2Ratio 4 = 25/28 ∧ v2q2 4 = 5/896 := by
  unfold v2Ratio v2q2; grind

theorem v2_q2_lt (n : Rat) (hn : 0 ≤ n) :
    v2q2 n < 1/64 := by
  have h1 : n + 1 ≠ 0 := by grind
  have h3 : n + 3 ≠ 0 := by grind
  have hid := v2_q2_identity n h1 h3
  have hpos : 0 < (10*n + 5)/(128*(n+1)*(n+3)) := by
    apply rat_div_pos
    · grind
    · have h1p : 0 < n + 1 := by grind
      have h3p : 0 < n + 3 := by grind
      have h128 : (0:Rat) < 128 := by grind
      exact Rat.mul_pos (Rat.mul_pos h128 h1p) h3p
  grind

/-! ## 8. Weighted transport algebra and seam offset inequality -/

theorem weighted_transport_identity (N D B n : Rat)
    (hD : D ≠ 0) (hB : B ≠ 0) (hn : n ≠ 0) :
    (N / D) * (D / B) / n^2 = N / (n^2 * B) := by
  rw [Rat.div_def]
  have hrev : (n^2 * B)⁻¹ = B⁻¹ * (n^2)⁻¹ := Rat.inv_mul_rev (n^2) B
  have hDinv : D⁻¹ * D = 1 := Rat.inv_mul_cancel D hD
  grind

theorem seam_offset_bound (n : Rat) :
    16*(4*n^3 - 18*n^2 + 28*n - 15) ≤ (64*n^3 - 216*n^2 + 248*n - 97) := by
  have hid : (64*n^3 - 216*n^2 + 248*n - 97) - 16*(4*n^3 - 18*n^2 + 28*n - 15)
      = 72*((n - 25/18)*(n - 25/18)) + 37/9 := by grind
  have hsq := rat_sq_nonneg (n - 25/18)
  have h72 : (0:Rat) ≤ 72 := by grind
  have h1 : 0 ≤ 72*((n - 25/18)*(n - 25/18)) := Rat.mul_nonneg h72 hsq
  have h2 : 0 ≤ 72*((n - 25/18)*(n - 25/18)) + 37/9 := by grind
  grind

/-! ## 9. Axiom audit -/

#print axioms rat_sq_nonneg
#print axioms rat_div_pos
#print axioms rat_two_pow_pos
#print axioms rat_two_pow_ge_one
#print axioms rat_two_pow_gt_one
#print axioms lt_div_of_mul_lt
#print axioms div_lt_of_mul_lt
#print axioms div_mul_cancel_gen
#print axioms div_div_sq
#print axioms cross_gram_compatible
#print axioms cross_gram_incompatible
#print axioms single_edge_same_sign_exact
#print axioms single_edge_opposite_sign_exact
#print axioms single_edge_opposite_sign_bound
#print axioms single_edge_ratio_q
#print axioms single_edge_ratio_pow
#print axioms collinear_n2_values
#print axioms collinear_n2_ratios
#print axioms collinear_n4_saturation
#print axioms star8_from_counts
#print axioms star8_Rcoh
#print axioms star8_L
#print axioms star8_Rw
#print axioms star8_Rw_deficit
#print axioms star8_lemmaL_false_n10
#print axioms star8_Rw_gt_one
#print axioms star8_Rw_lt_two
#print axioms star8_Rw_seq_deficit
#print axioms star4_Rcoh_law
#print axioms star4_L_law
#print axioms star4_Rw_relation
#print axioms star4_n4_corrected
#print axioms v2_ratio_identity
#print axioms v2_ratio_lt_one
#print axioms v2_q2_identity
#print axioms v2_sample4
#print axioms v2_q2_lt
#print axioms weighted_transport_identity
#print axioms seam_offset_bound
