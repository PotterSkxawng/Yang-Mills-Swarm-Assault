# Campaign C18 F2: independent rerun package, certified constants, and print-lock manifest

**Role:** Campaign C18, F2 Formalization/Reproducibility 2 · **Date:** 2026-12-23
**Reproducibility files:** `verify_c18.py` → `verify_c18.log` + `manifest.json`; `run_all.sh`; `run_siblings.sh`; `siblings_audit.py` → `siblings_audit.log` + `c18_siblings_manifest.json`; `rerun/` (logs of byte-identical reruns).
**Labels (stated once):** `PROVED` = exact rational/interval algebra, finite checks, or byte-identical rerun performed here; `PROVED-CONDITIONAL` = conditional on named Smith/Balaban readings; `PROOF SKETCH WITH GAPS` = Remark 4.7 source-reading lock; `COUNTEREXAMPLE` = finite band/model witness (not actual Wilson); `OPEN` = actual 4D SU(2) Wilson existence/mass gap, `(I1)`, `(I2)`, seed `E`.

## 0. Result card

| Item | Label | Result |
|---|---|---|
| Independent C18 verification harness | `PROVED` | `python3 verify_c18.py --manifest manifest.json` → **114 PASS / 0 FAIL / 114 total**. 36 primary/derived inputs hashed (full sha256 in `manifest.json`); Python 3.9.6 stdlib only; no external packages. |
| Inherited-script reruns | `PROVED` | 4/4 inherited scripts rerun exit 0 and **byte-identical** to archived logs: A prior report `checks.py` (`109 PASS / 0 FAIL / 109 total`), a prior report `checks.py` (`59 text checks, 36 algebra checks`), a prior report `balaban_input_checks.py` (key locator lines reproduce), a prior report `existence_dag.py` (local copy writes identical DAG log; original untouched). |
| Sibling C18 certificate suites | `PROVED` | 7/7 report-bearing suites rerun exit 0 and **byte-identical** to archived logs: A prior report (28 PASS), a prior report (188 PASS), a prior report (48 PASS), a prior report (42 PASS), a prior report (ALL PASS), a prior report (17 PASS), a prior report (64 PASS). All 24 sibling `.py` scripts use stdlib imports only (`siblings_audit.py`, **5 PASS / 0 FAIL**). |
| Independent OCR/TeX/Lean lock reproduction | `PROVED` (text/OCR level) | CRE markers 42 (`244..285`), LF2 35 (ends 392), RG1 52; exact counts `0.33`=2/`0.31`=0 in CRE, `0.31`=1/`0.33`=0 in LF2, `0.31`=1 in RG1; all 15 target pages reproduced (CRE p.246, 255, 262, 263; LF2 p.355, 356, 389; RG1 p.259). Smith TeX locks at exact lines: `(B4)` 213-228, `gamma` 606 before `beta_B` 2673, `kappa_*>6` 2674, Remark 4.7 `not a printed statement` 558-598/p.246 line 563. |
| Complete Lean `betaB` lock inventory (new) | `PROVED` | **13** `0 ≤ βB` sites in **11** Lean files (a prior report listed only 3 direct files): `Admission2.lean:369`, `BalabanB4.lean:80`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179,262`. **0** upper-bound sites (`βB ≤ 1/7` or `βB ≤`) anywhere in the 1077-file snapshot (`aggregate_sha256 de83dc117cee2ab702120ab0121a4409`). |
| Certified constant budget | `PROVED` (exact rational intervals) | Exact rational Taylor/atanh bounds certify `e^20 ∈ (485165195,485165196)` and `ln 10 ∈ (2.302585,2.302586)`, hence `log10 C_B = 53940369308.74349630… > 5.39e10`; `D_N = 248404580049.8126223… > 2.48e11` (and `> 2.4840e11`); `D_N/(2/137) = 17015713733412.16462… > 1.7e13` (matches a prior report `2.484e11`/`1.7016e13` digits). Not a finite-size defect or gap bound. |
| Exact band/algebra certificates | `PROVED` (finite arithmetic) | `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R2=R1/(1+β)^2`; `β_B=0` kills both (4.28) RHS; feasible rational `q=γ²` on 7 β values; exact increase identities for `R1,R2`; sharpened W_1/W_2 fractions recomputed; 55/55 pair band inequalities for the sharp-window witness; fails `m=1..7`, equality `m=8=n0`, holds `m=9,10`, final increment `-3/2`; threshold equivalence `m≥⌈8E/A_L⌉` exact on 5 parameter pairs; 31-node dependency DAG acyclic with all claimed ancestor separations. |
| Actual 4D SU(2) Wilson continuum/mass gap | `OPEN` | No Clay input closed. `(I1)`, `(I2)`, Hypothesis 10.16 (`E`), Remark 4.7 line-audit, step-independence/positivity datum, all-field E1/Wightman remain `OPEN`. |

## 1. Reproducible package and exact dependencies

Run from `the working archive`:
1. `sh run_all.sh` → performs the four inherited read-only reruns, compares byte-for-byte to archived logs in `rerun/inherited_exit_codes.txt`, then runs `verify_c18.py` (writes `verify_c18.log`, `manifest.json`).
2. `sh run_siblings.sh` → reruns seven C18 sibling certificate suites read-only into `rerun/the current campaign-*.out` and compares to their archived logs (`rerun/sibling_exit_codes.txt`).
3. `python3 siblings_audit.py` → hashes all 17 C18 slot artifacts (prior reports; 99 files at snapshot), audits all 24 `.py` scripts for stdlib-only imports, aggregates reruns, writes `c18_siblings_manifest.json`.

Exact input dependency set (all sha256/bytes/lines in `manifest.json`): 9 Balaban OCR extracts `{cre,lfr1,lfr2,rg1,rg2,pbg,uv3,var,jina_avg}.txt`; Smith TeX `sec01..sec10.tex`; Lean snapshot `the working archive` (1077 `.lean`, 17,132,584 bytes, aggregate sha256 `de83dc117cee2ab702120ab0121a4409…`); 4 inherited scripts/logs; 6 reports/audit scripts; plus C18 sibling artifacts in `c18_siblings_manifest.json`. Dependencies: **only Python 3.9.6 standard library** (`argparse, ast, decimal, fractions, hashlib, json, pathlib, platform, re, sys`; inherited scripts use stdlib only; no numpy/sympy/pandas/network/Lean build). Runtime writes are confined to `the working archive`.

## 2. New findings, errata, and red-team flags

1. **Lean lock coverage (new):** the `0 ≤ βB` formal lock is not confined to the three files cited by a prior report; there are **13 sites in 11 files** listed above, and no Lean file states `βB ≤ 1/7`. Any patch `0 < βB ∧ βB ≤ 1/7` must touch all 13 sites in the snapshot or explicitly keep downstream positivity as separate hypotheses (cross-ref a prior report: `Main10_1.exists_rgflow:238` and `MGw_8.RGIn:123` carry `0 < βB` separately). `BalabanB4.lean:80` already has `7 ≤ κs`, while TeX `sec03.tex:2674` still says `κ_*>6`.
2. **W_2/W_1 erratum propagation:** `verify_c18.py` rechecks a prior report's arithmetic for W_1/W_2, but a prior report's exact band counterexample `(u0,u1,u2)=(31,51/2,29)` shows a prior report's W_2 "terminal-radius `D'/h1`" condition is **not** a uniform sufficient condition for band histories; W_1 is valid but not sharp. Cite a prior report Theorem 1 (`R1` in both sharp criteria) instead of a prior report W_2.
3. **Missing artifacts (flagged, not fabricated):** (a) no Balaban publisher PDF/page-image files in `the working archive` (only OCR `.txt`), so human page-image confirmation of Remark 4.7 / `(2.6)-(2.9)` remains unavailable locally; (b) `campaign notes` absent at audit time; (c) no `lakefile*`/`lean-toolchain` under `the working archive`, so no Lean build replay (only static source/site checks and hashes); (d) external Lean repos (the external public package, Goldstein-Guevara, Armstrong) are not locally replayed here (metadata/audit references only); (e) C18 sibling artifacts are live during the current campaign (99 files across the 17 slots, 14 reports at audit time, including 37 files in this report itself). No non-stdlib requirements were found in any audited script.
4. **Scope limit:** `verify_c18.py` certifies OCR text/page locators, exact algebra, constant-budget intervals, and reproducibility; it does not prove the content of OCR-garbled displays `(2.6)-(2.9)`/`(0.31)`, the Remark 4.7 source reading (`PROOF SKETCH WITH GAPS`), any analytic existence step, or any actual 4D SU(2) Wilson theorem.

## 3. Consumer bridge

- For C18 integrator/referees: use `manifest.json` as the reproducibility manifest and `c18_siblings_manifest.json` for the full C18 file hash/stdlib/rerun ledger.
- For Lean/patch work: patch the 11-file/13-site `betaB` inventory and `sec03.tex:2674` (`κ_*≥7`), and keep `0<βB≤1/7` ordered before `γ` (line 606 vs 2673).
- For constant consumers: use the exact bounds `R1=β(2+β)`, `R2=R1/(1+β)^2`, `n0=⌈8E/A_L⌉`, and the certified budget intervals above; `E_±` independence remains additive/extensive only and cannot supply finite-size defect `D_N` or gap `E`.

**Final labels.** `PROVED`: harness/reruns/manifest/stdlib audit; exact OCR page/count locators; TeX/Lean lock presence and 13-site inventory; exact rational algebra, band-witness sharpness, DAG; rational-interval constant budget. `PROOF SKETCH WITH GAPS`: Remark 4.7 source reading. `COUNTEREXAMPLE`: A prior report band witness to W_2 (referenced; sibling rerun matched). `OPEN`: actual 4D SU(2) Wilson existence/mass gap, `(I1)`, `(I2)`, `E`, all-field E1/Wightman, human page-image print check, Lean build replay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
