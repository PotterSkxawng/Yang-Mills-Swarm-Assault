# Independent manifest-pinned clean rerun of Campaign C17 exact-series, Borel-jet, legal-torus, and replication checks

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (clean-room certified rerun): a hash-pinned, dependency-audited pure-stdlib harness cleanly reruns **26/26** campaign computation/check steps (1 independent scratch engine, 18 read-only seed/sibling check scripts, 7 sandboxed write-isolated scripts), with **97/97 pinned inputs** matching SHA-256 before and after the run, **8/8 negative controls** rejecting tampering, and **zero** writes to seed/sibling directories.
  2. `PROVED` (independent exact constant cross-check, 67/67 PASS): a standalone pure-stdlib engine (no seed imports, no repository file reads, run with `python3 -I` in a fresh scratch directory) re-derives from definitions the corrected connected-odd series through `β¹⁸`, the full corrected cost≤18 Borel-Stokes jet through `u³ log u`, the partial `β²⁰` decomposition, cost-20 mixed families, finite support/orbit/Möbius invariants, and exact rational interval/legal-torus constants. Headline values: corrected `β¹⁸ = -7963164917/547930452787200`; full corrected jet `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`, `Q3 = -629,276,828,575/6`, `G0 = 1,124,746`, `G1 = -29,498,956`; cumulative leading-log numerator `K = 38,000,400`; Stokes ratio `E_u/(2C_log) = 228,893,999/9,500,100 = 24.093851538405…`; leading lateral magnitude `2π|C_log| = 76,000,800`; all `Q0..Q3 < 0` (no finite-order cancellation).
  3. `PROVED` (finite rerun evidence): all rerun scripts exit 0 with their exact expected assertion markers, including the corrected series/jet, old-support baseline reproductions, 224 combinatorial checks, area-18 Möbius topology/signs (`128` supports × `-1/262144`, edge-manifold `576 = 572 positive + 4 negative`, `0` sign mismatches, `3` documented vertex-pinched formula exceptions), cost-20 mixed-family audit, `95` corrected Borel/Stokes/Sturm/corruption checks, `51` rational boundary-layer checks, `24` cost-18/tricube reconciliation checks, `38` distinct-route jet checks (through `Q6`), `76` legal-torus checks, `86` 2D SU(2) strip/transfer checks, `85` finite-subgroup legal-torus checks, `30` adversarial red-team checks, `74` from-scratch adversarial replication checks, `26` campaign adjudication checks, and `54` formal-core companion certificate checks.
  4. `ERRATUM`-class reproducibility notes (not mathematical refutations): testing the cost-20 mixed audit against the current seed tree yields **22 PASS / 0 FAIL** instead of the earlier 23 because two optional volatile `work/` files (`mixed_vals.txt`, `mixed_jobs_meta.csv`) were removed from the seed directory after that report; the optional `fast_fund` cross-check is skipped, while all core family amplitudes/counts/Borel numerators still pass and are independently cross-checked here. Separately, the public errata/CSV scan reads the live, mutable public archive; it is recorded as a live-tree observation rather than hash-gated, and it passed against the archive at rerun time.
  5. `OPEN`: actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `(O4c)`, Wall-II; all-order Borel cancellation; general noncentral/complex legal-torus action-2 membership; all-area closed-support sign classification; area-20 all-half sum and full `β²⁰`; higher jet orders beyond the certified finite orders.
- **Scope.** Exact finite strong-coupling graph/spin-network series on the local `8⁴` lattice, formal Borel algebra at `t = 2`, finite support/orbit/sign tables, finite legal-torus algebraic exclusions, and 2D/constrained finite class-function checks. Every old-support (`∂S = B0`) script is rerun only as an exact statement for its restricted baseline and is explicitly superseded for the full connected-odd activity by the corrected constants. Nothing here is an actual 4D SU(2) Wilson theorem or continuum/mass-gap result; no toy, finite-group, pure-link, or 2D result is lifted to actual Wilson.
- **Constants.** Corrected connected-odd series: `β⁴ = 1/128`, `β⁶ = -1/768`, `β⁸ = 1/1536`, `β¹⁰ = 1153/2211840`, `β¹² = -185797/849346560`, `β¹⁴ = 1692667/11890851840`, `β¹⁶ = 51396613/11415217766400`, `β¹⁸ = -7963164917/547930452787200`. Full corrected cost≤18 jet: `(Q0,Q1,Q2,Q3) = (-38000400, -1831151992, -21234143413, -629276828575/6)`, `G0 = 1124746`, `G1 = -29498956`, ratio `228893999/9500100`. Shifts: cost≤16 missing `Q = (-2104704, -96880704, -1064856696, -4940162796)`; new cost-18 `Q = (-3860480, -202691584, -2556370816, -41130808256/3)`. Old-support baseline: `β¹⁸ = -5694677477/547930452787200`; old cost≤18 jet `Q = (-32035216, -1531579704, -17612915901, -172458078429/2)`. Area data: `15007/4096` (area 16; `20,413` supports / `433` orbits), `41081/16384` (area 18; `122,029` total supports / `2,197` orbits), negative Möbius `128 × (-1/262144) = -1/2048`, flat-disk cap `+1/65536`. Cost-20 mixed families `A = 10/81`, `B = 3/256`, `C = 35/216`, `D = 27/1024`; known partial `β²⁰ = 57453578057/21917218111488000 + A20/2²⁰` (`A20` `OPEN`); available cumulative cost≤20 `K = 33,016,720` with no-flip condition `A20 > -412709/524288`. Legal-torus/rational: `c_* = 3π²/11 ∈ (2.69, 2.70)`, `t = 2 < c_*`, `1027 < (exp(2/2055)-1)^{-1} < 1028`, `D(1027) > 2/137 > D(1028)`.
- **Files.** `REPORT.md`; `manifest.json` (97 SHA-256-pinned inputs + 26 steps + 5 self-files + static dependency audit + live-tree record); `src/verify_constants.py` (standalone 67-check engine); `src/build_manifest.py`; `src/run_rerun.py` (hash check, sandbox/scratch runner, mutation guard, summary JSON/log); `src/negative_controls.py` (8/8 tamper controls); `logs/rerun_summary.json`, `logs/rerun_summary.log`, `logs/step_<name>.log`, `logs/negative_controls.log`; `CLAIM.md`.
- **One-line public summary.** A manifest-pinned, pure-stdlib clean rerun reproduces 26 campaign computation/check steps with 97 hash-locked inputs, 8/8 tamper detections, and an independent 67-check exact cross-check of the corrected `β¹⁸`, full cost≤18 Borel-Stokes jet, area-18/Möbius data, and legal-torus/2D constants, while keeping all actual-Wilson targets `OPEN`.
- **Opening exploited -> result -> ledger status change.** The campaign’s corrected connected-odd series/jet and newly available independent lanes had no single executable, hash-pinned clean-rerun package; earlier rerun packaging predates the corrected `β¹⁸` and full corrected cost≤18 jet. Result: a clean-room executable evidence bundle with exact dependency closure, isolation of writes, negative controls, and PASS/FULL verification of every included lane. Ledger `C17-L6` moves to a certified clean-rerun package; `C17-L1` (`β¹⁸`/cost-18), `C17-L2` (corrected jet through `u³ log u`), `C17-L3` (finite legal-torus checks), `C17-L4` (area-16/18 and Möbius tables), `C17-L5` (2D strips/transfer), and `C17-L8` (errata/scope auditor) receive independent rerun support; all actual-Wilson targets remain `OPEN`.

---

## 1. Package, commands, and exact dependency list

The package is self-contained in its lane directory and deterministic. It never writes to seed or sibling directories.

```sh
# rebuild the manifest (hashes 97 inputs, records 26 steps and static dependency audit)
python3 src/build_manifest.py

# verify hashes, run all 26 steps in fresh scratch/sandbox locations, write summaries
python3 src/run_rerun.py

# run the tamper/negative controls
python3 src/negative_controls.py
```

- **Isolation.** The independent step is copied to a fresh temporary directory and run as `python3 -I verify_constants.py` with a controlled environment (`PYTHONDONTWRITEBYTECODE=1`, `PYTHONHASHSEED=0`, fresh `HOME`/`TMPDIR`, no repository file reads). Read-only steps run from the repository root with bytecode writing disabled; the runner snapshots the script’s directory before/after and fails on any new/modified file. Sandboxed steps create a temporary root: every top-level entry is symlinked read-only, every sibling agent directory is symlinked read-only, the target slot directory is copied into temporary storage, and the script runs with the temporary root as cwd; all its writes remain in temporary storage and are discarded. After the run, all 97 pinned inputs and 5 self-files are rehashed and must still match.
- **Runtime / exact dependencies.** Python 3.9.6 on Darwin arm64; standard library only (`ast`, `collections`, `csv`, `decimal`, `fractions`, `hashlib`, `importlib`, `itertools`, `json`, `math`, `os`, `re`, `sys`, `time`); exact `Fraction`/integer arithmetic only (no floating-point pass criteria); no third-party packages, no network, no compiler, no Lean required for this rerun (the formal-core companion exact-rational certificate is included as a Python step; its Lean check is outside this rerun scope). Static AST dependency audit: the standalone engine imports only stdlib and has zero write calls/path literals; all 18 read-only scripts have zero write calls; the seven sandbox scripts’ writes are confined to their temporary slot copies. Non-stdlib imports are all local pinned seed modules (`exact_eval`, `analyze_supports`, `cost20_census`, `myspin`, `x2_eval`).
- **Pinned inputs.** 97 files, 33,231,336 bytes: every rerun script, every seed table/log/data file it reads, the corrected series/jet/tricube/area-18/area-16 inputs, campaign ledger/dossier provenance, sibling reports, and the formal-core certificate. One mutable public archive tree is recorded as a live-tree observation (file count/byte count/SHA-256, start and end of run), not hash-gated, because the public archive is updated by the permanent integrator during the wave.

## 2. Clean rerun result matrix (26/26 PASS)

| Step | Kind | What it certifies | Expected marker | Result |
|---:|---|---|---|---|
| 1 | independent | standalone 67-check exact cross-check | `CONSTANT CROSSCHECK: 67/67 PASS` | PASS |
| 2 | read-only | exact Bessel-ratio series + Borel leading-log ledger (old-support baseline) | `ALL CHECKS PASSED` | PASS |
| 3 | read-only | cube-cochain parity + one-vertex `C_m` critical values | `ALL C09 LEGAL/ATYPICAL CHECKS PASSED` | PASS |
| 4 | read-only | 224 inherited combinatorial/character checks | `SUMMARY PASS=224 FAIL=0` | PASS |
| 5 | read-only | cost≤18 Borel jet, descendants, Stokes ratio (old-support baseline) | `ALL ASSERTIONS PASS` | PASS |
| 6 | read-only | area-18 Möbius supports `-1/262144`, topology, capping, pair XORs | `SPIN_SIGN18 ASSERTIONS PASS` | PASS |
| 7 | read-only | 2,197-orbit edge-manifold sign scan | `edge-manifold reps 576`, `mismatch 0 formula_mismatch 3` | PASS |
| 8 | read-only | cost-20 mixed families A-D audit (22 checks; see note below) | `SUMMARY 22 PASS / 0 FAIL` | PASS |
| 9 | read-only | finite PSD/parity checks for bounded-density barrier (7/7) | `ALL PASS` | PASS |
| 10 | read-only | 51 exact rational boundary-layer/phase-boundary checks | `TOTAL PASS=51 FAIL=0` | PASS |
| 11 | read-only | corrected cost≤16 jet adjudication | `CHIEF AUDIT PASS: …` | PASS |
| 12 | read-only | old cost≤18 jet + missing-even-spin erratum/corrected-partial jet | `ALL ASSERTIONS PASS` | PASS |
| 13 | read-only | full corrected `β¹⁸`, 397 cost-18 orbits / 20,672 supports, `K=38,000,400` | `CHECKS: 23 PASS / 0 FAIL` | PASS |
| 14 | sandbox | 95 exact corrected/partial jet, Sturm, π-interval, 22-mutation corruption checks | `SUMMARY: 95 PASS / 0 FAIL` | PASS |
| 15 | sandbox | errata/public-CSV/scope audit and corrected recomputation | `AUDIT_L8 PASS` | PASS |
| 16 | sandbox | independent corrected Borel/descendants/Stokes recomputation + evaluator check | `ALL ASSERTIONS PASS. Wrote …` | PASS |
| 17 | read-only | cost-18 inventory/tricube omission and `β¹⁸` reconciliation (24 checks) | `CHECKS: 24 PASS / 0 FAIL` | PASS |
| 18 | read-only | distinct-route full corrected jet through `Q6` (38 checks) | `CHECKS: 38 PASS / 0 FAIL`, `ALL ASSERTIONS PASS` | PASS |
| 19 | read-only | legal-torus cube-jump/cochain/SL(2,C) checks (76 checks) | `SUMMARY: 76 PASS / 0 FAIL`, all legal-torus checks-passed marker | PASS |
| 20 | read-only | exact 2D SU(2) strip/transfer/torus series + corruption controls (86 checks) | `SUMMARY: PASS=86 FAIL=0` | PASS |
| 21 | sandbox | machine-checkable `Q0..Q18` jet certificate verification with seed SHA-256 locks | `VERIFY PASS: certificate.json all checks pass` | PASS |
| 22 | read-only | legal-torus `t=2` finite-subgroup exclusion exact checks (85 checks) | `SUMMARY PASS=85 FAIL=0` | PASS |
| 23 | sandbox | adversarial red-team orbit/amplitude/tricube/closed-support checks (30 checks) | `CHECKS: 30 PASS / 0 FAIL` | PASS |
| 24 | sandbox | from-scratch adversarial replication: 2,197 orbits, 502+4 cost-18 reps, series/jet/Sturm (74 checks) | `CHECKS: 74 PASS / 0 FAIL`, independent-replication PASS marker | PASS |
| 25 | read-only | full corrected cost≤18 jet adjudication, `β¹⁸` reconciliation, descendants (26 checks) | `RESULT PASS=26 FAIL=0` | PASS |
| 26 | sandbox | formal-core companion exact-rational certificate (54 checks) | `SUMMARY: PASS=54 FAIL=0` | PASS |

Aggregate: **26/26 steps PASS**, **97/97 pinned input hashes match before and after**, **5/5 self-file hashes match**, **0 seed/sibling mutations**, **0 read-only write calls**, and **8/8 negative controls PASS** (baseline hash verification, tampered pinned-input hash rejected, tampered self-file hash rejected, tree-digest sensitivity to added file, genuine marker accepted, tampered expected marker rejected, nonzero exit rejected, read-only mutation guard detects new file). Full machine-readable evidence is in `logs/rerun_summary.json`; per-step logs are in `logs/step_<name>.log`.

## 3. Independent clean-room constant cross-check (67/67 PASS)

`src/verify_constants.py` imports only `fractions.Fraction` and `math.factorial`, reads no file, and runs with `python3 -I` in a fresh scratch directory. It independently implements:
- Bessel-ratio power series `ρ_{n/2} = (n+1) I_{n+1}(β)/I_1(β)` via `J_m(y)` series and exact polynomial division through `β²⁰`;
- the Borel `t = 2` hypergeometric log coefficients `Q_N(S_ν) = (-1)^{ν+1}(ν+1/2)_N(1/2-ν)_N/(N!)²` and the all-order product rule through `N = 3`;
- the finite area-16/18 amplitude distributions, Möbius and capping arithmetic, support/orbit counts, and `W_actual`/`R_w` polynomials;
- the cost-20 mixed-family decomposition, partial `β²⁰`, Borel numerators, and `A20` threshold;
- exact Machin rational bounds for `π`, `c_* = 3π²/11`, the alternating-log bracket `D(1027) > 2/137 > D(1028)`, and the exact `q` bracket `1027 < q < 1028`.

Result: **67/67 PASS** (`logs/step_independent_verify_constants.log`). Key assertions include corrected `β¹⁸ = -7963164917/547930452787200`; full corrected `(Q0,Q1,Q2,Q3) = (-38000400, -1831151992, -21234143413, -629276828575/6)`; `G0=1124746`, `G1=-29498956`; all `Q0..Q3 < 0`; `K = 38000400 = 32035216 + 2104704 + 3860480`; partial `β²⁰ = 57453578057/21917218111488000` known piece; `15007/4096`, `41081/16384`, `128 × (-1/262144) = -1/2048`; and legal-torus rational constants.

## 4. Reproducibility notes, errata-class findings, and scope guards

1. **Volatile seed work files (reproducibility note).** Re-running the cost-20 mixed audit against the current seed tree yields `SUMMARY 22 PASS / 0 FAIL` instead of the previously reported 23 PASS. The seed’s optional `work/mixed_vals.txt` and `work/mixed_jobs_meta.csv` were removed from the seed tree after the earlier report; the script conditionally skips its `fast_fund` cross-check when those files are absent. All core family amplitudes/counts and Borel numerators still pass, and the independent clean-room engine separately certifies `A=10/81`, `B=3/256`, `C=35/216`, `D=27/1024`, their Borel numerators `-11520, -10752, -483840, -497664`, cumulative `-33016720`, and `A20 > -412709/524288`. The package pins the current inputs and treats the two removed volatile files as absent, not as a failed mathematical check.
2. **Live public archive (scope of hash pinning).** The errata/public-CSV/scope audit reads the live public archive, which is updated during the wave. Its tree digest is recorded at manifest build and at rerun start/end (`live_trees` in `logs/rerun_summary.json`) but is not hash-gated. At rerun time the script passed (`AUDIT_L8 PASS`) against the live tree. All mathematical inputs, checks, and tables used by other steps are hash-pinned.
3. **Old-support baseline vs corrected connected-odd activity.** The boundary-support scripts (`∂S = B0`: exact series/Borel ledger, cost-18 jet, cost-20 mixed families, and parts of the corrected-partial history) are reproduced exactly for that restricted expansion. They are not the full connected-odd `E_c1` activity: the corrected constants above (full corrected `β¹⁸`, full corrected cost≤18 jet `Q0..Q3`, cumulative `K = 38,000,400`) are the current ledger values enforced by the independent 67-check cross-check. This distinction is preserved in labels and in the public errata card.
4. **Scope guard / no toy-to-Wilson leak.** No rerun step proves or refutes actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `(O4c)`, Wall-II, or continuum behaviour. Finite spin-network, 2D strip/torus, constrained class-function, and legal-torus finite-channel results remain finite/model-class statements; all actual-Wilson targets remain `OPEN`.

## 5. Final labels

- `PROVED` (clean-room exact rerun/certification): 26/26 manifest steps PASS, 97/97 pinned-input hashes verify before/after, 0 mutations, 8/8 negative controls PASS, 67/67 independent clean-room exact constant checks PASS.
- `PROVED` (exact finite algebra/constants reproduced): corrected `β⁴..β¹⁸`; full corrected cost≤18 jet `Q0..Q3`, `G0`, `G1`, Stokes ratio `228893999/9500100`, leading magnitude `76000800`; old-support baseline series/jet; area-16/18/Möbius/edge-manifold data; cost-20 partial decomposition and Borel numerators; 2D strip/transfer and legal-torus finite checks.
- `ERRATUM`-class reproducibility notes: optional volatile `work/` files removed from the cost-20 seed tree (22 vs 23 checks; no mathematical change); live public archive recorded rather than hash-gated.
- `OPEN`: area-20 all-half sum and full `β²⁰`; higher jet orders beyond certified finite orders; all-order Borel cancellation; general noncentral/complex legal-torus action-2 membership; all-area closed-support positivity/sign classification; and every actual 4D SU(2) Wilson existence, mass-gap, `(H2)`, `(O4c)`, Wall-II, or continuum statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
