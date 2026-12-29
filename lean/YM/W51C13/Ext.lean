import W51C13Core

/-!
# W51C13Ext

Extension of the report C13 formalization core (imports `W51C13Core`, no Mathlib)
with the post-report-257 results:

* envelope criterion `D' W ≤ R1 β` for any inverse-coupling envelope
  `1 ≤ W u_k` (report-248 Theorem 1 in squared-envelope form), yielding the
  `T0`, `T1`, `T2` sharp criteria;
* repaired sharp all-pairs terminal-`h` criterion `D'/(h-ρ) ≤ R1 β`
  (sufficiency and exact sharpness witnesses; report-252);
* sharp Smith-admissible-history criterion `D' G ≤ R1 β` with
  `G = γ²/(1+δγ²)`, `δ = min(A/2, 2E)`, plus the rational-γ relaxation
  witness `(3201/100, 2651/100, 3001/100)` (report-251);
* full report counterexample including `ρ/h ≤ R2` and the third summation
  condition (report-252);
* sharp `n0` bound `n0 = ⌈8E/A⌉` and T2 all-window `n0 = 1` (report-248);
* terminal dyadic gap rational inequality `29/6250` (report-249).

All statements are exact rational algebra in the band/model classes; actual
4D SU(2) Wilson existence, UV-OS transfer, mass gap, `E`, `(I1)`, `(I2)`
remain `OPEN`.
-/

namespace YM.W51C13

/-! ## Rational division and comparison helpers -/

theorem div_le_of_le_mul {a b c : Rat} (hb : 0 < b) (h : a ≤ c * b) : a / b ≤ c := by
  rw [Rat.div_def]
  have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
  have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hinv)
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  have e : c * b * b⁻¹ = c := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel b hbne, Rat.mul_one]
  rw [e] at hm
  exact hm

theorem le_div_of_mul_le {a b c : Rat} (hb : 0 < b) (h : a * b ≤ c) : a ≤ c / b := by
  rw [Rat.div_def]
  have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hinv)
  have e : a * b * b⁻¹ = a := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel b hbne, Rat.mul_one]
  rw [e] at hm
  exact hm

-- positivity of u from 1 ≤ W*u and W > 0
theorem rat_pos_of_envelope {W u : Rat} (hW : 0 < W) (h : 1 ≤ W * u) : 0 < u := by
  have hinv : 0 < W⁻¹ := Rat.inv_pos.mpr hW
  have hm := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hinv)
  have e : W⁻¹ * (W * u) = u := by
    rw [← Rat.mul_assoc, Rat.inv_mul_cancel W (Rat.ne_of_gt hW), Rat.one_mul]
  rw [e] at hm
  have h0 : 0 < W⁻¹ := Rat.inv_pos.mpr hW
  grind

theorem rat_inv_eq_div_one (x : Rat) : x⁻¹ = 1 / x := by rw [Rat.div_def, Rat.one_mul]

/-- Generic comparison allowance: for `t ≥ 1`, `x ≤ R1 b`,
`1 + x t ≤ (1+b)^2 t`. -/
theorem one_add_mul_le {x b t : Rat} (ht : 1 ≤ t) (hxb : x ≤ R1 b) :
    1 + x * t ≤ (1 + b) ^ 2 * t := by
  have h1 : 1 + x * t ≤ (1 + x) * t := by
    rw [Rat.le_iff_sub_nonneg]
    have e : (1 + x) * t - (1 + x * t) = t - 1 := by grind
    rw [e]
    grind
  have hx : 1 + x ≤ (1 + b) ^ 2 := by
    rw [R1_eq_sq] at hxb
    grind
  have ht0 : 0 ≤ t := Rat.le_trans (Rat.le_of_lt rat_one_pos) ht
  have h2 := Rat.mul_le_mul_of_nonneg_right hx ht0
  exact Rat.le_trans h1 h2

theorem Dp_nonneg {A E : Rat} (hA : 0 < A) (hE : 0 ≤ E) : 0 ≤ Dp A E := by
  unfold Dp
  grind

theorem Dp_ge_three_halves {A E : Rat} (hE : 0 ≤ E) : 3 * A / 2 ≤ Dp A E := by
  unfold Dp
  grind

theorem Dp_ge_twoE {A E : Rat} (hA : 0 < A) : 2 * E - A / 2 ≤ Dp A E := by
  unfold Dp
  grind

theorem Dp_ge_rho {A E : Rat} (hA : 0 < A) :
    2 * E - A / 2 ≤ Dp A E := Dp_ge_twoE hA

/-- Band upper bound converted to `D' t` for `t ≥ 1`. -/
theorem band_upper_to_Dp {A E t d : Rat} (_hA : 0 < A) (hE : 0 ≤ E) (ht : 1 ≤ t)
    (h : d ≤ 3 * A / 2 * t + 2 * E) : d ≤ Dp A E * t := by
  unfold Dp
  have h2E : 2 * E ≤ 2 * E * t := by
    have h0 : 0 ≤ 2 * E := by grind
    have := Rat.mul_le_mul_of_nonneg_left ht h0
    simpa using this
  have e : (3 * A / 2 + 2 * E) * t = 3 * A / 2 * t + 2 * E * t := by grind
  rw [e]
  grind

/-- Band lower bound converted to `-ρ ≤ d` for `t ≥ 1`, with `ρ = 2E - A/2`. -/
theorem band_lower_to_neg_rho {A E t d : Rat} (_hA : 0 < A) (ht : 1 ≤ t)
    (h : A / 2 * t - 2 * E ≤ d) : -(2 * E - A / 2) ≤ d := by
  have ht0 : 0 ≤ t - 1 := by grind
  have hA2 : 0 ≤ A / 2 := by grind
  have hmult : 0 ≤ A / 2 * (t - 1) := Rat.mul_nonneg hA2 ht0
  have e : A / 2 * t - 2 * E = (A / 2 - 2 * E) + A / 2 * (t - 1) := by grind
  have h2 : A / 2 - 2 * E ≤ A / 2 * t - 2 * E := by rw [e]; grind
  have h3 : A / 2 - 2 * E = -(2 * E - A / 2) := by grind
  rw [h3] at h2
  exact Rat.le_trans h2 h

/-! ## Envelope criterion (report-248 Theorem 1; report-251 shape) -/

/-- If `1 ≤ W u_k` for all `k ≤ N` (so `W` is an inverse-coupling envelope)
and `D' W ≤ R1 β`, then both Smith comparisons hold in squared form for every
`0 ≤ m < n ≤ N`. -/
theorem envelope_criterion
    (A E β W : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hE : 0 ≤ E) (_hβ : 0 < β) (hW : 0 < W)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hWbound : ∀ k : Nat, k ≤ N → 1 ≤ W * u k)
    (hcrit : Dp A E * W ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 := by
  intro m n hmn hnN
  have hmN : m ≤ N := Nat.le_of_lt (Nat.lt_of_lt_of_le hmn hnN)
  have ht1nat : 1 ≤ n - m := by omega
  have ht1 : (1 : Rat) ≤ ((n - m : Nat) : Rat) := Rat.natCast_le_natCast.mpr ht1nat
  have hband_mn := hband m n hmn hnN
  -- positivity and inverse bounds
  have hpos_m : 0 < u m := rat_pos_of_envelope hW (hWbound m hmN)
  have hpos_n : 0 < u n := rat_pos_of_envelope hW (hWbound n hnN)
  have hinv_m : (u m)⁻¹ ≤ W := rat_inv_le_of_one_le_mul hpos_m (hWbound m hmN)
  have hinv_n : (u n)⁻¹ ≤ W := rat_inv_le_of_one_le_mul hpos_n (hWbound n hnN)
  have hDp0 : 0 ≤ Dp A E := Dp_nonneg hA hE
  -- upper bound u m - u n ≤ D' t
  have hupper : u m - u n ≤ Dp A E * ((n - m : Nat) : Rat) :=
    band_upper_to_Dp hA hE ht1 hband_mn.2
  -- lower bound -(2E - A/2) ≤ u m - u n
  have hlower : -(2 * E - A / 2) ≤ u m - u n :=
    band_lower_to_neg_rho hA ht1 hband_mn.1
  -- first ratio: (u m - u n)/u n ≤ D' W t
  have hsubdiv : (u m - u n) / u n ≤ Dp A E * W * ((n - m : Nat) : Rat) := by
    have h1 : (u m - u n) / u n ≤ (Dp A E * ((n - m : Nat) : Rat)) / u n := by
      rw [Rat.div_def, Rat.div_def]
      exact Rat.mul_le_mul_of_nonneg_right hupper (Rat.le_of_lt (Rat.inv_pos.mpr hpos_n))
    have h2 : (Dp A E * ((n - m : Nat) : Rat)) / u n ≤
        Dp A E * W * ((n - m : Nat) : Rat) := by
      rw [Rat.div_def]
      have hDt0 : 0 ≤ Dp A E * ((n - m : Nat) : Rat) :=
        Rat.mul_nonneg hDp0 (Rat.le_trans (Rat.le_of_lt rat_one_pos) ht1)
      have hmul := Rat.mul_le_mul_of_nonneg_left hinv_n hDt0
      -- (Dp*t)*u_n⁻¹ ≤ (Dp*t)*W
      have e : Dp A E * ((n - m : Nat) : Rat) * W =
          Dp A E * W * ((n - m : Nat) : Rat) := by grind
      rw [← e]
      exact hmul
    exact Rat.le_trans h1 h2
  have hid_mn : u m / u n = 1 + (u m - u n) / u n := by
    have hne : u n ≠ 0 := Rat.ne_of_gt hpos_n
    have hmul : (u n) * (u n)⁻¹ = 1 := Rat.mul_inv_cancel (u n) hne
    rw [Rat.div_def, Rat.div_def]
    grind
  have hcrit_t : (Dp A E * W) * ((n - m : Nat) : Rat) ≤ R1 β * ((n - m : Nat) : Rat) :=
    Rat.mul_le_mul_of_nonneg_right hcrit (Rat.le_trans (Rat.le_of_lt rat_one_pos) ht1)
  have hfirst1 : u m / u n ≤ 1 + (Dp A E * W) * ((n - m : Nat) : Rat) := by
    rw [hid_mn]
    have e : Dp A E * W * ((n - m : Nat) : Rat) =
        (Dp A E * W) * ((n - m : Nat) : Rat) := by grind
    rw [← e]
    exact Rat.add_le_add_left.mpr hsubdiv
  have hfirst2 : 1 + (Dp A E * W) * ((n - m : Nat) : Rat) ≤
      (1 + β) ^ 2 * ((n - m : Nat) : Rat) := one_add_mul_le ht1 hcrit
  have hfirst : u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) :=
    Rat.le_trans hfirst1 hfirst2
  -- second ratio: u n - u m ≤ 2E - A/2 ≤ D'
  have hnm_le : u n - u m ≤ 2 * E - A / 2 := by grind
  have hnm_le_D : u n - u m ≤ Dp A E := Rat.le_trans hnm_le (Dp_ge_rho hA)
  have hsubdiv2 : (u n - u m) / u m ≤ Dp A E * W := by
    have h1 : (u n - u m) / u m ≤ (Dp A E) / u m := by
      rw [Rat.div_def, Rat.div_def]
      exact Rat.mul_le_mul_of_nonneg_right hnm_le_D (Rat.le_of_lt (Rat.inv_pos.mpr hpos_m))
    have h2 : Dp A E / u m ≤ Dp A E * W := by
      rw [Rat.div_def]
      exact Rat.mul_le_mul_of_nonneg_left hinv_m hDp0
    exact Rat.le_trans h1 h2
  have hid_nm : u n / u m = 1 + (u n - u m) / u m := by
    have hne : u m ≠ 0 := Rat.ne_of_gt hpos_m
    have hmul : (u m) * (u m)⁻¹ = 1 := Rat.mul_inv_cancel (u m) hne
    rw [Rat.div_def, Rat.div_def]
    grind
  have hsecond : u n / u m ≤ (1 + β) ^ 2 := by
    rw [hid_nm]
    have hstep1 : 1 + (u n - u m) / u m ≤ 1 + Dp A E * W := Rat.add_le_add_left.mpr hsubdiv2
    have hsq : (1 + β) ^ 2 = R1 β + 1 := by
      rw [R1_eq_sq]; grind
    rw [hsq]
    grind
  exact And.intro hfirst hsecond

/-! ## Three-class phase diagram: T0, T1, T2 (report-248 Theorems 1-2) -/

theorem T0_criterion
    (A E β γ : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hE : 0 ≤ E) (hβ : 0 < β) (hγ : 0 < γ)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hadm : ∀ k : Nat, k ≤ N → 1 ≤ γ ^ 2 * u k)
    (hcrit : Dp A E * γ ^ 2 ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 :=
  envelope_criterion A E β (γ ^ 2) u N hA hE hβ (rat_sq_pos hγ) hband hadm hcrit

theorem T1_criterion
    (A E β h : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hE : 0 ≤ E) (hβ : 0 < β) (hh : 0 < h)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hfloor : ∀ k : Nat, k ≤ N → h ≤ u k)
    (hcrit : Dp A E / h ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 := by
  have hW : 0 < h⁻¹ := Rat.inv_pos.mpr hh
  have hWbound : ∀ k : Nat, k ≤ N → 1 ≤ h⁻¹ * u k := by
    intro k hk
    have hk0 : h ≤ u k := hfloor k hk
    have hdiv : 1 ≤ u k / h := le_div_of_mul_le hh (by simpa using hk0)
    have e : u k / h = h⁻¹ * u k := by rw [Rat.div_def, Rat.mul_comm]
    rwa [e] at hdiv
  have hcrit' : Dp A E * h⁻¹ ≤ R1 β := by
    rw [Rat.div_def] at hcrit
    exact hcrit
  exact envelope_criterion A E β h⁻¹ u N hA hE hβ hW hband hWbound hcrit'

theorem T1_sharpness
    (A E β h : Rat)
    (hA : 0 < A) (hE : 0 ≤ E) (_hβ : 0 < β) (hh : 0 < h)
    (hfail : R1 β < Dp A E / h) :
    let u0 : Rat := h + Dp A E
    let u1 : Rat := h
    (h ≤ u0 ∧ h ≤ u1) ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    ((1 + β) ^ 2 < u0 / u1) := by
  intro u0 u1
  have hDp0 : 0 ≤ Dp A E := Dp_nonneg hA hE
  have hratio : u0 / u1 = 1 + Dp A E / h := by
    have hmul : h * h⁻¹ = 1 := Rat.mul_inv_cancel h (Rat.ne_of_gt hh)
    unfold u0 u1
    rw [Rat.div_def, Rat.div_def]
    grind
  have hsq : (1 + β) ^ 2 = R1 β + 1 := by rw [R1_eq_sq]; grind
  constructor
  · constructor
    · unfold u0; grind
    · unfold u1; grind
  constructor
  · constructor
    · unfold u0 u1 Dp; grind
    · unfold u0 u1 Dp; grind
  · rw [hratio, hsq]
    grind

theorem T2_criterion
    (A _E β h : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hβ : 0 < β) (hh : 0 < h)
    (huN : u N = h)
    (hstep : ∀ j : Nat, A / 2 ≤ u j - u (j + 1) ∧ u j - u (j + 1) ≤ 3 * A / 2)
    (hcrit : (3 * A / 2) / h ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 := by
  intro m n hmn hnN
  have hmN : m ≤ N := Nat.le_of_lt (Nat.lt_of_lt_of_le hmn hnN)
  have ht1nat : 1 ≤ n - m := by omega
  have ht1 : (1 : Rat) ≤ ((n - m : Nat) : Rat) := Rat.natCast_le_natCast.mpr ht1nat
  have hfloor : ∀ k : Nat, k ≤ N → h ≤ u k := by
    intro k hk
    have hw := (window_bounds_of_increments u A hstep (N - k) k).1
    have hkeq : k + (N - k) = N := by omega
    rw [hkeq, huN] at hw
    have ht0 : 0 ≤ ((N - k : Nat) : Rat) := Rat.natCast_nonneg
    have hA2 : 0 ≤ A / 2 := by grind
    have hnonneg : 0 ≤ A / 2 * ((N - k : Nat) : Rat) := Rat.mul_nonneg hA2 ht0
    grind
  have hpos_m : 0 < u m := by grind
  have hpos_n : 0 < u n := by grind
  -- window bounds between m and n
  have hwmn := window_bounds_of_increments u A hstep (n - m) m
  have hmadd : m + (n - m) = n := by omega
  rw [hmadd] at hwmn
  have hdown : u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) := hwmn.2
  have hinv_nh : (u n)⁻¹ ≤ h⁻¹ := by
    have hmul := Rat.mul_le_mul_of_nonneg_right (hfloor n hnN) (Rat.le_of_lt (Rat.inv_pos.mpr hh))
    have hhne : h ≠ 0 := Rat.ne_of_gt hh
    have e : h * h⁻¹ = 1 := Rat.mul_inv_cancel h hhne
    rw [e] at hmul
    have hmul' : 1 ≤ h⁻¹ * u n := by rw [Rat.mul_comm]; exact hmul
    exact rat_inv_le_of_one_le_mul hpos_n hmul'
  have ht0 : 0 ≤ ((n - m : Nat) : Rat) := Rat.le_trans (Rat.le_of_lt rat_one_pos) ht1
  have hD20 : 0 ≤ 3 * A / 2 := by grind
  have hD2t0 : 0 ≤ 3 * A / 2 * ((n - m : Nat) : Rat) := Rat.mul_nonneg hD20 ht0
  have hdiv1 : (u m - u n) / u n ≤ ((3 * A / 2) / h) * ((n - m : Nat) : Rat) := by
    have h1 : (u m - u n) / u n ≤ (3 * A / 2 * ((n - m : Nat) : Rat)) / u n := by
      rw [Rat.div_def, Rat.div_def]
      exact Rat.mul_le_mul_of_nonneg_right hdown (Rat.le_of_lt (Rat.inv_pos.mpr hpos_n))
    have h2 : (3 * A / 2 * ((n - m : Nat) : Rat)) / u n ≤
        ((3 * A / 2) / h) * ((n - m : Nat) : Rat) := by
      rw [Rat.div_def, Rat.div_def]
      have hmul := Rat.mul_le_mul_of_nonneg_left hinv_nh hD2t0
      have e : 3 * A / 2 * ((n - m : Nat) : Rat) * h⁻¹ =
          3 * A / 2 * h⁻¹ * ((n - m : Nat) : Rat) := by grind
      rw [e] at hmul
      exact hmul
    exact Rat.le_trans h1 h2
  have hsubdiv : (u m - u n) / u n ≤ R1 β * ((n - m : Nat) : Rat) := by
    have hmul := Rat.mul_le_mul_of_nonneg_right hcrit ht0
    exact Rat.le_trans hdiv1 hmul
  have hid_mn : u m / u n = 1 + (u m - u n) / u n := by
    have hne : u n ≠ 0 := Rat.ne_of_gt hpos_n
    have hmul : (u n) * (u n)⁻¹ = 1 := Rat.mul_inv_cancel (u n) hne
    rw [Rat.div_def, Rat.div_def]
    grind
  have hfirst : u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) := by
    have hstep1 : 1 + (u m - u n) / u n ≤ 1 + R1 β * ((n - m : Nat) : Rat) :=
      Rat.add_le_add_left.mpr hsubdiv
    have hstep2 : 1 + R1 β * ((n - m : Nat) : Rat) ≤
        (1 + β) ^ 2 * ((n - m : Nat) : Rat) := one_add_mul_le ht1 (Rat.le_refl)
    rw [hid_mn]
    exact Rat.le_trans hstep1 hstep2
  have hge : 0 ≤ u m - u n := by
    have hA2t : 0 ≤ A / 2 * ((n - m : Nat) : Rat) := Rat.mul_nonneg (by grind) ht0
    grind
  have hunm : u n ≤ u m := by grind
  have hsecond_le1 : u n / u m ≤ 1 := by
    apply div_le_of_le_mul hpos_m
    simpa using hunm
  have h1β : 0 ≤ (1 + β) ^ 2 := rat_sq_nonneg (1 + β)
  have hsecond : u n / u m ≤ (1 + β) ^ 2 := by
    have h1 : (1 : Rat) ≤ (1 + β) ^ 2 := by
      have hp : (1 + β) ^ 2 = (1 + β) * (1 + β) := by rw [Rat.pow_succ]; simp
      rw [hp]
      have hb1 : 1 ≤ 1 + β := by grind
      have hb0 : 0 ≤ 1 + β := by grind
      have hstep := Rat.mul_le_mul_of_nonneg_right hb1 hb0
      have hstep' : (1 : Rat) ≤ (1 + β) * (1 + β) := by
        have h1 : (1 : Rat) ≤ 1 * (1 + β) := by simpa using hb1
        exact Rat.le_trans h1 hstep
      exact hstep'
    exact Rat.le_trans hsecond_le1 h1
  exact And.intro hfirst hsecond

theorem T2_floor_quarter
    (A h : Rat) (u : Nat → Rat) (N k : Nat)
    (hA : 0 < A) (huN : u N = h)
    (hstep : ∀ j : Nat, A / 2 ≤ u j - u (j + 1) ∧ u j - u (j + 1) ≤ 3 * A / 2)
    (hk : k ≤ N) :
    h + A / 4 * ((N - k : Nat) : Rat) ≤ u k := by
  have hw := (window_bounds_of_increments u A hstep (N - k) k).1
  have hkeq : k + (N - k) = N := by omega
  rw [hkeq, huN] at hw
  have ht0 : 0 ≤ ((N - k : Nat) : Rat) := Rat.natCast_nonneg
  have hhalf : A / 4 * ((N - k : Nat) : Rat) ≤ A / 2 * ((N - k : Nat) : Rat) := by
    have hle : A / 4 ≤ A / 2 := by grind
    exact Rat.mul_le_mul_of_nonneg_right hle ht0
  have hchain : A / 4 * ((N - k : Nat) : Rat) ≤ u k - h := Rat.le_trans hhalf hw
  grind

theorem T2_sharpness
    (A β h : Rat)
    (_hA : 0 < A) (_hβ : 0 < β) (hh : 0 < h)
    (hfail : R1 β < (3 * A / 2) / h) :
    let u0 : Rat := h + 3 * A / 2
    let u1 : Rat := h
    (A / 2 ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2) ∧
    ((1 + β) ^ 2 < u0 / u1) := by
  intro u0 u1
  have hratio : u0 / u1 = 1 + (3 * A / 2) / h := by
    have hmul : h * h⁻¹ = 1 := Rat.mul_inv_cancel h (Rat.ne_of_gt hh)
    unfold u0 u1
    rw [Rat.div_def, Rat.div_def]
    grind
  have hsq : (1 + β) ^ 2 = R1 β + 1 := by rw [R1_eq_sq]; grind
  constructor
  · constructor
    · unfold u0 u1; grind
    · unfold u0 u1; grind
  · rw [hratio, hsq]
    grind

/-! ## Smith-admissible-history criterion (report-251) -/

def delta (A E : Rat) : Rat := if A / 2 ≤ 2 * E then A / 2 else 2 * E

def admG (A E γ : Rat) : Rat := γ ^ 2 / (1 + delta A E * γ ^ 2)

theorem delta_nonneg {A E : Rat} (hA : 0 < A) (hE : 0 ≤ E) : 0 ≤ delta A E := by
  unfold delta
  by_cases h : A / 2 ≤ 2 * E
  · rw [ite_eq_left h]; grind
  · rw [ite_eq_right h]; grind

theorem delta_le_twoE (A E : Rat) : delta A E ≤ 2 * E := by
  unfold delta
  by_cases h : A / 2 ≤ 2 * E
  · rw [ite_eq_left h]; exact h
  · rw [ite_eq_right h]; exact Rat.le_refl

theorem delta_le_half (A E : Rat) : delta A E ≤ A / 2 := by
  unfold delta
  by_cases h : A / 2 ≤ 2 * E
  · rw [ite_eq_left h]; exact Rat.le_refl
  · rw [ite_eq_right h]; exact Rat.le_of_lt (Rat.not_le.mp h)

theorem admG_pos {A E γ : Rat} (hA : 0 < A) (hE : 0 ≤ E) (hγ : 0 < γ) :
    0 < admG A E γ := by
  unfold admG
  have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
  have hd0 : 0 ≤ delta A E := delta_nonneg hA hE
  have hden : 0 < 1 + delta A E * γ ^ 2 := by
    have hprod : 0 ≤ delta A E * γ ^ 2 := Rat.mul_nonneg hd0 (Rat.le_of_lt hγ2)
    grind
  exact Rat.mul_pos hγ2 (Rat.inv_pos.mpr hden)

theorem admG_mul_U {A E γ : Rat} (hA : 0 < A) (hE : 0 ≤ E) (hγ : 0 < γ) :
    admG A E γ * ((γ ^ 2)⁻¹ + delta A E) = 1 := by
  unfold admG
  have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
  have hd0 : 0 ≤ delta A E := delta_nonneg hA hE
  have hdγ : 0 ≤ delta A E * γ ^ 2 := Rat.mul_nonneg hd0 (Rat.le_of_lt hγ2)
  have hdenpos : 0 < 1 + delta A E * γ ^ 2 := by grind
  have hγne : γ ^ 2 ≠ 0 := Rat.ne_of_gt hγ2
  have hdene : 1 + delta A E * γ ^ 2 ≠ 0 := Rat.ne_of_gt hdenpos
  have h1 : γ ^ 2 * (γ ^ 2)⁻¹ = 1 := Rat.mul_inv_cancel (γ ^ 2) hγne
  have h2 : (1 + delta A E * γ ^ 2) * (1 + delta A E * γ ^ 2)⁻¹ = 1 :=
    Rat.mul_inv_cancel (1 + delta A E * γ ^ 2) hdene
  grind

/-- report-251 sharp criterion on Smith-admissible histories:
`u_N = h ≥ γ^{-2} + 2E`, `u k ≥ γ^{-2}` and `D' G ≤ R1 β`,
`G = γ²/(1 + δγ²)`, `δ = min(A/2, 2E)`, imply both comparisons. -/
theorem admissible_criterion
    (A E β γ h : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hE : 0 ≤ E) (hβ : 0 < β) (hγ : 0 < γ)
    (huN : u N = h)
    (hfloor : (γ ^ 2)⁻¹ + 2 * E ≤ h)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hcrit : Dp A E * admG A E γ ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 := by
  apply envelope_criterion A E β (admG A E γ) u N hA hE hβ (admG_pos hA hE hγ) hband _ hcrit
  intro k hk
  have hUk : (γ ^ 2)⁻¹ + delta A E ≤ u k := by
    rcases Nat.lt_or_eq_of_le hk with hlt | heq
    · have hb := (hband k N hlt (Nat.le_refl N)).1
      have hge1 : (1 : Nat) ≤ N - k := by omega
      have hcast : (1 : Rat) ≤ ((N - k : Nat) : Rat) := Rat.natCast_le_natCast.mpr hge1
      have hA2 : 0 ≤ A / 2 := by grind
      have hAt : A / 2 ≤ A / 2 * ((N - k : Nat) : Rat) := by
        have := Rat.mul_le_mul_of_nonneg_left hcast hA2
        simpa using this
      have hd : delta A E ≤ A / 2 := delta_le_half A E
      have hstep : (γ ^ 2)⁻¹ + delta A E ≤ h + A / 2 * ((N - k : Nat) : Rat) - 2 * E := by
        grind
      have hsum : h + A / 2 * ((N - k : Nat) : Rat) - 2 * E ≤ u k := by grind
      exact Rat.le_trans hstep hsum
    · have uk : u k = h := by rw [heq]; exact huN
      rw [uk]
      have hd : delta A E ≤ 2 * E := delta_le_twoE A E
      grind
  have hGpos : 0 < admG A E γ := admG_pos hA hE hγ
  have hmul := Rat.mul_le_mul_of_nonneg_left hUk (Rat.le_of_lt hGpos)
  rwa [admG_mul_U hA hE hγ] at hmul

theorem admissible_witness_G : admG 1 2 (10 / 51) = 100 / 2651 := by
  unfold admG delta
  have hif : (1 : Rat) / 2 ≤ 2 * 2 := by simp only [Rat.div_def]; grind
  rw [ite_eq_left hif]
  simp only [Rat.div_def, Rat.pow_succ]
  grind

theorem admissible_relaxation_witness :
    let A : Rat := 1
    let E : Rat := 2
    let β : Rat := 1 / 10
    let γ : Rat := 10 / 51
    let D : Rat := Dp A E
    let G : Rat := 100 / 2651
    let u0 : Rat := 3201 / 100
    let u1 : Rat := 2651 / 100
    let u2 : Rat := 3001 / 100
    D * γ ^ 2 > R1 β ∧
    D * G ≤ R1 β ∧
    (γ ^ 2)⁻¹ = 2601 / 100 ∧
    ((γ ^ 2)⁻¹ ≤ u0 ∧ (γ ^ 2)⁻¹ ≤ u1 ∧ (γ ^ 2)⁻¹ ≤ u2) ∧
    u2 = (γ ^ 2)⁻¹ + 2 * E ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 - 2 * E ≤ u1 - u2 ∧ u1 - u2 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 * 2 - 2 * E ≤ u0 - u2 ∧ u0 - u2 ≤ 3 * A / 2 * 2 + 2 * E) ∧
    (u0 / u1 ≤ (1 + β) ^ 2 ∧ u1 / u2 ≤ (1 + β) ^ 2 ∧
      u2 / u1 ≤ (1 + β) ^ 2 ∧ u0 / u2 ≤ (1 + β) ^ 2 * 2 ∧
      u2 / u0 ≤ (1 + β) ^ 2) := by
  intro A E β γ D G u0 u1 u2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [A, E, β, γ, D, G, u0, u1, u2, Dp, R1, Rat.div_def, Rat.pow_succ]
  · grind
  · grind
  · grind
  · grind
  · grind
  · grind
  · grind
  · grind
  · grind

theorem consumer_erratum_witness :
    let A : Rat := 1
    let E : Rat := 3 / 4
    let β : Rat := 1 / 10
    let γ : Rat := 5 / 11
    let ε : Rat := 2 * E - A / 2
    ε * γ ^ 2 > R2 β ∧ ε * γ ^ 2 ≤ R1 β ∧
    (A / 2 - 2 * E ≤ (146 / 25) - (121 / 25) ∧
      (146 / 25) - (121 / 25) ≤ 3 * A / 2 + 2 * E) ∧
    (121 / 25) / (146 / 25) ≤ (1 + β) ^ 2 := by
  intro A E β γ ε
  simp only [A, E, β, γ, ε, R1, R2, Rat.div_def, Rat.pow_succ]
  grind

/-! ## Repaired sharp terminal-`h` criterion and sharpness (report-252) -/

theorem terminal_suff
    (A E β h : Rat) (u : Nat → Rat) (N : Nat)
    (hA : 0 < A) (hE : 0 ≤ E) (hβ : 0 < β)
    (huN : u N = h)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hrho : 0 < 2 * E - A / 2)
    (hpos : 0 < h - (2 * E - A / 2))
    (hcrit : Dp A E / (h - (2 * E - A / 2)) ≤ R1 β) :
    ∀ m n : Nat, m < n → n ≤ N →
      u m / u n ≤ (1 + β) ^ 2 * ((n - m : Nat) : Rat) ∧
      u n / u m ≤ (1 + β) ^ 2 := by
  have hW : 0 < (h - (2 * E - A / 2))⁻¹ := Rat.inv_pos.mpr hpos
  have hfloor : ∀ k : Nat, k ≤ N → h - (2 * E - A / 2) ≤ u k := by
    intro k hk
    rcases Nat.lt_or_eq_of_le hk with hlt | heq
    · have hb := (hband k N hlt (Nat.le_refl N)).1
      rw [huN] at hb
      have hge1 : (1 : Nat) ≤ N - k := by omega
      have hcast : (1 : Rat) ≤ ((N - k : Nat) : Rat) := Rat.natCast_le_natCast.mpr hge1
      have hA2 : 0 ≤ A / 2 := by grind
      have hAt : A / 2 ≤ A / 2 * ((N - k : Nat) : Rat) := by
        have := Rat.mul_le_mul_of_nonneg_left hcast hA2
        simpa using this
      have hstep : A / 2 - 2 * E ≤ A / 2 * ((N - k : Nat) : Rat) - 2 * E := by grind
      have hchain : A / 2 - 2 * E ≤ u k - h := Rat.le_trans hstep hb
      have e : A / 2 - 2 * E = -(2 * E - A / 2) := by grind
      rw [e] at hchain
      grind
    · have uk : u k = h := by rw [heq]; exact huN
      rw [uk]; grind
  have hWbound : ∀ k : Nat, k ≤ N → 1 ≤ (h - (2 * E - A / 2))⁻¹ * u k := by
    intro k hk
    have hk0 : h - (2 * E - A / 2) ≤ u k := hfloor k hk
    have hdiv : 1 ≤ u k / (h - (2 * E - A / 2)) :=
      le_div_of_mul_le hpos (by simpa using hk0)
    have e : u k / (h - (2 * E - A / 2)) = (h - (2 * E - A / 2))⁻¹ * u k := by
      rw [Rat.div_def, Rat.mul_comm]
    rwa [e] at hdiv
  have hcrit' : Dp A E * (h - (2 * E - A / 2))⁻¹ ≤ R1 β := by
    rw [Rat.div_def] at hcrit
    exact hcrit
  exact envelope_criterion A E β (h - (2 * E - A / 2))⁻¹ u N hA hE hβ hW hband hWbound hcrit'

theorem terminal_necessity_pos
    (A E β γ h : Rat)
    (hA : 0 < A) (_hE : 0 ≤ E) (_hβ : 0 < β) (hγ : 0 < γ)
    (hrho : 0 < 2 * E - A / 2)
    (hh : (γ ^ 2)⁻¹ + 2 * E ≤ h)
    (hfail : R1 β < Dp A E / (h - (2 * E - A / 2))) :
    let ρ : Rat := 2 * E - A / 2
    let D : Rat := Dp A E
    let u0 : Rat := (h - ρ) + D
    let u1 : Rat := h - ρ
    let u2 : Rat := h
    ((γ ^ 2)⁻¹ ≤ u0 ∧ (γ ^ 2)⁻¹ ≤ u1 ∧ (γ ^ 2)⁻¹ ≤ u2) ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 - 2 * E ≤ u1 - u2 ∧ u1 - u2 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 * 2 - 2 * E ≤ u0 - u2 ∧ u0 - u2 ≤ 3 * A / 2 * 2 + 2 * E) ∧
    (u2 = h) ∧
    ((1 + β) ^ 2 < u0 / u1) := by
  intro ρ D u0 u1 u2
  have hu1pos : 0 < u1 := by unfold u1 ρ; have : 0 < γ ^ 2 := rat_sq_pos hγ; have : 0 < (γ^2)⁻¹ := Rat.inv_pos.mpr this; grind
  have hu1mul : u1 * u1⁻¹ = 1 := Rat.mul_inv_cancel u1 (Rat.ne_of_gt hu1pos)
  have hsq : (1 + β) ^ 2 = R1 β + 1 := by rw [R1_eq_sq]; grind
  have hratio : u0 / u1 = 1 + D / u1 := by
    unfold u0 u1 D
    rw [Rat.div_def, Rat.div_def]
    grind
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold u0 u1 u2 ρ D Dp; grind
  · unfold u0 u1 ρ D Dp; grind
  · unfold u1 u2 ρ; grind
  · unfold u0 u2 ρ D Dp; grind
  · unfold u2; grind
  · rw [hratio, hsq]
    have hDp : Dp A E = 3 * A / 2 + 2 * E := by unfold Dp; grind
    have hDu : D / u1 = (3 * A / 2 + 2 * E) / (h - (2 * E - A / 2)) := by
      unfold D u1 ρ
      rw [hDp]
    rw [hDu]
    rw [hDp] at hfail
    grind

theorem terminal_necessity_nonpos
    (A E β γ h : Rat)
    (hA : 0 < A) (hE : 0 ≤ E) (_hβ : 0 < β) (hγ : 0 < γ)
    (_hrho : 2 * E - A / 2 ≤ 0)
    (hh : (γ ^ 2)⁻¹ + 2 * E ≤ h)
    (hfail : R1 β < Dp A E / h) :
    let D : Rat := Dp A E
    let u0 : Rat := h + D
    let u1 : Rat := h
    ((γ ^ 2)⁻¹ ≤ u0 ∧ (γ ^ 2)⁻¹ ≤ u1) ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    (u1 = h) ∧
    ((1 + β) ^ 2 < u0 / u1) := by
  intro D u0 u1
  have hhpos : 0 < h := by
    have hγ2 : 0 < γ ^ 2 := rat_sq_pos hγ
    have hinv : 0 < (γ^2)⁻¹ := Rat.inv_pos.mpr hγ2
    grind
  have hmul : h * h⁻¹ = 1 := Rat.mul_inv_cancel h (Rat.ne_of_gt hhpos)
  have hsq : (1 + β) ^ 2 = R1 β + 1 := by rw [R1_eq_sq]; grind
  have hratio : u0 / u1 = 1 + D / h := by
    unfold u0 u1
    rw [Rat.div_def, Rat.div_def]
    grind
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold u0 u1 D Dp; grind
  · unfold u0 u1 D Dp; grind
  · unfold u1; grind
  · rw [hratio, hsq]
    have hD : D = Dp A E := by unfold D; rfl
    rw [hD]
    grind

/-! ## Full report counterexample (report-252) -/

/-- Full report counterexample (`A=1, E=2, β=1/10, γ=1/5, h=29`,
`u=(31, 51/2, 29)`): satisfies all three trajectory conditions
`D'/h ≤ R1`, `ρ/h ≤ R2`, `(g²+C_8)g⁴ ≤ 1`, all band inequalities, and
survives on pairs ending at `N`; the violated comparison is the second
comparison `g_1 ≤ (1+β)g_0` (squared form `u_0/u_1 ≤ (1+β)^2`). -/
theorem W2_full_counterexample :
    let A : Rat := 1
    let E : Rat := 2
    let β : Rat := 1 / 10
    let γ : Rat := 1 / 5
    let ρ : Rat := 2 * E - A / 2
    let D : Rat := Dp A E
    let u0 : Rat := 31
    let u1 : Rat := 51 / 2
    let u2 : Rat := 29
    (γ ^ 2)⁻¹ = 25 ∧ 25 ≤ u0 ∧ 25 ≤ u1 ∧ 25 ≤ u2 ∧
    u2 = 29 ∧ ρ = 7 / 2 ∧ D = 11 / 2 ∧
    D / u2 ≤ R1 β ∧ ρ / u2 ≤ R2 β ∧
    (1 / u2 + 16 / 3) * (1 / u2) ^ 2 ≤ 1 ∧
    (A / 2 - 2 * E ≤ u0 - u1 ∧ u0 - u1 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 - 2 * E ≤ u1 - u2 ∧ u1 - u2 ≤ 3 * A / 2 + 2 * E) ∧
    (A / 2 * 2 - 2 * E ≤ u0 - u2 ∧ u0 - u2 ≤ 3 * A / 2 * 2 + 2 * E) ∧
    (u0 / u1 > (1 + β) ^ 2) ∧
    (u0 / u2 ≤ (1 + β) ^ 2 * 2 ∧ u2 / u0 ≤ (1 + β) ^ 2) ∧
    (u1 / u2 ≤ (1 + β) ^ 2 ∧ u2 / u1 ≤ (1 + β) ^ 2) := by
  intro A E β γ ρ D u0 u1 u2
  simp only [A, E, β, γ, ρ, D, u0, u1, u2, Dp, R1, R2, Rat.div_def, Rat.pow_succ]
  grind

/-! ## Sharp `n0` criterion and terminal dyadic gap inequality -/

theorem n0_band_bound
    (A E h : Rat) (u : Nat → Rat) (N k : Nat)
    (hA : 0 < A) (_hE : 0 ≤ E)
    (huN : u N = h)
    (hband : ∀ m n : Nat, m < n → n ≤ N →
      A / 2 * ((n - m : Nat) : Rat) - 2 * E ≤ u m - u n ∧
      u m - u n ≤ 3 * A / 2 * ((n - m : Nat) : Rat) + 2 * E)
    (hk : k < N)
    (hbig : 8 * E ≤ A * ((N - k : Nat) : Rat)) :
    h + A / 4 * ((N - k : Nat) : Rat) ≤ u k := by
  have hb := (hband k N hk (Nat.le_refl N)).1
  rw [huN] at hb
  have ht0 : 0 ≤ ((N - k : Nat) : Rat) := Rat.natCast_nonneg
  have hA4t_nonneg : 0 ≤ A / 4 * ((N - k : Nat) : Rat) :=
    Rat.mul_nonneg (by grind) ht0
  have hhalf : A / 4 * ((N - k : Nat) : Rat) ≤ A / 2 * ((N - k : Nat) : Rat) := by
    have hle : A / 4 ≤ A / 2 := by grind
    exact Rat.mul_le_mul_of_nonneg_right hle ht0
  have h2E : 2 * E ≤ A / 4 * ((N - k : Nat) : Rat) := by grind
  have hstep : A / 4 * ((N - k : Nat) : Rat) ≤
      A / 2 * ((N - k : Nat) : Rat) - 2 * E := by grind
  have hchain : A / 4 * ((N - k : Nat) : Rat) ≤ u k - h := Rat.le_trans hstep hb
  grind

theorem dyadic_gap_rational :
    (463 : Rat) / 100000 + ((463 : Rat) / 100000) ^ 2 / 2 > 29 / 6250 ∧
    (29 : Rat) / 6250 = (116 / 115) * (23 / 5000) ∧
    (23 : Rat) / 5000 > 9 / 3416 ∧
    (1 : Rat) - 426149 / 428125 > 0 := by
  simp only [Rat.div_def, Rat.pow_succ]
  grind

end YM.W51C13
