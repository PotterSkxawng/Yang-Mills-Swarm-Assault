# Clean-room reproducibility audit of finite transfer-gap certificates: exact rational re-verification, pinned inputs and corruption controls

## Summary

This note reports an independent clean-room reproducibility audit of the finite rational and interval certificates assembled for a 4D SU(2) Wilson transfer-gap investigation. The audit re-implements the exact rational interval arithmetic from first principles (pure Python standard library, no shared code with the certificate generators), independently re-verifies the exact reflection-positivity transfer-gap certificate (273 checks, 0 failures), independently recomputes the shared constant chain and representative finite-volume, thermal-trace, toron/Hessian and character/fusion claims (217 checks, 0 failures), pins 17 source and working artifacts by SHA-256 and literal anchors (76 checks, 0 failures), replays selected scripts in disposable sandboxes, and verifies that every deliberately corrupted certificate, source pin or manifest is rejected. The manifest pins all scripts, logs, outputs and source artifacts and supports byte-level tamper verification. All actual 4D SU(2) Wilson continuum mass-gap statements remain **open**; every result in this audit is a finite rational/algebra or reproducibility check and is not a continuum theorem.

## 1. Scope and status

The underlying investigation asks whether a uniform transfer-Hamiltonian spectral gap and infinite-volume mass gap can be proved for actual 4D SU(2) Wilson lattice gauge theory along a continuum tuning corridor. That question remains open. The pre-registered attack routes (reflection-positivity transfer gap, finite-volume toron/Hessian lower bound, thermal trace and spectral flow, random-current/loop expansion) were each obstructed as standalone proof routes and successor routes were opened; all actual-Wilson target statements remain open.

The finite certificates reviewed here cover: exact rational threshold constants and two-time purity inequalities for the Smith defect bound; finite-volume Hessian rank/nullity and quotient-rotor model calculations; thermal-trace positivity identities and counterexamples; and SU(2) character/fusion algebra. None of these is an actual-Wilson mass-gap proof.

## 2. Independent re-derivation of the reflection-positivity transfer-gap certificate

A standalone exact-arithmetic module implements certified rational brackets for `log(r)` (range reduction to `[3/4, 3/2)` plus the `atanh` series with exact geometric tail) and for `exp(x)` (Taylor series with exact geometric tail). Floating point is used only to propose a series order, which is then checked by exact rational inequality.

An independent verifier re-checks the exact certificate (schema `w54-129-route1-exact-cert-v1`) without importing any generator module: **273 checks passed, 0 failed**, with byte-identical logs across two independent runs. Checked content includes:

- Exact pins: Smith threshold `D* = 2/137`; box weights `(8, 4, 2, 1)`; `C* = 1708/25`; `q_E = C* D* = 3416/3425 < 1`; flux count `7`; logarithmic Smith argument `137/4`; one-box constant `1/8192`; single-state threshold argument `1/2055`.
- All 44 serialized witnesses: structural echo of rational parameters and overlap with independently recomputed brackets.
- Four threshold rows: exact rational verification of `f(t_lo) < D*/w_i < f(t_hi)` using `f(t) = log((1+t)^2/(1+t^2))` and an exact rational bracket of `exp(D*/w_i)` at Taylor order 70; `c_i = log(1/t_i) > log(137/4)`; flux `log(7/t_i)`; exact rational twist values.
- One-box chain constants `exp(1/8192)-1`, its reciprocal and logarithm, `eta* = exp(1/2055)-1`, and the 32nd-power bracket for `s_5 = (eta*)^(1/32)`.
- The exact finite-dimensional reflection-positive kernel witness `K_{N,r}` (ratios, `b` brackets, `D = 15 b > D*` for `N = 2, 10, 100, 1000`, positive gap, exact 4x4 matrix).
- The two abstract positive centre-graded blocks (exact rational `Z, Z_2, z_0, z_f, Q_-, r_twist, m_0, m_f`, the exact identity `Z_2/Z^2 = R_1^2/m_0 + (R_2-R_1^2)/m_f`, and the threshold comparisons).
- The direction sharpness witness `r = 1/2, t = 3, c_k = 1/8 = r^t` with gap `log 2`.

## 3. Independent constant and claim checks

A second standalone checker recomputes the shared constant chain and representative numeric/exact claims across the route reports (217 checks, 0 failed):

- **Threshold chain:** exact certificates for all four `t_i = f^{-1}(D*/w_i)` through rational `exp` brackets; `c_i > log(137/4)`; flux `log(7/t_i)`; `eta*`, `s_5`, `C_opt = 1/eta*`, `m* = log(1/eta*)`; exact algebraic identity `30 log(1+eta*) = 2/137`.
- **Multiplicity separation:** exact rational `exp(15)` and `exp(2/2055)` brackets prove `M = 1591` passes and `M = 1592` fails the single-level bound `15 f(M e^{-15}) <= 2/137`, so the floor/ceil separation is certified independently of floating point.
- **Free two-gluon thermal trace (numerical, labelled):** `Theta(1) = (3.6230524e-4, 0.026899723, 0.13636236, 0.48476735)` on the four box shapes, convergent with mode cutoffs, `D = 1.519204 = 104.065 D*`; short-time trace is larger (`D(0.25) = 140.39`).
- **Reduced toron rotor theta sums (numerical):** the excited trace `0.5(theta_3(1/(4 beta))^3 - 1)` matches the tabulated values at `beta = 100, 10, 1, 0.1, 0.05`.
- **Free massless scalar finite-volume gap (numerical):** `2 sin(pi/L)` for `L = 2..64`, decreasing to zero, with `L * gap -> 2 pi`.
- **Finite-volume Hessian and holonomy algebra:** trivial-connection symbol `lambda_min(L) = 4 sin^2(pi/L)` (exact values `4, 3, 2, 1` at `L = 2, 3, 4, 6`; `16/L^2 <= lambda_min <= 4 pi^2/L^2` for `L = 2..64`); flat-stratum exponent arithmetic `c_L = 9 L^4 - 3`, 4D regular/central exponent `c_L/2`, 3D exponent `3 L^3 - 1` with the naive value off by `1/4`, and the erratum `139/2` versus `143/2`; negative single-link saddle `-6 beta` (4D) and `-4 beta` (3D); quotient-rotor limits `1/(2L)` and `2/L`; exact cusp power series `phi(s^2) = s/2 - s^3/48 + 3 s^5/1280 + ...` by rational power-series arithmetic, cusp slope `2/L`, and closed form `V''(pi e_1) = -2/(3 sqrt 3) - 8/(15 sqrt 15) - 6/(35 sqrt 35) = -0.551583...`.
- **SU(2) character and fusion algebra:** exact series coefficients `c_0(beta) = 1 + beta^2/8 + beta^4/192 + beta^6/9216 + ...`; singlet multiplicities in `(1/2)^{⊗ n}` for `n = 2, 4, 6, 8` equal `1, 2, 5, 14` (Catalan `C_3 = 5` for six links); `(1/2) ⊗ (3/2)` has even centre parity but no singlet; large-beta limits `w_j = (2j+1) I_{2j+1}/I_1 -> 2j+1` and small-beta odd-weight limits.

## 4. Pinned inputs

Seventeen source and working artifacts are pinned by SHA-256 and literal anchor substrings: the frozen opening ledger (SHA-256 `6f5459828e7f3749ed21523455e455ca964fb46e7daca73ddef61960169bd457`), the campaign target statement with its exact transfer-gap theorem and route kill criteria, the certificate generator and its exact-arithmetic module, the exact certificate, and the selected lane scripts and certificate outputs. The pin checker reports **76 checks passed, 0 failed**.

## 5. Clean-room sandbox reruns and determinism

Selected scripts were copied with their required inputs into freshly created disposable sandboxes, executed with a minimal pinned environment (`PYTHONHASHSEED=0`, `LC_ALL=C`, `PYTHONDONTWRITEBYTECODE=1`, sandboxed `HOME`), checked for exit code and expected pass summaries, and removed. Seven of nine non-heavy script reruns completed within their wall limits and reproduced their expected pass summaries: 41/0 for the route-1 theory checks, 526/0 and 157/0 and 49/0 for the finite-volume Hessian red-team and extra suites, 59/0 with 10/10 internal corruption rejections for the R6 certificate, and `ALL CHECKS PASSED` for the thermal-trace red-team suite. Two longer constant-certificate scripts hit the 180 s wall limit on a host with load average about 250 and are recorded as timeouts rather than claim failures; their pinned SHA-256 hashes were verified. Three heavier certificate generator reruns were skipped by flag; the primary Route-1 certificate was independently re-derived (273 checks) and the remaining outputs are hash-pinned.

The two independent verifiers were run twice in separate sandboxes; their logs are byte-identical across runs (SHA-256 equal).

## 6. Corruption controls

Deterministic mutations were applied only to disposable copies or in-memory objects; originals were hashed before and after and proven byte-identical, and temporary copies were deleted. All 29 corruption-control checks passed. An unmutated disposal copy of the Route-1 certificate passes the full verifier. Fourteen targeted mutations of the certificate (pins, threshold target and weight, threshold gap bound, reflection-positive kernel `D` bound, abstract-block `Q_-` and gap bounds, log witness, 32nd-power bracket, schema, twist bound, `qE` claim, kernel ratio) are all rejected with the intended failure label. Five mutations of source, ledger and lane pins on disposable trees (removed theorem anchor, changed frozen ledger atom, byte appended to the certificate, edited generator constant, edited check constant) are all rejected by the pin checker. Four manifest controls confirm that an untampered manifest verifies and that payload, hash-field and missing-file tampering are rejected. Dependency controls confirm standard-library-only imports, no network imports, all pinned originals byte-identical before and after, and complete deletion of temporary trees. The mutation controls report 27 detected out of 27, plus the passing baseline and temporary-cleanup check.

## 7. Manifest and reproduction

The manifest records the Python version, implementation and platform, stdlib-only and no-network settings, rerun commands, parsed summaries, SHA-256 hashes of every local script, log and output, and SHA-256 hashes of every pinned source artifact. A verification mode re-checks all hashes and prints a single pass line or every mismatch:

```
python3 verify_e1_cert.py --cert <pinned-route1-certificate.json> --log verify_e1_cert.log
python3 verify_claims.py --log verify_claims.log
python3 source_pins.py
python3 corruption_controls.py
python3 run_all.py --verify-manifest MANIFEST.json
```

## 8. Notes and minor errata

- The printed line identifying `1591.150065` as the root of `15 f(M e^{-15}) = 2/137` is imprecise: `eta* e^{15} = 1591.149821...`, while the true root is `1591.537434...` because `f(theta) = 2 log(1+theta) - log(1+theta^2)` includes `-log(1+theta^2)`. The floor/ceil separation `M = 1591` versus `1592` was certified independently and is unaffected.
- The rotor theta-sum formula in one script prints `1/2(theta_3^3 + 1)`, while the tabulated values are the excited trace `1/2(theta_3^3 - 1)`; the script subtracts 1 at the test line and the independent recomputation matches the tabulated values.
- The certificate generator was later switched to automatic series orders and the certificate was regenerated (447,148 bytes instead of 3,767,491); the independent verifier passes the regenerated certificate at the same 273 checks, and the pins were refreshed to the new SHA-256.

## 9. Credits

Standard ingredients used by the audited certificates include Osterwalder-Seiler reflection positivity and transfer-matrix positivity for Wilson lattice gauge theory, Smith-type two-time purity/trace defect bounds, modified Bessel function character expansions for SU(2), classical Jacobi theta functions for the reduced toron rotor, and Catalan numbers for SU(2) singlet fusion multiplicities. The audit itself uses only the Python standard library and credits no external code.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
