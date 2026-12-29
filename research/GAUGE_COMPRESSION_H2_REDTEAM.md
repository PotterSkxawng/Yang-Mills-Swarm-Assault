# Red-team audit of gauge compression, full-space versus gauge-invariant H2, and small-coupling constants

## Integrator card

- **Claims and statuses.**
  1. **Erratum - refuted equality, qualitative theorem survives.** The prior small-coupling four-block/H2 report (Report A §§2-3) displays the fixed single-link trial quotient as `1 - 3 beta_W^2/(4 n'^4) + O(beta_W^3)` and its proof asserts a corner-cube projection norm squared of `3 beta_W^2/4 + O(beta_W^3)`. Both are wrong. The exact SU(2) Weingarten integral gives `||P'_x f||^2 = 3 beta_W^2/16 + O(beta_W^3)` at a corner cube, and summing over all `3 n'^3` visible crossing incidences gives the exact fixed single-link expansion `1 - 3 beta_W^2/(16 n') + O(beta_W^3)`. The claims `lambda_min^perp(beta_W) < 1`, the strict `C_A^{min,full} > 1 > C_A^{min,gi}` separation, and the finite-volume small-coupling H2 theorem survive with the corrected proof/constant.
  2. **Erratum - unsupported full-space floor corollary; direct spectral theorem survives.** The prior complement spectral-floor report (Report B §§1-3) correctly derives the direct complement statements `lambda_min^perp(beta_W) = 1 - 3 beta_W^2/(8 n') + O(beta_W^4) < 1` for the actual 4D SU(2) Wilson measure on a fixed legal torus, and `lambda_min^perp(beta_W) < 1` for every `beta_W > 0`. Its third formula, `C_A^{min,full}(beta_W) >= 1 + 3 beta_W^2/(8 n') + O(beta_W^4)`, rests on the already-refuted two-block identity `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)` and must be withdrawn as stated. In the proved four-block criterion the full-space `C_A` threshold is governed by `K_g` compression and the coupled `W`-`K_g` Schur complement, not by `1/lambda_min^perp` over all of `A'^perp`. The exact small-coupling coefficient of `C_A^{min,full}` is **open**. The certified replacement is the single-link `K_g` bound `C_A^{min,full}(beta_W) >= 1 + 3 beta_W^2/(16 n') + O(beta_W^3)`.
  3. **Survival confirmed.** The four-block decomposition and coupled Schur criterion, universal `lambda_min^perp <= 1`, the all-`beta_W` strict complement inequality, the direct small-coupling complement spectral coefficient `3/(8 n')`, the product-Haar `beta_W = 0` gaps, and the finite fixed-torus small-coupling actual-Wilson H2 theorem on both spaces survive the audit. No all-`beta_W`/all-torus/uniform actual-Wilson H2 or `(H2)_diag` conclusion is present or inferred.
- **Scope.** Actual 4D SU(2) Wilson Gibbs measure on a finite even periodic torus, straight-path block maps with `b >= 2`, legal cube side `2 <= n' < M/2` (and `2 <= n' < M` where explicitly stated for the all-`beta` complement statement), exact finite-group/rational models only where labelled. No continuum, infinite-volume, uniform-in-torus, mass-gap, or abstract-model claim is promoted.
- **Constants.** `3/(4 n'^4)` (refuted equality); `3/16` (corner projection coefficient); `3 n'^3` crossing incidences; `3/(16 n')` (exact fixed single-link trial and replacement full-space floor); `3/(8 n')` (direct optimized complement spectral coefficient); `1/[32 n'(2n'-1)]` (pair-star channel upper comparison); `12 n'^3` and `6 n'^2` visible anchor counts for the 18 star plaquettes; `6/7` exact 1D `W`-block floor.
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (exact rational/integer checks: **117 PASS / 0 FAIL**).
- **One-line public summary.** A red-team audit refutes a displayed factor-four/n'^3 single-link coefficient in the small-coupling Wilson H2 proof and withdraws an unsupported full-space `C_A` floor coefficient that relied on the false two-block compression identity, while confirming the four-block criterion, the direct complement spectral expansion, and the finite-volume small-coupling H2 theorems.
- **Opening exploited.** The prior four-block/small-coupling actual-Wilson H2 theorem (Report A), the complement spectral-floor calculation (Report B), the four-block erratum chain (Report C), and the campaign's consolidated corrected-constant dossier.
- **Ledger item moved.** Gauge-compression physical kernels, full versus invariant H2, and universal `lambda_min_perp` bounds; actual-Wilson `(H2)`/`(H2)_diag` at `beta_W > 0`.

---

## 1. Objects and source statements audited

Let `mu_beta` be the actual 4D SU(2) Wilson measure on a finite periodic torus of even side `M`, with action

```
w_beta(U) = exp((beta_W/2) sum_p chi_{1/2}(U_p)) = exp(beta_W sum_p cos theta_p),
chi_{1/2}(U) = tr U.
```

Let `P'_x^beta f = E_beta[f | links outside V_x]`, `L'_beta = n'^{-4} sum_x (I - P'_x^beta)`, and `E'_{n'}(f) = <f,L'_beta f>_{mu_beta}`. Let `A'` be the gauge-invariant subspace, `A'^perp` its orthogonal complement, and define `lambda_min^perp(beta_W) = inf sigma(L'_beta|_{A'^perp})`.

The four-block decomposition (Report A Theorem 1; Report C §2) is:

```
L^2(mu') = (U A'^c + H_perp) + (W + K_g),     A' = U A'^c + H_perp,     A'^perp = W + K_g,
W = U((A'^c)^perp),    K_g = A'^perp cap ker U^*.
```

Writing `L'|_{A'^perp} = [[A, B], [B^T, C]]` in the `(W, K_g)` splitting and `T_W = T_c|_W`, full-space H2 is equivalent to gauge-invariant H2 on `A'` together with

```
C - C_A^{-1} I > 0,     A - C_B^{-1} T_W - B (C - C_A^{-1} I)^{-1} B^T >= 0.    (1.1)
```

The false two-block identity replaced (1.1) by `C_A >= 1/lambda_min^perp` and `C_B^{min,full} = C_B^{min,gi}`; it was refuted by the exact 1D Z2 `W`-block witness in Report C §2 and by a 2D Z2 twisted/weighted witness in Report A §2.

The source statements under adversarial audit are:

- **Report A Theorem 2(3) and proof:** `k_e = chi_{1/2}(U_e) - mu_beta(chi_{1/2}(U_e)) in K_g` has displayed quotient `1 - 3 beta_W^2/(4 n'^4) + O(beta_W^3)`; proof line cites corner-cube projection `3/4 beta_W^2 + O(beta_W^3)` and "other cubes contribute nonnegative terms".
- **Report A audit item 4:** asserts the `3/(4 n'^4)` coefficient is "reproduced exactly".
- **Report B Theorem 1:** `lambda_min^perp(beta_W) < 1` for `2 <= n' < M`, all `beta_W > 0`, with the inference `C_A^{min,full} > 1` via the two-block formula.
- **Report B Theorem 2 and §1:** `lambda_min^perp(beta_W) = 1 - 3 beta_W^2/(8 n') + O(beta_W^4)` and `C_A^{min,full} >= 1 + 3 beta_W^2/(8 n') + O(beta_W^4)`.
- **Report C §§2-5 and the consolidated dossier:** four-block criterion survives; the fixed single-link trial constant is corrected to `3/(16 n')`, the optimized complement coefficient to `3/(8 n')`, and full-space floor corollaries resting on the two-block identity are marked withdrawn.

---

## 2. Exact single-link coefficient: refutation of `3/(4 n'^4)` and proof of `3/(16 n')`

### 2.1 Exact Weingarten step

Write a unit quaternion `U = a_0 + a` with `a = (a_1,a_2,a_3)`, `tr U = 2 a_0`. For `A = b_0 + b` a fixed unit quaternion, `tr(U A) = 2(a_0 b_0 - a . b)`. Uniform SU(2) Haar measure gives `E[a_0^2] = E[a_i^2] = 1/4`, and cross/odd moments vanish. Therefore

```
int_SU(2) tr(U) tr(U A) dU = 4 b_0 E[a_0^2] - 4 sum_i b_i E[a_0 a_i] = b_0 = (1/2) tr A.    (2.1)
```

This is checked exactly in `checks.py` §A (`E[(tr U)^2]=1`, `E[(tr U)^4]=2`, coefficient `4 E[a_0^2]=1` against `tr A = 2 b_0`).

Fix a single fine link `e`, and set `f(U_e) = chi_{1/2}(U_e) = tr U_e` (its mean is zero by the global center transformation `U_e -> -U_e`, which leaves every plaquette holonomy unchanged). For a cube `V_x` containing `e`, the first-order conditional projection is

```
P'_x^beta f = (beta_W/2) sum_{p visible at x} int_{U_e} tr(U_e) tr(U_e A_p) dU_e + O(beta_W^2)
            = (beta_W/4) sum_{p visible at x} tr A_p + O(beta_W^2),                           (2.2)
```

where a plaquette `p` containing `e` is visible at `x` when all three other links of `p` lie outside `V_x`; `A_p` is the product of those three outside links and is Haar-distributed. Distinct visible `A_p` in the relevant first-order sum are products on independent link sets, so cross terms have zero mean, and `E[(tr A_p)^2] = 1`. Hence each visible plaquette contributes

```
E[(P' contribution)^2] = (beta_W^2/16) E[(tr A_p)^2] = beta_W^2/16.                         (2.3)
```

At a corner cube with three visible backward plaquettes, the exact value is `3 beta_W^2/16 + O(beta_W^3)`, not `3 beta_W^2/4 + O(beta_W^3)`: the displayed proof step has a factor-4 error (it appears to omit the Weingarten `1/2` in `int tr U tr(UA) = (1/2) tr A`).

### 2.2 Exact cube-incidence count

For the fixed link `e`, in 4D there are exactly `4 choose 2 * 3 = 6` unit plaquettes containing `e`: in each of the three coordinate planes through the link, one "forward" plaquette based at `e`'s base vertex (a pair-star plaquette) and one "backward" plaquette based at `-e_nu` (a single-star plaquette). For a cube `V_a` containing `e` (anchors `a in [-(n'-1),0]^4`, exactly `n'^4` anchors):

- The three backward single-star plaquettes are visible exactly in `n'^3` anchors each (fixing one anchor coordinate), for `3 n'^3` visible single-star incidences total.
- The corner anchor `a = 0` has all three backward plaquettes visible.
- Forward pair-star plaquettes contain a second star link based at the same vertex, so for the single-link function `f(U_e)` their projection integral vanishes by the zero mean of the other star link; at most they contribute to general two-link star functions.

These counts are exhaustively certified for `(n',M) = (2,8), (3,10), (4,16), (6,20), (8,32)` in `checks.py` §B. They also reproduce the full 18-plaquette star geometry: `12` single-star plaquettes with `n'^3` visible anchors each, `6` pair-star plaquettes with `n'^2` anchors each, and outside-support eigenvalues `(L'_0-I) = 1/n'` (single) and `2/n' - 1/n'^2` (pair).

### 2.3 Exact fixed single-link quotient

For cubes not containing `e`, `f - P'_x f = 0`, so

```
E'_{n'}(f) = ||f||^2 - n'^{-4} sum_{x containing e} E[(P'_x f)^2]
           = ||f||^2 - n'^{-4} (3 n'^3) (beta_W^2/16) + O(beta_W^3)
           = ||f||^2 (1 - 3 beta_W^2/(16 n')) + O(beta_W^3),                               (2.4)
```

because `||f||^2 = E[(tr U)^2] = 1`. Thus

```
<f,L'_beta f>/||f||^2 = 1 - 3 beta_W^2/(16 n') + O(beta_W^3).                               (2.5)
```

This is the exact leading expansion of the fixed single-link trial, correcting Report A's displayed `1 - 3 beta_W^2/(4 n'^4) + O(beta_W^3)`. The two coefficients differ by the factor

```
[3/(16 n')] / [3/(4 n'^4)] = n'^3/4   (= 2, 27/4, 16 for n' = 2,3,4),                        (2.6)
```

matching Report C §5 exactly. Report A's "other cubes contribute nonnegative terms" step cannot justify an equality; it also misses the `3 n'^3` multiplicative incidence count. The printed constant `3/(4 n'^4)` is a valid but much weaker upper-bound coefficient only after correcting the corner arithmetic; as an `O(beta_W^3)` equality it is false.

### 2.4 What survives in Report A Theorem 2(3)

The vector `k_e` still lies in `K_g`: any fine gauge transformation supported on vertices outside the coarse vertex image fixes `c`, acts transitively on the free endpoint of `e`, and its center element flips `tr U_e`, forcing `E_beta[k_e | c] = 0`; gauge averaging also gives `k_e in A'^perp`. Hence (2.5) implies `lambda_min(L_{KK}) < 1` and `C_A^{min,full} > 1` for every sufficiently small `beta_W > 0` (and in fact for every `beta_W > 0` by the strict-inequality proof of Report B Theorem 1, which uses only `K_g` and all-`beta` strictness). Meanwhile `C_A^{min,gi} < 1` follows from the `beta_W = 0` product-Haar gap and continuity. The qualitative separation `C_A^{min,full}(beta_W) > 1 > C_A^{min,gi}(beta_W)` and the finite-volume small-coupling H2 theorem (Report A Theorem 2(1)-(2)) are **confirmed**. Only the displayed equality and proof constant in (3) are refuted.

---

## 3. Audit of the optimized complement coefficient `3/(8 n')`

Report B §3 computes the variational expansion of `lambda_min^perp(beta_W)` around `beta_W = 0`. We independently checked every rational input:

1. **Spectral cluster at `beta_W = 0`.** On `A'^perp` the eigenvalue-`1` cluster is `E_1 = direct sum_v L^2_0(G^4_star(v))`; the next eigenvalue is at least `1 + 1/n'`. The even-torus sign transformation `s_{x,mu} = (-1)^{sum_{nu<mu} x_nu}` flips the Wilson coupling `beta_W -> -beta_W` and commutes with `L'_beta`, so `lambda_min^perp` is even in `beta_W`; the remainder is `O(beta_W^4)`.
2. **Variational formula.** For `f = f_0 + beta_W g` with `f_0 in E_1`, `g in E_1^perp`, the exact formula is
   ```
   Q_beta(f)/N_beta(f) = 1 + beta_W^2/||f_0||^2 [ -R_0(f_0) + <g,(L'_0-I)g> - 2<H,g> ] + O(beta_W^4),
   R_0(f_0) = n'^{-4} sum_{x containing v_0} E_0[(A_x f_0)^2],
   H = n'^{-4} sum_{x containing v_0} A_x f_0,
   ```
   with minimizer `g = (L'_0-I)^{-1} H` and
   ```
   c_2 = max_{f_0 in E_1} [ R_0(f_0) + <H, (L'_0-I)^{-1} H> ] / ||f_0||^2.              (3.1)
   ```
3. **Single-star channel.** For one star link `f_{0,mu}(U) = v . a(U)`, the visible single-star plaquettes give `L_p^* L_p = (1/16) I` on the four-dimensional fundamental space; there are 3 visible faces per link and `n'^3/n'^4 = 1/n'` anchor weight, so `R_0,single = 3/(16 n')`. Each outside function `L_p` has support on three links based at two adjacent vertices, giving `(L'_0-I)` eigenvalue `1/n'` and inverse `n'`; the coefficient of `H` is `n'^3/n'^4 = 1/n'`, so the extra term equals `R_0,single`. Therefore
   ```
   c_2,single = R_0,single + extra = 3/(16 n') + 3/(16 n') = 3/(8 n').                 (3.2)
   ```
4. **Pair-star channel.** The exact 16-dimensional contraction (`checks.py` §E) gives `G = (1/1024) I_16`, `H_metric = (1/16) I_16`, generalized eigenvalue `1/64`; visibility anchor weight `1/n'^2` gives `R_0,pair = 1/(64 n'^2)`, and `(L'_0-I)` inverse `n'^2/(2n'-1)` gives
   ```
   c_2,pair = (1 + 1/(2n'-1))/(64 n'^2) = 1/[32 n'(2n'-1)] < 3/(8 n')   for all n' >= 2. (3.3)
   ```
   Higher single-link representations and functions with three or more star links have zero first-order projection against the fundamental plaquette action; the four single-link fundamental sectors and six pair sectors exhaust the order-`beta_W^2` contributions.

Thus the direct complement spectral statement

```
lambda_min^perp(beta_W) = 1 - 3 beta_W^2/(8 n') + O(beta_W^4) < 1                    (3.4)
```

is **confirmed** for every legal 4D torus geometry (`n' >= 2`, `n' < M/2`), with the all-`beta_W` strict inequality `lambda_min^perp(beta_W) < 1` of Report B Theorem 1 also confirmed for `2 <= n' < M`. The optimized coefficient `3/(8 n')` is twice the fixed single-link trial coefficient `3/(16 n')` because the variational correction `g` lowers the Rayleigh quotient at order `beta_W^2`; the two quantities are genuinely distinct, as the consolidated dossier records. Minor source hygiene: the docstring of Report B's `checks.py` still says `c2 = 3/(16 n')`, while its executed body and report correctly compute `3/(8 n')`; this is a stale comment, not a computation error.

---

## 4. Withdrawal of the full-space floor coefficient resting on the two-block identity

Report B §1 explicitly assumes the inherited two-block frontier formula

```
C_A^{min,full}(beta_W) = max(C_A^{min,gi}(beta_W), 1/lambda_min^perp(beta_W)),
```

and Theorem 2 concludes `C_A^{min,full}(beta_W) >= 1 + 3 beta_W^2/(8 n') + O(beta_W^4)`. That formula is false in general: in the proved four-block decomposition `A'^perp = W + K_g`, we have `Q = I`, `P = 0`, `T_c != 0` on `W`, and `L'` need not preserve `W` and `K_g` separately. An independent exact 1D Z2 `4 -> 2` check (`checks.py` §D, weights `(3,1)`) reproduces `Q g_0 = g_0`, `P g_0 = 0`, `T_c g_0 != 0` and the `W`-block floor `6/7`, confirming that `Q = T_c = 0` on `A'^perp` is false.

Consequences for gauge-compression and actual-Wilson H2 source fidelity:

1. **`1/lambda_min^perp` is not the full-space `C_A` floor.** In (1.1), the `K_g` block gives the condition `C - C_A^{-1} I >= 0` (i.e. `C_A >= 1/lambda_min(C)` where `C = L_{KK}` is the compression `P_{K_g} L' P_{K_g}`, not the full restriction to `A'^perp`), and the `W` block adds the coupled Schur condition involving `B` and `T_W`. The complement eigenvalue `lambda_min^perp` is an infimum over `W + K_g`; it is not the exact full-space pure-fibre threshold when `L_{WK} != 0`, and `W` also constrains `C_B`. Therefore Report B's title and one-line summary identifying `1/lambda_min^perp` as "the full-space block-spin H2 `C_A` floor" overstate the result; Report B's third inequality and its `C_A^{min,full}` corollary must be withdrawn as stated. The campaign dossier already records generic withdrawal of full-space floor corollaries resting on the two-block identity; this audit pins the exact affected formulas in Report B Theorem 2 and §1 and removes the ambiguity.
2. **Certified replacement.** The single-link vector `k_e` lies in `K_g`, so its Rayleigh quotient bounds the compressed `K_g` block from above:
   ```
   lambda_min(L_{KK}) <= 1 - 3 beta_W^2/(16 n') + O(beta_W^3),
   C_A^{min,full}(beta_W) >= 1 + 3 beta_W^2/(16 n') + O(beta_W^3).                        (4.1)
   ```
   This bound is rigorous and strictly above `1` for small `beta_W > 0`; it replaces Report B's unsupported `3/(8 n')` full-space floor coefficient with the weaker certified `3/(16 n')` coefficient. The exact small-coupling coefficient of `C_A^{min,full}` (equivalently of the `K_g` compressed block, and whether the `W`-`K_g` coupling modifies the leading coefficient) remains **open**.
3. **`C_A^{min,full} > 1` survives independently.** The all-`beta_W > 0` strict inequality `lambda_min^perp < 1` from Report B Theorem 1 is a valid direct spectral statement on `A'^perp`; combined with the single-link `K_g` strict inequality it proves `C_A^{min,full} > 1` at every `beta_W > 0` without the two-block formula. What fails is only the quantitative identification of the full-space floor with `1/lambda_min^perp` and the displayed `3/(8 n')` full-space coefficient.
4. **No actual-Wilson overclaim is needed.** None of these finite-torus, fixed-`beta_W`, small-coupling statements proves or refutes all-`beta_W`/all-tori actual-Wilson `(H2)`, full-space `(H2)`, or `(H2)_diag`; those remain **open**. In particular, a small-`beta_W` bound `C_A^{min,full}(beta_W) > 1` is not a uniform obstruction and does not contradict the finite-volume H2 theorem whose allowed constants depend on `beta_W`.

---

## 5. Other gauge-compression / actual-Wilson source-fidelity checks

1. **Four-block criterion (Report A Theorem 1, Report C §2).** Survives; independently checked in the 1D Z2 witness (`checks.py` §D: `Pi` commutes with `L'` and `T_c`, `Q g_0 = g_0`, `P g_0 = 0`, `T_c g_0 != 0`, `W`-floor `6/7`). The coupled Schur criterion (1.1) is the correct theorem.
2. **Universal `lambda_min^perp <= 1` (Report C §3).** Survives. For any gauge-invariant law and mean-zero single-link `f(U_e)`, `Pi f = 0` and exactly `n'^4` cubes contain `e`; each term `(I-P'_x)` contributes at most `||f||^2`, giving `<f,L'f> <= ||f||^2`. At product Haar, `lambda_min^perp = 1` exactly.
3. **Product-Haar `beta_W = 0` gaps and small-coupling H2 continuation (Report A Theorem 2(1)-(2)).** Survive. The `beta_W = 0` four-block lower bounds give strictly positive quadratic forms for `C_A > 1`, `C_B > 1` on full space and for `C_A' = (n'+1)/(n'+2)`, `C_B' = 3/2` on `A'`; bounded-density conjugation gives operator-norm convergence of all conditional expectations on a fixed finite torus, hence `beta_1 > 0` depending on the fixed torus and fixed constants. The proofs are non-uniform in torus/cube size and make no weak-coupling/infinite-volume claim. The `beta_W = 0` gauge-invariant sharp semidefinite floor is `n'/(n'+2)`; `(n'+1)/(n'+2)` is a valid non-sharp strict-gap choice, so the two displayed values in the literature are consistent only when that distinction is kept. Do not quote `(n'+1)/(n'+2)` as `C_A^{min,gi}`.
4. **Scope and quantifiers.** All actual-Wilson all-`beta_W`/all-tori `(H2)`, `(H2)_diag`, uniform-in-torus constants, uniform `lambda_min^perp` lower bounds, and tower conclusions remain **open**. The pure-link layered separators and finite-group counterexamples do not touch actual 4D SU(2) Wilson H2. The `W`-dominance question for actual Wilson remains **open**.

---

## 6. Reproducible exact checks

`checks.py` is pure standard-library, deterministic, exact `Fraction`/integer arithmetic; `checks.log` records **117 PASS / 0 FAIL** (exit 0). Sections:

| Section | Certified content | Result |
|---|---|---|
| A | Quaternion/SU(2) Haar moments, Weingarten coefficient `(1/2) tr A`, `E[(tr U)^2]=1`, per-visible-plaquette variance `beta^2/16` | PASS |
| B | 4D cube/anchor enumeration for `n' = 2,3,4,6,8`: `n'^4` anchors, `3 n'^3` single-star visible incidences, corner `3`, zero pair-star visibility for fixed `e`; 18 star plaquettes with `12 x n'^3`, `6 x n'^2`; outside-support eigenvalues `1/n'`, `2/n' - 1/n'^2` | PASS |
| C | Coeff comparison `3/(4n'^4) != 3/(16n')` with ratio `n'^3/4`; enumeration recovers `3/(16n')`; optimized complement `c2=3/(8n')`; dominance over pair; corner `3/16` vs `3/4` factor 4; repaired strict `rho<1` | PASS |
| D | Independent 1D Z2 `4->2` exact four-block witness: `Q g_0=g_0`, `P g_0=0`, `T_c g_0 != 0`, W-floor `6/7`; refutes two-block identity | PASS |
| E | Pair-star 16x16 rational contraction `G=(1/1024)I`, `H=(1/16)I`, eigenvalue `1/64`, simplified `c_pair=1/[32n'(2n'-1)]` | PASS |

Reproduce from the report directory with the pure-stdlib script `checks.py`; the log file contains every exact PASS line.

---

## 7. Ledger status changes and errata register

- **Actual-Wilson H2 entry:** Report A Theorem 2(3) displayed coefficient `3/(4n'^4)` and proof step `3 beta_W^2/4` at a corner are **refuted**; exact fixed single-link expansion is `1 - 3 beta_W^2/(16n') + O(beta_W^3)`. The qualitative strict inequality `<1` and `C_A^{min,full} > 1 > C_A^{min,gi}` survive (with corrected proof/constants). Finite fixed-torus small-coupling actual-Wilson H2 on `A'` and full space is **confirmed** with its stated scope; all-`beta_W`/all-tori `(H2)` and `(H2)_diag` remain **open**.
- **Gauge-compression entry:** Four-block decomposition/criterion and universal `lambda_min^perp <= 1` **confirmed**. Direct complement spectral statements **confirmed**: `lambda_min^perp < 1` for `2 <= n' < M`, all `beta_W > 0`, and the optimized small-coupling expansion `lambda_min^perp = 1 - 3 beta_W^2/(8 n') + O(beta_W^4)` on legal finite tori. Full-space floor corollary `C_A^{min,full} >= 1 + 3 beta_W^2/(8 n') + O(beta_W^4)` **withdrawn** as resting on the false two-block identity; exact full-space/`K_g` coefficient **open**; certified replacement floor `1 + 3 beta_W^2/(16 n') + O(beta_W^3)` from the single-link `K_g` trial. Uniform `lambda_min^perp` lower bounds and low-`K` compact-`A'` control remain **open**.
- **Source hygiene:** Report B's stale `checks.py` docstring `c2=3/(16 n')` vs executed body/report `3/(8 n')` should be corrected to avoid conflating fixed-trial and optimized coefficients.

---

## 8. Credits and scope ceiling

Internal predecessors only: the gauge-compression programme, four-block compression correction and exact 1D/2D `W`-floor witnesses, product-Haar H2 frontier and small-coupling actual-Wilson H2 theorem, complement spectral-floor calculation, corrected single-link/optimized coefficient audit, and the consolidated campaign dossier. No external material copied; all computations are self-contained pure standard-library exact arithmetic. No actual 4D SU(2) Wilson all-`beta_W`, uniform-in-torus, continuum, or mass-gap theorem is claimed; the finite-model and finite-torus statements are labelled at their exact scope.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
