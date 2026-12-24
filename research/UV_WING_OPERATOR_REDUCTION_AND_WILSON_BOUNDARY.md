# earlier report - C16-L1: exact operator reduction of `(GC*_1)`, the zero-temperature Wilson degeneration, and the precise failing lemma for the UV-wing fine/fibre witness

## Integrator card

- **Exact claims/labels.**
  1. `PROVED` (all finite probability measures): exact operator identity `lambda_n(mu) = (L^4/n^4)(1 - ||Pbar_n||_{L^2_0(mu)})`, with `Pbar_n = L^{-4} sum_x P_x`; hence along the UV-wing sequence `(GC*_1) <=> ||Pbar_k||_{L^2_0(mu_k)} = 1 - o(n_0^4 2^{-2k})`. Bounded mean-zero witnesses suffice.
  2. `PROVED` (sharpening of the Gaussian seed theorem): for centered Gaussian `mu = N(0,C)`, `C > 0`, `||Pbar_n||_{L^2_0} = ||Pbar_n|_{H_1}||`, so `lambda_n` is attained on linear statistics and equals the explicit finite generalized eigenvalue `min_{a != 0} (1/n^4) sum_x a_{V_x}^T K_{V_x} a_{V_x} / (a^T C a)`, `K_V = ((C^{-1})_{VV})^{-1}`. The `m/M` lower bound of earlier report/351 is recovered and is sharp as a dimension-uniform spectral bound.
  3. `PROVED` + `PROVED-CONDITIONAL` (actual 4D SU(2) Wilson, finite torus, scope explicitly fixed-torus): for every `beta in [0,infinity)` and `1 <= n <= L`, `lambda_n(mu_{L,beta}) > 0` (`lambda_L = 1`, `PROVED`). As `beta -> infinity` along any sequence with weak limit `nu`, `nu` is supported on flat connections, `E_n^{mu_beta}(f) -> 0` for every bounded continuous gauge-invariant `f` and every `1 <= n < L`, and `limsup lambda_n(mu_{L,beta}) <= lambda_n(nu)`; hence `lambda_n(mu_{L,beta}) -> 0` (`PROVED-CONDITIONAL`) on the explicit non-concentration condition `(ND_flat)` that `nu` is not supported in a single gauge class. Whether `(ND_flat)` holds on fixed tori is left `OPEN`. This is **not** a UV-wing statement.
  4. `PROVED` quantitative gate audit along the UV wing: the bounded-density gate of earlier report gives only `lambda_{n_k}(mu_k) >= a/b >= exp(-12(k+2)2^{6k})`, with matching upper `a/b <= exp(-6(k+2)2^{6k})`; it is vacuous and cannot certify any positive constant or the operator rate `n_0^4 2^{-2k}`.
  5. `OPEN` (`C16-L1` actual-Wilson UV-wing content): the precise failing lemma is isolated in §6 and has three equivalent forms (witness / operator rate / covariance lower bound), none proved in the corpus. No actual 4D SU(2) Wilson proof or counterexample for `(GC*_1)` along the UV wing is claimed.
  6. `VERIFIED` (inherited-claim audit, exact arithmetic in `checks.py`): UV-wing legality and `delta_k` identity; Lemma 1.1 equivalence; earlier report/earlier report Gaussian probability ratios `N/(3N-2)` and `N/(2N-1)`; parity and degenerate-Gaussian boundaries; earlier report smooth isotropic family and exact ratios; earlier report proof and parity boundary. No new erratum in a seed theorem. One quantitative note: the earlier report constant `a/b` is not sharp on tilted parity (`lambda_1 = (3 - sqrt(1+8 eps^2))/2` versus `(1-eps)/(1+eps)`), recorded for the barrier lane, not an error.
- **Scope:** (1) arbitrary finite measures on finite/countable product spaces (for (1) also compact groups); (2) centered nondegenerate Gaussians on finitely many coordinates; (3) actual 4D SU(2) Wilson on a fixed finite torus, all `beta`, plus its zero-temperature limit; (4) actual Wilson along the UV wing `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0` - only gates and the open failing lemma; (5) exact finite audits of seed constants. Model/testbed results are not presented as UV-wing Wilson theorems.
- **Constants:** `Pbar_n = L^{-4} sum_x P_x`; `lambda_n = (L^4/n^4)(1 - ||Pbar_n||_{L^2_0})`; UV-wing `L_k^4/n_k^4 = 2^{2k}/n_0^4`; Wilson `#plaquettes = 6L^4`, action `S in [0,12L^4]`, achieved `S = 6L^4` (constant links `i,j,k,1`), so `a/b = exp(-beta S_max) in [exp(-12 beta L^4), exp(-6 beta L^4)]`; `c_G = 11/(3 pi^2)`, slope `1 - (3/2)c_G log 2 = 0.613732289750...`; tilted parity `lambda_1 = (3 - sqrt(1+8 eps^2))/2`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, 59 PASS / 0 FAIL, exit 0).
- **One-line public summary:** An exact operator identity reduces the UV-wing witness condition `(GC*_1)` to `||Pbar_k|| = 1 - o(2^{-2k})`, Gaussian fields attain their resampling constant on linear statistics, actual Wilson constants are positive at finite temperature and obey an exact flat-limit semicontinuity as temperature goes to zero, and the bounded-density gate is quantitatively vacuous; the surviving UV-wing lemma is isolated precisely.
- **Opening exploited:** earlier report/earlier report Gaussian all-chaos barrier and sharpness; earlier report smooth isotropic counterexample; earlier report bounded-density barrier; inherited C21 / earlier report / earlier report `(GC*_1)` reduction and flat-connection mechanism (quoted v7 Prop. 132(iv)).
- **Ledger item moved:** `C16-L1` (direct proof/breach). Status change: `OPEN` -> `OPEN` for the actual-Wilson UV-wing witness, but the target is now reduced to an exact operator-rate statement with an attained-variational characterization, two actual-Wilson sharp boundary facts are proved, the density/Gaussian gates are shown insufficient with exact constants, and the precise failing lemma is named in §6. No a candidate result/Clay claim.

---

## 0. What this report does and does not claim

The campaign target `C16-L1` asks for an actual-Wilson non-Gaussian gauge-invariant fine/fibre covariance witness with `E_n/Var -> 0`, or a sharp no-go for a natural class. The genuine UV-wing question remains open: I do **not** prove `(GC*_1)` and I do **not** prove its negation for actual Wilson along the UV-wing sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`. What is delivered is:

1. an exact, assumption-free operator reformulation of the quantity being sought (§2);
2. a sharpening of the inherited Gaussian theorem from inequality to equality with an explicit optimizer (§3);
3. two exact statements about actual 4D SU(2) Wilson on finite tori that bound what any proof can use: strict positivity at finite `beta`, and an exact flat-limit semicontinuity as `beta -> infinity` which reduces the zero-temperature degeneration to an explicit non-concentration condition on the flat limit measure (§4);
4. exact evaluations showing why the available inherited gates cannot reach the UV wing (§5), and
5. the precise failing lemma in equivalent witness/operator/covariance forms (§6), plus an audit of every inherited claim used (§7).

All exact computations are in `checks.py` (`checks.log`: 59 PASS / 0 FAIL). Labels follow the campaign standard: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 1. Pinned setting and the inherited chain

Let `Lambda_L = (Z/LZ)^4` (`L^4` sites), `E_L` its `4L^4` oriented links, `G = SU(2)`, and

    S(U) = sum_{p} (1 - (1/2) Re Tr U_p),     dmu_{L,beta}(U) = Z_{L,beta}^{-1} e^{-beta S(U)} dU_Haar.

For an integer `1 <= n <= L` and an anchor `x in Lambda_L`, let `V_x` be the set of links of the side-`n` cube anchored at `x` (the standard straight cube family: each link lies in exactly `n^4` of the `L^4` sets `V_x`, and `union_x V_x = E_L`). Let `P_x f = E_mu[f | F_{V_x^c}]`, where `F_{V_x^c} = sigma(U_e : e notin V_x)`, and define for real gauge-invariant `f in L^2(mu)`

    E_n(f) = n^{-4} sum_{x in Lambda_L} E_mu[(f - P_x f)^2] = n^{-4} sum_x E_mu[Var_mu(f | F_{V_x^c})],
    lambda_n(mu) = inf_{f bounded, gauge-invariant, nonconstant} E_n(f) / Var_mu(f).

Here `E'_n` of the inherited C21/earlier report/earlier report notation is the same `E_n`, and `(GC*_1)` is the statement that along the explicit sequence

    k even,  beta_k = k+2,  L_{0,k} = 2^{k/2},  L_k = 2^k L_{0,k} = 2^{3k/2},  n_k = 2^k n_0  (n_0 >= 2 fixed),

there exist bounded real gauge-invariant `f_k` on `Lambda_{L_k}` with `E_{n_k}(f_k)/Var_{mu_k}(f_k) -> 0`, `mu_k = mu_{L_k,beta_k}`. By quoted Lemma 1.1 of `research/UV_H2_NOGO.md` (rechecked, §7) this is equivalent to `(BP-fail_1)`: for every fixed `varpi > 0`, `BP(n_k, varpi)` fails for all sufficiently large even `k`. The inherited arithmetic is verified in `checks.log` §0 (`k = 12, 16, 20, 40`): `L_{0,k}` even, `2n_0+4 <= L_{0,k}`, `log L_{0,k} <= 2^k/(17k)`, `3n_k-2 <= d_k <= L_k/4`, and `delta_k = beta_k - c_G log L_k = 2 + (1 - (3/2)c_G log 2) k`, `c_G = 11/(3 pi^2)`, slope `0.613732289750...`.

---

## 2. Theorem 1 (exact operator reduction; `PROVED`)

**Theorem 1.** Let `mu` be a probability measure on a measurable space, let `{V_x}` be any finite family of `M` coordinate blocks with `n^4` the normalizing weight, and let `P_x = E_mu[. | F_{V_x^c}]`. Put `Pbar_n = M^{-1} sum_x P_x` (for the torus family `M = L^4`). Then for every real `f in L^2(mu)`,

    E_n(f) = (M/n^4) ( <f,f>_mu - <f, Pbar_n f>_mu ),                  (2.1)

    lambda_n(mu) = (M/n^4) (1 - ||Pbar_n||_{L^2_0(mu)}),                 (2.2)

where `L^2_0(mu) = {f in L^2(mu) : E_mu f = 0}` and `||.||` is the operator norm. On the torus, `M = L^4` and `lambda_n(mu) = (L^4/n^4)(1 - ||Pbar_n||_{L^2_0})`. Infima over bounded gauge-invariant `f` and over `L^2_0(mu)` coincide.

**Proof.** Each `P_x` is the orthogonal projection in `L^2(mu)` onto the closed subspace `L^2(F_{V_x^c})`. Hence `E_mu[(f-P_x f)^2] = ||f||^2 - ||P_x f||^2 = <f, (I-P_x)f>` because `P_x^2 = P_x = P_x^*`. Averaging over `x`:

    E_n(f) = n^{-4} sum_x <f, (I-P_x)f> = n^{-4} (M ||f||^2 - sum_x <f,P_x f>) = (M/n^4)(||f||^2 - <f, Pbar_n f>).

`Pbar_n` is a self-adjoint contraction (a convex combination of orthogonal projections), and `Pbar_n 1 = 1`; therefore `Pbar_n` leaves `L^2_0` invariant and `0 <= 1 - ||Pbar_n||_{L^2_0} <= 1`. Dividing (2.1) by `||f||^2` for `f in L^2_0` and taking the infimum gives (2.2). Bounded mean-zero functions are dense in `L^2_0` in the graph norm of the bounded operator `I-Pbar_n`, and centering removes the mean, so the infimum may be taken over bounded gauge-invariant `f`. `square`

**Corollary 2.1 (UV-wing rate form; `PROVED`).** Along the UV-wing sequence, `L_k^4/n_k^4 = 2^{2k}/n_0^4` exactly (`checks.log` §0). Hence

    (GC*_1)  <=>  ||Pbar_k||_{L^2_0(mu_k)} = 1 - o(n_0^4 2^{-2k}).       (2.3)

Equivalently, there exist bounded mean-zero gauge-invariant `f_k` with

    <f_k, Pbar_k f_k>_mu_k >= (1 - o(n_0^4 2^{-2k})) ||f_k||^2.          (2.4)

*Proof.* `lambda_{n_k}(mu_k) = (2^{2k}/n_0^4)(1 - ||Pbar_k||)` by (2.2); `lambda_{n_k} -> 0` iff `1 - ||Pbar_k|| = o(n_0^4 2^{-2k})`. The variational form (2.4) is the definition of the norm on `L^2_0`. `square`

**Interpretation and strength of (2.3).** `(GC*_1)` is *not* merely the existence of observables with small conditional variance: because `M/n^4 = L^4/n^4 -> infinity` (here `2^{2k}/n_0^4`), the averaged conditional expectation `Pbar_k` must approach the identity on mean-zero functions at the super-exponential rate `1 - o(2^{-2k})`. Equivalently, almost every cube complement must almost determine `f_k`, with an error smaller than the cube-volume fraction `n_k^4/L_k^4 = n_0^4 2^{-2k}`. This is why local observables, whose ratios are `O(1)`, and torus averages, whose ratios are `~L_k^4/n_k^4`, are both natural extremal failures. The exact identity (2.2) holds for every measure and makes no independence or Gaussianity assumption.

**Lemma 2.2 (universal elementary facts; `PROVED`).**
(a) `lambda_L(mu) = 1` for every probability measure `mu`: for `n = L` every `V_x` is the full link set, `F_{V_x^c}` is trivial, `P_x f = E_mu f`, `E_L(f) = Var_mu(f)`.
(b) If `mu << Haar` on the compact group `G^{E_L}` with a strictly positive density, then `lambda_n(mu) > 0` for every `1 <= n <= L`.
(c) If `mu` is a centered nondegenerate Gaussian, `lambda_n(mu) > 0` and the infimum is attained on a linear statistic.

*Proof.* (a) is immediate. (b) By (2.2), `lambda_n(mu) = 0` iff there exists nonconstant `f in L^2_0(mu)` with `P_x f = f` for all `x`; since `mu` and `Haar` have the same null sets, `f in L^2(Haar)` and `f = E[f | F_{V_x^c}]` for every `x`. Expand `f` in the Peter-Weyl basis of `L^2(G^{E_L})`. Being measurable with respect to `F_{V_x^c}` means `f` is invariant under all pointwise changes of the links in `V_x`; a character `chi_alpha` with nontrivial dependence on `V_x` therefore has coefficient zero. Since the family covers `E_L` (`union_x V_x = E_L`), only the trivial character survives, so `f` is constant. (c) is Theorem 2 below. `square`

Note (b) is qualitative: it gives no `beta`-uniform positive constant; Theorem 3 shows that any such uniform constant would need quantitative control of the flat limit measure as `beta -> infinity` on a fixed torus.

---

## 3. Theorem 2: Gaussian sharpening - the infimum is linear (`PROVED`)

**Theorem 2.** Let `X = (X_i)_{i in Lambda_L}` be a centered Gaussian vector with covariance `C > 0`, let `mu = N(0,C)`, and let `P_x = E_mu[. | X_{V_x^c}]`. Let `H = span{X_i}` be the first Wiener chaos, with `T_x = P_x|_H` and `Tbar = L^{-4} sum_x T_x`. Then

    ||Pbar_n||_{L^2_0(mu)} = ||Tbar||_H,                                 (3.1)

and therefore

    lambda_n(mu) = (1/n^4) min_{a in R^N \ {0}} sum_x a_{V_x}^T K_{V_x} a_{V_x} / (a^T C a),     K_V = ((C^{-1})_{VV})^{-1}.   (3.2)

In particular the infimum in `lambda_n` is attained on a linear (first-chaos) statistic and `lambda_n(mu) > 0`.

**Proof.** The Wiener chaos decomposition `L^2(mu) = direct sum_{d>=0} Sym^d H` is orthogonal, `P_x` preserves each summand and acts there as `T_x^{tensor d}` (with `T_x^{tensor 0} = id` on constants), and `P_x` on `Sym^1 H = H` equals `T_x`. Since `P_x` is an orthogonal projection in `L^2(mu)`, `T_x` is an orthogonal projection in the `L^2(mu)` inner product on `H` (`<X_i,X_j>_mu = C_{ij}`). For a unit vector `h in Sym^d H`, `d >= 1`, let `rho_1 = Tr_{2..d} |h><h|` be its one-body reduced density matrix (`rho_1 >= 0`, `Tr rho_1 = ||h||^2 = 1`). By earlier report's tensor inequality `T_x^{tensor d} <= T_x tensor I^{tensor(d-1)}` (valid because `0 <= T_x^{tensor(d-1)} <= I` and the factors commute),

    <h, T_x^{tensor d} h> <= Tr(T_x rho_1).                            (3.3)

Averaging over `x` gives `<h, Pbar_n h> <= Tr(Tbar rho_1) <= ||Tbar||_H Tr rho_1 = ||Tbar||_H`. Taking the supremum over unit `h in Sym^d H` gives `||Pbar_n|_{Sym^d H}|| <= ||Tbar||_H` for every `d >= 1`; the constants contribute `Pbar_n 1 = 1` on `Sym^0`. On `L^2_0 = (Sym^0)^perp = closure(direct sum_{d>=1} Sym^d H)` we obtain `||Pbar_n||_{L^2_0} <= ||Tbar||_H`, while `Sym^1 H ⊂ L^2_0` gives the reverse inequality. Hence (3.1). Finally, for `h = sum_i a_i X_i` (which automatically has mean zero), `E_n(h) = E_mu Var(a·X | X_{V_x^c})` averaged `= n^{-4} sum_x a_{V_x}^T Cov(X_V | X_{V^c}) a_{V_x}` and `Cov(X_V | X_{V^c}) = ((C^{-1})_{VV})^{-1} = K_V` by the Schur-complement identity; dividing by `Var(h) = a^T C a` and using (2.2)/(3.1) gives (3.2). Positivity follows from `ker Tbar = 0`: if `T_x(a·X) = a·X` for all `x`, then `a` is supported on `intersection_x V_x^c = empty` because every coordinate lies in some cube (`n >= 1`). `square`

**Consequences for C16-L1.**
1. The earlier report/earlier report Gaussian theorem is now an *equality*: the all-chaos lower bound `E_n(f) >= (m/M) Var(f)` for `mI <= C <= MI` is a two-line corollary of (3.2): `K_V >= m I_V` (since `(C^{-1})_{VV} <= m^{-1} I`) and `a^T C a <= M ||a||^2`, so `lambda_n >= (1/n^4) m sum_x ||a_{V_x}||^2 / (M ||a||^2) = m/M` because each site lies in exactly `n^4` cubes. The equality (3.2) also shows that the spectral bound `m/M` can be strictly below the truth in a given model, and reduces any Gaussian-model query to one finite symmetric generalized eigenvalue problem.
2. No Gaussian model with uniformly bounded condition number `M_k/m_k >= c_0 > 0` can satisfy (2.3), since then `lambda_{n_k} >= c_0`; a Gaussian witness requires `M_k/m_k -> infinity` (as in the massless free Maxwell  where `M/m ~ L^2`), consistent with the inherited reading.
3. Exact sanity checks (`checks.log` §2): for `C = [[2,1],[1,2]]` (`m=1, M=3, m/M=1/3`), linear ratios are `3/4` (`X_0`), `1/2` (`X_0+X_1`, the minimum among linear forms), `3/2` (`X_0-X_1`), and the quadratic Wick statistic `:X_0X_1:` has `Var = 5`, `E_1 = 6`, ratio `6/5`, as quoted in earlier report. The sharpness tables `N/(3N-2)` (`N=4,8,16,32,1024`, earlier report normalization `m=1,M=3`) and `N/(2N-1)` with excess `1/[2(2N-1)]` over `1/2` (`N=4,16,64,256`, earlier report normalization `m=1,M=2`) are exact (`checks.log` §2).

---

## 4. Theorem 3: actual 4D SU(2) Wilson at finite temperature and its flat limit (`PROVED` / `PROVED-CONDITIONAL`, fixed torus)

**Theorem 3.** Let `mu_{L,beta}` be the actual SU(2) Wilson measure on the 4D torus `Lambda_L`.
(i) (`PROVED`) For every `beta in [0, infinity)` and every `1 <= n <= L`, `lambda_n(mu_{L,beta}) > 0`; `lambda_L(mu_{L,beta}) = 1`.
(ii) (`PROVED`) Let `beta_j -> infinity` and let `nu` be any weak limit point of `mu_{L,beta_j}`. Then `nu` is supported on the compact flat-connection set `M = {U : U_p = I for every plaquette p}`, and for every `1 <= n < L` and every bounded continuous gauge-invariant `f`,

    E_n^{mu_{L,beta_j}}(f) -> 0,        E_n^nu(f) = 0,        limsup_j lambda_n(mu_{L,beta_j}) <= lambda_n(nu).     (4.1)

In particular, if `Var_nu(f) > 0` for some continuous gauge-invariant `f`, then `lambda_n(mu_{L,beta_j}) -> 0`.
(iii) (`PROVED-CONDITIONAL` on `(ND_flat)`) If the limit measure `nu` is not supported in a single gauge-equivalence class (equivalently, some continuous gauge-invariant `f` has `Var_nu(f) > 0`), then for every fixed even `L >= 2` and every `1 <= n < L`,

    lim_{beta -> infinity} lambda_n(mu_{L,beta}) = 0.                   (4.2)

Whether `(ND_flat)` holds for actual Wilson on fixed tori is left `OPEN` (§4 remarks). Theorem 3 is a fixed-torus statement, not a UV-wing statement.

**Proof.** (i) For `beta < infinity`, `mu_{L,beta}` has a strictly positive continuous density `Z^{-1} e^{-beta S(U)}` with respect to Haar on `G^{E_L}` (a connected compact group), so Lemma 2.2(b) gives `lambda_n > 0`; `lambda_L = 1` is Lemma 2.2(a).

(ii) *Support on `M`.* `S >= 0` is continuous and `S^{-1}(0) = M`. For `delta > 0`, `mu_{L,beta}(S >= delta) <= e^{-beta delta}/Z_{L,beta}` and `Z_{L,beta} >= e^{-beta delta} Haar(S < delta)` for small `delta` (the set `{S < delta}` has positive Haar measure), so `mu_{L,beta}(S >= delta) -> 0`; hence every weak limit `nu` is supported on `M`.

*Claim A (flat connections are determined by every cube exterior).* Fix `1 <= n < L` and an anchor `x`. The complement `T^4 \ V_x` contains a straight winding loop in every coordinate direction: along direction `e_0`, a straight loop at transverse position `y in (Z/LZ)^3` misses the cube whenever `y` is not in the `n`-cube projection of `V_x`, and there are `L^3 - n^3 > 0` such positions (`checks.log` §5: exact counts for `L=4,6,8`, `n=1,2,3`, and a brute-force `L=4,n=2` count `56`). The same holds for `e_1, e_2, e_3`. For a flat connection, parallel transport along a closed loop depends only on its homotopy class in `pi_1(T^4) = Z^4`; the four straight loops and connecting paths in the connected complement therefore determine the four commuting holonomies, hence the gauge-equivalence class of the flat connection. Consequently, for every continuous gauge-invariant `f` on `G^{E_L}`, `f = P_x^nu f` `nu`-a.e. for every anchor `x`, and `E_n^nu(f) = 0` for `1 <= n < L`. The same measurability holds for every bounded continuous gauge-invariant `f`.

*Claim B (upper semicontinuity).* For a fixed bounded continuous function `f` and a cube `V_x`,

    E_mu[Var_mu(f | F_{V_x^c})] = inf_{g in L^2(F_{V_x^c})} E_mu[(f-g)^2] = inf_{g in C(F_{V_x^c})} E_mu[(f-g)^2],

the last equality because continuous cylinder functions are dense in every `L^2(F_{V_x^c})`. For each fixed continuous `g`, `mu |-> E_mu[(f-g)^2]` is continuous under weak convergence; an infimum of continuous functions is upper semicontinuous. Therefore `mu |-> E_n^mu(f)` is upper semicontinuous, `E_n^nu(f) = 0` by Claim A, and along any sequence `beta_j -> infinity` whose law converges weakly to `nu`,

    limsup_j E_n^{mu_{L,beta_j}}(f) <= E_n^nu(f) = 0.

Since `E_n >= 0` this gives `E_n^{mu_{L,beta_j}}(f) -> 0`; since `Var_{mu_{L,beta_j}}(f) -> Var_nu(f)` (bounded continuous `f`), `limsup_j lambda_n(mu_{L,beta_j}) <= limsup_j E_n^{mu_{L,beta_j}}(f)/Var_{mu_{L,beta_j}}(f) <= 0` whenever `Var_nu(f) > 0`. This proves (4.1).

(iii) If `nu` is not supported in a single gauge class, there is a continuous gauge-invariant `f` nonconstant on `supp(nu)` (gauge classes separate points of `G^{E_L}/G` because `G^{E_L}` is a normal space and the orbit quotient is compact Hausdorff), so `Var_nu(f) > 0` and the last part of (ii) applies along every weak-convergent subsequence. Compactness of `G^{E_L}` gives (4.2). `square`

**Remarks.** (1) Theorem 3 is a *fixed-torus* statement: `L` is held fixed while `beta -> infinity`. On the UV wing `beta_k = k+2` grows only logarithmically in `L_k = 2^{3k/2}` (`beta_k = (4/(3 log 2)) log L_k + O(1)`), so Theorem 3 neither proves nor refutes `(GC*_1)`. It does show that no `beta`-uniform finite-torus lower bound on `lambda_n` can exist, and it reduces the zero-temperature degeneration to the explicit question `(ND_flat)` about the limit measure on flat connections. (2) `(ND_flat)` is a genuine open point, not a formality: the flat locus `M` is singular at central holonomies, and a tubular Laplace expansion away from the singular locus gives a strictly positive density on the smooth flat moduli but does not by itself control the singular locus. For the one-plaquette two-link SU(2) model (`L=1`, two links, action `1 - (1/2)Re Tr [U,V] = 2 sin^2(theta) sin^2(phi) sin^2(gamma)`), the exact Haar marginal of one link angle is `P(theta) ∝ sin^2(theta) I(theta)` with `I(theta) = ∫ sin^2(phi) dphi ∫ sin(gamma) dgamma exp(-2 beta sin^2(theta) sin^2(phi) sin^2(gamma))`; for fixed `theta in (0,pi)`, small-`gamma` Laplace integration gives `I(theta) ≍ 1/(beta sin^2(theta))`, so `P(theta)` has asymptotically constant density in `theta` (not concentrated at `theta = 0`), consistent with `(ND_flat)`. This is an illustrative model, not a Wilson proof. (3) At `beta = 0` the Wilson measure is product Haar and Lemma 2.2 / the product ANOVA theorem give `lambda_n = 1` for all `n`; under `(ND_flat)` the function `beta |-> lambda_n(mu_{L,beta})` drops from `1` at `beta = 0` to `0` as `beta -> infinity` for every fixed `n < L`. (4) The discrete analogue of the semicontinuity mechanism is visible in the tilted-parity family `rho_eps = 1 + eps x_1 x_2 x_3` on `{+-1}^3`, where `lambda_1 = (3 - sqrt(1+8 eps^2))/2 -> 0` as `eps -> 1` while `E_1(x_1) = 1 - eps^2 -> 0` and `Var(x_1) = 1` (`checks.log` §1); not a Wilson input.

---

## 5. Why the available gates cannot reach the UV wing (exact constants)

### 5.1 Bounded-density-ratio gate (earlier report): quantitatively vacuous

earlier report Theorem 1.1 (`PROVED`, proof rechecked in §7) states: if `mu << nu` with `0 < a <= dmu/dnu <= b < infinity` and `nu` is a product probability measure, then `lambda_n(mu) >= a/b` (with the same proof for any reference measure with constant `c`, giving `c a/b`).

For actual Wilson on `Lambda_L` and Haar `nu`, `rho(U) = Z^{-1} e^{-beta S(U)}`. Here `S` is a sum over `6L^4` plaquettes, each term `1 - (1/2)Re Tr U_p in [0,2]` (`checks.log` §4 verifies `#plaquettes = 6L^4` for `L = 2,4,8`). Hence `0 <= S <= 12 L^4`, so `S_max >= 0` and the exact density ratio is

    a/b = (min rho)/(max rho) = exp(-beta S_max).

The constant-link configuration `U_0 = i sigma_1` (all direction-0 links), `U_1 = i sigma_2`, `U_2 = i sigma_3`, `U_3 = I` is verified by exact quaternion multiplication in `checks.log` §4: its three anticommuting direction pairs `(0,1), (0,2), (1,2)` give `U_p = -I` and term `2`, the three pairs involving direction `3` give `U_p = I` and term `0`, so `S = 6 L^4`. Therefore

    6 L^4 <= S_max <= 12 L^4,       exp(-12 beta L^4) <= a/b <= exp(-6 beta L^4).    (5.1)

Along the UV wing (`beta_k = k+2`, `L_k = 2^{3k/2}`, `n_0 = 2`):

    lambda_{n_k}(mu_k) >= a_k/b_k >= exp(-12(k+2) 2^{6k}),

while the operator rate (2.3) requires the *failure* of the lower bound at scale `n_0^4 2^{-2k}`; the two exponents compare as `12(k+2)2^{6k}` versus `2k log 2` (at `k=12`: `7.93e23` versus `16.64`; at `k=16`: `1.71e31` versus `22.18`; at `k=20`: `3.51e38` versus `27.73`; `checks.log` §4). The density gate is valid but exponentially vacuous: it cannot certify any `k`-independent positive constant, let alone `(2.3)`, and it is compatible with `lambda_{n_k}(mu_k) -> 0` at super-exponential speed.

### 5.2 Gaussian gate: not applicable to Wilson; free-Maxwell  only semiclassical

Actual Wilson is non-Gaussian, so Theorem 2 / the earlier report/351 theorem do not apply. For the free Gaussian Maxwell  the covariance condition number grows like `L_k^2`, so `m_k/M_k ~ c L_k^{-2} -> 0` and the Gaussian theorem gives no uniform positive lower bound (it only gives the decaying bound `c L_k^{-2}`), leaving `(GC*_1)` possible, nonconstructively in the corpus. Theorem 2 reduces the 's exact constant to the explicit finite eigenvalue problem (3.2), with no `m/M` loss; solving it along the UV wing is a computation-lane task, not needed for the present proof-theoretic verdict.

### 5.3 Coarse-block BP gate (Cor. 166): wrong scale and wrong algebra

Quoted Cor. 166 gives `BP_{mu^c}(n_0, 1/2)` for the straight-path blocked law at block side `b = 2^k` on `Lambda_{L_{0,k}}` (and, by translation invariance, for every shifted block origin). It controls only observables measurable with respect to the coarse-block sigma-algebra: for `f = F o c_s`, `Var(f | F^{coarse}_{Q_y^c}) = Var(F | F^{coarse}_{Q_y^c})` and `E^c_{n_0}(F) >= (1/2) Var(F)`. It gives no lower bound on `E_{n_k}(f)` for a function `f` with nontrivial dependence on the fibre variables inside blocks (the fine links not seen by the coarse map), which is exactly where a `(GC*_1)` witness must live. The inherited shifted-origin no-go (`research/UV_NOGO_PROOF.md` §2, `research/earlier report.md` §3) rules out averaged straight winding loops with sharp bounds `Var <= 32/L_{0,k}^2` and `Var <= 16/L_{0,k}`, and torus averages of fixed-support coarse observables (`E^c_n <= M^2(n+m-1)^8/(n^4 L_0^4)`); those are class-specific obstructions, not a fine/fibre lower bound. See §6 for the exact missing implication.

---

## 6. The precise failing lemma for C16-L1

**Failing Lemma (UV-wing determination lemma, `OPEN`).** For `mu_k = mu_{L_k,beta_k}` with `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0` (`n_0 >= 2`), the following statements are equivalent and none is proved:

- **(W) Witness form.** There exist bounded real gauge-invariant `f_k` on `Lambda_{L_k}` and `eps_k -> 0` with `E_{n_k}(f_k) <= eps_k Var_{mu_k}(f_k)`.
- **(O) Operator-rate form.** `||Pbar_k||_{L^2_0(mu_k)} = 1 - o(n_0^4 2^{-2k})` (equivalently (2.4)).
- **(C) Covariance form.** There are a fixed bounded local real gauge-invariant `O` (e.g. `O_p = 1 - (1/2) Re Tr U_p`), an infinite even subsequence `k_m -> infinity`, and mesoscopic `r_m` with `3 n_{k_m} - 2 <= r_m <= L_{k_m}/4`, `r_m/n_{k_m} -> infinity`, such that `|Cov_{mu_{k_m}}(O_0, O_{r_m e_0})| >= c_m > 0` with `log(1/c_m) + log(1+r_m) = o(r_m/n_{k_m})`.

*Equivalence.* `(W) <=> (O)` is Corollary 2.1 (exact, unconditional). `(C) => (W)` is the quoted Theorem 64 / Cor. 166 reduction (`research/UV_NOGO_PROOF.md`, `research/UV_H2_NOGO.md` §1): a covariance lower bound forces `BP(n_k, varpi)` failure for every fixed `varpi > 0`, and Lemma 1.1's diagonal argument produces a bounded witness sequence with ratio `< 1/j(k) -> 0`. The reverse implication `(W) => (C)` is not asserted.

**Status of each direction.**
- `(W)` is not proved for actual Wilson: no explicit `f_k` with ratio `-> 0` exists in the corpus. The natural candidates are excluded or uncontrolled: averaged straight winding loops have `Var` too small (`O(2^{-k})`, `O(2^{-k/2})`, `research/UV_NOGO_PROOF.md` §2); torus averages of fixed-support coarse observables have ratio `~ L_0^4` (earlier report Lemma 3.1); single local fine observables have ratio `O(1)` (their support is contained in `n_k^4` anchors); local products in an ordered phase can decay only via a boundary-condition mechanism, which for Wilson at weak coupling would require the open mass-gap/clustering control. The remark after `research/UV_NOGO_PROOF.md` §4 states the same surviving target: a renormalized nonlocal composite of local plaquettes or a fine-scale field-strength mode with its contact part removed.
- `(W)` is not refuted: the only exact gauge-invariant counterexample in the corpus (quoted v7 Prop. 132(iv); `research/H2_REDTEAM.md` §3.4) is a *non-Wilson* positive-density measure with a coherent hidden flat holonomy on non-path links; its ratio bound `<= (64/49) n'^2/(bL)^2` along the UV-wing choice `b=2^k`, `L=2^{k/2}`, `n'=n_k` decays like `2^{-k}`, showing the phenomenon is logically possible for gauge-invariant measures on the same tori. Conversely earlier report's smooth isotropic Gaussian mixture shows covariance condition number `1` does not prevent `lambda_1 -> 0` at fixed `n = 1`. Neither counterexample is a Wilson measure.
- `(C)` is not proved: it is exactly `(CD-subexp-subseq-W)` of `research/earlier report.md` §6, `OPEN`.

**Where the inherited proof chain fails precisely.** The shortest attempted chain is

    Cor. 166 (coarse BP at block scale b = 2^k, cube n_0)
      --[missing vertical/fibre transfer]-->
    lower bound on E_{n_k}(f) for f with fibre dependence, or upper bound on Var of an observable determined by fine cube exteriors
      ==> (W).

The missing arrow is not a formality: Cor. 166 constrains only the coarse-block algebra `A_b = sigma(c_s)`. For `f in A_b`, the fine and coarse conditional expectations agree on coarse cubes, but the normalization `n_k^{-4} = b^{-4} n_0^{-4}` over all `L_k^4 = b^4 L_0^4` fine anchors means the coarse BP bound supplies at best information about the `L_0^4` aligned anchors; the remaining `(b^4-1)L_0^4` shifted anchors and the fibre component `f - E[f|A_b]` are uncontrolled. The tight statement the chain needs is a **uniform fibre Poincaré/exterior-variance lower bound** `E_{n_k}(f) >= c Var(f)` for functions with `E[f|A_b^s] = 0`, simultaneously for every shifted block origin `s`, with `c` uniform along the wing - this is precisely the vertical/fibre margin of the block-averaging split inequality (`(H2)`-type fibre input) whose Wilson proof is `OPEN`. The exact quantitative alternatives are `(W)`, `(O)`, and `(C)` above; all inherited inputs (Gaussian barrier, density barrier, coarse BP, positivity, flat-limit semicontinuity of Theorem 3, non-Wilson counterexamples) are consistent with either truth value.

---

## 7. Audit of inherited claims

All checks are exact `Fraction`/quaternion/Decimal arithmetic unless noted; log in `checks.log` (59 PASS / 0 FAIL).

| Inherited claim | Source | Verdict and evidence |
|---|---|---|
| UV-wing legality, `delta_k = 2 + slope*k`, `c_G = 11/(3 pi^2)`, slope `0.613732289750...`; `d_k` range | `GC_STAR_PROOF` (earlier report), `UV_H2_NOGO` | `VERIFIED` at `k=12,16,20,40` to `<1e-50`; `L_k^4/n_k^4 = 2^{2k}/n_0^4` exact (`checks.log` §0) |
| `(GC*_1) <=> (BP-fail_1)` diagonal argument | `UV_H2_NOGO` Lemma 1.1 | proof rechecked, no gap; quantifiers over even `k` and `K_j` correct |
| Gaussian all-chaos barrier `E_n(f) >= (m/M) Var(f)` for `mI <= C <= MI` | earlier report §1, earlier report Thm. 2.1 | proof rechecked: tensor inequality `T^{tensor d} <= T tensor I^{tensor(d-1)}` with `rho_1`, chaos decomposition; 20 random rational rank-one projections and `d=3` verified (`checks.log` §6); **sharpened to equality (3.2) here** |
| Sharpness `N/(3N-2)` (`m=1,M=3`) and `N/(2N-1)`, excess `1/[2(2N-1)]` (`m=1,M=2`) | earlier report §0/§2, earlier report §2.3 | exact Fractions at `N=4,8,16,32,1024` and `N=4,16,64,256`; both correct in their own normalizations |
| Two-site Gaussian ratios: `X_0: 3/4`, `X_0+X_1: 1/2`, `:X_0X_1:: 6/5` (`C=[[2,1],[1,2]]`) | earlier report §2.3(iii) / §4 | exact (`checks.log` §2); `X_0-X_1` is `3/2` (not previously listed) |
| Parity boundaries (`N=3` and `N=4,6` even parity: `Cov = I`, `Var(X_1)=1`, `E_1(X_1)=0`); degenerate Gaussian `C=[[1,1],[1,1]]`, `Var(Z^2-1)=2`, `E_1=0` | earlier report, earlier report | exhaustive enumeration `N=2,3,4,6` exact; degenerate moment `3-2+1=2` |
| Smooth isotropic counterexample `X=Y+Z`, `Cov=(1+eps^2)I`, `E_1(X_1) <= 3eps^2+eps^4`, ratio values `13/20`, `301/10100`, `30001/100010000` | earlier report | exact Fractions and exact `e^2/e^4` coefficients `3,1` (`checks.log` §3); scope abstract only |
| Bounded-density theorem `lambda_n(mu) >= a/b`; parity `a=0` boundary | earlier report Thm. 1.1 | proof rechecked line by line (density comparison of conditional variances; product ANOVA; variance comparison `Var_mu(f) <= b Var_nu(f)`); parity `E_1(x_1)=0` exact for `N=2,3,4,6`; no erratum |
| Sharpness note on `a/b` (not an erratum) | this report | tilted parity `rho_eps = 1+eps x_1x_2x_3` on `{+-1}^3`: exact operator diagonalization gives `lambda_1 = (3 - sqrt(1+8 eps^2))/2`, while `a/b = (1-eps)/(1+eps)`; ratios `1.90, 1.63, 2.37` at `eps = 1/2, 1/3, 4/5`, tending to `8/3` as `eps -> 1` (`NUMERICAL` eigen + exact `E_1(x_1)=1-eps^2`). So `a/b` is valid but not the exact optimum on this family. For the barrier lane, not a C16-L1 input |
| Shifted-origin winding-loop variance bounds `Var <= 32/L_0^2`, `16/L_0`; torus-average coarse bound | `UV_NOGO_PROOF` §2, earlier report §3 | quoted, arithmetic consistent with `L_0 = 2^{k/2}`; not re-derived here |
| Cor. 166 `BP(n,1/2)` coarse bound; v7 Prop. 132(iv) hidden-holonomy counterexample | quoted in `UV_H2_NOGO`, `H2_REDTEAM` | quoted as data (v7 unreviewed/AI-generated; not used as a Wilson proof); only legality arithmetic rechecked |

No new erratum was found in the seed claims relevant to C16-L1.

---

## 8. Reproducibility and files

- `the working archive report/CLAIM.md` - lane claim, method, overlap note, close criterion.
- `the working archive report/REPORT.md` - this report (public-safe candidate; submitted only through `the release process/submit_public.py --wave report --slot earlier report`; the permanent integrator owns review/commit/push; `the public repository` untouched).
- `the working archive report/checks.py` -> `checks.log` - pure Python 3 stdlib, deterministic: §0 UV-wing arithmetic and rate identity; §1 exact `P_x`/`Pbar` construction on even-parity and tilted-parity measures, direct identity `E_n(f) = |X|(<f,f>-<f,Pbar f>)`, exact `lambda_1 = (3-sqrt(1+8 eps^2))/2` for tilted parity; §2 Gaussian two-site ratios, Wick `:X_0X_1:`, sharpness tables, parity `N=4,6`, degenerate Gaussian; §3 earlier report exact ratios and moment expansion; §4 earlier report parity boundary, quaternion plaquette constants, `#plaquettes = 6L^4`, density-gate exponents at `k=12,16,20`; §5 flat-connection disjoint-loop counts; §6 tensor-power inequality sanity. Exit 0, **59 PASS / 0 FAIL**.

Run: `cd the working archive report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`).

---

## 9. Bottom line for the ledger

`C16-L1` remains `OPEN` for the actual-Wilson UV-wing sequence, but the lane now has: the exact operator-rate reduction (2.2)-(2.4); the Gaussian equality/linear-optimizer theorem (3.1)-(3.2); the actual-Wilson finite-`beta` positivity and fixed-torus flat-limit semicontinuity (4.1); exact constants proving the density gate vacuous along the wing (5.1); and the named failing lemma in equivalent witness/operator/covariance forms (§6) with the precise missing vertical/fibre transfer arrow. No toy, finite-model, conditional, or fixed-torus result is presented as a UV-wing Wilson theorem, and no a candidate result or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
