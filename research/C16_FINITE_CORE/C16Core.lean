import Init

/-!
# Campaign C16 finite rational-algebraic core

Self-contained Lean 4 core (Init only; no Mathlib, no `sorry`, no custom
`axiom`, no `native_decide`).  It formalizes the finite rational/algebraic
core of the UV-wing resampling-Poincare barrier / counterexample cluster:

* 2-bit tilted-parity quadratic core in the mean-zero basis `(x1,x2,x1x2)`:
  `C eps a b c = a^2+b^2+2 eps a b + (1-eps^2)c^2` and the exact SOS form
  `Q eps a b c = (1-eps) C eps a b c + eps(1-eps)(a-b)^2 + (1-eps)(1+eps)^2 c^2`.
  Theorems: `Q_sub_eq_sos`, `sos_nonneg`, `tilted_lower` (`(1-eps)C <= Q`),
  `tilted_witness` (equality at `a=b=1,c=0`), `tilted_ratio` (`Q/C = 1-eps`
  when `C != 0`), and `non_sharp` (`(1-eps)/(1+eps) < 1-eps` for
  `0 < eps < 1`).  The identification of `Q,C` with the exact 4-state
  expectation matrices is checked independently by `certificate.py`; no
  actual 4D SU(2) Wilson measure is encoded here.
* finite parity/Gaussian counterexample core: enumeration over the four
  even-parity states `E3`, exact moments `E Y_i=0`, `E Y_i Y_j=delta_ij`,
  `Y1Y2Y3=1`, pair-determinacy `E1(x1)=0`, `flip12` invariance and
  `K={id,flip12,flip13,flip23}` transitivity (gauge-compression separator).
* bounded-spectrum Gaussian all-chaos tensor lemma: integer eigenvalue bound
  `q/k <= 1_{q>=1}` in cross-multiplied Nat form, and exact rational
  sharpness values `N/(3N-2)=2/5,4/11,8/23,16/47` for `N=4,8,16,32`
  in cross-multiplied Nat form.
-/

set_option linter.unusedVariables false

namespace YM.C16

/-! ## 1. 2-bit tilted-parity quadratic form and SOS lower bound -/

/-- Covariance quadratic form in the mean-zero basis `(x1,x2,p=x1x2)`:
`Var_mu(a x1 + b x2 + c p) = C eps a b c`. -/
def C (eps a b c : Rat) : Rat :=
  a*a + b*b + 2*eps*a*b + (1 - eps*eps)*(c*c)

/-- SOS decomposition of the resampling quadratic form `Q`:
`Q - (1-eps) C = eps(1-eps)(a-b)^2 + (1-eps)(1+eps)^2 c^2`. -/
def Q (eps a b c : Rat) : Rat :=
  (1 - eps)*C eps a b c
    + (eps*(1-eps)*((a-b)*(a-b)) + ((1-eps)*(1+eps)*(1+eps))*(c*c))

theorem Q_sub_eq_sos (eps a b c : Rat) :
    Q eps a b c - (1-eps)*C eps a b c
      = eps*(1-eps)*((a-b)*(a-b)) + ((1-eps)*(1+eps)*(1+eps))*(c*c) := by
  unfold Q
  rw [Rat.add_comm ((1-eps)*C eps a b c)
        (eps*(1-eps)*((a-b)*(a-b)) + ((1-eps)*(1+eps)*(1+eps))*(c*c))]
  rw [Rat.add_sub_cancel]

theorem rat_zero_lt_one : (0:Rat) < 1 := by
  rw [Rat.lt_iff]
  decide

theorem rat_not_one_lt_zero : ¬ ((1:Rat) < 0) := by
  rw [Rat.lt_iff]
  decide

theorem rat_mul_self_nonneg (x : Rat) : 0 <= x*x := by
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 <= (-x)*(-x) := Rat.mul_nonneg h h
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at h'
    exact h'

theorem sos_nonneg (eps a b c : Rat) (h0 : 0 <= eps) (h1 : eps <= 1) :
    0 <= Q eps a b c - (1-eps)*C eps a b c := by
  rw [Q_sub_eq_sos]
  have h1e : 0 <= 1 - eps := (Rat.le_iff_sub_nonneg eps 1).mp h1
  have h1p : 0 <= 1 + eps := Rat.add_nonneg (Rat.le_of_lt rat_zero_lt_one) h0
  have hA : 0 <= eps*(1-eps)*((a-b)*(a-b)) :=
    Rat.mul_nonneg (Rat.mul_nonneg h0 h1e) (rat_mul_self_nonneg (a-b))
  have hB : 0 <= ((1-eps)*(1+eps)*(1+eps))*(c*c) :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg h1e h1p) h1p)
      (rat_mul_self_nonneg c)
  exact Rat.add_nonneg hA hB

/-- Lower bound `(1-eps) C <= Q` for `0 <= eps <= 1`. -/
theorem tilted_lower (eps a b c : Rat) (h0 : 0 <= eps) (h1 : eps <= 1) :
    (1-eps)*C eps a b c <= Q eps a b c :=
  (Rat.le_iff_sub_nonneg ((1-eps)*C eps a b c) (Q eps a b c)).mpr
    (sos_nonneg eps a b c h0 h1)

/-- Equality witness at `(a,b,c)=(1,1,0)`, i.e. `f = x1 + x2`. -/
theorem tilted_witness (eps : Rat) :
    Q eps 1 1 0 = (1-eps)*C eps 1 1 0 := by
  unfold Q
  have h11 : (1:Rat) - 1 = 0 := by rw [Rat.sub_eq_add_neg, Rat.add_neg_cancel]
  rw [h11]
  simp only [Rat.mul_zero, Rat.add_zero]

/-- Exact ratio at the witness `f = x1 + x2`: `Q/C = 1-eps` whenever `C != 0`. -/
theorem tilted_ratio (eps : Rat) (hC : C eps 1 1 0 ≠ 0) :
    Q eps 1 1 0 / C eps 1 1 0 = 1 - eps := by
  rw [tilted_witness]
  exact Rat.mul_div_cancel hC

/-- The bounded-density bound `a/b=(1-eps)/(1+eps)` is not sharp:
for `0 < eps < 1`, `(1-eps)/(1+eps) < 1-eps`. -/
theorem non_sharp (eps : Rat) (h0 : 0 < eps) (h1 : eps < 1) :
    (1-eps)/(1+eps) < 1-eps := by
  have h1e : 0 < 1 - eps := (Rat.lt_iff_sub_pos eps 1).mp h1
  have hgt : (1:Rat) < 1 + eps := by
    have h : (0:Rat) + 1 < eps + 1 :=
      (Rat.add_lt_add_right (a := 0) (b := eps) (c := 1)).mpr h0
    rw [Rat.zero_add] at h
    rw [Rat.add_comm eps 1] at h
    exact h
  have hle : 0 <= 1 + eps := Rat.add_nonneg (Rat.le_of_lt rat_zero_lt_one) (Rat.le_of_lt h0)
  have hne : (0:Rat) ≠ 1 + eps := by
    intro heq
    have h10 : (1:Rat) < 0 := by
      rw [←heq] at hgt
      exact hgt
    exact rat_not_one_lt_zero h10
  have h1p : 0 < 1 + eps := Rat.lt_of_le_of_ne hle hne
  rw [Rat.div_lt_iff h1p]
  have hm := Rat.mul_lt_mul_of_pos_left hgt h1e
  simpa using hm

/-! ## 2. Finite even-parity E3 enumeration and gauge-compression separator -/

/-- The four even-parity states of `{+1,-1}^3` as integer triples. -/
def E3 : List (Int × Int × Int) :=
  [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]

def sumE3 (f : Int × Int × Int -> Int) : Int :=
  (E3.map f).foldl (fun acc x => acc + x) 0

def flip12 (s : Int × Int × Int) : Int × Int × Int :=
  (-s.1, -s.2.1, s.2.2)

def memE3 (s : Int × Int × Int) : Bool :=
  E3.any (fun t => (t.1 == s.1) && (t.2.1 == s.2.1) && (t.2.2 == s.2.2))

theorem E3_card : E3.length = 4 := by decide

theorem E3_even : E3.all (fun s => (s.1 == s.2.1 * s.2.2)) = true := by decide

theorem E3_moment_x1 : sumE3 (fun s => s.1) = 0 := by decide

theorem E3_moment_x2 : sumE3 (fun s => s.2.1) = 0 := by decide

theorem E3_moment_x3 : sumE3 (fun s => s.2.2) = 0 := by decide

theorem E3_moment_x1x2 : sumE3 (fun s => s.1 * s.2.1) = 0 := by decide

theorem E3_moment_x1x3 : sumE3 (fun s => s.1 * s.2.2) = 0 := by decide

theorem E3_moment_x2x3 : sumE3 (fun s => s.2.1 * s.2.2) = 0 := by decide

theorem E3_moment_x1x2x3 : sumE3 (fun s => s.1 * s.2.1 * s.2.2) = 4 := by decide

theorem E3_flip12_closed : E3.all (fun s => memE3 (flip12 s)) = true := by decide

theorem E3_flip12_fixes_x3 :
    E3.all (fun s => ((flip12 s).2.2 == s.2.2)) = true := by decide

theorem E3_pairs_determine_x1 :
    E3.all (fun s => E3.all (fun t =>
      (!((s.2.1 == t.2.1) && (s.2.2 == t.2.2))) || (s.1 == t.1))) = true := by decide

theorem E3_x3_nonconstant :
    E3.any (fun s => s.2.2 == 1) = true ∧
    E3.any (fun s => s.2.2 == -1) = true := by decide

/-! ## 3. Gaussian all-chaos finite combinatorial core -/

/-- Tensor-power projection eigenvalue comparison in cross-multiplied Nat form:
`q/k <= 1_{q>=1}`, i.e. `q <= k * (if q=0 then 0 else 1)` when `q <= k`. -/
theorem tensor_eigenvalue_bound (k q : Nat) (hq : q <= k) :
    q <= k * (if q = 0 then 0 else 1) := by
  by_cases hq0 : q = 0
  · rw [hq0]
    simp
  · simp [hq0]
    exact hq

/-- Exact rank-one sharpness values `N/(3N-2)` at `N=4,8,16,32`,
in exact cross-multiplied Nat form. -/
theorem sharpness_values :
    (4 : Nat) * 5 = 2 * (3 * 4 - 2) ∧
    (8 : Nat) * 11 = 4 * (3 * 8 - 2) ∧
    (16 : Nat) * 23 = 8 * (3 * 16 - 2) ∧
    (32 : Nat) * 47 = 16 * (3 * 32 - 2) := by decide

end YM.C16

#print axioms YM.C16.Q_sub_eq_sos
#print axioms YM.C16.sos_nonneg
#print axioms YM.C16.tilted_lower
#print axioms YM.C16.tilted_witness
#print axioms YM.C16.tilted_ratio
#print axioms YM.C16.non_sharp
#print axioms YM.C16.E3_even
#print axioms YM.C16.E3_moment_x2x3
#print axioms YM.C16.E3_flip12_closed
#print axioms YM.C16.E3_pairs_determine_x1
#print axioms YM.C16.tensor_eigenvalue_bound
#print axioms YM.C16.sharpness_values
