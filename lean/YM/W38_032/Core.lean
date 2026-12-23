import Init

/-!
# YM.W38_032.Core - rational finite-box transfer-spectrum core for Campaign C02

Self-contained Lean 4 core (`import Init` only; no Mathlib, no `sorry`,
no `axiom`, no `native_decide`).  It formalizes the finite/rational statements
used by the C02 certificate package:

* finite positive-spectrum bounds: exponentiated purity sandwich
  `Z ≤ Z^2/Z_2 ≤ Z^2` (i.e. `X ≤ P ≤ 2X` for `X=log Z`, `P=2logZ-logZ_2`),
  the two-time bound `θ(2) ≤ θ(1)^2`, and the sharp trace envelope
  `θ_T ≤ r^{T-k} θ_k`;
* exact gauge-invariant state-multiplicity counts for the 4D `(1,1,1)`
  spatial-slice truncation (`N=1,2,3` total dimensions 15, 99, 421).

Every statement is finite rational arithmetic.  No statement here is about
the actual 4D SU(2) Wilson measure.
-/

namespace YM.W38_032

/-! ## Rational division helpers -/

theorem rat_le_div_iff' {a b c : Rat} (hb : 0 < b) : a ≤ c / b ↔ a * b ≤ c := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (c / b) * b = c := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b * b⁻¹ ≤ c * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : a * b * b⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : c * b⁻¹ = c / b := rfl
    rwa [h2, h3] at h'

theorem rat_div_le_iff' {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ hbne, Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have hbinvpos : 0 < b⁻¹ := (Rat.inv_pos).mpr hb
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hbinvpos)
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hbne, Rat.mul_one]
    rw [h2] at h1
    rw [Rat.div_def]
    exact h1

/-! ## Rat power and finite sums -/

/-- `rpow x n = x^n` as a rational. -/
def rpow (x : Rat) : Nat → Rat
  | 0 => 1
  | n + 1 => rpow x n * x

theorem rpow_zero (x : Rat) : rpow x 0 = 1 := rfl

theorem rpow_succ (x : Rat) (n : Nat) : rpow x (n + 1) = rpow x n * x := rfl

theorem rpow_nonneg {x : Rat} (hx : 0 ≤ x) (n : Nat) : 0 ≤ rpow x n := by
  induction n with
  | zero => rw [rpow_zero]; decide
  | succ n ih =>
      rw [rpow_succ]
      exact Rat.mul_nonneg ih hx

theorem rpow_pos {x : Rat} (hx : 0 < x) (n : Nat) : 0 < rpow x n := by
  induction n with
  | zero => rw [rpow_zero]; decide
  | succ n ih =>
      rw [rpow_succ]
      exact Rat.mul_pos ih hx

theorem rpow_one (x : Rat) : rpow x 1 = x := by
  rw [rpow_succ, rpow_zero, Rat.one_mul]

theorem rpow_two (x : Rat) : rpow x 2 = x * x := by
  rw [rpow_succ, rpow_one]

theorem rpow_add (x : Rat) (a b : Nat) : rpow x (a + b) = rpow x a * rpow x b := by
  induction b with
  | zero => rw [Nat.add_zero, rpow_zero, Rat.mul_one]
  | succ b ih =>
      rw [Nat.add_succ, rpow_succ, ih, rpow_succ, Rat.mul_assoc]

theorem rpow_mono_base {x y : Rat} (hx : 0 ≤ x) (hxy : x ≤ y) (n : Nat) :
    rpow x n ≤ rpow y n := by
  induction n with
  | zero => rw [rpow_zero, rpow_zero]; exact Rat.le_refl
  | succ n ih =>
      rw [rpow_succ, rpow_succ]
      have hy0 : 0 ≤ y := Rat.le_trans hx hxy
      have hm1 := Rat.mul_le_mul_of_nonneg_left ih hx
      have hm2 := Rat.mul_le_mul_of_nonneg_right hxy (rpow_nonneg hy0 n)
      grind

theorem rpow_le_one {x : Rat} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (n : Nat) :
    rpow x n ≤ 1 := by
  induction n with
  | zero => rw [rpow_zero]; exact Rat.le_refl
  | succ n ih =>
      rw [rpow_succ]
      have h1 : rpow x n * x ≤ rpow x n * 1 :=
        Rat.mul_le_mul_of_nonneg_left hx1 (rpow_nonneg hx0 n)
      rw [Rat.mul_one] at h1
      exact Rat.le_trans h1 ih

/-- `sum f J = ∑_{j=0}^{J-1} f j`. -/
def sum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | J + 1 => sum f J + f J

/-- `sumSq f J = ∑_{j=0}^{J-1} f j ^ 2`. -/
def sumSq (f : Nat → Rat) (J : Nat) : Rat :=
  sum (fun j => f j * f j) J

/-- `sumPow f k J = ∑_{j=0}^{J-1} f j ^ k`. -/
def sumPow (f : Nat → Rat) (k : Nat) (J : Nat) : Rat :=
  sum (fun j => rpow (f j) k) J

theorem sum_congr {f g : Nat → Rat} (h : ∀ j, f j = g j) (J : Nat) :
    sum f J = sum g J := by
  induction J with
  | zero => rfl
  | succ J ih =>
      simp only [sum, ih, h J]

theorem sum_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ sum f J := by
  induction J with
  | zero => simp [sum]
  | succ J ih =>
      simp only [sum]
      exact Rat.add_nonneg ih (hf J)

theorem sumSq_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (J : Nat) :
    0 ≤ sumSq f J :=
  sum_nonneg (fun j => Rat.mul_nonneg (hf j) (hf j)) J

theorem sumPow_nonneg {f : Nat → Rat} (hf : ∀ j, 0 ≤ f j) (k J : Nat) :
    0 ≤ sumPow f k J :=
  sum_nonneg (fun j => rpow_nonneg (hf j) k) J

theorem sum_add (f g : Nat → Rat) (J : Nat) :
    sum (fun j => f j + g j) J = sum f J + sum g J := by
  induction J with
  | zero => simp [sum, Rat.add_zero]
  | succ J ih =>
      simp only [sum, ih]
      grind

theorem sumSq_le_sum {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j) (h1 : ∀ j, f j ≤ 1)
    (J : Nat) : sumSq f J ≤ sum f J := by
  induction J with
  | zero => simp [sumSq, sum]
  | succ J ih =>
      have hsq : f J * f J ≤ f J := by
        have hm := Rat.mul_le_mul_of_nonneg_right (h1 J) (h0 J)
        rw [Rat.one_mul] at hm
        exact hm
      simp only [sumSq, sum] at ih ⊢
      grind

/-- A finite spectrum with a vacuum eigenvalue 1 has `Z_2 ≥ 1`. -/
theorem one_le_sumSq {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j) (hfirst : f 0 = 1) :
    ∀ J, 1 ≤ J → 1 ≤ sumSq f J := by
  have hstep : ∀ K, sumSq f K ≤ sumSq f (K + 1) := by
    intro K
    have hterm : 0 ≤ f K * f K := Rat.mul_nonneg (h0 K) (h0 K)
    have hh := (Rat.add_le_add_left (c := sum (fun j => f j * f j) K)).mpr hterm
    simp [sumSq, sum]
    simpa [Rat.add_zero] using hh
  intro J hJ
  cases J with
  | zero => omega
  | succ K =>
      clear hJ
      induction K with
      | zero =>
          simp [sumSq, sum, hfirst]; grind
      | succ K ih =>
          exact Rat.le_trans ih (hstep (K + 1))

/-- Exponentiated purity sandwich: for eigen-finite `0 ≤ f j ≤ 1`, `f 0 = 1`,
`Z = sum f J`, `Z_2 = sumSq f J`, one has `Z ≤ Z^2 / Z_2 ≤ Z^2`. -/
theorem purity_sandwich_exp {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j)
    (h1 : ∀ j, f j ≤ 1) (hfirst : f 0 = 1) {J : Nat} (hJ : 1 ≤ J) :
    sum f J ≤ (sum f J) * (sum f J) / sumSq f J ∧
      (sum f J) * (sum f J) / sumSq f J ≤ (sum f J) * (sum f J) := by
  have hZ2ge1 : 1 ≤ sumSq f J := one_le_sumSq h0 hfirst J hJ
  have hZ2pos : 0 < sumSq f J := by grind
  have hZ2leZ : sumSq f J ≤ sum f J := sumSq_le_sum h0 h1 J
  have hZpos : 0 < sum f J := by
    have h := Rat.le_trans hZ2ge1 hZ2leZ
    grind
  constructor
  · refine (rat_le_div_iff' (a := sum f J) (b := sumSq f J)
      (c := (sum f J) * (sum f J)) hZ2pos).mpr ?_
    have h := Rat.mul_le_mul_of_nonneg_left hZ2leZ (Rat.le_of_lt hZpos)
    have heq : (sum f J) * (sum f J) = (sum f J) * sum f J := rfl
    grind
  · refine (rat_div_le_iff' (a := (sum f J) * (sum f J)) (b := sumSq f J)
      (c := (sum f J) * (sum f J)) hZ2pos).mpr ?_
    have hZZpos : 0 ≤ (sum f J) * (sum f J) :=
      Rat.mul_nonneg (Rat.le_of_lt hZpos) (Rat.le_of_lt hZpos)
    have h := Rat.mul_le_mul_of_nonneg_left hZ2ge1 hZZpos
    have h' : (sum f J) * (sum f J) * 1 ≤ (sum f J) * (sum f J) * sumSq f J := h
    simpa [Rat.mul_one] using h'

/-- `sum g J ^2 ≥ sumSq g J` for nonnegative `g`. -/
theorem sumSq_le_sq_sum {g : Nat → Rat} (h0 : ∀ j, 0 ≤ g j) (J : Nat) :
    sumSq g J ≤ (sum g J) * (sum g J) := by
  induction J with
  | zero => simp [sumSq, sum]
  | succ J ih =>
      have hS : 0 ≤ sum g J := sum_nonneg h0 J
      have hg : 0 ≤ g J := h0 J
      have hcross : 0 ≤ 2 * ((sum g J) * g J) := by
        have h1 : 0 ≤ (sum g J) * g J := Rat.mul_nonneg hS hg
        exact Rat.mul_nonneg (by decide : (0 : Rat) ≤ 2) h1
      have hsqeq : (sum g J + g J) * (sum g J + g J)
          = (sum g J) * (sum g J) + 2 * ((sum g J) * g J) + g J * g J := by
        grind
      simp only [sumSq, sum] at ih ⊢
      rw [hsqeq]
      grind

/-- Two-time bound: `θ(2) ≤ θ(1)^2` where `θ(t) = sum_{j≥1} λ_j^t`. -/
theorem theta_two_mul_le_square {f : Nat → Rat} (h0 : ∀ j, 0 ≤ f j) (J : Nat) :
    sumPow (fun j => f (j + 1)) 2 J ≤
      (sum (fun j => f (j + 1)) J) * (sum (fun j => f (j + 1)) J) := by
  have hfun : sumPow (fun j => f (j + 1)) 2 J = sumSq (fun j => f (j + 1)) J := by
    apply sum_congr
    intro j
    rw [rpow_two]
  rw [hfun]
  exact sumSq_le_sq_sum (fun j => h0 (j + 1)) J

/-- Sharp trace envelope: if all excited levels obey `0 ≤ f j ≤ r`, then
`∑ f_j^T ≤ r^(T-k) ∑ f_j^k` for `k ≤ T`. -/
theorem trace_envelope {f : Nat → Rat} {r : Rat} (h0 : ∀ j, 0 ≤ f j)
    (hr : ∀ j, f j ≤ r) {k T : Nat} (hkT : k ≤ T) (J : Nat) :
    sumPow f T J ≤ rpow r (T - k) * sumPow f k J := by
  induction J with
  | zero => simp [sumPow, sum]
  | succ J ih =>
      have hTsplit : T = k + (T - k) := by omega
      have hterm : rpow (f J) T ≤ rpow (f J) k * rpow r (T - k) := by
        calc rpow (f J) T = rpow (f J) (k + (T - k)) := congrArg (fun n => rpow (f J) n) hTsplit
          _ = rpow (f J) k * rpow (f J) (T - k) := rpow_add _ _ _
          _ ≤ rpow (f J) k * rpow r (T - k) :=
              Rat.mul_le_mul_of_nonneg_left
                (rpow_mono_base (h0 J) (hr J) (T - k)) (rpow_nonneg (h0 J) k)
      have hsum_step : sumPow f T (J + 1) = sumPow f T J + rpow (f J) T := rfl
      have hk_step : sumPow f k (J + 1) = sumPow f k J + rpow (f J) k := rfl
      rw [hsum_step, hk_step]
      have h1 : sumPow f T J + rpow (f J) T
          ≤ rpow r (T - k) * sumPow f k J + rpow (f J) k * rpow r (T - k) := by
        grind
      have h2 : rpow r (T - k) * sumPow f k J + rpow (f J) k * rpow r (T - k)
          = rpow r (T - k) * (sumPow f k J + rpow (f J) k) := by
        rw [Rat.mul_add, Rat.mul_comm (rpow (f J) k)]
      rw [← h2]
      exact h1

/-- Exact 4D `(1,1,1)` spin-network multiplicity
`d(n1,n2,n3) = #{(j1,j2,j3): 0≤ji≤ni, |j1-j2|≤j3≤j1+j2}`. -/
def triCount (n1 n2 n3 : Nat) : Nat :=
  (List.range (n1 + 1)).foldl (fun acc j1 =>
    (List.range (n2 + 1)).foldl (fun acc2 j2 =>
      (List.range (n3 + 1)).foldl (fun acc3 j3 =>
        if (Nat.max j1 j2 - Nat.min j1 j2 ≤ j3 ∧ j3 ≤ j1 + j2)
        then acc3 + 1 else acc3)
          acc2) acc) 0

/-- Total truncated state dimension on the `(1,1,1)` spatial slice:
`D(N) = ∑_{n1,n2,n3≤N} d(n1,n2,n3)`. -/
def dimTotal (N : Nat) : Nat :=
  (List.range (N + 1)).foldl (fun acc n1 =>
    (List.range (N + 1)).foldl (fun acc1 n2 =>
      (List.range (N + 1)).foldl (fun acc2 n3 => acc2 + triCount n1 n2 n3) acc1)
        acc) 0

theorem dimTotal_1 : dimTotal 1 = 15 := by decide
theorem dimTotal_2 : dimTotal 2 = 99 := by decide
theorem dimTotal_3 : dimTotal 3 = 421 := by decide

end YM.W38_032
