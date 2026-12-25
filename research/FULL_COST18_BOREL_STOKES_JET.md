# Integrator card

- **Exact claims / status:**
  1. **Exact rational certificate (conditional on the inherited cost-18 even-spin census table).** The complete corrected connected-odd cost-18 strong-coupling Borel-Stokes jet at `t=2` is, with `u = 1 - t/2` and `Q_N = pi A_N`,
     `B E(t) = -(38000400/pi) log u - (1831151992/pi) u log u - (21234143413/pi) u^2 log u - (629276828575/(6 pi)) u^3 log u - (53376077905147/(192 pi)) u^4 log u - (859725939503989/(1920 pi)) u^5 log u - (7265311502233307/(15360 pi)) u^6 log u + O(u^7 log u)`.
     Equivalently `Q = (-38000400, -1831151992, -21234143413, -629276828575/6, -53376077905147/192, -859725939503989/1920, -7265311502233307/15360)`. The large-beta jet is `G(0+) = 1124746`, `[z]G = -29498956`, with exact higher coefficients in `certificate.json`.
  2. **No finite-order cancellation through `u^6 log u`.** Every `Q_N` for `N=0..6` is strictly negative. The new cost-18 even-spin sector contributes exactly `(-40960, -202691584, -2556370816, ...)` and the total leading-log numerator is `-38000400 = -(32035216 + 2104704 + 3860480)`, so all corrections add with the same sign.
  3. **Exact nonzero Stokes lateral jump.** `Delta G(beta) = 2i exp(-2 beta) [ -38000400 + 915575996 beta^-1 - (21234143413/2) beta^-2 + (629276828575/8) beta^-3 - (53376077905147/128) beta^-4 + (859725939503989/512) beta^-5 - (21795934506699921/4096) beta^-6 + O(beta^-7) ]`. Leading magnitude `2 pi |C_log| = 76000800`; exact ratio `E_u/(2 C_log) = Q_1/(2 Q_0) = 228893999/9500100 = 24.09385153840485889622...` (certified to 25 decimal digits).
  4. **Certified rational interval and Sturm certificates.** Machin-series interval certifies `pi` to width `< 10^-60` and `2.6917102912 < c_* = 3 pi^2/11 < 2.6917102913`, hence `t=2 < c_*`. Exact Sturm counts on `P_M(x) = sum_{N=0}^M c_N x^N` (`x=1/beta >= 0`, `c_N=(-1)^N N! Q_N/2^N`): `P_2, P_4, P_6` have zero positive roots and are strictly negative for all `x >= 0`; `P_3` has exactly one positive root `x_3 = 0.068179984685730024...` and `P_5` exactly one positive root `x_5 = 0.096294487986831434...` (each isolated by an exact rational interval of width `<= 10^-18`), so the odd truncations are negative below the isolated root and positive above it. The sign change of odd truncations is a finite-truncation artifact and does not establish all-order cancellation.
  5. **Independent reconstruction and corruption tests.** The cost-18 even-spin aggregate is reconstructed row-by-row from the raw orbit/amplitude tables: 393 cost-18 orbits plus 4 connected orbits from disconnected odd cube-bubble pairs = 397 orbits, 20,672 supports, 5 spin monomials; CSV equality has 0 mismatches and `weighted = amplitude * orbit_size` on every row. The full corrected `beta^18` coefficient is `-7963164917/547930452787200` (old full `-5694677477/547930452787200` plus cost-16 missing tail `-12025021/2283043553280` plus new cost-18 leading `36757/32614907904`). `checks.py` ends `89 PASS / 0 FAIL`; the corruption suite rejects 42 mutations (36 term-level and 6 data-level) with 0 escapes.
- **Scope:** exact finite strong-coupling graph/spin-network formal Borel algebra for the one-step coarse plaquette activity. The cost-18 combinatorial census and orbit amplitudes are inherited from the preceding wave's tables and are used read-only; this certificate independently reconstructs the aggregate from raw tables and verifies all rational algebra, intervals and Sturm statements, but does not re-run the combinatorial search or the SU(2) evaluator. No continuum, actual 4D SU(2) Wilson `(H2)`, mass-gap or `O4c` statement is claimed; all-order Borel resummation/cancellation remains OPEN.
- **Constants:** full corrected `Q = (-38000400, -1831151992, -21234143413, -629276828575/6, -53376077905147/192, -859725939503989/1920, -7265311502233307/15360)`; cost-18 even-spin `Q = (-3860480, -202691584, -2556370816, ...)`; `beta^18 = -7963164917/547930452787200`; `E_u/(2C_log)=228893999/9500100`; leading Stokes magnitude `76000800`; `2.6917102912 < c_* < 2.6917102913`.
- **Files:** `checks.py` (pure-stdlib exact Fraction engine, interval/Sturm certificates, corruption suite), `checks.log` (89 PASS / 0 FAIL), `certificate.json` (machine-readable constants and root isolations), `REPORT.md`.
- **One-line public summary:** exact full cost-18 corrected Borel-Stokes jet through `u^6 log u` with cost-18 even-spin census reconstruction, certified nonzero Stokes jump, Sturm positivity of even truncations, and 0 corruption escapes.
- **Opening exploited:** the preceding wave's corrected cost-16 jet, missing even-spin monomial sums, partial cost-18 jet, and the cost-18 even-spin census tables (5 monomials, 397 orbits, 20,672 supports) that had not yet been assembled into the Borel-Stokes jet.
- **Ledger item moved:** cost `<= 18` Borel-Stokes jet/log terms and exact Stokes jump - rational jet closed through `u^6 log u` conditional on the inherited census table; exact nonzero jump and interval/Sturm sign certificates established; all-order cancellation remains OPEN.

# Opening -> result -> change

1. **Opening exploited.** Prior work corrected the boundary-support expansion by adding even-spin faces with nonzero mod-2 boundary, giving nine missing monomials through cost 16 and a partial cost-18 jet. A cost-18 even-spin census then produced 393 orbits (plus 4 connected orbits from disconnected odd cube-bubble pairs) in 5 additional monomials with total leading-log numerator `3860480`; those data had not yet been propagated into the exact Borel-Stokes jet, higher log terms, Stokes expansion, or certified positivity statements.
2. **Result.** I independently rebuilt the exact Borel-jet engine from the hypergeometric log coefficients and all-order product rule through `N=6`, verified every inherited old-support/cost-16 constant, reconstructed the cost-18 aggregate row-by-row from the raw census tables, and assembled the full corrected cost-18 jet. I then computed the exact Stokes lateral-jump coefficients, certified rational intervals for `pi`, `c_*` and the Stokes ratio, proved the Sturm root counts for the truncated Stokes prefactors `P_2..P_6`, and ran a 42-mutation corruption suite with 0 escapes.
3. **Change.** The cost-18 rational Borel-Stokes jet and Stokes jump are no longer merely partial: they are exactly determined through `u^6 log u` under the inherited census table, with no finite-order cancellation (all seven `Q_N` negative) and a certified nonzero jump. Even truncations `P_2,P_4,P_6` are strictly negative on all `beta > 0`; odd truncations each have one exactly isolated positive zero at `x=1/beta` (`0.0681799847...` for `P_3`, `0.0962944880...` for `P_5`). All-order cancellation/resummation and actual-Wilson consequences remain OPEN.

# 1. Exact Borel jet engine and inherited constants

Conventions: `z = 1/beta`, `u = 1 - t/2`, `B f(t) = sum_{N>=0} A_N u^N log u + analytic` near `t=2`, `Q_N = pi A_N in Q`. With `S_nu(z) = sum_k b_k^{(nu)} z^k`, `b_k^{(nu)} = (nu+1/2)_k (1/2-nu)_k / (k! 2^k)`, and `rho_{n/2} = (n+1) S_{n+1}/S_1`:

- Hypergeometric log coefficients: `Q_N(S_nu) = (-1)^(nu+1) (a)_N (b)_N / (N!)^2`, `a=nu+1/2`, `b=1/2-nu`.
- All-order product rule: `Q_N^{fg} = (1/N!) sum_{n+m=N} (-1)^m 2^m n! [Q_n^f a_m^g + Q_n^g a_m^f]`, with `a_m^f = [z^m]f`.
- Ratios `R_{n/2} = S_{n+1}/S_1` are obtained recursively from `S_{n+1} = R_{n/2} S_1`; then `Q_N(rho_{n/2}) = (n+1) Q_N(R_{n/2})`.

Engine self-tests passed: closed `Q_0,Q_1` for `rho_{1/2},rho_1,rho_{3/2}` (`(-4,6)`, `(0,-48)`, `(-8,12)`); multiplication-order invariance; all-half closed formulas for `rho^(A)`, `A=4..18`; and every old-support per-term jet entry. Reproduced inherited subtotals exactly:

| jet | `Q_0` | `Q_1` | `Q_2` | `Q_3` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|---:|
| old cost `<=16` | -8372560 | -360278232 | -3703710921 | -32160712089/2 | 266042 | -6316284 |
| old cost `<=18` | -32035216 | -1531579704 | -17612915901 | -172458078429/2 | 923338 | -24063276 |
| missing cost `<=16` | -2104704 | -96880704 | -1064856696 | -4940162796 | 76896 | -1918368 |
| corrected cost `<=16` | -10477264 | -457158936 | -4768567617 | -42041037681/2 | 342938 | -8234652 |
| partial cost `<=18` | -34139920 | -1628460408 | -18677772597 | -182338404021/2 | 1000234 | -25981644 |
| **full corrected cost `<=18`** | **-38000400** | **-1831151992** | **-21234143413** | **-629276828575/6** | **1124746** | **-29498956** |

The missing cost-16 sector is recomputed from the 105 light + 1 heavy orbit rows (`106` rows, `4408` supports, 9 monomials, total `K=2104704`), matching the published monomial sums and `Q_0..Q_3`.

Full corrected higher terms: `Q_4 = -53376077905147/192`, `Q_5 = -859725939503989/1920`, `Q_6 = -7265311502233307/15360`; `G_2=373647766`, `G_3=-6073404795/2`, `G_4=35499447977/2`, `G_5=-2537033219009/32`, `G_6=2245652484285/8`. All `Q_0..Q_6` are strictly negative.

# 2. Cost-18 even-spin census reconstruction

From the raw census tables I rebuilt the 397-row amplitude table independently:

- 393 cost-18 connected-odd orbits from `pair_orbits` sorted canonically, taking amplitudes from the spin-reduction table and filling 17 failed rows from the reduced-DSU table; plus
- 4 connected orbits from disconnected odd cube-bubble pairs (`disc_amplitudes`), contributing `1/216` to `((1,10),(2,4))` and `0` to `((1,16),(2,1))`.

Row-by-row comparison with the delivered CSV gave 0 mismatches; every row satisfies `weighted = amplitude * orbit_size`. Totals: 397 orbits, 20,672 supports (support counts 448, 240, 112, 2304, 17568; sum 20,672).

| monomial | supports | amplitude sum | `K` new | `Q_0` | `Q_1` | `Q_2` | `Q_3` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `rho_{1/2}^8 rho_1^5` | 448 | 10/243 | 40960 | -40960 | -2641920 | -40614400 | -792198400/3 |
| `rho_{1/2}^10 rho_1^4` | 240 | 29/1296 | 37120 | -37120 | -2253184 | -32732880 | -604948120/3 |
| `rho_{1/2}^12 rho_1^3` | 112 | 7/1152 | 16128 | -16128 | -927360 | -12786480 | -74853240 |
| `rho_{1/2}^14 rho_1^2` | 2304 | 3/32 | 387072 | -387072 | -21150720 | -277347456 | -1544830272 |
| `rho_{1/2}^16 rho_1` | 17568 | 275/512 | 3379200 | -3379200 | -175718400 | -2192889600 | -11624870400 |
| **total** | **20672** | | **3860480** | **-3860480** | **-202691584** | **-2556370816** | **-36515168520** |

Cost-18 subtotal higher log coefficients: `Q_4 = -118196481718/3`, `Q_5 = -1030390648187/15`, `Q_6 = -9411389074861/120` (all negative; full list in `certificate.json`).

# 3. Beta-series cross-check

Exact Bessel-ratio expansion through `beta^20` reproduces all old coefficients `beta^4..beta^16`, the old full `beta^18 = -5694677477/547930452787200`, corrected `beta^10..beta^16`, corrected cost-16 partial `beta^18 = -3455397773/136982613196800`, partial cost-18 `beta^18 = -8580682517/547930452787200`, and the new cost-18 leading contribution `36757/32614907904`. Hence the full corrected coefficient is

`beta^18 = -7963164917/547930452787200` (`= -8580682517/547930452787200 + 36757/32614907904`).

# 4. Exact Stokes jump and Sturm/interval certificates

For `t > 2`, `Disc B(t) = 2 pi i sum_N A_N u^N`; the lateral Laplace difference is `Delta G(beta) = 2 pi i e^{-2 beta} sum_N (-1)^N N! A_N (2 beta)^{-N}`. Writing `A_N = Q_N/pi` and `c_N = (-1)^N N! Q_N / 2^N` gives

`Delta G(beta)/(2i e^{-2 beta}) = -38000400 + 915575996 beta^-1 - (21234143413/2) beta^-2 + (629276828575/8) beta^-3 - (53376077905147/128) beta^-4 + (859725939503989/512) beta^-5 - (21795934506699921/4096) beta^-6 + O(beta^-7)`.

- Leading magnitude `2 pi |C_log| = 76000800`; ratio `E_u/(2C_log) = Q_1/(2Q_0) = 228893999/9500100`, certified in a rational interval of width `10^-25`.
- `pi` certified by Machin alternating series to interval width `~2.35e-170`; `c_* = 3 pi^2/11` certified in `(2.6917102912, 2.6917102913)`, so `t=2 < c_*`. Loose bounds `22/7` and `333/106` are rejected as certified brackets.
- Sturm counts on `P_M(x) = sum_{N=0}^M c_N x^N`: `M=2`: 0 positive roots (discriminant `-3102129929005353536 < 0`, `Q_2<0`), `P_2<0` for all `x>=0`; `M=3`: exactly 1 positive root, isolated in `(19651542631985911/288230376151711744, 78606170527943645/1152921504606846976)` (`x_3 ≈ 0.068179984685730024`), with `P_3(a)<0<P_3(b)`; `M=4`: 0 positive roots, `P_4<0` on all `x>=0`; `M=5`: exactly 1 positive root, isolated in `(1734687280861307/18014398509481984, 111019985975123649/1152921504606846976)` (`x_5 ≈ 0.096294487986831434`), with `P_5(a)<0<P_5(b)`; `M=6`: 0 positive roots, `P_6<0` on all `x>=0`. Thus even truncations retain the negative Stokes sign at every `beta>0`; odd truncations necessarily change sign at their isolated zero (a finite-truncation property, not an all-order cancellation).

# 5. Certification and corruption tests

`checks.py` runs pure-stdlib exact `Fraction` arithmetic and logs 89 PASS / 0 FAIL in `checks.log`, writing `certificate.json`. The corruption suite rejects 42 mutations with 0 escapes: 36 term-level mutations (drop/flip/double each of the 5 cost-18 monomials; drop/flip each of the 9 missing cost-16 monomials; perturb area-16 by `+1/4096`; perturb area-18 by `+1/16384`; perturb a cost-18 aggregate by `+1/1000`) and 6 data-level mutations (CSV weighted mismatch, dropped orbit row, dropped disconnected-O orbit, corrupted `pi` bound `22/7`, corrupted `c_*` lower bound `2.7`, corrupted discriminant sign).

# 6. Scope, OPEN items, reproduction

- **Established:** exact rational Borel-Stokes jet through `u^6 log u` conditional on the inherited cost-18 census table; no finite-order cancellation through `N=6`; exact nonzero Stokes lateral-jump coefficients through `beta^-6`; certified `pi`/`c_*` intervals; exact Sturm root counts and isolations for `P_2..P_6`; independent raw-table reconstruction of the cost-18 aggregate; 0 corruption escapes.
- **OPEN / limitations:** the cost-18 combinatorial enumeration and exact SU(2) orbit amplitudes are inherited read-only from the prior census; disconnected odd-sector completeness beyond the cube-bubble search inherits the prior caveat; all-order Borel cancellation/resummation is OPEN; no actual 4D SU(2) Wilson `(H2)`, mass-gap, `O4c` or continuum conclusion is claimed.
- **Reproduce:** `python3 checks.py > checks.log 2>&1` (writes `certificate.json`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
