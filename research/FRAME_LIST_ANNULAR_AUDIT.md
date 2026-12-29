# Red-team audit of the frame-list annular condition: quantifiers, constants, and scope

## Summary

A hostile audit of the "frame-list annular condition" leaf in the Yang-Mills reconstruction program confirms what the condition is and is not, certifies its exact constants with rational/integer arithmetic, and identifies several overclaims in adjacent notes.

1. **The condition is annular decay, not an anomaly.** The leaf is the annular condition `(AN)` of the Euclidean covariance section: for a probe list `f` and a bounded family `𝔅` of smooth symmetric-tensor tests supported in the closed unit ball,
   `E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} | S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f) |`,
   with the moving test in the stress-tensor slot, and `(AN)` means `liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0` for every `f,𝔅`. The words "anomaly" and "chiral" do not occur in the source section; no anomaly polynomial or quantization condition enters. The condition is an open assumption of the frame-covariance theorem, not a proved theorem of the scalar reconstruction.
2. **Exact constants.** The `R⁴` weight comes from a four-dimensional annulus: its volume is `(15π²/2)R⁴`, the half-lattice cell density is `16`, so the cell-count asymptotic is `120π² R⁴ ≈ 1184.353 R⁴`, not `320π R⁴ ≈ 1005.310 R⁴`. Exact shell counts at `R = 1, 2, 3` are `6577, 49624, 188864`; at `R = 10`, `14,844,080`. An elementary bound `(8R+5)⁴ ≤ 4096(1+R)⁴` gives the certified covering constant `c₀ = 4096`. The cutoff transfer inequality `(r+2)⁴ ≤ 16 r⁴` holds for `r ≥ 2` with equality only at `r = 2`.
3. **Critical exponent and the meaning of liminf.** For `E(R) = C R^{−p}`, `R⁴E(R) = C R^{4−p}` diverges for `p < 4`, is constant for `p = 4`, and tends to zero for `p > 4`. A nonincreasing `E` can have `liminf R⁴E = 0` while `limsup R⁴E = ∞` (explicit step sequence `R_k = 2^{k²}`, `E_k = 1/(k R_k⁴)`), so `(AN)` is strictly weaker than convergence or any power-rate bound; this also refutes the claim that monotonicity of `E` upgrades liminf to a limit.
4. **Four-dimensional Källén-Lehmann normalization.** With `Δ(r;s) = √s K₁(√s r)/(4π²r)`, a spectral density `ρ(s) ~ c s^α` near threshold gives `G(r) ~ c · 2^{2α} Γ(2+α) Γ(1+α) / π² · r^{−4−2α}`. Thus `α = 0` (bounded density) is the critical case, `G(r) → c/(π² r⁴)`, and `R⁴G → c/π² > 0`. Every `α > 0` passes `(AN)`. This corrects an earlier `r^{−3}` note; a separate one-dimensional Laplace family with kernel `∫₀¹ 2u^{2β+1}e^{−ut}du` has its own threshold `β = 1` (limit `12`) and is not the four-dimensional propagator.
5. **Finite boxes and uniformity.** On a periodic finite box, literal `(AN)` fails whenever the connected correlator is nonzero (`E(R) = E(0)`, so `R⁴E(R) → ∞`); finite-box facts are discrete translation invariance, hypercubic covariance, a local Ward identity with a lattice contact (verification open), reflection positivity, and a positive but non-uniform transfer gap `m(L,a) > 0`. A pointwise limit of cutoff-wise annular bounds need not satisfy `(AN)`; a uniform-in-cutoff annular majorant is indispensable.
6. **Vacuum and contact terms.** The disconnected subtraction `S_1(τ_z g) S_n(f)` and the annular vacuum cancellation rely on `Tr(tX) = 0` for symmetric `t` and skew `X` and on `∫(∂_μω)u_ρ = −δ_{μρ}∫ω`; both are certified exactly. Finite-dimensional contact algebra gives `dim Hom_{B₄}(Λ², End V₁₉) = 10` (blocks `3+5+1+1`) and `dim End_{B₄}(V₁₉) = 5`; a 18-point witness grid of Lie contacts contains 8 removable and 10 non-removable points, but that grid is not an exhaustive classification.
7. **Model-class caveats and corrected claims.** A linear, Z₂-odd Gaussian field `J` with a quadratic stress tensor `T_J` has vanishing `⟨T_J(z) J(0) S(x)⟩_conn` by Wick parity, so it is not a counterexample to `(AN)`. A Gaussian generalized-free "frame" field with bounded spectral density at threshold does yield a model-class failure `lim R⁴E = c/π² > 0`, and a free massless scalar model with canonical stress tensor gives `E ~ R^{−6}` despite having no spectral gap. Such models illustrate sharpness and quantifier gaps but do not verify the frame Ward identity and do not prove or refute the actual four-dimensional SU(2) Wilson leaf.

## Scope and status

Everything above is exact source auditing, rational/integer arithmetic, finite representation theory, or model-class analysis. The actual four-dimensional SU(2) Wilson annular-frame leaf and all downstream Wightman, mass-gap, and Clay targets remain open.

## Reproduction

All exact checks are deterministic, standard-library-only, read-only, and reproduce with a single command run from the project root; the audit log records 63 passes and 0 failures including mutation controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
