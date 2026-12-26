# Hash-Pinned Reproducible Rerun of the Yang-Mills Exact-Check Corpus

## Scope verdict

This report packages a clean, hash-pinned, isolated rerun of the twelve exact computation and referee scripts in the Hostile Phoenix Yang-Mills exact-check corpus, together with an independent clean-room core that re-derives the load-bearing rational constants and finite-torus witnesses from definitions.

Label: **PROVED** (certified exact computation and reproducibility). Scope: exact rational arithmetic, rational interval bounds, finite-dimensional model-class witnesses, finite-torus local geometry, and conditionally typed consumer constants only. No analytic estimate for actual 4D SU(2) Wilson lattice gauge theory is proved here. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay problem remain **OPEN**.

## 1. Result at a glance

- **12 of 12** computation/referee scripts rerun cleanly in isolated sandboxes under `python3 -I -B`, with sanitized environment and an empty working directory.
- **1,632 PASS checks and 0 FAIL** across the twelve scripts (1,590 inherited checks plus 42 new clean-room checks).
- **12 of 12** isolated outputs are byte-identical to their archived reference logs, ruling out stale-log drift or hidden script-log mismatch.
- **65 PASS and 0 FAIL** in the manifest runner: 3 metadata checks, 12 file size/SHA-256 checks, 12 static import audits, 12 isolated reruns, 20 reference-evidence hashes, and 6 negative/isolation controls.
- **6 of 6 controls pass**: one-byte tampering is rejected, a wrong summary is rejected, a mismatched summary is rejected, a missing dependency is rejected, `-I` blocks import of a sentinel module placed in the working directory, and the same probe imports successfully without `-I`.

## 2. Manifest and runner design

The runnable manifest records for each entry: path, byte size, SHA-256, exact stdlib import set, expected final summary line, expected PASS/FAIL counts, expected stdout SHA-256, reference-log path, role, and scope statement. It also hash-pins 20 reference evidence files (reports and archived logs).

The runner:

1. verifies interpreter version `>= 3.9` and declares zero third-party packages;
2. verifies each dependency's existence, byte size, SHA-256, and exact top-level import set by AST;
3. copies script bytes into a fresh sandbox and executes `sys.executable -I -B` with a separate fresh empty working directory and environment restricted to `LC_ALL=C`, `LANG=C`, `PYTHONHASHSEED=0`, `PYTHONDONTWRITEBYTECODE=1`;
4. requires exit code 0, empty stderr, exact final summary line, exact PASS-line count, zero FAIL lines, and stdout SHA-256 equal to the archived reference log;
5. verifies all reference evidence hashes;
6. executes the negative and isolation controls.

All scripts use only the Python standard library and read no files or network resources.

## 3. Rerun signatures

| Component | Exact check family | Signature | stdout matches reference log |
|---|---|---|---|
| Seed certificate | trace-bootstrap, 2D RG series, loop moments, single-plaquette heat-bath gap | `SUMMARY PASS=141 FAIL=0` | yes |
| Synthesis checks | model-class, series, threshold, and erratum checks | `SUMMARY: PASS=946 FAIL=0 TOTAL=946` | yes |
| Cutoff-scaling checks | abstract gap blueprint and free/rational transfer counterexamples | `SUMMARY PASS=26 FAIL=0` | yes |
| Single-link decimation checks | finite-torus incidence, loop geometry, character series | `SUMMARY PASS=54 FAIL=0` | yes |
| Adversarial audit | seed and live claim audit | `SUMMARY PASS=58 FAIL=0` | yes |
| Independent referee core | from-scratch seed replication | `SUMMARY PASS=136 FAIL=0` | yes |
| Independent referee A | cutoff-scaling rational checks | `SUMMARY PASS=17 FAIL=0` | yes |
| Independent referee B | single-link leading-order precheck | `SUMMARY PASS=21 FAIL=0` | yes |
| Independent referee C | minimal finite-data witness checks | `SUMMARY PASS=30 FAIL=0` | yes |
| Minimal obstruction checks | sharp trace-dimension and loop-moment boundaries | `SUMMARY PASS=116 FAIL=0` | yes |
| Consumer contract | scope-typed constants, brackets, and cut-set graph | `SUMMARY PASS=45 FAIL=0` | yes |
| Clean-room reproducibility core | independent constants, brackets, witnesses, 4D geometry | `SUMMARY PASS=42 FAIL=0` | yes |

The total count includes both original and independent-referee scripts by design; it is not a count of distinct theorems. Elapsed times are diagnostic only and are not pass criteria.

## 4. Clean-room independent core

The bundled core `reproducible_rerun_core.py` uses only `fractions.Fraction`, a fixed rational grid, positive-term Taylor bounds for `exp`, alternating-series bounds for `log(1+t)`, and direct torus enumeration. It imports no campaign script and reads no file.

### 4.1 E-contract constants and rational certificates

- Exact: `D_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425 < 1`.
- Exact dyadic rationals `delta_j = (25/1708)(3416/3425)^(2^j)`: `delta_10` is about `9.89266e-4`, `delta_11` about `6.6861e-5`, with exact ordering `delta_11 < 1/8192 < 1/4097 < delta_10 < 13/5000 < 271157/10^8`; `delta_9 > 271158/10^8`.
- Independent rational bound `Phi_*(13/5000) < 0.013389842535 < 2/137 = 0.014598540146`, tighter than the consumer contract's displayed upper bound `0.014300116441`.
- Root bracket: `Phi_*(271157/10^8) <= 0.0145985199990989 < 2/137 < 0.0145986307990866 <= Phi_*(271158/10^8)`. `Phi_*` is strictly increasing on `x > 0`.
- `s_* = exp(x_*) - 1` is bracketed by the root interval and contains `0.002715251454`; `log(3425/3416)` lies in `(0.002631195788, 0.002631195789)`.

### 4.2 H2 ratio, S1_5 counterexample, flux root, terminal threshold

- `(16/625)/(1/16) = 256/625`; the safe baseline coefficient `16/625` is smaller than the improved coefficient `1/16`, and the improved rate requires `n_k -> infinity`.
- `eta_* = exp(1/2055) - 1` is about `4.867364226148e-4`. For the positive two-mode neutral transfer counterexample, `D = 15[2 log(1+eta_*) - log(1+eta_*^2/2)] < 2/137`, while exact integer arithmetic gives `2^(31/32) > 1.9`, so `S1_5` fails while `E` holds.
- Flux root: `f(t) = 2 log(1+t) - log(1+t^2)` satisfies `f(0.000913242) < 1/548 < f(0.000913243)`, bracketing `q_*` in `(9.13242e-4, 9.13243e-4)`; `6.99 < log(1/q_*) < 7`.
- Terminal threshold: `eps_c = log(1+(exp(1/8192)-1)^2)` is about `1.490298020173e-8`; `delta = exp(1/8192)-1` is about `1.2207776e-4`; and `g'(1) = 2(2-e)/(1+(e-1)^2) < 0`, confirming the monotonicity erratum.

### 4.3 Minimal witnesses

- Trace pair spectra `{0,3,5,6}` and `{1,2,4,7}` have equal sums 14 and equal square sums 70, cube sums 368 vs 416, and strictly ordered gaps `log(6/5) < log(7/4)`.
- The three-atom measure `(1/4)(delta_{sqrt 2}+delta_{-sqrt 2}) + (1/2)delta_0` matches Haar loop moments `W_1..W_5 = 0,-1,0,0,0` and differs at `W_6 = -1` versus Haar `0`. This is a single-plaquette model-class statement.

### 4.4 Four-dimensional single-link geometry and coefficient

- Direct enumeration on the 4D torus `L = 4`: 1,536 plaquettes; 6 incident to a fixed link; 15 unordered pairs; each pair union has 6 distinct remaining links; all 15 loop edge sets are distinct and avoid the decimated link; 1,530 remaining plaquettes intersect any loop in at most 2 links.
- Exact rational series with `c_0 = 1 + x^2/2 + x^4/12` and `c_{1/2} = x + x^3/3`: `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + O(x^5)`; with `x = beta/2`, the coefficient per six-link loop is `beta^2/8`.

## 5. Scope guard and limitations

- Reproducibility verifies exact arithmetic, rational interval bounds, combinatorial scripts, and output agreement. It does not machine-check prose proofs or external source inputs quoted in the source reports.
- All rerun results remain in their original scope: finite-dimensional model classes, abstract transfer models, finite-torus local marginal geometry, or conditionally typed consumer statements.
- No result here proves or refutes actual 4D SU(2) Wilson existence, uniqueness, continuum limit, or mass gap. Those remain **OPEN**, and the Clay problem remains unsolved.

## 6. Files and replay

Bundled public files: this report and `reproducible_rerun_core.py` (the clean-room exact core). The internal report package additionally records the manifest, runner, exact dependency list with SHA-256 hashes, logs, and JSON report.

Replay from the repository root:

```
python3 reproducible_rerun_core.py
```

Expected final line: `SUMMARY PASS=42 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
