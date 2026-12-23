# Principal-box flux splitting and pinned-core Lean formalization

`lean/YM/W36B/PinnedCore.lean`, `lean/YM/W36B/AxiomAudit.lean`
`compile.log`, `axiom_audit.log`, `w32c_compile_attempt.log`, `lean-toolchain`.
**Labels:** `PROVED` (kernel-checked core Lean), `PROVED-CONDITIONAL`,
`COUNTEREXAMPLE` (abstract positive-sector class only), `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (Lean 4 core, no Mathlib, no `sorry`/`axiom`/`native_decide`):**
   two new self-contained modules (`FluxSplit.lean` 705 lines,
   `PinnedCore.lean` 264 lines, `AxiomAudit.lean` 31 lines), 28 audited
   declarations. `FluxSplit.lean` formalizes the
   exact finite-rational principal-box flux-split identities and sharp twist
   budgets of `research/PRINCIPAL_FLUX.md` Theorem 1.1, Theorem 2.1(1)-(2),
   the necessary single-twist bound (2.3), and the two-twist obstruction.
   `PinnedCore.lean` formalizes the rational ceiling-schedule pinned-box
   equivalence and its Smith-defect implications (the quantifier core behind
   `lean/YM/W36B/PinnedBox.lean` and `research/PRINCIPAL_COUNTEREXAMPLES.md`
   Propositions 1.1-1.2).
2. **Axiom audit:** all audited declarations depend only on Lean's standard
   `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no custom axioms.
   Static hygiene checks: 80/80 PASS (`checks.log`); independent exact
   `Fraction` recomputation of character orthogonality, flux/twist identities,
   sharp equality witnesses, and constants all PASS.
3. **Environment limitation (honest):** the shared Mathlib olean cache in
   `lean/.lake` is absent (≈190 MB of sources only; disk ≈3 GiB free).
   `lake env lean YM/report/PinnedBox.lean` fails with
   `unknown module prefix 'Mathlib'` (`w32c_compile_attempt.log`). We therefore
   could not recompile the existing Mathlib-based `YM/report/*` files; they pass
   a static no-`sorry`/no-`axiom` audit only. The new report modules avoid
   Mathlib entirely and compile in ≈6 s with the pinned toolchain.
4. **Scope unchanged (`OPEN`):** actual 4D SU(2) Wilson `(B_tun)`, pinned
   `(B°)`, principal convergence `(P)`, and the mass gap remain open.  The
   modules formalize deterministic finite-dimensional/rational reductions; no
   toy or conditional result is presented as an actual-Wilson proof.

---

## 1. Why these targets

`lean/YM/W36B/{FiniteSpectrum,PinnedBox,PrincipalLimit}.lean` (report)
already covers the exact Real-valued spectral criterion and moving-box/pinned
equivalence.  Two gaps remained in the report wave:

- **Flux-split / twist-budget algebra** from `PRINCIPAL_FLUX.md` (earlier working reports):
  the exact all-eight-character form of `(B°)`, the sharp seven-twist and
  axial three-twist sufficient thresholds, the necessary single-twist bound,
  and a concrete two-twist counterexample.  None of this needed analysis; it
  is exact rational algebra and therefore survives the missing Mathlib cache.
- **Pinned-box implication chain** from `PRINCIPAL_COUNTEREXAMPLES.md`
  Proposition 1.1/1.2: `(B_tun)` plus the ratio-16 decay consequence yields a
  fixed pinned scale, and pinned `(B°)` plus mixed-aspect comparison yields
  the Smith defect bound.  We formalize its ceiling-schedule quantifier core
  over `Rat`.

This complements (without duplicating) report (`CubicCore.lean`, cubic
symmetric orbit reduction), report (SDPI/Gram upgrades) and report (exact
counterexample certificates).  The numerical report reports (`KS_4D`,
`SMALLTORUS_GAPS`, `LOOP_MCMC`, `LOOP_SOUP`, `H2_EXTREMIZER`, `BL_SERIES`,
`GRAPH_ENUM`, `P0_BYPASS`, `GREEN_ESTIMATES`, `BL_BCK`, `TORON_QUANTUM`,
`LOWDIM_SCALING`, `BOREL_SADDLES`, `INTERP_NUM`) supply no hypotheses or
definitions used by these deterministic modules.

---

## 2. `FluxSplit.lean` - exact principal-box flux-split and twist budgets

Data: `Z : K8 → Rat` records the eight nonnegative centre-sector traces at one
finite principal box, with `K8 = {k0,...,k7}`, neutral trace
`Z.k0 = 1 + z` (`neutral`), flux `φ = Σ_{e≠0} Z_e` (`flux`), total
`Z_tot = Σ_e Z_e` (`total`), character table
`chi e k = (-1)^{popcount(e AND k)}`, twist moments
`moment Z k = Σ_e chi e k Z_e`, twist ratios `r_k = moment Z k / Z_tot`
(`twist`), `q = φ/(1+z)` (`qratio`), and the box threshold encoded without
logarithms as `BoxLe Z δ : Z_tot ≤ 1 + δ` (with `δ = exp c - 1`; the exact
log/exp equivalence is `YM.report.log_one_add_le_iff`).

| Declaration | Formalized statement (`PROVED` in core Lean) |
|---|---|
| `sum_moments` | Fourier orthogonality, fully expanded: `Σ_k moment Z k = 8 Z_0` |
| `twist_zero` | `r_0 = 1` (for `Z_0 ≥ 1`, `Z_e ≥ 0`) |
| `sum_twists` | `Σ_k r_k = 8 Z_0 / Z_tot` |
| `avg_twist_eq_neutral_prob` | `(1/8) Σ_k r_k = Z_0 / Z_tot` (eq. (1.5)) |
| `flux_split_total` | `Z_tot = (1+z)(1+q)` (eq. (1.4)) |
| `flux_split_defect` | `Z_tot = 1 + z + q + z q` (eq. (1.4)) |
| `box_le_iff_defect` | `Z_tot ≤ 1+δ ↔ z + q + z q ≤ δ` (eq. (1.6)) |
| `qratio_eq_eight_div_sum_twists` | `q = 8 / Σ_k r_k - 1` (eq. (1.5)) |
| `total_eq_eight_neutral_div_sum_twists` | `Z_tot = 8 Z_0 / Σ_k r_k` (eq. (1.5)) |
| `box_of_q_budget` | `z ≤ A` and `q ≤ q_allow = (δ-A)/(1+A)` imply `Z_tot ≤ 1+δ` |
| `one_add_seven_r7`, `three_r3_sub_one` | exact threshold identities `1+7r_7 = 8(1+A)/(1+δ)`, `3r_3-1 = (2+2A)/(1+δ)` |
| `all_seven_twist_budget` | Theorem 2.1(1): `z ≤ A`, `0≤A≤δ≤1`, all seven `r_k ≥ r_7(A)` (`k≠0`) ⇒ `Z_tot ≤ 1+δ` |
| `axial_deficit` | exact axial identity `(1-r_{k1})+(1-r_{k2})+(1-r_{k4}) = 2W/Z_tot`, `W = Σ |e| Z_e` |
| `three_axial_twist_budget` | Theorem 2.1(2): `z ≤ A` and `r_{k1},r_{k2},r_{k4} ≥ r_3(A)` ⇒ `Z_tot ≤ 1+δ` |
| `one_sub_twist_le_two_flux_div` | `1 - r_k ≤ 2φ/Z_tot` for every `k ≠ 0` |
| `flux_div_total_le` | under `BoxLe Z δ`: `φ/Z_tot ≤ (δ-z)/(1+δ)` |
| `necessary_single_twist_bound`, `_delta` | exact/loose necessary bounds `1-r_k ≤ 2(δ-z)/(1+δ) ≤ 2δ/(1+δ)` (eq. (2.3)) |
| `two_twists_fail` | **`COUNTEREXAMPLE`**: for every `δ > 0` there is nonnegative `Z` with `Z_0=1`, `r_{k1}=r_{k2}=1`, yet `Z_tot = 1+2δ > 1+δ` (sector tuple supported on `k0,k4`) |

Thresholds are defined as `r7 A δ = (7+8A-δ)/(7(1+δ))`,
`r3 A δ = (3+δ+2A)/(3(1+δ))`, `qAllow A δ = (δ-A)/(1+A)`.
Assumptions `Z_e ≥ 0`, `Z_0 ≥ 1`, `0 ≤ A ≤ δ ≤ 1` are explicit in every
theorem; the bound `δ ≤ 1` is far weaker than the application
`δ = exp(1/8192)-1 ≈ 1.22×10⁻⁴`.

---

## 3. `PinnedCore.lean` - pinned-box implications over rational sequences

The physical pressure `X p N T : Rat`, Smith defect `D p N T : Rat`, pinned
schedule `sideIndex s N = ceil(N s)` (Lean core `Rat.ceil`), and predicates
`BPrimeAlong X t0` (moving-box `(B_tun)`), `PinnedBound X s c`,
`PinnedB X s := PinnedBound X s (1/8192)`, `Decay16 X` (ratio-16 consequence
of v4 Theorem 13(a)), `MAC X D` (abstract mixed-aspect comparison consumer
of `YM.report.smithDefect_lt_of_Xc_le`) are defined at the top of the file.

| Declaration | Formalized statement (`PROVED` in core Lean) |
|---|---|
| `u_pow_eight_div_lt` | exact rational margin `u^8/64 < 1/8192` at `u = 32/63` (`u^8/64 = 6.9230×10⁻⁵`) |
| `le_sideIndex`, `sideIndex_lt_add_one` | `N s ≤ ceil(N s) < N s + 1` (rational ceiling schedule) |
| `exists_nat_mul_gt` | rational Archimedean property: `∃ N, a < N s` for `a ≥ 0`, `s > 0` |
| `pinnedBound_of_bTun` | `BPrimeAlong X t0` + `Decay16 X` ⇒ some `s > 0` (`s = 16 t0`) with `PinnedBound X s (u^8/64)` |
| `bPrimeAlong_of_pinned` | `PinnedB X s`, `s > 0` ⇒ `BPrimeAlong X (s+1)` |
| `bTun_iff_pinned` | `(∃ t0 > 0, BPrimeAlong X t0) ↔ ∃ s > 0, PinnedB X s` under `Decay16 X` (rational analogue of `YM.report.bTun_iff_pinned`) |
| `pinnedB_smithDefect` | pinned `(B°)` at fixed `s > 0` + `MAC X D` ⇒ eventually `3 ≤ sideIndex s N ∧ D p N (2 sideIndex s N) ≤ 2/137` (same-box Prop 1.2 analogue at threshold 1/8192) |
| `bTun_smithDefect` | moving-box `(B_tun)` + `Decay16` + `MAC` ⇒ ∃ fixed `s > 0` with `D p N (2 sideIndex s N) ≤ 2/137` eventually (Prop 1.1 pinned conclusion) |

**Fidelity notes (`PROVED-CONDITIONAL` for Wilson consumers).**
`Decay16` packages exactly the consequence
`X(T1) ≤ u^{T1/(2T0)}/64` at `T1 ≥ 16 T0`; `MAC` packages the consequence
`X(T) ≤ 1/8192 ⇒ D(2T) ≤ 2/137` already proved over `Real` in
`YM.report.smithDefect_lt_of_Xc_le`.  The core file proves only the
sequence/quantifier/ceiling logic from these two inputs.  Proposition 1.2's
sharper threshold `x_crit* = 2.711...×10⁻³` and the transcendental map `Φ_*`
are **not** formalized here; the sufficient threshold `1/8192` is used
instead.  Instantiating `X, D` with actual finite-`N` Wilson principal-box
data still requires the open dynamical input `(B_tun)` for actual 4D SU(2)
Wilson.

---

## 4. Verification

```sh
cd the working archive
./build.sh              # lean -o FluxSplit.olean; lean -o PinnedCore.olean; axiom audit
python3 checks.py       # pure-stdlib checks, 80 PASS
```

- `compile.log`: both modules compile with pinned `leanprover/lean4:v4.37.0-rc2`
  (imports only `Init`); output of 28 `#print axioms` lines.
- `axiom_audit.log`: every audited theorem reports
  `[propext, Classical.choice, Quot.sound]`; no `sorryAx`.
- `checks.log`: 80/80 checks pass: static code hygiene (no `sorry`, `admit`,
  `axiom`, `native_decide`, `implemented_by`, `extern` outside comments;
  `Init`-only imports), presence of all 28 declarations, exact constants
  (`u^8/64 = 17179869184/248155780267521 < 1/8192`), Walsh-Hadamard
  orthogonality, exact `Fraction` identities on sample sector data, sharp
  all-seven/axial boundary equalities, two-twist counterexample, numeric
  agreement with the `PRINCIPAL_FLUX` table (`δ`,
  `r7(0)=0.9998604996`, `r3(0)=0.9999186248`), and static audit of report.
- `w32c_compile_attempt.log`: documents the missing Mathlib cache; no claim
  that report was recompiled in this environment.
- Verification protocol follows the audit hygiene recorded in
  `research/SHOAL_YM_AUDIT.md` (pin commits/toolchains, reject `sorry`/`axiom`/
  `native_decide`, record commands and logs, separate kernel pass from
  statement fidelity).  No external Lean statements or files were reused.

---

## 5. Connections and follow-ups

- **Directly formalized sources:** `research/PRINCIPAL_FLUX.md` (Theorems 1.1,
  2.1, bound (2.3)); `research/PRINCIPAL_COUNTEREXAMPLES.md` §1.2
  Propositions 1.1-1.2 (abstract quantifier core).
- **Consumers:** `lean/YM/W36B/PinnedBox.lean` and `PrincipalLimit.lean`
  (same definitions over `Real`; core rational mirror here);
  `lean/YM/W36B/MAC.lean` (`smithDefect_lt_of_Xc_le`, the `MAC` input);
  report `CubicCore.lean` (cubic-symmetry special case: its `K7`/all-twist
  certificates assume cubic orbit identification, whereas `all_seven_twist_budget`
  here covers arbitrary nonnegative sector tuples with all seven twist bounds,
  and `three_axial_twist_budget` covers the three linearly independent axial
  twists).
- **Open next steps:** (i) rebuild Mathlib/olean cache and re-run report
  compilation plus a bridging theorem from `PinnedCore` abstractions to the
  `YM.report.PSTS` structure; (ii) formalize the `Φ_*`/`x_crit*` MAC threshold from
  `MAC_OPT` over `Real`; (iii) formalize the sector-resolved continuum reading
  (1.7) and Theorem 3.1 zero-flux convex bound in a Mathlib module;
  (iv) actual-Wilson hypotheses remain `OPEN`.

---

## 6. Required credit lines

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>,
  issues #8 (V-2) and #11 (V-5) - verification protocol/hygiene context.
- an external public claim, 2026 Yang-Mills Lean construction package, archived in
  `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`
  (`submissions/openai-20261028/submission`).
- L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`,
  <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cited only; no
  license file, no files copied).
- Internal: report (an earlier working report modules), report/MAC, `PRINCIPAL_FLUX.md`,
  `PRINCIPAL_COUNTEREXAMPLES.md`; report/301/303 coordination context.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
