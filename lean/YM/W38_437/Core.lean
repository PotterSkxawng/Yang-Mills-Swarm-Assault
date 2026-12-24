import YM.W32D.SDPIGram

/-!
# YM.W38_437.Core - sharp report scalar SDPI/Gram cores, sharpness, and rational tower bounds

Self-contained Lean 4 extension of the canonical `YM.report.SDPIGram` rational
`Block2` core (`import Init` only, no Mathlib, no `sorry`, no custom `axiom`,
no `native_decide`).

It formalizes the scalar-block rational core of the report C12 sharp closure chain
(report-188 / report-189 / report-192):

1. `gramPSD_iff_frontier`: exact scalar Gram frontier
   `gramPSD ↔ beta + deltaSq / (CA - alpha) ≤ CB`.
2. `sharp_gram_closure_general` with the two report specializations:
   - `sharp_gram_closure_inv`: `κ ≤ K1/n`, `n > K1`,
     `CB = (1 + K0/n) * (1 + (CA0/m) * K1/(n - K1))`;
   - `sharp_gram_closure_sq`: `κ ≤ K1/n²`, `n² > K1`,
     `CB = (1 + K0/n) * (1 + (CA0/m) * K1/(n² - K1))`.
   No `β ≤ 2`, `n ≥ 4`, or `K0 + 2*K1 ≤ n` hypothesis is used.
3. Sharpness in the scalar three-bound box (`sharp_frontier_attained`, etc.):
   for every admissible rational `(CA0, m, K0, K1, n, L)` an explicit rational
   scalar block attains `alpha = CA0 - m`, `beta0 = 1 + K0/n`,
   `kappa = K1/L`, and its exact Gram frontier is the sharp constant; every
   `CB` below it fails. Thus no closure using only those three scalar bounds
   can improve the report constant.
4. Rational dyadic tower products: finite geometric sums and the elementary
   `∏(1+x_j) ≤ 1/(1-Σx_j)` majorant yield exact rational uniform-product
   bounds for the sharp `n^{-1}` and `n^{-2}` closures without `Real`/`exp`.

Scope: finite rational algebra only. The general-Hilbert-block inequality
`δ² ≤ α β κ` and the analytic/Cor. 102/Wilson inputs `(M1)-(M4)`, `(H1)` are
not formalized here; nothing here is an actual 4D SU(2) Wilson theorem.
-/

namespace YM.W38_437

open YM.W32D
open YM.W32D.Block2

/-- Sharp scalar Gram-closure constant with leakage denominator `L` and
margin ratio `r`: `(1 + K0/n) * (1 + r*K1/(L - K1))`. -/
def sharpCB (K0 K1 n L r : Rat) : Rat :=
  (1 + K0 / n) * (1 + r * K1 / (L - K1))

/-- report `n^{-1}` branch constant (`L = n`). -/
def sharpCB1 (K0 K1 n r : Rat) : Rat :=
  sharpCB K0 K1 n n r

/-- report `n^{-2}` branch constant (`L = n^2`). -/
def sharpCB2 (K0 K1 n r : Rat) : Rat :=
  sharpCB K0 K1 n (n ^ 2) r

/-! ## 1. Exact scalar Gram frontier -/

theorem deltaSq_nonneg {B : Block2} {Bc : Rat} (hD : 0 < B.D) (hS : 0 < B.S)
    (hBc : 0 ≤ Bc) : 0 ≤ B.deltaSq Bc := by
  unfold Block2.deltaSq
  exact rat_div_nonneg (Rat.mul_nonneg hBc (rat_sq_nonneg B.C))
    (Rat.mul_pos (rat_sq_pos hD) (rat_sq_pos hS))

/-- Exact scalar-block Gram frontier: under positivity of the block and of
`CA`, `CB`, `CA - alpha`, the Gram inequality is equivalent to
`beta + deltaSq / (CA - alpha) ≤ CB`. -/
theorem gramPSD_iff_frontier {B : Block2} {Bc CA CB : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hCA : 0 < CA) (hCB : 0 < CB) (hgap : 0 < CA - B.alpha) :
    B.gramPSD Bc CA CB ↔
      B.beta Bc + B.deltaSq Bc / (CA - B.alpha) ≤ CB := by
  rw [B.gramPSD_iff_margins hD hS hBc hCA hCB]
  unfold Block2.gramMargins
  have hδnn : 0 ≤ B.deltaSq Bc := deltaSq_nonneg hD hS hBc
  constructor
  · intro h
    rcases h with ⟨hα, hβ, hδ⟩
    have hdiv : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc := by
      rw [rat_div_le_iff hgap]
      have hcomm : (CB - B.beta Bc) * (CA - B.alpha) =
          (CA - B.alpha) * (CB - B.beta Bc) := Rat.mul_comm _ _
      rw [hcomm]
      exact hδ
    grind
  · intro h
    have hdiv : B.deltaSq Bc / (CA - B.alpha) ≤ CB - B.beta Bc := by grind
    have hδ : B.deltaSq Bc ≤ (CA - B.alpha) * (CB - B.beta Bc) := by
      have h1 := (rat_div_le_iff hgap).mp hdiv
      have hcomm : (CB - B.beta Bc) * (CA - B.alpha) =
          (CA - B.alpha) * (CB - B.beta Bc) := Rat.mul_comm _ _
      rwa [hcomm] at h1
    have hβ : B.beta Bc ≤ CB := by
      have hq : 0 ≤ B.deltaSq Bc / (CA - B.alpha) := rat_div_nonneg hδnn hgap
      grind
    have hα : B.alpha ≤ CA := by grind
    exact ⟨hα, hβ, hδ⟩

/-! ## 2. Rational order helpers for the sharp closure -/

/-- On `[0,1)`, `x ↦ x/(1-x)` is monotone. -/
theorem div_one_sub_le {x y : Rat} (hx0 : 0 ≤ x) (hxy : x ≤ y) (hy1 : y < 1) :
    x / (1 - x) ≤ y / (1 - y) := by
  have hy0 : 0 ≤ y := Rat.le_trans hx0 hxy
  have hdx : 0 < 1 - x := by grind
  have hdy : 0 < 1 - y := by grind
  have hid : y / (1 - y) - x / (1 - x) =
      (y - x) / ((1 - y) * (1 - x)) := by
    simp only [Rat.div_def]
    grind
  rw [Rat.le_iff_sub_nonneg, hid]
  exact rat_div_nonneg (by grind) (Rat.mul_pos hdy hdx)

/-- Boundary identity `(1 + (r-1)κ)/(1-κ) = 1 + rκ/(1-κ)`. -/
theorem ratio_identity (r κ : Rat) (h : 1 - κ ≠ 0) :
    (1 + (r - 1) * κ) / (1 - κ) = 1 + r * κ / (1 - κ) := by
  simp only [Rat.div_def]
  grind

/-! ## 3. General sharp Gram closure and the two report branches -/

/-- **Sharp scalar Gram closure (general leakage denominator `L > K1`)**:
if `alpha ≤ CA0 - m`, `m > 0`, `beta0 ≤ 1 + K0/n`, `kappa ≤ K1/L`,
`L > K1 ≥ 0`, `K0 ≥ 0`, `n > 0`, then Gram PSD holds at
`CB = (1 + K0/n) * (1 + (CA0/m) * K1/(L - K1))`. -/
theorem sharp_gram_closure_general {B : Block2} {Bc CA0 m K0 K1 n L : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hLK : K1 < L)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / L) :
    B.gramPSD Bc CA0 (sharpCB K0 K1 n L (CA0 / m)) := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hα0 : 0 < B.alpha := B.alpha_pos hD hS
  have hκ0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκ1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have hCA0 : 0 < CA0 := by grind
  have hgap : 0 < CA0 - B.alpha := by grind
  have hL : 0 < L := by grind
  have hrpos : 0 < CA0 / m := rat_div_pos hCA0 hm
  have hKL1 : K1 / L < 1 := by
    rw [Rat.lt_iff_sub_pos]
    have hid : 1 - K1 / L = (L - K1) / L := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_pos (by grind) hL
  have hK0n0 : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
  have hterm0 : 0 ≤ (CA0 / m) * K1 / (L - K1) :=
    rat_div_nonneg (Rat.mul_nonneg (Rat.le_of_lt hrpos) hK1) (by grind)
  have hCBpos : 0 < sharpCB K0 K1 n L (CA0 / m) := by
    unfold sharpCB
    apply Rat.mul_pos
    · grind
    · grind
  rw [gramPSD_iff_frontier (B := B) hD hS hBc hCA0 hCBpos hgap]
  unfold sharpCB
  -- Step A: ratio bound alpha/(CA0-alpha) <= CA0/m - 1
  have hratio : B.alpha / (CA0 - B.alpha) ≤ CA0 / m - 1 := by
    rw [rat_div_le_iff hgap]
    have hmle : m ≤ CA0 - B.alpha := by grind
    have hαm0 : 0 ≤ CA0 - m := by grind
    have hmul : B.alpha * m ≤ (CA0 - m) * (CA0 - B.alpha) :=
      rat_mul_le_mul hα hmle (Rat.le_of_lt hm) hαm0
    have h1 : B.alpha ≤ ((CA0 - m) * (CA0 - B.alpha)) / m :=
      (rat_le_div_iff hm).mpr hmul
    have hid : (CA0 / m - 1) * (CA0 - B.alpha) =
        ((CA0 - m) * (CA0 - B.alpha)) / m := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact h1
  -- Step B: beta factor bound
  have hstepA : B.beta Bc + B.deltaSq Bc / (CA0 - B.alpha) ≤
      B.beta Bc * (1 + (CA0 / m - 1) * B.kappa) := by
    rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
    have hκmul : (B.alpha / (CA0 - B.alpha)) * B.kappa ≤
        (CA0 / m - 1) * B.kappa :=
      Rat.mul_le_mul_of_nonneg_right hratio hκ0
    have hβnn : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
    have hid : (B.alpha * B.beta Bc * B.kappa) / (CA0 - B.alpha) =
        B.beta Bc * ((B.alpha / (CA0 - B.alpha)) * B.kappa) := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    have h1 := Rat.mul_le_mul_of_nonneg_left hκmul hβnn
    grind
  have hβeq : B.beta Bc = B.beta0 Bc / (1 - B.kappa) :=
    B.beta_eq hD hS Bc
  have hdenκ : 0 < 1 - B.kappa := by grind
  have hβbound : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [hβeq]
    exact rat_div_le_div_right hβ0 hdenκ
  have hrm1 : 0 ≤ CA0 / m - 1 := by
    have h1 : 1 ≤ CA0 / m := by
      rw [rat_le_div_iff hm, Rat.one_mul]
      grind
    grind
  have hfac : 0 ≤ 1 + (CA0 / m - 1) * B.kappa := by
    have := Rat.mul_nonneg hrm1 hκ0
    grind
  have hstepB : B.beta Bc * (1 + (CA0 / m - 1) * B.kappa) ≤
      ((1 + K0 / n) / (1 - B.kappa)) * (1 + (CA0 / m - 1) * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hβbound hfac
  have hstepC : ((1 + K0 / n) / (1 - B.kappa)) *
        (1 + (CA0 / m - 1) * B.kappa) =
      (1 + K0 / n) * (1 + (CA0 / m) * B.kappa / (1 - B.kappa)) := by
    have hκne : 1 - B.kappa ≠ 0 := Rat.ne_of_gt hdenκ
    have hid := ratio_identity (CA0 / m) B.kappa hκne
    calc
      ((1 + K0 / n) / (1 - B.kappa)) * (1 + (CA0 / m - 1) * B.kappa)
          = (1 + K0 / n) * ((1 + (CA0 / m - 1) * B.kappa) / (1 - B.kappa)) := by
            simp only [Rat.div_def]
            grind
      _ = (1 + K0 / n) * (1 + (CA0 / m) * B.kappa / (1 - B.kappa)) := by
            rw [hid]
  have hκdiv : B.kappa / (1 - B.kappa) ≤ K1 / (L - K1) := by
    have h1 := div_one_sub_le hκ0 hκ hKL1
    have hk : (K1 / L) / (1 - K1 / L) = K1 / (L - K1) := by
      simp only [Rat.div_def]
      grind
    rwa [hk] at h1
  have hmono : (CA0 / m) * B.kappa / (1 - B.kappa) ≤
      (CA0 / m) * K1 / (L - K1) := by
    have h1 : B.kappa / (1 - B.kappa) ≤ K1 / (L - K1) := hκdiv
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt hrpos)
    have hid1 : (CA0 / m) * (B.kappa / (1 - B.kappa)) =
        (CA0 / m) * B.kappa / (1 - B.kappa) := by
      simp only [Rat.div_def]
      grind
    have hid2 : (CA0 / m) * (K1 / (L - K1)) =
        (CA0 / m) * K1 / (L - K1) := by
      simp only [Rat.div_def]
      grind
    rwa [hid1, hid2] at h2
  have hstepD : (1 + K0 / n) * (1 + (CA0 / m) * B.kappa / (1 - B.kappa)) ≤
      (1 + K0 / n) * (1 + (CA0 / m) * K1 / (L - K1)) := by
    apply Rat.mul_le_mul_of_nonneg_left _ (by grind : 0 ≤ 1 + K0 / n)
    grind
  have hAZ : B.beta Bc + B.deltaSq Bc / (CA0 - B.alpha) ≤
      ((1 + K0 / n) / (1 - B.kappa)) *
        (1 + (CA0 / m - 1) * B.kappa) :=
    Rat.le_trans hstepA hstepB
  rw [hstepC] at hAZ
  exact Rat.le_trans hAZ hstepD

/-- **report sharp `n^{-1}` Gram closure** (`κ ≤ K1/n`, `n > K1`):
`CB = (1 + K0/n)(1 + (CA0/m) K1/(n - K1))`. -/
theorem sharp_gram_closure_inv {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hnK1 : K1 < n)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramPSD Bc CA0 (sharpCB1 K0 K1 n (CA0 / m)) :=
  sharp_gram_closure_general (L := n) hD hS hBc hm hK0 hK1 hn hnK1 hα hβ0 hκ

/-- **report sharp `n^{-2}` Gram closure** (`κ ≤ K1/n²`, `n² > K1`):
`CB = (1 + K0/n)(1 + (CA0/m) K1/(n² - K1))`. -/
theorem sharp_gram_closure_sq {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hnK1 : K1 < n ^ 2)
    (hα : B.alpha ≤ CA0 - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n ^ 2) :
    B.gramPSD Bc CA0 (sharpCB2 K0 K1 n (CA0 / m)) :=
  sharp_gram_closure_general (L := n ^ 2) hD hS hBc hm hK0 hK1 hn hnK1 hα hβ0 hκ

/-- The report-306 / report extremizer `(A,C,D,Bc)=(9/100,1/10,10/9,99/1000)`. -/
theorem extremizer_invariants :
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).D = 10 / 9 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).S = 81 / 1000 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).alpha = 1 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).beta0 (99 / 1000) = 11 / 10 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).kappa = 1 / 10 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).beta (99 / 1000) = 11 / 9 ∧
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).deltaSq (99 / 1000) = 11 / 90 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Rat.div_def] <;> grind
  · simp only [Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.alpha, Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.beta0, Rat.div_def] <;> grind
  · simp only [Block2.kappa, Rat.div_def] <;> grind
  · simp only [Block2.beta, Block2.S, Rat.div_def] <;> grind
  · simp only [Block2.deltaSq, Block2.S, Rat.div_def] <;> grind

/-- Rational realization: every admissible scalar invariant triple
`(a, b, κ)` with `a > 0`, `b ≥ 0`, `0 ≤ κ < 1` is realized by an explicit
rational `Block2` and coarse scalar `Bc`. (Case `κ = 0`: `A=1, C=0, D=1/a`.
Case `κ > 0`: `D = 1/(a(1-κ))`, `A = C = κD`, `Bc = bA`.) -/
theorem exists_block_with_invariants {a b κ : Rat}
    (ha : 0 < a) (hb : 0 ≤ b) (hκ0 : 0 ≤ κ) (hκ1 : κ < 1) :
    ∃ (B : Block2) (Bc : Rat),
      0 < B.D ∧ 0 < B.S ∧ 0 ≤ Bc ∧
      B.alpha = a ∧ B.beta0 Bc = b ∧ B.kappa = κ := by
  by_cases hk : κ = 0
  · subst hk
    let B : Block2 := Block2.mk 1 0 (1 / a)
    refine ⟨B, b, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · dsimp only [B]
      exact rat_div_pos (by decide : (0 : Rat) < 1) ha
    · dsimp only [B, Block2.S]
      simp only [Rat.div_def]
      grind
    · exact hb
    · dsimp only [B, Block2.alpha, Block2.S]
      simp only [Rat.pow_succ, Rat.div_def]
      grind
    · dsimp only [B, Block2.beta0]
      simp only [Rat.div_def]
      grind
    · dsimp only [B, Block2.kappa]
      simp only [Rat.div_def]
      grind
  · have hkpos : 0 < κ := Rat.lt_of_le_of_ne hκ0 (Ne.symm hk)
    have h1κ : 0 < 1 - κ := by grind
    let D : Rat := 1 / (a * (1 - κ))
    have hDpos : 0 < D := by
      dsimp only [D]
      exact rat_div_pos (by decide : (0 : Rat) < 1) (Rat.mul_pos ha h1κ)
    let A : Rat := κ * D
    have hApos : 0 < A := Rat.mul_pos hkpos hDpos
    let B : Block2 := Block2.mk A A D
    have hSval : B.S = κ * D * (1 - κ) := by
      dsimp only [B, Block2.S, A]
      simp only [Rat.div_def]
      grind
    have hSpos : 0 < B.S := by
      rw [hSval]
      exact Rat.mul_pos (Rat.mul_pos hkpos hDpos) h1κ
    refine ⟨B, b * A, hDpos, hSpos, ?_, ?_, ?_, ?_⟩
    · exact Rat.mul_nonneg hb (Rat.le_of_lt hApos)
    · dsimp only [B, Block2.alpha, Block2.S]
      simp only [Rat.div_def]
      grind
    · dsimp only [B, Block2.beta0]
      simp only [Rat.div_def]
      grind
    · dsimp only [B, Block2.kappa]
      simp only [Rat.div_def]
      grind

/-- At the exact invariant triple `(alpha, beta0, kappa) = (CA0 - m, 1 + K0/n, K1/L)`
the scalar Gram frontier equals the report sharp constant. -/
theorem frontier_eq_sharpCB {B : Block2} {Bc CA0 m K0 K1 n L : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S)
    (hm : 0 < m) (_hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (_hn : 0 < n) (hLK : K1 < L)
    (hαeq : B.alpha = CA0 - m) (hβ0eq : B.beta0 Bc = 1 + K0 / n)
    (hκeq : B.kappa = K1 / L) :
    B.beta Bc + B.deltaSq Bc / (CA0 - B.alpha) =
      sharpCB K0 K1 n L (CA0 / m) := by
  have hL : 0 < L := by grind
  have hKL1 : K1 / L < 1 := by
    rw [Rat.lt_iff_sub_pos]
    have hid : 1 - K1 / L = (L - K1) / L := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_pos (by grind) hL
  have hgapm : CA0 - B.alpha = m := by grind
  rw [hgapm, B.deltaSq_eq_alpha_beta_kappa hD hS Bc,
    B.beta_eq hD hS Bc, hβ0eq, hκeq]
  unfold sharpCB
  have hLne : L ≠ 0 := Rat.ne_of_gt hL
  have hLKne : L - K1 ≠ 0 := by grind
  have hmne : m ≠ 0 := Rat.ne_of_gt hm
  have hdenne : 1 - K1 / L ≠ 0 := by grind
  simp only [Rat.div_def]
  grind

/-- **Sharpness / converse for the report constant.** For every admissible
rational triple `(CA0-m, 1+K0/n, K1/L)` there is a positive scalar block `B`
and `Bc ≥ 0` with those exact invariants, and for every `CB > 0`
`B.gramPSD Bc CA0 CB ↔ sharpCB K0 K1 n L (CA0/m) ≤ CB`. -/
theorem sharp_frontier_attained {CA0 m K0 K1 n L : Rat}
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hLK : K1 < L) (hαpos : 0 < CA0 - m) :
    ∃ (B : Block2) (Bc : Rat),
      0 < B.D ∧ 0 < B.S ∧ 0 ≤ Bc ∧
      B.alpha = CA0 - m ∧ B.beta0 Bc = 1 + K0 / n ∧
      B.kappa = K1 / L ∧
      (∀ CB : Rat, 0 < CB →
        (B.gramPSD Bc CA0 CB ↔ sharpCB K0 K1 n L (CA0 / m) ≤ CB)) := by
  have hL : 0 < L := by grind
  have hκ0 : 0 ≤ K1 / L := rat_div_nonneg hK1 hL
  have hκ1 : K1 / L < 1 := by
    rw [Rat.lt_iff_sub_pos]
    have hid : 1 - K1 / L = (L - K1) / L := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_pos (by grind) hL
  have hβ0 : 0 ≤ 1 + K0 / n := by
    have := rat_div_nonneg hK0 hn
    grind
  obtain ⟨B, Bc, hD, hS, hBc, hα, hβ0eq, hκeq⟩ :=
    exists_block_with_invariants (a := CA0 - m) (b := 1 + K0 / n) (κ := K1 / L)
      hαpos hβ0 hκ0 hκ1
  have hCA0 : 0 < CA0 := by grind
  refine ⟨B, Bc, hD, hS, hBc, hα, hβ0eq, hκeq, ?_⟩
  intro CB hCB
  have hgap : 0 < CA0 - B.alpha := by grind
  have hfront := gramPSD_iff_frontier (B := B) (Bc := Bc) (CA := CA0) (CB := CB)
    hD hS hBc hCA0 hCB hgap
  have hval := frontier_eq_sharpCB (B := B) (Bc := Bc) (CA0 := CA0) (m := m)
    (K0 := K0) (K1 := K1) (n := n) (L := L) hD hS hm hK0 hK1 hn hLK hα hβ0eq hκeq
  rw [hfront, hval]

/-- **No universal improvement below `sharpCB`**: every `CB < sharpCB ...` fails
for the explicit rational scalar block of `sharp_frontier_attained`, even though
that block satisfies the three scalar bounds with equalities. -/
theorem sharp_optimality_counterexample {CA0 m K0 K1 n L CB : Rat}
    (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hLK : K1 < L) (hαpos : 0 < CA0 - m)
    (hCBpos : 0 < CB) (hlt : CB < sharpCB K0 K1 n L (CA0 / m)) :
    ∃ (B : Block2) (Bc : Rat),
      0 < B.D ∧ 0 < B.S ∧ 0 ≤ Bc ∧
      B.alpha = CA0 - m ∧ B.beta0 Bc = 1 + K0 / n ∧
      B.kappa = K1 / L ∧ ¬ B.gramPSD Bc CA0 CB := by
  obtain ⟨B, Bc, hD, hS, hBc, hα, hβ0eq, hκeq, hiff⟩ :=
    sharp_frontier_attained (CA0 := CA0) (m := m) (K0 := K0) (K1 := K1)
      (n := n) (L := L) hm hK0 hK1 hn hLK hαpos
  refine ⟨B, Bc, hD, hS, hBc, hα, hβ0eq, hκeq, ?_⟩
  intro hgram
  have hle := (hiff CB hCBpos).mp hgram
  grind

/-! ## 4. Rational dyadic products and sharp-closure tower majorants -/

/-- `pow2 j = 2^j`. -/
def pow2 : Nat → Rat
  | 0 => 1
  | j + 1 => 2 * pow2 j

/-- `pow4 j = 4^j`. -/
def pow4 : Nat → Rat
  | 0 => 1
  | j + 1 => 4 * pow4 j

/-- `prod f J = ∏_{j=0}^{J-1} f j`. -/
def prod (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | J + 1 => prod f J * f J

/-- `sum f J = ∑_{j=0}^{J-1} f j`. -/
def sum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | J + 1 => sum f J + f J

theorem pow2_pos (j : Nat) : 0 < pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      exact Rat.mul_pos (by decide : (0 : Rat) < 2) ih

theorem pow4_pos (j : Nat) : 0 < pow4 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      exact Rat.mul_pos (by decide : (0 : Rat) < 4) ih

theorem pow2_ge_one (j : Nat) : (1 : Rat) ≤ pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have hstep : 2 * 1 ≤ 2 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      have hp : pow2 (j + 1) = 2 * pow2 j := rfl
      rw [hp]
      grind

theorem pow4_ge_one (j : Nat) : (1 : Rat) ≤ pow4 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have hstep : 4 * 1 ≤ 4 * pow4 j :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 4)
      have hp : pow4 (j + 1) = 4 * pow4 j := rfl
      rw [hp]
      grind

theorem pow4_eq_pow2_mul (j : Nat) : pow4 j = pow2 j * pow2 j := by
  induction j with
  | zero => simp [pow4, pow2]
  | succ j ih =>
      have h2 : pow2 (j + 1) = 2 * pow2 j := rfl
      have h4 : pow4 (j + 1) = 4 * pow4 j := rfl
      rw [h4, ih, h2]
      grind

theorem prod_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ prod f J := by
  induction J with
  | zero =>
      simp only [prod]
      decide
  | succ J ih =>
      exact Rat.mul_nonneg ih (hf J)

theorem prod_mul_prod (f g : Nat → Rat) (J : Nat) :
    prod f J * prod g J = prod (fun j => f j * g j) J := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      calc
        prod f J * f J * (prod g J * g J)
            = (prod f J * prod g J) * (f J * g J) := by grind
        _ = prod (fun j => f j * g j) J * (f J * g J) := by rw [ih]

theorem prod_le_prod {f g : Nat → Rat} (hf0 : ∀ j, 0 ≤ f j)
    (hfg : ∀ j, f j ≤ g j) (J : Nat) : prod f J ≤ prod g J := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      have hg0 : 0 ≤ prod g J :=
        prod_nonneg (fun j => Rat.le_trans (hf0 j) (hfg j)) J
      have h1 : prod f J * f J ≤ prod g J * f J :=
        Rat.mul_le_mul_of_nonneg_right ih (hf0 J)
      have h2 : prod g J * f J ≤ prod g J * g J :=
        Rat.mul_le_mul_of_nonneg_left (hfg J) hg0
      exact Rat.le_trans h1 h2

theorem prod_one (J : Nat) : prod (fun _ : Nat => (1 : Rat)) J = 1 := by
  induction J with
  | zero => rfl
  | succ J ih => simp only [prod, ih, Rat.mul_one]

theorem prod_le_one {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j) (h1 : ∀ j, f j ≤ 1)
    (J : Nat) : prod f J ≤ 1 := by
  induction J with
  | zero => simp [prod]
  | succ J ih =>
      simp only [prod]
      have hP0 : 0 ≤ prod f J := prod_nonneg h0 J
      have hstep : prod f J * f J ≤ prod f J * 1 :=
        Rat.mul_le_mul_of_nonneg_left (h1 J) hP0
      calc
        prod f J * f J ≤ prod f J * 1 := hstep
        _ = prod f J := Rat.mul_one _
        _ ≤ 1 := ih

theorem sum_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ sum f J := by
  induction J with
  | zero => simp [sum]
  | succ J ih =>
      simp only [sum]
      exact Rat.add_nonneg ih (hf J)

theorem prod_congr {f g : Nat → Rat} (h : ∀ j, f j = g j) (J : Nat) :
    prod f J = prod g J := by
  induction J with
  | zero => rfl
  | succ J ih => simp only [prod, ih, h J]

theorem sum_geom2_eq (q : Rat) (J : Nat) :
    sum (fun j => q / pow2 j) J = 2 * q - 2 * q / pow2 J := by
  induction J with
  | zero =>
      simp only [sum, pow2]
      grind
  | succ J ih =>
      have hp : pow2 (J + 1) = 2 * pow2 J := rfl
      have hpos : pow2 J ≠ 0 := Rat.ne_of_gt (pow2_pos J)
      rw [hp]
      simp only [sum, Rat.div_def]
      grind

theorem sum_geom4_eq (q : Rat) (J : Nat) :
    sum (fun j => q / pow4 j) J = 4 * q / 3 - 4 * q / (3 * pow4 J) := by
  induction J with
  | zero =>
      simp only [sum, pow4]
      grind
  | succ J ih =>
      have hp : pow4 (J + 1) = 4 * pow4 J := rfl
      have hpos : pow4 J ≠ 0 := Rat.ne_of_gt (pow4_pos J)
      rw [hp]
      simp only [sum, Rat.div_def]
      grind

theorem sum_geom2_le {q : Rat} (hq : 0 ≤ q) (J : Nat) :
    sum (fun j => q / pow2 j) J ≤ 2 * q := by
  rw [sum_geom2_eq]
  have hnon : 0 ≤ 2 * q / pow2 J :=
    rat_div_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hq) (pow2_pos J)
  grind

theorem sum_geom4_le {q : Rat} (hq : 0 ≤ q) (J : Nat) :
    sum (fun j => q / pow4 j) J ≤ 4 * q / 3 := by
  rw [sum_geom4_eq]
  have hnon : 0 ≤ 4 * q / (3 * pow4 J) := by
    apply rat_div_nonneg
    · exact Rat.mul_nonneg (by decide : (0 : Rat) ≤ 4) hq
    · exact Rat.mul_pos (by decide : (0 : Rat) < 3) (pow4_pos J)
  grind

/-- `1 - ∑ a_j ≤ ∏ (1 - a_j)` for `a_j ∈ [0,1]`. -/
theorem prod_one_sub_ge_sum (a : Nat → Rat)
    (h0 : ∀ j, 0 ≤ a j) (h1 : ∀ j, a j ≤ 1) (J : Nat) :
    1 - sum a J ≤ prod (fun j => 1 - a j) J := by
  induction J with
  | zero =>
      simp [sum, prod]
      grind
  | succ J ih =>
      have ha0 : 0 ≤ a J := h0 J
      have ha1 : a J ≤ 1 := h1 J
      have hS0 : 0 ≤ sum a J := sum_nonneg h0 J
      have h1ma : 0 ≤ 1 - a J := by grind
      have hstep := Rat.mul_le_mul_of_nonneg_right ih h1ma
      have hExpand : (1 - sum a J) * (1 - a J) =
          1 - (sum a J + a J) + sum a J * a J := by grind
      have hSa : 0 ≤ sum a J * a J := Rat.mul_nonneg hS0 ha0
      have hle : 1 - (sum a J + a J) ≤
          (1 - sum a J) * (1 - a J) := by
        rw [hExpand]
        grind
      simp only [prod, sum]
      exact Rat.le_trans hle hstep

/-- For `a_j ∈ [0,1)` with `∑ a_j < 1`: `∏(1+a_j) ≤ 1/(1-∑a_j)`.
This is an exact rational summability majorant needing no `Real`/`exp`. -/
theorem prod_one_add_le_inv_one_sub_sum (a : Nat → Rat)
    (h0 : ∀ j, 0 ≤ a j) (h1 : ∀ j, a j < 1) (J : Nat)
    (hsum : sum a J < 1) :
    prod (fun j => 1 + a j) J ≤ 1 / (1 - sum a J) := by
  have h1le : ∀ j, a j ≤ 1 := fun j => Rat.le_of_lt (h1 j)
  have hsub := prod_one_sub_ge_sum a h0 h1le J
  have hprodA0 : 0 ≤ prod (fun j => 1 + a j) J :=
    prod_nonneg (fun j => by have := h0 j; grind) J
  have hprodS0 : 0 ≤ prod (fun j => 1 - a j) J :=
    prod_nonneg (fun j => by have := h1 j; grind) J
  have hprodg0 : ∀ j, 0 ≤ (1 + a j) * (1 - a j) := by
    intro j
    have h0j := h0 j
    have h1j := h1 j
    exact Rat.mul_nonneg (by grind) (by grind)
  have hprodg1 : ∀ j, (1 + a j) * (1 - a j) ≤ 1 := by
    intro j
    have hsq : 0 ≤ a j * a j := Rat.mul_nonneg (h0 j) (h0 j)
    have hid : (1 + a j) * (1 - a j) = 1 - a j * a j := by grind
    rw [hid]
    grind
  have hgle1 := prod_le_one hprodg0 hprodg1 J
  have hmul := prod_mul_prod (fun j => 1 + a j) (fun j => 1 - a j) J
  have h1 : prod (fun j => 1 + a j) J * (1 - sum a J) ≤
      prod (fun j => 1 + a j) J * prod (fun j => 1 - a j) J :=
    Rat.mul_le_mul_of_nonneg_left hsub hprodA0
  rw [hmul] at h1
  have hfin : prod (fun j => 1 + a j) J * (1 - sum a J) ≤ 1 :=
    Rat.le_trans h1 hgle1
  have hden : 0 < 1 - sum a J := by grind
  exact (rat_le_div_iff hden).mpr hfin

/-- `a/b < 1` when `0 ≤ a < b` and `b > 0`. -/
theorem rat_div_lt_one {a b : Rat} (_ha : 0 ≤ a) (hb : 0 < b) (hab : a < b) :
    a / b < 1 := by
  rw [Rat.lt_iff_sub_pos]
  have hid : 1 - a / b = (b - a) / b := by
    simp only [Rat.div_def]
    grind
  rw [hid]
  exact rat_div_pos (by grind) hb

/-- `K/(L-K) ≤ 2K/L` when `K ≥ 0`, `L > 0`, `2K ≤ L`. -/
theorem div_sub_le_two_div {K L : Rat} (hK : 0 ≤ K) (hL : 0 < L)
    (h2K : 2 * K ≤ L) :
    K / (L - K) ≤ 2 * K / L := by
  have hLK : 0 < L - K := by grind
  have hid : 2 * K / L - K / (L - K) =
      K * (L - 2 * K) / (L * (L - K)) := by
    simp only [Rat.div_def]
    grind
  rw [Rat.le_iff_sub_nonneg, hid]
  exact rat_div_nonneg (Rat.mul_nonneg hK (by grind)) (Rat.mul_pos hL hLK)

/-- Squaring identity for the dyadic tower: `(n0 * 2^j)^2 = n0^2 * 4^j`. -/
theorem sq_mul_pow2_eq (n0 : Rat) (j : Nat) :
    (n0 * pow2 j) ^ 2 = n0 ^ 2 * pow4 j := by
  rw [rat_pow_two, rat_pow_two, pow4_eq_pow2_mul]
  grind

/-- Pointwise majorant for the report sharp `n^{-2}` factor at tower level `j`. -/
theorem sharp_factor_le_majorant_sq {K1 n0 r : Rat} (hK1 : 0 ≤ K1)
    (hr : 0 ≤ r) (hn0 : 0 < n0) (h2K1 : 2 * K1 ≤ n0 ^ 2) (j : Nat) :
    r * K1 / ((n0 * pow2 j) ^ 2 - K1) ≤
      ((2 * r * K1) / n0 ^ 2) / pow4 j := by
  have hL : 0 < (n0 * pow2 j) ^ 2 := by
    rw [rat_pow_two]
    exact Rat.mul_pos (Rat.mul_pos hn0 (pow2_pos j))
      (Rat.mul_pos hn0 (pow2_pos j))
  have hp4 : 1 ≤ pow4 j := pow4_ge_one j
  have hn0sq0 : 0 ≤ n0 ^ 2 := Rat.le_of_lt (rat_sq_pos hn0)
  have hsqeq := sq_mul_pow2_eq n0 j
  have hLge : n0 ^ 2 ≤ (n0 * pow2 j) ^ 2 := by
    rw [hsqeq]
    have hm := Rat.mul_le_mul_of_nonneg_left hp4 hn0sq0
    rw [Rat.mul_one] at hm
    exact hm
  have h2KL : 2 * K1 ≤ (n0 * pow2 j) ^ 2 := Rat.le_trans h2K1 hLge
  have h1 := div_sub_le_two_div hK1 hL h2KL
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hr
  have hid1 : r * (K1 / ((n0 * pow2 j) ^ 2 - K1)) =
      r * K1 / ((n0 * pow2 j) ^ 2 - K1) := by
    simp only [Rat.div_def]
    grind
  have hid2 : r * (2 * K1 / (n0 * pow2 j) ^ 2) =
      ((2 * r * K1) / n0 ^ 2) / pow4 j := by
    rw [hsqeq]
    simp only [Rat.div_def]
    grind
  rwa [hid1, hid2] at h2

/-- **Exact rational dyadic tower bound for the report sharp `n^{-2}` closure.**
If `CB j ≥ 0` and `CB j ≤ sharpCB K0 K1 (n0 2^j) (n0 2^j)^2 r` for all `j`,
with `2K1 ≤ n0²`, `2K0 < n0`, `8 r K1 < 3 n0²`, then for every `J`
`∏_{j<J} CB j ≤ 1 / ((1 - 2K0/n0) * (1 - 8rK1/(3n0²)))`.
No `Real`/`exp` is used. -/
theorem tower_product_sharp_sq {K0 K1 n0 r : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) (hn0 : 0 < n0)
    (h2K1 : 2 * K1 ≤ n0 ^ 2) (hK0sum : 2 * K0 < n0)
    (hK1sum : 8 * r * K1 < 3 * n0 ^ 2)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB K0 K1 (n0 * pow2 j) ((n0 * pow2 j) ^ 2) r)
    (J : Nat) :
    prod CB J ≤
      1 / ((1 - 2 * K0 / n0) * (1 - (8 * r * K1) / (3 * n0 ^ 2))) := by
  let x : Nat → Rat := fun j => (K0 / n0) / pow2 j
  let y : Nat → Rat := fun j => ((2 * r * K1) / n0 ^ 2) / pow4 j
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  have hx0 : ∀ j, 0 ≤ x j := by
    intro j
    dsimp only [x]
    exact rat_div_nonneg (rat_div_nonneg hK0 hn0) (pow2_pos j)
  have hy0 : ∀ j, 0 ≤ y j := by
    intro j
    dsimp only [y]
    exact rat_div_nonneg
      (rat_div_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1)
        (rat_sq_pos hn0)) (pow4_pos j)
  have hK0lt : K0 < n0 := by grind
  have hx1 : ∀ j, x j < 1 := by
    intro j
    dsimp only [x]
    apply rat_div_lt_one (rat_div_nonneg hK0 hn0)
    · exact pow2_pos j
    · have h2 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
      have hm := Rat.mul_le_mul_of_nonneg_left h2 (Rat.le_of_lt hn0)
      have hm' : n0 ≤ n0 * pow2 j := by simpa using hm
      have hK0n : K0 / n0 < 1 := rat_div_lt_one hK0 hn0 hK0lt
      have h2 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
      grind
  have hK1prod0 : 0 ≤ r * K1 := Rat.mul_nonneg hr hK1
  have h2rK1lt : 2 * r * K1 < n0 ^ 2 := by
    have h8 : (8 * r * K1) / 3 < n0 ^ 2 := by
      rw [Rat.lt_iff_sub_pos]
      have hid : n0 ^ 2 - (8 * r * K1) / 3 =
          (3 * n0 ^ 2 - 8 * r * K1) / 3 := by
        simp only [Rat.div_def]
        grind
      rw [hid]
      exact rat_div_pos (by grind) (by decide : (0 : Rat) < 3)
    have hle : 2 * r * K1 ≤ (8 * r * K1) / 3 := by
      rw [Rat.le_iff_sub_nonneg]
      have hid : (8 * r * K1) / 3 - 2 * r * K1 = (2 * r * K1) / 3 := by
        simp only [Rat.div_def]
        grind
      rw [hid]
      exact rat_div_nonneg (by grind : 0 ≤ 2 * r * K1) (by decide : (0 : Rat) < 3)
    grind
  have hy1 : ∀ j, y j < 1 := by
    intro j
    dsimp only [y]
    have hq0 : 0 ≤ (2 * r * K1) / n0 ^ 2 :=
      rat_div_nonneg (by grind : 0 ≤ 2 * r * K1) (rat_sq_pos hn0)
    apply rat_div_lt_one hq0 (pow4_pos j)
    have hp4 : (1 : Rat) ≤ pow4 j := pow4_ge_one j
    have hm := Rat.mul_le_mul_of_nonneg_left hp4
      (Rat.le_of_lt (rat_sq_pos hn0))
    have hm' : n0 ^ 2 ≤ n0 ^ 2 * pow4 j := by
      have := hm; rw [Rat.mul_one] at this; exact this
    have hqlt : (2 * r * K1) / n0 ^ 2 < 1 :=
      rat_div_lt_one (by grind : 0 ≤ 2 * r * K1) (rat_sq_pos hn0) h2rK1lt
    have hp4 : (1 : Rat) ≤ pow4 j := pow4_ge_one j
    grind
  have hsumx_le : sum x J ≤ 2 * (K0 / n0) := sum_geom2_le (rat_div_nonneg hK0 hn0) J
  have hsumy_le : sum y J ≤ 4 * ((2 * r * K1) / n0 ^ 2) / 3 :=
    sum_geom4_le (rat_div_nonneg (by grind : 0 ≤ 2 * r * K1) (rat_sq_pos hn0)) J
  have hboundx_lt : 2 * (K0 / n0) < 1 := by
    have hid : 2 * (K0 / n0) = (2 * K0) / n0 := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_lt_one (by grind : 0 ≤ 2 * K0) hn0 hK0sum
  have hboundy_lt : 4 * ((2 * r * K1) / n0 ^ 2) / 3 < 1 := by
    have hid : 4 * ((2 * r * K1) / n0 ^ 2) / 3 =
        (8 * r * K1) / (3 * n0 ^ 2) := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    apply rat_div_lt_one (by grind : 0 ≤ 8 * r * K1)
      (Rat.mul_pos (by decide : (0 : Rat) < 3) (rat_sq_pos hn0))
    -- 8rK1 < 3 n0^2 is hK1sum
    exact hK1sum
  have hsumx_lt : sum x J < 1 := by grind
  have hsumy_lt : sum y J < 1 := by grind
  -- pointwise majorant
  have hstep : ∀ j, CB j ≤ (1 + x j) * (1 + y j) := by
    intro j
    have h1 := hCB j
    have hfac2 : r * K1 / ((n0 * pow2 j) ^ 2 - K1) ≤ y j :=
      sharp_factor_le_majorant_sq hK1 hr hn0 h2K1 j
    have hxeq : K0 / (n0 * pow2 j) = x j := by
      dsimp only [x]
      simp only [Rat.div_def]
      grind
    have hsharp_eq : sharpCB K0 K1 (n0 * pow2 j) ((n0 * pow2 j) ^ 2) r =
        (1 + x j) * (1 + r * K1 / ((n0 * pow2 j) ^ 2 - K1)) := by
      unfold sharpCB
      rw [hxeq]
    rw [hsharp_eq] at h1
    have hnon1 : 0 ≤ 1 + x j := by have := hx0 j; grind
    have h2 := Rat.mul_le_mul_of_nonneg_left hfac2 hnon1
    have heq : (1 + x j) * (1 + r * K1 / ((n0 * pow2 j) ^ 2 - K1)) ≤
        (1 + x j) * (1 + y j) := by
      -- add 1 monotonic
      have : 1 + r * K1 / ((n0 * pow2 j) ^ 2 - K1) ≤ 1 + y j := by grind
      exact Rat.mul_le_mul_of_nonneg_left this hnon1
    exact Rat.le_trans h1 heq
  have hprod_step : prod CB J ≤ prod (fun j => (1 + x j) * (1 + y j)) J :=
    prod_le_prod hCB0 hstep J
  have hmul := prod_mul_prod (fun j => 1 + x j) (fun j => 1 + y j) J
  have hprodxy : prod (fun j => (1 + x j) * (1 + y j)) J =
      prod (fun j => 1 + x j) J * prod (fun j => 1 + y j) J := by
    rw [hmul]
  rw [hprodxy] at hprod_step
  have hAx := prod_one_add_le_inv_one_sub_sum x hx0 hx1 J hsumx_lt
  have hAy := prod_one_add_le_inv_one_sub_sum y hy0 hy1 J hsumy_lt
  have hAx0 : 0 ≤ prod (fun j => 1 + x j) J :=
    prod_nonneg (fun j => by have := hx0 j; grind) J
  have hAy0 : 0 ≤ prod (fun j => 1 + y j) J :=
    prod_nonneg (fun j => by have := hy0 j; grind) J
  have hdenx_pos : 0 < 1 - sum x J := by grind
  have hdeny_pos : 0 < 1 - sum y J := by grind
  have hprod_le : prod (fun j => 1 + x j) J * prod (fun j => 1 + y j) J ≤
      (1 / (1 - sum x J)) * (1 / (1 - sum y J)) :=
    rat_mul_le_mul hAx hAy hAy0
      (Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hdenx_pos))
  have hby_eq : 4 * ((2 * r * K1) / n0 ^ 2) / 3 =
      (8 * r * K1) / (3 * n0 ^ 2) := by
    simp only [Rat.div_def]
    grind
  have hsumy_le_by : sum y J ≤ (8 * r * K1) / (3 * n0 ^ 2) := by
    rw [← hby_eq]
    exact hsumy_le
  have hbx_pos : 0 < 1 - 2 * K0 / n0 := by grind
  have hby_lt : (8 * r * K1) / (3 * n0 ^ 2) < 1 := by
    rw [← hby_eq]
    exact hboundy_lt
  have hby_pos : 0 < 1 - (8 * r * K1) / (3 * n0 ^ 2) := by
    have hby0 : 0 ≤ (8 * r * K1) / (3 * n0 ^ 2) := by
      apply rat_div_nonneg (by grind : 0 ≤ 8 * r * K1)
      exact Rat.mul_pos (by decide : (0 : Rat) < 3) (rat_sq_pos hn0)
    grind
  have hinvx_le : 1 / (1 - sum x J) ≤ 1 / (1 - 2 * K0 / n0) := by
    have hle : 1 - 2 * K0 / n0 ≤ 1 - sum x J := by grind
    exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hbx_pos hle
  have hinvy_le : 1 / (1 - sum y J) ≤
      1 / (1 - (8 * r * K1) / (3 * n0 ^ 2)) := by
    have hle : 1 - (8 * r * K1) / (3 * n0 ^ 2) ≤ 1 - sum y J := by grind
    exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hby_pos hle
  have hyinv0 : 0 ≤ 1 / (1 - sum y J) :=
    Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hdeny_pos)
  have hbinvx0 : 0 ≤ 1 / (1 - 2 * K0 / n0) :=
    Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hbx_pos)
  have hstep2 : (1 / (1 - sum x J)) * (1 / (1 - sum y J)) ≤
      (1 / (1 - 2 * K0 / n0)) * (1 / (1 - sum y J)) :=
    Rat.mul_le_mul_of_nonneg_right hinvx_le hyinv0
  have hstep3 : (1 / (1 - 2 * K0 / n0)) * (1 / (1 - sum y J)) ≤
      (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (8 * r * K1) / (3 * n0 ^ 2))) :=
    Rat.mul_le_mul_of_nonneg_left hinvy_le hbinvx0
  have hfinaleq : (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (8 * r * K1) / (3 * n0 ^ 2))) =
      1 / ((1 - 2 * K0 / n0) * (1 - (8 * r * K1) / (3 * n0 ^ 2))) := by
    have hne1 : 1 - 2 * K0 / n0 ≠ 0 := Rat.ne_of_gt hbx_pos
    have hne2 : 1 - (8 * r * K1) / (3 * n0 ^ 2) ≠ 0 := Rat.ne_of_gt hby_pos
    simp only [Rat.div_def]
    grind
  have hchain : prod (fun j => 1 + x j) J * prod (fun j => 1 + y j) J ≤
      (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (8 * r * K1) / (3 * n0 ^ 2))) :=
    Rat.le_trans hprod_le (Rat.le_trans hstep2 hstep3)
  have hCBle : prod CB J ≤
      (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (8 * r * K1) / (3 * n0 ^ 2))) :=
    Rat.le_trans hprod_step hchain
  rwa [hfinaleq] at hCBle

/-- Pointwise majorant for the report sharp `n^{-1}` factor at tower level `j`. -/
theorem sharp_factor_le_majorant_inv {K1 n0 r : Rat} (hK1 : 0 ≤ K1)
    (hr : 0 ≤ r) (hn0 : 0 < n0) (h2K1 : 2 * K1 ≤ n0) (j : Nat) :
    r * K1 / (n0 * pow2 j - K1) ≤ ((2 * r * K1) / n0) / pow2 j := by
  have hL : 0 < n0 * pow2 j := Rat.mul_pos hn0 (pow2_pos j)
  have hp2 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
  have hm := Rat.mul_le_mul_of_nonneg_left hp2 (Rat.le_of_lt hn0)
  have hLge : n0 ≤ n0 * pow2 j := by simpa using hm
  have h2KL : 2 * K1 ≤ n0 * pow2 j := Rat.le_trans h2K1 hLge
  have h1 := div_sub_le_two_div hK1 hL h2KL
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hr
  have hid1 : r * (K1 / (n0 * pow2 j - K1)) =
      r * K1 / (n0 * pow2 j - K1) := by
    simp only [Rat.div_def]
    grind
  have hid2 : r * (2 * K1 / (n0 * pow2 j)) =
      ((2 * r * K1) / n0) / pow2 j := by
    simp only [Rat.div_def]
    grind
  rwa [hid1, hid2] at h2

/-- **Exact rational dyadic tower bound for the report sharp `n^{-1}` closure.**
If `CB j ≥ 0` and `CB j ≤ sharpCB K0 K1 (n0 2^j) (n0 2^j) r` for all `j`,
with `2K1 ≤ n0`, `2K0 < n0`, `4 r K1 < n0`, then for every `J`
`∏_{j<J} CB j ≤ 1 / ((1 - 2K0/n0) * (1 - 4rK1/n0))`. -/
theorem tower_product_sharp_inv {K0 K1 n0 r : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) (hn0 : 0 < n0)
    (h2K1 : 2 * K1 ≤ n0) (hK0sum : 2 * K0 < n0)
    (hK1sum : 4 * r * K1 < n0)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB K0 K1 (n0 * pow2 j) (n0 * pow2 j) r)
    (J : Nat) :
    prod CB J ≤
      1 / ((1 - 2 * K0 / n0) * (1 - (4 * r * K1) / n0)) := by
  let x : Nat → Rat := fun j => (K0 / n0) / pow2 j
  let z : Nat → Rat := fun j => ((2 * r * K1) / n0) / pow2 j
  have hx0 : ∀ j, 0 ≤ x j := by
    intro j
    dsimp only [x]
    exact rat_div_nonneg (rat_div_nonneg hK0 hn0) (pow2_pos j)
  have hz0 : ∀ j, 0 ≤ z j := by
    intro j
    dsimp only [z]
    exact rat_div_nonneg
      (rat_div_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1)
        hn0) (pow2_pos j)
  have hK0lt : K0 < n0 := by grind
  have hx1 : ∀ j, x j < 1 := by
    intro j
    dsimp only [x]
    apply rat_div_lt_one (rat_div_nonneg hK0 hn0) (pow2_pos j)
    have hK0n : K0 / n0 < 1 := rat_div_lt_one hK0 hn0 hK0lt
    have h2 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
    grind
  have h2rK1lt : 2 * r * K1 < n0 := by grind
  have hz1 : ∀ j, z j < 1 := by
    intro j
    dsimp only [z]
    have hq0 : 0 ≤ (2 * r * K1) / n0 :=
      rat_div_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1) hn0
    apply rat_div_lt_one hq0 (pow2_pos j)
    have hqlt : (2 * r * K1) / n0 < 1 :=
      rat_div_lt_one (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1)
        hn0 h2rK1lt
    have h2 : (1 : Rat) ≤ pow2 j := pow2_ge_one j
    grind
  have hsumx_le : sum x J ≤ 2 * (K0 / n0) := sum_geom2_le (rat_div_nonneg hK0 hn0) J
  have hsumz_le : sum z J ≤ 2 * ((2 * r * K1) / n0) :=
    sum_geom2_le (rat_div_nonneg
      (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hr) hK1) hn0) J
  have hboundx_lt : 2 * (K0 / n0) < 1 := by
    have hid : 2 * (K0 / n0) = (2 * K0) / n0 := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_lt_one (by grind : 0 ≤ 2 * K0) hn0 hK0sum
  have hboundz_lt : 2 * ((2 * r * K1) / n0) < 1 := by
    have hid : 2 * ((2 * r * K1) / n0) = (4 * r * K1) / n0 := by
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_lt_one
      (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 4) hr) hK1) hn0 hK1sum
  have hsumx_lt : sum x J < 1 := by grind
  have hsumz_lt : sum z J < 1 := by grind
  have hstep : ∀ j, CB j ≤ (1 + x j) * (1 + z j) := by
    intro j
    have h1 := hCB j
    have hfac2 : r * K1 / (n0 * pow2 j - K1) ≤ z j :=
      sharp_factor_le_majorant_inv hK1 hr hn0 h2K1 j
    have hxeq : K0 / (n0 * pow2 j) = x j := by
      dsimp only [x]
      simp only [Rat.div_def]
      grind
    have hsharp_eq : sharpCB K0 K1 (n0 * pow2 j) (n0 * pow2 j) r =
        (1 + x j) * (1 + r * K1 / (n0 * pow2 j - K1)) := by
      unfold sharpCB
      rw [hxeq]
    rw [hsharp_eq] at h1
    have hnon1 : 0 ≤ 1 + x j := by have := hx0 j; grind
    have hfac2' : 1 + r * K1 / (n0 * pow2 j - K1) ≤ 1 + z j := by grind
    exact Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_left hfac2' hnon1)
  have hprod_step : prod CB J ≤ prod (fun j => (1 + x j) * (1 + z j)) J :=
    prod_le_prod hCB0 hstep J
  have hmul := prod_mul_prod (fun j => 1 + x j) (fun j => 1 + z j) J
  have hprodxy : prod (fun j => (1 + x j) * (1 + z j)) J =
      prod (fun j => 1 + x j) J * prod (fun j => 1 + z j) J := by
    rw [hmul]
  rw [hprodxy] at hprod_step
  have hAx := prod_one_add_le_inv_one_sub_sum x hx0 hx1 J hsumx_lt
  have hAz := prod_one_add_le_inv_one_sub_sum z hz0 hz1 J hsumz_lt
  have hAz0 : 0 ≤ prod (fun j => 1 + z j) J :=
    prod_nonneg (fun j => by have := hz0 j; grind) J
  have hdenx_pos : 0 < 1 - sum x J := by grind
  have hdenz_pos : 0 < 1 - sum z J := by grind
  have hprod_le : prod (fun j => 1 + x j) J * prod (fun j => 1 + z j) J ≤
      (1 / (1 - sum x J)) * (1 / (1 - sum z J)) :=
    rat_mul_le_mul hAx hAz hAz0
      (Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hdenx_pos))
  have hbz_eq : 2 * ((2 * r * K1) / n0) = (4 * r * K1) / n0 := by
    simp only [Rat.div_def]
    grind
  have hsumz_le_bz : sum z J ≤ (4 * r * K1) / n0 := by
    rw [← hbz_eq]
    exact hsumz_le
  have hbx_pos : 0 < 1 - 2 * K0 / n0 := by grind
  have hbz_lt : (4 * r * K1) / n0 < 1 := by
    rw [← hbz_eq]
    exact hboundz_lt
  have hbz_pos : 0 < 1 - (4 * r * K1) / n0 := by
    have hbz0 : 0 ≤ (4 * r * K1) / n0 :=
      rat_div_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 4) hr) hK1) hn0
    grind
  have hinvx_le : 1 / (1 - sum x J) ≤ 1 / (1 - 2 * K0 / n0) := by
    have hle : 1 - 2 * K0 / n0 ≤ 1 - sum x J := by grind
    exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hbx_pos hle
  have hinvz_le : 1 / (1 - sum z J) ≤ 1 / (1 - (4 * r * K1) / n0) := by
    have hle : 1 - (4 * r * K1) / n0 ≤ 1 - sum z J := by grind
    exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hbz_pos hle
  have hzinv0 : 0 ≤ 1 / (1 - sum z J) :=
    Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hdenz_pos)
  have hbinvx0 : 0 ≤ 1 / (1 - 2 * K0 / n0) :=
    Rat.le_of_lt (rat_div_pos (by decide : (0 : Rat) < 1) hbx_pos)
  have hstep2 : (1 / (1 - sum x J)) * (1 / (1 - sum z J)) ≤
      (1 / (1 - 2 * K0 / n0)) * (1 / (1 - sum z J)) :=
    Rat.mul_le_mul_of_nonneg_right hinvx_le hzinv0
  have hstep3 : (1 / (1 - 2 * K0 / n0)) * (1 / (1 - sum z J)) ≤
      (1 / (1 - 2 * K0 / n0)) * (1 / (1 - (4 * r * K1) / n0)) :=
    Rat.mul_le_mul_of_nonneg_left hinvz_le hbinvx0
  have hfinaleq : (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (4 * r * K1) / n0)) =
      1 / ((1 - 2 * K0 / n0) * (1 - (4 * r * K1) / n0)) := by
    have hne1 : 1 - 2 * K0 / n0 ≠ 0 := Rat.ne_of_gt hbx_pos
    have hne2 : 1 - (4 * r * K1) / n0 ≠ 0 := Rat.ne_of_gt hbz_pos
    simp only [Rat.div_def]
    grind
  have hchain : prod (fun j => 1 + x j) J * prod (fun j => 1 + z j) J ≤
      (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (4 * r * K1) / n0)) :=
    Rat.le_trans hprod_le (Rat.le_trans hstep2 hstep3)
  have hCBle : prod CB J ≤
      (1 / (1 - 2 * K0 / n0)) *
        (1 / (1 - (4 * r * K1) / n0)) :=
    Rat.le_trans hprod_step hchain
  rwa [hfinaleq] at hCBle

/-- Named report `n^{-2}` corollary in terms of `sharpCB2`. -/
theorem tower_product_sharp_sq_named {K0 K1 n0 r : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) (hn0 : 0 < n0)
    (h2K1 : 2 * K1 ≤ n0 ^ 2) (hK0sum : 2 * K0 < n0)
    (hK1sum : 8 * r * K1 < 3 * n0 ^ 2)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB2 K0 K1 (n0 * pow2 j) r)
    (J : Nat) :
    prod CB J ≤
      1 / ((1 - 2 * K0 / n0) * (1 - (8 * r * K1) / (3 * n0 ^ 2))) :=
  tower_product_sharp_sq hK0 hK1 hr hn0 h2K1 hK0sum hK1sum hCB0 hCB J

/-- Named report `n^{-1}` corollary in terms of `sharpCB1`. -/
theorem tower_product_sharp_inv_named {K0 K1 n0 r : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hr : 0 ≤ r) (hn0 : 0 < n0)
    (h2K1 : 2 * K1 ≤ n0) (hK0sum : 2 * K0 < n0)
    (hK1sum : 4 * r * K1 < n0)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB1 K0 K1 (n0 * pow2 j) r)
    (J : Nat) :
    prod CB J ≤
      1 / ((1 - 2 * K0 / n0) * (1 - (4 * r * K1) / n0)) :=
  tower_product_sharp_inv hK0 hK1 hr hn0 h2K1 hK0sum hK1sum hCB0 hCB J

/-- Calibration: at `(K0,K1,n,r)=(1,1,10,3/2)`, `sharpCB1 = 77/60`. -/
theorem sharpCB1_extremizer :
    sharpCB1 1 1 10 (3 / 2) = 77 / 60 := by
  unfold sharpCB1 sharpCB
  simp only [Rat.div_def]
  grind

/-- Calibration: the report-306/report extremizer passes Gram PSD at the sharp
constant `77/60` with `CA = 3` (`m = 2`, `K0 = K1 = 1`, `n = 10`). -/
theorem extremizer_gram_at_sharp :
    (Block2.mk (9 / 100) (1 / 10) (10 / 9)).gramPSD (99 / 1000) 3 (77 / 60) := by
  obtain ⟨hDeq, hSeq, hαeq, hβ0eq, hκeq, _, _⟩ := extremizer_invariants
  have hD : 0 < (Block2.mk (9 / 100) (1 / 10) (10 / 9)).D := by
    rw [hDeq]; simp only [Rat.div_def]; grind
  have hS : 0 < (Block2.mk (9 / 100) (1 / 10) (10 / 9)).S := by
    rw [hSeq]; simp only [Rat.div_def]; grind
  have hBc : (0 : Rat) ≤ 99 / 1000 := by
    simp only [Rat.div_def]; grind
  have hα : (Block2.mk (9 / 100) (1 / 10) (10 / 9)).alpha ≤ 3 - 2 := by
    rw [hαeq]; grind
  have hβ0 : (Block2.mk (9 / 100) (1 / 10) (10 / 9)).beta0 (99 / 1000) ≤
      1 + 1 / 10 := by
    rw [hβ0eq]; simp only [Rat.div_def]; grind
  have hκ : (Block2.mk (9 / 100) (1 / 10) (10 / 9)).kappa ≤ 1 / 10 := by
    rw [hκeq]; grind
  have h := sharp_gram_closure_inv
    (B := Block2.mk (9 / 100) (1 / 10) (10 / 9)) (Bc := 99 / 1000)
    (CA0 := 3) (m := 2) (K0 := 1) (K1 := 1) (n := 10)
    hD hS hBc (by decide : (0 : Rat) < 2) (by decide : (0 : Rat) ≤ 1)
    (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) < 10)
    (by decide : (1 : Rat) < 10) hα hβ0 hκ
  have heq : sharpCB1 1 1 10 (3 / 2) = 77 / 60 := sharpCB1_extremizer
  rw [heq] at h
  exact h

/-- Calibration: any `CB < 77/60`, e.g. `191/150`, fails for the extremizer. -/
theorem extremizer_below_sharp_fails :
    ¬ (Block2.mk (9 / 100) (1 / 10) (10 / 9)).gramPSD (99 / 1000) 3 (191 / 150) := by
  obtain ⟨hDeq, hSeq, hαeq, hβ0eq, hκeq, hβeq, hδeq⟩ := extremizer_invariants
  have hD : 0 < (Block2.mk (9 / 100) (1 / 10) (10 / 9)).D := by
    rw [hDeq]; simp only [Rat.div_def]; grind
  have hS : 0 < (Block2.mk (9 / 100) (1 / 10) (10 / 9)).S := by
    rw [hSeq]; simp only [Rat.div_def]; grind
  have hBc : (0 : Rat) ≤ 99 / 1000 := by
    simp only [Rat.div_def]; grind
  have hCA : (0 : Rat) < 3 := by decide
  have hCB : (0 : Rat) < 191 / 150 := by
    simp only [Rat.div_def]; grind
  have hgap : 0 < (3 : Rat) - (Block2.mk (9 / 100) (1 / 10) (10 / 9)).alpha := by
    rw [hαeq]; grind
  intro hgram
  have hfront := (gramPSD_iff_frontier (B := Block2.mk (9 / 100) (1 / 10) (10 / 9))
    (Bc := 99 / 1000) (CA := 3) (CB := 191 / 150)
    hD hS hBc hCA hCB hgap).mp hgram
  rw [hβeq, hδeq, hαeq] at hfront
  have hbad : (11 : Rat) / 9 + (11 / 90) / (3 - 1) ≤ 191 / 150 := by
    simpa using hfront
  simp only [Rat.div_def] at hbad
  grind

/-- Exact first-order identity for the report sharp constant:
`n * (sharpCB K0 K1 n L r - 1) = K0 + r K1 (n + K0)/(L - K1)`.
For `L = n` this is report-188 eq. (2.3) with limit `K0 + r K1`; for `L = n^2`
the limit is `K0` (the critical `n^{-2}` cancellation). -/
theorem sharpCB_n_sub_one (K0 K1 n L r : Rat) (hn : n ≠ 0) :
    n * (sharpCB K0 K1 n L r - 1) =
      K0 + r * K1 * (n + K0) / (L - K1) := by
  unfold sharpCB
  simp only [Rat.div_def]
  grind

/-- Under the old report/report hypotheses `n ≥ K0 + 2K1` and `K1 < n`, the report
sharp `n^{-1}` constant is no larger than the public report `Lean` constant
`1 + (K0 + 2K1 + 4 r K1)/n`. -/
theorem sharpCB1_le_old_lean {K0 K1 n r : Rat}
    (hn : 0 < n) (hK1 : 0 ≤ K1) (hr : 0 ≤ r)
    (hK1n : K1 < n) (hKn : K0 + 2 * K1 ≤ n) :
    sharpCB1 K0 K1 n r ≤ 1 + (K0 + 2 * K1 + 4 * r * K1) / n := by
  have hratio_le : (n + K0) / (n - K1) ≤ 2 := by
    have hden : 0 < n - K1 := by grind
    rw [rat_div_le_iff hden]
    grind
  have hrK1 : 0 ≤ r * K1 := Rat.mul_nonneg hr hK1
  have hdiff : (K0 + 2 * K1 + 4 * r * K1) -
      (K0 + r * K1 * (n + K0) / (n - K1)) =
      2 * K1 + K1 * r * (4 - (n + K0) / (n - K1)) := by
    simp only [Rat.div_def]
    grind
  have hsub0 : 0 ≤ 2 * K1 + K1 * r * (4 - (n + K0) / (n - K1)) := by
    have h4 : 0 ≤ r * (4 - (n + K0) / (n - K1)) := by
      have h4' : 0 ≤ 4 - (n + K0) / (n - K1) := by grind
      exact Rat.mul_nonneg hr h4'
    have hterm : 0 ≤ K1 * (r * (4 - (n + K0) / (n - K1))) :=
      Rat.mul_nonneg hK1 h4
    have h2K1 : 0 ≤ 2 * K1 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) hK1
    grind
  have hle_n : n * (sharpCB1 K0 K1 n r - 1) ≤
      K0 + 2 * K1 + 4 * r * K1 := by
    have hid := sharpCB_n_sub_one K0 K1 n n r (Rat.ne_of_gt hn)
    unfold sharpCB1
    rw [hid]
    rw [Rat.le_iff_sub_nonneg]
    rw [Rat.sub_eq_add_neg]
    -- avoid sign rewriting: use hdiff
    have hnon : 0 ≤ (K0 + 2 * K1 + 4 * r * K1) -
        (K0 + r * K1 * (n + K0) / (n - K1)) := by
      rw [hdiff]
      exact hsub0
    grind
  have hden : 0 < n := hn
  have hgoal : sharpCB1 K0 K1 n r - 1 ≤
      (K0 + 2 * K1 + 4 * r * K1) / n := by
    rw [rat_le_div_iff hn]
    grind
  grind

/-- Concrete certified rational tower instance for the `n^{-2}` branch:
`K0=0, K1=1, n0=2, r=1` gives the uniform bound `3` for every finite product. -/
theorem example_tower_bound_sq {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB2 0 1 (2 * pow2 j) 1) (J : Nat) :
    prod CB J ≤ 3 := by
  have h := tower_product_sharp_sq_named (K0 := 0) (K1 := 1) (n0 := 2) (r := 1)
    (by decide : (0 : Rat) ≤ 0) (by decide : (0 : Rat) ≤ 1)
    (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) < 2)
    (by simp only [rat_pow_two]; grind : (2 : Rat) * 1 ≤ 2 ^ 2)
    (by grind : (2 : Rat) * 0 < 2)
    (by simp only [rat_pow_two]; grind : (8 : Rat) * 1 * 1 < 3 * 2 ^ 2) hCB0 hCB J
  have hR : (1 : Rat) /
      ((1 - 2 * 0 / 2) * (1 - (8 * 1 * 1) / (3 * 2 ^ 2))) = 3 := by
    simp only [rat_pow_two, Rat.div_def]
    grind
  rwa [hR] at h

/-- Concrete certified rational tower instance for the `n^{-1}` branch:
`K0=0, K1=1/4, n0=2, r=1` gives the uniform bound `2` for every finite product. -/
theorem example_tower_bound_inv {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ sharpCB1 0 (1 / 4) (2 * pow2 j) 1) (J : Nat) :
    prod CB J ≤ 2 := by
  have hK1nn : (0 : Rat) ≤ 1 / 4 := by
    simp only [Rat.div_def]; grind
  have h := tower_product_sharp_inv_named (K0 := 0) (K1 := 1 / 4) (n0 := 2) (r := 1)
    (by decide : (0 : Rat) ≤ 0) hK1nn
    (by decide : (0 : Rat) ≤ 1) (by decide : (0 : Rat) < 2)
    (by grind : (2 : Rat) * (1 / 4) ≤ 2) (by grind : (2 : Rat) * 0 < 2)
    (by grind : (4 : Rat) * 1 * (1 / 4) < 2) hCB0 hCB J
  have hR : (1 : Rat) /
      ((1 - 2 * 0 / 2) * (1 - (4 * 1 * (1 / 4)) / 2)) = 2 := by
    simp only [Rat.div_def]
    grind
  rwa [hR] at h

end YM.W38_437
