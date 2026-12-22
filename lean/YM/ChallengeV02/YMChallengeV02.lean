/-
Yang-Mills Existence and Mass Gap - v0.2 draft target challenge (Mathlib)

DRAFT, NOT FROZEN.  See [internal archive]
for the fidelity matrix against Jaffe-Witten §§3-5 and the open definitional decisions.

Conventions frozen in this file:
* spacetime `Spacetime := Fin 4 → ℝ` with signature (-,+,+,+):
  `minkowskiForm x y = -x₀y₀ + x₁y₁ + x₂y₂ + x₃y₃`.
* spacelike separation: `IsSpacelike (x - y) := 0 < minkowskiForm (x - y) (x - y)`.
* Poincaré group acting on spacetime as `x ↦ Λ x + a`, with `(Λ,a) * (Λ',a') = (ΛΛ', Λa' + a)`.
* test functions: Mathlib Schwartz space `𝓢(Spacetime, ℂ)`; tempered distributions: Mathlib
  `𝓢'(E, ℂ)`.  Wightman fields are linear in test functions and continuous (tempered) in the
  weak sense on the common dense domain.
* the translation generator convention is `U(time t) = exp(-i t H)`,
  `U(space x_i) = exp(i x_i P_i)` (derivatives at 0 are `-i H` and `+i P_i`).
* mass gap is the literal spectral statement about the self-adjoint `LinearPMap` Hamiltonian
  using the resolvent-set definition of spectrum below (Mathlib v4.37 has no spectral theorem
  for unbounded self-adjoint operators).

There is exactly one `sorry` in this file: the final target theorem `yangMillsExistenceAndMassGap`.
No `axiom` is declared.  Every analytic property not yet in Mathlib is an explicit structure
field (with a concrete formula), never an uninterpreted parameter.
-/

import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.Algebra.Lie.Semisimple.Defs
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Bases

noncomputable section

open SchwartzMap MeasureTheory
open scoped SchwartzMap

namespace YangMillsV02

/-! ## 1. Spacetime, Lorentz/Poincaré group -/

/-- Minkowski spacetime `ℝ⁴`, coordinates `(t, x₁, x₂, x₃)`. -/
abbrev Spacetime := Fin 4 → ℝ

/-- Minkowski bilinear form with signature (-,+,+,+). -/
def minkowskiForm (x y : Spacetime) : ℝ :=
  -(x 0 * y 0) + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

/-- Spacelike separation (with signature (-,+,+,+)). -/
def IsSpacelike (x : Spacetime) : Prop := 0 < minkowskiForm x x

/-- Time direction vector `(t,0,0,0)`. -/
def timeVec (t : ℝ) : Spacetime := Pi.single (0 : Fin 4) t

/-- Spatial direction vector in coordinate `i : Fin 3`. -/
def spaceVec (i : Fin 3) (s : ℝ) : Spacetime := Pi.single (i.succ : Fin 4) s

/-- A linear isometry-or-not datum paired with a translation is Poincaré when its linear part
is invertible and preserves the Minkowski form. -/
structure IsPoincare (p : (Spacetime →L[ℝ] Spacetime) × Spacetime) : Prop where
  has_inv : ∃ q : Spacetime →L[ℝ] Spacetime, q.comp p.1 = 1 ∧ p.1.comp q = 1
  preserves : ∀ x y : Spacetime, minkowskiForm (p.1 x) (p.1 y) = minkowskiForm x y

/-- The Poincaré group, as a subtype of affine pairs `(Λ, a)`; the topology is the subtype
topology inherited from `(Spacetime →L[ℝ] Spacetime) × Spacetime`. -/
abbrev PoincareGroup := { p : (Spacetime →L[ℝ] Spacetime) × Spacetime // IsPoincare p }

namespace PoincareGroup

/-- Linear part. -/
abbrev lin (g : PoincareGroup) : Spacetime →L[ℝ] Spacetime := g.1.1

/-- Translation part. -/
abbrev shift (g : PoincareGroup) : Spacetime := g.1.2

/-- Spacetime action `x ↦ Λx + a`. -/
abbrev act (g : PoincareGroup) (x : Spacetime) : Spacetime := g.lin x + g.shift

/-- Identity Poincaré transformation. -/
def one : PoincareGroup :=
  ⟨(1, 0), ⟨⟨1, by ext x; simp, by ext x; simp⟩, by intro x y; simp⟩⟩

/-- Composition of Poincaré transformations. -/
def mul (g h : PoincareGroup) : PoincareGroup :=
  ⟨(g.lin.comp h.lin, g.lin h.shift + g.shift), by
    constructor
    · obtain ⟨qg, hqg1, hqg2⟩ := g.2.has_inv
      obtain ⟨qh, hqh1, hqh2⟩ := h.2.has_inv
      refine ⟨qh.comp qg, ?_, ?_⟩
      · apply ContinuousLinearMap.ext
        intro x
        simp only [ContinuousLinearMap.comp_apply]
        have h1 : qg (g.lin (h.lin x)) = h.lin x := by
          simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f (h.lin x)) hqg1
        have h2 : qh (h.lin x) = x := by
          simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f x) hqh1
        rw [h1, h2]
        rfl
      · apply ContinuousLinearMap.ext
        intro x
        simp only [ContinuousLinearMap.comp_apply]
        have h1 : h.lin (qh (qg x)) = qg x := by
          simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f (qg x)) hqh2
        have h2 : g.lin (qg x) = x := by
          simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f x) hqg2
        rw [h1, h2]
        rfl
    · intro x y
      have hg := g.2.preserves (h.lin x) (h.lin y)
      have hh := h.2.preserves x y
      exact hg.trans hh⟩

/-- Inverse Poincaré transformation. -/
def inv (g : PoincareGroup) : PoincareGroup :=
  let q : Spacetime →L[ℝ] Spacetime := Classical.choose g.2.has_inv
  have hq1 : q.comp g.lin = 1 := (Classical.choose_spec g.2.has_inv).1
  have hq2 : g.lin.comp q = 1 := (Classical.choose_spec g.2.has_inv).2
  ⟨(q, -(q g.shift)), by
    constructor
    · refine ⟨g.lin, ?_, ?_⟩
      · exact hq2
      · exact hq1
    · intro x y
      change minkowskiForm (q x) (q y) = minkowskiForm x y
      have hx : g.1.1 (q x) = x := by
        simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f x) hq2
      have hy : g.1.1 (q y) = y := by
        simpa using congrArg (fun f : Spacetime →L[ℝ] Spacetime => f y) hq2
      have h := g.2.preserves (q x) (q y)
      rw [hx, hy] at h
      exact h.symm⟩

/-- Spacetime translation by `a`. -/
def spacetimeTranslation (a : Spacetime) : PoincareGroup :=
  ⟨(1, a), ⟨⟨1, by ext x; simp, by ext x; simp⟩, by intro x y; simp⟩⟩

end PoincareGroup

/-! ## 2. Compact simple gauge group (Mathlib Lie algebra) -/

/-- A compact simple gauge Lie algebra: finite-dimensional, simple (Mathlib
`LieAlgebra.IsSimple`), and admitting a positive-definite symmetric ad-invariant bilinear form
(the compact real-form criterion).  This is a typeclass on a real Lie algebra `𝔤`; global finite
central quotients of the corresponding compact Lie group do not affect gauge-invariant local
polynomials.  (See fidelity matrix G1: Mathlib v4.37 has no theory of compact simple Lie groups
or compact real forms, so this is the v0.2 encoding.) -/
class CompactSimpleGaugeAlgebra (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] : Prop where
  finiteDimensional : FiniteDimensional ℝ 𝔤
  isSimple : LieAlgebra.IsSimple ℝ 𝔤
  compact : ∃ B : 𝔤 →ₗ[ℝ] 𝔤 →ₗ[ℝ] ℝ,
    (∀ x y : 𝔤, B x y = B y x) ∧
    (∀ x : 𝔤, 0 ≤ B x x) ∧
    (∀ x : 𝔤, B x x = 0 → x = 0) ∧
    (∀ x y z : 𝔤, B ⁅x, y⁆ z = - B y ⁅x, z⁆)

section GaugeAlgebra

variable {𝔤 : Type} [LieRing 𝔤] [LieAlgebra ℝ 𝔤]
  [CompactSimpleGaugeAlgebra 𝔤]

/-- Dimension of the gauge Lie algebra (needed for AF/field-content constants later). -/
def gaugeDim : ℕ := Module.finrank ℝ 𝔤

/-- The chosen positive-definite invariant inner product on `𝔤`. -/
def gaugeInnerForm : 𝔤 →ₗ[ℝ] 𝔤 →ₗ[ℝ] ℝ :=
  Classical.choose (CompactSimpleGaugeAlgebra.compact (𝔤 := 𝔤))

lemma gaugeInnerForm_invariant (X y z : 𝔤) :
    gaugeInnerForm ⁅X, y⁆ z = - gaugeInnerForm y ⁅X, z⁆ := by
  have h := (Classical.choose_spec (CompactSimpleGaugeAlgebra.compact (𝔤 := 𝔤))).2.2.2 X y z
  simpa [gaugeInnerForm] using h

/-! ## 3. Gauge-invariant local polynomials (classical label model) -/

/-- A curvature jet at a point: `D_{ρ_k} ⋯ D_{ρ_1} F_{μν}` encoded by a list of derivative
directions (covariant derivatives act formally on the curvature). -/
structure CurvatureJet where
  mu : Fin 4
  nu : Fin 4
  derivs : List (Fin 4)

/-- Canonical dimension of a curvature jet: `dim F = 2`, each derivative adds `1`. -/
def CurvatureJet.dim (j : CurvatureJet) : ℕ := 2 + j.derivs.length

/-- A multilinear ad-invariant real tensor on `𝔤^n` (an invariant tensor of the adjoint
representation, in the infinitesimal form; for compact connected groups this equals invariance
under the adjoint group). -/
structure InvariantTensor (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] (n : ℕ) where
  toFun : (Fin n → 𝔤) → ℝ
  multilinear : ∀ (i : Fin n) (x y : Fin n → 𝔤) (a b : ℝ),
    toFun (Function.update x i (a • x i + b • y i)) =
      a * toFun x + b * toFun (Function.update x i (y i))
  invariant : ∀ (X : 𝔤) (x : Fin n → 𝔤),
    (∑ i : Fin n, toFun (Function.update x i (⁅X, x i⁆))) = 0

/-- Helper for the inner-product invariant tensor. -/
def innerTensorFun (x : Fin 2 → 𝔤) : ℝ :=
  gaugeInnerForm (x 0) (x 1)

/-- The invariant tensor `⟨x,y⟩` on `𝔤`. -/
def innerTensor : InvariantTensor 𝔤 2 where
  toFun := innerTensorFun
  multilinear := by
    intro i x y a b
    rcases (show i = 0 ∨ i = 1 by fin_cases i <;> simp) with rfl | rfl
    · have h0 : (Function.update x 0 (a • x 0 + b • y 0)) 0 = a • x 0 + b • y 0 :=
        Function.update_self 0 (a • x 0 + b • y 0) x
      have h1 : (Function.update x 0 (a • x 0 + b • y 0)) 1 = x 1 :=
        Function.update_of_ne (show (1 : Fin 2) ≠ 0 by decide) (a • x 0 + b • y 0) x
      have h2 : (Function.update x 0 (y 0)) 0 = y 0 := Function.update_self 0 (y 0) x
      have h3 : (Function.update x 0 (y 0)) 1 = x 1 :=
        Function.update_of_ne (show (1 : Fin 2) ≠ 0 by decide) (y 0) x
      simp only [innerTensorFun, h0, h1, h2, h3]
      rw [map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.smul_apply, smul_eq_mul, smul_eq_mul]
    · have h0 : (Function.update x 1 (a • x 1 + b • y 1)) 0 = x 0 :=
        Function.update_of_ne (show (0 : Fin 2) ≠ 1 by decide) (a • x 1 + b • y 1) x
      have h1 : (Function.update x 1 (a • x 1 + b • y 1)) 1 = a • x 1 + b • y 1 :=
        Function.update_self 1 (a • x 1 + b • y 1) x
      have h2 : (Function.update x 1 (y 1)) 0 = x 0 :=
        Function.update_of_ne (show (0 : Fin 2) ≠ 1 by decide) (y 1) x
      have h3 : (Function.update x 1 (y 1)) 1 = y 1 := Function.update_self 1 (y 1) x
      simp only [innerTensorFun, h0, h1, h2, h3]
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  invariant := by
    intro X x
    rw [Fin.sum_univ_two]
    change innerTensorFun (Function.update x 0 (⁅X, x 0⁆)) +
        innerTensorFun (Function.update x 1 (⁅X, x 1⁆)) = 0
    simp only [innerTensorFun]
    rw [Function.update_self 0 (⁅X, x 0⁆) x,
      Function.update_of_ne (show (1 : Fin 2) ≠ 0 by decide) (⁅X, x 0⁆) x,
      Function.update_of_ne (show (0 : Fin 2) ≠ 1 by decide) (⁅X, x 1⁆) x,
      Function.update_self 1 (⁅X, x 1⁆) x]
    rw [gaugeInnerForm_invariant X (x 0) (x 1)]
    ring

/-- Homogeneous gauge-invariant local polynomials of canonical dimension `d`, built from
invariant tensors contracted with curvature jets, closed under addition, real scalar
multiplication, and multiplication (canonical dimensions add).  This is a concrete syntactic
model; quotienting by Lie-algebra identities, equations of motion, and renormalization mixing
is a v0.4 task (fidelity matrix F1-F2). -/
inductive GaugeInvariantLocalPolynomial (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] : ℕ → Type where
  | const (c : ℝ) : GaugeInvariantLocalPolynomial 𝔤 0
  | tensor {n : ℕ} (T : InvariantTensor 𝔤 n) (jets : Fin n → CurvatureJet) :
      GaugeInvariantLocalPolynomial 𝔤 (∑ i : Fin n, CurvatureJet.dim (jets i))
  | add {d : ℕ} (p q : GaugeInvariantLocalPolynomial 𝔤 d) :
      GaugeInvariantLocalPolynomial 𝔤 d
  | smul (c : ℝ) {d : ℕ} (p : GaugeInvariantLocalPolynomial 𝔤 d) :
      GaugeInvariantLocalPolynomial 𝔤 d
  | mul {d₁ d₂ : ℕ} (p : GaugeInvariantLocalPolynomial 𝔤 d₁)
      (q : GaugeInvariantLocalPolynomial 𝔤 d₂) :
      GaugeInvariantLocalPolynomial 𝔤 (d₁ + d₂)

/-- A concrete dimension-4 scalar density `⟨F_{01}, F_{01}⟩` (the `Tr F²` prototype). -/
def scalarDensityPoly : GaugeInvariantLocalPolynomial 𝔤 4 := by
  let jets : Fin 2 → CurvatureJet := fun _ => ⟨0, 1, []⟩
  have h : (∑ i : Fin 2, CurvatureJet.dim (jets i)) = 4 := by
    simp [jets, CurvatureJet.dim]
  exact h ▸ (GaugeInvariantLocalPolynomial.tensor (𝔤 := 𝔤) innerTensor jets)

/-- Sanity check: the classical scalar density lives in dimension 4 for every gauge algebra. -/
example : GaugeInvariantLocalPolynomial 𝔤 4 := scalarDensityPoly

end GaugeAlgebra

/-! ## 4. Wightman axioms on `ℝ⁴` (Mathlib Hilbert space, `LinearPMap`, Schwartz space) -/

/-- Real test functions for hermiticity. -/
def IsRealTest (f : 𝓢(Spacetime, ℂ)) : Prop := ∀ x : Spacetime, star (f x) = f x

/-- Test functions with spacelike-separated supports (using Mathlib `tsupport`). -/
def SpacelikeSeparated (f g : 𝓢(Spacetime, ℂ)) : Prop :=
  ∀ x ∈ tsupport (f : Spacetime → ℂ), ∀ y ∈ tsupport (g : Spacetime → ℂ),
    IsSpacelike (x - y)

section Hilbert

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- Resolvent set of a partially defined linear operator on a Hilbert space: `z` is in the
resolvent set when `T - z` has a bounded two-sided inverse on `H`. -/
def resolventSet (T : H →ₗ.[ℂ] H) : Set ℂ :=
  { z | ∃ R : H →L[ℂ] H,
      (∀ v : T.domain, R (T v - z • (v : H)) = (v : H)) ∧
      (∀ w : H, ∃ hw : R w ∈ T.domain, T ⟨R w, hw⟩ - z • R w = w) }

/-- Spectrum of an unbounded operator as the complement of the resolvent set. -/
def spectrumSet (T : H →ₗ.[ℂ] H) : Set ℂ := (resolventSet T)ᶜ

/-- Real spectrum: real numbers belonging to the complex spectrum. -/
def realSpectrum (T : H →ₗ.[ℂ] H) : Set ℝ := { t : ℝ | (t : ℂ) ∈ spectrumSet T }

/-- Strongly continuous unitary representation of the Poincaré group on `H`. -/
structure PoincareRep (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] where
  U : PoincareGroup → H →L[ℂ] H
  map_one : U PoincareGroup.one = 1
  map_mul : ∀ g h : PoincareGroup, U (PoincareGroup.mul g h) = (U g).comp (U h)
  unitary : ∀ g : PoincareGroup, U g ∈ unitary (H →L[ℂ] H)
  stronglyContinuous : ∀ v : H, Continuous (fun g : PoincareGroup => U g v)

/-- Self-adjoint Hamiltonian and momentum operators generating the translation subgroup
(derivative form of Stone's theorem; convention frozen in the file header). -/
structure SymmetryGenerators (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (rep : PoincareRep H) where
  hamiltonian : H →ₗ.[ℂ] H
  momentum : Fin 3 → H →ₗ.[ℂ] H
  hamiltonian_selfAdjoint : IsSelfAdjoint hamiltonian
  momentum_selfAdjoint : ∀ i : Fin 3, IsSelfAdjoint (momentum i)
  hamiltonian_generatesTime : ∀ (v : H) (hv : v ∈ hamiltonian.domain),
    HasDerivAt (fun t : ℝ => rep.U (PoincareGroup.spacetimeTranslation (timeVec t)) v)
      ((-Complex.I) • (hamiltonian ⟨v, hv⟩ : H)) (0 : ℝ)
  momentum_generatesSpace : ∀ (i : Fin 3) (v : H) (hv : v ∈ (momentum i).domain),
    HasDerivAt (fun s : ℝ => rep.U (PoincareGroup.spacetimeTranslation (spaceVec i s)) v)
      (Complex.I • ((momentum i) ⟨v, hv⟩ : H)) (0 : ℝ)

/-- Poincaré action on Schwartz test functions, defined by pullback along the inverse
spacetime action, with pointwise evaluation axiom.  (Constructing this action from Mathlib's
`SchwartzMap.compCLM` is a routine library obligation, recorded as an explicit field so the
interface is closed without assuming an unproved analytic theorem.) -/
structure TestAction where
  pull : PoincareGroup → 𝓢(Spacetime, ℂ) →L[ℂ] 𝓢(Spacetime, ℂ)
  pull_one : pull PoincareGroup.one = ContinuousLinearMap.id ℂ 𝓢(Spacetime, ℂ)
  pull_mul : ∀ g h : PoincareGroup, pull (PoincareGroup.mul g h) = (pull g).comp (pull h)
  pull_eval : ∀ (g : PoincareGroup) (f : 𝓢(Spacetime, ℂ)) (x : Spacetime),
    pull g f x = f (PoincareGroup.act (PoincareGroup.inv g) x)

/-- Operator-valued distribution system on a common dense domain: smeared fields are linear in
test functions and vectors, map the domain into itself, are tempered on the domain, Hermitian
for real labels/test functions, and commute at spacelike separation. -/
structure FieldSystem (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (Label : Type) where
  domain : Submodule ℂ H
  domain_dense : Dense (domain : Set H)
  op : Label → 𝓢(Spacetime, ℂ) →ₗ[ℂ] domain →ₗ[ℂ] H
  domain_stable : ∀ (l : Label) (f : 𝓢(Spacetime, ℂ)) (v : domain),
    op l f v ∈ domain
  tempered : ∀ (l : Label) (v w : domain),
    Continuous (fun f : 𝓢(Spacetime, ℂ) => inner ℂ (v : H) (op l f w))
  realLabel : Label → Prop
  hermitian : ∀ (l : Label), realLabel l → ∀ (f : 𝓢(Spacetime, ℂ)), IsRealTest f →
    ∀ (v w : domain), inner ℂ (op l f v) (w : H) = inner ℂ (v : H) (op l f w)
  locality : ∀ (l₁ l₂ : Label) (f g : 𝓢(Spacetime, ℂ)), SpacelikeSeparated f g →
    ∀ (v : domain),
      op l₁ f ⟨op l₂ g v, domain_stable l₂ g v⟩ =
        op l₂ g ⟨op l₁ f v, domain_stable l₁ f v⟩

/-- One step of applying a smeared field, carrying domain membership. -/
def FieldSystem.smear {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] {Label : Type} (fs : FieldSystem H Label) (l : Label)
    (f : 𝓢(Spacetime, ℂ)) (v : H) (hv : v ∈ fs.domain) :
    { w : H // w ∈ fs.domain } :=
  ⟨fs.op l f ⟨v, hv⟩, fs.domain_stable l f ⟨v, hv⟩⟩

/-- Relation generated by applying one smeared field. -/
def FieldStep {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] {Label : Type} (fs : FieldSystem H Label) (x y : H) : Prop :=
  ∃ (l : Label) (f : 𝓢(Spacetime, ℂ)) (hx : x ∈ fs.domain), y = fs.op l f ⟨x, hx⟩

/-- The set of vectors obtained from `Ω` by finite sequences of smeared field applications. -/
def CyclicSet {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] {Label : Type} (fs : FieldSystem H Label) (Ω : H) : Set H :=
  { y | Relation.ReflTransGen (FieldStep fs) Ω y }

end Hilbert

/-- A Wightman quantum field theory on `ℝ⁴`: separable complex Hilbert space, strongly
continuous unitary Poincaré representation, self-adjoint Hamiltonian/momenta with nonnegative
spectrum, unique Poincaré-invariant vacuum, operator-valued tempered fields on a common dense
Poincaré-invariant domain, covariance, Hermiticity on real labels, spacelike locality, and
cyclicity of the vacuum. -/
structure WightmanTheory where
  Label : Type
  H : Type
  [normedGroup : NormedAddCommGroup H]
  [innerSpace : InnerProductSpace ℂ H]
  [completeSpace : CompleteSpace H]
  [separableSpace : TopologicalSpace.SeparableSpace H]
  rep : PoincareRep H
  gens : SymmetryGenerators H rep
  testAction : TestAction
  fields : FieldSystem H Label
  omega : H
  omega_norm : ‖omega‖ = 1
  omega_vacuum : ∀ g : PoincareGroup, rep.U g omega = omega
  omega_unique : ∀ v : H, (∀ g : PoincareGroup, rep.U g v = v) → ∃ c : ℂ, v = c • omega
  omega_mem_domain : omega ∈ gens.hamiltonian.domain
  omega_energy_zero : gens.hamiltonian ⟨omega, omega_mem_domain⟩ = 0
  spectrum_nonneg : ∀ t ∈ realSpectrum gens.hamiltonian, 0 ≤ t
  omega_mem_field_domain : omega ∈ fields.domain
  domain_poincare_invariant : ∀ (g : PoincareGroup) (v : H),
    v ∈ fields.domain → rep.U g v ∈ fields.domain
  covariance : ∀ (l : Label) (g : PoincareGroup) (f : 𝓢(Spacetime, ℂ)) (v : H)
      (hv : v ∈ fields.domain),
    rep.U g (fields.op l f ⟨v, hv⟩) =
      fields.op l (testAction.pull g f) ⟨rep.U g v, domain_poincare_invariant g v hv⟩
  cyclic : Dense (Submodule.span ℂ (CyclicSet fields omega) : Set H)

/-- Jaffe-Witten mass gap predicate: there is `Δ > 0` such that `Spec(H) ⊆ {0} ∪ [Δ,∞)`, and
the mass `m = sup {δ > 0 : Spec(H) ∩ (0,δ) = ∅}` is finite (`BddAbove` of the set of admissible
gaps); the `BddAbove` clause excludes the vacuum-only theory with `Spec(H) = {0}`. -/
def HasMassGap (W : WightmanTheory) : Prop :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  ∃ Δ : ℝ, 0 < Δ ∧
    (∀ t ∈ realSpectrum W.gens.hamiltonian, 0 ≤ t ∧ (t = 0 ∨ Δ ≤ t)) ∧
    BddAbove { δ : ℝ | 0 < δ ∧
      ∀ t ∈ realSpectrum W.gens.hamiltonian, t = 0 ∨ δ ≤ t }

namespace WightmanTheory

/-- One-point function `⟨Ω, Φ_l(f) Ω⟩`. -/
def onePoint (W : WightmanTheory) (l : W.Label) (f : 𝓢(Spacetime, ℂ)) : ℂ :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  inner ℂ (W.fields.smear l f W.omega W.omega_mem_field_domain).1 W.omega

/-- Two-point Wightman function `⟨Φ_l(f) Φ_l(g) Ω, Ω⟩` in Mathlib's inner-product
convention. -/
def twoPoint (W : WightmanTheory) (l : W.Label) (f g : 𝓢(Spacetime, ℂ)) : ℂ :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  let v := W.fields.smear l g W.omega W.omega_mem_field_domain
  inner ℂ (W.fields.op l f v) W.omega

/-- Four-point Wightman function `⟨Φ_l(f₁) Φ_l(f₂) Φ_l(f₃) Φ_l(f₄) Ω, Ω⟩`. -/
def fourPoint (W : WightmanTheory) (l : W.Label)
    (f1 f2 f3 f4 : 𝓢(Spacetime, ℂ)) : ℂ :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  let v1 := W.fields.smear l f4 W.omega W.omega_mem_field_domain
  let v2 := W.fields.smear l f3 v1.1 v1.2
  let v3 := W.fields.smear l f2 v2.1 v2.2
  let v4 := W.fields.smear l f1 v3.1 v3.2
  inner ℂ v4.1 W.omega

/-- Connected four-point function (for a centered label, where the one-point term vanishes). -/
def connected4 (W : WightmanTheory) (l : W.Label)
    (f1 f2 f3 f4 : 𝓢(Spacetime, ℂ)) : ℂ :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  W.fourPoint l f1 f2 f3 f4
    - W.twoPoint l f1 f2 * W.twoPoint l f3 f4
    - W.twoPoint l f1 f3 * W.twoPoint l f2 f4
    - W.twoPoint l f1 f4 * W.twoPoint l f2 f3

end WightmanTheory

/-- Non-triviality: there is a gauge-invariant centered real local field label whose connected
four-point function does not vanish on real Schwartz test functions.  Generalized free fields
(and free fields) obey Wick factorization and fail this predicate. -/
def IsNontrivial (W : WightmanTheory) : Prop :=
  ∃ (l : W.Label) (f1 f2 f3 f4 : 𝓢(Spacetime, ℂ)),
    (∀ f : 𝓢(Spacetime, ℂ), IsRealTest f → W.onePoint l f = 0) ∧
    IsRealTest f1 ∧ IsRealTest f2 ∧ IsRealTest f3 ∧ IsRealTest f4 ∧
    W.connected4 l f1 f2 f3 f4 ≠ 0

/-- Partial derivative of a Schwartz test function in coordinate `ν`. -/
def partialDeriv (ν : Fin 4) (f : 𝓢(Spacetime, ℂ)) : 𝓢(Spacetime, ℂ) :=
  LineDeriv.lineDerivOpCLM ℂ 𝓢(Spacetime, ℂ) (Pi.single ν (1 : ℝ) : Spacetime) f

namespace WightmanTheory

/-- Whether a local field label is real (Hermitian for real test functions). -/
def realLabel (W : WightmanTheory) (l : W.Label) : Prop :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  W.fields.realLabel l

/-- Smeared Ward identity `∑_ν ∂^ν T_{μν} = 0` on the common domain, in terms of a family
`T : Fin 4 → Fin 4 → W.Label`. -/
def WardIdentity (W : WightmanTheory) (T : Fin 4 → Fin 4 → W.Label) : Prop :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  ∀ (μ : Fin 4) (f : 𝓢(Spacetime, ℂ)) (v : W.fields.domain),
    (∑ ν : Fin 4, W.fields.op (T μ ν) (partialDeriv ν f) v) = 0

/-- Non-vanishing of the stress-tensor family as operator-valued distribution. -/
def StressTensorNontrivial (W : WightmanTheory) (T : Fin 4 → Fin 4 → W.Label) : Prop :=
  letI : NormedAddCommGroup W.H := W.normedGroup
  letI : InnerProductSpace ℂ W.H := W.innerSpace
  letI : CompleteSpace W.H := W.completeSpace
  ∃ (μ ν : Fin 4) (f : 𝓢(Spacetime, ℂ)) (v : W.fields.domain),
    W.fields.op (T μ ν) f v ≠ 0

end WightmanTheory

/-- Yang-Mills field-content correspondence (Jaffe-Witten §4 and footnote 1): every label is
realized by a homogeneous gauge-invariant local polynomial of canonical dimension `d`, real
classical polynomials give real (Hermitian) quantum labels, and the quantum canonical dimension
does not exceed the classical dimension `d` (renormalization mixing can lower dimension;
`realize` is not required to be injective). -/
structure YMFieldContent (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [CompactSimpleGaugeAlgebra 𝔤] (W : WightmanTheory) where
  realize : (d : ℕ) → GaugeInvariantLocalPolynomial 𝔤 d → W.Label
  quantumDim : W.Label → ℕ
  realize_real : ∀ (d : ℕ) (p : GaugeInvariantLocalPolynomial 𝔤 d),
    W.realLabel (realize d p)
  dimension_le : ∀ (d : ℕ) (p : GaugeInvariantLocalPolynomial 𝔤 d),
    quantumDim (realize d p) ≤ d
  labels_generated : ∀ l : W.Label,
    ∃ (d : ℕ) (p : GaugeInvariantLocalPolynomial 𝔤 d), l = realize d p

/-- A Yang-Mills theory with gauge Lie algebra `𝔤`: a Wightman theory together with its
field-content correspondence. -/
structure YangMillsTheory (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [CompactSimpleGaugeAlgebra 𝔤] where
  wightman : WightmanTheory
  fieldContent : YMFieldContent 𝔤 wightman

/-- Stress-tensor data: a symmetric Hermitian rank-2 local field whose divergence vanishes
(Ward identity in smeared form), and which is not the zero operator.  This is the v0.2
concrete part of the short-distance package; asymptotic freedom, trace anomaly, and OPE
leading singularities are not yet formalized (see draft fidelity matrix A7). -/
structure StressTensorData (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [CompactSimpleGaugeAlgebra 𝔤] (W : WightmanTheory) where
  stressTensor : Fin 4 → Fin 4 → W.Label
  stress_symmetric : ∀ μ ν : Fin 4, stressTensor μ ν = stressTensor ν μ
  stress_real : ∀ μ ν : Fin 4, W.realLabel (stressTensor μ ν)
  wardIdentity : W.WardIdentity stressTensor
  stress_nontrivial : W.StressTensorNontrivial stressTensor

/-- The v0.2 Yang-Mills target statement (draft): for every compact simple gauge Lie algebra
`𝔤` there is a Yang-Mills Wightman theory with a mass gap, non-triviality, and stress-tensor
data.  The field-content correspondence is carried by `YangMillsTheory`. -/
def YangMillsTarget : Prop :=
  ∀ (𝔤 : Type) [LieRing 𝔤] [LieAlgebra ℝ 𝔤]
    [CompactSimpleGaugeAlgebra 𝔤], ∃ Y : YangMillsTheory 𝔤,
    HasMassGap Y.wightman ∧ IsNontrivial Y.wightman ∧
      Nonempty (StressTensorData 𝔤 Y.wightman)

/-! ## 5. Osterwalder-Schrader Euclidean interface (v0.2 draft) -/

/-- Euclidean point `ℝ⁴`. -/
abbrev EuclidPoint := Fin 4 → ℝ

/-- Configuration of `n` Euclidean points. -/
abbrev EuclidConfig (n : ℕ) := Fin n → EuclidPoint

/-- Euclidean dot product on `ℝ⁴`. -/
def euclidDot (x y : EuclidPoint) : ℝ := ∑ i : Fin 4, x i * y i

/-- Time reflection `(t,x₁,x₂,x₃) ↦ (-t,x₁,x₂,x₃)`. -/
def timeReflect (x : EuclidPoint) : EuclidPoint :=
  fun i => if i = 0 then -x 0 else x i

/-- Orthogonal linear maps of `ℝ⁴` with inverse and dot-product preservation. -/
structure EuclidIso where
  toCLM : EuclidPoint →L[ℝ] EuclidPoint
  inv : EuclidPoint →L[ℝ] EuclidPoint
  inv_left : inv.comp toCLM = 1
  inv_right : toCLM.comp inv = 1
  preserves : ∀ x y : EuclidPoint, euclidDot (toCLM x) (toCLM y) = euclidDot x y

/-- Operations on Euclidean test functions used in the OS axioms: permutations of points,
translations, O(4) rotations, time reflection, tensor products, and reflected pair test
functions, all with pointwise evaluation axioms. -/
structure EuclideanTestOps where
  permute : (n : ℕ) → Equiv.Perm (Fin n) →
    𝓢(EuclidConfig n, ℂ) →L[ℂ] 𝓢(EuclidConfig n, ℂ)
  permute_eval : ∀ (n : ℕ) (σ : Equiv.Perm (Fin n)) (f : 𝓢(EuclidConfig n, ℂ))
    (x : EuclidConfig n), permute n σ f x = f (fun i => x (σ i))
  translate : (n : ℕ) → EuclidPoint →
    𝓢(EuclidConfig n, ℂ) →L[ℂ] 𝓢(EuclidConfig n, ℂ)
  translate_eval : ∀ (n : ℕ) (a : EuclidPoint) (f : 𝓢(EuclidConfig n, ℂ))
    (x : EuclidConfig n), translate n a f x = f (fun i => x i + a)
  rotate : (n : ℕ) → EuclidIso →
    𝓢(EuclidConfig n, ℂ) →L[ℂ] 𝓢(EuclidConfig n, ℂ)
  rotate_eval : ∀ (n : ℕ) (A : EuclidIso) (f : 𝓢(EuclidConfig n, ℂ))
    (x : EuclidConfig n), rotate n A f x = f (fun i => A.inv (x i))
  reflect : (n : ℕ) → 𝓢(EuclidConfig n, ℂ) →L[ℂ] 𝓢(EuclidConfig n, ℂ)
  reflect_eval : ∀ (n : ℕ) (f : 𝓢(EuclidConfig n, ℂ)) (x : EuclidConfig n),
    reflect n f x = star (f (fun i => timeReflect (x i)))
  tensor : (n m : ℕ) → 𝓢(EuclidConfig n, ℂ) → 𝓢(EuclidConfig m, ℂ) →
    𝓢(EuclidConfig (n + m), ℂ)
  tensor_eval : ∀ (n m : ℕ) (f : 𝓢(EuclidConfig n, ℂ)) (g : 𝓢(EuclidConfig m, ℂ))
    (x : EuclidConfig (n + m)),
    tensor n m f g x =
      f (fun i => x (Fin.castAdd m i)) * g (fun j => x (Fin.natAdd n j))
  pair : (n : ℕ) → 𝓢(EuclidConfig n, ℂ) → 𝓢(EuclidConfig n, ℂ) →
    𝓢(EuclidConfig (n + n), ℂ)
  pair_eval : ∀ (n : ℕ) (f g : 𝓢(EuclidConfig n, ℂ)) (x : EuclidConfig (n + n)),
    pair n f g x =
      (reflect n f) (fun i => x (Fin.castAdd n i)) *
        g (fun j => x (Fin.natAdd n j))

/-- Euclidean Schwinger functions: a sequence of tempered distributions `S_n` on `(ℝ⁴)ⁿ`. -/
structure EuclideanData where
  S : (n : ℕ) → 𝓢'(EuclidConfig n, ℂ)

/-- Osterwalder-Schrader axioms (v0.2 partial concrete list): permutation symmetry, Euclidean
translation and O(4) rotation invariance, reflection positivity, and clustering.  Temperedness
is automatic because `S_n` are Mathlib tempered distributions.  Normalization `S_0 = 1` is
represented as a field on the zero-point test function. -/
structure OSAxioms (D : EuclideanData) where
  ops : EuclideanTestOps
  normalization : ∀ (f : 𝓢(EuclidConfig 0, ℂ)) (x : EuclidConfig 0),
    D.S 0 f = f x
  symmetric : ∀ (n : ℕ) (σ : Equiv.Perm (Fin n)) (f : 𝓢(EuclidConfig n, ℂ)),
    D.S n (ops.permute n σ f) = D.S n f
  translationInvariant : ∀ (n : ℕ) (a : EuclidPoint) (f : 𝓢(EuclidConfig n, ℂ)),
    D.S n (ops.translate n a f) = D.S n f
  rotationInvariant : ∀ (n : ℕ) (A : EuclidIso) (f : 𝓢(EuclidConfig n, ℂ)),
    D.S n (ops.rotate n A f) = D.S n f
  reflectionPositive : ∀ (n : ℕ) (f : Fin n → 𝓢(EuclidConfig n, ℂ)),
    (∀ i : Fin n, ∀ x ∈ tsupport ((f i : EuclidConfig n → ℂ)),
      ∀ j : Fin n, 0 < (x j) 0) →
    (∑ i : Fin n, ∑ j : Fin n, D.S (n + n) (ops.pair n (f i) (f j))).re ≥ 0
  cluster : ∀ (n m : ℕ) (f : 𝓢(EuclidConfig n, ℂ)) (g : 𝓢(EuclidConfig m, ℂ)),
    Filter.Tendsto (fun t : ℝ =>
      D.S (n + m) (ops.translate (n + m)
        (Pi.single (1 : Fin 4) t) (ops.tensor n m f g)))
      Filter.atTop (nhds (D.S n f * D.S m g))

/-! ## 6. The target theorem (only `sorry` in this file) -/

/-- **v0.2 draft target theorem.**  `sorry` is the only unproved placeholder in this file.
The final frozen theorem must replace it by a proof with standard axioms only. -/
theorem yangMillsExistenceAndMassGap : YangMillsTarget := by
  sorry

#print axioms yangMillsExistenceAndMassGap

end YangMillsV02
