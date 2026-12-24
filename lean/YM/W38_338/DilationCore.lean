import Init

/-!
# YM.W38_338.DilationCore

Exact rational/finite core for Campaign C20 (dilation defect, (UPT), positive towers).
Pure core Lean (`Init` only; no Mathlib, no placeholder tactics, no custom axioms,
no `native_decide`).

Formalizes:
* the finite telescoping inverse of the dilation-defect operator `T f j = 16 f j - f (j+1)`;
* the geometric form of the kernel of `T`;
* exact finite-horizon inverse-weight values for monomial weights `w_p(j)=(2^p)^j`
  and the sharp constants `1/(16-2^p)`, `16+2^p` and products `17/15,9/7,5/3,3`;
* the exact `p=4` one-log defect identity and upper bound for `w_alpha(j)=16^j/(j+1)^alpha`;
* the exact coexistence-tower defect table (symbolic rational Delta), the `(R_4)` numeric
  constants, the endpoint identity, and the literal `(UCA*)` rational lower bound.
-/

namespace YM.W38_338

/-- Finite sum of the first `J` terms of `f`. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | J + 1 => psum f J + f J

@[simp] theorem psum_zero (f : Nat → Rat) : psum f 0 = 0 := rfl
@[simp] theorem psum_succ (f : Nat → Rat) (J : Nat) :
    psum f (J + 1) = psum f J + f J := rfl

/-- Dilation-defect operator on a one-sided dyadic orbit. -/
def T (f : Nat → Rat) (j : Nat) : Rat := 16 * f j - f (j + 1)

/-- Canonical inverse series truncated at horizon `J`. -/
def invF (g : Nat → Rat) (j J : Nat) : Rat :=
  psum (fun m => g (j + m) / (16 : Rat) ^ (m + 1)) J

/-- Partial inverse-weight constant at coordinate `j`, horizon `J`. -/
def KJ (w : Nat → Rat) (j J : Nat) : Rat :=
  psum (fun m => w (j + m) / ((16 : Rat) ^ (m + 1) * w j)) J

/-- Monomial weight `w_p(j) = (2^p)^j`. -/
def wpow (p : Nat) (j : Nat) : Rat := ((2 : Rat) ^ p) ^ j

/-- Logarithmic weight `w_alpha(j) = 16^j / (j+1)^alpha`. -/
def wlog (alpha : Nat) (j : Nat) : Rat :=
  (16 : Rat) ^ j / (((j + 1 : Nat) : Rat) ^ alpha)

/-- Inverse of a product in `Rat`. -/
theorem inv_mul_eq (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a * b)⁻¹ = a⁻¹ * b⁻¹ := by
  have h2 : a * b * (a⁻¹ * b⁻¹) = 1 := by
    calc a * b * (a⁻¹ * b⁻¹) = (a * a⁻¹) * (b * b⁻¹) := by grind
      _ = 1 * 1 := by rw [Rat.mul_inv_cancel a ha, Rat.mul_inv_cancel b hb]
      _ = 1 := by grind
  have hne : a * b ≠ 0 := by
    intro h
    rw [h] at h2
    grind
  calc (a * b)⁻¹ = (a * b)⁻¹ * 1 := by grind
    _ = (a * b)⁻¹ * (a * b * (a⁻¹ * b⁻¹)) := by rw [h2]
    _ = ((a * b)⁻¹ * (a * b)) * (a⁻¹ * b⁻¹) := by grind
    _ = 1 * (a⁻¹ * b⁻¹) := by rw [Rat.inv_mul_cancel (a * b) hne]
    _ = a⁻¹ * b⁻¹ := by grind

/-- **Finite telescoping identity**: `T` applied to the truncated inverse leaves a
boundary term `-g(j+J)/16^J`. -/
theorem telescope (g : Nat → Rat) (j J : Nat) :
    16 * invF g j J - invF g (j + 1) J
      = g j - g (j + J) / (16 : Rat) ^ J := by
  induction J with
  | zero =>
      simp only [invF, psum_zero, Nat.add_zero, Rat.pow_zero]
      rw [Rat.div_def]
      grind
  | succ J ih =>
      have h1 : invF g j (J + 1)
          = invF g j J + g (j + J) / (16 : Rat) ^ (J + 1) := rfl
      have h2 : invF g (j + 1) (J + 1)
          = invF g (j + 1) J + g (j + 1 + J) / (16 : Rat) ^ (J + 1) := rfl
      have hidx : j + (J + 1) = j + J + 1 := by omega
      have hidx2 : j + 1 + J = j + J + 1 := by omega
      rw [h1, h2, hidx2, hidx]
      have hsplit : 16 * (invF g j J + g (j + J) / (16 : Rat) ^ (J + 1))
          - (invF g (j + 1) J + g (j + J + 1) / (16 : Rat) ^ (J + 1))
          = (16 * invF g j J - invF g (j + 1) J)
            + (16 * (g (j + J) / (16 : Rat) ^ (J + 1))
              - g (j + J + 1) / (16 : Rat) ^ (J + 1)) := by grind
      rw [hsplit, ih]
      have hpow : (16 : Rat) ^ (J + 1) = (16 : Rat) ^ J * 16 := Rat.pow_succ 16 J
      rw [hpow]
      rw [Rat.div_def, Rat.div_def, Rat.div_def]
      have h16 : (16 : Rat) ≠ 0 := by grind
      have hp : (16 : Rat) ^ J ≠ 0 := Rat.ne_of_gt (Rat.pow_pos (by grind) (n := J))
      rw [inv_mul_eq ((16 : Rat) ^ J) 16 hp h16]
      have hc : (16 : Rat) * 16⁻¹ = 1 := Rat.mul_inv_cancel 16 h16
      have hc2 : (16 : Rat) ^ J * ((16 : Rat) ^ J)⁻¹ = 1 := Rat.mul_inv_cancel _ hp
      grind

/-- If the boundary term vanishes, `T` inverts the truncated series exactly. -/
theorem finite_inverse (g : Nat → Rat) (j J : Nat)
    (h : g (j + J) = 0) :
    T (fun k => invF g k J) j = g j := by
  unfold T
  rw [telescope]
  rw [h]
  simp only [Rat.div_def, Rat.zero_mul]
  grind

/-- Solutions of `T f = 0` on a whole orbit are geometric with ratio `16`. -/
theorem kernel_geometric (f : Nat → Rat) (hf : ∀ j, T f j = 0) :
    ∀ j, f j = (16 : Rat) ^ j * f 0 := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
      have hstep : (16 : Rat) * f j = f (j + 1) := by
        have h := hf j
        unfold T at h
        grind
      rw [← hstep, ih, Rat.pow_succ]
      grind

/-- Sharp forward ratio `16 + 2^p` attained at the signed two-coordinate extremal. -/
theorem forward_extremal (p : Nat) :
    (16 * wpow p 0 - (-(wpow p 1))) / wpow p 0 = 16 + (2 : Rat) ^ p := by
  unfold wpow
  rw [Rat.pow_succ]
  simp only [Rat.pow_zero, Rat.div_def]
  grind

/-- Exact sharp constants table for `p=0,1,2,3`. -/
theorem sharp_table :
    ((16 : Rat) + (2 : Rat) ^ 0) * (1 / (16 - (2 : Rat) ^ 0)) = 17 / 15 ∧
    ((16 : Rat) + (2 : Rat) ^ 1) * (1 / (16 - (2 : Rat) ^ 1)) = 9 / 7 ∧
    ((16 : Rat) + (2 : Rat) ^ 2) * (1 / (16 - (2 : Rat) ^ 2)) = 5 / 3 ∧
    ((16 : Rat) + (2 : Rat) ^ 3) * (1 / (16 - (2 : Rat) ^ 3)) = 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [Rat.div_def] <;> grind

/-- The `p=4` one-log defect identity: `T w_1 (j) = 16 w_2(j) (j+1)/(j+2)`,
attained asymptotically with ratio `-> 1`. -/
theorem p4_defect_identity (j : Nat) :
    16 * wlog 1 j - wlog 1 (j + 1)
      = 16 * wlog 2 j * (((j + 1 : Nat) : Rat) / (((j + 2 : Nat) : Rat))) := by
  unfold wlog
  rw [Rat.pow_succ]
  have h1 : (((j + 1 : Nat) : Rat)) ≠ 0 := by
    exact_mod_cast Nat.succ_ne_zero j
  have h2 : (((j + 2 : Nat) : Rat)) ≠ 0 := by
    exact_mod_cast Nat.succ_ne_zero (j + 1)
  have hidx : j + 1 + 1 = j + 2 := by omega
  rw [hidx]
  simp only [Rat.div_def, Rat.pow_one] at h1 h2 ⊢
  grind

/-- The `p=4` sharp ratio: `(T w_1 j)/(16 w_2 j) = (j+1)/(j+2) ≤ 1`. -/
theorem p4_sharp_ratio (j : Nat) :
    16 * wlog 1 j - wlog 1 (j + 1)
      ≤ 16 * wlog 2 j := by
  rw [p4_defect_identity]
  have hc : (0 : Rat) ≤ 16 * wlog 2 j := by
    unfold wlog
    have hnum : (0 : Rat) ≤ (16 : Rat) ^ j := Rat.le_of_lt (Rat.pow_pos (by grind) (n := j))
    have hden : (0 : Rat) < (((j + 1 : Nat) : Rat)) ^ 2 := by
      exact_mod_cast Nat.pow_pos (Nat.succ_pos j)
    have hinv : (0 : Rat) ≤ ((((j + 1 : Nat) : Rat)) ^ 2)⁻¹ :=
      Rat.le_of_lt (Rat.inv_pos.mpr hden)
    have hdiv : (0 : Rat) ≤ (16 : Rat) ^ j / (((j + 1 : Nat) : Rat)) ^ 2 := by
      rw [Rat.div_def]
      exact Rat.mul_nonneg hnum hinv
    exact Rat.mul_nonneg (by grind) hdiv
  have hfrac : (((j + 1 : Nat) : Rat) / (((j + 2 : Nat) : Rat))) ≤ 1 := by
    have hd : (0 : Rat) < ((j + 2 : Nat) : Rat) := by
      exact_mod_cast Nat.succ_pos (j + 1)
    have hnum : ((j + 1 : Nat) : Rat) ≤ ((j + 2 : Nat) : Rat) := by
      exact_mod_cast (by omega : j + 1 ≤ j + 2)
    have hinv : (0 : Rat) < (((j + 2 : Nat) : Rat))⁻¹ := Rat.inv_pos.mpr hd
    calc (((j + 1 : Nat) : Rat) / (((j + 2 : Nat) : Rat)))
        = ((j + 1 : Nat) : Rat) * (((j + 2 : Nat) : Rat))⁻¹ := rfl
      _ ≤ ((j + 2 : Nat) : Rat) * (((j + 2 : Nat) : Rat))⁻¹ :=
          Rat.mul_le_mul_of_nonneg_right hnum (Rat.le_of_lt hinv)
      _ = 1 := Rat.mul_inv_cancel _ (Rat.ne_of_gt hd)
  have hmono := Rat.mul_le_mul_of_nonneg_left hfrac hc
  rw [Rat.mul_one] at hmono
  exact hmono

/-- Coexistence tower: `G_r(2^k) = d` for `k >= r`, `0` otherwise. -/
def Gt (d : Rat) (r k : Nat) : Rat := if r ≤ k then d else 0

/-- Canonical residual at rung `k`: `rho = G_N - G_K`. -/
def rhoT (d : Rat) (N K k : Nat) : Rat := Gt d N k - Gt d K k

/-- Defect `D_N - D_K = 16 rho(k) - rho(k+1)`. -/
def defectT (d : Rat) (N K k : Nat) : Rat :=
  16 * rhoT d N K k - rhoT d N K (k + 1)

/-- Exact coexistence defect table (reproduces the report-274 table). -/
theorem coexistence_defect_before (d : Rat) (N K k : Nat) (hKN : K < N)
    (h : k + 1 = K) : defectT d N K k = d := by
  unfold defectT rhoT Gt
  rw [h]
  have h1 : ¬ (N ≤ k) := by omega
  have h2 : ¬ (K ≤ k) := by omega
  have h3 : K ≤ k + 1 := by omega
  have h4 : ¬ (N ≤ k + 1) := by omega
  simp only [if_neg h1, if_neg h2, if_neg h4, if_pos h3]
  grind

theorem coexistence_defect_mid (d : Rat) (N K k : Nat) (hKN : K < N)
    (h1 : K ≤ k) (h2 : k + 1 < N) : defectT d N K k = -15 * d := by
  unfold defectT rhoT Gt
  have hn1 : ¬ (N ≤ k) := by omega
  have hn2 : ¬ (N ≤ k + 1) := by omega
  have hk1 : K ≤ k := h1
  have hk2 : K ≤ k + 1 := by omega
  simp only [if_neg hn1, if_pos hk1, if_neg hn2, if_pos hk2]
  grind

theorem coexistence_defect_end (d : Rat) (N K k : Nat) (hKN : K < N)
    (hk : K ≤ k) (h : k + 1 = N) : defectT d N K k = -16 * d := by
  unfold defectT rhoT Gt
  rw [h]
  have hn1 : ¬ (N ≤ k) := by omega
  have hk1 : K ≤ k := hk
  have hkN : K ≤ k + 1 := by omega
  have hnN : N ≤ k + 1 := by omega
  simp only [if_neg hn1, if_pos hk1, if_pos hkN, if_pos hnN]
  grind

theorem coexistence_defect_after (d : Rat) (N K k : Nat) (hKN : K < N)
    (h : N ≤ k) : defectT d N K k = 0 := by
  unfold defectT rhoT
  have hNk : N ≤ k := h
  have hNk1 : N ≤ k + 1 := by omega
  have hKk : K ≤ k := by omega
  have hKk1 : K ≤ k + 1 := by omega
  have hA : Gt d N k = d := by unfold Gt; exact if_pos hNk
  have hA1 : Gt d N (k + 1) = d := by unfold Gt; exact if_pos hNk1
  have hB : Gt d K k = d := by unfold Gt; exact if_pos hKk
  have hB1 : Gt d K (k + 1) = d := by unfold Gt; exact if_pos hKk1
  rw [hA, hA1, hB, hB1]
  grind

/-- Numerical bounds certifying the `(R_4)` constant `C_4 = 10` once
`|Delta(1)| < 5663/10000` (exact `Delta(1)` interval is certified by `certify_c20.py`). -/
theorem coexistence_R4_constants :
    (15 : Rat) * (5663 / 10000) < 10 ∧
    (16 : Rat) * (5663 / 10000) < 10 ∧
    (5663 : Rat) / 10000 < 10 / 16 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [Rat.div_def] <;> grind

/-- The `(R_4)` endpoint identity `S_K^4 x_K = 1` at `S_K = 2^K`, `x_K = 2^{-4K}`. -/
theorem endpoint_identity (K : Nat) :
    (2 : Rat) ^ (4 * K) * (1 / (2 : Rat) ^ (4 * K)) = 1 := by
  have hne : (2 : Rat) ^ (4 * K) ≠ 0 :=
    Rat.ne_of_gt (Rat.pow_pos (by grind) (n := 4 * K))
  rw [Rat.div_def, Rat.one_mul]
  exact Rat.mul_inv_cancel _ hne

/-- Exact rational lower bound for the literal `(UCA*)` counterexample:
`D >= 256 log(101/100) >= 256(1/100 - 1/20000) = 1592/625 > 2/137`. -/
theorem literal_UCA_counterexample :
    (1592 : Rat) / 625 > 2 / 137 := by
  simp only [Rat.div_def]
  grind

/-! ### Erratum witness for the weighted criterion

For `w_j = 32^j = 16^j * 2^j` one has `R(w)=32 < ∞` (so `T` is bounded on
`X_w`), `K(w)=∞` (row series `(1/16)∑ 2^m` diverges), `T` is surjective:
the explicit preimage of `g=w` is `F_j = 16^j(1-2^j)/16` with
`|F_j|/w_j <= 1/16`, and `T` is non-injective because `f_j=16^j` lies in
`X_w` (ratio `2^{-j}`) and is a nonzero kernel vector.  This refutes
"K(w)=∞ ⇒ T not onto" (report-276 Thm 1(b)) and "T onto ⇒ a_j→0, K(w)<∞"
(report-274 Thm A(c) parenthetical/statement), while the bijectivity criterion
`T bijective (bounded) ⇔ K(w)<∞` survives (proof in REPORT.md). -/

def w32 (j : Nat) : Rat := (32 : Rat) ^ j

def F32pre (j : Nat) : Rat := (16 : Rat) ^ j * (1 - (2 : Rat) ^ j) / 16

def K16 (j : Nat) : Rat := (16 : Rat) ^ j

theorem pow32_eq (j : Nat) :
    (32 : Rat) ^ j = (16 : Rat) ^ j * (2 : Rat) ^ j := by
  induction j with
  | zero => grind
  | succ j ih =>
      rw [Rat.pow_succ 32 j, Rat.pow_succ 16 j, Rat.pow_succ 2 j, ih]
      grind

theorem w32_preimage (j : Nat) : T F32pre j = w32 j := by
  have h16 : (16 : Rat) ≠ 0 := by grind
  have hc : (16 : Rat) * 16⁻¹ = 1 := Rat.mul_inv_cancel 16 h16
  have hL : ∀ X : Rat, 16 * (X * 16⁻¹) = X := by
    intro X
    calc 16 * (X * 16⁻¹) = (16 * X) * 16⁻¹ := by rw [Rat.mul_assoc]
      _ = (X * 16) * 16⁻¹ := by rw [Rat.mul_comm 16 X]
      _ = X * (16 * 16⁻¹) := by rw [Rat.mul_assoc]
      _ = X * 1 := by rw [hc]
      _ = X := by grind
  have hR : ∀ X : Rat, (X * 16) * 16⁻¹ = X := by
    intro X
    calc (X * 16) * 16⁻¹ = X * (16 * 16⁻¹) := by rw [Rat.mul_assoc]
      _ = X * 1 := by rw [hc]
      _ = X := by grind
  unfold T F32pre w32
  rw [Rat.pow_succ 16 j, Rat.pow_succ 2 j]
  simp only [Rat.div_def]
  have h1 : 16 * (((16 : Rat) ^ j * (1 - (2 : Rat) ^ j)) * 16⁻¹)
      = (16 : Rat) ^ j * (1 - (2 : Rat) ^ j) := hL _
  have hsecond : (((16 : Rat) ^ j * 16) * (1 - (2 : Rat) ^ j * 2)) * 16⁻¹
      = ((16 : Rat) ^ j * (1 - (2 : Rat) ^ j * 2)) * (16 * 16⁻¹) := by grind
  rw [h1, hsecond, hc]
  rw [pow32_eq j]
  grind

theorem kernel16 (j : Nat) : T K16 j = 0 := by
  unfold T K16
  rw [Rat.pow_succ 16 j]
  grind

end YM.W38_338
