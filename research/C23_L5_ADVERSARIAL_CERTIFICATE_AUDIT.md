# Exact adversarial certificate audit: threshold roots, finite-group separator table, weighted-coherence correction, and clean-room rerun claims

## Summary

An independent exact-arithmetic audit certifies the threshold-root brackets and 16-digit display rounding, reproduces all finite-group commuting-quadruple and conjugacy-orbit counts, confirms the weighted-coherence finite-size correction by full 4D anchor enumeration and a symbolic monotonicity proof, and verifies the hash, recount, determinism and drift claims of the clean-room rerun bundle. It identifies two additional reporting errors: a second arithmetic mistake in the public `Z_5` separator table row (`-15 log 5` printed as `-24.141575`, exact `-24.141569`) alongside the previously flagged `45 log 5` entry, and a misquoted verifier count in the rerun report (`138 PASS / 0 FAIL` quoted; actual shipped log and clean-room regeneration both emit `69 PASS / 0 FAIL`).

All results are finite exact algebra, interval certificates, finite-group enumeration, or read-only statement-fidelity checks. No actual four-dimensional SU(2) Wilson existence, continuum, mass-gap or Clay claim is proved or refuted.

## 1. Threshold certificates

For positive rational `x` define `Phi_c(x)=2 sum_{i=0}^3 2^{3-i} log(1+(exp(c_i x)-1)^2)` with `c=(8,16,32,64)` (`Phi_MAC`) and `c=(1,3,9,27)` (`Phi_*`). Exact rational enclosures for `exp` are obtained from a finite Taylor sum plus a rigorous geometric tail bound; comparing `P(x)=prod_i (1+(exp(c_i x)-1)^2)^{2^{3-i}}` against exact enclosures of `exp(1/137)` decides the sign of `Phi(x)-2/137` without floating-point trust.

- Both functions are below `2/137` at `x=1/8192`.
- `Phi_MAC` changes sign inside `(0.0009544, 0.0009545)`; tightened brackets `(0.000954427902, 0.000954427903)` and display `±0.5 ulp` enclosures certify the root `9.544279026589619e-4` is correctly rounded to 16 significant digits.
- `Phi_*` changes sign inside `(0.00271157, 0.00271158)`; tightened brackets `(0.002711571818, 0.002711571819)` and display `±0.5 ulp` enclosures certify `2.711571818314235e-3` is correctly rounded to 16 significant digits.
- Each `Phi` is strictly increasing on `x>0` (each summand has positive derivative), so each root is unique. The two symbols and roots are distinct.
- Corruption controls: changing the comparison target from `2/137` to `2/138`, or perturbing one coefficient (`64->65` or `27->28`), flips the certified sign at the tested bracket; zero-width and swapped exponential intervals are rejected.

## 2. Finite-group separator table

For the nine groups in the public table, exact enumeration of pairwise-commuting quadruples (`N_G`), simultaneous-conjugacy orbits, and maximum orbit size gives:

| G | N_G | classes | max class | exact `D=15 ln(N_G/|G|)` | table D | exact `max D_C` | table max `D_C` |
|---|---:|---:|---:|---|---|---|---|
| Z2 | 16 | 16 | 1 | 31.191623 | 31.191623 | -10.397208 | -10.397208 |
| Z3 | 81 | 81 | 1 | 49.437553 | 49.437553 | -16.479184 | -16.479184 |
| Z4 | 256 | 256 | 1 | 62.383246 | 62.383246 | -20.794415 | -20.794415 |
| **Z5** | 625 | 625 | 1 | **72.424706** | **72.412725 (erratum)** | **-24.141569** | **-24.141575 (new erratum)** |
| Z8 | 4096 | 4096 | 1 | 93.574869 | 93.574869 | -31.191623 | -31.191623 |
| Q8 | 736 | 376 | 2 | 67.826829 | 67.826829 | -20.794415 | -20.794415 |
| 2T | 5856 | 1416 | 6 | 82.457523 | 82.457523 | -20.794415 | -20.794415 |
| S3 | 126 | 56 | 3 | 45.667837 | 45.667837 | -10.397208 | -10.397208 |
| D8 | 736 | 376 | 2 | 67.826829 | 67.826829 | -20.794415 | -20.794415 |

The `Z_5` row of `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md` contains two arithmetic errors: `45 log 5 = 72.412725` should be `72.424706`, and `-15 log 5 = -24.141575` should be `-24.141569`. All other entries and all group axioms check exactly. Group-law corruption (a non-associative mutation or replacing D8 by an abelian order-8 law) is detected.

## 3. Weighted-coherence finite-size correction

Full four-dimensional anchor enumeration for the 7 positive-direction fine-link bases gives `N_touch = n'^2(n'+1)(n'+3)` (`60, 216, 560, 1200, 2268, 3920, 6336` for `n'=2..8`). The four loop corner vertices (equivalently all eight boundary lattice points, since the extra corner `(2,2)` contributes only `n'^2` exclusive anchors) give the stale count `n'^2(n'+2)^2` (`64, 225, 576, 1225, 2304, 3969, 6400`). In two dimensions the base union has `(n'+1)(n'+3)` anchors and the corner union `(n'+2)^2`, differing by exactly the single exclusive anchor `(2,2)`, scaled by `n'^2` free coordinates.

With exact fractions: corrected `L(4)=1/80`, `W(4)=3/224`, `W(6)=65/9072`; stale values are `7/576`, `5/384`, `65/9216`. `R_coh(4)=120/7` and limits `7/5, 5/16, 7/16` are unchanged. Writing `A(n)=7n^2+8`, `B(n)=n^2(n+1)(n+3)`, exact polynomial expansion gives
`A(n)B(n+2) - A(n+2)B(n) = 480 + 736n + 720n^2 + 512n^3 + 196n^4 + 28n^5 > 0` for all `n>=0`; hence `W(n)=A(n)/(16B(n))` is strictly decreasing for all `n>0` and its supremum over even `n>=4` is `W(4)=3/224` at `n=4`. Rate budget: `kappa<=3/(4n^2)` BASE and `5/(4n^2)` SITE under `L<=1`; the stale `3/(8n^2)` and `5/(8n^2)` are exactly half, corresponding to the testbed-only `L<=1/2` branch.

## 4. Clean-room rerun bundle audit

Independent audit of the rerun manifest, checksum list and result log verifies: 31 targets, 137 checksum entries covering 2,413,058 bytes, 108 staged-file hashes, 29 companion logs, PASS total 14,384 (5 targets without numeric pass counters), 30 two-run targets and one single-run target (`w38_392_audit`), 31/31 semantic tamper controls caught, 29/29 companion-log matches, all determinism flags true, 19 stdlib modules observed (including one lazy unused import), 13 local support modules, zero third-party packages, canonical `k210_cert.json` SHA-256 `e6fa24eb...06e`, and the shipped certificate hash `81f0931e...483` (2,015,990 bytes).

A fresh temp-directory regeneration of the earlier report certificate from only `certify.py` and `verify_certificates.py` under `python3 -E -s -B` reproduces SHA-256 `3d142811...de9` (2,015,984 bytes). The independent verifier reports `ALL CERTIFICATE CHECKS PASS (fails=0)` with exactly **69 PASS lines / 0 FAIL** (35 exact claims, 1 id-set check, 1 interval-node soundness check, 32 comparisons); the shipped verification log also has 69 PASS lines. The rerun report's quoted `138 PASS / 0 FAIL` is therefore a reporting error (138 = 2×69), not a mathematical discrepancy. Structural comparison of shipped vs regenerated certificates: 1,671 nodes in both, identical operations, identifiers, arguments and values, identical 35 exact claims, 32 comparisons and metadata; exactly 82 node `out` endpoints differ, and 15 derived interval summaries mirror those drifting nodes.

## 5. Statement-fidelity observations and scope caveats

At the audit snapshot the public repository still displays three code-level `native_decide` uses in the root core Lean file, three code-level `sorry` placeholders in two files, four living-document `x_crit` occurrences for the second threshold, bare imports `FluxSplit`/`PinnedCore`, and the stale `72.412725` table entry; the archive grew during the session (to 1,115 research Markdown files, 176 Lean files, 74 Lean module groups), so earlier snapshot counts are snapshot-scoped while these qualitative findings remain live. All integer identities in the root core are true; its `link_cube_count_12` theorem proves only the arithmetic identity `12=2*(2*3)`.

The proof-theoretic scope-ceiling statement is valid as a label-compositionality argument over explicitly encoded derivations, but it is conditional on complete derivation extraction and independent classification of native assertions; it should not be read as an automatic classifier of arbitrary prose. No toy-to-Wilson promotion was found in the checked claims, and all actual four-dimensional SU(2) Wilson targets remain open.

## 6. Reproducibility and files

The audit script is pure Python 3 standard library and deterministic in its core checks; live-repository observations are recorded separately and do not affect the exit status. Final result: 164 deterministic checks passed, 0 failed, 9 of 10 live observations satisfied (the one miss is the externally removed bundle directory; its hashes were verified in the first run before removal). Files: `certify_c23_l5.py`, `certify_c23_l5.log`, `certify_c23_l5_results.json`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
