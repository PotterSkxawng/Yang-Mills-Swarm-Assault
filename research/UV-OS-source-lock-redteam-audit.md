# Adversarial source / DAG / OCR audit of the UV-OS lock package: a Lean lock-inventory erratum and boundary-hardened verification

## Integrator card

- **Exact claims / labels:**
  - **COUNTEREXAMPLE / ERRATUM (source-lock inventory, `PROVED` exact counts):** the "complete" Lean `β_B` lock inventory of the report C18 package (13 `0 ≤ βB` sites in 11 files) is **incomplete**. An exhaustive scan of the deposited 1,077-file / 312,511-line Lean snapshot finds **14** non-strict `0 ≤ …βB` sites in **12** files, the omitted site being `Main10_1.lean:93`, inside `def B4C.body`: `0 < c.γB ∧ 0 ≤ c.βB ∧ 0 < c.θB ∧ 7 ≤ c.κs ∧ 0 < c.A₀ ∧ …`. This matches the earlier 14-site/12-file count of earlier report. Consequently the claim that `7 <= κs` "occurs only in the three existential files" is also false: `7 ≤ c.κs` at `Main10_1.lean:93` is a **fourth** site in a fourth file, and patching only the 13 listed sites leaves `B4C.body` asserting `0 ≤ c.βB` and `7 ≤ c.κs`.
  - **PROVED (boundary-hardened replication):** the remaining L5 source/DAG/OCR verdicts survive adversarial boundary checks: OCR counts are unchanged under whitespace/comma/letter-O/digit-spacing variants; all 12 page claims are consistent with the OCR running-header windows; all 28 quoted Smith TeX line anchors are exact; every statement lock was re-checked inside its actual theorem/remark/proof environment (not by global substring presence); the 36-node / 51-edge consumer DAG is acyclic, its 10 source frontiers match the report table, existence ancestry is free of `I1`/`I2`/`E`/`Epm`/external/toy nodes, `Epm` reaches only `F14`, and external/toy nodes reach no Wilson conclusion. `audit.py` → **117 PASS / 0 FAIL**.
  - **ROBUSTNESS / LIMITS:** no Lean upper-bound site for `βB` exists in any syntactic form (all 17 comparison lines are 14 non-strict `0 ≤ [c.]βB` plus 3 positive `0 < …βB`); external repository pins and Apache-2.0 metadata were live-confirmed. `Main10_1.lean:93` is load-bearing (`exists_b4c`, `RGPoint.b4c`, `RGPoint.b4c_spec`, `trajectory_main`). No page images were re-rendered here (page-image closure of CRE pp. 246, 255, 256, 262, 263 is inherited from earlier report; LF2 pp. 355/356/389 and RG1 p. 259 remain OCR-bracket only). No Lean build was attempted. Actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)` remain **`OPEN`**.
- **Scope:** source/OCR/TeX/Lean-text verification and graph certificate only; no new analytic estimate and no actual-Wilson claim.
- **Constants:** 1,077 Lean files; 312,511 lines; literal `0 ≤ βB`: 13 sites / 11 files; qualified `0 ≤ c.βB`: 1 site (`Main10_1.lean:93`); total 14 / 12; literal `7 ≤ κs`: 3 / 3; qualified `7 ≤ c.κs`: 1 / 1; total 4 / 4; positive `0 < …βB`: 3; upper-bound `βB` comparisons: 0; OCR counts: CRE `0.33` = 2, CRE `0.31` = 0, LF2 `0.31` = 1, RG1 `0.31` = 1; DAG 36 nodes, 51 edges; TeX anchors 28/28 exact.
- **Files:** `REPORT.md`, `audit.py`, `audit.log` (117 PASS / 0 FAIL; pure stdlib, read-only, deterministic).
- **One-line public summary:** An adversarial re-audit refutes the "complete" 13-site/11-file Lean `β_B` lock inventory (true count 14/12 with `Main10_1.lean:93`), restores earlier report's 14/12 list, and certifies the OCR, TeX-statement and DAG layers with 117 boundary-hardened checks.
- **Opening exploited:** earlier report `source_audit` (40/0); earlier report consumer DAG and TeX-anchor audit (135/0, 47/0); earlier report snapshot audit (42/0); earlier report manifest/verify (114/0); earlier report earlier 14-site/12-file Lean audit; local primary OCR extracts, Smith TeX source and Lean snapshot.
- **Ledger item moved:** **C13-L5** (Source/DAG/OCR verification for Balaban/Smith/an external public claim/Goldstein-Guevara/Armstrong): **OPEN → DECIDED with erratum and robustness certificate**. The "complete" 13-site/11-file Lean lock inventory is refuted by an exact counterexample (`Main10_1.lean:93`); the corrected complete inventory is 14 sites/12 files (and 4 `7 ≤ …κs` sites/4 files). All other L5 checks survive boundary hardening; residual limits are OCR-only page attributions for LF2/RG1 and no Lean build. Actual-Wilson scope remains `OPEN`.

---

## 1. Opening → result → ledger change

The C18 source audit (`earlier report/source_audit.py`, 40/0) and the B2/F1/F2 packages (`earlier report`, `earlier report`, `earlier report`) certified OCR counts, Smith TeX statement locks, Lean `β_B` statement sites, and a 36-node consumer DAG. The earlier report report introduced a "**Complete Lean `betaB` lock inventory (new)**: 13 `0 ≤ βB` sites in 11 Lean files", and earlier report/earlier report repeated the 13/11 count plus the statement that `7 <= κs` occurs "only in the three existential files".

Re-reading the primary deposit and running boundary-hardened checks produces:

1. an exact counterexample to the completeness claim: `Main10_1.lean:93` (`B4C.body`) carries `0 ≤ c.βB` and `7 ≤ c.κs`; the correct complete inventory is **14 sites in 12 files** for `0 ≤ …βB` and **4 sites in 4 files** for `7 ≤ …κs` - agreeing with earlier report's earlier report;
2. a statement-localized, variant-hardened re-certification of the OCR locators, TeX anchors/locks, DAG frontiers and external pins, with no further counterexample found.

This moves C13-L5 from "seeded only" to an exact erratum plus a reproducible robustness certificate.

## 2. Result 1 - Lean lock-inventory counterexample (`COUNTEREXAMPLE` + `PROVED` exact counts)

### 2.1 Exhaustive count

`audit.py` scans all 1,077 `.lean` files (312,511 lines) in the Smith Zenodo 24094979 deposit once, matching both literal and qualified-field forms:

| Form | Claimed by earlier report/304/290 | Exhaustive scan | Sites |
|---|---:|---:|---|
| literal `0 ≤ βB` | 13 sites / 11 files | 13 sites / 11 files | `Admission2.lean:369`, `BalabanB4.lean:80`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179,262` |
| qualified `0 ≤ c.βB` | omitted | 1 site / 1 file | **`Main10_1.lean:93`** |
| **total non-strict `0 ≤ …βB`** | **13 / 11** | **14 / 12** | 13 literal + `Main10_1.lean:93` |
| literal `7 ≤ κs` | "only the three existential files" | 3 sites / 3 files | `BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:262` |
| qualified `7 ≤ c.κs` | omitted | 1 site / 1 file | **`Main10_1.lean:93`** |
| **total `7 ≤ …κs`** | **3 / 3** | **4 / 4** | + `Main10_1.lean:93` |
| positive `0 < βB` | 3 | 3 | literal `Main10_1.lean:184`; qualified `MGw_8.lean:123`, `Main10_1.lean:238` |
| upper-bound `βB` comparison | 0 | 0 | no `βB ≤/< /≥/>` or reverse comparison anywhere |

### 2.2 The omitted load-bearing site

`Main10_1.lean:77-93` defines `structure B4C`, then

```lean
def B4C.body (c : B4C) (m : ℕ) (A : AvgFamily L G ρ) ... : Prop :=
  0 < c.γB ∧ 0 ≤ c.βB ∧ 0 < c.θB ∧ 7 ≤ c.κs ∧ 0 < c.A₀ ∧ ...
```

It is not dead text: `exists_b4c` (`Main10_1.lean:107-112`) constructs `B4C.body` from `BalabanB4.Statement` (`BalabanB4.lean:76-80`), `RGPoint.b4c` (`Main10_1.lean:115`) chooses these constants, `RGPoint.b4c_spec` (`:118`) returns `B4C.body`, and `trajectory_main` (`:173`) destructs `hF.pt.b4c_spec` as `hβB` and passes it to the flow/hypothesis step. Thus `0 ≤ c.βB` is the very nonnegativity fact used downstream, and `7 ≤ c.κs` repeats the fourth κ-lock.

### 2.3 Cross-report contradiction and consequence

- **earlier report `REPORT.md`** states "**Complete Lean `betaB` lock inventory (new)** … **13** `0 ≤ βB` sites in **11** Lean files" and "patch the 11-file/13-site `betaB` inventory". Its `manifest.json` records the 13-site list without `Main10_1.lean:93`; its `verify_c18.py` only scans the literal substring `"0 ≤ βB"` and its "complete inventory" check is a lower bound `len(bounded_sites) >= 7`, so the regression cannot fail that check.
- **earlier report `REPORT.md`** states "`0 <= βB` occurs 13 times in 11 files" and "`7 <= κs` in code occurs only in the three existential files"; both are contradicted by `Main10_1.lean:93`. Its snapshot scanner also uses only the literal strings `"0 ≤ βB"` and `"7 ≤ κs"`.
- **earlier report `REPORT.md` §4 item 6** lists 13 sites in 11 files and recommends "Replace each by `0 < βB ∧ βB ≤ 1/7`"; the list omits `Main10_1.lean:93`.
- **earlier report `REPORT.md` item 6** already reported **14** non-positive occurrences (`0 ≤ βB` ×13 and `0 ≤ c.βB` ×1) in **12** files including `Main10_1.lean:93`, with a proposed diff covering all 14. The report "complete" inventory regressed from that count.

**Consequence:** the complete patch list for the `β_B`/`κ_*` Lean statement locks is the 13 literal sites **plus `Main10_1.lean:93`** (and the `7 ≤ κs` inventory is 4 sites in 4 files). No upper-bound `βB` statement exists; the zero-upper-bound conclusion survives. Labels: **COUNTEREXAMPLE** to the "complete 13/11" claim; **PROVED** exact counts; no actual-Wilson effect.

## 3. Result 2 - OCR counts, boundary variants, and page windows (`PROVED` within OCR scope)

All OCR counts were re-derived from the local primary-text extracts (`cre.txt`, `lfr2.txt`, `rg1.txt`, `pbg.txt`, `uv3.txt`, `var.txt`), using both raw and whitespace-normalized text.

- **Exact counts:** CRE raw `0.33` = 2, `0.31` = 0; LF2 raw `0.31` = 1; RG1 raw `0.31` = 1; PBG/UV3/VAR none.
- **Boundary variants:** allowing interior whitespace (`0. 3 3`), comma decimals (`0,33`), letter-O lookalikes (`O.33`/`o.33`) and digit spacing yields exactly the same totals: CRE `0.33` variants = 2 (hits `0.33`, `0.33`), CRE `0.31` variants = 0, LF2 `0.31` = 1, RG1 `0.31` = 1. No hidden extra occurrence exists in these extracts. This hardens the literal-regex counts of earlier report.
- **Contexts verified:** CRE `(0.33) [I]` and `(1.0.33)`; CRE sentence `where n>m, and βo>0 can be chosen arbitrarily small`; CRE `(2 46)` in a real summation sentence ending `for κo^7`; LF2 `basic inequality (0.31) [II]`; LF2 "has not been published yet"; LF2 `take β0 = 1/7` example; LF2 OCR phrase `E+ independent of fe, Tη, U k` (OCR `fe` = k); RG1 `(0.31)` equation and `exactly one regular, critical orbit`; PBG `(3.132)` after "We will not repeat these considerations here"; UV3 "expand it into generalized random walks"; VAR "same analyticity properties".
- **Page windows:** OCR running headers exist only on even pages (`246 T. Ba…`, `248`, …), so a page claim is admissible iff it lies in the two-page window from one header to the next, or on `first_header − 1` before the first header. All 12 page claims pass:

| Locator claim | Match position window | Verdict |
|---|---|---|
| CRE `0.33` #1, p.246 | `[246,248)` | PASS |
| CRE `0.33` #2, p.262 | `[262,264)` | PASS |
| CRE p.255 sentence | `[254,256)` | PASS |
| LF2 `0.31`, p.355 | before first header 356 → 355 | PASS |
| LF2 "not been published yet", p.355 | before first header 356 → 355 | PASS |
| LF2 `E±` independent, p.356 | `[356,358)` | PASS |
| LF2 `β0=1/7`, p.389 | `[388,390)` | PASS |
| RG1 `(0.31)`, p.259 | `[258,260)` | PASS |
| RG1 unique orbit, p.260 | `[260,262)` | PASS |
| PBG `(3.132)`, p.422 | `[422,424)` | PASS |
| UV3 (63), p.272 | `[272,274)` | PASS |
| VAR analyticity, p.306 | `[306,308)` | PASS |

**Residual limitation (not a counterexample):** OCR headers do not distinguish the two pages inside a window. Page-image closure for CRE pp. 246, 255, 256, 262, 263 is provided by earlier report (`QUOTE (PAGE IMAGE)`); LF2 pp. 355/356/389 and RG1 p.259 remain OCR-bracket only at this snapshot. No claim here upgrades them to page-image verified.

## 4. Result 3 - Statement-localized Smith TeX lock audit (`PROVED` source-level)

The earlier report source audit verifies several TeX locks by file-global substring presence (for example, requiring only that both `thm:ward` and `(I2)` occur somewhere in `sec07.tex`; searching only up to the first `\end{theorem}` for the existence statement; or requiring Remark 4.7 phrases anywhere in `sec03.tex`). Such checks preserve true claims but are mutation-fragile. `audit.py` re-extracts the actual environments and verifies:

- **Line anchors:** all **28** quoted anchors in earlier report §5/§7 are exact one-based lines (e.g. `sec01.tex:80` `\label{thm:main}`; `sec01.tex:253/254` I1/I2-only sentences; `sec03.tex:131` Balaban theorem, `:215` literal `(0.31)`, `:558` Remark 4.7, `:2673` `β_B∈(0,1/7]`, `:2674` `κ_*>6`, `:2679` `s03:prop:uv`, `:3087` `s03:lem:F14`; `sec07.tex:2690-2691` Ward/I2; `sec08.tex:958/967/981/998` F3/F4/euclidean/(SD); `sec09.tex:834/4154/4245/4304/4803`; `sec10.tex:104/194/447/582`).
- **Theorem 1.1 (`thm:main`)**: localized block contains `(E0$'$)`, `(E2)`, `(E3)`, `B_4` and the Remark 4.7 reading reference; contains no `(E1)`, `(E4)`, `O(4)` or `SO(4)`.
- **(B4) block**: cites literal `(0.31)`; contains no `\beta`, `1/7` or `\frac17`.
- **Remark 4.7**: localized remark contains the exact disclaimers after whitespace normalization ("This is a reading of the proofs", "not a printed statement"), `p.~246` and not `p.~248`, and "would require the last … positive".
- **β_B/γ order and κ_***: `β_B∈(0,1/7]` occurs exactly once in `sec03.tex` at line 2673; `s03:eq:gamma` is unique at line 607 (order lock direction 607 < 2673); `κ_*>6` occurs exactly once at line 2674; no `κ_* ≥ 7` variant exists in any `gen/*.tex` file.
- **Proposition 4.30 (`s03:prop:uv`)**: localized statement contains both comparison conditions, the summation condition, `n_0=\lceil8E/\sThreeAL\rceil`, `s03:eq:031`, and the `(m\ge n_0)` window clause.
- **β_B = 0 obstruction**: localized within 500 characters of the `β_B>0` remark, with `\beta_{\rm B}=0` and `D'\gamma^2\le0` adjacent.
- **Theorem `thm:ward`**: localized block explicitly assumes "the input (I2) of Theorem main", `(IB)`, Proposition FT and `(FT)`.
- **Theorem `thm:euclidean`**: localized block has Hypothesis 10.16 entering only through `s08:F4`, scalar-sector `O(4)` covariance in (ii), and (iii) explicitly assumes `(SD)`, the Ward identity `(W_{K,Q})`, and `(AN)`. Its proof of (ii) uses `s08:F3` (the stress tensor of Theorem ward) and `Corollary spin-form`, supporting the `{BAL,R47,E,I2}` frontier for `E1_SCALAR`.
- **Hypothesis 10.16 / Thm `thm:mass-gap` / Remark 1.3(ii)**: localized `There is m>0`; mass-gap statement has the coordinate-direction clause; Remark 1.3(ii) says the coordinate-direction separation bound follows from the hypothesis "using only translation invariance, $B_4$ covariance" and nontriviality, matching the `{BAL,R47,E}` frontier for `GAP`/`E4_COORD`.
- **Proposition 11.2 / Theorem 11.5**: localized `(E1)` and `(E4)` appear only after "Assume Hypothesis … with a rate m>0"; the reconstruction theorem assumes Hypothesis with rate `m>0`; its proof contains the disclaimer "neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields".

No counterexample was found in the TeX layer. **Label:** `PROVED` (source-text statement locks; OCR-based, not a human page-image proof sweep).

## 5. Result 4 - Independent DAG re-certification (`PROVED` graph certificate; no counterexample)

`audit.py` parses the `nodes` and `edges` literals directly from `earlier report/certify_consumer.py` via `ast.literal_eval` (not by executing the seed script) and recomputes the graph closure:

- 36 nodes, 51 edges; Kahn topological order is 36/36 - **acyclic**.
- All 10 frontiers match the earlier report report: `OS_BASE={BAL,R47}`, `STRESS={BAL,I2,R47}`, `OPE={BAL,I1,R47}`, `GAP=E4_COORD={BAL,E,R47}`, `E1_SCALAR=WIGHTMAN_SCALAR=CLUSTER_SCALAR={BAL,E,I2,R47}`, `E1_FRAME={BAL,E,I2,R47,SD_FRAME,WARD_FRAME,AN_FRAME}`, `WIGHTMAN_ALL` adds `SHARP_TIME`.
- Existence nodes `T48_14, B4plus, T48_5, TRAJ, CS, LF, OS_BASE` have no ancestor in `{I1,I2,E,Epm,TOY_ANISO,TOY_MASSLESS,EXT_*}`.
- `Epm` reaches exactly `{Epm,F14}`; external/toy nodes reach only `{INDEP,EXT_COMPARE}` beyond themselves; no external/toy→Wilson path exists.
- Source-level alignment with the TeX checks in §4 holds (`Thm 1.1` Remark 1.3(i) for `OS_BASE`, `thm:ward`/`s08:F3` for `STRESS` and scalar E1, `s08:F4` for E4/gap, `Prop 11.2`/reconstruction for Wightman scalar).
- **Hygiene note (no ledger effect):** the unused helper `source_frontier()` in `certify_consumer.py` contains an operator-precedence defect (`ancestors(v) | {v} & set(sources)`); it is never called (the script uses `frontier()`), so every reported frontier is unaffected. Boundary defect only, not a counterexample to the certificate.

**Label:** `PROVED` graph certificate; no counterexample found.

## 6. Result 5 - External pins and attribution (`live API pins confirmed`; scope verdicts unchanged)

Live GitHub API queries on 2026-12-24 (not part of the offline `audit.py`) confirm all four pinned commits resolve and all four repositories carry Apache-2.0 metadata:

| Artifact | Pin resolved live | API date | Licence | Source/scope notes |
|---|---|---|---|---|
| `yang-mills-group/YM` | `319ecd5274241200b27bb5b143a59133fd670ea6` | 2026-11-25T14:43:55Z | Apache-2.0 | Commit exists; repo snapshot contains `submissions/openai-20261028/`. README at pin states the work "does not prove that the infinite-volume limit is unique or that there is a mass gap." |
| `scottnarmstrong/balaban-lean` | `493e9eb97292ebf6070c1c217a09bcf1adc23857` | 2026-10-22T16:36:46Z | Apache-2.0 | Commit exists; repo description: Lean 4 formalization (in progress) of Balaban's low-temperature RG for O(N) spin models. |
| `marikgoldstein/qed3-mass-gap` | `ae798153b56caf21b5efdfac843fa8aeece07744` | 2026-12-22T23:23:48Z | Apache-2.0 | Commit exists (README-only update at pin); local earlier report static audit records 396 `.lean` files / 194,254 lines and 28/28 Balaban files SHA-matched to Armstrong's repo; 3D scalar QED/abelian Higgs, not 4D YM. |
| `bharathsrivats/fisher-lorentz-formalization` | `43ed001196379b1a9421e77cdb03144209210a5a` | 2026-11-01T16:50:32Z | Apache-2.0 | Commit exists; README diff at pin renames the heading "The mass gap." to "Exponential clustering."; earlier report's "664 theorems" non-reproduction flag stands. |

**Attribution precision note (not a refutation):** `yang-mills-group/YM` commit `319ecd5…` is a 25 November 2026 commit in the assessment repository that contains the October submission folder; it is not an October an external public claim commit nor the separate original-submission repository named in its README. Reading "an external public claim October package, `yang-mills-group/YM` commit `319ecd5…`" as the pinned assessment-repo snapshot is accurate. earlier report also records that `shoal/yang-mills-mass-gap` was not reachable at its 2026-12-23 probe, so its old map should not be reused without re-checking. No external artifact supplies 4D Wilson `E`, `(I1)` or `(I2)`; scope verdicts are unchanged.

## 7. Reproduction and seed reruns

Baseline seed suites were rerun unchanged from the repo root:

- `earlier report/source_audit.py` → 40 PASS / 0 FAIL
- `earlier report/audit_tex_anchors.py` → 47 PASS / 0 FAIL
- `earlier report/certify_consumer.py` → 135 PASS / 0 FAIL
- `earlier report/certify.py` → 314 checks PASS

Adversarial audit:

```
python3 the working archive report/audit.py     # 117 PASS / 0 FAIL; pure stdlib, read-only
```

`audit.py` is deterministic and uses only Python's standard library; it reads local primary artifacts only (OCR extracts, Smith TeX `gen/`, Lean `Existence/`, earlier report script literals, report reports). Runtime is about one minute because it reads all 1,077 Lean files once. The live GitHub API checks in §6 were performed with the GitHub REST API on 2026-12-24 and are recorded here rather than inside the offline audit script.

## 8. Limits and unchanged frontier

- No human page-image or fresh PDF render was performed in this slot; page-window checks are OCR-bracket checks, and CRE page-image closure is inherited from earlier report. LF2 pp. 355/356/389 and RG1 p. 259 remain OCR-only; page-image confirmation is outside this slot's executed checks.
- No Lean build/kernel replay was performed; this is a static source-text audit. The 13→14-site correction is an inventory/patch-target erratum, not a Lean-kernel statement about the truth of `B4C.body`.
- External repository counts (396 qed3 files, 28/28 hash matches, 3,715 Armstrong files, two registered `by sorry` roots) are inherited from the local earlier report/earlier report static audits; the live API checks only confirm pin existence, dates and repository licence metadata.
- Actual 4D SU(2) Wilson existence, mass gap, `E` (Hypothesis 10.16), `(I1)`, `(I2)`, literal Remark 4.7 line-by-line source reading, all-field E1/Wightman, contacts and sharp-time fields remain **`OPEN`**. This erratum changes a source-lock patch list, not any actual-Wilson target.

## 9. Source credits

Local primary artifacts: T. Bałaban, Comm. Math. Phys. 98 (1985), 99 (1985), 102 (1985), 109 (1987), 116 (1988), 119 (1988), 122 I-II (1989) publisher-OCR extracts; A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), TeX and Lean snapshot. External: `yang-mills-group/YM` (Apache-2.0), `marikgoldstein/qed3-mass-gap` (Apache-2.0), `scottnarmstrong/balaban-lean` (Apache-2.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Hexagon papers `2611.00321v2`/`2611.00369v2` (CC-BY-4.0). Seed reports: earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
