# Certified E2 pack: distinct MAC thresholds, exact Krawtchouk PSD/Sturm/spectral closure, and live public-candidate errata gate

**Slot:** earlier report (Campaign C23, Computation/Certification 2 / E2) · **Snapshot:** 2026-12-24T03:25:28Z for the public gate; certificate generated 2026-12-24 · **Workdir:** `the working archive report/` only · **Labels:** `PROVED` (exact/certified finite computation), `ERRATUM`/`COUNTEREXAMPLE` (line-locked public contradiction), `OPEN` (actual 4D SU(2) Wilson).

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (certified dyadic interval computation, scale `2^-360`): strict sign brackets isolate the two distinct roots
     `x_crit(Phi_MAC) in (9544279026589619467/10^22, 9544279026589619468/10^22) = (9.544279026589619467e-4, 9.544279026589619468e-4)`
     and `x_star(Phi_star) in (2711571818314234894/10^21, 2711571818314234895/10^21) = (2.711571818314234894e-3, 2.711571818314234895e-3)`,
     separated by `~1.7571e-3`. `Phi_MAC(1/8192) in [2.30149097168501229600069...e-4 ± 3e-106]`, `Phi_star(1/8192) in [2.79425235232249479454890...e-5 ± 3e-106]`; cross-evaluations `Phi_star(x_crit_hi) ~ 1.740464e-3 << 2/137 ~ 1.459854e-2` and `Phi_MAC(x_star_lo) ~ 0.12670569 >> 2/137`. Both functions are strictly increasing on `x>0` (each summand derivative `2 a e^{a x}(e^{a x}-1)/(1+(e^{a x}-1)^2) > 0`), so each bracket contains its unique root. Certificate tests: **12/12 PASS** (`certificates.json`, independently re-derived by `verify_certpack.py`).
  2. `PROVED` (exact rational PSD/spectral/Sturm certificate, no floats): the explicit `16 x 16` symmetric Krawtchouk radial-convolution matrix `M[x][y] = N_{popcount(x xor y)}`, `N_h=(65,84,99,108,108)`, has exact charpoly `(x-1535)(x+91)^4(x+25)^6(x-5)^4(x+1)` (monic degree 16; `det(xI-M)` equals the factored polynomial at 17 distinct integer points, and stored coefficients), spectrum `1535^1, (-91)^4, (-25)^6, 5^4, (-1)^1`, weighted sum `trace = 1040 = 16 R_w(4)`, row sum `1535 = W_actual(4) > 1040`. The shifted matrix `M+91I` has an exact rational `L D L^T` factorization with `L` unit lower triangular, `D` nonnegative with **12 positive pivots and 4 zeros** (rank 12), proving `M+91I >= 0` and `lambda_min(M) = -91`. An exact rational Sturm chain for the squarefree polynomial `(x-1535)(x+91)(x+25)(x-5)(x+1)` gives sign variations `[5,4,3,2,1,0]` at `[-100,-50,-10,0,10,1600]` and root counts `[1,1,1,1,1]` (five simple real roots certified). Also `W_actual(n)-16 R_w(n) = 72 n^2 - 200 n + 143` (exact coefficient identity), discriminant `-1184 < 0`, quadratic Sturm root count `0`, hence strictly positive for all real `n`.
  3. `ERRATUM` / `COUNTEREXAMPLE` (certificate-backed public-candidate flags, line-locked at the public repository snapshot `ab0c27e6d95ebf39f33cb966817a93cebf4f6d39`, `2026-12-24T03:25:28Z`):
     - **`x_crit` identifier collision:** `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35` call `x_crit = 2.711571818e-3` (the `Phi_star` root), while the linked `research/MAC_REFEREE.md:39,63,267` defines `x_crit = 9.5442790266e-4` (the `Phi_MAC` root); `ERRATA.md:16` uses `x_crit* = 2.711571818e-3`. Claim 1 certifies these are two distinct roots `~1.757e-3` apart. Recommend using `x_crit*` (or `x_star`) for the `Phi_star` root and reserving `x_crit` for the `Phi_MAC` root.
     - **Stale external display constant:** `0.721948` appears **19 times in 16 public `research/*.md` files** (e.g., `research/GLOBAL_EXTERNAL_SURVEY.md:46`, `research/OPE_MARGIN_WARD_F3.md:163`, `research/UV_WING_BARRIERS.md:176`); the exact upper endpoint `30683688675093134693969/42501298345826806923264 = 0.721947090308265...` rounds to `0.721947`, not `0.721948`. Display erratum; patch to `0.721947` or cite the exact fraction.
     - **Live public lean count ambiguity / module map / index orphan:** `docs/FORMALIZATION.md:7`, `README.md` badge and table say `134` Lean source files (+52 module groups); snapshot has **135** `.lean` files (`134` under `YM/` + root `earlier report.lean`), so the claim matches YM-only while excluding the root core; `FORMALIZATION.md` module map lists 36 tokens for 57 actual entries (omits 23, duplicates an earlier working report, an earlier working report); `EXACT_SERIES16_AUDIT.md` is not linked from `research/INDEX.md` (823 non-index md files vs 822 index rows).
     - **Persisting earlier report F1-F8 defects (all OPEN at snapshot):** F1 `docs/FORMALIZATION.md:27` avoid-`sorry` claim vs 3 code `sorry`s (`YM/ChallengeV02/YMChallengeV02.lean:625`; `YM/report/Target.lean:57,75`); F2 module map above; F3 **126** broken `lean/YM/report/...` occurrences, 45 unique paths, 26 files; F4 lossy `/16` at `lean/YM/earlier report/Core.lean:359,681` (`K1star 2 0 = 1/8`) vs sharp `/4` value `1/2` (exact ratio 4); F5 bare imports `lean/YM/report/AxiomAudit.lean:1-2` (`FluxSplit`, `PinnedCore`); F6 workspace `TARGET.md:122` still "No Lean challenge exists yet"; F8 `lean/earlier report.lean:20,25,31` has 3 `native_decide` proofs (sha256 `6704c7bd...`; not mentioned in `ERRATA.md`; the underlying integer identities are exact true, verified in gate). Also missing historical seed path `campaigns/report/C23/DOSSIER.md` (Chief repair at `LEDGER.md:10` records this; path absent) and unfixed workspace-only earlier report strict-enclosure defect (`the working archive report/interval_cert.py:56,65`, padding in `verify_certificates.py`).
     - **Duplicate modules/declarations:** 0 identical-content `.lean` pairs, but **199 top-level declaration names occur in more than one file**; top helper clusters `rat_div_pos` (10 files), `rat_div_nonneg`/`rat_sq_nonneg` (9), `rat_div_le_iff`/`rat_le_div_iff` (8); highest-similarity pair `YM/report/LimitInstances.lean` vs `YM/report/Positive.lean` share 28 declarations (Jaccard 0.500); `YM/report/PinnedBox.lean` vs `YM/report/PinnedCore.lean` share 6 (0.333). Flagged for consolidation, not edited.
  4. `OPEN`: actual 4D SU(2) Wilson dynamics, the Clay problem, and all actual-Wilson statements remain `OPEN`; nothing here is an actual-Wilson proof.
- **Constants checked:** scale `2^360`; certificate tests 12/12; max bracket width `1472` units of `2^-360` (< `2^-348`); Kraw matrix `16x16`, `N_h=(65,84,99,108,108)`, spectrum `{1535:1,-91:4,-25:6,5:4,-1:1}`, trace `1040`, row sum `1535`, LDL zeros 4/positive 12, Sturm variations `[5,4,3,2,1,0]`; quadratic discriminant `-1184`; gate snapshot counts: 135 `.lean` (134 under `YM/`, 52 dirs, 41,757 lines, 1,739,788 bytes), 848 `.md`, 822 INDEX rows; 126 broken path occurrences; tokens `sorry=3`, `native_decide=3`, other banned tokens `0`; `x_crit` occurrences 18 in 6 files; `0.721948` occurrences 19 in 16 files; duplicate decl names 199.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`; `make_certpack.py` (sha256 `69dbae90...`), `certificates.json` (sha256 `127b2776be70e44a6e8efa42d32ff930fa1bb2ddf55d3a65fe2ea0ee710e3d29`, 15,826 bytes), `make.log`; `verify_certpack.py` (sha256 `d81073ed...`), `verify.log`; `public_errata_gate.py` (sha256 `94b4331a...`), `errata_report.json` (sha256 `65542701...`), `errata.log`.
- **One-line public summary:** An independently verified exact certificate pack separates the two MAC thresholds and certifies the 16-vertex Krawtchouk seam operator's spectrum, PSD shift, Sturm roots, trace and quadratic positivity, while a corruption-tested errata gate line-locks stale public identifiers/constants, broken paths, policy contradictions, and duplicate Lean helper clusters.
- **Opening exploited:** earlier report's exact `Phi_MAC`/`Phi_*` root distinction and Krawtchouk spectrum/trace, earlier report's `certlib.theta3_iv(1e-7)` soundness counterexample, earlier report F1-F8 / earlier report & earlier report public errata snapshots, and earlier report's confirmation of the earlier report enclosure defect. Opening: no independently verifiable E2 machine-checkable certificate pack with corruption-tested public errata gate existed for these finite-algebra and public-candidate claims.
- **Ledger item moved:** **C23-L6** direct (certificate-backed errata/identifier/duplicate/broken-path verdict and fresh snapshot; Chief ledger already notes `earlier report (E2; claimed L6)` and owner conflict repaired, now 0 conflicts); supports **C23-L2** (independent exact rational PSD/Sturm/Krawtchouk certificate core, complementing the Lean gates) and **C23-L1** (certified `Phi` roots/constants). Actual-Wilson targets unchanged (`OPEN`).

## Opening -> result -> ledger status change

1. **Opening.** earlier report certifies `Phi_MAC` vs `Phi_*` roots and a Krawtchouk spectrum but relies on its own `certlib.py`; earlier report gives a literal counterexample to `certlib.theta3_iv(1e-7)`; earlier report/earlier report/earlier report exposed live public errata but are static-leaning and snapshot-dependent; earlier report's interval engine has a known strict-enclosure defect. There was no E2 certificate pack with an independently written verifier and tamper controls covering both the exact finite-algebra core and the live public-candidate errata surface.
2. **Result.** Built `make_certpack.py` + `verify_certpack.py` (independent 2^-430 grid verifier, no imports from generator) and `public_errata_gate.py`: certificate verifier PASS, 12/12 interval tests, exact `M+91I = L D L^T`, charpoly/determinant checks at 17 points, Sturm root isolation, quadratic positivity, and 22/22 rejected tamper mutations; public gate 9/9 tamper controls PASS with fresh git/sha256 snapshot and full line-locked errata/duplicate-module/path/token report.
3. **Ledger status change.** C23-L6: adds a machine-checkable, corruption-tested E2 certificate pack and fresh line-locked errata verdict (still `ADVANCED`, integrator fixes pending; the public repository untouched). C23-L2: adds an independently verified exact PSD/Sturm/spectral rational certificate for the Krawtchouk seam core (complements, does not replace, Lean kernel gates). C23-L1: adds certified 19-digit root brackets and cross-separation checks for `Phi_MAC`/`Phi_*`. No actual 4D SU(2) Wilson claim is made or changed.

## 1. Certificate design and soundness (`PROVED`)

### 1.1 Outward dyadic interval engine

`make_certpack.py` represents an interval by integer endpoints `(lo, hi)` scaled by `S = 2^360`. Addition is exact; multiplication computes the four endpoint products and takes `floor(min/S)` / `ceil(max/S)`; unary negation is written explicitly as `(-hi, -lo)` (no context-sensitive unary minus, avoiding the earlier report defect class); division by positive intervals and integer division round outward; squaring uses monotonicity on nonnegative intervals. All endpoints in `certificates.json` are integers divided by `2^360`.

`exp(x)` for rational `x >= 0`: partial sums of `sum x^k/k!` with interval-rounded terms plus the geometric tail bound `term_{K+1}/(1 - x/(K+2))`, stopping when the tail is at most 16 grid units (`16 * 2^-360`). `log(1+w)` for `w >= 0`: writes `z = w/(2+w)` and `log(1+w) = 2 sum_{j>=0} z^{2j+1}/(2j+1)` with nonnegative terms and tail `2 z^{2J+1}/((2J+1)(1-z^2))`. Both specializations are monotone in their scalar arguments, so interval composition is inclusion-preserving. `Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(2^{3+i} x)-1)^2)` and `Phi_* (x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(3^i x)-1)^2)` are evaluated term-by-term. Bracket widths are at most 1472 grid units (`< 2^-348`).

`verify_certpack.py` implements a separate outward interval engine at the finer scale `2^-430` (independent code, no imports from `make_certpack.py`) and checks every stored bracket `[lo_c, hi_c]` against a rigorous exact enclosure `[L, H]` (`lo_c <= L` and `H <= hi_c`), verifies every `< 2/137` / `> 2/137` relation from the exact rational target, and confirms the bracket endpoints match the sign-change tests. It never trusts the `passed` flags.

### 1.2 Certified root table (all 12 tests PASS)

| Test | `x` | Relation to `2/137` | Certified value / bracket (display) |
|---|---|---|---|
| `Phi_MAC_at_c` | `1/8192` | value | `2.301490971685012296000696...e-4` |
| `Phi_star_at_c` | `1/8192` | value | `2.794252352322494794548908...e-5` |
| `x_crit_lo` (`Phi_MAC`) | `9544279026589619467/10^22` | `<` | `0.01459854014598540145936...` |
| `x_crit_hi` (`Phi_MAC`) | `9544279026589619468/10^22` | `>` | `0.01459854014598540146248...` |
| `x_star_lo` (`Phi_star`) | `2711571818314234894/10^21` | `<` | `0.01459854014598540145808...` |
| `x_star_hi` (`Phi_star`) | `2711571818314234895/10^21` | `>` | `0.01459854014598540146916...` |
| `Phi_star_at_xcrit_hi` | `x_crit_hi` | `<` | `~1.7404642876208597e-3` |
| `Phi_MAC_at_xstar_lo` | `x_star_lo` | `>` | `~0.1267056946865669` |
| coarse `Phi_MAC` | `9544/10^7`, `9545/10^7` | `<`, `>` | brackets match |
| coarse `Phi_star` | `271157/10^8`, `271158/10^8` | `<`, `>` | brackets match |

Together with strict monotonicity, the four sign tests certify unique simple roots in the two disjoint 19-digit brackets. The cross tests refute any identification of `x_crit(Phi_MAC)` with `x_star(Phi_star)`.

### 1.3 Exact Krawtchouk PSD / spectral / Sturm certificate

- **Matrix.** Vertices `v in (Z/2)^4` (integers `0..15`), `M[x][y] = N_{popcount(x xor y)}` with `N_h = (65,84,99,108,108)`. Reconstruction in the verifier checks every entry, symmetry, row sum `1535`, diagonal/trace `1040 = 16*(4*4^3-18*4^2+28*4-15) = 16*65`.
- **Characteristic polynomial / spectrum.** `det(xI - M)` is recomputed by exact Fraction Gaussian elimination at the 17 points `x = -5,-4,...,11` and compared with the factor product `(x-1535)(x+91)^4(x+25)^6(x-5)^4(x+1)` and with the stored integer coefficients (all 17 match). Multiplicities `(1,4,6,4,1)` sum to 16, weighted sum `1535-364-150+20-1 = 1040`; independent evaluation agrees with the Krawtchouk formula `lambda_r = sum_h N_h K_r(h)`.
- **PSD certificate.** `M + 91 I` equals `L D L^T` exactly with unit lower-triangular rational `L` and diagonal `D = [156, 1440/13, 13547/160, 233073/2852, 1578430/25897, 905706846/14995085, 58327533/1016506, 2495097/43642, 3808/93, 95656/3213, 262592/9783, 0, 7920/373, 0, 0, 0]`. Twelve positive pivots and four zero pivots; exact reconstruction is checked entrywise. Since `z^T(M+91I)z = sum D_i (L^T z)_i^2 >= 0` for all real `z`, `M+91I` is positive semidefinite, so every eigenvalue of `M` is `>= -91`; the charpoly shows `-91` has multiplicity exactly 4 and `-91` is the minimum eigenvalue.
- **Sturm certificate.** `q(x) = (x-1535)(x+91)(x+25)(x-5)(x+1)`. The verifier rebuilds the exact rational Sturm remainder chain from `q`, confirms the stored chain, and evaluates sign variations at `[-100,-50,-10,0,10,1600]`: `[5,4,3,2,1,0]`, giving one distinct real root in each interval and five total (= degree `q`); `q` vanishes at each claimed root. Therefore all five eigenvalues are simple roots of the squarefree part with exact multiplicities from the charpoly.
- **Seam quadratic.** `W_actual(n)=64n^3-216n^2+248n-97`, `R_w(n)=4n^3-18n^2+28n-15`; coefficient arithmetic gives `W_actual - 16 R_w = 72n^2 - 200n + 143`, values `(47,1535,7439,20831)` at `n=2,4,6,8`, `W_actual(4)=1535 > 1040=16R_w(4)`, discriminant `(-200)^2 - 4*72*143 = -1184 < 0`, and a Sturm root count of `0`; hence the difference is strictly positive for all real `n`.
- **Relation to public claims.** These are the exact finite-algebra identities underlying the seam/Krawtchouk core cited in earlier report §2.3 and earlier report §3; the lossy `/16` public `K1star` value at `(2,0)` is `1/8` versus the sharp `/4` value `1/2` (exact ratio 4), matching earlier report F4.

## 2. Live public-candidate errata gate (`ERRATUM` / `COUNTEREXAMPLE` flags)

Snapshot (git HEAD `ab0c27e6d95ebf39f33cb966817a93cebf4f6d39`, last commit `2026-12-24T08:55:24+05:30`, clean working tree; `lean`+`md` manifest digest `f402fc0b...`; key file sha256s in `errata_report.json`). Public-repo was read-only; no file was edited.

### 2.1 Counts and module map

| Claim | Claimed | Actual at snapshot | Verdict |
|---|---:|---:|---|
| README research badge / table | 822 | 822 INDEX rows | PASS |
| README Lean badge / table count | 134 | 135 total `.lean` = 134 under `YM/` + 1 root | `STALE_TOTAL_MATCHES_YM_ONLY` (count matches YM-only, excludes root `earlier report.lean`) |
| `docs/FORMALIZATION.md:7` Lean count | 134 | 135 total | same caveat |
| README/FORMALIZATION module groups | 52 | 52 `YM/` dirs | PASS |
| README documentation graph | 848 | 848 `.md` files | PASS |

`docs/FORMALIZATION.md` module map contains 36 tokens versus 57 actual entries (`52` `YM/` dirs + `3` root `.lean` + `2` `YM/` root files): **23 omitted** (`C09CORE, report, report, W37Cavalry.lean, report, W37R430, earlier report, W38C16, W38C18, W38E100, earlier report, earlier report.lean, earlier report, earlier report, earlier report.lean, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report`), **2 duplicated tokens** (an earlier working report, an earlier working report). One research report `EXACT_SERIES16_AUDIT.md` is not linked from `research/INDEX.md` (823 non-index md files vs 822 index rows; no dead INDEX links).

### 2.2 F1-F8, paths, tokens, imports

- **F1 OPEN:** `docs/FORMALIZATION.md:27` says sources avoid `sorry`/custom `axiom`/`native_decide`, yet code-level scan finds `sorry=3` at `YM/ChallengeV02/YMChallengeV02.lean:625` and `YM/report/Target.lean:57,75`, and `native_decide=3` at root `earlier report.lean:20,25,31`; all other banned-token counts (`admit`, declaration `axiom`, `opaque`, `unsafe`, `implemented_by`, `extern`) are 0.
- **F2 OPEN:** map omissions/duplicates above.
- **F3 OPEN:** 126 broken `lean/YM/report/...` occurrences, 45 unique paths, 26 files (e.g., `lean/YM/report/PinnedCore.lean:8` -> `lean/YM/report/PinnedBox.lean`; `research/C02_CONSUMER_BRIDGE.md:92` -> `lean/YM/report/PrincipalLimit.lean`).
- **F4 OPEN:** `lean/YM/earlier report/Core.lean:359` `def K1star ... / (16 * (1 + a))`; `:681` `example_K1star : K1star 2 0 = 1 / 8`; sharp `/4` gives `1/2` (certified exact ratio 4).
- **F5 OPEN:** `lean/YM/report/AxiomAudit.lean:1-2` bare imports `FluxSplit`, `PinnedCore` are the only unresolved non-Mathlib local imports.
- **F6 OPEN:** workspace `TARGET.md:122` still says "No Lean challenge exists yet."
- **F7 OPEN (count drift):** current docs claim `134` while total `.lean` is `135` (YM-only interpretation matches); counts move with each archive commit, so re-running the gate is required for a fresh snapshot.
- **F8 OPEN:** root `lean/earlier report.lean` (sha256 `6704c7bddbd3dda1b7f80a6b1f75fe7bd1c4b97206b76c81ea0f42df153962a0`) has `native_decide` at lines `20,25,31`; `ERRATA.md` has no `earlier report`/`native_decide` entry; the three statements' exact integer arithmetic is true in the gate (`tripled_B`, `cubeFamily 4/5/6/7` all true). Treat as policy violation/quarantine item until replaced by `decide`/explicit proof, not as a false theorem.

### 2.3 Certificate-backed stale constants / errata / duplicates

- **`x_crit` collision:** 18 `x_crit` occurrences in `README.md`, `STATUS.md`, `RESULTS.md`, `ERRATA.md`, `docs/GLOSSARY.md`, `research/MAC_REFEREE.md` split into the two distinct root identities certified in §1.2 (`Phi_star` `2.711571818e-3` vs `Phi_MAC` `9.5442790266e-4`). Recommended public wording: use `x_crit*` / `x_star` for `2.711571818e-3` (matching `ERRATA.md:16`) and `x_crit` only for the `Phi_MAC` root `9.544279e-4` (`MAC_REFEREE.md:39,267`).
- **Yi Yu endpoint display:** exact upper fraction `30683688675093134693969/42501298345826806923264 = 0.721947090308265...`; 19 occurrences of `0.721948` in 16 public `research/*.md` files (e.g., `research/GLOBAL_EXTERNAL_SURVEY.md:46`, `research/H2_WITHOUT_UNIFORM_BL_LOWD_SEPARATORS.md:266`, `research/LOWD_BL_H2_SEPARATORS.md:274`, `research/OPENING23_H2_BL_SCOUT.md:67`, `research/OPE_MARGIN_WARD_F3.md:163`, `research/R8_FIXED_MARGIN.md:316`, `research/R8_FIXED_MARGIN_CROSS_LEAKAGE.md:87`, `research/R9_EXACT_GRAM_MARGIN.md:222`, full list in `errata_report.json`). Conclusion unaffected; display erratum only.
- **Duplicate modules/declarations:** identical-file hash groups `0`; 199 top-level declaration names shared across files; clusters `rat_div_pos` (10 files: `report/BlockAlgebra`, `report/SDPIGram`, `report/FluxSplit`, ...), `rat_div_nonneg` (9), `rat_sq_nonneg` (9), `rat_div_le_iff`/`rat_le_div_iff` (8), `Nontrivial`/`mass_gap_of_nontrivial` (5); highest-similarity file pairs `report/LimitInstances.lean` ↔ `report/Positive.lean` (28 shared, Jaccard 0.500), `report/PinnedBox.lean` ↔ `report/PinnedCore.lean` (6 shared, 0.333), `report/BlockAlgebra.lean` ↔ `report/Test.lean` (4 shared, 0.308). Recommend consolidating helper lemmas into a shared module rather than copying them into 8-10 files.
- **Broken seed path:** `campaigns/report/C23/DOSSIER.md` remains absent (Chief repair at `campaigns/report/C23/LEDGER.md:10` records it and removes it from active seed citations; 2 textual references remain in the ledger file).
- **Workspace-only inherited defect:** earlier report `the working archive report/interval_cert.py:56,65` still contains context-sensitive unary-minus code and `verify_certificates.py` the `tol = F(1, 10**30)` padding; unchanged by this lane and flagged for C23-L7/Chief. Our certificate engine writes endpoint negation explicitly and its corruption tests reject bracket-swap/tightening mutations.
- **Ledger owner conflict:** at launch LEDGER rows C23-L5..L8 conflicted with `LANES.md`; the Chief-repaired ledger (lines 8-10, 16-23) now matches `LANES.md`, and the gate reports 0 conflicts at snapshot. `earlier report` is recorded as `E2; claimed L6` (`LANES.md` target C23-L2; this report serves both as stated in the Integrator card).

## 3. Corruption / tamper controls

- **Certificate verifier (`verify.log`):** pristine certificate PASS with 0 errors. **22/22 single-field mutations rejected**: Phi bracket swap/transplant/relation flip/tighten-by-1e6-units/root-bracket shift; Kraw matrix diagonal/off-diagonal/kernel entry changes; eigenvalue and multiplicity mutations; charpoly coefficient and trace mutations; LDL negative pivot and L-entry mutations; Sturm variation/polynomial/root-count mutations; quadratic discriminant mutation; lossy-`/16` constant mutation; missing eigenvalue; separation/pass flag mutations. The verifier does not import generator code and recomputes det(xI-M) at 17 points from the matrix, exact LDL reconstruction, and exact Sturm chains.
- **Gate tamper controls (`errata.log`):** **9/9 PASS** - off-by-one count drift rejected, module-map omission detected, broken-path predicate distinguishes missing vs existing, comment/string-aware token scanner catches code `sorry` while ignoring comments/strings, fake import flagged, `x_crit` kinds separated, Yi Yu exact fraction rounds to `0.721947`, duplicate-declaration detector finds shared names, clean Lean snippet has zero banned tokens.

## 4. Reproducibility

From workspace root `[redacted]/yang-mills`:

```sh
python3 the working archive report/make_certpack.py          # writes certificates.json (sha256 127b2776..., 15,826 bytes)
python3 the working archive report/verify_certpack.py        # PASS; 22/22 corruption controls rejected (verify.log)
python3 the working archive report/public_errata_gate.py     # 9/9 controls PASS; writes errata_report.json, errata.log
```

All scripts are pure Python 3 stdlib, deterministic except for wall-clock `generated_utc`/`snapshot_utc`; the gate pins the the public repository git HEAD and key-file hashes so drift is explicit.

## 5. Limitations and scope statement

The certificate results are exact finite-algebra and certified-computation theorems; they do not address 4D SU(2) Wilson dynamics, the mass gap, or any Clay Millennium statement, all of which remain `OPEN`. The public gate is a snapshot-dependent static audit (counts move with archive commits); rerun it for a fresh snapshot. No Lean kernel compilation was run in this lane; the Krawtchouk/quadratic/`Phi` certificates are independent of the Lean kernel gate lanes and complement them. No `the public repository` or other sibling slot files were modified; proposed fixes are for the integrator/Chief to apply.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
