# UV-OS / Balaban-Smith lock campaign: independent clean-room verifier, seed rerun package, and exact dependency manifest

## Integrator card

- **Exact claims / labels:**
  1. **Clean-room campaign verifier: 85/85 PASS (pure stdlib; exact rational algebra, finite certificates, source-text/OCR locators, Lean text inventory, and a finite dependency-graph certificate).** Written from the mathematical statements and local primary texts without importing seed code. It independently re-derives the sharp band criterion and its witnesses, the `n0=ceil(8E/A_L)` threshold witness, the step-invariance compatibility exclusion, the sharpened dyadic gap constants, the `E_±` defect-interval no-go, model-class separators, the certified constant budget, 10 Balaban OCR page locators and marker counts, 47 Smith TeX anchors/8 SHA-256s, the complete Lean `0 ≤ βB` / `0 < βB` / `κs≥7` inventory over 1,077 files, and the 36-node/51-edge consumer proof-dependency DAG (acyclic 36/36, 10 source frontiers, no toy-to-Wilson path). Label: `PROVED` for those finite/exact/text-level objects.
  2. **Seed-suite rerun: 20/20 PASS.** Every report-bearing seed check suite (19 script/log pairs plus the prior reproducibility harness) reruns with exit 0 and PASS counts preserved: **18/20 logs byte-identical**; **2/20 match after registered benign normalization** - one differs only in its `script:` header path because it is executed from an isolated sandbox copy, and the prior reproducibility harness differs only in a post-run campaign-dossier NOTE line and one trailing `rc=0` line appended after its archived log was written. All check lines and summaries are identical. Label: `PROVED` (reproducibility).
  3. **Negative/corruption controls: 11/11 PASS.** Tampered manifest hash, missing/marked-absent input, perturbed constant, altered witness ratio, truncated OCR extract, altered LF2 marker, edited TeX source (hash change), and inflated PASS count are all rejected; the clean manifest re-hashes 71/71 inputs with 0 mismatches. Label: `PROVED`.
- **Scope:** reproducibility and certification of the campaign's finite/algebraic/text computations and dependency graph only. This package does **not** prove any new actual-4D SU(2) Wilson theorem. Human page-image inspection, Lean build replay, the Remark 4.7 line-by-line source reading, `(I1)`, `(I2)`, Hypothesis 10.16 (`E`), all-field E1/Wightman/contact reconstruction, uniqueness, and the mass gap remain **`OPEN`**.
- **Constants verified:** `R1(β)=β(2+β)`, `R2(β)=R1/(1+β)^2`; `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R2(1/10)=21/121`; erratum `R2(1/1000)=2001/1002001` (inherited `2001000/1002001>1` rejected); an earlier working report `(A,E,β,γ)=(1,2,3/10,1/3)`: `2Eγ²=4/9>69/169=R2` but `D'γ²=11/18≤69/100=R1` and both comparisons hold on `u=(21/2,21/2,23/2,13)`; an earlier working report refutation witness `(u0,u1,u2)=(31,51/2,29)` at `A=1,E=2,β=1/10,γ=1/5`: `D'/h=11/58≤21/100` yet `u0/u1=62/51>121/100`, increments `(11/2,-7/2)` excluded by the step bound `[1/2,3/2]`, terminal repair `D'γ²/(1+δγ²)=11/51>21/100`; `n0=8` witness fails lower window for `m=1..7`, equality at `m=8`, final increment `-3/2`; negative-increment trajectory witness `u9-u10=-1`; `C_ν=2^{ν/2+1}/(A_L(ν-2))`, `C_8=16/3` at `A_L=1`; `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000>log(3425/3416)∈(0.0026311,0.0026312)`; `E_±` interval at `S=2,E_+=E_-=1` is `±512`, ratio `512/(2/137)=35072`, displayed factor `35072(1+e^20)≈1.702e13`; rational bounds `e^20∈(485165195,485165196)`, `ln10∈(2.302585,2.302586)`, `D_N=512e^20>2.48e11`, `D_N/(2/137)=35072e^20>1.7e13`; `C_*=1708/25`, `C_*s_*=3416/3425`; `log2>2/3>2/137`.
- **Files:** `CLAIM.md`, `REPORT.md`, `verify_c13.py` → `verify_c13.log` + `manifest.json`; `rerun_seeds.py` → `rerun_seeds.log` + `rerun_results.json`; `negative_controls.py` → `negative_controls.log`; `run_all.sh` → `run_all.log` / `run_all.status`; `dependencies.md`; isolated rerun artifacts under `rerun/`.
- **One-line public summary:** One command independently re-derives and reruns the UV-OS / Balaban-Smith campaign's exact computations, OCR/TeX/Lean source locks and dependency DAG (85 clean-room checks, 20/20 seed suites, 11/11 corruption controls, pinned manifest), leaving the actual 4D Wilson targets open.
- **Opening exploited:** the Campaign C18 seed corpus - the chief synthesis checks and source audit, the trajectory-sharp UV-stability and last-window obstruction suite, the step-invariance suite, the sharpened dyadic gap certificate, the sharp band-criterion counterexample suite, the Lean rational core plus static snapshot audit, the consumer/DAG certificate and TeX anchor audit, the remaining report-bearing sibling suites, and the prior reproducibility manifest - together with the local Balaban OCR extracts, Smith TeX snapshot, and Smith Lean deposit.
- **Ledger item moved:** **`C13-L5`** (source/DAG/OCR verification for Balaban/Smith/an external public claim/Goldstein-Guevara/Armstrong) moved to independently reproduced and manifest-pinned local text/DAG certificate; supports **`C13-L3`** (B4/`β_B`/`κ_*`/print locks) and **`C13-L2`** (step-invariance/second-moment constant certificates) via independent constant re-derivation and full rerun. Actual-Wilson items `C13-L1`, `C13-L4`, `C13-L7`, `C13-L8` and the Clay problem remain **`OPEN`**.

---

## 1. What was rerun (20 suites, 20 PASS)

Each seed script was executed with `PYTHONHASHSEED=0`; its stdout (or the log file it writes next to itself, for four scripts) was compared by SHA-256 and byte equality to the archived log. Side-effecting scripts were copied into an isolated rerun sandbox with read-only links to external inputs; the prior reproducibility harness was run in place with its manifest redirected into this package.

| Seed suite (short title) | archived summary | result |
|---|---|---|
| Chief synthesis checks | 73 PASS / 0 FAIL | byte-identical |
| Chief source audit | 40 PASS / 0 FAIL | byte-identical |
| Trajectory-sharp UV stability | 28 PASS / 0 FAIL | byte-identical |
| Band/OS red-team checks | 62 PASS / 0 FAIL | byte-identical (self-written log) |
| Step-invariance suite | 188 PASS / 0 FAIL | byte-identical |
| Sharp UV-transfer suite | 99 PASS / 0 FAIL | byte-identical |
| Seed-chain/high-precision certification | 110 PASS / 0 FAIL | byte-identical |
| Constant certificates | 48 PASS / 0 FAIL | byte-identical |
| Finite-matrix/testbed suite | 42 PASS / 0 FAIL | byte-identical |
| Sharpened dyadic gap certification | ALL PASS | byte-identical |
| Sharp band-criterion/red-team checks | 17 PASS / 0 FAIL | byte-identical |
| Page-image/red-team checks | 49 PASS / 0 FAIL | byte-identical |
| Lean lock audit | 117 PASS / 0 FAIL | byte-identical |
| Consumer bridge checks | 91 PASS / 0 FAIL | byte-identical |
| Consumer DAG certificate | 135 PASS / 0 FAIL | byte-identical |
| Smith TeX anchor audit | 47 PASS / 0 FAIL | byte-identical |
| Lean rational core certificate | ALL PASS (314) | byte-identical (self-written log) |
| Lean snapshot static audit | ALL PASS (42) | byte-identical (self-written log) |
| Full-B4 model-separator checks | 64 PASS / 0 FAIL | byte-identical |
| Prior reproducibility harness | 114 PASS / 0 FAIL | normalized match* |

\* Two registered normalizations, both environmental and not mathematical: (i) the Lean-lock audit's first line prints its own `script:` path, which is the sandbox copy path in an isolated rerun (all check lines identical); (ii) the prior reproducibility harness archived log contains a post-run campaign-dossier absence/presence NOTE pair (the dossier was created after the archived log) and one trailing `rc=0` line appended by its outer wrapper; all 114 PASS lines and the summary are identical.

## 2. Clean-room re-derivation (`verify_c13.py`: 85 PASS / 0 FAIL)

- **A. Exact band/UV-transfer/gap/model algebra (39 checks).** R1/R2 identities and six exact rational table entries; monotonicity and `β_B=0` obstruction; 72 β/A/E boundary γ feasibility points with all-t slack and 0.1%-larger failure; order-lock example `γ²=15/343, D'=7/10` (works at β=1/7,1/10; fails at 1/100); report non-necessity of Smith's second condition; report refutation of the `g_*²=1/h1` sharpening, terminal-uniform repair, and step-bound reconciliation; sharpness one-step witnesses for both (C1)/(C2); 144-point rational equivalence grid; `C_ν` and power-sum factoring; `ν=2` logarithmic-growth diagnostic; `n0=ceil(8E/A_L)` equivalence over 5 parameter pairs and the exact `m=1..7` failure/`m=8` equality witness; negative-increment trajectory witness; sharpened gap constants and exact alternating-series `log(3425/3416)` bracket; `E_±` ±512/35072 arithmetic; exact rational `e^20`/`ln10` intervals and `D_N`/ratio lower bounds; anisotropic-Gaussian `C(e0)>C(e1)` (difference `0.011245`), equal-norm `C_m` exponent mismatch, Ward factor, massless-scalar E4 failure, two-point `(0.1)` counterexample and `log2` bound.
- **B. Balaban OCR audit (15 checks).** 9 extracts present; page markers CRE 42 (244..285), LF2 35 (ends 392), RG1 52, monotone; exact literal counts CRE `0.33`=2/`0.31`=0, LF2 `0.31`=1/`0.33`=0, LF1 0/0, RG1 `0.31`=1; 10 phrase→page locators reproduce pages CRE 246/255/262/263, LF2 355/356/389, RG1 259; running-head order after `(0.31)`; PBG `(3.132)` unproved context; UV3 eq (63) and VAR context.
- **C. Smith TeX audit (13 checks).** SHA-256 and line counts of 8 TeX files match; 47/47 archived anchor line numbers; B4 block literal `(0.31)` cite with no `β_B` range; Remark 4.7 "reading / not a printed statement" and positive-increment caveat; gamma equation precedes `β_B∈(0,1/7]` by >2000 lines; `κ_*>6` present and `κ_*≥7` absent in TeX; Prop 4.30/n0/powers labels; `β_B=0` obstruction; Thm 1.1 E2/E3 no E1/E4; Ward `(I2)`, euclidean `(SD)/(AN)`+spin-form, coordinate mass-gap directions, reconstruction disclaimer and Prop 11.2 rate `m>0`.
- **D. Lean snapshot audit (8 checks).** 1,077 files, 17,132,584 bytes, 312,511 lines; aggregate SHA-256 `de83dc117cee2ab702120ab0121a4409e75705484a05134b0f0a558133b4ce1f`; zero `sorry/admit/native_decide/unsafe/implemented_by/extern` tokens and zero `axiom`/`opaque` declarations; exact 13 `0 ≤ βB` sites in 11 files (`Admission2:369`, `BalabanB4:80`, `Extensive1:339`, `GEOx_5:136`, `GEOx_6:117`, `GEOx_8:47`, `GEOy_3:61`, `RUNx_1:361`, `TLw_2:186`, `TrajectoryVI:517`, `UVStability:71,179,262`); 0 upper-bound sites; 3 positive sites (`MGw_8:123`, `Main10_1:184,238`); `7 ≤ κs` at `BalabanB4:80`, `Extensive1:339`, `UVStability:262`; `BalabanB4` contains no `1/7`.
- **E. Consumer proof-DAG certificate (9 checks).** 36 unique nodes, 51 declared edges, Kahn topological order 36/36 (acyclic); 17 declared sources; all 10 consumer source frontiers equal the contract (`OS_BASE={BAL,R47}`, `STRESS={BAL,I2,R47}`, `OPE={BAL,I1,R47}`, `GAP=E4_COORD={BAL,E,R47}`, `E1_SCALAR/WIGHTMAN_SCALAR/CLUSTER_SCALAR={BAL,E,I2,R47}`, `E1_FRAME` adds frame inputs, `WIGHTMAN_ALL` adds `SHARP_TIME`); existence ancestry contains none of `I1,I2,E,Epm` or toy/external nodes; `I2` not in E4/GAP; `I1` not in E1/Wightman scalar; `E` not in OPE/STRESS; external/toy reach only `EXT_COMPARE`/`INDEP`; `Epm` reaches only `F14`; no direct external/toy→Wilson edge.
- **F. Harness hygiene (1 check).** All Python harness scripts import standard-library modules only.

## 3. Reproducibility, manifest, and exact dependencies

- **One-command rerun:** `sh run_all.sh` from the package directory (with the repository root as its parent) runs the clean-room verifier, negative controls, and seed reruns sequentially; `run_all.log` records `verify_c13 rc=0 negative_controls rc=0 rerun_seeds rc=0`.
- **Manifest:** `manifest.json` pins SHA-256/bytes for 71 inputs (9 OCR extracts, 10 TeX files, seed slot reports/scripts/logs across the campaign), the Lean snapshot aggregate hash, all 85 check records, the full Lean lock inventory, OCR marker counts, and the harness script import audit. `dependencies.md` lists exact software and file dependencies.
- **Runtime/dependencies:** Python 3.9.6 standard library only; no third-party packages, network, Lean build, or git. Rerun takes about 21-25 s; full `run_all.sh` about 30 s.

## 4. Errata, limits, and red-team notes

1. **Erratum retained and independently confirmed:** `R2(1/1000)=2001/1002001`, not `2001000/1002001` (the latter exceeds 1). The five other rational table entries are exact.
2. **Archived-log drift documented, not hidden:** the prior 114-check harness log is not byte-identical on rerun because (i) it appended `rc=0` after the log was produced and (ii) it recorded the campaign dossier as absent, whereas the dossier now exists. Both differences are non-mathematical and all check lines/summary match; the normalization is recorded in `rerun_results.json`.
3. **Missing artifacts, not fabricated:** no Balaban publisher PDF/page-image files exist locally (OCR `.txt` only), so no human page-image audit is claimed; no `lakefile*`/`lean-toolchain` exists under the Smith Lean deposit, so no Lean build replay is claimed; external an external public claim/Goldstein-Guevara/Armstrong repositories are credit metadata only and are not locally replayed.
4. **Scope discipline:** all `PROVED` items are exact finite/rational algebra, text-level OCR/TeX/Lean locators, a finite graph certificate, or reproducibility checks. `COUNTEREXAMPLE` items are band/model-class witnesses, not actual Wilson trajectories. The actual 4D SU(2) Wilson construction, `(I1)`, `(I2)`, `E`, the Remark 4.7 source reading, and Clay remain `OPEN`.

## 5. Final labels

- **`PROVED`:** clean-room 85/85 check reproduction; 20/20 seed rerun (18 byte-identical + 2 documented benign normalizations); 11/11 negative controls; manifest hashes; exact band identities and witnesses; OCR/TeX/Lean text locators and complete Lean `βB` inventory; 36-node DAG certificate; certified `e^20`/`ln10`/`D_N`/ratio intervals.
- **`PROVED-CONDITIONAL` (inherited, unchanged):** UV-stability transfer, step-invariance closure, and the conditional existence/UV-OS chain on the named source readings and open inputs.
- **`COUNTEREXAMPLE`:** report refutation witness `(31,51/2,29)`; negative-increment last-window trajectory; model-class separators (anisotropic Gaussian, `C_m`, massless scalar, `(0.1)` two-point family).
- **`OPEN`:** actual 4D SU(2) Wilson existence and mass gap, `(I1)`, `(I2)`, `E`, human page-image audit, Lean build replay, external formal packages, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
