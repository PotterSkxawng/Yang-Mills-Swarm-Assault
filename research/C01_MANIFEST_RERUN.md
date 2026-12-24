# Independent manifest-pinned clean-room rerun of Campaign C01 tuned-box checks

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (clean-room certified rerun): an independent, manifest-driven, pure-stdlib harness reruns 14 load-bearing computation groups (172 subchecks) from the newest C01 reports and seed constants with **14/14 checks PASS, 172/172 subchecks PASS, 0 numerical errata**. All **22/22 read-only provenance artifacts match their pinned SHA-256 hashes**; `--tamper all` multiplies every numeric expectation by 1.01 and catches **14/14** checks (`TAMPER_TEST_PASS`).
  2. `PROVED` (certified constants, M01-M02): `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`, `a_*=log(1/delta)=9.010852311502157`, `log(3/delta)=10.109464600170267`, multiplicity thresholds `a_*+log M` (`M=1,2,3,4,7,16`), `a_*+log 8192=18.021765658781`; consumer maps `Phi_vol(c)=2.3014909716850123e-4<2/137`, `Phi_*(c)=2.794252352322495e-5<2/137`, `512c=1/16>2/137`, roots bracketed `Phi_vol(954427/1e9)<2/137<Phi_vol(954428/1e9)` and `Phi_*(271157/1e8)<2/137<Phi_*(271158/1e8)` (`x_crit≈9.544279e-4`, `x_*≈2.711572e-3`).
  3. `PROVED` (finite algebra / rational inequalities, M03, M06-M09, M12): exact two-block extremizer identity and rational witness (`a=4,b=3`: top eigenvalue `48/5`; two-state multiplication witness `1/5`; branch-2 gap `9.802e-5`); 1500-sample feasible contraction scan with 0 violations; centre-sector dimensions `N=1..12` equal `[15,99,421,1359,3633,8470,17802,34497,62623,107745,177255,280735]` with cubic symmetry; beta=1 block-class no-go ratio `Tr D_{<=1}/c_0^3=2.13602683409>e^c`; `rho_0=0.432881354>0.4328`, `L_0=0.567186745>0.5671`, `R_min=8` minimal; equal-gap boundary `X=c` at `a_*+log(d-1)`, `d=3,q=a_*+0.3` gives `X=1.808585e-4>c`, two-level boundary obstruction flips for `N=2,4,10`; consumer erratum `delta_10^max=9.892663e-4=8.104c>c`, `delta_11^max=6.686121e-5=0.5477c<c`, ascent `t1/t0=26/5` works, `5` fails, floor-safe integer certificates pass.
  4. `PROVED-CONDITIONAL` (sharp tail algebra certified by rational/interval Bessel brackets, conditional on exact truncated finite-slice entries, M04-M05): beta=2,N=4 `r=1.005995402946e-3`, `rho=0.01611426686`, `delta=26.16318212`, `delta_prev/delta=4-r=3.9989940046`; N=5 `rho=0.005977442987`; sharp `N_min=5` vs previous-tail `6`; sector `(1,0,0)` `delta_e^sharp=17.363974`; beta=1 `N_abs=9` (`N=8` above, `N=9` below `delta`), `N_min(1e-2,1e-4,1e-6,1e-12)=(4,7,10,18)`, identity `4-r_N` verified for all 24 rows; anchors beta=3/2 `N_abs=12,N_min=(4,8,12)`, beta=2 `N_abs=15,N_min=(5,9,13)`.
  5. `PROVED` (two-sided Wilson-specific improvement, M08): for all 15 `(beta,N)` pairs (`beta in {1/2,1,3/2,2,3}`, `N in {2,3,4}`) the Theorem-1 bound satisfies `U<delta_N^sharp`; at beta=2,N=4 `delta=26.16318217`, `U=26.16310309`, relative gain `3.023e-6`; at beta=1,N=4 `delta=0.09177492`, `U=0.09166146`.
  6. `PROVED` (sharp fixed-box window, M10): `c_1=11/(3pi^2)=0.3715110066885718`; `V_T` table for `T=3,4,5,6,10,30,100,1000,10000` matches 12-digit values (`V_3=0.110199189672`, ratio to `3/512` `18.8073`, `32^{1/4}=2.378414230005`); rational witnesses (`T=3,eps=1/810` gives `v=1/10<V_3`, `Delta=16/21`, `(1-Delta)^3=125/9261>delta`; `v=1/9>V_3` gives `Delta=32/33`, `(1/33)^3<delta`); `beta_crit(3)=306225.0925441...` bracketed; `T_max(1e6)=4`, `T_max(1e12)=124`, `T_max(264),T_max(1e4)<3`; AF constant `(c_1/128)^{1/4}≈0.23211`.
  7. `PROVED` (entropic/strict-margin arithmetic, M11): rational Gibbs/KL duality verified, harmonic uniform-profile identities for `n=1,2,5,20,100`, exact lower bound `4(k-1)^{k-1}>=k^{k-1}` for `k=2..300`, `theta_120/delta=2.754`, harmonic loss `log(5/4)=0.22314355`; strict-margin upgrade `x=u_0^{15/2}/64=9.7138354535e-5<c` via integer certificate `32^15*2^26<64^2*63^15`, margin `m_*=0.228473379>0.228`; window-vacuity values at `N=10^2,10^6,10^12` match within 5% `(1.15e11,4.66e26,2.60e50)`.
  8. `PROVED` (reduced-model/testbed comparator, M13): 2D SU(2) heat-kernel root bracket gives `x_B=9.010852611921`, `x_B-a_*=3.00419e-7`, `M_eff=1.000000300419`, `X(a_*)-c=3.667002e-11>0`; testbed only, no 4D transfer.
  9. `PROVED` (artifact invariants, M14): pinned consumer DAG has 52 nodes, 42 edges, 18 hypotheses, 8 ledger mappings, 9 forbidden non-implications absent, acyclic, 76 pass/0 fail; all `PROVED` nodes have empty open-input sets and all `OPEN` nodes nonempty.
  10. `OPEN`: actual 4D SU(2) Wilson `X_N(s)<=1/8192` at one pinned tuned box, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, `(H2)`, and mass gap. This rerun adds no actual-Wilson theorem or counterexample.
- **Scope.** Exact rational algebra and outward rational/Decimal-interval arithmetic over Bessel/exponential/logarithmic constants, finite-dimensional block algebra, finite graph/JSON invariants, and a 2D SU(2) comparator. Tail brackets remain `PROVED-CONDITIONAL` on exact truncated finite-slice entries; no toy/conditional/slice result is upgraded to actual 4D Wilson.
- **Constants.** `c=1/8192`; `delta=1.2207776338377108e-4`; `a_*=9.010852311502157`; `Phi_vol(c)=2.301490971685e-4`; `Phi_*(c)=2.794252352322e-5`; `2/137=0.01459854`; `V_3=0.110199189672`; `rho_0=0.432881354`; `L_0=0.567186745`; `rho_0` margin; `U(2,4)=26.16310309` vs `delta_sharp(2,4)=26.16318212`; `N_abs(beta=1)=9`; `x_B=9.010852611921`; `m_*=0.228473379`.
- **Files.** `REPORT.md`; `manifest.json` (22 SHA-256 pins, expectations, tolerances, live-doc list); `verify_all.py` (M01-M14, 172 subchecks, tamper mode); `cleanroom_math.py` (fresh directed-interval arithmetic); `run.sh`; `README.md`; `run_record.json`; `logs/clean_rerun.log`; `logs/tamper_test.log`.
- **One-line public summary.** An independent hash-pinned, pure-stdlib clean-room rerun reproduces 14 groups (172 subchecks) of tuned-box constants, sharp tails, fixed-box windows, two-sided Wilson improvement, entropic constants and consumer checks with 14/14 tamper detection and a documented sector-vector typo erratum.
- **Opening exploited -> result -> ledger status change.** Newer C01 reports (sharp two-sided compression gain, strict-margin equivalence, entropic obstruction, sharp `V_T`/AF window, beta=1 exact tables/block no-go, consumer erratum/ascent, DAG) were not independently packaged -> manifest-pinned isolated-mode harness with fresh interval library, 22 artifact hashes, per-subcheck log, run record and tamper test; 14/14 PASS, 172/172 subchecks PASS, 14/14 corruption detection -> C01-L4/L5 gain a reproducible evidence package; constants feeding C01-L1/L2/L3/L6/L7/L8 are independently re-certified; one documentation erratum in the earlier report sector-vector ordering is recorded (below); actual-Wilson targets remain `OPEN`.

---

## 1. Package, manifest, and exact dependency list

The package in this directory is deterministic and self-contained. It does not
import or execute any seed or sibling script; read-only seed artifacts are used
only for SHA-256 provenance checks, except M14 which parses the pinned
`consumer_dag.json` as data.

Entrypoints:

```sh
./run.sh                                 # hashes + M01-M14 + run_record.json
./run.sh --no-record                     # hashes + M01-M14
python3 -I verify_all.py --tamper all    # corruption test
```

`-I` isolated mode removes user site-packages and environment variables from
the import path. Exact dependencies:

- Python >= 3.9 (verified on the campaign host Python 3).
- Standard library only: `argparse`, `decimal`, `fractions`, `hashlib`, `json`,
  `math`, `os`, `platform`, `random`, `sys`, `time`.
- Local code/files: `verify_all.py`, `cleanroom_math.py`, `manifest.json`.
- No third-party packages, no network, no subprocesses, no Lean.

`manifest.json` pins 22 read-only provenance files by SHA-256: the six report seed
reports (`earlier report/025/069/081/086/097`), earlier report/005/006/007/009/016 reports and
check logs, earlier report DAG JSON and report, earlier report report, and the report C01 ledger.
Four live report documents (C01 ledger/lanes, global live ledger, slot mission) are
listed as `live_documents_unhashed` because the Chief/Deputy update them during
the wave.

`run_record.json` records Python/platform, elapsed seconds, SHA-256 hashes of
`manifest.json`, `verify_all.py`, `cleanroom_math.py`, all 22 seed-hash results,
per-check and per-subcheck PASS/FAIL results, and exit code 0.

## 2. Result matrix (M01-M14)

| ID | Rerun computation | Ledger | Label | Key independent output |
|---|---|---|---|---|
| M01 | Constants, `a_*`, multiplicity thresholds | L2,L8 | PROVED certified | `delta=1.2207776338377108e-4`, `a_*=9.010852311502157`, 6 thresholds, `a_*+ln8192=18.021765658781`, stale `...503` rejected |
| M02 | `Phi_vol`/`Phi_*` at `c` and roots | L8 | PROVED | `Phi_vol(c)=2.30149e-4`, `Phi_*(c)=2.79425e-5`, both `<2/137`; root brackets and `x_*≈2.711575e-3`, `x_crit≈9.54428e-4`; margins 63.43x/522.4x |
| M03 | Sharp two-block identity, witnesses, scan | L4,L5 | PROVED | 4 rational identity sets; witness `48/5`; two-state `1/5`; branch-2 gap `9.802e-5`; 1500 contractions 0 violations, non-vacuous |
| M04 | beta=2 `(1,1,1)`/sector sharp tails | L4,L5 | PROVED-CONDITIONAL | `r=1.005995402946e-3`, `rho=0.01611426686`, `delta=26.16318212`, ratio `4-r=3.9989940046`, `N_min` 5 vs 6, sector `delta_e=17.363974` |
| M05 | beta=1 sharp-tail table/N_abs/N_min/anchors | L1,L4,L5 | PROVED-CONDITIONAL | 24-row identity `delta_prev/delta=4-r_N`; `N_abs=9`, `N_min=(4,7,10,18)`; anchors beta=1.5 `(12;4,8,12)`, beta=2 `(15;5,9,13)` |
| M06 | Centre-sector dimensions `N=1..12` | L4,L1 | PROVED/CERTIFIED | totals match `[15,99,421,1359,3633,8470,17802,34497,62623,107745,177255,280735]`; cubic symmetry; N=4 vector `[285,192,192,192,134,134,134,96]` |
| M07 | beta=1 block-class no-go ceiling | L1 | PROVED block-class | 15-state `Tr D<=3.08467117`; `Tr D/c_0^3=2.13602683409>e^c`, `X_1>c`; not actual-Wilson counterexample |
| M08 | Two-sided Wilson-specific `U<delta_sharp` | L5 | PROVED | 15/15 strict pairs; `(2,4)`: `delta=26.16318217`, `U=26.16310309`, gain `3.023e-6`; `(1,4)`: `0.09177492` vs `0.09166146` |
| M09 | Strict-margin equivalence, identity, obstruction | L1,L2,L8 | PROVED | `q=2^34/63^8`, `rho0=0.432881354`, `L0=0.567186745`, `R_min=8`; master identity 3 spectra; boundary `X=c`; `d=3` contra `1.808585e-4>c`; two-level flip |
| M10 | Sharp `V_T`, witnesses, `beta_crit`, `T_max`, AF | L3 | PROVED | 9-row `V_T` table, `V_3=0.110199189672`, ratio `18.8073`, `32^{1/4}=2.37841423`; two T=3 witnesses; `beta_crit(3)` bracket; `T_max(1e6)=4`, `(1e12)=124`; AF const 0.23211 |
| M11 | Entropic duality, harmonic, upgrade, vacuity | L2,L8 | PROVED / abstract obstruction | Gibbs/KL overlap and gap; uniform-average identities; lower bound exact `k=2..300`; `theta_120=2.754`, loss `0.22314355`; `x=9.713835e-5<c`, `m=0.228473379>0.228`; vacuity values within 5% |
| M12 | Consumer erratum `j=11`, `R_*`, floor-safe | L8 | PROVED | `q_max=3416/3425`, `log q_max=0.002631196`; `delta10=9.892663e-4=8.104c>c`, `delta11=6.686121e-5=0.5477c<c`; `26/5` works, `5` fails, `6` works; `R_*≈5.17079`; floor-safe integer certs |
| M13 | 2D SU(2) calibrated root `x_B` | L7 | PROVED comparator | interval `Z(9.010852611920)>e^c>Z(9.010852611922)`; `x_B=9.010852611921`, shift `3.00419e-7`, `M_eff=1.000000300419`, `X(a_*)-c=3.667e-11>0` |
| M14 | Consumer DAG invariants | L8 | PROVED artifact | 52 nodes, 42 edges, 18 hypotheses, 8 ledger entries, 9 forbidden absent, acyclic, 76 pass/0 fail, labels/open-set constraints hold |

## 3. Method notes (fresh implementation, no seed imports)

- **Interval arithmetic.** `cleanroom_math.py` uses closed Decimal intervals
  with outward `ROUND_FLOOR`/`ROUND_CEILING` at 80 significant digits; `__neg__`
  and `_ln_scalar` apply directed rounding inside a high-precision context (this
  fixes context-sensitive Decimal unary-minus truncation). `exp` uses positive
  Taylor series with geometric tail; `exp(-x)` uses halving + reciprocal +
  squaring; `ln` uses power-of-two range reduction and the `2 atanh` series with
  rigorous remainder; `pi` uses Machin's formula with alternating bounds; Bessel
  `I_n` uses the positive series with geometric tail; square roots use exact
  integer `isqrt` rational brackets at scale `10^-34`.
- **Exact algebra.** All finite identities (block characteristic polynomials,
  1500-sample contraction scan, rational spectra, dimensions, integer
  certificates) use `fractions.Fraction`/Python integers, never floats.
- **Bessel tables.** M04-M05 recompute modified Bessel intervals directly from
  the positive series; tail and identity comparisons are overlapping outward
  intervals, not point samples. The beta=1 table computes `N=1..24`, and the
  anchor tables `N=1..20/21`.
- **2D comparator.** M13 encloses `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)` through
  `m=12` plus a rigorous geometric upper tail from the first omitted term.
- **DAG check.** M14 parses the hash-pinned JSON and recomputes node/edge/
  hypothesis counts, forbidden pair absence, topological acyclicity, and
  label/open-input consistency.
- **Tamper test.** `--tamper all` recursively multiplies every numeric manifest
  expectation by `1.01`; every one of the 14 checks must then fail. Final run:
  `TAMPER_TEST_PASS checks_caught=14/14` (exit 0).

## 4. Scope, ledger status, and errata

- **Ledger items moved:** C01-L4 (finite-box/character-truncation constants) and
  C01-L5 (sharp tail vs two-sided Wilson improvement) now have an independent,
  hash-pinned, isolated-mode reproducible evidence package; constants feeding
  C01-L1, C01-L2, C01-L3, C01-L6, C01-L7, and C01-L8 are independently
  re-certified. This is a reproducibility/formalization artifact; it does not
  claim new proof or counterexample results beyond the source statements.
- **Erratum found (documentation only):** in the earlier report report, the printed
  N=4 sector vector `[285,192,192,134,192,134,134,96]` for the stated ordering
  `(000),(100),(010),(001),(110),(101),(011),(111)` conflicts with cubic
  symmetry and that report's own table (`single-sector x3 = 192`,
  `pair-sector x3 = 134`). Independent enumeration and its stated ordering give
  `[285,192,192,192,134,134,134,96]`. No theorem or constant changes; the
  manifest expectation uses the corrected vector.
- **Numerical checks:** all 14 groups reproduce the reported constants within
  declared tolerances; no numerical discrepancy was found. `M12` printed
  7-digit constants (`9.892663e-4`, `6.686121e-5`) agree with the interval
  recomputation at that precision; the interval values are
  `9.892662648e-4` and `6.686121378e-5`.
- **Actual 4D SU(2) Wilson:** `X_N(s)<=1/8192` at one pinned tuned box,
  `(B_tun)`, `(B°)`, `(P)`, Smith `E`, `(H2)`, and the mass gap remain **OPEN**.
  No toy, finite-slice, conditional, or 2D comparator result is upgraded to an
  actual 4D Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
