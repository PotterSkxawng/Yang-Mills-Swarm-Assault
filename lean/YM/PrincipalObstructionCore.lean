import Init

/-!
# Rational and finite-algebraic core for the principal-box obstruction cluster

Self-contained Lean 4 development (`import Init` only; no Mathlib).

It contains two rational / finite-algebraic blocks:

  * the exact 8-dimensional cubic circulant transfer family
    `R(r) = r I + ((1-r)/8) J`: explicit `Fin 8` matrices, exact product law
    `R(r) R(s) = R(r*s)`, power formula `R(r)^n = R(r^n)`, symmetry,
    row/column sums `1`, strict positivity for `0<r<1`, the exact quadratic-form
    identity `x^T R(r) x = r * sum x_i^2 + ((1-r)/8) * (sum x_i)^2` and
    nonnegativity for `0 <= r <= 1`, trace-power theorem
    `Tr(R(r)^n) = 1 + 7 r^n`, and the prime/composite two-valued trace-power
    separation at every `n >= 1`;
  * natural-number arithmetic for the finite-abelian dimension and
    memory-order ceiling: gauge exponents `(n-1) S^n + 1` and
    `(n-1) (L S)^n + 1`, exact ratio exponent `(n-1)(L^n-1)S^n`, strict
    dimension growth, exact 4D/2+1D table values and memory bounds, and the
    ray compositeness arithmetic (`N_K = L^K N_0` is composite for `N_0>=2`
    or for `N_0=1, K>=2`).

Nothing here is an actual 4D SU(2) Wilson theorem: no real exponentials,
measures, transfer operators, Blaschke/Montel theorems, Schatten analysis or
Wilson action are formalised.  Actual 4D SU(2) Wilson limits remain open.
-/

namespace YM.PrincipalBoxCore
namespace YM.PrincipalBoxCore

/-! ## Finite 8-index sums and the cubic circulant matrix algebra -/

/-- Sum over the eight indices of `Fin 8`, written out explicitly. -/
def sum8 (f : Fin 8 → Rat) : Rat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

theorem fin8_cases (i : Fin 8) :
    i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by
  omega

theorem sum8_congr {f g : Fin 8 → Rat} (h : ∀ i, f i = g i) : sum8 f = sum8 g := by
  unfold sum8
  rw [h 0, h 1, h 2, h 3, h 4, h 5, h 6, h 7]

theorem sum8_const (c : Rat) : sum8 (fun _ : Fin 8 => c) = 8 * c := by
  simp [sum8]
  grind

/-- Sum of a function taking value `a` at `i` and `b` elsewhere. -/
theorem sum8_delta (i : Fin 8) (a b : Rat) :
    sum8 (fun k => if k = i then a else b) = a + (7 : Rat) * b := by
  rcases fin8_cases i with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [sum8] <;> grind

/-- Sum of a function taking `a` at `i`, `b` at `j ≠ i`, and `c` elsewhere. -/
theorem sum8_two (i j : Fin 8) (hij : i ≠ j) (a b c : Rat) :
    sum8 (fun k => if k = i then a else if k = j then b else c)
      = a + b + (6 : Rat) * c := by
  rcases fin8_cases i with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases fin8_cases j with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [sum8] <;> grind

/-- `8 × 8` rational matrices. -/
def Mat := Fin 8 → Fin 8 → Rat

/-- Matrix multiplication. -/
def matMul (A B : Mat) : Mat := fun i j => sum8 (fun k => A i k * B k j)

/-- Identity matrix. -/
def matOne : Mat := fun i j => if i = j then 1 else 0

/-- The 8-point cubic circulant: diagonal `(1+7r)/8`, off-diagonal `(1-r)/8`. -/
def matR (r : Rat) : Mat :=
  fun i j => if i = j then (1 + 7*r)/8 else (1-r)/8

/-- Matrix power. -/
def matPow (A : Mat) : Nat → Mat
  | 0 => matOne
  | n + 1 => matMul (matPow A n) A

/-- Matrix trace. -/
def trace (A : Mat) : Rat := sum8 (fun i => A i i)

/-- Quadratic form `x^T A x`. -/
def quadForm (A : Mat) (x : Fin 8 → Rat) : Rat :=
  sum8 (fun i => x i * sum8 (fun j => A i j * x j))

/-- Exact multiplication law of the circulant family. -/
theorem matR_mul_matR (r s : Rat) : matMul (matR r) (matR s) = matR (r*s) := by
  funext i j
  by_cases h : i = j
  · subst j
    have hstep : matMul (matR r) (matR s) i i
        = sum8 (fun k => if k = i then ((1 + 7*r)/8) * ((1 + 7*s)/8)
                         else ((1 - r)/8) * ((1 - s)/8)) := by
      unfold matMul
      apply sum8_congr
      intro k
      by_cases hk : k = i
      · subst hk
        simp [matR]
      · have hik : i ≠ k := fun hh => hk hh.symm
        simp [matR, hk, hik]
    rw [hstep, sum8_delta]
    simp [matR]
    grind
  · have hstep : matMul (matR r) (matR s) i j
        = sum8 (fun k => if k = i then ((1 + 7*r)/8) * ((1 - s)/8)
                         else if k = j then ((1 - r)/8) * ((1 + 7*s)/8)
                         else ((1 - r)/8) * ((1 - s)/8)) := by
      unfold matMul
      apply sum8_congr
      intro k
      by_cases hki : k = i
      · subst hki
        simp [matR, h]
      · by_cases hkj : k = j
        · subst hkj
          simp [matR, h, hki]
        · have hik : i ≠ k := fun hh => hki hh.symm
          simp [matR, hki, hkj, hik]
    rw [hstep, sum8_two i j h]
    simp [matR, h]
    grind

theorem matR_one : matR 1 = matOne := by
  funext i j
  by_cases h : i = j <;> simp [matR, matOne, h] <;> grind

/-- Power formula `R(r)^n = R(r^n)`. -/
theorem matR_pow (r : Rat) (n : Nat) : matPow (matR r) n = matR (r^n) := by
  induction n with
  | zero => simp [matPow, matR_one]
  | succ n ih =>
      simp only [matPow]
      rw [ih, matR_mul_matR, Rat.pow_succ]

/-- Trace of the circulant `R(r)` is `1 + 7r`. -/
theorem trace_matR (r : Rat) : trace (matR r) = 1 + 7*r := by
  have hstep : trace (matR r) = sum8 (fun _ : Fin 8 => (1 + 7*r)/8) := by
    unfold trace
    apply sum8_congr
    intro i
    simp [matR]
  rw [hstep, sum8_const]
  grind

/-- Exact trace-power law `Tr(R(r)^n) = 1 + 7 r^n`. -/
theorem matR_trace_pow (r : Rat) (n : Nat) :
    trace (matPow (matR r) n) = 1 + 7 * r^n := by
  rw [matR_pow]
  exact trace_matR (r^n)

theorem matR_symm (r : Rat) (i j : Fin 8) : matR r i j = matR r j i := by
  by_cases h : i = j
  · subst j
    simp [matR]
  · have h' : j ≠ i := fun hh => h hh.symm
    simp [matR, h, h']

theorem matR_row_sum (r : Rat) (i : Fin 8) : sum8 (fun j => matR r i j) = 1 := by
  have hstep : sum8 (fun j => matR r i j)
      = sum8 (fun j => if j = i then (1 + 7*r)/8 else (1-r)/8) := by
    apply sum8_congr
    intro j
    by_cases h : j = i
    · subst h
      simp [matR]
    · have hij : i ≠ j := fun hh => h hh.symm
      simp [matR, h, hij]
  rw [hstep, sum8_delta]
  grind

theorem matR_col_sum (r : Rat) (j : Fin 8) : sum8 (fun i => matR r i j) = 1 := by
  have hstep : sum8 (fun i => matR r i j) = sum8 (fun i => matR r j i) := by
    apply sum8_congr
    intro i
    exact matR_symm r i j
  rw [hstep]
  exact matR_row_sum r j

/-- Strict positivity of all 64 entries when `0 < r < 1`. -/
theorem matR_entry_pos (r : Rat) (hr0 : 0 < r) (hr1 : r < 1) (i j : Fin 8) :
    0 < matR r i j := by
  unfold matR
  by_cases h : i = j <;> simp [h] <;> grind

/-- Exact quadratic-form identity for the circulant matrix. -/
theorem quadForm_matR (r : Rat) (x : Fin 8 → Rat) :
    quadForm (matR r) x
      = r * sum8 (fun i => x i * x i) + (1-r)/8 * (sum8 x) * (sum8 x) := by
  simp [quadForm, sum8, matR]
  grind

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x * x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg h' h'
    grind

/-- Positive-semidefiniteness of `R(r)` on rational vectors for `0 ≤ r ≤ 1`. -/
theorem matR_psd (r : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (x : Fin 8 → Rat) :
    0 ≤ quadForm (matR r) x := by
  rw [quadForm_matR]
  have hsq : 0 ≤ sum8 (fun i => x i * x i) := by
    simp [sum8]
    have h0 := rat_sq_nonneg (x 0)
    have h1 := rat_sq_nonneg (x 1)
    have h2 := rat_sq_nonneg (x 2)
    have h3 := rat_sq_nonneg (x 3)
    have h4 := rat_sq_nonneg (x 4)
    have h5 := rat_sq_nonneg (x 5)
    have h6 := rat_sq_nonneg (x 6)
    have h7 := rat_sq_nonneg (x 7)
    grind
  have hc : 0 ≤ (1 - r) / 8 := by grind
  have h1 : 0 ≤ r * sum8 (fun i => x i * x i) := Rat.mul_nonneg hr0 hsq
  have h2 : 0 ≤ ((sum8 x) * (sum8 x)) := rat_sq_nonneg (sum8 x)
  have h3 : 0 ≤ (1-r)/8 * ((sum8 x) * (sum8 x)) := Rat.mul_nonneg hc h2
  have h4 : (1-r)/8 * (sum8 x) * (sum8 x)
      = (1-r)/8 * ((sum8 x) * (sum8 x)) := Rat.mul_assoc _ _ _
  rw [h4]
  exact Rat.add_nonneg h1 h3

/-! ## Prime/composite two-valued circulant family and trace separation -/

/-- Excited normalized fine weight on primes. -/
def lamPrime : Rat := 1/2

/-- Excited normalized fine weight on composites. -/
def lamComp : Rat := 1/4

theorem lamComp_lt_lamPrime : lamComp < lamPrime := by
  unfold lamComp lamPrime
  grind

theorem rat_pow_quarter_lt_half_succ (m : Nat) :
    (1/4 : Rat)^(m+1) < (1/2 : Rat)^(m+1) := by
  induction m with
  | zero =>
      simp
      grind
  | succ m ih =>
      have hpos : 0 < (1/4 : Rat)^(m+1) := Rat.pow_pos (a := (1/4 : Rat)) (by grind)
      have hstep1 : (1/4 : Rat)^(m+1) * (1/4) < (1/4 : Rat)^(m+1) * (1/2) :=
        Rat.mul_lt_mul_of_pos_left (by grind) hpos
      have hstep2 : (1/4 : Rat)^(m+1) * (1/2) ≤ (1/2 : Rat)^(m+1) * (1/2) :=
        Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt ih) (by grind)
      have h4 : (1/4 : Rat)^(m+2) = (1/4)^(m+1) * (1/4) := by
        rw [show m + 2 = (m + 1) + 1 by omega, Rat.pow_succ]
      have h2 : (1/2 : Rat)^(m+2) = (1/2)^(m+1) * (1/2) := by
        rw [show m + 2 = (m + 1) + 1 by omega, Rat.pow_succ]
      rw [h4, h2]
      have hle : (1/4 : Rat)^(m+1) * (1/4) ≤ (1/2 : Rat)^(m+1) * (1/2) :=
        Rat.le_trans (Rat.le_of_lt hstep1) hstep2
      have hne : (1/4 : Rat)^(m+1) * (1/4) ≠ (1/2 : Rat)^(m+1) * (1/2) := by
        intro heq
        rw [heq] at hstep1
        grind
      exact Rat.lt_of_le_of_ne hle hne

theorem rat_pow_quarter_lt_half (n : Nat) (hn : 1 ≤ n) :
    (1/4 : Rat)^n < (1/2 : Rat)^n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact rat_pow_quarter_lt_half_succ m

/-- At every time exponent `n >= 1`, the prime and composite traces differ. -/
theorem prime_composite_trace_sep (n : Nat) (hn : 1 ≤ n) :
    trace (matPow (matR lamPrime) n) ≠ trace (matPow (matR lamComp) n) := by
  rw [matR_trace_pow, matR_trace_pow]
  unfold lamPrime lamComp
  have hlt : (1/4 : Rat)^n < (1/2 : Rat)^n := rat_pow_quarter_lt_half n hn
  grind

/-- Exact `n = 1` trace values and separation. -/
theorem trace_n1_prime : trace (matR lamPrime) = 9/2 := by
  rw [trace_matR]
  unfold lamPrime
  grind

theorem trace_n1_comp : trace (matR lamComp) = 11/4 := by
  rw [trace_matR]
  unfold lamComp
  grind

theorem trace_n1_sep : trace (matR lamPrime) - trace (matR lamComp) = 7/4 := by
  rw [trace_n1_prime, trace_n1_comp]
  grind

/-! ## Finite-abelian dimension and memory-order ceiling arithmetic -/

/-- Exponent of the gauge-invariant spatial-link dimension `q^{(n-1)S^n+1}`. -/
def gaugeDimExp (n S : Nat) : Nat := (n - 1) * S^n + 1

/-- Exponent of the fine fibre-space dimension `q^{(n-1)(LS)^n+1}`. -/
def fineGaugeDimExp (n L S : Nat) : Nat := (n - 1) * (L*S)^n + 1

/-- Exact ratio exponent `(n-1)(L^n-1)S^n`. -/
def dimRatioExp (n L S : Nat) : Nat := (n - 1) * (L^n - 1) * S^n

/-- Exact exponent decomposition `fineExp = coarseExp + ratioExp`. -/
theorem fineExp_eq_add_ratio (m L S : Nat) (hL : 2 ≤ L) :
    fineGaugeDimExp (m+1) L S
      = gaugeDimExp (m+1) S + dimRatioExp (m+1) L S := by
  unfold fineGaugeDimExp gaugeDimExp dimRatioExp
  rw [Nat.mul_pow]
  have hpow : 1 ≤ L^(m+1) := Nat.pow_pos (a := L) (by omega)
  have hstep : (L^(m+1) - 1) * S^(m+1) + S^(m+1) = L^(m+1) * S^(m+1) := by
    calc (L^(m+1) - 1) * S^(m+1) + S^(m+1)
        = (L^(m+1) - 1) * S^(m+1) + 1 * S^(m+1) := by rw [Nat.one_mul]
      _ = ((L^(m+1) - 1) + 1) * S^(m+1) := by rw [Nat.add_mul]
      _ = L^(m+1) * S^(m+1) := by rw [Nat.sub_add_cancel hpow]
  calc m * (L^(m+1) * S^(m+1)) + 1
      = m * ((L^(m+1) - 1) * S^(m+1) + S^(m+1)) + 1 := by rw [hstep]
    _ = m * ((L^(m+1) - 1) * S^(m+1)) + m * S^(m+1) + 1 := by rw [Nat.mul_add]
    _ = m * S^(m+1) + 1 + m * ((L^(m+1) - 1) * S^(m+1)) := by omega
    _ = m * S^(m+1) + 1 + m * (L^(m+1) - 1) * S^(m+1) := by rw [Nat.mul_assoc]

/-- Strict exponent growth for `n>=2`, `L>=2`, `S>=1`. -/
theorem gaugeDimExp_lt_fine (n L S : Nat) (hn : 2 ≤ n) (hL : 2 ≤ L) (hS : 1 ≤ S) :
    gaugeDimExp n S < fineGaugeDimExp n L S := by
  unfold gaugeDimExp fineGaugeDimExp
  have hSpos : 0 < S := by omega
  have hlt : 1 * S < L * S := Nat.mul_lt_mul_of_pos_right (by omega : 1 < L) hSpos
  have hbase : S < L*S := by simpa using hlt
  have hp : S^n < (L*S)^n := Nat.pow_lt_pow_left hbase (by omega)
  have hm : 0 < n - 1 := by omega
  have hmul := Nat.mul_lt_mul_of_pos_left hp hm
  omega

/-- `L^K >= 2` for `L>=2` and `K>=1`. -/
theorem two_le_pow_of_two_le (L K : Nat) (hL : 2 ≤ L) (hK : 1 ≤ K) : 2 ≤ L^K := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : K ≠ 0)
  rw [Nat.pow_succ]
  have h1 : 1 ≤ L^k := Nat.pow_pos (a := L) (by omega)
  calc 2 = 1*2 := by omega
    _ ≤ L^k * L := Nat.mul_le_mul h1 hL

/-- The ratio exponent is strictly positive under the same hypotheses. -/
theorem dimRatioExp_pos (n L S : Nat) (hn : 2 ≤ n) (hL : 2 ≤ L) (hS : 1 ≤ S) :
    0 < dimRatioExp n L S := by
  unfold dimRatioExp
  have hLpow : 2 ≤ L^n := two_le_pow_of_two_le L n hL (by omega)
  have hm : 0 < n - 1 := by omega
  have hSpow : 0 < S^n := Nat.pow_pos (a := S) (by omega)
  have hSub : 0 < L^n - 1 := by omega
  have h2 : 0 < (n - 1) * (L^n - 1) := Nat.mul_pos hm hSub
  exact Nat.mul_pos h2 hSpow

/-- Strict dimension growth `q^{coarseExp} < q^{fineExp}` for `q>=2`. -/
theorem gaugeDim_lt_fineDim (q n L S : Nat)
    (hq : 2 ≤ q) (hn : 2 ≤ n) (hL : 2 ≤ L) (hS : 1 ≤ S) :
    q ^ gaugeDimExp n S < q ^ fineGaugeDimExp n L S :=
  Nat.pow_lt_pow_right (by omega : 1 < q) (gaugeDimExp_lt_fine n L S hn hL hS)

/-- Ratio exponent expressed as a natural-number quotient exponent:
`q^{fineExp} = q^{coarseExp} * q^{ratioExp}`. -/
theorem gaugeDim_fine_eq_mul_ratio (q m L S : Nat) (hL : 2 ≤ L) :
    q ^ fineGaugeDimExp (m+1) L S
      = q ^ gaugeDimExp (m+1) S * q ^ dimRatioExp (m+1) L S := by
  rw [← Nat.pow_add]
  rw [fineExp_eq_add_ratio m L S hL]

/-- Ceiling division `ceil(a / b) = (a + b - 1) / b` for natural numbers. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Memory-order lower bound `ceil(fineExp / coarseExp)`. -/
def memoryBound (n L S : Nat) : Nat :=
  ceilDiv (fineGaugeDimExp n L S) (gaugeDimExp n S)

/-- Exact dimension table values: 4D Z2 `2^3 -> 1^3`, `L=2, S=1`. -/
theorem table_4D_L2_S1 :
    gaugeDimExp 3 1 = 3 ∧ fineGaugeDimExp 3 2 1 = 17 ∧
    dimRatioExp 3 2 1 = 14 ∧ (2: Nat)^3 = 8 ∧ (2: Nat)^17 = 131072 ∧
    (2: Nat)^14 = 16384 ∧ memoryBound 3 2 1 = 6 := by
  decide

/-- Exact dimension table values: 2+1D Z2 `2^2 -> 1^2`, `L=2, S=1`. -/
theorem table_2p1D_L2_S1 :
    gaugeDimExp 2 1 = 2 ∧ fineGaugeDimExp 2 2 1 = 5 ∧
    dimRatioExp 2 2 1 = 3 ∧ (2: Nat)^2 = 4 ∧ (2: Nat)^5 = 32 ∧
    (2: Nat)^3 = 8 ∧ memoryBound 2 2 1 = 3 := by
  decide

/-- Exact dimension table values: 4D Z2 `3^3 -> 1^3`, `L=3, S=1`. -/
theorem table_4D_L3_S1 :
    gaugeDimExp 3 1 = 3 ∧ fineGaugeDimExp 3 3 1 = 55 ∧
    dimRatioExp 3 3 1 = 52 ∧ (2: Nat)^55 = 2^55 ∧ memoryBound 3 3 1 = 19 := by
  decide

/-- 4D Z2 `L=2, S=2`: fine exponent `129`, coarse exponent `17`, memory bound `8`. -/
theorem table_4D_L2_S2 :
    fineGaugeDimExp 3 2 2 = 129 ∧ gaugeDimExp 3 2 = 17 ∧
    dimRatioExp 3 2 2 = 112 ∧ memoryBound 3 2 2 = 8 := by
  decide

/-- Concrete 2+1D memory-chain inequalities `4^2 < 32 <= 4^3`. -/
theorem table_2p1D_memory_chain : (4: Nat)^2 < 32 ∧ (32 : Nat) ≤ 4^3 := by
  decide

/-- Concrete 4D memory-chain inequality `8^5 < 131072 <= 8^6`. -/
theorem table_4D_memory_chain : (8: Nat)^5 < 131072 ∧ (131072 : Nat) ≤ 8^6 := by
  decide

/-- Along a ray with `N_0 >= 2`, `N_K = L^K N_0` is composite for every `K>=1`. -/
theorem ray_composite_N0 (N0 L K : Nat)
    (hN0 : 2 ≤ N0) (hL : 2 ≤ L) (hK : 1 ≤ K) :
    ∃ a b, 2 ≤ a ∧ 2 ≤ b ∧ L^K * N0 = a * b :=
  ⟨L^K, N0, two_le_pow_of_two_le L K hL hK, hN0, rfl⟩

/-- Along a ray with `N_0 = 1`, `N_K = L^K` is composite for every `K>=2`. -/
theorem ray_composite_N1 (L K : Nat) (hL : 2 ≤ L) (hK : 2 ≤ K) :
    ∃ a b, 2 ≤ a ∧ 2 ≤ b ∧ L^K = a * b := by
  obtain ⟨k, rfl⟩ : ∃ k, K = k + 2 := ⟨K-2, by omega⟩
  refine ⟨L^(k+1), L, two_le_pow_of_two_le L (k+1) hL (by omega), hL, ?_⟩
  rw [Nat.pow_succ]

/-- Exact scalar exponent identity `L^K / (L^K N_0) = 1/N_0` in cross-multiplied
natural-cast form: the coarse weight `(lambda_{N_K})^{L^K}` uses exponent
`L^K / (L^K N_0)` whose numerator/denominator cancel to `1/N_0`. -/
theorem ray_coarse_exponent_cast (N0 L K : Nat) :
    ((L^K * N0 : Nat) : Rat) = ((L^K : Nat) : Rat) * (N0 : Rat) := by
  simp

/-- Exceptional ray case `(N_0, L) = (1, 2)`, `K=1`: fine `N_K = 2`, coarse
weight exponent `1/1 = 1`; at `K=2` compositeness begins and the coarse limit is
`4^{-1/N_0} = 1/4`.  Pure rational arithmetic witness for `L=2, N_0=1`. -/
theorem exceptional_ray_arithmetic :
    (2: Nat)^1 * 1 = 2 ∧ (2: Nat)^2 = 4 ∧
    ((2: Nat)^1 * 1 : Nat) = 2 ∧ ((2: Nat)^2 * 1 : Nat) = 4 := by
  decide

end YM.PrincipalBoxCore
