import Mathlib
import YM.W7A.PSTS

/-!
# report: Finite-dimensional spectral support for the transfer-spectrum interface

This module collects finite-dimensional lemmas supporting the passage from a
symmetric (Hermitian), positive transfer matrix to the eigenvalue-sequence
`TransferSpectrum` of `YM.W7A.PSTS`.

Main results (all standard axioms, no `sorry`):

* `dotProduct_mulVec_spectral_eq_sum` : diagonalization of the quadratic form
  `x ⬝ᵥ A x` via `Matrix.IsHermitian.eigenvalues`.
* `dotProduct_mulVec_le_of_eigenvalues_le` : Rayleigh upper bound by the top
  eigenvalue.
* `Matrix.IsHermitian.trace_pow_eq_sum_eigenvalues` : for a real symmetric
  matrix, `trace (A^M) = ∑ λᵢ^M`.
* `TransferSpectrum.ofFinite` : a finite antitone eigenvalue family
  `e : Fin N → ℝ` with top `λ₀ > 0` gives a `YM.W7A.TransferSpectrum`.
* `trace_pow_eq_ofHermitian` : for a finite Hermitian matrix with nonnegative
  eigenvalues and top eigenvalue `λ₀ > 0`,
  `trace (A^M) = λ₀^M * ∑ᵢ rᵢ^M`, matching `PSTS.trace_eq`.
-/

namespace YM.W13C

open scoped BigOperators
open Matrix

noncomputable section

/-! ## Unitary conjugation helpers -/

lemma transpose_mul_self_of_unitary {n : Type*} [Fintype n] [DecidableEq n]
    (U : Matrix.unitaryGroup n ℝ) :
    ((U : Matrix n n ℝ)ᵀ) * (U : Matrix n n ℝ) = 1 := by
  have h := Unitary.coe_star_mul_self U
  simpa [Matrix.star_eq_conjTranspose] using h

lemma mul_transpose_self_of_unitary {n : Type*} [Fintype n] [DecidableEq n]
    (U : Matrix.unitaryGroup n ℝ) :
    (U : Matrix n n ℝ) * ((U : Matrix n n ℝ)ᵀ) = 1 := by
  have h := Unitary.coe_mul_star_self U
  simpa [Matrix.star_eq_conjTranspose] using h

lemma dotProduct_mulVec_mulVec_of_transpose_mul_eq_one {n : Type*} [Fintype n] [DecidableEq n]
    {U : Matrix n n ℝ} (hU : Uᵀ * U = 1) (y z : n → ℝ) :
    (U *ᵥ y) ⬝ᵥ (U *ᵥ z) = y ⬝ᵥ z := by
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_mulVec, hU]
  simp

/-! ## Quadratic form diagonalization and Rayleigh bound -/

/-- Spectral expansion of the quadratic form `x ⬝ᵥ A *ᵥ x` using the eigenvector
unitary of a Hermitian matrix. -/
theorem dotProduct_mulVec_spectral_eq_sum {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ) (hA : A.IsHermitian) (x : n → ℝ) :
    x ⬝ᵥ (A *ᵥ x) =
      ∑ i, hA.eigenvalues i * (((hA.eigenvectorUnitary : Matrix n n ℝ)ᵀ *ᵥ x) i) ^ 2 := by
  classical
  let U : Matrix n n ℝ := (hA.eigenvectorUnitary : Matrix n n ℝ)
  let y : n → ℝ := Uᵀ *ᵥ x
  have hU : Uᵀ * U = 1 := transpose_mul_self_of_unitary hA.eigenvectorUnitary
  have hU' : U * Uᵀ = 1 := mul_transpose_self_of_unitary hA.eigenvectorUnitary
  have hAeq : A = U * Matrix.diagonal hA.eigenvalues * Uᵀ := by
    conv_lhs => rw [hA.spectral_theorem]
    simp [U, Unitary.conjStarAlgAut_apply, Matrix.star_eq_conjTranspose, Matrix.mul_assoc]
  have hx : x = U *ᵥ y := by
    dsimp [y]
    rw [Matrix.mulVec_mulVec, hU']
    simp
  have hAx : A *ᵥ x = U *ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y) := by
    conv_lhs => rw [hAeq]
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
  have hdiag : y ⬝ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y) =
      ∑ i, hA.eigenvalues i * (y i) ^ 2 := by
    change ∑ i, y i * (Matrix.diagonal hA.eigenvalues *ᵥ y) i =
      ∑ i, hA.eigenvalues i * (y i) ^ 2
    apply Finset.sum_congr rfl
    intro i _
    rw [Matrix.mulVec_diagonal]
    ring
  have hpair : x ⬝ᵥ (A *ᵥ x) =
      (U *ᵥ y) ⬝ᵥ (U *ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y)) := by
    calc x ⬝ᵥ (A *ᵥ x)
        = (U *ᵥ y) ⬝ᵥ (A *ᵥ x) := by rw [hx]
      _ = (U *ᵥ y) ⬝ᵥ (U *ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y)) := by rw [hAx]
  calc x ⬝ᵥ (A *ᵥ x)
      = (U *ᵥ y) ⬝ᵥ (U *ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y)) := hpair
    _ = y ⬝ᵥ (Matrix.diagonal hA.eigenvalues *ᵥ y) :=
          dotProduct_mulVec_mulVec_of_transpose_mul_eq_one hU y _
    _ = ∑ i, hA.eigenvalues i * (y i) ^ 2 := hdiag

/-- **Rayleigh upper bound**: if every eigenvalue of a real symmetric matrix is at
most `lam`, then `x ᵀ A x ≤ lam * (x ᵀ x)`. -/
theorem dotProduct_mulVec_le_of_eigenvalues_le {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ) (hA : A.IsHermitian) {lam : ℝ}
    (hmax : ∀ i, hA.eigenvalues i ≤ lam) (x : n → ℝ) :
    x ⬝ᵥ (A *ᵥ x) ≤ lam * (x ⬝ᵥ x) := by
  classical
  let U : Matrix n n ℝ := (hA.eigenvectorUnitary : Matrix n n ℝ)
  let y : n → ℝ := Uᵀ *ᵥ x
  have hU : Uᵀ * U = 1 := transpose_mul_self_of_unitary hA.eigenvectorUnitary
  have hspec := dotProduct_mulVec_spectral_eq_sum A hA x
  have hxx : x ⬝ᵥ x = y ⬝ᵥ y := by
    have hx : x = U *ᵥ y := by
      dsimp [y]
      rw [Matrix.mulVec_mulVec, mul_transpose_self_of_unitary hA.eigenvectorUnitary]
      simp
    conv_lhs => rw [hx]
    exact dotProduct_mulVec_mulVec_of_transpose_mul_eq_one hU y y
  rw [hspec, hxx]
  calc ∑ i, hA.eigenvalues i * (y i) ^ 2
      ≤ ∑ i, lam * (y i) ^ 2 := by
        apply Finset.sum_le_sum
        intro i _
        exact mul_le_mul_of_nonneg_right (hmax i) (sq_nonneg (y i))
    _ = lam * ∑ i, (y i) ^ 2 := by rw [Finset.mul_sum]
    _ = lam * (y ⬝ᵥ y) := by
        congr 1
        change ∑ i, (y i) ^ 2 = ∑ i, y i * y i
        apply Finset.sum_congr rfl
        intro i _
        ring

/-! ## Trace of powers = sum of eigenvalue powers -/

/-- For a real symmetric matrix, `trace (A^M) = ∑ᵢ (eigenvalue i)^M`. -/
theorem Matrix.IsHermitian.trace_pow_eq_sum_eigenvalues {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ) (hA : A.IsHermitian) (M : ℕ) :
    (A ^ M).trace = ∑ i, (hA.eigenvalues i) ^ M := by
  classical
  let U : Matrix n n ℝ := (hA.eigenvectorUnitary : Matrix n n ℝ)
  let D : Matrix n n ℝ := Matrix.diagonal hA.eigenvalues
  have hU : Uᵀ * U = 1 := transpose_mul_self_of_unitary hA.eigenvectorUnitary
  have hU' : U * Uᵀ = 1 := mul_transpose_self_of_unitary hA.eigenvectorUnitary
  have hAeq : A = U * D * Uᵀ := by
    conv_lhs => rw [hA.spectral_theorem]
    simp [U, D, Unitary.conjStarAlgAut_apply, Matrix.star_eq_conjTranspose, Matrix.mul_assoc]
  have hconjpow : ∀ k : ℕ, (U * D * Uᵀ) ^ k = U * (D ^ k) * Uᵀ := by
    intro k
    induction k with
    | zero =>
        simp only [pow_zero, Matrix.mul_one]
        exact hU'.symm
    | succ k ih =>
        rw [pow_succ, ih]
        calc (U * D^k * Uᵀ) * (U * D * Uᵀ)
            = U * D^k * (Uᵀ * U) * D * Uᵀ := by simp only [Matrix.mul_assoc]
          _ = U * (D^k * D) * Uᵀ := by
              rw [hU]
              simp [Matrix.mul_assoc]
          _ = U * D^(k+1) * Uᵀ := by rw [pow_succ]
  have hDpow : D ^ M = Matrix.diagonal (fun i => (hA.eigenvalues i) ^ M) := by
    dsimp [D]
    rw [Matrix.diagonal_pow]
    rfl
  calc (A ^ M).trace
      = ((U * D * Uᵀ) ^ M).trace := by rw [hAeq]
    _ = (U * (D ^ M) * Uᵀ).trace := by rw [hconjpow]
    _ = (Uᵀ * U * (D ^ M)).trace := by rw [Matrix.trace_mul_cycle]
    _ = (1 * (D ^ M)).trace := by rw [hU]
    _ = (D ^ M).trace := by rw [Matrix.one_mul]
    _ = ∑ i, (hA.eigenvalues i) ^ M := by
        rw [hDpow, Matrix.trace_diagonal]

/-! ## Finite transfer spectra as `YM.W7A.TransferSpectrum` -/

/-- A finite antitone eigenvalue family with top `lam0 > 0` gives a
`TransferSpectrum` (eigenvalues beyond `N` are set to `0`). -/
def TransferSpectrum.ofFinite {N : ℕ} (hN : 0 < N)
    (lam0 : ℝ) (hlam0 : 0 < lam0) (e : Fin N → ℝ)
    (he0 : e ⟨0, hN⟩ = lam0)
    (henonneg : ∀ i, 0 ≤ e i)
    (hele : ∀ i, e i ≤ lam0)
    (heanti : Antitone e) : YM.W7A.TransferSpectrum where
  lam0 := lam0
  lam0_pos := hlam0
  r := fun i => if h : i < N then e ⟨i, h⟩ / lam0 else 0
  r_zero := by
    simp [hN, he0, ne_of_gt hlam0]
  r_nonneg := by
    intro i
    split_ifs with h
    · exact div_nonneg (henonneg _) (le_of_lt hlam0)
    · exact le_rfl
  r_le_one := by
    intro i
    split_ifs with h
    · rw [div_le_one hlam0]
      exact hele _
    · norm_num
  r_antitone := by
    intro i j hij
    by_cases hi : i < N
    · by_cases hj : j < N
      · simp only [dif_pos hi, dif_pos hj]
        rw [div_le_div_iff_of_pos_right hlam0]
        exact heanti (show (⟨i, hi⟩ : Fin N) ≤ ⟨j, hj⟩ from hij)
      · simp only [dif_pos hi, dif_neg hj]
        exact div_nonneg (henonneg _) (le_of_lt hlam0)
    · have hj : ¬ j < N := fun h => hi (lt_of_le_of_lt hij h)
      simp [dif_neg hi, dif_neg hj]
  summable_sq := by
    apply summable_of_ne_finset_zero (s := Finset.range N)
    intro i hi
    rw [Finset.mem_range, not_lt] at hi
    simp [show ¬ i < N from not_lt.mpr hi]

/-- The infinite `tsum` of a finite transfer spectrum reduces to the finite sum
over `Fin N` for every positive power. -/
lemma TransferSpectrum.tsum_r_pow_ofFinite {N : ℕ} (hN : 0 < N)
    (lam0 : ℝ) (hlam0 : 0 < lam0) (e : Fin N → ℝ)
    (he0 : e ⟨0, hN⟩ = lam0) (henonneg : ∀ i, 0 ≤ e i)
    (hele : ∀ i, e i ≤ lam0) (heanti : Antitone e) {M : ℕ} (hM : 1 ≤ M) :
    (∑' i, (TransferSpectrum.ofFinite hN lam0 hlam0 e he0 henonneg hele heanti).r i ^ M)
      = ∑ i : Fin N, (e i / lam0) ^ M := by
  let T := TransferSpectrum.ofFinite hN lam0 hlam0 e he0 henonneg hele heanti
  have hzero : ∀ i ∉ Finset.range N, T.r i ^ M = 0 := by
    intro i hi
    rw [Finset.mem_range, not_lt] at hi
    have hnot : ¬ i < N := not_lt.mpr hi
    have hMne : M ≠ 0 := by omega
    simp [T, TransferSpectrum.ofFinite, hnot, hMne]
  rw [tsum_eq_sum hzero]
  trans ∑ i ∈ Finset.range N,
      (if h : i < N then (e ⟨i, h⟩ / lam0) ^ M else 0)
  · apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    simp [T, TransferSpectrum.ofFinite, hi]
  · rw [← Fin.sum_univ_eq_sum_range
      (fun i : ℕ => if h : i < N then (e ⟨i, h⟩ / lam0) ^ M else 0) N]
    apply Finset.sum_congr rfl
    intro i _
    simp [i.2]

/-- Sorted eigenvalue function on `Fin N` for a Hermitian matrix on `Fin N`. -/
def sortedEig {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsHermitian) (i : Fin N) : ℝ :=
  hA.eigenvalues₀ (finCongr (Fintype.card_fin N).symm i)

lemma sortedEig_antitone {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsHermitian) :
    Antitone (sortedEig A hA) := by
  intro i j hij
  exact hA.eigenvalues₀_antitone (by simpa using hij)

/-- Sums of any function of the sorted eigenvalues equal sums over `hA.eigenvalues`. -/
lemma sum_sortedEig_eq_sum_eigenvalues {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ)
    (hA : A.IsHermitian) (f : ℝ → ℝ) :
    ∑ i : Fin N, f (sortedEig A hA i) = ∑ i : Fin N, f (hA.eigenvalues i) := by
  have hsorted : ∑ i : Fin N, f (sortedEig A hA i) =
      ∑ k : Fin (Fintype.card (Fin N)), f (hA.eigenvalues₀ k) := by
    dsimp [sortedEig]
    exact Equiv.sum_comp (finCongr (Fintype.card_fin N).symm)
      (fun k => f (hA.eigenvalues₀ k))
  have heig : ∑ i : Fin N, f (hA.eigenvalues i) =
      ∑ k : Fin (Fintype.card (Fin N)), f (hA.eigenvalues₀ k) := by
    unfold Matrix.IsHermitian.eigenvalues
    exact Equiv.sum_comp
      (Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card (Fin N)))).symm
      (fun k => f (hA.eigenvalues₀ k))
  exact hsorted.trans heig.symm

/-- Transfer spectrum built from the sorted eigenvalues of a finite real
symmetric matrix with nonnegative eigenvalues and positive top eigenvalue. -/
def TransferSpectrum.ofHermitian {N : ℕ} (hN : 0 < N)
    (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsHermitian)
    (hlam0 : 0 < sortedEig A hA ⟨0, hN⟩)
    (hpos : ∀ i : Fin N, 0 ≤ sortedEig A hA i) :
    YM.W7A.TransferSpectrum :=
  TransferSpectrum.ofFinite hN (sortedEig A hA ⟨0, hN⟩) hlam0 (sortedEig A hA)
    rfl hpos
    (fun i => hA.eigenvalues₀_antitone (by
      change (0 : ℕ) ≤ i.1
      exact Nat.zero_le _))
    (sortedEig_antitone A hA)

/-- **Finite trace identity**: for a finite real symmetric matrix with
nonnegative eigenvalues, `trace (A^M) = λ₀^M ∑ᵢ rᵢ^M` for `M ≥ 1`, where
`rᵢ = λᵢ/λ₀` are the sorted normalized eigenvalues. -/
theorem trace_pow_eq_ofHermitian {N : ℕ} (hN : 0 < N)
    (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsHermitian)
    (hlam0 : 0 < sortedEig A hA ⟨0, hN⟩)
    (hpos : ∀ i : Fin N, 0 ≤ sortedEig A hA i) {M : ℕ} (hM : 1 ≤ M) :
    (A ^ M).trace =
      (sortedEig A hA ⟨0, hN⟩) ^ M *
        ∑' i, (TransferSpectrum.ofHermitian hN A hA hlam0 hpos).r i ^ M := by
  let lam0 := sortedEig A hA ⟨0, hN⟩
  have htop : ∀ i : Fin N, sortedEig A hA i ≤ lam0 := fun i =>
    hA.eigenvalues₀_antitone (by
      change (0 : ℕ) ≤ i.1
      exact Nat.zero_le _)
  have hsum := TransferSpectrum.tsum_r_pow_ofFinite hN lam0 hlam0 (sortedEig A hA) rfl hpos
    htop (sortedEig_antitone A hA) hM
  dsimp only [TransferSpectrum.ofHermitian]
  rw [hsum]
  have hsum2 : ∑ i : Fin N, (sortedEig A hA i / lam0) ^ M =
      ∑ i : Fin N, (hA.eigenvalues i / lam0) ^ M :=
    sum_sortedEig_eq_sum_eigenvalues A hA (fun x => (x / lam0) ^ M)
  rw [hsum2, Matrix.IsHermitian.trace_pow_eq_sum_eigenvalues A hA M]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  have hlam0_ne : lam0 ≠ 0 := ne_of_gt hlam0
  rw [div_pow]
  dsimp only [lam0]
  field_simp

end

end YM.W13C
