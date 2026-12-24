import Init

/-!
# YM.W38F1.C22

Self-contained Lean 4 core (imports `Init` only; no Mathlib, no `sorry`, no
custom `axiom`, no `native_decide`) formalizing the rational/finite core of
Campaign C22 (wall bridges SC-W/FT-W, finite groups, BP_loc):

1. `ftw_counterexample_A`: rational certificate that the literal FT-W
   condition fails for the finite positive spectrum `{1, e^{-1}}` in the flux
   sector.  Uses only the elementary log bounds `log(1+r) >= r/(1+r)` and
   `log(1+r^2) <= r^2` plus the rational bracket `367/1000 <= r <= 368/1000`.
2. `finite_group_defect_arith`: if `L >= 1/2` then `15 L > 2/137`; combined
   with the finite-group count `N_G >= |G| k(G) >= 2|G|` (Python certificate
   over 20 group tables) and `log 2 >= 1/2` this gives
   `D = 15 log(N_G/|G|) >= 15 log 2 > 2/137` for every nontrivial finite group.
3. `optimizer_boundary_cross`: kernel-checked rational certificate for the
   report-340 boundary optimizer `K_bdy = K0 + 2 K1 + 8 K1/(1-a)` (the report-286
   printed `K0 + 6 K1` at `a = 0` is wrong; see `K_printed_wrong`).
4. Kernel-evaluated commuting-4-tuple counts for concrete nonabelian group
   tables `Q8` (736) and abelian controls `Z2` (16), `Z3` (81), plus
   `N_G >= 2|G|` instances.
-/

namespace YM.W38F1.C22

/-! ## Rational helpers -/

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_le_iff (a b c : Rat) (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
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

theorem rat_le_div_iff (a b c : Rat) (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  have hcne : c ≠ 0 := Rat.ne_of_gt hc
  have hbc : (b / c) * c = b := by
    rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ hcne, Rat.mul_one]
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    rwa [hbc] at h1
  · intro h
    have hcinv : 0 < c⁻¹ := (Rat.inv_pos).mpr hc
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hcinv)
    have h2 : (a * c) * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hcne, Rat.mul_one]
    rw [h2] at h1
    rw [Rat.div_def]
    exact h1

theorem rat_lt_of_lt_of_le {a b c : Rat} (h : a < b) (hbc : b ≤ c) : a < c := by
  refine Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans (Rat.le_of_lt h) hbc, ?_⟩
  intro hca
  exact (Rat.not_le.mpr h) (Rat.le_trans hbc hca)

theorem rat_div_le_div_cross {a b c d : Rat} (hb : 0 < b) (hd : 0 < d)
    (h : a * d ≤ c * b) : a / b ≤ c / d := by
  rw [rat_le_div_iff (a / b) c d hd]
  rw [Rat.div_def]
  have hbi0 : 0 ≤ b⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hb)
  have hmul := Rat.mul_le_mul_of_nonneg_right h hbi0
  have hcomm : a * d * b⁻¹ = a * b⁻¹ * d := by
    rw [Rat.mul_assoc a d b⁻¹, Rat.mul_assoc a b⁻¹ d, Rat.mul_comm d b⁻¹]
  have h2 : c * b * b⁻¹ = c := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
  rw [hcomm, h2] at hmul
  exact hmul

/-! ## 1. Literal FT-W counterexample A (rational lower bound) -/

/-- Rational core: if `r` lies in `[367/1000, 368/1000]`,
`L1 >= r/(1+r)` and `L2 <= r^2`, then `15 (2 L1 - L2) > 2/137`. -/
theorem ftw_counterexample_A (r L1 L2 : Rat)
    (hrlo : (367 : Rat) / 1000 ≤ r)
    (hrhi : r ≤ (368 : Rat) / 1000)
    (hL1 : r / (1 + r) ≤ L1)
    (hL2 : L2 ≤ r * r) :
    (2 : Rat) / 137 < 15 * (2 * L1 - L2) := by
  have hr0 : (0 : Rat) ≤ r := by grind
  have h1r : 0 < 1 + r := by grind
  have hr368 : (0 : Rat) ≤ (368 : Rat) / 1000 := by grind
  have hr2 : r * r ≤ ((368 : Rat) / 1000) * ((368 : Rat) / 1000) := by
    have h1 : r * r ≤ ((368 : Rat) / 1000) * r :=
      Rat.mul_le_mul_of_nonneg_right hrhi hr0
    have h2 : ((368 : Rat) / 1000) * r ≤
        ((368 : Rat) / 1000) * ((368 : Rat) / 1000) :=
      Rat.mul_le_mul_of_nonneg_left hrhi hr368
    exact Rat.le_trans h1 h2
  have hfrac_lo : (367 : Rat) / 1000 / (1 + (367 : Rat) / 1000) ≤ r / (1 + r) := by
    apply rat_div_le_div_cross
    · exact (show (0 : Rat) < 1 + 367 / 1000 by grind)
    · exact h1r
    · grind
  have hL1lo : (367 : Rat) / 1000 / (1 + (367 : Rat) / 1000) ≤ L1 :=
    Rat.le_trans hfrac_lo hL1
  have hL2hi : L2 ≤ ((368 : Rat) / 1000) * ((368 : Rat) / 1000) :=
    Rat.le_trans hL2 hr2
  have h2L1 : 2 * ((367 : Rat) / 1000 / (1 + (367 : Rat) / 1000)) ≤ 2 * L1 :=
    Rat.mul_le_mul_of_nonneg_left hL1lo (show (0 : Rat) ≤ 2 by grind)
  have hnum : (2 : Rat) / 137 <
      15 * (2 * ((367 : Rat) / 1000 / (1 + (367 : Rat) / 1000))
        - ((368 : Rat) / 1000) * ((368 : Rat) / 1000)) := by grind
  have hlow : 15 * (2 * ((367 : Rat) / 1000 / (1 + (367 : Rat) / 1000))
        - ((368 : Rat) / 1000) * ((368 : Rat) / 1000))
      ≤ 15 * (2 * L1 - L2) := by
    have hsub : 2 * ((367 : Rat) / 1000 / (1 + (367 : Rat) / 1000))
          - ((368 : Rat) / 1000) * ((368 : Rat) / 1000) ≤ 2 * L1 - L2 := by grind
    exact Rat.mul_le_mul_of_nonneg_left hsub (show (0 : Rat) ≤ 15 by grind)
  exact rat_lt_of_lt_of_le hnum hlow

/-! ## 2. Finite-group defect arithmetic -/

/-- `D = 15 log(N_G/|G|) >= 15 log 2 >= 15/2 > 2/137`. -/
theorem finite_group_defect_arith (L : Rat) (h : (1 : Rat) / 2 ≤ L) :
    (2 : Rat) / 137 < 15 * L := by
  have h1 : (2 : Rat) / 137 < 15 * (1 / 2) := by grind
  have h2 : 15 * ((1 : Rat) / 2) ≤ 15 * L :=
    Rat.mul_le_mul_of_nonneg_left h (show (0 : Rat) ≤ 15 by grind)
  exact rat_lt_of_lt_of_le h1 h2

/-! ## 3. Optimizer boundary (report-340 Prop. 2.1) and erratum -/

/-- `K(u) = K0 + 2 K1 + 4 u K1/(u - (1+a))`. -/
def Kof (K0 K1 a u : Rat) : Rat :=
  K0 + 2 * K1 + 4 * u * K1 / (u - (1 + a))

theorem boundary_poly_nonneg (u u0 : Rat) (hu : 2 ≤ u)
    (hu0a : 1 ≤ u0) (hu0b : u0 ≤ 2) :
    u * (2 - u0) * (2 - u0) / 2 ≤ (u - u0) * (u - u0) := by
  have hid : (u - u0) * (u - u0) - u * (2 - u0) * (2 - u0) / 2
      = (u - 2) * (u - 2) + (u - 2) * (2 - u0 * u0 / 2) := by grind
  have hu2 : (0 : Rat) ≤ u - 2 := by grind
  have hsq : (0 : Rat) ≤ (u - 2) * (u - 2) := Rat.mul_nonneg hu2 hu2
  have hu0nonneg : (0 : Rat) ≤ u0 := by grind
  have hu0sq1 : u0 * u0 ≤ 2 * u0 := Rat.mul_le_mul_of_nonneg_right hu0b hu0nonneg
  have hu0sq2 : 2 * u0 ≤ 2 * 2 :=
    Rat.mul_le_mul_of_nonneg_left hu0b (show (0 : Rat) ≤ 2 by grind)
  have hu0sq : u0 * u0 ≤ 2 * 2 := Rat.le_trans hu0sq1 hu0sq2
  have hdiv : u0 * u0 / 2 ≤ 2 :=
    (rat_div_le_iff (u0 * u0) 2 2 (show (0 : Rat) < 2 by grind)).mpr hu0sq
  have h2 : (0 : Rat) ≤ 2 - u0 * u0 / 2 := by grind
  have hprod : (0 : Rat) ≤ (u - 2) * (2 - u0 * u0 / 2) := Rat.mul_nonneg hu2 h2
  have hsum : (0 : Rat) ≤ (u - 2) * (u - 2) + (u - 2) * (2 - u0 * u0 / 2) :=
    Rat.add_nonneg hsq hprod
  rw [Rat.le_iff_sub_nonneg, hid]
  exact hsum

/-- Boundary derivative-sign certificate: under the report-340 boundary
threshold `16 (1+a) K1 <= n0 (1-a)^2`, the logarithmic derivative of the
margin-scale objective is nonpositive on `u >= 2`, i.e.
`8 K1 (1+a) u <= n0 (u - (1+a))^2`. -/
theorem optimizer_boundary_cross {a K1 n0 u : Rat}
    (ha0 : 0 ≤ a) (ha1 : a < 1) (hK1 : 0 ≤ K1) (hn0 : 0 < n0)
    (hu : 2 ≤ u)
    (hthr : 16 * (1 + a) * K1 ≤ n0 * (1 - a) * (1 - a)) :
    8 * K1 * (1 + a) * u ≤ n0 * (u - (1 + a)) * (u - (1 + a)) := by
  have hu0a : (1 : Rat) ≤ 1 + a := by grind
  have hu0b : 1 + a ≤ 2 := by grind
  have hpoly := boundary_poly_nonneg u (1 + a) hu hu0a hu0b
  have hthr2 : 8 * K1 * (1 + a) * 2 ≤ n0 * (1 - a) * (1 - a) := by grind
  have hthr3 : 8 * K1 * (1 + a) ≤ n0 * (1 - a) * (1 - a) / 2 := by
    have h2pos : (0 : Rat) < 2 := by grind
    exact (rat_le_div_iff (8 * K1 * (1 + a)) (n0 * (1 - a) * (1 - a)) 2 h2pos).mpr
      (by grind)
  have hu0 : (0 : Rat) ≤ u := by grind
  have hstep : 8 * K1 * (1 + a) * u ≤
      (n0 * (1 - a) * (1 - a) / 2) * u :=
    Rat.mul_le_mul_of_nonneg_right hthr3 hu0
  have hnn : (0 : Rat) ≤ n0 := Rat.le_of_lt hn0
  have hfinal : (n0 * (1 - a) * (1 - a) / 2) * u ≤
      n0 * (u - (1 + a)) * (u - (1 + a)) := by
    have h1 := Rat.mul_le_mul_of_nonneg_left hpoly hnn
    have e1 : n0 * (u * (2 - (1 + a)) * (2 - (1 + a)) / 2) =
        n0 * (1 - a) * (1 - a) / 2 * u := by grind
    have e2 : n0 * ((u - (1 + a)) * (u - (1 + a))) =
        n0 * (u - (1 + a)) * (u - (1 + a)) := by rw [Rat.mul_assoc]
    rw [e1, e2] at h1
    exact h1
  exact Rat.le_trans hstep hfinal

theorem Kof_boundary_value : Kof 0 (1 / 8) 0 2 = 5 / 4 := by
  unfold Kof; grind

theorem K_printed_wrong : (0 : Rat) + 6 * (1 / 8) = 3 / 4 := by grind

/-! ## 4. Kernel-evaluated commuting 4-tuple counts on finite group tables -/

/-- Count commuting 4-tuples `(a,b,c,d)` in `{0,...,n-1}^4` for the
multiplication `m` on `Nat` labels, by structural fuel recursion. -/
def commD (n : Nat) (m : Nat → Nat → Nat) (a b c : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 =>
      let d := n - (k + 1)
      (if m a b = m b a ∧ m a c = m c a ∧ m a d = m d a ∧
          m b c = m c b ∧ m b d = m d b ∧ m c d = m d c then 1 else 0)
        + commD n m a b c k

def commC (n : Nat) (m : Nat → Nat → Nat) (a b : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => commD n m a b (n - (k + 1)) n + commC n m a b k

def commB (n : Nat) (m : Nat → Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => commC n m a (n - (k + 1)) n + commB n m a k

def commA (n : Nat) (m : Nat → Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => commB n m (n - (k + 1)) n + commA n m k

def countComm4 (n : Nat) (m : Nat → Nat → Nat) : Nat := commA n m n

def z2mul (a b : Nat) : Nat := (a + b) % 2
def z3mul (a b : Nat) : Nat := (a + b) % 3

theorem z2_comm4_count : countComm4 2 z2mul = 16 := by decide
theorem z3_comm4_count : countComm4 3 z3mul = 81 := by decide
theorem z2_count_ge_two_order : 2 * 2 ≤ countComm4 2 z2mul := by decide
theorem z3_count_ge_two_order : 2 * 3 ≤ countComm4 3 z3mul := by decide

/-- Quaternion group `Q8` on labels `2*b + s` (`b in 0..3` basis
`1,i,j,k`; `s in 0..1` sign). -/
def q8basisNext (a : Nat) : Nat := if a = 1 then 2 else if a = 2 then 3 else 1

def q8basisMul (a b : Nat) : Nat := Nat.xor a b

def q8basisSign (a b : Nat) : Nat :=
  if a = 0 then 0
  else if b = 0 then 0
  else if a = b then 1
  else if b = q8basisNext a then 0
  else 1

def q8mul (x y : Nat) : Nat :=
  let a := x / 2
  let sa := x % 2
  let b := y / 2
  let sb := y % 2
  let sp := sa + sb + q8basisSign a b
  let prod := q8basisMul a b
  2 * prod + (sp % 2)

theorem q8_comm4_count : countComm4 8 q8mul = 736 := by decide
theorem q8_count_ge_two_order : 2 * 8 ≤ countComm4 8 q8mul := by decide

end YM.W38F1.C22
