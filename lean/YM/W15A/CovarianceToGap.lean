import YM.W2A.Spectral
import YM.W4B.CovarianceDecay
import YM.W15A.Basic

/-!
# report: polynomial-prefactor covariance decay ⇒ continuum spectral gap

This file formalizes Steps 3-4 of report Theorem A (see
`research/M3_PROBE.md` §3.2) as an abstract theorem:

* The diagonal limit of the connected canonical-field two-point functions
  satisfies a polynomial-exponential bound
  `Re ⟪w, U t w⟫ ≤ C_f (1 + t) exp(-m t) ‖w‖²` at dyadic times.
* Such a bound yields the normalized W2A `SpectralLimitData` bound at every
  strictly smaller rate `r < m` (by elementary halving/root iteration plus
  absorption of `1 + t`), hence via `YM.W2A.spectral_gap_of_dyadic_bound`
  contraction at every `r < m`, and by a limit argument contraction at rate
  `m` itself.
* We obtain `HasGapAndSimpleZero` at the exact rate `m`, covariance decay via
  `YM.W4B.covariance_decay_of_dyadic_bound`, and the nontrivial mass-gap
  witness.

The only analytic inputs are the structure fields of `PolyDecayData` (the
polynomial-prefactor bound itself).  No `sorry`, no axioms.
-/

open scoped InnerProductSpace NNReal
open Filter Topology

set_option maxHeartbeats 1000000

namespace YM.W15A

open YM.W2A

/-! ## Halving/root lemmas for the diagonal quadratic form -/

/-- `‖U (t/2) v‖² = Re ⟪v, U t v⟫` for a self-adjoint contraction semigroup. -/
lemma norm_sq_evolve_eq_re {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (v : H) (t : ℝ≥0) :
    ‖S.evolve (t / 2) v‖ ^ 2 = Complex.re ⟪v, S.evolve t v⟫_ℂ := by
  have hinner : ⟪S.evolve (t / 2) v, S.evolve (t / 2) v⟫_ℂ = ⟪v, S.evolve t v⟫_ℂ := by
    calc
      ⟪S.evolve (t / 2) v, S.evolve (t / 2) v⟫_ℂ
          = ⟪(ContinuousLinearMap.adjoint (S.evolve (t / 2))) v,
              S.evolve (t / 2) v⟫_ℂ := by
                rw [(S.selfAdjoint (t / 2)).adjoint_eq]
      _ = ⟪v, S.evolve (t / 2) (S.evolve (t / 2) v)⟫_ℂ :=
            ContinuousLinearMap.adjoint_inner_left (S.evolve (t / 2))
              (S.evolve (t / 2) v) v
      _ = ⟪v, S.evolve t v⟫_ℂ := by
            have hhalf : (t / 2 : ℝ≥0) + (t / 2 : ℝ≥0) = t := by
              apply NNReal.coe_injective
              push_cast
              ring
            calc
              ⟪v, S.evolve (t / 2) (S.evolve (t / 2) v)⟫_ℂ
                  = ⟪v, (S.evolve (t / 2 + t / 2)) v⟫_ℂ := by
                      rw [S.evolve_add]
                      rfl
              _ = ⟪v, S.evolve t v⟫_ℂ := by rw [hhalf]
  have hsq : ‖S.evolve (t / 2) v‖ ^ 2 =
      Complex.re ⟪S.evolve (t / 2) v, S.evolve (t / 2) v⟫_ℂ :=
    (inner_self_eq_norm_sq (𝕜 := ℂ) (x := S.evolve (t / 2) v)).symm
  rw [hsq, hinner]

/-- Halving step: `g(s/2) ≤ ‖v‖ sqrt(g(s))` where `g(t)=Re⟪v,U t v⟫`. -/
lemma diag_half_le {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (v : H) (s : ℝ≥0) :
    Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ ≤
      ‖v‖ * Real.sqrt (Complex.re ⟪v, S.evolve s v⟫_ℂ) := by
  have h1 : Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ ≤
      ‖v‖ * ‖S.evolve (s / 2) v‖ := by
    calc
      Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ
          ≤ ‖⟪v, S.evolve (s / 2) v⟫_ℂ‖ := Complex.re_le_norm _
      _ ≤ ‖v‖ * ‖S.evolve (s / 2) v‖ := norm_inner_le_norm v _
  have hsqrt : Real.sqrt (Complex.re ⟪v, S.evolve s v⟫_ℂ) =
      ‖S.evolve (s / 2) v‖ := by
    rw [← norm_sq_evolve_eq_re S v s]
    exact Real.sqrt_sq (norm_nonneg _)
  rwa [hsqrt]

/-- If the diagonal form at time `s` obeys a normalized rate-`m` bound, then
so does the diagonal form at time `s/2`. -/
lemma diag_half_bound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : PosContractionSemigroup H) (v : H) {m : ℝ}
    (s : ℝ≥0) (h : Complex.re ⟪v, S.evolve s v⟫_ℂ ≤
      Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2) :
    Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ ≤
      Real.exp (-m * ((s / 2 : ℝ≥0) : ℝ)) * ‖v‖ ^ 2 := by
  have hhalf := diag_half_le S v s
  have hsqrt_le : Real.sqrt (Complex.re ⟪v, S.evolve s v⟫_ℂ) ≤
      Real.sqrt (Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2) :=
    Real.sqrt_le_sqrt h
  have hrhs_sqrt : Real.sqrt (Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2) =
      Real.exp (-m * (s : ℝ) / 2) * ‖v‖ := by
    have hsqeq : Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2 =
        (Real.exp (-m * (s : ℝ) / 2) * ‖v‖) ^ 2 := by
      have hexp : Real.exp (-m * (s : ℝ)) =
          Real.exp (-m * (s : ℝ) / 2) ^ 2 := by
        rw [sq, ← Real.exp_add]
        congr 1
        ring
      calc
        Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2
            = (Real.exp (-m * (s : ℝ) / 2) ^ 2) * ‖v‖ ^ 2 := by rw [hexp]
        _ = (Real.exp (-m * (s : ℝ) / 2) * ‖v‖) ^ 2 := by rw [mul_pow]
    rw [hsqeq]
    exact Real.sqrt_sq (mul_nonneg (le_of_lt (Real.exp_pos _)) (norm_nonneg v))
  have hbound : Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ ≤
      Real.exp (-m * ((s : ℝ) / 2)) * ‖v‖ ^ 2 := by
    calc
      Complex.re ⟪v, S.evolve (s / 2) v⟫_ℂ
          ≤ ‖v‖ * Real.sqrt (Complex.re ⟪v, S.evolve s v⟫_ℂ) := hhalf
      _ ≤ ‖v‖ * (Real.exp (-m * (s : ℝ) / 2) * ‖v‖) := by
            apply mul_le_mul_of_nonneg_left _ (norm_nonneg v)
            rw [← hrhs_sqrt]
            exact hsqrt_le
      _ = Real.exp (-m * ((s : ℝ) / 2)) * ‖v‖ ^ 2 := by ring
  have hs2 : ((s / 2 : ℝ≥0) : ℝ) = (s : ℝ) / 2 := by
    push_cast
    ring
  rwa [hs2]

/-- `k ≤ 2^k` for natural numbers (used for choosing large dyadic multiples). -/
lemma nat_le_two_pow : ∀ k : ℕ, k ≤ 2 ^ k
  | 0 => by norm_num
  | k + 1 => by
      have ih := nat_le_two_pow k
      have h1 : (1 : ℕ) ≤ 2 ^ k := Nat.one_le_two_pow
      calc
        k + 1 ≤ 2 ^ k + 1 := by omega
        _ ≤ 2 ^ k + 2 ^ k := by omega
        _ = 2 ^ (k + 1) := by ring

/-- **Constant-prefactor removal at any strictly smaller rate.**  If
`g(t) ≤ C exp(-m t) ‖v‖²` at dyadic times, then for every `0 < m' < m`,
`g(t) ≤ exp(-m' t) ‖v‖²` at all dyadic times.  Proof by halving from a
sufficiently large dyadic multiple of `t`. -/
lemma normalized_dyadic_bound_of_const
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (S : PosContractionSemigroup H) (v : H) {a0 m C : ℝ}
    (_hm : 0 < m) (_hC : 0 ≤ C)
    (hbound : ∀ t : ℝ≥0, DyadicMultiple a0 (t : ℝ) →
      Complex.re ⟪v, S.evolve t v⟫_ℂ ≤ C * Real.exp (-m * (t : ℝ)) * ‖v‖ ^ 2)
    {m' : ℝ} (_hm' : 0 < m') (hlt : m' < m) :
    ∀ t : ℝ≥0, DyadicMultiple a0 (t : ℝ) →
      Complex.re ⟪v, S.evolve t v⟫_ℂ ≤ Real.exp (-m' * (t : ℝ)) * ‖v‖ ^ 2 := by
  have hmpos : 0 < m - m' := sub_pos.mpr hlt
  let t0 : ℝ := if C ≤ 1 then 0 else Real.log C / (m - m')
  have ht0_nonneg : 0 ≤ t0 := by
    dsimp [t0]
    split_ifs with hC1
    · exact le_refl 0
    · have hClog : 0 < Real.log C := Real.log_pos (lt_of_not_ge hC1)
      positivity
  have hlarge : ∀ s : ℝ≥0, t0 ≤ (s : ℝ) →
      C * Real.exp (-m * (s : ℝ)) * ‖v‖ ^ 2 ≤
        Real.exp (-m' * (s : ℝ)) * ‖v‖ ^ 2 := by
    intro s hs
    have hs_nonneg : 0 ≤ (s : ℝ) := s.property
    have hcoef : C * Real.exp (-m * (s : ℝ)) ≤ Real.exp (-m' * (s : ℝ)) := by
      by_cases hC1 : C ≤ 1
      · have hstep1 : C * Real.exp (-m * (s : ℝ)) ≤ Real.exp (-m * (s : ℝ)) := by
          simpa using mul_le_mul_of_nonneg_right hC1 (le_of_lt (Real.exp_pos _))
        have hstep2 : Real.exp (-m * (s : ℝ)) ≤ Real.exp (-m' * (s : ℝ)) := by
          apply Real.exp_le_exp.mpr
          nlinarith [hs_nonneg, hlt]
        exact le_trans hstep1 hstep2
      · have hCgt : 1 < C := lt_of_not_ge hC1
        have hCpos : 0 < C := lt_trans zero_lt_one hCgt
        have ht0_eq : t0 = Real.log C / (m - m') := by
          simp [t0, hC1]
        have hdiv : Real.log C / (m - m') ≤ (s : ℝ) := by
          rw [← ht0_eq]
          exact hs
        have hlog_le : Real.log C ≤ (m - m') * (s : ℝ) := by
          rw [div_le_iff₀ hmpos] at hdiv
          nlinarith [hdiv]
        have hC_le_exp : C ≤ Real.exp ((m - m') * (s : ℝ)) :=
          (Real.log_le_iff_le_exp hCpos).mp hlog_le
        have hmul := mul_le_mul_of_nonneg_right hC_le_exp
          (le_of_lt (Real.exp_pos (-m * (s : ℝ))))
        have hexp_eq : Real.exp ((m - m') * (s : ℝ)) * Real.exp (-m * (s : ℝ)) =
            Real.exp (-m' * (s : ℝ)) := by
          rw [← Real.exp_add]
          congr 1
          ring
        rwa [hexp_eq] at hmul
    exact mul_le_mul_of_nonneg_right hcoef (sq_nonneg ‖v‖)
  have hind : ∀ (j : ℕ) (s : ℝ≥0), DyadicMultiple a0 (s : ℝ) →
      t0 ≤ (2 : ℝ) ^ j * (s : ℝ) →
      Complex.re ⟪v, S.evolve s v⟫_ℂ ≤ Real.exp (-m' * (s : ℝ)) * ‖v‖ ^ 2 := by
    intro j
    induction j with
    | zero =>
        intro s hs hlarge_s
        have hb := hbound s hs
        have hle := hlarge s (by simpa using hlarge_s)
        exact le_trans hb hle
    | succ j ih =>
        intro s hs hlarge_s
        let s2 : ℝ≥0 := 2 * s
        have hs2_coe : (s2 : ℝ) = 2 * (s : ℝ) := by
          simp [s2]
        have hs2_dy : DyadicMultiple a0 (s2 : ℝ) := by
          obtain ⟨p, k, hk⟩ := hs
          refine ⟨p * 2, k, ?_⟩
          rw [hs2_coe, hk]
          push_cast
          ring
        have harg : t0 ≤ (2 : ℝ) ^ j * (s2 : ℝ) := by
          rw [hs2_coe]
          have hpow : (2 : ℝ) ^ (j + 1) * (s : ℝ) =
              (2 : ℝ) ^ j * (2 * (s : ℝ)) := by
            rw [pow_succ]
            ring
          rwa [hpow] at hlarge_s
        have hbig := ih s2 hs2_dy harg
        have hs_eq : s2 / 2 = s := by
          apply NNReal.coe_injective
          push_cast
          rw [hs2_coe]
          ring
        have hhalf := diag_half_bound S v s2 hbig
        simpa [hs_eq] using hhalf
  intro t ht
  by_cases ht0 : (t : ℝ) = 0
  · have ht_nn : t = 0 := by
      apply NNReal.coe_injective
      simpa using ht0
    subst ht_nn
    have h0 : Complex.re ⟪v, S.evolve 0 v⟫_ℂ = ‖v‖ ^ 2 := by
      rw [S.evolve_zero]
      simpa using (inner_self_eq_norm_sq (𝕜 := ℂ) (x := v))
    rw [h0]
    simp
  · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property (Ne.symm ht0)
    obtain ⟨N, hN⟩ := exists_nat_gt (t0 / (t : ℝ))
    have hNt : t0 < (N : ℝ) * (t : ℝ) := (div_lt_iff₀ htpos).mp hN
    have hpow_ge : (N : ℝ) ≤ (2 : ℝ) ^ N := by
      exact_mod_cast nat_le_two_pow N
    have ht0_le : t0 ≤ (2 : ℝ) ^ N * (t : ℝ) := by
      have h1 : (N : ℝ) * (t : ℝ) ≤ (2 : ℝ) ^ N * (t : ℝ) :=
        mul_le_mul_of_nonneg_right hpow_ge (le_of_lt htpos)
      linarith
    exact hind N t ht ht0_le

/-! ## Polynomial-prefactor limit datum and spectral gap -/

/-- Def.-44 continuum-limit data with the polynomial-exponential centered
two-point bound produced by the canonical smeared-field Riemann sum
(report Theorem A, Steps 2-3).  The bound field is the sole analytic input. -/
structure PolyDecayData where
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  a0 : ℝ
  ha0 : 0 < a0
  m : ℝ
  hm : 0 < m
  C : Test → ℝ
  hC : ∀ f : Test, 0 ≤ C f
  bound : ∀ (f : Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    Complex.re ⟪centered Ω (ψ f), semigroup.evolve t (centered Ω (ψ f))⟫_ℂ ≤
      C f * (1 + (t : ℝ)) * Real.exp (-m * (t : ℝ)) *
        ‖centered Ω (ψ f)‖ ^ 2

namespace PolyDecayData

variable (P : PolyDecayData)

local instance : NormedAddCommGroup P.H := P.normedAddCommGroup
local instance : InnerProductSpace ℂ P.H := P.innerProductSpace
local instance : CompleteSpace P.H := P.completeSpace
local instance : AddCommGroup P.Test := P.addCommGroupTest
local instance : Module ℂ P.Test := P.moduleTest

/-- Polynomial bound at any strictly smaller rate `r < P.m`, normalized by
`‖centered Ω (ψ f)‖²`. -/
lemma normalized_bound_at {r : ℝ} (hr : 0 < r) (hlt : r < P.m)
    (f : P.Test) (t : ℝ≥0) (ht : DyadicMultiple P.a0 (t : ℝ)) :
    Complex.re ⟪centered P.Ω (P.ψ f),
        P.semigroup.evolve t (centered P.Ω (P.ψ f))⟫_ℂ ≤
      Real.exp (-r * (t : ℝ)) * ‖centered P.Ω (P.ψ f)‖ ^ 2 := by
  let v : P.H := centered P.Ω (P.ψ f)
  let η : ℝ := (P.m - r) / 2
  have hηpos : 0 < η := by dsimp [η]; linarith
  have hηlt : η < P.m := by dsimp [η]; linarith
  have hbound_all : ∀ s : ℝ≥0, DyadicMultiple P.a0 (s : ℝ) →
      Complex.re ⟪v, P.semigroup.evolve s v⟫_ℂ ≤
        (P.C f * (1 + 1 / η)) * Real.exp (-(P.m - η) * (s : ℝ)) * ‖v‖ ^ 2 := by
    intro s hs
    have hbase_s : Complex.re ⟪v, P.semigroup.evolve s v⟫_ℂ ≤
        P.C f * (1 + (s : ℝ)) * Real.exp (-P.m * (s : ℝ)) * ‖v‖ ^ 2 :=
      P.bound f s hs
    have hpoly_s := poly_exp_absorb hηpos hηlt s.property
    calc
      Complex.re ⟪v, P.semigroup.evolve s v⟫_ℂ
          ≤ P.C f * (1 + (s : ℝ)) * Real.exp (-P.m * (s : ℝ)) * ‖v‖ ^ 2 := hbase_s
      _ = P.C f * ((1 + (s : ℝ)) * Real.exp (-P.m * (s : ℝ))) * ‖v‖ ^ 2 := by ring
      _ ≤ P.C f * ((1 + 1 / η) * Real.exp (-(P.m - η) * (s : ℝ))) * ‖v‖ ^ 2 := by
            have hC_nonneg : 0 ≤ P.C f := P.hC f
            have hnorm_sq_nonneg : 0 ≤ ‖v‖ ^ 2 := sq_nonneg _
            exact mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_left hpoly_s hC_nonneg) hnorm_sq_nonneg
      _ = (P.C f * (1 + 1 / η)) * Real.exp (-(P.m - η) * (s : ℝ)) * ‖v‖ ^ 2 := by ring
  have hC0 : 0 ≤ P.C f * (1 + 1 / η) :=
    mul_nonneg (P.hC f) (by positivity)
  have hsrc : 0 < P.m - η := by dsimp [η]; linarith
  have hlt2 : r < P.m - η := by dsimp [η]; linarith
  exact normalized_dyadic_bound_of_const P.semigroup v hsrc hC0 hbound_all hr hlt2 t ht

/-- View `P` as a W2A `SpectralLimitData` at any strictly smaller rate
`r < P.m`.  The `(1+t)` prefactor is absorbed into `exp(-(P.m-r)t/2)`, and
the remaining constant prefactor is removed by `normalized_dyadic_bound_of_const`. -/
noncomputable def toSpectralLimitDataAt {r : ℝ} (hr : 0 < r) (hlt : r < P.m) :
    SpectralLimitData where
  H := P.H
  normedAddCommGroup := P.normedAddCommGroup
  innerProductSpace := P.innerProductSpace
  completeSpace := P.completeSpace
  semigroup := P.semigroup
  Ω := P.Ω
  Ω_norm := P.Ω_norm
  Ω_fixed := P.Ω_fixed
  Test := P.Test
  addCommGroupTest := P.addCommGroupTest
  moduleTest := P.moduleTest
  ψ := P.ψ
  ψ_dense := P.ψ_dense
  a0 := P.a0
  ha0 := P.ha0
  m := r
  hm := hr
  bound := by
    intro f t ht
    exact P.normalized_bound_at hr hlt f t ht

/-- Contraction on `Ω⊥` at every rate `r < P.m`, via
`YM.W2A.spectral_gap_of_dyadic_bound`. -/
theorem contraction_of_lt {r : ℝ} (hr : 0 < r) (hlt : r < P.m) :
    ∀ v : P.H, v ∈ (Submodule.span ℂ {P.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖P.semigroup.evolve τ v‖ ≤ Real.exp (-r * (τ : ℝ)) * ‖v‖ := by
  have hgap := spectral_gap_of_dyadic_bound (P.toSpectralLimitDataAt hr hlt)
  intro v hv τ
  exact hgap.2.1 v hv τ

/-- Contraction on `Ω⊥` at the exact rate `P.m`, by passing to the limit in
`contraction_of_lt` along `r_n = P.m - P.m/(n+2) ↑ P.m`. -/
theorem contraction_at_m :
    ∀ v : P.H, v ∈ (Submodule.span ℂ {P.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖P.semigroup.evolve τ v‖ ≤ Real.exp (-P.m * (τ : ℝ)) * ‖v‖ := by
  intro v hv τ
  have hrpos : ∀ n : ℕ, 0 < P.m - P.m / ((n : ℝ) + 2) := by
    intro n
    have hden : (1 : ℝ) < (n : ℝ) + 2 := by
      have hn : (0 : ℝ) ≤ (n : ℝ) := by positivity
      linarith
    have hdivlt : P.m / ((n : ℝ) + 2) < P.m :=
      div_lt_self P.hm hden
    linarith
  have hrlt : ∀ n : ℕ, P.m - P.m / ((n : ℝ) + 2) < P.m := by
    intro n
    have hdivpos : 0 < P.m / ((n : ℝ) + 2) :=
      div_pos P.hm (by positivity)
    linarith
  have hbound_n : ∀ n : ℕ,
      ‖P.semigroup.evolve τ v‖ ≤
        Real.exp (-(P.m - P.m / ((n : ℝ) + 2)) * (τ : ℝ)) * ‖v‖ :=
    fun n => P.contraction_of_lt (hrpos n) (hrlt n) v hv τ
  have hzero : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) := by
    have hbase : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat
    have hcomp := hbase.comp (tendsto_add_atTop_nat 1)
    have hfun : (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 2)) =
        fun n => (1 : ℝ) / (((n + 1 : ℕ) : ℝ) + 1) := by
      funext n
      push_cast
      ring
    rw [hfun]
    exact hcomp
  have harg : Tendsto
      (fun n : ℕ => -(P.m - P.m / ((n : ℝ) + 2)) * (τ : ℝ))
      atTop (𝓝 (-P.m * (τ : ℝ))) := by
    have hmul : Tendsto (fun n : ℕ => P.m * ((1 : ℝ) / ((n : ℝ) + 2)))
        atTop (𝓝 0) := by
      simpa using Tendsto.const_mul P.m hzero
    have hinner : Tendsto (fun n : ℕ => P.m - P.m * ((1 : ℝ) / ((n : ℝ) + 2)))
        atTop (𝓝 P.m) := by
      simpa using Tendsto.const_sub P.m hmul
    have h1 : Tendsto (fun n : ℕ => -(P.m - P.m * ((1 : ℝ) / ((n : ℝ) + 2))))
        atTop (𝓝 (-P.m)) := hinner.neg
    have h2 := h1.mul_const (τ : ℝ)
    have hfun : (fun n : ℕ => -(P.m - P.m / ((n : ℝ) + 2)) * (τ : ℝ)) =
        fun (n : ℕ) => -(P.m - P.m * ((1 : ℝ) / ((n : ℝ) + 2))) * (τ : ℝ) := by
      funext n
      rw [div_eq_mul_one_div]
    rw [hfun]
    simpa using h2
  have hlim : Tendsto
      (fun n : ℕ => Real.exp (-(P.m - P.m / ((n : ℝ) + 2)) * (τ : ℝ)) * ‖v‖)
      atTop (𝓝 (Real.exp (-P.m * (τ : ℝ)) * ‖v‖)) :=
    ((Real.continuous_exp.tendsto (-P.m * (τ : ℝ))).comp harg).mul_const ‖v‖
  exact ge_of_tendsto hlim (Eventually.of_forall hbound_n)

/-- Every globally fixed vector lies in `ℂΩ`. -/
theorem fixed_mem_span :
    ∀ v : P.H, (∀ τ : ℝ≥0, P.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {P.Ω} := by
  intro v hv
  have hrmid : 0 < P.m / 2 := div_pos P.hm (by norm_num)
  have hlt : P.m / 2 < P.m := by linarith [P.hm]
  have hgap := spectral_gap_of_dyadic_bound
    (P.toSpectralLimitDataAt hrmid hlt)
  exact hgap.2.2 v hv

/-- Spectral gap at the exact rate `P.m` with simple zero. -/
def HasGapAndSimpleZero (P : PolyDecayData) : Prop :=
  letI := P.normedAddCommGroup
  letI := P.innerProductSpace
  letI := P.completeSpace
  0 < P.m ∧
  (∀ v : P.H, v ∈ (Submodule.span ℂ {P.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖P.semigroup.evolve τ v‖ ≤ Real.exp (-P.m * (τ : ℝ)) * ‖v‖) ∧
  (∀ v : P.H, (∀ τ : ℝ≥0, P.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {P.Ω})

theorem hasGapAndSimpleZero_of_poly : P.HasGapAndSimpleZero :=
  ⟨P.hm, P.contraction_at_m, P.fixed_mem_span⟩

/-- Exact-rate `SpectralLimitData`, for the W4B covariance-decay bridge. -/
noncomputable def toSpectralLimitData : SpectralLimitData where
  H := P.H
  normedAddCommGroup := P.normedAddCommGroup
  innerProductSpace := P.innerProductSpace
  completeSpace := P.completeSpace
  semigroup := P.semigroup
  Ω := P.Ω
  Ω_norm := P.Ω_norm
  Ω_fixed := P.Ω_fixed
  Test := P.Test
  addCommGroupTest := P.addCommGroupTest
  moduleTest := P.moduleTest
  ψ := P.ψ
  ψ_dense := P.ψ_dense
  a0 := P.a0
  ha0 := P.ha0
  m := P.m
  hm := P.hm
  bound := by
    intro f t _ht
    let v : P.H := centered P.Ω (P.ψ f)
    have hv : v ∈ (Submodule.span ℂ {P.Ω})ᗮ :=
      centered_mem_orthogonal (Ω := P.Ω) (x := P.ψ f) P.Ω_norm
    have hcontr := P.contraction_at_m v hv t
    have h1 : Complex.re ⟪v, P.semigroup.evolve t v⟫_ℂ ≤
        ‖v‖ * ‖P.semigroup.evolve t v‖ := by
      calc
        Complex.re ⟪v, P.semigroup.evolve t v⟫_ℂ
            ≤ ‖⟪v, P.semigroup.evolve t v⟫_ℂ‖ := Complex.re_le_norm _
        _ ≤ ‖v‖ * ‖P.semigroup.evolve t v‖ := norm_inner_le_norm v _
    have h2 : ‖v‖ * ‖P.semigroup.evolve t v‖ ≤
        ‖v‖ * (Real.exp (-P.m * (t : ℝ)) * ‖v‖) :=
      mul_le_mul_of_nonneg_left hcontr (norm_nonneg v)
    calc
      Complex.re ⟪v, P.semigroup.evolve t v⟫_ℂ
          ≤ ‖v‖ * ‖P.semigroup.evolve t v‖ := h1
      _ ≤ ‖v‖ * (Real.exp (-P.m * (t : ℝ)) * ‖v‖) := h2
      _ = Real.exp (-P.m * (t : ℝ)) * ‖v‖ ^ 2 := by ring

/-- **Covariance decay** for centered limit fields, reusing
`YM.W4B.covariance_decay_of_dyadic_bound`. -/
theorem covariance_decay_of_poly (f g : P.Test) (n : ℕ) :
    ‖⟪centered P.Ω (P.ψ f),
        P.semigroup.evolve (n : ℝ≥0) (centered P.Ω (P.ψ g))⟫_ℂ‖ ≤
      Real.exp (-P.m * (n : ℝ)) * ‖centered P.Ω (P.ψ f)‖ *
        ‖centered P.Ω (P.ψ g)‖ := by
  have hf_mem : centered P.Ω (P.ψ f) ∈ (Submodule.span ℂ {P.Ω})ᗮ :=
    centered_mem_orthogonal (Ω := P.Ω) (x := P.ψ f) P.Ω_norm
  have hg_mem : centered P.Ω (P.ψ g) ∈ (Submodule.span ℂ {P.Ω})ᗮ :=
    centered_mem_orthogonal (Ω := P.Ω) (x := P.ψ g) P.Ω_norm
  have hf : ⟪P.Ω, centered P.Ω (P.ψ f)⟫_ℂ = 0 :=
    (mem_orthogonal_span_singleton P.Ω _).mp hf_mem
  have hg : ⟪P.Ω, centered P.Ω (P.ψ g)⟫_ℂ = 0 :=
    (mem_orthogonal_span_singleton P.Ω _).mp hg_mem
  have h := YM.W4B.covariance_decay_of_dyadic_bound P.toSpectralLimitData hf hg n
  exact h

/-- Nontriviality of the limit: `Ω` does not span the Hilbert space. -/
def Nontrivial (P : PolyDecayData) : Prop :=
  letI := P.normedAddCommGroup
  letI := P.innerProductSpace
  ∃ v : P.H, v ∉ Submodule.span ℂ {P.Ω}

theorem exists_nonzero_orthogonal_of_nontrivial (hnt : P.Nontrivial) :
    ∃ v : P.H, v ∈ (Submodule.span ℂ {P.Ω})ᗮ ∧ v ≠ 0 := by
  obtain ⟨v, hv⟩ := hnt
  exact exists_nonzero_orthogonal_of_not_mem_span P.Ω_norm hv

/-- Semigroup mass-gap witness at exact rate `P.m`. -/
def HasMassGapWitness (P : PolyDecayData) : Prop :=
  letI := P.normedAddCommGroup
  letI := P.innerProductSpace
  letI := P.completeSpace
  0 < P.m ∧ ∃ v : P.H, v ≠ 0 ∧
    (∀ τ : ℝ≥0, 0 < τ → ‖P.semigroup.evolve τ v‖ < ‖v‖) ∧
    (∀ τ : ℝ≥0, ‖P.semigroup.evolve τ v‖ ≤
      Real.exp (-P.m * (τ : ℝ)) * ‖v‖)

theorem mass_gap_of_nontrivial (hnt : P.Nontrivial) : P.HasMassGapWitness := by
  have hgap := P.hasGapAndSimpleZero_of_poly
  obtain ⟨hm, hcontract, _⟩ := hgap
  obtain ⟨v, hv_orth, hv_ne⟩ := P.exists_nonzero_orthogonal_of_nontrivial hnt
  refine ⟨hm, v, hv_ne, ?_, hcontract v hv_orth⟩
  intro τ hτ
  have hle := hcontract v hv_orth τ
  have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv_ne
  have hexp_lt : Real.exp (-P.m * (τ : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hτpos : (0 : ℝ) < (τ : ℝ) := by exact_mod_cast hτ
    nlinarith [P.hm]
  nlinarith [hle, hexp_lt, hpos]

end PolyDecayData

end YM.W15A
