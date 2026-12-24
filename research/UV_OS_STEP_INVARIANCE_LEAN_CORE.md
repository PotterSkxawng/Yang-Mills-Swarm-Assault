# Step-invariance closure, sharp band necessity, and certified constants for the UV-OS / Balaban-Smith locks: a kernel-checked rational core

## Integrator card

- **Exact claims and labels.** `PROVED` (Lean 4 kernel, `import Init` only): 17 exact rational/algebraic theorems covering (i) the sharp band comparison constants `R1`, `R2`, `D'` and corrected necessity witnesses for both thresholds (`sharp_necessity_Dp`, `sharp_necessity_rho`); (ii) the step-invariance closure algebra: Archimedean pinning `b = A_L` from `|B_n - n A_L| <= E` for all `n >= 1` plus `b_j == b` (`constant_increment_pins`), the increment interval `A_L/2 <= beta_{j+1} <= 3 A_L/2` (`increment_bounds`), and the all-window bound `A_L/2 (n-k) <= u_k - u_n <= 3 A_L/2 (n-k)` by induction (`window_bounds_of_increments`, `coupling_window_bounds`); (iii) exact finite witnesses: report-refutation history `(31, 51/2, 29)`, exclusion of the negative `-3/2` increment witness, `E_±` defect interval `+/-16(E_+ + E_-) S^4` and endpoint attainment `+/-512`, ratio `35072` to `2/137`; (iv) dyadic-gap constants `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000 > 9/3416`, and the corrected inherited `R2(1/1000) = 2001/1002001` erratum. `PROVED-CONDITIONAL`: the step-invariance closure for the exact-shooting trajectory (conditional on the identification `b_j == b` from Balaban `(B3)(c)`, the second-moment lemma, and step-uniform constants). `COUNTEREXAMPLE` (finite band/model class): the report uniform-sharpening refutation and the last-window negative-increment histories. `ERRATUM` (statement/prose only, theorem true): inverted ratio and swapped first/second comparison labels in the C18 campaign report's sharpness paragraph and companion check labels, corrected and formalized here. `OPEN`: actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)`, and the Remark 4.7 source reading.
- **Scope.** Exact rational algebra and finite arithmetic, kernel-checked; the Lean core does not formalize the analytic estimates of the construction. No actual 4D SU(2) Wilson theorem is claimed.
- **Constants.** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R2(1/10)=21/121`, `R2(1/1000)=2001/1002001`, report witness `A_L=1, E=2, beta=1/10, gamma=1/5, D'=11/2, h=29, u=(31,51/2,29)`, `D'/h=11/58`, `u_0/u_1=62/51 > 121/100`; Theorem-C witness `A=E=1, gamma=1/2, N=10, h=6`, `n_0=8`, negative final increment `-3/2`, equality at `m=8`; `E_±` endpoints `+/-512`, ratio `35072`; `C_new=426149/6250=68.18384`, `q_new=426149/428125`, `1-q_new=1976/428125`, `23/5000=0.0046 > 9/3416`.
- **Files.** `W39C13Core.lean`, `W39C13Axioms.lean`, `W39C13Core.olean`, `certify.py`, `certify.log`, `certify.json`, `lean_compile.log`, `lean_axioms.log`, `lean_hashes.txt`.
- **One-line public summary.** A self-contained Lean 4 rational core proves the step-invariance closure algebra, sharp band necessity with corrected directions, exact report/Theorem-C/E± witnesses, and the sharpened dyadic-gap constants; the actual 4D Wilson problem remains open.
- **Opening exploited.** The C18 pure-Lean rational core and its axiom-audit method, the C18 conditional step-invariance closure and increment/window lemmas, the C18 sharp-band theorem and Theorem-C/report rational witnesses, and the C18 sharpened dyadic constant.
- **Ledger item moved.** C13-L2 (step-invariance closure algebra kernel-checked), with supporting movement on C13-L3 (band criterion/print locks), C13-L4 (`n_0`, trajectory thresholds, report refutation), and C13-L6 (`E_±` extensive-only interval certificate).

## 1. Lean 4 rational core

`W39C13Core.lean` is self-contained Lean 4 core (`import Init`, no Mathlib, Lean 4.37.0-rc2). It compiles with exit 0 and no warnings; the static scan finds zero `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`, `implemented_by`, and `extern`. `W39C13Axioms.lean` prints the axioms of all 17 quoted declarations: each depends only on the standard Lean core axioms `[propext, Classical.choice, Quot.sound]`.

| Declaration | Kernel-checked content | Label |
|---|---|---|
| `beta_pos_of_condition` | `D' > 0`, `gamma > 0`, `0 <= b`, `D' gamma^2 <= R1 b` imply `0 < b` | `PROVED` |
| `comparison_first`, `comparison_second` | first/second comparison chains of the UV-stability proposition | `PROVED` |
| `power_sum_identity` | `g^kappa + C g^(kappa-2) = (g^2 + C) g^(kappa-2)` for `kappa >= 2` | `PROVED` |
| `sharp_necessity_Dp` | band history `u_1 = gamma^{-2}`, `u_0 = u_1 + D'` satisfies the band and `(1+beta)^2 < u_0/u_1 = 1 + D' gamma^2` (second comparison fails) | `PROVED` |
| `sharp_necessity_rho` | with `rho = 2E - A/2 > 0`, `4E gamma^2 <= 1`, `rho gamma^2 > R2 beta`: `u_1 = gamma^{-2}`, `u_0 = u_1 - rho` satisfies the band and `(1+beta)^2 < u_1/u_0 = 1/(1-rho gamma^2)` (first comparison fails) | `PROVED` |
| `archimedean_rat` | explicit `floor` witness: for `d > 0`, `E >= 0` there is `n >= 1` with `E < n d` | `PROVED` |
| `constant_increment_pins` | `b_j == b` and `|n b - n A_L| <= E` for all `n >= 1` force `b = A_L` | `PROVED` (algebra) |
| `increment_bounds` | `|beta - A_L| <= A_L/2` implies `A_L/2 <= beta <= 3 A_L/2` | `PROVED` |
| `window_bounds_of_increments` | induction: increments in `[A/2, 3A/2]` imply `A/2 m <= u_k - u_{k+m} <= 3A/2 m` for all `m,k` | `PROVED` |
| `coupling_window_bounds` | with `u_N = h`: `h + A/2 N <= u_0 <= h + 3A/2 N` | `PROVED` |
| `negative_witness_excluded` | increment `-3/2` (`A_L=E=1`) satisfies the loose band but violates `|inc - A_L| <= A_L/2` | `PROVED` |
| `W2_refutation` | `(31, 51/2, 29)` at `A_L=1, E=2, beta=1/10, gamma=1/5`: band-valid, `D'/29 = 11/58 <= 21/100 = R1(1/10)`, yet `u_0/u_1 = 62/51 > 121/100` | `PROVED` / `COUNTEREXAMPLE` |
| `Epm_defect_interval` | two-sided extensive bounds at `S` and `2S` force `-16(E_+ + E_-) S^4 <= 16 log Z(S) - log Z(2S) <= 16(E_+ + E_-) S^4` | `PROVED` |
| `Epm_endpoints_attained` | both endpoints attained; at `S=2, E_±=1` they are `+/-512`; `512/(2/137) = 35072` | `PROVED` |
| `dyadic_constants` | `C_new = 426149/6250`, `q_new = 2 C_new/137`, `1-q_new = 1976/428125 > 23/5000 > 9/3416`, `C_new < 1708/25` | `PROVED` |
| `R2_1000_correct` | `R1(1/1000)=2001/1000000`, `R2(1/1000)=2001/1002001`, not `2001000/1002001` | `PROVED` / erratum |

## 2. Step-invariance closure algebra (C13-L2)

Assume the exact-shooting trajectory is admissible: `g_j = u_j^{-1/2}`, `u_j = g_j^{-2}`, `b_{j+1}` is the one-loop increment with cumulative sum `B_n = sum_{j<n} b_j`, `|B_n - n A_L| <= E` for every `n >= 1`, and `|beta_{j+1} - b_j| <= C_1 phi(g_j) <= C_1 phi(gamma) <= A_L/2`.

1. **Step constancy pins the increment.** If `b_j = b` for all `j`, then `B_n = n b` and the cumulative bound reads `|b - A_L| <= E/n` for every `n >= 1`. The Lean theorem `constant_increment_pins` proves `b = A_L` without any analytic limit: if `b != A_L`, `archimedean_rat` supplies an explicit `n >= 1` with `n |b - A_L| > E`, contradiction. This is the exact algebra of the conditional closure: `b_j == A_L`, `B_n = A_L n`.
2. **Strict positivity of every increment.** Substituting `b_j = A_L` gives `|beta_{j+1} - A_L| <= A_L/2`, hence `A_L/2 <= beta_{j+1} <= 3 A_L/2` (`increment_bounds`); in particular every increment is strictly positive for `A_L > 0`.
3. **All-window bound.** `window_bounds_of_increments` proves by induction on `m` that every window satisfies `A_L/2 (n-k) <= u_k - u_n <= 3 A_L/2 (n-k)` for all `0 <= k < n <= N`. With `u_N = h`, `coupling_window_bounds` yields `h + A_L/2 N <= u_0 <= h + 3A_L/2 N`, so the lower-window restriction in Remark 4.7 is removed along the exact-shooting trajectory.
4. **Scope of the conditional.** The algebra is `PROVED`; its application to the actual trajectory is `PROVED-CONDITIONAL` on the identification `b_j == b` from Balaban `(B3)(c)`, the second-moment lemma, and step-uniform constants. It does not prove the Remark 4.7 source reading, `(I1)`, `(I2)`, `E`, or any 4D Wilson theorem. The report witness confirms the need for the extra step-invariance input: its increments `11/2` and `-7/2` violate `[1/2, 3/2]`, so there is no contradiction with the band-only negative-increment witness.

## 3. Sharp band criterion and statement-fidelity erratum

The band class is `A_L/2 (n-m) - 2E <= u_m - u_n <= 3A_L/2 (n-m) + 2E` for all `m<n`, `u_j >= gamma^{-2} >= 4E`, `0 < gamma <= 1`, `0 < beta <= 1/7`, with `D' = 3A_L/2 + 2E`, `R1(beta) = beta(2+beta)`, `R2(beta) = 1 - (1+beta)^{-2}`. The sharp criterion is the single condition `D' gamma^2 <= R1(beta)` (with `beta > 0` forced), and `E_* gamma^2 <= R1(beta)` with `E_* = max(0, 2E - A_L/2)` for the lower threshold.

**Corrected sharpness directions (formalized in `sharp_necessity_Dp` and `sharp_necessity_rho`).**

- If `D' gamma^2 > R1(beta)`, take `u_1 = gamma^{-2}`, `u_0 = u_1 + D'` (`m=0, n=1`). Then `u_0 - u_1 = D' = 3A_L/2 + 2E` satisfies the band, and `g_1^2/g_0^2 = u_0/u_1 = 1 + D' gamma^2 > (1+beta)^2`. Thus the failing inequality is the **second** comparison `g_n <= (1+beta)(n-m)^{1/2} g_m` (here `g_1 <= (1+beta) g_0`).
- If `rho = 2E - A_L/2 > 0` and `rho gamma^2 > R2(beta)` (with `4E gamma^2 <= 1`), take `u_1 = gamma^{-2}`, `u_0 = u_1 - rho`. Then `u_0 - u_1 = -rho = A_L/2 - 2E` satisfies the band (lower bound equality), `u_0 > 0` since `rho gamma^2 <= 2E gamma^2 <= 1/2 < 1`, and `g_0^2/g_1^2 = u_1/u_0 = 1/(1-rho gamma^2) > (1+beta)^2`. Thus the failing inequality is the **first** comparison `g_m <= (1+beta) g_n` (here `g_0 <= (1+beta) g_1`).

**Erratum (statement/proof prose only; theorem remains true).** The C18 campaign report's sharpness paragraph (Theorem A item 2 and the proof paragraphs labelled "First comparison" and "Second comparison") states the first inequality fails for the `D'` history with the inverted ratio `g_0^2/g_1^2 = u_1/u_0 = 1 + D' gamma^2 > (1+beta)^2`, and says the second inequality holds whenever `E_* gamma^2 <= R1`. Since `g_i^2 = 1/u_i`, the ratio is `g_1^2/g_0^2 = u_0/u_1 = 1 + D' gamma^2`, and the failing inequality is the second comparison; the `E_*` bound controls the first comparison `g_m <= (1+beta) g_n`. The companion C18 proof-thread report states the correct directions (`g_n^2/g_m^2 = 1 + D' gamma^2 > (1+beta_B)^2` and `g_m^2/g_n^2 = 1/(1-rho gamma^2) > (1+beta_B)^2`), and the companion checker's numerical ratios are correct but its two printed labels "first comparison fails" / "second comparison fails" are swapped. The C18 report's main theorem (the single condition `D' gamma^2 <= R1(beta)` is necessary and sufficient on the band class) and all constants are unaffected. The Lean core in this note proves the corrected statements.

## 4. Exact witnesses and constants (certified)

`certify.py` uses only Python 3 stdlib `fractions.Fraction`; it logs **265 PASS / 0 FAIL** (`certify.log`, `certify.json`). Highlights:

- **R1/R2 table and erratum.** For `beta in {1/7, 1/8, 1/10, 1/100, 1/1000, 10^{-6}}`, `R1(beta)=beta(2+beta)`, `R2(beta)=R1(beta)/(1+beta)^2`, positivity iff `beta>0`; at `1/7`: `15/49, 15/64`; `R1(1/1000)=2001/1000000`, `R2(1/1000)=2001/1002001`, confirming the inherited entry `2001000/1002001` (>1) is wrong.
- **Step-invariance checks.** For `A_L=11/3, E=7/5`, `b=A_L` satisfies the cumulative bound for `n<=1,2,5,17` and every nonzero deviation violates it at the explicit `n` predicted by the Archimedean argument; the increment interval is checked on a dense rational grid; the new all-step lower bound exceeds the old band lower bound by exactly `2E`.
- **report non-necessity witness.** `A=1, E=2, beta=3/10, gamma=1/3`: `D'=11/2`, `R1=69/100`, `R2=69/169`; Smith's second condition fails (`4/9 > 69/169`), while `D' gamma^2 = 11/18 <= 69/100` and the history `(21/2, 21/2, 23/2, 13)` is admissible, band-valid, and satisfies both comparisons.
- **report refutation.** `A_L=1, E=2, beta=1/10, gamma=1/5, h=29`: `D'/h = 11/58 <= 21/100` holds, `(31, 51/2, 29)` is band-valid with all entries `>= 25 = gamma^{-2}`, yet `u_0/u_1 = 62/51 > 121/100 = (1+beta)^2`; increments `11/2` and `-7/2` violate the step-invariance interval.
- **Theorem C sharp `n_0` witness.** `A=E=1, gamma=1/2, N=10, h=6`, `n_0=8`; `u=(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)` satisfies the full band and admissibility, has closed form `u_{N-m}=h+(A/2)m-2E` for all `1<=m<=10`, fails the third window inequality for every `m=1..7` (`u_{N-m} - (h+m/4) = -7/4,...,-1/4`), has equality at `m=8`, holds at `m=9,10`, and has negative final increment `u_9-u_{10}=-3/2`.
- **`E_±` defect interval.** For `S in {1, 2, 3/2, 10}` and several `(E_+, E_-)`, all four corners of `log Z` bounds give `D_N(S)` inside `[-16(E_++E_-)S^4, 16(E_++E_-)S^4]`; both endpoints are attained. At `S=2, E_±=1`, endpoints are `+/-512` and `512/(2/137)=35072`; the Lean theorem `Epm_defect_interval` proves the general interval and `Epm_endpoints_attained` the endpoints.
- **Dyadic-gap constants.** `C_new=426149/6250`, `q_new=2C_new/137=426149/428125`, `0<q_new<1`, `1-q_new=1976/428125 > 23/5000 > 9/3416 = upper bound for log(3425/3416)` (using `log(1+x)<x`), `C_new < 1708/25`; the exact rational partial sum `sum_{k<=14} 14^k/k! = 686009.63... > 10^5` certifies `1 + log(10^5) < 15`. The transcendental step `-log q_new > 1-q_new` is recorded analytically, not formalized in Lean.
- **Static Lean audit.** `W39C13Core.lean` imports only `Init`; zero forbidden proof tokens; all 17 declarations audited to standard core axioms; the C18 seed Lean core SHA-256 matches its reported hash.

## 5. Files, reproduction, and labels

Files in this package: `W39C13Core.lean` (rational core), `W39C13Axioms.lean` (axiom audit), `W39C13Core.olean` (compiled artifact), `certify.py` (exact checker and fidelity audit), `certify.log` / `certify.json` (265 PASS / 0 FAIL), `lean_compile.log` (empty, exit 0), `lean_axioms.log` (17 standard-axiom lines), `lean_hashes.txt` (SHA-256 digests).

Reproduction (Lean 4.37.0-rc2 core binary, `Init` only):

```sh
lean -o W39C13Core.olean W39C13Core.lean      # exit 0, no warnings
LEAN_PATH=. lean W39C13Axioms.lean            # 17 declarations, standard axioms only
python3 certify.py                            # 265 PASS / 0 FAIL
```

**Final labels.** `PROVED` (Lean kernel + exact rational certificate): all 17 rational core theorems listed above, the report refutation witness, the `E_±` interval and endpoints, the dyadic rational chain, the corrected `R2(1/1000)` erratum, and the source-locator audit; `PROVED-CONDITIONAL`: step-invariance closure for the exact-shooting trajectory conditional on `b_j == b`; `COUNTEREXAMPLE` (finite/band class): the report sharpening refutation and negative last-increment histories; `ERRATUM` (statement/prose): the C18 report's sharpness direction/ratio and companion check labels; `OPEN`: actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)`, Remark 4.7 source reading, page-image audit, and the Clay problem.

Credits: T. Bałaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (cited only; publisher-OCR extracts); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0; unrefereed), including `sec03.tex` statement anchors; prior campaign rational core and proof certificates as cited by name in the package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
