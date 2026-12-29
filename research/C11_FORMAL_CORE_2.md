# Machine-checked rational and finite core for the pinned Gaussian-determinant, Wick, history, and residual chain

## Integrator card

- **Exact claims/labels (scope-tagged).**
  1. **Pinned Gaussian-determinant rational core (C11-L6; PROVED / kernel-checked finite rational identities; finite local model scope only).** The determinant tail splits into the Jacobian, cubic-channel, and quadratic pieces: `1909/18432 + (-967/4608) = -653/6144` (`L_det`), `Q_det = 967/9216`, `c2_det = -25/18432` at mass `m^2=1`; omitting the cubic channel `E[V_3 O_1] = -967/4608` gives the wrong positive `427/2048`. At `m^2=1/2` and `2` the determinant coefficient is `227/2592 > 0` and `307/221184 > 0`, so sign/vanishing are not universal. `B_eff(0) = 1507/6144 - 653/6144 + 967/9216 = 281/1152 > 3/20`. The scalar cascade `B_eff(lambda) = 1507/6144 - 653/6144 t + 967/9216 t^2`, `t=1/(1-lambda)`, satisfies the exact numerator identity `B(1+d/td) = (4496 td^2 + 1909 d td + 1934 d^2)/(18432 td^2)` (hence `B_eff(lambda) >= 281/1152` for `lambda in [0,1)`, equal only at `lambda=0`, strict for `lambda in (0,1)`), with exact sample values `281/1152, 48125/165888, 8339/18432, 27629/18432, 178331/18432` at `lambda = 0,1/4,1/2,3/4,9/10`. Pinned 2x2 matrices: `K*adj(K) = 23 I` for `K=[[2,1/2],[1/2,3]]`; `(I-F)^{-1} = [[48/23,8/23],[8/23,32/23]]`; `ell((I-F)^{-1}) = 400/529`; `tau* = 1/4` (`g=529/1600`) and `7/2` (`g=3703/800`); `B_eff = 887/6144` and `521/2048`, giving the certified straddle `887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048`.
  2. **Wick/tree finite core (C11-L3; PROVED, kernel-checked arithmetic + independent DP/brute-force certificate).** `N_chain(1) = 16*1 + 65*62 + 110*540 + 84*1560 + 24*1800 = 237686 > 7^4 = 2401`; `N_chain(10) = 2816112748762511231 > C(16,6)^4 = 4112408592388096`; ratio `N_chain(D)/C(D+6,6)^4` strictly increases for `D=1..10` below `720 = 6!` (leading coefficient ratio `1/(6!)^3` vs `1/(6!)^4`); simultaneous `15D` diagonal saturation: `1+3+(1/2)(1+6+15)=15`, doubled channels `2*1+2*3+1+2*3+15=30`, while partial witnesses `15` and `1` (doubled) are strictly below `30`.
  3. **Noise / visibility / residual / scale-section finite core (C11-L4/L5; PROVED finite/abstract/model-class).** The printed noise bound is false: witness `c=(1/2,0)`, `eps=(0,1,0)`, `Delta_0=0`, `u=(4,3,2)` gives actual weighted sum `1/2` versus printed bound `1/4`; exact propagation is `Delta_j = P_j Delta_0 + sum_{l<j}(P_j/P_{l+1}) eps_l`. The critical `p=1` recursion has closed form `P_{j+1}=1/(j+2)`, `Delta_{j+1}=(j+1)/(j+2)`. Hidden quadratic visibility gives exact `W_4=-13/12`, `W_8=-641/280` (alternating identity `W_N=(-1)^N(N A_N-B_N)` checked `N=2..40` even; growth `|W_8|>|W_4|`, `|W_16|>|W_8|`). Residual witnesses report-report: report cancellation `1/10 + 1/40 = 1/8` with both `R1` and `R3` false; report `R1`-only `1/8+1/40=3/20 != 1/8`; report `R3`-only with `R*=1/50`, feedback `0`, `B_eff=23/200 != 1/8`; report both true. Scale-section seed erratum: corrected `b-3*gamma*s` gives `2, 1/2, -1` at `s=0,1,2`, old printed `b-2*gamma*s` gives `2,1,0`; exact quadratic cocycle identity and block identity are kernel-checked; certified sign reversal at `L=3` (`B_eff > c_*`) versus `L=13` (`0 < B_eff < c_*`) for `b=159/100, gamma=1/5`. Neutral quadratic histories give `9/100` versus `17/50`. CE-1 geometric factor: `sum_{a<j} lambda^a = 2^n(1-lambda^j)` (checked `n=1,2,3`, `j=3..6`), so the printed `1-lambda^j` omits `2^n`.
  4. **Statement-fidelity findings (audit, no change to actual-Wilson status).** (SF-1, minor correction) the pinned-determinant report's cascade box `B_eff(lambda) > 281/1152` for every `lambda in [0,1)` is false at `lambda=0`; correct is `>= 281/1152`, equality iff `lambda=0`, strict on `(0,1)` (the report's own bottom line already uses `>=`). (SF-2, wording) the card's "cancel to 1.4%" should be exact `25/1959 = 1.276%` relative to `|L_det|` (or `25/1934 = 1.293%` relative to `Q_det`); the body's `25/1959 ~ 1.28%` is correct. (SF-3, predecessor audit coverage) the earlier formal-core file has 21 `theorem` declarations but only 17 `#print axioms` lines, omitting `monomials_channels`, `row_sum_F2_coeff_doubled`, `p0_witness_values`, `gamma2_rational`; all are closed `by decide` Nat identities with no `sorry`/custom axiom in source, so no mathematical impact, only 17/21 audit coverage.
- **Scope:** finite combinatorics, exact rational algebra, finite-dimensional/local/model-class statements, and certified rational-interval enclosures only. General analytic proofs of the source reports (tree-localization lower bound, noise threshold asymptotics, infinite-dimensional Hilbert cascade residual, actual Balaban/Smith flow) are not re-formalized in Lean and are credited to the seed corpus. **No actual 4D SU(2) Wilson statement is proved or claimed here:** `(O4c)/(LOC2*)` uniform-in-background, complex-`B` holomorphy/print lock, actual `c2_infinity = B_L`, actual history independence, actual `B_eff = B_L` or `<= B_L`, the 4D pinned Balaban determinant, 2D/3D separators, and the bridge remain `OPEN`.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`; `149/1000 < B_L(13) < 3/20`, `1/8 < B_L(13)`, `B_L(3) in (0.06391,0.06392)`, `A_L(3) in (0.40814,0.40815)`, `A_L(13) in (0.95290,0.95291)`; `L_det=-653/6144`, `Q_det=967/9216`, `c2_det=-25/18432`, `227/2592`, `307/221184`, wrong truncation `427/2048`, `B_eff(0)=281/1152`, derivative coefficient `1909/18432`, cascade values listed above; `887/6144`, `521/2048`, `400/529`, `K=[[2,1/2],[1/2,3]]`; `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, `4112408592388096`, `720`; `W_4=-13/12`, `W_8=-641/280`; report-report fractions `1/25,1/40,1/8,3/20,1/50,23/200`; neutral `9/100,17/50`; scale seed values `2,1/2,-1` vs `2,1,0`; CE-1 `7/4,37/16`.
- **Files:** `C11Core.lean` (51 kernel-checked theorems, `#print axioms` for all 51), `lean_build.log` (exit 0, standard kernel axioms only), `cert.py` / `cert.log` (pure stdlib independent exact certificate, 85 PASS / 0 FAIL), `audit.py` / `audit.log` (reproducibility/axiom/statement audit, 31 PASS / 0 FAIL), `STATEMENT_FIDELITY.md`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** A 51-theorem kernel-checked rational/finite core and 85-check independent certificate for the pinned Gaussian-determinant coefficients, `N_chain`/`15D` Wick witness, noise-bound counterexample, scale-section/residual models, and CE-1 factor, with three precise statement-fidelity corrections and no claim on the open actual-Wilson analytic roots.
- **Opening exploited:** the consolidated C11 renormalization-chain corpus - pinned determinant computation with full cubic channel, pinned 2x2 straddle, sharper `N_chain`/`15D` testbed, total-contraction noise/neutral-mode counterexamples, single-scalar residual and scale-section erratum, CE-1 erratum - focusing on the strongest exact rational/finite/algebraic core and statement fidelity.
- **Ledger item(s) moved:** C11-L6 (pinned Gaussian-determinant rational core: OPEN for exact 4D pinned Balaban; now exact finite/local rational core `PROVED`/kernel-checked and independently certified, with cascade bound corrected to `>=` at `lambda=0`); C11-L3 (finite `N_chain` witness and `15D` saturation core machine-checked/independently reproduced); C11-L4 and C11-L5 (finite rational/algebraic noise, visibility, residual, scale-section and CE-1 cores machine-checked; actual-Wilson/analytic roots remain `OPEN`); C11-L1/L2/L7/L8 audit-only, unchanged `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

| Ledger item | Seed opening exploited | Result delivered here | Status change |
|---|---|---|---|
| C11-L6 | Full determinant identity with cubic channel; exact rational `L_det,Q_det,c2_det` at three masses; no-cubic error; cascade `B_eff(lambda)`; pinned 2x2 matrices and rational straddle | 23 Lean `Det` theorems: all channel sums, sign flips, `281/1152>3/20`, derivative coefficient, five exact cascade samples, general cascade numerator formula, `K`/`F` inverses, `ell`, `tau*`, pinned values, straddle; exact certificate section B | OPEN for 4D pinned Balaban; **finite/local model rational core `PROVED` / kernel-checked and certified**; cascade endpoint wording corrected (`>=`) |
| C11-L3 | `N_chain(1)=237686` and `D=10` lower witness; leading ratio `720`; diagonal simultaneous `15D` saturation | 8 Lean `Chain` theorems: `N_chain(1)` sum, `237686>2401`, `7^4=2401`, `N_chain(10)>C(16,6)^4`, `6!=720`, `15D` doubled arithmetic, partial strictness; `cert.py` DP + brute-force `C_k(1)` and monotone ratios `D=1..10` | finite combinatorics/arithmetic **`PROVED` / independently certified**; no actual-Wilson closure |
| C11-L4/L5 | Printed noise-bound witness; exact propagation; `p=1` closed form; hidden-Q `W_N`; report-report residual witnesses; scale-section erratum/sign reversal; neutral histories; CE-1 geometric factor | 20 Lean theorems across `Noise`, `Visibility`, `ScaleSection`, `Residual`, `CE1`; `cert.py` sections D/E (rational grid propagation, hidden-Q alternating identity, certified interval sign reversal, etc.) | finite/abstract/model-class **`PROVED` / `COUNTEREXAMPLE` machine-checked and certified**; actual-Wilson `c2_infinity`, history independence, `B_eff=B_L` remain `OPEN` |
| C11-L1/L2/L7/L8 | Conditional O4c/LOC2 readings, print lock, 2D/3D separators, consumer DAG | No Lean theorem or certificate asserts any actual-Wilson or print-level claim; audit-only map in `STATEMENT_FIDELITY.md` | unchanged `OPEN` |

No prior slot had formalized the preceding campaign's determinant, `N_chain`/`15D`, noise-propagation, hidden-Q, scale-section, CE-1 rational core in Lean; this is the assigned formalization/reproducibility lane.

---

## 2. Machine-checked Lean core (`C11Core.lean`)

Toolchain: `leanprover/lean4:v4.37.0-rc2`; the file imports only core Lean `Init`, uses no Mathlib, no `sorry`, no custom `axiom`, and no `native_decide`. It compiles with `lean C11Core.lean`, exit code 0 (`lean_build.log`). `#print axioms` is run for every one of the 51 declarations:

- 17 declarations depend on no axioms;
- the other 34 depend only on the standard kernel axioms {`propext`, `Classical.choice`, `Quot.sound`} (some only `propext`); none depends on `sorryAx` or any custom axiom.

Declaration groups:

1. **`C11Core.Det` (23).** Exact rational channel/identity checks using cross-multiplied integer rationals (`IQ`):
   `L_det_m1`, `c2_det_m1`, `no_cubic_wrong`, `Beff_zero_m1`, `c2_det_half`, `c2_det_two`, `sign_nonuniversal`, `Beff_zero_gt_3_20`, `cascade_deriv_coeff`, `cascade_lambda_zero/quarter/half/three_quarter/nine_tenths`, `cascade_num_formula`, `pinned_K_adj`, `pinned_F_inv`, `pinned_ell_inv`, `pinned_tau_low/high`, `pinned_Beff_low/high`, `pinned_straddle`.
2. **`C11Core.Chain` (8).** `N_chain_one`, `N_chain_one_gt_old`, `old_D1_value`, `N_chain_ten_gt_old`, `leading_ratio`, `diag_single_coordinate`, `diag_channels_doubled`, `diag_partial_strict`.
3. **`C11Core.Noise` (5).** `actual_weighted_sum`, `printed_bound_value`, `printed_bound_false`, `p1_delta_recurrence_numerator`, `p1_product_recurrence_numerator`.
4. **`C11Core.Visibility` (4).** `W4_value`, `W4_alternating_formula`, `W8_value`, `W_growth_witness`.
5. **`C11Core.ScaleSection` (4).** `corrected_values`, `old_printed_values`, `cocycle_quadratic` (expanded Int polynomial identity), `block_section_identity`.
6. **`C11Core.Residual` (5).** `W1_cancellation`, `W2_R1_only`, `W3_R3_only`, `W4_both`, `neutral_histories`.
7. **`C11Core.CE1` (2).** `geometric_n1_j3`, `geometric_n2_j3`.

Proof notes for the two general identities:

- **Cascade numerator formula.** With `t = 1 + d/td = (td+d)/td`, writing
  `B(t)` over `18432 td^2` gives numerator `4521 td^2 - 1959(td+d)td + 1934(td+d)^2`.
  The kernel-checked Nat identity `cascade_num_formula` states
  `4521 td^2 + 1934(td+d)^2 = 4496 td^2 + 1959(td+d)td + 1909 d td + 1934 d^2`.
  Subtracting `1959(td+d)td` from both sides (all terms in the report identity
  are integers; the numerator is positive) yields
  `B(1+d/td) = (4496 td^2 + 1909 d td + 1934 d^2)/(18432 td^2) = 281/1152 + (1909 d td + 1934 d^2)/(18432 td^2) >= 281/1152`,
  using `1507*3 - 653*3 + 967*2 = 4496 = 281*16`. This yields the corrected
  cascade statement (equality only `d=0`, i.e. `lambda=0`). The Lean core checks
  the exact numerator identity and all sample values; the one-line algebra is
  reproduced in `cert.py` for `d,td` grids and explicit points.
- **Scale-section cocycle.** For `c_1(s)=gamma s^2`, expanding
  `b t + gamma s^2 - gamma(s+t)^2` gives `b t - gamma st - gamma st - gamma t^2`;
  Lean proves this expanded Int identity universally (`cocycle_quadratic`) and
  the block specialization (`block_section_identity`). The numerical erratum
  values and certified sign reversal are checked exactly in `cert.py`.

---

## 3. Independent exact certificate (`cert.py`)

`cert.py` is pure Python 3 standard library (`fractions`, `functools`, `math`), deterministic, reads no files, imports no seed code. It uses exact `Fraction` arithmetic and exact rational interval arithmetic (atan/atanh series with explicit tail bounds). Final line: `SUMMARY PASS=85 FAIL=0 TOTAL=85`.

- **Section A (16 checks):** certified rational intervals for `pi`, `ln 2`, `ln 3`, `ln 13`; `c_G = 11/(3 pi^2)`, `c_* = 17/(3 pi^4)`, `gamma_2 = 51/121`, `A_L(3)`, `B_L(3)`, `A_L(13)`, `B_L(13)` matching the quoted decimals; `149/1000 < B_L(13) < 3/20`, `1/8 < B_L(13)`, `B_L(13)` decimal bracket, `B_L/A_L = 17/(11 pi^2)`.
- **Section B (26 checks):** all determinant channel sums and sign flips, `B_eff(0)=281/1152`, no-cubic error, cascade samples, numerator identity on `d,td=1..25` and explicit points, `K/F` two-sided inverses, `ell((I-F)^{-1})=400/529`, fixed-point couplings, pinned `B_eff` values, straddle.
- **Section C (13 checks):** exact 4D strict-chain DP `C_k(D)` for `D=1..10`; independent brute-force comparability enumeration of all subsets of `{0,1}^4` agrees with `C_k(1)=(16,65,110,84,24,0)`; Stirling/surjection counts `(1,62,540,1560,1800,720)`; `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`; ratios strictly increasing below `720`; diagonal `15D` moment channel arithmetic and direct `z2=15` expectation.
- **Section D (25 checks):** noise witness actual `1/2`, printed `1/4`; exact propagation formula on rational grid (`N=2..5`, 4 seeds); `p=1` closed form `j=0..100`; hidden-Q `W_4=-13/12`, `W_8=-641/280`, alternating identity `N=2..40` even, growth, `W_100/100` inside certified `ln2-1` bracket; cocycle on rational grid; scale-section corrected/old values, certified sign reversal at `L=3` and `L=13`; report-report; neutral histories; CE-1 geometric factor for `n=1,2,3`, `j=3..6`.
- **Section E (3 checks):** the two wording findings on the pinned-determinant report with exact ratios `25/1959`, `25/1934` and endpoint equality `B_eff(0)=281/1152`.

`audit.py` (pure stdlib) verifies this core's hygiene, 51/51 axiom prints, standard axioms only, no `sorryAx`, certificate summary, the predecessor audit gap, and the statement-fidelity line locks; `audit.log`: `SUMMARY PASS=31 FAIL=0 TOTAL=31`.

---

## 4. Statement fidelity, axioms, and what is not proved

Full line-locked table and proofs are in `STATEMENT_FIDELITY.md`. Summary:

- **SF-1 (minor correction, pinned-determinant report eq. (3.4)).** The strict `B_eff(lambda) > 281/1152` for every `lambda in [0,1)` fails at `lambda=0`, where the exact value is `281/1152`; the report's own bottom line already uses `>=`. Corrected: `B_eff(lambda) >= 281/1152` with equality iff `lambda=0`, strict on `(0,1)`. The lower bound `> 3/20 > B_L(13)` is unchanged.
- **SF-2 (wording, same report).** Card "cancel to 1.4%" vs exact `25/1959 = 1.276%` relative to `|L_det|` or `25/1934 = 1.293%` relative to `Q_det`; body's `25/1959 ~ 1.28%` is correct; card should say `~1.28%`/`~1.3%`. No mathematical change.
- **SF-3 (predecessor audit coverage).** The earlier formal-core file declares 21 theorems but runs `#print axioms` on 17, omitting four closed `by decide` Nat identities. Source has no `sorry`/custom axiom/`native_decide`; no mathematical impact, but audit coverage is 17/21. This report prints axioms for all 51/51 declarations.

**Explicit non-claims (remain `OPEN`):** actual 4D SU(2) Wilson `(O4c)/(LOC2*)` uniform-in-background and `(W),(H),(A),(TL),(B5')`/print-level readings; complex-`B` holomorphy and line-level print lock; analytic limits `S -> infinity`, horizon asymptotics, weighted-Dini tails and infinite-dimensional cascade theorems (only finite/algebraic slices are machine-checked); actual Wilson `c2_infinity = B_L`, history independence, `B_eff = B_L` or `B_eff <= B_L`; exact 4D pinned Balaban Gaussian-determinant `B_eff`; actual-Wilson testbed separators; consumer bridges; mass gap, existence, Clay. No finite, rational, local-model, or conditional result here is presented as a 4D Wilson proof.

---

## 5. Reproducibility

From the directory containing the files:

```sh
lean C11Core.lean          # exit 0; lean_build.log has 51 axiom-audit lines, 17 axiom-free, standard axioms only
python3 cert.py            # SUMMARY PASS=85 FAIL=0 TOTAL=85
python3 audit.py           # SUMMARY PASS=31 FAIL=0 TOTAL=31
```

All scripts are deterministic and pure standard library; the certificate reads no files and imports no seed module. Seed report results are credited to the preceding campaign reports; no external source or unlicensed material was copied or used as a proof input.

**Final labels.** Pinned determinant rational identities, cascade samples/numerator identity, pinned 2x2 inverse/ell/straddle, `N_chain` arithmetic and `15D` saturation arithmetic, noise-bound witness, exact propagation finite checks, `p=1` recurrence identity, hidden-Q exact `W_4/W_8` values and growth witness, scale-section cocycle/values/sign certificates, report-report residual witnesses, neutral history values, CE-1 geometric witness, certified rational intervals: `PROVED` / `CERTIFIED` (kernel-checked or exact rational/symbolic/interval certificate). General asymptotic and analytic proofs quoted from seeds: `PROVED` in their source reports, not re-formalized here. Model-class counterexamples (pinned determinant sign/straddle, cascade, noise, hidden Q, scale-section, neutral): `COUNTEREXAMPLE` in stated model classes only. Statement-fidelity SF-1/SF-2: minor corrections; SF-3: audit coverage gap with no mathematical change. Actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, complex-`B`, `c2_infinity=B_L`, history independence, `B_eff=B_L`/`<=B_L`, 4D pinned Balaban determinant, testbed separators, bridge, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
