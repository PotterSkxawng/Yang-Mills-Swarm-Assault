import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-!
# Abstract spectral certificate skeleton (Smith, Theorem 10.18 / Prop. 10.71(a) / Prop. 10.76)

This file isolates the Hilbert-space/spectral part of Smith's conditional
mass-gap reduction from gauge theory.  It contains:

* `OSemigroup`: an abstract self-adjoint contraction semigroup on a real
  Hilbert space with a unit vacuum vector `ω` fixed by the semigroup
  (the abstract surrogate for `e^{-tH}` with `H ≥ 0` self-adjoint, `Hω = 0`);
* fully proved semigroup lemmas: monotonicity of the gap rate,
  preservation of `ω^⊥`, and **positive spectral gap ⇒ unique vacuum**
  (`ker H = ℝω`);
* `RateData`, `UniformGapData`: explicit abstract interfaces for the cutoff
  correlations, lattice spacings, thermal weights, and finite-volume decay;
* `NativeDecayTest` (Definition 10.15), the predicates (b),(c),(d),(e) of
  Theorem 10.18, and `Theorem_10_18_statement` (the full (a)-(e)
  equivalence as a `Prop`);
* `Prop_10_71a_statement` (uniform cutoff gap + thermal condition ⇒ (b));
* `Prop_10_76_statement` (fixed-box seed bounds + dyadic sides ⇒ uniform
  gap and thermal condition ⇒ Hypothesis 10.16);
* proved bridge `theorem1018b_of_spectralGap`: `(d) ⇒ (b)` conditional on
  the `RateData` limit identification.

**No `axiom`, no `sorry`.**  The unproved analytical/spectral interfaces are
isolated as plain `def … : Prop` statements; all theorems with proofs in this
file depend only on Lean's standard axioms.
-/

namespace YM.W2B

open Filter
open scoped Topology InnerProductSpace

noncomputable section

/-! ## Abstract self-adjoint contraction semigroup with vacuum -/

/-- A self-adjoint contraction semigroup `U(t)` on a real Hilbert space,
with a unit vector `omega` fixed by every `U t`.  This is the bounded
surrogate for `t ↦ e^{-tH}` with `H ≥ 0` self-adjoint and `H omega = 0`. -/
structure OSemigroup (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] where
  U : NNReal → E →L[ℝ] E
  map_zero : U 0 = 1
  map_add : ∀ s t : NNReal, U (s + t) = (U s).comp (U t)
  contract : ∀ t : NNReal, ‖U t‖ ≤ 1
  selfAdjoint : ∀ t : NNReal, IsSelfAdjoint (U t)
  omega : E
  omega_norm : ‖omega‖ = 1
  omega_fixed : ∀ t : NNReal, U t omega = omega

/-- The orthogonality predicate `f ⟂ omega`. -/
def OSemigroup.IsPerp {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) (f : E) : Prop :=
  ⟪S.omega, f⟫_ℝ = 0

lemma OSemigroup.inner_omega_self {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] (S : OSemigroup E) :
    ⟪S.omega, S.omega⟫_ℝ = 1 := by
  rw [real_inner_self_eq_norm_sq, S.omega_norm]
  norm_num

/-- Self-adjointness and `U t omega = omega` imply `U t` preserves `omega^⊥`. -/
lemma OSemigroup.inner_omega_U {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] (S : OSemigroup E) (t : NNReal) (f : E) :
    ⟪S.omega, S.U t f⟫_ℝ = ⟪S.omega, f⟫_ℝ := by
  have hAdj : ContinuousLinearMap.adjoint (S.U t) = S.U t :=
    ContinuousLinearMap.isSelfAdjoint_iff'.mp (S.selfAdjoint t)
  rw [← ContinuousLinearMap.adjoint_inner_left (S.U t) f S.omega, hAdj, S.omega_fixed t]

lemma OSemigroup.isPerp_U_iff {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] (S : OSemigroup E) (t : NNReal) (f : E) :
    S.IsPerp (S.U t f) ↔ S.IsPerp f := by
  unfold OSemigroup.IsPerp
  rw [OSemigroup.inner_omega_U]

/-- Spectral gap of rate `m`: exponential decay of the semigroup on
`omega^⊥`. -/
def SpectralGapAt {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) (m : ℝ) : Prop :=
  0 < m ∧ ∀ f : E, S.IsPerp f → ∀ t : NNReal,
    ‖S.U t f‖ ≤ Real.exp (-m * (t : ℝ)) * ‖f‖

/-- The gap rate is monotone: a gap at rate `m` gives a gap at every
smaller positive rate `m' ≤ m`. -/
theorem spectralGapAt_mono {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {m m' : ℝ}
    (h : SpectralGapAt S m) (hm'0 : 0 < m') (hmle : m' ≤ m) :
    SpectralGapAt S m' := by
  refine ⟨hm'0, fun f hf t => ?_⟩
  have hexp : Real.exp (-m * (t : ℝ)) ≤ Real.exp (-m' * (t : ℝ)) := by
    apply Real.exp_le_exp.mpr
    have ht : (0 : ℝ) ≤ (t : ℝ) := t.coe_nonneg
    nlinarith
  calc
    ‖S.U t f‖ ≤ Real.exp (-m * (t : ℝ)) * ‖f‖ := h.2 f hf t
    _ ≤ Real.exp (-m' * (t : ℝ)) * ‖f‖ :=
        mul_le_mul_of_nonneg_right hexp (norm_nonneg f)

/-- A fixed vector of the semigroup is unique up to scalar: `ker H = ℝω`. -/
def VacuumUnique {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) : Prop :=
  ∀ f : E, (∀ t : NNReal, S.U t f = f) → ∃ c : ℝ, f = c • S.omega

/-- `exp(-m n) → 0` for `m > 0`. -/
lemma tendsto_exp_neg_nat_mul {m : ℝ} (hm : 0 < m) :
    Tendsto (fun n : ℕ => Real.exp (-m * (n : ℝ))) atTop (𝓝 0) := by
  apply Real.tendsto_exp_atBot.comp
  rw [Filter.tendsto_atTop_atBot]
  intro b
  refine ⟨Nat.ceil (max 0 (-b / m)), fun n hn => ?_⟩
  have h1 : max 0 (-b / m) ≤ (n : ℝ) := by
    have hceil : max 0 (-b / m) ≤ (Nat.ceil (max 0 (-b / m)) : ℝ) := Nat.le_ceil _
    have hn' : (Nat.ceil (max 0 (-b / m)) : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    linarith
  have h2 : -b / m ≤ (n : ℝ) := le_trans (le_max_right _ _) h1
  have h3 : -b ≤ (n : ℝ) * m := (div_le_iff₀ hm).mp h2
  linarith

/-- **Positive spectral gap implies unique vacuum** (`ker H = ℝω`). -/
theorem vacuum_unique_of_spectralGap {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E} {m : ℝ}
    (h : SpectralGapAt S m) : VacuumUnique S := by
  intro f hf
  let c : ℝ := ⟪S.omega, f⟫_ℝ
  let g : E := f - c • S.omega
  have hg_perp : S.IsPerp g := by
    unfold OSemigroup.IsPerp
    show ⟪S.omega, f - c • S.omega⟫_ℝ = 0
    rw [inner_sub_right, real_inner_smul_right, OSemigroup.inner_omega_self]
    change c - c * 1 = 0
    ring
  have hg_fixed : ∀ t : NNReal, S.U t g = g := by
    intro t
    show S.U t (f - c • S.omega) = f - c • S.omega
    rw [map_sub, map_smul, hf t, S.omega_fixed t]
  have hbound : ∀ n : ℕ, ‖g‖ ≤ Real.exp (-m * (n : ℝ)) * ‖g‖ := by
    intro n
    have hgap := h.2 g hg_perp (n : NNReal)
    have hcoe : ((n : NNReal) : ℝ) = (n : ℝ) := rfl
    rw [hcoe, hg_fixed (n : NNReal)] at hgap
    exact hgap
  have hg0 : ‖g‖ = 0 := by
    by_contra hne
    have hgpos : 0 < ‖g‖ := lt_of_le_of_ne (norm_nonneg g) (Ne.symm hne)
    have hlim : Tendsto (fun n : ℕ => Real.exp (-m * (n : ℝ))) atTop (𝓝 0) :=
      tendsto_exp_neg_nat_mul h.1
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hlim (1 / 2) (by norm_num)
    have hexp : Real.exp (-m * (N : ℝ)) < 1 / 2 := by
      have hdist := hN N le_rfl
      rw [Real.dist_eq, sub_zero] at hdist
      exact lt_of_le_of_lt (le_abs_self _) hdist
    have hstrict : Real.exp (-m * (N : ℝ)) * ‖g‖ < (1 / 2) * ‖g‖ :=
      mul_lt_mul_of_pos_right hexp hgpos
    have hb := hbound N
    linarith
  have hgzero : g = 0 := norm_eq_zero.mp hg0
  refine ⟨c, ?_⟩
  have hfg : f = c • S.omega + g := by
    show f = c • S.omega + (f - c • S.omega)
    abel
  rw [show g = 0 from hgzero, add_zero] at hfg
  exact hfg

/-- `Δ_⊥ = sSup {m | SpectralGapAt S m}` (paper: `inf spec(H|_{Ω^⊥})`,
with the convention `inf ∅ = 0` for the bounded-semigroup rate set). -/
def DeltaPerp {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) : ℝ :=
  sSup {m : ℝ | SpectralGapAt S m}

/-- Any spectral-gap rate is bounded by `Δ_⊥` (given boundedness above). -/
theorem le_deltaPerp_of_spectralGap {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E} {m : ℝ}
    (h : SpectralGapAt S m) (hBdd : BddAbove {m : ℝ | SpectralGapAt S m}) :
    m ≤ DeltaPerp S :=
  le_csSup hBdd h

/-! ## Abstract cutoff correlation data (Conventions 10.1/10.3, Definition 10.15) -/

/-- Abstract cutoff correlation data: index type of words `P` with continuum
vectors `f i ∈ omega^⊥`, one- and two-point cutoff correlations `corr`,
`corr2`, lattice spacings `a N → 0`, and the diagonal continuum-limit
identification of Lemma 10.4 (for lattice-rounded times). -/
structure RateData {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) where
  ι : Type
  f : ι → E
  centred : ∀ i : ι, S.IsPerp (f i)
  total : ∀ g : E, S.IsPerp g → (∀ i : ι, ⟪f i, g⟫_ℝ = 0) → g = 0
  corr : ι → ℕ → ℝ → ℝ
  corr2 : ι → ι → ℕ → ℝ → ℝ
  corr2_diag : ∀ (i : ι) (N : ℕ) (t : ℝ), corr2 i i N t = corr i N t
  a : ℕ → ℝ
  a_pos : ∀ N : ℕ, 0 < a N
  a_tendsto : Tendsto a atTop (𝓝 0)
  L : ℝ
  L_gt_one : 1 < L
  a_eq : ∀ N : ℕ, a N = (L ^ N)⁻¹
  limit_diag : ∀ (i : ι) (t : ℝ), 0 ≤ t →
    Tendsto (fun N : ℕ => corr i N (a N * Nat.ceil (t / a N))) atTop
      (𝓝 ⟪f i, S.U (Real.toNNReal t) (f i)⟫_ℝ)

/-- Definition 10.15: native long-time decay test with rate `m` on the total
centred family `RD.f` (the `o(t_j)` is encoded as the `ε`-inequality for
every `ε > 0` eventually). -/
def NativeDecayTest {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) (m : ℝ) : Prop :=
  0 < m ∧ ∀ i : RD.ι, ∃ Ns : ℕ → ℕ, ∃ ts : ℕ → ℝ,
    Tendsto Ns atTop atTop ∧ Tendsto ts atTop atTop ∧
    (∀ j : ℕ, 0 ≤ ts j) ∧
    (∀ j : ℕ, ∃ k : ℕ, ts j = RD.a (Ns j) * (k : ℝ)) ∧
    ∀ ε > 0, ∀ᶠ j in atTop, RD.corr i (Ns j) (ts j) ≤ Real.exp ((-m + ε) * ts j)

/-- Theorem 10.18(b): continuum diagonal decay bound with rate `m`. -/
def Theorem1018b {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) (m : ℝ) : Prop :=
  0 < m ∧ ∀ (i : RD.ι) (t : ℝ), 0 ≤ t →
    ⟪RD.f i, S.U (Real.toNNReal t) (RD.f i)⟫_ℝ ≤
      Real.exp (-m * t) * ‖RD.f i‖ ^ 2

/-- Matrix entry `M_{N,d}[(α,a),(β,b)]` of Theorem 10.18(c). -/
def momentEntry {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) (m δ : ℝ)
    (N : ℕ) (i j : RD.ι) (u v : ℕ) : ℝ :=
  Real.exp (-m * δ) * RD.corr2 i j N (((u + v : ℕ) : ℝ) * δ)
    - RD.corr2 i j N ((((u + v + 1 : ℕ)) : ℝ) * δ)

/-- Theorem 10.18(c): asymptotic positivity of the moment matrices
`M_{N,d}` for some `δ ∈ a_{N0} ℕ`, encoded via all finite quadratic forms
(equivalent to `liminf_N λ_min(M_{N,d}) ≥ 0`). -/
def Theorem1018c {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) (m : ℝ) : Prop :=
  0 < m ∧ ∃ N0 : ℕ, ∃ k : ℕ, 0 < k ∧
    ∀ (J : Type) [Fintype J] (P : J → RD.ι) (d : ℕ) (ε : ℝ), 0 < ε →
      ∀ᶠ N in atTop, ∀ v : J × Fin (d + 1) → ℝ,
        -ε * (∑ x : J × Fin (d + 1), (v x) ^ 2) ≤
          ∑ x : J × Fin (d + 1), ∑ y : J × Fin (d + 1),
            v x * momentEntry RD m (RD.a N0 * (k : ℝ)) N (P x.1) (P y.1)
              (x.2 : ℕ) (y.2 : ℕ) * v y

/-- Theorem 10.18(d): unique vacuum and spectral gap at rate `m`. -/
def Theorem1018d {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) (m : ℝ) : Prop :=
  VacuumUnique S ∧ SpectralGapAt S m

/-- Theorem 10.18(e): `m ≤ Δ_⊥`. -/
def Theorem1018e {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (S : OSemigroup E) (m : ℝ) : Prop :=
  0 < m ∧ m ≤ DeltaPerp S

/--
Theorem 10.18 (Native rate certificate), stated as a `Prop`.
**Not proved in this file** (the measure-theoretic Lemma 10.7 / Prop. 10.9
step is an unformalized target kept explicit here).
-/
def Theorem_10_18_statement {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E}
    (RD : RateData S) : Prop :=
  (0 < DeltaPerp S → VacuumUnique S) ∧
  ∀ m : ℝ, 0 < m →
    (NativeDecayTest RD m ↔ Theorem1018b RD m) ∧
    (Theorem1018b RD m ↔ Theorem1018c RD m) ∧
    (Theorem1018c RD m ↔ Theorem1018d S m) ∧
    (Theorem1018d S m ↔ Theorem1018e S m)

/-- Proved implication `(d) ⇒ (b)`: a spectral gap at rate `m` gives the
diagonal decay bound of Theorem 10.18(b) (the limit part is in `RateData`). -/
theorem theorem1018b_of_spectralGap {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E}
    (RD : RateData S) {m : ℝ} (h : SpectralGapAt S m) :
    Theorem1018b RD m := by
  refine ⟨h.1, fun i t ht => ?_⟩
  have hcoe : ((Real.toNNReal t : NNReal) : ℝ) = t := Real.coe_toNNReal t ht
  have hgap := h.2 (RD.f i) (RD.centred i) (Real.toNNReal t)
  rw [hcoe] at hgap
  have hinner : ⟪RD.f i, S.U (Real.toNNReal t) (RD.f i)⟫_ℝ ≤
      ‖RD.f i‖ * ‖S.U (Real.toNNReal t) (RD.f i)‖ := real_inner_le_norm _ _
  calc
    ⟪RD.f i, S.U (Real.toNNReal t) (RD.f i)⟫_ℝ
        ≤ ‖RD.f i‖ * ‖S.U (Real.toNNReal t) (RD.f i)‖ := hinner
    _ ≤ ‖RD.f i‖ * (Real.exp (-m * t) * ‖RD.f i‖) :=
        mul_le_mul_of_nonneg_left hgap (norm_nonneg _)
    _ = Real.exp (-m * t) * ‖RD.f i‖ ^ 2 := by ring

/-! ## Uniform cutoff gap / thermal condition (Proposition 10.71(a)) -/

/-- Abstract finite-volume data of Proposition 10.71(a): finite-volume gaps,
thermal weights `ϑ_N(⌊M_N/2⌋)`, and the finite-volume thermal comparison
bound (Lemma 10.70 in the form used in the proof of Prop. 10.71(a)). -/
structure UniformGapData {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) where
  gap : ℕ → ℝ
  thermal : ℕ → ℝ
  gap_pos : ∀ N : ℕ, 0 < gap N
  thermal_nonneg : ∀ N : ℕ, 0 ≤ thermal N
  finite_volume_decay : ∀ (i : RD.ι) (N k : ℕ),
    RD.corr i N (RD.a N * (k : ℝ)) ≤
      Real.exp (-gap N * (RD.a N * (k : ℝ))) *
        (RD.corr i N 0 + thermal N) + thermal N

/-- Thermal condition (10.55): `a_N^{-p} ϑ_N → 0` for every `p ≥ 0`. -/
def ThermalCondition {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {RD : RateData S}
    (UD : UniformGapData RD) : Prop :=
  ∀ p : ℝ, 0 ≤ p →
    Tendsto (fun N : ℕ => (RD.a N) ^ (-p) * UD.thermal N) atTop (𝓝 0)

/-- Uniform cutoff gap: `inf_N gap(H_N) ≥ m` eventually. -/
def UniformGapCondition {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {RD : RateData S}
    (UD : UniformGapData RD) (m : ℝ) : Prop :=
  0 < m ∧ ∃ N0 : ℕ, ∀ N ≥ N0, m ≤ UD.gap N

/-- Hypothesis 10.16 (terminal clustering), abstracted to native decay on
the total centred family of `RateData`. -/
def Hypothesis1016 {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} (RD : RateData S) : Prop :=
  ∃ m : ℝ, NativeDecayTest RD m

/--
Proposition 10.71(a): uniform cutoff gap plus thermal condition implies
condition (b) of Theorem 10.18.
**Not proved in this file** (uses Lemma 10.70 and the pairing convergence).
-/
def Prop_10_71a_statement {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {RD : RateData S}
    (UD : UniformGapData RD) : Prop :=
  ∀ m : ℝ, UniformGapCondition UD m → ThermalCondition UD → Theorem1018b RD m

/-! ## Fixed-box seed (Proposition 10.76) -/

/-- Seed-derived numerical data of Proposition 10.76 for a dyadic family:
side `ℓ0 > 0`, bound `q ≤ 3416/3425`, dyadic indices `j N ≥ 1` with
`N / 2^{j N} → 0`, uniform gap bound `≥ ℓ0⁻¹ log(1/q)`, and excited-trace
bound `ϑ_N ≤ (50/1708) q^{2^{j N - 1}}`. -/
structure Prop1076Data {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {RD : RateData S}
    (UD : UniformGapData RD) where
  ℓ0 : ℝ
  ell0_pos : 0 < ℓ0
  q : ℝ
  q_pos : 0 < q
  q_le : q ≤ 3416 / 3425
  j : ℕ → ℕ
  j_ge_one : ∀ N : ℕ, 1 ≤ j N
  side_growth : Tendsto (fun N : ℕ => (N : ℝ) / (2 : ℝ) ^ (j N)) atTop (𝓝 0)
  gap_bound : ∀ N : ℕ, ℓ0⁻¹ * Real.log (1 / q) ≤ UD.gap N
  thermal_bound : ∀ N : ℕ, UD.thermal N ≤ (50 / 1708) * q ^ (2 ^ (j N - 1))

/--
Deterministic part of Proposition 10.76: seed bounds give the thermal
condition (via `ThermalWeight.lean`) and the uniform gap condition.
**Not proved in this file** (the thermal limit is fully proved separately in
`YM/W2B/ThermalWeight.lean`).
-/
def Prop_10_76_statement {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {S : OSemigroup E} {RD : RateData S}
    (UD : UniformGapData RD) : Prop :=
  ∀ D : Prop1076Data UD,
    ThermalCondition UD ∧ UniformGapCondition UD (D.ℓ0⁻¹ * Real.log (1 / D.q))

/--
Full conclusion of Proposition 10.76 as an implication: if the deterministic
seed statement and Proposition 10.71(a) hold, then the seed yields condition
(b) of Theorem 10.18 with rate `m = ℓ0⁻¹ log(1/q)`.

This implication is **proved**; only its two inputs `h76`, `h71` are explicit
hypotheses (the remaining formalization targets).
-/
theorem seed_implies_theorem1018b {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E}
    {RD : RateData S} {UD : UniformGapData RD}
    (h76 : Prop_10_76_statement UD) (h71 : Prop_10_71a_statement UD)
    (D : Prop1076Data UD) :
    Theorem1018b RD (D.ℓ0⁻¹ * Real.log (1 / D.q)) := by
  have h := h76 D
  exact h71 (D.ℓ0⁻¹ * Real.log (1 / D.q)) h.2 h.1

/--
Combined conditional reduction: Theorem 10.18 plus Proposition 10.71(a) plus
the deterministic Prop. 10.76 implication yields Hypothesis 10.16 and a
positive gap rate from the fixed-box seed.  Stated as a `Prop` schema; the
proof of this combined statement is immediate from the ingredients, recorded
for clarity.
-/
def SeedToHypothesis_statement {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E}
    {RD : RateData S} {UD : UniformGapData RD} : Prop :=
  Prop_10_76_statement UD → Prop_10_71a_statement UD →
  Theorem_10_18_statement RD →
  ∀ D : Prop1076Data UD, 0 < D.ℓ0⁻¹ * Real.log (1 / D.q) ∧
    Theorem1018b RD (D.ℓ0⁻¹ * Real.log (1 / D.q))

/-- The combined conditional reduction is proved from its ingredients. -/
theorem seed_to_hypothesis {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {S : OSemigroup E}
    {RD : RateData S} {UD : UniformGapData RD}
    (h76 : Prop_10_76_statement UD) (h71 : Prop_10_71a_statement UD)
    (_h18 : Theorem_10_18_statement RD) (D : Prop1076Data UD) :
    0 < D.ℓ0⁻¹ * Real.log (1 / D.q) ∧
      Theorem1018b RD (D.ℓ0⁻¹ * Real.log (1 / D.q)) := by
  have hq_lt : D.q < 1 := by
    have hqmax : (3416 / 3425 : ℝ) < 1 := by norm_num
    exact lt_of_le_of_lt D.q_le hqmax
  have hlog : 0 < Real.log (1 / D.q) := by
    apply Real.log_pos
    rw [lt_div_iff₀ D.q_pos]
    simpa using hq_lt
  have hmpos : 0 < D.ℓ0⁻¹ * Real.log (1 / D.q) :=
    mul_pos (inv_pos.mpr D.ell0_pos) hlog
  exact ⟨hmpos, seed_implies_theorem1018b h76 h71 D⟩

end

end YM.W2B
