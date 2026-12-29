# Exact theorem normal form, canonical shortest proof chain, and isolated failing lemma for 4D SU(2) Yang-Mills

## Summary

The actual 4D SU(2) Wilson existence-plus-mass-gap target is stated in an exact quantifier normal form with explicit uniformity clauses, and its shortest proof chain is assembled as an acyclic 41-name / 16-rule AND-OR contract graph. In that contract the shortest OS-plus-gap chain uses **6 open leaves**, the scalar Wightman-plus-gap chain uses **7**, the all-field Wightman/Clay chain uses **11**, the OS-independent block-averaging gap uses **4**, and the bridge combining OS existence with the Wall-II gap uses **11**. The exact minimal open-leaf bundles and minimal blocking cut sets are recomputed by exact enumeration, the node census is reconciled (41 unique names = 28 pure open leaves + 1 hybrid `E_HYP` that is both an open leaf and a derived rule output + 2 base nodes + 10 other derived nodes; 29 open-leaf tokens), and the shortest chain is proved rigid (no shorter proof exists in the rule system). The single analytic leaf on the shortest chain carrying an unproved displayed inequality is isolated as `R47`; its residual missing lemma is the source-use reading of Balaban `(B4)` (or, if the literal all-window lower bound is insisted upon, the sharp threshold `2E+e_*<A`), with an exact rational failure witness in the state-dependent DS1/DS2 parameter class. A companion pure standard-library certificate runs 48 exact checks with 0 failures.

**Scope.** The finite graph algebra, exact rational/fixed-point interval arithmetic, and source-locked theorem schemas below are exact; **no actual 4D SU(2) Wilson existence, continuum, Wightman-reconstruction, mass-gap or Clay theorem is proved or refuted**, and every concrete actual-Wilson input remains open. Model-parameter counterexamples are confined to the DS1/DS2 class and are never promoted to Wilson dynamics.

---

## 1. Exact theorem normal form: quantifiers and uniformity

Fix `G = SU(2)` with the fundamental representation, block factor `L >= 2`, coupling parameter `h`, and the exact-shooting Wilson family `(Lambda_N, a_N = L^{-N}, beta_N(h))` with `beta_N(h) = h + c_G N log L + O((log N)^{21})`, `c_G = 11/(3 pi^2)`. For integer box side `S`, let `Z_N(S)` be the finite-box partition function and define the Smith defect
`D_N(h; S) := 16 log Z_N(S) - log Z_N(2S)`.

Elementary hypotheses:

- **One-sided seed `E^+`** (source-faithful): `EXISTS ell0 in 2 M_B N, EXISTS K >= 1, FORALL N >= K: D_N(h; ell0) <= 2/137`. Equivalently `D_infty(h;ell0) < 2/137`, or the one-cutoff form `D_K <= 3/274` with `C_B e^{-dK} <= 1/274` (`3/274 + 1/274 = 2/137`).
- **Two-sided seed `E^{±}`**: the same with `|D_N(h; ell0)| <= 2/137`. `E^{±}` implies `E^+`; the converse fails in the abstract positive-partition class (`log Z_r ≡ -1/15`, `D_r ≡ -1`).
- **Terminal clustering `E_HYP`** (Hypothesis 10.16): `EXISTS m > 0` such that terminal clustering holds at rate `m` in every coordinate direction. It is exactly equivalent to the spectral-gap statement `ker H = C Omega` and `spec(H) subset {0} union [m, infinity)` for every `0 < m <= Delta_perp`. The one-sided seed implies `E_HYP` one-way; no converse is proved.
- **Dyadic sides:** `ell_N = 2^{j_N} ell0` with `j_N -> infinity` and `N 2^{-j_N} -> 0`; `ell0` is fixed independently of `N`.
- **Constructible UV node `UV_FEAS_ETA`:** choose `beta_B = 1/7`, then `gamma > 0` small such that `eta = C_1 phi(gamma) <= A_L/2` and `D_eta G_eta <= R1(1/7) = 15/49`, where `phi(g) = g^2(1+log(1/g))^{20}`, `D_eta = A_L+eta+2E`, `rho_eta = (2E-A_L+eta)_+`, `delta_eta = min(A_L-eta, 2E)`, `G_eta = 1/(gamma^{-2}+delta_eta)`.

### 1.1 Shortest OS-plus-gap target `T_OS`

There exist `L >= 2`, `h`, `ell0 in 2 M_B N`, `K >= 1`, sequences `(j_N)_{N>=K}`, `(N_r)_{r>=1}`, `(S_n)_{n>=1}`, a separable Hilbert space with vacuum `Omega`, translation semigroup `U`, Hamiltonian `H >= 0`, and `m > 0` such that:

1. `FORALL N >= K`: `D_N(h; ell0) <= 2/137` (or one of the alternative E-supply routes), `j_N -> infinity`, `N 2^{-j_N} -> 0`, and `a_{N_r} = L^{-N_r} -> 0`;
2. along `r`, the renormalized gauge-invariant Schwinger functions converge to `(S_n)` satisfying OS0-OS4: analyticity, reflection positivity, Euclidean covariance, regularity, temperedness, derivative/contact extension, nontriviality and the scalar short-distance law, with a scalar dictionary containing the curvature density and renormalized gauge-invariant local fields;
3. `0 < m <= Delta_perp` with the quantitative uniform rate
   `Delta_perp >= m_{ell0} := ell0^{-1} log(1/q_exp) > 363/(50000 ell0)`,
   `C_exp = 68.004180688439417...`, `q_exp = (2/137) C_exp = 0.992761761875... < 1`;
4. **finite-volume uniformity:** for every `j >= 0` and every `N >= K`, on the spatial tori of side `2^j ell0`,
   `gap(H_{T^(j)}) >= ell0^{-1} log(1/q_exp) > 363/(50000 ell0)` and
   `theta(2^{j-1} ell0 / a_N) <= (2/C_exp) q_exp^{2^{j-1}}` for `j >= 1`.

Quantifier normal form: `EXISTS (ell0, K, j_N, N_r, S_n, Hilbert space, Omega, U, H, m) FORALL (N >= K, j >= 0, r, test functions, OS domain elements)`. The constants `ell0`, `K`, `m`, and the rate lower bound do not depend on `N`, `j`, `r`, or test functions. Open frontier: `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_SEED}` (6 leaves); the other size-6 bundles replace `E_SEED` by `CB0`, `CB1`, or `UPT`.

### 1.2 Scalar Wightman-plus-gap target `T_WS`

Same data and clauses as `T_OS`, and in addition scalar `O(4)` covariance on tests vanishing on coincidence diagonals, the Poincaré representation, and the scalar Wightman axioms with gap on the scalar sector; the stress tensor is supplied by the `I2` node (the OPE input `I1` is not an ancestor). Open frontier: `OS5 union {E_SEED, I2}` (7 leaves; five size-7 bundles with one of `{E_HYP, E_SEED, CB0, CB1, UPT}`).

### 1.3 All-field Wightman / Clay target `T_WA`

Same data and clauses as `T_OS` (or spectral gap via `E_HYP`), and in addition:

5. frame inputs `SD_FRAME` (two-frame Schwinger-Dyson), `WARD_FRAME` (frame-list Ward identity), `AN_FRAME` (two-frame annulus/analyticity);
6. `SHARP_TIME` (sharp-time operator fields and spatial-coincidence contacts), the stress-energy tensor, and all-field Wightman axioms for all Schwartz test functions: temperedness, Poincaré covariance, spectral condition, Hermiticity, spacelike locality, positivity, cyclic vacuum;
7. the Wightman reconstruction theorem gives the QFT with `ker H = C Omega` and `spec(H) subset {0} union [m, infinity)` for some `m > 0`.

Extending from SU(2) to all compact simple groups adds one leaf `ALL_G_LIFT` (shortest bundle 12). Open frontier (spectral-gap formalization): 7 bundles of sizes `[11,11,11,11,11,13,15]` = `OS5 union {I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` union one of `{E_HYP, E_SEED, CB0, CB1, UPT}` (size 11), the 3-leaf polymer route (size 13), or the 5-leaf O4/pinning route (size 15); 25 minimal cuts.

### 1.4 Independent Wall-II gap targets

- **`GAP_H2` (4 leaves):** assume the quoted One-Cube diagonal implication: there exist a diagonal tower and constants `C_A < infinity`, `Gamma < infinity` with `FORALL j: C_{A,j} <= C_A` and `FORALL j <= k: prod_{i=j}^k C_{B,i} <= Gamma`; `varpi = min(1/2, 1/C_A)/Gamma > 0`; `n_k -> infinity`; the diagonal Def.-44 limit exists and is nontrivial; uniform `Z_k`/AC regularity holds; then every Def.-44 limit has continuum gap `m_*^imp = varpi/(16 e^2 ell) <= 1/(32 e^2 ell) = 0.004229228.../ell`. The coarse `BP(n0,1/2)` input `H1` is open along the actual tuning; the quoted external corollary supplies it only on a bounded strong-coupling tower range. Frontier `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; 4 singleton cuts. This route uses none of the OS, E or reconstruction inputs.
- **`BRIDGE_H2` (11 leaves):** `OS_BASE AND GAP_H2 AND FB AND RB`; unique bundle `OS5 union {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`; 11 singleton cuts.
- No accepted rule derives `H2` from `E` or `E` from `H2`; no model-class node appears in any actual-Wilson ancestry.

---

## 2. Canonical shortest proof chain

The contract graph has 41 unique names: **28 pure open leaves + 1 hybrid `E_HYP` (open leaf OR derived from `E_PLUS`) + 2 base nodes (`BAL_PRINT`, `UV_FEAS_ETA`) + 10 other derived nodes**; 29 open-leaf tokens; 16 rules; 43 unique support edges; acyclic (41/41 in a topological order). Here `BAL_PRINT` is imported printed input (Balaban's printed package with formal citation patches only) and `UV_FEAS_ETA` is constructible; neither is an open bundle member.

Rules:

- `BAL_PRINT AND B5_READING AND B6_READING AND SMITH_4.5 AND SMITH_5-11 -> BAL_FULL`
- `BAL_FULL AND R47 AND UV_FEAS_ETA -> OS_BASE`
- `E_SEED -> E_PLUS`; `CB0 -> E_PLUS`; `CB1 -> E_PLUS`; `UPT -> E_PLUS`; `CF_SN AND REF_KP AND L7_TAIL_TRUNC -> E_PLUS`; `O4a AND O4bplus AND O4c AND UNIF_C2 AND V4_P -> E_PLUS` (six E-supply routes)
- `E_PLUS -> E_HYP` (one-way)
- `OS_BASE AND E_PLUS -> GAP_SEED`
- `H1 AND H2_DIAG AND DEF44_DIAG AND REG_Z_AC -> GAP_H2`
- `OS_BASE AND GAP_H2 AND FB AND RB -> BRIDGE_H2`
- `OS_BASE AND E_HYP AND I2 -> E1_SCALAR -> WIGHTMAN_SCALAR`
- `OS_BASE AND E_HYP AND I2 AND SD_FRAME AND WARD_FRAME AND AN_FRAME -> E1_FRAME`
- `E1_FRAME AND SHARP_TIME -> WIGHTMAN_ALL`

Explicit shortest chains:

1. **Chain A (`T_OS`, 6 leaves):** four reading leaves + imported `BAL_PRINT` -> `BAL_FULL`; with `R47` and constructible `UV_FEAS_ETA` -> `OS_BASE`; with `E_SEED` -> `E_PLUS` -> `E_HYP` -> `GAP_SEED`, giving gap `>= ell0^{-1} log(1/q_exp) > 363/(50000 ell0)` and `spec(H) subset {0} union [m_{ell0}, infinity)`. Open leaves: `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_SEED}`.
2. **Chain B (`T_WS`, 7 leaves):** Chain A plus `I2` -> `E1_SCALAR` -> `WIGHTMAN_SCALAR`.
3. **Chain C (`T_WA` / Clay, 11 leaves):** Chain B plus `SD_FRAME, WARD_FRAME, AN_FRAME` -> `E1_FRAME`; plus `SHARP_TIME` -> `WIGHTMAN_ALL`. The gap conjunct adds no extra leaf (either `E_HYP`, equivalent to spectral gap, or the same `E_PLUS` route feeds `GAP_SEED`).
4. **Chain D (`GAP_H2`, 4 leaves):** `H1 AND H2_DIAG AND DEF44_DIAG AND REG_Z_AC -> GAP_H2`.
5. **Chain E (`BRIDGE_H2`, 11 leaves):** `OS_BASE` five leaves, `GAP_H2` four leaves, `FB`, `RB` -> `BRIDGE_H2`.

### 2.1 Exact bundles and minimal blocking cuts

A bundle is an inclusion-minimal set of open leaves whose closure derives the target; a cut is an inclusion-minimal set of open leaves meeting every bundle (closing them blocks the target).

| Target | Bundles | Sizes | Cuts | Exact cut decomposition |
|---|---:|---|---:|---|
| `OS_BASE` | 1 | `[5]` | 5 | 5 singletons, one per leaf of `OS5` |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 | 15 size-6 sets `{E_SEED,CB0,CB1,UPT,x,y}`, `x` in polymer 3, `y` in O4 5 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | 5 OS singletons + 15 size-6 E-supply cuts `{E_SEED,CB0,CB1,UPT,x,y}` |
| `GAP_H2` | 1 | `[4]` | 4 | 4 singletons: `{H1},{H2_DIAG},{DEF44_DIAG},{REG_Z_AC}` |
| `BRIDGE_H2` | 1 | `[11]` | 11 | 11 singletons of the unique bundle |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | 6 singletons (`OS5` + `I2`) + 15 size-7 E-supply cuts adding `E_HYP` |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | 10 singletons (`OS5` + `I2` + three frame leaves + `SHARP_TIME`) + 15 size-7 E-supply cuts adding `E_HYP` |

**Chain rigidity.** Every proof in the rule system of `GAP_SEED` uses at least 6 open leaves; of `WIGHTMAN_SCALAR` at least 7; of `WIGHTMAN_ALL` at least 11; of `GAP_H2` at least 4; of `BRIDGE_H2` at least 11. No target is derivable from the base nodes alone. Every proof must meet the exact minimal cut family of its target.

### 2.2 Gap-conjunct normal form

The gap conjunct has two formalizations that share shortest size 11 and cut count 25 but differ in bundle and cut structure:

- **Spectral-gap formalization** (`WIGHTMAN_ALL` with `E_HYP` equivalent to spectral gap): 7 bundles `[11,11,11,11,11,13,15]`; 25 cuts (10 singletons + 15 size-7 E-supply cuts). The `E_HYP`-only 11-leaf bundle suffices.
- **Constructive-gap formalization** (`WIGHTMAN_ALL AND GAP_SEED`): 6 bundles `[11,11,11,11,13,15]` (one E-supply route each); 25 cuts (10 singletons + 15 size-6 E-supply cuts without `E_HYP`). The `E_HYP`-only bundle is not sufficient for `GAP_SEED` because no rule maps `E_HYP` back to `E_PLUS`; adding an `E_PLUS` route to it is non-minimal since the route already supplies `E_HYP`.

---

## 3. Exact leaf status and isolated failing lemma

Of the 29 leaf tokens, 28 are open hypotheses and one (`R47`) is a proof sketch with gaps; no leaf is proved. `BAL_PRINT` is imported printed input and `UV_FEAS_ETA` is constructible. The smallest open leaf sets and their exact single missing hypotheses:

| Input | Status | Exact missing lemma / hypothesis | Cut/bundle role |
|---|---|---|---|
| `R47` | proof sketch with gaps | Source-use reading `(R47-SRC)`: Balaban `(B4)` uses only eta-band comparisons/summation, the upper-half bound at every step, and the lower half on windows `m >= n0 = ceil(8E/A_L)`; if the literal all-window lower bound `(LIT)` is required instead, the missing input is `2E+e_* < A` (fixed `A/4` bound: `2E+e_* <= 3A/4`) | singleton cut of `OS_BASE`; in every OS-based bundle |
| `E_SEED` | open | One-sided seed `E^+`: `EXISTS ell0 in 2M_B N, K>=1; FORALL N>=K: D_N(h;ell0) <= 2/137` | in the four size-6 `GAP_SEED` bundles; singleton cut of `GAP_SEED`; not implied by `E_HYP` |
| `E_HYP` | open (hybrid leaf/derived) | Hypothesis 10.16: `EXISTS m>0` terminal clustering; equivalent to spectral gap; one-way from `E_PLUS` | E-route leaf in 7-/11-leaf bundles; not sufficient for `GAP_SEED` |
| `H1` | open | Coarse `BP(n0,1/2)` along actual tuning; quoted external corollary only on its bounded strong-coupling range | singleton cut and bundle member of `GAP_H2`, hence `BRIDGE_H2` |
| `H2_DIAG` | open | Diagonal `(H2)_diag` with uniform `C_A`, product bound `Gamma`: `EXISTS C_A<inf, Gamma<inf; FORALL j C_{A,j}<=C_A; FORALL j<=k prod C_{B,i}<=Gamma` | singleton cut and bundle member of `GAP_H2`/`BRIDGE_H2` |
| `DEF44_DIAG` | open | Diagonal Def.-44 limit exists and is nontrivial (`H != C Omega`) | singleton cut and bundle member of `GAP_H2`/`BRIDGE_H2` |
| `REG_Z_AC` | open | Uniform renormalization / AC regularity and uniform `Z_k` along the tower | singleton cut and bundle member of `GAP_H2`/`BRIDGE_H2` |
| `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11` | open | Source-reading audit obligations for Balaban `(B5)`, `(B6)` and Smith Sections 4.5, 5-11 | four singleton cuts of `OS_BASE` and every OS-based target; no displayed failed inequality |
| `I2` | open | Increment-birth / stress-Ward input; alternative four-root route replaces it at cost three extra leaves | singleton cut of `WIGHTMAN_SCALAR` and `WIGHTMAN_ALL` |
| `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` | open | Two-frame Schwinger-Dyson, frame-list Ward identity, two-frame annulus/analyticity, sharp-time/spatial-coincidence contacts | four singleton cuts of `WIGHTMAN_ALL` only |
| `CB0`, `CB1`, `UPT`, polymer 3, O4 5 | open | Alternative sufficient E-supply routes | E-supply cut family: size 6 (15 cuts) for `GAP_SEED`; add `E_HYP` for size 7 (15 cuts) for `WIGHTMAN_ALL` |
| `BAL_PRINT` | imported printed input | Printed Balaban package (B1)-(B6) with formal citation/wording patches | base node, never in an open bundle |
| `UV_FEAS_ETA` | constructible | Choose `beta_B=1/7`, then `gamma` small with `eta=C_1 phi(gamma)<=A_L/2` and `D_eta G_eta<=15/49` | base node, never in an open bundle |

### 3.1 Exact obstruction for `R47`

In the actual state-dependent DS1/DS2 parameter class (`A=A_L>0`, `E>=0`, `C_1>=0`, `gamma>0`, `eta=C_1 phi(gamma)<=A/2`, `v=gamma^{-2}`), let `e_*` be the unique fixed point in `(0,eta)` of `e = eta r(1+(A-e)/v)`, `r(x) = x^{-1}[(1+(1/2)log(vx))/(1+(1/2)log v)]^{20}`. Every admitted history ending at `h >= v+2E` satisfies `u_j >= v+A-e_*` and increment floor `u_j-u_{j+1} >= A-2E-e_*`. Consequently:

- the fixed lower bound `u_k-u_N >= (A/4)(N-k)` for all `0<=k<N` and all histories holds **iff** `2E+e_* <= 3A/4`;
- the positive all-window linear bound `(LIT)` (a fixed `c>0` with `u_k-u_N >= c(N-k) log L` for all `0<=k<N`) holds **iff** `2E+e_* < A`;
- worst-case over admissible `C_1` (`bar_e_* = e_*(eta=A/2)`): the two thresholds become `E <= 3A/8 - bar_e_*/2` and `E < A/2 - bar_e_*/2`, both strictly above the relaxed-class thresholds `A/8` and `A/4`.

Explicit rational failure witness: `A=4`, `v=10^9`, `E=101/100`, `eta=2`, `e_*=99/50`; the history has `b_0=501/100`, `b_1=99/50`, `epsilon_0=0`, `epsilon_1=-99/50`, `u_2=h_1=10^9+101/50`, `u_1=u_2`, `u_0=10^9+703/100`. Then `2E+e_* = 4 = A`, so `(LIT)` fails at equality and the fixed `A/4` bound fails (`4 > 3`). At the main tuple `A=E=10^11`, `gamma=10^{-6}`, `eta=A/4`, the history `b_0=2*10^11`, `b_1=-10^11`, `epsilon=0`, `u_2=1.2*10^12`, `u_1=1.1*10^12`, `u_0=1.3*10^12` satisfies DS1/DS2 and has `u_1-u_2=-10^11<0`.

Therefore the literal all-window lower bound cannot be derived from the printed DS1/DS2 inputs alone in the sharp regime; the exact residual missing lemma is the source-use reading `(R47-SRC)`.

---

## 4. Certified constants

- `C_*=1708/25`, `q_*=3416/3425`, `1-q_*=9/3425`, `3/274+1/274=2/137`, `512/35072=2/137`.
- Exact-envelope recursion `b_0=1`, `c_k=Phi(b_k s)/s^2`, `b_{k+1}=2b_k+c_k s`, `C_exp=8c_0+4c_1+2c_2+c_3` at `s=2/137`, `Phi(u)=-log(1-(e^u-1)^2/2)`, recomputed in outward fixed-point rational intervals: `C_exp` lies inside `(68004180688439417043, 68004180688439417044)/10^18` (central `68.004180688439417...`).
- `q_exp=(2/137)C_exp` in `(0.9927,0.9928)`, `1-q_exp > 0.007237`, `-log q_exp > 7264561/10^9 = 0.007264561 > 363/50000 = 0.00726 > 93/20000 > 23/5000 > log(3425/3416) = 0.002631195787865...`; improvement factor `(363/50000)/(93/20000) = 242/155`.
- Fallback `C_new = 426149/6250`, `q_new = 426149/428125`, `1-q_new = 1976/428125 > 23/5000`.
- UV transfer `R1(1/7) = 15/49`, `R2(1/7) = 15/64`; coarse one-bound recipe counterexample `D'gamma^2=15/49` with `2E gamma^2=180/637 > 15/64` (two-bound `UV_FEAS_ETA` unaffected).
- Wall-II: `varpi = min(1/2,1/C_A)/Gamma <= 1/2`, equality iff `C_A <= 2` and `Gamma = 1`; `m_*^imp <= 1/(32 e^2 ell) = 0.004229228.../ell`; `m_* <= 8/(625 e^2 ell) = 0.001732292.../ell`; `m_*^imp/m_* = 625/256 = 2.44140625`; `(625/256)(16/625) = 1/16`.

---

## 5. Verification

The accompanying certificate is pure standard-library Python, deterministic, reads no files, and uses exact `Fraction` decisions and outward fixed-point integer intervals at scale `10^34`. It runs 48 checks with **48 pass / 0 fail** in about eight seconds:

- 23 checks on graph structure, node census (41 unique = 28 pure open + 1 hybrid `E_HYP` + 2 base + 10 other derived), exact bundles/cuts for all seven targets, minimality, one-way `E_PLUS -> E_HYP`, isolation of `GAP_H2`, no dead leaves, leaf-status census, gap-conjunct normal form, and ordered quantifier/uniformity strings;
- 15 checks on exact constants, exact-envelope `C_exp` interval recomputation, rate ordering, `e`/`m_*`/`m_*^imp` brackets, `varpi` ceiling, UV feasibility, and the `R47` threshold algebra and witnesses;
- 10 checks on explicit forward rule sequences for all five chains, deletion-minimality spot checks, and six corruption controls (removed leaf, `E_HYP` replacing `E_SEED`, incomplete polymer/O4 routes, redundant leaf, flipped `R47` status/empty cut, corrupted gap comparison).

Limits: the certificate verifies the stated finite rule table, source-locked quantifier strings as normal forms, and exact rational inequalities; it does not formalize the analytic proofs of `R47`, OS reconstruction, or Wilson dynamics. All top-level actual-Wilson targets remain open.

---

## 6. Credits

Source-locked mathematical inputs: A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0; deposited TeX read-only); T. Balaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (printed package quoted); One Cube, arXiv `2610.00341v7` Cor. 102/166 (quoted constants not re-proved). No unlicensed material was copied; no network was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
