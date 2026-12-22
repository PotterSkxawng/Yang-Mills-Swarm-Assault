# Status

Snapshot: 2026-12-22.

## Bottom line

**The Clay problem is open.**

The actual 4D SU(2), SU(N), and general compact-simple-group Wilson weak-coupling estimate
remains unproved.

## Main open fronts

- **Mass-gap estimate.** Smith's defect bound, the finite-volume trace/confinement criterion,
  and pinned-box trace conditions are linked by proved identities. What is missing is a
  uniform finite-volume gap and thermal/flux control at a fixed physical box in the crossover
  regime. Principal scaling gives an exact spectral criterion and conditional continuum
  Hamiltonian, but the actual spectral bound is open.
- **Block-averaging inequalities.** The block-bracket route needs a uniform two-block
  Dirichlet-form inequality with summable loss on every intermediate block law. Operator
  criteria, SDPI and interpolation reductions, and exact Gaussian testbeds are proved; the
  Wilson and intermediate-law uniform bounds are open.
- **Existence and renormalization group.** Audited input estimates and conditional one-loop
  chains are compiled. Literal L10, uniform two-loop remainder control, two-loop coefficient
  history/attractor bounds, volume-uniform finite-size bounds, UV transfer, reconstruction
  steps, and `(I1)/(I2)` remain open.
- **Strong coupling.** Conditional star/flow bounds reach `β_W ≤ 0.3637`, and a refined
  conditional hybrid `(G2-rest)` certificate reaches `β_W = 0.539` with exact interval
  brackets; full finite-volume confinement certificates stop below `β_W = 0.001837`. The
  crossover is near `2.2`, so local strong-coupling methods cannot bridge it.

## Verified results shaping the map

- Universal MAC(2) for every positive-transfer reflection-positive system, with sharp threshold
  `x_crit = 2.71157e-3`; the aspect ratio `C = 1` fails.
- Exact Smith-Wilson identity `D_N(h;S) = D_W(β_N(h)/D²; n)`.
- Exact trace/confinement criteria, sharp thresholds, and twist-moment identities.
- Corrected generic flux-gap bound `ℓ₀ Δ_flux ≥ log(m_f / q_i)`; the factor-7 bound is
  withdrawn.
- Gauge-invariant straight-path free Maxwell fails uniform first-chaos `C_A` (`~L²`) and has
  `C_B^∞ > 1`.
- No-go results: U(1) diagonal block failure, parity 2-cocycle obstruction, pure-link gauge
  separation `(H2)+BP_loc ⇏ E`, reflection-positivity and density-ratio obstructions, Borel
  `t = 2` branch, and principal-box toron obstruction.
- Lean 4 cores for transfer spectra, MAC(2), trace criteria, tuning bridges, and conditional
  block inequalities, with standard axioms only.

## Minimal missing inputs

- A uniform finite-volume gap, flux-sector splitting, and thermal trace at one pinned principal
  box for actual Wilson theory, or the equivalent trace bound.
- Uniform Wilson `(BL)/(X_avg)`, boundary coherence, SDPI upper bounds, and intermediate-law
  control.
- Literal L10 `(E1)`, local cancellation and tail bounds, `c₂` uniformity, UV transfer, and
  `(I1)/(I2)`.
- On the no-go side: a UV-wing covariance bound, classification of complex Borel saddles, and
  a viable nonlocal gauge-invariant localization scheme.

## Reading guide

- `RESULTS.md`: verified theorems, obstructions, and exact corrections.
- `OPEN_PROBLEMS.md`: precise open statements.
- `ERRATA.md`: withdrawn or corrected claims.
- `research/`: selected proofs, counterexamples, and audits.
- `lean/`: formalized deterministic cores and stated analytic inputs.

## See also

- [README](README.md)
- [Documentation hub](docs/README.md)
- [Attack map](docs/ATTACK_MAP.md)
- [Reading paths](docs/READING_PATHS.md)
- [Evidence policy](docs/EVIDENCE_POLICY.md)
- [Research index](research/INDEX.md)
- [Errata](ERRATA.md)
- [Open problems](OPEN_PROBLEMS.md)
