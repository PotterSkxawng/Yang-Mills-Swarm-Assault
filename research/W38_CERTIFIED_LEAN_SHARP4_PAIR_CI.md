# report - Certified Lean algebra, sharp `/4` margin erratum, report pair certificate, and verification CI gate

**Slot:** report (Campaign C23, Computation/Certification E4) · **Wave:** report · **Date:** 2026-12-23
**Artifacts:** `lean/YM/W38_383/Core.lean` (standalone Lean 4, `import Init`, no Mathlib); `lean/YM/W38_383/AxiomAudit.lean`; `axiom_audit.log`; `checks.py` → `checks.log` (2214 PASS / 0 FAIL); `ci_gate.py` → `ci_gate.log` (14 HARD-PASS / 0 HARD-FAIL, 6 fidelity flags); `public_lean_manifest.json`; local build `build/YM/W38_383/Core.olean`.

**Scope labels:** `PROVED` = kernel-checked in Lean 4 with standard axioms only, or exact rational proof in `checks.py`; `COUNTEREXAMPLE`/`ERRATUM` = explicit exact rational witness; `OPEN` = anything about actual 4D SU(2) Wilson. Nothing here is an actual-Wilson mass-gap or Clay claim.

---

## 0. Verdict at a glance

1. **`PROVED` (Lean kernel, 15 audited theorems, no `sorry`/custom `axiom`/`native_decide`, imports only `Init`):**
   - **Sharp R9 boundary/interior threshold `/4`:** for the leading objective of report with `u₀=1+a`, `m=1-a`, the derivative numerator is `2K₁u₀(u₀+m) − n₀m²`; `sharp_threshold_iff` proves `2K₁(1+a)(2) − n₀(1−a)² ≤ 0 ↔ K₁ ≤ n₀(1−a)²/[4(1+a)]`. `sharp_boundary_dominates` proves that under `0 ≤ a < 1` and `K₁ ≤ K₁*(sharp)`, the numerator is `≤ 0` for every `m ≥ 1−a`, so the boundary dominates the interior. `sharp_eq_four_mul_old` proves the sharp threshold is exactly `4×` the public `/16` threshold. `old16_witness` (exact rational arithmetic) gives `n₀=2, a=0, K₁=1/4`: old `/16` condition fails (`1/4 > 1/8`), sharp condition holds (`1/4 ≤ 1/2`), derivative numerator `= −1`.
   - **report pair-certificate algebra:** `pair_identity` proves
     `c((1+y)/(c+x)+(1+x)/(c+y))−2 = [(x−y)²+(c−1)(c(x+y)+x²+y²)] / [(c+x)(c+y)]`;
     `pairNum_nonneg` proves the numerator is `≥0` for `c≥1, x,y≥0`;
     `pair_cert_reduced` gives `c((1+y)/(c+x)+(1+x)/(c+y)) ≥ 2`;
     `pow2R_ge_one_add` proves `2^n ≥ 1+n` over `Rat`; and
     `pair_exp_ge` proves `c(2^y/(c+x)+2^x/(c+y)) ≥ 2` for natural `c≥1, x,y≥0`. This kernel-checks the exact algebraic reduction at the heart of Lemma (PC) of report (Campaign C14) that repairs the product-Gaussian all-chaos coherence theorem `R_coh ≤ n'^3` (sharp `C=1`).
2. **`PROVED` exact independent rational verification (`checks.py`, 2214 PASS / 0 FAIL):** exact grid verification of threshold equivalence and boundary dominance; symbolic boundary-equality solve reproducing `/4`; pair identity and nonnegativity for `c=1..6, x,y=0..7`; exponential form; exact independent recomputation of report's six minimum pair margins `(ms→margin)`: `(1,1)→3/32`, `(1,2)→7/128`, `(2,2)→63/512`, `(1,1,1)→1/16`, `(1,2,2)→31/1536`, `(3,1,2)→21/2048`; sharpness ratios `(2^m−2)/(2^m−1)` for `m=1..14`; Lean source/log hygiene.
3. **`PROVED` CI/audit gate (`ci_gate.py`):** read-only public Lean manifest over all **101 files / 30,441 lines / 1,287,940 bytes** (hashes in `public_lean_manifest.json`); comment/string-aware scan confirms **0** code `admit`, custom `axiom` declarations, `native_decide`, `implemented_by`, `extern`, `unsafe`; exactly **3** code `sorry`s in **2** files (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`); 0 absolute-path/session leaks. It recompiles our Core/Audit under the pinned `leanprover/lean4:v4.37.0-rc2` toolchain, confirms all 15 declarations depend only on `[propext, Classical.choice, Quot.sound]` (no `sorryAx`), and reruns `checks.py` to 2214 PASS.
4. **`ERRATUM`/statement-fidelity flags for the integrator:**
   - **F1 (public Lean + report):** `public repository/lean/YM/W37_377/Core.lean` (`K1star`, `opt_threshold_iff`) and `working archive/report/REPORT.md` still print the lossy `/16` threshold; report and report establish the sharp `/4` threshold; report records `/16` lossy and `/4` sharp. Our new module proves the corrected `/4` threshold and boundary dominance while leaving the old theorem valid only as a weaker sufficient condition. Recommended public patch: add `YM/W38_383/Core.lean` or replace/supersede `K1star` in `W37_377/Core.lean` with the sharp theorem and explicit deprecation note; add the module to the formalization module map and lakefile target.
   - **F2:** `docs/FORMALIZATION.md` says source files avoid `sorry` while `ChallengeV02/YMChallengeV02.lean` and `report/Target.lean` contain the declared target `sorry`s (3 total in 2 files).
   - **F3:** `TARGET.md` still says "No Lean challenge exists yet" despite `lean/YM/ChallengeV02/YMChallengeV02.lean`.
   - **F4:** `research/README.md` report count is live-checked by `ci_gate.py` (currently clear/no stale "148 reports" text at this snapshot); keep as a CI gate rather than trusting static counts.
5. **Scope:** the sharp-threshold and pair-certificate theorems are exact rational algebra; the report product-Gaussian `R_coh ≤ n'^3` theorem still depends on its full Gram/capacity/sector setup (report proof), and actual 4D SU(2) Wilson coherence, Gram margins, M2/SDPI, mass gap and Clay remain **`OPEN`**.

---

## 1. Kernel-checked Lean module (`lean/YM/W38_383/Core.lean`)

Namespace `YM.W38_383`; imports only `Init`; no Mathlib; no external files copied. Key declarations:

| Declaration | Exact content |
|---|---|
| `sharpDerivNum n0 K1 u0 m` | `2*K1*u0*(u0+m) − n0*m^2`, numerator of `d/dm[−log(u0+m) − 2(K0+K1+K1 u0/m)/n0]` |
| `K1starSharp n0 a` | `n0*(1−a)^2 / (4*(1+a))` |
| `K1starOld n0 a` | `n0*(1−a)^2 / (16*(1+a))` (public W37_377 value, for comparison) |
| `sharp_threshold_iff` | `0<n0 → 0<1+a → sharpDerivNum n0 K1 (1+a) (1−a) ≤ 0 ↔ K1 ≤ K1starSharp n0 a` |
| `sharp_boundary_dominates` | `0<n0 → 0≤a → a<1 → K1 ≤ K1starSharp n0 a → 1−a ≤ m → sharpDerivNum n0 K1 (1+a) m ≤ 0` |
| `sharp_eq_four_mul_old` | `1+a ≠ 0 → K1starSharp n0 a = 4*K1starOld n0 a` |
| `old16_witness` | `¬(1/4 ≤ K1starOld 2 0) ∧ 1/4 ≤ K1starSharp 2 0 ∧ sharpDerivNum 2 (1/4) 1 1 = −1 ∧ K1starSharp 2 0 = 4*K1starOld 2 0` |
| `sharp_calibration` | `K1starSharp 2 0 = 1/2 ∧ K1starOld 2 0 = 1/8 ∧ sharpDerivNum 2 (1/2) 1 1 = 0 ∧ ...` |
| `pairNum c x y` | `(x−y)^2 + (c−1)*(c*(x+y)+x^2+y^2)` |
| `pair_identity` | `c+x≠0 → c+y≠0 → c*((1+y)/(c+x)+(1+x)/(c+y))−2 = pairNum c x y / ((c+x)*(c+y))` |
| `pairNum_nonneg` | `1≤c → 0≤x → 0≤y → 0 ≤ pairNum c x y` |
| `pair_cert_reduced` | reduced PC inequality `2 ≤ c*((1+y)/(c+x)+(1+x)/(c+y))` |
| `pow2R_ge_one_add` | `1 + (n:Rat) ≤ pow2R n` for all `n:Nat` |
| `pair_exp_ge` | `1≤c → 2 ≤ c*(pow2R y/(c+x)+pow2R x/(c+y))` for natural `c,x,y` |
| helpers | `rat_sq_nonneg`, `rat_div_pos`, `rat_div_nonneg`, `rat_le_div_iff`, `rat_pow_two` |

Proof outline of `sharp_boundary_dominates`: factor
`D(m) = D(1−a) + (m−(1−a))·(2K₁(1+a) − n₀(m+1−a))`.
`D(1−a) ≤ 0` by `sharp_threshold_iff`. For the bracket, `2K₁(1+a) ≤ n₀(1−a)²/2 ≤ 2n₀(1−a) ≤ n₀(m+1−a)` using `K₁ ≤ K1starSharp`, `0<1−a<1`, and `m ≥ 1−a`. Both factors have the right signs, hence `D(m) ≤ 0`.

Proof outline of `pair_cert_reduced`: `pair_identity` rewrites the left difference as `pairNum/((c+x)(c+y))`; the denominator is positive and `pairNum_nonneg` gives `≥0`. `pair_exp_ge` combines `pow2R_ge_one_add` with denominator monotonicity and `pair_cert_reduced`.

Compilation and audit (from the slot):
```sh
TOOL=$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$TOOL -o build/YM/W38_383/Core.olean lean/YM/W38_383/Core.lean
LEAN_PATH=build $TOOL lean/YM/W38_383/AxiomAudit.lean > axiom_audit.log
python3 checks.py
python3 ci_gate.py
```
Result: Core exit 0; AxiomAudit exit 0; 15 `#print axioms` lines, every one exactly `[propext, Classical.choice, Quot.sound]`, no `sorryAx`; `checks.py` 2214 PASS / 0 FAIL; `ci_gate.py` 14 HARD-PASS / 0 HARD-FAIL.

---

## 2. Exact rational certification (`checks.py`)

Pure Python 3 stdlib (`fractions.Fraction`), deterministic. Sections:
- **S1 sharp R9 threshold:** exact rational grid over `n0 ∈ {1,2,3,4,5,16,1/2}`, `a ∈ {0,1/4,1/3,1/2,3/4,9/10}`, `K1` around old/new thresholds; boundary equivalence, factor-4 identity, boundary dominance for `m≥1−a`, strict failure just above threshold (`2×K1star`), explicit witness, boundary-equality solve reproducing `K1starSharp`.
- **S2 report pair certificate:** identity and nonnegativity for all `c=1..6, x,y=0..7`; exponential form for the same grid; independent type enumeration over all nonempty supports `A` and sign assignments computes the minimum compatible-pair margin for `ms=(1,1),(1,2),(2,2),(1,1,1),(1,2,2),(3,1,2)` and reproduces report's recorded values `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048` exactly. Formula used: `P(A)=∏_{e∈A}2^{−m_e}`, `d_i=P(A)(1−P(A))`, `K_ij=P(A∪B)·1[σ=τ on A∩B]−P(A)P(B)`, `C_ij=∑_{e∈A∩B, signs agree}(d_i/|A|+d_j/|B|)`, margin `C_ij−2K_ij`.
- **S3 sharpness:** exact single-edge ratio `(2^m−2)/(2^m−1)` for `m=1..14`, all `<1`, `m=2` gives `2/3`.
- **S4 Lean hygiene:** comment-aware banned-token scan (0 hits), single `import Init`, 15 audit lines, allowed axioms only, all key names present.

---

## 3. Verification CI gate (`ci_gate.py`)

Read-only on `public repository`; writes only inside this slot (`public_lean_manifest.json`, `axiom_audit.log`, `checks.log`, `ci_gate.log`, `build/`).
- **H1** public Lean tree manifest: 101 `.lean` files, 30,441 lines, 1,287,940 bytes, SHA-256 per file; excludes `.lake`.
- **H2** comment/string-aware token scan: 0 code `admit`, `axiom` declaration, `native_decide`, `implemented_by`, `extern`, `unsafe`; exactly 3 code `sorry`s at `ChallengeV02/YMChallengeV02.lean:625` and `report/Target.lean:57,75`; no comment false positives.
- **H3** no absolute home paths or session IDs in public Lean sources.
- **H4** locates pinned Lean binary even without a default elan toolchain (`~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean`), recompiles `Core.lean`, runs `AxiomAudit.lean`, checks 15 standard-axiom declarations with no `sorryAx`.
- **H5** runs `checks.py`, requires exit 0 and `TOTAL PASS=2214 FAIL=0`.
- **Fidelity flags:** emits current presence/clear status for F1-F4 above, so public-doc errata do not silently regress; flags are separated from the hard static gate (so the integrator can triage intentionally declared target `sorry`s).

---

## 4. Red-team audit and consumer bridge

- **Hostile check of the erratum:** the old `/16` theorem in public `W37_377/Core.lean` is not false - it correctly characterizes the derivative of the older lossy objective `K(m)=K0+2K1+4(u0+m)K1/m`. The finding is that its `K1star` is *not* the sharp boundary threshold of the leading objective `K∞=K0+K1+K1u0/m` (report), and earlier working reports/report call `/16` lossy and `/4` sharp. Our module preserves this distinction by defining a separate `sharpDerivNum`/`K1starSharp`; `old16_witness` proves the old condition is not necessary, not that the old theorem is internally wrong. Consumer patch should mark old `K1star` as deprecated/lossy or replace it, not silently reinterpret it.
- **Independent replication:** the six report pair margins are recomputed from first definitions (not read from report tables) in `checks.py`, and match exactly; the algebra identity is verified on all 294 grid points `c=1..6, x,y=0..7` and proved symbolically in Lean.
- **Axiom / statement fidelity:** `AxiomAudit.lean` prints all 15 theorem types from the compiled olean, so the checked statements are the actual kernel declarations, not report prose; banned-token scan is comment/string-aware; no Mathlib or external project trust base.
- **Consumer chain:** downstream report Lean/CI consumers can import `YM.W38_383.Core` (or copy the standalone `Init`-only file into the public `lean/YM/W38_383/` tree) to obtain the corrected `/4` threshold and report PC algebra without Mathlib. The integrator can run `ci_gate.py` as a pre-commit verification gate; the public module map/lakefile should add `YM.W38_383` when published. No actual-Wilson side input is changed.

---

## 5. Credits and files

Internal read-only sources: report (`REPORT.md`, `lean/YM/W37_377/Core.lean`, public baseline `report/SDPIGram.lean` rational field lemmas copied as standard `Rat` helpers with attribution); report (sharp `/4` optimizer); report (route-map erratum); report (pair certificate and margins); report/440 (public Lean audit/CI context); report (independent chief-referee checks). External credits unchanged; no external code copied; Lean toolchain `leanprover/lean4:v4.37.0-rc2` from the public repo pin. All writes confined to `working archive/report/` plus the integrator private inbox via `release-process/submit_public.py --wave report --slot report`; `public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
