# Sharpened weak-coupling constant for the raw-link Gibbs spectral-gap collapse on actual 4D SU(2) Wilson

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (exact coordinate Dirichlet identity; actual 4D SU(2) Wilson finite torus).** Let `mu_{L,beta}` be the standard Wilson Gibbs measure on the periodic `L^4` torus (`L >= 2`), let `e_0` be a fixed link and `f(U) = u_0(U_{e_0}) = (1/2) Re Tr U_{e_0} in [-1,1]` its quaternion scalar coordinate. For the continuous-time single-link heat-bath Glauber chain, with `m(t) = I_2(2t)/I_1(2t)` (`m(0)=0`) and `x_eff = (beta/2)|s_{e_0}| in [0, 3 beta]`, one has
     `Var_mu(f) = 1/4` and `E_mu[Var_mu(f | U_{-e_0})] = (1/4) (1 - E_mu[m(x_eff)^2])`.
     The identity uses the exact gauge-equivariance lemma `E_mu[w^2 | x_eff] = 1/4`, where `v` is the unit conditional mean direction and `w = <e_0, v>`; `v` conditioned on `x_eff` (and all gauge-invariant data) is Haar on `S^3 = SU(2)`.
  2. **`PROVED` (main theorem; improved constant on the actual finite-torus Wilson weight).** For every periodic `L^4` torus, `L >= 2`, the spectral gaps `gap_ct(L,beta)` and `gap_rs(L,beta) = gap_ct(L,beta)/(4 L^4)` of the single-link heat-bath chain on raw link variables satisfy
     `limsup_{beta -> infinity} beta * gap_ct(L,beta) <= 1/2`,
     `limsup_{beta -> infinity} beta * gap_rs(L,beta) <= 1/(8 L^4)`,
     and the coordinate variance-conservation constant `C_var = 1/gap_ct` obeys `liminf_{beta -> infinity} C_var(L,beta)/beta >= 2`.
     This strictly improves the published actual-Wilson bound `2/3` (and `1/(6 L^4)`, `3/2`) of the raw-link gap-collapse report (earlier report). The exact leading constant is **not** claimed sharp; `1/2` is an upper bound on the limsup.
  3. **`ERRATUM` / constant verdict (non-sharpness, not falsity).** The `2/3` bound of the raw-link collapse report is correct but non-sharp. Its source is the intermediate pointwise simplification `V(x) <= 1/(2x)` applied directly to the fixed coordinate `f`, which discards the exact radial/tangential decomposition and the gauge-invariant second moment `E[w^2 | x_eff] = 1/4`. The variance identity `Var(u_0) = (1-r)/4 + (r-m^2) < V` (the algebra slip noted in earlier report erratum E5) is repaired and used. All other statements of that report remain valid, and its `2/3` constant stays valid as a weaker bound.
  4. **`OPEN`.** Whether `1/2` is the exact value of `limsup beta * gap_ct` (or is itself improvable) is open; gauge-fixed/gauge-invariant-sector gaps, infinite-volume limits, continuation/continuum, mass gap, and Clay remain `OPEN`.
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on a finite periodic `L^4` torus (`L >= 2`), raw-link (gauge-unfixed) configuration space, continuous-time and random-scan single-link heat-bath chain, fixed `L`, weak-coupling asymptotic `beta -> infinity`. This is an actual-Wilson finite-torus theorem, not a continuum, infinite-volume, or mass-gap result, and it does not obstruct gauge-fixed or gauge-invariant dynamics.
- **Constants:** `m(t) = I_2(2t)/I_1(2t) = 1 - 3/(4t) + O(t^{-2})`, `t(1 - m(t)^2) -> 3/2`, `V(t) = m(t)/(2t)`, `E_rad(t) = 1 - 3 V(t)`, `x_eff in [0, 3 beta]`; new constants `1/2` (`gap_ct`), `1/(8 L^4)` (`gap_rs`), `2` (`C_var/beta`); superseded weaker constants `2/3`, `1/(6 L^4)`, `3/2`; flat-coupling sequence `beta(1 - m(3 beta)^2)` = `0.418248933, 0.458761815, 0.479274885, 0.489610443, 0.494798447, 0.497397529` at `beta = 1, 2, 4, 8, 16, 32`, increasing to `1/2`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic), `checks.log` (`SUMMARY PASS=117 FAIL=0`).
- **One-line public summary:** Gauge equivariance gives the exact coordinate Dirichlet identity `E[Var(f|U_-e)] = (1/4)(1 - E[m(x_eff)^2])`, which sharpens the actual 4D SU(2) Wilson raw-link heat-bath spectral-gap collapse from `limsup beta*gap_ct <= 2/3` to `<= 1/2` (random scan `<= 1/(8L^4)`, `C_var >= 2 beta`).
- **Opening exploited -> result -> ledger status change:** earlier report actual-Wilson raw-link Gibbs gap collapse (`limsup beta*gap_ct <= 2/3` via `V(x) <= 1/(2x)`) and earlier report erratum E5 (unrepaired radial/tangential algebra; constant not improved) -> exact gauge-equivariant identity and sharper theorem `limsup beta*gap_ct <= 1/2` with certified checks -> C21-L3 constant register entry for the raw-link collapse moves from `2/3` to `2/3 (non-sharp) / 1/2 (PROVED improved)`; C21-L1 bridge-lemma verdict: earlier report Theorem 1 RETAINED with constant `1/2`, intermediate `V(x) <= 1/(2x)` RETAINED but flagged non-optimal for the coordinate test; C21-L8 obstruction ledger updated; C19-L2 refined actual-Wilson obstruction constants. Actual-Wilson continuum existence, mass gap, and Clay remain `OPEN`.

---

## 1. Setting, inherited objects, and the opening

Let `Lambda_L = (Z/LZ)^4` with `L >= 2`, links `U_e in G = SU(2)`, normalized Haar measure `dU`, and Wilson weight
`d mu_{L,beta}(U) = Z_{L,beta}^{-1} exp(-beta E(U)) prod_e dU_e`, `E(U) = sum_p (1 - (1/2) Re Tr U_p) >= 0`.
Identify `SU(2)` with unit quaternions `u = (u_0,u_1,u_2,u_3) in S^3` via `U = u_0 I + i u . sigma`; then `Re Tr(UW) = 2(u_0 w_0 - u . w)` for unit quaternions and `E_mu[u_i(U_e)^2] = 1/4` by gauge invariance (single-link marginal is Haar; earlier report Lemma 1).

The continuous-time single-link heat-bath generator is `L = sum_e (P_e - I)`, `P_e f(U) = E_mu[f | U_{-e}]`. Its Dirichlet form is `D_ct(f) = sum_e E_mu Var_mu(f | U_{-e})`, and `gap_ct(L,beta) = inf_{Var(f)>0} D_ct(f)/Var(f)`. The random-scan chain `P_rs = N^{-1} sum_e P_e` with `N = 4 L^4` has `gap_rs = gap_ct / N`.

**Opening.** The raw-link gap-collapse report (earlier report, Theorem 1) takes the single-link coordinate `f(U) = u_0(U_{e_0})`. It proves `Var(f) = 1/4`, identifies the conditional law of `U_e` as a rotated von Mises-Fisher law with parameter `x_eff = beta |s_e|/2 <= 3 beta`, and bounds `Var_mu(f | U_{-e}) <= V(x_eff)` where `V(x) = I_2(2x)/(2x I_1(2x)) <= min(1/4, 1/(2x))`. On the flat tube `M_eta = {U : |s_e(U_{-e})| >= 6 - eta for all e}` this gives `E[V(x_eff)] <= 1/(beta(6-eta)) + (1/4) mu(M_eta^c)`, hence `limsup beta * gap_ct <= 4/(6-eta) -> 2/3`. The boundary-step report earlier report (erratum E5) observed the algebra slip in the proof of `Var(u_0) < V` but retained the same `2/3` constant. The report owner audit (earlier report) records that the raw-link primary lane had no report owner; consumer cards (earlier report) quote `2/3`. The opening exploited here is the exact gap between `V(x)` and the true conditional variance of `f`.

## 2. Conditional geometry and the gauge-equivariance lemma

For the fixed link `e = e_0`, put `S_e = sum_{p containing e} W_{p,e} in SU(2)` where `W_{p,e}` is the product of the other three links of `p`, chosen so that `Re Tr U_p = Re Tr(U_e S_e)`. Let `s_e in R^4` be the quaternion vector of `S_e`; then `|s_e| <= 6` by the triangle inequality (six unit-quaternion summands), and `|s_e| = 6` on the flat-connection set `M` (all `W_{p,e} = U_e^{-1}`).

Write the quaternion vector of `S_e` as `s` and let `c = conj(s) = (s_0, -s_vec)`. For unit quaternion `u` of `U_e`,
`Re Tr(U_e S_e) = 2 u . conj(s) = 2 |s| <u, v>`, `v = conj(s)/|s|`.
Thus with `x = x_eff = (beta/2)|s_e| in [0, 3 beta]`, the conditional law of `U_e` given `U_{-e}` has density proportional to `exp(beta |s_e| <u,v>) = exp(2 x <u,v>)` on `S^3` (earlier report Lemma 2). Let `mu_{x,v}` denote this law. Define
`m(x) = E_{mu_{x,v}}[<u,v>] = I_2(2x)/I_1(2x)` (`m(0) = 0`), `V(x) = E_{mu_{x,v}}[u_perp^2] = m(x)/(2x)` (`V(0) = 1/4`).
By earlier report Lemma 3, `E_{mu_{x,v}}[u_parallel^2] = (1 + 3 r(x))/4` with `r(x) = I_3(2x)/I_1(2x)`; the Bessel recurrence `I_1(2x) - I_3(2x) = (2/x) I_2(2x)` gives `r = 1 - 4 V` and hence
`E_rad(x) := E_{mu_{x,v}}[u_parallel^2] = 1 - 3 V(x)`, `E_{mu_x}[u_0^2 | x, v] = w^2 E_rad(x) + (1 - w^2) V(x)`, `w := <e_0, v>`.
Also `m(x)` is nondecreasing: `mu_{x,v}` is an exponential family with parameter `2x` and sufficient statistic `<u,v>`, so `dm/dx = 2 Var_{mu_{x,v}}(<u,v>) >= 0`.

**Lemma 1 (gauge equivariance; `PROVED`).** For every `beta > 0` and `L >= 2`, the conditional law of `v` given the gauge-invariant data generated by `U_{-e}` (in particular given `x = x_eff`) is normalized Haar on `S^3`. Consequently `E_mu[w^2 | x_eff] = 1/4` and `E_mu[w^2] = 1/4`.

**Proof.** Let `y` be the head vertex of `e = e_0`, and for `h in SU(2)` apply the gauge transformation equal to `h` at `y` and to the identity at all other vertices. It preserves Haar measure and the Wilson action, and maps `U_e -> U_e h^{-1}`. By gauge covariance, `S_e -> h S_e` (indeed `Re Tr(U_e h^{-1} (h S_e)) = Re Tr(U_e S_e)` and the trace pairing on `M_2(C)` is non-degenerate). In quaternion coordinates `s -> h s`, so `|s|` and `x_eff` are invariant, while
`v = conj(s)/|s| -> conj(h s)/|s| = conj(s) conj(h)/|s| = v h^{-1}`.
Since the law of `U_{-e}` is invariant under this map, the conditional law of `v` given any gauge-invariant function of `U_{-e}` (including `x_eff`) is invariant under right multiplication by every `h in SU(2)`, hence equals Haar measure on `S^3`. For Haar `E[v_i v_j] = delta_{ij}/4`, so `E[w^2 | x_eff] = E[v_0^2 | x_eff] = 1/4`; averaging gives `E[w^2] = 1/4`. `square`

(The checks script verifies the exact quaternion identities `conj(h s) = conj(s) conj(h)`, `|h s| = |s|`, `Re Tr(U S) = 2 u . conj(s)` on rational data, and the Haar moment `E[v_i v_j] = delta_{ij}/4` on the exact cross-polytope 2-design `{+-e_0,...,+-e_3} subset S^3`.)

## 3. Exact coordinate Dirichlet identity

**Theorem 1 (exact identity; `PROVED`).** With `f(U) = u_0(U_{e_0})`,
`D_ct(f) = E_mu Var_mu(f | U_{-e_0}) = (1/4) (1 - E_mu[m(x_eff)^2])`.

**Proof.** By Lemma 1 of earlier report, `f` has the Haar marginal, so `E_mu[f^2] = 1/4` and `E_mu[f] = 0`, hence `Var_mu(f) = 1/4`. For user convenience we also record the conditional variance decomposition. Given `U_{-e}`, `f = <e_0, u>`, `E_mu[f | U_{-e}] = m(x) w`, and
`Var_mu(f | U_{-e}) = w^2 (E_rad(x) - m(x)^2) + (1 - w^2) V(x) = w^2(1 - m(x)^2) + V(x)(1 - 4 w^2)`.
(The last equality uses `E_rad = 1 - 3V`.) On the other hand, by the conditional variance decomposition,
`E_mu Var_mu(f | U_{-e}) = Var_mu(f) - Var_mu(E_mu[f | U_{-e}]) = 1/4 - E_mu[m(x)^2 w^2]`,
because `E_mu[f] = 0`. Lemma 1 gives `E_mu[m(x_eff)^2 w^2] = E_mu[m(x_eff)^2 E_mu[w^2 | x_eff]] = (1/4) E_mu[m(x_eff)^2]`. Subtracting gives the identity. `square`

**Remark (repair of the algebra slip).** earlier report erratum E5 correctly noted that the printed line `Var(u_0) = (1 - I_3/I_1)/4 - m^2` is not the variance formula; the correct expression is `Var(u_0) = E_rad - m^2 = (1 - 3V) - m^2 < V` (using Turan `m^2 > r = 1 - 4V`). Theorem 1 above avoids bounding `Var(f | U_{-e})` by `V` altogether: it evaluates the average exactly. The `V`-bound of earlier report is recovered as the inequality `Var_mu(f | U_{-e}) <= V(x)` after dropping the negative radial term; that step is the source of the non-sharp constant.

## 4. Main theorem: the improved constant

**Theorem 2 (`PROVED`, actual 4D SU(2) Wilson finite torus).** For every periodic `L^4` torus, `L >= 2`, the continuous-time single-link heat-bath Glauber chain on raw links satisfies
`limsup_{beta -> infinity} beta * gap_ct(L,beta) <= 1/2`,
`limsup_{beta -> infinity} beta * gap_rs(L,beta) <= 1/(8 L^4)`,
`liminf_{beta -> infinity} C_var(L,beta)/beta >= 2`.

**Proof.** Fix `eta in (0,1)` and let `M_eta = {U : |s_e(U_{-e})| >= 6 - eta for all links e}`. Since `M` is compact, `|s_e| = 6` on `M`, and `|s_e|` is continuous, `M_eta` contains an open neighborhood of `M`; hence `X \\ M_eta` is compact and disjoint from `M`, so `delta := inf_{U notin M_eta} E(U) > 0`. On `M_eta`, `x_eff >= X := beta(6-eta)/2`. Choose the standard coordinate neighborhoods around flat connections as in earlier report (Theorem 1 proof): `Z_{L,beta} >= c_1 beta^{-3N/2}` and `mu_{L,beta}(M_eta^c) <= c_2 beta^{3N/2} e^{-beta delta} -> 0` as `beta -> infinity` (constants independent of `beta`). Since `m` is nondecreasing, `m(x_eff) >= m(X)` on `M_eta`. Therefore, using Lemma 1/Theorem 1,
`E_mu[m(x_eff)^2] >= m(X)^2 mu(M_eta) >= m(X)^2 (1 - mu(M_eta^c))`.
Hence
`D_ct(f) = (1/4)(1 - E_mu[m(x_eff)^2]) <= (1/4)(1 - m(X)^2) + (1/4) m(X)^2 mu(M_eta^c)`.
Multiplying by `beta`, the second term is `O(beta * beta^{3N/2} e^{-beta delta}) -> 0`. For the first term use the classical Bessel ratio asymptotic
`m(t) = I_2(2t)/I_1(2t) = 1 - 3/(4t) + O(t^{-2})` (`t -> infinity`),
which follows from the standard expansion `I_n(z) ~ (e^z/sqrt(2 pi z)) sum_{k>=0} (-1)^k a_k(n) z^{-k}` with `a_1(n) = (4n^2-1)/8`: at `z = 2t`, `a_1(2) = 15/8`, `a_1(1) = 3/8`, so the ratio is `(1 - 15/(8z) + O(z^{-2}))/(1 - 3/(8z) + O(z^{-2})) = 1 - 12/(8z) + O(z^{-2}) = 1 - 3/(4t) + O(t^{-2})`. Consequently `m(t)^2 = 1 - 3/(2t) + O(t^{-2})` and `t(1 - m(t)^2) -> 3/2`. With `X = beta (6-eta)/2`, we get `beta (1 - m(X)^2) -> (3/2)/((6-eta)/2) = 3/(6-eta)`. Therefore
`limsup_{beta -> infinity} beta * D_ct(f) <= (1/4) * 3/(6-eta)`.
Since `gap_ct = inf_{Var(g)>0} D_ct(g)/Var(g) <= D_ct(f)/Var(f) = 4 D_ct(f)` and `Var(f) = 1/4`, we obtain `limsup beta * gap_ct <= 4 * (1/4) * 3/(6-eta) = 3/(6-eta)`. This holds for every `eta in (0,1)`; letting `eta -> 0` gives `limsup beta * gap_ct <= 3/6 = 1/2`. The random-scan and `C_var` statements follow from `gap_rs = gap_ct/(4 L^4)` and `C_var = 1/gap_ct`. `square`

**Comparison with earlier report.** The earlier proof bounded `E[V(x_eff)] <= 1/(beta(6-eta))`, which after `gap_ct <= 4 E[V]` gives `4/(6-eta) -> 2/3`. Our exact identity replaces `V` by the reduced average `(1/4)(1 - E[m^2])`, giving `3/(6-eta) -> 1/2`; the ratio is `3/4` for every `eta`. In particular `limsup beta * gap_ct <= 1/2 < 2/3`; the old `2/3` remains a valid non-sharp bound.

**Remark (not claimed sharp).** The proof bounds `m(x_eff)` by `m(X)` on the flat tube and discards the bad set; the Bessel asymptotic is evaluated at the minimal tube value `X = beta(6-eta)/2`. The true `limsup` could be smaller; the exact value and any matching lower bound are `OPEN`. Also `1/2` is not the flat-coupling limit of the test-function quotient (`beta * 4 * (1/4)(1 - m(3 beta)^2) = beta(1 - m(3 beta)^2) -> 1/2` from below), which is numerically checked; no claim is made that this test function is optimal among all test functions.

## 5. Certified numerical table and checks

`checks.py` is pure Python 3 standard library, deterministic, reads no files and uses exact `Fraction` arithmetic for every assertion; `checks.log` ends `SUMMARY PASS=117 FAIL=0`.

- **A. Quaternion/SU(2) algebra (10 checks):** exact unit quaternions, the trace identity `Re Tr(UW) = 2(u_0 w_0 - u . w)` via exact complex rational `2 x 2` matrices, multiplicativity of the norm, `conj(hs) = conj(s) conj(h)`, norm invariance under gauge, the conditional linear functional `Re Tr(U S) = 2 u . conj(S)`, `|s_e|^2 <= 36` with flat equality.
- **B. Haar moments (2 checks):** exact cross-polytope 2-design gives `E[v_i v_j] = delta_{ij}/4` and `E[w^2] = 1/4`.
- **C. Variance algebra (17 checks):** `E_rad = 1 - 3V`, the radial/tangential decomposition, a finite exact toy model with `v` Haar/independent of `x` verifying `E[W|x]=1/4` and `D = 1/4 - E[m^2 W] = (1/4)(1 - E[m^2])`, plus a corruption check (`NEG1`) showing the crude `V`-bound differs from the exact conditional variance (`7/64 < 1/8`).
- **D. Exact Bessel brackets (60 checks):** `I_n(2x) = sum_{k>=0} x^{n+2k}/(k!(n+k)!)` bracketed by partial sum plus geometric tail; `m(x)` strictly increasing on 13 sample points; `x(1 - m(x)^2)` brackets approach `3/2` (`x=12,16,24,32,48`: `1.437825, 1.453308, 1.468831, 1.476608, 1.484395`); flat-coupling sequence `beta(1 - m(3 beta)^2)` increases toward `1/2` from below for `beta = 1,2,4,8,16,32` (`0.418249, 0.458762, 0.479275, 0.489610, 0.494798, 0.497398`); Turan and positivity checks.
- **E. Constants/corollaries (21 checks):** `1/2 < 2/3`, `3/(6-eta) < 2/3` for rational `eta`, ratio `3/4`, Bessel coefficients `3/8`, `15/8`, `3/4`, `3/2`, random-scan `1/(8L^4) < 1/(6L^4)` for `L=2..5`, `2 > 3/2`.
- **F. Corruption controls (7 checks, plus `NEG1` in C):** false inequalities, wrong limits, bracket exclusions, and the non-sharpness flag are rejected as expected.

Bessel-ratio table from the exact bracketed run (`m` values to 12 decimals):

| `x` | `m(x)=I_2(2x)/I_1(2x)` | `x(1-m(x)^2)` |
|---:|---:|---:|
| 3 | 0.762726075749 | 1.254746800117 |
| 6 | 0.877849128569 | 1.376285444827 |
| 12 | 0.938179768848 | 1.437824655890 |
| 24 | 0.968916247449 | 1.468831330291 |
| 48 | 0.984416119860 | 1.484395342047 |

Flat-coupling sequence `beta(1 - m(3 beta)^2)` (exact certified brackets, printed in `checks.log`): `beta=1: 0.418248933`; `2: 0.458761815`; `4: 0.479274885`; `8: 0.489610443`; `16: 0.494798447`; `32: 0.497397529`; increasing to `1/2 = 0.5`.

## 6. Verdict on inherited claims, scope, and remaining open items

- **earlier report Theorem 1 (`RETAINED`, constant improved).** The theorem `gap_ct(L,beta) -> 0` at fixed `L`, `limsup beta * gap_ct <= 1/2` (new), `gap_rs = gap_ct/(4L^4)`, `C_var/beta -> >= 2` (new). The printed `2/3`, `1/(6L^4)`, `3/2` are valid but non-sharp; they follow from the intermediate bound `V(x) <= 1/(2x)` and are superseded for citation as *the best available constant*. No erratum to the truth of any earlier report statement is needed. earlier report erratum E5's identity slip is repaired in §3.
- **Bridge-lemma verdict (C21-L1).** `Var(f|U_-e) <= V(x_eff)` is `PROVED` but non-optimal for the fixed-coordinate test; the exact replacement is `E[Var(f|U_-e)] = (1/4)(1 - E[m(x_eff)^2])` (Lemma 1 + Theorem 1). The compactness/Laplace bad-set estimate of earlier report is retained as quoted.
- **Consumer constants to propagate.** Raw-link `limsup beta*gap_ct <= 1/2`; random-scan `limsup beta*gap_rs <= 1/(8L^4)`; `liminf C_var/beta >= 2`. Existing consumer cards that state `2/3`, `1/(6L^4)`, `3/2` (e.g., the earlier report consumer theorem cards) should either cite the bound as `<= 1/2` or mark `2/3` as the older weaker bound.
- **Scope guards.** This is an exact theorem about the actual 4D SU(2) Wilson Gibbs measure on a finite periodic torus in raw-link variables, all `L >= 2`. It is not a continuum, thermodynamic-limit, mass-gap, or Clay result. It says nothing about gauge-fixed or gauge-invariant-sector dynamics, and it does not contradict any prior result. The exact leading constant is `OPEN`.

## 7. Reproducibility

From the submission directory: `python3 checks.py` (exit code 0; `SUMMARY PASS=117 FAIL=0`, deterministic, pure Python 3 standard library). All numeric claims in this report are bracketed in `checks.log` by exact `Fraction` Bessel sums; the analytic proof uses only the standard Bessel expansion and the earlier report compactness/Laplace estimates. Credit: the setting, conditional vMF form, single-link marginal, `m`, `V`, and the `2/3` bound are from the earlier report report; the radial/tangential slip was noted in earlier report erratum E5; the owner-gap evidence is from earlier report. No external sources are used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
