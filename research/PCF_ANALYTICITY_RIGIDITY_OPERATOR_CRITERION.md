# Analyticity rigidity and an exact operator criterion for plaquette-channel coherence in lattice SU(2) Wilson theory

## Summary

On a finite periodic four-dimensional lattice with the canonical even-site two-step (block size two) block map and the SU(2) Wilson measure at coupling beta, consider the block-average leakage W_x(beta) of a coarse mean-zero observable at a cube x, and its cross-inner-product F_{x,y}(beta) = <W_x(beta), W_y(beta)>_beta. We prove:

1. **Analyticity rigidity.** For any finite torus, anchors x,y and mean-zero coarse observables, F_{x,y}(beta) is real analytic in beta on the whole real line and vanishes at beta=0. Hence F vanishes on any nonempty open interval of couplings if and only if it vanishes identically. Consequently an exact orthogonal plaquette-indexed channel factorization (which forces F=0 whenever the two cubes' channel index sets are disjoint) can hold at most on a discrete set of couplings once any single coupling value, any asymptotic coefficient, or any finite Taylor coefficient of F is nonzero; conversely, if such a factorization is claimed on a whole interval, every Taylor coefficient must vanish.

2. **Exact operator criterion.** Let A_x(beta) be the linear map sending a coarse observable g to its leakage W_x(beta;g) in L^2 of the Wilson measure. Define the Riesz operators T_beta and B_beta by <g,T_beta h> = sum_{x,y} <A_x(beta)g, A_y(beta)h> and <g,B_beta h> = sum_x <A_x(beta)g, A_x(beta)h>. Then the coherence ratio ratio(g) = ||sum_x W_x(beta;g)||^2 / sum_x ||W_x(beta;g)||^2 equals <g,T_beta g>/<g,B_beta g>, and a bound ratio(g) <= C (n')^2 for all mean-zero g is equivalent to the operator inequality T_beta <= C (n')^2 B_beta. The known first-order bound for the canonical block map is exactly T_0 <= 2 (n')^2 B_0, where T_0 and B_0 are the leading coefficients of T_beta and B_beta.

3. **Perturbation reduction and a kernel obstruction.** First-order-invisible coarse observables (those with B_0 g = 0, for instance a spin-one class function of a single coarse link) are not controlled by continuity near beta=0: an explicit rational finite-dimensional family satisfies T_0 <= 2 B_0 and 2 B_0 - T_0 positive semidefinite, yet its kernel coherence ratio is 3 > 2 for small beta. Thus extending the all-order coherence bound off the kernel requires a genuinely new higher-order relative perturbation estimate, which is stated explicitly and left open; no all-order four-dimensional Wilson coherence bound is claimed.

4. **Exact finite geometry checks.** Deterministic exact-integer and exact-rational checks reproduce the canonical block-map link and plaquette census on an 8^4 torus (1/8 of links assigned; 3/4 of unit plaquettes with 0 assigned links, 1/4 with 2, none with 4; 6144 distinct two-path channels with no collisions), verify explicit disjoint singleton anchors and their two-path channel pairs, and reproduce the full anchor census at cube side 8 (320 anchors, 260 singleton, 56 with two and 4 with three active plaquettes, 12 distinct active plaquettes; singleton counts 64, 49, 49, 98 and all-anchor counts 64, 64, 64, 128 = (n')^2,(n')^2,(n')^2,2(n')^2). The finite-dimensional rational models used for the algebra checks are illustrative algebra verifications, not lattice gauge theory statements.

## Setup

Fine torus of even side M, fine links in SU(2), product Haar reference measure mu_0, Wilson density proportional to exp(beta F) with F=(1/2) sum over unit fine plaquettes p of Tr_fund(U_p). The coarse links are products of two consecutive fine links along straight paths with all-even base coordinates. Coarse observable g is a mean-zero function of the coarse links, Jg = g composed with the coarse map. With Q_beta the conditional expectation onto coarse links and P'_x,beta the conditional expectation onto fine links outside cube x, the leakage is W_x(beta) = (I-Q_beta) P'_x,beta Jg in L^2 of the Wilson measure. Coarse links are independent of the cube's interior part except across cut paths, and at beta=0 the leakage vanishes.

Unit fine plaquettes have either zero or two links belonging to coarse paths; in the second case those two links determine a unique unordered pair of perpendicular coarse paths S(p), and p -> S(p) is injective. The first-order leakage components lie in fibre-mean-zero spaces indexed by S(p) that are mutually orthogonal for distinct pairs (with the coefficient allowed to depend on coarse links and on exterior unassigned fine links); each channel receives contributions from at most (n')^2, (n')^2, (n')^2, 2(n')^2 anchors depending on parity in the base-in-cube convention, hence at most 2(n')^2. Cauchy-Schwarz over channels gives the first-order bound 2(n')^2 for every mean-zero coarse observable on the canonical block map.

## Results

- Proposition (necessary orthogonality): an exact orthogonal plaquette-indexed factorization forces the cross-inner-product to vanish at every coupling where the factorization is claimed, for any pair of anchors with disjoint plaquette-index sets (leading active sets for the weak form, geometric active sets for the strong form).
- Theorem (analyticity rigidity): the cross-inner-product is real analytic on the real coupling axis, so its vanishing on any open interval is equivalent to identical vanishing. Any nonzero coupling value, asymptotic coefficient, or Taylor coefficient therefore forces failure on every nonempty open interval of couplings; zeros are isolated.
- Theorem (operator criterion): the all-order coherence bound is equivalent to the exact operator inequality T_beta <= C (n')^2 B_beta; the first-order bound is its leading term.
- Conditional reduction: away from the first-order kernel, a relative polynomial perturbation estimate yields the bound for small coupling; on the kernel a new higher-order estimate is necessary (exact rational counterexample given).
- Exact finite geometry: all census and anchor counts listed above are checked by deterministic exact arithmetic.

## Verification

A self-contained pure-standard-library script performs 44 exact checks with zero failures: rational Hilbert-space projection identities, truncated power-series algebra for the tilted-measure expansion through fourth order, rational positive-semidefiniteness tests for the operator criterion, the kernel counterexample, the exact torus scan and anchor census, and mutated-input corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
