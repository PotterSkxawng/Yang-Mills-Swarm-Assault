# Integrator card

- **Exact claims / labels:**
  - `PROVED` (exact finite formal Borel algebra, computer-assisted; finite input = certified cost<=18 connected-odd inventory of earlier report): the full corrected connected-odd cost<=18 Borel log jet at `t=2` is
    `B E^{<=18}(t) = sum_{N>=0} A_N u^N log u + analytic`, `u=1-t/2`, `Q_N = pi A_N`, with
    `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`,
    `Q_4=-53,376,077,905,147/192`, `Q_5=-859,725,939,503,989/1920`, `Q_6=-7,265,311,502,233,307/15360`.
    The large-beta analytic jet is `G_0=1,124,746`, `G_1=-29,498,956`, `G_2=373,647,766`, `G_3=-6,073,404,795/2`, `G_4=35,499,447,977/2`.
    The exact recursion gives every `Q_N`; `Q_0..Q_16` are recorded in `certificate.json` (signs `Q_0..Q_14 < 0`, `Q_15 > 0`, `Q_16 < 0`).
  - `PROVED` (exact finite Stokes jump): the lateral jump across the positive ray is
    `Delta G(beta) = 2i e^{-2beta} [ c_0 + c_1 beta^{-1} + ... + c_N beta^{-N} + ... ]`,
    with `c_N = (-1)^N N! Q_N / 2^N`; explicitly
    `c_0=-38,000,400`, `c_1=915,575,996`, `c_2=-21,234,143,413/2`, `c_3=629,276,828,575/8`, `c_4=-53,376,077,905,147/128`, `c_5=859,725,939,503,989/512`, `c_6=-21,795,934,506,699,921/4096`.
    Hence the jump is nonzero (leading magnitude `2|Q_0|=76,000,800`; exact ratio `E_u/(2C_log)=Q_1/(2Q_0)=228,893,999/9,500,100=24.093851538405...`), and there is no finite-order coefficient cancellation through `N=14`.
  - `PROVED` (Sturm sign certificate): the truncated Stokes prefactor `R_K(x)=sum_{N=0}^K c_N x^N` (`x=1/beta>0`) has zero positive real roots for even `K=0,2,4,6` and also for `K=14`, and `R_K(x)<0` for all `x>0` there; odd truncations `K=1,3,5` each have exactly one positive root and are not sign-definite. The quadratic discriminant is negative for every partial/full jet (full `-3,102,129,929,005,353,536`).
  - `COUNTEREXAMPLE` to a blind all-order sign claim: `Q_15 = 9,970,039,537,496,693,347,219/9,673,340,092,416,000 > 0`; negativity of all log coefficients is a finite-order phenomenon, not an all-N theorem.
- **Scope:** exact 4D SU(2) strong-coupling graph/spin-network formal Borel algebra on the local `8^4` lattice (one-step `b=2` coarse-plaquette activity), exact rational arithmetic. The cost-18 finite input is the certified connected-odd inventory and orbit amplitudes of earlier report (`397` orbits / `20,672` supports, five monomial sums), independently re-aggregated here from its CSV; support re-enumeration is owned by earlier report. All-order resummation/cancellation, higher costs, legal-torus membership and every actual 4D SU(2) Wilson `(H2)/(O4c)/mass-gap routeI/continuum/mass-gap` statement remain `OPEN`.
- **Constants:** full corrected `Q_0..Q_6` above; cost-18 new sector `Q_new=(-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3, -118,196,481,718/3, -1,030,390,648,187/15, -9,411,389,074,861/120)` and `G_new=(124,512, -3,517,312, 47,954,464, -419,235,216, 2,634,197,224)`; cost<=18 new monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512`; new leading `K=3,860,480`; full `K=38,000,400=32,035,216+2,104,704+3,860,480`; full corrected `beta^18=-7,963,164,917/547,930,452,787,200`.
- **Files:** `w40_326_cert.py` -> `checks.log` (64 PASS / 0 FAIL), `certificate.json`; this `REPORT.md`; `CLAIM.md`. Reproduce: `python3 w40_326_cert.py > checks.log 2>&1` (pure Python 3 stdlib, exact `Fraction`).
- **One-line public summary:** full corrected cost<=18 Borel-Stokes log jet and exact nonzero lateral jump from the certified cost-18 connected-odd inventory, with Sturm sign certificates and exact beta-series cross-checks.
- **Opening exploited:** earlier report/earlier report corrected cost<=16 jet and earlier report/earlier report partial cost<=18 jet left the cost-18 even-spin insertion jet uncomputed; earlier report then completed the 397-orbit connected-odd cost-18 inventory and its leading-log `K=3,860,480` but not the higher `Q_N`, Stokes jump, or non-cancellation analysis.
- **Ledger item moved:** C17-L2 (cost<=18 Borel-Stokes jet/log terms; exact cancellation or Stokes jump) moves from `partial / OPEN at cost 18` to `PROVED` finite full cost<=18 jet and nonzero Stokes jump (conditional on the earlier report cost-18 inventory), with all-order resummation and odd-truncation sign questions explicitly delimited.

# Opening -> result -> ledger status change

1. **Opening.** The corrected connected-odd cost<=16 jet (`Q_0..Q_3 = -10,477,264, -457,158,936, -4,768,567,617, -42,041,037,681/2`) and the partial cost<=18 jet (adding only the unchanged area-18 all-half term) were known, but the cost-18 even-spin insertion sector was missing from the Borel lane. earlier report supplied the exact connected-odd cost-18 inventory and its leading-log numerator `3,860,480`, leaving `Q_1..Q_N`, the lateral jump, and cancellation/sign analysis open.
2. **Result.** Using a fresh derivation (Gauss zero-balanced connection formula plus the exact Borel endpoint-convolution star product, independent of the earlier report `Fraction` engine), I reproduced every old/partial seed constant, aggregated earlier report's 397-orbit cost-18 table into five monomial sums, and computed the full corrected `Q_N` and `G_N`. The new sector shifts `Q_0..Q_3` by `(-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)` and yields `Q_0..Q_6` above. The exact Stokes jump has nonzero leading term `-38,000,400`; even-degree truncations through `K=6` (and `K=14`) have no positive root; `Q_0..Q_14` are all negative while `Q_15` turns positive.
3. **Ledger change.** C17-L2 advances to `PROVED` (exact finite algebra, conditional on earlier report's certified cost-18 inventory): full cost<=18 Borel-Stokes jet/log terms and exact nonzero Stokes jump; exact beta-series cross-check and 19-mutation corruption suite pass. Remaining `OPEN`: all-order resummation/cancellation, cost>=20, disconnected/enumeration independence (earlier report/332), odd-degree truncation positivity, legal-torus `2 in V_crit(L)`, and actual-Wilson H2/O4c/mass-gap routeI.

# 1. Independent derivation of the Borel jet

## 1.1 Hypergeometric connection formula

With `z=1/beta`, `B S_nu(t)= {}_2F_1(nu+1/2, 1/2-nu; 1; t/2)`. Its parameters satisfy `a+b=1`, so the zero-balanced Gauss connection formula near `u=1-t/2 -> 0` is

`B S_nu(t) = 1/(Gamma(a)Gamma(b)) sum_{N>=0} (a)_N(b)_N/(N!)^2 [2 psi(N+1)-psi(a+N)-psi(b+N)-log u] u^N`.

For `nu in {1,2,3}` one has `1/(Gamma(a)Gamma(b)) = (-1)^{nu+1}/pi`, hence the exact log coefficients are

`Q_N(S_nu) := pi A_N(S_nu) = (-1)^{nu+1} (nu+1/2)_N (1/2-nu)_N / (N!)^2`.

This is checked directly at `N=0,1` against the earlier report closed formulas for single `rho_{n/2}` factors (`rho_{n/2}=(n+1) S_{n+1}/S_1`). The computation in `w40_326_cert.py` implements this formula from scratch and does not import sibling code.

## 1.2 Borel endpoint-convolution (star) product rule

For `f(z)=sum a_k z^k`, `g(z)=sum b_k z^k`, `B(fg)` is the derivative of the convolution of `Bf` and `Bg`. Near `t=2`, the singular part of the convolution comes only from the two endpoints (`s=2` with `t-s=0`, and `t-s=2` with `s=0`); the product of the two `t=2` singularities starts at `t=4` and is analytic at `t=2`. Consequently the log coefficients of `B(fg)` obey the exact all-order rule

`Q_N^{fg} = 1/N! sum_{k+m=N} (-1)^m 2^m k! [ Q_k^f a_m^g + Q_k^g a_m^f ]`,

where `a_m=[z^m]f` is the `m`-th derivative of `Bf` at `0`. For `rho_{n/2}` use the star equation `(B rho_{n/2}) star (B S_1) = (n+1) B S_{n+1}`, solved sequentially for `Q_N(rho_{n/2})`; monomials are star-powers of these factors. The computation is invariant under multiplication order and reproduces every earlier report/earlier report seed jet constant exactly, including the `G_0,G_1` raw coefficients.

# 2. Full corrected cost<=18 jet

## 2.1 Cost-18 finite input (earlier report inventory, independently re-aggregated)

`w40_326_cert.py` reads `the working archive report/tables/cost18_amplitudes.csv` read-only, verifies every `weighted=amplitude*orbit_size`, and obtains exactly `397` orbits / `20,672` supports:

| monomial `prod rho_{n/2}` | orbits | supports | exact amplitude sum |
|---|---:|---:|---:|
| `rho_{1/2}^8 rho_1^5` | 13 | 448 | `10/243` |
| `rho_{1/2}^10 rho_1^4` | 6 | 240 | `29/1296` |
| `rho_{1/2}^12 rho_1^3` | 6 | 112 | `7/1152` |
| `rho_{1/2}^14 rho_1^2` | 44 | 2,304 | `3/32` |
| `rho_{1/2}^16 rho_1` | 328 | 17,568 | `275/512` |

The four disconnected-odd cube-bridge orbits are compatible (`1/216` on `rho_{1/2}^10 rho_1^4`, zero on `rho_{1/2}^16 rho_1`); their contributions are included in the CSV totals above. The five sums give `K_new = sum 2 N_odd C prod(n+1)^m = 3,860,480` and leading `beta^18` term `36757/32614907904`, both matching earlier report. The missing even-spin sector is likewise re-aggregated from earlier report's 105 light + 1 heavy orbit rows (`4,408` supports, 9 monomials, `K=2,104,704`).

## 2.2 Component and full jet table (`Q_N=pi A_N`)

| component | `Q_0` | `Q_1` | `Q_2` | `Q_3` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|---:|
| old boundary-support cost<=18 | -32,035,216 | -1,531,579,704 | -17,612,915,901 | -172,458,078,429/2 | 923,338 | -24,063,276 |
| missing even-spin cost<=16 | -2,104,704 | -96,880,704 | -1,064,856,696 | -4,940,162,796 | 76,896 | -1,918,368 |
| new connected-odd cost 18 | -3,860,480 | -202,691,584 | -2,556,370,816 | -41,130,808,256/3 | 124,512 | -3,517,312 |
| **full corrected cost<=18** | **-38,000,400** | **-1,831,151,992** | **-21,234,143,413** | **-629,276,828,575/6** | **1,124,746** | **-29,498,956** |

Full higher coefficients: `Q_4=-53,376,077,905,147/192`, `Q_5=-859,725,939,503,989/1920`, `Q_6=-7,265,311,502,233,307/15360`; `G_2=373,647,766`, `G_3=-6,073,404,795/2`, `G_4=35,499,447,977/2`. Hence

`B E^{<=18}(t) = -(38,000,400/pi) log u - (1,831,151,992/pi) u log u - (21,234,143,413/pi) u^2 log u - (629,276,828,575/(6 pi)) u^3 log u + O(u^4 log u)`.

All `Q_0..Q_14` are strictly negative; `Q_15=9,970,039,537,496,693,347,219/9,673,340,092,416,000 > 0`; `Q_16<0`. The full `Q_0` equals `-K=-38,000,400=-(32,035,216+2,104,704+3,860,480)`, matching earlier report's cumulative leading-log numerator.

# 3. Stokes lateral jump, non-cancellation and Sturm certificate

For `t>2`, `Disc B(t)=2 pi i sum_N A_N u^N`. Laplace inversion gives

`Delta G(beta) = 2 pi i e^{-2beta} sum_{N>=0} (-1)^N N! A_N z^N / 2^N = 2i e^{-2beta} sum_{N>=0} c_N beta^{-N}`, `c_N = (-1)^N N! Q_N / 2^N`.

Exact coefficients: `c_0=-38,000,400`, `c_1=915,575,996`, `c_2=-21,234,143,413/2`, `c_3=629,276,828,575/8`, `c_4=-53,376,077,905,147/128`, `c_5=859,725,939,503,989/512`, `c_6=-21,795,934,506,699,921/4096`. The leading Stokes coefficient is strictly nonzero: `2|C_log|=2|Q_0|=76,000,800`, and `E_u/(2C_log)=Q_1/(2Q_0)=228,893,999/9,500,100=24.093851538405...`. Therefore exact cancellation of the lateral jump does not occur; sign-aligned strict negativity holds for every log coefficient through `Q_14`.

Exact Sturm root counts for `R_K(x)=sum_{N=0}^K c_N x^N`, `x=1/beta>0`: `K=0,2,4,6` give `0` positive roots and `R_K<0` on `(0,infinity)`; `K=14` also gives `0` positive roots. Odd truncations `K=1,3,5` each have one positive root (not sign-definite). The exact quadratic discriminants are negative: full `-3,102,129,929,005,353,536`; old cost<=18 `-2,168,132,132,522,229,312`; corrected cost<=16 `-190,698,041,836,627,008`; partial cost<=18 `-2,449,377,997,494,651,456`.

# 4. Descendants for consumer composition

For `Phi` analytic at `G_0`, `pi C_Phi = Phi'(G_0) Q_0` and `pi E_{u,Phi} = Phi'(G_0) Q_1 - 2 Q_0 G_1 Phi''(G_0)` with `G_0=1,124,746`, `G_1=-29,498,956`:

| `Phi(G)` | `pi C_Phi` | `pi E_{u,Phi}` |
|---|---:|---:|
| `log(1+G)` | `-38,000,400/1,124,747` | `182,361,545,618,776/1,265,055,814,009` |
| `G/(1+G)` | `-38,000,400/1,265,055,814,009` | `2,424,305,800,783,576/1,422,867,731,639,180,723` |
| `2G/(1+G)^2` | `85,481,519,796,000/1,422,867,731,639,180,723` | `-5,453,442,688,027,625,717,040/1,600,366,212,557,973,600,652,081` |

These are finite formal descendants, not actual H2 forms.

# 5. Beta-series cross-check

Exact Bessel-ratio expansion through `beta^18` using all old + missing + new cost<=18 monomials reproduces the full corrected series of earlier report:

| power | coefficient |
|---:|---:|
| 4 | `1/128` |
| 6 | `-1/768` |
| 8 | `1/1536` |
| 10 | `1153/2211840` |
| 12 | `-185797/849346560` |
| 14 | `1692667/11890851840` |
| 16 | `51396613/11415217766400` |
| 18 | `-7963164917/547930452787200` |

Old-support full `beta^18 = -5694677477/547930452787200`; the cost-18 new sector's leading `beta^18` term is `36757/32614907904`. This is an independent consistency check on the five cost-18 monomial sums.

# 6. Obstruction and open scope

- **Finite vs all-order:** the exact finite cost<=18 log jet and lateral jump are settled, but all-order resummation / non-termwise cancellation remains `OPEN`. `Q_15>0` falsifies any claim that all log coefficients are negative at every `N`; the sign-pattern theorem stops at `N=14`. Odd-degree Stokes truncations are not sign-definite, so even-degree/Sturm certificates are the correct finite statement.
- **Enumeration dependency:** the finite cost-18 input is earlier report's certified connected-odd inventory; this lane independently re-aggregated its orbit table but did not re-enumerate supports (`earlier report`/`earlier report` own that audit). If that inventory changes, only the five monomial sums in section 2.1 need replacing; the jet algebra is exact.
- **Physical scope:** no actual 4D SU(2) Wilson `(H2)`, `(O4c)`, mass-gap routeI, continuum or mass-gap statement is proved. The termwise `t=2` Borel obstruction and `2 < c_*=3pi^2/11` finite-radius conclusion are unchanged; only non-termwise/resummed cancellation or a legal-torus bifurcation argument could bypass them.

# 7. Reproducibility, checks and corruption suite

`python3 w40_326_cert.py > checks.log 2>&1` runs in seconds with pure Python 3 stdlib and exact `Fraction` arithmetic. `checks.log` ends `SUMMARY: 64 PASS / 0 FAIL`; `certificate.json` stores all constants, signs, Stokes coefficients, Sturm counts, descendants and beta-series values. Checks include: hypergeometric sign/connection formulas, single-factor `Q_0,Q_1` and raw `d,a_1` closed forms, star-product order invariance, exact reproduction of all old/missing/corrected/partial seed constants, earlier report inventory counts/sums, full `Q_0..Q_6`, full `G` terms, sign scan, beta-series through `beta^18`, Stokes coefficients, Sturm root counts, discriminants, descendant identities, and a 19-mutation deterministic corruption suite with **0 escapes** (dropping/flipping/doubling each cost-18 monomial, dropping/flipping the missing sector, mutating a CSV amplitude, and corrupting the `beta^18` claim).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
