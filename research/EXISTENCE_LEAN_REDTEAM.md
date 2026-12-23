# report - R1 Red-Team: Opening 39 (Existence-side theorem package and Lean formalization)

**Slot:** report · **Role:** R1 Red-Team · **Snapshot:** 2026-12-23
**Scope:** adversarial audit of the Opening-39 package (rational SDPI/transfer cores, statement fidelity vs the WP0 checklist, axiom/sorry audit protocol, consumer DAG, external Lean replay plan and credit ledger), integrating the verified report external survey.
**Deliverables in this slot:** `REPORT.md`; `redteam_checks.py` → `redteam_checks.log` (26 CONFIRMED / 0 UNEXPECTED, pure stdlib); `fixtures/lean/{BypassSorryAx,BypassCharLiteral,MultilineAttr}.lean`; `kernel_bypass.log`.

Labels: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. "CONFIRMED" below means a red-team defect, bypass, or erratum was reproduced, not that a Yang-Mills theorem was proved.

---

## 0. Verdict card

| Area audited | Verdict | Basis |
|---|---|---|
| 4D SU(2) Wilson existence / mass gap | **OPEN** (unchanged) | No actual-Wilson bound or gap proof in the package; all proved content is finite rational algebra, arithmetic, or abstract interfaces. |
| Rational transfer/SDPI cores | **PROVED arithmetic core; 1 erratum** | report dyadic/thermal constants, report pair, report interval certificate, purity threshold independently re-checked (`PROVED`). Product-Gaussian `kappa` label in `verify_cores.py` §F is an erratum (`COUNTEREXAMPLE` to the stated exact finite-`n'` identity; see §1). |
| Verification gate (`audit_lean.py`, `run_all.py`) | **NOT SOUND AS A RELEASE GATE** | Exit status is non-gating for scan violations, manifest mismatches, and parse errors; manifest write-then-verify in one run is circular; static scanner has two reproduced bypasses (`axiom` hidden by a char literal; `sorryAx` misses `\bsorry\b`); axiom-log coverage is not enforced. |
| Statement fidelity vs WP0 | **CHECKLIST SUBSTITUTION** | The audited package's 12-item "WP0 matrix" is not the canonical 8-item WP0 gate (`TARGET.md` §4); it omits AF/OPE/stress-tensor content and provenance/uniformity items. |
| Consumer DAG | **Acyclic but mixed semantics** | One node labelled `PROVED` still carries external assumptions; a validation branch is dead; edges mix logical dependency with "supports" links. |
| External Lean replay | **OPEN / not performed** | No external Lean was built or replayed; only report metadata/tree evidence was checked (QED3 pin, tree counts, licence files). Replay prerequisites recorded in §5. |
| Credit/licence ledger | **Accurate** | Shoal, an external public claim pin, Alpöge-Sussman cite-only, Goldstein-Guevara Apache-2.0/3D scope, balaban-lean notice, etc. correctly recorded. |

No `the public repository` files were edited; the public candidate is submitted through the release pipeline for the permanent integrator (session `ses_d61cdc912ffefxY4f4L6SYnedJ`).

---

## 1. Exact arithmetic findings

### 1.1 Product-Gaussian `kappa` is mislabelled (medium; PROVED / COUNTEREXAMPLE to finite-`n'` identity)

The Opening-39 exact-check script (`verify_cores.py` §F) labels
`kappa = 1 / (4 n'^2 + 2 n')` and checks `kappa*n'^2 = n'/(4n'+2) = 1/(2A)`.
That expression is the **undressed** weighted-leakage quotient
`Lambda = ||C^*g||^2 / A(g) = 1/[2 n'(2n'+1)]` (report §3.B; report §3),
not the dressed block leakage `kappa`. The corrected exact values are

\[
A = 2+\frac1{n'},\quad R_{\rm coh}=\frac23 n'^3,\quad
\Lambda=\frac1{2n'(2n'+1)},\quad
\kappa=\frac1{(2n'+1)^2},
\]
\[
\Lambda-\kappa=\frac1{2n'(2n'+1)^2}>0 .
\]

Numerical check: at `n'=4`, `Lambda=1/72` while `kappa=1/81` (the earlier
report value `1/49` is also wrong, per report). Both satisfy
`n'^2 * value -> 1/4`, which is why the leading limit check passed; the
finite-`n'` identity is false as labelled. This repeats the `Lambda` vs `kappa`
confusion corrected in report/136/295.

**Repair:** rename the checked quantity to `Lambda` (or `W`), add the exact
dressed check `kappa=1/(2n'+1)^2`, `kappa*n'^2=n'^2/(2n'+1)^2`, and the
difference identity; leading `n'^2` asymptotic `1/4` is unchanged. (`PROVED`.)

### 1.2 report `x_*` rational bracket off by one unit in the last digit (minor precision erratum)

report's exact check log (`report/checks.log`) proves
`271157/1e8 < x_*` and records the bisection
`x_* = 0.0027115718183142348941596861001220909`. The Opening-39 script tests
`delta_10 < 13/5000 < 271158/1e8 < delta_9` and labels `271158/1e8` as the
rational bracket for `x_*`. Exact comparison gives

\[
\frac{271157}{10^8}=0.00271157 < x_* = 0.002711571818\ldots
< 0.00271158=\frac{271158}{10^8}.
\]

Thus `271158/1e8` is **above** `x_*` (an upper-bracketing rational), not a
lower bound; the script never compares `x_*` itself. This is not load-bearing:
the separate checks `delta_10 < 13/5000`, `delta_10 > 1/8192`,
`delta_11 < 1/8192` are exact and reproduce (`PROVED`). Replace `271158` by
`271157` if claiming a lower bound, or label `271158/1e8` as an upper bracket.
(`PROVED` arithmetic.)

### 1.3 Independent confirmations (no defect found; PROVED arithmetic)

Re-derived independently in `redteam_checks.py` §R11:

- report Smith dyadic constants: `C*=1708/25`, `s*=2/137`, `qMax=C* s*=3416/3425`,
  closed form `delta_j = C*^{-1} qMax^{2^j}` for `j=0..6`, all `delta_j <= s*`.
- report: `Psi_*(13/5000) = 4510755686051960411795948830 / 315434892055266535668205698961`
  `< 2/137`; weights `(8,4,2,1)` sum `15`.
- report normalized pair: `alpha=3/2`, `beta=1`, `delta^2=1/4`, `alpha_D=5/4`,
  `kappa=1/6`.
- report 4×4 bracket endpoints reproduce published `g_lo`/`g_hi` fractions and
  strict gap `C_B^min(2)_hi < 2 < (beta+deltaSq/(2-alpha))_lo`.
- Purity-bootstrap threshold `1/(2(2^D-1)^2)`: `D=4 -> 1/450`, `D=3 -> 1/98`.

Local Lean tree counts also match the audit log: 90 `.lean` files, 26,260
lines, 3 banned-token hits in 2 draft/target files (`report/Target.lean`,
`ChallengeV02/YMChallengeV02.lean`), no banned hits in the listed PROVED-core
files. These counts are finite static facts, not a kernel replay.

---

## 2. Verification-gate defects (PROVED by reproduction / COUNTEREXAMPLE witnesses)

Each item below was reproduced in `redteam_checks.py`; fixtures are in
`fixtures/lean/` and kernel output is in `kernel_bypass.log`.

| ID | Severity | Defect | Reproduction | Repair |
|---|---|---|---|---|
| **G1** | High | `audit_lean.py` exits 0 despite banned-token violations, manifest mismatch, or parse errors; `run_all.py` therefore prints `RUN_ALL PASS` on a tampered tree | R4: manifest verify reports `FAIL mismatches=1`, exit 0; R5: `sorry` tree prints `VIOLATION`, exit 0; R13: unterminated string yields `errors=1`, `violations=0`, exit 0 | Make any violation / mismatch / parse error / malformed axiom line fail the gate; allow only explicit draft allowlist paths |
| **G2** | High | Manifest verification in `run_all.py` is circular: `--write-manifest` and `--verify-manifest` target the same file in one invocation, and `audit_lean.py` processes write before verify; manifest covers only `.lean` files under `YM` | R4: write+verify PASS is tautological; separate tampered verify fails but is non-gating | Write manifest once, verify in a separate later invocation; cover `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`, scripts; fail on mismatches/extra files |
| **G3** | High | `strip_lean` treats the `"` inside char literal `'"'` as opening a string, hiding the next line containing `axiom cheat_char : False`; scanner reports 0 violations while Lean accepts the axiom | R1 + R14: scanner 0 violations; Lean exit 0, `#print axioms bad_char` → `[cheat_char]` | Proper Lean lexer: char literals, raw strings, nested comments, interpolated strings; or use kernel-exported declarations |
| **G4** | High | `sorryAx False false` compiles and `#print axioms` shows `[sorryAx]`, but `\bsorry\b` misses `sorryAx`; axiom-log layer catches `sorryAx` only if a well-formed line is present, yet there is no coverage check (empty log or one unrelated clean entry exits 0) and malformed lines (`malformed=1, bad=0`) do not fail | R2, R6, R14 | Ban `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`; require log entries for the exact advertised theorem set plus a negative-control theorem; require every entry well-formed; fail on zero entries/missing target |
| **G5** | Medium | Declaration regex misses Unicode/guillemet names: fixture with 2 real theorems counts 1 (`«hidden_unicode»` missed) | R3 | Use Lean parser/token stream; at minimum allow quoted/Unicode identifiers and cross-check declaration count against `#check`/environment export |
| **G6** | Medium | `check_routes` accepts any nonempty self-reported strings as `challenge`/`build`/`replay`; no second-party, timestamp, commit pin, or independence field | R13 | Typed route records: `{commit, actor, machine, timestamp, command, returncode, log_sha256, second_party: bool}`; fail absent independence for release claims |
| **G7** | Low | `kernel_check.log` has the header/format of an earlier `kernel_check.py` version (`single-file kernel check` / lowercase `target:`), while current script prints `single-file kernel checks (read-only, no lake build)` / `TARGET:`; `run_all.py` never runs `kernel_check.py`; default target is only `SDPIGram.lean` | R10 | Regenerate logs with current script; run kernel checks in `run_all.py` or clearly mark optional; include earlier working reports/report cores |

**Shoal-style release-gate recipe (repair):** freeze all served files and toolchain in a manifest written once; in a separate verify step hard-fail on any mismatch/extra/banned token/parse error; require `#print axioms` coverage for every advertised theorem plus a `sorryAx` negative control; separate challenge/build/replay verdicts with actor/machine/commit/hash; check target theorem names against the frozen statement; never let a green exit code occur when nothing was checked (cf. Shoal issue #8 lesson).

---

## 3. Statement fidelity vs the WP0 checklist

**Finding S1 (medium; PROVED by direct comparison).** The audited package labels its 12-item matrix (Q1-Q12) as the "WP0 statement-fidelity matrix". The canonical WP0 gate in `TARGET.md` §4 has **8** questions:

1. formal "compact simple gauge group" matches the standard Lie-theoretic notion;
2. Wightman/OS axioms at least as strong as standard (exact axiom list);
3. field correspondence to gauge-invariant local polynomials in `F` and covariant derivatives;
4. short-distance asymptotic-freedom / OPE / stress-tensor content;
5. mass gap as a spectral statement about `H`, with clustering consequence derivable;
6. non-triviality (not a generalized free field) encoded;
7. correct quantifiers/uniformity in `G`, `a→0`, infinite volume, `Δ`;
8. provenance: no definition only from the squad proving the theorem; independent fidelity check.

The 12-item matrix omits canonical items 4 (AF/OPE/stress-tensor) and 8 (provenance), weakens item 1 to "gauge group specified", and folds proof-audit properties (Q10/Q11: no sorry/axiom, replay) into the same matrix. It also assigns `pass` to some statement-only objects without machine linkage. **Repair:** rename the 12-item table as an "extended external-source audit matrix" and add a separate 8-item canonical WP0 mapping (with `partial/fail/open` entries); keep the WP0 gate status `OPEN` until a frozen Lean challenge exists. Canonical item 4/8 substatus for every external source: `not audited here` or `reported` per report; do not mark `pass` without primary statement inspection.

**Finding S2 (low; PROVED).** The package's consumer-DAG note says "14 sources"; the generated ledger actually contains **15** sources (including the local draft challenge). Fix count and regenerate.

**External integration checked against report (no defect):** an external public claim October package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/gap) is stated correctly; Alpöge-Sussman is cite-only (no licence; no files copied); Goldstein-Guevara scalar QED3 is explicitly 3D abelian Higgs, not 4D pure YM; Shoal issues #8/#11 credited; no source is reported as a 4D continuum mass-gap proof (`OPEN`).

---

## 4. Consumer DAG findings

- **PROVED with assumptions:** node `w25_equivalence` is labelled `PROVED` but carries nonempty assumptions (quoted Smith Prop. 4.36/Thm. 4.8 and v4 Lemma 34/PSTS positivity). `validate_dag` only requires assumptions on `PROVED-CONDITIONAL` nodes, so this slips through. Relabel `PROVED-CONDITIONAL` (or split algebra from quoted external inputs).
- **Dead validation branch:** `validate_dag` contains `if scan_summary is not None: pass`; main calls `validate_dag(dag, None)` and later reimplements file checks against `lean_audit.json`. Remove dead code and route the real scan into the validator.
- **Label misuse:** `w37_351_fidelity` (a ledger/transcription check) is labelled `PROVED`; label it `LEDGER`/`AUDIT` and reserve `PROVED` for Lean-checked or exactly re-derived mathematics.
- **Edge semantics:** edges mix dependency with "supports" links, e.g. `w4b_purity -> w4b_twist` ("shared transfer-purity setup") and `w37_351_cores -> w37_351_audit` ("independent arithmetic support for audit claims"). Type edges as `depends_on` vs `reproduces/supports`; only `depends_on` edges should carry transitivity/cyclic-dependency weight.
- **Completeness:** `open_Clay` is fed only by `open_E` and `open_H2`; its assumptions also mention construction/OS reconstruction, uniqueness and non-triviality, for which no nodes exist. Add explicit `OPEN` nodes or narrow the clause list.
- **No circularity found:** the directed graph is acyclic (21 nodes, 18 edges at audit time) and no node claims `open_Clay` is proved; the substantive caveats (`HasLimitBridge` vacuous, `report/Target` placeholder sorrys, `Theorem_10_18` `sSup` defect) are inherited correctly from the prior fidelity audit.

---

## 5. External Lean replay and credit ledger

**Replay status: `OPEN` (not performed by the Opening-39 package or this audit).**
Verified from report raw evidence (read-only): `marikgoldstein/qed3-mass-gap` tree JSON has 441 entries, 396 `.lean` files, `truncated=false`, `sha=ae798153b56caf21b5efdfac843fa8aeece07744`; `LICENSE` and `lean/Balaban/LICENSE` are present. Repository README states: Lean 4 `v4.35.0-rc2`, 396 files ≈194,300 lines, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`, no hypotheses; build command `cd lean && lake exe cache get && lake build`; scope is 3D abelian Higgs / scalar QED3, not 4D pure YM. This audit did not clone or build it: the shared Lean workspace is `v4.37.0-rc2`, disk space is constrained, and external building was outside this slot's scope.

**Replay plan (when resources allow):**
1. Clone at the pinned commit and verify tree hash/count and licence files (`LICENSE`, `lean/Balaban/LICENSE`; keep attribution).
2. Use an isolated Lean `v4.35.0-rc2` toolchain/cache; run `lake build`; record wall time, exit code, machine/actor.
3. Locate `lean/README.md` advertised theorem(s) (e.g. `RK.mainThmK`), run `#print axioms` for each; require only `{propext, Classical.choice, Quot.sound}` and no `sorryAx`/extra axioms; compare printed statements to Theorem 1.1 of `paper/mass_gap_abelian_higgs_3d.pdf`.
4. Record a second-party rerun and report as adjacent-dimension evidence only (`CLAIMED`/replayed 3D abelian Higgs; never a 4D pure-YM proof).

**Credit lines (required):** Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only; no licence file; files not copied); M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2, 2611.00369v2 CC-BY-4.0) and S. Armstrong, `scottnarmstrong/balaban-lean` (Apache-2.0); Bharat G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Colin Bundschu, `ColinBundschu/mass-gap` (Apache-2.0); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0); AIdevsmartdata `yang-mills-lean-statement` (Apache-2.0); A. R. Cohen, *One phase or many?* (cite only); arhancanli and rStation preprints (no licence; cite only); KITP Yang-Mills Working Group statements 3 and 4.

---

## 6. Submission status, blockers and exact commands

- **Public submission:** `research/EXISTENCE_LEAN_REDTEAM.md` via `python3 the release process/submit_public.py --wave report --slot report --theme existence ...` (private inbox; permanent integrator reviews/applies/pushes; `the public repository` untouched by this slot).
- **Reproduction in this slot:** `python3 redteam_checks.py` → 26 CONFIRMED / 0 UNEXPECTED; optional Lean kernel fixture check (`kernel_bypass.log`).
- **Blockers / OPEN:** (i) none of the defects above changes the actual 4D Wilson wall status (`OPEN`); (ii) external Lean replay not performed (needs isolated toolchain/disk/second party); (iii) repairs are specified here but not applied to the sibling package (read-only rule); the permanent integrator or package author should patch `audit_lean.py`, `run_all.py`, `verify_cores.py`, `fidelity_dag.py`, `kernel_check.log` and re-run.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
