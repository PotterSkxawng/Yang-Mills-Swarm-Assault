# Independent Clean-Rerun Package for the C17 Exact Series, Borel-Jet, Orbit, and Legal-Torus Constants

## Integrator card

- **Exact claims / labels:**
  - `PROVED` (exact rational replication, finite algebra): a standalone pure-stdlib `Fraction` engine reproduces from definitions the corrected earlier working reports campaign constants: old and corrected series through `beta^18`; Borel-Stokes jet `Q0..Q3 = pi*A_N`; missing even-spin sectors; and the full corrected cost<=18 connected-odd values. Canonical constants reproduced: full `beta^18 = -7963164917/547930452787200`; full cost<=18 Borel jet `Q0=-38000400`, `Q1=-1831151992`, `Q2=-21234143413`, `Q3=-629276828575/6`, `G0=1124746`, `G1=-29498956`; cost-18 even-spin sector `Q=(-3860480,-202691584,-2556370816,-41130808256/3)`, `G=(124512,-3517312)`; cumulative leading-log numerator `K=38,000,400`; Stokes ratio `E_u/(2C_log)=228893999/9500100`; leading lateral-jump magnitude `76,000,800`; quadratic Sturm discriminant `-3102129929005353536`. All `Q0,Q1,Q2<0`; no finite-order cancellation in the known connected-odd cost<=18 sector.
  - `PROVED` (exact read-only table reconstruction, finite audit): 35-check audit reconstructs the 397-orbit / 20,672-support cost-18 inventory end-to-end from the raw orbit list (393 connected + 4 cube-bubble disconnected orbits), spin-reduce results, 17 reduced-DSU fallbacks, and the five monomial amplitude sums `10/243 (448)`, `29/1296 (240)`, `7/1152 (112)`, `3/32 (2304)`, `275/512 (17568)`; new cost-18 `K=3,860,480`; beta^18 lead `36757/32614907904`; reproduces full `beta^18`. Cross-checks the independent 393-orbit enumerator representative list (20,528 connected supports), the 128 closed negative area-32 supports table (`-2^-31`), and all nine published even-spin missing-monomial sums.
  - `PROVED` (reproducibility package): a runnable SHA-256-pinned manifest (73 pinned inputs, exact dependency/runtime list, 17 steps) passes pre/post input-hash verification, runs the independent engine and table audit in a fresh scratch engine directory with no repo imports, runs read-only seed certificates from the repo and two writing certificates in an isolated sandbox copy, and yields an overall PASS summary with zero seed-file changes.
- **Scope:** finite strong-coupling spin-network / formal Borel algebra on the `8^4` torus and finite torus orbit/combinatorial checks. No actual 4D SU(2) Wilson existence, `(H2)`, mass-gap, `O4c`, or continuum theorem is proved or refuted. Inherited caveats (exact finite enumerations, connected-odd scope, finite-torus channels) are preserved.
- **Constants:** see above; also old cost<=18 jet `(-32035216,-1531579704,-17612915901,-172458078429/2)`; corrected cost<=16 jet `(-10477264,-457158936,-4768567617,-42041037681/2)`; partial cost<=18 `(-34139920,-1628460408,-18677772597,-182338404021/2)`; missing cost<=16 sector `(-2104704,-96880704,-1064856696,-4940162796)`; area-16 sum `15007/4096`; area-18 sum `41081/16384` (positive-only `41089/16384`); 2,197 orbits / 122,029 supports.
- **Files:** `CLAIM.md`, `manifest.json`, `src/independent_rerun.py` (96-check standalone engine), `src/audit_tables.py` (35-check read-only table audit), `src/build_manifest.py`, `src/run_rerun.py`, `logs/rerun_summary.json`, `logs/rerun_summary.log`, `logs/independent_rerun.log`, `logs/audit_tables.log`, per-step logs `logs/step_*.log`, `REPORT.md`.
- **One-line public summary:** A hash-pinned manifest cleanly reruns the C17 corrected series/Borel-jet/orbit/legal-torus computations from scratch, independently reproducing the full corrected cost<=18 `beta^18`, Borel jet, cumulative `K=38,000,400`, and the 397-orbit/20,672-support cost-18 inventory, with all 17 steps passing and seed files untouched.
- **Opening exploited:** the corrected connected-odd series/Borel-jet and cost-18 completion artifacts left the campaign constants split across several certificates with an earlier manifest never executed; this lane turns them into one runnable clean rerun with exact dependencies and independent recomputation.
- **Ledger item moved:** exact rational/interval engine and independent replication of all earlier working reports constants (`C17-L6`) - clean-rerun deliverable closed (`PROVED` finite replication; exact constants match the campaign's canonical values).

## 1. Opening -> result -> ledger change

The corrected C17 chain (boundary-support series and jets; the even-spin counterexample; the corrected cost<=16 jet; the cost-18 connected-odd completion; closed-support negativity and legal-torus exclusions) had grown into many separate scripts, tables, and logs. Earlier clean-rerun packaging covered only the old boundary-support constants and was never executed, while the corrected cost-18 completion existed only as unreported working artifacts at first.

Result: a fresh clean-rerun package with (i) a standalone 96-check independent engine, (ii) a 35-check read-only reconstruction of the 397-orbit cost-18 inventory, (iii) a SHA-256-pinned manifest and dependency list, and (iv) a runner that verifies inputs before and after, isolates writes in a scratch sandbox, and logs PASS/FAIL for all 17 steps. The canonical full cost<=18 constants (`beta^18=-7963164917/547930452787200`, `K=38,000,400`, `Q0=-38000400`, `Q1=-1831151992`, `Q2=-21234143413`, `G0=1124746`, `G1=-29498956`, `E_u/(2C_log)=228893999/9500100`) are independently reproduced exactly. Ledger `C17-L6` moves from in-progress replication to a closed finite clean-rerun deliverable; all downstream C17 claims can cite this package as their reproducibility base.

## 2. Independent engine (96 checks, fresh scratch directory, no repo reads)

`src/independent_rerun.py` is pure Python 3 stdlib (`fractions.Fraction`, integer arithmetic only; no seed imports, no file reads). It is copied alone into a fresh temporary directory and executed there. Sections:

1. **Exact Bessel-ratio series through `beta^18`.** Recomputes `rho_{1/2}, rho_1, rho_{3/2}` from `I_{n+1}/I_1`, then:
   - old boundary-support series `beta^4..18` (including old full `beta^18=-5694677477/547930452787200`);
   - corrected connected-odd cost<=16 series (`beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`);
   - corrected partial cost<=18 `beta^18=-8580682517/547930452787200`;
   - full corrected cost<=18 `beta^18=-7963164917/547930452787200` with cost-18 leading sum `36757/32614907904`.
2. **Exact Borel-Stokes jet `Q_N=pi*A_N` (`N=0..3`) and raw series `G0,G1`.** Reproduces old cost<=16/18, missing even-spin cost<=16, corrected cost<=16, corrected partial cost<=18, cost-18 even-spin sector, and full corrected cost<=18 values listed in the card; verifies each `Q0=-K` per cost-18 monomial (`40960, 37120, 16128, 387072, 3379200`; total `3860480`) and cumulative `K=38000400`.
3. **Descendants, Stokes ratios, Sturm discriminants.** Exact composition descendants for `log(1+G)`, `G/(1+G)`, `2G/(1+G)^2`; Stokes ratios and leading magnitudes `20954528` (corrected<=16), `68279840` (partial<=18), `76000800` (full<=18); discriminants old18 `-2168132132522229312`, corrected16 `-190698041836627008`, partial18 `-2449377997494651456`, full18 `-3102129929005353536` - all negative with `Q2<0`, certifying a negative quadratic Stokes prefactor for every `beta>0`.
4. **Finite combinatorial/amplitude constants.** Area totals 2,197 orbits / 122,029 supports; area-16 `15007/4096`; area-18 `41081/16384` with positive-only `41089/16384` and negative Mobius contribution `-1/2048`; 576 edge-manifold orbits (572 positive orientable + 4 negative nonorientable); 128 closed area-32 supports of amplitude `-2^-31` (leading `-2^-63`); legal `L=8` projective-flat floors action 12 and `2L^2=128`; exact rational boundary-layer bounds `1027<q<1028`, `D(1027)>2/137>D(1028)`; mixed family amplitudes `A=10/81`, `B=3/256`, `C=35/216`, `D=27/1024`.
5. **Corruption self-tests.** Four deterministic mutations (drop/sign-flip a cost-18 monomial, shift area-16 amplitude, drop a missing cost<=16 monomial) must change the target coefficients; all are rejected.

## 3. Read-only table audit (35 checks)

`src/audit_tables.py` independently reconstructs the cost-18 connected-odd inventory from raw tables with exact `Fraction` arithmetic (no writes):

- `cost18_amplitudes.csv` has 393+4=397 rows, contiguous `idx 0..396`, total orbit size 20,672; every row satisfies `weighted = amplitude * orbit_size`; five monomial aggregates match `10/243 (448)`, `29/1296 (240)`, `7/1152 (112)`, `3/32 (2304)`, `275/512 (17568)`; per-monomial `K` sums to `3,860,480`; cumulative `K=38,000,400`; beta^18 leading `36757/32614907904`; full `beta^18=-7963164917/547930452787200`.
- Reconstructs rows 0..392 from the 393-orbit pair inventory + `cost18_sr.jsonl` (376 resolved) + `cost18_fails_reduced.jsonl` (17 fallback), and rows 393..396 from the four cube-bubble disconnected orbits (`1/216` on `(1,10),(2,4)` and `0` on `(1,16),(2,1)`; 48+96 supports); matches every CSV row exactly.
- Cross-checks the independent 393-line orbit-representative enumerator (connected supports sum 20,528 with matching per-monomial counts), the closed-negative-support certificate metadata (2 orbits x 64 = 128 supports, `-2^-31`, 32 faces), and all nine published even-spin missing-monomial sums.

## 4. Runnable manifest and exact dependency list

`manifest.json` pins 73 input files by SHA-256 and byte count, pins the four package scripts, and records:

- **Runtime / dependencies:** Python 3 stdlib only (`fractions`, `math`, `csv`, `json`, `hashlib`, `subprocess`, `tempfile`, `shutil`, `ast`, `concurrent.futures`); no external packages, no network, no compiler required for the rerun (seed C enumerators are pinned, not rebuilt).
- **Writes:** only `logs/` plus a fresh temporary scratch directory. The independent engine and table audit copy to a scratch engine directory; the two seed certificates that write inside their own work directories run from an isolated sandbox file copy; every pinned repo input is hashed again after the run and must be unchanged.
- **Steps (17):** standalone independent engine (96 checks); read-only table audit (35 checks); seed certificates for the series ledger and legal-torus extras, the even-spin combinatorial certificate, the cost<=18 jet, Mobius sign audit, edge-manifold scan, cost-20 audit, parity/PSD checks, 51 rational boundary-layer checks, the chief corrected cost<=16 audit (42 checks), the corrected cost<=18 jet certificate, legal-torus checks, orbit/closed-negativity checks, the cost-18 completion checks (23 checks), and the corrected Borel certificate (95 checks).

## 5. Clean rerun result

`python3 src/run_rerun.py` from the work directory executes all 17 steps concurrently in fresh scratch/sandbox directories, with pre/post SHA-256 verification. Result (`logs/rerun_summary.log` and `logs/rerun_summary.json`):

- 73/73 pinned input hashes match before and after the run.
- All 17 steps PASS (rc=0, all expected markers present): independent engine `INDEPENDENT RERUN: ALL 96 CHECKS PASS`; audit `TABLE AUDIT: ALL 35 CHECKS PASS`; all 15 seed certificates pass with their documented markers (including 224 even-spin combinatorial checks, 51 rational boundary-layer checks, 22 cost-20 audit checks, 23 cost-18 completion checks, 95 corrected Borel-jet checks, and the orbit/closed-negativity certificate).
- Final wall time: 19.94 s on an unloaded host; `OVERALL: PASS` in `logs/rerun_summary.log`; full machine-readable per-step commands, exit codes, elapsed times, expected markers, and logs are in `logs/rerun_summary.json`.
- Resource note: an intermediate run under heavy host contention timed out only the orbit/closed-negativity sandbox step at a 300 s cap; the manifest now uses generous per-step caps (up to 1200 s) and the clean rerun above passed with all steps well within them.

## 6. OPEN items and scope guards

- `OPEN`: actual 4D SU(2) Wilson existence, `(H2)`, mass gap, `O4c`, mass-gap routeI; all-order Borel cancellation/resurgence beyond the finite cost<=18 jet; area-20 and higher corrected coefficients; general legal-torus `2 in V_crit(L)` outside the finite/projective-flat sectors; all-area closed-support sign classification.
- No finite spin-network, Borel-jet, finite-torus, or model result in this package is presented as an actual 4D SU(2) Wilson theorem. The negative closed-support counterexample and legal-torus floors keep their exact finite scope.

## 7. Reproduction

```
python3 src/build_manifest.py      # regenerate manifest.json (pins current inputs)
python3 src/run_rerun.py           # full clean rerun: hash checks, 17 steps, logs/
python3 src/run_rerun.py --no-seed # standalone scratch engine + table audit only
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
