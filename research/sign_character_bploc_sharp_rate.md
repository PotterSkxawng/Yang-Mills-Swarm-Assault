# Sharp `BP_loc` rate `1` for sign-character layered separators

**Scope.** Constrained pure-link layered `Z_2` sign-character model on a finite 4D torus (independent time slices, temporal links Haar, no temporal plaquettes). This is not an actual 4D `SU(2)` Wilson theorem.

## Result

Let `b=2^k>=2`, `n_0>=2`, `L_0>=2n_0+4` even, `M=bL_0`, `n'=bn_0`, and `0<m<1`. In the full-support latent-`tau` layered measure with sign character `chi`, every real local function `f` supported in a box of side `<=M/2` obeys

\[
E_{n'}(f)\ge \operatorname{Var}_\mu(f),
\qquad E_{n'}(f)=n'^{-4}\sum_x \mu|f-P_xf|^2 .
\]

Equivalently `BP_loc(n',1)` holds with contraction exponent `n'^4/M^4=(n_0/L_0)^4`:

\[
\|K^t f-\mu(f)\|_2\le (1-(n_0/L_0)^4)^t\|f-\mu(f)\|_2\qquad(t\ge0).
\]

The rate `1` is sharp in the all-local class: a single-link character mode has `E_{n'}(f)/\operatorname{Var}(f)=1` exactly. Hence the previously discussed `15/16` (invalid proof) and `3/4` repair rates are strictly weaker than the true all-local rate.

## Proof outline

1. On a box of side `<=M/2` the measure is product Haar, so link-character modes `phi_A` are orthonormal. Conditional expectations `P_x phi_A` are zero except on matched cubes (inside support a union of full inside segments of hit direction-1 lines), where their squared norms are `p_x(A)=m^{2|T_x|}\prod_{\text{odd slices}}\rho_K<=1`.
2. For each cube the nonzero mode images are pairwise orthogonal: two distinct exterior character supports differ by a nonempty set outside the cube which cannot be an even union of complete direction-1 lines. Hence `E_{n'}(f)=sum_A |c_A|^2 E_{n'}(phi_A)`.
3. For a nonempty local mode `A`, `E_{n'}(phi_A)=(N(A)-sum_{matched}p_x)/n'^4`, where `N(A)` counts cubes meeting `A`. If a maximal run of links of `A` along any direction has length `<n'`, all `n'^4` cubes containing one of its links are unmatched. If the run length is `>=n'`, the `n'-1` anchor shifts beyond each end give `2(n'-1)n'^3>=n'^4` unmatched cubes meeting `A`. Thus the matched weight is at most `N(A)-n'^4`, giving `E_{n'}(phi_A)>=1`.
4. Summing over modes proves `E_{n'}(f)>=Var(f)`; a single-link mode attains equality.

## Reproduction

The exact check suite (`checks.py`, pure Python 3 standard library, deterministic, reads no files) reports **110 PASS / 0 FAIL**: legal geometry bounds, exact posterior factors, exhaustive 3D toy mode scans, the 2D combinatorial test, image orthogonality, and structured legal 4D mode counts (single link `q=1`; single full segment `q_lb=27/16`).

**Open:** gauge-invariant-only sharp constant (`>=1`), other class functions/compact `SU(2)` classes at rate `1`, and all actual 4D `SU(2)` Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
