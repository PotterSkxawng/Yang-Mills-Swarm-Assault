# earlier report REPORT - Certified Computation Auditor 2: independent audit of C06-C10 coherence/Gram/fibre/SDPI/polymer/spin-network computations

## Integrator card

- **Role:** earlier report - Certified Computation Auditor 2 (support lane; Campaign C21 cross-campaign audit).
- **Exact claims / labels:**
  1. **Audit verdict - PASS with errata (exact finite algebra / interval replay):** 21 sibling C06-C10 scripts were rerun as-is at snapshot and 104 independent clean-room exact checks (`audit.py`: `SUMMARY: 104 PASS, 0 FAIL`) re-derive every audited load-bearing constant from the definitions printed in the source reports. Of the 21 replays, 16 match their stored logs byte-for-byte (exit 0), 2 exit 0 but have **stale logs** (current script passes strictly more checks than the stored log), 1 is the C06 Chief certificate (exit 0, 0 FAIL), and 2 unfinished slots exit 1 with failing harnesses (no report, not accepted).
  2. **Constants independently confirmed (all exact/rational or interval-bracketed):**
     - C06 fibre margin (earlier report): `rho = ||(P_R D^{-1}P_R)|_R||`, `kappa = rho*s` sharp; `rho <= alpha_D` with equality iff `R` meets the bottom eigenspace; non-scalar upper-equality witness `A=1, D=diag(1,2), C=(1/2,0)` gives `alpha_D=1, kappa=1/4, alpha_SDPI=4/3`; coupled-mode family `D=diag(1,1/100), C=(1/2,0)` gives `alpha_D=100, W=1, rho=1, kappa=1/4`; sharp Schur ceiling `sup alpha_SDPI = a0/(1-q)`, `q=a0 K_W/n'^2`, attained (`a0=2,K_W=1,n'^2=4,c0=2: alpha_SDPI=4`) for `q<1` and unbounded for `q>=1` (exact rational witnesses `alpha_SDPI=100, 19602` under `alpha_D<=2, W<=4, 0<=T<=2I`); `kappa=rho*s` exact on 240 rank-one rational test blocks.
     - C07 finite-horizon `n^{-2}` optimizer (earlier report): `K_1^{(1,2)}=4`; `K_1^{(2,2)}=4(\sqrt{73}-5)/6=2.36266916...`; certified brackets `K_1^{(k,2)}`, `k=2..10`, strictly decreasing to `K_1^{**}\in(2.083448862,2.083448864)`; exact rates `Phi_1=3/10`, `Phi_2=9/34`, `Phi_inf\in(0.253902435,0.253902436)`; calibration `K_1=1/16`: `n_0=2: Phi_1=63/130, Phi_2=3213/6682`; `n_0=4: Phi_1=255/514, Phi_2=52173/105370`; counterexample `K_1=11/5,k=2`: `q_2(1)=2684/2821<1`, `Phi_2(1)=621/5642 > Phi_2(1.032)`, infinite optimizer `m_inf\in(1.033,1.034)`; gap bracket `m_*^{Cor102}\in(5.19687460e-4,5.19687488e-4)` at `k=1,ell=2`.
     - C07 arbitrary-`varpi_0` optimizer + DAG (earlier report): `p=1` infinite root `m_root\in(1.400063625,1.400063626)`; universal rate `0.06324573184 < Phi < 0.06324573190` (clean-room bracket `(0.06324573184546,0.06324573189816)`); `varpi_0*=1/(1+m_root)` true enclosure `(0.41665562077895,0.41665562095255)`; `h=1` exact law `varpi_0(1-varpi_0)/(2-varpi_0)` rates `1/6, 3/28, 99/580` and universal `3-2\sqrt2\in(0.171572875,0.171572876)`; `h=2` root bracket `(1.05454,1.05455)`, true `varpi_0*` enclosure `(0.48672458689251,0.48672695591227)`; removed-edge witness `n=21/20, K_1=11/10`: `n-K_1=-1/20<0`, `C_B^{**}=661`; 18-node DAG acyclic, rank-increasing, unique sink `TARGET_4D_SU2`, every consumer has an open-leaf ancestor, open leaves form an antichain, no edge produces an open leaf.
     - C08 D8 operator-norm erratum + zero-coupling margin (earlier report, earlier report): exact `R_g` on `D8^{n'}` for `n'=2,4`: all single chain modes have norm² `1/2^{n'+1}` (`1/8`, `1/32`) while the coherent normalized sum over the `2^{n'-1}` modes with fixed outer indices reaches quotient `Lambda^2=1/4` (`Lambda=c_2/d=1/2`, ratio `2^{n-1}=2,8`); `rho_1=1/16`, `rho_8\approx0.369891>1/8`, `rho_12\approx0.485677>rho_8`, so `m^2 Lambda^2 rho_8 > m^2 beta_4^2 = 1/512`; corrected rates `63/64` (`SU(2)` fund `m=1/4`), `15/16` (boundary limit), `323/324` (adjoint `m=1/6`), `15/16` (`U(1)` cos), `3/4` (sign), discrepancy `127/128-15/16=7/128`; exact anchor enumeration in `Z_L^4`, `n=2,3,4`: actual `n^3(n+2)`, four-corner overcount `(n+1)^2n^2`, difference `n^2`, quotients `1+2/n` vs `(1+1/n)^2`.
     - C09 seam-link algebra (earlier report): pairing tensors `A,B,C,D` on `(C^2)^{\otimes4}` have exact rank 4 over `Q`; exact 6j `{1/2 1/2 1; 1/2 3/2 1} = -1/3`; `nadm` closed formula matches brute-force matching counts; `L(2r,r,r)=2^{2r}/(2r+1)`, `L(2r,j,j)=0` (`j<r`); minors `R=1..4` are strictly upper triangular with `det = \prod 2^{2r}/(2r+1) \ne 0` and all entries have even sheet count, certifying infinite flattening rank over `Q`; `L(2^r)` sequence `4/3, 8/3, 8, 1088/45, 4832/63` (`r=2..6`).
     - C10 closed spin-network supports (earlier report): independent degree-2 SU(2) spin-network evaluator self-tests cube `+1/16`, `2x2x2` block `+1/4194304`; `S24` (24 faces = mod-2 boundary of the six 3D cubes) has `F=24,E=48,V=25,\chi=1`, boundary 0, all links degree 2, nonorientable, vertex-manifold single cycle at every vertex, `C=sum_v c_v=25`, span `(3,2,2,3)`, clean-room amplitude `-1/8388608 = -2^{-23} = -2^{C-E}`, invariant under translation/face reversal, and corruption (deleting one face) opens the boundary; the two flagged area-32 supports have `F=32,V=32,E=63,\chi=1`, boundary 0, link degrees `{2:62, 4:1}`, connected via all links and via degree-2 links alone, nonorientable, span `<=4`, stored amplitude `-1/2147483648`; all four area-30 supports are edge+vertex-manifold nonorientable closed with clean-room amplitude `-2^{-29}`.
  3. **Errata and watch items filed (5):** see §4 - E-earlier report/02 stale logs (earlier report, earlier report), E-earlier report confirmed C07 X0-E1 decimal-truncation erratum (earlier report `varpi_0*` upper bounds), E-earlier report/05 snapshot harness failures (earlier report, earlier report, unfinished/no report). None changes a load-bearing mathematical conclusion; the two stale logs require regeneration and the two unfinished harnesses must not be cited.
- **Scope:** finite-dimensional block algebra, finite-horizon scalar products, finite-group/finite-lattice testbeds, exact integer/rational spin-network evaluations, and exact combinatorial enumeration. Every audited source labels its actual 4D SU(2) Wilson targets `OPEN`; this audit promotes nothing and establishes no continuum, mass-gap, or Clay claim.
- **Files:** `CLAIM.md`, `REPORT.md`, `audit.py`, `audit.log` (`SUMMARY: 104 PASS, 0 FAIL`), `replay_summary.tsv`, `replay/*.out` (captured stdout/exit status of each rerun).
- **One-line public summary:** Independent clean-room replay and re-derivation of the strongest C06-C10 computations confirms 18 landed computation scripts and 104 exact checks, with two stale-log errata, one confirmed decimal-truncation erratum, and two unfinished-slot harness failures flagged.
- **Opening exploited:** the landed C06-C10 coherence/Gram/fibre/SDPI/polymer/spin-network computations - earlier report (`rho`/Schur ceiling), earlier report (finite-horizon `n^{-2}` optimizer), earlier report (arbitrary-`varpi_0` optimizer + DAG), earlier report/earlier report (D8 coherent norm + zero-coupling `1+2/n`), earlier report (seam-link infinite flattening rank), earlier report (`S24` `-2^{-23}` and `-2^{-31}`/`-2^{-29}` supports).
- **Ledger item moved:** `C21-L4` (attack coherence/fibre/SDPI lemmas with finite-group, Gaussian, character testbeds) and `C21-L3` (constants/quantifiers/scope audit) move from `OPEN` to **AUDITED SNAPSHOT: clean-room PASS (104/0) + 5 errata/watch items**, supplying the pass/fail table for report live ledger `G6-G10`. Supporting: C06-L3, C07-L2/L3/L4, C08-L1/L2, C09-L4, C10-L4/L7 retain their source labels (all model/finite classes; actual-Wilson targets `OPEN`).

---

## 0. Opening -> result -> ledger status change

**Opening.** C06-C10 landed exact-rational and interval computations for the fibre/Schur, SDPI/product-optimizer, D8 coherent-norm, strong-coupling seam-link, and spin-network sign sectors. Independent audit was needed before downstream bridge/consumer lanes cite their constants.

**Result.** (i) 21 replayed sibling scripts - 19 exit 0 with all checks passing (16 byte-identical logs, 2 stale-but-passing logs, 1 Chief certificate), 2 failing unfinished harnesses - and 104 clean-room derivations above; (ii) 5 errata/watch items in §4; (iii) two failed unfinished harnesses flagged so they cannot be cited as certified.

**Ledger status change.** `C21-L4`/`C21-L3`: `OPEN -> AUDITED SNAPSHOT (PASS with errata; audit.py 104 PASS/0 FAIL)`. No C06-C10 mathematical label is upgraded: the audited claims remain finite/model/testbed results and all actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 1. Method

1. **As-is replay.** Each listed sibling script was run unmodified with `python3 <script>` from `yang-mills/`; stdout+exit status captured under `the working archive report/replay/report-<slot>.out` and compared byte-for-byte with the sibling's stored log (`diff`). Results in `replay_summary.tsv`.
2. **Clean-room re-derivation.** `the working archive report/audit.py` uses only the Python standard library and does **not** import sibling code or read sibling `.py` files. Every constant is recomputed from the definitions printed in the reports (exact `Fraction`/integer arithmetic; rigorous rational series tails for `exp` and geometric tails for infinite sums; exact principal-minor/PSD tests; exact rank by Gaussian elimination; exact matching-count dynamic programming; exact Racah 6j; independent 2-index Haar-integral spin-network evaluator). Input face lists are read as data from the seed JSON (`the working archive report/min_neg.json`, `the working archive report/closed_pair_amps.json`, `the working archive report/closed_negative_supports.json`), never sibling code.
3. **Scope discipline.** No audited result is promoted to actual 4D SU(2) Wilson; toy/finite-model/conditional labels are carried through unchanged.

---

## 2. Replay pass/fail table

Full machine-readable table: `replay_summary.tsv`. Summary:

| Slot | Campaign / item | Script | Stored log | Replay | Verdict |
|---|---|---|---|---|---|
| earlier report | C06-L3 fibre margin/Schur | `checks.py` | 70 PASS / 0 FAIL | 70 / 0, identical | **PASS** |
| earlier report | C07-L3/L2 finite-horizon `n^{-2}` | `checks.py` | 126 PASS / 0 FAIL | 126 / 0, identical | **PASS** |
| earlier report | C07-L4 DAG + arbitrary `varpi_0` | `checks.py` | 73 PASS / 0 FAIL | 73 / 0, identical | **PASS** |
| earlier report | C08-L2 D8 coherent-norm erratum | `checks.py` | 55 PASS / 0 FAIL | 55 / 0, identical | **PASS** |
| earlier report | C08-L2 zero-coupling `1+2/n` | `checks.py` | 175 PASS / **1 FAIL** (exit 1) | **176 PASS / 0 FAIL**, exit 0 | **ERRATUM: stale log** |
| earlier report | C10-L4 spin-network supports | `checks.py` | 42 PASS / 0 FAIL | 42 / 0, identical | **PASS** |
| earlier report | C07 Chief recheck | `checks.py` | 109 PASS / 0 FAIL | 109 / 0, identical | **PASS** |
| earlier report | C07-L3 `n^{-2}` branch | `checks.py` | 115 PASS / 0 FAIL | 115 / 0, identical | **PASS** |
| earlier report | C07 X1 audit | `checks.py` | 117 PASS / 0 FAIL | 117 / 0, identical | **PASS** |
| earlier report | C08-L6 UV-wing barrier | `checks.py` | 105 PASS / 0 FAIL | 105 / 0, identical (87 s) | **PASS** |
| earlier report | C08-L1 small-coupling H2 | `checks.py` | 247 PASS / 0 FAIL | 247 / 0, identical | **PASS** |
| earlier report | C08-L2 Z2 Wilson cert | `z2_wilson_cert.py` | 81 PASS / 0 FAIL | 81 / 0, identical (190 s) | **PASS** |
| earlier report | C08 X1 four-block | `checks.py` | 105 PASS / 0 FAIL | 105 / 0, identical | **PASS** |
| earlier report | C08 X2 referee | `referee.py` | 90 PASS / 0 FAIL | **94 PASS / 0 FAIL** | **ERRATUM: stale log** |
| earlier report | C09-L4 seam-link rank | `checks.py` | 31 PASS / 0 FAIL | 31 / 0, identical | **PASS** |
| earlier report | C09 X2 referee | `replicate_core.py` | 50 PASS / 0 FAIL | 50 / 0, identical | **PASS** |
| earlier report | C10-L1 CF_SN | `checks.py` | 94 PASS / 0 FAIL | 94 / 0, identical | **PASS** |
| earlier report | C10-L2 RG/terminal landing | `checks.py` | 106 PASS / 0 FAIL | 106 / 0, identical | **PASS** |
| earlier report | C06 Chief recheck | `checks.py` | PASS=187 FAIL=0 | exit 0, 0 FAIL | **PASS** |
| earlier report | C06 E3 (no report) | `checks.py` | FAIL A4; FAIL B1; IndexError | identical failure, exit 1 | **WATCH: harness fails** |
| earlier report | C06 X2 (no report) | `checks.py` | NameError `R_A` L363 | identical failure, exit 1 | **WATCH: harness fails** |

---

## 3. Clean-room audit (`audit.py`: 104 PASS / 0 FAIL)

Log: `audit.log`. Section map:

- **A (C06/earlier report), 13 checks (log lines 1-13):** exact PSD/top-bound on witness blocks; `rho`, `kappa`, `alpha_D`, `alpha_SDPI`, Schur ceiling attainment and unboundedness witnesses; 240-block exact grid for `kappa=rho*s` and `rho<=alpha_D` equality criterion.
- **B (C07/earlier report), 28 checks (lines 14-41):** `k=2` polynomial identity and root bracket; independent 48-step bisection for `c_k`, `k=3..10`; reported decimal brackets contain exact roots; `K_1^{**}` bracket; exact `Phi_k` and `Phi_1/Phi_2`; `K_1=1/16` calibrations; `K_1=11/5` counterexample; gap bracket.
- **C (C07/earlier report), 23 checks (lines 42-64):** independent `q_inf` sign brackets with geometric tail; rigorous `Gamma_inf` bounds via `exp_upper`; universal-rate bracket; `h=1` exact law and `h=2` bracket; removed-edge witness; 18-node DAG rank/Kahn/sink/reachability/open-ancestor/antichain checks.
- **D (C08/earlier report + earlier report), 19 checks (lines 65-83):** D8 representation, character moments, exact `R_g` on `n'=2,4` (single-mode vs coherent norms), `rho_K` sign/D8 exact combinatorics, corrected rate arithmetic, exact 4D anchor enumeration for `n=2,3,4`.
- **E (C09/earlier report), 9 checks (lines 84-92):** rank-4 tensors over `Q`, exact Racah 6j `-1/3`, matching-count DP validation, triangular minors with nonzero determinants, `L(2^r)` sequence.
- **F (C10/earlier report), 17 checks (lines 93-110):** evaluator self-tests; S24 provenance/topology/amplitude/invariance/corruption; area-32 topology/connectivity/census-string; area-30 four-support certification with independent amplitudes.

---

## 4. Errata and watch flags

- **E-earlier report (earlier report, C08-L2 - stale log).** Stored `the working archive report/checks.log` ends `FAIL C n=2 old 9/4 new 2 diff 1/4` and `SUMMARY: 175 PASS, 1 FAIL / exit 1`. Replaying the current `checks.py` gives `176 PASS, 0 FAIL, exit 0` (the check now passes; `diff` shows only lines 153, 186-187 changed). The report's own expectation is `SUMMARY: N PASS, 0 FAIL`. **Fix:** regenerate `checks.log` from the current script. Mathematical claim unaffected: `1+2/n` vs `(1+1/n)^2` and `n^3(n+2)` anchor count independently confirmed for `n=2,3,4` (`audit.log` D5).
- **E-earlier report (earlier report, C08 referee - stale log).** Stored `referee.log` ends `SUMMARY: 90 PASS, 0 FAIL`; current `referee.py` ends `SUMMARY: 94 PASS, 0 FAIL` (adds Section 5, earlier report layered Z2 thin-rectangle cube audit). **Fix:** regenerate `referee.log`.
- **E-earlier report (earlier report, C07-L4 - confirms recorded X0-E1, decimal truncation).** The printed upper bounds `varpi_0* < 0.4166556209` and (h=2) `< 0.4867269559` are not true enclosures: from the certified `m_root` brackets, `1/(1+m_root)` lies in `(0.41665562077895, 0.41665562095255)` and `(0.48672458689251, 0.48672695591227)` respectively, so true values exceed the printed upper bounds by up to ~`5.3e-11` and ~`1.2e-11`. Non-load-bearing (saturation `varpi_0* < 1/2` and all rates stand; C07 ledger already records X0-E1); replace with the exact enclosures above in any public restatement.
- **E-earlier report (earlier report, C06 E3 - failing harness, no report).** At snapshot `checks.py` exits 1 with `FAIL A4 S2 n'=8,c0=64 ...`, `FAIL B1 exhaustive rational grid (289 admissible 2-channel blocks): ... [('iff mismatch','1/2','1/2','0','1/4'), ...]`, then `IndexError` at line 505; stored `checks.log` matches byte-for-byte. Not a certified computation; do not cite until repaired and re-logged.
- **E-earlier report (earlier report, C06 X2 - failing harness, no report).** At snapshot `checks.py` passes A1-B3 then raises `NameError: name 'R_A' is not defined` at line 363; stored `checks.log` matches. Not a certified replication; repair and re-log before acceptance.

**Snapshot watch list (no accepted REPORT at audit snapshot; non-clean stored logs observed during the same scan - not counted as passed):** earlier report (`ZeroDivisionError` in `probe3.log`), earlier report (`IndexError`), earlier report (80 PASS / 9 FAIL), earlier report (`TypeError`), earlier report (89 PASS / 1 FAIL), earlier report (67 PASS / 4 FAIL), earlier report (107 PASS / 4 FAIL, 420 s), earlier report (63 PASS / 2 FAIL), earlier report (`OSError: No space left on device` during rerun). Recommend each owner regenerate a clean log before any acceptance or citation.

---

## 5. Scope and handoff

- **What downstream lanes may cite:** the exact constants and PASS verdicts in §2-§3 for the listed scripts, within their stated finite/model/testbed scope; no actual 4D SU(2) Wilson estimate, continuum mass gap, or Clay statement is proved or strengthened by this audit.
- **What must be corrected before citation:** stale logs earlier report and earlier report (contents already pass), decimal enclosures of earlier report `varpi_0*` (use the exact enclosures in E-earlier report), and the unfinished failing harnesses earlier report/earlier report.
- **Consumer:** C21 Chief earlier report (`C21-L3/L4`), C06-C10 Chiefs earlier report/121/141/161/181 and red-team lanes, report live ledger `G6-G10`, integrator preflight.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
