# Clean-Room Rerun Manifest and Independent Exact Checks for Weighted Coherence

**Scope:** exact finite arithmetic for the 4D straight-path product-Gaussian and symmetric product-law coherence/weighted-coherence testbeds, exact finite-alphabet certificates, exact seam/transport algebra, and the exact leading-order small-coupling cross-`A` arithmetic for one actual-Wilson coarse-plaquette trial. Nothing here is an all-order actual 4D SU(2) Wilson theorem; actual-Wilson all-`g`/all-order coherence, weighted coherence, seam/common-mode elimination, uniform fibre margin, and downstream mass-gap inputs remain open.

## 1. Result card

- **Clean-room replay PASS:** **23 pinned certification programs** were copied byte-for-byte into isolated clean-room directories, SHA-256 verified, and rerun with `python3 -B` under a minimal environment. All 23 exit with code 0, empty stderr, and expected summaries/counts: **23/23 PASS, 61,074 reported PASS assertions, 0 FAIL.** The programs cover eight seed product-Gaussian certificates, seven weighted/product-law/seam/bridge certificates, and eight follow-up certificates (weighted product-law theorem, leading-order Wilson cross-`A`, raw fine-alphabet weighted engine, PSD/Sturm certificates, transport/seam audit, independent referee replication, and consumer-DAG algebra).
- **Independent exact verifiers PASS:** two separate pure-stdlib exact-`Fraction` implementations, written from definitions with no seed imports and no file reads, report **69 PASS / 0 FAIL** (full-Gram weighted engine, star/4-star/star8 laws, Lemma L witness, collinear boundary, cross-`A` Gram, Wilson `V_2`, seams, dense-RP common-mode model, product-law model table and bounds, leading-order Wilson cross-`A` arithmetic, raw finite-alphabet boundary, transport constants) and **77 PASS / 0 FAIL** (Hermite-Wick Gram derivation, anchor counts, exact coherence values, fibre decomposition, pair certificate, parity/monomial Fourier identities, BOCV identity, signed-packing polytope). Both are byte-identical across two consecutive runs.
- **Static and corruption audit:** every copied source and both independent verifiers import only the Python standard library and contain zero file-I/O or network calls. **9/9 negative controls** were detected (failing assertion, silent wrong count, silent failure count, timeout, stderr, stale-log mismatch, good fixture, mutated fixture). The adjudication script dynamically imports two copied local modules; both are pinned by SHA-256 in its clean room.
- **Stale-log finding:** one saved adjudication log is stale at `TOTAL PASS=49 FAIL=0`; the pinned current script adds five repaired-chain star-8 checks and emits **`TOTAL PASS=54 FAIL=0`**, reproduced identically on repeat and in two independent captures. No mathematical claim changes; citations should use 54 or note the stale saved log.
- **Log normalization:** four scripts print elapsed time fields that are excluded from log equality; one seed script differs from its saved log only by trailing spaces. No numerical or summary mismatch remains.

## 2. Independently reproduced exact constants

- Coherence: `R_coh<=n'^3` in the product-Gaussian testbed, sharp `C=1`; collinear `n'=2` boundary `R_coh=24/11=(3/11)n'^3`, `L=11/60`, `W=1/10`; `n'=3,4,6` saturation `R_coh=n'^3`; single-edge law `(2^m-2)/(2^m-1)`.
- Weighted constant: `K_W^*=2` (supremum, not attained); repaired chain `L<=2/(n'+3)` and `W<=2n'/(n'+3)<2`; star-8 `L=2/(n'+8)`, `W=2n'/(n'+8)` giving `2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`; Lemma L counterexample at `n'=10` (`L=1/9>1/10`).
- Four-star full-Gram correction: `R_coh=1044495/16399`, `W=1044495/1572608` at `n'=4` (table at `n'=4,6,8`: `1044495/16399`, `3976709/18437`, `67076111/131087`); stale diagonal-only value `1048591/1572608`; cross term `-n'^3/4`.
- Cross-`A` Gram: explicit entries `+1/8`, `-1/16`, norms `1/4`, `3/16`, `-1/16`; product-law Gram `p_{A union B}1[agree]-p_Ap_B`.
- Wilson `V_2`: `R^(2)/n'^3=1-(n'-1)/(n'(2n'-1)) -> 1^-` (forces `C>=1`); `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]<1/64 -> 1/64`.
- Seams and common mode: SITE `T=64n'^3-216n'^2+248n'-97`, BASE `D=96n'^3-312n'^2+344n'-129`, `D-T=32(n'-1)^3`; gap `T-16R_w=72n'^2-200n'+143` with exact minimum `37/9`; dense-RP `R_coh=3N(N-V)/(3N-V)`, `720/47` at `N=16,V=1`.
- Product-law follow-up: sharp `K_W=8mu(1-mu)`; exact top-eigenvalue witnesses `fair2_sum` `mu=1/2`, `bias23_or` `mu=1/4`, `bias23_xor` `mu=1/10`; model constants `2, 3/2, 18/25, 112/81, 32/25`; bound ordering `star < upper < K_W <= 2` for all listed models; asymmetric coarse-map witness `R_coh/n'^3=2`, `R_w=4n'/[5(5n'+4)] -> 4/25`.
- Leading-order actual-Wilson cross-`A` arithmetic (one coarse-plaquette trial, leading order only): individual disjoint-cut entry `1/16`; aggregate `n'^4/16` (`16,81` at `n'=4,6`); single-edge aggregate norm `n'^2(n'^2+2)/16` (`18, 171/2`); `5n'^2` nonzero anchors (`80,180`); aggregate correlation `n'^2/(n'^2+2)` (`8/9, 18/19`); old A-seam orthogonality fails at `O(beta_W^2)` for that trial.
- Raw finite-alphabet star-8 boundary at `n'=2`: `N=8372479/16777216`, `D=1048831/16777216`, `B=20479/65536`, `R_coh=8372479/1048831`, `L=1048831/5242624`, `R_w=8372479/20970496`.
- Transport constants: testbed `K_1=1/2` and `K_1^(2)=1/2`, weighted `kappa<=2/n'^2=1/(2n_{j-1}^2)`, tight linear coefficient `alpha_D K/8=1/4`; exact-closure linear price `K_0+rK_1` at `a=0` equals `alpha_D C(1/2+1/(2m))`.

## 3. Manifest and exact dependency list

- **Replay entries:** 23 pinned programs; every run-input file, seed log, provenance document, excluded auxiliary file, verifier and harness file is SHA-256 pinned in the internal lockfile; the public manifest (`COHERENCE_CLEANROOM_RERUN_MANIFEST.json`) records the neutral entry labels, source-file hashes, commands, exit codes, counts, repeat flags and statuses, and the companion note `COHERENCE_CLEANROOM_RERUN_DEPENDENCIES.md` records the exact runtime dependency list.
- **Runtime dependencies:** Python 3.9.6 (CPython) standard library only: `collections`, `decimal`, `fractions`, `importlib`, `itertools`, `math`, `random`, `sys`, `time`; local helper imports inside isolated copies: `product_coh`, `exact_coh`, `weighted_engine`, `sigpack`, plus the two copied modules dynamically imported by the adjudicator. No third-party packages, no external binaries, no network.
- **Independent verifiers:** the weighted-coherence verifier (69 checks) and the seed-testbed verifier (77 checks); imports only the Python standard library; read no files; use no network; deterministic.
- **Excluded auxiliary artifacts:** exploratory unseeded probes, an auxiliary non-portable C vertex scan, a redundant star-8 certifier, an incomplete failing inherited script, a heavy 155 s/250,201-assertion testbed sweep (its primary constants are covered by smaller pinned programs and the independent verifier), a script that writes a registry JSON, a repository-document source audit, a live sibling referee still being written at freeze, and an interrupted prior harness. Each available excluded file is hashed in the internal lockfile with its reason recorded.

## 4. Scope boundary and consumer consequence

- All positive results above are exact finite computations or exact algebra for their stated product-Gaussian/product-law testbeds, finite models, or the leading-order Wilson coarse-plaquette arithmetic; none is an all-order actual-Wilson theorem.
- The package pins reproducible evidence for the finite-`n'`/boundary/weighted-constant ledger item and supplies one trustworthy dependency manifest for downstream consumers of the coherence/weighted-coherence chain.
- Actual 4D SU(2) Wilson all-`g`/all-order `R_coh<=C n'^3`, weighted `(W)`, seam/common-mode elimination, uniform fibre margin `alpha_D`, M2/SDPI, mass gap, and existence remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
