# Clean rerun package for the principal-box limit computation chain

## Integrator card

- **Exact claims / labels:**
  1. **Seed-suite clean rerun VERIFIED (deterministic, pure stdlib; finite/algebraic/2D-testbed scope).** Four seed check suites were rerun from fresh isolated directories with `PYTHONHASHSEED=0` and a minimal environment: three reproduce their committed logs **byte-for-byte**, and the fourth reproduces its committed log **byte-for-byte after one documented wrapper line `EXIT=0`** appended by its logger. All exit codes are 0 with empty stderr, and observed pass/fail counts match claims exactly: **6415/0, 99/0, 351/0, 205/0**.
  2. **Clean-room independent reimplementation: 32/32 PASS (exact rational/algebraic where noted, numerical tables otherwise; 2D/testbed scope only).** `cleanroom.py` was written from the theorem and definition statements alone (no seed imports, no seed files present at run time) and independently re-derives: rational constant enclosures (`c=1/8192`, `delta=e^c-1`, `a*=log(1/delta)`), pinning and consumer arithmetic (`(32/63)^8/64<c`, `(32/63)^(15/2)/64<c`, `C_*D_*=3416/3425`, gap rate `0.0026311958`), the 2D SU(2) tuned benchmark (`X_inf=0.131211355967372`, `E(1/2)=2`, `E(1)->16/3`, `E(3/2)->10`, `N^4 DeltaX->0.004360188982`, threshold `s*=2.122598950805`), the 2D U(1) Wilson critical benchmark (`E_k->k^2`, theta trace, threshold `s*=3.1151243141`), finite-group `Z_q` limits (`q=2..8`), exact PTE(4,3) and Thue-Morse finite-time barriers (`720/28561`, `1536/83521`, `-40960/13045131`), exact block/Schatten and 2D Z2 block identities, the exact 4D Z2 `1^3` torus threshold `T_cross=15` (rational certificate), nonabelian `D_4` twist-intertwining and Polyakov identity (8704 exhaustive configs), UV-tightness layer-cake and 2D U(1)/SU(2) Poisson counterexample trends (`t_c=1/4`, `1/10`), and the stronger equality-boundary counterexample (`X_cont(s)=c` for every `s>0` with opposite `(B_tun)` verdicts).
  3. **Negative/positive controls VERIFIED (4/4).** A committed log with one mutated token is rejected; a perturbed rational constant (`1/8191`) fails the exact constant predicate; the clean-room script passes while running in a directory containing only itself; removing the one declared runtime input (`consumer_dag.json`) changes the suite output hash, exits 0, and prints a skip NOTE, demonstrating dependency sensitivity.
- **Scope:** reproducibility and certification of finite/algebraic/2D-testbed computations in the principal-box proof chain only. No new actual-Wilson theorem is claimed. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` and the mass gap remain **OPEN**.
- **Constants verified:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4` (rational Taylor bracket width `3.67e-145`); `a*=9.010852311502157`; `log(3/delta)=10.109464600170`; `13 log 2 - a*=6.1036e-5`; pinning margins `(32/63)^8/64=6.9230179e-5<c` and `(32/63)^(15/2)/64=9.7138355e-5<c`; `2/137=0.0145985401459854`; `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.0026311958`; `Phi_*=2.79425235e-5<2/137`; `x_crit*=2.711571818314e-3=22.213c`; `8/delta=65532.00`.
- **Files:** `CLAIM.md`, `REPORT.md`, `cleanroom.py`, `rerun.py`, `run_all.sh`, `results/manifest.json`, `results/dependencies.md`, `results/rerun.log`, `results/cleanroom.log`, `results/cleanroom_results.json`, `results/controls.log`, `results/determinism.log`, `results/summary.txt`, `results/seed_runs/*.out.log`.
- **One-line public summary:** A one-command pure-stdlib clean rerun reproduces all four principal-box seed check suites and 32 independent clean-room checks with pinned hashes, an exact dependency list and negative controls, leaving actual 4D Wilson targets open.
- **Opening exploited:** the four deterministic seed check suites of the principal-box limit chain (chief synthesis 6415 checks; sharp UV-tail obstruction 99 checks; consumer bridge/all-`L` block-spin 351 checks; consumer theorem package/arithmetic-progression tightness 205 checks), plus their committed logs and reports as specification references.
- **Ledger item moved:** `C02-L7` (exact 2D U(1)/SU(2)/finite-group limits and UV-tightness exponents) via independent clean-room reproduction and manifest/dependency certification; supports `C02-L1`-`C02-L8` finite-computation chain. No actual-Wilson ledger item is closed or refuted.

---

## 1. Clean rerun of the four seed suites (VERIFIED)

Each suite was copied with only its declared inputs into a newly created isolated directory and executed as `python3 -s -B checks.py` under `PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONNOUSERSITE=1`, `PYTHONDONTWRITEBYTECODE=1`. Stdout was compared to the committed log by SHA-256 and byte equality.

| Suite (short title) | claimed PASS/FAIL | observed PASS/FAIL | exit | raw log equal | normalized log equal | status |
|---|---|---|---:|---|---|---|
| Principal-box limit chief synthesis | 6415 / 0 | 6415 / 0 | 0 | no (7-byte wrapper line) | **yes**, stdout + `EXIT=0\n` | PASS |
| Sharp UV-tail obstruction | 99 / 0 | 99 / 0 | 0 | **yes** | yes | PASS |
| Consumer bridge and nonabelian all-`L` block-spin | 351 / 0 | 351 / 0 | 0 | **yes** | yes | PASS |
| Consumer theorem package and arithmetic-progression criterion | 205 / 0 | 205 / 0 | 0 | **yes** | yes | PASS |

The single raw-log difference is fully explained: the committed synthesis log contains an extra trailing line `EXIT=0` (7 bytes) appended after the script's own final line `ALL CHECKS PASSED (6415)`; with that registered normalization the reproduction is byte-identical. All four suites produced empty stderr and exit code 0.

**Byte hashes (SHA-256, stdout / committed log):**

- Synthesis: stdout `c46c965a16e68a8d4eaecc4cdc26a9fff8b93dfc22a78c02aabae8cd43eb237d`; committed `f49a091a45ab948d6f13a17bf0b18fcf1d23e59f5f1aa4fda0c868d1537983a0`.
- UV-tail: both `9dc7f07b2514d87424540fc6e0d5d32935477892701c781f33243aa88832ea13`.
- Consumer bridge: both `0701db480870f7530fb126088ea15222e52b4631371f4059922e6316cebd8963`.
- Consumer package: both `981248d1494e8d34a8d092bb871f9264d78b5a9ef8057a9388645d916564778f`.

## 2. Clean-room independent reimplementation (32 PASS / 0 FAIL)

`cleanroom.py` uses only `sys, math, cmath, json, decimal, fractions, itertools` and was executed in a directory containing only itself. It does not import or read any seed file. Results by group (`results/cleanroom_results.json`):

- **C1 constants/consumer arithmetic (9/9 PASS):** exact `c`; rational Taylor bracket for `delta` (width `3.674e-145`); 90+-digit `delta`, `a*`, `log(3/delta)`, `13 log2 - a*`; exact rational pinning inequalities; consumer constants; `8/delta`.
- **C2 2D SU(2) tuned benchmark (5/5 PASS):** `X_inf=0.131211355967372`; tuned `beta_N` levels `DeltaX = 1.813880e-5, 1.081302e-6, 6.679159e-8, 4.160222e-9` at `N=4,8,16,32`; Bessel-ratio lower bound for `m=2..40`; `E(1)->16/3`, `E(3/2)->10`, `N^4 DeltaX -> 0.00436231` at `N=32`; threshold `s*=2.122598950805`.
- **C3 2D U(1) Wilson benchmark (3/3 PASS):** Bessel identity relative error `0.000e+00`; critical `beta_N=N^2` gives `E_1=1.000489`, `E_2=4.001954`, `E_3=9.004393`, `L_N(1)=0.77220513` vs theta `0.77263720`; theta threshold `s*=3.1151243141` with `+-1e-6` bracket.
- **C4 finite-group `Z_q` (2/2 PASS):** `q=2..8` at `N=128` max error `2.441e-4` against `4 sigma s (1-cos(2 pi m/q))`; exact `Z3` Fourier weights `(5, 7/2, 7/2)` and ratio `7/10`.
- **C5 PTE/Thue-Morse finite-time barriers (4/4 PASS, exact rationals):** PTE(4,3) `L(1)=2`, `L(2)=18/13`, `L(3)=14/13`, `L_A(4)-L_B(4)=720/28561`; affine Thue-Morse `m=4`: diff at `t=4` is `1536/83521`; `m=5`: diff at `t=5` is `-40960/13045131`; rational-time family `F={1/2,3/2,2}` agrees and differs at `5/2` by `-40960/13045131`.
- **C6 exact block/Schatten identities (2/2 PASS, exact rationals):** `Tr((P^L)^p)=1+3(1/5)^{Lp}` for `P=(I+J)/5`, `L=2,3,4`, `p=1,2,3`; 2D Z2 `tanh beta_c=(tanh beta_f)^{L^2}`, `L=2..5`.
- **C7 exact 4D Z2 `1^3` torus (1/1 PASS, rational certificate):** `X(1/2,1)=log(27/8)=1.216395`; `T=14` fails (`S_14-1=1.831166e-4 > delta_hi`) and `T=15` passes (`S_15-1=9.155553e-5 < delta_lo`), so `T_cross=15` exactly.
- **C8 nonabelian `D_4` block-spin geometry (2/2 PASS):** order 8, centre `{e,r^2}`, nonabelian, associative; exhaustive 1D lines `(L,S)=(2,2),(3,1),(4,1)` (8704 configurations) pass twist intertwining at every plane and the Polyakov loop identity.
- **C9 UV-tightness (3/3 PASS):** 90-digit layer cake identity difference `<1e-70`; 2D U(1) Poisson+cosine family at `c=1/4` grows at `t=1/8`, tends to finite `2` at `t=1/4`, decays at `t=1/2`; 2D SU(2) Poisson-character family positivity bound and `c=1/10` trends pass.
- **C10 equality borderline (1/1 PASS):** `log(1+delta)=c` to 80+ digits; geometric sum over 8 sectors equals `delta`; up-shifted family `theta=delta e^{-1/N}<delta` passes and down-shifted `theta=delta e^{+1/N}>delta` fails at all tested `s in {0.5,1,2,3.5}`, `N in {5,10,100,1000}`.

## 3. Controls (4/4 PASS)

1. **Tampered log detection:** replacing the first `PASS` by `FASS` in a copied committed log is rejected by the byte comparator.
2. **Perturbed constant detection:** replacing `c=1/8192` by `1/8191` fails the exact decimal predicate and the `delta` target check.
3. **No seed-file dependence:** clean-room script executes and passes 32/32 in a directory containing only itself.
4. **Runtime input dependency:** the consumer-package suite run without its adjacent `consumer_dag.json` exits 0, prints the skip NOTE, and produces a different stdout hash (the with-input run is byte-identical to committed). This pins `consumer_dag.json` as an exact runtime input.

## 4. Reproducibility and exact dependencies

- **One-command rerun (from any cwd):** `sh run_all.sh` (internally `python3 rerun.py --verify`, which runs the full collection twice and checks that manifest bytes, all seed stdout hashes, and clean-room stdout are identical).
- **Runtime:** CPython 3.9.6, macOS arm64; **no third-party packages**; all imports across the four seed scripts, `cleanroom.py`, and `rerun.py` are on the standard-library allowlist (`argparse, ast, cmath, decimal, difflib, fractions, hashlib, importlib, itertools, json, math, os, pathlib, platform, random, re, shutil, subprocess, sys, sysconfig, tempfile`).
- **Exact seed artifact list and SHA-256 hashes:** recorded in `results/dependencies.md` and `results/manifest.json` (`dependencies.seed_artifacts`), covering the four executed scripts, four committed logs, four reports, the one runtime input `consumer_dag.json`, and five campaign context documents.
- **Determinism:** `results/manifest.json` omits timestamps and host paths; a double run produces identical manifest JSON, identical clean-room stdout, and identical seed stdout bytes (`results/determinism.log`).
- **Manifest SHA-256:** `61ace8b8d2fa89988d601fd1edebcd20f296f43f5b35316d91cff621e9a21e41` (see `results/summary.txt`).

## 5. Scope and label discipline

All rerun objects are algebraic identities, exact rational certificates, finite-dimensional testbeds, 2D gauge benchmarks/counterexamples, or abstract positive-spectrum statements. They are **not** actual 4D SU(2) Wilson theorems. The actual-Wilson targets `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and the mass gap remain **OPEN**; this package changes only the reproducibility/certification status of the campaign's finite computations.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
