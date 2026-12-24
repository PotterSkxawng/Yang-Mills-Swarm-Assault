# report (F2 Formalization/Reproducibility 2) - Campaign C21 independent rerun package, certified clean-room checks, and artifact audit

**Slot:** report (F2) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W)`: fine/fibre witness or barrier · **Date:** 2026-12-23
**Public-safe package:** `REPORT.md`; extras `rerun.py`, `manifest.json`, `run_manifest.py`, `rerun.log`, `manifest_run.log` (via `--extra` to `research/repro/report/`).
**Labels:** `PROVED` (finite-dimensional theorem/exact arithmetic under displayed hypotheses), `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. The Gaussian barrier is a model-class theorem, **not** an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict

1. **Clean-room certified computation delivered (`PROVED` arithmetic; `rerun.py` → `rerun.log`, 45 PASS / 0 FAIL, exit 0).** Independent pure-stdlib reimplementation from the statements (not importing other slots) of Campaign C21's key computations:
   - UV-wing arithmetic/legality (`c_G`, slope, exact identity `δ_k=2+k·slope`, integer legality and 80-digit `ln` bound for even `k=12..80`).
   - Exact bivariate Gaussian resampling-Poincaré tests with **two independent Gaussian moment engines** (Hermite sum vs recursive Wick pairing); all 18 report test functions verified at `ρ=1/2, -1/2, 1/3, 0` (min ratios `1/2, 1/2, 2/3, 1` against `m/M=1/3,1/3,1/2,1`); report Wick identities (`Var(:X0X1:)=5/4`, one-site conditional variance `3/4`, `E₁=3/2`, ratio `6/5`); sharpness table `C=I_N+εuu^T` for `ε=1,3/2`, `N=4,16,64,256`; parity 4-state and degenerate-Gaussian boundary counterexamples; report E1/E2 errata; product Rademacher subset weights for `(d,L,n)=(1,6,2),(1,6,3),(2,4,2),(2,4,4)` (all `w≥1`, singleton `w=1`, exact sum identity).
   - **New exact finite-volume certificates of the all-chaos Gaussian barrier:** (i) 16-site 4D torus `L=2`, local covariance `C=I+(1/16)A(4D hypercube)` (`m=1/2, M=3/2`, certified by exact Fraction PSD checks), first-chaos operator certificate `diag(K)−(1/3)C ⪰ 0` with `K_xx=2520/2561`; (ii) 4-site 2D torus/cycle `C=I+(1/4)A(C4)` (`m=1/2, M=3/2`), exact 10-dimensional second Wiener-chaos certificate: cube projections are `H`-orthogonal idempotents and `Q_1−(1/3)I ⪰ 0` (exact Fraction PSD), with whole-torus `n=2` cube projection zero on second chaos.
   - **Exact PSD certificate on total-degree ≤D polynomial spaces** (`D=2,3,4`, dims `5,9,14`, mean-zero) at `ρ=1/2` and `ρ=0`: `Q−(m/M)G ⪰ 0` in exact Fraction arithmetic.

2. **Manifest rerun (`manifest.json` + `run_manifest.py` → `manifest_run.log`: ALL PASS, exit 0).** Final-snapshot reruns of all 14 C21 `checks.py` scripts (report,342,343,344,345,346,348,349,350,351,352,353,354,357): 13 numeric logs total **851 PASS / 0 FAIL**, plus report `ALL CHECKS PASSED`; byte-identical to their `checks.log` except report whose sole difference is the parenthesized runtime-seconds suffix. Our clean-room `rerun.py` is byte-identical to its canonical `rerun.log`; all pinned artifact SHA-256 hashes pass.

3. **F2 audit flags (important for public claims).**
   - **Concurrent revision/drift:** at initial observation report/checks.log self-reported `PASS=91 FAIL=11`, report/checks.log `PASS=152 FAIL=9`, and report/checks.py crashed with `OverflowError` after 6 PASS lines. All three were revised in place by their agents during this audit; final snapshots are clean (`102/0`, `160/0`, `88/0`). `manifest.json` pins the final hashes; stale logs/claims must not be cited.
   - **report/gauss_test.py floating-point artifact:** it prints apparent sub-bound eigenvalues (`0.0196` at `D=3`, `0.0066` at `D=4` at `ρ=1/2`, and earlier `-0.1035` in a prerevision report script at `ρ=0`). Exact Fraction PSD certificates in `rerun.py` §S1 prove `Q−(1/3)G ⪰ 0` on the same total-degree polynomial spaces (`D=2,3,4` at `ρ=1/2`; `D=2,3,4` at `ρ=0`), so these are numerical ill-conditioning artifacts (monomial Gram + float GS/Jacobi), **not** counterexamples to the Gaussian theorem.
   - **Missing/broken artifacts:** report has only exploration scripts (no `checks.py`/log or `REPORT.md`); report has only Lean probe files (no `REPORT.md`/checks); report, report, report, report have `checks.py`/log but no `REPORT.md` at snapshot; report/test.py is a `print("hello")` placeholder; report/explore.py, report/explore_gauss2.py (revised version) and similar explore scripts are non-certified float scratch; report/explore_gauss.py requires `numpy` and `scipy` (absent) and is not stdlib-runnable.
   - **No missing C21 dossier:** `campaigns/report/C21/DOSSIER.md` is present at final snapshot; all report..357 directories exist.

4. **Independent proof audit (`PROVED`).** The bounded-spectrum Gaussian all-chaos barrier `0<mI⪯C⪯MI ⇒ E_n(f)≥(m/M)Var(f)` for all `f∈L²` (report §1, report Thm (1)-(2), report Thm 2.1) has a complete finite-dimensional proof: (a) Schur complement `K_V=(A_{VV})^{-1}⪰mI` gives first-chaos `Q_n⪰(m/M)I` (equivalently `\bar P⪯λI`); (b) on chaos `d`, `P_x^{⊗d}⪯P_x⊗I^{⊗(d−1)}` gives `n^{-4}∑_x(I−P_x^{⊗d})⪰(m/M)I`; (c) chaos assembly yields the bound on all of `L²`. report's factor-average proof `I−Π^{⊗d}⪰(1/d)∑_j(I−Π_j)` is an equivalent route. No gap found; finite-volume instances independently certified in `rerun.py` §S2.

5. **Actual 4D SU(2) Wilson status unchanged:** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted Cor. 166/102/Theorem 64 plus `(GC*)`/`(CD-)`; Clay remains `OPEN`. Boundary counterexamples (parity 4-state, degenerate `m=0` Gaussian, non-Gaussian mixtures) are **abstract models only**, not Wilson counterexamples.

---

## 1. Package contents and exact dependencies

- `rerun.py` - clean-room independent certified checks, 45 PASS / 0 FAIL, pure stdlib (`fractions`, `decimal`, `math`, `sys`); deterministic, exact Fractions except labelled 80-digit Decimal arithmetic in §S0.
- `rerun.log` - canonical captured output (SHA-256 `b24e67bc841f0ca9a132162edbc5df2e1ae90ef367f9a3cd0c3130f9705dc4b2`).
- `manifest.json` - runnable manifest: exact commands, working dirs, expected exit codes/substrings, byte-comparison targets, SHA-256 pins, artifact audit snapshot.
- `run_manifest.py` - stdlib manifest runner (`hashlib`, `json`, `os`, `pathlib`, `subprocess`, `sys`); captures outputs under `the working archive`, executes all entries, verifies exit codes/substrings/byte comparisons/hashes, prints `MANIFEST RESULT: ALL PASS` (exit 0).
- `manifest_run.log` - recorded run of `run_manifest.py` at final snapshot.
- `REPORT.md` - this report.

**Reproduce from repo root:**
```sh
python3 -B the working archive > the working archive 2>&1; echo $?   # expect 0, 45 PASS
python3 -B the working archive                                      # expect exit 0, ALL PASS
```
No third-party packages are needed for the certified path. The only non-stdlib script in C21 is `the working archive` (requires `numpy`, `scipy`); it is flagged, not used.

---

## 2. Manifest rerun results at final snapshot

| Slot | Script | Status | Result |
|---|---|---|---|
| report | `checks.py` | VERIFIED byte-identical | 31 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED byte-identical | 26 PASS (ALL CHECKS PASSED) |
| report | `checks.py` | VERIFIED byte-identical | 63 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED byte-identical | 39 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED-REVISED byte-identical | 102 PASS / 0 FAIL (initial snapshot 91/11) |
| report | `checks.py` | VERIFIED byte-identical | 103 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED (timing line only differs) | ALL CHECKS PASSED |
| report | `checks.py` | VERIFIED-REVISED byte-identical | 160 PASS / 0 FAIL (initial snapshot 152/9) |
| report | `checks.py` | VERIFIED byte-identical | 36 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED byte-identical | 59 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED-REVISED byte-identical | 88 PASS / 0 FAIL (initial snapshot OverflowError after 6 PASS) |
| report | `checks.py` | VERIFIED byte-identical | 91 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED byte-identical | 40 PASS / 0 FAIL |
| report | `checks.py` | VERIFIED byte-identical | 13 PASS / 0 FAIL |
| report | `rerun.py` | CERTIFIED byte-identical | 45 PASS / 0 FAIL |

Exploratory entries reproduced in manifest: `report/gauss_test.py` (float artifact), `report/explore_gauss2.py` (revised float exploration), `report/explore_gauss.py` (expected `ModuleNotFoundError: numpy`), `report/test.py` (placeholder `hello`), `report/check_env.py` (probe reporting no `numpy`).

---

## 3. Independent replication verdicts on inherited constants

- UV-wing constants replicate exactly: `c_G=0.37151100668857182862...`, slope `0.61373228975024417975...`, `δ_k=2+k·slope` (to `<1e-60` at `k=12,20,40,80`), legality for even `k=12..80`, threshold ordering `1/9<1/8<9/56`, `14/(9/56)=784/9`.
- report quadratic identity replicates exactly (`Var(:X0X1:)=5/4`, one-site conditional variance `3/4`, `E_1=3/2`, ratio `6/5` at `ρ=1/2`).
- report E1 (`Var=1/3`, not `1`) and E2 repair (`d^{A+2}>2k^A` and `d+1≥bit_length(k^A d^B)` at `(A,B,k,d)=(10,20,12,46340)`) confirmed.
- Product-measure / Rademacher barrier `E_n≥Var`, `λ_n=1` confirmed exactly on 1D and 2D tori including all-subset sum identities.
- Gaussian barrier so-bound `m/M`: sharpness family exact ratios `N=4:4/7`, `16:16/31`, `64:64/127`, `256:256/511` (`ε=1`), approaching `1/2` from above, plus `ε=3/2` table approaching `2/5`.
- Boundary counterexamples confirmed: parity 4-state `C=I_3`, singleton fibres, `Var(X1)=1`, `E_1(X1)=0`; degenerate `ρ=1` Gaussian `Var(H2)=2`, `E_1=0`.

No new erratum found in the repaired final snapshots; flagged issues are stale/initial logs, missing reports, non-stdlib/placeholder scripts, and float-artifact exploratory outputs, all recorded in `manifest.json`.

---

## 4. Consumer bridge and remaining `OPEN` items

1. **Consumer use.** Any Gaussian comparison/surrogate with uniform covariance condition number `M_k/m_k` cannot witness `(GC*_1)` in any chaos or nonlinearity class; a Gaussian `(SVG-W)` route requires quantitatively divergent `M_k/m_k` (soft mode), consistent with massless free Maxwell (`m_k≍L_k^{-2}`). The two exact finite-volume certificates give reusable rational PSD templates for checking finite-volume Gaussian barriers or proposed counterexamples.
2. **Reproducibility consumer use.** The manifest is a drop-in CI gate: hash pins, runnable commands, byte comparisons, and explicit flagging of non-stdlib/placeholder/mutable artifacts. Integrators should rerun `run_manifest.py` before citing any C21 `checks.log`, because logs were revised during the wave.
3. **Open:** actual-Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`; non-Gaussian bounded-density/log-concave barrier beyond covariance; Wilson-specific ratio-witness question (report E4); completion of report/355 reports if required by dossier.

**Exact labels.** `rerun.py` finite arithmetic/PSD certificates and manifest reruns: `PROVED` (certified computation at pinned snapshot). Gaussian all-chaos barrier theorem: `PROVED` (finite-dimensional Gaussian `L²`). Boundary parity/degenerate-Gaussian models: `COUNTEREXAMPLE` (abstract models only). Missing-report/non-stdlib/float-artifact flags: `NUMERICAL`/audit flags. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` and Clay: `OPEN`. Full-range `(H2)_diag` no-go: `PROVED-CONDITIONAL` on quoted inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
