# Campaign C23 F1: Kernel-checked finite Fano cover-catalogue certificate, rational-core audit, and statement-fidelity findings

## Integrator card

- **Exact claims/labels.**
  1. **Kernel-checked finite cover-catalogue core (`PROVED`, machine-checked).** Fresh Lean 4.37.0-rc2 module `C23CoverCore.lean` (`import Init` only; no Mathlib; no `sorry`; no custom `axiom`; no `native_decide`; 49 theorems + 31 definitions = 80 declarations; compile exit 0, 4.9 s last run) proves:
     - the 64-entry fractional Fano cover catalogue on `K = F_2^3 \ {0}` scaled by 8 has length 64, no duplicates, and every entry is a feasible cover (`sum_{k: e.k=1} w_k >= 4` for all `e != 0`); orbit distribution by scaled sum is `1×7 (7/8), 7×8 (1), 28×10 (5/4), 28×12 (3/2)` (1 uniform all-7, 7 four-caps, 28 line-plus-point, 28 bases);
     - **`ks_table_all_127`**: for every one of the 127 nonempty subsets `S` of the 7 twists, the minimum scaled sum over catalogue covers supported in `S` equals the corrected 9-orbit `K_S` table: 35 blind/non-spanning (`0` sentinel), 28 bases `3/2`, 28 line-containing 4-sets `5/4`, 7 four-caps + 21 five-sets + 7 six-sets `1` (35 total), all-7 `7/8` (1);
     - **S3 cubic slice**: 5 symmetric cover vectors scaled by 8 (`[12,0,0],[4,4,0],[6,0,2],[0,6,4],[3,3,1]`) are feasible for the actual S3 constraint matrix `C3=[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`, distinct, and have sums `12:1, 8:2, 10:1, 7:1`;
     - **S2 rectangle slice**: 14 symmetric cover vectors scaled by 8 are feasible for the integer matrix `C2=[[2,0,2,0,2],[0,1,1,2,2],[2,1,1,2,0],[0,2,2,0,0],[2,2,0,0,2]]`, distinct, and have sums `12:4, 10:4, 8:5, 7:1`;
     - the exact rational skeleton: sharp `/4` vs lossy `/16` threshold at `(2,0)` (`1/2` vs `1/8`, exact 4×), seam identity `W_actual-16R_w=72n^2-200n+143=72(n-25/18)^2+37/9>0`, row table `(47,1535,7439,20831,44783)`, Krawtchouk trace `1040`, strict row-above-trace and non-equality at `n'=4` (`1535 > 1040`, `1535 != 1040`), pair-certificate numerator nonnegativity, aligned ratios `1/11,4/21,9/34` vs old `1/9>1/11`, exact `beta^16` split, area-16 sum/support count, Borel cumulative `-8372560`/area `-8350288`, `(1/16)^4=1/65536 != 1/16384`, shifted tower calibration `=3` and `M=0` identity, all four threshold-ladder ratios, and bridge/CB1 constants.
  2. **Axiom/sorry audit (`PROVED` audit).** All 80/80 top-level declarations are `#print axioms`-audited: 48 depend only on standard axioms (35 on `{propext, Classical.choice, Quot.sound}`, 13 on `{propext, Classical.choice}`), 32 are axiom-free, 0 bad, 0 `sorryAx`. Comment/string-aware source scan finds 0 code occurrences of `sorry`/`admit`/`native_decide`/`axiom`/`opaque`/`unsafe`/`implemented_by`/`extern`; scanner self-test passes. The heavy 127-subset table uses kernel reduction (`decide +kernel`), not native compilation.
  3. **Independent exact certificate (`PROVED` computation).** Pure-stdlib `certify.py` gives **84 PASS / 0 FAIL**, including 5 corruption controls that reject tampered cover weights, tampered ratios, a tampered table entry, and a false seam equality; it reconstructs the 64-vertex catalogue and 5+14 slice lists independently, matches them set-for-set against the multi-defect log, verifies all 127 `K_S` values and both slice constraint matrices in exact `fractions.Fraction`, and checks every rational claim from defining formulas.
  4. **Erratum (`PROVED` line-locked).** The multi-defect twist-frontier report line 98 prints the S3 constraint matrix as `[[1/3,2/3,1],[2/3,2/3,0],[1,0,1]]`, which is exactly `C3/2`: it omits the factor 2 in the report's own definition `C[i][j]=2N/(|K_j||O_i|)` and in its code. Actual `C3=[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`. The 5 listed S3 cover vectors are feasible for actual `C3` and all `K` values/distributions in that section are unchanged; only the printed prose matrix must be corrected (or the constraint stated as `(C/2)^T y >= 1/2`).
  5. **Public Lean tree snapshot audit (`PROVED` audit findings, read-only; snapshot 2026-12-24T04:24Z).** 167 `.lean` files, 48,946 lines, 2,020,246 bytes, 69 module directories. Findings: `docs/FORMALIZATION.md:7` claims 166 files across 69 groups (file count stale by one; group count matches); `docs/FORMALIZATION.md:27` claims source files avoid `sorry`, custom `axiom`, `native_decide`, contradicted by 3 code-level `sorry`s (`lean/YM/ChallengeV02/YMChallengeV02.lean:625`, `lean/YM/report/Target.lean:57,75`) and 3 code-level `native_decide`s in `lean/earlier report.lean:20,25,31`; `lean/YM/report/AxiomAudit.lean:1-2` still has bare unresolved imports `FluxSplit`, `PinnedCore`; `lean/YM/earlier report/Core.lean:359` still states the lossy `/16` threshold and line 7 contains a broken `earlier working reports` reference; the module map omits 37 of 69 module groups and lists an earlier working report twice; 141 lines in 30 public `docs/`/`research/` files reference the nonexistent `lean/YM/report/` directory. The public repository was not edited here.
- **Scope:** finite rational algebra and finite combinatorics only. Transcendental constants (`delta=exp(1/8192)-1`, `Phi_MAC`, `Phi_*`, roots), analytic theorems (limits, Perron-Frobenius/Krein-Rutman, LP strong duality, continuum transfer, uniform-in-N bounds), completeness of the 64-cover catalogue as an LP vertex set (covered by exact rational enumeration and the separate all-127 primal/dual certificate, not re-proved in Lean here), and **all actual 4D SU(2) Wilson statements** are NOT formalized and remain **OPEN**. No toy, finite, or conditional result is presented as an actual-Wilson theorem.
- **Constants:** scaled cover sums `7,8,10,12` (i.e. `7/8,1,5/4,3/2`); catalogue orbit counts `1,7,28,28`; `K_S` counts blind `35`, `3/2:28`, `5/4:28`, `1:35`, `7/8:1` (total 127); S3 matrix `[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`; S2 matrix `[[2,0,2,0,2],[0,1,1,2,2],[2,1,1,2,0],[0,2,2,0,0],[2,2,0,0,2]]`; `K1*(2,0)=1/2`, lossy `1/8`; `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_w(4)=65`; `16R_w(4)=1040`; `beta^16=-3427667/11415217766400=-4103867/11415217766400+161/2717908992`; area-16 `15007/4096` (16568 supports); Borel `-8372560`, area-only `-8350288`; `(1/16)^4=1/65536`; tower calibration `3`; `2/137-17/4097=345/33017>0`; `15*(2/2055)=2/137`; CB1 budgets `1/16781312`, `4093/274945015808`.
- **Files:** `REPORT.md`; `C23CoverCore.lean` (80 declarations: 49 theorems, 31 defs); `C23CoverAxiomAudit.lean` (core + `#print axioms`); `audit.py`; `axiom_audit.json`; `axioms.log`; `lean_build.log`; `certify.py`; `certify.log`; `statement_fidelity.json`; `CLAIM.md`.
- **One-line public summary:** A fresh `import Init` Lean 4 core kernel-checks the 64-entry fractional Fano cover catalogue, its all-127-subset `K_S` table and both shape-slice cover lists, with all 80 declarations axiom-audited (standard axioms or none, zero `sorry`/`native_decide`), an 84-check exact certificate, a line-locked S3-matrix erratum, and a public Lean-tree hygiene audit; actual 4D SU(2) Wilson remains OPEN.
- **Opening exploited -> result -> ledger change:** The rational/algebraic skeleton was covered by the clean-room synthesis and prior rational-core reports, while the finite multi-defect cover side (64-cover catalogue, multi-defect minimum table, S3/S2 symmetric covers) had no Lean kernel certificate and an S3-matrix prose inconsistency remained unflagged -> fresh kernel-checked finite cover-catalogue certificate + full-declaration axiom audit + independent exact certificate + line-locked erratum/public-tree audit -> **C23-L2 moved to PROVED for this finite core** (sub-lane; LP strong duality/completeness remains with the exact primal-dual certificate), **C23-L3/C23-L6/C23-L7** supporting errata and public-defect findings, actual Wilson stays OPEN.

---

## 1. Opening -> result -> ledger change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| Clean-room synthesis and exact-rational interval engine certify the sharp `/4` threshold, seam/Krawtchouk identities, pair-certificate algebra, exact series/Borel ledger, and tower/ladder constants in prose and Python; a prior kernel core formalizes the rational skeleton; the all-127 primal/dual LP certificate exists separately. | Fresh `C23CoverCore.lean` proves the 64-entry cover catalogue feasibility/distribution, the 127-subset catalogue-minimum `K_S` table, S3/S2 cover-list feasibility/distributions, and the rational skeleton, with 80/80 declarations axiom-audited; `certify.py` 84/0 exact checks; `statement_fidelity.json` maps all 49 theorems to seed lines/scopes. | C23-L2 finite-core sub-lane: OPEN -> PROVED. C23-L1 supporting PASS. C23-L3 statement-fidelity map PASS. |
| Multi-defect twist-frontier report, S3/S2 slice section line 98; public Lean tree docs and files. | Exact S3 matrix recomputed from definition is `C3`; printed matrix is `C3/2` (missing factor 2); 5 cover vectors still feasible under actual `C3`. Public snapshot findings line-locked (stale count, `sorry`/`native_decide` policy mismatch, bare imports, lossy `/16` core, broken report paths). | C23-L6/C23-L7: erratum + public stale/broken artifact list exposed. |

No actual 4D SU(2) Wilson statement is proved, strengthened, or implied. The result is a certification artefact for finite exact algebra only.

---

## 2. Kernel-checked Lean core (`PROVED`)

`C23CoverCore.lean` imports only `Init` and compiles from source with the pinned Lean 4.37.0-rc2 binary through the bounded light build slot: exit 0, 4.9 s last run, empty error log (`lean_build.log`). It has 49 theorems and 31 definitions; every top-level declaration is axiom-audited by `C23CoverAxiomAudit.lean`.

### 2.1 Finite Fano cover certificate (new)

Work on `K = F_2^3 \ {0} = {1,...,7}` with `fdot e k = parity(e & k)`. A scaled-by-8 nonnegative weight vector `w` is a feasible fractional Fano cover iff `sum_{k: fdot e k = 1} w_k >= 4` for every `e in {1,...,7}` (this is `sum w_k >= 1/2` in actual weights). The 64 catalogue entries are generated explicitly from the 7 Fano lines `[1,2,3],[1,4,5],[1,6,7],[2,4,6],[2,5,7],[3,4,7],[3,5,6]`:

- 1 uniform vector `(1,...,1)` (scaled `1/8` each), sum 7 = `7/8`;
- 7 four-caps: complement of each line, value 2 on 4 points (`1/4`), sum 8 = `1`;
- 28 line-plus-point: value 2 on a line and 4 on a point outside it (`1/4`,`1/2`), sum 10 = `5/4`;
- 28 bases: sorted 3-subsets that are not lines, value 4 (`1/2`), sum 12 = `3/2`.

Lean theorems:

| Theorem | Exact content |
|---|---|
| `fanoLines_length`, `fanoLines_nodup` | 7 distinct Fano lines |
| `triples_length`, `bases_length`, `bases_nodup` | `C(7,3)=35` sorted triples; 28 distinct bases (triples minus lines) |
| `catalog_length`, `catalog_nodup` | the generated catalogue has exactly 64 distinct vectors |
| `catalog_all_feasible` | every one of the 64 vectors satisfies all 7 cover inequalities (`>= 4` scaled) |
| `catalog_sum_distribution` | scaled-sum counts `7:1, 8:7, 10:28, 12:28` |
| `ks_table_all_127` | for all masks 1..127, minimum scaled sum over supported catalogue covers equals the 9-orbit `K_S` table: blind 35; `12:28`; `10:28`; `8:35`; `7:1` |
| `k_uniform_7`, `k_basis_11` | spot values `K_all7=7/8`; `K_basis=3/2` (mask 11 = `{1,2,4}`) |

`ks_table_all_127` is a finite combinatorial statement about the 64-vector list, proved by kernel reduction (`decide +kernel`, no native code). It is distinct from the separate all-127 primal/dual LP certificate report: this core verifies the multi-defect cover catalogue and the exact minimum table over it; LP strong duality and vertex-completeness of the catalogue remain certified by exact rational enumeration in the multi-defect report and are not re-proved here.

### 2.2 Shape-slice cover certificates (new)

- **S3 cubic:** `s3Covers` has 5 distinct vectors, all feasible for cleared integer constraints from actual `C3 = [[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]` (`2y1+4y2+6y3>=24`, `4y1+4y2>=24`, `2y1+2y3>=8`), with scaled sums `12:1, 8:2, 10:1, 7:1`.
- **S2 rectangle:** `s2Covers` has 14 distinct vectors, all feasible for `C2 = [[2,0,2,0,2],[0,1,1,2,2],[2,1,1,2,0],[0,2,2,0,0],[2,2,0,0,2]]` (all five row sums `>= 8`), with scaled sums `12:4, 10:4, 8:5, 7:1`. The 14 vertex sums are 4×`3/2`, 4×`5/4`, 5×`1`, 1×`7/8`; the full 20 finite orbit-unions (11 more bounded unions plus the 11 blind ones in the slice report) are not re-enumerated in Lean here.

### 2.3 Rational skeleton and statement fidelity

The core also proves the rational skeleton listed in the Integrator card. `statement_fidelity.json` maps all 49 theorem names one-to-one to seed source/line/claim/scope (every Lean theorem has an entry; no missing/extra). Seed line locks verified: clean-room synthesis report lines 72-74, 77-78; interval-engine report lines 89-92, 97; multi-defect report lines 62, 90, 98; prior rational-core report lines 226, 230, 235, 240, 245.

---

## 3. Axiom, sorry, and banned-token audit (`PROVED` audit)

- `audit.py` builds `C23CoverAxiomAudit.lean` = core + `#print axioms` for all 80 declarations and compiles it through the bounded light slot (L1): exit 0, `ALL AXIOM CHECKS PASSED`.
- Results (`axiom_audit.json`, `axioms.log`): 80/80 declarations audited; 48 standard-axiom (35 `{propext, Classical.choice, Quot.sound}`, 13 `{propext, Classical.choice}`); 32 axiom-free; 0 non-standard; 0 missing. No `sorryAx`, no local/native axiom.
- Comment/string-aware source scan (`certify.strip_lean`) on the core: `sorry=0, admit=0, native_decide=0, axiom=0, opaque=0, unsafe=0, implemented_by=0, extern=0`. Scanner self-test catches code `sorry` and ignores comment/block `sorry`.
- `import Init` only; no Mathlib, no external imports, no `native_decide`.

---

## 4. Independent exact certificate and corruption controls (`PROVED` computation)

`python3 certify.py` (pure Python 3 stdlib, `fractions.Fraction`, deterministic, reads only seed logs and the public tree) writes `certify.log` and `statement_fidelity.json` and reports **PASS=84 FAIL=0**.

Sections: S1 (34 checks) exact rational skeleton including polynomial identities, grid evaluations, series/Borel/support sums, tower/ladder ratios and exact constants; S2 (14 checks) reconstructed 64-entry catalogue, feasibility, orbit distribution, all-127 `K_S` table and distribution, and set-equality against all 64 vertices listed in the multi-defect log; S3/S4 (9 checks) S3 `C3` recomputed from definition, report-matrix erratum detection, both slice cover certificates, S2 matrix match to log, and log slice-vector set matches; S5 (15 checks) public Lean tree audit; S6 (7 checks) theorem-coverage/scope/line-lock fidelity; S7 (5 corruption controls) all rejected.

---

## 5. Statement-fidelity findings and errata

### 5.1 New erratum in the multi-defect twist-frontier report (line 98)

The report defines `C[i][j] = 2 N_{ji}/(|K_j||O_i|)` (line 94) and its `build_slice` code computes that formula. For S3 twist/flux orbits `K1={1,2,4}`, `K2={3,5,6}`, `K3={7}` this gives exactly `C3 = [[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`. Line 98 prints `[[1/3,2/3,1],[2/3,2/3,0],[1,0,1]] = C3/2`, i.e. missing the factor 2 (equivalent to dropping the factor 2 in the definition). The 5 listed S3 cover vectors remain feasible under actual `C3` and all `K` values (`3/2` ×1, `1` ×2, `5/4` ×1, `7/8` ×1) are unchanged; the prose matrix should be corrected to `C3` (or the constraint written with `1/2` RHS). No Wilson scope or downstream constant changes.

### 5.2 Public Lean tree snapshot (`PROVED` audit findings; read-only, snapshot 2026-12-24T04:24Z)

| Finding | Line-locked evidence |
|---|---|
| Stale public file count | `docs/FORMALIZATION.md:7` says 166 files across 69 groups; actual tree has 167 `.lean` files and 69 module dirs |
| Policy claim contradicted by code | `docs/FORMALIZATION.md:27` says sources avoid `sorry`, custom `axiom`, `native_decide`; code has 3 `sorry` and 3 `native_decide` |
| Code `sorry` placeholders | `lean/YM/ChallengeV02/YMChallengeV02.lean:625`; `lean/YM/report/Target.lean:57,75` |
| Code `native_decide` | `lean/earlier report.lean:20,25,31` (public root; violates the stated axiom policy) |
| Unresolved bare Lean imports | `lean/YM/report/AxiomAudit.lean:1-2` (`import FluxSplit`, `import PinnedCore`); files live at `lean/YM/report/{FluxSplit,PinnedCore}.lean` |
| Lossy `/16` core still public | `lean/YM/earlier report/Core.lean:359` (`K1star = ... / (16*(1+a))`); header line 7 has `earlier working reports` broken references |
| Module map stale/duplicate | `docs/FORMALIZATION.md` table omits 37 of 69 module groups (including `earlier report` and all new `report*` groups); lists an earlier working report twice |
| Broken public report paths | 141 lines in 30 public `docs/`/`research/` files reference nonexistent `lean/YM/report/...` paths (counts in `statement_fidelity.json`) |

Other audit checks passed: 0 code `admit`/custom `axiom`/`opaque`/`unsafe`/`implemented_by`/`extern`; exact doc code-`sorry` and `native_decide` locations confirmed by lexer-aware scan. This is a snapshot because the public tree is updated concurrently by the integrator; rerun `certify.py` for current counts.

### 5.3 Explicitly NOT formalized

Transcendental constants/roots (`delta=exp(1/8192)-1`, `Phi_MAC` vs `Phi_*`, `x_crit`, `x_*`), analytic theorems (limits, Perron-Frobenius/Krein-Rutman, LP strong duality, continuum transfer, uniform-in-N bounds), LP vertex completeness beyond the exact enumeration cited, and all actual 4D SU(2) Wilson dynamics/values. All actual-Wilson statements remain **OPEN**.

---

## 6. Reproduction

```sh
# from the lane directory (pure Python 3 stdlib + pinned Lean binary)
python3 audit.py      # builds/compiles C23CoverAxiomAudit.lean via light slot L1; writes axioms.log, axiom_audit.json
python3 certify.py    # writes certify.log, statement_fidelity.json; prints SUMMARY: PASS=84 FAIL=0
```

Compile core directly with the pinned binary: `lean C23CoverCore.lean` (exit 0). Core SHA-256 is recorded in `axiom_audit.json`; public snapshot counts are in `statement_fidelity.json`.

---

## 7. Final labels

- `PROVED` (kernel-checked finite algebra): 64-entry fractional Fano cover catalogue feasibility/distribution, all-127-subset catalogue-minimum `K_S` table, S3 5-cover and S2 14-cover feasibility/distribution certificates, and rational skeleton (49 theorems, 80 declarations, standard axioms or none, zero `sorry`/`native_decide`).
- `PROVED` (independent computation/audit): 84/84 exact checks with 5 rejected corruption controls; 80/80 declaration axiom audit; line-locked statement-fidelity coverage.
- `ERRATA`: multi-defect report line 98 S3 matrix `C3/2` (missing factor 2); public Lean-tree snapshot defects in Section 5.2.
- `OPEN`: all actual 4D SU(2) Wilson statements, transcendendentals/analytic bridges, and LP completeness beyond the finite certificate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
