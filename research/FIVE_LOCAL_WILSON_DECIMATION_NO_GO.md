# Single-link decimation of actual 4D SU(2) Wilson does not close on any 5-local plaquette effective action

## Result card

- **Claims and labels:** `PROVED` (no-go theorem on the actual 4D SU(2) Wilson finite-torus weight) and `COUNTEREXAMPLE` (to the 5-local remaining-plaquette closure bridge lemma below). The actual 4D SU(2) Wilson continuum theory, mass gap, and Clay problem remain `OPEN`.
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on a periodic four-torus of side `L >= 4`, at real coupling `0 < |beta| < epsilon` after integrating out one link. Finite-volume local statement about the exact single-link marginal; not a continuum, thermodynamic-limit, mass-gap, or Clay result, and not a no-go for general-action constructive RG with nonlocal or multi-body interactions of body order `>= 6`.
- **Exact constants:** 6 incident plaquettes, `15` unordered pairs and 15 six-link pair loops `gamma_pq = B_p B_q^{-1}`; 1530 remaining plaquettes on `L = 4`; per-loop intersection histogram with remaining elementary plaquettes is `(1502, 26, 2, 0)` (0/1/2 links) for 12 loops and `(1500, 30, 0, 0)` for 3 loops; exact minimum cover number of a six-link loop by remaining elementary plaquettes is `4` for 12 loops and `6` for 3 loops; leading Fourier coefficient in `log W_beta` is `beta^2/8` per loop (with next pair coefficient `-beta^4/96`); exact power series `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + ...`, `x = beta/2`.
- **One-line summary:** Exact single-link decimation of actual 4D SU(2) Wilson on the 4D torus generates a six-link Fourier mode that no sum of arbitrary functions depending on at most five remaining elementary plaquettes can reproduce for small nonzero coupling.
- **Opening exploited:** the earlier exact no-go for 4D single-link Wilson closure (15 six-link loops, coefficient `beta^2/8`) left open all generalized local effective actions allowing nonlinear or multi-plaquette interactions.
- **Status change:** establishes a `PROVED` no-go / `COUNTEREXAMPLE` to the 5-local plaquette closure bridge lemma on the actual finite-torus Wilson weight at small nonzero beta; continuum, mass gap, and global RG tail remain `OPEN`.

## 1. Target bridge lemma and verdict

Let `Lambda_L = (Z/LZ)^4`, `L >= 4`, with SU(2) link variables `U_l` and Wilson weight

    w_beta({U}) = exp( (beta/2) * sum_P chi_{1/2}(U_P) ),

where `chi_{1/2}(U) = tr_fund(U)` and the sum runs over all elementary plaquettes `P`. Fix one link `g = U_mu(x0)` and let `W_beta` be the exact marginal weight on the remaining links `E \ {g}` after integrating out `g`:

    W_beta({U}_{E\{g}}) = exp( (beta/2) * sum_{P not containing g} chi_{1/2}(U_P) ) * Z_g({U}_{E\{g}}),
    Z_g = integral_{SU(2)} dg' prod_{p containing g} exp((beta/2) chi_{1/2}(g' B_p)).

**Bridge lemma (5-local remaining-plaquette closure).** There exist an integer `r <= 5` and a representation

    log W_beta = sum_{S subset of remaining plaquettes, |S| <= r} f_S(U_S)

with arbitrary real-valued measurable functions `f_S` each depending only on the link variables of the plaquettes in `S` (with `r` independent of beta, or at least holding for each fixed small beta).

**Verdict.** The lemma is false on the actual SU(2) Wilson weight. For every `L >= 4` there exists `epsilon > 0` such that for every real `beta` with `0 < |beta| < epsilon`, `log W_beta` is not in the span `V_{<=5}` of all such `r <= 5` local functions. The obstruction is an explicit six-link spin-1/2 Fourier mode `gamma_pq` whose six-link set cannot be covered by any five remaining elementary plaquettes (three of the fifteen pair loops have cover number exactly 6), while `log W_beta` has nonzero Fourier projection on that mode of order `beta^2/8`.

This strictly strengthens the earlier single-plaquette closure no-go: that result only excluded the linear span of remaining single-plaquette characters; here arbitrary nonlinear functions of up to five remaining plaquettes are excluded at small nonzero beta.

## 2. Exact geometry on the L=4 torus

An undirected link is a pair `(x, mu)` with `x in Z_4^4`, `mu in {0,1,2,3}`, representing the edge from `x` to `x + e_mu`; `L = 4` has `4 * 4^4 = 1024` links. An elementary plaquette is a 4-cycle in a coordinate plane; there are `6 * 4^4 = 1536` plaquettes and every link lies in exactly 6 of them (checked in `checks.py` section A). Fix `g = ((0,0,0,0), 0)`: exactly 6 plaquettes contain `g`; 1530 remain.

For each incident plaquette `p`, cyclically rotate its boundary word (and invert if required by `chi(V) = chi(V^{-1})`) so that it starts with `g`; then `chi_{1/2}(U_p) = chi_{1/2}(g B_p)`, where `B_p` is a 3-link path in the remaining links from the head of `g` to its tail (all 6 paths have three distinct links and avoid `g`; checked in `checks.py` section A). For every unordered pair `p < q` define

    gamma_pq = B_p B_q^{-1}.

The 15 unordered pairs give 15 loops; each has six distinct remaining links (the two 3-link paths are disjoint), none is `g`, and the 15 undirected edge sets are pairwise distinct (`checks.py` section A).

**Intersection and covering numbers (certified on `L = 4`).** For each of the 15 six-link loops `gamma` and each remaining elementary plaquette `P`, compute `|links(P) intersect links(gamma)|`. The exact histograms over the 1530 remaining plaquettes are:

- 12 of the 15 loops: `1502` plaquettes with 0 links, `26` with 1 link, `2` with 2 links, `0` with >=3 links.
- 3 of the 15 loops (`gamma_4, gamma_7, gamma_9` in the checks.py ordering): `1500` plaquettes with 0 links, `30` with 1 link, `0` with 2 links, `0` with >=3 links.

The exact minimum number of remaining elementary plaquettes whose union of links covers all six links of `gamma` (computed by exact dynamic programming over all `2^6 = 64` link masks) is:

- `4` for 12 loops;
- `6` for the 3 special loops (`gamma_4, gamma_7, gamma_9`).

All 15 loops have cover number at least `4`; in particular no three remaining plaquettes cover any loop, and the three special loops cannot be covered by any five remaining plaquettes. The cover number 6 is sharp: for a special loop each of its six links lies in a distinct remaining plaquette (30 active plaquettes, each meeting the loop in exactly one link), and six of them cover the loop. The geometric counts are exact integer calculations (no floating point) and are reproduced in `checks.py` section A.

## 3. Character expansion, Fourier mode, and the no-go theorem

### 3.1 Local character expansion

For real `x = beta/2`, the single-plaquette weight has the absolutely convergent SU(2) character expansion `exp(x chi_{1/2}(V)) = sum_j c_j(x) chi_j(V)` with `d_j = 2j+1` and

    c_j(x) = d_j I_{d_j}(2x) / x = sum_{k>=0} d_j x^{d_j - 1 + 2k} / (k! (d_j + k)!).

In particular `c_0 = 1 + x^2/2 + x^4/12 + ...`, `c_{1/2} = x + x^3/3 + x^5/24 + ...`, `c_1 = x^2/2 + x^4/8 + ...` (all exact rational coefficients through degree 12 verified in `checks.py` section B, together with the Peter-Weyl identity `sum_j d_j c_j(x) = e^{2x}`).

For each incident plaquette write `A_p = B_p`. Schur orthogonality for SU(2) fundamental characters gives

    integral_G dg chi_{1/2}(g A) chi_{1/2}(g C) = (1/2) chi_{1/2}(A C^{-1}).

(Exact quaternion identity `(1/2) chi(A C^{-1}) = Abar . Cbar`, with `Abar=(a0,-a_vec)`, is checked on rational unit quaternions in `checks.py` section B.) Expanding the local integral over the six incident plaquettes and using `integral_G chi_j = 0` for `j > 0` gives

    Z_g = c_0^6 + c_0^4 c_{1/2}^2 * (1/2) sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4).

Dividing by `c_0^6` and taking logarithms,

    log Z_g = 6 log c_0(x) + (c_{1/2}/c_0)^2 / 2 * sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4).

Exact rational series evaluation in `checks.py` section B gives

    (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + O(x^6).

Since `x = beta/2`, the leading coefficient is `beta^2/8` and the next coefficient is `-beta^4/96`. Thus the exact marginal satisfies

    log W_beta = 6 log c_0(beta/2) + (beta/2) sum_{P not containing g} chi_{1/2}(U_P)
                 + (beta^2/8) sum_{p<q} chi_{1/2}(gamma_pq) + O(beta^4).

### 3.2 Fourier-support obstruction

Work on the compact group `G^{E\{g\}}` of remaining link configurations with normalized product Haar measure. By Peter-Weyl, functions decompose into Fourier modes indexed by assigning a spin to each remaining link. Fix one of the three special loops `gamma = gamma_4` with cover number 6 and six links `l_1,...,l_6`. Let `Phi_gamma` be the Fourier projector onto one chosen matrix-coefficient mode that assigns spin `1/2` to each of the six links of `gamma` and spin `0` to every other remaining link.

1. **`Phi_gamma(1) = 0`** and, because every remaining plaquette meets `gamma` in at most one link (for this special loop), **`Phi_gamma(chi_{1/2}(U_P)) = 0` for every remaining plaquette `P`**. Indeed `chi_{1/2}(U_P)` depends on four links of `P`, at most one of which is in `gamma`; the mode requires spin `1/2` on all six links and spin `0` on every link of `P` outside `gamma`, so orthogonality gives zero.
2. **`Phi_gamma(chi_{1/2}(U_gamma)) != 0`.** Writing the six links of `gamma` as `l_1,...,l_6`, the trace expansion of `chi_{1/2}(U_gamma)` has 64 distinct unit monomials in the six matrix entries (`2^6`; verified in `checks.py` section C). Each monomial uses all six link slots and is itself a distinct product of six fundamental matrix coefficients; hence the projection onto a six-link fundamental Fourier mode is nonzero. (The four-link trace `chi_{1/2}(U_P)` for a remaining plaquette has only 16 monomials, all using its four link slots; `checks.py` section C verifies these counts.)
3. **Every `f in V_{<=5}` has `Phi_gamma(f) = 0`.** A function depending on the links of at most five remaining elementary plaquettes has Fourier support contained in the union of the links of those at most five plaquettes. Since no five remaining plaquettes cover all six links of `gamma` (cover number 6), that union misses at least one link `l_j` of `gamma`; every Fourier basis element in the support therefore has spin `0` on `l_j`, while the target mode has spin `1/2` on all six `gamma` links. Orthogonality gives `Phi_gamma(f) = 0`, and hence `Phi_gamma` vanishes on the whole linear span `V_{<=5}`.
4. **`log W_beta` has nonzero `Phi_gamma` projection.** `Phi_gamma` annihilates the constant and every remaining-plaquette Wilson term, so

       Phi_gamma(log W_beta) = (beta^2/8) * Phi_gamma(chi_{1/2}(U_gamma)) + O(beta^4).

   The `O(beta^4)` remainder is analytic in `beta` and `log Z_g` is real-analytic near `beta = 0` (the character series converges absolutely and `Z_g > 0` on compact `G^6`). Since `Phi_gamma(chi_{1/2}(U_gamma)) != 0`, there exists `epsilon > 0` such that for every real `beta` with `0 < |beta| < epsilon`, `Phi_gamma(log W_beta) != 0`.

Therefore `log W_beta` cannot lie in `V_{<=5}` for any `0 < |beta| < epsilon`. **QED.**

**Quantifier audit.** The theorem is: for every torus side `L >= 4` (geometry certified explicitly on `L = 4`; the local neighborhood around one link is identical for all `L >= 4`), there exists `epsilon > 0` such that for every real `beta` with `0 < |beta| < epsilon`, for every `r <= 5` and every family of arbitrary real-valued functions `f_S` depending only on the link variables of subsets `S` of at most `r` remaining elementary plaquettes, the displayed decomposition fails. `epsilon` is not claimed explicit; the proof uses the exact nonzero order-`beta^2` coefficient. No uniformity in the volume `L` is claimed, and the theorem concerns the local marginal only.

## 4. Sharpness and relation to prior no-go results

- **Body-order sharpness.** The three special loops have cover number exactly 6: six remaining plaquettes (each meeting the loop in one link) cover all six links of `gamma_4`. Thus the Fourier-support obstruction proves impossibility for every body order `r <= 5`, and does not by itself exclude `r = 6`; sixth-order plaquette functions are the first body order whose support can reach all six links of the chosen mode.
- **Compared with the single-plaquette closure no-go.** The earlier result proves the single-link marginal is not of single-plaquette Wilson form, i.e. not `C(beta) + sum_P b_P(beta) chi_{1/2}(U_P)`: only a linear span of single-plaquette characters. The present theorem excludes the much larger set `V_{<=5}` of all nonlinear functions of at most five remaining plaquettes, summed over all subsets. It also shows the obstruction cannot be cured by adding arbitrary two-, three-, four-, or five-plaquette counterterms localized on remaining elementary plaquettes.
- **Compared with six-plaquette star fusion.** The six-plaquette star-fusion computation concerns the six path holonomies `A_k = B_p` at a shared link and shows non-pairwise/6-body path interactions (`C_4 != 0`, `C_6 != 0`). That is a different variable set and does not by itself address arbitrary functions of remaining elementary plaquettes; the present theorem uses a global six-link Fourier support and an exact set-cover invariant on remaining plaquettes.
- **Not killed.** General-action constructive RG with nonlocal or multi-body interactions of body order `>= 6`, block transformations that keep path variables, or continuum/OS routes not relying on local single-link Wilson closure are outside this obstruction. The trivial coupling `beta = 0` is excluded (then `log W_beta = 0`).

## 5. Certified computation

`checks.py` is deterministic pure Python 3 standard library (no third-party imports, no network, no input files, exact `Fraction`/integer arithmetic; `checks.log` is the full transcript with `SUMMARY PASS=160 FAIL=0`, exit code 0).

- **Section A (L=4 torus geometry and cover number):** 256 sites, 1024 undirected links, 1536 plaquettes, every link in 6 plaquettes, 6 incident plaquettes, 1530 remaining plaquettes; construction and word checks for the six 3-link paths `B_p` (distinct links, avoid `g`, link-disjoint pairs); 15 pair loops with six distinct links avoiding `g`, pairwise distinct edge sets; per-loop intersection histograms `(1502,26,2,0)` (12 loops) and `(1500,30,0,0)` (3 loops); every remaining plaquette meets every loop in <=2 links; every pair of remaining plaquettes covers <=4 links of every loop; exact 64-state DP gives cover number 4 for 12 loops and 6 for 3 loops; a 6-body cover exists for the special loops.
- **Section B (exact SU(2) character/Bessel arithmetic):** exact rational power series for `c_0, c_{1/2}, c_1, c_{3/2}, c_2` through degree 12; `c_{1/2}/c_0 = x - x^3/6 + x^5/24 + ...`; `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + ...`; `x^2/2 = beta^2/8`; `6 log c_0` leading term; Peter-Weyl `sum_j d_j c_j(x) = e^{2x}` through degree 12; exact rational quaternion identity `(1/2)chi(A C^{-1}) = Abar.Cbar` on unit samples.
- **Section C (monomial Fourier support and negative controls):** 16 distinct monomials for `tr(M_1...M_4)`, 64 for `tr(M_1...M_6)`; every 4-link monomial uses all four slots, every 6-link monomial uses all six; for all 15 loops every remaining plaquette uses at most two gamma slots; three deliberate false assertions (a remaining plaquette meeting a loop in >2 links, 64 monomials in a four-link trace, `1/8 = 1/2`) are all confirmed false.

## 6. Scope guards and consumer map

- **Actual-Wilson status:** exact theorem about the actual 4D SU(2) Wilson finite-torus weight on `L >= 4` at small real nonzero beta. It is not a numerical simulation, not a continuum-limit theorem, not a mass-gap theorem, and not a Clay proof or disproof.
- **Consumers:** exact-RG and character-truncation programs must track effective interactions of body order at least `6` in remaining elementary plaquettes (or switch to path/loop variables) after decimating one link; low-body (`<=5`) plaquette-local counterterms cannot restore closure at small nonzero beta. Consumer DAGs keeping local single-plaquette closure as an algebraic axiom must mark it false; general-action constructive RG is unaffected.
- **Remaining open items:** global control of the generated loop-coupling tail in infinite volume; whether 6-body plaquette-local terms can cancel all 15 loop modes; the continuum limit and mass gap; finite-loop determinant questions at actual 4D Wilson.

## 7. Files and final status

- `REPORT.md`: this report.
- `checks.py`: deterministic pure-stdlib 160-check certificate.
- `checks.log`: console transcript, `SUMMARY PASS=160 FAIL=0`.

**Final status line:** Actual 4D SU(2) Wilson single-link decimation on periodic `L >= 4`: `log W_beta` is not a sum of arbitrary functions of at most five remaining elementary plaquettes for all sufficiently small real nonzero beta (`PROVED` no-go / `COUNTEREXAMPLE` to 5-local plaquette closure; 15 six-link loops, cover numbers 4 x 12 and 6 x 3, leading coefficient `beta^2/8`, 160 PASS / 0 FAIL). Actual 4D SU(2) Wilson continuum, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
