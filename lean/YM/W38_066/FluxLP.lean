import YM.W36B.FluxSplit

/-!
# YM.W38_066.FluxLP - report-066 flux/twist sector rational core

Self-contained additions on top of the inlined campaign cubic core
(`YM.report.CubicCore`, report-300; copied below) and the public flux-split core
(`YM.report.FluxSplit`, report-302).  Pure `Init`/`Rat`, no Mathlib, no placeholder proofs, no custom axioms, no native decision procedure.

New formalized content (report Opening-5 exact finite-`N`/finite-dimensional core):

1. Per-orbit cubic LP envelope (report-041 Table (0.2)): under twist-class bounds
   `d_i <= eps` for `i in S`, the exact maxima of the three orbit probabilities
   `A, B, C` are `(3/2,3/4,1/2)`, `(3/4,3/4,1/2)`, `(1/2,3/4,1/2)`,
   `(1/2,3/4,1/2)`, `(1/2,3/4,1/2)` for `S={1}`, `{1,2}`, `{1,3}`, `{2,3}`,
   `{1,2,3}`, together with the aggregate constants
   `K_S = (3/2, 1, 1, 5/4, 7/8)` and explicit realizations/simplex vertices
   certifying sharpness.
2. Cubic flux-vacuum free-energy splitting (report-041 (3.2)-(3.3)):
   under `theta <= delta`, the per-sector orbit traces obey
   `3a <= delta - z`, `3b <= delta - z`, `c <= delta - z`, hence
   `a/(1+z), b/(1+z) <= (delta-z)/(3(1+z)) <= delta/3` and
   `c/(1+z) <= delta/(1+z) <= delta`.
3. Exact `K = Z_2^3` flux-vacuum dominance identity and strict positivity
   consequence: `p0 - pe = (1/8) sum_k (1 - chi(e,k)) r_k = (1/4) sum_{k:e.k=1} r_k`;
   all seven twist ratios positive implies the zero-flux sector is strictly the
   heaviest single sector.
4. Partial-twist budget with exact covering numbers (report-042 Theorem 1.1):
   for arbitrary dual covering weights `y_k >= 0` satisfying
   `sum_k y_k [k.e=1] >= 1` for all `e != 0`, uniform deficit `d_k <= d` on
   `supp y` gives flux probability `<= (d/2) sum_k y_k`; explicit rational
   primal/dual certificates for the six spanning GL(3,2) orbits with
   `tau_S = 3, 2, 5/2, 2, 2, 7/4`, and the exact sharpness construction showing
   the sufficient threshold `r_S(A) = 1 - 2(delta-A)/((1+delta) tau_S)` cannot be
   weakened.

All statements are exact rational algebra.  The operator-theoretic inputs
(S_3 cubic isospectrality and the center-twist/Fourier dictionary for the
finite-`N` Wilson transfer operator) are cited finite-`N` symmetry inputs; no
statement here is an actual 4D SU(2) Wilson weak-coupling theorem.
-/


/-!
# YM.report.CubicCore

Self-contained Lean 4 core formalization (no Mathlib, no placeholder proofs, no custom axiomss)
of the deterministic cubic-symmetric principal-box trace/twist algebra of
`research/TRACE_TWIST.md` (report-20).

Formalized here, over Lean's core `Rat`:

* the exact cubic Walsh/Fourier dictionary relating neutral-sector trace `z`,
  cubic-orbit flux traces `a,b,c`, orbit probabilities `A,B,C`, twist defects
  `d_i = 1 - r_i` and total non-neutral probability `p = phi / Z`:
  `p = (3 d1 + 3 d2 + d3) / 8`, the inversion formulas, the cubic twist
  polytope `d1 <= d2+d3`, `d3 <= d1+d2`, `3 d2 <= 3 d1 + d3`, and
  `p <= 3/2 d1`, `p <= (3 d1 + d3)/4`, `p <= 3/4 d2 + 1/2 d3`;
* the unconditional actual-Wilson finite-N consequence (given only the
  cubic symmetry that identifies the three Hamming-weight orbits):
  `p = 1 - p0 = phi/Z <= 3/2 (1 - r1)`, and `r1 = 1 <-> p = 0`;
* the sharp necessary bounds under `theta = z + phi <= delta`:
  `d1,d3 <= 2(delta - z)/(1 + delta)`, `d2 <= (4/3)(delta - z)/(1 + delta)`;
* the five sharp sufficient twist-subset certificates for a neutral bound
  `z <= A0 <= delta`: single axial (`K=3/2`), `{1,2}` and `{1,3}` (`K=1`),
  `{2,3}` (`K=5/4`), and all twists (`K=7/8`);
* sharp extremal witnesses: pure singlet, pure weight-1 and pure weight-2
  orbit kernels at `theta = delta`, the K7 threshold kernel at `w = delta/7`
  with all twists equal to `r_all`, and the K7 bad endpoint at
  `w = delta/(4 - 3 delta)` with all seven twists equal to `r_min` yet
  `theta > delta`.

All statements are exact rational algebra.  The operator-theoretic input
(the `S_3` cubic isospectrality of the finite-N Wilson transfer operator and
its centre/twist sectors) is taken as the cited finite-N symmetry input and is
not itself formalized in this core file.
-/

namespace YM.W36A

/-! ## Rational order/field helpers -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ ≤ b * c⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

/-! ## Cubic orbit data -/

/-- Trace data on a cubic principal box: neutral excitation trace `z`, and the
three Hamming-weight flux-orbit traces `a` (weight 1), `b` (weight 2), `c`
(weight 3).  Cubic symmetry identifies the 3 weight-1 sectors, the 3 weight-2
sectors, and the single weight-3 sector. -/
structure Cubic where
  z : Rat
  a : Rat
  b : Rat
  c : Rat

namespace Cubic

/-- Partition trace `Z = 1 + z + 3a + 3b + c`. -/
def Z (x : Cubic) : Rat := 1 + x.z + 3 * x.a + 3 * x.b + x.c

/-- Total non-neutral trace `phi = 3a + 3b + c`. -/
def phi (x : Cubic) : Rat := 3 * x.a + 3 * x.b + x.c

/-- Total neutral excitation `theta = Z - 1 = z + phi`. -/
def theta (x : Cubic) : Rat := x.z + x.phi

/-- Orbit probabilities `A = 3a/Z`, `B = 3b/Z`, `C = c/Z`. -/
def A (x : Cubic) : Rat := 3 * x.a / x.Z
def B (x : Cubic) : Rat := 3 * x.b / x.Z
def C (x : Cubic) : Rat := x.c / x.Z

/-- Non-neutral probability `p = phi/Z = 1 - p0`. -/
def p (x : Cubic) : Rat := x.phi / x.Z

/-- Twist defects `d_i = 1 - r_i`, `i = 1,2,3` (Hamming weights of twists). -/
def d1 (x : Cubic) : Rat := (2 * x.a + 4 * x.b + 2 * x.c) / x.Z
def d2 (x : Cubic) : Rat := (4 * x.a + 4 * x.b) / x.Z
def d3 (x : Cubic) : Rat := (6 * x.a + 2 * x.c) / x.Z

def r1 (x : Cubic) : Rat := 1 - x.d1
def r2 (x : Cubic) : Rat := 1 - x.d2
def r3 (x : Cubic) : Rat := 1 - x.d3

def Nonneg (x : Cubic) : Prop :=
  0 ≤ x.z ∧ 0 ≤ x.a ∧ 0 ≤ x.b ∧ 0 ≤ x.c

theorem Z_pos {x : Cubic} (hx : x.Nonneg) : 0 < x.Z := by
  unfold Cubic.Z
  rcases hx with ⟨hz, ha, hb, hc⟩
  grind

theorem theta_eq_Z_sub_one (x : Cubic) : x.theta = x.Z - 1 := by
  unfold Cubic.theta Cubic.Z Cubic.phi
  grind

theorem Z_eq_one_add_theta (x : Cubic) : x.Z = 1 + x.theta := by
  unfold Cubic.Z Cubic.theta Cubic.phi
  grind

theorem p_nonneg {x : Cubic} (hx : x.Nonneg) : 0 ≤ x.p := by
  unfold Cubic.p
  have hphi : 0 ≤ x.phi := by
    unfold Cubic.phi
    rcases hx with ⟨hz, ha, hb, hc⟩
    grind
  exact rat_div_nonneg hphi (x.Z_pos hx)

theorem orbit_probs_nonneg {x : Cubic} (hx : x.Nonneg) :
    0 ≤ x.A ∧ 0 ≤ x.B ∧ 0 ≤ x.C := by
  rcases hx with ⟨hz, ha, hb, hc⟩
  unfold Cubic.A Cubic.B Cubic.C
  have hZ := x.Z_pos ⟨hz, ha, hb, hc⟩
  constructor
  · exact rat_div_nonneg (by grind) hZ
  constructor
  · exact rat_div_nonneg (by grind) hZ
  · exact rat_div_nonneg hc hZ

/-! ## Exact Walsh dictionary -/

/-- Exact cubic Fourier dictionary: `p = (3d1+3d2+d3)/8`, the orbit-probability
forms of `d_i`, and the inversion formulas for `A,B,C`. -/
theorem cubic_dictionary (x : Cubic) :
    x.p = (3 * x.d1 + 3 * x.d2 + x.d3) / 8 ∧
    x.d1 = (2 / 3 : Rat) * x.A + (4 / 3 : Rat) * x.B + 2 * x.C ∧
    x.d2 = (4 / 3 : Rat) * (x.A + x.B) ∧
    x.d3 = 2 * (x.A + x.C) ∧
    x.A = (3 / 8 : Rat) * (x.d2 + x.d3 - x.d1) ∧
    x.B = (3 / 8 : Rat) * (x.d1 + x.d2 - x.d3) ∧
    x.C = (1 / 8 : Rat) * (3 * x.d1 - 3 * x.d2 + x.d3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [Cubic.p, Cubic.phi, Cubic.d1, Cubic.d2, Cubic.d3, Cubic.A,
      Cubic.B, Cubic.C]
    simp only [Rat.div_def]
    grind

/-- Trace form of the twist defects `r1 = 1 - (2a+4b+2c)/Z`, etc. -/
theorem twist_trace_forms (x : Cubic) :
    x.r1 = 1 - (2 * x.a + 4 * x.b + 2 * x.c) / x.Z ∧
    x.r2 = 1 - (4 * x.a + 4 * x.b) / x.Z ∧
    x.r3 = 1 - (6 * x.a + 2 * x.c) / x.Z := by
  unfold Cubic.r1 Cubic.r2 Cubic.r3 Cubic.d1 Cubic.d2 Cubic.d3
  grind

/-! ## Unconditional cubic Wilson inequalities -/

/-- Nonnegativity of the twist defects and the cubic twist polytope
`d1 <= d2 + d3`, `d3 <= d1 + d2`, `3 d2 <= 3 d1 + d3`. -/
theorem cubic_polytope {x : Cubic} (hx : x.Nonneg) :
    0 ≤ x.d1 ∧ 0 ≤ x.d2 ∧ 0 ≤ x.d3 ∧
    x.d1 ≤ x.d2 + x.d3 ∧ x.d3 ≤ x.d1 + x.d2 ∧
    3 * x.d2 ≤ 3 * x.d1 + x.d3 := by
  rcases hx with ⟨hz, ha, hb, hc⟩
  have hZ := x.Z_pos ⟨hz, ha, hb, hc⟩
  have hd1 : 0 ≤ x.d1 := by
    unfold Cubic.d1
    exact rat_div_nonneg (by grind) hZ
  have hd2 : 0 ≤ x.d2 := by
    unfold Cubic.d2
    exact rat_div_nonneg (by grind) hZ
  have hd3 : 0 ≤ x.d3 := by
    unfold Cubic.d3
    exact rat_div_nonneg (by grind) hZ
  have h12 : x.d1 ≤ x.d2 + x.d3 := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : x.d2 + x.d3 - x.d1 = 8 * x.a / x.Z := by
      unfold Cubic.d1 Cubic.d2 Cubic.d3
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_nonneg (by grind) hZ
  have h23 : x.d3 ≤ x.d1 + x.d2 := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : x.d1 + x.d2 - x.d3 = 8 * x.b / x.Z := by
      unfold Cubic.d1 Cubic.d2 Cubic.d3
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_nonneg (by grind) hZ
  have h2 : 3 * x.d2 ≤ 3 * x.d1 + x.d3 := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : 3 * x.d1 + x.d3 - 3 * x.d2 = 8 * x.c / x.Z := by
      unfold Cubic.d1 Cubic.d2 Cubic.d3
      simp only [Rat.div_def]
      grind
    rw [hid]
    exact rat_div_nonneg (by grind) hZ
  exact ⟨hd1, hd2, hd3, h12, h23, h2⟩

/-- Exact differences behind the cubic probability inequalities. -/
theorem p_ineq_differences (x : Cubic) :
    (3 / 2 : Rat) * x.d1 - x.p = x.B + 2 * x.C ∧
    (3 * x.d1 + x.d3) / 4 - x.p = x.C ∧
    (3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3 - x.p = x.A := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [Cubic.d1, Cubic.d2, Cubic.d3, Cubic.p, Cubic.phi, Cubic.A,
      Cubic.B, Cubic.C]
    simp only [Rat.div_def]
    grind

/-- Unconditional cubic Wilson probability inequalities:
`p <= 3/2 d1`, `p <= (3 d1 + d3)/4`, `p <= 3/4 d2 + 1/2 d3`. -/
theorem cubic_p_inequalities {x : Cubic} (hx : x.Nonneg) :
    x.p ≤ (3 / 2 : Rat) * x.d1 ∧
    x.p ≤ (3 * x.d1 + x.d3) / 4 ∧
    x.p ≤ (3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3 := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.p_ineq_differences with ⟨h1, h2, h3⟩
  constructor
  · rw [Rat.le_iff_sub_nonneg, h1]
    exact Rat.add_nonneg hB (Rat.mul_nonneg (by grind) hC)
  constructor
  · rw [Rat.le_iff_sub_nonneg, h2]
    exact hC
  · rw [Rat.le_iff_sub_nonneg, h3]
    exact hA

/-- Boxed unconditional cubic Wilson inequality
`1 - p0 = phi/Z <= 3/2 (1 - r1)`. -/
theorem cubic_wilson_axial {x : Cubic} (hx : x.Nonneg) :
    x.p ≤ (3 / 2 : Rat) * (1 - x.r1) := by
  have h := (x.cubic_p_inequalities hx).1
  unfold Cubic.r1
  grind

/-- `r1 = 1` iff all non-neutral orbit traces vanish, equivalently `p = 0`. -/
theorem r1_eq_one_iff {x : Cubic} (hx : x.Nonneg) :
    x.r1 = 1 ↔ x.p = 0 := by
  constructor
  · intro hr1
    have hr : x.r1 = 1 := hr1
    have hle : x.p ≤ 0 := by
      have h := x.cubic_wilson_axial hx
      rw [hr] at h
      have h0 : (1 : Rat) - 1 = 0 := by grind
      rw [h0, Rat.mul_zero] at h
      exact h
    have hp0 := x.p_nonneg hx
    exact Rat.le_antisymm hle hp0
  · intro hp
    have hsum0 : 3 * x.d1 + 3 * x.d2 + x.d3 = 0 := by
      have hpd := (x.cubic_dictionary).1
      have hsum : (3 * x.d1 + 3 * x.d2 + x.d3) / 8 = 0 := by
        rw [← hpd, hp]
      have hsum' : (3 * x.d1 + 3 * x.d2 + x.d3) * (8 : Rat)⁻¹ = 0 := by
        simpa only [Rat.div_def] using hsum
      have hmul := congrArg (fun t : Rat => t * 8) hsum'
      have h8inv : (8 : Rat)⁻¹ * 8 = 1 := Rat.inv_mul_cancel 8 (by grind)
      have hl : ((3 * x.d1 + 3 * x.d2 + x.d3) * (8 : Rat)⁻¹) * 8 =
          (3 * x.d1 + 3 * x.d2 + x.d3) := by
        rw [Rat.mul_assoc, h8inv, Rat.mul_one]
      have hr : (0 : Rat) * 8 = 0 := Rat.zero_mul 8
      rw [hl, hr] at hmul
      exact hmul
    rcases x.cubic_polytope hx with ⟨hd1n, hd2n, hd3n, _⟩
    have hd1 : x.d1 = 0 := by grind
    simp only [Cubic.r1, hd1]
    grind

/-! ## Sharp necessary bounds under `theta <= delta` -/

/-- From `theta = z + phi <= delta`, the non-neutral probability obeys
`p <= (delta - z)/(1 + delta)`. -/
theorem p_le_of_theta_le {x : Cubic} (hδ : 0 < δ) (hx : x.Nonneg)
    (hθ : x.theta ≤ δ) :
    x.p ≤ (δ - x.z) / (1 + δ) := by
  rcases hx with ⟨hz, ha, hb, hc⟩
  have hZ : 0 < x.Z := x.Z_pos ⟨hz, ha, hb, hc⟩
  have hden : 0 < 1 + δ := by grind
  unfold Cubic.p
  rw [rat_div_le_iff hZ]
  have hmul : ((δ - x.z) / (1 + δ)) * x.Z = ((δ - x.z) * x.Z) / (1 + δ) := by
    simp only [Rat.div_def]
    grind
  rw [hmul, rat_le_div_iff hden]
  rw [Rat.le_iff_sub_nonneg]
  have hid : (δ - x.z) * x.Z - x.phi * (1 + δ) =
      (1 + x.z) * (δ - x.theta) := by
    unfold Cubic.Z Cubic.theta Cubic.phi
    grind
  rw [hid]
  apply Rat.mul_nonneg
  · grind
  · rw [Rat.le_iff_sub_nonneg] at hθ
    exact hθ

/-- Sharp necessary bounds under `X <= c` (`theta <= delta`) at fixed neutral
trace `z`: `d1,d3 <= 2(delta-z)/(1+delta)`, `d2 <= (4/3)(delta-z)/(1+delta)`. -/
theorem necessary_bounds {x : Cubic} (hδ : 0 < δ) (hx : x.Nonneg)
    (hθ : x.theta ≤ δ) :
    x.d1 ≤ 2 * (δ - x.z) / (1 + δ) ∧
    x.d2 ≤ (4 / 3 : Rat) * (δ - x.z) / (1 + δ) ∧
    x.d3 ≤ 2 * (δ - x.z) / (1 + δ) := by
  have hZ := x.Z_pos hx
  have hp := x.p_le_of_theta_le hδ hx hθ
  have hd1p : x.d1 ≤ 2 * x.p := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : 2 * x.p - x.d1 = (4 * x.a + 2 * x.b) / x.Z := by
      unfold Cubic.p Cubic.d1 Cubic.phi
      simp only [Rat.div_def]
      grind
    rw [hid]
    rcases hx with ⟨hz, ha, hb, hc⟩
    exact rat_div_nonneg (by grind) hZ
  have hd2p : x.d2 ≤ (4 / 3 : Rat) * x.p := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : (4 / 3 : Rat) * x.p - x.d2 = (4 * x.c) / (3 * x.Z) := by
      unfold Cubic.p Cubic.d2 Cubic.phi
      simp only [Rat.div_def]
      grind
    rw [hid]
    rcases hx with ⟨hz, ha, hb, hc⟩
    exact rat_div_nonneg (by grind) (by grind)
  have hd3p : x.d3 ≤ 2 * x.p := by
    rw [Rat.le_iff_sub_nonneg]
    have hid : 2 * x.p - x.d3 = (6 * x.b) / x.Z := by
      unfold Cubic.p Cubic.d3 Cubic.phi
      simp only [Rat.div_def]
      grind
    rw [hid]
    rcases hx with ⟨hz, ha, hb, hc⟩
    exact rat_div_nonneg (by grind) hZ
  have hc1 : 2 * x.p ≤ 2 * (δ - x.z) / (1 + δ) := by
    calc 2 * x.p ≤ 2 * ((δ - x.z) / (1 + δ)) :=
          Rat.mul_le_mul_of_nonneg_left hp (by grind)
      _ = 2 * (δ - x.z) / (1 + δ) := by
          simp only [Rat.div_def]; grind
  have hc2 : (4 / 3 : Rat) * x.p ≤ (4 / 3 : Rat) * (δ - x.z) / (1 + δ) := by
    calc (4 / 3 : Rat) * x.p ≤ (4 / 3 : Rat) * ((δ - x.z) / (1 + δ)) :=
          Rat.mul_le_mul_of_nonneg_left hp (by grind)
      _ = (4 / 3 : Rat) * (δ - x.z) / (1 + δ) := by
          simp only [Rat.div_def]; grind
  exact ⟨Rat.le_trans hd1p hc1, Rat.le_trans hd2p hc2,
    Rat.le_trans hd3p hc1⟩

/-! ## Sufficient twist-subset certificates -/

/-- Generic threshold cleft: if `z <= A0 <= delta` and
`p <= (delta - A0)/(1 + delta)`, then `theta <= delta`. -/
theorem theta_le_of_p_le {x : Cubic} (hδ : 0 < δ) (hx : x.Nonneg)
    {A0 : Rat} (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hp : x.p ≤ (δ - A0) / (1 + δ)) :
    x.theta ≤ δ := by
  rcases hx with ⟨hz, ha, hb, hc⟩
  have hZ : 0 < x.Z := x.Z_pos ⟨hz, ha, hb, hc⟩
  have hden : 0 < 1 + δ := by grind
  have hA1pos : 0 < 1 + A0 := by grind
  have hδA : 0 ≤ δ - A0 := by grind
  unfold Cubic.p at hp
  rw [rat_div_le_iff hZ] at hp
  have hmul : x.phi * (1 + δ) ≤ (δ - A0) * x.Z := by
    have h := hp
    have heq : ((δ - A0) / (1 + δ)) * x.Z = ((δ - A0) * x.Z) / (1 + δ) := by
      simp only [Rat.div_def]; grind
    rw [heq, rat_le_div_iff hden] at h
    exact h
  have hZeq : x.Z = 1 + x.z + x.phi := by
    simp only [Cubic.Z, Cubic.phi]; grind
  rw [hZeq] at hmul
  have hnon : 0 ≤ (δ - A0) * (1 + x.z + x.phi) - x.phi * (1 + δ) :=
    (Rat.le_iff_sub_nonneg _ _).mp hmul
  have hnon2 : 0 ≤ (δ - A0) * (1 + x.z) - x.phi * (1 + A0) := by
    have hid : (δ - A0) * (1 + x.z) - x.phi * (1 + A0) =
        (δ - A0) * (1 + x.z + x.phi) - x.phi * (1 + δ) := by grind
    rwa [hid]
  have h1 : x.phi * (1 + A0) ≤ (δ - A0) * (1 + x.z) :=
    (Rat.le_iff_sub_nonneg _ _).mpr hnon2
  have hzA : 1 + x.z ≤ 1 + A0 := by grind
  have h2 : (δ - A0) * (1 + x.z) ≤ (δ - A0) * (1 + A0) :=
    Rat.mul_le_mul_of_nonneg_left hzA hδA
  have h3 : x.phi * (1 + A0) ≤ (δ - A0) * (1 + A0) := Rat.le_trans h1 h2
  have h3' : (1 + A0) * x.phi ≤ (1 + A0) * (δ - A0) := by
    rw [Rat.mul_comm (1 + A0) x.phi, Rat.mul_comm (1 + A0) (δ - A0)]
    exact h3
  have hφ : x.phi ≤ δ - A0 := Rat.le_of_mul_le_mul_left h3' hA1pos
  unfold Cubic.theta
  grind

/-- Single axial twist certificate (`K_{1} = 3/2`):
`r1 >= 1 - (delta - A0)/((3/2)(1 + delta))` implies `theta <= delta`. -/
theorem twist_certificate_one {x : Cubic} {δ A0 : Rat}
    (hδ : 0 < δ) (hx : x.Nonneg) (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hr1 : 1 - (δ - A0) / ((3 / 2 : Rat) * (1 + δ)) ≤ x.r1) :
    x.theta ≤ δ := by
  have hd1 : x.d1 ≤ (δ - A0) / ((3 / 2 : Rat) * (1 + δ)) := by
    unfold Cubic.r1 at hr1; grind
  have hp1 := (x.cubic_p_inequalities hx).1
  have heps : (3 / 2 : Rat) *
      ((δ - A0) / ((3 / 2 : Rat) * (1 + δ))) = (δ - A0) / (1 + δ) := by
    simp only [Rat.div_def]; grind
  have h2 : (3 / 2 : Rat) * x.d1 ≤ (δ - A0) / (1 + δ) := by
    have h := Rat.mul_le_mul_of_nonneg_left hd1 (by grind : (0 : Rat) ≤ 3 / 2)
    rwa [heps] at h
  exact theta_le_of_p_le hδ hx hAz hAδ (Rat.le_trans hp1 h2)

/-- Two-twist certificate `{1,2}` (`K_{1,2} = 1`). -/
theorem twist_certificate_one_two {x : Cubic} {δ A0 : Rat}
    (hδ : 0 < δ) (hx : x.Nonneg) (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hr1 : 1 - (δ - A0) / (1 + δ) ≤ x.r1)
    (hr2 : 1 - (δ - A0) / (1 + δ) ≤ x.r2) :
    x.theta ≤ δ := by
  have hd1 : x.d1 ≤ (δ - A0) / (1 + δ) := by
    unfold Cubic.r1 at hr1; grind
  have hd2 : x.d2 ≤ (δ - A0) / (1 + δ) := by
    unfold Cubic.r2 at hr2; grind
  rcases x.cubic_polytope hx with ⟨_, _, _, _, h23, _⟩
  have hpd := (x.cubic_dictionary).1
  have hp : x.p ≤ (δ - A0) / (1 + δ) := by
    rw [hpd]; grind
  exact theta_le_of_p_le hδ hx hAz hAδ hp

/-- Two-twist certificate `{1,3}` (`K_{1,3} = 1`). -/
theorem twist_certificate_one_three {x : Cubic} {δ A0 : Rat}
    (hδ : 0 < δ) (hx : x.Nonneg) (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hr1 : 1 - (δ - A0) / (1 + δ) ≤ x.r1)
    (hr3 : 1 - (δ - A0) / (1 + δ) ≤ x.r3) :
    x.theta ≤ δ := by
  have hd1 : x.d1 ≤ (δ - A0) / (1 + δ) := by
    unfold Cubic.r1 at hr1; grind
  have hd3 : x.d3 ≤ (δ - A0) / (1 + δ) := by
    unfold Cubic.r3 at hr3; grind
  rcases x.cubic_polytope hx with ⟨_, _, _, _, _, h2⟩
  have hpd := (x.cubic_dictionary).1
  have hp : x.p ≤ (δ - A0) / (1 + δ) := by
    rw [hpd]; grind
  exact theta_le_of_p_le hδ hx hAz hAδ hp

/-- Two-twist certificate `{2,3}` (`K_{2,3} = 5/4`). -/
theorem twist_certificate_two_three {x : Cubic} {δ A0 : Rat}
    (hδ : 0 < δ) (hx : x.Nonneg) (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hr2 : 1 - (δ - A0) / ((5 / 4 : Rat) * (1 + δ)) ≤ x.r2)
    (hr3 : 1 - (δ - A0) / ((5 / 4 : Rat) * (1 + δ)) ≤ x.r3) :
    x.theta ≤ δ := by
  have hd2 : x.d2 ≤ (δ - A0) / ((5 / 4 : Rat) * (1 + δ)) := by
    unfold Cubic.r2 at hr2; grind
  have hd3 : x.d3 ≤ (δ - A0) / ((5 / 4 : Rat) * (1 + δ)) := by
    unfold Cubic.r3 at hr3; grind
  have hp3 := (x.cubic_p_inequalities hx).2.2
  have heps : (5 / 4 : Rat) *
      ((δ - A0) / ((5 / 4 : Rat) * (1 + δ))) = (δ - A0) / (1 + δ) := by
    simp only [Rat.div_def]; grind
  have h23 : (3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3 ≤
      (3 / 4 : Rat) * ((δ - A0) / ((5 / 4 : Rat) * (1 + δ))) +
      (1 / 2 : Rat) * ((δ - A0) / ((5 / 4 : Rat) * (1 + δ))) := by
    have h1 := Rat.mul_le_mul_of_nonneg_left hd2 (by grind : (0 : Rat) ≤ 3 / 4)
    have h2 := Rat.mul_le_mul_of_nonneg_left hd3 (by grind : (0 : Rat) ≤ 1 / 2)
    grind
  have hsum : (3 / 4 : Rat) * ((δ - A0) / ((5 / 4 : Rat) * (1 + δ))) +
      (1 / 2 : Rat) * ((δ - A0) / ((5 / 4 : Rat) * (1 + δ))) =
      (δ - A0) / (1 + δ) := by
    simp only [Rat.div_def]; grind
  exact theta_le_of_p_le hδ hx hAz hAδ (Rat.le_trans hp3 (by rwa [hsum] at h23))

/-- All-twist certificate `{1,2,3}` (`K = 7/8`). -/
theorem twist_certificate_all {x : Cubic} {δ A0 : Rat}
    (hδ : 0 < δ) (hx : x.Nonneg) (hAz : x.z ≤ A0) (hAδ : A0 ≤ δ)
    (hr1 : 1 - (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) ≤ x.r1)
    (hr2 : 1 - (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) ≤ x.r2)
    (hr3 : 1 - (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) ≤ x.r3) :
    x.theta ≤ δ := by
  have hd1 : x.d1 ≤ (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) := by
    unfold Cubic.r1 at hr1; grind
  have hd2 : x.d2 ≤ (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) := by
    unfold Cubic.r2 at hr2; grind
  have hd3 : x.d3 ≤ (δ - A0) / ((7 / 8 : Rat) * (1 + δ)) := by
    unfold Cubic.r3 at hr3; grind
  have hpd := (x.cubic_dictionary).1
  have hp : x.p ≤ (δ - A0) / (1 + δ) := by
    rw [hpd]
    have heps : (7 / 8 : Rat) *
        ((δ - A0) / ((7 / 8 : Rat) * (1 + δ))) = (δ - A0) / (1 + δ) := by
      simp only [Rat.div_def]; grind
    grind
  exact theta_le_of_p_le hδ hx hAz hAδ hp

/-! ## Sharp extremal witnesses -/

/-- Pure singlet flux kernel (`c = delta`, all others zero). -/
def pureSinglet (δ : Rat) : Cubic := ⟨0, 0, 0, δ⟩

/-- Pure weight-1 flux orbit kernel (`a = delta/3`, `theta = delta`). -/
def pureWeight1 (δ : Rat) : Cubic := ⟨0, δ / 3, 0, 0⟩

/-- Pure weight-2 flux orbit kernel (`b = delta/3`, `theta = delta`). -/
def pureWeight2 (δ : Rat) : Cubic := ⟨0, 0, δ / 3, 0⟩

/-- K7 threshold kernel: all seven nonzero flux sectors equal `delta/7`. -/
def K7 (δ : Rat) : Cubic := ⟨0, δ / 7, δ / 7, δ / 7⟩

/-- K7 bad endpoint: all seven nonzero flux sectors equal `delta/(4 - 3 delta)`. -/
def K7bad (δ : Rat) : Cubic :=
  ⟨0, δ / (4 - 3 * δ), δ / (4 - 3 * δ), δ / (4 - 3 * δ)⟩

theorem pureSinglet_props {δ : Rat} (hδ : 0 < δ) :
    (pureSinglet δ).Nonneg ∧ (pureSinglet δ).theta = δ ∧
    (pureSinglet δ).d1 = 2 * δ / (1 + δ) ∧
    (pureSinglet δ).d2 = 0 ∧
    (pureSinglet δ).d3 = 2 * δ / (1 + δ) ∧
    (pureSinglet δ).r1 = (1 - δ) / (1 + δ) ∧
    (pureSinglet δ).r2 = 1 ∧
    (pureSinglet δ).r3 = (1 - δ) / (1 + δ) := by
  simp only [pureSinglet, Cubic.Nonneg, Cubic.theta, Cubic.phi, Cubic.d1,
    Cubic.d2, Cubic.d3, Cubic.r1, Cubic.r2, Cubic.r3, Cubic.Z]
  refine ⟨⟨by grind, by grind, by grind, by grind⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (first | (simp only [Rat.div_def]; grind) | grind)

theorem pureWeight1_props {δ : Rat} (hδ : 0 < δ) :
    (pureWeight1 δ).Nonneg ∧ (pureWeight1 δ).theta = δ ∧
    (pureWeight1 δ).d1 = 2 * δ / (3 * (1 + δ)) ∧
    (pureWeight1 δ).d2 = 4 * δ / (3 * (1 + δ)) ∧
    (pureWeight1 δ).d3 = 2 * δ / (1 + δ) ∧
    (pureWeight1 δ).r2 = (3 - δ) / (3 * (1 + δ)) := by
  simp only [pureWeight1, Cubic.Nonneg, Cubic.theta, Cubic.phi, Cubic.d1,
    Cubic.d2, Cubic.d3, Cubic.r2, Cubic.Z]
  refine ⟨⟨by grind, by grind, by grind, by grind⟩, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (first | (simp only [Rat.div_def]; grind) | grind)

theorem pureWeight2_props {δ : Rat} (hδ : 0 < δ) :
    (pureWeight2 δ).Nonneg ∧ (pureWeight2 δ).theta = δ ∧
    (pureWeight2 δ).d2 = 4 * δ / (3 * (1 + δ)) := by
  simp only [pureWeight2, Cubic.Nonneg, Cubic.theta, Cubic.phi, Cubic.d2, Cubic.Z]
  refine ⟨⟨by grind, by grind, by grind, by grind⟩, ?_, ?_⟩ <;>
    (first | (simp only [Rat.div_def]; grind) | grind)

theorem K7_props {δ : Rat} (hδ : 0 < δ) :
    (K7 δ).Nonneg ∧ (K7 δ).theta = δ ∧
    (K7 δ).d1 = 8 * δ / (7 * (1 + δ)) ∧
    (K7 δ).d2 = 8 * δ / (7 * (1 + δ)) ∧
    (K7 δ).d3 = 8 * δ / (7 * (1 + δ)) ∧
    (K7 δ).r1 = (7 - δ) / (7 * (1 + δ)) ∧
    (K7 δ).r2 = (7 - δ) / (7 * (1 + δ)) ∧
    (K7 δ).r3 = (7 - δ) / (7 * (1 + δ)) := by
  simp only [K7, Cubic.Nonneg, Cubic.theta, Cubic.phi, Cubic.d1, Cubic.d2,
    Cubic.d3, Cubic.r1, Cubic.r2, Cubic.r3, Cubic.Z]
  refine ⟨⟨by grind, by grind, by grind, by grind⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (first | (simp only [Rat.div_def]; grind) | grind)

theorem K7bad_props {δ : Rat} (hδ : 0 < δ) (h4 : 0 < 4 - 3 * δ) :
    (K7bad δ).Nonneg ∧ (K7bad δ).theta = 7 * δ / (4 - 3 * δ) ∧
    δ < (K7bad δ).theta ∧
    (K7bad δ).d1 = 2 * δ / (1 + δ) ∧
    (K7bad δ).d2 = 2 * δ / (1 + δ) ∧
    (K7bad δ).d3 = 2 * δ / (1 + δ) ∧
    (K7bad δ).r1 = (1 - δ) / (1 + δ) ∧
    (K7bad δ).r2 = (1 - δ) / (1 + δ) ∧
    (K7bad δ).r3 = (1 - δ) / (1 + δ) := by
  have hw : 0 < δ / (4 - 3 * δ) := rat_div_pos hδ h4
  simp only [K7bad, Cubic.Nonneg, Cubic.theta, Cubic.phi, Cubic.d1, Cubic.d2,
    Cubic.d3, Cubic.r1, Cubic.r2, Cubic.r3, Cubic.Z]
  have hZpos : 0 < 1 + 7 * (δ / (4 - 3 * δ)) := by
    have h7 : 0 < 7 * (δ / (4 - 3 * δ)) := by
      exact Rat.mul_pos (by grind) hw
    grind
  refine ⟨⟨by grind, by grind, by grind, Rat.le_of_lt hw⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · first | (simp only [Rat.div_def]; grind) | grind
  · -- `delta < 7 delta/(4 - 3 delta)`
    rw [Rat.lt_iff_sub_pos]
    have htheta7 : 0 + (3 * (δ / (4 - 3 * δ)) + 3 * (δ / (4 - 3 * δ)) +
        δ / (4 - 3 * δ)) = 7 * (δ / (4 - 3 * δ)) := by grind
    rw [htheta7]
    have hid : 7 * (δ / (4 - 3 * δ)) - δ = 3 * δ * (1 + δ) / (4 - 3 * δ) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    apply rat_div_pos
    · exact Rat.mul_pos (Rat.mul_pos (by grind) hδ) (by grind)
    · exact h4
  all_goals (first | (simp only [Rat.div_def]; grind) | grind)

/-- Sharp threshold values: `r_min`, `r_c`, `r_all`. -/
def rMin (δ : Rat) : Rat := (1 - δ) / (1 + δ)
def rC (δ : Rat) : Rat := (3 - δ) / (3 * (1 + δ))
def rAll (δ : Rat) : Rat := (7 - δ) / (7 * (1 + δ))

/-- The all-twist certificate threshold at neutral bound `A0 = 0` is attained
by the K7 kernel `w = delta/7`, with `theta = delta`. -/
theorem K7_attains_all_twist_threshold {δ : Rat} (hδ : 0 < δ) :
    (K7 δ).r1 = 1 - (δ - 0) / ((7 / 8 : Rat) * (1 + δ)) ∧
    (K7 δ).r2 = 1 - (δ - 0) / ((7 / 8 : Rat) * (1 + δ)) ∧
    (K7 δ).r3 = 1 - (δ - 0) / ((7 / 8 : Rat) * (1 + δ)) ∧
    (K7 δ).theta = δ := by
  rcases K7_props hδ with ⟨_, hθ, _, _, _, hr1, hr2, hr3⟩
  refine ⟨?_, ?_, ?_, hθ⟩ <;>
    (first | (simp only [Rat.div_def] at hr1 hr2 hr3 ⊢; grind) | grind)

/-- The single-axial certificate threshold at `A0 = 0` is attained by the pure
weight-1 kernel, with `theta = delta`. -/
theorem pureWeight1_attains_axial_threshold {δ : Rat} (hδ : 0 < δ) :
    (pureWeight1 δ).r1 = 1 - (δ - 0) / ((3 / 2 : Rat) * (1 + δ)) ∧
    (pureWeight1 δ).theta = δ := by
  rcases pureWeight1_props hδ with ⟨_, hθ, hd1, _, _, _⟩
  refine ⟨?_, hθ⟩
  simp only [Cubic.r1, hd1]
  first | (simp only [Rat.div_def]; grind) | grind

/-- The K7 threshold kernel has all seven twists equal to `r_all` and
`theta = delta`: the all-twist bound `r_all` is sharp. -/
theorem K7_attains_rAll {δ : Rat} (hδ : 0 < δ) :
    (K7 δ).r1 = rAll δ ∧ (K7 δ).r2 = rAll δ ∧ (K7 δ).r3 = rAll δ ∧
    (K7 δ).theta = δ := by
  rcases K7_props hδ with ⟨_, hθ, _, _, _, hr1, hr2, hr3⟩
  exact ⟨hr1, hr2, hr3, hθ⟩

/-- The K7 bad endpoint has all seven twists equal to `r_min` yet
`theta > delta`: the strict window `[r_min, r_all)` cannot be closed by
positivity/cubic symmetry alone. -/
theorem K7bad_attains_rMin_exceeds {δ : Rat} (hδ : 0 < δ) (h4 : 0 < 4 - 3 * δ) :
    (K7bad δ).Nonneg ∧ (K7bad δ).r1 = rMin δ ∧
    (K7bad δ).r2 = rMin δ ∧ (K7bad δ).r3 = rMin δ ∧
    δ < (K7bad δ).theta := by
  rcases K7bad_props hδ h4 with ⟨hn, hθ, hlt, _, _, _, hr1, hr2, hr3⟩
  exact ⟨hn, hr1, hr2, hr3, hlt⟩

end Cubic

end YM.W36A


namespace YM.W38_066

open YM.W36A
open YM.W36B

/-! ## Part 1: per-orbit cubic LP envelope (report-041 Table (0.2)) -/

theorem per_orbit_one {x : Cubic} (hx : x.Nonneg) {ε : Rat} (h1 : x.d1 ≤ ε) :
    x.A ≤ (3 / 2 : Rat) * ε ∧ x.B ≤ (3 / 4 : Rat) * ε ∧
      x.C ≤ (1 / 2 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hA' : x.A ≤ (3 / 2 : Rat) * x.d1 := by
    rw [hd1]; grind
  have hB' : x.B ≤ (3 / 4 : Rat) * x.d1 := by
    rw [hd1]; grind
  have hC' : x.C ≤ (1 / 2 : Rat) * x.d1 := by
    rw [hd1]; grind
  refine ⟨?_, ?_, ?_⟩
  · exact Rat.le_trans hA' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))
  · exact Rat.le_trans hB' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))
  · exact Rat.le_trans hC' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))

theorem per_orbit_one_two {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h2 : x.d2 ≤ ε) :
    x.A ≤ (3 / 4 : Rat) * ε ∧ x.B ≤ (3 / 4 : Rat) * ε ∧
      x.C ≤ (1 / 2 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hA' : x.A ≤ (3 / 4 : Rat) * x.d2 := by
    rw [hd2]; grind
  have hB' : x.B ≤ (3 / 4 : Rat) * x.d2 := by
    rw [hd2]; grind
  have hC' : x.C ≤ (1 / 2 : Rat) * x.d1 := by
    rw [hd1]; grind
  refine ⟨?_, ?_, ?_⟩
  · exact Rat.le_trans hA' (Rat.mul_le_mul_of_nonneg_left h2 (by grind))
  · exact Rat.le_trans hB' (Rat.mul_le_mul_of_nonneg_left h2 (by grind))
  · exact Rat.le_trans hC' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))

theorem per_orbit_one_three {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h3 : x.d3 ≤ ε) :
    x.A ≤ (1 / 2 : Rat) * ε ∧ x.B ≤ (3 / 4 : Rat) * ε ∧
      x.C ≤ (1 / 2 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hA' : x.A ≤ (1 / 2 : Rat) * x.d3 := by
    rw [hd3]; grind
  have hB' : x.B ≤ (3 / 4 : Rat) * x.d1 := by
    rw [hd1]; grind
  have hC' : x.C ≤ (1 / 2 : Rat) * x.d1 := by
    rw [hd1]; grind
  refine ⟨?_, ?_, ?_⟩
  · exact Rat.le_trans hA' (Rat.mul_le_mul_of_nonneg_left h3 (by grind))
  · exact Rat.le_trans hB' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))
  · exact Rat.le_trans hC' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))

theorem per_orbit_two_three {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h2 : x.d2 ≤ ε) (h3 : x.d3 ≤ ε) :
    x.A ≤ (1 / 2 : Rat) * ε ∧ x.B ≤ (3 / 4 : Rat) * ε ∧
      x.C ≤ (1 / 2 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hA' : x.A ≤ (1 / 2 : Rat) * x.d3 := by
    rw [hd3]; grind
  have hB' : x.B ≤ (3 / 4 : Rat) * x.d2 := by
    rw [hd2]; grind
  have hC' : x.C ≤ (1 / 2 : Rat) * x.d3 := by
    rw [hd3]; grind
  refine ⟨?_, ?_, ?_⟩
  · exact Rat.le_trans hA' (Rat.mul_le_mul_of_nonneg_left h3 (by grind))
  · exact Rat.le_trans hB' (Rat.mul_le_mul_of_nonneg_left h2 (by grind))
  · exact Rat.le_trans hC' (Rat.mul_le_mul_of_nonneg_left h3 (by grind))

theorem per_orbit_all {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h2 : x.d2 ≤ ε) (h3 : x.d3 ≤ ε) :
    x.A ≤ (1 / 2 : Rat) * ε ∧ x.B ≤ (3 / 4 : Rat) * ε ∧
      x.C ≤ (1 / 2 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hA' : x.A ≤ (1 / 2 : Rat) * x.d3 := by
    rw [hd3]; grind
  have hB' : x.B ≤ (3 / 4 : Rat) * x.d2 := by
    rw [hd2]; grind
  have hC' : x.C ≤ (1 / 2 : Rat) * x.d1 := by
    rw [hd1]; grind
  refine ⟨?_, ?_, ?_⟩
  · exact Rat.le_trans hA' (Rat.mul_le_mul_of_nonneg_left h3 (by grind))
  · exact Rat.le_trans hB' (Rat.mul_le_mul_of_nonneg_left h2 (by grind))
  · exact Rat.le_trans hC' (Rat.mul_le_mul_of_nonneg_left h1 (by grind))

/-! ### Aggregate orbit-sum constants `K_S = (3/2, 1, 1, 5/4, 7/8)` -/

theorem sum_bound_one {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) : x.p ≤ (3 / 2 : Rat) * ε := by
  have h := (x.cubic_p_inequalities hx).1
  exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_left h1 (by grind))

theorem sum_bound_one_two {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h2 : x.d2 ≤ ε) : x.p ≤ (1 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hid : (x.d1 + x.d2) / 2 - x.p = x.B / 3 := by
    rw [hd1, hd2, hp]; grind
  have hle : x.p ≤ (x.d1 + x.d2) / 2 := by
    rw [Rat.le_iff_sub_nonneg, hid]
    exact YM.W36A.rat_div_nonneg hB (by grind)
  have hsum12 : x.d1 + x.d2 ≤ ε + ε := by grind
  have hhalf : (x.d1 + x.d2) / 2 ≤ (ε + ε) / 2 := by
    have h := Rat.mul_le_mul_of_nonneg_left hsum12 (by grind : (0 : Rat) ≤ 1 / 2)
    simp only [Rat.div_def]
    grind
  have hε : (ε + ε) / 2 = ε := by grind
  have hhalf' : (x.d1 + x.d2) / 2 ≤ ε := by rw [hε] at hhalf; exact hhalf
  exact Rat.le_trans hle (by simpa using hhalf')

theorem sum_bound_one_three {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h3 : x.d3 ≤ ε) : x.p ≤ (1 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hdiff : ((3 / 4 : Rat) * x.d1 + (1 / 4 : Rat) * x.d3) - x.p = x.C := by
    rw [hd1, hd3, hp]; grind
  have hle : x.p ≤ (3 / 4 : Rat) * x.d1 + (1 / 4 : Rat) * x.d3 := by
    rw [Rat.le_iff_sub_nonneg, hdiff]; grind
  have hm1 := Rat.mul_le_mul_of_nonneg_left h1 (by grind : (0 : Rat) ≤ 3 / 4)
  have hm3 := Rat.mul_le_mul_of_nonneg_left h3 (by grind : (0 : Rat) ≤ 1 / 4)
  have hsum : (3 / 4 : Rat) * x.d1 + (1 / 4 : Rat) * x.d3 ≤
      (3 / 4 : Rat) * ε + (1 / 4 : Rat) * ε := by grind
  have hone : (3 / 4 : Rat) * ε + (1 / 4 : Rat) * ε = (1 : Rat) * ε := by grind
  exact Rat.le_trans hle (by rw [hone] at hsum; exact hsum)

theorem sum_bound_two_three {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h2 : x.d2 ≤ ε) (h3 : x.d3 ≤ ε) : x.p ≤ (5 / 4 : Rat) * ε := by
  rcases x.orbit_probs_nonneg hx with ⟨hA, hB, hC⟩
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hdiff : ((3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3) - x.p = x.A := by
    rw [hd2, hd3, hp]; grind
  have hle : x.p ≤ (3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3 := by
    rw [Rat.le_iff_sub_nonneg, hdiff]; grind
  have hm2 := Rat.mul_le_mul_of_nonneg_left h2 (by grind : (0 : Rat) ≤ 3 / 4)
  have hm3 := Rat.mul_le_mul_of_nonneg_left h3 (by grind : (0 : Rat) ≤ 1 / 2)
  have hsum : (3 / 4 : Rat) * x.d2 + (1 / 2 : Rat) * x.d3 ≤
      (3 / 4 : Rat) * ε + (1 / 2 : Rat) * ε := by grind
  have hone : (3 / 4 : Rat) * ε + (1 / 2 : Rat) * ε = (5 / 4 : Rat) * ε := by grind
  exact Rat.le_trans hle (by rw [hone] at hsum; exact hsum)

theorem sum_bound_all {x : Cubic} (hx : x.Nonneg) {ε : Rat}
    (h1 : x.d1 ≤ ε) (h2 : x.d2 ≤ ε) (h3 : x.d3 ≤ ε) :
    x.p ≤ (7 / 8 : Rat) * ε := by
  rcases x.cubic_dictionary with ⟨hp, hd1, hd2, hd3, hAe, hBe, hCe⟩
  have hle : x.p = (3 * x.d1 + 3 * x.d2 + x.d3) / 8 := hp
  have hsum : 3 * x.d1 + 3 * x.d2 + x.d3 ≤ 3 * ε + 3 * ε + ε := by grind
  have hdiv : (3 * x.d1 + 3 * x.d2 + x.d3) / 8 ≤ (3 * ε + 3 * ε + ε) / 8 := by
    have h := Rat.mul_le_mul_of_nonneg_left hsum (by grind : (0 : Rat) ≤ 1 / 8)
    simp only [Rat.div_def]
    grind
  have hone : (3 * ε + 3 * ε + ε) / 8 = (7 / 8 : Rat) * ε := by grind
  rw [hle]
  exact Rat.le_trans hdiv (by rw [hone]; exact Rat.le_refl)

/-! ### Realization of orbit probabilities and sharpness vertices -/

/-- Cubic data realizing arbitrary orbit probabilities `A,B,C` with `A+B+C<1`
and neutral excitation trace `z = 0`. -/
def ofProbs (A B C : Rat) : Cubic :=
  ⟨0, A / (3 * (1 - (A + B + C))), B / (3 * (1 - (A + B + C))),
    C / (1 - (A + B + C))⟩

theorem ofProbs_spec {A B C : Rat} (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hp : A + B + C < 1) :
    (ofProbs A B C).Nonneg ∧
    (ofProbs A B C).A = A ∧ (ofProbs A B C).B = B ∧ (ofProbs A B C).C = C ∧
    (ofProbs A B C).d1 = (2 / 3 : Rat) * A + (4 / 3 : Rat) * B + 2 * C ∧
    (ofProbs A B C).d2 = (4 / 3 : Rat) * (A + B) ∧
    (ofProbs A B C).d3 = 2 * (A + C) ∧
    (ofProbs A B C).theta = (A + B + C) / (1 - (A + B + C)) := by
  have hden : 0 < 1 - (A + B + C) := by grind
  have h3den : 0 < 3 * (1 - (A + B + C)) := by grind
  have hAdiv : 0 ≤ A / (3 * (1 - (A + B + C))) :=
    YM.W36A.rat_div_nonneg hA h3den
  have hBdiv : 0 ≤ B / (3 * (1 - (A + B + C))) :=
    YM.W36A.rat_div_nonneg hB h3den
  have hCdiv : 0 ≤ C / (1 - (A + B + C)) :=
    YM.W36A.rat_div_nonneg hC hden
  have hspec := ofProbs A B C
  refine ⟨⟨Rat.le_refl, hAdiv, hBdiv, hCdiv⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Cubic.A, Cubic.Z, ofProbs]
    simp only [Rat.div_def]
    grind
  · simp only [Cubic.B, Cubic.Z, ofProbs]
    simp only [Rat.div_def]
    grind
  · simp only [Cubic.C, Cubic.Z, ofProbs]
    simp only [Rat.div_def]
    grind
  · rw [ofProbs, Cubic.d1, Cubic.Z]
    simp only [Rat.div_def]
    grind
  · rw [ofProbs, Cubic.d2, Cubic.Z]
    simp only [Rat.div_def]
    grind
  · rw [ofProbs, Cubic.d3, Cubic.Z]
    simp only [Rat.div_def]
    grind
  · rw [ofProbs, Cubic.theta, Cubic.phi]
    simp only [Rat.div_def]
    grind

/-! ### Sharpness of the per-orbit envelope and aggregate constants -/

theorem sharp_one_A {ε : Rat} (h0 : 0 < ε) (h1 : (3 / 2 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.A = (3 / 2 : Rat) * ε := by
  have hp : (3 / 2 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((3 / 2 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (3 / 2 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, hA⟩
  rw [hd1]; grind

theorem sharp_one_B {ε : Rat} (h0 : 0 < ε) (h1 : (3 / 2 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.B = (3 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, hB⟩
  rw [hd1]; grind

theorem sharp_one_C {ε : Rat} (h0 : 0 < ε) (h1 : (3 / 2 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.C = (1 / 2 : Rat) * ε := by
  have hp : 0 + 0 + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 0 ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := 0) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, hC⟩
  rw [hd1]; grind

theorem sharp_one_sum {ε : Rat} (h0 : 0 < ε) (h1 : (3 / 2 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.p = (3 / 2 : Rat) * ε := by
  have hp : (3 / 2 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((3 / 2 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (3 / 2 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  have hd1le : (ofProbs ((3 / 2 : Rat) * ε) 0 0).d1 ≤ ε := by rw [hd1]; grind
  have hple : (ofProbs ((3 / 2 : Rat) * ε) 0 0).p = (3 / 2 : Rat) * ε := by
    have hdic := (Cubic.cubic_dictionary (ofProbs ((3 / 2 : Rat) * ε) 0 0)).1
    rw [hdic, hd1, hd2, hd3]
    grind
  exact ⟨hn, hd1le, hple⟩

theorem sharp_one_two_A {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧
      x.A = (3 / 4 : Rat) * ε := by
  have hp : (3 / 4 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((3 / 4 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (3 / 4 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hA⟩
  · rw [hd1]; grind
  · rw [hd2]; grind

theorem sharp_one_two_B {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧
      x.B = (3 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hB⟩
  · rw [hd1]; grind
  · rw [hd2]; grind

theorem sharp_one_two_C {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧
      x.C = (1 / 2 : Rat) * ε := by
  have hp : 0 + 0 + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 0 ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := 0) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hC⟩
  · rw [hd1]; grind
  · rw [hd2]; grind

theorem sharp_one_two_sum {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧ x.p = ε := by
  have hp : (3 / 4 : Rat) * ε + 0 + (1 / 4 : Rat) * ε < 1 := by grind
  have hpq : (3 / 4 : Rat) * ε + 0 + (1 / 4 : Rat) * ε = ε := by grind
  refine ⟨ofProbs ((3 / 4 : Rat) * ε) 0 ((1 / 4 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := (3 / 4 : Rat) * ε) (B := 0) (C := (1 / 4 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  have hd1le : (ofProbs ((3 / 4 : Rat) * ε) 0 ((1 / 4 : Rat) * ε)).d1 ≤ ε := by
    rw [hd1]; grind
  have hd2le : (ofProbs ((3 / 4 : Rat) * ε) 0 ((1 / 4 : Rat) * ε)).d2 ≤ ε := by
    rw [hd2]; grind
  have hple : (ofProbs ((3 / 4 : Rat) * ε) 0 ((1 / 4 : Rat) * ε)).p = ε := by
    have hdic := (Cubic.cubic_dictionary
      (ofProbs ((3 / 4 : Rat) * ε) 0 ((1 / 4 : Rat) * ε))).1
    rw [hdic, hd1, hd2, hd3]
    grind
  exact ⟨hn, hd1le, hd2le, hple⟩

theorem sharp_one_three_A {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d3 ≤ ε ∧
      x.A = (1 / 2 : Rat) * ε := by
  have hp : (1 / 2 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((1 / 2 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (1 / 2 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hA⟩
  · rw [hd1]; grind
  · rw [hd3]; grind

theorem sharp_one_three_B {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d3 ≤ ε ∧
      x.B = (3 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hB⟩
  · rw [hd1]; grind
  · rw [hd3]; grind

theorem sharp_one_three_C {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d3 ≤ ε ∧
      x.C = (1 / 2 : Rat) * ε := by
  have hp : 0 + 0 + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 0 ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := 0) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hC⟩
  · rw [hd1]; grind
  · rw [hd3]; grind

theorem sharp_one_three_sum {ε : Rat} (h0 : 0 < ε) (h1 : ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d3 ≤ ε ∧ x.p = ε := by
  have hp : (1 / 2 : Rat) * ε + (1 / 2 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs ((1 / 2 : Rat) * ε) ((1 / 2 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := (1 / 2 : Rat) * ε) (B := (1 / 2 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  have hd1le : (ofProbs ((1 / 2 : Rat) * ε) ((1 / 2 : Rat) * ε) 0).d1 ≤ ε := by
    rw [hd1]; grind
  have hd3le : (ofProbs ((1 / 2 : Rat) * ε) ((1 / 2 : Rat) * ε) 0).d3 ≤ ε := by
    rw [hd3]; grind
  have hple : (ofProbs ((1 / 2 : Rat) * ε) ((1 / 2 : Rat) * ε) 0).p = ε := by
    have hdic := (Cubic.cubic_dictionary
      (ofProbs ((1 / 2 : Rat) * ε) ((1 / 2 : Rat) * ε) 0)).1
    rw [hdic, hd1, hd2, hd3]
    grind
  exact ⟨hn, hd1le, hd3le, hple⟩

theorem sharp_two_three_A {ε : Rat} (h0 : 0 < ε) (h1 : (5 / 4 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.A = (1 / 2 : Rat) * ε := by
  have hp : (1 / 2 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((1 / 2 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (1 / 2 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hA⟩
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_two_three_B {ε : Rat} (h0 : 0 < ε) (h1 : (5 / 4 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.B = (3 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hB⟩
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_two_three_C {ε : Rat} (h0 : 0 < ε) (h1 : (5 / 4 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.C = (1 / 2 : Rat) * ε := by
  have hp : 0 + 0 + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 0 ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := 0) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, hC⟩
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_two_three_sum {ε : Rat} (h0 : 0 < ε) (h1 : (5 / 4 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧ x.p = (5 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  have hd2le : (ofProbs 0 ((3 / 4 : Rat) * ε) ((1 / 2 : Rat) * ε)).d2 ≤ ε := by
    rw [hd2]; grind
  have hd3le : (ofProbs 0 ((3 / 4 : Rat) * ε) ((1 / 2 : Rat) * ε)).d3 ≤ ε := by
    rw [hd3]; grind
  have hple : (ofProbs 0 ((3 / 4 : Rat) * ε) ((1 / 2 : Rat) * ε)).p =
      (5 / 4 : Rat) * ε := by
    have hdic := (Cubic.cubic_dictionary
      (ofProbs 0 ((3 / 4 : Rat) * ε) ((1 / 2 : Rat) * ε))).1
    rw [hdic, hd1, hd2, hd3]
    grind
  exact ⟨hn, hd2le, hd3le, hple⟩

theorem sharp_all_A {ε : Rat} (h0 : 0 < ε) (h1 : (7 / 8 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.A = (1 / 2 : Rat) * ε := by
  have hp : (1 / 2 : Rat) * ε + 0 + 0 < 1 := by grind
  refine ⟨ofProbs ((1 / 2 : Rat) * ε) 0 0, ?_⟩
  rcases ofProbs_spec (A := (1 / 2 : Rat) * ε) (B := 0) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, ?_, hA⟩
  · rw [hd1]; grind
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_all_B {ε : Rat} (h0 : 0 < ε) (h1 : (7 / 8 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.B = (3 / 4 : Rat) * ε := by
  have hp : 0 + (3 / 4 : Rat) * ε + 0 < 1 := by grind
  refine ⟨ofProbs 0 ((3 / 4 : Rat) * ε) 0, ?_⟩
  rcases ofProbs_spec (A := 0) (B := (3 / 4 : Rat) * ε) (C := 0)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, ?_, hB⟩
  · rw [hd1]; grind
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_all_C {ε : Rat} (h0 : 0 < ε) (h1 : (7 / 8 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.C = (1 / 2 : Rat) * ε := by
  have hp : 0 + 0 + (1 / 2 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs 0 0 ((1 / 2 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := 0) (B := 0) (C := (1 / 2 : Rat) * ε)
      (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  refine ⟨hn, ?_, ?_, ?_, hC⟩
  · rw [hd1]; grind
  · rw [hd2]; grind
  · rw [hd3]; grind

theorem sharp_all_sum {ε : Rat} (h0 : 0 < ε) (h1 : (7 / 8 : Rat) * ε < 1) :
    ∃ x : Cubic, x.Nonneg ∧ x.d1 ≤ ε ∧ x.d2 ≤ ε ∧ x.d3 ≤ ε ∧
      x.p = (7 / 8 : Rat) * ε := by
  have hp : (3 / 8 : Rat) * ε + (3 / 8 : Rat) * ε + (1 / 8 : Rat) * ε < 1 := by grind
  refine ⟨ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε) ((1 / 8 : Rat) * ε), ?_⟩
  rcases ofProbs_spec (A := (3 / 8 : Rat) * ε) (B := (3 / 8 : Rat) * ε)
      (C := (1 / 8 : Rat) * ε) (by grind) (by grind) (by grind) hp with
    ⟨hn, hA, hB, hC, hd1, hd2, hd3, hth⟩
  have hd1le : (ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε)
      ((1 / 8 : Rat) * ε)).d1 ≤ ε := by rw [hd1]; grind
  have hd2le : (ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε)
      ((1 / 8 : Rat) * ε)).d2 ≤ ε := by rw [hd2]; grind
  have hd3le : (ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε)
      ((1 / 8 : Rat) * ε)).d3 ≤ ε := by rw [hd3]; grind
  have hple : (ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε)
      ((1 / 8 : Rat) * ε)).p = (7 / 8 : Rat) * ε := by
    have hdic := (Cubic.cubic_dictionary
      (ofProbs ((3 / 8 : Rat) * ε) ((3 / 8 : Rat) * ε) ((1 / 8 : Rat) * ε))).1
    rw [hdic, hd1, hd2, hd3]
    grind
  exact ⟨hn, hd1le, hd2le, hd3le, hple⟩

/-! ## Part 2: cubic flux-vacuum free-energy splitting (report-041 (3.2)-(3.3)) -/

theorem flux_trace_splitting {x : Cubic} (hx : x.Nonneg) {δ : Rat}
    (hθ : x.theta ≤ δ) :
    3 * x.a ≤ δ - x.z ∧ 3 * x.b ≤ δ - x.z ∧ x.c ≤ δ - x.z := by
  rcases hx with ⟨hz, ha, hb, hc⟩
  unfold Cubic.theta Cubic.phi at hθ
  refine ⟨by grind, by grind, by grind⟩

theorem flux_ratio_splitting {x : Cubic} (hx : x.Nonneg) {δ : Rat}
    (hδ : 0 ≤ δ) (hθ : x.theta ≤ δ) :
    x.a / (1 + x.z) ≤ (δ - x.z) / (3 * (1 + x.z)) ∧
    x.b / (1 + x.z) ≤ (δ - x.z) / (3 * (1 + x.z)) ∧
    x.a / (1 + x.z) ≤ δ / 3 ∧
    x.b / (1 + x.z) ≤ δ / 3 ∧
    x.c / (1 + x.z) ≤ (δ - x.z) / (1 + x.z) ∧
    x.c / (1 + x.z) ≤ δ := by
  rcases flux_trace_splitting hx hθ with ⟨h3a, h3b, hc⟩
  rcases hx with ⟨hz, ha, hb, hc0⟩
  have h1z : 0 < 1 + x.z := by grind
  have h3z : 0 < 3 * (1 + x.z) := by grind
  have htheta : x.theta ≤ δ := hθ
  have hdz : 0 ≤ δ * x.z := Rat.mul_nonneg hδ hz
  have hnum_a : 0 ≤ δ * (1 + x.z) - 3 * x.a := by
    have htmp : 0 ≤ δ - x.z - 3 * x.a := by grind
    have : δ * (1 + x.z) - 3 * x.a =
        (δ - x.z - 3 * x.a) + x.z + δ * x.z := by grind
    rw [this]; grind
  have hnum_b : 0 ≤ δ * (1 + x.z) - 3 * x.b := by
    have htmp : 0 ≤ δ - x.z - 3 * x.b := by grind
    have : δ * (1 + x.z) - 3 * x.b =
        (δ - x.z - 3 * x.b) + x.z + δ * x.z := by grind
    rw [this]; grind
  have hnum_c : 0 ≤ δ * (1 + x.z) - x.c := by
    have htmp : 0 ≤ δ - x.z - x.c := by grind
    have : δ * (1 + x.z) - x.c =
        (δ - x.z - x.c) + x.z + δ * x.z := by grind
    rw [this]; grind
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Rat.le_iff_sub_nonneg]
    have hid : (δ - x.z) / (3 * (1 + x.z)) - x.a / (1 + x.z) =
        (δ - x.z - 3 * x.a) / (3 * (1 + x.z)) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg (by grind) h3z
  · rw [Rat.le_iff_sub_nonneg]
    have hid : (δ - x.z) / (3 * (1 + x.z)) - x.b / (1 + x.z) =
        (δ - x.z - 3 * x.b) / (3 * (1 + x.z)) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg (by grind) h3z
  · rw [Rat.le_iff_sub_nonneg]
    have hid : δ / 3 - x.a / (1 + x.z) =
        (δ * (1 + x.z) - 3 * x.a) / (3 * (1 + x.z)) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg hnum_a h3z
  · rw [Rat.le_iff_sub_nonneg]
    have hid : δ / 3 - x.b / (1 + x.z) =
        (δ * (1 + x.z) - 3 * x.b) / (3 * (1 + x.z)) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg hnum_b h3z
  · rw [Rat.le_iff_sub_nonneg]
    have hid : (δ - x.z) / (1 + x.z) - x.c / (1 + x.z) =
        (δ - x.z - x.c) / (1 + x.z) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg (by grind) h1z
  · rw [Rat.le_iff_sub_nonneg]
    have hid : δ - x.c / (1 + x.z) = (δ * (1 + x.z) - x.c) / (1 + x.z) := by
      simp only [Rat.div_def]; grind
    rw [hid]
    exact YM.W36A.rat_div_nonneg hnum_c h1z

/-! ## Part 3: `K = Z_2^3` flux-vacuum dominance identity (report-042 (0.1)) -/

theorem chi_k0 (e : K8) : chi e .k0 = 1 := by
  cases e <;> rfl

theorem prob_neutral_sub_prob (Z : K8 → Rat) (hT : total Z ≠ 0) (e : K8) :
    prob Z .k0 - prob Z e =
      (1 / 8 : Rat) * s8 (fun k => (1 - chi e k) * twist Z k) := by
  have hTinv : total Z * (total Z)⁻¹ = 1 := Rat.mul_inv_cancel _ hT
  have hnum : Z .k0 - Z e =
      (1 / 8 : Rat) * s8 (fun k => (1 - chi e k) * moment Z k) := by
    cases e <;> simp [s8, moment, chi] <;> grind
  unfold prob twist
  have hfac : s8 (fun k => (1 - chi e k) * (moment Z k * (total Z)⁻¹)) =
      s8 (fun k => (1 - chi e k) * moment Z k) * (total Z)⁻¹ := by
    unfold s8; grind
  simp only [Rat.div_def]
  rw [hfac]
  have hL : Z .k0 * (total Z)⁻¹ - Z e * (total Z)⁻¹ =
      (Z .k0 - Z e) * (total Z)⁻¹ := by grind
  rw [hL, hnum]
  grind

/-! ## Part 4: partial-twist covering theorem and exact orbit certificates -/

/-- Indicator `1_{k.e=1}` written via the character table. -/
def cover : K8 → K8 → Rat
  | .k0, _ => 0 | _, .k0 => 0
  | .k1, .k1 => 1 | .k1, .k2 => 0 | .k1, .k3 => 1 | .k1, .k4 => 0 | .k1, .k5 => 1 | .k1, .k6 => 0 | .k1, .k7 => 1
  | .k2, .k1 => 0 | .k2, .k2 => 1 | .k2, .k3 => 1 | .k2, .k4 => 0 | .k2, .k5 => 0 | .k2, .k6 => 1 | .k2, .k7 => 1
  | .k3, .k1 => 1 | .k3, .k2 => 1 | .k3, .k3 => 0 | .k3, .k4 => 0 | .k3, .k5 => 1 | .k3, .k6 => 1 | .k3, .k7 => 0
  | .k4, .k1 => 0 | .k4, .k2 => 0 | .k4, .k3 => 0 | .k4, .k4 => 1 | .k4, .k5 => 1 | .k4, .k6 => 1 | .k4, .k7 => 1
  | .k5, .k1 => 1 | .k5, .k2 => 0 | .k5, .k3 => 1 | .k5, .k4 => 1 | .k5, .k5 => 0 | .k5, .k6 => 1 | .k5, .k7 => 0
  | .k6, .k1 => 0 | .k6, .k2 => 1 | .k6, .k3 => 1 | .k6, .k4 => 1 | .k6, .k5 => 1 | .k6, .k6 => 0 | .k6, .k7 => 0
  | .k7, .k1 => 1 | .k7, .k2 => 1 | .k7, .k3 => 0 | .k7, .k4 => 1 | .k7, .k5 => 0 | .k7, .k6 => 0 | .k7, .k7 => 1

theorem cover_nonneg (e k : K8) : 0 ≤ cover e k := by
  cases e <;> cases k <;> rfl

theorem one_sub_chi_eq_two_cover (e k : K8) : 1 - chi e k = 2 * cover e k := by
  cases e <;> cases k <;> (unfold chi cover; grind)

theorem one_sub_chi_nonneg (e k : K8) : 0 ≤ 1 - chi e k := by
  rw [one_sub_chi_eq_two_cover]
  exact Rat.mul_nonneg (by grind) (cover_nonneg e k)

theorem prob_dominance_of_twist_nonneg (Z : K8 → Rat) (hT : total Z ≠ 0) (e : K8)
    (hr : ∀ k, k ≠ .k0 → 0 ≤ twist Z k) :
    prob Z e ≤ prob Z .k0 := by
  have hid := prob_neutral_sub_prob Z hT e
  have hsum : 0 ≤ s8 (fun k => (1 - chi e k) * twist Z k) := by
    unfold s8
    have h0 : (1 - chi e .k0) * twist Z .k0 = 0 := by rw [chi_k0]; grind
    have h1 : 0 ≤ (1 - chi e .k1) * twist Z .k1 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k1) (hr .k1 (by decide))
    have h2 : 0 ≤ (1 - chi e .k2) * twist Z .k2 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k2) (hr .k2 (by decide))
    have h3 : 0 ≤ (1 - chi e .k3) * twist Z .k3 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k3) (hr .k3 (by decide))
    have h4 : 0 ≤ (1 - chi e .k4) * twist Z .k4 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k4) (hr .k4 (by decide))
    have h5 : 0 ≤ (1 - chi e .k5) * twist Z .k5 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k5) (hr .k5 (by decide))
    have h6 : 0 ≤ (1 - chi e .k6) * twist Z .k6 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k6) (hr .k6 (by decide))
    have h7 : 0 ≤ (1 - chi e .k7) * twist Z .k7 :=
      Rat.mul_nonneg (one_sub_chi_nonneg e .k7) (hr .k7 (by decide))
    grind
  have hhalf : 0 ≤ (1 / 8 : Rat) * s8 (fun k => (1 - chi e k) * twist Z k) :=
    Rat.mul_nonneg (by grind) hsum
  rw [Rat.le_iff_sub_nonneg, hid]
  exact hhalf

theorem axis_chi_neg (e : K8) (he : e ≠ .k0) :
    chi e .k1 = -1 ∨ chi e .k2 = -1 ∨ chi e .k4 = -1 := by
  cases e <;> simp_all [chi]

theorem prob_dominance_strict (Z : K8 → Rat) (hT : total Z ≠ 0) (e : K8)
    (he : e ≠ .k0) (hpos : ∀ k, k ≠ .k0 → 0 < twist Z k) :
    prob Z e < prob Z .k0 := by
  have hid := prob_neutral_sub_prob Z hT e
  have hsumpos : 0 < s8 (fun k => (1 - chi e k) * twist Z k) := by
    rcases axis_chi_neg e he with h1 | h1 | h1
    · -- e sees the axial twist k1
      have hk1 : 0 < twist Z .k1 := hpos .k1 (by decide)
      have hb : s8 (fun k => (1 - chi e k) * twist Z k) =
          (1 - chi e .k0) * twist Z .k0 + (1 - chi e .k1) * twist Z .k1 +
          (1 - chi e .k2) * twist Z .k2 + (1 - chi e .k3) * twist Z .k3 +
          (1 - chi e .k4) * twist Z .k4 + (1 - chi e .k5) * twist Z .k5 +
          (1 - chi e .k6) * twist Z .k6 + (1 - chi e .k7) * twist Z .k7 := rfl
      rw [hb, h1]
      have h0 : (1 - chi e .k0) * twist Z .k0 = 0 := by rw [chi_k0]; grind
      have h2 : 0 ≤ (1 - chi e .k2) * twist Z .k2 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k2) (Rat.le_of_lt (hpos .k2 (by decide)))
      have h3 : 0 ≤ (1 - chi e .k3) * twist Z .k3 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k3) (Rat.le_of_lt (hpos .k3 (by decide)))
      have h4 : 0 ≤ (1 - chi e .k4) * twist Z .k4 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k4) (Rat.le_of_lt (hpos .k4 (by decide)))
      have h5 : 0 ≤ (1 - chi e .k5) * twist Z .k5 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k5) (Rat.le_of_lt (hpos .k5 (by decide)))
      have h6 : 0 ≤ (1 - chi e .k6) * twist Z .k6 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k6) (Rat.le_of_lt (hpos .k6 (by decide)))
      have h7 : 0 ≤ (1 - chi e .k7) * twist Z .k7 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k7) (Rat.le_of_lt (hpos .k7 (by decide)))
      grind
    · have hk2 : 0 < twist Z .k2 := hpos .k2 (by decide)
      have hb : s8 (fun k => (1 - chi e k) * twist Z k) =
          (1 - chi e .k0) * twist Z .k0 + (1 - chi e .k1) * twist Z .k1 +
          (1 - chi e .k2) * twist Z .k2 + (1 - chi e .k3) * twist Z .k3 +
          (1 - chi e .k4) * twist Z .k4 + (1 - chi e .k5) * twist Z .k5 +
          (1 - chi e .k6) * twist Z .k6 + (1 - chi e .k7) * twist Z .k7 := rfl
      rw [hb, h1]
      have h0 : (1 - chi e .k0) * twist Z .k0 = 0 := by rw [chi_k0]; grind
      have h1n : 0 ≤ (1 - chi e .k1) * twist Z .k1 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k1) (Rat.le_of_lt (hpos .k1 (by decide)))
      have h3 : 0 ≤ (1 - chi e .k3) * twist Z .k3 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k3) (Rat.le_of_lt (hpos .k3 (by decide)))
      have h4 : 0 ≤ (1 - chi e .k4) * twist Z .k4 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k4) (Rat.le_of_lt (hpos .k4 (by decide)))
      have h5 : 0 ≤ (1 - chi e .k5) * twist Z .k5 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k5) (Rat.le_of_lt (hpos .k5 (by decide)))
      have h6 : 0 ≤ (1 - chi e .k6) * twist Z .k6 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k6) (Rat.le_of_lt (hpos .k6 (by decide)))
      have h7 : 0 ≤ (1 - chi e .k7) * twist Z .k7 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k7) (Rat.le_of_lt (hpos .k7 (by decide)))
      grind
    · have hk4 : 0 < twist Z .k4 := hpos .k4 (by decide)
      have hb : s8 (fun k => (1 - chi e k) * twist Z k) =
          (1 - chi e .k0) * twist Z .k0 + (1 - chi e .k1) * twist Z .k1 +
          (1 - chi e .k2) * twist Z .k2 + (1 - chi e .k3) * twist Z .k3 +
          (1 - chi e .k4) * twist Z .k4 + (1 - chi e .k5) * twist Z .k5 +
          (1 - chi e .k6) * twist Z .k6 + (1 - chi e .k7) * twist Z .k7 := rfl
      rw [hb, h1]
      have h0 : (1 - chi e .k0) * twist Z .k0 = 0 := by rw [chi_k0]; grind
      have h1n : 0 ≤ (1 - chi e .k1) * twist Z .k1 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k1) (Rat.le_of_lt (hpos .k1 (by decide)))
      have h2 : 0 ≤ (1 - chi e .k2) * twist Z .k2 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k2) (Rat.le_of_lt (hpos .k2 (by decide)))
      have h3 : 0 ≤ (1 - chi e .k3) * twist Z .k3 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k3) (Rat.le_of_lt (hpos .k3 (by decide)))
      have h5 : 0 ≤ (1 - chi e .k5) * twist Z .k5 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k5) (Rat.le_of_lt (hpos .k5 (by decide)))
      have h6 : 0 ≤ (1 - chi e .k6) * twist Z .k6 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k6) (Rat.le_of_lt (hpos .k6 (by decide)))
      have h7 : 0 ≤ (1 - chi e .k7) * twist Z .k7 :=
        Rat.mul_nonneg (one_sub_chi_nonneg e .k7) (Rat.le_of_lt (hpos .k7 (by decide)))
      grind
  have hposdiff : 0 < (1 / 8 : Rat) * s8 (fun k => (1 - chi e k) * twist Z k) :=
    Rat.mul_pos (by grind) hsumpos
  rw [Rat.lt_iff_sub_pos, hid]
  exact hposdiff

/-! ## Part 4b: deficit numerator and master covering bound -/

/-- Unnormalised twist deficit numerator `Σ_e (1 - chi(e,k)) Z_e`. -/
def deficitNum (Z : K8 → Rat) (k : K8) : Rat :=
  s8 (fun e => (1 - chi e k) * Z e)

theorem deficitNum_eq_two_cover (Z : K8 → Rat) (k : K8) :
    deficitNum Z k = 2 * s8 (fun e => cover e k * Z e) := by
  unfold deficitNum
  have h : s8 (fun e => (1 - chi e k) * Z e) =
      s8 (fun e => 2 * (cover e k * Z e)) := by
    unfold s8
    have c1 := one_sub_chi_eq_two_cover .k1 k
    have c2 := one_sub_chi_eq_two_cover .k2 k
    have c3 := one_sub_chi_eq_two_cover .k3 k
    have c4 := one_sub_chi_eq_two_cover .k4 k
    have c5 := one_sub_chi_eq_two_cover .k5 k
    have c6 := one_sub_chi_eq_two_cover .k6 k
    have c7 := one_sub_chi_eq_two_cover .k7 k
    have c0 := one_sub_chi_eq_two_cover .k0 k
    grind
  rw [h]
  unfold s8
  grind

theorem deficitNum_zero (Z : K8 → Rat) : deficitNum Z .k0 = 0 := by
  unfold deficitNum s8
  simp [chi_k0]
  grind

/-- **Partial-twist covering theorem** (weak-duality half of report-042 Thm. 1.1):
if `y_k >= 0` covers every nonzero flux sector, `Σ_k y_k [k.e=1] >= 1`,
and every twist deficit is at most `d`, then the flux trace is at most
`(d/2)(Σ y_k) Z_tot`. -/
theorem rat_div_two_le {a b : Rat} (h : a ≤ b) : a / 2 ≤ b / 2 := by
  have hm := Rat.mul_le_mul_of_nonneg_left h (by grind : (0 : Rat) ≤ 1 / 2)
  have hhalf : (1 / 2 : Rat) = 2⁻¹ := by simp only [Rat.div_def]; grind
  rw [hhalf] at hm
  rw [Rat.mul_comm (2⁻¹) a, Rat.mul_comm (2⁻¹) b] at hm
  simpa only [Rat.div_def] using hm

theorem partial_twist_master (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (y : K8 → Rat) (hy : ∀ k, 0 ≤ y k) (hy0 : y .k0 = 0)
    (hcov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y k * cover e k))
    {d : Rat} (hd : ∀ k, y k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * (s8 y) * total Z := by
  have hcov' : ∀ e, e ≠ .k0 →
      1 ≤ y .k1 * cover e .k1 + y .k2 * cover e .k2 +
          y .k3 * cover e .k3 + y .k4 * cover e .k4 +
          y .k5 * cover e .k5 + y .k6 * cover e .k6 +
          y .k7 * cover e .k7 := by
    intro e he
    have h := hcov e he
    simp only [s8] at h
    simp only [hy0, Rat.zero_mul, Rat.zero_add] at h
    exact h
  have hcover0 : ∀ k, cover .k0 k = 0 := by
    intro k; cases k <;> rfl
  have hstep : flux Z ≤
      s8 (fun e => Z e * (y .k1 * cover e .k1 + y .k2 * cover e .k2 +
          y .k3 * cover e .k3 + y .k4 * cover e .k4 +
          y .k5 * cover e .k5 + y .k6 * cover e .k6 +
          y .k7 * cover e .k7)) := by
    have i1 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k1 (by decide)) (hZ .k1)
    have i2 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k2 (by decide)) (hZ .k2)
    have i3 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k3 (by decide)) (hZ .k3)
    have i4 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k4 (by decide)) (hZ .k4)
    have i5 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k5 (by decide)) (hZ .k5)
    have i6 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k6 (by decide)) (hZ .k6)
    have i7 := Rat.mul_le_mul_of_nonneg_left
      (hcov' .k7 (by decide)) (hZ .k7)
    have hk0 : Z .k0 * (y .k1 * cover .k0 .k1 + y .k2 * cover .k0 .k2 +
          y .k3 * cover .k0 .k3 + y .k4 * cover .k0 .k4 +
          y .k5 * cover .k0 .k5 + y .k6 * cover .k0 .k6 +
          y .k7 * cover .k0 .k7) = 0 := by
      rw [hcover0 .k1, hcover0 .k2, hcover0 .k3, hcover0 .k4,
        hcover0 .k5, hcover0 .k6, hcover0 .k7]
      grind
    unfold flux s7 s8
    grind
  have hrearr : s8 (fun e => Z e * (y .k1 * cover e .k1 + y .k2 * cover e .k2 +
          y .k3 * cover e .k3 + y .k4 * cover e .k4 +
          y .k5 * cover e .k5 + y .k6 * cover e .k6 +
          y .k7 * cover e .k7)) =
      y .k1 * (s8 (fun e => cover e .k1 * Z e)) +
      y .k2 * (s8 (fun e => cover e .k2 * Z e)) +
      y .k3 * (s8 (fun e => cover e .k3 * Z e)) +
      y .k4 * (s8 (fun e => cover e .k4 * Z e)) +
      y .k5 * (s8 (fun e => cover e .k5 * Z e)) +
      y .k6 * (s8 (fun e => cover e .k6 * Z e)) +
      y .k7 * (s8 (fun e => cover e .k7 * Z e)) := by
    unfold s8
    grind
  have hdef : ∀ k, s8 (fun e => cover e k * Z e) = deficitNum Z k / 2 := by
    intro k
    have h := deficitNum_eq_two_cover Z k
    rw [h, Rat.div_def]
    have h2inv : (2 : Rat) * 2⁻¹ = 1 := Rat.mul_inv_cancel 2 (by grind)
    grind
  have hbound7 : y .k1 * (s8 (fun e => cover e .k1 * Z e)) +
      y .k2 * (s8 (fun e => cover e .k2 * Z e)) +
      y .k3 * (s8 (fun e => cover e .k3 * Z e)) +
      y .k4 * (s8 (fun e => cover e .k4 * Z e)) +
      y .k5 * (s8 (fun e => cover e .k5 * Z e)) +
      y .k6 * (s8 (fun e => cover e .k6 * Z e)) +
      y .k7 * (s8 (fun e => cover e .k7 * Z e)) ≤
      (d / 2) * (s8 y) * total Z := by
    rw [hdef .k1, hdef .k2, hdef .k3, hdef .k4, hdef .k5, hdef .k6, hdef .k7]
    have b1 : y .k1 * (deficitNum Z .k1 / 2) ≤ y .k1 * (d * total Z / 2) := by
      by_cases hk : y .k1 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k1 hk)) (hy .k1)
    have b2 : y .k2 * (deficitNum Z .k2 / 2) ≤ y .k2 * (d * total Z / 2) := by
      by_cases hk : y .k2 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k2 hk)) (hy .k2)
    have b3 : y .k3 * (deficitNum Z .k3 / 2) ≤ y .k3 * (d * total Z / 2) := by
      by_cases hk : y .k3 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k3 hk)) (hy .k3)
    have b4 : y .k4 * (deficitNum Z .k4 / 2) ≤ y .k4 * (d * total Z / 2) := by
      by_cases hk : y .k4 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k4 hk)) (hy .k4)
    have b5 : y .k5 * (deficitNum Z .k5 / 2) ≤ y .k5 * (d * total Z / 2) := by
      by_cases hk : y .k5 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k5 hk)) (hy .k5)
    have b6 : y .k6 * (deficitNum Z .k6 / 2) ≤ y .k6 * (d * total Z / 2) := by
      by_cases hk : y .k6 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k6 hk)) (hy .k6)
    have b7 : y .k7 * (deficitNum Z .k7 / 2) ≤ y .k7 * (d * total Z / 2) := by
      by_cases hk : y .k7 = 0
      · simp [hk]
      · exact Rat.mul_le_mul_of_nonneg_left (rat_div_two_le (hd .k7 hk)) (hy .k7)
    unfold s8 at *
    rw [hy0]
    grind
  exact Rat.le_trans hstep (by rw [hrearr]; exact hbound7)

/-- Threshold corner: if `z <= A0 <= delta`, `total > 0`, and the flux
probability is at most `(delta - A0)/(1 + delta)`, then `total <= 1 + delta`. -/
theorem box_le_of_flux_bound (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) (hT : 0 < total Z)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0)
    (hflux : flux Z ≤ ((δ - A0) / (1 + δ)) * total Z) :
    total Z ≤ 1 + δ := by
  have h1δ : 0 < 1 + δ := by grind
  have h1A : 0 < 1 + A0 := by grind
  have htot : total Z = Z .k0 + flux Z := by unfold total flux s8 s7; grind
  have hm1 : flux Z * (1 + δ) ≤ (δ - A0) * total Z := by
    have h := Rat.mul_le_mul_of_nonneg_right hflux (by grind : (0 : Rat) ≤ 1 + δ)
    have hid : ((δ - A0) / (1 + δ)) * total Z * (1 + δ) = (δ - A0) * total Z := by
      simp only [Rat.div_def]; grind
    rwa [hid] at h
  have hz0m : Z .k0 * (1 + δ) ≤ (1 + A0) * (1 + δ) :=
    Rat.mul_le_mul_of_nonneg_right hZ0 (by grind : (0 : Rat) ≤ 1 + δ)
  have hsum : total Z * (1 + δ) ≤ (1 + A0) * (1 + δ) + (δ - A0) * total Z := by
    have hA := (Rat.add_le_add_right (a := Z .k0 * (1 + δ))
      (b := (1 + A0) * (1 + δ)) (c := flux Z * (1 + δ))).mpr hz0m
    have hB := (Rat.add_le_add_left (a := flux Z * (1 + δ))
      (b := (δ - A0) * total Z) (c := (1 + A0) * (1 + δ))).mpr hm1
    calc total Z * (1 + δ)
        = (Z .k0 + flux Z) * (1 + δ) := by rw [htot]
      _ = Z .k0 * (1 + δ) + flux Z * (1 + δ) := by grind
      _ ≤ (1 + A0) * (1 + δ) + flux Z * (1 + δ) := hA
      _ ≤ (1 + A0) * (1 + δ) + (δ - A0) * total Z := hB
  have hcancel : total Z * (1 + A0) ≤ (1 + A0) * (1 + δ) := by
    have hid : (1 + A0) * (1 + δ) + (δ - A0) * total Z - total Z * (1 + δ) =
        (1 + A0) * (1 + δ) - total Z * (1 + A0) := by grind
    grind
  have hcancel' : (1 + A0) * total Z ≤ (1 + A0) * (1 + δ) := by
    rw [Rat.mul_comm (1 + A0) (total Z)]
    exact hcancel
  exact Rat.le_of_mul_le_mul_left hcancel' h1A

/-- Exact deficit/twist relation: `1 - r_k = (Σ_e (1 - χ(e,k)) Z_e)/Z_tot`. -/
theorem one_sub_twist_eq_deficit (Z : K8 → Rat) (hT : total Z ≠ 0) (k : K8) :
    1 - twist Z k = deficitNum Z k / total Z := by
  have hnum : total Z - moment Z k = deficitNum Z k := by
    unfold total moment deficitNum s8
    grind
  have hTinv : total Z * (total Z)⁻¹ = 1 := Rat.mul_inv_cancel _ hT
  unfold twist
  simp only [Rat.div_def]
  have h2 : (1 : Rat) - moment Z k * (total Z)⁻¹ =
      (total Z - moment Z k) * (total Z)⁻¹ := by grind
  rw [h2, hnum]

/-- Corollary: partial-twist budget with covering weight sum `τ` gives the
principal-box threshold `total <= 1+δ`. -/
theorem partial_twist_threshold (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (y : K8 → Rat) (hy : ∀ k, 0 ≤ y k) (hy0 : y .k0 = 0)
    (hcov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y k * cover e k))
    {A0 δ τ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hτ : s8 y = τ) (hτpos : 0 < τ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * τ) ≤ twist Z k) :
    total Z ≤ 1 + δ := by
  let c : Rat := (δ - A0) / ((1 + δ) * τ)
  let d : Rat := 2 * c
  have hd : ∀ k, y k ≠ 0 → deficitNum Z k ≤ d * total Z := by
    intro k hk
    have h1 := one_sub_twist_eq_deficit Z (Rat.ne_of_gt hT) k
    have htwk := htw k hk
    have hcle : 1 - twist Z k ≤ 2 * c := by
      have : 2 * c = 2 * (δ - A0) / ((1 + δ) * τ) := by
        dsimp [c]; simp only [Rat.div_def]; grind
      grind
    rw [h1] at hcle
    have h2 := (YM.W36A.rat_div_le_iff (a := deficitNum Z k) (b := total Z)
      (c := 2 * c) hT).mp hcle
    have hceq : 2 * c * total Z = d * total Z := by dsimp [d]
    rwa [hceq] at h2
  have hm := partial_twist_master Z hZ y hy hy0 hcov hd hT
  have hcoef : (d / 2) * (s8 y) = (δ - A0) / (1 + δ) := by
    rw [hτ]
    dsimp [d, c]
    have hτne : τ ≠ 0 := Rat.ne_of_gt hτpos
    have h1δne : 1 + δ ≠ 0 := by grind
    rw [Rat.div_def, Rat.div_def, Rat.div_def]
    rw [Rat.inv_mul_rev (1 + δ) τ]
    have h1 : (2 : Rat) * 2⁻¹ = 1 := Rat.mul_inv_cancel 2 (by grind)
    have h2 : τ * τ⁻¹ = 1 := Rat.mul_inv_cancel τ hτne
    have h3 : (1 + δ) * (1 + δ)⁻¹ = 1 := Rat.mul_inv_cancel (1 + δ) h1δne
    grind
  rw [hcoef] at hm
  exact box_le_of_flux_bound Z hZ hT hA0 hAδ hZ0 hm

/-! ### Construction of sharpness data from a primal certificate -/

/-- Probability vector with neutral weight `1 - lam τ` and nonzero-flux weights
`lam p_e`. -/
def probVec (p : K8 → Rat) (τ lam : Rat) : K8 → Rat
  | .k0 => 1 - lam * τ
  | .k1 => lam * p .k1
  | .k2 => lam * p .k2
  | .k3 => lam * p .k3
  | .k4 => lam * p .k4
  | .k5 => lam * p .k5
  | .k6 => lam * p .k6
  | .k7 => lam * p .k7

/-- Unnormalised trace vector at total scale `1 + δ`. -/
def Zof (δ : Rat) (p : K8 → Rat) (τ lam : Rat) : K8 → Rat :=
  fun e => (1 + δ) * probVec p τ lam e

theorem probVec_sum (p : K8 → Rat) {τ lam : Rat} (hp0 : p .k0 = 0) (hτ : s8 p = τ) :
    s8 (probVec p τ lam) = 1 := by
  unfold probVec s8 at *
  grind

theorem probVec_nonneg (p : K8 → Rat) {τ lam : Rat} (hp : ∀ e, 0 ≤ p e)
    (hlam : 0 ≤ lam) (hlamτ : lam * τ ≤ 1) :
    ∀ e, 0 ≤ probVec p τ lam e := by
  intro e
  cases e with
  | k0 => simp [probVec]; grind
  | k1 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k1)
  | k2 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k2)
  | k3 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k3)
  | k4 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k4)
  | k5 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k5)
  | k6 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k6)
  | k7 => simp [probVec]; exact Rat.mul_nonneg hlam (hp .k7)

theorem Zof_nonneg (δ : Rat) (p : K8 → Rat) {τ lam : Rat} (hδ : 0 ≤ 1 + δ)
    (hp : ∀ e, 0 ≤ p e) (hlam : 0 ≤ lam) (hlamτ : lam * τ ≤ 1) :
    ∀ e, 0 ≤ Zof δ p τ lam e := by
  intro e
  unfold Zof
  exact Rat.mul_nonneg hδ (probVec_nonneg p hp hlam hlamτ e)

theorem Zof_total (δ : Rat) (p : K8 → Rat) {τ lam : Rat} (hp0 : p .k0 = 0) (hτ : s8 p = τ) :
    total (Zof δ p τ lam) = 1 + δ := by
  have hs := probVec_sum p (lam := lam) hp0 hτ
  unfold total Zof
  have hdist : s8 (fun e => (1 + δ) * probVec p τ lam e) =
      (1 + δ) * s8 (probVec p τ lam) := by unfold s8; grind
  rw [hdist, hs]
  grind

theorem chi_k0_left (k : K8) : chi .k0 k = 1 := by
  cases k <;> rfl

theorem chi_moment_eq_tau_sub (p : K8 → Rat) {τ : Rat} (hp0 : p .k0 = 0)
    (hτ : s8 p = τ) (k : K8) :
    s8 (fun e => chi e k * p e) = τ - 2 * s8 (fun e => p e * cover e k) := by
  have h1 : s8 (fun e => (1 - chi e k) * p e) =
      2 * s8 (fun e => p e * cover e k) := by
    unfold s8
    have c0 := one_sub_chi_eq_two_cover .k0 k
    have c1 := one_sub_chi_eq_two_cover .k1 k
    have c2 := one_sub_chi_eq_two_cover .k2 k
    have c3 := one_sub_chi_eq_two_cover .k3 k
    have c4 := one_sub_chi_eq_two_cover .k4 k
    have c5 := one_sub_chi_eq_two_cover .k5 k
    have c6 := one_sub_chi_eq_two_cover .k6 k
    have c7 := one_sub_chi_eq_two_cover .k7 k
    grind
  have h2 : s8 (fun e => (1 - chi e k) * p e) =
      s8 p - s8 (fun e => chi e k * p e) := by
    unfold s8; grind
  grind

theorem probVec_chi_sum (p : K8 → Rat) {τ lam : Rat} (hp0 : p .k0 = 0)
    (hτ : s8 p = τ) (k : K8) :
    s8 (fun e => chi e k * probVec p τ lam e) =
      1 - 2 * lam * s8 (fun e => p e * cover e k) := by
  have hmom := chi_moment_eq_tau_sub p hp0 hτ k
  have hsum7 : s8 (fun e => chi e k * probVec p τ lam e) =
      (1 - lam * τ) + lam * s8 (fun e => chi e k * p e) := by
    unfold s8
    simp only [probVec, chi_k0_left, hp0, Rat.mul_zero, Rat.one_mul]
    grind
  rw [hsum7, hmom]
  grind

theorem Zof_twist (δ : Rat) (p : K8 → Rat) {τ lam : Rat} (hp0 : p .k0 = 0)
    (hτ : s8 p = τ) (k : K8) (h1δ : 1 + δ ≠ 0) :
    twist (Zof δ p τ lam) k = 1 - 2 * lam * s8 (fun e => p e * cover e k) := by
  have htot := Zof_total δ p (lam := lam) hp0 hτ
  have hpc := probVec_chi_sum p (lam := lam) hp0 hτ k
  have hT : total (Zof δ p τ lam) ≠ 0 := by rw [htot]; exact h1δ
  have hnum : moment (Zof δ p τ lam) k =
      (1 + δ) * s8 (fun e => chi e k * probVec p τ lam e) := by
    unfold moment Zof s8; grind
  unfold twist
  rw [hnum, htot, hpc]
  simp only [Rat.div_def]
  have hinv := Rat.mul_inv_cancel (1 + δ) h1δ
  grind

theorem div_eq_mul_inv_cancel {a b : Rat} (hb : b ≠ 0) :
    (a / b) * b = a := Rat.div_mul_cancel hb

/-- Generic sharpness: a primal certificate with tight active constraints and
total `τ` gives trace data at `X = c` (`total = 1 + delta`) attaining the
threshold `r_S(A0)` on every active twist, with neutral trace `1 + A0`. -/
theorem sharp_from_primal {δ A0 τ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hτpos : 0 < τ) (y p : K8 → Rat) (hp : ∀ e, 0 ≤ p e) (hp0 : p .k0 = 0)
    (hsum : s8 p = τ)
    (htight : ∀ k, y k ≠ 0 → s8 (fun e => p e * cover e k) = 1) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧ Z .k0 = 1 + A0 ∧
      ∀ k, y k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * τ) := by
  let lam : Rat := (δ - A0) / ((1 + δ) * τ)
  let Z : K8 → Rat := Zof δ p τ lam
  have h1δpos : 0 < 1 + δ := by grind
  have h1δ : 1 + δ ≠ 0 := Rat.ne_of_gt h1δpos
  have hτne : τ ≠ 0 := Rat.ne_of_gt hτpos
  have hτden : 0 < (1 + δ) * τ := Rat.mul_pos h1δpos hτpos
  have hlam0 : 0 ≤ lam := YM.W36A.rat_div_nonneg (by grind) hτden
  have hlamτeq : lam * τ = (δ - A0) / (1 + δ) := by
    dsimp [lam]
    rw [Rat.div_def, Rat.div_def, Rat.inv_mul_rev (1 + δ) τ]
    have h2 : τ * τ⁻¹ = 1 := Rat.mul_inv_cancel τ hτne
    grind
  have hlamτ : lam * τ ≤ 1 := by
    rw [hlamτeq]
    rw [YM.W36A.rat_div_le_iff h1δpos]
    grind
  have hZ0 : Z .k0 = 1 + A0 := by
    dsimp [Z, Zof, probVec]
    rw [hlamτeq]
    have hdiv := Rat.div_mul_cancel (a := δ - A0) h1δ
    grind
  refine ⟨Z, Zof_nonneg δ p (by grind) hp hlam0 hlamτ,
    Zof_total δ p (lam := lam) hp0 hsum, hZ0, ?_⟩
  intro k hk
  have htw := Zof_twist δ p (lam := lam) hp0 hsum k h1δ
  have hZtot := Zof_total δ p (lam := lam) hp0 hsum
  have hT : total Z ≠ 0 := by dsimp [Z]; rw [hZtot]; exact h1δ
  rw [htw, htight k hk]
  dsimp [lam]
  have h2 : (2 : Rat) * ((δ - A0) / ((1 + δ) * τ)) =
      2 * (δ - A0) / ((1 + δ) * τ) := by simp only [Rat.div_def]; grind
  rw [Rat.mul_one, h2]

def y_orb3 : K8 → Rat
  | .k0 => 0
  | .k1 => 1
  | .k2 => 1
  | .k3 => 0
  | .k4 => 1
  | .k5 => 0
  | .k6 => 0
  | .k7 => 0
def p_orb3 : K8 → Rat
  | .k0 => 0
  | .k1 => 1
  | .k2 => 1
  | .k3 => 0
  | .k4 => 1
  | .k5 => 0
  | .k6 => 0
  | .k7 => 0
theorem y_orb3_nonneg : ∀ k, 0 ≤ y_orb3 k := by
  intro k; cases k <;> simp [y_orb3] <;> grind
theorem y_orb3_zero : y_orb3 .k0 = 0 := rfl
theorem y_orb3_sum : s8 y_orb3 = 3 := by
  unfold s8 y_orb3; grind
theorem y_orb3_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb3 k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb3, cover] <;> grind
theorem p_orb3_nonneg : ∀ e, 0 ≤ p_orb3 e := by
  intro e; cases e <;> simp [p_orb3] <;> grind
theorem p_orb3_zero : p_orb3 .k0 = 0 := rfl
theorem p_orb3_sum : s8 p_orb3 = 3 := by
  unfold s8 p_orb3; grind
theorem p_orb3_tight : ∀ k, y_orb3 k ≠ 0 → s8 (fun e => p_orb3 e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb3, p_orb3, cover] <;> grind
theorem budget_orb3 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb3 k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * 3 * total Z := by
  have h := partial_twist_master Z hZ y_orb3 y_orb3_nonneg y_orb3_zero y_orb3_cov hd hT
  rw [y_orb3_sum] at h
  exact h
theorem threshold_orb3 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb3 k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * 3) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb3 y_orb3_nonneg y_orb3_zero y_orb3_cov
    hA0 hAδ y_orb3_sum (by grind) hZ0 hT htw
theorem sharp_orb3 {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb3 k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * 3) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 3)
    y_orb3 p_orb3 p_orb3_nonneg p_orb3_zero p_orb3_sum p_orb3_tight

def y_orb4a : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 2
  | .k2 => 1 / 2
  | .k3 => 0
  | .k4 => 1 / 2
  | .k5 => 0
  | .k6 => 0
  | .k7 => 1 / 2
def p_orb4a : K8 → Rat
  | .k0 => 0
  | .k1 => 1
  | .k2 => 0
  | .k3 => 0
  | .k4 => 0
  | .k5 => 0
  | .k6 => 1
  | .k7 => 0
theorem y_orb4a_nonneg : ∀ k, 0 ≤ y_orb4a k := by
  intro k; cases k <;> simp [y_orb4a] <;> grind
theorem y_orb4a_zero : y_orb4a .k0 = 0 := rfl
theorem y_orb4a_sum : s8 y_orb4a = 2 := by
  unfold s8 y_orb4a; grind
theorem y_orb4a_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb4a k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb4a, cover] <;> grind
theorem p_orb4a_nonneg : ∀ e, 0 ≤ p_orb4a e := by
  intro e; cases e <;> simp [p_orb4a] <;> grind
theorem p_orb4a_zero : p_orb4a .k0 = 0 := rfl
theorem p_orb4a_sum : s8 p_orb4a = 2 := by
  unfold s8 p_orb4a; grind
theorem p_orb4a_tight : ∀ k, y_orb4a k ≠ 0 → s8 (fun e => p_orb4a e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb4a, p_orb4a, cover] <;> grind
theorem budget_orb4a (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb4a k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * 2 * total Z := by
  have h := partial_twist_master Z hZ y_orb4a y_orb4a_nonneg y_orb4a_zero y_orb4a_cov hd hT
  rw [y_orb4a_sum] at h
  exact h
theorem threshold_orb4a (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb4a k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * 2) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb4a y_orb4a_nonneg y_orb4a_zero y_orb4a_cov
    hA0 hAδ y_orb4a_sum (by grind) hZ0 hT htw
theorem sharp_orb4a {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb4a k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * 2) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 2)
    y_orb4a p_orb4a p_orb4a_nonneg p_orb4a_zero p_orb4a_sum p_orb4a_tight

def y_orb4b : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 2
  | .k2 => 1 / 2
  | .k3 => 1 / 2
  | .k4 => 1
  | .k5 => 0
  | .k6 => 0
  | .k7 => 0
def p_orb4b : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 2
  | .k2 => 1 / 2
  | .k3 => 1 / 2
  | .k4 => 1
  | .k5 => 0
  | .k6 => 0
  | .k7 => 0
theorem y_orb4b_nonneg : ∀ k, 0 ≤ y_orb4b k := by
  intro k; cases k <;> simp [y_orb4b] <;> grind
theorem y_orb4b_zero : y_orb4b .k0 = 0 := rfl
theorem y_orb4b_sum : s8 y_orb4b = 5 / 2 := by
  unfold s8 y_orb4b; grind
theorem y_orb4b_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb4b k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb4b, cover] <;> grind
theorem p_orb4b_nonneg : ∀ e, 0 ≤ p_orb4b e := by
  intro e; cases e <;> simp [p_orb4b] <;> grind
theorem p_orb4b_zero : p_orb4b .k0 = 0 := rfl
theorem p_orb4b_sum : s8 p_orb4b = 5 / 2 := by
  unfold s8 p_orb4b; grind
theorem p_orb4b_tight : ∀ k, y_orb4b k ≠ 0 → s8 (fun e => p_orb4b e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb4b, p_orb4b, cover] <;> grind
theorem budget_orb4b (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb4b k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * (5 / 2) * total Z := by
  have h := partial_twist_master Z hZ y_orb4b y_orb4b_nonneg y_orb4b_zero y_orb4b_cov hd hT
  rw [y_orb4b_sum] at h
  exact h
theorem threshold_orb4b (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb4b k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * (5 / 2)) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb4b y_orb4b_nonneg y_orb4b_zero y_orb4b_cov
    hA0 hAδ y_orb4b_sum (by grind) hZ0 hT htw
theorem sharp_orb4b {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb4b k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * (5 / 2)) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 5 / 2)
    y_orb4b p_orb4b p_orb4b_nonneg p_orb4b_zero p_orb4b_sum p_orb4b_tight

def y_orb5 : K8 → Rat
  | .k0 => 0
  | .k1 => 0
  | .k2 => 1 / 2
  | .k3 => 1 / 2
  | .k4 => 1 / 2
  | .k5 => 1 / 2
  | .k6 => 0
  | .k7 => 0
def p_orb5 : K8 → Rat
  | .k0 => 0
  | .k1 => 0
  | .k2 => 1
  | .k3 => 0
  | .k4 => 1
  | .k5 => 0
  | .k6 => 0
  | .k7 => 0
theorem y_orb5_nonneg : ∀ k, 0 ≤ y_orb5 k := by
  intro k; cases k <;> simp [y_orb5] <;> grind
theorem y_orb5_zero : y_orb5 .k0 = 0 := rfl
theorem y_orb5_sum : s8 y_orb5 = 2 := by
  unfold s8 y_orb5; grind
theorem y_orb5_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb5 k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb5, cover] <;> grind
theorem p_orb5_nonneg : ∀ e, 0 ≤ p_orb5 e := by
  intro e; cases e <;> simp [p_orb5] <;> grind
theorem p_orb5_zero : p_orb5 .k0 = 0 := rfl
theorem p_orb5_sum : s8 p_orb5 = 2 := by
  unfold s8 p_orb5; grind
theorem p_orb5_tight : ∀ k, y_orb5 k ≠ 0 → s8 (fun e => p_orb5 e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb5, p_orb5, cover] <;> grind
theorem budget_orb5 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb5 k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * 2 * total Z := by
  have h := partial_twist_master Z hZ y_orb5 y_orb5_nonneg y_orb5_zero y_orb5_cov hd hT
  rw [y_orb5_sum] at h
  exact h
theorem threshold_orb5 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb5 k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * 2) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb5 y_orb5_nonneg y_orb5_zero y_orb5_cov
    hA0 hAδ y_orb5_sum (by grind) hZ0 hT htw
theorem sharp_orb5 {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb5 k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * 2) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 2)
    y_orb5 p_orb5 p_orb5_nonneg p_orb5_zero p_orb5_sum p_orb5_tight

def y_orb6 : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 2
  | .k2 => 1 / 2
  | .k3 => 0
  | .k4 => 0
  | .k5 => 1 / 2
  | .k6 => 1 / 2
  | .k7 => 0
def p_orb6 : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 2
  | .k2 => 1 / 2
  | .k3 => 0
  | .k4 => 1 / 2
  | .k5 => 0
  | .k6 => 0
  | .k7 => 1 / 2
theorem y_orb6_nonneg : ∀ k, 0 ≤ y_orb6 k := by
  intro k; cases k <;> simp [y_orb6] <;> grind
theorem y_orb6_zero : y_orb6 .k0 = 0 := rfl
theorem y_orb6_sum : s8 y_orb6 = 2 := by
  unfold s8 y_orb6; grind
theorem y_orb6_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb6 k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb6, cover] <;> grind
theorem p_orb6_nonneg : ∀ e, 0 ≤ p_orb6 e := by
  intro e; cases e <;> simp [p_orb6] <;> grind
theorem p_orb6_zero : p_orb6 .k0 = 0 := rfl
theorem p_orb6_sum : s8 p_orb6 = 2 := by
  unfold s8 p_orb6; grind
theorem p_orb6_tight : ∀ k, y_orb6 k ≠ 0 → s8 (fun e => p_orb6 e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb6, p_orb6, cover] <;> grind
theorem budget_orb6 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb6 k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * 2 * total Z := by
  have h := partial_twist_master Z hZ y_orb6 y_orb6_nonneg y_orb6_zero y_orb6_cov hd hT
  rw [y_orb6_sum] at h
  exact h
theorem threshold_orb6 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb6 k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * 2) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb6 y_orb6_nonneg y_orb6_zero y_orb6_cov
    hA0 hAδ y_orb6_sum (by grind) hZ0 hT htw
theorem sharp_orb6 {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb6 k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * 2) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 2)
    y_orb6 p_orb6 p_orb6_nonneg p_orb6_zero p_orb6_sum p_orb6_tight

def y_orb7 : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 4
  | .k2 => 1 / 4
  | .k3 => 1 / 4
  | .k4 => 1 / 4
  | .k5 => 1 / 4
  | .k6 => 1 / 4
  | .k7 => 1 / 4
def p_orb7 : K8 → Rat
  | .k0 => 0
  | .k1 => 1 / 4
  | .k2 => 1 / 4
  | .k3 => 1 / 4
  | .k4 => 1 / 4
  | .k5 => 1 / 4
  | .k6 => 1 / 4
  | .k7 => 1 / 4
theorem y_orb7_nonneg : ∀ k, 0 ≤ y_orb7 k := by
  intro k; cases k <;> simp [y_orb7] <;> grind
theorem y_orb7_zero : y_orb7 .k0 = 0 := rfl
theorem y_orb7_sum : s8 y_orb7 = 7 / 4 := by
  unfold s8 y_orb7; grind
theorem y_orb7_cov : ∀ e, e ≠ .k0 → 1 ≤ s8 (fun k => y_orb7 k * cover e k) := by
  intro e he; cases e <;> simp_all [s8, y_orb7, cover] <;> grind
theorem p_orb7_nonneg : ∀ e, 0 ≤ p_orb7 e := by
  intro e; cases e <;> simp [p_orb7] <;> grind
theorem p_orb7_zero : p_orb7 .k0 = 0 := rfl
theorem p_orb7_sum : s8 p_orb7 = 7 / 4 := by
  unfold s8 p_orb7; grind
theorem p_orb7_tight : ∀ k, y_orb7 k ≠ 0 → s8 (fun e => p_orb7 e * cover e k) = 1 := by
  intro k hk; cases k <;> simp_all [s8, y_orb7, p_orb7, cover] <;> grind
theorem budget_orb7 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) {d : Rat}
    (hd : ∀ k, y_orb7 k ≠ 0 → deficitNum Z k ≤ d * total Z)
    (hT : 0 < total Z) :
    flux Z ≤ (d / 2) * (7 / 4) * total Z := by
  have h := partial_twist_master Z hZ y_orb7 y_orb7_nonneg y_orb7_zero y_orb7_cov hd hT
  rw [y_orb7_sum] at h
  exact h
theorem threshold_orb7 (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    {A0 δ : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ)
    (hZ0 : Z .k0 ≤ 1 + A0) (hT : 0 < total Z)
    (htw : ∀ k, y_orb7 k ≠ 0 →
      1 - 2 * (δ - A0) / ((1 + δ) * (7 / 4)) ≤ twist Z k) :
    total Z ≤ 1 + δ :=
  partial_twist_threshold Z hZ y_orb7 y_orb7_nonneg y_orb7_zero y_orb7_cov
    hA0 hAδ y_orb7_sum (by grind) hZ0 hT htw
theorem sharp_orb7 {δ A0 : Rat} (hA0 : 0 ≤ A0) (hAδ : A0 ≤ δ) :
    ∃ Z : K8 → Rat, (∀ e, 0 ≤ Z e) ∧ total Z = 1 + δ ∧
      Z .k0 = 1 + A0 ∧
      ∀ k, y_orb7 k ≠ 0 →
        twist Z k = 1 - 2 * (δ - A0) / ((1 + δ) * (7 / 4)) :=
  sharp_from_primal hA0 hAδ (by grind : (0 : Rat) < 7 / 4)
    y_orb7 p_orb7 p_orb7_nonneg p_orb7_zero p_orb7_sum p_orb7_tight

end YM.W38_066
