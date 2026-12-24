# Clean-Room Rerun Manifest and Independent Exact Checks for Product-Gaussian Coherence

**Scope:** exact finite arithmetic for the 4D straight-path product-Gaussian coherence testbed and companion product-law / weighted-coherence checks. Nothing here is an actual 4D SU(2) Wilson theorem; actual-Wilson all-`g`/all-order coherence, weighted coherence, seam/common-mode elimination, uniform fibre margin, and downstream mass-gap inputs remain open.

## 1. Result card

- **Replay PASS:** 17 pinned check programs (9 seed-testbed certification programs and 8 companion campaign certification programs) were copied byte-for-byte into isolated clean-room directories, SHA-256 verified, and rerun with `python3 -B` under a minimal environment. All 17 exit with code 0, empty stderr, and expected summaries/counts: **17/17 PASS, 18,333 reported PASS counts, 0 FAIL.**
- **Independent verifier PASS:** a separate pure-stdlib exact-rational implementation, written from definitions with no seed imports and no file reads, reports **77 PASS / 0 FAIL** and is byte-identical across two consecutive runs.
- **Static audit:** all replayed checks and the independent verifier import only the Python standard library and contain zero file-I/O or network calls. Python 3.9.6 (CPython) is the tested runtime; there are no third-party dependencies.
- **Log agreement:** 16 of 17 replays match their pinned expected logs after normalization limited to trailing spaces (one program), a trailing shell exit line (two programs), or a trailing annotation line (one stress log). The remaining certification program (770 PASS / 0 FAIL) prints multiple elapsed-time fields inside its section output, so its summary and PASS/FAIL count are matched rather than its raw log. No numerical or summary mismatch remains.
- **Boundary and erratum verdicts confirmed:** adjacent collinear saturation holds at `n'=3,4,6` and fails at `n'=2` with `R_coh=24/11=(3/11)n'^3`; the aligned-pair erratum sector at `n'=10`, masses `(2,1)`, gives `N_F=80000`, `D_F=75`, `N_F/D_F=3200/3 > 1000=n'^3` (ratio `16/15`), while the whole same-base class still satisfies the bound.
- **Companion audit note:** one companion replication note briefly carried a stale headline count `1419` while its captured log carried `1406`; by final pin its report, script, and log agree on **1505 PASS / 0 FAIL**, which the public manifest records.

## 2. Independently reproduced exact constants

- Hermite-Wick cross-cut Gram formula `<W_i,W_j> = alpha! (p_{A union B} 1[agree] - p_A p_B)` on all state pairs for masses `(1)`, `(1,1)`, `(1,2)`, `(2,2)`, `(1,1,1)`; explicit entries `+1/8`, `-1/8`, norms `1/4`, `3/16`, `-1/16`.
- Signed cube-anchor count per path and sign `n'^3` for `n'=1,2,3,4` (`1,8,27,64`; total `2n'^3`); multi-edge occurrence bounds `<=n'^3` at `n'=2,4`.
- Single-edge law `R_coh(He_m)/n'^3 = (2^m-2)/(2^m-1)` (`m=1..6` at `n'=2,4`; monotone `m=1..14`, limit `1`).
- Aligned transverse pair `1/11, 4/21, 9/34` at `n'=4,6,8`; `55/111` for masses `(2,2)` and `11/35` for `(1,2)` at `n'=4`; closed formula `2(1-2/n')^2/(3+10/n')`.
- Perpendicular pair `1/2, 99/140, 27/34` at `n'=2,4,6`.
- Collinear adjacent pair: exact saturation `R_coh=n'^3` at `n'=3,4,6` (including masses `(2,2),(1,2),(2,1)`), boundary `n'=2` gives `R_coh=24/11=(3/11)n'^3`.
- Three-star (`n'=4`, `m=(2,2,2)`) `R_coh/n'^3=196117/196944`; four-star (`n'=4`) `1044495/1049536` for masses `(1,1,1,1)` and `201294079/201342912` for `(2,2,2,2)`.
- Pair certificate minimum margins `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`; capacity grid `c(2^y/(c+x)+2^x/(c+y))>=2` for `c<=6, x,y<=7` with minimum slack `0` at `(1,1,1)`.
- Parity identities `A_even=(B_F+(-1)^|F|)/2`, `A_odd=(B_F-(-1)^|F|)/2`, alternating-subset identity `sum_{empty!=F subset I}(-1)^|F|=-1`, and exact monomial-Fourier vs Gram equality of numerator and denominator on 8 configurations.
- BOCV diagonal identity and hand cylinder-family checks, including tight duplicate equality `Var=M sum Var`; exact `k=2` signed-packing polytope enumeration gives 33 nonzero vertices plus origin (`34` total) and maximum excess `0`.

## 3. Manifest and exact dependency list

- **17 replay entries:** 9 seed-testbed checks and 8 companion checks; 20 unique pinned source files (22 file copies across entries) copied byte-for-byte with pre/post SHA-256 verification.
- **Runtime dependencies:** Python 3.9 standard library only: `collections`, `decimal`, `fractions`, `itertools`, `math`, `random`, `sys`, `time` (seeded `random.Random` only; `time` appears only in one printed timing field excluded from log equality). Local helper imports inside isolated copies: `product_coh`, `exact_coh`, `verify`, `sigpack`.
- **Pinned hashes:** all source-file and expected-log SHA-256 values are recorded in `PRODUCT_GAUSSIAN_COHERENCE_RERUN_MANIFEST.json`; the detailed public dependency note is `PRODUCT_GAUSSIAN_COHERENCE_RERUN_DEPENDENCIES.md`.
- **Independent verifier:** `PRODUCT_GAUSSIAN_COHERENCE_INDEPENDENT_CHECKS.py` imports only `fractions`, `itertools`, and `sys`; reads no files; uses no network; deterministic.
- **Excluded auxiliary artifacts:** one unseeded exploratory probe, one non-portable auxiliary C vertex scan, exploratory search scripts/logs, and two companion audit scripts that write a registry file or read seed reports from disk are excluded from standalone clean-room replay; their hashes are pinned in the internal lockfile and the relevant deterministic pieces are covered by the independent verifier.

## 4. Scope boundary and consumer consequence

- The sharp `C=1` coherence theorem and all companion product-law and weighted-coherence statements are exact results for their stated product/testbed classes; they are not actual 4D SU(2) Wilson theorems.
- The replay pins reproducible evidence for the finite-`n'`/anchor-count/sharpness-saturation/boundary ledger item and supplies a single dependency manifest for downstream consumers of the product-Gaussian coherence chain.
- Actual 4D SU(2) Wilson all-`g`/all-order `R_coh<=C n'^3`, weighted `(W)`, seam/common-mode elimination, uniform fibre margin `alpha_D`, M2/SDPI, mass gap, and existence remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
