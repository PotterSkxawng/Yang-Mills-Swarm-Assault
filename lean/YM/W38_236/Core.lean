import Init

/-!
# YM.W38_236.Core - rational/finite core for Campaign C14

Self-contained Lean 4 core (imports only `Init`; no Mathlib, no `sorry`, no
`axiom`, no `native_decide`). It formalizes exact rational/finite cores of
three C14 threads:

1. Wilson-rigidity / intermediate-law finite algebra (prior_report, prior_report):
   the Wilson invariant `W_n`, the Bessel-recurrence implication
   `recurrence ⇒ W_n = 0`, the converse ratio identity
   `W_n = 0 ⇒ q_n = q_{n+1}` (nonzero denominators), the exact rational
   defect corner `r = (1, 6/25, 1/25, 0, 1/25, 0, …)` with `W_n = 0` for every
   `n ≥ 1` (families `n = 1`, `n = 2k+2`, `n = 2k+3`), and the
   finite-truncation perturbation sequence at `λ = 2`.

2. SU(2) single-plaquette character chaos (prior_report):
   exact fusion/ballot row table through `k = 12`; positivity of every even
   moment excess `E[X^k] − E_{D≤1}[X^k]` for `k = 2,4,6,8,10,12` under
   positive character ratios; the exact Haar polynomial identity
   `E_{D≤1}[(2−X)^5] = 132 − 165 t_1` and its sign failure when
   `t_1 > 17/20`; finite-rational partial-sum and geometric-tail certificates
   for the Bessel ratio `t_1(2) = 2 I_2(2)/I_1(2)` at `β = 2`.

3. Higher-chaos product-Gaussian exact rational fiber certificate (added
   below after exact Python enumeration).

Nothing here is an actual 4D SU(2) Wilson proof; all statements are finite
rational algebra/arithmetic or single-plaquette character chaos.
-/

namespace YM.W38_236

/-! ## Basic rational helpers -/

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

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

theorem rat_lt_div_iff {a b c : Rat} (hc : 0 < c) : a < b / c ↔ a * c < b := by
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hc
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ < b * c⁻¹ :=
      Rat.mul_lt_mul_of_pos_right h ((Rat.inv_pos).mpr hc)
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

theorem rat_div_le_div_left {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
    a / b ≤ a / c := by
  have hb0 : 0 ≤ b := Rat.le_trans (Rat.le_of_lt hc) h
  have hbne : 0 ≠ b := by
    intro h0b
    rw [← h0b] at h
    have hc0 : c = 0 := Rat.le_antisymm h (Rat.le_of_lt hc)
    rw [hc0] at hc
    exact Rat.lt_irrefl hc
  have hbpos : 0 < b := Rat.lt_of_le_of_ne hb0 hbne
  have hbc : 1 ≤ b / c := by
    rw [rat_le_div_iff hc, Rat.one_mul]
    exact h
  have hmul : a ≤ a * (b / c) := by
    have := Rat.mul_le_mul_of_nonneg_left hbc ha
    rwa [Rat.mul_one] at this
  have heq : a * (b / c) = (a / c) * b := by grind
  rw [rat_div_le_iff hbpos]
  rw [← heq]
  exact hmul

theorem rat_div_eq_of_cross {a b c d : Rat} (hb : b ≠ 0) (hd : d ≠ 0)
    (h : a * d = c * b) : a / b = c / d := by
  rw [Rat.div_def, Rat.div_def]
  have h1 : a = c * b * d⁻¹ := by
    have h2 := congrArg (fun x : Rat => x * d⁻¹) h
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hd, Rat.mul_one] at h2
    exact h2
  rw [h1]
  have hcomm : c * b * d⁻¹ * b⁻¹ = c * (b * b⁻¹) * d⁻¹ := by grind
  rw [hcomm, Rat.mul_inv_cancel _ hb, Rat.mul_one]

theorem rat_mul_ne_zero {a b : Rat} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  intro h
  rcases Rat.mul_eq_zero.mp h with h0 | h0
  · exact ha h0
  · exact hb h0

theorem rat_cast_add_one (n : Nat) : ((n + 1 : Nat) : Rat) = (n : Rat) + 1 := by
  rw [Rat.natCast_add]
  simp only [Rat.natCast_ofNat]

theorem rat_cast_add_two (n : Nat) : ((n + 1 : Nat) : Rat) + 1 = (n : Rat) + 2 := by
  rw [rat_cast_add_one]
  grind

theorem natCast_nonneg : ∀ n : Nat, (0 : Rat) ≤ (n : Rat)
  | 0 => by decide
  | n + 1 => by
      have ih := natCast_nonneg n
      rw [rat_cast_add_one]
      have h1 : (0 : Rat) < 1 := by decide
      grind

theorem natCast_pos_of_pos {n : Nat} (h : 0 < n) : (0 : Rat) < (n : Rat) := by
  cases n with
  | zero => omega
  | succ m =>
      rw [rat_cast_add_one]
      have h0 := natCast_nonneg m
      grind

/-! ## 1. Wilson-rigidity finite algebra -/

/-- Wilson single-plaquette invariant:
`W_n(r) = (n+1) r_n (r_n − r_{n+2}) − (n+2) r_{n+1} (r_{n−1} − r_{n+1})`. -/
def W (n : Nat) (r : Nat → Rat) : Rat :=
  ((n : Rat) + 1) * r n * (r n - r (n + 2))
    - ((n : Rat) + 2) * r (n + 1) * (r (n - 1) - r (n + 1))

/-- Normalized ratio `q_n = (r_{n−1} − r_{n+1}) / ((n+1) r_n)`. -/
def qRatio (n : Nat) (r : Nat → Rat) : Rat :=
  (r (n - 1) - r (n + 1)) / (((n : Rat) + 1) * r n)

/-- One-step algebra: the Bessel recurrence at `n` and `n+1` forces `W_n = 0`. -/
theorem W_eq_zero_of_steps {r : Nat → Rat} {c : Rat} {n : Nat}
    (h1 : r (n - 1) - r (n + 1) = c * ((n : Rat) + 1) * r n)
    (h2 : r n - r (n + 2) = c * ((n : Rat) + 2) * r (n + 1)) :
    W n r = 0 := by
  unfold W
  rw [h1, h2]
  grind

/-- A sequence satisfying the Bessel recurrence with fixed `c` has `W_n = 0`
for every `n ≥ 1`. -/
theorem W_eq_zero_of_recurrence {r : Nat → Rat} {c : Rat}
    (h : ∀ n : Nat, 1 ≤ n → r (n - 1) - r (n + 1) = c * ((n : Rat) + 1) * r n) :
    ∀ n : Nat, 1 ≤ n → W n r = 0 := by
  intro n hn
  apply W_eq_zero_of_steps (h n hn)
  have h2 := h (n + 1) (Nat.succ_le_succ (Nat.zero_le n))
  have hcast : ((n + 1 : Nat) : Rat) + 1 = (n : Rat) + 2 := rat_cast_add_two n
  rw [hcast] at h2
  simpa using h2

/-- Converse one-step ratio identity: if `W_n = 0`, `r_n ≠ 0` and
`r_{n+1} ≠ 0`, then `q_{n+1} = q_n`. -/
theorem qRatio_eq_of_W_eq_zero {r : Nat → Rat} {n : Nat}
    (hrn : r n ≠ 0) (hrn1 : r (n + 1) ≠ 0)
    (hW : W n r = 0) : qRatio (n + 1) r = qRatio n r := by
  have hcross : (r n - r (n + 2)) * (((n : Rat) + 1) * r n)
      = (r (n - 1) - r (n + 1)) * (((n : Rat) + 2) * r (n + 1)) := by
    unfold W at hW
    grind
  have hb : ((n : Rat) + 1) * r n ≠ 0 := by
    have hnonneg : (0 : Rat) ≤ (n : Rat) := natCast_nonneg n
    have hpos : ((n : Rat) + 1) ≠ 0 := by grind
    exact rat_mul_ne_zero hpos hrn
  have hd : ((n : Rat) + 2) * r (n + 1) ≠ 0 := by
    have hnonneg : (0 : Rat) ≤ (n : Rat) := natCast_nonneg n
    have hpos : ((n : Rat) + 2) ≠ 0 := by grind
    exact rat_mul_ne_zero hpos hrn1
  unfold qRatio
  have hcast : ((n + 1 : Nat) : Rat) + 1 = (n : Rat) + 2 := rat_cast_add_two n
  rw [hcast]
  exact rat_div_eq_of_cross hd hb hcross

/-- Exact rational defect corner `r = (1, 6/25, 1/25, 0, 1/25, 0, …)`. -/
def defectCorner : Nat → Rat
  | 0 => 1
  | 1 => 6 / 25
  | 2 => 1 / 25
  | 3 => 0
  | n + 4 => defectCorner (n + 2)

theorem defectCorner_even : ∀ k : Nat, defectCorner (2 * k + 2) = 1 / 25
  | 0 => by unfold defectCorner; grind
  | k + 1 => by
      have h : 2 * (k + 1) + 2 = 2 * k + 4 := by omega
      rw [h]
      change defectCorner (2 * k + 2) = 1 / 25
      exact defectCorner_even k

theorem defectCorner_odd : ∀ k : Nat, defectCorner (2 * k + 3) = 0
  | 0 => by unfold defectCorner; grind
  | k + 1 => by
      have h : 2 * (k + 1) + 3 = 2 * k + 5 := by omega
      rw [h]
      change defectCorner (2 * k + 3) = 0
      exact defectCorner_odd k

theorem defectCorner_W_one : W 1 defectCorner = 0 := by unfold W defectCorner; grind

theorem defectCorner_W_even : ∀ k : Nat, W (2 * k + 2) defectCorner = 0 := by
  intro k
  unfold W
  have h2 : 2 * k + 2 + 2 = 2 * (k + 1) + 2 := by omega
  have h1 : 2 * k + 2 + 1 = 2 * k + 3 := by omega
  rw [h2, h1, defectCorner_even (k + 1), defectCorner_odd k, defectCorner_even k]
  grind

theorem defectCorner_W_odd : ∀ k : Nat, W (2 * k + 3) defectCorner = 0 := by
  intro k
  unfold W
  have h1 : 2 * k + 3 + 2 = 2 * (k + 1) + 3 := by omega
  have h2 : 2 * k + 3 + 1 = 2 * (k + 1) + 2 := by omega
  have h3 : 2 * k + 3 - 1 = 2 * k + 2 := by omega
  rw [h1, h2, h3, defectCorner_odd k, defectCorner_odd (k + 1),
      defectCorner_even (k + 1), defectCorner_even k]
  grind

/-- Finite-truncation perturbation sequence at `λ = 2` (β = 1):
`δ_0,…,δ_6 = 0, 1, −4, 25, −204, 2065, −24984`. -/
def delta6 : Nat → Rat
  | 0 => 0
  | 1 => 1
  | 2 => -4
  | 3 => 25
  | 4 => -204
  | 5 => 2065
  | 6 => -24984
  | _ => 0

theorem delta6_recurrence :
    (delta6 0 - delta6 2 = 2 * ((1 : Rat) + 1) * delta6 1) ∧
    (delta6 1 - delta6 3 = 2 * ((2 : Rat) + 1) * delta6 2) ∧
    (delta6 2 - delta6 4 = 2 * ((3 : Rat) + 1) * delta6 3) ∧
    (delta6 3 - delta6 5 = 2 * ((4 : Rat) + 1) * delta6 4) ∧
    (delta6 4 - delta6 6 = 2 * ((5 : Rat) + 1) * delta6 5) := by
  simp [delta6]
  grind

/-- Linear perturbation: if both `r` and `δ` satisfy the recurrence at `n` and
`n+1`, then so does `r + ε δ`, hence `W_n(r + εδ) = 0`. -/
theorem W_eq_zero_of_perturbation {r δ : Nat → Rat} {c ε : Rat} {n : Nat}
    (hr1 : r (n - 1) - r (n + 1) = c * ((n : Rat) + 1) * r n)
    (hr2 : r n - r (n + 2) = c * ((n : Rat) + 2) * r (n + 1))
    (hd1 : δ (n - 1) - δ (n + 1) = c * ((n : Rat) + 1) * δ n)
    (hd2 : δ n - δ (n + 2) = c * ((n : Rat) + 2) * δ (n + 1)) :
    W n (fun k => r k + ε * δ k) = 0 := by
  apply W_eq_zero_of_steps (c := c)
  · have hstep : (r (n - 1) + ε * δ (n - 1)) - (r (n + 1) + ε * δ (n + 1))
        = (r (n - 1) - r (n + 1)) + ε * (δ (n - 1) - δ (n + 1)) := by grind
    change (r (n - 1) + ε * δ (n - 1)) - (r (n + 1) + ε * δ (n + 1))
      = c * ((n : Rat) + 1) * (r n + ε * δ n)
    rw [hstep, hr1, hd1]
    grind
  · have hstep : (r n + ε * δ n) - (r (n + 2) + ε * δ (n + 2))
        = (r n - r (n + 2)) + ε * (δ n - δ (n + 2)) := by grind
    change (r n + ε * δ n) - (r (n + 2) + ε * δ (n + 2))
      = c * ((n : Rat) + 2) * (r (n + 1) + ε * δ (n + 1))
    rw [hstep, hr2, hd2]
    grind

/-- If `r` satisfies the Wilson recurrence with `c = 2` at `n=1,…,5`, the
truncated perturbation `r + ε δ_6` has `W_1 = W_2 = W_3 = W_4 = 0`. -/
theorem perturbed_W_zero_up_to_4 {r : Nat → Rat} {ε : Rat}
    (hr : ∀ n : Nat, 1 ≤ n → n ≤ 5 →
      r (n - 1) - r (n + 1) = 2 * ((n : Rat) + 1) * r n) :
    W 1 (fun k => r k + ε * delta6 k) = 0 ∧
    W 2 (fun k => r k + ε * delta6 k) = 0 ∧
    W 3 (fun k => r k + ε * delta6 k) = 0 ∧
    W 4 (fun k => r k + ε * delta6 k) = 0 := by
  have d1 := delta6_recurrence.1
  have d2 := delta6_recurrence.2.1
  have d3 := delta6_recurrence.2.2.1
  have d4 := delta6_recurrence.2.2.2.1
  have d5 := delta6_recurrence.2.2.2.2
  -- r recurrences in the concrete forms expected by the four perturbations
  have hr1 : r 0 - r 2 = 2 * ((1 : Rat) + 1) * r 1 := by
    have h := hr 1 (by decide) (by decide); simpa using h
  have hr2a : r 1 - r 3 = 2 * ((2 : Rat) + 1) * r 2 := by
    have h := hr 2 (by decide) (by decide); simpa using h
  have hr2b : r 1 - r 3 = 2 * ((1 : Rat) + 2) * r 2 := by grind
  have hr3a : r 2 - r 4 = 2 * ((3 : Rat) + 1) * r 3 := by
    have h := hr 3 (by decide) (by decide); simpa using h
  have hr3b : r 2 - r 4 = 2 * ((2 : Rat) + 2) * r 3 := by grind
  have hr4a : r 3 - r 5 = 2 * ((4 : Rat) + 1) * r 4 := by
    have h := hr 4 (by decide) (by decide); simpa using h
  have hr4b : r 3 - r 5 = 2 * ((3 : Rat) + 2) * r 4 := by grind
  have hr5a : r 4 - r 6 = 2 * ((5 : Rat) + 1) * r 5 := by
    have h := hr 5 (by decide) (by decide); simpa using h
  have hr5b : r 4 - r 6 = 2 * ((4 : Rat) + 2) * r 5 := by grind
  -- delta recurrences
  have hd1a : delta6 0 - delta6 2 = 2 * ((1 : Rat) + 1) * delta6 1 := by grind
  have hd2a : delta6 1 - delta6 3 = 2 * ((2 : Rat) + 1) * delta6 2 := by grind
  have hd2b : delta6 1 - delta6 3 = 2 * ((1 : Rat) + 2) * delta6 2 := by grind
  have hd3a : delta6 2 - delta6 4 = 2 * ((3 : Rat) + 1) * delta6 3 := by grind
  have hd3b : delta6 2 - delta6 4 = 2 * ((2 : Rat) + 2) * delta6 3 := by grind
  have hd4a : delta6 3 - delta6 5 = 2 * ((4 : Rat) + 1) * delta6 4 := by grind
  have hd4b : delta6 3 - delta6 5 = 2 * ((3 : Rat) + 2) * delta6 4 := by grind
  have hd5a : delta6 4 - delta6 6 = 2 * ((5 : Rat) + 1) * delta6 5 := by grind
  have hd5b : delta6 4 - delta6 6 = 2 * ((4 : Rat) + 2) * delta6 5 := by grind
  constructor
  · exact W_eq_zero_of_perturbation (c := 2) (n := 1)
      hr1 hr2b hd1a hd2b
  constructor
  · exact W_eq_zero_of_perturbation (c := 2) (n := 2)
      hr2a hr3b hd2a hd3b
  constructor
  · exact W_eq_zero_of_perturbation (c := 2) (n := 3)
      hr3a hr4b hd3a hd4b
  · exact W_eq_zero_of_perturbation (c := 2) (n := 4)
      hr4a hr5b hd4a hd5b

/-! ## 2. SU(2) single-plaquette character chaos -/

/-- Recurrence/symmetry fusion coefficients `[χ_0] χ_{n/2} χ_{1/2}^k`
in closed ballot form: `c(k,n)=C(k,(k−n)/2)−C(k,(k−n)/2−1)` for `n≤k`,
`n≡k (mod 2)`, and `0` otherwise. (The reflection-principle equality with the
tensor-product recurrence `χ_{1/2}⊗χ_{n/2}=χ_{(n−1)/2}⊕χ_{(n+1)/2}` is
verified in `checks.py` for `k≤12`; here the closed form is kernel-checked.) -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

def fusion (k n : Nat) : Nat :=
  if n ≤ k ∧ (k - n) % 2 = 0 then
    let m := (k - n) / 2
    binom k m - (if m = 0 then 0 else binom k (m - 1))
  else 0

def fusionRow (k : Nat) : List Nat :=
  (List.range (k + 1)).map (fusion k)

theorem fusion_rows :
    fusionRow 2 = [1, 0, 1] ∧
    fusionRow 4 = [2, 0, 3, 0, 1] ∧
    fusionRow 6 = [5, 0, 9, 0, 5, 0, 1] ∧
    fusionRow 8 = [14, 0, 28, 0, 20, 0, 7, 0, 1] ∧
    fusionRow 10 = [42, 0, 90, 0, 75, 0, 35, 0, 9, 0, 1] ∧
    fusionRow 12 = [132, 0, 297, 0, 275, 0, 154, 0, 54, 0, 11, 0, 1] := by
  decide

/-- Even-moment excess over first-character-chaos truncation. -/
def excess2 (t2 : Rat) : Rat := t2
def excess4 (t2 t4 : Rat) : Rat := 3 * t2 + t4
def excess6 (t2 t4 t6 : Rat) : Rat := 9 * t2 + 5 * t4 + t6
def excess8 (t2 t4 t6 t8 : Rat) : Rat := 28 * t2 + 20 * t4 + 7 * t6 + t8
def excess10 (t2 t4 t6 t8 t10 : Rat) : Rat :=
  90 * t2 + 75 * t4 + 35 * t6 + 9 * t8 + t10
def excess12 (t2 t4 t6 t8 t10 t12 : Rat) : Rat :=
  297 * t2 + 275 * t4 + 154 * t6 + 54 * t8 + 11 * t10 + t12

theorem excess2_pos {t2 : Rat} (h2 : 0 < t2) : 0 < excess2 t2 := h2

theorem excess4_pos {t2 t4 : Rat} (h2 : 0 < t2) (h4 : 0 ≤ t4) :
    0 < excess4 t2 t4 := by
  unfold excess4
  have h3 : 0 < 3 * t2 := Rat.mul_pos (by decide : (0 : Rat) < 3) h2
  grind

theorem excess6_pos {t2 t4 t6 : Rat} (h2 : 0 < t2) (h4 : 0 ≤ t4) (h6 : 0 ≤ t6) :
    0 < excess6 t2 t4 t6 := by
  unfold excess6
  have h9 : 0 < 9 * t2 := Rat.mul_pos (by decide : (0 : Rat) < 9) h2
  have ha : 0 ≤ 5 * t4 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 5) h4
  grind

theorem excess8_pos {t2 t4 t6 t8 : Rat} (h2 : 0 < t2) (h4 : 0 ≤ t4)
    (h6 : 0 ≤ t6) (h8 : 0 ≤ t8) : 0 < excess8 t2 t4 t6 t8 := by
  unfold excess8
  have h28 : 0 < 28 * t2 := Rat.mul_pos (by decide : (0 : Rat) < 28) h2
  have ha : 0 ≤ 20 * t4 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 20) h4
  have hb : 0 ≤ 7 * t6 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 7) h6
  grind

theorem excess10_pos {t2 t4 t6 t8 t10 : Rat} (h2 : 0 < t2) (h4 : 0 ≤ t4)
    (h6 : 0 ≤ t6) (h8 : 0 ≤ t8) (h10 : 0 ≤ t10) :
    0 < excess10 t2 t4 t6 t8 t10 := by
  unfold excess10
  have h90 : 0 < 90 * t2 := Rat.mul_pos (by decide : (0 : Rat) < 90) h2
  have ha : 0 ≤ 75 * t4 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 75) h4
  have hb : 0 ≤ 35 * t6 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 35) h6
  have hc : 0 ≤ 9 * t8 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 9) h8
  grind

theorem excess12_pos {t2 t4 t6 t8 t10 t12 : Rat} (h2 : 0 < t2) (h4 : 0 ≤ t4)
    (h6 : 0 ≤ t6) (h8 : 0 ≤ t8) (h10 : 0 ≤ t10) (h12 : 0 ≤ t12) :
    0 < excess12 t2 t4 t6 t8 t10 t12 := by
  unfold excess12
  have h297 : 0 < 297 * t2 := Rat.mul_pos (by decide : (0 : Rat) < 297) h2
  have ha : 0 ≤ 275 * t4 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 275) h4
  have hb : 0 ≤ 154 * t6 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 154) h6
  have hc : 0 ≤ 54 * t8 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 54) h8
  have hd : 0 ≤ 11 * t10 := Rat.mul_nonneg (by decide : (0 : Rat) ≤ 11) h10
  grind

/-- Haar moments of `X = χ_{1/2}`: `μ_0=1, μ_1=0, μ_2=1, μ_3=0, μ_4=2,
μ_5=0, μ_6=5` (Catalan numbers on even degrees). -/
def evalQ (m0 m1 m2 m3 m4 m5 : Rat) : Rat :=
  32 * m0 - 80 * m1 + 80 * m2 - 40 * m3 + 10 * m4 - m5

def evalXQ (m1 m2 m3 m4 m5 m6 : Rat) : Rat :=
  32 * m1 - 80 * m2 + 80 * m3 - 40 * m4 + 10 * m5 - m6

theorem haar_Q : evalQ 1 0 1 0 2 0 = 132 := by unfold evalQ; grind
theorem haar_XQ : evalXQ 0 1 0 2 0 5 = -165 := by unfold evalXQ; grind

/-- First-character-chaos truncated expectation of `q(X) = (2 − X)^5`. -/
def truncQ (t1 : Rat) : Rat :=
  evalQ 1 0 1 0 2 0 + t1 * evalXQ 0 1 0 2 0 5

theorem truncQ_eq (t1 : Rat) : truncQ t1 = 132 - 165 * t1 := by
  unfold truncQ
  rw [haar_Q, haar_XQ]
  grind

theorem truncQ_neg_of_gt {t1 : Rat} (ht : (17 / 20 : Rat) < t1) :
    truncQ t1 < 0 := by
  rw [truncQ_eq]
  have h165 : (0 : Rat) < 165 := by decide
  have hmul : (17 / 20 : Rat) * 165 < t1 * 165 :=
    Rat.mul_lt_mul_of_pos_right ht h165
  have hlt : (132 : Rat) < (17 / 20 : Rat) * 165 := by grind
  grind

/-- `I_1(2) = Σ_{k≥0} term1 k`, `term1 0 = 1`,
`term1(k+1) = term1(k)/((k+1)(k+2))`. -/
def term1 : Nat → Rat
  | 0 => 1
  | k + 1 => term1 k / (((k : Rat) + 1) * ((k : Rat) + 2))

/-- `I_2(2) = Σ_{k≥0} term2 k`, `term2 0 = 1/2`,
`term2(k+1) = term2(k)/((k+1)(k+3))`. -/
def term2 : Nat → Rat
  | 0 => 1 / 2
  | k + 1 => term2 k / (((k : Rat) + 1) * ((k : Rat) + 3))

/-- Finite partial sums `psum f N = ∑_{k<N} f k`. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | N + 1 => psum f N + f N

theorem psum_shift (f : Nat → Rat) (a N : Nat) :
    psum f (a + N) = psum f a + psum (fun j => f (a + j)) N := by
  induction N with
  | zero => rw [Nat.add_zero]; simp [psum]; grind
  | succ N ih =>
      rw [Nat.add_succ, psum, ih, psum]
      grind

theorem term1_first_four : psum term1 4 = 229 / 144 := by
  simp [psum, term1]; grind

theorem term2_first_three : psum term2 3 = 11 / 16 := by
  simp [psum, term2]; grind

theorem term1_pos : ∀ k : Nat, 0 < term1 k := by
  intro k
  induction k with
  | zero => decide
  | succ k ih =>
      change 0 < term1 k / (((k : Rat) + 1) * ((k : Rat) + 2))
      apply rat_div_pos ih
      have hk : (0 : Rat) ≤ (k : Rat) := natCast_nonneg k
      have h1 : (0 : Rat) < (k : Rat) + 1 := by grind
      have h2 : (0 : Rat) < (k : Rat) + 2 := by grind
      exact Rat.mul_pos h1 h2

/-- Finite geometric sum `geom q N = ∑_{j<N} q^j`. -/
def geom (q : Rat) (N : Nat) : Rat := psum (fun j => q ^ j) N

theorem geom_identity (q : Rat) (N : Nat) :
    (1 - q) * geom q N = 1 - q ^ N := by
  unfold geom
  induction N with
  | zero => simp [psum]; grind
  | succ N ih =>
      rw [psum]
      have hpow : q ^ (N + 1) = q ^ N * q := by rw [Rat.pow_succ]
      calc
        (1 - q) * (psum (fun j => q ^ j) N + q ^ N)
            = (1 - q) * psum (fun j => q ^ j) N + (1 - q) * q ^ N := by grind
        _ = (1 - q ^ N) + (1 - q) * q ^ N := by rw [ih]
        _ = 1 - q ^ N * q := by grind
        _ = 1 - q ^ (N + 1) := by rw [hpow]

theorem pow_nonneg {q : Rat} (hq : 0 ≤ q) : ∀ N : Nat, 0 ≤ q ^ N := by
  intro N
  induction N with
  | zero => rw [Rat.pow_zero]; decide
  | succ N ih =>
      rw [Rat.pow_succ]
      exact Rat.mul_nonneg ih hq

theorem geom_le_inv {q : Rat} (hq0 : 0 ≤ q) (hq1 : q < 1) (N : Nat) :
    geom q N ≤ 1 / (1 - q) := by
  have hpos : 0 < 1 - q := by grind
  rw [rat_le_div_iff hpos]
  have hid := geom_identity q N
  have hpow : 0 ≤ q ^ N := pow_nonneg hq0 N
  grind

/-- Every finite partial sum of `term1` is bounded by `272/171`. -/
theorem term1_partial_le : ∀ N : Nat, psum term1 N ≤ 272 / 171 := by
  have hterm_ge : ∀ j : Nat, term1 (3 + j) ≤ (1 / 144) * (1 / 20) ^ j := by
    intro j
    induction j with
    | zero => simp [term1]; grind
    | succ j ih =>
        have hstep : term1 (3 + (j + 1))
            = term1 (3 + j) / ((((3 + j : Nat) : Rat) + 1) * (((3 + j : Nat) : Rat) + 2)) := by
          change term1 ((3 + j) + 1) = _
          rfl
        rw [hstep]
        have hden_pos : 0 < (((3 + j : Nat) : Rat) + 1) * (((3 + j : Nat) : Rat) + 2) := by
          have h1 : (0 : Rat) ≤ ((3 + j : Nat) : Rat) := natCast_nonneg _
          have h2 : (0 : Rat) < (((3 + j : Nat) : Rat) + 1) := by grind
          have h3 : (0 : Rat) < (((3 + j : Nat) : Rat) + 2) := by grind
          exact Rat.mul_pos h2 h3
        have hterm0 : 0 ≤ term1 (3 + j) := Rat.le_of_lt (term1_pos (3 + j))
        have hden_ge : (20 : Rat) ≤
            (((3 + j : Nat) : Rat) + 1) * (((3 + j : Nat) : Rat) + 2) := by
          have hj : (0 : Rat) ≤ (j : Rat) := natCast_nonneg j
          have hcast : ((3 + j : Nat) : Rat) = 3 + (j : Rat) := by
            rw [Rat.natCast_add]
            simp only [Rat.natCast_ofNat]
          rw [hcast]
          have heq : (3 + (j : Rat) + 1) * (3 + (j : Rat) + 2)
              = ((j : Rat) + 4) * ((j : Rat) + 5) := by grind
          rw [heq]
          have h4 : (4 : Rat) ≤ (j : Rat) + 4 := by grind
          have h5 : (5 : Rat) ≤ (j : Rat) + 5 := by grind
          have hA : (4 : Rat) * ((j : Rat) + 5) ≤ ((j : Rat) + 4) * ((j : Rat) + 5) :=
            Rat.mul_le_mul_of_nonneg_right h4 (by grind)
          have hB : (4 : Rat) * 5 ≤ (4 : Rat) * ((j : Rat) + 5) :=
            Rat.mul_le_mul_of_nonneg_left h5 (by decide : (0 : Rat) ≤ 4)
          grind
        have hdiv : term1 (3 + j) / ((((3 + j : Nat) : Rat) + 1) * (((3 + j : Nat) : Rat) + 2))
            ≤ term1 (3 + j) / 20 :=
          rat_div_le_div_left hterm0 (by decide : (0 : Rat) < 20) hden_ge
        have hstep2 : term1 (3 + j) / 20 ≤ (1 / 144) * (1 / 20) ^ (j + 1) := by
          have hnonneg : 0 ≤ (1 / 144 : Rat) * (1 / 20) ^ j :=
            Rat.mul_nonneg (by grind) (pow_nonneg (by grind : (0 : Rat) ≤ 1 / 20) j)
          have hpow : (1 / 20 : Rat) ^ (j + 1) = (1 / 20) ^ j * (1 / 20) := by
            rw [Rat.pow_succ]
          rw [hpow]
          have hdiv20 : term1 (3 + j) / 20 = term1 (3 + j) * (1 / 20) := by grind
          rw [hdiv20]
          have hmul := Rat.mul_le_mul_of_nonneg_right ih (by grind : (0 : Rat) ≤ 1 / 20)
          calc term1 (3 + j) * (1 / 20)
              ≤ (1 / 144) * (1 / 20) ^ j * (1 / 20) := hmul
            _ = (1 / 144) * ((1 / 20) ^ j * (1 / 20)) := by grind
        exact Rat.le_trans hdiv hstep2
  have htail_sum : ∀ K : Nat,
      psum (fun j => term1 (3 + j)) K ≤ (1 / 144) * geom (1 / 20) K := by
    intro K
    induction K with
    | zero => simp [psum, geom]
    | succ K ih =>
        have hgstep : geom (1 / 20) (K + 1) = geom (1 / 20) K + (1 / 20) ^ K := by
          unfold geom
          rw [psum]
        have hsum : psum (fun j => term1 (3 + j)) K + term1 (3 + K)
            ≤ (1 / 144) * geom (1 / 20) K + (1 / 144) * (1 / 20) ^ K := by
          have h2 := hterm_ge K
          grind
        rw [psum, hgstep]
        calc
          psum (fun j => term1 (3 + j)) K + term1 (3 + K)
              ≤ (1 / 144) * geom (1 / 20) K + (1 / 144) * (1 / 20) ^ K := hsum
          _ = (1 / 144) * (geom (1 / 20) K + (1 / 20) ^ K) := by grind
  intro N
  by_cases hN : N ≤ 3
  · have hcases : N = 0 ∨ N = 1 ∨ N = 2 ∨ N = 3 := by omega
    rcases hcases with rfl | rfl | rfl | rfl <;> (simp [psum, term1]; grind)
  · have hN3 : 3 ≤ N := by omega
    have hsplit : psum term1 N = psum term1 3 + psum (fun j => term1 (3 + j)) (N - 3) := by
      have h := psum_shift term1 3 (N - 3)
      rwa [show 3 + (N - 3) = N by omega] at h
    rw [hsplit]
    have hfirst : psum term1 3 = 19 / 12 := by
      simp [psum, term1]; grind
    rw [hfirst]
    have htail := htail_sum (N - 3)
    have hgeom := geom_le_inv (by grind : (0 : Rat) ≤ 1 / 20) (by grind : (1 / 20 : Rat) < 1) (N - 3)
    have hscale : (1 / 144 : Rat) * geom (1 / 20) (N - 3) ≤ (1 / 144) * (1 / (1 - 1 / 20)) :=
      Rat.mul_le_mul_of_nonneg_left hgeom (by grind : (0 : Rat) ≤ 1 / 144)
    have hboun : (19 / 12 : Rat) + (1 / 144) * (1 / (1 - 1 / 20)) = 272 / 171 := by grind
    have h1 : (19 / 12 : Rat) + psum (fun j => term1 (3 + j)) (N - 3) ≤
        (19 / 12 : Rat) + (1 / 144) * (1 / (1 - 1 / 20)) := by
      have hle1 : (19 / 12 : Rat) + psum (fun j => term1 (3 + j)) (N - 3)
          ≤ (19 / 12 : Rat) + (1 / 144) * geom (1 / 20) (N - 3) := by grind
      have hcomb : psum (fun j => term1 (3 + j)) (N - 3) ≤ (1 / 144) * (1 / (1 - 1 / 20)) :=
        Rat.le_trans htail hscale
      grind
    rwa [hboun] at h1

/-- Conditional Bessel certificate: if `11/16 ≤ I_2(2)` (positive terms) and
`I_1(2) ≤ 272/171` with `I_1(2) > 0`, then `t_1(2) = 2 I_2/I_1 > 17/20`. -/
theorem bessel_t1_lower_from_bounds {I1 I2 : Rat} (hI1pos : 0 < I1)
    (hI1 : I1 ≤ 272 / 171) (hI2 : (11 / 16 : Rat) ≤ I2) :
    (17 / 20 : Rat) < 2 * I2 / I1 := by
  rw [rat_lt_div_iff hI1pos]
  have h1 : (17 / 20 : Rat) * I1 ≤ (17 / 20 : Rat) * (272 / 171) :=
    Rat.mul_le_mul_of_nonneg_left hI1 (by grind : (0 : Rat) ≤ 17 / 20)
  have h2 : (17 / 20 : Rat) * (272 / 171) ≤ 11 / 8 := by grind
  have h3 : (11 / 8 : Rat) ≤ 2 * I2 := by
    have := Rat.mul_le_mul_of_nonneg_left hI2 (by decide : (0 : Rat) ≤ 2)
    grind
  have h4 : (17 / 20 : Rat) * (272 / 171) < 11 / 8 := by grind
  have h5 : (17 / 20 : Rat) * I1 < 2 * I2 := by
    have hle : (17 / 20 : Rat) * I1 ≤ (17 / 20 : Rat) * (272 / 171) := h1
    grind
  grind

/-! ## 3. Higher-chaos product-Gaussian exact finite fiber certificate -/

/-- Product-Gaussian chaos-2 fiber `β = (2,0,0,0)` on `L=4, n=2, M=8,
n'=4`: three split states `r=0,1,2` with Gram weights `w=(2,4,2)` and
`λ_0=(1/2, 5/8, 1/2)`; coarse cube `λ_B = 1/2`; `a=L/n=2`. -/
def fiberG : Rat := 2 + 4 + 2
def fiberY1 : Rat := 2 / (1 / 2) + 4 / (5 / 8) + 2 / (1 / 2)
def fiberY2 : Rat := 2 / ((1 / 2) ^ 2) + 4 / ((5 / 8) ^ 2) + 2 / ((1 / 2) ^ 2)

theorem fiber_values :
    fiberG = 8 ∧ fiberY1 = 72 / 5 ∧ fiberY2 = 656 / 25 := by
  unfold fiberG fiberY1 fiberY2; grind

/-- Exact product-Gaussian chaos-2 `delta² = 1/100` certificate from the
three-state fiber `β = (2,0,0,0)` (matches the full 36-dimensional fiber
enumeration in `checks.py` and prior_report). -/
theorem fiber_delta2_certificate :
    ((1 / 2 : Rat) / (fiberG * 2)) * (fiberY2 - fiberY1 * fiberY1 / fiberG)
      = 1 / 100 := by
  unfold fiberG fiberY1 fiberY2; grind

/-- The same fiber gives `β = 9/10` (lower than the global chaos-2
maximizer `15/14` attained on the adjacent two-block fiber), and the
numerator `Y2 − Y1²/G = 8/25` is positive, i.e. a PSD variance certificate. -/
theorem fiber_variance_certificate :
    fiberY2 - fiberY1 * fiberY1 / fiberG = 8 / 25 ∧
    ((1 / 2 : Rat) * fiberY1) / fiberG = 9 / 10 := by
  unfold fiberG fiberY1 fiberY2; constructor <;> grind

end YM.W38_236
