import Init
import YM.EWilsonFiniteCore.CertData

/-!
# YM.EWilsonFiniteCore.Core - machine-checked finite rational core of the E_WILSON atom contract

Campaign C04 formalization lane F1. Pure Lean 4 (`import Init` only; no Mathlib, no `sorry`,
no `axiom`, no `native_decide`). Every theorem is finite rational algebra, a quantifier
witness, or a conditional consumer algebra identity. Nothing here proves actual 4D SU(2)
Wilson `E_WILSON`, `(B_*)`, mass gap, H2 or Clay; those remain OPEN.

Core content:
* Smith E-gap constants `C_* = 1708/25`, `s_* = 2/137`, `q = C_* s_* = 3416/3425 < 1`;
  dyadic doubling induction `C_* δ_j <= q^{2^j}` and `δ_j <= (25/1708) q^{2^j}`.
* Defect operator algebra `T(G)(S) = 16 G(S) - G(2S)`, constant-shift rule `T(c) = 15 c`,
  exact spectator threshold `15 c <= 2/137 ↔ c <= 2/2055`, one-sided/two-sided witness,
  and alternating subsequence witness (subsequence-E does not imply eventual-E).
* Rational envelope certificate `Psi(x0) = 4510755686051960411795948830 /
  315434892055266535668205698961 < 2/137` at `x0 = 13/5000`, plus monotonicity on
  `[0, x0]` and the `E ⇔ (B_*)` rational arithmetic (`delta_10 > 1/8192 > delta_11`).
* Weighted E-handoff exact-cutoff finite lemma.
-/

namespace YM.EWilsonFiniteCore

set_option maxRecDepth 1000000

/-! ## Rational constants and MAC(2) -/

theorem cstar_pos : 0 < cstar := by unfold cstar; decide +kernel
theorem sstar_pos : 0 < sstar := by unfold sstar; decide +kernel
theorem qstar_pos : 0 < qstar := by unfold qstar; decide +kernel
theorem qstar_lt_one : qstar < 1 := by unfold qstar; decide +kernel
theorem cstar_mul_sstar : cstar * sstar = qstar := by unfold cstar sstar qstar; grind
theorem one_sub_qstar : 1 - qstar = 9 / 3425 := by unfold qstar; grind
theorem cstar_inv_mul : (25 / 1708 : Rat) * cstar = 1 := by unfold cstar; grind
theorem cstar_inv_mul_q : (25 / 1708 : Rat) * qstar = sstar := by unfold qstar sstar; grind
theorem mac2_eq : (512 : Rat) / 35072 = 2 / 137 := by decide +kernel
theorem mac2_pos : (0 : Rat) < 2 / 137 := by decide +kernel

/-! ## Spectator obstruction and one-sided/two-sided witnesses -/

theorem spectator_threshold_iff (c : Rat) :
    (15 * c ≤ 2 / 137) ↔ (c ≤ 2 / 2055) := by
  constructor
  · intro h
    have h15 : (0 : Rat) < 1 / 15 := by decide +kernel
    have hm := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt h15)
    have e1 : (1 / 15 : Rat) * (15 * c) = c := by grind
    have e2 : (1 / 15 : Rat) * (2 / 137) = 2 / 2055 := by decide +kernel
    rw [e1, e2] at hm
    exact hm
  · intro h
    have h15 : (0 : Rat) < 15 := by decide +kernel
    have hm := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt h15)
    have e2 : (15 : Rat) * (2 / 2055) = 2 / 137 := by decide +kernel
    rw [e2] at hm
    exact hm

theorem spectator_fail : (2 : Rat) / 137 < 15 * (1 / 100) := by decide +kernel

theorem spectator_negative_one_sided :
    15 * ((-1 : Rat) / 15) ≤ 2 / 137 ∧
      ¬ (-(15 * ((-1 : Rat) / 15)) ≤ 2 / 137 ∧ 15 * ((-1 : Rat) / 15) ≤ 2 / 137) := by
  constructor
  · decide +kernel
  · intro h
    have hbad : ¬ (-(15 * ((-1 : Rat) / 15)) ≤ 2 / 137) := by decide +kernel
    exact hbad h.1

/-! ## Subsequence-E versus eventual-E -/

def altD (N : Nat) : Rat := if N % 2 = 0 then 0 else 3 / 20

theorem alt_subsequence_E : ∀ K : Nat, ∃ N, K ≤ N ∧ altD N ≤ sstar := by
  intro K
  refine ⟨2 * K, by omega, ?_⟩
  have hmod : (2 * K) % 2 = 0 := by omega
  unfold altD sstar
  rw [if_pos hmod]
  decide +kernel

theorem alt_not_eventual : ¬ ∃ K : Nat, ∀ N, K ≤ N → altD N ≤ sstar := by
  intro h
  rcases h with ⟨K, hK⟩
  have h1 := hK (2 * K + 1) (by omega)
  have hmod : ¬ ((2 * K + 1) % 2 = 0) := by omega
  unfold altD sstar at h1
  rw [if_neg hmod] at h1
  have hbad : ¬ ((3 : Rat) / 20 ≤ 2 / 137) := by decide +kernel
  exact hbad h1

/-! ## Defect operator algebra and bulk cancellation -/

def Tdef (G : Rat → Rat) (S : Rat) : Rat := 16 * G S - G (2 * S)

theorem Tdef_const (c S : Rat) : Tdef (fun _ => c) S = 15 * c := by
  unfold Tdef; grind

theorem Tdef_sub (A B : Rat → Rat) (S : Rat) :
    Tdef (fun X => A X - B X) S = Tdef A S - Tdef B S := by
  unfold Tdef; grind

def bulk (F S : Rat) : Rat := F * (S * S * S * S)

theorem bulk_cancel (F S : Rat) : 16 * bulk F S = bulk F (2 * S) := by
  unfold bulk
  grind

theorem Tdef_bulk (B G : Rat → Rat) (S : Rat) (hB : 16 * B S = B (2 * S)) :
    Tdef (fun X => B X + G X) S = Tdef G S := by
  unfold Tdef
  rw [Rat.mul_add, hB]
  grind

/-! ## Dyadic defect doubling recurrence -/

def qpow : Nat → Rat
  | 0 => qstar
  | j + 1 => qpow j * qpow j

theorem qpow_nonneg_le_one : ∀ j, 0 ≤ qpow j ∧ qpow j ≤ 1 := by
  intro j
  induction j with
  | zero => exact ⟨Rat.le_of_lt qstar_pos, Rat.le_of_lt qstar_lt_one⟩
  | succ k ih =>
      have hnn : 0 ≤ qpow k * qpow k := Rat.mul_nonneg ih.1 ih.1
      have hle : qpow k * qpow k ≤ (1 : Rat) * qpow k :=
        Rat.mul_le_mul_of_nonneg_right ih.2 ih.1
      have hone : (1 : Rat) * qpow k = qpow k := Rat.one_mul _
      refine ⟨by simp [qpow, hnn], ?_⟩
      simp only [qpow]
      exact Rat.le_trans hle (by rw [hone]; exact ih.2)

theorem qpow_le_one (j : Nat) : qpow j ≤ 1 := (qpow_nonneg_le_one j).2

theorem qpow_step_le : ∀ k, qpow (k + 1) ≤ qpow k := by
  intro k
  have h := qpow_nonneg_le_one k
  have hm := Rat.mul_le_mul_of_nonneg_right h.2 h.1
  have hone : (1 : Rat) * qpow k = qpow k := Rat.one_mul _
  rw [hone] at hm
  exact hm

theorem qpow_le_qstar_succ : ∀ k, qpow (k + 1) ≤ qstar := by
  intro k
  induction k with
  | zero => exact qpow_step_le 0
  | succ m ih => exact Rat.le_trans (qpow_step_le (m + 1)) ih

theorem qpow_le_qstar : ∀ j, 1 ≤ j → qpow j ≤ qstar := by
  intro j hj
  cases j with
  | zero => omega
  | succ k => exact qpow_le_qstar_succ k

theorem sq_le_sq {a b : Rat} (ha : 0 ≤ a) (hab : a ≤ b) : a * a ≤ b * b := by
  have hb : 0 ≤ b := Rat.le_trans ha hab
  have h1 : a * a ≤ b * a := Rat.mul_le_mul_of_nonneg_right hab ha
  have h2 : b * a ≤ b * b := Rat.mul_le_mul_of_nonneg_left hab hb
  exact Rat.le_trans h1 h2

theorem dyadic_doubling_aux (δ : Nat → Rat)
    (h0 : 0 ≤ δ 0) (hle : δ 0 ≤ sstar)
    (hpos : ∀ j, 0 ≤ δ j)
    (hrec : ∀ j, δ (j + 1) ≤ cstar * (δ j * δ j)) :
    ∀ j, cstar * δ j ≤ qpow j := by
  intro j
  induction j with
  | zero =>
      have hm := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt cstar_pos)
      rw [cstar_mul_sstar] at hm
      exact hm
  | succ k ih =>
      have hm := Rat.mul_le_mul_of_nonneg_left (hrec k) (Rat.le_of_lt cstar_pos)
      have hrew : cstar * (cstar * (δ k * δ k)) = (cstar * δ k) * (cstar * δ k) := by grind
      rw [hrew] at hm
      have hsq := sq_le_sq (Rat.mul_nonneg (Rat.le_of_lt cstar_pos) (hpos k)) ih
      have hq : qpow k * qpow k = qpow (k + 1) := by simp [qpow]
      rw [hq] at hsq
      exact Rat.le_trans hm hsq

theorem dyadic_doubling (δ : Nat → Rat)
    (h0 : 0 ≤ δ 0) (hle : δ 0 ≤ sstar)
    (hpos : ∀ j, 0 ≤ δ j)
    (hrec : ∀ j, δ (j + 1) ≤ cstar * (δ j * δ j)) :
    ∀ j, δ j ≤ (25 / 1708) * qpow j := by
  intro j
  have h := dyadic_doubling_aux δ h0 hle hpos hrec j
  have hnn : (0 : Rat) ≤ 25 / 1708 := by decide +kernel
  have hmul := Rat.mul_le_mul_of_nonneg_left h hnn
  have hleft : (25 / 1708 : Rat) * (cstar * δ j) = δ j := by
    have hinv : (25 / 1708 : Rat) * cstar = 1 := cstar_inv_mul
    grind
  rw [hleft] at hmul
  exact hmul

theorem dyadic_doubling_consequence (δ : Nat → Rat)
    (h0 : 0 ≤ δ 0) (hle : δ 0 ≤ sstar)
    (hpos : ∀ j, 0 ≤ δ j)
    (hrec : ∀ j, δ (j + 1) ≤ cstar * (δ j * δ j))
    (j : Nat) (hj : 1 ≤ j) :
    δ j ≤ sstar ∧ δ j ≤ (25 / 1708) * qpow j := by
  constructor
  · have h := dyadic_doubling δ h0 hle hpos hrec j
    have hq : qpow j ≤ qstar := qpow_le_qstar j hj
    have hnn : (0 : Rat) ≤ 25 / 1708 := by decide +kernel
    have hm := Rat.mul_le_mul_of_nonneg_left hq hnn
    rw [cstar_inv_mul_q] at hm
    exact Rat.le_trans h hm
  · exact dyadic_doubling δ h0 hle hpos hrec j

/-! ## Gap-rate rational arithmetic -/

theorem gap_truncated_log_bound :
    (2631 : Rat) / 1000000 <
      (9 / 3425) + (9 / 3425) * (9 / 3425) / 2 +
        (9 / 3425) * (9 / 3425) * (9 / 3425) / 3 := by decide +kernel

theorem clean_gap_bound_arith :
    (363 : Rat) / 50000 <
      (7237 : Rat) / 1000000 + ((7237 : Rat) / 1000000) * ((7237 : Rat) / 1000000) / 2 := by
  decide +kernel

/-! ## Rational Phi_* envelope Psi and its exact certificate -/

def psiTerm (m x : Rat) : Rat :=
  ((m * x) / (1 - m * x)) * ((m * x) / (1 - m * x))

def psi (x : Rat) : Rat :=
  2 * (8 * psiTerm 1 x + 4 * psiTerm 3 x + 2 * psiTerm 9 x + psiTerm 27 x)

theorem psi_x0_value : psi x0 = bigFrac := by
  unfold psi psiTerm x0 bigFrac
  decide +kernel

theorem psi_x0_lt : psi x0 < 2 / 137 := by
  unfold psi psiTerm x0
  decide +kernel

theorem x0_below_inv27 : 27 * x0 < 1 := by unfold x0; decide +kernel

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  by_cases h : 0 ≤ a / b
  · exact h
  · have hlt : a / b < 0 := Rat.not_le.mp h
    rw [Rat.div_lt_iff hb] at hlt
    rw [Rat.zero_mul] at hlt
    exact absurd hlt (Rat.not_lt.mpr ha)

theorem rat_div_le_div_cross {a b c d : Rat} (hb : 0 < b) (hd : 0 < d)
    (hcross : a * d ≤ c * b) : a / b ≤ c / d := by
  by_cases h : a / b ≤ c / d
  · exact h
  · have hlt : c / d < a / b := Rat.not_le.mp h
    rw [Rat.div_lt_iff hd] at hlt
    have hm := Rat.mul_lt_mul_of_pos_right hlt hb
    have hr : ((a / b) * d) * b = a * d := by
      rw [Rat.mul_assoc (a / b) d b, Rat.mul_comm d b, ← Rat.mul_assoc (a / b) b d,
          Rat.div_mul_cancel (Rat.ne_of_gt hb)]
    rw [hr] at hm
    exact absurd hm (Rat.not_lt.mpr hcross)

theorem psi_mono_term (m x y : Rat) (hm : 0 < m) (hx : 0 ≤ x) (hxy : x ≤ y)
    (hy : m * y < 1) : psiTerm m x ≤ psiTerm m y := by
  unfold psiTerm
  have hmx0 : 0 ≤ m * x := Rat.mul_nonneg (Rat.le_of_lt hm) hx
  have hmy0 : 0 ≤ m * y := Rat.mul_nonneg (Rat.le_of_lt hm) (Rat.le_trans hx hxy)
  have hmul_le : m * x ≤ m * y := Rat.mul_le_mul_of_nonneg_left hxy (Rat.le_of_lt hm)
  have hdx : (0 : Rat) < 1 - m * x := by grind
  have hdy : (0 : Rat) < 1 - m * y := by grind
  have hcross : (m * x) * (1 - m * y) ≤ (m * y) * (1 - m * x) := by
    have e1 : (m * x) * (1 - m * y) = (m * x) + -((m * x) * (m * y)) := by
      rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_one, Rat.mul_neg]
    have e2 : (m * y) * (1 - m * x) = (m * y) + -((m * y) * (m * x)) := by
      rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_one, Rat.mul_neg]
    rw [e1, e2, Rat.mul_comm (m * y) (m * x)]
    exact (Rat.add_le_add_right (c := -((m * x) * (m * y)))).mpr hmul_le
  have hfrac : (m * x) / (1 - m * x) ≤ (m * y) / (1 - m * y) :=
    rat_div_le_div_cross hdx hdy hcross
  have hxq0 : 0 ≤ (m * x) / (1 - m * x) := rat_div_nonneg hmx0 hdx
  exact sq_le_sq hxq0 hfrac

theorem psi_mono_on_box (x : Rat) (hx0 : 0 ≤ x) (hx : x ≤ x0) : psi x ≤ psi x0 := by
  unfold psi
  have h1 : psiTerm 1 x ≤ psiTerm 1 x0 :=
    psi_mono_term 1 x x0 (by decide +kernel) hx0 hx (by unfold x0; decide +kernel)
  have h3 : psiTerm 3 x ≤ psiTerm 3 x0 :=
    psi_mono_term 3 x x0 (by decide +kernel) hx0 hx (by unfold x0; decide +kernel)
  have h9 : psiTerm 9 x ≤ psiTerm 9 x0 :=
    psi_mono_term 9 x x0 (by decide +kernel) hx0 hx (by unfold x0; decide +kernel)
  have h27 : psiTerm 27 x ≤ psiTerm 27 x0 :=
    psi_mono_term 27 x x0 (by decide +kernel) hx0 hx (by unfold x0; decide +kernel)
  have a1 := Rat.mul_le_mul_of_nonneg_left h1 (by decide +kernel : (0 : Rat) ≤ 8)
  have a3 := Rat.mul_le_mul_of_nonneg_left h3 (by decide +kernel : (0 : Rat) ≤ 4)
  have a9 := Rat.mul_le_mul_of_nonneg_left h9 (by decide +kernel : (0 : Rat) ≤ 2)
  have asum : 8 * psiTerm 1 x + 4 * psiTerm 3 x + 2 * psiTerm 9 x + psiTerm 27 x ≤
      8 * psiTerm 1 x0 + 4 * psiTerm 3 x0 + 2 * psiTerm 9 x0 + psiTerm 27 x0 := by grind
  have afinal := Rat.mul_le_mul_of_nonneg_left asum (by decide +kernel : (0 : Rat) ≤ 2)
  exact afinal

/-! ## Dyadic coverage repair: delta_10 > 1/8192 > delta_11 -/

theorem delta10_gt :
    (1 : Rat) / 8192 < (25 / 1708 : Rat) * ((3416 : Rat) / 3425) ^ 1024 := by
  decide +kernel

theorem delta11_lt :
    (25 / 1708 : Rat) * ((3416 : Rat) / 3425) ^ 2048 < (1 : Rat) / 8192 := by
  decide +kernel

/-! ## Weighted E-handoff exact cutoff (finite algebra) -/

theorem weighted_handoff_cutoff
    (D : Nat → Rat) (Dinf W δ : Rat) (x : Nat → Rat) (K : Nat)
    (hW : 0 ≤ W) (hdec : ∀ N, K ≤ N → x N ≤ x K)
    (hWx : W * x K ≤ δ - Dinf)
    (h : ∀ N, Rat.abs (D N - Dinf) ≤ W * x N) :
    ∀ N, K ≤ N → D N ≤ δ := by
  intro N hN
  have h1 := h N
  have hxle := hdec N hN
  have hmul : W * x N ≤ W * x K := Rat.mul_le_mul_of_nonneg_left hxle hW
  have hbound : Rat.abs (D N - Dinf) ≤ δ - Dinf := Rat.le_trans h1 (Rat.le_trans hmul hWx)
  have hnn : 0 ≤ δ - Dinf := Rat.le_trans Rat.abs_nonneg hbound
  have hleabs : D N - Dinf ≤ Rat.abs (D N - Dinf) := by
    by_cases hc : 0 ≤ D N - Dinf
    · rw [Rat.abs_of_nonneg hc]
      exact Rat.le_refl
    · have hneg : D N - Dinf < 0 := by grind
      have hle0 : D N - Dinf ≤ 0 := Rat.le_of_lt hneg
      have hxneg : 0 ≤ -(D N - Dinf) := by grind
      rw [Rat.abs_of_nonpos hle0]
      exact Rat.le_trans hle0 hxneg
  have hmain : D N - Dinf ≤ δ - Dinf := Rat.le_trans hleabs hbound
  grind

end YM.EWilsonFiniteCore
