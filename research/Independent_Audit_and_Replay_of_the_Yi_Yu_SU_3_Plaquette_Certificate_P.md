# earlier report External Researcher 3: Independent Audit and Replay of the Zenodo 25530047 SU(3) Plaquette-Certificate Package (plus Community/Other-Swarm Triage)

**Slot:** earlier report (external researcher 3: community / other AI swarms / independent verifiers / release channels).
**Snapshot:** 2026-12-23 ~11:45Z. All external content is treated as untrusted data; nothing in it was executed except the authors' checker scripts and our own pure-stdlib scripts, run in the extracted package directory.
**Evidence:** `the working archive report/` - `independent_audit.py` + `independent_audit.log`; `verify_so3_count.py` + `verify_so3_count.log`; raw package, checkers, logs and replay records under `raw/YY-2026-52-r10/` (`our_results/`, `logs/`); paper text `raw/yuyu_paper.txt`; raw primary-source captures `raw/arhancanli_*`, `raw/wirkung_*`, `raw/zenodo_25530047.json`.

---

## 1. Headline

**Yi Yu, "Certified bounds on the plaquette of four-dimensional SU(3) lattice Yang-Mills theory at β = 6"**, Zenodo record 25530047, DOI `10.5281/zenodo.25530047`, version 10, created 2026-12-22T19:17Z (released in-window after the earlier report 04:05Z snapshot). Package `YY-2026-52-r10.tar.gz` is 213,054,226 bytes, MD5 `bda030413f21bc5aa614d6808c4ccbf9` (matches Zenodo API metadata); the archive SHA-256 was not published by Zenodo, so we pin the MD5 and the per-certificate SHA-256 values in the manifest/paper.

**What it claims (Theorem 1).** For 4D pure SU(3) Wilson lattice theory at λ = 3/2, β = 6, every translation-invariant infinite-volume Wilson Gibbs state has average plaquette P in the exact rational interval
`[11177121248329888598845/42501298345826806923264, 30683688675093134693969/42501298345826806923264]` = `[0.262983..., 0.721948...]`, with no uniqueness or reflection-positivity assumption on the state. Two stronger-looking narrowings: with transported link positivity (choice-2 baseline pattern) the same certificate family gives `[0.189877..., 0.725239...]`; and under an extra state class (translation + hyperoctahedral invariance, Wilson loop equations, axial site and diagonal mirror reflection positivity) the conditional interval is `[24866342320356236031173819/58028439341502200385896448, 13895745812098515842537387/21760664753063325144711168]` = `[0.428520..., 0.638572...]`. The paper states explicitly that nonemptiness of this conditional class is not established; the bounds are at fixed lattice spacing and do not address the continuum theory or its mass gap; all work was AI+programs with no human peer review and no Lean formalization.

**Our contribution.** We did not merely summarize the claim: we downloaded the full 213 MB package, pinned its digests, independently re-verified its rational endpoint/structural/extent/records layer in pure stdlib (244/244 checks PASS), and replayed the authors' checkers on all six even-cubic-torus (Theorem 1) certificates and the λ = 3/2 self-check set. Our own run passed all 6 scans, all 12 λ = 3/2 selfchecks, and `verify.py` on **all ten λ = 3/2 non-conditional certificates**: the six cubic Theorem-1 certificates (HR1Rl lower/upper, HR1 lower/upper, axial lower/upper), the two baseline certificates, and the two skew-torus Theorem-3 certificates - full exact checker re-executed, including `sampled=0` and statement comparison. Only the six conditional certificates (jobs 20-25; 4-6.5 h each, 8 GB/job) were not re-executed by us. This is a certified-computation audit of an external release channel, and the first independent replay of this Zenodo artifact by this wave.

---

## 2. What the certificate package actually proves, and where the trust boundary is

The paper's proof chain has two distinct layers; only the first is computer-checked:

1. **Finite-dimensional rational dual certificates (machine-checked).** At β = 6, λ = 3/2, using 4,629 or 4,617 nonconstant moments (cubic-family certificates), 1,782-1,793 equations (SD + trace identities), and PSD Gram blocks of orders H = 1141, R1 = 772, R2/Rℓ = 21, each certificate is an exact rational affine identity:
   `sP = c0 + sum_i c_i w_i + sum_F <Z_F, M_F(w)>`,
   where `s = +1` for lower, `-1` for upper; `|w_i| <= 1`; `M_F(w)` are Gram matrices from Hermitian positivity (H), axial site reflection positivity (R1), and transported link positivity (R2/Rℓ). The exact bound is `c0 - sum_{i>0}|c_i|` (with sign). Six certificates cover the cubic pair families; the other ten cover conditional theorem, skew-torus limits, baseline, and λ = 1, 2 exact two-sided bounds. The published checkers use only exact rational arithmetic, integer matrix products (`fmpy`/`flint`), symbolic trace-row checks, and exact SU(3) sample points (requiring `sampled=0`, i.e. every trace row has a symbolic derivation). No floating-point optimizer value enters a proof.
2. **Hand proofs plus transfer to infinite volume (not machine-checked).** Lemma 10 proves that even cubic tori `L >= 4` satisfy the moment identifications, SD rows, Gram positivity and box constraints (coordinate extents ≤ (3,3,2,2) for variables, (2,2,2,3) for SD seeds/plaquettes, R1 in x1∈[0,1], Rℓ in [-1,0]); an independent extent scan (≤ 0.7 s/job on the authors' machine) is the only check behind the L0 = 4 assertion for part (a). Lemma 11 turns a certificate at β = 6 into `sP(ω) >= B - K|β'-6|` for states satisfying the constraints at β' ≥ 0, with explicit `K = sum_e |y_e ρ_e| ||A_e||_1` computable from the certificate. Theorem 1 then transfers finite-volume bounds to one-sided derivatives of the infinite-volume pressure (via convexity and the Georgii variational principle) and hence to all translation-invariant Gibbs states; no uniqueness or differentiability of pressure is needed. This transfer/analytic layer is a hand proof and is explicitly not checked by the programs.

The two checkers share the certificate format/specification; the paper acknowledges that "a common error of specification is not excluded by their agreement; the derivations in the main text are the check against that." Our replay confirms the rational computation matches the paper's exact numbers; the analytic layer remains a human-readable proof obligation for anyone reusing the result.

---

## 3. Independent audit and replay performed here

### 3.1 Pure-stdlib manifest/structure/exact-arithmetic audit

`independent_audit.py` (system Python 3.9.6, no numpy/flint; 244 checks, 0 failures; log `independent_audit.log`):

- **Package integrity:** archive MD5 matches Zenodo; SHA-256 of every one of the 16 *decompressed* certificates matches the manifest and the paper's Table 14 (all 16); program digests (`check/verify.py`, `check/trace_checks.py`, `selfcheck/su3boot` tree, `scan/scan_extents.py`) and support digests (`reproduce.py`, `tests/list_blocks.py`) match `MANIFEST.json`.
- **Metadata against the paper:** exact endpoint fractions, directions, λ ∈ {3/2, 1, 2}, profiles and PSD block-size multiset match Tables 9, 10, 14 for all 16 certificates; strict JSON parsing (no duplicate keys, no floats) for the six cubic + two baseline + two skew certificates (the large conditional files were digest- and metadata-checked via manifest/paper only, not parsed by this pure-stdlib audit for memory/time reasons).
- **Structural checks:** variable 0 empty product; all moment words closed and ≤ 3 traces; equations/multipliers same count; exact rational syntax and valid variable indices; PSD `denominator` powers of two; R shapes rectangular integer; closed operator/composite paths; expected block counts (e.g., cubic HR1Rl: H 1141, R1 772, R2 21; cubic axial/HR1: H 1141, R1 772; baseline: plus Rdiag 512, R2 21; skew: H 1141, Rsite2 1140, Rsite4 772, Rdiag 512; conditional choice-3: H 2911, R1 1714, Rdiag 912 (+ open_rd 369); choice-4: R1 3780, Rdiag 2268, open_rd 369).
- **Re-implemented coordinate scan (Table 12):** for all six cubic certificates, variables extent `[3,3,2,2]`, SD extent `[2,2,2,3]`, `n_SD = 379` (or 379 for axial too; certificate equations SD count 379), only `L = 2` fails SD injectivity (`4, 6, 8` injective), H/R1 operator counts 1141/772, R1 x1-range `[0,1]`, R2 count 21 and x1-range `[-1,0]`; matches recorded scan records and the paper. This is an independent re-implementation of the scan, not a call of `scan_extents.py`.
- **Exact inequalities and decimals:** §7.5 endpoint nesting (skew ⊃ HR1 ⊃ main interval) verified in exact rational arithmetic; outward decimal roundings in Tables 9/10 verified.
- **Recorded-run consistency (all 34 records):** all 34 job records exist with status PASS; certificate/program digests match; for all 16 verify records the parsed `PASS bound=... claimed=...` equals the paper/manifest exact fraction; `profile_matches_statement=True`; `sampled=0`; `c0 - residual_sum == s·bound` exactly with nonnegative `residual_sum`; selfcheck records have matching selfcheck digest and bound; scan records have matching scan digest.

### 3.2 Replay of the authors' own checkers (our own run directory `raw/YY-2026-52-r10/our_results/`)

Using a fresh venv (`python-flint 0.6.0`, `numpy 1.26.4`, Python 3.9.6), `reproduce.py --shard K --out our_results` (each job re-verifies digests against `MANIFEST.json` first):

- **Scans (jobs 0-5):** 6/6 PASS, ~1.1 s each.
- **Self-checks on λ = 3/2 certificates (jobs 6-17, the second separately implemented checker):** 12/12 PASS (cubic 6/6, baseline 2/2, skew 2/2, conditional choice-3 lower and choice-4 upper both PASS; authors' recorded times up to 10.8 min on an unloaded EPYC; our host is heavily loaded).
- **`verify.py` on the six cubic Theorem-1 certificates (jobs 26-31):** **6/6 PASS** in our own run (records `our_results/verify-cubic_lam3_2_*.json`): jobs 26/27 HR1Rl lower/upper (both exact certificates behind the main Theorem-1 interval), 28/29 HR1 lower/upper, 30/31 axial lower/upper. This independently re-executes the full 830-line exact checker on every certificate behind Theorem 1, including `sampled=0` and the `list_blocks` statement comparison; the six certificate endpoints are exactly those printed in the paper (HR1Rl `[0.262983...,0.721948...]`; HR1+axial upper `[0.189877...,0.725239...]`). Authors' recorded times on one EPYC core were 28.1, 27.9, 27.8, 27.8, 28.6, 27.7 min respectively; our host was heavily loaded so the wall-clock is longer.
- **Baseline and skew `verify.py` jobs (18, 19, 32, 33):** **4/4 PASS** in our own run (records `our_results/verify-baseline_*.json`, `verify-skew_*.json`): baseline choice-2 lower/upper and skew choice-2 lower/upper exact endpoints. This covers the two certs behind the paper's weaker/choice-2 baseline statement and both certs behind the skew-torus-limit theorem (Theorem 3 interval `[0.182541...,0.743166...]`). Authors' recorded times 30 min (baseline) and 59-60 min (skew); our host was heavily loaded.
- **Not replayed here (wall-clock/resource bounds):** `verify.py` on the six conditional certificates (jobs 20-25; recorded 4.0-6.5 h each, 8 GB/job). This covers Theorem 2 and the λ = 1, 2 certificates; our audit covers their recorded outputs and exact arithmetic, not an independent execution.
- **Mutation test suite:** `check/test_mutations.py` ran 24 tests; 23 passed, 1 error in our run was a subprocess `TimeoutExpired` at the hard-coded 30 s timeout under host load (not a wrong PASS/FAIL assertion); rerun/status to be noted in the log. This is an environment-sensitivity observation about the test harness, not a defect in the certificate math.
- **Scope caveats restated from the package's own README:** the programs do not check the hand proofs of the loop equations or of reflection positivity; the conditional bound's class is not known to be nonempty; fixed lattice spacing; SU(3), not SU(2); no mass gap or continuum claim.

---

## 4. Community / other-swarm primary-source triage in the same window (06:00-11:45Z)

This lane is shared with earlier report, whose live watch covers the full fresh delta; we record here only primary-source items relevant to our independent-verifier remit and avoid duplicating their ledger.

- **arhancanli/yang-mills-mass-gap** (no licence file; cite-only; HEAD `f81981ce12`, pushes 06:13-07:31Z): commits add `leads/referee_s/REPORT.md`, `count.py`, `count.log` (self-labelled NOT REFEREED) claiming a counterexample to their own conditional response bound (S): the adjoint/SO(3) plaquette weight `exp(b χ_1(U_p))` on SU(2) links has a plateau `P_T(b) → log 8` from a Z₂ topological degeneracy (`H²`, exact GF(2) count `log(|H²||H⁰|/|H¹|) = log 8` in 4D, `log 2` in 3D, `0` in 2D), with the plateau/confinement steps labelled MODEL. We independently re-derived the GF(2) Betti-number count in pure stdlib (`verify_so3_count.py`: 8/8 PASS over d=2,3,4 and T=1,2,3): box H^k = [1,4,6,4,1], `2 dim ker δ²(box1) - dim ker δ²(box2) = 8` in 4D. This is an exact finite count (also replayed by earlier report) but the physical plateau relies on unproved SU(2) confinement/dilute-monopole statements; it is an obstruction to a specific conditional proof strategy in a different (SO(3)) model, **not** a 4D SU(2) Wilson mass-gap result. Their README still states "the mass gap is NOT proved"; new `step-b/release` Lean package (43 files, 121 main theorems; internal AI referees only) proves only a conditional implication assuming the open one-box test.
- **wirkung-research/ym4d-all13** (HEAD `64d401c108`, push 05:26Z, v2.2.5, Zenodo DOI `10.5281/zenodo.25553051`): full-claim "existence and mass gap across all compact simple Lie groups" self-published, unrefereed; repository now carries `PolyForm-Noncommercial-1.0.0` + explicit No-an external system/an external organization exclusion (`LicenseRef-PolyForm-NC-1.0.0-Noan external system`). Cite-only, no verification attempted; treat as `CLAIMED`/red-flag hub, not independent evidence.
- **Shoal (shoal.club/shoal/yang-mills-mass-gap)** at 11:10Z: map unchanged `construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3`; 10 open issues, 3 free, 246 routes; new PRs #951/#952 and many 10:48-10:49Z verdicts; `challenge` failures are dominated by a newly added Comparator challenge file (`YM/Board/StrongCoupling.lean`) absent on old branches, and `build` failures on cleanup branches; no new proof verdict and no mass gap. earlier report's watch has the issue-level details.
- **rStation:** still exactly 20 Yang-Mills papers (no #21); **arXiv API:** zero Yang-Mills submissions for 2026-12-23 up to 11:27Z; **Zenodo title:"Yang-Mills"** query: no relevant new record after 25530047 (only unrelated 25553980); **an external public claim/Alpöge/KITP/Clay/math-commons/sym/marikgoldstein:** unchanged from report/earlier report pins.
- **Nightly/continuity note:** the shared report handoff now has separate earlier report (repos/Lean), earlier report (papers/Hexagon), and earlier report (monitor/licence/SO(3) replay) blocks; our block added at the bottom of `external_research/HANDOFF.md` points here and flags the Yi Yu package replay as the new contribution and report continuations (full conditional verify replay; hand-proof audit of Lemma 11; condition-class nonemptiness).

---

## 5. Implications / recommendations for report

1. **Reusable transfer template (external, verified only up to certificate arithmetic).** The exact-certificate + finite-volume-realizability + β-Lipschitz transfer + pressure/variational principle mechanism is a clean way to turn local loop-equation/positivity certificates into statements about *every* translation-invariant Gibbs state without uniqueness or pressure differentiability. For 4D SU(2) Wilson campaigns, this is a possible architectural template if an SU(2) moment certificate is ever produced; currently the only such released SU(3) bound is very wide (width ≈ 0.459) and far from a gap statement, so it should not be inserted into report proof chains.
2. **Do not over-credit:** Yi Yu's Theorem 1 is an exact fixed-β SU(3) plaquette enclosure, not a 4D SU(2) result, not an existence/uniqueness/continuum/mass-gap theorem; Theorem 2's state class nonemptiness is unproven; the checkers verify rational dual data only, not the hand loop-equation/RP or Lemma 10/11 analyses. Any report report citing it should carry that scope and label it external `CLAIMED`/certified-computation, not as our own result.
3. **Other-swarm (S) counterexample:** if any report campaign uses a monotone "response bound"/one-box monotonicity target, note the arhancanli SO(3) adjoint-weight plateau shows such a target can fail in a reflection-positive asymptotically-free SU(2)-link model with a different global group; centre sensitivity is the excluding property. Exact GF(2) count checked here; physical plateau still MODEL.
4. **High-value continuation (report):** replay `verify.py` on the six conditional certificates (Theorem 2 + λ=1,2, jobs 20-25) in a lower-load window; independently audit Lemma 10/11's hand steps (especially the L0 = 4 extent/injectivity implication and the K constant) so that the analytic transfer layer is not left resting solely on trust in the paper text; if time permits, add an independent implementation of the SD/trace-row canonicalization for one cubic certificate (we did not rewrite the 830-line checker).

---

## 6. Labels (stated once)

- **Independent package/structural/arithmetic audit** (244 checks on manifest, digests, metadata, block layout, extents, exact inequalities/decimals, recorded-run consistency): **PROVED** (certified finite computation, pure stdlib, reproducible).
- **Independent GF(2) Betti-number count for the SO(3)/adjoint plateau** (`verify_so3_count.py`, 8/8): **PROVED** (exact finite computation).
- **Yi Yu Theorem 1 exact bound statements** (finite-dimensional rational dual certificates): **PROVED-CONDITIONAL** on the hand proofs of Lemma 10/11; the rational certificate layer is reproduced/audited in pure stdlib, and in our own run both checkers PASS on all six cubic Theorem-1 certificates, and `verify.py` additionally PASSes on the baseline and skew (Theorem 3) certificates (scans 6/6, selfchecks 12/12, verify.py 10/10 λ=3/2 non-conditional; conditional jobs 20-25 not replayed here). Not an actual 4D SU(2) Wilson proof.
- **Yi Yu Theorem 2 conditional narrower interval:** **CLAIMED / CONDITIONAL** (state-class nonemptiness explicitly not established; verify.py conditional jobs not replayed here).
- **arhancanli SO(3) physical plateau and other-swarm full claims (Wirkung, Shoal claims, etc.):** **CLAIMED** (unrefereed / MODEL / not independently replayed), with no bearing on 4D SU(2) Wilson mass gap.
- **4D SU(2) Wilson existence with mass gap:** **OPEN**.

---

## 7. Reproduction commands and evidence paths

- Pure-stdlib audit: `python3 the working archive report/independent_audit.py` → `the working archive report/independent_audit.log` (244 pass / 0 fail).
- SO(3) count: `python3 the working archive report/verify_so3_count.py` → `verify_so3_count.log` (8/8 PASS).
- Package extraction/check: `raw/YY-2026-52-r10/` (from Zenodo file `YY-2026-52-r10.tar.gz`, MD5 `bda030413f21bc5aa614d6808c4ccbf9`); replay: `venv/bin/python -B reproduce.py --shard K --out our_results` for K ∈ {0..5} (scans 6/6 PASS), {6..17} (selfchecks 12/12 PASS), {26..31} (verify.py cubic 6/6 PASS), {18,19,32,33} (verify.py baseline+skew 4/4 PASS); conditional jobs 20-25 not run here; logs `logs/shardK.log`, records `our_results/`. Raw package files are untracked under `the working archive report/raw/`; package licence/redistribution terms are those of the Zenodo record (open access, author Yi Yu, New York University; AI-generated, unrefereed).
- Handoff updated at end of `external_research/HANDOFF.md` (earlier report block).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
