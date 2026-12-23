# report - Opening 39: Existence-side theorem package and Lean formalization

**Slot:** report (E1 Exploit-Recent) · **Wave:** report · **Snapshot:** 2026-12-23

**Bottom line.** This slot delivers (i) a new self-contained Lean 4 rational SDPI/transfer core, compiled under Lean v4.37.0-rc2 with only standard axioms; (ii) an exact correction of a report boundary constant (independently matching the report referee erratum); (iii) a pure-stdlib reproducible check suite (`checks.py`, **291 PASS / 0 FAIL**); (iv) a reusable static axiom/sorry audit tool applied to the campaign Lean tree (90 files; **3 code-level `sorry`s in 2 files**, all draft/placeholder targets, no hidden gap in proved theorems); (v) statement-fidelity table against the Jaffe-Witten/WP0 clauses integrating verified report external findings; (vi) a consumer DAG, credit ledger, Shoal-style verification protocol, and licensed-external Lean replay plan. **No actual 4D SU(2) Wilson theorem is claimed**: `(H2)_diag`, `E/FVC`, and the mass gap remain `OPEN`; the Clay problem remains `OPEN`.

---

## 1. What is new and verified here

### 1.1 New rational Lean core (`RationalSDPITransfer.lean`)

Self-contained over core `Init`/`Rat` (no Mathlib import, no `axiom`, no `sorry`, no `native_decide`). Compiled with `lake env lean` (Lean `v4.37.0-rc2`, Mathlib not required), exit 0, zero errors/warnings. `#print axioms` for 14 capstones reports exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no `Lean.ofReduceBool` (`axioms.log`). Files: `RationalSDPITransfer.lean`, `axioms.log`.

**Core A - rational dyadic tower-product bound (`PROVED`).**
For rationals `K ≥ 0`, `n0 > 0`, `2K < n0`, and every depth `k : Nat`:
\[
\prod_{j=0}^{k-1}\left(1+\frac{K}{n_0\,2^j}\right)\left(1-\frac{2K}{n_0}\right)\le 1,
\qquad
\sum_{j=0}^{k-1}\frac{K}{n_0\,2^j}=\frac{K}{n_0}\Big(2-2\cdot (1/2)^k\Big).
\]
Lean: `dyadic_prod_bound`, `dyadicTermSum_eq`, `geomTail_eq`, `lsum_dlist`, `prod_one_add_le_inv`. This is the rational finite-product form of report Theorem 1(a) at `p=1` (with `1-2K/n0` replacing the exponential bound; same content up to `log(1+x) ≤ x`). It is a scale/tower algebra core, **not** an actual-Wilson estimate.

**Core B - margin-scale optimization and report boundary erratum (`PROVED`).**
With `K(m) = K0 + 2K1 + 4(1+a+m)K1/m`:
- `K(1-a) = K0 + 2K1 + 8K1/(1-a)` (`Kof_boundary`); at `a=0`, `K(1)=K0+10K1` (`Kof_boundary_a0`).
- The printed report eq. (3.8)/§0(3) boundary expression `K0+2K1+4K1(1+a)/(1-a)` differs from the exact value by `4K1` (`boundary_formula_diff`); it prints `K0+6K1` at `a=0`, whereas the exact value is `K0+10K1`.
- Calibrations: `Kof 0 (1/8) 0 1 = 5/4` (`calibration_K`); `Kstar 2 0 = 1/8` (`calibration_Kstar`); at `K0=0,K1=1/8,n0=2,a=0` the exact `ϖ_max = ½ exp(-2K/n0) = ½ e^{-5/4} = 0.143252...` (not the placeholder `1.836e-1` flagged by report).
- `K(m)` is strictly decreasing in `m > 0` for `K1>0, 1+a>0` (`Kof_strictAnti`).
- Threshold equivalence: for `0 ≤ a < 1`, `n0>0`, `K1≥0`,
`K1 ≤ K1* = n0(1-a)^2/(16(1+a))  ↔  8(1+a)K1/(n0(1-a)^2) ≤ 1/2` (`threshold_equiv`), i.e. the boundary-vs-interior derivative sign at `u=2`.

This independently confirms and machine-checks the report referee erratum to report (the optimization threshold `K1*` itself is unchanged; report logs already used the correct `K`). Consumer relevance: any downstream `ϖ_max` / `m_*^{imp}` computed from the printed boundary formula must be corrected by the factor `exp(-2·(4K1)/n0) = exp(-8K1/n0)` in the boundary regime.

**Core C - two-state rational transfer / chi-square SDPI (`PROVED`, finite toy core).**
For the reversible two-state Markov kernel `P = [[a, 1-a], [1-d, d]]` with `b=1-a`, `c=1-d`, stationary weights `π0=c/(b+c)`, `π1=b/(b+c)`, and `λ = a+d-1 = a-c = d-b`:
- stationarity holds (`TwoState.stationary`);
- every mean-zero observable is a scalar multiple of `(b,-c)` (`TwoState.meanZero_scale`);
- every mean-zero observable is an exact eigenvector: `P f = λ f` (`TwoState.eigenmode`);
- exact chi-square strong data processing inequality: `π0(P0 f)^2 + π1(P1 f)^2 = λ^2 (π0 f0^2 + π1 f1^2)` (`TwoState.chiSq_contraction`);
- for `0≤a,d≤1`, `λ^2≤1` (`TwoState.lam_sq_le_one`);
- calibration `a=d=3/4`: `π=(1/2,1/2)`, `λ=1/2`, `f=(1,-1)` contracts variance by exactly `1/4` (`TwoState.halfKernel_contraction`).

This is a rational finite-transfer SDPI core/testbed; **not** the 4D Wilson transfer operator.

**Remaining Lean boundary (unchanged, `OPEN`):** no concrete Wilson `H2Geometry` instantiation, no actual Wilson `(M1)-(M3)` bounds, no transfer Hilbert space/spectral theorem for infinite-dimensional Wilson operators (Mathlib gap noted in `WILSON_PSTS_LEAN_SPEC.md`), and no mass gap. Existing campaign Lean modules earlier working reports/earlier working reports/earlier working reports/earlier working reports/W13x/W20x/W23x/earlier working reports/W32x are untouched.

### 1.2 Exact pure-stdlib checks (`checks.py` -> `checks.log`, 291 PASS / 0 FAIL)

- §A static scan of `RationalSDPITransfer.lean`: 0 code-level banned tokens; only `Init` import; all 14 capstone declarations present; `#print axioms` block present.
- §B rational dyadic products/sums across 7 parameter rows and `k` up to 40; exact geometric sums for `k=0..19`.
- §C margin core: boundary identities/calibration/erratum/printed-difference/threshold equivalence over a grid/monotonicity.
- §D two-state kernels: stationarity, eigenmode, exact variance contraction for 5 kernels × 4 mean-zero scales; half-kernel 1/4 contraction.
- §E consumer DAG acyclic, statuses valid, all edges resolve, all actual-Wilson nodes `OPEN`, no node claims actual Wilson proof, Goldstein marked adjacent 3D.
- §F credit ledger 16 required entries, fields complete, an external public claim commit pin and Shoal #8/#11 recorded, unlicensed sources `copy_allowed=false`.
- §G WP0 table clauses/status legend, all external `four_d_su2_wilson_proved=false`, October public `JW-D=N`, free-field control noted, Alpoge cite-only, Goldstein 3D marked.
- §H audit scanner self-test (code `sorry` flagged; comment-only and nested-comment tokens ignored; `native_decide` flagged).
- §I campaign audit JSON (90 files; report/Target 2 code hits; ChallengeV02 1 code hit) and axiom log (14 declarations, standard axioms only, no `sorryAx`/`ofReduceBool`).

---

## 2. Integration of verified report external findings

All external claims below are taken from `the working archive` (snapshot 2026-12-23 04:20Z; raw evidence manifest `the working archive`, lead triage `leads_triage.json`); report did not re-fetch external repositories. Labels: `FACT` metadata observed by report; `CLAIMED` author/report assertion not independently replayed here; `QUOTE` verbatim source. No external finding changes the campaign open status.

| Item | Verified status from report | Use in Opening 39 | Credit/licence |
|---|---|---|---|
| Clay YM page | "Unsolved"; no proof known; fetched 2026-12-23 ~03:06Z | status baseline | CMI, cite |
| KITP WG statements 3 (Nov 9) & 4 (Nov 25) | 3rd validates an external public claim Lean under standard statements; 4th says formal theorem initially "a bit too weak", release not endorsement; no gap | statement-fidelity baseline | KITP, quote |
| an external public claim Oct/Nov packages | `yang-mills-group/YM` pin `319ecd5...`; 9,477 Lean files / 9,508 blobs, 97.5 MB; existence half for simple compact G; **no unique infinite-volume limit, no mass gap**; Feb? Nov 4 matching leaves four-leg ghost-loop equality unproved per Shoal; `an external public claim-YM-20261028` pin `3456e5e`, `an external public claim-YM-20261104`, `an external public claim-informal-20261028/1115`, `an external public claim-QCD-20261104`, `an external public claim-chiral-20261115` | Lean architecture/statement reference; no gap input | an external public claim, Apache-2.0 |
| Shoal `yang-mills-mass-gap` | snapshot 02:33Z; map construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3 (38/45 closed); issues #8 (V-2 second-party Linux rerun) and #11 (V-5 Alpoge build ~9h54m, 12,589 modules, axioms propext/Classical.choice/Quot.sound, SU(2), one observable, subsequential, no gap) closed; 9 open issues/30 PRs; `verify` can be green while checking nothing | Shoal-style verification protocol, frozen statement/banned tokens/mode separation/free-field control | Shoal, cite/quote only |
| Alpöge-Sussman | `ethanwsussman/Yang--Mills-LLM-experiment` commit `3932084a`, pushed 2026-11-21; **no licence**; 12,591 Lean files, 322 MB blobs; SU(2) only, subsequential, one renormalized Lagrangian density observable, OS axioms, asymptotic freedom, optional Witten reconstruction; no gap | cite-only statement comparison; **no file copying** | Alpöge-Sussman, cite only |
| Goldstein-Guevara QED3 | `marikgoldstein/qed3-mass-gap` through 2026-12-22T23:23:48Z; Apache-2.0; 396 Lean files ~194,300 lines, no sorry, standard axioms, no hypotheses; Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0; Theorem 1.1 Hardy gap + reflection positivity + non-free 4-point; reuses `scottnarmstrong/balaban-lean` Apache-2.0 | strongest adjacent formalized gauge-Higgs result; template for replay plan (3D abelian Higgs, **not 4D pure YM**) | Goldstein & Guevara; Armstrong `balaban-lean` |
| bharathsrivats | `bharathsrivats/fisher-lorentz-formalization` Apache-2.0; 664 theorems zero sorry; Wilson area law + exponential clustering strong coupling SU(N), d≥2, 4n|β_W|<1; not mass gap | reusable Lean strong-coupling template; replay priority 2 | Bharat G. Srivats |
| ColinBundschu | `ColinBundschu/mass-gap` Apache-2.0, Zenodo 22018060; in-progress, empty axioms, uniform gap/continuum still to complete | replay priority 3; no gap input | Colin Bundschu |
| humanise / Armstrong | `hairer/humanise-yang-mills` CC-BY-4.0 PR #339 proves `JointExistence` from scalar generalized free field (standard axioms; statement not YM-specific); `scottnarmstrong/yang-mills-informalization` Apache-2.0 pin `3456e5e`: 8 parts/32 units/989 statements, 278/306 pp drafts, explicit "Not claimed" list | statement-fidelity negative control and reading map | Hairer et al.; Armstrong |
| AIdevsmartdata ClayYM | Apache-2.0 v1.1.0; candidate statement + three guards (spectral ladder, hidden vacuum, hidden slow mode), 32 mutation tests; definitions only | fidelity comparator / replay priority 5 | AIdevsmartdata |
| Cohen one-phase | `othermindset.com/papers/one-phase-or-many-v1.pdf` (2026-11-27, cite only); Lean-checked equivalences inside an external public claim hierarchy; does not settle uniqueness/gap | fidelity benchmark | A. R. Cohen |
| rStation 20 preprints | 2026-11-30 → 2026-12-23T01:14Z; AI-generated, unrefereed, no explicit licence; claimed strong-coupling windows (#2 β_W<1/8, #11 β_W<9/56, #10 β<1/9, #4 purity 1/69 and 1/450); `verify.py` not replayed | comparator only; not weak-coupling inputs | rStation, cite only |
| arhancanli | commit `8e419872`; no licence; WIP conditional reduction threshold 0.058, Lean step-a 1/46, small box 2×4³ b≤0.91; "mass gap NOT proved"; candidate obstructions | candidate cross-checks only | arhancanli, cite only |
| Yi Yu | Zenodo `25530047` created 2026-12-22T19:17:53Z; no licence; certified SU(3) plaquette bounds at β=6, exact rational certificates + two checkers; AI agents, no human peer review; no continuum/gap | certificate/checker packaging format only | Yi Yu, cite only |
| Adjacent 3D/2D/analytic | Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (unrefereed, arithmetic/implementation hypotheses); Aronow-Lopatto `2610.00512v1`; Misumi `2612.00849`; Piazza-Shen `2610.35286`; Shen `2611.39042`; Nissim `2510.22788`; Grover `2611.07400`; Meurice `2612.06189`; One Cube `2610.00341v7`; v4 six-author `10.20944/preprints202611.1282.v4` + `anaxia-research/4Y-M` v4.37.0; Smith Zenodo `24094979`; da Silva Jr `25508176`; George `23227070`; Maloney `24628312`; Rémondière `24287758` | all conditional/claimed/adjacent; no new input closes `E/H1/H2/P` | cite each with URL/commit/licence in `credit_ledger.json` |

**Assessment:** report confirmed there is no new external theorem closing any campaign open estimate; all external full-claim/flood items (Wirkung, umpolungfish, Eriksson Programme, math-commons/sym, etc.) remain `CLAIMED`/`NO-BEARING`. The only new rigorous/formalized gauge-theory mass-gap artifact in the window is 3D abelian Higgs (Goldstein-Guevara), useful as template and replay target, not as a 4D pure-YM proof.

---

## 3. Axiom/sorry audit protocol and campaign finding

Tool: `audit_lean.py` (pure stdlib, importable and CLI). It tracks nested `/- ... -/` block comments, line comments and string literals, separating code-level banned tokens (`sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`) from comment mentions, records SHA-256/lines/bytes, and provides self-tests (planted code `sorry`/`native_decide` must fail; comment-only/nested-comment tokens must pass). A passing static scan is not a kernel proof; full protocol in `SHOAL_VERIFICATION_PROTOCOL.md`.

Runs saved:
- `audit_lean.py --self-test`: **SELF_TEST PASS** (`detail` in stdout; `checks.py` §H).
- Slot `the working archive`: **1 Lean file, 0 code-level banned hits, 2 comment mentions** (`lean_audit_slot.log`, `lean_audit_slot.json`).
- Campaign `lean/YM/`: **90 Lean files, 3 code-level banned hits in 2 files, 125 comment mentions** (`lean_audit_campaign.log`, `lean_audit_campaign.json`):
  - `report/Target.lean` lines 57 and 75: `sorry` (known placeholders; `LEAN_FIDELITY_AUDIT.md` M-1: not exact §3.5 statement; missing `ω/hω/O` tie).
  - `ChallengeV02/YMChallengeV02.lean` line 625: `sorry` in `theorem yangMillsExistenceAndMassGap : YangMillsTarget := by sorry` (explicit draft target placeholder; file comment says "only sorry in this file" and warns final frozen theorem must replace it). **Finding: do not cite `ChallengeV02` as a proved target; `#print axioms yangMillsExistenceAndMassGap` would depend on `sorryAx`.**

No other code-level banned tokens (including `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`) were found in `lean/YM/`. This does not re-run kernel builds of existing campaign modules; their standard-axiom claims remain author-reported in their `_axioms.log` files (not replayed here). Known fidelity issues from `LEAN_FIDELITY_AUDIT.md` remain applicable (`report.HasLimitBridge` trivially inhabited; `report.Theorem_10_18_statement` false as stated due to `sSup`; report `PSTS` simplicity omission; report shooting caveats; report `CompactSimpleGroup` admits `U(1)`/finite groups).

---

## 4. Statement fidelity vs WP0 checklist

Full table and 11 exact mismatch findings: `WP0_FIDELITY_TABLE.md`; machine-readable: `wp0_fidelity.json` (`checks.py` §G).

Key points:
- **No external artifact proves the 4D SU(2) Wilson mass gap or unique infinite-volume limit**; all `four_d_su2_wilson_proved` flags are false.
- an external public claim October public `JointExistence` is existence-half only: no OS predicate (JW-D absent), no stress/Ward, no Maxwell comparison, no perturbative matching, subsequential, no gap; KITP calls it "initially a bit too weak"; humanise PR #339 proves it from a scalar generalized free field (non-adequacy control).
- an external public claim combined/November targets capture more architecture (scalar OS on `ZeroDiagonalSchwartz`, stress/Ward, leading trace, OPE, all-radii free Maxwell) but remain bespoke project definitions (`C.Makes`/`Spec.Final`/`SourceConclusions`), subsequential, no mass gap/unique vacuum/IR uniqueness, and November public target detail is group-reported (`CLAIMED`) because source was not in the report-E snapshot.
- Alpöge-Sussman is SU(2)-only, subsequential, one observable, no gap; **no licence - cite only, do not copy**.
- Goldstein-Guevara is 3D abelian Higgs, not 4D pure YM; reusable Lean/Balaban template.
- Campaign Lean itself has the placeholder/vacuity issues listed above; WP0 must not cite `Target.lean`, `HasLimitBridge`, `Theorem_10_18_statement`, or `ChallengeV02` as proved target statements.
- Mismatch list covers gauge-group encoding, subsequential quantifiers, scalar-vs-full-field OS, non-triviality exclusions, project-local stress/OPE/perturbative matching, field content/re normalization mixing, PVM Wightman encoding, absent mass gap, placeholder vacuity, adjacent-dimension conflation, and unrefereed/conditional external statuses.

---

## 5. Consumer DAG formalization

`consumer_dag.json` (validated in `checks.py` §E) is an acyclic premise→consumer graph with 15 nodes and 14 edges. Statuses use the allowed label set plus `EXTERNAL-CLAIMED`/`EXTERNAL-ADJACENT`; every node has `actual_wilson_proved=false`.

Chain summary:
- `rational_dyadic_product` (PROVED) + `rational_margin_core` (PROVED) → `w36_286_tower_bound` (PROVED algebra, with report boundary correction) → `sdpi_gram_closure_conditional` (PROVED-CONDITIONAL on all-`f` `(M1)-(M3)`).
- `rational_two_state_sdpi` (PROVED) → `sdpi_gram_closure_conditional` as a toy rational transfer sanity core only (not Wilson).
- `wilson_CA_uniform` (OPEN) and `wilson_CB_summable` (OPEN) feed `sdpi_gram_closure_conditional`; `sdpi_gram_closure_conditional` would feed `wilson_H2_diag` only after those open Wilson inputs are proved.
- `wilson_H2_diag` (OPEN) and `theorem_A_FVC_E` (OPEN) are the two walls toward `mass_gap_4d_su2` (OPEN).
- External nodes (`openai_oct_existence`, `alpoge_sussman_existence`, `humanise_gff_control`, `goldstein_qed3_mass_gap`, `rstation_strong_coupling_claims`, `arhancanli_conditional`) connect only as existence-half, negative control, adjacent 3D, comparator, or conditional sibling; none implies the 4D mass gap. `goldstein_qed3_mass_gap → mass_gap_4d_su2` edge is explicitly labelled "adjacent 3D model only; NOT a 4D pure YM implication".

---

## 6. External Lean replay plan and credit ledger

`EXTERNAL_LEAN_REPLAY_PLAN.md` gives a licensed-only replay order with exact pins, licence gates, statement-fidelity gates, and anti-overclaim scope flags:
1. `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs; 396 files ~194,300 lines; reported no sorry/standard axioms; reuse `balaban-lean`) - highest-value adjacent formalized gauge-Higss replay, **not 4D pure YM**.
2. `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling Wilson area law, 664 theorems zero sorry).
3. `ColinBundschu/mass-gap` (Apache-2.0; build core + AxiomCheck; incomplete uniform gap/continuum).
4. `scottnarmstrong/balaban-lean`, `scottnarmstrong/yang-mills-informalization`, `hairer/humanise-yang-mills` PR #339 (map/free-field control).
5. `AIdevsmartdata/yang-mills-lean-statement` (ClayYM guards/mutation tests).
6. Optional large replay: `yang-mills-group/YM` pin `319ecd5...` (9,477 Lean files) with mode-separated second-party discipline; no gap.
**Cite-only (never copy):** Alpöge-Sussman (no licence), rStation (`verify.py`), arhancanli, Yi Yu, Cohen, an external public claim-informal-20261115 here.

**Execution status:** `OPEN` - not executed in this slot. Only the new local `RationalSDPITransfer.lean` was compiled and the local campaign tree statically scanned. All external counts/statuses are `CLAIMED` from report.

Credit ledger: `credit_ledger.json` (validated §F) + `CREDIT_LEDGER.md`; 16 required entries, licence/copy constraints enforced; no unlicensed material copied into this slot.

---

## 7. Files delivered

| File | Contents |
|---|---|
| `REPORT.md` | this report |
| `RationalSDPITransfer.lean` | new self-contained Lean 4 rational dyadic-product / margin-erratum / two-state SDPI core |
| `axioms.log` | Lean compile output with 14 `#print axioms` lines, all standard axioms |
| `audit_lean.py` | pure-stdlib static axiom/sorry audit protocol + self-test |
| `lean_audit_slot.log`, `lean_audit_slot.json` | audit of this slot (1 file, 0 code hits) |
| `lean_audit_campaign.log`, `lean_audit_campaign.json` | audit of `lean/YM` (90 files, 3 code hits in 2 files) |
| `checks.py`, `checks.log` | 291 reproducible checks, PASS 291 / FAIL 0 |
| `consumer_dag.json` | acyclic consumer DAG, actual-Wilson nodes OPEN |
| `credit_ledger.json`, `CREDIT_LEDGER.md` | credit/licence ledger integrating report |
| `wp0_fidelity.json`, `WP0_FIDELITY_TABLE.md` | WP0/Jaffe-Witten clause table and mismatch list |
| `SHOAL_VERIFICATION_PROTOCOL.md` | Shoal-style stages S0-S7, anti-"green verify with nothing checked" guards |
| `EXTERNAL_LEAN_REPLAY_PLAN.md` | licensed external Lean replay plan with pins/credits/scope |

---

## 8. Open / blockers

- **Actual 4D SU(2) Wilson `(H2)_diag` / `M2` / `BP_loc`:** `OPEN`; conditional Gram closure still needs uniform `C_A` (fibre margin) and summable `C_B` (report R1/R2/R9; report); rational cores here do not close them.
- **Actual 4D SU(2) Wilson `E` / FVC / principal-box trace:** `OPEN`; abstract report/W20x finite-spectrum Lean does not supply Wilson transfer realization or weak-coupling inputs.
- **Mass gap / unique infinite-volume limit / full-field OS / all-orders perturbative matching:** `OPEN`; Clay page "Unsolved"; no external input from report closes them.
- **External Lean replay:** `OPEN` (plan only here; second-party execution needed).
- **Policy/label hazards:** do not cite `ChallengeV02/YMChallengeV02.lean` (contains target `sorry`), `report/Target.lean` (2 `sorry` placeholders), `report.HasLimitBridge` (trivially inhabited), `report.Theorem_10_18_statement` (false as stated), or any external 3D/strong-coupling/conditional result as a 4D pure-YM proof; do not copy unlicensed external files.
- **report errata to propagate:** boundary `K` formula/`a=0` value (this report + report); use exact `K0+2K1+8K1/(1-a)`.

---

## 9. Public submission

Command (run from `[redacted]/yang-mills`; integrator owns review/commit/push; `the public repository` never edited directly):

```sh
python3 the release process/submit_public.py --wave report --slot report \
  --title "Existence-side theorem package: rational SDPI/transfer Lean core, axiom audit, fidelity and replay protocol" \
  --summary "Rational dyadic/margin/two-state SDPI Lean core, report boundary erratum, static Lean audit, WP0 fidelity table, consumer DAG, credit ledger and Shoal-style verification protocol" \
  --theme existence --src the working archive --dest research/EXISTENCE_SIDE_RATIONAL_SDPI_LEAN.md \
  --results-note "New Init-only Lean core (14 capstones, standard axioms), 291/291 exact checks, report boundary erratum formalized, campaign static audit finds 3 code-level sorry placeholders; actual Wilson gap remains OPEN." \
  --lean the working archive:lean/YM/report/RationalSDPITransfer.lean
```

Submission result: see `SUBMISSION.txt` in this directory (written after submission; canonical manifest lives in the private integrator inbox).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
