import Mathlib
import YM.W13A.BlockAlgebra

/-!
# W13A: Multi-scale block bootstrap (Thm 101, Cor 102 constants)

This file formalizes Theorem 101 of the One Cube source
(`research/CORE_REDERIVATION.md` §1.8, §2.7) in the abstract functional model
of `YM.W13A.BlockAlgebra`:

* `bootRate ϖ0 CA CB K` : recursive bootstrap parameter
  `m_0 = ϖ0`, `m_{j+1} = min (1 / C_{A,j+1}) (m_j / C_{B,j+1})`.
* `TowerData H` : a tower of levels `0,1,...,K` with variance/energy
  functionals, coarse-graining maps `R j : H (j+1) → H j`, variance
  decompositions, split inequalities, and ``BP`` at level `0` with `ϖ0`.
* `TowerData.bp_tower` : level `K` satisfies `BP` with parameter
  `bootRate ϖ0 CA CB K`.
* `bootRate_eq_unrolled` : exact closed form
  `min (ϖ0 / Γ_1) (min_{1≤j≤K} 1 / (C_{A,j} Γ_{j+1}))`, where
  `Γ_j = ∏_{i=j}^K C_{B,i}` (`Γ_{K+1} = 1`).
* `TowerData.bpTower_uniform` / `bootRate_ge_uniform` : under
  `C_{A,j} ≤ C_A`, `Γ_j ≤ Γ`, `Γ ≥ 1`, the rate is at least
  `min ϖ0 (1 / C_A) / Γ` (Cor 102 constants), giving `BP` with that
  parameter by monotonicity.

No axioms, no `sorry`.
-/

universe u

namespace YM.W13A

/-- Recursive bootstrap rate: `m_0 = ϖ0`,
`m_{j+1} = min (1 / C_{A,j+1}) (m_j / C_{B,j+1})`. -/
noncomputable def bootRate (ϖ0 : ℝ) (CA CB : ℕ → ℝ) : ℕ → ℝ
  | 0 => ϖ0
  | j + 1 => min (1 / CA (j + 1)) (bootRate ϖ0 CA CB j / CB (j + 1))

/-- Suffix product `Γ_j^K = ∏_{i=j}^K C_{B,i}` (empty product `1` when
`j > K`). -/
noncomputable def Gamma (CB : ℕ → ℝ) (j K : ℕ) : ℝ :=
  ∏ i ∈ Finset.range (K + 1 - j), CB (j + i)

lemma Gamma_of_gt {CB : ℕ → ℝ} {j K : ℕ} (h : K < j) : Gamma CB j K = 1 := by
  unfold Gamma
  have hzero : K + 1 - j = 0 := by omega
  rw [hzero]
  simp

lemma Gamma_top (CB : ℕ → ℝ) (K : ℕ) : Gamma CB (K + 1) K = 1 :=
  Gamma_of_gt (CB := CB) (j := K + 1) (K := K) (by omega)

lemma Gamma_pos {CB : ℕ → ℝ} (hCB : ∀ j, 0 < CB j) (j K : ℕ) :
    0 < Gamma CB j K := by
  unfold Gamma
  exact Finset.prod_pos (fun i _ => hCB (j + i))

lemma Gamma_succ_level {CB : ℕ → ℝ} {j K : ℕ} (h : j ≤ K + 1) :
    Gamma CB j (K + 1) = Gamma CB j K * CB (K + 1) := by
  unfold Gamma
  have hsub : K + 1 + 1 - j = (K + 1 - j) + 1 := by omega
  rw [hsub, Finset.prod_range_succ]
  have harg : j + (K + 1 - j) = K + 1 := by omega
  rw [harg]

lemma Gamma_succ_index {CB : ℕ → ℝ} {j K : ℕ} (h : j ≤ K) :
    Gamma CB j K = CB j * Gamma CB (j + 1) K := by
  unfold Gamma
  have hsub : K + 1 - j = (K + 1 - (j + 1)) + 1 := by omega
  rw [hsub, Finset.prod_range_succ']
  have h0 : CB (j + 0) = CB j := by rw [Nat.add_zero]
  rw [h0, mul_comm]
  congr 1
  apply Finset.prod_congr rfl
  intro x _
  congr 1
  omega

/-- A tower of block-spin levels `0, 1, ..., K` with abstract variance and
energy functionals.  The step from level `j` to `j+1` has split constants
`CA (j+1)`, `CB (j+1)` (matching the source's `C_{A,j+1}`, `C_{B,j+1}`). -/
structure TowerData (H : ℕ → Type u) where
  ϖ0 : ℝ
  hϖ0 : 0 < ϖ0
  CA : ℕ → ℝ
  CB : ℕ → ℝ
  hCA : ∀ j, 0 < CA j
  hCB : ∀ j, 0 < CB j
  V : ∀ j, H j → ℝ
  E : ∀ j, H j → ℝ
  R : ∀ j, H (j + 1) → H j
  W : ∀ j, H (j + 1) → ℝ
  V_nonneg : ∀ j g, 0 ≤ V j g
  W_nonneg : ∀ j f, 0 ≤ W j f
  Vdecomp : ∀ j f, V (j + 1) f = W j f + V j (R j f)
  split : ∀ j f, W j f / CA (j + 1) + E j (R j f) / CB (j + 1) ≤ E (j + 1) f
  BP0 : AbstractBP (V 0) (E 0) ϖ0

namespace TowerData

variable {H : ℕ → Type u} (T : TowerData H)

/-- One bootstrap step, obtained by assembling `SplitData` from the tower. -/
theorem bp_step (j : ℕ)
    (hprev : AbstractBP (T.V j) (T.E j) (bootRate T.ϖ0 T.CA T.CB j)) :
    AbstractBP (T.V (j + 1)) (T.E (j + 1))
      (bootRate T.ϖ0 T.CA T.CB (j + 1)) := by
  have hEnonneg : ∀ g : H j, 0 ≤ T.E j g := by
    intro g
    exact le_trans (mul_nonneg (le_of_lt hprev.1) (T.V_nonneg j g)) (hprev.2 g)
  let D : SplitData (H (j + 1)) (H j) := {
    C_A := T.CA (j + 1)
    C_B := T.CB (j + 1)
    hCA := T.hCA (j + 1)
    hCB := T.hCB (j + 1)
    Vfine := T.V (j + 1)
    Vblock := T.W j
    Vcoarse := T.V j
    Efine := T.E (j + 1)
    Ecoarse := T.E j
    R := T.R j
    Vdecomp := T.Vdecomp j
    Vblock_nonneg := T.W_nonneg j
    Vcoarse_nonneg := T.V_nonneg j
    Ecoarse_nonneg := hEnonneg
    split := T.split j }
  have hstep : D.FineBP (min (1 / D.C_A) (bootRate T.ϖ0 T.CA T.CB j / D.C_B)) :=
    D.bp_upward_step hprev
  simpa [D, SplitData.FineBP, bootRate] using hstep

/-- **Theorem 101**, recursive form: level `K` satisfies `BP` with parameter
`bootRate ϖ0 CA CB K`. -/
theorem bp_tower (K : ℕ) :
    AbstractBP (T.V K) (T.E K) (bootRate T.ϖ0 T.CA T.CB K) := by
  induction K with
  | zero => exact T.BP0
  | succ j ih => exact T.bp_step j ih

/-- Candidate values in the closed-form minimum:
`{1 / (C_{A,j} Γ_{j+1}^K) : 1 ≤ j ≤ K}`. -/
noncomputable def candidateSet (CA CB : ℕ → ℝ) (K : ℕ) : Finset ℝ :=
  (Finset.Icc 1 K).image fun j => 1 / (CA j * Gamma CB (j + 1) K)

lemma candidateSet_nonempty {CA CB : ℕ → ℝ} {K : ℕ} (hK : 1 ≤ K) :
    (candidateSet CA CB K).Nonempty := by
  refine ⟨1 / (CA 1 * Gamma CB 2 K), ?_⟩
  exact Finset.mem_image.mpr ⟨1, by simp [hK], rfl⟩

lemma Icc_one_succ_eq (K : ℕ) :
    Finset.Icc 1 (K + 1) = insert (K + 1) (Finset.Icc 1 K) := by
  ext j
  simp only [Finset.mem_Icc, Finset.mem_insert]
  omega

lemma candidateSet_one (CA CB : ℕ → ℝ) :
    candidateSet CA CB 1 = {1 / CA 1} := by
  ext x
  simp only [candidateSet, Finset.mem_image, Finset.mem_Icc, Finset.mem_singleton]
  constructor
  · rintro ⟨j, ⟨hj1, hj2⟩, rfl⟩
    have hj : j = 1 := by omega
    subst hj
    rw [Gamma_top]
    simp
  · rintro rfl
    exact ⟨1, ⟨le_rfl, le_rfl⟩, by rw [Gamma_top]; simp⟩

lemma candidateSet_succ (CA CB : ℕ → ℝ) {K : ℕ} (_hK : 1 ≤ K) :
    candidateSet CA CB (K + 1) =
      insert (1 / CA (K + 1))
        ((candidateSet CA CB K).image (fun x => x / CB (K + 1))) := by
  rw [candidateSet, candidateSet, Finset.image_image]
  ext x
  constructor
  · intro hx
    rw [Finset.mem_image] at hx
    obtain ⟨j, hj, rfl⟩ := hx
    rw [Icc_one_succ_eq, Finset.mem_insert] at hj
    rw [Finset.mem_insert]
    rcases hj with hjeq | hj
    · left
      subst hjeq
      rw [Gamma_top]
      simp
    · right
      rw [Finset.mem_image]
      have hjK : j ≤ K := (Finset.mem_Icc.mp hj).2
      refine ⟨j, hj, ?_⟩
      show 1 / (CA j * Gamma CB (j + 1) K) / CB (K + 1) =
        1 / (CA j * Gamma CB (j + 1) (K + 1))
      rw [Gamma_succ_level (by omega), div_div, mul_assoc]
  · intro hx
    rw [Finset.mem_insert] at hx
    rw [Finset.mem_image]
    rcases hx with rfl | hx
    · refine ⟨K + 1, ?_, ?_⟩
      · rw [Icc_one_succ_eq]
        exact Finset.mem_insert_self _ _
      · rw [Gamma_top]
        simp
    · rw [Finset.mem_image] at hx
      obtain ⟨j, hj, rfl⟩ := hx
      have hjK : j ≤ K := (Finset.mem_Icc.mp hj).2
      refine ⟨j, ?_, ?_⟩
      · rw [Icc_one_succ_eq, Finset.mem_insert]
        right
        exact hj
      · show 1 / (CA j * Gamma CB (j + 1) (K + 1)) =
          1 / (CA j * Gamma CB (j + 1) K) / CB (K + 1)
        rw [Gamma_succ_level (by omega), div_div, mul_assoc]

lemma min'_image_div (s : Finset ℝ) (c : ℝ) (hs : s.Nonempty) (hc : 0 < c) :
    (s.image (fun x => x / c)).min' (hs.image _) = s.min' hs / c := by
  apply le_antisymm
  · exact Finset.min'_le (s.image (fun x => x / c)) (s.min' hs / c)
      (Finset.mem_image.mpr ⟨s.min' hs, Finset.min'_mem s hs, rfl⟩)
  · refine Finset.le_min' (s.image (fun x => x / c)) (hs.image _)
      (s.min' hs / c) ?_
    intro y hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
    exact div_le_div_of_nonneg_right (Finset.min'_le s x hx) (le_of_lt hc)

lemma candidateSet_min'_succ {CA CB : ℕ → ℝ} {K : ℕ} (hK : 1 ≤ K)
    (hCB : 0 < CB (K + 1)) :
    (candidateSet CA CB (K + 1)).min'
        (candidateSet_nonempty (CA := CA) (CB := CB) (by omega : 1 ≤ K + 1)) =
      min (1 / CA (K + 1))
        ((candidateSet CA CB K).min' (candidateSet_nonempty (CA := CA) (CB := CB) hK) /
          CB (K + 1)) := by
  set tail := (candidateSet CA CB K).min'
    (candidateSet_nonempty (CA := CA) (CB := CB) hK) with htail
  set t := min (1 / CA (K + 1)) (tail / CB (K + 1)) with ht
  rw [Finset.min'_eq_iff]
  constructor
  · -- `t` is in the candidate set
    rw [candidateSet_succ CA CB hK, Finset.mem_insert, Finset.mem_image]
    by_cases hle : 1 / CA (K + 1) ≤ tail / CB (K + 1)
    · left
      rw [ht, min_eq_left hle]
    · right
      have hge : tail / CB (K + 1) ≤ 1 / CA (K + 1) := le_of_not_ge hle
      refine ⟨tail, ?_, ?_⟩
      · rw [htail]
        exact Finset.min'_mem _ _
      · rw [ht, min_eq_right hge]
  · -- `t` is a lower bound
    intro b hb
    rw [candidateSet_succ CA CB hK, Finset.mem_insert, Finset.mem_image] at hb
    rcases hb with rfl | ⟨y, hy, rfl⟩
    · exact min_le_left _ _
    · have ht_le : t ≤ tail / CB (K + 1) := min_le_right _ _
      have hy_le : tail ≤ y := by
        rw [htail]
        exact Finset.min'_le _ y hy
      exact le_trans ht_le (div_le_div_of_nonneg_right hy_le (le_of_lt hCB))

/-- Closed form of `bootRate`:
`min (ϖ0 / Γ_1^K) (min_{1≤j≤K} 1 / (C_{A,j} Γ_{j+1}^K))`. -/
noncomputable def unrolledRate (ϖ0 : ℝ) (CA CB : ℕ → ℝ) : ℕ → ℝ
  | 0 => ϖ0
  | K + 1 =>
      min (ϖ0 / Gamma CB 1 (K + 1))
        ((candidateSet CA CB (K + 1)).min'
          (candidateSet_nonempty (CA := CA) (CB := CB) (by omega : 1 ≤ K + 1)))

/-- **Theorem 101**, closed form: the recursive rate equals the unrolled
minimum over `ϖ0 / Γ_1` and `1 / (C_{A,j} Γ_{j+1})`. -/
theorem bootRate_eq_unrolled (ϖ0 : ℝ) (CA CB : ℕ → ℝ)
    (hCB : ∀ j, 0 < CB j) :
    ∀ K : ℕ, bootRate ϖ0 CA CB K = unrolledRate ϖ0 CA CB K
  | 0 => rfl
  | 1 => by
      have hΓ : Gamma CB 1 1 = CB 1 := by simp [Gamma]
      have hset : candidateSet CA CB 1 = {1 / CA 1} := candidateSet_one CA CB
      simp [bootRate, unrolledRate, hΓ, hset]
      exact min_comm _ _
  | K + 2 => by
      have hK : 1 ≤ K + 1 := by omega
      have ih := bootRate_eq_unrolled ϖ0 CA CB hCB (K + 1)
      rw [bootRate, unrolledRate, ih]
      -- unfold the `unrolledRate` at level `K+1`
      have hun : unrolledRate ϖ0 CA CB (K + 1) =
          min (ϖ0 / Gamma CB 1 (K + 1))
            ((candidateSet CA CB (K + 1)).min'
              (candidateSet_nonempty (CA := CA) (CB := CB) hK)) := rfl
      rw [hun]
      rw [candidateSet_min'_succ (CA := CA) (CB := CB) hK (hCB (K + 2))]
      rw [Gamma_succ_level (CB := CB) (j := 1) (K := K + 1) (by omega)]
      rw [← min_div_div_right (le_of_lt (hCB (K + 2)))]
      rw [div_div]
      -- The remaining identity is associativity/commutativity of `min`.
      rw [← min_assoc, min_comm (1 / CA (K + 2)) (ϖ0 / (Gamma CB 1 (K + 1) * CB (K + 2))),
        min_assoc]

end TowerData

/-- Division helper used for the uniform lower bound. -/
lemma div_le_div_of_pos_of_le {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hbc : b ≤ c) : a / c ≤ a / b := by
  rw [div_le_div_iff₀ hc hb]
  nlinarith

/-- Reciprocals reverse order for positive reals. -/
lemma inv_le_inv_of_pos_of_le {b a : ℝ} (hb : 0 < b) (hba : b ≤ a) :
    a⁻¹ ≤ b⁻¹ :=
  inv_anti₀ hb hba

/-- Cor 102 uniform lower bound on the bootstrap rate. -/
theorem bootRate_ge_uniform {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {CAabs Γ : ℝ} (hCAabs : 0 < CAabs) (hΓ1 : 1 ≤ Γ)
    (hCA_bound : ∀ j ∈ Finset.Icc 1 K, T.CA j ≤ CAabs)
    (hΓ_bound : ∀ j ∈ Finset.Icc 1 K, Gamma T.CB j K ≤ Γ) :
    min T.ϖ0 (1 / CAabs) / Γ ≤ bootRate T.ϖ0 T.CA T.CB K := by
  have hΓpos : 0 < Γ := by linarith
  have hminpos : 0 < min T.ϖ0 (1 / CAabs) :=
    lt_min T.hϖ0 (one_div_pos.mpr hCAabs)
  cases K with
  | zero =>
      -- bootRate 0 = ϖ0, and min/Γ ≤ min ≤ ϖ0
      have hminle : min T.ϖ0 (1 / CAabs) ≤ T.ϖ0 := min_le_left _ _
      have hdivle : min T.ϖ0 (1 / CAabs) / Γ ≤ min T.ϖ0 (1 / CAabs) := by
        rw [div_le_iff₀ hΓpos]
        nlinarith [hminpos]
      rw [bootRate]
      exact le_trans hdivle hminle
  | succ K =>
      have hK : 1 ≤ K + 1 := by omega
      rw [TowerData.bootRate_eq_unrolled T.ϖ0 T.CA T.CB T.hCB (K + 1)]
      rw [show TowerData.unrolledRate T.ϖ0 T.CA T.CB (K + 1) =
          min (T.ϖ0 / Gamma T.CB 1 (K + 1))
            ((TowerData.candidateSet T.CA T.CB (K + 1)).min'
              (TowerData.candidateSet_nonempty (CA := T.CA) (CB := T.CB) hK)) from rfl]
      apply le_min
      · -- target ≤ ϖ0 / Γ_1^{K+1} ≤ ϖ0 / Γ_1^{K+1}... bound Γ_1 ≤ Γ
        have hG1le : Gamma T.CB 1 (K + 1) ≤ Γ := by
          exact hΓ_bound 1 (by simp [hK])
        have hG1pos : 0 < Gamma T.CB 1 (K + 1) := Gamma_pos T.hCB 1 (K + 1)
        have h1 : min T.ϖ0 (1 / CAabs) / Γ ≤ T.ϖ0 / Γ := by
          exact div_le_div_of_nonneg_right (min_le_left _ _) (le_of_lt hΓpos)
        have h2 : T.ϖ0 / Γ ≤ T.ϖ0 / Gamma T.CB 1 (K + 1) :=
          div_le_div_of_pos_of_le T.hϖ0 hG1pos hΓpos hG1le
        exact le_trans h1 h2
      · -- target ≤ every candidate value in the min'
        refine Finset.le_min' (TowerData.candidateSet T.CA T.CB (K + 1))
          (TowerData.candidateSet_nonempty (CA := T.CA) (CB := T.CB) hK)
          (min T.ϖ0 (1 / CAabs) / Γ) ?_
        intro y hy
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
        obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
        have hCAj : T.CA j ≤ CAabs := hCA_bound j (by simp [hj1, hj2])
        have hGle : Gamma T.CB (j + 1) (K + 1) ≤ Γ := by
          by_cases hjeq : j = K + 1
          · subst hjeq
            rw [Gamma_top]
            linarith
          · have hjK : j ≤ K := by omega
            have hmem : j + 1 ∈ Finset.Icc 1 (K + 1) := by
              simp only [Finset.mem_Icc]
              omega
            exact hΓ_bound (j + 1) hmem
        have hGpos : 0 < Gamma T.CB (j + 1) (K + 1) := Gamma_pos T.hCB (j + 1) (K + 1)
        have hCAjpos : 0 < T.CA j := T.hCA j
        have hprodpos : 0 < T.CA j * Gamma T.CB (j + 1) (K + 1) := mul_pos hCAjpos hGpos
        have hprodpos2 : 0 < CAabs * Γ := mul_pos hCAabs hΓpos
        have hprodle : T.CA j * Gamma T.CB (j + 1) (K + 1) ≤ CAabs * Γ :=
          mul_le_mul hCAj hGle (le_of_lt hGpos) (le_of_lt hCAabs)
        have hstep1 : min T.ϖ0 (1 / CAabs) / Γ ≤ 1 / (CAabs * Γ) := by
          have hle : min T.ϖ0 (1 / CAabs) ≤ 1 / CAabs := min_le_right _ _
          calc
            min T.ϖ0 (1 / CAabs) / Γ ≤ (1 / CAabs) / Γ :=
              div_le_div_of_nonneg_right hle (le_of_lt hΓpos)
            _ = 1 / (CAabs * Γ) := by rw [div_div]
        have hstep2 : 1 / (CAabs * Γ) ≤ 1 / (T.CA j * Gamma T.CB (j + 1) (K + 1)) := by
          have := (inv_le_inv_of_pos_of_le hprodpos hprodle)
          -- `inv_le_inv_of_pos_of_le` gives `(CAabs * Γ)⁻¹ ≤ (T.CA j * ...)⁻¹`
          simpa [one_div] using this
        exact le_trans hstep1 hstep2

/-- **Theorem 101 / Cor 102 constants**: under uniform bounds
`C_{A,j} ≤ C_A` and `Γ_j ≤ Γ` (`Γ ≥ 1`), level `K` satisfies `BP` with the
explicit Cor 102 parameter `min ϖ0 (1 / C_A) / Γ`. -/
theorem TowerData.bpTower_uniform {H : ℕ → Type u} (T : TowerData H) (K : ℕ)
    {CAabs Γ : ℝ} (hCAabs : 0 < CAabs) (hΓ1 : 1 ≤ Γ)
    (hCA_bound : ∀ j ∈ Finset.Icc 1 K, T.CA j ≤ CAabs)
    (hΓ_bound : ∀ j ∈ Finset.Icc 1 K, Gamma T.CB j K ≤ Γ) :
    AbstractBP (T.V K) (T.E K) (min T.ϖ0 (1 / CAabs) / Γ) := by
  have hbase := T.bp_tower K
  have hge := bootRate_ge_uniform T K hCAabs hΓ1 hCA_bound hΓ_bound
  have hminpos : 0 < min T.ϖ0 (1 / CAabs) :=
    lt_min T.hϖ0 (one_div_pos.mpr hCAabs)
  have hΓpos : 0 < Γ := by linarith
  have htpos : 0 < min T.ϖ0 (1 / CAabs) / Γ := div_pos hminpos hΓpos
  exact hbase.mono (T.V_nonneg K) htpos hge

end YM.W13A
