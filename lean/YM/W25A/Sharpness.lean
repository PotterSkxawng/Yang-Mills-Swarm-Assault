import Mathlib
import YM.W25A.Core
import YM.W25A.TraceCriterion

/-!
# W25A.Sharpness - exactness of the single-time sufficient boundary

FVC Theorem 2.1(b): on `[0,1]^4`, no condition of the form `θ_i ≤ X_i`
with `∑ w_i 2 log(1+X_i) ≤ D_*` can be weakened uniformly: for every
`X ∈ [0,1]^4` violating that inequality and every `t ≥ 2`, there is a
positive finite transfer spectrum with `θ_i(t) = X_i` and `D(t) > 2/137`.

The construction uses `N` equal excited eigenvalues
`(X_i/N)^{1/t}` per torus, so `θ_i(t) = X_i` and
`θ_i(2t) = X_i^2/N → 0`.

No `sorry`, no axioms.
-/

set_option linter.unnecessarySimpa false

namespace YM.W25A

open scoped BigOperators
open YM.W20A
open YM.W4B

noncomputable section

/-- Excited eigenvalue sequence with `N` equal values `(Y/N)^{1/t}`. -/
def sharpEig (Y : Fin 4 → ℝ) (t N : ℕ) (i : Fin 4) (j : ℕ) : ℝ :=
  if j < N then Real.rpow (Y i / (N : ℝ)) ((t : ℝ)⁻¹) else 0

lemma sharpEig_nonneg {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) {t N : ℕ}
    (i : Fin 4) (j : ℕ) : 0 ≤ sharpEig Y t N i j := by
  unfold sharpEig
  split_ifs
  · exact Real.rpow_nonneg (div_nonneg (hY0 i) (by positivity)) _
  · norm_num

lemma sharpEig_le_one {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) (hY1 : ∀ i, Y i ≤ 1)
    {t N : ℕ} (hN : 1 ≤ N) (i : Fin 4) (j : ℕ) : sharpEig Y t N i j ≤ 1 := by
  unfold sharpEig
  split_ifs
  · have hbase0 : 0 ≤ Y i / (N : ℝ) := div_nonneg (hY0 i) (by positivity)
    have hbase1 : Y i / (N : ℝ) ≤ 1 := by
      rw [div_le_one (by positivity : (0 : ℝ) < (N : ℝ))]
      have hN1 : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
      nlinarith [hY0 i, hY1 i]
    have hexp : 0 ≤ (t : ℝ)⁻¹ := by positivity
    exact Real.rpow_le_one hbase0 hbase1 hexp
  · norm_num

lemma sharpEig_sq_summable {Y : Fin 4 → ℝ} {t N : ℕ} (i : Fin 4) :
    Summable fun j => (sharpEig Y t N i j) ^ 2 := by
  apply summable_of_ne_finset_zero (s := Finset.range N)
  intro j hj
  have hjn : ¬ j < N := by simpa using hj
  simp [sharpEig, hjn]

lemma sharpEig_pow_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) {t N : ℕ}
    (ht : 2 ≤ t) (hN : 1 ≤ N) (i : Fin 4) {j : ℕ} (hj : j < N) :
    (sharpEig Y t N i j) ^ t = Y i / (N : ℝ) := by
  simp only [sharpEig, hj, ↓reduceIte]
  have hbase0 : 0 ≤ Y i / (N : ℝ) := div_nonneg (hY0 i) (by positivity)
  have hpow := Real.rpow_inv_natCast_pow (x := Y i / (N : ℝ)) (n := t) hbase0 (by omega)
  simpa [Real.rpow_eq_pow] using hpow

lemma sharpEig_pow_two_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) {t N : ℕ}
    (ht : 2 ≤ t) (hN : 1 ≤ N) (i : Fin 4) {j : ℕ} (hj : j < N) :
    (sharpEig Y t N i j) ^ (2 * t) = (Y i / (N : ℝ)) ^ 2 := by
  have h1 := sharpEig_pow_t hY0 ht hN i hj
  calc (sharpEig Y t N i j) ^ (2 * t)
      = ((sharpEig Y t N i j) ^ t) ^ 2 := by
        rw [mul_comm 2 t, pow_mul]
    _ = (Y i / (N : ℝ)) ^ 2 := by rw [h1]

lemma theta4_sharpEig_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) {t N : ℕ}
    (ht : 2 ≤ t) (hN : 1 ≤ N) (i : Fin 4) :
    (∑' j, (sharpEig Y t N i j) ^ t) = Y i := by
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
  rw [tsum_eq_sum (s := Finset.range N) (f := fun j => (sharpEig Y t N i j) ^ t)]
  · have hconst : ∀ j ∈ Finset.range N,
        (sharpEig Y t N i j) ^ t = Y i / (N : ℝ) := by
      intro j hj
      exact sharpEig_pow_t hY0 ht hN i (Finset.mem_range.mp hj)
    rw [Finset.sum_congr rfl hconst, Finset.sum_const, Finset.card_range]
    rw [nsmul_eq_mul]
    field_simp [ne_of_gt hNpos]
  · intro j hj
    have hjn : ¬ j < N := by simpa using hj
    have hzero : sharpEig Y t N i j = 0 := by simp [sharpEig, hjn]
    rw [hzero, zero_pow (by omega : t ≠ 0)]

lemma theta4_sharpEig_two_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i) {t N : ℕ}
    (ht : 2 ≤ t) (hN : 1 ≤ N) (i : Fin 4) :
    (∑' j, (sharpEig Y t N i j) ^ (2 * t)) = (Y i) ^ 2 / (N : ℝ) := by
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by omega : 0 < N)
  rw [tsum_eq_sum (s := Finset.range N)
    (f := fun j => (sharpEig Y t N i j) ^ (2 * t))]
  · have hconst : ∀ j ∈ Finset.range N,
        (sharpEig Y t N i j) ^ (2 * t) = (Y i / (N : ℝ)) ^ 2 := by
      intro j hj
      exact sharpEig_pow_two_t hY0 ht hN i (Finset.mem_range.mp hj)
    rw [Finset.sum_congr rfl hconst, Finset.sum_const, Finset.card_range]
    rw [nsmul_eq_mul]
    field_simp [ne_of_gt hNpos]
  · intro j hj
    have hjn : ¬ j < N := by simpa using hj
    have hzero : sharpEig Y t N i j = 0 := by simp [sharpEig, hjn]
    rw [hzero, zero_pow (by omega : 2 * t ≠ 0)]

/-- The constructed spectrum `sharpSpectrum Y t N`. -/
def sharpSpectrum (Y : Fin 4 → ℝ) (hY0 : ∀ i, 0 ≤ Y i) (hY1 : ∀ i, Y i ≤ 1)
    (t N : ℕ) (hN : 1 ≤ N) : FourTorusSpectrum where
  eig := sharpEig Y t N
  eig_nonneg := fun i j => sharpEig_nonneg hY0 i j
  eig_le_one := fun i j => sharpEig_le_one hY0 hY1 hN i j
  eig_sq := fun i => sharpEig_sq_summable i

lemma sharpSpectrum_theta_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i)
    (hY1 : ∀ i, Y i ≤ 1) {t N : ℕ} (ht : 2 ≤ t) (hN : 1 ≤ N)
    (i : Fin 4) :
    (sharpSpectrum Y hY0 hY1 t N hN).theta4 i t = Y i :=
  theta4_sharpEig_t hY0 ht hN i

lemma sharpSpectrum_theta_two_t {Y : Fin 4 → ℝ} (hY0 : ∀ i, 0 ≤ Y i)
    (hY1 : ∀ i, Y i ≤ 1) {t N : ℕ} (ht : 2 ≤ t) (hN : 1 ≤ N)
    (i : Fin 4) :
    (sharpSpectrum Y hY0 hY1 t N hN).theta4 i (2 * t) = (Y i) ^ 2 / (N : ℝ) :=
  theta4_sharpEig_two_t hY0 ht hN i

/-- **Exactness of the single-time sufficient boundary** (FVC Theorem
2.1(b)): every `Y ∈ [0,1]^4` violating `∑ w_i 2 log(1+Y_i) ≤ D_*` is
realized as the time-`t` excited traces of a positive finite transfer
spectrum with `D(t) > D_*`. -/
theorem singleTime_boundary_sharp (t : ℕ) (ht : 2 ≤ t) (Y : Fin 4 → ℝ)
    (hY0 : ∀ i, 0 ≤ Y i) (hY1 : ∀ i, Y i ≤ 1)
    (hviol : Dstar <
      ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i))) :
    ∃ Z : FourTorusSpectrum,
      (∀ i, Z.theta4 i t = Y i) ∧ Z.D4 t > Dstar := by
  let S : ℝ := ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i))
  have hexcess : 0 < S - Dstar := sub_pos.mpr hviol
  obtain ⟨Nnat, hNgt⟩ := exists_nat_gt ((15 : ℝ) / (S - Dstar))
  have hNpos : 0 < Nnat := by
    by_contra h0
    have hN0 : Nnat = 0 := by omega
    subst hN0
    simp at hNgt
    have : (0 : ℝ) < (15 : ℝ) / (S - Dstar) := div_pos (by norm_num) hexcess
    linarith
  have hN1 : 1 ≤ Nnat := by omega
  have hNposR : (0 : ℝ) < (Nnat : ℝ) := by exact_mod_cast hNpos
  have hNsix : (15 : ℝ) / (S - Dstar) < (Nnat : ℝ) := hNgt
  have hgap : (15 : ℝ) / (Nnat : ℝ) < S - Dstar := by
    rw [div_lt_iff₀ hNposR]
    have hmul : (15 : ℝ) < (Nnat : ℝ) * (S - Dstar) :=
      (div_lt_iff₀ hexcess).mp hNsix
    nlinarith [hmul]
  let Z : FourTorusSpectrum := sharpSpectrum Y hY0 hY1 t Nnat hN1
  refine ⟨Z, ?_, ?_⟩
  · intro i
    exact sharpSpectrum_theta_t hY0 hY1 ht hN1 i
  · have hθ : ∀ i, Z.theta4 i t = Y i := fun i =>
      sharpSpectrum_theta_t hY0 hY1 ht hN1 i
    have hθ2 : ∀ i, Z.theta4 i (2 * t) = (Y i) ^ 2 / (Nnat : ℝ) := fun i =>
      sharpSpectrum_theta_two_t hY0 hY1 ht hN1 i
    have hterm : ∀ i : Fin 4,
        2 * Real.log (1 + Y i) - 1 / (Nnat : ℝ) ≤ Z.b4 i t := by
      intro i
      have hbi : Z.b4 i t = 2 * Real.log (1 + Y i) -
          Real.log (1 + (Y i) ^ 2 / (Nnat : ℝ)) := by
        unfold FourTorusSpectrum.b4 FourTorusSpectrum.Z4
        rw [hθ i, hθ2 i]
      rw [hbi]
      have hlog : Real.log (1 + (Y i) ^ 2 / (Nnat : ℝ)) ≤
          (Y i) ^ 2 / (Nnat : ℝ) := by
        have hpos : 0 < 1 + (Y i) ^ 2 / (Nnat : ℝ) := by
          have := hY0 i; positivity
        have := Real.log_le_sub_one_of_pos hpos
        linarith
      have hsq : (Y i) ^ 2 ≤ 1 := by
        have := hY0 i; have := hY1 i; nlinarith
      have hdiv : (Y i) ^ 2 / (Nnat : ℝ) ≤ 1 / (Nnat : ℝ) :=
        div_le_div_of_nonneg_right hsq (le_of_lt hNposR)
      linarith
    have hD : Z.D4 t ≥ S - 15 / (Nnat : ℝ) := by
      calc Z.D4 t = ∑ i : Fin 4, torusWeight i * Z.b4 i t := rfl
        _ ≥ ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i) - 1 / (Nnat : ℝ)) := by
            apply Finset.sum_le_sum
            intro i _
            exact mul_le_mul_of_nonneg_left (hterm i) (torusWeight_nonneg i)
        _ = (∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i))) -
            (∑ i : Fin 4, torusWeight i) * (1 / (Nnat : ℝ)) := by
            calc ∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i) - 1 / (Nnat : ℝ))
                = ∑ i : Fin 4, (torusWeight i * (2 * Real.log (1 + Y i)) -
                    torusWeight i * (1 / (Nnat : ℝ))) := by
                  apply Finset.sum_congr rfl
                  intro i _
                  ring
              _ = (∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i))) -
                    ∑ i : Fin 4, torusWeight i * (1 / (Nnat : ℝ)) := by
                  simpa using (Finset.sum_sub_distrib (s := Finset.univ)
                    (f := fun i : Fin 4 => torusWeight i * (2 * Real.log (1 + Y i)))
                    (g := fun i : Fin 4 => torusWeight i * (1 / (Nnat : ℝ))))
              _ = (∑ i : Fin 4, torusWeight i * (2 * Real.log (1 + Y i))) -
                    (∑ i : Fin 4, torusWeight i) * (1 / (Nnat : ℝ)) := by
                  rw [Finset.sum_mul]
        _ = S - 15 / (Nnat : ℝ) := by
            dsimp [S]
            rw [sum_torusWeight]
            ring
    linarith

end

end YM.W25A
