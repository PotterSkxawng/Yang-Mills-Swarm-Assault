import Init

/-!
# report-430: Machine-checked rational strict-gap certificate for report-140 §4

Self-contained over Lean's core `Rat` (`import Init` only, no Mathlib).
Certifies the rational 2x2/4x4 strict-gap example of `research/H2_CROSS_BOUND.md`
§2 as repaired by report-140 (`table_4x4_intervals.csv`):

* the explicit symmetric 2x2 matrices `alpha_block`, `S0`, `G`, `Sa`, `Bc`
  are the exact rational blocks/Schur objects computed from the 4x4 `T` (the
  exact matrix identities are rechecked in `checks.py`);
* rigorous rational Rayleigh/eigenvalue brackets:
  `alpha_lo < lambda_max(alpha_block) < alpha_hi`,
  `beta_lo < lambda_max(S0^{-1} Bc) < beta_hi`,
  `delta2_lo < lambda_max(G) < delta2_hi`,
  `lambda_max(Sa^{-1} Bc) < 2` via `2 Sa - Bc` positive definite;
* the valid lower bound is `> 2`:
  `2 < beta_lo + delta2_lo / (2 - alpha_lo)`;
* the report/report-140 erratum direction bug: the previously printed "lower bound"
  `W_claim` is strictly above the true upper bound
  `beta_hi + delta2_hi / (2 - alpha_hi) > 2`, so it is not a lower bound.

Semantics: for a symmetric rational 2x2 form `q2 a b d`, `q2 a b d x y > 0`
on every nonzero `(x,y)` is the elementary positive-definiteness (Sylvester)
criterion; Rayleigh quotients `q(x)/ (x^2+y^2)` and generalized quotients
`q_B(x)/q_S(x)` have every value below `hi` when `hi*I - M` (resp.
`hi*S - B`) is positive definite. The explicit lower-bound witnesses realize
values above `lo`. No general spectral theory is imported; the finite
Rayleigh--Sylvester reductions are elementary and stated in the lemmas below.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W37R430

/-! ## Rational helpers and 2x2 quadratic forms -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

/-- Symmetric 2x2 quadratic form `[[a,b],[b,d]]` at `(x,y)`. -/
def q2 (a b d x y : Rat) : Rat := a * x ^ 2 + 2 * b * x * y + d * y ^ 2

theorem q2_complete_square (a b d x y : Rat) :
    a * q2 a b d x y = (a * x + b * y) ^ 2 + (a * d - b ^ 2) * y ^ 2 := by
  unfold q2
  grind

theorem q2_nonneg {a b d x y : Rat} (ha : 0 < a) (hdet : 0 ≤ a * d - b ^ 2) :
    0 ≤ q2 a b d x y := by
  have hR : 0 ≤ (a * x + b * y) ^ 2 + (a * d - b ^ 2) * y ^ 2 :=
    Rat.add_nonneg (rat_sq_nonneg _) (Rat.mul_nonneg hdet (rat_sq_nonneg y))
  have hA : 0 ≤ a * q2 a b d x y := by
    rw [q2_complete_square]; exact hR
  rcases Rat.le_total (a := 0) (b := q2 a b d x y) with hq | hq
  · exact hq
  · rcases Rat.le_iff_lt_or_eq.mp hq with hlt | heq
    · have hneg : a * q2 a b d x y < 0 :=
        (Rat.mul_neg_iff_of_pos_left ha).mpr hlt
      exact False.elim (by grind)
    · rw [heq]; exact Rat.le_refl

theorem q2_pos {a b d x y : Rat} (ha : 0 < a) (hdet : 0 < a * d - b ^ 2)
    (hne : x ≠ 0 ∨ y ≠ 0) : 0 < q2 a b d x y := by
  have hnon : 0 ≤ q2 a b d x y := q2_nonneg ha (Rat.le_of_lt hdet)
  have hqne : 0 ≠ q2 a b d x y := by
    intro h0
    have h0' : q2 a b d x y = 0 := h0.symm
    have hsum : (a * x + b * y) ^ 2 + (a * d - b ^ 2) * y ^ 2 = 0 := by
      have h := q2_complete_square a b d x y
      rw [h0', Rat.mul_zero] at h
      exact h.symm
    have hs1 : 0 ≤ (a * x + b * y) ^ 2 := rat_sq_nonneg _
    have hs2 : 0 ≤ (a * d - b ^ 2) * y ^ 2 :=
      Rat.mul_nonneg (Rat.le_of_lt hdet) (rat_sq_nonneg y)
    have h1 : (a * x + b * y) ^ 2 = 0 := by grind
    have h2 : (a * d - b ^ 2) * y ^ 2 = 0 := by grind
    have hy2 : y ^ 2 = 0 := by
      rcases Rat.mul_eq_zero.mp h2 with h | h
      · exact False.elim (Rat.ne_of_gt hdet h)
      · exact h
    have hy : y = 0 := by
      have hsq : y ^ 2 = y * y := by rw [Rat.pow_succ]; simp
      rw [hsq] at hy2
      rcases Rat.mul_eq_zero.mp hy2 with h | h
      · exact h
      · exact h
    have hlin : a * x + b * y = 0 := by
      have hsq : (a * x + b * y) ^ 2 = (a * x + b * y) * (a * x + b * y) := by
        rw [Rat.pow_succ]; simp
      rw [hsq] at h1
      rcases Rat.mul_eq_zero.mp h1 with h | h
      · exact h
      · exact h
    have hx : x = 0 := by
      have hay : a * x = 0 := by rw [hy] at hlin; grind
      rcases Rat.mul_eq_zero.mp hay with h | h
      · exact False.elim (Rat.ne_of_gt ha h)
      · exact h
    rcases hne with h | h
    · exact h hx
    · exact h hy
  exact Rat.lt_of_le_of_ne hnon hqne

/-- Upper endpoint certificate: if `hi*I - M` is positive definite, every
Rayleigh quotient of `M` on a nonzero vector is strictly below `hi`. -/
theorem ray_lt_of_pd2 {a b d hi x y : Rat}
    (hA : 0 < hi - a) (hdet : 0 < (hi - a) * (hi - d) - (-b) ^ 2)
    (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 a b d x y < hi * (x ^ 2 + y ^ 2) := by
  have hpos := q2_pos hA hdet hne
  have hid : q2 (hi - a) (-b) (hi - d) x y =
      hi * (x ^ 2 + y ^ 2) - q2 a b d x y := by
    unfold q2; grind
  rw [hid] at hpos
  grind

/-- Generalized Rayleigh upper certificate: if `beta*S - B` (with diagonal
`B = diag(b0,b1)`) is positive definite, then `v^T B v < beta * v^T S v` for
every nonzero `v`. -/
theorem gen_ray_lt_of_pd2 {s00 s01 s11 b0 b1 beta x y : Rat}
    (hA : 0 < beta * s00 - b0)
    (hdet : 0 < (beta * s00 - b0) * (beta * s11 - b1) - (beta * s01) ^ 2)
    (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 b0 0 b1 x y < beta * q2 s00 s01 s11 x y := by
  have hpos := q2_pos hA hdet hne
  have hid : q2 (beta * s00 - b0) (beta * s01) (beta * s11 - b1) x y =
      beta * q2 s00 s01 s11 x y - q2 b0 0 b1 x y := by
    unfold q2; grind
  rw [hid] at hpos
  grind

/-! ## report-140 4x4 blocks and exact rational interval constants -/

-- alpha-block entries (exact (D - C^T A^{-1} C)^{-1} of the report-140 T):
def al00 : Rat := 632880 / 421219
def al01 : Rat := 60360 / 421219
def al11 : Rat := 628720 / 421219

-- S0 = A - C D^{-1} C^T entries:
def s00 : Rat := 3539 / 6368
def s01 : Rat := 5489 / 31840
def s11 : Rat := 20651 / 31840

-- Bc = diag(3/5, 7/10):
def bc0 : Rat := 3 / 5
def bc1 : Rat := 7 / 10

-- G = D^{-1} C^T S0^{-1} Bc S0^{-1} C D^{-1} entries:
def g00 : Rat := 25601719840 / 177425445961
def g01 : Rat := -15525824480 / 177425445961
def g11 : Rat := 9482493280 / 177425445961

-- Sa at a = 1/2 entries:
def sa00 : Rat := 235 / 448
def sa01 : Rat := 67 / 320
def sa11 : Rat := 193 / 320

def alphaLo : Rat := 3039911398375305715 / 1852540753360715776
def alphaHi : Rat := 1519955699188210087 / 926270376680357888
def betaLo : Rat := 1664941474719 / 1099511627776
def betaHi : Rat := 52029421085 / 34359738368
def delta2Lo : Rat := 77043236778926958143327 / 390162681794923669225472
def delta2Hi : Rat := 9630404597393188891701 / 48770335224365458653184
def cbLo : Rat := 1009102109317 / 549755813888
def cbHi : Rat := 2018204218635 / 1099511627776
def W34claim : Rat := 412794956616986 / 199636223159659

/-! ## Bracket certificates -/

/-- Lower witness vector for `alpha`: `v = (1, 860143/890294)`. -/
theorem alpha_lower_witness :
    alphaLo * ((1 : Rat) ^ 2 + (860143 / 890294 : Rat) ^ 2) <
      q2 al00 al01 al11 1 (860143 / 890294) := by
  unfold alphaLo al00 al01 al11 q2
  simp only [Rat.div_def]
  grind

theorem alpha_upper_pd :
    0 < alphaHi - al00 ∧
    0 < (alphaHi - al00) * (alphaHi - al11) - (-al01) ^ 2 := by
  unfold alphaHi al00 al01 al11
  constructor <;> (simp only [Rat.div_def]; grind)

theorem alpha_upper (x y : Rat) (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 al00 al01 al11 x y < alphaHi * (x ^ 2 + y ^ 2) :=
  ray_lt_of_pd2 alpha_upper_pd.1 alpha_upper_pd.2 hne

/-- Lower witness vector for `beta`: `v = (-153692/421219, 49248/145871)`. -/
theorem beta_lower_witness :
    betaLo * q2 s00 s01 s11 (-153692 / 421219) (49248 / 145871) <
      q2 bc0 0 bc1 (-153692 / 421219) (49248 / 145871) := by
  unfold betaLo s00 s01 s11 bc0 bc1 q2
  simp only [Rat.div_def]
  grind

theorem beta_upper_pd :
    0 < betaHi * s00 - bc0 ∧
    0 < (betaHi * s00 - bc0) * (betaHi * s11 - bc1) - (betaHi * s01) ^ 2 := by
  unfold betaHi s00 s01 s11 bc0 bc1
  constructor <;> (simp only [Rat.div_def]; grind)

theorem beta_upper (x y : Rat) (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 bc0 0 bc1 x y < betaHi * q2 s00 s01 s11 x y :=
  gen_ray_lt_of_pd2 beta_upper_pd.1 beta_upper_pd.2 hne

/-- Lower witness vector for `delta^2`: `v = (1, -164168/270191)`. -/
theorem delta2_lower_witness :
    delta2Lo * ((1 : Rat) ^ 2 + (-164168 / 270191 : Rat) ^ 2) <
      q2 g00 g01 g11 1 (-164168 / 270191) := by
  unfold delta2Lo g00 g01 g11 q2
  simp only [Rat.div_def]
  grind

theorem delta2_upper_pd :
    0 < delta2Hi - g00 ∧
    0 < (delta2Hi - g00) * (delta2Hi - g11) - (-g01) ^ 2 := by
  unfold delta2Hi g00 g01 g11
  constructor <;> (simp only [Rat.div_def]; grind)

theorem delta2_upper (x y : Rat) (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 g00 g01 g11 x y < delta2Hi * (x ^ 2 + y ^ 2) :=
  ray_lt_of_pd2 delta2_upper_pd.1 delta2_upper_pd.2 hne

/-- `Sa` is positive definite and `2 Sa - Bc` is positive definite, so the
exact C_B^min(2) is strictly below 2: `v^T Bc v < 2 v^T Sa v` for every
nonzero `v`. -/
theorem Sa_pd :
    0 < sa00 ∧ 0 < sa00 * sa11 - sa01 ^ 2 := by
  unfold sa00 sa01 sa11
  constructor <;> (simp only [Rat.div_def]; grind)

theorem twoSa_minus_Bc_pd :
    0 < 2 * sa00 - bc0 ∧
    0 < (2 * sa00 - bc0) * (2 * sa11 - bc1) - (2 * sa01) ^ 2 := by
  unfold sa00 sa01 sa11 bc0 bc1
  constructor <;> (simp only [Rat.div_def]; grind)

theorem CB2_lt_two (x y : Rat) (hne : x ≠ 0 ∨ y ≠ 0) :
    q2 bc0 0 bc1 x y < 2 * q2 sa00 sa01 sa11 x y := by
  have h := gen_ray_lt_of_pd2 (beta := 2) (s00 := sa00) (s01 := sa01) (s11 := sa11)
    (b0 := bc0) (b1 := bc1) twoSa_minus_Bc_pd.1 twoSa_minus_Bc_pd.2 hne
  exact h

/-- Lower witness for `C_B^min(2)` (optional bracket companion). -/
theorem CB_lower_witness :
    cbLo * q2 sa00 sa01 sa11 (-13132 / 24419) (64291 / 126625) <
      q2 bc0 0 bc1 (-13132 / 24419) (64291 / 126625) := by
  unfold cbLo sa00 sa01 sa11 bc0 bc1 q2
  simp only [Rat.div_def]
  grind

/-! ## Strict-gap arithmetic: valid lower bound > 2 and erratum direction -/

theorem valid_gram_lower_gt_two :
    (2 : Rat) < betaLo + delta2Lo / (2 - alphaLo) := by
  unfold betaLo delta2Lo alphaLo
  simp only [Rat.div_def]
  grind

theorem erratum_W34_claim_above_true_upper :
    betaHi + delta2Hi / (2 - alphaHi) < W34claim := by
  unfold betaHi delta2Hi alphaHi W34claim
  simp only [Rat.div_def]
  grind

theorem W34_claim_gt_two : (2 : Rat) < W34claim := by
  unfold W34claim
  simp only [Rat.div_def]
  grind

/-- Capstone: the certified valid lower bound exceeds 2, while the old
report/report-140 "claimed lower bound" exceeds even the certified upper bound
(hence is not a lower bound at all). -/
theorem strict_gap_certificate :
    (2 : Rat) < betaLo + delta2Lo / (2 - alphaLo) ∧
    betaHi + delta2Hi / (2 - alphaHi) < W34claim ∧
    (2 : Rat) < W34claim :=
  ⟨valid_gram_lower_gt_two, erratum_W34_claim_above_true_upper, W34_claim_gt_two⟩

end YM.W37R430

#print axioms YM.W37R430.q2_pos
#print axioms YM.W37R430.ray_lt_of_pd2
#print axioms YM.W37R430.gen_ray_lt_of_pd2
#print axioms YM.W37R430.alpha_lower_witness
#print axioms YM.W37R430.alpha_upper
#print axioms YM.W37R430.beta_lower_witness
#print axioms YM.W37R430.beta_upper
#print axioms YM.W37R430.delta2_lower_witness
#print axioms YM.W37R430.delta2_upper
#print axioms YM.W37R430.CB2_lt_two
#print axioms YM.W37R430.strict_gap_certificate
