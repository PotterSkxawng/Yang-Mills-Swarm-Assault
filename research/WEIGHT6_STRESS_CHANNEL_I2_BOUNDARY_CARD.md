# Weight-6 channel multiplicity, first-order stress coefficient, and corrected floor boundary for the Wilson stress-tensor input (I2)

## Summary

This note re-derives in exact rational arithmetic the finite-dimensional weight-6 channel data and first-order stress-channel coefficient attached to the stress-tensor/increment-birth input (I2) on the 4D SU(2) Wilson route, adjudicates the conflicting statements of the floor/subtraction boundary, and states consumer-ready theorem cards and corrections. All positive results are exact finite representation theory, exact polynomial-jet tensor calculus, exact kinematic channel algebra, and finite dependency-graph logic. **No actual 4D SU(2) Wilson theorem or counterexample is proved or refuted:** the actual-Wilson input (I2) and the downstream existence, mass-gap, and Clay targets remain **OPEN**.

## 1. Actual weight-6 dictionary and first-order channel

The actual weight-6 dictionary is

`V_6 = Lambda^3(L^2) (+) [L^2 (x) J_4] (+) Sym^2(DF)`, `dim V_6 = 20 + 270 + 210 = 500`,

with `L^2 = Lambda^2 R^4`, `DF = (R^4 (x) L^2)/Lambda^3 R^4` (`dim 20`), `J_4 = S_(3,1) R^4` (`dim 45`), `V_4 = Sym^2(L^2)` (`dim 21`). With `B_4` realized as the 384 signed 4x4 permutation matrices and characters computed from exact power traces `p_k = tr(R^k)`:

- **Actual first-order multiplicity:** `dim Hom_{B4}(S_1, V_6) = 889 = 36 + 473 + 380 > 0`, where `S_1 = Sym^1 R^4 (x) R^4 (x) V_4`.
- **Full table:** `Hom_{B4}(S_m, V_6) = (0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` for `m = 0..8`.
- **Order-zero selection:** `Hom_{B4}(R^4 (x) V_4, V_6) = 0`, `Hom_{B4}(R^4 (x) V_4, V_5) = 53`.
- **Control values:** `Hom(S_1, V_5) = 0`, `Hom(S_1, V_4) = 40`, `Hom(S_1, 1) = 3`, `Hom(S_1, L^2) = 11`.
- **Scope-tagged non-actual counts:** the ambient space `V_{6,big}` (dim 780) has first-order multiplicity `1373 = 36 + 632 + 705`; the bosonic-only quotient `V_{6,bos}` (dim 590) has `1048 = 36 + 632 + 380`. Neither is the actual multiplicity. The kernel carries `1373 - 889 = 484 = 159 + 325`; the module kernel has dimension `780 - 500 = 280`.
- **Continuous refinement:** an independent exact weight/Weyl-integration computation gives `Hom_{SO(4)}(S_m, V_6) = (0, 234, 0, 569, 0, 677)` for `m = 0..5`, with controls `Hom_{SO(4)}(R^4 (x) V_4, V_6) = 0`, `Hom_{SO(4)}(R^4 (x) V_4, V_5) = 28`, `Hom_{SO(4)}(S_1, 1) = 3`. The `O(4)` value `120` is previously reported and not recomputed here; `O(4)` is not the Wilson lattice symmetry.

The nonzero actual multiplicity is realized by an explicit channel map in the actual dictionary. Define

`O_{mu nu} = sum_{rho,sigma} <F_{mu rho}, D_nu D_sigma F_{rho sigma}>`, `A_{mu nu} = O_{mu nu} - O_{nu mu}`,

and `Phi(T (x) phi) = ell(phi) sum_{alpha<nu} (T_{alpha nu} - T_{nu alpha}) A_{alpha nu}`, where `ell` is the `B_4`-invariant trace functional on `V_4`. On the integer linear `su(2)` connection `A_mu(x) = sum_i M_{mu i} x_i` with the integer matrix `M` recorded in the verification certificate, exact polynomial-jet calculus gives

`(A_01, A_02, A_03, A_12, A_13, A_23) = (40, -399, -251, -61, 106, 124)`

and `Phi(T_{01} = 1, g) = 6 A_01 = 240 != 0`; `A` is `B_4`-equivariant under all 384 signed permutations. This establishes that the first-order channel is allowed by `B_4` symmetry and all letter identities; it does **not** establish that the actual Wilson dynamical OPE coefficient is nonzero (OPEN).

## 2. Corrected floor/subtraction boundary

With `a = L^{-N}`, `s_j = a L^j`, a Taylor-order `m` channel of dimension `d` and weight `w` contributes a raw factor `a^{w-7} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa}` (up to logarithms). Exact closed forms (verified against brute exact sums on 1,755 grid cases) give the growth exponent and per-step tolerance

`sigma_m(w, d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta)`,   `kappa + eta <= m + d - 5 + theta`,

with a critical logarithm iff `m + d = w + kappa`. For the full parity-truncated Ward source (`m = 0,1,2`; minimal weights `w = 7,6,7`; allowed odd `d >= 5` for `m = 0,2` and `d in {0,4}` or even `d >= 6` for `m = 1`) after exact subtraction of `{0,4,5}` (connected variant `{4,5}`; low subtraction space dimension `142`/`141`):

- `sigma_fixed(kappa, theta) = max(1, kappa) - theta`; at `theta = 0`, `sigma_fixed(kappa) = max(1, kappa)`, so `sigma_fixed < 2` iff **`kappa < 2`**.
- `kappa < 1` is only a sufficient subrange, not the exact boundary.
- `eta_max = min(1, 2 - max(1, kappa))`; the eta window is `(0,1)` for `0 <= kappa <= 1`, and `(0, 2 - kappa]` when the net log power `Q <= 0`, otherwise `(0, 2 - kappa)`, for `1 < kappa < 2`.
- Exhaustive enumeration over all `2^9` subsets of `{0,4,5,6,7,8,9,10,11}` on the quarter grid `0 <= kappa <= 4.5` shows `{0,4,5}` is the unique inclusion-minimal removal set for `kappa < 2`; for `2 <= kappa < 4` it is `{0,4,5,6,7}`, and for `4 <= kappa <= 4.5` one also removes `8,9`.
- Adaptive staircase: removing all channels `d <= M` gives `q_min(M) = M - 4` (`M` even), `M - 3` (`M` odd), `sigma_M(kappa) = max(1, kappa - q_min(M) + 2)`, ceiling `kappa < q_min(M)`. Window widths are 2: `kappa in [2j, 2j+2)` needs `{0,4,5,...,5+2j}` with `sigma_worst = max(1, kappa - 2j) in [1,2)`.

**Stale boundary (void).** The earlier statements `sigma = 1 + kappa`, `kappa < 1`, the unit-step staircase `kappa in [n,n+1) -> {0,4,...,5+n}`, and `eta in (0,1-kappa)`, `eta = (1-kappa)/2` are the artifact of dropping the Taylor order `m`. Exact witnesses: at `kappa = 3/2`, `m = 1, w = 6, d = 6`, `L = 16`, the exact raw sum is `R_1 = 64^N (64/3)(1 - 4^{-N}) ~ a^{-3/2}` with true `sigma = 3/2 < 2`, while the stale formula gives `5/2`; at `kappa = 1`, the true exponent is `sigma = 1` (critical log, `raw = a^{-1} L N`, `a^2 raw = a L N -> 0`), while the stale formula gives `2`.

## 3. Power-neutrality of removing the dimension-6 channel; corrected kill test

Removing or dynamically cancelling the first-order `m = 1, w = 6, d_C = 6` coefficient alone is **power-neutral**: `sigma_fixed(kappa, theta)` is unchanged for every `kappa >= 0`, because other first-order even `d >= 8` channels supply the `1 - theta` term and the order-zero `(m = 0, w = 7, d = 7)` channel supplies `kappa - theta`. Only cancelling the **entire** first-order `m = 1` Taylor order lowers the raw exponent to `kappa - theta` (`kappa` at `theta = 0`, with a critical logarithm at `kappa = 0`), and the threshold remains `kappa < 2` via the order-zero `d = 7` channel. Raising the ceiling to `kappa < 4` requires removing both `d_C = 6` and `d_C = 7` (`{0,4,5,6,7}`). Exact subtraction of `d_C <= 5` is the load-bearing power step: leaving `d = 5` gives `2 + kappa`, leaving `d = 4` gives `2 + kappa`, leaving `d = 0` gives `6 + kappa` at `theta = 0`.

Consequently the branch of the stress-input kill test that looked for a vanishing first-order `d_C = 6` coefficient (or a mis-multiplied Hom count) is **refuted and void** as a kill or closure route: the exact multiplicity is `889 > 0`, and removing `d_C = 6` alone changes nothing. The only live branch is a proof (or exact failure) of the actual-Wilson increment-birth/Ward identity through the residual-frame OPE with exact coincident subtraction of all `d_C <= 5` channels and post-subtraction exponent `sigma < 2`. The finite-probability Ward-increment identity `Cov(F,D_j) = E[A_j D_j] = E[Cov_{Q_j}(B_j,H_j)] = E[A_j H_j]` is exact algebra but does not establish the actual-Wilson estimate.

## 4. Consumer bridge and scope

The stress-tensor input (I2) - the increment-birth bound `|Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf` for `0 <= j < N`, `eta in (0,1)`, with `C_{pi,eta}` depending on fixed `G, rho, D, L, h`, probe and `eta` and uniform only in `j, N` and lattice volume (`L` fixed) - is required for exactly 11 downstream targets: Ward/stress and F3, scalar Euclidean covariance, scalar E1, reconstruction, scalar Wightman fields, scalar clustering, joint spectrum, QFT-content mass gap, frame E1, and all-field Wightman reconstruction. The sufficient refinement `{I1_EXT, OPE_EXT, SUB, FLOOR}` replaces (I2) and adds three leaves to each of those frontiers.

**Smith dependency clause map.** "(I2) enters thm:main(d) only through (FT); main-gap(c) and the coordinate-direction part of (d) use hyp:terminal only, while main-gap(a),(b) and the rest of (d) use (SD),(LF),(FT),(CAL) and hence (I2)." In particular, (I2) has no edge to the pure spectral-gap predicate/node (`SPECTRAL_GAP`/`GAP_H`/`GAP_TARGET`), but it is required by Smith's Euclidean covariance (`main-gap(a)`), Wightman theory (`main-gap(b)`) and the rest of `main-gap(d)`.

**Existence/Clay bundle convention.** The unique minimal existence/Clay bundle is the 8-leaf bundle consisting of the Balaban input, R47, the (I2) increment-birth input, the Wilson energy estimate, the annulus/Schwinger-Dyson/Ward frame inputs and the sharp-time input (8 singleton cuts) in the existence-plus-Wightman-reconstruction convention; the all-groups bundle adds the all-group lift (9 leaves, 9 cuts). This 8-leaf bundle is not the hypothesis frontier of Smith's Existence theorem (`thm:main`) taken alone, which uses only Balaban's theorem, the paper's proofs, (I1) for the OPE of part (c) and (I2) for the stress tensor of part (d), without the Wilson energy estimate, terminal hypothesis, frame or sharp-time leaves. The pure gap predicate has 7 minimal bundles and 18 minimal cut sets; 18/18 cuts and only 1/7 bundles contain the Wilson energy estimate. There is no edge from (I2) to the Smith seed energy estimate, the pure spectral-gap predicate, `(H2)_diag`, `(H1)`, `BP_loc`, `E4_COORD`, `OPE_WORD`, or `OS_BASE`. All actual-Wilson leaves remain OPEN; the exact minimal missing lemma is the residual-frame OPE with uniform remainder, exact coincident subtraction of all `d_C <= 5` channels, and post-subtraction exponent `sigma < 2`.

## 5. Verification and status

Independent exact-rational certificates (pure standard-library Python, deterministic, exact integers/Fractions) pass 100/100 checks: 384-element `B_4` characters, the actual dictionary dimensions and Hom tables, the polynomial-jet stress-channel witness and 384-element equivariance, 1,755 closed-form channel sums, the boundary/staircase/power-neutrality tables, the consumer bundles/cuts/frontiers, and corruption controls. An independent SO(4) weight/Weyl-integration refinement check passes 14/14; a source-anchor and correction-regression layer passes line-locked assertions (including the clause-map, spectral-gap qualifier and bundle-convention clauses).

- **Exact finite/kinematic results (support only):** `dim V_6 = 500`, actual `Hom_{B4}(S_1,V_6) = 889 = 36+473+380`, ambient `1373` and bosonic `1048` non-actual, full Hom table, explicit witness `A = (40,-399,-251,-61,106,124)` and `Phi = 240`, SO(4) `(0,234,0,569,0,677)` recomputed; `sigma_m`, `sigma_fixed = max(1,kappa) - theta`, exact threshold `kappa < 2` at `theta = 0`, `eta_max`, unique minimal `{0,4,5}`, width-2 staircase, power-neutrality of `d_C = 6` removal; 8-leaf and 9-leaf bundles with 8 and 9 cuts, gap predicate 7 bundles/18 cuts, non-edges; scope firewall and label ceiling.
- **Conditional on open inputs:** `(I2) => (FT) =>` Ward identity and stress tensor (`T = xA + y delta D + z delta S`), scalar-sector probes; consumer edge map conditional on the named open leaves.
- **Exact adjudication:** stale `sigma = 1 + kappa` / `kappa < 1` boundary is void; the `d_C = 6`-vanishing kill branch is void; the only live branch is the actual-Wilson increment-birth/Ward identity via residual-frame OPE with `d_C <= 5` subtraction and `sigma < 2`.
- **Open actual-Wilson targets:** the (I2) increment-birth input, `{I1_EXT, OPE_EXT, SUB, FLOOR}`, the Wilson energy estimate, the Balaban input, R47, frame leaves, sharp-time input, all-group lift, `(H2)_diag`, `(H1)`, `BP_loc`, Wightman reconstruction, mass gap, and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
