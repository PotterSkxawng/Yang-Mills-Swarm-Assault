# Machine-checked rational core for the repaired UV-transfer phase diagram, admissible-history band criterion, sharp n0, and exact dyadic optimum

## Integrator card

- **Ledger items moved:** C13-L4 (trajectory thresholds, sharp n0, critical exponent; primary), C13-L3 (band criterion / beta_B-kappa locks; supporting), C13-L2 (step-invariance closure algebra re-audited; supporting), C13-L1 (terminal dyadic-doubling constant; supporting).
- **Exact claims and labels:**
  1. **PROVED (Lean kernel, exact rational algebra).** New self-contained Lean 4 extension `W51C13Ext.lean` (imports only the re-audited `W51C13Core.lean`; no Mathlib) proves: the envelope criterion `1 <= W u_k` and `D' W <= R1(beta)` imply both Smith comparisons; the `T0` criterion `D' gamma^2 <= R1(beta)`; the `T1` criterion `D'/h <= R1(beta)`; the `T2` criterion `(3A/2)/h <= R1(beta)` with all-window `u_k >= h + (A/4)(N-k)` (`n0 = 1`); the repaired sharp all-pairs terminal-`h` sufficiency `D'/(h-rho) <= R1(beta)` with `rho = 2E - A/2 > 0`; the Smith-admissible-history criterion `D' G <= R1(beta)` with `G = gamma^2/(1 + delta gamma^2)`, `delta = min(A/2, 2E)`; the sharp `n0` window bound `h + (A/4)(N-k) <= u_k` under `8E <= A(N-k)`; and the rational terminal-gap inequality `x + x^2/2 > 29/6250` at `x = 463/100000`.
  2. **COUNTEREXAMPLE (band/model class, exact rational witnesses in Lean).** Repaired-criterion sharpness histories `(h-rho+D', h-rho, h)` (for `rho > 0`) and `(h+D', h)` (for `rho = 0`); `T1` sharpness `(h+D', h)`; `T2` sharpness `(h+3A/2, h)`; full two-point counterexample `u=(31, 51/2, 29)` at `A=1, E=2, beta=1/10, gamma=1/5, h=29` satisfying all terminal trajectory conditions (`D'/h = 11/58 <= 21/100`, `rho/h = 7/58 <= 21/121`, `(1/29+16/3)/29^2 = 467/73167 <= 1`), all band inequalities and terminal pairs, yet violating the second comparison at `(0,1)` (`u_0/u_1 = 62/51 > 121/100`); the rational-`gamma` relaxation witness `u=(3201/100, 2651/100, 3001/100)` at `A=1, E=2, beta=1/10, gamma=10/51` showing old `D' gamma^2 = 550/2601 > 21/100` fails while new `D' G = 50/241 <= 21/100` holds; and the consumer-erratum witness `eps gamma^2 = 25/121 > R2 = 21/121` but `<= R1 = 21/100`.
  3. **PROVED (exact `Fraction` certificate, 68 PASS / 0 FAIL).** Independent pure-stdlib `certify.py` reproduces the exact optimum `C_opt(2/137)` (1449-digit numerator, 1447-digit denominator, decimal prefix `68.18220917410440074478`), `C_opt < 426149/6250` with margin `> 1/1000`, `q_opt = (2/137) C_opt < 426149/428125 < 1`, `1 - q_opt > 463/100000`, and `29/6250 = (116/115)(23/5000)`; it also runs corruption controls.
  4. **PROVED (statement-fidelity audit of the prior F1 core).** The inherited core compiles with zero `sorry`/`admit`/`axiom`/`opaque`/`native_decide`/`unsafe`; its `negative_witness_excluded` correctly proves the old band witness final increment `-3/2`, and the sole inherited certificate failure expected the stale `-1/2`; its `W2_refutation` docstring mislabels the violated comparison as "first" instead of second and its lane lacked a report; both are recorded as errata and the comparison naming is fixed in the extension.
- **Scope:** all new results are exact rational/algebraic theorems in the Balaban-Smith band/model classes (`T0`, `T1`, `T2`, admissible-history class, finite dyadic scalar envelope). **No actual 4D SU(2) Wilson existence, UV-OS transfer, continuum measure, mass gap, cluster seed `E`, `(I1)`, `(I2)`, or Clay claim is made.** Actual Wilson instantiation remains `OPEN`.
- **Constants:** `R1(b) = b(2+b)`, `R2(b) = 1-(1+b)^{-2}`, `D' = 3A/2 + 2E`, `rho = max(0, 2E-A/2)`, `delta = min(A/2, 2E)`, `G = gamma^2/(1+delta gamma^2)`; `beta=1/7`: `R1 = 15/49`, `R2 = 15/64`; two-point witness `(A,E,beta,gamma,h)=(1,2,1/10,1/5,29)`, `u=(31, 51/2, 29)`, `D'=11/2`, `rho=7/2`, `h-rho=51/2`; relaxation witness `gamma=10/51`, `G=100/2651`; `n0 = ceil(8E/A)`; `C_new = 426149/6250`, `q_new = 426149/428125`, `C_opt(2/137) = 68.18220917410440074478...`, `1-q_opt > 463/100000`, gap `> 29/(6250 ell_0)`; inherited erratum `R2(1/1000) = 2001/1002001`.
- **Files:** `W51C13Core.lean` (572 lines, re-audited inherited core), `W51C13Ext.lean` (730 lines, new kernel theorems), `W51C13Axioms.lean` (axiom audit, 34 declarations), `certify.py` (354 lines, 68 PASS / 0 FAIL), `certify.log`, `lean_axioms.log`, `lean_compile.log` (empty, exit 0), `ext_compile.log` (empty, exit 0), `build.sh`.
- **One-line public summary:** A kernel-checked Lean 4 rational core proves the repaired terminal-h band criterion, the T0/T1/T2 phase diagram, the admissible-history criterion, sharp n0 and exact dyadic-gap inequalities, with independent exact-rational certificates and an axioms/sorry/statement-fidelity audit.
- **Opening exploited:** the prior wave F1 core was unfinalized (no report, one stale certificate failure and one mislabeled comparison comment); the repaired all-pairs terminal-`h` criterion `D'/(h-rho) <= R1`, three-class phase diagram, admissible-history criterion and exact `C_opt` optimum were not formalized.
- **Ledger status change:** C13-L4 moves from report-level algebra to Lean-kernel-checked criteria (`T0/T1/T2`, terminal sharpness, sharp `n0`, two-point full counterexample); C13-L3 moves to Lean-checked admissible-history criterion and erratum witnesses; C13-L2/L1 receive kernel-checked closure algebra and dyadic rational-gap certificates; actual-Wilson items remain `OPEN`.

---

## 1. Opening -> result -> ledger change

The previously compiled F1 rational core covered the old band algebra, step-invariance closure, the two-point witness, the `E_pm` defect interval and the `D_new` constants. Its certificate log recorded `PASS=264 FAIL=1`: the failed line expected `u_9-u_10 = -1/2`, whereas the exact prior sharp-n0 witness has `u_9-u_10 = -3/2`; the Lean theorem itself proves `-3/2`, so the defect is in the check, not the kernel proof. Its `W2_refutation` docstring also says "violates the first comparison" while the theorem proves `(1+beta)^2 < u_0/u_1`, i.e. the second comparison `g_1 <= (1+beta) g_0`. The lane had no `REPORT.md`.

This extension closes the actual formalization gaps opened by the four post-prior-wave reports: (i) the repaired sharp all-pairs terminal-`h` criterion (`D'/(h-rho) <= R1`) with explicit sharpness histories for `rho > 0` and `rho = 0`; (ii) the `T0/T1/T2` phase diagram via a single envelope criterion, including `T2` threshold `(3A/2)/h <= R1` and all-window `n0=1`; (iii) the Smith-admissible-history criterion `D'G <= R1` with `G = gamma^2/(1+delta gamma^2)` and the rational-`gamma` witness; (iv) the full two-point counterexample including `rho/h <= R2` and the third summation condition; (v) the sharp `n0` bound and the exact dyadic rational-gap inequality. All are kernel-checked in `W51C13Ext.lean`; `certify.py` independently re-verifies every rational assertion and records the inherited errata.

## 2. Lean formalization inventory

`W51C13Core.lean` is the re-audited inherited core (namespace `YM.W51C13`): `R1`, `R2`, `Dp`, comparison chains, sharp necessity on the unrestricted band class, Archimedean pinning `constant_increment_pins`, per-step/window bounds, `W2_refutation`, `Epm_defect_interval`, `Epm_endpoints_attained`, `dyadic_constants`, and `R2_1000_correct`.

`W51C13Ext.lean` adds the following kernel-checked declarations:

| Declaration | Content | Seed anchor |
|---|---|---|
| `envelope_criterion` | `1 <= W u_k` (`k <= N`) and `D' W <= R1(beta)` imply both squared comparisons for all `m < n <= N` | prior trajectory-class Theorem 1 (squared-envelope form) |
| `T0_criterion` | `u_k >= gamma^{-2}` and `D' gamma^2 <= R1(beta)` imply both comparisons | prior trajectory-class Theorem 2 (`T0`) |
| `T1_criterion` | terminal floor `u_k >= h` and `D'/h <= R1(beta)` imply both comparisons | prior trajectory-class Theorem 2 (`T1`), prior terminal-threshold audit §2 sufficiency |
| `T1_sharpness` | `(h+D', h)` lies in `T1`, satisfies band, and violates the comparison if `D'/h > R1(beta)` | prior trajectory-class `T1` sharpness |
| `T2_criterion` | increments in `[A/2, 3A/2]` and `(3A/2)/h <= R1(beta)` imply both comparisons | prior trajectory-class Theorem 2 (`T2`) |
| `T2_floor_quarter` | under `T2`, `h + (A/4)(N-k) <= u_k` for every `k <= N` (`n0 = 1`) | prior trajectory-class Theorem 4 (`T2`) |
| `T2_sharpness` | `(h+3A/2, h)` lies in `T2` and violates the comparison if `(3A/2)/h > R1(beta)` | prior trajectory-class Theorem 2 (`T2` sharpness) |
| `delta`, `admG` | `delta = if A/2 <= 2E then A/2 else 2E`; `admG = gamma^2/(1 + delta gamma^2)` | prior admissible-band report §2 |
| `delta_nonneg`, `delta_le_twoE`, `delta_le_half`, `admG_pos`, `admG_mul_U` | domain and inverse identity `admG * (gamma^{-2}+delta) = 1` | prior admissible-band report §2 |
| `admissible_criterion` | `u_N = h >= gamma^{-2}+2E`, band, and `D' admG <= R1(beta)` imply both comparisons | prior admissible-band report §2 |
| `admissible_witness_G` | `admG 1 2 (10/51) = 100/2651` | prior admissible-band report §2 rational-`gamma` witness |
| `admissible_relaxation_witness` | old condition fails, new holds, band and comparisons hold on `(3201/100, 2651/100, 3001/100)` | prior admissible-band report §2 |
| `consumer_erratum_witness` | `eps gamma^2 = 25/121 > R2` but `<= R1`; `(146/25,121/25)` satisfies band and second comparison | prior admissible-band report §2 |
| `terminal_suff` | band, `u_N=h`, `rho=2E-A/2>0`, `h>rho`, `D'/(h-rho)<=R1(beta)` imply both comparisons for all pairs | prior terminal-threshold audit §2 |
| `terminal_necessity_pos` | if `rho>0` and `D'/(h-rho)>R1(beta)`, the three-point history `(h-rho+D', h-rho, h)` is admissible for `h >= gamma^{-2}+2E`, satisfies all band inequalities, and violates the comparison | prior terminal-threshold audit §2 |
| `terminal_necessity_nonpos` | if `2E-A/2 <= 0` and `D'/h > R1(beta)`, `(h+D', h)` satisfies band and violates the comparison | prior terminal-threshold audit §2 |
| `W2_full_counterexample` | full two-point conditions including `rho/h<=R2`, third summation condition, admissibility, all band inequalities, terminal pairs pass, `(0,1)` fails | prior terminal-threshold audit §1 |
| `n0_band_bound` | band and `8E <= A(N-k)` imply `h + (A/4)(N-k) <= u_k` | prior trajectory-class Theorem 4 |
| `dyadic_gap_rational` | `x + x^2/2 > 29/6250` at `x=463/100000`; `29/6250 = (116/115)(23/5000) > 23/5000 > 9/3416`; `1-426149/428125>0` | prior dyadic-optimum report §4 |

All statements are exact rational algebra; no analytic estimates (e.g. the logarithmic step `-log q_opt > x + x^2/2`) are claimed as kernel-checked. The exact `C_opt(2/137)` rational computation and the log comparison are verified in `certify.py`.

## 3. Independent exact-rational certificate (`certify.py`, 68 PASS / 0 FAIL)

Pure Python 3 standard library (`fractions.Fraction` only), deterministic, exit 0. Sections:

- **A. Constants:** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R2(1/1000)=2001/1002001` (and not the inherited erroneous `2001000/1002001`), monotonicity and `R2=R1/(1+b)^2`.
- **B. Inherited F1 audit:** parses the prior `certify.log` (`PASS=264 FAIL=1`), confirms the sole failure is the stale `-1/2` expectation, confirms the exact witness increment is `-3/2`, confirms the prior Lean theorem states `-3/2`, detects the "first comparison" docstring mislabel, confirms the missing prior report, and checks that the extension uses the corrected "second comparison" wording.
- **C. Repaired terminal criterion:** checks the two-point history's constants, admissibility, all band inequalities, all three terminal conditions, pair failures/survivals and repaired-criterion failure; runs an exact rational grid of `1182` N=2 band histories with zero sufficiency violations and `21` sharpness-constructor trials confirming admissibility + violation whenever the criterion fails; plus the `rho=0` witness.
- **D. Phase diagram and admissible criterion:** checks the rational-`gamma` relaxation witness, `T1 \ T2` witness `(18,18)`, the `T2` separation witness at `A=10^9, E=2.5*10^9, gamma=10^{-5}, h=1.5*10^{10}`, the `T2` sharpness witness at `A=3.2*10^9` (`ratio 1.32 > 64/49`), and the consumer-erratum witness.
- **E. Sharp `n0`:** checks the exact 11-point prior sharp-n0 witness `(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)`: all 55 band inequalities, failures for `m=1..7`, equality at `m=8`, final increment `-3/2`; the clamped `T1` witness with nonnegative increments; and the `T2` slope-`A/2` all-window bound.
- **F. Exact dyadic optimum:** computes `C_opt(2/137)` exactly (1449/1447 digits), checks decimal prefix `6818220917410440074478...`, `C_opt < 426149/6250` with margin `> 1/1000`, `q_opt < q_new < 1`, `1-q_opt > 463/100000`, the `29/6250` rational/log inequality, the ordering `2/137 < 25/1708 < 14658165750861829/10^18 < 6250/426149`, and orbit monotonicity for `i=0..5`.
- **G. Lean source/axiom audit:** strips comments/strings, asserts zero occurrences of `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `#eval`, `set_option`; imports restricted to `Init` and `W51C13Core`; all expected core/extension declarations present; compile logs empty; `lean_axioms.log` has 34 declaration lines, every one depending only on a subset of `{propext, Classical.choice, Quot.sound}` (many pure algebraic results use none).
- **H. Corruption controls:** six tampered predicates (band tamper, `n0` equality tamper, admissible ratio tamper, insufficient `C_opt` margin, injected `sorry`, flipped criterion) all correctly rejected.

Hashes (SHA-256): `W51C13Ext.lean` `6067c29837c6cb5a27f9cde65a8d058539660dab08b77e6f8a8f4b2e34d0b25e`; `W51C13Core.lean` `e83f0d190c75dea7236f5587dcbe344a84de552d9a2ad02cac482fd090f9638d`; `certify.log` `12beb12c169db55f21b5e3e263327281098623fbe255c77dd38aaaf820e1c6bc`; `lean_axioms.log` `e5f3158e6febf547b015118c04239e4686865474b69fdfc05e351e97f695d8fd`.

## 4. Audit: axioms, sorry, and statement fidelity

- **Kernel axioms:** `W51C13Axioms.lean` prints 34 declarations (16 core + 18 extension) covering every exposed theorem; all lines in `lean_axioms.log` are of the form `'YM.W51C13.<name>' depends on axioms: [...]` with subsets of the three standard Lean core axioms. No `sorryAx`, `Lean.ofReduceBool`, or user axiom appears.
- **No sorry / admits / opaque / native_decide / unsafe:** static comment-stripped scan in `certify.py` finds zero occurrences of all banned tokens in both source files; `lean_compile.log` and `ext_compile.log` are both zero bytes (exit 0, no warnings).
- **Statement fidelity:** fixed examples verified against seed reports: `W2_full_counterexample` verifies `D'/u2 = 11/58 <= R1(1/10) = 21/100`, `rho/u2 = 7/58 <= R2(1/10) = 21/121`, third condition `467/73167 <= 1`, and violation `u0/u1 = 62/51 > 121/100`; `T2` criterion is `(3A/2)/h <= R1` not `D'/h`; `T1` uses floor `G = g_N`; `admissible_criterion` uses `G = gamma^2/(1+delta gamma^2)` with `delta = min(A/2, 2E)`; the old failed check is recorded as a check-side stale `-1/2`, not a kernel failure.
- **Scope fidelity:** every theorem is labelled as band/model-class algebra. `certify.py` and the report repeat that actual 4D SU(2) Wilson existence, UV-OS transfer, continuum construction, mass gap, `E`, `(I1)`, `(I2)` remain `OPEN`.

## 5. Reproduction

```sh
cd <this directory>
sh build.sh          # optionally set LEAN=/path/to/lean-4.37.0-rc2 binary
# or individually:
LEAN_PATH=. lean -o W51C13Core.olean W51C13Core.lean
LEAN_PATH=. lean -o W51C13Ext.olean W51C13Ext.lean
LEAN_PATH=. lean W51C13Axioms.lean > lean_axioms.log
python3 certify.py > certify.log
```

Requirements: Lean 4.37.0-rc2 core binary (no Mathlib) and Python 3 standard library. Deterministic; no network; no external packages.

## 6. Credits and scope statement

The mathematical seeds are credited to T. Bałaban (Comm. Math. Phys. 85/86/98/99/102/109/116/119/122) and A. T. Smith (Zenodo 24094979, CC-BY-4.0, `sec03.tex` snapshot SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`), together with the prior campaign band-class and dyadic-constant reports. No external code was copied. This is a formalization/reproducibility contribution only: **actual 4D SU(2) Wilson construction, UV-OS continuum, and mass gap remain OPEN.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
