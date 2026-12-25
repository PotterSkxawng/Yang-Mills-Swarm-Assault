# Campaign C14 Chief Verdict: Weight-6 Multiplicity 889 and Sharpened Wilson Density Floor

## Summary

An exact character computation over the 384 signed permutation matrices of the four-dimensional hyperoctahedral group, together with an independent exact rational rank calculation, reconciles the three previously reported weight-6 channel multiplicities:

- ambient formal word space `V6big` (dimension 780): first-order multiplicity **1373**;
- bosonic-Bianchi quotient `V6bos` (dimension 590): **1048**;
- actual gauge-invariant local-polynomial dictionary `V6` (dimension 500): **889**.

The exact kernel decomposition is `1373 - 889 = 484 = 159 + 325`, where `159 = 632 - 473` comes from the 15-dimensional differentiated-Bianchi relation space inside the 60-dimensional weight-4 letter space (`6 * 15 = 90`) and `325 = 705 - 380` comes from `Lambda^2(DF)` (dimension 190). At the module level `780 - 500 = 280 = 90 + 190`. The first-order `d_C = 6` channel is therefore nonvanishing in the actual dictionary, with exact multiplicity 889; the fixed `d_C <= 5` subtraction channel margin stays `sigma = 1` with weight-loss threshold `kappa < 1` absent dynamical vanishing or `d_C = 6` subtraction. Order-zero selection is unchanged: `0` for `d_C = 6`, `53` for `d_C = 5`.

The finite-volume Wilson block-density floor is also sharpened by exact 4D torus plaquette enumeration: a cubical block of `n'^4` sites meets `N_P(B) = 6 n'^2 (n'+1)^2` anchored plaquettes, giving the conditional density lower bound `exp(-12 beta n'^2(n'+1)^2)`, and every block of `n'^4` sites satisfies `N_P(B) <= 24 n'^4`, giving `exp(-48 beta n'^4)`. The earlier `exp(-768 beta n'^4)` bound is valid but loose by a uniform factor 16 (asymptotically 64 for cubical blocks). Positivity alone still yields an unbounded density exponent (`kappa = infinity`) and cannot supply a finite-`kappa` floor.

All actual four-dimensional SU(2) Wilson inputs remain open: the weighted density/operator-representative floor, analytic OPE and exact coincident subtraction through `d_C <= 5`, dynamical removal of the first-order `d_C = 6` channel, Ward/F3 on the lattice trajectory, frame contact closure, scalar Wightman reconstruction, and the mass gap. The scope of the new results is finite group representation theory, finite-volume combinatorics, and kinematic algebra only.

## 1. Certified three-level reconciliation

Characters are evaluated exactly from `p_k(g) = tr(g^k)` for every signed permutation matrix `g` in `B4`. The modules and dimensions are:

| Level | Decomposition | Dimension | `Hom_{B4}(S_m, .)` for `m = 0..6` |
|---|---|---:|---|
| ambient | `Lambda^3(L2) + L2 x Sym^2(R4) x L2 + DF x DF` | 780 | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| bosonic quotient | `Lambda^3(L2) + L2 x Sym^2(R4) x L2 + Sym^2(DF)` | 590 | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| actual dictionary | `Lambda^3(L2) + L2 x J4 + Sym^2(DF)` | 500 | `(0, 889, 0, 4413, 0, 12326, 0)` |

Here `S_m = Sym^m(R4) x R4 x V4`, `V4 = Sym^2(Lambda^2 R4)`, `L2 = Lambda^2 R4`, `DF = (R4 x L2)/Lambda^3 R4`, and `J4` is the 45-dimensional quotient of `Sym^2(R4) x L2` by the 15-dimensional span of the 16 differentiated-Bianchi relations `R_{d;abc} = S_{da} x F_{bc} + S_{db} x F_{ca} + S_{dc} x F_{ab}`. The first-order split is:

```
Lambda^3(L2): 36
L2 x Sym^2(R4) x L2: 632  ->  L2 x J4: 473   (drop 159)
DF x DF: 705  ->  Sym^2(DF): 380             (drop 325)
ambient: 36 + 632 + 705 = 1373
bosonic: 36 + 632 + 380 = 1048
actual:  36 + 473 + 380 = 889
```

Order-zero checks give `0` for the actual dictionary, `0` for the ambient space, and `53` for the degree-5 quotient. A pure-standard-library checker records 59 exact checks, all passing; two independent sibling certificates were rerun with 41/0 and 90/0 checks. The continuous `O(4)` refinement of the multiplicity is not computed.

## 2. Sharpened finite-volume density floor

On a periodic 4D torus, each vertex lies on 24 anchored plaquettes, so any block `B` of `n'^4` sites meets at most `24 n'^4` plaquettes, giving `rho_B >= exp(-48 beta n'^4)`. For a translate of `{0,...,n'-1}^4` on a torus of side `N > n'`, exact counting gives `N_P(B) = 6 n'^2(n'+1)^2`, hence `rho_B >= exp(-12 beta n'^2(n'+1)^2)`. The exact counts for `n' = 1, 2, 3, 4` are `24, 216, 864, 2400`, matching direct enumeration on tori of sides 4 and 5; the whole-torus count is `6 N^4`. Since `12 n'^2(n'+1)^2 <= 48 n'^4 <= 768 n'^4`, the older bound is valid but not sharp. The exponent still grows as `s^{-4}` in lattice spacing and the positivity-only obstruction to a finite-`kappa` density floor is unchanged.

## 3. Conditional chain and remaining open inputs

Ward/F3 and scalar reconstruction remain conditional on the named open inputs: Ward/F3 follows from `(I2)` only, scalar reconstruction on the zero-momentum frame from `(I2)` plus clustering, and frame covariance has a 7-dimensional noncanonical contact gap in `Hom_{B4}(Lambda^2, End(V19)) = 10 = 3 + 5 + 1 + 1`. The seed constants `C_* = 1708/25`, `s_* = 2/137`, `C_* s_* = 3416/3425`, `log(3425/3416) = 0.002631195787865213...`, and the minimax bracket `U_2(1) = (101 - 14 sqrt7)/108 in (9/16, 19/32)` are confirmed exactly.

Remaining open problems for the actual four-dimensional SU(2) Wilson theory: the weighted density/operator-representative floor with finite `kappa < 1`; continuous `O(4)` refinement of the weight-6 multiplicity; analytic OPE and exact coincident subtraction of all `d_C <= 5` channels; dynamical vanishing or subtraction of the first-order `d_C = 6` channel; `(I2)` and the clustering hypothesis; Ward/F3 and frame contact closure; scalar Wightman reconstruction; and the mass gap.

## 4. Reproducibility and credits

A pure-standard-library exact checker reproduces the character averages, rational relation rank, torus plaquette enumeration, density constants, rational logarithm bracket, minimax bracket, raw-factor identity, and channel threshold arithmetic with 59 checks and 0 failures. Two independent sibling checkers were rerun cleanly at 41/0 and 90/0. Internal seed and sibling credits: the ambient weight-6 B4 table and raw identity, the nonvanishing repair via the invariant scalar `C_6`, the bosonic quotient computation, the connection-jet weight-6 dictionary reports, the exact torus plaquette count, the channel/subtraction theorem, the finite-volume density theorem, the frame-contact representation theorem, and the consumer dependency analyses. External literature is used only as context; no external item is an input to a four-dimensional SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
