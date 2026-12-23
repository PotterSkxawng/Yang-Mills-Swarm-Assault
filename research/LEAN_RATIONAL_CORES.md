# report REPORT: Lean formalization - rational cores, axiom audits, statement fidelity

**Slot:** report (Reserve 13: Lean formalization) · **Wave:** report
**Status:** FINAL (updated after compile/checks; see logs)
**Labels:** `PROVED` (finite/algebraic or machine-checked in Lean core as stated), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No claim below is a proof of the 4D SU(2) Wilson mass gap; Clay problem remains `OPEN`.

---

## 0. Bottom line

1. **Two new self-contained Lean 4 rational cores are delivered, machine-checked, and axiom-audited** (`import Init` only; Lean `v4.37.0-rc2`, no Mathlib; no `sorry`, `admit`, `axiom`, or `native_decide`; every `#print axioms` reports exactly `[propext, Classical.choice, Quot.sound]`):
   - **`W37_430_Erratum286.lean`** - `PROVED` finite/algebraic core for the report margin-scale optimization: exact boundary-regime constant `K(K0,K1,2,1-a) = K0 + 2 K1 + 8 K1/(1-a)`, the referee erratum (report §2) that the printed report §0(3)/eq. (3.8) expression is short by exactly `4 K1` (at `a=0`: true `K0+10K1`, printed `K0+6K1`), exact boundary/interior threshold `K1* = n0(1-a)^2/(16(1+a))`, exact first-order optimality identity, and the rational bracket `19/4 < m* < 5` at the table point `(n0,a,K1)=(2,0,1)`.
   - **`W37_430_StrictGap.lean`** - `PROVED` finite-rational certificate for the repaired report §4 / `H2_CROSS_BOUND` §2 strict-gap example: explicit 2x2 blocks and exact rational eigenvalue/Rayleigh brackets `alpha in [alpha_lo, alpha_hi]`, `beta in [beta_lo, beta_hi]`, `delta^2 in [delta2_lo, delta2_hi]`, exact proof `C_B^min(2) < 2` via positive definiteness of `2 Sa - Bc`, valid lower bound `2 < beta_lo + delta2_lo/(2-alpha_lo)`, and the exact `COUNTEREXAMPLE`/erratum inequality showing the old earlier working reports "claimed lower bound" `412794956616986/199636223159659` lies strictly above the certified true upper bound (so it is not a lower bound).
2. **Independent pure-stdlib exact checks** (`cert_extract.py`, `checks.py`, `cert_data.json`, `checks.log`) re-derive all matrix inverses, Schur blocks, LDL pivots, Rayleigh/generalized quotients, interval constants and the report algebra with exact `fractions.Fraction`; see `checks.log` for the PASS/FAIL count.
3. **Statement-fidelity / axiom audit of existing Lean tree**: see §4 for the fresh static scan and the compile replay of the newest self-contained module `lean/YM/report/SDPIGram.lean`; the newest Mathlib-dependent modules (an earlier working report, an earlier working report, an earlier working report) cannot be replayed in this workspace because the shared Mathlib olean cache is absent (pre-existing environment loss documented by their authors), so their status remains `PROVED-CONDITIONAL` on static inspection only.
4. **No actual 4D SU(2) Wilson theorem is proved or refuted here.** The Lean cores are rational/algebraic certificates for conditional consumer-chain algebra and finite obstructions; all actual-Wilson inputs (`alpha`-margin, `beta_0`/`kappa`, intermediate laws, mass-gap route/II steps) remain `OPEN`.

---

## 1. Deliverable L1 - report boundary algebra and erratum (`PROVED` in Lean)

**File:** `the working archive`
**Compile log:** `the working archive` (exit 0; 6 declarations, each `#print axioms` = `[propext, Classical.choice, Quot.sound]`; no errors).

Source: report §3 eq. (3.1): with `u = 1 + a + m`, `K(m) = K0 + 2 K1 + 4 u K1 / m`; report §2 referee erratum: eq. (3.8) / §0(3) print `K0 + 2 K1 + 4 K1 (1+a)/(1-a)` and `K0+6K1` at `a=0`, but at the boundary optimum `u=2` (`m=1-a`) the exact value is `K0 + 2 K1 + 8 K1/(1-a)` and `K0+10K1` at `a=0`.

Lean declarations (all `PROVED`, no extra axioms):
- `Kexcess K0 K1 u m = K0 + 2*K1 + 4*u*K1/m`.
- `boundary_K_exact : Kexcess K0 K1 2 (1-a) = K0 + 2*K1 + 8*K1/(1-a)`.
- `boundary_K_erratum : Kexcess K0 K1 2 (1-a) = (K0 + 2*K1 + 4*K1*(1+a)/(1-a)) + 4*K1`.
- `boundary_K_at_zero : Kexcess K0 K1 2 1 = K0 + 10*K1`.
- `printed_formula_at_zero : K0 + 2*K1 + 4*K1*(1+0)/(1-0) = K0 + 6*K1`.
- `boundary_threshold_iff : (1-a)^2 = (8*(1+a)*K1/n0)*((1-a)+(1+a)) <-> K1 = n0*(1-a)^2/(16*(1+a))` (for `n0 != 0`, `1+a != 0`).
- `optimality_derivative_zero : m^2 = (8*u0*K1/n0)*(m+u0) -> 8*u0*K1*(u0+m) - n0*m^2 = 0`.
- `mstar_table_bracket`: at `(n0,a,K1)=(2,0,1)`, `f(m)=m^2-4m-4` satisfies `f(19/4) = -7/16 < 0` and `f(5) = 1 > 0`, certifying `19/4 < m* < 5` for the positive root `m* = 2+2*sqrt(2) ≈ 4.828427` (rational arithmetic only).

**Impact:** resolves the report printed formula inconsistency flagged by report §2 with a machine-checked correction; does not change the report `PROVED` optimization threshold `K1*` or any conditional Wilson status (`OPEN`).

---

## 2. Deliverable L2 - report 4x4 strict-gap rational certificate (`PROVED` in Lean)

**File:** `the working archive`
**Compile log:** `the working archive` (exit 0; 11 declarations, each `#print axioms` = `[propext, Classical.choice, Quot.sound]`; no errors).

Source: `research/H2_CROSS_BOUND.md` §2 eq. (2.1), repaired by report (`table_4x4_intervals.csv`, `exact_certificates.py` §D). The 4x4 rational `T` and 2x2 `Bc = diag(3/5,7/10)` define blocks `A,C,D`, `S_0 = A - C D^{-1} C^T`, `G = D^{-1} C^T S_0^{-1} Bc S_0^{-1} C D^{-1}`, `S_a` at `a=1/2`. Exact rational matrix identities are verified in `checks.py` §A and `cert_extract.py`.

Lean formalization (`import Init`, pure `Rat`; elementary 2x2 positive-definiteness and Rayleigh-Sylvester reductions are proved in `q2_pos`, `ray_lt_of_pd2`, `gen_ray_lt_of_pd2`):
- Explicit matrices: `alpha_block = [[632880/421219, 60360/421219],[60360/421219, 628720/421219]]`, `S0`, `Bc`, `G`, `Sa` entries as in `cert_data.json`.
- Exact constants: `alphaLo`, `alphaHi`, `betaLo`, `betaHi`, `delta2Lo`, `delta2Hi`, `cbLo`, `cbHi`, `W34claim`.
- `alpha_lower_witness` / `alpha_upper`: Rayleigh quotient at `(1, 860143/890294)` exceeds `alphaLo`, and `alphaHi*I - alpha_block` is positive definite, so every nonzero Rayleigh quotient of `alpha_block` is `< alphaHi` (exact bracket `alpha in [1.640941713623..., 1.640941713624...]`).
- `beta_lower_witness` / `beta_upper`: generalized quotient at `(-153692/421219, 49248/145871)` exceeds `betaLo`; `betaHi*S0 - Bc` is positive definite, so `v^T Bc v < betaHi * v^T S0 v` for all nonzero `v`.
- `delta2_lower_witness` / `delta2_upper`: Rayleigh quotient at `(1, -164168/270191)` exceeds `delta2Lo`; `delta2Hi*I - G` is positive definite.
- `Sa_pd`, `twoSa_minus_Bc_pd`, `CB2_lt_two`: `2 Sa - Bc` and `Sa` are positive definite, so the exact `C_B^min(2)` satisfies `v^T Bc v < 2 v^T Sa v` for all nonzero `v` (certifying `C_B^min(2) < 2`).
- `strict_gap_certificate`: `(2 : Rat) < betaLo + delta2Lo/(2-alphaLo)` **and** `betaHi + delta2Hi/(2-alphaHi) < W34claim` **and** `2 < W34claim`.
  - Valid lower bound: `betaLo + delta2Lo/(2-alphaLo)` ≈ `2.064206250730` (`> 2`).
  - Certified true upper bound: ≈ `2.064206250734`.
  - Old earlier working reports printed "lower bound" `412794956616986/199636223159659` ≈ `2.067735754983` lies strictly above the true upper bound - machine-checked `COUNTEREXAMPLE` to the old direction of the inequality (using `alpha <= alpha_max` inside the increasing `1/(2-alpha)`); the repaired bound preserves the strict-gap conclusion `C_B^min(2) < 2 < beta + delta^2/(2-alpha)`.

**Scope / fidelity caveat:** the Lean file certifies the exact rational finite-dimensional 2x2 blocks and interval inequalities extracted from the 4x4 example; the exact 4x4 `T` positivity and block identities are checked in `cert_extract.py`/`checks.py` (exact `Fraction` LDL, inverses, Schur identities), not encoded as a general 4x4 spectral theory in Lean. Both parts are exact rational arithmetic; no floating point enters any certificate. The 4x4 example is an abstract rational block counterexample to exactness of scalar Gram in `dim H_perp >= 2`; it is **not** an actual 4D SU(2) Wilson counterexample, and actual-Wilson `delta^2 = O(m/n)` remains `OPEN`.

---

## 3. Exact checks and reproducibility

Files: `cert_extract.py` (exact `Fraction` certificate extractor, writes `cert_data.json` and `cert_extract.log`), `entries_extract.py`/`entries.log` (explicit block entries), `checks.py` (independent exact checks; writes `checks.log`).

Command (from this slot): `python3 checks.py` (pure Python stdlib only: `fractions`, `re`, `json`, `os`, `random` seeded; no third-party packages).
- `checks.log`: **47 PASS / 0 FAIL** (exact `Fraction` arithmetic; output mirrored in `checks_stdout.log`).
- Includes exact matrix identities (`alpha_block = (D - C^T A^{-1} C)^{-1}`, `S0`, `G`, `Sa` entries), exact LDL positivity of `T`, `I-T`, `Bc`, `I-Bc`, `S0`, `G`, `Sa`, `2Sa-Bc`, exact witness Rayleigh/generalized inequalities, exact strict-gap chain, 50-sample exact rational checks of report boundary/threshold/optimality identities, and Lean source/axiom-log hygiene checks.

**Compile commands used** (direct toolchain binary, avoiding the missing Mathlib cache; no `lake build/update/clean` run, no shared files modified):
```
[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean the working archive
[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean the working archive
```
Both exit 0 (see logs).

---

## 4. Statement-fidelity and axiom audit of the existing Lean tree

**Method:** fresh static scan of `lean/YM/**/*.lean` plus targeted report Lean slots (`lean_audit_fast.py` → `lean_audit.json`, `lean_audit.log`; fast read-only scan `lean_audit_ym.py` → `lean_audit_ym.log`), independent compile replay and full `#print axioms` audit of the newest self-contained pure-core modules (`compile_replay.sh` → `replay_compile.log`; `gen_axiom_audit.py` → `AuditW36Pure.lean` → `AuditW36Pure.log`).

### 4.1 Independent replay/axiom audit of the new pure-core corpus (`PROVED` finite, standard axioms)

Sources read-only from the report sandbox copy of the new canonical pure-core modules; all `.olean` outputs and logs written strictly in this slot (`the working archive`):
- `YM/report/SDPIGram.lean` (63 theorems/lemmas), `YM/report/FluxSplit.lean` (37), `YM/report/PinnedCore.lean` (10), `YM/report/Counterexamples.lean` (22), `YM/report/SDPIGramUpgrades.lean` (55), `YM/W36Cavalry.lean` (92 theorems + 12 defs).
- **Compile replay (`compile_replay.sh`, `replay_compile.log`):** all six modules compiled from source in this slot with the pinned toolchain and outputs written only under `the working archive`: `EXIT:0` for an earlier working report, `W36B_FluxSplit`, `W36B_PinnedCore`, `W36C_Counterexamples`, `W36Cavalry`, an earlier working report then `ALL_DONE`. The only diagnostics are unused-variable warnings in report (non-load-bearing).
- **Full axiom audit (`AuditW36Pure.lean`, `AuditW36Pure_independent.log`, EXIT 0, 0 errors):** 279 theorem/lemma declarations audited: **256** report exactly `[propext, Classical.choice, Quot.sound]`, **23** report no axioms at all (the raw-integer/rational `decide` certificates in `report/Counterexamples.lean`); **0** `sorryAx`, **0** `Lean.ofReduceBool`, **0** nonstandard axioms. (`AuditW36Pure.log` from the report olean path gives the identical counts.)
- **Declaration-count reconciliation (resolves report pending item):** `W36Cavalry.lean` has exactly **104** top-level declarations = **92 theorems** + **12 defs**. Thus `CAVALRY_LEAN.md`'s "104 Lean 4 core declarations" and `RESULTS.md`'s "92 exact rational identities" are both correct counts of different objects, not a mismatch. `YM/report/AxiomAudit.lean`'s bare sibling imports (`import FluxSplit`, `import PinnedCore`) are unnecessary for the audit: canonical imports `import YM.report.FluxSplit`, `import YM.report.PinnedCore` work and are used in our `AuditW36Pure.lean`.
- **Statement-fidelity caveat (from report + our read):** `report/PinnedCore` is an abstract rational quantifier core over `Nat → Nat → Nat → Rat`/abstract predicates; `BPrimeAlong`/`Decay16`/`MAC` are not tied to Wilson measures, and `Decay16` only encodes the ratio-16 endpoint (`u^8/64`), not the full v4 consequence. Statement label remains `PROVED` for the finite algebra, `PROVED-CONDITIONAL` for any Wilson consumer.

### 4.2 Static scan of `lean/YM` and prior fidelity findings

- `lean_audit_ym.py` scanned 90 `lean/YM/**/*.lean` files (+ our 2 slot files): code-level `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`implemented_by` hits occur only in:
  - `lean/YM/report/Target.lean` lines 57, 75 (`sorry`, known placeholders; `LEAN_FIDELITY_AUDIT` M-1);
  - `lean/YM/ChallengeV02/YMChallengeV02.lean` line 625 (`sorry`, challenge template).
  No code-level `axiom` declaration or `native_decide` occurs anywhere in `lean/YM` under this scan.
- Only 3 files in the audited set are `import Init` self-contained: `lean/YM/report/SDPIGram.lean`, `the working archive`, `the working archive`. All other `lean/YM` modules import Mathlib (or other Mathlib-dependent modules), whose shared olean cache (`lean/.lake/packages/mathlib/.lake/build`) is absent; hence an earlier working report, an earlier working report, an earlier working report remain statically audited only, as their authors already documented.
- The broader report scan (`lean_audit.log`, 18,936 `.lean` files across report slots) finds code-level `sorry`/`axiom` only in raw external fetch/control trees (e.g. report an external public claim challenge/controls, report work, report external audit copies) and none in the campaign's new pure-core modules beyond the known placeholders above; raw fetched external files are treated as data, not campaign artifacts.
- Prior established audit (`research/LEAN_FIDELITY_AUDIT.md`, report-D) found no kernel unsoundness in older earlier working reports/earlier working reports/earlier working reports/report modules, but high-severity statement-fidelity defects: report `HasLimitBridge` trivially inhabited; report `DeltaPerp` `sSup` unbounded-set bug making `Theorem_10_18_statement` false as stated; report `Target.lean` placeholders missing `hω`/`O` and containing 2 `sorry`s; report `CompactSimpleGroup` admits U(1)/finite groups; report "unconditional shooting" only conditional on bracket/tube-family data. These remain applicable caveats for any public citation.

---

## 5. Public submission and credits

- Public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme block` to the private integrator inbox only; never edited `the public repository` directly.
- **Submission (final):** private inbox submission for `--wave report --slot report --theme block` (report destination `research/LEAN_RATIONAL_CORES.md`; Lean destinations `lean/YM/W37R430/Erratum286.lean`, `lean/YM/W37R430/StrictGap.lean`; timestamped entry `W37__W37-430__20261223T...Z__lean-rational-cores-4x4-strict-gap-certificate-and-w36-286-e`; an earlier same-title copy is superseded by the latest timestamp). Omit the Lean files if the integrator prefers report-only; both are `import Init`, public-safe, contain no personal paths, and sanitize cleanly by the documented Lean comment sanitizer. Permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.
- External credits relevant (as in report README/HANDOFF; not copied into Lean): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite only, unlicensed); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); rStation (unrefereed AI preprints); Yi Yu Zenodo 25530047; Misumi 2612.00849; Shen 2611.39042; Piazza-Shen 2610.35286; Nissim 2510.22788. Our Lean files are newly written in-slot from the campaign's rational arithmetic; no unlicensed files copied.

---

## 6. OPEN / blockers / re-checks

- **OPEN (actual 4D SU(2) Wilson):** all mass-gap inputs (mass-gap route `E`/FVC/pinned box; mass-gap routeI `(H2)_diag`, `(BL)`, `kappa=O(1/n)`, `delta^2=O(m/n)` for intermediate laws). Nothing here closes or refutes them.
- **Environment blocker (non-report):** shared `lean/.lake/packages/mathlib/.lake/build` is absent, so Mathlib-dependent modules (an earlier working report, an earlier working report, an earlier working report, report Mathlib cores) cannot be replayed; source hygiene is checked statically only. If the cache is restored, re-run `lake env lean` + `#print axioms` on earlier working reports/report.
- **Lean certificate scope:** L2 formalizes the 2x2 reduced blocks/interval inequalities; a full 4x4 `T` proof in Lean would require adding finite-dimensional matrix/spectral infrastructure (currently checked exactly in `checks.py`). This is a scope boundary, not a mathematical gap in the finite certificate.
- **Re-check when report..382 land:** compare their Lean cores for duplication/conflicts with L1/L2 and update public REFS/dossier; report's planned rational Gram-margin core may overlap report/SDPIGram and our strict-gap certificate - integrator should deduplicate by theorem names and keep strongest statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
