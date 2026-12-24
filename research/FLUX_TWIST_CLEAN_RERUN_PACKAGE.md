# Integrator card

- **Exact claims and labels:** clean-room independent rerun package for the flux/twist sector computation chain. Finite-\(N\) positive-sector Walsh/twist-subset LP algebra and sharp kernels: `PROVED` (finite algebra; exact rational primal/dual certificates). Anisotropic Weyl-even free-rotor sector calculus, switching roots, and FVC arithmetic: `PROVED` identities plus `CERTIFIED`/`NUMERICAL` 70-digit Decimal values. 2+1D Z2 gauge transfer matrix rows: `NUMERICAL` finite-matrix spot checks (toy model). Actual 4D SU(2) Wilson sector data, gaps, twisted ratios, and continuum limits: `OPEN`. Clean-room result: 63/63 checks PASS; all six seed computation logs rerun byte-for-byte (SHA-256 match; 453 seed checks plus 63 clean-room checks = 516 checks); 27/27 harness reports PASS with 4 corruption controls.
- **Scope:** finite-\(N\) Walsh/twist-subset LP algebra, positive centre-graded sharp kernels, anisotropic free Weyl-even rotor switching, and 2+1D Z2 toy transfer matrices only. No actual 4D SU(2) Wilson theorem, value, gap, or continuum claim. Actual Wilson values \(z_N\), \(r_{k,N}\), \(E_{e,0}\), sector traces, \((P_{\rm sec})\), \((B^\circ)\), Smith \(E\), and the mass gap remain `OPEN`.
- **Constants:** \(c=1/8192\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(L=\log(1/\delta)=9.0108523115021573\); \(L+\log 2=9.7039995\); \(L+\log 3=10.1094646\); \(K_S\in\{3/2,5/4,1,7/8\}\); \(r_{\rm req}(0)=0.999918624759\) (\(K=3/2\)), \(0.999902349710\) (\(5/4\)), \(0.999877937138\) (\(1\)), \(0.999860499586\) (\(7/8\)); \(r_{\min}=0.999755874276\); bad endpoint \(X=2.136328268\times10^{-4}>c\); pure-A \(T\)-root positive iff \(T\le 9\); switching roots \(\beta_*(T_1)=0.829867143714526\), \(\beta_*(T_2)=2.000443671854695\); FVC uniform slack \(\eta_*=4.867364226\times10^{-4}\), \(\delta_{\rm tw}=5.559995720\times10^{-4}\).
- **Files:** `cleanroom_checks.py`, `cleanroom_checks.log`, `repro_harness.py`, `manifest.json`, `dependencies.md`, `run_all.sh`, `repro_run.log`.
- **One-line public summary:** Clean-room rerun package independently certifies the finite-volume flux/twist LP thresholds, sharp witnesses, anisotropic free-rotor switching roots, and exact 2+1D Z2 spot tables with a pinned manifest and corruption controls.
- **Opening exploited:** the campaign's exact rational LP classification of all 127 twist subsets, shape-symmetry tables, positive-kernel sharpness witnesses, anisotropic free-rotor sector calculus, and exact 2+1D Z2 transfer matrices.
- **Ledger item moved:** C04-L4 primary (twisted-ratio constraints with \(z/A\)/neutral spectral input, partial-twist blindness, sharp witnesses: now independently re-certified and one-command reproducible); C04-L3 (shape-resolved LP thresholds), C04-L5 (anisotropic switching), and C04-L7 (2+1D Z2 toy spot checks) supporting; C04-L1, C04-L2, C04-L6, C04-L8 remain `OPEN` on actual 4D SU(2) Wilson dynamics.

---

## 1. What was rerun and what changed

The campaign's key finite-volume computations split into three layers: (i) exact rational algebra on the eight centre sectors \(e\in\mathbb Z_2^3\), (ii) exact threshold/witness constants derived from that algebra, and (iii) reduced-model or toy-model numbers. This package independently re-derives layer (i) and the core of (ii) in clean-room code that imports no seed script, then reruns every seed computation script in an isolated temporary directory and compares stdout byte-for-byte against its pinned committed log.

**Result:** the exact finite-\(N\) algebra, shape tables, sharp thresholds, positive-kernel witnesses, reduced free-rotor switching values, and spot-checked 2+1D Z2 rows all reproduce. No mathematical disagreement was found in the tested statements. One editorial numeric erratum in a summary sentence (not in the table or log) is recorded in Section 4; the clean-room table certifies the corrected count.

**Ledger movement:** C04-L4 is moved to independently certified/reproducible for its finite-\(N\) algebra, partial-twist blindness, and sharp witnesses; C04-L3, C04-L5, C04-L7 gain reproducible supporting certification. C04-L1, C04-L2, C04-L6, C04-L8 do not move on the actual-Wilson side and remain `OPEN`.

## 2. Clean-room checks (63/63 PASS)

`cleanroom_checks.py` uses only the Python standard library, fixed RNG seed `20261223`, exact `fractions.Fraction` for all rational claims, and 70-digit `decimal.Decimal` for constants and root brackets. It reads no files and imports no seed code. Log: `cleanroom_checks.log`, final lines `SUMMARY: PASS=63 FAIL=0`, `ALL CLEANROOM CHECKS PASSED`.

| Section | Independent check | Result |
|---|---|---|
| S0 | Constants \(c,\delta,L,L+\log 2,L+\log 3\), threshold values \(r_3,r_{23},r_{13},r_{\rm all},r_{\min}\), exact rational identities in \(\delta\) | 12 PASS |
| S1 | Walsh inversion on 200 deterministic rational probability vectors; \(d_k=2P(k\cdot e=1)\); \(\sum_{k\ne0}d_k=8p_{\rm flux}\); \(p_0-p_e=\frac14\sum_{k\cdot e=1}r_k\); cubic isospectrality and facet \(3r_1+3r_2+r_3=8p_0-1\) on 100 cubic-invariant vectors | 2 PASS |
| S2 | \(|\mathrm{GL}(3,2)|=168\); exact LP for 6 spanning representatives with primal/dual vertex enumeration; transport of primal/dual certificates to all 127 nonempty subsets with exact feasibility and objective checks; 92 spanning, 35 blind; 9 orbits; \(K_S\) counts (3/2:28 size 3; 5/4:28 size 4; 1:35 across sizes 4,5,6; 7/8:1 size 7) | 11 PASS |
| S3 | Shape tables: \(S_3\) 7 saturated subsets (3/2:1, 5/4:1, 1:2, 7/8:1, blind:2); \(S_2\) 31 saturated subsets (bounded 20: 3/2:4, 5/4:4, 1:11, 7/8:1; blind 11), five inclusion-minimal bounded saturated sets (four size-3 \(K=3/2\), one size-4 \(K=1\)); generic group 1 all 127 subsets, 28 bases as minimal bounded sets | 8 PASS |
| S4 | Sharp kernels \(K_7(\delta/7)\) and pure A/B/C: strictly positive entries, \(Z=1+\delta\) (\(X=c\)), all twists positive; pure-A weight-1 twists equal \(r_3\); bad endpoint \(K_7(\delta/(4-3\delta))\): positive, all \(r_k=r_{\min}\), \(X=2.136328268\times10^{-4}>c\); exact identity \(Z_{\rm bad}=1+\delta+3\delta(1+\delta)/(4-3\delta)\); pure-A root positivity iff \(T\le9\) (\(3^{-9}<\delta<3^{-8}\)) | 6 PASS |
| S5 | Anisotropic free-rotor sector traces and excited traces; \(\sum_e Z_e=1+\theta_{\rm free}\); sign equivalence \(\theta_e<\theta_0\iff P(R_e-1)<1\); \(1<R(k)<2\), full-weight \(Z_0>Z_e\); isotropic \(\theta_w=(2.285028123,2.575307114,3.589835505,4.892246258)\); switching table \(T_1,T_2,T_3\); twisted-ratio identity and values \(r_{111}=0.011099611/0.015625381\), \(r_{\max}=0.011201909/0.029784396\); certified roots \(\beta_*=0.829867143714526\) and \(2.000443671854695\) | 7 PASS |
| S6 | Reduced holonomy critical values: counterexample \(\kappa=(1/2,1/2,1/8)\) gives \(F=0.539449114760\), \(\theta_{001}<\theta_0\), \(\tau_0=9.433333989\), \(\tau_{001}=9.269724193\), drop \(0.16360980\); roots \(r_-(1)=0.7514798969198829\), \(r_+(1)=2.2803284591790527\); naive FVC twist slack ratio \(7.021084\,D_*\) and uniform \(\eta_*,\delta_{\rm tw}\); four FVC shape thresholds \(\beta_X^*=0.024729103,0.012881206,0.006936081,0.012364551\); common \(\beta_{\rm eff}=0.020\) cube-pass/anisotropic-fail test; long-axis blindness at \((2,1,1),\beta=0.048\) with \(\log Z=0.147539639\) and \(r_{100}=0.999931934>r_3\); \((P)\not\Rightarrow(P_{\rm sec})\) exact alternating-spectrum witness | 15 PASS |
| S7 | Independent dense 2+1D Z2 gauge transfer matrices (cycle-space decomposition, XOR convolution, 8x8 and 32x32 symmetric Jacobi): 2x2 \(\beta=0.60,0.65\) and 2x3 \(\beta=0.55,0.60\), all at \(n=16\), match tabulated \(X,z,q,r_{10},r_{01},r_{11}\) and gaps | 4 PASS |

Total: 12 + 2 + 11 + 8 + 6 + 7 + 15 + 4 = 63 PASS.

## 3. Seed reruns, manifest, and corruption controls

`repro_harness.py` copies each seed script (plus `lp_twist.py` for `shape_lp.py`) into fresh temporary directories, executes `python3 <script>`, and compares stdout SHA-256 against the committed log hash in `manifest.json`. Script hashes are pinned too. All six reruns match byte-for-byte:

| Seed computation | Pin (first 12 chars of SHA-256) | Rerun verdict | Checks reported |
|---|---|---|---|
| Exact 127-subset LP classification (`lp_twist.py`) | committed log `89bd1abe6d3e` | byte-identical | `ALL LP CHECKS PASSED` |
| Shape-symmetry tables (`shape_lp.py` + `lp_twist.py`) | `b2fc200bc7ff` | byte-identical | `ALL SHAPE TABLE CHECKS PASSED` |
| Anisotropic sector calculus, LP check, switching roots (`checks.py`) | `62e90d4cf631` | byte-identical | 52 PASS / 0 FAIL |
| Independent replication and cubic refinement (`replicate.py`) | `4206b54ac431` | byte-identical | 55 PASS / 0 FAIL |
| Anisotropic partial-twist, long-axis blindness, FVC audit (`checks.py`) | `4a9a9ca5bc50` | byte-identical | 301 PASS / 0 FAIL |
| Switching theorem, roots, consumer checks (`checks.py`) | `eb0fccda24f8` | byte-identical | 45 PASS / 0 FAIL |

**Pinned manifest:** `manifest.json` records the tested CPython version (3.9.6), exact stdlib dependency list, deterministic RNG seed, seed script/log SHA-256 values, clean-room script/log SHA-256 values, expected pass counts, and the four negative controls. `dependencies.md` lists every module and artifact hash and notes that no external code or network access is involved.

**Corruption controls (all must fail, and do):**

1. A one-byte tampered committed log fails SHA-256 verification.
2. A tampered copy of the 52-check seed script produces a different stdout hash despite exit code 0.
3. Replacing `Decimal(8192)` by `Decimal(8191)` in a copy of the clean-room script makes it exit nonzero with a failing constant check.
4. Flipping one hex digit of the manifest log hash makes the consistency comparison fail.

Harness output: `REPRO SUMMARY: PASS=27 FAIL=0`, `ALL REPRO CHECKS PASSED`, exit code 0. Run everything with `bash run_all.sh` from a clean copy of the package; the seed reruns take a few minutes in total and use temporary directories only.

## 4. Errata, clarifications, and inherited-constant audit

- **Editorial erratum (saturated-count prose):** One summary sentence of the seed shape report states that the rectangular two-equal-sides shape has "15 saturated subsets" with constants \(3/2,5/4,1,7/8\). Its detailed section and `shape_lp.log` table have **31 nonempty saturated subsets** for that symmetry: 20 bounded and 11 blind. The clean-room enumeration confirms 31 = 4 (\(K=3/2\), size 3) + 4 (\(K=5/4\), size 4) + 11 (\(K=1\)) + 1 (\(K=7/8\)) + 11 blind. The table and log are correct; the summary count is an editorial slip. No proof or constant changes.
- **Clarification (minimal bounded subsets):** Among all nonempty subsets of the seven nonzero twists, the inclusion-minimal bounded subsets are exactly the 28 bases of size 3 with \(K=3/2\). Among symmetry-saturated subsets of the rectangular shape, the inclusion-minimal bounded orbit unions are four size-3 sets with \(K=3/2\) and one size-4 set with \(K=1\). Both statements are certified.
- **Inherited constants checked:** \(c=1/8192\); \(\delta=e^c-1\); \(L=\log(1/\delta)\); orbit gap constants \(L+\log 2\), \(L+\log 3\); all four \(r_{\rm req}\) values; \(r_{\min}\); bad endpoint \(X=2.136328268\times10^{-4}\); pure-A root threshold \(T\le9\); switching roots; FVC slack constants. All agree with the seed reports to the quoted precision.
- **No actual-Wilson overclaim:** the sharp kernels are positive centre-graded convolution kernels tensored with neutral blocks, not 4D SU(2) Wilson transfer matrices. The switching and long-axis blindness results are reduced free-rotor facts. The 2+1D Z2 matrix rows are toy-model finite matrices. Red-team scope statements in the seed reports are preserved.

## 5. Reproduction contract and files

- `cleanroom_checks.py` / `cleanroom_checks.log`: independent 63-check clean-room suite and its deterministic log.
- `repro_harness.py`: isolated seed rerunner, SHA-256 comparator, and negative-control driver.
- `manifest.json`: pinned hashes, dependency list, expected pass counts, negative controls.
- `dependencies.md`: runtime, module roles, artifact hashes, credits and licence note.
- `run_all.sh`: one-command entry point (`bash run_all.sh`).
- `repro_run.log`: harness output from the accepted run (`REPRO SUMMARY: PASS=27 FAIL=0`).

All files are pure Python standard library and deterministic; no network, no third-party packages, no modification of seed artifacts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
