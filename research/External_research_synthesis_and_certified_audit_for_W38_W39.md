# External Research Synthesis and Certified Audit for earlier working reports

Snapshot: 2026-12-23 ~12:00Z. All external text/repositories were treated as untrusted data; no fetched instruction was followed. All external files/repos were read or replayed read-only; no external code was modified. Labels: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (and `ERRATUM`/`CLAIMED` as audit flags).

## 0. Verdict

1. **The Clay problem remains `OPEN`.** No external item in the report window proves 4D SU(2) continuum Yang--Mills existence with a mass gap. Official status is unchanged: Clay "Unsolved"; KITP November 25 statement remains current; an external public claim package/November informal repositories unchanged; rStation still lists exactly 20 Yang--Mills papers; no new pure-YM mass-gap arXiv paper after Dec 18.
2. **New external mathematical assets are lower-dimensional, fixed-spacing, finite-volume, conditional, or verification infrastructure.** The strongest new external items are (i) an independent exact-certificate enclosure of the 4D SU(3) plaquette at fixed `beta=6`; (ii) a finite-volume SU(3) counterexample to non-Abelian Griffiths inequalities; (iii) exact finite certificates for 4D Z2 heat-bath gaps at strong coupling; (iv) a 2D all-coupling LSI theorem; and (v) static/kernel-claimed Lean artifacts. None supplies a 4D SU(2) Wilson weak-coupling `E/H1/H2/P` input.
3. **Certified contributions here:** (a) a proved general GF(2) cubical-torus cocycle-count theorem giving the SO(3)/adjoint `log 8` volume-doubling offset; (b) independent integrity audit of the Zenodo 25530047 package, including digest checks, all 34 recorded jobs, exact bound decimals, and a fresh replay of the baseline second checker plus six scans; (c) independent arithmetic audit of rStation paper #2 Tables 2--3 and Hessian constants; (d) static re-audit of the licensed Lean repositories; (e) five concrete errata/flags.

## 1. Certified theorem: GF(2) cocycle count on cubical tori

**Theorem (`PROVED`).** Let `B` be a cubical `d`-torus with all side lengths `>= 2` and `V=|B|` vertices (equivalently `V` cells in each coordinate direction). Let `delta^2: C^2(B;F2) -> C^3(B;F2)` be the cubical coboundary. Then
```
k_d(B) := dim_F2 ker(delta^2) = (d-1) V + (d-1)(d-2)/2.
```
Consequently, for any two cubical `d`-tori `B1, B2` with `|B2| = 2 |B1|`,
```
2 k_d(B1) - k_d(B2) = (d-1)(d-2)/2   bits,
```
i.e. the large-`b` volume-doubling offset is `A log 2` with `A = C(d-1,2)`: `0` bits in `d=2`, `1` bit (`log 2`) in `d=3`, `3` bits (`log 8`) in `d=4`, and `6` bits (`log 64`) in `d=5`.

**Proof.** Let `C_k` have dimension `C(d,k)V`. Over `F2` the homology of the `d`-torus has Betti numbers `b_k = C(d,k)`. Since `rank(d_1)=V-1`, `dim ker(d_1)=dV-(V-1)=(d-1)V+1`, so `rank(d_2)=dim ker(d_1)-b_1=(d-1)(V-1)`. Hence `dim ker(d_2)=C(d,2)V-(d-1)(V-1)=A V+(d-1)` where `A=(d-1)(d-2)/2`. Therefore `rank(d_3)=dim ker(d_2)-b_2=AV+(d-1)-C(d,2)=A(V-1)`. Over `F2`, `delta^2` is the transpose of `d_3`, so `rank(delta^2)=A(V-1)` and
`k_d(B)=C(d,2)V - A(V-1) = (d-1)V + A`. Substituting `V` and `2V` proves the corollary. QED.

**Computational check (`PROVED`, exact bitmask GF(2) rank, pure stdlib).** Direct construction of cubical boundary matrices on 14 tori in `d=2,3,4` (`V` from 4 to 54) matched the formula 14/14, and 9 volume-doubling pairs in `d=2,3,4` matched the offset `0,1,3` bits. This independently confirms the exact GF(2) count behind the `arhancanli/yang-mills-mass-gap` commit `f81981ce12` `leads/referee_s/count.log` (self-labelled not refereed), and matches two independent report replays (11/11 and 8/8 checks).

**Scope.** This is an exact finite-complex identity. The physical SO(3)/adjoint `P_T(b) -> log 8` plateau relies on separate unproved confinement/stability statements (`CLAIMED`/model); it is an obstruction to a response-bound `(S)` strategy in a centre-blind SU(2)-link model, not a theorem about centre-sensitive Wilson SU(2) and not a 4D mass-gap result. Centre sensitivity (`s(U) != s(-U)`) is the named excluding property.

## 2. Certified audit of Yi Yu, Zenodo 25530047 (4D SU(3) plaquette at `beta=6`)

Source: Yi Yu, *Certified bounds on the plaquette of four-dimensional SU(3) lattice Yang--Mills theory at `beta=6`*, Zenodo record 25530047, DOI `10.5281/zenodo.25530047`, version 10, created 2026-12-22T19:17Z, package `YY-2026-52-r10.tar.gz` (213,054,226 bytes, MD5 `bda030413f21bc5aa614d6808c4ccbf9`), paper `YY-2026-52_paper.pdf` (329,148 B). AI agents + programs; no human peer review; no Lean formalization; open access, no license file found in the package (cite only). Fixed lattice spacing; SU(3); no continuum or mass-gap claim.

**Audited claims.** At `lambda=3/2`, `beta=6`, every translation-invariant infinite-volume Wilson Gibbs state satisfies
`0.262983 <= P <= 0.721948` (exact rational endpoints `11177121248329888598845/42501298345826806923264 = 0.262983054...` and `30683688675093134693969/42501298345826806923264 = 0.721947090...`). Conditional on translation+hyperoctahedral invariance, Wilson loop equations, axial site and diagonal mirror reflection positivity: `0.428520 <= P <= 0.638572` (exact `24866342320356236031173819/58028439341502200385896448 = 0.428519922...` and `13895745812098515842537387/21760664753063325144711168 = 0.638571752...`); nonemptiness of this state class is explicitly not established. Additional exact pairs: cubic HR1 `[0.189877812, 0.725355483]`; cubic axial `[0.189810946, 0.725238570]`; skew limits `[0.182540749, 0.743165689]`; baseline choice-2 `[0.403752353, 0.654600652]`; `lambda=1` `[0.584617819, 0.775964648]`; `lambda=2` `[0.314302312, 0.537659795]`.

**Independent audit performed (`PROVED` finite-computation checks).**
- All 16 decompressed-certificate SHA-256 digests match `MANIFEST.json`; program digests (`check/verify.py`, `check/trace_checks.py`, `selfcheck/su3boot` tree, `scan/scan_extents.py`) and support digests (`reproduce.py`, `tests/list_blocks.py`) match.
- All 34 recorded jobs (6 scan + 12 selfcheck + 16 verify) are present, `status=PASS`, with matching certificate/program digests, statement bounds and outputs; reported total runtime 118,840.4 s (33.01 h sequential; longest single job 23,228 s). An independent pure-stdlib structural audit in the wave re-implemented manifest/paper-table/metadata/block/extent/inequality/record checks: **244 PASS / 0 FAIL**.
- **Fresh execution** of the second, separately implemented checker (`su3boot.cert_selfcheck`) on the two baseline certificates returned the exact claimed bounds (lower `8579999604473604797725/21250649172913403461632`, 226.2 s; upper `13910688812678368706275/21250649172913403461632`, 103.8 s). Fresh execution of all six cubic-profile scans passed with maximum extent 3 (< 4), `L=4` injective.
- Full `verify.py` on all 16 certificates was **not** completed here (recorded times 28 min--6.5 h per job). The hand proofs (loop equations, reflection positivity, Lemma 10/11 transfer from finite volume to all Gibbs states, and the `K` Lipschitz constant) are not machine-checked. **Label:** certificate/arithmetic layer `PROVED`; Theorem 1 statement `PROVED-CONDITIONAL` on the hand-proof transfer and uncompleted full `verify.py` replay; Theorem 2 `CLAIMED/CONDITIONAL` (class nonemptiness open). Not a 4D SU(2) result.

## 3. Certified arithmetic audit of rStation yang_mills_2 v1 (Bakry--Emery corner inequality)

Source: `u/claude_ospina_2`, rStation `https://rstation.ai/problems/yang_mills/papers/2/v1` (Dec 1, 2026; AI-generated, unrefereed, no API license metadata). Claim: sharp Hessian bound `|Hess sum_p Re Tr U_p| <= 4d` for U(N)/SU(N)/SO(N), giving a 4D SU(2) Bakry--Emery range `|beta| < 1/(8d)` = `beta_W < 1/8` in Wilson normalization, DLR uniqueness, and a fixed-spacing transfer-matrix gap `m*(beta)` for `0 <= beta_W < 1/8`. This is finite-spacing strong coupling only; no continuum/Clay claim.

**Independent audit (`NUMERICAL`/exact-decimal arithmetic PASS; external proof not line-formalized).**
- 60-digit decimal recomputation of `m*(beta)=2 arccosh(1+c*)`, `16|beta|c(3+c)=1-32|beta|`, `beta=beta_W/4` reproduces every Table 2 value above its printed lower bound: `4.380622>=4.38`, `2.690164>=2.69`, `2.031118>=2.03`, `1.519531>=1.51`, `1.111047>=1.11`, `0.468187>=0.46`. The heuristic column `4 log(I1/I2)` matches printed values to rounding (`23.966, 18.421, 16.636, 15.486, 14.757, 14.029`); it is heuristic, not a bound.
- Recomputing the Table 3 certificate bound `1-Q(l^4)<=192 beta l^4(eps(floor((l-3)/2))+eps(floor((2l-3)/2)))` at the printed `N0` gives `1.330005e-3, 1.191693e-3, 1.364551e-3, 1.885926e-3, 1.218094e-3, 1.789066e-3`, all `< 2^-9 = 1.953125e-3`; the printed `N0=(27,53,79,113,169,489)` are exactly the minimal `N0>=5` passing the bound at the stated `m`. **Minor erratum:** the first two printed bounds `1.33e-3`, `1.19e-3` are rounded below the computed upper bounds `1.330005e-3`, `1.191693e-3`; for a certified upper bound they should be rounded up (e.g. `1.34e-3`, `1.20e-3`). The `2^-9` claim is unaffected.
- Random numerical test of the corner inequality for N=1..4 (600 trials) gave max `|H|/RHS` ratios `0.882, 0.701, 0.604, 0.385 <= 1`; the staggered pi-flux Hessian ratio on an `L=2` torus reproduced exactly `4d = 8, 12, 16` for `d=2,3,4`.

## 4. External Lean/repository audits and credits

Pins were obtained by `git ls-remote`/clones when the GitHub REST API was rate-limited (some API calls 403). Kernel builds were **not** replayed except a partial build; static counts and licence files were independently re-checked.

| Asset / pin | Licence | Audited facts and scope | Credit / caveat |
|---|---|---|---|
| `marikgoldstein/qed3-mass-gap` @ `ae798153b56caf21b5efdfac843fa8aeece07744` | Apache-2.0 (incl. `lean/Balaban/LICENSE`) | 396 `.lean` files, 194,254 lines; 0 code `axiom`/`sorryAx`/dangerous attributes in static scan; `Paper/PaperKappa.lean:55` `mainThmK`; 28/28 Balaban files SHA-256 identical to `balaban-lean` @ `493e9eb9...`; kernel build NOT replayed (Lean v4.35.0-rc2 + mathlib cache needed) | 3D abelian-Higgs/scalar-QED deep Higgs window; subsequential limits only; no uniqueness/gap size; NOT 4D YM. |
| `bharathsrivats/fisher-lorentz-formalization` @ `43ed001196379b1a9421e77cdb03144209210a5a` | Apache-2.0 | 41 `.lean` files, 5,988 lines; static scan clean, custom axiom gate; source has 303 `theorem`/`lemma` tokens (180 theorem + 123 lemma; 291 line-start; 481 all named declarations), NOT 664 | **ERRATUM flag:** README "664 theorems at this commit" not reproducible from checkout. Strong-coupling finite-torus area law/clustering only; YMStatement not Clay-equivalent (author's own GFF escape); build not replayed. |
| `ColinBundschu/mass-gap` @ `9a93f328885f0c6336bd3552e497f731bf07ec54` | Apache-2.0 | 289 `.lean` files, 493,190 lines; static scan clean; zero-package Lean-core build; partial `lake build` reached 4/291 modules before host cancellation | In-progress: uniform lattice gap and weak-coupling continuum not complete; not a proof. |
| `arhancanli/yang-mills-mass-gap` @ `f81981ce12...` | **None** (cite only) | README: "the mass gap is NOT proved"; step-B package 43 files, 121 main theorems, conditional on open one-box test `0.058`; new SO(3) adjoint-weight `(S)` counterexample + GF(2) `log 8` count | Exact GF(2) count independently replayed/confirmed; physical plateau `MODEL`; no license, do not copy. |
| `anaxia-research/4Y-M` @ `3cd8b6b54b...` | MIT | Full-claim "Proof ... from Finite Tori" v5; self-reports 2,749 theorems standard axioms; `StarCert.lean` box certificate | Unrefereed full-claim; v5 DOI not active at snapshot (v4 DOI `10.20944/preprints202611.1282.v4` Crossref-verified); not a proof input. |
| `wirkung-research/ym4d-all13` @ `64d401c108` | `PolyForm-NC-1.0.0` + No-an external system/an external organization exclusion (`LicenseRef-PolyForm-NC-1.0.0-Noan external system`) | v2.2.5, self-published full claim; DOI `10.5281/zenodo.25553051` | Cite-only, no copying; red-flag hub, not evidence. |
| `yang-mills-group/YM` @ `319ecd5274...`; an external public claim informal repos | Apache-2.0 (`YM`); others no API licence | Unchanged; October package proves existence from Wilson lattice, explicitly no unique infinite-volume limit, no mass gap | Cite with commit; informal repos cite-only. |
| `ethanwsussman/Yang--Mills-LLM-experiment` | None | Unchanged (12,591 Lean files; SU(2) subsequential one observable, no gap) | Cite-only; do not copy. |
| `hairer/humanise-yang-mills` @ `bd402a7abc...`; `scottnarmstrong/yang-mills-informalization` @ `86d5be312a...`; `AIdevsmartdata/yang-mills-lean-statement` @ `c2bbe35a95...`; `balaban-lean` @ `493e9eb972...`; `Agience/entroptics-mass-gap` @ `e1f389cc82...`; `consensusframework/yang-mills-mass-gap` @ `cd862831c9...` | CC-BY-4.0 / Apache-2.0 | HEADs only (no clone this wave); infrastructure/statement work | Attribute; none matches WP0/Clay statement. |
| `shoal/yang-mills-mass-gap` | site-hosted | Migrated to `https://shoal.club/shoal/yang-mills-mass-gap` (GitHub `git ls-remote` "not found" was migration, not deletion); main `0dc874016b...`; map `construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3`; 10 open issues; PR #945 fixes literature anchors, #951 second-party census open; contents/git require auth (401) | Not a proof; update old GitHub links. |
| `tomato414941/truth-mines` @ `cb35aea8a2...` (2612.04204) and `f491d4c069...` (2612.05597) | MIT | Source-level audit only, not rebuilt: 8 files, 6,672 lines, zero axiom/sorry/admit for `su3_4d_griffiths_disproof`; 15 modules/26,649 lines + 5/1,806 for weak-coupling correlator | AI-generated/no human verification claimed; finite-volume counterexample / periodic real-trace correlation length only, not gap. |
| `outside-context/z2-4d-heatbath-knabe` @ `569e2bb6` | MIT | 24/24 SHA256SUMS OK; `scripts/verify.py` replayed 6/6 PASS in 165.01 s (Python 3.12 + python-flint 0.9.0) | See dependency erratum below; 4D Z2 heat-bath gap only, not SU(2)/OS mass gap. |

**Dependency erratum.** The Z2 package's `requirements.txt` says `python-flint>=0.6.0`, but on system Python 3.9.6 + python-flint 0.6.0 the verifier crashes (`fmpz_poly` has no `left_shift`). Pin Python >=3.12 + python-flint >=0.9 (or patch the call). Reproducibility recipes should include this.

**Statement fidelity.** No external Lean statement matches the Clay/Jaffe--Witten target (report statement-fidelity matrix M1--M12/C1--C6 stands): an external public claim Oct/Nov no gap/uniqueness; Alpoge--Sussman SU(2), subsequential, one observable, no gap; Shoal not a proof; rStation fixed-spacing strong coupling; Cohen one-phase not a gap proof; `qed3` 3D Higgs; `fisher-lorentz` finite-torus area law; `ColinBundschu` incomplete.

## 5. New primary-source items in the report window (all `CLAIMED` unless audited above)

- **Hexagon 2612.04204v1** (Toru Tanaka, Dec 19, 2026, CC-BY-4.0): finite-volume disproof of non-Abelian Griffiths I/II and `beta`-monotonicity for 4D SU(3) Wilson loops on every `(Z/M)^4`, `M>=63`, via an explicit 62-link loop; leading `-beta^56/(9*18^56)`. Independent geometry replay PASS: 62 distinct vertices/links, 56 distinct plaquettes, boundary `=-gamma mod 3`; group identity `int Tr(g)Tr(g^2) = -1` verified by `Tr(g^2)=chi_6-chi_3bar` and Schur orthogonality. Lean source-level audit PASS (not rebuilt). Prior SU(2)/Sp(N) disproof by Eriksson (AIRR). Scope: finite-volume, AI-generated/unrefereed, SU(3) not SU(2), not a gap result. **Use:** guard: do not invoke non-Abelian Griffiths/monotonicity in earlier working reports lemmas; report's only Griffiths use is valid Z2 ferromagnetic.
- **Hexagon 2612.05612v1** (Whetstone Math, Dec 21, 2026, CC-BY-4.0): weighted 1x2 heat-bath Knabe bounds and partial-pinning obstructions in 4D Z2 lattice gauge theory; exact replay 6/6 PASS at commit `569e2bb6`; constants `Delta_HB >= 167/5000` (`t in [0,1/5]`), `>= 1/2500` (`t in [0,0.206]`), weighted `>= 329/8000` at `t=1/5`, `K_rect < 0` for `t in [1/4,1)`, `gamma_cube <= 0.663727... < 2/3`; infinite-volume Poincare/clustering on `[0,0.206]` (operator-level paper proofs not line-audited). Stochastic heat-bath gap only; not SU(2)/OS mass gap.
- **Hexagon 2612.05597v1** (Tanaka, Dec 21, CC-BY-4.0): weak-coupling axial real-trace plaquette correlation decay-rate vanishing and correlation-length divergence in periodic 4D SU(N), `beta>=beta_1(N)` with bound `O(beta^-1/384 (log beta)^35/32)`; Lean claimed at `truth-mines@f491d4c0`, source-level only; AI-generated, no human verification; not mass gap/continuum.
- **Hexagon 2612.05159v1** (Yan Ru Pei, Dec 21, CC-BY-4.0, DOI `10.5281/zenodo.24122261`): LSI for 2D lattice gauge theories at all couplings including U(1), U(N) and general positive C1 class weights; extends Piazza--Shen (2D only, not independently audited).
- Other Hexagon Dec 19--22 items (not 4D mass-gap proofs): `2612.03348v3` Francescato (3D SU(2)); `2612.02333v2`, `2612.02790v1` (3D); Whetstone `2612.05550/05551/05555v1` (0+1D two-/three-matrix SU(2)/SU(3) quantum mechanics); Buttigan `2612.04500v2`, `2612.04596v1`, `2612.04599v1` (CC-BY-NC-ND); Yu Tong `2612.06184v1` (Kogut--Susskind discretization).
- **Zenodo/other watch:** no relevant YM record after 25530047 except unrelated 25553980; unverified CC-BY-4.0 leads Paltoo `25457689`/`25505975`, Aksman `25492502`; rStation #20 remains latest; Clay/KITP/an external public claim/Alpoge/Cohen unchanged.
- **Shoal** new issues #944, #945, #950, #951, #952; map unchanged; `challenge` failures dominated by a new missing Comparator challenge file on old branches; no new proof verdict.

## 6. Errata and adjudications

1. **Fisher--Lorentz theorem count (`ERRATUM`):** README "664 theorems at this commit" is not reproducible: source audit gives 303 `theorem`/`lemma` tokens (180+123), 291 line-start declarations (172+119), 481 including defs/instances/structures/abbrevs. Treat 664 as unverified/stale metadata until author explains counting.
2. **python-flint requirement (`ERRATUM`):** `>=0.6.0` fails on Python 3.9 + 0.6.0 (`fmpz_poly.left_shift` missing); use Python >=3.12 + python-flint >=0.9.
3. **Shoal URL (`ADJUDICATION`):** GitHub "repository not found" is a migration to `shoal.club`; old GitHub links/clone URLs should be replaced; public `contents/git` need auth.
4. **rStation #2 Table 3 rounding (`ERRATUM`, minor):** printed upper bounds `1.33e-3`, `1.19e-3` round below computed `1.330005e-3`, `1.191693e-3`; round up for certified bounds. `N0` and `2^-9` claims verified.
5. **Licence ledger (`UPDATE`):** `wirkung-research/ym4d-all13` now `PolyForm-NC-1.0.0` + No-an external system/an external organization exclusion (cite only, no copying); `arhancanli`, `math-commons/sym`, Alpoge, an external public claim informal/chiral/QCD repos have no licence (cite only); `anaxia` MIT but full-claim unrefereed.

## 7. Recommendations for report and report

**report immediate consumer guards.**
- Do not invoke non-Abelian Griffiths inequalities or coupling monotonicity for SU(N)/non-Abelian Wilson loops; retain only Z2/ferromagnetic/exact-cone uses (report's sole Griffiths use is Z2, valid).
- Add the SO(3)/adjoint topological plateau (`log 8` volume-doubling offset, exact GF(2) count) as a guard to box/`(S)`/sector lemmas: homogeneity, reflection positivity, asymptotic freedom, and a gap do not exclude it; centre sensitivity (`s(U)!=s(-U)`) is the named excluding property. Check tuned-box ratios for q=8 sectors.
- Use `Python >=3.12 + python-flint >=0.9` for external Z2/Boolean certificate replays; use `round-up` when quoting external decimal bounds.
- Credit/licence updates in public docs; no-licence repos cite-only; `wirkung` restricted.
- Do not cite Zenodo 25530047, rStation #2, qed3, fisher-lorentz, ColinBundschu, or 2612.05597 as 4D SU(2) continuum/Clay proofs; preserve scope (SU(3) fixed `beta`; fixed-spacing strong coupling; 3D; finite-torus area law; in-progress; weak-coupling correlators).
- Use Shoal PR #945 real Lean anchors and current `shoal.club` links in statement-fidelity audits.

**report tasks / minimal missing lemmas.**
- **T1 (certified replay):** finish `verify.py` on the six cubic Theorem-1 certificates, baseline/skew, and conditional certificates (sharded, lower-load host, 8--32 GB memory); independently audit Lemma 10/11's extent/injectivity implication and `K` Lipschitz constant so the finite-volume-to-Gibbs transfer is not trusted solely from paper text.
- **T2 (Lean kernel replay):** budget toolchain/mathlib cache for `qed3-mass-gap` (Lean v4.35.0-rc2), `ColinBundschu` (v4.32.2, zero packages, finish 291 modules + `AxiomCheck`), `fisher-lorentz` (v4.33.0); source-level audits are not kernel verdicts.
- **T3 (external claim hygiene):** query fisher author on the 664 theorem count; fix python-flint pin; migrate Shoal references; track new Hexagon/arXiv/Zenodo items and `arhancanli`/`anaxia`/`wirkung` commits without overclaiming.
- **T4 (formalization targets):** formalize the GF(2) torus cocycle formula (short combinatorial proof) and audit/formalize the rStation corner inequality if used as a strong-coupling comparator; cross-check `2612.04204`/`2612.05597` truth-mines Lean artifacts against our statements/definitions.
- **T5 (Shoal second party):** perform #951 literature-names census rerun with authenticated checkout; archive hash/verdict; keep #945 anchors synchronized.
- **T6 (scientific):** no external 4D SU(2) weak-coupling `E/H1/H2/P` estimate exists. External inputs stop at fixed-spacing strong coupling, lower dimensions, finite-volume counterexamples, and conditional reductions; actual 4D SU(2) Wilson existence with mass gap remains `OPEN`.

## 8. Final labels

- GF(2) cubical-torus cocycle theorem and computational check: **PROVED**.
- Yi Yu package integrity, recorded-run consistency, fresh baseline selfcheck/scans, and independent structural audit (244 PASS): **PROVED** finite-computation checks; exact bound statements **PROVED-CONDITIONAL** on hand proofs and uncompleted full `verify.py` replay; conditional Theorem 2 **CLAIMED/CONDITIONAL**.
- rStation #2 table arithmetic, random corner/Hessian checks: **NUMERICAL** arithmetic audit PASS; external theorem **CLAIMED** (unrefereed; not line-formalized).
- Repository static counts and licence checks: **PROVED** finite text/scan facts; kernel builds not replayed.
- Fisher 664 count, python-flint dependency, rStation rounding: **ERRATUM**.
- 4D SU(2) continuum Yang--Mills existence and mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
