# Certified Constants for the Emerging Cost-18 Even-Spin Family and Corrected Partial Series-Borel Ledger

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite enumeration, exact orbit reduction, exact rational evaluation; independently audited): the newly landed cost-18 missing even-spin family has 16,568 area-16 connected odd supports with fixed mod-2 boundary `B0` of 8 links and candidate-count distribution `{0:10072, 1:912, 2:192, 3:5392}`; 17,472 distinct valid `(O,Q)` pairs; 326 orbits under the 64-element stabilizer with sizes in `{16,32,64}` summing to 17,472; and exact amplitude classes `1/24576` on 384 configurations plus `1/32768` on 17,088 configurations, giving exact coefficient `384/24576 + 17088/32768 = 275/512` of `rho_{1/2}^{16} rho_1`.
  2. `PROVED` (exact rational formal series from definitions): the single-family corrected-partial ledger values `beta18 = -8019352517/547930452787200`, `beta20 = 264754504951/65751654334464000`, decomposition `old beta20 + nine-monomial correction + new-family correction`, and Borel leading-log chain `K = 33,016,720 -> 35,121,424 -> 38,500,624` with thresholds `A20 > -264754504951/62705664000` and `A20 > -2406289/2621440`. These are exact as partial values, but they are not the full connected-odd cost<=18 constants.
  3. `PROVED-CONDITIONAL` (exact algebra conditional on the full cost-18 orbit-amplitude inventory, which is table-audited and cross-evaluated here): the full cost<=18 connected-odd values are `beta18 = -7963164917/547930452787200`, new cost-18 leading sum `36757/32614907904`, new cost-18 Borel numerator `3,860,480`, cumulative `K = 38,000,400` and `Q0 = -38,000,400`; extended known cost<=20 values (all five cost-18 monomials plus old cost<=20 support) are `beta20 = 260017303951/65751654334464000` and `K = 38,981,904`, with thresholds `A20 > -260017303951/62705664000` and `A20 > -2436369/2621440`.
  4. `ERRATUM` (wording only): the public version of the single-family report says "Borel strict positivity" where its main report says "Borel strict negativity" for the same inequality. Correct statement: the leading-log numerator `K = 38,500,624 + 41,943,040*A20` is strictly positive (equivalently `C_log = -K/pi` strictly negative) iff `A20 > -2406289/2621440`. The numerical threshold is correct.
  5. `CONFLICT-REGISTERED`: nine entries (four value/count reconciliations, one wording erratum, one stale consumer-text entry, one minor missing artifact, one pending companion report, one exact connected-only reconciliation). No headline numerical constant of the single-family report failed reproduction; all values are exact in their declared partial scope, and every apparent conflict is exactly reconciled.
- **Scope:** exact finite strong-coupling graph/spin-network enumeration and formal power-series/Borel algebra on the `8^4` torus only. No actual 4D SU(2) Wilson existence, mass-gap, `(H2)`, continuum or Clay claim is made or promoted. All actual-Wilson targets remain `OPEN`.
- **Constants:** `16,568`; `{0:10072, 1:912, 2:192, 3:5392}`; `17,472`; `326`; `384`; `17,088`; `275/512`; `275/268435456`; `-9625/12884901888`; `-8019352517/547930452787200`; `264754504951/65751654334464000`; `-2406289/2621440`; `38,500,624`; `-7963164917/547930452787200`; `36757/32614907904`; `3,860,480`; `38,000,400`; `260017303951/65751654334464000`; `38,981,904`; `-260017303951/62705664000`; `-2436369/2621440`; `17,568` (with 96 zero-amplitude disconnected supports); five cost-18 sums `10/243`, `29/1296`, `7/1152`, `3/32`, `275/512`.
- **Files:** `REPORT.md`, `CLAIM.md`, `certify.py`, `certify.log` (`SUMMARY PASS=81 FAIL=0 TOTAL=81`), `constants_table.csv` (30 certified/partial/reconciled rows), `conflicts.json` (9 conflict/artifact entries with exact arithmetic and line locks), `crosscheck_rerun.log`, `inputs_sha256.json`.
- **One-line public summary:** Independent exact certification confirms the 17,472-configuration cost-18 even-spin family (coefficient 275/512), certifies and reconciles the partial and full corrected series-Borel constants, and flags partial-scope, count-scope, wording, and consumer-text conflicts (finite spin-network algebra only; actual Wilson open).
- **Opening exploited -> result -> ledger status change:** the late single-family cost-18 even-spin report (17,472 configs, 326 orbits, 275/512, partial beta18/beta20/K) and the concurrent full cost-18 inventory -> clean-room exact series engine, independent pair enumeration, orbit decomposition, amplitude cross-check, full reconciliation and conflict register -> C21-L3 (constants/quantifier/scope audit; kill/retain register) moves from OPEN to audited with 81 PASS / 0 FAIL and an explicit consumer constant table; C21-L7 (series/Borel stale-constant audit) records exact stale/partial entries; actual-Wilson G17 remains OPEN.

---

## 1. What was exploited and why it is new

A single-family cost-18 even-spin computation landed after the previous constant-registry snapshot, claiming a 17,472-configuration family with 326 orbits and exact coefficient 275/512, together with a corrected-partial cost-20 series/Borel ledger (`beta18`, `beta20`, `K = 38,500,624`, two `A20` thresholds). Simultaneously, a fuller cost-18 connected-odd inventory and a follow-on ledger circulated several different values for "full" `beta18` and `K` (`-7966457717/... + (10/243)/2^23`, `-7963769717/...`, `-7963164917/...`; `K = 37,951,760 + 995,328*S`, `37,992,720`, `38,000,400`). No independent clean-room certification or single reconciled table existed. This audit supplies both.

## 2. Exact series certification from definitions

The harness independently implements normalized `t_n(beta) = (n+1) I_{n+1}(beta) / I_1(beta)` as exact `Fraction` power series through `beta^20` (`I_n(beta)/beta = sum_m beta^{2m+n-1}/(2^{2m+n} m! (m+n)!)`), monomial products, and the leading-log formula `K = 2*c*prod (j+1)^m * sum_{j odd} m` with activity cost `sum j*m`. No seed engine is imported.

Reproduced exactly:

| quantity | exact value | status |
|---|---:|---|
| old-support `beta^18` | `-5694677477/547930452787200` | `PROVED` (old boundary support only) |
| old-support `beta^20` partial | `57453578057/21917218111488000` | `PROVED` (old support only) |
| nine-monomial correction `beta^20` | `7075507289/3287582716723200` | `PROVED` |
| new-family `beta^18` shift | `275/268435456` | `PROVED` |
| new-family `beta^20` shift | `-9625/12884901888` | `PROVED` |
| single-family corrected-partial `beta^18` | `-8019352517/547930452787200` | `PROVED` partial |
| single-family corrected-partial `beta^20` | `264754504951/65751654334464000` | `PROVED` partial |
| single-family `K` chain | `33,016,720 -> 35,121,424 -> 38,500,624` | `PROVED` partial |
| full cost<=18 connected-odd `beta^18` | `-7963164917/547930452787200` | `PROVED-CONDITIONAL` on full inventory |
| full cost<=18 `K` / `Q0` | `38,000,400` / `-38,000,400` | `PROVED-CONDITIONAL` on full inventory |
| extended known cost<=20 `beta^20` | `260017303951/65751654334464000` | `PROVED-CONDITIONAL` partial |
| extended known cost<=20 `K` | `38,981,904` | `PROVED-CONDITIONAL` partial |

The old-support `beta^20` decomposition is exact: `57060613457/21917218111488000 + 641/130459631616 + 413/64424509440 + 35/14495514624 + 9/2147483648 = 57453578057/21917218111488000`. The mixed-family leading-log numerators are exactly `11,520`, `10,752`, `483,840`, `497,664` (`A,B,C,D`), confirming `old cost<=16 K = 8,372,560`, `old cost<=18 K = 32,035,216`, `old cost<=20 K = 33,016,720`, `nine-missing K = 2,104,704`, and `cost<=16 corrected K = 10,477,264`.

Thresholds from definitions: `beta20 > 0` iff `A20 > -known_beta20 * 2^20`; Borel numerator `K > 0` iff `A20 > -K/41,943,040`. This gives `-264754504951/62705664000` and `-2406289/2621440` for the single-family partial ledger, and `-260017303951/62705664000` and `-2436369/2621440` for the extended known ledger. The old single-family threshold `-57453578057/20901888000` and old Borel threshold `-412709/524288` reproduce the earlier old-support values.

## 3. Independent combinatorial audit of the 17,472-configuration family

From the seed area-16 support list and the 64-element plaquette action only, without importing any seed script:

- 16,568 supports of 16 faces each, all with the same mod-2 boundary `B0` of 8 links (computed from the 24,576 plaquette-link incidences).
- Recomputing the coverage and exact SU(2) fusion conditions at every link gives candidate-count distribution `{0:10072, 1:912, 2:192, 3:5392}` and exactly 17,472 pairs; the seed pair file is set-equal to this independent set.
- The 64-element plaquette permutation (`gmap`, `64 * 24576` uint16 entries, identity row verified) decomposes the 17,472 labelled configurations into exactly 326 orbits, sizes only `16, 32, 64`, size sum 17,472, zero images outside the enumerated set, complete coverage; the seed orbit file is set-equal to this decomposition.
- Amplitude evaluation log: 326 rows, amplitudes only `1/24576` or `1/32768`; weighted counts `x = 384`, `y = 17,088` (`x + y = 17,472`); solving the two-equation system independently gives the unique solution `x = 384`, `y = 17,088`; total `384/24576 + 17088/32768 = 275/512`.
- The evaluated `(orbit_size, amplitude)` multiset for all 326 orbits is exactly equal to the connected-sector rows of the full cost-18 inventory table for `rho_{1/2}^{16} rho_1`. A third independent exact evaluator (S^3 quaternion moment contraction) was rerun on the three representatives used by the seed cross-check and reproduces `1/24576`, `1/32768`, `1/24576` with `MATCH True` (`crosscheck_rerun.log`).

The full five-monomial cost-18 table was audited row-by-row: 397 rows, contiguous indices, every `weighted = orbit_size * amplitude` exact, sizes in `{16,32,64}`, total 20,672 supports, monomial sums `10/243`, `29/1296`, `7/1152`, `3/32`, `275/512` with supports `448`, `240`, `112`, `2,304`, `17,568`. Removing the four disconnected-cube rows (two amplitude `1/10368` on `rho_{1/2}^{10} rho_1^4`, two amplitude `0` on `rho_{1/2}^{16} rho_1`) recovers the connected-odd sector: 393 rows, 20,528 supports, with `(1,10),(2,4): 23/1296 / 192` and `(1,16),(2,1): 275/512 / 17,472`. Thus 17,472 and 17,568 differ exactly by 96 zero-amplitude disconnected supports.

## 4. Exact conflict reconciliation

All values below are exact; differences are computed from definitions, not quoted.

| id | conflict | exact reconciliation |
|---|---|---|
| C1 | partial vs full `beta18` | full - single-family partial = `56187600/547930452787200`; difference equals the other four cost-18 monomials (including cube contribution) |
| C2 | stale intermediate full `beta18` | `-7963164917/547930452787200 - (-7963769717/547930452787200) = 604800/547930452787200 = 1/905969664 = 1/(216*2^22)`; `K` shifts by `+7,680` from `37,992,720` to `38,000,400` |
| C3 | count `17,472` vs `17,568` | connected-odd 17,472 plus 96 zero-amplitude disconnected supports; same amplitude `275/512` |
| C4 | `K = 38,500,624` vs `38,000,400` | different cost cutoff/family sets: `33,016,720 + 2,104,704 + 3,379,200` vs `32,035,216 + 2,104,704 + 3,860,480`; extended cost<=20 known is `38,981,904` |
| C5 | "Borel strict positivity" in public report vs "negativity" in main report | wording erratum only: `K > 0` (that is, `C_log < 0`) iff `A20 > -2406289/2621440`; threshold itself correct |
| C6 | connected-only partial `-7966457717/547930452787200 + (10/243)/2^23` | full minus this expression equals `1/(216*2^22)`, the disconnected cube-bridge term |
| C7 | stale consumer text | earlier ledger/DOSSIER/DIRECTIVES quote cost<=16-only partial `-3455397773/136982613196800` and mark full `beta18`/cost<=18 jet OPEN; follow-on ledger omits the `-8019352517/...` intermediate. Consumers must quote final `-7963164917/547930452787200` with partial labels |
| C8 | missing minor artifact | single-family cross-check log was not persisted; this audit reran it read-only and saved `crosscheck_rerun.log` |
| C9 | pending companion report | a companion chief audit has artifacts but no report at snapshot; the follow-on campaign report is complete with 26 PASS / 0 FAIL |

## 5. Artifact and scope audit

All files listed in the two seed report file sections exist; the single-family public submission inbox directory exists, its manifest file hashes match the submitted file, and all headline constant strings are present in both the main and public reports. One minor missing persisted log (C8) and one stale launch-seed ledger (C7) are flagged. No toy, finite-model, conditional, or adjacent-dimension result is presented as an actual 4D SU(2) Wilson proof; all actual-Wilson ledger rows remain `OPEN`.

## 6. Reproducibility

`certify.py` is pure Python 3 standard library with exact `Fraction` arithmetic and no seed-engine imports. It reads seed artifacts read-only and writes only its own outputs. Two consecutive runs produce byte-identical `certify.log` (SHA-256 `2e3c62aead92a7ec81c1db4e4f38108482cfe751e0a31fbf7f22e133f8cf3e91`) and the same result digest `e3a3402ecd0c9ed8e1badef4ea60500dded8174b1e00bce62c6c5d592fd47003`, ending `SUMMARY PASS=81 FAIL=0 TOTAL=81` including five corruption-sensitivity checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
