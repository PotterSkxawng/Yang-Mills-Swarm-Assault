# earlier report - Certified Merged report Verdict Table (C24-L1)

## Integrator card

| Field | Content |
|---|---|
| **Exact claim** | A single machine-generated, hash-pinned verdict table merging all 24 report campaign ledgers (192 load-bearing items), the 89 non-seed report campaign verdict-card rows filed at snapshot, all 470 report CLAIM files, and the report adjudicated baseline (20 campaigns, 160 items, 194 dossier verdict-card rows), with every label normalized to the seven-label contract, headline constants exactly re-derived with rational arithmetic, scope audited, and open leaves preserved. Every one of the 192 report items is accounted for; 153 OPEN, 25 PROVED, 8 PROVED-CONDITIONAL, 1 COUNTEREXAMPLE, 5 C24 work-status rows marked MOVED (non-contract). |
| **Label** | **PROVED** (certified exact enumeration + rational-arithmetic checks: **89 PASS / 0 FAIL**) for the merged-table claims. No actual-Wilson target is closed: all **24/24** report bottleneck rows (G1-G24) and all **20/20** report actual-Wilson bottlenecks remain **OPEN**. |
| **Scope** | Meta-level certification/synthesis only. Counts, labels, constants and scopes are extracted verbatim from the named source files at snapshot `2026-12-24T00:13:54Z`; no mathematical theorem is asserted here beyond exact arithmetic identities and finite enumerations. Actual 4D SU(2) Wilson claims in the table are recorded at their source scope only; toy / finite / model / conditional results are never promoted. |
| **Headline constants (exact)** | `c=1/8192=2^-13`; `delta=e^c-1=1.220777633837710762776e-4`; `a*=ln(1/delta)=9.010852311502157264` (enclosure width `5.1e-34`); `log(3/delta)=10.109464600170266`; `Phi_*=2.79425e-5<2/137`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`; `26311/10^7<log(3425/3416)<26312/10^7` (true value `0.0026311957878651824...`); `16*3^4*(1/13824)=3/32` exactly; `887/6144<149/1000<3/20<521/2048`; `C_Q8(1)=7/4`, `c*=4/7`; `beta_W=55615/100000=11123/20000=0.55615` with corrected margin `8.289342e-6` exact; `(7/4)*(4/7)=1`; `1-e^{-2c}=2.44110825e-4<1/4096`; full list E01-E26 in `VERDICT_TABLE.md` section 4. |
| **Files** | `the working archive report/CLAIM.md`; `the working archive report/merge_verdicts.py` (pure stdlib, single file); `the working archive report/VERDICT_TABLE.md` (150 KB, sha256 `00901293d26b35f8054eb4a4b72cc9b35d69a889bdb85e5884d823d6732586d6`); `the working archive report/verdicts.json` (934 KB machine-readable, sha256 `a22beea29eff6df9d3c1ef437e779b2dacd17969b626df1976776998a070fb9e`); `the working archive report/CHECK_LOG.txt` (89 PASS / 0 FAIL, sha256 `9d12f49e52bf581da1eaff486ff7bd62c68c58df43858ce2e74f0078db33df99`). |
| **One-line public summary** | A pure-stdlib merger and exact-arithmetic certifier builds the single report verdict table from all 24 campaign ledgers, report claims and the adjudicated report baseline: 192 report items (153 OPEN, 25 PROVED, 8 PROVED-CONDITIONAL, 1 COUNTEREXAMPLE, 5 C24 work-status), 0 toy-to-Wilson overclaim flags, 26 exact constant checks re-derived by rational enclosures, and 7 recorded errata; no actual-Wilson bottleneck is closed. |
| **Opening exploited** | report final dossiers/ledgers + report global live ledger (G1-G20 all actual-Wilson OPEN) + report launch/updated ledgers (`campaigns/report/C01..C24/LEDGER.md`, 24x8 items) + report CLAIM/REPORT verdict-card rows as they landed. The opening is that all verdict labels, constants and open leaves can be machine-extracted and exactly cross-checked rather than prose-synthesized. |
| **Ledger item moved** | **C24-L1** (primary; LANES.md row earlier report): merged verdict table with exact labels, constants and open leaves delivered. Related C24-L5 credit/licence metadata crosswalked (earlier report authoritative). |

---

## 1. What was delivered and how to rerun

`merge_verdicts.py` is a single-file pure-stdlib script (`argparse, collections, fractions, glob, hashlib, json, os, re, sys`). It reads, read-only:

- `campaigns/report/C01..C24/{LEDGER,DOSSIER,LANES}.md` and `campaigns/report/LIVE_LEDGER.md`;
- `campaigns/report/C01..C20/{LEDGER,DOSSIER}.md` and `campaigns/report/LIVE_LEDGER.md`;
- `the working archive*/{CLAIM,REPORT}.md`;
- `the working archive report/PUBLIC_EXTERNAL_SYNTHESIS.md`, `the working archive report/REPORT.md`;
- existence check of `the working archive report/REPORT.md`.

It writes only `VERDICT_TABLE.md`, `verdicts.json`, `CHECK_LOG.txt` in its own slot directory. Rerun (isolated, no site packages):

```
python3 -I -S -B the working archive report/merge_verdicts.py --stamp "$(date -u +%Y-%m-%dT%H:%M:%SZ)" --write
```

Outputs are deterministic given frozen inputs and `--stamp` (sorted traversal, no wall-clock reads, JSON with `sort_keys=True`). Because report was live while this lane ran, inputs changed between successive invocations; the snapshot is pinned by the per-file sha256 manifest in `verdicts.json`.

`VERDICT_TABLE.md` sections: 0 snapshot summary; 1 campaign summary (24 rows); 2 master merged verdict table (192 item rows: ID, report target, report label, claimants (with `*` = REPORT filed), report baseline labels, report status excerpt, extracted constants); 3 report campaign verdict-card rows (89 non-seed rows); 3b report adjudicated verdict-card rows (194 rows: claim, normalized labels, scope, open leaves, evidence); 4 exact constants ledger (E01-E26); 5 open leaves and errata.

## 2. Snapshot census (2026-12-24T00:13:54Z)

**report (in flight):**
- 24 campaigns C01-C24; **192** load-bearing ledger items (24x8, IDs complete and unique).
- report ledger primary labels (first contract token of each status cell): **OPEN 153, PROVED 25, PROVED-CONDITIONAL 8, COUNTEREXAMPLE 1, UNLABELLED 5** (the 5 are C24 synthesis rows using the non-contract work-status `MOVED (snapshot)`, recorded as erratum E-469-06).
- report LIVE_LEDGER: **24** bottleneck rows G1-G24, all **OPEN**.
- report CLAIM files: **470** (448 mapped to a campaign, 22 unmapped reserve slots); 51 claims sit in reserve/extra slots outside the 480-slot LANES board; 419 claims occupy LANES slots with 0 slot/campaign conflicts; 0 mapped claims lack an own-campaign ledger item; 193 mapped claims have a filed `REPORT.md`, 194 `REPORT.md` files exist on disk; **188/192** report items have at least one claimant.
- report campaign lead verdict-card rows filed (non-seed): **89** across **11** campaigns (C01-C09, C11, C24); 13 campaigns remain at launch-seed dossiers.
- LANES: 480 slot rows (24x20), 480 unique slots; 242 rows name an explicit ledger ID in the assigned text (template omits IDs on lane-free/role rows); 1 advisory claim/lane-id mismatch (earlier report names C18-L5 while LANES assigns C18-L1).
- Scope audit: **39/39** non-OPEN report ledger items carry an explicit scope limiter in their status text (model / finite / abstract / reduced chart / model-class / etc.; 38/39 by lexical limiter, the remaining one is a C24 MOVED work-status row); **89** report verdict-card rows all scope-qualified; **0** toy/model-to-actual-Wilson overclaim flags.

**report adjudicated baseline:**
- 20 campaigns C01-C20; **160** ledger items (20x8, complete); item primary labels **OPEN 66, PROVED 61, COUNTEREXAMPLE 11, PROVED-CONDITIONAL 15, UNLABELLED 7**.
- **194** dossier verdict-card rows parsed: 18 campaigns in standard `Claim|Label|Evidence|Actual-Wilson scope|Open leaves` format, C02 in its `#|Claim|Label|Source/evidence|Scope` variant, C14 via its `ID|Status|Exact content and scope|Evidence` ledger-status table, C16 prose-only (no table) recorded explicitly as a synthesized campaign-level row.
- Dossier-card label-token histogram: COUNTEREXAMPLE 56, NUMERICAL 11, OPEN 63, PROOF SKETCH WITH GAPS 2, PROVED 147, PROVED-CONDITIONAL 28.
- report LIVE_LEDGER: **20/20** rows G1-G20 have actual-Wilson status **OPEN**.

## 3. Exact arithmetic certification (pure-stdlib rational enclosures)

No floats or third-party libraries are used in any check. `exp(x)` and `ln(y)` are enclosed with exact `Fraction` Taylor/atanh series plus explicit geometric-tail remainder bounds; `a*=ln(1/delta)` is evaluated as `13*ln(2)-ln(delta/c)` with `delta/c=1.000061...` so the atanh series converges in a few exact terms (enclosure width `5.1e-34`). All 26 exact checks carry a provenance assertion (file + line where the constant is printed) and all pass:

- **E01-E04:** `1/8192=2^-13=0.0001220703125`; `delta=1.220777633837710762776e-4` (19 s.f. literal `1.220777633837710765e-4` is correctly rounded, `|mid-literal|=3.5e-24 <= 5e-23`); `a*=9.010852311502157264` (`|mid-literal|=3.1e-16`, 16 s.f. literal `9.010852311502157`); `log(3/delta)=10.109464600170266` (rounds to `10.109464600170`).
- **E05-E08, E26:** `2/137=0.0145985401459854...`; `Phi_*=2.79425e-5` (and tighter `2.79425235e-5`) `< 2/137`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, `3/274+1/274=2/137`; `26311/10^7 < log(3425/3416) < 26312/10^7` with exact enclosure `0.002631195787865182408...`. **E26 records an erratum:** the 16-digit literal `0.002631195787865213` printed at `campaigns/report/C14/DOSSIER.md:15` and `campaigns/report/C14/LEDGER.md:49` is wrong by `3.06e-17` (correct 16-digit rounding: `0.002631195787865182`); the bracketing inequality and all downstream uses are unaffected.
- **E09-E13:** `m_imp/m_*=625/256`; `1-e^{-2c}=2.44110825e-4 < 1/4096`; `16*3^4*(1/13824)=3/32` exactly and `3/(512*(1/13824))=81=3^4` (so `eps>1/13824 => T_max<3`); `186/2821=0.065934065934...`; `log(60/31)=0.660357357737... > c`.
- **E14-E18:** `4(d-1)|beta_W|<1` at d=4 gives exactly `|beta_W|<1/12` (boundary `4*3*(1/12)=1`); `887/6144<149/1000<3/20<521/2048`; `C_Q8(1)=7/4`, `c*=4/7`, product 1; `167/5000=0.0334` (external Z2 heat-bath bound, cite-only); `1/16384=2^-14`.
- **E19-E25:** `beta_W=55615/100000=11123/20000=0.55615`; `0.015-0.014991710658=8.289342e-6` exact (legacy margin `8.280922e-6` also exact); `(1/8192)/(1/256)=1/32` (K5 leading-term consistency); `675/3619 > 1/71`, ratio `47925/3619=13.242608...`; `U_2(1)=(101-14*sqrt7)/108 in (0.592217421,0.592217423) subset (9/16,19/32)` via exact `sqrt7` rational bounds `264575131/1e8 < sqrt7 < 264575132/1e8`; `N_P=6n'^2(n'+1)^2 <= 24(n'+1)^4 <= 384 n'^4` for `n'=2n`, `1<=n<=100`, `2*384=768`; `x_B(12dp)-a*=3.004188e-7` vs reported `3.0041895e-7`, difference `1.07e-13 <= 5e-13` (consistent within the 12-dp truncation of `x_B`); C18 thresholds `8839/100000=0.08839`, `51/200=0.255`, `813/5000=0.1626`, `4421/50000=0.08842`.

Corruption/negative controls (8/8 detected): label typo `PROVFD -> UNLABELLED`; compound `OPEN; PROVED` tokenization; `PROVED-CONDITIONAL` not miscounted as `PROVED`; unqualified actual-Wilson `PROVED` row flagged; limited-scope `PROVED` row accepted; 7/8 ledger items detected incomplete; duplicate ID detected; backtick-protected `m^{|T|}` pipe kept inside one cell.

## 4. Scope and erratum register

- **No toy-to-Wilson overclaim found at snapshot:** 0 flags over 194 report dossier rows, 89 report non-seed verdict-card rows and 39 non-OPEN report ledger items; all 24 report G-rows and all 20 report actual-Wilson G-rows remain OPEN. The scope rule is a lexical screen (label in {PROVED, PROVED-CONDITIONAL, NUMERICAL, PROOF SKETCH WITH GAPS} + `wilson` in scope + no limiting qualifier); it complements, and does not replace, the line-locked audits of earlier report/472.
- **E-469-01:** seed artifact `the working archive report/REPORT.md` is absent; directory holds only `CLAIM.md`, `claims_index.json`, `extract_claims.py`, `refresh_census.py`.
- **E-469-02:** C14 `log(3425/3416)` decimal literal wrong at the 16th significant digit (see E26).
- **E-469-03 / E-469-07:** 51 report CLAIM files occupy reserve/extra slots outside the 480-slot LANES board (29 mapped to a campaign by header text, 22 unmapped); they are included in claim counts and excluded from LANES consistency checks.
- **E-469-04:** C24 ledger launch row conflict (C24-L5 listed lane earlier report) has been repaired by the Chief crosswalk in `campaigns/report/C24/LEDGER.md:12-21`; this table follows LANES/mission (C24-L1).
- **E-469-05:** advisory only - earlier report claims C18-L5 while LANES assigns C18-L1.
- **E-469-06:** 5 C24 ledger status cells (C24-L2, L3, L4, L5, L8) use the non-contract work-status `MOVED (snapshot)` and contain no seven-label token; recorded as UNLABELLED/MOVED, not converted into a mathematical verdict.

**Related C24-L5 credit metadata:** the authoritative report external synthesis/credit register is earlier report (23 credit/licence rows, 105/105 checks per the C24 ledger snapshot); the earlier report synthesis credits and restrictions (an external public claim Apache-2.0 pins; Goldstein/Guevara/Armstrong Apache-2.0 + CC-BY-4.0; Srivats Apache-2.0; Bundschu Apache-2.0; Tanaka CC-BY-4.0; Whetstone CC-BY-4.0/MIT; Pei CC-BY-4.0; Yates CC-BY-4.0; Bhattacharjee MIT/CC-BY-4.0; unlicensed repos cite-only, never copy) remain the baseline carried into this table's source manifest.

## 5. Limits

- The snapshot is mid-wave: report verdict rows/reports were still landing (claim count moved 463 -> 470 and report count 170 -> 194 during the lane), and 13/24 dossiers remain launch-seed; rerun `merge_verdicts.py` at wave close to refresh counts and pull in late verdict rows.
- Lexical constant extraction populates the per-row `Constants` column; only the E01-E26 registry is arithmetically certified. Fractions inherited verbatim from dossiers (e.g. `887/6144`) are attested by source line, not re-proved from first principles here.
- report C16 has no row table in its dossier; its single table row is explicitly flagged as synthesized from the prose verdict (label OPEN for actual Wilson; model-class barriers PROVED/COUNTEREXAMPLE).
- The scope screen is heuristic and conservative; absence of flags certifies only that no unflagged lexical overclaim pattern was present in parsed rows at snapshot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
