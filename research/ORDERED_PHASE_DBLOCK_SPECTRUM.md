# Ordered-phase spectrum of the D-block in 4D lattice gauge theory: exact flat-limit constant and finite-coupling drop below 1

## Integrator card

- **Ledger items moved:** C06-L5 (certified ordered-phase `D_block` spectrum and the `lambda_min(D_block) < 1` decision), C06-L2 (hidden/topological fibre-mode classification), C06-L1 evidence boundary (sharp ordered-limit constant and non-refutation of uniform positivity).
- **Opening exploited -> result:** The seed fibre-margin dossier split the `beta_W = 0` product-Haar value into full-space `lambda_min(D_block) = 1` (single-link characters) versus gauge-invariant `(1+1/n')^2 > 1`, and left open whether finite `beta_W > 0` ever drops below 1. In the flat/ordered (zero-curvature) limit on every legal 4D torus, the full-space operator diagonalizes exactly on vertex-support characters: the minimum is the single-link value `lambda_min(D_block) = (1-1/n')^3 < 1`, attained by every single-link character/matrix element and strictly positive with global infimum `1/8` at `n' = 2`; the value tends to 1 as `n' -> infinity`. Continuity in `beta_W` upgrades this to a finite-coupling theorem: for every legal 4D torus there is finite `beta_* > 0` with full-space `lambda_min(D_block) < 1` for all `beta_W >= beta_*`. In the gauge-invariant sector, flat-limit functions depend only on coarse-visible holonomies, so `H_v^{gi} = 0`: the drop is a full-space, non-gauge-invariant fibre/pure-gauge mode and no gauge-invariant `lambda_min < 1` claim is made. Certified exact checks: **1616 PASS / 0 FAIL** (`checks.py -> checks.log`).
- **Claims and labels:**
  1. Exact flat-limit full-space spectrum `lambda_min(D_block^flat) = (1-1/n')^3` on every legal 4D torus `M = 2L`, even `n' = 2n < M`, for 4D Z2 gauge and 4D SU(2) Wilson (full `L^2`); sharp constant, attained by single-link characters; global lower bound `1/8`; limit `1` as `n' -> infinity`. **PROVED** (exact finite-dimensional character/Peter-Weyl diagonalization and exact anchor-box union combinatorics).
  2. Finite-coupling corollary: for every legal 4D torus there exists finite `beta_* < infinity` such that full-space `lambda_min(D_block^{beta_W}) < 1` for all `beta_W >= beta_*` (Z2 analytic in `q = e^{-2 beta_W}` with leading non-flat surfaces at `q^6`; SU(2) by weak convergence to the flat moduli and continuity of the finite Rayleigh quotient). **PROVED**.
  3. Gauge-invariant scope: in the flat limit every gauge-invariant function depends only on the four coarse-visible holonomy matrices and `H_v^{gi} = 0`; the `beta_W = 0` gauge-invariant bound `(1+1/n')^2 > 1` is not contradicted; the soft mode is not gauge-invariant. **PROVED** (scope separation).
  4. Hidden/topological mode classification: the ordered-phase soft mode is a gauge-dependent fibre vertex/link mode enabled by flatness, not a gauge-invariant topological excitation; no gauge-invariant hidden fibre mode exists in the flat limit; the local product `SU(2) x Z2` hidden-layer counterexample (gauge-invariant loop mode with `lambda_min -> 0`) is a different mechanism. **PROVED** (classification) / prior **COUNTEREXAMPLE** (model class, unchanged).
  5. Uniform positivity of the actual-Wilson fibre margin: the ordered-limit full-space value is `(1-1/n')^3 >= 1/8`, so this mode does not refute a positive uniform lower bound; the heuristic "full-space `D_block >= 1` at all `beta_W`" is refuted. Actual 4D SU(2) Wilson uniform fibre margin and all mass-gap claims remain **OPEN**.
- **Scope:** exact finite-torus theorems for 4D lattice gauge theory in the ordered/flat limit and for sufficiently large finite `beta_W > 0`; full-space `L^2(mu)` sector for claim 1 and 2; no gauge-invariant refutation; no actual 4D SU(2) Wilson continuum proof, no mass gap, no toy-to-Wilson promotion.
- **Constants:** `lambda_min^flat = (1-1/n')^3`: `n'=2 -> 1/8 = 0.125`, `n'=4 -> 27/64 = 0.421875`, `n'=6 -> 125/216 = 0.578703704`, `n'=8 -> 343/512 = 0.669921875`, `n'=16 -> 3375/4096 = 0.823974609`; infimum `1/8`; `beta_W = 0` full-space value `1`, gauge-invariant value `(1+1/n')^2`; geometry constant `c_0 = (M/n')^4 = (L/n)^4`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** In the ordered phase of 4D Z2 and SU(2) lattice gauge theory, the full-space fibre block has exact single-link value `(1-1/n')^3 < 1` and falls below 1 at sufficiently large finite coupling, while the gauge-invariant fibre sector has no flat-limit hidden mode and uniform positivity is not refuted.

---

## 1. Definitions and setup

Let `d = 4`, torus side `M = 2L` with integer `L >= 2`, and legal fine cube side `n' = 2n` with `1 <= n < L` (so `n' < M`; this is the base-in-cube convention with coarse torus side `L` and `c_0 = (M/n')^4 = (L/n)^4`). Let `G = Z2` or `G = SU(2)` with Haar probability measure. Link variables `U_e in G` live on the edges of the torus.

For `beta_W >= 0`, the Wilson Gibbs measure is

```
d mu_beta(U) proportional to exp(beta_W sum_p s(U_p)) prod_e dU_e ,
```

where `s(U_p) = Re chi_{1/2}(U_p)` for SU(2) and `s(U_p) = U_p in {+1,-1}` for Z2 (constants normalizing the action do not change the measure). The coarse map `c` sends a fine configuration to the coarse link variables obtained as ordered products along straight length-2 block paths.

Let `Q = E_{mu_beta}[ . | c ]`, `P = I - Q`, `H_c = Ran Q`, `H_v = ker Q`, and for each cube anchor `x in Lambda_M` let `V_x` be the set of links with base point in `x + {0,...,n'-1}^4`, `P'_x` the conditional expectation given the links outside `V_x`, and

```
T = n'^{-4} sum_{x in Lambda_M} (I - P'_x),    D_block = P T P restricted to H_v .
```

The two spectra of interest are the full-space `L^2(mu)` spectrum of `D_block`, and its restriction to gauge-invariant functions. The seed expansion uses the same dictionary.

## 2. Exact flat/ordered-limit spectrum (Theorem 1)

### 2.1 Flat connection moduli

In the limit `beta_W -> infinity`, the measure concentrates on flat connections, i.e. configurations with `U_p = e_G` on every plaquette. On the torus, every flat connection is represented as

```
U_e = g_x U^0_e(h) g_y^{-1} ,   e = (x,y) ,
```

where `h = (h_0,h_1,h_2,h_3) in G^4` is the tuple of torus holonomies and `U^0(h)` is a fixed flat reference connection with those holonomies. The vertex variables `g_v in G` carry product Haar measure modulo the diagonal left multiplication `g_v -> k g_v` (`k in G`), which leaves every `U_e` unchanged; equivalently, for fixed `h`, flat connections are parametrized by `G^{V-1}` with product Haar.

The block vertices are

```
B = { x in (Z/M)^4 : all four coordinates of x are even } = {2y : y in Lambda_L} ,   |B| = L^4 .
```

Every coarse link is the product of the two fine links along a straight block path from `2y` to `2(y + e_mu)`, which depends only on `g|_B` and on the holonomy cocycles `h`. Every edge has at most one endpoint in `B`. Consequently:

- `H_c` is generated by the vertex variables `g|_B` and `h` (with the diagonal redundancy);
- `H_v` is the orthogonal complement: basis modes in the vertex/Peter-Weyl expansion have nonempty vertex support `S` with at least one vertex outside `B` (for Z2, equivalently an even-size character `chi_S` not supported inside `B`).

For a single fine link `e = (x,y)`, at least one endpoint lies outside `B`, so Haar averaging over that endpoint gives `E[U_e | c] = 0` in every nontrivial representation; every single-link character/matrix element belongs to `H_v` at `beta_W = infinity`.

### 2.2 Cube conditional expectation

For cube anchor `x`, the vertices whose incident links are all inside `V_x` are the interior box

```
I_x = x + {1, ..., n'-1}^4 ,    |I_x| = (n'-1)^4 .
```

Every vertex outside `I_x` is incident to an exterior link, and (since `n' <= M-2`) exterior links determine all flat degrees of freedom except the Haar variables `g_v` for `v in I_x`. Therefore `P'_x` averages independently over `g_v` (`v in I_x`) and kills any nontrivial representation (nonconstant Haar mean-zero factor) supported at a vertex in `I_x`. On a basis mode with vertex support `S` (`S` nonempty, and not a singleton for SU(2); even cardinality for Z2),

```
P'_x f_S = f_S  if S cap I_x = empty,      P'_x f_S = 0  otherwise.
```

Hence

```
T f_S = lambda(S) f_S ,      lambda(S) = # { x : S cap I_x != empty } / n'^4 = | union_{v in S} A(v) | / n'^4 ,
```

where `A(v) = { x : v in I_x } = v - {1,...,n'-1}^4` is a cyclic box of side `s := n'-1` in each coordinate, of size `s^4`.

### 2.3 Anchor-box union minimum

For any two distinct vertices `v != w`, the boxes `A(v), A(w)` are translates of the same product of cyclic intervals of length `s = n'-1 <= M-2`. In one coordinate the overlap of two distinct translates is at most `s-1`; across four coordinates it is at most `(s-1) s^3`. Therefore

```
|A(v) union A(w)| >= 2 s^4 - (s-1) s^3 = s^3 (s+1) = (n'-1)^3 n' .
```

Equality holds exactly for adjacent vertices `w = v + e_mu` (overlap `(n'-2)(n'-1)^3`). For any support `S` with at least two distinct vertices, `|union_{v in S} A(v)| >= |A(v) union A(w)| >= (n'-1)^3 n'` for any pair in `S`. Dividing by `n'^4` gives

```
lambda(S) >= (n'-1)^3 n' / n'^4 = ((n'-1)/n')^3 = (1 - 1/n')^3 .
```

A singleton support is not an admissible nontrivial mode: for Z2 a one-vertex character is odd under the global flip `g -> -g` and is not a function on link configurations; for SU(2) a one-vertex function invariant under the diagonal redundancy is constant. The single-link character on any fine link has support on two adjacent vertices and attains the bound.

### 2.4 Theorem 1 (PROVED)

**Theorem 1 (flat-limit full-space spectrum).** Let `G = Z2` or `G = SU(2)`, `M = 2L`, `L >= 2`, and `n' = 2n` with `1 <= n < L`. In the flat/ordered limit `beta_W -> infinity` on the 4D torus,

```
lambda_min(D_block^flat) = (1 - 1/n')^3 < 1 .
```

The minimum is attained by every single-link character (Z2: `U_e`; SU(2): any matrix element of `U_e` in a nontrivial representation, in particular every spin-`j` character `chi_j(U_e)` with `j >= 1/2`), which lies in `H_v` and has exact `T`-eigenvalue `(n'-1)^3 n' / n'^4`. The value is strictly positive and

```
(1 - 1/n')^3 >= 1/8    for all n' >= 2,
```

with equality at `n' = 2`, and `(1 - 1/n')^3 -> 1` as `n' -> infinity`.

**Proof.** Section 2.1 gives the flat moduli and `H_v`; Section 2.2 gives the exact action of every `P'_x` on the product Peter-Weyl/character basis and hence the support-union formula for `T`; Section 2.3 gives the lower bound `(1-1/n')^3` over all admissible supports and its attainment by an adjacent pair, i.e. a single-link mode. Strict positivity and the `1/8` bound follow from monotonicity of `(1-1/n')^3` in `n' >= 2`. **QED.**

Certified values:

| `n'` | `(1-1/n')^3` | decimal | `< 1` | `>= 1/8` |
|---:|---|---:|:---:|:---:|
| 2 | `1/8` | 0.125000000 | yes | yes |
| 3 | `8/27` | 0.296296296 | yes | yes |
| 4 | `27/64` | 0.421875000 | yes | yes |
| 6 | `125/216` | 0.578703704 | yes | yes |
| 8 | `343/512` | 0.669921875 | yes | yes |
| 16 | `3375/4096` | 0.823974609 | yes | yes |
| 32 | `29791/32768` | 0.909149170 | yes | yes |

**SU(2) character truncation.** Every nontrivial spin-`j` single-link character `chi_j(U_e)`, `j = 1/2, 1, 3/2, ...`, lies in the space of the same support `{x,y}` and has the same exact eigenvalue `(1-1/n')^3` at `beta_W = infinity`; the spin-1/2 truncation already contains the mode, and increasing the truncation does not lower the value. No high-spin truncation is required.

## 3. Finite-coupling upgrade (Theorem 2)

**Theorem 2 (PROVED; finite `beta_W > 0` drop below 1).** Fix a legal torus `M = 2L`, `n' = 2n < M`, and `G in {Z2, SU(2)}`. There exists finite `beta_* < infinity` (depending on `M,n',G`) such that for every `beta_W >= beta_*` the full-space fibre operator satisfies

```
lambda_min(D_block^{beta_W}) < 1 .
```

**Proof.** Fix a single-link mode `f_0 = U_e` (Z2) or a matrix element `f_0 = (U_e)_{ab}` (SU(2)) on a fine link `e`; define the projected fibre vector `f_beta = P_beta f_0 = f_0 - E_beta[f_0 | c] in H_v`. Its Rayleigh quotient

```
R_beta = <f_beta, T_beta f_beta>_beta / ||f_beta||^2_beta
       = n'^{-4} sum_x E_beta[(f_beta - P'_{x,beta} f_beta)^2] / E_beta[f_beta^2]
```

is a finite sum of expectations of bounded continuous functions of finitely many link variables.

- *Z2 case:* `mu_beta` assigns weight proportional to `q^{N_fr(U)}` with `q = e^{-2 beta_W} in (0,1]`, where `N_fr(U)` is the number of frustrated plaquettes. The partition function and all the finitely many expectations above are rational functions of `q` with nonzero denominator at `q = 0` (the flat configurations have weight 1). Hence `R_beta` is real-analytic in `q` at `q = 0`. At `q = 0`, Theorem 1 applies: `Q_0 f_0 = 0`, and `R_0 = (1-1/n')^3 < 1`. By continuity there is `q_* > 0` such that `R_beta(q) < 1` for all `0 < q < q_*`, i.e. for all `beta_W > (1/2) log(1/q_*)`. For 4D Z2 gauge, excited curvature is a closed dual surface; the minimal nonempty surface has area 6 (the six faces of a dual 3-cube), so the expansion starts at `q^6` (noncontractible surfaces have area `M^3 >= 64`).
- *SU(2) case:* as `beta_W -> infinity`, the finite-torus Wilson measure converges weakly to the uniform Haar measure on flat connections (Laplace concentration on the zero-action flat submanifold; equivalently the character expansion of the Wilson weight is absolutely convergent and its nontrivial-curvature coefficients vanish in the limit). Every quantity in `R_beta` is a finite combination of integrals of bounded continuous functions, so `R_beta` is continuous in `beta_W in (0, infinity)` and `lim_{beta_W -> infinity} R_beta = (1-1/n')^3 < 1` by Theorem 1. Hence `R_beta < 1` for all sufficiently large finite `beta_W`.

In both cases `lambda_min(D_block^{beta_W}) <= R_beta < 1`. **QED.**

**Remark (constructivity).** The proof of Theorem 2 is nonconstructive only in the threshold `beta_*`: for Z2, `R_beta(q)` is a finite rational function of `q`, so an explicit rational `q_*` and hence an explicit `beta_*` is computable in principle from the finite configuration sum. The ledger decision (`lambda_min < 1` at finite `beta_W > 0`) does not depend on the numerical value of `beta_*`.

## 4. Scope, gauge-invariant sector, and hidden/topological mode classification

### 4.1 The mode is not gauge-invariant

A single-link matrix element `U_e` transforms under a local gauge transformation `phi`: `U_e -> phi_x U_e phi_y^{-1}`. In particular for Z2 a local flip `phi_v = -1` flips the eight links incident to `v` and changes every single-link mode on an incident link, while every plaquette product (and every Wilson loop) is unchanged. The soft mode of Theorems 1 and 2 is therefore a full-space (`L^2(mu)`) fibre/pure-gauge mode, not a gauge-invariant observable.

### 4.2 Gauge-invariant sector

At `beta_W = 0` product Haar, the full-space minimum is `1` (attained by single-link characters) while the gauge-invariant fibre minimum is `(1+1/n')^2 > 1` (unit-plaquette characters; the count of cube anchors meeting a unit plaquette is `(n'+1)^2 n'^2`). In the flat limit `beta_W = infinity`, every gauge-invariant function of a flat connection is determined by the holonomies `h` (every contractible loop has trivial holonomy). The coarse link holonomies equal the fine holonomies: a coarse loop is exactly the corresponding fine torus loop decomposed into block paths. Hence every flat-limit gauge-invariant function is measurable with respect to the coarse links, so

```
H_v^{gi} = {0}    at beta_W = infinity.
```

There is no gauge-invariant topological hidden fibre mode in the flat limit. Theorems 1 and 2 make no claim that the gauge-invariant fibre margin drops below 1; the gauge-invariant finite-`beta_W` spectrum in the ordered phase remains **OPEN** (and at `beta_W = 0` it is strictly above 1).

Consistency with the known 2D Z2 `4 x 2` table: that table lives on the gauge-invariant orbit space and on a non-legal torus with `n' = M_1 = 2` (wrapping cube), so neither the full-space sector nor the legal-torus hypothesis of Theorem 1 applies; no contradiction arises.

### 4.3 Hidden/topological fibre-mode classification for C06-L2

The ordered-phase mechanism identified here is distinct from both previously known obstructions:

1. **Hidden-layer product `SU(2) x Z2` (prior seed).** A local, finite-range, reflection-positive, gauge-invariant product gauge-Gibbs model; the mode `f_gamma(U,sigma) = prod_{e in gamma} sigma_e` is Z2-gauge-invariant, has `E[f_gamma | c] = 0`, and `lambda_min(D_block) <= 96 r n'^4 e^{-2 beta_2} -> 0` as the hidden Z2 layer is ordered. It violates uniform positivity (`lambda_min -> 0`) in a non-actual-SU(2) model class.
2. **Ordered-phase fibre vertex mode (this report).** Present in 4D Z2 and SU(2) lattice gauge theory itself, non-gauge-invariant, at zero curvature (`beta_W -> infinity`). Its eigenvalue is `(1-1/n')^3 >= 1/8`, strictly positive, and it is invisible to the coarse links because the link endpoints include a vertex outside the block-vertex set `B`; flatness reduces its cube visibility from the full link to the two endpoints, decreasing its `T`-eigenvalue from `1` at `beta_W = 0` to `(1-1/n')^3 < 1`. It is a pure-gauge/fibre vertex mode, not a topological excitation.
3. **No gauge-invariant topological fibre mode in the flat limit.** All holonomy data is coarse-visible and `H_v^{gi} = 0` at `beta_W = infinity` (Section 4.2).

Any curvature-coupled `D_block` lower bound must therefore specify the sector: a full-space bound `lambda_min(D_block) >= 1` is false in the ordered phase for every finite `n'`, while a gauge-invariant lower bound is untouched by this mechanism. The uniform positivity target of C06-L1 is not refuted: the sharp ordered-limit constant is `(1-1/n')^3` with global lower bound `1/8`, and actual 4D SU(2) Wilson uniform `lambda_min(D_block) >= lambda_0 > 0` remains **OPEN**.

## 5. Certified checks

`checks.py` is pure Python 3 standard library, deterministic, exact integer/`Fraction` arithmetic; run `python3 checks.py > checks.log`. Final line: `SUMMARY PASS=1616 FAIL=0` (exit 0). Sections:

- **A. Anchor-box union minima.** For legal cases `(M,L,n') = (4,2,2), (6,3,2), (6,3,4), (8,4,2), (8,4,4), (8,4,6)`: exact box size `(n'-1)^4`; exhaustive pair minimum over all vertex pairs on `M = 4, 6` equals `(n'-1)^3 n'`; adjacent pair attains; 300 random subsets of sizes 3-6 have union at least the pair bound; random pair checks on `M = 8`; ratio identity `(n'-1)^3 n'/n'^4 = (1-1/n')^3 < 1`.
- **B. `beta_W = 0` product-Haar counts.** Single-link character `T`-eigenvalue 1 (`n'^4` cube anchors contain a fine link base); unit-plaquette hit count `(n'+1)^2 n'^2`; tower identity `(M/n')^4 = (L/n)^4`.
- **C. Flat parity/holonomy and table.** Block vertices `B` count `L^4`, non-block vertices `15 L^4`; no edge has two endpoints in `B`; block paths map `B` to `B`; direct anchor count `(n'-1)^3 n'` for a single-link mode; exact rational table `(1-1/n')^3`, strict `< 1`, `>= 1/8`.
- **D. Exact 1D Z2 operator sanity.** On `M = 4, n' = 2` in one dimension (all configurations flat, 16 states), builds `Q`, `P'_x`, `T` from definitions and verifies exactly that every single-link character lies in `H_v` (`Q f = 0`) and satisfies `T f = 1 * f`, matching `(1-1/n')^{d-1} = 1` for `d = 1`.
- **E. Gauge invariance and flat-sector scope.** Z2 local flip at a vertex changes 8 incident links and preserves every plaquette product; the single-link mode changes sign. Exact flat-connection count on a 2D `4 x 4` Z2 torus from vertex variables and holonomies: `4 * 2^{15} = 131072`, with sampled flatness check; holonomy classes equal the coarse-visible sector.
- **F. Tamper/negative controls.** Exponent `d-1` versus `d` mismatch, strict drop below 1 for all `n' = 2..49`, lower bound `>= 1/8` for all `n' = 2..199`, and adjacent-overlap necessity.

## 6. Ledger status changes and credits

| Item | Status after this report | Evidence | Scope |
|---|---|---|---|
| C06-L5 | **RESOLVED (decision: yes, full-space `lambda_min < 1` at ordered finite `beta_W > 0`)**: exact flat-limit value `(1-1/n')^3`, finite-coupling existence theorem, `n'` table | Theorems 1-2; `checks.py` A-F | exact 4D finite-torus Z2/SU(2) gauge full-space sector; gauge-invariant sector OPEN |
| C06-L2 | **CLASSIFIED**: ordered soft mode is a gauge-dependent fibre vertex mode with exact support-union spectrum; no gauge-invariant topological fibre mode in flat limit; product hidden-layer obstruction distinct | Sections 2-4; `checks.py` E | model-class exact; actual-Wilson curvature-coupled estimate OPEN |
| C06-L1 | **EVIDENCE BOUNDARY UPDATED**: ordered-limit full-space margin `>= 1/8`, heuristic `>= 1` false; no uniform-positivity counterexample; actual-Wilson uniform bound OPEN | Theorem 1; Section 4 | not an actual 4D Wilson proof or refutation |

**Credits (read-only inputs; no external material copied):** preceding fibre-margin campaign dossier and seed reports on the `(W) <-> M2` sandwich, product-Gaussian/product-Haar spectra, the `SU(2) x Z2` hidden-layer obstruction, and the layered common-mode scope discipline. The external status noted in the seed reports is unchanged: no external 4D weak-coupling fibre-margin or mass-gap proof is used or claimed.

**Bottom line.** For every legal 4D torus and `n' >= 2`, the ordered-phase full-space fibre block has exact minimum `(1-1/n')^3 < 1`, attained by single-link characters (`1/8` at `n' = 2`, `27/64` at `n' = 4`, tending to `1` as `n' -> infinity`), and by continuity the full-space `lambda_min(D_block)` is strictly below 1 at sufficiently large finite `beta_W > 0`. The mode is a gauge-dependent pure-gauge/fibre vertex mode; the gauge-invariant flat-limit fibre space is trivial (`H_v^{gi} = 0`) and no gauge-invariant or uniform-positivity failure follows. Actual 4D SU(2) Wilson uniform fibre margin and the mass gap remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
