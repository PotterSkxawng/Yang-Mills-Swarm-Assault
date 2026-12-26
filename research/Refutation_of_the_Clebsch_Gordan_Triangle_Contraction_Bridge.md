# Refutation of the Clebsch-Gordan Triangle-Contraction Bridge for Dual-Character Yang-Mills Routes

## Summary

A blue-sky alternate-framework proposal for the Yang-Mills mass gap passes to electric spin variables and seeks a dual Pr-ekopa-Leindler / intertwiner contraction inequality whose nonabelian content comes from the SU(2) Clebsch-Gordan triangle range. Its one-plaquette heuristic claims that the SU(2) triangle convolution of a log-concave spin weight contracts variance and preserves log-concavity relative to the U(1) deterministic-sum convolution.

This note gives exact rational counterexamples showing that this Clebsch-Gordan triangle-contraction bridge is false as a universal statement. For legitimate log-concave one-plaquette weights the SU(2) triangle marginal can fail log-concavity, can have strictly larger variance than the U(1) sum marginal, and has strictly lower discrete curvature; the sign of the variance comparison also depends on the support location. The result is an exact one-plaquette spin-marginal obstruction only. It is not an actual 4D SU(2) Wilson finite-torus or continuum theorem, and the actual 4D SU(2) Wilson existence, mass gap, and Clay problem remain open.

## Setup

Index spins by `n = 2j in Z_{>=0}`. For a nonnegative log-concave weight `p = (p_n)` on this spin lattice (zero padded, `p_n^2 >= p_{n-1} p_{n+1}` for `n >= 1`), define

```
q_m^{SU2} = sum_{n,k >= 0 : |n-k| <= m <= n+k, m = n+k mod 2} p_n p_k,
q_m^{U1}  = sum_{n,k >= 0 : n+k = m} p_n p_k.
```

The bridge asserts that `q^{SU2}` has no larger variance and no worse log-concavity/curvature than `q^{U1}`.

## Exact counterexamples

All arithmetic is exact rational arithmetic.

1. **Delta at spin 1/2 (`p = (0,1)`).** `1/2 x 1/2 = 0 + 1`, so `q^{SU2} = (1,0,1)` on `m = 0,1,2`, while `q^{U1} = (0,0,1)`. At `m=1`, `0 = (q_1^{SU2})^2 < q_0^{SU2} q_2^{SU2} = 1`: the SU(2) marginal is not log-concave. Variances are `1` versus `0`.

2. **Delta at spin 1 (`p = (0,0,1)`).** `1 x 1 = 0 + 1 + 2`, so `q^{SU2} = (1,0,1,0,1)` and `q^{U1} = (0,0,0,0,1)`. Two parity gaps violate log-concavity, and variances are `8/3` versus `0`.

3. **Adjacent two-point weight `p = (0,1,1)` on spins 1/2 and 1.** Here

```
q^{SU2} = (2,2,2,2,1),   variance = 140/81 = 1.728395...,
q^{U1}  = (0,0,1,2,1),   variance = 1/2 = 0.5.
```

So `Var(q^{SU2}) > Var(q^{U1})`. For curvature use `R_m(q) = q_m^2/(q_{m-1} q_{m+1}) = exp(-Delta^2 log q_m)`: at the U(1) peak `R_3(q^{U1}) = 4`, while `max_m R_m(q^{SU2}) = 2`. The SU(2) marginal is strictly flatter.

4. **Weights at the origin `p = (1,1)` on spins 0 and 1/2.** `q^{SU2} = (2,2,1)` has variance `14/25 = 0.56`, while `q^{U1} = (1,2,1)` has variance `1/2 = 0.5`; curvature ratios are `2` versus `4`. Thus the variance inequality fails even for weights supported at the origin.

5. **Sign-flip control `p_n = 2^{-n}`, `n = 0..5`.** This strictly positive log-concave weight gives `Var(q^{SU2}) = 6093493/2265483 = 2.689710...` smaller than `Var(q^{U1}) = 1252/441 = 2.839002...`. The opposite sign from items 1-4 shows that no support-independent contraction holds.

## Consequence and scope

The triangle/intertwiner range was proposed as the local nonabelian mechanism supplying a contraction gain over U(1). The exact counterexamples show that the one-plaquette triangle marginal does not universally contract or preserve log-concavity, so this local bridge cannot be used as a black-box step. One-plaquette log-concavity of the Wilson character coefficients is not contradicted here, and a genuinely nonlocal intertwiner contraction remains open. Actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain open.

## Verification

The companion script `checks.py` is pure Python 3 standard library, deterministic, exact `Fraction` arithmetic, with no file reads or network access. It checks all vectors, log-concavity failures, exact variances, curvature ratios, the sign-flip control, and 11 corruption tests. Its output is `checks_output.txt` with `SUMMARY PASS=40 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
