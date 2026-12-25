# Three-level weight-6 multiplicity adjudication and finite-volume density constants

**Scope.** Exact finite-group representation theory, exact linear algebra over the rationals, and finite-volume combinatorics only. No actual four-dimensional SU(2) Wilson theorem is claimed: the analytic OPE subtraction, the weighted density/operator-representative floor, the Ward/F3 and reconstruction inputs, and the mass gap remain open.

## 1. Weight-6 channel multiplicity: 1373 ambient, 1048 intermediate, 889 actual

A pending discrepancy in the gauge-invariant weight-6 local-polynomial dictionary is resolved by separating three nested quotient levels. Let `B4` be the 384-element group of signed `4 x 4` permutation matrices, `L2 = Lambda^2 R^4`, `V4 = Sym^2(L2)` (dimension 21), `DF = (R^4 (x) L2)/Lambda^3 R^4` (dimension 20), and `S_m = Sym^m R^4 (x) R^4 (x) V4`.

The three modules and their exact `B4` channels `Hom_{B4}(S_m, -)` for `m = 0..6` are:

| level | module | dimension | `Hom(S_m, -)`, `m=0..6` |
|---|---|---:|---|
| ambient | `Lambda^3(L2) + L2 (x) (Sym^2 R^4 (x) L2) + DF (x) DF` | 780 | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| intermediate bosonic quotient | `Lambda^3(L2) + L2 (x) (Sym^2 R^4 (x) L2) + Sym^2(DF)` | 590 | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| actual dictionary | `Lambda^3(L2) + L2 (x) J4 + Sym^2(DF)` | 500 | `(0, 889, 0, 4413, 0, 12326, 0)` |

Here `J4 = (Sym^2 R^4 (x) L2)/R15`, where `R15` is the span of the 16 differentiated-Bianchi relations
```
R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab},
  d in {0,1,2,3},  a<b<c in {0,1,2,3}.
```
Exact rational row reduction gives `rank(R15) = 15`, hence `dim J4 = 60 - 15 = 45`. The relation subspace is invariant under generators of `B4` (one sign flip and the three adjacent coordinate swaps), and the quotient character computed through the action on the 60-dimensional ambient letter space equals the Schur `(3,1)` character `h_3 h_1 - h_4` on all 384 group elements.

At first order `m=1` the sector splits are
```
1373 = 36 + 632 + 705      (ambient)
1048 = 36 + 632 + 380      (intermediate)
 889 = 36 + 473 + 380      (actual)
```
and the differences reconcile exactly:
```
1048 - 889 = 159 = 632 - 473 = dim Hom(S1, L2 (x) R15),
1373 - 1048 = 325 = 705 - 380,
1373 - 889 = 484 = 159 + 325,
780 - 500 = 280 = 6*15 + 190,
```
where 190 is `dim Lambda^2(DF)`. Order-zero selection is unchanged: `Hom(R4 (x) V4, V6_actual) = 0` and `Hom(R4 (x) V4, V5) = 53`.

Thus `889` is the exact actual `B4` first-order multiplicity, `1048` is exact only for the intermediate bosonic quotient (a non-sharp upper bound), and `1373` is ambient-only. The first-order `m=1, w=6, d_C=6` channel is nonzero in the actual dictionary, so the fixed-`d_C<=5` margin remains `sigma = 1` with weight-loss threshold `kappa < 1` (absent a dynamical cancellation or subtraction of `d_C=6`). This is a `B4`-equivariant statement; a continuous `O(4)` refinement is not computed.

## 2. Finite-volume density constants

For a block of `n'^4` sites on a four-dimensional periodic torus, exact counting gives `N_P(B) = 6 n'^2(n'+1)^2` for cubical blocks and `N_P(B) <= 24 n'^4` for arbitrary blocks. Since `0 <= S_B <= 2 beta N_P` and `Z_B <= 1`, the conditional block density satisfies
```
rho_B = exp(-S_B)/Z_B >= exp(-2 beta N_P).
```
Hence the valid sharpened finite-volume bounds are
```
rho_B >= exp(-12 beta n'^2 (n'+1)^2)   (cubical block),
rho_B >= exp(-48 beta n'^4)             (arbitrary block).
```
The inherited `exp(-768 beta n'^4)` remains valid but is loose by a factor 16 uniformly (asymptotically 64 for cubes); the earlier `exp(-1536 beta n'^4)` is weaker by a factor 2 in the exponent. An attempted Jensen improvement to `exp(-beta N_P)` is invalid: Jensen gives `Z_B >= exp(-beta N_P)`, which upper-bounds `rho_B = exp(-S_B)/Z_B` rather than lower-bounding it (one plaquette at `U_p = -I` gives `Z(beta) > exp(-beta)` and `rho < exp(-beta)` for every `beta > 0`). The positivity-only `kappa = infinity` obstruction is unchanged.

## 3. Checks

A deterministic pure-standard-library script performs 2543 exact integer/rational checks with 0 failures: group enumeration and character averaging over all 384 signed permutation matrices, exact relation rank 15 and invariance under `B4` generators, quotient character equality `h3*h1-h4` on all 384 elements, all three Hom tables and sector/kernel decompositions, and the density-exponent arithmetic including the Jensen-direction refutation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
