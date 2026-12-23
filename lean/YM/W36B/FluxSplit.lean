import Init

/-!
# YM.report.FluxSplit - exact principal-box flux-split and twist-budget algebra

Self-contained Lean 4 core formalization (imports only `Init`; no Mathlib,
no `sorry`, no `axiom`, no `native_decide`) of the finite rational algebra in
`research/PRINCIPAL_FLUX.md` Theorem 1.1 (flux-split / all-twist form of
`(B°)`), Theorem 2.1 (sharp seven-twist and axial three-twist sufficient
budgets), the necessary single-twist bound (2.3), and the two-twist
obstruction (a concrete rational counterexample family).

The eight centre sectors are indexed by `K8`; `chi e k = (-1)^{popcount(e&k)}`
is the `Z_2^3` character table.  A sector tuple `Z : K8 → Rat` records the
nonnegative sector traces `Z e` at one finite principal box, with
`Z .k0 = 1 + z` the neutral trace, `flux = Σ_{e≠0} Z e`, and
`total = Σ_e Z e = 1 + z + φ`.  Twist moments are
`moment Z k = Σ_e chi e k * Z e`, twist ratios `twist Z k = moment Z k / total Z`.

The threshold `X ≤ c` is encoded without logarithms by `total Z ≤ 1 + δ`
(with `δ = exp c - 1`), so every statement is pure rational algebra.

Verification-protocol attribution (no external statements reused here):
Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>,
issues #8 (V-2) and #11 (V-5); OpenAI October 2026 Yang-Mills Lean package,
`yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`;
L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`
<https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cited only; no
files copied).
-/

namespace YM.W36B

/-- Eight centre characters / sectors of `Z_2^3`, ordered by binary index. -/
inductive K8 | k0 | k1 | k2 | k3 | k4 | k5 | k6 | k7
  deriving DecidableEq, Repr

/-- Sum over the eight sectors. -/
def s8 (f : K8 → Rat) : Rat :=
  f .k0 + f .k1 + f .k2 + f .k3 + f .k4 + f .k5 + f .k6 + f .k7

/-- Sum over the seven nonzero flux sectors. -/
def s7 (f : K8 → Rat) : Rat :=
  f .k1 + f .k2 + f .k3 + f .k4 + f .k5 + f .k6 + f .k7

/-- The `Z_2^3` character table `chi e k = (-1)^{popcount(e AND k)}`
(written multiplicatively as `±1 : Rat`). -/
def chi : K8 → K8 → Rat
  | .k0, _ => 1 | _, .k0 => 1
  | .k1, .k1 => -1 | .k1, .k2 => 1 | .k1, .k3 => -1 | .k1, .k4 => 1 | .k1, .k5 => -1 | .k1, .k6 => 1 | .k1, .k7 => -1
  | .k2, .k1 => 1 | .k2, .k2 => -1 | .k2, .k3 => -1 | .k2, .k4 => 1 | .k2, .k5 => 1 | .k2, .k6 => -1 | .k2, .k7 => -1
  | .k3, .k1 => -1 | .k3, .k2 => -1 | .k3, .k3 => 1 | .k3, .k4 => 1 | .k3, .k5 => -1 | .k3, .k6 => -1 | .k3, .k7 => 1
  | .k4, .k1 => 1 | .k4, .k2 => 1 | .k4, .k3 => 1 | .k4, .k4 => -1 | .k4, .k5 => -1 | .k4, .k6 => -1 | .k4, .k7 => -1
  | .k5, .k1 => -1 | .k5, .k2 => 1 | .k5, .k3 => -1 | .k5, .k4 => -1 | .k5, .k5 => 1 | .k5, .k6 => -1 | .k5, .k7 => 1
  | .k6, .k1 => 1 | .k6, .k2 => -1 | .k6, .k3 => -1 | .k6, .k4 => -1 | .k6, .k5 => -1 | .k6, .k6 => 1 | .k6, .k7 => 1
  | .k7, .k1 => -1 | .k7, .k2 => -1 | .k7, .k3 => 1 | .k7, .k4 => -1 | .k7, .k5 => 1 | .k7, .k6 => 1 | .k7, .k7 => -1

/-- Neutral sector trace `Z .k0 = 1 + z`. -/
def neutral (Z : K8 → Rat) : Rat := Z .k0

/-- Total electric-flux trace `φ = Σ_{e≠0} Z e`. -/
def flux (Z : K8 → Rat) : Rat := s7 Z

/-- Full one-box transfer trace `Z_tot = 1 + z + φ`. -/
def total (Z : K8 → Rat) : Rat := s8 Z

/-- Neutral excited trace `z = Z .k0 - 1`. -/
def excitZ (Z : K8 → Rat) : Rat := Z .k0 - 1

/-- Unnormalised twist moment `Σ_e chi e k Z_e`. -/
def moment (Z : K8 → Rat) (k : K8) : Rat := s8 (fun e => chi e k * Z e)

/-- Twist ratio `r_k = moment Z k / total Z`. -/
def twist (Z : K8 → Rat) (k : K8) : Rat := moment Z k / total Z

/-- Sector probability `p_e = Z_e / total Z`. -/
def prob (Z : K8 → Rat) (e : K8) : Rat := Z e / total Z

/-- Flux-to-neutral ratio `q = φ / (1 + z)`. -/
def qratio (Z : K8 → Rat) : Rat := flux Z / neutral Z

/-- Threshold predicate `X ≤ c` encoded by `total Z ≤ exp c` (here `1 + δ`). -/
def BoxLe (Z : K8 → Rat) (δ : Rat) : Prop := total Z ≤ 1 + δ

/-- Fourier orthogonality, fully expanded over the eight characters:
`Σ_k Σ_e chi e k * Z_e = 8 * Z_0`. -/
theorem sum_moments (Z : K8 → Rat) :
    s8 (fun k => moment Z k) = 8 * Z .k0 := by
  simp [s8, moment, chi]
  grind

/-- Total trace is positive whenever the neutral trace is at least one and
all sectors are nonnegative. -/
theorem total_pos (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) (hZ : ∀ e, 0 ≤ Z e) :
    0 < total Z := by
  have h1 : 0 ≤ Z .k1 := hZ .k1
  have h2 : 0 ≤ Z .k2 := hZ .k2
  have h3 : 0 ≤ Z .k3 := hZ .k3
  have h4 : 0 ≤ Z .k4 := hZ .k4
  have h5 : 0 ≤ Z .k5 := hZ .k5
  have h6 : 0 ≤ Z .k6 := hZ .k6
  have h7 : 0 ≤ Z .k7 := hZ .k7
  unfold total s8
  grind

theorem neutral_pos (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) : 0 < neutral Z := by
  unfold neutral
  grind

theorem total_eq_neutral_add_flux (Z : K8 → Rat) :
    total Z = neutral Z + flux Z := by
  unfold total neutral flux s8 s7
  grind

/-- The trivial twist is unity: `r_0 = 1`. -/
theorem twist_zero (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) (hZ : ∀ e, 0 ≤ Z e) :
    twist Z .k0 = 1 := by
  unfold twist moment
  have h : s8 (fun e => chi e .k0 * Z e) = total Z := by
    unfold total
    simp [s8, chi]
  rw [h]
  rw [Rat.div_def]
  exact Rat.mul_inv_cancel _ (Rat.ne_of_gt (total_pos Z hZ0 hZ))

/-! ## Rational field/order helpers (core `Rat` only) -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb)
    rw [h2] at h1
    exact h1
  · intro h
    have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hinv)
    have h2 : c * b * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rw [h2, h3] at h1
    exact h1

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := Rat.div_mul_cancel (Rat.ne_of_gt hc)
    rw [h2] at h1
    exact h1
  · intro h
    have hinv : 0 < c⁻¹ := Rat.inv_pos.mpr hc
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hinv)
    have h2 : b * c * c⁻¹ = b := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h4 : b * c⁻¹ = b / c := rfl
    rw [h3] at h1
    rw [h4] at h1
    exact h1

theorem rat_inv_le_inv {a b : Rat} (ha : 0 < a) (hb : 0 < b) (h : a ≤ b) :
    b⁻¹ ≤ a⁻¹ := by
  have hgoal : b⁻¹ ≤ (1 : Rat) / a := by
    rw [rat_le_div_iff ha]
    have hba : b⁻¹ * a = a / b := by rw [Rat.div_def, Rat.mul_comm]
    rw [hba, rat_div_le_iff hb]
    simpa using h
  simpa [Rat.div_def] using hgoal

theorem rat_mul_le_mul {a b c d : Rat} (hab : a ≤ b) (hcd : c ≤ d)
    (hc : 0 ≤ c) (hb : 0 ≤ b) : a * c ≤ b * d := by
  have h1 : a * c ≤ b * c := Rat.mul_le_mul_of_nonneg_right hab hc
  have h2 : b * c ≤ b * d := Rat.mul_le_mul_of_nonneg_left hcd hb
  exact Rat.le_trans h1 h2

/-- Uniqueness of division: if `a * c = b` and `c ≠ 0`, then `a = b / c`. -/
theorem rat_eq_div_of_mul_eq {a b c : Rat} (hc : c ≠ 0) (h : a * c = b) :
    a = b / c := by
  rw [Rat.div_def, ← h, Rat.mul_assoc, Rat.mul_inv_cancel _ hc]
  exact (Rat.mul_one a).symm

/-! ## Theorem 1.1: exact flux-split and all-twist identities -/

/-- Fourier sum identity for the twist ratios:
`Σ_k r_k = 8 * Z_0 / Z_tot`. -/
theorem sum_twists (Z : K8 → Rat) :
    s8 (fun k => twist Z k) = 8 * Z .k0 / total Z := by
  have h1 : s8 (fun k => twist Z k) =
      s8 (fun k => moment Z k * (total Z)⁻¹) := by
    unfold twist s8
    simp [Rat.div_def]
  have h2 : s8 (fun k => moment Z k * (total Z)⁻¹) =
      s8 (fun k => moment Z k) * (total Z)⁻¹ := by
    simp [s8]
    grind
  rw [h1, h2, sum_moments]
  rfl

/-- Average of the eight twist ratios equals the neutral probability:
`(1/8) Σ_k r_k = Z_0 / Z_tot`. -/
theorem avg_twist_eq_neutral_prob (Z : K8 → Rat) :
    (1 / 8 : Rat) * s8 (fun k => twist Z k) = neutral Z / total Z := by
  rw [sum_twists]
  unfold neutral
  rw [Rat.div_def, Rat.div_def]
  grind

/-- Exact flux split: `Z_tot = (1 + z)(1 + q)` with `q = φ/(1+z)`. -/
theorem flux_split_total (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) :
    total Z = neutral Z * (1 + qratio Z) := by
  unfold qratio total neutral flux s8 s7
  have hne : Z .k0 ≠ 0 := by grind
  rw [Rat.div_def]
  grind

/-- Equivalent additive defect form:
`Z_tot = 1 + z + q + z*q` (so `Z_tot ≤ 1+δ ↔ z+q+z*q ≤ δ`). -/
theorem flux_split_defect (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) :
    total Z = 1 + excitZ Z + qratio Z + excitZ Z * qratio Z := by
  have h := flux_split_total Z hZ0
  unfold neutral excitZ at *
  rw [h]
  grind

/-- Exact one-box threshold equivalence in flux-split variables. -/
theorem box_le_iff_defect (Z : K8 → Rat) (hZ0 : 1 ≤ Z .k0) (δ : Rat) :
    BoxLe Z δ ↔ excitZ Z + qratio Z + excitZ Z * qratio Z ≤ δ := by
  unfold BoxLe
  rw [flux_split_defect Z hZ0]
  grind

/-- `q = 8 / Σ_k r_k - 1` (normalised twist-budget identity). -/
theorem qratio_eq_eight_div_sum_twists (Z : K8 → Rat)
    (hZ0 : 1 ≤ Z .k0) (hZ : ∀ e, 0 ≤ Z e) :
    qratio Z = 8 / s8 (fun k => twist Z k) - 1 := by
  have hTne : total Z ≠ 0 := Rat.ne_of_gt (total_pos Z hZ0 hZ)
  have hZ0ne : neutral Z ≠ 0 := Rat.ne_of_gt (neutral_pos Z hZ0)
  let s := s8 (fun k => twist Z k)
  have hspos : 0 < s := by
    dsimp [s]
    rw [sum_twists]
    exact rat_div_pos (by grind) (total_pos Z hZ0 hZ)
  have hsne : s ≠ 0 := Rat.ne_of_gt hspos
  have hsT : s * total Z = 8 * Z .k0 := by
    dsimp [s]
    rw [sum_twists]
    exact Rat.div_mul_cancel hTne
  have hT_eq : total Z = 8 * neutral Z / s := by
    apply rat_eq_div_of_mul_eq hsne
    unfold neutral
    rw [Rat.mul_comm, hsT]
  have hflux : flux Z = (8 / s - 1) * neutral Z := by
    have htf : flux Z = total Z - neutral Z := by
      unfold flux total neutral s8 s7
      grind
    rw [htf, hT_eq]
    rw [Rat.div_def, Rat.div_def]
    grind
  unfold qratio
  rw [hflux]
  exact Rat.mul_div_cancel hZ0ne

/-- Total trace in terms of the twist average:
`Z_tot = 8 * Z_0 / Σ_k r_k`. -/
theorem total_eq_eight_neutral_div_sum_twists (Z : K8 → Rat)
    (hZ0 : 1 ≤ Z .k0) (hZ : ∀ e, 0 ≤ Z e) :
    total Z = 8 * neutral Z / s8 (fun k => twist Z k) := by
  let s := s8 (fun k => twist Z k)
  have hTpos : 0 < total Z := total_pos Z hZ0 hZ
  have hspos : 0 < s := by
    dsimp [s]
    rw [sum_twists]
    exact rat_div_pos (by grind) hTpos
  have hsne : s ≠ 0 := Rat.ne_of_gt hspos
  apply rat_eq_div_of_mul_eq hsne
  have hsT : s * total Z = 8 * Z .k0 := by
    dsimp [s]
    rw [sum_twists]
    exact Rat.div_mul_cancel (Rat.ne_of_gt hTpos)
  unfold neutral
  rw [Rat.mul_comm, hsT]

/-! ## Theorem 2.1: sharp seven-twist and axial three-twist budgets -/

/-- Sharp uniform seven-twist threshold `r_7(A)`. -/
def r7 (A δ : Rat) : Rat := (7 + 8 * A - δ) / (7 * (1 + δ))

/-- Sharp uniform axial three-twist threshold `r_3(A)`. -/
def r3 (A δ : Rat) : Rat := (3 + δ + 2 * A) / (3 * (1 + δ))

/-- Allowed flux/neutral budget `q_allow = (δ - A)/(1 + A)`. -/
def qAllow (A δ : Rat) : Rat := (δ - A) / (1 + A)

theorem flux_nonneg (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) : 0 ≤ flux Z := by
  unfold flux s7
  have h1 := hZ .k1; have h2 := hZ .k2; have h3 := hZ .k3
  have h4 := hZ .k4; have h5 := hZ .k5; have h6 := hZ .k6; have h7 := hZ .k7
  grind

/-- **Flux-budget form of Theorem 2.1**: `z ≤ A` together with
`q ≤ q_allow = (δ - A)/(1 + A)` implies `Z_tot = (1+z)(1+q) ≤ 1 + δ`. -/
theorem box_of_q_budget (Z : K8 → Rat) {A δ : Rat}
    (hZ : ∀ e, 0 ≤ Z e) (hZ0 : 1 ≤ Z .k0) (hA0 : 0 ≤ A) (hδ0 : 0 ≤ δ)
    (hz : excitZ Z ≤ A) (hq : qratio Z ≤ qAllow A δ) :
    BoxLe Z δ := by
  have h1A : 0 < 1 + A := by grind
  have h1δ : 0 < 1 + δ := by grind
  have hflux0 : 0 ≤ flux Z := flux_nonneg Z hZ
  have hq0 : 0 ≤ qratio Z := by
    unfold qratio
    exact rat_div_nonneg hflux0 (neutral_pos Z hZ0)
  have hsplit := flux_split_total Z hZ0
  have hneutral : neutral Z ≤ 1 + A := by unfold neutral; unfold excitZ at hz; grind
  have h1q : 1 + qratio Z ≤ 1 + qAllow A δ := by grind
  have hqa : 1 + qAllow A δ = (1 + δ) / (1 + A) := by
    unfold qAllow
    rw [Rat.div_def]
    have hAne : 1 + A ≠ 0 := Rat.ne_of_gt h1A
    have hAinv : (1 + A) * (1 + A)⁻¹ = 1 := Rat.mul_inv_cancel _ hAne
    grind
  have hmul : neutral Z * (1 + qratio Z) ≤ (1 + A) * (1 + qAllow A δ) :=
    rat_mul_le_mul hneutral h1q (by grind) (by grind)
  have hR : (1 + A) * (1 + qAllow A δ) = 1 + δ := by
    rw [hqa, Rat.div_def]
    have hAinv : (1 + A) * (1 + A)⁻¹ = 1 := Rat.mul_inv_cancel _ (Rat.ne_of_gt h1A)
    grind
  rw [← hsplit] at hmul
  unfold BoxLe
  rw [← hR]
  exact hmul

/-- Hamming-weight sum `W = Σ_{e≠0} |e| Z_e` (popcounts of `k1..k7`:
`1,1,2,1,2,2,3`). -/
def axialW (Z : K8 → Rat) : Rat :=
  Z .k1 + Z .k2 + 2 * Z .k3 + Z .k4 + 2 * Z .k5 + 2 * Z .k6 + 3 * Z .k7

theorem axialW_ge_flux (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e) :
    flux Z ≤ axialW Z := by
  have h1 := hZ .k1
  have h2 := hZ .k2
  have h3 := hZ .k3
  have h4 := hZ .k4
  have h5 := hZ .k5
  have h6 := hZ .k6
  have h7 := hZ .k7
  unfold flux axialW s7
  grind

/-- One-step key identity for the seven-twist bound:
`1 + 7 r_7(A) = 8(1 + A)/(1 + δ)`. -/
theorem one_add_seven_r7 {A δ : Rat} (hδ : 1 + δ ≠ 0) :
    1 + 7 * r7 A δ = 8 * (1 + A) / (1 + δ) := by
  apply rat_eq_div_of_mul_eq hδ
  unfold r7
  rw [Rat.div_def, Rat.inv_mul_rev]
  have h7inv : (7 : Rat) * 7⁻¹ = 1 := Rat.mul_inv_cancel 7 (by grind)
  grind

/-- Key identity for the three-twist bound:
`3 r_3(A) - 1 = (2 + 2A)/(1 + δ)`. -/
theorem three_r3_sub_one {A δ : Rat} (hδ : 1 + δ ≠ 0) :
    3 * r3 A δ - 1 = (2 + 2 * A) / (1 + δ) := by
  unfold r3
  rw [Rat.div_def, Rat.div_def, Rat.inv_mul_rev]
  have h3inv : (3 : Rat) * 3⁻¹ = 1 := Rat.mul_inv_cancel 3 (by grind)
  grind

/-- **Theorem 2.1(1), all seven twists**: if the neutral excited trace
`z ≤ A` (with `0 ≤ A ≤ δ ≤ 1`) and every nontrivial twist ratio is at least
`r_7(A)`, then the principal box satisfies `Z_tot ≤ 1 + δ` (`(B°)`). -/
theorem all_seven_twist_budget (Z : K8 → Rat) {A δ : Rat}
    (hZ : ∀ e, 0 ≤ Z e) (hZ0 : 1 ≤ Z .k0)
    (hA0 : 0 ≤ A) (hAδ : A ≤ δ) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1)
    (hz : excitZ Z ≤ A)
    (hr1 : r7 A δ ≤ twist Z .k1) (hr2 : r7 A δ ≤ twist Z .k2)
    (hr3 : r7 A δ ≤ twist Z .k3) (hr4 : r7 A δ ≤ twist Z .k4)
    (hr5 : r7 A δ ≤ twist Z .k5) (hr6 : r7 A δ ≤ twist Z .k6)
    (hr7 : r7 A δ ≤ twist Z .k7) :
    BoxLe Z δ := by
  have _ := hδ0
  let T := total Z
  let s := s8 (fun k => twist Z k)
  have hTpos : 0 < T := total_pos Z hZ0 hZ
  have hZ0le : Z .k0 ≤ 1 + A := by unfold excitZ at hz; grind
  have hδden : 0 < 1 + δ := by grind
  have hδne : 1 + δ ≠ 0 := Rat.ne_of_gt hδden
  have hr7num : 0 < 7 + 8 * A - δ := by grind
  have hr7den : 0 < 7 * (1 + δ) := Rat.mul_pos (by grind) hδden
  have hr7pos : 0 < r7 A δ := rat_div_pos hr7num hr7den
  have hdenpos : 0 < 1 + 7 * r7 A δ := by grind
  have h0 : twist Z .k0 = 1 := twist_zero Z hZ0 hZ
  have hs : s = 8 * Z .k0 / T := by
    dsimp [s, T]
    exact sum_twists Z
  have hspos : 0 < s := by
    rw [hs]
    exact rat_div_pos (by grind) hTpos
  have hsge : 1 + 7 * r7 A δ ≤ s := by
    dsimp [s]
    unfold s8
    simp only []
    rw [h0]
    grind
  have hT_eq : T = 8 * Z .k0 / s := by
    dsimp [T, s]
    exact total_eq_eight_neutral_div_sum_twists Z hZ0 hZ
  have hcross : Z .k0 * (1 + 7 * r7 A δ) ≤ (1 + A) * s := by
    have h1 : Z .k0 * (1 + 7 * r7 A δ) ≤ (1 + A) * (1 + 7 * r7 A δ) :=
      Rat.mul_le_mul_of_nonneg_right hZ0le (Rat.le_of_lt hdenpos)
    have h2 : (1 + A) * (1 + 7 * r7 A δ) ≤ (1 + A) * s :=
      Rat.mul_le_mul_of_nonneg_left hsge (by grind)
    exact Rat.le_trans h1 h2
  have hratio : Z .k0 / s ≤ (1 + A) / (1 + 7 * r7 A δ) := by
    rw [rat_le_div_iff hdenpos]
    have hcomm : Z .k0 / s * (1 + 7 * r7 A δ) =
        Z .k0 * (1 + 7 * r7 A δ) / s := by
      rw [Rat.div_def]; grind
    rw [hcomm, rat_div_le_iff hspos]
    exact hcross
  have hTle1 : T ≤ 8 * ((1 + A) / (1 + 7 * r7 A δ)) := by
    rw [hT_eq]
    have h8 : 8 * Z .k0 / s = 8 * (Z .k0 / s) := by
      rw [Rat.div_def]; grind
    rw [h8]
    exact Rat.mul_le_mul_of_nonneg_left hratio (by grind)
  have hkey : 8 * ((1 + A) / (1 + 7 * r7 A δ)) = 1 + δ := by
    have h1 := one_add_seven_r7 (A := A) (δ := δ) hδne
    let D := 8 * (1 + A) / (1 + δ)
    have hDpos : 0 < D := rat_div_pos (by grind) hδden
    have hDne : D ≠ 0 := Rat.ne_of_gt hDpos
    have hD : (1 + δ) * D = 8 * (1 + A) := by
      dsimp [D]
      rw [Rat.mul_comm]
      exact Rat.div_mul_cancel hδne
    have h2 : 1 + δ = 8 * (1 + A) / D := rat_eq_div_of_mul_eq hDne hD
    have h1' : 1 + 7 * r7 A δ = D := h1
    rw [h1', h2]
    rw [Rat.div_def, Rat.div_def]
    grind
  unfold BoxLe
  rw [← hkey]
  exact hTle1

/-- Exact axial deficit identity: the sum of the three axial deficits equals
`2 W / Z_tot`. -/
theorem axial_deficit (Z : K8 → Rat) (hT : total Z ≠ 0) :
    (1 - twist Z .k1) + (1 - twist Z .k2) + (1 - twist Z .k4) =
      2 * axialW Z / total Z := by
  have hcross : ((1 - twist Z .k1) + (1 - twist Z .k2) + (1 - twist Z .k4)) * total Z =
      2 * axialW Z := by
    have hTinv : total Z * (total Z)⁻¹ = 1 := Rat.mul_inv_cancel _ hT
    have hTinv' := hTinv
    unfold total s8 at hTinv'
    unfold twist moment axialW total s8
    simp [chi, Rat.div_def]
    grind
  rw [← hcross]
  exact (Rat.mul_div_cancel hT).symm


/-- **Theorem 2.1(2), axial three twists**: if `z ≤ A` and the three axial
twist ratios `r_{k1}, r_{k2}, r_{k4}` are each at least `r_3(A)`, then
`Z_tot ≤ 1 + δ` (`(B°)`). -/
theorem three_axial_twist_budget (Z : K8 → Rat) {A δ : Rat}
    (hZ : ∀ e, 0 ≤ Z e) (hZ0 : 1 ≤ Z .k0)
    (hA0 : 0 ≤ A) (hAδ : A ≤ δ) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1)
    (hz : excitZ Z ≤ A)
    (hr1 : r3 A δ ≤ twist Z .k1)
    (hr2 : r3 A δ ≤ twist Z .k2)
    (hr4 : r3 A δ ≤ twist Z .k4) :
    BoxLe Z δ := by
  have _ := hδ0
  have _ := hδ1
  let T := total Z
  have hTpos : 0 < T := total_pos Z hZ0 hZ
  have hTne : T ≠ 0 := Rat.ne_of_gt hTpos
  have hZ0le : Z .k0 ≤ 1 + A := by unfold excitZ at hz; grind
  have hδden : 0 < 1 + δ := by grind
  have hδne : 1 + δ ≠ 0 := Rat.ne_of_gt hδden
  have h3key := three_r3_sub_one (A := A) (δ := δ) hδne
  have h3pos : 0 < 3 * r3 A δ - 1 := by
    rw [h3key]
    exact rat_div_pos (by grind) hδden
  have hdsum_le : (1 - twist Z .k1) + (1 - twist Z .k2) + (1 - twist Z .k4)
      ≤ 3 * (1 - r3 A δ) := by grind
  have hdef : (1 - twist Z .k1) + (1 - twist Z .k2) + (1 - twist Z .k4) =
      2 * axialW Z / T := axial_deficit Z hTne
  have hW : flux Z ≤ axialW Z := axialW_ge_flux Z hZ
  have hle_W : 2 * axialW Z / T ≤ 3 * (1 - r3 A δ) := by
    rw [← hdef]
    exact hdsum_le
  have hle_flux : 2 * flux Z / T ≤ 2 * axialW Z / T := by
    rw [rat_div_le_iff hTpos]
    have hcancel : (2 * axialW Z / T) * T = 2 * axialW Z :=
      Rat.div_mul_cancel hTne
    rw [hcancel]
    grind
  have h2 : 2 * flux Z / T ≤ 3 * (1 - r3 A δ) :=
    Rat.le_trans hle_flux hle_W
  rw [rat_div_le_iff hTpos] at h2
  have hsplit : T = neutral Z + flux Z := total_eq_neutral_add_flux Z
  have hmain : (3 * r3 A δ - 1) * T ≤ 2 * neutral Z := by grind
  have hT_bound : T * (3 * r3 A δ - 1) ≤ 2 * (1 + A) := by
    have h1 : 2 * neutral Z ≤ 2 * (1 + A) := by
      have : neutral Z ≤ 1 + A := by unfold neutral; exact hZ0le
      grind
    have h2' : T * (3 * r3 A δ - 1) = (3 * r3 A δ - 1) * T := Rat.mul_comm _ _
    rw [h2']
    exact Rat.le_trans hmain h1
  have hTle : T ≤ 2 * (1 + A) / (3 * r3 A δ - 1) := by
    rw [rat_le_div_iff h3pos]
    exact hT_bound
  have hkey3 : 2 * (1 + A) / (3 * r3 A δ - 1) = 1 + δ := by
    let D := (2 + 2 * A) / (1 + δ)
    have hDpos : 0 < D := rat_div_pos (by grind) hδden
    have hDne : D ≠ 0 := Rat.ne_of_gt hDpos
    have hD : (1 + δ) * D = 2 * (1 + A) := by
      dsimp [D]
      rw [Rat.mul_comm]
      have hnum : 2 + 2 * A = 2 * (1 + A) := by grind
      rw [hnum]
      exact Rat.div_mul_cancel hδne
    have h2 : 1 + δ = 2 * (1 + A) / D := rat_eq_div_of_mul_eq hDne hD
    have h3' : 3 * r3 A δ - 1 = D := h3key
    rw [h3']
    exact h2.symm
  unfold BoxLe
  rw [← hkey3]
  exact hTle

/-- For every nontrivial twist `k ≠ 0`, the twist moment is at least
`Z_0 - φ` (all `chi e k = ±1 ≥ -1`). -/
theorem neutral_sub_flux_le_moment (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (k : K8) (hk : k ≠ .k0) :
    neutral Z - flux Z ≤ moment Z k := by
  cases k <;> (simp_all [neutral, flux, moment, s8, s7, chi] <;> grind)

/-- **Necessary single-twist bound (2.3)**: every nontrivial twist deficit
satisfies `1 - r_k ≤ 2 φ / Z_tot`. -/
theorem one_sub_twist_le_two_flux_div (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (hZ0 : 1 ≤ Z .k0) (k : K8) (hk : k ≠ .k0) :
    1 - twist Z k ≤ 2 * flux Z / total Z := by
  have hTpos : 0 < total Z := total_pos Z hZ0 hZ
  have hTne : total Z ≠ 0 := Rat.ne_of_gt hTpos
  have hmom : neutral Z - flux Z ≤ moment Z k :=
    neutral_sub_flux_le_moment Z hZ k hk
  have hsplit : total Z = neutral Z + flux Z := total_eq_neutral_add_flux Z
  have hcross : (1 - twist Z k) * total Z ≤ 2 * flux Z := by
    have hfrac : moment Z k / total Z * total Z = moment Z k :=
      Rat.div_mul_cancel hTne
    unfold twist
    grind
  rw [rat_le_div_iff hTpos]
  exact hcross

/-- Flux-to-total ratio under the box threshold: `φ/Z_tot ≤ (δ - z)/(1+δ)`. -/
theorem flux_div_total_le (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (hZ0 : 1 ≤ Z .k0) {δ : Rat} (hδ0 : 0 ≤ δ) (hbox : BoxLe Z δ) :
    flux Z / total Z ≤ (δ - excitZ Z) / (1 + δ) := by
  have hTpos : 0 < total Z := total_pos Z hZ0 hZ
  have hsplit : total Z = neutral Z + flux Z := total_eq_neutral_add_flux Z
  have hdef : total Z = 1 + excitZ Z + flux Z := by
    have hs := hsplit
    unfold neutral at hs
    unfold excitZ
    grind
  have hz0 : 0 ≤ excitZ Z := by unfold excitZ; grind
  have hden1 : 0 < 1 + δ := by
    have hflux0 : 0 ≤ flux Z := flux_nonneg Z hZ
    have hTge1 : (1 : Rat) ≤ total Z := by rw [hdef]; grind
    have hbox' := hbox
    unfold BoxLe at hbox'
    grind
  have hphi_le : flux Z ≤ δ - excitZ Z := by
    have hbox' := hbox
    unfold BoxLe at hbox'
    grind
  have hcross : flux Z * (1 + δ) ≤ (δ - excitZ Z) * total Z := by
    have hdiff : (δ - excitZ Z) * total Z - flux Z * (1 + δ) =
        (1 + excitZ Z) * (δ - excitZ Z - flux Z) := by
      rw [hdef]; grind
    have hnn : 0 ≤ (1 + excitZ Z) * (δ - excitZ Z - flux Z) :=
      Rat.mul_nonneg (by grind) (by grind)
    grind
  rw [rat_div_le_iff hTpos]
  have hrew : (δ - excitZ Z) / (1 + δ) * total Z =
      (δ - excitZ Z) * total Z / (1 + δ) := by
    rw [Rat.div_def, Rat.div_def]; grind
  rw [hrew, rat_le_div_iff hden1]
  exact hcross

/-- The sharper necessary single-twist threshold
`1 - r_k ≤ 2(δ - z)/(1 + δ)` for every nontrivial twist. -/
theorem necessary_single_twist_bound (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (hZ0 : 1 ≤ Z .k0) {δ : Rat} (hδ0 : 0 ≤ δ) (hbox : BoxLe Z δ)
    (k : K8) (hk : k ≠ .k0) :
    1 - twist Z k ≤ 2 * ((δ - excitZ Z) / (1 + δ)) := by
  have h1 := one_sub_twist_le_two_flux_div Z hZ hZ0 k hk
  have h2 := flux_div_total_le Z hZ hZ0 hδ0 hbox
  have h3 : 2 * (flux Z / total Z) ≤ 2 * ((δ - excitZ Z) / (1 + δ)) :=
    Rat.mul_le_mul_of_nonneg_left h2 (by grind)
  have h4 : 2 * flux Z / total Z = 2 * (flux Z / total Z) := by
    rw [Rat.div_def]; grind
  grind

/-- The weaker necessary bound `1 - r_k ≤ 2δ/(1+δ)`. -/
theorem necessary_single_twist_bound_delta (Z : K8 → Rat) (hZ : ∀ e, 0 ≤ Z e)
    (hZ0 : 1 ≤ Z .k0) {δ : Rat} (hδ0 : 0 ≤ δ) (hbox : BoxLe Z δ)
    (k : K8) (hk : k ≠ .k0) :
    1 - twist Z k ≤ 2 * δ / (1 + δ) := by
  have h := necessary_single_twist_bound Z hZ hZ0 hδ0 hbox k hk
  have hz0 : 0 ≤ excitZ Z := by unfold excitZ; grind
  have hden : 0 < 1 + δ := by
    have hTpos : 0 < total Z := total_pos Z hZ0 hZ
    have hTge1 : (1 : Rat) ≤ total Z := by
      have hdef : total Z = 1 + excitZ Z + flux Z := by
        have hs := total_eq_neutral_add_flux Z
        unfold neutral at hs; unfold excitZ
        grind
      have hf : 0 ≤ flux Z := by
        unfold flux s7
        have h1 := hZ .k1; have h2 := hZ .k2; have h3 := hZ .k3
        have h4 := hZ .k4; have h5 := hZ .k5; have h6 := hZ .k6; have h7 := hZ .k7
        grind
      grind
    have hbox' := hbox
    unfold BoxLe at hbox'
    grind
  have hle : (δ - excitZ Z) / (1 + δ) ≤ δ / (1 + δ) := by
    rw [rat_div_le_iff hden]
    have hcancel : δ / (1 + δ) * (1 + δ) = δ :=
      Rat.div_mul_cancel (Rat.ne_of_gt hden)
    rw [hcancel]
    grind
  have h2 : 2 * ((δ - excitZ Z)/(1+δ)) ≤ 2 * (δ/(1+δ)) :=
    Rat.mul_le_mul_of_nonneg_left hle (by grind)
  have h3 : 2 * δ / (1 + δ) = 2 * (δ / (1 + δ)) := by rw [Rat.div_def]; grind
  grind

/-! ## Two-twist obstruction: exact rational counterexample family -/

/-- Sector tuple supported on the neutral sector `k0` and the weight-one
sector `k4`.  For the axial twists `k1, k2` this sector has `chi = +1`, so
both twists are blind to it. -/
def twoTwistData (t : Rat) : K8 → Rat
  | .k0 => 1
  | .k4 => t
  | _ => 0

theorem twoTwistData_nonneg (t : Rat) (ht : 0 ≤ t) :
    ∀ e, 0 ≤ twoTwistData t e := by
  intro e
  cases e <;> simp [twoTwistData] <;> grind

theorem twoTwistData_total (t : Rat) :
    total (twoTwistData t) = 1 + t := by
  unfold total s8
  simp [twoTwistData]
  grind

theorem twoTwistData_twist_k1 (t : Rat) (ht : 0 < t) :
    twist (twoTwistData t) .k1 = 1 := by
  unfold twist moment
  rw [twoTwistData_total]
  simp [s8, chi, twoTwistData]
  have hne : 1 + t ≠ 0 := by grind
  rw [Rat.div_def]
  have h1 : (1 + t) * (1 + t)⁻¹ = 1 := Rat.mul_inv_cancel _ hne
  grind

theorem twoTwistData_twist_k2 (t : Rat) (ht : 0 < t) :
    twist (twoTwistData t) .k2 = 1 := by
  unfold twist moment
  rw [twoTwistData_total]
  simp [s8, chi, twoTwistData]
  have hne : 1 + t ≠ 0 := by grind
  rw [Rat.div_def]
  have h1 : (1 + t) * (1 + t)⁻¹ = 1 := Rat.mul_inv_cancel _ hne
  grind

/-- **Two-twist obstruction (exact counterexample)**: for every `δ > 0`
there is a nonnegative sector tuple with `Z_0 = 1` and both axial twists
`r_{k1} = r_{k2} = 1`, yet `Z_tot = 1 + 2δ > 1 + δ`, so no bound on those
two twists alone can imply `(B°)`. -/
theorem two_twists_fail (δ : Rat) (hδ : 0 < δ) :
    ∃ Z : K8 → Rat,
      (∀ e, 0 ≤ Z e) ∧ Z .k0 = 1 ∧
      twist Z .k1 = 1 ∧ twist Z .k2 = 1 ∧ ¬ BoxLe Z δ := by
  refine ⟨twoTwistData (2 * δ), ?_, rfl, ?_, ?_, ?_⟩
  · exact twoTwistData_nonneg (2 * δ) (by grind)
  · exact twoTwistData_twist_k1 (2 * δ) (by grind)
  · exact twoTwistData_twist_k2 (2 * δ) (by grind)
  · unfold BoxLe
    rw [twoTwistData_total]
    grind
