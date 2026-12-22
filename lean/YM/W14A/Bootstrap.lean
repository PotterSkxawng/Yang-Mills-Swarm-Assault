import Mathlib

/-!
# W14A: Abstract block-bootstrap algebra (Theorems 100/101, Corollary 102)

Standalone algebraic formalization of the block-bootstrap composition of the
One Cube reduction (`research/CORE_REDERIVATION.md` §1.8, §2.7):

* `AbstractBP V E ϖ`: `0 < ϖ` and `ϖ * V f ≤ E f` for all `f`.
* `SplitStep`: one-step split data `S(n',n; C_A, C_B)` together with the
  variance decomposition `Vfine f = Vblock f + Vcoarse (R f)`.
* `bp_step` (Theorem 100(i)), `bp_step_sum` (Theorem 100(ii)),
  `ineqA_of_split`/`ineqB_of_split`, `fine_implies_ineqA` (Theorem 100(iii)).
* `Tower`: a multi-scale tower of split steps `0 → 1 → ⋯ → K`.
* `Tower.bp_of_bp0`: induction proving `BP` at every scale with the recursive
  rate `r_0 = ϖ0`, `r_{j+1} = min (1/C_{A,j}) (r_j / C_{B,j})`.
* `Tower.uniform_rate_le`, `Tower.bp_uniform`: if `C_{A,j} ≤ C_A` and every
  tail product of `C_B` is `≤ Γ`, then the uniform rate
  `min ϖ0 (1/C_A) / Γ` works (Theorem 101 / Corollary 102 rate).
* `cor102_bp`: (H1)+(H2) ⇒ `BP` at the top scale for every `k`.

The algebra matches `YM.W13A.BlockAlgebra` (Theorem 100), re-derived
standalone here to avoid a dependency on a not-yet-built cross-agent olean
and extended to arbitrary towers.  No axioms, no `sorry`.
-/

universe u

namespace YM.W14A

/-- Abstract averaged bound: `0 < ϖ` and `ϖ * V f ≤ E f` for all `f`. -/
def AbstractBP {X : Type u} (V E : X → ℝ) (ϖ : ℝ) : Prop :=
  0 < ϖ ∧ ∀ f : X, ϖ * V f ≤ E f

theorem AbstractBP.mono {X : Type u} {V E : X → ℝ} {ϖ ϖ' : ℝ}
    (hV : ∀ f : X, 0 ≤ V f) (h : AbstractBP V E ϖ)
    (h0 : 0 < ϖ') (hle : ϖ' ≤ ϖ) : AbstractBP V E ϖ' := by
  refine ⟨h0, fun f => ?_⟩
  exact le_trans (mul_le_mul_of_nonneg_right hle (hV f)) (h.2 f)

/-- One-step split data: fine functions on `X`, coarse functions on `Y`,
coarse-graining map `R`, variance decomposition, and split inequality
`S(n', n; C_A, C_B)`. -/
structure SplitStep (X Y : Type u) (Vfine : X → ℝ) (Vcoarse : Y → ℝ)
    (Efine : X → ℝ) (Ecoarse : Y → ℝ) where
  CA : ℝ
  CB : ℝ
  hCA : 0 < CA
  hCB : 0 < CB
  R : X → Y
  Vblock : X → ℝ
  Vblock_nonneg : ∀ f : X, 0 ≤ Vblock f
  Vcoarse_nonneg : ∀ g : Y, 0 ≤ Vcoarse g
  Ecoarse_nonneg : ∀ g : Y, 0 ≤ Ecoarse g
  Vdecomp : ∀ f : X, Vfine f = Vblock f + Vcoarse (R f)
  split : ∀ f : X, Vblock f / CA + Ecoarse (R f) / CB ≤ Efine f

namespace SplitStep

variable {X Y : Type u} {Vfine Vcoarse Efine Ecoarse}
variable (S : SplitStep X Y Vfine Vcoarse Efine Ecoarse)

/-- The split inequality implies separate inequality (A) with constant `C_A`. -/
lemma ineqA_of_split (f : X) : S.Vblock f ≤ S.CA * Efine f := by
  have hsplit := S.split f
  have h1 : S.Vblock f / S.CA ≤
      S.Vblock f / S.CA + Ecoarse (S.R f) / S.CB := by
    have h2 : 0 ≤ Ecoarse (S.R f) / S.CB :=
      div_nonneg (S.Ecoarse_nonneg (S.R f)) (le_of_lt S.hCB)
    linarith
  have h3 : S.Vblock f / S.CA ≤ Efine f := le_trans h1 hsplit
  have h4 : (S.Vblock f / S.CA) * S.CA ≤ Efine f * S.CA :=
    mul_le_mul_of_nonneg_right h3 (le_of_lt S.hCA)
  calc
    S.Vblock f = (S.Vblock f / S.CA) * S.CA := by field_simp [S.hCA.ne']
    _ ≤ Efine f * S.CA := h4
    _ = S.CA * Efine f := by ring

/-- The split inequality implies separate inequality (B) with constant `C_B`. -/
lemma ineqB_of_split (f : X) : Ecoarse (S.R f) ≤ S.CB * Efine f := by
  have hsplit := S.split f
  have h1 : Ecoarse (S.R f) / S.CB ≤
      S.Vblock f / S.CA + Ecoarse (S.R f) / S.CB := by
    have h2 : 0 ≤ S.Vblock f / S.CA :=
      div_nonneg (S.Vblock_nonneg f) (le_of_lt S.hCA)
    linarith
  have h3 : Ecoarse (S.R f) / S.CB ≤ Efine f := le_trans h1 hsplit
  have h4 : (Ecoarse (S.R f) / S.CB) * S.CB ≤ Efine f * S.CB :=
    mul_le_mul_of_nonneg_right h3 (le_of_lt S.hCB)
  calc
    Ecoarse (S.R f) = (Ecoarse (S.R f) / S.CB) * S.CB := by field_simp [S.hCB.ne']
    _ ≤ Efine f * S.CB := h4
    _ = S.CB * Efine f := by ring

end SplitStep

/-- **Theorem 100(i)** (upward step, split form): coarse `BP` with parameter
`ϖc` and split inequality `S(..; C_A, C_B)` imply fine `BP` with
`min (1 / C_A) (ϖc / C_B)`. -/
theorem bp_step {X Y : Type u} {Vf : X → ℝ} {Vc : Y → ℝ} {Ef : X → ℝ} {Ec : Y → ℝ}
    (S : SplitStep X Y Vf Vc Ef Ec) {ϖc : ℝ} (hBPc : AbstractBP Vc Ec ϖc) :
    AbstractBP Vf Ef (min (1 / S.CA) (ϖc / S.CB)) := by
  refine ⟨lt_min (one_div_pos.mpr S.hCA) (div_pos hBPc.1 S.hCB), fun f => ?_⟩
  have h1 : min (1 / S.CA) (ϖc / S.CB) * S.Vblock f ≤
      (1 / S.CA) * S.Vblock f :=
    mul_le_mul_of_nonneg_right (min_le_left _ _) (S.Vblock_nonneg f)
  have h2 : min (1 / S.CA) (ϖc / S.CB) * Vc (S.R f) ≤
      (ϖc / S.CB) * Vc (S.R f) :=
    mul_le_mul_of_nonneg_right (min_le_right _ _) (S.Vcoarse_nonneg (S.R f))
  have h3 : (ϖc / S.CB) * Vc (S.R f) ≤ (1 / S.CB) * Ec (S.R f) := by
    have hinv : 0 < 1 / S.CB := one_div_pos.mpr S.hCB
    have hp := hBPc.2 (S.R f)
    calc
      (ϖc / S.CB) * Vc (S.R f) = (1 / S.CB) * (ϖc * Vc (S.R f)) := by ring
      _ ≤ (1 / S.CB) * Ec (S.R f) := mul_le_mul_of_nonneg_left hp (le_of_lt hinv)
  calc
    min (1 / S.CA) (ϖc / S.CB) * Vf f
        = min (1 / S.CA) (ϖc / S.CB) * S.Vblock f +
          min (1 / S.CA) (ϖc / S.CB) * Vc (S.R f) := by
            rw [S.Vdecomp f]; ring
    _ ≤ (1 / S.CA) * S.Vblock f + (1 / S.CB) * Ec (S.R f) :=
          add_le_add h1 (le_trans h2 h3)
    _ = S.Vblock f / S.CA + Ec (S.R f) / S.CB := by ring
    _ ≤ Ef f := S.split f

/-- **Theorem 100(ii)** (upward step, separate inequalities): if
`Vblock f ≤ CA * E' f`, `Ec (R f) ≤ CB * E' f`, and coarse `BP` holds with
parameter `ϖc`, then fine `BP` holds with `(CA + CB / ϖc)⁻¹`. -/
theorem bp_step_sum {X Y : Type u} {Vf : X → ℝ} {Vc : Y → ℝ} {Ef : X → ℝ} {Ec : Y → ℝ}
    (S : SplitStep X Y Vf Vc Ef Ec) {ϖc CA CB : ℝ}
    (hBPc : AbstractBP Vc Ec ϖc) (hCA : 0 < CA) (hCB : 0 < CB)
    (hA : ∀ f : X, S.Vblock f ≤ CA * Ef f)
    (hB : ∀ f : X, Ec (S.R f) ≤ CB * Ef f) :
    AbstractBP Vf Ef (CA + CB / ϖc)⁻¹ := by
  have hsum : 0 < CA + CB / ϖc := by
    have : 0 < CB / ϖc := div_pos hCB hBPc.1
    linarith
  refine ⟨inv_pos.mpr hsum, fun f => ?_⟩
  have hstep1 : Vf f ≤ CA * Ef f + (1 / ϖc) * Ec (S.R f) := by
    rw [S.Vdecomp f]
    have hVc : Vc (S.R f) ≤ (1 / ϖc) * Ec (S.R f) := by
      have hp := hBPc.2 (S.R f)
      have hinv : 0 < 1 / ϖc := one_div_pos.mpr hBPc.1
      calc
        Vc (S.R f) = (1 / ϖc) * (ϖc * Vc (S.R f)) := by
          field_simp [hBPc.1.ne']
        _ ≤ (1 / ϖc) * Ec (S.R f) :=
            mul_le_mul_of_nonneg_left hp (le_of_lt hinv)
    exact add_le_add (hA f) hVc
  have hstep2 : (1 / ϖc) * Ec (S.R f) ≤ (CB / ϖc) * Ef f := by
    have hinv : 0 < 1 / ϖc := one_div_pos.mpr hBPc.1
    have := mul_le_mul_of_nonneg_left (hB f) (le_of_lt hinv)
    calc
      (1 / ϖc) * Ec (S.R f) ≤ (1 / ϖc) * (CB * Ef f) := this
      _ = (CB / ϖc) * Ef f := by ring
  have hbound : Vf f ≤ (CA + CB / ϖc) * Ef f := by
    calc
      Vf f ≤ CA * Ef f + (1 / ϖc) * Ec (S.R f) := hstep1
      _ ≤ CA * Ef f + (CB / ϖc) * Ef f := by linarith
      _ = (CA + CB / ϖc) * Ef f := by ring
  have hmul := mul_le_mul_of_nonneg_left hbound (le_of_lt (inv_pos.mpr hsum))
  rw [← mul_assoc, inv_mul_cancel₀ hsum.ne', one_mul] at hmul
  exact hmul

/-- **Theorem 100(iii)**: fine `BP` with parameter `ϖ'` implies inequality
`(A)` with constant `1 / ϖ'`. -/
theorem fine_implies_ineqA {X Y : Type u} {Vf : X → ℝ} {Vc : Y → ℝ} {Ef : X → ℝ} {Ec : Y → ℝ}
    (S : SplitStep X Y Vf Vc Ef Ec) {ϖ' : ℝ}
    (h : AbstractBP Vf Ef ϖ') (f : X) : S.Vblock f ≤ (1 / ϖ') * Ef f := by
  have hle : S.Vblock f ≤ Vf f := by
    rw [S.Vdecomp f]
    exact le_add_of_nonneg_right (S.Vcoarse_nonneg (S.R f))
  have hmul : ϖ' * S.Vblock f ≤ Ef f :=
    le_trans (mul_le_mul_of_nonneg_left hle (le_of_lt h.1)) (h.2 f)
  have hmul' : S.Vblock f * ϖ' ≤ Ef f := by
    rwa [mul_comm] at hmul
  have hdiv : S.Vblock f ≤ Ef f / ϖ' := (le_div_iff₀ h.1).mpr hmul'
  calc
    S.Vblock f ≤ Ef f / ϖ' := hdiv
    _ = (1 / ϖ') * Ef f := by ring

/-- A multi-scale tower: spaces `X j`, functionals `V j, E j`, nonnegative
variance, and split steps from scale `j` to `j+1`. -/
structure Tower where
  X : ℕ → Type u
  V : ∀ j, X j → ℝ
  E : ∀ j, X j → ℝ
  V_nonneg : ∀ j (f : X j), 0 ≤ V j f
  step : ∀ j, SplitStep (X (j+1)) (X j) (V (j+1)) (V j) (E (j+1)) (E j)

namespace Tower

/-- Split constant `C_A` at step `j` (step `j` maps scale `j+1` to scale `j`). -/
def CA (T : Tower.{u}) (j : ℕ) : ℝ := (T.step j).CA

/-- Split constant `C_B` at step `j`. -/
def CB (T : Tower.{u}) (j : ℕ) : ℝ := (T.step j).CB

lemma CA_pos (T : Tower.{u}) (j : ℕ) : 0 < T.CA j := (T.step j).hCA

lemma CB_pos (T : Tower.{u}) (j : ℕ) : 0 < T.CB j := (T.step j).hCB

/-- Tail product `C_{B,j} C_{B,j+1} ⋯ C_{B,K-1}` (`= 1` for `j = K`). -/
def tail (T : Tower.{u}) (j K : ℕ) : ℝ := ∏ t ∈ Finset.range (K - j), T.CB (j + t)

lemma tail_pos (T : Tower.{u}) (j K : ℕ) : 0 < T.tail j K := by
  unfold tail
  exact Finset.prod_pos (fun t _ => T.CB_pos (j + t))

lemma tail_self (T : Tower.{u}) (K : ℕ) : T.tail K K = 1 := by
  unfold tail
  simp

lemma tail_succ (T : Tower.{u}) {j K : ℕ} (hj : j ≤ K) :
    T.tail j (K + 1) = T.tail j K * T.CB K := by
  unfold tail
  rw [show K + 1 - j = (K - j) + 1 by omega, Finset.prod_range_succ]
  have hidx : j + (K - j) = K := by omega
  rw [hidx]

/-- Recursive rate along the tower:
`r_0 = ϖ0`, `r_{j+1} = min (1 / C_{A,j}) (r_j / C_{B,j})`. -/
noncomputable def rate (T : Tower.{u}) (ϖ0 : ℝ) : ℕ → ℝ
  | 0 => ϖ0
  | K + 1 => min (1 / T.CA K) (rate T ϖ0 K / T.CB K)

lemma rate_pos (T : Tower.{u}) {ϖ0 : ℝ} (hϖ0 : 0 < ϖ0) : ∀ K, 0 < T.rate ϖ0 K
  | 0 => hϖ0
  | K + 1 =>
      lt_min (one_div_pos.mpr (T.CA_pos K))
        (div_pos (rate_pos T hϖ0 K) (T.CB_pos K))

/-- Induction: base `BP` at scale `0` implies `BP` at every scale `K` with
the recursive rate `T.rate ϖ0 K`. -/
lemma bp_of_bp0 (T : Tower.{u}) {ϖ0 : ℝ} (hBP0 : AbstractBP (T.V 0) (T.E 0) ϖ0) :
    ∀ K, AbstractBP (T.V K) (T.E K) (T.rate ϖ0 K)
  | 0 => hBP0
  | K + 1 => by
      have ih := bp_of_bp0 T hBP0 K
      have hstep := bp_step (T.step K) ih
      simpa [Tower.rate, Tower.CA, Tower.CB] using hstep

/-- Auxiliary uniform-rate lemma with `Γ` generalized in the induction. -/
lemma uniform_rate_le_aux (T : Tower.{u}) {ϖ0 CA : ℝ} (hϖ0 : 0 < ϖ0) (hCA : 0 < CA) :
    ∀ (K : ℕ) (Γ : ℝ), 1 ≤ Γ →
      (∀ j < K, T.CA j ≤ CA) →
      (∀ j ≤ K, T.tail j K ≤ Γ) →
      min ϖ0 (1 / CA) / Γ ≤ T.rate ϖ0 K := by
  intro K
  induction K with
  | zero =>
      intro Γ hΓ _ _
      have hmin_le : min ϖ0 (1 / CA) ≤ ϖ0 := min_le_left _ _
      have hmpos : 0 < min ϖ0 (1 / CA) := lt_min hϖ0 (one_div_pos.mpr hCA)
      have hΓpos : 0 < Γ := by linarith
      have hdiv : min ϖ0 (1 / CA) / Γ ≤ min ϖ0 (1 / CA) := by
        rw [div_le_iff₀ hΓpos]
        nlinarith
      exact le_trans hdiv hmin_le
  | succ K ih =>
      intro Γ hΓ hCAle hTail
      have hCAle' : ∀ j < K, T.CA j ≤ CA := fun j hj => hCAle j (by omega)
      have hTailK : ∀ j ≤ K, T.tail j K ≤ Γ / T.CB K := by
        intro j hj
        have h1 := hTail j (by omega)
        rw [T.tail_succ hj] at h1
        have hpos := T.CB_pos K
        rw [le_div_iff₀ hpos]
        exact h1
      have hCBleΓ : T.CB K ≤ Γ := by
        have h1 := hTail K (by omega)
        rw [T.tail_succ (le_refl K), T.tail_self] at h1
        simpa using h1
      have hΓK : 1 ≤ Γ / T.CB K := by
        have hpos := T.CB_pos K
        rw [le_div_iff₀ hpos]
        simpa using hCBleΓ
      have hIH := ih (Γ / T.CB K) hΓK hCAle' hTailK
      have hΓpos : 0 < Γ := by linarith
      have hmpos : 0 < min ϖ0 (1 / CA) := lt_min hϖ0 (one_div_pos.mpr hCA)
      have step1 : min ϖ0 (1 / CA) / Γ ≤ 1 / T.CA K := by
        have hm_le : min ϖ0 (1 / CA) ≤ 1 / CA := min_le_right _ _
        have hle1 : min ϖ0 (1 / CA) / Γ ≤ min ϖ0 (1 / CA) := by
          rw [div_le_iff₀ hΓpos]
          nlinarith
        have hle2 : 1 / CA ≤ 1 / T.CA K :=
          one_div_le_one_div_of_le (T.CA_pos K) (hCAle K (by omega))
        linarith
      have step2 : min ϖ0 (1 / CA) / Γ ≤ T.rate ϖ0 K / T.CB K := by
        have hpos := T.CB_pos K
        have hrew : min ϖ0 (1 / CA) / (Γ / T.CB K) =
            min ϖ0 (1 / CA) / Γ * T.CB K := by
          field_simp [hpos.ne', hΓpos.ne']
        rw [hrew] at hIH
        rw [le_div_iff₀ hpos]
        exact hIH
      change min ϖ0 (1 / CA) / Γ ≤
        min (1 / T.CA K) (T.rate ϖ0 K / T.CB K)
      exact le_min step1 step2

/-- Uniform-rate lemma (Theorem 101 / Corollary 102 rate): if
`C_{A,j} ≤ CA`, every tail product up to `K` is `≤ Γ`, and `Γ ≥ 1`, then
`min ϖ0 (1/CA) / Γ ≤ T.rate ϖ0 K`. -/
lemma uniform_rate_le (T : Tower.{u}) {ϖ0 CA Γ : ℝ} (hϖ0 : 0 < ϖ0) (hCA : 0 < CA)
    (hΓ : 1 ≤ Γ) (K : ℕ) (hCAle : ∀ j < K, T.CA j ≤ CA)
    (hTail : ∀ j ≤ K, T.tail j K ≤ Γ) :
    min ϖ0 (1 / CA) / Γ ≤ T.rate ϖ0 K :=
  uniform_rate_le_aux T hϖ0 hCA K Γ hΓ hCAle hTail

/-- **Theorem 101 / Corollary 102 rate** in packaged form. -/
theorem bp_uniform (T : Tower.{u}) {ϖ0 CA Γ : ℝ} (hϖ0 : 0 < ϖ0) (hCA : 0 < CA)
    (hΓ : 1 ≤ Γ) {K : ℕ} (hBP0 : AbstractBP (T.V 0) (T.E 0) ϖ0)
    (hCAle : ∀ j < K, T.CA j ≤ CA)
    (hTail : ∀ j ≤ K, T.tail j K ≤ Γ) :
    AbstractBP (T.V K) (T.E K) (min ϖ0 (1 / CA) / Γ) := by
  have hrate := T.bp_of_bp0 hBP0 K
  have hle := T.uniform_rate_le hϖ0 hCA hΓ K hCAle hTail
  have hΓpos : 0 < Γ := by linarith
  have hpos : 0 < min ϖ0 (1 / CA) / Γ :=
    div_pos (lt_min hϖ0 (one_div_pos.mpr hCA)) hΓpos
  exact AbstractBP.mono (T.V_nonneg K) hrate hpos hle

end Tower

/-- **Corollary 102 algebra**: for every scale `k`, a tower of length `k`
satisfying (H1) at `ϖ0` and (H2) (`C_{A,j} ≤ CA`, tail products `≤ Γ`)
satisfies `BP` at the top scale with `ϖ = min ϖ0 (1/CA) / Γ`. -/
theorem cor102_bp {Towers : ℕ → Tower.{u}} {ϖ0 CA Γ : ℝ}
    (hϖ0 : 0 < ϖ0) (hCA : 0 < CA) (hΓ : 1 ≤ Γ)
    (hH1 : ∀ k, AbstractBP ((Towers k).V 0) ((Towers k).E 0) ϖ0)
    (hH2A : ∀ k j, j < k → (Towers k).CA j ≤ CA)
    (hH2B : ∀ k j, j ≤ k → (Towers k).tail j k ≤ Γ) :
    ∀ k, AbstractBP ((Towers k).V k) ((Towers k).E k) (min ϖ0 (1 / CA) / Γ) := by
  intro k
  exact (Towers k).bp_uniform hϖ0 hCA hΓ (hH1 k) (hH2A k) (hH2B k)

end YM.W14A
