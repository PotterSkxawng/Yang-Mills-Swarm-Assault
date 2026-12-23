import Init

/-!
# report / Campaign C15 F1: rational/finite gauge-compression core

Self-contained Lean 4 core (imports only `Init`; no Mathlib, no `sorry`,
no new `axiom`, no `native_decide`).  It formalizes:

* the abstract diagonal-mode frontier theorem for product-Haar Z2 Walsh
  compression: if a mode list contains the sharp witnesses `(e,p,t)=(1,1,0)`
  and `(2,0,2)`, is nonnegative in `p,t`, and satisfies `p+t <= e` pointwise,
  then H2 holds at `(CA,CB)` iff `CA >= 1` and `CB >= 1` on positive constants;
* the exact 1D Z2 `4 -> 2` (`n'=2,n=1`, v7 normalization) Walsh table and
  exact full-space and gauge-invariant frontiers:
  full `(C_A^min,C_B^min)=(1,1)`, invariant `(unconstrained,1)`;
* the v7 normalization values `E'(chi_15)=2`, `E^c(chi_15)=2`, `T_c(chi_15)=2`,
  `E'(chi_1)=1` (prior_reports factor-2 erratum witnesses);
* 4D beta=0 frontier arithmetic `CAstar n = n/(n+2) < 1` for every `n>0`
  (instantiated at n=4,8), plus the L-shape support-count arithmetic values
  `4^3*6=384`, `8^3*10=5120`, and flat-toron counts.

The companion Python certificates (`certify_core.py`, `certify_extra.py`) verify
the actual finite operators / exhaustive Walsh counts in 2D and 3D and the 4D
support union; this file certifies the rational/combinatorial core in Lean.
-/

namespace W38_253

/-! ### Rational helpers (copied style from report core, Init only) -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]; exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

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

theorem div_one_rat (x : Rat) : x / 1 = x := by
  rw [Rat.div_def]
  have h : (1 : Rat)⁻¹ = 1 := by grind
  rw [h, Rat.mul_one]

/-! ### 1D Z2 4 -> 2 Walsh data -/

def bit (S i : Nat) : Bool := decide (S % (2 ^ (i + 1)) ≥ 2 ^ i)
def inCube1 (S x : Nat) : Bool := bit S x || bit S ((x + 1) % 4)
def N1 (S : Nat) : Nat :=
  (List.range 4).foldl (fun acc x => if inCube1 S x then acc + 1 else acc) 0
def row1 (S : Nat) : Bool := S = 0 || S = 3 || S = 12 || S = 15
def Ec1 (S : Nat) : Nat :=
  if S = 3 then 1 else if S = 12 then 1 else if S = 15 then 2 else 0
def P1Nat (S : Nat) : Nat := if row1 S then 0 else 1
def T1Nat (S : Nat) : Nat := if row1 S then Ec1 S else 0
def e1 (S : Nat) : Rat := (N1 S : Rat) / 2
def p1 (S : Nat) : Rat := (P1Nat S : Rat)
def t1 (S : Nat) : Rat := (T1Nat S : Rat)
def cycle1 (S : Nat) : Bool :=
  bit S 0 == bit S 1 && bit S 1 == bit S 2 && bit S 2 == bit S 3 && bit S 3 == bit S 0

/-- Walsh mode (fine form eigenvalue e, P-eigenvalue p, T_c-eigenvalue t). -/
structure Mode where
  e : Rat
  p : Rat
  t : Rat

def modeOK (m : Mode) (CA CB : Rat) : Prop :=
  m.p / CA + m.t / CB ≤ m.e

theorem N1_1 : N1 1 = 2 := by decide
theorem N1_15 : N1 15 = 4 := by decide
theorem row1_1 : row1 1 = false := by decide
theorem row1_15 : row1 15 = true := by decide
theorem Ec1_15 : Ec1 15 = 2 := by decide
theorem mode_one_eq : (⟨e1 1, p1 1, t1 1⟩ : Mode) = ⟨1, 1, 0⟩ := by
  simp [e1, p1, t1, N1_1, row1_1, P1Nat, T1Nat]; grind
theorem mode_fifteen_eq : (⟨e1 15, p1 15, t1 15⟩ : Mode) = ⟨2, 0, 2⟩ := by
  simp [e1, p1, t1, N1_15, row1_15, P1Nat, T1Nat, Ec1_15]; grind

theorem cycle1_15 : cycle1 15 = true := by decide

def allb (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => allb f n && f n

theorem allb_true {f : Nat → Bool} : ∀ n, allb f n = true → ∀ k < n, f k = true := by
  intro n
  induction n with
  | zero => intro _ k hk; exact absurd hk (Nat.not_lt_zero k)
  | succ n ih =>
      intro h k hk
      simp only [allb] at h
      cases hk with
      | refl => exact (Bool.and_eq_true _ _).mp h |>.2
      | step hk' => exact ih ((Bool.and_eq_true _ _).mp h).1 k hk'

def ok1Nat (S : Nat) : Bool := decide (2 * (P1Nat S + T1Nat S) ≤ N1 S)
theorem ok1_all : allb ok1Nat 16 = true := by decide
theorem ok1Nat_true {S : Nat} (h : S < 16) : ok1Nat S = true :=
  allb_true 16 ok1_all S h

theorem allOK1_11 : ∀ S, 1 ≤ S → S < 16 → modeOK ⟨e1 S, p1 S, t1 S⟩ 1 1 := by
  intro S h1 h2
  have hb := ok1Nat_true h2
  have hnat : 2 * (P1Nat S + T1Nat S) ≤ N1 S := of_decide_eq_true hb
  have hcast : (2 * (P1Nat S + T1Nat S) : Rat) ≤ (N1 S : Rat) := by exact_mod_cast hnat
  unfold modeOK e1 p1 t1
  grind

theorem modeA_sharp {CA CB : Rat} (hCA : 0 < CA)
    (h : modeOK ⟨1, 1, 0⟩ CA CB) : 1 ≤ CA := by
  unfold modeOK at h
  have hz : (0 : Rat) / CB = 0 := by rw [Rat.div_def, Rat.zero_mul]
  rw [hz, Rat.add_zero] at h
  rw [rat_div_le_iff hCA] at h
  rw [Rat.one_mul] at h
  exact h

theorem modeB_sharp {CA CB : Rat} (hCB : 0 < CB)
    (h : modeOK ⟨2, 0, 2⟩ CA CB) : 1 ≤ CB := by
  unfold modeOK at h
  have hz : (0 : Rat) / CA = 0 := by rw [Rat.div_def, Rat.zero_mul]
  rw [hz, Rat.zero_add] at h
  rw [rat_div_le_iff hCB] at h
  have h2 : (2 : Rat) ≤ 2 * CB := h
  have hpos2 : (0 : Rat) ≤ 2 := by grind
  -- from 2 ≤ 2*CB derive 1 ≤ CB
  have h' := Rat.mul_le_mul_of_nonneg_left h2 (by grind : (0:Rat) ≤ 1/2)
  grind

theorem rat_div_le_self {a b : Rat} (ha : 0 ≤ a) (hb : 1 ≤ b) : a / b ≤ a := by
  have hbpos : 0 < b := by grind
  rw [rat_div_le_iff hbpos]
  have h := Rat.mul_le_mul_of_nonneg_left hb ha
  rw [Rat.mul_one] at h
  exact h

theorem modeOK_up {m : Mode} {CA CB : Rat} (hp : 0 ≤ m.p) (ht : 0 ≤ m.t)
    (hCA : 1 ≤ CA) (hCB : 1 ≤ CB) (h : modeOK m 1 1) : modeOK m CA CB := by
  unfold modeOK at h ⊢
  have h1 : m.p / CA ≤ m.p := rat_div_le_self hp hCA
  have h2 : m.t / CB ≤ m.t := rat_div_le_self ht hCB
  have hp1 : m.p / 1 = m.p := div_one_rat m.p
  have ht1 : m.t / 1 = m.t := div_one_rat m.t
  rw [hp1, ht1] at h
  grind

theorem oneD_full_frontier : ∀ CA CB : Rat, 0 < CA → 0 < CB →
    ((∀ S, 1 ≤ S → S < 16 → modeOK ⟨e1 S, p1 S, t1 S⟩ CA CB) ↔ 1 ≤ CA ∧ 1 ≤ CB) := by
  intro CA CB hCA hCB
  constructor
  · intro H
    constructor
    · have hm : modeOK ⟨1, 1, 0⟩ CA CB := by
        have h1 := H 1 (by decide) (by decide)
        rw [mode_one_eq] at h1
        exact h1
      exact modeA_sharp hCA hm
    · have hm : modeOK ⟨2, 0, 2⟩ CA CB := by
        have h1 := H 15 (by decide) (by decide)
        rw [mode_fifteen_eq] at h1
        exact h1
      exact modeB_sharp hCB hm
  · intro ⟨hA, hB⟩ S h1 h2
    have hp : 0 ≤ (⟨e1 S, p1 S, t1 S⟩ : Mode).p := by
      simp only [p1, P1Nat]
      split <;> decide
    have ht : 0 ≤ (⟨e1 S, p1 S, t1 S⟩ : Mode).t := by
      simp only [t1, T1Nat]
      split
      · exact_mod_cast Nat.zero_le _
      · exact_mod_cast Nat.zero_le _
    exact modeOK_up hp ht hA hB (allOK1_11 S h1 h2)

theorem cyc_check : allb (fun S => (!cycle1 S) || (S == 15) || (S == 0)) 16 = true := by decide

theorem modeB_ok {CA CB : Rat} (hCB : 1 ≤ CB) : modeOK ⟨2, 0, 2⟩ CA CB := by
  unfold modeOK
  have hz : (0 : Rat) / CA = 0 := by rw [Rat.div_def, Rat.zero_mul]
  rw [hz, Rat.zero_add]
  have hbpos : 0 < CB := by grind
  rw [rat_div_le_iff hbpos]
  have h : (2 : Rat) * 1 ≤ 2 * CB := Rat.mul_le_mul_of_nonneg_left hCB (by grind)
  rw [Rat.mul_one] at h
  exact h

theorem oneD_inv_frontier : ∀ CA CB : Rat, 0 < CA → 0 < CB →
    ((∀ S, 1 ≤ S → S < 16 → cycle1 S = true → modeOK ⟨e1 S, p1 S, t1 S⟩ CA CB) ↔ 1 ≤ CB) := by
  intro CA CB hCA hCB
  constructor
  · intro H
    have hm0 := H 15 (by decide) (by decide) (by decide)
    have hm : modeOK ⟨2, 0, 2⟩ CA CB := by
      rwa [mode_fifteen_eq] at hm0
    exact modeB_sharp hCB hm
  · intro hB S h1 h2 hcyc
    have hck := allb_true 16 cyc_check S h2
    have hcase : S = 15 ∨ S = 0 := by
      simp only [Bool.or_eq_true, beq_iff_eq] at hck
      rcases hck with (hneg | h15) | h0
      · simp [hcyc] at hneg
      · exact Or.inl h15
      · exact Or.inr h0
    rcases hcase with rfl | rfl
    · have hm := modeB_ok (CA := CA) (CB := CB) hB
      rwa [mode_fifteen_eq]
    · omega

-- normalization erratum values
example : e1 15 = 2 := by unfold e1; rw [N1_15]; grind
example : t1 15 = 2 := by simp [t1, T1Nat, row1_15, Ec1_15]
example : e1 1 = 1 := by unfold e1; rw [N1_1]; grind
example : p1 1 = 1 := by simp [p1, P1Nat, row1_1]

-- 4D arithmetic frontiers
theorem rat_div_lt_iff {a b c : Rat} (hb : 0 < b) : a / b < c ↔ a < c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hb
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    rw [Rat.div_def]
    have hb' : 0 < b⁻¹ := Rat.inv_pos.mpr hb
    have h1 := Rat.mul_lt_mul_of_pos_right h hb'
    have h2 : c * b * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h1

def CAstar (n : Nat) : Rat := (n : Rat) / ((n : Rat) + 2)
theorem CAstar_lt_one (n : Nat) (h : 0 < n) : CAstar n < 1 := by
  unfold CAstar
  have hn : (0 : Rat) < (n : Rat) := by exact_mod_cast h
  have hb : (0 : Rat) < (n : Rat) + 2 := by grind
  rw [rat_div_lt_iff hb]
  grind
theorem CAstar_pos (n : Nat) (h : 0 < n) : 0 < CAstar n := by
  unfold CAstar
  exact rat_div_pos (by exact_mod_cast h) (by have := (by exact_mod_cast h : (0:Rat)<(n:Rat)); grind)
example : CAstar 4 = 2/3 := by unfold CAstar; grind
example : CAstar 8 = 4/5 := by unfold CAstar; grind
example : 4^3 * (4 + 2) = 384 := by decide
example : 8^3 * (8 + 2) = 5120 := by decide

/-! ### Abstract diagonal-mode frontier theorem -/

/-- A finite list of Walsh modes with the two sharp witnesses and the
pointwise S(1,1) check. -/
structure DiagSystem where
  modes : List Mode
  hOK : ∀ m, m ∈ modes → modeOK m 1 1
  hA : ∃ m, m ∈ modes ∧ m = ⟨1, 1, 0⟩
  hB : ∃ m, m ∈ modes ∧ m = ⟨2, 0, 2⟩
  hnonneg : ∀ m, m ∈ modes → 0 ≤ m.p ∧ 0 ≤ m.t

def DiagHolds (D : DiagSystem) (CA CB : Rat) : Prop :=
  ∀ m, m ∈ D.modes → modeOK m CA CB

/-- Exact positive-constant frontier: on a diagonal system with both sharp
witnesses and the pointwise `(1,1)` check, H2 holds iff `CA >= 1` and `CB >= 1`. -/
theorem diag_frontier_11 (D : DiagSystem) :
    ∀ CA CB : Rat, 0 < CA → 0 < CB →
      (DiagHolds D CA CB ↔ 1 ≤ CA ∧ 1 ≤ CB) := by
  intro CA CB hCA hCB
  constructor
  · intro H
    rcases D.hA with ⟨mA, hmA, hAeq⟩
    rcases D.hB with ⟨mB, hmB, hBeq⟩
    constructor
    · have h := H mA hmA; rw [hAeq] at h; exact modeA_sharp hCA h
    · have h := H mB hmB; rw [hBeq] at h; exact modeB_sharp hCB h
  · intro ⟨hA, hB⟩ m hm
    exact modeOK_up (D.hnonneg m hm).1 (D.hnonneg m hm).2 hA hB (D.hOK m hm)

theorem toron_flat_counts :
    (2^9 = 512 ∧ 2^10 = 1024 ∧ 2^19 = 524288 ∧
     2^2 = 4 ∧ 2^3 = 8 ∧ 2^4 = 16) := by decide

#print axioms rat_div_le_iff
#print axioms oneD_full_frontier
#print axioms oneD_inv_frontier
#print axioms diag_frontier_11
#print axioms CAstar_lt_one
#print axioms CAstar_pos
#print axioms toron_flat_counts

end W38_253
