# Glossary

Notation follows the reports. When a report uses a variant convention, the report
states it locally.

## Core problem and lattice theory

- **Yang-Mills existence and mass gap.** The Millennium Problem asks for a
  non-trivial quantum Yang-Mills theory on four-dimensional Euclidean space for
  every compact simple gauge group, with axiomatic properties at least as strong
  as the Wightman or Osterwalder-Schrader axioms, and a positive mass gap.
- **Wilson action and Wilson measure.** Lattice gauge theory with compact gauge
  group, link variables, and the standard plaquette action. The inverse coupling
  is written `beta_W`; `beta_W = 4 / g^2` for SU(2) in the normalization used in
  several reports.
- **Transfer matrix and reflection positivity.** A positive transfer matrix
  yields a reflection-positive Euclidean measure and a self-adjoint
  Hamiltonian. A positive-transfer reflection-positive system (PSTS) abstracts
  the properties used by the deterministic comparison theorems.
- **Finite-volume transfer trace.** For a principal-box transfer spectrum,
  `X(s) = log(1 + sum_j exp(-s E_j))`. The threshold `X <= 1/8192` is
  equivalent to a uniform gap-density-trace condition. The finite-N
  reconstruction is proved; convergence of the actual Wilson spectrum is open.

## Defect and trace targets

- **Smith defect `E`.** Smith's finite-volume defect estimate for the four
  directions, with defect `D_N(h;S)`. A sufficient working threshold is
  `D <= 2/137`; the actual Wilson estimate remains open.
- **Smith-Wilson identity.** The exact identity
  `D_N(h;S) = D_W(beta_N(h) / D^2; n)` reduces Smith's defect bound to a
  pinned-box trace condition plus trajectory data.
- **MAC(2).** Mixed-aspect comparison at aspect ratio 2. For every PSTS, small
  `X_{(2S)^3}(S)` implies a Smith defect bound at side `2S`, with sharp
  threshold `x_crit = 2.711571818e-3`. Aspect ratio 1 fails by an explicit
  counterexample.
- **Finite-volume confinement criterion (FVC).** Equivalent trace, twist, and
  flux-sector formulations linking Smith's defect bound to finite-volume
  confinement. The corrected generic flux-gap bound is
  `l_0 * Delta_flux >= log(m_f / q_i)`; the factor-7 bound is withdrawn.
- **(B_tun) and pinned-box trace.** Along the weak-coupling tuning, the trace
  bound at one fixed physical box in principal scaling is the pinned-box target.
  Its finite-N spectral criterion is exact; the uniform Wilson estimate is open.
- **Weak-coupling tuning and crossover.** Smith's one-loop tuning relates
  lattice spacing to the growing physical side. Strong-coupling methods reach
  only inverse coupling about 0.36, while the crossover is near 2.2.

## Block averaging and operator inequalities

- **Block averaging.** A renormalization-group map sending fine lattice blocks
  to a coarse law. Intermediate coarse laws are neither Wilson nor Gaussian.
- **(H1).** The base-scale hypothesis on the initial block step (a coarse
  block-propagation bound at scale `n_0`).
- **(H2).** The split two-block inequality `S(n', n; C_A, C_B)` for the coarse
  law, with uniform `C_A` and summable product of the `C_B` factors along a
  dyadic tower. Together with (H1) it implies block propagation and a gap.
  The actual Wilson and intermediate-law bounds are open.
- **BP and BP_loc.** Block propagation estimates and their local version,
  controlling finite-time decay of block averages and local cube bounds.
- **BL and (X_avg).** The boundary-layer estimate
  `||sum_x D_x|| <= C_boundary n'^3` and the averaged exterior-information
  inequality. With scaling `p = 1`, `(X_avg)` follows from `(BL)` and gives a
  summable `1 / sqrt(n')` loss along dyadic towers; `p = 2` fails in Gaussian
  testbeds.
- **SDPI and (M1)/(M2).** Strong data processing inequality reductions for the
  block law. Target bounds include the all-function coefficient bound
  `beta <= 1 + K_0 / n` and diagonal coherence `R_coh <= C n'^2`; both remain
  open for Wilson and intermediate laws.
- **Gaussian obstructions.** Straight-path massless free Maxwell has
  `C_A^min ~ L^2` and `C_B^infinity > 1`, so the straight-path first-chaos route
  is not volume-uniform. Cube-average first chaos behaves differently and its
  correlated proof remains open.
- **U(1) failure theorem.** Compact abelian U(1) satisfies diagonal block
  positivity at strong coupling but fails the fine block inequality, so any
  proof of the block route must use a nonabelian property.
- **Parity 2-cocycle obstruction.** The full dual-character block inequality
  fails in parity sectors. A sector-neutral version and sector-mixing bounds
  remain open.
- **Borel singularity at `t = 2`.** Finite-support local graph coefficients
  have a Borel singularity at `t = 2`, below the required `c_* = 3 pi^2 / 11`.
  Whether the full all-area, all-spin forms cancel it is open.
- **Principal-box toron.** On principal boxes, the constant-holonomy zero mode
  obstructs the perturbative trace bound: at `beta_eff = 1`, lifting it requires
  total potential oscillation between 9.84 and 12.09. The exact one-loop
  oscillation is 2.0665, and one-loop, instanton, thin-vortex, and gapped-model
  contributions stay below the threshold.

## Existence side and formalization

- **Balaban renormalization group and L10.** Audited inputs for the
  renormalization-group construction of the continuum limit. Literal L10 asks
  for a uniform second-order one-step estimate `(E1)`, local cancellation,
  history-uniform two-loop coefficient control, and tail bounds; it remains
  open.
- **UV transfer, OS reconstruction, and (I1)/(I2).** The remaining steps
  connecting lattice estimates to a continuum Osterwalder-Schrader or Wightman
  theory. In particular `(I1)/(I2)` encode history-weighted conditional
  expectation and operator-product expansion requirements that remain
  incomplete.
- **Lean 4 modules.** The `lean/` directory contains deterministic cores for
  transfer spectra, MAC(2), finite-volume trace criteria, tuning bridges, and
  conditional block inequalities. Analytic hypotheses are isolated explicitly.

## See also

- [Documentation hub](README.md)
- [Attack map](ATTACK_MAP.md)
- [Evidence policy](EVIDENCE_POLICY.md)
- [Formalization guide](FORMALIZATION.md)
- [Status](../STATUS.md)
- [Results](../RESULTS.md)
- [Open problems](../OPEN_PROBLEMS.md)
