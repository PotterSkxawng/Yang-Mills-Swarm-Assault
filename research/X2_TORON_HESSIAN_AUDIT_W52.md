# Independent Exact Audit of the Finite-Torus Toron-Hessian Certificate and Route Scope

## Summary

An independent pure-standard-library exact-arithmetic program re-derives from the actual four-dimensional SU(2) Wilson plaquette action on the periodic `L=2` four-torus the linearized curvature matrix at the rational constant toron `q=(3/5,4/5,0,0)`. It confirms the exact rational rank, nullity, kernel, Gram/LDL positive-definiteness, central-toron rank, Cayley scaling and Laplace-exponent erratum claims of the certificate under audit, with **49 checks passed and 0 failed**. It also adjudicates six reported cross-check failures: all six belong to the cross-checking script (four verifier bugs and two false internal expectations), not to the certificate. A scope and quantifier audit records what survives: exact finite-volume algebra and finite-dimensional model-class obstructions only; actual four-dimensional SU(2) Wilson existence, continuum limit, Hamiltonian/transfer spectral mass gap and uniform-in-volume bounds remain open.

## Method and exact findings

- Rebuilt the `288 x 192` sparse linearized curvature `D` (1920 nonzeros) directly from quaternion dual derivatives of the 96 Wilson plaquettes, with right-trivialized link perturbations. Verified on two rational test perturbations that the second-order coefficient of the Wilson action equals `(1/2)||D X||^2` exactly (`20173/1200` and `585181/14700`).
- Exact rank `141` by four-prime modular rank (all 141) plus 51 explicit independent rational kernel vectors (47 gauge tangents and 4 Cartan toron tangents satisfying `D X=0` exactly); exact `141 x 141` minor determinant `12230590464/244140625`; exact `51 x 51` kernel minor `-36864/625`.
- Exact rational `LDL^T` of the 141-column Gram matrix: all 141 pivots strictly positive, minimum `2`, maximum `6`, exact reconstruction `G=L diag(D) L^T`.
- Central toron: exact rational rank `135` (nullity `57 = 45 gauge + 12 harmonic`) certified by 57 explicit independent exact kernel vectors plus modular rank 135.
- Extra Cayley scaling point `s=1/32`: rank 141, `log10|det| = -3.619992790557`, `det/s^6 = 257576.9992281827`; last-pair effective exponent `5.69663975`; an `O(s^2)` extrapolation gives about `261984`, consistent with `2^18 = 262144`. The limit remains numerical, not proved.
- Erratum arithmetic: for `L=2`, the central-stratum count exponent is `139/2 = c_L/2 - 1` (`c_L=141`), whereas the printed exponent is `-c_L/2 - 1 = -143/2`; the gap is `2`, so the count gives `beta^{-c_L/2+1}`, larger rather than smaller than `beta^{-c_L/2}`. The quartic cone in the 12 harmonic modes gives `Theta(beta^{-3} log beta)` and hence `Theta(beta^{-c_L/2} log beta)` in the central contribution.

## Adjudication of cross-check failures

The six reported failures come from: (i) reducing rational entries modulo a prime with integer truncation (`int(3/5)=0`), turning rank 141 into 45; (ii) comparing a 625-scaled integer minor to a rational minor reduced modulo a prime without the factor `625^{-141}`; (iii) a fraction-free leading-minor routine that skips a required multiplication by the pivot when a zero subdiagonal entry occurs at the first step, combined with reading `625^2`-scaled Gram pivots as unscaled; (iv) an invalid expectation that a 288-row Gram determinant equals the square of one 141-minor (Cauchy-Binet requires a sum of squares of all maximal minors); and (v) two errors in an unrelated perturbative-series check (a negative fourth coefficient refutes an asserted all-positive pattern, and the validator does not inspect that sign). Correct reconstruction gives rank 141, true LDL pivots in `[2,6]`, and matching modular determinants.

## Scope verdict

The audited finite-volume certificate is exact algebra at one rational toron on one finite lattice. The Cayley determinant scaling is numerical. The central-cone Laplace concentration underlying a sharp variance value and sharp coefficient `L/6` remains a proof sketch pending rigorous two-sided bounds. The single-link heat-bath Dirichlet-form gap collapse is an obstruction to one proposed dynamical proof route on a fixed finite torus; it is not the transfer-matrix or Hamiltonian spectral gap, not a physical mass gap, and not uniform in volume. Finite-dimensional equal-trace transfer-matrix counterexamples and reduced one-loop/Ritz constants are model-class results only. No actual four-dimensional SU(2) Wilson mass-gap lower bound, exact spectral obstruction, or continuum theorem is proved or refuted; all remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
