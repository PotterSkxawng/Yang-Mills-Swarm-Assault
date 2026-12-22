import Mathlib
import YM.W25A.Core
import YM.W20A.FVC
import YM.W20A.EConsequences

/-!
# W25A.TraceCriterion - exact two-time criterion and the sharp single-time envelope

For a four-torus finite transfer spectrum `X : YM.W20A.FourTorusSpectrum` and
time `t ≥ 2`:

* `E_iff_twoTime`: `D t ≤ 2/137` iff the exact two-time trace inequality
  `∑ w_i (2 log(1+θ_i(t)) - log(1+θ_i(2t))) ≤ 2/137` holds;
* the sharp sandwich `f(θ_i) ≤ b_i ≤ 2 log(1+θ_i)`;
* single-time sufficiency `θ_i(t) ≤ X_i`, `∑ w_i 2 log(1+X_i) ≤ 2/137 ⇒ E`;
* single-time necessity `E ⇒ ∑ w_i f(θ_i(t)) ≤ 2/137`;
* under `E`, `b_i ≤ δ_i`, `θ_i(t) ≤ t_i`, and every excited eigenvalue obeys
  the sharp gap bound `λ^t ≤ t_i` / `λ ≤ exp(-t⁻¹ log(1/t_i))`.

No `sorry`, no axioms.
-/

namespace YM.W20A.FourTorusSpectrum

open scoped BigOperators
open YM.W20A
open YM.W4B
open YM.W25A

noncomputable section

variable (X : FourTorusSpectrum)

lemma torusWeight_eq_dirWeight (i : Fin 4) : torusWeight i = dirWeight i := by
  fin_cases i <;> norm_num [torusWeight, dirWeight]

lemma theta4_two_mul_le_self (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    X.theta4 i (2 * t) ≤ X.theta4 i t := by
  unfold FourTorusSpectrum.theta4
  apply Summable.tsum_le_tsum (f := fun j => (X.eig i j) ^ (2 * t))
    (g := fun j => (X.eig i j) ^ t)
  · intro j
    exact pow_le_pow_of_le_one (X.eig_nonneg i j) (X.eig_le_one i j) (by omega)
  · exact X.summable_eig_pow i (by omega)
  · exact X.summable_eig_pow i ht

lemma theta4_antitone_time (i : Fin 4) {M N : ℕ} (hM : 2 ≤ M) (hMN : M ≤ N) :
    X.theta4 i N ≤ X.theta4 i M := by
  unfold FourTorusSpectrum.theta4
  apply Summable.tsum_le_tsum (f := fun j => (X.eig i j) ^ N)
    (g := fun j => (X.eig i j) ^ M)
  · intro j
    exact pow_le_pow_of_le_one (X.eig_nonneg i j) (X.eig_le_one i j) hMN
  · exact X.summable_eig_pow i (le_trans hM hMN)
  · exact X.summable_eig_pow i hM

lemma Z4_antitone_time (i : Fin 4) {M N : ℕ} (hM : 2 ≤ M) (hMN : M ≤ N) :
    X.Z4 i N ≤ X.Z4 i M := by
  unfold FourTorusSpectrum.Z4
  have h := X.theta4_antitone_time i hM hMN
  linarith

/-- Lower thermal bound `log(1+θ_i(t)) ≤ b_i(t)`. -/
lemma log_one_add_theta4_le_b4 (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    Real.log (1 + X.theta4 i t) ≤ X.b4 i t := by
  have hle : X.Z4 i (2 * t) ≤ X.Z4 i t := X.Z4_antitone_time i ht (by omega)
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hle
  unfold FourTorusSpectrum.b4 FourTorusSpectrum.Z4 at hlog ⊢
  linarith

/-- Sharp purity lower bound `f(θ_i(t)) ≤ b_i(t)`. -/
lemma fPurity_theta4_le_b4 (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) :
    fPurity (X.theta4 i t) ≤ X.b4 i t := by
  have hθ2 := X.theta4_two_mul_le_sq i ht
  have hZ : X.Z4 i (2 * t) ≤ 1 + (X.theta4 i t) ^ 2 := by
    unfold FourTorusSpectrum.Z4
    linarith
  have hpos : 0 < 1 + (X.theta4 i t) ^ 2 := by
    have := X.theta4_nonneg i t; positivity
  have hlog := Real.log_le_log (X.Z4_pos i (2 * t)) hZ
  have hlog' : Real.log (1 + X.theta4 i (2 * t)) ≤
      Real.log (1 + (X.theta4 i t) ^ 2) := by
    simpa [FourTorusSpectrum.Z4] using hlog
  unfold FourTorusSpectrum.b4 FourTorusSpectrum.Z4 fPurity
  have hlogZ : Real.log (X.Z4 i t) = Real.log (1 + X.theta4 i t) := rfl
  linarith

/-- Upper thermal bound `b_i(t) ≤ 2 log(1+θ_i(t))`. -/
lemma b4_le_two_log_theta4 (i : Fin 4) (t : ℕ) :
    X.b4 i t ≤ 2 * Real.log (1 + X.theta4 i t) := by
  unfold FourTorusSpectrum.b4 FourTorusSpectrum.Z4
  have hθ2 : 0 ≤ X.theta4 i (2 * t) := X.theta4_nonneg i (2 * t)
  have hlog : 0 ≤ Real.log (1 + X.theta4 i (2 * t)) :=
    Real.log_nonneg (by linarith)
  linarith

/-- Exact two-time trace criterion: `D(t) ≤ 2/137` iff the two-time trace
inequality holds. -/
theorem E_iff_twoTime (t : ℕ) :
    X.D4 t ≤ Dstar ↔
      ∑ i : Fin 4, torusWeight i *
        (2 * Real.log (1 + X.theta4 i t) -
          Real.log (1 + X.theta4 i (2 * t))) ≤ Dstar := by
  unfold FourTorusSpectrum.D4 FourTorusSpectrum.b4 FourTorusSpectrum.Z4
  rfl

/-- **Single-time sufficiency**: trace upper bounds `θ_i(t) ≤ X_i` with
`∑ w_i 2 log(1+X_i) ≤ D_*` imply `E`. -/
theorem singleTime_sufficient {t : ℕ} {Y : Fin 4 → ℝ}
    (hθ : ∀ i, X.theta4 i t ≤ Y i)
    (hsum : ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i)) ≤ Dstar) :
    X.D4 t ≤ Dstar := by
  calc X.D4 t = ∑ i : Fin 4, torusWeight i * X.b4 i t := rfl
    _ ≤ ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i)) := by
        apply Finset.sum_le_sum
        intro i _
        apply mul_le_mul_of_nonneg_left _ (torusWeight_nonneg i)
        have h1 : X.b4 i t ≤ 2 * Real.log (1 + X.theta4 i t) :=
          X.b4_le_two_log_theta4 i t
        have hpos : 0 < 1 + X.theta4 i t := by
          have := X.theta4_nonneg i t; linarith
        have hlog : Real.log (1 + X.theta4 i t) ≤ Real.log (1 + Y i) :=
          Real.log_le_log hpos (by linarith [hθ i])
        linarith
    _ ≤ Dstar := hsum

/-- **Single-time necessary envelope**: `E ⇒ ∑ w_i f(θ_i(t)) ≤ D_*`. -/
theorem necessary_fPurity {t : ℕ} (ht : 2 ≤ t) (hE : X.D4 t ≤ Dstar) :
    ∑ i : Fin 4, torusWeight i * fPurity (X.theta4 i t) ≤ Dstar := by
  calc ∑ i : Fin 4, torusWeight i * fPurity (X.theta4 i t)
      ≤ ∑ i : Fin 4, torusWeight i * X.b4 i t := by
        apply Finset.sum_le_sum
        intro i _
        exact mul_le_mul_of_nonneg_left (X.fPurity_theta4_le_b4 i ht)
          (torusWeight_nonneg i)
    _ = X.D4 t := rfl
    _ ≤ Dstar := hE

/-- Uniform single-time sufficient threshold `X ≤ eta_*`. -/
theorem uniform_singleTime_sufficient {t : ℕ} {Y : ℝ} (_hY0 : 0 ≤ Y)
    (hθ : ∀ i, X.theta4 i t ≤ Y) (hY : Y ≤ etaStar) :
    X.D4 t ≤ Dstar := by
  apply X.singleTime_sufficient hθ
  have hsumw : ∑ i : Fin 4, torusWeight i = (15 : ℝ) := sum_torusWeight
  have hlog : Real.log (1 + Y) ≤ Real.log (1 + etaStar) :=
    Real.log_le_log (by linarith) (by linarith [etaStar_pos])
  have h30 : 30 * Real.log (1 + Y) ≤ 30 * Real.log (1 + etaStar) := by linarith
  rw [thirty_log_etaStar] at h30
  calc ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y))
      = (∑ i : Fin 4, torusWeight i) * (2 * Real.log (1 + Y)) := by
        rw [Finset.sum_mul]
    _ = 30 * Real.log (1 + Y) := by rw [hsumw]; ring
    _ ≤ Dstar := h30

/-- Under `E`, each bracket is at most `δ_i = D_*/w_i`. -/
theorem E_bracket_le_delta (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) (hE : X.D4 t ≤ Dstar) :
    X.b4 i t ≤ delta i := by
  have hnonneg : ∀ j ∈ (Finset.univ : Finset (Fin 4)),
      0 ≤ torusWeight j * X.b4 j t := by
    intro j _
    exact mul_nonneg (torusWeight_nonneg j) (X.b4_nonneg j ht)
  have hsingle : torusWeight i * X.b4 i t ≤ X.D4 t := by
    unfold FourTorusSpectrum.D4
    exact Finset.single_le_sum hnonneg (Finset.mem_univ i)
  have hwpos : 0 < torusWeight i := by
    unfold torusWeight; fin_cases i <;> norm_num
  have hle : X.b4 i t ≤ Dstar / torusWeight i := by
    rw [le_div_iff₀ hwpos]
    simpa [mul_comm] using le_trans hsingle hE
  rw [torusWeight_eq_dirWeight i] at hle
  exact hle

/-- Under `E`, every total excited trace satisfies the sharp per-torus bound
`θ_i(t) ≤ t_i`. -/
theorem E_theta_le_tSharp (i : Fin 4) {t : ℕ} (ht : 2 ≤ t) (hE : X.D4 t ≤ Dstar) :
    X.theta4 i t ≤ tSharp i := by
  have hbi := X.E_bracket_le_delta i ht hE
  have hlog := X.log_one_add_theta4_le_b4 i ht
  have hδlt : delta i < Real.log 2 := delta_lt_log_two i
  have hexp_lt : Real.exp (delta i) < 2 := by
    have := Real.exp_lt_exp.mpr hδlt
    rwa [Real.exp_log (by norm_num : (0 : ℝ) < 2)] at this
  have hθlt : X.theta4 i t < 1 := by
    have hle_exp : 1 + X.theta4 i t ≤ Real.exp (delta i) := by
      have hlogδ : Real.log (1 + X.theta4 i t) ≤ delta i := le_trans hlog hbi
      have h := Real.exp_le_exp.mpr hlogδ
      rwa [Real.exp_log (by linarith [X.theta4_nonneg i t])] at h
    linarith
  have hθnonneg : 0 ≤ X.theta4 i t := X.theta4_nonneg i t
  have hf : fPurity (X.theta4 i t) ≤ delta i :=
    le_trans (X.fPurity_theta4_le_b4 i ht) hbi
  exact (fPurity_le_iff_tSharp hθnonneg (le_of_lt hθlt)).mp hf

/-- Under `E`, every excited eigenvalue `λ` satisfies `λ^t ≤ t_i`. -/
theorem E_eig_pow_le_tSharp (i : Fin 4) (j : ℕ) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    (X.eig i j) ^ t ≤ tSharp i := by
  have h1 : (X.eig i j) ^ t ≤ X.theta4 i t := by
    unfold FourTorusSpectrum.theta4
    exact Summable.le_tsum (X.summable_eig_pow i ht) j
      (fun k _ => pow_nonneg (X.eig_nonneg i k) t)
  exact le_trans h1 (X.E_theta_le_tSharp i ht hE)

/-- Under `E`, every excited eigenvalue satisfies the sharp gap bound
`λ ≤ exp(-(log(1/t_i))/t)`. -/
theorem E_eig_le_exp_gap (i : Fin 4) (j : ℕ) {t : ℕ} (ht : 2 ≤ t)
    (hE : X.D4 t ≤ Dstar) :
    X.eig i j ≤ Real.exp (-(Real.log (1 / tSharp i)) / (t : ℝ)) := by
  have hpow := X.E_eig_pow_le_tSharp i j ht hE
  have h := le_exp_log_div_of_pow_le (X.eig_nonneg i j) (tSharp_pos i)
    (by omega : 0 < t) hpow
  convert h using 2
  rw [show (1 : ℝ) / tSharp i = (tSharp i)⁻¹ from one_div _, Real.log_inv]
  ring

end

end YM.W20A.FourTorusSpectrum
