# Public overview and candidate-queue audit: counts, links, duplicate versions, labels, and prominence

## Integrator card

- **Claims / labels:** Documentary audit only. No mathematical theorem, counterexample, or actual-Wilson claim is made here. Findings are file-and-line observations about the public overview documents and the staged candidate corpus at one snapshot; evidence labels quoted from the documents describe those documents, not new results.
- **Scope:** Public overview layer (`README.md`, `STATUS.md`, `RESULTS.md`, `OPEN_PROBLEMS.md`, `ERRATA.md`, `CHANGELOG.md`, `docs/*.md`, `reviews/CONSOLIDATED_REVIEW.md`, `research/INDEX.md`, and the Lean workspace) plus all queued candidate packages present at the 2026-12-24 05:13:01 UTC snapshot. Actual-Wilson versus toy scope was checked by label/scope screening, not by re-proving individual reports.
- **Key counts at snapshot:** 1000 curated reports (215 principal, 564 block, 221 existence), 172 Lean files in the `YM` library across 73 module groups plus one standalone root Lean file, 1026 Markdown documents, 12,820 relative links, 51 claims, 20 open problems in 4 groups; 0 mismatches across 15 tracked count surfaces; 6 Lean hygiene hits in 3 files; module map covers 32 of 73 module groups (41 missing); 8 malformed `RESULTS.md` entries and 34 spaced-colon entries; 508 `Recent additions` entries with conflicting coherence rows and no precedence pointer; candidate queue 707 package directories, 706 valid manifests over 439 slots, 24 metadata-flagged packages over 17 slots (18 hard gate blockers over 12 slots), 132 multi-package slots (99 identical file sets, 33 divergent version families; 267 redundant packages), 142 packages over 74 slots with disallowed `.log` attachments, 1 destination colliding with an existing public report, 2 nested destinations causing 10 unresolved staged footer links, and 8 line-verified theme-routing misroutes.
- **Files:** This note is the public candidate. The reproducible read-only audit script, machine-readable snapshot, and full defect register are retained with the audit record.
- **One-line public summary:** Automatic archive counts are in sync and public documentation gates pass, but stale manual claims, a false Lean hygiene sentence, an incomplete module map, malformed and conflicting RESULTS entries persist, while the staged candidate queue is dominated by duplicate versions, default theme routing, metadata gate blockers, and a few broken staged links.
- **Opening exploited:** Automatic counts had advanced past 1000 reports while previously reported overview defects remained unresolved and the queued candidate corpus held 706 parseable packages; no current snapshot reconciled overview counts, links, stale claims, duplicate versions, label discipline, and prominence across the public documents and the full candidate queue.
- **Ledger item moved:** public-overview scope, constant, and label discipline evidence with line-locked defects and candidate edits, plus delivery-integrity audit of the staged candidate queue; no actual-Wilson target is closed.

## 1. Snapshot and method

The public archive was a live integration target during the scan: the report total moved from 983 toward 1000+ while the audit ran. Values below are exact for the logged 2026-12-24 05:13:01 UTC snapshot and are reproducible by rerunning the audit; counts will advance afterward.

The audit was read-only on the public archive and the candidate queue and wrote only its own snapshot files. It performed:

1. Count reconciliation: recomputed research-index rows per theme, `YM` Lean files and module groups, standalone root Lean files, and Markdown documents; extracted every printed count from `README.md`, `docs/ATTACK_MAP.md`, and `docs/FORMALIZATION.md`; compared printed values with actual values.
2. Offline link and anchor check with the public documentation-checker rules, plus the authoritative public gates (link checker, public audit, prose audit) at snapshot.
3. Comment-stripped Lean hygiene scan for `sorry`, `native_decide`, and custom `axiom`; module-map coverage against all `YM` library directories.
4. Targeted overview scans for stale coherence targets, strong-coupling wording, snapshot dates, malformed/duplicate RESULTS entries, and README prominence coverage.
5. Candidate queue checks over all 706 parseable manifests: SHA-256 and file presence, destination validation, metadata label/forbidden-string scan, per-slot version families, exact duplicate content/title checks, theme routing review, and raw plus staged Markdown link/anchor validation after applying the standard archive footer.

## 2. Public overview findings

### 2.1 Automatic counts are in sync; manual counts and scope wording are not

All auto-refreshed count surfaces matched at snapshot: README badges, evidence diagram, scale-table theme split (215 / 564 / 221), report total (1000), open-problem and claim rows, Lean library files and module groups (172 in 73 groups), the attack-map program-scale sentence, and the formalization guide. The offline checker passed with 1026 Markdown files, 12,820 relative links, 27 required files, and 0 findings; the public audit and prose audit passed with 0 findings.

Three manual count statements are stale:

- `README.md:108` says `1,300+ links` while the checker counts 12,820 relative links. The automatic refresh updates only the document number, so the manual link floor will never self-correct. Replace it with `12,800+ links` or drop the numeric link count while keeping the `1026 documents` token intact.
- `README.md:79` labels the `YM` library count as "Lean 4 workspace" (172 files in 73 groups), while the workspace has 173 Lean files: the 172 `YM` files plus standalone `lean/earlier report.lean`. `docs/FORMALIZATION.md:7` says the workspace contains 172 Lean source files. Keep the auto-refreshable sentence intact and append: "The count covers the `YM` library; `lean/earlier report.lean` is one additional standalone source file outside the library."
- `docs/FORMALIZATION.md:61-72` lists 32 of the 73 `YM` module directories. Missing: `C09CORE`, `RatCert`, `SharpGram`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`. Extend the map or state explicitly that the table covers only earlier module groups and point to `lean/README.md`.

### 2.2 The Lean hygiene sentence is false

`docs/FORMALIZATION.md:27` states: "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." The comment-stripped scan finds:

- `sorry` at `lean/YM/report/Target.lean:57` and `:75`, and `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (declared placeholders, not proved declarations);
- `native_decide` at `lean/earlier report.lean:20`, `:25`, `:31` (three finite integer inequalities outside the `YM` library);
- 0 custom `axiom` declarations.

Proposed replacement for line 27:

> The `YM` library has no custom `axiom` declarations. Three declared `sorry` placeholders remain in two analytic target files, and the standalone file `lean/earlier report.lean` outside the library uses `native_decide` for three finite integer inequalities; none of these is a proved analytic declaration.

### 2.3 Stale coherence target and strong-coupling wording

`OPEN_PROBLEMS.md:40` and `docs/GLOSSARY.md:67` still state the coherence target `R_coh <= C n'^2`. The public record already contains the sharp `n'^3` alternative (`RESULTS.md:129-130`), the product-Gaussian all-chaos `C = 1` bound (`RESULTS.md:299-303,553`), the common-mode `R_coh ~ n'^4` example (`RESULTS.md:541`), and refutations of the `C = 10/9` and `C = 2` claims (`RESULTS.md:483-497`); prior audits record that the raw `n'^2` form fails in the product-Gaussian testbed. Proposed target wording for both files:

> Prove the all-`f` bound `beta <= 1 + K_0 / n` and coherence `R_coh <= C n'^3` (codimension-2 patch cancellation) for Wilson and for every intermediate non-Wilson tower law. The older `n'^2` form fails in the product-Gaussian testbed; the product-Gaussian full-space `C = 1` bound and the nonlocal reflection-positive `R_coh ~ n'^4` common-mode example are the current benchmarks. Both targets remain open for Wilson and intermediate tower laws.

`OPEN_PROBLEMS.md:72-74` says without an unconditional qualifier that `(G2-rest)` remains unproved at `beta_W = 0.4` or `0.5`. This conflicts with `STATUS.md:27-30` (a conditional hybrid certificate reaches `0.539`), `ERRATA.md:45-51` (Round-3 holds only under explicit residual scalar caps, with unconditional frontier `0.3626`), and `RESULTS.md:134,286,522`. Proposed replacement for lines 72-74:

> 19. **Strong-coupling ceiling.** Unconditional frontier estimates stay near `0.3626` (conditional star/flow windows near `0.36`; local star/polymer ceilings near `0.38`). Conditional Round-3 hybrid `(G2-rest)` certificates reach `beta_W = 0.539-0.5402` only under explicit residual-cap and finite-completeness hypotheses and are not unconditional; `(G2-rest)` remains unproved unconditionally at `beta_W = 0.4` or `0.5`, far below the crossover near `2.2`.

### 2.4 RESULTS integrity, conflicting entries, and prominence

`RESULTS.md` has 8 malformed entries with missing bold titles (`- **:` at lines 232, 290, 347, 377, 378, 400, 472, 474) and 34 entries with an extra space before the body colon (`**Title** :`). Repair mechanically: move the existing title inside the bold span and drop the stray colon; collapse `** :` to `** `.

`## Recent additions` spans lines 107 to 617 with 508 entries, oldest first, so the newest material has the lowest prominence. Coherence entries conflict without precedence markers: line 299 states the `10/9` constant is sharp; lines 299-303 and 553 state `C = 1`; line 518 states the sharp constant is `2 n'^3`; line 612 says product-Gaussian `C* = 1` was downgraded to a proof sketch (OPEN in [1,2]); line 614 states `C* = 1` is proved. Recommended edits: add a precedence sentence at the top of Recent additions pointing to `ERRATA.md` and the canonical coherence record; mark or qualify superseded rows after erratum review instead of deleting them silently; and surface the newest batch at the top of the section or in a short "Latest wave highlights" block.

### 2.5 Snapshot dates, review, and changelog

`STATUS.md:3` is dated 2026-12-22; `reviews/CONSOLIDATED_REVIEW.md:3` is dated 2026-12-21 and its strong-coupling bullet (lines 34-41) stops at `0.3637` and `0.3626`, omitting the conditional 0.539 hybrid certificate and its residual-cap caveat. `CHANGELOG.md:5` latest entry is `1.3.0 - 2026-12-22` ("nine research updates") while the archive carries 1000 reports. Bump both snapshot dates at wave close, add the qualified conditional-certificate sentence to the review, and add a `1.4.0 - 2026-12-24` changelog entry summarising the current intake.

### 2.6 Prominence hierarchy

`README.md` Selected results (lines 122-156) mentions neither the conditional strong-coupling 0.539 advance nor the product-Gaussian coherence `C = 1` and weighted-coherence `K_W` results. `STATUS.md` mentions 0.539 but not the coherence benchmark. Both topics live only inside the long RESULTS tail. Two short README bullets restore the hierarchy:

> - **Conditional strong-coupling advance.** Conditional hybrid `(G2-rest)` certificates push the strong-coupling window to `beta_W = 0.539` under explicit residual-cap and finite-completeness hypotheses; the certificate stays conditional, and the actual Wilson crossover remains open.
> - **Coherence and weighted-coherence benchmarks.** Product-Gaussian all-chaos `R_coh <= n'^3` with constant `C = 1`, the weighted-coherence constant `K_W >= 2`, and a nonlocal reflection-positive `R_coh ~ n'^4` common-mode obstruction bound the coherence route; actual Wilson bounds remain open.

### 2.7 Sanitizer residue in public reports

Public documents still carry sanitizer artefacts from earlier exports: `[redacted]` appears in 190 files (243 lines), the submission-tool name in 203 files (227 lines), `the working archive` in 517 files (1256 lines), `the working archive` in 95 files (245 lines), `the public repository` in 225 files (327 lines), and sanitized `report/<number>` tokens in 510 files (1979 lines). Examples: `research/LINDEBERG_BOUNDARY_PRODUCT_THEOREM.md:319`, `research/C2_SPECTRAL_FRONTIER.md:5`, `research/EXACT_SERIES_SPIN_NETWORK.md:195`, `research/FIBRE_MARGIN.md:3,187`, `research/R7_VNZ_RITZ.md:211`. These pass current gates but leak internal process vocabulary and should be cleaned in a bounded editorial pass before wave close.

## 3. Staged candidate-queue findings

### 3.1 Snapshot and metadata blockers

The queue held 707 package directories: 706 parseable manifests over 439 distinct slots plus one directory containing only `files/` with no manifest (it cannot be queued). No SHA-256 mismatch or missing payload was found among parsed packages.

Manifest titles, summaries, and recent-result notes bypass the text sanitizer and are written directly into `research/INDEX.md` and `RESULTS.md`. At snapshot 24 packages over 17 slots carry a metadata flag: 18 hard gate blockers over 12 slots (16 packages with forbidden route-name phrases in title, summary, or results note; 2 packages with a slot-style label in summary or results note) and 6 wave-label leak packages over 5 slots (five clear wave-label occurrences plus one ambiguous `report/Theorem-C` token). Rewrite the affected metadata to public route names and remove labels before apply, or reject and resubmit; one affected slot has a clean fourth package that should be preferred.

### 3.2 Broken staged links and a destination collision

Two packages place their report in a nested destination directory (`research/<subdir>/...md`). The standard archive footer appended at integration uses top-level relative links, so five footer links per package resolve to nonexistent paths and the documentation gate fails (10 unresolved staged links). Raw candidate Markdown carries 45 relative links, all resolving; staged links total 3565, with only these 10 unresolved and no missing anchors. Reject or republish the two nested reports at top-level research paths, or repair the footer for nested destinations.

One candidate targets `research/C16_RATIONAL_LEAN_CORE.md`, already present in the public archive with a different SHA-256 (`be530c5e...` public versus `9e2fde17...` candidate). Applying it would overwrite an existing public report while the research-index row for that filename remains unchanged. Reject or assign a new destination.

### 3.3 Duplicate versions and destination reuse

The queue is not one package per report: 132 slots hold two or more packages. Of these, 99 slots have identical file-hash sets (pure resubmissions) and 33 slots are divergent version families with differing file hashes. In total 267 of 706 packages are redundant if one canonical package per slot is kept. There are no cross-slot destination collisions, no duplicate report content across slots, and no duplicate exact titles across slots.

Shared destinations create a metadata hazard: research-index insertion dedupes on the filename row (the first applied summary wins) while later packages overwrite the report file; if a later version also changes the title or results note, another RESULTS entry can be appended. Apply exactly one canonical package per slot (recommended: latest creation time with verified hash and preferred metadata; creation order matches manifest-mtime order with zero inversions for all slots) and reject stale versions. Divergent families include the toron Ritz certification, Hilbert-space and OPE bundles, coherence and Gram certificates, and errata registers.

### 3.4 Theme routing flattens the prominence hierarchy

Manifest themes are 641 principal, 40 block, and 25 existence (91% / 6% / 4%); canonical-latest per slot gives 399 principal, 24 block, 16 existence (91% / 5.5% / 3.6%), whereas the public research index is 215 principal, 564 block, and 221 existence (21.5% / 56.4% / 22.1%). Line-verified misroutes to `principal` include five existence-side reports (literal L10/moving-coboundary, literal step-homogeneity, cost-16 and cost-18 series/Borel jets, and an O4c-to-L10/CFN scalar reduction) and three coherence/Gram reports (canonical coherence ledger, cross-A Gram erratum, coherence-to-M2 consumer bridge) whose peer reports use `block`. Correct those manifest themes before apply and review the broader skew editorially; otherwise block and existence results will land in the principal-box section and flatten the public hierarchy.

### 3.5 Label and scope discipline

Of 713 candidate Markdown files, 108 contain internal slot labels (2927 lines), 72 contain agent-directory paths, and 18 mention the submission tool or release pipeline; these pass the sanitizer but reproduce the residue documented in section 2.7. They should be edited before promotion where feasible. The candidate corpus itself carries labels in the report text; the integrator should require each promoted report to carry an explicit evidence label and an actual-Wilson scope sentence, and should not promote toy, finite-model, or conditional results as actual four-dimensional Wilson proofs.

### 3.6 Disallowed attachments

142 packages over 74 slots include `.log` attachments, an extension not allowed by the public archive's audit extension whitelist. These packages will fail the public gate unless the `.log` extras are stripped, converted to an allowed text format after review, or republished without them. This overlaps the mechanical preflight lane and is recorded here as a delivery blocker only.

## 4. Reproducibility and checks

- Audit script: pure standard library, read-only on the public archive and candidate queue; writes `audit_snapshot.json` and `audit_snapshot.md` beside itself in the audit record, plus the internal defect register.
- Self-checks: count sum equals report total; count mismatches zero; offline docs check passes; independent link implementation agrees with the authoritative checker; candidate package count equals parsed count plus one missing-manifest directory; theme counts sum to package count; duplicate classifications partition the multi-package slots.
- Public gates at snapshot: documentation check PASS (1026 Markdown files, 12,820 relative links, 27 required files); public audit PASS (0 findings); prose audit PASS (1026 Markdown files). The staged candidate note passes the three gates after standard sanitize and archive-footer transform.
- Re-run the audit for a current snapshot before applying edits; counts and manifest state are live.

## 5. Proposed integrator edits (summary)

1. `docs/FORMALIZATION.md`: replace the false hygiene sentence at line 27; append the scope sentence after line 7; extend the module map with the 41 missing `YM` directories and the standalone root file (or state its earlier-wave scope).
2. `OPEN_PROBLEMS.md`: update item 8 (line 40) and item 19 (lines 72-74); `docs/GLOSSARY.md`: update the SDPI coherence bullet (line 67).
3. `README.md`: replace or drop the stale `1,300+ links` count at line 108; add the two Selected results bullets at lines 122-156.
4. `RESULTS.md`: repair 8 malformed and 34 spaced-colon entries; add a precedence pointer and latest-highlights block; mark superseded coherence rows after review.
5. `STATUS.md`, `reviews/CONSOLIDATED_REVIEW.md`, `CHANGELOG.md`: bump snapshot dates, add the qualified conditional strong-coupling sentence, and add a `1.4.0` entry.
6. Candidate queue: rewrite or reject the 18 hard metadata-blocked packages and 6 wave-label packages; repair or reject the 2 nested-destination packages; resolve the 1 existing-destination collision; strip or reject the 142 packages with disallowed attachments; choose one canonical package per slot (33 divergent families); correct the verified theme misroutes; require evidence labels and actual-Wilson scope sentences on promoted reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
