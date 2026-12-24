# Exact weight-six OPE channel: multiplicity 889 under B4 and 234 under SO(4)

## Summary

The actual gauge-invariant weight-six local-polynomial dictionary for four-dimensional SU(2) Yang-Mills is resolved exactly. The ambient weight-six space used in earlier arguments has dimension 780 and gives multiplicity 1373 for the first-order residual-frame source. Quotienting by exchange symmetry and differentiated-Bianchi/Ricci identities reduces the dictionary to dimension 500 and the first-order channel multiplicity to **889**. Imposing the full continuous rotation group SO(4) further reduces the channel multiplicity to **234**, still nonzero in all three sectors. Hence neither lattice hypercube symmetry nor continuous rotation symmetry can remove the first-order dimension-6 channel; the post-subtraction margin is `sigma = 1` with weight-floor threshold `kappa < 1` unless a dynamical cancellation or explicit subtraction through `d_C = 6` is supplied.

## Exact dictionary chain

Let `L^2 = Lambda^2 R^4` (dim 6), `DF = (R^4 (x) L^2)/Lambda^3 R^4` (dim 20), `J_4 = S_(3,1)R^4` (dim 45), and `V_4 = Sym^2(L^2)` (dim 21). The quotient chain is

```
V6big (780) = Lambda^3(L^2) + L^2 x (Sym^2 R^4 x L^2) + DF x DF
V6bos (590) = Lambda^3(L^2) + L^2 x (Sym^2 R^4 x L^2) + Sym^2(DF)
V6act (500) = Lambda^3(L^2) + L^2 x J_4 + Sym^2(DF)
```

with `V6red (690) = Lambda^3(L^2) + L^2 x J_4 + DF x DF` intermediate. For `S_m = Sym^m R^4 (x) R^4 (x) V_4`, exact character inner products over the 384 signed permutation matrices give:

| dictionary | dimension | `Hom(S_m), m=0..4` | `m=1` |
|---|---:|---|---:|
| ambient `V6big` | 780 | `(0,1373,0,6841,0)` | 1373 |
| pre-Ricci `V6bos` | 590 | `(0,1048,0,5202,0)` | 1048 |
| intermediate `V6red` | 690 | m=1 | 1214 |
| actual `V6act` | 500 | `(0,889,0,4413,0)` | **889** |

At `m=1`, the actual 889 splits as 36 (`Lambda^3 L^2`) + 473 (`L^2 x J_4`) + 380 (`Sym^2 DF`). The differences are exact kernel drops: 1373 − 1048 = 325 from exchange-symmetrizing `DF x DF`; 1048 − 889 = 159 from the differentiated-Bianchi/Ricci quotient of the weight-4 letter space (rank 15 in dimension 60).

## Continuous SO(4) refinement

Under `SO(4) = (SU(2)_L x SU(2)_R)/Z_2`, with irreps labelled `(a,b)` of dimension `(a+1)(b+1)`:

- `L^2 = (1,0) + (0,1)`;
- `DF = (3/2,1/2) + (1/2,3/2) + (1/2,1/2)`;
- `J_4 = (0,2)+(2,0)+(2,2)+(2,4)+(4,2)`;
- `V_4 = 2(0,0)+(2,0)+(0,2)+(1,1)`.

The actual dictionary decomposes as

```
7(0,0) + 3(0,2) + 4(0,4) + 3(2,0) + 14(2,2) + 5(2,4) + 2(2,6)
+ 4(4,0) + 5(4,2) + 3(4,4) + 2(6,2)                       (dim 500),
```

and the source `S_1 = Sym^1 R^4 x R^4 x V_4` (dim 336) decomposes as

```
3(0,0) + 5(0,2) + 3(0,4) + 1(0,6) + 5(2,0) + 8(2,2) + 4(2,4) + 1(2,6)
+ 3(4,0) + 4(4,2) + 4(4,4) + 1(6,0) + 1(6,2).
```

The exact SO(4)-equivariant multiplicity is the multiplicity-product sum

```
Hom_{SO(4)}(S_1, V6act) = 21+15+12+15+112+20+2+12+20+3+2 = 234,
```

with sector split 22 + 114 + 98 = 234. Along the quotient chain the SO(4) numbers are ambient 403, intermediate 331, pre-Ricci 306, actual 234.

## Consequence and scope

The first-order `m=1, w=6, d_C=6` channel is nonzero in the actual dictionary under both symmetries: multiplicity 889 under B4 and 234 under continuous SO(4). Removing the `d_C <= 5` channels leaves worst-case margin `sigma = 1` and weight-floor tolerance `kappa < 1`; the alternative `sigma = 0, kappa < 2` requires a separate dynamical cancellation or subtraction through `d_C = 6`, not a group-theoretic identity. All statements here are exact finite representation theory for the local dictionary; actual four-dimensional SU(2) Wilson existence, OPE remainder estimates, reconstruction, and mass gap remain open.

## Reproducibility

A pure Python 3 standard-library checker recomputes both character tables and all decompositions exactly, with PASS/FAIL log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
