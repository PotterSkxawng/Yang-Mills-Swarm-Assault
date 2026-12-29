# Independent root-system, Weyl and interval certificate for the all-groups Yang-Mills lift

**Date:** 2026-12-25
**Scope:** exact finite-dimensional representation theory of compact simple Lie groups, exact rational and rational-interval arithmetic, and finite graph/constant arithmetic. No actual 4D Wilson existence, mass-gap, reflection-positivity, continuum-limit or Clay theorem or counterexample is proved or refuted. The SU(2) Clay problem is unaffected.

## Summary

We give an independent exact derivation of the compact-simple group data used in the conditional all-groups Yang-Mills chain. Starting from explicit root systems for all nine Cartan types (45 root systems spanning SU(2..16), SO(5..21) plus SO(3), Sp(1..8), G2, F4, E6, E7 and E8), the computation derives simple-root systems, verifies reflection closure, builds Cartan matrices, computes their determinants and Smith normal forms (centres), derives dual Coxeter numbers from the highest root and Weyl vector, and computes Weyl dimensions, quadratic Casimirs, Dynkin indices and the curvature constants `kappa_G = h^v / (2 ell_rho)`. The resulting 46-row table matches the previously certified 46-row table on all 46 x 13 = 598 exact numeric fields and reproduces all 14 published concrete table rows.

The same computation enumerates fundamental representations (including the complete fundamental-dimension multisets for the five exceptional groups), gives exact representation-dependence tables for SU(2) spin-j and SU(3) (p,q) irreducibles, certifies uniform-in-group gap bounds in the invariant coupling `r = beta_W / (D kappa_G)`, certifies twist-sector and deterministic-defect constants, and gives an exact interval table for the finite-volume range of Corollary 166 of the seventh version of Ref. [1]. Since Corollary 166 is a restricted SU(2)-only route to the block Poincare hypothesis and not a hypothesis of Theorem 321, we also certify quantitatively that its linear tuning band lies outside both the all-group strong-coupling ranges and the all-group small-slope Doeblin range.

All exact claims below are finite/rational/interval results labelled `PROVED` at that scope. The physical all-groups existence/gap statement remains `OPEN`.

## 1. Root-system derivation

For each root system the certificate checks: closure under negation, a generic positive system, the correct number of positive roots, integrality and sign consistency of every root in the simple-root basis, bijective reflection closure for every simple root, Cartan integrality, non-positive off-diagonal entries, symmetrizability and positive definiteness of the Gram matrix. The Cartan determinant and Smith normal form give the centre of the simply connected group. With `rho` the half-sum of positive roots and `theta` the highest root, the dual Coxeter number is derived as the exact integer `h^v = 1 + 2<rho,theta>/<theta,theta>`. Weyl's dimension formula gives the representation dimension, and the quadratic Casimir gives the Dynkin index `ell_rho = 2 C_2(rho) D / d_G` and `kappa_G = h^v/(2 ell_rho)`.

Selected exact data:

| root type | rank | roots | d_G | h^v | det(Cartan) | centre SNF |
|---|---:|---:|---:|---:|---:|---|
| A1 | 1 | 2 | 3 | 2 | 2 | `[2]` |
| A2 | 2 | 6 | 8 | 3 | 3 | `[3]` |
| A15 | 15 | 240 | 255 | 16 | 16 | `[16]` |
| B2 | 2 | 8 | 10 | 3 | 2 | `[2]` |
| B10 | 10 | 200 | 210 | 19 | 2 | `[2]` |
| C1 | 1 | 2 | 3 | 2 | 2 | `[2]` |
| C8 | 8 | 128 | 136 | 9 | 2 | `[2]` |
| D3 | 3 | 12 | 15 | 4 | 4 | `[4]` |
| D4 | 4 | 24 | 28 | 6 | 4 | `[2,2]` |
| D10 | 10 | 180 | 190 | 18 | 4 | `[2,2]` |
| G2 | 2 | 12 | 14 | 4 | 1 | trivial |
| F4 | 4 | 48 | 52 | 9 | 1 | trivial |
| E6 | 6 | 72 | 78 | 12 | 3 | `[3]` |
| E7 | 7 | 126 | 133 | 18 | 2 | `[2]` |
| E8 | 8 | 240 | 248 | 30 | 1 | trivial |

The derived compact-simple table (selected rows):

| G | root type | D | d_G | h^v | ell_rho | kappa_G | C_2(rho) | matrix centre | cover centre | beta_W curvature | 2D/kappa_G |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| SU(2) | A1 | 2 | 3 | 2 | 1 | 1 | 3/4 | 2 | 2 | 4/29 | 4 |
| SU(3) | A2 | 3 | 8 | 3 | 1 | 3/2 | 4/3 | 3 | 3 | 9/29 | 4 |
| SO(5) | B2 | 5 | 10 | 3 | 2 | 3/4 | 2 | 1 | 2 | 15/58 | 40/3 |
| SO(6) | D3 | 6 | 15 | 4 | 2 | 1 | 5/2 | 2 | 4 | 12/29 | 12 |
| SO(10) | D5 | 10 | 45 | 8 | 2 | 2 | 9/2 | 2 | 4 | 40/29 | 10 |
| SO(3) | A1 | 3 | 3 | 2 | 4 | 1/4 | 2 | 1 | 2 | 3/58 | 24 |
| Sp(2) | C2 | 4 | 10 | 3 | 1 | 3/2 | 5/4 | 2 | 2 | 12/29 | 16/3 |
| G2 | G2 | 7 | 14 | 4 | 2 | 1 | 2 | 1 | 1 | 14/29 | 14 |
| F4 | F4 | 26 | 52 | 9 | 6 | 3/4 | 6 | 1 | 1 | 39/29 | 208/3 |
| E6 | E6 | 27 | 78 | 12 | 6 | 1 | 26/3 | 3 | 3 | 54/29 | 54 |
| E7 | E7 | 56 | 133 | 18 | 12 | 3/4 | 57/4 | 2 | 2 | 84/29 | 448/3 |
| E8 | E8 | 248 | 248 | 30 | 60 | 1/4 | 30 | 1 | 1 | 124/29 | 1984 |

All 46 rows (including SU(2..16), SO(5..21), Sp(1..8), G2, F4, E6, E7, E8) match the previously certified table exactly on `D, d_G, h^v, ell_rho, kappa_G, C_2,` centre order, all four `beta_W` radii, `g2_min`, `lambda_min` and `2D/kappa_G`. The exact table is 46 x 13 = 598 field matches; all 14 published concrete rows reproduce exactly.

**Centre convention precision.** The table's centre column is the centre of the matrix group: `SO(2m)` has centre order 2 and `SO(2m+1)`/`SO(3)` trivial centre. The simply connected cover `Spin(2m)` has centre order 4 (`Z4` for m odd, `Z2 x Z2` for m even) and `Spin(2m+1)` has centre order 2. Any use of the Smith centre-twist sector count `|Z|^3` must specify the group form (for `SO(2m)` this is an 8-sector versus 64-sector distinction).

## 2. Representation enumeration and representation dependence

- **Exceptional fundamental dimensions** derived over all nonzero 0/1-Dynkin combinations match standard tables: G2 `[7,14]`; F4 `[26,52,273,1274]`; E6 `[27,27,78,351,351,2925]`; E7 `[56,133,912,1539,8645,27664,365750]`; E8 `[248,3875,30380,147250,2450240,6696000,146325270,6899079264]`.
- **Classical fundamental dimensions** match exact closed forms: `SU(N)`: `C(N,k)`; `Sp(n)`: `C(2n,k)-C(2n,k-2)`; `B_m = SO(2m+1)`: `C(2m+1,k)` together with the `2^m` spinor; `D_m = SO(2m)`: `C(2m,k)` together with two `2^{m-1}` half-spinors.
- **SU(2) spin-j exact table** (`j = 1/2..10, 15, 20.5, 30`): `D=2j+1`, `C_2=j(j+1)`, `ell_rho = 2j(j+1)(2j+1)/3`, `kappa_G = 1/ell_rho`, `2D/kappa_G = (4/3) j(j+1)(2j+1)^2`. Spin 1/2 reproduces the SU(2) fundamental row; spin 1 reproduces the SO(3) row; spin 30 gives `2D/kappa_G = 4,614,040`. The ratio is unbounded over faithful representations. (For k copies of the fundamental, `D=2k, ell=k, kappa=1/k`, so `2D/kappa = 4k^2`; this is distinct from an irreducible spin-j representation.)
- **SU(3) (p,q) exact table** for `p+q <= 5` (20 representations): dimension `(p+1)(q+1)(p+q+2)/2`, quadratic Casimir `(p^2+q^2+pq+3p+3q)/3`, `ell_rho = 2 C_2 dim / 8`. The defining representation `(1,0)` has `D=3, ell=1, kappa=3/2` and ratio 4; the adjoint `(1,1)` has `D=8, C_2=3, ell=6, kappa=1/4` and ratio 64; `(5,0)` has `D=21, ell=70, kappa=3/140`. Hence `kappa_G` and `2D/kappa_G` genuinely depend on the faithful representation.

## 3. Uniform gap, twist and deterministic-defect checks

Exact rational checks certify the group-uniform gap lower bounds at fixed invariant ratio `r = beta_W/(D kappa_G)`, where `m_G = arccosh(1 + (1/12)(1/r - 29/2))`: `r=1/16` gives `m_G > 4/9`; `r=1/24` gives `> 9/10`; `r=1/21` gives `> 5/6`; `r=1/48` gives `> 6/5`. Exact interval arithmetic gives `e < 68/25` and `21/(2500 e^2) > 113/100000`. No positive constant uniform in the group exists for the bare `beta_W` radius: along SU(N) fundamental the radius is `N^2/29` and along Sp(n) fundamental it is `2n(n+1)/29`, both unbounded.

For centre order z, the per-sector twist expression `z^3 e^{-1/548} - (z^3-1)` is positive exactly for z=2,...,8 and negative for z=9,...,12; the threshold `512 < 1/(1-e^{-1/548}) < 729` is certified, so the naive individual-sector bound is vacuous for z>=9 (including SU(N) N>=9). The exact 8-sector worst-case lower bound for |Z|=2 is `sqrt(8 e^{-1/548}-7) > 0.9926805`; the two-sector formula `sqrt(2e^{-1/548}-1)` is not a universal 8-sector bound. All sector ratios equal to 1 give Q=1, so there is no positive lower bound `8 log 2` or `8 log 3` without an extra upper bound `r_k <= c < 1`; with `r_k <= 1/2`, `Q >= 16/9`.

Deterministic-defect constants: `C* = 1708/25`, `delta_0 = 2/137`, `q = 3416/3425`, `1-q = 9/3425`, `1/4097 <= 2/8192 - 3/8192^2`, `delta_9 > x_* > delta_10 > 1/8192 > delta_11` with `x_* in (271157/1e8, 271158/1e8)`, `log(3425/3416) in (0.002631195, 0.002631196)` and `15 log 2 > 2/137`.

## 4. Corollary 166 admissibility interval table and all-group boundary

For the restricted SU(2) window of Corollary 166 (`k>=12`, `beta_W <= k+2`, even `L <= exp(2^k/(17k))`), exact rational logarithm bounds give the integer floor `m_k = floor(log_2 exp(2^k/(17k)))`:

| k | 2^k/(17k) | m_k | L_max interval | beta_end=k+2 | r=(k+2)/2 | q_W |
|---:|---:|---:|---|---:|---:|---:|
| 12 | 1024/51 | 28 | `(2^28, 2^29)` | 14 | 7 | 56/57 |
| 13 | 8192/221 | 53 | `(2^53, 2^54)` | 15 | 15/2 | 60/61 |
| 14 | 8192/119 | 99 | `(2^99, 2^100)` | 16 | 8 | 64/65 |
| 15 | 32768/255 | 185 | `(2^185, 2^186)` | 17 | 17/2 | 68/69 |
| 16 | 4096/17 | 347 | `(2^347, 2^348)` | 18 | 9 | 72/73 |
| 17 | 131072/289 | 654 | `(2^654, 2^655)` | 19 | 19/2 | 76/77 |
| 18 | 131072/153 | 1235 | `(2^1235, 2^1236)` | 20 | 10 | 80/81 |
| 19 | 524288/323 | 2341 | `(2^2341, 2^2342)` | 21 | 21/2 | 84/85 |
| 20 | 262144/85 | 4449 | `(2^4449, 2^4450)` | 22 | 11 | 88/89 |

Each `m_k` is certified by `m_k log 2 < 2^k/(17k) < (m_k+1) log 2` using rational log bounds; `m_k >= k` and `m_{k+1} > 1.7 m_k`. At the upper band `beta_W = k+2`, `r=(k+2)/2 >= 7` lies outside the all-group curvature range (`2/29`), perturbative block-Poincare range (`1/16`), and SU(2) sharp-quarter range (`1/8`). With `q_W = 4 beta/(4 beta+1) = 1 - 1/(4 beta+1)`, exact log bounds certify `eta = 48(1+6 beta)^2 q_W^{2^k-2} < 10^{-20}` for all k=12,...,20. The band also lies outside the all-group small-slope Doeblin smoothing range: `12(k+2) > log(4(k+2)+1)` for k=12..20 and `12(k+2) - k log 2 > 0` for all k>=1 (using `log 2 < 7/10`), whose threshold slope is `(log 2)/12 in (0.05776, 0.05777)`. This quantifies why Corollary 166 is a restricted SU(2)-specific route and is not a group-uniform input.

## 5. Verification, controls and reproducibility

The computation is deterministic, pure standard-library exact arithmetic with rational `exp`/`log`/`sqrt` enclosures; no floating-point comparison decides any inequality. It passes **154 checks, 0 failures**, including **22 corruption controls** (each a perturbed predicate that must fail, e.g., Cartan diagonal corruption, dropped root, mutated reflection image, perturbed dual Coxeter/Dynkin/Casimir/curvature constants, wrong centre SNF, perturbed gap/threshold/twist exponents, tampered digests, and a malformed-table detector). Twelve input files are pinned by SHA-256; a second full rerun produced byte-identical log, JSON and CSV outputs. The generated table is a properly quoted 47-row by 22-column CSV.

**Formatting erratum in the previously certified table file.** The earlier table CSV had a 15-column header but 17 SO(N) (N>=5) rows contained an unquoted comma in the family field `SO(N),N>=5`, so standard CSV parsers saw 16 fields in those rows; the values themselves were correct and matched the structured certificate on all 46 rows. The new table quotes fields correctly. This is a formatting defect only and changes no numeric result.

**Relation to previously recorded errata.** The computation independently confirms that the displayed ratio `3/(3/2)=2` for SU(3) in an earlier audit is wrong (the ratio `2D/kappa_G` is `6/(3/2)=4`), that the two-sector number `0.998175...` is not a universal 8-sector bound (the valid worst-case value is `0.9926806...`), and that the stale `8 log 2`/`8 log 3` twist forms do not hold without an extra upper bound on individual sector ratios.

## 6. Limits and open status

- **Labels:** `PROVED` for the exact finite/rational/interval root-system, Weyl, representation-theory, gap, twist, deterministic-defect and Corollary 166 computations at finite scope; `OPEN` for the all-groups physical construction, mass gap, all-torus bounds, local block Poincare estimate, reflection positivity and Clay-level statements.
- Nothing here proves or refutes an actual 4D SU(2) or general compact simple group Wilson theorem. In particular, Corollary 166 is not a hypothesis of Theorem 321; the hypothesis set is the local block Poincare bound together with the named regularity and Osterwalder-Schrader inputs. No group-uniform transfer theorem is proved. The all-groups extension remains open, and the SU(2) Clay problem is untouched.

## References and credits

1. D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, *One Cube Estimate Implies the Yang-Mills Mass Gap*, seventh version (4 November 2026), Hexagon preprint `hexagon:2610.00341v7`, CC BY 4.0, https://hexagonmath.org/2610.00341v7. Cited for Theorem 5/Table I, Theorem 321, Corollary 166, Proposition 323, and the conditional all-groups schema.
2. A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 November 2026), Zenodo 24094979, DOI `10.5281/zenodo.24094979`, CC-BY-4.0. Cited for the deterministic defect constants and centre-twist bounds.
3. Standard structure and representation theory of compact simple Lie groups (root systems, Cartan matrices, Weyl dimension formula, dual Coxeter numbers, Dynkin indices and centres); classical facts, not copied from any unlicensed source.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
