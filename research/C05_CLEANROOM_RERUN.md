# earlier report - Campaign C05 Clean-Room Rerun Package (Formalization/Reproducibility 2)

## Integrator card

- **Exact claims / labels**
  1. **Pinned clean-room replay of 15 campaign check scripts - PASS (certified replay / NUMERICAL packaging; no new theorem).** Every entry exits 0 with empty stderr, matches its expected summary and PASS/FAIL counts, passes static no-I/O/no-third-party analysis, and is pinned by SHA-256. Totals: **15/15 entries PASS, 58,846 reported PASS assertions, 0 FAIL**. Seed chain: earlier report, earlier report (9,942), earlier report (84), earlier report (16), earlier report (1,095), earlier report (127), earlier report (3,326). Inherited weighted/seam chain: earlier report (270), earlier report (33), earlier report (574), earlier report (42,900), earlier report (145), earlier report (151). report sibling certificates: earlier report Chief adjudication (54), earlier report consumer DAG (108). Independent verifiers: earlier report weighted clean-room **48 PASS / 0 FAIL**; pair/signed-packing clean-room **77 PASS / 0 FAIL**; both deterministic on repeat, stdlib-only, zero file/network calls. Negative controls: **8/8 detected** (exit-1 failure, wrong count at exit 0, FAIL>0 at exit 0, timeout, stderr, and a real-process mutated fixture).
  2. **Independent re-derivation confirms the repaired full-Gram constants** (`PROVED` finite exact arithmetic, product-Gaussian testbed only): corrected 4-star `N=n'^6-n'^3/4+15/256`, `B=n'^4+2n'^3-1/16` (n'=4: `R_coh=1044495/16399`, `R_w=1044495/1572608`); old diagonal-only numerator `n'^6+15/256` gives `1048591/1572608`, difference `4096/1572608=16/6143` (so the old value is rejected); 8-edge star `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)` by direct 4D cube enumeration at `n'=4,6,8,10,12` (values `2/3,6/7,1,10/9,6/5`); Lemma L counterexample `n'=10: L=1/9>1/10`, `R_w=10/9>1`; `2-R_w(star8)=16/(n'+8)>0` hence `sup R_w=2`; single-edge laws and aligned pair `1/11, 4/21`; `n'=2` collinear boundary `R_coh=24/11=(3/11)n'^3`, `L=11/60`, `R_w=1/10`, with saturation `R_coh=n'^3` at `n'=4,6`; Wilson `V_2` arithmetic; seam SITE `T_full=64n'^3-216n'^2+248n'-97`, BASE `D_BASE=96n'^3-312n'^2+344n'-129`, `D_BASE-T_full=32(n'-1)^3`, `16R_w<=T_full`; dense-RP `R_coh(16,1)=720/47`; product-law ceiling witness `N_p=C=4/405`, ratio `2`.
  3. **Recorded reproducibility discrepancies (not hidden):** (a) earlier report's shipped `adjudicate.log` is stale: it has 49 PASS while the current pinned `adjudicate.py` deterministically emits 54 PASS / 0 FAIL (five added `C.star8_repaired_chain_n4..n12` checks); script passes, log hash pinned, mismatch not gated and documented. (b) earlier report's printed sharp-constant proof is ERRATUM per earlier report Chief adjudication: its `analyze`/proof use a diagonal-only numerator `S` and the refuted old 4-star value `1048591/1572608`; full-Gram value is `1044495/1572608`; the constant `K_W^*=2` survives via the repaired chain `D<=C/4`, `T_0>=N_I+C/2`, incidence `C(n'-1)<=8N_I` giving `L<=2/(n'+3)`, `W<=2n'/(n'+3)<2`. earlier report `certify.py` and earlier report `certify.py` did not complete within the snapshot window under extreme host load (load average ~150; ~4 s CPU in 8 min wall; killed after 600 s), so both are excluded from the pinned PASS set and listed with reason. (c) earlier report `referee_repro.py` was volatile during report (modified by the referee lane; current log 1505 PASS / 0 FAIL vs report report's 1419 / 0; earlier snapshot showed 1503 / 2 with erroneous `16/6561` ceiling intermediates), so it is excluded as owned by earlier report. (d) earlier report `certify.py` raises `ZeroDivisionError` at section F (inherited incomplete lane; earlier report audit covers its overlap); earlier report `consumer_checks.py` was WIP (84 PASS / 5 FAIL) and writes a registry; prior earlier report clean-room harness crashed with ENOSPC and two false-positive gates (benign `__import__`, trailing whitespace), superseded by this package.
- **Scope:** exact finite-dimensional product-Gaussian straight-path coherence/weighted testbed checks and exact arithmetic (plus separately labelled Wilson `V_2` coefficient arithmetic). Nothing here is an actual 4D SU(2) Wilson proof or counterexample; actual-Wilson coherence, weighted `(W)`, seams/common-mode elimination, `alpha_D`, M2, and mass gap remain `OPEN`.
- **Constants:** `C=1` sharp product-Gaussian; `K_W^*=2` (sup); `R_w(star8)=2n'/(n'+8)`; `L(star8)=2/(n'+8)`; 4-star `1044495/16399` and `1044495/1572608` at `n'=4` (old diagonal-only `1048591/1572608`); `n'=2` collinear `24/11`, `1/10`, `11/60`; `T_full`, `D_BASE`; `V_2` `q_2->1/64`; dense-RP `720/47`; product-law witness `4/405` and ratio `2`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,rerun_all.py,rerun_all.sh,weighted_independent.py,independent_checks.py,manifest.json,manifest_public.json,lockfile.sha256,dependencies.json,DEPENDENCIES.md,rerun_summary.txt,rerun_driver.log}`, `logs/` (per-entry stdout/stderr/result JSON, verifier logs, negative controls), `clean_room/` (hash-pinned mirrored working copies).
- **One-line public summary:** Independent clean-room rerun of the coherence and weighted-coherence checks passes 15 pinned entries (58,846 assertions, 0 failures), 125 independent re-derivation checks and 8 negative controls; it confirms the corrected full-Gram 4-star formula, the 8-edge star sharp weighted family, the `n'=2` boundary, and holds actual 4D SU(2) Wilson coherence open.
- **Opening exploited:** report C05 inherited load-bearing computations - earlier report full-Gram weighted audit, earlier report weighted certificate, earlier report Chief adjudication of the earlier report/090 `K_W` conflict, earlier report consumer DAG, and the earlier report/222/413/465/503-506 repaired `C=1` proof chain - plus earlier report's prior clean-room verifier.
- **Ledger item moved:** **C05-L7** (reproducibility evidence for finite-`n'`/boundary/saturation constants: `n'=2` `24/11`, `L=11/60`, `R_w=1/10`; `n'=4,6` saturation; single-edge ratios; 4-star corrected values), with reproducibility support to **C05-L1/L2/L3** (seed chain, full-Gram weighted law, star8/Lemma L, cross-`A` Gram/A-seam counterexample, seam polynomials, `V_2`). Actual-Wilson targets stay `OPEN`.

---

## 1. Method

### 1.1 Pinned clean-room replay (`rerun_all.py`)

For each entry the harness copies the script and its local module dependencies into `clean_room/<id>/` preserving repo-relative paths, verifies copy bytes, records SHA-256 hashes, parses imports/calls with `ast` (no third-party imports; no `open`/write/network/process calls; benign stdlib `__import__("math"/"itertools")` is annotated and allowed), then runs `python3 -B <script>` in a minimal environment (`PYTHONHASHSEED=0`, `PYTHONDONTWRITEBYTECODE=1`, `PYTHONNOUSERSITE=1`, C.UTF-8). Each run records exit code, timeout flag, elapsed time, stdout/stderr hashes, parsed PASS/FAIL counts, and normalized seed-log agreement (`exact`, per-line `rstrip` for one seed log with trailing spaces, `prefix_minus_last` where the saved log ends with a shell `EXIT:0` line, `norm_time` where timing is appended). Selected fast deterministic entries are repeated and must be byte-identical. `manifest.json` records results, static analysis, lockfile rows, verifier results and negative controls; `manifest_public.json` is the neutral public-safe projection.

### 1.2 Independent clean-room verifiers

- `weighted_independent.py` (48 PASS / 0 FAIL): written from the mathematical definitions, no seed imports, no file reads. It directly enumerates all 4D cube anchors for finite edge sets, builds exact `Fraction` cut-state Gram numerators/denominators (`N`, `D`, `B`, `R_coh`, `L`, `R_w`), and checks single-edge laws, aligned transverse pair, `n'=2` collinear boundary and `n'=4,6` saturation, corrected 4-star laws and old-numerator rejection, 8-edge star at `n'=4,6,8,10,12` plus Lemma L violation and `K_W>=2` supremum, `p(1-p)<= (1-p)/2` (`L<=1/2`), cross-`A` `+1/8` / `-1/16`, Wilson `V_2` identities and table, seam SITE/BASE polynomials and `16R_w<=T_full`, dense-RP `720/47` and linear growth, and the product-law ceiling witness (`N_p=C=4/405`, ratio 2).
- `independent_checks.py` (77 PASS / 0 FAIL): clean-room pair/signed-packing verifier (inherited from earlier report, re-run twice here): Gaussian Hermite-Wick Gram derivation (`+1/8, -1/8, 3/16, 1/4, -1/16`), anchor counts/occurrence bounds, single-edge/aligned/collinear/perpendicular/star coherence values, `3200/3` erratum witness, pair-certificate margins, parity identities and monomial Fourier equality, BOCV cylinder-variance checks, and exact `k=2` signed-packing polytope vertices.

### 1.3 Negative controls

`negative_controls()` tests the classifier on: good output; exit-1 failing assertion; silent wrong PASS count at exit 0; silent `FAIL>0` at exit 0; timeout; non-empty stderr; and two real subprocess fixtures (good script; deliberately mutated script with one false assertion). All 8 cases are detected correctly (`all_detected=true`).

## 2. Results

### 2.1 Pinned replay (all PASS, exit 0, stderr empty, stdlib-only, no file I/O)

| Public label | Script | Assertions PASS | FAIL | Seed-log check | Status |
|---|---|---:|---:|---|---|
| exact-cross-cut-gram-and-pair-audit | earlier report `checks.py` | 21 | 0 | no saved seed log (summary match) | PASS |
| all-chaos-pair-certificate-checks | earlier report `checks.py` | 9,942 | 0 | byte-identical | PASS |
| occurrence-variance-lemma-checks | earlier report `checks.py` | 84 | 0 | identical after trailing-space strip | PASS |
| signed-tag-expansion-checks | earlier report `checks.py` | 16 | 0 | byte-identical | PASS |
| signed-packing-verifier | earlier report `verify.py` | 1,095 | 0 | byte-identical | PASS |
| bounded-occurrence-variance-checks | earlier report `proof_checks.py` | 127 | 0 | byte-identical | PASS |
| monomial-parity-and-slice-verifier | earlier report `verify.py` | 3,326 | 0 | byte-identical | PASS |
| chief-weighted-coherence-certification | earlier report `checks.py` | 270 | 0 | byte-identical | PASS |
| canonical-ledger-audit | earlier report `audit.py` | 33 | 0 | identical (minus stored `EXIT:0`) | PASS |
| weighted-star8-certifier | earlier report `certify.py` | 574 | 0 | identical (minus stored `EXIT:0`) | PASS |
| weighted-window-checks | earlier report `checks.py` | 42,900 | 0 | byte-identical | PASS |
| product-law-seam-verifier | earlier report `verify.py` | 145 | 0 | byte-identical | PASS |
| consumer-bridge-algebra-checks | earlier report `bridge_checks.py` | 151 | 0 | byte-identical | PASS |
| chief-weighted-overlap-adjudication | earlier report `adjudicate.py` | 54 | 0 | shipped log stale at 49 (5 added checks); script deterministic 54/0 | PASS |
| consumer-dag-and-circularity-audit | earlier report `dag_checks.py` | 108 | 0 | byte-identical | PASS |

Totals: 15/15 PASS, **58,846 PASS assertions, 0 FAIL**. Independent verifiers: **weighted 48 PASS / 0 FAIL; pair/signed-packing 77 PASS / 0 FAIL** (both repeat-identical, imports stdlib only, zero file/network calls). Negative controls: **8/8 detected**.

### 2.2 Constants independently re-confirmed

- 4-star full Gram (`n'=4,6,8`): `D=n'^3+15/256`, `N=n'^6-n'^3/4+15/256`, `B=n'^4+2n'^3-1/16`; at `n'=4`, `R_coh=1044495/16399`, `R_w=1044495/1572608`. Old diagonal-only numerator `n'^6+15/256` gives `1048591/1572608`; the difference is `4096/1572608=16/6143`, rejecting the old value.
- 8-edge star (`n'=4,6,8,10,12`, direct enumeration): `R_coh=n'^3`, `L=2/(n'+8)=1/6,1/7,1/8,1/9,1/10`, `R_w=2n'/(n'+8)=2/3,6/7,1,10/9,6/5`; `L>1/n'` iff `n'>8` (witness `n'=10: 1/9>1/10`, `R_w=10/9>1`); `2-R_w=16/(n'+8)>0`, supremum `2` not attained; `R_w<2n'/(n'+3)` on the family.
- `n'=2` collinear boundary: `R_coh=24/11=(3/11)n'^3`, `D=11/2`, `B=30`, `N=12`, `L=11/60`, `R_w=1/10`; `n'=4,6`: `R_coh=n'^3` with `L=1/12,1/16`, `R_w=1/3,3/8`.
- Single-edge `R_coh/n'^3=(2^m-2)/(2^m-1)`, `R_w=2n'(p-2p^2)/(n'+1-2p)`, `L=2p(1-p)/(n'+1-2p)` (`p=2^-m`, `n'=4,6,8`, `m=1..4`); aligned transverse `n'=4,6`: `R_coh/n'^3=1/11,4/21`, `R_w=1/25,2/25`, `L=11/100,7/100`.
- Cross-`A` Gram `+1/8` and incompatible `-1/16`; Wilson `V_2`: `R_coh^(2)/n'^3=1-(n'-1)/[n'(2n'-1)]<1` (`25/28, 61/66, 113/120, 761/780` at `4,6,8,20`), `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]<1/64`, `1/64-q_2=(10n'+5)/[128(n'+1)(n'+3)]`; seam `T_full=47,1535,7439,20831,44783`, `R_w=1,65,369,1105,2465` at `n'=2,4,6,8,10`, `16R_w<=T_full`, `D_BASE-T_full=32(n'-1)^3`; dense-RP `R_coh(N,1)=3N(N-1)/(3N-1)`, `720/47` at `N=16`, `R_coh-N=-2N/(3N-1)->-2/3`; product-law ceiling witness `N_p=N_m=C=4/405`, ratio `2`.

### 2.3 Reproducibility findings / exclusions

1. **earlier report log staleness:** current `adjudicate.py` emits 54 PASS / 0 FAIL vs its shipped `adjudicate.log` at 49 PASS; the 5 extra checks are `C.star8_repaired_chain_n4..n12` (verified by diff). Script passes cleanly; log mismatch is recorded, not gated.
2. **earlier report erratum (inherited):** its proof/`analyze` use diagonal-only `S` and old 4-star `1048591/1572608`; per earlier report the full-Gram value is `1044495/1572608` and the printed bound is invalid as written, while the constant `K_W^*=2` is proved by the repaired chain. Its certificate script timed out under host load and is excluded from the pinned PASS set; the corrected formulas and surviving star8/seam/RP arithmetic are covered by `weighted_independent.py`.
3. **Timeouts under extreme load:** earlier report `certify.py` and earlier report `certify.py` did not complete (load average ~150; ~4 s CPU in 8 minutes; killed after 600 s; zero output) and are excluded from the pinned PASS set with explicit reasons. earlier report `stress.py`, earlier report `certify.py`, and earlier report `audit_checks.py` are auxiliary/secondary and omitted for the same runtime budget.
4. **Volatile/owned or non-standalone files:** earlier report `referee_repro.py` (modified during report; current log 1505/0, report says 1419/0, earlier snapshot 1503/2 with erroneous `16/6561` ceiling intermediate) is owned by earlier report and excluded; earlier report `certify.py` crashes (`ZeroDivisionError`); earlier report `consumer_checks.py` was WIP (84/5) and writes a registry; source-audit scripts that read repository documents are provenance-only.
5. **Prior harness superseded:** earlier report's clean-room harness crashed with ENOSPC and had two false-positive gates (treating benign `__import__` as file I/O; exact comparison failing on trailing whitespace). This package fixes both and completes the manifest.

## 3. Ledger status change and scope

- **C05-L7 (primary):** reproducibility evidence delivered - independent exact re-derivations and pinned replays confirm the finite-`n'` boundary `n'=2` (`24/11`, `L=11/60`, `R_w=1/10`), saturation for `n'=4,6`, single-edge ratios, and corrected 4-star values; labels unchanged (`PROVED` finite / `ERRATUM` to "every even `n'>=2`").
- **C05-L1/L2/L3 (support):** pinned report seed chain and earlier report/084/086/090/095 checks reproduce the product-Gaussian `C=1` coherence chain, sharp weighted constant `K_W^*=2` (with earlier report proof erratum and earlier report repair), Lemma L counterexample, cross-`A` Gram `+1/8` and seam polynomials. Actual-Wilson targets remain `OPEN`.
- **Scope:** testbed/model arithmetic only; no actual 4D SU(2) Wilson claim.

## 4. Runnable manifest and exact dependency list

- Recreate and rerun everything: `sh the working archive report/rerun_all.sh` (pure Python 3 stdlib; runs pinned clean-room copies, both independent verifiers twice, negative controls; rewrites `manifest.json`, `manifest_public.json`, `lockfile.sha256`, `dependencies.json`, `DEPENDENCIES.md`, `rerun_summary.txt`).
- Quick independent checks: `python3 -B the working archive report/weighted_independent.py` and `python3 -B the working archive report/independent_checks.py`.
- **Python 3.9.6** (CPython, macOS); **third-party packages: none**; **external tools/binaries: none**; **network: none**. Imported stdlib modules only: `collections, decimal, fractions, itertools, json, math, random, sys, time` (plus harness stdlib: `ast, concurrent.futures, datetime, hashlib, os, platform, re, shutil, subprocess, time, pathlib`). Independent verifiers import only `fractions, itertools, sys` and read no files.
- Exact per-entry source files, hashes, commands, seed-log hashes, provenance documents and excluded-file reasons: `the working archive report/manifest.json`, `lockfile.sha256`, `DEPENDENCIES.md`, `dependencies.json`. Neutral public projection: `the working archive report/manifest_public.json`.

## 5. Credits and scope statement

All code executed here is pure Python 3 stdlib written in this slot or copied read-only from the pinned repository scripts listed in the manifest; no external material was copied. Labels follow the campaign contract: PASS/NUMERICAL/REPLAY for the certification package, `PROVED` only for exact finite arithmetic in the stated product-Gaussian testbed, `ERRATUM`/`COUNTEREXAMPLE` where recorded, and `OPEN` for every actual 4D SU(2) Wilson target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
