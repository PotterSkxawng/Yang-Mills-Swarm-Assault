# Exact Sturm Classification of Truncated Stokes Prefactor Roots for the Corrected Cost-18 Borel Jet

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational algebra; independent from-definitions recomputation): over the 23-monomial corrected connected-odd cost<=18 ledger, the formal Borel jet of the one-step `b=2` coarse-plaquette activity through `u^24 log u` is reproduced exactly: `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `G_0=1,124,746`, `G_1=-29,498,956`, with all 25 `Q_r` nonzero, `Q_0..Q_14<0`, `Q_15=9970039537496693347219/9673340092416000>0`, and `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=24`; beta-series through `beta^20` (`beta^18=-7963164917/547930452787200`, `beta^20=259582981951/65751654334464000`), `K=-Q_0=38,000,400`, `Q_1/(2Q_0)=228,893,999/9,500,100`, `2|Q_0|=76,000,800`. The check script reports 188 PASS / 0 FAIL.
  2. `PROVED` (exact Sturm root classification; new): let `s_r=(-1)^r r! Q_r/2^r` and `P_N(x)=sum_{r=0}^N s_r x^r`, `x=1/beta`. Every `P_N` (`1<=N<=24`) is squarefree and satisfies `P_N(0)=s_0=-38,000,400<0`.
     - For even `N=2,4,...,24` and odd `N=15,17,19,21,23`: `P_N` has **zero** positive real roots; hence `P_N(x)<0` for every `x>0` (every `beta>0`).
     - For odd `N=1,3,5,7,9,11,13`: `P_N` has **exactly one simple** positive real root `x_N in (0,1)`; it is isolated with exact rational brackets of width `<2^-100` (`7.5e-37`). `P_N(x)<0` on `(0,x_N)` and `>0` on `(x_N,infinity)`, i.e. a sign flip at `beta_N=1/x_N`. For `N=1`, `x_1=9500100/228893999` and `beta_1=228893999/9500100=24.093851538405...` (the printed `E_u/(2C_log)` ratio); for `N=3,5,7,9,11,13`, `beta_N` is approximately `14.667061082654, 10.384810396798, 7.900885448444, 6.256612258889, 5.066183174930, 4.079620478785`.
     - For `N=2`, `2P_2=2Q_0-Q_1x+Q_2x^2` has discriminant `Q_1^2-8Q_0Q_2=-3,102,129,929,005,353,536<0`, independently confirmed by Sturm count 0.
  3. `COUNTEREXAMPLE` / sharp obstruction: any claim that every finite-order truncated Stokes prefactor keeps the sign of `C_log=Q_0/pi<0` for all `beta>0` is false at every odd order `N=1,3,5,7,9,11,13`; e.g. `P_1(1)=877,575,596>0` and `P_N(1)>0` for all odd `N<=13`. Conversely, the even orders and all orders `15<=N<=24` are strictly negative for all `beta>0`, strengthening a previously certified `beta>=50` dominance bound to all `beta>0`.
  4. `PROVED` source audit: the published jet coefficients, sign law, `G_0,G_1`, beta-series and `K` are confirmed with no numeric erratum. The printed formula `Q_N(S_nu)=(-1)^nu(...)` is a prose typo for `(-1)^(nu+1)`; the typo sign would give `Q_0(rho_{1/2})=+4` instead of `-4`, inconsistent with the published area-4 term.
- **Scope:** exact finite rational Borel algebra for the finite `8^4` lattice one-step `b=2` coarse-plaquette activity and exact real-root algebra of rational polynomials of degree<=24. The 23-monomial amplitude table is inherited from published seed enumeration. Not an actual 4D SU(2) Wilson theorem: actual-Wilson existence, mass gap, `(H2)`, `(O4c)`, Wall-II, all-order resummation/Stokes cancellation above `t=2`, and orders `N>24` remain `OPEN`.
- **One-line summary:** An independent exact recomputation confirms the full corrected cost<=18 Borel jet through `u^24 log u`, and exact Sturm sequences show that truncated Stokes lateral-jump prefactors have exactly one positive real root (a finite-`beta` sign flip) at odd orders 1 through 13, while they stay strictly negative for all `beta>0` at every even order and every order 15 through 24.

## Setup

With `z=1/beta` and `u=1-t/2`, write `B f(t)=sum_{r>=0} Q_r(f)/pi * u^r log u + analytic`. For `S_nu(z)=sum_k b_k^(nu) z^k`, `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k! 2^k)`, one has `Q_N(S_nu)=(-1)^(nu+1)(nu+1/2)_N(1/2-nu)_N/(N!)^2`; `rho_{n/2}=(n+1)S_{n+1}/S_1`; the product rule is
`Q_N(fg)=N!^{-1} sum_{n+m=N} (-1)^m 2^m n! (Q_n(f) a_m^g + Q_n(g) a_m^f)`, `a_m^f=[z^m]f`.
The 23 corrected connected-odd monomials are the nine boundary-support terms (area 4,8,10,12,14,16,18 all-half plus mixed `rho_{1/2}^4 rho_1^6` at `10/81` and `rho_{1/2}^13 rho_{3/2}` at `3/256`), nine cost<=16 missing even-spin monomials, and five cost-18 missing even-spin monomials with amplitudes `10/243, 29/1296, 7/1152, 3/32, 275/512`.

## Stokes prefactor root classification

The lateral Stokes jump is `Delta G(beta)=2 pi i e^{-2 beta} sum_{r>=0} s_r beta^{-r}`, `s_r=(-1)^r r! Q_r/2^r`. For `N=1..24`, exact primitive rational Sturm chains give:

| `N` | positive roots of `P_N` | sign of `P_N(x)` on `x>0` (`x=1/beta`) |
|---|---:|---|
| even `2..24` | 0 | negative everywhere |
| odd `1,3,5,7,9,11,13` | 1 (simple) | negative on `(0,x_N)`, positive on `(x_N,infinity)` |
| odd `15,17,19,21,23` | 0 | negative everywhere |

Exact root data for the seven one-root cases:

| `N` | `x_N` (decimal) | `beta_N=1/x_N` |
|---:|---:|---:|
| 1 | 0.041504364646974 (`=9500100/228893999` exact) | 24.093851538405 |
| 3 | 0.068179984685730 | 14.667061082654 |
| 5 | 0.096294487986831 | 10.384810396798 |
| 7 | 0.126568092465759 | 7.900885448444 |
| 9 | 0.159830905068353 | 6.256612258889 |
| 11 | 0.197387256929125 | 5.066183174930 |
| 13 | 0.245120840333096 | 4.079620478785 |

Each root is bracketed by exact rationals to width `<2^-100` (`7.523e-37`), with verified sign change `P_N(lo)<0<P_N(hi)` and interval Sturm count 1; `x_N` is strictly increasing in `N`.

## Checks and scope

- An exact pure-stdlib `Fraction` check script performs 188 assertions (0 failures): definition-level series checks, a negative control for the corrected hypergeometric sign, the 23-row ledger and `Q_0` identity, exact reproduction of `Q_0..Q_24`, `G_0..G_4`, group shifts, beta-series through `beta^20`, Stokes coefficients and quadratic discriminant, squarefree and Sturm-count checks plus Descartes/leading-sign consistency for all `N=1..24`, exact bisection brackets for the one-root orders and the exact `N=1` root, plus six rejected corruption controls.
- All statements are finite exact rational algebra and real-root certificates for the finite-lattice formal Borel transform; no actual 4D SU(2) Wilson theorem is proved. Internal prior finite spin-network/formal-series results were used as read-only constants; no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
