# Independent clean-room rerun of the Campaign C03 toron Ritz, compact-quotient, phase-boundary, and control-matrix computations

## Integrator card

| Field | Content |
|---|---|
| **Role** | Formalization/Reproducibility 2 (F2), Campaign C03 - toron and principal-box effective potential |
| **Ledger item moved** | C03-L1 primary: independent clean-room reproducibility lock for the rigorous Ritz/interval certificate K >= 210 (degree <= 4) with exact rational inertia/Sylvester certificates at a=1, a=6/5, a=21/20. Supporting reproducibility locks for C03-L4 (prior accepted control-matrix thresholds and escape factors), C03-L6 (compact-quotient Peter-Weyl traces and `Omega_allow^c > 7.79`), and C03-L7 (constrained restricted-flat 1027/1028 boundary). C03-L8 scope guard retained: actual 4D SU(2) Wilson remains OPEN. |
| **Exact claims / labels** | `PROVED` (certified computation, reduced constant-mode local-chart toron model): fresh pure-stdlib engine reproduces all 210 K=210 and 210+28 K=238 exact rational Ritz upper bounds at a=1, a=6/5, a=21/20; certified `B_lb/delta_ub`: K=210 a=1 `680.315562057` (>680.3, log >6.5225), K=210 a=6/5 `671.584914`, K=238 a=6/5 `684.829256`, K=210 a=21/20 `681.942780`, K=238 a=21/20 `694.443837` (>694); a=1 all-beta table reproduces `680.315562, 1.165993, 1.075466, 1.032127, 1.010872, 1.002394, 0.989567`; failure halfline `beta >= 883/10000 = 0.0883` at a=1 certified (`X=22457/10000`). For a=21/20: `|lambda_1| < 4.8045939` (`lambda_1 = 24022969/5000000`), `lambda_1 + 27/8 = 8.1795938 < 9.01085231 = a_*`, allowance `a_* - lambda_1 > 4.2062`; exact `(B°)` failure thresholds `beta >= 441/5000 = 0.0882` (`Omega=0`, ratio `1.000682558 > 1`) and `beta >= 127/500 = 0.254` (`Omega <= 27/8`, ratio `1.000936949 > 1`), both slightly sharper than the seed ratios `1.000682334`, `1.000936791`; gap thresholds `19/125` and `31/50`; escape factors `f_0 in (0.788668,0.788669)`, `f_U in (0.504748,0.504749)` and dyadic `l_0` brackets reproduced; non-control gaps `e^{-9.00} > delta_ub`, `e^{-9.02} < delta_lb`; 2D SU(2) benchmark `theta(11/5) <= 6.252151e-5 < delta_lb` and `e^{-2} > delta_ub`. `PROVED` (certified exact rational bounds, reduced compact-quotient constant-holonomy model): `theta_free^exc(1) in [5.985686470234, 5.985686470235]`, `Omega_allow^c > 7.79`, sector traces `w=0: 0.624306490`, `w=1: 0.832232216`, `w=2: 1.185053279`, `w=3: 1.004598142`, ordering `w=2>w=3>w=1>w=0`, all sector allowances certified below flat-chart `6.528`. `PROVED` (exact rational arithmetic, constrained restricted-flat class): `1027 < q = 1/(exp(2/2055)-1) < 1028`, `D(1028)-2/137 = +1.152297e-09` fails, `D(1029)-2/137 = -1.419286e-05` holds. `PROVED` (reproducibility): isolated clean temp-dir rerun PASS=63 FAIL=0, exit 0, 224.2 s, pure Python 3 stdlib, no seed files/pickles read; optional read-only seed cross-check PASS=9 FAIL=0 (bound lists max difference `2.0e-7`). |
| **Scope** | Every certified inequality concerns the reduced constant-mode SO(3)-invariant local-chart toron Hamiltonian `H_cl(beta)`, the reduced compact quotient `SU(2)^3/SO(3)_Ad` with canonical lift `W_c`, or the constrained restricted-flat finite-group class. The 2D benchmark is 2D Wilson only. No actual 4D SU(2) Wilson theorem, mass-gap claim, or continuum statement is proved; actual 4D Wilson `(B°)/(B_tun)/E` and mass gap remain `OPEN`. |
| **Constants** | `delta` exact bracket width `1.659e-41`, contained in `(122077/1e9, 122078/1e9)`; Machin `pi` bracket width `5.55e-61`; `c_1=11/(3 pi^2) in [0.371511006689, 0.371511006689]`; `a_* in (9.01085231, 9.01085232)`; `Omega_nz = 3.3749039418 < 27/8 = 3.375`; `q = 1027.000081103000...`; all exact rational certificates use `DEN=10^7`, `Q=10^50` (compact traces `Q=10^30`). |
| **Files** | `REPORT.md`, `PUBLIC_REPORT.md`, `CLAIM.md`, `clean_core.py`, `clean_cert.py`, `rerun_clean.py`, `run_isolated.py`, `compare_seed.py`, `build_manifest.py`, `manifest.json`, `DEPENDENCIES.md`, `logs/{rerun_clean.log,results.json,certificates.json,clean_stdout.txt,clean_run_receipt.json,seed_crosscheck.json}`. |
| **One-line public summary** | A fresh pure-standard-library clean-room package independently rebuilds and certifies the K=210/K=238 toron Ritz Towers at three couplings, the compact-quotient free-rotor Weyl allowances, the constrained 1027/1028 boundary, and the exact control-matrix constants, with an isolated rerun, corruption tests, and a hashed runnable manifest. |
| **Opening exploited** | Accepted prior-wave Campaign C03 computation chain: exact K=238 certificates at a=1, a=6/5, a=21/20; prior accepted control-matrix thresholds and escape constants; accepted compact-quotient lift and Peter-Weyl traces; accepted 1027/1028 boundary arithmetic; pending prior clean-room package as scope reference only. |
| **Opening -> result -> ledger** | Accepted exact seed certificates + control/compact/boundary reports -> fresh clean-room re-derivation and isolated 63/0 reproducibility rerun with manifest and seed cross-check 9/0 -> C03-L1 independent reproducibility lock closed (reduced-model certified computation), supporting locks for C03-L4/L6/L7 arithmetic, actual 4D Wilson still `OPEN`. |

---

## 1. Verdict at a glance

1. **C03-L1 independent clean-room rerun (`PROVED`, certified computation, reduced model).** A fresh Wishart moment DP, fresh exact integer even/odd pencil builders, fresh symmetric-congruence inertia certification, and fresh floating threshold proposal engine rebuild the K=210 (degree-4 even, 210 states in S3 blocks 51+21+69+69) and K=238 (210 even + 28 odd `det(V)P(G)`, deg P<=2) towers at a=1, a=6/5, and a=21/20 with exact rational upper bounds. All certified bounds lie within `2.0e-7` of independent floating eigenvalues and within `2.0e-7` (a=1, a=6/5) / `1.0e-7` (a=21/20) of the seed upper bounds.
2. **Threshold replication (`PROVED`, reduced model).** At a=1, `B_lb/delta_ub = 680.315562057` at X=10001/10000 and `680.711500993` at X=1; log ratio `6.522557` proves `Omega_allow > 6.5225`. The all-beta ratio table reproduces `680.315562, 1.165993, 1.075466, 1.032127, 1.010872, 1.002394` and the failing lower test `0.989567` at beta=11/125; `beta >= 883/10000` is certified by exact rational arithmetic from `X^3 >= 1/beta`. At a=21/20, `B_238_lb/delta_ub = 694.443837` (seed `694.443767`, the independent certificate is slightly sharper by `7e-5` because a few rational bounds are one unit of `1e-7` tighter), `lambda_0 = 3.2683718`, `lambda_1 = 4.8045938` (certified bounds `16341859/5000000` and `24022969/5000000`, both below the published ceilings `3.2683719`, `4.8045939`), and the exact control thresholds are `beta >= 441/5000 = 0.0882` (`Omega=0`, ratio `1.000682558 > 1`) and `beta >= 127/500 = 0.254` (`Omega <= 27/8`, ratio `1.000936949 > 1`). Both beat 1 with margin; the small differences from the earlier printed ratios are conservative strengthenings, not discrepancies.
3. **Control-matrix arithmetic (`PROVED`, reduced model/abstract checks).** The gap form at beta=1 gives `lambda_1 + 27/8 = 8.1795938 < 9.01085231 = a_*` and allowance `a_* - lambda_1 = 4.20625851 > 4.2062`; gap thresholds `beta >= 19/125` (X lambda_1 = 9.0027560 < a_*) and `beta >= 31/50` (X lambda_1 + 27/8 = 9.0095527 < a_*) are exact rational certificates. Escape factors satisfy `788668/1e6 < f_0 < 788669/1e6`, `504748/1e6 < f_U < 504749/1e6`, and the dyadic `l_0` brackets `(3.85e-4,3.86e-4)` and `(2.46e-4,2.47e-4)`. Non-control checks certify `e^{-9.00} > delta_ub` and `e^{-9.02} < delta_lb`. The 2D SU(2) benchmark certifies `e^{-2} > delta_ub` at s=1 and `theta(11/5) <= 6.252151e-5 < delta_lb` at s=11/5 with tail bound `2e^{-1936/25} < e^{-242/5}`.
4. **Compact quotient (`PROVED` certified bounds, reduced compact constant-holonomy model).** The independent Peter-Weyl multiplicity sum at nmax=14 with exact fixed-point exponential bounds gives `theta_free^exc(1) in [5.985686470234, 5.985686470235]`; sector relative traces `w=0: [0.624306490247, 0.624306490248]`, `w=1: [0.832232216202, 0.832232216203]`, `w=2: [1.185053278986, 1.185053278987]`, `w=3: [1.004598141854, 1.004598141855]`, with equal-weight sectors identical. Exact rational tests certify `theta_lo > delta_ub exp(10.79)` hence `Omega_allow^c > 7.79`; sector lower allowances `> 5.50, 5.75, 6.10, 5.95`; every sector upper bound `< delta_lb exp(3+6.528)`; ordering `w=2>w=3>w=1>w=0`. The flat-chart centre/boundary witnesses, `W_c` range 0..3, and the anisotropic shape identity on 24 rational boxes are reproduced.
5. **Constrained restricted-flat boundary (`PROVED`, exact rational arithmetic).** Exact Taylor brackets certify `exp(2/2055)-1 in (1/1028, 1/1027)` and `1027 < q < 1028` (`q=1027.000081103000...`); `D(n+1)=15 log(1+1/n)` margins are `+1.422282e-5` (n=1026), `+1.152297e-9` (n=1027, fail E), and `-1.419286e-5` (n=1028, hold E), matching the published razor transition. This is a constrained restricted-flat statement only and implies nothing about actual Wilson phase structure.
6. **Reproducibility and manifest (`PROVED`, reproducibility).** `run_isolated.py` copies only `clean_core.py`, `clean_cert.py`, `rerun_clean.py` into a fresh temporary directory, clears `PYTHONPATH`, sets `PYTHONHASHSEED=0`, runs `python3 rerun_clean.py --out out`, and records SHA-256 hashes, byte counts, command, Python/platform, exit code, and duration in `logs/clean_run_receipt.json`. The isolated run exits 0 with **PASS=63 FAIL=0** in 224.2 s, no seed file or pickle read, no third-party imports. `manifest.json` and `DEPENDENCIES.md` list exact dependency modules, commands, source/output hashes, and read-only seed references.
7. **Corruption controls (`PROVED`, negative controls).** Exact integer inertia matches independent Fraction elimination on 56 deterministic random symmetric matrices (sizes 1..7 including zero diagonals); a tampered threshold `num-100` lowers nneg below target and is rejected; sign-flipped pencils swap nneg/npos; threshold checks reject T=6.53 and halved B_lb; the delta bracket rejects a tampered endpoint; pi and exp interval checks reject malformed bounds.
8. **`OPEN`.** Actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, compact-quotient analytic transfer, nonperturbative one-loop determinants, flux-sector Wilson gaps, and the mass gap remain `OPEN`. No result above is an actual-Wilson proof.

## 2. What was independently re-derived

### 2.1 Moment and matrix engine

The fresh engine computes `E[prod G_ij^{t_ij}]` for `G=VV^T` with 3x3 iid standard-normal `V` from the column decomposition `G_ij = sum_l V_il V_jl`: each column weight is the product of Gaussian Wick double factorials of its three row counts, and the three-column sum is evaluated by exact two-column convolution with multinomial multiplicities. It matches direct `3^deg` labelled column assignment on all 210 monomials of degree at most 4 and the known values `E[G00]=3`, `E[G00^2]=15`, `E[G00^4]=945`, `E[G00 G11]=9`, `E[G01^2]=3`.

The exact integer Rayleigh-Ritz pencils `S,H` are rebuilt from the definitions for `H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V)` with trial spaces `P(G) e^{-a Tr G}` (even, degree <=4) and `det(V) P(G) e^{-a Tr G}` (odd, degree <=2). Scales `DS=8^10, DH=4*8^10` (a=1) and `DS=48^10, DH=100*48^10` (a=6/5) are verified exactly. The S3 scaled projectors `M_a` are checked to satisfy `M_a M_b = 6 delta_ab M_a` exactly (sampled basis vectors across all 16 block pairs) and block dimensions are `(51,21,69,69)`.

### 2.2 Exact rational certification

For each block, S positive definiteness is checked by exact integer inertia. Floating eigenvalues propose integer thresholds `num/10^7`; exact fraction-free symmetric congruence inertia of `A(mu) = 10^7 DS H - num DH S` certifies `n_-(A(mu)) >= cumulative multiplicity`, so `mu` is an exact rational upper bound for that Ritz eigenvalue. No floating point enters any certified inequality. Exponential lower bounds use an odd 101-term alternating Taylor partial sum after exact halving into `z<=1`, followed by exact integer fixed-point squaring with floor at every step (upper bounds use the even partial sum with ceiling). The delta bracket uses an 8-term Taylor expansion with exact geometric remainder; the Machin pi bracket uses exact rational alternating arctan series at 1/5 and 1/239.

### 2.3 Compact quotient and phase boundary

The compact free-rotor spectrum `E(n)= (1/4) sum_i n_i(n_i+2)` with multiplicities `dim End_SU(2)(V_{n1} x V_{n2} x V_{n3}) = sum_lambda m_lambda^2` is summed for `n_i <= 14` with exact fixed-point bounds at `Q=10^30` and a rigorous `1e-12` tail allowance (the first omitted energy is 72, so the true truncation error is far below this). Sector relative traces subtract each sector's ground state. The 1027/1028 boundary uses exact `expm1` and `log1p` Taylor bounds plus the identity `2/137 = 15*(2/2055)`.

## 3. Key constants and checks

| quantity | clean rerun value | status |
|---|---:|---|
| `delta` bracket width | `1.659e-41` | exact rational |
| `pi` Machin bracket width | `5.55e-61` | exact rational |
| `a_* = log(1/delta)` | in `(9.01085231, 9.01085232)` | exact rational |
| K=210 a=1 beta=1 `B_lb/delta_ub` (X=10001/10000) | `680.315562057` | certified >680.3 |
| K=210 a=1 `Omega_allow` | `log ratio = 6.522557 > 6.5225` | exact rational |
| K=210 a=1 beta>=883/10000 ratio | `1.002394` | certified >1 |
| K=210 a=1 beta=11/125 lower test | `0.989567 < 1` | not certified failure |
| K=210 a=6/5 beta=1 `B210_lb/delta_ub` | `671.584914` | certified |
| K=238 a=6/5 beta=1 `B238_lb/delta_ub` | `684.829256` | certified |
| odd O28 a=6/5 ground | `6.987485897` | certified bound |
| odd ground `exp(-lambda_0)/delta` | `7.563745` | erratum check |
| K=210 a=21/20 beta=1 `B210_lb/delta_ub` | `681.942780` | certified |
| K=238 a=21/20 beta=1 `B238_lb/delta_ub` | `694.443837` | certified >694 |
| a=21/20 `lambda_0`, `lambda_1` certified upper | `16341859/5000000`, `24022969/5000000` | exact rational |
| a=21/20 `Omega=0` beta>=441/5000 ratio | `1.000682558` | certified >1 |
| a=21/20 `Omega<=27/8` beta>=127/500 ratio | `1.000936949` | certified >1 |
| gap allowance `a_*-lambda_1` | `4.20625851` | certified >4.2062 |
| escape factors `f_0`, `f_U` | `0.7886687767`, `0.5047487926` | exact brackets |
| 2D SU(2) `theta(11/5)` upper | `6.252151e-5` | certified < delta_lb |
| compact `theta_free^exc(1)` | `[5.985686470234, 5.985686470235]` | certified |
| compact `Omega_allow^c` | `> 7.79` (numerical ~7.800223) | certified |
| compact sector traces w0/w1/w2/w3 | `0.624306490/0.832232216/1.185053279/1.004598142` | certified bounds |
| `q = 1/(exp(2/2055)-1)` | `1027.000081103000...` | exact rational |
| `D(1028)-2/137`, `D(1029)-2/137` | `+1.152297e-09`, `-1.419286e-05` | exact rational |
| isolated rerun | `PASS=63 FAIL=0`, 224.2 s, exit 0 | executed |
| read-only seed cross-check | `PASS=9 FAIL=0`, max bound diff `2.0e-7` | executed |

### 3.1 Seed cross-check

The optional read-only `compare_seed.py` (not executed by the isolated core) compares expanded bound lists against the stored seed certificates: a=1 210 bounds, a=6/5 238 bounds, a=21/20 238 bounds, with maximum absolute differences `2.0e-7`, `2.0e-7`, `1.0e-7` (one unit of `10^-7`). Ratios match quoted seeds to displayed precision; the tiny ratio strengthenings at a=6/5 and a=21/20 come from fresh minimal integer threshold search (`+1` step) versus coarser seed threshold proposals. No erratum is needed in the seed constants; the independent numbers are conservative.

## 4. Clean-room protocol, manifest, and dependency list

- `clean_core.py`: exact Wishart moment DP, even/odd exact integer pencil builders, floating Cholesky+Jacobi eigenvalue proposal, exact fraction-free symmetric inertia, Fraction reference inertia, S3 block bases and restriction.
- `clean_cert.py`: delta/Machin-pi/exp/log Taylor bounds, exact integer fixed-point exponential bounds, block certification, compact quotient Peter-Weyl trace engine, corruption helpers.
- `rerun_clean.py`: stages S0 (constants, moment validation, Ewald one-loop geometry), S1 (K=210 a=1), S3 (K=238 a=6/5), S2 (K=238 a=21/20 + control matrix), S4 (compact quotient), S5 (1027/1028 boundary), S6 (corruption tests); writes `out/rerun_clean.log`, `out/results.json`, `out/certificates.json`.
- `run_isolated.py`: copies only the three core files to a fresh temp directory, clears `PYTHONPATH`, sets `PYTHONHASHSEED=0`, runs `python3 rerun_clean.py --out out`, copies outputs to `logs/`, writes `logs/clean_run_receipt.json`; removes temp directory after hash collection.
- `compare_seed.py`: optional read-only cross-check against seed certificates/reports (outside the clean rerun).
- `build_manifest.py`: writes `manifest.json` and `DEPENDENCIES.md` with exact SHA-256 hashes, byte counts, commands, runtimes, Python/platform, stdlib module list, and read-only seed reference list.
- `manifest.json`: runnable manifest recording every command, file hash, output hash, timing, dependency list, and scope note.
- `DEPENDENCIES.md`: human-readable exact dependency list.

Third-party dependencies: **none**. Core stdlib modules: `argparse, fractions, functools, itertools, json, math, os, platform, sys, time`. Tooling adds `ast, datetime, hashlib, shutil, subprocess, tempfile`.

### 4.1 Commands

```sh
python3 run_isolated.py     # isolated clean rerun (~224 s); writes logs/ and receipt
python3 compare_seed.py     # optional read-only seed cross-check
python3 build_manifest.py   # regenerate manifest.json and DEPENDENCIES.md hashes
```

### 4.2 Corpus hashes

See `manifest.json` and `DEPENDENCIES.md` for full SHA-256 tables. Key output hashes are in `logs/clean_run_receipt.json`.

## 5. Corruption and negative controls

1. Exact integer inertia agrees with independent exact `Fraction` elimination on 56 deterministic pseudo-random symmetric matrices (sizes 1..7, including forced zero diagonals).
2. Lowering the first certified triv threshold by 100 units of `10^-7` changes exact inertia from `nneg=1` to `nneg=0`, so the tampered certificate is rejected.
3. Negating/ sign-flipping a pencil swaps negative and positive inertia counts exactly.
4. The Omega threshold checker accepts `Omega > 6.5225` and rejects `6.53` and halved `B_lb`; the delta-bracket checker rejects a tampered endpoint outside `(122077/1e9, 122078/1e9)`.
5. The pi/exp interval checker rejects malformed bounds.

## 6. Scope and non-implications

Everything certified above is a statement about the reduced constant-mode SO(3)-invariant torus model (exact rational arithmetic for the Ritz bounds and trace/exponential inequalities), the reduced compact quotient model, or the constrained restricted-flat finite-group class. None is a proof or disproof of an actual 4D SU(2) Wilson statement. In particular:

- The `(B°)` failure halflines are reduced-model statements; transfer to actual Wilson requires the named holonomy/spectral hypotheses and compact-quotient analytic transfer remains `PROOF SKETCH WITH GAPS` / `OPEN`.
- The control-matrix non-control completions are abstract positive trace-class spectra; the 2D benchmark is 2D only.
- The 1027/1028 transition is in the constrained restricted-flat class and carries no actual-Wilson phase-transition implication.
- Flux-sector actual Wilson gaps, nonperturbative one-loop determinants, and the mass gap remain `OPEN`.

Actual 4D SU(2) Wilson Yang-Mills remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
