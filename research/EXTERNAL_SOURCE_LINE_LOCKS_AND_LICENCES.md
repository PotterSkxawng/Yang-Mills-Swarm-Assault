# Independent line-level verification of load-bearing external sources and licence/credit boundaries

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (source provenance and line-lock only; no new mathematical theorem).** Six external source families are verified at fresh primary-source snapshots with exact DOI/commit/licence, line locks, and reproduction checks: (1) A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap*, Zenodo 24094979 (CC-BY-4.0); (2) T. Balaban, *Renormalization group approach to lattice gauge field theories II. Cluster expansions*, Comm. Math. Phys. 116 (1988) 1-22, DOI 10.1007/BF01239022 (Springer TDM metadata; cite-only); (3) `yang-mills-group/YM@319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); (4) `marikgoldstein/qed3-mass-gap@ae798153b56caf21b5efdfac843fa8aeece07744` (Apache-2.0); (5) Yi Yu, Zenodo 25530047 version 10 (**no licence field → cite-only**); (6) Lean repositories `anaxia-research/4Y-M@6cc48089cedaf719cde2911d0058bbf42b922460` (MIT), `ColinBundschu/mass-gap@9a93f328885f0c6336bd3552e497f731bf07ec54` (Apache-2.0), `scottnarmstrong/balaban-lean@493e9eb97292ebf6070c1c217a09bcf1adc23857` (Apache-2.0), `bharathsrivats/fisher-lorentz-formalization@43ed001196379b1a9421e77cdb03144209210a5a` (Apache-2.0).
  2. **PROVED (page-image print lock; supersedes prior OPEN status).** Balaban RG2 Lemmas 1-2 are now page-image locked on journal pp. 9 and 11: the newly acquired 22-page PDF (2,267,099 bytes; MD5 `436f3976999dc27f925390f0065d96fe`) and rendered page images pp. 8-11 confirm Lemma 1 displays (1.33)-(1.36), the complexified analyticity space (1.34), Lemma 2 displays (1.41)-(1.43), and the printed `G^c`-valued gauge-transformation statement on p. 11. The older `.pdf` artifacts in the prior lane remain HTML/XML bot-block pages and are not page-image evidence.
  3. **PROVED (erratum to a prior source-registry tally).** For `bharathsrivats/fisher-lorentz-formalization@43ed0011`, the fresh pinned tarball contains **41 `.lean` files and 5,988 lines**, not 6,028 lines. The 304 declaration keywords are 284 bare line-start `theorem|lemma` declarations + 13 `@[simp]` + 7 `private`; raw word occurrences are 315. The README's “664 theorems” claim remains unsupported.
  4. **PROVED (precision erratum).** The Smith trajectory remainder is `O_h((1 + log(1 + N))^{21})` (`gen/sec03.tex:656`), not the shorthand `O((log N)^{21})`; the implied constant depends on `h` and the  is `(1+log(1+N))^{21}`. The cited “Theorem 4.8(i)-(iv)” is correct; exact shooting is Proposition 4.27 inside its proof.
  5. **Scope (actual 4D SU(2) Wilson).** None of these external sources proves actual 4D SU(2) Wilson existence with a mass gap. Smith's fixed-box seed `D_N(h;ℓ_0) ≤ 2/137` is explicitly unproved by Smith; Yi Yu is fixed-spacing SU(3), not SU(2)/continuum/gap; Goldstein-Guevara is 3D abelian Higgs; an external public claim is existence/Wightman along subsequences with no unique infinite-volume limit or mass gap; Lean repositories are conditional, unfinished, or finite/strong-coupling fragments. Actual-Wilson existence, uniqueness and mass gap remain **`OPEN`**.
- **Scope:** source provenance, line locks, constants, and licence/credit boundaries only; no new Wilson estimate, no proof-lane upgrade, no copy of unlicensed material.
- **Constants verified:** Smith `2/137`, `3/274`, `1/274`, `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `log(3425/3416)`, `132 = 1+80+44+7`, `1,077` Lean files, `312,511` Lean lines; `c_G=11N_ρC_A/(24π²T_ρ)` (`11/(3π²)` for SU(2)); `β_B∈(0,1/7]`, `κ_*>6`. Yi Yu exact endpoints `11177121248329888598845/42501298345826806923264` and `30683688675093134693969/42501298345826806923264`, rounding to `[0.262983, 0.721948]`. `4Y-M`: 106 `.lean` files, 23,086 lines, 693 `#print axioms`, `axioms.txt` reports 3,036 checked theorem constants (README still says 2,749). `fisher-lorentz`: 41 `.lean`, 5,988 lines, 304 declaration keywords / 315 word occurrences. `qed3`: 396 `.lean` files, 28 `lean/Balaban` files from Armstrong.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, 169 checks), `checks.log` (**169 PASS / 0 FAIL**). Raw snapshots/hashes are kept in the internal evidence archive.
- **One-line public summary:** Fresh line-level verification of the load-bearing external sources for the Yang-Mills bridge programme, with exact constants, a closed Balaban page-image print lock, two concrete errata, and explicit licence/credit boundaries.
- **Opening exploited:** report chains cite Smith, Balaban, an external public claim, Goldstein-Guevara, Yi Yu and Lean repositories at mixed confidence levels: prior registry noted a `6,028`-line count for `fisher-lorentz`, a still-OPEN Balaban RG2 page-image lock, shorthand Smith remainders, stale `4Y-M` pins/counts in several report reports, and no consolidated licence boundary for unlicensed items. Fresh primary downloads and the newly acquired Balaban PDF/page images resolve these.
- **Ledger item moved:** C21-L3 (primary: constants, quantifiers, uniformity and scope audit; line-locked kill/retain source register) and C21-L7 (secondary: stale constants / Lean-to-actual-Wilson leaks); inputs supplied for C21-L1/L8. No shared ledger files edited.

---

## Opening → result → ledger change

**Opening.** Prior report source verification established provenance for six source families, but left the Balaban RG2 page-image print lock `OPEN` (all earlier `.pdf` fetches were Incognito/Jina/Springer HTML traps), reported 6,028 lines for `bharathsrivats/fisher-lorentz-formalization`, quoted Smith's remainder in loose shorthand, and several report lanes still carried the old `4Y-M` pin `3cd8b6b54b` and README's stale `2,749` theorem count. The current window added a real 22-page Balaban PDF and page images pp. 8-11, and fresh remote snapshots.

**Result.**
1. **Fresh identity/hash confirmation.** Smith Zenodo record 24094979 and both tarballs re-downloaded: `paper_source.tar.gz` MD5 `b030a6a919e956a9fde498a9551c8040`, `lean_companion_sources.tar.gz` MD5 `bb1b305c642c1a28807d22a864e076f4`, PDF MD5 `ae65e8c2a4795dc584fd0441ed180663`; fresh extraction is byte-identical to the workspace Smith TeX/Lean snapshot (31 TeX files; 1,084 companion files, 1,077 `.lean`, 312,511 lines). an external public claim, Goldstein-Guevara and four Lean repository files re-fetched at the pinned commits; SHA-256 prefixes match the prior registry exactly. GitHub main for `4Y-M` remains `6cc48089cedaf719cde2911d0058bbf42b922460` (repository `pushed_at` 2026-12-23T21:47:39Z reflects other branch/PR activity, not a change of main).
2. **Balaban print lock closed.** The new real PDF (`rg2.pdf`, 22 pp., MD5 `436f3976999dc27f925390f0065d96fe`) and page images `pg-08.png`…`pg-11.png` (SHA-256 recorded in `checks.py`) confirm journal pp. 9 and 11: Lemma 1 (1.33)-(1.36) with analyticity on space (1.34); Lemma 2 (1.41)-(1.43) with analyticity on (1.34) and the exact gauge-invariance sentence: the functions are gauge invariant “for `G^c`-valued transformations `u` in a sufficiently small neighborhood of all `G`-valued transformations.” The OCR line locks (`rg2` line 186/190/222/226/232) agree in content (OCR formula garbling remains, but page images resolve it). The prior-page-image `OPEN` status should be retired for RG2 Lemmas 1-2; the old `.pdf` files remain non-PDF traps.
3. **Errata issued.** (a) `fisher-lorentz` `.lean` line count is **5,988**, not 6,028 (+40 error in the prior registry); 304 declaration keywords = 284 bare line-start + 13 `@[simp]` + 7 `private`, 315 raw occurrences; (b) Smith remainder is `O_h((1+log(1+N))^{21})` not `O((log N)^{21})`; (c) `4Y-M` README statistics are stale (README 2,749 audited vs `axioms.txt` 3,036; 100 modules/1,591 theorems/≈20,200 lines vs actual 106 `.lean` files/23,086 lines per fresh tarball and the line-locked repo audit); use the `6cc48089…` pin, not `3cd8b6b54b`.
4. **Licence/credit boundaries fixed.** Smith CC-BY-4.0; an external public claim/qed3/Colin/balaban-lean/bharath Apache-2.0 with NOTICE/attribution; `4Y-M` MIT; **Yi Yu and Balaban CMP are cite-only** (no licence / Springer TDM only), and no unlicensed material is copied into public outputs.

**Ledger change.** C21-L3 kill/retain source register receives line-locked verdicts for all six source families and the Balaban page-image upgrade; C21-L7 receives the corrected `fisher-lorentz` count, Smith remainder precision, and `4Y-M` stale-pin/count corrections. Actual-Wilson ledger items remain `OPEN`.

---

## Source-family verdicts (line-level)

### 1. Smith 2026 - KEEP (conditional), CC-BY-4.0

- **Identity:** Alexander Thomas Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap*, Zenodo record 24094979 (concept 24094978), DOI `10.5281/zenodo.24094979`, created 2026-11-10, updated 2026-12-04; `metadata.license.id = cc-by-4.0`. PDF 2,891,006 B (`ae65e8c2…`), paper source 623,348 B (`b030a6a9…`), Lean companion 4,391,623 B (`bb1b305c…`).
- **Line locks (fresh extraction):**
  - `abstract.tex:32-41`: mass gap proved “under one hypothesis”; bound `$2/137$ at every cutoff from some depth on`; dyadic multiples with sides growing faster than depth. `abstract.tex:57-60`: `$\leanTotal$` etc.
  - `gen/leanstatus.tex`: `\leanTotal{132}`, `\leanBuilt{80}`, `\leanBridge{44}`, `\leanPartial{7}`, `\leanInput{1}`, `\leanFiles{1077}`, digest `83b8ec71…`; `132 = 1+80+44+7`.
  - `gen/sec01.tex`: `D_N(h;\ell_0)\le2/137` for every `N\ge K`; one-cutoff `D_K\le3/274`; gap `\ell_0^{-1}\log(3425/3416)`; dyadic sides `\ell_N=2^{j_N}\ell_0`, `N2^{-j_N}\to0`.
  - `gen/sec09.tex:4154-4155`: `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425<1`; `:4157-4170` Lemma `s09:lem:doubling` (`\delta_{j+1}\le C_*\delta_j^2`, gap `\ell_0^{-1}\log(1/q)`); `:4229-4241` printed weighted tuple sums exactly to `1708/25`; `:4304-4330` Proposition `s09:prop:seed`; `:4362` “This paper does not prove it.” (fixed-box seed absent).
  - `gen/sec03.tex:48-49`: `c_G=11N_\rho C_A/(24\pi^2T_\rho)`, `A_L=c_G\log L`; `:656` `O_h((1+\log(1+N))^{21})`; `:2673-2674`: `\beta_{\rm B}\in(0,1/7]`, `\kappa_*>6`; Theorem 4.8 trajectory (`thm:trajectory`), Proposition 4.27 exact shooting.
- **Verdict / import rule:** PASS for conditional constants and labels; every citation must retain “mass gap conditional on the unproved fixed-box seed” and the named inputs `(I1)`, `(I2)`. Never cite Smith as an unconditional 4D mass-gap proof or as proving its own seed. Reuse permitted with attribution (CC-BY-4.0).

### 2. Balaban RG2 - KEEP (page-image locked), cite-only

- **Identity:** Tadeusz Balaban, *Renormalization group approach to lattice gauge field theories II. Cluster expansions*, Comm. Math. Phys. **116** (1988), 1-22, DOI `10.1007/BF01239022`; Crossref licence `Springer TDM` (not CC); Project Euclid full-text open-access page. Sibling CMP papers (99, 102×2, 122×2) remain TDM-only.
- **New page-image evidence:** real 22-page PDF, 2,267,099 bytes, MD5 `436f3976999dc27f925390f0065d96fe`; page images pp. 8-11; text extractions and hashes in `checks.py`. Journal p. 9: `Lemma 1` and displays `(1.33)`, `(1.34)`, `(1.35)`, `(1.36)`, analyticity on `U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\times\{B:|B|<\epsilon_1 g_k^{-1}\text{ on }Y\}`. Journal p. 11: `Lemma 2` and `(1.41)`, `(1.42)`, `(1.43)`, “defined and analytic on the space (1.34)”, and “gauge invariant with respect to the simultaneous gauge transformations (1.3.29), for `G^c`-valued transformations `u` in a sufficiently small neighborhood of all `G`-valued transformations.”
- **Verdict / import rule:** **KEEP with page-image print lock CLOSED for Lemmas 1-2**; earlier `.pdf` artifacts remain HTML/XML blocks and should not be cited as PDFs. Printed complexified gauge invariance/holomorphy supports the conditional reading of `(A1-C)`; it does not supply a mathematical proof beyond the printed source. Cite-only (Springer TDM/short quotes only); do not copy the PDF/page images into public outputs.

### 3. an external public claim `yang-mills-group/YM` - KEEP (existence context only), Apache-2.0

- **Identity:** commit `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), GitHub repo metadata Apache-2.0, pushed 2026-11-25T14:44:12Z; fresh raw files SHA-256 match prior snapshot.
- **Line locks:** root `README.md:5`: “It does not prove that the infinite-volume limit is unique or that there is a mass gap.”; submission `README.md:9`: “For every strictly increasing sequence of volumes, it has a subsequence and a continuum hierarchy…”; `README.md:26`: “A positive mass gap, general exclusion of continuous-mass generalized free fields and all-orders MS-bar matching are outside its scope.”; `NOTICE:4-5`: Apache-2.0 with original authorship/third-party notices preserved; `NOTICE:14-15`: attribution/inclusion does not imply endorsement/certification.
- **Verdict / import rule:** PASS for statement-fidelity/existence context; not a 4D mass-gap or uniqueness input and not a report proof input. Apache-2.0 reuse with NOTICE/upstream attribution; never describe group posting as endorsement.

### 4. Goldstein-Guevara `qed3-mass-gap` - KEEP (3D context only), Apache-2.0

- **Identity:** commit `ae798153b56caf21b5efdfac843fa8aeece07744` (2026-12-22T23:23:48Z), Apache-2.0, 396 `.lean` files; fresh raw SHA-256 match prior snapshot.
- **Line locks:** `README.md:1` “The mass gap of the three-dimensional abelian Higgs model”; `:13-14` continuum limit along a subsequence, every continuum limit has a mass gap; `:19` deep Higgs window; `:53-54` uniqueness/gap size not claimed; `:58` not shown to be standard scalar QED3; `:64` Apache-2.0 and “28 files of balaban-lean” credited to Scott Armstrong. `lean/README.md:3` repeats the 28-file Armstrong attribution. `lean/Paper/PaperKappa.lean:9` `mainThmK : ∀ κ > 0, GoalK κ` “No hypotheses”; `:55` `theorem mainThmK : ∀ κ : ℝ, 0 < κ → GoalK κ`; `:199` `#print axioms RK.mainThmK`.
- **Verdict / import rule:** PASS with strict scope: 3D abelian Higgs/scalar QED3, deep Higgs fixed ratio, subsequential, not standard scalar QED3, not 4D SU(2) Wilson. Static source-level only here; kernel build not replayed. Credit Marik Goldstein/Alfredo Guevara and Scott Armstrong for `lean/Balaban/`; Apache-2.0 with attribution.

### 5. Yi Yu, Zenodo 25530047 v10 - KEEP (fixed-spacing SU(3) only), cite-only

- **Identity:** DOI `10.5281/zenodo.25530047` (concept `25151622`), version 10, created/updated 2026-12-22T19:17Z; metadata has **no licence field** (`access_right=open` is not a reuse licence). Fresh PDF 329,148 B, MD5 `fe6983b96526382542f63c597650db86`; package 213,054,226 B, MD5 `bda030413f21bc5aa614d6808c4ccbf9`.
- **Line locks (fresh PDF extraction):** abstract `0.262983 ≤ P ≤ 0.721948`; “No uniqueness, no symmetry beyond translations and no reflection positivity…”; “We do not establish that this class is nonempty; the conditional bounds apply if the translation-invariant Wilson Gibbs state is unique”; “fixed lattice spacing and does not address the continuum theory or its mass gap”; “All checks were carried out by AI agents and programs; there has been no human peer review”. Theorem 1 heading and exact endpoints `11177121248329888598845/42501298345826806923264` and `30683688675093134693969/42501298345826806923264`; Theorem 2 conditional heading and nonemptiness sentence; Lemma 10 (`L0 = 4`) and Lemma 11 locators.
- **Verdict / import rule:** PASS for fixed-spacing `β=6` SU(3) plaquette bounds and scope boundaries; **never** cite as SU(2), continuum, uniqueness, existence of the Theorem 2 state class, or mass gap. **Cite-only; no copying/redistribution of paper or package** into public outputs.

### 6. Lean repositories - KEEP/KILL per scope

| Repository / commit | Licence | Verified line-level facts | Verdict / import rule |
|---|---|---|---|
| `anaxia-research/4Y-M@6cc48089cedaf719cde2911d0058bbf42b922460` | MIT | Fresh tarball: 106 `.lean` files (115 total), 23,086 lines; `Axioms.lean` 693 `#print axioms`; `axioms.txt:1` 3,036 audited theorem constants; README:53 mass gap “given one bound (P)”; :113 orbit bound (A) “the one input”; :114 (P) “proved from (A)”; :135 closure beyond `β_W=0.3626` conjectured (Conjecture R.3); :188-192 stale counts (Modules 100, 1,591 theorems/lemmas, about 20,200 lines, 2,749 audited). | **Conditional reduction only**, not an unconditional 4D Wilson proof; box certificate in Lean is conditional on `hE3`/`hstar`; README stats stale vs 3,036/106/23,086; cite `6cc48089…` not `3cd8b6b54b`. MIT reuse with attribution. |
| `scottnarmstrong/balaban-lean@493e9eb97292ebf6070c1c217a09bcf1adc23857` | Apache-2.0 | README:1 O(N) spin models; :9 “Status: unfinished… neither is proved”; :113 `DRAFT_SORRY`; two registered placeholders. | Source library/template only; not Yang-Mills, no gap input. Apache-2.0 attribution; source of 28 unchanged files in `qed3`. |
| `ColinBundschu/mass-gap@9a93f328885f0c6336bd3552e497f731bf07ec54` | Apache-2.0 | README:6 “in-progress Lean 4 formalization”; :23 “Still to Complete”; :25 uniform lattice mass gap; :26 weak-coupling continuum limit; :49 not a complete YM proof; :89 pending spacetime covariance. | **Not complete, not publication-ready**; no proof input. Apache-2.0 attribution. |
| `bharathsrivats/fisher-lorentz-formalization@43ed001196379b1a9421e77cdb03144209210a5a` | Apache-2.0 | Fresh tarball: 41 `.lean` files, **5,988 lines**; 304 declaration keywords (284 bare + 13 `@[simp]` + 7 `private`), 315 raw occurrences. README:15 “664 theorems” unsupported; README:32 area-law `|β_W|<1/(4(d-1))` (4D 1/12); :59 clustering `16(2n-1)|β_W|<1`; :77 explicitly no continuum limit/physical mass gap/Clay claim. | **ERRATUM:** 664-theorem claim unsupported and old 6,028-line tally corrected to 5,988; scope is strong-coupling finite-torus area law/clustering only. Apache-2.0 attribution. |

**Other credit boundaries (inherited, not re-audited here):** `arhancanli/yang-mills-mass-gap` and `math-commons/sym` have no licence → cite-only; `wirkung-research/ym4d-all13` is PolyForm-NC/Noan external system → cite-only; `lluiseriksson/THE-ERIKSSON-PROGRAMME` is AGPL-3.0; `hairer/humanise-yang-mills` is CC-BY-4.0. Do not copy unlicensed material.

---

## Licence / credit boundary register

- **Open licensed reuse with attribution/notice:** Smith Zenodo 24094979 (CC-BY-4.0; credit Alexander Thomas Smith, DOI/version); an external public claim `yang-mills-group/YM@319ecd5` (Apache-2.0; preserve NOTICE and upstream notices; attribution ≠ endorsement); Goldstein-Guevara `qed3-mass-gap@ae798153` (Apache-2.0; credit authors and Scott Armstrong for 28 unchanged `lean/Balaban` files); `4Y-M@6cc48089` (MIT; credit Deep Bhattacharjee and authors); `ColinBundschu/mass-gap@9a93f328` (Apache-2.0); `balaban-lean@493e9eb9` (Apache-2.0; credit Scott Armstrong); `fisher-lorentz-formalization@43ed0011` (Apache-2.0; credit Bharat G. Srivats).
- **Cite-only, no copying/redistribution:** Balaban CMP articles (Springer TDM metadata; Project Euclid open-access page; short locators/quotes only; do not public-copy the PDF/page images); Yi Yu Zenodo 25530047 (no licence field → all rights reserved by default; cite DOI/version; no copy of paper/package).
- **No endorsement/certification:** an external public claim group README/NOTICE and all unrefereed preprints remain unrefereed/`CLAIMED`; this audit verifies provenance, line locks and arithmetic, not peer review or truth of hand proofs.

---

## Concrete corrections for downstream consumers

1. **`fisher-lorentz` tally:** replace “41 files, 6,028 lines / 304 line-start tokens” with **41 `.lean` files, 5,988 lines; 304 declaration keywords (284 bare line-start + 13 `@[simp]` + 7 `private`; 315 raw word occurrences)**; the 664-theorem README claim is unsupported. This agrees with the earlier report tally of 5,988 lines and corrects the later source-registry line count of 6,028.
2. **Balaban RG2 print lock:** replace “page-image lock OPEN” with **page-image print lock CLOSED for Lemmas 1-2 (journal pp. 9, 11; real 22-page PDF MD5 `436f3976999dc27f925390f0065d96fe`, page images pp. 8-11)**; old `.pdf` artifacts remain HTML/XML traps. Keep math use conditional on the printed source.
3. **Smith remainder:** replace `O((log N)^{21})` with `O_h((1+log(1+N))^{21})` (`gen/sec03.tex:656`); keep the `h`-dependent constant and `(1+log(1+N))` form. `c_G=11/(3π²)` is the SU(2) specialization of `11N_ρC_A/(24π²T_ρ)` (`sec03.tex:48`).
4. **`4Y-M` citations:** use pin `6cc48089cedaf719cde2911d0058bbf42b922460` and `axioms.txt` 3,036/`Axioms.lean` 693, not README's stale 2,749/100/1,591/≈20,200; keep “conditional on (P)/(A)” and “Conjecture R.3 beyond 0.3626.” Old pins `3cd8b6b54b` in some report reports are superseded.
5. **Scope guards:** an external public claim = existence/Wightman subsequential, no uniqueness/gap; Goldstein-Guevara = 3D abelian Higgs, subsequential, not 4D or standard QED3; Yi Yu = fixed-spacing SU(3) β=6, conditional state class nonempty not established, cite-only; bharath = strong-coupling finite tori only.

---

## Reproduction

Run `python3 checks.py` (pure Python 3 stdlib; reads local raw snapshots and primary artifacts only; no network). It verifies every hash, line lock, exact rational identity, declaration count and licence boundary above and exits 0 iff `FAIL=0`.

```
$ python3 checks.py
...
SUMMARY  PASS=169 FAIL=0
```

`checks.log` records all 169 PASS lines. `checks.py` includes: Smith record/tarball MD5s and fresh-source line locks; Balaban PDF/PNG hashes and p. 9/11 textual page-lock tokens plus HTML-trap rejection; an external public claim root/submission README and NOTICE line locks; qed3 README/Lean/PaperKappa line locks; Yi Yu metadata/no-licence/PDF/fraction rounding/scope locks; 4Y-M, balaban-lean, ColinBundschu and fisher-lorentz hashes/line locks and independent tarball counts; prior-registry hash equality and the two errata assertions.

## Residual OPEN items / limits

- Actual 4D SU(2) Wilson existence, uniqueness, mass gap and Clay status: **`OPEN`**.
- Lean kernel builds were not replayed in this support lane (source-level/static and exact-arithmetic checks only; `4Y-M`/`qed3` kernel replay remains with the Lean replay lane).
- Smith's fixed-box seed `D_N(h;\ell_0)≤2/137` is explicitly unproved; Balaban RG2 page-image lock is closed for Lemmas 1-2 only, not for all Balaban pages; Yi Yu Theorem 2 nonemptiness and conditional jobs remain open/unreplayed here.
- No shared ledger or the public repositorysitory files edited by this lane.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
