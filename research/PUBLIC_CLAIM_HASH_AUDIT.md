# Public-claim hash and traceability audit of candidate public reports

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (hash and manifest integrity): every candidate package in the audited snapshot that could be fully read has a well-formed manifest and every submitted byte matches its recorded SHA-256 (675 verified packages, 0 digest mismatches; 1 package directory has no manifest, 3 packages deferred).
  2. `PROVED` (byte-identical replay): four load-bearing public reports were re-run from their own scripts; `certify.py` (Smith Lemma 10.75), `jet_cert.py` (cost-18 Borel-Stokes jet), `checks.py` (constructive-RG verdict) and the trace-boundary script reproduce their stored logs with identical SHA-256.
  3. `PROVED` (clean-room exact identities): an independent stdlib verifier confirms the finite matrix trace-boundary theorem and all explicit matrix pairs, all cost-18 jet table sums and corrected-partial totals, and the exact constants `gamma2=51/121`, `B_L/A_L=17/(11 pi^2)`, `B_L(13)=17 ln13/(3 pi^4)`, `zeta(3/2)=2.612375348685488`.
  4. `ERRATUM` (public numeric table): the "truncated n<=80" column in the certified-constants and truncation-errata report is numerically wrong in all six rows. A cancellation bug drops terms n=57..80. Corrected values are supplied below; the qualitative tail-dominance and divergence conclusions survive.
  5. `NUMERICAL` (recomputed tables): the true CE-1 values, scaled CE-1 values, all six CE-2 corrected values and the K=210/238 toron-Ritz ratios reproduce independently.
  6. `OPEN`: three packages exceeded the per-package audit alarm, one package directory lacks a manifest, and two long producer scripts were not completed under host load.
- **Scope:** public-claim integrity, digest verification, artifact existence and reproducibility for the candidate public packages of the wave. No new mathematical theorem about 4D SU(2) Wilson lattice gauge theory is claimed; every audited mathematical statement is a finite-dimensional, finite-model or formal-series statement, and actual-Wilson targets remain open.
- **Constants:** `gamma2=51/121=0.421487603305785`; `B_L/A_L=17/(11 pi^2)=0.156587283810886`; `B_L(13)=17 ln13/(3 pi^4)=0.149213105997897`; `zeta(3/2)=2.612375348685488`; `C_opt=68.182209174104400744...`; `C_5=68.182583437063041622...`; CE-1 true values `5.6034, 33.8908, 258.3662, 2182.6731, 19307.9579, 175182.5295`; CE-1 corrected n<=80 values `4.7501, 25.3579, 173.0376, 1329.3875, 10775.1025, 89853.9759`; CE-2 values `0.828992, 0.510803, 0.424624, 0.379675, 0.350871, 0.330351`; toron-Ritz ratios `671.583488, 680.315562, 684.827802`; tight delta bracket width `1.2228e-36`.
- **Files:** `REPORT.md`, `audit.py`, `audit_results.json`, `summarize.py`, `summary.json`, `summary.md`, `verify_cleanroom.py`, `cleanroom.log`.
- **One-line public summary:** Independent hash, artifact and clean-room replay audit of the wave's candidate public reports confirms four load-bearing computations, finds a real floating-point erratum in a public truncation table, and flags missing artifacts, metadata leaks and duplicate destination collisions.
- **Opening exploited:** candidate public package manifests and submitted files, producer scripts/logs, and prior-wave lessons that unverified or missing artifacts must be flagged rather than trusted.
- **Ledger item moved:** C18-L5 (audit stale/erroneous claims; certified-engine evidence) and C18-L7 (triage of late reports into integrator-ready public packages): audit evidence table delivered, one public numeric erratum corrected, package-readiness blockers enumerated.

---

## 1. Method and snapshot

Three pure-stdlib tools were run read-only against the candidate public inbox and producer archives; all outputs stay in this report's folder.

- `audit.py`: for each candidate package, (a) checks manifest schema, id/slot consistency and allowed destination; (b) recomputes SHA-256 of every submitted file against the manifest; (c) replays the exact staging transform (text sanitization plus archive footer) and runs the public tree audit on the staged report and on the manifest metadata that the staging pipeline writes unsanitized into the research index and results file; (d) traces the report to producer files by exact digest, checks cited script/log filenames against both the package and the producer folder, and measures how many headline numeric tokens occur in stored logs/data; (e) records duplicate destinations.
- `summarize.py`: aggregates the machine-readable results into `summary.json` and `summary.md`.
- `verify_cleanroom.py`: independent reimplementation from the definitions printed in the public reports (no producer imports). Its log is `cleanroom.log`: 72 PASS, 6 FAIL, where every FAIL is one of the six documented CE-1 truncated-column errata rows.

Commands: `python3 audit.py`, `python3 summarize.py`, `python3 -B verify_cleanroom.py`.

Snapshot totals: **679 candidate packages across 424 slots**.

| Check | Result |
|---|---:|
| Manifests + SHA-256 verified | 675 / 679 |
| SHA-256 mismatches | 0 |
| Missing manifest | 1 |
| Deferred by 30 s alarm | 3 |
| Public audit fails after staging transform | 179 packages (282 files) |
| Metadata-only public audit fails | 17 packages (12 distinct reports) |
| No stored log or data in producer folder | 5 packages |
| Report bytes not equal to any producer markdown file | 40 packages |
| Duplicate destination with differing bytes | 38 groups (28 slots) |
| Duplicate destination with identical bytes | 172 groups |
| Packages citing code/log names absent from package and producer folder | 126 packages (432 citations) |
| Packages citing code/log files present only in the producer archive | 522 packages (1994 citations) |

Stage-gate finding counts over all 282 failing files: trailing whitespace 853, internal slot label 681, `.log` extension not allowed 135, forbidden text 85, missing final newline 10, secret-like assignment 1. These are package-readiness blockers, not mathematical errors.

## 2. Confirmed reproductions (PROVED)

### 2.1 Sharp Fixed-Dimension Boundary and Counterexamples for Transfer-Matrix Trace Bootstraps

- Package files: report SHA-256 `f570ee0ced8c01bea8fdc7902ece29e6641d86d0873d34e4144d37307c998766`, script `TRACE_BOUNDARY_CHECKS.py` SHA-256 `de57df2187600101f454a9a3a20814f5c4291d7a474d9e1fe9b98aec9ab4d65c`, log `TRACE_BOUNDARY_CHECKS.log` SHA-256 `939f604f6aa417ca417770212d56a2d48cdba88c404b7cbf1bd7af7cd6e77c72`. Producer-archive copies named `checks.py` and `checks.log` have the same two digests.
- Replay of the packaged script from a sandbox copy prints `SUMMARY PASS=56 FAIL=0` and its stdout hashes to `939f604f...` exactly equal to the packaged and stored log.
- Clean-room Part A (25 PASS, 0 FAIL): recomputed traces of the K=1, K=2 and K=3 matrix pairs (`2` vs `5/2,17/8`; `9,33` vs `141,1225/9`; `88,2916,110152` vs `4510788,4349508`), the Perron-fixed pair (`2,103/72`, `115/96` vs `39/32`), spectra, positivity, symmetry, row sums and gap inequalities all match the report.
- Note: the report uses the packaged file names; the producer archive keeps the same bytes under `checks.py`/`checks.log`. No claim discrepancy.

### 2.2 Cost-18 Borel-Stokes Jet: Independent Certificate and Missing Even-Spin Erratum

- Package report SHA-256 `39fcb0ce55e1d4e6e3f2b046079d3907a4206e241115f94239fff39d7b38e244`. Producer `jet_cert.py` SHA-256 `b0010d05bc5cea85ede8c38fb510e48dba02a847fd9733bc83191ea4b2309e26`; stored log `3d67ecd5851b23e91410a0ca1df0adfea5e9560a66432532fda7ddb13bf7b6ac`.
- Sandbox replay of `jet_cert.py` prints `ALL ASSERTIONS PASS`; stdout SHA-256 equals the stored log digest `3d67ecd5...` exactly.
- Clean-room Part B (11 PASS, 0 FAIL): recomputed from the public tables: old totals `Q0=-32,035,216`, `Q1=-1,531,579,704`, `Q2=-17,612,915,901`, `G0=923,338`, `G1=-24,063,276`; cost<=16 subtotal `Q0=-8,372,560`, `Q1=-360,278,232`, `Q2=-3,703,710,921`; nine-monomial shift totals `-2,104,704, -96,880,704, -1,064,856,696, 76,896, -1,918,368`; corrected-partial totals `-34,139,920, -1,628,460,408, -18,677,772,597, 1,000,234, -25,981,644`; and `191,447,463/8,008,804=23.904625834269...`.
- Public-package gap: only the report markdown is submitted; `jet_cert.py` and `jet_cert.log` named in its integrator card are not included in the package. The report also ships an internal integrator card (`PROVED`, `ERRATUM`, `PROOF SKETCH WITH GAPS`, `OPEN`, "Ledger item moved") that the regex gate does not reject but that the public style rules exclude.

### 2.3 Exact optimal constant in Smith's dyadic defect-doubling lemma

- Producer `certify.py` SHA-256 `937ddc730805ec433204ddd77f8b1a938e394e146d4a8e2c64a52fc985a39b21` equals the packaged script digest; the packaged certificate JSON SHA-256 is `5a7073af7e0c8c8fd6eaa1f42d302bf34aca6730fbd92e630a41039c74e388dc`.
- Sandbox replay of `certify.py` prints `PASS=51 FAIL=0 TOTAL=51`, `ALL PASS`, and its stdout is byte-identical to the stored `certify.log` (SHA-256 `4725bb044aa68a5f14992859f31ec0517080942f069c8bd91e3aebc9285d15e6`). The public headline `C_opt=68.1822091741044...` and compact certificate `C_5=68.182583437...` therefore trace to a shipped, deterministic exact-rational script.

### 2.4 Constructive-RG verdict package

- Sandbox replay of the producer `checks.py` (SHA-256 `b89dd349caa4aba9314b23805c5fc18cd5bbe3d9193bfa8629c4ea270d802f35`) prints `SUMMARY: PASS=67 FAIL=0`; stdout is byte-identical to the stored log (SHA-256 `ee08177d41d22e26448ac311833b17acd7b60977af228c7d6c355c72e735093f`).

## 3. Erratum: CE-1 truncated n<=80 column (ERRATUM)

Report audited: "Certified constants and truncation errata for toron-Ritz and l2-cascade claims" (two candidate packages, identical report bytes SHA-256 `72f5a8605ff94fa600893977a0686eb5f705b837c7d265254148c21fafdbff6d`; producer `cert_constants.py` SHA-256 `c5535040a0d7935b74f36ba5e3afc28c1353a5f025befe740fbae08021b4e0cb`, log SHA-256 `7a30db3905f9a890508f98e73fdc90f527e4ff357a975faddd9aeb818e611dbd`, 46 PASS).

The producer function `ce1_seed_trunc` evaluates `2^n p_n (1 - exp(j log1p(-2^-n)))`. For n >= 57 the inner exponential rounds to exactly `1.0` in IEEE double precision, so `1 - exp(...)` is zero and every term n=57..80 is silently dropped. The public column "truncated n<=80" (and the producer log) is therefore the sum only through n=56. Clean-room stable partial sums to n=80:

| j | public "truncated n<=80" | corrected n<=80 sum | correction |
|---:|---:|---:|---:|
| 10 | 4.5954 | 4.7501 | +0.1547 |
| 100 | 24.0841 | 25.3579 | +1.2738 |
| 1000 | 162.3750 | 173.0376 | +10.6626 |
| 10000 | 1253.2071 | 1329.3875 | +76.1804 |
| 100000 | 10226.7642 | 10775.1025 | +548.3383 |
| 1000000 | 86004.3654 | 89853.9759 | +3849.6105 |

Consequences: the report's sentence "truncating the sum at n=80 gives the previously printed 10226.76, omitting the n>80 tail ~8550" must be corrected to `10775.10` with omitted tail `8532.86`. The qualitative conclusions survive: tail dominance is still strong (8532.86 vs 10775.10 at j=10^5), the true growth remains Theta(j (log2 j)^(-1/2)), and the scaled true values (`5.6034, 33.8908, 258.3662, 2182.6731, 19307.9579, 175182.5295`) and scaled limit `0.7869 -> 1/(alpha zeta)=0.7656` are independently confirmed (clean-room PASS). CE-2 table, exact constants and the 46-check count are also confirmed independently.

Secondary wording remark (not a numeric error): the report parenthetical attaches width `1.223e-36` to the printed decimal bracket `122077/10^9 < delta < 122078/10^9`, whose own width is `1e-9`. The `1.2228e-36` width is the tight rational bracket stored in `k210_cert.json` (and the Taylor bracket), which lies strictly inside the decimal bracket. No ratio changes.

## 4. Missing, unverifiable or poorly scoped public claims

1. **Campaign C12 ledger audit packages (3 candidate packages, identical 2-file producer folder).** Producer folder contains only `CLAIM.md` and `REPORT.md`: no script, no log, no data. The report is a governance audit with 51 numeric tokens in its first 60 lines; zero can be traced to any stored log or data because none exist. The report also contains internal paths and slot labels and fails the staging gate on forbidden text. Verdict: `OPEN` (governance claims are not computation claims, but there is no reproducible check artifact).
2. **External research synthesis package.** Claims a "29/29 checks, 0 fail" independent pure-stdlib replay for an external total-purity recursion, but the producer folder holds only three markdown files: no script, no log, no data. The claim is `OPEN`/unverifiable from the archive.
3. **Metadata gate failures (17 packages, 12 distinct reports).** Manifest `summary`, `results_note` or title strings are written unsanitized into the public research index and results file. Four reports name internal boundary labels, and three reports include internal slot identifiers in their summaries or notes; the public tree audit rejects these strings, so the packages will block at staging until the metadata is reworded. Machine-readable details are in `summary.json`.
4. **Duplicate destination collisions (38 groups with differing bytes, 28 slots).** Multiple candidate packages for the same report write the same public destination path with different contents (for example the toron K=238 certification report was submitted five times with four distinct digests between 19:01 and 00:26 UTC; the toron compact-centre checks log and script each appear four times with two digests). Because the queue is ordered by manifest mtime, the later package overwrites the file while the index row keeps the first summary, creating a stale public summary risk. Another 172 destination groups are byte-identical duplicates.
5. **Citation resolution.** 126 packages cite 432 script/log filenames that exist neither in the package nor in the producer folder; many are seed-slot names, generic `checks.py`, or pipeline script names, so they are not all genuine missing artifacts, but each is unresolvable from the package alone. 522 packages cite 1994 code/log artifacts that exist only in the producer archive and are not shipped in the public package, so a public reader cannot replay them from the package.
6. **Internal-card leakage.** Several public reports still carry the internal integrator card with internal labels and producer file lists (the Borel-Stokes cost-18 report is a concrete example; its listed reproduction files are not shipped). The public regex gate does not catch these labels.

## 5. Open items

- Three packages exceeded the 30 s per-package alarm and have no completed audit row: a cost-18 connected-odd completion report, a boundary audit of certified interval engines, and a public preflight snapshot.
- One package directory has no manifest file and was skipped as incomplete.
- Sandbox replay of one heavy exact-enumeration script and of the full 46-check `cert_constants.py` did not complete under heavy host load; the first 64 log lines of the latter match the producer log exactly up to a path string, and clean-room checks cover their numerical claims. These replays are listed `OPEN` rather than passed.

## 6. Bottom line

Hash integrity is clean (675 verified, 0 mismatches). Four load-bearing reports replay deterministically and three clean-room exact cores pass. One real public numeric erratum is established in the CE-1 truncation table, with corrected values given above. The main public-readiness defects are metadata gate failures, conflicting duplicate destinations, unshipped reproduction scripts and a few reports whose quantitative claims have no stored artifact.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
