# Independent referee report: bounded-density all-coupling H2 and exact campaign constants

**Scope.** This report independently replicates and referees the strongest current results on actual four-dimensional SU(2) Wilson lattice `(H2)`, four-block gauge compression, and the exact constant corrections in the layered separator/`BP_loc` programme. Actual-Wilson results proved here are for fixed finite tori only, with explicit constants that grow with volume and coupling; no torus-uniform, continuum, or mass-gap claim is made. Model-class and finite-algebra results are kept at their stated scope.

## 1. Verdict at a glance

- **All-coupling fixed-torus actual-Wilson `(H2)` - PASS, proved (referee-sharpened constant).** On every fixed legal four-dimensional torus and every `beta_W >= 0`, the actual SU(2) Wilson measure satisfies full-space and gauge-invariant `(H2)` with `C_A = C_B = M/m <= exp(2 beta_W P) = exp(12 beta_W M^4)` (or `2 exp(12 beta_W M^4)` for strict constants), where `m,M` are the minimum and maximum of the Wilson density relative to product Haar and `P = 6 M^4`. This improves the claimed `2 exp(24 beta_W M^4)` by one power of the density ratio. Constants are non-uniform in volume and coupling; uniform-in-torus/all-coupling `(H2)` and `(H2)_diag` remain open.
- **Rung-uniform intermediate-law one-step `(H2)` - PASS.** Pushforward by the straight dyadic block map preserves Haar, and conditional expectation preserves the density range `[m,M]`; every intermediate blocked law on a fixed top torus has density ratio at most `M/m` at its own scale and obeys one-step full-space and gauge-invariant `(H2)` with the same constants. Summable `C_B` excess (bounded dyadic product) is still missing, so this does not close `(H2)_diag`.
- **Independent exact replication - 136 checks, 0 failures.** From-scratch pure-stdlib rational/enumeration checks confirm the phase-selection counterexample `1/10 > 1/16` (raw `2^16` link enumeration), the D8 coherent-sum erratum `Lambda^2 = 1/4` versus single-mode norms `1/8, 1/32`, the four-block `W` floors `2/3` (Haar) and `6/7` (weights `(3,1)`), the single-link coefficient `3/(16 n')` replacing `3/(4 n'^4)`, the sharp zero-coupling margin `1+2/n'` replacing `(1+1/n')^2`, and the zero-coupling gaps with `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`.
- **Sibling results.** Independent reruns of the three companion check suites passed with 69, 88, 90, and 117 checks respectively (0 failures). One companion `K_g`-block floor theorem (`C_A^{min,full} >= 1/lambda_min(L_{KK})`) is accepted as exact algebra plus an actual-Wilson trial; its weak- and small-coupling asymptotics are conditional on inherited analytic coefficients.

## 2. Bounded-density lemma and its sharpened form

Let `nu` be product Haar on the links of a finite torus, `rho = dmu/dnu` with `0 < m <= rho <= M`, and `R = M/m`. For each cube `V_x`, let `P_x` be conditional expectation given links outside `V_x`, and `L' = n'^{-d} sum_x (I - P_x)`. For `f` with `mu(f)=0`:

1. `⟨f,(I-P_x^mu)f⟩_mu = inf_{g in F_x} ∫ |f-g|^2 rho dnu >= m inf_{g in F_x} ∫ |f-g|^2 dnu = m ⟨f,(I-P_x^0)f⟩_nu`.
2. Summing gives `⟨f,L'_mu f⟩_mu >= m ⟨f,L'_0 f⟩_nu >= m Var_nu(f)`, because the product-Haar ANOVA decomposition diagonalises `L'_0` with eigenvalue `#{x: V_x meets S}/n'^d >= 1` on every nonempty link subset `S` (a fixed link lies in `n'^d` cubes).
3. With `c = E_nu[f]`, `Var_nu(f) = E_nu[(f-c)^2] >= M^{-1} E_mu[(f-c)^2] = M^{-1}(E_mu[f^2] + c^2) >= M^{-1} E_mu[f^2]`, using `E_mu[f]=0`.

Thus `L' >= R^{-1} I` on mean-zero `L^2(mu)`. Since `0 <= P <= I` and `0 <= T_c <= I` with `P+T_c <= I`, taking `C_A = C_B = R` (or `2R`) yields full-space and gauge-invariant `(H2)`. Applying this to the Wilson density `exp((beta_W/2) sum_p tr U_p)` gives `R = exp(2 beta_W P) = exp(12 beta_W M^4)`.

An early implementation snapshot of the accompanying verification suite had two indexing/normalization defects (`56 pass, 7 fail`); both were repaired before final rerun (`69 pass, 0 fail`), and the independent implementation agrees with every corrected exact testbed, including the sharper `R^{-1}` bound.

## 3. Independently replicated errata and constants

| Claim | Independent result |
|---|---|
| Layered phase-selection bound `||P_x phi||^2 <= m^4` | Refuted exactly: `m^2 E[delta_out^2] = 1/10 > 1/16 = m^4` at `M=4, n=2, m=1/2` by raw `2^16` enumeration; posterior ladder `1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033`; `K=1` is the degenerate `1/16` case; `rho_240` approaches `1` |
| D8 `n'`-link response single-mode norm vs operator norm | Single chain modes have norm squared `1/8` (`n'=2`), `1/32` (`n'=4`); coherent normalized sum reaches `Lambda^2 = 1/4` in both (ratio `2, 8`). With `rho_1=1/16`, `rho_8 > 1/8`, hence `m^2 Lambda^2 rho_8 > 1/512 = m^2 beta_4^2` at legal `m=1/4` |
| Two-block full-space identity `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)` | Refuted by exact 1D Z2 four-block counterexample: `W` is 2-dimensional, `Q=I, P=0, T_c != 0` on `W`, generalized `W`-floors `2/3` (Haar) and `6/7` (weights `(3,1)`), second root `2/5`; correct criterion is the coupled four-block `W-K_g` Schur condition |
| Single-link small-coupling coefficient | Exact sharp quotient `1 - 3 beta_W^2/(16 n') + O(beta_W^3)` from `n'^4` cubes per link and `3 n'^3` crossing incidences with per-plaquette Weingarten factor `beta^2/16`; `3/(4 n'^4)` is a loose upper bound and wrong as equality |
| Zero-coupling sharp `BP`/`BP_loc` margin | A plaquette has three distinct link-base sites; anchor union `n'^3(n'+2)`, quotient `1+2/n'` (`2, 5/3, 3/2, 5/4` at `n'=2,3,4,8`), refuting `(1+1/n')^2` whose four-vertex count overcounts by `1/n'^2` |
| Zero-coupling gap constants | `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`; gauge-invariant gaps `3/10, 4/21, 5/36 > 0` for `n'=4,6,8`; `lambda_min^perp <= 1` survives; rates `63/64` (legal `m=1/4`), `15/16` (boundary), `323/324` (adjoint `m=1/6`), `3/4` (sign `m=1/2`) |

## 4. Scope and open targets

- **Proved at fixed finite torus, all coupling:** actual-Wilson `(H2)` on full `L^2` and on gauge-invariant `A'` with explicit density-ratio constants; one-step `(H2)` for every intermediate blocked law on a fixed tower.
- **Remaining open:** torus/coupling-uniform `(H2)`; `(H2)_diag` (needs summable `C_B` excess / bounded dyadic product); actual-Wilson `(H1)`, `BP(n0,varpi)`, `BP_loc`; uniform positive lower bound for `lambda_min_perp`/`L_{KK}`; `(X_avg)`, `(BL)`, UV-wing, `E`/FVC, continuum and mass gap.
- **Consumer note:** replace "fixed-torus small coupling only" by "fixed finite torus, all `beta_W >= 0`, non-uniform constants" when citing fixed-torus actual-Wilson `(H2)`; keep every torus-uniform, continuum and mass-gap leaf explicitly open. Stale citations to the old `3/(4 n'^4)` coefficient, the single-mode `beta_{n'}` rate, and `(1+1/n')^2` should be retired in favour of the corrected constants above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
