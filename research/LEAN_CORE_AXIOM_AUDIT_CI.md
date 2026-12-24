# report - Campaign C23 Bridge/Consumer 1: Kernel-checked report rational/combinatorial core, axiom audit, and statement-fidelity CI gate

**Slot:** report (Campaign C23, role B1 Bridge/Consumer 1) · **Date:** 2026-12-23
**Toolchain:** Lean `v4.37.0-rc2` (`leanprover/lean4:v4.37.0-rc2`, pinned by `lean/lean-toolchain`), pure Python 3 stdlib.

## 0. Verdict at a glance

1. **Standalone Lean production module (`PROVED`, 27 kernel-checked theorems).** `Core.lean` imports only `Init` (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`/`extern`/`opaque`). It kernel-checks three load-bearing report rational/combinatorial cores:
   - **Closed-link seam row-sum adjudication:** for every integer `n`, the exact 16-offset Hamming-scheme sum is
     `rowSum n = 64 n^3 - 216 n^2 + 248 n - 97`; values `(47,1535,7439,20831,44783)` at `n=2,4,6,8,10`; report's raw union `rawUnion n = (2n-1)^4 - (2n-4)^4` has exact excess
     `32(n-2)^3 + 48(n-2)^2 + 64(n-2) + 34`, hence **strictly overcounts for every `n >= 2`** (34 at `n=2`, 610 at `n=4`); correct `Rw n = 4n^3 - 18n^2 + 28n - 15` (65 at `n=4`) vs report printed typo `4n^3 - 6n^2 + 4n - 1` (175 at `n=4`); both `rowSum n <= 64 n^3` and `16 Rw n <= 64 n^3` for `n >= 1`.
   - **report sharp `/4` Gram-margin threshold vs W37_377 old `/16`:** `K1starSharp n0 a = 4 * K1starOld n0 a`; both boundary-threshold equivalences (`oldNum <= 0 ↔ K1 <= K1starOld`, `sharpNum <= 0 ↔ K1 <= K1starSharp` for `1+a>0`); exact derivative identity at `m=1-a, u=2`; and the concrete counterexample `(n0,K1,a)=(2,1/4,0)` where `oldNum=2>0` fails while `sharpNum=-1<0` holds (`K1starOld=1/8`, `K1starSharp=1/2`). Thus the old `/16` threshold is sufficient but **not exact** and is off by exactly 4.
   - **Inherited exact series rational arithmetic:** `(-4103867)/11415217766400 + 161/2717908992 = -3427667/11415217766400`; area-16 amplitude sum `15007/4096`; area-16 `C_log` numerator `7683584`; cost-16 chain `-16-512-13440-14784-637952-7683584-11520-10752 = -8372560`.
2. **Complete axiom audit (`PROVED`).** `AxiomAudit.lean` prints axioms for all 27 theorems. Every line is either **axiom-free** (9 theorems: decidable concrete identities and inequality-free values) or uses only `[propext, Classical.choice, Quot.sound]` (18 theorems). No `sorryAx`, no custom axiom, no `implemented_by`/`native_decide`.
3. **Independent certified gate (`PROVED` computation, 49 PASS / 0 FAIL).** `verify.py` → `checks.log` locates the pinned Lean binary, compiles `Core.lean` cleanly, compiles `AxiomAudit.lean` against the produced olean, statically bans `sorry/admit/axiom/native_decide/unsafe/implemented_by/extern/opaque`, independently recomputes every polynomial identity over `Z` and every rational identity over `Fraction`, and snapshots public-tree statement fidelity. Reproduce: `python3 working archive/report/verify.py` (exit 0; 49 PASS / 0 FAIL).
4. **Statement-fidelity findings (read-only; integrator patch required).**
   - Public `YM/W37_377/Core.lean` still states the superseded `/16` formula `n0(1-a)^2/(16(1+a))` (its AxiomAudit covers all 38 theorems, so a patch must update both files). `W38_387.Core.old_threshold_not_exact` is the kernel-checked counterexample against exactness of `/16`.
   - Public `docs/FORMALIZATION.md` states "The source files avoid `sorry`…" while the public tree contains exactly 3 code `sorry`s in 2 files (`ChallengeV02/YMChallengeV02.lean:625` declared target; `report/Target.lean:57,75`). Its module map omits `W37_377` (and will need `W38_387` after merge).
   - Public Lean tree snapshot: 101 `.lean` files, 35 top-level entries (33 directories + 2 root files), 3 code sorrys; after merging the two submitted files this becomes 103 files and 34 module directories. Sound public wording: "all modules avoid `sorry` except the declared target placeholders in `ChallengeV02` and `report/Target`."

## 1. Lean module - exact theorem inventory

`Core.lean` namespace `YM.W38_387` (27 theorems; file hash in `checks.log`):

| Group | Theorem names | Statement |
|---|---|---|
| Seam row sum | `rowSum_eq_poly`, `rowSum_eq_s`, `rowSum_eq_shift`, `rowSum_values`, `rowSum_le_64_cube` | `rowSum n = 64n^3-216n^2+248n-97 = 64(n-1)^3-24(n-1)^2+8(n-1)-1`; shifted `64m^3+168m^2+152m+47`; values; `<=64n^3` |
| Raw-union correction | `rawUnion_eq_poly`, `rawUnion_excess_eq`, `rawUnion_excess_values`, `rawUnion_gt_rowSum` | `rawUnion = 96n^3-360n^2+504n-255`; excess polynomial; strict `rowSum < rawUnion` for `n>=2` |
| `R_w` errata | `Rw_eq_poly`, `Rw_values`, `RwPrinted_4_eq_175`, `RwPrinted_ne_Rw_at_4`, `sixteen_Rw_le_64_cube` | correct polynomial and values; printed `Rw (4)=175 != 65`; `16Rw <= 64n^3` |
| Sharp `/4` threshold | `rat_sq_nonneg`, `sharp_eq_four_old`, `old_threshold_iff`, `sharp_threshold_iff`, `sharpNum_deriv_identity`, `sharp_threshold_four_times_old`, `old_threshold_not_exact` | factor-4 identity, both threshold iff's, derivative identity, old threshold weaker, certified counterexample |
| Exact series | `beta16_decomposition`, `area16_amplitude_sum`, `area16_clog_numerator`, `cost16_bulk_numerator`, `cost16_total_numerator`, `cost16_chain` | exact inherited earlier working reports rational/numerator identities |

Axiom audit: 9 axiom-free (`rowSum_values`, `rawUnion_excess_values`, `Rw_values`, `RwPrinted_4_eq_175`, `RwPrinted_ne_Rw_at_4`, `area16_clog_numerator`, `cost16_bulk_numerator`, `cost16_total_numerator`, `cost16_chain`); 18 use only `[propext, Classical.choice, Quot.sound]`. All 27 lines are in `checks.log` (`# --- #print axioms output ---`).

**Why `grind`/`decide` are safe here:** they generate ordinary kernel terms; `#print axioms` confirms no `Lean.ofReduceBool`/`native_decide`/`sorryAx` appears. No theorem is a statement about the actual 4D SU(2) Wilson measure.

## 2. Independent Python replication (`verify.py` → `checks.log`)

- **Polynomial algebra over `Z`:** independently expands `(n-1)`-substituted `N_h` formula and verifies `rowSum` coefficient vector `(64,-216,248,-97)`, `rawUnion` `(96,-360,504,-255)`, excess shifted `(32,48,64,34)` and expanded `(32,-144,256,-158)`, `Rw` `(4,-18,28,-15)`, values at `n=2,4,6,8,10`, excess `34,610`, `RwPrinted 4=175`, and bounds for `n=1..100`.
- **Rational algebra over `Fraction`:** factor-4 threshold grid, counterexample `(2,1/4,0)`, both threshold equivalences on a grid of `(n0,a,K1)`, boundary derivative identity, `beta^16`, area-16, cost-16 chain.
- **Lean gate:** pinned toolchain check; zero banned tokens in code (comment/string stripped); only `import Init`; theorem/audit coverage equality; clean compile stdout/stderr; every axiom line standard-only.
- **Public fidelity snapshot:** 101 Lean files, 3 code sorrys in 2 files with exact anchors, 35 top-level entries, `W37_377` 38/38 axiom-audit coverage, findings for stale docs and old `/16` anchor.
- **FAIL count: 0.** `checks.log` ends `# SUMMARY PASS=49 FAIL=0`.

## 3. Consumer bridges (mass-gap route / block-averaging route) and integrator actions

**mass-gap route consumer (seam/Gram/H2 local constants).** report/198/199/201 and report E360-02 established `T_full = 64n^3-216n^2+248n-97` and refuted report's raw union `2145` at `n=4`. `W38_387.Core` upgrades that algebraic adjudication to kernel-checked theorems and gives the exact strict-overcount proof for all `n>=2`; a mass-gap route consumer may cite `rawUnion_gt_rowSum` and `sixteen_Rw_le_64_cube` instead of re-running enumeration. Transfer constants: leading `64n^3` (not `96n^3`), exact excess `>=34`, `16Rw<=64n^3`. Conditional hypotheses `(Loc)`/boundary orthogonality for actual Wilson remain as in report/198/199 (not supplied here).

**block-averaging route consumer (Borel/exact series).** C09/report's `beta^16` and cost-16 `C_log` rational arithmetic is now kernel-checked (`beta16_decomposition`, `cost16_chain`), providing a proof-assistant-grade certificate for C24 interval/certified-computation consumers. No analytic Borel branch or legal-torus `H2` claim is added; actual `t=2` branch remains open as in report.

**C12/C10 consumer (optimized Gram margin).** report's sharp `/4` replaces W37_377's old `/16`; `W38_387.Core` proves the exact 4x relation and gives the explicit counterexample showing `/16` is not exact. Consumers should cite `K1starSharp` and never present `/16` as sharp.

**Concrete integrator patch (do not edit public repository from this slot):**
1. Merge `working archive/report/Core.lean` → `public repository/lean/YM/W38_387/Core.lean` and `AxiomAudit.lean` → `public repository/lean/YM/W38_387/AxiomAudit.lean` (submitted via `--lean`; imports resolve as `YM.W38_387.Core`).
2. Patch `public repository/lean/YM/W37_377/Core.lean` to mark `/16` formula superseded or replace it with `/4` using `K1starSharp`; update `AxiomAudit.lean` coverage count and `docs/FORMALIZATION.md` module map. Keep `W37_377` 38/38 audit coverage or record the new count.
3. Amend `docs/FORMALIZATION.md` line 27 and counts to state exactly the 3 declared target `sorry`s in `ChallengeV02`/`report/Target`; update README/ATTACK_MAP/RESULTS counts after merge (103 Lean files, 34 module directories if both submitted files land).
4. Wire `python3 working archive/report/verify.py` as a pre-submit CI gate; it exits 0 on the current snapshot and remains valid after the two files merge (file count check is `>=101`, old `/16` anchor becomes a printed info note if patched).

## 4. Labels and files

`PROVED` (Lean kernel-checked theorems and exact rational/polynomial computations; `COUNTEREXAMPLE` to exactness of W37_377 `/16` threshold and to report raw-union row-sum identification; public-doc statement-fidelity defects are `PROVED` textual findings, not new Wilson claims). No actual 4D SU(2) Wilson existence/mass-gap theorem is claimed; Clay remains `OPEN`.

**Public submission:** `python3 release-process/submit_public.py --wave report --slot report --title "Kernel-checked report seam/Gram/rational core, axiom audit, and statement-fidelity CI gate" --summary "27 Lean theorems (seam row-sum overcount, sharp /4 threshold counterexample, exact beta16/cost16 arithmetic), complete axiom audit, and 49-check independent CI gate" --theme block --src working archive/report/REPORT.md --dest research/report.md --lean working archive/report/Core.lean:lean/YM/W38_387/Core.lean --lean working archive/report/AxiomAudit.lean:lean/YM/W38_387/AxiomAudit.lean` (integrator owns review/commit/push; `public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
