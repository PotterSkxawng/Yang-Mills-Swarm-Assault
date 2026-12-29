import Init

/-!
# YM.FibreMargin.FibreMarginCore (extends the earlier rational core core)

Self-contained Lean 4 (`import Init` only, no Mathlib, zero `sorry`) rational /
finite / algebraic core for campaign C06 (fibre margin `alpha_D`, `D`-block
spectrum, weighted M2), the earlier rational core.

Contents:
1. Scalar rational block `T = [[A,C],[C,D]]` with `n = n'`, `c0 = (L/n)^4`:
   exact fibre/Schur/weighted identities and the sharp rational sandwich
   `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2` under `A>0, 0<D<=c0, n'>0`
   (the hypotheses actually used by an earlier block-core report Thm 2.1; no `T<=c0 I` claim).
2. Sharp families S1 `(1,1/n,1/n^2)` and S1' `(1,1/n,2/n^2)`, and the exact
   `T<=c0` admissibility obstruction: S1 violates the `T<=c0 I` PSD determinant
   (scope flag of the block-class audit), and S2 `(1,1,n^2)` violates `D<=c0`.
3. Scalar forms of the two implications `(M2 => W)` and `((W)+alpha_D<=a0 => M2)`,
   plus a strict two-channel diagonal example `A=1,D1=1/4,D2=1,c1=1/4,c2=1/8,n'=4`.
4. Tower/count arithmetic: `(2L/2n)^4=(L/n)^4`, fixed-aspect `c0=r^4`,
   product-Haar hit count corrected `N_hit = n'^3(n'+2)` in quotient `1+2/n'`
   (the old count `(n'+1)^2 n'^2` is retained only in the erratum theorem),
   hidden-layer cube-hit count `(r n') n'^3 = r n'^4` and bound algebra
   `(1/n'^4)(r n'^4)(4*24 n'^4 q)=96 r n'^4 q` and `1-m<=2q` step.
5. Exact rational product-Gaussian compression certificates for chaos
   `m=2,3,4` at `n'=2` (concrete Gram/compression matrices `GV_m, LV_m`,
   explicit eigenbasis `X_m` with exact inverse, eigen-equations
   `LV_m x = lambda GV_m x`, and known spectrum
   `{1, 1+2^{1-m}/n', 1+1/n' (m-2 times)}`).
6. Consumer sample rational constants: `K1=1/4, K1*=1/2, u=2, r=2, Kinf=1/2,
   logGamma-bound=7/12`.

No statement here is an actual 4D SU(2) Wilson theorem; all are exact rational
or finite-dimensional/model-class algebra. Statement fidelity audited in
the accompanying report; additions follow the consumer section.
-/

namespace YM.FibreMargin

/-! ## Rational order/field helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ ≤ b * c⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

theorem rat_div_le_div_left {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
    a / b ≤ a / c := by
  have hb0 : 0 ≤ b := Rat.le_trans (Rat.le_of_lt hc) h
  have hbne : 0 ≠ b := by
    intro h0b
    rw [← h0b] at h
    have hc0 : c = 0 := Rat.le_antisymm h (Rat.le_of_lt hc)
    rw [hc0] at hc
    exact Rat.lt_irrefl hc
  have hbpos : 0 < b := Rat.lt_of_le_of_ne hb0 hbne
  have hbc : 1 ≤ b / c := by
    rw [rat_le_div_iff hc, Rat.one_mul]
    exact h
  have hmul : a ≤ a * (b / c) := by
    have := Rat.mul_le_mul_of_nonneg_left hbc ha
    rwa [Rat.mul_one] at this
  have heq : a * (b / c) = (a / c) * b := by grind
  rw [rat_div_le_iff hbpos]
  rw [← heq]
  exact hmul

/-! ## 1. Scalar rational block dictionary and sandwich -/

/-- Scalar rational block data: `A`, `C`, `D`, fine cube side `n = n'`, upper scale `c0`. -/
structure Block where
  A : Rat
  C : Rat
  D : Rat
  n : Rat
  c0 : Rat

namespace Block

/-- `Lambda = C^2 / A` (unweighted squared leakage). -/
def Lambda (B : Block) : Rat := B.C ^ 2 / B.A

/-- `W = n'^2 Lambda` (weighted coherence numerator). -/
def W (B : Block) : Rat := B.n ^ 2 * B.Lambda

/-- `kappa = C^2 / (A D)` (scalar Schur/leakage ratio). -/
def kappa (B : Block) : Rat := B.C ^ 2 / (B.A * B.D)

/-- `alpha_D = 1 / D` (fibre-margin reciprocal). -/
def alphaD (B : Block) : Rat := 1 / B.D

/-- `tau = D` (fibre upper scale). -/
def tau (B : Block) : Rat := B.D

/-- `S_V = D - C^2 / A` (Schur complement). -/
def SV (B : Block) : Rat := B.D - B.C ^ 2 / B.A

/-- `det = A D - C^2` (scalar positivity determinant). -/
def det (B : Block) : Rat := B.A * B.D - B.C ^ 2

/-- Exact scalar identities: `Lambda/tau = kappa = alpha_D Lambda`,
`W/(tau n'^2)=kappa`, and `W = n'^2 Lambda`. -/
theorem fibre_identities {B : Block} (hA : 0 < B.A) (hD : 0 < B.D) (hn : 0 < B.n) :
    B.Lambda / B.tau = B.kappa ∧
    B.kappa = B.alphaD * B.Lambda ∧
    B.W / (B.tau * B.n ^ 2) = B.kappa ∧
    B.W = B.n ^ 2 * B.Lambda := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold Lambda tau kappa; simp only [Rat.div_def]; grind
  · unfold alphaD Lambda kappa; simp only [Rat.div_def]; grind
  · unfold W tau Lambda kappa; simp only [Rat.div_def]; grind
  · rfl

/-- `W / (c0 n'^2) = Lambda / c0 = C^2 / (A c0)`. -/
theorem W_div_c0 (B : Block) (hA : 0 < B.A) (hn : 0 < B.n) (hc0 : B.c0 ≠ 0) :
    B.W / (B.c0 * B.n ^ 2) = B.C ^ 2 / (B.A * B.c0) := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  unfold W Lambda
  simp only [Rat.div_def]
  grind

/-- Scalar upper edge is an exact equality: `kappa = alpha_D W / n'^2`. -/
theorem upper_edge_eq (B : Block) (hA : 0 < B.A) (hD : 0 < B.D) (hn : 0 < B.n) :
    B.kappa = B.alphaD * B.W / B.n ^ 2 := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  unfold kappa alphaD W Lambda
  simp only [Rat.div_def]
  grind

/-- **Sharp rational sandwich** `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`,
under the exact hypotheses used in an earlier block-core report Thm 2.1 (`A>0, 0<D<=c0, n'>0`;
no full `T<=c0 I` hypothesis is asserted). -/
theorem sandwich (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hDc : B.D ≤ B.c0) (hn : 0 < B.n) :
    B.W / (B.c0 * B.n ^ 2) ≤ B.kappa ∧
    B.kappa ≤ B.alphaD * B.W / B.n ^ 2 := by
  have hc0nonneg : 0 ≤ B.c0 := Rat.le_trans (Rat.le_of_lt hD) hDc
  have hc0pos : 0 < B.c0 := by grind
  have hc0ne : B.c0 ≠ 0 := Rat.ne_of_gt hc0pos
  constructor
  · have hW := B.W_div_c0 hA hn hc0ne
    rw [hW]
    have hmul : B.A * B.D ≤ B.A * B.c0 :=
      Rat.mul_le_mul_of_nonneg_left hDc (Rat.le_of_lt hA)
    have hADpos : 0 < B.A * B.D := Rat.mul_pos hA hD
    have hdiv := rat_div_le_div_left (rat_sq_nonneg B.C) hADpos hmul
    simpa [Block.kappa] using hdiv
  · rw [B.upper_edge_eq hA hD hn]
    exact Rat.le_refl

/-- Scalar `(M2 => W)`: if `kappa <= K1/n'^2` and `D<=c0`, then `W <= c0 K1`. -/
theorem m2_implies_w (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hDc : B.D ≤ B.c0) (hn : 0 < B.n) {K1 : Rat}
    (hM2 : B.kappa ≤ K1 / B.n ^ 2) : B.W ≤ B.c0 * K1 := by
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hknonneg : 0 ≤ B.kappa := by
    unfold kappa
    exact rat_div_nonneg (rat_sq_nonneg B.C) (Rat.mul_pos hA hD)
  have hn2pos : 0 < B.n ^ 2 := Rat.pow_pos hn
  have h1 : B.kappa * B.n ^ 2 ≤ K1 := by
    have := Rat.mul_le_mul_of_nonneg_right hM2 (Rat.le_of_lt hn2pos)
    have h2 : (K1 / B.n ^ 2) * B.n ^ 2 = K1 := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hn2pos), Rat.mul_one]
    rwa [h2] at this
  have hk2nonneg : 0 ≤ B.n ^ 2 * B.kappa := Rat.mul_nonneg (Rat.le_of_lt hn2pos) hknonneg
  have hW_e : B.W = B.D * (B.n ^ 2 * B.kappa) := by
    unfold W Lambda kappa; simp only [Rat.div_def]; grind
  have hDle : B.D * (B.n ^ 2 * B.kappa) ≤ B.c0 * (B.n ^ 2 * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hDc hk2nonneg
  have hc0nonneg : 0 ≤ B.c0 := Rat.le_trans (Rat.le_of_lt hD) hDc
  have hmul2 : B.c0 * (B.n ^ 2 * B.kappa) ≤ B.c0 * K1 :=
    Rat.mul_le_mul_of_nonneg_left (by
      have hcomm : B.n ^ 2 * B.kappa = B.kappa * B.n ^ 2 := by grind
      rw [hcomm]; exact h1) hc0nonneg
  calc B.W = B.D * (B.n ^ 2 * B.kappa) := hW_e
    _ ≤ B.c0 * (B.n ^ 2 * B.kappa) := hDle
    _ ≤ B.c0 * K1 := hmul2

/-- Scalar `((W) + fibre margin => M2)`: if `W<=KW` and `alpha_D<=a0`, then
`kappa <= a0 KW / n'^2`. -/
theorem w_margin_implies_m2 (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hn : 0 < B.n) {KW a0 : Rat} (hW : B.W ≤ KW) (ha : B.alphaD ≤ a0) :
    B.kappa ≤ a0 * KW / B.n ^ 2 := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  have hWnonneg : 0 ≤ B.W := by
    unfold W Lambda
    have hL : 0 ≤ B.C ^ 2 / B.A := rat_div_nonneg (rat_sq_nonneg B.C) hA
    exact Rat.mul_nonneg (Rat.le_of_lt (Rat.pow_pos hn)) hL
  have haDpos : 0 < B.alphaD := rat_div_pos (by grind) hD
  have ha0nonneg : 0 ≤ a0 := Rat.le_trans (Rat.le_of_lt haDpos) ha
  have hprod1 : B.alphaD * B.W ≤ a0 * B.W :=
    Rat.mul_le_mul_of_nonneg_right ha hWnonneg
  have hprod2 : a0 * B.W ≤ a0 * KW :=
    Rat.mul_le_mul_of_nonneg_left hW ha0nonneg
  have hprod : B.alphaD * B.W ≤ a0 * KW := Rat.le_trans hprod1 hprod2
  have heq : B.kappa = (B.alphaD * B.W) / B.n ^ 2 := by
    unfold kappa alphaD W Lambda; simp only [Rat.div_def]; grind
  rw [heq]
  have hn2pos : 0 < B.n ^ 2 := Rat.pow_pos hn
  have hinvnonneg : 0 ≤ (B.n ^ 2)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hn2pos)
  have hmul := Rat.mul_le_mul_of_nonneg_right hprod hinvnonneg
  simpa [Rat.div_def] using hmul

end Block

/-! ## 2. Sharp families, scope flags, admissibility -/

/-- Sharp upper-edge family S1: `(A,C,D,n'^2*c0) = (1,1/n,1/n^2,n,1)`. -/
def s1 (n : Rat) : Block :=
  { A := 1, C := 1 / n, D := 1 / (n ^ 2), n := n, c0 := 1 }

/-- S1 family with general upper scale `c0`. -/
def s1c (n c0 : Rat) : Block :=
  { A := 1, C := 1 / n, D := 1 / (n ^ 2), n := n, c0 := c0 }

/-- Scalar `2x2` PSD admissibility condition for `c0 I - T >= 0`. -/
def admissible (B : Block) : Prop :=
  0 ≤ B.c0 - B.A ∧ 0 ≤ B.c0 - B.D ∧ 0 ≤ (B.c0 - B.A) * (B.c0 - B.D) - B.C ^ 2

/-- S1 is scalar-admissible in `0<=T<=c0 I` whenever `c0 >= 1 + 1/n'^2`
(the exact admissibility boundary certified by the block-class audit/Chief). -/
theorem s1_admissible_of_c0 {n c0 : Rat} (hn : 0 < n) (hc : 1 + 1 / n ^ 2 ≤ c0) :
    admissible (s1c n c0) := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hinvnonneg : 0 ≤ 1 / n ^ 2 :=
    rat_div_nonneg (by grind) (Rat.pow_pos hn)
  have hc0ge1 : 1 ≤ c0 := by grind
  have hc0pos : 0 < c0 := by grind
  refine ⟨?_, ?_, ?_⟩
  · unfold s1c; grind
  · unfold s1c; grind
  · unfold s1c
    have hfac : (c0 - 1) * (c0 - 1 / n ^ 2) - (1 / n) ^ 2 =
        c0 * (c0 - 1 - 1 / n ^ 2) := by
      simp only [Rat.div_def]; grind
    rw [hfac]
    exact Rat.mul_nonneg (Rat.le_of_lt hc0pos) (by grind)

/-- Sharp positive-definite family S1': `(A,C,D,n'^2*c0) = (1,1/n,2/n^2,n,1)`. -/
def s1p (n : Rat) : Block :=
  { A := 1, C := 1 / n, D := 2 / (n ^ 2), n := n, c0 := 1 }

/-- Abstract S2 family `(A,C,D,n'^2*c0) = (1,1,n^2,n,1)`. -/
def s2 (n : Rat) : Block :=
  { A := 1, C := 1, D := n ^ 2, n := n, c0 := 1 }

theorem s1_values {n : Rat} (hn : 0 < n) :
    (s1 n).W = 1 ∧ (s1 n).kappa = 1 ∧ (s1 n).alphaD = n ^ 2 ∧
    (s1 n).W / ((s1 n).c0 * (s1 n).n ^ 2) = 1 / n ^ 2 ∧
    (s1 n).kappa = (s1 n).alphaD * (s1 n).W / (s1 n).n ^ 2 := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hn2ne : n ^ 2 ≠ 0 := by
    have hsq : n ^ 2 = n * n := by rw [Rat.pow_succ]; simp
    rw [hsq]
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hnne h
    · exact hnne h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold s1 Block.W Block.Lambda; simp only [Rat.div_def]; grind
  · unfold s1 Block.kappa; simp only [Rat.div_def]; grind
  · unfold s1 Block.alphaD; simp only [Rat.div_def]; grind
  · unfold s1 Block.W Block.Lambda
    simp only [Rat.div_def]; grind
  · unfold s1 Block.W Block.Lambda Block.kappa Block.alphaD
    simp only [Rat.div_def]; grind

/-- Scope flag (matches the block-class audit): the `c0=1` S1 block is **not** admissible in
the full `0<=T<=c0 I` class: its `c0 I - T` determinant is `-1/n^2 < 0`. -/
theorem s1_not_admissible {n : Rat} (hn : 0 < n) : ¬ admissible (s1 n) := by
  intro h
  rcases h with ⟨_, _, hdet⟩
  unfold s1 at hdet
  have hn2pos : 0 < n ^ 2 := Rat.pow_pos hn
  have hinvpos : 0 < 1 / n ^ 2 := rat_div_pos (by grind) hn2pos
  have hneg : (1 - (1 : Rat)) * (1 - 1 / n ^ 2) - (1 / n) ^ 2 = -(1 / n ^ 2) := by
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    simp only [Rat.div_def]; grind
  rw [hneg] at hdet
  grind

/-- S1' exact values: `kappa=1/2`, `Lambda=1/n^2`, `W=1`, `alpha_D=n^2/2`,
`n^2 Lambda=1`, and both sandwich edges certified. -/
theorem s1p_values {n : Rat} (hn : 0 < n) :
    (s1p n).kappa = 1 / 2 ∧ (s1p n).Lambda = 1 / n ^ 2 ∧
    (s1p n).W = 1 ∧ (s1p n).alphaD = n ^ 2 / 2 ∧
    n ^ 2 * (s1p n).Lambda = 1 ∧
    (s1p n).det = 1 / n ^ 2 := by
  have hnne : n ≠ 0 := Rat.ne_of_gt hn
  have hn2ne : n ^ 2 ≠ 0 := by grind
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold s1p Block.kappa; simp only [Rat.div_def]; grind
  · unfold s1p Block.Lambda; simp only [Rat.div_def]; grind
  · unfold s1p Block.W Block.Lambda; simp only [Rat.div_def]; grind
  · unfold s1p Block.alphaD; simp only [Rat.div_def]; grind
  · unfold s1p Block.Lambda; simp only [Rat.div_def]; grind
  · unfold s1p Block.det; simp only [Rat.div_def]; grind

/-- S2 non-realizability: for `n >= 2`, `D = n^2 > 1 = c0`, so `D <= c0`
fails; the abstract S2 upper-edge failure cannot occur for `T = L'` blocks
with `D <= c0`. -/
theorem s2_violates_D_le_c0 {n : Rat} (hn : 1 < n ^ 2) : ¬ ((s2 n).D ≤ (s2 n).c0) := by
  intro h
  unfold s2 at h
  grind

/-! ## 3. Strict two-channel diagonal example -/

/-- Two-channel diagonal block example from an earlier block-core report §A:
`n'=4, A=1, D1=1/4, D2=1, c1=1/4, c2=1/8, c0=1` gives `W=5/4`,
`kappa=17/64`, `alpha_D=4`, `W/(c0 n'^2)=5/64 < kappa=17/64 < alpha_D W/n'^2=5/16`. -/
theorem two_channel_strict_example :
    ((4 : Rat) ^ 2 * (((1 / 4) ^ 2 + (1 / 8) ^ 2) / 1) = 5 / 4) ∧
    ((((1 / 4) ^ 2 / (1 / 4) + (1 / 8) ^ 2 / 1) / 1) = 17 / 64) ∧
    ((1 : Rat) / (1 / 4) = 4) ∧
    (((4 : Rat) ^ 2 * (((1 / 4) ^ 2 + (1 / 8) ^ 2) / 1)) / (1 * (4 : Rat) ^ 2) = 5 / 64) ∧
    (((1 : Rat) / (1 / 4)) * ((4 : Rat) ^ 2 * (((1 / 4) ^ 2 + (1 / 8) ^ 2) / 1)) /
      (4 : Rat) ^ 2 = 5 / 16) ∧
    (5 / 64 : Rat) < 17 / 64 ∧ (17 / 64 : Rat) < 5 / 16 := by
  simp only [Rat.div_def]; grind

/-! ## 4. Tower, count and hidden-layer arithmetic -/

/-- `(M/n')^4 = (L/n)^4` for `M=2L`, `n'=2n`, `n != 0`. -/
theorem tower_c0_identity (L n : Rat) (hn : n ≠ 0) :
    ((2 * L) / (2 * n)) ^ 4 = (L / n) ^ 4 := by
  simp only [Rat.div_def]
  grind

/-- Fixed-aspect dyadic tower: if `L=r n`, then `c0=(M/n')^4=r^4` is scale invariant. -/
theorem tower_fixed_aspect (r n : Rat) (hn : n ≠ 0) :
    ((2 * (r * n)) / (2 * n)) ^ 4 = r ^ 4 := by
  simp only [Rat.div_def]
  grind

/-- Corrected product-Haar unit-plaquette hit count (the product-Haar count audit/Chief erratum):
`N_hit = n'^3 (n'+2)`, so `N_hit/n'^4 = 1 + 2/n'`; the older
`(n'+1)^2 n'^2` count overcounts by `n'^2`. -/
theorem nhit_identity_corrected (n : Rat) (hn : n ≠ 0) :
    (n ^ 3 * (n + 2)) / n ^ 4 = 1 + 2 / n := by
  simp only [Rat.div_def]
  grind

/-- Erratum identity: old count `(n'+1)^2 n'^2` exceeds the corrected
`n'^3(n'+2)` count by `n'^2` in the quotient by `n'^4` (i.e. by `1/n'^2`). -/
theorem nhit_old_erratum (n : Rat) (hn : n ≠ 0) :
    ((n + 1) ^ 2 * n ^ 2) / n ^ 4 = (1 + 2 / n) + 1 / n ^ 2 := by
  simp only [Rat.div_def]
  grind

/-- Hidden-layer cube-hit count: `M n'^3 = r n'^4` when `M = r n'`. -/
theorem hidden_hit_count (n r : Rat) : (r * n) * n ^ 3 = r * n ^ 4 := by
  simp only [Rat.pow_succ]
  grind

/-- Hidden-layer bound algebra:
`(1/n'^4) * (r n'^4) * (4 * (24 n'^4) * q) = 96 r n'^4 q`. -/
theorem hidden_bound_algebra (n r q : Rat) (hn : n ≠ 0) :
    (1 / n ^ 4) * (r * n ^ 4) * (4 * (24 * n ^ 4) * q) = 96 * r * n ^ 4 * q := by
  have hn2 : n ^ 2 ≠ 0 := by
    have hsq : n ^ 2 = n * n := by rw [Rat.pow_succ]; simp
    rw [hsq]
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hn h
    · exact hn h
  have hn4 : n ^ 4 ≠ 0 := by
    have h4 : n ^ 4 = (n ^ 2) * (n ^ 2) := by rw [Rat.pow_succ, Rat.pow_succ]; grind
    rw [h4]
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hn2 h
    · exact hn2 h
  simp only [Rat.div_def]
  grind

/-- Hidden-layer step inequality: if `1 - m <= 2 q` (`m=tanh beta`), then
`48 r n'^4 (1-m) <= 96 r n'^4 q` (for `r >= 0`; `q >= 0` is not needed for
the inequality itself). -/
theorem hidden_step {m q r n : Rat} (hn : 0 < n) (hr : 0 ≤ r) (_hq : 0 ≤ q)
    (h : 1 - m ≤ 2 * q) :
    48 * r * n ^ 4 * (1 - m) ≤ 96 * r * n ^ 4 * q := by
  have hn4pos : 0 < n ^ 4 := by
    have h2 : n ^ 4 = n ^ 2 * n ^ 2 := by
      rw [Rat.pow_succ, Rat.pow_succ]; grind
    have hp : 0 < n ^ 2 := Rat.pow_pos hn
    rw [h2]
    exact Rat.mul_pos hp hp
  have hfac : 0 ≤ 48 * r * n ^ 4 := by
    have h48r : 0 ≤ 48 * r := Rat.mul_nonneg (by grind) hr
    exact Rat.mul_nonneg h48r (Rat.le_of_lt hn4pos)
  have h1 := Rat.mul_le_mul_of_nonneg_left h hfac
  have heq : 48 * r * n ^ 4 * (2 * q) = 96 * r * n ^ 4 * q := by grind
  rwa [heq] at h1

/-! ## 5. Product-Gaussian finite rational compression certificates

`L' = (1+1/n') I - (1/n')(P_+ + P_-)` in the monomial basis
`e_a = He_a(phi_0) He_{m-a}(phi_1)` (Gram `G_i = a!(m-a)!`).  The coarse
vector has coefficients `q_a = C(m,a)`.  The vertical space `q^perp` has
basis `W_k = e_k - (G_k q_k)/(G_0 q_0) e_0` (`k=1..m`).  At `n'=2` the exact
rational Gram matrix `GV`, compression matrix `LV`, eigenvector columns `X`,
and inverse `Xinv` are:
- `m=2`: `GV=[[3,2],[2,4]]`, `LV=[[7/2,2],[2,4]]`, eigs `1,5/4`;
- `m=3`: `GV=[[8,6,6],[6,8,6],[6,6,12]]`, `LV=[[9,6,6],[6,9,6],[6,6,12]]`,
  eigs `1,9/8,3/2`;
- `m=4`: `GV=[[30,24,24,24],[24,28,24,24],[24,24,30,24],[24,24,24,48]]`,
  `LV=[[33,24,24,24],[24,30,24,24],[24,24,33,24],[24,24,24,48]]`,
  eigs `1,17/16,3/2,3/2`.
Each theorem below is the explicit scalar expansion of: (i) all `q^perp`
Gram-orthogonality conditions `W_k^T G q = 0`; (ii) every row of the
generalized eigen-equations `LV x = lambda GV x` for each eigenvector column
of `X`; (iii) every entry of `X Xinv = I` and `Xinv X = I` (hence `X` is an
invertible eigenbasis and the compression spectrum is exactly the listed
multi-set).  All are ground rational identities (`simp only [Rat.div_def];
grind`).  `cert.py` section C independently re-derives `GV,LV` from the
Hermite chaos and checks the same constants/eigen-data. -/

theorem cert_m2 :
    ((2 : Rat) * (1 : Rat) * (-1 : Rat) + (1 : Rat) * (2 : Rat) * (1 : Rat) + (2 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((2 : Rat) * (1 : Rat) * (-1 : Rat) + (1 : Rat) * (2 : Rat) * (0 : Rat) + (2 : Rat) * (1 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((7 : Rat) / 2) * (0 : Rat) + (2 : Rat) * (1 : Rat) = (1 : Rat) * ((3 : Rat) * (0 : Rat) + (2 : Rat) * (1 : Rat))) ∧
    ((2 : Rat) * (0 : Rat) + (4 : Rat) * (1 : Rat) = (1 : Rat) * ((2 : Rat) * (0 : Rat) + (4 : Rat) * (1 : Rat))) ∧
    (((7 : Rat) / 2) * (-2 : Rat) + (2 : Rat) * (1 : Rat) = ((5 : Rat) / 4) * ((3 : Rat) * (-2 : Rat) + (2 : Rat) * (1 : Rat))) ∧
    ((2 : Rat) * (-2 : Rat) + (4 : Rat) * (1 : Rat) = ((5 : Rat) / 4) * ((2 : Rat) * (-2 : Rat) + (4 : Rat) * (1 : Rat))) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-2 : Rat) * ((-1 : Rat) / 2) = (1 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-2 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (1 : Rat) * ((-1 : Rat) / 2) = (0 : Rat)) ∧
    ((1 : Rat) * (1 : Rat) + (1 : Rat) * (0 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (0 : Rat) + (1 : Rat) * (1 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (-2 : Rat) + (1 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (-2 : Rat) + (0 : Rat) * (1 : Rat) = (1 : Rat)) := by
  simp only [Rat.div_def]; grind

theorem cert_m3 :
    ((6 : Rat) * (1 : Rat) * (-1 : Rat) + (2 : Rat) * (3 : Rat) * (1 : Rat) + (2 : Rat) * (3 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((6 : Rat) * (1 : Rat) * (-1 : Rat) + (2 : Rat) * (3 : Rat) * (0 : Rat) + (2 : Rat) * (3 : Rat) * (1 : Rat) + (6 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((6 : Rat) * (1 : Rat) * (-1 : Rat) + (2 : Rat) * (3 : Rat) * (0 : Rat) + (2 : Rat) * (3 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    ((9 : Rat) * (0 : Rat) + (6 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat) = (1 : Rat) * ((8 : Rat) * (0 : Rat) + (6 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat))) ∧
    ((6 : Rat) * (0 : Rat) + (9 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat) = (1 : Rat) * ((6 : Rat) * (0 : Rat) + (8 : Rat) * (0 : Rat) + (6 : Rat) * (1 : Rat))) ∧
    ((6 : Rat) * (0 : Rat) + (6 : Rat) * (0 : Rat) + (12 : Rat) * (1 : Rat) = (1 : Rat) * ((6 : Rat) * (0 : Rat) + (6 : Rat) * (0 : Rat) + (12 : Rat) * (1 : Rat))) ∧
    ((9 : Rat) * (-1 : Rat) + (6 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) = ((9 : Rat) / 8) * ((8 : Rat) * (-1 : Rat) + (6 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat))) ∧
    ((6 : Rat) * (-1 : Rat) + (9 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) = ((9 : Rat) / 8) * ((6 : Rat) * (-1 : Rat) + (8 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat))) ∧
    ((6 : Rat) * (-1 : Rat) + (6 : Rat) * (-1 : Rat) + (12 : Rat) * (1 : Rat) = ((9 : Rat) / 8) * ((6 : Rat) * (-1 : Rat) + (6 : Rat) * (-1 : Rat) + (12 : Rat) * (1 : Rat))) ∧
    ((9 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) + (6 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((8 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) + (6 : Rat) * (0 : Rat))) ∧
    ((6 : Rat) * (-1 : Rat) + (9 : Rat) * (1 : Rat) + (6 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((6 : Rat) * (-1 : Rat) + (8 : Rat) * (1 : Rat) + (6 : Rat) * (0 : Rat))) ∧
    ((6 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) + (12 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((6 : Rat) * (-1 : Rat) + (6 : Rat) * (1 : Rat) + (12 : Rat) * (0 : Rat))) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-1 : Rat) * ((-1 : Rat) / 2) + (-1 : Rat) * ((-1 : Rat) / 2) = (1 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-1 : Rat) * ((-1 : Rat) / 2) + (-1 : Rat) * ((1 : Rat) / 2) = (0 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-1 : Rat) * (0 : Rat) + (-1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-1 : Rat) * ((-1 : Rat) / 2) + (1 : Rat) * ((-1 : Rat) / 2) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-1 : Rat) * ((-1 : Rat) / 2) + (1 : Rat) * ((1 : Rat) / 2) = (1 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-1 : Rat) * (0 : Rat) + (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (1 : Rat) * ((-1 : Rat) / 2) + (0 : Rat) * ((-1 : Rat) / 2) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (1 : Rat) * ((-1 : Rat) / 2) + (0 : Rat) * ((1 : Rat) / 2) = (0 : Rat)) ∧
    ((1 : Rat) * (1 : Rat) + (1 : Rat) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (0 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + (1 : Rat) * (1 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (-1 : Rat) + (1 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (1 : Rat) + (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (0 : Rat) + ((-1 : Rat) / 2) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (-1 : Rat) + ((-1 : Rat) / 2) * (-1 : Rat) + (0 : Rat) * (1 : Rat) = (1 : Rat)) ∧
    (((-1 : Rat) / 2) * (-1 : Rat) + ((-1 : Rat) / 2) * (1 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (0 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (-1 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (1 : Rat) + (0 : Rat) * (0 : Rat) = (1 : Rat)) := by
  simp only [Rat.div_def]; grind

theorem cert_m4 :
    ((24 : Rat) * (1 : Rat) * (-1 : Rat) + (6 : Rat) * (4 : Rat) * (1 : Rat) + (4 : Rat) * (6 : Rat) * (0 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((24 : Rat) * (1 : Rat) * (-1 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (4 : Rat) * (6 : Rat) * (1 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((24 : Rat) * (1 : Rat) * (-1 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (4 : Rat) * (6 : Rat) * (0 : Rat) + (6 : Rat) * (4 : Rat) * (1 : Rat) + (24 : Rat) * (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((24 : Rat) * (1 : Rat) * (-1 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (4 : Rat) * (6 : Rat) * (0 : Rat) + (6 : Rat) * (4 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    ((33 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) = (1 : Rat) * ((30 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat))) ∧
    ((24 : Rat) * (0 : Rat) + (30 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) = (1 : Rat) * ((24 : Rat) * (0 : Rat) + (28 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat))) ∧
    ((24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (33 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) = (1 : Rat) * ((24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (30 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat))) ∧
    ((24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (48 : Rat) * (1 : Rat) = (1 : Rat) * ((24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) + (48 : Rat) * (1 : Rat))) ∧
    ((33 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat) = ((17 : Rat) / 16) * ((30 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat))) ∧
    ((24 : Rat) * (-4 : Rat) + (30 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat) = ((17 : Rat) / 16) * ((24 : Rat) * (-4 : Rat) + (28 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat))) ∧
    ((24 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (33 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat) = ((17 : Rat) / 16) * ((24 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (30 : Rat) * (-4 : Rat) + (24 : Rat) * (7 : Rat))) ∧
    ((24 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (48 : Rat) * (7 : Rat) = ((17 : Rat) / 16) * ((24 : Rat) * (-4 : Rat) + (24 : Rat) * (-6 : Rat) + (24 : Rat) * (-4 : Rat) + (48 : Rat) * (7 : Rat))) ∧
    ((33 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((30 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (30 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (28 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (33 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (30 : Rat) * (0 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (48 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) + (48 : Rat) * (0 : Rat))) ∧
    ((33 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((30 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (30 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (28 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (33 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (30 : Rat) * (1 : Rat) + (24 : Rat) * (0 : Rat))) ∧
    ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (48 : Rat) * (0 : Rat) = ((3 : Rat) / 2) * ((24 : Rat) * (-1 : Rat) + (24 : Rat) * (0 : Rat) + (24 : Rat) * (1 : Rat) + (48 : Rat) * (0 : Rat))) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (-1 : Rat) * ((-3 : Rat) / 7) + (-1 : Rat) * ((-2 : Rat) / 7) = (1 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (-1 : Rat) * ((4 : Rat) / 7) + (-1 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (-1 : Rat) * ((-3 : Rat) / 7) + (-1 : Rat) * ((5 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-4 : Rat) * (0 : Rat) + (-1 : Rat) * (0 : Rat) + (-1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-6 : Rat) * ((-1 : Rat) / 14) + (1 : Rat) * ((-3 : Rat) / 7) + (0 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-6 : Rat) * ((-1 : Rat) / 14) + (1 : Rat) * ((4 : Rat) / 7) + (0 : Rat) * ((-2 : Rat) / 7) = (1 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-6 : Rat) * ((-1 : Rat) / 14) + (1 : Rat) * ((-3 : Rat) / 7) + (0 : Rat) * ((5 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-6 : Rat) * (0 : Rat) + (1 : Rat) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((-3 : Rat) / 7) + (1 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((4 : Rat) / 7) + (1 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((0 : Rat) * ((1 : Rat) / 2) + (-4 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((-3 : Rat) / 7) + (1 : Rat) * ((5 : Rat) / 7) = (1 : Rat)) ∧
    ((0 : Rat) * (1 : Rat) + (-4 : Rat) * (0 : Rat) + (0 : Rat) * (0 : Rat) + (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (7 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((-3 : Rat) / 7) + (0 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (7 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((4 : Rat) / 7) + (0 : Rat) * ((-2 : Rat) / 7) = (0 : Rat)) ∧
    ((1 : Rat) * ((1 : Rat) / 2) + (7 : Rat) * ((-1 : Rat) / 14) + (0 : Rat) * ((-3 : Rat) / 7) + (0 : Rat) * ((5 : Rat) / 7) = (0 : Rat)) ∧
    ((1 : Rat) * (1 : Rat) + (7 : Rat) * (0 : Rat) + (0 : Rat) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (0 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + (1 : Rat) * (1 : Rat) = (1 : Rat)) ∧
    (((1 : Rat) / 2) * (-4 : Rat) + ((1 : Rat) / 2) * (-6 : Rat) + ((1 : Rat) / 2) * (-4 : Rat) + (1 : Rat) * (7 : Rat) = (0 : Rat)) ∧
    (((1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (1 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((1 : Rat) / 2) * (-1 : Rat) + ((1 : Rat) / 2) * (0 : Rat) + ((1 : Rat) / 2) * (1 : Rat) + (1 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 14) * (0 : Rat) + ((-1 : Rat) / 14) * (0 : Rat) + ((-1 : Rat) / 14) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 14) * (-4 : Rat) + ((-1 : Rat) / 14) * (-6 : Rat) + ((-1 : Rat) / 14) * (-4 : Rat) + (0 : Rat) * (7 : Rat) = (1 : Rat)) ∧
    (((-1 : Rat) / 14) * (-1 : Rat) + ((-1 : Rat) / 14) * (1 : Rat) + ((-1 : Rat) / 14) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-1 : Rat) / 14) * (-1 : Rat) + ((-1 : Rat) / 14) * (0 : Rat) + ((-1 : Rat) / 14) * (1 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-3 : Rat) / 7) * (0 : Rat) + ((4 : Rat) / 7) * (0 : Rat) + ((-3 : Rat) / 7) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-3 : Rat) / 7) * (-4 : Rat) + ((4 : Rat) / 7) * (-6 : Rat) + ((-3 : Rat) / 7) * (-4 : Rat) + (0 : Rat) * (7 : Rat) = (0 : Rat)) ∧
    (((-3 : Rat) / 7) * (-1 : Rat) + ((4 : Rat) / 7) * (1 : Rat) + ((-3 : Rat) / 7) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (1 : Rat)) ∧
    (((-3 : Rat) / 7) * (-1 : Rat) + ((4 : Rat) / 7) * (0 : Rat) + ((-3 : Rat) / 7) * (1 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-2 : Rat) / 7) * (0 : Rat) + ((-2 : Rat) / 7) * (0 : Rat) + ((5 : Rat) / 7) * (0 : Rat) + (0 : Rat) * (1 : Rat) = (0 : Rat)) ∧
    (((-2 : Rat) / 7) * (-4 : Rat) + ((-2 : Rat) / 7) * (-6 : Rat) + ((5 : Rat) / 7) * (-4 : Rat) + (0 : Rat) * (7 : Rat) = (0 : Rat)) ∧
    (((-2 : Rat) / 7) * (-1 : Rat) + ((-2 : Rat) / 7) * (1 : Rat) + ((5 : Rat) / 7) * (0 : Rat) + (0 : Rat) * (0 : Rat) = (0 : Rat)) ∧
    (((-2 : Rat) / 7) * (-1 : Rat) + ((-2 : Rat) / 7) * (0 : Rat) + ((5 : Rat) / 7) * (1 : Rat) + (0 : Rat) * (0 : Rat) = (1 : Rat)) := by
  simp only [Rat.div_def]; grind

/-! ## 6. Consumer sample rational constants -/

/-- Consumer sample (an earlier block-core report §5): `n0=2, a=0, K0=0, a0=2, K_W=1` gives
`K1=1/4`, `K1*=1/2`, `u=2`, `r=2`, `K_inf=1/2`, `logGamma bound=7/12`. -/
theorem consumer_sample_rationals :
    ((2 : Rat) * 1 / 8 = 1 / 4) ∧
    ((2 : Rat) * (1 - 0) ^ 2 / (4 * (1 + 0)) = 1 / 2) ∧
    ((1 : Rat) + 0 + (1 - 0) = 2) ∧
    (((1 : Rat) + 0 + (1 - 0)) / (1 - 0) = 2) ∧
    ((0 : Rat) + 2 * (1 / 4) = 1 / 2) ∧
    (2 * (1 / 2 : Rat) / 2 + 8 * (2 : Rat) * (1 / 4) ^ 2 / (3 * 2 ^ 2) = 7 / 12) ∧
    ((1 / 4 : Rat) ≤ 1 / 2) ∧
    ((7 / 12 : Rat) < 1) := by
  simp only [Rat.div_def]; grind

/-! ## 7. Scalar additions: strict lower edge, Schur bracket and ceiling -/

theorem rat_div_lt_div_left {a b c : Rat} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : c < b) : a / b < a / c := by
  rw [Rat.div_def, Rat.div_def]
  have hbinv : 0 < b⁻¹ := (Rat.inv_pos).mpr hb
  have hcinv : 0 < c⁻¹ := (Rat.inv_pos).mpr hc
  have hlt : b⁻¹ < c⁻¹ := by
    have hb1 : b⁻¹ = (1 : Rat) / b := by rw [Rat.div_def]; simp
    have hc1 : c⁻¹ = (1 : Rat) / c := by rw [Rat.div_def]; simp
    rw [hb1, hc1]
    have hle : (1 : Rat) / b ≤ 1 / c :=
      rat_div_le_div_left (by grind) hc (Rat.le_of_lt h)
    have hne : (1 : Rat) / b ≠ 1 / c := by
      intro heq
      rw [Rat.div_def, Rat.div_def] at heq
      grind
    exact Rat.lt_of_le_of_ne hle hne
  exact Rat.mul_lt_mul_of_pos_left hlt ha

namespace Block

/-- Scalar Schur/SDPI inverse `alpha_SDPI = 1/S_V`, `S_V = D - C^2/A`. -/
def alphaSDPI (B : Block) : Rat := 1 / B.SV

/-- Under full `0 <= T <= c0 I` admissibility and `C != 0`, the lower edge
`W/(c0 n'^2) < kappa` is strict. -/
theorem strict_lower_edge (B : Block) (hA : 0 < B.A) (hD : 0 < B.D) (hn : 0 < B.n)
    (hadm : admissible B) (hCsq : 0 < B.C ^ 2) :
    B.W / (B.c0 * B.n ^ 2) < B.kappa := by
  rcases hadm with ⟨hc0A, hc0D, hdet⟩
  have hc0pos : 0 < B.c0 := by grind
  have hADpos : 0 < B.A * B.D := Rat.mul_pos hA hD
  have hprodle : B.C ^ 2 ≤ (B.c0 - B.A) * (B.c0 - B.D) := by grind
  have h0le : 0 ≤ (B.c0 - B.A) * (B.c0 - B.D) :=
    Rat.le_trans (Rat.le_of_lt hCsq) hprodle
  have hne0 : (0 : Rat) ≠ (B.c0 - B.A) * (B.c0 - B.D) := by
    intro h0
    rw [← h0] at hprodle
    grind
  have hprodpos : 0 < (B.c0 - B.A) * (B.c0 - B.D) :=
    Rat.lt_of_le_of_ne h0le hne0
  have hne0 : (0 : Rat) ≠ B.c0 - B.D := by
    intro h0
    rw [← h0, Rat.mul_zero] at hprodpos
    exact Rat.lt_irrefl hprodpos
  have hposdiff : 0 < B.c0 - B.D := Rat.lt_of_le_of_ne hc0D hne0
  have hDc0 : B.D < B.c0 := by grind
  have hAc0pos : 0 < B.A * B.c0 := Rat.mul_pos hA hc0pos
  have hmul : B.A * B.D < B.A * B.c0 :=
    Rat.mul_lt_mul_of_pos_left hDc0 hA
  have hdiv := rat_div_lt_div_left hCsq hAc0pos hADpos hmul
  have hW := B.W_div_c0 hA hn (Rat.ne_of_gt hc0pos)
  rw [hW]
  simpa [Block.kappa] using hdiv

/-- Scalar exact Schur identity `alpha_SDPI = alpha_D/(1-kappa)`. -/
theorem scalar_schur_exact (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : B.det ≠ 0) :
    B.alphaSDPI = B.alphaD / (1 - B.kappa) := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  unfold alphaSDPI SV alphaD kappa det at *
  simp only [Rat.div_def] at *
  grind

/-- Scalar lower Schur bracket `alpha_D <= alpha_SDPI`. -/
theorem scalar_schur_lower (B : Block) (hA : 0 < B.A) (_hD : 0 < B.D)
    (hSV : 0 < B.SV) : B.alphaD ≤ B.alphaSDPI := by
  have hnonneg : 0 ≤ B.C ^ 2 / B.A := rat_div_nonneg (rat_sq_nonneg B.C) hA
  have hle : B.SV ≤ B.D := by unfold SV; grind
  unfold alphaD alphaSDPI
  exact rat_div_le_div_left (by grind) hSV hle

/-- Scalar upper Schur bracket (exact in the scalar block). -/
theorem scalar_schur_upper (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hdetpos : 0 < B.det) :
    B.alphaSDPI ≤ B.alphaD / (1 - B.kappa) := by
  rw [B.scalar_schur_exact hA hD (Rat.ne_of_gt hdetpos)]
  exact Rat.le_refl

/-- Scalar Schur equality `alpha_SDPI = alpha_D` iff `C = 0`. -/
theorem scalar_schur_equality (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hSV : 0 < B.SV) :
    B.alphaSDPI = B.alphaD ↔ B.C ^ 2 = 0 := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hSVne : B.SV ≠ 0 := Rat.ne_of_gt hSV
  constructor
  · intro h
    unfold alphaSDPI alphaD SV at h
    simp only [Rat.div_def] at h
    grind
  · intro hC2
    unfold alphaSDPI alphaD SV
    simp only [Rat.div_def] at *
    grind

/-- Scalar sharp Schur ceiling under `alpha_D <= a0`, `W <= K_W`, `q = a0 K_W/n'^2 < 1`. -/
theorem scalar_schur_ceiling (B : Block) (hA : 0 < B.A) (hD : 0 < B.D)
    (hn : 0 < B.n) (hdetpos : 0 < B.det) {a0 KW : Rat}
    (ha : B.alphaD ≤ a0) (hW : B.W ≤ KW)
    (hq : a0 * KW / B.n ^ 2 < 1) :
    B.alphaSDPI ≤ a0 / (1 - a0 * KW / B.n ^ 2) := by
  have hdetne : B.det ≠ 0 := Rat.ne_of_gt hdetpos
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hnne : B.n ≠ 0 := Rat.ne_of_gt hn
  have hDpos : 0 < B.D := hD
  have haDpos : 0 < B.alphaD := by unfold alphaD; exact rat_div_pos (by grind) hD
  have ha0nonneg : 0 ≤ a0 := Rat.le_trans (Rat.le_of_lt haDpos) ha
  have hWnonneg : 0 ≤ B.W := by
    unfold W Lambda
    have hL : 0 ≤ B.C ^ 2 / B.A := rat_div_nonneg (rat_sq_nonneg B.C) hA
    exact Rat.mul_nonneg (Rat.le_of_lt (Rat.pow_pos hn)) hL
  have hKWnonneg : 0 ≤ KW := Rat.le_trans hWnonneg hW
  have hqnonneg : 0 ≤ a0 * KW / B.n ^ 2 :=
    rat_div_nonneg (Rat.mul_nonneg ha0nonneg hKWnonneg) (Rat.pow_pos hn)
  have hn2pos : 0 < B.n ^ 2 := Rat.pow_pos hn
  have hk_le_q : B.kappa ≤ a0 * KW / B.n ^ 2 := by
    have h1 : B.kappa = B.alphaD * B.W / B.n ^ 2 := by
      unfold kappa alphaD W Lambda; simp only [Rat.div_def]; grind
    rw [h1]
    have hprod : B.alphaD * B.W ≤ a0 * KW :=
      Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ha hWnonneg)
        (Rat.mul_le_mul_of_nonneg_left hW ha0nonneg)
    have hinv : 0 ≤ (B.n ^ 2)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hn2pos)
    have hm := Rat.mul_le_mul_of_nonneg_right hprod hinv
    simpa [Rat.div_def] using hm
  have h1k : 1 - a0 * KW / B.n ^ 2 ≤ 1 - B.kappa := by grind
  have h1kpos : 0 < 1 - B.kappa := by grind
  have h1qpos : 0 < 1 - a0 * KW / B.n ^ 2 := by grind
  rw [B.scalar_schur_exact hA hD hdetne]
  have hstep1 : B.alphaD * (1 - a0 * KW / B.n ^ 2) ≤ a0 * (1 - a0 * KW / B.n ^ 2) :=
    Rat.mul_le_mul_of_nonneg_right ha (by grind)
  have hstep2 : a0 * (1 - a0 * KW / B.n ^ 2) ≤ a0 * (1 - B.kappa) :=
    Rat.mul_le_mul_of_nonneg_left h1k ha0nonneg
  have hgoal : B.alphaD * (1 - a0 * KW / B.n ^ 2) ≤ a0 * (1 - B.kappa) :=
    Rat.le_trans hstep1 hstep2
  rw [rat_div_le_iff h1kpos]
  have hm := Rat.mul_le_mul_of_nonneg_right hgoal
    (Rat.le_of_lt ((Rat.inv_pos).mpr h1qpos))
  have hne1q : 1 - a0 * KW / B.n ^ 2 ≠ 0 := Rat.ne_of_gt h1qpos
  have hsimp : B.alphaD * (1 - a0 * KW / B.n ^ 2) * (1 - a0 * KW / B.n ^ 2)⁻¹ = B.alphaD := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hne1q, Rat.mul_one]
  have hrew : a0 * (1 - B.kappa) * (1 - a0 * KW / B.n ^ 2)⁻¹ =
      (a0 / (1 - a0 * KW / B.n ^ 2)) * (1 - B.kappa) := by
    simp only [Rat.div_def]; grind
  rw [hsimp] at hm
  rw [hrew] at hm
  exact hm

end Block

/-! ## 8. Arrowhead two-channel model: the effective-margin note effective-margin audit -/

/-- One coarse scalar channel `H_c = Rat` and two fibre channels `H_v = Rat^2`,
with `A=a`, `C=(c1,c2)`, `D=diag(d1,d2)`, fine side `n=n'`, upper scale `c0`.
The full block is the symmetric arrowhead `[[a,c1,c2],[c1,d1,0],[c2,0,d2]]`. -/
structure Arrow2 where
  a : Rat
  c1 : Rat
  c2 : Rat
  d1 : Rat
  d2 : Rat
  n : Rat
  c0 : Rat

namespace Arrow2

def normSq (B : Arrow2) : Rat := B.c1 ^ 2 + B.c2 ^ 2
def num (B : Arrow2) : Rat := B.c1 ^ 2 / B.d1 + B.c2 ^ 2 / B.d2
def s (B : Arrow2) : Rat := B.normSq / B.a
def W (B : Arrow2) : Rat := B.n ^ 2 * B.normSq / B.a
def kappa (B : Arrow2) : Rat := B.num / B.a
def rho (B : Arrow2) : Rat := B.num / B.normSq
def alphaD (B : Arrow2) : Rat := if B.d1 ≤ B.d2 then 1 / B.d1 else 1 / B.d2
def qB (B : Arrow2) (x1 x2 : Rat) : Rat := (B.c1 * x1 + B.c2 * x2) ^ 2 / B.a
def qD (B : Arrow2) (x1 x2 : Rat) : Rat := B.d1 * x1 ^ 2 + B.d2 * x2 ^ 2
def qSV (B : Arrow2) (x1 x2 : Rat) : Rat := B.qD x1 x2 - B.qB x1 x2
def invMin (x y : Rat) : Rat := 1 / (if x ≤ y then x else y)
def alphaSVdiag (B : Arrow2) : Rat := invMin B.d1 (B.d2 - B.c2 ^ 2 / B.a)

/-- Schur-complement certificate for `0 <= T <= c0 I` of the arrowhead block. -/
def admissible (B : Arrow2) : Prop :=
  0 < B.a ∧ 0 < B.d1 ∧ 0 < B.d2 ∧
  0 ≤ B.d1 - B.c1 ^ 2 / B.a ∧ 0 ≤ B.d2 - B.c2 ^ 2 / B.a ∧
  B.a < B.c0 ∧
  0 ≤ B.c0 - B.d1 - B.c1 ^ 2 / (B.c0 - B.a) ∧
  0 ≤ B.c0 - B.d2 - B.c2 ^ 2 / (B.c0 - B.a)

theorem normSq_nonneg (B : Arrow2) : 0 ≤ B.normSq := by
  unfold normSq
  exact Rat.add_nonneg (rat_sq_nonneg B.c1) (rat_sq_nonneg B.c2)

/-- Weighted Cauchy-Schwarz identity in the two fibre channels. -/
theorem weighted_cs_identity (B : Arrow2) (hd1 : B.d1 ≠ 0) (hd2 : B.d2 ≠ 0)
    (x1 x2 : Rat) :
    (B.c1 ^ 2 / B.d1 + B.c2 ^ 2 / B.d2) * (B.d1 * x1 ^ 2 + B.d2 * x2 ^ 2)
        - (B.c1 * x1 + B.c2 * x2) ^ 2
      = (B.c1 * B.d2 * x2 - B.c2 * B.d1 * x1) ^ 2 / (B.d1 * B.d2) := by
  have h12 : B.d1 * B.d2 ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hd1 h
    · exact hd2 h
  simp only [Rat.div_def] at *
  grind

theorem weighted_cs (B : Arrow2) (hd1 : 0 < B.d1) (hd2 : 0 < B.d2)
    (x1 x2 : Rat) :
    (B.c1 * x1 + B.c2 * x2) ^ 2
      ≤ (B.c1 ^ 2 / B.d1 + B.c2 ^ 2 / B.d2) * (B.d1 * x1 ^ 2 + B.d2 * x2 ^ 2) := by
  have hid := B.weighted_cs_identity (Rat.ne_of_gt hd1) (Rat.ne_of_gt hd2) x1 x2
  have hsq : 0 ≤ (B.c1 * B.d2 * x2 - B.c2 * B.d1 * x1) ^ 2 / (B.d1 * B.d2) :=
    rat_div_nonneg (rat_sq_nonneg _) (Rat.mul_pos hd1 hd2)
  grind

/-- Variational upper bound `q_B(x) <= kappa * q_D(x)` for every fibre vector. -/
theorem kappa_upper (B : Arrow2) (ha : 0 < B.a) (hd1 : 0 < B.d1) (hd2 : 0 < B.d2)
    (x1 x2 : Rat) :
    B.qB x1 x2 ≤ B.kappa * B.qD x1 x2 := by
  have hcs := B.weighted_cs hd1 hd2 x1 x2
  have hainv : 0 ≤ B.a⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr ha)
  have hm := Rat.mul_le_mul_of_nonneg_left hcs hainv
  unfold qB qD kappa num
  simp only [Rat.div_def] at hm ⊢
  grind

/-- The variational upper bound is attained at `x_i = c_i/d_i`. -/
theorem kappa_attained (B : Arrow2) (ha : 0 < B.a) (hd1 : 0 < B.d1) (hd2 : 0 < B.d2) :
    B.qB (B.c1 / B.d1) (B.c2 / B.d2)
      = B.kappa * B.qD (B.c1 / B.d1) (B.c2 / B.d2) := by
  have hd1ne : B.d1 ≠ 0 := Rat.ne_of_gt hd1
  have hd2ne : B.d2 ≠ 0 := Rat.ne_of_gt hd2
  have hane : B.a ≠ 0 := Rat.ne_of_gt ha
  unfold qB qD kappa num
  simp only [Rat.div_def] at *
  grind

/-- Exact identity `kappa = rho * s` in the arrowhead model (`normSq != 0`). -/
theorem kappa_eq_rho_s (B : Arrow2) (ha : 0 < B.a) (hd1 : 0 < B.d1) (hd2 : 0 < B.d2)
    (hnorm : B.normSq ≠ 0) :
    B.kappa = B.rho * B.s := by
  have hane : B.a ≠ 0 := Rat.ne_of_gt ha
  have hd1ne : B.d1 ≠ 0 := Rat.ne_of_gt hd1
  have hd2ne : B.d2 ≠ 0 := Rat.ne_of_gt hd2
  unfold kappa rho s num normSq at *
  simp only [Rat.div_def] at *
  grind

theorem rho_diff (B : Arrow2) (hd1 : 0 < B.d1) (hd2 : 0 < B.d2)
    (hnorm : B.normSq ≠ 0) :
    1 / B.d1 - B.rho = (B.c2 ^ 2 * (B.d2 - B.d1)) / (B.d1 * B.d2 * B.normSq) := by
  have hd1ne : B.d1 ≠ 0 := Rat.ne_of_gt hd1
  have hd2ne : B.d2 ≠ 0 := Rat.ne_of_gt hd2
  unfold rho num normSq at *
  simp only [Rat.div_def] at *
  grind

/-- Effective-margin bound `rho <= alpha_D`, with `d1` the bottom eigenvalue. -/
theorem rho_le_alphaD (B : Arrow2) (hd1 : 0 < B.d1) (hle : B.d1 ≤ B.d2)
    (hd2 : 0 < B.d2) (hnorm : B.normSq ≠ 0) :
    B.rho ≤ B.alphaD := by
  have hnormpos : 0 < B.normSq := Rat.lt_of_le_of_ne (B.normSq_nonneg) (Ne.symm hnorm)
  have hdenpos : 0 < B.d1 * B.d2 * B.normSq := by
    exact Rat.mul_pos (Rat.mul_pos hd1 hd2) hnormpos
  have hnum : 0 ≤ B.c2 ^ 2 * (B.d2 - B.d1) :=
    Rat.mul_nonneg (rat_sq_nonneg B.c2) (by grind)
  have hnn : 0 ≤ (B.c2 ^ 2 * (B.d2 - B.d1)) / (B.d1 * B.d2 * B.normSq) :=
    rat_div_nonneg hnum hdenpos
  have hdiff := B.rho_diff hd1 hd2 hnorm
  unfold alphaD
  simp [hle]
  grind

/-- Diagonal `S_V` inverse minimum for the `c2 = 0` family. -/
def alphaSVdiag1 (B : Arrow2) : Rat := invMin (B.d1 - B.c1 ^ 2 / B.a) B.d2

theorem invMin_eq_left {x y : Rat} (h : x ≤ y) : invMin x y = 1 / x := by
  unfold invMin
  simp [h]

/-- Sharp equality characterisation `rho = alpha_D` iff `c2=0` or `d1=d2`
(when `d1 <= d2` is the bottom eigenvalue and `normSq != 0`). -/
theorem rho_eq_alphaD_iff (B : Arrow2) (hd1 : 0 < B.d1) (hle : B.d1 ≤ B.d2)
    (hd2 : 0 < B.d2) (hnorm : B.normSq ≠ 0) :
    B.rho = B.alphaD ↔ B.c2 = 0 ∨ B.d1 = B.d2 := by
  have hnormpos : 0 < B.normSq := Rat.lt_of_le_of_ne (B.normSq_nonneg) (Ne.symm hnorm)
  have hdenpos : 0 < B.d1 * B.d2 * B.normSq :=
    Rat.mul_pos (Rat.mul_pos hd1 hd2) hnormpos
  have hdenne : B.d1 * B.d2 * B.normSq ≠ 0 := Rat.ne_of_gt hdenpos
  have hdiff := B.rho_diff hd1 hd2 hnorm
  have halpha : B.alphaD = 1 / B.d1 := by unfold alphaD; simp [hle]
  have hinvne : (B.d1 * B.d2 * B.normSq)⁻¹ ≠ 0 := by
    intro h0
    have hcancel := Rat.mul_inv_cancel (B.d1 * B.d2 * B.normSq) hdenne
    rw [h0, Rat.mul_zero] at hcancel
    grind
  constructor
  · intro h
    rw [halpha] at h
    have hzero : 1 / B.d1 - B.rho = 0 := by grind
    rw [hdiff, Rat.div_def] at hzero
    have hnumzero : B.c2 ^ 2 * (B.d2 - B.d1) = 0 := by
      rcases Rat.mul_eq_zero.mp hzero with hn | hi
      · exact hn
      · exact absurd hi hinvne
    rcases Rat.mul_eq_zero.mp hnumzero with hsq | hdd
    · left
      rw [Rat.pow_succ] at hsq
      simp only [Rat.pow_one] at hsq
      rcases Rat.mul_eq_zero.mp hsq with h | h
      · exact h
      · exact h
    · right; grind
  · intro h
    rw [halpha]
    have hzero : 1 / B.d1 - B.rho = 0 := by
      rw [hdiff]
      rcases h with hc2 | hdd
      · have hz : B.c2 ^ 2 * (B.d2 - B.d1) = 0 := by rw [hc2]; grind
        rw [hz, Rat.div_def, Rat.zero_mul]
      · have hz : B.c2 ^ 2 * (B.d2 - B.d1) = 0 := by rw [← hdd]; grind
        rw [hz, Rat.div_def, Rat.zero_mul]
    grind

/-- Upper Schur-bracket equality for every non-scalar block with `c2 = 0`
(`d1` bottom, `S_V` diagonal with bottom eigenvalue `(1-kappa) d1`). -/
theorem upper_equality_c2zero (B : Arrow2) (ha : 0 < B.a) (hd1 : 0 < B.d1)
    (hle : B.d1 ≤ B.d2) (_hd2 : 0 < B.d2) (hc2 : B.c2 = 0)
    (hpos : 0 < B.d1 - B.c1 ^ 2 / B.a) :
    B.alphaSVdiag1 = B.alphaD / (1 - B.kappa) := by
  have hd1ne : B.d1 ≠ 0 := Rat.ne_of_gt hd1
  have hane : B.a ≠ 0 := Rat.ne_of_gt ha
  have hposne : B.d1 - B.c1 ^ 2 / B.a ≠ 0 := Rat.ne_of_gt hpos
  have hle2 : B.d1 - B.c1 ^ 2 / B.a ≤ B.d2 := by
    have hnonneg : 0 ≤ B.c1 ^ 2 / B.a := rat_div_nonneg (rat_sq_nonneg B.c1) (by grind)
    grind
  unfold alphaSVdiag1 invMin alphaD kappa num
  simp [hc2, hle, hle2]
  simp only [Rat.div_def] at *
  grind

/-- Corrected lower-equality criterion for the diagonal `c1 = 0` family:
`alpha_SDPI = alpha_D` iff `d1` is bottom AND `c2^2/a <= d2 - d1`.
(The printed the effective-margin note Theorem 2(1) only imposed `B e1 = 0`, i.e. `c1=0`.) -/
theorem lower_equality_c1zero (B : Arrow2) (ha : 0 < B.a) (hd1 : 0 < B.d1)
    (hle : B.d1 ≤ B.d2) (_hd2 : 0 < B.d2) (_hc1 : B.c1 = 0)
    (hpos : 0 < B.d2 - B.c2 ^ 2 / B.a) :
    B.alphaSVdiag = B.alphaD ↔ B.c2 ^ 2 / B.a ≤ B.d2 - B.d1 := by
  have hd1ne : B.d1 ≠ 0 := Rat.ne_of_gt hd1
  have hane : B.a ≠ 0 := Rat.ne_of_gt ha
  have he2ne : B.d2 - B.c2 ^ 2 / B.a ≠ 0 := Rat.ne_of_gt hpos
  have halpha : B.alphaD = 1 / B.d1 := by unfold alphaD; simp [hle]
  by_cases h : B.d1 ≤ B.d2 - B.c2 ^ 2 / B.a
  · have hiff : B.c2 ^ 2 / B.a ≤ B.d2 - B.d1 := by grind
    constructor
    · intro _; exact hiff
    · intro _
      rw [halpha]
      unfold alphaSVdiag invMin
      simp [h]
  · have hlt : B.d2 - B.c2 ^ 2 / B.a < B.d1 := by grind
    have hrhs : ¬ (B.c2 ^ 2 / B.a ≤ B.d2 - B.d1) := by grind
    constructor
    · intro heq
      exfalso
      rw [halpha] at heq
      unfold alphaSVdiag invMin at heq
      simp [h] at heq
      have hltinv : 1 / B.d1 < 1 / (B.d2 - B.c2 ^ 2 / B.a) :=
        rat_div_lt_div_left (by grind : (0 : Rat) < 1) hd1 hpos hlt
      grind
    · intro hcon; exact absurd hcon hrhs

/-- the effective-margin note hidden-mode family (relabelled so `d1=eps` is bottom):
`D=diag(eps,1)`, `C=(0,1/2)`, `A=1`, `n=2`, `c0=2`. -/
def hiddenBlock (eps : Rat) : Arrow2 :=
  { a := 1, c1 := 0, c2 := 1 / 2, d1 := eps, d2 := 1, n := 2, c0 := 2 }

/-- the effective-margin note coupled-bottom family (relabelled):
`D=diag(2/k^2,1)`, `C=(1/k,0)`, `A=1`, `n=2`, `c0=2`. -/
def coupledBlock (k : Rat) : Arrow2 :=
  { a := 1, c1 := 1 / k, c2 := 0, d1 := 2 / k ^ 2, d2 := 1, n := 2, c0 := 2 }

def upperEqBlock : Arrow2 :=
  { a := 1, c1 := 1 / 2, c2 := 0, d1 := 1, d2 := 2, n := 2, c0 := 4 }

def lowerGoodBlock : Arrow2 :=
  { a := 1, c1 := 0, c2 := 1 / 2, d1 := 1, d2 := 2, n := 2, c0 := 4 }

/-- Exact rational counterexample to the effective-margin note Theorem 2(1) lower-equality iff:
`D=diag(1,2)`, `C=(0,5/4)`, `A=1`, `n=2`, `c0=4`. -/
def lowerErrBlock : Arrow2 :=
  { a := 1, c1 := 0, c2 := 5 / 4, d1 := 1, d2 := 2, n := 2, c0 := 4 }

theorem hiddenBlock_values (eps : Rat) (h0 : 0 < eps) (h3 : eps < 3 / 4) :
    let B := hiddenBlock eps
    B.admissible ∧ B.W = 1 ∧ B.kappa = 1 / 4 ∧ B.rho = 1 ∧
      B.alphaD = 1 / eps ∧ B.alphaSVdiag = 1 / eps := by
  have hle1 : eps ≤ 1 := by grind
  have hne : eps ≠ 0 := Rat.ne_of_gt h0
  simp [hiddenBlock, admissible, W, kappa, rho, num, normSq, alphaD, alphaSVdiag,
    invMin, hle1]
  grind

theorem coupledBlock_values (k : Rat) (hk : 5 ≤ k) :
    let B := coupledBlock k
    B.admissible ∧ B.W = 4 / k ^ 2 ∧ B.kappa = 1 / 2 ∧ B.rho = k ^ 2 / 2 ∧
      B.alphaD = k ^ 2 / 2 ∧ B.alphaSVdiag1 = k ^ 2 := by
  have hkpos : 0 < k := by grind
  have hkne : k ≠ 0 := Rat.ne_of_gt hkpos
  have hk2pos : 0 < k ^ 2 := Rat.pow_pos hkpos
  have hk2 : (2 : Rat) ≤ k ^ 2 := by
    have h1 : (5 : Rat) * 5 ≤ k * 5 := Rat.mul_le_mul_of_nonneg_right hk (by grind)
    have h2 : (5 : Rat) * k ≤ k * k := Rat.mul_le_mul_of_nonneg_right hk (Rat.le_of_lt hkpos)
    have hsq : k ^ 2 = k * k := by rw [Rat.pow_succ]; simp
    rw [hsq]; grind
  have h2div : 2 / k ^ 2 ≤ 1 := by
    rw [rat_div_le_iff hk2pos]
    simpa using hk2
  have hnonneg : 0 ≤ (1 / k) ^ 2 / 1 :=
    rat_div_nonneg (rat_sq_nonneg _) (by grind)
  have hif2 : 2 / k ^ 2 - (1 / k) ^ 2 / 1 ≤ 1 := by grind
  simp [coupledBlock, admissible, W, kappa, rho, num, normSq, alphaD, alphaSVdiag1,
    invMin, h2div, hif2]
  simp only [Rat.div_def] at *
  grind

theorem upperEqBlock_values :
    upperEqBlock.admissible ∧ upperEqBlock.alphaD = 1 ∧
      upperEqBlock.kappa = 1 / 4 ∧ upperEqBlock.rho = 1 ∧
      upperEqBlock.W = 1 ∧ upperEqBlock.alphaSVdiag1 = 4 / 3 ∧
      (4 : Rat) / 3 = upperEqBlock.alphaD / (1 - upperEqBlock.kappa) := by
  simp [upperEqBlock, admissible, alphaD, kappa, rho, W, num, normSq, alphaSVdiag1, invMin]
  grind

theorem lowerErrBlock_values :
    lowerErrBlock.admissible ∧ lowerErrBlock.alphaD = 1 ∧
      lowerErrBlock.alphaSVdiag = 16 / 7 ∧ lowerErrBlock.kappa = 25 / 32 ∧
      lowerErrBlock.c1 = 0 ∧ lowerErrBlock.qB 1 0 = 0 ∧
      lowerErrBlock.alphaSVdiag ≠ lowerErrBlock.alphaD := by
  simp [lowerErrBlock, admissible, alphaD, kappa, qB, num, alphaSVdiag, invMin]
  grind

def ceilingBlock : Block := { A := 1 / 4, C := 1 / 4, D := 1 / 2, n := 2, c0 := 4 }
def thresholdBlock : Block := { A := 5 / 8, C := 1 / 2, D := 1 / 2, n := 2, c0 := 4 }

theorem ceiling_attainment_instance :
    (YM.FibreMargin.admissible ceilingBlock) ∧ ceilingBlock.W = 1 ∧
      ceilingBlock.alphaD = 2 ∧ ceilingBlock.kappa = 1 / 2 ∧
      ceilingBlock.alphaSDPI = 4 ∧
      (4 : Rat) = (2 : Rat) / (1 - (2 : Rat) * 1 / (2 : Rat) ^ 2) := by
  simp [ceilingBlock, YM.FibreMargin.admissible, Block.W, Block.Lambda, Block.alphaD,
    Block.kappa, Block.SV, Block.alphaSDPI]
  grind

theorem threshold_instance :
    (YM.FibreMargin.admissible thresholdBlock) ∧ thresholdBlock.W = 8 / 5 ∧
      thresholdBlock.alphaD = 2 ∧ thresholdBlock.kappa = 4 / 5 ∧
      thresholdBlock.alphaSDPI = 10 ∧ thresholdBlock.W < 2 := by
  simp [thresholdBlock, YM.FibreMargin.admissible, Block.W, Block.Lambda, Block.alphaD,
    Block.kappa, Block.alphaSDPI, Block.SV]
  grind

end Arrow2

end YM.FibreMargin


#print axioms YM.FibreMargin.Block.fibre_identities
#print axioms YM.FibreMargin.Block.sandwich
#print axioms YM.FibreMargin.Block.m2_implies_w
#print axioms YM.FibreMargin.Block.w_margin_implies_m2
#print axioms YM.FibreMargin.s1_values
#print axioms YM.FibreMargin.s1_admissible_of_c0
#print axioms YM.FibreMargin.s1_not_admissible
#print axioms YM.FibreMargin.s1p_values
#print axioms YM.FibreMargin.s2_violates_D_le_c0
#print axioms YM.FibreMargin.two_channel_strict_example
#print axioms YM.FibreMargin.tower_c0_identity
#print axioms YM.FibreMargin.tower_fixed_aspect
#print axioms YM.FibreMargin.nhit_identity_corrected
#print axioms YM.FibreMargin.nhit_old_erratum
#print axioms YM.FibreMargin.hidden_hit_count
#print axioms YM.FibreMargin.hidden_bound_algebra
#print axioms YM.FibreMargin.hidden_step
#print axioms YM.FibreMargin.cert_m2
#print axioms YM.FibreMargin.cert_m3
#print axioms YM.FibreMargin.cert_m4
#print axioms YM.FibreMargin.consumer_sample_rationals
#print axioms YM.FibreMargin.Block.strict_lower_edge
#print axioms YM.FibreMargin.Block.scalar_schur_exact
#print axioms YM.FibreMargin.Block.scalar_schur_lower
#print axioms YM.FibreMargin.Block.scalar_schur_upper
#print axioms YM.FibreMargin.Block.scalar_schur_equality
#print axioms YM.FibreMargin.Block.scalar_schur_ceiling
#print axioms YM.FibreMargin.Arrow2.normSq_nonneg
#print axioms YM.FibreMargin.Arrow2.weighted_cs_identity
#print axioms YM.FibreMargin.Arrow2.weighted_cs
#print axioms YM.FibreMargin.Arrow2.kappa_upper
#print axioms YM.FibreMargin.Arrow2.kappa_attained
#print axioms YM.FibreMargin.Arrow2.kappa_eq_rho_s
#print axioms YM.FibreMargin.Arrow2.rho_diff
#print axioms YM.FibreMargin.Arrow2.rho_le_alphaD
#print axioms YM.FibreMargin.Arrow2.rho_eq_alphaD_iff
#print axioms YM.FibreMargin.Arrow2.upper_equality_c2zero
#print axioms YM.FibreMargin.Arrow2.lower_equality_c1zero
#print axioms YM.FibreMargin.Arrow2.hiddenBlock_values
#print axioms YM.FibreMargin.Arrow2.coupledBlock_values
#print axioms YM.FibreMargin.Arrow2.upperEqBlock_values
#print axioms YM.FibreMargin.Arrow2.lowerErrBlock_values
#print axioms YM.FibreMargin.Arrow2.ceiling_attainment_instance
#print axioms YM.FibreMargin.Arrow2.threshold_instance
