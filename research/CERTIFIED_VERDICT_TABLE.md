# Certified Merged Verdict Table and Credit/Licence Ledger for the 4D SU(2) Wilson Yang-Mills Programme

## Summary

This note certifies a single merged verdict table over all 24 research campaigns of the recent wave (192 ledger items, eight per campaign) and a machine-checkable external credit/licence ledger. The extraction is deterministic, pure Python standard library, hash-pins every input ledger and dossier, and records one exact label per item from the fixed six-label contract (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`), together with verbatim status, constants, open leaves and source line references. All 66 checks pass (0 fail). Every campaign retains at least one OPEN actual-Wilson leaf; all actual 4D SU(2) Wilson existence, uniqueness, continuum mass-gap and Clay targets remain **OPEN**.

## Labelled master verdict table

Labels are extracted verbatim from each campaign ledger status cell; the "open items" column counts items mentioning `OPEN`.

| Campaign topic | Labels recorded across its 8 items | Open items |
|---|---|---|
| Tuned-box actual-Wilson transfer and trace | PROVED:7, PROVED-CONDITIONAL:2, OPEN:7 | 7/8 |
| Principal-box limit (CTL)_s/(P)/FV-LIM/RG-LIM | PROVED:4, PROVED-CONDITIONAL:2, COUNTEREXAMPLE:2, OPEN:8 | 8/8 |
| Toron and principal-box effective potential | PROVED:5, PROVED-CONDITIONAL:1, NUMERICAL:4, COUNTEREXAMPLE:2, OPEN:7 | 7/8 |
| Flux/twist sector thermodynamics and twisted-ratio constraints | PROVED:6, PROVED-CONDITIONAL:3, NUMERICAL:2, COUNTEREXAMPLE:3, OPEN:8 | 8/8 |
| Coherence R_coh and weighted (W) | PROVED:4, PROVED-CONDITIONAL:2, COUNTEREXAMPLE:3, OPEN:8 | 8/8 |
| Fibre margin alpha_D, D-block spectrum, weighted M2 | PROVED:2, PROVED-CONDITIONAL:1, COUNTEREXAMPLE:1, OPEN:8 | 8/8 |
| SDPI Gram, cross-leakage, optimized margins, Cor. 102 | PROVED:6, PROVED-CONDITIONAL:2, OPEN:6 | 6/8 |
| H2/H1, BP_loc, gauge compression and separators | PROVED:7, COUNTEREXAMPLE:3, OPEN:8 | 8/8 |
| Strong-coupling polymer positivity and crossover | PROVED:4, PROVED-CONDITIONAL:1, COUNTEREXAMPLE:1, OPEN:6 | 6/8 |
| Constructive RG, spin-network positivity, terminal landing | OPEN:8 | 8/8 |
| O4c/LOC2, c2_infinity = B_L and B_eff | PROVED:5, PROVED-CONDITIONAL:1, NUMERICAL:1, COUNTEREXAMPLE:1, OPEN:7 | 7/8 |
| Literal L10, (E1), (SI+), transients and CFN | PROVED:7, PROVED-CONDITIONAL:2, COUNTEREXAMPLE:1, OPEN:8 | 8/8 |
| UV-OS transfer, constructive continuum, Balaban/Smith locks | PROVED:7, PROVED-CONDITIONAL:4, COUNTEREXAMPLE:4, OPEN:7 | 7/8 |
| Weighted (I1)/I2, exact OPE subtraction, Ward/F3, reconstruction | PROVED:6, PROVED-CONDITIONAL:2, COUNTEREXAMPLE:2, OPEN:7 | 7/8 |
| Dilation defect, (UPT), (CB0)/(CB1) and positive towers | PROVED:4, PROVED-CONDITIONAL:1, COUNTEREXAMPLE:3, OPEN:7 | 7/8 |
| UV-wing (GC*)/(CD-poly-W) | PROVED:2, PROVED-CONDITIONAL:2, COUNTEREXAMPLE:1, OPEN:8 | 8/8 |
| Exact series, Borel structure, legal-torus singularities and H2 | PROVED:2, PROVED-CONDITIONAL:3, COUNTEREXAMPLE:1, OPEN:6 | 6/8 |
| Exploitation command: openings to actual-Wilson decisions | PROVED:4, PROVED-CONDITIONAL:1, OPEN:7 | 7/8 |
| Moonshot: alternate frameworks | PROVED:3, PROVED-CONDITIONAL:1, COUNTEREXAMPLE:3, OPEN:8 | 8/8 |
| Hostile Phoenix independent proof/refutation | Ledger launch-seeded OPEN:8; landed reports carry PROVED, PROVED-CONDITIONAL, NUMERICAL, COUNTEREXAMPLE | 8/8 in ledger |
| Counterexample and obstruction sweep | PROVED:1, OPEN:7 | 7/8 |
| Shortest actual-Wilson proof chain | PROVED:3, PROVED-CONDITIONAL:1, OPEN:5 | 5/8 |
| Certification, Lean and statement-fidelity closure | PROVED:6, OPEN:6 | 6/8 |
| Final synthesis, public cards and next-wave opening | PROVED:6, OPEN:2 | 2/8 |

Key certified constants (independently re-derived in the check log): `c = 1/8192`; fixed-slice ceiling `X(1) > 0.699862173314 = 5733.2709c` with `L_lo = 12.643831475`, `U_hi = 6.279606331`; `a_* = 9.010852311502157306...`; `L = (1/2) log(63/32) = 0.338699411795903`; `Phi_* = 2.7942523523224949e-5 < 2/137`; `C_* = 1708/25`, `s_* = 2/137`, `C_* s_* = 3416/3425`, `log(3425/3416) = 0.002631195788`; `8(32/63)^(19/2)/(2/137) = 0.878962`; `q16 = 2^34/63^8 = 6.9230e-5 < c < q14 = 1.362969e-4`; `C(2/11,3/4) = 1/24 > 4/121`; `216 ln(5/4) = 48.199 > 43.2 > c`; corrected `R_* = -2 log(64 x_*)/log(63/32) = 5.1707905627`; strong-coupling threshold `1/12`; closed area-24 RP^2 amplitude `-2^-23 = -1/8388608`; `B_eff(0) = 281/1152 > 3/20 > B_L(13)`; `N_P = 6n'^2(n'+1)^2 <= 24n'^4`; `eps_c = 1.4902980201734588e-8`.

## Certification findings

- **One ledger stale against its reports:** the Hostile Phoenix campaign ledger is still launch-seeded (all eight items literally OPEN) while 19 reports have landed; the merged table records both ledger status and report-derived labels. A ledger-only merge would omit those results.
- **Administrative status vocabulary:** six final synthesis items use `CLOSED - deliverable delivered`; these are normalized to `PROVED` only as completed synthesis deliverables and explicitly marked "not a mathematical theorem". Items retaining OPEN actual-Wilson leaves are never promoted.
- **Seed gap:** one cited external-synthesis seed report is absent; the gap is recorded and substituted by later external synthesis reports.
- **Coverage:** 24 ledgers, 24 dossiers, 462 landed report integrator cards and 480 claim files were parsed; ledger and dossier input hashes are all distinct and pinned.

## Credit and licence ledger

The companion ledger parses the current external synthesis into 19 credit entries (13 permissive attribution entries and 6 cite-only/restricted entries) and 11 prohibited-use guards.

- **Credit with attribution:** an external public claim October Lean development (Apache-2.0; subsequential hierarchy only, no positive gap/uniqueness/full continuum); Alexander Thomas Smith, Zenodo 24094979 (CC-BY-4.0; conditional on an unproved fixed-box seed `2/137`; remainder `O_h((1+log(1+N))^21)`); the finite-tori Lean project 4Y-M (MIT repo, CC-BY-4.0 paper v4; conditional, orbit bound only to `beta_W <= 0.3626`, first strip beyond unproved, 0.37 not reached, PR #385 README-only); anaxia-research workbench (MIT); 3D scalar-QED Lean library (Apache-2.0; 3D only); strong-coupling area-law library (Apache-2.0; 41 files, 5,988 lines, 304 declaration keywords, not 664 theorems); partial SU(2) spectral library (Apache-2.0; incomplete); hairer/humanise-yang-mills (CC-BY-4.0); Armstrong informalization (Apache-2.0, outline only); Toru Tanaka (CC-BY-4.0; finite-volume SU(3) Griffiths disproof, not SU(2)); Whetstone Math (CC-BY-4.0 paper, MIT repo; 4D Z2 heat-bath gap only: `167/5000` etc.); Yan Ru Pei (CC-BY-4.0; 2D only); Brandon Yates (CC-BY-4.0; 22 new records 25582607..25582900, unrefereed AI-assisted; four bounded comparators; erratum 25582862 Eq (3) `L = 8 beta + sqrt(128 beta^2 + 48 beta)` = 21.2665 at beta=1 and 79.3286 at beta=4 contradicts the abstract's `16 beta+3` and is 3D-only).
- **Cite-only / restricted (never copy):** Tadeusz Balaban CMP 116 (1988) (Springer TDM only; page-image lock closed for Lemmas 1-2; no PDF/page-image copying); Yi Yu Zenodo 25530047 v10 (no licence field; fixed-beta SU(3) interval `[0.262983...,0.721948...]`, conditional `[0.428520...,0.638572...]`, not SU(2)/continuum/gap); rStation papers #4 and #2 (all rights reserved; #4 finite-model 29/29 replay, #2 CLAIMED `beta_W < 1/8` at fixed spacing, un-replayed); Jehu-Lara/yang-mills (no licence; finite-box obstruction guard only); PhysProof/Masic restricted group (CC0-1.0 toy library, PolyForm-NC with No-an external system addendum cite-only, AGPL-3.0 watch-only, restricted/no-file deposits log-only); Shoal, rStation, Other Mindset, Hexagon, Clay, KITP as secondary/AI-generated venues or trackers only.
- **Scope guards:** no external artifact examined proves 4D SU(2) Wilson existence, uniqueness, continuum mass gap or Clay; no adjacent-dimension or finite-volume result is promoted; an external public claim and 4Y-M cannot be cited as unconditional gap proofs; non-Abelian Griffiths inequalities are invalid for 4D SU(3) and are not assumed for SU(2).

## Final scope statement

All actual 4D SU(2) Wilson targets remain OPEN. The strongest actual-Wilson statements retained are restricted: fixed-slice ceiling `X(1) > 0.699862173314 = 5733.2709c` at beta=1 on the fixed `(1,1,1)` slice; finite-torus zero-coupling H2/BP margin `1+2/n`; finite-volume curvature `beta_CD = 1/12`; finite-volume local single-link closure no-go. Everything else in the table is a model-class, finite-group, finite-volume, conditional, numerical or open result at its exact stated scope.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
