# Boundary and Counterexample Audit of the UV-OS Source, OCR, Lean-Lock, and Consumer-DAG Package

## Integrator card

- **Exact claims / labels:**
  1. **ERRATUM to a prior audit record (`PROVED` exact):** A prior red-team audit log reported one failure, claiming that a parameter-feasibility node `UV_FEAS` was not excluded from the open/gap cut-sets. That failure is a false negative caused by a defective check: its predicate contains a vacuous `or True` clause and its expected literal omits a backtick (`UV_FEAS is ...` vs the report's `` `UV_FEAS` is `PROVED-CONSTRUCTIBLE` ``). All 10 rows of the open/gap cut-set table exclude `UV_FEAS`; the failed assertion is true. The prior log's count `51 PASS / 1 FAIL` therefore adjudicates to **52/0**, and its lone failure is void.
  2. **COUNTEREXAMPLE confirmed + count erratum (`PROVED`):** The 36-node seed consumer DAG has **51** edges, not the "50 AND-edges" stated in its bridge report. Adding `UV_FEAS -> T48_5` yields a sound 37-node/52-edge acyclic DAG changing exactly 14 downstream frontiers by `union {UV_FEAS}`. The later "merged 48-node AND-dependency graph with exact frontiers" omits `UV_FEAS` entirely (48 nodes/64 edges; zero mentions; hard-coded `OS_BASE = (BAL, R47)`). The corrected merge is **49 nodes/65 edges**, acyclic, and changes exactly **16** frontiers (`T48_5, TRAJ, CS, LF, OS_BASE, STRESS, OPE, GAP, GAP_SEED, E4_COORD, E1_SCALAR, WIGHTMAN_SCALAR, CLUSTER_SCALAR, E1_FRAME, WIGHTMAN_ALL, BRIDGE_H2`), each old frontier `union {UV_FEAS}`. `E_DISCHARGE`'s local frontier `(E_SEED,)` is a non-load-bearing local under-specification.
  3. **NEW COUNTEREXAMPLE (scope/cut-set, `COUNTEREXAMPLE` / `ERRATUM`):** A later 58/0 frontier-table contract advertises "`OS_BASE open analytic cut-set = {R47}`", while its own expanded frontier `OS_BASE = BAL_FULL union {R47, UV_FEAS}` contains four Balaban sub-premises - **`B5_reading, B6_reading, SMITH_4.5, SMITH_5-11`** - that the final campaign report lists as open missing inputs (`BAL_print + {B5,B6}_reading + SMITH_§4.5 + SMITH_§5-11 + R47 + UV_FEAS`; missing `{B5,B6}` audit and `§4.5` verification), and the seed report marks `(B5)/(B6)` readings "not line-audited; `OPEN` at line-audit level" and the Section 4.5 one-loop chain conditional. No closure certificate exists. The table's cut-set predicate passes only by subtracting `BAL_FULL` first. The **true open-leaf cut-set of `OS_BASE` has 5 leaves** `{B5_reading, B6_reading, SMITH_4.5, SMITH_5-11, R47}`, and all **7** conclusion sets built on `OS_BASE` (`OS_BASE, OPE, STRESS, E1_SCALAR, GAP, GAP_SEED, BRIDGE_H2`) inherit the four suppressed leaves. If "analytic" is read strictly, the label is also inconsistent because `R47` is itself a source reading marked `PROOF SKETCH WITH GAPS`, whereas the true open analytic leaves (E/I1/I2/H1/H2/FB/RB) are absent from `OS_BASE`.
  4. **PROVED (robustness, Lean locks):** Recursive scan of the entire deposited Lean source tree: **1,077 `.lean` files / 312,511 lines**, all under one Existence directory (outline directory has 0 `.lean` files). Exact counts: literal `0 ≤ βB` = 13 sites / 11 files; qualified `0 ≤ c.βB` = `Main10_1.lean:93`; total **14 sites / 12 files**; literal `7 ≤ κs` = 3/3; qualified `7 ≤ c.κs` at `Main10_1.lean:93`; total **4 sites / 4 files**; positive `0 < βB` = **3** sites (1 literal + 2 qualified); **zero** upper-bound or other comparisons on `βB` under full-text multiline, parenthesised, ASCII and qualifier scans. No alternative `0≤β_B` / `7≤κ_s` lock forms exist. The **23** lines containing both `β₀` and `1/7` are the distinct B6 variable (`K.β₀`), and none contains `βB`. `Main10_1.lean:93` lies inside the load-bearing `def B4C.body`. A clean-room verifier previously described as complete is confirmed literal-only (13/11), omitting the qualified site.
  5. **PROVED (robustness, Smith TeX):** All **28** quoted line anchors are exact; all **8** localized environment title beginnings occur once in their files. Localized locks hold: Theorem 1.1 token set; `(B4)` block cites `(0.31)` and has no β/1-7 variant; Remark 4.7 disclaimers and `p.~246` (not 248); `β_B∈(0,1/7]` unique at `sec03.tex:2673`, γ equation unique at 607, `κ_*>6` unique at 2674; no `κ_*≥7` variant anywhere in `gen/*.tex`; Proposition 4.30 comparisons/summation/`n0`/`eq:031`/`(m≥n0)`; β_B=0 obstruction; Ward; Euclidean covariance; Hypothesis 10.16/mass-gap; Proposition 11.2/Theorem 11.5. Negative mutation controls (removing `(E2)` from Theorem 1.1; injecting `\beta` into `(B4)`) fail the predicates as designed. Two short anchor needles (`input (I2) of`, `(SD)`) are not globally unique, but their pinned line+needle checks are exact (hygiene note only).
  6. **PROVED (within OCR scope) / OPEN page images:** OCR counts `CRE 0.33 = 2`, `CRE 0.31 = 0`, `LF2 0.31 = 1`, `RG1 0.31 = 1` are invariant under whitespace/comma/letter-O variants with a trailing-digit false-hit control; none occur in PBG/UV3/VAR. All **12** page-window claims pass even-page running-header bracketing. The LF2 header scan has an isolated spurious header `76` between 374 and 378, away from all three LF2 claims. Page-image residuals (LF2 pp. 355/356/389 and RG1 p. 259) remain **`OPEN`**; a purported LF2 PDF retrieved later is a 919-byte HTML shell, not a PDF, so it cannot close them.
  7. **PROVED (live pins, 2026-12-24) / scope unchanged:** All four pinned external commits resolve with dates matching the source audit and each repository carries **Apache-2.0** at the pin: `yang-mills-group/YM@319ecd5…` (2026-11-25), `scottnarmstrong/balaban-lean@493e9eb9…` (2026-10-22), `marikgoldstein/qed3-mass-gap@ae798153…` (2026-12-22), `bharathsrivats/fisher-lorentz-formalization@43ed0011…` (2026-11-01). At the YM pin the README states exactly that the work "does not prove that the infinite-volume limit is unique or that there is a mass gap." and the submission folder `submissions/openai-20261028/` lists 11 entries. The pin is a 2026-11-25 assessment-repository commit, not an October an external public claim commit. No external artifact supplies 4D Wilson `E`, `(I1)`, or `(I2)`.
- **Scope:** source/DAG/OCR/external-pin/consumer-frontier audit only; no new analytic estimate. Actual 4D SU(2) Wilson existence, mass gap, `E`/Hypothesis 10.16, `(I1)`, `(I2)`, Remark 4.7 line-by-line source reading, `{B5,B6}` line audit, Smith §4.5 one-loop verification, LF2/RG1 page images, Lean build/kernel replay, uniqueness, and Clay remain **`OPEN`**.
- **Constants:** prior audit 51 PASS / 1 FAIL -> 52/0 adjudicated; seed DAG 36 nodes/51 edges; extended DAG 37 nodes/52 edges; merged DAG 48 nodes/64 edges -> corrected 49 nodes/65 edges; 16 changed frontiers; 1,077 Lean files / 312,511 lines; `0≤βB` 14/12; `7≤κs` 4/4; `0<βB` 3; upper-bound `βB` 0; `β₀+1/7` 23 (distinct B6 variable); TeX anchors 28/28; environments 8/8 unique; OCR counts 2/0/1/1; 12/12 page windows; 4/4 external pins Apache-2.0.
- **One-line public summary:** A boundary/counterexample audit refutes a spurious audit failure, confirms the missing `UV_FEAS` node in the 48-node consumer DAG (corrected 49 nodes, 16 frontiers), exposes four silently dropped open Balaban source-reading leaves in the corrected cut-set table, and re-certifies the Lean-lock, Smith-TeX, OCR and external-pin layers.

---

## 1. Adjudication of the prior audit's lone failure

The prior adversarial audit log ended with `SUMMARY 51 PASS / 1 FAIL`, the failure claiming that `UV_FEAS` was not excluded from any open/gap cut-set. Its check was:

```python
all('UV_FEAS' not in r255.split('open/gap cut-set')[0] or True for _ in [0])
and all(v in down255 for v in down255)
and 'UV_FEAS is `PROVED-CONSTRUCTIBLE`' in r255
```

The first two conjuncts are tautologies; the third fails only because the report writes `` `UV_FEAS` is `PROVED-CONSTRUCTIBLE` `` with a closing backtick after `UV_FEAS`. Parsing the open/gap cut-set table gives 10 target rows (`OS_BASE`, `OPE`, `STRESS`, `GAP`, `E4_COORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `E1_FRAME`, `WIGHTMAN_ALL`), and every cut-set excludes `UV_FEAS` (e.g. `OS_BASE {R47}`). The substantive claim is true; the audit's effective result is **52 PASS / 0 FAIL**. (Its log-summary parser also fails to recognise `SUMMARY: 120 PASS / 0 FAIL` because a colon is not allowed after `SUMMARY`.)

## 2. Confirmed DAG counterexample and edge-count erratum

- The bridge report says "36 nodes and 50 AND-edges" but its literal `seed_edges` list has **51** edges, identical to the seed graph.
- Adding `("UV_FEAS","T48_5")` yields 37 nodes/52 edges, acyclic; `UV_FEAS` is a source; exactly the 14 nodes downstream of `T48_5` gain `UV_FEAS` and the other 22 nodes are unchanged.
- The merged 48-node contract omits `UV_FEAS` everywhere (script, report, expected frontiers); its 15 expected frontiers are hard-coded to pass with `OS_BASE = ("BAL","R47")`.
- Corrected merge: **49 nodes / 65 edges**, acyclic, 25 sources. Changed frontiers (16): `T48_5, TRAJ, CS, LF, OS_BASE, STRESS, OPE, GAP, GAP_SEED, E4_COORD, E1_SCALAR, WIGHTMAN_SCALAR, CLUSTER_SCALAR, E1_FRAME, WIGHTMAN_ALL, BRIDGE_H2`; every new frontier equals old `union {UV_FEAS}`. `GAP_SEED` becomes `BAL,E_SEED,R47,UV_FEAS`; `BRIDGE_H2` becomes `BAL,FB,H1,H2,R47,RB,UV_FEAS`.
- Non-load-bearing note: `E_DISCHARGE` has local frontier `(E_SEED,)` despite its label citing Proposition 10.76; `GAP_SEED` carries `BAL,R47` via `OS_BASE`.

## 3. New counterexample: the 58/0 frontier table's cut-set suppresses four open Balaban sub-premises

The later frontier-table contract defines:

```python
BAL_FULL = {"BAL_print", "B5_reading", "B6_reading", "SMITH_4.5", "SMITH_5-11"}
OS_BASE  = BAL_FULL | {"R47", "UV_FEAS"}
```

D1 correctly lists all 7 leaves in `OS_BASE`; D2 correctly says the old compressed `{BAL,R47}` frontier omitted the four BAL sub-premises and `UV_FEAS`; **D3 then asserts "`OS_BASE open analytic cut-set = {R47}`"** by computing `(OS_BASE - BAL_FULL - {"UV_FEAS"}) == {"R47"}` - subtracting the four sub-premises without checking their closure.

Exact evidence they remain open:

- The final campaign report states the existence/UV-OS chain is conditional on `BAL_print + {B5,B6}_reading + SMITH_§4.5 + SMITH_§5-11 + R47 + UV_FEAS`, and its remaining-open list names the missing `{B5,B6}` audit and the Smith §4.5 one-loop verification.
- The seed report records `(B5)/(B6)` readings as "not line-audited; `OPEN` at line-audit level" and assumes Smith's "§4.5 one-loop chain" and "(B5)/(B6) readings" in its conditional theorem.
- The frontier-table contract has no report or closure certificate for those four leaves; its claim never mentions them.

Therefore the true open-leaf cut-set of `OS_BASE` is the **5-element** set `{B5_reading, B6_reading, SMITH_4.5, SMITH_5-11, R47}`, and the 7 conclusion sets built on `OS_BASE` (`OS_BASE, OPE, STRESS, E1_SCALAR, GAP, GAP_SEED, BRIDGE_H2`) all inherit the four suppressed leaves. If "analytic" is meant strictly, the label is also internally inconsistent: `R47` is itself a source reading (`PROOF SKETCH WITH GAPS`), while the open analytic leaves E/I1/I2/H1/H2/FB/RB are absent from `OS_BASE`. Under either reading D3 cannot serve as the consumer open cut-set.

## 4. Lean lock inventory boundary hardening

- Whole-tree recursive count: **1,077 `.lean` files / 312,511 lines**, all in the Existence directory; the outline directory contains no `.lean` files.
- Counts: literal `0 ≤ βB` = 13 sites/11 files; qualified `0 ≤ c.βB` = 1 site (`Main10_1.lean:93`); total **14/12**. Literal `7 ≤ κs` = 3/3; qualified `7 ≤ c.κs` at `Main10_1.lean:93`; total **4/4**. Positive `0 < βB` = 3 (`Main10_1.lean:184`, `MGw_8.lean:123`, `Main10_1.lean:238`).
- Full-text multiline scans for lower, positive and upper/other comparisons (both sides of `βB`, optional parenthesis/qualifier, ASCII `<=`/`>=`) find only the 14 lower and 3 positive sites and **zero** upper-bound/other comparators. Underscore variants `0≤β_B` / `7≤κ_s` = 0.
- `β₀`: 23 lines contain both `β₀` and `1/7` (across B6 files), including `exp_le_lfBound ... (hβ : β₀ ≤ 1 / 7)` and `K.β₀ ≤ 1 / 7`; none contains `βB`. They are the distinct B6 variable, not βB upper bounds.
- `Main10_1.lean:93` is inside `def B4C.body` and carries `0 ≤ c.βB` and `7 ≤ c.κs`.
- A clean-room verifier previously called its literal scan a "complete Lean inventory"; it scans only the literal `0 ≤ βB` string (13/11) and omits `c.βB` / `Main10_1.lean:93`, so its wording is an overclaim against the complete 14/12 register.

## 5. Smith TeX anchors, localized locks, mutation controls

- 28/28 quoted anchors exact.
- 8/8 localized environment beginnings unique: `theorem[Existence]`, `proposition[Ultraviolet stability]`, `theorem[Ward identity and stress tensor]`, `theorem[Euclidean covariance]`, `hypothesis[Terminal clustering]`, `theorem[Mass gap and exponential clustering]`, `proposition[Osterwalder--Schrader axioms]`, `theorem[Reconstruction]`.
- Localized locks pass: Theorem 1.1 contains `(E0')`, `(E2)`, `(E3)`, `B_4` and no `(E1)`, `(E4)`, `O(4)`, `SO(4)`; `(B4)` block cites `(0.31)` with no β/1-7; Remark 4.7 localized disclaimers plus `p.~246` not 248 and the last-positive clause; `β_B∈(0,1/7]` once at `sec03.tex:2673`; γ equation once at 607; `κ_*>6` once at 2674; no `κ_*≥7` anywhere in `gen/*.tex`; Proposition 4.30 both comparisons, summation condition, `n0`, `eq:031`, `(m≥n0)`; β_B=0 obstruction; Ward; Euclidean with Hypothesis only via `s08:F4`, scalar `O(4)`, `(SD)`/Ward/`(AN)`, proof uses `s08:F3` and spin-form; Hypothesis 10.16/mass-gap; Proposition 11.2/Theorem 11.5 and no-sharp-time disclaimer.
- Negative controls: deleting `(E2)` from an in-memory copy of the Theorem 1.1 environment fails the predicate; appending `\beta_{\rm B}` to the `(B4)` block fails its predicate; duplicating the `β_B` range fails the uniqueness count.
- Two short anchor needles are not globally unique (`input (I2) of` at lines 2101/2691; `(SD)` at lines 18/998/1059 of `sec08.tex`), but the pinned line+needle checks and localized environments are exact.

## 6. OCR boundary hardening and page-image status

- Raw counts and variants: CRE `0.33` = 2, CRE `0.31` = 0, LF2 `0.31` = 1, RG1 `0.31` = 1; the same under `[0Oo]\s*[.,]\s*3\s*[31]` with a trailing-digit guard; zero in PBG/UV3/VAR; no `0.331`/`0.311` false hits.
- Contexts present (CRE `(0.33) [I]`, `(1.0.33)`, p.255 sentence; LF2 `basic inequality (0.31) [II]`, unpublished sentence, `E±` independence, `β0=1/7`; RG1 `(0.31)`, unique critical orbit; PBG `(3.132)` sentence; UV3 `(63)` random walks; VAR analyticity).
- Header bracketing: all 12 page claims pass: CRE 0.33#1 `[246,248)`, CRE 0.33#2 `[262,264)`, CRE p.255 `[254,256)`, LF2 p.355 before first header 356, LF2 p.356 `[356,358)`, LF2 p.389 `[388,390)`, RG1 p.259 `[258,260)`, RG1 p.260 `[260,262)`, PBG 422 `[422,424)`, UV3 272 `[272,274)`, VAR 306 `[306,308)`.
- Header anomalies: `lfr2.txt` has an isolated spurious header `76` between 374 and 378; UV3 gap 262→266; VAR gap 280→284; none intersects a claim window. Two-page ambiguity inside each OCR window remains.
- LF2 pp. 355/356/389 and RG1 p.259 remain **OPEN** at page-image level; the retrieved LF2 "PDF" is a 919-byte HTML document, not a PDF.

## 7. External pins live re-check (2026-12-24)

| Repository | Pin | Commit date | Licence at pin |
|---|---|---|---|
| `yang-mills-group/YM` | `319ecd5274241200b27bb5b143a59133fd670ea6` | 2026-11-25T14:43:55Z | Apache-2.0 `LICENSE` |
| `scottnarmstrong/balaban-lean` | `493e9eb97292ebf6070c1c217a09bcf1adc23857` | 2026-10-22T16:36:46Z | Apache-2.0 `LICENSE` |
| `marikgoldstein/qed3-mass-gap` | `ae798153b56caf21b5efdfac843fa8aeece07744` | 2026-12-22T23:23:48Z | Apache-2.0 `LICENSE` |
| `bharathsrivats/fisher-lorentz-formalization` | `43ed001196379b1a9421e77cdb03144209210a5a` | 2026-11-01T16:50:32Z | Apache-2.0 `LICENSE` |

The YM README at the pin states exactly: "It does not prove that the infinite-volume limit is unique or that there is a mass gap." The folder `submissions/openai-20261028/` lists 11 entries including `README.md` and `LICENSE`. Attribution note: `319ecd5…` is a 2026-11-25 assessment-repository commit containing the October submission folder, not an October an external public claim commit. Scope verdicts are unchanged; no external artifact supplies 4D Wilson `E`, `(I1)`, or `(I2)`.

## 8. Reproduction, limits, unchanged frontier

A deterministic pure-stdlib audit script (read-only on seeds) reproduces the full certificate: 60 checks, 0 failures (13 source/DAG adjudication checks, 8 cut-set checks, 12 Lean checks, 15 TeX checks including mutation controls, 6 OCR/page-image checks, 4 external-pin checks, 3 calibration checks), plus a separate live-pin metadata log. No human page-image render and no Lean kernel build were performed; static text audits and metadata checks do not establish any analytic input. **Actual 4D SU(2) Wilson existence, mass gap, `E`/Hypothesis 10.16, `(I1)`, `(I2)`, Remark 4.7 line-by-line source reading, `{B5,B6}` line audit, Smith §4.5 one-loop verification, LF2/RG1 page images, Lean build, uniqueness, and Clay remain OPEN.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
