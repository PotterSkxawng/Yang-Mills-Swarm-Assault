# Integrator card

- **Exact claims and labels:**
  1. **Machine-checked scope firewall and closure algebra (`PROVED`, Lean 4, core only).** Over the six-label verdict set (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`) and five scope tags, a valid integrator card that claims a closed global row must carry `PROVED` label, actual-Wilson scope, and no OPEN premise/leaf. Formally: for every card `c`, `c.premisesOpen = true -> c.valid = true -> c.closesG = false` (`valid_blocks_open`), and `c.valid = true -> c.closesG = true -> c.label = proved ∧ c.scope = actualWilson ∧ c.premisesOpen = false` (`valid_closes_requires`). The three-state closure meet (`openLeaf` absorbing, `conditional`, `closed` identity) is proved commutative, associative, idempotent with `closed` identity; an `openLeaf` member forces the finite fold to `openLeaf` (`foldMeet_open_mem`), and any card list containing an OPEN-premise card has closure state `openLeaf` (`closure_open_if_any_open`), so a closed closure has no OPEN member (`closure_closed_no_open`).
  2. **Finite 24-row global-status certificate (`PROVED`, kernel `decide`, axiom-free).** The 24 report global rows G1..G24 are encoded in order with status `OPEN`: length 24, identifiers 1..24, all statuses `OPEN`, closed-row filter empty, closed-row count 0 (`w51GlobalRows_length`, `w51GlobalRows_ids`, `w51GlobalRows_all_open`, `w51_no_closed_row`, `w51_closed_row_count`). This is a finite snapshot of the report live ledger, not a claim that future waves cannot close a row.
  3. **Representative card-registry firewall check (`PROVED`, kernel `decide`, axiom-free).** An 11-card registry extracted from the campaign verdict cards is all valid, none closes a global G-row, exactly 3 cards are actual-Wilson `PROVED` scoped results, and an explicit OPEN actual-Wilson blocker is present (`registry_all_valid`, `registry_no_g_closed`, `registry_length`, `registry_scoped_actual_wilson_proved`, `registry_has_open_blocker`). An OPEN model-class card claiming `closesG` is rejected (`badPromotion_rejected`), and a nominal `PROVED`/actual-Wilson card with an OPEN premise claiming `closesG` is rejected (`promotedFromOpen_rejected`, `proposed_promotion_blocked`).
  4. **Exact rational public-card constants (`PROVED`, Lean 4 + `CERTIFIED EXACT` independent fractions).**
     - C05 leading-order coarse-plaquette trial at `n'=4`: `N=120`, `D=7`, `R=120/7`, corrected BASE `L=1/80`, `W=3/224`; `n'=6` cross-check `N=585`, `D=57/4`, `R=780/19`; stale `7/576`, `5/384` and wrong `15/11` are separated.
     - C06 quartic ordered-limit constants: `A_ord(2)=256/81`, `A_ord(4)=4096/2401`, quartic cap at `n0=2` is `81/256`, `x(2)=64/81`, `Gamma_bd(2)=19648/19683`, `Gamma_bd(4)=1909504/17294403`; cubic `64/27`, `27/64` are separated.
     - C08 corrected zero-coupling margin: `1+2/4=3/2` vs stale `(1+1/4)^2=25/16`, with overcount gap `25/16 = 3/2 + 1/16` (`c08_gap4`); anchor counts `n^3(n+2)=32,135,384,5120` for `n=2,3,4,8`; separator `9/64` at `(b,m)=(2,1/2)`; ceiling `9/16`.
     - C15 Carleson tower catalogue at `r=1/2`: geometric yield `2`, block-geometric yield `4`.
  5. **Axiom, `sorry`, and statement-fidelity audit (`CERTIFIED EXACT`).** `C24Core.lean` imports only `Init`, compiles with the pinned core Lean 4 toolchain (`rc=0`, zero warnings), has zero occurrences of `sorry|admit|axiom|opaque|native_decide|unsafe` in code, and all 55 exported theorems compile with `#print axioms` showing only standard kernel axioms (`propext`, `Classical.choice`, `Quot.sound`) or no axioms (17 theorems are axiom-free, including all five 24-row status theorems and all five registry-invariance theorems). `audit_lean.py`: 14 PASS / 0 FAIL including six read-only source line-lock groups; `certify.py`: 50 PASS / 0 FAIL including exhaustive finite-domain firewall/lattice checks and 5/5 corruption controls rejected.
  6. **Actual 4D SU(2) Wilson status (`OPEN`).** No actual-Wilson G-row is closed; all 24 report global rows remain `OPEN`. No model-class, finite-testbed, leading-order, or conditional result is promoted to an actual 4D SU(2) Wilson theorem, and no claim is made beyond the rational/finite synthesis core and the exact constants listed above.
- **Scope:** finite verdict/scope firewall algebra, finite 24-row status table, representative 11-card registry invariants, and exact rational constant identities only. Analytic proofs, operator estimates, and all actual-Wilson G-rows are outside this formalization and remain OPEN.
- **Constants:** C05 `120, 7, 120/7, 1/80, 3/224` (`n'=4`), `585, 57/4, 780/19` (`n'=6`), stale `7/576, 5/384`, rejected `15/11`; C06 `256/81, 4096/2401, 81/256, 64/81, 19648/19683, 1909504/17294403`, rejected cubic `64/27, 27/64`; C08 `3/2` vs `25/16`, gap `1/16`, anchors `32,135,384,5120`, `9/64`, `9/16`; C15 `2, 4` at `r=1/2`; 24 global rows all OPEN; registry 11 cards, 3 scoped actual-Wilson PROVED, 0 G-closures.
- **Files:** `C24Core.lean` (core Lean 4 source, 55 theorems); `audit_lean.py` + `lean_audit.log` (source scan, compile, `#print axioms`, line-locks: 14 PASS / 0 FAIL); `certify.py` + `checks.log` (independent exact certification: 50 PASS / 0 FAIL); `C24CoreAudit.lean` (generated `#print axioms` audit copy); `STATEMENT_FIDELITY.md` (declaration-by-declaration source map and non-claims); `REPORT.md`.
- **One-line public summary:** A machine-checked Lean 4 scope firewall, 24-row all-OPEN status certificate, representative card-registry check, and exact rational constant identities for the report synthesis dossier, with every actual 4D SU(2) Wilson G-row left OPEN.
- **Opening exploited:** report live ledger (all 24 global rows OPEN), the report campaign verdict cards and exact rational public-card constants (C05 leading-order trial, C06 quartic ordered-limit constants, C08 corrected margin/anchors/separator, C15 tower catalogue), and the prior Lean audit template; no machine-checked synthesis firewall, 24-row status certificate, or consolidated exact rational card-constant core existed.
- **Ledger item moved:** Campaign C24 synthesis items L1/L2/L3: the finite verdict/scope firewall, 24-row all-OPEN certificate, representative registry invariants, and exact rational public-card identities move from prose ledger claims to `PROVED` Lean 4 plus `CERTIFIED EXACT` independent checks. No actual-Wilson G-row is promoted; all 24 remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

**Opening exploited.** The report live ledger records 24 global bottlenecks G1-G24, all `OPEN`. The campaign verdict cards record scoped accepted results, including exact rational constants in the C05 leading-order trial, the C06 quartic ordered-limit cap, the C08 corrected zero-coupling margin, and the C15 Carleson tower catalogue. The synthesis lanes need a machine-checkable guarantee that (i) an OPEN actual-Wilson leaf cannot be promoted into a closed G-row by a valid integrator card, (ii) all 24 global rows are in fact OPEN in the dossier snapshot, and (iii) the load-bearing public-card rational constants re-derive exactly and separate from their superseded stale values. None of these three finite/rational cores was previously machine-checked in Lean 4.

**Result.** `C24Core.lean` compiles with core Lean 4 (`Init` only) at `rc=0` with zero warnings and proves:
- the six-label/five-scope card firewall and its soundness theorems;
- the three-state closure meet lattice laws and OPEN-leaf absorption;
- the 24-row all-OPEN global-status certificate and its count/length/id theorems;
- the representative 11-card registry invariants and rejection of two invalid G-closure promotions;
- all listed C05/C06/C08/C15 exact rational identities, stale-constant separations, and anchor counts.

`audit_lean.py` confirms zero forbidden source constructs, all 55 exported theorems' `#print axioms` restricted to standard kernel axioms or none, no `sorryAx`/`ofReduceBool`, and six read-only source line-lock groups (`14 PASS / 0 FAIL`). `certify.py` independently re-derives every rational identity with exact fractions, exhaustively checks the 120-card firewall domain and 40 closure-list patterns, parses the concrete 24-row table and 11-card registry from the Lean source, checks the fidelity table covers all 55 Lean theorems, and rejects 5/5 corruption controls (`50 PASS / 0 FAIL`).

**Ledger status change.** The C24 synthesis core items L1/L2/L3 move from prose/registry status to a `PROVED` Lean 4 finite core plus `CERTIFIED EXACT` independent verification. The actual-Wilson status statement is unchanged: every G-row remains `OPEN`; no toy, model-class, finite-testbed, conditional, or leading-order result is upgraded to an unconditional actual 4D SU(2) Wilson theorem.

## 2. Formalization (`C24Core.lean`)

The file imports only `Init` and uses `Nat`, `Rat`, `List`, and three small inductive types.

1. **Verdict and scope types.** `Label` has exactly the six permitted constructors (`proved`, `provedConditional`, `proofSketch`, `numerical`, `counterexample`, `open`). `Scope` has `actualWilson`, `finiteTestbed`, `modelClass`, `adjacentDim`, `conditional`. `Card` carries `id`, `label`, `scope`, `premisesOpen`, `closesG`.
2. **Firewall.** `Card.valid c := (!c.closesG) || ((!c.premisesOpen) && (c.label == proved) && (c.scope == actualWilson))`. `valid_blocks_open` proves that an OPEN premise forces `closesG = false` for any valid card; `valid_closes_requires` gives the converse characterisation. `no_promotion_from_open` states the implication form.
3. **Closure lattice.** `NodeState.meet` has `openLeaf` absorbing, `conditional` dominating `closed`, and `closed` as identity; `meet_comm`, `meet_assoc`, `meet_idem`, `meet_closed` are proved by exhaustive constructor cases. `foldMeet` folds a list with empty meet `closed`. `foldMeet_open_mem` proves any `openLeaf` member forces the fold to `openLeaf`; `foldMeet_eq_closed_iff` proves a fold is `closed` iff every member is `closed`. `closureState` maps OPEN-premise cards to `openLeaf` and others to `closed`; `closure_open_if_any_open` and `closure_closed_no_open` transfer the absorption law to card lists.
4. **24-row status certificate.** `GStatus` is `open | closed`; `w51GlobalRows` lists `(1, open)` through `(24, open)`. Five kernel-`decide` theorems certify length 24, identifiers 1..24 in order, all rows open, empty closed filter, and closed count 0. These theorems depend on no axioms.
5. **Representative registry.** `publicCardRegistry` lists 11 cards with ids 1..11. It includes three actual-Wilson `proved` cards (C01 fixed-slice ceiling, C05 leading-order trial, C06 quartic ordered limit), model-class/finite-testbed proved cards, a conditional consumer card with an OPEN premise, two counterexample cards, and one OPEN actual-Wilson blocker. All registry invariants are kernel-`decide`, axiom-free. `badPromotion` and `promotedFromOpen` encode invalid attempted closures and are proved rejected (`valid = false`).
6. **Exact rational identities.** Definitions `c05N`, `c05D`, `c05R`, `c05L`, `c05W`; `c06A`, `c06LambdaCap`, `c06X`, `c06Gamma`; `c08Correct`, `c08Wrong`, `c08Anchors`, `c08Sep`, `c08Ceiling`; `c15Geom`, `c15Block` encode the source formulas. All concrete evaluations and separations are proved over `Rat` using `simp`/`grind` (no `native_decide`). `c08_gap4` records the correctly oriented overcount gap `c08Wrong 4 = c08Correct 4 + 1/16` (i.e. `25/16 = 3/2 + 1/16`), matching the source statement that the stale `(1+1/n)^2` overcounts `1+2/n` by `1/n^2`.

## 3. Axiom, `sorry`, and statement-fidelity audit

- **Source scan:** after stripping comments and strings, zero matches for `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`. All 55 exported declarations are present as `theorem`/`def` with matching names.
- **Compilation:** both the generated `#print axioms` audit copy and the untampered source compile with the pinned core Lean 4 binary (`rc=0`, zero `warning:`/`error:`).
- **Axiom audit:** every exported theorem's `#print axioms` is either no axioms (17 theorems: all five 24-row status theorems, five registry-invariance theorems, three rejection/promotion theorems, four anchor-count theorems) or a subset of `propext`, `Classical.choice`, `Quot.sound` (remaining theorems; three firewall theorems use only `propext`). No `sorryAx` or `ofReduceBool` appears in any output.
- **Line-locks:** the audit script verifies the source ledger lines used: the 24 live-ledger lines for G1-G24 (`OPEN`), C05 lines 14/55/58, C06 lines 15/35/36/45, C08 lines 13/14/36, and C15 line 16. All line-locks pass.
- **Statement fidelity:** `STATEMENT_FIDELITY.md` lists each declaration's source line(s), exact statement, and what is deliberately not formalized (analytic proofs, operator/spectral/geometry results, and all actual-Wilson conclusions). `certify.py` confirms the fidelity table names all 55 Lean theorems.

## 4. Independent exact certification (`certify.py`)

- **Finite theorem exhaustive checks:** all 120 label × scope × premise × closure combinations; the firewall soundness and characterisation theorems hold on the full finite domain (61 valid cards, exactly 1 valid closing combination: `proved` + `actualWilson` + no OPEN premise + `closesG = true`). All 40 closure-state lists of length 0..3 satisfy `meet` laws, OPEN absorption, and the closed-iff-all-closed characterisation.
- **Concrete source extraction:** parses `w51GlobalRows` from the Lean source and checks 24 ordered ids all `open`; parses `publicCardRegistry` from the source and checks 11 cards, all valid under the Python mirror, zero `closesG`, 3 actual-Wilson `proved`, and one OPEN blocker.
- **Rational evaluations:** all C05/C06/C08/C15 identities agree exactly with `fractions.Fraction`.
- **Corruption controls (5/5 rejected):** substituting stale C05 `L=7/576`; flipping row 13 to `closed`; weakening the firewall to always accept; mutating a registry card to `closesG=true`; substituting the cubic C06 value `64/27`. Each mutation is caught.
- **Log:** `checks.log` records 50 PASS / 0 FAIL.

## 5. Non-claims and public scope

- This work proves only finite/rational statements about the verdict firewall, the 24-row report status snapshot, the representative 11-card registry, and listed exact rational constants.
- It does not prove any analytic estimate, transfer-matrix bound, spectral theorem, constructive-RG theorem, or mass-gap statement.
- It does not close any global bottleneck: all 24 rows G1-G24 remain `OPEN`; in particular all actual 4D SU(2) Wilson targets remain `OPEN`.
- The representative registry is not the canonical merged verdict table; it exists only to exercise the firewall invariants and no-G-closure checks on cited campaign verdict cards.

## 6. Reproducibility

- `C24Core.lean` is self-contained (`import Init`), with no Mathlib dependency. It was checked directly with the pinned Lean 4 core binary; it does not modify shared build artifacts.
- `audit_lean.py` uses only the Python standard library; it regenerates `C24CoreAudit.lean`, runs the pinned Lean binary on the audit copy and the source, and writes `lean_audit.log`.
- `certify.py` uses only the Python standard library (`fractions`, `itertools`, `re`, etc.) and writes `checks.log`.
- The public submission includes `REPORT.md` and `C24Core.lean` under the public Lean path; the internal audit scripts and logs are kept with the working dossier.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
