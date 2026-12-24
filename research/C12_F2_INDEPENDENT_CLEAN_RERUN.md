# earlier report - Campaign C12 F2: Independent Clean Rerun of the C17/C12 Computational Core

## Integrator card

- **Ledger item moved:** C12-L6 (computational tests and certified checks), with cross-check certificate for C12-L2, C12-L3, C12-L5, and C12-L7. Status change: C12-L6 moves from OPEN to a delivered, hash-pinned clean-rerun package plus independent re-derivation certificate. No actual-Wilson status changes.
- **Exact claims and labels:**
  1. `PROVED` (clean replay certificate): all six report C17 seed suites, 430 checks total (S273 126 + S276 47 + S277 124 + S284 49 + S286 40 + S289 44), rerun from pinned SHA-256 copies in isolated temporary sandboxes with `python3 -I -B`: return code 0, empty stderr, expected PASS/FAIL summaries, and stdout bit-identical (SHA-256) to the six recorded logs. Replayed suite checks: 430 PASS, 0 FAIL.
  2. `PROVED` (independent re-derivation): 74 new pure-stdlib checks (groups I0-I8) pass without importing any seed script; harness integrity plus replay plus independent layers give `SUMMARY PASS=92 FAIL=0` in `the working archive report/rerun.log`.
  3. `ERRATUM` (minor, non-load-bearing, new): earlier report section 2 uniqueness proof bounds the summed `O(u_k^{-1}(1+log u_k)^M)` error by `C'' log N`; the correct order is `O((log N)^{M+1})`, which earlier report section 4(c) itself uses. The conclusion `B'=B` is unchanged because every polylog is `o(N)`.
  4. `ERRATUM` (inherited, reconciled, no new refutation): earlier report `a_k(0)=0` normalization is dropped; earlier report residual sign convention differs by non-load-bearing `2r_k`; earlier report proves the heterogeneous term is `-eps_k/u_k`; inherited and sharpened `C_v` are both valid (witness 317/100 vs 478/675); earlier report coupling-rate criterion and earlier report step-index log threshold live at different levels and are consistent.
- **Scope:** reproducibility of exact arithmetic, difference-equation identities, thresholds, and stated model-class counterexamples only. No actual 4D SU(2) Wilson estimate was computed or added. Actual-Wilson `(SI+)` / bounded moving coboundary, `B_eff <= B_L` or `= B_L`, literal L10 / `(E1)` / `(L10-NF)`, transient constancy, UV transfer, existence, and mass gap all remain `OPEN`; the conditional transfers remain `PROVED-CONDITIONAL` on the named Smith/Balaban readings and remain open in fact.
- **Constants (independently recomputed):** `c_G = 11/(3 pi^2) = 0.3715110066885718...`, `c_* = 17/(3 pi^4) = 0.0581738994432112...`, `gamma_2 = c_*/c_G^2 = 51/121` exact, `B_L/A_L = 17/(11 pi^2)`, `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`, `c_* - 0.058 = 1.738994e-4`. Moving-CFN constants: inherited `C_v = 4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)]`; sharpened `C_v = (16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`; witness values 317/100 and 478/675. Other certified values: normalization/tube gaps 1/4 and 3/10; Abel extremal `2M/v_{N-1}-M/v_0`; saturated transient partial sums `4(1-2^{-N})`, minimax 1, `4/h`; thresholds `log10 U_*` T1 = 30.032242 (L=3), 29.793447 (L=13); T3 = 420.3760 (L=13), 332.3305 (L=3); T5 = 70.895591; T4 = 28.8989, 67.4307; tube pinch 29.83707; `V_max=158.258623`; barrier `h_min=1467`; `k_*(M=32,u0=200)=0`.
- **Files:** `the working archive report/CLAIM.md`, `MANIFEST.json`, `DEPENDENCIES.md`, `rerun.py`, `rerun.log`, `REPORT.md`.
- **One-line public summary:** Six pinned C17/C12 check suites (430 assertions) replay bit-identically in isolated clean sandboxes, and 74 independent stdlib re-derivations confirm the campaign constants, identities, errata, separators, and thresholds, while all actual 4D Wilson claims remain open.
- **Opening exploited:** The six report C17 seed check suites collectively claimed 430 PASS / 0 FAIL across the moving-CFN, scalar-classification, transient, forcing, and threshold results, but had never been rerun from one hash-pinned manifest, isolated from their original working directories, or cross-checked independently against each other for constant/errata conflicts.
- **Ledger item moved:** C12-L6 delivered; cross-check evidence recorded for C12-L2/L3/L5/L7. C12-L1, C12-L4, and C12-L8 are untouched.

## 1. What was run and how

Command (pure CPython 3.9.6 standard library, deterministic):

```
python3 the working archive report/rerun.py --root . --manifest the working archive report/MANIFEST.json --log the working archive report/rerun.log
```

The harness has two layers.

**Layer 1 (isolated replay).** Before executing anything it verifies SHA-256 pins for 19 frozen inputs: six `checks.py`, six `REPORT.md`, six recorded output logs (`checks.log` for S273/S284/S286/S289; `checks_output.txt` for S276/S277), and the read-only `campaigns/report/C17/DOSSIER.md` snapshot. For each suite it copies only `checks.py` into a new empty temporary directory, runs `python3 -I -B checks.py` with a minimal fixed environment (`PYTHONHASHSEED=0`, no `PYTHONPATH`, no inherited state), and checks four things: return code 0, empty stderr, parsed `SUMMARY PASS=n FAIL=m` equal to the expected counts, and SHA-256 of stdout equal to the recorded log. For S273 it also checks that its only sandbox side effect, a written `checks.log`, equals stdout. No suite reads any input file.

**Layer 2 (independent re-derivation).** `rerun.py` implements 74 checks in groups I0-I8 from scratch, without importing any seed script or sharing its code. It uses `fractions.Fraction` for all exact rational claims and `decimal.Decimal` with a Machin-formula pi for constants. Groups cover: constants and exact identities; the two-scale and single-scale moving-CFN residual identities; the heterogeneous sign erratum; both `C_v` constants; the normalization erratum and minimax; the period-2 quadratic primitive solved from a 2x2 linear system; block drift and harmonic divergence; the sharp Abel extremal; the saturated transient orbit, minimax, and partial sums; `k_*` arithmetic; the tube-uniformity counterexample; rate frontiers; slow-forcing log-power separation; threshold roots and barrier; and cross-seed consistency statements.

## 2. Clean replay results

| Suite | Seed scope | Expected | Replayed | rc | stdout == recorded log |
|---|---|---|---|---|---|
| S273 | constants, moving CFN, classification, Abel, transient, L_min, DAG | 126 PASS / 0 FAIL | 126 / 0 | 0 | yes (SHA-256 match) |
| S276 | weighted forcing, coupling-rate (SI+), autonomy, transients, sign erratum | 47 PASS / 0 FAIL | 47 / 0 | 0 | yes |
| S277 | moving-coboundary characterization, saturated Gaussian model, C_const examples | 124 PASS / 0 FAIL | 124 / 0 | 0 | yes |
| S284 | two-scale CFN, lock removal, leading drift, slow forcing, L_min++, audit ledger | 49 PASS / 0 FAIL | 49 / 0 | 0 | yes |
| S286 | moving-coboundary equivalence, weighted containment, log-log hierarchy, thresholds, DAG | 40 PASS / 0 FAIL | 40 / 0 | 0 | yes |
| S289 | scalar reduction, automatic state coboundary, errata, saturated transient | 44 PASS / 0 FAIL | 44 / 0 | 0 | yes |
| **Total** | | **430 / 0** | **430 / 0** | 0 | 6/6 bit-identical |

Harness log result: `SUMMARY PASS=92 FAIL=0` (18 manifest/replay integrity checks + 74 independent checks). The 430 suite PASS lines are produced inside the isolated replays and verified via their summaries and log hashes; they are not counted in the 92.

## 3. Independent re-derivation highlights (74 / 74 PASS)

- **I0 constants (11):** Machin pi to 50 digits; `c_G`, `c_*`, `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`, distinctness from 0.058, and all four `A_L/B_L` witness values to 12 decimals.
- **I1 moving CFN (8):** exact residual identities on three signed rational tuples; exact `-eps_k/u_k` sign check; inherited `C_v=317/100` and sharpened `C_v=478/675` at the shared witness, sharpened strictly smaller; threshold witness `U_* >= 6/5`.
- **I2 normalization erratum (5):** alternating mean `B=11/20`, minimax gap `1/4` exact and attained at the midpoint over a rational grid; unnormalized `alpha=(0,-1/4)` solves the delta=0 coboundary; `O(u^{-1} log^{32} u) -> 0` eventually falls below the fixed gap 1/4 (log10 envelope -893.4 at `u=10^1000`).
- **I3 scalar classification (9):** period-2 quadratic primitive solved from scratch gives `alpha=(0,1/4)`, `beta=(-1/9,4/9)`, `gamma=(-92/525,52/525)` and satisfies the coboundary exactly at both parities and four deltas; block-drift plus-block sums `4,8,16,...,512`; harmonic partial sums `H_128-1=4.440899>4`, `H_1024-1=6.510151>6.4`; geometric sum bounded by 2.
- **I4 Abel lemma (4):** extremal sequence attains `2M/v_{N-1}-M/v_0` exactly (`48/5` at `M=3/5,N=8`); alternating bounded-primitive sequence obeys the bound.
- **I5 saturated transient (9):** orbit `R_k=2-2^{1-k}`, `c_k-B_L=-2^{1-k}`, partial sums `4(1-2^{-N})`, minimax 1 at `beta=1`, centered restoration, `4/h` envelope, and `k_*` checks (`k_*=0` at M=32,u0=200; grows with u0; C_r factor shifts by +10).
- **I6 frontiers and separations (16):** tube-uniform counterexample `B_eff=(2/5,1/5)` vs reference 3/10 and uniform gap 3/10 with `c_k(0)=1/20` constant; fixed-step log10 ratios 23.3489 (`eps=0.1`) and 21.3386 (`2^-10`); `alpha=1/2` tiny at 1e100 but negative log-ratio trend; boundary `alpha=1,beta=32` ratio exactly 1 and `beta=33` grows; Smith order-only ratios log10 141.30 and 65.65; slow-forcing scans `alpha=1/2` 0.6154 -> 0.7109 -> 0.7982, `alpha=1` 0.2662 near c/A=0.2450, `alpha=2` 0.0760 -> 0.0298; unweighted alpha=2 sum 23.10 -> 124.79; weighted/unweighted strict separation.
- **I7 thresholds and barrier (7):** T1 30.032242 / 29.793447; T3 420.3760 / 332.3305; T5 70.895591; T4 28.8989 / 67.4307; tube pinch 29.83707; `V_max=158.258623`; barrier `S_lo(1466)=0.25007386>1/4`, `S_hi(1467)=0.24997155<1/4`.
- **I8 cross-seed consistency (5):** constants identical; errata non-conflicting; strict level separations; weighted vs unweighted moving criteria reconciled; slow-forcing log-power frontier reconciled.

## 4. Cross-seed conflict and erratum matrix

| Item | Seeds involved | Rerun verdict | Evidence |
|---|---|---|---|
| `a_k(0)=0` normalization dropped | S273, S277, S284, S289 | Consistent; exact minimax gap 1/4 blocks any normalized primitive | I2; S273/S284 checks |
| `-eps_k/u_k` heterogeneous sign | S276 vs older CFN equation | S276 confirmed; earlier report notes earlier report sign typo differs by `2r_k`, non-load-bearing | I1.4; S276/S286 checks |
| `C_v` inherited vs sharpened | S273/S277 vs S286 | Not a conflict: both valid; sharpened constant strictly smaller (478/675 < 317/100) under its tighter step margin | I1.5-I1.7 |
| Uniqueness error summability | S273, S284, S277 vs S286 | Non-summable `O(log^{M+1} N)=o(N)`, uniqueness survives; S286 section 2 line `C'' log N` is a minor wording slip (new `ERRATUM`, no conclusion change) | I8.2; S284 F1-F2; S286 section 4(c) |
| Weighted summability vs unweighted moving coboundary | S273, S277, S286 | Different criteria, both exact: `alpha=2` weighted bounded but unweighted partial sums diverge, so no bounded moving primitive; consistent | I6.15-I6.16; I8.4 |
| Slow forcing thresholds | S276 vs S284 | Different variables: S276 coupling-rate `omega(v)` integral criterion (`(log v)^{-p}` integrable iff p>1); S284 step-index `(log(k+e))^{-alpha}` survives at alpha=1, exits for alpha<1. `1/log k` survives and `1/loglog k` exits in both readings | I6.12-I6.14; I8.5 |
| Sharp vs generic cohomology Lipschitz bounds | S273 vs S289 | Consistent: S273 `1-rho^2` bound is sharper for quadratic class; S289 generic Lipschitz bound remains valid | I1/I3; S273/S289 |
| Saturated transient minimax | S273, S277, S284, S286, S289 | Minimax 1 requires the k-to-infinity limit; all seeds that state it include the limit or approximate it to within margin | I5.4; S286 section 7 note |
| Barrier `h_min` | S286 (inherited earlier report) | Corrected 1467 reproduces; older 417 remains superseded | I7.7 |

No seed suite failed and no load-bearing constant or theorem statement was refuted. The only new finding is the non-load-bearing `C'' log N` wording slip in earlier report section 2; the correct polylog order is stated there in section 4(c) and does not change uniqueness.

## 5. Ledger status change and what this does not prove

- **C12-L6:** OPEN -> delivered clean-rerun package (`PROVED` reproducibility certificate): hash-pinned manifest, exact 19-file dependency inventory, isolated bit-identical replay of all 430 suite checks, 74 independent re-derivations passing, one runnable command.
- **C12-L2 / C12-L3 / C12-L5 / C12-L7 cross-walk:** the computational core of these items is independently confirmed in its stated abstract/model-class scope; their ledger statuses and any theorem-standing changes remain for the Chief and are not silently promoted here.
- **C12-L1 / C12-L4 / C12-L8:** untouched by this package.
- **Actual 4D SU(2) Wilson:** all actual-Wilson targets remain `OPEN`. This package certifies arithmetic and reproducibility only; it does not supply `(SI+)`, a Wilson moving coboundary, `B_eff`, `(E1)`, UV transfer, existence, or mass gap.

## 6. Dependency and reproducibility inventory

The exact 19-file SHA-256 table, per-suite stdlib imports, sandbox side effects, expected counts, and suite-to-claim map are in `the working archive report/DEPENDENCIES.md`; the machine-readable source is `the working archive report/MANIFEST.json`. Each seed script reads no files; `S273` writes only `checks.log` in its sandbox. The package was verified on CPython 3.9.6 with no third-party packages and no network access. The captured clean-run log is `the working archive report/rerun.log` ending in `SUMMARY PASS=92 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
