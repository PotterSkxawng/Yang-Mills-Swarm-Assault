# Exact reconciliation of the strong-coupling beta18 and Borel leading-log constants, with zero-amplitude tricube completion and remaining-sector invariance

## Summary

For the one-step coarse-plaquette activity of 4D SU(2) lattice gauge theory on the `8^4` torus, the published beta18 and leading-log Borel numerator values are three consistent partial sums of a single exact 23-monomial cost<=18 ledger:

- Full canonical cost<=18 value: `beta18 = -7963164917/547930452787200`, `K = 38,000,400`, inventory `399 orbits / 20,768 supports`.
- Corrected-partial single-family value (adds only the `275/512` cost-18 family to the corrected-partial ledger; its `K` also contains the legacy cost-20 C/D shift `981,504`): `beta18 = -8019352517/547930452787200`, `K = 38,500,624`.
- Corrected-partial value with no cost-18 even-spin insertions: `beta18 = -8580682517/547930452787200`, `K = 34,139,920`.

With `D = 547930452787200`, the exact differences are `561,330,000/D = 275/2^28` between the single-family corrected-partial and no-cost-18 corrected-partial values, and `56,187,600/D = -7963164917/D - (-8019352517/D)` between the full canonical and single-family corrected-partial values. For the Borel numerator, the single-family corrected-partial minus full gap is `500,224 = 981,504 - 481,280`: the `275/512` family contributes `K = 3,379,200`, the other four cost-18 families contribute `481,280`, and the single-family partial additionally carries the legacy cost-20 C/D shift `981,504`. The cost-18 inventory gains two previously omitted tricube-bubble orbits (`64` and `32` supports, `96` total, monomial `rho_{1/2}^16 rho_1`); both have exact spin-network amplitude zero, verified by two independent exact rational computations, so every monomial amplitude sum, `beta18`, and `K` are unchanged.

Exact Bessel-ratio series from definitions reproduce all three `beta18` scopes through `beta^20` (the ledger-only `beta^20 = 259582981951/65751654334464000` is provisional; the full cost-20 coefficient is open). The remaining cost-20 and higher sector enters only at order `beta^>=20` and a separate higher-cost logarithmic bucket, so it provably leaves both declared `beta^18` values and the declared `K_{<=18}` values unchanged. This closes the finite-scope reconciliation by proof. It does not yield an actual 4D SU(2) Wilson H2/O4c/Borel theorem: the nearest Borel singularity is `t = 2 < c_* = 3*pi^2/11`, the termwise graph Borel disk obstruction holds, and a convergent all-order Borel-Laplace resummation theorem with uniform remainder control and identity to the actual Wilson target is still missing. All actual-Wilson and Clay targets remain open.

The check script uses pure standard-library exact rational arithmetic, is deterministic, reads pinned inputs read-only, imports no prior evaluator, and reports 81 PASS / 0 FAIL with eight corruption/positive controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
