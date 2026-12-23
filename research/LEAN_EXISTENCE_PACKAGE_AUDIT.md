# report REPORT - Existence-side theorem package, rational tower bridge, and Lean verification protocol (Opening 39, E2 Exploit-Bridge)

**Slot:** report (Opening 39 E2 Exploit-Bridge) · **Wave:** report · **Snapshot:** 2026-12-23
**Scope:** rational SDPI/transfer Lean cores, statement fidelity vs WP0 checklist, axiom/sorry audit protocol, consumer-DAG formalization, verified report integration, external Lean replay plan and credit ledger.
**Labels:** `PROVED` = kernel-checked finite/rational theorem or exact finite check under displayed hypotheses; `PROVED-CONDITIONAL` = conditional on explicitly named analytic inputs; `CLAIMED` = external author assertion, not replayed here; `OPEN` = not proved. No claim below proves 4D SU(2)/SU(N) Wilson existence or a mass gap.

---

## 0. Verdict

1. **No Clay / actual-4D-Wilson breakthrough in this slot.** The verified report external survey confirms no external 4D weak-coupling estimate closes `E`, `(H1)`, `(H2)`, or `P`; all remain `OPEN` (report `REPORT.md`, raw snapshot).
2. **New kernel-checked rational bridge (`PROVED`, `the working archive`, proposed destination `lean/YM/report/TowerBudget.lean`).** An Init-only Lean 4 module proves:
   - the rational telescoping tower product bound `∏_{j<k}(1+a_j) ≤ 1/(1-Σ_{j<k}a_j)` for nonnegative excesses with sum `<1`, plus its geometric corollary;
   - the exact rational margin boundary threshold `K_1^* = n0(1-a)^2/[16(1+a)]`, monotonicity of the Gram budget `K(m)`, the boundary slope inequality for `K_1≤K_1^*`, `m≥1-a`, and exact boundary slope equality `1/2`.
   This formalizes deterministic pieces of the mass-gap routeI consumer chain (SDPI/Gram per-step `C_B` budget → summable tower product → downstream BP/gap constants) and the boundary regime of the report margin-scale optimization. It does **not** prove any analytic Wilson input.
3. **Audit package.** `checks.py` runs **339 PASS / 0 FAIL**: exact `Fraction` re-derivation of the rational theorems, a frozen-hash scan of 98 public Lean files in 31 groups (code-level forbidden-token audit, import-DAG acyclicity, `#print axioms` name resolution), consumer-DAG acyclicity/import validation, WP0 statement-fidelity table, credit ledger, and exact cross-checks of the report raw snapshot. `W37Core.lean` compiles with exit 0 and reports only `[propext, Classical.choice, Quot.sound]`.
4. **Statement fidelity remains OPEN.** Against the 8-question WP0 checklist: 1 item `NOT-MET`, 6 `PARTIAL`, 1 `OPEN`, overall `OPEN` (`wp0_fidelity.json`). Public `report/Target` is not the exact §3.5 theorem (audit M-1); `HasLimitBridge` is trivially inhabited (H-1); `DeltaPerp` placeholder is false at the unbounded endpoint (H-2); `CompactSimpleGroup` admits U(1)/finite groups (M-3).
5. **External Lean replay is planned and credited, not performed.** qed3-mass-gap (396 Lean files, Apache-2.0), balaban-lean (Apache-2.0), bharathsrivats area-law Lean (Apache-2.0), ColinBundschu (Apache-2.0), humanise PR #339 (CC-BY-4.0) remain `CLAIMED` sources from the report snapshot; no external file was copied and no unlicensed (Alpöge-Sussman) file was used.

---

## 1. Transferable lemma, exact implication, constant budget

### 1.1 Rational tower product lemma (`PROVED` in Lean)

Let `a : ℕ → ℚ` with `a_j ≥ 0`, and let
`S_k = Σ_{j<k} a_j`, `P_k = ∏_{j<k}(1+a_j)`.

- **Telescoping identity/bound** (`rprod_mul_one_sub_le_one`): `P_k · (1 - S_k) ≤ 1` for all `k`.
  Proof: induction; `(1+a_k)(1-S_{k+1}) = (1-S_k) - a_k S_{k+1} ≤ 1-S_k`.
- **Product bound** (`rprod_le_inv`): if `S_k < 1`, then
  \[
  \prod_{j<k}(1+a_j) \le \frac{1}{1-\sum_{j<k}a_j}.
  \]
- **Geometric corollary** (`geom_sum_mul`, `geom_sum_le`, `geom_prod_bound`): for `0≤x`, `0≤r<1`, `x/(1-r)<1`,
  \[
  \sum_{j<k} x r^j \le \frac{x}{1-r},\qquad
  \prod_{j<k}(1+x r^j) \le \frac{1}{1-x/(1-r)} \quad(\forall k).
  \]
  This is a pure-rational analogue of the exponential dyadic tower bound (`report/H2Avg.lean`, `dyadic_tail_prod_bound_linear`); it is complementary: applicable when total excess is `<1`, with no real-exponential import.

**Exact consumer implication (deterministic, `PROVED` algebra).** If a block tower satisfies per-step rational bounds `C_{B,j} ≤ 1+a_j` with `a_j≥0`, then `∏_{j<k} C_{B,j} ≤ 1/(1-Σ_{j<k}a_j)` whenever `Σa_j<1`. In particular, feeding the scalar Gram closure `conditional_H2_constants` of `report/SDPIGramUpgrades.lean` (`C_B = 1+(K1+K2)/n`) gives `a_j=(K1+K2)/n_j`; along a geometric/dyadic tower this satisfies the hypothesis once `(K1+K2) n_0^{-p}/(1-2^{-p}) < 1`, yielding an explicit rational `Γ_∞` independent of depth `k`. This feeds the downstream conditional consumer (Cor. 102 BP/gap constants: `ϖ = min(1/2,1/C_A)/Γ`, gap `m = ϖ/(16e²ℓ)`), **conditional** on the unproved analytic inputs `C_{A,j}, K_1, K_2, m, p` for actual Wilson/intermediate laws (`OPEN`).

### 1.2 Exact margin-scale budget (`PROVED` in Lean)

With `budgetK K0 K1 u m = K0 + 2K1 + 4uK1/m` and `u=1+a+m` (SDPI Gram closure Prop. 3):

- `budgetK_eq`: `K(m) = K0 + 6K1 + 4K1(1+a)/m`; `budgetK_antitone`: `K` decreases with `m` for `K1≥0`.
- `k1Star n0 a = n0(1-a)^2/[16(1+a)]`; `margin_poly_nonneg`: for `0≤a<1`, `m≥1-a`, `(1-a)^2(1+a+m) ≤ 2m²`.
- `budget_slope_nonpos_of_K1_le_star`: if `K1 ≤ K1^*` and `m ≥ 1-a`, then
  \[
  \frac{8K_1(1+a)}{n_0 m^2} \le \frac{1}{1+a+m},
  \]
  i.e. the derivative of `log((1/(1+a+m)) exp(-2K(m)/n0))` is nonpositive for `m≥1-a`.
- `k1Star_slope_eq`: at `m=1-a`, `K1=K1^*`, the left side equals `1/2` exactly. At `n0=2,a=0`: `K1^*=1/8` (verified in Lean via the general theorem and in Python).

This is the boundary regime of report Theorem 2 in exact rational arithmetic; it moves the margin/scale optimization inside the mass-gap routeI consumer chain without any hidden real analysis. The interior root `m^*` and all actual Wilson estimates (`(M1)-(M3)`, `(T*)`, `BP_loc`) remain `OPEN`.

### 1.3 What downstream target this moves

- **Moves:** the **deterministic arithmetic bridge** from rational SDPI/Gram constants (`report.SDPIGram`, `report.SDPIGramUpgrades`) to tower-product/gap budgets (`report.Main`, `report.H2Avg`, Cor. 102 shape), and the exact **margin boundary threshold** for `K1` at `u=2`.
- **Does not move:** actual 4D SU(2)/SU(N) Wilson analytic estimates `E`, `(H1)`, `(H2)`, `P`, FVC spectral inputs, or the Clay statement. No cross-wall implication is claimed.

---

## 2. Integrated verified report findings and exact raw checks

All raw evidence is the frozen report snapshot in `the working archive` (survey snapshot 2026-12-23 04:20Z); this slot downloaded nothing. `checks.py` §4 re-reads raw JSON/README and verifies:

| Item | Exact check result | Status / use |
|---|---|---|
| an external public claim October package `yang-mills-group/YM` at `319ecd5274241200b27bb5b143a59133fd670ea6` | tree pin matches; submission 9,508 blobs / 9,477 `.lean`; repo Apache-2.0; README says no uniqueness/no mass gap | `VERIFIED` metadata; existence/statement architecture only |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` | 12,591 `.lean` files; license `None`; pushed 2026-11-21T01:22:29Z | cite only; no files copied; existence comparison only |
| Shoal `shoal/yang-mills-mass-gap` map | 38/45 closed; construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3; issues #8 (V-2), #11 (V-5) | verification protocol and statement-table template, not a proof |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` | tree 396 `.lean`; repo Apache-2.0; pushed 2026-12-22T23:23:48Z; README states 396 files/~194,300 lines, no `sorry`, axioms `propext/Classical.choice/Quot.sound`; explicitly scalar QED3, subsequential, not 4D pure YM | `CLAIMED` external; replay queued, not replayed here |
| Scott Armstrong `balaban-lean` | repo Apache-2.0 | reusable RG dependency; replay/reuse plan only |
| `hairer/humanise-yang-mills` PR #339 | merged; contains `jointExistence_of_freeField` / generalized free field | free-field control for WP0 statement fidelity; not gap |
| `bharathsrivats/fisher-lorentz-formalization`, `ColinBundschu/mass-gap`, arhancanli, rStation, Yi Yu, da Silva et al. | report survey entries; licenses recorded in `credit_ledger.json` | leads/replay candidates only; no weak-coupling 4D input |

No external item changes `E/H1/H2/P`; the report bottom line (no new external weak-coupling estimate) is adopted.

---

## 3. Statement fidelity vs WP0 checklist

`wp0_fidelity.json` records all 8 questions from `TARGET.md §4`; overall gate **`OPEN`**:

| # | WP0 question (short) | Status | Key evidence |
|---:|---|---|---|
| 1 | `CompactSimpleGroup` matches standard notion | `NOT-MET` | `LEAN_FIDELITY_AUDIT` M-3: report class admits U(1)/finite groups; ChallengeV02 interface not a completed audited challenge |
| 2 | Wightman/OS-strength axioms (not black box) | `PARTIAL` | explicit OS/semigroup structures in earlier working reports/earlier working reports; report/Target weakened surrogate (M-1); no completed WP0 challenge |
| 3 | Gauge-invariant local polynomial field correspondence | `PARTIAL` | ChallengeV02 classical label model; one code-level `sorry` target, no solution |
| 4 | Asymptotic freedom / OPE / stress tensor | `OPEN` | no public Lean theorem; informal external packages not independently audited here |
| 5 | Mass gap spectral statement + clustering consequence | `PARTIAL` | abstract spectral/clustering cores under explicit hypotheses; analytic Wilson inputs OPEN; placeholder `sorry` |
| 6 | Non-triviality (not generalized free field) | `PARTIAL` | humanise PR #339 free-field control shows public statement is not YM-specific; Wilson nontriviality unproved |
| 7 | Quantifiers on G, a→0, volume, Δ | `PARTIAL` | M-1: report/Target omits `StateZ4`/`IsTorusLimitAlong`/`hω` tying `ContinuumLimitData` to finite-torus Wilson measures; no all-G theorem |
| 8 | Independent provenance/fidelity for non-Mathlib definitions | `PARTIAL` | `LEAN_FIDELITY_AUDIT`: H-1 `HasLimitBridge` trivially inhabited; H-2 `DeltaPerp` false placeholder at unbounded endpoint; M-1/M-3; audit does not certify WP0 closure |

Additional audit caveats carried forward: M-2 `shooting_from_oneStepH4` still needs bracket/far-start/orbit-family hypotheses; L-1 `HasMassGapWitness` omits `v∈Ω⊥`; L-2 `NativeDecayTest` drops `t_j≤b_{N_j,P}`; L-4 `PSTS` allows `r₁=1` and only degenerate witness is explicit. None falsifies a proved theorem; all restrict citation scope.

---

## 4. Axiom/sorry audit protocol and results

### 4.1 Protocol (Shoal-style, reproducible)

1. **Frozen tree:** snapshot hashes of every `.lean` file (`lean_audit.json`: SHA-256, bytes, lines, imports, declaration counts).
2. **Lexical hygiene on code only:** strip nested block comments `/- … -/`, line comments `--`, and string literals before scanning for `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`. This separates doc-comment occurrences (many “No `sorry`” notes) from real code tokens.
3. **Import graph:** resolve `YM.*` and local relative imports; check no unresolved local imports; Kahn topological check for cycles.
4. **Axiom declarations:** collect `#print axioms` targets; verify names resolve in the source module group; run Lean `#print axioms` for Init-only modules (`W37Core.lean` log).
5. **Build/replay separation (Shoal #8/#11 lesson):** distinguish challenge statement, build, and replay; never infer a proof from a green metadata check; require independent kernel/comparator replay (`con-leche`/`nanoda`/`lean4lean` available in toolchain) for any claimed external or full Mathlib build. This slot did **not** rebuild Mathlib-dependent public modules; prior logs and `LEAN_FIDELITY_AUDIT` are cited as prior evidence, and full public rebuild remains `OPEN`.

### 4.2 Results (339 PASS / 0 FAIL in `checks.log`)

- 98 public Lean files, 31 module groups; 163 resolved local import edges; import graph acyclic (`seen=98/98`).
- Code-level `sorry` occurs only in `YM/report/Target.lean` (2, isolated §3.5 placeholders) and `YM/ChallengeV02/YMChallengeV02.lean` (1 final target); zero code-level `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`.
- `YM/report/AxiomAudit.lean` has 28 `#print axioms` commands; all 28 names resolve in `FluxSplit.lean`/`PinnedCore.lean`.
- `W37Core.lean`: imports only `Init`; `lean` compile exit 0 (`lean_compile.log`); `#print axioms` on all 10 exported declarations reports only `[propext, Classical.choice, Quot.sound]`.
- Exact Python `Fraction` checks re-derive rational bounds on representative/exhaustive grids, margin boundary identity/threshold, antitone `budgetK`, and numerical boundary dominance illustration (labeled `NUMERICAL` in script).

---

## 5. Consumer DAG (`consumer_dag.json`)

22 labeled nodes, 20 directed edges; acyclic (`seen=22/22`); all node files exist; three declared `import` edges match actual source imports (`report.SDPIGram → report.SDPIGramUpgrades`, `report.FluxSplit → report.AxiomAudit`, `report.PinnedCore → report.AxiomAudit`).

Key consumer structure:
- **Rational SDPI/Gram cores:** `LEAN.report.SDPIGram` (`PROVED`) → `LEAN.report.SDPIGramUpgrades` (`PROVED`, imports report) → `LEAN.report.TowerBudget` (`PROVED` bridge) → `report.REPORT`.
- **Tower/conditional consumers:** `LEAN.report.H2Avg` (`PROVED` symbolic tower/product bounds) and `LEAN.report.Main` (`PROVED-CONDITIONAL` `conditional_H2_p1`) feed the report/consumer analysis; `LEAN.report.Main` (`PROVED-CONDITIONAL` optimal FVC threshold) is a parallel mass-gap route consumer.
- **Isolated rational/counterexample cores:** `LEAN.W36Cavalry`, `LEAN.report.FluxSplit`, `LEAN.report.PinnedCore`, `LEAN.report.AxiomAudit`.
- **Open/statement-fidelity leaves:** `WP0.checklist → LEAN.ChallengeV02` and `LEAN.report.Target` (both `OPEN`); `AUDIT.LEAN_FIDELITY`, `AUDIT.SDPIGRAM_LEAN`.
- **External ledger leaves:** `EXT.report`, `EXT.Shoal`, `EXT.qed3`, `EXT.bharathsrivats`, `EXT.ColinBundschu`, `EXT.humanise` (`CLAIMED`/protocol, replay not done). Edge types are explicit (`import`, `bridge`, `audit`, `consumer`, `gate`, `protocol`, `external_ledger`), preventing overclaim that a bridge/consumer edge is machine-checked import.

---

## 6. External Lean replay plan and credit ledger

**Status:** none of the external repositories was replayed in this slot. Only report raw metadata/README facts were re-checked exactly; the external Lean trees themselves were not downloaded/built here. All external mathematical claims remain `CLAIMED`.

**Priority replay queue (all require own slot/tool budget, clean clone, pinned commit):**
1. **Goldstein-Guevara `qed3-mass-gap` (Apache-2.0; 396 files, ~194,300 lines, Lean 4.35.0-rc2).** Check `lean/README.md` statements (`RK.mainThmK`), `Gap` definition; clean `lake exe cache get && lake build`; `#print axioms` on main theorems; second checker (`con-leche`/`nanoda`/`lean4lean`); verify no `sorry`/custom axioms; record 28 borrowed `balaban-lean` files/LICENSE. Scope: 3D abelian Higgs/scalar QED3, subsequential, no uniqueness/gap size/scattering; **not 4D pure YM**.
2. **Scott Armstrong `balaban-lean` (Apache-2.0).** Build/audit reusable block-average RG interfaces; check compatibility with qed3 borrowed files; no 4D YM conclusion.
3. **Bharat G. Srivats `fisher-lorentz-formalization` (Apache-2.0).** Verify 664 theorem count, zero-`sorry`, axiom gate, and exact strong-coupling hypothesis `4n|β_W|<1`, `SU(N)`, `d≥2`; confirm `YMStatement/YMReview` explicitly not Clay; reusable strong-coupling area-law template only.
4. **Colin Bundschu `mass-gap` (Apache-2.0).** Build Lean core/AxiomCheck; confirm uniform lattice gap and weak-coupling continuum remain incomplete ("Still to Complete"); reusable finite-truncation representation theory only.
5. **Hairer `humanise-yang-mills` PR #339 (CC-BY-4.0) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0).** Replay free-field control and human-readable existence map; use as WP0 statement-fidelity controls, not gap inputs.
6. **AIdevsmartdata `yang-mills-lean-statement` (Apache-2.0).** Run 32 mutation guards against candidate `ClayYM`; compare to WP0 checklist; definitions only.
7. **rStation `verify.py` (no explicit licence, cite only), arhancanli (no licence, cite only), Yi Yu 25530047 (no licence, cite only), Alpöge-Sussman (no licence, cite only):** do not copy; if replayed later, obey cite-only constraints and record no redistribution.

**Credit ledger:** `credit_ledger.json` contains 15 entries with name, URL, version/commit, license, and use constraint. Required public credits: Shoal issues #8 (V-2), #11 (V-5); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); Goldstein-Guevara `qed3-mass-gap` + Hexagon `2611.00321v2`/`2611.00369v2` (Apache-2.0/CC-BY-4.0); Scott Armstrong `balaban-lean` and `yang-mills-informalization` (Apache-2.0); Hairer `humanise-yang-mills` (CC-BY-4.0); Bharat G. Srivats `fisher-lorentz-formalization` (Apache-2.0); Colin Bundschu `mass-gap` (Apache-2.0); AIdevsmartdata (Apache-2.0); rStation/arhancanli/Yi Yu/Cohen cite-only; da Silva Jr MIT; report external survey.

---

## 7. Reproducibility, files, submission

**Files in `the working archive`:**
- `REPORT.md` - this report.
- `W37Core.lean` - Init-only Lean 4 module (`YM.report.TowerBudget`), 10 exported proved declarations; compile log `lean_compile.log` (exit 0, standard axioms).
- `checks.py` → `checks.log` (**339 PASS / 0 FAIL**); writes `lean_audit.json` (98-file SHA-256/import/declaration snapshot).
- `consumer_dag.json` - 22 nodes / 20 edges consumer DAG; `wp0_fidelity.json` - 8-item WP0 table; `credit_ledger.json` - 15-entry credit/licence ledger.

**Reproduce:**
```sh
cd the working archive
python3 checks.py
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean W37Core.lean > lean_compile.log 2>&1
```

**Public submission status:** submitted to the private integrator inbox via `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/LEAN_EXISTENCE_PACKAGE_AUDIT.md --lean the working archive:lean/YM/report/TowerBudget.lean` plus public-safe extras (`checks.py`, `consumer_dag.json`, `wp0_fidelity.json`, `credit_ledger.json` under `research/code/report/`). `the public repository` untouched; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

**Open blockers:** actual Wilson analytic inputs `E/(H1)/(H2)/P` `OPEN`; full WP0 Jaffe-Witten Lean challenge `OPEN`; public Mathlib-dependent Lean rebuild not rerun here; external Lean replay (qed3, balaban-lean, bharathsrivats, Bundschu, humanise) `OPEN`; unlicensed repositories remain cite-only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
