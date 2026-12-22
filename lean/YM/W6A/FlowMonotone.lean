import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import YM.W5B.ReferenceOrbit

/-!
# Propagation of one-step monotonicity `(H4)` to the `N`-step flow map

This file formalizes the scalar propagation step left open in report: the one-step
smoothness/monotonicity hypothesis `(H4)` of `RG_LEMMA_SPEC` §2.2 (the map
`x ↦ x'` is `C¹` on `[X_0, ∞)` with `∂_x x' ≥ 1/2`) implies continuity and strict
monotonicity of the `N`-step flow map, by induction over `N`.

* `OneStepH4 T X`: `T` is differentiable on `[X, ∞)` with `deriv T x ≥ 1/2` there.
* `oneStepH4_strongExpand`: `(H4)` implies strong expansion
  `T y - T x ≥ (y - x)/2` for `X ≤ x ≤ y` (mean value theorem).
* `StrongExpandOn T X`: the order-theoretic strong expansion hypothesis.
* `flowIter T N`: the `N`-fold iterate of `T`.
* `flowIter_expand`, `flowIter_lt_of_lt`: `N`-step expansion
  `F_N y - F_N x ≥ (y - x)/2^N`, strict monotonicity for `x < y`, assuming the
  orbits stay in `[X, ∞)`.
* `flowIter_continuousOn`: `N`-step continuity from one-step continuity, assuming
  the orbits stay in `[X, ∞)`.
* `shooting_from_oneStepH4`: Corollary 4.2(1) exact shooting from `(H4)`, with
  continuity and strict monotonicity of the terminal map proved rather than assumed.

All declarations are fully proved; no placeholders, no additional assumptions, no native evaluation.
-/

namespace YM.W6A

noncomputable section

open scoped BigOperators

/-- One-step strong expansion on `[X, ∞)`: `T` increases differences by at least
a factor `1/2`, i.e. `T y - T x ≥ (y - x)/2` whenever `X ≤ x ≤ y`. -/
def StrongExpandOn (T : ℝ → ℝ) (X : ℝ) : Prop :=
  ∀ x y : ℝ, X ≤ x → x ≤ y → (y - x) / 2 ≤ T y - T x

/-- One-step differentiability/monotonicity hypothesis `(H4)` in scalar form:
`T` is differentiable on `[X, ∞)` and `deriv T x ≥ 1/2` for all `x ≥ X`. -/
def OneStepH4 (T : ℝ → ℝ) (X : ℝ) : Prop :=
  DifferentiableOn ℝ T (Set.Ici X) ∧ ∀ x : ℝ, X ≤ x → (1 / 2 : ℝ) ≤ deriv T x

lemma oneStepH4_continuousOn {T : ℝ → ℝ} {X : ℝ} (h : OneStepH4 T X) :
    ContinuousOn T (Set.Ici X) :=
  h.1.continuousOn

/-- `(H4)` implies strong expansion via the mean value theorem applied to `T`. -/
theorem oneStepH4_strongExpand {T : ℝ → ℝ} {X : ℝ} (h : OneStepH4 T X) :
    StrongExpandOn T X := by
  intro x y hx hxy
  have hy : y ∈ Set.Ici X := le_trans hx hxy
  have hderiv : ∀ z ∈ interior (Set.Ici X), (1 / 2 : ℝ) ≤ deriv T z := by
    intro z hz
    rw [interior_Ici] at hz
    exact h.2 z (le_of_lt hz)
  have hdiff : DifferentiableOn ℝ T (interior (Set.Ici X)) :=
    h.1.mono interior_subset
  have hmain := (convex_Ici X).mul_sub_le_image_sub_of_le_deriv
    h.1.continuousOn hdiff hderiv x hx y hy hxy
  linarith

/-- `N`-step iterate of a one-step scalar map `T`. -/
def flowIter (T : ℝ → ℝ) : ℕ → ℝ → ℝ
  | 0, x => x
  | n + 1, x => T (flowIter T n x)

@[simp] lemma flowIter_zero (T : ℝ → ℝ) (x : ℝ) : flowIter T 0 x = x := rfl

@[simp] lemma flowIter_succ (T : ℝ → ℝ) (n : ℕ) (x : ℝ) :
    flowIter T (n + 1) x = T (flowIter T n x) := rfl

/-- Shifting the initial point by one step: `T^[n+1] x = T^[n] (T x)`. -/
lemma flowIter_succ_left (T : ℝ → ℝ) (n : ℕ) (x : ℝ) :
    flowIter T (n + 1) x = flowIter T n (T x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
      rw [flowIter_succ T (n + 1) x, ih x, flowIter_succ T n (T x)]

/-- `N`-step expansion and order preservation: if both orbits stay in `[X, ∞)`
for `k ≤ N`, then `F_N a ≤ F_N b` and `F_N b - F_N a ≥ (b - a)/2^N`. -/
theorem flowIter_expand {T : ℝ → ℝ} {X : ℝ} (hT : StrongExpandOn T X) :
    ∀ (N : ℕ) {a b : ℝ}, a ≤ b →
      (∀ k ≤ N, X ≤ flowIter T k a) → (∀ k ≤ N, X ≤ flowIter T k b) →
      flowIter T N a ≤ flowIter T N b ∧
        (b - a) / (2 : ℝ) ^ N ≤ flowIter T N b - flowIter T N a := by
  intro N
  induction N with
  | zero =>
      intro a b hab ha hb
      exact ⟨hab, by simp⟩
  | succ N ih =>
      intro a b hab ha hb
      have ha0 : X ≤ a := by simpa using ha 0 (Nat.zero_le _)
      have hb0 : X ≤ b := by simpa using hb 0 (Nat.zero_le _)
      have hexp0 : (b - a) / 2 ≤ T b - T a := hT a b ha0 hab
      have hTab : T a ≤ T b := by linarith
      have ha' : ∀ k ≤ N, X ≤ flowIter T k (T a) := by
        intro k hk
        rw [← flowIter_succ_left]
        exact ha (k + 1) (Nat.succ_le_succ hk)
      have hb' : ∀ k ≤ N, X ≤ flowIter T k (T b) := by
        intro k hk
        rw [← flowIter_succ_left]
        exact hb (k + 1) (Nat.succ_le_succ hk)
      have hih := ih hTab ha' hb'
      constructor
      · have h1 : flowIter T N (T a) ≤ flowIter T N (T b) := hih.1
        rwa [flowIter_succ_left, flowIter_succ_left]
      · have h2 := hih.2
        rw [flowIter_succ_left, flowIter_succ_left]
        have hsplit : (b - a) / (2 : ℝ) ^ (N + 1) = ((b - a) / 2) / (2 : ℝ) ^ N := by
          rw [pow_succ']
          field_simp
        calc (b - a) / (2 : ℝ) ^ (N + 1)
            = ((b - a) / 2) / (2 : ℝ) ^ N := hsplit
          _ ≤ (T b - T a) / (2 : ℝ) ^ N :=
              div_le_div_of_nonneg_right hexp0 (by positivity)
          _ ≤ flowIter T N (T b) - flowIter T N (T a) := h2

/-- Strict monotonicity of the `N`-step flow map on orbits that stay in `[X, ∞)`. -/
theorem flowIter_lt_of_lt {T : ℝ → ℝ} {X : ℝ} (hT : StrongExpandOn T X)
    (N : ℕ) {a b : ℝ} (hab : a < b)
    (ha : ∀ k ≤ N, X ≤ flowIter T k a) (hb : ∀ k ≤ N, X ≤ flowIter T k b) :
    flowIter T N a < flowIter T N b := by
  have h := flowIter_expand hT N (le_of_lt hab) ha hb
  have hpos : 0 < (b - a) / (2 : ℝ) ^ N :=
    div_pos (sub_pos.mpr hab) (by positivity)
  linarith [h.2]

/-- `N`-step continuity from one-step continuity on `[X, ∞)`, assuming the whole
family of orbits stays in `[X, ∞)` for `k ≤ N`. -/
theorem flowIter_continuousOn {T : ℝ → ℝ} {X : ℝ}
    (hT : ContinuousOn T (Set.Ici X)) :
    ∀ (N : ℕ) {lo hi : ℝ},
      (∀ a ∈ Set.Icc lo hi, ∀ k ≤ N, X ≤ flowIter T k a) →
      ContinuousOn (flowIter T N) (Set.Icc lo hi) := by
  intro N
  induction N with
  | zero =>
      intro lo hi _
      change ContinuousOn (fun x : ℝ => x) (Set.Icc lo hi)
      exact continuousOn_id
  | succ N ih =>
      intro lo hi hstay
      have hN : ContinuousOn (flowIter T N) (Set.Icc lo hi) :=
        ih (fun a ha k hk => hstay a ha k (Nat.le_succ_of_le hk))
      have hcomp : ContinuousOn (T ∘ flowIter T N) (Set.Icc lo hi) :=
        hT.comp hN (fun a ha => hstay a ha N (Nat.le_succ N))
      show ContinuousOn (fun a => T (flowIter T N a)) (Set.Icc lo hi)
      exact hcomp

theorem oneStepH4_iter_continuousOn {T : ℝ → ℝ} {X : ℝ} (h : OneStepH4 T X)
    (N : ℕ) {lo hi : ℝ}
    (hstay : ∀ a ∈ Set.Icc lo hi, ∀ k ≤ N, X ≤ flowIter T k a) :
    ContinuousOn (flowIter T N) (Set.Icc lo hi) :=
  flowIter_continuousOn (oneStepH4_continuousOn h) N hstay

/-- **Corollary 4.2(1)** (exact shooting from `(H4)`): if the scalar one-step map `T`
satisfies `(H4)` on `[X_*, ∞)`, the orbits `x_k(a) = T^[k](a)` satisfy the tube
one-step hypotheses for `a ∈ [lo, hi]`, start in the tube, start at least
`X_* + (3A/2)N`, and the terminal values bracket `h`, then there is a unique
`aStar ∈ [lo, hi]` with `T^[N](aStar) = h` and all iterates of that orbit lie in `I_*`.

The propagation of `(H4)` to continuity and strict monotonicity of the terminal map
is proved (not assumed) in `flowIter_continuousOn` and `flowIter_lt_of_lt`. -/
theorem shooting_from_oneStepH4 (P : YM.W5B.TubeParams) (N : ℕ) (lo hi h : ℝ)
    (hlohi : lo ≤ hi) (T : ℝ → ℝ) (r : ℝ → ℕ → ℝ)
    (hH4 : OneStepH4 T P.X)
    (hstep : ∀ a ∈ Set.Icc lo hi, ∀ k, YM.W5B.Step P (flowIter T k a) (r a k)
      (flowIter T (k + 1) a) (r a (k + 1)))
    (htube0 : ∀ a ∈ Set.Icc lo hi, YM.W5B.Tube P a (r a 0))
    (hfar : ∀ a ∈ Set.Icc lo hi, P.X + (3 * P.A / 2) * (N : ℝ) ≤ a)
    (hlo : flowIter T N lo ≤ h) (hhi : h ≤ flowIter T N hi) :
    ∃ aStar ∈ Set.Icc lo hi, flowIter T N aStar = h ∧
      (∀ k ≤ N, YM.W5B.Tube P (flowIter T k aStar) (r aStar k)) ∧
      (∀ b ∈ Set.Icc lo hi, flowIter T N b = h → b = aStar) := by
  have hTubeAll : ∀ a ∈ Set.Icc lo hi, ∀ k ≤ N,
      YM.W5B.Tube P (flowIter T k a) (r a k) := by
    intro a ha k hk
    have hinv := YM.W5B.tube_forward_invariance P N (fun j => flowIter T j a) (r a)
      (hstep a ha) (htube0 a ha) (hfar a ha)
    exact (hinv k hk).1
  have hstay : ∀ a ∈ Set.Icc lo hi, ∀ k ≤ N, P.X ≤ flowIter T k a :=
    fun a ha k hk => (hTubeAll a ha k hk).1
  have hcont : ContinuousOn (flowIter T N) (Set.Icc lo hi) :=
    oneStepH4_iter_continuousOn hH4 N hstay
  have hmono : StrictMonoOn (flowIter T N) (Set.Icc lo hi) := by
    intro a ha b hb hab
    exact flowIter_lt_of_lt (oneStepH4_strongExpand hH4) N hab
      (hstay a ha) (hstay b hb)
  obtain ⟨aStar, haStar, hval, huniq⟩ :=
    YM.W5B.shooting_ivt hlohi hcont hmono hlo hhi
  exact ⟨aStar, haStar, hval, hTubeAll aStar haStar, huniq⟩

/-- Non-vacuity of `(H4)`: the scalar two-loop map `x ↦ x - A - B/x` on `[X, ∞)`
with `X > 0` and `B ≥ 0` satisfies `OneStepH4` (derivative `1 + B/x² ≥ 1 ≥ 1/2`). -/
lemma oneStepH4_twoLoopMap (A B X : ℝ) (hX : 0 < X) (hB : 0 ≤ B) :
    OneStepH4 (fun x : ℝ => x - A - B / x) X := by
  constructor
  · intro x hx
    have hxne : x ≠ 0 := ne_of_gt (lt_of_lt_of_le hX hx)
    have h1 : DifferentiableAt ℝ (fun y : ℝ => y - A) x := differentiableAt_id.sub_const A
    have h2 : DifferentiableAt ℝ (fun y : ℝ => B / y) x :=
      (differentiableAt_const B).div differentiableAt_id hxne
    exact (h1.sub h2).differentiableWithinAt
  · intro x hx
    have hxpos : 0 < x := lt_of_lt_of_le hX hx
    have hxne : x ≠ 0 := hxpos.ne'
    have hderiv : deriv (fun y : ℝ => y - A - B / y) x = 1 + B / x ^ 2 := by
      have hd2 : HasDerivAt (fun y : ℝ => B / y) (-(B / x ^ 2)) x := by
        have hinv : HasDerivAt (fun y : ℝ => y⁻¹) (-(x ^ 2)⁻¹) x :=
          hasDerivAt_inv hxne
        have hmul := hinv.const_mul B
        have hfun : (fun y : ℝ => B * y⁻¹) = (fun y : ℝ => B / y) := by
          ext y; rw [div_eq_mul_inv]
        rw [hfun] at hmul
        convert hmul using 1
        ring
      have hd1 : HasDerivAt (fun y : ℝ => y - A) 1 x :=
        (hasDerivAt_id x).sub_const A
      have hd := hd1.sub hd2
      have hfun : (fun y : ℝ => y - A - B / y) =
          ((fun y : ℝ => y - A) - fun y : ℝ => B / y) := by
        ext y; rfl
      rw [hfun, hd.deriv]
      ring
    rw [hderiv]
    have hsq : 0 ≤ B / x ^ 2 := div_nonneg hB (sq_nonneg x)
    linarith

end

end YM.W6A
