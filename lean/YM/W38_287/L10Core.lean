import Init

/-!
# report (C17 F1) - machine-checked rational/finite core for L10 / CFN / (SI+)

Self-contained Lean 4 core (`Init` only, no Mathlib, no unused proof placeholders,
no extra postulate declarations, no VM-decided proofs).  All objects are exact `Rat`
polynomials/rational functions,
so this file certifies the finite/rational skeleton of the C17 model-class
theorems and counterexamples; it does not assert any analytic 4D SU(2) Wilson
estimate.
-/

namespace W38_287

def sq (x : Rat) : Rat := x * x

/-- Parity model: no single fixed `B` can match both `3/10` and `4/5` within `1/4`. -/
theorem parity_no_fixed_B (B : Rat) :
    (4 / 5 : Rat) - B ≥ 1 / 4 ∨ B - (3 / 10 : Rat) ≥ 1 / 4 := by
  by_cases h : B ≤ 11 / 20
  · left; grind
  · right; grind

/-- Linear part of the local-Gaussian `r_x`; `a,b` are the two background directions. -/
def rlin (th N R a b : Rat) : Rat := 1 + (th + N * R) * a + b

/-- Local-Gaussian `F_2` (after exact Gaussian integration of `t + (1/2) r^2`). -/
def F2 (th N R s a b : Rat) : Rat := s * a * b + (1 / 2) * sq (rlin th N R a b)

/-- Exact mixed finite difference extracts the quadratic coefficient `theta + N R + s`. -/
theorem gaussian_mixed_difference (th N R s a b : Rat) :
    F2 th N R s a b - F2 th N R s a 0 - F2 th N R s 0 b + F2 th N R s 0 0
      = (th + N * R + s) * (a * b) := by
  unfold F2 rlin sq
  grind

theorem gaussian_B_even :
    F2 0 (1 / 4) 1 (1 / 20) 1 1 - F2 0 (1 / 4) 1 (1 / 20) 1 0
      - F2 0 (1 / 4) 1 (1 / 20) 0 1 + F2 0 (1 / 4) 1 (1 / 20) 0 0 = 3 / 10 := by
  unfold F2 rlin sq
  grind

theorem gaussian_B_odd :
    F2 (1 / 2) (1 / 4) 1 (1 / 20) 1 1 - F2 (1 / 2) (1 / 4) 1 (1 / 20) 1 0
      - F2 (1 / 2) (1 / 4) 1 (1 / 20) 0 1 + F2 (1 / 2) (1 / 4) 1 (1 / 20) 0 0 = 4 / 5 := by
  unfold F2 rlin sq
  grind

/-- Scalar cohomological coordinate `a(delta)` for `g(delta)=ell*delta+Q*delta^2`. -/
def cohA (l Q lam d : Rat) : Rat :=
  -(l / (1 - lam)) * d - (Q / (1 - lam * lam)) * sq d

def gfun (l Q d : Rat) : Rat := l * d + Q * sq d

/-- Exact solution of `a(lam*d) - a(d) = g(d)` (the infinite cohomological series). -/
theorem cohomology_solution (l Q lam d : Rat)
    (h1 : 1 - lam ≠ 0) (h2 : 1 - lam * lam ≠ 0) :
    cohA l Q lam (lam * d) - cohA l Q lam d = gfun l Q d := by
  unfold cohA gfun sq
  grind

/-- Canonical second-order CFN coefficients for the prior_report rational instance
`A=2/5, B=3/2, ell=7/5, Q=1/3, lam=1/2, psi=1/10, s=1/7`. -/
def a1c : Rat := -14 / 5
def a2c : Rat := -4 / 9
def ac (d : Rat) : Rat := a1c * d + a2c * sq d
def adc (d : Rat) : Rat := a1c + 2 * a2c * d
def R2c (d : Rat) : Rat := -1 / 7 + (2 / 5) * ac ((1 / 2) * d) + adc ((1 / 2) * d) * (1 / 10)
def bc (d : Rat) : Rat := -(272 / 225) * d - (8 / 135) * sq d

/-- Exact cancellation of the `delta`-dependent `x^2` residual: only `I_2=-74/175` survives. -/
theorem normal_form_I2 (d : Rat) :
    R2c d + bc ((1 / 2) * d) - bc d = -(74 / 175) := by
  unfold R2c ac adc bc a1c a2c sq
  grind

/-- Quadratic polynomial candidate normal-form coordinate `A(delta)`. -/
def polyA (a0 a1 a2 x : Rat) : Rat := a0 + a1 * x + a2 * sq x

/-- Coeffification used in Theorem M2: a quadratic moving coboundary has exactly
the coefficient equations `alpha'-alpha=b-B`, `lam*beta'-beta=ell`,
`lam^2*gamma'-gamma=q`. -/
def quad (a b c x : Rat) : Rat := a + b * x + c * sq x

theorem moving_class_coeff_eq (a b c a' b' c' bk l q B lam : Rat)
    (h : ∀ x : Rat, quad a' b' c' (lam * x) - quad a b c x
      = (bk - B) + l * x + q * sq x) :
    a' - a = bk - B ∧ lam * b' - b = l ∧ lam * lam * c' - c = q := by
  have h0 := h 0
  have h1 := h 1
  have hm := h (-1)
  unfold quad sq at h0 h1 hm
  constructor
  · grind
  · constructor <;> grind

/-- No quadratic state-space coordinate can absorb alternating contractions
`F_0(delta)=delta/2`, `F_1(delta)=delta/4` with nonzero slope `eta`. -/
theorem alternating_quadratic_obstruction (a0 a1 a2 eta : Rat)
    (h0 : ∀ x : Rat, polyA a0 a1 a2 (x / 2) - polyA a0 a1 a2 x = eta * x)
    (h1 : ∀ x : Rat, polyA a0 a1 a2 (x / 4) - polyA a0 a1 a2 x = eta * x) :
    eta = 0 := by
  have e1 := h0 1
  have e2 := h0 2
  have e3 := h1 1
  unfold polyA sq at e1 e2 e3
  grind

/-- Normal-form coordinate `v = u + a/u`. -/
def vc (u a : Rat) : Rat := u + a / u

/-- Auxiliary rational identity used in the moving-coboundary residual. -/
theorem div_sub_helper (u a B : Rat) (hu : u ≠ 0) (hV : u + a / u ≠ 0) :
    -B / u + B / (u + a / u) = -B * a / (u * u * (u + a / u)) := by
  grind (ringSteps := 500000)

theorem neg_mul_div_eq (B a d : Rat) : -B * a / d = -(B * a / d) := by grind

/-- Exact one-step moving-coboundary residual identity (prior_report S1 core):
with `u' = u - (A + c/u + r)` and `a' = a + c - B`, the transformed residual
equals the displayed rational expression. -/
theorem moving_coboundary_residual (u up A B c a ap r : Rat)
    (hu : u ≠ 0) (hup : up ≠ 0) (hv : vc u a ≠ 0)
    (hbeta : up = u - (A + c / u + r))
    (hco : ap = a + c - B) :
    vc up ap - vc u a + A + B / vc u a
      = -r + (c + a - B) * (A + c / u + r) / (u * up)
          - B * a / (u * u * vc u a) := by
  unfold vc at *
  rw [hco, hbeta]
  have hu' : u - (A + c / u + r) ≠ 0 := by grind
  have hV : u + a / u ≠ 0 := by grind
  have h1 : (a + c - B) / (u - (A + c / u + r)) - a / u
      = (c - B) / u + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))) := by
    grind (ringSteps := 500000)
  have h2 : -(A + c / u + r) + A + (c - B) / u + B / (u + a / u)
      = -r - B * a / (u * u * (u + a / u)) := by
    have hlin : -(A + c / u + r) + A + (c - B) / u + B / (u + a / u)
        = -r + (-B / u + B / (u + a / u)) := by grind
    have h2b := div_sub_helper u a B hu hV
    rw [hlin, h2b, neg_mul_div_eq, Rat.sub_eq_add_neg]
  have h3 : (u - (A + c / u + r)) + (a + c - B) / (u - (A + c / u + r)) - (u + a / u)
        + A + B / (u + a / u)
      = -(A + c / u + r) + ((a + c - B) / (u - (A + c / u + r)) - a / u)
        + A + B / (u + a / u) := by grind
  have h4 : -(A + c / u + r) + ((a + c - B) / (u - (A + c / u + r)) - a / u)
        + A + B / (u + a / u)
      = -(A + c / u + r) + ((c - B) / u + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))))
        + A + B / (u + a / u) := by rw [h1]
  have h5 : -(A + c / u + r) + ((c - B) / u + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))))
        + A + B / (u + a / u)
      = (-(A + c / u + r) + A + (c - B) / u + B / (u + a / u))
        + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))) := by grind
  have h6 : (-(A + c / u + r) + A + (c - B) / u + B / (u + a / u))
        + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r)))
      = (-r - B * a / (u * u * (u + a / u)))
        + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))) := by rw [h2]
  calc
    (u - (A + c / u + r)) + (a + c - B) / (u - (A + c / u + r)) - (u + a / u)
        + A + B / (u + a / u)
        = -(A + c / u + r) + ((a + c - B) / (u - (A + c / u + r)) - a / u)
            + A + B / (u + a / u) := h3
    _ = -(A + c / u + r) + ((c - B) / u + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))))
            + A + B / (u + a / u) := h4
    _ = (-(A + c / u + r) + A + (c - B) / u + B / (u + a / u))
            + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))) := h5
    _ = (-r - B * a / (u * u * (u + a / u)))
            + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r))) := h6
    _ = -r + (c + a - B) * (A + c / u + r) / (u * (u - (A + c / u + r)))
            - B * a / (u * u * (u + a / u)) := by grind

/-! ## Fixed-theta Gaussian transient orbit `c_{2,k} = 3/10 - 2^{-(k+2)}` -/

def po2 : Nat → Rat
  | 0 => 1
  | n + 1 => 2 * po2 n

theorem po2_pos : ∀ n : Nat, 0 < po2 n
  | 0 => by unfold po2; grind
  | n + 1 => by unfold po2; have h := po2_pos n; grind

def c2k (k : Nat) : Rat := 3 / 10 - 1 / po2 (k + 2)

theorem c2k_zero : c2k 0 = 1 / 20 := by
  change (3 / 10 : Rat) - 1 / (2 * (2 * 1)) = 1 / 20
  grind

theorem c2k_one : c2k 1 = 7 / 40 := by
  change (3 / 10 : Rat) - 1 / (2 * (2 * (2 * 1))) = 7 / 40
  grind

theorem c2k_lt_limit (k : Nat) : c2k k < 3 / 10 := by
  unfold c2k
  have hp := po2_pos (k + 2)
  have hinv : 0 < (po2 (k + 2))⁻¹ := Rat.inv_pos.mpr hp
  have hdiv : (0 : Rat) < 1 / po2 (k + 2) := by rw [Rat.div_def]; grind
  grind

/-- Finite transient sum of deviations `sum_{j<K} (3/10 - c_{2,j}) = 1/2 - 2^{-(K+1)}`. -/
def devsum : Nat → Rat
  | 0 => 0
  | n + 1 => devsum n + (3 / 10 - c2k n)

theorem devsum_closed (K : Nat) : devsum K = 1 / 2 - 1 / po2 (K + 1) := by
  induction K with
  | zero => unfold devsum; change (0 : Rat) = 1 / 2 - 1 / (2 * 1); grind
  | succ K ih =>
      unfold devsum
      rw [ih]
      unfold c2k
      have hpos : po2 (K + 1) ≠ 0 := by
        have h := po2_pos (K + 1); grind
      have hrec : po2 (K + 2) = 2 * po2 (K + 1) := rfl
      rw [hrec]
      grind

end W38_287

#print axioms W38_287.parity_no_fixed_B
#print axioms W38_287.gaussian_mixed_difference
#print axioms W38_287.gaussian_B_even
#print axioms W38_287.gaussian_B_odd
#print axioms W38_287.cohomology_solution
#print axioms W38_287.normal_form_I2
#print axioms W38_287.moving_class_coeff_eq
#print axioms W38_287.alternating_quadratic_obstruction
#print axioms W38_287.moving_coboundary_residual
#print axioms W38_287.div_sub_helper
#print axioms W38_287.po2_pos
#print axioms W38_287.c2k_zero
#print axioms W38_287.c2k_one
#print axioms W38_287.c2k_lt_limit
#print axioms W38_287.devsum_closed
