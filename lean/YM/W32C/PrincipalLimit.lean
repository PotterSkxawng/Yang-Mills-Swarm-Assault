import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W9A.Tuning
import YM.W32C.FiniteSpectrum
import YM.W32C.PinnedBox

/-!
# W32C.PrincipalLimit - principal-box continuum criterion and `(B_tun)` equivalence

Formalizes the principal-box spectral criterion of
`research/PRINCIPAL_BOX_ATTACK.md` (report §1.2, eqs. (0.5), (1.9)-(1.15))
and the renormalised finite-volume spectrum framework of
`research/RENORMALIZED_SPECTRUM.md` (report), together with the pinned-box
equivalence of `research/MINIMAL_EQUIVALENT_STATEMENT.md` (report framing).

A `ContinuumSpectrum` consists of renormalised excitation energies in the
neutral sector (`E_{0,j}(s)`, `j ≥ 0` for excited states) and the seven
nonzero electric-flux sectors (`E_{e,j}(s)`, `e : Fin 7`, `j ≥ 0`).  Define

```
z(s)   = Σ_j exp (-s E_{0,j}(s))
φ(s)   = Σ_e Σ_j exp (-s E_{e,j}(s))
X(s)   = log (1 + z(s) + φ(s)).
```

The principal spectral convergence hypothesis `(P)` is encoded as: for all
sufficiently large tuning indices `p` and every physical box scale `s > 0`,
the finite-`N` cubic pressure along the pinned schedule `T_N = ⌈N s⌉`
converges to `X(s)`:

```
PrincipalConvergence Zsys C :=
  ∀ᶠ p, ∀ s > 0, Tendsto (fun N => Xc (Zsys p N) (sideIndex s N)) atTop (𝓝 (Xcont C s)).
```

Main theorems:

* `Xcont_le_8192_iff`: in the continuum, `X(s) ≤ 1/8192 ↔ z(s)+φ(s) ≤ δ`
  with `δ = e^{1/8192} - 1` (report (0.5)).
* `fixedBox_limit_le` / `fixedBox_eventually_lt`: the exact fixed-box
  relation between `(B°)` along the pinned box and `X(s)` (with the
  borderline equality left undecided, as in report).
* `bTun_iff_Xcont_lt`: under `PrincipalConvergence`,
  `(∃ t0 > 0, BPrimeAlong Zsys t0) ↔ ∃ s > 0, X(s) < 1/8192`
  (report (0.5) and §1.2).
* `energy_ge_of_Xcont_le`: necessary gap lower bound
  `E ≥ log(1/δ)/s` in every sector under the box criterion (report (1.16)).

No axioms, no `sorry`.
-/

namespace YM.W32C

open Filter Topology
open YM.W7A
open YM.W7A.PSTS
open YM.W9A
open YM.W20B

noncomputable section

/-- Renormalised continuum excitation energies for every physical box `s`. -/
structure ContinuumSpectrum where
  neutralE : ℕ → ℝ → ℝ
  fluxE : Fin 7 → ℕ → ℝ → ℝ
  neutral_nonneg : ∀ j s, 0 ≤ neutralE j s
  flux_nonneg : ∀ e j s, 0 ≤ fluxE e j s
  summable_neutral : ∀ s > 0, Summable fun j => Real.exp (-s * neutralE j s)
  summable_flux : ∀ e, ∀ s > 0, Summable fun j => Real.exp (-s * fluxE e j s)

/-- Continuum neutral excited trace `z(s)`. -/
def contZ (C : ContinuumSpectrum) (s : ℝ) : ℝ :=
  ∑' j : ℕ, Real.exp (-s * C.neutralE j s)

/-- Continuum electric-flux trace `φ(s)`. -/
def contPhi (C : ContinuumSpectrum) (s : ℝ) : ℝ :=
  ∑ e : Fin 7, ∑' j : ℕ, Real.exp (-s * C.fluxE e j s)

/-- Continuum principal pressure `X_cont(s) = log (1 + z(s) + φ(s))`. -/
def Xcont (C : ContinuumSpectrum) (s : ℝ) : ℝ :=
  Real.log (1 + contZ C s + contPhi C s)

lemma contZ_nonneg (C : ContinuumSpectrum) (s : ℝ) : 0 ≤ contZ C s :=
  tsum_nonneg (fun _j => (Real.exp_pos _).le)

lemma contPhi_nonneg (C : ContinuumSpectrum) (s : ℝ) : 0 ≤ contPhi C s :=
  Finset.sum_nonneg (fun _e _ =>
    tsum_nonneg (fun _j => (Real.exp_pos _).le))

/-- Continuum principal threshold criterion `X(s) ≤ c ↔ z(s)+φ(s) ≤ e^c - 1`. -/
theorem Xcont_le_iff (C : ContinuumSpectrum) (s c : ℝ) :
    Xcont C s ≤ c ↔ contZ C s + contPhi C s ≤ Real.exp c - 1 := by
  unfold Xcont
  rw [show (1 : ℝ) + contZ C s + contPhi C s =
      1 + (contZ C s + contPhi C s) by ring]
  exact log_one_add_le_iff (θ := contZ C s + contPhi C s) (c := c)
    (by linarith [contZ_nonneg C s, contPhi_nonneg C s])

/-- report (0.5): the exact continuum criterion at `1/8192` in sector form. -/
theorem Xcont_le_8192_iff (C : ContinuumSpectrum) (s : ℝ) :
    Xcont C s ≤ 1 / 8192 ↔ contZ C s + contPhi C s ≤ deltaStar := by
  simpa [deltaStar] using Xcont_le_iff C s (1 / 8192)

/-- Individual neutral-sector term bound: `exp (-s E_{0,j}) ≤ z(s)`. -/
lemma exp_neutral_le_contZ (C : ContinuumSpectrum) {s : ℝ} (hs : 0 < s) (j : ℕ) :
    Real.exp (-s * C.neutralE j s) ≤ contZ C s :=
  Summable.le_tsum (C.summable_neutral s hs) j (fun _k => (Real.exp_pos _).le)

/-- Individual flux-sector term bound: `exp (-s E_{e,j}) ≤ φ(s)`. -/
lemma exp_flux_le_contPhi (C : ContinuumSpectrum) {s : ℝ} (hs : 0 < s)
    (e : Fin 7) (j : ℕ) :
    Real.exp (-s * C.fluxE e j s) ≤ contPhi C s := by
  have h1 : Real.exp (-s * C.fluxE e j s) ≤
      ∑' k : ℕ, Real.exp (-s * C.fluxE e k s) :=
    Summable.le_tsum (C.summable_flux e s hs) j (fun _k => (Real.exp_pos _).le)
  have hterm_nonneg : ∀ e' ∈ (Finset.univ : Finset (Fin 7)),
      0 ≤ ∑' k : ℕ, Real.exp (-s * C.fluxE e' k s) :=
    fun _e' _ => tsum_nonneg (fun _k => (Real.exp_pos _).le)
  have h2 : (∑' k : ℕ, Real.exp (-s * C.fluxE e k s)) ≤ contPhi C s := by
    unfold contPhi
    exact Finset.single_le_sum
      (f := fun e' : Fin 7 => ∑' k : ℕ, Real.exp (-s * C.fluxE e' k s))
      hterm_nonneg (Finset.mem_univ e)
  exact le_trans h1 h2

/-- Under the continuum `(B°)` criterion, every neutral excitation satisfies
the report (1.16) gap lower bound `E_{0,j}(s) ≥ log(1/δ)/s`. -/
theorem neutralE_ge_of_Xcont_le (C : ContinuumSpectrum) {s : ℝ} (hs : 0 < s)
    (hX : Xcont C s ≤ 1 / 8192) (j : ℕ) :
    Real.log (1 / deltaStar) / s ≤ C.neutralE j s := by
  have hδ : 0 < deltaStar := deltaStar_pos
  have hsum : contZ C s + contPhi C s ≤ deltaStar :=
    (Xcont_le_8192_iff C s).mp hX
  have hle : Real.exp (-s * C.neutralE j s) ≤ deltaStar :=
    le_trans (exp_neutral_le_contZ C hs j) (by linarith [contPhi_nonneg C s])
  have hlog := Real.log_le_log (Real.exp_pos _) hle
  rw [Real.log_exp] at hlog
  have hloginv : Real.log (1 / deltaStar) = - Real.log deltaStar := by
    rw [one_div, Real.log_inv]
  rw [hloginv, div_le_iff₀ hs]
  nlinarith

/-- Under the continuum `(B°)` criterion, every electric-flux excitation
satisfies the same report (1.16) gap lower bound `E_{e,j}(s) ≥ log(1/δ)/s`. -/
theorem fluxE_ge_of_Xcont_le (C : ContinuumSpectrum) {s : ℝ} (hs : 0 < s)
    (hX : Xcont C s ≤ 1 / 8192) (e : Fin 7) (j : ℕ) :
    Real.log (1 / deltaStar) / s ≤ C.fluxE e j s := by
  have hδ : 0 < deltaStar := deltaStar_pos
  have hsum : contZ C s + contPhi C s ≤ deltaStar :=
    (Xcont_le_8192_iff C s).mp hX
  have hle : Real.exp (-s * C.fluxE e j s) ≤ deltaStar :=
    le_trans (exp_flux_le_contPhi C hs e j) (by linarith [contZ_nonneg C s])
  have hlog := Real.log_le_log (Real.exp_pos _) hle
  rw [Real.log_exp] at hlog
  have hloginv : Real.log (1 / deltaStar) = - Real.log deltaStar := by
    rw [one_div, Real.log_inv]
  rw [hloginv, div_le_iff₀ hs]
  nlinarith

/-- Principal spectral convergence `(P)` at fixed physical boxes: for all
sufficiently large tuning indices `p` and all `s > 0`, the finite-`N`
cubic-box pressures along `T_N = ⌈N s⌉` converge to `X_cont(s)`. -/
def PrincipalConvergence (Zsys : ℕ → ℕ → PSTS) (C : ContinuumSpectrum) : Prop :=
  ∀ᶠ p : ℕ in atTop, ∀ s : ℝ, 0 < s →
    Tendsto (fun N : ℕ => Xc (Zsys p N) (sideIndex s N)) atTop
      (𝓝 (Xcont C s))

/-- Fixed-box limit consequence: if `(B°)` holds eventually along the pinned
box at scale `s`, then `X_cont(s) ≤ 1/8192`. -/
theorem fixedBox_limit_le (C : ContinuumSpectrum) {s : ℝ} {X : ℕ → ℝ}
    (hconv : Tendsto X atTop (𝓝 (Xcont C s)))
    (hB : ∀ᶠ N : ℕ in atTop, X N ≤ 1 / 8192) :
    Xcont C s ≤ 1 / 8192 :=
  le_of_tendsto hconv hB

/-- Fixed-box strict consequence: if `X_cont(s) < 1/8192`, then the pinned
`(B°)` holds eventually. -/
theorem fixedBox_eventually_lt (C : ContinuumSpectrum) {s : ℝ} {X : ℕ → ℝ}
    (hconv : Tendsto X atTop (𝓝 (Xcont C s)))
    (hX : Xcont C s < 1 / 8192) :
    ∀ᶠ N : ℕ in atTop, X N < 1 / 8192 :=
  hconv.eventually_lt (tendsto_const_nhds (x := (1 / 8192 : ℝ))) hX

/-- Fixed-box borderline caveat: the convergence alone does not decide the
case `X_cont(s) = 1/8192` (report Cor. 2.3 / Prop. 2.4 analogy).  We record
the two valid one-sided implications at the pinned cubic box. -/
theorem fixedBox_pinned_iff_strict (C : ContinuumSpectrum) {s : ℝ}
    {X : ℕ → ℝ} (hconv : Tendsto X atTop (𝓝 (Xcont C s))) :
    (Xcont C s < 1 / 8192 → ∀ᶠ N : ℕ in atTop, X N ≤ 1 / 8192) ∧
    ((∀ᶠ N : ℕ in atTop, X N ≤ 1 / 8192) → Xcont C s ≤ 1 / 8192) := by
  constructor
  · intro hX
    filter_upwards [fixedBox_eventually_lt C hconv hX] with N hN
    exact le_of_lt hN
  · exact fixedBox_limit_le C hconv

/-- **Principal-box `(B_tun)` equivalence (report §1.2, report §2)**:
under principal spectral convergence `(P)`, moving-box `(B_tun)` is
equivalent to the existence of a physical box scale `s > 0` at which the
renormalised continuum pressure is strictly below `1/8192`. -/
theorem bTun_iff_Xcont_lt (Zsys : ℕ → ℕ → PSTS) (C : ContinuumSpectrum)
    (hP : PrincipalConvergence Zsys C) :
    (∃ t0 > 0, BPrimeAlong Zsys t0) ↔
      ∃ s > 0, Xcont C s < 1 / 8192 := by
  constructor
  · rintro ⟨t0, ht0, hB⟩
    obtain ⟨s, hs, hbound⟩ := pinnedBound_of_bTun Zsys ht0 hB
    have hcomb : ∀ᶠ p : ℕ in atTop,
        (∀ t : ℝ, 0 < t →
          Tendsto (fun N : ℕ => Xc (Zsys p N) (sideIndex t N)) atTop
            (𝓝 (Xcont C t))) ∧
        (∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
          Xc (Zsys p N) (sideIndex s N) ≤ u ^ (8 : ℕ) / 64) :=
      hP.and hbound
    obtain ⟨p0, hp0⟩ := Filter.eventually_atTop.mp hcomb
    obtain ⟨hpH, hpB⟩ := hp0 p0 le_rfl
    obtain ⟨N0, hN0⟩ := hpB
    have hconv := hpH s hs
    have hle_const : Xcont C s ≤ u ^ (8 : ℕ) / 64 :=
      le_of_tendsto hconv
        (Filter.eventually_atTop.mpr ⟨N0, fun N hN => hN0 N hN⟩)
    exact ⟨s, hs, lt_of_le_of_lt hle_const u_pow_eight_div_lt⟩
  · rintro ⟨s, hs, hXlt⟩
    have hPbound : ∀ᶠ p : ℕ in atTop,
        ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N →
          Xc (Zsys p N) (sideIndex s N) ≤ 1 / 8192 := by
      filter_upwards [hP] with p hp
      have hconv := hp s hs
      have hev : ∀ᶠ N : ℕ in atTop,
          Xc (Zsys p N) (sideIndex s N) < 1 / 8192 :=
        fixedBox_eventually_lt C hconv hXlt
      obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.mp hev
      exact ⟨N0, fun N hN => le_of_lt (hN0 N hN)⟩
    have hPinned : PinnedB Zsys s := hPbound
    exact bPrimeAlong_of_pinned Zsys hs hPinned

/-- Equivalent form in terms of the sector traces `z(s) + φ(s)` directly:
under `(P)`, `(B_tun)` iff some box `s > 0` has `z(s)+φ(s) < δ`. -/
theorem bTun_iff_sectors_lt (Zsys : ℕ → ℕ → PSTS) (C : ContinuumSpectrum)
    (hP : PrincipalConvergence Zsys C) :
    (∃ t0 > 0, BPrimeAlong Zsys t0) ↔
      ∃ s > 0, contZ C s + contPhi C s < deltaStar := by
  constructor
  · intro h
    obtain ⟨s, hs, hXlt⟩ := (bTun_iff_Xcont_lt Zsys C hP).mp h
    refine ⟨s, hs, ?_⟩
    have hexp_lt : Real.exp (Xcont C s) < Real.exp (1 / 8192 : ℝ) :=
      Real.exp_lt_exp.mpr hXlt
    have hdef : Real.exp (Xcont C s) = 1 + contZ C s + contPhi C s := by
      unfold Xcont
      have hpos : 0 < 1 + contZ C s + contPhi C s := by
        linarith [contZ_nonneg C s, contPhi_nonneg C s]
      rw [Real.exp_log hpos]
    have hexp_c : Real.exp (1 / 8192 : ℝ) = 1 + deltaStar := by
      unfold deltaStar
      ring
    linarith
  · rintro ⟨s, hs, hsector⟩
    refine ⟨s, hs, ?_⟩
    have hlog : Xcont C s < 1 / 8192 := by
      unfold Xcont
      rw [show (1 : ℝ) + contZ C s + contPhi C s =
          1 + (contZ C s + contPhi C s) by ring]
      rw [← Real.log_exp (1 / 8192 : ℝ)]
      apply Real.log_lt_log
      · linarith [contZ_nonneg C s, contPhi_nonneg C s]
      · have hδexp : (1 : ℝ) + deltaStar = Real.exp (1 / 8192) := by
          unfold deltaStar; ring
        linarith
    exact (bTun_iff_Xcont_lt Zsys C hP).mpr ⟨s, hs, hlog⟩

end

end YM.W32C
