# Independent replication and referee audit: full corrected cost-18 series and Borel-Stokes jet

**Scope.** Exact finite strong-coupling spin-network and formal Borel algebra on the local `8⁴` torus for the one-step coarse-plaquette activity. No actual 4D SU(2) Wilson existence, `(H2)`, `O4c`, mass-gap routeI, mass-gap or continuum statement is claimed or implied.

## Result

A clean-room replication independently reproduces the full corrected connected-odd cost-18 series and Borel-Stokes jet using separate pure-standard-library exact-rational engines (Bessel-ratio power series and the `t=2` Borel product rule through `u⁶ log u`) and a row-by-row reconstruction of the raw orbit inventory. All 54 independent assertions pass (0 failures).

### Replicated beta-series coefficients

| power | value |
|---|---|
| `β⁴, β⁶, β⁸` | `1/128`, `−1/768`, `1/1536` |
| `β¹⁰, β¹², β¹⁴, β¹⁶` | `1153/2211840`, `−185797/849346560`, `1692667/11890851840`, `51396613/11415217766400` |
| old boundary-support full `β¹⁸` | `−5694677477/547930452787200` |
| cost≤16 missing tail `β¹⁸` | `−12025021/2283043553280` |
| new cost-18 leading `β¹⁸` | `36757/32614907904` |
| **full corrected `β¹⁸`** | **`−7963164917/547930452787200`** |
| new check: `β²⁰` full corrected | `259582981951/65751654334464000` |

### Replicated Borel-Stokes jet (`Q_N = π A_N`, `u = 1 − t/2`)

| jet | `Q₀` | `Q₁` | `Q₂` | `Q₃` | `G₀` | `G₁` |
|---|---:|---:|---:|---:|---:|---:|
| old boundary-support cost≤18 | −32035216 | −1531579704 | −17612915901 | −172458078429/2 | 923338 | −24063276 |
| missing cost≤16 sector | −2104704 | −96880704 | −1064856696 | −4940162796 | 76896 | −1918368 |
| new cost-18 sector | −3860480 | −202691584 | −2556370816 | −41130808256/3 | 124512 | −3517312 |
| **full corrected cost≤18** | **−38000400** | **−1831151992** | **−21234143413** | **−629276828575/6** | **1124746** | **−29498956** |

Higher terms: `Q₄ = −53376077905147/192`, `Q₅ = −859725939503989/1920`, `Q₆ = −7265311502233307/15360`; all `Q₀..Q₆ < 0` (no finite-order cancellation). Exact ratio `E_u/(2C_log) = 228893999/9500100`; leading-log numerator `K = 38000400 = 32035216 + 2104704 + 3860480`.

### Raw-inventory audit

- Missing-even insertion tables: 106 orbit rows, 4,408 supports, 9 monomials, exact aggregate amplitudes `2/81, 2/81, 1/8, 1/108, 1/32, 1/144, 9/32, 7/48, 349/256`, leading-log numerator `2104704`.
- Cost-18 census: 393 connected-odd orbits / 20,528 supports (all with nonzero even-face boundary) plus 4 disconnected-odd cube-bridge orbits / 144 supports; combined 397 orbits / 20,672 supports. Connected aggregates `10/243 (448), 23/1296 (192), 7/1152 (112), 3/32 (2304), 275/512 (17472)`; cube sector adds `+1/216` on `(1,10),(2,4)` and `0` on `(1,16),(2,1)`; combined aggregates `10/243 (448), 29/1296 (240), 7/1152 (112), 3/32 (2304), 275/512 (17568)`.
- All 397 amplitude-table rows satisfy `weighted = amplitude × orbit_size` and match the raw spin-reduction / reduced-DSU / disconnected tables with 0 mismatches.

## Errata (report text only; underlying certificates correct)

1. In the companion full cost-18 Borel report, the prose statement that the cost-18 sector contributes `(-40960, -202691584, ...)` should read `(-3860480, -202691584, ...)`; `−40960` is only the first monomial's `Q₀`. The report's cost-18 `Q₃` table total `−36515168520` should be `−41130808256/3`; both its machine-readable certificate and the full `Q₃ = −629276828575/6` are correct.
2. In a prior-wave jet report, the per-monomial row for `ρ_{1/2}³ρ_1⁵ρ_{3/2}` prints `Q₁ = −3526272, Q₂ = −45886080, Q₃ = −309276000`; the exact values are `Q₁ = −102144, Q₂ = −1629792, Q₃ = −10992080` (with `Q₀ = −1536`, `G₀ = 192`, `G₁ = −6144`). The stated totals in that report are correct; only the row is wrong.

## Verdicts and limits

- The canonical full cost-18 series, inventory aggregates and Borel-Stokes jet are confirmed exactly.
- The intermediate 393-orbit value `−7963769717/547930452787200` (`K = 37,992,720`) is connected-odd only and omits the cube-bridge contribution (`β¹⁸ + 604800/547930452787200`, `K + 7680`); it must not be quoted as the full connected-odd value.
- Residual dependence: exact orbit amplitudes and exhaustive enumeration outputs are inherited tables; this replication checks their consistency, aggregation and all downstream exact algebra but does not rerun the SU(2) evaluator or the C search. All-order Borel cancellation remains open, as do all actual 4D SU(2) Wilson statements.
- Reproduction: `python3 replicate.py` (pure standard library, exact `Fraction`; reads the published campaign tables read-only); expected result `REPLICATION VERDICT: PASS`, 54 assertions, 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
