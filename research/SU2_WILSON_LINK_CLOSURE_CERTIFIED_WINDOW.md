# Explicit Coupling Window and Certified Fourier-Interval Bounds for the 4D SU(2) Wilson Single-Link Closure No-Go

**One-line summary:** Rigorous rational interval arithmetic turns the local 4D SU(2) Wilson single-link non-closure theorem into an explicit certified coupling window 0 < |beta| <= 2/25 with positive certified Fourier-coefficient intervals and tamper-rejection tests.

## Result

Let Lambda_L = (Z/LZ)^4, L >= 4, with SU(2) link variables and the actual Wilson weight

    w_beta({U}) = exp( (beta/2) * sum_P chi_{1/2}(U_P) ),

where chi_{1/2}(U) = tr_fund(U). Fix one link g and integrate it out. Its marginal weight on the remaining links is W_beta.

**Theorem (certified).** For every L >= 4 and every real beta with 0 < |beta| <= 2/25, the exact single-link marginal W_beta is not of single-plaquette Wilson form

    log W_beta = C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)

for any constant C(beta) and any real per-plaquette couplings b_P(beta).

This is a local finite-torus, small-coupling statement on the actual 4D SU(2) Wilson weight. It is not a continuum-limit, infinite-volume, mass-gap, or Clay theorem.

## Mechanism

The decimated link lies in exactly 6 plaquettes, giving C(6,2) = 15 pair loops gamma_pq = B_p B_q^{-1}, each using 6 distinct links and avoiding g. On L = 4 the 15 loop edge sets are pairwise distinct, and every remaining plaquette shares at most 2 links with a loop, so every remaining plaquette character is orthogonal to the six-link trace mode T_gamma = chi_{1/2}(U_gamma). The 15 loop characters are orthonormal.

For x = beta/2, the local integral is Z_g = integral dg prod_{p=1}^6 exp(x chi_{1/2}(g B_p)). With V = Z_g/c_0^6 - 1 and r_j = c_j/c_0, the pair-loop part is

    V_2 = (r_{1/2}^2 / 2) * sum_{p<q} chi_{1/2}(B_p B_q^{-1}),

so <V_2, T_gamma> = r_{1/2}^2/2 = x^2/2 - x^4/6 + x^6/18 + ... = beta^2/8 + O(beta^4).

## Certified rational bound

For t = |x| <= 1/4 define the exact rational majorants

    A_ub(t) = 1 + (t^2/2)/(1 - t^2/6),
    E(t)    = 1 + t + t^2/2 + (t^3/6)/(1 - t/4),
    c(t)    = 1/(1 - t^2/3).

The Bessel series give, for every spin j > 0 with n = 2j+1 >= 2,

    |r_j(x)| <= c(t) t^{n-1}/(n-1)!,
    t / A_ub(t) <= |r_{1/2}(x)| <= c(t) t.

From these, nonnegative rational bounds are derived for all subset contributions to V - V_2 of sizes 2, 3, 4, 5 and 6 (using Schur orthogonality and the vanishing of the three-fundamental integral). Calling their sum delta,

    q = 15 (c(t) t)^2 + delta,
    |a(beta) - r_{1/2}(x)^2/2| <= delta + ((31/16)(c(t) t)^2 + delta) * q / (2(1 - q)),

where a(beta) = <log W_beta, T_gamma>. All majorants are increasing in t. At t = 1/25 (beta = 2/25) the exact rational evaluation gives q = 0.0244889... < 1, relative error 0.636109... < 1, and lower bound a(beta) >= 0.000290647... > 0. Therefore a(beta) > 0 for every real beta with 0 < |beta| <= 2/25. Any single-plaquette Wilson-form expression would have a(beta) = 0 identically, proving the theorem.

## Certified sample intervals

| beta | certified interval for a(beta) | leading beta^2/8 |
|---|---|---|
| 1/100 | [0.000012392571, 0.000012607325] | 0.0000125 |
| 2/125 | [0.000031287987, 0.000032711331] | 0.000032 |
| 1/25 | [0.00017083798, 0.00022913538] | 0.0002 |
| 2/25 | [0.00029064708, 0.0013089281] | 0.0008 |

All arithmetic in the proof checks is exact rational arithmetic; decimal strings are print formatting only.

## Reproducible certificate and tamper tests

The certificate script is deterministic pure Python 3 standard library, reads no files, uses no network, and ends with `SUMMARY PASS=34 FAIL=0` (exit 0). It verifies the torus incidence and Fourier support, the exact character series and leading beta^2/8, the rational Bessel majorants, the certified window 0 < |beta| <= 2/25, the four sample intervals, and 10 corruption tests. The tamper tests require rejection of a zeroed leading coefficient, an inflated lower Bessel bound, a radius outside the proved range, q = 2, a zero lower endpoint, a zero leading term, an altered remainder term, swapped interval endpoints, and a factor-2 beta/x conversion error.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
