import Mathlib
import YM.W7A.PSTS
import YM.W13C.SpectralFinite
import YM.W13C.PerronFrobenius

/-!
# report: Finite-dimensional transfer-spectrum interface for `YM.W7A.PSTS`

This module packages a single finite-dimensional symmetric transfer matrix as a
`YM.W7A.TransferSpectrum` and proves the trace identity in exactly the shape of
`PSTS.trace_eq`.

A `FiniteTransferModel` is a real symmetric matrix `A` on `Fin N` with
nonnegative sorted eigenvalues and positive top eigenvalue.  It produces the
eigenvalue sequence `1 = r 0 ≥ r 1 ≥ ... ≥ 0` with `∑ r i ^ 2 < ∞` of
`YM.W7A.TransferSpectrum`, and for every `k ≥ 1`:

  `trace (A ^ k) = lam0 ^ k * ∑' i, r i ^ k`.

This is the finite-dimensional content of (P2) / Prop. 29's transfer operator.
The genuinely infinite-dimensional steps are listed at the end of the file.
-/

namespace YM.W13C

open _root_.Matrix
open scoped BigOperators _root_.Matrix

noncomputable section

/-- Finite-dimensional transfer data for one spatial torus. -/
structure FiniteTransferModel where
  N : ℕ
  hN : 0 < N
  A : Matrix (Fin N) (Fin N) ℝ
  hA : A.IsHermitian
  hlam0 : 0 < sortedEig A hA ⟨0, hN⟩
  hpos : ∀ i : Fin N, 0 ≤ sortedEig A hA i

namespace FiniteTransferModel

variable (M : FiniteTransferModel)

/-- The normalized eigenvalue sequence as a `YM.W7A.TransferSpectrum`. -/
def spectrum (M : FiniteTransferModel) : YM.W7A.TransferSpectrum :=
  TransferSpectrum.ofHermitian M.hN M.A M.hA M.hlam0 M.hpos

/-- Finite transfer trace `Z(M) = trace (A ^ M)`. -/
def Z (M : FiniteTransferModel) (k : ℕ) : ℝ := (M.A ^ k).trace

/-- `lam0` of the transfer spectrum equals the top sorted eigenvalue. -/
lemma spectrum_lam0 : M.spectrum.lam0 = sortedEig M.A M.hA ⟨0, M.hN⟩ := rfl

/-- The `r` sequence of the transfer spectrum, unfolded. -/
lemma spectrum_r (i : ℕ) :
    M.spectrum.r i =
      if h : i < M.N then sortedEig M.A M.hA ⟨i, h⟩ / M.spectrum.lam0 else 0 := by
  simp [spectrum, TransferSpectrum.ofHermitian, TransferSpectrum.ofFinite]

/-- The trace identity in the exact form of `YM.W7A.PSTS.trace_eq` for a single
spatial torus: `trace (A^k) = lam0^k * ∑ᵢ rᵢ^k` for all `k ≥ 1`. -/
theorem Z_eq_lam0_pow_mul_tsum {k : ℕ} (hk : 1 ≤ k) :
    M.Z k = M.spectrum.lam0 ^ k * ∑' i, M.spectrum.r i ^ k := by
  rw [Z, spectrum_lam0]
  exact trace_pow_eq_ofHermitian M.hN M.A M.hA M.hlam0 M.hpos hk

/-- For `k ≥ 2`, the `r`-powers are summable and the trace identity is the
`TransferSpectrum` version used in `PSTS.ZS`. -/
lemma summable_r_pow {k : ℕ} (hk : 2 ≤ k) :
    Summable fun i => (M.spectrum.r i) ^ k :=
  M.spectrum.summable_pow hk

/-- The normalized trace `ZS` of a finite model is the finite sum of the
normalized eigenvalue powers. -/
lemma ZS_eq_finset_sum {k : ℕ} (hk : 1 ≤ k) :
    (∑' i, (M.spectrum.r i) ^ k) =
      ∑ i : Fin M.N, (sortedEig M.A M.hA i / M.spectrum.lam0) ^ k := by
  have hlam0 : M.spectrum.lam0 = sortedEig M.A M.hA ⟨0, M.hN⟩ := rfl
  -- reduce to the finite `ofFinite` formula
  simp only [spectrum, TransferSpectrum.ofHermitian]
  exact TransferSpectrum.tsum_r_pow_ofFinite M.hN
    (sortedEig M.A M.hA ⟨0, M.hN⟩) M.hlam0 (sortedEig M.A M.hA) rfl M.hpos
    (fun i => M.hA.eigenvalues₀_antitone (by
      change (0 : ℕ) ≤ i.1
      exact Nat.zero_le _))
    (sortedEig_antitone M.A M.hA) hk

end FiniteTransferModel

/-! ## What requires infinite-dimensional machinery

The finite-dimensional results above do **not** construct a `YM.W7A.PSTS`
instance from the Wilson measure.  The following steps need analysis on
infinite-dimensional Hilbert spaces and are outside this file (Mathlib
v4.37.0-rc2 has no general compact self-adjoint spectral theorem, no
Hilbert-Schmidt/trace-class space, and no Jentzsch theorem):

1. the slice Hilbert space `K_s = L²(G^{E_0(s)}, Haar)` and transfer operator
   `T_s = D Π K Π D`;
2. self-adjointness, positivity, Hilbert-Schmidt property, and the trace
   identity `Z_W(s,M) = Tr T_s^M` (Prop. 29 / Lemma 11);
3. existence of an eigenvalue sequence `1 = r₀ ≥ r₁ ≥ ... ≥ 0` with
   `∑ rᵢ² < ∞` for a compact self-adjoint positive operator on an
   infinite-dimensional separable Hilbert space;
4. strict positivity of the Wilson kernel plus Jentzsch's theorem for
   simplicity of the top eigenvalue and positivity of the eigenfunction
   (our `primitive_symmetric_pf` is the finite-dimensional analogue);
5. the `L²`/Haar measure construction of the Wilson partition function and
   `Z(n) ≥ 1` via Jensen, plus permutation symmetry of `Z`.

What is machine-checked here is the finite-dimensional spectral core: the
finite eigenvalue sequence gives a `YM.W7A.TransferSpectrum`, its trace
identity matches `PSTS.trace_eq`, and the symmetric primitive
Perron-Frobenius theorem supplies a positive top eigenvector and a
one-dimensional top eigenspace, the algebraic content of "simple top
eigenvalue".
-/

end

end YM.W13C
