# Clean-room reproducibility core for the all-compact-simple-group lift atom

## Scope and status

This note records a clean-room reproducibility core for the finite and rational part of the `ALL_G_LIFT` atom: the extension of an SU(2)-fundamental construction and gap to every compact simple gauge group. The result is a reproducibility and finite-algebra layer only. It is not an actual 4D Wilson theorem, not a continuum or mass-gap theorem, and not a Clay submission. `ALL_G_LIFT` remains **OPEN** at actual-Wilson scope; it is a scoped non-leaf all-groups lift row and is not needed for the SU(2) `CLAY_SU2` cut. No actual-Wilson row is promoted.

Labels used below: **PROVED** for finite/rational/reproducibility facts checked by exact arithmetic or kernel inspection; **OPEN** for actual-Wilson targets.

## Pinned snapshot and environment

A 48-file snapshot of inputs, checkers, logs, and seeds is pinned by SHA-256 in a machine-readable manifest. Combined artifact digest:

`a10c97dd16ccccbe4b225f1b033a2a1c868b1bf647f3a4e4090d56b6eb7b5d52`

The snapshot covers 1,361,623 bytes, and the frozen opening ledger is pinned at SHA-256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`. Runtime pins: CPython 3.9.6, pure standard library, no network, no version-control commands, sanitized environment (`PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONDONTWRITEBYTECODE=1`). Stdout normalization is CRLF to LF plus elapsed-time literals replaced by a placeholder. At validation time every pinned input matched the manifest; only the live campaign board was allowed to drift and was not needed by any checker.

## Deterministic replay of seven pinned finite/rational cores

Each pinned checker is rerun twice in a fresh isolated copy of the snapshot tree, in a directory that is deleted after each run. Replayed stdout is required to match the recorded SHA-256 digest, the exact expected summary line, the expected pass/fail counts, and a strict write whitelist (only declared output files of two checkers; every other write fails the replay).

| Pinned core | Exact summary | stdout SHA-256 prefix | PASS/FAIL |
|---|---|---|---|
| repaired proof-graph core | `SUMMARY PASS=42 FAIL=0 TOTAL=42` | `84c6620fd53fc001` | 42 / 0 |
| exact group-table certificate | `SUMMARY PASS=198 FAIL=0 TOTAL=198 CORRUPTION_CONTROLS=12` | `e0376a201b171239` | 198 / 0 |
| adversarial audit of leading claims | `SUMMARY PASS=77 FAIL=0 TOTAL=77` | `22b03b0517f7a7c2` | 77 / 0 |
| hostile errata audit | `SUMMARY PASS=116 FAIL=0 TOTAL=116` | `edf47932bf025285` | 116 / 0 |
| consumer bridge and constants | `SUMMARY PASS=191 FAIL=0` | `1dd2ae54f57b08ea` | 191 / 0 |
| finite-core certificate | `SUMMARY PASS=87 FAIL=0 TOTAL=87` | `982a845416bd445a` | 87 / 0 |
| from-scratch exact re-derivation | `SUMMARY PASS=74 FAIL=0 TOTAL=74` | `acdcc99b80eca891` | 74 / 0 |

Aggregate: 785 PASS and 0 FAIL per pass, 1,570 assertions across the two passes, with every stdout digest identical between the two runs and equal to the manifest record. The replay harness itself reports `SUMMARY PASS=54 FAIL=0 TOTAL=54`.

## From-scratch exact re-derivation

An independent pure-stdlib checker imports no project module and reads no project file. Every decision uses exact `Fraction` or integer arithmetic; exponential and logarithmic values are enclosed by rational Taylor and atanh series with geometric tails (tolerance `1e-40`), and square roots by integer `isqrt`. It re-derives, with 74 checks and zero failures:

- **Repaired consumer graph (35 nodes, 18 rules, acyclic rank 0 to 7).** `GAP_TARGET` has 7 minimal bundles and 18 minimal cuts (every cut contains `E_WILSON`). `CLAY_SU2` has the unique minimal bundle `B_ex` of 8 leaves and 8 singleton cuts. `CLAY_ALL_G` has the unique minimal bundle `B_ex` union `{ALL_G_LIFT}` of 9 leaves and 9 singleton cuts. `ALL_G_LIFT` lies in no `CLAY_SU2` bundle; `B_ex` derives `CLAY_SU2` without `ALL_G_LIFT` and does not derive `CLAY_ALL_G`; adding `ALL_G_LIFT` derives `CLAY_ALL_G`. Both bundles are deletion-minimal. Under the literal specialization reading `CLAY_SU2` from `ALL_G_LIFT`, `CLAY_SU2` has minimal bundles of sizes 1 and 8 and `CLAY_ALL_G` has the unique minimal bundle `{ALL_G_LIFT}` (1 bundle, 1 cut).
- **Refined dependency decomposition (47 nodes, 24 rules, acyclic; 31 open leaves, 1 accepted base, 15 derived).** `ALL_G_LIFT` has exactly 3 minimal bundles of sizes 6, 6, 7 and exactly 7 minimal cuts: the 5 singletons `Gs, Ws, Us, EXIST_E, NONTRIV` plus two triples `{BP_ALLG, BP0_ALLG, H1_COARSEST_ALLG}` and `{BP_ALLG, BP0_ALLG, H2_SPLIT_WEAK_ALLG}`. `CLAY_SU2` stays at one bundle of size 8 and 8 cuts; `CLAY_ALL_G` has 3 bundles of sizes 14, 14, 15 and 15 cuts (13 singletons and 2 triples). Every refined leaf is load-bearing and every bundle is deletion-minimal.
- **Compact-simple group table and quantifier obstruction.** Fourteen concrete rows are checked exactly for `kappa_G = h_vee/(2 ell_rho)`, curvature endpoint `(2/29) D kappa_G = D h_vee/(29 ell_rho)`, radii `D kappa_G/24`, `D kappa_G/21`, `D kappa_G/16`, ratio `2D/kappa_G`, `D ell_rho >= h_vee`, and `lambda_min = 58 D ell_rho / h_vee >= 58`, with equality on the 14 rows exactly for SU(N). Family formulas are checked at samples. The coefficient ordering is `1/24 < 1/21 < 1/16 < 2/29`. A common raw `beta_W` window exists (smallest curvature endpoint `3/58`, from SO(3); smallest BP24 endpoint `1/32`). Raw `beta_W` thresholds are unbounded along SU(N): exact witnesses SU(6) > 1, SU(54) > 100, SU(539) > 10^4, SU(5386) > 10^6. There is no positive rational `a/b` with `a/b <= 1/(n+1)` for all `n`. Arbitrary faithful SU(2) representations are unbounded: k copies of the fundamental give `2D/kappa_G = 4k^2`, and the irreducible representation of dimension D gives `2D/kappa_G = D^2(D^2-1)/3` (D = 30 gives 269,700). Centre sector counts `|Z|^3 - 1` are 0 for trivial centre, 7 for order 2, 26 for order 3, and 63 for order 4.
- **SU(3) scalar-staple failure witness.** The identity matrix and the 3-cycle permutation matrix are orthogonal integer matrices with determinant +1; `S = 3(I + C)` is a sum of six allowed unitaries with `(S^T S)_00 = (S^T S)_11 = 18` and `(S^T S)_01 = 9`, so it is not a scalar multiple of an orthogonal matrix. The Gram invariant `P(S) = 3 tr((S^T S)^2) - (tr(S^T S))^2` equals 1458, while P vanishes for every scalar times orthogonal matrix; enumeration of all 48 signed permutation orthogonal integer matrices and integer scalars from -12 to 12 finds no solution `S = lambda U`.
- **Exact constants.** `C_* = 1708/25`, `D_* = 2/137`, `q = 3416/3425`, `1 - q = 9/3425`; `3/274 + 1/274 = 30/2055 = 512/35072 = 2/137`; `delta_10 = (25/1708) q^1024 > 1/8192 > delta_11 = (25/1708) q^2048`; `log(3425/3416)` lies in `(0.002631195, 0.002631196)`; `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`; `15 log 2 > 2/137`; `1/4097 <= 2/8192 - 3/8192^2`; `16/625 < 1/32` and `(625/256)(16/625) = 1/16`; `(2 + 1/n)^4 <= 625/16` for `n = 2..1000`, equality at `n = 2`; `e^2 > 7`, `1/224 < 93/20000`, `8/625 < 1/32`; `L = (1/2) log(63/32)` lies in `(0.338699411, 0.338699412)`; the `C_opt` bracket implies `q_opt = (2/137) C_opt` with `465007/10^8 < -log q_opt < 465008/10^8` and `93/20000 < 465007/10^8`; twist exponent `(2/137)/8 = 1/548`, with `e^{-1/548}` in `(0.99817684644893, 0.99817684644895)` and `e^{1/548}` in `(1.00182648, 1.00182649)`; exterior route `99/(8 pi^2) > 1` via `pi < 22/7` and `pi < 355/113`, and `22/(3 pi^2) < 1`.
- **Twist correction.** The valid linear per-sector lower bound is `8 e^{-1/548} - 7 = 0.985414772` (square `0.971042272`; nonzero-sector average at least `(8 e^{-1/548} - 1)/7 = 0.997916396`). The value `sqrt(8 e^{-1/548} - 7) = 0.99268` is not a valid per-sector lower bound: one sector at `0.985414772` with six others equal to 1 and `r(0) = 1` gives `Q = e^{1/548}` while being below `0.99268`. The two-sector expression `sqrt(2 e^{-1/548} - 1) = 0.998175181` is likewise retired as a per-sector bound.
- **Quantifier logic.** `(forall G, P G) -> P SU(2)`; a finite model `P(g) := (g = SU(2))` satisfies `P` at SU(2) and fails at SU(3); `(exists c forall n, P(n,c)) -> forall n exists c, P(n,c)`; per-instance positivity `0 < 1/(n+1)` holds for every n but no positive rational bound is uniform.

## Corruption controls

Twenty corruption controls are all detected. Seven harness controls: one-bit tamper of a pinned artifact copy (hash mismatch), forged pin hash, deleted pinned artifact, expected pass-count tamper, injected FAIL line, deleted checker script (nonzero exit), and a byte change in the frozen ledger (hash changes). Thirteen independent-checker mutations, each tampering one seed datum or rule, exit nonzero with FAIL > 0: dropped `ALL_G_LIFT` rule (4 failures), injected shortcut `ALL_G_LIFT -> CLAY_SU2` (7 failures), wrong bundle size (2), wrong Sp(2) curvature endpoint (2), wrong E8 kappa (2), wrong SU(3) ratio (2), wrong matrix off-diagonal (1), wrong `C_*` (1), wrong `q` (1), wrong dyadic threshold (1), wrong `C_opt` bracket (1), wrong twist sector reading (1), and wrong quantifier model (1).

## Static pin audit of the kernel-checked finite core

A companion 84-theorem kernel core is pinned in the snapshot together with its build log and toolchain version. We do not rebuild it in this reproducibility lane; the build itself belongs to the formalization lane. Static audit of the pinned artifacts confirms: 84 theorem declarations, 84 unique `#print axioms` lines, exactly 84 clean axiom lines in the build log, no errors and no `sorryAx`; after stripping comments and strings the source contains zero `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, and zero `axiom` declarations. Toolchain pin: Lean 4.37.0-rc2, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`. All 84 theorems cover the refined graph evaluator and DNF/CNF over all 512 leaf masks, the 14-row rational group table, unboundedness witnesses, universal constants, the SU(3) matrix witness, and the quantifier audit.

## Source notes

Two source-fidelity corrections are recorded rather than hidden. First, an earlier prose sentence on arbitrary SU(2) representations mixed the k-copy formula (dimension 2k, index k, ratio `4k^2`) with the irreducible formula (dimension D, index `D(D^2-1)/6`, ratio `D^2(D^2-1)/3`); the pinned scripts compute correctly and the independent checker tests both corrected formulas. Second, the per-sector twist bound `sqrt(8 e^{-1/548} - 7)` is retired with the explicit counterexample above while the valid linear, squared, and average bounds stand. A prose edge count of 28 in a companion consumer-bridge note was also checked against the pinned JSON, which has 27 edges; the associated replay still passes 191 checks.

## Files and reproduction

The lane output consists of the clean-room manifest and snapshot, the replay harness and its log, the independent checker and its log, status notes, and this public note. Reproduction is pure CPython 3.9.6 standard library:

- replay validation: `python3 rerun.py` (expected `SUMMARY PASS=54 FAIL=0 TOTAL=54`)
- independent checker: `python3 independent_rederive.py` (expected `SUMMARY PASS=74 FAIL=0 TOTAL=74`)

The artifact digest, exact core summaries, stdout digests, corruption-control list, and pinned hashes are recorded in the manifest. This note claims no actual-Wilson theorem and leaves `ALL_G_LIFT` **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
