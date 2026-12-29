# Independent verification of load-bearing external sources at the 25-26 December 2026 snapshot

**Snapshot:** 25 December 2026, 21:53-22:16 UTC (follow-up probes to 22:20 UTC). **Method:** fresh public HTTP GETs (Zenodo/Crossref/GitHub raw and Atom feeds), SHA-256/MD5 and byte/line checks, exact rational and decimal arithmetic, and reading of pinned raw files. **Deterministic checks:** 139 PASS, 0 FAIL. **Scope:** source identities, hashes, line-level claims and licence/credit boundaries only. No external Lean project was rebuilt; no new mathematical theorem is asserted, and no actual 4D SU(2) Wilson target is promoted.

## 1. Source verdicts

### 1.1 Smith, Zenodo record 24094979 (CC-BY-4.0, revision 4, modified 2026-12-04T01:31:52Z)

- Title: *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap, and a formal companion in Lean*. The record is open access under CC-BY-4.0.
- Fresh tarball downloads match the Zenodo MD5s: `paper_source.tar.gz` 623,348 B `b030a6a919e956a9fde498a9551c8040` (31 TeX files); `lean_companion_sources.tar.gz` 4,391,623 B `bb1b305c642c1a28807d22a864e076f4` (1,084 files, 1,077 `.lean`). The extracted TeX is byte-identical to the audit snapshot: `sec03.tex` 4,022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`.
- Conditional status is explicit: `abstract.tex:32` "The mass gap is proved under one hypothesis"; `abstract.tex:40` the fixed-box seed is at most `2/137`; `sec09.tex:4362` "This paper does not prove it." `sec03.tex:250-251` says the added-family second stage (Lemma 4.5) "is not part of the printed statement", and `sec03.tex:466-469` says the non-printed step "rests on the reading of (2.1)-(2.41)".
- Line anchors: `sec01.tex:81-85` (Balaban used via the B4 reading and Lemmas added/reserve/F14; two estimates named as non-proved inputs); `sec03.tex:131-283` (B1-B6), `213-228` (B4), `370-470` (Lemma 4.5), `632-699` (Theorem 4.8; `:656` remainder `O_h((1+log(1+N))^21)`), `719-736` (DS1/DS2 with `C1 g^2 (1+log(1/g))^20` and `|B_n - c_G n log L| <= E`), `1161-1168` (Proposition 4.15), `2465-2470` (Theorem 4.24); `sec09.tex:4154-4155` (`C* = 1708/25`, `s* = 2/137`, `C*s* = 3416/3425 < 1`).
- Registry (`leanstatus.tex:155-157`): 132 items = 1 input + 80 built + 44 verified from named inputs + 7 partial; 1,077 Lean files. A source-table inconsistency remains: `companion_sec03.tex:30` lists Lemma added, Lemma reserve and Lemma F14 under "Not used by Theorem" while `sec01.tex:83-84` invokes them.
- Source identity: `refs.tex:36-45` identifies Balaban Part I as Comm. Math. Phys. 109 (1987) 249-301 and Part II (Cluster expansions) as Comm. Math. Phys. 116 (1988) 1-22. Smith's Lemma 4.5 cites Part II (CMP 116), not CMP 109.
- Verdict: conditional source; reuse under CC-BY-4.0 with attribution to Alexander Thomas Smith and the Zenodo DOI/version. Not an unconditional mass-gap proof.

### 1.2 Balaban, Comm. Math. Phys. 116 (1988) 1-22, DOI 10.1007/BF01239022

- Fresh Crossref metadata: volume 116, issue 1, pages 1-22, March 1988, Tadeusz Balaban, subtitle *II. Cluster expansions*; licence is Springer text-and-data-mining only (`content-version=tdm`, `http://www.springer.com/tdm`).
- The archived PDF is genuine: 2,267,099 B, SHA-256 `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47`, header `%PDF-1.2`. Page-image audit locks: p.16 equation (2.18) and assumption `(1/8)(k1-1) >= (1-3d)k`; p.17 `alpha5 ||C^(k)(Z0,0)|| < 1/2`; p.20 (2.38) exponent `(1-8d)(1/2)Lk`; p.21 (2.41) exponent `(1-10d)(1/2)Lk`; p.11 (1.42)-(1.43).
- Verdict: printed section 2 is page-image verified; Smith's Lemma 4.5 is an explicit unprinted extension. Cite-only: Springer TDM only; no PDF or page-image redistribution.

### 1.3 an external public claim / Yang-Mills group package

- Pinned heads unchanged: `yang-mills-group/YM@319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z) and `yang-mills-group/an external public claim-YM-20261028@3456e5e75cf8d4cd558955a5c7638fba2d68f464` (2026-11-05T23:01:12Z), both Apache-2.0; `an external public claim-informal-20261115@6ca21d98b4022263fd7f2a3de5b5913b8495ee02` has no licence and is cite-only.
- Fresh raw hashes: root README `65b9fa9b...`, NOTICE `d9b4d382...`, submission README `5477aa6f...`, `PublicTheory.lean` `94111ad2...` (13,123 B).
- Scope: root README line 5 states that the assessed October submission proves a relativistic quantum field theory satisfying the Wightman axioms as a scaling limit of four-dimensional Wilson lattice gauge theory for any simple compact gauge group, and "does not prove that the infinite-volume limit is unique or that there is a mass gap." Submission README line 9 uses a subsequence; line 26 places a positive mass gap and all-orders MS-bar matching outside scope. NOTICE lines 14-15 state attribution does not imply endorsement or certification.
- Retained source defects: `verification/verified-sources.sha256:1` and `verification/joint-check.log:5` record a stale `PublicTheory.lean` hash `3940e8dd...` while the distributed file is `94111ad2...` (one of 20 entries). The old `kernel.log` has 13 endpoint axiom lines and a duplicate alias `ContinuousLinearMap.det.eq_1`; the newer `joint-check.log` has 17 endpoints (all `[propext, Classical.choice, Quot.sound]`), `REPLAY_PASS project=100168 external=14364 endpoints=17 duplicateAliases=0`; `joint-headlines.txt` lists 17 names (4 `YangMills.*` roots + 13 `YM.*`). No kernel replay was performed.

### 1.4 Goldstein-Guevara, `marikgoldstein/qed3-mass-gap@ae798153b56caf21b5efdfac843fa8aeece07744`

- Head unchanged (2026-12-22T23:23:48Z), Apache-2.0. README title: "The mass gap of the three-dimensional abelian Higgs model"; it proves a mass gap in scalar QED3 (abelian Higgs) for a family of Villain lattice models, with infinite-volume limits and a continuum limit along a subsequence, in a window deep in the Higgs phase for any fixed coupling ratio.
- Limits stated: not claimed unique or subsequence-free, no gap size, not shown interacting in the scattering sense, no strong coupling or varying ratio, and "It is not shown that the limit is actually the standard abelian Higgs action" (README line 58). `lean/README.md` states 396 files, about 194,300 lines, no `sorry`, only axioms `propext`, `Classical.choice`, `Quot.sound`; line 56 excludes subsequence-free/unique limits and line 60 excludes a Wightman theory. `lean/Paper/PaperKappa.lean:55` states `mainThmK : forall kappa : R, 0 < kappa -> GoalK kappa` with no hypotheses, for fixed ratio and subsequential limits.
- Credit: Apache-2.0 package; 28 files in `lean/Balaban/` are Scott Armstrong's `balaban-lean`, copyright 2026 Scott Armstrong, unchanged (README line 64). Verdict: 3D abelian-Higgs/scalar-QED3 only; never a 4D SU(2) Wilson input.

### 1.5 Yi Yu, Zenodo 25530047 version 10 (2026-12-22T19:17:53/54Z)

- No licence field (`access_right=open` only): cite-only, do not redistribute package or paper. Files: `YY-2026-52-r10.tar.gz` 213,054,226 B, MD5 `bda030413f21bc5aa614d6808c4ccbf9` (not downloaded here); `YY-2026-52_paper.pdf` 329,148 B, MD5 `fe6983b96526382542f63c597650db86` - fresh download matches, SHA-256 `ff28d718...`.
- Fixed-spacing 4D SU(3) at beta=6 (lambda=3/2). Abstract: for every translation-invariant infinite-volume Wilson Gibbs state, `11177121248329888598845/42501298345826806923264 <= P <= 30683688675093134693969/42501298345826806923264`, i.e. 0.262983054... to 0.721947090..., printed outward as `0.262983 <= P <= 0.721948` (width 0.458964...). The narrower interval `[0.428520, 0.638572]` requires translation and hyperoctahedral invariance, Wilson loop equations and both axial-site and diagonal-mirror reflection positivity; the abstract states the class's non-emptiness is not established and the conditional bounds apply if the translation-invariant state is unique. Fixed lattice spacing; does not address the continuum theory or its mass gap; AI agents and programs, no human peer review, no Lean verification.

### 1.6 Lean repositories: fresh pins and one moving target

- `anaxia-research/4Y-M` (MIT) moved during 25 December: `fcb1b803` -> `84324c28` -> `5fe9e8e1` -> `3f506f50` -> `75f1ecd5` (20:17:39Z) -> `b639b167` (21:31Z, adds `YangMills/Bhattacharjee/GrowthRate.lean`, 21 theorems) -> `c08b2987`/`66053025` (21:34Z, `axioms.txt`: 3,097 theorems audited) -> `7cc3a4468def6841cc4b251e3ad379d04725714c` (22:07:50Z, live at capture). At `7cc3a446` the README says version 7 is 988 pages, still lists the main mass-gap row as "given one bound (P) ... proved from (P)", and says analytic machinery and the continuum limit are not formalized. `GrowthRate.lean` (7,107 B) has 21 rational-arithmetic theorems, no `sorry`/axiom, and its header says the analytic estimates are proved in the paper. The `window_cube_size/` folder present at `fcb1b803` is deleted (404 at `75f1ecd5`). v6 DOI is not registered (v9 404; v6 rate-limited here; the prior sweep at 21:15Z found v6-v9 404). Verdict: PROVED-CONDITIONAL comparator; exact arithmetic module only; no unconditional Wilson proof.
- `bharathsrivats/fisher-lorentz-formalization@c0f25f25` (Apache-2.0) unchanged; README still says the Yang-Mills statement is "a formulation, not the Clay problem" and "not equivalent to the Clay problem in either direction"; strong-coupling finite-torus area law/clustering only; the "664 theorems" claim is unsupported by source token count (41 `.lean` files, 6,002 content lines, 304-315 theorem/lemma tokens at this pin, per the 25 December snapshot).
- `scottnarmstrong/balaban-lean@493e9eb9` (Apache-2.0) unchanged: an unfinished Lean 4 formalization of Balaban's low-temperature renormalization group for classical O(N) spin models (1995-1999), two frozen main theorems with registered `DRAFT_SORRY` placeholders; it is not a Yang-Mills proof input.
- `ColinBundschu/mass-gap@9a93f328` (Apache-2.0), `hairer/humanise-yang-mills@bd402a7` (CC-BY-4.0), `arhancanli/yang-mills-mass-gap@f81981ce` (no licence), `ethanwsussman/Yang--Mills-LLM-experiment@0507d38d` (no licence), `altair-veyr/su2-3d-gap-area-law@0a339d23` (repo licence NOASSERTION) are unchanged watch pins. `tomato414941/truth-mines` (MIT) is moving: `e2e82daa` (21:08Z) -> `505ae031` (22:00:28Z); not a stable pin.

## 2. Licence and credit boundaries

- Reuse with attribution/notice: Smith Zenodo 24094979 (CC-BY-4.0); an external public claim `yang-mills-group/YM` and `an external public claim-YM-20261028` (Apache-2.0, preserve NOTICE and upstream notices, attribution is not endorsement); Goldstein-Guevara `qed3-mass-gap` (Apache-2.0; credit Marik Goldstein, Alfredo Guevara and Scott Armstrong for the 28 unchanged `balaban-lean` files); 4Y-M (MIT); bharath, balaban-lean, ColinBundschu (Apache-2.0); hairer (CC-BY-4.0); truth-mines (MIT).
- Cite-only, no copying/redistribution: Balaban CMP 116 (Springer TDM only); Yi Yu Zenodo 25530047 (no licence); an external public claim-informal-20261115 (no licence); Alpoge-Sussman (no licence); arhancanli (no licence); altair-veyr repository code unless its licence is verified.
- No actual 4D SU(2) Wilson target is moved by any of these external sources.

## 3. Limits

- Single HTTP capture per endpoint in the 21:53:49-22:16:09 UTC window; GitHub's REST API was rate-limited, so pin checks used GitHub Atom feeds and raw files. No external Lean kernel, SDP certificate or 213 MB Yi Yu archive was rerun here; the fresh Yi Yu check is metadata plus PDF hash and text anchors.
- 4Y-M and truth-mines were moving during and after capture; statements are pinned to explicit SHA/UTC values.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
