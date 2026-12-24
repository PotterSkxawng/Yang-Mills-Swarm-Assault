# Independent clean-room rerun of the K=210/K=238 toron Ritz certificates and the 1027/1028 phase boundary

**Date:** 2026-12-24

**Labels:** `PROVED` (certified computation, reduced constant-mode torus model), `PROVED` (exact rational arithmetic, constrained restricted-flat class), `OPEN` (actual 4D SU(2) Wilson). All statements below concern the reduced constant-mode SO(3)-invariant torus model or the specified finite constrained class unless explicitly labeled. Actual 4D SU(2) Wilson Yang-Mills, its tuned-box threshold, and the mass gap remain `OPEN`.

## 1. Verdict card

1. **`PROVED` (certified computation, reduced model) - clean-room independent rerun of the K=210 degree-4 Ritz tower at a=1, beta=1.** A fresh implementation (different Wishart moment algorithm, fresh matrix engine, fresh S3 block decomposition, fresh exact integer symmetric inertia, fresh rational exponential bounds) reproduces the exact integer Rayleigh-Ritz matrices entrywise (zero difference against the earlier certificate matrices) and certifies all 210 generalized eigenvalue upper bounds. The certified trace-to-delta ratios are
   - `B_lb/delta_ub = 680.315562` at `X = 10001/10000`, `log(B_lb/delta_ub) = 6.522557`,
   - exact rational proof of `B_lb > delta_ub * exp(6.5225)`,
   - exact rational proof of `B_lb > delta_ub` for all `beta >= 883/10000` in the local-chart constant-mode model, with certified ratio table `680.315562, 1.165993, 1.075466, 1.032127, 1.010872, 1.002394`, and `0.989567 < 1` at `beta = 11/125` (a failed lower-bound test there, not a certified failure).
2. **`PROVED` (certified computation, reduced model) - clean-room rerun of the K=210 even plus K=238 full tower at a=6/5, beta=1.** With exact rational Sylvester inertia certifying all 210 even bounds and all 28 odd `det(V) P(G)` bounds (degree of `P` at most 2), the rerun obtains
   - `B210_lb/delta_ub = 671.584914` (slightly sharper than the earlier 671.583488 because the new rational brackets use denominator `10^7` instead of `10^6`),
   - `B238_lb/delta_ub = 684.829256` (slightly sharper than 684.827802),
   - exact threshold pattern: `B210 > delta e^6.509` True, `B210 > delta e^6.52` False, `B210 > delta e^6.528` False; `B238 > delta e^6.509` True, `B238 > delta e^6.52` True, `B238 > delta e^6.528` True.
   The odd-sector ground eigenvalue `6.987485897` contributes `exp(-lambda_0)/delta = 7.563745`, independently confirming the erratum that a previously printed float reference 677.3 omitted this odd ground contribution and that the correct float value is 684.82936.
3. **`PROVED` (exact rational arithmetic) - the constrained 1027/1028 transition.** Exact Taylor and alternating-log bounds certify `1027 < q = 1/(exp(2/2055)-1) < 1028` and, for `D(n+1) = 15 log(1+1/n)`,
   - `n=1026` fails `E` with margin `+1.422282e-05`,
   - `n=1027` fails `E` with razor margin `+1.152297e-09`,
   - `n=1028` holds `E` with margin `-1.419286e-05`.
   Cyclic groups realize the required layers; this is an exact statement in the constrained restricted-flat class only and does not imply an actual-Wilson threshold.
4. **Reproducibility.** A runnable manifest, exact dependency list, isolated fresh-directory rerun, read-only cross-check against the earlier certificates, and corruption tests are included. The isolated rerun passes 45 checks with 0 failures using Python 3 standard library only and reads no seed files or pickles at rerun time.
5. **`OPEN`.** Actual 4D SU(2) Wilson `(B^circ)/(B_tun)/E`, the compact-quotient analytic transfer below the certified local-chart range, nonperturbative one-loop determinants, and the mass gap remain `OPEN`.

## 2. What was independently re-derived

### 2.1 Moment engine

For a 3x3 matrix `V` of i.i.d. standard normal entries and `G = V V^T`, the rerun computes every Gaussian moment from the column expansion

`G_ij = sum_{l=1}^3 V_il V_jl`

by enumerating labeled column assignments and applying the exact one-dimensional Wick weights `(n-1)!!` in each column and row. Multinomial multiplicities are included. This is independent of the Stein/Wishart recursion used in the earlier engines. The implementation matches direct `3^deg` labeled enumeration on every one of the 210 monomials of degree at most 4, and matches known values `E[G00]=3`, `E[G00^2]=15`, `E[G00^4]=945`, `E[G00 G11]=9`, `E[G01^2]=3`.

### 2.2 Exact Rayleigh-Ritz matrices and S3 blocks

The Hamiltonian is `H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V)` with `W(V) = e_2(G) = sum_{i<j}(G_ii G_jj - G_ij^2)`. Trial functions are `P(G) exp(-a Tr G)` in the even sector and `det(V) P(G) exp(-a Tr G)` in the odd sector. The gradient auxiliary matrix is `M = q dP/dG - p P I` for `a = p/q`; the exact bilinear matrices are built from the Dirichlet form `4 Tr(M_P M_Q G)` in the even sector and from the odd-sector expansion `|grad(det(V) P e^{-a Tr G})|^2` for the odd sector.

For the degree-4 space (`K = C(10,4) = 210`), the rerun constructs S3 permutation projectors for trivial, sign and the two standard-copy blocks of dimensions `(51, 21, 69, 69)`, verifies the exact projector identities `M_a M_b = 6 delta_ab M_a` on all 210 basis vectors, and restricts the integer forms to the four blocks. At `a=1, beta=1`, `DS = 8^10` and `DH = 4*8^10`; at `a=6/5, beta=1`, `DS = 48^10` and `DH = 100*48^10`.

### 2.3 Exact certification and rational bounds

Floating Jacobi eigenvalues only propose rational thresholds `mu = floor(val*10^7)/10^7 + 2/10^7`. Every threshold is certified by exact integer symmetric inertia of `A(mu) = 10^7 DS H - num DH S` with `n_-(A(mu)) >= cumulative target`, so `mu` is an exact upper bound for the corresponding Ritz eigenvalue. Positive definiteness of each restricted `S` block is also checked by exact inertia. All certified bounds are within `2.0e-7` of the independent floating spectra.

Lower bounds for exponentials use the odd alternating Taylor partial sum at 101 terms after exact halving into `z <= 1`, followed by exact integer fixed-point squaring with floor at every step. The rational delta bracket is `122077/10^9 < delta_lo < delta_ub < 122078/10^9`, with interval width `8.0e-32`. All inequalities `B_lb > delta_ub * exp(T)` are checked in rational arithmetic against a positive Taylor lower bound for `exp(T)`; no floating point enters a certified inequality.

## 3. Key constants and checks

| quantity | value | status |
|---|---:|---|
| K=210, a=1, beta=1, `B_lb/delta_ub` (X=10001/10000) | 680.315562 | certified |
| K=210, a=1, beta=1, `log(B_lb/delta_ub)` | 6.522557 | certified > 6.5225 |
| K=210, a=1, beta>=883/10000, ratio | 1.002394 | certified > 1 |
| K=210, a=6/5, `B210_lb/delta_ub` | 671.584914 | certified |
| K=238, a=6/5, `B238_lb/delta_ub` | 684.829256 | certified |
| odd O28 ground eigenvalue | 6.987485897 | certified |
| odd ground contribution `exp(-lambda_0)/delta` | 7.563745 | float check |
| `q = 1/(exp(2/2055)-1)` | in `(1027, 1028)` | exact rationals |
| `D(1028) - 2/137` | `+1.152297e-09` | exact rationals |
| `D(1029) - 2/137` | `-1.419286e-05` | exact rationals |
| `U_1loop(1/2,1/2,1/2)` | 2.066494150942 | float Ewald check |
| `Omega_nz = sqrt(3) pi - U_1loop` | 3.3749039418 | float check |
| triple-chart density bound `(2/pi)^6 = 64/pi^6` | 0.066570 | exact trig check |

Additional inherited-constant checks reproduce the exact delta bracket, the quartic identity `W(V) = ((Tr G)^2 - Tr G^2)/2` on integer matrices, `V_nz <= 0` on a `5^3` fundamental-cell grid, the boundary corner `V_nz = -Omega_nz`, the exact lift curvature factor `5`, and the triple-chart density lower bound.

## 4. Clean-room protocol, manifest, and dependency list

- `clean_engine.py` contains the independent moment engine, exact even/odd matrix builders, floating generalized eigensolver, exact integer symmetric inertia, exact Fraction reference inertia, S3 block decomposition, and block restriction.
- `clean_certify.py` contains exact rational delta/exp/log bounds, block certification, threshold checks, and corruption-test helpers.
- `rerun.py --out OUT` runs stages S0-S5 and writes `rerun.log`, `results.json`, `certificates.json`. It reads no files and imports only Python standard-library modules.
- `run_clean_rerun.py` copies only `clean_engine.py`, `clean_certify.py`, and `rerun.py` to a fresh temporary directory, clears `PYTHONPATH`, sets `PYTHONHASHSEED=0`, runs `python3 rerun.py --out out`, and collects the outputs plus a receipt.
- `compare_seed.py` is a separate optional read-only cross-check against the earlier certificates (exact matrix comparison, bound comparison, ratio table, threshold pattern, phase-boundary margins). It is not imported or executed by the clean rerun.
- `build_manifest.py` writes `manifest.json` and `DEPENDENCIES.md` with source/output SHA-256 hashes, exact standard-library module list, commands, runtimes, and a read-only reference-artifact hash list.
- `manifest.json` is the runnable manifest: it records every command, file hash, output hash, and timing; `DEPENDENCIES.md` is the human-readable exact dependency list.
- Third-party dependencies: none. Core standard-library modules: `argparse, fractions, functools, itertools, json, math, os, platform, sys, time`. Tooling adds `ast, datetime, hashlib, pickle, re, shutil, subprocess, tempfile`.

### 4.1 Corruption tests

The rerun includes and passes these negative controls:

1. Exact integer inertia agrees with independent exact `Fraction` elimination on 56 deterministic pseudo-random symmetric matrices (sizes 1 through 7, including forced zero diagonals).
2. Lowering the first certified triv threshold by `100/10^7` makes exact inertia change from `nneg = 1` to `nneg = 0`, so the tampered certificate is rejected.
3. Negating a pencil swaps negative and positive inertia counts exactly (`(1,50,0)` to `(50,1,0)`).
4. The threshold checker accepts the real bound `B_lb > delta_ub exp(6.5225)` and rejects both a larger threshold `6.53` and a halved `B_lb`; the exact delta-bracket checker rejects a tampered endpoint `122079/10^9`.

## 5. Cross-check against earlier certificates

The separate read-only cross-check records all checks passing:

- Exact integer matrices `S, H` at K=210, a=1, beta=1 match the earlier stored matrices with maximum absolute difference `0`; `DS` and `DH` match.
- All 210 certified K=210, a=1 bounds match the earlier certificate list within `1.0e-7`.
- K=210/K=238 a=6/5 ratios match the earlier reported ratios within `0.05` (the rerun values are slightly sharper because of the finer `10^7` brackets).
- The exact K=210/K=238 threshold truth pattern matches the earlier log line by line.
- The all-beta ratio table matches the earlier log to within `4.5e-07`.
- The 1027/1028 margins match the earlier report values (`1.152297e-09`, `-1.419286e-05`).
- `U_1loop`, `Omega_nz`, and the exact delta bracket match the earlier published constants.

## 6. Scope and non-implications

Everything certified above is a statement about the reduced constant-mode SO(3)-invariant torus model (with exact rational arithmetic for the Ritz eigenvalue upper bounds and the trace/exponential inequalities), or about the constrained restricted-flat finite-group phase boundary. None of it is a proof or disproof of an actual 4D SU(2) Wilson statement. In particular:

- the `(B^circ)` failure for `beta >= 883/10000` is in the local-chart constant-mode model; transfer to the compact quotient below that range remains a proof sketch with gaps;
- the K=210/K=238 thresholds constrain any bounded SO(3)-invariant added potential of oscillation below the certified allowance in the reduced model; they do not produce or rule out an actual-Wilson `(B_tun)` or mass-gap proof;
- the 1027/1028 transition is an exact statement in the constrained restricted-flat class and carries no direct implication for actual Wilson theory.

Actual 4D SU(2) Wilson Yang-Mills remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
