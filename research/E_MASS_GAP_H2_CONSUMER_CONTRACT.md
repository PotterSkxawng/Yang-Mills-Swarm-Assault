# Integrator card

- **Exact claims/labels:** (1) E-to-mass-gap consumer theorem, `PROVED-CONDITIONAL` on `{BAL, R47, E_HYP}` and, via the finite-box seed discharge, on `{BAL, R47, E_SEED}`; (2) H2-to-gap consumer theorem, `PROVED-CONDITIONAL` on the quoted One Cube inputs `{H1, H2}`; the bridge from that route to actual Wilson existence plus gap is `OPEN` (requires `FB` and `RB`); (3) merged 48-node AND-dependency graph with exact frontiers and no cross-branch or model/toy leak, `PROVED` graph certificate; (4) one exact erratum/refutation of an inherited all-pairs terminal-h overclaim (`COUNTEREXAMPLE`) plus three consumer scope/precision corrections. Actual 4D SU(2) Wilson existence, uniqueness, mass gap, `E`, `H2`, `BP_loc`, `I1`, `I2`, `FB`, `RB` remain `OPEN`.
- **Scope:** exact rational arithmetic, finite-box theorem statements, source-locked conditional implications, and graph certificates only. No actual 4D SU(2) Wilson theorem is asserted; no toy, finite-model, or adjacent-dimension result is promoted.
- **Constants:** `s_* = 2/137`; `C_new = 426149/6250`; `q_new = 426149/428125`; `1 - q_new = 1976/428125 > 23/5000 > 9/3416`; `R1(1/7)=15/49`, `R2(1/7)=15/64`; `varpi = min(1/2, 1/C_A)/Gamma`; `m_* = 16 varpi/(625 e^2 ell)`; closed-flat separator `D = 45 ln 2 > 30 > 2/137`; inert multiplicity `D = 15 ln M - 14`, budget `M <= exp(128/137) = 2.54545... < 3` (so `M=3` fails).
- **Files:** `REPORT.md`; `consumer_contract.py`; `consumer_contract.log` (`127 PASS / 0 FAIL`, pure stdlib, deterministic, no file reads).
- **One-line public summary:** Consumer contract fixing the exact E-to-gap and H2-to-gap theorem frontiers and constants, certifying their logical independence, and issuing one refutation plus three scope/precision corrections.
- **Opening exploited:** prior campaign dossier and consumer-DAG reports, the sharpened dyadic-gap constant certificate, the fixed-box trace/transfer report (H2, `BP_loc`, separators, `FB`/`RB` boundary), the step-invariance report, and the terminal-h trajectory report.
- **Ledger item moved:** C13-L8 cross-campaign bridge and actual-Wilson scope enforcement (also enforces scope for C13-L1/L7).

## 1. Premise ledger and exact consumer statements

### 1.1 Premises and their labels

- `BAL`: Balaban package `(B1)-(B6)` at its printed/OCR-audited scope, with `(B2)` unprinted clause bypassed and `(B4)` used through `R47`. Label: `PRINTED_INPUT` (formal citation patches remain).
- `R47`: Smith Remark 4.7 (`sec03.tex:558-598`) reading of `(B4)`: comparisons `(2.6)`, summation `(2.46)` with `kappa_* >= 7`, upper half of `(0.31)` every step, lower half on windows `m >= n0 = ceil(8E/A_L)`. Label: `PROOF SKETCH WITH GAPS` (not a printed theorem; no page-image audit here).
- `I1`: joining-scale local-norm OPE input. Label: `OPEN`.
- `I2`: increment-birth `(IB)`/Ward input. Label: `OPEN`.
- `E_HYP`: Smith Hypothesis 10.16 (terminal clustering at some rate `m > 0`), equivalent to `ker H = C Omega` plus `spec H subset {0} union [m, infinity)` for some `m > 0`. Label: `OPEN`.
- `E_SEED`: sufficient finite-box seed `D_N(h; ell_0) <= 2/137` for all `N >= K` at one admissible side `ell_0`, together with dyadic sides `ell_N = 2^{j_N} ell_0`, `N 2^{-j_N} -> 0`. Label: `OPEN`. Alternative sufficient inputs: `D_infinity(h; ell_0) < 2/137`, or one-cutoff `D_K(h; ell_0) <= 3/274` with `C_B(ell_0,h) e^{-dK} <= 1/274`. `E_SEED` implies `E_HYP` by Proposition 10.76 (sharpened below); it is not logically equivalent to `E_HYP`.
- `STEP_INV`: step-invariance/composite-increment input `b_j = A_L` and `A_L/2 <= B_{j+1} <= 3 A_L/2` along every admitted trajectory. Label: `PROVED-CONDITIONAL`; not a substitute for `R47, I1, I2, E`.
- `H1`: One Cube hypothesis `(H1)`, quoted as `BP(n0, 1/2)` via Corollary 166 of Hexagon `2610.00341v7`. Label: `OPEN` for actual Wilson; external implication quoted, not re-proved.
- `H2`: One Cube diagonal hypothesis `(H2)_diag` with uniform constants `C_A, Gamma > 0`. Label: `OPEN` for actual Wilson; external implication quoted, not re-proved.
- `FB`: finite-box gap plus trace / thermal-multiplicity input. Label: `OPEN`.
- `RB`: transfer-to-cube/aspect bridge. Label: `OPEN`.
- Frame/all-field extras `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`: all `OPEN`.

### 1.2 Theorem 1 (Existence-OS core; `PROVED-CONDITIONAL` on `{BAL, R47}`)

Assume `BAL` and the `R47` reading. Along the exact-shooting Wilson family `(Lambda_N, a_N = L^{-N}, beta_N(h))` with admissible sides `ell_N = 2^{j_N} ell_0`, `N 2^{-j_N} -> 0`, there is a common extraction and a limiting hierarchy `S_n` for the gauge-invariant scalar dictionary containing the curvature density, satisfying `E0'` tempered linear growth, `E2` reflection positivity, `E3` symmetry, translation invariance, `B4` covariance, derivative/contact extension, renormalized gauge-invariant local fields of all dimensions, the scalar short-distance law, nontriviality, and a separable Hilbert space `H >= 0` with vacuum `Omega` and Hamiltonian/translation semigroup. No `I1`, `I2`, `E_HYP`, `E_SEED`, `H1`, or `H2` is used. Exact frontier: `{BAL, R47}`.

### 1.3 Theorem 2 (Enrichments and E-to-gap constants; `PROVED-CONDITIONAL`)

Under the same assumptions:

1. **OPE** (Theorem 1.1(c)): add `I1`. Frontier `{BAL, R47, I1}`.
2. **Stress tensor Ward** (Theorem 1.1(d)): add `I2`. Frontier `{BAL, R47, I2}`.
3. **Spectral gap and coordinate clustering** (add `E_HYP`): `ker H = C Omega`, `spec H subset {0} union [m, infinity)` for every rate `0 < m <= Delta_perp`, `Delta = inf(spec H \ {0}) >= m` (with `Delta < infinity` when `Omega^perp` is nonzero), and `E4_coord` exponential clustering at rate `m` for coordinate directions; `I1` and `I2` are not used, and `I1` is not needed for E1/gap/E4. Frontier `{BAL, R47, E_HYP}`.
4. **Sharpened seed discharge (`PROVED-CONDITIONAL` on `{BAL, R47, E_SEED}`):** assume `E_SEED` and put, for each fixed cutoff `N >= K`,
   `delta_0(N) = D_N(h; ell_0)`, `q_N = C_new delta_0(N)`, and `Q = C_new sup_{M >= K} D_M(h; ell_0)`. With
   `C_new = 426149/6250`, `q_new = C_new s_* = 426149/428125`, one has `q_N <= Q <= q_new < 1`, and for every `N >= K` and `j >= 0`:
   - `delta_{j+1} <= C_new delta_j^2` and `0 < delta_j <= C_new^{-1} q_N^{2^j}`;
   - `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_N) >= ell_0^{-1} log(1/Q) >= ell_0^{-1} log(1/q_new) > 23/(5000 ell_0) > ell_0^{-1} log(3425/3416)`;
   - excited trace `theta(2^{j-1} ell_0/a_N) <= (2/C_new) q_N^{2^{j-1}}` for `j >= 1` (strictly sharper than Smith's trace term from `j >= 2`).
   The derived rate `m_{ell_0} = ell_0^{-1} log(1/Q)` satisfies `Delta_perp >= m_{ell_0}` and Hypothesis 10.16 holds at rate `m_{ell_0}`. Exact frontier: `{BAL, R47, E_SEED}`. Label: `PROVED-CONDITIONAL`.
5. **Scalar E1 covariance and scalar Wightman** (add `E_HYP` and `I2`): scalar-sector Schwinger distributions are `O(4)`-covariant on tests vanishing on all coincidence diagonals, and Theorem 11.5 gives Poincare representation and scalar Wightman axioms with gap on `H_0` (scalar sector only). Frontier `{BAL, R47, E_HYP, I2}`; `I1` is not used.
6. **Frame/all-field extension:** `E1_FRAME` requires `{BAL, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}`; `WIGHTMAN_ALL` additionally requires `SHARP_TIME` and contact reconstruction. Both labeled `OPEN`.
7. **Step-invariance route (`PROVED-CONDITIONAL`):** under `BAL`, `R47`, and `STEP_INV`, the per-step interval gives `u_k - u_n >= (A_L/2)(n-k)` and `u_k - u_n <= (3 A_L/2)(n-k)` on every window, removing the last-`n0` lower-window defect along the trajectory; it does not prove `R47` at source level, nor `I1`, `I2`, or `E_HYP`.

### 1.4 Theorem 3 (H2 route; quoted `PROVED-CONDITIONAL` on `{H1, H2}`)

Assume the quoted One Cube implication (Hexagon `2610.00341v7`, Corollary 102 / Theorem 84 / Corollary 166): `(H1)` gives `BP(n0, 1/2)`, and `(H2)_diag` with uniform `C_A, Gamma > 0` gives `BP(n_k, varpi)` and hence `BP_loc`, with
`varpi = min(1/2, 1/C_A)/Gamma > 0`.
Every Def.-44 limit then has continuum spectral gap
`m_* = 16 varpi/(625 e^2 ell) > 0`.
This is a separate route: it uses neither `BAL` nor `R47` nor `E_HYP`, and it does not give `E_SEED`, a transfer trace bound, or an actual Wilson existence limit. Exact frontier of the H2 gap node: `{H1, H2}`; labels: `PROVED-CONDITIONAL` on the quoted external inputs, with `H1` and `H2` `OPEN` for actual Wilson. A conditional bridge from this route to actual Wilson existence plus gap requires `FB`, `RB`, and an existence construction: frontier `{BAL, R47, H1, H2, FB, RB}`, label `OPEN`.

### 1.5 Scope separators for the H2 route (`PROVED` arithmetic / model-class)

- **Closed-flat pure-link law:** satisfies `(H2)` and `BP_loc` yet has `D = 45 ln 2 > 30 > 2/137` (since `ln 2 > 2/3` from the positive atanh series). Thus `(H2) + BP_loc` cannot replace the thermal/multiplicity input `E_SEED`/`FB`.
- **Inert-label multiplicity `M`:** `D = 15 ln M - 14 + o(1)`. Since `e < 1631/600 < 11/4 < 3`, `ln 3 > 1 > 128/137`, and the exact identity `15*(128/137) - 14 = 2/137` gives `D(M=3) > 2/137`; the asymptotic budget is
  `M <= exp((14 + 2/137)/15) = exp(128/137) = 2.54545...`, with certified `5/2 < exp(128/137) < 3`. Hence every asymptotic `M >= 3` fails.
- These are model-class separators only; they do not refute any actual Wilson dynamics.

## 2. Actual-Wilson scope enforcement and corrections

### 2.1 Correction 1: all-pairs terminal-h overclaim (`COUNTEREXAMPLE`)

A prior trajectory report claimed a trajectory-sharp UV-stability theorem for all `0 <= m < n <= N` from the sole conditions `D'/h <= R1`, `rho/h <= R2` at terminal `h = u_N`. This all-pairs form is false from the printed band alone (as already adjudicated by the prior consumer-DAG report). Exact band witness:
`A_L = 1`, `E = 2`, `beta = 1/10`, `gamma = 1/5`, `h = 29`, `u = (31, 51/2, 29)`.
It satisfies `D' = 3A/2 + 2E = 11/2`, `rho = max(0, 2E - A/2) = 7/2`, `h = gamma^{-2} + 2E = 29`, `D'/h = 11/58 <= 21/100 = R1`, `rho/h = 7/58 <= 21/121 = R2`, and every printed band inequality for all three pairs. Yet `u_0/u_1 = 62/51 > 121/100 = (1+beta)^2`, so `g_1/g_0 > 1 + beta` and the comparison fails. The increments `(11/2, -7/2)` violate the per-step interval `[1/2, 3/2]`, so `STEP_INV` excludes the witness with no contradiction. **Corrected statement:** the terminal-`h` comparison is valid for `n = N`; its all-pairs extension requires `STEP_INV` (or an equivalent per-step lower/upper bound). Do not export the all-pairs form to consumers.

### 2.2 Correction 2: `E_HYP` versus `E_SEED` (statement precision)

Prior consumer text described `E` as "Hypothesis 10.16 ... equivalently the mass gap/seed `D_N(h; ell_0) <= 2/137`". **Corrected statement:** `E_HYP` (Hypothesis 10.16 / positive gap plus clustering) is the hypothesis used by the spectral-gap and clustering conclusions; `E_SEED` is a sufficient finite-box input that implies `E_HYP` by Proposition 10.76 with the derived rate `m_{ell_0}`. The implication is one-way: `E_SEED => E_HYP` (via `{BAL, R47}`), not an equivalence. Consumer frontiers are therefore presented separately: `GAP <- {BAL, R47, E_HYP}` and `GAP_SEED <- {BAL, R47, E_SEED}`.

### 2.3 Correction 3: gap-rate wording (statement precision)

Prior consumer text said "under `E`, `m >= ell_0^{-1} log(1/q_new)`". **Corrected statement:** under `E_SEED`, Proposition 10.76 constructs the rate `m_{ell_0} = ell_0^{-1} log(1/Q) >= ell_0^{-1} log(1/q_new)` and proves `Delta_perp >= m_{ell_0}` and Hypothesis 10.16 at rate `m_{ell_0}`. An arbitrary rate `m` at which Hypothesis 10.16 holds only satisfies `0 < m <= Delta_perp`; it is not separately forced above the derived lower bound. Consumers should quote the derived rate lower bound for `Delta_perp`, not a lower bound on every admissible `m`.

### 2.4 Correction 4: no H2 shortcut to E or existence (no cross-branch arrow)

The H2 route gives `BP_loc` and a continuum gap `m_*` for every Def.-44 limit under `(H1)+(H2)` (quoted), but it does not give `E_SEED`/`E_HYP`, the thermal/multiplicity input `FB`, the transfer trace bound, or an actual Wilson existence/uniqueness limit. Conversely, the existence/UV-OS branch and `E_HYP` give no `(H1)`/`(H2)`/`BP_loc`. The merged graph confirms both directions have no edge. Joining the branches requires `FB` and `RB` (both `OPEN`) plus an existence construction. Do not cite the H2 gap formula as an actual Wilson mass-gap theorem or merge its frontier with `{BAL, R47, E}`.

## 3. Merged proof-DAG certificate (`PROVED` graph certificate)

The merged 48-node typed AND-dependency graph includes the existence/UV-OS branch and the H2/`BP_loc` branch, all source/model nodes, and the open bridge. `consumer_contract.py` verifies: acyclicity (topological order 48/48); exact frontiers in the table below; all existence nodes have no `E`, `H1`, `H2`, `FB`, `RB`, `I1`, `I2`, `Epm`, external-package, or model separator ancestor; `GAP` has no `H1/H2/FB/RB` ancestor and `GAP_H2/BP_LOC` have no `E_HYP/E_SEED` ancestor; `BRIDGE_H2` uses `OS_BASE` and no `E`; `E_SEED` is not an ancestor of `OS_BASE`; `Epm` reaches only `F14`; external/model nodes reach no Wilson conclusion and terminate only in comparison/independence notes. Labels: `PROVED` graph/arithmetic certificate; all conditional conclusions remain `PROVED-CONDITIONAL` on their frontiers; actual Wilson targets remain `OPEN`.

| Consumer statement | Exact source frontier | Label |
|---|---|---|
| `OS_BASE` | `{BAL, R47}` | `PROVED-CONDITIONAL` |
| `OPE` | `{BAL, R47, I1}` | `PROVED-CONDITIONAL` |
| `STRESS` | `{BAL, R47, I2}` | `PROVED-CONDITIONAL` |
| `GAP` | `{BAL, R47, E_HYP}` | `PROVED-CONDITIONAL` |
| `GAP_SEED` | `{BAL, R47, E_SEED}` | `PROVED-CONDITIONAL` |
| `E4_COORD` | `{BAL, R47, E_HYP}` | `PROVED-CONDITIONAL` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `{BAL, R47, E_HYP, I2}` | `PROVED-CONDITIONAL` |
| `E1_FRAME` | `{BAL, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}` | `OPEN` |
| `WIGHTMAN_ALL` | above plus `SHARP_TIME` | `OPEN` |
| `BP_LOC`, `GAP_H2` | `{H1, H2}` (quoted One Cube implication) | `PROVED-CONDITIONAL` on quoted external inputs; actual Wilson `OPEN` |
| `BRIDGE_H2` | `{BAL, R47, H1, H2, FB, RB}` | `OPEN` |
| `F14` | `{Epm}` | `PROVED-CONDITIONAL` (extensive only) |

## 4. Exact checks and reproduction

`python3 consumer_contract.py > consumer_contract.log` exits 0 with **127 PASS / 0 FAIL** (pure stdlib, deterministic, no file reads). Sections: (A) exact `Fraction` verification of `C_new`, `q_new`, the rational majorant table, the seed split, the gap-rate chain, and `R1/R2`; (B) exact band witness refutation and `STEP_INV` reconciliation; (C) exact `ln 2`, `e < 11/4 < 3`, `ln 3 > 1 > 128/137`, `15*(128/137)-14 = 2/137`, budget bracket `2.54 < exp(128/137) < 2.55`, and sample `varpi`; (D) 48-node DAG frontiers, acyclicity, branch independence, and no-toy/external leak.

## 5. Credits and final labels

External and inherited credits: T. Balaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher OCR extracts; no page images); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0; unrefereed); One Cube, Hexagon `2610.00341v7` (quoted constants, not re-proved); internal campaign seeds credited by artifact role in the opening line. No unlicensed material copied.

**Final labels.** `PROVED`: exact rational constant checks, band-witness refutation arithmetic, H2 separator/budget arithmetic, and the 48-node graph/acyclicity/frontier certificate. `PROVED-CONDITIONAL`: Theorems 1-3 on their stated frontiers, the seed discharge `E_SEED => E_HYP`, and the quoted H2 implication on `{H1,H2}`. `COUNTEREXAMPLE`: all-pairs terminal-h overclaim refuted by the exact band witness (model/band class; not a Wilson dynamics counterexample). `PROOF SKETCH WITH GAPS`: `R47` source reading. `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, mass gap, Wightman/all-field reconstruction, sharp-time fields, contacts, `E_HYP`, `E_SEED`, `I1`, `I2`, `H1`, `H2`, `BP_loc`, `FB`, `RB`, `STEP_INV` source-level proof, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
