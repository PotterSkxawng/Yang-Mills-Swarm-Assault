# Kill-Certificate and Variance-Order Dichotomy for the Averaged-Loop E4 Ratio Witness

**Scope:** finite-volume actual 4D SU(2) Wilson lattice gauge theory on a four-torus; exact logical/quantifier analysis of the averaged winding-loop E4 ratio statement; audit of model-class obstructions. No continuum, mass-gap, or Clay claim is made. The ultraviolet-wing ratio statement itself remains **OPEN**.

## 1. Definitions and the exact target

For an even integer `k>=12`, put

- `L0 = 2^{k/2}`, `b = 2^k`, `L_k = 2^{3k/2} = b L0`, `n_k = b n0` (fixed `n0>=2`), `beta_k = k+2`;
- `mu_k`: actual 4D SU(2) Wilson measure on `Lambda_{L_k}=(Z/L_k)^4` with action `S(U)=sum_p (1 - (1/2) Re Tr U_p)`;
- for a cube `V_x = x + {0,...,n_k-1}^4` and the exterior link sigma-algebra `F_{V_x^c}`,
  `E'_{n_k}(f) = n_k^{-4} sum_{x in Lambda_{L_k}} E_{mu_k} Var_{mu_k}(f | F_{V_x^c})`;
- averaged winding loops `bar W_{0,k}` (time-winding Polyakov loops averaged over transverse positions) and `bar W_{1,k}` (fixed-time spatial winding loops averaged over the transverse plane), each real, gauge-invariant and bounded by `2` in absolute value.

The actual-Wilson E4 ratio statement (E4-W) is:

> For every fixed `n0>=2` there exist `c(n0)>0` and even `K(n0)` such that for every even `k>=K(n0)` and both `j in {0,1}`,
> `E'_{n_k}(bar W_{j,k}) >= c(n0) Var_{mu_k}(bar W_{j,k})`.

Its literal negation (the kill predicate) is: there exist a fixed `n0>=2` and `j in {0,1}` and an infinite sequence of even `k_m -> infinity` on the ultraviolet-wing parameters above such that
`E'_{n_{k_m}}(bar W_{j,k_m}) / Var_{mu_{k_m}}(bar W_{j,k_m}) -> 0`.
Equivalently `liminf_{even k->infty} min_{j=0,1} E'_{n_k}(bar W_{j,k}) / Var_{mu_k}(bar W_{j,k}) = 0` for some fixed `n0`.

**Quantifier lock (`PROVED`, logic).** A fixed-torus low-temperature limit, a single finite torus, a finite table of `k` values, or a family of tori not following the coupled scaling `(beta_k, L_k, n_k)` does not satisfy this negation. In particular, only an infinite ultraviolet-wing subsequence can refute E4-W.

## 2. Operator identity and relative-variance form

Let `P_x f = E_mu(f | F_{V_x^c})` and `Pbar_n = L^{-4} sum_x P_x`. Since each `P_x` is an orthogonal projection with `E[P_x f]=E[f]`, for every finite measure and real `f in L^2(mu)`,

`E'_n(f) = (L/n)^4 ( E[f^2] - E[f Pbar_n f] )`.

For centered `f`, writing `R(f) = E[f Pbar_n f] / Var(f) in [0,1]`,

`E'_n(f)/Var(f) = (L/n)^4 (1 - R(f))`,   `1 - R(f) = (n/L)^4 E'_n(f)/Var(f)`.

Along the ultraviolet wing `(L_k/n_k)^4 = 2^{2k}/n0^4` and `(n_k/L_k)^4 = n0^4 2^{-2k}`. Hence `E'_{n_k}(bar W_{j,k})/Var(bar W_{j,k}) -> 0` if and only if `1-R_k = o(n0^4 2^{-2k})`, i.e. cube exteriors capture the averaged-loop variance to relative accuracy `o(2^{-2k})`. This identity is **PROVED** for all finite measures.

## 3. Rescaled-variance kill-certificate theorem

**Theorem A (unconditional Popoviciu upper bounds, actual 4D SU(2) Wilson).** On the ultraviolet wing, for every `k` and both loops,

`E'_{n_k}(bar W_{0,k}) <= 4 n0^2 2^{-k}`,   `E'_{n_k}(bar W_{1,k}) <= 4 n0 2^{-k/2}`.

*Proof.* Changing all links anchored in a cube `V_x` changes `bar W_0` by at most `4 n^3/L^3` (the cube's transverse projection meets `n^3` winding columns, each loop value ranges over `[-2,2]`), and changes `bar W_1` by at most `4 n^2/L^2`; only the `n L^3` anchors whose cube meets the fixed-time slice contribute to `bar W_1`. Popoviciu's inequality `Var(f|F) <= (range)^2/4` gives bounds `4n^6/L^6` and `4n^4/L^4`; multiplying by `n^{-4}`, summing over `L^4` anchors (respectively `nL^3` anchors), and inserting `n_k=2^k n0`, `L_k=2^{3k/2}` gives the stated values. ∎

**Theorem B (kill certificate; actual 4D SU(2) Wilson, PROVED).** Fix `n0>=2`. Along even `k` on the ultraviolet wing:

1. If `limsup_{k->infty} 2^k Var_{mu_k}(bar W_{0,k}) = +infty`, then along a subsequence
   `E'_{n_k}(bar W_{0,k}) / Var_{mu_k}(bar W_{0,k}) <= 4 n0^2 / (2^k Var_{mu_k}(bar W_{0,k})) -> 0`.
   This is a certified actual-Wilson ultraviolet-wing witness family, and E4-W fails for `j=0`.
2. If `limsup_{k->infty} 2^{k/2} Var_{mu_k}(bar W_{1,k}) = +infty`, then E4-W fails for `j=1` with ratio `<= 4 n0 / (2^{k/2} Var_{mu_k}(bar W_{1,k})) -> 0`.
3. Conversely, if E4-W holds with a constant `c(n0)>0`, then for all large even `k`,
   `2^k Var_{mu_k}(bar W_{0,k}) <= 4 n0^2 / c(n0)` and `2^{k/2} Var_{mu_k}(bar W_{1,k}) <= 4 n0 / c(n0)`.

*Proof.* Immediate from Theorem A: divide the upper bounds by `Var`, and rearrange. ∎

**Corollary (variance-order dichotomy and tension with quoted variance caps).** E4-W implies that the averaged-loop variance is at most `O(2^{-k})` for `j=0` and at most `O(2^{-k/2})` for `j=1`; any proof that `Var(bar W_{0,k})` grows faster than `2^{-k}` along the ultraviolet wing (for example `Var >= c' 2^{-k} k`, or a zero-mode/holonomy bound `Var >= c' > 0`) is simultaneously a certified kill of E4-W. Conversely, an upper bound of the form `Var(bar W_{0,k}) <= 8 n0^2 2^{-k}`, `Var(bar W_{1,k}) <= 8 n0 2^{-k/2}` (the quoted, unrefereed variance caps used in earlier work) has the same order as Theorem A, with upper/upper ratio exactly `1/2`, and caps `2^k Var(bar W_0) <= 8 n0^2`, `2^{k/2} Var(bar W_1) <= 8 n0`. A proof that the low-temperature/small-volume regime drives `2^k Var -> infinity` would both kill E4-W and refute those quoted caps. Neither the cap nor the growth statement is proved here; the kill test is exactly this sharp variance-order question, or a direct proof that `E'_{n_k}(bar W_{j,k}) = o(Var(bar W_{j,k}))` along an infinite ultraviolet-wing subsequence.

## 4. Fixed-torus low-temperature theorem (exact scope; not a kill of E4-W)

**Theorem C (fixed `L`, `beta->infty`; actual 4D SU(2) Wilson).** For each fixed `L>=2`, `1<=n<L`, `j in {0,1}`,

`lim_{beta->infty} E'_{n,mu_{L,beta}}(bar W_j) / Var_{mu_{L,beta}}(bar W_j) = 0`.

*Proof structure (conditional on Lemma D below).* (i) The Wilson action `S>=0` vanishes exactly on flat connections, so every weak limit `nu` of `mu_{L,beta}` as `beta->infty` is supported on flat connections. (ii) For `n<L` and any anchor `x`, each coordinate projection of `V_x` misses some site; taking a base site outside all projections gives, in every direction, a straight winding loop avoiding `V_x`. On a flat connection all straight winding loops in a direction have conjugate holonomy, so `bar W_j` equals a continuous function of exterior links alone for every cube. (iii) By minimality of conditional variance, `E_{mu_beta} Var(f|F_{V_x^c}) <= E_{mu_beta}[(f-g_x)^2] -> 0` for the flat exterior predictor `g_x`; averaging over the finitely many anchors gives `E'_{n,mu_beta}(f) -> 0`. (iv) `Var_{mu_beta}(bar W_j) -> Var_nu(bar W_j)`, and Lemma D gives positivity; the ratio tends to zero.

**Lemma D (flat-moduli non-degeneracy; proof sketch with gaps; proved for finite gauge groups in prior work).** Every weak limit `nu` of `mu_{L,beta}` has `Var_nu(bar W_0)>0` and `Var_nu(bar W_1)>0`. Sketch: flat SU(2) connections modulo gauge correspond to commuting 4-tuples in SU(2) modulo conjugation, i.e. a `T^4/Z_2` holonomy moduli space with orbifold points at central tuples; a finite-dimensional Laplace expansion at `S=0` with the twisted adjoint Hessian on the normal bundle gives `nu` a positive density (integrable near orbifold points) on the smooth stratum, so the nonconstant traces `ReTr(h_0)`, `ReTr(h_1)` have positive variance.

**Scope.** Theorem C is a finite-volume actual-Wilson statement at fixed `L` as `beta->infty`. It does not refute E4-W: along the ultraviolet wing `beta_k=k+2` and `L_k=2^{3k/2}->infty` simultaneously, so the fixed-`L` limit is not uniform and never sits on the ultraviolet-wing quantifier row. It shows that no positive constant can be uniform over all finite actual-Wilson tori; E4-W is necessarily a statement about the coupled scaling. For finite gauge groups the analogue is proved without a gap (uniform flat measure gives `E'=0<Var`, and actual Wilson converges to it as `beta->infty`).

## 5. Model-class barrier extension audit

- **Gaussian gauge-invariant gap.** The ratio bound `E'_n(f)/Var(f) >= m/M` for bounded-spectrum Gaussian gauge-invariant laws is Gaussian-specific; the actual Wilson measure is non-Gaussian. No extension to actual Wilson is proved.
- **Finite `Z_2` spectrum / singular `Z_2` models.** These are finite abelian models with `E'=0` or exponentially small `E'/Var`; they are not finite-`beta` Gibbs measures on SU(2). Full-support finite-volume Gibbs mixtures with full-torus interaction also fail to imply E4-W, but they are not uniform-local finite-range and not Wilson. No extension to actual Wilson is proved.
- **Flat-sector hidden mode.** For finite gauge groups on a fixed torus, uniform flat connections have `E'=0<Var` for every `n<L` and actual Wilson converges to them as `beta->infty`. Theorem C extends this mechanism to actual 4D SU(2) Wilson at fixed `L`, conditional on Lemma D, but not along the ultraviolet wing: `beta_k=k+2` grows too slowly relative to `L_k^4` for exact flat concentration, and rate control uniform in `L` is missing. The exact missing uniform lemma is a quantitative flat-dominance estimate along the ultraviolet wing (equivalently the rescaled-variance unboundedness of Theorem B or a direct `o(2^{-2k})` relative conditional-variance bound). No such lemma is proved; heuristic asymptotic-scaling estimates suggest small-volume holonomy dominance but are not a rigorous actual-Wilson result and must not be promoted.

## 6. Certified exact checks

A deterministic pure-Python standard-library script (`checks.py`, exact `Fraction`/integer arithmetic; no floating point decides any comparison) reports `PASS=222 FAIL=0`, exit 0. It checks: ultraviolet-wing arithmetic (`(L/n)^4=2^{2k}/n0^4`, legality, `beta_k` vs `log2 L_k`); exact 4D small-torus loop-incidence enumeration on `(L,n)=(2,1),(3,2),(4,2),(4,3)` confirming the product-Haar values `E'_U=(nL^2)^{-1},(nL)^{-1}`, `Var_U=L^{-3},L^{-2}`, ratio `L/n`, affected-count identities `n^3 L^4`, `n^3 L^3`, and the whole-torus `n=L` ratio `1`; the operator identity on a two-anchor finite probability space with two corruption controls; kill-certificate thresholds for `k=12,20,40`, `n0=2,3`, sample constants `c in {1/8192,1/100,1/10^6}`, the upper/upper ratio `1/2`, and the model sequence `Var_k=k 2^{-k}` giving `2^k Var=k -> infinity` and `E'/Var <= 16/k -> 0`; De Morgan normal-form truth tables, finite-prefix non-certifiability, and off-wing scope checks; and an exhaustive exact 2D `Z_2` Wilson `L=2` table reproducing ratios `90774/376187`, `156945379734/72158095357367`, `165669495337997334/7750290793476585748667` for `Q=10,100,1000` and `2` at `beta=0`, plus a 4D-style averaged-loop analogue and a tampered-table corruption control. The 2D `Z_2` table and finite-group statements are non-4D, non-SU(2) testbeds only.

## 7. Verdict and limitations

The averaged-loop E4 ratio statement E4-W for actual 4D SU(2) Wilson remains **OPEN**. No certified actual-Wilson ultraviolet-wing witness with `E'(bar W)/Var(bar W) < c` is constructed; no actual-Wilson proof of E4-W is constructed. What is proved unconditionally is the operator/relative-variance reduction, the Popoviciu upper bounds, and the rescaled-variance kill-certificate theorem with its order-lock corollary; Theorem C is exact-scope finite-volume and conditional on the flat-moduli non-degeneracy lemma. No toy, finite-group, or lower-dimensional result is presented as an actual 4D SU(2) Wilson proof or counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
