# Integrator card

- **Role:** Formalization/Reproducibility 2, Campaign C09 (strong-coupling polymer positivity and crossover).
- **Exact claims and labels:**
  1. **Clean-room rerun verdict (`PROVED`, computational/reproducibility).** All 11 pinned campaign key-check scripts rerun from fresh isolated copies (SHA-256 lockfile; minimal environment; `python3 -B`) exit 0 and reproduce their committed artifacts exactly (0 JSON/text diffs after ignoring volatile runtime keys): finite rational certificate plus statement-fidelity audit (`ALL ASSERTIONS PASS`, `AUDIT PASS (38 checks)`), loop-gas/local-criteria checks (`PASS=36 FAIL=0`), seam-link checks (`ALL ASSERTIONS PASS`), consumer profile certificate and scope audit (`ALL ASSERTIONS PASS`, `50/50 PASS`), consumer DAG checks (`114 checks`, `fails=0`), degree-2 tail certificate, seed profile certificate, parity/interval checks, and F=18 cap arithmetic (`PASS=15 FAIL=0`).
  2. **Independent fresh-code re-derivation (`PROVED`, exact arithmetic).** `independent_rederive.py` imports no seed module and passes **56/56** checks from raw definitions: degree-2/3/4/6 link matching, the `R(t)` obstruction polynomial, unweighted entropy witness/ratio, exact `Fraction` Bessel enclosures and `B_deg2` bracket, 78-cube graph adjacency/degrees, independence polynomial `P_78`, exact rational Sturm chain and `r_min` bracket, crossover `w_cube(2.2) > r_min`, consumer-certificate totals/margins/gap/portal/Borel thresholds, and F=18 cap census arithmetic. No mismatch or erratum was found in any accepted key computation.
  3. **Corruption/negative tests (`PROVED`, harness sensitivity).** Both planted mutations are detected: `P_78` coefficient `7332 -> 7333` gives nonzero exit with `AssertionError`; cap aggregate denominator `27 -> 26` gives exit 1 with a `FAIL aggregate conn = 11491264/27` line.
  4. **Scope fidelity (`OPEN` residual unchanged).** This package certifies only the reproducibility of fixed-coupling SU(2) polymer/sheet and profile arithmetic, finite graph/polynomial/Sturm core, and conditional consumer boxes. It reproduces the inherited support-count counterexample (`6*5^(n-1)` false at `n=2`: exact `C(6,2)+6*15=105 > 30`) and therefore claims only the arithmetic formula value `B_deg2 = 1.538812106141575e-5`, not an all-order domination proof. The weighted seam/mixed-`k` tail, finite-shell completeness, crossover, and actual 4D SU(2) Wilson `E`/mass gap/continuum remain `OPEN`.
- **Scope:** independent clean-room replay, hash-pinned manifest, dependency list, and fresh-code arithmetic re-derivation; no new proof lane, no governance audit, no scouting.
- **Constants reproduced:** `L(k,k)=2^k/(k+1)`; seam table incl. `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L((2,.)^6)=4832/63`, all-twos `r=2..6`: `4/3, 8/3, 8, 1088/45, 4832/63`; `R(1)^2=3`, `R(t+1)^2>4R(t)^2`, `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`; `N_4=20446719959719867318272 > 3*5^23=35762786865234375`; `sum h_{2..24}=0.0284622410123`, `5 sum h<1`, `B_deg2 upper=1.538812106141575e-5 < 1.54e-5`; `P_78=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (`532956` sets), 78 vertices / 1062 edges / degrees `{22:12,24:48,34:6,42:12}`, `r_min in [2419025249351048/10^17, 2419025249351137/10^17]` (`0.024190252493511`), `w_cube(2.2) >= 0.040165819655 > r_min`, `w_cube(14)/r_min >= 84.9431`; corrected conditional box total `0.014991710658`, margin `8.289342e-6`, `T_0=11608`, gap `>=5.8356204651e-5` (at `beta=0.556`: margin `5.334611e-5`, `T_0=11626`); profile infeasibility intervals `129` at `beta=557/1000`, `89` at `beta=11/10`; tail infeasibility `33` (odd, `mu=4.55`) and `27` (even, `mu=4.70`); `U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882` (`n_crit=783`), `beta_eff=e^20/8 >= 6.064565e7`, `beta_eff/beta_* >= 2.7566204e7` at crossover (`raw e^20/2/2.2 >= 1.102648e8`); Borel known `57453578057/21917218111488000`, cumulative `-33016720`, thresholds `-412709/524288` and `-57453578057/20901888000`; F=18 cap pairs `4056`, `k0sum=31632`, aggregate `11491264/27`, same-profile weights `{260/27, 3}`.
- **Files:** `REPORT.md`; `CLAIM.md`; `cleanroom_rerun.py`; `independent_rederive.py`; `rerun_all.sh`; `manifest.json`; `lockfile.sha256`; `dependencies.md`; `rerun.log`; `rerun_summary.txt`; `independent_rederive.json`; `independent_rederive.log`; `clean_room/` (ephemeral sandbox).
- **One-line public summary:** Independent clean-room replay, SHA-256-pinned manifest, corruption-tested harness, and 56-check fresh-code re-derivation confirming the campaign's exact link-matching, entropy, Bessel-tail, 78-cube Sturm, and conditional profile arithmetic.
- **Opening exploited:** the accepted earlier-wave C09 certificate suite (finite rational certificate plus statement-fidelity audit, loop-gas/local-criteria checks, seam-link checks, consumer certificates and DAG checks) and the earlier degree-2/parity/cap census seeds.
- **Ledger item moved:** C09-L6 (exact cube/link/graph polynomial/Sturm enumeration and certified tail majorants; primary) and C09-L3 (exact multi-sheet entropy/amplitude enumeration and link-matching; co-primary) - reproducibility evidence moves from single-run accepted reports to an independently rerun, hash-pinned, corruption-tested executable manifest with 11/11 jobs and 56/56 fresh derivations passing. `C09-L6`/`C09-L3` mathematical residuals remain `OPEN`.

---

## 1. Opening -> result -> ledger status change

| Opening / seed | Result delivered | Ledger status change |
|---|---|---|
| Accepted earlier-wave exact certificate, seam-link, loop-gas, consumer certificate/DAG, and cap-census check scripts available only from single-run logs | 11 pinned scripts copied to a clean sandbox (29 files SHA-256-locked, one documented two-line path patch in a clean copy of the matching evaluator), rerun in minimal environment, all exit 0 and reproduce committed artifacts exactly (0 diffs) | C09-L6/C09-L3 reproducibility sub-row changes from "reported accepted" to "independently rerun from pinned fresh copies, artifact-identical" |
| Inherited exact constants asserted in prose and logs | Fresh-code 56-check re-derivation matches every campaign-critical constant exactly; Bessel high/low enclosures bracket `B_deg2`; Sturm chain independently confirms 8 simple positive roots and `r_min` isolation | arithmetic core of C09-L6/C09-L3 confirmed by a second independent implementation; no erratum |
| Harness trust assumption | 2/2 planted mutations detected (nonzero exit / FAIL line); manifest records exact commands, env, SHA-256s, exit codes, runtimes, diff counts | reproducible evidence is falsifiable and machine-checkable |
| Inherited support-count bound `6*5^(n-1)` known false | Replayed arithmetic `C(6,2)+6*15=105 > 30`; report explicitly does not promote `B_deg2` formula value to an all-order bound | C09-L1/L6 residual gaps and actual-Wilson `OPEN` unchanged |

## 2. Clean-room method

`cleanroom_rerun.py` (pure Python 3.9.6 stdlib):

1. Deletes and rebuilds `clean_room/`; copies the 29 pinned source files from the live tree into `clean_room/sandbox/` preserving relative positions (seed scripts, line-locked reports, the boundary-class cache, and the F=18 cap table), creating output directories in the sandbox only. The live seed tree is never written.
2. Writes `lockfile.sha256` (29 entries). Each manifest entry records source path, sandbox path, bytes, source SHA-256 and sandbox SHA-256.
3. Applies one documented sandbox-only patch: a clean copy of the matching evaluator had two absolute `sys.path.insert` lines; the sandbox copy rewrites them to `__file__`-relative paths. The unified diff, original and patched SHA-256s are in `manifest.json["patches"]`; no logic is changed.
4. Runs each job as `python3 -B <sandbox script>` with `cwd=<script dir>` and environment limited to `PATH`, `HOME=<sandbox home>`, `TMPDIR=<sandbox tmp>`, `LC_ALL=C`, `LANG=C`, `PYTHONDONTWRITEBYTECODE=1`, `PYTHONHASHSEED=0`, `PYTHONIOENCODING=utf-8`.
5. Checks exit code, expected stdout summary lines, stderr clean, and canonical JSON/text equality against the committed seed artifact (only `runtime_sec` in the rational certificate JSON is ignored as volatile). The seed profile certificate log comparison is exact text; all other artifact comparisons are exact JSON, including the regenerated statement-fidelity audit, seam-link checks, consumer certificate table, scope bundle, consumer DAG summary, and degree-2 certificate.
6. Runs two corruption tests on copies outside the sandbox and requires detection.
7. Invokes `independent_rederive.py`, merges its JSON into `manifest.json`, writes `rerun.log` and `rerun_summary.txt`. Entrypoint: `./rerun_all.sh`.

## 3. Clean-room rerun results (authoritative snapshot in `manifest.json`)

| Job | Script | Exit | Runtime (s) | Summary / artifact |
|---|---|---|---|---|
| finite-certify | `certify.py` (finite certificate) | 0 | 4.57 | `SUMMARY: ALL ASSERTIONS PASS`; certificate JSON exact (ignoring `runtime_sec`) |
| fidelity-audit | `audit.py` (statement-fidelity audit) | 0 | 0.27 | `SUMMARY: AUDIT PASS (38 checks)`; audit JSON exact |
| loopgas-checks | `checks.py` (loop-gas/local criteria) | 0 | 4.82 | `SUMMARY PASS=36 FAIL=0`; summary JSON exact |
| seam-checks | `checks.py` (seam-link algebra) | 0 | 67.84 | `SUMMARY: ALL ASSERTIONS PASS`; checks JSON exact (PASS 4b, PASS 6 seen) |
| consumer-cert | `consumer_cert.py` (profile certificate) | 0 | 44.25 | `line-lock checks: 22/22 PASS`; table JSON exact |
| scope-audit | `scope_audit.py` (scope audit) | 0 | 0.10 | `50/50 PASS`; bundle JSON exact |
| dag-checks | `checks.py` (consumer DAG) | 0 | 30.29 | `SUMMARY checks=114 fails=0`; summary JSON exact |
| deg2-cert | `degree2_certificate.py` (degree-2 tail) | 0 | 0.82 | prints certificate JSON; certificate JSON exact |
| seed-profile | `certify.py` (seed profile certificate) | 0 | 17.28 | profile certificate log exact text reproduction |
| parity-checks | `exact_checks.py` (parity/interval checks) | 0 | 4.61 | `SUMMARY: ALL ASSERTIONS PASS` (15 PASS / 0 FAIL) |
| caps-checks | `checks.py` (F=18 cap arithmetic) | 0 | 0.70 | `SUMMARY: PASS=15 FAIL=0` |

Totals from `manifest.json["summary"]`: **11/11 jobs PASS**, 0 artifact diffs, **2/2 corruption tests detected**, **independent re-derivation 56/56 PASS**, overall **PASS**, total runtime 270.57 s (runtimes vary with machine load; exit/artifact verdicts are deterministic).

Corruption tests:
- Finite-certificate copy with `P_78` coefficient `7332 -> 7333`: exit 1, `AssertionError` in stderr, detected.
- Cap-arithmetic copy with expected aggregate denominator `27 -> 26`: exit 1, `FAIL aggregate conn = 11491264/27`, detected.

## 4. Independent fresh-code re-derivation (`independent_rederive.py`, 56/56 PASS)

Written from raw definitions, importing no seed module:

- **Links (10 checks):** inclusion-exclusion matching count equals direct labelled-corner matching enumeration on all 76 test vectors with at most 8 corners; degree-2 identity checked for `1<=k,l<=24`; 11-entry seam table exact; all-twos `r=2..6` exact; same-degree/same-total vector dependence `L(2,2,2)=8/3`, `L(1,2,3)=2`, `L(1,1,4)=0`; anomaly `(8/3)^2>(4/3)^3`; `R(1)^2=3`; exact identity `R(t+1)^2/R(t)^2 = 4 + 4P(t)/B(t)^2` for `t=1..8`; monotonicity `R(t+1)^2>4R(t)^2`; `P(1+u)` coefficients all positive `[9900,37980,56439,42352,17094,3540,295]`.
- **Entropy (6 checks):** `N_4` witness and `3*5^23`; exact successor ratio `(k+1)^12 k^6` for `k=1..60`; ratio `>5^6` for `k>=4`; factorial lower bound `k! 3^k >= k^k` for `k=1..300`; support-count counterexample `105>30`.
- **Degree-2 tail (7 checks):** `I_1(0.539)` interval; `sum h_{2..24}` lower/upper bracket around `0.0284622410123`; `5 sum h_hi=0.142311205 < 1`; tail ratio `0.038447 < 1/2`, `t_0=3.128e-26`; exact upper bound `B_upper=1.538812106141575e-5 < 1.54e-5`; `B_lower_trunc < B_upper` exact; the earlier-wave printed value agrees to `<1e-19` relative. (Fresh code uses `M=30`; the seed degree-2 certificate uses `M=28`; the high-precision bracket and formula value coincide at printed precision.)
- **Graph/Sturm (14 checks):** root cube 12 links; 78 neighbours; overlap histogram `{1:60, 4:18}`; degrees `{22:12,24:48,34:6,42:12}`; 1062 edges; `P_78` coefficients; 532956 independent sets; squarefree Sturm chain; 8 simple positive roots; `0` roots in `(0,lo)`, exactly `1` in `(lo,hi)`; `Q(0)=1, Q(lo)>0, Q(hi)<0`; midpoint `0.024190252493511`; `u(2.2) >= 0.4644790253`, `w_cube(2.2) >= 0.040165819655 > r_min`; `w_cube(14) >= 2.054804` and ratio to `r_min` upper `84.943471 > 84.9431` (seed consumer value `84.943129`).
- **Consumer arithmetic (15 checks):** exact Fraction reimplementation of the profile rows, `T_0` binary search, log gap, interval infeasibility subdivision, E portal and Borel arithmetic reproduces every value listed in the Integrator card, including `T_0=11608`/`11626`, infeasibility interval counts `129/89/33/27`, `U(783)<2/137<U(782)`, `beta_eff=6.064565e7`, ratios `2.7566204e7` (effective) and `1.102648e8` (raw), and both exact Borel thresholds.
- **Caps (3 checks):** from the raw F=18 cap table: 4056 pairs, `k0sum=31632`, aggregate `11491264/27`, same-profile weights `{260/27, 3}`.

## 5. Errata, limits, and inherited scope

- No new erratum: all 11 scripts and all 56 independent checks agree with the accepted constants.
- The inherited support-count claim `<=6*5^(n-1)` remains false (`n=2`: `105>30`); `B_deg2` is reproduced only as the arithmetic value of `(24/5) sum (5 h_k)^6/(1-5 h_k)` with the certified tail, i.e. the embedded all-degree-2 sector formula, not an all-order domination theorem.
- The Lean core and its recorded compile transcript are hash-pinned and audited by the rerun statement-fidelity audit (`AUDIT PASS (38 checks)`); Lean is not recompiled in this lane (Lean queue discipline, no Mathlib). The rerun does not alter any theorem label or actual-Wilson status.

## 6. Reproduction

```sh
./rerun_all.sh        # rebuilds sandbox, reruns 11 jobs + 2 corruption tests + 56 independent checks
# or directly:
python3 -B cleanroom_rerun.py
python3 -B independent_rederive.py
```

Outputs regenerated by the rerun: `manifest.json`, `lockfile.sha256`, `rerun.log`, `rerun_summary.txt`, `independent_rederive.json`, `independent_rederive.log`, and `clean_room/` sandbox artifacts. Dependencies are listed with exact SHA-256s in `dependencies.md` and `lockfile.sha256`; runtime is Python 3.9.6 standard library only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
