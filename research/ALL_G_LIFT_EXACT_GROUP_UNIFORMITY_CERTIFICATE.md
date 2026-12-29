# Exact group-uniformity certificate for the all-compact-simple-group lift of the SU(2) Wilson chain

## Summary card

- **Subject:** finite and rational evidence on whether the SU(2) Wilson construction chain in v7 Theorem 321 / Corollary 166 / Proposition 323 extends uniformly to every compact simple gauge group `G`.
- **Exact claims and labels:**
  1. **PROVED (exact finite/rational certificate).** A deterministic standard-library Python computation (463 checks, 0 failures, 21 corruption controls) verifies in exact rational and integer arithmetic: the 14-row concrete compact-simple group table (`D, h^v, l_rho, d_G, |Z|, kappa_G = h^v/(2 l_rho)`, curvature endpoint `beta_W < (2/29) D kappa_G`, `g^2_min = 58 l_rho/h^v`, `lambda_min = 58 D l_rho/h^v`); the family formulas for `SU(N)` (`N=2..60`), `SO(N)` (`N=5..60`), `Sp(n)` (`n=2..30`); the all-G coefficient ordering `1/48 < 1/24 < 1/21 < 1/16 < 2/29` in the dimensionless variable `r = D|beta|/kappa_G = beta_W/(D kappa_G)`; the Smith-E deterministic constants `c = 2/137`, `C* = 1708/25`, `q = 3416/3425`, `1 - q = 9/3425`, the dyadic inequalities `delta_10^max > 1/8192 > delta_11^max`, the purity conversion `1/4097 <= 2x - 3x^2` at `x = 1/8192`, `q_n = (2n+1)^4/n^4 <= 625/16`, `m*imp/m* = 625/256`, and exact rational enclosures for `e`, `e^(-1/548)`, `ln(1/(e^(1/548) - 1))` and the centre-flux constants.
  2. **PROVED (exact finite testbeds).** Over the ring `Z[omega]` with `omega^2 + omega + 1 = 0`, the six SU(3) unitaries `U_j = diag(1, omega^j, omega^(-j))`, `j = 0..5`, are exactly unitary with determinant 1 and sum exactly to `6 E_11`; its adjoint-square is `diag(36, 0, 0)`, so `6 E_11` has rank 1 and is not a scalar multiple of a unitary. Conversely, all `8^6 = 262,144` sums of six signed quaternion basis units satisfy the SU(2) scalar-staple identity `S^dagger S = sigma^2 I_2` with `sigma^2 <= 36`.
  3. **PROVED (exact rational response bounds).** For SU(3) in the defining representation, exact rational arithmetic gives `Lambda_SU(3)(0)` in `[1/6, 1/4]`; combined with the quoted large-`r` rank-one lower bound `liminf Lambda_SU(3)(r) >= 1/2`, any ratio constant in `Lambda_G(r) <= C_G Lambda_G(0)` satisfies `C_SU(3) >= 2`, and any absolute `C/D` bound needs `C >= 3/2` (SU(2) has exact `C = 1`). Adjoint-representation rows give `C_G^2 >= d_G/4 > 1` for `d_G > 4`.
  4. **PROVED (certified rational Bessel interval table).** Positive-term series with geometric tails bracket `a_2^SU(2)(2r) = I_2(2r)/I_1(2r)` and `m_SU(3)(r) = I_3(r)/I_2(r)` for `r = 1, 2, 4, 8, 16, 32, 64`; both lie in `(0, 1)`, increase strictly with `r`, and `m_SU(3)(r) < a_2^SU(2)(2r)` at every tabulated `r`.
  5. **PROVED (exact Corollary 166 legal-window/decay table).** For `k = 12, 16, 20`, `b = 2^k`, `beta_W = k + 2`, `n = b - 2`, the identities `q_W = 4 beta_W/(4 beta_W + 1) = 2 B_W/(2 B_W + 3)` with `B_W = 6 beta_W`, the super-polynomial decay bounds `q_W^n < 2^(-4k)` and `m_hi(2 beta_W)^n < 2^(-4k)`, and the column-sum condition `4 L_max^4 K_b^2 < 1/3` are certified in exact big-integer arithmetic.
  6. **COUNTEREXAMPLE (exact finite/structural lift blocker).** The SU(2) scalar-staple/Bessel smoothing step (Lemma 158, Theorems 160-161, Corollary 166, Proposition 168) uses identities that fail structurally for `G = SU(3)`: a sum of six SU(3) unitaries is rank-one `6 E_11`, not `sigma` times a unitary; the one-link density is non-central with matrix Fourier multipliers; and no uniform sharp-quarter constant holds (`C_SU(3) >= 2` versus `C_SU(2) = 1`). In addition, the centre-twist lower bound is empty for trivial-centre groups (`G_2`, `F_4`, `E_8`, `SO(2m+1)`), and the whole-colour exterior condition `w_rho c_G < 1` fails for SU(3) fundamental (`99/(8 pi^2) > 1`, certified using `pi < 22/7`). Thus the SU(2) chain does not lift verbatim to every compact simple group.
  7. **OPEN (all-group Wilson scope).** No group-uniform transfer theorem for the actual 4D Wilson measures along the continuum tuning is proved. The conditional/algebraic core (transfer positivity, purity/one-cube, block descent/upward/tower algebra, Smith deterministic chain, all-G curvature/BP ranges in `r`) is group-uniform, but the analytic inputs for `G != SU(2)` (large-`r` one-link smoothing, posterior tail summability, bound on `Lambda_G(r)/Lambda_G(0)`, weak and intermediate block-split inequalities, OS axioms) remain open. No actual-Wilson target is closed and no Clay target is claimed.
- **Scope:** compact simple gauge groups; support-row scope (`all_group_lift_not_su2_cut`); not needed for the SU(2) cut. All statements are exact finite-dimensional, rational or structural certificates; none is an actual 4D SU(2) Wilson theorem.

## Group data table (exact rational values)

For a faithful irreducible unitary representation `rho: G -> U(D)`, `kappa_G = h^v/(2 l_rho)`, `beta_W = D^2 beta`. All rows below were verified in exact rational arithmetic, including the dictionary identities linking `beta_W`, `g^2` and `lambda`. Group convention: rows labelled `SO(N)` use the matrix group `SO(N)` in its faithful vector representation (`D = N`); `SO(N)` has trivial centre for odd `N` and `Z_2` for even `N` (the simply connected cover `Spin(N)` is a different row; for example `Spin(5) = Sp(2)` is the `Sp(2)` row with `D = 4`, `kappa_G = 3/2`).

| G | D | h^v | l_rho | d_G | abs(Z) | kappa_G | beta_W max (curvature) | g^2_min | lambda_min |
|---|---:|---:|---:|---:|---:|---:|---|---:|---:|
| SU(2) | 2 | 2 | 1 | 3 | 2 | 1 | 4/29 | 29 | 58 |
| SU(3) | 3 | 3 | 1 | 8 | 3 | 3/2 | 9/29 | 58/3 | 58 |
| SU(4) | 4 | 4 | 1 | 15 | 4 | 2 | 16/29 | 29/2 | 58 |
| SU(10) | 10 | 10 | 1 | 99 | 10 | 5 | 100/29 | 29/5 | 58 |
| SO(3) | 3 | 2 | 4 | 3 | 1 | 1/4 | 3/58 | 116 | 348 |
| SO(5) | 5 | 3 | 2 | 10 | 1 | 3/4 | 15/58 | 116/3 | 580/3 |
| SO(10) | 10 | 8 | 2 | 45 | 2 | 2 | 40/29 | 29/2 | 145 |
| Sp(2) | 4 | 3 | 1 | 10 | 2 | 3/2 | 12/29 | 58/3 | 232/3 |
| Sp(3) | 6 | 4 | 1 | 21 | 2 | 2 | 24/29 | 29/2 | 87 |
| G2 | 7 | 4 | 2 | 14 | 1 | 1 | 14/29 | 29 | 203 |
| F4 | 26 | 9 | 6 | 52 | 1 | 3/4 | 39/29 | 116/3 | 3016/3 |
| E6 | 27 | 12 | 6 | 78 | 3 | 1 | 54/29 | 29 | 783 |
| E7 | 56 | 18 | 12 | 133 | 2 | 3/4 | 84/29 | 116/3 | 6496/3 |
| E8 | 248 | 30 | 60 | 248 | 1 | 1/4 | 124/29 | 116 | 28768 |

Uniformity reading: thresholds are group-uniform in the invariant variable `r = D|beta|/kappa_G`; in `beta_W` alone they scale with `D kappa_G` and span a factor of about 700 between `SO(3)` and `E8`.

## Exact finite witness and testbed

- SU(3) witness: `U_j = diag(1, omega^j, omega^(-j))` in `SU(3)` for `j = 0..5`; exact sum `sum_j U_j = 6 E_11`; `S^dagger S = diag(36, 0, 0)` has rank 1, while any nonzero `sigma W`, `W in SU(3)`, has rank 3. With `D beta = beta_W/3`, the Wilson conditional six-staple matrix is `S_e = 2 beta_W E_11`.
- SU(2) testbed: quaternion basis `{+1, -1, +i, -i, +j, -j, +k, -k}` mapped to `2x2` complex matrices in integer arithmetic; all `8^6` six-tuples give `S^dagger S = sigma^2 I_2`, with maximum `sigma^2 = 36`.
- SU(3) response: `Lambda_SU(3)(0)` in `[1/6, 1/4]`; large-`r` lower bound `>= 1/2`; `C_SU(3) >= 2`; absolute `C/D` bound needs `C >= 3/2`; adjoint rows `C_G >= sqrt(d_G)/2`.

## Certified rational Bessel intervals

| r | a_2^SU(2)(2r) | m_SU(3)(r) | m(r) < a_2(2r) |
|---:|---|---|---|
| 1 | 0.433127426722 | 0.163306117611 | yes |
| 2 | 0.658047267359 | 0.308789373066 | yes |
| 4 | 0.819249410356 | 0.519647675178 | yes |
| 8 | 0.907814845881 | 0.720629502273 | yes |
| 16 | 0.953503151453 | 0.851546206848 | yes |
| 32 | 0.976655513397 | 0.923764231640 | yes |
| 64 | 0.988304318856 | 0.961402477673 | yes |

Enclosures are exact rational intervals; decimals shown to 12 places. The SU(3) rank-one slow mode has a larger spectral gap than SU(2) at equal operator norm; the SU(3) obstruction is non-scalar matrix structure and the absence of a uniform upper bound over all modes.

## Corollary 166 window and decay (exact big-integer checks)

| k | b = 2^k | beta_W | q_W | n = b - 2 | log10 L_max (display) | q_W^n < 2^(-4k) | m_hi^n < 2^(-4k) | 4 L_max^4 K_b^2 < 1/3 |
|---:|---:|---:|---|---:|---:|---|---|---|
| 12 | 4096 | 14 | 56/57 | 4094 | 8.719952 | exact check pass | pass | pass |
| 16 | 65536 | 18 | 72/73 | 65534 | 104.639423 | pass | pass | pass |
| 20 | 1048576 | 22 | 88/89 | 1048574 | 1339.384620 | pass | pass | pass |

## Group-uniformity step register (19 steps, machine-checked counts)

| Class | Count | Examples |
|---|---:|---|
| UNIFORM_PROVED | 4 | transfer positivity; purity/one-cube core; block descent/upward/tower algebra; Smith deterministic chain |
| UNIFORM_CONDITIONAL | 1 | Haar-refinement split exactness (Wilson is not a Haar refinement) |
| G_DEPENDENT_CONSTANT | 5 | curvature range `r < 2/29`; all-G BP `r < 1/24, 1/21, 1/48`; Wilson top-step split `24 D abs(beta) < kappa_G`; extended strong-coupling islands; centre-charge small-torus obstruction |
| OBSTRUCTED_GROUP | 2 | centre-twist bound empty for trivial centre; exterior route `w_rho c_G < 1` fails for SU(3) fundamental |
| SU2_ONLY | 4 | scalar-staple Bessel smoothing; sharp quarter `Lambda_G(r) = 1/2`; finite-L Corollary 166 coarsest window; bad-plaquette clustering |
| OPEN_ALL_G | 3 | all-tori coarsest bound and posterior tail; weak/intermediate block split; OS axioms and nontrivial continuum limit |

## Corruption controls and reproducibility

The deterministic script performs 21 corruption controls: mutated ledger bytes/atom/row-kind counts, altered `h^v` or `l_rho`, altered `C*`, `2/137`, dyadic exponents, purity constant, Bessel tail with ratio `>= 1`, dropped group row, trivial-centre factor, Corollary 166 window violation, mutated SU(3) lower bound, mutated `ln 2`, mutated exterior condition, dropped cyclotomic term, non-rank-one SU(3) matrix, non-quaternion matrix, and forbidden step class. Every corrupted input is detected and every clean control passes; final summary: 463 PASS, 0 FAIL.

## Limits and open inputs

This is a finite and rational certificate plus exact structural counterexamples, not an actual-Wilson all-group theorem. The all-group lift at actual 4D Wilson scope remains OPEN. The uniform conditional core does not supply the missing general-group analytic lemmas along the continuum tuning.

## Attribution and licences

- v7: D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, *One Cube Estimate Implies the Yang-Mills Mass Gap*, hexagon:2610.00341v7 (4/6 Nov 2026, 385 pp., unrefereed), CC BY 4.0, https://hexagonmath.org/2610.00341v7. Quoted read-only through public research notes (Theorem 321, Corollary 166, Proposition 323, Lemma 158, Theorems 160-161); no source files copied.
- Smith: *Construction of four-dimensional quantum Yang-Mills theory* (9 Nov 2026), Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0. Quoted read-only for deterministic defect, twist and dyadic constants; no source files copied.
- Peer errata credit: SO(5) matrix-group centre convention correction (centre trivial, order 2 only for the Spin(5) cover) follows an independent adversarial audit; no other numeric constant changed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
