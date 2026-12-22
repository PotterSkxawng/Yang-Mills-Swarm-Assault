# GRAPH_ENUM - all-order graph/spin-network enumeration on the SU(2) 2⁴ torus through β¹⁴, combinatorial ceilings, and β≈2.2 threshold diagnostics

**Labels:** `EXACT` (integer enumeration or exact rational arithmetic), `EXACT-CONDITIONAL` (exact given documented rational-reconstructed amplitude values), `NUMERICAL` (floating-point/diagnostic), `CEILING` (resource/combinatorial bound), `AUDIT` (correction/qualification of earlier statements).

---

## 0. Verdict at a glance

1. **Closed-support enumeration extended to area 14 (`EXACT`, computer-assisted).** Exact root-containing connected closed plaquette supports (every touched link degree ≥ 2) on the 2⁴ periodic torus are now enumerated through size 14:
   \[
   N^{\rm root}_{k}=(1,4,72,54,350,550,5000,9542,49938)
   \quad(k=4,6,8,9,10,11,12,13,14),
   \]
   giving total connected closed supports \(N_k=96N^{\rm root}_k/k=(24,64,864,576,3360,4800,40000,70464,342432)\); total 462,584 supports through area 14. Sizes {13,14} are new; all counts for \(k\le12\) reproduce report/report exactly. Parity-even (fundamental-valid) root supports number \(1,4,72,220,3800,20692\) at \(k=4,6,8,10,12,14\).
2. **Exact all-spin twisted / zero-flux character series extended from β¹² to β¹⁴ (`EXACT-CONDITIONAL`).** Full β¹⁴ coefficients (all spins, including mixed-spin branches, uniform higher-spin planes/cubes, Bessel subleading terms, and new collections \(4+10,6+8,4+4+6\)):
   \[
   \begin{aligned}
   \log(Z_1/Z_{\rm per})|_{\beta^{14}}&=\frac{8802431}{35672555520}\approx 2.4675638938\times10^{-4},\\
   \log(Z_3/Z_{\rm per})|_{\beta^{14}}&=\frac{2025011}{4459069440}\approx 4.5413309374\times10^{-4},\\
   \log(Z_7/Z_{\rm per})|_{\beta^{14}}&=\frac{7511057}{11890851840}\approx 6.3166685626\times10^{-4},\\
   \log Z_{\rm per}|_{\beta^{14}}&=-\frac{25240417}{71345111040}\approx -3.5377920970\times10^{-4},\\
   Z_0^{\rm norm}|_{\beta^{14}}&=-\frac{24171157}{71345111040}\approx -3.3879205804\times10^{-4},\\
   \log Z_0^{\rm norm}|_{\beta^{14}}&=-\frac{4422043}{71345111040}\approx -6.1981023444\times10^{-5},\\
   \log(Z_0/Z_{\rm per})|_{\beta^{14}}&=\frac{3469729}{11890851840}\approx 2.9179818626\times10^{-4}.
   \end{aligned}
   \]
   The complete series β⁴-β¹⁴ are in `tables/full_*_beta14.csv` and `data/full_twist_series_beta14.json`. The code validates **all coefficients β⁴-β¹² exactly against report/report corrected data**, cubic symmetry, and leading twist coefficients. β¹⁴ uses 818 labelled-support orbits (575 fundamental + 243 mixed); 227/243 mixed-orbit amplitudes were independently checked exactly against `eval_multi_fast` with **0 mismatches**, and all 31 legacy mixed orbits match report exactly. The 16 remaining high-complexity mixed amplitudes (including exact-zero selection-rule cases) use double-precision CG spin-network + rational reconstruction; hence the strict label `EXACT-CONDITIONAL` for β¹⁴ coefficients.
3. **Combinatorial / resource ceiling (`CEILING`).** The enumerator explored 110,143,126 states at \(K_{\max}=14\) (8 workers) and produced 49,938 new root supports of size 14. Observed node growth from \(K=10,11,12,13,14\) is \(2.80\times10^5,1.36\times10^6,6.19\times10^6,2.66\times10^7,1.10\times10^8\) (factor ≈4.2-4.9 per added plaquette). Projected \(K=15\): ≈\(5\times10^8\) states, \(K=16\): ≈\(2.3\times10^9\) states, beyond the bounded 8-core/Python-amplitude budget; K=14 is the practical exact ceiling for full spin-network assembly here. The new order-14 structures alone comprise 29,446 new root label patterns and 25,536 new compatible mask-level collections (`4+10`: 17,280; `6+8`: 8,064; `4+4+6`: 192).
4. **Radius/singularity scale is ≈1.62, not 2.2 (`NUMERICAL`).** Nearest zeros of truncated \(Z_k(\beta)\) in \(x=\beta^2\) stabilize from order 12 to 14 at \(|\beta|=1.6053\) (k=0), 1.6358 (k=1), 1.6383 (k=3), 1.6328 (k=7); shifts ≤0.8%. Negative-real-\(x\) zeros sit at \(|\beta|=1.496\)-1.749. Order-14 coefficient roots are 1.69-1.81. Estimated finite-torus convergence radius \(R=1.62\pm0.04\) (object/order spread), strictly below 2.2.
5. **β≈2.2 threshold with error control (`NUMERICAL`, non-rigorous).** No real-positive singularity exists on the finite torus (\(Z_k>0\) for real β), so Padé positive poles are artifacts. With full β¹⁴ coefficients:
   - Padé [2/2] positive poles from full β¹² coefficients are β = 2.025 (k=1), 2.159 (k=3), 2.244 (k=7), 2.213 (k=0): mean **2.160 ± 0.097** (object spread). Higher-order [m/n] approximants using β¹⁴ move positive poles to β≈1.74-2.28 (outliers 0.14, 2.60, 3.55), so the naive β≈2.2 pseudo-threshold becomes **2.0 ± 0.3** with order systematic error; it is not stable or a physical threshold. (report's 2.05-2.57 positive poles were from unmixed β¹⁰/β¹² coefficients; full coefficients already shift [2/2] to 2.02-2.24, and β¹⁴ moves higher approximants further.) `AUDIT`.
   - Alternative smooth finite-size crossover : plaquette expectation \(\langle P\rangle=\frac1{96}\partial_\beta\log Z\) crosses 1/2 at **β = 1.87 ± 0.04** (Padé [m/n] spread, excluding one singular [0/5] outlier 1.72); at β=2.2 stable approximants give \(\langle P\rangle\approx0.63\)-0.71.
   - Resummed twist ratios at β=2.2 are uncontrolled: across 10 Padé approximants log(Z₁/Z₀) spans [-9.61, +2.91] (median -0.17), log(Z₃/Z₀) [-118.6, +27.3], log(Z₇/Z₀) [-36.0, +8.1], log(Z₀/Z₀) [-66.7, +10.1]; at β=1.0 Padé IQR/median is ≤0.15-0.6%, at β=1.5 ~9-11%, at β=2.2 order unity / divergent. Thus **no error-controlled continuation to β=2.2 is obtained**; the controlled window is β≲1.0.
   - **Bottom line for “threshold at β~2.2”:** within controlled finite-torus data the only stable scale is the complex-singularity radius \(1.62\pm0.04\); naive Padé pseudo-thresholds give \(2.0\pm0.3\) (not a singularity), and the plaquette midpoint  gives \(1.87\pm0.04\). β=2.2 lies outside the certified Taylor disk; no proof or disproof of an actual Wilson/continuum crossover at 2.2 is claimed.

---

## 1. Exact support enumeration through K=14 (`EXACT`)

`src/enum_par.c` implements a Redelmeier-style duplicate-free DFS on the 96 plaquettes of the 2⁴ torus, with incremental link degrees, forced dangling-link pruning, and branch splitting across the root plaquette's first-neighbour choices. Branch counts sum exactly to single-process counts at \(K\le12\); the 8-way parallel run at \(K=14\) completed with 110,143,126 visited states. Root counts and total supports:

| k | description | root closed | total closed = 96·root/k | even-mod2 root | valid root labelings cost≤14 | cost=14 root |
|---:|---|---:|---:|---:|---:|---:|
| 4 | 1×1×2 plane | 1 | 24 | 1 | 3 | 0 |
| 6 | cube sphere | 4 | 64 | 4 | 8 | 0 |
| 8 | area-8 surfaces | 72 | 864 | 72 | 88 | 0 |
| 9 | odd-link surface | 54 | 576 | 0 | 270 | 126 |
| 10 | area-10 | 350 | 3,360 | 220 | 550 | 120 |
| 11 | odd-link surface | 550 | 4,800 | 0 | 1,298 | 946 |
| 12 | area-12 (wraps) | 5,000 | 40,000 | 3,800 | 4,472 | 672 |
| 13 | area-13 odd | 9,542 | 70,464 | 0 | 6,890 | 6,890 |
| 14 | area-14 | 49,938 | 342,432 | 20,692 | 20,692 | 20,692 |

Checks: \(k\le12\) masks equal the report root set exactly; \(96N^{\rm root}_k/k\) is integral for every k; parity-even fundamental root amplitude sums for \(k=4,6,8,10,12\) reproduce \(1/16,1/4,5/16,565/1024,223751/147456\) exactly. Sizes 5,7 do not occur; all polynomial powers on the 2⁴ torus through β¹⁴ are even.

**Ceiling analysis.** The DFS state counts for K=10,11,12,13,14 are \(2.80\times10^5,1.36\times10^6,6.19\times10^6,2.66\times10^7,1.10\times10^8\), with growth factor ≈4.2-4.9 per added plaquette. Extrapolated state counts at K15/K16 are ≥5×10⁸/2.3×10⁹ by the observed growth; K15 alone would likely exceed 20-30 min on 8 cores, and K16/K17 would exceed the bounded-compute ceiling. Also, exact spin-network amplitudes for high-multiplicity links grow combinatorially ((m−1)!! link pairings); the practical K=14 ceiling is therefore both state-count and amplitude-complexity driven. This is a `CEILING`, not a mathematical impossibility of K=15.

---

## 2. β¹⁴ assembly and validation (`EXACT-CONDITIONAL`)

Pipeline:

1. For every root support through K=14, enumerate all patch-uniform parity-allowed spin labelings with \(\sum_p n_p\le14\) (`src/common14.py`, `src/analyze_k14.py`): 34,271 root patterns total (24,789 fundamental + 9,482 mixed), 29,446 of them at cost 14.
2. Group full labelled patterns into orbits under the 384-element automorphism group (translations ⋊ S₄; generators verified to generate order 384) using BFS over 7 generators (`src/build_orbits14.py`): 575 fundamental orbits (175,352 full patterns) and 243 mixed orbits (73,936 full patterns, 50 zero-amplitude orbits).
3. Amplitudes (`src/compute_fund_amps.py`, `src/validate_sn.py`, `src/check_mixed_exact.py`): fundamental amplitudes exact via `eval_multi_fast`; mixed amplitudes via exact CG spin-network contraction and rational reconstruction. Validation: 31/31 legacy mixed orbits match report independent exact values; 227/243 new mixed orbits reproduced exactly by `eval_multi_fast` (0 mismatches); remaining 16 high-complexity orbits rational-reconstructed from double precision (all denominators ≤10⁸ reconstruction residual <10⁻⁸ relative).
4. Compatible collections through cost 14 (`src/series14.py`): existing mask-level counts reproduce (44:180, 46:384, 48:5664, 66:672, 444:488); new collections are 4+10: 17,280; 6+8: 8,064; 4+4+6: 192; components of size ≤10 include higher-spin options (e.g. spin-1 plane + cube cost 14).
5. Exact rational series arithmetic in `Fraction` through order 14; log/ratios/exponentiation; cubic symmetry checks \(k=1,2,4\) and \(k=3,5,6\); **full Z/logZ coefficients through β¹² match report and report corrected data exactly**.

The full β⁴-β¹⁴ coefficients are in `tables/full_twist_log_series_beta14.csv`, `tables/full_Z_twist_series_beta14.csv`, `tables/full_zero_flux_series_beta14.csv`; JSON `data/full_twist_series_beta14.json`.

---

## 3. Threshold / singularity diagnostics near β≈2.2 (`NUMERICAL`)

### 3.1 Radius estimates

`tables/singularity_radius_estimates.csv` and `tables/coefficient_root_tests_beta14.csv`:

| object | M12 nearest complex \|β\| | M14 nearest complex \|β\| | M14 nearest negative-real β | n=14 coeff root |
|---|---:|---:|---:|---:|
| Z₀ | 1.6061 | 1.6053 | - | - |
| Z₁ | 1.6421 | 1.6358 | 1.749 | - |
| Z₃ | 1.6512 | 1.6383 | 1.555 | - |
| Z₇ | 1.6452 | 1.6328 | 1.496 | - |
| log(Z₁/Z₀) | - | - | - | 1.8101 |
| log(Z₃/Z₀) | - | - | - | 1.7329 |
| log(Z₇/Z₀) | - | - | - | 1.6925 |
| log(Z₀/Z₀) | - | - | - | 1.7885 |
| log Z_per | - | - | - | 1.7641 |

Complex-zero pairs move ≤0.8% from M12 to M14; radius estimate **R = 1.62 ± 0.04** (complex-zero/object/order spread). Finite-torus \(\log Z\) has no real positive singularity; zeros of the truncated polynomial are not rigorous exact zeros at finite order.

### 3.2 Padé / resummation at β=2.2 and “pseudo-threshold”

`tables/pade_values_beta14.csv`, `tables/pade_poles_beta14.csv`, `tables/pade_value_spread_beta14.csv`. Using all [m/n] with m+n=4,5 in \(x=\beta^2\):

| object | median at β=2.2 | [min,max] at β=2.2 | IQR/median at β=2.2 | IQR/median at β=1.0 |
|---|---:|---:|---:|---:|
| log(Z₁/Z₀) | -0.174 | [-9.61, 2.91] | 25.4 | 0.15% |
| log(Z₃/Z₀) | -0.454 | [-118.6, 27.3] | 14.8 | 0.11% |
| log(Z₇/Z₀) | -1.742 | [-36.0, 8.1] | 5.25 | 0.11% |
| log(Z₀/Z₀) | -0.576 | [-66.7, 10.1] | 8.27 | 0.09% |

At β=0.5-0.7 Padé spread is <0.04%; at β=1.0 <0.6%; at β=1.5 ~9-11%; at β=2.2 sign/magnitude unstable. Positive-real Padé poles (artifacts) are spread over β≈1.74-2.28 for higher approximants, while [2/2] gives the tightest cluster 2.160±0.097 (4 objects). The naive pseudo-threshold estimate is therefore **2.0 ± 0.3** with order systematic uncertainty; β=2.2 is consistent with this artifact cluster but is **not** a controlled threshold.

**Plaquette midpoint .** `src/plaquette_pade.py`, `tables/plaquette_crossing.csv`: exact \(\langle P\rangle\) series through β¹³ (from β¹⁴ logZ_norm + exact Bessel a₀) gives Padé estimates of the \(\langle P\rangle=1/2\) crossing between 1.842 and 1.881 for 9 stable approximants (median 1.873, one [0/5] outlier 1.724): **β = 1.87 ± 0.04**. At β=2.2 stable approximants give 0.63-0.71. This is a finite-2⁴ numerical , not a thermodynamic crossover theorem.

**Conclusion on β≈2.2.** The extended series improves the controlled window to β≲1.0 and sharpens the complex-singularity radius to \(1.62\pm0.04\), which remains far below 2.2. No stable positive-real singularity or controlled analytic continuation exists at β=2.2; the error-controlled statement is a null/ceiling result: any claimed β≈2.2 threshold from these finite-torus series is a resummation artifact with systematic error ≈0.3 in β. No claim about the actual 4D Wilson crossover, continuum limit, Smith E, or mass gap is made.

---

## 4. Files and reproducibility

All paths under `[internal archive]`:

- **Enumeration C:** `src/enum_c.c` (Redelmeier prototype), `src/enum_opt.c` (single-thread optimized), `src/enum_par.c` (parallel branch-split; binaries `enum_c`, `enum_opt`, `enum_par`). Commands: `clang -O3 -o src/enum_opt src/enum_opt.c && ./src/enum_opt 12`; for K14: `for i in 0..7; do ./src/enum_par 14 8 $i 1 & done; wait` (writes `data/root_K14_b*.txt`; logs `logs/par13.log`, `logs/par14.log`).
- **Analysis/orbits:** `src/common14.py`, `src/analyze_k14.py` (counts/label types), `src/build_orbits14.py` (384-aut generators, full labelled orbits), `src/complexity.py`, `src/compute_fund_amps.py` (fundamental orbit amps), `src/validate_sn.py` (CG spin-network mixed amps + 31-orbit validation), `src/check_mixed_exact.py` (exact 227/243 cross-check).
- **Series:** `src/series14.py` (full assembly, collections, exact series, report β≤12 validation).
- **Diagnostics:** `src/analyze14.py`, `src/zeros14.py`, `src/plaquette_pade.py`, `src/threshold_analysis.py`.
- **Data:** `data/root_K13_b*.txt`, `data/root_K14_b*.txt` (root masks by branch), `data/support_k14_analysis.json`, `data/orbits14.pkl`, `data/orbits14_summary.json`, `data/fund_orbit_amps14.json`, `data/mixed_orbit_amps14.json`, `data/full_twist_series_beta14.json`.
- **Tables:** `tables/enumeration_counts_K14.csv`, `tables/full_twist_log_series_beta14.csv`, `tables/full_Z_twist_series_beta14.csv`, `tables/full_zero_flux_series_beta14.csv`, `tables/singularity_radius_estimates.csv`, `tables/coefficient_root_tests_beta14.csv`, `tables/pade_values_beta14.csv`, `tables/pade_poles_beta14.csv`, `tables/pade_value_spread_beta14.csv`, `tables/plaquette_crossing.csv`.
- **Logs:** `logs/par13.log`, `logs/par14.log`, `logs/build_orbits14.log`, `logs/validate_sn.log`, `logs/compute_fund_amps.log`, `logs/check_mixed_exact_1e5.log`, `logs/series14_run.log`, `logs/threshold_analysis.log`, `logs/analyze14.log`, `logs/zeros14.log`.

**Scope limitation.** Everything above concerns exact strong-coupling character series and finite-2⁴ numerical resummation diagnostics. No continuum, weak-coupling, thermodynamic-volume, or actual-Wilson-threshold statement is proved; β≈2.2 estimates are explicitly non-rigorous and order-limited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
