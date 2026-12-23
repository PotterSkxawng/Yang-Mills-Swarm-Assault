import Init

/-!
# report-430: Rational core for the report-286 margin--scale optimization

Self-contained over Lean's core `Rat` (import Init only).  Records the exact
algebra behind the boundary-regime formula in report-286 §3.1 eq. (3.8) and the
referee erratum (report-291 §2): with `u = 1 + a + m`, at the boundary optimum
`u = 2` (`m = 1 - a`),

  K(m) = K0 + 2 K1 + 4 u K1 / m = K0 + 2 K1 + 8 K1 / (1 - a),

not the printed `K0 + 2 K1 + 4 K1 (1 + a)/(1 - a)` (which differs by `4 K1`);
at `a = 0` the exact value is `K0 + 10 K1`, not `K0 + 6 K1`.

Also records:
* the exact boundary/interior threshold `K1* = n0 (1-a)^2 / (16 (1+a))`
  from `m*^2 = c (m* + 1 + a)`, `c = 8 (1+a) K1 / n0`, at `m* = 1 - a`;
* the first-order optimality identity `8 u0 K1 (u0 + m) - n0 m^2 = 0`
  at any positive root `m` of the quadratic.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W37R430

/-- The Gram-closure excess constant `K(m)` of report-286 eq. (3.1),
`K = K0 + 2 K1 + 4 u K1 / m`, where `u = 1 + a + m = C_A^0`. -/
def Kexcess (K0 K1 u m : Rat) : Rat := K0 + 2 * K1 + 4 * u * K1 / m

/-- Exact boundary-regime value at `u = 2`, `m = 1 - a`. -/
theorem boundary_K_exact (K0 K1 a : Rat) :
    Kexcess K0 K1 2 (1 - a) = K0 + 2 * K1 + 8 * K1 / (1 - a) := by
  unfold Kexcess
  simp only [Rat.div_def]
  grind

/-- Exact discrepancy from the printed report-286 eq. (3.8) formula:
the true boundary `K` is larger by exactly `4 K1`. -/
theorem boundary_K_erratum (K0 K1 a : Rat) (ha : (1 : Rat) - a ≠ 0) :
    Kexcess K0 K1 2 (1 - a) =
      (K0 + 2 * K1 + 4 * K1 * (1 + a) / (1 - a)) + 4 * K1 := by
  rw [boundary_K_exact K0 K1 a]
  have hne : (1 : Rat) - a ≠ 0 := ha
  simp only [Rat.div_def]
  grind

/-- At `a = 0`, the exact boundary constant is `K0 + 10 K1`. -/
theorem boundary_K_at_zero (K0 K1 : Rat) :
    Kexcess K0 K1 2 1 = K0 + 10 * K1 := by
  unfold Kexcess
  simp only [Rat.div_def]
  grind

/-- At `a = 0`, the printed formula would give `K0 + 6 K1` (erratum). -/
theorem printed_formula_at_zero (K0 K1 : Rat) :
    K0 + 2 * K1 + 4 * K1 * ((1 : Rat) + 0) / ((1 : Rat) - 0) = K0 + 6 * K1 := by
  simp only [Rat.div_def]
  grind

/-- Boundary/interior threshold: with `u0 = 1 + a`, `c = 8 u0 K1 / n0`, the
quadratic optimality condition `m^2 = c (m + u0)` at the boundary point
`m = 1 - a` (`a < 1` in the intended real regime) is equivalent, for nonzero
`n0` and `1 + a`, to `K1 = n0 (1-a)^2 / (16 (1+a))`. -/
theorem boundary_threshold_iff (n0 a K1 : Rat) (hn0 : n0 ≠ 0) (h1a : (1 : Rat) + a ≠ 0) :
    (1 - a) ^ 2 = (8 * (1 + a) * K1 / n0) * ((1 - a) + (1 + a)) ↔
      K1 = n0 * (1 - a) ^ 2 / (16 * (1 + a)) := by
  constructor
  · intro h
    have h2 : (1 - a) ^ 2 = 16 * (1 + a) * K1 / n0 := by
      have h' := h
      simp only [Rat.div_def] at h'
      grind
    simp only [Rat.div_def]
    grind
  · intro h
    rw [h]
    simp only [Rat.div_def]
    grind

/-- First-order optimality identity of report-286 eq. (3.3): at any root
`m^2 = (8 u0 K1 / n0) (m + u0)` with `n0 ≠ 0`, the numerator of the
logarithmic derivative vanishes:
`8 u0 K1 (u0 + m) - n0 m^2 = 0`. -/
theorem optimality_derivative_zero (n0 u0 K1 m : Rat) (hn0 : n0 ≠ 0)
    (hroot : m ^ 2 = (8 * u0 * K1 / n0) * (m + u0)) :
    8 * u0 * K1 * (u0 + m) - n0 * m ^ 2 = 0 := by
  have hmul : n0 * m ^ 2 = 8 * u0 * K1 * (m + u0) := by
    rw [hroot]
    simp only [Rat.div_def]
    grind
  have hcomm : u0 + m = m + u0 := by grind
  rw [hcomm]
  grind

/-! ## A concrete rational bracket for the optimal `m*`

At the report-286 table point `n0 = 2`, `a = 0`, `K1 = 1`, the quadratic is
`m^2 = 4 (m + 1)`, whose positive root is `m* = 2 + 2√2 ≈ 4.828427`.
We certify `19/4 = 4.75 < m* < 5` using only rational squares:
`f(m) = m^2 - 4 m - 4` is negative at `19/4` and positive at `5`, and is
strictly increasing for `m > 2`. -/

/-- At the table point `(n0,a,K1)=(2,0,1)`, the root `m*` satisfies
`19/4 < m* < 5` (rational bracketing of `2+2√2`). -/
theorem mstar_table_bracket :
    ((19 : Rat) / 4) * ((19 : Rat) / 4) - 4 * ((19 : Rat) / 4) - 4 < 0 ∧
    (5 : Rat) * 5 - 4 * 5 - 4 > 0 := by
  constructor
  · simp only [Rat.div_def]
    grind
  · grind

end YM.W37R430

#print axioms YM.W37R430.boundary_K_exact
#print axioms YM.W37R430.boundary_K_erratum
#print axioms YM.W37R430.boundary_K_at_zero
#print axioms YM.W37R430.boundary_threshold_iff
#print axioms YM.W37R430.optimality_derivative_zero
#print axioms YM.W37R430.mstar_table_bracket
