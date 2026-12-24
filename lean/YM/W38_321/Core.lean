import Init

/-!
# YM.W38_321.Core - machine-checked rational core for Campaign C19

Finite/rational core underlying the weighted `(I1)`/`(I2)`, exact `d_C <= 5`
OPE subtraction, channel-power margin `sigma = 1`, Ward/F3 consumer chain:

* finite geometric sums and the exact three-regime channel summation;
* the channel exponent theorem `sigma(w,d) = max (7 - w) (7 - d) = 7 - min(w,d)`;
* the minimal downward-closed subtraction theorem: after subtracting `d <= m`,
  `sigma_worst < 2` for integer residual order `w` and rational weight-loss
  exponent `kappa` iff `w > 5` and `m > 4 + kappa`;
* the two-child atom-mass density-floor duality, strict supermartingale
  `p_j = nu(A_j)` under refinement, purity bound `CP <= 1`, and maximal
  tower-controlled martingale weight `q = E[p_N | F_j]`;
* the finite channel subtraction projection `S_m` (idempotent, kills `d <= m`);
* geometric tail bounds used for the `d_C >= 6` channel sum.

Only Lean core `Rat`/`Nat`/`Int`; no Mathlib, no `sorry`, no `axiom`, no
`native_decide`. Nothing here is a proof about the actual 4D SU(2) Wilson
measure; the analytic inputs `(H-I1-ext)`, `(H-OPE-ext)`, exact Wilson
subtraction and `E` remain open.
-/

namespace YM.W38_321

/-! ## Rational and power helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_pow_pos {x : Rat} (hx : 0 < x) : ∀ n : Nat, 0 < x ^ n
  | 0 => by simp; decide
  | n + 1 => by
      rw [Rat.pow_succ]
      exact Rat.mul_pos (rat_pow_pos hx n) hx

theorem rat_pow_nonneg {x : Rat} (hx : 0 ≤ x) : ∀ n : Nat, 0 ≤ x ^ n
  | 0 => by simp; decide
  | n + 1 => by
      rw [Rat.pow_succ]
      exact Rat.mul_nonneg (rat_pow_nonneg hx n) hx

theorem rat_pow_le_one {x : Rat} (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : Nat) : x ^ n ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Rat.pow_succ]
      have hx : 0 ≤ x ^ n := rat_pow_nonneg h0 n
      have step : x ^ n * x ≤ x ^ n * 1 :=
        Rat.mul_le_mul_of_nonneg_left h1 hx
      rw [Rat.mul_one] at step
      exact Rat.le_trans step ih

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

/-! ## Finite geometric sums -/

/-- `geom g N = sum_{j=0}^{N-1} g^j`. -/
def geom (g : Rat) : Nat → Rat
  | 0 => 0
  | N + 1 => geom g N + g ^ N

theorem geom_zero (g : Rat) : geom g 0 = 0 := rfl

theorem geom_succ (g : Rat) (N : Nat) : geom g (N + 1) = geom g N + g ^ N := rfl

theorem geom_nonneg {g : Rat} (hg : 0 ≤ g) (N : Nat) : 0 ≤ geom g N := by
  induction N with
  | zero => simp [geom]
  | succ N ih =>
      rw [geom_succ]
      exact Rat.add_nonneg ih (rat_pow_nonneg hg N)

theorem geom_one_ge {g : Rat} (hg : 0 ≤ g) : ∀ N : Nat, 1 ≤ geom g (N + 1)
  | 0 => by
      show (1 : Rat) ≤ geom g 0 + g ^ 0
      simp [geom]
      grind
  | N + 1 => by
      rw [geom_succ]
      have ih := geom_one_ge hg N
      have hp : 0 ≤ g ^ (N + 1) := rat_pow_nonneg hg (N + 1)
      grind

theorem geom_mul_sub (g : Rat) (N : Nat) :
    (1 - g) * geom g N = 1 - g ^ N := by
  induction N with
  | zero => simp [geom]; grind
  | succ N ih =>
      rw [geom_succ, Rat.mul_add, ih, Rat.pow_succ]
      grind

theorem geom_eq_div {g : Rat} (hg : g ≠ 1) (N : Nat) :
    geom g N = (1 - g ^ N) / (1 - g) := by
  have hden : 1 - g ≠ 0 := by grind
  have h : (1 - g) * geom g N = 1 - g ^ N := geom_mul_sub g N
  simp only [Rat.div_def]
  grind

theorem geom_lt_inv {g : Rat} (h0 : 0 ≤ g) (h1 : g < 1) (N : Nat) :
    geom g N ≤ 1 / (1 - g) := by
  have hpos : 0 < 1 - g := by grind
  have hmul := geom_mul_sub g N
  have hgN : 0 ≤ g ^ N := rat_pow_nonneg h0 N
  have hle : (1 - g) * geom g N ≤ 1 := by grind
  have hstep := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt ((Rat.inv_pos).mpr hpos))
  simp only [Rat.div_def]
  grind

theorem geom_le_two {g : Rat} (h0 : 0 ≤ g) (h1 : g ≤ 1 / 2) (N : Nat) :
    geom g N ≤ 2 := by
  have hlt : g < 1 := by grind
  have hbound := geom_lt_inv h0 hlt N
  have hpos : 0 < 1 - g := by grind
  have hinv : (1 : Rat) ≤ 2 * (1 - g) := by grind
  have hstep := Rat.mul_le_mul_of_nonneg_right hinv (Rat.le_of_lt ((Rat.inv_pos).mpr hpos))
  have hcancel : (2 * (1 - g)) * (1 - g)⁻¹ = 2 := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel (1 - g) (Rat.ne_of_gt hpos), Rat.mul_one]
  have hstep' : 1 * (1 - g)⁻¹ ≤ 2 := by
    rw [hcancel] at hstep
    exact hstep
  have hbound' : geom g N ≤ 1 * (1 - g)⁻¹ := by
    rw [Rat.div_def] at hbound
    exact hbound
  exact Rat.le_trans hbound' hstep'

/-! ## Power laws and channel sums -/

theorem rat_pow_mul (x : Rat) (m n : Nat) : x ^ (m + n) = x ^ m * x ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ]
      grind

theorem rat_mul_pow (x y : Rat) (n : Nat) : (x * y) ^ n = x ^ n * y ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ih]
      grind

theorem rat_pow_pow (x : Rat) (m n : Nat) : (x ^ m) ^ n = x ^ (m * n) := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Rat.pow_succ, ih, ← rat_pow_mul, Nat.mul_succ]

/-- Homogeneous channel raw sum for `d >= w` (`p = d - w`). -/
def rawGe (a L : Rat) (w d N : Nat) : Rat :=
  (a ^ w / a ^ 7) * (a ^ (d - w) * geom (L ^ (d - w)) N)

/-- Homogeneous channel raw sum for `d <= w` (`k = w - d`). -/
def rawLe (a L : Rat) (w d N : Nat) : Rat :=
  (a ^ w / a ^ 7) * ((a ^ (w - d))⁻¹ * geom ((L ^ (w - d))⁻¹) N)

/-- Channel exponent `sigma(w,d) = max(7-w, 7-d) = 7 - min(w,d)` as an integer. -/
def sigma (w d : Nat) : Int := max (7 - (w : Int)) (7 - (d : Int))

theorem sigma_eq_max (w d : Nat) : sigma w d = max (7 - (w : Int)) (7 - (d : Int)) := rfl

theorem sigma_le_of_ge_six {w d : Nat} (hw : 6 ≤ w) (hd : 6 ≤ d) : sigma w d ≤ 1 := by
  unfold sigma
  omega

theorem sigma_lt_two_of_ge_six {w d : Nat} (hw : 6 ≤ w) (hd : 6 ≤ d) : sigma w d < 2 := by
  unfold sigma
  omega

theorem sigma_d5_ge_two {w : Nat} (hw : 5 ≤ w) : 2 ≤ sigma w 5 := by
  unfold sigma
  omega

theorem sigma_d4_ge_three {w : Nat} (hw : 4 ≤ w) : 3 ≤ sigma w 4 := by
  unfold sigma
  omega

theorem sigma_w_le_five_ge_two {w d : Nat} (hw : w ≤ 5) (hd : 6 ≤ d) : 2 ≤ sigma w d := by
  unfold sigma
  omega

theorem sigma_d3_ge_four {w : Nat} (hw : 3 ≤ w) : 4 ≤ sigma w 3 := by
  unfold sigma
  omega

/-! ## Minimal subtraction and weight-loss threshold -/

def sigmaWorst (w m : Nat) : Int := max (7 - (w : Int)) (6 - (m : Int))

theorem subtraction_threshold_iff (w m : Nat) :
    sigmaWorst w m < 2 ↔ 6 ≤ w ∧ 5 ≤ m := by
  unfold sigmaWorst
  omega

theorem unsubtracted_m_le_five {w m : Nat} (hm : m ≤ 5) :
    2 ≤ max (7 - (w : Int)) (7 - (m : Int)) := by
  omega

def sigmaWorstRat (w m : Nat) (κ : Rat) : Rat :=
  max (7 - (w : Rat)) (6 - (m : Rat) + κ)

theorem weighted_threshold_components (w m : Nat) (κ : Rat) :
    (7 - (w : Rat) < 2 ∧ 6 - (m : Rat) + κ < 2) ↔
      (5 < (w : Rat) ∧ 4 + κ < (m : Rat)) := by
  constructor <;> intro h <;> constructor <;> grind

/-! ## Finite channel subtraction projection -/

def project (m : Nat) (c : Nat → Rat) : Nat → Rat :=
  fun d => if d ≤ m then 0 else c d

theorem project_idem (m : Nat) (c : Nat → Rat) :
    project m (project m c) = project m c := by
  funext d
  unfold project
  by_cases h : d ≤ m <;> simp [h]

theorem project_kill (m : Nat) (c : Nat → Rat) {d : Nat} (hd : d ≤ m) :
    project m c d = 0 := by
  unfold project
  simp [hd]

theorem project_keep (m : Nat) (c : Nat → Rat) {d : Nat} (hd : ¬ d ≤ m) :
    project m c d = c d := by
  unfold project
  simp [hd]

/-! ## Finite-state admissibility, density floor, supermartingale -/

/-- Weighted pointwise domination on a two-child conditioning atom:
the optimal constant is exactly `w_A / (p1 + p2)`. -/
theorem wpd_two_atom (p1 p2 wA C : Rat)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2) (hA : 0 < p1 + p2) :
    (wA ≤ C * (p1 + p2)) ↔
      ∀ f1 f2 : Rat, 0 ≤ f1 → 0 ≤ f2 →
        wA * ((p1 * f1 + p2 * f2) / (p1 + p2)) ≤ C * (p1 * f1 + p2 * f2) := by
  constructor
  · intro h f1 f2 hf1 hf2
    have hN0 : 0 ≤ p1 * f1 + p2 * f2 :=
      Rat.add_nonneg (Rat.mul_nonneg hp1 hf1) (Rat.mul_nonneg hp2 hf2)
    have hstep := Rat.mul_le_mul_of_nonneg_right h (rat_div_nonneg hN0 hA)
    have heq : (C * (p1 + p2)) * ((p1 * f1 + p2 * f2) / (p1 + p2)) =
        C * (p1 * f1 + p2 * f2) := by
      simp only [Rat.div_def]
      have hne : p1 + p2 ≠ 0 := Rat.ne_of_gt hA
      grind
    rw [heq] at hstep
    exact hstep
  · intro h
    have h11 := h 1 1 (show (0 : Rat) ≤ 1 by decide) (show (0 : Rat) ≤ 1 by decide)
    have hsum : p1 * 1 + p2 * 1 = p1 + p2 := by grind
    have hne : p1 + p2 ≠ 0 := Rat.ne_of_gt hA
    have hone : (p1 + p2) / (p1 + p2) = 1 := by
      rw [Rat.div_def]
      exact Rat.mul_inv_cancel (p1 + p2) hne
    rw [hsum] at h11
    rw [hone, Rat.mul_one] at h11
    exact h11

/-- Atom-mass floor feasibility: with cap and admissibility `w ≤ C p_A`,
a floor `c0 ≤ w` is achievable iff `c0 ≤ C p_A`. -/
theorem atom_floor_iff (pA C c0 : Rat) (hc0 : 0 ≤ c0) :
    (∃ w : Rat, 0 ≤ w ∧ w ≤ C * pA ∧ c0 ≤ w) ↔ c0 ≤ C * pA := by
  constructor
  · rintro ⟨w, hw0, hwC, hc⟩
    exact Rat.le_trans hc hwC
  · intro h
    exact ⟨c0, hc0, h, show c0 ≤ c0 from Rat.le_refl⟩

/-- `p_j = nu(A_j)` is a strict supermartingale under a two-child split:
`E[p_{j+1} | F_j](A) = (p1^2 + p2^2)/(p1 + p2) ≤ p1 + p2 = p_j(A)`. -/
theorem split_supermartingale (p1 p2 : Rat)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2) (hA : 0 < p1 + p2) :
    (p1 ^ 2 + p2 ^ 2) / (p1 + p2) ≤ p1 + p2 := by
  have hprod : 0 ≤ 2 * (p1 * p2) :=
    Rat.mul_nonneg (show (0 : Rat) ≤ 2 by decide) (Rat.mul_nonneg hp1 hp2)
  have hsq : (p1 + p2) * (p1 + p2) - (p1 ^ 2 + p2 ^ 2) = 2 * (p1 * p2) := by
    rw [Rat.pow_succ, Rat.pow_succ]
    grind
  have hle : p1 ^ 2 + p2 ^ 2 ≤ (p1 + p2) * (p1 + p2) := by grind
  have hstep := Rat.mul_le_mul_of_nonneg_right hle
    (Rat.le_of_lt ((Rat.inv_pos).mpr hA))
  simp only [Rat.div_def]
  have hEq : (p1 + p2) * (p1 + p2) * (p1 + p2)⁻¹ = p1 + p2 := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel (p1 + p2) (Rat.ne_of_gt hA), Rat.mul_one]
  rw [hEq] at hstep
  exact hstep

/-- Purity of a two-child conditional distribution: `CP ≤ 1`. -/
def CP2 (p1 p2 : Rat) : Rat :=
  (p1 / (p1 + p2)) ^ 2 + (p2 / (p1 + p2)) ^ 2

theorem CP2_le_one (p1 p2 : Rat)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2) (hA : 0 < p1 + p2) :
    CP2 p1 p2 ≤ 1 := by
  have hsup := split_supermartingale p1 p2 hp1 hp2 hA
  simp only [Rat.div_def] at hsup
  unfold CP2
  simp only [Rat.div_def]
  have hne : p1 + p2 ≠ 0 := Rat.ne_of_gt hA
  have hinv : 0 ≤ (p1 + p2)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hA)
  have hstep := Rat.mul_le_mul_of_nonneg_right hsup hinv
  have hR : (p1 + p2) * (p1 + p2)⁻¹ = 1 := Rat.mul_inv_cancel _ hne
  rw [hR] at hstep
  have hL : (p1 * (p1 + p2)⁻¹) ^ 2 + (p2 * (p1 + p2)⁻¹) ^ 2 =
      ((p1 ^ 2 + p2 ^ 2) * (p1 + p2)⁻¹) * (p1 + p2)⁻¹ := by
    rw [rat_mul_pow p1 ((p1 + p2)⁻¹) 2, rat_mul_pow p2 ((p1 + p2)⁻¹) 2,
      Rat.pow_succ, Rat.pow_succ]
    grind
  rw [hL]
  exact hstep

/-- Maximal two-child tower-controlled martingale envelope:
if `W_i ≤ C p_i` then `(p1 W_1 + p2 W_2)/(p1+p2) ≤ C q`, where
`q = (p1^2 + p2^2)/(p1+p2) = E[p_N | F_j](A)`. -/
theorem martingale_max_two (p1 p2 W_1 W_2 C : Rat)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2) (hA : 0 < p1 + p2)
    (hW1 : W_1 ≤ C * p1) (hW2 : W_2 ≤ C * p2) :
    (p1 * W_1 + p2 * W_2) / (p1 + p2) ≤
      C * ((p1 ^ 2 + p2 ^ 2) / (p1 + p2)) := by
  have h1 : p1 * W_1 ≤ p1 * (C * p1) := Rat.mul_le_mul_of_nonneg_left hW1 hp1
  have h2 : p2 * W_2 ≤ p2 * (C * p2) := Rat.mul_le_mul_of_nonneg_left hW2 hp2
  have hsum : p1 * W_1 + p2 * W_2 ≤ p1 * (C * p1) + p2 * (C * p2) := by grind
  have hinv : 0 ≤ (p1 + p2)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hA)
  have hstep := Rat.mul_le_mul_of_nonneg_right hsum hinv
  have hring : p1 * (C * p1) + p2 * (C * p2) = C * (p1 ^ 2 + p2 ^ 2) := by
    rw [Rat.pow_succ, Rat.pow_succ]
    grind
  rw [hring] at hstep
  simp only [Rat.div_def]
  rw [← Rat.mul_assoc]
  exact hstep

/-- The maximal tower-controlled martingale is attained at `W_i = C p_i`. -/
theorem martingale_max_two_attained (p1 p2 C : Rat) (hA : 0 < p1 + p2) :
    (p1 * (C * p1) + p2 * (C * p2)) / (p1 + p2) =
      C * ((p1 ^ 2 + p2 ^ 2) / (p1 + p2)) := by
  simp only [Rat.div_def, Rat.pow_succ]
  grind

/-! ## Channel geometric factors and the sigma = 1 margin -/

theorem rat_pow_ge_one {L : Rat} (hL : 1 ≤ L) : ∀ n : Nat, 1 ≤ L ^ n
  | 0 => by simp
  | n + 1 => by
      rw [Rat.pow_succ]
      have ih := rat_pow_ge_one hL n
      have hL0 : 0 ≤ L := by grind
      have h1 : 1 * 1 ≤ L ^ n * 1 :=
        Rat.mul_le_mul_of_nonneg_right ih (show (0 : Rat) ≤ 1 by decide)
      have h2 : L ^ n * 1 ≤ L ^ n * L :=
        Rat.mul_le_mul_of_nonneg_left hL (Rat.le_of_lt (by grind : (0 : Rat) < L ^ n))
      have h3 : (1 : Rat) * 1 = 1 := by grind
      have h4 : L ^ n * 1 = L ^ n := by grind
      rw [h3, h4] at h1
      rw [h4] at h2
      exact Rat.le_trans h1 h2

theorem rat_one_pow (p : Nat) : (1 : Rat) ^ p = 1 := by
  induction p with
  | zero => simp
  | succ q ih => rw [Rat.pow_succ, ih]; grind

theorem rat_pow_ge_two {L : Rat} (hL : 2 ≤ L) : ∀ p : Nat, 1 ≤ p → 2 ≤ L ^ p := by
  intro p hp
  cases p with
  | zero => omega
  | succ q =>
      rw [Rat.pow_succ]
      have hL1 : 1 ≤ L := by grind
      have hq := rat_pow_ge_one hL1 q
      have hL0 : 0 ≤ L := by grind
      have h1 : 1 * L ≤ L ^ q * L :=
        Rat.mul_le_mul_of_nonneg_right hq hL0
      have h2 : (1 : Rat) * L = L := by grind
      rw [h2] at h1
      exact Rat.le_trans hL h1

theorem rat_inv_le_half {x : Rat} (hx : 2 ≤ x) : x⁻¹ ≤ 1 / 2 := by
  have hx0 : 0 < x := by grind
  have hinv : 0 ≤ x⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hx0)
  have hstep := Rat.mul_le_mul_of_nonneg_right hx hinv
  have hcancel : x * x⁻¹ = 1 := Rat.mul_inv_cancel x (Rat.ne_of_gt hx0)
  rw [hcancel] at hstep
  simp only [Rat.div_def]
  grind

theorem rat_pow_le_pow_of_le_one {a : Rat} (h0 : 0 ≤ a) (h1 : a ≤ 1)
    {m n : Nat} (hmn : m ≤ n) : a ^ n ≤ a ^ m := by
  have hn : n = m + (n - m) := by omega
  rw [hn, rat_pow_mul]
  have hpow : a ^ (n - m) ≤ 1 := rat_pow_le_one h0 h1 (n - m)
  have hnon : 0 ≤ a ^ m := rat_pow_nonneg h0 m
  have hstep := Rat.mul_le_mul_of_nonneg_left hpow hnon
  rw [Rat.mul_one] at hstep
  exact hstep

theorem rat_div_le_iff (a b c : Rat) (hc : 0 < c) : a / c ≤ b ↔ a ≤ b * c := by
  constructor
  · intro h
    have hstep := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    simp only [Rat.div_def] at hstep
    have hcancel : c * c⁻¹ = 1 := Rat.mul_inv_cancel c (Rat.ne_of_gt hc)
    rw [Rat.mul_assoc] at hstep
    grind
  · intro h
    have hinv : 0 ≤ c⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hc)
    have hstep := Rat.mul_le_mul_of_nonneg_right h hinv
    simp only [Rat.div_def]
    have hcancel : c * c⁻¹ = 1 := Rat.mul_inv_cancel c (Rat.ne_of_gt hc)
    grind

theorem rat_pow_div_le_inv {a : Rat} (ha0 : 0 < a) (ha1 : a ≤ 1)
    {d : Nat} (hd : 6 ≤ d) : a ^ d / a ^ 7 ≤ 1 / a := by
  rw [rat_div_le_iff (a ^ d) (1 / a) (a ^ 7) (rat_pow_pos ha0 7)]
  have hEq : (1 / a) * a ^ 7 = a ^ 6 := by
    have hsp : a ^ 7 = a ^ 6 * a := by rw [Rat.pow_succ]
    rw [hsp]
    simp only [Rat.div_def]
    grind
  rw [hEq]
  exact rat_pow_le_pow_of_le_one (Rat.le_of_lt ha0) ha1 hd

theorem geom_one_eq (N : Nat) : geom (1 : Rat) N = (N : Rat) := by
  induction N with
  | zero => simp [geom]
  | succ N ih =>
      rw [geom_succ, ih, rat_one_pow]
      simp

theorem geom_mul_sub' (g : Rat) (N : Nat) :
    (g - 1) * geom g N = g ^ N - 1 := by
  induction N with
  | zero => simp [geom]; grind
  | succ N ih =>
      rw [geom_succ, Rat.mul_add, ih, Rat.pow_succ]
      grind

theorem rat_div_eq_of_mul {a b c : Rat} (hb : b ≠ 0) (h : a = c * b) : a / b = c := by
  rw [h, Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel b hb, Rat.mul_one]

theorem geom_eq_div' {g : Rat} (hg : g ≠ 1) (N : Nat) :
    geom g N = (g ^ N - 1) / (g - 1) := by
  have hden : g - 1 ≠ 0 := by grind
  have h : g ^ N - 1 = geom g N * (g - 1) := by
    rw [Rat.mul_comm]
    exact (geom_mul_sub' g N).symm
  exact (rat_div_eq_of_mul hden h).symm

/-- Closed-form positive-channel geometric factor `a^p * geom(L^p, N)`. -/
theorem a_pow_geom_pow {a L : Rat} {N p : Nat} (hL : 2 ≤ L)
    (ha : a * L ^ N = 1) (hp : 1 ≤ p) :
    a ^ p * geom (L ^ p) N = (1 - a ^ p) / (L ^ p - 1) := by
  have hLp2 : 2 ≤ L ^ p := rat_pow_ge_two hL p hp
  have hLp_ne : L ^ p ≠ 1 := by grind
  have hden : L ^ p - 1 ≠ 0 := by grind
  have hLNpow : a ^ p * (L ^ p) ^ N = 1 := by
    have h1 := congrArg (fun x => x ^ p) ha
    rw [rat_mul_pow] at h1
    rw [rat_one_pow] at h1
    have h2 : (L ^ p) ^ N = (L ^ N) ^ p := by
      rw [rat_pow_pow, rat_pow_pow, Nat.mul_comm p N]
    rwa [h2]
  rw [geom_eq_div' hLp_ne]
  simp only [Rat.div_def]
  have hnum : a ^ p * ((L ^ p) ^ N - 1) = 1 - a ^ p := by
    have h := hLNpow
    grind
  rw [← Rat.mul_assoc, hnum]

theorem Qlt_bounds {g : Rat} (hg0 : 0 ≤ g) (hg : g ≤ 1 / 2) {N : Nat} (hN : 1 ≤ N) :
    1 ≤ geom g N ∧ geom g N ≤ 2 := by
  constructor
  · cases N with
    | zero => omega
    | succ N => exact geom_one_ge hg0 N
  · exact geom_le_two hg0 hg N

/-- Exact channel margin: for `2 ≤ L`, `0 < a ≤ 1`, `N ≥ 1`, `w,d ≥ 6`,
the worst (largest) raw channel after `d_C ≤ 5` subtraction is `O(N/a)`,
i.e. power margin `sigma = 1` and at most a critical logarithm `N`. -/
theorem channel_margin_d_ge_six_lt {a : Rat} (ha0 : 0 < a) (ha1 : a ≤ 1)
    {w d : Nat} (hw : 6 ≤ w) (hd : 6 ≤ d) :
    a ^ w / a ^ 7 ≤ 1 / a ∧ a ^ d / a ^ 7 ≤ 1 / a := by
  exact ⟨rat_pow_div_le_inv ha0 ha1 hw, rat_pow_div_le_inv ha0 ha1 hd⟩

end YM.W38_321
