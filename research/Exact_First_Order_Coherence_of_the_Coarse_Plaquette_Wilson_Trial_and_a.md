# Exact First-Order Coherence of the Coarse-Plaquette Wilson Trial and a Path-System Scope Audit

**Scope.** The statements below concern actual 4D SU(2) lattice gauge theory on a finite no-wrap periodic torus at leading (first) order in the inverse coupling `beta_W`, equivalently the `beta_W -> 0` limit of the coherence ratio for a fixed observable, together with exact finite-torus geometry of the `b=2` block map. They do not prove or refute a finite-`beta_W` all-observable coherence bound, weighted coherence, common-mode elimination, mass gap, or continuum limit.

## 1. Exact first-order coherence of the coarse-plaquette trial

Let `Lambda_{2L}` be the fine torus of side `M=2L`, with the isotropic `b=2` straight-path block map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`, `y in Lambda_L`. Let `g_P = Tr_fund(V_{\partial[0,2]^2})` be the trace of the `2x2` fine square loop on the boundary of one coarse plaquette. In the base-in-cube (BASE) cube convention and even cube side `n' = 2n >= 4`, the order-`beta_W` leakage functions `Q_{1,x}` for all cube anchors `x` were previously enumerated into 17 types grouped in 5 cut states with multiplicities
```
c = [n'^2, (n'-1)^2, n'-1, n'-1, 1,  (n'-1)^2, n'-1, n'-1, 1, ... four blocks]
```
(summing to `5n'^2`), and an exact `17 x 17` Gram matrix `G_{ij} = <Q_i,Q_j>_0` with entries in `(1/16) Z`. Its diagonal norms are `5 x 1/16`, `8 x 1/8`, `4 x 3/16`; the only nonzero cross-block entry is `<Q_5,Q_13>_0 = 1/16`.

The first-order coherence numerator and diagonal denominator are
```
N = sum_{i,j} c_i c_j G_ij = ||sum_x Q_{1,x}||^2,    D = sum_i c_i G_ii = sum_x ||Q_{1,x}||^2.
```
Exact summation gives the polynomial identities (certified by exact rational interpolation through seven points)
```
N = n'^2 (7 n'^2 + 8) / 16,       D = n' (5 n' + 8) / 16,
```
and therefore the exact first-order coherence law
```
R_coh^(1)(g_P) = N / D = n' (7 n'^2 + 8) / (5 n' + 8)
                        = 4 n (7 n^2 + 2) / (5 n + 4),        n' = 2 n.        (1)
```
Values:

| `n'` | `N = ||sum Q_1||^2` | `D = sum ||Q_1||^2` | `R_coh^(1)(g_P)` | `R / n'^2` |
|---:|---:|---:|---:|---:|
| 4 | 120 | 7 | 120/7 | 15/14 |
| 6 | 585 | 57/4 | 780/19 | 65/57 |
| 8 | 1824 | 24 | 76 | 19/16 |
| 10 | 4425 | 145/4 | 3540/29 | 177/145 |
| 12 | 9144 | 51 | 3048/17 | 127/102 |
| 20 | 70200 | 135 | 520 | 13/10 |

Exact algebra also gives
```
7/5 - R/n'^2 = 8 (7 n' - 5) / (5 n' (5 n' + 8)) > 0,
```
so `R/n'^2` increases strictly to `7/5` from below. Consequently any all-observable first-order coefficient `C_1` in `R_coh^(1)(g) <= C_1 n'^2` (BASE, standard block map) must satisfy `C_1 >= 7/5`. The explicit trial does not saturate the earlier coarse bounds `3` or `5`; exact gaps are `3n'^2 - R = 216/7, 1272/19, 116, 5160/29, 4296/17` and `5n'^2 - R = 440/7, 2640/19, 244, 10960/29, 9192/17` at `n'=4,6,8,10,12`.

## 2. Two path systems and a scope erratum

Two inequivalent meanings of "coarse straight path" appear in the coherence literature:

1. **Literal isotropic `b=2` block map.** Coarse links are `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` with `y in Lambda_L`, i.e. both halves have all transverse fine coordinates even. On a fine torus of side `M=2L` there are `4 L^4` coarse links, using `8 L^4` of the `64 L^4` fine links (`1/8` coverage); fine links at odd transverse coordinates are internal fibre links.

2. **Longitudinal-dimer path cover.** Every length-2 straight segment whose start has even longitudinal coordinate and arbitrary transverse coordinates is treated as a coarse path. This uses `32 L^4` paths, eight times as many as the isotropic block map, and covers every fine link exactly once (two halves per path). It is not the isotropic `Lambda_L` block map: it keeps fine resolution in the transverse directions.

Exact enumeration on the `M=8`, `L=4` torus gives:
- isotropic block map: `1024 = 4L^4` coarse links covering `2048/16384 = 1/8` of fine links;
- dimer cover: `8192 = 32L^4 = 8 x 1024` paths covering every one of the `16384` fine links (two halves per path).

For all `6 M^4 = 24576` unit fine plaquettes:
- under the isotropic block map, a unit plaquette touches **0** coarse paths (`18432` plaquettes, three quarters) or **2** coarse paths (`6144`, one quarter), and **never 4**;
- under the longitudinal-dimer cover, every unit plaquette touches exactly **4** paths (`24576`).

Analytic reason: for a plaquette in the `(mu,nu)` plane, a fine link of direction `mu` lies on an isotropic block coarse link only if both off-plane transverse coordinates are even; when they are, exactly one of the two parallel in-plane links lies on a coarse link, and similarly in the `nu` direction. Hence the touched count is `2` with fraction `1/4`, otherwise `0`, never `4`.

The earlier first-order all-observable theorem `R_coh^(1)(g) <= 3 n'^2` (BASE) / `<= 5 n'^2` (closed-link) was derived using the longitudinal-dimer cover: its active-anchor counts `3n'^2` and `5n'^2` are reproduced exactly on that path system. Its key channel step assumes that each unit fine plaquette touches four distinct coarse paths, which holds for the dimer cover but fails for the literal isotropic block map. Therefore that proof does not establish the first-order all-observable bound for the isotropic `b=2` block map; it applies to the longitudinal-dimer path system unless re-proved. The exact coarse-plaquette law (1), by contrast, concerns the isotropic block map and is unaffected.

For a fixed fine plaquette at an even-even base under the literal isotropic block map, a necessary support count (internal top/right links outside the cube, at least one coarse plaquette link inside, neither touched coarse path fully inside) is exactly `n'^2` anchors in BASE and `2n'^2` in the closed-link convention for `n'=2,4`. This is a geometry count only, not an all-observable coherence bound; the shared internal fine-link variables remain to be controlled.

## 3. Verification and scope

A deterministic pure-Python standard-library verification script using exact rational arithmetic checks: the exact Gram-table symmetries and norm multiplicities; the anchor count vectors at `n'=4,6`; the closed `N,D,R` formulas and table at `n'=4,6,8,10,12,20`; the exact gap identities and strict bounds; polynomial interpolation identities; corruption tests; all `M=8` torus path counts and plaquette-touch histograms; the dimer active-anchor counts `3n'^2/5n'^2`; and the isotropic support counts. All claims remain at leading order in `beta_W`, for the specified cube convention and finite no-wrap torus; no all-order or continuum statement is asserted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
