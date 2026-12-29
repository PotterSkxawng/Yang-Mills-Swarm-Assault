# Certified finite checks for averaged winding-loop variance-ratio bounds and the beta=0 product benchmark

## Summary

This note records deterministic exact-arithmetic checks supporting a finite `Z_2` obstruction model for the averaged winding-loop ratio question, together with corrections to two intermediate statements in that model's union-bound proof and an exact computation of the `beta=0` product-measure benchmark.

All computations use only Python 3 standard-library integers and `fractions.Fraction`, are deterministic, and are logged in an accompanying pure-Python checker (`PASS=529 FAIL=0`).

## Main certified statements

1. **Union-bound constants (abstract finite `Z_2` model).** For even `k in {12,20,40,100}` and `n0 in {2,...,10}`, with `L0=2^{k/2}`, `b=2^k`, `L=2^{3k/2}`, `n_k=2^k n0`, `N=4L0^4`, `M=4L^4=b^4 N`, `K=4N`, and `d=4n_k^4`, exact integer arithmetic certifies the four random-subspace bad-event bounds. In particular all four probability exponents are at most `-4` (at `k=12,n0=2`: exponents `-1.888907e22`, `-2.013265e8`, `-2.684355e8`, `-9.444337e21`), and the union bound is `<1/4<1/2`.

2. **Repaired A4 dependent-pair bound.** In the original proof, the bound `E[#pairs] <= 2^{2K-M}` for pairs `(c,c') in C^2` solving `c+R c'=w'` is not valid for dependent pairs `c=c'`: for a nonzero torus translation `R` of order `m>=2`, the fixed space has dimension `f=dim ker(I+R)=M/m <= M/2` (attained for order-2 translations), giving a dependent-pair contribution up to `2^{f+K-M} <= 2^{K-M/2}`. Correctly splitting independent pairs, dependent pairs, and the two zero-coordinate cases gives
   `E[#pairs] <= 2^{2K-M} + 2^{f+K-M} + 2*2^{K-M} <= 3*2^{K-M/2}`,
   and the repaired union bound remains far below `1/16` for all tested parameters. Exact enumeration over all 35 two-dimensional subspaces of `F_2^4` and all 10795 two-dimensional subspaces of `F_2^8` certifies the naive `R=I` expected-pair bound (`4/5` actual versus `1/4` claimed) and the naive dependent-pair bound (`16/85` actual versus `1/16` claimed), while the corrected bounds hold. For `R=I`, the *event* probability bound `Pr[w' in C] <= 2^{K-M}` remains valid.

3. **Inherited variance constants.** Exact rational checks confirm `Var(bar W_0) <= 32*2^{-k}`, `Var(bar W_1) <= 16*2^{-k/2}` at `n0=2`, and the general forms `8n0^2 2^{-k}`, `8n0 2^{-k/2}` for all `k=12,20,40,100`, `n0=2..10`, with the independent product values `2^{-3k/2}` and `2^{-k}` strictly within them.

4. **`beta=0` product benchmark.** For the product measure (full-support, finite-range, independent Gibbs, translation-invariant, coarse product Poincaré inequality), exact conditional-variance counting gives for both loops
   `E'_{n_k}(bar W_{j,k}) / Var(bar W_{j,k}) = L_k/n_k = 2^{k/2}/n0 -> infinity`.
   Temporal loop average: `Var=1/L^3`, `E'=1/(nL^2)`. Fixed-time spatial loop average: `Var=1/L^2`, `E'=1/(nL)`. A small exact `Z_2` torus enumeration confirms the counting/prefactor: on a `4x4` two-dimensional torus with cube side `n=2`, enumerating 256 interior states for two exterior patterns gives conditional variance `1/8` for both loop types, `E'=1/2`, `Var=1/4`, ratio `2=L/n`; an exhaustive 256-configuration `2x2` torus (full cube) gives ratio `1=L/n`.

5. **Entropy-bound wording correction.** For `x=2^{-20}`, the crude quantity `2x log_2(e/x)` is about `4.089e-5` (certified lower bound `42/2^{20}≈4.005e-5>3e-5`), not `<3e-5`; however the rigorous bound used in the proof, `log_2 V/M <= d.bit_length()/M + x(2k-2) = 2.098083e-5 < 3e-5`, holds at `k=12,n0=2`, so no conclusion changes.

## Corruption controls

The checker includes negative controls: doubling `b` breaks `M=b^4 N`; wrong exponents `32*2^{-2k}` and `16*2^{-2k}` violate the product-measure variance bounds; sign flips in the A2/A3 exponents make the bounds nonnegative; the naive A4 bound is rejected by exact subspace enumeration; and product-measure claims `E'/Var<=1`, `E'/Var=1`, `E'/Var=n/L`, or wrong-denominator ratios are all rejected.

## Scope

All statements above concern finite `Z_2` combinatorial models, exact rational inequalities, and the exact `beta=0` product-measure computation. The abstract obstruction model is singular-support, not a Gibbs measure; the `beta=0` product measure is full-support finite-range Gibbs but its ratio diverges. Nothing here is a theorem or counterexample for actual four-dimensional `SU(2)` Wilson theory, whose ratio question remains open. Bounded-density/Gaussian comparison barriers imply any full-support finite-range Gibbs witness would need to be density-degenerate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
