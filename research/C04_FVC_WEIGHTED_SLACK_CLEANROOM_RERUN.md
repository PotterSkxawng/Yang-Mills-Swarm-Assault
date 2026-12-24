# Integrator card

- **Exact claims and labels:** independent clean-room rerun package for the Campaign C04 flux/twist finite-\(N\) computation chain, with new primary certification of the four-torus FVC weighted slack allocation (C04-L6). **Clean-room 56/56 checks PASS** (`PROVED` finite-\(N\) algebra / certified exact rational LP certificates and certified `Fraction` Taylor intervals). **Five pinned seed computations rerun byte-for-byte identically** (50 + 49 + 43 + 32 + 63 = 237 seed checks, with exact generated-file pins for the identifiability witness catalogue); combined 293 checks. **Harness 35/35 checks PASS**, including four negative/corruption controls. All actual 4D SU(2) Wilson values, gaps, twisted ratios at the principal box, \((P_{\rm sec})/(B_{\rm tun})\), continuum limits and mass gap remain `OPEN`.
- **Scope:** finite-\(N\) centre-graded algebra over \(\mathbb Z_2^3\): Walsh dictionary, exact twist-subset primal/dual LPs, cubic/tetragonal shape orbit tables, exhaustive 47,089-profile weighted-budget optimisation, certified roots, neutral-purity rank-\(r\) Cauchy-Schwarz consequence, positive-kernel sharpness witnesses, and reproducibility of the pinned seed scripts. Positive-sector kernels/witnesses are finite-\(N\) center-graded objects, not 4D SU(2) Wilson transfer matrices; no actual-Wilson theorem or value is claimed.
- **Constants:** \(c=1/8192\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(D_*=2/137\); \(c_0=1-e^{-1/2055}=4.864996255274679\times10^{-4}\); \(\eta_*=e^{1/2055}-1=4.867364226148006\times10^{-4}\); uniform roots \(\delta_3=(2/3)c_0=3.243330836849786\times10^{-4}\), \(\delta_4=c_0=4.864996255274679\times10^{-4}\), \(\delta_7=(8/7)c_0=5.559995720313919\times10^{-4}\); mixed roots \(\delta(3/2,1,1,3/2)=3.742272478511060\times10^{-4}\), best per-torus orbit-union-minimal profile \(\delta(5/4,1,1,5/4)=4.230419849210371\times10^{-4}\), fixed-total-budget-14 profile \(\delta(1,1,3/2,3/2)=4.422688284023717\times10^{-4}\), \(\delta(7/8,7/8,7/8,1)=5.507541260351218\times10^{-4}\); naive per-torus allocation violation ratio \(7.021084353306\); rank-1 neutral-purity allowance at \(z=\eta_*\) \(1.353785\times10^{-7}\); uniform sharp-kernel parameter \(\lambda=6.9534\times10^{-5}<1/7\); per-torus upper thresholds \(t^{\rm up}=(0.000912825130620,0.001826483510959,0.003656303063934,0.007325974679963)\).
- **Files:** `cleanroom_w40.py`, `cleanroom_checks.log` (`SUMMARY: PASS=56 FAIL=0`), `repro_harness.py`, `manifest.json`, `dependencies.md`, `run_all.sh`, `repro_run.log` (`REPRO SUMMARY: PASS=35 FAIL=0`), `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** Clean-room rerun package independently certifies the finite-volume four-torus FVC weighted slack allocation, all 127 twist-subset LP constants, shape orbit tables, exhaustive 47,089-profile optima, certified root constants, neutral-purity allowances and sharp kernels, and reproduces five pinned seed computation logs byte-for-byte with corruption controls.
- **Opening exploited:** the prior-wave unreported weighted-allocation check script (50 PASS, no report), multi-defect frontier check script (49 PASS), partial-twist identifiability check script (43 PASS), spectral-moment check script (32 PASS), finite-\(N\) clean-room suite (63 PASS), `FVC_THEOREM` Theorem 2.2, and the parallel weighted-allocation derivation lane's frontier refinement.
- **Ledger item moved:** **C04-L6 primary** - weighted FVC four-torus slack allocation independently re-derived, strengthened and made one-command reproducible on the finite-\(N\) algebra layer; supporting C04-L3/C04-L4 finite-\(N\) LP/shape/identifiability reproducibility and C04-L1/L2 seed-script reproducibility. Actual 4D SU(2) Wilson inputs remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

The campaign's finite-\(N\) layer splits into (i) exact Walsh/twist-subset LP algebra, (ii) shape orbit-unions and weighted four-torus slack optimisation, (iii) certified constants and neutral-purity algebra, and (iv) pinned seed computation logs. This package adds an independently written clean-room checker (`cleanroom_w40.py`, no seed imports, reads no files) for the C04-L6 weighted-allocation layer and a pinned manifest/harness that reruns five seed scripts in isolated temporary directories.

**Result:** 56/56 clean-room checks PASS; all five seed reruns match their committed logs byte-for-byte (237 seed checks; one seed generates an additional witness catalogue file whose SHA-256 also matches); harness 35/35 PASS with four negative controls.

**Ledger movement:** C04-L6 moves on the finite-\(N\) algebra/certified-computation layer from "weighted slack optimisation unclaimed/in progress" to independently clean-room certified and one-command reproducible, with exact profile optima, counts and root constants. C04-L3/C04-L4 support is re-certified; actual-Wilson statements for C04-L1, C04-L2, C04-L5, C04-L6 and C04-L8 remain `OPEN`.

## 2. Clean-room checks (56/56 PASS)

`cleanroom_w40.py` uses only the Python standard library: exact `Fraction` revised simplex with Bland's rule and explicit primal/dual certificates, exact rational Walsh identities, exhaustive orbit-union enumeration, and certified `Fraction` Taylor enclosures for \(e^x\) and \(-\log(1-y)\). Decimal (80 digits) is used only for display/decimal comparison. Fixed RNG seed `20261224`. Log: `cleanroom_checks.log`, final lines `SUMMARY: PASS=56 FAIL=0`, `ALL CLEANROOM CHECKS PASSED`.

| Section | Independent check | Count | Result |
|---|---|---|---|
| S0 | \(c=1/8192\), \(D_*=2/137\) exact; certified intervals for \(\delta,c_0,\eta_*\) (width \(<10^{-40}\), decimals to \(10^{-20}\)); identity \(1-c_0=(1+\eta_*)^{-1}\); \(\log(1+\eta_*)=1/2055\) | 6 | PASS |
| S1 | Walsh identity \(\sum_k d_k=8p_{\rm flux}\) and \(\sum_{k\cdot e=1}r_k=4(p_0-p_e)\) on 80 deterministic rational spectra; cubic \(p_{\rm flux}=(3d_1+3d_2+d_3)/8\); tetragonal \(p_{\rm flux}=(2d_A+d_B+d_C+2d_D+d_E)/8\); pure-B witness refutes the printed \(2d_B\) prism formula (true 1 vs 5/4) | 5 | PASS |
| S2 | \(|\mathrm{GL}(3,2)|=168\); exact LP for all 127 nonempty twist subsets with verified primal/dual witnesses: 92 spanning (28 \(K=3/2\), 28 \(K=5/4\), 35 \(K=1\), 1 \(K=7/8\)) and 35 blind with rank \(<3\) and null-twist ray (7 singles + 21 pairs + 7 lines); sampled GL transport invariance | 6 | PASS |
| S3 | Cubic 3-orbit 7 unions, 5 spanning, table \(1\to3/2,\,2\to\text{blind},\,3\to\text{blind},\,\{1,2\}\to1,\,\{1,3\}\to1,\,\{2,3\}\to5/4,\,123\to7/8\); tetragonal 5-orbit 31 unions, 20 spanning, distribution \(\{3/2:4,5/4:4,1:11,7/8:1\}\); tetragonal minimal pairs \(AB,AE,BD,DE\) (\(3/2\)) and \(AD\) (\(1\)); cubic minimal unions `1` (\(K=3/2\), size 3) and `23` (\(K=5/4\), size 4) | 7 | PASS |
| S4 | Exhaustive 7·31·31·7 = 47,089 profiles, 10,000 spanning; every spanning \(K_i\ge7/8\); unique all-7/8 profile; all-1 count 484; all-3/2 count 16; cap-\(m\) coordinatewise minima: \(m=3\) \((3/2)^4\) (16 profiles), \(m=4,5,6\) \((1)^4\) with all-1 counts 9, 64, 484, \(m=7\) unique \((7/8)^4\); best non-all-seven K-vector \((7/8,7/8,7/8,1)\) with 2 cubic \(K=1\) packages on the weight-1 torus; dominance certificate for every non-all-seven profile | 11 | PASS |
| S5 | Certified roots: bisection brackets match closed forms \(\delta_3=(2/3)c_0,\delta_4=c_0,\delta_7=(8/7)c_0\); explicit sign certificate \(G(\delta_7^-)<1/137<G(\delta_7^+)\); strict ordering \(\delta_3<\delta_{\min}<\delta_{\rm minstar}<\delta_{14}<\delta_4<\delta_{\rm nonall}<\delta_7\); seven roots match inherited/extended decimals to \(10^{-16}\); per-\(K\) equal-\(X\) thresholds \(r_K=1-c_0/K\) reproduce the 4-row table | 7 | PASS |
| S6 | Naive per-torus \(\delta_i=D_*/w_i\) violates the weighted budget by ratio \(7.021084353306\); per-torus upper thresholds match 15 digits; rank-\(r\) Cauchy-Schwarz bound \(\sum a_j^2\ge z^2/r\) on exact samples; \(B_{\max}=2/2055\); rank-1 purity allowance \(>8\times10^{-8}\) certified and value in \((1.3,1.4)\times10^{-7}\) | 6 | PASS |
| S7 | Uniform sharp witness \(p_e=\delta/8\) (\(e\ne0\)), \(p_0=1-7\delta/8\): \(d_k=\delta\) for all \(k\); at \(\delta_7\), \(1-7\delta_7/8=e^{-1/2055}\) bracket overlap; kernel positivity \(\lambda<1/7\) and twists \(1-\delta>0\); sector-split inequality \(b\le b_0+2\log(1+q)\) exact on rational samples | 4 | PASS |
| S8 | Negative controls: tampered \(\delta_7+10^{-6}\) violates budget; replacing \(K=7/8\) by \(K=1\) at \(\delta_7\) violates budget; strict inequalities \(\delta_{\rm nonall}<\delta_7\), \(\delta_4<\delta_{\rm nonall}\), \(\delta_3<\delta_4<\delta_7\) | 4 | PASS |

Total: \(6+5+6+7+11+7+6+4+4=56\) PASS, 0 FAIL.

### Proof notes for the clean-room layer

- **LP certification:** For a spanning twist subset \(S\), the clean-room revised simplex solves \(\max\sum_{e\ne0}p_e\) subject to \(p_e\ge0\) and \(2\sum_{k\cdot e=1}p_e\le1\) for \(k\in S\). Every returned optimum is re-verified by exact primal feasibility, exact dual feasibility \(y\ge0,\ 2\sum_{k\in S:\,k\cdot e=1}y_k\ge1\), and equality of primal and dual objectives, so \(K_S=\sum y_k\) is a certified exact rational optimum. Non-spanning \(S\) has a vector \(e_0\ne0\) orthogonal to \(\operatorname{span}(S)\), giving a certified unbounded flux ray at zero defect.
- **Weighted budget and profile minima:** With weights \(w=(8,4,2,1)\), \(G_K(\delta)=\sum_i w_i[-\log(1-K_i\delta)]\) is strictly increasing in every \(K_i\) and in \(\delta\) on its domain. Hence the root of \(G_K(\delta)=1/137\) is maximised by a componentwise-minimal feasible \(K\)-vector. Exhaustive enumeration over all 47,089 profiles proves the coordinatewise minima above, the unique all-seven optimum at \(m=7\) and the exact counts of all-1 profiles; the best non-all-seven profile follows because any proper spanning package has \(K_i\ge1\) and the smallest weight is \(w_3=1\).
- **Closed-form and mixed roots:** For uniform \(K\), \(G_K(\delta)=15[-\log(1-K\delta)]=1/137\iff K\delta=1-e^{-1/2055}=c_0\). Mixed roots are bracketed by exact rational bisection with outward Taylor enclosures and explicit sign tests at both bracket ends.
- **Neutral purity and sharpness:** If the neutral excited trace at time \(n\) has at most \(r\) modes, \(z(2n)=\sum a_j^2\ge z(n)^2/r\) by Cauchy-Schwarz; at \(z=\eta_*\) and all-seven \(K=7/8\), the old trace envelope leaves zero twist allowance, while rank \(r\) frees exactly \(\delta_r=(8/7)(1-1/\sqrt{1+\eta_*^2/r})\). The uniform witness is a positive center-graded convolution kernel with strict positivity parameter \(\lambda=( \delta/8)/(1-7\delta/8)<1/7\).

## 3. Pinned seed reruns and corruption controls

`repro_harness.py` copies each seed script to a fresh temporary directory, runs `python3 <script>`, compares outputs against `manifest.json` SHA-256 pins and expected check counts, and executes four negative controls. Harness log: `repro_run.log`; final lines `REPRO SUMMARY: PASS=35 FAIL=0`, `ALL REPRO CHECKS PASSED`.

| Seed computation | Script pin (12 hex) | Output pin (12 hex) | Rerun verdict | Checks |
|---|---|---|---|---|
| Prior-wave FVC weighted slack allocation checks | `634874e5deb2` | `88b32cd93a60` | stdout byte-identical | 50 PASS / 0 FAIL |
| Multi-defect frontier checks | `4dfeb7e716e8` | `bbc524f204c2` | stdout byte-identical | 49 PASS / 0 FAIL |
| Partial-twist identifiability checks | `89009e29cb45` | `c547731f8c32` (+ witness catalogue `ec994aacd54b`) | generated `checks.log` and `witness_catalogue.json` byte-identical | 43 PASS / 0 FAIL |
| Spectral-moment checks | `329d63dd844e` | `43ce3878e2bc` | normalized stdout (`stdout + EXIT=0\n`) byte-identical | 32 PASS / 0 FAIL |
| Finite-\(N\) clean-room suite | `a943db18f0ad` | `880dacd77f67` | stdout byte-identical | 63 PASS / 0 FAIL |

**Clean-room pin:** `cleanroom_w40.py` SHA-256 `b7ad6855791fd2104a91a1cd2c753b075761e8fec3ff2c4388b997e49b3d6a4b`; `cleanroom_checks.log` SHA-256 `30d1bb2043bbef75f5a63335f8e157f33f9441e1da5a5a99c7608d5b8b081490`. Full dependency list and all artifact hashes are in `dependencies.md`; exact normalization notes: the spectral-moment committed log appends the runner line `EXIT=0`, and the identifiability script writes its `checks.log`/`witness_catalogue.json` files rather than logging to stdout.

**Corruption controls (all must fail, and do):**
1. A one-byte tampered committed seed log fails its SHA-256 pin.
2. A tampered copy of a seed script that still exits 0 produces a different normalized stdout hash (`65545836d231...` vs pinned `43ce3878e2bc...`).
3. Replacing `c = F(1, 8192)` with `F(1, 8191)` in a copy of the clean-room script makes it exit nonzero with two FAIL checks.
4. Flipping one hex digit of the manifest clean-room log pin fails the consistency comparison.

Run everything with `bash run_all.sh` (equivalently `python3 cleanroom_w40.py > cleanroom_checks.log` then `python3 repro_harness.py`). All reruns use temporary directories only and leave seed artifacts untouched.

## 4. Errata, clarifications and cross-checks

- **Strengthened weak count assertion, no constant change:** The prior-wave check script left the \(m=4\) all-\(K=1\) profile count as a disjunctive assertion and printed the counts only as `INFO` lines. The clean-room enumeration proves the exact counts \(9,64,484\) for \(m=4,5,6\) and the exact coordinatewise minima \((3/2)^4\), \((1)^4\), \((1)^4\), \((1)^4\), \((7/8)^4\); all printed prior-wave constants agree.
- **Cubic inclusion-minimal orbit unions (clarification/erratum):** The cubic shape has **two** inclusion-minimal spanning orbit-unions: `1` (\(K=3/2\), 3 twists) and `23` (\(K=5/4\), 4 twists). The prior-wave comment calling \((3/2,1,1,3/2)\) the "minimal orbit-union profile" used only `1`; the lowest-\(K\) per-torus orbit-union-minimal profile is \((5/4,1,1,5/4)\) with certified root \(4.230419849210371\times10^{-4}\). This is still strictly below \(\delta_4\) and strictly above the prior-wave \(\delta_{\min}=3.742272478511060\times10^{-4}\).
- **Fixed total-budget-14 refinement cross-check:** The clean-room independently certifies \(\delta(1,1,3/2,3/2)=4.422688284023717\times10^{-4}\), agreeing with the parallel weighted-allocation derivation lane's frontier value and its conclusion that the old \(\delta_{\min}\) profile is dominated at the same total measurement budget 14. All overlapping constants between the two independent implementations (127-subset distribution, shape tables, all-1 counts \(9,64,484\), \(\delta_3,\delta_4,\delta_7\), naive ratio \(7.021084353306\), rank-1 allowance and prism erratum) agree.
- **Best non-all-seven profile:** Two cubic orbit-unions have \(K=1\) (`12` size 6 and `13` size 4), so the best non-all-seven \(K\)-vector \((7/8,7/8,7/8,1)\) is realised by two profiles; both have the same certified root \(\delta_{\rm nonall}=5.507541260351218\times10^{-4}\).
- **Inherited constants checked in exact arithmetic:** \(c\), \(\delta\), \(L\) constants, \(D_*\), \(c_0\), \(\eta_*\), \(\delta_3,\delta_4,\delta_7\), \(t^{\rm up}_i\), per-\(K\) \(r_K\) table, naive ratio, rank-1 allowance and kernel parameter all match quoted values to the stated digits.
- **No actual-Wilson overclaim:** the sharp kernels and witnesses are positive finite-\(N\) center-graded kernels; the seed spectral-moment and finite-\(N\) algebra checks are model/algebra layers. Actual 4D SU(2) Wilson \(z_N,r_{k,N},E_{e,0},(P_{\rm sec}),(B_{\rm tun}),E\), continuum limit and mass gap remain `OPEN`.

## 5. Reproduction contract

- `cleanroom_w40.py` / `cleanroom_checks.log`: independent 56-check clean-room suite and deterministic log.
- `repro_harness.py`: isolated rerunner for the clean-room checker and five pinned seed computations, SHA-256 comparator and four negative controls.
- `manifest.json`: pinned script/log/file hashes, output modes/normalizations, expected check counts, corruption-control list.
- `dependencies.md`: tested runtime, exact stdlib dependency list, artifact/seed hashes, credits and licence note.
- `run_all.sh`: one-command entry point (`bash run_all.sh`).
- `repro_run.log`: harness output (`REPRO SUMMARY: PASS=35 FAIL=0`, `ALL REPRO CHECKS PASSED`).

All package code is pure Python standard library and deterministic; no network, no third-party packages, no modification of seed artifacts. No external code was downloaded or copied; external credits are limited to the campaign seed reports and `FVC_THEOREM` Theorem 2.2.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
