# Independent Referee Audit: Replication of Exact Alternate-Framework Moonshot Results

## Summary

An independent from-scratch referee and replication pass was run over the alternate-framework moonshot package for 4D SU(2) lattice Yang-Mills: the finite-dimensional trace-bootstrap counterexamples, 2D exact-RG non-closure, single-plaquette loop-moment counterexample and heat-bath spectrum, sharp 1D product-Gaussian compressed-SDPI constant, spin-network seam/K5 obstruction, all-order exact-RG closure no-go, product-Gaussian coherence theorem, and the later in-wave results on trace boundaries, loop/IBP ceilings, one-plaquette Gibbs resampling, tensor-network cut rank, finite-group loop-bootstrap testbeds, and the raw-link Gibbs spectral-gap collapse.

**Every checked result replicated.** Fifteen certificate scripts were re-executed from scratch and reproduced their logged counts: **13,963 checks pass, 0 fail** (12,980 in the seed package plus 983 in the campaign's in-wave certificates). Three independent pure-standard-library exact-rational scripts re-derived the headline constants, identities and counterexamples without importing the original certificates: **199 independent checks pass, 0 fail**.

## What was independently verified

- **Trace-only transfer-matrix bootstrap.** Thue-Morse/Prouhet spectra with equal traces through order K, exact first mismatch at K+1, and explicitly constructed strictly positive rational symmetric minimal-dimension pairs for K=1,2,3 with verified spectra, traces, positive-definiteness and distinct mass gaps.
- **Exact 2D SU(2) RG and all-order closure.** Exact character series, fusion identity, forced coupling series and first non-Wilson mismatches at degree 4 and degree 6; all-order nonvanishing of the cumulants of `0F3(;2,2,2;z)`, exact rational zero isolation and tail domination.
- **Loop equations and moment bootstrap.** All-order positive atomic counterexample families for single-plaquette loop moments, exact single-plaquette integration-by-parts recurrence, the sharp finite-truncation interval for the sixth loop, exact general-truncation moment intervals for N=0..10, and exact partition sums for the 2D Z₂ finite-group testbeds.
- **Dynamics and Gibbs samplers.** Certified rational brackets for the one-plaquette convolution gap at ten couplings (12-digit values matched, widths below 1e-60), the exact rank-one single-link Gibbs resampling theorem on one plaquette, and the actual finite-torus 4D SU(2) Wilson raw-link Gibbs gap collapse: the continuous-time gap tends to zero at fixed torus size as coupling grows, with `limsup β·gap ≤ 2/3` and random-scan scaling `1/(4L^4)`.
- **Spin networks, tensor networks and coherence.** K5 square-complex combinatorics, independent 2^20 exact Weingarten contraction giving amplitude −1/256 and leading `−β^5/8192`, cubical non-embeddability; tensor-network cut-rank lower bound `D ≥ (N+1)(N+2)(2N+3)/6`; product-Gaussian coherence `R_coh ≤ n'^3` with exact finite constants (`1/8`, `1/11`, `55/111`, 3-star and 4-star values) and the occurrence-variance lemma.

## Errata and precision notes issued

None of the eight notes below overturns a headline conclusion; all are recorded with exact locations in the full report.

1. The trace-bootstrap theorem's matrices have dimension `2^K`, not `2^(K+1)` or `2^m` (the explicit K=2 witness is 4×4); stale dimension wording persists in two in-wave reports.
2. The grid minimum used in the Rouché bound is at `z = −50` (equivalently +50), not `z = 50i`; the bound and conclusion are unchanged.
3. In the trace-boundary report, the displayed proof that two gaps differ miscomputed the algebraic consequence: equality to 5/2 would force √33 = 69/7, not 339/23, and `69² = 4761 ≠ 1617 = 33·49`. The gaps do differ; its certificate assertion was vacuous.
4. The displayed local seam tensor pairing fails on exactly 36/256 entries as a literal Haar integral; the corrected pairing matches 256/256 and preserves the negative local coefficients, trace, spectrum, K5 amplitude and sign obstruction.
5. A minor algebra slip in the covariance lemma proof of the raw-link Gibbs report is repaired by the identity `Var(u₀) = (1−r)/4 + (r−m²) < (1−r)/4 = V`; the lemma and main theorem are correct.
6. The tensor-rank lemma's equality statement holds for cyclic bipartitions; a crossing bipartition has strictly larger rank `(n+1)^4`, which only strengthens the cut-rank lower bound.
7. An earlier snapshot alert about a failed OS/AQFT check script is resolved: the script now reruns cleanly (41 pass, 0 fail).
8. No model-class theorem is promoted to an actual 4D SU(2) Wilson existence or mass-gap proof. The raw-link Gibbs collapse is an exact finite-torus obstruction on the actual Wilson measure, not a mass-gap theorem; gauge-invariant dynamics, continuum limit, mass gap and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
