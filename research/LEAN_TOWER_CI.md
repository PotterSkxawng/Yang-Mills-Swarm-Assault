# report - Lean proof-chain consolidation, exact coherence core, and verification CI gate

**Slot:** report (Campaign C23, Proof/Breach 4) · **Workdir:** `working archive/report/` only; public candidates submitted via `release-process/submit_public.py`; no `public repository` edits, no extra workers.
**Labels:** `PROVED` (kernel-checked Lean 4 or exact finite `Fraction` arithmetic), `PROVED-CONDITIONAL` (named input hypotheses), `OPEN` (actual 4D SU(2) Wilson / unformalized target), `COUNTEREXAMPLE` / audit flag. **Nothing here is an actual 4D SU(2) Wilson existence, coherence, or mass-gap theorem.**

---

## 0. Verdict at a glance

1. **New production Lean module `YM.W38_379.TowerChain` (`PROVED`, kernel-checked, Init-only, imports only public `YM.W37_377.Core`):** reconstructs the sharp scalar `Block2` Gram closure and proves a new end-to-end dyadic tower consumer theorem `sharp_gram_tower_closure`: per-step sharp margins `α ≤ CA0−m`, `β0 ≤ 1+K0/n_j`, `κ ≤ K1/n_j` at `n_j = n0 2^j` (with `2K1 ≤ n0`) imply `gramPSD` at `C_B^* = (1+K0/n_j)(1+(CA0/m)K1/(n_j−K1))` for every step **and** a uniform rational finite-product bound for the sharp schedule through every level `J ≥ mShift`. The theorem composes report's sharp closure with the dyadic product bound into one unconditional rational result, with no dependency on inbox-only Lean modules.
2. **New Init-only Lean module `YM.W38_379.Coherence` (`PROVED`, kernel-checked):** proves the reduced pair-certificate identity and inequality closing report §2 (PC),
   `c((1+y)/(c+x)+(1+x)/(c+y))−2 = ((x−y)²+(c−1)(c(x+y)+x²+y²))/((c+x)(c+y)) ≥ 0`
   for `c ≥ 1`, `x,y ≥ 0`; the aligned transverse-pair formula `2(1−2/n')²/(3+10/n')` with exact values `1/11, 4/21, 9/34` at `n'=4,6,8`, the bound `≤ 1` for `n' ≥ 1`, and the strict refutation `<` of the old `C=2` formula `2(1−2/n')²/(1+14/n')` for all `n' > 2` (at `n'=4`: `1/11 < 1/9`).
3. **Axiom / kernel audit (`PROVED`):** all **30** declarations in the two modules (`27` theorems/lemmas + `3` defs) are audited by `AxiomAudit.lean`; all 30 depend only on `[propext, Classical.choice, Quot.sound]`; zero `sorry`, `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, or custom `axiom` declarations. Isolated kernel replay of the public baseline plus both modules + audit exits 0 under `leanprover/lean4:v4.37.0-rc2`.
4. **Verification CI gate (`verify_lean_ci.py`, pure stdlib):** **25 PASS / 0 FAIL** (`ci.log`, `ci_report.json`). Includes 6 synthetic self-tests (nested-comment/string stripping, banned-token detection, multi-line axiom log parsing/rejection, manifest tamper/extra detection), exact rational statement checks, manifest freeze (`lean_manifest.json`), isolated kernel replay, public-tree audit (**101 files, 33 module dirs + 2 root files, exactly 3 declared placeholder `sorry`s at `ChallengeV02/YMChallengeV02.lean:625` and `report/Target.lean:57,75`**), and a read-only report inbox Lean cross-audit.
5. **Red-team findings for the integrator (no public repository edits made):**
   - `docs/FORMALIZATION.md` still states "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`", contradicted by the three declared draft placeholders; its module map also omits the public `W37_377` module.
   - report inbox snapshot: **an earlier working report (`lean/W38_117_Core.lean`) uses `native_decide` three times** (lines 20, 25, 31), which introduces local compiler-trust axioms (`native_decide.ax_*`) and violates the public "avoid `native_decide` / standard axioms only" policy; it should not enter the proved tree as-is (replace by `decide` or an explicit proof; its report §2 "no extra axioms" wording is contradicted by its own §0 audit note).
   - At the CI snapshot, **7 of 15** report inbox Lean packages (`report, 100, 117, 151, 185, 253, 270`) lacked an `AxiomAudit.lean`/matching axiom log; all manifest SHA-256 checks passed for the 15 packages (26 Lean files scanned, 0 manifest errors).
6. **External replay fidelity:** no full external kernel replay is claimed here; our audit ledger keeps static audit, author-claimed kernel check, and independent replay separate using the pinned earlier working reports snapshots (Apache-2.0 licences for qed3-mass-gap, balaban-lean, fisher-lorentz, ColinBundschu; cite-only for unlicensed repositories; no files copied).

---

## 1. Deliverables and reproduction

| File | Role |
|---|---|
| `lean/YM/W38_379/TowerChain.lean` | 8 declarations (1 def, 7 theorems): sharp `Block2` step, affine schedule, dyadic product bound, **new** `sharp_gram_tower_closure` |
| `lean/YM/W38_379/Coherence.lean` | 22 declarations (2 defs, 20 theorems): pair-certificate identity/inequality, aligned-pair values, `C=2` refutation |
| `lean/YM/W38_379/AxiomAudit.lean` | `#print axioms` for all 30 declarations |
| `verify_lean_ci.py` | Pure-stdlib CI gate (self-tests, exact rational checks, manifest, kernel replay, public-tree + inbox audits) |
| `ci.log`, `ci_report.json`, `lean_manifest.json`, `inbox_lean_audit.json` | CI output, manifest, inbox audit snapshot |
| `kernel_replay.log`, `axiom_audit_ci.log`, `compile_coherence.log`, `compile_tower.log`, `axiom_audit.log` | Kernel replay and Axiom audit logs |
| `REPORT.md` | This report (public candidate) |

Reproduce from `working archive/report/`: `python3 verify_lean_ci.py` (expect `SUMMARY PASS=25 FAIL=0`). The CI gate copies the public baseline (`YM/report/SDPIGram.lean`, `YM/report/SDPIGramUpgrades.lean`, `YM/W37_377/Core.lean`) plus the three submitted files into a temporary sandbox and runs the pinned Lean binary; `public repository` is only read.

---

## 2. End-to-end rational tower theorem (`TowerChain.lean`)

Let `Block2` be the public rational 2×2 block `[[A,C],[C,D]]` of `YM.report.SDPIGram` with `S=A−C²/D`, `α=A/(DS)`, `β0=Bc/A`, `κ=C²/(AD)`, `β=Bc/S`, `δ²=Bc C²/(D²S²)`. Define

`sharpCB K0 K1 n r := (1 + K0/n) * (1 + r K1/(n−K1))`.

The module proves (all kernel-checked):

| Theorem | Content |
|---|---|
| `sharpCB_first_order` | `n(sharpCB−1) = (K0+rK1) + r(K0+K1)K1/(n−K1)` for `n,K1≠0` |
| `sharpCB_pos` | positivity under `n>K1≥0`, `r≥0` |
| `sharp_gram_step` | for `0<D,S`, `Bc≥0`, `m,n>0`, `K0,K1≥0`, `K1<n`: `α≤u−m`, `β0≤1+K0/n`, `κ≤K1/n` ⇒ `gramCB(u) ≤ sharpCB K0 K1 n (u/m)` and `gramPSD` at that `C_B^*` (no `K0+2K1≤n` or `β≤2` needed) |
| `sharpCB_le_affine` | for `n≥n0>0`, `2K1≤n`, `sharpCB ≤ 1+(K0+2rK1+2rK0K1/n0)/n` |
| `sharp_tower_prod_le` | for shift `m` with `2K_eff<n0 2^m`, `∏_{j<J} sharpCB(K0,K1,n0 2^j,r) ≤ (1+K_eff/n0)^m · (n0 2^m)/(n0 2^m−2K_eff)`, `K_eff=K0+2rK1+2rK0K1/n0` |
| **`sharp_gram_tower_closure`** | combines the above: for blocks `B j`, margins at each `n_j=n0 2^j`, all steps `gramPSD` at `sharpCB(K0,K1,n_j,CA0/m)` and every product through `J≥mShift` obeys the shifted rational bound |

The new content relative to the parallel report package is the **composed block-level tower theorem** `sharp_gram_tower_closure` and a standalone public-baseline import path; the per-step closure and product schedule are reconstructed so the integrator can accept this file without first accepting another inbox package. Statement fidelity: `sharp_gram_step` is the scalar `Block2` specialization (not the arbitrary Hilbert-block `δ²≤αβκ` theorem, which remains text-proved in report and not formalized here); `sharp_gram_tower_closure` is conditional on the named block margins, which for actual Wilson towers remain `OPEN`.

---

## 3. Coherence core (`Coherence.lean`)

Formalizes exact arithmetic from the repaired product-Gaussian coherence proof (report; also earlier working reports/earlier working reports):

- `pair_cert_identity` / `pair_cert_ge_two`: for rational `c ≥ 1`, `x,y ≥ 0`,
  `2 ≤ c((1+y)/(c+x)+(1+x)/(c+y))`, via the exact identity
  `c((1+y)/(c+x)+(1+x)/(c+y))−2 = ((x−y)²+(c−1)(c(x+y)+x²+y²))/((c+x)(c+y))`.
  This is the reduced algebraic inequality used in the pair certificate (PC) of report §2; the reduction `Q_A≤2^−x`, capacity/cut-anchor counting, and Wick Gram formula remain outside Lean (checked in report's exact Python certificate).
- `alignedPair n = 2(1−2/n)²/(3+10/n)`; `alignedPair_four/six/eight` = `1/11, 4/21, 9/34`; `alignedPair_le_one` for `n≥1` (`R_coh≤n'^3` on this channel); simplified form `2(n−2)²/(3n²+10n)`.
- `c2Claim n = 2(1−2/n)²/(1+14/n)`; exact difference `c2Claim−alignedPair = 2(1−2/n)²(2−4/n)/((1+14/n)(3+10/n))` and `c2Claim_gt_aligned` for every `n>2`; at `n=4`, `alignedPair 4=1/11 < 1/9=c2Claim 4`. This is a genuine `PROVED` refutation of the superseded report `C=2` formula.

Scope: the full product-Gaussian `C=1` theorem is a text + Python-certified result of report, not fully Lean-formalized; this module Lean-checks its central rational inequality, exact pair value, and the `C=2` refutation. Actual 4D SU(2) Wilson coherence remains `OPEN`.

---

## 4. Verification CI gate and statement-fidelity audit

`verify_lean_ci.py` results (`ci.log`: **25 PASS / 0 FAIL**):

1. **Self-tests 6/6:** nested `/- -/` comment and string stripping; code-level `sorry`/`axiom` detection; multi-line axiom-log parsing with `sorryAx` rejection; manifest clean/tamper/extra detection.
2. **Exact rational checks:** 336-triple grid for the pair-certificate identity/inequality; aligned-pair values and `C≤1`; `C=2` refutation; `sharpCB` first-order identity and extremizer `sharpCB(1,1,10,3/2)=77/60 ≤ 19/10` (old affine constant); `/4` vs `/16` threshold `K1starSharp=4·old` and bracket `1<m*<2` at `(n0,K1,u0)=(2,1,1)`; two dyadic product-bound samples.
3. **Our deliverables:** manifest freeze of 3 files/652 lines, 0 banned tokens, 30 declarations = 30 audit targets, isolated kernel replay exit 0, all 30 axiom entries standard-only and exactly matching `AxiomAudit.lean`.
4. **Public tree audit (read-only):** 101 `.lean` files, 33 module directories + 2 root files (`Test.lean`, `W36Cavalry.lean`), exactly 3 code `sorry`s matching the declared draft-placeholder allowlist; 0 other banned tokens.
5. **Public-doc flags (not edited):** `docs/FORMALIZATION.md` stale blanket `sorry` claim; `W37_377` absent from module map; `research/LEAN_FIDELITY_AUDIT.md` path/count staleness already flagged in report.
6. **report inbox Lean cross-audit snapshot:** 15 packages, 26 Lean files, 0 manifest hash errors; **3 `native_decide` hits in report `lean/W38_117_Core.lean` lines 20,25,31**; **7/15 packages lack `AxiomAudit.lean`** (`report,100,117,151,185,253,270`). The CI gate records this as a policy finding; the integrator should reject or repair report before public inclusion and request axiom audits for the uncovered packages.

---

## 5. External replay fidelity ledger (snapshot, no new replay claimed)

Using the pinned independent static audits in `working archive/report` (and report), kept separate from our kernel-checked results:

| External repo | Pin | Licence | Static audit | Kernel replay |
|---|---|---|---|---|
| `marikgoldstein/qed3-mass-gap` (3D scalar QED/abelian Higgs) | `ae798153` | Apache-2.0 | 396 `.lean` files, 194,254 lines, 0 banned tokens; 28 `Balaban` files SHA-identical to `balaban-lean` | not replayed (Lean v4.35.0-rc2 + Mathlib absent) |
| `scottnarmstrong/balaban-lean` | `493e9eb9` | Apache-2.0 | 3,715 `.lean` files; reuse hashes verified | not replayed |
| `bharathsrivats/fisher-lorentz-formalization` | `43ed0011` | Apache-2.0 | 41 `.lean` files, 5,988 lines, 0 banned tokens; strong-coupling area law only; README "664 theorems" not reproducible (303 theorem/lemma declarations) | not replayed (v4.33.0 absent) |
| `ColinBundschu/mass-gap` | `9a93f328` | Apache-2.0 | 289 `.lean` files, 493,190 lines, 0 banned tokens; uniform gap/continuum incomplete per author | partial build 4/291 before cancellation, not a kernel verdict |
| `yang-mills-group/YM` (Oct 2026) / Alpoge-Sussman | `319ecd52…` / `3932084a` | Apache-2.0 / no licence (cite only) | existence-side, no mass gap; see earlier working reports | no new replay, no files copied |

No external statement closes actual 4D SU(2) Wilson coherence, SDPI inputs `(M1)-(M4)`, `(H1)`, or a mass gap; Clay remains open.

---

## 6. Credits and exact labels

**Internal credits:** report (sharp closure/`/4` optimizer/certified table), report/432/417 (referees/errata), report (public rational Gram core and old `/16` optimizer), report (parallel sharp SDPI Lean core, credited and independently reconstructed here), report/194/200 (finite-`n` optimizer/certificates), report/154/170/238 (product-Gaussian coherence C=1, exact pair formula and C=2 refutation), report (public Lean audit and constructive RG core), report and report (external licensed Lean static audits), report/351/400 (statement-fidelity/CI protocol). **External credits:** `marikgoldstein/qed3-mass-gap` (Apache-2.0, pin `ae798153`), `scottnarmstrong/balaban-lean` (Apache-2.0, pin `493e9eb9`), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, pin `43ed0011`), `ColinBundschu/mass-gap` (Apache-2.0, pin `9a93f328`), `yang-mills-group/YM` (`319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), Alpoge-Sussman (no licence, cite only, no files copied). No external code copied.

**Exact labels:** 30 Lean declarations (27 theorems/lemmas, 3 defs) and all exact rational CI assertions are `PROVED` (Lean kernel 4.37.0-rc2 / exact `Fraction` arithmetic); `sharp_gram_tower_closure` is a `PROVED` rational consumer theorem conditional on named per-step block margins, so its Wilson application is `PROVED-CONDITIONAL` on `(M1)-(M4)` and `(H1)`, all `OPEN`; full Lean formalization of the whole product-Gaussian `C=1` proof (beyond the pair-certificate and aligned-pair core) is `OPEN`; the report `native_decide`/generated-axiom issue, 7/15 inbox axiom-audit gaps, and `docs/FORMALIZATION.md` stale claims are `COUNTEREXAMPLE`/audit findings; actual 4D SU(2) Wilson existence, uniqueness, coherence, SDPI inputs, and mass gap remain `OPEN` (Clay unsolved).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
