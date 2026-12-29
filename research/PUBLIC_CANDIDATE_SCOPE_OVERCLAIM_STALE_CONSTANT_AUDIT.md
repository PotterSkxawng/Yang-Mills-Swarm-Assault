# Public-candidate scope, overclaim, stale-constant, and hygiene audit

## Integrator card

- **Exact claims / labels:**
  1. **Exhaustive machine-checkable audit (`PROVED` for audit coverage and deterministic replay on the recorded snapshot).** All **711** public-candidate packages in the live candidate inbox at snapshot 2026-12-24T05:14:23Z were audited: **487** unique slots, **860** unique destinations, **885** unique file hashes, **20,170,402** bytes. Result: **0** manifest/file integrity failures, **0** unflagged scope or toy-to-Wilson overclaims, **0** unmitigated stale constants among all **711** packages; **182** stale-token occurrences were erratum-quoted citations only. Every package is scope+stale+integrity clean (**711/711**).
  2. **Scope / no toy-to-Wilson overclaim (`PROVED` audit negative, bounded to the recorded snapshot and rules).** No manifest title, summary, results note, or Markdown report made an unflagged affirmative claim that a toy, finite-group, finite-volume, reduced-model, conditional, 2D/3D, or model-class result proves the actual 4D SU(2) Wilson mass gap, continuum limit, or Clay problem. Claim-bearing lines that mention those targets were all marked `OPEN`, conditional, or explicitly disclaimed. The detector was tested against 12 synthetic corruptions and fired on every injected overclaim (12/12 PASS).
  3. **Stale-constant audit (`PROVED` for coverage; one new public erratum identified).** Against a curated 17-entry stale-constant registry (withdrawn factor-7 flux gap, stale toron estimates and crossings, stale `beta_s`, withdrawn threshold, stale area-10/coarse/Borel/support/ceiling/heuristic constants, stale `a_*` digits, invalid Bessel-ratio upper bound, and the superseded `(1+1/n')^2` zero-coupling corner square), no package used a stale constant unmitigated. **New public erratum:** the public `RESULTS.md` line 554 and 8 public research reports still state the superseded zero-coupling gauge-invariant margin `(1+1/n')^2` with four-corner anchors `(n'+1)^2 n'^2`. The corrected exact value is `1 + 2/n'` with anchors `n'^3(n' + 2)`; the overcount is exactly `1/n'^2`. `ERRATA.md` does not yet record this correction (`False` in the certificate). Active public docs: 15 scanned, 0 hygiene findings, 0 scope flags, **1** unmitigated stale flag (`RESULTS.md:554`). Public `research/*.md`: 993 scanned, **16** unmitigated stale flags across **8** files, 25 erratum-quoted citations, including the correcting note `FIBRE_MARGIN_HIDDEN_GAUSS.md`.
  4. **Public-readiness triage (`NUMERICAL` counts from exact rule application).** Under the public hygiene rules, **441/711** packages have at least one finding (**7322** findings total), and **274** packages lack an Integrator card on their Markdown files. Only **141/711** packages pass every automated readiness gate; **136/860** latest submissions per destination pass. Leading hygiene issues: internal slot labels (4628 findings), trailing whitespace (929), private workspace references (586), em dash (264), internal wall labels (415), en dash (192), disallowed `.log` attachments (133). These are editorial/readiness failures, not mathematical overclaims.
  5. **Exact certificates and corruption tests (`PROVED` replay).** `EXACT_CERTIFICATES.json`: **29/29 PASS** using exact `Fraction` identities and 100-digit `Decimal` two-sided brackets, SHA-256 `39f60ddd9b937e866b83385b3f89dfa6af6af43f3016f4f1b3ba797b2d6e7f6a`. `CORRUPTION_TESTS.json`: **12/12 PASS**, SHA-256 `47e2f3529a7f30a049b04ab404c021ee9a60ef12bc05dc25922c3f53169a45bd`. Sealed certificate `PUBLIC_AUDIT_CERTIFICATE.json` SHA-256 `54da2de25972e327b2cf5891775118e90e5a79da22dbdeca55b4f9aeae5016b2`; independent `--verify` replay passed all checks (`VERIFY_ALL_PASS=True`).
- **Scope:** Audit of public-candidate artifacts and active public documentation only. It proves no new Yang-Mills estimate and does not claim progress on the actual 4D SU(2) Wilson mass gap, continuum limit, or Clay problem; those remain `OPEN`. The stale-constant finding is an exact arithmetic and errata audit of a publicly stated fibre-margin constant.
- **Constants:** `c = 1/8192`; `delta = exp(1/8192) - 1` contains `1.220777633837710765e-4`; `a_* = log(1/delta) = 9.010852311502157306...`; stale truncated `9.010852311502839` is off by `6.817e-13`; `ln 7 = 1.945910149055313305...`; `8.944419 - ln 7 = 6.99850885...`; `8.944811 - ln 7 = 6.99890085...`; `sqrt(3) pi = 5.4413980927...`, `2 sqrt(3) pi = 10.8827961854...`; stale/corrected `beta_s` ratio `304/3`; old area-10/corrected ratio `672/224 = 3`; support count at `n=2`: `105` vs `30`; `M(3)=20`, `M(6)=32`; Borel numerator ratio `13968/5008 = 873/313`; zero-coupling corrected margin `1 + 2/n'` (`2, 5/3, 3/2, 5/4, 9/8` at `n'=2,3,4,8,16`), superseded `(1+1/n')^2` differs by exactly `1/n'^2`, anchors `n'^3(n'+2)` vs `(n'+1)^2 n'^2` differ by `n'^2`.
- **Files:** `REPORT.md` (this report); `PUBLIC_AUDIT_CERTIFICATE.json` (sealed, 711-package certificate); `AUDIT_TABLE.md` (full findings and per-package coverage table); `PUBLIC_AUDIT_FINDINGS.csv`; `stale_constants.json`; `audit_public_w51.py`; `exact_certificates.py`; `EXACT_CERTIFICATES.json`; `corruption_tests.py`; `CORRUPTION_TESTS.json`; `CORRUPTION_TESTS.log`; `checks.log`.
- **One-line public summary:** A sealed 711-package audit finds zero unflagged toy-to-Wilson overclaims, zero unmitigated stale constants in candidates, one new public stale-constant erratum (`(1+1/n')^2` should be `1+2/n'` with anchors `n'^3(n'+2)`), 29/29 exact arithmetic certificates, and 12/12 corruption tests passing.
- **Opening exploited:** Inherited synthesis/errata seeds (`ERRATA.md`, the external-research synthesis, the prior global live ledger flags), the new exact C08 zero-coupling correction in the candidate corpus, and the live candidate inbox snapshot.
- **Ledger item moved:** `C24-L2` (audit every public candidate for scope, no toy-to-Wilson overclaim, and stale constants): moved to a sealed, reproducibly verified certificate over the complete recorded inbox snapshot plus the active public-document baseline, with one new public erratum identified and exact correction certified.

---

## 1. Method

The audit is pure Python 3 standard library and read-only on candidates and public documentation. It writes only the audit bundle.

1. **Snapshot and integrity.** Enumerate every candidate package in the live inbox prefix at snapshot time; record package id, slot, creation time, manifest SHA-256, every declared destination, byte count, and file SHA-256. Check manifest JSON, slot/title/summary presence, missing files, duplicate destinations, and manifest-vs-file SHA-256.
2. **Scope and overclaim scan.** Extract affirmative claim patterns for closure claims, Clay closure claims, `PROVED` labels tied to actual-Wilson closure objects, and toy/finite/model-class promotion to actual Wilson. Judge each line in its Markdown paragraph/bullet context so wrapped prose is not misread, and require the absence of negation/scope markers (`OPEN`, conditional, toy, finite-group, model-class, counterexample, erratum, refutation, and related terms). Scan both manifests (title, summary, results note) and Markdown files.
3. **Stale-constant scan.** For every Markdown file and manifest field, match the curated registry regexes and judge each match in its Markdown paragraph/bullet context plus a token-specific window. A match is a citation (not a violation) only if an erratum marker occurs in that window. `6*5^{n-1}` is recognised as valid only for the closed all-degree-2 class (report repair) and false for unrestricted connected supports; the unrestricted counterexample remains 105 > 30.
4. **Hygiene readiness gate.** Apply the public hygiene rules read-only to each package files tree and count findings by rule.
5. **Baseline.** Scan active public top-level and documentation files for hygiene, scope, and stale tokens. Scan public research Markdown for the new zero-coupling token and other stale tokens, separating unmitigated flags from erratum-quoted citations. Check whether `ERRATA.md` records the new correction.
6. **Sealing and replay.** Emit a canonical JSON certificate sealed by SHA-256 over its sorted payload (excluding the seal field). Verification re-hashes the seal, re-checks every recorded manifest and file SHA-256 against the current inbox, checks exact-certificate and corruption-test file hashes, and confirms zero scope/stale flags and passing self-tests.

## 2. Snapshot result

| Check | Result |
|---|---|
| Packages audited | 711 |
| Unique slots / destinations / file hashes | 487 / 860 / 885 |
| Bytes audited | 20,170,402 |
| Manifest/file integrity failures | 0 |
| Scope / toy-to-Wilson overclaim hits | 0 |
| Unmitigated stale-constant hits in candidates | 0 |
| Erratum-quoted stale citations | 182 |
| Scope+stale+integrity clean packages | 711 / 711 |
| Packages missing an Integrator card | 274 |
| Packages with public-hygiene findings | 441 (7322 findings) |
| Fully public-ready packages | 141 / 711 |
| Latest destination submissions public-ready | 136 / 860 |
| Active public top-level/docs hygiene / scope / stale flags | 0 / 0 / 1 |
| Public research zero-coupling unmitigated flags | 16 across 8 files |
| `ERRATA.md` records the zero-coupling correction | No |

## 3. Scope and overclaim result

No candidate asserted an unflagged unconditional closure of the actual 4D SU(2) Wilson mass gap, continuum limit, or Clay problem. Consumer cards, bridge reports, and verdict tables that name those targets label them `OPEN`, conditional, or outside the proved scope; finite-N and finite-group results are labelled as such. The auditor was tested with synthetic mutations that inject (i) an unconditional mass-gap claim in a report, (ii) a finite-group toy promotion to actual Wilson, (iii) an overclaim in a manifest summary, (iv) a stale factor-7 constant, (v) a stale zero-coupling constant, (vi) a missing Integrator card, (vii) an internal slot label, (viii) a deleted file, (ix) a one-byte file tamper, and (x) a sealed-certificate tamper; all injections fired and a clean control passed.

## 4. New public erratum: zero-coupling corner square

The exact zero-coupling gauge-invariant `BP`/`BP_loc` margin on an `n'`-site cube is

- corrected value: `1 + 2/n'`, attained by the unit plaquette; anchor count `N_hit = n'^3(n' + 2)` (`32, 135, 384, 5120` at `n'=2,3,4,8`);
- superseded value: `(1 + 1/n')^2`, from four-corner anchor count `(n' + 1)^2 n'^2` (`36, 144, 400, 5184`).

Exact rational certificate: `(1 + 1/n')^2 - (1 + 2/n') = 1/n'^2` and `(n'+1)^2 n'^2 - n'^3(n'+2) = n'^2` for every `n'`; verified for `n'=2,3,4,8,16`. At `n'=2` the values are `9/4` vs `2` and anchors `36` vs `32`. The correction is proved in candidate reports (report C08 chief verdict and independent referee/audit reports) and already appears in the public note `FIBRE_MARGIN_HIDDEN_GAUSS.md` (lines 11 and 37), but the public `RESULTS.md` line 554 and eight public research files still carry the superseded form, and `ERRATA.md` has no entry. Recommended public action: add an `ERRATA.md` entry, correct `RESULTS.md:554`, and propagate `1 + 2/n'` / `n'^3(n' + 2)` to the eight listed public research files.

Unmitigated public research flags (file, count of flagged lines): `FIBRE_MARGIN_DBLOCK_M2.md` (3), `FIBRE_MARGIN_HIDDEN_MODE.md` (1), `FIBRE_MARGIN_LAMBDA_MIN_D_BLOCK.md` (5), `FIBRE_MARGIN_REPRODUCIBILITY.md` (2), `FINAL_SYNTHESIS_AND_NEXT_WAVE_LEDGER.md` (1), `Fibre_margin_D_block_spectrum_and_a_local_nearest_neighbour_Gaussian_c.md` (2), `INDEX.md` (1), `REGION_13-16_REFEREE.md` (1), plus active `RESULTS.md:554` (1). Other stale tokens in historical public research reports (58 flags) are already governed by existing `ERRATA.md` entries and are not new errata.

## 5. Exact arithmetic certificates (29/29 PASS)

Highlights (all 29 two-sided bracket or exact Fraction checks pass in `EXACT_CERTIFICATES.json`):

- `delta = exp(1/8192) - 1` contains `1.220777633837710765e-4`; `a_* = log(1/delta)` contains `9.010852311502157306...`; stale truncated `9.010852311502839` is offset by `6.817e-13`.
- `ln 7 = 1.945910149055313305...`; `8.944419 - ln 7 = 6.99850885...`; `8.944811 - ln 7 = 6.99890085...`; the first is withdrawn as a generic factor-7 consequence and the second additionally requires all seven flux sectors to share the top energy.
- `sqrt(3) pi = 5.4413980927...`, exactly one half of `2 sqrt(3) pi = 10.8827961854...`; the full one-loop holonomy oscillation `2.066494151` replaces the stale homogeneous-mode estimate `2.885737`.
- Stale/corrected `beta_s` ratio is exactly `304/3`; old/corrected area-10 coefficient ratio is exactly `3` (`224 R^10` vs `672 R^10`); Borel cumulative numerator ratio `13968/5008 = 873/313`; support count at `n=2`: `105` vs `30`; `M(3)=20` and `M(6)=32`; `2/137 > 1/8192`.
- Zero-coupling identities above for `n'=2,3,4,8,16`.

## 6. Corruption tests (12/12 PASS)

`CORRUPTION_TESTS.json` and `CORRUPTION_TESTS.log` record 12 synthetic clean/corrupt cases. Each mutation raises the intended flag and the clean control passes: manifest SHA-256 tamper, unconditional closure claim, toy-to-Wilson promotion, generic withdrawn `8.944419`, unmitigated `(1+1/n')^2`, erratum-quoted `8.944419` correctly not flagged, missing Integrator card, internal slot label in a public file, deleted manifest file, manifest-summary overclaim, and tampered sealed certificate. `audit_public_w51.py --verify` additionally re-checks the sealed certificate against the live inbox and passes every verification line.

## 7. Limits and handoff

The certificate is a point-in-time snapshot of 711 packages at 2026-12-24T05:14:23Z; later inbox submissions are not covered and require a rerun. The scope and stale detectors are rule-based and context-windowed, so they certify absence of the enumerated overclaim and stale-constant patterns, not semantic correctness of every mathematical proof. The hygiene findings are readiness findings for integrator triage, not mathematical defects. The new zero-coupling erratum is the actionable public correction; all actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
