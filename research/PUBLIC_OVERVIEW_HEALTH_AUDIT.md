# Public overview health audit: counts, stale claims, links, and candidate-label discipline

## Integrator card

- **Claims / labels:** Documentary audit only. No mathematical theorem, counterexample, or actual-Wilson claim is made here. Findings are file-and-line observations about the public overview documents and the pre-integration candidate queue at one snapshot; evidence labels quoted from the corpus describe those documents, not new results.
- **Scope:** Public overview layer (`README.md`, `STATUS.md`, `RESULTS.md`, `OPEN_PROBLEMS.md`, `ERRATA.md`, `CHANGELOG.md`, `docs/*.md`, `reviews/CONSOLIDATED_REVIEW.md`, `research/INDEX.md`, and the Lean workspace) plus every queued candidate package in the 2026-12-24 05:00:58Z to 05:01:08Z UTC snapshot window at public commit `65c00a5` (the tree advanced to `0c9b608` during the scan). Actual-Wilson versus toy scope was checked by a label census and an overclaim screen, not by re-proving individual reports.
- **Key constants / counts (snapshot):** public index 975 reports (213 principal, 550 block, 212 existence), 171 Lean files in the `YM` library across 72 module groups plus one standalone root Lean file, 1001 Markdown documents, 12,520 relative links, 51 claims, 20 open problems in 4 groups; 0 mismatches across 23 tracked count surfaces; 8 malformed RESULTS entries, 34 entries with spaced colons, 506 Recent additions entries with 126 near-duplicate title pairs in 36 clusters; README link floor `1,300+` against 12,520 actual links; candidate queue 706 packages over 439 slots, 24 metadata-blocked packages in 17 slots, 2 packages with broken staged footer links, 1 destination colliding with an existing public report, 132 multi-package slots (61 identical-only, 71 version-review), 230 shared destination paths over 399 packages, 17 near-duplicate title clusters across 43 slot pairs, 409 theme-review packages, 61 report destinations with no core evidence label, 92 with no declaration block, and 61 summaries with no scope keyword.
- **Files:** This report is the public candidate. The reproducible read-only audit script, machine-readable snapshot, candidate register, and integrator action list remain in the working archive for the integrator.
- **One-line public summary:** Automatic archive counts are in sync, but stale manual claims, a false Lean hygiene sentence, an incomplete module map, and duplicated RESULTS entries persist, while the pre-integration candidate queue is dominated by default theme routing, duplicate versions, metadata blockers, and missing label declarations.
- **Opening exploited:** Automatic counts had been refreshed to 975 reports while previously reported overview defects remained unresolved and the candidate queue held 706 packages; no current snapshot reconciled overview counts, links, stale claims, duplicate results, label discipline, and prominence at this window.
- **Ledger item moved:** C21-L7 (stale constants, broken paths, toy-to-Wilson leaks; public-docs layer), with C24-L2 and C23-L6 co-links and C21-L8 delivery integrity: file-and-line overview defects with proposed edits, plus a slot-complete candidate editorial register covering metadata blockers, broken staged links, a public-tree destination collision, version families, duplicate-title clusters, theme-routing review, and label discipline.

## 1. Snapshot and method

The public tree is a live integration target: during the 10-second scan window the queue integrator advanced the tree by one commit and was actively refreshing overview files. Values quoted below are exact for the logged window and are reproducible by rerunning the audit; the public counts and the queue will advance afterward.

The audit was read-only on the public tree and the candidate inbox, and wrote only its own snapshot files. It performed:

1. Overview count reconciliation: recomputed the counts used by the automatic overview refresh (research-index rows per theme, Lean library files and module groups, Markdown document count), extracted every printed count surface from `README.md`, `docs/ATTACK_MAP.md`, and `docs/FORMALIZATION.md`, and compared printed values to actual values; ran the public offline documentation checker and compared its document and link totals with the README documentation row.
2. Overview claim checks: comment-stripped Lean scan for `sorry`, `native_decide`, and `axiom`; module-map coverage against the `YM` library directories; targeted scans for the stale coherence target, the strong-coupling item, snapshot dates, malformed or duplicated RESULTS entries, and README prominence coverage.
3. Candidate queue checks over all 706 parsed packages (439 distinct slots; one listed package vanished mid-scan): manifest and destination validation, SHA-256 verification, metadata hygiene using the public gate rules, staged Markdown link and anchor validation (after the standard sanitize and archive-footer step), per-slot version families, exact and near-duplicate title clustering, naive-Bayes theme routing trained on the public research index, evidence-label and declaration census, and metadata and body overclaim screens.

## 2. Public overview findings

### 2.1 Automatic counts are in sync; one manual count is stale

All auto-refreshed count surfaces matched at snapshot: README badges, evidence diagram, scale table theme split (213 / 550 / 212), report total (975), open problems and claims rows, Lean file and module-group counts (171 in 72 groups), the attack-map program-scale sentence, and the formalization guide. The offline checker passed: `DOCS CHECK PASS: 1001 Markdown files, 12520 relative links, 27 required files`.

The README documentation row still says `1,300+ links` while the checker counts 12,520 relative links. The automatic refresh updates only the document number, so the manual link floor understates the corpus by nearly an order of magnitude and will never self-correct. Replace it with a matching floor (for example `12,500+ links`) or drop the numeric link count from the row, leaving the `1001 documents` token intact for the automatic refresh.

### 2.2 Lean documentation claim is false and the module map is incomplete

`docs/FORMALIZATION.md:27` states that the source files avoid `sorry`, custom `axiom` declarations, and `native_decide`. The comment-stripped Lean scan finds three `sorry` occurrences in two analytic target files inside the Lean library and three `native_decide` steps in a standalone root Lean file outside the library; custom `axiom` declarations are zero. The sentence is literally false and already contradicted by public audit reports.

The module map in the same file lists 32 of the 72 `YM` module directories; 40 directories and the root Lean file are absent. The workspace sentence at line 7 (`171 Lean source files across 72 module groups`) is correct for the `YM` library and is automatically refreshed, but the workspace also holds one additional standalone Lean file outside the library. Keep the auto-refreshable sentence unchanged and append a scope clarification, and extend the module map (or state explicitly that its table covers only earlier module groups).

Proposed replacement for the hygiene sentence:

> The `YM` library has no custom `axiom` declarations. Three declared `sorry` placeholders remain in two analytic target files, and the standalone file `lean/earlier report.lean` outside the library uses `native_decide` for three finite integer inequalities; none of these is a proved analytic declaration.

Proposed scope sentence after line 7:

> The count covers the `YM` library; `lean/earlier report.lean` is one additional standalone source file outside the library.

### 2.3 Stale coherence target and strong-coupling wording

`OPEN_PROBLEMS.md:40` and `docs/GLOSSARY.md:67` still state the coherence target `R_coh <= C n'^2`. The public record already contains the sharp `n'^3` alternative (`RESULTS.md:129-130`), the product-Gaussian all-chaos `C = 1` bound `R_coh <= n'^3` (`RESULTS.md:299-301`), and a nonlocal reflection-positive common-mode example with `R_coh ~ n'^4` (`RESULTS.md:541`); prior public audits record that the raw `n'^2` form fails in the product-Gaussian testbed. Proposed target wording for both files:

> Prove the all-`f` bound `beta <= 1 + K_0 / n` and coherence `R_coh <= C n'^3` (codimension-2 patch cancellation) for Wilson and for every intermediate non-Wilson tower law. The older `n'^2` form fails in the product-Gaussian testbed; the product-Gaussian full-space `C = 1` bound and the nonlocal reflection-positive `R_coh ~ n'^4` common-mode example are the current benchmarks. Both targets remain open for Wilson and intermediate tower laws.

`OPEN_PROBLEMS.md:72-74` states without an unconditional qualifier that `(G2-rest)` remains unproved at `beta_W = 0.4` or `0.5`. This conflicts with `STATUS.md:27-30` (a conditional hybrid certificate reaches `0.539`), `ERRATA.md:45-52` (the Round-3 result holds only under explicit residual scalar caps, with unconditional frontier `0.3626`), and `research/R12_NONKP_CEILINGS.md:17` (the 0.539 certificate is conditional and not proved unconditionally). Proposed replacement:

> 19. **Strong-coupling ceiling.** Unconditional frontier estimates stay near `0.3626` (conditional star/flow windows near `0.36`; local star/polymer ceilings near `0.38`). Conditional Round-3 hybrid `(G2-rest)` certificates reach `beta_W = 0.539` only under explicit residual-cap and finite-completeness hypotheses and are not unconditional; `(G2-rest)` remains unproved unconditionally at `beta_W = 0.4` or `0.5`, far below the crossover near `2.2`.

### 2.4 RESULTS integrity, duplicates, and prominence

`RESULTS.md` carries 8 malformed entries with missing bold titles (`- **:` at lines 232, 290, 347, 377, 378, 400, 472, 474) and 34 entries with an extra space before the body colon (`**Title** :`). Both classes are mechanical repairs: move the existing title inside the bold span and drop the stray colon, and collapse `** :` to `** `.

`## Recent additions` spans lines 107 to 615 with 506 bullet entries. Near-duplicate title clustering finds 126 pairs in 36 clusters. The largest clusters repeat the same result families: higher-chaos truncation and PSD certificates (10 entries), fibre-margin `alpha_D` and `lambda_min(D_block)` checks (8), all-N exponential closure and `m4/t^16` terms (6), weighted coherence versus M2 fibre factors (6), holonomy extrema and shape scaling (6), R9 Gram-margin and tower summability (6), flux/twist sector splitting (5), and wall-bridge trace budgets (5). Coherence-related entries also mix product-Gaussian full-space, weighted-coherence, and common-mode quantities without per-entry qualification. New entries are appended at the bottom of the section, so the newest material has the lowest prominence.

Recommended edits: repair the malformed and spaced-colon entries; add a precedence sentence at the top of Recent additions pointing to `ERRATA.md` and the canonical coherence record; mark or qualify superseded entries after review instead of deleting them silently; and surface the newest batch at the top of the section or in a short "Latest wave highlights" block.

### 2.5 Snapshot dates, review, and changelog

`STATUS.md:3` is dated 2026-12-22; `reviews/CONSOLIDATED_REVIEW.md:3` is dated 2026-12-21 and its strong-coupling bullet (lines 34-41) stops at `0.3637` and `0.3626`, omitting the conditional 0.539 hybrid certificate and its residual-cap caveat. `CHANGELOG.md:5` latest entry is `1.3.0 - 2026-12-22` ("nine research updates") while the archive carries 975 reports. Bump both snapshot dates at wave close, add the qualified conditional-certificate sentence to the review, and add a `1.4.0` changelog entry summarizing the recent-wave intake.

### 2.6 Prominence hierarchy

The README Selected results section mentions neither the conditional strong-coupling 0.539 advance nor the product-Gaussian coherence `C = 1` and weighted-coherence `K_W = 2` results. `STATUS.md` mentions 0.539 but not the coherence benchmark. Both topics live only inside the long RESULTS tail. Two short README bullets linking to existing public reports (`research/STRONG_COUPLING_HYBRID.md`, `research/R12_NONKP_CEILINGS.md`, `research/PRODUCT_GAUSSIAN_ALLCHAOS_COHERENCE_C1.md`, `research/WEIGHTED_COHERENCE_FIBRE_FACTORS.md`) would restore the hierarchy:

> - **Conditional strong-coupling advance.** Conditional hybrid `(G2-rest)` certificates push the strong-coupling window to `beta_W = 0.539` under explicit residual-cap and finite-completeness hypotheses; the certificate stays conditional, and the actual Wilson crossover remains open.
> - **Coherence and weighted-coherence benchmarks.** Product-Gaussian all-chaos `R_coh <= n'^3` with constant `C = 1`, the weighted-coherence constant `K_W = 2`, and a nonlocal reflection-positive `R_coh ~ n'^4` common-mode obstruction bound the coherence route; actual Wilson bounds remain open.

## 3. Candidate queue findings

### 3.1 Snapshot dynamics

At the window start the queue listed 707 candidate packages; 706 parsed (439 distinct slots); one package vanished during the scan. No candidate had yet moved to processed. Package files, manifests, and title and summary metadata were readable for all 706 parsed packages; no SHA-256 mismatch was found between manifests and payloads.

### 3.2 Metadata blockers will fail the public gate

Manifest titles, summaries, and recent-result notes bypass the text sanitizer and are written directly into `research/INDEX.md` and `RESULTS.md`. At snapshot, 24 packages across 17 slots carry a forbidden metadata hit: 15 packages with two internal route-name phrases (reserved internal wording for the mass-gap and block-averaging routes) in title, summary, or results note; 4 packages with a slot-style label in summary or results note; and 5 packages with a wave-style label in title or summary. One slot has a clean fourth package that should be preferred; all other affected slots need the metadata text rewritten (for example `mass-gap route` and `block-averaging route`, with labels removed) or rejected before apply. Full package and field details are in the internal integrator action list.

### 3.3 Broken staged links and a destination collision

Two packages place their report in a nested destination directory (`research/<subdir>/...md`). The standard archive footer appended at integration uses top-level relative links, so five footer links per package resolve to non-existent paths and the documentation gate fails. These should be rejected or republished at a top-level research path, or the footer repaired for nested destinations.

One candidate targets `research/C16_RATIONAL_LEAN_CORE.md`, a destination already present in the public tree. Applying it would overwrite an existing public report while the research-index row for that filename remains unchanged. A new destination or rejection is required. No other destination collides with the public tree.

### 3.4 Version families, destination reuse, and duplicate titles

The queue is not one package per report: 132 slots hold two or more packages. Of these, 61 slots are identical resubmits only and 71 slots are version or identity-review families with differing content hashes, titles, summaries, themes, or destination sets. In total 230 destination paths are shared by 399 packages; the largest repeats are one report destination submitted 13 times and one report plus Lean file plus four helper files submitted 12 times. There are no cross-slot destination collisions.

Duplicated destinations create a metadata hazard: research-index insertion dedupes on the filename row (the first applied summary wins) while every later package overwrites the report file; if a later version also changes the title or results note, another RESULTS entry can be appended. Apply exactly one canonical package per slot (recommended: latest creation time with verified hash and preferred metadata) and reject stale versions.

Across distinct slots, 17 near-duplicate title clusters cover 43 slot pairs. The largest clusters are: seven actual-Wilson E / mass-gap / H2 consumer contracts; five weighted-coherence `K_W = 2` and Lemma L counterexample reports; four `n^-2` SDPI optimizer reports; four weight-6 dictionary reports; four corrected Borel-Stokes jet reports; three constructive-RG verdict and audit reports; and three closed negative spin-network support reports. These clusters include errata and supersession chains, so they should be reviewed as editorial groups rather than listed as independent confirmations.

### 3.5 Theme routing dominates the prominence hierarchy

Manifest themes are 641 principal, 40 block, and 25 existence (91% / 6% / 4%), whereas the public research index is 213 principal, 550 block, and 212 existence (22% / 56% / 22%). A naive-Bayes classifier trained on the public index (leave-one-out accuracy 82.0%) flags 409 packages whose manifest theme differs from the predicted theme with margin at least 2.0: 263 predicted block, 145 predicted existence, and 1 predicted principal. High-confidence examples include literal L10 moving-coboundary and O4c/UV-OS reports submitted as principal, and fibre-margin, SDPI Gram, coherence, and multi-sheet cap reports submitted as principal. The classifier is a review aid, not an automatic rewrite; per-package predictions are in the candidate register. Without theme correction, block and existence results will land in the mass-gap and principal-box section of the research index, flattening the public prominence hierarchy.

### 3.6 Label and scope discipline

Of 444 unique report destinations, 61 contain no recognized evidence label and 92 have no label-declaration block in their first 5,000 characters. A literal "Integrator card" appears in 526 of 706 packages. Sixty-one manifest summaries contain no scope keyword (such as open, conditional, toy, finite, testbed, Gaussian, model, proved, counterexample, or numerical), so their index rows carry no scope cue. These reports should receive a label sentence and an explicit actual-Wilson scope sentence before promotion, or pass manual editorial review.

### 3.7 Overclaim and stale-count screens

Metadata strong-verb screening returned one candidate: a title reading "Proves a Cutoff-Scaling Gap Theorem and Precise Failing Lemma for Constructive Yang-Mills Mass-Gap Proofs" whose summary scopes the theorem to a cutoff-scaling transfer gap and leaves the rescaled Wilson gap open. It is a scoping theorem, not a mass-gap claim; renaming to "Cutoff-scaling transfer-gap theorem..." would prevent misreading by index readers.

Body screening returned five line hits after negation and scope filtering; manual review found only open-target lists and scoped statements. No unqualified actual-Wilson proof claim was found in primary reports or manifest metadata at this snapshot. The stale-count screen found one metadata tally (a campaign-internal report count) and twelve body hits that are external-repository counts or historical audit snapshots; no candidate asserts a stale public corpus count.

## 4. Reproducibility and checks

- Audit script: pure standard library, read-only on the public tree and candidate inbox; writes `audit_snapshot.json`, `audit_snapshot.md`, `candidate_register.json`, and `candidate_register.tsv` beside itself.
- Self-checks passed: count sum equals report total; offline docs check passes; count surfaces present; candidate packages parsed; theme model trained; label statistics present.
- Public gates at snapshot: offline docs check passed (1001 Markdown files, 12,520 relative links, 27 required files); the public tree passes the public audit and prose gates; the same three gates pass on the staged candidate report and refreshed index in a sandbox copy.
- Re-run the audit script for a current snapshot before applying edits; line numbers and counts are snapshot-specific.

## 5. Proposed integrator edits (summary)

1. `docs/FORMALIZATION.md`: replace the false hygiene sentence (line 27) with the accurate placeholder and standalone-core wording above; append the scope sentence after line 7 without changing the auto-refreshed sentence; extend the module map with the 40 missing `YM` directories and the root Lean file (or state its pre-later-wave scope).
2. `OPEN_PROBLEMS.md`: update item 8 and item 19 as above; `docs/GLOSSARY.md`: update the SDPI coherence bullet as above.
3. `README.md`: update or drop the stale manual `1,300+ links` count in the documentation row; add the two new Selected results bullets and links.
4. `RESULTS.md`: repair 8 malformed and 34 spaced-colon entries; add a precedence pointer and latest-highlights block; review the 35 near-duplicate clusters and mark superseded rows after errata review.
5. `STATUS.md`, `reviews/CONSOLIDATED_REVIEW.md`, `CHANGELOG.md`: bump snapshot dates, add the qualified conditional strong-coupling sentence, and add a `1.4.0` entry.
6. Candidate queue: fix or reject the 24 metadata-blocked packages, reject or repair the 2 nested-link packages, resolve the 1 existing-destination collision, select one canonical package per slot (71 version-review slots), consolidate the 17 near-duplicate title clusters, correct theme routing for the high-confidence review packages, and require label and scope sentences for the flagged reports before promotion.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
