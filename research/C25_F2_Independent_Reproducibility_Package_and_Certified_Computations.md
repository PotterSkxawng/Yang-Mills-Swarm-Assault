# earlier report - Campaign C25 F2: Independent Reproducibility Package and Certified Computations

**Slot:** earlier report (Campaign C25, Formalization/Reproducibility 2). **Files (in this slot only):** `REPORT.md`; `reproduce_c25.py` -> `reproduce_c25.log` (**60 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no file reads, ~3.7 s); `build_manifest.py` -> `manifest.json` + isolated `replays/report-XXX/replay.log`; working exploration scripts `coh_engine.py`, `abstract_test.py`, `test_finite_rg.py`, `test_torus.py`, `test_cutoff.py`, `test_z2n.py` (kept for audit traceability, not campaign claims).

**Labels (stated once):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every result below is an exact model-class/finite-volume/formal-series/interval statement. **No actual 4D SU(2) Wilson existence, uniqueness, or mass-gap theorem is claimed; Clay remains OPEN.**

---

## 0. Deliverable

A clean, self-contained, independently coded rerun of Campaign C25's key exact computations/checks, with:
1. **`reproduce_c25.py`** - re-derives every load-bearing C25 computation from definitions (does **not** import any other slot's code). Output `reproduce_c25.log`: **60 PASS / 0 FAIL**.
2. **`manifest.json`** - runnable manifest with SHA-256 hashes, exact dependencies (Python 3 stdlib only), C25 slot/file snapshot, reported-vs-replayed checks, and explicit missing-artifact/non-stdlib/stale-claim flags.
3. **Isolated replays** (`replays/report-XXX/`) of 14 landed C25 claim scripts: 13 reproduce their reported summaries (`141`, `12701`, `30`, `24`, `84`, `ALL ASSERTIONS PASSED`, `10`, `1679`, `ALL CHECKS PASSED`, `26`, `52`, `841`, `34` PASS; 0 FAIL; one earlier report summary fixed as 10 PASS); earlier report's cited `checks.py` is missing (flagged).
4. **Two new/extended certified computations**: (i) 2D SU(2) exact-RG non-closure series extended to order `x^24` plus new rigorous **finite-coupling** rational-interval non-Wilson certificates at `x=1/2` and `x=1`; (ii) independent audit of the product-Gaussian `C=1` pair-certificate proof, resolving the stale `C_* OPEN` statements in C25 scout/pre-repair reports.

Run:
```
python3 reproduce_c25.py          # 60 PASS / 0 FAIL, no file reads
python3 build_manifest.py         # writes manifest.json and replays/
```
Exact dependencies: Python 3 standard library (`fractions`, `decimal`, `math`, `itertools`, `random`, `time`, plus `ast/hashlib/json/os/shutil/subprocess/platform` only in the manifest/replay builder). No network, no third-party packages, no unlicensed code/data copied.

---

## 1. Independent verification results (`reproduce_c25.py`, 60 PASS / 0 FAIL)

### 1.1 Transfer-matrix / moment bootstrap no-go (`PROVED` abstract class; `COUNTEREXAMPLE` to trace-only inference)
- **Thue-Morse PTE:** verified for `m=1..10` that `sum_{A_m} a^r = sum_{B_m} b^r` for `r<m` and first difference equals `(-1)^m m! 2^{m(m-1)/2}` (checked exact values `-1,4,-48,1536,...,127677049435953561600`).
- **Strictly positive rational 4x4 transfer matrices (independent construction):** using own rational Givens seeds (`398`, `238`), built `T_A=H_A D_A H_A^T`, `T_B=H_B D_B H_B^T` with `D_A=diag(0,3,5,6)`, `D_B=diag(1,2,4,7)`. Verified exact `H^T H=I`, symmetry, all 16 entries strictly positive, `Tr=14`, `Tr^2=70`, `Tr^3=368` vs `416`, gaps `log(6/5)` vs `log(7/4)`. Both PSD/entrywise-positive (Perron-Frobenius).
- **Finite-difference moment family:** for `K=2,3,4,5`, verified nonnegative rational weights `nu_i=binom(L,i)+1 (i>=1)`, `mu_i=nu_i+(-1)^i binom(L,i)` on `z_i=1-i/(2L)`, equal moments through `K`, first difference at `K+1` (`1/36, 3/512, 3/2500, 5/20736`), zero-energy atom `mu_0=1` vs positive gap `nu`; `K=2`: shared `m_1=7/10`, `m_2=91/180`, massless atom `1/10`.
- **All-K Vandermonde integer-multiplicity theorem:** independently reconstructed null-vector weights for `(K,M)=(2,12),(3,16),(4,20),(5,24)`: `[-36,80,-45,1]`, `[286,-924,1001,-364,1]`, `[-2380,10080,-16065,11424,-3060,1]`, `[20349,-106590,223839,-235620,124355,-26334,1]`; equal power sums through `K`, positive/negative weight totals equal, dimensions `d=82,1289,21506,368545`. First differing moment `K+1`.
- **Consequence:** finite trace moments + positivity alone cannot lower-bound a spectral gap; a rank/multiplicity or spectral-tail/analytic input is mandatory. This is an abstract transfer-operator no-go, not a Wilson statement.

### 1.2 Exact 2D SU(2) Wilson RG non-closure + finite-coupling certificate (`PROVED` model-class; 4D analog `OPEN`)
- Independent exact rational power series through **degree 24**: character coefficients `c_j(x)=(2j+1)I_{2j+1}(2x)/x`; fusion identity `sum_j c_j(x)^2 = c_0(2x)` verified through degree 24.
- Matching `j=1/2` forces `y(x)=x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + 6809x^14/1036800 - 61393x^16/16329600 + 136054127x^18/62705664000 - 868487369x^20/689762304000 + 84991977649x^22/115880067072000 - 879912047683x^24/2054237552640000 + O(x^26)`.
- Mismatches: `j=1`: `-x^4/24 + x^6/24 - 161x^8/5760 + 23x^10/1440 - 15343x^12/1814400 + 62623x^14/14515200 - ...`; `j=3/2`: `-x^6/72 + x^8/60 - 71x^10/5400 + ...`. Hence no Wilson-form effective action `A exp(y chi_{1/2}(V))` can represent exact two-plaquette decimation near `x=0`.
- **New finite-coupling rigorous certificates** (exact Fraction intervals via positive Bessel series + rational geometric tail, monotone ratio `q(y)=2I_2(2y)/I_1(2y)` verified with interval derivative):
  - At `x=1/2`: target ratio fixes `y in [0.11564294573789655, 0.11564294573789655]` (width `<1e-25`), and exact interval `r_3(x)^2/3 - r_3(y) in [-0.002048543, -0.002048543]` (strictly negative, `r_n=c_n/c_0`).
  - At `x=1`: `y in [0.3843236738791061, 0.3843236738791061]`, difference `[-0.017565249, -0.017565249]` (strictly negative).
  This upgrades the formal-neighborhood theorem to explicit certified non-Wilson points `x=1/2, 1` for the 2D decimation map.

### 1.3 Loop-moment counterexample and single-plaquette heat-bath gap (`COUNTEREXAMPLE` / `PROVED`)
- Verified Haar moments `m_{2k}=Catalan(k)` (`1,1,2,5,14,42,132`) and positive atomic measure `nu` with `m_{2k}=(1/5)3^k+(4/5)(1/2)^k`; Chebyshev loops `W_n=2T_n(t/2)`: `W_1..W_5` equal Haar `(0,-1,0,0,0)` and `W_6(nu)-W_6(Haar)=1/2` (`0` vs `1/2`). Finite loop moments do not determine the next loop.
- Independent rational Bessel intervals for central heat-bath `gap(x)=1-I_2(2x)/I_1(2x)`: `gap(1) in [0.566872573277688, 0.566872573277688]` (width `5.8e-81`), `gap(1/2) in [0.759806276129910, 0.759806276129910]` (width `3.4e-82`); `I_2>I_3` certified at both points, so the spectral gap is exactly the spin-1/2 block eigenvalue.

### 1.4 `2^4` SU(2) Wilson torus wrapping census and Bessel/character wall (`PROVED` finite-volume)
- Independent GF(2) boundary matrix on `2^4` (96 faces, 64 positive links): rank `45`, kernel dimension `51`.
- Independent meet-in-the-middle exhaustive census: closed face-weights `wt2..wt6 = (0,0,24,0,64)`. All `24` weight-4 chains are the coordinate 2-tori; all `64` weight-6 chains have every support-link degree `2`; exactly `8` are unit 3-cube boundaries and `56` are non-cube wrapping surfaces.
- Exact `c_1=1+β^2/8+β^4/192+...`, `c_2=β/4+β^3/48+...`, giving `log Z_{2^4}=96 log c_1+24(c_2/c_1)^4+O(β^6)=12β^2-(5/32)β^4+O(β^6)`, wrapping defect `+(3/32)β^4+O(β^6)`, plaquette difference `+(1/256)β^3+O(β^5)`.
- Independent interval sums: `Z_{2,1}(1)=1.452215950707...`, `Z_{2,2}(1)=1.637747939127...`, `Z_{2,3}(1)=3.011671977155...`, `Z_{2,4}(1)=7.099235407959...` (widths `6e-17`, `1.5e-40`, `6.1e-40`, `2.6e-39`).
- Cutoff table `K(10^-3,10^-6,10^-12)`: `(4,7,11)` at `β=1`, `(6,9,15)` at `β=11/5`, `(8,13,20)` at `β=5`, `(12,17,26)` at `β=10`. All exact matches to the finite-volume report.

### 1.5 Single-plaquette Wilson tensor Schmidt obstruction (`PROVED` + certified intervals)
- Independent interval computation at `β=11/5`: singular values `s_n=(2/β)I_n(β)` with multiplicity `n^2` (`n=1,2,...`) strictly decrease; block-tail upper bound `≤1.1e-42`.
- Exact rational rank thresholds: any flattening of rank `D≤77` has `L^2` error `>10^-2`; `D≤135` has error `>10^-3`; `D≤201` has error `>10^-4`. Exact flattening rank is infinite (`I_n(β)>0` all `n`). Local single-plaquette obstruction, not a 4D gap statement.

### 1.6 Product-Gaussian `C=1` repair audit (`PROVED` testbed theorem; actual Wilson `OPEN`)
- Independently verified the key algebra of the pair certificate: exact identity `c((1+y)/(c+x)+(1+x)/(c+y))-2 = [(x-y)^2+(c-1)(c(x+y)+x^2+y^2)]/[(c+x)(c+y)] >= 0` on exact grid `1<=c<=6`, `0<=x,y<=7`.
- Verified pair certificate `C_{ij}>=2K_{ij}` in exact Fractions for supports/degrees `(2,(1,1)),(2,(2,1)),(2,(2,2)),(3,(1,1,1)),(3,(2,1,2))` (minimum margin `31/1536`).
- Verified exact main quadratic inequality `u^T K u <= sum_i u_i d_i` on 900 random feasible rational samples (`k=2` two degree pairs, `k=3`; all pass).
- **Adjudication:** the earlier report pair-certificate proof of the product-Gaussian all-chaos bound `R_coh(g)<=n'^3` (`C=1`) is valid; the earlier cross-`A` orthogonality step was false (`<W_{e,+},W_{ef,++}>=1/8`) but is correctly replaced. Statements in the C25 scout report (and pre-repair C10 reports) that `C_*` is still `OPEN in [1,2]` are **stale** at this snapshot; earlier report's adjudication is confirmed. Actual 4D SU(2) Wilson coherence remains `OPEN`.

### 1.7 Constants and K=2/K=3 certificates (`PROVED` exact checks)
- `c=1/8192`, exact rational `delta=e^c-1` bounds, 80-digit `L=log(1/delta)=9.0108523115021573060907973896759175739147...`, `M_inf=1-e^{-2c}<1/4096`, and exact rational test `delta*(449+120*sqrt(14))<1` proving `G(1/450)<L`.
- K=2 rank-3 certificate: spectrum `A` roots of `t^2-(3/2)t+21/40 < 24/25` (gap `>1/25`); spectrum `A'` with `c0=1/100` rank 3 same moments; spectrum `B_{1/10000}` gap `1/10000`, all same `(m_1,m_2)=(3/2,6/5)`. K=3 PTE pair `{1,5,8,12}/13` vs `{2,3,10,11}/13` equal traces through 3, gaps `1/13` vs `2/13`.

---

## 2. Manifest, replays, dependency audit, and flags

- **`manifest.json`** records: Python version, stdlib-only dependency declaration, SHA-256 of every artifact/log/manifest entry, 17-slot C25 snapshot (report presence/size/hash, file lists, AST import audit, log summaries), 6 isolated replay results, and flags.
- **Replays:** 14 landed C25 claim scripts were isolated and rerun. **13 match their reported summaries** (rc=0, 0 FAIL):

| Slot | Script | Replayed summary | Time |
|---|---|---|---:|
| earlier report | `certify.py` | `SUMMARY PASS=141 FAIL=0` | 0.21 s |
| earlier report | `checks.py` | `TOTAL PASS=12701 FAIL=0` | 1.14 s |
| earlier report | `certify.py` | `SUMMARY: PASS=30 FAIL=0` | 4.67 s |
| earlier report | `checks.py` | `TOTAL PASS=24 FAIL=0` | 0.18 s |
| earlier report | `checks.py` | `TOTAL PASS=84 FAIL=0` | 0.32 s |
| earlier report | `ym_cert.py` | `ALL ASSERTIONS PASSED` | 0.47 s |
| earlier report | `checks.py` | `SUMMARY PASS=10 FAIL=0` | 0.11 s |
| earlier report | `checks.py` | `TOTAL PASS=1679 FAIL=0` | 7.02 s |
| earlier report | `checks.py` | `ALL CHECKS PASSED` | 0.92 s |
| earlier report | `checks.py` | `SUMMARY PASS=26 FAIL=0` | 0.19 s |
| earlier report | `checks.py` | `SUMMARY: 52 PASS, 0 FAIL` | 0.06 s |
| earlier report | `checks.py` | `TOTAL PASS=841 FAIL=0` | 0.12 s |
| earlier report | `checks.py` | `SUMMARY: 34 PASS, 0 FAIL` | 0.07 s |

- **Missing artifact catch:** earlier report's report cites `checks.py` (and `checks.log` ends `SUMMARY PASS=77 FAIL=0`) but **no `checks.py` file exists in its slot at snapshot**, so that check cannot be independently replayed; flagged in `manifest.json`. All other reported verification scripts are present and replay cleanly.
- **Non-stdlib / cross-slot flags:** all claimed C25 verification scripts except the missing earlier report `checks.py` use Python 3 stdlib only. Scratch file `earlier report/hello.py` imports `numpy`/`scipy` (not a campaign verification script); `earlier report/coh_probe.py` is exploratory and imports local modules `coh_monomial`/`coh_search` from another C25 slot (not a stdlib package); neither enters a campaign theorem. earlier report's exploratory `probe_weights.log` contains FAIL lines; it is not a claimed certificate.
- **Snapshot coverage:** at final manifest snapshot, 15 of 17 C25 slots have `REPORT.md` (all except absent `earlier report` and WIP `earlier report`, which has working files only); all 14 landed report verifier scripts were replayed, with the single earlier report missing-script flag above. `manifest.json` records every file hash, AST import audit, log summary, and flag.
- **Minor reproducibility notes:** earlier report `certify.py` asserts gap-bracket width `<1e-8` internally while its report prints `<2e-70`; independent exact recomputation confirms actual widths `1.35e-70` (`x=1`) and `2.26e-89` (`x=1/2`), so the printed claim is true. earlier report `checks.py` prints only final summary lines (`1679 PASS`) and reproduces exactly.
- **Cross-report adjudication:** earlier report §4 and pre-repair C10 reports are stale on product-Gaussian `C_*`; use the earlier report repair (`C=1`, `PROVED` testbed; independently audited here) plus earlier report and the late-arriving earlier report/earlier report coherence repairs, which also report `C=1` (84 and 77 PASS respectively) and are recorded/replayed in the manifest.

---

## 3. Exact status and OPEN items

- C25 exact theorems/obstructions reproduced independently: transfer-matrix moment no-go (`PROVED`/`COUNTEREXAMPLE`, abstract class), 2D SU(2) RG non-closure (`PROVED` model-class; new finite `x=1/2,1` certificates), loop-moment counterexample (`COUNTEREXAMPLE` single plaquette), heat-bath gap (`PROVED` + intervals), `2^4` wrapping census/Bessel intervals (`PROVED` finite-volume), single-plaquette Schmidt obstruction (`PROVED` + rank bounds), product-Gaussian `C=1` repair (`PROVED` testbed), one-box constants (`PROVED`).
- **Actual 4D SU(2) Wilson lattice gauge theory / Clay (existence, continuum uniqueness, mass gap) remains `OPEN`; no breakthrough claim is made.** All alternate-framework statements above are finite-volume/model-class no-go theorems, certified computations, or conditional interfaces; none closes actual Wilson `E/H1/H2/P`.
- External credit context unchanged from the public ledger; no external files/code copied. Internal credit: C25 reports earlier report/417/419/420/422/425 and the earlier report repair theorem; independent code and certificates here are original pure-stdlib reimplementations.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
