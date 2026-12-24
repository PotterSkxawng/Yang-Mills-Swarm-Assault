# Clean-room rerun and dependency-closed reproduction package for the SDPI Gram / optimizer / Cor. 102 arithmetic

## Integrator card

- **Exact claims / labels:** `PROVED` (exact rational scalar/finite-block identities, rigorous `Fraction` interval brackets for optimizer/product constants, finite tower identities, and mutation rejection); `PROVED-CONDITIONAL` (Cor. 102 arithmetic on the inherited named hypotheses); `OPEN` (all actual 4D SU(2) Wilson inputs `(M1)-(M4)`, `(H1)`, A-prime diagonal-limit/regularity, mass gap, Clay). No new mathematical theorem is claimed; this is an independent verification package.
- **Scope:** scalar `2x2` and diagonal `4x4` rationale blocks, finite-rational Gram testbeds, exact dyadic-product optimizer brackets, `n^{-2}` branch brackets, finite tower identities, and Cor. 102 constant arithmetic. Model/finite only; no actual-Wilson or continuum claim.
- **Constants (independently recomputed, exact rational brackets):** p=1 boundary threshold `0.5941737945 < K_1** < 0.5941737946` (at `n_0=2,a=0`); `n_0=4` threshold in `(1.1883475,1.1883476)`; `a=0.25` in `(0.25580,0.25581)`; `a=0.5` in `(0.09070,0.09071)`; p=2 boundary threshold `2.08344886 < K_1** < 2.08344887`; p=2 `n_0=4` in `(8.33379545,8.33379546)`; benchmark optimizer `1.4000636 < m* < 1.4000637`, `Phi(7/5) > 0.06324` and near-optimum `Phi in (0.0632457,0.0632458)`; boundary values `0.1816863120` (p=1, `K_1=1/2`), `0.3893278114` (p=1, `K_1=1/8`), `0.2539024355` (p=2, `K_1=1`); `G_0(1,2) in (2.3842,2.3843) < e`; `m_*^{imp}/m_*^{Cor102} = 625/256` exactly; literal ceiling `8/(625e^2) < 61407/23338112 < log(3425/3416)` exact rational certificate.
- **Result:** `SUMMARY PASS=78 FAIL=0` (`checks.log`), pure Python 3.9.6 stdlib only (`fractions, json, os, platform, sys`), deterministic, no network, no seed script imported/executed/copied.
- **Files:** `verify_cleanroom.py` (clean-room verifier), `checks.log` (78 PASS / 0 FAIL), `run_summary.json` (machine summary), `manifest.json` and `MANIFEST.md` (runnable manifest and exact SHA-256 dependency list), `build_manifest.py` (manifest builder), `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** Independent clean-room rerun and SHA-256 dependency manifest confirming the campaign's finite-rational SDPI Gram, optimizer, threshold, tower, and Cor. 102 testbed arithmetic (78/78 checks pass), with actual 4D SU(2) Wilson inputs explicitly still open.
- **Opening exploited:** prior-wave sharp SDPI Gram closure (`delta^2 <= alpha*beta*kappa`, `C_B*`), exact finite-n product optimizer and threshold brackets, general-block Gram threshold, exact-product rational certificates, and Lean/reproducibility audits.
- **Ledger item moved:** finite-n/Gram/character testbeds and separators; no toy-to-Wilson leak (campaign ledger item 7), with supporting verification of exact-product optimizer constants (item 2), `n^{-2}` thresholds (item 3), and Cor. 102 constant arithmetic (item 4).

---

## 1. What was independently rerun

All checks are implemented from the mathematical definitions in `verify_cleanroom.py`; no seed `checks.py` code is imported, executed, or copied. Exact `Fraction` arithmetic is used throughout; logarithms/exponentials and infinite tails are enclosed with explicit rational geometric/Taylor remainder bounds.

| Section | Content | Checks |
|---|---|---:|
| A | Scalar `2x2` block invariants, `delta^2=alpha*beta*kappa`, `beta=beta0/(1-kappa)`, extremizer `(1, 11/10, 1/10, 11/9, 11/90)`, Gram determinant at `77/60` and failure below, closure grid, exact scalar attainer, calibration block `143/90`, `4x4` counterexample `beta=2<8/3`, diagonal block strict gap `6/245`, `n^{-2}` saturation, sector erratum `1/81 != 1/25`, sector formula `n=1..11` | 29 |
| B | Exact-product boundary brackets p=1 (`n_0=2,4`, `a=0.25,0.5`) and p=2 (`n_0=2,4`), leading-vs-exact separation, stationarity quotient `q(m)` root brackets, product/`Phi` rational brackets (benchmark, boundary rows), `G_0(1,2)`, rational `e` bounds, exact `K_0` factorization and `P(x)` functional equation | 27 |
| C | Cor. 102 arithmetic: `625/256`, exact ceiling rational identity and inequalities, certified `m_*^{imp}>2.67e-4`, `m_*^{Cor102}>1.09e-4`, ell-scaled lower bounds, benchmark hierarchy | 9 |
| D | Tower finite identities: critical `c=1,2` products at `k=5,20,100`, dyadic partial products p=1 and p=2, threshold `/4` vs `/16` ratio | 5 |
| E | Corruption/mutation tests: six false values must be rejected (equality of `beta` on `4x4`, threshold `1/2`, sector `1/25`, bogus lower bound `0.0633`, old `n^{-2}` threshold `3/8`, leading surrogate `3/2`) | 6 |
| F | Scope audit: no check asserts an actual-Wilson estimate; `(M1)-(M4)`, `(H1)`, A-prime remain open | 2 |

**Total: 78 PASS / 0 FAIL.** A full runnable log is in `checks.log`; the machine-readable result is `run_summary.json`.

## 2. Seed-claim comparison and adjudication

Every recomputed constant is consistent with the inherited seed claims: the brackets contain the claimed decimals (`0.594173794563...`, `2.0834488640...`, `1.4000636250...`, `0.0632457319...`, `2.3842310290...`, `0.1816863120...`, `0.2539024355...`); the `n_0^2` scaling of the p=2 threshold and the `4x` leading/exact threshold separation (`1/2` vs old `1/8`) hold exactly; the `4x4` block counterexample to `beta=beta0/(1-kappa)` and the sector `1/81` vs `1/25` erratum are confirmed. The exact Cor. 102 ceiling certificate `8/(625e^2) < 61407/23338112 < log(3425/3416)` is verified in exact rational arithmetic using rational bounds `2.7182818 < e < 2.7182819`. No mismatch, new erratum, or failed inherited constant was found.

The mutation tests demonstrate the verifier is falsifiable: perturbing a claimed constant or threshold (for example claiming `K_1**=1/2`, `3/8`, or `3/2`, or a lower bound `Phi>0.0633`) is rejected by the same exact checks that pass the true values.

## 3. Executable manifest and exact dependency closure

`manifest.json` (and human-readable `MANIFEST.md`) records:

- **Runtime:** CPython 3.9.6, pure standard library; third-party packages none; network none; `verify_cleanroom.py` reads no files and writes only `run_summary.json` when requested. The verifier imports only `fractions, json, os, platform, sys`.
- **Run commands:** from this package directory, `python3 verify_cleanroom.py --summary-json run_summary.json > checks.log`, then `python3 build_manifest.py`.
- **Exact dependencies (27 read-only files, SHA-256 + bytes + role in `manifest.json`):** seven seed dossiers/reports plus their reference check scripts/logs (C12 and C14 dossiers; sharp-closure, exact finite-n optimizer, general-block threshold, Lean-core and Lean/CI reports; their `checks.py` and `checks.log`), four campaign boards (`LEDGER`, `LANES`, `DIRECTIVES`, `DOSSIER`), the global live ledger, the slot card and wave README, and three sibling `CLAIM.md` files. All are hashed read-only and treated as data; none is imported, executed, or copied.
- **Produced files:** `CLAIM.md`, `verify_cleanroom.py`, `checks.log`, `run_summary.json`, `build_manifest.py`, `REPORT.md` with bytes and SHA-256 in `manifest.json`/`MANIFEST.md` (the manifest files themselves are meta and not self-hashed).

## 4. Consumer bridge and scope verdict

- **Usable by the chief/consumer:** the independently recomputed brackets and constants above are safe to quote at their exact scalar/finite/model scope, together with the inherited conditional propagation statement (`(H1)+(M1)-(M4)+A-prime => BP(n_k,varpi) => m_*` and `m_*^{imp}`). The `625/256` ratio and the literal Cor. 102 ceiling are exact consumer arithmetic.
- **Do not quote as Wilson:** actual 4D SU(2) Wilson `(M1)` (all-`f` `beta_0 <= 1+K_0/n`), `(M2)` (all-`f` `kappa <= K_1/n` or `/n^2`), `(M3)` (fixed margin), `(M4)` (intermediate non-Wilson uniformity), `(H1)` all-tori coarse BP, and A-prime diagonal-limit/nontriviality/regularity remain `OPEN`. No actual-Wilson estimate, mass gap, continuum existence, or Clay claim is made or implied by this package.

**Labels:** finite algebra/rational certificates/tower identities/mutation checks `PROVED`; Cor. 102 constant propagation `PROVED-CONDITIONAL` on named open hypotheses; inherited `beta`-equality and sector-formula issues `COUNTEREXAMPLE`/`ERRATUM` (already adjudicated, re-confirmed here); actual Wilson and continuum inputs `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
