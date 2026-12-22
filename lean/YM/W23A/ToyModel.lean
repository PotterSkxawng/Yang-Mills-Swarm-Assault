import Mathlib
import YM.W23A.PhysicalBridge
import YM.W11G.PSTSInstance
import YM.W18A.Positive

/-!
# report: a genuinely `(p, N)`-dependent toy continuum model

This replaces the constant-in-`(p,N)` positive witness of report (report
GAP-3) by a toy model whose PSTS family `Zsys p N` depends nontrivially on
both `p` and `N` through a two-sector excited eigenvalue
`q(p,N) = 1/2 + 1/(8(p+1)) + 1/(4(p+1)(N+1))`.

The physical cube `3` and physical time `3` are used for the corrected
transfer tie (report GAP-2).  As `N → ∞` the finite-lattice smears converge
to an inner limit depending on `p`, and as `p → ∞` that inner limit converges
to the continuum diagonal semigroup `diag(1, exp(-27 log 2 · τ))` on
`H = ℂ²`.  We prove all `TuningLimitData` fields, the physical transfer tie,
nontriviality, the gap transfer witness, and explicit nonconstancy in `p` and
`N`.  All proofs use standard axioms only and no `sorry`.
-/

namespace YM.W23A

open Filter Topology
open scoped InnerProductSpace NNReal
open YM.W7A
open YM.W9A
open YM.W2A

set_option linter.style.haveILetI false

abbrev E := YM.W18A.E

/-- Inner limit of the two-sector parameter `q(p,N)` as `N → ∞`. -/
noncomputable def toyQLim (p : ℕ) : ℝ :=
  1 / 2 + ((8 : ℝ)⁻¹) * ((p : ℝ) + 1)⁻¹

/-- `(p,N)`-dependent two-sector weight; strictly decreasing in `N` for fixed
`p`, and with inner limit `toyQLim p` tending to `1/2` as `p → ∞`. -/
noncomputable def toyQ (p N : ℕ) : ℝ :=
  toyQLim p + (1 / (4 * ((p : ℝ) + 1))) * ((N : ℝ) + 1)⁻¹

lemma toyQ_pos (p N : ℕ) : 0 < toyQ p N := by
  unfold toyQ toyQLim
  positivity

lemma toyQ_le_one (p N : ℕ) : toyQ p N ≤ 1 := by
  unfold toyQ toyQLim
  have hp1 : (1 : ℝ) ≤ (p : ℝ) + 1 := by
    have hp0 : (0 : ℝ) ≤ (p : ℝ) := Nat.cast_nonneg p
    linarith
  have hN1 : (1 : ℝ) ≤ (N : ℝ) + 1 := by
    have hN0' : (0 : ℝ) ≤ (N : ℝ) := Nat.cast_nonneg N
    linarith
  have hp0 : (0 : ℝ) < (p : ℝ) + 1 := by linarith
  have hN0 : (0 : ℝ) < (N : ℝ) + 1 := by linarith
  field_simp
  nlinarith [hp1, hN1]

lemma toyQ_le_three_quarters {p N : ℕ} (hp : 1 ≤ p) : toyQ p N ≤ 3 / 4 := by
  have hpR : (1 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp
  have hP : (2 : ℝ) ≤ (p : ℝ) + 1 := by linarith
  have hM : (1 : ℝ) ≤ (N : ℝ) + 1 := by
    have hN0' : (0 : ℝ) ≤ (N : ℝ) := Nat.cast_nonneg N
    linarith
  have hp0 : (0 : ℝ) < (p : ℝ) + 1 := by linarith
  have hN0 : (0 : ℝ) < (N : ℝ) + 1 := by linarith
  unfold toyQ toyQLim
  field_simp
  nlinarith [hP, hM]

lemma toyQ_tendsto_N (p : ℕ) :
    Tendsto (fun N : ℕ => toyQ p N) atTop (𝓝 (toyQLim p)) := by
  have h0 : Tendsto (fun N : ℕ => (1 : ℝ) / ((N : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hc : Tendsto (fun N : ℕ => (1 / (4 * ((p : ℝ) + 1))) *
      ((1 : ℝ) / ((N : ℝ) + 1))) atTop (𝓝 0) := by
    simpa using h0.const_mul (1 / (4 * ((p : ℝ) + 1)))
  have hsum : Tendsto (fun N : ℕ => toyQLim p +
      (1 / (4 * ((p : ℝ) + 1))) * ((1 : ℝ) / ((N : ℝ) + 1))) atTop
      (𝓝 (toyQLim p + 0)) := tendsto_const_nhds.add hc
  simpa [toyQ, add_zero] using hsum

lemma toyQLim_tendsto :
    Tendsto (fun p : ℕ => toyQLim p) atTop (𝓝 (1 / 2)) := by
  have h0 : Tendsto (fun p : ℕ => (1 : ℝ) / ((p : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hc : Tendsto (fun p : ℕ => ((8 : ℝ)⁻¹) * ((p : ℝ) + 1)⁻¹) atTop (𝓝 0) := by
    simpa using h0.const_mul ((8 : ℝ)⁻¹)
  have hsum : Tendsto (fun p : ℕ => (1 / 2 : ℝ) +
      ((8 : ℝ)⁻¹) * ((p : ℝ) + 1)⁻¹) atTop
      (𝓝 ((1 / 2 : ℝ) + 0)) := tendsto_const_nhds.add hc
  simpa [toyQLim, add_zero] using hsum

/-- The `(p,N)`-dependent two-sector PSTS. -/
noncomputable def toyPSTS (p N : ℕ) : YM.W7A.PSTS :=
  YM.W11G.twoSectorPSTS (toyQ p N) (le_of_lt (toyQ_pos p N)) (toyQ_le_one p N)

noncomputable def toyFamily : ℕ → ℕ → YM.W7A.PSTS := fun p N => toyPSTS p N

lemma toyPSTS_ZS_cube6 (p N M : ℕ) (hM : 1 ≤ M) :
    YM.W7A.PSTS.ZS (toyPSTS p N) (YM.W7A.cube 6) M =
      1 + (toyQ p N ^ 216) ^ M := by
  have h := YM.W11G.twoSectorPSTS_ZS (toyQ p N) (le_of_lt (toyQ_pos p N))
    (toyQ_le_one p N) (YM.W7A.cube 6) (M := M) hM
  have harg : YM.W7A.cube 6 0 * YM.W7A.cube 6 1 * YM.W7A.cube 6 2 = 216 := by
    unfold YM.W7A.cube
    norm_num
  simpa [toyPSTS, harg] using h

lemma toyPSTS_excitedTrace_six (p N M : ℕ) (hM : 1 ≤ M) :
    excitedTrace (toyPSTS p N) 6 M = (toyQ p N ^ 216) ^ M := by
  unfold excitedTrace YM.W7A.PSTS.D
  rw [toyPSTS_ZS_cube6 p N M hM]
  ring

lemma toyPSTS_ZS_cube3 (p N M : ℕ) (hM : 1 ≤ M) :
    YM.W7A.PSTS.ZS (toyPSTS p N) (YM.W7A.cube 3) M =
      1 + (toyQ p N ^ 27) ^ M := by
  have h := YM.W11G.twoSectorPSTS_ZS (toyQ p N) (le_of_lt (toyQ_pos p N))
    (toyQ_le_one p N) (YM.W7A.cube 3) (M := M) hM
  have harg : YM.W7A.cube 3 0 * YM.W7A.cube 3 1 * YM.W7A.cube 3 2 = 27 := by
    unfold YM.W7A.cube
    norm_num
  simpa [toyPSTS, harg] using h

lemma toyPSTS_excitedTrace_three (p N M : ℕ) (hM : 1 ≤ M) :
    excitedTrace (toyPSTS p N) 3 M = (toyQ p N ^ 27) ^ M := by
  unfold excitedTrace YM.W7A.PSTS.D
  rw [toyPSTS_ZS_cube3 p N M hM]
  ring

lemma toyQ_pow_648_le {p N : ℕ} (hp : 1 ≤ p) :
    toyQ p N ^ 648 ≤ (1 : ℝ) / 8192 := by
  have hq4 : toyQ p N ≤ 3 / 4 := toyQ_le_three_quarters hp
  have hqpos : 0 ≤ toyQ p N := le_of_lt (toyQ_pos p N)
  have h1 : toyQ p N ^ 648 ≤ (3 / 4 : ℝ) ^ 648 :=
    pow_le_pow_left₀ hqpos hq4 648
  have h2 : (3 / 4 : ℝ) ^ 3 ≤ 1 / 2 := by norm_num
  have h3 : ((3 / 4 : ℝ) ^ 3) ^ 216 ≤ ((1 / 2 : ℝ) ^ 216) :=
    pow_le_pow_left₀ (by positivity) h2 216
  have h4 : ((3 / 4 : ℝ) ^ 3) ^ 216 = (3 / 4 : ℝ) ^ 648 := by
    rw [← pow_mul]
  have h5 : ((1 / 2 : ℝ) ^ 216) ≤ (1 / 2 : ℝ) ^ 13 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by norm_num)
  have h6 : ((1 / 2 : ℝ) ^ 13) = (1 : ℝ) / 8192 := by norm_num
  calc toyQ p N ^ 648 ≤ (3 / 4 : ℝ) ^ 648 := h1
    _ = ((3 / 4 : ℝ) ^ 3) ^ 216 := h4.symm
    _ ≤ (1 / 2 : ℝ) ^ 216 := h3
    _ ≤ (1 / 2 : ℝ) ^ 13 := h5
    _ = (1 : ℝ) / 8192 := h6

lemma toyQ_pow_27_le_exp_neg_gapLog {p N : ℕ} (hp : 1 ≤ p) :
    toyQ p N ^ 27 ≤ Real.exp (-gapLog) := by
  have hq4 : toyQ p N ≤ 3 / 4 := toyQ_le_three_quarters hp
  have hpow : toyQ p N ^ 27 ≤ (3 / 4 : ℝ) ^ 27 :=
    pow_le_pow_left₀ (le_of_lt (toyQ_pos p N)) hq4 27
  have hsmall : (3 / 4 : ℝ) ^ 27 ≤ 32 / 63 := by
    calc (3 / 4 : ℝ) ^ 27 ≤ (3 / 4 : ℝ) ^ 3 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by norm_num)
      _ ≤ 32 / 63 := by norm_num
  have hexp : Real.exp (-gapLog) = (32 : ℝ) / 63 := by
    unfold gapLog
    rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 63 / 32)]
    norm_num
  rw [hexp]
  exact le_trans hpow hsmall

lemma toyBPrimAt_three {p N : ℕ} (hp : 1 ≤ p) :
    YM.W7A.PSTS.BPrimAt (toyPSTS p N) 3 := by
  unfold YM.W7A.PSTS.BPrimAt YM.W7A.PSTS.Xc YM.W7A.PSTS.X
  have hZS6 := toyPSTS_ZS_cube6 p N 3 (by norm_num)
  have hcube : YM.W7A.cube (2 * 3) = YM.W7A.cube 6 := by
    unfold YM.W7A.cube
    norm_num
  have hpow : (toyQ p N ^ 216) ^ 3 = toyQ p N ^ 648 := by
    rw [← pow_mul]
  rw [hcube, hZS6, hpow]
  exact le_trans
    (YM.W11G.log_one_add_le_self (toyQ p N ^ 648) (pow_nonneg (le_of_lt (toyQ_pos p N)) 648))
    (toyQ_pow_648_le hp)

theorem toyBPrimeAlong : YM.W9A.BPrimeAlong toyFamily 1 := by
  unfold YM.W9A.BPrimeAlong
  rw [Filter.eventually_atTop]
  refine ⟨1, fun p hp => ?_⟩
  refine ⟨3, fun N hN => ?_⟩
  refine ⟨3, by norm_num, ?_, ?_⟩
  · have hNr : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
    simpa using hNr
  · simpa [toyFamily] using toyBPrimAt_three (p := p) (N := N) hp

noncomputable def toyTuning : YM.W9A.Tuning where
  Zsys := toyFamily
  t0 := 1
  ht0 := by norm_num
  hB := toyBPrimeAlong

lemma toyTuning_gap_eq_gapLog : toyTuning.gap = gapLog := by
  unfold YM.W9A.Tuning.gap YM.W7A.gapRate
  simp [toyTuning]

/-! ## The toy continuum semigroup (rate `27 log 2`) -/

noncomputable def toyCLM (t : ℝ≥0) : E →L[ℂ] E :=
  YM.W18A.diagCLM ((27 : ℝ≥0) * t)

noncomputable def toySemigroup : YM.W2A.PosContractionSemigroup E where
  evolve := toyCLM
  evolve_zero := by
    unfold toyCLM
    have h0 : (27 : ℝ≥0) * 0 = 0 := by norm_num
    rw [h0]
    exact YM.W18A.diagCLM_zero
  evolve_add := by
    intro s t
    unfold toyCLM
    rw [show (27 : ℝ≥0) * (s + t) = (27 : ℝ≥0) * s + (27 : ℝ≥0) * t by ring]
    exact YM.W18A.diagCLM_add _ _
  contraction := by
    intro t
    exact YM.W18A.diagCLM_norm_le ((27 : ℝ≥0) * t)
  selfAdjoint := by
    intro t
    exact YM.W18A.diagCLM_selfAdjoint ((27 : ℝ≥0) * t)
  positive := by
    intro t
    exact YM.W18A.diagCLM_positive ((27 : ℝ≥0) * t)
  strong_continuous := by
    intro v
    have hcont : Continuous (fun t : ℝ≥0 => (27 : ℝ≥0) * t) := by fun_prop
    have h := (YM.W18A.diagSemigroup.strong_continuous v).comp hcont
    simpa [Function.comp_def, YM.W18A.diagSemigroup, toyCLM] using h

noncomputable def toySmearNormSq (f : E) : ℝ :=
  ‖YM.W2A.centered YM.W18A.e0 f‖ ^ 2

lemma toy_re_inner_evolve (σ : ℕ) (f : E) :
    Complex.re ⟪YM.W2A.centered YM.W18A.e0 f,
      toySemigroup.evolve (σ : ℝ≥0) (YM.W2A.centered YM.W18A.e0 f)⟫_ℂ =
      toySmearNormSq f * ((1 / 2 : ℝ) ^ 27) ^ σ := by
  let w : E := YM.W2A.centered YM.W18A.e0 f
  have hw0 : w.ofLp 0 = 0 := YM.W18A.centered_e0_zero f
  have hre : Complex.re ⟪w, toySemigroup.evolve (σ : ℝ≥0) w⟫_ℂ =
      Real.exp (-(Real.log 2) * ((27 : ℝ) * (σ : ℝ))) * ‖w‖ ^ 2 := by
    change Complex.re ⟪w, YM.W18A.diagCLM ((27 : ℝ≥0) * (σ : ℝ≥0)) w⟫_ℂ = _
    have h := YM.W18A.re_inner_diagCLM w hw0 ((27 : ℝ≥0) * (σ : ℝ≥0))
    have hcast : ((((27 : ℝ≥0) * (σ : ℝ≥0) : ℝ≥0) : ℝ)) =
        (27 : ℝ) * (σ : ℝ) := by
      push_cast
      ring
    rw [h, hcast]
  rw [hre]
  unfold toySmearNormSq
  rw [show ((1 / 2 : ℝ) ^ 27) ^ σ = (1 / 2 : ℝ) ^ (27 * σ) by
    rw [← pow_mul]]
  rw [YM.W18A.half_pow_eq_exp_log2 (27 * σ)]
  have hcast2 : ((27 * σ : ℕ) : ℝ) = (27 : ℝ) * (σ : ℝ) := by
    push_cast
    ring
  rw [hcast2]
  ring

lemma toySmearNormSq_e1 : toySmearNormSq YM.W18A.e1 = 1 := by
  unfold toySmearNormSq
  rw [YM.W18A.centered_e0_e1, YM.W18A.e1_norm]
  norm_num

noncomputable def toyLimitData : YM.W9A.TuningLimitData where
  tuning := toyTuning
  H := E
  semigroup := toySemigroup
  Ω := YM.W18A.e0
  Ω_norm := YM.W18A.e0_norm
  Ω_fixed := by
    intro t
    change YM.W18A.diagCLM ((27 : ℝ≥0) * t) YM.W18A.e0 = YM.W18A.e0
    exact YM.W18A.diagSemigroup_fixed_e0 ((27 : ℝ≥0) * t)
  Test := E
  ψ := LinearMap.id
  ψ_dense := denseRange_id
  lat := fun p N f σ => toySmearNormSq f * ((toyQ p N) ^ 27) ^ σ
  latLim := fun p f σ => toySmearNormSq f * ((toyQLim p) ^ 27) ^ σ
  lat_limit_N := by
    intro p f σ
    have hq : Tendsto (fun N : ℕ => (toyQ p N) ^ 27) atTop
        (𝓝 ((toyQLim p) ^ 27)) := (toyQ_tendsto_N p).pow 27
    have hpow : Tendsto (fun N : ℕ => ((toyQ p N) ^ 27) ^ σ) atTop
        (𝓝 (((toyQLim p) ^ 27) ^ σ)) := hq.pow σ
    exact hpow.const_mul (toySmearNormSq f)
  lat_limit_p := by
    intro f σ
    have hq : Tendsto (fun p : ℕ => (toyQLim p) ^ 27) atTop
        (𝓝 ((1 / 2 : ℝ) ^ 27)) := toyQLim_tendsto.pow 27
    have hpow : Tendsto (fun p : ℕ => ((toyQLim p) ^ 27) ^ σ) atTop
        (𝓝 (((1 / 2 : ℝ) ^ 27) ^ σ)) := hq.pow σ
    have hmul := hpow.const_mul (toySmearNormSq f)
    have htarget : Complex.re
        ⟪YM.W2A.centered YM.W18A.e0 ((LinearMap.id : E →ₗ[ℂ] E) f),
          toySemigroup.evolve (σ : ℝ≥0)
            (YM.W2A.centered YM.W18A.e0 ((LinearMap.id : E →ₗ[ℂ] E) f))⟫_ℂ =
        toySmearNormSq f * ((1 / 2 : ℝ) ^ 27) ^ σ := by
      simpa using toy_re_inner_evolve σ f
    rw [htarget]
    simpa using hmul
  lat_bound := by
    rw [Filter.eventually_atTop]
    refine ⟨1, fun p hp => ?_⟩
    refine ⟨0, fun N hN f σ => ?_⟩
    have hq : toyQ p N ^ 27 ≤ Real.exp (-gapLog) :=
      toyQ_pow_27_le_exp_neg_gapLog hp
    have hpow : ((toyQ p N) ^ 27) ^ σ ≤ (Real.exp (-gapLog)) ^ σ :=
      pow_le_pow_left₀ (pow_nonneg (le_of_lt (toyQ_pos p N)) 27) hq σ
    have hexp : (Real.exp (-gapLog)) ^ σ = Real.exp (-gapLog * (σ : ℝ)) := by
      rw [← Real.exp_natCast_mul]
      congr 1
      ring
    have hgap : toyTuning.gap = gapLog := toyTuning_gap_eq_gapLog
    have hstep : ((toyQ p N) ^ 27) ^ σ ≤
        Real.exp (-(toyTuning.gap) * (σ : ℝ)) := by
      calc ((toyQ p N) ^ 27) ^ σ ≤ (Real.exp (-gapLog)) ^ σ := hpow
        _ = Real.exp (-gapLog * (σ : ℝ)) := hexp
        _ = Real.exp (-(toyTuning.gap) * (σ : ℝ)) := by
          rw [hgap]
    have hnorm : 0 ≤ toySmearNormSq f := by
      unfold toySmearNormSq
      positivity
    show toySmearNormSq f * ((toyQ p N) ^ 27) ^ σ ≤
      Real.exp (-(toyTuning.gap) * (σ : ℝ)) *
        (toySmearNormSq f * ((toyQ p N) ^ 27) ^ (0 : ℕ))
    rw [pow_zero, mul_one]
    calc toySmearNormSq f * ((toyQ p N) ^ 27) ^ σ
        ≤ toySmearNormSq f * Real.exp (-(toyTuning.gap) * (σ : ℝ)) :=
          mul_le_mul_of_nonneg_left hstep hnorm
      _ = Real.exp (-(toyTuning.gap) * (σ : ℝ)) * toySmearNormSq f := by ring

lemma toy_lat_e1 (p N σ : ℕ) :
    toyLimitData.lat p N YM.W18A.e1 σ = ((toyQ p N) ^ 27) ^ σ := by
  change toySmearNormSq YM.W18A.e1 * ((toyQ p N) ^ 27) ^ σ = _
  rw [toySmearNormSq_e1, one_mul]

lemma toy_latLim_e1 (p σ : ℕ) :
    toyLimitData.latLim p YM.W18A.e1 σ = ((toyQLim p) ^ 27) ^ σ := by
  change toySmearNormSq YM.W18A.e1 * ((toyQLim p) ^ 27) ^ σ = _
  rw [toySmearNormSq_e1, one_mul]

lemma toy_transfer_nondegenerate (p N : ℕ) :
    0 < excitedTrace (toyTuning.Zsys p N) 3 3 := by
  have h : excitedTrace (toyTuning.Zsys p N) 3 3 = (toyQ p N ^ 27) ^ 3 := by
    change excitedTrace (toyPSTS p N) 3 3 = _
    exact toyPSTS_excitedTrace_three p N 3 (by norm_num)
  rw [h]
  have hq : 0 < toyQ p N := toyQ_pos p N
  positivity

lemma toySmearNormSq_toyLimitData_e1 :
    SmearNormSq toyLimitData YM.W18A.e1 = 1 := by
  change ‖YM.W2A.centered YM.W18A.e0
    ((LinearMap.id : E →ₗ[ℂ] E) YM.W18A.e1)‖ ^ 2 = 1
  rw [LinearMap.id_apply, YM.W18A.centered_e0_e1, YM.W18A.e1_norm]
  norm_num

lemma toySmearNormSq_toyLimitData (f : E) :
    SmearNormSq toyLimitData f = toySmearNormSq f := rfl

lemma toy_cube3_ratio (p N σ : ℕ) :
    excitedTrace (toyTuning.Zsys p N) 3 (3 + σ) /
      excitedTrace (toyTuning.Zsys p N) 3 3 = (toyQ p N ^ 27) ^ σ := by
  have hnum : excitedTrace (toyTuning.Zsys p N) 3 (3 + σ) =
      (toyQ p N ^ 27) ^ (3 + σ) := by
    change excitedTrace (toyPSTS p N) 3 (3 + σ) = _
    exact toyPSTS_excitedTrace_three p N (3 + σ) (by omega)
  have hden : excitedTrace (toyTuning.Zsys p N) 3 3 =
      (toyQ p N ^ 27) ^ 3 := by
    change excitedTrace (toyPSTS p N) 3 3 = _
    exact toyPSTS_excitedTrace_three p N 3 (by norm_num)
  have hdenpos : 0 < (toyQ p N ^ 27) ^ 3 := by
    have hq : 0 < toyQ p N := toyQ_pos p N
    positivity
  rw [hnum, hden, pow_add, mul_div_cancel_left₀ _ (ne_of_gt hdenpos)]

lemma toy_transfer_realization_all (f : E) :
    TransferRealizedAt toyLimitData toyTuning 3 3 f := by
  intro p N σ
  rw [toySmearNormSq_toyLimitData, toy_cube3_ratio]
  change toySmearNormSq f * ((toyQ p N) ^ 27) ^ σ =
    toySmearNormSq f * ((toyQ p N) ^ 27) ^ σ
  rfl

lemma toy_transfer_realization :
    TransferRealizedAt toyLimitData toyTuning 3 3 YM.W18A.e1 := by
  intro p N σ
  have hnum : excitedTrace (toyTuning.Zsys p N) 3 (3 + σ) =
      (toyQ p N ^ 27) ^ (3 + σ) := by
    change excitedTrace (toyPSTS p N) 3 (3 + σ) = _
    exact toyPSTS_excitedTrace_three p N (3 + σ) (by omega)
  have hden : excitedTrace (toyTuning.Zsys p N) 3 3 =
      (toyQ p N ^ 27) ^ 3 := by
    change excitedTrace (toyPSTS p N) 3 3 = _
    exact toyPSTS_excitedTrace_three p N 3 (by norm_num)
  have hdenpos : 0 < (toyQ p N ^ 27) ^ 3 := by
    have hq : 0 < toyQ p N := toyQ_pos p N
    positivity
  have hratio : (toyQ p N ^ 27) ^ (3 + σ) / (toyQ p N ^ 27) ^ 3 =
      (toyQ p N ^ 27) ^ σ := by
    rw [pow_add, mul_div_cancel_left₀ _ (ne_of_gt hdenpos)]
  rw [toySmearNormSq_toyLimitData_e1, one_mul, hnum, hden, hratio]
  exact toy_lat_e1 p N σ

noncomputable def toyTie : PhysicalTransferTie toyTuning toyLimitData YM.W18A.e1 where
  side := 3
  side_ge_three := by norm_num
  baseTime := 3
  baseTime_ge_three := by norm_num
  transfer_nondegenerate := toy_transfer_nondegenerate
  transfer_realization := toy_transfer_realization

lemma toyLimitData_nontrivial : NontrivialLimit toyLimitData := by
  refine ⟨YM.W18A.e1, ?_⟩
  change YM.W18A.e1 ∉ Submodule.span ℂ ({YM.W18A.e0} : Set E)
  exact YM.W18A.e1_not_mem_span_e0

lemma toy_e1_smear_nonvacuum : SmearNonvacuum toyLimitData YM.W18A.e1 := by
  change (YM.W18A.e1 : E) ∉ Submodule.span ℂ ({YM.W18A.e0} : Set E)
  exact YM.W18A.e1_not_mem_span_e0

lemma toyGapTransfer : GapTransfer toyLimitData toyTuning :=
  gapTransfer_of_nontrivial toyTuning toyLimitData rfl toyLimitData_nontrivial

noncomputable def toyBridge : ConcretePhysicalBridge.{0, 0} toyTuning where
  base := toyLimitData
  htuning := rfl
  test := YM.W18A.e1
  test_nonvacuum := toy_e1_smear_nonvacuum
  tie := toyTie
  nontrivial := toyLimitData_nontrivial
  gap_transfer := toyGapTransfer

theorem toy_hasPhysicalLimitBridge : HasPhysicalLimitBridge.{0, 0} toyTuning :=
  ⟨toyBridge⟩

theorem toy_physical_spectral_gap :
    ∃ (D : YM.W9A.TuningLimitData.{0, 0}), D.tuning = toyTuning ∧
      YM.W2A.HasSpectralGapAndSimpleZero D.toSpectralLimitData toyTuning.gap :=
  physical_spectral_gap_of_bridge toyTuning toy_hasPhysicalLimitBridge

theorem toy_physical_mass_gap :
    ∃ (D : YM.W9A.TuningLimitData.{0, 0}), D.tuning = toyTuning ∧
      0 < toyTuning.gap ∧ GapTransfer D toyTuning :=
  physical_bridge_gap_transfer toyTuning toy_hasPhysicalLimitBridge

lemma toy_physical_tie_partition :
    ∀ (p N σ : ℕ),
      toyLimitData.lat p N YM.W18A.e1 σ =
        SmearNormSq toyLimitData YM.W18A.e1 *
          (((toyFamily p N).part
                (YM.W7A.ext (YM.W7A.cube toyTie.side) (toyTie.baseTime + σ)) /
              ((toyFamily p N).spec (YM.W7A.cube toyTie.side)).lam0 ^
                (toyTie.baseTime + σ) - 1) /
            ((toyFamily p N).part
                (YM.W7A.ext (YM.W7A.cube toyTie.side) toyTie.baseTime) /
              ((toyFamily p N).spec (YM.W7A.cube toyTie.side)).lam0 ^
                toyTie.baseTime - 1)) :=
  toyTie.partition_form toyTuning toyLimitData YM.W18A.e1

/-! ## Nontrivial `(p,N)` dependence -/

lemma toyQ_one_three : toyQ 1 3 = 19 / 32 := by
  norm_num [toyQ, toyQLim]

lemma toyQ_one_four : toyQ 1 4 = 47 / 80 := by
  norm_num [toyQ, toyQLim]

lemma toyQLim_one : toyQLim 1 = 9 / 16 := by
  norm_num [toyQLim]

lemma toyQLim_two : toyQLim 2 = 13 / 24 := by
  norm_num [toyQLim]

theorem toy_lat_depends_on_N :
    ∃ (p N₁ N₂ σ : ℕ),
      toyLimitData.lat p N₁ YM.W18A.e1 σ ≠
        toyLimitData.lat p N₂ YM.W18A.e1 σ := by
  refine ⟨1, 3, 4, 1, ?_⟩
  rw [toy_lat_e1, toy_lat_e1, pow_one, pow_one]
  have hlt : toyQ 1 4 < toyQ 1 3 := by
    rw [toyQ_one_four, toyQ_one_three]
    norm_num
  have hpow : (toyQ 1 4) ^ 27 < (toyQ 1 3) ^ 27 :=
    pow_lt_pow_left₀ hlt (le_of_lt (toyQ_pos 1 4)) (by norm_num : (27 : ℕ) ≠ 0)
  exact ne_of_gt hpow

theorem toy_latLim_depends_on_p :
    ∃ (p₁ p₂ σ : ℕ),
      toyLimitData.latLim p₁ YM.W18A.e1 σ ≠
        toyLimitData.latLim p₂ YM.W18A.e1 σ := by
  refine ⟨2, 1, 1, ?_⟩
  rw [toy_latLim_e1, toy_latLim_e1, pow_one, pow_one]
  have hlt : toyQLim 2 < toyQLim 1 := by
    rw [toyQLim_two, toyQLim_one]
    norm_num
  have hpow : (toyQLim 2) ^ 27 < (toyQLim 1) ^ 27 := by
    apply pow_lt_pow_left₀ hlt
    · unfold toyQLim
      have : (0 : ℝ) < 1 / ((2 : ℝ) + 1) := by positivity
      positivity
    · norm_num
  exact ne_of_lt hpow

end YM.W23A
