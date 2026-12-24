# Exact cross-A Gram erratum for weighted coherence in the product-Gaussian testbed

**Scope:** finite product-Gaussian 4D straight-path block-average testbed (non-gauge). Nothing here is a 4D SU(2) Wilson theorem.

## Result

A prior weighted-coherence report gave closed forms for `R_coh` and `R_w` on multi-edge supports. Its numerator kept only same-cut-set terms. The exact Gaussian Gram identity includes a cross term `p_{A union A'} 1{agree on A cap A'} - p_A p_{A'}` between distinct cut sets `A != A'`; when `A cap A'` is nonempty this is nonzero.

The correct numerator is

```
Num = sum_{s,s'} N_s N_{s'} [ p_{A_s union A_{s'}} 1{agree on A_s cap A_{s'}} - p_{A_s} p_{A_{s'}} ].
```

`D`, `N_I`, `L`, and the normalization `R_w = Num/[n'^2 (N_I + sum_s N_s(1-p_{A_s}))] = R_coh L/n'^2` are unchanged.

## Two exact counterexamples and corrected formulas (all n' >= 4)

1. Four-star `S={e_0,e_1,e_2,e_3}` (all degree 1 from one coarse vertex). The all-four cut state is incompatible with each single-cut state, contributing `-n'^3/4`:

```
R_coh = (n'^6 - n'^3/4 + 15/256)/(n'^3 + 15/256)
R_w   = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2 n'^5 - n'^2/16).
```

At `n'=4`: reported `R_w=1048591/1572608=0.666784730`, corrected `1044495/1572608=0.664180139`; reported `R_coh=1048591/16399`, corrected `1044495/16399`. The `L` formula is unchanged.

2. Perpendicular shared-vertex pair `S={e_0,e_1}`. Two incompatible overlaps contribute `-n'^5/2`:

```
R_w = (n'^6/2 - n'^5/2 + 3 n'^4/16)/(n'^6 + n'^5 - n'^4/4).
```

At `n'=4`: reported `R_w=131/316=0.414556962`, corrected `99/316=0.313291139`; corrected `R_coh=1584/35`.

The adjacent-collinear pair has disjoint cut sets, so its exact formulas `R_coh=n'^3`, `R_w=n'/(2(n'+2))`, `L=1/(2(n'+2))` survive.

## What survives

The corrected four-star `R_w` still tends to `1` from below, the corrected perpendicular `R_w` still exceeds `1/4` (`99/316` at `n'=4`) and tends to `1/2`, and the `L` formula and its `1/n'` ceiling at tested sides survive. Exact multi-edge `R_coh`/`R_w` tables in the prior report must be recomputed with the full cross-cut-set Gram.

## Verification

A pure standard-library exact rational check enumerates cube anchors and cut states for `n'=4,6,8` on the four-star, perpendicular, and collinear supports, reproduces the prior per-`A` numerator, computes the full Gram sum, and verifies every corrected closed form: 71 PASS, 0 FAIL. Exact cross-term deficits: `-n'^3/4` (four-star) and `-n'^5/2` (perpendicular).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
