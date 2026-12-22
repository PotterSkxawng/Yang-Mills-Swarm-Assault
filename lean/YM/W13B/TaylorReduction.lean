import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic

/-!
# report: Taylor-form reduction lemma for H3 (`RG_BRIDGE_ATTEMPT` §3.1)

This file formalizes the elementary core of Lemma 3.1 of
`research/RG_BRIDGE_ATTEMPT.md`: explicit Taylor bounds `(E1)-(E4)` imply the
one-step `(H3a)/(H3b)` contraction/generation estimate.

We state the result in a normed additive group `E` (hence covers the scalar case
`E = ℝ` and finite-dimensional Banach spaces). For `x ≥ X` and `‖R‖ ≤ r0`, the map

    R' = G x + L x R + Q x R R + C x R

satisfies `‖R'‖ ≤ ρ ‖R‖ + Q x^{-q0} + C2 x^{-2} ‖R‖²` with
`ρ = ρ0 + c1/X`, `Q = Q0 + Q1/X`, `C2 = c2 + c3 r0 / X`, and `q = q0`, `κ = 0`
in the notation of `RG_LEMMA_SPEC` `(H3)`. An explicit threshold
`X ≥ 2 c1 / (1 - ρ0)` gives `ρ ≤ (1 + ρ0)/2 < 1`.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W13B

noncomputable section

/-- Constants and hypotheses for the Taylor-form bounds `(E1)-(E4)` of
`RG_BRIDGE_ATTEMPT` §3.1. -/
structure TaylorBounds where
  q0 : ℝ
  Q0 : ℝ
  Q1 : ℝ
  ρ0 : ℝ
  c1 : ℝ
  c2 : ℝ
  c3 : ℝ
  X0 : ℝ
  r0 : ℝ
  hq0 : 0 ≤ q0
  hQ0 : 0 ≤ Q0
  hQ1 : 0 ≤ Q1
  hρ0 : 0 ≤ ρ0
  hρ1 : ρ0 < 1
  hc1 : 0 ≤ c1
  hc2 : 0 ≤ c2
  hc3 : 0 ≤ c3
  hX0 : 0 < X0
  hr0 : 0 ≤ r0

/-- Explicit Taylor data `(E1)-(E4)` on the normed space `E`. The maps `L_x`, `Q_x`,
`C_x` are not required to be linear/bilinear/multilinear here: only the stated
pointwise norm bounds are used. -/
structure TaylorMap (B : TaylorBounds) (E : Type*) [NormedAddCommGroup E] where
  G : ℝ → E
  L : ℝ → E → E
  Q : ℝ → E → E → E
  C : ℝ → E → E
  hG : ∀ x : ℝ, B.X0 ≤ x →
    ‖G x‖ ≤ B.Q0 * x ^ (-B.q0) + B.Q1 * x ^ (-(B.q0 + 1))
  hL : ∀ x : ℝ, B.X0 ≤ x → ∀ u : E,
    ‖L x u‖ ≤ (B.ρ0 + B.c1 / x) * ‖u‖
  hQ : ∀ x : ℝ, B.X0 ≤ x → ∀ u v : E,
    ‖Q x u v‖ ≤ (B.c2 * x ^ (-(2 : ℝ))) * ‖u‖ * ‖v‖
  hC : ∀ x : ℝ, B.X0 ≤ x → ∀ R : E, ‖R‖ ≤ B.r0 →
    ‖C x R‖ ≤ (B.c3 * x ^ (-(3 : ℝ))) * ‖R‖ ^ 3

/-- The block-map right-hand side at `(x, R)`:
`G(x) + L_x R + Q_x(R,R) + C_x(R)`. -/
def TaylorMap.out {B : TaylorBounds} {E : Type*} [NormedAddCommGroup E]
    (F : TaylorMap B E) (x : ℝ) (R : E) : E :=
  F.G x + F.L x R + F.Q x R R + F.C x R

lemma rpow_neg_one_le_inv {X x : ℝ} (hX : 0 < X) (hXx : X ≤ x) :
    x ^ (-(1 : ℝ)) ≤ 1 / X := by
  have hx : 0 < x := lt_of_lt_of_le hX hXx
  rw [Real.rpow_neg_one]
  simpa [one_div] using inv_anti₀ hX hXx

lemma rpow_neg_add_one {x : ℝ} (hx : 0 < x) (q : ℝ) :
    x ^ (-(q + 1)) = x ^ (-q) * x ^ (-(1 : ℝ)) := by
  rw [← Real.rpow_add hx]
  congr 1
  ring

lemma rpow_neg_three {x : ℝ} (hx : 0 < x) :
    x ^ (-(3 : ℝ)) = x ^ (-(2 : ℝ)) * x ^ (-(1 : ℝ)) := by
  rw [← Real.rpow_add hx]
  congr 1
  norm_num

/-- **Lemma 3.1 (H3 reduction, normed-space form).** Under `(E1)-(E4)` at scale
`x ≥ X ≥ X0` and `‖R‖ ≤ r0`, the block-map output satisfies the `(H3b)` bound
with `q = q0`, `κ = 0`, `ρ = ρ0 + c1/X`, `Q = Q0 + Q1/X`,
`C2 = c2 + c3 r0 / X`. -/
theorem taylor_reduction (B : TaylorBounds) {E : Type*} [NormedAddCommGroup E]
    (F : TaylorMap B E) {X : ℝ} (hX0 : B.X0 ≤ X)
    {x : ℝ} (hx : X ≤ x) {R : E} (hR : ‖R‖ ≤ B.r0) :
    ‖F.out x R‖ ≤
      (B.ρ0 + B.c1 / X) * ‖R‖ +
        (B.Q0 + B.Q1 / X) * x ^ (-B.q0) +
        (B.c2 + B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
  have hXpos : 0 < X := lt_of_lt_of_le B.hX0 hX0
  have hxpos : 0 < x := lt_of_lt_of_le hXpos hx
  have hBx : B.X0 ≤ x := le_trans hX0 hx
  have hx1 : x ^ (-(1 : ℝ)) ≤ 1 / X := rpow_neg_one_le_inv hXpos hx
  have hx1_nonneg : 0 ≤ x ^ (-(1 : ℝ)) := Real.rpow_nonneg hxpos.le (-1)
  have hx2_nonneg : 0 ≤ x ^ (-(2 : ℝ)) := Real.rpow_nonneg hxpos.le (-2)
  have hxq_nonneg : 0 ≤ x ^ (-B.q0) := Real.rpow_nonneg hxpos.le (-B.q0)
  -- (E1): absorb the Q1 term into Q0 + Q1/X
  have hG' : ‖F.G x‖ ≤ (B.Q0 + B.Q1 / X) * x ^ (-B.q0) := by
    have h1 : B.Q1 * x ^ (-(B.q0 + 1)) ≤ B.Q1 * (x ^ (-B.q0) * (1 / X)) := by
      rw [rpow_neg_add_one hxpos B.q0]
      exact mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hx1 hxq_nonneg) B.hQ1
    have h2 : B.Q1 * (x ^ (-B.q0) * (1 / X)) = (B.Q1 / X) * x ^ (-B.q0) := by
      field_simp
    have hE1 := F.hG x hBx
    calc ‖F.G x‖ ≤ B.Q0 * x ^ (-B.q0) + B.Q1 * x ^ (-(B.q0 + 1)) := hE1
      _ ≤ B.Q0 * x ^ (-B.q0) + B.Q1 * (x ^ (-B.q0) * (1 / X)) := by linarith
      _ = (B.Q0 + B.Q1 / X) * x ^ (-B.q0) := by rw [h2]; ring
  -- (E2): absorb the c1/x term into c1/X
  have hL' : ‖F.L x R‖ ≤ (B.ρ0 + B.c1 / X) * ‖R‖ := by
    have hratio : B.c1 / x ≤ B.c1 / X :=
      div_le_div_of_nonneg_left B.hc1 hXpos hx
    have hcoef : B.ρ0 + B.c1 / x ≤ B.ρ0 + B.c1 / X := by linarith
    have hcoef_nonneg : 0 ≤ B.ρ0 + B.c1 / x := by
      have : 0 ≤ B.c1 / x := div_nonneg B.hc1 hxpos.le
      linarith [B.hρ0]
    calc ‖F.L x R‖ ≤ (B.ρ0 + B.c1 / x) * ‖R‖ := F.hL x hBx R
      _ ≤ (B.ρ0 + B.c1 / X) * ‖R‖ :=
        mul_le_mul_of_nonneg_right hcoef (norm_nonneg R)
  -- (E3): quadratic term
  have hQ' : ‖F.Q x R R‖ ≤ B.c2 * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
    calc ‖F.Q x R R‖ ≤ (B.c2 * x ^ (-(2 : ℝ))) * ‖R‖ * ‖R‖ := F.hQ x hBx R R
      _ = B.c2 * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by ring
  -- (E4): cubic term absorbed via ‖R‖ ≤ r0 and x^{-3} ≤ x^{-2}/X
  have hC' : ‖F.C x R‖ ≤ (B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
    have hR2 : 0 ≤ ‖R‖ ^ 2 := sq_nonneg _
    have hcube : ‖R‖ ^ 3 ≤ B.r0 * ‖R‖ ^ 2 := by
      calc ‖R‖ ^ 3 = ‖R‖ * ‖R‖ ^ 2 := by ring
        _ ≤ B.r0 * ‖R‖ ^ 2 := mul_le_mul_of_nonneg_right hR hR2
    have hx3 : B.c3 * x ^ (-(3 : ℝ)) ≤ B.c3 * (x ^ (-(2 : ℝ)) * (1 / X)) := by
      rw [rpow_neg_three hxpos]
      exact mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hx1 hx2_nonneg) B.hc3
    have hcoef_pos : 0 ≤ B.c3 * (x ^ (-(2 : ℝ)) * (1 / X)) :=
      mul_nonneg B.hc3 (mul_nonneg hx2_nonneg (one_div_pos.mpr hXpos).le)
    calc ‖F.C x R‖ ≤ (B.c3 * x ^ (-(3 : ℝ))) * ‖R‖ ^ 3 := F.hC x hBx R hR
      _ ≤ (B.c3 * (x ^ (-(2 : ℝ)) * (1 / X))) * ‖R‖ ^ 3 := by
          exact mul_le_mul_of_nonneg_right hx3 (by positivity)
      _ ≤ (B.c3 * (x ^ (-(2 : ℝ)) * (1 / X))) * (B.r0 * ‖R‖ ^ 2) := by
          exact mul_le_mul_of_nonneg_left hcube hcoef_pos
      _ = (B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
          field_simp
  -- Combine via the triangle inequality
  have htri : ‖F.out x R‖ ≤
      ‖F.G x‖ + ‖F.L x R‖ + ‖F.Q x R R‖ + ‖F.C x R‖ := by
    unfold TaylorMap.out
    calc ‖F.G x + F.L x R + F.Q x R R + F.C x R‖
        ≤ ‖F.G x + F.L x R + F.Q x R R‖ + ‖F.C x R‖ := norm_add_le _ _
      _ ≤ (‖F.G x + F.L x R‖ + ‖F.Q x R R‖) + ‖F.C x R‖ := by
          linarith [norm_add_le (F.G x + F.L x R) (F.Q x R R)]
      _ ≤ ((‖F.G x‖ + ‖F.L x R‖) + ‖F.Q x R R‖) + ‖F.C x R‖ := by
          linarith [norm_add_le (F.G x) (F.L x R)]
  have hcomb : ‖F.G x‖ + ‖F.L x R‖ + ‖F.Q x R R‖ + ‖F.C x R‖ ≤
      (B.Q0 + B.Q1 / X) * x ^ (-B.q0) +
        (B.ρ0 + B.c1 / X) * ‖R‖ +
        B.c2 * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 +
        (B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
    linarith
  calc ‖F.out x R‖ ≤ _ := le_trans htri hcomb
    _ = (B.ρ0 + B.c1 / X) * ‖R‖ +
          (B.Q0 + B.Q1 / X) * x ^ (-B.q0) +
          (B.c2 + B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by ring

/-- Explicit sufficient threshold: if `2 c1 / (1 - ρ0) ≤ X`, then
`ρ = ρ0 + c1 / X ≤ (1 + ρ0)/2 < 1`. -/
lemma rho_le_half (B : TaylorBounds) {X : ℝ} (hXpos : 0 < X)
    (hX : 2 * B.c1 / (1 - B.ρ0) ≤ X) :
    B.ρ0 + B.c1 / X ≤ (1 + B.ρ0) / 2 := by
  have hden : 0 < 1 - B.ρ0 := by linarith [B.hρ1]
  have hmul : 2 * B.c1 ≤ X * (1 - B.ρ0) := by
    have := (div_le_iff₀ hden).mp hX
    linarith
  have hc : B.c1 / X ≤ (1 - B.ρ0) / 2 := by
    rw [div_le_iff₀ hXpos]
    linarith
  linarith

lemma rho_half_lt_one (B : TaylorBounds) : (1 + B.ρ0) / 2 < 1 := by
  linarith [B.hρ1]

/-- **Explicit-threshold corollary**: with `X ≥ max X0 (2 c1/(1-ρ0))`,
`(E1)-(E4)` imply the `(H3)` estimate with `ρ ≤ (1 + ρ0)/2 < 1`. -/
theorem taylor_reduction_threshold (B : TaylorBounds) {E : Type*} [NormedAddCommGroup E]
    (F : TaylorMap B E) {X : ℝ}
    (hX0 : B.X0 ≤ X) (hXc : 2 * B.c1 / (1 - B.ρ0) ≤ X)
    {x : ℝ} (hx : X ≤ x) {R : E} (hR : ‖R‖ ≤ B.r0) :
    B.ρ0 + B.c1 / X < 1 ∧
    ‖F.out x R‖ ≤
      (B.ρ0 + B.c1 / X) * ‖R‖ +
        (B.Q0 + B.Q1 / X) * x ^ (-B.q0) +
        (B.c2 + B.c3 * B.r0 / X) * x ^ (-(2 : ℝ)) * ‖R‖ ^ 2 := by
  have hXpos : 0 < X := lt_of_lt_of_le B.hX0 hX0
  have hlt : B.ρ0 + B.c1 / X < 1 :=
    lt_of_le_of_lt (rho_le_half B hXpos hXc) (rho_half_lt_one B)
  exact ⟨hlt, taylor_reduction B F hX0 hx hR⟩

end

end YM.W13B
