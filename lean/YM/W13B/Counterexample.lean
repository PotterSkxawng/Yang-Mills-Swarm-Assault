import YM.W13B.AdaptedNorm
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Tactic

/-!
# report: explicit non-normal `2×2` counterexample (`RG_BRIDGE_ATTEMPT` §3.2)

`A = [[1/4, 10], [0, 1/16]]` acting on `Fin 2 → ℝ` with the sup norm:
* `‖A‖ > 1` (indeed `‖A‖ ≥ 10`, from `v = (0,1)` mapping to `(10, 1/16)`);
* `gelfandRadius A ≤ 1/4 < 1` (explicit entry formula for `A^n`), so the spectral
  radius is `< 1` (Gelfand's formula identifies `gelfandRadius` with `spectralRadius`
  over `ℂ` in Mathlib's `GelfandFormula`).

Thus eigenvalue power counting (`1/4`, `1/16`) does not imply contraction in the raw
norm; the adapted norm of `AdaptedNorm.lean` is genuinely needed.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W13B

noncomputable section

/-- The linear map `(v₀, v₁) ↦ (v₀/4 + 10 v₁, v₁/16)`. -/
def counterLin : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) where
  toFun v := fun i => if i = 0 then (1 / 4) * v 0 + 10 * v 1 else (1 / 16) * v 1
  map_add' v w := by
    funext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    funext i
    fin_cases i <;> simp <;> ring

/-- Continuous linear operator `A = [[1/4, 10], [0, 1/16]]` on `Fin 2 → ℝ` (sup norm). -/
def counterOp : (Fin 2 → ℝ) →L[ℝ] (Fin 2 → ℝ) :=
  counterLin.toContinuousLinearMap

lemma counterOp_apply (v : Fin 2 → ℝ) (i : Fin 2) :
    counterOp v i = if i = 0 then (1 / 4) * v 0 + 10 * v 1 else (1 / 16) * v 1 := by
  simp [counterOp, counterLin]

lemma fin2_one_ne_zero : ((1 : Fin 2) ≠ 0) := by decide

/-- Off-diagonal entry of `A^n`: `(160/3) ((1/4)^n - (1/16)^n)`. -/
def offEntry (n : ℕ) : ℝ := (160 / 3) * ((1 / 4) ^ n - (1 / 16) ^ n)

lemma offEntry_zero : offEntry 0 = 0 := by simp [offEntry]

lemma offEntry_succ (n : ℕ) :
    (1 / 4) * offEntry n + 10 * (1 / 16) ^ n = offEntry (n + 1) := by
  unfold offEntry
  rw [pow_succ, pow_succ]
  ring

/-- Explicit formula for the `n`-th power of `counterOp`. -/
lemma counterOp_pow_apply (n : ℕ) (v : Fin 2 → ℝ) (i : Fin 2) :
    (counterOp ^ n) v i =
      if i = 0 then (1 / 4) ^ n * v 0 + offEntry n * v 1
      else (1 / 16) ^ n * v 1 := by
  induction n generalizing v i with
  | zero =>
      by_cases h : i = 0
      · subst h; simp [offEntry]
      · have hi := Fin.eq_one_of_ne_zero i h
        subst hi; simp
  | succ n ih =>
      have hstep : (counterOp ^ (n + 1)) v = counterOp ((counterOp ^ n) v) := by
        rw [pow_succ']
        rfl
      rw [hstep, counterOp_apply]
      by_cases h : i = 0
      · subst h
        simp only [↓reduceIte]
        have h1val : (counterOp ^ n) v 1 = (1 / 16) ^ n * v 1 := by
          rw [ih v 1]
          simp
        rw [ih v 0, h1val]
        simp only [↓reduceIte]
        rw [pow_succ]
        rw [show offEntry (n + 1) = (1 / 4) * offEntry n + 10 * (1 / 16) ^ n from
          (offEntry_succ n).symm]
        ring
      · have hi := Fin.eq_one_of_ne_zero i h
        subst hi
        simp only [fin2_one_ne_zero, ite_false]
        rw [ih v 1]
        simp only [fin2_one_ne_zero, ite_false]
        rw [pow_succ]
        ring

/-- The unit vector `v = (0,1)`. -/
def counterVec : Fin 2 → ℝ := fun i => if i = 0 then 0 else 1

lemma counterVec_norm : ‖counterVec‖ = 1 := by
  apply le_antisymm
  · refine (pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 1)).mpr ?_
    intro i
    fin_cases i <;> simp [counterVec]
  · have h := norm_le_pi_norm counterVec 1
    simpa [counterVec] using h

lemma counterOp_counterVec_zero : counterOp counterVec 0 = 10 := by
  rw [counterOp_apply]
  simp [counterVec]

lemma counterOp_counterVec_one : counterOp counterVec 1 = 1 / 16 := by
  rw [counterOp_apply]
  have hne : ((1 : Fin 2) ≠ 0) := by decide
  simp [counterVec, hne]

lemma counterOp_counterVec_norm : ‖counterOp counterVec‖ = 10 := by
  apply le_antisymm
  · refine (pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 10)).mpr ?_
    intro i
    by_cases h : i = 0
    · subst h; rw [counterOp_counterVec_zero]; norm_num
    · have hi := Fin.eq_one_of_ne_zero i h
      subst hi; rw [counterOp_counterVec_one]; norm_num
  · have h := norm_le_pi_norm (counterOp counterVec) 0
    rw [counterOp_counterVec_zero, Real.norm_eq_abs] at h
    norm_num at h
    linarith

/-- Raw operator norm of `counterOp` exceeds `1`. -/
theorem counterOp_norm_gt_one : 1 < ‖counterOp‖ := by
  have hle := ContinuousLinearMap.le_opNorm counterOp counterVec
  rw [counterVec_norm, counterOp_counterVec_norm] at hle
  linarith

/-- Coordinate bound on `(1/4)^n v₀ + offEntry n v₁`. -/
lemma coord0_abs_le (n : ℕ) (v : Fin 2 → ℝ) :
    |(1 / 4 : ℝ) ^ n * v 0 + offEntry n * v 1| ≤
      (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n * ‖v‖ := by
  have hpow_nonneg : 0 ≤ (1 / 4 : ℝ) ^ n := by positivity
  have hpow_le : (1 / 16 : ℝ) ^ n ≤ (1 / 4 : ℝ) ^ n := by
    apply pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 16) (by norm_num) n
  have hoff_abs : |offEntry n| ≤ (160 / 3 : ℝ) * (1 / 4 : ℝ) ^ n := by
    unfold offEntry
    have hnonneg : 0 ≤ (1 / 4 : ℝ) ^ n - (1 / 16 : ℝ) ^ n := by linarith
    rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 160 / 3),
      abs_of_nonneg hnonneg]
    have hpow16_nonneg : 0 ≤ (1 / 16 : ℝ) ^ n := by positivity
    have hdiff : (1 / 4 : ℝ) ^ n - (1 / 16 : ℝ) ^ n ≤ (1 / 4 : ℝ) ^ n := by
      linarith
    have hcoef : 0 ≤ (160 / 3 : ℝ) := by norm_num
    nlinarith [mul_le_mul_of_nonneg_left hdiff hcoef]
  have hv0 : |v 0| ≤ ‖v‖ := by
    have h := norm_le_pi_norm v 0
    rwa [Real.norm_eq_abs] at h
  have hv1 : |v 1| ≤ ‖v‖ := by
    have h := norm_le_pi_norm v 1
    rwa [Real.norm_eq_abs] at h
  have htri : |(1 / 4 : ℝ) ^ n * v 0 + offEntry n * v 1| ≤
      (1 / 4 : ℝ) ^ n * |v 0| + |offEntry n| * |v 1| := by
    calc |(1 / 4 : ℝ) ^ n * v 0 + offEntry n * v 1|
        ≤ |(1 / 4 : ℝ) ^ n * v 0| + |offEntry n * v 1| := abs_add_le _ _
      _ = (1 / 4 : ℝ) ^ n * |v 0| + |offEntry n| * |v 1| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hpow_nonneg]
  have hmono1 : (1 / 4 : ℝ) ^ n * |v 0| ≤ (1 / 4 : ℝ) ^ n * ‖v‖ :=
    mul_le_mul_of_nonneg_left hv0 hpow_nonneg
  have hmono2 : |offEntry n| * |v 1| ≤ ((160 / 3 : ℝ) * (1 / 4 : ℝ) ^ n) * ‖v‖ := by
    calc |offEntry n| * |v 1| ≤ ((160 / 3 : ℝ) * (1 / 4 : ℝ) ^ n) * |v 1| :=
          mul_le_mul_of_nonneg_right hoff_abs (abs_nonneg _)
      _ ≤ ((160 / 3 : ℝ) * (1 / 4 : ℝ) ^ n) * ‖v‖ := by
          exact mul_le_mul_of_nonneg_left hv1 (by positivity)
  calc |(1 / 4 : ℝ) ^ n * v 0 + offEntry n * v 1|
      ≤ (1 / 4 : ℝ) ^ n * |v 0| + |offEntry n| * |v 1| := htri
    _ ≤ (1 / 4 : ℝ) ^ n * ‖v‖ + ((160 / 3 : ℝ) * (1 / 4 : ℝ) ^ n) * ‖v‖ := by linarith
    _ = (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n * ‖v‖ := by ring

/-- Norm bound on all powers: `‖A^n‖ ≤ (163/3) (1/4)^n`. -/
lemma counterOp_pow_norm_le (n : ℕ) :
    ‖counterOp ^ n‖ ≤ (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n := by
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) ?_
  intro v
  refine (pi_norm_le_iff_of_nonneg (by positivity)).mpr ?_
  intro i
  rw [Real.norm_eq_abs]
  by_cases h : i = 0
  · subst h
    rw [counterOp_pow_apply]
    simp only [↓reduceIte]
    exact coord0_abs_le n v
  · have hi := Fin.eq_one_of_ne_zero i h
    subst hi
    rw [counterOp_pow_apply]
    simp only [fin2_one_ne_zero, ite_false]
    rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ (1 / 16 : ℝ) ^ n)]
    have hv1 : |v 1| ≤ ‖v‖ := by
      have h := norm_le_pi_norm v 1
      rwa [Real.norm_eq_abs] at h
    have hpow_le : (1 / 16 : ℝ) ^ n ≤ 1 := by
      apply pow_le_one₀ (by norm_num) (by norm_num)
    have h1 : (1 / 16 : ℝ) ^ n * |v 1| ≤ (1 / 16 : ℝ) ^ n * ‖v‖ :=
      mul_le_mul_of_nonneg_left hv1 (by positivity)
    have h2 : (1 / 16 : ℝ) ^ n * ‖v‖ ≤
        (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n * ‖v‖ := by
      have hpow_le' : (1 / 16 : ℝ) ^ n ≤ (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n := by
        have h163 : (1 : ℝ) ≤ 163 / 3 := by norm_num
        have h14 : 0 ≤ (1 / 4 : ℝ) ^ n := by positivity
        calc (1 / 16 : ℝ) ^ n ≤ (1 / 4 : ℝ) ^ n := by
              apply pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 16) (by norm_num) n
          _ = 1 * (1 / 4 : ℝ) ^ n := by ring
          _ ≤ (163 / 3 : ℝ) * (1 / 4 : ℝ) ^ n :=
              mul_le_mul_of_nonneg_right h163 h14
      exact mul_le_mul_of_nonneg_right hpow_le' (norm_nonneg v)
    linarith

/-- Gelfand radius / spectral radius of `counterOp` is at most `1/4 < 1`. -/
theorem counterOp_gelfandRadius_le : gelfandRadius counterOp ≤ 1 / 4 := by
  refine gelfandRadius_le_of_bound (a := counterOp) (C := 163 / 3) (r := 1 / 4)
    (by norm_num) ?_
  intro n
  exact counterOp_pow_norm_le n

theorem counterOp_gelfandRadius_lt_one : gelfandRadius counterOp < 1 := by
  have h := counterOp_gelfandRadius_le
  linarith

/-- **Counterexample summary**: raw operator norm `> 1` despite `gelfandRadius < 1`
(hence spectral radius `< 1`). -/
theorem counterexample_nonnormal :
    1 < ‖counterOp‖ ∧ gelfandRadius counterOp < 1 :=
  ⟨counterOp_norm_gt_one, counterOp_gelfandRadius_lt_one⟩

/-- The adapted-norm theorem nevertheless produces a contracting norm for `counterOp`. -/
theorem counterOp_has_adapted_norm :
    ∃ (η : ℝ) (m : ℕ), 0 < η ∧ η < 1 ∧ 1 ≤ m ∧
      ∀ v : Fin 2 → ℝ, adaptedNorm counterOp η m (counterOp v) ≤
        η * adaptedNorm counterOp η m v := by
  obtain ⟨η, m, hη0, hη1, hm, hc, -, -⟩ :=
    exists_adapted_norm_contracting counterOp counterOp_gelfandRadius_lt_one
  exact ⟨η, m, hη0, hη1, hm, hc⟩

end

end YM.W13B
