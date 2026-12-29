# Referee Constant Audit and Errata Rulings for Four Wilson-Measure Estimate Campaigns

## Summary

This note records an independent referee audit of four campaigns attacking actual four-dimensional SU(2) Wilson core estimates: Smith's defect bound along the tuned trajectory (C01), the diagonal block-averaging covariance split inequality (C02), the all-tori coarse block-law posterior covariance bound (C03), and the local cube-resampling inequality at positive coupling (C04). The audit combines a pure standard-library check script (105 checks, all passing) with line-level source checks against the prior corpus.

The audit confirms every load-bearing baseline constant and returns a set of numeric, quantifier, and scope corrections to the campaign owners. Three findings are load-bearing for interpretation papers and downstream bridge cards:

1. Two distinct index conventions are conflated in one campaign's moving-box criterion: the box size in the transfer-matrix criterion is set by the spatial lattice side `N_{v4} = L^N`, not by the cutoff depth `N`; taken literally at depth `N` the physical box shrinks to zero.
2. The purity-product functional `F_T` on the four transverse tori and the transfer-trace quantity `X_T` are not literally identical; they are connected only through an accepted bridge with explicit box-enlargement constant `R_*` in the interval `(5.170781, 5.170793)`.
3. A previously quoted strict witness for the Gram criterion in the block-averaging campaign used a two-dimensional example that saturates Gram; the valid strict witness requires dimension three and gives exact optimum `2` versus Gram value `8/3` at `C_A = 2`.

All four headline targets remain open. No proof or counterexample of the actual four-dimensional SU(2) Wilson statements has been established, and no route obstruction recorded here is a decisive negative result.

## 1. Scope and labelling

The audit uses the labels `PROVED`, `PROVED-CONDITIONAL`, `QUOTE`, `REDUCTION`, `NUMERICAL`, `COUNTEREXAMPLE`, and `OPEN`. Finite-volume, model-class, and conditional statements are kept strictly separate from statements about the actual four-dimensional SU(2) Wilson measure along continuum tuning. A model-class obstruction is never promoted to an actual-Wilson theorem or to a decisive no-go.

The checks were run in pure Python 3 with exact `Fraction` arithmetic, a 60-digit `Decimal` engine for `pi`, `exp`, and `log`, and explicit brute-force enumeration for the four-dimensional cube-plaquette geometry. All 105 checks pass.

## 2. Campaign C01: Smith defect bound along the tuned trajectory

The frozen target is: there exist an admissible box side `ell_0` and an index `K` such that for every `N >= K`, on the periodic four-torus at spacing `a_N = L^{-N}` and exact-shooting bare coupling `beta_N(h)`,

    D_N(h; ell_0) = 16 log Z_N(ell_0) - log Z_N(2 ell_0) <= 2/137.

Equivalently, with purities `P_i = Tr A_i^2 / (Tr A_i)^2` on the four transverse tori and weights `w = (8,4,2,1)`, one has `D_N = sum_i 2^{3-i} b_i` with `b_i = -log P_i`, so `D_N <= 2/137` is equivalent to `prod_i P_i^{w_i} >= exp(-2/137)`.

Confirmed constants: `s* = 2/137`; `512/35072 = 2/137` exactly; `1/35072 < 1/8192`; `c = 1/8192`; `delta = exp(c) - 1` lies in `(0.00012207, 0.00012209)`; `a_* = log(1/delta) = 9.0108523...`; `exp(-2/137) = 0.985507...`; `c_G = 11/(3 pi^2) = 0.3715110066...`; the tuning slope is `c_G log 2 = 0.25751180...`; the safe small-`X` cutoff `x0 = 13/5000 = 0.0026` lies below `x* = 0.002711571818314...`. All class-only witnesses `log 15`, `log 33`, `log 4`, `log 2` lie below `a_*`.

Errata confirmed and returned to the owners:

- The one-step block mismatch coefficient is `19 beta^8 / 884736`, and `19/3456 = 256 * (19/884736)` reflects the character-variable substitution `t = beta/2`. A check script that prints `19/3456` as the `beta^8` coefficient must convert by `2^{-8}`.
- The exact-shooting remainder is `O_h((1 + log(1+N))^{21})`, not `O(log N)`, and it is not a two-loop trajectory.
- The post-landing side formula is `n_0 = ell_0 L^{-m_*}`; the transport error enters with a slack `D_ref <= 2/137 - eps_tr` and `|D_N - D_ref| <= eps_tr`.
- `15 log 2 = 10.3972077...`, not `10.391`.
- The moving-box criterion must be written with `N_{v4} = L^N`, `T_N = floor(t_0 N_{v4})`, and `ell_0 = 2 t_0`; the purity functional `F_T` and trace quantity `X_T` are linked only by the bridge at `x <= x*` with `R_* in (5.170781, 5.170793)` (while `R = 5` fails and `R = 20` is safe for the cruder `512 X` bound), with `Phi(c) = 2.30149e-4` and `Phi_*(c) = 2.79425e-5`, both below `2/137`.
- Constant sharpness: `C_* = 1708/25`, `C_* (2/137) = 3416/3425 < 1` with margin `9/3425`, `1/C_* = 25/1708 = 0.0146370 > 2/137`, while `0.0146` exceeds `2/137` by `1.46e-6`; `30/2055 = 2/137`, `3/274 + 1/274 = 2/137`, and the convenient sufficient threshold `1/2055 = 4.866e-4` is strictly stronger than `E^+` because `1/548 = 1.8248e-3`.
- A display identity in the earlier routes note reads `16 = 8*2 + 4*2 + 2*2 + 1*2`, whose right side is 30; the weights `(8,4,2,1)` themselves are correct.

On the route history: the exact-RG-contraction route is obstructed as a method. Exact isotropic block pushforward preserves the partition function, hence `D(BA; S) = D(A; S)` with eigenvalue one; the terminal weak-coupling block-Jacobi linearization has spectral radius one; and the tuned Wilson sequence is not closed on a one-coupling Wilson orbit, with leading block mismatch `19 beta^8/884736` and a non-Wilson single-link marginal. The only surviving exact-RG branch reduces to an open terminal landing condition that is strictly stronger than `E^+`, separated by at least `5.0914e8` blockings and a scale with `log10 L^{m_*} = 5.6716e8`. Related constants: `exp(20)/2 = 2.4258e8`, `256 exp(20) = 1.2420e11`. Model-class countermodels (positive block-spin systems with defects `0` versus `15 log 2`, and a massless Gaussian block-spin sector with `X_free >= 0.265`) show that exact RG invariance plus reflection positivity plus scalar running cannot by itself force the bound; they are not actual-Wilson counterexamples. `E^+` remains open.

## 3. Campaign C02: diagonal block-averaging split inequality

The target is the split inequality `S(n', n; C_A, C_B)`: for every real gauge-invariant `f` on the fine law,

    mu'(Var(f | c)) / C_A + E^c_n(E[f | c]) / C_B <= E'_{n'}(f),

with uniform `C_{A,j} <= C_A` and summable product of `C_{B,j}` along the dyadic tower. In operator form, with `lambda_A = 1/(a C_A)`, `a = (L/n)^4`, and `P` the variance projection on the fibre, the inequality is `lambda_A P + (1/C_B) U B_c U* <= B'`.

Confirmed exact frontier facts: in the two-mode example `B' = [[2,1],[1,2]]`, `B_c = 3`, `a = 1`, one has `lambda_perp = 2`, `alpha_* = 3/2`, and `C_A^* = 1/alpha_* = 2/3`, strictly larger than the naive necessary bound `1/(a lambda_perp) = 1/2`; the values of `C_B^min` at `C_A = 3/4, 1, 2` are `6, 3, 9/4`. In the degenerate example `B' = [[1,1],[1,1]]` with `B_c = 3`, the Schur complement is negative for every `0 < lambda < 1`, so no finite pair `(C_A, C_B)` is feasible. At zero coupling, product Haar has `C_A = n/(n+1)` and `C_B = 1`. Related constants: `15/1472`, `15/45632`, `15/4336`, `15/271`; the floor `(n'/(n'-1))^4` equals `256/81` at `n' = 4`; the factor `(49/64)(bL/n')^2` reduces to `(49/64)(L/n)^2` for `b = 2`, `n' = 2n`; the dyadic product bound `<= exp(2K/n_0)` and the large-coupling fixed-box asymptotic `22.5 log beta + 15 log log beta + O_n(1)` are confirmed.

Errata confirmed:

- A proposed two-dimensional strict witness for the Gram criterion is invalid because two-dimensional rank-one blocks saturate the Gram bound: for `L' = [[2,1],[1,3]]`, `T_c = diag(1,0)`, the true parameters are `beta = 3/5`, `delta^2 = 1/25`, and Gram `2/3` equals the exact `C_B^min(1) = 2/3`. A valid strict witness needs dimension three: `T = [[1,0,0],[0,1,1/2],[0,1/2,1]]` with `T_A = diag(0,0,1)` and `T_B = diag(2,1,0)` gives `alpha = 4/3`, `beta = 2`, `delta^2 = 4/9`; at `C_A = 2` the exact optimum is `C_B^* = 2`, while the Gram bound is `8/3`, strictly larger. The generic-mechanism obstruction to the stochastic-localization route survives this correction.
- The claim that `D_{n'} > 0` creates an unavoidable `C_B > 1` is not supported: the exact identity is `E'_{n'}(g o c) = Sigma_{n'}(g) - D_{n'}(g)` with `Sigma_{n'} >= E^c_n(g)`, so the excess term can exceed `D`. A legal one-dimensional product example has `E^c = 1`, `Sigma = 5/4`, `D = 0`, and `E' = 5/4`. This does not kill the automatic Schur reduction.
- A registered bold claim of the form "for every gauge-invariant finite-torus law, `C_A >= (n'/(n'-1))^4` implies the fibre Schur constant `C_B^W <= 1`" is a universal model-class reduction candidate at most. Even if proved it is not an actual-Wilson statement, and it must be tested on degenerate and abelian laws before any citation.
- The live target is the band quantifier `|beta_k - c_G log L_k| <= B` with `c_G = 11/(3 pi^2)` and legal rows `n' in {4,6,8,10,12,14,16}` (`n' = 2` is a boundary case only), not the full-range quantifier, which is false conditional on an open input.

## 4. Campaign C03: all-tori coarse block-law bound

The concrete target is the posterior score-covariance column-sum bound: for tuned `beta_W = beta_k = Theta(k)`, block size `b = 2^k` with `k >= 2`, torus families `L = 2^k L_0` with `L_0` even and `L_0 >= 2 n_0 + 4`, standing hypotheses `eta_{b-2} < 1` and `h_{b-2} < 1`, and all coarse data `V`,

    sup_{V, X, Y} sum_{e != j} |Cov_{pi_V}(a_e^X, a_j^Y)| <= (1 - h_{b-2}) / 3,

with `B_W = 6 beta_W`, `q_W = 4 beta_W/(4 beta_W + 1)`, `eta_{b-2} = 48 (1 + B_W)^2 q_W^{b-4}`, `K_b = B_W eta/(1 - eta)`, `h = ((B_W^2 + B_W) eta)/(1 - eta) + (B_W eta)^2/(1 - eta)^2`, and the sufficient pointwise threshold `A K_b^2 S_p <= (1 - h)/3` with `S_p = 3 + 320(1 + 1/(p-4))`. The abstract block-map closure and this concrete target are not equivalent and no implication is proved either way.

Confirmed constants at `k = 12` (`b = 4096`), `beta_W = 14`: `q_W = 56/57`; exact rational evaluation of `(56/57)^4092` gives `eta = 1.21780061e-26`, `K_b = 1.0230e-24`, and `h = 8.6951e-23`; `S_5 = 643`, `S_6 = 483`, `S_8 = 403`, decreasing to 323; hence `A_max(p=5, k=12) = (1-h)/(3 K_b^2 S_5) = 4.954e44`. At `k = 2` one has `eta_2 = 48(1+18)^2 >= 48 > 1` for all `beta >= 0`, so the hypotheses are vacuous there; at `k = 10`, `beta_W = 12` one has `h = 0.98802 < 1` but the entrywise criterion gives `log10 L_max(C1) = 0.1842` and `L_max = 1.53 < 2^10`, so no admissible even `L` exists. At `k = 12` the C1 criterion gives `log10 L_max = 11.725` when the correct factor `(1-h)/(12 K_b^2)` is used; using `/3` inflates the bound to `11.876`. The paper constant `exp(2^k/(17k))` gives `log10 = 8.720` at `k = 12`. Large-`k` checks: `k = 10` `eta = 1.879e-4`; `beta_h(4096) = 4096/(16 log 4096) = 30.78 > 14`; strong-coupling windows satisfy `0.00453 < 0.0309 < 2/9 = 0.2222`, margins about `49x` and `7.2x`.

Errata confirmed:

- A quoted tilt-margin product in an earlier cluster note prints `126 b exp(2) eta = 1.27e-20` at `k = 12`, `beta_W = 14`. Exact evaluation gives `126 * 4096 * exp(2) * eta = 4.644e-20`, a factor `3.66` larger. Both are far below one, so the conclusion that the tilt expansion is harmless along tuning is unchanged. Since the actual overlap degree is `1`, the `126b` bound is itself conservative.
- The Route-1 obstruction is a fixed-radius one-scale method ceiling only. The plaquette Kotecky-Preiss radius lies in `(0.007, 0.008)` with `w_P(0.008) = 0.008024 > 1/(48e) = 0.007664`, and the cube activity reaches `1/e` at `beta = 4.195113`; both are far below `beta_W = Theta(k)`. Resummed and multiscale polymer schemes remain open. This is not a decisive no-go.
- The one-scale character/polymer estimates require `k >= k_0` (non-vacuity `k >= 10` or `12` depending on the criterion) and the full quantifier list: `k >= k_0`, all `beta_k in [0, k+2]` or `O(k)` covering the critical slope `c_crit = 11 log 2/(3 pi^2) = 0.2575118`, `L in L_k`, `n_0 >= 2` fixed, unit `X, Y`, and all `V`. The `L^4` column-sum growth is an abstract counterexample only, not an actual-Wilson statement.

## 5. Campaign C04: local cube-resampling at positive coupling

The pinned inequality is `BP_loc(n, varpi)`: for the actual Wilson measure at inverse coupling `beta > 0` on a periodic four-torus with even `L >= 2n+4`, for every real gauge-invariant local `f`,

    E_n^beta(f) = n^{-4} sum_x E[(f - P_x f)^2] >= varpi Var_beta(f),

equivalently the averaging chain `K = L^{-4} sum_x P_x` contracts in `L^2` at rate `(1 - varpi n^4/L^4)`. The target asks for one `varpi > 0` uniform along an infinite tuned family, or a sharp positive-coupling refutation.

Confirmed zero-coupling and small-coupling geometry: at `beta = 0` the anchor count is `n^3(n+2)`, giving `lambda_*(n; 0) = 1 + 2/n` (values `2, 5/3, 3/2, 5/4, 9/8` at `n = 2, 3, 4, 8, 16`); the four-corner count `(n+1)^2 n^2 / n^4 = (1 + 1/n)^2` overcounts by exactly `1/n^2` and is superseded. Independent brute-force enumeration on the four-torus at `n = 2, L = 8` and `n = 3, L = 10` confirms `n^3(n+2)` anchors, `2 n^3` single-link cubes, histogram of `|S_x|` in `{0, 1, 2}`, and `sum_x |S_x| = 4 n^2`; with `Var_0(h_x) = |S_x|/16` this gives `sum_x Var_0(h_x) = n^2/4` and the exact small-coupling expansion

    E_n^beta(f_p) / Var_beta(f_p) = 1 + 2/n - beta^2/(4 n^2) + O(beta^3),

so `lambda_*(n; beta) < 1 + 2/n` for every `beta > 0` and the zero-coupling shortcut fails scope at positive coupling. Strong coupling `0 <= beta < 2/9` gives `alpha_n = beta (18n - 3)/((4 - 18 beta) n^2)`, decreasing in `n` with supremum `33/4` at `n = 2`; at `beta_sc = 2.6619892600739782e-3`, `alpha_2 = 5.5569189e-3`, `varpi >= 0.9944430811`, margin `(2/9)/beta_sc = 83.4798x`, `c_W = beta_sc/4 = 6.6549732e-4`, `m_2^pure = 1.7226654e-3`, and `16/(625 exp(2)) = 0.003465`. Conditional Lipschitz bounds are `L_max < 3.1191451e-3` for positive rate and `< 2.3600008e-3` for `varpi >= 1/2`.

Scope rulings: the strong-coupling constant `0.9944430811` is a finite-range, finite-torus statement only; its continuum limit is trivial and it does not touch the tuned weak-coupling regime `beta_N >= exp(20)/2 = 2.4258e8`. Because `lambda_*(n; beta) < 1 + 2/n` for every positive `beta`, any finite-`n` constant satisfies `varpi < 1 + 2/n`, and along any tuning with `n_k -> infinity` any uniform constant must satisfy `varpi <= 1`. The layered sign-character values `15/16`, `127/128`, `511/512`, the `m^4` proof, and the four-corner value `(1+1/n)^2` are model-class or refuted and must not be quoted as actual-Wilson positive-coupling bounds. On route history: single-link Dobrushin and Kantorovich contraction fail once `beta >= 1/4` (row sum at least `3 M(6 beta)` with `M = I_2/I_1`, root `0.24075803`); Bakry-Emery and curvature ceilings fail at `beta >= 1/12` or `1/8`; the bounded-density margin `exp(-12 beta L^4)(1 + 2/n)` is non-uniform along tuning; the Dirichlet distortion is at least `exp(3 beta L^3)`. These are method obstructions only; `BP_loc` at tuned positive coupling remains open.

## 6. Reproducibility and scope ledger

The check script covers five groups: (A) Smith defect constants and identities (19 checks); (B) block-averaging operator frontier, incidence, and summability constants (20 checks); (C) coarse block-law posterior constants, admissibility, and thresholds (20 checks); (D) zero-coupling and small-coupling geometry, strong-coupling constants, and ceilings (30 checks); and (E) the errata spot-checks listed in Sections 2 and 4 (16 checks). Combined result: 105 passed, 0 failed. Inputs are pinned to the prior research corpus and the campaign theorem cards; the enumerations at `n = 2` and `n = 3` are exact brute-force grids.

Final status: all four campaign targets (tuned-Wilson defect bound, diagonal block-averaging split, all-tori coarse block-law bound, and positive-coupling local cube resampling) remain `OPEN`. No proof, no actual-Wilson counterexample, and no decisive no-go exists in this audit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
