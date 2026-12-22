import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS

/-!
# report: exchange of directions, elongation, and one box controls all larger boxes

Formalizes v4 §11.4 and §12.1 (Lemmas 31(b), 32 and Theorem 11):

* `spB b c l = ![l, b, c]`
* `g Z b c l = log λ₀(l, b, c)`
* `ebar Z b c = inf_{l ≥ 3} g(l)/l`, with `g(l)/l → ebar` (from the two-reading identity)
* `zeta Z b c l = g(l) - l * ebar`
* `exchange_identity`: `log Z^{(m,b,c)}(T) = m ζ(T) - T ζ(m) + log Z^{(T,b,c)}(m)`
* `elongation` (Lemma 32): `log Z^{(m,b,c)}(T) ≤ m/(m₀-T) log Z^{(m₀,b,c)}(T)`
* `one_box_controls` (Theorem 11) and `box_bound_cube` (equation (34)).

No axioms, no `sorry`.
-/

namespace YM.W7A

open scoped BigOperators
open Filter Topology
open PSTS

/-- Spatial torus with varying first side `l` and transverse sides `b, c`. -/
def spB (b c l : ℕ) : Spatial := ![l, b, c]

lemma entries_spB {b c l : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c) (hl : 3 ≤ l) :
    ∀ j : Fin 3, 3 ≤ spB b c l j := by
  intro j
  fin_cases j <;> simp [spB, hb, hc, hl]

lemma triple_eta (s : Spatial) : ![s 0, s 1, s 2] = s := by
  funext i
  fin_cases i <;> rfl

lemma ext_exchange (b c l M : ℕ) :
    ext (spB b c l) M = ext (spB b c M) l := by
  ext x
  simp [ext, spB, Multiset.count_cons, Multiset.count_singleton]
  split_ifs <;> omega

noncomputable def g (Z : PSTS) (b c l : ℕ) : ℝ :=
  Real.log ((Z.spec (spB b c l)).lam0)

lemma g_nonneg (Z : PSTS) {b c l : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c) (hl : 3 ≤ l) :
    0 ≤ g Z b c l := by
  unfold g
  apply Real.log_nonneg
  exact PSTS.lam0_ge_one Z (spB b c l) (entries_spB hb hc hl)

noncomputable def ebar (Z : PSTS) (b c : ℕ) : ℝ :=
  ⨅ l : {x : ℕ // 3 ≤ x}, g Z b c (l : ℕ) / ((l : ℕ) : ℝ)

lemma ebar_nonneg (Z : PSTS) {b c : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c) :
    0 ≤ ebar Z b c := by
  haveI : Nonempty {x : ℕ // 3 ≤ x} := ⟨⟨3, le_rfl⟩⟩
  apply le_ciInf
  intro l
  exact div_nonneg (g_nonneg Z hb hc l.2) (by positivity)

lemma ebar_le (Z : PSTS) {b c : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    {l : ℕ} (hl : 3 ≤ l) :
    ebar Z b c ≤ g Z b c l / (l : ℝ) := by
  haveI : Nonempty {x : ℕ // 3 ≤ x} := ⟨⟨3, le_rfl⟩⟩
  have hbdd : BddBelow (Set.range fun x : {x : ℕ // 3 ≤ x} =>
      g Z b c (x : ℕ) / ((x : ℕ) : ℝ)) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact div_nonneg (g_nonneg Z hb hc x.2) (by positivity)
  exact ciInf_le hbdd ⟨l, hl⟩

lemma exists_lt_of_ebar_lt (Z : PSTS) {b c : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    {a : ℝ} (ha : ebar Z b c < a) :
    ∃ l : ℕ, 3 ≤ l ∧ g Z b c l / (l : ℝ) < a := by
  haveI : Nonempty {x : ℕ // 3 ≤ x} := ⟨⟨3, le_rfl⟩⟩
  obtain ⟨x, hx⟩ := exists_lt_of_ciInf_lt (f := fun x : {x : ℕ // 3 ≤ x} =>
    g Z b c (x : ℕ) / ((x : ℕ) : ℝ)) ha
  exact ⟨x.1, x.2, hx⟩

/-- `log Z(s, M) = M log λ₀(s) + log Z_s(M)`. -/
lemma log_part_eq (Z : PSTS) (s : Spatial) {M : ℕ} (hs : ∀ j, 3 ≤ s j) (hM : 3 ≤ M) :
    Real.log (Z.part (ext s M)) =
      (M : ℝ) * Real.log (Z.spec s).lam0 + Real.log (ZS Z s M) := by
  rw [Z.trace_eq s M hs hM]
  have hZSpos : 0 < ZS Z s M := ZS_pos Z s (by omega : 2 ≤ M)
  have hsumpos : 0 < ∑' i, ((Z.spec s).r i) ^ M := by simpa [ZS] using hZSpos
  rw [Real.log_mul (pow_ne_zero M (ne_of_gt (Z.spec s).lam0_pos)) (ne_of_gt hsumpos),
    Real.log_pow]
  rfl

/-- Two readings of the same torus: `M g(l) + log Z^{(l,b,c)}_M
= l g(M) + log Z^{(M,b,c)}_l`. -/
lemma two_reading (Z : PSTS) {b c l M : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hl : 3 ≤ l) (hM : 3 ≤ M) :
    (M : ℝ) * g Z b c l + Real.log (ZS Z (spB b c l) M) =
      (l : ℝ) * g Z b c M + Real.log (ZS Z (spB b c M) l) := by
  have hsL : ∀ j, 3 ≤ spB b c l j := entries_spB hb hc hl
  have hsM : ∀ j, 3 ≤ spB b c M j := entries_spB hb hc hM
  have h1 := log_part_eq Z (spB b c l) hsL hM
  have h2 := log_part_eq Z (spB b c M) hsM hl
  have hpart : Z.part (ext (spB b c l) M) = Z.part (ext (spB b c M) l) := by
    rw [ext_exchange]
  unfold g
  rw [← h1, ← h2, hpart]

/-- `f M / M → 0` when `0 ≤ f M ≤ C` eventually. -/
private lemma tendsto_div_nat_zero_of_bounded {f : ℕ → ℝ} {C : ℝ}
    (hC : 0 ≤ C) (hbound : ∀ M, 3 ≤ M → 0 ≤ f M ∧ f M ≤ C) :
    Tendsto (fun M : ℕ => f M / (M : ℝ)) atTop (𝓝 0) := by
  rw [tendsto_order]
  constructor
  · intro a' ha'
    apply eventually_atTop.2
    refine ⟨3, fun M hM => ?_⟩
    have hf0 : 0 ≤ f M := (hbound M hM).1
    have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
    have : 0 ≤ f M / (M : ℝ) := div_nonneg hf0 (le_of_lt hMpos)
    linarith
  · intro a' ha'
    obtain ⟨N, hN0⟩ := exists_nat_gt (C / a')
    have hNpos : 0 < N := by
      by_contra h0
      have hN : N = 0 := by omega
      subst hN
      have hle : 0 ≤ C / a' := div_nonneg hC (le_of_lt ha')
      simp at hN0
      linarith
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hCN : C / (N : ℝ) < a' := by
      rw [div_lt_iff₀ hNposR]
      have h := (div_lt_iff₀ ha').mp hN0
      have hmul : C < a' * (N : ℝ) := by simpa [mul_comm] using h
      linarith
    apply eventually_atTop.2
    refine ⟨max 3 N, fun M hM => ?_⟩
    have hM3 : 3 ≤ M := le_trans (le_max_left _ _) hM
    have hMN : N ≤ M := le_trans (le_max_right _ _) hM
    have hfC : f M ≤ C := (hbound M hM3).2
    have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
    have hMN' : (N : ℝ) ≤ (M : ℝ) := by exact_mod_cast hMN
    have hfM : f M / (M : ℝ) ≤ C / (M : ℝ) := by
      rw [div_le_div_iff_of_pos_right hMpos]
      exact hfC
    have hdiv : C / (M : ℝ) ≤ C / (N : ℝ) :=
      div_le_div_of_nonneg_left hC hNposR hMN'
    linarith

lemma tendsto_log_ZS_div_zero (Z : PSTS) (s : Spatial) {T : ℕ} (hT : 3 ≤ T) :
    Tendsto (fun M : ℕ => Real.log (ZS Z s M) / (M : ℝ)) atTop (𝓝 0) := by
  have hC : 0 ≤ Real.log (ZS Z s 2) := by
    apply Real.log_nonneg
    exact ZS_ge_one Z s (by norm_num)
  apply tendsto_div_nat_zero_of_bounded hC
  intro M hM
  have hM2 : 2 ≤ M := by omega
  constructor
  · exact Real.log_nonneg (ZS_ge_one Z s hM2)
  · apply Real.log_le_log (ZS_pos Z s hM2)
    exact ZS_le_two Z s hM2

/-- `g(l)/l → ebar`. -/
lemma tendsto_g_div (Z : PSTS) {b c : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c) :
    Tendsto (fun l : ℕ => g Z b c l / (l : ℝ)) atTop (𝓝 (ebar Z b c)) := by
  rw [tendsto_order]
  constructor
  · intro a' ha'
    apply eventually_atTop.2
    refine ⟨3, fun l hl => ?_⟩
    have h := ebar_le Z hb hc hl
    linarith
  · intro a' ha'
    obtain ⟨l0, hl0, hlt0⟩ := exists_lt_of_ebar_lt Z hb hc ha'
    have hε : 0 < a' - g Z b c l0 / (l0 : ℝ) := by linarith
    let K := Real.log (ZS Z (spB b c l0) 2) / (l0 : ℝ)
    have hKnonneg : 0 ≤ K := by
      apply div_nonneg
      · apply Real.log_nonneg
        exact ZS_ge_one Z (spB b c l0) (by norm_num)
      · positivity
    obtain ⟨N, hN0⟩ := exists_nat_gt (K / (a' - g Z b c l0 / (l0 : ℝ)))
    have hNpos : 0 < N := by
      by_contra h0
      have hN : N = 0 := by omega
      subst hN
      have hle : 0 ≤ K / (a' - g Z b c l0 / (l0 : ℝ)) :=
        div_nonneg hKnonneg (le_of_lt hε)
      simp at hN0
      linarith
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hKN : K / (N : ℝ) < a' - g Z b c l0 / (l0 : ℝ) := by
      rw [div_lt_iff₀ hNposR]
      have h := (div_lt_iff₀ hε).mp hN0
      have hmul : K < (a' - g Z b c l0 / (l0 : ℝ)) * (N : ℝ) := by
        simpa [mul_comm] using h
      linarith
    apply eventually_atTop.2
    refine ⟨max (max 3 l0) N, fun M hM => ?_⟩
    have hM3 : 3 ≤ M := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hM
    have hMl0 : l0 ≤ M :=
      le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hM
    have hMN : N ≤ M := le_trans (le_max_right _ _) hM
    have hl0pos : (0 : ℝ) < (l0 : ℝ) := by exact_mod_cast (by omega : 0 < l0)
    have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
    have hMN' : (N : ℝ) ≤ (M : ℝ) := by exact_mod_cast hMN
    have htwo := two_reading Z (b := b) (c := c) (l := l0) (M := M) hb hc hl0 hM3
    have hA_le : Real.log (ZS Z (spB b c l0) M) ≤
        Real.log (ZS Z (spB b c l0) 2) := by
      apply Real.log_le_log (ZS_pos Z (spB b c l0) (by omega : 2 ≤ M))
      exact ZS_le_two Z (spB b c l0) (by omega : 2 ≤ M)
    have hB_nonneg : 0 ≤ Real.log (ZS Z (spB b c M) l0) := by
      apply Real.log_nonneg
      exact ZS_ge_one Z (spB b c M) (by omega : 2 ≤ l0)
    have hBound : (l0 : ℝ) * g Z b c M ≤
        (M : ℝ) * g Z b c l0 + Real.log (ZS Z (spB b c l0) 2) := by
      linarith [htwo, hA_le, hB_nonneg]
    have hineq : g Z b c M / (M : ℝ) ≤
        g Z b c l0 / (l0 : ℝ) + K / (M : ℝ) := by
      have hdenpos : 0 < (l0 : ℝ) * (M : ℝ) := mul_pos hl0pos hMpos
      have h1 : g Z b c M / (M : ℝ) =
          ((l0 : ℝ) * g Z b c M) / ((l0 : ℝ) * (M : ℝ)) := by
        field_simp
      rw [h1]
      have h2 : ((l0 : ℝ) * g Z b c M) / ((l0 : ℝ) * (M : ℝ)) ≤
          ((M : ℝ) * g Z b c l0 + Real.log (ZS Z (spB b c l0) 2)) /
            ((l0 : ℝ) * (M : ℝ)) := by
        rw [div_le_div_iff_of_pos_right hdenpos]
        exact hBound
      have h3 : ((M : ℝ) * g Z b c l0 + Real.log (ZS Z (spB b c l0) 2)) /
            ((l0 : ℝ) * (M : ℝ)) =
          g Z b c l0 / (l0 : ℝ) + K / (M : ℝ) := by
        unfold K
        field_simp
      linarith
    have hKdiv : K / (M : ℝ) ≤ K / (N : ℝ) :=
      div_le_div_of_nonneg_left hKnonneg hNposR hMN'
    linarith

/-- `ζ(l) = g(l) - l ē`. -/
noncomputable def zeta (Z : PSTS) (b c l : ℕ) : ℝ :=
  g Z b c l - (l : ℝ) * ebar Z b c

lemma zeta_eq_limit (Z : PSTS) {b c l : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hl : 3 ≤ l) :
    Tendsto (fun M : ℕ => Real.log (ZS Z (spB b c M) l) / (M : ℝ))
      atTop (𝓝 (zeta Z b c l)) := by
  have hg := tendsto_g_div Z hb hc
  have hA := tendsto_log_ZS_div_zero Z (spB b c l) hl
  have hlim : Tendsto (fun M : ℕ => g Z b c l +
      Real.log (ZS Z (spB b c l) M) / (M : ℝ) -
      (l : ℝ) * (g Z b c M / (M : ℝ))) atTop
      (𝓝 (g Z b c l - (l : ℝ) * ebar Z b c)) := by
    have h1 : Tendsto (fun M : ℕ => g Z b c l +
        Real.log (ZS Z (spB b c l) M) / (M : ℝ) -
        (l : ℝ) * (g Z b c M / (M : ℝ))) atTop
        (𝓝 (g Z b c l + 0 - (l : ℝ) * ebar Z b c)) := by
      exact (tendsto_const_nhds.add hA).sub (hg.const_mul (l : ℝ))
    simpa using h1
  have heq : (fun M : ℕ => Real.log (ZS Z (spB b c M) l) / (M : ℝ)) =ᶠ[atTop]
      (fun M : ℕ => g Z b c l +
        Real.log (ZS Z (spB b c l) M) / (M : ℝ) -
        (l : ℝ) * (g Z b c M / (M : ℝ))) := by
    filter_upwards [eventually_atTop.2 ⟨3, fun M hM => hM⟩] with M hM
    have htwo := two_reading Z (b := b) (c := c) (l := l) (M := M) hb hc hl hM
    have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
    field_simp [hMpos.ne']
    linarith
  exact hlim.congr' heq.symm

lemma zeta_nonneg (Z : PSTS) {b c l : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hl : 3 ≤ l) : 0 ≤ zeta Z b c l := by
  have hlim := zeta_eq_limit Z hb hc hl
  have hev : ∀ᶠ M : ℕ in atTop,
      0 ≤ Real.log (ZS Z (spB b c M) l) / (M : ℝ) := by
    filter_upwards [eventually_atTop.2 ⟨3, fun M hM => hM⟩] with M hM
    apply div_nonneg
    · apply Real.log_nonneg
      exact ZS_ge_one Z (spB b c M) (by omega : 2 ≤ l)
    · positivity
  exact le_of_tendsto_of_tendsto tendsto_const_nhds hlim hev

lemma zeta_antitone (Z : PSTS) {b c l1 l2 : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hl1 : 3 ≤ l1) (hl12 : l1 ≤ l2) : zeta Z b c l2 ≤ zeta Z b c l1 := by
  have hl2 : 3 ≤ l2 := le_trans hl1 hl12
  have hlim2 := zeta_eq_limit Z hb hc hl2
  have hlim1 := zeta_eq_limit Z hb hc hl1
  apply le_of_tendsto_of_tendsto hlim2 hlim1
  filter_upwards [eventually_atTop.2 ⟨3, fun M hM => hM⟩] with M hM
  have hMpos : (0 : ℝ) < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
  rw [div_le_div_iff_of_pos_right hMpos]
  exact Real.log_le_log (ZS_pos Z (spB b c M) (by omega : 2 ≤ l2))
    (ZS_antitone_time Z (spB b c M) (by omega : 2 ≤ l1) hl12)

/-- **Lemma 31(b) (exchange of directions)**. -/
theorem exchange_identity (Z : PSTS) {b c m T : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hm : 3 ≤ m) (hT : 3 ≤ T) :
    Real.log (ZS Z (spB b c m) T) =
      (m : ℝ) * zeta Z b c T - (T : ℝ) * zeta Z b c m +
        Real.log (ZS Z (spB b c T) m) := by
  have h2 := two_reading Z (b := b) (c := c) (l := T) (M := m) hb hc hT hm
  have hgT : g Z b c T = zeta Z b c T + (T : ℝ) * ebar Z b c := by
    unfold zeta; ring
  have hgm : g Z b c m = zeta Z b c m + (m : ℝ) * ebar Z b c := by
    unfold zeta; ring
  have h2' : (m : ℝ) * zeta Z b c T + (m : ℝ) * ((T : ℝ) * ebar Z b c) +
      Real.log (ZS Z (spB b c T) m) =
      (T : ℝ) * zeta Z b c m + (T : ℝ) * ((m : ℝ) * ebar Z b c) +
      Real.log (ZS Z (spB b c m) T) := by
    rw [hgT, hgm] at h2
    linarith [h2]
  have hcomm : (m : ℝ) * ((T : ℝ) * ebar Z b c) =
      (T : ℝ) * ((m : ℝ) * ebar Z b c) := by ring
  linarith

/-- **Lemma 32 (elongation)**: for `m ≥ m0 > T ≥ 3`,
`log Z^{(m,b,c)}_T ≤ m/(m0 - T) log Z^{(m0,b,c)}_T`. -/
theorem elongation (Z : PSTS) {b c m m0 T : ℕ} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (hT : 3 ≤ T) (hm0T : T < m0) (hm0m : m0 ≤ m) :
    Real.log (ZS Z (spB b c m) T) ≤
      (m : ℝ) / ((m0 : ℝ) - (T : ℝ)) * Real.log (ZS Z (spB b c m0) T) := by
  have hm0 : 3 ≤ m0 := by omega
  have hm : 3 ≤ m := le_trans hm0 hm0m
  have hTpos : (0 : ℝ) < (T : ℝ) := by exact_mod_cast (by omega : 0 < T)
  have hdenpos : 0 < (m0 : ℝ) - (T : ℝ) := by
    have hTm0 : (T : ℝ) < (m0 : ℝ) := by exact_mod_cast hm0T
    linarith
  let L0 := Real.log (ZS Z (spB b c m0) T)
  let Y0 := Real.log (ZS Z (spB b c T) m0)
  have hY0_nonneg : 0 ≤ Y0 := by
    apply Real.log_nonneg
    exact ZS_ge_one Z (spB b c T) (by omega : 2 ≤ m0)
  have hζT : 0 ≤ zeta Z b c T := zeta_nonneg Z hb hc hT
  have hζant : zeta Z b c m0 ≤ zeta Z b c T :=
    zeta_antitone Z hb hc hT (by omega : T ≤ m0)
  have hζm0 : 0 ≤ zeta Z b c m0 := zeta_nonneg Z hb hc hm0
  have hex0 := exchange_identity Z (b := b) (c := c) (m := m0) (T := T) hb hc hm0 hT
  have hdiff : (m0 : ℝ) * zeta Z b c T - (T : ℝ) * zeta Z b c m0 = L0 - Y0 := by
    linarith [hex0]
  have hlin : ((m0 : ℝ) - (T : ℝ)) * zeta Z b c T ≤ L0 - Y0 := by
    have h1 : (T : ℝ) * zeta Z b c m0 ≤ (T : ℝ) * zeta Z b c T :=
      mul_le_mul_of_nonneg_left hζant (le_of_lt hTpos)
    nlinarith [hdiff]
  have hζ_bound : zeta Z b c T ≤ (L0 - Y0) / ((m0 : ℝ) - (T : ℝ)) := by
    rw [le_div_iff₀ hdenpos]
    linarith
  have hexm := exchange_identity Z (b := b) (c := c) (m := m) (T := T) hb hc hm hT
  have hY_le : Real.log (ZS Z (spB b c T) m) ≤ Y0 := by
    apply Real.log_le_log (ZS_pos Z (spB b c T) (by omega : 2 ≤ m))
    exact ZS_antitone_time Z (spB b c T) (by omega : 2 ≤ m0) hm0m
  have hζm : 0 ≤ zeta Z b c m := zeta_nonneg Z hb hc hm
  have hLm_le : Real.log (ZS Z (spB b c m) T) ≤
      (m : ℝ) * zeta Z b c T + Y0 := by
    have h1 : (T : ℝ) * zeta Z b c m ≥ 0 := mul_nonneg (le_of_lt hTpos) hζm
    linarith [hexm, hY_le, h1]
  have hmpos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast (by omega : 0 < m)
  have hcoef : (1 : ℝ) ≤ (m : ℝ) / ((m0 : ℝ) - (T : ℝ)) := by
    rw [le_div_iff₀ hdenpos]
    have hmm0 : (m0 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm0m
    linarith
  have hmain : (m : ℝ) * zeta Z b c T + Y0 ≤
      (m : ℝ) / ((m0 : ℝ) - (T : ℝ)) * L0 := by
    have hmul := mul_le_mul_of_nonneg_left hζ_bound (le_of_lt hmpos)
    have hcancel : (m : ℝ) * ((L0 - Y0) / ((m0 : ℝ) - (T : ℝ))) + Y0 ≤
        (m : ℝ) / ((m0 : ℝ) - (T : ℝ)) * L0 := by
      have hfac : 0 ≤ ((m : ℝ) / ((m0 : ℝ) - (T : ℝ)) - 1) * Y0 :=
        mul_nonneg (by linarith) hY0_nonneg
      have hident : (m : ℝ) / ((m0 : ℝ) - (T : ℝ)) * L0 -
          ((m : ℝ) * ((L0 - Y0) / ((m0 : ℝ) - (T : ℝ))) + Y0) =
          ((m : ℝ) / ((m0 : ℝ) - (T : ℝ)) - 1) * Y0 := by
        field_simp
        ring
      linarith
    linarith
  linarith

/-- **Theorem 11 (one box controls all larger boxes)**. -/
theorem one_box_controls (Z : PSTS) {T : ℕ} {a t : Spatial} (hT : 3 ≤ T)
    (haT : ∀ j, T < a j) (hat : ∀ j, a j ≤ t j) :
    Real.log (ZS Z t T) ≤
      (∏ j : Fin 3, (t j : ℝ) / ((a j : ℝ) - (T : ℝ))) * Real.log (ZS Z a T) := by
  have ha3 : ∀ j, 3 ≤ a j := fun j => by have := haT j; omega
  have ht3 : ∀ j, 3 ≤ t j := fun j => le_trans (ha3 j) (hat j)
  have ht_eq : t = ![t 0, t 1, t 2] := (triple_eta t).symm
  have ha_eq : a = ![a 0, a 1, a 2] := (triple_eta a).symm
  rw [ht_eq, ha_eq]
  have hden : ∀ j : Fin 3, 0 < (a j : ℝ) - (T : ℝ) := by
    intro j
    have h : (T : ℝ) < (a j : ℝ) := by exact_mod_cast haT j
    linarith
  have hc : ∀ j : Fin 3, 0 ≤ (t j : ℝ) / ((a j : ℝ) - (T : ℝ)) := fun j =>
    div_nonneg (by positivity) (le_of_lt (hden j))
  have hperm1 : ZS Z ![a 0, t 1, t 2] T = ZS Z ![t 1, a 0, t 2] T :=
    PSTS.ZS_swap01 Z (ha3 0) (ht3 1) (ht3 2) hT
  have hperm2 : ZS Z ![a 1, a 0, t 2] T = ZS Z ![t 2, a 0, a 1] T :=
    PSTS.ZS_swap02 Z (ha3 1) (ha3 0) (ht3 2) hT
  have hperm3a : ZS Z ![a 2, a 0, a 1] T = ZS Z ![a 0, a 2, a 1] T :=
    PSTS.ZS_swap01 Z (ha3 2) (ha3 0) (ha3 1) hT
  have hperm3b : ZS Z ![a 0, a 2, a 1] T = ZS Z ![a 0, a 1, a 2] T :=
    PSTS.ZS_swap12 Z (ha3 0) (ha3 2) (ha3 1) hT
  have hL1 : Real.log (ZS Z ![a 0, t 1, t 2] T) =
      Real.log (ZS Z ![t 1, a 0, t 2] T) := by rw [hperm1]
  have hL2 : Real.log (ZS Z ![a 1, a 0, t 2] T) =
      Real.log (ZS Z ![t 2, a 0, a 1] T) := by rw [hperm2]
  have hL3 : Real.log (ZS Z ![a 2, a 0, a 1] T) =
      Real.log (ZS Z ![a 0, a 1, a 2] T) := by rw [hperm3a, hperm3b]
  have hstep1 : Real.log (ZS Z ![t 0, t 1, t 2] T) ≤
      (t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) * Real.log (ZS Z ![a 0, t 1, t 2] T) := by
    have h := elongation Z (b := t 1) (c := t 2) (m := t 0) (m0 := a 0) (T := T)
      (ht3 1) (ht3 2) hT (by have := haT 0; omega) (hat 0)
    simpa [spB] using h
  have hstep2 : Real.log (ZS Z ![t 1, a 0, t 2] T) ≤
      (t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ)) * Real.log (ZS Z ![a 1, a 0, t 2] T) := by
    have h := elongation Z (b := a 0) (c := t 2) (m := t 1) (m0 := a 1) (T := T)
      (ha3 0) (ht3 2) hT (by have := haT 1; omega) (hat 1)
    simpa [spB] using h
  have hstep3 : Real.log (ZS Z ![t 2, a 0, a 1] T) ≤
      (t 2 : ℝ) / ((a 2 : ℝ) - (T : ℝ)) * Real.log (ZS Z ![a 2, a 0, a 1] T) := by
    have h := elongation Z (b := a 0) (c := a 1) (m := t 2) (m0 := a 2) (T := T)
      (ha3 0) (ha3 1) hT (by have := haT 2; omega) (hat 2)
    simpa [spB] using h
  calc Real.log (ZS Z ![t 0, t 1, t 2] T)
      ≤ (t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          Real.log (ZS Z ![a 0, t 1, t 2] T) := hstep1
    _ = (t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          Real.log (ZS Z ![t 1, a 0, t 2] T) := by rw [hL1]
    _ ≤ (t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          ((t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ)) *
            Real.log (ZS Z ![a 1, a 0, t 2] T)) :=
        mul_le_mul_of_nonneg_left hstep2 (hc 0)
    _ = ((t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          ((t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ)))) *
            Real.log (ZS Z ![a 1, a 0, t 2] T) := by ring
    _ = ((t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          ((t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ)))) *
            Real.log (ZS Z ![t 2, a 0, a 1] T) := by rw [hL2]
    _ ≤ ((t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          ((t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ)))) *
          ((t 2 : ℝ) / ((a 2 : ℝ) - (T : ℝ)) *
            Real.log (ZS Z ![a 2, a 0, a 1] T)) :=
        mul_le_mul_of_nonneg_left hstep3 (mul_nonneg (hc 0) (hc 1))
    _ = ((t 0 : ℝ) / ((a 0 : ℝ) - (T : ℝ)) *
          ((t 1 : ℝ) / ((a 1 : ℝ) - (T : ℝ))) *
          ((t 2 : ℝ) / ((a 2 : ℝ) - (T : ℝ)))) *
            Real.log (ZS Z ![a 0, a 1, a 2] T) := by rw [hL3]; ring
    _ = (∏ j : Fin 3, (((![t 0, t 1, t 2] j : ℕ) : ℝ) /
          (((![a 0, a 1, a 2] j : ℕ) : ℝ) - (T : ℝ)))) *
          Real.log (ZS Z ![a 0, a 1, a 2] T) := by
        rw [Fin.prod_univ_three]
        simp

/-- Equation (34): every spatial torus with all sides at least `2T` satisfies
`log Z_t(T) ≤ V(t)/T³ · X(T)`. -/
theorem box_bound_cube (Z : PSTS) {T : ℕ} (hT : 3 ≤ T) {t : Spatial}
    (ht : ∀ j, 2 * T ≤ t j) :
    Real.log (ZS Z t T) ≤
      (((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (T : ℝ) ^ 3) * Xc Z T := by
  have haT : ∀ j : Fin 3, T < cube (2 * T) j := by
    intro j; unfold cube; omega
  have hat : ∀ j : Fin 3, cube (2 * T) j ≤ t j := by
    intro j; unfold cube; exact ht j
  have h := one_box_controls Z (a := cube (2 * T)) (t := t) hT haT hat
  have hprod : (∏ j : Fin 3, (t j : ℝ) / ((cube (2 * T) j : ℝ) - (T : ℝ))) =
      ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (T : ℝ) ^ 3 := by
    rw [Fin.prod_univ_three]
    simp [cube]
    have hTne : (T : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  have hXc : Xc Z T = Real.log (ZS Z (cube (2 * T)) T) := rfl
  rw [hprod, ← hXc] at h
  exact h

end YM.W7A
