# Consumer Theorem Cards, Errata and Scope Audit for the Exact Cost-18 Wilson Series, Borel-Stokes Jet and Legal-Torus Exclusions

## Summary

An independent exact-arithmetic audit confirms the finite strong-coupling series, the complete corrected cost-18 Borel-Stokes jet, the exact Sturm classification of the truncated Stokes prefactor through order 24, and the projective-flat legal-torus exclusions on the finite `8^4` torus. It updates the cost-18 inventory to the canonical **399 orbits / 20,768 supports**, records superseded constants, and gives consumer-ready theorem cards with every hypothesis missing for transfer to actual 4D SU(2) Wilson explicitly named. All statements are finite-lattice/formal-algebra results; actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `(H1)`, `(O4c)`, `BP_loc` and `Wall-II` remain `OPEN`.

## Status labels

`PROVED` = exact finite rational/GF(2)/Sturm computation reproduced from definitions (independent check: 54 assertions, 0 failures). `COUNTEREXAMPLE` = exact finite refutation inside the stated finite scope. `OPEN` = not proved here.

## Card 1 - Exact corrected finite series (`PROVED`, finite `8^4` lattice, one-step coarse-plaquette activity)

`beta^4 = 1/128`, `beta^6 = -1/768`, `beta^8 = 1/1536`, `beta^10 = 1153/2211840`, `beta^12 = -185797/849346560`, `beta^14 = 1692667/11890851840`, `beta^16 = 51396613/11415217766400`, **`beta^18 = -7963164917/547930452787200`**, `beta^20 = 259582981951/65751654334464000` (23-monomial partial for `beta^20`).

- Canonical cost-18 inventory: **399 orbits / 20,768 supports** (393 connected / 20,528 supports + 6 disconnected / 240 supports, including 2 zero-amplitude tricube orbits / 96 supports; `(1^16,2^1)` supports `17,664`). Five monomial sums unchanged: `10/243`, `29/1296`, `7/1152`, `3/32`, `275/512`.
- Not a continuum or actual-Wilson free-energy theorem.

## Card 2 - Full corrected cost<=18 Borel-Stokes jet (`PROVED`, finite formal algebra on canonical input)

With `z = 1/beta`, `u = 1 - t/2`, `B E_c1(t) = sum_{N>=0} (Q_N/pi) u^N log u + analytic`:

- `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`, `Q3 = -629,276,828,575/6`; `G0 = 1,124,746`, `G1 = -29,498,956`.
- All four `Q0..Q3 < 0`: no finite-order cancellation. `Q0 = -K`, `K = 38,000,400 = 32,035,216 + 2,104,704 + 3,860,480`.
- New cost-18 shift: `(-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)`, `(G0,G1) = (124,512, -3,517,312)`.
- `Q0..Q14 < 0`, `Q15 = 9,970,039,537,496,693,347,219 / 9,673,340,092,416,000 > 0`, `sign(Q_r) = (-1)^(r+1)` for `15 <= r <= 24` (all 25 nonzero).
- Stokes coefficients `s_r = (-1)^r r! Q_r / 2^r`; ratio `E_u/(2C_log) = Q1/(2Q0) = 228,893,999/9,500,100 = 24.093851538405...`; leading lateral magnitude `2|Q0| = 76,000,800`; quadratic truncation `2Q0 - Q1 x + Q2 x^2` has discriminant `-3,102,129,929,005,353,536 < 0` (no real root).
- Descendants under `log(1+G)`, `G/(1+G)`, `2G/(1+G)^2` match the exact fractions in the verification log.
- **Normalisation caution:** two prior internal notes print the absolute lateral jump differing by an overall factor `pi`; the ratio, sign and magnitude above are convention-independent and verified. Cite the ratio/magnitude rather than an uncalibrated absolute jump normalisation.
- Missing: orders `N > 24`, all-order resummation/Stokes cancellation above `t=2`, actual-Wilson transfer.

## Card 3 - Exact Sturm root classification of truncated Stokes prefactor, `N = 1..24` (`PROVED`; sharp `COUNTEREXAMPLE` at odd orders)

Let `P_N(x) = sum_{r=0}^N s_r x^r`, `x = 1/beta`. Every `P_N` is squarefree and `P_N(0) = -38,000,400 < 0`.

| truncation order `N` | positive real roots of `P_N` | consequence |
|---|---:|---|
| even `2,4,...,24` and odd `15,17,19,21,23` | 0 | `P_N(x) < 0` for all `x > 0` (all `beta > 0`) |
| odd `1,3,5,7,9,11,13` | 1 (simple) | `P_N < 0` on `(0,x_N)`, `P_N > 0` on `(x_N,infinity)`; sign flip at `beta_N = 1/x_N` |

- `N = 1`: exact `x_1 = 9,500,100/228,893,999`, `beta_1 = 228,893,999/9,500,100 = 24.093851538405...` (the printed Stokes ratio).
- `N = 3,5,7,9,11,13`: exact rational brackets of width `< 2^-100` verified with `P_N(lo) < 0 < P_N(hi)` and Sturm count 1; `beta_N` approximately `14.667061082654, 10.384810396798, 7.900885448444, 6.256612258889, 5.066183174930, 4.079620478785`.
- `P_N(1) > 0` for odd `N <= 13` and `< 0` otherwise; e.g. `P_1(1) = 877,575,596 > 0`.
- **Counterexample:** any claim that finite-order truncated Stokes prefactors keep the sign of `C_log` for all `beta > 0` at every order is false at each odd `N = 1,3,5,7,9,11,13`. Conversely, even orders and `N = 15..24` are negative for all `beta > 0`.

## Card 4 - Legal-torus `t = 2` exclusions in the projective-flat sector (`PROVED`, finite 4D torus over `SU(2)` or `SL(2,C)`)

On any torus with all side lengths `L_i >= 2` (in particular legal `L >= 8`), for connections with all plaquette holonomies in `{+I,-I}`:

- `U` is critical, `A(U) = 2 wt(z)` for a `Z2` 2-cocycle `z`, and `A(U) != 2`; action values are `{0}` or `>= 12`. Floor `12` is attained: link star weight 6; no weight-5 cocycle (`5^4 = 625` local exhaustion); a single plaquette is not a cocycle.
- Every nonzero `H^2(T^4;Z2)` class has weight `>= L^2`, action `>= 2L^2 = 128` on `L = 8`; six wrapping cocycles attain weight `L^2`.
- Explicit real noncentral-link critical points of action 12 exist for every `L >= 3`: `g_1 = i sigma_3`, `g_2 = diag((3+4i)/5, (3-4i)/5)`, `g_3 = g_4 = I`, single-link `-1` cochain; six `-I` plaquettes, `2L^4` noncentral links, trace invariant `6/5`, not gauge-equivalent to all-central.
- Boundary sharpness: action-2 central-plaquette saddles exist on degenerate `(2,2,1,1)` (lift `2L_3L_4`, e.g. 18 on `(2,2,3,3)`, 128 on `(2,2,8,8)`) and `(1,1,1,1)` only.
- `OPEN`: general critical points with noncentral plaquette curvature at action 2 on legal `L >= 8`; non-projective-flat complex saddles at `a = 2`; `2 in V_crit(L)` overall. Noncentral-link real critical points do **not** require action `>= 128`.

## Card 5 - Finite spin-network tables and closed-support counterexample (`PROVED` finite; `COUNTEREXAMPLE` finite positivity)

- Area-16 all-half sum `15007/4096 = 7160/32768 + 3136/8192 + 6272/2048` (433 orbits / 16,568 supports).
- Area-18 all-half sum `41081/16384 = 128(-1/262144) + 32(1/524288) + 26880(1/131072) + 73696(1/32768) + 880(1/16384)` (1,764 orbits / 101,616 supports; positive-only `41089/16384`, negative `-1/2048`; through area 18: 2,197 orbits / 122,029 supports).
- 128 boundary-Mobius supports (4 orbits x 32) amplitude `-1/262144`.
- **Counterexample:** 128 closed connected lattice-embeddable area-32 supports (two size-64 orbits) have exact amplitude `-2^-31 = -1/2147483648`, refuting global closed-support positivity in the finite lattice spin-network expansion. Actual-Wilson Gibbs positivity is untouched; minimal negative area and all-area closed-sign classification remain `OPEN`.

## Card 6 - Transfer constants and legal-torus H2 route (`PROVED` interval; route `PROVED-CONDITIONAL`)

`c_* = 3 pi^2/11 = 2.691710291206...` certified in `(2.69, 2.70)` (Machin bracket width about `3.5e-86`), so `t = 2 < c_*`. Dyadic data: `s = log(2)/c_* = 0.257511806833...`, `1 - 2/c_* = 0.256977986623...`, `2^(40(1-2/c_*)) = 1242.5769...`. Because `t = 2 < c_*`, the termwise graph/character Borel transform cannot give a uniform lateral Borel-Laplace remainder with rate `c_r > c_*`. Legal-torus H2 `t = 2` cancellation holds only conditionally on: (C1) no physical pushforward singularity at `a = 2` in the bifurcation sense; (C2) neighbourhood analyticity of the full nonlinear Borel expression (no convolution accumulation); (B0) zero-mode/log separation. All three are unproved for actual Wilson.

## Actual-Wilson scope guard

| finite result | does NOT imply | missing hypothesis |
|---|---|---|
| finite `beta^4..beta^20`, `Q0..Q3` on `8^4` | actual Wilson free energy/existence | actual Wilson measure and continuum limit |
| `Q0..Q3 < 0`, Sturm `N <= 24` | all-order Stokes sign/cancellation | `N > 24`, all-order resummation, nonlinear convolution terms |
| `c_* > 2`, termwise graph Borel disk fails | physical `t = 2` singularity persists or cancels | `(C1)`, `(C2)`, `(B0)` |
| projective-flat legal-torus exclusions | exclusion of all action-2 critical points on legal tori | general noncentral-curvature and non-projective-flat complex saddles |
| finite closed-support `-2^-31` amplitude | Wilson Gibbs positivity statement | finite spin-network activity only; actual Wilson positivity untouched |

All actual 4D SU(2) Wilson targets - Smith `E`, mass gap, `(H2)`, `(H1)`, `(O4c)`, `BP_loc`, `Wall-II`/existence - remain `OPEN`.

## Errata register

1. **Old-support constants are not final.** `beta^18 = -5,694,677,477/547,930,452,787,200`, jet `Q = (-32,035,216, -1,531,579,704, -17,612,915,901, -172,458,078,429/2)`, `G0 = 923,338`, `G1 = -24,063,276`, `K = 32,035,216` are restricted old-support arithmetic only. Replace with Cards 1-2.
2. **Corrected-partial constants are superseded as final.** `beta^18 = -8,580,682,517/547,930,452,787,200`, jet `(-34,139,920, -1,628,460,408, -18,677,725,797, -182,338,404,021/2)`, `G0 = 1,000,234`, `G1 = -25,981,644`, ratio `203,557,551/8,534,980`, leading magnitude `68,279,840` are exact only for the cost<=16-only subset. Full values in Cards 1-2. Reconciliation: connected-only partial `-7,966,457,717/547,930,452,787,200 + (10/243)/2^23 + 1/(216*2^22)` equals full `beta^18` (disconnected bridge `36/32,614,907,904`, `K +7,680`).
3. **Inventory counts.** Replace `397 orbits / 20,672 supports` and `(1^16,2^1)` supports `17,568` by **399 orbits / 20,768 supports** and `17,664` supports (two zero-amplitude tricube orbits, 96 supports; all constants unchanged; also `20,528` connected supports + `240` disconnected supports).
4. **Hypergeometric sign typo.** Printed `Q_N(S_nu) = (-1)^nu (...)` must read `(-1)^(nu+1)`; code and tables were correct (wrong sign would give `Q0(rho_{1/2}) = +4`, not `-4`).
5. **Legal-torus wording.** Replace "all-central critical points have action 0 or >= 4" by the sharp `{0}` or `>= 12` floor and `H^2` floor `128` on legal `L = 8`, and add the explicit action-12 noncentral-link critical points.
6. **Closed-support positivity.** Replace "closed-support positivity OPEN/survives" by the finite area-32 counterexample `-2^-31`; actual Wilson Gibbs positivity untouched.
7. **Public archive currency.** The existing public archive pre-dates these results: stale tokens `5694677477` (42 line hits), `32035216` (40), `923338` (3), `24063276` (3), `5008` (90) remain, while corrected tokens `7963164917`, `38000400`, `228893999`, `1124746`, `29498956` have zero hits. Public `ERRATA.md` still carries the dead `-5008/pi` note (superseded by `-13968/pi`); stale area-16 CSV value `137023/36864` is superseded by `15007/4096`. Use this card as the current canonical consumer summary.

## Verification

A pure-standard-library exact-rational/GF(2)/Gaussian-rational script reproduces every constant, sign, Sturm count, bracket, legal-torus check and distribution above with **54 assertions / 0 failures**, including 8 rejected corruption controls (tampered coefficients, signs, old/partial `beta^18`, dropped cost-18 term, tampered root bracket, invalid `pi` bound). All arithmetic is exact; floating point is used only for printed decimals.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
