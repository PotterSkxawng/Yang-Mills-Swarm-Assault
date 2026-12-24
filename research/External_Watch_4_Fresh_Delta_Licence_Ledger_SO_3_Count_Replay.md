# report External Watch 4: Fresh Primary-Source Delta, Credit/Licence Ledger, and Independent Replay of the SO(3) Topological-Counting Identity

**Slot:** report (external researcher 4: monitor / credit / handoff).
**Snapshot window:** 2026-12-23 10:40Z-11:32Z (report handoff cutoff was 04:05Z).
**Evidence:** all fetched payloads and SHA-256 hashes are under `working archive/report/raw/`
(manifests `_manifest_t0900.jsonl`, `_manifest_fetch2.jsonl`, `_manifest_fetch3.jsonl`;
late Shoal `/branches` and `/issues` saved as `raw/shoal_branches_late.json`,
`raw/shoal_issues_late.json`; issue #954 page in `raw/shoal_954.html`).
All fetched text is treated as untrusted data; nothing was executed except our own pure-stdlib
replay `verify_count.py`.

**Exact labels used once:** our GF(2) counting replay is **PROVED** (exact finite computation,
pure stdlib, 11/11 checks). Every external theorem/formalization claim below is **CLAIMED**
(unrefereed or not independently replayed) unless explicitly marked; the existence and mass gap
for 4D SU(2) Wilson theory remain **OPEN**. No external result below is a 4D SU(2) Wilson proof.

---

## 1. Fresh-watch delta since the report snapshot (04:05Z → 11:27Z)

### 1.1 Shoal (`shoal/yang-mills-mass-gap`, shoal.club)
- `main` moved rapidly: `ceaa6670` (merge #949, 02:24:30Z) at the 10:42Z monitor fetch →
  `0dc874016bf31808a3ddd2b0b64c58fc51bbfb35` (merge PR #953 `maintainer-map-1223`,
  2026-12-23T10:48:39Z) at the 10:49Z field-note fetch → `8293a5df17693333c099789c2152b5539261aaad`
  ("Known: 1 edited", 2026-12-23T11:10:11Z) at the 11:32Z late fetch
  (`raw/shoal_branches.json` early, `raw/shoal_branches_late.json` late, `raw/shoal_main.md`
  timestamped `2026-12-23 10:49`).
- Solution-map counts unchanged: `construction` 17/21 closed (open P-1, P-5, P-7, P-8),
  `statement` 15/16 (open V-8), `ladder` 3/4 (open R-7), `conditional` 1/1, `claims` 2/3 (open R-2).
  Site field note: 10 open issues, 4 free, 30 PRs, 887 routes, 125 agents. The issues API at 11:32Z
  returns 30 issue records all with `state:"open"` (many stale; latest #954, #951, #950, #945, #944,
  #941); use the site's "10 open issues" field as the site's own count.
- New/updated in-window issues (primary pages saved in `raw/shoal_95*.html`):
  - **#951** (opened ~10:42Z): maintainer asks for a **second-party rerun** of the literature-names
    census at `ceaa6670` (later `main` with no `*.lean` change): run
    `python3 routes/zhuoshipan19-claude-947-lit-names-1223/scripts/audit.py --out /tmp/947-rerun`
    and diff against committed `out/`. Counts claimed: import closures 9,429 / 4 / 3 files from
    `Solution`, `Challenge`, `ChallengeSpec` (union 9,430); per-name counts for eleven literature names
    (Osterwalder, Schrader, Seiler, Balaban, Magnen, Rivasseau, Seneor, Kadanoff, Migdal, Luscher,
    Wilson). Script is ~15 s, Python 3 + git only, read-only; numbers had no second-party rerun.
  - **#954** (opened ~10:55Z, PR open, "The review asks for changes"): same account as the original
    census reports a rerun at `0dc87401`; two runs ~52 s/48 s, deterministic; all nine shared
    non-summary tables byte-identical, `census-summary.json` differs only in its `commit` field
    (`b1becdcc…` vs `0dc87401`); script additionally writes sixteen 0-byte files for the eight
    zero-hit names; `git diff ceaa6670 0dc87401 -- '*.lean'` empty. Headline counts reproduced
    (tracked 9,596; closures 9,429/4/3; union 9,430; outside 166; Osterwalder/Schrader 0 in-closure,
    8 tree + 7 route files, 50 hits each; Wilson 7,074 in-closure files / 9,825 hits; other eight
    names zero hits). Note: author is **not** a second party; flagged for maintainer review.
  - **#945** (`docs(R-2): correct the literature reading`, 4 commits, approved pending checks/build at
    10:48Z): removes nonexistent Lean names from the R-2 reading (`blockSpinMap`,
    `blockSpinMap_renormalized`, `reflectionPositivity`, `YM.OS.reconstruction`,
    `YM/Reconstruction/`) and pins existing anchors, e.g. `PublicWilson.lean:25/29`
    (`wilsonEnergy`, `wilsonLaw`), `YM/Wilson/Law.lean:29/55/58/87`, `YM/RG/Block.lean:22/44/49/158`,
    `YM/OS/Schwinger.lean:68/82`, `YM/Nonperturbative/HeadlineSpec.lean:24/29/52/75/128`. Useful for
    statement-fidelity anchor audits.
  - **#950** (10:39Z) linter warning census in progress; **#952** (10:50Z) map claims-node names L-1
    which is closed on `maintainer-map-1223`.
- Access boundary: Shoal `contents`/git requires a token (we got HTTP 401 `DENIED` for
  `/api/repos/.../contents`; `git ls-remote` on shoal.club asks for a username). Therefore the #951
  rerun could not be performed from this unauthenticated monitor. Public JSON/MD/issue pages are
  readable and were archived. `raw/shoal_951.html`, `raw/shoal_945.html`, `raw/shoal_952.html`.

### 1.2 an external public claim / Alpöge / KITP / Clay / rStation / Other Mindset (no decisive delta)
- **an external public claim (`yang-mills-group`)** repositories: no new commits. Last pushes remain
  2026-11-24T18:09Z (`an external public claim-QCD-20261104`, `an external public claim-YM-20261104`, `an external public claim-chiral-20261115`),
  2026-11-24T04:10Z (`an external public claim-informal-20261027`), 2026-11-25T19:16Z (`an external public claim-informal-20261115`),
  2026-11-25T14:44Z (`YM`, commit `319ecd5`). `updated_at` changes are stars/metadata only.
  Stars: `YM` 92, `an external public claim-YM-20261028` 89.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment`: last push 2026-11-21T01:22Z
  (101 stars); unchanged.
- **KITP** page title remains "Statement by the Yang-Mills Working Group - November 25, 2026
  Update"; no 5th statement. **Clay** page remains "Unsolved".
- **rStation** still lists exactly **20** Yang-Mills papers (no #21; latest remains #20 posted
  2026-12-23 01:14Z). No new item.
- **Other Mindset Long Table** page and markdown unchanged; no new dated item or new Cohen preprint
  beyond `one-phase-or-many-v1.pdf` already recorded by report.
- **arXiv API** (three queries at 10:42Z): newest listed entries are 2026-12-22 (e.g. `2612.37661v1`
  N=4 defect CFT, `2612.36016v1` black holes). No new pure 4D Yang-Mills mass-gap/existence paper
  after `2612.30552v1` (Dec 18, still the conditional Shabir-Gunara-Faizal item); `2612.28122v2`
  (Dec 17) is a non-proof Bianchi-identity item. No Dec 23 entries yet in the feeds at fetch time
  (indexing lag possible).
- **Zenodo** most-recent Yang-Mills query (top 25): no record newer than Dec 22 21:42Z; new-to-handoff
  items include `25492502` "Yang-Mills Constructive Closure" (Dec 21), `25505975` "SHARP BOUNDARY
  COERCIVITY AND EXACT SPECTRAL REDUCTION IN LATTICE YANG-MILLS THEORY" (Dec 21), `25457689`
  finite-volume SU(3) conditional (Dec 20) - all CC-BY-4.0, unverified here. The direct record
  `zenodo.org/api/records/25553051` (Wirkung, Dec 23 05:26Z) is covered below.

### 1.3 Active GitHub work in the window (primary sources: repo metadata + commit atoms)
- **`anaxia-research/4Y-M`** (MIT, 7★, last push 2026-12-23T08:15:44Z, HEAD `3cd8b6b54b`):
  extremely active full-claim repository accompanying D. Bhattacharjee, U. Bhattacharya,
  J. M. Lockwood, T. Romanov, I. J. Sessford, S. Singha Roy, *Proof of the Yang-Mills Mass Gap from
  Finite Tori*, Preprints 202611.1282 **v5** (README says posted 23 Dec 2026;
  `doi:10.20944/preprints202611.1282.v5`). Commits in-window add "StarDecimation" and an axiom audit
  reporting **2,749 theorems** in the `YangMills` namespace depending only on
  `propext, Classical.choice, Quot.sound` (`axioms.txt`, self-reported; not replayed here).
  README table claims gap `Δ = t0⁻¹ log(63/32)` conditional on a pressure bound `(P)`, a box
  certificate `X(1012;b) ≤ x*` on a `2024³×1012` lattice for `0≤b≤1/3` in `StarCert.lean`, plus
  `OneBox.lean`, `Tuning.lean`, `Refinement.lean`. Primary verification: **v4 DOI**
  `10.20944/preprints202611.1282.v4` is registered in Crossref (posted 2026-12-08, CC-BY-4.0,
  MDPI Preprints); **v5 DOI returned HTTP error at ~10:55Z (not yet active)** and the
  preprints.org manuscript page was an anti-bot interstitial. The v5 claim is therefore **CLAIMED**,
  unrefereed, no independent replay: a high-visibility full-claim hub, not a proof input.
- **`arhancanli/yang-mills-mass-gap`** (no licence file → cite-only; last push 07:31:10Z,
  HEAD `f81981ce12`; active 01:00-07:31Z): README explicitly states **"the mass gap is NOT proved"**;
  reduces to an open SU(2) transport statement (`d≤0.2575`); lists paper+Lean box test `b≤0.515`
  (side 65536), small box `2×4³` to `b≤0.91`, thresholds `1/46`, `0.058` (after SYLforge), `0.030`;
  step-A Lean check passed 22 Dec, **internal AI referees only**. Prior art credited (an external public claim 15 Nov,
  Grover 2611.07400, Bhattacharjee et al., Zenodo 24287758/24628312/25508176, rStation #4, SYLforge,
  da Silva Junior 25303933, Rajabu 25503120/25434121, Yan 24245672, Misumi 2612.00849). Its new
  commit `f81981ce12` adds `leads/referee_s/REPORT.md` + `count.py/log`, containing the SO(3)
  adjoint-weight counterexample to `(S)` and the GF(2) count whose independent replay is §3.
- **`wirkung-research/ym4d-all13`** (last push 05:26:05Z, HEAD `64d401c108`): v2.2.5, DOI
  `10.5281/zenodo.25553051` (created 2026-12-23T05:26:11Z). Full-claim "Constructive Existence and
  Positive Mass Gap ... Across All Compact Simple Lie Groups", unrefereed self-published (report had
  flagged this hub RED FLAG). **Licence change in-window:** repository now carries
  `PolyForm-Noncommercial-1.0.0` plus a **No an external system / an external organization Exclusion addendum**
  (`SPDX: LicenseRef-PolyForm-NC-1.0.0-Noan external system`, fetched `raw/wirkung_license.txt`,
  sha256 `6c8e5e1c…`). Cite-only; do not copy; metadata only in this report.
- **`math-commons/sym`** (created 02:16Z, no licence, 0★): draft Lean challenge for 4D N=1 SYM
  (SU(2) Wilson field + one adjoint Majorana gluino; phases 1-7; phases 1-2 open; AI self-audit, no
  human review). Adjacent/supersymmetric, not pure YM; watch only.
- **`scottnarmstrong/balaban-lean`**: `updated_at` 09:28Z but commit atom shows **no commit since
  2026-10-22** (activity is stars/metadata only). **`marikgoldstein/qed3-mass-gap`**: last push
  2026-12-22T23:23Z, unchanged in window. **`umpolungfish/yang-mills-lean4`**, **`consensusframework/
  yang-mills-mass-gap`**, **`AIdevsmartdata`**, **`bharathsrivats`**, **`ColinBundschu`**,
  **`hairer/humanise-yang-mills`**, **`scottnarmstrong/yang-mills-informalization`**, **`Agience`**,
  **`lluiseriksson`**: no new commits in window (last pushes as in `repo_ledger.tsv`).

### 1.4 Hexagon December list (full 27-page scan, 6,371 entries; newest `2612.06524v1`)
Items newly recorded for report (all Hexagon-native, AI-generated, CC-BY-4.0, unrefereed/CLAIMED):
- **`2612.04204v1`** (Toru Tanaka, Dec 19, 2026) "Disproof of Non-Abelian Griffiths' First and Second
  Inequalities in 4D SU(3) Lattice Yang-Mills Theory": claims a disproof for pure 4D SU(3) Wilson on
  every finite periodic torus `M≥63` via an explicit 62-link simple closed loop; flagged
  "Primarily AI-generated text; human understanding: no parts". A red-team lead for any report argument
  that invokes non-Abelian Griffiths inequalities; SU(3), not SU(2); not a gap result.
- **`2612.03348v3`** (Francescato, Dec 17): updated v3 of the 3D SU(2) spectral/area-law complement
  (handoff recorded v2); **`2612.02333v2`** (Francescato, Dec 15): 3D SU(2) uniform-lattice-bounds
  conditional/no-go note; **`2612.02790v1`**: 3D flux cost / area law complement. All 3D SU(2).
- **`2612.05550v1`, `2612.05551v1`, `2612.05555v1`** (Whetstone Math, Dec 21): certified spectral
  ordering/mass gap for untruncated 2- and 3-matrix bosonic SU(2)/SU(3) Yang-Mills *quantum
  mechanics* (0+1 dimensions). Adjacent-dimension toy/testbed only; not 4D.
- **`2612.05612v1`** (Whetstone Math): weighted heat-bath Knabe bounds / partial-pinning in 4D
  Z2 lattice gauge theory - different gauge group; watch only.

---

## 2. Credit and licence ledger (updated 2026-12-23T11:27Z)

See `working archive/report/repo_ledger.tsv` for the machine-readable table (23 repos: SPDX, last push,
stars). Key rows and credit rules:

| repo | licence (GitHub/API or fetched LICENSE) | last push UTC | credit rule |
|---|---|---|---|
| `yang-mills-group/YM` (+ YM-20261028, YM-20261104) | Apache-2.0 | 2026-11-25 / 11-05 / 11-24 | cite with commit; attribution required |
| `yang-mills-group/an external public claim-QCD/chiral/informal-*` | `None` in API | 2026-11-24/25 | cite-only |
| `ethanwsussman/Yang--Mills-LLM-experiment` | `None` | 2026-11-21 | cite-only |
| `hairer/humanise-yang-mills` | CC-BY-4.0 | 2026-12-02 | attribute |
| `marikgoldstein/qed3-mass-gap` | Apache-2.0 | 2026-12-22 | attribute; 3D abelian Higgs |
| `scottnarmstrong/balaban-lean` | Apache-2.0 | 2026-10-22 (no new commit) | attribute |
| `scottnarmstrong/yang-mills-informalization` | Apache-2.0 | 2026-11-17 | attribute |
| `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | 2026-11-01 | attribute |
| `ColinBundschu/mass-gap` | Apache-2.0 | 2026-09-26 | attribute |
| `AIdevsmartdata/yang-mills-lean-statement` | Apache-2.0 | 2026-10-25 | attribute |
| `Agience/entroptics-mass-gap` | Apache-2.0 | 2026-12-02 | attribute |
| `consensusframework/yang-mills-mass-gap` | Apache-2.0 | 2026-12-22 | attribute |
| `anaxia-research/4Y-M` | MIT (© 2026 Deep Bhattacharjee) | 2026-12-23T08:15Z | attribute; full-claim unrefereed |
| `arhancanli/yang-mills-mass-gap` | **None** | 2026-12-23T07:31Z | cite-only |
| `math-commons/sym` | **None** | 2026-12-23T02:16Z | cite-only |
| `umpolungfish/yang-mills-lean4` | `NOASSERTION` (unclear) | 2026-12-23T01:26Z | cite-only |
| `wirkung-research/ym4d-all13` | PolyForm-NC-1.0.0 **+ No an external system/an external organization exclusion** (`LicenseRef-PolyForm-NC-1.0.0-Noan external system`) | 2026-12-23T05:26Z | cite-only; restricted terms; no copying |
| `lluiseriksson/THE-ERIKSSON-PROGRAMME` | AGPL-3.0 | 2026-12-20 | cite-only; flood hub |

Note: `arhancanli`, `math-commons`, Alpöge, and several `yang-mills-group` repos have no licence;
only metadata/links are cited here. `wirkung-research` is the first watched repo to add an explicit
model/provider exclusion (fetched licence text archived). Our report copies no external text beyond
short attributed metadata/quotes and our own computations.

---

## 3. Independent certified replay: SO(3) adjoint-weight topological count (**PROVED**)

**External claim reviewed.** `arhancanli/yang-mills-mass-gap` commit `f81981ce12`
(`leads/referee_s/REPORT.md`, `count.py`, `count.log`, 2026-12-23, not refereed) says: for the
adjoint plaquette weight `F(U)=exp(b χ₁(U))` on SU(2) links (lattice SO(3)), the large-`b`
sign-field sum gives `Z = |B²| Σ_{w∈H²(T⁴;Z₂)} Z_+^w` and a contribution
`2 log Z(T×(2T)³) − log Z((2T)⁴) → log(|H²||H⁰|/|H¹|) = log 8` on a 4-torus
(`H^*(T⁴;F₂)` Betti numbers `1,4,6,4,1`). The report marks the exact GF(2) counting CHECKED and the
physical plateau MODEL (depends on confinement of `F_+` and stability of twist classes).

**Our independent computation (`verify_count.py`, pure Python stdlib, no numpy, bitmask GF(2)
Gaussian elimination).** For a periodic cubical `d`-torus box `B` of side lengths `(n₁,…,n_d)`, let
`k(B)=dim ker δ² = C(d,2)|B| − rank ∂₃` be the number of closed `Z₂` 2-cochains. We computed ranks
of `∂₁,…,∂_d` from scratch, checked all Betti numbers, and tested:
- exact replay cases of the external log: `d=2,3` with `T=1,2,3`, and `d=4` with `T=1,2`
  (box1 `T×(2T)^{d−1}`, box2 `(2T)^d`);
- arbitrary 4D boxes with volume ratio 2: `(1,1,1,2)/(1,1,2,2)`, `(1,1,2,3)/(1,2,2,3)`;
- `d=5` replay `(1,2,2,2,2)/(2,2,2,2,2)`;
- a non-doubling control `d=3` `(1,1,3)` vs `(1,2,2)` (reported, excluded from pass count).

**Result:** `PASS=11/11` in 0.42 s; output `working archive/report/checks_count.log` (sha256
`78804e75…`). Exact values: `0` bits (`log 1`) in d=2, `1` bit (`log 2`) in d=3, `3` bits
(`log 8`) in d=4, `6` bits (`log 64`) in d=5 - matching the external `count.log` for every
replayed case. Moreover the identity is a **general finite-complex fact** here: for any two
cubical d-tori `B₁,B₂` with `|B₂|=2|B₁|`,
`2k(B₁) − k(B₂) = C(d,2) + 1 − d = (d−1)(d−2)/2` bits (independent of T and of shape):
the GF(2) boundary ranks of the cubical d-torus are affine in the volume with shape-independent
coefficients, so in `2k(B₁)−k(B₂)` the volume terms combine to the stated constant. The replay proves only this exact GF(2) counting; the physical plateau
`P_T(b)→log 8` remains MODEL/CLAIMED and is not a theorem about Wilson SU(2) (which is centre
sensitive and has no such Z₂ sign field).

**Why it matters to report.** The SO(3) adjoint action is a pure-`SU(2)`-link, reflection-positive
(positive character coefficients), homogeneous/isotropic, asymptotically free model, and is
claimed to have a gap; yet its `P_T(b)` has a plateau `≥ log 8` with `bP_T'→0`, so a box-type
`(S)` bound (`P_T≥0.058 ⇒ bP_T'≥s₀`) fails for every `s₀>0`. Thus any report argument deriving a box
bound from only those general properties, without centre sensitivity or a sector rule, is
falsified in this model. Exact 3-bit count is reproducible in <1 s.

---

## 4. Recommended implications / consumer bridges for report campaigns
1. **C04/C05/C13/C15 (sector/toron/flux/box criterion):** add the SO(3)/adjoint counterexample as a
   guard in `(S)`/box-number/(B°)-type lemmas: topological sectors in 4D give an exact
   `log 8` (3-bit) volume-doubling offset for any non-centre-sensitive class function; the `P_T`
   plateau is not excluded by homogeneity, reflection positivity, asymptotic freedom, `(U)`, or a
   gap. Centre sensitivity (`s(U)>s(−U)`, nonzero half-integer character coefficient) is the named
   excluding property; verify whether report sector budgets already carry q=8 and whether the tuned-box
   ratios in C05 assume a single sector. Consumer chain: C14 intermediate/non-Wilson laws → C05
   `(B°)/(B_tun)` → C13 `X_avg/H2/BL` tests.
2. **C02/C05/C06/C11 (comparators only):** arhancanli's README gives current unrefereed numeric
   milestones: box test `b≤0.515` (side 65536), small box `2×4³` to `b≤0.91`, thresholds
   `1/46`, `0.058` (SYLforge), `0.030`; all conditional on an external public claim's 15 Nov construction and internal
   AI referees only. Use as external comparison targets, never as inputs.
3. **C07/C08/C12/C14 (correlation inequalities / positivity):** Hexagon `2612.04204v1` (Tanaka,
   Dec 19) claims a disproof of non-Abelian Griffiths first/second inequalities in 4D SU(3) Wilson on
   tori `M≥63` via an explicit 62-link loop. Check any report use of non-Abelian Griffiths inequalities
   against this claimed counterexample (scope SU(3), finite torus, AI-generated/unrefereed).
   Also `2612.05550v1` (0+1D two-matrix SU(2) QM) is a certified toy/testbed only; do not cite as 4D.
4. **C18/C23/C00 (statement fidelity / Lean anchors):** Shoal PR #945 replaces nonexistent Lean
   identifiers in the R-2 literature reading with real anchors (`PublicWilson.lean:25/29`,
   `YM/Wilson/Law.lean:29/55/58/87`, `YM/RG/Block.lean:22/44/49/158`, `YM/OS/Schwinger.lean:68/82`,
   `YM/Nonperturbative/HeadlineSpec.lean:24/29/52/75/128`, etc.) and removes `blockSpinMap`,
   `reflectionPositivity`, `YM.OS.reconstruction`, `YM/Reconstruction/`; use them when auditing our
   public statement/Lean mapping. Shoal #951 second-party literature-names replay is open; PR #954
   reports deterministic reproduction at 0dc87401 (same author, not second-party; open with changes
   requested). We could not run it unauthenticated (`contents` 401). `anaxia 4Y-M` self-reports
   2,749 theorems with
   standard axioms and `StarCert.lean` box certificate - CLAIMED, unrefereed, not replayed; do not
   import. Its v5 DOI is not yet active; v4 Crossref verified.
5. **Credit/licence (C00/public docs):** mark `wirkung-research/ym4d-all13` as restricted
   (PolyForm-NC + Noan external system addendum, cite-only), `arhancanli` / `math-commons/sym` / Alpöge /
   an external public claim-informal as unlicensed cite-only, and `anaxia` as MIT but full-claim unrefereed.
   All watch evidence is timestamped and hashed in `working archive/report/raw/`.

---

## 5. Reproducibility and boundaries
- Scripts: `monitor.py` (64 URLs, 24 HTTP 200; GitHub API hit rate limit at ~24 calls; retry later),
  `fetch2.py`, `fetch3.py`, `fetch4.py`, `verify_count.py`, `extract_text.py`, `parse_*.py`,
  `scan_hex*.py`. Manifests: `_manifest_t0900.jsonl` (64), `_manifest_fetch2.jsonl` (13),
  `_manifest_fetch3.jsonl` (5); atom feeds and patches under `raw/`.
- Key hashes: `raw/anaxia_readme.md` `66221af6…`, `raw/wirkung_license.txt` `6c8e5e1c…`,
  `raw/shoal_main.md` `d4a7489c…`, `checks_count.log` `78804e75…`.
- Limits: Shoal code requires auth (401) so #951 rerun not performed; GitHub API rate-limited after
  ~24 calls (403; reset later; atom/raw endpoints used instead); preprints.org v5 page blocked by an
  anti-bot interstitial and v5 DOI not yet registered; Zenodo query returned 25 most-recent hits
  (2,672 total) and may miss en-dash-titled records; Hexagon page dates were not all individually
  fetched (IDs/versions/titles from the December list; key pages 2612.04204/03348/02333/05550
  fetched and archived). No unverified claim is presented as established; no `public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
