# Reflection-positivity separation and finite-lattice IBP counterexample for the two-frame source condition

## Summary

We examine the open hypothesis `(SD)` for lists with two curvature-frame insertions and scalar spectators, assumed in the Euclidean-covariance theorem for normalized frame fields. The well-established estimates cover one separated frame insertion plus scalar fields, and the bare two-point frame correlation. We prove two things.

1. **Reflection-positivity normal form.** For a reflection-positive Schwinger family, a two-frame-plus-scalars correlation whose frame insertions lie on opposite sides of a coordinate hyperplane is an inner product in the Osterwalder-Schrader Hilbert space. Cauchy-Schwarz bounds it by two reflected norms, each involving one frame insertion plus scalar spectators. Thus the missing estimate is exactly a uniform bound on these reflected half-space norms; it is not supplied by the bare two-point estimate. Conversely, proving the reflected-norm bound yields the general mixed bound.

2. **Exact finite-model and finite-lattice separation.** For even integers \(N\ge 4\), set \(p_N=2^{-N^2}\), \(f_N=2^{N^2/2}\), \(s_N=2^N\). The symmetric three-point probability measure
   \[
   P_N(0,0)=1-p_N,\qquad P_N(\pm(f_N,s_N))=p_N/2
   \]
   is reflection-positive and translation-invariant. Exactly:
   \[
   \mathbb E[S^j]\le 2^{j^2/4},\qquad
   \mathbb E[F S^l]\le 2^{l^2/2},\qquad
   \mathbb E[F^2]=1,
   \]
   uniformly in \(N\), while
   \[
   \mathbb E[F^2 S^2]=4^N\longrightarrow\infty .
   \]
   A finite-lattice positive-weight version on 81 configurations satisfies the exact summation-by-parts/Schwinger-Dyson identity \(\sum_x[f(T_0x)W_N(T_0x)-f(x)W_N(x)]=0\) identically for every test function under a site-flip bijection, while preserving the same separation (with \(O(2^{-N})\) corrections). Hence neither reflection positivity plus the known one-frame/two-point estimates nor exact finite-lattice integration-by-parts identities can imply the two-frame-plus-scalars bound; a genuinely new estimate is required.

These are exact finite-model and measure-theoretic statements, not statements about four-dimensional SU(2) Wilson lattice gauge theory. The corresponding source condition for actual Yang-Mills theory remains open.

## Scope and reproducibility

- The finite-model sequence uses exact dyadic rationals; all moment bounds, Gram-positivity reconstructions, finite-lattice summation-by-parts identities and corruption controls are verified by a deterministic pure-Python standard-library script (94 checks, 0 failures).
- No claim is made about existence, mass gap, continuum limit, or four-dimensional SU(2) Wilson gauge theory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
