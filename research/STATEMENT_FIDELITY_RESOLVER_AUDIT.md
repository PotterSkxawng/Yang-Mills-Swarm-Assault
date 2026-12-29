# Statement-fidelity resolver: certified MAC(2) identifier audit and public errata

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (certified exact rational interval arithmetic; 14/14 checks PASS): the two MAC(2) envelopes `Phi_vol(x) = 2 sum_i w_i log(1+(e^{2^{3+i} x}-1)^2)` and `Phi_*(x) = 2 sum_i w_i log(1+(e^{3^i x}-1)^2)`, `w=(8,4,2,1)`, are distinct, satisfy `Phi_*(x) <= Phi_vol(x)` for every `x>0`, and have distinct exact target roots: `x_crit_vol in [0.0009544279026, 0.0009544279027]` solves `Phi_vol(x)=2/137`; `x_* in [0.002711571818314, 0.002711571818315]` solves `Phi_*(x)=2/137`. The linear `512x` bound has exact x-threshold `x_lin = 1/35072 = 2.851277...e-5`, and `512*(9.544279026e-4) = 0.488667... > 2/137 = 0.0145985...`. Also certified: `Phi_vol(1/8192) = 2.30149097...e-4 < 2/137`; `Phi_*(1/8192) = 2.79425235...e-5 < 2/137`; `R_* = 2 log(1/(64 x_*))/log(63/32) = 5.17079056271579...`; `2 log(548)/log(63/32) = 18.619091345656...`; `x_*/c > 22.213`.
  2. `COUNTEREXAMPLE` / line-locked contradiction findings (7): public headline identifier and citation conflation for the MAC(2) threshold; misclassification of the quadratic root `9.544279e-4` as a linear threshold in `ERRATA.md`; stale `beta^16` OPEN entry in `ERRATA.md` contradicting proven `beta^16` in `RESULTS.md`; `G2-rest` `beta_W=0.539` headline overclaim versus `PROOF SKETCH WITH GAPS` source labels; formalization-guide axiom/sorry/native_decide and file-count claims contradicted by the current Lean tree; stale/incomplete module map with unresolved bare imports; report-count/index drift. Each finding carries file:line evidence and a concrete repair.
  3. `PASS` (Clay/actual-Wilson scope audit): all top-level public entry points explicitly state that the Clay problem and the actual 4D SU(2) Wilson weak-coupling estimate remain open, and no public headline claims a Clay solution. A disclosed formal-scope caveat remains: `YM/report/Definitions.lean` class `CompactSimpleGroup` admits U(1)/finite groups, as the public Lean fidelity audit already records.
- **Scope.** Read-only audit of the public showcase tree at the hash-pinned snapshot recorded in `fidelity_audit.log`; pure Python 3 stdlib; no Lean build, no network, no edits outside this report's package. This is a statement-fidelity verdict and an exact arithmetic certificate, not a physics theorem: every actual 4D SU(2) Wilson target and Clay remain OPEN.
- **Constants.** `c=1/8192=1.220703125e-4`; `2/137=0.0145985401459854`; `x_lin=1/35072=2.85127737226e-5`; `x_crit_vol=9.5442790265896...e-4`; `x_*=0.0027115718183142...`; `Phi_vol(c)=2.301490971685...e-4`; `Phi_*(c)=2.794252352322...e-5`; `R_*=5.17079056271579...`; `ratio=18.619091345656...`; `x_*/c=22.2132...`.
- **Files.** `REPORT.md`; `fidelity_resolver.py` (reproducible resolver, pure stdlib); `fidelity_audit.log` (line-locked log with file SHA-256 prefixes); `fidelity_audit.json` (machine-readable certificates and findings).
- **One-line public summary.** Certified exact interval arithmetic separates the two MAC(2) thresholds and a line-locked audit of public and Lean claims finds seven concrete statement-fidelity contradictions while passing the Clay no-claim check.
- **Opening exploited.** The earlier statement-fidelity adjudication of two certified `Phi` functions (root `9.544279e-4` versus `2.7115718e-3`), the `MAC_REFEREE.md` optional `Phi_conv` corollary relying on non-Lean Lemma 34, the public `x_crit` headlines, and the earlier Lean/public errata list F1-F8.
- **Ledger item moved.** Statement-fidelity audit of all Lean and public claims against Clay/actual-Wilson statements: OPEN -> line-locked verdict with 14/14 exact certificates, 7 concrete contradictions, and 1 Clay-scope PASS; repair list delivered to the public integrator.

## 1. Certified arithmetic: two MAC(2) functions, two roots, one linear bound

Define for `x>0`
`h(a) = log(1 + (e^a - 1)^2)` and `w=(8,4,2,1)`.
Then
`Phi_vol(x) = 2 sum_{i=0}^3 w_i h(2^{3+i} x)` (argument vector `8,16,32,64`) and
`Phi_*(x) = 2 sum_{i=0}^3 w_i h(3^i x)` (argument vector `1,3,9,27`).
Both evaluate outward in exact integer fixed-point arithmetic with denominator `S=10^45`; exponential and logarithm use the rational Taylor bounds
`0 <= e^t - sum_{k=0}^K t^k/k! <= t^{K+1}/(K+1)! / (1-t/(K+2))` (`K=16`, `t<=1/8`)
and
`0 <= ln((1+z)/(1-z)) - 2 sum_{j<N} z^{2j+1}/(2j+1) <= 2 z^{2N+1}/((2N+1)(1-z^2))` (`N=35`, `0<=z<1/3`).
Every comparison with `2/137` is the exact integer comparison `hi*137 < 2*S` or `lo*137 > 2*S`.

**Lemma 1 (pointwise domination).** For all `x>0`, `Phi_*(x) <= Phi_vol(x)`.
Proof: `h'(a) = 2 e^a (e^a-1)/(1+(e^a-1)^2) >= 0` for `a>=0`, and `3^i <= 2^{3+i}` for `i=0,1,2,3`; apply monotonicity term by term with the common positive weights `w_i`. Equality would require all four arguments equal, which fails at `i=0` for `x>0`; hence `Phi_*(x) < Phi_vol(x)`. `QED`

**Proposition 2 (certified root separation).** The target equation `Phi_vol(x)=2/137` has its unique positive root `x_crit_vol` in `(0.0009544279026, 0.0009544279027)`, and `Phi_*(x)=2/137` has its unique positive root `x_*` in `(0.002711571818314, 0.002711571818315)`.
Proof: both envelopes are continuous and strictly increasing; direct outward evaluation gives signs BELOW then ABOVE on the displayed rational endpoints. Exact certificates from `fidelity_resolver.py`:

| # | Certified check | Result |
|---|---|---|
| 1 | `Phi_vol(1/8192) < 2/137` | PASS, `~2.301490971685e-4` |
| 2 | `Phi_*(1/8192) < 2/137` | PASS, `~2.794252352322e-5` |
| 3 | `Phi_vol(4772139513/5e12) < 2/137 < Phi_vol(9544279027/1e13)` | PASS |
| 4 | `Phi_vol(0.0009544) < 2/137 < Phi_vol(0.0009545)` | PASS |
| 5 | `Phi_*(1355785909/5e11) < 2/137 < Phi_*(2711571819/1e12)` | PASS |
| 6 | `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)` | PASS |
| 7 | `512*x_lin = 2/137` exactly and `x_lin = 1/35072` | PASS |
| 8 | `512*(4772139513/5e12) = 0.488667... > 2/137` | PASS |
| 9 | ordering `x_lin < c < x_crit_vol < x_*` | PASS |
| 10 | argument vectors `(1,3,9,27) <= (8,16,32,64)` (Lemma 1) | PASS |
| 11 | tighter `x_*` bracket `[2711571818314/1e15, 2711571818315/1e15]` | PASS |
| 12 | `R_* = 5.17079056271579...`; public `5.17079056` is the 8-decimal rounding | PASS |
| 13 | `2 log(548)/log(63/32) = 18.619091345656...` | PASS |
| 14 | `x_*/c > 22.213` (`x_*/c = 22.2132...`) | PASS |

**Corollary 3 (the linear-threshold misclassification).** `9.544279e-4` cannot be a threshold of the linear bound `D(2S) <= 512 x`: at that `x`, `512x = 0.488667...` is 33.47 times larger than `2/137`. The exact linear x-threshold is `x_lin = 1/35072`. The number `18.619` is an along-tuning box ratio (`2 log 548/log(63/32)`), not an x-threshold. Thus the public sentence calling `9.544279e-4` an "earlier linear threshold" mixes a quadratic root with a linear x-threshold and a ratio.

## 2. Line-locked statement-fidelity findings

The resolver scans the current showcase tree, pins SHA-256 prefixes, and reports the following. Line numbers are from the snapshot recorded in `fidelity_audit.log`; if the live tree advances, rerun the script, which resolves each needle dynamically. None of these findings changes any actual-Wilson claim; all are public presentation/precedence defects.

| ID | Verdict | Evidence (file:line) | Repair |
|---|---|---|---|
| MAC-SYMBOL | CONTRADICTION: identifier conflation, citation mismatch, unproved sharpness wording | `README.md:126-127`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35` use `x_crit = 2.711571818e-3` as "sharp threshold" and README cites `research/MAC_REFEREE.md`; but `MAC_REFEREE.md:39` defines `x_crit = 9.5442790266e-4` (root of `Phi_vol`) and `MAC_REFEREE.md:247` gives `2.71157182e-3` only as `x_crit,conv` in an "additional VERIFIED corollary (not in the source notes)" at line 239, relying on "Lemma 34 (verified above, not Lean-formalized)" at line 249. `THRESHOLDS.md:27` uses `Phi_*` and `PRINCIPAL_CTL_CONSUMER_BRIDGE.md:9` uses `x_crit*`; `WALL_BRIDGES_CUBIC_BUDGET_SEPARATORS.md:51` explicitly does not claim true sharpness. | Use `x_crit*` or `x_*` and `Phi_*`; cite `THRESHOLDS.md`/`PRINCIPAL_CTL_CONSUMER_BRIDGE.md` rather than `MAC_REFEREE.md` for this value; replace "sharp threshold" with "root of the sufficient envelope `Phi_*`" (no lower witness proves failure immediately above `x_*`). |
| MAC-ERRATA-LINEAR | CONTRADICTION: arithmetic misclassification | `ERRATA.md:17` says "Earlier linear thresholds `9.544279e-4` and 18.619 are valid but weaker"; Corollary 3 proves `512*(9.544279e-4) > 2/137`; `MAC_REFEREE.md:39` identifies `9.544279e-4` as the quadratic `Phi_vol` root. | Rewrite as "the earlier quadratic `Phi_vol` threshold `9.544279e-4` (root of `Phi_vol=2/137`) and the linear along-tuning ratio `18.619` are valid but weaker; the linear x-threshold is `1/35072`." |
| ERRATA-BETA16 | CONTRADICTION: stale precedence conflict | `ERRATA.md:75` says the `beta^16` coefficient and area-16 distribution "remain open pending Gram evaluation"; `RESULTS.md:167` states `E_c1(beta^16)=-3427667/11415217766400 PROVED`; `research/SERIES16_EXACT.md:26,35` certifies the full series through `beta^16` and "closes report's OPEN higher-spin beta^16 entry"; `docs/EVIDENCE_POLICY.md:40` says `ERRATA.md` takes precedence over earlier reports. `research/BL_SERIES_GRAM_CORRECTED.md:17` is the older report that left it open. | Delete the stale beta16 sentence from the open-items bullet or move it to a historical note; record the closed exact coefficient `-3427667/11415217766400` (all-half `-4103867/11415217766400` plus mixed terms) in `ERRATA.md`. |
| G2REST-0.539 | CONTRADICTION: headline label stronger than source | `STATUS.md:28` advertises a "conditional hybrid (G2-rest) certificate reaches beta_W = 0.539" and `RESULTS.md:134` says "proved a conditional hybrid (G2-rest) window reaching beta_W = 0.539"; `ERRATA.md:48,51` says G2-rest at beta 0.4 or 0.5 is not proved unconditionally and the unconditional frontier is 0.3626; `OPEN_PROBLEMS.md:73` says G2-rest remains unproved at 0.4/0.5; `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:21` says the 0.539/0.5398/0.5402 hybrid certificates remain `PROOF SKETCH WITH GAPS`; `research/R12_NONKP_CEILINGS.md:17` says "the 0.539 certificate is not proved"; `research/R12_POLYMER_MIXED_AND_SHEARER.md:84` says do not cite the 0.539-0.5403 windows as unconditional or proved without the named gaps. | State the named gaps in the headline: "PROOF SKETCH WITH GAPS conditional on a repaired all-order multi-sheet tail and amended `(FC<=16)`"; do not call it a proved conditional certificate without those hypotheses. |
| LEAN-POLICY | CONTRADICTION: doc/tree mismatch | `docs/FORMALIZATION.md:7` reports a Lean file/group count equal to the files under `YM` (171 files / 72 groups at the logged snapshot), while the tree has one additional `.lean` outside `YM`, `lean/earlier report.lean`, which is also outside the `lakefile.toml` `defaultTargets = ["YM"]` build. `docs/FORMALIZATION.md:27,83` says source files avoid `sorry`, custom `axiom`, and `native_decide`; comment-stripped scan finds 3 `sorry` in 2 files and 3 `native_decide` in `lean/earlier report.lean:20,25,31`; `lean/README.md:29` says proved declarations use only standard axioms. `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:14` itself discloses that those three `native_decide` theorems depend on local generated compiler-trust axioms. `lean/YM/report/AxiomAudit.lean:1-2` still has unresolved bare imports `FluxSplit`, `PinnedCore`. | Either move `earlier report.lean` under `YM/` with `decide` proofs and add it to the library and counts, or state the exception and count the root file as auxiliary; change the policy sentence to "proved library declarations use only standard axioms except the disclosed three compiler-trust theorems in `earlier report.lean`"; fix the two bare imports to `YM.report.FluxSplit` and `YM.report.PinnedCore`. |
| LEAN-MODULE-MAP | CONTRADICTION: stale map | The table at `docs/FORMALIZATION.md:61-72` lists 36 entries with duplicates an earlier working report and an earlier working report; many current YM subdirectories are absent (the exact missing list at the logged snapshot is in `fidelity_audit.log`, section 3); unlisted top-level YM files `W36Cavalry.lean`, `W37Cavalry.lean`, `earlier report.lean` and outside-YM `earlier report.lean` are absent. | Deduplicate an earlier working report/an earlier working report; add all current module groups and the root/auxiliary files, or replace the hand table by a generated manifest. |
| REPORT-COUNT | CONTRADICTION: index/count drift | At the logged snapshot, `README.md:102` and `docs/ATTACK_MAP.md:5` match the INDEX-linked report count (976), while `research/` has one additional content file that is unindexed: `EXACT_SERIES16_AUDIT.md`; top-level research Markdown count is therefore 978 (977 content plus `INDEX.md`). | Add the unindexed report to `research/INDEX.md`, then regenerate counts, or label the counts as "indexed reports" consistently. |

### Textually adjacent checks that PASS

- `research/MAC_REFEREE.md` itself is internally consistent: its `x_crit = 9.5442790266e-4` matches our `Phi_vol` bracket, its `x_crit,conv=2.71157182e-3` matches our `Phi_*` bracket, and its k=1/2/3/4 `C=1` counterexample family is a valid abstract PSTS counterexample (not actual Wilson).
- `research/THRESHOLDS.md` and `research/WALL_BRIDGES_CUBIC_BUDGET_SEPARATORS.md` define `x_*` by `Phi_*(x_*)=2/137` and state `Phi_*(1/8192)<2/137`; both match our certified intervals.
- `docs/EVIDENCE_POLICY.md` and `OPEN_PROBLEMS.md` correctly state the Clay solution standard. The actual-Wilson `C=1` lower counterexample, the tuned-box `X<=c` input, and all mass-gap/confinement targets remain OPEN in the public text.

## 3. Clay and actual-Wilson scope audit (PASS)

The resolver checks explicit scope sentences rather than trusting labels:

- `README.md:20`: "Status: OPEN. The Yang-Mills existence and mass gap problem is unsolved."
- `STATUS.md:7,9`: "The Clay problem is open." and the actual 4D SU(2)/SU(N) weak-coupling estimate remains unproved.
- `RESULTS.md:104`: no Lean artifact is presented as a proof of the Yang-Mills mass gap.
- `OPEN_PROBLEMS.md:81`: a valid solution must give a complete, human-verifiable, refereed proof of existence and a positive mass gap.
- `ERRATA.md:152`: a Lean-only artifact is not a Clay solution.
- `docs/EVIDENCE_POLICY.md:9`: no solution to the Millennium Problem is claimed.
- `lean/README.md:30`: no Lean artifact here is a proof of the Yang-Mills mass gap.

No top-level public entry point was found claiming a Clay solution. Formal caveat: `YM/report/Definitions.lean` defines `CompactSimpleGroup` without connected/Lie/simple hypotheses, so the class admits U(1) and finite groups; `research/LEAN_FIDELITY_AUDIT.md` records this as finding M-3. The guide should link that caveat next to the group-interface description; the headline no-Clay-claim statements themselves pass.

## 4. Snapshot and reproduction

Run from the showcase root:

```sh
python3 research/STATEMENT_FIDELITY_RESOLVER.py --root . --log fidelity_audit.txt --json fidelity_audit.json
```

The resolver prints `CERT_SUMMARY 14 PASS / 0 FAIL`, seven `CONTRADICTION` findings, one `PASS` Clay-scope finding, and `RESOLVER_EXIT_PASS` (exit 0 when all arithmetic certificates pass; public contradictions are reported as audit results). The log ends with the cited-file SHA-256 prefixes and the exact snapshot counts (also in `fidelity_audit.json`). Snapshot invariants: 3 code-level `sorry` in 2 declared placeholder files; 3 `native_decide` in `lean/earlier report.lean` (outside the YM library); 0 `axiom`, `opaque`, `unsafe`; 2 unresolved bare imports; 1 outside-YM root file; one unindexed research report (`EXACT_SERIES16_AUDIT.md`); 14/14 certified interval checks PASS. The tree is live and integration advances counts and module groups; the script re-resolves line needles and counts on every run, while the hash prefixes in the log pin the exact snapshot audited here.

## 5. Final labels

- `PROVED` (certified exact computation): Lemma 1, Proposition 2, Corollary 3, and the 14 interval certificates in Section 1.
- `COUNTEREXAMPLE` / `CONTRADICTION` (line-locked statement-fidelity findings): the seven findings in Section 2, each with file:line evidence and a concrete repair.
- `PASS`: Clay/actual-Wilson no-claim scope audit in Section 3.
- `OPEN`: every actual 4D SU(2) Wilson and Clay target remains open; nothing in this report supplies a Wilson estimate, a mass gap, or a continuum construction.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
