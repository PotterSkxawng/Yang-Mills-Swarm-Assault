# Chief Referee Audit C17-C20: exact-series constants, weighted coherence, consumer contract, and public-claim standards

## Integrator card

| Field | Value |
|---|---|
| Exact claims / labels | **C17 cost≤18 series/Borel:** full β¹⁸ = `-7963164917/547930452787200`; full jet `Q0=-38000400`, `Q1=-1831151992`, `Q2=-21234143413`, `G0=1124746`, `G1=-29498956`, `K=38000400` - **PROVED** (exact finite arithmetic, independent repaired replay 42/42 PASS). The chief check script as published aborts (stale row count 393 vs 397) and has a zero-constant Bessel division - **ERRATUM**. The C17 formalization log's "corrected" β¹⁸ = `-8580682517/547930452787200` and `partial18` jet (`Q0=-34139920`, `Q1=-1628460408`, `Q2=-18677772597`, `G0=1000234`, `G1=-25981644`) are the **stale partial vector** (excludes the cost-18 sector `+36757/32614907904`) - **KILL as full/corrected**; retain only as partial. **C18 weighted coherence:** the three reported direct-vs-Gram FAILs are exactly a factor-256 normalization bug in the direct test engine, not a counterexample; corrected direct formulas reproduce Gram values `L=107/1075`, `R_w=1061/3225`, and XOR `R_w=3144/13975` - **PROVED** referee erratum. **C18 K=238:** the `a=6/5` independent check does not reproduce `B/δ ≥ 684.827802` (rigorous lower bound `684.826475`) or `Ω > 6.529167` (`6.529165`) and its threshold scan aborts at `Ω=3`; weaker `Ω > 6.528` passes - **NOT REPRODUCED / NUMERICAL**, must not be quoted as certified at printed digits. The `a=1` K=238 certificate passes 21/0 with `B/δ=692.795241` and `β_fail ≥ 22053/250000` - **PROVED** finite rational computation (reduced constant-mode model). **C18 moving-CFN:** script ends 37 PASS / 6 FAIL; at least one is a mis-specified uncentred witness - **OPEN/ERRATUM**, 0-FAIL claim unmet. **C20 curvature:** script crashes (`TypeError`, Fraction list index) and its claimed REPORT is absent - **KILL completion claim at snapshot; OPEN**. **C19/C20 audits:** seed fidelity 53/0 (2 findings), C19 ledger audit 111/1 (sole FAIL stale tag), C19 Peter-Weyl certificate 46/0, reruns 382/0 - **PROVED** finite checks. Thue-Morse half-space dimension is `2^(m-1)=2^K`, not `2^(K+1)` - **ERRATUM**; five stale occurrences remain in internal earlier-wave-linked C19 documents. **Public claims:** two public reports still carry superseded/retracted constants absent from the public errata file - **KILL/ERRATUM**. All actual 4D SU(2) Wilson `E`, mass gap, `(H2)`/`BP_loc` targets remain **OPEN**. |
| Scope | Referee audit of the four C17-C20 campaigns and the public claims they touch: exact finite-lattice strong-coupling series and Borel jets, product-Gaussian/non-Gaussian coherence testbeds, reduced constant-mode toron Ritz certificates, finite-lattice SU(2) curvature spectra, and consumer-contract scope. No actual 4D SU(2) Wilson existence, mass-gap, or `(H2)` theorem or counterexample is claimed. |
| Constants | Full β¹⁸ `-7963164917/547930452787200`; stale partial β¹⁸ `-8580682517/547930452787200`; cost-18 leading contribution `36757/32614907904`; full `Q0,Q1,Q2 = -38000400, -1831151992, -21234143413`; full `G0,G1 = 1124746, -29498956`; `K=38000400`; `E_u/(2 C_log)=228893999/9500100`; 4-star `n'=4` `R_w=1044495/1572608`, `R_coh=1044495/16399`; retracted public value `1048591/1572608`; corrected direct coherence `L=107/1075`, `R_w=1061/3225`; XOR `R_w=3144/13975`; K=238 `a=1` `B/δ=692.795240993`, `β_fail ≥ 22053/250000`; K=238 `a=6/5` independent lower bound `684.826475` vs quoted `684.827802`; K=210 `a=1` re-derived `680.710182` vs quoted conservative `680.315562`; Thue-Morse half-space dimension `2^K` at `m=K+1`; stale red flag `2^(K+1)`. |
| Files | `REPORT.md` (this public report); `audit.py` and `audit.log` (pure-stdlib deterministic referee audit, 66 PASS / 0 FAIL); `replay_cost18.py` and `replay_cost18.log` (independent repaired cost-18 replay, 42/42 PASS); `snapshot.json` and `evidence/` snapshot copies with SHA-256 recorded in `audit.log`. |
| One-line public summary | Referee audit of the four series/exploitation/moonshot/refutation campaigns: confirms the full cost-18 β¹⁸ and Borel jet, separates a stale partial vector still labelled "corrected", identifies three coherence check failures as a factor-256 normalization bug, flags an unreproduced K=238 constant quoted in a public consumer contract, and records two stale public claims still absent from the public errata file. |
| Opening exploited | Live C17-C20 claim logs and check scripts landed in the final hours of the wave, the prior-wave cost-18 orbit/amplitude tables, the C18 consumer contract, C19 ledger/Peter-Weyl certificates, C20 fidelity/lane audits and curvature script, plus the public research reports on cost-18 Borel jets and weighted coherence. |
| Ledger item moved | `C21-L3` (constants/quantifiers/scope kill-retain register) and `C21-L7` (stale constants and public-claim leaks), feeding `C21-L8`; touches `C17-L8`, `18-L5`, `20-L4` and global G17-G21. |

## 1. Method and snapshot

Evidence was frozen at 2026-12-24 00:10 UTC. For each campaign the referee read the live claim files, check scripts, check logs and any landed reports, then independently replayed or re-derived each load-bearing constant in pure Python 3 standard library (`fractions`, exact rational arithmetic, exact integer enumeration). Snapshot copies of every audited log and public claim were taken under `evidence/`; SHA-256 prefixes are recorded in `audit.log`. The audit script `audit.py` runs unattended and ends `SUMMARY PASS=66 FAIL=0`; an independent repaired replay of the C17 chief audit (`replay_cost18.py`) ends `ALL CHECKS PASS: 42 assertions`.

The referee does not modify campaign ledgers, lane boards, or public research files. Every verdict below is line-locked to a named artifact and is reproducible from `audit.py`. Labels use only `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; register actions are `KEEP`, `KILL`, `ERRATUM`.

## 2. C17 - exact series, Borel jet, legal torus

### 2.1 Full cost-18 coefficient and jet are confirmed; the published chief checker does not run

The cost-18 table has **397** rows: 393 connected-odd orbits (20,528 supports) plus 4 disconnected-odd orbits (144 supports). The four disconnected rows have weighted sums `+1/216` on `((1,10),(2,4))` and `0` on `((1,16),(2,1))`, giving combined monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512` and total cost-18 leading contribution `36757/32614907904`. From these tables the exact series through β¹⁸ is

`β⁴/128 - β⁶/768 + β⁸/1536 + 1153 β¹⁰/2211840 - 185797 β¹²/849346560 + 1692667 β¹⁴/11890851840 + 51396613 β¹⁶/11415217766400 - 7963164917 β¹⁸/547930452787200 + O(β²⁰)`.

The corrected full Borel-log jet is `Q0=-38000400`, `Q1=-1831151992`, `Q2=-21234143413`, `G0=1124746`, `G1=-29498956`; cumulative leading-log numerator `K=38000400`; `E_u/(2 C_log)=228893999/9500100=24.0938515…`. All values are **PROVED** by exact rational arithmetic in the repaired replay (42/42 PASS).

The published chief check script has two blocking defects, both **ERRATUM**:
1. It asserts `len(rows)==393` for the cost-18 CSV. The CSV has 397 rows (the four disconnected rows are indices 393-396), so the run aborts with `AssertionError: cost18_amplitudes.csv has 393 rows` before any series arithmetic executes. Repair: assert 397 and verify rows 0-392 against the connected tables and rows 393-396 against the disconnected table.
2. Its Bessel-ratio computation calls formal series division on `raw_I(n+1)` and `raw_I(1)`, both of which have zero constant term, producing `ZeroDivisionError: Fraction(0, 0)` at `out[n] = s / b[0]`. Repair: factor out one power of β before dividing. With both repairs the script passes all 42 assertions and prints the full β¹⁸ and jet above.

**Register:** full constants `KEEP` (`PROVED`); original checker status `KILL` as "passing" until repaired; repaired replay `KEEP`.

### 2.2 The formalization log carries the stale partial vector under the label "corrected"

The C17 formalization check log prints and asserts:
- `PASS series beta^18 got -8580682517/547930452787200 expected -8580682517/547930452787200`;
- `PASS partial18 Q0..Q2 = -34139920, -1628460408, -18677772597`; `G0=1000234`, `G1=-25981644`.

Exact decomposition shows `-8580682517/547930452787200 = old_support(-5694677477/547930452787200) + cost≤16 tail(-12025021/2283043553280)`. It **omits** the cost-18 new-sector contribution `+36757/32614907904 = +617517600/547930452787200`. Adding it yields the full `-7963164917/547930452787200`. The same gap appears in the jet: `Q0` differs by `3860480`, `Q1` by `202691584`, `Q2` by `2556370816`, `G0` by `124512`, `G1` by `-3517312`.

**Verdict:** the formalization's rational identities are valid for the **partial** vector (`PROVED` as partial), but the label "corrected β¹⁸" and any use as the full cost≤18 constant is **KILL/ERRATUM (stale)**. All consumer/errata uses must quote `-7963164917/547930452787200` and the full jet; the partial values `-8580682517/…`, `Q0=-34139920`, `Q1=-1628460408`, `Q2=-18677772597`, `G0=1000234`, `G1=-25981644` are superseded.

### 2.3 Legal-torus finite testbeds

The 2T and Q8 testbeds report `ACTION2_CRIT = 0` (2T: 384 critical points among 7,962,624 group elements; Q8: 128 among 32,768), a **PROVED** finite-group exclusion in the tested groups only. It is not a statement about continuum or actual 4D SU(2) Wilson and no attempt is made here to promote it.

## 3. C18 - exploitation command

### 3.1 Weighted-coherence reported FAILs: factor-256 normalization bug, not a counterexample

The C18 weighted-coherence E3 check log records three FAILs: direct fine-space vs Gram `L` and `R_w` at q=3 star2 `n'=4`, and direct vs Gram `R_w` at q=2 XOR `μ=1/5` star2 `n'=4`, ending `TOTAL PASS=389 FAIL=3`. Independent re-run of its own engine proves these are a harness normalization defect:

- q=3: direct `N/D = 16976/321 = Gram R_coh` (passes); as-printed `L_direct = D·4⁴/A_sum = 27392/1075 = 256 × 107/1075`; as-printed `R_w,direct = N·4⁴/(16 A_sum) = 271616/3225 = 256 × 1061/3225`.
- Removing the spurious factor `4⁴=256`: `L_direct = D/A_sum = 107/1075` and `R_w,direct = N/(16 A_sum) = 1061/3225`, exactly equal to the Gram engine.
- q=2 XOR: as-printed direct `R_w = 804864/13975 = 256 × 3144/13975`; corrected `N/(16 A_sum) = 3144/13975 = Gram R_w`.

**Verdict:** the three FAILs are an **ERRATUM** in the direct fine-space test formula (multiply by `n'^4=256` where it cancels). They are not a `COUNTEREXAMPLE` to `C=1`, to weighted coherence, or to the reported Gram values. The Gram values (`R_w(star2,n'=4;μ=2/5)=1061/3225`, XOR `3144/13975`, etc.) stand as exact rational results in their stated product-law testbeds. Actual Wilson coherence remains `OPEN`.

### 3.2 Retracted 4-star coherence value still appears in public reports

Independent exact Gram evaluation at `μ=1/2`, 4-star, `n'=4` gives `R_w = 1044495/1572608` and `R_coh = 1044495/16399` (`L=16399/98288`). The public weighted-coherence report `W38_WEIGHTED_COHERENCE_SHARP_1.md` (lines 20-23) prints the numerator `n'^6+15/256` (missing `-n'^3/4`) and the value `1048591/1572608`; the difference is `-16/6143`. The public certificate `W38_WEIGHTED_COHERENCE_CERT.md` (line 22) repeats `1048591/1572608`. The current consumer report already records the retraction (correct value `1044495/1572608`), but **`ERRATA.md` contains no entry** for `1048591` or `1044495`.

**Verdict:** public claims `1048591/1572608` at `n'=4` and the printed numerator are **KILL/ERRATUM**; corrected `1044495/1572608` and `R_coh=1044495/16399` are **PROVED** by exact enumeration.

### 3.3 K=238 certification: `a=1` passes; `a=6/5` independent check fails two reproductions and aborts

- **`a=1` full K=238 (210 even + 28 odd)**: the independent certificate log ends `SUMMARY PASS=21 FAIL=0` with `B238_lb/δ_ub = 692.795240993`, `log = 6.540734488`, `Ω_allow(1) > 6.53` certified, and all-beta failure for every `β ≥ 22053/250000` (with explicit non-failure witness `β=88211/1000000`). This is a **PROVED** finite rational computation in the reduced constant-mode toron model; actual Wilson bounds remain `OPEN`.
- **`a=6/5` K=238**: the independent interval check log records `FAIL 1.6 B238_lb(1)/delta_ub > 684.827 (reproduction) :: ratio_lb >= 684.826475` and `FAIL 1.8 Omega_allow(238,1) > 6.529167 :: Omega_lb >= 6.529165`, and then aborts: `AssertionError: near-miss upper failed at 557/2500 Omega=3`. The weaker `Ω > 6.528` passes (`Ω_lb >= 6.529165`), and a threshold for `Ω≤0` (`β ≥ 8839/100000`) is printed before the abort. The threshold frontier for `0 < Ω` is therefore incomplete at snapshot.
- For K=210 `a=1`, the independent lower bound is `680.710182` (sharper than the quoted conservative `680.315562`, so the quoted weaker constant survives).
- The public consumer contract (C18 consumer report, line 59) quotes `B/delta >= 684.827802` for K=238 `a=6/5` and states that all constants are checked; its own checker only compares the printed decimal against `exp(6.528)` and does not re-derive it.

**Verdict:** the printed `684.827802` and `Ω > 6.529167` are **NOT REPRODUCED / NUMERICAL (withdraw as certified at printed digits)** until the independent interval bound is repaired or rerun; `Ω > 6.528` and the `Ω≤0` threshold `8839/100000` survive at snapshot. The `a=1` K=238 constants are `KEEP` (`PROVED`, reduced model). The public contract must flag `684.827802` as quoted-but-not-independently-reproduced.

### 3.4 Moving-CFN check script: 6 FAILs at snapshot

The moving-CFN check log (`C18-L4`) ends `SUMMARY PASS=37 FAIL=6 TOTAL=43`, contradicting its close criterion of zero FAIL. At least one failure is demonstrably a mis-specified test: the periodic witness check sums the uncentred sequence `B_L ± 1/4`, whose partial sum grows linearly (`≈26.9` at `N=50`), instead of centring on `B_L`; centred partial sums are bounded by `1/4` as intended. The other five FAILs require the same triage and rerun before any "0 FAIL" claim can be retained. **Verdict:** label `OPEN/ERRATUM`; the correction claims (estimator without outer `A_L`, strict separation of `(C_const)` from coarse scalar clause) remain **PROOF SKETCH WITH GAPS** until the script is repaired and passes.

### 3.5 C18 literature scout

The scout report is a source-token and exact-arithmetic audit only; its own card states no new theorem and keeps all actual-Wilson claims `OPEN`. No overclaim found; **KEEP** as scouting map.

## 4. C19 - moonshot alternate frameworks

- **Exact Peter-Weyl / tensor-network rank certificate** (C19-L4): the certificate log ends `TOTAL PASS=46 FAIL=0`, proving exact character normalization `c_n=(n+1)/((n+1)!)^4`, contiguous cut rank `d²`, alternating cut rank `d⁴`, rank thresholds `S_N=(N+1)(N+2)(2N+3)/6` and `Q_N=Σ(n+1)^4`, and exact Eckart-Young tail leading terms. Label **PROVED** for the exact representation-theory theorem and rational certificate; the actual-Wilson application is **PROVED-CONDITIONAL/OPEN** on uniform truncation-tail control. No REPORT was present at snapshot.
- **Ledger/errata audit** (C19 meta): `SUMMARY PASS=111 FAIL=1 FLAG=16 CLEAR=1`; the sole FAIL is a stale expected-tag check, not a mathematical failure. It correctly flags five remaining `2^(K+1)` occurrences in earlier-wave-linked documents and two stalled reports.
- **Replication**: reruns of five seed check logs pass 141/0, 26/0, 54/0, 116/0, 45/0 (382 PASS total). One earlier-wave slot has an empty rerun log and two earlier-wave slots lack reports; flagged stalled.
- **Distinct frameworks:** C19 outputs at snapshot are one exact representation-theory certificate plus audits/replications; no alternative-framework proof blueprint landed. No toy-to-Wilson overclaim was found in C19 claims; all actual-Wilson targets `OPEN`.

## 5. C20 - hostile Phoenix

- **Seed fidelity audit**: `SUMMARY PASS=53 FAIL=0`, `ERRATA=0 FINDINGS=2`, independently confirming (i) the Thue-Morse dimension erratum `2^(m-1)=2^K` (not `2^(K+1)`) and (ii) the gap-bracket display erratum (outward 12-dp brackets required). **PROVED** audit.
- **Lane audit**: reports `PASS=20 FAIL=2` at snapshot, missing claims for 8 slots, required-field gaps for 2, and nine stalled lanes; this is an early/launch snapshot, not an end-of-wave verdict. No closure or actual-Wilson claim is made.
- **Curvature-spectrum script (C20-L3)**: the check log prints Sections A-D up to the single-link heat-bath series, then aborts: `TypeError: list indices must be integers or slices, not Fraction` at the character-coefficient identity (`c = chars[j]` with a `Fraction` key), `EXIT=1`. The slot's claim status says the report, public report, check log and submission log are complete, but no report or submission log exists in its directory at snapshot. **Verdict:** completion claim **KILL** at snapshot; `PROVED` items A-D that printed before the crash are valid finite computations (gauge invariance, plaquette-curl spectrum `{0:19,4:12,8:18,12:12,16:3}` at L=2, critical curvature `2-16β`, etc.), but the curvature theorem as a whole is **OPEN** until the script completes and the missing artifacts land. No toy-to-Wilson closure found.
- **Replications**: five rerun logs pass 141/0, 26/0, 54/0, 116/0, 45/0 (382 PASS total).

## 6. Cross-campaign consistency and global standards

### 6.1 Dimension erratum `2^(m-1)=2^K`

For binary sequences of length `m=K+1` there are exactly `2^m` sequences and the parity-even and parity-odd halves each have `2^(m-1)=2^K` elements. Exact enumeration for `K=1..8` confirms counts `2,4,8,16,32,64,128,256` per half. The printed `2^(K+1)` is wrong. C19's ledger audit flags five remaining occurrences in earlier-wave-linked reports/claims/dossier; C20's fidelity audit independently confirms the same erratum. **Register:** `ERRATUM`, theorem/gap conclusions unaffected; all downstream documents must state `2^K`.

### 6.2 Public claim audit (two stale public claims; no errata entry)

1. **`COST18_COMPLETENESS_BETA18_BOREL_JET.md`** (public research) still states:
   - "No mixed-spin configuration of total activity cost 17 or 18 contributes to `E_c1`" (line 18) - superseded: 393 connected cost-18 orbits plus 4 disconnected-odd orbits contribute, changing β¹⁸ and the jet;
   - β¹⁸ coefficient `-5694677477/547930452787200` (line 13) - superseded by `-7963164917/547930452787200`;
   - leading log numerator `32035216/π` (lines 33-38) - superseded by `Q0=-38000400`, `Q1=-1831151992`, `Q2=-21234143413`, `G0=1124746`, `G1=-29498956`.
   **Verdict:** old β¹⁸, old jet and the "no cost-17/18 mixed-spin" theorem are **KILL/ERRATUM**; full values above are **KEEP/PROVED**. The public report's scoping (no actual Wilson theorem; legal-torus open) is otherwise correct.
2. **`W38_WEIGHTED_COHERENCE_SHARP_1.md`** (lines 20-23) and **`W38_WEIGHTED_COHERENCE_CERT.md`** (line 22) still print the 4-star numerator without `-n'^3/4` and the retracted value `1048591/1572608`; correct is `R_w=1044495/1572608`, `R_coh=1044495/16399`. **Verdict:** `KILL/ERRATUM` stale value; corrected value **KEEP/PROVED**.
3. **`ERRATA.md`** contains no entries for `5694677477`, `1048591`, or `1044495`. Both public corrections must be added there (or in a later erratum block) so the public record does not conflict with the corrected reports.

### 6.3 Scope / overclaim audit

Scanning all C17-C20 claim and report files found no claim of actual 4D SU(2) Wilson closure: every actual-Wilson target (`E`, mass gap, `(H2)`, `BP_loc`, continuum existence) is marked `OPEN`; all computed constants live in finite-lattice, reduced constant-mode, finite-group, product-law, or consumer-contract scope. The only statement-fidelity failure of public consequence is the quoted K=238 `a=6/5` constant `684.827802` presented as checked in the consumer contract while the independent check log fails to reproduce it. No toy-to-Wilson promotion was found in C19/C20 outputs; C19/C20 claims remain single-testbed/finite-volume results, and their alternate-framework proofs are `OPEN`.

## 7. Kill / retain / erratum register

| # | Item | Snapshot evidence | Label | Action |
|---|---|---|---|---|
| R1 | Full C17 β¹⁸ = `-7963164917/547930452787200`; full jet `Q0..Q2=-38000400,-1831151992,-21234143413`, `G0,G1=1124746,-29498956` | repaired replay 42/42 PASS; original log aborts at row-count assertion and has zero-term Bessel division | PROVED (exact finite arithmetic) | KEEP constants; ERRATUM for chief checker (repair row count and Bessel division) |
| R2 | "corrected" β¹⁸ `-8580682517/547930452787200`, `partial18` jet `Q0=-34139920…`, `G0=1000234`, `G1=-25981644` | C17 formalization log vs full constants; gap = `+36757/32614907904` | PROVED only as stale partial | KILL as full/corrected; retain as partial |
| R3 | 4-star coherence `1048591/1572608` / numerator `n'^6+15/256` | public weighted-coherence report/cert vs exact enumeration `1044495/1572608`, `R_coh=1044495/16399` | ERRATUM / COUNTEREXAMPLE to public value | KILL public value; keep corrected; add to public ERRATA |
| R4 | Three direct-vs-Gram coherence FAILs | exact factor 256 in direct `L`/`R_w`; corrected formulas equal Gram `107/1075`, `1061/3225`, `3144/13975` | ERRATUM (test harness) | KILL FAILs as counterexamples; repair direct formula |
| R5 | K=238 `a=6/5` `B/δ ≥ 684.827802`, `Ω > 6.529167` quoted in public consumer contract | independent log: FAIL 1.6 (`684.826475`), FAIL 1.8 (`6.529165`), abort at `Ω=3`; weaker `Ω>6.528` passes | NUMERICAL / NOT REPRODUCED at printed digits | WITHDRAW printed digits as certified; rerun/fix; annotate public contract |
| R6 | K=238 `a=1` `B/δ=692.795240993`, `β_fail ≥ 22053/250000` | independent certificate 21/0 PASS | PROVED finite rational (reduced model) | KEEP |
| R7 | Moving-CFN checks 37 PASS / 6 FAIL | log summary; periodic witness mis-specified (uncentred sums) | OPEN/ERRATUM | Rerun after repair; no 0-FAIL claim |
| R8 | C20 curvature proof "complete" | check log crashes TypeError at Fraction index; no REPORT/PUBLIC_REPORT/submission log in directory | OPEN | KILL completion claim at snapshot |
| R9 | Thue-Morse half-space dimension `2^(K+1)` | exact enumeration `2^K`; C20 fidelity finding F1; five stale occurrences flagged by C19 ledger audit | ERRATUM | Replace everywhere by `2^K` |
| R10 | Public cost-18 report: "no cost-17/18 mixed-spin", β¹⁸ `-5694677477/...`, log numerator `32035216` | full cost-18 tables and repaired replay | KILL/ERRATUM (superseded) | Add erratum; point to full values |
| R11 | C19 Peter-Weyl certificate 46/0; C19 reruns 382/0; C20 reruns 382/0; C20 fidelity 53/0; C19 ledger audit 111/1 (stale tag) | snapshot logs | PROVED finite checks | KEEP |
| R12 | Actual 4D SU(2) Wilson `E`, mass gap, `(H2)`/`BP_loc`, continuum | all claims/reports reviewed | OPEN | No closure; no toy-to-Wilson promotion found |

## 8. Reproduction

```
python3 audit.py          # ends SUMMARY PASS=66 FAIL=0; prints SHA-256 prefixes of evidence snapshots
python3 replay_cost18.py # ends ALL CHECKS PASS: 42 assertions
```

Both scripts are pure Python 3 stdlib. `audit.py` checks: 397-row cost-18 CSV decomposition; repaired full β¹⁸/jet; stale-vs-full gap identities; imported coherence engine values for 4-star, q=3 and q=2 XOR; factor-256 normalization; K=238 logs; moving-CFN summary and mis-specified witness; C20 crash; C19/C20 audits and dimension enumeration; and the two stale public claims with the public errata gap. No network, no third-party packages, no writes outside this archive.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
