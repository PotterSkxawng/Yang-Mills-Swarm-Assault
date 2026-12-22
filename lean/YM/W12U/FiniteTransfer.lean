import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
import YM.W4B.TransferPurity

/-!
# report: Finite transfer spectra and the telescoping purity defect

This file formalizes the deterministic finite-spectrum core of the
transfer-purity identity of `research/E_ROUTES.md` §2.1:

* A finite excited transfer spectrum is a finite family of eigenvalues
  `r j ∈ [0,1]`.  The excited trace is `θ(n) = ∑_j r_j^n` and the full
  transfer trace (including the vacuum eigenvalue `1`) is
  `A(n) = 1 + θ(n)`.
* For `0 ≤ r_j ≤ 1` and `n ≥ 1`:
  - `θ(2n) ≤ θ(n)^2` (sum-of-squares inequality) and `θ(2n) ≤ θ(n)`;
  - the one-direction purity defect `b(n) = 2 log A(n) - log A(2n)` satisfies
    `log(1 + θ(n)) ≤ b(n) ≤ 2 log(1 + θ(n)) ≤ 2 θ(n)`.
* Across the four transverse directions with weights `2^{3-i}`,
  `D = ∑_i 2^{3-i} b_i(n)` is nonnegative, strictly positive as soon as one
  excited eigenvalue is positive, and vanishes iff all excited powers vanish.
* The weight-sharpened inversion
  `θ_i(n) ≤ exp(D / 2^{3-i}) - 1`
  and the purity form `Tr A_i(n)^2 / (Tr A_i(n))^2 ≥ exp(-D / 2^{3-i})`.

The scalar and weighted layer of W4B (`YM.W4B.TransferPurity`) is imported
and reused where it applies; the generalized bracket and spectrum-realization
lemmas are proved here because a finite excited spectrum can have `θ > 1`.
No `axiom`, no `sorry`.
-/

namespace YM.W12U

open YM.W4B

noncomputable section

/-! ## Finite spectrum traces -/

/-- Excited trace `θ(n) = ∑_j r_j^n` of a finite transfer spectrum. -/
def excTrace {ι : Type*} [Fintype ι] (r : ι → ℝ) (n : ℕ) : ℝ :=
  ∑ j : ι, (r j) ^ n

/-- Full transfer trace `A(n) = Tr A(n) = 1 + θ(n)`, including the vacuum
eigenvalue `1`. -/
def fullTrace {ι : Type*} [Fintype ι] (r : ι → ℝ) (n : ℕ) : ℝ :=
  1 + excTrace r n

lemma excTrace_nonneg {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) : 0 ≤ excTrace r n := by
  unfold excTrace
  exact Finset.sum_nonneg (fun j _ => pow_nonneg (hr j) n)

/-- Strict positivity of the excited trace when one excited eigenvalue is
positive. -/
lemma excTrace_pos {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) (j0 : ι) (hj0 : 0 < r j0) :
    0 < excTrace r n := by
  unfold excTrace
  exact Finset.sum_pos' (fun j _ => pow_nonneg (hr j) n)
    ⟨j0, Finset.mem_univ _, pow_pos hj0 n⟩

lemma fullTrace_pos {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) : 0 < fullTrace r n := by
  unfold fullTrace
  linarith [excTrace_nonneg r hr n]

lemma one_le_fullTrace {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) : 1 ≤ fullTrace r n := by
  unfold fullTrace
  linarith [excTrace_nonneg r hr n]

/-- Termwise doubling: for `0 ≤ x ≤ 1`, `x^{2n} ≤ x^n`. -/
lemma pow_double_le_pow {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (n : ℕ) :
    x ^ (2 * n) ≤ x ^ n := by
  have h2n : 2 * n = n + n := by omega
  rw [h2n, pow_add]
  have hxn0 : 0 ≤ x ^ n := pow_nonneg hx0 n
  have hxn1 : x ^ n ≤ 1 := pow_le_one₀ hx0 hx1
  calc x ^ n * x ^ n ≤ x ^ n * 1 := mul_le_mul_of_nonneg_left hxn1 hxn0
    _ = x ^ n := mul_one _

/-- **Doubling inequality** `θ(2n) ≤ θ(n)^2`: the even trace is bounded by
the square of the excited trace (no upper bound on `r_j` needed, only
nonnegativity). -/
lemma excTrace_double_le_sq {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) :
    excTrace r (2 * n) ≤ (excTrace r n) ^ 2 := by
  unfold excTrace
  have hsq : ∑ j : ι, ((r j) ^ n) ^ 2 ≤ (∑ j : ι, (r j) ^ n) ^ 2 :=
    Finset.sum_sq_le_sq_sum_of_nonneg (fun j _ => pow_nonneg (hr j) n)
  have hrew : ∑ j : ι, (r j) ^ (2 * n) = ∑ j : ι, ((r j) ^ n) ^ 2 := by
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_comm 2 n, pow_mul]
  rw [hrew]
  exact hsq

/-- Monotonicity under doubling: for `0 ≤ r_j ≤ 1`, `θ(2n) ≤ θ(n)`. -/
lemma excTrace_double_le_self {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr0 : ∀ j, 0 ≤ r j) (hr1 : ∀ j, r j ≤ 1) (n : ℕ) :
    excTrace r (2 * n) ≤ excTrace r n := by
  unfold excTrace
  apply Finset.sum_le_sum
  intro j _
  exact pow_double_le_pow (hr0 j) (hr1 j) n

/-- Full-trace doubling inequality `A(2n) ≤ A(n)^2`. -/
lemma fullTrace_double_le_sq {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) :
    fullTrace r (2 * n) ≤ (fullTrace r n) ^ 2 := by
  unfold fullTrace
  have hθ := excTrace_double_le_sq r hr n
  have hθ0 := excTrace_nonneg r hr n
  nlinarith [hθ, hθ0]

/-- Strict version: a positive excited trace gives `A(2n) < A(n)^2`. -/
lemma fullTrace_double_lt_sq_of_pos {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) (hpos : 0 < excTrace r n) :
    fullTrace r (2 * n) < (fullTrace r n) ^ 2 := by
  unfold fullTrace
  have hθ := excTrace_double_le_sq r hr n
  nlinarith [hθ, hpos]

/-! ## Four-direction defect -/

/-- The four transverse directions of `research/E_ROUTES.md` §2.1: the defect
`D(n) = ∑_{i=0}^3 2^{3-i} (2 log A_i(n) - log A_i(2n))`. -/
def spectrumDefect {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ) (n : ℕ) : ℝ :=
  ∑ i : Fin 4, dirWeight i *
    purityDefect (fullTrace (r i) n) (fullTrace (r i) (2 * n))

/-- The spectrum defect is exactly W4B's `weightedTraceDefect` evaluated at
`θ_i = excTrace (r i) n`, `θ₂_i = excTrace (r i) (2n)`. -/
lemma spectrumDefect_eq_weightedTraceDefect {ι : Type*} [Fintype ι]
    (r : Fin 4 → ι → ℝ) (n : ℕ) :
    spectrumDefect r n =
      weightedTraceDefect (fun i => excTrace (r i) n)
        (fun i => excTrace (r i) (2 * n)) := by
  unfold spectrumDefect weightedTraceDefect traceDefect fullTrace
  rfl

/-- **Positivity core**: `D ≥ 0` for every finite nonnegative spectrum. -/
theorem spectrumDefect_nonneg {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ)
    (hr : ∀ i j, 0 ≤ r i j) (n : ℕ) : 0 ≤ spectrumDefect r n := by
  rw [spectrumDefect_eq_weightedTraceDefect]
  exact weightedTraceDefect_nonneg _ _
    (fun i => excTrace_nonneg (r i) (hr i) n)
    (fun i => excTrace_nonneg (r i) (hr i) (2 * n))
    (fun i => excTrace_double_le_sq (r i) (hr i) n)

/-- **Strict positivity**: if any excited eigenvalue is positive then `D > 0`. -/
theorem spectrumDefect_pos {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ)
    (hr : ∀ i j, 0 ≤ r i j) (n : ℕ)
    (i0 : Fin 4) (j0 : ι) (hj0 : 0 < r i0 j0) :
    0 < spectrumDefect r n := by
  have hposθ : 0 < excTrace (r i0) n :=
    excTrace_pos (r i0) (hr i0) n j0 hj0
  have hlt : fullTrace (r i0) (2 * n) < (fullTrace (r i0) n) ^ 2 :=
    fullTrace_double_lt_sq_of_pos (r i0) (hr i0) n hposθ
  have h := weightedPurityDefect_pos
    (fun i => fullTrace (r i) n) (fun i => fullTrace (r i) (2 * n))
    (fun i => one_le_fullTrace (r i) (hr i) n)
    (fun i => one_le_fullTrace (r i) (hr i) (2 * n))
    (fun i => fullTrace_double_le_sq (r i) (hr i) n)
    i0 hlt
  simpa [spectrumDefect, weightedPurityDefect, fullTrace] using h

/-- Scalar zero characterization: a nonnegative trace defect satisfying
`θ₂ ≤ θ²` vanishes iff `θ = 0`. -/
theorem traceDefect_eq_zero_iff {θ θ₂ : ℝ} (hθ0 : 0 ≤ θ) (hθ₂0 : 0 ≤ θ₂)
    (hθ₂ : θ₂ ≤ θ ^ 2) :
    traceDefect θ θ₂ = 0 ↔ θ = 0 := by
  constructor
  · intro h
    have hx : (1 : ℝ) ≤ 1 + θ := by linarith
    have hy : (1 : ℝ) ≤ 1 + θ₂ := by linarith
    have hzero : purityDefect (1 + θ) (1 + θ₂) = 0 := h
    have heq := (purityDefect_eq_zero_iff hx hy).mp hzero
    have hsq : (1 + θ) ^ 2 = 1 + 2 * θ + θ ^ 2 := by ring
    rw [hsq] at heq
    have h2θ : 2 * θ ≤ 0 := by linarith
    linarith
  · intro h
    subst h
    unfold traceDefect purityDefect
    have hθ₂ : θ₂ = 0 := by nlinarith
    subst hθ₂
    norm_num

/-- **Equality case**: `D = 0` iff every excited power `r_i(j)^n` vanishes. -/
theorem spectrumDefect_eq_zero_iff {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ)
    (hr : ∀ i j, 0 ≤ r i j) (n : ℕ) :
    spectrumDefect r n = 0 ↔ ∀ i j, r i j ^ n = 0 := by
  have hterm_nonneg : ∀ i ∈ (Finset.univ : Finset (Fin 4)),
      0 ≤ dirWeight i * traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) := by
    intro i _
    apply mul_nonneg (dirWeight_nonneg i)
    exact traceDefect_nonneg (excTrace_nonneg (r i) (hr i) n)
      (excTrace_nonneg (r i) (hr i) (2 * n))
      (excTrace_double_le_sq (r i) (hr i) n)
  rw [spectrumDefect_eq_weightedTraceDefect]
  unfold weightedTraceDefect
  rw [Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg]
  constructor
  · intro h i j
    have hi := h i (Finset.mem_univ i)
    rcases mul_eq_zero.mp hi with hw | hb
    · exact absurd hw (dirWeight_pos i).ne'
    · have hθzero : excTrace (r i) n = 0 :=
        (traceDefect_eq_zero_iff (excTrace_nonneg (r i) (hr i) n)
          (excTrace_nonneg (r i) (hr i) (2 * n))
          (excTrace_double_le_sq (r i) (hr i) n)).mp hb
      have hsumzero : ∑ k : ι, (r i k) ^ n = 0 := hθzero
      have hpow := (Finset.sum_eq_zero_iff_of_nonneg
        (fun k _ => pow_nonneg (hr i k) n)).mp hsumzero j (Finset.mem_univ j)
      exact hpow
  · intro h i _
    have hθzero : excTrace (r i) n = 0 := by
      unfold excTrace
      apply Finset.sum_eq_zero
      intro j _
      exact h i j
    have hb : traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) = 0 :=
      (traceDefect_eq_zero_iff (excTrace_nonneg (r i) (hr i) n)
        (excTrace_nonneg (r i) (hr i) (2 * n))
        (excTrace_double_le_sq (r i) (hr i) n)).mpr hθzero
    rw [hb, mul_zero]

/-! ## Trace bracketing and weight-sharpened bounds -/

/-- Generalized scalar bracket: for `θ ≥ 0`, `θ₂ ≥ 0`, `θ₂ ≤ θ` and
`θ₂ ≤ θ²`,
`log(1+θ) ≤ 2 log(1+θ) - log(1+θ₂) ≤ 2 log(1+θ) ≤ 2θ`.
(The upper bound `θ ≤ 1` in W4B's `traceDefect_bracket` is replaced by the
monotonicity `θ₂ ≤ θ`, valid for spectra in `[0,1]` with any multiplicity.) -/
theorem traceDefect_bracket_of_le {θ θ₂ : ℝ} (hθ0 : 0 ≤ θ) (hθ₂0 : 0 ≤ θ₂)
    (hθ₂θ : θ₂ ≤ θ) (_hθ₂ : θ₂ ≤ θ ^ 2) :
    Real.log (1 + θ) ≤ traceDefect θ θ₂ ∧
    traceDefect θ θ₂ ≤ 2 * Real.log (1 + θ) ∧
    2 * Real.log (1 + θ) ≤ 2 * θ := by
  have h1θ : 0 < 1 + θ := by linarith
  have h1θ₂ : 0 < 1 + θ₂ := by linarith
  have hlogθ₂_nonneg : 0 ≤ Real.log (1 + θ₂) := Real.log_nonneg (by linarith)
  have hlog_mono : Real.log (1 + θ₂) ≤ Real.log (1 + θ) :=
    Real.log_le_log h1θ₂ (by linarith)
  have hlogθ_le : Real.log (1 + θ) ≤ θ := by
    have h := Real.log_le_sub_one_of_pos h1θ
    linarith
  unfold traceDefect purityDefect
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Weighted bracketing for finite spectra in `[0,1]`:
`∑ w_i log(1+θ_i) ≤ D ≤ 2 ∑ w_i log(1+θ_i) ≤ 2 ∑ w_i θ_i`. -/
theorem spectrumDefect_bounds {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ)
    (hr0 : ∀ i j, 0 ≤ r i j) (hr1 : ∀ i j, r i j ≤ 1) (n : ℕ) :
    (∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n)) ≤
      spectrumDefect r n ∧
    spectrumDefect r n ≤
      2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n) ∧
    2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n) ≤
      2 * ∑ i : Fin 4, dirWeight i * excTrace (r i) n := by
  have hbr : ∀ i : Fin 4,
      Real.log (1 + excTrace (r i) n) ≤
        traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) ∧
      traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) ≤
        2 * Real.log (1 + excTrace (r i) n) ∧
      2 * Real.log (1 + excTrace (r i) n) ≤ 2 * excTrace (r i) n := by
    intro i
    exact traceDefect_bracket_of_le (excTrace_nonneg (r i) (hr0 i) n)
      (excTrace_nonneg (r i) (hr0 i) (2 * n))
      (excTrace_double_le_self (r i) (hr0 i) (hr1 i) n)
      (excTrace_double_le_sq (r i) (hr0 i) n)
  rw [spectrumDefect_eq_weightedTraceDefect]
  unfold weightedTraceDefect
  have hlow : (∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n)) ≤
      ∑ i : Fin 4, dirWeight i * traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) := by
    apply Finset.sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_left (hbr i).1 (dirWeight_nonneg i)
  have hup : (∑ i : Fin 4, dirWeight i * traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n))) ≤
      2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n) := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    calc dirWeight i * traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n))
        ≤ dirWeight i * (2 * Real.log (1 + excTrace (r i) n)) :=
          mul_le_mul_of_nonneg_left (hbr i).2.1 (dirWeight_nonneg i)
      _ = 2 * (dirWeight i * Real.log (1 + excTrace (r i) n)) := by ring
  have hup2 : 2 * ∑ i : Fin 4, dirWeight i * Real.log (1 + excTrace (r i) n) ≤
      2 * ∑ i : Fin 4, dirWeight i * excTrace (r i) n := by
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply Finset.sum_le_sum
    intro i _
    have hlogθ : Real.log (1 + excTrace (r i) n) ≤ excTrace (r i) n := by
      linarith [(hbr i).2.2]
    exact mul_le_mul_of_nonneg_left hlogθ (dirWeight_nonneg i)
  exact ⟨hlow, hup, hup2⟩

/-- Uniform `D ≤ 30 M` bound when all excited traces are at most `M`. -/
theorem spectrumDefect_le_thirty_mul {ι : Type*} [Fintype ι] (r : Fin 4 → ι → ℝ)
    (hr0 : ∀ i j, 0 ≤ r i j) (hr1 : ∀ i j, r i j ≤ 1) (n : ℕ) (M : ℝ)
    (hM : ∀ i, excTrace (r i) n ≤ M) :
    spectrumDefect r n ≤ 30 * M := by
  have hball := spectrumDefect_bounds r hr0 hr1 n
  have hb : spectrumDefect r n ≤ 2 * ∑ i : Fin 4, dirWeight i * excTrace (r i) n := by
    linarith [hball.2.1, hball.2.2]
  have hsumθ : (∑ i : Fin 4, dirWeight i * excTrace (r i) n) ≤ 15 * M := by
    calc ∑ i : Fin 4, dirWeight i * excTrace (r i) n
        ≤ ∑ i : Fin 4, dirWeight i * M := by
          apply Finset.sum_le_sum
          intro i _
          exact mul_le_mul_of_nonneg_left (hM i) (dirWeight_nonneg i)
      _ = (∑ i : Fin 4, dirWeight i) * M := by rw [Finset.sum_mul]
      _ = 15 * M := by rw [sum_dirWeight]
  linarith

/-- Scalar inversion helper: if `w > 0`, `θ ≥ 0`, and
`w log(1+θ) ≤ D`, then `θ ≤ exp(D / w) - 1`. -/
theorem theta_le_exp_of_log_bound {w D θ : ℝ} (hw : 0 < w) (hθ0 : 0 ≤ θ)
    (h : w * Real.log (1 + θ) ≤ D) :
    θ ≤ Real.exp (D / w) - 1 := by
  have hlog : Real.log (1 + θ) ≤ D / w := by
    rw [le_div_iff₀ hw]
    linarith
  have harg : 0 < 1 + θ := by linarith
  have hexp : 1 + θ ≤ Real.exp (D / w) := by
    calc 1 + θ = Real.exp (Real.log (1 + θ)) := (Real.exp_log harg).symm
      _ ≤ Real.exp (D / w) := Real.exp_le_exp.mpr hlog
  linarith

/-- **Weight-sharpened inversion (E_ROUTES (2.3))**:
`θ_i(n) ≤ exp(D / 2^{3-i}) - 1` for every direction. -/
theorem excTrace_le_exp_of_spectrumDefect {ι : Type*} [Fintype ι]
    (r : Fin 4 → ι → ℝ) (hr0 : ∀ i j, 0 ≤ r i j) (hr1 : ∀ i j, r i j ≤ 1)
    (n : ℕ) (i : Fin 4) :
    excTrace (r i) n ≤ Real.exp (spectrumDefect r n / dirWeight i) - 1 := by
  have hb := (spectrumDefect_bounds r hr0 hr1 n).1
  have hlog_nonneg : ∀ j : Fin 4, 0 ≤ dirWeight j * Real.log (1 + excTrace (r j) n) := by
    intro j
    apply mul_nonneg (dirWeight_nonneg j)
    exact Real.log_nonneg (by linarith [excTrace_nonneg (r j) (hr0 j) n])
  have hsingle : dirWeight i * Real.log (1 + excTrace (r i) n) ≤ spectrumDefect r n := by
    have hle : dirWeight i * Real.log (1 + excTrace (r i) n) ≤
        ∑ j : Fin 4, dirWeight j * Real.log (1 + excTrace (r j) n) :=
      Finset.single_le_sum (fun j _ => hlog_nonneg j) (Finset.mem_univ i)
    linarith
  exact theta_le_exp_of_log_bound (dirWeight_pos i) (excTrace_nonneg (r i) (hr0 i) n)
    hsingle

/-! ## Purity form -/

/-- Purity `P(n) = Tr A(n)^2 / (Tr A(n))^2 ∈ (0,1]`. -/
def tracePurity {ι : Type*} [Fintype ι] (r : ι → ℝ) (n : ℕ) : ℝ :=
  fullTrace r (2 * n) / (fullTrace r n) ^ 2

lemma tracePurity_pos {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) : 0 < tracePurity r n := by
  unfold tracePurity
  exact div_pos (fullTrace_pos r hr (2 * n)) (pow_pos (fullTrace_pos r hr n) 2)

lemma tracePurity_le_one {ι : Type*} [Fintype ι] (r : ι → ℝ)
    (hr : ∀ j, 0 ≤ r j) (n : ℕ) : tracePurity r n ≤ 1 := by
  unfold tracePurity
  rw [div_le_one (pow_pos (fullTrace_pos r hr n) 2)]
  exact fullTrace_double_le_sq r hr n

/-- The per-direction defect is minus the log purity:
`2 log A(n) - log A(2n) = -log P(n)`. -/
theorem traceDefect_eq_neg_log_tracePurity {ι : Type*} [Fintype ι]
    (r : ι → ℝ) (hr : ∀ j, 0 ≤ r j) (n : ℕ) :
    traceDefect (excTrace r n) (excTrace r (2 * n)) = -Real.log (tracePurity r n) := by
  unfold traceDefect purityDefect tracePurity fullTrace
  have h1 : 0 < 1 + excTrace r n := by linarith [excTrace_nonneg r hr n]
  have h2 : 0 < 1 + excTrace r (2 * n) := by linarith [excTrace_nonneg r hr (2 * n)]
  rw [Real.log_div h2.ne' (pow_ne_zero 2 h1.ne'), Real.log_pow]
  ring

/-- **Purity lower bound**: each normalized purity satisfies
`P_i(n) ≥ exp(-D / 2^{3-i})`. -/
theorem tracePurity_ge_exp_neg_of_spectrumDefect {ι : Type*} [Fintype ι]
    (r : Fin 4 → ι → ℝ) (hr0 : ∀ i j, 0 ≤ r i j)
    (n : ℕ) (i : Fin 4) :
    Real.exp (-(spectrumDefect r n / dirWeight i)) ≤ tracePurity (r i) n := by
  have hb : traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) ≤
      spectrumDefect r n / dirWeight i := by
    have hnonneg : ∀ j ∈ (Finset.univ : Finset (Fin 4)),
        0 ≤ dirWeight j * traceDefect (excTrace (r j) n) (excTrace (r j) (2 * n)) := by
      intro j _
      apply mul_nonneg (dirWeight_nonneg j)
      exact traceDefect_nonneg (excTrace_nonneg (r j) (hr0 j) n)
        (excTrace_nonneg (r j) (hr0 j) (2 * n))
        (excTrace_double_le_sq (r j) (hr0 j) n)
    have hsingle : dirWeight i * traceDefect (excTrace (r i) n) (excTrace (r i) (2 * n)) ≤
        spectrumDefect r n := by
      rw [spectrumDefect_eq_weightedTraceDefect]
      unfold weightedTraceDefect
      exact Finset.single_le_sum (fun j hj => hnonneg j hj) (Finset.mem_univ i)
    rw [le_div_iff₀ (dirWeight_pos i)]
    linarith
  have hlog : -Real.log (tracePurity (r i) n) ≤ spectrumDefect r n / dirWeight i := by
    rwa [← traceDefect_eq_neg_log_tracePurity (r i) (hr0 i) n]
  have hlog' : -(spectrumDefect r n / dirWeight i) ≤ Real.log (tracePurity (r i) n) := by
    linarith
  have hpos := tracePurity_pos (r i) (hr0 i) n
  calc Real.exp (-(spectrumDefect r n / dirWeight i))
      ≤ Real.exp (Real.log (tracePurity (r i) n)) := Real.exp_le_exp.mpr hlog'
    _ = tracePurity (r i) n := Real.exp_log hpos

end

end YM.W12U
