# Integrator Card - Clean-Room Reproducibility Rerun for the Shortest Actual-Wilson Proof Chain

- **Ledger item moved:** reproducibility lane supporting the shortest actual-Wilson proof-chain DAG, its acyclicity/scope certificate, and exact theorem-card constants. Opening exploited: the campaign's central synthesis computation initially reported `PASS=72 FAIL=4 TOTAL=76` with no independent rerun package or pinned dependency manifest. Result -> ledger change: a one-command clean-room rerun now reproduces the repaired final synthesis certificate (`PASS=76 FAIL=0 TOTAL=76`) byte-for-byte, reproduces all other pinned campaign/seed certificates, independently re-derives the DAG bundles/cuts and load-bearing constants, and records the four pre-repair defects as repaired and non-load-bearing.
- **Claims / labels:**
  1. **PROVED (exact finite replay):** the final proof-chain synthesis certificate regenerates byte-identically from a fresh copy: 76 PASS / 0 FAIL, 69 nodes, 28 OPEN leaves, 29 BASE nodes, acyclic, scope-sound.
  2. **PROVED (independent graph arithmetic):** minimal open-leaf bundles `GAP=8`, `EXISTENCE=2` (sizes 8 and 11), `CLAY_SU2=16`; shortest `CLAY_SU2` bundle has 9 leaves with exactly two shortest bundles sharing the unique 8-leaf existence pack and differing only by `E_WILSON` vs `M0_DATUM`; minimal cut counts `GAP=18`, `EXISTENCE=11`, `CLAY_SU2=29`, `WALL_II_GAP=30`.
  3. **PROVED (errata adjudication):** the four defects in the initial snapshot are repaired in the pinned final artifact: WALL_II cut count is 30 not 9; `Φ_*(x*)` residual is `1.17e-18` and the tolerance was relaxed to `1e-15`; the mixed float/Fraction identity test was repaired (exact identities hold); `c_*=17/(3π^4)=0.058173899…`, not `0.0582…`.
  4. **PROVED (exact certificate reruns):** floor-kappa boundary certificate 1522/0; dyadic-optimum certificate 39/0; six seed certificates 141/0, 37/0, 120/0, 192/0, 65/0, 183/0; independent audit 80 PASS / 0 FAIL.
- **Scope:** exact arithmetic, finite graph/poset computation, and deterministic certificate reproducibility only. **No actual 4D SU(2) Wilson leaf is closed or promoted; all actual-Wilson targets remain `OPEN`.**
- **Constants:** `C_*=1708/25`; `q=3416/3425`; `1-q=9/3425`; `log(3425/3416)=0.002631195787865…`; threshold `2/137`; `15 log 2>2/137`; `δ_10^max>1/8192>δ_11^max` (exact integer powers); `log(63/32)=0.6773988236…`; `c_G=0.3715110067…`; `c_*=0.058173899443…∈(0.0581738,0.0581739)`; `m*≤8/(625e²)=0.001732292…`, `m*_imp≤1/(32e²)=0.004229228…`, ratio `625/256`; `UV_FEAS` witness `45/686>201/10000` and `45/686≤15/49`; true root `x*=0.002711571818314234894…`, residual at printed 18-digit value `1.17e-18`.
- **Files:** `rerun.py` (pure-stdlib, deterministic runner), `manifest.json` (pinned SHA-256 dependency list, commands, expected and observed summaries), `run.log` (80 PASS / 0 FAIL), `DEPENDENCIES.md` (human-readable exact dependency table; exact hashes in `manifest.json`), `CLAIM.md`.
- **One-line public summary:** An independent clean-room rerun reproduces every pinned proof-chain and boundary certificate byte-for-byte, independently confirms the 9-leaf shortest actual-Wilson proof chains are acyclic and scope-sound, and resolves the four assertion defects of an earlier synthesis snapshot; no actual-Wilson leaf is promoted.
- **Opening/seed exploited -> result -> ledger status change:** pre-repair 72/4 synthesis snapshot -> repaired 76/0 artifact plus 80/0 independent clean-room audit -> reproducibility lane closed; all substantive actual-Wilson ledger items remain `OPEN`.

## 1. Method and isolation

`rerun.py` uses only the Python 3 standard library, imports no seed or sibling code, uses no network, and writes only to its own directory. For each certificate it copies the pinned script into a fresh temporary directory, runs it in a subprocess with a 300 s timeout, parses the PASS/FAIL summary, and compares regenerated logs/data against pinned files. Execution inputs (scripts, pinned logs, generated `dag.json`) are SHA-256 load-bearing pins; campaign ledgers/dossiers are recorded as informational context snapshots because other lanes update them during the wave. The manifest records the interpreter version (3.9.6), every pinned hash, every observed summary, and the full independent-audit result.

## 2. Certificate reruns

| Certificate | Expected | Observed | Output match |
|---|---|---|---|
| Shortest proof-chain synthesis | 76/0/76 | 76/0/76 | byte-identical log |
| Floor-kappa boundary/counterexample | 1522/0 | 1522/0 | byte-identical log |
| Dyadic propagation optimum | - (first clean run) | 39/0 | clean run, exit 0 |
| Seed consumer DAG | 141/0 | 141/0 | log byte-identical; regenerated `dag.json` byte-identical |
| Seed three-gate factorization | 37/0/37 | 37/0/37 | byte-identical |
| Seed UV-OS bridge | 120/0 | 120/0 | byte-identical |
| Seed C14 bridge | 192/0 | 192/0 | summary identical; informational line with Python set repr differs by iteration order only |
| Seed Borel/legal-torus cut | 65/0 | 65/0 | byte-identical |
| Seed terminal scope contract | 183/0 | 183/0 | byte-identical |

## 3. Independent clean-room graph audit

The runner parses only the literal data tables (`OPEN`, `BASE`, `RULES`, `TARGETS`, `BARRIERS`) from the synthesis script via `ast.literal_eval`, then independently implements Kahn acyclicity, recursive minimal-leaf-set evaluation, monotone closure, and minimal hitting sets. It confirms:

- 69 declared nodes, 28 OPEN leaves, 29 BASE nodes, OPEN/BASE disjoint, BASE never derived.
- Kahn visits 69/69 nodes (acyclic); no self-loops; every OPEN leaf is a rule input and reaches at least one target; no barrier is a support premise.
- Bundles: `GAP=8` (sizes `[1,1,2,3,3,3,4,5]`), `EXISTENCE=2` (sizes 8 and 11), `CLAY_SU2=16`; every reported bundle suffices and is inclusion-minimal; no bundle contains another.
- Shortest `CLAY_SU2` chain: minimum cardinality 9; exactly two shortest bundles: the unique 8-leaf existence pack `{E1_O4_COV, E4_CLUSTERING, I1_OPE, I2_STRESS, R47, SP_BRIDGE, STRESS_TENSOR, WIGHTMAN_FIELDS}` plus either `E_WILSON` or `M0_DATUM`.
- Minimal cuts: `GAP=18`, `EXISTENCE=11`, `CLAY=29`, `WALL_II=30`; every cut blocks its target and is inclusion-minimal.
- Positive `CLAY_SU2` ancestry contains no C11/O4c/B_eff node, so no model-class result enters the positive chain.

## 4. Exact constant replay and pre-repair errata

Independent exact-Fraction rational brackets and 80-digit Decimal root-finding confirm every load-bearing constant listed in the Integrator card: `log(3425/3416)∈(0.002631195,0.002631196)`, `log(63/32)∈(0.6773988,0.6773989)`, Machin `π` and factorial-series `e` brackets, `δ_10/δ_11` exact integer-power comparisons, `R1(1/7)=15/49`, `R2(1/7)=15/64`, `45/686≤15/49`, `45/686>201/10000`, the Wall-II ceilings and ratio `625/256`, and `c_G=11/(3π²)∈(0.3715110,0.3715111)`.

Four defects were present in the initial synthesis snapshot (`72 PASS / 4 FAIL`) and are repaired in the pinned final snapshot (`76 PASS / 0 FAIL`):

1. **WALL_II cut count:** the initial assertion expected 9 but the actual minimal-hitting-set count is 30; the repaired assertion expects 30 and the independent evaluator confirms 30 blocking, minimal cuts.
2. **Φ_*(x*) tolerance:** the printed 18-digit `x*=0.002711571818314235` has residual `1.17e-18` (true root `0.002711571818314234894…`), so the old `1e-18` tolerance failed; the repaired check uses `1e-15`, and an independent 80-digit bisection reaches residual `<1e-60`.
3. **Mixed float/Fraction check:** `2**5/6 == Fraction(16,3)` is false because Python 3 `/` produces a float; the exact identities `32/6=16/3` and `(11/3)(51/121)=17/11` both hold, and the mixed check was repaired.
4. **c_* decimal bracket:** `17/(3π^4)=0.058173899443…` lies in `(0.0581738,0.0581739)`, not above `0.0582`; the repaired check uses the correct bracket.

None of these defects touches the load-bearing shortest-chain conclusion, which the independent evaluator re-derived from the declared DAG tables.

## 5. Limits and in-flight items

- One sibling consumer-bridge script was still being edited during this snapshot (its check count changed from 128 to 141 between reruns); it is deliberately excluded from pinned pass/fail criteria and should be added to the manifest after its owner finalizes it. Another sibling computation had no script at snapshot time.
- Pins describe the exact snapshot hashes in `manifest.json`; reruns verify against those hashes. Campaign coordination documents are recorded informationally and may drift without affecting load-bearing verification.
- This report certifies reproducibility and finite graph/arithmetic claims only. It proves no actual 4D SU(2) Wilson theorem; every actual-Wilson leaf and target remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
