# Integrator card

- **Ledger item(s) moved:** C04-L4 (twisted-ratio constraints with neutral and sharp witnesses, finite-N algebraic core) and C04-L3 (shape-resolved LP thresholds), with supporting statement-fidelity material for C04-L8. Actual 4D SU(2) Wilson values remain OPEN.
- **Opening exploited -> result -> ledger change:** The finite-N Z_2^3 Walsh/LP formalization lane was left unfinished (a claim and partial Lean core existed, with a stale assertion traceback in the generator log and no report, no built certificate data, and no audit). Re-running the generator produced all 127 subset certificates; three defects in the independent verifier were found and repaired; the Lean 4 core (including the exact rational scalar threshold theorem previously promised only in prose) was debugged to compile with the local Lean 4 toolchain, kernel-checked the all-127-subset certificate, and was axiom-audited. The finite-N algebraic layer for C04-L4/C04-L3 moves from unreported/partial to PROVED with a reproducible machine-checkable certificate; actual-Wilson dynamics stay OPEN.
- **Claim 1 (PROVED, Lean 4 kernel, finite rational/algebraic core on K = Z_2^3, `import Init` only):** Exact Walsh dictionary `8 p_e = sum_k chi_e(k) R_k`, defect identity `sum p - R_k = d_k`, master flux identity `8 p_flux = sum_{k != 0}(sum p - R_k)` and `p_flux = (1/8) sum_{k != 0} d_k`; exact rational LP weak duality; kernel-checked all-127-subset certificate: every spanning subset has feasible primal and dual rational certificates with `K_S in {3/2, 5/4, 1, 7/8}`, every non-spanning subset carries a hidden sector `e != 0` with `k.e = 0` on `S`, giving `d_k = 0` on `S` and `p_flux = 1/2` (no finite `K_S`); sharpness construction `p_0 = 1 - t K_S`, `p_e = t x_e` attaining `p_flux = K_S t`; scalar threshold theorem `z <= A` and `(1 + delta) p_flux <= delta - A` imply `z + (1 + delta) p_flux <= delta`.
- **Claim 2 (PROVED finite exact certificate, Python 3 stdlib `Fraction` only):** Independent verifier checks all 127 subsets from the JSON certificate alone: response rank, primal/dual feasibility and equality, `K_S` table, sharp boundary group-circulant kernels, zero-sum order-flip witnesses for `|S| <= 5`, six-twist hidden kernel `eta_e = chi_e(k_missing)` with `sum eta = -1` and explicit positive pair with identical six twists but different neutral trace/flux, full-seven left inverse, 30 random Walsh/flux identity checks, and 4 corruption controls. Result: 3283 PASS, 0 FAIL.
- **Claim 3 (PROVED exact rational constant check):** `1/8192 < exp(1/8192) - 1 < 1/8191`, certified by a finite 14-term `Fraction` Taylor sum plus an explicit geometric tail bound, matching the constants used in the finite-N threshold statement.
- **Labels:** `PROVED` (Lean kernel theorems, exact rational identities, exhaustive finite certificate, exact rational constant bracket); `OPEN` (actual 4D SU(2) Wilson neutral trace `z_N`, twists `r_{k,N}`, sector gaps `E_{e,0}`, thermal traces, sector-resolved convergence, and all continuum/principal-box claims). No actual-Wilson theorem, value, or counterexample is claimed.
- **Scope:** Finite centre-graded algebra on the eight-element group K = Z_2^3. The Lean development and certificate concern abstract finite sector probabilities `p_e`, twist defects `d_k`, flux weight `p_flux`, and rational LP constants only. The result refutes or proves implications inside this finite positive class; it does not assert that actual 4D SU(2) Wilson data satisfy any hypothesis.
- **Constants:** `c = 1/8192`; `delta = exp(c) - 1` with exact rational bracket `1/8192 < delta < 1/8191`; spanning table counts `K=3/2: 28`, `K=5/4: 28`, `K=1: 35`, `K=7/8: 1`; blind subsets `35` (7 singles, 21 pairs, 7 lines); total 127; spanning total 92; sharp primal vertices are rational with `t = 1/1000` used in the verifier's boundary kernel checks.
- **Files:** `research/FLUX_TWIST_CORE/REPORT.md` (this report); `research/FLUX_TWIST_CORE/lean/YM/FluxTwist/Core.lean` (all Lean definitions and theorems); `research/FLUX_TWIST_CORE/lean/YM/FluxTwist/CertData.lean` (generated certificate data for all 127 subsets); `research/FLUX_TWIST_CORE/lean/Audit.lean` (`#print axioms` audit); `research/FLUX_TWIST_CORE/certs/walsh_lp_certs.json` (exact rational certificate JSON); `research/FLUX_TWIST_CORE/code/verify_certs.py` (independent verifier); `research/FLUX_TWIST_CORE/code/audit_fidelity.py` (statement-fidelity and hygiene audit); `research/FLUX_TWIST_CORE/code/gen_certs.py`, `research/FLUX_TWIST_CORE/code/render_lean.py` (certificate generator and Lean renderer); and the reproducible driver `research/FLUX_TWIST_CORE/run_all.sh`. Verification logs are generated under `logs/` by the driver and summarized below.
- **One-line public summary:** A kernel-checked Lean 4 and exact-rational certificate formalization of the finite-N Z_2^3 flux/twist Walsh barycentric identities, the sharp all-127-subset twist-budget LP table, blind-sector and sharpness witnesses, and the rational scalar threshold, with axiom audit and repaired independent verification.
- **Opening seed credited:** finite-N shape-resolved flux/twist Walsh/LP core and its 127-subset primal/dual/orbit table, restated in earlier shape-resolved and principal-box reports.

---

## 1. What was wrong in the inherited lane and what was repaired

The inherited formalization work was incomplete in four concrete ways:

1. Its recorded generator log ended in `AssertionError` at `check_zero_sum_kernel`. Re-running the current generator code succeeded (`GEN PASS`, 127 subsets, expected counts), so the logged traceback did not reproduce; the generated JSON certificate is now present and checked.
2. The inherited independent verifier failed 861 of 3283 checks on the full run. All failures were verifier defects, not certificate defects:
   - the blind hidden-sector witness put mass `1/2` only on the hidden sector and forgot mass `1/2` on the vacuum, so the probability vector summed to `1/2` instead of `1`; repaired to `p_0 = p_e = 1/2`;
   - the boundary group-circulant kernel twisted-trace check used `sum_x chi(x,k) kappa(x)`, which equals `p_k / p_0`, instead of the correct ratio `Tr(C_k K) / Tr(K) = kappa(k) / kappa(0)`; repaired;
   - the sharpness probability and just-outside checks demanded strict positivity of every coordinate even though primal vertices legitimately have zero coordinates; repaired to nonnegativity with `p_0 > 0`.
   After these repairs the exact verifier reports 3283 PASS, 0 FAIL.
3. The Lean core did not compile with the local Lean 4.37.0-rc2 toolchain: several tactic/API mismatches, a missing `threshold_rat` proof, and a decidable `Rat` certificate check requiring kernel reduction (`decide +kernel`) rather than plain `decide`. All were repaired; the full Lean build succeeds with exit 0 and no `sorry`.
4. The inherited core's docstring claimed a scalar threshold theorem that was not present in code. It is now present as `threshold_rat` with its exact division-free hypothesis and proof.

## 2. Lean 4 theorem inventory (`import Init` only, no Mathlib)

All declarations live in namespace `YM.FluxTwist`. The certificate data file stores one `Cert` record per nonempty subset `S` of `{1,...,7}`: mask, spanning flag, hidden orthogonal sector for non-spanning sets, `K_S` value, dual vector `y`, and primal vertex `x`.

| Lean theorem | Exact content |
|---|---|
| `walsh_inv` | `8 * p e = sum8 (fun k => chi e k * R p k)` for every `e < 8` |
| `d_eq` | `sum8 p - R p k = d p k` for every `k < 8` |
| `flux_identity` | `8 * pflux p = sum8 (fun k => ind (k != 0) * (sum8 p - R p k))` |
| `pflux_eq_eighth` | for probability `p`, `pflux p = (1/8) * sum8 (fun k => ind (k != 0) * d p k)` |
| `sum8_mul_left`, `sum8_congr`, `sum8_mono` | exact finite-sum scaling, congruence, and monotonicity lemmas |
| `certsOk_true` | kernel `decide +kernel` over `certList`: all 127 entries pass the Bool certificate checker, all masks 1..127 occur, and spanning `K_S` values lie in `{3/2, 5/4, 1, 7/8}` |
| `certList_verify_all`, `masksCovered_true`, `allKTable_true` | component projections of `certsOk_true` |
| `certList_verify`, `mask_cert_exists` | each listed certificate verifies; every mask `1..127` is attained |
| `checkDual_y_nonneg`, `checkDual_y_zero`, `checkDual_ineq`, `checkDual_obj` | spec lemmas extracted from the Bool dual checker |
| `checkPrimal_x_nonneg`, `checkPrimal_feas`, `checkPrimal_obj` | spec lemmas extracted from the Bool primal checker |
| `checkBlind_parts`, `checkBlind_orth` | spec lemmas extracted from the Bool blind-sector checker |
| `weak_duality` | any nonnegative supported dual vector with `1 <= 2 * dualLHS S y e` for `e != 0` bounds `pflux p <= K * eps` whenever `d p k <= eps` on `S` |
| `cert_upper_bound` | every spanning certified subset satisfies `pflux p <= K_S * eps` under `d_k <= eps` on `S` |
| `threshold_rat` | `A <= delta`, `z <= A`, `(1 + delta) * pflux <= delta - A` imply `z + (1 + delta) * pflux <= delta` |
| `cert_sharp` | for `0 < t` and `t * K_S <= 1`, the explicit probability vector `p_0 = 1 - t K_S`, `p_e = t x_e` satisfies `d_k <= t` on `S` and `pflux p = K_S * t` |
| `massPair_prob`, `massPair_d_zero`, `massPair_pflux` | the explicit hidden-sector probability vector `p_0 = p_orth = 1/2` is a probability vector, has `d_k = 0` for every `k` orthogonal to `orth`, and `pflux = 1/2` |
| `blind_no_bound` | every certified non-spanning subset has `orth != 0`, `orth < 8`, `k.orth = 0` on `S`, and no finite rational `K` bounds `pflux p <= K * 0` on all such probabilities |

The scalar criterion in the earlier finite-N algebra is `X = log Z <= c` iff `z + (1 + delta) p_flux <= delta`; `threshold_rat` proves the rational linear implication from the sufficient bounds `z <= A` and `p_flux <= (delta - A)/(1 + delta)` in the equivalent multiplication form `(1 + delta) p_flux <= delta - A`. No real logarithm/exponential is formalized in Lean; the exponential bracket is certified separately in exact rational arithmetic.

## 3. All-127-subset certificate and shape table

The 127 nonempty subsets of the seven nonzero twists split exactly as:

| Type | Count | `K_S` | Data |
|---|---|---|---|
| span 2 (blind: singles, pairs, lines) | 35 | infinity | hidden sector `orth` with `k.orth = 0`, exact `p_flux = 1/2` unbounded witness |
| basis (3-set) | 28 | 3/2 | primal vertex and dual multipliers |
| 4-set containing a line | 28 | 5/4 | primal vertex and dual multipliers |
| 4-cap | 7 | 1 | primal vertex and dual multipliers |
| 5-set | 21 | 1 | primal vertex and dual multipliers |
| 6-set | 7 | 1 | primal vertex and dual multipliers |
| all seven | 1 | 7/8 | primal vertex and dual multipliers |

These counts match the shape-resolved LP table (basis 28 -> 3/2; 4-set with line 28 -> 5/4; 4-cap 7 -> 1; 5-set 21 -> 1; 6-set 7 -> 1; all seven 1 -> 7/8; 35 non-spanning sets unbounded). For every spanning subset the exact verifier checks `sum x = sum y = K_S`, primal feasibility, dual feasibility, and primal tightness. It also checks the partial-twist witness data: for `|S| <= 5`, an integer zero-sum kernel vector `w` with `T w = 0` and an explicit order-flip pair `p_plus = 1/8 + t w`, `p_minus = 1/8 - t w` having identical measured twists, flux, neutral trace and `X` but opposite ordering on two sectors; for `|S| = 6`, the missing-twist kernel `eta_e = chi_e(k_missing)` with `sum eta = -1`, and the pair `Z_plus`, `Z_minus` with identical six twists and different neutral trace/flux; for `|S| = 7`, the explicit rational left inverse `M T = I_7`.

## 4. Axiom, sorry, and statement-fidelity audit

- `#print axioms` in `Audit.lean` lists 28 public theorems. Every one depends only on the standard Lean kernel axioms `[propext, Classical.choice, Quot.sound]`; there are no custom axioms and no `sorry`.
- Comments-stripped scan of `Core.lean` finds zero occurrences of `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, or `unsafe` in code. The certificate theorem uses `by decide +kernel`; plain `by decide` is used only for decidable natural-number comparisons `i < 8`.
- The exact independence/fidelity audit (`audit_fidelity.py`) checks 38 conditions with 0 failures: JSON counts and mask list, `K_S` table counts, rational constants metadata, the exact rational `delta` sandwich, all required Lean declarations, absence of forbidden tokens in code, absence of plain-`decide` on the certificate theorem, clean Lean compile logs, all 28 theorem names present in the axiom log, and only standard axioms or none.
- Statement fidelity: the Lean definitions match the finite-N algebra on `K = Z_2^3` (`p_e` probability vector on eight sectors, `d_k = 2 sum_{e: k.e=1} p_e`, `p_flux = sum_{e != 0} p_e`, `K_S` as maximum flux under `d_k <= 1` on `S`). The shape-orbit counts match the shape-resolved LP table. No statement upgrades finite-N algebra to actual 4D SU(2) Wilson.
- Explicit scope boundary: the actual-Wilson quantities `z_N`, `r_{k,N}`, sector gaps, anisotropic switching, thermal traces, sector-resolved convergence, and continuum transfer are not touched and remain OPEN. The only claims made are exact finite rational/algebraic theorems and exhaustive finite certificate checks.

## 5. Reproduction

From the package directory containing `code/`, `certs/`, `lean/`, `logs/`:

```
python3 code/render_lean.py
python3 code/verify_certs.py
lean -o build/YM/FluxTwist/CertData.olean lean/YM/FluxTwist/CertData.lean   # with lean path set to the package build dir
lean -o build/YM/FluxTwist/Core.olean lean/YM/FluxTwist/Core.lean
lean lean/Audit.lean
python3 code/audit_fidelity.py
```

The driver records the exact local Lean binary invocation. Expected output: `BUILD OK`, `SUMMARY PASS=3283 FAIL=0` from `verify_certs.py`, and `SUMMARY PASS=38 FAIL=0` from `audit_fidelity.py`; the Lean compile logs contain no `error:` lines and the axiom log lists only `[propext, Classical.choice, Quot.sound]`.

## 6. Ledger status and next targets

- Moved: C04-L4 finite-N twisted-ratio constraints and sharp witnesses (exact LP/kernel/identifiability algebra) and C04-L3 shape-resolved LP thresholds, now with a compiling Lean 4 kernel core and independent exact certificate; C04-L8 gains a checked statement-fidelity package.
- Not moved: actual 4D SU(2) Wilson dynamics, quantitative principal-box values, sector gaps, anisotropic switching, and continuum transfer remain OPEN. The exact missing dynamical input is still a uniform-in-N neutral trace bound and spanning twist-defect bound at one fixed principal box (or equivalent sector-resolved input).
- Suggested next formalization targets: the multi-defect fractional-cover frontier on the Fano plane, the four-torus weighted slack allocation constants, and the rational two-parameter spectator-blindness family for the full-time identifiability theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
