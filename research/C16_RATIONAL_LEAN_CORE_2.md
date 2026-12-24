# Campaign C16 formalization/reproducibility: kernel-checked rational core for the UV-wing resampling-Poincaré barrier and boundary counterexamples

## Integrator card

- **Exact claims/labels:**
  - `PROVED` (kernel-checked finite rational/algebraic core; `W39C16_Core.lean`, 36 theorems, 0 `sorry`, 0 custom `axiom`, `import Init` only; Lean 4.37.0-rc2 exit 0): tensor-power eigen bound `q <= k * 1_{q != 0}`; rank-one sharpness ratios `sharpRatio N = N/(3N-2)` at `m=1,M=3` and `sharpRatioOne N = N/(2N-1)` at `m=1,M=2` with exact values (`2/5,4/11,8/23,16/47,512/1535`; `4/7,16/31,64/127,256/511`) and exact excess `N/(3N-2) - 1/3 = 2/(3(3N-2))`; finite even-parity boundary on `{±1}^3` (`Cov = I_3`, `Var(X_1)=1`, singleton conditioning fibers, `E_1(X_1)=0`) and two-state `a=0` boundary; exact rational SOS/PSD identity for the tilted-parity matrix `Q-(1/3)C`; smooth isotropic counterexample residual identity and rational ratio samples `13/20, 301/10100, 30001/100010000 < 1`.
  - `COUNTEREXAMPLE` (abstract finite probability models only, not 4D SU(2) Wilson): parity boundary (`Cov=I_3` yet `lambda_1=0`; `a=0` upper-density-only boundary) and smooth isotropic Gaussian-mixture ratio samples (covariance condition number `1`, ratios `< 1`).
  - `OPEN`: actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`; measure-theoretic/analytic steps of the seed theorems; Gaussian Wick-chaos second-quantization proof; smooth density `C^infinity`/independence-expectation derivation; external conditional inputs.
- **Scope:** finite rational/algebraic core and exact reproducibility certificate for the campaign's barrier/boundary results; no actual-Wilson theorem, no mass-gap claim.
- **Constants:** `m/M` sharp limit at `m=1,M=3` is `1/3`, at `m=1,M=2` is `1/2`; sharpness table values above; bounded-density tilted-parity `N=2, eps=1/2` has `a/b=1/3` and matrix `[[5/12,13/48,1/16],[13/48,5/12,1/16],[1/16,1/16,1/8]]`; smooth-mixture ratio `(3 eps^2 + eps^4)/(1+eps^2)` at `eps=1/2,1/10,1/100` is `13/20, 301/10100, 30001/100010000`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,W39C16_Core.lean,AxiomAudit.lean,compile_lean.sh,axiom_audit.log,checks.py,checks.log,pubtree/YM/earlier report/W39C16_Core.olean}`.
- **One-line public summary:** A self-contained kernel-checked rational core certifies the sharpness ratios, finite parity boundary, tilted-parity PSD certificate, and smooth-mixture arithmetic behind the UV-wing resampling-Poincaré barrier, while keeping actual Wilson targets open.
- **Opening exploited:** earlier report Theorem 2.1 (bounded-spectrum Gaussian all-chaos barrier), earlier report Theorem 1.1 (bounded-density barrier and parity boundary), earlier report smooth isotropic counterexample identity, earlier report sharpness table - read together with `campaigns/report/C16/{LEDGER,LANES,DIRECTIVES,DOSSIER}.md` and `campaigns/report/LIVE_LEDGER.md`.
- **Ledger item moved:** C16-L3 rational/finite core now has a machine-checked certificate (barrier arithmetic + boundary counterexamples) and C16-L6 finite exact tests are certified; actual-Wilson C16-L1/L2/C16-L3 remain `OPEN`.

---

## 1. Result: kernel-checked Lean module

`W39C16_Core.lean` (namespace `YM.earlier report`, `import Init` only; no Mathlib) compiled under `leanprover/lean4:v4.37.0-rc2` (exit 0); `compile_lean.sh` builds `pubtree/YM/earlier report/W39C16_Core.olean` and then runs `AxiomAudit.lean`. `axiom_audit.log` has 36 lines covering all 36 theorems: 21 report only `[propext, Classical.choice, Quot.sound]` and 15 report `does not depend on any axioms`; zero mention `sorryAx`, `Lean.ofReduceBool`, or any custom axiom. There is no `sorry`, `admit`, `axiom`, `opaque`, `unsafe`, `partial`, `native_decide`, `implemented_by`, `extern`, `run_cmd`, `elab`, `macro`, `syntax`, `initialize`, or `#eval` in code (comments/strings stripped before scan).

| Section | Theorems | Formalized content |
|---|---|---|
| 1 | `indPos_le_one`, `tensor_power_bound`, `tensor_power_bound_zero` | Pointwise tensor-power eigen bound `q <= k * 1_{q != 0}` for `q <= k` (cleared-denominator form of `q/k <= 1_{q != 0}`). |
| 2 | `sharpRatio_{four,eight,sixteen,thirtytwo,1024}`, `sharpRatioOne_{four,sixteen,64,256}`, `sharpRatio_excess` | Exact rank-one sharpness ratios at `m=1,M=3` and `m=1,M=2`, exact excess over `1/3`, and the symbolic identity `N/(3N-2) - 1/3 = 2/(3(3N-2))` for `N >= 1`. |
| 3 | `parity3_sum_*`, `parity3_var_x1`, `parity3_cov_*`, `parity3_fibers_singleton`, `parity2_sum_x1`, `parity2_var_x1`, `parity2_fibers_singleton` | Finite even-parity enumeration: four states on `{±1}^3`, zero means, exact variance numerator `16` (`Var=1`), zero covariance numerators (`Cov=I_3` in rational-numerator form), singleton fibers over `(x_2,x_3)` hence zero conditional residual; two-state `a=0` boundary `Var=1` with singleton fibers. |
| 4 | `tiltedParity_sos_identity`, `rat_sq_nonneg`, `tiltedParity_psd` | Exact SOS identity `(5/12)(x+13y/20+3z/20)^2 + (77/320)(y+z/11)^2 + (5/44)z^2 = x^T M x` and nonnegativity for every `x,y,z : Rat`. |
| 5 | `smooth_residual_identity`, `smooth_ratio_half/tenth/hundredth`, `smooth_ratio_half_lt_one` | Deterministic residual identity `(y_1+z_1)-(y_2+z_2)(y_3+z_3) = z_1-y_2z_3-y_3z_2-z_2z_3` on `y_1=y_2y_3`; exact rational ratio samples `13/20, 301/10100, 30001/100010000`, all `< 1`. |

**Compile/audit commands:** `cd the working archive report && sh compile_lean.sh`; `python3 checks.py` (`checks.log`, **35 PASS / 0 FAIL**, exit 0). SHA-256 of olean: `0bc639e472b479e464ee0839fb6533734f8935eda414e8dbc7d825e7f71ed3b3`.

## 2. Independent exact certificate (`checks.py` -> `checks.log`, 35 PASS / 0 FAIL)

Pure Python 3 stdlib, exact `fractions.Fraction`:
- **A (11 checks):** tensor bound for `k=1..8`, `q=0..k`; both sharpness tables; excess identity for `N=1..50`.
- **B (5 checks):** enumeration of the four even-parity states on `{±1}^3`: parity `1`, means zero, covariance `I_3`, singleton fibers and `E_1(X_1)=0`; two-state `a=0` boundary `Var=1`.
- **C (11 checks):** reproduces all **7/7** exact PSD/boundary cases of earlier report by exact congruence diagonalization: product `N=2` (`a/b=1`), tilted parity `N=2` `eps=1/2` (`1/3`) and `3/4` (`1/7`), general 3-site tilt `eps=±1/2` (`1/23`), tilted parity `N=3` `eps=1/2` (`1/3`), and the `a=0` parity `N=2` ratio-zero boundary. Also verifies that the exact matrix `Q-(1/3)C` for `N=2, eps=1/2` equals `[[5/12,13/48,1/16],[13/48,5/12,1/16],[1/16,1/16,1/8]]` and that expansion of the Lean SOS coefficients reproduces `x^T M x` exactly.
- **D (5 checks):** polynomial expansion check of the smooth residual identity; exact ratio samples `13/20, 301/10100, 30001/100010000`, each `<1`; moment formula `3 eps^2 + eps^4` at `eps=1/2`.
- **E (5 checks):** comment/string-aware Lean banned-token scan (0 findings), `import Init` only, 36/36 theorem names audited, axiom log parsed 36/36 lines all standard-only, compiled olean present.

## 3. Statement-fidelity and axiom audit

**Faithful to seeds (no algebraic value changed):** the sharpness tables match earlier report (`m=1,M=3`, `N/(3N-2)`) and earlier report (`m=1,M=2`, `N/(2N-1)`); we formalized both separately because their sharp limits differ (`1/3` vs `1/2`). The parity examples are separated correctly: earlier report's 3-site example has `Cov=I_3`; earlier report's `N=2` `a=0` boundary claims only `Var=1` and `E_1=0` (not `Cov=I_2`), and we state exactly that. earlier report's seven finite cases replicate exactly. earlier report's ratio samples and residual identity match.

**Not formalized in Lean (cited from seeds, `OPEN` at Lean level):** measure-theoretic conditional expectation/variance definitions (the Lean statements are finite rational-numerator/quadratic-form equivalents); the Gaussian Wick-chaos second-quantization step and its operator proof; the bounded-density infimum/ANOVA proof; smooth density positivity/C^infinity and the probabilistic expectation derivation of `3 eps^2 + eps^4` from independence/moments (only the deterministic residual identity, moment formula and rational samples are kernel-checked); actual 4D SU(2) Wilson measures and the external conditional Cor. 166/102/Theorem 64 inputs.

**No seed errata found in the reproduced algebraic core.** All actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; no toy/model result is promoted to Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
