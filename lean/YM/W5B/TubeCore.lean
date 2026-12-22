import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic

/-!
# Scalar invariant-tube core of Route R1 Lemma R1-L1 (RG_LEMMA_SPEC §3, §4.1, §4.2)

This file formalizes the scalar/deterministic part of the invariant-tube argument
of `research/RG_LEMMA_SPEC.md`:

* the tube `I_* = {(x,r) : x ≥ X_* ∧ 0 ≤ r ∧ r ≤ η x^{-q}}` and interior
  `I_*^+ = {x ≥ X_* + 3A/2}`;
* the one-step hypotheses `(H2)` (flow remainder) and `(H3b)` (remainder norm bound),
  packaged as predicates `FlowStep` and `RemStep`;
* conditions `(C1)`, `(C1')`, `(C2)`, `(C3)` of §3, with `η = 3Q/(1-ρ)`;
* `error_le`, `one_step_bounds`, `one_step_closure` (Lemma 1), `one_step_boundary`;
* `tube_forward_invariance` (Theorem 2(2));
* `exit_time_exists`, `stopping_time_bounds` (Theorem 2(1,3));
* an explicit rational witness `witnessParams : TubeParams` showing the hypotheses
  are non-vacuous, plus a concrete one-step instance.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W5B

noncomputable section

open scoped BigOperators

/-- Bundled constants and explicit inequalities `(C1)-(C3)` of `RG_LEMMA_SPEC` §3. -/
structure TubeParams where
  A : ℝ
  B : ℝ
  Cx : ℝ
  p : ℝ
  ρ : ℝ
  q : ℝ
  Q : ℝ
  κ : ℝ
  C2 : ℝ
  X : ℝ
  r0 : ℝ
  η : ℝ
  hA : 0 < A
  hB : 0 < B
  hCx : 0 ≤ Cx
  hp : 2 ≤ p
  hρ0 : 0 ≤ ρ
  hρ1 : ρ < 1
  hq0 : 0 ≤ q
  hq2 : q ≤ 2
  hQ : 0 < Q
  hκ : 0 ≤ κ
  hC2c : 0 ≤ C2
  hX0 : 0 < X
  hη : η = 3 * Q / (1 - ρ)
  condC1 : η * X ^ (-q) ≤ r0
  condC1' : 3 * A / 2 < X
  condC2 : B / X + Cx * (X ^ (-p) + η * X ^ (-(q + 2)) + η ^ 2 * X ^ (-(2 * q + 3))) ≤ A / 2
  condC3 : κ * η * X ^ (-(2 : ℝ)) + C2 * η ^ 2 * X ^ (-(q + 2)) ≤ 2 * Q

namespace TubeParams

variable (P : TubeParams)

lemma eta_pos : 0 < P.η := by
  rw [P.hη]
  have h1 : 0 < 1 - P.ρ := by linarith [P.hρ1]
  have h2 : 0 < 3 * P.Q := by linarith [P.hQ]
  exact div_pos h2 h1

lemma one_minus_rho_pos : 0 < 1 - P.ρ := by linarith [P.hρ1]

/-- Relation `(3.5)` of the spec: `ρ η + Q + 2 Q = η`. -/
lemma rho_eta_add_three_Q : P.ρ * P.η + P.Q + 2 * P.Q = P.η := by
  rw [P.hη]
  have h : (1 - P.ρ) ≠ 0 := ne_of_gt P.one_minus_rho_pos
  field_simp [h]
  ring

end TubeParams

/-- The invariant tube `I_*`. -/
def Tube (P : TubeParams) (x r : ℝ) : Prop :=
  P.X ≤ x ∧ 0 ≤ r ∧ r ≤ P.η * x ^ (-P.q)

/-- The interior tube `I_*^+` (`x ≥ X_* + 3A/2`). -/
def Interior (P : TubeParams) (x : ℝ) : Prop :=
  P.X + 3 * P.A / 2 ≤ x

/-- One-step flow remainder hypothesis `(H2)`:
`x' = x - A - B/x + e` with
`|e| ≤ Cx (x^{-p} + x^{-2} r + x^{-3} r²)`. -/
def FlowStep (P : TubeParams) (x r x' : ℝ) : Prop :=
  ∃ e : ℝ, x' = x - P.A - P.B / x + e ∧
    |e| ≤ P.Cx * (x ^ (-P.p) + x ^ (-(2 : ℝ)) * r + x ^ (-(3 : ℝ)) * r ^ 2)

/-- One-step remainder-norm bound `(H3b)`:
`0 ≤ r'` and `r' ≤ ρ r + Q x^{-q} + κ x^{-2} r + C2 x^{-2} r²`. -/
def RemStep (P : TubeParams) (x r r' : ℝ) : Prop :=
  0 ≤ r' ∧
    r' ≤ P.ρ * r + P.Q * x ^ (-P.q) + P.κ * x ^ (-(2 : ℝ)) * r +
      P.C2 * x ^ (-(2 : ℝ)) * r ^ 2

/-- Combined scalar one-step hypothesis. -/
def Step (P : TubeParams) (x r x' r' : ℝ) : Prop :=
  FlowStep P x r x' ∧ RemStep P x r r'

/-! ### Elementary real-power helper lemmas -/

lemma rpow_neg_le_of_le {X x s : ℝ} (hX : 0 < X) (hXx : X ≤ x) (hs : 0 ≤ s) :
    x ^ (-s) ≤ X ^ (-s) :=
  Real.rpow_le_rpow_of_nonpos hX hXx (by linarith)

lemma rpow_neg_le_of_le' {x' x q : ℝ} (hx' : 0 < x') (hx'x : x' ≤ x) (hq : 0 ≤ q) :
    x ^ (-q) ≤ x' ^ (-q) :=
  Real.rpow_le_rpow_of_nonpos hx' hx'x (by linarith)

lemma rpow_neg_sq (x : ℝ) (hx : 0 < x) (q : ℝ) :
    (x ^ (-q)) ^ 2 = x ^ (-(2 * q)) := by
  rw [sq, ← Real.rpow_add hx]
  congr 1
  ring

lemma rpow_mul_neg_neg (x : ℝ) (hx : 0 < x) (a b : ℝ) :
    x ^ (-a) * x ^ (-b) = x ^ (-(a + b)) := by
  rw [← Real.rpow_add hx]
  congr 1
  ring

lemma rpow_neg_two_mul_rpow_neg (x : ℝ) (hx : 0 < x) (q : ℝ) :
    x ^ (-(2 : ℝ)) * x ^ (-q) = x ^ (-(q + 2)) := by
  rw [rpow_mul_neg_neg x hx 2 q]
  congr 1
  ring

lemma rpow_neg_two_mul_rpow_neg_sq (x : ℝ) (hx : 0 < x) (q : ℝ) :
    x ^ (-(2 : ℝ)) * (x ^ (-q)) ^ 2 = x ^ (-q) * x ^ (-(q + 2)) := by
  rw [rpow_neg_sq x hx q]
  have h1 : x ^ (-(2 : ℝ)) * x ^ (-(2 * q)) = x ^ (-(2 * q + 2)) := by
    rw [← Real.rpow_add hx]
    congr 1
    ring
  have h2 : x ^ (-q) * x ^ (-(q + 2)) = x ^ (-(2 * q + 2)) := by
    rw [← Real.rpow_add hx]
    congr 1
    ring
  rw [h1, h2]

/-! ### One-step error and remainder bounds -/

/-- Bound on the `(H2)` error `e` inside the tube. -/
lemma error_le (P : TubeParams) {x r e : ℝ}
    (hx : P.X ≤ x) (hr0 : 0 ≤ r) (hr : r ≤ P.η * x ^ (-P.q))
    (he : |e| ≤ P.Cx * (x ^ (-P.p) + x ^ (-(2 : ℝ)) * r + x ^ (-(3 : ℝ)) * r ^ 2)) :
    |e| ≤ P.Cx * (P.X ^ (-P.p) + P.η * P.X ^ (-(P.q + 2)) +
      P.η ^ 2 * P.X ^ (-(2 * P.q + 3))) := by
  have hX := P.hX0
  have hxpos : 0 < x := lt_of_lt_of_le hX hx
  have hq0 := P.hq0
  have hηpos := P.eta_pos
  -- first term
  have ht1 : x ^ (-P.p) ≤ P.X ^ (-P.p) :=
    rpow_neg_le_of_le hX hx (le_trans (by norm_num) P.hp)
  -- second term `x^{-2} r`
  have hr_le : x ^ (-(2 : ℝ)) * r ≤ P.η * x ^ (-(P.q + 2)) := by
    have h0 : 0 ≤ x ^ (-(2 : ℝ)) := Real.rpow_nonneg hxpos.le (-2)
    calc x ^ (-(2 : ℝ)) * r ≤ x ^ (-(2 : ℝ)) * (P.η * x ^ (-P.q)) :=
          mul_le_mul_of_nonneg_left hr h0
      _ = P.η * (x ^ (-(2 : ℝ)) * x ^ (-P.q)) := by ring
      _ = P.η * x ^ (-(P.q + 2)) := by
          rw [rpow_neg_two_mul_rpow_neg x hxpos P.q]
  have ht2 : x ^ (-(2 : ℝ)) * r ≤ P.η * P.X ^ (-(P.q + 2)) := by
    have hXle : x ^ (-(P.q + 2)) ≤ P.X ^ (-(P.q + 2)) :=
      rpow_neg_le_of_le hX hx (by linarith)
    exact hr_le.trans (mul_le_mul_of_nonneg_left hXle (le_of_lt hηpos))
  -- third term `x^{-3} r²`
  have hr_sq : r ^ 2 ≤ P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by
    calc r ^ 2 ≤ (P.η * x ^ (-P.q)) ^ 2 := pow_le_pow_left₀ hr0 hr 2
      _ = P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by ring
  have hr2_le : x ^ (-(3 : ℝ)) * r ^ 2 ≤ P.η ^ 2 * x ^ (-(2 * P.q + 3)) := by
    have h0 : 0 ≤ x ^ (-(3 : ℝ)) := Real.rpow_nonneg hxpos.le (-3)
    calc x ^ (-(3 : ℝ)) * r ^ 2
        ≤ x ^ (-(3 : ℝ)) * (P.η ^ 2 * (x ^ (-P.q)) ^ 2) :=
          mul_le_mul_of_nonneg_left hr_sq h0
      _ = P.η ^ 2 * (x ^ (-(3 : ℝ)) * (x ^ (-P.q)) ^ 2) := by ring
      _ = P.η ^ 2 * x ^ (-(2 * P.q + 3)) := by
          rw [rpow_neg_sq x hxpos P.q]
          have h3 : x ^ (-(3 : ℝ)) * x ^ (-(2 * P.q)) = x ^ (-(2 * P.q + 3)) := by
            rw [← Real.rpow_add hxpos]
            congr 1
            ring
          rw [h3]
  have ht3 : x ^ (-(3 : ℝ)) * r ^ 2 ≤ P.η ^ 2 * P.X ^ (-(2 * P.q + 3)) := by
    have hXle : x ^ (-(2 * P.q + 3)) ≤ P.X ^ (-(2 * P.q + 3)) :=
      rpow_neg_le_of_le hX hx (by linarith)
    exact hr2_le.trans (mul_le_mul_of_nonneg_left hXle (sq_nonneg P.η))
  calc |e| ≤ P.Cx * (x ^ (-P.p) + x ^ (-(2 : ℝ)) * r + x ^ (-(3 : ℝ)) * r ^ 2) := he
    _ ≤ P.Cx * (P.X ^ (-P.p) + P.η * P.X ^ (-(P.q + 2)) +
          P.η ^ 2 * P.X ^ (-(2 * P.q + 3))) := by
        apply mul_le_mul_of_nonneg_left _ P.hCx
        linarith

/-- One-step quantitative bounds inside the tube (Lemma 1 core):
`x' ∈ [x - 3A/2, x - A/2]`, `x' > 0`, and `r' ≤ η (x')^{-q}`. -/
theorem one_step_bounds (P : TubeParams) {x r x' r' : ℝ}
    (htube : Tube P x r)
    (hflow : FlowStep P x r x') (hrem : RemStep P x r r') :
    x - 3 * P.A / 2 ≤ x' ∧ x' ≤ x - P.A / 2 ∧
      0 < x' ∧ r' ≤ P.η * x' ^ (-P.q) := by
  obtain ⟨hXx, hr0, hr⟩ := htube
  obtain ⟨e, hx'eq, he⟩ := hflow
  obtain ⟨hr'0, hr'le⟩ := hrem
  have hX := P.hX0
  have hq0 := P.hq0
  have hxpos : 0 < x := lt_of_lt_of_le hX hXx
  have hηpos := P.eta_pos
  -- error bound and `B/x - e`
  have herr := error_le P hXx hr0 hr he
  have hBdiv : P.B / x ≤ P.B / P.X := by
    exact div_le_div_of_nonneg_left P.hB.le hX hXx
  have hBpos : 0 < P.B / x := div_pos P.hB hxpos
  have hBxe_abs : |P.B / x - e| ≤ P.B / x + |e| := by
    rw [abs_le]
    constructor <;> linarith [le_abs_self e, neg_abs_le e, abs_nonneg e]
  have hBxe_le : |P.B / x - e| ≤ P.A / 2 := by
    calc |P.B / x - e| ≤ P.B / x + |e| := hBxe_abs
      _ ≤ P.B / P.X + P.Cx * (P.X ^ (-P.p) + P.η * P.X ^ (-(P.q + 2)) +
            P.η ^ 2 * P.X ^ (-(2 * P.q + 3))) := by linarith
      _ ≤ P.A / 2 := P.condC2
  have hBxe := abs_le.mp hBxe_le
  have hx'lo : x - 3 * P.A / 2 ≤ x' := by linarith
  have hx'hi : x' ≤ x - P.A / 2 := by linarith
  have hx'pos : 0 < x' := by linarith [P.condC1', hXx]
  have hx'le_x : x' ≤ x := by linarith [P.hA, hx'hi]
  refine ⟨hx'lo, hx'hi, hx'pos, ?_⟩
  -- remainder bound
  have hr_sq : r ^ 2 ≤ P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by
    calc r ^ 2 ≤ (P.η * x ^ (-P.q)) ^ 2 := pow_le_pow_left₀ hr0 hr 2
      _ = P.η ^ 2 * (x ^ (-P.q)) ^ 2 := by ring
  have hterm_rho : P.ρ * r ≤ P.ρ * P.η * x ^ (-P.q) := by
    have := mul_le_mul_of_nonneg_left hr P.hρ0
    linarith
  have hterm_kappa : P.κ * x ^ (-(2 : ℝ)) * r ≤
      P.κ * P.η * x ^ (-(P.q + 2)) := by
    have h0 : 0 ≤ P.κ * x ^ (-(2 : ℝ)) :=
      mul_nonneg P.hκ (Real.rpow_nonneg hxpos.le (-2))
    have := mul_le_mul_of_nonneg_left hr h0
    calc P.κ * x ^ (-(2 : ℝ)) * r ≤ P.κ * x ^ (-(2 : ℝ)) * (P.η * x ^ (-P.q)) := this
      _ = P.κ * P.η * (x ^ (-(2 : ℝ)) * x ^ (-P.q)) := by ring
      _ = P.κ * P.η * x ^ (-(P.q + 2)) := by
          rw [rpow_neg_two_mul_rpow_neg x hxpos P.q]
  have hterm_C2 : P.C2 * x ^ (-(2 : ℝ)) * r ^ 2 ≤
      P.C2 * P.η ^ 2 * (x ^ (-P.q) * x ^ (-(P.q + 2))) := by
    have h0 : 0 ≤ P.C2 * x ^ (-(2 : ℝ)) :=
      mul_nonneg P.hC2c (Real.rpow_nonneg hxpos.le (-2))
    have := mul_le_mul_of_nonneg_left hr_sq h0
    calc P.C2 * x ^ (-(2 : ℝ)) * r ^ 2
        ≤ P.C2 * x ^ (-(2 : ℝ)) * (P.η ^ 2 * (x ^ (-P.q)) ^ 2) := this
      _ = P.C2 * P.η ^ 2 * (x ^ (-(2 : ℝ)) * (x ^ (-P.q)) ^ 2) := by ring
      _ = P.C2 * P.η ^ 2 * (x ^ (-P.q) * x ^ (-(P.q + 2))) := by
          rw [rpow_neg_two_mul_rpow_neg_sq x hxpos P.q]
  have hr'_comb : r' ≤ P.ρ * P.η * x ^ (-P.q) + P.Q * x ^ (-P.q) +
      P.κ * P.η * x ^ (-(P.q + 2)) +
      P.C2 * P.η ^ 2 * (x ^ (-P.q) * x ^ (-(P.q + 2))) := by
    linarith [hr'le, hterm_rho, hterm_kappa, hterm_C2]
  -- rewrite the RHS as `M * x^{-q}`
  have hr'_factor : r' ≤ (P.ρ * P.η + P.Q + P.κ * P.η * x ^ (-(2 : ℝ)) +
      P.C2 * P.η ^ 2 * x ^ (-(P.q + 2))) * x ^ (-P.q) := by
    have hq2 : x ^ (-(P.q + 2)) = x ^ (-(2 : ℝ)) * x ^ (-P.q) :=
      (rpow_neg_two_mul_rpow_neg x hxpos P.q).symm
    calc r' ≤ P.ρ * P.η * x ^ (-P.q) + P.Q * x ^ (-P.q) +
          P.κ * P.η * x ^ (-(P.q + 2)) +
          P.C2 * P.η ^ 2 * (x ^ (-P.q) * x ^ (-(P.q + 2))) := hr'_comb
      _ = (P.ρ * P.η + P.Q + P.κ * P.η * x ^ (-(2 : ℝ)) +
            P.C2 * P.η ^ 2 * x ^ (-(P.q + 2))) * x ^ (-P.q) := by
          rw [hq2]; ring
  -- bracket ≤ η using `(C3)` and `(3.5)`
  have hx2_le : x ^ (-(2 : ℝ)) ≤ P.X ^ (-(2 : ℝ)) :=
    rpow_neg_le_of_le hX hXx (by norm_num)
  have hxq2_le : x ^ (-(P.q + 2)) ≤ P.X ^ (-(P.q + 2)) :=
    rpow_neg_le_of_le hX hXx (by linarith)
  have hMk : P.κ * P.η * x ^ (-(2 : ℝ)) ≤ P.κ * P.η * P.X ^ (-(2 : ℝ)) := by
    have h0 : 0 ≤ P.κ * P.η := mul_nonneg P.hκ (le_of_lt hηpos)
    exact mul_le_mul_of_nonneg_left hx2_le h0
  have hMC2 : P.C2 * P.η ^ 2 * x ^ (-(P.q + 2)) ≤
      P.C2 * P.η ^ 2 * P.X ^ (-(P.q + 2)) := by
    have h0 : 0 ≤ P.C2 * P.η ^ 2 := mul_nonneg P.hC2c (sq_nonneg P.η)
    exact mul_le_mul_of_nonneg_left hxq2_le h0
  have hMle : P.ρ * P.η + P.Q + P.κ * P.η * x ^ (-(2 : ℝ)) +
      P.C2 * P.η ^ 2 * x ^ (-(P.q + 2)) ≤ P.η := by
    have h3 := P.condC3
    have hrel := P.rho_eta_add_three_Q
    linarith
  have hxqpos : 0 < x ^ (-P.q) := Real.rpow_pos_of_pos hxpos (-P.q)
  have hr'ηx : r' ≤ P.η * x ^ (-P.q) := by
    calc r' ≤ (P.ρ * P.η + P.Q + P.κ * P.η * x ^ (-(2 : ℝ)) +
          P.C2 * P.η ^ 2 * x ^ (-(P.q + 2))) * x ^ (-P.q) := hr'_factor
      _ ≤ P.η * x ^ (-P.q) := mul_le_mul_of_nonneg_right hMle (le_of_lt hxqpos)
  have hx'x : x ^ (-P.q) ≤ x' ^ (-P.q) :=
    rpow_neg_le_of_le' hx'pos hx'le_x P.hq0
  exact hr'ηx.trans (mul_le_mul_of_nonneg_left hx'x (le_of_lt hηpos))

/-- **Lemma 1 (one-step invariant-tube closure)**: `T_L(I_*^+) ⊆ I_*`, with the
quantitative bounds `x' ∈ [x - 3A/2, x - A/2]` and `r' ≤ η (x')^{-q}`. -/
theorem one_step_closure (P : TubeParams) {x r x' r' : ℝ}
    (hx : Interior P x) (hr0 : 0 ≤ r) (hr : r ≤ P.η * x ^ (-P.q))
    (hflow : FlowStep P x r x') (hrem : RemStep P x r r') :
    Tube P x' r' ∧ x - 3 * P.A / 2 ≤ x' ∧ x' ≤ x - P.A / 2 := by
  have hx' : P.X + 3 * P.A / 2 ≤ x := hx
  have hXx : P.X ≤ x := by linarith [hx', P.hA]
  have htube : Tube P x r := ⟨hXx, hr0, hr⟩
  obtain ⟨hlo, hhi, hpos, hr'⟩ := one_step_bounds P htube hflow hrem
  have hXx' : P.X ≤ x' := by linarith [hx', hlo]
  exact ⟨⟨hXx', hrem.1, hr'⟩, hlo, hhi⟩

/-- Boundary-layer version of Lemma 1: any tube point (not necessarily interior)
maps to `x' ≥ X - 3A/2 > 0`, `x' < x`, and `r' ≤ η (x')^{-q}`. -/
theorem one_step_boundary (P : TubeParams) {x r x' r' : ℝ}
    (htube : Tube P x r)
    (hflow : FlowStep P x r x') (hrem : RemStep P x r r') :
    P.X - 3 * P.A / 2 ≤ x' ∧ 0 < x' ∧ x' < x ∧ r' ≤ P.η * x' ^ (-P.q) := by
  obtain ⟨hlo, hhi, hpos, hr'⟩ := one_step_bounds P htube hflow hrem
  obtain ⟨hXx, -, -⟩ := htube
  refine ⟨?_, hpos, ?_, hr'⟩
  · linarith
  · linarith [P.hA]

/-! ### Multi-step forward invariance (Theorem 2(2)) -/

/-- **Theorem 2(2)**: if `x 0 ≥ X_* + (3A/2) N` and every step satisfies the scalar
one-step hypotheses, then all iterates `k ≤ N` lie in the tube and obey
`x 0 - (3A/2) k ≤ x k ≤ x 0 - (A/2) k`. -/
theorem tube_forward_invariance (P : TubeParams) (N : ℕ) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0))
    (hfar : P.X + (3 * P.A / 2) * (N : ℝ) ≤ x 0) :
    ∀ k ≤ N, Tube P (x k) (r k) ∧
      x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧
      x k ≤ x 0 - (P.A / 2) * (k : ℝ) := by
  have hA2 : 0 < 3 * P.A / 2 := by linarith [P.hA]
  intro k hk
  induction k with
  | zero =>
      simp only [Nat.cast_zero, mul_zero, sub_zero]
      exact ⟨htube0, le_rfl, le_rfl⟩
  | succ k ih =>
      have hk_le : k ≤ N := Nat.le_of_succ_le hk
      obtain ⟨htubek, hlo_k, hhi_k⟩ := ih hk_le
      have hkN : (k : ℝ) + 1 ≤ (N : ℝ) := by exact_mod_cast hk
      have hgap : (1 : ℝ) ≤ (N : ℝ) - (k : ℝ) := by linarith
      have hgap_le : (3 * P.A / 2) ≤ (3 * P.A / 2) * ((N : ℝ) - (k : ℝ)) := by
        calc (3 * P.A / 2) = (3 * P.A / 2) * 1 := by ring
          _ ≤ (3 * P.A / 2) * ((N : ℝ) - (k : ℝ)) :=
              mul_le_mul_of_nonneg_left hgap (le_of_lt hA2)
      have hinterior : Interior P (x k) := by
        show P.X + 3 * P.A / 2 ≤ x k
        linarith
      obtain ⟨hclosure, hlo, hhi⟩ :=
        one_step_closure P hinterior htubek.2.1 htubek.2.2 (hstep k).1 (hstep k).2
      have hcast : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
      refine ⟨hclosure, ?_, ?_⟩ <;> rw [hcast] <;> linarith

/-! ### Stopping time and finite exit (Theorem 2(1,3)) -/

/-- Any orbit in the tube must eventually leave `{x ≥ X_*}`. -/
lemma exit_time_exists (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0)) :
    ∃ k, x k < P.X := by
  classical
  by_contra h
  push Not at h
  have hmain : ∀ k, Tube P (x k) (r k) ∧
      x k ≤ x 0 - (P.A / 2) * (k : ℝ) := by
    intro k
    induction k with
    | zero =>
        simpa using And.intro htube0 (le_refl (x 0))
    | succ k ih =>
        obtain ⟨htubek, hbndk⟩ := ih
        obtain ⟨hlo, hhi, hpos, hr'⟩ :=
          one_step_bounds P htubek (hstep k).1 (hstep k).2
        have hXk1 : P.X ≤ x (k + 1) := h (k + 1)
        have hTubeNext : Tube P (x (k + 1)) (r (k + 1)) :=
          ⟨hXk1, (hstep k).2.1, hr'⟩
        have hcast : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
        have hbnd : x (k + 1) ≤ x 0 - (P.A / 2) * ((k + 1 : ℕ) : ℝ) := by
          rw [hcast]; linarith
        exact ⟨hTubeNext, hbnd⟩
  have hA2 : 0 < P.A / 2 := by linarith [P.hA]
  obtain ⟨k, hk⟩ := exists_nat_gt (x 0 / (P.A / 2))
  have hk' : x 0 < (P.A / 2) * (k : ℝ) := by
    have := (div_lt_iff₀ hA2).mp hk
    linarith
  have hk_bound : x k ≤ x 0 - (P.A / 2) * (k : ℝ) := (hmain k).2
  have hXk : P.X ≤ x k := h k
  have hposX := P.hX0
  linarith

/-- First exit time from the tube, as a natural number. -/
noncomputable def exitTime (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0)) : ℕ :=
  Nat.find (exit_time_exists P x r hstep htube0)

lemma exitTime_exit (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0)) :
    x (exitTime P x r hstep htube0) < P.X := by
  classical
  exact Nat.find_spec (exit_time_exists P x r hstep htube0)

lemma exitTime_min (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0)) :
    ∀ k < exitTime P x r hstep htube0, P.X ≤ x k := by
  classical
  intro k hk
  have h := Nat.find_min (exit_time_exists P x r hstep htube0) hk
  exact le_of_not_gt h

/-- **Theorem 2(1,3)**: for the first exit time `τ`, every `k < τ` is in the tube
with one-step increments in `[A/2, 3A/2]`, `x τ` stays above `X_* - 3A/2 > 0`, and
`⌈(x0-X)/(3A/2)⌉ ≤ τ ≤ ⌊(x0-X)/(A/2)⌋ + 1` in real form. -/
theorem stopping_time_bounds (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0))
    (τ : ℕ) (hτmin : ∀ k < τ, P.X ≤ x k) (hτexit : x τ < P.X) :
    (∀ k < τ, Tube P (x k) (r k) ∧
        P.A / 2 ≤ x k - x (k + 1) ∧ x k - x (k + 1) ≤ 3 * P.A / 2) ∧
    (0 < τ → P.X - 3 * P.A / 2 ≤ x τ ∧ 0 < x τ) ∧
    (∀ k ≤ τ, x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧
        x k ≤ x 0 - (P.A / 2) * (k : ℝ)) ∧
    ((τ : ℝ) ≤ (x 0 - P.X) / (P.A / 2) + 1) ∧
    ((x 0 - P.X) / (3 * P.A / 2) ≤ (τ : ℝ)) := by
  have hx0X : P.X ≤ x 0 := htube0.1
  have hA2 : 0 < P.A / 2 := by linarith [P.hA]
  have h3A2 : 0 < 3 * P.A / 2 := by linarith [P.hA]
  have hτpos : 0 < τ := by
    rcases Nat.eq_zero_or_pos τ with h0 | hpos
    · rw [h0] at hτexit; exact absurd hx0X (not_le.mpr hτexit)
    · exact hpos
  -- Step 1: for `k < τ`, tube membership and two-sided affine bounds.
  have hA : ∀ k < τ, Tube P (x k) (r k) ∧
      x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧
      x k ≤ x 0 - (P.A / 2) * (k : ℝ) := by
    intro k hk
    induction k with
    | zero =>
        simp only [Nat.cast_zero, mul_zero, sub_zero]
        exact ⟨htube0, le_rfl, le_rfl⟩
    | succ k ih =>
        have hk' : k < τ := by omega
        obtain ⟨htubek, hlo_k, hhi_k⟩ := ih hk'
        obtain ⟨hlo, hhi, hpos, hr'⟩ :=
          one_step_bounds P htubek (hstep k).1 (hstep k).2
        have hXk1 : P.X ≤ x (k + 1) := hτmin (k + 1) (by omega)
        have hTubeNext : Tube P (x (k + 1)) (r (k + 1)) :=
          ⟨hXk1, (hstep k).2.1, hr'⟩
        have hcast : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
        refine ⟨hTubeNext, ?_, ?_⟩ <;> rw [hcast] <;> linarith
  -- Step 2: one-step increments for `k < τ`.
  have hInc : ∀ k < τ, P.A / 2 ≤ x k - x (k + 1) ∧
      x k - x (k + 1) ≤ 3 * P.A / 2 := by
    intro k hk
    obtain ⟨hlo, hhi, -, -⟩ :=
      one_step_bounds P (hA k hk).1 (hstep k).1 (hstep k).2
    constructor <;> linarith
  -- Step 3: affine bounds up to and including `τ`.
  have hB : ∀ k ≤ τ, x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧
      x k ≤ x 0 - (P.A / 2) * (k : ℝ) := by
    intro k hk
    rcases lt_or_eq_of_le hk with hlt | heq
    · exact ⟨(hA k hlt).2.1, (hA k hlt).2.2⟩
    · subst k
      have hτm : τ - 1 < τ := Nat.sub_one_lt (Nat.ne_of_gt hτpos)
      have hτeq : τ - 1 + 1 = τ := Nat.sub_add_cancel (Nat.succ_le_of_lt hτpos)
      have hcast : ((τ - 1 : ℕ) : ℝ) + 1 = (τ : ℝ) := by
        have := congrArg (fun n : ℕ => (n : ℝ)) hτeq
        simpa using this
      have hb := hA (τ - 1) hτm
      have hi := hInc (τ - 1) hτm
      have hxstep : x (τ - 1 + 1) = x τ := by rw [hτeq]
      rw [hcast.symm]
      constructor
      · nlinarith [hb.2.1, hi.2, hxstep]
      · nlinarith [hb.2.2, hi.1, hxstep]
  refine ⟨?_, ?_, hB, ?_, ?_⟩
  · intro k hk
    exact ⟨(hA k hk).1, (hInc k hk).1, (hInc k hk).2⟩
  · intro _
    have hτm : τ - 1 < τ := Nat.sub_one_lt (Nat.ne_of_gt hτpos)
    have hτeq : τ - 1 + 1 = τ := Nat.sub_add_cancel (Nat.succ_le_of_lt hτpos)
    have hi := hInc (τ - 1) hτm
    have hxstep : x (τ - 1 + 1) = x τ := by rw [hτeq]
    have hmin := hτmin (τ - 1) hτm
    constructor
    · linarith [hi.1, hxstep, hmin]
    · linarith [P.condC1', hi.1, hxstep, hmin]
  · -- upper bound on `τ`
    have hτm : τ - 1 < τ := Nat.sub_one_lt (Nat.ne_of_gt hτpos)
    have hτeq : τ - 1 + 1 = τ := Nat.sub_add_cancel (Nat.succ_le_of_lt hτpos)
    have hcast : ((τ - 1 : ℕ) : ℝ) + 1 = (τ : ℝ) := by
      have := congrArg (fun n : ℕ => (n : ℝ)) hτeq
      simpa using this
    have hb := (hA (τ - 1) hτm).2.2
    have hmin := hτmin (τ - 1) hτm
    have hkey : ((τ - 1 : ℕ) : ℝ) * (P.A / 2) ≤ x 0 - P.X := by linarith
    have hle : ((τ - 1 : ℕ) : ℝ) ≤ (x 0 - P.X) / (P.A / 2) :=
      (le_div_iff₀ hA2).mpr hkey
    rw [← hcast]
    linarith
  · -- lower bound on `τ`
    have hlower := (hB τ le_rfl).1
    have hkey : x 0 - P.X < (τ : ℝ) * (3 * P.A / 2) := by linarith
    have hlt : (x 0 - P.X) / (3 * P.A / 2) < (τ : ℝ) :=
      (div_lt_iff₀ h3A2).mpr hkey
    linarith

/-- Stopping-time theorem specialized to the first exit time `exitTime`. -/
theorem stopping_time_of_exitTime (P : TubeParams) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0)) :
    (∀ k < exitTime P x r hstep htube0, Tube P (x k) (r k) ∧
        P.A / 2 ≤ x k - x (k + 1) ∧ x k - x (k + 1) ≤ 3 * P.A / 2) ∧
    (0 < exitTime P x r hstep htube0 → P.X - 3 * P.A / 2 ≤ x (exitTime P x r hstep htube0) ∧
        0 < x (exitTime P x r hstep htube0)) ∧
    (∀ k ≤ exitTime P x r hstep htube0, x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧
        x k ≤ x 0 - (P.A / 2) * (k : ℝ)) ∧
    ((exitTime P x r hstep htube0 : ℝ) ≤ (x 0 - P.X) / (P.A / 2) + 1) ∧
    ((x 0 - P.X) / (3 * P.A / 2) ≤ (exitTime P x r hstep htube0 : ℝ)) :=
  stopping_time_bounds P x r hstep htube0 (exitTime P x r hstep htube0)
    (exitTime_min P x r hstep htube0) (exitTime_exit P x r hstep htube0)

/-- If `x 0 ≥ X_* + (3A/2) N`, the exit time exceeds `N` (Theorem 2(2)-(3)). -/
theorem exitTime_gt_of_far (P : TubeParams) (N : ℕ) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0))
    (hfar : P.X + (3 * P.A / 2) * (N : ℝ) ≤ x 0) :
    N < exitTime P x r hstep htube0 := by
  have hst := stopping_time_of_exitTime P x r hstep htube0
  have h3A2 : 0 < 3 * P.A / 2 := by linarith [P.hA]
  by_contra hnot
  have hle : exitTime P x r hstep htube0 ≤ N := by omega
  have hNcast : (exitTime P x r hstep htube0 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hle
  have hmul : (3 * P.A / 2) * (exitTime P x r hstep htube0 : ℝ) ≤
      (3 * P.A / 2) * (N : ℝ) :=
    mul_le_mul_of_nonneg_left hNcast (le_of_lt h3A2)
  have hlow := (hst.2.2.1 (exitTime P x r hstep htube0) le_rfl).1
  have hexit := exitTime_exit P x r hstep htube0
  linarith

/-! ### Explicit rational witness (non-vacuity of `(C1)-(C3)`) -/

/-- Rational witness constants `(A,B,Cx,p,ρ,q,Q,κ,C2,X,r0,η) =
(1, 1/10, 1, 2, 1/4, 2, 1, 1/2, 1/2, 10, 1, 4)` satisfying `(C1)-(C3)`. -/
def witnessParams : TubeParams where
  A := 1
  B := 1 / 10
  Cx := 1
  p := 2
  ρ := 1 / 4
  q := 2
  Q := 1
  κ := 1 / 2
  C2 := 1 / 2
  X := 10
  r0 := 1
  η := 4
  hA := by norm_num
  hB := by norm_num
  hCx := by norm_num
  hp := by norm_num
  hρ0 := by norm_num
  hρ1 := by norm_num
  hq0 := by norm_num
  hq2 := by norm_num
  hQ := by norm_num
  hκ := by norm_num
  hC2c := by norm_num
  hX0 := by norm_num
  hη := by norm_num
  condC1 := by
    norm_num [Real.rpow_neg, Real.rpow_natCast]
  condC1' := by norm_num
  condC2 := by
    norm_num [Real.rpow_neg, Real.rpow_natCast]
  condC3 := by
    norm_num [Real.rpow_neg, Real.rpow_natCast]

/-- Concrete non-vacuous instance: at `x = 23/2 = X + 3A/2`, `r = 0`, the zero-error
flow step and zero remainder lie in the tube and satisfy Lemma 1. -/
theorem witness_step :
    Interior witnessParams (23 / 2) ∧ Tube witnessParams (23 / 2) 0 ∧
      FlowStep witnessParams (23 / 2) 0 (23 / 2 - 1 - (1 / 10) / (23 / 2)) ∧
      RemStep witnessParams (23 / 2) 0 0 ∧
      Tube witnessParams (23 / 2 - 1 - (1 / 10) / (23 / 2)) 0 := by
  have hInt : Interior witnessParams (23 / 2) := by
    unfold Interior witnessParams; norm_num
  have htubex : Tube witnessParams (23 / 2) 0 := by
    refine ⟨?_, by norm_num, ?_⟩
    · unfold witnessParams; norm_num
    · norm_num [witnessParams, Real.rpow_neg]
  have hflow : FlowStep witnessParams (23 / 2) 0 (23 / 2 - 1 - (1 / 10) / (23 / 2)) := by
    refine ⟨0, ?_, ?_⟩
    · unfold witnessParams; ring
    · simp only [abs_zero]
      unfold witnessParams
      norm_num [Real.rpow_neg]
  have hrem : RemStep witnessParams (23 / 2) 0 0 := by
    refine ⟨le_rfl, ?_⟩
    unfold witnessParams
    norm_num [Real.rpow_neg]
  have hcl := one_step_closure witnessParams hInt htubex.2.1 htubex.2.2 hflow hrem
  exact ⟨hInt, htubex, hflow, hrem, hcl.1⟩

end

end YM.W5B
