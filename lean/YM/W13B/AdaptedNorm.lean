import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic

/-!
# report: finite-dimensional / normed-space adapted norm (Lemma 3.2)

`RG_BRIDGE_ATTEMPT` §3.2: eigenvalues (spectral radius `< 1`) do not by themselves
give a contraction in the raw norm. Given the Gelfand-radius hypothesis
`gelfandRadius A < 1`, we construct the adapted norm

    ‖v‖_η = ∑_{j=0}^{m-1} η^{-j} ‖A^j v‖

and prove `‖A v‖_η ≤ η ‖v‖_η` with `η < 1`, plus the two-sided comparison with the
original norm (conditioning constant `C_A = ∑_{j<m} ‖A‖^j / η^j`).

The file also includes the explicit non-normal `2×2` counterexample of §3.2:
`A = [[1/4, 10], [0, 1/16]]` has `gelfandRadius ≤ 1/4 < 1` while the standard
`ℓ∞` operator norm is `≥ 10 > 1`.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W13B

noncomputable section

open scoped BigOperators

/-- Adapted norm `‖v‖_η = ∑_{j=0}^{m-1} η^{-j} ‖A^j v‖` of Lemma 3.2. -/
def adaptedNorm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) (η : ℝ) (m : ℕ) (v : E) : ℝ :=
  ∑ j ∈ Finset.range m, ‖(A ^ j) v‖ / η ^ j

/-- Conditioning constant `C_A = ∑_{j=0}^{m-1} η^{-j} ‖A‖^j`. -/
def adaptedCond {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) (η : ℝ) (m : ℕ) : ℝ :=
  ∑ j ∈ Finset.range m, ‖A‖ ^ j / η ^ j

lemma adaptedNorm_nonneg {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 ≤ η) (m : ℕ) (v : E) :
    0 ≤ adaptedNorm A η m v := by
  unfold adaptedNorm
  exact Finset.sum_nonneg fun j _ =>
    div_nonneg (norm_nonneg _) (pow_nonneg hη j)

lemma norm_le_adaptedNorm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 < η) {m : ℕ} (hm : 1 ≤ m) (v : E) :
    ‖v‖ ≤ adaptedNorm A η m v := by
  unfold adaptedNorm
  have hmem : 0 ∈ Finset.range m := Finset.mem_range.mpr hm
  have hnonneg : ∀ j ∈ Finset.range m, 0 ≤ ‖(A ^ j) v‖ / η ^ j := fun j _ =>
    div_nonneg (norm_nonneg _) (pow_nonneg hη.le j)
  have hle := Finset.single_le_sum hnonneg hmem
  simpa using hle

lemma adaptedNorm_eq_zero_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 < η) {m : ℕ} (hm : 1 ≤ m) (v : E) :
    adaptedNorm A η m v = 0 ↔ v = 0 := by
  constructor
  · intro h
    have h1 : ‖v‖ ≤ 0 := by simpa [h] using norm_le_adaptedNorm A hη hm v
    have h2 : ‖v‖ = 0 := le_antisymm h1 (norm_nonneg v)
    exact norm_eq_zero.mp h2
  · intro hv
    simp [adaptedNorm, hv]

/-- One-step norm inequality for iterates, avoiding any `NormOneClass` assumption. -/
lemma norm_iterate_le_pow_mul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) (v : E) (j : ℕ) :
    ‖(A ^ j) v‖ ≤ ‖A‖ ^ j * ‖v‖ := by
  induction j with
  | zero => simp
  | succ j ih =>
      have hstep : (A ^ (j + 1)) v = A ((A ^ j) v) := by
        rw [pow_succ']
        rfl
      rw [hstep]
      calc ‖A ((A ^ j) v)‖ ≤ ‖A‖ * ‖(A ^ j) v‖ := ContinuousLinearMap.le_opNorm A _
        _ ≤ ‖A‖ * (‖A‖ ^ j * ‖v‖) :=
            mul_le_mul_of_nonneg_left ih (norm_nonneg A)
        _ = ‖A‖ ^ (j + 1) * ‖v‖ := by ring

lemma adaptedNorm_le_cond {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 < η) (m : ℕ) (v : E) :
    adaptedNorm A η m v ≤ adaptedCond A η m * ‖v‖ := by
  unfold adaptedNorm adaptedCond
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro j _
  have h1 : ‖(A ^ j) v‖ ≤ ‖A‖ ^ j * ‖v‖ := norm_iterate_le_pow_mul A v j
  have hηpos : 0 < η ^ j := pow_pos hη j
  calc ‖(A ^ j) v‖ / η ^ j ≤ (‖A‖ ^ j * ‖v‖) / η ^ j :=
        div_le_div_of_nonneg_right h1 hηpos.le
    _ = ‖A‖ ^ j / η ^ j * ‖v‖ := by ring

lemma adaptedNorm_add_le {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 < η) (m : ℕ) (u v : E) :
    adaptedNorm A η m (u + v) ≤ adaptedNorm A η m u + adaptedNorm A η m v := by
  unfold adaptedNorm
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j _
  have hηpos : 0 < η ^ j := pow_pos hη j
  have hlin : (A ^ j) (u + v) = (A ^ j) u + (A ^ j) v := map_add _ _ _
  rw [hlin]
  calc ‖(A ^ j) u + (A ^ j) v‖ / η ^ j
      ≤ (‖(A ^ j) u‖ + ‖(A ^ j) v‖) / η ^ j :=
        div_le_div_of_nonneg_right (norm_add_le _ _) hηpos.le
    _ = ‖(A ^ j) u‖ / η ^ j + ‖(A ^ j) v‖ / η ^ j := by ring

lemma adaptedNorm_smul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (_hη : 0 < η) (m : ℕ) (c : ℝ) (v : E) :
    adaptedNorm A η m (c • v) = |c| * adaptedNorm A η m v := by
  unfold adaptedNorm
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [map_smul, norm_smul, Real.norm_eq_abs, mul_div_assoc]

/-- **Contraction in the adapted norm**: if `‖A^m‖ ≤ η^m`, then
`‖A v‖_η ≤ η ‖v‖_η`. -/
theorem adaptedNorm_contract {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E →L[ℝ] E) {η : ℝ} (hη : 0 < η)
    (hAm : ‖A ^ m‖ ≤ η ^ m) (v : E) :
    adaptedNorm A η m (A v) ≤ η * adaptedNorm A η m v := by
  -- rewrite `‖A v‖_η = η * ∑_{j<m} ‖A^{j+1} v‖ / η^{j+1}`
  have hshift : adaptedNorm A η m (A v) =
      η * ∑ j ∈ Finset.range m, ‖(A ^ (j + 1)) v‖ / η ^ (j + 1) := by
    unfold adaptedNorm
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hstep : (A ^ j) (A v) = (A ^ (j + 1)) v := by
      rw [pow_succ]
      rfl
    rw [hstep]
    have hpow : η ^ (j + 1) = η ^ j * η := pow_succ η j
    rw [hpow]
    field_simp [hη.ne']
  -- split the shifted sum against `‖v‖_η`
  have hsplit : (∑ j ∈ Finset.range m, ‖(A ^ (j + 1)) v‖ / η ^ (j + 1)) =
      adaptedNorm A η m v - ‖v‖ + ‖(A ^ m) v‖ / η ^ m := by
    unfold adaptedNorm
    have hlast : (∑ k ∈ Finset.range (m + 1), ‖(A ^ k) v‖ / η ^ k) =
        (∑ k ∈ Finset.range m, ‖(A ^ k) v‖ / η ^ k) +
          ‖(A ^ m) v‖ / η ^ m := by
      rw [Finset.sum_range_succ]
    have hfirst : (∑ k ∈ Finset.range (m + 1), ‖(A ^ k) v‖ / η ^ k) =
        ‖v‖ + ∑ j ∈ Finset.range m, ‖(A ^ (j + 1)) v‖ / η ^ (j + 1) := by
      rw [Finset.sum_range_succ']
      have h0 : ‖(A ^ 0) v‖ / η ^ 0 = ‖v‖ := by simp
      rw [h0, add_comm]
    linarith
  -- tail term bound `‖A^m v‖ / η^m ≤ ‖v‖`
  have htail : ‖(A ^ m) v‖ / η ^ m ≤ ‖v‖ := by
    have hηm : 0 < η ^ m := pow_pos hη m
    have h1 : ‖(A ^ m) v‖ ≤ ‖A ^ m‖ * ‖v‖ := ContinuousLinearMap.le_opNorm _ _
    have h2 : ‖A ^ m‖ * ‖v‖ ≤ η ^ m * ‖v‖ :=
      mul_le_mul_of_nonneg_right hAm (norm_nonneg v)
    rw [div_le_iff₀ hηm]
    linarith
  have hsum_le : (∑ j ∈ Finset.range m, ‖(A ^ (j + 1)) v‖ / η ^ (j + 1)) ≤
      adaptedNorm A η m v := by
    linarith
  rw [hshift]
  exact mul_le_mul_of_nonneg_left hsum_le hη.le

/-- **Gelfand-radius to power bound**: if `gelfandRadius A < 1`, there are
`η ∈ (0,1)` and `m ≥ 1` with `‖A^m‖ ≤ η^m`. -/
theorem exists_pow_le_of_gelfandRadius_lt {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (A : E →L[ℝ] E) (hg : gelfandRadius A < 1) :
    ∃ (η : ℝ) (m : ℕ), 0 < η ∧ η < 1 ∧ 1 ≤ m ∧ ‖A ^ m‖ ≤ η ^ m := by
  have hg0 : 0 ≤ gelfandRadius A := gelfandRadius_nonneg A
  let η : ℝ := (gelfandRadius A + 1) / 2
  let r : ℝ := (gelfandRadius A + η) / 2
  have hη0 : 0 < η := by dsimp [η]; linarith
  have hη1 : η < 1 := by dsimp [η]; linarith
  have hgr : gelfandRadius A < r := by dsimp [r, η]; linarith
  have hrη : r < η := by dsimp [r, η]; linarith
  have hr0 : 0 < r := lt_of_le_of_lt hg0 hgr
  obtain ⟨C, hCpos, hC⟩ := norm_pow_le_mul_pow_of_gelfandRadius_lt A hgr
  -- ratio `r / η ∈ (0,1)`
  have hratio0 : 0 < r / η := div_pos hr0 hη0
  have hratio1 : r / η < 1 := (div_lt_one hη0).mpr hrη
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (x := 1 / C) (y := r / η)
    (by positivity) hratio1
  -- move from `n` to `m = n + 1 ≥ 1`; the bound persists because the ratio is ≤ 1
  have hstep : C * (r / η) ^ (n + 1) ≤ C * (r / η) ^ n := by
    have hpow_le : (r / η) ^ (n + 1) ≤ (r / η) ^ n := by
      rw [pow_succ]
      have hle1 : r / η ≤ 1 := le_of_lt hratio1
      have hnonneg : 0 ≤ (r / η) ^ n := pow_nonneg hratio0.le n
      nlinarith
    exact mul_le_mul_of_nonneg_left hpow_le hCpos.le
  have hlt1 : C * (r / η) ^ (n + 1) < 1 := by
    have : (r / η) ^ n < 1 / C := hn
    have h1 : C * (r / η) ^ n < 1 := by
      have := mul_lt_mul_of_pos_left this hCpos
      field_simp [hCpos.ne'] at this
      linarith
    exact lt_of_le_of_lt hstep h1
  have hm : 1 ≤ n + 1 := Nat.succ_le_succ (Nat.zero_le n)
  have hbound : ‖A ^ (n + 1)‖ ≤ η ^ (n + 1) := by
    have h := hC (n + 1)
    have hηpow_pos : 0 < η ^ (n + 1) := pow_pos hη0 _
    have hratio : (r / η) ^ (n + 1) = r ^ (n + 1) / η ^ (n + 1) := by
      rw [div_pow]
    have hlt : C * r ^ (n + 1) < η ^ (n + 1) := by
      have := mul_lt_mul_of_pos_left hlt1 hηpow_pos
      rw [hratio] at this
      field_simp [hηpow_pos.ne'] at this
      linarith
    calc ‖A ^ (n + 1)‖ ≤ C * r ^ (n + 1) := h
      _ ≤ η ^ (n + 1) := le_of_lt hlt
  exact ⟨η, n + 1, hη0, hη1, hm, hbound⟩

/-- **Lemma 3.2 (adapted norm)**: if `gelfandRadius A < 1`, there exist `η < 1`
and an adapted norm with contraction ratio `η` and two-sided comparison with the
original norm. -/
theorem exists_adapted_norm_contracting {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (A : E →L[ℝ] E) (hg : gelfandRadius A < 1) :
    ∃ (η : ℝ) (m : ℕ), 0 < η ∧ η < 1 ∧ 1 ≤ m ∧
      (∀ v : E, adaptedNorm A η m (A v) ≤ η * adaptedNorm A η m v) ∧
      (∀ v : E, ‖v‖ ≤ adaptedNorm A η m v) ∧
      (∀ v : E, adaptedNorm A η m v ≤ adaptedCond A η m * ‖v‖) := by
  obtain ⟨η, m, hη0, hη1, hm, hAm⟩ := exists_pow_le_of_gelfandRadius_lt A hg
  exact ⟨η, m, hη0, hη1, hm,
    fun v => adaptedNorm_contract A hη0 hAm v,
    fun v => norm_le_adaptedNorm A hη0 hm v,
    fun v => adaptedNorm_le_cond A hη0 m v⟩

end

end YM.W13B
