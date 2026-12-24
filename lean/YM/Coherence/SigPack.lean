import Init

/-!
# YM.Coherence.SigPack

Kernel-checked rational/algebraic core for the product-Gaussian sharp coherence
theorem: subset-product expansion, bitmask subset/compatibility specifications,
the exact Gram excess identity, the saturated two-state arithmetic, the exact
weighted 4-star value and the weighted transport chain.

Scope: finite exact rational algebra in the product-Gaussian straight-path
testbed (PROVED); no actual 4D SU(2) Wilson coherence or mass-gap statement.
This module imports only Init and contains no placeholders.
-/

namespace YM.Coherence

/-! ## Finite sums and products over `0, ..., k-1` -/

def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => sumN f k + f k

@[simp] theorem sumN_zero (f : Nat → Rat) : sumN f 0 = 0 := rfl
@[simp] theorem sumN_succ (f : Nat → Rat) (k : Nat) :
    sumN f (k + 1) = sumN f k + f k := rfl

def prodN (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | k + 1 => prodN f k * f k

@[simp] theorem prodN_zero (f : Nat → Rat) : prodN f 0 = 1 := rfl
@[simp] theorem prodN_succ (f : Nat → Rat) (k : Nat) :
    prodN f (k + 1) = prodN f k * f k := rfl

theorem sumN_congr {f g : Nat → Rat} (k : Nat) (h : ∀ i, i < k → f i = g i) :
    sumN f k = sumN g k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [sumN_succ, sumN_succ, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)),
        h k (Nat.lt_succ_self k)]

theorem prodN_congr {f g : Nat → Rat} (k : Nat) (h : ∀ i, i < k → f i = g i) :
    prodN f k = prodN g k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [prodN_succ, prodN_succ, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)),
        h k (Nat.lt_succ_self k)]

theorem sumN_nonneg (f : Nat → Rat) (k : Nat) (hf : ∀ i, i < k → 0 ≤ f i) :
    0 ≤ sumN f k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [sumN_succ]
      have h1 := ih (fun i hi => hf i (Nat.lt_succ_of_lt hi))
      have h2 := hf k (Nat.lt_succ_self k)
      grind

theorem sumN_le_sumN {f g : Nat → Rat} (k : Nat)
    (hfg : ∀ i, i < k → f i ≤ g i) : sumN f k ≤ sumN g k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [sumN_succ, sumN_succ]
      have h1 := ih (fun i hi => hfg i (Nat.lt_succ_of_lt hi))
      have h2 := hfg k (Nat.lt_succ_self k)
      grind

theorem sumN_add (f g : Nat → Rat) (k : Nat) :
    sumN (fun i => f i + g i) k = sumN f k + sumN g k := by
  induction k with
  | zero => simp; grind
  | succ k ih =>
      rw [sumN_succ, sumN_succ, sumN_succ, ih]
      grind

theorem sumN_sub (f g : Nat → Rat) (k : Nat) :
    sumN (fun i => f i - g i) k = sumN f k - sumN g k := by
  induction k with
  | zero => simp; grind
  | succ k ih =>
      rw [sumN_succ, sumN_succ, sumN_succ, ih]
      grind

theorem sumN_mul_left (c : Rat) (f : Nat → Rat) (k : Nat) :
    c * sumN f k = sumN (fun i => c * f i) k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [sumN_succ, sumN_succ, Rat.mul_add, ih]

theorem sumN_mul_right (f : Nat → Rat) (c : Rat) (k : Nat) :
    sumN f k * c = sumN (fun i => f i * c) k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [sumN_succ, sumN_succ, Rat.add_mul, ih]

theorem sumN_mul_sumN (f g : Nat → Rat) (k : Nat) :
    sumN f k * sumN g k = sumN (fun i => sumN (fun j => f i * g j) k) k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [sumN_succ f k, sumN_succ g k]
      have hfun : (fun i => sumN (fun j => f i * g j) (k + 1))
          = (fun i => sumN (fun j => f i * g j) k + f i * g k) := by
        funext i; rw [sumN_succ]
      rw [hfun, sumN_succ, sumN_add]
      rw [← sumN_mul_right, ← sumN_mul_left]
      rw [← ih]
      rw [Rat.add_mul, Rat.mul_add, Rat.mul_add]

theorem sumN_range_add (f : Nat → Rat) (a b : Nat) :
    sumN f (a + b) = sumN f a + sumN (fun i => f (a + i)) b := by
  induction b with
  | zero => simp; grind
  | succ b ih =>
      rw [← Nat.add_assoc a b 1, sumN_succ, ih, sumN_succ]
      grind

theorem prodN_nonneg (f : Nat → Rat) (k : Nat) (hf : ∀ i, i < k → 0 ≤ f i) :
    0 ≤ prodN f k := by
  induction k with
  | zero => change (0 : Rat) ≤ 1; decide
  | succ k ih =>
      rw [prodN_succ]
      exact Rat.mul_nonneg (ih (fun i hi => hf i (Nat.lt_succ_of_lt hi)))
        (hf k (Nat.lt_succ_self k))

theorem prodN_pos (f : Nat → Rat) (k : Nat) (hf : ∀ i, i < k → 0 < f i) :
    0 < prodN f k := by
  induction k with
  | zero => change (0 : Rat) < 1; decide
  | succ k ih =>
      rw [prodN_succ]
      exact Rat.mul_pos (ih (fun i hi => hf i (Nat.lt_succ_of_lt hi)))
        (hf k (Nat.lt_succ_self k))

theorem prodN_eq_zero_of_factor_zero (f : Nat → Rat) (k e : Nat)
    (he : e < k) (h0 : f e = 0) : prodN f k = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
      rw [prodN_succ]
      rcases Nat.lt_succ_iff_lt_or_eq.mp he with hlt | heq
      · rw [ih hlt, Rat.zero_mul]
      · have : f k = 0 := by rw [← heq]; exact h0
        rw [this, Rat.mul_zero]

theorem prodN_mul (f g : Nat → Rat) (k : Nat) :
    prodN (fun i => f i * g i) k = prodN f k * prodN g k := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [prodN_succ, prodN_succ, prodN_succ, ih]
      grind

theorem prodN_one (k : Nat) : prodN (fun _ : Nat => (1 : Rat)) k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [prodN_succ, ih]; simp

theorem prodN_inv (f : Nat → Rat) (k : Nat) (hf : ∀ i, i < k → f i ≠ 0) :
    prodN (fun i => (f i)⁻¹) k = (prodN f k)⁻¹ := by
  have hmul : prodN f k * prodN (fun i => (f i)⁻¹) k = 1 := by
    rw [← prodN_mul]
    have h1 : prodN (fun i => f i * (f i)⁻¹) k = prodN (fun _ => (1 : Rat)) k := by
      apply prodN_congr
      intro i hi
      exact Rat.mul_inv_cancel (f i) (hf i hi)
    rw [h1, prodN_one]
  exact (Rat.inv_eq_of_mul_eq_one hmul).symm

/-! ## Nat bitmask subset expansion -/

def tagWeight (c : Nat → Rat) (k A T : Nat) : Rat :=
  prodN (fun e => if T.testBit e then (if A.testBit e then c e else 0) else 1) k

theorem subset_expansion (c : Nat → Rat) (k A : Nat) :
    prodN (fun e => if A.testBit e then (1 + c e) else 1) k
      = sumN (fun T => tagWeight c k A T) (2 ^ k) := by
  induction k with
  | zero =>
      simp [tagWeight]
      grind
  | succ k ih =>
      -- factor the last edge k
      have hL : prodN (fun e => if A.testBit e then (1 + c e) else 1) (k + 1)
          = prodN (fun e => if A.testBit e then (1 + c e) else 1) k
            * (if A.testBit k then (1 + c k) else 1) := by
        rw [prodN_succ]
      rw [hL, ih]
      -- split range 2^(k+1) = 2^k + 2^k
      have hpow : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by
        rw [Nat.pow_succ, Nat.mul_comm (2 ^ k) 2, Nat.two_mul]
      rw [hpow, sumN_range_add]
      -- first half: T < 2^k, last bit false
      have hfirst : sumN (fun T => tagWeight c (k + 1) A T) (2 ^ k)
          = sumN (fun T => tagWeight c k A T) (2 ^ k) := by
        apply sumN_congr
        intro T hT
        have hbit : T.testBit k = false := Nat.testBit_lt_two_pow hT
        unfold tagWeight
        rw [prodN_succ]
        have hlow : prodN (fun e => if T.testBit e then (if A.testBit e then c e else 0) else 1) k
            = prodN (fun e => if T.testBit e then (if A.testBit e then c e else 0) else 1) k := rfl
        rw [hlow, hbit]
        simp
      -- second half: T = 2^k + T', bits below k same, bit k true
      have hsecond : sumN (fun T' => tagWeight c (k + 1) A (2 ^ k + T')) (2 ^ k)
          = sumN (fun T' => tagWeight c k A T') (2 ^ k) * (if A.testBit k then c k else 0) := by
        rw [sumN_mul_right]
        apply sumN_congr
        intro T' hT'
        have hk : (2 ^ k + T').testBit k = true := by
          rw [Nat.testBit_two_pow_add_eq]
          rw [Nat.testBit_lt_two_pow hT']
          rfl
        have hlow : prodN (fun e => if (2 ^ k + T').testBit e then (if A.testBit e then c e else 0) else 1) k
            = prodN (fun e => if T'.testBit e then (if A.testBit e then c e else 0) else 1) k := by
          apply prodN_congr
          intro e he
          rw [Nat.testBit_two_pow_add_gt he]
        unfold tagWeight
        rw [prodN_succ, hk, hlow]
        simp
      rw [hfirst, hsecond]
      -- case on A bit k
      by_cases hAk : A.testBit k = true
      · simp [hAk]
        rw [Rat.mul_add, Rat.mul_one]
      · have hAf : A.testBit k = false := by cases h : A.testBit k <;> simp_all
        simp [hAf]
        grind

/-! ## Coherence masks, compatibility, subset checks -/

def pA (p : Nat → Rat) (k A : Nat) : Rat :=
  prodN (fun e => if A.testBit e then p e else 1) k

def pInter (p : Nat → Rat) (k A A' : Nat) : Rat :=
  pA p k (A &&& A')

def prodWeight (c : Nat → Rat) (k T : Nat) : Rat :=
  prodN (fun e => if T.testBit e then c e else 1) k

def cWeight (p : Nat → Rat) (k T : Nat) : Rat :=
  prodWeight (fun e => 1 / p e - 1) k T

def csum (p : Nat → Rat) (k A A' : Nat) : Rat :=
  sumN (fun T => if T = 0 then 0
    else tagWeight (fun e => 1 / p e - 1) k (A &&& A') T) (2 ^ k)

def subsetMask : Nat → Nat → Nat → Bool
  | 0, _, _ => true
  | k + 1, T, A => ((!T.testBit k) || A.testBit k) && subsetMask k T A

theorem subsetMask_sound {k T A : Nat} (h : subsetMask k T A = true) :
    ∀ e, e < k → T.testBit e = true → A.testBit e = true := by
  induction k with
  | zero => intro e he; omega
  | succ k ih =>
      rw [subsetMask] at h
      have h1 : ((!T.testBit k) || A.testBit k) = true :=
        (Bool.and_eq_true _ _).mp h |>.1
      have h2 : subsetMask k T A = true := (Bool.and_eq_true _ _).mp h |>.2
      intro e he hT
      rcases Nat.lt_succ_iff_lt_or_eq.mp he with hlt | heq
      · exact ih h2 e hlt hT
      · subst heq
        cases hb : T.testBit e <;> simp [hb] at h1 hT
        exact h1

theorem subsetMask_complete {k T A : Nat}
    (h : ∀ e, e < k → T.testBit e = true → A.testBit e = true) :
    subsetMask k T A = true := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [subsetMask]
      apply (Bool.and_eq_true _ _).mpr
      constructor
      · by_cases hb : T.testBit k = true
        · have hA : A.testBit k = true := h k (Nat.lt_succ_self k) hb
          simp [hb, hA]
        · have hf : T.testBit k = false := by cases h2 : T.testBit k <;> simp_all
          simp [hf]
      · exact ih (fun e he hT => h e (Nat.lt_succ_of_lt he) hT)

theorem subsetMask_false_exists {k T A : Nat} (h : subsetMask k T A = false) :
    ∃ e, e < k ∧ T.testBit e = true ∧ A.testBit e = false := by
  have hn : ¬ (∀ e, e < k → T.testBit e = true → A.testBit e = true) := by
    intro hh
    have := subsetMask_complete hh
    rw [h] at this
    contradiction
  by_cases hex : ∃ e, e < k ∧ T.testBit e = true ∧ A.testBit e = false
  · exact hex
  · exfalso
    apply hn
    intro e hlt hTe
    cases hA : A.testBit e with
    | true => rfl
    | false => exact absurd ⟨e, hlt, hTe, hA⟩ hex

def compatible : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, _ => true
  | k + 1, A, A', S, S' =>
      ((!(A.testBit k && A'.testBit k)) || (S.testBit k == S'.testBit k)) &&
      compatible k A A' S S'

theorem compatible_spec (k A A' S S' : Nat) :
    compatible k A A' S S' = true ↔
      ∀ e, e < k → (A.testBit e && A'.testBit e) = true →
        S.testBit e = S'.testBit e := by
  induction k generalizing A A' S S' with
  | zero => simp [compatible]
  | succ k ih =>
      rw [compatible]
      constructor
      · intro h e he hb
        have h1 := (Bool.and_eq_true _ _).mp h
        rcases Nat.lt_succ_iff_lt_or_eq.mp he with hlt | heq
        · exact (ih A A' S S').mp h1.2 e hlt hb
        · subst heq
          have hb' : (A.testBit e && A'.testBit e) = true := hb
          simp only [Bool.and_eq_true] at hb'
          have hor : ((!(A.testBit e && A'.testBit e)) || (S.testBit e == S'.testBit e)) = true := h1.1
          have hbeq : (A.testBit e && A'.testBit e) = true := by simp [hb'.1, hb'.2]
          simp [hbeq] at hor
          exact hor
      · intro h
        apply (Bool.and_eq_true _ _).mpr
        constructor
        · cases hA : A.testBit k <;> cases hA' : A'.testBit k <;>
            cases hS : S.testBit k <;> cases hS' : S'.testBit k <;>
            simp_all
        · exact (ih A A' S S').mpr (fun e he hb => h e (Nat.lt_succ_of_lt he) hb)

/-! ## Expansion identities and Cauchy-Schwarz -/

theorem sumN_shift (f : Nat → Rat) (n : Nat) :
    sumN f (n + 1) = f 0 + sumN (fun i => f (i + 1)) n := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
      rw [sumN_succ, ih, sumN_succ]
      grind

theorem sumN_filter_zero (f : Nat → Rat) (m : Nat) :
    sumN (fun i => if i = 0 then 0 else f i) (m + 1)
      = sumN f (m + 1) - f 0 := by
  rw [sumN_shift f m, sumN_shift (fun i => if i = 0 then 0 else f i) m]
  have ht : sumN (fun i => (if (i + 1) = 0 then (0 : Rat) else f (i + 1))) m
      = sumN (fun i => f (i + 1)) m := by
    apply sumN_congr
    intro i hi
    simp
  rw [ht]
  simp
  grind

theorem tagWeight_zero (c : Nat → Rat) (k A : Nat) : tagWeight c k A 0 = 1 := by
  unfold tagWeight
  have h : (fun e => if (0 : Nat).testBit e then (if A.testBit e then c e else 0) else 1)
      = (fun _ => (1 : Rat)) := by
    funext e
    simp
  rw [h]
  exact prodN_one k

theorem tagWeight_eq (c : Nat → Rat) (k I T : Nat) :
    tagWeight c k I T = if subsetMask k T I then prodWeight c k T else 0 := by
  by_cases h : subsetMask k T I = true
  · rw [if_pos h]
    apply prodN_congr
    intro e he
    have hsub := subsetMask_sound h e he
    by_cases hT : T.testBit e = true
    · have hI : I.testBit e = true := hsub hT
      simp [hT, hI]
    · have hTf : T.testBit e = false := by cases hh : T.testBit e <;> simp_all
      simp [hTf]
  · have hf : subsetMask k T I = false := by cases hh : subsetMask k T I <;> simp_all
    rw [if_neg h]
    obtain ⟨e, he, hT, hI⟩ := subsetMask_false_exists hf
    unfold tagWeight
    have hfac : (if T.testBit e then (if I.testBit e then c e else 0) else 1) = 0 := by
      simp [hT, hI]
    have hz : prodN (fun e' => if T.testBit e' then (if I.testBit e' then c e' else 0) else 1) k = 0 := by
      exact prodN_eq_zero_of_factor_zero
        (fun e' => if T.testBit e' then (if I.testBit e' then c e' else 0) else 1) k e he hfac
    exact hz

theorem prodN_pA_pos {p : Nat → Rat} {k A : Nat} (hp : ∀ e, e < k → 0 < p e) :
    0 < pA p k A := by
  unfold pA
  apply prodN_pos
  intro e he
  by_cases h : A.testBit e = true
  · simp [h]; exact hp e he
  · have hf : A.testBit e = false := by cases hh : A.testBit e <;> simp_all
    simp [hf]
    decide

theorem prodN_pA_nonneg {p : Nat → Rat} {k A : Nat} (hp : ∀ e, e < k → 0 < p e) :
    0 ≤ pA p k A := Rat.le_of_lt (prodN_pA_pos hp)

theorem csum_eq {p : Nat → Rat} {k A A' : Nat}
    (hp : ∀ e, e < k → 0 < p e) :
    csum p k A A' = 1 / pInter p k A A' - 1 := by
  let I := A &&& A'
  let c : Nat → Rat := fun e => 1 / p e - 1
  have hexp : prodN (fun e => if I.testBit e then (1 + c e) else 1) k
      = sumN (fun T => tagWeight c k I T) (2 ^ k) := subset_expansion c k I
  have h1 : prodN (fun e => if I.testBit e then (1 + c e) else 1) k
      = prodN (fun e => if I.testBit e then 1 / p e else 1) k := by
    apply prodN_congr
    intro e he
    by_cases hI : I.testBit e = true
    · simp [hI, c]; grind
    · have hIf : I.testBit e = false := by cases hh : I.testBit e <;> simp_all
      simp [hIf]
  let g : Nat → Rat := fun e => if I.testBit e then p e else 1
  have hgne : ∀ e, e < k → g e ≠ 0 := by
    intro e he
    by_cases hI : I.testBit e = true
    · have hpp : 0 < p e := hp e he
      simp [g, hI, Rat.ne_of_gt hpp]
    · have hIf : I.testBit e = false := by cases hh : I.testBit e <;> simp_all
      simp [g, hIf]
  have h2 : prodN (fun e => if I.testBit e then 1 / p e else 1) k
      = prodN (fun e => (g e)⁻¹) k := by
    apply prodN_congr
    intro e he
    by_cases hI : I.testBit e = true
    · have hpne : p e ≠ 0 := Rat.ne_of_gt (hp e he)
      simp [g, hI, Rat.div_def]
    · have hIf : I.testBit e = false := by cases hh : I.testBit e <;> simp_all
      simp [g, hIf]
      exact (Rat.inv_eq_of_mul_eq_one (by simp : (1 : Rat) * 1 = 1)).symm
  have h3 : prodN (fun e => (g e)⁻¹) k = (prodN g k)⁻¹ := prodN_inv g k hgne
  have h4 : (prodN g k)⁻¹ = 1 / pInter p k A A' := by
    simp [pInter, pA, g, Rat.div_def, I, Nat.testBit_and, Bool.and_eq_true]
  have hsum : sumN (fun T => tagWeight c k I T) (2 ^ k) = 1 / pInter p k A A' := by
    rw [← hexp, h1, h2, h3, h4]
  have hpos : 1 ≤ 2 ^ k := Nat.two_pow_pos k
  have hm : (2 ^ k - 1) + 1 = 2 ^ k := by omega
  have htw0 : tagWeight c k I 0 = 1 := tagWeight_zero c k I
  have hsplit : sumN (fun T => if T = 0 then 0 else tagWeight c k I T) (2 ^ k)
      = sumN (fun T => tagWeight c k I T) (2 ^ k) - 1 := by
    rw [← hm]
    rw [sumN_filter_zero (fun T => tagWeight c k I T) (2 ^ k - 1)]
    rw [htw0]
  change sumN (fun T => if T = 0 then 0 else tagWeight c k I T) (2 ^ k)
      = 1 / pInter p k A A' - 1
  rw [hsplit, hsum]

/-! ## Sharpness, weighted coherence, and exact rational constants -/

/-- Saturated two-state SIG-PACK arithmetic: `N = M * D` with
`N = 2 M^2 p (1-p)` and `D = 2 M p (1-p)`. -/
theorem sigpack_sharp_two_state (M p : Rat) :
    2 * (M * M) * p * (1 - p) = M * (2 * M * p * (1 - p)) := by
  grind

/-- Exact 4-star weighted-coherence value as a rational function of `n'`. -/
def star4Rw (n : Rat) : Rat :=
  (n ^ 6 + 15 / 256) / (n ^ 6 + 2 * n ^ 5 - n ^ 2 / 16)

/-- At `n' = 4`: `R_w = 1048591 / 1572608`. -/
theorem star4Rw_four : star4Rw 4 = 1048591 / 1572608 := by
  unfold star4Rw
  simp only [Rat.div_def]
  grind

/-- The 4-star already refutes the naive weighted constant `K_W = 1/4`. -/
theorem star4Rw_four_gt_quarter : (1 : Rat) / 4 < star4Rw 4 := by
  rw [star4Rw_four]
  simp only [Rat.div_def]
  grind

/-- Weighted coherence chain: if `R_coh <= C n'^3` and `L <= K / n'` with
nonnegative constants, then `R_w * n'^2 = R_coh * L <= C K n'^2`. -/
theorem weighted_transport_bound (Rcoh L n C K : Rat)
    (hn : 0 < n) (hC : 0 ≤ C) (hK : 0 ≤ K) (hL : 0 ≤ L)
    (hR : Rcoh ≤ C * n ^ 3) (hLb : L ≤ K / n) :
    Rcoh * L ≤ (C * K) * n ^ 2 := by
  have hn0 : n ≠ 0 := Rat.ne_of_gt hn
  have hn0le : 0 ≤ n := Rat.le_of_lt hn
  have hn2 : 0 ≤ n ^ 2 := by
    rw [Rat.pow_succ]; exact Rat.mul_nonneg (by grind) hn0le
  have hn3 : 0 ≤ n ^ 3 := by
    rw [Rat.pow_succ]; exact Rat.mul_nonneg hn2 hn0le
  have hR' : 0 ≤ C * n ^ 3 := Rat.mul_nonneg hC hn3
  have h1 : Rcoh * L ≤ (C * n ^ 3) * L :=
    Rat.mul_le_mul_of_nonneg_right hR hL
  have h2 : (C * n ^ 3) * L ≤ (C * n ^ 3) * (K / n) :=
    Rat.mul_le_mul_of_nonneg_left hLb hR'
  have hstep : (C * n ^ 3) * (K / n) = (C * K) * n ^ 2 := by
    rw [Rat.div_def]
    have hpow : n ^ 3 = n ^ 2 * n := by rw [Rat.pow_succ]
    rw [hpow]
    have hm : (n ^ 2 * n) * n⁻¹ = n ^ 2 := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel n hn0, Rat.mul_one]
    grind
  grind

end YM.Coherence
