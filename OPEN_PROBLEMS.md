# Open Problems

This file records the current attack surface after the verified reductions. It is a status
reference for the showcase, not a request for external contributions.

## Mass-gap estimate, E, FVC, and principal box

1. **Pinned-box trace / `(B_tun)`.** Prove for actual 4D SU(2) Wilson theory along the tuning
   that at one fixed physical box `s` in principal scaling, the finite-volume transfer trace
   satisfies `X(s) = log(1 + Σ_j e^{-s E_j}) ≤ 1/8192`. Equivalent sharp forms give a gap bound
   `s γ ≥ log(1/δ) = 9.0108523115`, with `δ = e^{1/8192} - 1`.
2. **Trajectory pinning and exact shooting.** Prove the Smith-Wilson tuning and box alignment,
   and control the exact-shooting offset `e_N ≤ c_G γ₂ log N + O(1)`. Smith's stated estimates
   alone cannot decide this; alternating exact-shooting rules satisfy all Smith bounds with
   opposite tuning verdicts.
3. **Zero-flux and twisted spectral inputs.** Prove uniform zero-flux gap, flux-sector
   gap/multiplicity, and shorter-time thermal trace or twist-ratio bounds on the four transverse
   tori along the tuning.
4. **VWB / area-law bridge.** Decide whether `Δ_flux` is comparable to `σ_W ℓ₀` for actual 4D
   SU(2) at principal boxes. Reflection positivity and Kovács-Tomboulis inequalities run in the
   opposite direction and do not supply the lower bound.
5. **Continuum spectral limit `(CTL)_s`.** Prove convergence of the renormalized principal-box
   Hamiltonian and exclude spectral-mass escape. The finite-N reconstruction theorem is proved.

## Block-averaging inequalities and `BP_loc`

6. **Ratio `(X_avg)` / boundary-layer bound.** Prove the p=1 ratio bound `(X_avg)` for the
   actual SU(2) block-averaged coarse law. The literal volume-uniform `(BL)` bound
   `||Σ_x D_x|| ≤ C_∂ n'^3` fails for Wilson in strong coupling and for product measures on
   large tori, where the valid statement is a shell-line ratio bound. On bounded-aspect tori
   or relative to the fibre denominator, (BL) with p=1 implies `(X_avg)` and
   `C_B ≤ 1 + K / √n'`, which is summable along dyadic towers. The scaling p=1 is sharp;
   p=2 is false even in a product Gaussian testbed.
7. **Boundary-layer coherence `(D2-op)/(GΣ)` and tail decay.** Prove Wilson plaquette depth,
   square-function, and cross-cube covering bounds. Finite-layer locality `(Loc)` is false
   for general finite-range Gibbs measures, and exact `(Loc)` for Wilson is open; the
   exponential-tail replacement and shell-line ratio bounds are the valid general statements.
   Exact seam and shell terms are isolated in the reports.
8. **SDPI `(M1)/(M2)`.** Prove the all-`f` bound `β ≤ 1 + K₀ / n` and leakage coherence
   `R_coh ≤ C n'^2` (codimension-2 patch cancellation) for Wilson and for every intermediate
   non-Wilson tower law.
9. **Interpolation cross-parameter `δ`.** Prove `δ_j² = O(m / n_{j-1})` for the actual block
   tower.
10. **Intermediate non-Wilson laws.** These laws are not Wilson measures and are not Gaussian.
    Uniform all-`f` upper bounds are missing; trial lower bounds do not close `(H2)`.

## Existence, L10, RG, and UV-OS

11. **Literal L10.** Prove the uniform second-order one-step estimate `(E1)` and the package
    `(O4a) + (O4b+) + (O4c) + (LOC2) + tail`, together with history-uniform `c₂ = B_L` or
    `c₂ ≤ B_L`.
12. **Volume bypass `p=0`.** Prove a uniform finite-size residual `o(S⁴)` or `p < 4` after bulk
    cancellation for Wilson block RG. Side-independent `c S⁴` cancellation alone does not force
    this.
13. **UV transfer and OS reconstruction.** Complete `(I1)/(I2)`: history-weighted conditional
    expectation, `R_ν`-versus-frame OPE with coincident subtractions, parity weight at least 7,
    E1/E4, and sharp-time fields.
14. **Balaban engine.** Turn the audited inputs into a self-contained human proof: remaining
    `(B5)/(B6)`, `(I1)/(I2)`, sections 5-11, and uniform constants.

## No-go and separation frontiers

15. **UV-wing full-range `(H2)`.** Prove `(GC*_1)` or `(CD−_poly)` for Wilson to refute
    full-range `(H2)` away from the IR tuning wing. The current implication is conditional.
16. **Density-ratio and cocycle framework.** Fixed-reference-Haar entropy or χ² certificates pay
    cube volume `e^{Θ(m⁴)}`. Non-density-ratio operator or Schur-capacity methods remain open.
17. **Borel `t = 2`.** Finite-support local graph coefficients carry `t = 2 < c_*`. Whether the
    full all-area and all-spin H2 forms cancel it is open. Complex saddles at `a = 2` remain
    unclassified.
18. **Stochastic localization and spectral independence.** A nonlocal gauge-invariant tilt that
    produces cross-block mixed Hessians is open. Local gauge-invariant tilts are obstructed.
19. **Strong-coupling ceiling.** Best conditional M°/BP windows stop near `0.36`; local
    star/polymer methods cap near `0.38` against a crossover near `2.2`. G2-rest remains
    unproved at `β_W = 0.4` or `0.5`.
20. **Release and formalization.** Keep the public showcase audited, reproducible, and free of
    personal or scratch artifacts. No Clay claim is allowed without a complete proof with
    zero unproved hypotheses.

## Rules for claiming resolution

A valid solution must give a complete, human-verifiable, refereed proof of existence (an
Osterwalder-Schrader or Wightman QFT as a continuum scaling limit) and a positive mass gap for
all compact simple gauge groups. A conditional theorem, toy model, Lean-only artifact, numerical
signal, or reduction is not a solution.

## See also

- [README](README.md)
- [Documentation hub](docs/README.md)
- [Attack map](docs/ATTACK_MAP.md)
- [Reading paths](docs/READING_PATHS.md)
- [Evidence policy](docs/EVIDENCE_POLICY.md)
- [Research index](research/INDEX.md)
- [Errata](ERRATA.md)
- [Open problems](OPEN_PROBLEMS.md)
