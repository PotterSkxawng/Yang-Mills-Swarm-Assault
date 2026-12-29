# Certified rational interval table for the stored 4D SU(2) 1^3-slice twisted ratios and neutral trace at beta = 1.5, 2.0

## Integrator card

- **Exact claims/labels.**
  1. `PROVED-CONDITIONAL` (on the stored truncated spectrum tokens: repeated eigenvalues of the nmax=4 transfer operator at beta=1.5 and 2.0, padded by `+-1e-10` relative for diagonalizer rounding, with the Perron eigenvalue fixed to 1).  Exact rational interval enclosures for all eight sector traces `Z_e`, the total trace `Z`, all sector probabilities `p_e`, the neutral trace `z=Z_0-1`, `p_flux=1-p_0`, all seven twisted ratios `r_k=sum_e chi_e(k)p_e`, all deficits `d_k=1-r_k`, and `X=log Z` at beta=1.5 and 2.0.  Certified decisions (all strict, no endpoint ambiguity): the exact cubic linear criterion `(B0): z+(1+delta)p_flux<=delta` **fails** at both couplings with `LHS/delta > 9776.4` (beta=1.5) and `> 13483.6` (beta=2.0); the neutral bound `z<=delta` alone fails by `>3646.5x` and `>6865.1x`; `p_flux<=P=delta/(1+delta)` fails; `max_k r_k <= 0.231440171491 < r_min = 0.999755874276` at beta=1.5 and `<=0.130677856921 < r_min` at beta=2.0; `p_0 < 1/2 < p_flux`; `X in [1.747464306417, 1.747464306583]` and `[2.258339939908, 2.258339940088]`, both far above `c=1/8192`.
  2. `PROVED` exact rational algebra on the stored rational midpoints: Walsh inversion `p_e=(1/8)sum_k chi_e(k)r_k` has exactly zero residual on all 8 sectors at both couplings; `sum_{k!=0}d_k=8p_flux` and `sum_e p_e=1` are exact; every residual interval contains 0; the `c`-level threshold ladder `r_min<r_c<r_all<r_13<r_23<r_1c<1` is re-derived with exact rational Taylor brackets (`delta` bracket width `9.43e-124`).
  3. `PROVED` audit: all 11 nine-decimal values quoted by the earlier finite-slice extraction at each coupling lie within `0.5e-9` of the certified intervals (maximum distance `1.87e-10` at beta=1.5 and `4.42e-10` at beta=2.0); no digit erratum found.  The stored `eig_norm * global_top_raw` agrees with the stored `eig_raw` column to `1.72e-16` relative.
  4. `PROVED` error-budget lower bound: the stored spectrum is not cubic-symmetric at the displayed precision.  The weight-1 and weight-2 orbit outlier intervals are strictly disjoint from the two common orbit members, giving certified relative spread lower bounds `3.2675e-5` (weight 1) and `1.3326e-4` (weight 2) at beta=1.5, and `1.2634e-4` and `3.0027e-4` at beta=2.0.  Because the exact cubic 1^3 transfer operator is permutation invariant, this is a certified lower bound on non-roundoff (quadrature) error in the stored tokens, exceeding the `1e-10` diagonalizer pad by 5-6 orders of magnitude.
  5. `PROVED` common-scaling robustness radius: scaling every excited stored eigenvalue by a common factor `lambda` (Perron fixed to 1), the unique root `lambda_*` of `(B0)` satisfies `lambda_* in [2.575464344545e-5, 2.575464347387e-5]` at beta=1.5 and `lambda_* in [1.424944565542e-5, 1.424944566253e-5]` at beta=2.0 (certified by exact rational sign bisection).  Thus `(B0)` holds only after reducing all excited eigenvalues below `~2.58e-5` (factor `>38827`) or `~1.42e-5` (factor `>70178`) of their stored values; the neutral-only radius `delta/z_0` is `2.7423e-4` / `1.4567e-4`.
  6. `PROVED` moment checks: the sector Hausdorff-moment inequalities (absolute monotonicity, log-convexity / 2x2 Hankel PSD, second-difference positivity, finite-rank bound) hold interval-certified for `Z_e(T)`, `T=1,2,3`, in all 8 sectors and in total at both couplings; the multi-time twisted inequality at `T=2` holds with `R_2 in [1.820537281228, 1.820537282678]` (beta=1.5) and `[1.818912264203, 1.818912266166]` (beta=2.0).
  7. `ERRATUM/OPEN`: the stored q6 spectrum table carries **no rigorous quadrature error bound**; exact interval quadrature is `OPEN`.  Every interval above is conditional on the stored q6 tokens, not an interval enclosure of exact quadrature or continuum Wilson transfer eigenvalues.  Actual 4D SU(2) Wilson principal-box `z_N(s), r_{k,N}(s)` and the moving-box tuned target remain `OPEN`.
- **Scope:** finite-slice certified post-processing only: spatial `1^3` torus, `nmax=4`, q6 grid, `beta=1.5` and `2.0`, 1359 states per coupling (285 vacuum + 3x192 + 3x134 + 96).  Not a principal box, not a continuum limit, not an anisotropic-box switching claim.  No toy/model result is presented as actual principal-box Wilson dynamics.
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4` (certified bracket width `9.43e-124`); `P=delta/(1+delta)=1.2206286222255873e-4`; `r_min=0.999755874275555`, `r_c=0.999837249517037`, `r_all=0.999860499586031`, `r_13=0.999877937137777`, `r_23=0.999902349710222`, `r_1c=0.999918624758518`; padding `1e-10` relative; `lambda_*` and `R_2` brackets above.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, exact `Fraction` interval arithmetic), `checks.log` (`SUMMARY PASS=98 FAIL=0`), `certified_slice_table.json` (18-digit certified endpoints and decision data).
- **One-line public summary:** Exact rational interval certificates on the stored SU(2) Wilson 1^3-slice spectra at beta=1.5, 2.0 show z = 0.445/0.838 and max r_k = 0.231/0.131, decisively far from the cubic `(B0)` window, with a certified quadrature-error lower bound, exact moment checks, and an explicit missing quadrature-bound error budget.
- **Opening exploited -> result -> ledger status change.**  Opening exploited: the certified interval post-processing opening for the stored beta=1.5/2.0 1^3-slice spectra, the earlier 9-decimal twist/neutral extraction, and the sector Hausdorff-moment inequalities.  Result: exact rational interval table, exact Walsh/threshold/moment certificates, certified `(B0)` failure and robustness radius, certified cubic-spread quadrature-error lower bound, and an explicit quadrature-bound erratum.  **Ledger item moved:** the finite-slice layer of the principal-box actual-Wilson twisted-partition-ratio and neutral-trace target moves from "floating-point numerical extraction" to "certified rational interval table conditional on stored truncated tokens, with exact decision certificates and quantified error budget"; actual-Wilson principal-box values remain `OPEN`.
- **Consumer:** campaign flux/twist ledger finite-slice row; the missing-dynamical-input/missing-error-bound statement; downstream twisted-ratio and sector-gap lanes; public research record.

---

## 1. Setting and exact dictionary

Work on the spatial `1^3` torus at fixed time depth, with normalized positive self-adjoint Wilson transfer operator `R` and commuting center-twist unitaries `C_k`, `k in K=F_2^3`.  Define the sector traces and probabilities

`Z_e = Tr(Pi_e R) >= 0`, `Z = sum_e Z_e`, `p_e = Z_e/Z`, `z = Z_0 - 1 >= 0`,

`r_k = Tr(C_k R)/Z = sum_e chi_e(k) p_e`, `d_k = 1 - r_k`, `p_flux = 1 - p_0 = (1/8) sum_{k!=0} d_k`,

where `chi_e(k)=(-1)^{e.k}`.  Exact Walsh inversion gives `p_e = (1/8) sum_k chi_e(k) r_k` (with `r_0=1`) and the exact identity

`X := log Z = log[(1+z)/(1-p_flux)] = log[(1+z) 8/(8-D)]`,  `D = sum_{k!=0} d_k = 8 p_flux`.

For any `x>0`, with `delta_x = e^x - 1`, the polynomial identity

`X <= x  <=>  z + (1+delta_x) D/8 <= delta_x  <=>  z + (1+delta_x) p_flux <= delta_x`

holds for every finite transfer datum.  In particular at `x=c=1/8192` the exact cubic criterion `(B0)` is

`z + (1+delta) p_flux <= delta`,  `delta = e^{1/8192}-1`.

Everything in this report is finite-slice algebra plus exact rational arithmetic; no dynamical input at a principal box is used or claimed.

## 2. Data and exact rational interval arithmetic

The stored spectrum table (`n4_q6_b15_b20_raw.csv`) contains 2718 eigenvalue rows: two couplings `beta=1.5, 2.0`, eight center sectors `e in F_2^3` with dimensions `285, 192, 192, 192, 134, 134, 134, 96` (total 1359), ranks `0..d_e-1`, stored normalized eigenvalue `eig_norm` (normalized by the global Perron eigenvalue), stored raw eigenvalue `eig_raw`, and gap.  Every decimal token is parsed as an exact rational (`Fraction`).  For each excited stored eigenvalue `v` we use the interval `[v(1-epsilon), v(1+epsilon)]` with `epsilon=10^-10`; the Perron eigenvalue (vacuum rank 0) is fixed to exactly 1.  This `+-1e-10` relative pad is the diagonalizer-rounding convention of the seed finite-slice certificate; doubling it to `2e-10` leaves every conclusion unchanged (control check).

All certified operations are exact rational interval operations: addition/subtraction, positive-interval multiplication/division, nonnegative integer powers, and sign-correct scaling.  `delta` is enclosed by a 24-term Taylor polynomial plus geometric tail; `log Z` is enclosed with an exact rational `atanh` series using `log x = k log 2 + 2 atanh((m-1)/(m+1))` after range reduction `m in [1,2)`.  No floating-point value enters any certified assertion; Decimal/float conversions are used only to print tables.

## 3. Certified interval table

Exact 18-digit endpoints are in `certified_slice_table.json`; the tables below display rounded interval endpoints.  Sectors are written as `e_1 e_2 e_3`; twist `k` has bits `(k_0,k_1,k_2)` with `k_0` the first coordinate, matching the ordering `r_1,...,r_7` of the earlier extraction.

### 3.1 Global quantities

| beta | `Z` | `z=Z_0-1` | `p_0` | `p_flux` |
|---:|---|---|---|---|
| 1.5 | [5.7400292516086, 5.7400292525566] | [0.4451588311873, 0.4451588312763] | [0.2517685481383, 0.2517685481953] | [0.7482314518047, 0.7482314518617] |
| 2.0 | [9.5671938601148, 9.5671938618283] | [0.8380700695226, 0.8380700696903] | [0.1921221725062, 0.1921221725581] | [0.8078778274419, 0.8078778274938] |

`X = log Z` intervals: `[1.7474643064175, 1.7474643065827]` at beta=1.5 and `[2.2583399399082, 2.2583399400873]` at beta=2.0.  Both are far above `c=1.2207e-4`.

### 3.2 Sector probabilities

| sector `e` | beta=1.5 `p_e` | beta=2.0 `p_e` |
|---|---|---|
| 000 | [0.251768548138, 0.251768548195] | [0.192122172506, 0.192122172558] |
| 100 | [0.136586414333, 0.136586414382] | [0.133598685427, 0.133598685478] |
| 010 | [0.136581951390, 0.136581951440] | [0.133581807400, 0.133581807451] |
| 001 | [0.136581951390, 0.136581951440] | [0.133581807400, 0.133581807451] |
| 110 | [0.090775537512, 0.090775537545] | [0.106021302335, 0.106021302375] |
| 101 | [0.090775537512, 0.090775537545] | [0.106021302335, 0.106021302375] |
| 011 | [0.090787634649, 0.090787634682] | [0.106053140967, 0.106053141007] |
| 111 | [0.066142424910, 0.066142424935] | [0.089019781450, 0.089019781484] |

### 3.3 Twisted ratios `r_k` and deficits `d_k`

| k | beta=1.5 `r_k` | beta=1.5 `d_k` | beta=2.0 `r_k` | beta=2.0 `d_k` |
|---:|---|---|---|---|
| 1 | [0.231440171160, 0.231440171490] | [0.768559828510, 0.768559828840] | [0.130677856562, 0.130677856920] | [0.869322143080, 0.869322143438] |
| 2 | [0.231424902771, 0.231424903101] | [0.768575096899, 0.768575097229] | [0.130647935351, 0.130647935709] | [0.869352064291, 0.869352064649] |
| 3 | [0.090536923901, 0.090536924232] | [0.909463075768, 0.909463076099] | [0.041490127381, 0.041490127739] | [0.958509872261, 0.958509872619] |
| 4 | [0.231424902771, 0.231424903101] | [0.768575096899, 0.768575097229] | [0.130647935351, 0.130647935709] | [0.869352064291, 0.869352064649] |
| 5 | [0.090536923901, 0.090536924232] | [0.909463075768, 0.909463076099] | [0.041490127381, 0.041490127739] | [0.958509872261, 0.958509872619] |
| 6 | [0.090570044059, 0.090570044390] | [0.909429955610, 0.909429955941] | [0.041587560699, 0.041587561058] | [0.958412438942, 0.958412439301] |
| 7 | [0.048214515614, 0.048214515945] | [0.951785484055, 0.951785484386] | [0.020435836280, 0.020435836638] | [0.979564163362, 0.979564163720] |

All seven `r_k` are interval-certified strictly positive and strictly below `1/4`; `max_k r_k` is at most `0.231440171491` at beta=1.5 and `0.130677856921` at beta=2.0, versus `r_min=0.999755874276`.

### 3.4 Exact `(B0)` decision and threshold ladder

| beta | `(B0)` LHS `z+(1+delta)p_flux` | `delta` | `LHS_lo/delta_hi` | `z_lo/delta_hi` |
|---:|---|---|---:|---:|
| 1.5 | [1.1934816254141, 1.1934816255602] | 1.2207776338377e-4 | > 9776.40 | > 3646.52 |
| 2.0 | [1.6460465208828, 1.6460465211023] | 1.2207776338377e-4 | > 13483.59 | > 6865.05 |

Since `z_lo>delta_hi` already forces the LHS above `delta`, `(B0)` is decisively false on the stored slice at both couplings; the flux condition `p_flux<=P` also fails (`p_flux_lo/P_hi` about `6130` at beta=1.5 and `6619` at beta=2.0).  Exact Taylor brackets reproduce the inherited strict threshold ladder `r_min < r_c < r_all < r_13 < r_23 < r_1c < 1` to all quoted digits.

### 3.5 Walsh identities and quoted-digit audit

On exact rational midpoints (stored decimal tokens taken as exact), `p_e = (1/8) sum_k chi_e(k) r_k` has residual exactly 0 in all 16 sector-beta cases; all interval residuals contain 0; `sum_{k!=0} d_k = 8 p_flux` holds exactly with overlapping intervals; `sum_e p_e = 1` holds exactly.  All 11 nine-decimal values quoted per coupling by the earlier extraction (Z, p0, pflux, z, and r_1..r_7) lie within `0.5e-9` of the certified intervals: maximum distance `1.87e-10` (beta=1.5) and `4.42e-10` (beta=2.0).  No digit erratum was found.

## 4. Quadrature-error budget and certified cubic-spread lower bound

Two error sources are separated explicitly.

1. **Diagonalizer rounding.**  Covered by the `+-1e-10` relative pad on excited eigenvalues; doubling the pad to `2e-10` preserves `z_lo>delta_hi` at both couplings and changes no certified decision.

2. **Quadrature error.**  The stored tokens come from an n-point quadrature grid; no rigorous quadrature error bound is stored.  Exact interval quadrature remains `OPEN`.  This is recorded as an explicit missing-bound erratum: the table above certifies exact rational post-processing of the stored q6 truncated spectrum, not an interval enclosure of the exact nmax=4 transfer operator or of continuum Wilson eigenvalues.

As a quantitative error-budget diagnostic, the exact transfer operator on the cubic `1^3` spatial torus commutes with coordinate permutations, so the three weight-1 sectors must have equal `p_e` and the three weight-2 sectors must have equal `p_e`.  In the stored data the outlier intervals are strictly above the two common members (and the two common members overlap), giving certified relative spread lower bounds:

| beta | weight-1 outlier vs common (relative lower bound) | weight-2 outlier vs common (relative lower bound) |
|---:|---|---|
| 1.5 | (100) vs {(010),(001)}: `3.2675e-5` | (011) vs {(110),(101)}: `1.3326e-4` |
| 2.0 | (100) vs {(010),(001)}: `1.2634e-4` | (011) vs {(110),(101)}: `3.0027e-4` |

Under the `1e-10` diagonalizer pad, these certified disjoint intervals show the stored grid values carry non-roundoff (quadrature) error of at least these relative amounts, i.e. `10^5`-`10^6` times the pad.  The table therefore cannot be used as if the stored data were cubic-symmetric to `1e-10`; any symmetry-based extraction must carry this error budget.  The qualitative `(B0)` failure is nevertheless separated from this error scale by a huge margin: `z` alone exceeds `delta` by factors `3646` and `6865`, and the linear `(B0)` margin exceeds it by factors `9776` and `13484`.

## 5. Common-scaling robustness radius

To quantify how far the stored spectrum is from the target window, scale all excited eigenvalues (neutral excited and all flux-sector eigenvalues) by a common factor `lambda>=0`, keeping the Perron eigenvalue 1.  Then `z(lambda)=lambda z_0`, `p_flux(lambda)=lambda F_0/(1+lambda(z_0+F_0))`, and

`g(lambda) := lambda z_0 + (1+delta) lambda F_0/(1+lambda(z_0+F_0)) - delta`.

`g` is strictly increasing in `lambda` (`g'(lambda) = z_0 + (1+delta)F_0/(1+lambda(z_0+F_0))^2 > 0`), so there is a unique root `lambda_*`; `(B0)` holds exactly for `0<=lambda<=lambda_*`.  Using exact rational interval evaluations of `g` with the padded sums `z_0, F_0` and the `delta` bracket, sign bisection gives:

| beta | certified `lambda_*` interval | `1/lambda_*` (factor to reach boundary) | neutral-only `delta/z_0` interval |
|---:|---|---:|---|
| 1.5 | [2.575464344545e-5, 2.575464347387e-5] | > 38827.9 | [2.74234171731e-4, 2.74234171786e-4] |
| 2.0 | [1.424944565542e-5, 1.424944566253e-5] | > 70178.2 | [1.45665342074e-4, 1.45665342104e-4] |

Thus the stored slice would have to have all excited eigenvalues reduced below `~2.6e-5` (beta=1.5) or `~1.4e-5` (beta=2.0) of their stored values for `(B0)` to hold; even neutral excited eigenvalues alone would need reduction by factors `>3646` / `>6865`.  This is a sensitivity diagnostic, not a quadrature-error bound; honest interpretation is that the stored finite slice is far outside the target regime and no small perturbation can bring it into `(B0)`.

## 6. Moment and multi-time checks

Using the stored spectrum as the eigenvalue multiset of `R`, compute exact interval enclosures `Z_e(T)=sum_j lambda_j^T` for `T=1,2,3` (with `Z_e(1)` reproducing the row sums above) and total `Z(T)=sum_e Z_e(T)`.  For every sector and in total, all of the following hold interval-certified at both couplings:

- absolute monotonicity: `Z_e(2)<=Z_e(1)`, `Z_e(3)<=Z_e(2)`;
- log-convexity / 2x2 Hankel PSD: `Z_e(2)^2 <= Z_e(1)Z_e(3)`;
- second-difference positivity: `Z_e(1)-2Z_e(2)+Z_e(3)>=0`;
- finite-rank bound: `Z_e(1)^2/d_e <= Z_e(2)` with `d_e` the stored sector dimension (total `d=1359`).

For the multi-time twisted inequality at `T=2`, `R_2=Z(1)Z(3)/Z(2)^2` is interval-certified in `[1.820537281228, 1.820537282678]` (beta=1.5) and `[1.818912264203, 1.818912266166]` (beta=2.0), and `p_e(2)^2 <= R_2 p_e(1)p_e(3)` holds interval-certified for all 8 sectors.  These are consistency certificates for the stored positive spectrum; they do not supply the missing principal-box dynamics.

## 7. Reproducibility and labels

Run from the report directory:

```sh
python3 checks.py > checks.log
```

Pure Python 3 stdlib (`csv, json, os, sys, decimal, fractions`), deterministic, reads only the deposited spectrum CSV.  Final log: `SUMMARY PASS=98 FAIL=0`, exit code 0; writes `certified_slice_table.json`.  Sections: S0 constants/threshold ladder; S1 data structure/integrity; S2 certified intervals, Walsh identities, exact decisions, quoted-digit audit; S3 cubic-orbit spread and robustness radius; S4 moment/multi-time checks; S5 negative/robustness controls.

**Labels.** `PROVED-CONDITIONAL`: certified rational interval enclosures and exact decisions on the stored truncated spectrum under the stated `1e-10` diagonalizer pad.  `PROVED`: exact Walsh/threshold/moment algebra and rational-midpoint identities, quoted-digit audit, cubic-spread lower bound, common-scaling `lambda_*` brackets.  `ERRATUM/OPEN`: missing rigorous quadrature error bound for the stored q6 spectra; exact interval quadrature `OPEN`; actual 4D SU(2) Wilson principal-box twisted ratios, neutral trace and tuned-box target `OPEN`.  No actual principal-box, continuum, mass-gap or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
