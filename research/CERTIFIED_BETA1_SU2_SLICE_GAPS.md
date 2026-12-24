# Certified interval bounds and gap ordering for the beta=1 four-dimensional SU(2) Wilson 1^3 truncated transfer slice

**Summary.** For the truncated gauge-invariant SU(2) trion tensor-operator transfer matrix on spatial torus \(1^3\) at \(\beta=1\), representation cutoff \(n_{\max}=4\), and \(N5\) quadrature, we produce a machine-checkable exact-rational interval certificate that binds by SHA-256 to the stored truncated-spectrum dataset. It certifies strict vacuum ground, 14 strict spectral gap-ordering inequalities \(E_{w=1,0}<E_{w=2,0}<\Delta_0<E_{w=3,0}\), per-sector single-time trace dominance of the zero-flux sector, single-time total-trace flux dominance \(X_1>c\), and \(X_T\le c\) for every integer Euclidean time \(T\ge10\). An independent verifier recomputes every number from the raw stored tokens and constants, and a 27-case corruption suite rejects every tampered certificate field and tampered-source forgery.

**Scope.** These are certified finite-volume truncated-slice statements on the \(1^3\) spatial torus at \(\beta=1\) (\(n_{\max}=4\), \(N5\) quadrature), conditional on the recorded \(10^{-10}\) relative accuracy of the stored double tokens. They are not principal-box, continuum, thermodynamic-limit, or mass-gap statements. Quantitative sector gaps and flux-vacuum ordering for the untruncated four-dimensional SU(2) Wilson theory at the principal box along \(\beta_N\to\infty\) remain open.

## 1. Dataset and certificate

The source dataset (SHA-256 `16f91333c2d3c4ac2c145a1bef2e40ef6e3c4586cc088c52f43342dd2098c11d`) stores, for each of the eight \(\mathbb Z_2^3\) parity sectors \(e=(n_1\bmod2,n_2\bmod2,n_3\bmod2)\), the truncated gauge-invariant singlet-space dimension \(285,192,192,192,134,134,134,96\), the five largest printed eigenvalues, and traces at temporal powers \(n=1,2,4\). All interval endpoints in the certificate are exact integers scaled by \(Q=10^{70}\), representing exact rationals \([lo/Q,hi/Q]\). The single model-accuracy assumption is that each stored double token lies within relative factor \(1\pm10^{-10}\) (`PAD=1e-10`) of the exact truncated-matrix value; it is recorded in the certificate.

## 2. Method

1. **Outward-rounded interval arithmetic.** Integer-scaled interval operations at \(Q=10^{70}\) compute additions, products, quotients, integer powers, and exact-rational scalings with floor/ceiling outward rounding. The exponential and modified-Bessel functions \(c_n(\beta)=2I_{n+1}(\beta)/\beta\) are enclosed by their exact positive Taylor series with explicit geometric tail bounds, so \(\delta=e^{1/8192}-1\) and all transfer weights are certified intervals.
2. **Truncation tails.** In the transfer factorisation \(T=D_c^{1/2}KD_c^{1/2}\) with \(\|K\|\le e^{3\beta}\), the complement operator norm is bounded by
   \(\mu_e=e^{3\beta}\max_i c_{n_i^{\mathrm{next}}(e_i)}\prod_{j\ne i}c_{e_j}\).
   The complement trace is bounded by an exact finite double sum over label triples with \(n_i\le16\) using exact singlet multiplicities, plus a union bound for at least one label above \(16\) using \((n+1)(m+1)(\ell+1)\) multiplicity growth and geometric \((n+1)c_n\) tails. Both \(\mu_e\) and the trace tail \(\delta_e\) are computed as rigorous intervals.
3. **Eigenvalue brackets.** For a positive self-adjoint block matrix \(T_e=\begin{pmatrix}A&B\\B^*&C\end{pmatrix}\) with \(A\) the truncated block and \(C=QT_eQ\), positivity gives \(B^*A^{-1}B\le C\) and hence \(\|B\|^2\le\|A\|\|C\|\); the resulting \(2\times2\) quadratic-form bound gives \(\lambda_P\le\lambda_F\le\lambda_P+\mu_e\), where \(\lambda_P\) is enclosed by the padded top-token interval. For the second vacuum eigenvalue a Ky Fan trace bound gives \(\lambda_2(F)\in[\lambda_2(A)_{\rm lo},\lambda_2(A)_{\rm hi}+\operatorname{Tr}(QT_0Q)_{\rm hi}]\).
4. **Ordering and time-threshold comparisons.** Every gap ordering is a single exact integer inequality between ratio-interval endpoints; no floating-point comparison is used in any proof step. Single-time trace bounds add the tail interval to each stored trace. Bounds on \(\theta_1=Z(1)/\lambda_0-1\) and \(\theta_2=Z(2)/\lambda_0^2-1\) together with the largest excited ratio upper bound \(r_*\) certify \(Z(T)/\lambda_0^T-1\le\min(\theta_1r_*^{T-1},\theta_2r_*^{T-2})\); if this is at most \(\delta\), then \(X_T\le c\).
5. **Exact linear-algebra witnesses.** The engine includes exact Sylvester leading-minor and all-principal-minor positive-semidefiniteness tests and exact Sturm-sequence root counting, exercised on fixed rational matrices/polynomials with exact root counts, plus negative controls and rejection of a root endpoint.

## 3. Certified results

Constants: \(c=1/8192\), \(\delta=e^c-1=1.220777633837710765\times10^{-4}\), \(PAD=10^{-10}\), \(Q=10^{70}\).

| sector | dim | truncated top \(\lambda_P\) | tail bound | certified gap \(E_{e,0}\) | certified ratio \(\lambda_{e,0}/\lambda_{0,0}\) |
|---|---:|---|---:|---|---|
| 000 | 285 | 5.2374618567..5.2374618578 | \(8.208\times10^{-5}\) | - | - |
| 100 | 192 | 1.7811663857..1.7811663860 | \(1.1542\times10^{-3}\) | 1.077921..1.078584 | 0.340077..0.340302 |
| 010 | 192 | 1.7810558539..1.7810558543 | \(1.1542\times10^{-3}\) | 1.077983..1.078646 | 0.340056..0.340281 |
| 001 | 192 | 1.7810558539..1.7810558543 | \(1.1542\times10^{-3}\) | 1.077983..1.078646 | 0.340056..0.340281 |
| 110 | 134 | 0.5783874426..0.5783874427 | \(2.7723\times10^{-4}\) | 2.202869..2.203364 | 0.110431..0.110486 |
| 101 | 134 | 0.5783874426..0.5783874427 | \(2.7723\times10^{-4}\) | 2.202869..2.203364 | 0.110431..0.110486 |
| 011 | 134 | 0.5783783896..0.5783783897 | \(2.7723\times10^{-4}\) | 2.202885..2.203380 | 0.110429..0.110484 |
| 111 | 96 | 0.1782157484..0.1782157484 | \(6.6589\times10^{-5}\) | 3.380224..3.380613 | 0.034027..0.034040 |
| neutral excited | - | 0.2900611471..0.2900611474 + trace tail | - | 2.892419..2.893516 | 0.055381..0.055442 |

Certified inequalities and thresholds:
- **Strict vacuum ground and weight-gap hierarchy:** all 7 nonzero sectors have top ratio strictly below 1; all 9 weight-1 versus weight-2 pairs, all 3 weight-2 versus neutral-excited pairs, sector 110 versus 111, and neutral-excited versus 111 are strictly ordered, giving \(E_{w=1,0}<E_{w=2,0}<\Delta_0<E_{w=3,0}\) (and, by transitivity, all weight-2 sectors below weight-3).
- **Single-time traces:** at \(n=1\), every nonzero sector trace is strictly below the zero-flux trace. The normalized total trace lies in \([3.1081567,3.1102354]\), so \(X_1=\log(Z(1)/\lambda_0)>c\) is certified without floating-point logarithms (\(Z(1)/\lambda_0>\exp(c)\)). The derived single-time quantities bracket \(z\in[0.176153,0.176232]\), \(p_{\rm flux}\in[0.621566,0.621845]\), \(q\in[1.642470,1.644413]\).
- **Time threshold:** \(\theta_1\le2.110235336\), \(\theta_2\le0.408389594\), \(r_*\le0.340302350\); hence \(X_T\le c\) for every integer \(T\ge10\) (and neither the \(\theta_1\) nor the \(\theta_2\) bound fires at \(T=9\)).

Previously quoted numerical values for this slice (e.g. \(E_{w=1}=1.07861\), \(E_{w=2}=2.20335\), \(E_{w=3}=3.38060\), \(\Delta_0=2.89350\), \(z=0.17617\), \(q=1.64265\)) all fall inside the certified brackets.

## 4. Independent verification and corruption tests

An independent verifier recomputes every interval, every ratio and every claim directly from the raw tokens, constants and source file; it trusts no stored derived field. The corruption suite tests 23 certificate mutations (schema, scaler, padding, model parameters, source hash, raw top and trace tokens, sector eigenvalue/tail/trace fields, \(\delta\), ratios, every claim flag/list, time threshold, derived observables, and engine witness fields) plus a tampered source copy, its hash change, and rejection of the forged certificate against the original source. The untouched certificate passes and all 26 tamper/forgery cases are rejected (27/27 controls pass). The full check log reports 60 passing checks and 0 failures, using only deterministic Python standard-library exact rational and decimal arithmetic.

## 5. Limitations and open inputs

The result is a certified computation on a fixed-volume truncated dataset at strong-coupling-scale \(\beta=1\) on a \(1^3\) spatial torus; quadrature error is not covered by the interval proof (\(N5\) cubic spread at \(\beta=1\) is documented up to \(\sim8.8\times10^{-4}\) in the dataset documentation), while truncation-tail error is certified. It supplies no principal-box, continuum, or thermodynamic-limit value. The missing dynamical input for the full theory remains a uniform-in-cutoff principal-box bound on the neutral trace and twisted-ratio defects together with sector-resolved convergence to the fixed physical box.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
