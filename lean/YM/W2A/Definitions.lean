import Mathlib
import YM.W2A.Constants
import YM.W2A.Spectral

/-!
# WP2-A: One-Cube lattice and continuum definitions

Lean definitions matching `research/WP2_STATEMENT_SPEC_CUBE.md` §§2.1-2.5 and
§4 (minimal definition list).  No axioms, no `sorry`.

The deep analytic/gauge-measure facts (existence of Haar/Wilson measures,
conditional expectation properties, reflection-positive reconstruction) are
**fields of structures or hypotheses of theorems**, never axioms.
-/

open MeasureTheory Filter Topology
open scoped InnerProductSpace NNReal

namespace YM.W2A

/-! ## 2.1 Finite torus and link geometry -/

abbrev Dir (_L : ℕ) := Fin 4

abbrev Site (L : ℕ) := Fin L × Fin L × Fin L × Fin L

abbrev Link (L : ℕ) := Site L × Dir L

/-- Base point of a link. -/
def base {L : ℕ} : Link L → Site L := Prod.fst

/-- Direction of a link. -/
def dir {L : ℕ} : Link L → Dir L := Prod.snd

/-- Add `d` to a cyclic coordinate modulo `L`. -/
def shiftCoord {L : ℕ} (x : Fin L) (d : ℕ) : Fin L :=
  ⟨(x.val + d) % L,
    Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le x.val) x.isLt)⟩

/-- Translate a site by `(a,b,c,d)` modulo `L`. -/
def shiftSite {L : ℕ} (x : Site L) (a b c d : ℕ) : Site L :=
  (shiftCoord x.1 a, shiftCoord x.2.1 b, shiftCoord x.2.2.1 c, shiftCoord x.2.2.2 d)

/-- Unit positive step in direction `μ : Fin 4`. -/
def unitStep (μ : Fin 4) : ℕ × ℕ × ℕ × ℕ :=
  if μ = 0 then (1, 0, 0, 0)
  else if μ = 1 then (0, 1, 0, 0)
  else if μ = 2 then (0, 0, 1, 0)
  else (0, 0, 0, 1)

/-- Site one lattice step in direction `μ` from `p`. -/
def shiftByDir {L : ℕ} (p : Site L) (μ : Dir L) : Site L :=
  let s := unitStep μ
  shiftSite p s.1 s.2.1 s.2.2.1 s.2.2.2

/-- The box `b + [0,s)^4` of links (base point in the discrete cube). -/
noncomputable def box {L : ℕ} (b : Site L) (s : ℕ) : Finset (Link L) := by
  classical
  exact Finset.univ.filter fun e =>
    ∃ a1 a2 a3 a4 : ℕ, a1 < s ∧ a2 < s ∧ a3 < s ∧ a4 < s ∧
      base e = shiftSite b a1 a2 a3 a4

/-- The cube `V n x`: links with base point in `x + [0,n)^4` mod `L`. -/
noncomputable def V {L : ℕ} (n : ℕ) (x : Site L) : Finset (Link L) := box x n

/-- The four links of the plaquette at `p` in directions `μ,ν`. -/
noncomputable def plaquetteEdges {L : ℕ} (p : Site L) (μ ν : Dir L) : Finset (Link L) :=
  ({ (p, μ), (p, ν), (shiftByDir p μ, ν), (shiftByDir p ν, μ) } : Finset (Link L))

/-- Two distinct links share a torus plaquette. -/
def sharesPlaquette {L : ℕ} (e e' : Link L) : Prop :=
  e ≠ e' ∧ ∃ (p : Site L) (μ ν : Dir L), μ ≠ ν ∧
    e ∈ plaquetteEdges p μ ν ∧ e' ∈ plaquetteEdges p μ ν

/-- Boundary `∂V` of a finite link set: outside links sharing a plaquette with `V`. -/
noncomputable def boundary {L : ℕ} (Vset : Finset (Link L)) : Finset (Link L) := by
  classical
  exact Finset.univ.filter fun e => e ∉ Vset ∧ ∃ e' ∈ Vset, sharesPlaquette e e'

/-! ## 2.2 Group, configurations, Wilson measure -/

/-- Configurations of `G`-valued links on the torus `Λ_L`. -/
abbrev Config (L : ℕ) (G : Type*) := Link L → G

/-- Gauge action at sites. -/
def gaugeAct {L : ℕ} {G : Type*} [Group G] (g : Site L → G) (U : Config L G) :
    Config L G :=
  fun e => g (base e) * U e * (g (shiftByDir (base e) (dir e)))⁻¹

/-- WP2/WP0 interface class for a compact simple gauge group.

The fields record the analytic data used by the One Cube statement: compact
Hausdorff topological group with Borel structure, a Haar probability measure,
and a faithful finite-dimensional unitary representation (`N` and `rep`).
The Lie-theoretic simplicity hypothesis is intentionally left to WP0's final
`CompactSimpleGroup` class; this structure is the WP2 interface and must not
be instantiated by a finite abstract group in the Clay statement. -/
class CompactSimpleGroup (G : Type*) extends Group G, TopologicalSpace G,
    MeasurableSpace G, CompactSpace G, T2Space G, BorelSpace G,
    SecondCountableTopology G where
  isTopologicalGroup : IsTopologicalGroup G
  haar_prob : Measure G
  haar_isProbability : IsProbabilityMeasure haar_prob
  haar_isHaar : Measure.IsHaarMeasure haar_prob
  N : ℕ
  hN : 0 < N
  rep : G → Matrix (Fin N) (Fin N) ℂ
  rep_one : rep 1 = 1
  rep_mul : ∀ g h, rep (g * h) = rep g * rep h
  rep_unitary : ∀ g, rep g ∈ Matrix.unitaryGroup (Fin N) ℂ
  rep_injective : Function.Injective rep

namespace CompactSimpleGroup

variable {G : Type*} [CompactSimpleGroup G]

/-- Plaquette holonomy `U_{p,μ} U_{p+μ,ν} U_{p,ν}^{-1} U_{p+ν,μ}^{-1}`. -/
def plaquetteProduct {L : ℕ} (U : Config L G) (p : Site L) (μ ν : Dir L) : G :=
  U (p, μ) * U (shiftByDir p μ, ν) * (U (p, ν))⁻¹ * (U (shiftByDir p ν, μ))⁻¹

/-- Ordered pairs of distinct directions `μ < ν`. -/
def plaquettePairs : Finset (Fin 4 × Fin 4) := by
  classical
  exact (Finset.univ : Finset (Fin 4 × Fin 4)).filter fun q => q.1 < q.2

/-- Unnormalized Wilson density exponent (with `Re Tr`). -/
noncomputable def wilsonAction {L : ℕ} (β : ℝ) (U : Config L G) : ℝ :=
  ((CompactSimpleGroup.N (G := G) : ℕ) : ℝ) * β *
    ∑ p : Site L, ∑ q ∈ plaquettePairs,
      Complex.re (Matrix.trace (rep (plaquetteProduct U p q.1 q.2)))

/-- Product Haar measure on configurations. -/
noncomputable def haarProduct (L : ℕ) : Measure (Config L G) :=
  letI : IsProbabilityMeasure (haar_prob (G := G)) := haar_isProbability
  Measure.pi fun _ : Link L => haar_prob (G := G)

end CompactSimpleGroup

/-- Standard finite-torus Wilson measure at coupling `β`: normalized density
proportional to `exp(N β ∑_p Re Tr U_p)` relative to product Haar measure. -/
def IsWilsonMeasure (G : Type*) [CompactSimpleGroup G] (β : ℝ) (L : ℕ)
    (μ : Measure (Config L G)) : Prop :=
  ∃ Z : ℝ, 0 < Z ∧ IsProbabilityMeasure μ ∧
    μ = (Measure.pi fun _ : Link L => CompactSimpleGroup.haar_prob (G := G)).withDensity
      fun U => ENNReal.ofReal
        ((1 / Z) * Real.exp (CompactSimpleGroup.wilsonAction (G := G) β U))

/-! ## 2.3 Conditional expectations, cube chain, BP / BP_loc -/

/-- `f` depends only on links in `S`. -/
def DependsOn {L : ℕ} {G : Type*} (S : Finset (Link L)) (f : Config L G → ℝ) : Prop :=
  ∀ U U', (∀ e ∈ S, U e = U' e) → f U = f U'

/-- Gauge-invariant real function on configurations. -/
def GaugeInvariant {L : ℕ} {G : Type*} [Group G] (f : Config L G → ℝ) : Prop :=
  ∀ (g : Site L → G) (U : Config L G), f (gaugeAct g U) = f U

/-- A gauge-invariant probability measure. -/
def MeasureGaugeInvariant {L : ℕ} {G : Type*} [Group G] [MeasurableSpace G]
    (μ : Measure (Config L G)) : Prop :=
  ∀ g : Site L → G, Measure.map (gaugeAct g) μ = μ

/-- The σ-algebra generated by the links outside `Vset`. -/
@[instance_reducible]
def sigmaOutside {L : ℕ} {G : Type*} [MeasurableSpace G] (Vset : Finset (Link L)) :
    MeasurableSpace (Config L G) :=
  MeasurableSpace.comap (fun U : Config L G => fun e : {e : Link L // e ∉ Vset} => U e)
    inferInstance

/-- `g` is a version of the conditional expectation of `f` given links outside `Vset`. -/
def IsCondExpOutside {L : ℕ} {G : Type*} [MeasurableSpace G] (μ : Measure (Config L G))
    (Vset : Finset (Link L)) (f g : Config L G → ℝ) : Prop :=
  g =ᵐ[μ] condExp (sigmaOutside Vset) μ f

/-- Data for the cube chain on a finite torus `Λ_L` with cube size `n`. -/
structure CubeData (G : Type*) [CompactSimpleGroup G] (L n : ℕ) where
  μ : Measure (Config L G)
  isProb : IsProbabilityMeasure μ
  isGaugeInvariant : MeasureGaugeInvariant (G := G) μ
  P : Site L → (Config L G → ℝ) →ₗ[ℝ] (Config L G → ℝ)
  P_isCondExp : ∀ x f, IsCondExpOutside μ (V n x) f (P x f)
  P_selfAdjoint : ∀ x f g,
    (∫ U, (P x f U) * g U ∂μ) = ∫ U, f U * (P x g U) ∂μ
  P_idempotent : ∀ x f, P x (P x f) = P x f
  P_const : ∀ x c, P x (fun _ => c) = fun _ => c
  P_local : ∀ x f S, DependsOn S f →
    DependsOn ((S \ V n x) ∪ boundary (V n x)) (P x f)

/-- Variance of `f` under `μ`. -/
noncomputable def Var {L : ℕ} {G : Type*} [MeasurableSpace G] (μ : Measure (Config L G))
    (f : Config L G → ℝ) : ℝ :=
  ∫ U, (f U - ∫ Vv, f Vv ∂μ) ^ 2 ∂μ

/-- The averaged cube energy `E_n(f)`. -/
noncomputable def E {G : Type*} [CompactSimpleGroup G] {L n : ℕ} (C : CubeData G L n)
    (f : Config L G → ℝ) : ℝ :=
  (1 / (n : ℝ) ^ 4) * ∑ x : Site L, ∫ U, (f U - C.P x f U) ^ 2 ∂C.μ

/-- The averaged cube-chain operator `K = L^{-4} ∑_x P_x`. -/
noncomputable def K {G : Type*} [CompactSimpleGroup G] {L n : ℕ} (C : CubeData G L n) :
    (Config L G → ℝ) →ₗ[ℝ] (Config L G → ℝ) :=
  (1 / (L : ℝ) ^ 4) • ∑ x : Site L, C.P x

/-- Real-valuedness marker (functions in `Config → ℝ` are real-valued by type). -/
def IsRealValued {L : ℕ} {G : Type*} (_f : Config L G → ℝ) : Prop := True

/-- Local function: depends only on links with base points in a box of side
`s ≤ L / 2`. -/
def IsLocal {L : ℕ} {G : Type*} (f : Config L G → ℝ) : Prop :=
  ∃ b : Site L, ∃ s : ℕ, s ≤ L / 2 ∧ DependsOn (box b s) f

/-- Real `L²(μ)` norm `‖f‖₂ = (∫ f² dμ)^{1/2}`. -/
noncomputable def L2Norm {L : ℕ} {G : Type*} [MeasurableSpace G] (μ : Measure (Config L G))
    (f : Config L G → ℝ) : ℝ :=
  Real.sqrt (∫ U, (f U) ^ 2 ∂μ)

/-- Definition 62: averaged condition `BP(n,ϖ)` on the torus. -/
def BP {G : Type*} [CompactSimpleGroup G] {L n : ℕ} (C : CubeData G L n) (ϖ : ℝ) : Prop :=
  0 < ϖ ∧ ∀ f : Config L G → ℝ, GaugeInvariant f → IsRealValued f →
    ϖ * Var C.μ f ≤ E C f

/-- Definition 83(a): local averaged condition `BP_loc(n,ϖ)` on the torus. -/
def BPloc {G : Type*} [CompactSimpleGroup G] {L n : ℕ} (C : CubeData G L n) (ϖ : ℝ) : Prop :=
  0 < ϖ ∧
    let ε := ϖ * (n : ℝ) ^ 4 / (L : ℝ) ^ 4
    ∀ f : Config L G → ℝ, GaugeInvariant f → IsLocal f → IsRealValued f →
      ∀ t : ℕ,
        L2Norm C.μ ((K C ^ t) (fun U => f U - ∫ Vv, f Vv ∂C.μ)) ≤
          (1 - ε) ^ t * L2Norm C.μ (fun U => f U - ∫ Vv, f Vv ∂C.μ)

/-- `BP_loc` on a specified measure `μ` (data `C` with `C.μ = μ`). -/
def BPlocOn (G : Type*) [CompactSimpleGroup G] {L : ℕ}
    (μ : Measure (Config L G)) (n : ℕ) (ϖ : ℝ) : Prop :=
  ∃ C : CubeData G L n, C.μ = μ ∧ BPloc C ϖ

/-- `BP` on a specified measure `μ`. -/
def BPOn (G : Type*) [CompactSimpleGroup G] {L : ℕ}
    (μ : Measure (Config L G)) (n : ℕ) (ϖ : ℝ) : Prop :=
  ∃ C : CubeData G L n, C.μ = μ ∧ BP C ϖ

/-! ## 2.4 Transfer matrix and torus-limit interfaces -/

/-- A lattice Osterwalder-Schrader transfer system reconstructed from a
translation/hypercubic invariant reflection-positive state.  `Obs` is the type
of gauge-invariant local observables; `timeReflect`, `timeTranslate`, `star`,
and multiplication are the lattice operations on them. -/
structure TransferSystem where
  Obs : Type*
  [mulObs : Mul Obs]
  [starObs : Star Obs]
  timeReflect : Obs → Obs
  timeTranslate : ℕ → Obs → Obs
  ω : Obs → ℂ
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  T : H →L[ℂ] H
  T_selfAdjoint : IsSelfAdjoint T
  T_nonneg : (0 : H →L[ℂ] H) ≤ T
  T_le_one : T ≤ 1
  T_Ω : T Ω = Ω
  Ψ : Obs → H
  Ψ_dense : DenseRange Ψ
  two_point : ∀ (F Hobs : Obs) (t : ℕ),
      ⟪Ψ F, (T ^ t) (Ψ Hobs)⟫_ℂ =
        ω (timeReflect (star F) * timeTranslate t Hobs)

/-- The Rayleigh-quotient transfer-gap predicate (equivalent to
`σ(T|_{Ω⊥}) ⊂ [0, e^{-m}]` for self-adjoint `0 ≤ T ≤ 1`). -/
def TransferGapAtLeast (TS : TransferSystem) (m : ℝ) : Prop :=
  letI := TS.normedAddCommGroup
  letI := TS.innerProductSpace
  letI := TS.completeSpace
  0 < m ∧ ∀ v : TS.H, v ∈ (Submodule.span ℂ {TS.Ω})ᗮ →
    (1 - Real.exp (-m)) * ‖v‖ ^ 2 ≤ Complex.re ⟪v, v - TS.T v⟫_ℂ

/-- A torus limit along an infinite set of sizes: pointwise convergence of all
local observables. -/
def TorusLimitAlong (Obs : Type*) (ωseq : ℕ → Obs → ℂ) (ω : Obs → ℂ) : Prop :=
  ∀ O : Obs, Tendsto (fun j => ωseq j O) atTop (𝓝 (ω O))

/-- A state with its transfer system (placeholder record; the concrete
`StateZ4` type belongs to WP4). -/
structure TorusState where
  transfer : TransferSystem

/-! ## 2.5 Def.-44 continuum limit (semigroup encoding) -/

/-- Lattice-time index `⌊τ * 2^k / a0⌋` used to encode the dyadic-time
lattice sequence in Definition 44.  For a dyadic multiple `τ` of `a0`, this
equals `τ / (a0 / 2^k)` for all sufficiently large `k`. -/
noncomputable def dyadicSteps (a0 τ : ℝ) (k : ℕ) : ℕ :=
  Int.toNat (Int.floor (τ * (2 : ℝ) ^ k / a0))

/-- Def. 44 continuum-limit datum with the semigroup encoding `e^{-τH}` and an
abstract lattice state sequence `ω : ℕ → Obs → ℂ` with operators `O k`.
(The concrete `StateZ4` and lattice local observables of WP4 can be
instantiated here.) -/
structure ContinuumLimitData (G : Type*) [CompactSimpleGroup G]
    (a0 : ℝ) (ha0 : 0 < a0) (β : ℕ → ℝ) where
  Test : Type*
  [addCommGroupTest : AddCommGroup Test]
  [moduleTest : Module ℂ Test]
  Obs : Type*
  [mulObs : Mul Obs]
  [starObs : Star Obs]
  timeReflect : Obs → Obs
  timeTranslate : ℕ → Obs → Obs
  ω : ℕ → Obs → ℂ
  O : ℕ → Test → Obs
  H : Type*
  [normedAddCommGroup : NormedAddCommGroup H]
  [innerProductSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  semigroup : PosContractionSemigroup H
  Ω : H
  Ω_norm : ‖Ω‖ = 1
  Ω_fixed : ∀ t : ℝ≥0, semigroup.evolve t Ω = Ω
  ψ : Test →ₗ[ℂ] H
  ψ_dense : DenseRange ψ
  two_point : ∀ (f g : Test) (τ : ℝ≥0), DyadicMultiple a0 (τ : ℝ) →
    Tendsto (fun k => ω k (timeReflect (star (O k f)) *
        timeTranslate (dyadicSteps a0 (τ : ℝ) k) (O k g)))
      atTop (𝓝 (⟪ψ f, semigroup.evolve τ (ψ g)⟫_ℂ))
  vacuum : ∀ f : Test,
    Tendsto (fun k => ω k (O k f)) atTop (𝓝 (⟪Ω, ψ f⟫_ℂ))

/-- Spectral conclusion in semigroup language on a Def.-44 limit datum. -/
def ContinuumLimitData.HasGapAndSimpleZero {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β)
    (m : ℝ) : Prop :=
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  0 < m ∧
  (∀ v : CL.H, v ∈ (Submodule.span ℂ {CL.Ω})ᗮ → ∀ τ : ℝ≥0,
      ‖CL.semigroup.evolve τ v‖ ≤ Real.exp (-m * (τ : ℝ)) * ‖v‖) ∧
  (∀ v : CL.H, (∀ τ : ℝ≥0, CL.semigroup.evolve τ v = v) →
      v ∈ Submodule.span ℂ {CL.Ω})

/-- Nontriviality of a Def.-44 limit (`H ≠ ℂΩ`). -/
def ContinuumLimitData.Nontrivial {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β) : Prop :=
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  ∃ v : CL.H, v ∉ Submodule.span ℂ {CL.Ω}

/-- The dyadic centered two-point quadratic-form bound for a Def.-44 limit
datum (the conclusion of Cor. 65 + Prop. 669 transferred to the limit). -/
def ContinuumLimitData.DyadicBound {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β)
    (m : ℝ) : Prop :=
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  ∀ (f : CL.Test) (t : ℝ≥0), DyadicMultiple a0 (t : ℝ) →
    Complex.re ⟪centered CL.Ω (CL.ψ f),
      CL.semigroup.evolve t (centered CL.Ω (CL.ψ f))⟫_ℂ ≤
      Real.exp (-m * (t : ℝ)) * ‖centered CL.Ω (CL.ψ f)‖ ^ 2

/-- Semigroup mass-gap witness: a nonzero vector in `Ω⊥` strictly contracted
at every positive time with decay rate `e^{-m τ}`. -/
def ContinuumLimitData.HasMassGapWitness {G : Type*} [CompactSimpleGroup G]
    {a0 : ℝ} {ha0 : 0 < a0} {β : ℕ → ℝ} (CL : ContinuumLimitData G a0 ha0 β)
    (m : ℝ) : Prop :=
  letI := CL.normedAddCommGroup
  letI := CL.innerProductSpace
  letI := CL.completeSpace
  0 < m ∧ ∃ v : CL.H, v ≠ 0 ∧
    (∀ τ : ℝ≥0, 0 < τ → ‖CL.semigroup.evolve τ v‖ < ‖v‖) ∧
    (∀ τ : ℝ≥0, ‖CL.semigroup.evolve τ v‖ ≤
      Real.exp (-m * (τ : ℝ)) * ‖v‖)

end YM.W2A
