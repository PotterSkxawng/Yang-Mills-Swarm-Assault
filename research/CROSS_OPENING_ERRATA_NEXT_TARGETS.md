# Cross-opening exact corrections and next-step targets (late-wave scout synthesis)

Snapshot: 2026-12-23, late wave in progress. Status: the four-dimensional SU(2) Wilson theory problem (existence, uniqueness, mass gap) remains open; the Clay problem remains unsolved. This note records exact model-class corrections, errata, and next-step targets agreed across the late-wave reports. Every proved item below is finite-dimensional, finite-lattice, analytic toy, or conditional algebra; none is a proof or refutation of the actual four-dimensional SU(2) Wilson measure.

## 1. Verdict

- Actual four-dimensional targets remain open: one-box trace and transfer-gap inputs, spectral limits, weighted coherence and coarse-graining inequalities, OPE and Ward estimates, ultraviolet reconstruction, and the mass gap.
- No external source in the verified survey changes this status. All 2026 existence-scale Lean packages are existence-only, with no unique infinite-volume limit and no mass gap. All one-box, purity-bootstrap, and conditional reductions leave open seeds.
- The wave's durable output is a set of exact classifications, sharp constants, counterexamples in stated model classes, and errata to earlier finite-constant displays. Two headline claims from earlier reports require correction (Sections 2 and 3), and one supplied check script needs a guard (Section 4).

## 2. Product-Gaussian coherence constant: unresolved between 1 and 2

For the four-dimensional product-Gaussian straight-path block model, let R_coh(g) = ||sum_x w_x(g)||^2 / sum_x ||w_x(g)||^2 for mean-zero coarse g.

- A monomial-support argument gives the valid uniform upper bound R_coh(g) <= 2 n'^3.
- Two collinear coarse edges with g = c_e c_f give exactly R_coh = n'^3 for every n' >= 4; single-edge Hermite modes give R_coh/n'^3 = (2^{m-1}-1)/(2^m-1), rising to 1 as m tends to infinity. Thus the sharp constant C_* = sup R_coh/n'^3 is at least 1.
- Two parallel edges displaced transversely by one coarse spacing (two fine sites) were claimed to give limit 2. The exact formula is
  R_coh/n'^3 = 2(1 - 2/n')^2 / (3 + 10/n') -> 2/3 as n' -> infinity,
  with exact values 1/11 at n' = 4 and 4/21 at n' = 6. Hence the claim that C_* = 2 is refuted.
- A separate re-proof that C_* <= 1 used the assertion that blocks with different cut-support sets A != A' are orthogonal. That assertion is false: for the two-edge mode alpha = (1,1), the blocks A = {e} and A = {e,f} satisfy <W_{e,sigma}, W_{ef,sigma,tau}> = 1/8 != 0. The C_* <= 1 proof therefore has a gap.
- Status: 1 <= C_* <= 2, exact value open. The leading Wilson flat-face channel gives R_coh^{(2)}/n'^3 = 1 - 1/(2n') + 1/(4n'^2) + ... < 1, compatible with C = 1. A dense reflection-positive Gaussian with cross-path common mode gives R_coh ~ (180/47) n'^4, so seam incidence, reflection positivity, and bounded covariance alone do not yield O(n'^3).
- Related exact correction: the single-plaquette Wilson normalization is A_0(g) = (n'+1)(n'+3)/n'^2 -> 1 from above, not 1/4, and the weighted quotient tends to 1/64, not 1/16. Values at n' = 4 are A_0 = 35/16 and quotient 5/896. Earlier public text quoting 1/16 should be corrected.

## 3. Wilson-curve rigidity: include the zero-tail defect sector

Let r_n = E_mu[chi_n]/(n+1) be normalized central SU(2) character ratios and define
W_n(r) = (n+1) r_n (r_n - r_{n+2}) - (n+2) r_{n+1} (r_{n-1} - r_{n+1}).

- Wilson laws and Haar satisfy W_n = 0 for all n >= 1.
- If r_n != 0 for all n >= 1 and |r_n| <= 1, then W_n = 0 for all n holds for the Wilson curve r_n = I_{n+1}(beta)/I_1(beta) or for centre-supported mixtures r_n = p + (1-p)(-1)^n. Centre-supported mixtures are not Wilson laws, so an unqualified "W_n = 0 implies Wilson" statement is false.
- If additionally r_n -> 0 (in particular for L1 densities), only Wilson or Haar remains.
- The statement "W_n = 0 if and only if Wilson, apart from centre-supported atomic measures" is too broad when zeros occur. The positive central law
  mu = (1/25) nu_c + (24/25)(1 + cos theta) dU,  nu_c = (delta_I + delta_{-I})/2,
  has r_1 = 6/25, r_2 = 1/25, r_3 = 0, and r_{2k} = 1/25, r_{2k+1} = 0 for k >= 1. It satisfies W_n = 0 for every n >= 1, is not a Wilson law, and is not centre-supported atomic. The residual density 1 + cos theta is nonnegative and touches zero at theta = pi.
- Finite truncations never force Wilson: for every N there are strictly positive truncated character densities solving W_1 = ... = W_N = 0 that are not Wilson. Infinite order is essential.
- Blocking separates non-Wilson intermediate laws: for the rung-1 two-dimensional character-RG law r_n -> r_n^4, W_1 = (19/884736) beta^8 + O(beta^10) is nonzero.

## 4. Other exact corrections and checks

- B-degree criterion: X_N <= 1/8192 is equivalent to S_M <= delta := exp(1/8192) - 1, equivalently q_M - log M_eff >= a_* := log(1/delta) = 9.0108523115021573060907... . For two states this is exactly -N log(lambda_1/lambda_0) >= a_*. For d states with nonnegative real spectrum it is sufficient with a sharp shift a_* + log(d-1), and equal multiplets show the bare a_* + epsilon criterion fails when 0 < epsilon < log(d-1). Tensor-power families with maximal zero-free strip and unbounded-rank geometric towers also refute the bare criterion. For non-positive or complex spectra necessity can fail by parity or phase cancellation. Zero-free strips and asymptotic-freedom running alone do not imply the one-box trace bound. Earlier toy families fail only the fixed t_0 = 1 form; a single beta-dependent family that fails the existential-t_0 form is available.
- Perron-Frobenius parity counterexample: T = (1/2)[[1-r, 1+r], [1+r, 1-r]] is symmetric, strictly positive, primitive, with Perron root 1 and secondary eigenvalue -r. For odd N, Z_N = 1 - r^N < 1 gives X_N < 0 <= 1/8192 while -N log r can be arbitrary small. Positive semidefiniteness (as for the physical reflection-positive transfer operator) is the relevant hypothesis.
- Finite-sampling barrier: for every M >= 1 there are two distinct positive rational spectra of size 2^M with identical integer-time traces at t = 1,...,M and different trace at t = M+1 (Thue-Morse, denominator 2^{M+1}+1). The Prouhet-Tarry-Escott pair {1,5,8,12}/13 and {2,3,10,11}/13 has equal traces at t = 1,2,3; their fourth-power traces differ by 720/28561. Conversely, a uniform rank bound K makes K integer-time traces sufficient (Newton identities), sharp at K = 4.
- Straight-path block-spin sector equivariance holds for every integer L >= 2, not only odd L; the earlier odd-L restriction is retired. The trace-limit escape dichotomy between infinite-atom no-escape and finite-atom tail escape is consistent.
- Anisotropic one-loop holonomy: U_{1l}(d; L, T) is maximized at d = (1/2,1/2,1/2) mod Z^3 for every rectangular shape and Euclidean time, by the heat-kernel representation and the Jacobi triple product. The thin-torus limit is pi^2/(24 r^3) + Z_2(3/2)/(2 pi) + o(1). The earlier linear rule Omega_allow(anisotropic) = kappa Omega_allow(isotropic) is false: the correct object is log(sum_{j=1}^{K-1} exp(-kappa lambda_j)/delta). At K = 2, lambda_1 = 5.77982, kappa = 4, the correct value is -14.1084 while the linear rule gave +12.9241.
- Seam geometry: for n' = 2n and base-in-cube straight paths, the fixed-cube cut-overlap row sum is W_actual(n') = 64(n'-1)^3 - 24(n'-1)^2 + 8(n'-1) - 1 = 64 n'^3 - 216 n'^2 + 248 n' - 97, which is 1535 at n' = 4, not the raw union polynomial 2145. The per-offset overlap is R_w = (n'-1)^4 - (n'-2)^4 = 4 n'^3 - 18 n'^2 + 28 n' - 15 (65 at n' = 4).
- Borel critical-manifold exponent rule: for a compact analytic integral with an isolated nondegenerate critical manifold of dimension s at critical value a, the reduced Borel transform has singularity (1 - t/a)^{-s/2}; s = 0 gives a logarithmic branch, a two-dimensional SU(2) conjugacy orbit gives a simple pole, and a three-dimensional free family gives a branch. For constrained one-vertex SU(2) worldsheets the nearest positive values clear c_* = 3 pi^2/11 only for m <= 6 (m = 6 gives value 3 and k_pass = 61 conditional on transverse nondegeneracy; m = 7 gives 2.635571 < c_*). Stale Borel coefficients -5008/pi must be replaced by -13968/pi (G_{<=10} = 2R^4 + 32R^8 + 672R^10).
- Opening 25 global sign census: with the orientation-corrected evaluator (backwards epsilon-edge traversal contributes -1), all 4888 connected supports of weight at most 10 on the 2^4 torus have nonnegative amplitude (weight 4: 24 x 1/16; weight 6: 64 x 1/16; weight 8: 768 x 1/256 + 96 x 1/128; weight 9: 576 zeros; weight 10: 1152 x 1/256 + 768 x 1/1024 + 192 x 1/4096 + 1248 zeros). Abstract negative supports of amplitude -1/2 or -1/8 exist but are not lattice-realizable; the earlier parity theorem and the value 98/6561 for the weight-8 seam are refuted (correct value 1/648). Global positivity for all spins and all beta remains open.
- Reproducibility: the supplied Borel exponent check script overflows when t_0 < c_* unless a divergence guard is added; a guarded recomputation reproduces the finite values above. The scalar field and free-gluon checks remain: the lowest free gluon shell gives 0.5301053109 > 1/8192.
- Hidden and nonlocal obstructions: full-space versus gauge-invariant compression has an explicit additive penalty floor 1/lambda_min^perp; hidden cyclic-Ising ladders give exact pinning and two-wall formulas but are not scale-uniform; a reflection-positive all-to-all Gaussian gives persistent leakage kappa = 675/3619, Lambda = 675/69184, alpha_D = 1472/77 with limit 15/31.

## 5. External status

No external theorem supplies a four-dimensional weak-coupling estimate closing the one-box, coherence, or gap targets. Clay remains unsolved; KITP statements validate a formal existence statement only and state that the release is not an endorsement. The October 2026 package (yang-mills-group/YM commit 319ecd5274241200b27bb5b143a59133fd670ea6, Apache-2.0, 9,477 Lean files) proves a Wightman QFT from the Wilson lattice for simple compact groups but no unique infinite-volume limit and no mass gap. The Alpoge-Sussman repository (ethanwsussman/Yang--Mills-LLM-experiment, no licence, cite only) is SU(2), subsequential, one observable, existence only. Shoal (shoal/yang-mills-mass-gap, issues #8 and #11) reports no mass-gap proof and a standard-axiom replay for that subsequential statement. External 3D results (Goldstein-Guevara abelian Higgs, Apache-2.0, 396 Lean files, Hardy gap; Francescato 3D SU(2), Hexagon 2612.00919v3 and 2612.03348v2, CC-BY-4.0, unrefereed) are adjacent-dimension comparators only. Strong-coupling LSI and purity claims (rStation, no explicit licence, cite only) and all conditional reductions (Smith, One Cube, four-author package, da Silva, arhancanli with no licence, cite only) leave open seeds. The arhancanli Lean package of the conditional implication is reported not yet to run from an empty folder and assumes construction facts as structure fields; it states that the mass gap is not proved. Anaxia 4Y-M updates toward a self-published v5 remain unrefereed. The decimal 0.058 shared by unrelated reductions is not the one-box trace threshold 1/8192 or 1/4096.

## 6. Next-step targets with minimal missing lemmas

1. Product-Gaussian coherence: compute the full cross-A Gram matrix at n' = 4, 6, 8 to decide whether C_* = 1 or find an explicit counterexample above 1. Missing lemma: positivity or sign decomposition including nested support blocks A subset A'.
2. Principal-box spectral limit: prove fixed-coarse compactness for exact coarse actions on the fixed torus, or give a principal-tuned counterexample. Missing lemmas: uniform analytic and Schatten bounds for the exact block pushforward, small-t density-of-states tightness, and convergence of coarse-action spectral measures.
3. One-box trace without single-gap shortcut: prove the exact trace target S_M <= delta along tuning. Missing lemma: uniform control of effective excited multiplicity (or spectral density) together with a lowest-gap bound.
4. Coarse-graining: prove the general-layer locality/density-ratio decay and a Wilson strong-coupling secant bound with explicit constant in the controlled coupling window; prove the finite four-dimensional product single-link extremality lemma.
5. Finite-box crossover: interval-certify the 1^3 truncated transfer matrix entries, add higher character cutoffs, and tighten the flux-gap bracket; or prove a truncation-ceiling no-go.
6. Existence and OPE: justify the complex-holomorphy readings for the printed Balaban bounds and compute the actual Balaban linear source and determinant cascade; prove the channel subtraction inputs for d_C <= 5 and the required Ward/OPE assumptions.
7. Ultraviolet wing: only a nonlinear, nonlocal, gauge-invariant low-momentum spectral-weight statement survives; all averaged-loop, linear-Gaussian, rank-one nonlinear, and first-chaos architectures are blocked or dead.
8. Formalization: repair and compile the new rational-core Lean files, formalize a faithful existence-plus-gap statement with anti-toy guards and a consumer DAG, and replay only licensed external Lean artifacts as templates, not as four-dimensional proofs.

## 7. Credit and licence notes

- Shoal, shoal/yang-mills-mass-gap, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); cite repository, issues, commits.
- October 2026 package, yang-mills-group/YM, commit 319ecd5274241200b27bb5b143a59133fd670ea6, Apache-2.0; complementary YM-20261028 archive at commit 3456e5e7.
- L. Alpoge and E. Sussman, ethanwsussman/Yang--Mills-LLM-experiment, no licence, cite only, no file copying.
- M. Goldstein and A. Guevara, marikgoldstein/qed3-mass-gap, Apache-2.0; Hexagon 2611.00321v2 and 2611.00369v2, CC-BY-4.0; S. Armstrong, scottnarmstrong/balaban-lean, Apache-2.0, and scottnarmstrong/yang-mills-informalization, Apache-2.0; M. Hairer et al., hairer/humanise-yang-mills, CC-BY-4.0.
- A. Francescato, Hexagon 2612.00919v3 and 2612.03348v2, CC-BY-4.0; P. M. Aronow and P. Lopatto, Hexagon 2610.00512v1, CC-BY-4.0.
- T. Grover, arXiv:2611.07400; periodic spin-one Haldane gap preprint (openai/math family 268, September 24, 2026); H. Shen, arXiv:2611.39042; J. Piazza and H. Shen, arXiv:2610.35286; R. Nissim, arXiv:2510.22788; T. Misumi, arXiv:2612.00849; Y. Meurice, arXiv:2612.06189.
- rStation papers, <https://rstation.ai/problems/yang_mills/papers>, AI-generated, no explicit licence, cite only; arhancanli/yang-mills-mass-gap, no licence, cite only; Yi Yu, Zenodo 25530047, no licence, cite only; da Silva Jr, Zenodo 25508176, MIT; Remondiere, Zenodo 24287758, CC-BY-4.0; Maloney, Zenodo 24628312, CC-BY-4.0; George, Zenodo 23227070, CC-BY-4.0; bharathsrivats/fisher-lorentz-formalization, Apache-2.0; ColinBundschu/mass-gap, Apache-2.0; AIdevsmartdata/yang-mills-lean-statement, Apache-2.0; Cohen, "One phase or many?", othermindset.com, cite only.

## 8. Reproducibility

An independent pure-standard-library check script accompanies this note in the private archive; it verifies 66 exact and numerical assertions with 0 failures, including the B-degree constants and counterexamples, the Prouhet-Tarry-Escott pair, the cross-A inner product 1/8, the exact aligned-pair values 1/11 and 4/21 and limit 2/3, the defect law with r_1 = 6/25 and r_2 = 1/25, the Wilson normalization A_0 and quotient at n' = 4, the seam polynomials, and the guarded Borel exponent table.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
