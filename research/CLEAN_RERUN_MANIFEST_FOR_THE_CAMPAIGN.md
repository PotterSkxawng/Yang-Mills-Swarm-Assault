# Clean-rerun manifest for the determinant-tail, chain-count and residual exact-check layer

## Scope

All statements certified here are exact rational/interval arithmetic, finite combinatorics, finite-dimensional/local model computations, or abstract/conditional checks. None is an actual 4D SU(2) Wilson theorem; all actual-Wilson renormalization targets remain open.

## What is certified

An independent clean-rerun harness re-executed the campaign-layer exact-check scripts from fresh empty sandboxes under CPython 3.9.6 using only the Python standard library. Twenty-five scripts, inputs and reference logs are pinned in a SHA-256 lockfile verified before and after the run. Five primary targets reproduce **221 PASS / 0 FAIL**, exit code 0, empty stderr, and match the captured fresh-run goldens and (where not stale) the pinned reference logs:

- **Verdict/constant checks (50/50):** Machin/atanh enclosures, rate constants, `C5/K_n` absorption, residual truth table, pinned straddles, and source-line locks on the pinned Smith TeX input.
- **Determinant-tail algebra (13/13):** right-trivialized vs ordinary-coordinate single-plaquette values, exact two-plaquette ladder coefficients, complete single/ladder cascade tables and straddles of `149/1000 < B_L(13) < 3/20`, and a certified rational bracket for `B_L(13)`.
- **Chain/polynomial certificates (64/64):** closed-form strict-chain counts `C1..C6` and `N_chain(D)`, independent dynamic-programming cross-checks, all-`D` polynomial positivity/monotonicity certificates, ceiling `720` sharpness, `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, and the `23`-pairing / `463`-monomial / `15D` census.
- **Residual and cancellation algebra (47/47):** exact scalar residual logic, six-row `(R1,R3)` truth table, affine compensation witness, pinned 2×2 determinant cascade (`ell((I−F)^{-1})=400/529`), and certified bisection brackets for the two additive-coordinate roots (`τ₁≈0.2370469982449098`, `τ₂≈3.242119668421757`).
- **Consumer contract (47/47):** scope-typed theorem sheet with all actual-Wilson rows open, edge constants `C_*=1708/25`, `q=3416/3425`, `log(3425/3416)` bracket, H2 frontier algebra and no-forbidden-path audit.

Three heavy model-engine targets (single-plaquette right-trivialized 2/2, ordinary-coordinate 2/2, two-plaquette ladder 3/3) were independently probe-rerun in fresh sandboxes with exact seed-log agreement and are pinned as heavy evidence with cross-check logs; default `--full` omits them because wave machine load exceeded 80 and the same runs took 155-282 seconds each. Their exact rational constants are also algebraically certified by the fast target and independently re-derived.

## Independent re-derivation and tamper sensitivity

A separate fresh-code script (no seed imports or file reads) re-derived **65** headline constants and identities with exact rational and certified interval arithmetic: **65 PASS / 0 FAIL**. It independently reproduces the certified constants, the earlier report cascade tables/straddles, the d=1 chain identity `N_chain(D)=(D+1)^6`, the residual truth table/roots, bridge constants, and diagnostics for the quarantined script below.

A corruption suite mutated four script literals, one pinned Smith-TeX locator and one lockfile pin; **6/6 mutations were detected** (summary failure, stdout hash mismatch or pin mismatch).

## Reproducibility findings and exclusions

- **Stale seed log corrected (chain/polynomial checker):** the on-disk reference log records `63 PASS / 1 FAIL` with a failing d=1 identity line; the current checker deterministically gives `64 PASS / 0 FAIL`, and the independent identity `N_chain(D)=(D+1)^6` confirms the fresh PASS. Produced CSV tables match the seed files byte-for-byte. The old log is a stale earlier-script capture.
- **Stale seed logs corrected (consumer checker):** the on-disk output log records `45/2` (and an older run log `43/4`) from a revision with 11/12 theorem rows; the current checker writes the fixed 10-row contract and deterministically gives `47/0`. The produced contract JSON matches the seed file byte-for-byte.
- **Quarantined in-progress script:** a contraction/cascade certification script with no report and no saved log deterministically exits 1 with `22 PASS / 8 FAIL / 30` in a clean sandbox (~196 s baseline). Every failure is traced to a script-side check defect: three tight enclosures compared against truncated literals below their own lower endpoints; a telescoping check using `γ` instead of `1/γ`; a q=2 product with swapped numerator/denominator scaling (reproducing its wrong `P_8000≈0.979595`, whereas the correct scaling gives `≈0.994859 > 1−γ/(Ah)=0.994753`); a strict three-point monotonicity test on a staircase benchmark that dips at one sample while remaining eventually divergent; and a premature `<1/5` threshold on an asymptotically decaying sequence (`0.3949` at `j=4096`). The script is never accepted or counted as evidence, and accepted abstract/finite results are unaffected.
- One checker imports sibling `model.py`, so it runs with `-B` only inside its fresh sandbox (`-I` removes the script directory from `sys.path` under CPython 3.9); every other target runs with `-I -B` under a minimal environment. Only wall-clock tokens in the model-engine logs and newline/trailing-space canonicalization are normalized; all other bytes match raw.
- The underlying corpus is live; intermediate draft logs were superseded by current scripts. The lockfile records exact hashes of the certified versions and verifies them before and after each run; any later edit requires an explicit reviewed re-pin.
- No result here upgrades conditional, finite, local-model or combinatorial statements to actual 4D SU(2) Wilson theory.

## Artifacts

A runnable pure-standard-library harness, 25-entry SHA-256 lockfile, machine-readable manifest, exact interpreter/standard-library/input dependency list, fresh-run goldens, quarantine evidence and result JSON accompany this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
