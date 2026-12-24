# Machine-checked rational core of the Z_2^3 flux/twist algebra and sharp twist-subset certificates

## Integrator card

- **Claims/labels.** `PROVED` (finite rational algebra, kernel-checked in Lean 4 and independently exact-checked in Python): Walsh inversion and master flux/twist identities; exact sharp twist-subset LP constants for all 127 nonempty subsets S of {1..7} with valid primal/dual rational certificates or an explicit blind-sector witness; weak-duality spanning bound `p_flux <= K_S eps`; attainability/sharpness of every primal vertex; no finite twist budget for every non-spanning subset; rational threshold implication `z <= A`, `p_flux <= (delta-A)/(1+delta) => z+phi <= delta`; exact partial-twist kernel/order-flip certificates (`|S|<=5` zero-sum kernel + identical-data reversed-order probability pairs; `|S|=6` kernel with non-zero sum and explicit identical-six-twist pair with different neutral trace; `|S|=7` Walsh reconstruction) and boundary positive group-circulant kernel checks. `OPEN`: actual finite-N/continuum 4D SU(2) Wilson values `z_N`, `r_{k,N}`, sector gaps, `(P)/(P_sec)`, `(B^circ)/(B_tun)`, mass gap.
- **Scope.** Finite centre group `K = Z_2^3` and arbitrary rectangular finite spatial tori (no cubic symmetry assumed). All results are finite-N algebra or exact finite certificates; no toy/model/conditional result is presented as an actual 4D SU(2) Wilson theorem.
- **Constants.** `c = 1/8192`; `delta = exp(c) - 1 = 1.22077763383771e-4` with exact rational bracket `1/8192 < delta < 1/8191`; LP constants `K_S in {3/2 (28 subsets), 5/4 (28), 1 (35), 7/8 (1)}`, `K_S = infinity` for the 35 non-spanning subsets; sharp threshold `d_k <= (delta-A)/[K_S(1+delta)]` (`r_k >= 1 - (delta-A)/[K_S(1+delta)]`); `r_req(S;0)` values `0.999918624759, 0.999902349710, 0.999877937138, 0.999860499586`.
- **Files (campaign workspace).** `lean/YM/earlier report/Core.lean` (all theorems), `lean/YM/earlier report/CertData.lean` (generated Nat-scaled exact certificate table for 127 subsets), `lean/YM/earlier report/AxiomAudit.lean`, `code/gen_certs.py`, `code/render_lean.py`, `code/verify_certs.py`, `certs/walsh_lp_certs.json`, logs under `logs/` (`lean_core.log`, `lean_certdata.log`, `lean_axiom_audit.log`, `lean_token_scan.log`, `verify_certs.log`, `verify_stdout.log`, `sha256.log`).
- **One-line public summary.** A self-contained Lean 4 kernel formalization and independent exact-certificate audit of the finite-N Z_2^3 flux/twist LP core: Walsh identities, all-127-subset sharp constants, rational threshold and sharpness, partial-twist blindness, and the six-twist kernel correction.
- **Opening exploited -> result -> ledger change.** Exploited the finite-N Walsh simplex, shape-resolved LP thresholds and partial-twist witnesses of the previous campaign synthesis (C04 seed reports and scripts), together with the earlier report claim identifying the `|S|=6` kernel-sum error in the seed partial-twist statement. Result: a standalone Lean 4 core compiled with the pinned local toolchain (0 errors, no forbidden declarations, axiom audit printed) plus an independent exact `Fraction` verifier with 3375 PASS / 0 FAIL. Ledger change: C04-L4 and C04-L3 finite-N rational/algebraic core moved from assertion in seed scripts to kernel-checked theorems/certificates; actual-Wilson items remain `OPEN`.

---

## 1. Lean 4 kernel formalization (no Mathlib, `import Init` only)

Toolchain: Lean `v4.37.0-rc2` (local pinned toolchain). `Core.lean` imports only `Init` and the generated `CertData.lean`. It contains no `sorry`, no user `axiom`, no `native_decide`, no `implemented_by`, no `extern`. `#print axioms` output (`logs/lean_axiom_audit.log`) shows only standard Lean kernel axioms:

- `walsh_inv`, `d_eq`, `flux_identity`, `pflux_eq_eighth`, `weak_duality`, `cert_upper_bound`, `cert_sharp`, `blind_no_bound`, `threshold_rat`, `mask_cert_exists`, `certList_verify`: `[propext, Classical.choice, Quot.sound]`;
- `certsOk_true` (single kernel `decide`): `[propext, Classical.choice]`.

Token scan (`logs/lean_token_scan.log`) returns no matches for forbidden declaration keywords; compile exit codes are 0 (`logs/lean_core.log` empty of errors; `logs/lean_certdata.log` empty).

### 1.1 Walsh dictionary and master identities

On `K = Z_2^3` with `chi_e(k) = (-1)^{k.e}` and explicit eight-term sums, `Core.lean` proves for rational sector weights `p : Nat -> Rat`:

- `walsh_inv`: `8 * p e = sum_k chi e k * R p k` for every `e < 8`, where `R p k = sum_e chi e k * p e`.
- `d_eq`: `sum8 p - R p k = d p k` with `d p k = 2 * sum_{e: k.e=1} p e`.
- `flux_identity`: `8 * pflux p = sum_{k != 0} (sum8 p - R p k)`.
- `pflux_eq_eighth`: for any probability vector `IsProb p` (`p_e >= 0`, `sum p = 1`), `pflux p = (1/8) * sum_{k != 0} d p k`.

These are the exact finite-N Walsh dictionary identities used by the campaign (earlier report equations (1.1)-(1.2), earlier report (1.1)-(1.3)), now machine-checked over exact rationals.

### 1.2 All-127-subset LP certificate in the kernel

`CertData.lean` stores for every nonempty subset `S ⊆ {1..7}` (encoded as mask 1..127, bit `k-1`):

- `spanning : Bool`, `orth : Nat` (nonzero witness `e` with `k.e = 0` for all `k in S` when non-spanning);
- Nat-scaled primal/dual data `X e = 8 x_e`, `Y k = 8 y_k`, `k8 = 8 K_S` (every primal and dual vertex entry in the exact rational LP is a multiple of 1/8; this scaling makes the kernel `decide` checker reduce uniformly over `Nat`).

`checkDual` verifies `Y k = 0` outside `S`, `8 <= 2 * sum_{k in S, k.e=1} Y k` for every `e = 1..7`, and `k8 = sum_{k in S} Y k`. `checkPrimal` verifies `2 * sum_{e: k.e=1} X e <= 8` for every `k in S` and `k8 = sum_{e != 0} X e`. `checkBlind` verifies the orthogonal witness and zero data. `allKTable` verifies `k8 in {12, 10, 8, 7}` (i.e. `K_S in {3/2, 5/4, 1, 7/8}`) for spanning subsets and `k8 = 0` otherwise.

`certsOk_true : certsOk = true` is proved by a single kernel `decide`; it simultaneously certifies:

- `certList.length = 127` and every mask `1..127` occurs (`masksCovered`),
- every one of the 127 entries passes `verifyCert`,
- every spanning `K_S` lies in `{3/2, 5/4, 1, 7/8}`.

`mask_cert_exists` exposes for every mask `1 <= m <= 127` an entry `c in certList` with `c.mask = m` and `verifyCert c = true`.

Distribution (also independently checked in Python): 35 blind non-spanning subsets (7 singles, 21 pairs, 7 Fano lines), 28 with `K=3/2` (all bases), 28 with `K=5/4` (4-sets containing a Fano line), 35 with `K=1` (7 caps, 21 five-sets, 7 six-sets), 1 with `K=7/8` (all seven). This is the exact all-subset table of earlier report / earlier report, not a new numerical approximation.

### 1.3 Weak duality, spanning bound, sharpness, blind obstruction

- `weak_duality`: for any `y >= 0` supported on `S`, if `1 <= 2 sum_{k in S, k.e=1} y_k` for all `e != 0`, `K = sum_k y_k`, and `d_k(p) <= eps` on `S`, then `p_flux(p) <= K * eps`. The proof is the exact finite Farkas/duality summation, carried out over `Rat` in Lean.
- `cert_upper_bound`: for every spanning `c in certList`, every probability vector `p` with `d_k(p) <= eps` on `c.mask` satisfies `p_flux(p) <= kR c * eps`, i.e. `K_S = k8/8`.
- `cert_sharp`: for every spanning `c in certList` and every `0 < t` with `t * K_S <= 1`, the explicit probability vector `p_0 = 1 - t K_S`, `p_e = t x_e` (`e != 0`) satisfies `d_k(p) <= t` on `S` and attains `p_flux(p) = K_S * t` exactly. Thus no smaller constant than `K_S` is possible even in the unrestricted nonnegative probability simplex; in particular every primal vertex is attained.
- `blind_no_bound`: for every non-spanning `c in certList`, the orthogonal witness `orth != 0` satisfies `k.orth = 0` for all `k in S`, and the probability vector with mass `1/2` at `orth` and `1/2` at `0` has `d_k = 0` for all `k in S` while `p_flux = 1/2`. Hence `not exists K : Rat, forall p, IsProb p -> (d_S(p) = 0) -> p_flux(p) <= K * 0`: no finite constant works (the LP is unbounded). This is the exact rank<=2 blindness obstruction.

### 1.4 Rational threshold theorem

`threshold_rat`: for rationals `A, delta, z, phi` with `0 <= A <= delta`, `0 <= z <= A`, `phi >= 0`, and

`phi / (1 + z + phi) <= (delta - A) / (1 + delta)`,

Lean proves `z + phi <= delta`. In probability notation `p_flux = phi/(1+z+phi)`; combined with `p_flux <= K_S eps` from `cert_upper_bound`, setting `eps = (delta-A)/[K_S(1+delta)]` gives `z + phi <= delta`. With `delta = exp(c)-1` and `X = log(1+z+phi)`, the standard monotonicity `X <= c <-> 1+z+phi <= exp(c) = 1+delta` is the real-exponential bridge. The rational core is fully kernel-checked; the transcendental identity is stated separately and is not claimed as formalized in Lean (no Mathlib or real-exponential library is used). Rational bracket `1/8192 < exp(1/8192)-1 < 1/8191` is recorded from the seed constants and independently checked in the report package.

---

## 2. Independent exact `Fraction` certificate and partial-twist results

`code/gen_certs.py` performs exact rational vertex enumeration (primal and dual LP) using Python `fractions.Fraction` and emits `certs/walsh_lp_certs.json`; it imports no seed code. `code/verify_certs.py` re-checks every certificate from the JSON alone. Output: `SUMMARY PASS=3375 FAIL=0` (`logs/verify_certs.log`, `logs/verify_stdout.log`). Checks include:

1. **LP certificates and table.** For all 127 masks: F_2 rank/spanning match; response matrix `T_S` (rows `k in S`, columns `e = 1..7`, entries `2 [k.e=1]`) has exact row rank `|S|` and kernel dimension `7 - |S|`; for spanning `S`, dual feasibility, primal feasibility, objective equality `sum x = sum y = K_S`, primal tightness, and the exact expected `K_S` table; for blind `S`, an orthogonal witness and the explicit mass-1/2 probability vector with `d_S = 0`, `p_flux = 1/2`.
2. **Sharpness and boundary positive kernel.** For every spanning `S` at `t=1/1000`: `p_e = t x_e`, `p_0 = 1 - t K_S` is a probability vector; `d_k <= t` on `S` with equality at a tight constraint; `p_flux = K_S t`; the group-circulant kernel `kappa(g) = r_g/(8 p_0)` is strictly positive, has row sum 1, diagonal trace `1/p_0`, and twisted trace ratios `kappa(k)/kappa(0) = r_k` for all seven `k`; doubling `t` violates the flux bound. (This is a finite-regime exact check; the analytic identity behind it is elementary finite orthogonality.)
3. **Partial-twist kernel characterization (`|S|<=5`).** For every mask with `|S| <= 5`: an explicit nonzero integer vector `w` with `T_S w = 0` and `sum_{e=1..7} w_e = 0` is stored and verified; an explicit pair of strictly positive probability vectors `p_plus = 1/8 + t w`, `p_minus = 1/8 - t w` (`p_0 = 1/8`) has identical measured `d_S`, identical `p_flux = 7/8`, identical `z=0` and `X`, but opposite ordering of two sectors `a,b`. Thus proper subsets of size at most 5 leave dominant-sector order ambiguous even at fixed `p_flux` and `X`.
4. **Six-twist correction (`|S| = 6`).** For each 6-subset with missing twist `k0`, the kernel vector `eta_e = chi_e(k0)` (`e=1..7`) is verified to satisfy `T_S eta = 0` and `sum eta = -1 != 0`. Explicit positive unnormalised trace pairs `Z_plus` (`Z_0=5/2`, `Z_e=1+eta_e/2`) and `Z_minus` (`Z_0=3/2`, `Z_e=1-eta_e/2`) both have total trace 9 (so the same `X = log 9`), have identical six measured twists, but different neutral trace `z` and different `p_flux`. The missing twist defect is recovered exactly as `d_{k0} = 8 p_flux - sum_{k in S} d_k`. This confirms the earlier report correction: the seed statement that every proper spanning subset has a sum-zero kernel direction fails at `|S|=6`; six twists + `p_flux` (equivalently six twists + `z` and `X`) determine all seven twists and hence all `p_e`, while six twists alone do not fix `p_flux` or `X`.
5. **Full seven-twist reconstruction (`|S| = 7`).** The exact rational left inverse `p_e = (1/4) sum_{k: k.e=1} d_k - (1/8) sum_{k != 0} d_k` is checked by matrix multiplication `M_rec T_S = I_7`; combined with Walsh inversion this fixes every sector probability.
6. **Walsh master identities and corruption controls.** 30 exact rational random probability trials verify all master identities, including `p_e = (1/8) sum_k chi_e(k) r_k` and the flux formula. Negative controls tamper `K`, a dual multiplier, a zero-sum kernel vector and the six-twist kernel; each tampered certificate is rejected.

---

## 3. Statement-fidelity audit and scope

- The Lean definitions use the campaign's exact objects: `K = Z_2^3`, bits `0..7`, character `chi_e(k) = (-1)^{k.e}`, sector weights `p_0..p_7`, twist defects `d_k = 2 sum_{k.e=1} p_e`, `p_flux = sum_{e != 0} p_e`, constants `K_S` and rational threshold formula `(delta-A)/[K_S(1+delta)]`.
- **Not formalized / not claimed in Lean:** real-exponential `exp`/`log` identities, spectral transfer-operator positivity, actual Wilson transfer matrices, actual principal-box `z_N, r_{k,N}`, sector gaps `E_{e,0}`, continuum limits, `(P_sec)`, `(B^circ)/(B_tun)`, mass gap. These remain `OPEN` and are labelled separately from the finite rational core.
- **earlier report Proposition 4.1(2) correction:** at `|S| = 6`, the kernel is 1-dimensional with vector `eta_e = chi_e(k_missing)` and `sum eta = -1`, not sum-zero; six twists alone do not fix `p_flux`/`X`. The Lean core does not include the false seed claim; the exact certificate records the corrected statement and witnesses. Credit: seed LP/Walsh results earlier report/055/062; `|S|=6` erratum identified in the earlier report claim; no seed code imported.
- **Labels:** `PROVED` finite rational algebra / kernel-checked certificates; `OPEN` all actual 4D SU(2) Wilson dynamics.

## 4. Reproducibility

From the campaign workspace:

```sh
bash run_all.sh      # gen_certs -> render_lean -> verify_certs -> compile CertData -> compile Core
bash final_build.sh  # recompile Core + AxiomAudit + token scan + sha256
```

Outputs: `logs/verify_stdout.log` (`SUMMARY PASS=3375 FAIL=0`), `logs/lean_core.log` (0 errors), `logs/lean_axiom_audit.log` (standard axioms only), `logs/lean_token_scan.log` (no forbidden declarations), `logs/sha256.log` (source/data hashes). Python is pure stdlib (`fractions`, `json`, `itertools`, `math`, `random`); Lean uses only `Init` and the generated local certificate module. No `the public repository` edits; public submission is through the wave release pipeline only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
