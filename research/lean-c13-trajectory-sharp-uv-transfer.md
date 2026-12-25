# Integrator card

- **Exact claims/labels:**
  1. **Trajectory-sharp UV-transfer core, kernel-checked (`PROVED`, Lean 4 kernel):** for any finite band history `u : Nat -> Rat` ending at `u_N = h`, with `A > 0`, `E >= 0`, `D' = 3A/2 + 2E`, `rho = max(0, 2E - A/2)`, `R1(beta) = beta(2+beta)`, every prefix satisfies the sharp floor `u_n >= h - rho`; if `h >= gamma^{-2} + 2E` and `D' <= R1(beta)(h - rho)`, then both squared comparison inequalities hold for all `0 <= m < n <= N`: `u_m <= (1+beta)^2 (n-m) u_n` and `u_n <= (1+beta)^2 u_m`. This is a kernel-checked formalization of the trajectory-sharp all-prefix theorem, not a new analytic assumption.
  2. **Sharpness constructions (`PROVED`, Lean 4 kernel):** if `D' > R1(beta)(h - rho)`, explicit rational band constructions in the two regimes `rho > 0` and `rho = 0` are UV-admissible, satisfy the full band and violate the first comparison `(1+beta)^2 u_1 < u_0`. The `rho > 0` construction uses `u_2 = h`, `u_1 = h - rho`, `u_0 = u_1 + D'`; the `rho = 0` construction uses `u_1 = h`, `u_0 = h + D'`.
  3. **Explicit counterexamples (`COUNTEREXAMPLE`, Lean kernel + exact rational checks):** (i) the all-prefix counterexample `u = (28,28,21,24)` at `A = E = 2`, `beta = 1/7`, `gamma^2 = 1/20`, `h = 24` is band-valid and satisfies the old terminal conditions `D'/h = 7/24 <= 15/49 = R1` and `rho/h = 1/8 <= 15/64 = R2`, yet fails the repaired criterion (`R1 (h - rho) = 45/7 < 7 = D'`) and the second comparison at `(m,n) = (1,2)` (`(8/7)^2 * 21 < 28`); (ii) the all-pairs counterexample `u = (31,51/2,29)` at `A = 1`, `E = 2`, `beta = 1/10`, `gamma = 1/5`, `h = 29` satisfies the weak terminal conditions `D'/h = 11/58 <= 21/100` and `rho/h = 7/58 <= 21/121` but fails the repaired criterion (`R1 (h - rho) = 1071/200 < 11/2`) and the comparison at `(0,1)` (`(11/10)^2 * (51/2) < 31`).
  4. **Smith-admissible envelope and criterion sufficiency (`PROVED`, Lean 4 kernel):** for every band history with `u_N = h >= gamma^{-2} + 2E`, every prefix satisfies `u_k >= U := gamma^{-2} + delta` with `delta = min(A/2, 2E)`; with `G := U^{-1}`, the hypothesis `D' G <= R1(beta)` implies both squared comparisons for all prefixes. The criterion matches the trajectory criterion at the worst case `h = h_1 := gamma^{-2} + 2E`, where `h_1 - rho = U`; the kernel also proves `U <= h - rho` for all `h >= h_1`.
  5. **Exact witnesses and consumer erratum (`PROVED`, Lean kernel):** the rational-gamma relaxation witness at `A = 1`, `E = 2`, `beta = 1/10`, `gamma = 10/51` has `gamma^{-2} = 2601/100`, `h = 3001/100`, `U = 2651/100`, `G = 100/2651`, `D' gamma^2 = 550/2601 > 21/100 = R1` (old condition fails) while `D' G = 50/241 <= 21/100` (new condition holds), and `(3201/100, 2651/100, 3001/100)` is band-admissible with both comparisons; the consumer `R1`/`R2` erratum separator at `A = 1`, `E = 3/4`, `beta = 1/10`, `gamma = 5/11` gives `epsilon = 1`, `R2 = 21/121 < epsilon gamma^2 = 25/121 <= 21/100 = R1`, and `(146/25, 121/25)` satisfies both comparisons with `u_0/u_1 = 146/121 <= 121/100`.
  6. **Axiom / source-fidelity audit (`PROVED`, static and kernel audit):** `W40C13Core.lean` imports only `Init`, contains 0 occurrences of `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`, `implemented_by`, `extern`; compilation exits 0 with no warnings; all 18 quoted declarations depend only on the standard Lean core axioms `[propext, Classical.choice, Quot.sound]` (pure algebra may use none). The exact-rational certificate cross-checks every headline constant and seven report anchors with 159 PASS / 0 FAIL.
- **Scope:** exact rational band-system algebra and Lean 4 kernel formalization only. No actual 4D SU(2) Wilson existence, UV-OS transfer, continuum construction, mass gap, or Clay claim is made; actual-Wilson inputs `E`, `(I1)`, `(I2)`, `R47`, `(H2)_diag`, frame/all-field extras and Clay remain `OPEN`.
- **Constants:** `A > 0`, `E >= 0`, `D' = 3A/2 + 2E`, `rho = max(0, 2E - A/2)`, `R1(beta) = beta(2+beta)`, `R2(beta) = R1/(1+beta)^2`, `h_1 = gamma^{-2} + 2E`, `delta = min(A/2, 2E)`, `U = gamma^{-2} + delta`, `G = U^{-1}`; `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `R1(1/10) = 21/100`, `R2(1/10) = 21/121`; witnesses `(28,28,21,24)`, `(31,51/2,29)`, `(3201/100,2651/100,3001/100)`, `(146/25,121/25)`.
- **Files:** `REPORT.md`, `W40C13Core.lean`, `W40C13Axioms.lean`, `W40C13Core.olean`, `certify.py`, `certify.log`, `certify.json`, `lean_compile.log`, `lean_axioms.log`; source core SHA-256 `721f72ee690667a8f62a26d107b4ec2f7d0063615bf5506ed49643e8f5fce69e`; compiled olean SHA-256 `02f6ed983bd8e517a42ec7dbc0d681d209e5b4a2e09cbee265ad0501b4b65ee9`.
- **One-line public summary:** A self-contained Lean 4 core formalizes the trajectory-sharp UV-transfer floor and comparison criterion, its sharp rational constructions and counterexamples, and the Smith-admissible envelope/criterion with exact witnesses and a 159-check axiom/statement-fidelity certificate.
- **Opening exploited:** prior-wave trajectory-sharp UV-transfer theorem and sharpness witnesses; the Smith-admissible band-lock envelope/criterion and rational-gamma witness; the adversarial all-pairs terminal-`h` counterexample and repaired criterion; the inherited rational Lean cores (`W38C18Core.lean`, `W39C13Core.lean`) and their axiom-audit method.
- **Ledger item moved:** Campaign C13 ledger items L1 (UV-OS transfer core), L4 (trajectory thresholds/sharpness) and L3 (band-lock arithmetic): moved the algebraic sub-lemmas from paper proof and exact `Fraction` checks to kernel-checked Lean 4 theorems with axiom/sorry audit, plus exact rational witnesses; actual-Wilson discharge remains `OPEN`.

---

## 1. Lean formal core (`W40C13Core.lean`)

`W40C13Core.lean` is self-contained Lean 4 (`import Init`, no Mathlib). It declares:

| Declaration | Kernel-checked content |
|---|---|
| `one_add_R1_mul_le` | `1 + R1(beta) * t <= (1 + beta)^2 * t` for `t >= 1` |
| `h_minus_rho_pos` | `h >= gamma^{-2} + 2E` implies `h - rho > 0` |
| `U_pos` | `U = gamma^{-2} + delta > 0` |
| `trajectory_floor` | terminal-`h` band history => `h - rho <= u_n` for all `n <= N` |
| `trajectory_comparisons` | floor + `D' <= R1(beta)(h - rho)` => both squared comparisons for all prefixes |
| `delta_eq_halfA_of_ge`, `delta_eq_twoE_of_le` | exact `delta = min(A/2, 2E)` branch identities |
| `trajectory_sharpness_rho_pos`, `trajectory_sharpness_rho_zero` | sharpness constructions in the `rho > 0` and `rho = 0` regimes, with violation `(1+beta)^2 u_1 < u_0` |
| `allprefix_counterexample` | `(28,28,21,24)` band-valid, old conditions hold, repaired criterion and comparison fail |
| `allpairs_terminal_counterexample` | `(31,51/2,29)` band-valid, weak terminal conditions hold, repaired criterion and comparison fail |
| `le_mul_of_mul_inv_le`, `lt_mul_inv_of_mul_lt` | exact inversion lemmas used for the Smith criterion |
| `U_le_h_minus_rho` | `U <= h - rho` for all `h >= h_1` |
| `smith_envelope` | `h >= h_1` band history => `U <= u_k` for all `k <= N` |
| `smith_comparisons` | envelope + `D' G <= R1(beta)` => both squared comparisons for all prefixes |
| `smith_relaxation_witness` | rational-gamma witness: old condition fails, new criterion holds, full band and comparisons |
| `consumer_erratum_separator` | `R2 < epsilon gamma^2 <= R1` separator and history `(146/25,121/25)` |

### 1.1 Proof of the trajectory floor and comparisons

For `n = N`, the floor is `h - rho <= h` since `rho >= 0`. For `n < N`, the lower band applied to `(n,N)` with `t = N - n >= 1` gives
`u_n - h >= (A/2) t - 2E >= A/2 - 2E`, hence `u_n >= h - rho` whether `rho = 2E - A/2` or `rho = 0`. For `m < n`, the upper band gives `u_m - u_n <= (3A/2) t + 2E <= D' t`; with `u_n >= h - rho > 0` and `D' <= R1(beta)(h - rho)`, this yields `u_m <= (1 + R1(beta) t) u_n <= (1+beta)^2 t u_n`. The lower band gives `u_n - u_m <= 2E - (A/2) t <= 2E - A/2 <= rho`; with `rho <= D' <= R1(beta)(h - rho) <= R1(beta) u_m`, this yields `u_n <= (1 + R1(beta)) u_m = (1+beta)^2 u_m`. All steps are formalized in `trajectory_floor` and `trajectory_comparisons`.

### 1.2 Sharpness

For `rho > 0`, set `h = gamma^{-2} + 2E`, `u_1 = U = h - rho = gamma^{-2} + A/2`, `u_0 = u_1 + D'`, `u_2 = h`. The pairs `(0,1)`, `(1,2)`, `(0,2)` have differences `D'`, `-rho`, `2A`, sitting on the upper/lower band boundaries; `u_j >= gamma^{-2}`. If `D' > R1(beta) U`, then `(1+beta)^2 u_1 = u_1 + R1(beta) u_1 < u_1 + D' = u_0`. The `rho = 0` regime is the one-step analogue `u_1 = h`, `u_0 = h + D'`. Both are kernel theorems (`trajectory_sharpness_rho_pos`, `trajectory_sharpness_rho_zero`).

### 1.3 Smith envelope and criterion

Between `k` and `N`, the band gives `u_k >= gamma^{-2} + A/2` for `k < N`; at `k = N`, `u_N = h >= gamma^{-2} + 2E`; taking `delta = min(A/2, 2E)` gives `u_k >= U = gamma^{-2} + delta` (`smith_envelope`). The identity `h_1 - rho = U` and inequality `U <= h - rho` for `h >= h_1` are kernel-checked. `D' G <= R1(beta)` is equivalent, after multiplication by `U > 0`, to `D' <= R1(beta) U`; the envelope then feeds the trajectory comparison proof (`smith_comparisons`). The rational-gamma witness verifies the strict failure of the old condition and success of the new one (`smith_relaxation_witness`).

## 2. Exact-rational certificate and statement-fidelity audit (`certify.py`)

`certify.py` uses only the Python standard library (`fractions`, `hashlib`, `json`, `re`, `os`), is deterministic and logs 159 PASS / 0 FAIL (`certify.log`, `certify.json`). It checks:

- `R1`, `R2`, `D'`, `rho`, `delta` identities and positivity on the campaign parameter grid; trajectory floor and comparison algebra; `h_1 - rho = U`.
- The `rho > 0` and `rho = 0` sharpness constructions; the explicit witnesses `(28,28,21,24)` and `(31,51/2,29)`; the earlier report §2.2 band-necessity witness `A_L = 99`, `E = 25`, `beta = 1/7`, `gamma^2 = 1/620`, `h = 670` (old condition fails, repaired condition holds); the §2.3 corrected second-comparison witness `(15,11,14)`; the scaled integer witness `A = E = 10^11`, `h = 1.2e12`, `gamma^2 = 10^-12`.
- The Smith-admissible witness `(3201/100,2651/100,3001/100)` with `D' gamma^2 = 550/2601 > 21/100` and `D' G = 50/241 <= 21/100`; the consumer erratum separator `R2 = 21/121 < 25/121 <= 21/100 = R1` and history `(146/25,121/25)`.
- Static Lean audit: `import Init` only; zero `sorry`/`admit`/`axiom`/`opaque`/`native_decide`/`unsafe`/`implemented_by`/`extern`; all 18 theorem declarations present; 18-line `lean_axioms.log` all using only `[propext, Classical.choice, Quot.sound]`; empty `lean_compile.log`; olean present.
- Statement-fidelity anchors in the prior-wave reports: trajectory criterion, `(28,28,21,24)`, `A_L = 99` / `gamma^2 = 1/620`, rational-gamma witness, erratum history, `(31,51/2,29)`, and `11/51 > 21/100 = R1`. No new erratum was required; the earlier inverted-ratio erratum is already corrected in the formal statement (`(1+beta)^2 u_2 < u_1`).

## 3. Reproduction

```sh
LEAN=~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$LEAN -o W40C13Core.olean W40C13Core.lean      # exit 0, no warnings
LEAN_PATH=. $LEAN W40C13Axioms.lean             # 18 standard-axiom lines
python3 certify.py                              # TOTAL PASS=159 FAIL=0
```

Compiled artifacts: `W40C13Core.lean` SHA-256 `721f72ee690667a8f62a26d107b4ec2f7d0063615bf5506ed49643e8f5fce69e`; `W40C13Core.olean` SHA-256 `02f6ed983bd8e517a42ec7dbc0d681d209e5b4a2e09cbee265ad0501b4b65ee9`. Seed-core hash check: `W38C18Core.lean` matches the reported `87aa193e...`.

## 4. Limits and credits

The Lean core formalizes exact rational band algebra only; it does not formalize the analytic estimates of the constructive existence proof or any continuum limit. No result here is an actual 4D SU(2) Wilson theorem, UV-OS transfer proof, mass-gap proof, or Clay resolution. External mathematical background: Balaban's CMP papers and A. T. Smith's Zenodo 24094979 (CC-BY-4.0), as inherited through the campaign seed reports; no unlicensed material was copied. Prior-wave internal reports are credited by theorem and section in the opening and anchors above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
