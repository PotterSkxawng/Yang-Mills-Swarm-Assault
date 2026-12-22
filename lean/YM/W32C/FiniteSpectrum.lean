import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W20A.Basic

/-!
# W32C.FiniteSpectrum - exact finite-`N` spectral criterion

Formalizes the exact finite-volume transfer/spectral identity of
`research/PRINCIPAL_BOX_ATTACK.md` (report, eqs. (0.2)-(0.3), (1.4)-(1.6))
and the centre-sector criterion of report/report.

For a normalised positive transfer eigenvalue sequence
`1 = r 0 ≥ r 1 ≥ ... ≥ 0`, lattice spacing `1/N`, and integer time `M`:

* `finEnergy T N j = -N log (r (j+1))` is the renormalised excitation energy
  `E_j ≥ 0` (`j ≥ 0` for the excited states, corresponding to `r (j+1)`);
* `r (j+1)^M = exp (-(M/N) * E_j)` when the eigenvalues are strictly positive
  (the Wilson transfer operator has strictly positive trace-class spectrum);
* `ZS = 1 + Σ_j r (j+1)^M = 1 + Σ_j exp (-(M/N) E_j)`, so the thermal pressure
  is exactly `log (1 + Σ_j exp (-(M/N) E_j))`;
* `X ≤ c ↔ Σ_j exp (-(M/N) E_j) ≤ exp c - 1`; at `c = 1/8192` this is
  `δ = exp(1/8192) - 1`;
* the centre decomposition `z + φ` with `z` neutral and `φ` the seven flux
  sectors satisfies `X = log (1 + z + φ)` and the same threshold equivalence.

No axioms, no `sorry`.
-/

namespace YM.W32C

open scoped BigOperators
open YM.W7A

noncomputable section

/-- The `(B°)` threshold `c = 1/8192` of report. -/
def cStar : ℝ := 1 / 8192

/-- The exact excited-trace threshold `δ = e^{1/8192} - 1`. -/
def deltaStar : ℝ := Real.exp (1 / 8192) - 1

lemma cStar_pos : 0 < cStar := by unfold cStar; norm_num

lemma deltaStar_pos : 0 < deltaStar := by
  unfold deltaStar
  have h : (1 / 8192 : ℝ) ≠ 0 := by norm_num
  have := Real.add_one_lt_exp h
  linarith

lemma cStar_eq : cStar = 1 / 8192 := rfl

/-- Renormalised finite-`N` excitation energy `E_j = -N log r_{j+1}`. -/
def finEnergy (T : TransferSpectrum) (N : ℝ) (j : ℕ) : ℝ :=
  -N * Real.log (T.r (j + 1))

/-- For strictly positive transfer eigenvalues and `N > 0`, the energies are
nonnegative (`0 ≤ E_j`, vacuum-subtracted Hamiltonian `H_{N,s} ≥ 0`). -/
lemma finEnergy_nonneg (T : TransferSpectrum) (hpos : ∀ i, 0 < T.r i)
    {N : ℝ} (hN : 0 < N) (j : ℕ) : 0 ≤ finEnergy T N j := by
  unfold finEnergy
  have hlog : Real.log (T.r (j + 1)) ≤ 0 :=
    Real.log_nonpos (le_of_lt (hpos (j + 1))) (T.r_le_one (j + 1))
  nlinarith

/-- Exact exponent identity: `exp (-(M/N) E_j) = r_{j+1}^M`. -/
lemma exp_neg_mul_finEnergy (T : TransferSpectrum) (hpos : ∀ i, 0 < T.r i)
    {N : ℝ} (hN : N ≠ 0) (M : ℕ) (j : ℕ) :
    Real.exp (-(((M : ℝ) / N)) * finEnergy T N j) = (T.r (j + 1)) ^ M := by
  unfold finEnergy
  have harg : -(((M : ℝ) / N)) * (-N * Real.log (T.r (j + 1))) =
      (M : ℝ) * Real.log (T.r (j + 1)) := by
    field_simp [hN]
  rw [harg]
  rw [Real.exp_natCast_mul, Real.exp_log (hpos (j + 1))]

/-- Finite excited trace `θ = Σ_{j≥1} r_j^M`. -/
def finiteExcitedTrace (T : TransferSpectrum) (M : ℕ) : ℝ :=
  ∑' j : ℕ, (T.r (j + 1)) ^ M

/-- Exact finite-`N` spectral identity:
`log Z_S(M) = log (1 + Σ_j exp (-(M/N) E_j))`. -/
theorem finite_spectral_identity (T : TransferSpectrum) (hpos : ∀ i, 0 < T.r i)
    {N : ℝ} (hN : 0 < N) {M : ℕ} (hM : 2 ≤ M) :
    Real.log (∑' i : ℕ, (T.r i) ^ M) =
      Real.log (1 + ∑' j : ℕ,
        Real.exp (-(((M : ℝ) / N)) * finEnergy T N j)) := by
  have hfun : (fun j : ℕ =>
      Real.exp (-(((M : ℝ) / N)) * finEnergy T N j)) =
      fun j : ℕ => (T.r (j + 1)) ^ M := by
    funext j
    exact exp_neg_mul_finEnergy T hpos hN.ne' M j
  rw [hfun]
  congr 1
  have hsumm : Summable fun i : ℕ => (T.r i) ^ M := T.summable_pow hM
  rw [Summable.tsum_eq_zero_add hsumm]
  simp [T.r_zero]

/-- Exact finite-`N` spectral identity in terms of the excited trace
`θ = Σ_j exp (-(M/N) E_j)`. -/
theorem finite_spectral_identity_excited (T : TransferSpectrum)
    (hpos : ∀ i, 0 < T.r i) {N : ℝ} (hN : 0 < N) {M : ℕ} (hM : 2 ≤ M) :
    Real.log (∑' i : ℕ, (T.r i) ^ M) =
      Real.log (1 + ∑' j : ℕ,
        Real.exp (-(((M : ℝ) / N)) * finEnergy T N j)) :=
  finite_spectral_identity T hpos hN hM

/-- Elementary log/exp threshold equivalence:
`log (1 + θ) ≤ c ↔ θ ≤ e^c - 1` for `θ ≥ 0`. -/
lemma log_one_add_le_iff {θ c : ℝ} (hθ : 0 ≤ θ) :
    Real.log (1 + θ) ≤ c ↔ θ ≤ Real.exp c - 1 := by
  constructor
  · intro h
    have h1 : 1 + θ ≤ Real.exp c := by
      have h2 : Real.exp (Real.log (1 + θ)) ≤ Real.exp c := Real.exp_le_exp.mpr h
      rwa [Real.exp_log (by linarith)] at h2
    linarith
  · intro h
    have hpos : 0 < 1 + θ := by linarith
    have hle : 1 + θ ≤ Real.exp c := by linarith
    rw [← Real.log_exp c]
    exact Real.log_le_log hpos hle

/-- The exact finite-`N` threshold criterion:
`X ≤ c` iff the spectral weight `Σ_j exp (-(M/N) E_j)` is at most `e^c - 1`. -/
theorem finite_threshold_iff (T : TransferSpectrum) (hpos : ∀ i, 0 < T.r i)
    {N : ℝ} (hN : 0 < N) {M : ℕ} (hM : 2 ≤ M) {c : ℝ} :
    Real.log (∑' i : ℕ, (T.r i) ^ M) ≤ c ↔
      (∑' j : ℕ, Real.exp (-(((M : ℝ) / N)) * finEnergy T N j)) ≤
        Real.exp c - 1 := by
  rw [finite_spectral_identity T hpos hN hM]
  have hnonneg : 0 ≤ ∑' j : ℕ,
      Real.exp (-(((M : ℝ) / N)) * finEnergy T N j) :=
    tsum_nonneg (fun j => (Real.exp_pos _).le)
  exact log_one_add_le_iff hnonneg

/-- Specialisation to the report `(B°)` threshold `c = 1/8192`. -/
theorem finite_BPrime_threshold_iff (T : TransferSpectrum)
    (hpos : ∀ i, 0 < T.r i) {N : ℝ} (hN : 0 < N) {M : ℕ} (hM : 2 ≤ M) :
    Real.log (∑' i : ℕ, (T.r i) ^ M) ≤ 1 / 8192 ↔
      (∑' j : ℕ, Real.exp (-(((M : ℝ) / N)) * finEnergy T N j)) ≤ deltaStar := by
  simpa [deltaStar] using
    finite_threshold_iff T hpos hN hM (c := 1 / 8192)

/-- Exact cubic-box finite-`N` criterion for a PSTS `Z` at lattice time `M`
(spatial lattice side `2M`, inverse spacing `N`):
`(B°)` at `M` iff `Σ_j exp (-(M/N) E_j) ≤ δ`. -/
theorem cubic_finite_BPrime_iff (Z : PSTS) {N : ℕ} (hN : 0 < N) {M : ℕ}
    (hM : 2 ≤ M)
    (hpos : ∀ i, 0 < (Z.spec (cube (2 * M))).r i) :
    Z.BPrimAt M ↔
      (∑' j : ℕ, Real.exp (-(((M : ℝ) / (N : ℝ))) *
        finEnergy (Z.spec (cube (2 * M))) (N : ℝ) j)) ≤ deltaStar := by
  unfold PSTS.BPrimAt PSTS.Xc PSTS.X
  have h := finite_BPrime_threshold_iff (Z.spec (cube (2 * M))) hpos
    (N := (N : ℝ)) (by exact_mod_cast hN) (M := M) hM
  simpa [PSTS.ZS] using h

/-! ## Centre-sector decomposition (`z` neutral, `φ` seven flux sectors) -/

/-- Excitation energies in the eight electric centre sectors: a neutral
sequence `E_{0,j}` (`j ≥ 0` for excited neutral states) and seven flux
sequences `E_{e,j}` (`e : Fin 7`, `j ≥ 0`). -/
structure SectorEnergies where
  neutral : ℕ → ℝ
  flux : Fin 7 → ℕ → ℝ

/-- Neutral excited trace `z(s) = Σ_j exp (-s E_{0,j}(s))`. -/
def sectZ (S : SectorEnergies) (s : ℝ) : ℝ :=
  ∑' j : ℕ, Real.exp (-s * S.neutral j)

/-- Total electric-flux trace `φ(s) = Σ_{e≠0} Σ_j exp (-s E_{e,j}(s))`. -/
def sectPhi (S : SectorEnergies) (s : ℝ) : ℝ :=
  ∑ e : Fin 7, ∑' j : ℕ, Real.exp (-s * S.flux e j)

/-- Full thermal pressure `X(s) = log (1 + z(s) + φ(s))`. -/
def sectX (S : SectorEnergies) (s : ℝ) : ℝ :=
  Real.log (1 + sectZ S s + sectPhi S s)

lemma sectZ_nonneg (S : SectorEnergies) (s : ℝ) : 0 ≤ sectZ S s :=
  tsum_nonneg (fun _j => (Real.exp_pos _).le)

lemma sectPhi_nonneg (S : SectorEnergies) (s : ℝ) : 0 ≤ sectPhi S s :=
  Finset.sum_nonneg (fun _e _ =>
    tsum_nonneg (fun _j => (Real.exp_pos _).le))

/-- Exact sector threshold: `X(s) ≤ c ↔ z(s) + φ(s) ≤ e^c - 1`. -/
theorem sectX_le_iff (S : SectorEnergies) (s c : ℝ) :
    sectX S s ≤ c ↔ sectZ S s + sectPhi S s ≤ Real.exp c - 1 := by
  unfold sectX
  rw [show (1 : ℝ) + sectZ S s + sectPhi S s =
      1 + (sectZ S s + sectPhi S s) by ring]
  exact log_one_add_le_iff (θ := sectZ S s + sectPhi S s) (c := c)
    (by linarith [sectZ_nonneg S s, sectPhi_nonneg S s])

/-- report (0.5): at the exact threshold `c = 1/8192`,
`X ≤ 1/8192 ↔ z + φ ≤ δ`. -/
theorem sectX_le_8192_iff (S : SectorEnergies) (s : ℝ) :
    sectX S s ≤ 1 / 8192 ↔
      sectZ S s + sectPhi S s ≤ deltaStar := by
  simpa [deltaStar] using sectX_le_iff S s (1 / 8192)

/-- Centre-decomposition form for a finite transfer spectrum `F`
(`YM.W20A.FluxSpectrum`, time `M ≥ 2`): the exact finite-`N` a priori
criterion `log Z(M) ≤ 1/8192 ↔ θ_0(M) + θ_flux(M) ≤ δ`. -/
theorem fluxSpectrum_threshold_iff (F : YM.W20A.FluxSpectrum) {M : ℕ} (hM : 2 ≤ M) :
    Real.log (F.Ztot M) ≤ 1 / 8192 ↔
      F.theta0 M + F.thetaFlux M ≤ deltaStar := by
  unfold YM.W20A.FluxSpectrum.Ztot YM.W20A.FluxSpectrum.thetaTot
  have hθ : 0 ≤ F.theta0 M + F.thetaFlux M := by
    have h1 := F.theta0_nonneg M
    have h2 := F.thetaFlux_nonneg M
    linarith
  have h := log_one_add_le_iff (θ := F.theta0 M + F.thetaFlux M) hθ (c := 1 / 8192)
  simpa [deltaStar] using h

end

end YM.W32C
