# Exact finite-volume series and certified intervals for the 4D SU(2) Wilson one-site torus

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (exact finite-volume rational identity; actual 4D SU(2) Wilson action on the periodic 1x1x1x1 torus). With `Z(beta) = e^{-6 beta} Z'(x)`, `x = beta/2`, and `T = sum_{p=1}^6 Tr(U_i U_j U_i^{-1} U_j^{-1})`, the moments `M_n = int T^n dU` are exact rationals for `n = 0..10`: `1, 3, 43/2, 791/6, 5301/5, 24497/3, 9930033/140, 2445093/4, 420474017/75, 9035157829/175, 10841990853/22`. The exact `Z'(x)` coefficients `z_n = M_n / n!` and the exact `beta` series of `<P>(beta)` through order 9 are listed below.
  2. `PROVED` (certified rational interval enclosure; same finite-volume scope). Chebyshev-Bessel certification from moments through degree 10 gives, at `beta = 1`, `Z'(1/2) in [16.333603413866, 16.381568764716]`, `Z(1) in [0.040486955015, 0.040605849233]`, and `<P>(1) in [0.624357618303, 0.637929318031]`; at `beta = 1.1`, `Z'(0.55) in [23.970646519147, 24.133679930367]`, `Z(1.1) in [0.032608901364, 0.032830686806]`, and `<P>(1.1) in [0.638950218951, 0.668359947489]`. Exact rational endpoints are in `certify.log`; decimals shown are displays of those exact endpoints.
  3. `OPEN`: actual 4D SU(2) Wilson continuum existence, thermodynamic limit, mass gap, Osterwalder-Schrader/Wightman reconstruction and all Clay-problem statements. Nothing here is a continuum, infinite-volume or mass-gap result.
- **Scope:** actual 4D SU(2) Wilson lattice action on a periodic lattice with one site per direction (`L = 1` in all four directions), i.e. four SU(2) link holonomies `U_1..U_4` and six commutator plaquettes `[U_i,U_j]`. This is a finite-volume exact computation on a degenerate one-site torus, not the 2x2x2x2 or 4x4 physical box and not a continuum or thermodynamic statement. Because `L = 1`, each plaquette holonomy is a commutator and `<P>(0) = 1/4` is a finite-torus artifact; this number must not be used as a large-volume plaquette expectation.
- **Constants:** `N_p = 6`; `x = beta/2`; `|T| <= 12`; `a = 6 beta = x*12`; `T_0(u)=1, T_1(u)=u, T_k(u)=2u T_{k-1}(u)-T_{k-2}(u)`; `u = T/12`; `I_k(a) = sum_{m>=0} (a/2)^{2m+k}/(m! (m+k)!)`; single-plaquette character integral `J(n,0,...,0) = 1/(n+1)` for half-integer spin `j = n/2`.
- **Files:** `REPORT.md`; `certify.py` and `certify.log` (36 PASS, 0 FAIL); `series_parallel.py`, `engine_packed.py`, `series_10.json` and `series_10_par.out` (exact moment generation log); `series_8.json`, `series_8.out`, `certify_8.out` (lower-order cross-check).
- **One-line public summary:** Exact rational moment and Taylor coefficients plus certified Chebyshev-Bessel intervals for the partition function and plaquette expectation of the actual 4D SU(2) Wilson action on the one-site periodic torus (finite volume only).
- **Opening exploited:** prior-campaign synthesis identified finite-volume constructive QFT and exact actual-Wilson benchmark data as an unprotected starting point while every actual-Wilson bound remains open. This work supplies an explicit exact rational integration of the smallest periodic 4D Wilson cell using quaternion/S^3 moments and an independent SU(2) character-expansion series, then certifies beta ~ 1 values by rational interval arithmetic.
- **Ledger item moved:** finite-volume exact/computational support for constructive-input item C20-L1 and certified finite-volume table item C20-L6. Status change: C20-L1 remains `OPEN` (no proof of any Clay input); C20-L6 gains a complete certified finite-volume benchmark on the 1^4 cell (partial lane progress, no other box and no continuum inference).

## 1. Model and exact integration

On the periodic `1^4` torus, the Wilson partition function is
`Z(beta) = int prod_{l=1}^4 dU_l exp(-beta S_W) = e^{-6 beta} Z'(x)`,
where `x = beta/2`, `S_W = sum_{p=1}^6 (1 - (1/2) Tr U_p)`, and `U_p = U_i U_j U_i^{-1} U_j^{-1}` for the six unordered pairs `1 <= i < j <= 4`. Define `t_p = Tr U_p = 2 Re(q_i q_j q_i^{-1} q_j^{-1})` using unit quaternions `q_l = (a_l,b_l,c_l,d_l) in S^3`, and `T = sum_p t_p`.

Haar measure on SU(2) is normalized uniform surface measure on `S^3`. For nonnegative integers `p,q,r,s` with `P = p+q+r+s`,
`E[a^{2p} b^{2q} c^{2r} d^{2s}] = (2p-1)!! (2q-1)!! (2r-1)!! (2s-1)!! / (2^P (P+1)!)`,
and the expectation is zero if any exponent is odd. This follows by writing the sphere as a normalized Gaussian vector divided by its norm. Each `t_p` is a polynomial of degree 2 in each of its two link quaternions with integer coefficients (19 monomials per plaquette in the packed exponent representation). Integrating a polynomial in `S^3` variables is therefore exact rational arithmetic.

## 2. Exact character-expansion series through degree 10

For `chi_f(U) = Tr U`, the SU(2) character expansion of one plaquette Boltzmann factor is
`exp(x chi_f(U)) = sum_{n>=0} c_n(x) chi_{n/2}(U)`,
with `c_n(x) = (n+1) sum_{k>=0} x^{n+2k}/(k! (n+1+k)!)` and `chi_{n/2}(U_p) = P_n(t_p)`, where `P_0=1, P_1=t, P_n = t P_{n-1} - P_{n-2}` are the Chebyshev polynomials evaluated at `t_p`. Thus
`Z'(x) = sum_{n_1,...,n_6 >= 0} J(n) prod_{p=1}^6 c_{n_p}(x)`, with `J(n) = int prod_p P_{n_p}(t_p) dU`.

The exact moments and `Z'(x)` coefficients obtained from all tuples with `sum n_p <= 10` (8008 tuples, grouped into 466 symmetry orbits under the 24 link permutations, exact `Fraction` arithmetic) are:

| n | z_n = [x^n] Z'(x) | M_n = n! z_n |
|---:|---|---|
| 0 | 1 | 1 |
| 1 | 3 | 3 |
| 2 | 43/4 | 43/2 |
| 3 | 791/36 | 791/6 |
| 4 | 1767/40 | 5301/5 |
| 5 | 24497/360 | 24497/3 |
| 6 | 1103337/11200 | 9930033/140 |
| 7 | 38811/320 | 2445093/4 |
| 8 | 420474017/3024000 | 420474017/75 |
| 9 | 9035157829/63504000 | 9035157829/175 |
| 10 | 3613996951/26611200 | 10841990853/22 |

The exact plaquette-expectation series `<P>(beta) = (1/12) d/dx log Z'(x) = sum_{n>=0} p_n beta^n` through degree 9 is:

`1/4, 25/48, -23/288, -1451/11520, 253/4608, 1310261/29030400, -296303/8294400, -23713063/1548288000, 12717070991/585252864000, 3650915509/1030045040640`.

Checks in `certify.py` / `certify.log`: all 11 coefficient-moment identities pass; direct quaternion integration of `T^n` for `n=1,2,3` (independent of the character expansion) reproduces `M_1=3`, `M_2=43/2`, `M_3=791/6`; the closed-form single-plaquette value `J(n,0,...,0)=1/(n+1)` is verified by the recorded orbit values and derived from Schur orthogonality; `q_0 = M_1` and the exact `1/4` constant term are checked.

## 3. Certified Chebyshev-Bessel intervals at beta ~ 1

Since `|t_p| <= 2`, `|T| <= 12`. Set `u = T/12 in [-1,1]` and `a = 6 beta = 12x`. The Chebyshev expansion `e^{a u} = I_0(a) + 2 sum_{k>=1} I_k(a) T_k(u)` has positive Bessel coefficients and `|T_k(u)| <= 1`. With exact rational Chebyshev moments `E[T_k(T/12)]` computed from `M_0..M_10`, truncating at degree 10 leaves
`|E[e^{a u}] - S_10(a)| <= 2 sum_{k>10} I_k(a)`.
At `beta=1`, this tail bound is `0.023983...`; at `beta=1.1`, about `0.0815`. The numerator `E[T e^{xT}] = 12 E[u e^{a u}]` uses the positive Chebyshev coefficients `I_1(a)` for `T_0`, `I_0(a)+I_2(a)` for `T_1`, and `I_{m-1}(a)+I_{m+1}(a)` for `T_m`; its tail is bounded by twice the Bessel tail from `k >= 10`. Division of the numerator interval by the positive denominator interval and multiplication by `1/12` gives `<P>`. All Bessel and exponential values are enclosed by exact rational partial sums with geometric positive-series tail bounds (`rel_eps = 10^{-35}`), so the intervals are computer-checked rational enclosures, not floating-point estimates.

Certified results (exact rational endpoints in `certify.log`; decimal displays):

| beta | Z'(beta/2) interval | Z(beta) interval | <P>(beta) interval |
|---:|---|---|---|
| 1/4 | [1.599187909615, 1.599187914343] | [0.356827054380, 0.356827055435] | [0.373498171267, 0.373498216176] |
| 1/2 | [3.038478824739, 3.038490716985] | [0.151276952982, 0.151277545062] | [0.478936779100, 0.478968191350] |
| 1 | [16.333603413866, 16.381568764716] | [0.040486955015, 0.040605849233] | [0.624357618303, 0.637929318031] |
| 11/10 | [23.970646519147, 24.133679930367] | [0.032608901364, 0.032830686806] | [0.638950218951, 0.668359947489] |

`certify.log` records 36 PASS and 0 FAIL, including positive-denominator and range checks and corruption rejection tests (`M_1` and `M_2` perturbations rejected, contradictory tail ordering rejected).

## 4. Scope, limitations and ledger verdict

This is an exact finite-volume computation for the actual 4D SU(2) Wilson action on the minimal periodic cell `1^4`. It proves the exact rational moments and certified enclosures above and nothing about the thermodynamic limit, `2^4`/`4^4` boxes, continuum limit, reflection positivity reconstruction, or mass gap. In particular, the `L=1` plaquettes are commutators; the `1/4` constant term in `<P>(beta)` is a one-site-torus lattice artifact, and the beta ~ 1 values here are not large-volume plaquette predictions.

Ledger status change: C20-L1 stays `OPEN`; no Clay bridge is closed. C20-L6 receives an exact rational and certified finite-volume benchmark for the 1^4 cell; C20-L5 remains open. Reproducibility: `python3 series_parallel.py 10 6` regenerates `series_10.json` (466 orbits; 8008 tuples), then `python3 certify.py series_10.json` regenerates the PASS log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
