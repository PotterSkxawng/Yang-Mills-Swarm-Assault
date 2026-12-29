# Averaged winding-loop E4 ratio witness in four-dimensional SU(2) Wilson theory: exact finite-torus bounds, kill-test reduction, and the isolated uniform non-degeneracy gap

## Summary

We determine the exact finite-torus status of the averaged winding-loop E4 ratio witness for four-dimensional SU(2) lattice Wilson theory on the pinned UV-wing sequence (beta_k = k+2, L_k = 2^{3k/2}, n_k = 2^k n_0, even k, fixed n_0 >= 2). The witness statement - a uniform positive constant c(n_0) such that E'_{n_k}(bar W_{j,k}) >= c(n_0) Var(bar W_{j,k}) for both averaged winding loops and all large even k - is neither proved nor refuted for the actual Wilson measure: it remains **OPEN**. We prove sharpest certified unconditional pointwise non-uniform lower bounds, exact beta = 0 and first-order flatness benchmarks, exact torus geometry and density-ratio constants, a kill-test reduction, non-extension of Gaussian/Z2/flat-sector model-class barriers, a finite consumer bridge with no edge to Smith E, the mass gap, or Clay, and a machine-checked finite/rational core. No actual-Wilson disproof or Clay-level breakthrough is obtained.

## 1. Exact statement and quantifier locks

Let Lambda_L = (Z/L)^4, with Wilson action S(U) = sum_p (1 - (1/2) ReTr U_p) and measure mu_{L,beta}. For real f and 1 <= n <= L, set

E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c}),

where V_x = x + {0,...,n-1}^4 and F_{V_x^c} is the exterior link sigma-algebra. Let bar W_{0,k} be the temporal Polyakov average (L_k^{-3} sum over transverse sites of ReTr of the time-winding loop) and bar W_{1,k} the fixed-time spatial winding average (L_k^{-2} sum over x_2,x_3 of ReTr of the x_1-winding loop). Both are gauge invariant and bounded by 2.

**Target.** For every fixed n_0 >= 2 there exist c(n_0) > 0 and even K(n_0) such that for every even k >= K(n_0) and both j in {0,1},

E'_{n_k}(bar W_{j,k}) >= c(n_0) Var(bar W_{j,k}).   (E4-POS)

The literal negation has two strictly separated forms:
- **E4-NEG-SUB (subsequence witness):** for some fixed j and an infinite even subsequence k_m -> infinity, E'_{n_{k_m}}(bar W_{j,k_m}) / Var -> 0. This is the atom-refutation predicate.
- **E4-NEG-ALL (all-k witness):** the ratio -> 0 along all sufficiently large even k for some fixed j. This is a literal (GC*_1) test sequence; it is strictly stronger than E4-NEG-SUB.

A single finite-k dip below one proposed constant is not a witness. A fixed-torus beta -> infinity limit is not a witness against the UV-wing statement. A subsequence limit does not imply an all-k limit (witness sequence: lambda_k = 1/2 for odd k, 1/k for even k).

Conditional bridge: E4-NEG-SUB implies liminf lambda_{n_k}^{gi} = 0 and, for every fixed vartheta > 0, failure of BP(n_k, vartheta) along the subsequence. With full-range (H2)_diag, H1 and the quoted Cor.166/102 inputs this yields a contradiction with full-range (H2)_diag. E4-NEG-ALL yields the literal (GC*_1) sequence. E4-POS does not imply (CD-poly-W) or not-(GC*_1), and (CD-poly-W) is a parallel route, not equivalent to E4. E4 lies on no CLAY_SU2 path: the unique minimal CLAY_SU2 bundle has 8 leaves, all 18 GAP_TARGET cuts contain E_WILSON, and E4 appears in no bundle or cut.

## 2. Unconditional actual-Wilson finite-torus lower bounds (pointwise, non-uniform)

**Single-link bound.** For actual 4D SU(2) Wilson theory on every finite torus with L >= 2, beta > 0 and 1 <= n <= L,

E'_n(bar W_0) >= e^{-12 beta} n^{-4} L^{-2},    E'_n(bar W_1) >= e^{-12 beta} n^{-3} L^{-1}.

The proof conditions on all links except one inside the cube: each link lies in exactly 6 plaquettes and a single-link change moves the action by at most 12; the conditional density relative to Haar lies in [e^{-12 beta}, e^{12 beta}]; the SU(2) Haar variance of ReTr(A U B) equals 1; the law of total variance and averaging over the L^4 anchors finish the proof. The constants are sharp for this argument.

**von Mises-Fisher / independent-set bound.** For even L >= 4 and even n < L, the conditional law of a single link given all other links is a von Mises-Fisher law on SU(2) = S^3 with concentration |lambda| <= 6 beta. Its covariance eigenvalues satisfy min(sigma_perp^2, sigma_par^2) >= 1/(kappa+2)^2 for all kappa >= 0 (proved analytically via a Bessel-free series representation and exact nonnegative polynomials). Choosing a checkerboard independent set of n^3/2 temporal links (one time slice) or n^2/2 spatial links (time 0) - no plaquette contains two selected links, so the selected links are conditionally independent - and applying the tower property gives

E'_{n_k}(bar W_{0,k}) >= 2 / [n_k L_k^2 (6 beta_k + 2)^2],    E'_{n_k}(bar W_{1,k}) >= 2 / [n_k L_k (6 beta_k + 2)^2].

This strictly dominates the single-link bound and all bounded-density/local-cube/hidden-mode bounds at every legal row, with exact integer dominance certificates. Both bounds are positive at every finite k and yield certified lower bounds on E'/Var, but those lower bounds tend to 0 along the UV wing: for the vMF bound the lower bound is 1/[2 n_0 2^{4k}(6k+14)^2] = 1/[2 n_0 2^{4k} poly(k)^2] (temporal) unconditionally, and 1/[4 n_0^3 2^{3k}(6k+14)^2] = 1/[4 n_0^3 2^{3k} poly(k)^2] with the quoted Cor.166 variance upper bound (spatial: 1/[2 n_0 2^{5k/2} poly(k)^2] unconditional and 1/[4 n_0^2 2^{2k} poly(k)^2] conditional); the single-link bound gives e^{-12(k+2)} 2^{-7k}/(4 n_0^4) (temporal) unconditional and e^{-12(k+2)} 2^{-6k}/(8 n_0^6) conditional. They do not prove a uniform c(n_0) and are not witnesses. They reduce the absolute-bound obstruction from a super-exponential gap to a polynomial gap in L_0, showing that a genuine relative input is needed.

## 3. Exact benchmarks, geometry and upper bounds

- **beta = 0 product-Haar benchmark (exact):** Var_U(bar W_0) = L^{-3}, Var_U(bar W_1) = L^{-2}, E'_U(bar W_0) = 1/(n L^2), E'_U(bar W_1) = 1/(n L), hence E'_U / Var_U = L/n = 2^{k/2}/n_0 -> infinity for both loops (including n = L, ratio 1). Product Haar is not a witness.
- **First-order flatness at beta = 0 (exact):** d/dbeta Var_{mu_beta}(bar W_j)|_0 = d/dbeta E'_{n,mu_beta}(bar W_j)|_0 = 0, so the ratio equals L/n + O(beta^2).
- **Double-counting normalization:** with the (1/2)ReTr normalization both Var and E' are multiplied by 1/4 while the ratio is invariant; all quoted absolute constants use the ReTr convention.
- **Exact link-touching plaquette count:** P_n = 6 n^3 (n + 2) (192 at n = 2), giving the sharp local density floor Delta_n = 12 n^3 (n + 2). The printed vertex count 6 n^2 (n + 1)^2 = P_n + 6 n^2 is a valid but strictly weaker upper bound.
- **Upper bounds:** unconditionally, Popoviciu gives E'_{n_k}(bar W_{0,k}) <= 4 n_0^2 2^{-k} and E'_{n_k}(bar W_{1,k}) <= 4 n_0 2^{-k/2}. Conditional on the quoted unrefereed Cor.166 variance bounds, Var(bar W_{0,k}) <= 8 n_0^2 2^{-k} and Var(bar W_{1,k}) <= 8 n_0 2^{-k/2}. The upper/upper ratio is exactly 1/2; two upper bounds give no bound on E'/Var in either direction.
- **Exact density ratio:** on every even L (including all UV-wing L_k), the staggered Z2-centre configuration U_mu(x) = (-1)^{sum_{nu<mu} x_nu} I has every plaquette equal to -I. Hence S_max = 12 L^4 is attained (S_min = 0 on flat connections) and the Wilson density ratio relative to product Haar is exactly a/b = exp(-12 beta_W L^4). The constant-link configuration U_1 = i sigma_1, U_2 = i sigma_2, U_3 = i sigma_3, U_4 = I gives S = 6 L^4 and is valid but non-maximal. Wilson is therefore outside the uniform bounded-density class.

## 4. Kill test and alternative routes

- **Rescaled-variance kill certificate:** if limsup_{even k} 2^k Var(bar W_{0,k}) = +infinity (or limsup 2^{k/2} Var(bar W_{1,k}) = +infinity), the Popoviciu upper bound on E' makes the ratio tend to 0 along a subsequence and kills E4-POS. Contrapositively, E4-POS forces limsup 2^k Var(bar W_{0,k}) <= 4 n_0^2 / c(n_0) and limsup 2^{k/2} Var(bar W_{1,k}) <= 4 n_0 / c(n_0). Neither the unboundedness hypothesis nor a direct ratio witness is proved; the quoted Cor.166 cap and a hypothetical zero-mode/holonomy lower bound (heuristically motivated only, not proved) cannot both hold along the UV wing.
- **Kill-test verdict:** no certified actual-Wilson UV-wing witness family exists; the kill-when predicate is NOT met.
- **Fixed-torus low-temperature theorem (exact non-UV-wing scope):** for each fixed L >= 2, 1 <= n < L, as beta -> infinity the ratio E'_n(bar W_j)/Var(bar W_j) tends to 0 (flat exterior determination plus Laplace concentration). This shows no beta-uniform or torus-uniform constant exists but does NOT refute the UV-wing statement; it is not a kill. Flat-sector Laplace concentration is vacuous along the UV wing because beta_k = k+2 is far below the action scale of the flat stratum.
- **Model-class barriers only (never promoted to actual Wilson):** a finite-group 4D Z2 Wilson model on the same UV-wing scaling has a Peierls bound E'/Var <= 8 n_0^{-4} 2^{2k} eps_k -> 0 (rho_12 <= 1.911e-28); a singular gauge-invariant abstract Z2 model has E' = 0 < Var with product coarse law; a full-support finite-volume range-L full-torus mixture has E'/Var -> 0; the uniform-local finite-range Gibbs kill test remains open (local-code hypotheses LCS1-LCS2). Gaussian gauge-invariant bounds and flat-sector hidden modes do not extend to actual 4D SU(2) Wilson along the UV wing.

## 5. Exact minimal missing lemma

The exact uniform fine-scale conditional-variance lower bound:

FLE(n_0): there exist c > 0 and even K such that for all even k >= K and both j in {0,1},
n_k^{-4} sum_x E_{mu_k} Var_{mu_k}(bar W_{j,k} | F_{V_x^c}) >= c Var_{mu_k}(bar W_{j,k}).

FLE(n_0) is logically equivalent to the uniform positive lower bound E4-POS. Sufficient relative forms (each stronger than E4-POS) isolate the missing Wilson-specific non-degeneracy: a variance upper bound Var(bar W_j) <= C e^{-12 beta} n^{-4}L^{-2} (resp. n^{-3}L^{-1}) matching the single-link scale, or a uniform relative Poincare/conditional-variance inequality; on the negative side, a UV-wing witness with ratio -> 0 along a subsequence (equivalently 1 - R_k = o(2^{-2k}) in the operator form E'_n/Var = (L/n)^4 (1 - R)) would settle the atom negatively. Neither direction is proved.

## 6. Reproducibility and formal core

All computational claims are certified by deterministic pure-standard-library exact integer, Fraction and rational-interval checks with corruption controls: single-link and vMF proofs, finite torus incidence enumerations, beta = 0 and first-order tables, bound-dominance certificates, staggered all-minus plaquette enumerations, and bridge DAG checks. A machine-checked Init-only Lean 4 core (no Mathlib) contains 88 declarations (64 theorems and 24 definitions): abstract ratio/BP/witness algebra, quantifier test sequences, a finite weighted-measure E4 functional with kernel-checked hidden-loop, Hilbert and plaquette finite models, SU(2) Haar moments, and the exact beta = 0 torus ratio L/n. Its axiom audit over 85 declarations reports 79 using only {propext, Classical.choice, Quot.sound}, 6 axiom-free, 0 bad; there are no sorry, native_decide, axiom or unsafe declarations; a deliberately false corruption probe is rejected. Clean-room reruns of the principal finite certificates are byte-identical in isolated environments.

## 7. What remains open

- Actual 4D SU(2) Wilson uniform E4-POS (equivalently FLE(n_0)) or an actual-Wilson UV-wing witness E4-NEG-SUB; both remain OPEN.
- Uniform-local full-support finite-range Gibbs kill test (NLG / LCS1-LCS2) remains OPEN.
- All actual four-dimensional SU(2) Wilson targets - existence/UV-OS, uniqueness, mass gap, full-range (H2)_diag, all-tori (H1), BP_loc, Smith E, and Clay - remain OPEN. No synthesis, finite-model, model-class or conditional result promotes them.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
