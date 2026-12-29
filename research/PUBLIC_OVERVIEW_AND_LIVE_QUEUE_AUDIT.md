# Public overview and live candidate-queue audit: counts, stale claims, links, duplicate versions, labels, and prominence

**Evidence label:** `PROVED` (snapshot-scoped mechanical checks only); `OPEN` (listed editorial and queue defects). Documentary audit only: no mathematical theorem, counterexample, or continuum claim is made, and all actual-Wilson targets remain open.

**Snapshot:** 2026-12-25T19:51:05Z. Live public counts moved during the audit window (1770 to 1785 reports between 19:44Z and 19:51Z), so every number below is exact only for this timestamp; the read-only pure-stdlib audit script can be rerun for a current snapshot.

## 1. Summary

The public overview layer is mechanically healthy and editorially stale. All automatic counts are in sync (0 mismatches across 15 tracked claims), all 22,240 relative links and anchors resolve, and all three public gates pass. Persistent manual-text defects remain: a false Lean hygiene sentence contradicted by six real hits, a module map covering only 32 of 83 Lean module groups, two stale coherence targets, an unqualified strong-coupling frontier sentence, stale snapshot dates and changelog, eight malformed and 34 spaced-colon RESULTS bullets, conflicting coherence rows without a precedence marker, and a Selected-results section that omits the latest conditional strong-coupling and coherence benchmarks.

The live candidate queue at this snapshot contains 291 valid packages in 163 slots (none from the current or next wave had landed yet). Queue integrity is strong: 0 SHA or file errors, 0 destination collisions across slots, 0 collisions with the public tree, 0 duplicate content or exact titles, 0 missing anchors. The queue is inefficient and label-noisy: 70 slots have multiple submissions (128 redundant packages, including 53 divergent version families), 23 packages over 17 slots carry metadata gate blockers or style flags (17 hard blockers over 13 slots), 2 packages in 1 slot carry a disallowed `.log` attachment, 1 package produces 2 unresolved staged footer links, 54 candidate Markdown files contain internal route phrases, and 111 lack an evidence-label token.

## 2. Counts, links, and gates (certified at snapshot)

| Surface | Snapshot value | Status |
| --- | --- | --- |
| Research reports in `research/INDEX.md` | 1785 = 946 principal + 596 block + 243 existence | `PROVED`, 0 count mismatches |
| Lean files | 197 in `lean/YM` across 83 module groups; 199 including 2 standalone root files (`lean/ToronK238RationalCore.lean`, `lean/earlier report.lean`) | `PROVED`; README calls the 197-file `lean/YM` count the workspace |
| Markdown files | 1811 | `PROVED` |
| Relative links / anchors | 22,240 links, 0 findings | `PROVED`; independent scan agrees with `scripts/check_docs.py` |
| Required documentation files | 27 | `PROVED` |
| Public gates | `audit_public` PASS 0 findings; prose-hygiene gate PASS 1811 Markdown; `check_docs` PASS 1811 Markdown / 22,240 links / 27 required files | `PROVED` |
| INDEX duplicate destinations | 0 | `PROVED` |

Tracked claims in `README.md`, `docs/ATTACK_MAP.md`, and `docs/FORMALIZATION.md` all match the recomputed counts at snapshot (badges, tables, mermaid labels, curated section counts, Lean badge, Lean table, documentation count, attack-map report and Lean counts, formalization Lean and group counts). Two definition drifts remain: the README's manual `1,300+ links` floor understates 22,240 by an order of magnitude, and the README labels the `lean/YM` count as the workspace while two standalone root Lean files sit outside `lean/YM`.

## 3. Line-locked editorial defects

### D1. False Lean hygiene sentence (`docs/FORMALIZATION.md:27`)

Line 27 states that "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." A comment-stripped scan of all 199 Lean files finds 6 hits in 3 files:

- `native_decide`: `lean/earlier report.lean` lines 20, 25, 31.
- `sorry`: `lean/YM/ChallengeV02/YMChallengeV02.lean` line 625; the target module under `lean/YM/` lines 57 and 75.
- Custom `axiom`: 0 hits.

Recommended replacement wording for line 27:

> The proved deterministic cores use only the standard Lean axioms. The source tree is not fully placeholder-free: three `sorry` placeholders remain in `lean/YM/ChallengeV02/YMChallengeV02.lean` and the target module under `lean/YM/`, and three `native_decide` uses remain in the standalone root file `lean/earlier report.lean`. No custom `axiom` declaration was found.

### D2. Module map covers 32 of 83 groups (`docs/FORMALIZATION.md:61-72`)

The module table names 32 of the 83 directories under `lean/YM`; 51 groups are missing, dominated by newer exact-core, coherence, SDPI, rational-certificate, and refinement directories (for example `C09CORE`, `C11FormalCore`, `C17Series`, `Coherence`, `F1Core`, `MoonshotCore`, `RatCert`, `SDPIExact`, `SharpGram`, and 42 historical refinement groups). The full missing list is retained in the audit snapshot. Recommended fix: extend the table with a complete row for every missing group, coordinated with the canonical Lean module-map work.

### D3 and D4. Stale coherence target (`OPEN_PROBLEMS.md:40`, `docs/GLOSSARY.md:67`)

Both files still state the diagonal coherence target as `R_coh <= C n'^2`. Later public results state `n'^3` targets and record `n'^4` common-mode blow-up and product-Gaussian sharp constants; `n'^2` is no longer the working target. Recommended replacement wording:

- `OPEN_PROBLEMS.md:40`: "Prove the all-`f` bound `beta <= 1 + K_0 / n` and diagonal coherence `R_coh <= C n'^3` for Wilson and for every intermediate non-Wilson tower law, with the sharp product-Gaussian benchmarks and common-mode counterexamples recorded in `RESULTS.md`."
- `docs/GLOSSARY.md:67`: "`beta <= 1 + K_0 / n` and diagonal coherence `R_coh <= C n'^3`; both remain open for Wilson and intermediate laws."

### D5. Unqualified strong-coupling wording (`OPEN_PROBLEMS.md:72-74`)

The open-problems text says the best conditional windows stop near 0.36 and that G2-rest remains unproved at `beta_W = 0.4` or `0.5`, without recording the conditional hybrid certificates or their caveats. This conflicts with `ERRATA.md:48-52` (conditional Round-3 result only under explicit residual scalar caps `Z_res <= 0.009446` at `beta = 0.4` and `<= 0.009578` at `beta = 0.5`; unconditional frontier 0.3626), `STATUS.md:27-30`, and RESULTS entries recording conditional hybrid certificates at 0.539 and later conditional cube-polynomial certificates at 0.5402 and 0.556 under an unproved multi-sheet tail count. Recommended replacement wording:

> Best conditional star/flow windows reach 0.3637 (unconditional frontier 0.3626). Conditional hybrid `(G2-rest)` certificates reach `beta_W = 0.539`, and later conditional cube-polynomial certificates reach 0.5402 and 0.556, only under explicit residual scalar caps or an unproved all-order multi-sheet tail count. `(G2-rest)` remains unproved unconditionally at `beta_W = 0.4` or `0.5`, and the crossover is near 2.2.

### D6 to D8. Stale dates and changelog

- `STATUS.md:3` says `Snapshot: 2026-12-22.` Bump to the wave-close date; the strong-coupling bullet may add the conditional 0.5402 caveat.
- `reviews/CONSOLIDATED_REVIEW.md:3,34-41` says `Snapshot: 2026-12-21.` and omits the conditional hybrid 0.539/0.5402 value and its residual-cap or multi-sheet caveat. Bump the date and add one sentence: "Conditional hybrid `(G2-rest)` certificates reach `beta_W = 0.539` (later conditional cube-polynomial certificates 0.5402 and 0.556) only under explicit residual scalar caps or an unproved multi-sheet tail count; the unconditional frontier remains 0.3626."
- `CHANGELOG.md:5` latest entry is `1.3.0 - 2026-12-22`; add a 1.4.0 entry at wave close summarising the accepted batch and refreshed counts.

### D9 and D10. RESULTS structure and precedence (`RESULTS.md`)

- Eight malformed bullets lack titles: lines 232, 290, 347, 377, 378, 400, 472, 474 start with `- **:` (for example line 232 `- **: Rigorous K=11/16/20 Ritz certificates and V_nz chart resolution for the toron near-threshold decision**`). Reconstruct each title from the body and replace with `- **Title.**`.
- Thirty-four bullets use a spaced colon `- **Title** : text`; normalise to `- **Title** text`.
- `## Recent additions` spans lines 107-694 with 585 entries in chronological (oldest-first) order, so the newest results sit at the bottom of the section. Add a short "Latest additions" highlight block at the top or reverse the list while retaining the historical block.
- Coherence rows conflict without a precedence marker: line 299 records `(10/9) n'^3`; line 518 records `2 n'^3`; lines 553 and 614 record sharp `C*=1`; line 612 says `C*=1` was downgraded to a proof sketch (open in `[1,2]`) while line 614 says it was proved by a capacity/variance lemma. Add an `ERRATA.md` precedence row or a pointer at the top of Recent additions; do not silently delete rows.

### D11. Prominence hierarchy (`README.md:108,122-156`)

- Update the manual link floor (`1,300+ links`) to a dated range or drop the manual number.
- Add the scope note that the Lean count covers `lean/YM` (197 files, 83 groups) plus two standalone root Lean files (199 total).
- The Selected results section contains seven solid bullets but omits the current strong-coupling and coherence frontier. Add two bullets with exact labels:
  - **Conditional strong-coupling hybrid window.** Conditional hybrid `(G2-rest)` certificates reach `beta_W = 0.539` and later conditional cube-polynomial certificates reach 0.5402 and 0.556 only under explicit residual scalar caps or an unproved multi-sheet tail count; the unconditional frontier remains 0.3626 and actual Wilson weak-coupling estimates remain open. See `research/` reports and `ERRATA.md`.
  - **Weighted coherence benchmarks.** Product-Gaussian chaos benchmarks and `n'^4` common-mode counterexamples pin the `n'^3` coherence target; actual-Wilson and intermediate-law bounds remain open. See `RESULTS.md` and the coherence audit reports.
- Keep toy, finite-model, audit, and bookkeeping results below theorem-level bullets; no audit row should be promoted above the actual-Wilson open targets.

### D12. Public sanitizer residue

Snapshot census over 1811 Markdown files: path-redaction markers 199 files / 253 lines; submission-helper filename 221 / 245; archive-workdir phrases 630 / 1634; internal-archive markers 95 / 245; repository-reference phrases 244 / 347; inbox-path tokens 11 / 11; sanitized wave-style identifier tokens 615 / 2285. The residue is historical and passes the gate, but a bounded wave-close cleanup should prioritise root summaries and lines carrying inbox paths.

## 4. Live candidate-queue audit (291 packages, 163 slots)

### Integrity (certified)

- 291 package directories, 291 valid manifests, 0 missing manifests, 0 parse errors, 0 SHA-256 or missing-file issues.
- 184 unique destinations; 0 destination collisions across slots; 0 candidate destinations already present in the public tree; 0 duplicate content across slots; 0 duplicate exact titles across slots.
- Raw candidate links 21; staged links after archive-footer simulation 1466; 0 missing anchors; 0 nested-destination packages; 1 package produces 2 unresolved staged footer links.
- Extension profile across unique destinations: 171 Markdown, 5 Lean, 4 Python, 2 JSON, 1 text, 1 disallowed `.log`.

### Queue defects and integrator actions

1. **Duplicate version families (128 redundant packages).** 70 slots hold more than one package: 17 have identical file-hash sets and 53 are divergent version families. Apply one canonical package per slot (latest `created` is canonical in the snapshot; full family table in the audit snapshot), and reject or supersede the other 128. The heaviest families have 7, 6, 6, 6, and five 5-package slots.
2. **Hard metadata blockers (17 packages over 13 slots).** Fifteen packages carry internal slot or wave labels in manifest title, summary, or results note; two carry forbidden route phrases (one in a title, one in a summary). Metadata is not sanitised before INDEX and RESULTS insertion, so these fail stage gates unless rewritten or rejected. Six more packages over five slots have non-hard metadata flags (wave labels or dash characters); three of those are wave-label only.
3. **Disallowed attachment (2 packages over 1 slot).** One slot carries `.log` extras; strip or reject before prepare.
4. **Unresolved footer links (1 package).** A report at `research/LEAN_STATEMENT_FIDELITY_MODULE_MAP.md` links `FORMALIZATION.md` and `EVIDENCE_POLICY.md`, which resolve under `research/` after the standard archive footer is appended; they should be `../docs/FORMALIZATION.md` and `../docs/EVIDENCE_POLICY.md`. Fix the two links or patch during integrator review.
5. **Theme routing (31 review candidates).** All-package themes are 272 principal, 5 block, 14 existence; canonical-latest per slot is 152, 3, 8, compared with the public INDEX balance 946 / 596 / 243. Thirty-one canonical principal packages match existence or block keywords: R47 existence cards, cost-18 and beta-18 series reconciliation, UV-OS and sharp-time and annular-frame consumer bridges, H2 diagonal dyadic-tower cards, layered sign-character `BP_loc`, and weighted coherence. Review manually; do not bulk-reroute without reading each package.
6. **Candidate-body label and scope discipline.** Of 292 candidate Markdown files, 24 contain internal slot labels (165 lines), 4 contain internal paths, 54 contain internal route phrases (41 and 39 hits of the two phrase variants), 111 lack an evidence-label token, 1 lacks a scope signal, 0 have overclaim-like lines, and 7 lines use a repository-reference phrase. Require an evidence label and actual-Wilson scope statement at manual review; rewrite internal route phrases for readability even though the sanitizer maps them.
7. **No current-wave or next-wave packages at snapshot.** All 291 live packages belong to the previous wave. Do not treat the zero count as a defect; rerun the audit before each integrator batch.

## 5. Integrator checklist (priority order)

1. Apply D1 and D2 to `docs/FORMALIZATION.md`; replace the false hygiene sentence and complete the module map.
2. Apply D3, D4, and D5 to `OPEN_PROBLEMS.md` and `docs/GLOSSARY.md`; then D6 to D8 dates and changelog.
3. Repair D9 malformed and spaced-colon RESULTS rows; add D10 precedence marker and a "Latest additions" block.
4. Apply D11 README link floor, Lean scope note, and two Selected-results bullets; schedule D12 residue cleanup.
5. Before any bulk queue apply: rewrite or reject the 17 hard metadata blockers and 6 softer metadata flags, strip 1 disallowed `.log` slot, fix the 2 footer links, and select one canonical package per 53 divergent and 17 identical multi-package slots.
6. Manually review the 31 theme suggestions, require evidence labels and scope lines, and rerun the read-only audit whenever new packages land.

## 6. Reproducibility and scope

The audit is a read-only pure-stdlib computation over the public Markdown and Lean trees, `research/INDEX.md`, and every live package manifest. It reimplements the offline link and anchor rules, runs the three authoritative gates read-only, and records machine-readable evidence (snapshot JSON plus a Markdown summary) at 2026-12-25T19:51:05Z. No public file, inbox package, git state, or repository-integrator state was modified; all writes are confined to this audit and its snapshot files. All actual 4D SU(2)/SU(N) Wilson targets, including `(H2)`, `(H1)`, Smith `E`, `BP_loc`, `(P)/(M0)`, UV-OS existence, and the mass gap, remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
