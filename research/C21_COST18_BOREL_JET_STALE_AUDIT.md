# Integrator card

- **Exact claims / labels:**
  - `PROVED` (exact rational formal Borel algebra, computer-assisted independent recomputation; conditional on the published 397-orbit / 20,672-support cost≤18 amplitude table): the full corrected connected-odd cost≤18 Borel-Stokes jet at `t=2` through `u^3 log u` is
    `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`, `Q3 = -629,276,828,575/6` (with `Q_N = pi A_N` in `B E(t) = sum_N A_N u^N log u + analytic`, `u = 1 - t/2`), with `G0 = 1,124,746`, `G1 = -29,498,956`. All four `Q0..Q3` are strictly negative (no finite-order cancellation). The leading lateral Stokes magnitude is `2|Q0| = 76,000,800`; the exact ratio is `E_u/(2 C_log) = Q1/(2Q0) = 228,893,999/9,500,100 = 24.093851538405...`; the quadratic Stokes prefactor `2Q0 - Q1 x + Q2 x^2` has exact Sturm positive-root count `0` and negative discriminant `-3,102,129,929,005,353,536`.
  - `PROVED` (exact finite series reconciliation): the new cost-18 missing-even-spin sector contributes `Q = (-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)`, `G0 = 124,512`, `G1 = -3,517,312`, and β18 leading sum `36,757/32,614,907,904`. The full corrected β18 coefficient is `-7,963,164,917/547,930,452,787,200`, cumulative leading-log numerator `K = -Q0 = 38,000,400`, and `beta^10..beta^16` remain `1153/2211840`, `-185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`.
  - `PROVED` (independent orbit-table audit, conditional on the underlying orbit enumerator): 393 connected cost-18 orbits / 20,528 supports plus 4 disconnected-cube-bridge orbits / 144 supports give 397 orbits / 20,672 supports; the five monomial sums are `(1,8)(2,5): 10/243`, `(1,10)(2,4): 29/1296` (connected part `23/1296` + disconnected `1/216`), `(1,12)(2,3): 7/1152`, `(1,14)(2,2): 3/32`, `(1,16)(2,1): 275/512`. The earlier missing-even-spin tables (106 rows, 4,408 supports) reproduce all nine cost≤16 monomial sums. The disconnected-odd search log audits all 1,674 generated candidates (132 valid even-spin outputs, 0 connected full configs), so no unsearched candidate in that sector was found.
  - `COUNTEREXAMPLE` / `ERRATUM` (stale constants, consumer-DAG sweep): the corrected **partial** cost≤18 jet `Q = (-34,139,920, -1,628,460,408, -18,677,725,797, -182,338,404,021/2)`, β18 `-8,580,682,517/547,930,452,787,200`, ratio `203,557,551/8,534,980`, leading magnitude `68,279,840` is not the complete cost≤18 jet: it omits the 3,860,480 leading-log units of the new cost-18 sector. The old boundary-support constants `Q = (-32,035,216, -1,531,579,704, -17,612,915,901, -172,458,078,429/2)`, β18 `-5,694,677,477/547,930,452,787,200`, `K = 32,035,216` are restricted-subclass arithmetic only. Both sets still appear in stale consumers: public `RESULTS.md:575`, `research/COST18_COMPLETENESS_BETA18_BOREL_JET.md:13,33,35,37,38,45`, `research/EXACT_SERIES_BETA18.md:28,30,51,59,60`, `lean/YM/C09CORE/C09Core.lean:146,185`, the earlier series/Borel ledger line 25 (full β18/jet still marked OPEN), public `RESULTS.md:612`, the old-support Lean kernels `Beta18Kernel.lean:12,155,162,174` and `SeriesCore.lean:508,522`, and several historical candidate notes. Kill as final values; retain only with explicit historical/partial labels.
- **Scope:** finite `8^4`-lattice 4D SU(2) strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette activity and its formal Borel algebra at `t=2`; exact rational arithmetic. Not a continuum or actual 4D SU(2) Wilson theorem. Actual-Wilson existence, mass gap, H2, O4c, and Wall-II remain `OPEN`.
- **Constants:** full jet `Q = (-38,000,400, -1,831,151,992, -21,234,143,413, -629,276,828,575/6)`, `G0 = 1,124,746`, `G1 = -29,498,956`; new cost-18 shift `Q = (-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)`, `G0 = 124,512`, `G1 = -3,517,312`; β18 `= -7,963,164,917/547,930,452,787,200`; `K = 38,000,400`; Stokes ratio `228,893,999/9,500,100`; lateral magnitude `76,000,800`; discriminant `-3,102,129,929,005,353,536`.
- **Files:** `checks.py` (pure-stdlib exact `Fraction` engine, orbit-table audit, Sturm certificate, 19-mutation corruption suite, stale-constant sweep), `checks.log` (64 PASS / 0 FAIL), `certificate.json` (machine-readable constants and stale-hit register).
- **One-line public summary:** Independent exact recomputation confirms the complete corrected cost≤18 Borel-Stokes jet through `u^3 log u`, reconciles the full β18 and leading-log numerator `38,000,400`, and line-locks the old/partial constants that must be retired from public, Lean, and ledger consumers.
- **Opening exploited → result → ledger change:** the cost≤18 orbit inventory closed the last missing even-spin sector after the corrected-partial jet was published; the remaining opening was that public/Lean/ledger consumers still carried the old boundary-support and corrected-partial numbers, and the C21 counterexample sweep had not line-locked those stale constants. Result: independent recomputation matches the full jet and β18/K exactly, audits the orbit aggregation and disconnected-odd search logs, and produces a kill/retain register. Ledger item moved: C21-L7 advances from OPEN to a certified stale-constant/consumer-DAG erratum and kill/retain register; it feeds C21-L1/C21-L2/C21-L8 and independently confirms the C17-L2/G17 full jet.
- **Label summary:** `PROVED` exact finite algebra/audit; `COUNTEREXAMPLE`/`ERRATUM` stale old-support and corrected-partial constants as final; `OPEN` actual 4D SU(2) Wilson consequences and all-order resummation.

## 1. Opening, method, and scope

The cost≤18 connected-odd inventory supplies 397 symmetry orbits / 20,672 supports and five exact monomial sums. The published corrected **partial** cost≤18 jet included only the old boundary-support terms plus the nine cost≤16 missing even-spin monomials and the unchanged area-18 all-half term; it did not include the new cost-18 even-spin sector. The campaign Chief later obtained the full jet through `u^3 log u` from those five sums. This report independently re-derives the entire result from the raw orbit/table rows with a from-definitions `Fraction` Borel-jet engine, audits the orbit and disconnected-odd logs, certifies the Stokes/Sturm sign statement, runs a corruption suite, and sweeps public, Lean, and ledger consumers for stale constants and toy-to-Wilson leaks.

Conventions: `z = 1/beta`, `u = 1 - t/2`, and near `t = 2`,
`B E(t) = sum_{N>=0} A_N u^N log u + analytic`, `Q_N = pi A_N`.
For `S_nu(z) = sum_k b_k z^k`, `b_k = (nu+1/2)_k (1/2-nu)_k / (k! 2^k)`, and `rho_{n/2} = (n+1) S_{n+1}/S_1`, the log coefficients are
`Q_N(S_nu) = (-1)^(nu+1) (nu+1/2)_N (1/2-nu)_N / (N!)^2`, and the product rule is
`Q_N(fg) = (1/N!) sum_{n+m=N} (-1)^m 2^m n! [Q_n(f) a_m(g) + Q_n(g) a_m(f)]`.
The engine evaluates these exact rational formulas through `u^3 log u`; raw coefficients are kept to order `MRAW = 7` (stability rechecked at `MRAW = 11`).

## 2. Orbit-table and missing-sector audit

- `pair_orbits`: cost≤16 count 109 (1 at cost 10, 18 at cost 14, 90 at cost 16), supports 4,488; cost-18 connected-odd count 393, supports 20,528, all with non-empty even-spin boundary.
- `cost18_sr.jsonl` (393 rows) and `cost18_fails_reduced.jsonl` (17 rows) cover every index 0..392 with non-null amplitudes; the sorted index order matches `pair_orbits`, every row has `weighted = amplitude * orbit_size`, and the merged `cost18_amplitudes.csv` matches the rebuilt aggregation row-by-row (397 rows, 0 mismatches).
- Disconnected-cube-bubble amplitudes: 4 connected orbits / 144 supports, `(1,10)(2,4)` sum `1/216`, `(1,16)(2,1)` sum `0`. Total cost-18 inventory: 397 orbits / 20,672 supports.
- Five exact cost-18 monomial sums and support counts are reproduced exactly:

| monomial | orbits | supports | amplitude sum | K=-Q0 | Q0 | Q1 | Q2 | Q3 | G0 | G1 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `(1,8)(2,5)` | 13 | 448 | `10/243` | 40,960 | -40,960 | -2,641,920 | -40,614,400 | -792,198,400/3 | 2,560 | -81,920 |
| `(1,10)(2,4)` | 6 | 240 | `29/1296` | 37,120 | -37,120 | -2,253,184 | -32,732,880 | -604,948,120/3 | 1,856 | -57,536 |
| `(1,12)(2,3)` | 6 | 112 | `7/1152` | 16,128 | -16,128 | -927,360 | -12,786,480 | -74,853,240 | 672 | -20,160 |
| `(1,14)(2,2)` | 44 | 2,304 | `3/32` | 387,072 | -387,072 | -21,150,720 | -277,347,456 | -1,544,830,272 | 13,824 | -400,896 |
| `(1,16)(2,1)` | 328 | 17,568 | `275/512` | 3,379,200 | -3,379,200 | -175,718,400 | -2,192,889,600 | -11,624,870,400 | 105,600 | -2,956,800 |
| **sum** | **397** | **20,672** | | **3,860,480** | **-3,860,480** | **-202,691,584** | **-2,556,370,816** | **-41,130,808,256/3** | **124,512** | **-3,517,312** |

- Missing cost≤16 even-spin sector: 106 rows (105 light + 1 heavy), 4,408 supports, reproduce all nine published monomial sums exactly.
- Disconnected-odd audit: the generator log reports 1,674 combined candidate representatives (`two_cubes 1,124`, `edge12 278`, `box10 272`); the search log contains 1,674 `OID` lines with total valid even-spin outputs 132; the analyzer reports 132 distinct full-config orbits, 0 fusion failures, 132 nonconnected, and 0 kept connected orbits. This supports the inventory's disconnected-odd caveat within its stated search scope.

## 3. Exact Borel-Stokes jet

Term-by-term assembly (exact `Fraction`):

| quantity | old boundary-support cost≤18 | cost≤16 missing | new cost-18 missing | **full corrected cost≤18** |
|---|---:|---:|---:|---:|
| `Q0 = pi A0` | -32,035,216 | -2,104,704 | -3,860,480 | **-38,000,400** |
| `Q1 = pi A1` | -1,531,579,704 | -96,880,704 | -202,691,584 | **-1,831,151,992** |
| `Q2 = pi A2` | -17,612,915,901 | -1,064,856,696 | -2,556,370,816 | **-21,234,143,413** |
| `Q3 = pi A3` | -172,458,078,429/2 | -4,940,162,796 | -41,130,808,256/3 | **-629,276,828,575/6** |
| `G0` | 923,338 | 76,896 | 124,512 | **1,124,746** |
| `G1` | -24,063,276 | -1,918,368 | -3,517,312 | **-29,498,956** |

Thus
`B E(t) = -(38,000,400/pi) log u - (1,831,151,992/pi) u log u - (21,234,143,413/pi) u^2 log u - (629,276,828,575/(6 pi)) u^3 log u + O(u^4 log u)`.

Every `Q0..Q3` is strictly negative, so no finite-order cancellation occurs. The lateral Stokes jump is
`Delta G(beta) = 2 pi i exp(-2 beta) (1/pi)[Q0 - (Q1/2) beta^-1 + (Q2/2) beta^-2 - (3 Q3/4) beta^-3 + O(beta^-4)]`,
with exact coefficients `Q0 = -38,000,400`, `-Q1/2 = 915,575,996`, `Q2/2 = -21,234,143,413/2`, `-3 Q3/4 = 629,276,828,575/8`. The quadratic truncation `2Q0 - Q1 x + Q2 x^2` has `Q2 < 0`, `Q0 < 0`, discriminant `-3,102,129,929,005,353,536 < 0`, and Sturm positive-root count `0`; hence it stays negative for every `beta > 0`. A Machin rational bracket certifies `pi` and `2 < c_* = 3 pi^2/11 < 3`, so `t=2 < c_*`.

Independent cross-checks: single-factor `rho_{1/2}, rho_1, rho_{3/2}` closed `Q0,Q1` formulas match the product rule; direct closed `Q0,Q1` formulas match product-rule values for all 23 monomials; reverse multiplication order leaves `Q` and raw series unchanged on all five cost-18 monomials; `MRAW = 7 -> 11` leaves `Q0..Q3` and `G0,G1` unchanged.

## 4. β-series reconciliation

Exact Bessel-ratio series through β18 reproduce the old coefficients β4..β16, old β18 `-5,694,677,477/547,930,452,787,200`, the missing cost≤16 β18 shift `-12,025,021/2,283,043,553,280`, and the new cost-18 leading sum `36,757/32,614,907,904`. The full corrected series is β10 `1153/2211840`, β12 `-185797/849346560`, β14 `1692667/11890851840`, β16 `51396613/11415217766400`, β18 `-7,963,164,917/547,930,452,787,200`. Equivalently `K = 38,000,400 = 8,372,560 + 23,662,656 + 2,104,704 + 3,860,480 = 10,477,264 + 23,662,656 + 3,860,480`.

## 5. Stale-constant and consumer-DAG kill/retain register

The automated sweep scanned public results, public Borel notes, the public Lean core, the earlier C17 ledgers/lanes/dossier/directives, and the prior Borel/partial-jet reports. Counts: 40 old-support token hits, 48 corrected-partial token hits, 8 retained full-value hits.

| verdict | source / line | claim | action |
|---|---|---|---|
| **KILL (old-support as final)** | `the public repository/RESULTS.md:575,612` | "full beta^18 coefficient -5694677477/547930452787200; Borel t=2 cumulative C_num=-32035216" (and a referee-summary repeat at line 612) | replace with full corrected β18 `-7963164917/547930452787200` and `K=38000400`; retain only as restricted old-support history |
| **KILL (old-support as final)** | `the public repository/research/COST18_COMPLETENESS_BETA18_BOREL_JET.md:13,18,33,35,37,38,45` | old full β18; "no mixed-spin cost 17/18"; old Borel jet `Q0=-32035216`, `Q1=-1531579704`, `G0=923338`, `G1=-24063276` and old composition values | supersede with full corrected β18, five new cost-18 monomials, full `Q0..Q3`/`G0,G1` and recomputed descendants; the "no cost-18 mixed" theorem is false outside the restricted boundary-support class |
| **KILL (old-support as final)** | `the public repository/research/EXACT_SERIES_BETA18.md:28,30,51,59,60` | old full β18/cumulative `32035216` and "full cost-18 mixed OPEN" | historical/restricted only; full corrected values govern |
| **KILL as corrected cumulative; RETAIN as restricted arithmetic** | `the public repository/lean/YM/C09CORE/C09Core.lean:146,185`; `the public repository/lean/YM/earlier report/Beta18Kernel.lean:12,155,162,174`; `the public repository/lean/YM/earlier report/SeriesCore.lean:508,522` | Lean arithmetic proves `-5694677477/547930452787200`, `16+512+13440+14784+637952+7683584+23662656+11520+10752 = 32035216`, and the old-support Borel identity | theorems are arithmetically true in the restricted class but stale as corrected Borel values; add/replace with full β18 and `38000400 = 10477264 + 23662656 + 3860480` identity if these files are presented as current |
| **KILL AS FINAL; RETAIN WITH "PARTIAL" LABEL** | corrected partial-jet report (Sections 2-4, lines 7,8,11,20,72,77,95,96,104; certificate lines 15-22) | `Q=(-34139920,-1628460408,-18677772597,-182338404021/2)`, β18 `-8580682517/547930452787200`, ratio `203557551/8534980`, magnitude `68279840`, `G0=1000234`, `G1=-25981644` | report itself labels these "partial cost<=18"; any consumer citing them as complete must switch to full `Q` and ratio `228893999/9500100` |
| **KILL STALE OPEN STATE** | internal series/Borel ledger line 25 and global live ledger G17 row | full β18 / cost≤18 jet listed `OPEN` pending cost-18 even-spin insertions | close once full β18/jet accepted; even-spin census is now complete for the connected-odd plus disconnected-cube sectors |
| **RETAIN (historical, correctly labeled)** | prior series/Borel ledger lanes/directives/dossier old/partial columns; public Lean line 185 restricted identity | historical old-support and partial values | keep only with explicit restricted/partial labels; do not use as consumer constants |
| **RETAIN (full)** | orbit-inventory report lines 3,5,7,52; C17 ledger lines 28,36,65; full-jet Chief computation | full β18 `-7963164917/547930452787200`, `K=38000400`, full `Q0..Q3`, `G0=1124746`, `G1=-29498956`, ratio `228893999/9500100` | current canonical finite algebra constants; independently confirmed here |
| **RETAIN (scope)** | orbit-inventory report and corrected-partial report scope statements | finite `8^4` spin-network/formal Borel algebra; "No actual-Wilson theorem is claimed" | no toy-to-Wilson leak found in these reports; keep explicit actual-Wilson OPEN in every consumer |

No toy-to-Wilson leak was found in the full/partial Borel reports: they explicitly state finite `8^4` graph/spin-network scope and leave all actual 4D SU(2) Wilson targets OPEN. The flagged defect is stale constants and stale OPEN/complete labels in downstream consumers, not an actual-Wilson overclaim inside those two reports.

## 6. Corruption controls and reproducibility

The corruption suite rejects all 19 mutations: dropping, sign-flipping, or scaling by `1+1e-5` any of the five cost-18 monomials; dropping the entire cost-18 sector; substituting the stale 18-term partial ledger; and adding `+1/10368` to a disconnected-cube amplitude. Every row-level identity `weighted = amplitude * orbit_size` is checked. `checks.py` is pure Python 3 stdlib, reads only the named seed tables/logs read-only, and writes only `certificate.json`. Log: **64 PASS / 0 FAIL**.

## 7. Remaining OPEN items

- Higher jet orders `u^N log u` for `N=4..18`, all-order resummation/cancellation, and sectorial Borel-Laplace remainders.
- Actual 4D SU(2) Wilson existence, mass gap, H2, O4c, and Wall-II remain `OPEN`; no finite-lattice or formal-Borel statement here is a continuum or Wilson theorem.
- Independent orbit enumeration beyond the published 397-orbit certificate and legal-torus general noncentral/complex critical membership remain outside this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
