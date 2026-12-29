# Machine-Checked Finite-N Walsh/LP Core for Flux/Twist Sector Thresholds

## Integrator card

- **Exact claims/labels:**
  - `PROVED` (Lean 4 kernel, pure `Init`, no `sorry`/custom axioms): finite rational Walsh dictionary and master flux identities on the centre group `K = Z_2^3` (`walsh_inv`, `d_eq`, `flux_identity`, `pflux_eq_eighth`); exact rational LP weak duality (`weak_duality`), certified uniform-slice upper bound (`cert_upper_bound`), sharp primal attainment (`cert_sharp`), blind-subset unboundedness (`blind_no_bound`).
  - `PROVED` (Lean 4 kernel `decide +kernel`): the all-127-subset rational certificate table verifies every mask, proves every certificate is valid primal/dual or blind, and kernel-checks the `K_S` distribution `35 blind, 28×3/2, 28×5/4, 35×1, 1×7/8` (`certsOk_true`, `certStats_true`, `certList_verify_all`, `mask_cert_exists`).
  - `PROVED` (Lean 4 kernel): rational threshold implication `z ≤ A`, `δ > 0`, `pflux ≤ (δ−A)/(1+δ)` ⇒ `z + (1+δ) pflux ≤ δ` (`threshold_rat`), the rational form of `Z ≤ 1+δ` / `X ≤ log(1+δ)`.
  - `PROVED` (independent Python stdlib exact audit): `c = 1/8192`, exact rational bracket `1/8192 < e^(1/8192)−1 < 1/8191` with width `< 10^-70`, quoted constants and strict threshold-ladder ordering; 127-mask `K_S` distribution and `CertData.lean` exact agreement; 15 inherited source line-locks.
- **Scope:** finite-N positive centre-graded rational/algebraic layer only. No actual 4D SU(2) Wilson principal-box value, sector gap, twisted ratio, anisotropy switching theorem, or continuum input is proved here; those C04 items remain `OPEN`. The multi-defect 64-vertex catalogue, shape-slice refinements, analytic `exp` identification, and actual Wilson transfer inputs are not newly formalized in Lean.
- **Constants:** `c = 1/8192`; `δ = e^c−1 ∈ (1/8192, 1/8191)` (exact rational bracket width `< 10^-70`; quoted `δ = 1.220777633837710765e-4`); `P = δ/(1+δ)`; uniform slice `K_S ∈ {3/2, 5/4, 1, 7/8}` with `K_S = +∞` on the 35 blind subsets; threshold constants `r_1c = (3+δ)/(3(1+δ))`, `r_23 = (5+δ)/(5(1+δ))`, `r_13 = 1/(1+δ)`, `r_all = (7−δ)/(7(1+δ))`.
- **Files:** `lean/YM/FluxTwistWalshLP/Core.lean`, `lean/YM/FluxTwistWalshLP/CertData.lean`, `lean/AxiomAudit.lean`, `certs/walsh_lp_certs.json`, `code/{render_lean.py,audit_sources.py,verify_certs.py,statement_fidelity.py,check_axioms.py}`, `run_all.sh`, `logs/*`.
- **One-line public summary:** A pure-`Init` Lean 4 kernel formalization and independent exact-rational audit of the finite-N `Z_2^3` Walsh/LP flux-twist threshold core: all 127 subset certificates, sharp bounds, blind unboundedness, and the rational threshold implication are machine-checked with audited axioms and inherited-statement fidelity.
- **Opening exploited:** An earlier formalization lane had an incomplete Lean core: `Core.lean` failed with two errors (a redundant `grind` after `rw` at `sum8_mul_left`, and a reversed rewrite `← hobj` in `cert_sharp`'s scaling lemma), the advertised `threshold_rat` theorem was absent, and no report was delivered; its Python exact verifier was already `PASS=3283 FAIL=0`.
- **Ledger item moved:** C04-L3/C04-L4 finite-N rational/algebraic core moves from informal/Python-only evidence to a compiled Lean 4 kernel-checked certificate with audited axioms, source scan, and statement-fidelity line-locks; C04-L8 scope card is unchanged (exact missing actual-Wilson dynamical input remains named, not supplied).

## Opening → result → ledger status change

**Opening.** The prior formalization attempt had the right mathematical target and an exact certificate generator, but its Lean file did not compile, its claimed rational threshold theorem was only advertised in the module docstring, and its `sorry`/axiom/statement-fidelity audit had never been run. The independent Python verifier reported `SUMMARY PASS=3283 FAIL=0` on the existing JSON certificates.

**Result.** This work repairs the two Lean errors without weakening any statement, adds the missing `threshold_rat` theorem and the kernel-checked `certStats_true` distribution theorem, compiles both `CertData.lean` and `Core.lean` with the local Lean 4.37.0-rc2 binary, prints and audits axioms for all 39 Core theorems, scans sources for forbidden constructs, and adds an independent exact-rational statement-fidelity script (`PASS=950 FAIL=0`). The final logs are recorded below.

**Ledger change.** C04-L3/C04-L4 finite-N core: `PROVED` machine-checked (uniform-slice Walsh/LP certificate, sharpness, blind unboundedness, rational threshold). C04-L1/L2/L5/L6/L7/L8 actual-Wilson targets: unchanged `OPEN`; no toy/adjacent-dimension/finite-N result is promoted to an actual 4D SU(2) Wilson theorem.

## 1. Lean formalization content

Module `YM/FluxTwistWalshLP/Core.lean` (`import Init` only, no Mathlib):

1. **Walsh dictionary.** `chi`, `R`, `d`, `pflux`, `IsProb`; `walsh_inv` proves `8 p_e = sum_k chi_e(k) R_k`; `d_eq` proves `sum p − R_k = d_k`; `flux_identity` proves `8 p_flux = sum_{k≠0} d_k`; `pflux_eq_eighth` proves `p_flux = (1/8) sum_{k≠0} d_k` for probability vectors.
2. **LP certificate checker.** `checkDual`, `checkPrimal`, `checkBlind`, `verifyCert` are executable Bool checkers over exact `Rat` values. `certList` in `CertData.lean` has one entry for each mask `1..127`.
3. **Kernel-checked certificate table.** `certsOk_true : certsOk = true := by decide +kernel` verifies length 127, mask coverage, every `verifyCert`, and the `K_S` membership table. `certStats_true` (also `decide +kernel`) checks `tally 0 = 35`, `tally (3/2) = 28`, `tally (5/4) = 28`, `tally 1 = 35`, `tally (7/8) = 1`.
4. **Weak duality and certified bounds.** `weak_duality` is exact rational LP weak duality on 7 flux variables. `cert_upper_bound` specializes it to every spanning mask in `certList`: `d_k ≤ eps` on `S` implies `p_flux ≤ K_S eps`. `cert_sharp` constructs, for every `0 < t` with `t K_S ≤ 1`, the probability vector `p_0 = 1 − t K_S`, `p_e = t x_e`, satisfying `d_k ≤ t` on `S` and `p_flux = K_S t`. `blind_no_bound` proves every non-spanning certified mask has a nonzero hidden sector `orth` with `k·orth = 0` on `S` and no finite constant `K` can bound `p_flux` by `K·0`.
5. **Rational threshold.** `mul_le_of_le_div` and `threshold_rat` prove: for rationals `z, A, δ, pflux` with `δ > 0`, `z ≤ A`, and `pflux ≤ (δ−A)/(1+δ)`, one has `z + (1+δ) pflux ≤ δ`. Under the dictionary `Z = (1+z)/(1−p_flux)` this is exactly `Z ≤ 1+δ`, equivalently `X ≤ log(1+δ)` with `c = log(1+δ)`, and equivalently `z + φ ≤ δ`. The analytic identity `δ = e^(1/8192)−1` is external to this `Init`-only rational core; it is handled by the exact rational Taylor bracket in `code/statement_fidelity.py`.

## 2. Axiom, `sorry`, and source audit

- `code/audit_sources.py` strips comments/strings, scans both Lean files for `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, checks required declarations and `decide +kernel`, and generates `lean/AxiomAudit.lean` with `#print axioms` for every theorem.
- `code/check_axioms.py` parses the `#print axioms` log and checks every theorem uses only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) or no axioms, with no `sorryAx` or custom axiom.
- Final status: `logs/source_audit.log` summary `PASS=31 FAIL=0` (39 theorems found, forbidden-token scan clean, both Lean files import only `Init`); `logs/lean_certdata.log` empty (exit 0); `logs/lean_core.log` has no `error` lines (exit 0, deprecation/unused-variable warnings only); `logs/axioms.log` contains `#print axioms` output for all 39 theorems; `logs/axioms_audit.log` summary `PASS=81 FAIL=0`. Every theorem depends only on standard axioms (`propext`, `Classical.choice`, `Quot.sound`; `range_all_true` uses `propext`, `Quot.sound` only), and none depends on `sorryAx` or any custom axiom. `logs/run_all.out` ends `ALL_OK` with `logs/run_all.rc = 0`.

## 3. Statement-fidelity audit

`code/statement_fidelity.py` (pure stdlib `Fraction`/`Decimal`, no seed code imports) checks:

- **Constants and analytic bracket:** `c = 1/8192`; exact Taylor lower/upper bounds for `exp(c)` with `1/8192 < δ < 1/8191` and width `< 10^-70`; quoted `δ = 1.220777633837710765e-4` and `P = 1.220628622225587e-4`; quoted ladder `r_1c = 0.999918624758518`, `r_23 = 0.999902349710222`, `r_13 = 0.999877937137777`, `r_all = 0.999860499586031`; strict ordering `r_all < r_13 < r_23 < r_1c < 1` across the whole exact bracket; exact rational stand-in identities `1−r = (2/3,4/5,1,8/7)P`.
- **Table fidelity:** all 127 masks, F2 ranks/spanning flags, expected subset-type `K_S`, exact distribution `35 blind, 28×3/2, 28×5/4, 35×1, 1×7/8`, and exact agreement of `CertData.lean` primal/dual/blind rows with `certs/walsh_lp_certs.json`.
- **Inherited line-locks (read-only substring assertions):**
  - `the working archive/earlier report/REPORT.md`: Walsh identity line, `X = log Z = log((1+z)/(1−p_flux))`, threshold equivalences `z+φ ≤ δ` and `p_flux ≤ (δ−z)/(1+δ)`, LP dual definition, Theorem 1 (`A ∈ [0,δ)`), `K_S` table definition, threshold ladder values.
  - `the working archive/earlier report/chief_audit.log`: S0.1 `c=1/8192`, S0.2 rational exp bracket, S0.6 strict ladder, S1 Walsh checks, S2.6 all-127 `K_S` match, S2.7 `K_S` distribution, S3.2 uniform primal max equals `K_S`.
- Final status: `logs/statement_fidelity.log` summary `PASS=950 FAIL=0`.

**Errata recorded.** (i) The prior header advertised `threshold_rat` as `z+φ ≤ δ`; the formal theorem is stated in the division-free rational form `z + (1+δ) pflux ≤ δ`, equivalent under the Walsh dictionary to `Z ≤ 1+δ` and hence to `z+φ ≤ δ`; no φ variable is introduced. (ii) The two compile fixes are documentation/repair only: removing a redundant `grind` that ran after `rw` had closed the goal, and correcting `rw [← hobj]` to `rw [hobj]` before rewriting with `sum8_mul_left`. No certificate values or theorem hypotheses were weakened. (iii) No inherited mismatch was found in the audited finite-N constants/table.

## 4. Independent exact-rational certificate verifier

`code/verify_certs.py` reads only `certs/walsh_lp_certs.json` and rechecks, with exact `Fraction`:
- all 127 masks, F2 rank/spanning, response-matrix rank and kernel dimension;
- primal and dual nonnegativity, support, feasibility, exact objective equality and `K_S` table;
- explicit sharp probability vector at `t=1/1000`, boundary group-circulant kernel positivity/row sum/trace/twist ratios, and outside scaling;
- partial-twist zero-sum kernel order-flip witnesses for `|S|≤5`, six-twist positive-trace pair with different `z` for `|S|=6`, left inverse for all seven;
- 30 exact rational random Walsh-identity trials and four corruption controls (tampered `K`, infeasible dual, corrupted zero-sum kernel, corrupted six-twist eta), all rejected as required.
- Result: `logs/verify_certs.log` ends `SUMMARY PASS=3283 FAIL=0`.

## 5. Reproduce

```bash
cd the working archive/earlier report
bash run_all.sh
```
Expected final lines: `ALL_OK`, `SUMMARY PASS=3283 FAIL=0` (certificates), `SUMMARY PASS=950 FAIL=0` (statement fidelity), and `SUMMARY PASS=81 FAIL=0` (axiom audit). See `logs/run_all.out` for the captured run (`ALL_OK`, all four lines, exit code 0).

## 6. Scope and remaining OPEN items

The Lean core proves the finite-N algebra of the uniform `K_S` slice and exact rational threshold implication; it does not formalize the multi-defect 64-vertex catalogue, cubic `S3`/rectangular `S2` slices, hypercontractive/spectral inputs, or any actual Wilson dynamics. The exact missing dynamical input remains unchanged: at one fixed principal box along `β_N → ∞`, a uniform-in-N bound `z_N(s) ≤ A < δ = e^(1/8192)−1` together with twist-defect bounds `d_{k,N}(s)` on a spanning set (or equivalent sector-resolved convergence `(P_sec)` satisfying the multi-defect frontier). Actual 4D SU(2) Wilson sector gaps, twisted ratios, anisotropy switching, FVC budgets, and continuum/consumer arrows stay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
