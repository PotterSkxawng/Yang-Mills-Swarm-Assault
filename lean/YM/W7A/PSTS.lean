import Mathlib
import YM.W7A.Constants

/-!
# report: abstract positive symmetric torus systems (PSTS) and the finite-torus core

Formalizes the abstract PSTS objects of v4 ("Finite Tori") §§11-12
(see `research/V4_CORE_AUDIT.md` §1.4, §1.8, §2):

* `PSTS` : partition function on 4-tori (multisets of four side lengths) with
  `Z ≥ 1` and the transfer-spectrum data (P2), encoded by the eigenvalue
  sequence `1 = r₀ ≥ r₁ ≥ ... ≥ 0` of the normalised transfer operator,
  `∑ rᵢ² < ∞`, and `Z(s, M) = λ₀(s)^M ∑ᵢ rᵢ^M`.
* `ZS`, `X`, `D` : normalised trace `Tr R_s^M`, thermal pressure `log ZS`,
  excited trace `ZS - 1`.
* `purity` : the unnormalised purity defect `ψ_s(T) = 2 log Z(s,T) - log Z(s,2T)`.
* `MPrimAt`, `BPrimAt` : `(M°)` and `(B°)` at `T0`.
* `MPrimeAlong` : `(M°)` along a family of PSTS with constant `t0`.

Proved here:
* Lemma 30(E2): monotonicity of `ZS`, submultiplicativity of `D`, decay bound.
* Lemma 30(E3): `exp(-ψ) = ∑ pᵢ²`, `X ≤ ψ ≤ 2X`.
* Lemma 35 (purity conversion) with the exact `1/4097 -> 1/8192` constants.
* Lemma 107 half: `X ≤ x* ⇒ (M°)`.

No axioms, no `sorry`.
-/

namespace YM.W7A

open scoped BigOperators
open Filter Topology

/-- A spatial torus: three side lengths. -/
abbrev Spatial := Fin 3 → ℕ

/-- Adjoin a time extent `M` to a spatial torus `s`, as a multiset of four side
lengths (multiset representation makes permutation symmetry definitional). -/
def ext (s : Spatial) (M : ℕ) : Multiset ℕ := ({s 0, s 1, s 2, M} : Multiset ℕ)

/-- Cubic spatial torus of side `L`. -/
def cube (L : ℕ) : Spatial := fun _ => L

lemma ext_card (s : Spatial) (M : ℕ) : (ext s M).card = 4 := by
  simp [ext]

lemma ext_entries {s : Spatial} {M : ℕ} (hs : ∀ j, 3 ≤ s j) (hM : 3 ≤ M) :
    ∀ x ∈ ext s M, 3 ≤ x := by
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  intro x hx
  simp [ext, Multiset.mem_cons, Multiset.mem_singleton] at hx
  rcases hx with h | h | h | h <;> omega

/-- Spectral data of the normalised transfer operator of a spatial torus:
eigenvalues `1 = r 0 ≥ r 1 ≥ ... ≥ 0` with `∑ (r i)^2 < ∞`. -/
structure TransferSpectrum where
  lam0 : ℝ
  lam0_pos : 0 < lam0
  r : ℕ → ℝ
  r_zero : r 0 = 1
  r_nonneg : ∀ i, 0 ≤ r i
  r_le_one : ∀ i, r i ≤ 1
  r_antitone : Antitone r
  summable_sq : Summable fun i => (r i) ^ 2

namespace TransferSpectrum

lemma summable_pow (T : TransferSpectrum) {M : ℕ} (hM : 2 ≤ M) :
    Summable fun i => (T.r i) ^ M := by
  refine Summable.of_nonneg_of_le (f := fun i => (T.r i) ^ 2)
    (g := fun i => (T.r i) ^ M) ?_ ?_ T.summable_sq
  · intro i
    exact pow_nonneg (T.r_nonneg i) M
  · intro i
    obtain ⟨k, hk⟩ : ∃ k, M = 2 + k := ⟨M - 2, by omega⟩
    subst hk
    rw [pow_add]
    have hk1 : (T.r i) ^ k ≤ 1 := pow_le_one₀ (T.r_nonneg i) (T.r_le_one i)
    nlinarith [pow_nonneg (T.r_nonneg i) 2, pow_nonneg (T.r_nonneg i) k]

end TransferSpectrum

/-- A positive symmetric torus system (PSTS), Definition in §11.1:
`part` is the partition function on 4-tori (a symmetric function of the four
sides), `part_ge_one` is (P1) (`Z ≥ 1`), and `spec`/`trace_eq` encode (P2):
`Z(s, M) = Tr T_s^M = λ₀(s)^M ∑ᵢ rᵢ(s)^M`. -/
structure PSTS where
  part : Multiset ℕ → ℝ
  part_ge_one : ∀ n : Multiset ℕ, n.card = 4 → (∀ x ∈ n, 3 ≤ x) → 1 ≤ part n
  spec : Spatial → TransferSpectrum
  trace_eq : ∀ (s : Spatial) (M : ℕ), (∀ j, 3 ≤ s j) → 3 ≤ M →
    part (ext s M) = (spec s).lam0 ^ M * ∑' i, ((spec s).r i) ^ M

namespace PSTS

variable (Z : PSTS)

/-- Normalised trace `Z_s(M) = Tr R_s^M = ∑ᵢ rᵢ(s)^M`. -/
noncomputable def ZS (s : Spatial) (M : ℕ) : ℝ :=
  ∑' i, ((Z.spec s).r i) ^ M

/-- Thermal pressure `X_s(M) = log Z_s(M)`. -/
noncomputable def X (s : Spatial) (M : ℕ) : ℝ := Real.log (ZS Z s M)

/-- Excited trace `D_s(M) = Z_s(M) - 1`. -/
noncomputable def D (s : Spatial) (M : ℕ) : ℝ := ZS Z s M - 1

/-- Purity defect `ψ_s(T) = 2 log Z(s,T) - log Z(s,2T)` of the unnormalised
partition functions. -/
noncomputable def purity (s : Spatial) (T : ℕ) : ℝ :=
  2 * Real.log (Z.part (ext s T)) - Real.log (Z.part (ext s (2 * T)))

/-- The cube pressure `X(T) = X_{(2T)^3}(T)` of §§11-12. -/
noncomputable def Xc (T : ℕ) : ℝ := X Z (cube (2 * T)) T

/-- `(M°)` at `T0`: `ψ_{(2T0)^3}(T0) ≤ 1/4097`. -/
noncomputable def MPrimAt (T0 : ℕ) : Prop :=
  purity Z (cube (2 * T0)) T0 ≤ 1 / 4097

/-- `(B°)` at `T0`: `X_{(2T0)^3}(T0) ≤ 1/8192`. -/
noncomputable def BPrimAt (T0 : ℕ) : Prop :=
  Xc Z T0 ≤ 1 / 8192

/-! ## Trace series (Lemma 30(E2)) -/

lemma summable_pow_Z (s : Spatial) {M : ℕ} (hM : 2 ≤ M) :
    Summable fun i => ((Z.spec s).r i) ^ M :=
  (Z.spec s).summable_pow hM

lemma summable_shift_pow (s : Spatial) {M : ℕ} (hM : 2 ≤ M) :
    Summable fun i => ((Z.spec s).r (i + 1)) ^ M :=
  (Z.summable_pow_Z s hM).comp_injective Nat.succ_injective

lemma ZS_eq_one_add (s : Spatial) {M : ℕ} (hM : 2 ≤ M) :
    ZS Z s M = 1 + ∑' i, ((Z.spec s).r (i + 1)) ^ M := by
  unfold ZS
  rw [Summable.tsum_eq_zero_add (Z.summable_pow_Z s hM)]
  simp [(Z.spec s).r_zero]

lemma ZS_ge_one (s : Spatial) {M : ℕ} (hM : 2 ≤ M) : 1 ≤ ZS Z s M := by
  rw [ZS_eq_one_add Z s hM]
  have hnonneg : 0 ≤ ∑' i, ((Z.spec s).r (i + 1)) ^ M :=
    tsum_nonneg (fun i => pow_nonneg ((Z.spec s).r_nonneg (i + 1)) M)
  linarith

lemma ZS_pos (s : Spatial) {M : ℕ} (hM : 2 ≤ M) : 0 < ZS Z s M :=
  lt_of_lt_of_le zero_lt_one (ZS_ge_one Z s hM)

lemma ZS_antitone_time (s : Spatial) {M N : ℕ} (hM : 2 ≤ M) (hMN : M ≤ N) :
    ZS Z s N ≤ ZS Z s M := by
  unfold ZS
  apply Summable.tsum_le_tsum (f := fun i => ((Z.spec s).r i) ^ N)
    (g := fun i => ((Z.spec s).r i) ^ M)
  · intro i
    exact pow_le_pow_of_le_one ((Z.spec s).r_nonneg i) ((Z.spec s).r_le_one i) hMN
  · exact Z.summable_pow_Z s (le_trans hM hMN)
  · exact Z.summable_pow_Z s hM

lemma ZS_le_two (s : Spatial) {M : ℕ} (hM : 2 ≤ M) : ZS Z s M ≤ ZS Z s 2 :=
  ZS_antitone_time Z s (by norm_num) hM

lemma D_eq_tsum (s : Spatial) {M : ℕ} (hM : 2 ≤ M) :
    D Z s M = ∑' i, ((Z.spec s).r (i + 1)) ^ M := by
  unfold D
  rw [ZS_eq_one_add Z s hM]
  ring

lemma D_nonneg (s : Spatial) {M : ℕ} (hM : 2 ≤ M) : 0 ≤ D Z s M := by
  rw [D_eq_tsum Z s hM]
  exact tsum_nonneg (fun i => pow_nonneg ((Z.spec s).r_nonneg (i + 1)) M)

lemma D_antitone_time (s : Spatial) {M N : ℕ} (hM : 2 ≤ M) (hMN : M ≤ N) :
    D Z s N ≤ D Z s M := by
  have h := ZS_antitone_time Z s hM hMN
  unfold D
  linarith

/-- `∑ aᵢ bᵢ ≤ (∑ aᵢ)(∑ bᵢ)` for nonnegative summable sequences. -/
private lemma tsum_mul_diag_le {a b : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i)
    (hsa : Summable a) (hsb : Summable b) :
    ∑' i, a i * b i ≤ (∑' i, a i) * (∑' i, b i) := by
  apply Real.tsum_le_of_sum_range_le
  · intro n
    exact mul_nonneg (ha n) (hb n)
  · intro N
    have hdiag : ∑ i ∈ Finset.range N, a i * b i ≤
        (∑ i ∈ Finset.range N, a i) * (∑ j ∈ Finset.range N, b j) := by
      rw [Finset.sum_mul_sum]
      apply Finset.sum_le_sum
      intro i hi
      exact Finset.single_le_sum (f := fun j => a i * b j)
        (fun j _ => mul_nonneg (ha i) (hb j)) hi
    have hA : ∑ i ∈ Finset.range N, a i ≤ ∑' i, a i :=
      hsa.sum_le_tsum (Finset.range N) (fun i _ => ha i)
    have hB : ∑ j ∈ Finset.range N, b j ≤ ∑' j, b j :=
      hsb.sum_le_tsum (Finset.range N) (fun j _ => hb j)
    have hprod : (∑ i ∈ Finset.range N, a i) * (∑ j ∈ Finset.range N, b j) ≤
        (∑' i, a i) * (∑' j, b j) :=
      mul_le_mul hA hB (Finset.sum_nonneg fun j _ => hb j) (tsum_nonneg ha)
    exact le_trans hdiag hprod

/-- `∑ aᵢ² ≤ (∑ aᵢ)²` for a nonnegative summable sequence. -/
private lemma tsum_sq_le_sq_tsum {a : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i) (hsa : Summable a) :
    ∑' i, (a i) ^ 2 ≤ (∑' i, a i) ^ 2 := by
  have h := tsum_mul_diag_le ha ha hsa hsa
  simpa [sq] using h

/-- (E2) `D_s(M' + M'') ≤ D_s(M') D_s(M'')`. -/
lemma D_add_le (s : Spatial) {M N : ℕ} (hM : 2 ≤ M) (hN : 2 ≤ N) :
    D Z s (M + N) ≤ D Z s M * D Z s N := by
  have hMN : 2 ≤ M + N := by omega
  rw [D_eq_tsum Z s hMN, D_eq_tsum Z s hM, D_eq_tsum Z s hN]
  have hterm : ∀ i : ℕ, ((Z.spec s).r (i + 1)) ^ (M + N) =
      ((Z.spec s).r (i + 1)) ^ M * ((Z.spec s).r (i + 1)) ^ N := by
    intro i
    rw [pow_add]
  calc ∑' i, ((Z.spec s).r (i + 1)) ^ (M + N)
      = ∑' i, ((Z.spec s).r (i + 1)) ^ M * ((Z.spec s).r (i + 1)) ^ N := by
        apply tsum_congr; intro i; exact hterm i
    _ ≤ (∑' i, ((Z.spec s).r (i + 1)) ^ M) *
          (∑' i, ((Z.spec s).r (i + 1)) ^ N) := by
        exact tsum_mul_diag_le (fun i => pow_nonneg ((Z.spec s).r_nonneg (i + 1)) M)
          (fun i => pow_nonneg ((Z.spec s).r_nonneg (i + 1)) N)
          (Z.summable_shift_pow s hM) (Z.summable_shift_pow s hN)

lemma r1_pow_le_D (s : Spatial) {M : ℕ} (hM : 2 ≤ M) :
    ((Z.spec s).r 1) ^ M ≤ D Z s M := by
  rw [D_eq_tsum Z s hM]
  exact Summable.le_tsum (Z.summable_shift_pow s hM) 0
    (fun j _ => pow_nonneg ((Z.spec s).r_nonneg (j + 1)) M)

lemma D_time_le (s : Spatial) {M M' : ℕ} (hM' : 2 ≤ M') (hMM' : M' ≤ M)
    {δ : ℝ} (hδ : 0 ≤ δ) (hr1 : (Z.spec s).r 1 ≤ Real.exp (-δ)) :
    D Z s M ≤ Real.exp (-δ * ((M - M' : ℕ) : ℝ)) * D Z s M' := by
  have hM : 2 ≤ M := le_trans hM' hMM'
  rw [D_eq_tsum Z s hM, D_eq_tsum Z s hM']
  have hMeq : M = M' + (M - M') := by omega
  have hterm : ∀ i : ℕ, ((Z.spec s).r (i + 1)) ^ M ≤
      Real.exp (-δ * ((M - M' : ℕ) : ℝ)) * ((Z.spec s).r (i + 1)) ^ M' := by
    intro i
    have hrle0 : (Z.spec s).r (i + 1) ≤ (Z.spec s).r 1 :=
      (Z.spec s).r_antitone (by omega)
    have hrle : (Z.spec s).r (i + 1) ≤ Real.exp (-δ) := le_trans hrle0 hr1
    have hpow : ((Z.spec s).r (i + 1)) ^ (M - M') ≤
        (Real.exp (-δ)) ^ (M - M') :=
      pow_le_pow_left₀ ((Z.spec s).r_nonneg (i + 1)) hrle (M - M')
    have hexp : (Real.exp (-δ)) ^ (M - M') =
        Real.exp (-δ * ((M - M' : ℕ) : ℝ)) := by
      rw [← Real.exp_natCast_mul]
      congr 1
      push_cast
      ring
    calc ((Z.spec s).r (i + 1)) ^ M
        = ((Z.spec s).r (i + 1)) ^ (M' + (M - M')) :=
          congrArg (fun k => ((Z.spec s).r (i + 1)) ^ k) hMeq
      _ = ((Z.spec s).r (i + 1)) ^ M' * ((Z.spec s).r (i + 1)) ^ (M - M') := pow_add _ _ _
      _ ≤ ((Z.spec s).r (i + 1)) ^ M' *
            Real.exp (-δ * ((M - M' : ℕ) : ℝ)) := by
          exact mul_le_mul_of_nonneg_left (by rw [← hexp]; exact hpow)
            (pow_nonneg ((Z.spec s).r_nonneg (i + 1)) M')
      _ = Real.exp (-δ * ((M - M' : ℕ) : ℝ)) * ((Z.spec s).r (i + 1)) ^ M' := by
          ring
  have hsumm : Summable fun i : ℕ =>
      Real.exp (-δ * ((M - M' : ℕ) : ℝ)) * ((Z.spec s).r (i + 1)) ^ M' :=
    (Z.summable_shift_pow s hM').mul_left _
  calc ∑' i, ((Z.spec s).r (i + 1)) ^ M
      ≤ ∑' i, Real.exp (-δ * ((M - M' : ℕ) : ℝ)) * ((Z.spec s).r (i + 1)) ^ M' :=
        Summable.tsum_le_tsum hterm (Z.summable_shift_pow s hM) hsumm
    _ = Real.exp (-δ * ((M - M' : ℕ) : ℝ)) *
          ∑' i, ((Z.spec s).r (i + 1)) ^ M' := by
        rw [tsum_mul_left]

lemma r_lt_one_of_r1_lt_one (s : Spatial) (h : (Z.spec s).r 1 < 1)
    {i : ℕ} (hi : i ≠ 0) : (Z.spec s).r i < 1 := by
  have h1i : 1 ≤ i := by omega
  have hle : (Z.spec s).r i ≤ (Z.spec s).r 1 := (Z.spec s).r_antitone h1i
  linarith

/-! ## E1: `λ₀ ≥ 1` and permutation invariance of spectra -/

lemma lam0_ge_one (s : Spatial) (hs : ∀ j, 3 ≤ s j) : 1 ≤ (Z.spec s).lam0 := by
  by_contra hlt
  have hlt' : (Z.spec s).lam0 < 1 := lt_of_not_ge hlt
  have hpos : 0 < (Z.spec s).lam0 := (Z.spec s).lam0_pos
  have habs : |(Z.spec s).lam0| < 1 := by rwa [abs_of_pos hpos]
  have htend : Tendsto (fun M : ℕ => ((Z.spec s).lam0) ^ M) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_abs_lt_one habs
  have htend2 : Tendsto (fun M : ℕ => ((Z.spec s).lam0) ^ M * ZS Z s 2)
      atTop (𝓝 0) := by
    simpa using htend.mul_const (ZS Z s 2)
  have hev : ∀ᶠ M : ℕ in atTop, ((Z.spec s).lam0) ^ M * ZS Z s 2 < 1 :=
    (tendsto_order.mp htend2).2 1 one_pos
  have hev3 : ∀ᶠ M : ℕ in atTop, 3 ≤ M := eventually_atTop.2 ⟨3, fun M hM => hM⟩
  obtain ⟨M, hM1, hM3⟩ := (hev.and hev3).exists
  have hZge : 1 ≤ Z.part (ext s M) :=
    Z.part_ge_one (ext s M) (ext_card s M) (ext_entries hs hM3)
  have htr := Z.trace_eq s M hs hM3
  have hZSle : ZS Z s M ≤ ZS Z s 2 := ZS_antitone_time Z s (by norm_num) (by omega : 2 ≤ M)
  have hrpow : 0 < ((Z.spec s).lam0) ^ M := pow_pos hpos M
  have hmul : ((Z.spec s).lam0) ^ M * ZS Z s M ≤
      ((Z.spec s).lam0) ^ M * ZS Z s 2 :=
    mul_le_mul_of_nonneg_left hZSle (le_of_lt hrpow)
  have hle : Z.part (ext s M) ≤ ((Z.spec s).lam0) ^ M * ZS Z s 2 := by
    calc Z.part (ext s M) = ((Z.spec s).lam0) ^ M * ZS Z s M := htr
      _ ≤ _ := hmul
  linarith

private lemma lam0_eq_of_lt {a b : ℝ} {A B : ℕ → ℝ}
    (ha : 0 < a) (hb : 0 < b) (hlt : a < b)
    (hB1 : ∀ M, 2 ≤ M → 1 ≤ B M)
    (hA2 : ∀ M, 2 ≤ M → A M ≤ A 2) (hA2pos : 0 < A 2)
    (hApos : ∀ M, 2 ≤ M → 0 < A M)
    (htr : ∀ M, 3 ≤ M → a ^ M * A M = b ^ M * B M) : False := by
  let q := a / b
  have hq0 : 0 < q := div_pos ha hb
  have hq1 : q < 1 := (div_lt_one hb).mpr hlt
  have hqabs : |q| < 1 := by rwa [abs_of_pos hq0]
  have hlim : Tendsto (fun M : ℕ => q ^ M) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_abs_lt_one hqabs
  have hev : ∀ᶠ M : ℕ in atTop, 1 / A 2 ≤ q ^ M := by
    apply eventually_atTop.2
    refine ⟨3, fun M hM => ?_⟩
    have hM2 : 2 ≤ M := by omega
    have hAMpos : 0 < A M := hApos M hM2
    have hAMne : A M ≠ 0 := ne_of_gt hAMpos
    have hbMne : b ^ M ≠ 0 := pow_ne_zero M (ne_of_gt hb)
    have hq_eq : q ^ M = B M / A M := by
      unfold q
      rw [div_pow, div_eq_div_iff (pow_ne_zero M (ne_of_gt hb)) hAMne]
      have h' := htr M hM
      rw [mul_comm (b ^ M) (B M)] at h'
      exact h'
    rw [hq_eq]
    have h1 : 1 / A 2 ≤ 1 / A M := by
      apply one_div_le_one_div_of_le hAMpos (hA2 M hM2)
    have h2 : 1 / A M ≤ B M / A M := by
      rw [div_le_div_iff_of_pos_right hAMpos]
      exact hB1 M hM2
    exact le_trans h1 h2
  have hconst : Tendsto (fun _ : ℕ => (1 : ℝ) / A 2) atTop (𝓝 (1 / A 2)) :=
    tendsto_const_nhds
  have hle0 : 1 / A 2 ≤ 0 := le_of_tendsto_of_tendsto hconst hlim hev
  have hpos : 0 < 1 / A 2 := one_div_pos.mpr hA2pos
  linarith

lemma spectrum_eq_of_part_eq {s s' : Spatial}
    (hs : ∀ j, 3 ≤ s j) (hs' : ∀ j, 3 ≤ s' j)
    (hpart : ∀ M : ℕ, 3 ≤ M → Z.part (ext s M) = Z.part (ext s' M)) :
    (Z.spec s).lam0 = (Z.spec s').lam0 ∧
      ∀ M : ℕ, 3 ≤ M → ZS Z s M = ZS Z s' M := by
  have ha : 0 < (Z.spec s).lam0 := (Z.spec s).lam0_pos
  have hb : 0 < (Z.spec s').lam0 := (Z.spec s').lam0_pos
  have htr : ∀ M, 3 ≤ M → (Z.spec s).lam0 ^ M * ZS Z s M =
      (Z.spec s').lam0 ^ M * ZS Z s' M := by
    intro M hM
    unfold ZS
    rw [← Z.trace_eq s M hs hM, ← Z.trace_eq s' M hs' hM]
    exact hpart M hM
  have hA1 : ∀ M, 2 ≤ M → 1 ≤ ZS Z s M := fun M hM => ZS_ge_one Z s hM
  have hB1 : ∀ M, 2 ≤ M → 1 ≤ ZS Z s' M := fun M hM => ZS_ge_one Z s' hM
  have hApos : ∀ M, 2 ≤ M → 0 < ZS Z s M := fun M hM => ZS_pos Z s hM
  have hBpos : ∀ M, 2 ≤ M → 0 < ZS Z s' M := fun M hM => ZS_pos Z s' hM
  have hA2 : ∀ M, 2 ≤ M → ZS Z s M ≤ ZS Z s 2 := fun M hM => ZS_le_two Z s hM
  have hB2 : ∀ M, 2 ≤ M → ZS Z s' M ≤ ZS Z s' 2 := fun M hM => ZS_le_two Z s' hM
  have hA2pos : 0 < ZS Z s 2 := ZS_pos Z s (by norm_num)
  have hB2pos : 0 < ZS Z s' 2 := ZS_pos Z s' (by norm_num)
  have hlam : (Z.spec s).lam0 = (Z.spec s').lam0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact lam0_eq_of_lt ha hb hlt hB1 hA2 hA2pos hApos htr
    · exact lam0_eq_of_lt hb ha hgt hA1 hB2 hB2pos hBpos
        (fun M hM => (htr M hM).symm)
  refine ⟨hlam, ?_⟩
  intro M hM
  have h := htr M hM
  rw [hlam] at h
  have hpowpos : 0 < (Z.spec s').lam0 ^ M := pow_pos hb M
  exact mul_left_cancel₀ (ne_of_gt hpowpos) h

/-! ### Explicit spatial permutation invariance -/

lemma ext_swap01 (a b c d : ℕ) : ext ![a, b, c] d = ext ![b, a, c] d := by
  ext x
  simp [ext, Multiset.count_cons, Multiset.count_singleton]
  split_ifs <;> omega

lemma ext_swap02 (a b c d : ℕ) : ext ![a, b, c] d = ext ![c, b, a] d := by
  ext x
  simp [ext, Multiset.count_cons, Multiset.count_singleton]
  split_ifs <;> omega

lemma ext_swap12 (a b c d : ℕ) : ext ![a, b, c] d = ext ![a, c, b] d := by
  ext x
  simp [ext, Multiset.count_cons, Multiset.count_singleton]
  split_ifs <;> omega

lemma entries3 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    ∀ j : Fin 3, 3 ≤ (![a, b, c] : Spatial) j := by
  intro j
  fin_cases j <;> simp [ha, hb, hc]

lemma spatial_perm01 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    (Z.spec ![a, b, c]).lam0 = (Z.spec ![b, a, c]).lam0 ∧
      ∀ M, 3 ≤ M → ZS Z ![a, b, c] M = ZS Z ![b, a, c] M := by
  apply spectrum_eq_of_part_eq
  · exact entries3 ha hb hc
  · exact entries3 hb ha hc
  · intro M _
    rw [ext_swap01]

lemma spatial_perm02 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    (Z.spec ![a, b, c]).lam0 = (Z.spec ![c, b, a]).lam0 ∧
      ∀ M, 3 ≤ M → ZS Z ![a, b, c] M = ZS Z ![c, b, a] M := by
  apply spectrum_eq_of_part_eq
  · exact entries3 ha hb hc
  · exact entries3 hc hb ha
  · intro M _
    rw [ext_swap02]

lemma spatial_perm12 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    (Z.spec ![a, b, c]).lam0 = (Z.spec ![a, c, b]).lam0 ∧
      ∀ M, 3 ≤ M → ZS Z ![a, b, c] M = ZS Z ![a, c, b] M := by
  apply spectrum_eq_of_part_eq
  · exact entries3 ha hb hc
  · exact entries3 ha hc hb
  · intro M _
    rw [ext_swap12]

lemma ZS_swap01 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    {M : ℕ} (hM : 3 ≤ M) :
    ZS Z ![a, b, c] M = ZS Z ![b, a, c] M :=
  (spatial_perm01 Z ha hb hc).2 M hM

lemma ZS_swap02 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    {M : ℕ} (hM : 3 ≤ M) :
    ZS Z ![a, b, c] M = ZS Z ![c, b, a] M :=
  (spatial_perm02 Z ha hb hc).2 M hM

lemma ZS_swap12 {a b c : ℕ} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    {M : ℕ} (hM : 3 ≤ M) :
    ZS Z ![a, b, c] M = ZS Z ![a, c, b] M :=
  (spatial_perm12 Z ha hb hc).2 M hM

lemma cube_eq_vec (L : ℕ) : cube L = ![L, L, L] := by
  funext i
  fin_cases i <;> rfl

/-! ## Purity defect and Lemma 30(E3) -/

lemma purity_eq_X (s : Spatial) {T : ℕ} (hs : ∀ j, 3 ≤ s j) (hT : 3 ≤ T) :
    purity Z s T = 2 * X Z s T - X Z s (2 * T) := by
  have hT2 : 3 ≤ 2 * T := by omega
  have hZsT : 0 < ZS Z s T := ZS_pos Z s (by omega)
  have hZs2T : 0 < ZS Z s (2 * T) := ZS_pos Z s (by omega)
  have hlam : 0 < (Z.spec s).lam0 := (Z.spec s).lam0_pos
  have hpartT := Z.trace_eq s T hs hT
  have hpart2T := Z.trace_eq s (2 * T) hs hT2
  unfold purity X
  rw [hpartT, hpart2T]
  have hlogT : Real.log ((Z.spec s).lam0 ^ T * ∑' i, ((Z.spec s).r i) ^ T) =
      (T : ℝ) * Real.log (Z.spec s).lam0 + Real.log (ZS Z s T) := by
    rw [Real.log_mul (pow_ne_zero T (ne_of_gt hlam))
      (ne_of_gt (by simpa [ZS] using hZsT)), Real.log_pow]
    rfl
  have hlog2T : Real.log ((Z.spec s).lam0 ^ (2 * T) * ∑' i, ((Z.spec s).r i) ^ (2 * T)) =
      ((2 * T : ℕ) : ℝ) * Real.log (Z.spec s).lam0 +
        Real.log (ZS Z s (2 * T)) := by
    rw [Real.log_mul (pow_ne_zero (2 * T) (ne_of_gt hlam))
      (ne_of_gt (by simpa [ZS] using hZs2T)), Real.log_pow]
    rfl
  rw [hlogT, hlog2T]
  push_cast
  ring

lemma exp_neg_X_eq_inv (s : Spatial) {T : ℕ} (hT : 2 ≤ T) :
    Real.exp (-X Z s T) = (ZS Z s T)⁻¹ := by
  unfold X
  rw [Real.exp_neg, Real.exp_log (ZS_pos Z s hT)]

lemma sum_pi_eq_one (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    ∑' i, ((Z.spec s).r i) ^ T / ZS Z s T = 1 := by
  have hT2 : 2 ≤ T := by omega
  rw [tsum_div_const]
  change ZS Z s T / ZS Z s T = 1
  exact div_self (ne_of_gt (ZS_pos Z s hT2))

lemma summable_pi (s : Spatial) {T : ℕ} (hT : 3 ≤ T) :
    Summable fun i => ((Z.spec s).r i) ^ T / ZS Z s T :=
  Summable.div_const (Z.summable_pow_Z s (by omega : 2 ≤ T)) (ZS Z s T)

lemma summable_shift_pi (s : Spatial) {T : ℕ} (hT : 3 ≤ T) :
    Summable fun i => ((Z.spec s).r (i + 1)) ^ T / ZS Z s T :=
  Summable.div_const (Z.summable_shift_pow s (by omega : 2 ≤ T)) (ZS Z s T)

lemma summable_pi_sq (s : Spatial) {T : ℕ} (hT : 3 ≤ T) :
    Summable fun i => (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2 := by
  have hfun : (fun i => (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2) =
      fun i => ((Z.spec s).r i) ^ (2 * T) / (ZS Z s T) ^ 2 := by
    funext i
    have hsq : (((Z.spec s).r i) ^ T) ^ 2 = ((Z.spec s).r i) ^ (2 * T) := by
      rw [← pow_mul]
      congr 1
      omega
    rw [div_pow, hsq]
  rw [hfun]
  exact Summable.div_const (Z.summable_pow_Z s (by omega : 2 ≤ 2 * T)) ((ZS Z s T) ^ 2)

lemma term0_eq (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    (((Z.spec s).r 0) ^ T / ZS Z s T) ^ 2 = (Real.exp (-X Z s T)) ^ 2 := by
  rw [(Z.spec s).r_zero, one_pow]
  have h := exp_neg_X_eq_inv Z s (by omega : 2 ≤ T)
  rw [show (1 : ℝ) / ZS Z s T = (ZS Z s T)⁻¹ from one_div _]
  rw [h]

lemma exp_neg_X_eq_inv' (s : Spatial) {T : ℕ} (hT : 2 ≤ T) :
    Real.exp (-X Z s T) = (ZS Z s T)⁻¹ := exp_neg_X_eq_inv Z s hT

lemma exp_neg_purity_eq (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    Real.exp (-purity Z s T) =
      ∑' i, (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2 := by
  have hT2 : 2 ≤ T := by omega
  have hZsT : 0 < ZS Z s T := ZS_pos Z s hT2
  have hZs2T : 0 < ZS Z s (2 * T) := ZS_pos Z s (by omega)
  have hX1 : Real.exp (X Z s T) = ZS Z s T := Real.exp_log hZsT
  have hX2 : Real.exp (X Z s (2 * T)) = ZS Z s (2 * T) := Real.exp_log hZs2T
  have h2 : Real.exp (-(2 * X Z s T)) = ((ZS Z s T) ^ 2)⁻¹ := by
    rw [Real.exp_neg]
    congr 1
    rw [show 2 * X Z s T = X Z s T + X Z s T by ring, Real.exp_add, hX1]
    ring
  have hmain : Real.exp (-purity Z s T) = ZS Z s (2 * T) / (ZS Z s T) ^ 2 := by
    rw [purity_eq_X Z s hs hT,
      show -(2 * X Z s T - X Z s (2 * T)) = X Z s (2 * T) + -(2 * X Z s T) by ring,
      Real.exp_add, hX2, h2, div_eq_mul_inv]
  have hrew : (∑' i, (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2) =
      ZS Z s (2 * T) / (ZS Z s T) ^ 2 := by
    calc ∑' i, (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2
        = ∑' i, ((Z.spec s).r i) ^ (2 * T) / (ZS Z s T) ^ 2 := by
          apply tsum_congr
          intro i
          have hsq : (((Z.spec s).r i) ^ T) ^ 2 = ((Z.spec s).r i) ^ (2 * T) := by
            rw [← pow_mul]
            congr 1
            omega
          rw [div_pow, hsq]
      _ = (∑' i, ((Z.spec s).r i) ^ (2 * T)) / (ZS Z s T) ^ 2 := by rw [tsum_div_const]
      _ = ZS Z s (2 * T) / (ZS Z s T) ^ 2 := rfl
  rw [hmain, ← hrew]

lemma exp_neg_purity_le_exp_neg_X (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ}
    (hT : 3 ≤ T) :
    Real.exp (-purity Z s T) ≤ Real.exp (-X Z s T) := by
  rw [exp_neg_purity_eq Z s hs hT, exp_neg_X_eq_inv Z s (by omega : 2 ≤ T)]
  have hsum := sum_pi_eq_one Z s hs hT
  have hsummable := summable_pi_sq Z s hT
  have hsummable1 := summable_pi Z s hT
  have hZsT : 0 < ZS Z s T := ZS_pos Z s (by omega : 2 ≤ T)
  have hterm : ∀ i, (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2 ≤
      (1 / ZS Z s T) * (((Z.spec s).r i) ^ T / ZS Z s T) := by
    intro i
    have hp0 : 0 ≤ ((Z.spec s).r i) ^ T / ZS Z s T :=
      div_nonneg (pow_nonneg ((Z.spec s).r_nonneg i) T) (le_of_lt hZsT)
    have hpow1 : ((Z.spec s).r i) ^ T ≤ 1 :=
      pow_le_one₀ ((Z.spec s).r_nonneg i) ((Z.spec s).r_le_one i)
    have hp1 : ((Z.spec s).r i) ^ T / ZS Z s T ≤ 1 / ZS Z s T := by
      rw [div_le_div_iff_of_pos_right hZsT]
      exact hpow1
    calc (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2
        = (((Z.spec s).r i) ^ T / ZS Z s T) * (((Z.spec s).r i) ^ T / ZS Z s T) := sq _
      _ ≤ (1 / ZS Z s T) * (((Z.spec s).r i) ^ T / ZS Z s T) :=
          mul_le_mul_of_nonneg_right hp1 hp0
  calc ∑' i, (((Z.spec s).r i) ^ T / ZS Z s T) ^ 2
      ≤ ∑' i, (1 / ZS Z s T) * (((Z.spec s).r i) ^ T / ZS Z s T) :=
        Summable.tsum_le_tsum hterm hsummable (Summable.mul_left (1 / ZS Z s T) hsummable1)
    _ = (1 / ZS Z s T) * ∑' i, (((Z.spec s).r i) ^ T / ZS Z s T) := by
        rw [tsum_mul_left]
    _ = (1 / ZS Z s T) * 1 := by rw [hsum]
    _ = 1 / ZS Z s T := mul_one _
    _ = (ZS Z s T)⁻¹ := one_div _

lemma exp_neg_two_mul_X_eq (s : Spatial) {T : ℕ} (hT : 2 ≤ T) :
    Real.exp (-(2 * X Z s T)) = (Real.exp (-X Z s T)) ^ 2 := by
  rw [show -(2 * X Z s T) = (-X Z s T) + (-X Z s T) by ring, Real.exp_add, sq]

lemma two_X_le_purity_exp (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    (Real.exp (-X Z s T)) ^ 2 ≤ Real.exp (-purity Z s T) := by
  rw [exp_neg_purity_eq Z s hs hT]
  have hle := Summable.le_tsum (summable_pi_sq Z s hT) 0
    (fun j _ => sq_nonneg _)
  rw [term0_eq Z s hs hT] at hle
  exact hle

/-- **Lemma 30(E3)**: `X_s(T) ≤ ψ_s(T) ≤ 2 X_s(T)` for `T ≥ 3`. -/
theorem E3_bounds (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    X Z s T ≤ purity Z s T ∧ purity Z s T ≤ 2 * X Z s T := by
  constructor
  · have h := exp_neg_purity_le_exp_neg_X Z s hs hT
    have hle := Real.exp_le_exp.mp h
    linarith
  · have h := two_X_le_purity_exp Z s hs hT
    rw [← exp_neg_two_mul_X_eq Z s (by omega : 2 ≤ T)] at h
    have hle := Real.exp_le_exp.mp h
    linarith

lemma exp_neg_purity_le_h (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    Real.exp (-purity Z s T) ≤
      (Real.exp (-X Z s T)) ^ 2 + (1 - Real.exp (-X Z s T)) ^ 2 := by
  have hP := exp_neg_purity_eq Z s hs hT
  have hsumm_sq := summable_pi_sq Z s hT
  have hsumm_shift_sq : Summable fun i =>
      (((Z.spec s).r (i + 1)) ^ T / ZS Z s T) ^ 2 :=
    hsumm_sq.comp_injective Nat.succ_injective
  have hPdec : Real.exp (-purity Z s T) =
      (Real.exp (-X Z s T)) ^ 2 +
        ∑' i, (((Z.spec s).r (i + 1)) ^ T / ZS Z s T) ^ 2 := by
    rw [hP, Summable.tsum_eq_zero_add hsumm_sq, term0_eq Z s hs hT]
  have hsum1 := summable_pi Z s hT
  have hsumm_shift1 : Summable fun i => ((Z.spec s).r (i + 1)) ^ T / ZS Z s T :=
    hsum1.comp_injective Nat.succ_injective
  have h1 : 1 - Real.exp (-X Z s T) =
      ∑' i, ((Z.spec s).r (i + 1)) ^ T / ZS Z s T := by
    have hsum := sum_pi_eq_one Z s hs hT
    rw [Summable.tsum_eq_zero_add hsum1] at hsum
    have h0 : ((Z.spec s).r 0) ^ T / ZS Z s T = Real.exp (-X Z s T) := by
      rw [(Z.spec s).r_zero, one_pow, one_div, exp_neg_X_eq_inv Z s (by omega : 2 ≤ T)]
    rw [h0] at hsum
    linarith
  have hsq : ∑' i, (((Z.spec s).r (i + 1)) ^ T / ZS Z s T) ^ 2 ≤
      (∑' i, ((Z.spec s).r (i + 1)) ^ T / ZS Z s T) ^ 2 :=
    tsum_sq_le_sq_tsum
      (fun i => div_nonneg (pow_nonneg ((Z.spec s).r_nonneg (i + 1)) T)
        (le_of_lt (ZS_pos Z s (by omega : 2 ≤ T)))) hsumm_shift1
  rw [hPdec, h1]
  linarith [hsq]

lemma X_nonneg (s : Spatial) {T : ℕ} (hT : 3 ≤ T) : 0 ≤ X Z s T := by
  unfold X
  exact Real.log_nonneg (ZS_ge_one Z s (by omega : 2 ≤ T))

lemma purity_nonneg (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} (hT : 3 ≤ T) :
    0 ≤ purity Z s T :=
  le_trans (X_nonneg Z s hT) (E3_bounds Z s hs hT).1

/-- **Lemma 35 (purity conversion)**: for `T ≥ 3`, `0 < x ≤ 1/8`, and
`ψ_s(T) ≤ 2x - 3x²`, one has `X_s(T) ≤ x`. -/
theorem purity_conversion (s : Spatial) (hs : ∀ j, 3 ≤ s j) {T : ℕ} {x : ℝ}
    (hT : 3 ≤ T) (hx0 : 0 < x) (hx8 : x ≤ 1 / 8)
    (hψ : purity Z s T ≤ 2 * x - 3 * x ^ 2) : X Z s T ≤ x := by
  by_contra hX
  have hxlt : x < X Z s T := lt_of_not_ge hX
  let P := Real.exp (-purity Z s T)
  let q := Real.exp (-X Z s T)
  have hP_le_q : P ≤ q := exp_neg_purity_le_exp_neg_X Z s hs hT
  have hP_le_h : P ≤ q ^ 2 + (1 - q) ^ 2 := exp_neg_purity_le_h Z s hs hT
  have hP_lower : 1 - (2 * x - 3 * x ^ 2) ≤ P := by
    have h1 : 1 - purity Z s T ≤ Real.exp (-purity Z s T) :=
      Real.one_sub_le_exp_neg (purity Z s T)
    linarith [hψ]
  have hq_ge : 1 - 2 * x + 3 * x ^ 2 ≤ q := by
    have h := le_trans hP_lower hP_le_q
    linarith
  have hq_ge_half : (1 : ℝ) / 2 ≤ q := by nlinarith [hx0, hx8, hq_ge]
  have hq_le_one : q ≤ 1 := by
    have hXnonneg : 0 ≤ X Z s T := X_nonneg Z s hT
    have h := Real.exp_le_exp.mpr (show -X Z s T ≤ 0 by linarith)
    simpa [q] using h
  have hq_lt_qU : q < 1 - x + x ^ 2 / 2 := by
    have hlt : q < Real.exp (-x) := by
      dsimp [q]
      exact Real.exp_lt_exp.mpr (by linarith)
    have hU := exp_neg_le_one_sub_add_sq (le_of_lt hx0)
    linarith
  have hqU_le_one : 1 - x + x ^ 2 / 2 ≤ 1 := by nlinarith [hx0, hx8]
  have hqU_half : (1 : ℝ) / 2 ≤ 1 - x + x ^ 2 / 2 := by nlinarith [hx0, hx8]
  have hmono_lt : q ^ 2 + (1 - q) ^ 2 <
      (1 - x + x ^ 2 / 2) ^ 2 + (1 - (1 - x + x ^ 2 / 2)) ^ 2 := by
    have hdiff : ((1 - x + x ^ 2 / 2) ^ 2 + (1 - (1 - x + x ^ 2 / 2)) ^ 2) -
        (q ^ 2 + (1 - q) ^ 2) =
        2 * ((1 - x + x ^ 2 / 2) - q) * ((1 - x + x ^ 2 / 2) + q - 1) := by ring
    have h1 : 0 < (1 - x + x ^ 2 / 2) - q := by linarith
    have h2 : 0 < (1 - x + x ^ 2 / 2) + q - 1 := by linarith
    have hpos : 0 < 2 * ((1 - x + x ^ 2 / 2) - q) * ((1 - x + x ^ 2 / 2) + q - 1) :=
      mul_pos (mul_pos (by norm_num) h1) h2
    linarith
  have hhU_le : (1 - x + x ^ 2 / 2) ^ 2 + (1 - (1 - x + x ^ 2 / 2)) ^ 2 ≤
      1 - 2 * x + 3 * x ^ 2 := by
    have hx3 : 0 ≤ x ^ 3 := by positivity
    have hfac : -2 + x / 2 ≤ 0 := by linarith
    have hprod : x ^ 3 * (-2 + x / 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx3 hfac
    nlinarith [hprod]
  have hP_lt : P < 1 - 2 * x + 3 * x ^ 2 :=
    lt_of_le_of_lt hP_le_h (lt_of_lt_of_le hmono_lt hhU_le)
  have hP_ge : 1 - 2 * x + 3 * x ^ 2 ≤ P := by linarith [hP_lower]
  linarith

/-! ## Lemma 35 corollaries and Lemma 107 half -/

lemma cube2_entries {T0 : ℕ} (hT0 : 3 ≤ T0) :
    ∀ j : Fin 3, 3 ≤ cube (2 * T0) j := by
  intro j
  unfold cube
  omega

/-- `(M°)` at `T0` implies `(B°)` at `T0` (Lemma 35 with `x = 1/8192`). -/
theorem MPrime_implies_BPrime {T0 : ℕ} (hT0 : 3 ≤ T0) (hM : MPrimAt Z T0) :
    BPrimAt Z T0 := by
  have hx0 : (0 : ℝ) < 1 / 8192 := by norm_num
  have hx8 : (1 : ℝ) / 8192 ≤ 1 / 8 := by norm_num
  have hpure : purity Z (cube (2 * T0)) T0 ≤
      2 * ((1 : ℝ) / 8192) - 3 * ((1 : ℝ) / 8192) ^ 2 :=
    le_trans hM purity_threshold
  exact purity_conversion Z (cube (2 * T0)) (cube2_entries hT0) hT0 hx0 hx8 hpure

/-- `(B°)` at `T0` implies `ψ_{(2T0)^3}(T0) ≤ 1/4096` (Lemma 30(E3)). -/
theorem BPrime_implies_purity_le {T0 : ℕ} (hT0 : 3 ≤ T0) (hB : BPrimAt Z T0) :
    purity Z (cube (2 * T0)) T0 ≤ 1 / 4096 := by
  have hE3 := (E3_bounds Z (cube (2 * T0)) (cube2_entries hT0) hT0).2
  have hX : X Z (cube (2 * T0)) T0 ≤ 1 / 8192 := hB
  linarith

/-- Lemma 107 half: `X(T0) ≤ x*` implies `(M°)` at `T0`. -/
theorem MPrim_of_Xc_le_xStar {T0 : ℕ} (hT0 : 3 ≤ T0) (hX : Xc Z T0 ≤ xStar) :
    MPrimAt Z T0 := by
  have hX' : X Z (cube (2 * T0)) T0 ≤ xStar := hX
  have hE3 := (E3_bounds Z (cube (2 * T0)) (cube2_entries hT0) hT0).2
  have hle : purity Z (cube (2 * T0)) T0 ≤ 2 * xStar := by linarith
  have hlt := two_mul_xStar_lt
  exact le_trans hle (le_of_lt hlt)

end PSTS

/-- `(M°)` holds along a family `Zsys p N` of PSTS with constant `t0 > 0`. -/
def MPrimeAlong (Zsys : ℕ → ℕ → PSTS) (t0 : ℝ) : Prop :=
  ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → ∃ T0 : ℕ,
    3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * t0 ∧ (Zsys p N).MPrimAt T0

end YM.W7A
