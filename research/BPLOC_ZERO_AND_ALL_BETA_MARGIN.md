# Sharp product-Haar BP/BP_loc constant and a finite-volume all-coupling Wilson margin

## Integrator card

- **Exact claims and labels.**
  1. **`PROVED` (exact anchor enumeration + cycle-support proof).** On the 4D torus `Lambda_L^4` (`L` even, `L >= 2n+4`, `n >= 2`), every nonempty gauge-invariant ANOVA component of a real gauge-invariant function has a link-base support with at least three distinct sites, and the cube-anchor union of every such support satisfies
     \[
     N(S)\ge n^3(n+2).
     \]
     Equality is attained by the three-site L-shape of a unit plaquette (and by three collinear sites). Consequently, at `beta_W=0` (product Haar, the actual 4D SU(2) Wilson measure), the sharp constants of both `BP(n,varpi)` and `BP_loc(n,varpi)` are
     \[
     \boxed{\ \varpi_{\rm BP}(n;0)=\varpi_{\rm BP,loc}(n;0)=1+\frac2n\ },
     \]
     not `(1+1/n)^2`. The single-plaquette trace `f(U)=chi_{1/2}(U_p)` attains `E_n(f)/Var(f)=1+2/n` exactly. The inherited four-corner count `(n+1)^2 n^2` overcounts the true anchor union by exactly `n^2` (an error `1/n^2` in the ratio), and the `(1+1/n)^2` lower bound is false for every finite `n`.
  2. **`PROVED` (bounded-density comparison; actual 4D SU(2) Wilson, every finite legal torus, all couplings).** Let `mu` be any probability law on the link space with density `rho = dmu/dHaar` satisfying `0 < c <= rho <= C`. Then for every real function `f` and every cube side `n`,
     \[
     E_n^\mu(f)\ge c\,E_n^{\rm Haar}(f),\qquad \operatorname{Var}_\mu(f)\le C\operatorname{Var}_{\rm Haar}(f),
     \]
     hence for gauge-invariant `f` at zero coupling,
     \[
     E_n^\mu(f)\ge \frac{c}{C}\Bigl(1+\frac2n\Bigr)\operatorname{Var}_\mu(f).
     \]
     For actual SU(2) Wilson at coupling `beta_W >= 0` on `Lambda_L^4`, with action `S_beta=(beta_W/2) sum_p chi_{1/2}(U_p)` and `P=6L^4` plaquettes, the density oscillation obeys `osc(beta) = max S_beta - min S_beta <= 2 beta_W P = 12 beta_W L^4`, so
     \[
     \boxed{\ E_n^{\mu_\beta}(f)\ \ge\ e^{-12\beta_W L^4}\Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\mu_\beta}(f)\ }
     \]
     for every real gauge-invariant `f` (local or global). Thus actual-Wilson finite-volume `BP(n,varpi)` and `BP_loc(n,varpi)` hold for every `beta_W >= 0` with `varpi = e^{-12 beta_W L^4}(1+2/n) > 0` (and the sharper `e^{-osc(beta_W)}(1+2/n)`).
  3. **`COUNTEREXAMPLE` / erratum (finite-volume corollary with the old constant).** The inherited all-coupling finite-volume corollary written with `e^{-12 beta_W L^4}(1+1/n)^2` is false: at `beta_W=0` the single plaquette gives `1+2/n < (1+1/n)^2`, and continuity of the quotient in `beta_W` makes the old lower bound fail for every sufficiently small positive `beta_W`.
  4. **`OPEN` (uniform scope).** Actual-Wilson all-tori `(H1)`, uniform-in-volume `BP(n_0,varpi_0)`/`BP_loc` margins, all-`beta`/all-tori `(H2)_diag`/`(H2)`, continuum and mass-gap targets remain `OPEN`. The finite-volume margin above decays as `e^{-12 beta_W L^4}`; it is not uniform in the torus or coupling.
- **Scope.** Exact product-Haar 4D SU(2) Wilson statements at `beta_W=0` on every finite legal torus; exact bounded-density comparison and its actual-Wilson finite-volume `beta_W >= 0` corollary; no continuum, thermodynamic-limit, uniform-all-tori, or mass-gap claim.
- **Constants.** `1+2/n` (`n=2:2`, `n=3:5/3`, `n=4:3/2`, `n=6:4/3`, `n=8:5/4`, `n=16:9/8`); superseded `(1+1/n)^2` (`9/4,16/9,25/16,49/36,81/64,289/256`); anchor counts `n^4`, `n^3(n+1)`, `n^3(n+2)`, `(n+1)^2 n^2`; exact overcount `n^2`; ratio gap `1/n^2`; `P=6L^4`; `osc <= 12 beta_W L^4`; margin `exp(-osc)(1+2/n) >= exp(-12 beta_W L^4)(1+2/n)`.
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (**147 PASS / 0 FAIL**, exit 0).
- **One-line public summary.** The sharp zero-coupling 4D SU(2) Wilson cube-resampling `BP`/`BP_loc` constant is exactly `1+2/n` (not `(1+1/n)^2`), and bounded-density comparison with the corrected constant yields an explicit positive finite-volume all-coupling Wilson `BP`/`BP_loc` margin of `e^{-12 beta_W L^4}(1+2/n)`.
- **Opening exploited.** Prior wave-39 referee adjudication of the product-Haar unit-plaquette value `1+2/n` versus `(1+1/n)^2`, the earlier sharp product-Haar report that still counted four square corners, and the unlanded bounded-density/Holley-Stroock corollary whose checks still used the superseded `(1+1/n)^2` constant.
- **Ledger item moved.** C08-L2 (`Actual-Wilson (H1) all tori, BP(n0,varpi), and BP_loc margins`): the zero-coupling endpoint is independently certified at the corrected sharp constant `1+2/n`, the old `(1+1/n)^2` endpoint/corollary is explicitly refuted, and actual-Wilson finite-volume all-coupling `BP`/`BP_loc` positive margins are proved for every fixed legal torus; uniform all-tori `(H1)`/margins remain `OPEN`.

---

## 1. Setting and notation

Let `Lambda_L^4` be the 4D periodic torus with `L` even and `L >= 2n+4`, `n >= 2`. An oriented link is a positive coordinate link based at `x in Z_L^4`; a cube `V_a` of side `n` is the set of links whose base points lie in `a + {0,...,n-1}^4`. For a probability measure `mu` on link configurations, `P_x^mu` is conditional expectation given the links outside `V_x`, and
\[
E_n^\mu(f)=\frac1{n^4}\sum_{a\in\Lambda_L^4}\int |f-P_a^\mu f|^2\,d\mu.
\]
At `beta_W=0`, `mu` is product Haar on all `4L^4` links. Write `nu` for product Haar and use the coordinate ANOVA decomposition `f = sum_B f_B`, where `f_B` depends on the links in `B` and has zero conditional mean in every `e in B`.

The standard SU(2) Wilson measure on a finite torus is
\[
d\mu_\beta(U)=Z(\beta)^{-1}\exp\Bigl(\frac{\beta_W}{2}\sum_p \chi_{1/2}(U_p)\Bigr)\,d\nu(U),
\qquad \chi_{1/2}(U)=\operatorname{Tr}U\in[-2,2].
\]
There are `P=6L^4` oriented plaquettes (six coordinate planes per base site).

## 2. Corrected zero-coupling theorem (`PROVED`)

### 2.1 Cycle support survives

**Lemma A (unchanged).** For every nonzero gauge-invariant ANOVA component `f_B`, the graph whose edges are the links in `B` and whose vertices are their endpoints has degree at least `2` at every incident vertex. Hence it contains a cycle and at least three distinct link-base sites.

*Proof.* Each `f_B` is gauge invariant because coordinate conditional expectations commute with gauge averaging on product Haar. If a vertex `v` is incident to exactly one link `e in B`, gauge transformation at `v` multiplies `U_e` left or right arbitrarily and fixes all other links in `B`; invariance makes `f_B` constant in `U_e`, and zero conditional mean in `U_e` forces `f_B=0`. A nonempty finite graph with minimum degree at least `2` contains a cycle. A 4-cycle is a unit plaquette with 3 distinct link bases; every longer simple cycle also has at least 3 bases. Two distinct bases cannot carry a cycle (each base emits only positive coordinate steps and the torus is simple). ∎

### 2.2 Corrected anchor lemma

**Lemma B (corrected).** Let `S` be any set of at least three distinct lattice sites of `Lambda_L^4`. Then
\[
N(S):=\Bigl|\bigcup_{b\in S}\bigl(b-\{0,\ldots,n-1\}^4\bigr)\Bigr|\ge n^3(n+2).
\]
Equality is achieved by the three-site L-shape `{(0,0,0,0),(1,0,0,0),(0,1,0,0)}` (the link bases of a unit plaquette) and by three collinear sites.

*Proof.* By monotonicity it suffices to consider `|S|=3`. In one coordinate, the union of length-`n` cyclic intervals meeting three adjacent integer sites has size `n+2` (and any three distinct sites give at least `n+2` in at least one coordinate direction or a larger multi-coordinate union). For the L-shape, the two-dimensional union of the three `n`-squares anchored at `(0,0),(1,0),(0,1)` is
\[
([-n+1,0]\times[-n+1,0])\cup([-n+2,1]\times[-n+1,0])\cup([-n+1,0]\times[-n+2,1]),
\]
which has `n(n+1)+n = n(n+2)` points; multiplying by the `n^2` choices in the two transverse coordinates gives `n^3(n+2)`. Coordinate compression (shifting sites toward the origin in each coordinate) never increases the union, and the compressed three-site down-sets are exactly the collinear triple and the L-shape, both of size `n^3(n+2)`. ∎

The inherited anchor lemma counted two adjacent coordinate values in each of two used directions as giving `(n+1)` choices per direction and multiplied coordinate projections, obtaining `(n+1)^2 n^2`. That treats the union of cubes as a Cartesian product of its coordinate projections. For the L-shape at `n=2`, the three anchors' coordinate projections give `3 x 3` pairs, but the pair `(1,1)` is absent: the exact count is `32`, not `36`. The overcount is always exactly `n^2`.

### 2.3 Sharp product-Haar theorem

**Theorem 1 (`PROVED`; actual 4D SU(2) Wilson at `beta_W=0`, every legal torus).** For every real gauge-invariant `f in L^2(nu)`,
\[
E_n^{\rm Haar}(f)\ge \Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\rm Haar}(f).
\]
The constant is exact for both `BP(n,varpi)` and `BP_loc(n,varpi)`.

*Proof.* Under product Haar, `P_a f_B = f_B` if `B cap V_a = empty` and `P_a f_B = 0` otherwise (integration over any link `e in B cap V_a` kills `f_B`). Orthogonality of ANOVA components gives
\[
E_n^{\rm Haar}(f)=\frac1{n^4}\sum_{B\ne empty}\|f_B\|_2^2\,N(B).
\]
Every nonzero gauge-invariant `f_B` has at least three link bases by Lemma A, so Lemma B gives `N(B) >= n^3(n+2)` and
\[
E_n^{\rm Haar}(f)\ge \frac{n^3(n+2)}{n^4}\sum_{B\ne empty}\|f_B\|_2^2
=\Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\rm Haar}(f).
\]
Sharpness: for a fixed unit plaquette `p`, `f(U)=chi_{1/2}(U_p)` is real, gauge invariant and local; its ANOVA decomposition is the single component `B=p` (zero conditional mean in each plaquette link). Its base set is the L-shape of three sites and `Var_Haar(f)=E_Haar[chi_{1/2}^2]=1` (exact SU(2) Weyl integration below). Hence
\[
\frac{E_n^{\rm Haar}(f)}{\operatorname{Var}_{\rm Haar}(f)}
=\frac{n^3(n+2)}{n^4}=1+\frac2n,
\]
which is strictly less than `(1+1/n)^2` by `1/n^2`. ∎

## 3. Bounded-density comparison and all-coupling finite-volume margin (`PROVED`)

**Theorem 2 (bounded-density comparison).** Let `mu ≪ nu` on the finite link space with density `rho` satisfying `0<c<=rho<=C`. Then for every real `f` and every `n`,
\[
E_n^\mu(f)\ge c\,E_n^\nu(f),\qquad \operatorname{Var}_\mu(f)\le C\,\operatorname{Var}_\nu(f).
\]
Consequently, if `E_n^\nu(f) >= lambda Var_\nu(f)`, then
\[
E_n^\mu(f)\ge \frac{c}{C}\lambda\,\operatorname{Var}_\mu(f).
\]

*Proof.* For each cube anchor `a`, `P_a^\mu f` is the `L^2(mu)`-orthogonal projection onto exterior-measurable functions, so for every exterior-measurable `g`,
\[
E_\mu[(f-g)^2]\ge c\,E_\nu[(f-g)^2]\ge c\,E_\nu[(f-P_a^\nu f)^2].
\]
Taking the infimum over exterior `g` on the left gives `E_mu[(f-P_a^mu f)^2] >= c E_nu[(f-P_a^nu f)^2]`; averaging over `a` yields `E_n^mu(f)>=c E_n^nu(f)`. For the variance, `E_\mu f` minimizes `E_mu[(f-t)^2]`, so
\[
\operatorname{Var}_\mu(f)\le E_\mu[(f-E_\nu f)^2]\le C\,E_\nu[(f-E_\nu f)^2]=C\operatorname{Var}_\nu(f).
\]
Combining, `E_n^\mu(f)>=c lambda Var_\nu(f)>= (c lambda/C) Var_\mu(f)`. ∎

**Theorem 3 (`PROVED`; actual 4D SU(2) Wilson, finite torus, all `beta_W >= 0`).** On every legal finite torus `Lambda_L^4` (`L` even, `L>=2n+4`, `n>=2`) and for every `beta_W>=0` and every real gauge-invariant `f` (local or global),
\[
E_n^{\mu_{\beta_W}}(f)
\ \ge\ e^{-\operatorname{osc}(\beta_W)}\Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\mu_{\beta_W}}(f)
\ \ge\ e^{-12\beta_W L^4}\Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\mu_{\beta_W}}(f),
\]
where `osc(beta_W) = max_U S_beta(U) - min_U S_beta(U)`.

*Proof.* With `rho_beta = exp(S_beta)/Z(beta)`, the minimum and maximum of `rho_beta` are `c=exp(S_min)/Z` and `C=exp(S_max)/Z`, so `c/C=exp(-osc(beta))`. Since each `chi_{1/2}(U_p) in [-2,2]` and there are `P=6L^4` plaquettes, `S_beta=(beta_W/2)sum_p chi_{1/2}(U_p)` ranges within `[-beta_W P, beta_W P]`, hence `osc(beta_W) <= 2 beta_W P = 12 beta_W L^4`. Apply Theorem 2 with `lambda=1+2/n` from Theorem 1. ∎

Thus actual-Wilson `BP(n,varpi)` and `BP_loc(n,varpi)` hold on every fixed legal torus for every `beta_W >= 0` with `varpi = exp(-osc(beta_W))(1+2/n)`, and in particular with `varpi = exp(-12 beta_W L^4)(1+2/n) > 0`.

**Erratum to the stale corollary.** The earlier unlanded corollary wrote `exp(-12 beta_W L^4)(1+1/n)^2`. At `beta_W=0` the single plaquette has quotient exactly `1+2/n < (1+1/n)^2`; on a finite torus `mu_beta` is continuous in `beta` and the quotient `E_n^{mu_beta}(f)/Var_{mu_beta}(f)` is continuous for fixed `f`. Hence the old lower bound is false for all sufficiently small positive `beta_W`. The corrected constant is `1+2/n`; any table listing `(1+1/n)^2` as the sharp zero-coupling `BP`/`BP_loc` value, including the old check line `varpi0=(1+1/n)^2`, is superseded.

## 4. Certified exact checks (`checks.py -> checks.log`, 147 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, exact `Fraction`/enumeration:

- **A. 4D torus anchor unions (`n=2..6`, `L=2n+4`).** Brute-force anchor sets for single site (`n^4`), adjacent pair (`n^3(n+1)`), L-shape and straight triple (`n^3(n+2)`), four-corner square (`(n+1)^2 n^2`); exact overcount `n^2`; exact ratios `1+2/n`, `(1+1/n)^2`, gap `1/n^2`.
- **B. Exhaustive 3-site minima and orientations.** All `C(|W|,3)` triples in a 2D window `[-1,n+1]^2` for `n=2,3,4` have anchor union at least `n^3(n+2)` (`n=2: 2300` triples, `n=3: 7140`, `n=4: 18424`); all six coordinate-plane orientations at `n=3` give `n^3(n+2)`.
- **C. Exact SU(2) Weyl moments.** With `dmu=(2/pi)sin^2(theta)dtheta`, exact cosine-polynomial integration gives `E chi_{1/2}=0`, `E chi_{1/2}^2=1`; trace cyclicity check for gauge invariance.
- **D. Bounded-density comparison exact testbed.** Full `16`-dimensional function space on 4 bits for parity mixtures `rho=1+eps prod x_i` at `eps=1/2,3/4,9/10`: exact PSD certificates for `D_mu >= c D_nu`, `V_mu <= C V_nu`, `D_mu >= (c/C) V_mu`; exact ratio `1-eps^2` and bound; corruption tests reject both an inflated `c'=1+eps` and an inverted `e^{+osc}` bound.
- **E. Actual-Wilson oscillation and margins.** Legal torus checks `(L,n)=(8,2),(12,2),(16,2),(16,4)`; exact `P=6L^4`, `osc=12 beta L^4`; log-margin table for `beta=1/2,1,2`; corrected constant strictly below old by `1/n^2`; positive finite bound for every listed point; old bound rejected at `beta=0`.

Reproduce: from the report directory run `python3 checks.py > checks.log` (exit 0; no third-party packages).

## 5. Scope verdict, credits, and remaining OPEN items

- **`PROVED`:** Lemma A, corrected Lemma B and exhaustive anchor counts; Theorem 1 (sharp zero-coupling constant `1+2/n` for actual Wilson `BP` and `BP_loc`); Theorem 2 (bounded-density comparison); Theorem 3 (actual-Wilson finite-volume all-coupling positive margin `exp(-osc)(1+2/n) >= exp(-12 beta L^4)(1+2/n)`).
- **`COUNTEREXAMPLE` / erratum (exact + continuity):** inherited four-corner count `(n+1)^2 n^2`; inherited zero-coupling lower bound `(1+1/n)^2`; stale all-coupling corollary using that constant.
- **`OPEN`:** actual-Wilson all-tori uniform `(H1)` / `BP(n_0,varpi_0)` / `BP_loc` margins (volume-uniform), all-`beta`/all-tori `(H2)` and `(H2)_diag`, continuum and mass-gap statements. The bound of Theorem 3 decays exponentially in `beta_W L^4`; it does not supply any uniform-in-torus or weak-coupling continuum input.
- **Credits.** Internal predecessors (read-only): prior referee adjudication of the product-Haar unit-plaquette value and anchor counts; the sharp product-Haar report with the four-corner lemma; the bounded-density/Holley-Stroock testbed (parity-mixture comparison, action oscillation). No external code or unlicensed material used; no external source supplies an actual-Wilson all-tori input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
