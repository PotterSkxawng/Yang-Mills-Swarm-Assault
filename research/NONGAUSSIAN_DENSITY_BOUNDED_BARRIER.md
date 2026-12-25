# earlier report REPORT - Non-Gaussian density-bounded barrier, full-support identity-covariance counterexample family, and finite-volume actual-Wilson BP margins

## Integrator card

- **Ledger item moved:** `C08-L6` (UV-wing `(GC*)/(CD-poly-W)/(SVG-W)`: non-Gaussian extension / sharp barrier theorem), with a directly coupled finite-volume `beta_W > 0` corollary for `C08-L2` (`BP(n0,varpi)`, `BP_loc`, `(H1)` coarse margins).
- **Exact claims / labels:**
  1. `PROVED` (all product probability measures, non-Gaussian included): for every product law `nu` on a finite product space and every real `f in L^2(nu)`, the cube-resampling form satisfies
     `E_n(f) := n^{-4} sum_x E_nu[(f - P_x f)^2] >= Var_nu(f)`.
     The constant `1` is sharp: any centered single-coordinate function attains equality for singleton blocks (`n` arbitrary in the single-site case).
  2. `PROVED` (bounded-density robustness / Holley-Stroock comparison for cube resampling): if a reference law `nu` has cube-resampling gap `lambda_n(nu) := inf_f E_n^nu(f)/Var_nu(f) > 0`, and `mu << nu` has density `rho` with `0 < c <= rho <= C < infinity`, then for every real `f in L^2(mu)`,
     `E_n^mu(f) >= c E_n^nu(f)`, `Var_mu(f) <= C Var_nu(f)`,
     hence `lambda_n(mu) >= (c/C) lambda_n(nu)`.
     In particular for product `nu`, `lambda_n(mu) >= c/C = exp(-osc(log rho))` with `osc(log rho)=log(C/c)`. For Gaussian `nu` with `mI <= Cov <= MI`, every bounded-density non-Gaussian perturbation satisfies `lambda_n(mu) >= (c/C)(m/M)`.
  3. `PROVED` + `COUNTEREXAMPLE` family (full-support, identity-covariance, non-Gaussian): on `{±1}^N` (`N >= 4`) let `mu_eps(x)=2^{-N}(1+eps prod_i x_i)`, `0 <= eps < 1`. Then `mu_eps` has full support, mean `0`, covariance `I_N`, density `rho=1+eps prod_i x_i` relative to uniform product with `osc(log rho)=log((1+eps)/(1-eps))`, and `f(x)=x_1` has `Var(f)=1`, `E_1(f)=1-eps^2`. Thus `E_1(f)/Var(f)=1-eps^2 -> 0` as `eps -> 1` while covariance stays `I_N` and support stays full. For every fixed finite oscillation the theorem above gives a positive gap; no barrier can depend only on covariance or on strict positivity of the density, even for smooth/full-support densities. This extends the zero-density parity boundary of earlier report to a full-support density family.
  4. `PROVED` (actual 4D SU(2) Wilson, every finite torus, every `beta_W >= 0`): for the finite-`beta_W` Wilson measure `mu_beta` on a fixed torus `Lambda_L^4` (`L` even) and cube side `n` (`2 <= n <= L/2`), the plaquette potential `S(U)=sum_p cos theta_p` satisfies `-P <= S <= P` with `P=6L^4` plaquettes, so `osc(log rho_beta) <= 2 beta_W P = 12 beta_W L^4`. Consequently, for every real `f in L^2(mu_beta)`,
     `E_n^{mu_beta}(f) >= exp(-12 beta_W L^4) Var_{mu_beta}(f)`;
     and for every real gauge-invariant `f`, using the sharp zero-coupling constant `(1+1/n)^2` of earlier report,
     `E_n^{mu_beta}(f) >= exp(-12 beta_W L^4) (1+1/n)^2 Var_{mu_beta}(f)`.
     Hence `BP(n, varpi_beta)` and `BP_loc(n, varpi_beta)` hold on every fixed legal torus at every finite `beta_W >= 0` with the explicit strictly positive margin `varpi_beta = exp(-12 beta_W L^4)(1+1/n)^2` (`= (1+1/n)^2` at `beta_W=0`; e.g. `9/4` at `n=2`, `25/16` at `n=4`). The margin vanishes as `L -> infinity` and as `beta_W -> infinity`; no all-tori uniform or UV-wing `(GC*)` conclusion is claimed.
  5. `OPEN` (unchanged actual-Wilson frontier): infinite-volume/all-tori uniform positive-coupling `BP(n0,varpi)`/`BP_loc`/`(H1)` with fixed `varpi`, `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`/`(H2)_diag`, mass gap, Clay. Along the UV-wing sequence `beta_k=k+2`, `L_k=2^{3k/2}`, the explicit margin decays like `exp(-12(k+2)2^{6k})`, so this theorem does not exclude a UV-wing witness.
- **Scope:** exact finite-product probability inequalities (all measures with finite log-density oscillation), abstract full-support counterexample family, and actual finite-`beta` 4D SU(2) Wilson statements on fixed finite tori. No infinite-volume uniformity, weak-coupling uniformity, continuum or Clay claim; the counterexample family is abstract, not a Wilson law.
- **Constants:** product sharp constant `1`; sharp gauge-invariant product-Haar constant `(1+1/n)^2` (`9/4, 16/9, 25/16, 81/64, 289/256` for `n=2,3,4,8,16`); plaquette count `P=6L^4`; oscillation bound `2 beta_W P = 12 beta_W L^4`; finite-volume margin `varpi_beta = exp(-12 beta_W L^4)(1+1/n)^2`; parity family `osc=log((1+eps)/(1-eps))`, ratio `1-eps^2`, ratio/bound `(1+eps)^2`, density `c=1-eps`, `C=1+eps`.
- **Files:** `the working archive report/REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction`/integer, **105 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** A bounded-density Holley-Stroock comparison extends the cube-resampling barrier to all non-Gaussian measures of finite relative-density oscillation, a full-support identity-covariance parity-mixture family shows covariance alone cannot suffice, and on every fixed finite torus actual 4D SU(2) Wilson theory gets an explicit positive all-coupling `BP`/`BP_loc` margin `exp(-12 beta_W L^4)(1+1/n)^2`.
- **Opening exploited:** earlier report/351 Gaussian all-chaos barrier `E_n(f) >= (m/M) Var(f)` and its explicitly open non-Gaussian extension item (parity boundary was zero-density/abstract); earlier report sharp zero-coupling actual-Wilson margin `(1+1/n)^2` and its OPEN `beta_W > 0` item; earlier report/149 finite-volume weak-coupling compression floors.
- **Ledger status change:** `C08-L6` moves from "Gaussian barrier only; non-Gaussian extension OPEN; no sharp non-Gaussian structure theorem" to: `PROVED` product non-Gaussian barrier, `PROVED` density-bounded non-Gaussian robustness theorem, and an exact full-support identity-covariance `COUNTEREXAMPLE` family with sharp finite-oscillation threshold. `C08-L2` gains a `PROVED` actual-Wilson finite-volume all-`beta_W` positive `BP`/`BP_loc` margin; the all-tori uniform/tuning part and UV-wing actual-Wilson witnesses remain `OPEN`.

---

## 1. Setting and definitions

Let `Lambda` be a finite index set carrying a finite family of cubes `V_x subset Lambda` (`x in Lambda`, on a finite 4D torus `|Lambda|=L^4`, `V_x=x+{0,...,n-1}^4` in link-base-point coordinates), with weight `n^{-4}` per anchor. For a probability measure `mu` on a product space `prod_{e in Lambda} Omega_e`, let `F_x = sigma(omega_e : e notin V_x)` be the exterior sigma-algebra and `P_x^mu f = E_mu[f | F_x]` the conditional expectation (an orthogonal projection in `L^2(mu)`). Define

```
E_n^mu(f) = n^{-4} sum_x E_mu[(f - P_x^mu f)^2] = n^{-4} sum_x E_mu[Var_mu(f | F_x)]
```

for real `f in L^2(mu)`, and `lambda_n(mu) = inf_{f nonconstant} E_n^mu(f)/Var_mu(f)`. `BP(n,varpi)` is the inequality `E_n^mu(f) >= varpi Var_mu(f)` for every real gauge-invariant `f`; `BP_loc(n,varpi)` restricts to local gauge-invariant `f` (definitions as in earlier report §1).

## 2. Product-measure non-Gaussian barrier (`PROVED`)

**Theorem 1.** Let `nu=bigotimes_{e in Lambda} nu_e` be any product probability measure on a finite product space, and let `f in L^2(nu)`. Then

```
E_n^nu(f) >= Var_nu(f).
```

The constant `1` is sharp.

**Proof.** Use the orthogonal coordinate ANOVA decomposition `f = sum_{B subset Lambda} f_B`, where `f_B` is measurable with respect to coordinates in `B` and has zero conditional mean in every coordinate `e in B`; the components are pairwise orthogonal and `Var_nu(f)=sum_{B != empty} ||f_B||_{L^2(nu)}^2`. For a cube `V_x`, integrating a component `f_B` over any coordinate `e in B cap V_x` at fixed remaining coordinates gives zero, so `P_x^nu f_B = f_B` if `B cap V_x = empty` and `P_x^nu f_B = 0` otherwise. Therefore

```
E_n^nu(f) = n^{-4} sum_{B != empty} N(B) ||f_B||^2,   N(B) = #{x : V_x cap B != empty}.
```

For every nonempty `B`, `N(B) >= N({e})` for any `e in B`, and a fixed link/site `e` lies in exactly `n^4` anchors `V_x` (one choice per coordinate among `n` shifts), so `N(B) >= n^4`. Hence each coefficient `N(B)/n^4 >= 1` and `E_n^nu(f) >= sum_{B != empty}||f_B||^2 = Var_nu(f)`. For a centered coordinate function `f(omega)=phi(omega_e)` with `E_nu phi=0`, `f` has a single ANOVA component on `{e}`, `N({e})=n^4`, and equality holds: `E_n^nu(f)=Var_nu(f)`. QED.

This covers arbitrary non-Gaussian product measures (not only Gaussian or Haar); in particular product Haar on compact groups at `beta=0`.

## 3. Bounded-density robustness (`PROVED`)

**Theorem 2 (Holley-Stroock comparison for cube resampling).** Let `nu` be a probability measure on the finite product space with `lambda_n(nu)>0`, and let `mu` be absolutely continuous with respect to `nu` with density `rho=d mu/d nu` satisfying `0 < c <= rho <= C < infinity`. Then for every real `f in L^2(mu)`:

```
E_n^mu(f) >= c E_n^nu(f),      Var_mu(f) <= C Var_nu(f),
lambda_n(mu) >= (c/C) lambda_n(nu).
```

In particular, if `nu` is a product measure then `lambda_n(mu) >= c/C = exp(-osc(log rho))`, where `osc(log rho)=log(C/c)`; if `nu` is Gaussian with covariance `mI <= Cov_nu <= MI` then `lambda_n(mu) >= (c/C)(m/M)` by the Gaussian all-chaos theorem of earlier report/351.

**Proof.** For each anchor `x`, `P_x^mu f` is `F_x`-measurable. Since `P_x^nu` is the orthogonal projection of `L^2(nu)` onto the closed subspace of `F_x`-measurable functions, for any `F_x`-measurable `Y` one has `E_nu[(f-Y)^2] >= E_nu[(f-P_x^nu f)^2]`. Applying this to `Y=P_x^mu f` and using `rho >= c`:

```
E_mu[(f-P_x^mu f)^2] = int (f-P_x^mu f)^2 rho d nu
  >= c E_nu[(f-P_x^mu f)^2] >= c E_nu[(f-P_x^nu f)^2].
```

Summing over `x` with weights `n^{-4}` gives `E_n^mu(f) >= c E_n^nu(f)`. For the variance, `Var_mu(f) = inf_a E_mu[(f-a)^2] <= E_mu[(f-E_nu f)^2] <= C E_nu[(f-E_nu f)^2] = C Var_nu(f)`. Combining,

```
E_n^mu(f) >= c E_n^nu(f) >= c lambda_n(nu) Var_nu(f) >= (c/C) lambda_n(nu) Var_mu(f). QED.
```

**Consequences.**
- Every non-Gaussian measure of finite log-density oscillation relative to a product measure has a strictly positive cube-resampling gap. In particular no bounded-density full-support non-Gaussian measure with uniformly controlled oscillation can witness `(GC*_1)`-type collapse.
- The comparison is one-sided in the right direction: the factor `c/C` is explicit and arises from the worst-case density ratio; no claim is made that `c/C` is the optimal constant for every measure (the parity-mixture family below shows the ratio can be as small as `4c/C` asymptotically when the oscillation grows, and can vanish in the zero-density limit).

## 4. Full-support identity-covariance counterexample family (`PROVED` / `COUNTEREXAMPLE`)

Let `N >= 4`, `Lambda={1,...,N}` with singleton blocks `V_i={i}` (`n=1`), and for `0 <= eps < 1` define on `{±1}^N`

```
mu_eps(x) = 2^{-N} (1 + eps chi(x)),      chi(x)=prod_{i=1}^N x_i.
```

**Proposition 3.** For every `N >= 4`, `0 <= eps < 1`:
1. `mu_eps` has full support (`min_x mu_eps(x)=2^{-N}(1-eps)>0`), mean `0`, and covariance `I_N` (all pairwise correlations vanish since `E_nu[x_i x_j chi]=0` for `N >= 4` and `i != j`).
2. Its density relative to uniform product `nu` is `rho_eps=1+eps chi`, with `c=1-eps`, `C=1+eps`, and `osc(log rho_eps)=log((1+eps)/(1-eps))`.
3. For `f(x)=x_1`, `Var_{mu_eps}(f)=1` and `E_1^{mu_eps}(f)=1-eps^2`; hence
   `E_1^{mu_eps}(f)/Var_{mu_eps}(f) = 1-eps^2 -> 0` as `eps -> 1^-`.
4. The density-bounded bound gives `1-eps^2 >= (1-eps)/(1+eps)`, with exact ratio `(1+eps)^2`; as `eps -> 1^-`, both sides tend to `0` while `osc -> infinity`.

**Proof.** Write `nu` for uniform product. For each coordinate `i`, conditional on `x_{-i}`, the two values `x_i=±1` have probabilities proportional to `1 ± eps chi(x_{-i}) x_i` after multiplying by `chi_{-i}`; more directly `mu_eps(x_i=±1 | x_{-i}) = (1 ± eps chi_{-i})/2` where `chi_{-i}=prod_{j != i} x_j`. Hence `E_{mu_eps}[x_i | x_{-i}] = eps chi_{-i}` and `Var_{mu_eps}(x_i | x_{-i}) = 1 - eps^2`. For singleton blocks `V_1={1}`, only the anchor `i=1` has `x_1` inside the block; for `i != 1`, `x_1` is exterior-measurable so its conditional variance is `0`. Therefore `E_1^{mu_eps}(x_1)=1-eps^2`. Marginals are uniform and `E x_1=0`, `Var=1`. Pairwise covariance vanishes for `N >= 4` because `x_1` and `x_i x_j` are distinct nonconstant monomials under `nu` (for `N=4`, `x_i x_j chi` is a nonconstant monomial). All remaining claims follow by substitution. QED.

**Scope of counterexample.** For `N >= 4` this is a strictly positive smooth/full-support density on a finite product space with covariance exactly `I_N` (the Gaussian condition-number ratio `m/M=1`) for which the resampling quotient tends to `0`. Thus the Gaussian all-chaos barrier cannot be extended to non-Gaussian measures by covariance bounds or by full support; the density-oscillation hypothesis of Theorem 2 is structurally necessary (the zero-density parity law of earlier report is the limit `eps -> 1`). This is an abstract model-class boundary statement, not an actual Wilson law.

## 5. Actual 4D SU(2) Wilson finite-volume corollary (`PROVED`)

**Theorem 4.** Let `mu_beta` be the actual finite-`beta_W` 4D SU(2) Wilson measure on a fixed even periodic torus `Lambda_L^4`, with plaquette action `w_beta(U)=exp(beta_W sum_p cos theta_p)`, `cos theta_p=(1/2) Re Tr U_p`, and cube side `n` with `2 <= n <= L/2` (legal geometry in particular has `L >= 2n+8`). Then for every finite `beta_W >= 0` and every real `f in L^2(mu_beta)`:

```
E_n^{mu_beta}(f) >= exp(-12 beta_W L^4) Var_{mu_beta}(f).
```

If `f` is gauge invariant, then using the product-Haar sharp constant of earlier report (valid for even `L >= 2n+4`),

```
E_n^{mu_beta}(f) >= exp(-12 beta_W L^4) (1+1/n)^2 Var_{mu_beta}(f).
```

Consequently, on every fixed legal torus, `BP(n, varpi_beta)` and `BP_loc(n, varpi_beta)` hold at every `beta_W >= 0` with the strictly positive margin

```
varpi_beta = exp(-12 beta_W L^4) (1+1/n)^2,
```

which at `beta_W=0` reduces to the exact product-Haar value `(1+1/n)^2` (`9/4` at `n=2`, `25/16` at `n=4`, `81/64` at `n=8`).

**Proof.** At `beta_W=0`, `mu_0` is product Haar. For general `beta_W`, the density of `mu_beta` relative to `mu_0` is

```
rho_beta(U) = Z(beta_W)^{-1} exp(beta_W S(U)),    S(U)=sum_p cos theta_p,
```

with `Z(beta_W)>0`. There are `P = 6 L^4` elementary plaquettes on `Lambda_L^4` (6 orientation planes at each of the `L^4` sites), and each `cos theta_p in [-1,1]`, so `-P <= S(U) <= P`. Hence `max log rho_beta - min log rho_beta = beta_W(max S - min S) <= 2 beta_W P = 12 beta_W L^4`, i.e. `rho_beta` lies between finite constants `c,C>0` with `c/C >= exp(-12 beta_W L^4)`. Apply Theorem 2 with `nu=mu_0`, whose product barrier is Theorem 1 with `lambda_n(mu_0) >= 1`; this gives the first inequality for all real `f`. For gauge-invariant `f`, earlier report Theorem 1 gives `E_n^{mu_0}(f) >= (1+1/n)^2 Var_{mu_0}(f)`, so the same comparison yields the second inequality. The BP/BP_loc statement is exactly the second inequality for gauge-invariant (respectively local gauge-invariant) `f`. QED.

**Important non-consequences.**
- `exp(-12 beta_W L^4)` is strictly positive for every finite `L, beta_W`, but tends to `0` super-exponentially as `L -> infinity` and as `beta_W -> infinity`; no uniform-in-torus constant, no tuning-independent positive-coupling margin, and no weak-coupling uniformity follows.
- Along the UV-wing sequence `beta_k=k+2`, `L_k=2^{3k/2}`, `P_k=6 L_k^4=6*2^{6k}`, the bound is `exp(-12(k+2)2^{6k})(1+1/n_k)^2`, vastly smaller than any proposed `(CD-poly-W)` correlation scale; hence Theorem 4 neither proves nor refutes actual-Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)` or `(SVG-W)`.
- Theorem 4 does show that the blanket reading "no positive actual-Wilson `BP`/`BP_loc` margin exists at any `beta_W>0` on a finite torus" is too strong: positivity on each fixed finite volume is an immediate consequence of bounded density equivalence plus the product barrier; the genuine open target is uniformity/tuning of the margin, which remains `OPEN`.

## 6. Exact checks (`checks.py` -> `checks.log`, 105 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic; run `python3 checks.py > checks.log 2>&1` from this directory (exit 0). Sections:

| Section | What is checked exactly |
|---|---|
| A | Product barrier `E_1 >= Var` on `{±1}^N` for `N=2,3,4`, uniform and biased (`p=1/3,2/5`), via exact PSD of the `2^N x 2^N` quadratic-form matrix `D-V` on all monomials; equality `E_1(x_1)=Var(x_1)` for a centered coordinate (sharp constant 1). |
| B | Parity-mixture comparison for `N=2,4`, `eps in {1/2,3/4,9/10,24/25}`: exact densities `c=1-eps`, `C=1+eps`; exact PSD checks `D_mu >= c D_nu`, `Var_mu <= C Var_nu`, and `D_mu >= (c/C) Var_mu`. |
| C | Exact `E_1(x_1)=1-eps^2`, `Var(x_1)=1`, `E_1/Var=1-eps^2`; exact `exp(-osc)=(1-eps)/(1+eps)=c/C`; ratio/bound `=(1+eps)^2`; limit values `eps=1-delta` (`delta=1/10,1/100,1/10000`) with ratio `2delta-delta^2`; full support at `eps=99/100`. |
| D | Exact 4D torus anchor counts `N(B) >= n^4` for single sites, pairs at distances, and full cube subsets on `(L,n)=(4,1),(4,2),(6,1),(6,2),(8,4)`. |
| E | Plaquette count `P=6L^4` for `L=4,6,8,16`; zero-coupling sharp constants `(1+1/n)^2`; explicit positive log-margins `-12 beta L^4 + 2 log(1+1/n)` for `beta in {1/2,1,2}` (binary64 underflow handled by exact log-margin). |

## 7. Relationship to sibling lanes and credits

- **earlier report (Chief):** independent operator-norm erratum on `beta_{n'}(g)` vs `Lambda(g)` for layered class-function models; this report uses no `beta_{n'}` quantity and no layered model in its main theorems (Theorem 1-4 are independent of the layered separator machinery).
- **earlier report (Deputy):** ledger/scope audit; our `C08-L6`/`C08-L2` labels and constants are supplied for its audit.
- **earlier report/147/146:** computation on the layered `BP_loc(1-m^4)` loop quotient, SU(2) class capacity/rate boundary `15/16`, and all-tori positive-coupling C08-L2 bridge respectively; this report does not duplicate those model-class/rate computations and makes no all-tori bridge claim.
- **Read-only seeds:** earlier report/351 Gaussian all-chaos theorem and parity boundary; earlier report sharp product-Haar `(1+1/n)^2` margin; earlier report/149 finite-volume compression floors (context only). No external material copied; all proofs and exact checks are self-contained.

**Labels.** Theorem 1 `PROVED`; Theorem 2 `PROVED`; Proposition 3 `PROVED` + `COUNTEREXAMPLE` (abstract full-support non-Gaussian family); Theorem 4 `PROVED` (actual finite-`beta` 4D SU(2) Wilson, fixed torus). Actual-Wilson UV-wing `(GC*)/(CD-poly-W)/(SVG-W)`, all-tori uniform positive-coupling `BP`/`(H1)`, `(H2)`/`(H2)_diag`, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
