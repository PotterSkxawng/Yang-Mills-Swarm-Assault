# Unified Verdict Table (Campaign C24)

## Integrator card

- **Exact claims / labels:** Campaign C24 ledger item C24-L1: merge all 24 report campaign dossiers into one verdict table with exact labels, constants, scope, and open leaves. Delivered for all 23 populated campaign cards (255 verdict-card rows; 19 dossier-card sources and 4 ledger-card fallbacks, all source-line locked); 1 campaign (C22, shortest proof chain) remains on its launch seed and is retained as `OPEN` with open leaf `all items`. Every verbatim label is preserved and mapped to the standard six-label set (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`). Result label: `PROVED` for the line-locked merge/check layer; `OPEN` for full C24-L1 closure because of failing entry F1; every actual-Wilson target remains `OPEN`.
- **Scope:** actual 4D SU(2) Wilson existence, UV-OS continuum, uniqueness, continuum mass gap, and Clay remain `OPEN`. No model-class, finite-group, finite-slice, reduced-chart, conditional, adjacent-dimension, or conditional bridge result is presented as an actual-Wilson proof.
- **Constants (checked verbatim):** fixed-slice ceiling `X(1)>0.699862173314=5733.2709c`, `L_lo=12.643831475`, `U_hi=6.279606331`; tuned-box card `Phi_*=2.7942523523224949e-5<2/137`, floor `L=(1/2)log(63/32)=0.338699411795903`; K=420 adaptive Ritz `B/delta in (697.639572590785633,697.639642603050788)`, failure `beta>=0.0881740863`; polymer v4 margin `1.007627279593e-6>0`, `total=0.014998992372720`, `T0=11608`; `N_n<=6*5^{n-1}` (closed degree-2 only); step-invariance `b_0=17/72`, `b_1=3624365/3258288`; Stokes ratio `228,893,999/9,500,100`; cost<=18 jet `Q0=-38,000,400`; weight-6 `V6=500`, B4 `889`; `625/256`; sharp gap floor `93/(20000 ell_0)`.
- **Files:** `REPORT.md`, `VERDICT_TABLE.md`, `build_verdict_table.py`, `verify_table.py`, `verify.log`.
- **One-line public summary:** A deterministic, line-locked merge of all populated report campaign verdict cards into one verdict table with exact labels, constants, scopes, and open leaves, confirming all actual-Wilson targets remain open and exposing the remaining seed-dossier gap.
- **Opening exploited:** earlier working reports C24 synthesis seeds and the 24 live report campaign dossiers/ledgers plus the Chief merged G1-G24 verdict table; independent re-extraction, verbatim source verification, label normalization, constant checks, and breach audit.
- **Ledger item moved:** C24-L1 (merged verdict table delivered with precise failing entry F1; full populated-dossier merge blocked only by the C22 launch seed).

## 1. Result and shortest complete proof chain

1. **Canonical extraction.** For each campaign C01..C24, `build_verdict_table.py` reads `DOSSIER.md` and `LEDGER.md`, parses markdown tables code-span-safely, selects the populated live verdict card (dossier if present, else the ledger verdict card, else the launch seed row), and emits every row verbatim with its `file:line` source lock.
2. **Single verdict table.** `VERDICT_TABLE.md` contains: Section A (24-campaign roll-up with card state and actual-Wilson headline), Section B (255 master rows with campaign, claim/ID, verbatim label, normalized six-label mapping, exact constants/evidence, scope, open leaves, source lock), Section C (seed campaign target table), and Section D (breach audit / precise failing entries).
3. **Independent verification.** `verify_table.py` re-parses `VERDICT_TABLE.md` and every cited source line, checks exact verbatim agreement of claim/ID and verbatim label, resolves all source locks, enforces normalized labels in the six-label set, checks nonempty open leaves, coverage of all 24 campaigns, key constants, anomaly locks, and four in-memory corruption controls. Result: `PASS=39 FAIL=0 WARN=0 ROWS=255 CAMPAIGNS=24` (`verify.log`).
4. **Scope result.** All 24 campaigns' actual-Wilson existence/gap/Clay targets are `OPEN`; the merged table carries scoped `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, and `COUNTEREXAMPLE` results without promotion. The Chief merged G1-G24 table is included as campaign C24's 24 rows and independently reconciled against the campaign cards.

## 2. Breach audit / precise failing entries

- **F1 (C24-L1 closure blocker):** C22 is still on the launch template (`campaigns/report/C22/DOSSIER.md:13`, `campaigns/report/C22/LEDGER.md:13`): `Seeded only | OPEN | LEDGER.md | per claim | all items`. No populated C22 verdict card exists to merge; the merge records exactly one `OPEN` row with open leaf `all items`. Full C24-L1 closure therefore remains `OPEN` until C22 is populated; all other 23 campaigns (255 rows) are merged.
- **F2 (C01 stale count):** `campaigns/report/C01/DOSSIER.md:7` says `Chief checks 70 PASS / 0 FAIL`; lines 90 and 109 report `94 PASS/0 FAIL` and the final `94 PASS / 0 FAIL` state. Verdict unaffected; use 94/0 and treat line 7 as stale text.
- **F3 (C11 stale pending fragment):** `campaigns/report/C11/DOSSIER.md:16` still carries `earlier report/217/218 pending no REPORT`, while line 4 lists those reports accepted and lines 39/44 accept earlier report and earlier report (line 45 excludes both from the unaccepted list). Accepted list is canonical; the line-16 fragment is stale.
- **F4 (C01-L3 dual label):** `campaigns/report/C01/DOSSIER.md:15` labels C01-L3 `PROVED (quoted v4 Thm 10 scope)` while `campaigns/report/C01/LEDGER.md:15` records `OPEN (actual (B_tun), sub-principal residual)`. The merged table preserves both scopes; any single-label extraction would overclaim.
- **F5 (C09 witness currency):** `campaigns/report/C09/DOSSIER.md:7,17,18,41` use v4 margin `1.007627279593e-6` (= `1.007627280e-6` rounded), superseding v3 `1.007628277e-6` and `1.00931e-6`; the table uses v4.
- **F6 (C02 conflict resolved):** `campaigns/report/C02/LEDGER.md:62` records Chief ruling report-E3: earlier report refuted earlier report Theorem A; Theorem B accepted and Theorem A withdrawn. No unresolved conflict remains in the merged table.

## 3. Reproduce

```text
python3 build_verdict_table.py
python3 verify_table.py
```

Expected final line: `SUMMARY: PASS=39 FAIL=0 WARN=0 ROWS=255 CAMPAIGNS=24`. The generator is deterministic over the live dossier/ledger snapshot; `verify_table.py` exits nonzero on any source-lock, verbatim-cell, label, open-leaf, coverage, constant, anomaly, or corruption-control failure.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
