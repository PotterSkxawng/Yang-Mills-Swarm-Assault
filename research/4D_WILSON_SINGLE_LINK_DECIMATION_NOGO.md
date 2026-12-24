# 4D SU(2) Wilson Single-Link Decimation Does Not Close on Wilson Form: Exact No-Go and Certified Six-Link Loop Obstruction

## Integrator card

- **Claims and labels:** `PROVED` (no-go theorem on the actual 4D SU(2) Wilson finite-torus weight) and `COUNTEREXAMPLE` (to the 4D single-link Wilson-closure bridge lemma). The actual 4D SU(2) Wilson continuum theory, mass gap, and Clay problem remain `OPEN`.
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on a finite four-dimensional torus of side L >= 4, at strong coupling 0 < |beta| < epsilon, after integrating out one link. This is a local finite-torus theorem about the exact single-link marginal. It is not a continuum, thermodynamic-limit, mass-gap, or Clay result, and it does not refute constructive RG routes that allow general non-Wilson interactions.
- **Exact constants:** six incident plaquettes per link, n = 2(d-1) = 6; fifteen unordered pairs C(6,2) = 15; each pair generates a six-link loop gamma_pq = B_p B_q^{-1}; coefficient of each chi_{1/2}(U_gamma) in log W_beta is x^2/2 + O(x^4) = beta^2/8 + O(beta^4) with x = beta/2; next coefficient checked in the single-pair series is -x^4/6.
- **Files:** REPORT.md (this report); checks.py (pure-stdlib deterministic certificate script, attached publicly); checks.log (local console log, 54 PASS / 0 FAIL).
- **One-line public summary:** Exact single-link decimation of the actual 4D SU(2) Wilson weight generates fifteen six-link loop interactions with leading coefficient beta^2/8, so the marginal is not a single-plaquette Wilson weight for any sufficiently small nonzero coupling.
- **Opening exploited:** the 2D SU(2) two-plaquette decimation non-closure theorem and its explicitly open 4D link-in-six-plaquettes bridge (prior wave moonshot report), together with the final synthesis listing exact-RG Wilson closure as an open bridge and all actual 4D Wilson roots as open.
- **Ledger item moved:** C20-L2 (independent refutation lane: actual-Wilson-compatible counterexample or no-go to a load-bearing bridge lemma) moves from `OPEN` to `PROVED` local no-go / `COUNTEREXAMPLE` to the 4D single-link Wilson-closure lemma; the global RG tail and actual Wilson continuum remain `OPEN`.

## 1. Target bridge lemma and verdict

**Bridge lemma (4D Wilson single-link closure).** Let Lambda_L = (Z/LZ)^4, L >= 4, with SU(2) link variables U_l and Wilson weight

    w_beta({U}) = exp( (beta/2) * sum_P chi_{1/2}(U_P) ),

where chi_{1/2}(U) = tr_fund(U) = 2 cos(theta) for eigenvalues e^{+-i theta}, and the sum is over all elementary plaquettes P. Integrate out one link g. The closure lemma asserts that the marginal weight W_beta on the remaining links is again of single-plaquette Wilson form:

    log W_beta({U}_{E\{g}}) = C(beta) + sum_{P not containing g} b_P(beta) * chi_{1/2}(U_P)

for some constant C(beta) and arbitrary real per-plaquette couplings b_P(beta). This is the exact-RG closure step behind any single-coupling or Wilson-only real-space RG flow in four dimensions; the 2D analog was proved false only for two plaquettes, and its 4D six-plaquette lift was explicitly open.

**Verdict.** The closure lemma is false. For every sufficiently small real nonzero beta the exact single-link marginal of the actual 4D SU(2) Wilson weight on any torus of side L >= 4 is not of single-plaquette Wilson form, even allowing arbitrary per-plaquette couplings. The obstruction is explicit: the link lies in 2(4-1) = 6 plaquettes, and every one of the 15 unordered pairs of incident plaquettes produces a distinct six-link loop around the decimated link with exact coefficient beta^2/8 + O(beta^4) in log W_beta. No linear combination of remaining plaquette characters contains any of these six-link Fourier modes.

This settles the "4D analog OPEN" side condition of the 2D decimation theorem in the negative local sense, without claiming anything about the nonperturbative continuum theory.

## 2. Exact geometry: one link, six plaquettes, fifteen six-link loops

Let the decimated link be g = U_mu(x0). A plaquette in the mu-nu plane at site x has holonomy

    U_P = U_mu(x) U_nu(x+mu) U_mu(x+nu)^{-1} U_nu(x)^{-1}.

The link g (as an undirected edge) belongs to exactly 2(d-1) = 6 plaquettes: two for each of the three directions nu != mu (one at basepoint x0 and one at x0 - nu). For each incident plaquette p, remove the occurrence of g from its boundary word. If g appears with sign +1, cyclically rotate the boundary word to start with g; if g appears with sign -1, use chi(V) = chi(V^{-1}) and cyclically rotate the inverse word to start with g. In both cases there is a unique word B_p in the remaining links such that

    chi_{1/2}(U_p) = chi_{1/2}(g B_p({U}_{E\{g}})),

and B_p is a path from the head of g to the tail of g using three remaining links. The three-link path length is independent of the lattice size L >= 2. For an unordered pair p < q of incident plaquettes, define the word

    gamma_pq = B_p B_q^{-1}.

It is a closed loop based at the head of g, uses 3 + 3 = 6 remaining links, and none of its links is g. On the 4D torus of side L = 4 (certified in checks.py section A), there are 15 unordered pairs and all 15 loops have six distinct links and pairwise distinct six-link edge sets; all avoid g. No plaquette not containing g shares more than two links with any such loop, so every remaining plaquette misses at least four of the six loop links.

## 3. Exact character expansion and the beta^2/8 coefficient

Let G = SU(2), chi_j the character of spin j in (1/2)Z_{>=0}, d_j = 2j+1, and x = beta/2. For real x the single-plaquette Boltzmann factor has the absolutely convergent character expansion

    exp(x chi_{1/2}(V)) = sum_j c_j(x) chi_j(V),
    c_j(x) = d_j I_{d_j}(2x) / x = sum_{k>=0} d_j x^{d_j - 1 + 2k} / (k! (d_j + k)!),

with c_0(0) = 1 and c_j(0) = 0 for j > 0. In particular

    c_0 = 1 + x^2/2 + x^4/12 + ...,
    c_{1/2} = x + x^3/3 + x^5/24 + ...,
    c_1 = x^2/2 + x^4/8 + ...,
    c_{3/2} = x^3/6 + ... .

For the six incident plaquettes, write A_p = B_p and use Schur orthogonality. For spin j = 1/2 and any SU(2) matrices A, C,

    integral_G dg chi_{1/2}(g A) chi_{1/2}(g C) = chi_{1/2}(A C^{-1}) / d_{1/2} = (1/2) chi_{1/2}(A C^{-1}).

This identity was independently re-derived by exact index contraction in checks.py section B and verified for eight exact rational determinant-one matrix pairs. Expanding the local integral

    Z_g({B}) = integral_G dg prod_{p=1}^6 exp(x chi_{1/2}(g B_p))

gives, using integral chi_j(gB) = 0 for j > 0 and the absence of any term linear in one half-integer character,

    Z_g = c_0^6 + c_0^4 c_{1/2}^2 * (1/2) sum_{p<q} chi_{1/2}(B_p B_q^{-1}) + O(x^4).

All x^3 terms vanish: a single factor has odd half-integer or wrong spin, and the product of three fundamental characters has no invariant. Dividing by c_0^6 and taking the logarithm,

    log Z_g = 6 log c_0(x) + (c_{1/2}/c_0)^2 * (1/2) sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4).

Now (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + O(x^6), so

    log Z_g = 6 log c_0(x) + (x^2/2) sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4)
            = 6 log c_0(beta/2) + (beta^2/8) sum_{p<q} chi_{1/2}(gamma_pq) + O(beta^4).

The exact marginal weight on the remaining links is

    W_beta({U}_{E\{g}}) = exp( (beta/2) sum_{P not containing g} chi_{1/2}(U_P) ) * Z_g,

hence

    log W_beta = 6 log c_0(beta/2) + (beta/2) sum_{P not containing g} chi_{1/2}(U_P)
                 + (beta^2/8) sum_{p<q} chi_{1/2}(gamma_pq) + O(beta^4).

The three displayed terms have distinct structures: a constant, single-plaquette characters, and fifteen six-link loop characters. The first two are in the span of the Wilson-form functions; the third is not.

## 4. Fourier-support obstruction: no Wilson form for small nonzero beta

Consider the compact group G^{E\{g}} of remaining link configurations with normalized product Haar measure. By Peter-Weyl, functions on G^{E'} decompose into Fourier modes indexed by assigning a spin to each link. The character chi_{1/2}(U_P) of a remaining plaquette P depends on exactly four link variables and is linear in each; its Fourier support is contained in modes with spin 1/2 on the four links of P and spin 0 on every link outside P.

Fix any one of the fifteen pair loops gamma = gamma_pq, with six distinct remaining links. Let Phi_gamma be the Fourier projector onto one chosen matrix-coefficient mode that assigns spin 1/2 to every one of the six links of gamma and spin 0 to every other remaining link. Orthogonality of SU(2) matrix coefficients gives:

1. Phi_gamma(1) = 0.
2. Phi_gamma(chi_{1/2}(U_P)) = 0 for every remaining plaquette P, because P contains only four links and therefore omits at least two links of gamma; at an omitted link the target mode is nontrivial spin 1/2 while chi_P is trivial, so the inner product vanishes.
3. Phi_gamma(chi_{1/2}(U_gamma)) != 0. Indeed, writing the six links of gamma as l_1,...,l_6,

       chi_{1/2}(U_gamma) = tr(U_{l_1} ... U_{l_6})
                          = sum_{a_0,...,a_6} (U_{l_1})_{a_0 a_1} ... (U_{l_6})_{a_5 a_6} 1[a_6 = a_0],

   every monomial in the trace expansion has coefficient 1 in a distinct product of six fundamental matrix coefficients, so its projection onto that Fourier mode is nonzero.

Because log Z_g and log W_beta are real-analytic in x (equivalently beta) in a neighborhood of 0 (the character series converges absolutely and the local partition function is strictly positive), Phi_gamma(log W_beta) is analytic in beta. Its Taylor expansion begins at order beta^2 with

    Phi_gamma(log W_beta) = (beta^2/8) * Phi_gamma(chi_{1/2}(U_gamma)) + O(beta^4).

The leading coefficient is nonzero. Therefore there exists epsilon > 0 such that for every real beta with 0 < |beta| < epsilon,

    Phi_gamma(log W_beta) != 0.

If log W_beta were of single-plaquette Wilson form C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P), then Phi_gamma(log W_beta) would vanish identically for every beta by properties 1 and 2. This is a contradiction. Hence the 4D Wilson single-link closure lemma is false for all sufficiently small nonzero beta.

**Quantifier audit.** The theorem is: for every lattice side L >= 4 (certified explicitly on L = 4; the local geometry around one link is identical for larger L), there exists epsilon > 0 such that for every real beta with 0 < |beta| < epsilon, for every choice of constant C(beta) and real functions b_P(beta) on the finitely many remaining plaquettes, the displayed Wilson-form identity fails. The epsilon is not claimed explicit; the nonvanishing is a consequence of the exact nonzero order-beta^2 Fourier coefficient. No uniformity in the volume L is claimed (the local marginal formula is independent of L, but the global free energy is not addressed).

## 5. Relation to the 2D seed and inherited constants

The 2D seed theorem considered two plaquettes sharing one link (n = 2 plaquettes, one pair loop). Its coefficient (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + ... is exactly the single-pair series checked here: checks.py section B verifies coefficients x^2 = 1/2 and x^4 = -1/6 and the fusion identity sum_j c_j(x)^2 = c_0(2x) through degree 12. Thus the present result does not contradict any inherited constant; it supplies the missing 4D six-plaquette fusion count: 6 incident plaquettes, 15 pair loops, and coefficient beta^2/8 per loop.

For d = 2, 3, 4 on L = 4 the certificate checks the general incidence formula: total plaquettes C(d,2)L^d, incident plaquettes 2(d-1), pair loops C(2(d-1),2), and six distinct links for every pair loop. For d = 4 this gives 1,536 plaquettes, 6 incident plaquettes, 15 pair loops, and 1,530 remaining plaquettes.

## 6. Certified computation

`checks.py` is deterministic pure Python 3 standard library, reads no files, and uses no network. Running `python3 checks.py` produces **SUMMARY PASS=54 FAIL=0** (stored in `checks.log`). Sections:

- **A (torus incidence and loops):** d = 2, 3, 4 at L = 4; plaquette counts, incident counts 2(d-1), pair-loop counts, four-distinct-link plaquettes, six-distinct-link pair loops, pairwise distinct loop edge sets, loop avoidance of g, and intersection bound; for d = 4 confirms 6 incident plaquettes, 15 pair loops, 1,530 remaining plaquettes, and that every remaining plaquette misses at least four links of every loop. It also checks at word level that chi_{1/2}(g B_p) equals chi_{1/2}(U_p) for each incident plaquette.
- **B (character series and fusion):** exact rational power series c_0, c_{1/2}, c_1, c_{3/2} through degree 12; fusion identity sum_j c_j^2 = c_0(2x) through degree 12; pair-fusion coefficient x^2/2, zero x^3, and next coefficient -1/6; beta conversion beta^2/8; exact 2x2 index contraction identity integral tr(gA) tr(gB) dg = (1/2) tr(A B^{-1}) for eight exact rational determinant-one pairs.
- **C (trace monomials and Fourier support):** 64 distinct unit monomials in tr(M_1...M_6), 16 in tr(M_1...M_4); every loop's six slots are present; for all 15 loops and all 1,530 remaining plaquettes the six-link Fourier mode misses at least four links, certifying zero overlap with plaquette characters.
- **D (rational SU(2) quaternion sanity):** all 1,024 link quaternions have exact unit norm; the exact rational value of the order-beta^2 loop sum is nonconstant at a sample configuration and exactly gauge invariant under a site-dependent rational SU(2) gauge transformation.

A corruption test was not embedded in checks.py, but every assertion is exact Fraction or integer equality; there are no floating-point tolerances or external libraries.

## 7. Other refutation attempts and exact obstructions

- **Global constructive RG bridge.** The local failure of Wilson closure does not refute proving existence or a mass gap through constructive RG with general polymer or hardened actions. Exact obstruction to upgrading our local counterexample: the marginal weight W_beta is still a strictly positive finite-range local Gibbs weight with bounded non-Wilson six-link interactions; no no-go for general-action RG follows.
- **Trace-only transfer-matrix bootstrap.** The seed non-identifiability pair (two strictly positive rational symmetric 4x4 matrices with matching traces through order 2 and different gaps) is a legitimate 1D nearest-neighbor chain counterexample, but no actual 4D SU(2) Wilson finite-torus transfer matrix pair with matching traces and different gaps was constructed. Exact obstruction to the lift: actual Wilson transfer matrices have a fixed local gauge-invariant Hamiltonian structure; matching finitely many vacuum traces using 1D chains does not embed into that class. This remains open.
- **Finite single-plaquette loop moments.** At x = 0 the seed atomic measure matches five Wilson-loop moments and differs at six. For x > 0 the same phenomenon is generic: the first 2m-1 moments of the positive measure proportional to e^{x t} sqrt(4-t^2) dt on [-2,2] are matched by its m-node Gauss quadrature with positive weights, which differs at degree 2m by minus the positive norm of the monic orthogonal polynomial p_m. This is a moment-problem obstruction to finite-loop determinacy, not a counterexample to any actual 4D Wilson Clay bridge lemma; full Schwinger-Dyson/IBP structure remains open.

## 8. Scope guards and consumer map

- **Actual-Wilson status:** this is an exact theorem about the actual 4D SU(2) Wilson finite-torus action with 0 < |beta| < epsilon. It is not a numerical simulation, not a continuum-limit theorem, not a mass-gap theorem, and not a Clay proof or disproof.
- **Consumers:** exact-RG and truncation programs should treat single-coupling Wilson closure as killed; any RG step in 4D must track multi-loop and multi-trace couplings generated by link integration. The result supplies the missing 4D local fusion count and leading coefficient requested by the 2D seed consumer bridge. Transfer-matrix and finite-box consumers are unaffected.
- **Remaining open items:** global control of the generated loop-coupling tail in infinite volume; continuum limit and mass gap; finite-loop determinacy at actual 4D Wilson; single-plaquette heat-bath gap versus volume-uniform local dynamics.

## 9. Files

- `REPORT.md`: this report (integrator card and full proof/checks).
- `checks.py`: deterministic pure-stdlib verification script, 54 PASS / 0 FAIL.
- `checks.log`: console output of the run, 54 PASS / 0 FAIL.

**Final status line:** 4D SU(2) Wilson single-link closure lemma `COUNTEREXAMPLE` / no-go `PROVED` on finite torus L >= 4 at 0 < |beta| < epsilon with exact coefficient beta^2/8 on 15 six-link loops; actual 4D SU(2) Wilson continuum, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
