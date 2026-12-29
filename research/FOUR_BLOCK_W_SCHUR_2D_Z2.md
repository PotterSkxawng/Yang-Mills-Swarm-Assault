# Exact four-block `W`-Schur constants and a coupled-coupling failure witness in the 2D Z2 Wilson `4x2 -> 2x1` model

## Integrator card

- **Exact claims and labels:**
  1. **`PROVED` (exact rational computation, finite 2D Z2 Wilson model `4x2 -> 2x1`).** At `m = tanh beta_W = 1/2`, the optimized `W`-block floor
     `C_B^{W,0} = max_{0 != x in W} <x, T_c x>/<x, L' x>`
     equals **`273/269`** exactly, in both the untwisted and the one-plaquette-twisted (`eta = (-1,1,...,1)`) sectors. For the untwisted sector this improves the inherited single-vector value `5963867/5900463` (`~1.0107456`) to `273/269` (`~1.0148699`); the equality certificate is the exact rational kernel vector `x = -32/257 e_2 + e_4` of `(273/269) L_WW - T_c|_W` plus the exact PSD test, and in the twisted sector the same value `273/269` is attained by a rational witness and certified by the exact PSD test.
  2. **`PROVED` (exact enumeration, rational `m` grid).** For untwisted `m = 1/4, 1/3, 1/2, 2/3, 3/4`, certified rational brackets locate `C_B^{W,0}(m)` in intervals of width `< 10^-5`; every lower bound is strictly greater than `1` and strictly increasing:
     `m=1/4: [1.000973695019..., 1.000974]`, `1/3: [1.003057642217..., 1.003058]`, `1/2: 273/269`, `2/3: [1.041597124144..., 1.041598]`, `3/4: [1.059144998791..., 1.059145]`.
  3. **`PROVED` (exact enumeration; finite-model coupled Schur obstruction).** The cyclic subspace `V = span(L_KW W) subset K_g` has rank `4`; its exact `L'_KK` compression has floor bracket `[546/835, 653893/1000000]` (`~0.6538922..0.653893`). The cross block satisfies `<e_i, L' v_j> = <v_i, v_j> = M_ij` exactly and is nonzero. At rational `C_A = 2`, `C_B = 10149/10000` (`> 273/269` and `> 0.653893`), both uncoupled blocks `L_WW - C_B^{-1} T_c|_W` and `N_S - C_A^{-1} M_S` are strictly positive definite, yet the coupled quadratic form on `W (+) V` is strictly negative:
     `q_min = -971170466/188363095581 (~ -0.005155843)` at `a = e_3`, `b = (-273/281, 0, 0, 0)`.
     **`COUNTEREXAMPLE` (finite-model, to the uncoupled `W`-floor + `K_g`-floor shortcut):** dropping the `L_WK` Schur correction is unsound even in a finite Wilson model with nonzero `W-K_g` coupling; the coupled condition of the four-block criterion is genuinely necessary.
  4. **`OPEN` (actual 4D SU(2) Wilson, unchanged).** Actual-Wilson all-`beta_W`/all-tori `(H2)`, `(H2)_diag`, tower uniformity, uniform `lambda_min_perp`, and whether `W` dominates the full-space frontier for actual 4D SU(2) Wilson remain `OPEN`. The present finite-model constants are not actual 4D SU(2) Wilson theorems.
- **Scope:** Exact finite 2D `Z_2` Wilson Gibbs measure on the `4x2 -> 2x1` blocking map with `n'=2` (`8` plaquettes, `16` fine links, coarse lattice `2x1`), finite-dimensional operator/grammar algebra, exact rational enumeration of all `2^16` configurations. No 4D, weak-coupling continuum, or uniform-in-torus claim is made.
- **Constants:** untwisted `Z=16842752`; twisted `Z=16711680`; inherited `E^c(F)=131074/66049`, `E'(UF)=45918/23387`, fixed-vector ratio `5963867/5900463`; optimized `W`-floor `273/269` (both sectors); untwisted bracket `[78897000000524706/77741000000787059, 101487/100000]`; twisted bracket `[273/269, 101487/100000]`; `W`-kernel vector `(0,0,-32/257,0,1,0,0,0)`; `V` rank `4` on basis indices `(3,4,6,7)`; `V`-floor bracket `[546/835, 653893/1000000]`; coupled witness `(C_A,C_B)=(2,10149/10000)`, `a=e_3`, `b=(-273/281,0,0,0)`, `q_min=-971170466/188363095581`; `checks.log`: **35 PASS / 0 FAIL**.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library, exact `Fraction`/integer arithmetic, deterministic, exit 0; wall time `~71 s`).
- **One-line public summary:** Exact enumeration of the 2D Z2 Wilson `4x2 -> 2x1` four-block decomposition computes the sharp `W`-block floor `273/269` in both sectors, certifies it on a rational coupling grid, and exhibits an exact rational witness where the uncoupled `W` and `K_g` conditions pass while the coupled `W-K_g` Schur condition fails.
- **Opening exploited:** the inherited four-block criterion `A'^perp = W (+) K_g` and its exact `2D Z2 4x2 -> 2x1` Section B witnesses (`5963867/5900463`, `273/269`) that evaluated only one fixed lifted character and supplied no block matrices `L_WW`, `T_c|_W`, `L_WK`, `L_KK`, no optimized `W`-floor, and no coupled Schur constant. The `2x2 -> 1x1` finite table has `W=0` and cannot see this block; the `4x2 -> 2x1` model is the smallest tested finite Wilson model with `W != 0`.
- **Ledger item moved:** C08-L1 (actual-Wilson `(H2)_diag`/`(H2)` at `beta_W > 0`, exact rational/certified-table computation lane; finite-model four-block `W`-Schur constants supporting C08-L1/L4): exact optimized `W`-floor `273/269`, rational-grid `W`-floor brackets, exact rank/cross-block constants, and a rational finite-model coupled-Schur failure witness are now certified. No actual-Wilson all-`beta`/all-tori `OPEN` leaf is closed or promoted.

---

## 1. Model, conventions, and source fidelity

Follow the exact conventions of the inherited four-block report's Section B (`2D Z2 4x2 -> 2x1`):

- Fine torus `L_x=4, L_y=2`; edges are horizontal `h(x,y)` and vertical `v(x,y)` for `x in Z_4, y in Z_2` (16 links). Plaquettes `p` are the 8 elementary squares.
- Plaquette sign `s_p(U)=(-1)^{sum_{e in p} U_e}`, weight
  `w(U) = prod_p (q + p eta_p s_p)`, with `m=tanh(beta_W)=p/q`; `eta_p=+1` untwisted and `eta=(-1,+1,...,+1)` twisted.
- Gauge-invariant partition function `Z = sum_U w(U)`, probability `mu(U)=w(U)/Z`; inner product `<f,g> = sum_U mu(U) f(U) g(U)`.
- Coarse map `c: {0,1}^{16} -> {0,1}^4`, coarse bits in order `(h0,h1,v0,v1)`:
  `h0 = h(0,0)+h(1,0)`, `h1 = h(2,0)+h(3,0)`, `v0 = v(0,0)+v(0,1)`, `v1 = v(2,0)+v(2,1)` (mod 2).
- Fine cubes `V_x` are the 8 sets of 8 links based in the 2x2 fine block at each fine site; conditional expectation `P'_x = E_mu[ . | sigma(links outside V_x)]`; fine Dirichlet form
  `L' = (1/4) sum_{x} (I - P'_x)`.
- Coarse cubes `Q_y` (two coarse sites, links `{h0,v0}` and `{h1,v1}`); coarse form `L_c = sum_y (I - Q_y)` on the 16 coarse configurations.
- `Q = U U^*` is the coarse conditional-expectation projection, `P = I - Q`, and `T_c = U L_c U^*`. The four-block decomposition is `L^2 = U A'^c (+) H_perp (+) W (+) K_g`, `A'^perp = W (+) K_g`, with `W = U((A'^c)^perp)`.
- The coarse gauge generator flips both horizontal coarse bits `(h0,h1) -> (h0+1,h1+1)` and fixes `(v0,v1)`. Therefore `W` is the 8-dimensional space of lifted coarse functions `(-1)^{h0} phi(h0+h1,v0,v1)` with `phi` an arbitrary function of the three coarse-gauge invariants `(h0+h1, v0, v1)`; a basis is `e_mask(U) = (-1)^{h0} prod_{bit in mask} mon_bit(h0+h1, v0, v1)`, `mask in {0,1}^3`.

On this basis the inherited Section B values are reproduced exactly as a consistency check: `T_c[3,3] = E^c(F) = 131074/66049`, `L_WW[3,3] = E'(UF) = 45918/23387`, ratio `T_c[3,3]/L_WW[3,3] = 5963867/5900463`, where basis index `3` is the lifted character `F = 0110`.

## 2. Exact block matrices, optimized `W`-floor, and exact calibration

Let `e_0,...,e_7` be the lifted `W` basis above (not orthogonalized). Define the exact rational bilinear matrices

\[
G_{ij}=\langle e_i,e_j\rangle,\qquad
A_{ij}=\langle e_i,L' e_j\rangle,\qquad
T_{ij}=\langle e_i,T_c e_j\rangle .
\]

At `m=1/2`, untwisted `Z=16842752`. Exact enumeration of all `2^16` configurations gives symmetric strictly positive-definite rational matrices `G`, `A`, `T` (`ldl_pd` exact); their full entries are produced by `checks.py`. Key inherited entries recovered exactly are `T_{33}=131074/66049` and `A_{33}=45918/23387`, whose ratio is the inherited fixed-vector value `5963867/5900463`.

The optimal uncoupled `W`-block floor is the generalized maximum

\[
C_B^{W,0} = \max_{0\ne x\in W}\frac{\langle x,T_c x\rangle}{\langle x,L'x\rangle}
= \max_{0\ne a\in\mathbb Q^8}\frac{a^T T a}{a^T A a}.
\]

Exact rational generalized-eigenvalue bracketing (floating-point only to choose rational test vectors, with exact rational lower bound and exact `Fraction` `LDL^T` upper certificate) gives

\[
\frac{78897000000524706}{77741000000787059} \le C_B^{W,0} \le \frac{101487}{100000}
\quad (1.014869888472\ldots \le C_B^{W,0} \le 1.014870000000).
\]

The exact proof that the value is precisely `273/269` uses only rational arithmetic:

1. Exact `LDL^T`/PSD test certifies `(273/269) A - T` is positive semidefinite, hence `C_B^{W,0} <= 273/269`.
2. Direct nullspace evaluation gives the exact rational kernel vector `v=(0,0,-32/257,0,1,0,0,0)`:
   `(273/269) A v - T v = 0`. Since `A` is positive definite,
   `(v^T T v)/(v^T A v) = 273/269`, hence `C_B^{W,0} >= 273/269`.

Therefore **`C_B^{W,0} = 273/269` exactly** in the untwisted sector. This strictly improves the inherited fixed-vector untwisted value:

\[
\frac{273}{269} - \frac{5963867}{5900463} = \frac{6546176}{1587224547} \approx 0.00412429 > 0
\]

(exactly checked in `checks.py`; the lower bound `273/269` is strictly above `5963867/5900463`). Note the fixed-vector value `5963867/5900463` is attained at `e_3`; the optimizing vector mixes basis indices `2` and `4`.

For the twisted sector (`eta=(-1,1,...,1)`, `Z=16711680`), the identical computation gives `T_{33}=2`, `A_{33}=538/273`, and the fixed-vector ratio is already `273/269`. Exact generalized-eigenvalue bracketing returns the rational lower bound `273/269`; exact PSD certification of `(273/269) A_t - T_t` proves the upper bound, so **`C_B^{W,0}=273/269` exactly in the twisted sector as well**.

This exact equality in both sectors is a new finite-model constant: it shows there is no `O(1/L)` or sector-dependent difference between the two twisted-sector `W`-floors at `m=1/2`.

## 3. Exact `K_g` compression and failure of the uncoupled Schur shortcut

Let `l_i = L' e_i`. Define

\[
C_{ij}=\langle l_i,l_j\rangle,\quad
D_{ij}=\langle l_i,L' l_j\rangle,\quad
M_{ij}=\langle v_i,v_j\rangle,\quad
N_{ij}=\langle v_i,L' v_j\rangle,
\]

where `v_i = P_{K_g} l_i = l_i - sum_k beta_i^k e_k` is the `K_g` component of `L' e_i`; the projection coefficients solve the exact linear system `G beta_i = b_i`, `(b_i)_k = A_{ki}`, and `P_{W} l_i = sum_k beta_i^k e_k`. Exact identities verified in `checks.py`:

\[
\langle e_i, L' v_j\rangle = C_{ij} - (A\beta_j)_i = M_{ij},
\]

so the `W`-`K_g` cross block is exactly the Gram matrix `M` of the vectors `v_i`; it is nonzero. The exact enumeration gives:

- `M` has rank `4`; independent indices `(3,4,6,7)`, principal Gram `M_S` strictly positive definite.
- `L'_KK` compression `N_S = (<v_i,L'v_j>)_{i,j in S}` is symmetric strictly positive definite.
- Exact bracket for the `K_g`-on-`V` floor:
  `546/835 <= max_{0 != b} (b^T M_S b)/(b^T N_S b) <= 653893/1000000` (`0.6538922..0.653893`).

For the full four-block Schur criterion (Theorem 1 of the inherited four-block report), the `W (+) V` restriction of the H2 form at constants `(C_A,C_B)` is

\[
\mathcal F_{C_A,C_B}(a,b)
= a^T\!\left(A-\frac1{C_B}T\right)\!a
 +2a^T M_S b
 +b^T\!\left(N_S-\frac1{C_A}M_S\right)\!b .
\]

Take

\[
C_A=2,\qquad C_B=\frac{10149}{10000}=1.0149 > \frac{273}{269}.
\]

Then:

1. `A - C_B^{-1} T` is strictly positive definite (since `C_B>273/269`; exact `LDL^T` check).
2. `N_S - C_A^{-1} M_S = N_S - (1/2) M_S` is strictly positive definite (exact `LDL^T` check, since `C_A>0.653893`).
3. Nevertheless, minimizing over `b` at `a=e_3` (row `rhs_k = M_{3,S_k}`) gives
   `b = -D_S^{-1} rhs = (-273/281,0,0,0)` with `D_S = N_S - C_A^{-1}M_S`, and
   \[
   \min_{a=e_3,b}\mathcal F_{C_A,C_B}(a,b)
   = a^T(A-C_B^{-1}T)a - rhs^T(N_S-C_A^{-1}M_S)^{-1}rhs
   = -\frac{971170466}{188363095581}<0.
   \]
   The direct quadratic evaluation with `a=e_3`, `b=(-273/281,0,0,0)` reproduces the same exact rational value `-971170466/188363095581`.

Thus, in the 2D Z2 Wilson model with nonzero `W-K_g` coupling, the uncoupled criteria (`W` floor and `K_g` floor separately positive) do **not** imply the coupled `W-K_g` Schur condition. This is a finite-model counterexample to any shortcut that drops `L_WK`; equivalently, it certifies that the cross term in the inherited four-block criterion is load-bearing, not cosmetic. This does not refute the inherited four-block criterion; it validates the criterion's coupled form at rational constants.

## 4. Rational `m`-grid `W`-floor table

For untwisted `m=p/q` the same exact enumeration and generalized-eigenvalue bracketing gives:

| `m` | `Z` | certified lower bound for `C_B^{W,0}(m)` | certified upper bound |
|---|---|---|---|
| `1/4` | `4295032832` | `1255867376676559454065986/1254645734374339181098979` (`1.000973695019...`) | `500487/500000` (`1.000974`) |
| `1/3` | `430047232` | `2858722048008270814006/2850007744012406221009` (`1.003057642217...`) | `501529/500000` (`1.003058`) |
| `1/2` | `16842752` | exact `273/269` | exact `273/269` |
| `2/3` | `446758912` | `12900651673126395363906/12385452469189593045859` (`1.041597124144...`) | `520799/500000` (`1.041598`) |
| `3/4` | `4724948992` | `12915114947062040591889426/12193906369580560887834139` (`1.059144998791...`) | `211829/200000` (`1.059145`) |

Every lower bound is strictly greater than `1` and strictly increasing across the grid; all brackets have width `< 1/100000`. At `m=0` (product Haar) the `W` floor is `1`, consistent with the inherited product-Haar baseline; at every positive `m` in the grid the exact `W`-block obstruction is strict.

## 5. Reproducibility, checks, and corruption tests

`checks.py` (pure Python 3 stdlib, deterministic exact `Fraction`/integer arithmetic) verifies **35 PASS / 0 FAIL** in `checks.log` (exit 0, `~71 s`):

- **Section A (untwisted `m=1/2`):** `Z=16842752`, inherited `E^c/E'` values and ratio `5963867/5900463`, exact symmetry/PD of `G,A,T`, certified `W`-floor bracket, strict improvement over the fixed-vector value, exact PSD certificate at `273/269`, exact nullspace witness giving untwisted `C_B^{W,0}=273/269`, rank-4 `V` and PD of `M_S,N_S`, exact `V`-floor bracket, rational `(C_A,C_B)` coupled-failure witness with exact equality of Schur minimum and direct form evaluation.
- **Section B (twisted `m=1/2`):** `Z=16711680`, `T_{33}=2`, `A_{33}=538/273`, fixed ratio `273/269`, bracket and exact PSD proof of `C_B^{W,0}=273/269`.
- **Section C (rational grid):** five certified `W`-floor brackets, monotonicity of lower bounds, strict `C_B^{W,0}>1` at every grid point.
- **Section D (corruption/sensitivity):** fixed-vector underestimation detected, positive uncoupled value vs negative coupled minimum detected, plaquette-sign corruption changes `Z`, `dim W=8` (distinguishing the `W!=0` model from the `W=0` `2x2->1x1` model), and nonzero `L_WK` Schur correction.

Reproduce from the report directory: `python3 checks.py` (no external packages, no network, no randomness). The script writes `checks.log` itself.

## 6. Labels, credits, scope ceiling, and remaining `OPEN` items

- **`PROVED` (exact finite-model computation):** untwisted and twisted `W`-floor `273/269` at `m=1/2`; exact rational `m`-grid brackets; rank-4 `K_g` compression and `V`-floor bracket; exact nonzero `W-K_g` cross block `M`.
- **`COUNTEREXAMPLE` (finite-model):** uncoupled `W`-floor + `V`-`K_g` floor does not imply the coupled four-block Schur condition; exact witness at `C_A=2`, `C_B=10149/10000`.
- **`OPEN` (actual 4D SU(2) Wilson):** all-`beta_W`/all-tori `(H2)` and `(H2)_diag`, uniform `lambda_min_perp` lower bound, whether the `W` block dominates the full-space frontier for actual Wilson, continuum/mass gap.
- **Credits:** inherited internal four-block criterion, `2D Z2 4x2 -> 2x1` Section B conventions and fixed-vector witnesses, and the `2x2 -> 1x1` `W=0` finite table. No external source or unlicensed material was used or copied; all code is self-contained pure-stdlib exact arithmetic.
- **Scope ceiling:** this report contributes new exact finite-model `W`-Schur constants and a coupled-coupling witness. It is not an actual 4D SU(2) Wilson proof and does not change any actual-Wilson `OPEN` leaf.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
