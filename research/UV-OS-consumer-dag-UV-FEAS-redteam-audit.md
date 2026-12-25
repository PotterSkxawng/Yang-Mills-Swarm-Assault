# Adversarial re-audit of the UV-OS source/DAG lock package: the merged 48-node consumer DAG omits the accepted UV_FEAS node

## Integrator card

- **Exact claims / labels:**
  - **COUNTEREXAMPLE / ERRATUM (DAG source-lock, `PROVED` exact graph delta):** the earlier report claim of a "merged 48-node AND-dependency graph with exact frontiers" is **false**. Its graph (48 nodes, 64 edges, 24 sources) contains **no `UV_FEAS` node, no `UV_FEAS` edge, and no `UV_FEAS` source**; it has zero mentions of `UV_FEAS` in its report or script. The accepted earlier report erratum had already proved that `UV_FEAS` is a load-bearing parameter-feasibility premise (`β_B∈(0,1/7]`, order lock, `D'γ²≤R1(β_B)`, summation and γ smallness) required before `T48_5`, and supplied a 37-node corrected DAG (36 seed nodes + `UV_FEAS`, 52 edges) whose `OS_BASE` frontier is `{BAL,R47,UV_FEAS}`. Merging that accepted correction into the 48-node graph requires adding source `UV_FEAS` and edge `UV_FEAS→T48_5`: the corrected graph has **49 nodes, 65 edges, 25 sources**, is acyclic **49/49**, and changes **exactly 16 node frontiers** - `T48_5`, `TRAJ`, `CS`, `LF` and 12 of the 15 tabulated consumer frontiers (`OS_BASE`, `STRESS`, `OPE`, `GAP`, `GAP_SEED`, `E4_COORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `E1_FRAME`, `WIGHTMAN_ALL`, `BRIDGE_H2`), each by exactly `{UV_FEAS}`. The earlier report 127/0 suite still passes only because its hard-coded `expected_frontiers` omit `UV_FEAS`; in particular `OS_BASE=("BAL","R47")` contradicts the accepted corrected frontier `("BAL","R47","UV_FEAS")`. Corrected examples: `GAP_SEED={BAL,E_SEED,R47,UV_FEAS}`, `BRIDGE_H2={BAL,FB,H1,H2,R47,RB,UV_FEAS}`. Independent branches `BP_LOC`, `GAP_H2`, `E_DISCHARGE`, `F14` correctly do not gain `UV_FEAS`.
  - **PROVED (boundary-hardened robustness of surviving C13-L5 checks):** the earlier report source/OCR/TeX/Lean and 36-node DAG verdicts survive an independent flexible-syntax re-scan. Flexible Lean scan: 1,077 files / 312,511 lines; non-strict `0 ≤ [c.]βB` = **14 sites / 12 files** (13 literal + `Main10_1.lean:93`), `7 ≤ [c.]κs` = **4 sites / 4 files**, positive `0 < [c.]βB` = **3 sites**, and **0** upper-bound/comparator sites for `βB` even allowing parentheses, ASCII comparators, whitespace and line breaks. Smith TeX: 28/28 exact anchor lines; flexible `β_B∈(0,1/7]` occurs uniquely at `sec03.tex:2673`; flexible `κ_*>6` uniquely at `sec03.tex:2674` in sec03; `κ_*≥7` absent; exactly one `(B4)` item block and it has no `\beta`/`1/7`. OCR: counts and boundary variants unchanged (`CRE 0.33=2`, `CRE 0.31=0`, `LF2 0.31=1`, `RG1 0.31=1`); all 12 page claims pass and each sits in a clean 2-page window.
  - **ERRATUM (secondary, non-load-bearing):** (i) earlier report's clean-room verifier still labels its literal-only 13-site scan "full 0 <= betaB inventory: exactly 13 sites in 11 files" and its report claims a "complete" Lean inventory while omitting `Main10_1.lean:93` (`0 ≤ c.βB`, `7 ≤ c.κs`); the existing dossier caveat should be carried into the report wording or the verifier patched. (ii) earlier report report §1 says "36 nodes and 50 AND-edges"; its own seed graph and the earlier report certificate both have **51** edges. (iii) Local-node note: earlier report's `E_DISCHARGE` node has frontier `{E_SEED}` without `BAL,R47`, although Proposition 10.76 is under `{BAL,R47}`; the `GAP_SEED` consumer frontier still recovers `BAL,R47` via `OS_BASE`, so this is a local modeling under-specification, not a consumer-frontier error.
  - **ROBUSTNESS / LIMITS:** OCR running-header anomalies are non-load-bearing: LF2 OCR contains a mis-read header token `76` between headers 374 and 378 (a claim in `[374,378)` would be rejected fail-closed by the two-page bracketer); UV3 lacks header 264 (bracket 262→266) and VAR lacks 282 (280→284), so the bracketer would admit a 4-page bracket across those gaps; none of the 12 claimed locators lies in any such gap. No page images, Lean kernel build, or live external API query was performed in this slot; external pins remain inherited metadata-only. Actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)`, `H1/H2`, `FB/RB`, and Clay remain **`OPEN`**.
- **Scope:** source-text/DAG verification and exact graph arithmetic only; no new analytic estimate and no actual-Wilson claim.
- **Constants:** earlier report `UV_FEAS` witness at `A_L=1,E=0,γ²=15/343`: `D'=3/2`; at `β_B=1/100`, `D'γ²=45/686 > 201/10000=R1(1/100)` (fails); at `β_B=1/7`, `45/686≤15/49`; at `β_B=1/10`, `45/686≤21/100`. Graph counts: earlier report 48 nodes / 64 edges / 24 sources; corrected 49 / 65 / 25; 16 changed frontiers. Lean: 14/12 non-strict `βB`, 4/4 `7≤κs`, 3 positive, 0 upper-bound. OCR: 2/0/1/1; 12/12 page claims in clean windows.
- **Files:** `CLAIM.md`, `audit.py`, `audit.log` (54 PASS / 0 FAIL; pure stdlib, read-only, deterministic), `REPORT.md`.
- **One-line public summary:** An adversarial DAG re-audit refutes the "merged 48-node exact-frontier" consumer graph: it silently omits the accepted `UV_FEAS` parameter node, and the corrected 49-node merge changes exactly 16 frontiers; the surviving OCR/TeX/Lean/36-node checks pass flexible-syntax boundary hardening.
- **Opening exploited:** earlier report `audit.py`/117-0 boundary-hardened L5 certificate; earlier report 120-0 `UV_FEAS` erratum and 37-node corrected DAG; earlier report 127-0 "merged 48-node exact-frontier" consumer contract; earlier report 85-0 clean-room verifier/manifest; local primary OCR extracts, Smith TeX `gen/`, and Smith Lean `Existence/` snapshot.
- **Ledger item moved:** **C13-L5** (Source/DAG/OCR verification for Balaban/Smith/an external public claim/Goldstein-Guevara/Armstrong), with direct consumer impact on **C13-L8**: **DECIDED at text/graph level, with a new exact DAG counterexample/erratum against earlier report**. earlier report's `UV_FEAS` correction is confirmed; earlier report's merged graph is not a merge of the accepted corrected graph and must be replaced by the 49-node graph; earlier report's literal-only Lean inventory must be labeled literal-only. Actual-Wilson scope remains `OPEN`.

---

## 1. Opening → result → ledger change

The report campaign produced two consumer-DAG certificates:

1. earlier report extended the 36-node seed DAG by the missing `UV_FEAS` parameter-feasibility node and edge `UV_FEAS→T48_5`, obtaining a 37-node acyclic graph where exactly 14 downstream frontiers gain `UV_FEAS`; the corrected `OS_BASE` frontier is `{BAL,R47,UV_FEAS}` and `UV_FEAS` is constructible, not an open analytic root. Its exact rational witness shows admissibility fails at `β_B=1/100` (`45/686>201/10000`).
2. earlier report built a "merged 48-node typed AND-dependency graph" combining the existence/UV-OS branch with the H2/`BP_loc` branch, reporting 127 PASS / 0 FAIL and exact frontiers `OS_BASE={BAL,R47}`, `GAP={BAL,R47,E_HYP}`, etc. Its report and `consumer_contract.py` never mention `UV_FEAS`.

Re-parsing both graphs from their source literals (AST `literal_eval`, no seed execution) gives an exact counterexample: earlier report's 48-node graph has no `UV_FEAS` node, edge or source. Adding the accepted `UV_FEAS` source and `UV_FEAS→T48_5` edge gives a 49-node acyclic graph (49/49), 65 edges, 25 sources, and changes exactly 16 node frontiers by `{UV_FEAS}`. Twelve of earlier report's fifteen hard-coded expected frontiers are among them. The 127/0 result is therefore a self-consistent certificate of an incomplete graph, not of the merged frontier.

This is directly analogous to the earlier earlier working reports Lean inventory regression: a later summary reverted an accepted cross-report correction because its checker only asserted against a hard-coded table from the uncorrected graph.

## 2. Result 1 - exact graph counterexample and corrected merge (`COUNTEREXAMPLE` / `PROVED`)

### 2.1 earlier report 48-node graph is not the merged corrected graph

- Nodes: 48; edges: 64; sources: 24; acyclic 48/48; `expected_sources` equals computed sources.
- No node id `UV_FEAS`; no edge endpoint `UV_FEAS`; no occurrence of the string `UV_FEAS` in its report or script.
- `T48_5` has sole parent `B4plus`; the `UV_FEAS→T48_5` requirement is absent.
- `expected_frontiers['OS_BASE'] == ('BAL','R47')`; the accepted earlier report corrected frontier is `('BAL','R47','UV_FEAS')`.
- All 15 `expected_frontiers` pass only because they were hard-coded without `UV_FEAS`.

### 2.2 Corrected 49-node merge

Add node `("UV_FEAS","PARAM","PROVED-CONSTRUCTIBLE")` and edge `("UV_FEAS","T48_5")` to the earlier report graph:

- 49 nodes, 65 edges, 25 sources, acyclic 49/49; `UV_FEAS` is a source and a direct parent of `T48_5`.
- Exactly **16** node frontiers change, each by exactly `{UV_FEAS}`:
  `T48_5`, `TRAJ`, `CS`, `LF`, `OS_BASE`, `STRESS`, `OPE`, `GAP`, `GAP_SEED`, `E4_COORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `E1_FRAME`, `WIGHTMAN_ALL`, `BRIDGE_H2`.
- Corrected examples:
  - `OS_BASE = {BAL,R47,UV_FEAS}`
  - `STRESS = {BAL,I2,R47,UV_FEAS}`
  - `OPE = {BAL,I1,R47,UV_FEAS}`
  - `GAP = {BAL,E_HYP,R47,UV_FEAS}`
  - `GAP_SEED = {BAL,E_SEED,R47,UV_FEAS}`
  - `E1_FRAME = {AN_FRAME,BAL,E_HYP,I2,R47,SD_FRAME,UV_FEAS,WARD_FRAME}`
  - `WIGHTMAN_ALL = {AN_FRAME,BAL,E_HYP,I2,R47,SD_FRAME,SHARP_TIME,UV_FEAS,WARD_FRAME}`
  - `BRIDGE_H2 = {BAL,FB,H1,H2,R47,RB,UV_FEAS}`
- Unchanged (correctly independent): `E_DISCHARGE=('E_SEED',)`, `BP_LOC=('H1','H2')`, `GAP_H2=('H1','H2')`, `F14={Epm}`.
- Open/gap cut-sets are unchanged because `UV_FEAS` is constructible (`PROVED-CONSTRUCTIBLE`), not an open analytic root; but the **full source frontier** must list it. Dropping a constructible premise from the frontier evades the check that the parameter choice at every step is admissible (the earlier report `β_B=1/100` witness fails).

**Required repair to earlier report:** add node and edge above, update node/edge/source counts to 49/65/25, update 12 expected frontiers (and print the corrected frontier table), keep independent branches unchanged, and re-run the suite (expected 127 checks remain PASS with corrected expectations, plus new checks for `UV_FEAS` presence, acyclicity 49/49, and the exact 16-node delta). Update the report table and the `BRIDGE_H2` frontier.

### 2.3 Local-node note (`E_DISCHARGE`)

earlier report's `E_DISCHARGE` node has frontier `{E_SEED}` and no `BAL,R47` ancestor, while its report says Proposition 10.76 seed discharge has exact frontier `{BAL,R47,E_SEED}`. Since `GAP_SEED` also depends on `OS_BASE`/`TRAJ`, its overall frontier `{BAL,E_SEED,R47}` is correct (and becomes `{BAL,E_SEED,R47,UV_FEAS}` after the repair). For standalone reuse, add `BAL→E_DISCHARGE` and `R47→E_DISCHARGE` (or relabel the node as conditional on those inputs); this does not change any current consumer frontier.

## 3. Result 2 - boundary-hardened C13-L5 robustness (`PROVED`)

`audit.py` (54 PASS / 0 FAIL) independently re-checks:

- **Lean syntax boundaries:** flexible full-text scan (allowing parenthesized, qualified `c.βB`/`p.b4c.βB`, ASCII/Unicode comparators, whitespace and newlines) finds the same 14 non-strict `0 ≤ …βB` sites/12 files (13 literal + `Main10_1.lean:93`), 4 `7 ≤ …κs` sites/4 files, and 3 positive sites. No hidden parenthesized/newline occurrence and no upper-bound `βB` comparison exists. The earlier report verifier's literal-only scan and "full 13-site inventory" label are confirmed as incomplete relative to this 14/12 inventory (dossier caveat restated).
- **Smith TeX boundaries:** 28/28 earlier report anchor lines exact; flexible regex finds `\beta_{\rm B}\in(0,\frac17]` uniquely at `sec03.tex:2673`, `\kappa_*>6` uniquely at `sec03.tex:2674` within sec03, no `\kappa_*\ge 7` variant anywhere in `gen/*.tex`, exactly one `\item[(B4)]` block, and no `\beta` or `1/7` variant inside it.
- **OCR boundaries:** raw and boundary-variant counts unchanged; all 12 page claims pass the earlier report two-page bracketing and each claimed item lies in a clean 2-page window.
- **OCR header anomalies (non-load-bearing limitation):** header sequences have no gaps in CRE/RG1/PBG. LF2 has OCR token `76` between headers 374 and 378 (`[374,378)`), where the bracketer fails closed for any claim; UV3 lacks header 264 (gap 262→266) and VAR lacks header 282 (gap 280→284), where the bracketer would allow a 4-page bracket. None of the 12 claimed locators is in those gaps, so no reported page verdict changes; future locators in those ranges require page-image or independent pagination checks.
- **Seed logs:** bundled logs record earlier report 117/0 and earlier report 127/0; earlier report's 127/0 is reproduced by our parse but is not a certificate of the merged corrected graph.

## 4. Result 3 - secondary errata

1. **earlier report literal-only "complete" inventory:** `verify_c13.py` scans literal `"0 ≤ βB"` and asserts `full 0 <= betaB inventory: exactly 13 sites in 11 files`; it does not scan `c.βB` or `Main10_1.lean:93`, missing both `0 ≤ c.βB` and `7 ≤ c.κs`. The report's "complete Lean `βB` inventory" wording must be amended to "literal 13/11 (qualified total 14/12)" or the verifier patched. (The dossier already records this caveat.)
2. **earlier report edge count:** report §1 says "36 nodes and 50 AND-edges"; its own `seed_edges` list and earlier report both have 51 edges and the node/edge sets are identical. Fix the prose to 51 (non-load-bearing).
3. **earlier report `E_DISCHARGE` local frontier:** see §2.3 (non-load-bearing for `GAP_SEED`).

## 5. Scope, credits, and unchanged frontier

- Local primary artifacts: publisher-OCR Balaban extracts, A. T. Smith Zenodo 24094979 (CC-BY-4.0) TeX and Lean snapshot. All external repository pins/licences (an external public claim assessment repo, Goldstein-Guevara qed3, Armstrong balaban-lean, bharathsrivats fisher-lorentz) remain metadata-only, Apache-2.0, and are not re-queried here; they supply no 4D Wilson input.
- No new analytic theorem; no claim of actual 4D SU(2) Wilson existence, mass gap, `E_HYP`/`E_SEED`, `(I1)`, `(I2)`, `(H2)_diag`, `FB/RB`, or Clay.
- Actual-Wilson scope and all named open roots remain **`OPEN`**.

**Reproduce:** `python3 audit.py` from the analysis slot directory → `SUMMARY 54 PASS / 0 FAIL`, pure stdlib, read-only; full output in `audit.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
