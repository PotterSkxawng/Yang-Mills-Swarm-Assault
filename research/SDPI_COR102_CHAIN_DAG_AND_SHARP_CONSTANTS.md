# Sharp Constants, Acyclic Dependency Certificate, and the Minimal Open Gram Package for the SDPI-to-Corollary 102 Chain

## Integrator card

- **Exact claims and labels.** (i) A 63-node, 97-edge proof-carrying dependency DAG for the full conditional SDPI-to-Corollary 102 propagation chain, with exact assumption-context tracking and five validated route roots, is `PROVED` as a finite machine-checked combinatorial object (`python3 checks.py` all PASS; `dag_certificate.json`). (ii) The conditional propagation theorems with their named open leaves are `PROVED-CONDITIONAL`: the coarse Corollary 102 root has exact open context `{H1, M1, M2, M3, M4}`; the continuum-gap root adds the independent diagonal-limit/regularity/nontriviality package `A'`; alternative coherence and no-margin routes have their own exact open contexts. (iii) Exact rational/interval constants for the sharp closure, exact-product optimizer, boundary thresholds, finite-horizon rate, Corollary 102 gap arithmetic, and ceiling comparisons are `PROVED` algebra plus certified exact arithmetic; printed decimals are `NUMERICAL`. (iv) The index-resolved Theorem 101 propagation strictly dominates Corollary 102 in the interior branch; a qualification/erratum to the "exact sharp conditional rate" wording is recorded. (v) Actual 4D SU(2) Wilson inputs `(H1)`, `(M1)-(M4)`, and `A'` remain `OPEN`; the minimal missing Gram package is isolated as the single conjunction `UG = (M1) and (M2) and (M3) and (M4)`.
- **Scope.** Exact Hilbert-space/Gram algebra, exact rational product optimization, exact gap arithmetic, and conditional propagation through the quoted upward-bootstrap and continuum-gap theorems. No actual 4D SU(2) Wilson estimate, mass-gap theorem, or continuum existence statement is proved.
- **Constants.** Benchmark `(K0,K1,n0,a) = (0,1,2,0)`: exact optimizer bracket `m* in [1.400063625030, 1.400063625032]`; certified `0.063245729 < Phi_max < 0.063245735` (computed rational bracket `[0.063245731872, 0.063245731872]` at printed precision); exact finite-product boundary threshold `0.59417 < K1^{*,ex} < 0.59418`; `n^{-2}` benchmark `0.2539024355...` with exact product `1.9692603537...`; `n^{-2}` boundary threshold `2.0834 < K1^{**,ex} < 2.0835`; `n^{-2}` interior row `K1 = 2.5`: `0.076157706416 < Phi < 0.076157706553`; finite `k=1` exact boundary optimum `m=1`, `C_{B,1}=3`, `Phi_1^* = 1/6`; theorem-101 constant-`C_A` kink `u_b = (5+sqrt(17))/2`, certified `0.1103821 < W(u_b) < 0.1103822`; at `ell = 2`: `m_*^{Cor102} > 1.0956e-4`, `m_*^{imp} > 2.674805e-4`, ratio `625/256`; Theorem-101 benchmark gaps `m_* > 1.912e-4`, `m_*^{imp} > 4.668e-4`; ceiling certificate `8/(625 e^2) < 9/3416 - (9/3416)^2/2 < log(3425/3416) < 9/3416 < 1/(32 e^2)`.
- **Files.** `REPORT.md` (this public report), `checks.py` (deterministic pure-stdlib certificate and DAG kernel), `dag_certificate.json` (machine-readable DAG, contexts, topological order, corruption tests), `checks.log`.
- **One-line public summary.** Machine-checked acyclic dependency DAG, exact rational constants, finite-horizon sharpening, and the minimal open Wilson Gram package for the SDPI-to-Corollary 102 chain.
- **Opening exploited.** Prior sharp SDPI Gram chain: cross-leakage bound and sharp scalar closure, exact dyadic product optimizer and thresholds, kernel-checked sharp frontier and `n^{-2}` variant, index-resolved Theorem 101 versus Corollary 102 comparison, finite-model sector bound, coherence-to-leakage bridge, and non-Wilson tower obstructions.
- **Ledger item moved.** Full Corollary 102 chain with sharp constants and a non-circular dependency DAG: lifted from `OPEN` to `PROVED-CONDITIONAL` on the exact named leaves `{H1, M1, M2, M3, M4, A'}` (algebra and constants `PROVED`); the minimal missing lemma is isolated; unconditional closure remains `OPEN`.

## 0. Verdict at a glance

1. **Non-circular dependency DAG certified by a proof kernel.** The conditional chain is encoded as a proof-carrying DAG with 63 nodes, 97 edges, and 321 transitive reachability pairs. A Kahn topological sort and an assumption-context calculus verify: acyclicity; label discipline (`PROVED` nodes have empty context, `PROVED-CONDITIONAL` nodes have nonempty open context, `QUOTE` and `OPEN` nodes are sources); every root has the exact declared open-leaf context; no root reaches any open leaf; and five corruption tests (back-edge cycle, deriving an open leaf from the root, omitting `A'`, deriving a quoted theorem from the conclusion, deleting `M4`) are all rejected.
2. **Sharp constants are independently re-certified in exact arithmetic.** Every numerical claim above is checked with `fractions.Fraction` interval arithmetic, geometric tail bounds for infinite sums/products, and rational enclosures of `e` and `sqrt(17)`; no floating-point value enters a certificate.
3. **Cross-thread qualification of "sharp".** The Corollary 102 constant `Phi_max = 0.0632457...` is the exact optimum of Corollary 102's coarse formula `min(1/2, 1/C_A)/Gamma`, but it is not the sharp constant of the full upward bootstrap: the index-resolved Theorem 101 formula strictly dominates it in the interior branch. The exact ratio is `C_{B,1} * min(varpi0/C_{B,1}, 1/C_A) / min(varpi0, 1/C_A)`, equal to `min(u/2, C_{B,1})` for `varpi0 = 1/2` and `u >= 2`. Corollary 102 is exact only in its boundary branch `u = 2` (or when the coarsest term binds); at its own interior optimizer `u = 2.40006...` the same-`m` slack ratio is `u/2 = 1.20003...`. Constant-`C_A` Theorem 101 optimization at the benchmark gives the certified kink value `0.1103821 < W(u_b) < 0.1103822` with `u_b = (5+sqrt(17))/2`, strictly larger than `Phi_max` by a factor above `1.74`.
4. **Finite-horizon sharpening.** For every finite number of levels `k`, the finite product `Gamma_k(m)` is strictly smaller than `Gamma_inf(m)`, so the exact finite-scale rate `Phi_k^*` is strictly larger than `Phi_inf^*` and the finite-scale optimizer satisfies `m_k^* < m_inf^*`. At the benchmark, `k = 1` has the exact rational optimum: boundary `m_1^* = 1`, `C_{B,1} = 3`, `Phi_1^* = 1/6`, and finite boundary threshold `K_1^{(1)} = 2` versus the infinite threshold `0.59417...`. Thus `Phi_max` is sharp as a uniform-in-`k` infinite-tower rate, not as a fixed finite-horizon optimum.
5. **Minimal missing lemma isolated.** On the main route the context factors exactly as `{H1, A'} union UG`, where `UG = (M1) and (M2) and (M3) and (M4)` is the level-uniform all-`f` intermediate-law Gram package. All six open leaves are syntactically irredundant (deleting any leaf blocks the root), and each has an exact witness showing that dropping it breaks the chain: constant `beta_0 > 1` (M1), constant `kappa = 1/2` (M2), vanishing margin `alpha_n = u - 1/n^2` with `C_B^{min}(n) -> 1 + u K_1 = 3 > 1` (M3), compact `U(1)` Villain and Gaussian bulk-patch tower failures (M4), coarsest-scale descent (H1), and the independent limit/nontriviality/regularity package (A'). Alternative sufficient packages replace `(M3)` by a quantitative no-margin condition or replace `(M2)` by a coherence bridge; both substitutes are themselves open for actual Wilson. Operational bottleneck: the operator leakage bound `(M2)` (with intermediate-law uniformity `(M4)`), since the known shell estimate `R_coh = O(n'^4)` yields only `kappa = O(1)` and cannot decay in `n`; `R_coh <= C n'^3` or a direct operator bound `kappa <= K_1/n` is required.

## 1. Dependency DAG: nodes, edges, contexts

The proof term is built from four node kinds:

- `OPEN`: named unproved measure-side inputs; each has empty premise list and context `{itself}`.
- `AXIOM`: internal `PROVED` algebra/analysis results; empty premise list and empty context.
- `QUOTE`: external quoted theorems (upward bootstrap, index-resolved propagation, gap theorem, descent, restricted diagonal range, abelian tower counterexample, diagonal-limit package); empty context and never derived internally.
- `DERIVED`: an application of a declared inference rule whose sorted premise statements exactly match the rule's declared inputs; its context is the union of its premises' contexts and its label is `PROVED-CONDITIONAL` iff that context is nonempty, otherwise `PROVED`.

### 1.1 Open leaves

| Leaf | Exact meaning |
|---|---|
| `H1` | Coarsest block-variable law satisfies `BP(n0, 1/2)` on all legal tori. |
| `M1` | All-`f`, level-uniform `beta_0 <= 1 + K0/n`. |
| `M2` | All-`f`, level-uniform `kappa <= K1/n`. |
| `M3` | Fixed margin `alpha <= 1 + a` with `a` fixed independent of level/torus/tuning. |
| `M4` | The same bounds hold uniformly on every intermediate non-Wilson tower law, torus, and tuning. |
| `A'` | Diagonal-limit existence, nontriviality, and uniform `Z`/AC regularity package. |
| `M2N2` | Stronger leakage `kappa <= K1/n^2` (alternative `n^{-2}` route). |
| `NM` | Quantitative no-margin condition `alpha_j <= 1 - c/n_{j-1}` with fixed `0 < c < 1` (replaces `M3`). |
| `WCOH` | Coherence bound `R_coh <= C n'^3` uniformly all-`g`, all-order, intermediate laws. |
| `AD` | Uniform fibre margin `alpha_D <= a_D`. |
| `WCOHH` | Sharp coherence bound `R_coh <= n'^3` (special `C = 1`). |

### 1.2 Routes and exact root contexts

| Route root | Open context | Content |
|---|---|---|
| `BP_COR102` | `{H1, M1, M2, M3, M4}` | Coarse Corollary 102 rate for `BP(n_k, Phi_max)`. |
| `BP_T101OPT` | `{H1, M1, M2, M3, M4}` | Index-resolved Theorem 101 rate optimized at constant `C_A` kink, certified `W(u_b) > 0.1103821`. |
| `BP_FINITEK` | `{H1, M1, M2, M3, M4}` | Finite-horizon sharpening; exact `k=1` rate `Phi_1^* = 1/6`. |
| `GAP_COR102` | `{H1, M1, M2, M3, M4, A'}` | Continuum gap `m_*^{Cor102} > 1.0956e-4`, `m_*^{imp} > 2.674805e-4` at `ell = 2`. |
| `GAP_T101OPT` | `{H1, M1, M2, M3, M4, A'}` | Theorem 101 gap `m_* > 1.912e-4`, `m_*^{imp} > 4.668e-4` at `ell = 2`. |
| `GAP_COR102_N2` | `{H1, M1, M2N2, M3, M4, A'}` | `n^{-2}` leakage branch; threshold `2.08344886...`. |
| `GAP_COR102_COH` | `{H1, M1, M3, M4, WCOH, AD, A'}` | Coherence bridge replaces `M2`: `kappa <= (C a_D/2)/n`. |
| `GAP_COR102_COHS` | `{H1, M1, M3, M4, WCOHH, A'}` | Sharp coherence bridge replaces `M2`: `kappa <= ((1+a)/2)/n`. |
| `GAP_COR102_NM` | `{H1, M1, M2N2, NM, M4, A'}` | No-margin branch replaces `M3` by `NM` and uses `n^{-2}` leakage. |

Representative rank layers (minimum number of inference steps from a source) are: open leaves rank 0; internal algebra and quoted theorems rank 0; split/tower nodes rank 1 to 2; uniform package rank 3; `BP` roots rank 4; gap roots rank 5. `dag_certificate.json` records the full topological order, all node statements, rule inputs/outputs, all root contexts, and the leaf-irredundancy table.

### 1.3 Kernel checks and corruption tests

The checker `validate_graph` performs the following hard validations:

1. Unique node identifiers; every premise exists; `OPEN`, `AXIOM`, and `QUOTE` nodes have no premises; `DERIVED` nodes have a known rule with exact input statement multiset and exact output statement.
2. Kahn topological sort succeeds (no cycle); every premise precedes its conclusion in the topological order.
3. Label discipline: `OPEN` leaves carry `OPEN`; `AXIOM` nodes carry `PROVED`; `DERIVED` nodes carry `PROVED-CONDITIONAL` exactly when their computed context is nonempty and `PROVED` otherwise.
4. Every declared root exists and has exactly its expected open-leaf context; every open leaf is a source (no incoming edges); no root has any open leaf among its forward descendants (a conclusion never derives one of its own assumptions).
5. Five corrupted variants are rejected: adding a back-edge from `GAP_COR102` to `S_TOWER_MAIN` creates a cycle; deriving `H1` from `GAP_COR102`; declaring the `GAP_COR102` context without `A'`; deriving quoted `Q_T101` from `GAP_COR102`; deleting `M4`. Each mutation makes `validate_graph` report an error.

## 2. Exact constants and certificates

All checks use pure Python 3 standard-library `fractions.Fraction`; infinite sums use explicit geometric tail bounds and infinite products use finite exact products times a rational tail majorant.

### 2.1 Closure, sharpness, and optimizer

Scalar block identities `beta = beta_0/(1 - kappa)` and `delta^2 = alpha beta kappa` are checked exactly on four rational blocks; the extremizer `(A,C,D,Bc) = (9/100, 1/10, 10/9, 99/1000)` gives `S = 81/1000`, `alpha = 1`, `beta_0 = 11/10`, `kappa = 1/10`, `beta = 11/9`, `delta^2 = 11/90`, frontier `77/60 = C_B^*(10)`. A diagonal general-block example gives `alpha = 4/3`, `beta = 2`, `beta_0 = 2`, `kappa = 1/4`, strictly below `beta_0/(1-kappa) = 8/3`, confirming that only the inequality is valid for general blocks. The scalar attainer `A = t K1 (n-K1)`, `C = K1`, `D = n/[t(n-K1)]`, `Bc = (1+K0/n) A` with `t = u - m` saturates `C_B^*` on five rational rows and the `n^{-2}` attainer saturates `C_B^{**}` on four rational rows.

For a dyadic tower `n_l = 2^l n0` and leakage exponent `p in {1,2}`, define `x_l = K1/n_l^p`, `u0 = 1+a`, `u = u0+m`, `r = u/m`. The sharp per-level closure is

`C_B(n_l;m) = (1 + K0/n_l) (1 + r x_l/(1 - x_l))`.

The exact product optimizer is governed by the strictly decreasing function

`q_p(m) = u * (u0 K1 / m) * sum_{l>=0} 1/(m n0^p 2^{pl} + u0 K1)`.

The unique interior maximizer solves `q_p(m*) = 1`; for `0 <= a < 1`, the boundary `m = 1-a` is optimal iff `q_p(1-a) <= 1`. Rational intervals for `q_p(m)` are computed from a finite exact sum plus the rigorous tail bounds

`M^{-L}/((m n0^p + u0 K1)(1 - 1/M)) <= tail <= M^{-L}/(m n0^p (1 - 1/M))`, `M = 2^p`.

Certified results at the benchmark `(K0,K1,n0,a) = (0,1,2,0)`:

| Object | Certified bracket / value | Check |
|---|---|---|
| `m*` (`p=1`) | `[1.400063625030, 1.400063625032]` | `q_1` sign bisection, exact `Fraction`. |
| `K_1^{*,ex}` | `0.59417 < K_1^{*,ex} < 0.59418` | `q_1(1,0.59417) < 1 < q_1(1,0.59418)`. |
| `Phi_max` | `[0.063245731872, 0.063245731872]` printed; `0.063245729 < Phi_max < 0.063245735` | finite product plus tail majorant. |
| `n^{-2}` boundary criterion | `q_2(1) < 1`, `sum x_l = 1/3 < 1/2` | exact geometric sum. |
| `n^{-2}` `Gamma`, `Phi` | `Gamma = 1.969260353668...`, `Phi = 0.253902435536...` | `Phi in (0.2538, 0.2540)`, near `0.2539024`. |
| `K_1^{**,ex}` | `2.0834 < K_1^{**,ex} < 2.0835` | `q_2` sign at rational endpoints. |
| `K1 = 5/2`, `p=2` interior | `q_2(1.115) > 1 > q_2(1.116)`; `0.076157706416 < Phi < 0.076157706553` | root bracket `m in (1.115,1.116)`. |

### 2.2 Finite-horizon sharpening

For finite `k`, `Gamma_k(m) = prod_{l=0}^{k-1} C_B(n_l;m) < Gamma_inf(m)` when `K1 > 0` (or `K0 > 0`), so the exact finite-horizon objective `Phi_k(m) = min(1/2, 1/(u0+m))/Gamma_k(m)` exceeds `Phi_inf(m)` pointwise. The finite-horizon stationary function is

`q_{p,k}(m) = u * (u0 K1/m) * sum_{l=0}^{k-1} 1/(m n0^p 2^{pl} + u0 K1) < q_p(m)`,

so its root satisfies `m_k^* < m_inf^*`; moreover `Phi_k(m_k^*) >= Phi_k(m_inf^*) > Phi_inf(m_inf^*)`. At `k = 1`, benchmark `(K0,K1,n0,a) = (0,1,2,0)`, the finite criterion gives `q_{1,1}(1) = 2 K1/(n0+K1) = 2/3 < 1`, so the boundary `m = 1` is optimal: `u = 2`, `C_{B,1} = 1 + 2*1/(2-1) = 3`, and `Phi_1^* = 1/(2*3) = 1/6 = 0.166666...`, exactly rational. The finite boundary threshold solves `2 K1/(2+K1) = 1`, giving `K_1^{(1)} = 2`, whereas the infinite criterion at `m=1` has `q_1(1) > 1` (checked by a 12-term exact lower bound), so the infinite optimizer is interior with `m* = 1.400063...`. Thus finite-horizon rates strictly dominate the limiting uniform-in-`k` rate.

### 2.3 Corollary 102 gap arithmetic and ceiling

Using exact rational enclosures `2.7182818 < e < 2.7182819` from the partial sum `sum_{j=0}^{30} 1/j!` plus tail `1/(30! * 30)`, at `ell = 2`:

- `m_*^{Cor102} = 16 Phi/(625 e^2 ell) > 1.0956e-4` (computed interval `[1.09560052e-4, ...]`);
- `m_*^{imp} = Phi/(16 e^2 ell) > 2.674805e-4`;
- `m_*^{imp}/m_*^{Cor102} = (1/16)/(16/625) = 625/256 = 2.44140625` exact;
- literal ceiling: `8/(625 e^2) < 9/3416 - (9/3416)^2/2 < log(3425/3416)`;
- improved ceiling: `log(3425/3416) < 9/3416 < 1/(32 e^2)`;
- literal Corollary 102 matching requires `varpi > 0.759 > 1/2` (impossible since `varpi <= 1/2`); the improved constant needs `0.311 < 16 e^2 log(3425/3416) < 0.3111`, below `1/2` but above the benchmark `Phi_max = 0.06325`.

For the Theorem-101 constant-`C_A` kink at the same benchmark: `sqrt(17)` is bracketed by exact squares at `1e-14` precision; `u_b = (5+sqrt(17))/2`, `m_b = (3+sqrt(17))/2`, and `W(u_b) = 1/(2 Gamma_inf(m_b))` is bracketed as `0.1103821 < W(u_b) < 0.1103822`. At `ell = 2` this gives `m_* > 1.912e-4` and `m_*^{imp} > 4.668e-4`, certified in `Fraction`.

## 3. Non-circularity and sharpness qualification for Corollary 102

### 3.1 Exact comparison with index-resolved Theorem 101

Let `Gamma_j = prod_{i=j}^k C_{B,i}`. The quoted index-resolved bootstrap gives

`varpi_k^{101} = min(varpi0/Gamma_1, min_{1<=j<=k} 1/(C_{A,j} Gamma_{j+1}))`,

whereas Corollary 102 keeps only `C_{A,j} <= C_A` and `Gamma_j <= Gamma`, giving `varpi_k^{102} = min(varpi0, 1/C_A)/Gamma_1`. Under constant `C_A = u` and `C_{B,j} >= 1`, `Gamma_{j+1}` is nonincreasing in `j`, so the inner minimum is at `j = 1`:

`varpi_k^{101} = (1/Gamma_2) min(varpi0/C_{B,1}, 1/u)`,

and the exact ratio is

`varpi_k^{101}/varpi_k^{102} = C_{B,1} * min(varpi0/C_{B,1}, 1/u) / min(varpi0, 1/u) >= 1`.

For `varpi0 = 1/2` and `u >= 2`, the ratio equals `min(u/2, C_{B,1})`: it equals `1` at `u = 2` for every `C_{B,1} >= 1`, and exceeds `1` in the interior branch `u > 2` whenever `C_{B,1} > 1`. At the Corollary 102 optimizer `m* = 1.4000636...`, `u = 2.4000636...`, `C_{B,1} = 1 + r K1/(n0-K1) = 2.71425...`, so the same-`m` ratio is exactly `u/2 = 1.20003...`. At the Theorem 101 kink `u_b = (5+sqrt(17))/2`, `C_{B,1} = u_b/2`, and `W(u_b) > 0.1103821`, more than `1.74` times `Phi_max`.

**Qualification for the ledger item.** `Phi_max = 0.0632457...` is proven sharp for Corollary 102's coarse constant-`C_A` single-`Gamma` formula; it is not the sharp rate of the full upward bootstrap, because Theorem 101 is its parent theorem with a strictly larger value in the interior branch. Corollary 102 is exact only in its boundary branch `u = 2` (or under the coarsest-binding regime `varpi0 <= 1/C_A` with level-1 product dominating). A companion level-dependent `C_{A,j}` optimization is a further refinement lane; the DAG here accept any proven `varpi` at the `H2` node and therefore does not assume a constant-`C_A` optimum for its validity.

### 3.2 Why the DAG is non-circular

The DAG has no edge from any conclusion (`BP_*`, `GAP_*`) into any upstream algebra, quoted theorem, or open leaf. Formally: every `OPEN`, `AXIOM`, and `QUOTE` node has empty premise list; the Kahn topological order strictly places premises before conclusions; the forward descendant set of every root contains no open leaf; all strongly connected components are singletons. The "descent" quote `Cor. 96` (fine-scale `BP` contains coarsest-scale `BP` for block-variable laws) implies that the `H1` leaf is necessary in a strong sense for a proof along the tuning, but descent is used only as a meta-level minimality witness and is not a premise of the upward derivation, so it creates no cycle. The restricted diagonal range (`Cor. 166`, `L <= exp(2^k/(17k))`, `k >= 12`, `beta_W <= k+2`) explains why `H1` remains open on all tori: the proven range has a finite `L` ceiling (`2^12/(17*12) = 4096/204 < 21` in the exponent at `k=12`) and is restricted to diagonal tori; it cannot supply the all-tori leaf.

## 4. Minimal missing lemma and component irredundancy

**Isolation.** For the main gap root, the computed context is exactly `{H1, A', M1, M2, M3, M4}`, which factors as `{H1, A'} union UG` with `UG = M1 and M2 and M3 and M4`. `UG` is the single minimal missing Gram package: it is sufficient for every dyadic split at every level and every intermediate law, and it is the smallest conjunction of Gram-side measure inputs used by the proof term. `H1` (coarsest BP) and `A'` (diagonal limit, nontriviality, uniform regularity) are logically independent side leaves required by the upward step and the continuum-gap step respectively.

**Syntactic irredundancy.** Removing any one of the six leaves makes the gap root underivable in the kernel (recomputation without the leaf fails to validate the dependent rule at its first use). The checker records `leaf_irredundancy = {H1: true, A': true, M1: true, M2: true, M3: true, M4: true}`.

**Semantic irredundancy witnesses.** Each leaf is also broken by an explicit model or quoted theorem when dropped:

| Dropped leaf | Exact witness / obstruction | Consequence |
|---|---|---|
| `M1` | Scalar block `A=1, C=0, D=1, Bc=3/2`: `beta_0 = 3/2`, `kappa = 0`, `C_B = 3/2` at every level. | `prod C_B >= (3/2)^k -> infinity`; no finite `Gamma`. |
| `M2` | Scalar block `A=1, C=1, D=2, Bc=1`: `kappa = 1/2`, `beta_0 = 1`, `beta = 2`. | `prod C_B >= 2^k -> infinity`; no finite `Gamma`. |
| `M3` | Vanishing margin `u = 2, K0 = 0, K1 = 1`, `alpha_n = 2 - 1/n^2`, `beta_0 = 1`, `kappa = 1/n^2`: `C_B^{min}(10) = 3.020202...`, `C_B^{min}(100) = 3.000200...`, `C_B^{min}(1000) = 3.000002...`, limit `1 + u K1 = 3 > 1`. | No `C_B = 1 + K/n` can hold for large `n`; fixed margin or a quantitative `c/n` gap is required. |
| `M3` (no-margin feasibility) | Product-Haar lower bound `alpha >= n/(n+1) > 1 - 1/n` for every finite `n` (exact for tested `n`). | Any quantitative bound `alpha <= 1 - c/n` with `c >= 1` is impossible; only `0 < c < 1` remains open. |
| `M4` | Quoted compact `U(1)` Villain tower at `beta_k = 50k` (coarsest block BP holds, top fine BP fails for every `varpi > 0`), and quoted gauge-invariant Gaussian `U(1)` bulk patch with `R_patch = 1.03056... > 1`. | No theorem for arbitrary non-Wilson intermediate laws; uniformity over the actual SU(2) intermediate laws is a genuine extra leaf. |
| `H1` | Quoted descent `Cor. 96`: any fine-scale `BP` along the tuning contains coarsest-scale `BP` for block-variable laws; the quoted `Cor. 166` supplies only the restricted diagonal range with finite `L` ceiling. | Coarsest `BP` cannot be removed; all-tori `H1` remains open. |
| `A'` | Quoted definition-level package: diagonal-limit existence, nontriviality, uniform `Z`/AC regularity. | Finite-torus transfer gap does not yield a continuum limit, vacuum, or nontriviality without `A'`. |

**Alternative sufficient packages.** The DAG also certifies two alternative replacement routes with exact contexts:

1. **No-margin route** (`GAP_COR102_NM`): replace `M3` and the `n^{-1}` leakage by `NM` (`alpha_j <= 1 - c/n_{j-1}`, fixed `0 < c < 1`) and `M2N2` (`kappa <= K1/n^2`). The sharp no-margin constant is `C_B(n) = 1 + K_no(n)/n` with `K_no(n) -> K0 + K1/c`, giving `Gamma_no = prod_m (1 + K_no(n_m)/n_m)` and `varpi_no = 1/(2 Gamma_no)`. This route avoids `M3` but requires quantitative `c < 1` (feasible regime open) and the stronger `n^{-2}` leakage bound.
2. **Coherence routes** (`GAP_COR102_COH`, `GAP_COR102_COHS`): replace `M2` by coherence plus fibre margin. The bridge `R_coh <= C n'^3` with uniform `alpha_D <= a_D` gives `kappa <= (C a_D/2)/n` (with `n' = 2n`), yielding `K1 = C a_D/2`; the sharp `C=1` variant with `alpha <= 1+a` gives `kappa <= ((1+a)/2)/n`, i.e. `K1 = (1+a)/2`, and meets the leading boundary threshold `K1^*` iff `n0 >= 2(1+a)^2/(1-a)^2`. Both coherence bounds and uniform `alpha_D` are open for actual Wilson.

**Operational bottleneck.** Across currently known actual-Wilson estimates, the weakest leaf is the operator leakage bound `(M2)` on intermediate laws `(M4)`: the known shell constant `R_coh = O(n'^4)` inserted into `kappa <= alpha R_coh/n'^4` gives only `kappa = O(1)` independent of `n`, which is precisely the constant-`kappa` divergent witness above and cannot supply any `n^{-1}` or `n^{-2}` decay. One power of coherence gain (`R_coh <= C n'^3`) or a direct all-`f` operator bound `kappa <= K1/n` (or `K1/n^2`) is the minimal analytic input needed to cross this bottleneck. This is a diagnostic within the proved chain, not a claim that actual Wilson satisfies or violates it.

## 5. Cross-thread matrix and scope audit

- **What moves.** The targeted ledger item moves from `OPEN` to `PROVED-CONDITIONAL`: the full conditional Corollary 102 chain is exhibited with exact constants, an acyclic proof-carrying DAG, exact assumption contexts, and five alternative route contexts. The algebra, optimizer, boundary thresholds, finite-horizon constants, and ceiling inequalities are `PROVED` (exact rational certificates) or `NUMERICAL` (printed decimals of exact brackets).
- **What stays open.** Actual 4D SU(2) Wilson `(H1)`, `(M1)-(M4)`, `A'`, uniform coherence `R_coh <= C n'^3`, uniform `alpha_D`, and the quantitative no-margin condition with feasible `c < 1`; mass gap, continuum existence, and any Clay-level statement.
- **No toy-to-Wilson leak.** Scalar blocks, finite-product optimizers, single-edge sector bounds, product-Gaussian/coherence testbeds, and abelian `U(1)` counterexamples are labelled as algebra, model, or obstruction only; none is presented as an actual 4D SU(2) Wilson theorem.
- **Inherited constants audited.** The sharp scalar closure, extremizer, exact general-block threshold, boundary thresholds, `n^{-2}` benchmark, Corollary 102 ceiling, and `625/256` ratio all reproduce exactly. The erratum `beta = beta_0/(1-kappa)` for general blocks is confirmed as an inequality only (`beta > 2` versus `8/3`; only `<=` used in the valid chain). The single-edge sector intermediate expression `1/((n')^2 + 2n' + 1)` is a typo for `1/(2n'+1)^2 = 1/(16n^2+8n+1)` (value `1/81` versus `1/25` at `n'=4`), with final leakage bound `<= 1/(16n^2)` unaffected; recorded as a model calibration, not a Wilson input. The `/4` leading threshold versus `/16` old lossy threshold and the distinction between leading threshold and exact finite-product threshold `K1^{*,ex}` are preserved.
- **Credit.** Internal mathematical inputs are the prior sharp SDPI Gram reports and the index-resolved comparison report; external context only (quoted theorems and comparators, no files copied): One Cube v7 Theorem 101, Corollary 102, Corollary 166, Corollary 96, and Definition 44; Shoal issues; no unlicensed material reproduced.

## 6. Files and reproduction

Run from this report's directory:

```sh
python3 checks.py
```

Expected tail: `SUMMARY PASS=... FAIL=0`. The script writes `checks.log` and `dag_certificate.json`. Everything is deterministic pure Python 3 standard library with exact `Fraction` arithmetic; no file reads except the optional public-safety self-scan of `REPORT.md`.

| File | Content |
|---|---|
| `REPORT.md` | Public report and Integrator card. |
| `checks.py` | Exact certificates, DAG builder/kernel, corruption tests, public-safety scan. |
| `dag_certificate.json` | Nodes, rules, topological order, rank layers, root contexts, leaf irredundancy, corruption-test outcomes. |
| `checks.log` | Captured PASS/FAIL log from the deterministic run. |

## 7. Exact label ledger

- `PROVED`: finite algebra identities and scalar saturation; exact general-block strictness example; exact optimizer monotonicity, uniqueness, and boundary criterion; rational interval certificates; all DAG kernel validations, context calculations, topological acyclicity, and corruption rejections; ceiling certificates; finite-horizon `k=1` exact optimum and threshold.
- `PROVED-CONDITIONAL`: every root derivation of the SDPI-to-Corollary 102 / Theorem 101 propagation chain and continuum-gap conclusions under their exact named open contexts `{H1, M1, M2, M3, M4}` and `{H1, M1, M2, M3, M4, A'}`, plus coherence and no-margin alternative contexts.
- `NUMERICAL`: printed decimal brackets for `m*`, `Phi_max`, `Phi_n2`, `W(u_b)`, `m_*`, and required `varpi`; every printed bracket is backed by exact rational comparisons.
- `COUNTEREXAMPLE` / `OBSTRUCTION`: constant-`beta_0`, constant-`kappa`, vanishing-margin, and `c >= 1` witnesses; quoted abelian and Gaussian-patch non-Wilson tower obstructions; the one-power coherence exponent gap.
- `QUOTE`: upward bootstrap Theorem 101, Corollary 102, continuum-gap theorem, index-resolved comparison, descent Corollary 96, restricted diagonal Corollary 166, `U(1)` Villain tower, Definition 44 package.
- `OPEN`: actual 4D SU(2) Wilson `(H1)`, `(M1)-(M4)`, `A'`, coherence `R_coh <= C n'^3`, uniform `alpha_D`, quantitative no-margin `alpha_j <= 1 - c/n` with feasible `c < 1`, mass gap, and continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
