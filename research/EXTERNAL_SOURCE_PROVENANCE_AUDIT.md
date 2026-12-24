# External source provenance, line locks, and licence boundaries

**Scope.** Independent verification of the primary-source identity, licence/credit boundary, and load-bearing line-level statements for six external source families used by the current Yang-Mills source-audit effort. This is a provenance and source-fidelity audit, not a new mathematical proof; actual four-dimensional SU(2) Wilson existence and mass gap remain OPEN. Labels PROVED below apply only to registry/line-lock facts.

## Findings at a glance

| Source family | Pinned primary identity | Licence / reuse boundary | Line-level verdict |
|---|---|---|---|
| A. T. Smith, conditional mass gap | Zenodo record 24094979, DOI 10.5281/zenodo.24094979 (2026-11-09; updated 2026-12-04) | CC-BY-4.0; reuse with attribution | PROVED source line-locks; mass gap explicitly conditional on fixed-box defect bound |
| T. Balaban, RG2 | Comm. Math. Phys. 116(1) (1988) 1-22, DOI 10.1007/BF01239022, Project Euclid cmp/1104161193 | Springer TDM metadata only / Project Euclid open-access page; cite-only, short quotes only | OCR line-lock of Lemmas 1-2/(1.33)-(1.43); page-image print lock OPEN |
| an external public claim Yang-Mills package | github.com/yang-mills-group/YM commit 319ecd5274241200b27bb5b143a59133fd670ea6 | Apache-2.0 with preserved upstream notices; attribution does not imply endorsement | PROVED tree counts and README line-locks: no unique infinite-volume limit, no mass gap |
| Goldstein-Guevara scalar QED3 | github.com/marikgoldstein/qed3-mass-gap commit ae798153b56caf21b5efdfac843fa8aeece07744 | Apache-2.0; credit authors and Scott Armstrong for 28 unchanged Lean files | PROVED provenance: 3D abelian Higgs, deep Higgs fixed ratio, subsequential; not 4D Wilson |
| Yi Yu, SU(3) plaquette bounds | Zenodo record 25530047, version 10, DOI 10.5281/zenodo.25530047 | NO licence declared; all rights reserved by default; cite-only, do not redistribute | PROVED provenance/scope: SU(3) fixed beta=6 lattice interval; no continuum/gap; conditional class nonempty open |
| Lean repositories | 4Y-M@6cc48089 (MIT); ColinBundschu/mass-gap@9a93f328 (Apache-2.0); scottnarmstrong/balaban-lean@493e9eb9 (Apache-2.0); bharathsrivats/fisher-lorentz-formalization@43ed0011 (Apache-2.0) | Permissive licences with attribution/notice obligations | PROVED provenance; errata: 4Y-M conditional on orbit bound (A)/Conjecture R.3 and v5 DOI unregistered; bharath 664-theorem claim unsupported (304 theorem+lemma tokens) |

## 1. Smith: conditional mass gap and Lean companion

- Primary record: Zenodo 24094979 (concept 24094978), DOI 10.5281/zenodo.24094978/24094979, title "Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap, and a formal companion in Lean", creator Alexander Thomas Smith, publication 2026-11-09, `license.id = cc-by-4.0`, open. Files: PDF 2,891,006 B (MD5 ae65e8c2a4795dc584fd0441ed180663), `paper_source.tar.gz` 623,348 B (MD5 b030a6a919e956a9fde498a9551c8040), `lean_companion_sources.tar.gz` 4,391,623 B (MD5 bb1b305c642c1a28807d22a864e076f4).
- Line-locks in the TeX source snapshot:
  - Abstract: mass gap is proved "under one hypothesis on the family"; the free-energy defect of a box of admissible side is "at most 2/137 at every cutoff from some depth on"; boxes are dyadic multiples with sides growing faster than depth.
  - Abstract plus Lean status table: 132 tracked results = 1 Balaban theorem + 80 verified + 44 verified from named inputs + 7 partly formalized; 1,077 Lean files.
  - Section 1: if D_N(h;l0) <= 2/137 for every N >= K (following from D_K <= 3/274 at one cutoff and C_B exp(-dK) <= 1/274), cutoff Hamiltonians have gap at least l0^{-1} log(3425/3416), uniformly on tori of side 2^j l0; dyadic sides l_N = 2^{j_N} l0 with N 2^{-j_N} -> 0.
  - Section 9: C_* = 1708/25, s_* = 2/137, C_* s_* = 3416/3425 < 1. Lemma (dyadic doubling of the defect): delta_{j+1} <= C_* delta_j^2 and gap >= l0^{-1} log(1/q). The printed rational tuple for the step has weighted sum 8 c0 + 4 c1 + 2 c2 + c3 = 1708/25 (checked in exact rational arithmetic). Proposition (fixed-box seed to the hypothesis) carries the same constants; Remark (the seed) states explicitly "This paper does not prove it."
- Verdict: PASS for the conditional constants and labels. The sharpened constant 426149/6250 is strictly below Smith's printed C_* = 1708/25. Any citation omitting the one-box defect hypothesis or asserting an unconditional mass gap from Smith is an overclaim. Reuse allowed under CC-BY-4.0 with attribution to the author, title, DOI and version.

## 2. Balaban: RG2 metadata, OCR line-lock, and missing page image

- Primary metadata: Crossref DOI 10.1007/BF01239022, author Tadeusz Balaban, Communications in Mathematical Physics 116(1), 1-22, March 1988, Springer; title in Crossref "Renormalization group approach to lattice gauge field theories"; Project Euclid page gives "Renormalization group approach to lattice gauge field theories. II. Cluster expansions", Volume 116, Number 1 (1988), 1-22, "Full-text: Open access". Crossref licence field is Springer TDM only; the OCR page carries "(c) Springer-Verlag 1988". Boundary: cite-only, short locators/quotes only; do not redistribute full text. Five sibling Balaban CMP papers checked via Crossref (CMP 99 389-434; CMP 102 255-275; CMP 102 277-309; CMP 122 175-202; CMP 122 355-392), all TDM-only.
- Publisher OCR (from Project Euclid `cmp/1104161193.pdf`): 22 pages; journal line "Commun. Math. Phys. 116, 1-22 (1988)"; copyright line; Lemma 1 with eq. (1.33); analyticity line for Y'_k(Y,U,J,B) on the space with |B| < epsilon_1 g_k^{-1} (1.34)-(1.35); Lemma 2 with (1.41); analyticity on space (1.34) and two-term decomposition (1.42); bound (1.43); gauge invariance for G^c-valued transformations near G-valued ones.
- Erratum: four files previously treated as Balaban RG2 PDFs are HTML/bot-block pages, not PDFs: `rg2_exact.pdf` and `rg2_try.pdf` are Incapsula challenge pages, `springer.pdf` is an HTML page, and `rg2_wb.pdf` is HTML/XML. No printed page image of pp. 9-11 has been obtained in those artifacts. The complex-B holomorphy input is therefore OCR-locked only; the page-image print lock remains OPEN and should be stated as such.

## 3. an external public claim Yang-Mills package: exact counts and explicit non-claims

- Repo yang-mills-group/YM, commit 319ecd5274241200b27bb5b143a59133fd670ea6 (2026-11-25T14:43:55Z), Apache-2.0, 93 stars; original-submission repo yang-mills-group/an external public claim-YM-20261028 also Apache-2.0.
- Exact recursive tree at that commit (not truncated): under `submissions/openai-20261028/submission`, 9,508 blobs, 9,477 `.lean` files, 97,489,911 bytes; 10,600 total tree entries.
- Line-locks (remote file SHA-256 recorded): root README line 5 says the submission "proves that a relativistic quantum field theory satisfying the Wightman axioms can be constructed as a scaling limit of four-dimensional Wilson lattice gauge theory for any simple compact gauge group. It does not prove that the infinite-volume limit is unique or that there is a mass gap." Line 58 says posting is not endorsement/certification; line 62 says code/docs are Apache-2.0 subject to preserved upstream notices. Submission README line 9: "For every strictly increasing sequence of volumes, it has a subsequence and a continuum hierarchy"; line 26: "A positive mass gap, general exclusion of continuous-mass generalized free fields and all-orders MS-bar matching are outside its scope." NOTICE lines 4-5 preserve original authorship/third-party notices; lines 14-15 state attribution/inclusion does not imply endorsement or certification.
- Verdict: PASS for statement-fidelity/existence-context use; not a mass-gap input. Reuse allowed under Apache-2.0 with NOTICE attribution; do not describe the group as certifying or endorsing the submission.

## 4. Goldstein-Guevara: 3D abelian Higgs Lean package

- Repo marikgoldstein/qed3-mass-gap, commit ae798153b56caf21b5efdfac843fa8aeece07744 (2026-12-22T23:23:48Z), Apache-2.0, 406 blobs, 396 `.lean` files, 11,392,046 Lean bytes (tree not truncated).
- Ownership/credit: README states the whole package is Apache-2.0, copyright 2026 the authors; `lean/Balaban/` contains 28 unchanged files from Scott Armstrong's balaban-lean under the same Apache-2.0 (`lean/Balaban/LICENSE`). Independent tree comparison: 28/28 `lean/Balaban/*.lean` blob SHAs identical to scottnarmstrong/balaban-lean@493e9eb9; LICENSE blob identical; `lean/Balaban/README.md` is not byte-identical.
- Scope line-locks: README title "The mass gap of the three-dimensional abelian Higgs model"; limits have continuum limit "along a subsequence"; every continuum limit has a mass gap mu > 0; proof holds in a deep Higgs-phase window with e^4 small compared to -m^2 and fixed ratio lambda/e^2; Lean 4.35.0-rc2; 396 files/about 194,300 lines/no `sorry`/axioms propext, Classical.choice, Quot.sound (source claim; kernel build not replayed in this audit). Not claimed: uniqueness, limits without subsequences, gap size; "Is the theory actually scalar QED3? It is not shown that the limit is actually the standard abelian Higgs action." Lean README adds: nothing about rotations, other observables, Wightman theory, or uniformity in the ratio. `lean/Paper/PaperKappa.lean:55` states `theorem mainThmK : forall kappa > 0, GoalK kappa` with no hypotheses (line 9 docstring).
- Verdict: PASS for provenance/scope; credit Marik Goldstein, Alfredo Guevara and Scott Armstrong. This is 3D scalar QED/abelian Higgs, subsequential and deep-Higgs; it is not 4D pure SU(2) Yang-Mills and must not be cited as a 4D Wilson input.

## 5. Yi Yu: SU(3) plaquette certificate with no licence

- Zenodo record 25530047, version 10, DOI 10.5281/zenodo.25530047 (concept 25151622), title "Certified bounds on the plaquette of four-dimensional SU(3) lattice Yang-Mills theory at beta=6", creator Yu, Yi (New York University), created/updated 2026-12-22T19:17:53/54Z, access_right open. Metadata contains **no license field**; open access metadata is not a reuse licence, so treat as all rights reserved: cite-only, do not redistribute the 213 MB package or paper.
- Files: YY-2026-52-r10.tar.gz (213,054,226 B, MD5 bda030413f21bc5aa614d6808c4ccbf9) and YY-2026-52_paper.pdf (329,148 B, MD5 fe6983b96526382542f63c597650db86); local copy of the paper matches size and MD5.
- Line-locks in the paper text: abstract "No uniqueness, no symmetry beyond translations and no reflection positivity of the state is assumed"; "We do not establish that this class is nonempty; the conditional bounds apply if the translation-invariant Wilson Gibbs state is unique"; "The argument is at fixed lattice spacing and does not address the continuum theory or its mass gap"; "All checks were carried out by AI agents and programs; there has been no human peer review." Theorem 1: for all translation-invariant infinite-volume Wilson Gibbs states at beta = 6, exact rational bounds 11177121248329888598845/42501298345826806923264 <= P <= 30683688675093134693969/42501298345826806923264, approximately 0.262983 <= P <= 0.721948, no reflection positivity or uniqueness assumed. Theorem 2 is conditional, and the state class nonempty is explicitly not established. Lemma 10 and Lemma 11 locators are present.
- Verdict: PASS for fixed-spacing SU(3) beta=6 lattice plaquette bounds and scope; not 4D SU(2), no continuum, no mass gap, no uniqueness, no existence of the Theorem 2 class; certificate packaging is a reusable template only. Cite author, title, DOI and version 10; copy nothing.

## 6. Lean repositories: licences, pins, and scope errata

| Repository / commit | Licence | Verified scope / line-level finding |
|---|---|---|
| anaxia-research/4Y-M, current HEAD 6cc48089cedaf719cde2911d0058bbf42b922460 (commit 2026-12-23T15:12Z; prior pin 3cd8b6b54b) | MIT, Copyright (c) 2026 Deep Bhattacharjee | README (503 lines) says mass gap in every Wightman continuum limit along the asymptotic-freedom tuning is "proved from (P)" given one bound (P) on one fixed box; box certificate X(1012;b) <= x* on 2024^3 x 1012 for 0 <= b <= 1/3 proved in StarCert.lean; orbit bound (A) is "the one input of the main corollary"; (P) is "proved from (A)"; closure beyond beta_W = 0.3626 is "conjectured (Conjecture R.3)". Table claims 2,749 audited declarations (including auxiliary) and only propext/Classical.choice/Quot.sound. v5 DOI 10.20944/preprints202611.1282.v5 returns 404 at Crossref and DataCite; v4 DOI was registered 2026-12-08. Verdict: conditional on orbit bound (A)/(P), not unconditional; update pin; kernel replay is separate work. |
| ColinBundschu/mass-gap, 9a93f328885f0c6336bd3552e497f731bf07ec54 | Apache-2.0 | README describes an in-progress Lean formalization; still-to-complete list includes uniform lattice mass gap and weak-coupling continuum limit; answers depend on pending spacetime covariance; explicitly not a complete Yang-Mills proof. Not publication-ready; no proof input. |
| scottnarmstrong/balaban-lean, 493e9eb97292ebf6070c1c217a09bcf1adc23857 | Apache-2.0 | Low-temperature RG for classical O(N) spin models; status unfinished, two frozen main theorems neither proved, exactly two registered sorry placeholders, no axioms. Not Yang-Mills; source of 28 unchanged files used by the 3D scalar QED package. |
| bharathsrivats/fisher-lorentz-formalization, 43ed001196379b1a9421e77cdb03144209210a5a | Apache-2.0 | README claims "664 theorems at this commit"; independent fetch of all 41 .lean files / 6,028 lines finds 304 line-start theorem/lemma tokens (315 all word occurrences): erratum, do not repeat 664. Scope otherwise consistent: strong-coupling finite-torus Wilson area law and clustering only; in 4D area-law threshold |beta_W| < 1/(4(d-1)) = 1/12, clustering q = 16(2n-1)|beta_W| < 1 = 80|beta_W| < 1; nothing about continuum limit, physical mass gap, or Clay problem. |

## Licence and credit register

- Permissive reuse with attribution/notice: Smith (CC-BY-4.0); an external public claim yang-mills-group/YM (Apache-2.0, preserve NOTICE); Goldstein-Guevara (Apache-2.0, credit authors and Scott Armstrong); 4Y-M (MIT, credit Deep Bhattacharjee); ColinBundschu/mass-gap, balaban-lean, fisher-lorentz-formalization (Apache-2.0, credit authors).
- Cite-only, no copying or redistribution: Balaban CMP articles (Springer TDM metadata; short locators/quotes only); Yi Yu Zenodo 25530047 (no licence field; all rights reserved).
- All unrefereed preprints and repositories remain unrefereed/claimed; this audit verifies provenance and line locks, not peer review.

## Corrections to apply in citing work

1. Balaban RG2: replace any claim of a page-image print lock with "OCR-locked only; page-image artifacts are HTML blocks; print lock OPEN."
2. Smith: retain the conditional fixed-box defect hypothesis 2/137 and exact constants C_* = 1708/25, s_* = 2/137; 132 results = 1 + 80 + 44 + 7, 1,077 Lean files; do not cite the Lean companion for the mass-gap chain.
3. 4Y-M: update the pin to 6cc48089 (or list both pins), label the mass gap conditional on orbit bound (A)/(P), note Conjecture R.3 beyond 0.3626, and do not cite the v5 DOI as registered yet.
4. bharath: remove the 664-theorem count or replace with 304 theorem/lemma tokens across 41 files / 6,028 lines.
5. Yi Yu: label SU(3) fixed beta = 6 lattice plaquette bounds; conditional Theorem 2 state class nonempty not established; no continuum/gap; cite-only.
6. Goldstein-Guevara: 3D abelian Higgs/scalar QED3, deep Higgs fixed ratio, subsequential, not standard scalar QED3, not 4D SU(2); credit Scott Armstrong for 28 unchanged files.
7. an external public claim: formal Wightman construction along subsequences, no unique infinite-volume limit and no mass gap; preserve NOTICE and do not imply endorsement.

## Reproduction

A pure Python 3 standard-library script reads the captured registry metadata and archived primary texts, verifies hashes, line-locks, rational constants, tree counts, and scope statements, and exits zero only if no check fails. Checks for trimmed binary artifacts are reported separately as SKIP and are not counted as passes.

## Remaining open items

Balaban RG2 page-image verification and the complex-B holomorphy verdict; full dependency/OCR boundary audit and clean rerun; Lean kernel build and axiom replay; hand-audit of Yi Yu Lemmas 10 and 11. Actual four-dimensional SU(2) Wilson existence, uniqueness and mass gap remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
