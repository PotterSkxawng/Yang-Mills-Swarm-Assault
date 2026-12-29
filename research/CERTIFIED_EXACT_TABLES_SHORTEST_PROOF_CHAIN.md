# Certified exact bundle/cut tables, interval constants, finite proof-calculus testbed, and corruption controls for the canonical shortest proof DAG

## Summary

An independent, hermetic, pure standard-library certificate reproduces and proves complete the canonical 41-node, 16-rule AND-OR proof DAG for the shortest actual-Wilson proof chain and its consumer frontier. It also recomputes every inherited constant in outward-rounded exact-rational intervals (including the exact exponential-envelope constants and the beta=1 Bessel kill-test table), exhaustively validates the underlying monotone bundle/cut duality and Horn absorption on finite models, and kills 16/16 deterministic corruption mutants. Every actual four-dimensional SU(2) Wilson leaf remains open; nothing here is a Wilson theorem, counterexample, or mass-gap proof.

## 1. Canonical graph: exact bundle and cut tables

The canonical DAG has 41 nodes: 29 open leaves, 2 base nodes (an imported printed Balaban package and a constructible UV-feasibility node), and 10 derived-only nodes. The leaf `E_HYP` is both an open leaf and the conclusion of a one-way rule from `E_PLUS`. The graph has 16 rules and is acyclic.

| target | minimal bundles | bundle sizes | minimal cuts | cut size multiset |
|---|---:|---|---:|---|
| `OS_BASE` | 1 | [5] | 5 | 1:5 |
| `E_PLUS` | 6 | [1,1,1,1,3,5] | 15 | 6:15 |
| `GAP_SEED` | 6 | [6,6,6,6,8,10] | 20 | 1:5, 6:15 |
| `GAP_H2` | 1 | [4] | 4 | 1:4 |
| `BRIDGE_H2` | 1 | [11] | 11 | 1:11 |
| `WIGHTMAN_SCALAR` | 7 | [7,7,7,7,7,9,11] | 21 | 1:6, 7:15 |
| `WIGHTMAN_ALL` | 7 | [11,11,11,11,11,13,15] | 25 | 1:10, 7:15 |

Every bundle is verified sufficient and deletion-minimal; every cut is verified blocking and inclusion-minimal. Completeness is proved by exact dualization (the minimal bundles of each target are exactly the minimal hitting sets of its minimal cuts). A second, independent bit-parallel truth-table engine verifies that derivability equals the bundle disjunction on all 9,050,160 leaf subsets across the seven targets (the largest target has 23 relevant leaves, i.e. 2^23 assignments).

Exact shortest-bundle structure:
- `OS_BASE`: unique `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`.
- `GAP_SEED` has four tied shortest size-6 bundles: the OS five plus one of `E_SEED`, `CB0`, `CB1`, `UPT`. The bare `E_HYP` leaf is not usable on this route because the rule `E_PLUS -> E_HYP` is one-way.
- `WIGHTMAN_SCALAR` has five tied shortest size-7 bundles: the OS five plus `I2` plus one of `E_HYP`, `E_SEED`, `CB0`, `CB1`, `UPT`.
- `WIGHTMAN_ALL` has five tied shortest size-11 bundles: the OS five, `I2`, the four frame/sharp-time leaves (`AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`), and one of `E_HYP`, `E_SEED`, `CB0`, `CB1`, `UPT`. The statement-locked frontier containing `E_HYP` is one of these five; naming only `E_SEED` is a valid but non-unique shorthand.
- `GAP_H2` is the unique OS-independent bundle `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `BRIDGE_H2` is the unique 11-leaf bundle formed by the OS five, those four, and `{FB, RB}`.

## 2. Certified exact-rational intervals

All interval endpoints are exact fractions rounded outward at scale 10^-70 after every elementary operation; transcendental bounds use Taylor, atanh, or alternating series with explicit remainder bounds. No floating-point arithmetic enters any decision.

- Printed Wall-I constants: `C* = 1708/25`, `q* = 3416/3425`, `1-q* = 9/3425`, `log(3425/3416) = 0.002631195787865...`, and `3/274 + 1/274 = 2/137`.
- Exact rational-majorant constant: `C_opt = 68.1822091741044...` as an exact fraction with 1449-digit numerator and 1447-digit denominator, bracketed by `681822091741/10^10 < C_opt < 681822091742/10^10`; `C_new = 426149/6250`; `q_opt < q_new < q* < 1`; gap-rate ordering `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`.
- Exact exponential envelope recomputed independently: `C_exp(2/137) = 68.004180688439417...`, `q_exp = 0.992761761875027...`, `-log q_exp = 0.007264561269590... > 363/50000`, with `C_exp < C_opt`; the threshold `s_opt_exp` is bracketed between `1469226812432777/10^17` and `1469226812432778/10^17`.
- Wall-I torus/dyadic bounds: `delta_10^max = 9.8926626483e-4 > 1/8192 > delta_11^max = 6.6861e-5`; `1/35072 < 1/8192 < 13/5000 < x_W1 < sigma_W1`; `x_W1 = 0.002711571818314235` brackets the root of `Phi_*(x) = 2/137` to within ±1e-15 with positive residual below 2e-18; `Phi_*(13/5000) = 0.013389842534680054... < 2/137`, and the inherited rational `4510755686051960411795948830/315434892055266535668205698961 = 0.01430011644...` is a valid loose upper bound above `Phi_*(13/5000)` and below `2/137`; `sigma_W1` agrees with `e^{x_W1}-1` to within 1e-15.
- Wall-II, UV, C14, and DS1 cards: pi and e enclosures; `c_G = 11/(3 pi^2)` in `(0.37151, 0.37152)`; `c_* = 17/(3 pi^4)` in `(0.05817, 0.05818)`; Borel brackets; `m* <= 8/(625 e^2)` in `(0.0017322, 0.0017323)`; `m*_imp <= 1/(32 e^2)` in `(0.0042292, 0.0042293)`; ratio `625/256`; `R1(1/7) = 15/49`, `R2(1/7) = 15/64`; UV witness `45/686 <= 15/49`, failure `45/686 > 201/10000`, and two-bound counterexample `180/637 > 15/64`; `varpi` ceiling equality iff `C_A <= 2` and `Gamma = 1`; inert budget `15*(128/137) - 14 = 2/137`; C14 staircase `kappa in [n, n+1)`; density-floor inequality for n = 1..29; `142 = 1+21+120`; `780 = 20+360+400`; DS1 threshold witness.
- Beta=1 kill-test table: `c = 1/8192`, `delta = e^c - 1 = 0.000122077763383771...`; `I_1(1)` in `(0.565159103992, 0.565159103993)`; `r1 = 0.240193723870089...`, `r2 = 0.039225104519641...`, `r3 = 0.004843096752243...` with `r3 < r2 < r1 < 1`; `S1 = 4.423925317...`, `S2 = 1.558870650...`, `S3 = 1.126231900...`; `A_1 > delta`, `A_2` in `(0.140, 0.141) delta`, `A_3` in `(5.3e-5, 6e-5) delta`; `Q1` in `(1.136, 1.137)`, `e^{-6} Q1 > delta`, and `e^{-12} Q2` in `(1.19e-6, 1.195e-6)`.
- Finite exact attainment testbed for the two-sided class extremum: over three rational spectra and T = 1, 2, 3, enumerating all corner positive diagonal operators with `m I <= K <= M I` shows the operator `K_*` (M on the top state, m on the complement) attains the exact minimum of `X_T`.

## 3. Finite proof-calculus testbed

- All 168 monotone Boolean functions on four variables (Dedekind number M(4) = 168) were enumerated from truth tables. For every function the minimal true sets are an antichain; the dual involution `B = MHS(MHS(B))` holds; bundle/cut equivalence holds on all 16 subsets; recursive minimal hitting sets equal brute-force minimal blockers; and the actual AND-OR graph engine reproduces bundle enumeration, closure semantics, and cuts on all 167 nonempty antichains across all 16 subsets.
- All 232 definite Horn systems of at most two rules on three atoms were tested on all 8 initial sets: closure is idempotent; adding any synthesis rule (at least one premise outside the current closure) leaves the closure unchanged in 20,487 single-rule tests and 16,224 pair-rule tests, with zero violations; negative controls adding a rule whose premises lie inside the closure and whose head lies outside it strictly grow the closure in all 3,018 cases.
- Arithmetic scope witnesses: a one-sided versus two-sided defect example (`D = -1`) satisfies the one-sided threshold `2/137` but fails the two-sided absolute-value threshold; the constant-family threshold is `15*(2/2055) = 2/137`.

## 4. Corruption controls and reproducibility

Sixteen deterministic mutants were injected: leaf substitution, a reversed cyclic edge, a deleted rule, an under-cut, an over-cut, a mutated rational constant, a corrupted logarithm bound, a flipped dyadic inequality, swapped Bessel interval endpoints, a shifted root bracket, a tampered dual family, a Horn negative-control hypothesis violation, a missing-leaf DNF, a base-only leak rule, a mutated exponential-envelope constant, and a mutated q above 1. Every mutant was killed (16/16, zero escapes).

The canonical table digest is stable across in-process rebuilds (`945aaf811c00cfc4ea93147af6ada9d9857c382ef75138ecc590ca5b0d09d54d`), and the full log is byte-identical across two independent runs (`7b5b5cd86bb1c28ba4b18be88129a1860029f61427ef1b535d2c6010f86fbd7f`). Result: 74 checks passed, 0 failed, pure standard library, deterministic, hermetic.

## 5. Scope

This work certifies finite graph algebra, exact rational/interval arithmetic, finite proof-calculus models, and corruption controls. Every actual four-dimensional SU(2) Wilson leaf remains open, and no Clay theorem is proved or claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
