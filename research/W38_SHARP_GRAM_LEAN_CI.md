# Kernel-checked sharp SDPI Gram frontier, threshold algebra, sector erratum, and Lean verification CI

**Role:** Campaign C23 (Lean formalization, statement fidelity, verification CI) - Bridge/Consumer 2.

All labels are stated once at the end. This package is exact conditional rational algebra and kernel-checked finite algebra; it proves no actual 4D SU(2) Wilson estimate, no continuum mass gap, and no Clay theorem.

## 0. Verdict at a glance

1. **Kernel-checked sharp R9/SDPI Gram frontier (`PROVED`, Lean 4 core).** The new module formalizes the sharp single-step closure `C_B*(n) = (1 + K0/n)(1 + (u/m) K1/(n - K1))` with only `n > K1`, the exact scalar Gram frontier identity, and the **sharp converse**: an explicit rational scalar `2 x 2` block attains `alpha = u - m`, `beta0 = 1 + K0/n`, `kappa = K1/n` and saturates Gram exactly at `C_B*`. Every `CB < C_B*` fails. Thus no better constant exists in the three-scalar-bound box. Also formalized: the `n^{-2}` leakage variant `C_B**(n) = (1 + K0/n)(1 + (u/m) K1/(n^2 - K1))` (`kappa <= K1/n^2`), its dominance `C_B** <= C_B*` for `n >= 1`, and dominance of `C_B*` over the older lossy closure constant `1 + (K0 + 2 K1 + 4 u K1/m)/n` under `K0 + 2 K1 <= n`.
2. **Kernel-checked optimizer and finite-`n` threshold algebra (`PROVED`).** Leading-exponent boundary threshold `K1* = n0 (1-a)^2/[4(1+a)]`, exact identity `4 * (old /16 threshold) = (sharp /4 threshold)`, strict `old < sharp` on `0 < n0`, `0 <= a < 1`; boundary-stationarity equivalence; uniqueness of the positive interior optimizer; exact finite-`n` rigorous-bound quadratic `16 K1^2 + 12 n0 K1 - 3 n0^2 = 0`, monotonicity, proof that any nonnegative rational root is `< n0/4`, exact rational bracket `(79/200, 99/250)` around `(sqrt(21)-3)/4 = 0.3956439...`, and exact values `bdPoly 2 (79/200) = -59/2500`, `bdPoly 2 (99/250) = 204/15625`.
3. **Single-edge Hermite sector bound and a certified erratum (`PROVED` / `ERRATUM`).** For `q = p(1-p)`, `sectorKappa(p,delta) = q delta^2/(1 + delta + q delta^2)` is maximized at `p = 1/2`, giving exactly `1/(16 n^2 + 8 n + 1) = 1/(4n+1)^2 <= 1/(16 n^2)` at `delta = 1/(2n)`. The intermediate expression `1/((n')^2 + 2 n' + 1)` in the Campaign C12 P1 report is a typo: at `n' = 2n = 4` it gives `1/25`, whereas the true value is `1/81` (`1/(2n'+1)^2`); the final formula `1/(16n^2+8n+1)` and the downstream `K1 = 1/16` conclusion are unaffected. `sector_erratum_witness` proves `kappa(1/2,1/4) = 1/81` and `1/81 != 1/25` in Lean; `checks.py` rechecks it exactly.
4. **Production verification CI gate.** `verify_ci.py` rebuilds the candidate chain in a clean sandbox, compiles **all 11 public Init-only Lean modules** (exit 0), prints and checks axioms for **all 58 candidate theorems** (all standard `[propext, Classical.choice, Quot.sound]`, zero `sorryAx` / `ofReduceBool` / `trustCompiler`), scans the public tree comment/string-aware (101 files, 30,441 lines, 2,158 declarations, 907 theorems; 3 declared `sorry` placeholders only; 0 other banned code tokens; 0 import cycles among 163 internal edges), and checks the recorded exact-rational suite. Result: **24 PASS, 0 FAIL, 3 public-doc FLAGs**.
5. **Statement-fidelity flags (reported, not edited):** `docs/FORMALIZATION.md` still says source files avoid `sorry` although 3 declared code placeholders remain; public docs/Lean comments contain **190 sanitizer-debris hits in 20 files** (`lean/YM/report/`, `YM.report.`, `report-NNN`); **17 unique `lean/...` paths referenced in public docs do not exist** (the largest clusters are the `report/` path debris and two misplaced module paths). Exact file lists are in `statement_fidelity.json` for the integrator.

## 1. Kernel-checked theorem chain (`lean/YM/SharpGram/Core.lean`)

The module imports only `YM.W37_377.Core`, which transitively imports the public rational block algebra and tower core (all `import Init` only; no Mathlib). Axiom audit: `#print axioms` for all 58 theorems prints exactly `[propext, Classical.choice, Quot.sound]` (58/58, no `sorryAx`, no `Lean.ofReduceBool`, no `trustCompiler`). The public dependency tower core audit also prints 38/38 standard-axiom theorems.

### 1.1 Sharp Gram frontier and closure (`PROVED`)

Definitions: `sharpCB_r K0 K1 n r = (1 + K0/n)(1 + r K1/(n - K1))`, `sharpCB K0 K1 n u m = sharpCB_r K0 K1 n (u/m)`.

- `sharpCB_r_closed` / `sharpCB_eq_alt`: `sharpCB = (1+K0/n) * (1 + (u/m - 1)(K1/n))/(1 - K1/n)`.
- `gram_frontier_iff`: for a scalar block `B` with `0 < B.D`, `0 < B.S`, `0 <= Bc`, `0 < CA`, `0 < CB`, `B.alpha < CA`,
  `B.gramPSD Bc CA CB <-> B.beta Bc + B.deltaSq Bc/(CA - B.alpha) <= CB`.
- `alpha_ratio_le`: `alpha/(CA - alpha) <= (CA - m)/m` when `CA > 0`, `m > 0`, `alpha <= CA - m`.
- `sharp_frontier_le`: under `0 < m`, `K0, K1 >= 0`, `0 < n`, `K1 < n`, `alpha <= CA - m`, `beta0 <= 1 + K0/n`, `kappa <= K1/n`,
  `beta + deltaSq/(CA - alpha) <= sharpCB K0 K1 n CA m`.
- `sharp_gramPSD`: the same hypotheses plus `CA > 0` imply `B.gramPSD Bc CA (sharpCB K0 K1 n CA m)`. The older closure needed `2 K1 <= n` and `K0 + 2 K1 <= n`; here only `n > K1` is required.

Proof structure (exact rational algebra): `beta = beta0/(1-kappa)` and `deltaSq = alpha beta kappa` (public base identities); split `deltaSq/(CA-alpha) = (alpha/(CA-alpha)) beta kappa`; bound `alpha/(CA-alpha) <= u/m - 1`; then use monotonicity of `(1 + (r-1) kappa)/(1 - kappa)` in `0 <= kappa <= K1/n < 1` for `r = CA/m >= 1`. The closed form gives `C_B*`.

### 1.2 Sharp converse: explicit rational attainer (`PROVED`)

For parameters `K0 >= 0`, `0 < K1 < n`, `0 < m < u`, set `t = u - m` and

`attainerBlock K0 K1 n m u = { A := t K1 (n-K1), C := K1, D := n/[t (n-K1)] }`, `attainerBc = (1 + K0/n) A`.

Theorems: `attainer_A_pos`, `attainer_D_pos`, `attainer_S_eq` (`S = t K1 (n-K1)^2/n`), `attainer_S_pos`, `attainer_alpha` (`alpha = u-m`), `attainer_kappa` (`kappa = K1/n`), `attainer_beta0` (`beta0 = 1+K0/n`), `attainer_beta`, `attainer_frontier` (`beta + deltaSq/(u-alpha) = sharpCB`). Then:

- `sharp_converse`: for `0 < CB`,
  `(attainerBlock ...).gramPSD (attainerBc ...) u CB <-> sharpCB K0 K1 n u m <= CB`.
- `sharp_converse_fail`: if `0 < CB < sharpCB` then Gram fails at that block.

This proves exact optimality of the three-scalar-bound closure: no improvement is possible without extra measure-specific structure (e.g. correlations between `delta^2`, `alpha`, `kappa`). Concrete calibration: `calBlock = {A:=1, C:=1/3, D:=10/9}`, `Bc = 11/10` has `alpha = 1`, `kappa = 1/10`, `beta0 = 11/10`, frontier `143/90` at `(u,m) = (4/3, 1/3)`, `K0 = K1 = 1, n = 10`; `calBlock_gram` proves Gram holds at `143/90`, `calBlock_gram_fail` proves it fails at `CB = 1`.

### 1.3 `n^{-2}` leakage variant and dominance over the old closure (`PROVED`)

- `sharpCB2 K0 K1 n u m = (1 + K0/n)(1 + (u/m) K1/(n^2 - K1))`.
- `sharp_frontier_le2`, `sharp_gramPSD2`: same hypotheses with `kappa <= K1/n^2` and `K1 < n^2`.
- `sharpCB2_le_sharpCB`: for `K0 >= 0`, `K1 >= 0`, `n >= 1`, `K1 < n`, `m > 0`, `u >= 0`, `sharpCB2 <= sharpCB`.
- `sharpCB_le_old`: for `n > 0`, `u >= 0`, `m > 0`, `K0, K1 >= 0`, `K0 + 2 K1 <= n`,
  `sharpCB K0 K1 n u m <= oldCB K0 K1 u m n := 1 + (K0 + 2 K1 + 4 u K1/m)/n`.
- Calibrations: `sharpCB 0 (1/2) 2 2 1 = 5/3`, `oldCB 0 (1/2) 2 1 2 = 7/2`, `sharpCB2 0 1 2 2 1 = 5/3`, `sharpCB2 0 1 4 2 1 = 17/15`.

### 1.4 Leading optimizer and exact finite-`n` switch (`PROVED`)

- `K1starSharp n0 a = n0 (1-a)^2/[4(1+a)]`; `four_mul_K1star`: `4 * K1star n0 a = K1starSharp n0 a` (where `K1star` is the existing public `/16` threshold); `K1starSharp_pos`; `K1star_lt_sharp`: old `/16 <` sharp `/4` on `0 < n0`, `0 <= a < 1`.
- `lead_boundary_stationary_iff`: for `1 + a != 0`,
  `n0 (1-a)^2 = 2 K1 (1+a)((1+a)+(1-a)) <-> K1 = K1starSharp n0 a`.
- `lead_stationary_unique`: the interior equation `n0 m^2 = 2 K1 u0 (u0 + m)` has at most one positive solution (`n0 > 0`, `K1 >= 0`, `u0 > 0`).
- Finite-`n` rigorous-bound branch: `rigC n0 K1 = 2 K1/n0 + 8 K1^2/(3 n0^2)`, `bdPoly n0 K1 = 16 K1^2 + 12 n0 K1 - 3 n0^2`. Theorems: `rigC_half_iff` (`rigC = 1/2 <-> bdPoly = 0` for `n0 != 0`); `bdPoly_lt_of_lt` (strict monotonicity on `K1 >= 0`); `bdPoly_at_quarter` (`bdPoly n0 (n0/4) = n0^2`); `bdRoot_lt_leading` (any nonnegative rational root is `< n0/4`); `bdPoly_two_lo` (`< 0`), `bdPoly_two_hi` (`> 0`), `bdRoot_two_bracket` (any nonnegative rational root at `n0 = 2` lies in `(79/200, 99/250)`). All exact, no floating point.

### 1.5 Single-edge Hermite sector and erratum witness (`PROVED` / `ERRATUM`)

- `sectorQ p = p(1-p)`; `sectorQ_le_quarter` (for all rational `p`), `sectorQ_half = 1/4`, `sectorQ_nonneg` on `[0,1]`.
- `sectorKappaQ q delta = q delta^2/(1 + delta + q delta^2)`, `sectorKappa p delta = sectorKappaQ (sectorQ p) delta`.
- `sectorKappaQ_mono`: nondecreasing in `q >= 0` (for `delta > 0`); `sectorKappa_le`: `sectorKappa p delta <= sectorKappa (1/2) delta` for `0 <= p <= 1`.
- `sectorKappa_half_eq`: `delta^2/(4 + 4 delta + delta^2)`.
- `sectorKappa_erratum`: for `n > 0`, `sectorKappa (1/2) (1/(2n)) = 1/(16 n^2 + 8 n + 1)`; `sectorKappa_square_form`: also `= 1/(4n+1)^2`; `sectorKappa_le_n`: `<= 1/(16 n^2)`.
- `sector_erratum_witness`: `sectorKappa (1/2) (1/4) = 1/81` and `1/81 != 1/25`. The Campaign C12 P1 report's intermediate `1/((n')^2 + 2 n' + 1)` evaluates to `1/25` at `n' = 4`; the correct intermediate is `1/(4(n')^2 + 4 n' + 1) = 1/(2n'+1)^2`. Final displayed formula and all conclusions unaffected.

## 2. Independent exact-arithmetic checks (`checks.py`, 331 PASS / 0 FAIL)

`checks.py` is pure Python 3 stdlib, deterministic (private LCG, no `random` internals, no file reads, no network, exact `Fraction` only):
- 18 random rational parameter rows: closed-form identity, attainer positivity and `alpha/beta0/kappa/Schur/frontier` identities, Gram determinant zero at `C_B*`, strictly negative at `0.99 C_B*`, Gram holds at `C_B*` and fails below.
- 16 arbitrary positive-definite rational blocks satisfying the three scalar bounds: the frontier inequality holds; 20 admissible parameter rows verify `sharpCB <= oldCB`; `n^{-2}` variants, closed form, benchmark `5/3`, `17/15`, and `sharpCB2 <= sharpCB`.
- Thresholds: `4 * old = sharp`, old `<` sharp, boundary stationary iff; `rigC = 1/2 <-> bdPoly = 0`; exact values `bdPoly 2 (79/200) = -59/2500`, `bdPoly 2 (99/250) = 204/15625`; `sqrt(21)` rational bracket `(458/100)^2 < 21 < (459/100)^2`; strict monotonicity.
- Sector: 20 random `p` rows verify `q <= 1/4`, monotonicity and closed forms; exact formula for several `n`; single-edge sector identities `m = 1..14` for `n = 2,3,4,8,16` (mirroring the C12 P1 check); erratum witness `1/81 != 1/25`.
- Calibration: `calBlock` values, frontier `143/90`, Gram at frontier, failure at `1`.

## 3. Verification CI gate (`verify_ci.py`)

Pure stdlib, read-only on `public repository`, writes only under the slot directory (`ci_build/`, `logs/`, `ci_manifest.json`, `statement_fidelity.json`). Exit 0 iff all hard checks pass (`--strict-public` upgrades FLAGs to failures). Current run: **24 PASS / 0 FAIL / 3 FLAG / 3 INFO**.

1. **Candidate static scan:** no code-level `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`; imports restricted to `YM.W37_377.Core` / `YM.SharpGram.Core`; no sanitizer-risky W-label tokens in comments; 58 theorems, 13 defs, 995 lines.
2. **Clean sandbox rebuild:** copies pinned public base chain + candidate into `ci_build/`, compiles every module exit 0 with pinned `leanprover/lean4:v4.37.0-rc2`; generates/copies `AxiomAudit.lean`; 58/58 axiom lines standard or empty; public dependency tower audit 38/38 standard; no `sorryAx`, `Lean.ofReduceBool`, `trustCompiler`, or errors.
3. **Public tree audit:** 101 `.lean` files, 30,441 lines, 2,158 declarations (907 theorems); exactly 3 code `sorry` placeholders (`ChallengeV02` final target: 1; the two-placeholder target module: 2), no other banned code tokens; internal import graph acyclic (163 internal edges); **11 Init-only modules compile exit 0** (all rational cores including the new module's dependency chain).
4. **Statement-fidelity / public-doc flags:** (i) `docs/FORMALIZATION.md` asserts "The source files avoid `sorry`..." and "It avoids `sorry`..." while 3 declared code placeholders exist; (ii) 190 sanitizer-debris hits in 20 files (40 in the SDPIGram upgrade module, 33 in the cavalry module, 28 in `research/LEAN_FIDELITY_AUDIT.md`, 19 in the base SDPIGram module, 12 in `research/WILSON_PSTS_AUDIT.md`, ...); (iii) 17 unique non-existent `lean/...` paths referenced in public docs (mostly `lean/YM/report/...` debris plus two misplaced module paths). Exact lists are in `statement_fidelity.json`.
5. **No public edits:** the gate reads `public repository` only; the report/Lean candidate is submitted to the private integrator inbox.

## 4. Consumer bridge and dependency placement

- **R9 / SDPI Gram consumer:** `sharp_gramPSD` supplies the exact per-level split constant `C_B*` under the named scalar inputs `(alpha <= u-m, beta0 <= 1+K0/n, kappa <= K1/n, n>K1)`. `sharp_converse` certifies that this constant cannot be improved in the abstract scalar box. The `n^{-2}` consumer for the natural weighted-coherence regime (`kappa <= K1/n^2`) is `sharp_gramPSD2`; `sharpCB2_le_sharpCB` proves it is at least as strong as the `n^{-1}` closure for `n >= 1`. The older lossy constant remains a valid theorem and `sharpCB_le_old` shows the new constant is no larger when `K0 + 2K1 <= n` - no existing Lean theorem is contradicted or modified.
- **Tower / Cor. 102:** the closure keeps the public tower-product machinery unchanged; along `n_j = 2^j n_0` the sharp `C_B*` is strictly better at every level than the old closure, and the leading threshold `/4` is the exact boundary optimizer for the leading exponent (the `/16` public theorem is the valid conservative bound for the old lossy closure). The finite-`n` switch and bracket replace any reading of the leading `/4` as a finite-`n` exact optimizer; the certified exact-product optimizer (C12 computation report) remains the sharper finite-`n` consumer.
- **block-averaging route / Cor. 102:** no edge to mass-gap route existence, UV, OPE, `B°`, `(CTL)_s`, `O4c`, `c_2^∞=B_L`, `L10`, `I1/I2`, or Clay; actual-Wilson `(M1)-(M4)` and `(H1)` remain open. All Lean results are exact rational algebra conditional on their stated scalar hypotheses, not actual Wilson estimates.

## 5. Credit and inputs

Read-only internal mathematical inputs: the R9 optimized Gram-margin report (sharp block lemma `delta^2 <= alpha beta kappa`, `/4` leading threshold), the Campaign C12 sharp-converse proof report (Theorem 1 and its scalar extremizer), the C12 exact-product optimizer report, the C12 `n^{-2}` closure and product-Gaussian audit report, and the public rational SDPIGram / tower Lean cores. No external papers, repositories, or unlicensed material were copied or used as proof inputs; no network access was used. All new Lean and Python files are original and pure stdlib/Init.

## 6. Reproduction

From this campaign slot directory (`checks.py`, `verify_ci.py` and `logs/` are in the submitted package):
```sh
python3 checks.py > checks.log                 # 331 PASS / 0 FAIL
python3 verify_ci.py > ci_gate.log             # 24 PASS / 0 FAIL / 3 public-doc FLAG
# direct compile (no Mathlib):
LEAN_PATH=ci_build ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean \
  ci_build/YM/SharpGram/AxiomAudit.lean        # all 58 theorems standard-axiom only
```
After landing at `lean/YM/SharpGram/{Core,AxiomAudit}.lean`, the module can be checked with `LEAN_PATH=. lean YM/SharpGram/AxiomAudit.lean` from a checkout with the public Init-only dependency chain.

---

**Label ledger (stated once):** `PROVED` - all 58 Lean theorems in `YM.SharpGram.Core` (standard axioms only), 331/331 exact rational checks, 11/11 public Init-only modules compile, 58/58 theorem axioms audited, public tree static/acyclic checks. `ERRATUM` - the intermediate single-edge sector expression `1/((n')^2+2n'+1)` in the C12 P1 report is a typo (`1/25` at `n'=4`); true value `1/81`, final formula and conclusions unaffected. `FLAG` - public-doc `sorry` wording, 190 sanitizer-debris hits, 17 nonexistent `lean/...` path references (listed in `statement_fidelity.json`). `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` on all tori, Cor. 102 diagonal-limit/regularity package, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
