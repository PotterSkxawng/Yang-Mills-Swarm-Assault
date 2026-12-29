# Independent clean rerun of the accepted principal-box computation chain

## Integrator card

- **Exact claims / labels:**
  1. **Accepted report principal-box check chain clean rerun: 12/12 suites PASS (deterministic, pure stdlib; finite/algebraic/2D/abstract scope).** All twelve landed report C02 check scripts were rerun from fresh isolated directories with only their declared runtime inputs, a minimal environment and `PYTHONHASHSEED=0`. Eleven reproduce their committed logs byte-for-byte; one (fibre/OS and 2+1D Z2 certificate) reproduces byte-for-byte after one registered 7-byte wrapper line `EXIT=0` appended by its logger. All exit codes are 0 with empty stderr; observed PASS/FAIL counts match the claimed counts exactly: 33240/0, 122/0, 57/0, 43/0, 82/0, 1569/0, 35/0, 84413/0, 41/0, 109/0, 72/0, 34/0 (total 119817 PASS, 0 FAIL). Label: `PROVED` (exact deterministic rerun).
  2. **Independent clean-room reimplementation: 179/179 PASS.** A fresh script written from theorem/definition statements alone (no seed imports, no seed files present at run time) independently re-derives the load-bearing report values across nine groups: constants and consumer/margin-rate arithmetic (63 checks), 2D benchmark thresholds (8), exact floor arithmetic (25), weighted finite-measure counterexample (19), 8-dimensional cubic-symmetric reflection-positive circulant family (17), fibre/OS dimension ceilings plus the exact 32x32 2+1D Z2 transfer certificate (21), uniform C^m / Schatten barrier family (6), route errata and 2D floor factors (13), and the endpoint family at `a=3/4` (7). Label: `PROVED` (exact rational/Decimal/algebraic computations); `NUMERICAL` where explicitly noted.
  3. **Structural, artifact and control audits: PASS.** All three regenerated JSON artifacts and the written log are byte-identical to committed copies; the regenerated bridge DAG has 71 nodes, 25 hyperedges, valid endpoints and is acyclic; the consumer contract is version `C02-B2-v2` with 15 cards B2-01..B2-15 and 14 overclaims O1..O14 whose labels/scopes are all in the declared allow-lists. Five negative controls pass (tampered log rejected, perturbed constant rejected, missing runtime input detected, one-bit mutated dependency hash detected, clean-room script runs with no seed files present). Label: `PROVED`.
  4. **Minor non-blocking errata recorded (qualitative claims survive).** (a) The weighted-counterexample report's 12-digit quadrature values for `Q(0)`, `Q(0)/2`, `Q(2)`, `L_pm(2)` are low by `8.80e-6`, `4.40e-6`, `5.98e-7`, `2.99e-7` because its seed used an 8000-point uniform Simpson rule across integrand cusps; converged piecewise integration gives `Q(0)=0.636627804406`, `Q(0)/2=0.318313902203`, `Q(2)=0.070733780437`, `L_mu(2)=0.036440991241`, `L_nu(2)=0.034292789196`. The closed-form `H(2)=2.148202044953e-3`, positivity, mass `<1`, and limit separation are unchanged. Label: `NUMERICAL` errata (non-load-bearing). (b) The campaign dossier's E2 note says the committed consumer-contract checker log records 109 checks with 3 FAIL; the committed checker and log now reproduce cleanly at 109 PASS / 0 FAIL, so that dossier sentence is stale (the three earlier flagged content values are independently confirmed in the clean-room arithmetic and contract audit). Label: erratum, documentation only. (c) The fibre/OS certificate log carries the registered trailing `EXIT=0` wrapper line.
- **Scope:** reproducibility and certification of the finite, algebraic, 2D-testbed and abstract-spectrum computations in the principal-box chain. No new actual-Wilson theorem is claimed and no model/2D/abstract result is promoted to 4D SU(2) Wilson. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **OPEN**.
- **Constants verified independently:** `c=1/8192=2^-13=1.220703125e-4`; `delta=e^c-1=1.220777633837710765e-4`; `a*=log(1/delta)=9.010852311502157`; `log(3/delta)=10.109464600170`; `2/137=0.0145985401459854`; `C*=1708/25`; `C*D*=3416/3425`; `log(3425/3416)=0.002631195787865`; `1-e^{-2c}=2.44110825e-4`; pinning margins `p8=(32/63)^8/64=6.923017938763898e-5<c`, `p15=(32/63)^(15/2)/64=9.713835453504166e-5<c`; `Phi_*(c)=2.7942523523224949e-5`; `Phi_MAC(c)=2.3014909716850124e-4`; `x_*=0.002711571818314235`; `x_crit=9.5442790266e-4`; rates `R(c)=6.261158339362721`, `R(p15)=6.718645832520724`, `R(p8)=7.396678162178028`, `R(c/2)=7.648837960586485`, `R(c/4)=9.035825543381179`, `R(c/8)=10.42246666258728`, `R(c/16)=11.80893443948042`; sensitivity safe factor `1857`; `s*_Z2=2.1225989154221008`; `s*_SU2=2.1225989508054868`; threshold gap `3.53833860767e-8`; `s*_U1=3.1151243140623345`; 2D `X_cont(1)` SU(2) `0.1312113559673722`, U(1) `0.5724683839469007`; weighted `c=pi/log2=4.532360141827194`; `|Gamma(2+ic)|=0.020043592107`; `arg Gamma(2+ic)=-1.845427345860`; `H(2)=2.148202044953e-3`; `B({2^k-1})=1.0701716`, `B({2^k})=0.8830927`; 2+1D Z2 `b_1=4876442128`, `b_2=21135786911792898112`, `b_3=97021547947139639971918037248`, `b_4=445806086879340102337803442595246113792`, `Tr(T_int)=115784`, recurrence order `11`; 4D Z2 dimensions `131072` vs `8` (`r>=6`), 2+1D `32` vs `4` (`r>=3`); barrier threshold `t_U=1/(m+1)` (`m=3` gives `1/4`).
- **Files:** `CLAIM.md`, `REPORT.md`, `cleanroom.py`, `rerun.py`, `results/manifest.json`, `results/dependencies.md`, `results/rerun.log`, `results/cleanroom.log`, `results/cleanroom_results.json`, `results/controls.log`, `results/determinism.log`, `results/summary.txt`, `results/seed_runs/*.out.log`.
- **One-line public summary:** A one-command pure-stdlib clean rerun reproduces all twelve accepted principal-box check suites (119817 PASS/0 FAIL) and 179 independent clean-room checks with a pinned 42-artifact SHA-256 dependency manifest, structural audits, five negative controls and a double-run determinism check, while keeping actual 4D Wilson targets open.
- **Opening exploited:** the report C02 final-freeze computation chain of eleven accepted worker check suites plus the chief cross-lane suite, whose previous reproducibility lane never landed a package; the prior clean-rerun package covered only the earlier report seed suites, not the report abstract/2D/floor/bridge computations or the report route/consumer errata.
- **Ledger item moved:** `C02-L5` (exact floor-compatibility arithmetic, `L`-smooth criterion, variable-block theorem, weighted/floor counterexample) and `C02-L7` (2D benchmark thresholds/exponents, regularity-Schatten barriers) gain independent reproducibility certification; `C02-L8` (consumer contract and margin-rate bridge constants) and `C02-L1`/`L2`/`L3`/`L4`/`L6` finite/abstract computations are re-verified. No actual-Wilson ledger item is closed or refuted.

---

## 1. Clean rerun of the twelve accepted report suites

Each script was copied with only its declared runtime inputs into a fresh temporary directory and executed as `python3 -s -B checks.py` under `PYTHONHASHSEED=0`, `PYTHONNOUSERSITE=1`, `PYTHONDONTWRITEBYTECODE=1`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`. Stdout was compared to the committed log by SHA-256 and byte equality.

| Suite (short title) | claimed PASS/FAIL | observed PASS/FAIL | exit | raw log equal | normalized log equal | status |
|---|---|---:|---:|---|---|---|
| Chief cross-lane constants, floor and 2D checks | 33240 / 0 | 33240 / 0 | 0 | yes | yes | PASS |
| Weighted finite-measure time-set counterexample | 122 / 0 | 122 / 0 | 0 | yes | yes | PASS |
| Shortest-chain repair and cubic reflection-positive family | 57 / 0 | 57 / 0 | 0 | yes | yes | PASS |
| Fibre/OS operator and 2+1D Z2 certificate | 43 / 0 | 43 / 0 | 0 | no (7-byte wrapper) | yes | PASS |
| Regularity-Schatten hierarchy and C^m barriers | 82 / 0 | 82 / 0 | 0 | yes | yes | PASS |
| Unbounded-time propagation and endpoint family | 1569 / 0 | 1569 / 0 | 0 | yes | yes | PASS |
| Route erratum and 2D floor-factor correction | 35 / 0 | 35 / 0 | 0 | yes | yes | PASS |
| Floor arithmetic, `L`-smooth erratum, conull counterexample | 84413 / 0 | 84413 / 0 | 0 | yes | yes | PASS |
| Margin-rate bridge v2 and bridge DAG | 41 / 0 | 41 / 0 | 0 | yes | yes | PASS |
| Consumer contract v2 schema and constants | 109 / 0 | 109 / 0 | 0 | yes | yes | PASS |
| Opening map and source-locked ledger adjudication | 72 / 0 | 72 / 0 | 0 | yes | yes | PASS |
| Partition/fibre-level route repair | 34 / 0 | 34 / 0 | 0 | yes | yes | PASS |

The only raw-log difference is fully explained: the fibre/OS certificate's committed log appends `EXIT=0\n` (7 bytes) after the script's final line; with that registered normalization the reproduction is byte-identical. All stderr streams are empty.

## 2. Regenerated artifacts and structural audits

- The margin-rate bridge suite regenerates `bridge_dag_v2.json`, `margin_rate_table.json` and `missing_hypotheses_v2.json`; all three regenerated files are byte-identical to the committed artifacts (`SHA-256 dbcaccca...`, `15e6f663...`, `aedb5f8f...`).
- The partition/fibre repair suite writes `checks.log`; the written file equals both its stdout and the committed log (`SHA-256 f831fe7e...`).
- Independent DAG audit: 71 nodes, 25 hyperedges, unique node ids, every premise/conclusion resolves, Kahn topological sort visits all nodes (acyclic), 9 frontier entries.
- Independent consumer-contract audit: version `C02-B2-v2`, cards `B2-01..B2-15`, overclaims `O1..O14`, all card labels and scopes in the declared allow-lists, all overclaim entries carry nonempty corrected statements.

## 3. Clean-room independent reimplementation (179 PASS / 0 FAIL)

`cleanroom.py` was executed in a directory containing only itself; it reads no seed file and imports only `argparse, cmath, json, math, sys, decimal, fractions`.

| Group | checks | highlights independently recomputed |
|---|---:|---|
| K1 constants, margins, `Phi_*`, margin-rate | 63 | exact rational Taylor bracket for `delta`; exact pinning margins; `Phi_*`/`Phi_MAC` values and roots; all seven `R` rates; `Phi_*` quadratic coefficient 1870 and derivative factor 3740; `1870(1-54c)>1857`; inversion `x_m=Phi_*^{-1}(e^{-m}/C*)` for `m=1..8` with residual `<1e-45`; sensitivity inequality on five margins |
| K2 2D thresholds | 8 | `s*_Z2`, `s*_SU2`, `s*_U1` at 14-15 digits; gap; ordering; both `X_cont(1)` values; squarefree density |
| K3 floor arithmetic | 25 | single-step 4900 cases, variable-word K-step 22264 cases, ray+sqrt2 3810 cases, defect 240 cases (counts match the chief log); `L`-smooth composite-`L` criterion with 12 `(L,d)` pairs; `L=6,s=1/2` witness values; variable-block equivalence on 16401 extended words; sqrt2 finite windows; jump counterexample and rational exit table; ray-only family |
| K4 weighted counterexample | 19 | `c=pi/log2`; Lanczos `Gamma(2+ic)` magnitude/phase; exact zeros at `t=2^k-1`; closed-form `H(2)`; converged piecewise quadrature; equal-mass and `L_pm(2)` separation; two Blaschke sums |
| K5 cubic circulant family | 17 | `N=2..500` eigenvalue/energy identities; 8x8 positivity, symmetry, PSD, cubic symmetry and spectrum for four `r`; trace powers; prime/composite `7*2^-t` vs `7*4^-t` separation; `(U)` and Schatten bounds; all-ray coarse eigenvalue `4^{-1/N0}` over 5280 `(L,N0,K)` cases; sector-swap erratum constants |
| K6 fibre dimensions and Z2 matrix | 21 | finite-abelian dimension ratio formula; 131072 vs 8 and 32 vs 4; memory ceilings `[6,8,8,8,8,8,8,8]`; exact 32-orbit transfer matrix from first principles; `T_int` positive/invertible mod two primes; `b_1..b_4` exact match; 24 exact traces; minimal recurrence order 11; 11x11 Hankel determinant nonzero (2772 bits); matrix polynomial `P(T_int^2)=0` entrywise; 5x5 Hankel determinants nonzero mod 1000003 |
| K7 regularity-Schatten barrier | 6 | exact rational witnesses `(1+c0)^{m+1}<2` for `m=1..5`; positivity/derivative-bound identities; threshold upper bound `1/2` and lower-bound positivity when `M_t>K`; `m=3` recovers `1/4` |
| K8 route errata and floor factors | 13 | `phi_4, phi_10 in [1/2,1]` for `K=1..40` and exact 1 on multiples; rational witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2`; 2D thresholds `1/4,1/10`; dimension powers and sector-order arithmetic |
| K9 endpoint family | 7 | exact integer-square proof `sup L_N(3/4)<=2`; even-`N` value exactly 1, odd-`N` in `(1,2)` and `>=1.95` for `N>=5`; integer-time decay below `0.02` for `N>=16`; floor witness and `exp(-t)` table |

## 4. Errata and observed discrepancies

1. **Digit-level quadrature erratum (weighted counterexample).** The committed seed evaluates `Q(t)=int e^{-(t+1)E} E |sin(c log E + phi)| dE` by an 8000-point uniform Simpson rule over `u=log E in [-25,4.5]`; the cusps of `|sin|` limit that quadrature to about `1e-5` absolute accuracy. The clean-room integrator splits at the zeros of the sine and uses a 4000-point-per-period panel rule; `Q(0)` is stable to `5.5e-12` between 1000 and 4000 points per period. The comparison is: `Q(0)=0.636627804406` versus quoted `0.636619007874` (difference `+8.80e-6`); `Q(0)/2=0.318313902203` versus `0.318309503937`; `Q(2)=0.070733780437` versus `0.070733182794` (`+5.98e-7`); `L_mu(2)=0.036440991241` and `L_nu(2)=0.034292789196` versus `0.036440692419` and `0.034292490374`. The exact closed-form `H(2)=2.148202044953e-3`, the strict inequality `Q(0)/2<1`, positivity of both parts and `L_mu(2)-L_nu(2)=H(2)` all survive. The errata affect only printed quadrature digits, not any theorem or counterexample claim.
2. **Stale dossier sentence on the consumer-contract checker.** The dossier records an earlier checker state with 109 checks and 3 FAIL. The committed checker script and committed log reproduce at 109 PASS / 0 FAIL with empty stderr. The two values behind the earlier interval-checker flags are independently confirmed here: `1-e^{-2c}=2.44110825e-4 in (1/4097,1/4096)` and `Phi_*(c)=2.7942523523224949e-5`; the contract carries distinct entries O10..O14. Documentation erratum only.
3. **Wrapper line.** The fibre/OS certificate's committed log ends with `EXIT=0` not printed by the script; registered as a 7-byte wrapper normalization.

## 5. Controls and negative controls (5/5 PASS)

1. A committed log with one `PASS` token mutated to `FASS` is rejected by the byte comparator.
2. The exact predicate accepts `c=1/8192` and rejects `1/8191`.
3. Running the consumer-contract suite without its declared `consumer_contract.json` input exits 1 with stdout differing from the committed log.
4. A one-bit mutation of the chief check script changes its SHA-256 away from the pinned manifest hash.
5. The clean-room script passes 179/179 when copied alone into a fresh directory containing no seed file.

## 6. Reproducibility, exact dependencies and determinism

- **One-command rerun (from the package directory):** `python3 rerun.py --verify`. It performs two full collections in fresh isolated directories, compares manifest bytes, all seed stdout hashes and clean-room stdout/JSON across the two runs, and writes `results/`.
- **Result:** exit code 0, zero unexpected failures, two-run manifest identical, clean-room stdout/JSON identical, every seed stdout hash identical (`results/determinism.log`). Single collection takes about 87 s and the double-run verification about 173 s on CPython 3.9.6 (arm64).
- **Manifest SHA-256:** `fbc22debc720a334d1c3334be6c3f17797376d2674606861f10021cfea290dc6` (see `results/summary.txt`).
- **Exact dependency list:** 42 immutable artifacts with SHA-256 are pinned in `results/manifest.json` and `results/dependencies.md`: twelve seed check scripts, twelve committed seed logs, twelve accepted report specifications, four generated/input JSON artifacts (three DAG/rate artifacts plus `consumer_contract.json`), and the two package scripts. Live Chief-owned campaign ledgers/directives are deliberately not pinned because they are informational context rather than runtime inputs.
- **Runtime:** CPython 3.9.6, no third-party packages, no network. All static imports across the twelve seed scripts, `cleanroom.py` and `rerun.py` are standard-library modules on the declared allow-list (`argparse, ast, cmath, decimal, fractions, hashlib, importlib, json, math, operator, os, pathlib, platform, re, shutil, subprocess, sys, sysconfig, tempfile, time`); the allow-list audit passes with zero violations.

## 7. Scope and label discipline

Every rerun and clean-room object is an algebraic identity, exact rational/Decimal certificate, finite-dimensional testbed, 2D gauge benchmark/barrier, abstract positive-spectrum statement, or consumer bridge computation. None is an actual 4D SU(2) Wilson theorem or counterexample. `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the canonical H^(s) gap and the mass gap remain `OPEN` for principal-tuned 4D SU(2) Wilson gauge theory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
