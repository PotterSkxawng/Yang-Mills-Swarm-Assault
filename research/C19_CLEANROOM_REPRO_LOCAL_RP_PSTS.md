# Clean-room reproducibility of the local reflection-positive spatial-coupling separator for the tuned-box criterion

**Scope.** This note reports an independent clean-room reproducibility audit of the sharpest finite and rational statements used for the local reflection-positive (RP) / positive symmetric torus system (PSTS) tuned-box separator. It concerns an explicit anisotropic Gaussian lattice transfer family in a model class, **not** a gauge theory and **not actual 4D SU(2) Wilson theory**. All actual-Wilson targets - the tuned-box criterion `(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap, `(H2)` and the Clay problem - remain **OPEN**; nothing here promotes an actual-Wilson row.

## What is line-locked

For a sequence of normalized finite-dimensional transfer operators `R_{N,T}` with simple top eigenvalue `1`, set `X_{N,T} = log Tr R_{N,T}^T` and `c = 1/8192 = 2^{-13}`. The tuned-box criterion is

`(B_tun): exists t0 > 0 exists N0 forall N >= N0 exists T0 in Z : 3 <= T0 <= N t0 and X_{N,T0} <= c`.

The separator is the anisotropic 4D Gaussian local transfer family: a nearest-neighbour action with temporal coupling `N^2/2` and O(1) spatial gradient and mass terms of strength `1/2` in all three spatial directions. Its transfer kernel is symmetric, entrywise strictly positive, reflection-positive, has a simple Perron vacuum, and its exact Fock-space trace is `X_{N,T} = sum_k -log(1 - exp(-T omega_k))` with `cosh omega_k = 1 + q_k/(2N^2)`, `q_k = 1 + 4 sum_i sin^2(k_i/2) in [1,13]`. The physical edge gap is `N omega_0 in [1/2, 1]`.

## Independent results

1. **Dependency integrity:** 12 pinned source files re-hashed (SHA-256 and byte counts); 23 line-locked anchors verified at exact line numbers; the frozen campaign opening ledger matches its declared SHA-256.
2. **Seed reproducibility:** the committed deterministic checker reruns with exit code 0 and stdout byte-identical to its committed transcript (`SUMMARY 49 PASS / 0 FAIL`).
3. **Independent exact rational re-derivation:** `c = 1/8192`; `delta = e^c - 1 = 1.2207776338377108e-4` in an exact rational Taylor bracket of width below `1e-40`; `a_* = log(1/delta) in (9.010852311502157, 9.010852311502158)`; exact kernel algebra and Mehler-ratio residual below `1e-50`; rational cosine enclosures proving `1/(2N) <= omega_0 <= omega_k <= 4/N` and `N omega_0 in [1/2, 1]`; exact Fock trace identities; floating decimal samples matching the published trace table and an exhaustive 18-case finite scan with minimum `X = 37.640820 > c`.
4. **Failure of `(B_tun)`:** Case A (`3 <= T <= N/8`) gives `X >= 216 log 2 > 108 > c` using the exact Taylor certificate `exp(1/2) < 2`; Case B (`N/8 < T <= N t0`) gives `X > (N/4)^3 q(t0)` with `q(t0) = -log(1 - e^{-4 t0}) > 0`, which diverges for every fixed `t0 > 0`.
5. **Not a PSTS:** the family fails PSTS axiom (P1). At `N = 2` the integer matrix `M = 2Q` has `det M(3,3,3,4) = 404466317` and `det M(4,3,3,3) = det M(3,4,3,3) = 803832171` modulo `1000000007`, and the two non-cubic determinants differ modulo a second prime `998244353` as well, while the pure spatial swap agrees. Since `Z = (2 pi)^{V/2} / sqrt(det Q)`, the partition function changes under time-space exchange.
6. **Certified erratum:** the printed bound `q(1) = -log(1 - e^{-4}) > 1/2` is false: exact rational series bounds place `q(1) in (0.01848, 0.01849)`. The correct certified bound is `q(1) > e^{-4} > 1/100` (from `e^4 < 100`), so the `N = 100` Case-B lower bound is `156.25`, not `7812.5`, and `(N/4)^3 / 100 >= 1/800 > c` for every `N >= 2`. The failure theorem is unchanged. A labeling erratum also records that the modular witness computes `det(2Q)`, not `det(Q)`.
7. **Corruption controls:** ten checker self-injections (constant, Taylor bracket, trace formula, omega bound, determinant witness, `q(1)` bound, pin hash, anchor, campaign row, claim label) and two sandboxed mutations of the seed checker (kernel coefficient and temporal coupling) are all detected by the expected failing check IDs; no pinned file was modified.

## Interpretation and limits

The audit confirms, at exact finite/rational scope, that an anisotropic local reflection-positive Gaussian family with genuine nearest-neighbour spatial coupling in all three spatial directions, uniform positive physical gap at least `1/2`, and unique vacuum fails the tuned-box criterion for every `t0 > 0`. Because this family violates the PSTS permutation axiom (P1), it separates the spatial-coupling branch only and is not a PSTS separator. It is not a gauge theory and not actual 4D SU(2) Wilson; the actual-Wilson tuned-box criterion and all Clay-level targets remain **OPEN**. All reproducibility files are deterministic, pure standard-library, network-free and tiny.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
