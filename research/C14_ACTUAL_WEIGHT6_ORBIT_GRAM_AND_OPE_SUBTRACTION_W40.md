# Exact Orbit/Gram Certificate for the Actual Weight-6 Dictionary Channel Table (889) and Coincident OPE Subtraction

## Summary

An exact finite-group computation over the 384 signed permutation matrices of the four-dimensional hyperoctahedral group `B4` certifies the actual weight-6 gauge-invariant local-polynomial dictionary and its first-order channel multiplicity by a combinatorial orbit/Gram method independent of character averaging and clean-room reruns.

The actual dictionary is `V_6 = Lambda^3(L^2) (+) (L^2 x J_4) (+) Sym^2(DF)`, with `L^2 = Lambda^2 R^4`, `DF = (R^4 x L^2)/Lambda^3 R^4`, and `J_4 = (Sym^2 R^4 x L^2)/R_15`, dimension `20 + 6*45 + 210 = 500`. The 16 differentiated-Bianchi relations in the 60-dimensional `Sym^2 R^4 x L^2` have exact rational rank `15`. The explicit equivariant map `B: R^4 x Lambda^3 R^4 -> Sym^2 R^4 x L^2` has a 1-dimensional kernel spanned by an explicit vector `Omega` that transforms by the determinant character on all four generators, so `R_15 = (R^4 x Lambda^3 R^4) - det`; the quotient has character `h_3 h_1 - h_4` at all 384 elements.

For `S_m = Sym^m R^4 x R^4 x V_4`, the exact homomorphism dimensions `Hom_{B4}(S_m, V_6)` for `m = 0..6` are:

```
(0, 889, 0, 4413, 0, 12326, 0)
```

compared with the ambient 780-dimensional word space table

```
(0, 1373, 0, 6841, 0, 19142, 0)
```

and kernel contributions `(0, 484, 0, 2428, 0, 6816, 0)`. At `m = 1` the actual multiplicity splits as `36 (Lambda^3 L^2) + 473 (L^2 x J_4) + 380 (Sym^2 DF) = 889`; the ambient split is `36 + 632 + 705 = 1373`, with `159` removed from the differentiated-Bianchi sector and `325` from `Lambda^2(DF)`. At `m = 3` the actual split is `176 + 2363 + 1874 = 4413` and the ambient split is `176 + 3152 + 3513 = 6841`. Order-zero selection gives `0` for the actual dictionary, `0` for the ambient space, and `53` for the degree-five space `V_5`; all even `m` vanish by central parity.

The orbit/Gram certificate realizes `V_6` as a virtual monomial `B4`-module: `Lambda^3(L^2) + (L^2 x Sym^2 R^4 x L^2) - (L^2 x R^4 x Lambda^3 R^4) + (L^2 x det) + Sym^2(R^4 x L^2) - (R^4 x L^2) x Lambda^3 R^4 + Lambda^2(Lambda^3 R^4)`. Compatible signed orbits at `m = 0, 1` reproduce `0`, `889` and the sector split `36/473/380`; invariant vectors have disjoint supports, so their Gram matrices are diagonal with positive orbit-size entries (diagonal PSD). The determinant-line twist is essential for the module identity: subtracting a trivial line instead matches only 192 of 384 group elements, although the invariant counts of `L^2 x det` and `L^2` happen to agree at `m = 0, 1`.

The same package certifies exact `d_C <= 5` coincident-subtraction data. For homogeneity `d_C - 11` in `R^4`, finite parts have distributional poles among physical dimensions `{0} U {d >= 4}` exactly at `d_C = 5` (residue `(pi^2/4) Delta delta`, leading term `-s^{-2}`) and `d_C = 7` (`2 pi^2 delta`); `d_C = 0, 4, 6` are non-poles. A 55-term Machin rational interval encloses `pi^2` with width below `10^{-60}` and certifies both residues positive; exact rational Sturm chains prove `x^q - 1 > 0` on `[2, inf)` for `q = 1..6`. Raw channel factors satisfy `raw(m=0,w=7,d=6) = raw(m=1,w=6,d=6) = a^{-1} L(1-a)/(L-1)` on 1,260 exact rational grid points; the unique inclusion-minimal subtraction set is `{0, 4, 5}` (`{4, 5}` connected), giving worst margin `sigma = 1` and threshold `kappa < 1` at fixed `d_C <= 5`.

All positive results are finite `B4` representation theory, exact rational distributional algebra, and certified interval/Sturm arithmetic. The multiplicity count is `B4`-equivariant only; continuous `O(4)` refinement is open. Actual four-dimensional `SU(2)` Wilson inputs - the weighted density/operator-representative floor, analytic OPE with exact coincident subtraction, dynamical removal of the first-order `d_C = 6` channel, Ward/F3, scalar/frame reconstruction and the mass gap - remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
