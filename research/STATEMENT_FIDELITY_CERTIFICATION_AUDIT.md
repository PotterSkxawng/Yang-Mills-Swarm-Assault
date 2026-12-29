# Statement-fidelity certification audit of the public Lean workspace and public claims

**Integrator card**

- **Exact claims / labels:**
  1. `COUNTEREXAMPLE` (public policy claim): `docs/FORMALIZATION.md:27` states that source files avoid `sorry`, custom `axiom` declarations, and `native_decide`. An exact comment/string-aware scan of the public Lean tree finds (a) 3 code-level `sorry` occurrences in 2 disclosed placeholder files (`YM/ChallengeV02/YMChallengeV02.lean` theorem `yangMillsExistenceAndMassGap`; `YM/report/Target.lean` theorems `continuum_spectral_gap_of_BPloc`, `mass_gap_of_nontrivial_continuum_limit`) and (b) 3 code-level `native_decide` uses in the stray root file `lean/earlier report.lean` (not in the 133-file `YM` library and not in the documented module map). The arithmetic statements in that stray file are true (verified by exact Python big-integer arithmetic), but `native_decide` introduces compiler-trust local axioms and violates the stated policy. Total `.lean` files = 134 (133 under `lean/YM` + 1 root file); 0 code-level custom `axiom`/`opaque`/`unsafe` declarations.
  2. `COUNTEREXAMPLE` (finite-group scope witness) + `OPEN` (Clay scope): the Lean class `YM.report.CompactSimpleGroup` (`YM/report/Definitions.lean:98-111`) has fields admitting the finite abelian group `Z/2` with discrete compact topology, counting Haar measure, and faithful unitary regular 2x2 representation (exact witness below). It has no `ConnectedSpace`, Lie/simple, or representation-continuity field; thus theorems under `[CompactSimpleGroup G]` are not Clay-scope compact-simple-group theorems. `YM/report/Target.lean` still calls its two `sorry` placeholders "the exact §3.5 One Cube main target statements" (line 9) while lines 21-27 admit the required `StateZ4`/`hω` lattice-limit tie is missing. Flag any toy/finite-group/abstract-interface citation as a toy-to-Wilson overclaim.
  3. `PROVED` (exact interval computation) + `ERRATA`: the public archive has two distinct threshold functions with two distinct roots. `Phi_MAC(x)=2*sum_i 2^(3-i)*log(1+(exp(2^(3+i)x)-1)^2)` has `Phi_MAC(1/8192) in [2.30149097168501229600070e-4, 2.30149097168501229600070e-4]` and root bracket `Phi_MAC(9544/10^7) < 2/137 < Phi_MAC(9545/10^7)` (root `9.544279...e-4`, called `x_crit` in `research/MAC_REFEREE.md:39`). `Phi_*(x)=2*sum_i 2^(3-i)*log(1+(exp(3^i x)-1)^2)` has `Phi_*(1/8192) in [2.79425235232249479454891e-5, 2.79425235232249479454891e-5]` and root bracket `Phi_*(271157/10^8) < 2/137 < Phi_*(271158/10^8)` (root `0.002711571818...`, called `x_*` in `research/WALL_BRIDGES_CUBIC_BUDGET_SEPARATORS.md:30-35` and `x_crit*` in `ERRATA.md:16`). Cross-checks: `Phi_MAC(271157/10^8) > 2/137` and `Phi_*(9544/10^7) < 2/137`. Yet `README.md:126`, `RESULTS.md:10`, `STATUS.md:35`, and `docs/GLOSSARY.md:35` attach the symbol `x_crit = 2.711571818e-3` to MAC(2), while `MAC_REFEREE.md` uses `x_crit = 9.544279e-4`. This is a real notation/citation collision, not a numerical error.
  4. `PROVED` (static public claim audit) + `ERRATA`: `docs/FORMALIZATION.md` module map omits 19 of the 51 actual `YM` module directories (`C09CORE`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38E100`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`) and duplicates an earlier working report and an earlier working report; 33 public Markdown files still carry sanitizer-corrupted path tokens (138 `lean/YM/report/`, 136 `YM.report.`, 11 `report-NNN`); `YM/report/AxiomAudit.lean` still has bare unresolved imports `FluxSplit` and `PinnedCore`; and at the audit snapshot the README research-report count was off by one (794 claimed vs 795 Markdown reports excluding `INDEX.md`).
- **Scope:** read-only audit of the public snapshot at `2026-12-24T00:35:02Z` (Lean-tree SHA-256 `f162cfe850ac4dce8d70d1ddbc2a0d7ee25773280bf26d18429edd1f1ba18413`); pure Python 3 stdlib exact arithmetic and lexical analysis; no Lean build, no edit to the public tree. Prior kernel/build audits are cited where relevant; this audit does not rerun them.
- **Constants:** total `.lean` files 134; under `YM` 133 across 51 module directories; code sorry 3 in 2 files; code `native_decide` 3 in 1 root file; custom `axiom`/`opaque`/`unsafe` 0; `Phi_MAC(1/8192)` and `Phi_*(1/8192)` values and root brackets exactly as above; `2/137 = 0.0145985401459854...`.
- **Files:** `REPORT.md`; reproducible audit script `fidelity_audit.py`; output log `audit.log`; machine-readable `fidelity_report.json`.
- **One-line public summary:** Exact statement-fidelity audit finds a stray `native_decide` file contradicting the public axiom-policy claim, a finite-group witness showing `CompactSimpleGroup` is not Clay-scope, a certified `x_crit`/`Phi_*` notation collision, and stale module-map/path claims; all actual-Wilson claims remain `OPEN`.
- **Opening exploited:** previous statement-fidelity findings (placeholder `Target`, `CompactSimpleGroup` simplicity gap, `Phi_MAC` vs `Phi_*` distinction, sanitizer path corruption) plus exact rational-interval root certification and an exact finite-group/finite-integer testbed.
- **Ledger item moved:** statement-fidelity audit moved from `OPEN` to an explicit evidence-backed verdict: 6 PASS and 8 FAIL checks, with 4 actionable public-claim errata categories and 1 finite-group scope flag; no actual Wilson theorem is claimed or implied.

---

## 1. Method and exact testbeds

`fidelity_audit.py` is deterministic and pure Python 3 stdlib. It reads the public tree only and performs:

1. **Comment/string-aware Lean lexical scan** (nested block comments, line comments, strings; no regex false positives from comments) for `sorry`, `admit`, `native_decide`, custom `axiom`, `opaque`, `unsafe`, declaration counts, file/directory counts, import resolution, and local-import cycles.
2. **Exact finite-group witness testbed** for `YM.report.CompactSimpleGroup`: `Z/2` with elements `{0,1}`, addition mod 2, discrete compact topology, counting Haar measure, and matrices `rep(0)=I_2`, `rep(1)=[[0,1],[1,0]]` over exact rationals. Every `CompactSimpleGroup` field is checked exactly.
3. **Exact big-integer arithmetic testbed** for all theorem statements in `lean/earlier report.lean` (`fact`, `cubeFamily`, `12*(6*3*2^5)*6^12`, comparisons against `3*5^(6k-1)` for `k=4,5,6,7`, and `Ldeg2` identities).
4. **Exact rational-interval transcendental testbed** (2^360 dyadic endpoints, outward rounding; soundness of exp/ln intervals as in the prior certification engine) evaluating `Phi_MAC` and `Phi_*` at `1/8192` and at the rational root brackets, comparing strict interval endpoints to `2/137` with exact integer arithmetic.
5. **Public-document claim extraction:** parses count claims, module-map groups, `x_crit` occurrences, and sanitizer-broken path tokens in top-level docs and `research/*.md`.

Reproduce in the private working directory: `python3 fidelity_audit.py` (public artifacts are `audit.log` and `fidelity_report.json`). The run recorded here printed `Snapshot UTC: 2026-12-24T00:35:02Z` and Lean hash `f162cfe850ac4dce8d70d1ddbc2a0d7ee25773280bf26d18429edd1f1ba18413`.

## 2. Check results (6 PASS / 8 FAIL)

| ID | Status | Exact result |
|---|---|---|
| C01 Lean inventory | PASS | 134 total `.lean`; 133 under `lean/YM`; 51 `YM` module directories; 41,363 lines |
| C02 `sorry` policy claim | FAIL | 3 code-level `sorry` in 2 files, all declared placeholders (listed above); `docs/FORMALIZATION.md:27` literally says source files avoid `sorry` |
| C03 `native_decide` policy claim | FAIL | 3 code-level `native_decide` in root `lean/earlier report.lean` lines 20, 25, 31; not in `YM` library; policy claim false |
| C04 custom axioms | PASS | 0 `axiom`/`opaque`/`unsafe` declarations; 1,772 theorems + 787 lemmas + 794 defs |
| C05 import resolution | FAIL | `YM/report/AxiomAudit.lean` imports `FluxSplit` and `PinnedCore` (both unresolved; correct modules are `YM.report.FluxSplit`, `YM.report.PinnedCore`) |
| C06 finite Z/2 class witness | PASS | Z/2 satisfies all 11 parsed `CompactSimpleGroup` fields; not connected, abelian, 2 elements |
| C07 Clay class scope | FAIL | Missing `ConnectedSpace`, Lie/simple algebra, and representation-continuity fields; class name/docstring overclaims Clay scope |
| C08 stray Core theorem truth | PASS | All exact integer theorem statements in root `lean/earlier report.lean` are arithmetically true: `15045919506432 = 15045919506432 > 3*5^17`, `cubeFamily(4)=20446719959719867318272`, `cubeFamily(k)>3*5^(6k-1)` for k=5,6,7 |
| C09 `x_crit` MAC root | PASS | `Phi_MAC(9544/10^7) < 2/137 < Phi_MAC(9545/10^7)` certified |
| C10 `x_*` Phi_* root | PASS | `Phi_*(271157/10^8) < 2/137 < Phi_*(271158/10^8)` certified |
| C11 Phi functions distinct | PASS | `Phi_*(1/8192) < Phi_MAC(1/8192)`; `Phi_MAC(0.00271157) > 2/137`; `Phi_*(0.0009544) < 2/137` |
| C12 document counts | FAIL | Lean counts 133/51 match `YM` scope, but total `.lean` is 134 due to root stray; README research count 794 vs actual 795 Markdown reports (excluding `INDEX.md`) at snapshot |
| C13 module map | FAIL | Omits 19 of 51 actual group directories; duplicates an earlier working report, an earlier working report |
| C14 public path corruption | FAIL | 33 public Markdown files contain 138 `lean/YM/report/`, 136 `YM.report.`, 11 `report-NNN` tokens; existing audit already flagged this sanitizer defect |

## 3. Finding F1 - public axiom/native_decide claim contradicted; stray root file

`docs/FORMALIZATION.md:27-28` says: "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." Exact scan (comments/strings removed) contradicts this literal statement:

- `YM/ChallengeV02/YMChallengeV02.lean` line 625: `theorem yangMillsExistenceAndMassGap : YangMillsTarget := by sorry` (declared draft target placeholder).
- `YM/report/Target.lean` lines 57 and 75: placeholders `continuum_spectral_gap_of_BPloc` and `mass_gap_of_nontrivial_continuum_limit` (declared "NOT PROVED").
- `lean/earlier report.lean` lines 20, 25, 31: `tripled_cube_counterexample_B`, `cubeFamily_k4`, `cubeFamily_k5_k7` end in `by native_decide`. The file is outside `lean/YM/`, is not counted in the 133-file library or module map, and has 3 occurrences. All 6 theorem statements are exactly verified true by big-integer arithmetic in the audit testbed, so this is a proof-policy/axiom-trust defect, not a false arithmetic statement.

Erratum/action: qualify the policy claim as "proved library modules avoid `sorry`/`native_decide` except the declared placeholders", and either remove the stray root file from the public tree or move it under the library with explicit policy-clean `decide` proofs and inclusion in counts and the module map. Prior kernel audit already recorded that `native_decide` introduces local compiler-trust axioms; no statement here is a Clay proof.

## 4. Finding F2 - finite-group counterexample to `CompactSimpleGroup` Clay scope

The parsed class fields in `YM/report/Definitions.lean:98-111` are: `isTopologicalGroup`, `haar_prob`, `haar_isProbability`, `haar_isHaar`, `N`, `hN`, `rep`, `rep_one`, `rep_mul`, `rep_unitary`, `rep_injective` (plus the extended type classes `Group`, topology, measurable, compact, T2, Borel, second-countable). Exact finite witness `G = Z/2`:

- group law: `0+0=0`, `0+1=1`, `1+0=1`, `1+1=0`; identity 0; inverse `a=a`; associative (checked on all 8 triples);
- discrete finite topology: compact, Hausdorff, Borel, second-countable; topological group (discrete);
- Haar probability: counting measure `mu(0)=mu(1)=1/2`, probability and Haar;
- `N=2>0`; `rep(0)=I_2`, `rep(1)=[[0,1],[1,0]]`; `rep(a+b)=rep(a)rep(b)` for all 4 pairs; both matrices unitary; injective (`I_2 != P`);
- but `{0}` is nonempty clopen, so `Z/2` is not connected; it is finite abelian, hence not a compact simple Lie group.

Therefore any declaration assuming only `[CompactSimpleGroup G]` is not a statement about the Clay/actual-Wilson gauge group. `YM/report/Target.lean:9` calls the two placeholders "the exact §3.5 One Cube main target statements", while lines 21-27 state that the required `StateZ4`/`hω` torus-limit tie is omitted. Both placeholders are `sorry` (not proved). Label: `COUNTEREXAMPLE` to the class-name/Clay-scope reading; `OPEN` for the actual target. Action: rename/split the interface (e.g. compact group with faithful rep) or add connected/Lie/simple/continuity fields; keep Target placeholders explicitly labelled as weakened abstract surrogates, not exact §3.5 or Clay statements.

## 5. Finding F3 - certified `x_crit` / `Phi_*` notation collision

Exact interval computations at scale `2^360` (strict rational endpoint comparisons against `2/137`):

| Function | Value at `1/8192` | Certified root bracket | Common name |
|---|---:|---|---|
| `Phi_MAC(x)` (`2^(3+i)` exponents) | `[2.30149097168501229600070e-4, 2.30149097168501229600070e-4]` | `Phi_MAC(9544/10^7) < 2/137 < Phi_MAC(9545/10^7)`, root `9.544279...e-4` | `x_crit` in `research/MAC_REFEREE.md:39`, `x_crit` earlier linear threshold in `ERRATA.md:17` |
| `Phi_*(x)` (`3^i` exponents) | `[2.79425235232249479454891e-5, 2.79425235232249479454891e-5]` | `Phi_*(271157/10^8) < 2/137 < Phi_*(271158/10^8)`, root `0.002711571818...` | `x_*` in `research/WALL_BRIDGES_CUBIC_BUDGET_SEPARATORS.md:30-35`, `x_crit*` in `ERRATA.md:16` |

Cross-evaluations certify the functions do not share a root: `Phi_MAC(271157/10^8) > 2/137` and `Phi_*(9544/10^7) < 2/137`. Public claim collision: `README.md:126`, `RESULTS.md:10`, `STATUS.md:35`, and `docs/GLOSSARY.md:35` state MAC(2) sharp threshold `x_crit = 2.711571818e-3` (the `Phi_*` root), while `research/MAC_REFEREE.md:39,433,460` defines `x_crit = 9.5442790266e-4` for `Phi`. The numbers are each valid for their own function; the symbol and citation are not. Action: use `x_crit` only for the `Phi_MAC` root and `x_*`/`x_crit*` for the `Phi_*` root (or rename consistently); update top-level summaries and `ERRATA.md` to say explicitly which function each names.

## 6. Finding F4 - module map, sanitizer path corruption, import and count defects

- **Module map:** `docs/FORMALIZATION.md` says 133 files across 51 module groups (which matches the `YM` tree), but its table lists only 32 distinct group names; it omits 19 actual directories (`C09CORE`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38E100`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`) and repeats an earlier working report and an earlier working report. (The map table also has no entries for the stray root file.)
- **Sanitizer path corruption:** 33 public Markdown files still contain `lean/YM/report/` (138 occurrences), `YM.report.` (136), or `report-NNN` (11). These are broken module paths/citations, e.g. the public Lean fidelity audit's scope names and many research reports. This is a public-claim fidelity defect, not just a link issue.
- **Import defect:** `YM/report/AxiomAudit.lean:1-2` has bare `import FluxSplit` / `import PinnedCore`; the public tree resolves modules under `YM.*`, so these two imports are unresolved.
- **Count drift:** total `.lean` = 134 vs 133 claimed (stray root file); at snapshot README research count 794 vs 795 actual Markdown files excluding `INDEX.md` (a live count updated by the integrator may change this one; record snapshot hash in `fidelity_report.json`).
- **Old trunk note:** the previous vacuous `HasLimitBridge` issue in `YM/report/Target.lean` is witnessed/repair-documented by the current `YM/report/{LimitBridge,Negative,Positive}.lean` modules (old predicate still trivially inhabited, refined predicate non-vacuous and false for trivial tuning); this is not counted as a new failure here, but the old module docstring should keep the caveat visible.

## 7. Actual-Wilson scope verdict

Nothing in this audit proves or refutes actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `(E)`, or any Clay target. The proved results here are finite exact arithmetic, a finite-group counterexample to a class-scope reading, static public-claim checks, and exact rational-interval root brackets. Labels: policy/scope/map findings `COUNTEREXAMPLE`/`PROVED` static audit; root brackets `PROVED` exact computation; actual 4D SU(2) Wilson and Clay targets `OPEN`. Any citation of the abstract `CompactSimpleGroup` interface, the `YM/ChallengeV02` draft `sorry`, or finite-group/toy testbeds as an actual-Wilson theorem is a toy-to-Wilson overclaim and must be rejected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
