import Mathlib
import YM.W18A.LimitBridge
import YM.W9A.Target

/-!
# report: Negative witness - trivial data fails the refined bridge

We construct the trivial one-dimensional `TuningLimitData` (`H = ℂ`, identity
semigroup, `Ω = 1`, `Test = ℂ`, `ψ = id`, `lat = latLim = 0`) for the trivial
PSTS tuning (`part = 1`, `spec.r = (1, 0, 0, ...)`).

We prove:

* the trivial PSTS has **zero excited transfer trace** `excitedTrace = 0`;
* the trivial limit datum is not nontrivial (`H = ℂΩ`) and has no non-vacuum
  test smear;
* hence the old W9A datum fails the new refined conditions
  (`SatisfiesRefinedConditions`);
* the old vacuous `YM.W9A.HasLimitBridge` still holds for the trivial tuning,
  while the new `YM.W18A.HasLimitBridge` is **false** for it (its transfer
  nondegeneracy field is violated).

No axioms, no `sorry`.
-/

namespace YM.W18A

set_option linter.style.haveILetI false

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A

noncomputable def trivialSpec : YM.W7A.TransferSpectrum where
  lam0 := 1
  lam0_pos := by norm_num
  r := fun i => if i = 0 then 1 else 0
  r_zero := by simp
  r_nonneg := by
    intro i; split_ifs <;> norm_num
  r_le_one := by
    intro i; split_ifs <;> norm_num
  r_antitone := by
    intro i j hij
    by_cases hi : i = 0
    · subst hi
      by_cases hj : j = 0
      · subst hj; simp
      · simp [hj]
    · have hj : j ≠ 0 := by omega
      simp [hi, hj]
  summable_sq := by
    apply summable_of_ne_finset_zero (s := {0})
    intro b hb
    have hb0 : b ≠ 0 := by simpa using hb
    simp [hb0]

lemma trivialSpec_tsum_pow {M : ℕ} (hM : 1 ≤ M) :
    (∑' i, (trivialSpec.r i) ^ M) = (1 : ℝ) := by
  rw [tsum_eq_single 0]
  · simp [trivialSpec]
  · intro b hb
    have hb0 : b ≠ 0 := hb
    have hM0 : M ≠ 0 := by omega
    simp [trivialSpec, hb0, hM0]

noncomputable def trivialPSTS : YM.W7A.PSTS where
  part := fun _ => 1
  part_ge_one := by intro n _ _; norm_num
  spec := fun _ => trivialSpec
  trace_eq := by
    intro s M hs hM
    have hsum := trivialSpec_tsum_pow (M := M) (by omega)
    change (1 : ℝ) = (1 : ℝ) ^ M * ∑' i, (trivialSpec.r i) ^ M
    rw [hsum]
    simp

lemma trivialPSTS_ZS (s : YM.W7A.Spatial) {M : ℕ} (hM : 1 ≤ M) :
    YM.W7A.PSTS.ZS trivialPSTS s M = 1 := by
  unfold YM.W7A.PSTS.ZS
  change (∑' i, (trivialSpec.r i) ^ M) = 1
  exact trivialSpec_tsum_pow hM

lemma trivialPSTS_excitedTrace (L M : ℕ) (hM : 1 ≤ M) :
    excitedTrace trivialPSTS L M = 0 := by
  unfold excitedTrace YM.W7A.PSTS.D
  rw [trivialPSTS_ZS (YM.W7A.cube L) hM]
  norm_num

lemma trivial_BPrimAt (T0 : ℕ) (hT0 : 3 ≤ T0) : trivialPSTS.BPrimAt T0 := by
  unfold YM.W7A.PSTS.BPrimAt YM.W7A.PSTS.Xc YM.W7A.PSTS.X
  have hZ : YM.W7A.PSTS.ZS trivialPSTS (YM.W7A.cube (2 * T0)) T0 = 1 :=
    trivialPSTS_ZS _ (by omega)
  rw [hZ]
  simp

noncomputable def trivialFamily : ℕ → ℕ → YM.W7A.PSTS := fun _ _ => trivialPSTS

theorem trivial_BPrimeAlong : YM.W9A.BPrimeAlong trivialFamily 1 := by
  unfold YM.W9A.BPrimeAlong
  rw [Filter.eventually_atTop]
  refine ⟨0, fun p _ => ?_⟩
  refine ⟨3, fun N hN => ?_⟩
  refine ⟨3, le_rfl, ?_, trivial_BPrimAt 3 le_rfl⟩
  have hN' : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  simpa using hN'

noncomputable def trivialTuning : YM.W9A.Tuning where
  Zsys := trivialFamily
  t0 := 1
  ht0 := by norm_num
  hB := trivial_BPrimeAlong

/-- The identity contraction semigroup on `ℂ`. -/
noncomputable def trivialSemigroup : YM.W2A.PosContractionSemigroup ℂ where
  evolve := fun _ => ContinuousLinearMap.id ℂ ℂ
  evolve_zero := rfl
  evolve_add := by intro s t; rfl
  contraction := by intro t; simp
  selfAdjoint := by
    intro t
    rw [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
    intro x y
    simp
  positive := by intro t; exact ContinuousLinearMap.isPositive_id
  strong_continuous := by intro v; simpa using continuous_const (y := v)

lemma centered_one_zero (f : ℂ) : YM.W2A.centered (1 : ℂ) f = 0 := by
  simp [YM.W2A.centered]

/-- The old trivial, vacuous `TuningLimitData` for any tuning `T`. -/
noncomputable def trivialLimitData (T : YM.W9A.Tuning) :
    YM.W9A.TuningLimitData.{0, 0} where
  tuning := T
  H := ℂ
  semigroup := trivialSemigroup
  Ω := 1
  Ω_norm := by simp
  Ω_fixed := by intro t; rfl
  Test := ℂ
  ψ := LinearMap.id
  ψ_dense := denseRange_id
  lat := fun _ _ _ _ => 0
  latLim := fun _ _ _ => 0
  lat_limit_N := by intro p f σ; exact tendsto_const_nhds
  lat_limit_p := by
    intro f σ
    have hval : Complex.re
        ⟪YM.W2A.centered (1 : ℂ) ((LinearMap.id : ℂ →ₗ[ℂ] ℂ) f),
          trivialSemigroup.evolve (σ : ℝ≥0)
            (YM.W2A.centered (1 : ℂ) ((LinearMap.id : ℂ →ₗ[ℂ] ℂ) f))⟫_ℂ = 0 := by
      rw [centered_one_zero]
      simp [trivialSemigroup]
    rw [hval]
    exact tendsto_const_nhds
  lat_bound := by
    apply Filter.Eventually.of_forall
    intro p
    refine ⟨0, ?_⟩
    intro N hN f σ
    simp

/-- The old trivial data is not nontrivial: in `H = ℂ` the vacuum line is
everything. -/
theorem trivialLimitData_not_nontrivial (T : YM.W9A.Tuning) :
    ¬ NontrivialLimit (trivialLimitData T) := by
  letI : NormedAddCommGroup (trivialLimitData T).H :=
    (trivialLimitData T).normedAddCommGroup
  letI : InnerProductSpace ℂ (trivialLimitData T).H :=
    (trivialLimitData T).innerProductSpace
  letI : CompleteSpace (trivialLimitData T).H :=
    (trivialLimitData T).completeSpace
  letI : AddCommGroup (trivialLimitData T).Test :=
    (trivialLimitData T).addCommGroupTest
  letI : Module ℂ (trivialLimitData T).Test :=
    (trivialLimitData T).moduleTest
  rintro ⟨v, hv⟩
  apply hv
  let w : ℂ := v
  change w ∈ Submodule.span ℂ ({(1 : ℂ)} : Set ℂ)
  exact Submodule.mem_span_singleton.mpr ⟨w, by simp⟩

/-- No test vector of the trivial datum has a non-vacuum smear. -/
theorem trivialLimitData_not_smear_nonvacuum (T : YM.W9A.Tuning)
    (f : (trivialLimitData T).Test) :
    ¬ SmearNonvacuum (trivialLimitData T) f := by
  letI : NormedAddCommGroup (trivialLimitData T).H :=
    (trivialLimitData T).normedAddCommGroup
  letI : InnerProductSpace ℂ (trivialLimitData T).H :=
    (trivialLimitData T).innerProductSpace
  letI : CompleteSpace (trivialLimitData T).H :=
    (trivialLimitData T).completeSpace
  letI : AddCommGroup (trivialLimitData T).Test :=
    (trivialLimitData T).addCommGroupTest
  letI : Module ℂ (trivialLimitData T).Test :=
    (trivialLimitData T).moduleTest
  intro h
  apply h
  let w : ℂ := f
  change w ∈ Submodule.span ℂ ({(1 : ℂ)} : Set ℂ)
  exact Submodule.mem_span_singleton.mpr ⟨w, by simp⟩

/-- **Concrete negative witness:** the old trivial datum fails the refined
conditions. -/
theorem trivialLimitData_fails_refined (T : YM.W9A.Tuning) :
    ¬ SatisfiesRefinedConditions T (trivialLimitData T) := by
  rintro ⟨_, hnt, _⟩
  exact trivialLimitData_not_nontrivial T hnt

/-- The old W9A `HasLimitBridge` is still provable for every tuning via the
trivial datum (the report vacuity). -/
theorem old_hasLimitBridge_all (T : YM.W9A.Tuning) :
    YM.W9A.HasLimitBridge.{0, 0} T :=
  ⟨trivialLimitData T, rfl⟩

/-- **Stronger negative witness for the tuning:** the refined bridge is false
for the trivial tuning because its excited transfer trace vanishes. -/
theorem no_bridge_trivialTuning :
    ¬ HasLimitBridge.{0, 0} trivialTuning := by
  intro h
  obtain ⟨B⟩ := h
  have hpos := B.transfer_nondegenerate 0 0
  have hz : excitedTrace (trivialTuning.Zsys 0 0) 1 1 = 0 := by
    change excitedTrace trivialPSTS 1 1 = 0
    exact trivialPSTS_excitedTrace 1 1 (by norm_num)
  rw [hz] at hpos
  exact lt_irrefl (0 : ℝ) hpos

/-- Contrast: old W9A bridge holds for the trivial tuning, corrected W18A
bridge does not. -/
theorem old_bridge_trivial_not_new :
    YM.W9A.HasLimitBridge.{0, 0} trivialTuning ∧
      ¬ HasLimitBridge.{0, 0} trivialTuning :=
  ⟨old_hasLimitBridge_all trivialTuning, no_bridge_trivialTuning⟩

end YM.W18A
