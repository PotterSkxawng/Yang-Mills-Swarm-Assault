# H2 extremizer audit: corrected Cholesky congruence and spectra

**Labels:** `PROVED` (finite-dimensional algebra only), `NUMERICAL` (MC finite-basis values, double precision, not interval-certified), `COUNTEREXAMPLE` (to specific report numerical claims), `OPEN` (4D Wilson implications). `QUOTE` for source statements.

---

## 0. Verdict at a glance

1. **Main finding (`COUNTEREXAMPLE`, finite-dimensional algebra).** The report analyzer `analyze_mc.py:whitening_eig` solves the wrong generalized eigenproblem. For a Gram matrix `B = L L^T` it forms `C_bug = L^{-T} A L^{-1}` instead of the correct whitening `C_true = L^{-1} A L^{-T}`. This is not a small numerical error: `C_bug` is a *different* congruence, its value depends on the ordering of basis functions, and its top eigenvectors do not satisfy `A x = lambda B x` (residual `1.38e-1` on the shipped beta=0.5 L2 file versus `1.6e-9` for the corrected vector). A 2x2 analytic example and a basis-permutation test are in `verify_whitening.log`.

2. **What changes in report (`COUNTEREXAMPLE` to its tables; `NUMERICAL` corrected values).**
   - The headline `C_A^{min}` growth `2.005 -> 2.279 -> 2.647 -> 4.018 -> 13.889` for beta `0,0.25,0.5,1,2` (4x4 L2) is an artifact. Corrected values are **flat**: `2.00608, 2.00928, 2.00747, 2.00887, 2.00943`; independent re-runs at M=100k-400k give `2.003-2.010`. There is no finite-torus beta growth and therefore no agreement with the weak-coupling fibre obstruction; that claimed connection is withdrawn.
   - The reported L2 excess `C_B(infty)-1 ~ 1.2e-3` at beta=0.5 and L3 excess `5.8e-3` are also artifacts. Corrected matched exact-Haar excesses at beta=0.25,0.5,1 are `-6.4e-6, +3.7e-6, -4.5e-6` (noise level); L3 beta=0.5 raw `1.000369` is *below* its matched exact-Haar baseline `1.000508`.
   - **Surviving genuine signal (`NUMERICAL`):** at beta=2 on 4x4, `C_B(infty)-1 ~ +2.5e-3 to +3.1e-3` in L2 and in w-only L1, stable across seeds and `M=100k..400k`; and on the tiny 4x2 torus at beta=0.5/1 (`+5e-4` L1/L2 at beta=0.5; `+6.5e-3` L2 at beta=1, both confirmed by independent seeds). These are finite-volume/aspect effects, not 4D constants.
   - report's "flat Pareto frontier" at beta=2 was also an artifact: corrected `C_B(C_A)` rises to `1.0696` at `C_A=1.02 C_A^{min}` (from `RB=1.00314`); the rise is governed by an exact near-threshold pole (Sec. 4).

3. **Extremizer anatomy is wrong in report (`COUNTEREXAMPLE` to Sec. 3.4 / `table_extremizers.csv`).** The reported coefficients came from the buggy top vector. Corrected `C_A^{min}` extremizers remain fine-local (zero coarse component) but mix `chi_1` on fine Polyakov lines with fine plaquettes/Polyakovs; corrected `C_B` extremizers are coarse Polyakov/`chi_1` modes with different direction/staggering and, at beta=2, a small fine-Polyakov admixture. The L3 `C_B` eigenvector uses coarse-loop products, but its eigenvalue is below the matched MC baseline, so it is not evidence of a nonlinear all-chaos tail at beta=0.5.

4. **Exploitable exact lemmas (`PROVED`, finite-dimensional).**
   - **Correct congruence lemma:** for `Q_f > 0`, `Q_A,Q_B >= 0`, generalized eigenvalues of `(Q_A,Q_f)` and `(Q_B, Q_f - Q_A/C_A)` must be computed in the `Q_f`-whitened metric `Q_f^{-1/2} A Q_f^{-1/2}`; any Cholesky implementation must use `L^{-1} A L^{-T}`, not `L^{-T} A L^{-1}`. A basis-permutation invariance check catches the error immediately.
   - **Near-threshold Schur pole lemma:** let `C_A^{min}=lambda_max(Q_f^{-1/2} Q_A Q_f^{-1/2})` have top unit eigenvector `u_1` in the whitened space, `m_0 = 1 - C_A^{min}/C_A`, and `q_11 = u_1^T Q_f^{-1/2} Q_B Q_f^{-1/2} u_1`. If `q_11 > 0`, then `C_B(C_A) = q_11/m_0 + O(1)` as `C_A -> C_A^{min}`; if the whole top eigenspace compression vanishes, no pole occurs. In report's corrected beta=2 file `q_11=2.66e-4` and `C_B(1.000001 C_A^{min})=267.33` vs `q_11/m_0=266.06`; at beta=0.5 `q_11=9.2e-7` is at the MC noise floor.
   - **Finite-basis values are not certified 4D bounds.** They are MC-updated Gram projections onto a truncated gauge-invariant loop space on sub-legal 2D tori; useful only as a finite-dimensional testbed for solver correctness and near-threshold diagnostics.

5. **MC/provenance obstructions (`NUMERICAL`).** Exact-Haar raw `C_B` bias at beta=0 falls from `1.32e-3` (40k) to `2.6e-5` (2M non-T) and `1.5e-5` (300k_T); noise in the near-threshold residue `q_11` is `~1e-6` at 300k_T and is amplified as `1/m_0`. Any `1e-3` "excess" requires a matched exact-Haar run with the same basis, M, translation and autocorrelation treatment; report compared L3 20k_T raw `1.01169` against `1.00592` exact-Haar, but the baseline bias itself is `5.1e-3`, so the quoted `+5.8e-3` is unsupported. Provenance defects: one shipped file (`run_4x4_b0_L2_M1M_T_exactHaar.out`) is 0 bytes; `run_4x4_b2.0_L2r2_M100k.out` has filename M100k but header `nmeas=200000` (source table calls it 200k_T); output headers omit seed, translation-averaging flag, acceptance rate and thermalization.

6. **Bottom line.** No actual-Wilson 4D theorem, no a Clay-level result/a breakthrough claim, Clay problem remains `OPEN`. report's numerical tables and extremizer claims must be withdrawn/annotated; its C sampler and raw Gram files are reusable once reanalyzed with the corrected congruence. The corrected finite-volume testbed supports narrower conclusions: beta-flat `C_A^{min} ~ 2` on 4x4/4x2 and `~3` on 4x6 L1; beta=2 genuine L2/L1 `C_B` excess `~2.5e-3`; tiny-torus 4x2 excess at beta=0.5/1; and an exact near-threshold pole diagnostic for O9/O14/O16.

---

## 1. Exact bug, exact fix, and demonstration

### 1.1 The algebra (`PROVED`)

Let `B = L L^T` be the Cholesky factorization computed by `analyze_mc.py:chol_jitter` (`L` lower triangular). For symmetric `A`, generalized eigenvalues of `A x = lambda B x` are the eigenvalues of the symmetric matrix

`C_true = L^{-1} A L^{-T}`.

Indeed, with `y = L^T x` (so `x = L^{-T} y`), `x^T A x = y^T L^{-1} A L^{-T} y` and `x^T B x = y^T y`.

report instead builds `W` with columns `L^{-1} e_j`, so `W = L^{-1}`, and computes

`C_bug = W^T A W = L^{-T} A L^{-1}`,

which is congruent to `A` relative to `L^T L`, not `B = L L^T` (in general `L^T L != L L^T` for a non-diagonal Cholesky factor). The eigenvalues coincide only when `L` is diagonal (or `A` commutes with the mismatch), and the eigenvectors returned by `extremizer.py:top_vec` (`x = W v`) solve the wrong pair. `report/src/lin_alg.py` avoids this by using the symmetric square root from an eigendecomposition; report did not.

### 1.2 Analytic 2x2 counterexample and shipped-file evidence

`verify_whitening.py` / `verify_whitening.log`:

- `A=diag(2,1)`, `B=[[4,1],[1,2]]`: true generalized eigenvalues `0.7734590803, 0.3693980625`; report `whitening_eig` returns `0.6975403169, 0.4096025402`; corrected routine returns the true pair with residual `1.8e-12`.
- File `run_4x4_b0.5_L2_M300k_T.out`: report reports `C_A^{min}=2.64728591`, `R_B=1.00220192`; corrected is `2.00746758`, `1.00001854`. The report top vector has Rayleigh quotient `2.00212490` and residual `||Q_A x - lambda Q_f x||_inf = 1.38e-1`; the corrected vector residual is `1.58e-9`.
- **Permutation test:** after permuting the 56 basis functions (same Gram data), the buggy `C_A^{min}` varies across `2.64286203..2.64591476` and `R_B` across `1.00112764..1.00213375`, whereas the corrected values are invariant to 8 digits (`2.00746758`, `1.00001854`). The buggy value is therefore not even a well-defined basis-independent quantity.
- Jitter sensitivity of corrected values (`rel=1e-8..1e-11`): `C_A^{min}=2.00746749..2.00746759`, `R_B=1.00001850..1.00001855` (stable).

### 1.3 What is affected in report

- Affected: `analyze_mc.py` outputs for every L2/L3/L2+rect data set, hence `table_beta_scan.csv`, `table_frontier_4x4_L2.csv`, `table_basis_convergence.csv` L2/L3/L2+rect rows, `table_extremizers.csv` values and descriptions, `checks.log` analyzer lines, and the corresponding `H2_EXTREMIZER.md` Sections 0, 3.1-3.4.
- Substantially unaffected: L1 (`w` only) and L1 volume tables are close to corrected values (the L1 Gram is nearly block-diagonal, so the wrong and right metrics almost coincide); e.g. 4x4 L1 beta=0.5 corrected `C_A^{min}=2.005654`, `R_B=1.00000775` vs source `2.00561358`, `1.00000823`. The finite-torus L1 geometric floor (`~2` on 4x2/4x4, `~3` on 4x6) survives.
- `su2_h2_mc.c` itself has no identified statistical bug; its β=0 exact-Haar sampling is independent per measurement and its Gram centering/translation weighting are consistent. The error is solely in `analyze_mc.py` / `extremizer.py` linear algebra (and any copy of it).

---

## 2. Corrected numerical results (`NUMERICAL`, finite-basis MC only)

Full per-file numbers are in `reanalysis.csv`, `reanalysis.log`, `indep_reanalysis.csv`, `indep_reanalysis.log`, `indep_4x2.csv`, `indep_L1_b2.csv`; summary tables are in `corrected_summary.log`.

### 2.1 Beta scan, 4x4 -> 2x2, L2 (shipped runs, corrected analyzer)

| beta | file | M | corrected `C_A^{min}` | corrected `R_B` raw | matched beta=0 excess | source `C_A^{min}` / `R_B` |
|---:|---|---:|---:|---:|---:|---|
| 0.0 | `run_4x4_b0_L2_M300k_T_exactHaar.out` | 300k | 2.006080 | 1.000015 | 0 | 2.005092 / 1.001020 |
| 0.25 | `run_4x4_b0.25_L2_M200k_T.out` | 200k | 2.009276 | 1.000024 | -6.4e-6 | 2.278987 / 1.002039 |
| 0.5 | `run_4x4_b0.5_L2_M300k_T.out` | 300k | 2.007468 | 1.000019 | +3.7e-6 | 2.647286 / 1.002202 |
| 1.0 | `run_4x4_b1.0_L2_M200k_T.out` | 200k | 2.008872 | 1.000026 | -4.5e-6 | 4.018166 / 1.001487 |
| 2.0 | `run_4x4_b2.0_L2_M200k_T.out` | 200k | 2.009428 | 1.003145 | +3.11e-3 | 13.888631 / 1.002078 |

Matched exact-Haar baselines: `R_B=1.00001487` at 300k_T, `1.00003023` at 200k_T. The corrected `C_A^{min}` is beta-independent within MC scatter (`<= 0.002`); the apparent beta growth in report is gone.

### 2.2 Basis convergence (corrected)

| point | file | N | corrected `C_A^{min}` | corrected `R_B` | matched beta=0 excess |
|---|---|---:|---:|---:|---:|
| L1 beta=0 exact | `run_4x4_b0_L1_M300k_T_exactHaar.out` | 28 | 2.002959 | 1.000010 | 0 |
| L1 beta=0.5 | `run_4x4_b0.5_L1_M300k_T.out` | 28 | 2.005654 | 1.000008 | -1.9e-6 |
| L2 beta=0 exact | `run_4x4_b0_L2_M300k_T_exactHaar.out` | 56 | 2.006080 | 1.000015 | 0 |
| L2 beta=0.5 | `run_4x4_b0.5_L2_M300k_T.out` | 56 | 2.007468 | 1.000019 | +3.7e-6 |
| L3 beta=0 exact | `run_4x4_b0_L3_M20k_T_exactHaar.out` | 104 | 2.022881 | 1.000508 | 0 |
| L3 beta=0.5 | `run_4x4_b0.5_L3_M20k_T.out` | 104 | 2.035636 | 1.000369 | -1.4e-4 |
| L2+rect beta=2 | `run_4x4_b2.0_L2r2_M100k.out` | 88 | 2.009153 | 1.002991 | no matched baseline; header M=200k |

Thus L1 -> L2 at beta=0.5 changes `C_A^{min}` by only `+0.0018`, not the source's `+0.64`; L3 raw `R_B` is below baseline. The source's "higher loop/character chaos raises `C_B` by a few 1e-3 at beta=0.5" is not supported by the corrected data. The source's beta=2 L2+rect row (`14.0428`) is also wrong; corrected `C_A^{min}=2.0092`.

### 2.3 Independent re-runs (fresh seeds, shipped C sampler copied into report)

| torus | basis | beta | M / gap / seed | corrected `C_A^{min}` | corrected `R_B` |
|---|---|---:|---|---:|---:|
| 4x4 | L2 | 0 | 100k /1 /999 | 2.010206 | 1.000049 |
| 4x4 | L2 | 0 | 400k /1 /999 | 2.005266 | 1.000009 |
| 4x4 | L2 | 0.5 | 100k /1 /999 | 2.013989 | 1.000043 |
| 4x4 | L2 | 0.5 | 20k /1 /777 | 2.027976 | 1.000179 |
| 4x4 | L2 | 1.0 | 200k /1 /999 | 2.008330 | 1.000047 |
| 4x4 | L2 | 2.0 | 100k /1 /999 | 2.010328 | 1.002831 |
| 4x4 | L2 | 2.0 | 400k /1 /999 | 2.005257 | 1.002490 |
| 4x4 | L2 | 2.0 | 100k /2 /4242 | 2.012529 | 1.002595 |
| 4x4 | L2 | 2.0 | 200k /1 /4242 | 2.007877 | 1.002742 |
| 4x4 | L1 | 0 | 200k /1 /777 | 2.005292 | 1.000017 |
| 4x4 | L1 | 2.0 | 200k /1 /777 | 2.006238 | 1.002612 |
| 4x4 | L1 | 2.0 | 400k /1 /777 | 2.003196 | 1.002637 |
| 4x2 | L1 | 0 | 300k /1 /777 | 2.002982 | 1.000007 |
| 4x2 | L1 | 0.5 | 300k /1 /777 | 2.000711 | 1.000518 |
| 4x2 | L2 | 0.5 | 200k /1 /777 | 2.005443 | 1.000525 |
| 4x2 | L2 | 1.0 | 200k /1 /777 | 2.003330 | 1.006495 |

Key conclusions: (i) 4x4 beta<=1 excess is at the noise floor in both L1 and L2; (ii) the 4x4 beta=2 excess `~+2.5e-3 to +3.1e-3` is reproduced by four L2 runs and two w-only L1 runs and does not decrease from M=200k to 400k; (iii) the 4x2 excess (`+5e-4` at beta=0.5, `+6.5e-3` at beta=1) is confirmed by fresh seeds, so it is a finite-torus/aspect effect; (iv) `C_A^{min} ~ 2.00-2.01` everywhere on 4x4/4x2.

### 2.4 Volume/aspect L1 (corrected) and M-convergence

- 4x2 L1: beta=0 `C_A^{min}=2.003738, R_B=1.000003`; beta=0.5 `2.001571, 1.000456` (fresh seed: `2.000711, 1.000518`).
- 4x4 L1: beta=0 `2.002959, 1.000010`; beta=0.5 `2.005654, 1.000008`.
- 4x6 L1: beta=0 `3.018155, 1.000024`; beta=0.5 `3.026500, 1.000056` (+3.2e-5, unconfirmed independently).
- 4x4 L2 exact-Haar M-convergence: `C_A^{min}` `2.0954 (20k), 2.0741 (40k), 2.0271 (200k non-T), 2.0140 (1M non-T), 2.0091 (2M non-T), 2.0080 (200k_T), 2.0061 (300k_T)`; `R_B` `1.00319, 1.00132, 1.000281, 1.000034, 1.000026, 1.000030, 1.000015`. Bias is positive and roughly `~0.05/M`-like for `C_A^{min}` and `~c/M` for `R_B`, with translation averaging reducing it.
- L2 beta=0.5: `C_A^{min}` `2.132 (10k), 2.047 (100k gap2), 2.0075 (300k_T), 2.018 (500k gap2), 2.0084 (2M gap1)`; `R_B` `1.00530, 1.000528, 1.000019, 1.000090, 1.000025`. Non-monotone details track `gap` and T; matched T runs are essential.

---

## 3. Corrected extremizer anatomy (`NUMERICAL`; logs `extremizers_corrected.log`, `extremizers_more.log`)

- **4x4 L2 beta=0.5, `C_A^{min}=2.007468`:** top corrected vector = `chi_1` on two fine Polyakov-x loops (`|c|=0.840`), fine plaquettes (`|c|~0.48`, `0.40`), zero coarse component; no single staggered-checkerboard pattern of eight plaquettes as in source. report's vector instead is the buggy-metric vector with Rayleigh `2.0021`.
- **4x4 L2 beta=2.0, `C_A^{min}=2.009428`:** `chi_1` on fine Polyakov-x (`0.677`), fine Polyakov-x `w` (`0.625`), fine plaquettes (`-0.556`); zero coarse. Source's "`chi_1`(fine plaquette) dominated (`|c|~0.998`)" was the buggy vector.
- **4x4 L2 beta=0 exact-Haar:** fine Polyakov-x (`0.945`) plus fine plaquettes (`-0.617`); zero coarse.
- **4x4 L2 beta=0.5, `R_B=1.0000185`:** corrected top vector is coarse Polyakov-x at the two coarse time slices with opposite signs (`|c|=0.729`) plus their `chi_1` (`0.931`), essentially no fine content. At beta=2 (`R_B=1.003145`) it is coarse Polyakov loops in both directions (vertical same sign `|c|=1.92`, horizontal `-0.54`) plus a small fine-Polyakov-t admixture (`0.076`).
- **4x4 L3 beta=0.5, `R_B=1.000369`:** top vector is dominated by products of two coarse loops (`|c|~1.5-2.2`), plus coarse loops/`chi_1`; but the raw eigenvalue is below the matched exact-Haar L3 baseline `1.000508`, so no all-chaos tail is established. Source's `1.01169` and `1.00220` values are from the buggy metric.

---

## 4. Exploitable lemmas and obstructions

### 4.1 Correct finite-basis Schur algebra (`PROVED`)

For a finite function basis with centered Gram `G`, define `Q_f` (average fine-exterior Gram projection), `Q_A` (fine minus coarse projection) and `Q_B = X^T M_c X` with `X = G_{CC}^{-1} G_{C,:}` as in report. On `span` with `Q_f > 0`:

`C_A^{min} = lambda_max(Q_f^{-1} Q_A)` (in whitened form `lambda_max(Q_f^{-1/2} Q_A Q_f^{-1/2})`),

`C_B^{min}(C_A) = lambda_max((Q_f - Q_A/C_A)^{-1} Q_B)` for `C_A >= C_A^{min}`.

The symmetric generalized eigenproblem must be solved with the correct Cholesky congruence `L^{-1} A L^{-T}` (or an eigendecomposition square root); this is basis-ordering invariant and has residual `O(1e-9)`. Any finite-basis Gram workflow in the campaign (O9/O12/O14 Schur, SDPI Gram, loop-basis MC) should include the basis-permutation invariance test as a cheap certificate of solver correctness.

### 4.2 Near-threshold Schur pole lemma (`PROVED`, finite-dimensional algebra)

Let `Q_f > 0`, `Q_A, Q_B >= 0`, let `lambda_1 = C_A^{min}` be the top eigenvalue of the whitened fibre operator `A' = Q_f^{-1/2} Q_A Q_f^{-1/2}`, with top unit eigenvector `u_1` and `q_11 = u_1^T Q_B' u_1`, where `Q_B' = Q_f^{-1/2} Q_B Q_f^{-1/2}`. Put `m_0 = 1 - lambda_1/C_A > 0`. Then

`C_B(C_A) = q_11/m_0 + O(1)` as `C_A downarrow C_A^{min}` if `q_11 > 0`,

while if `P_1 Q_B' P_1 = 0` on the entire top eigenspace `P_1`, then `Q_B'` leaves `P_1` invariant (PSD positivity kills cross blocks when the `P_1` compression is zero) and `C_B(C_A)` remains bounded as `C_A -> C_A^{min}`. Near-degenerate fibre clusters (`lambda_2, lambda_3, ...` close to `lambda_1`) contribute secondary small denominators and can dominate at moderate `m_0`.

Numerical confirmation (`frontier_diag.log`, corrected solver): on beta=2 200k_T `q_11=2.6606e-4`, `C_A^{min}=2.009428`; at `C_A=1.000001 C_A^{min}`, `C_B=267.33` vs `q_11/m_0=266.06`; at `1.02 C_A^{min}`, `C_B=1.06957`; corrected frontier is *not* flat. On beta=0.5 300k_T `q_11=9.21e-7` (MC noise; exact beta=0 has `q_11=7.42e-7` noise), so the corrected near-threshold rise is only `~3.7e-4` at 2% CA margin and is noise-residue dominated. On L3 beta=0.5 `q_11=7.10e-5` at M=20k_T (MC-dominated). The lemma gives a sharp diagnostic: **flatness of the finite-basis Pareto frontier at threshold is equivalent to vanishing `Q_B` compression on the top fibre eigenspace, not a generic property of Wilson loops;** near-threshold `C_B` is very sensitive to tiny `q_11` and to the fibre cluster spacing.

### 4.3 MC noise and certification obstructions (`NUMERICAL`)

- Raw `R_B` is positively biased at finite M; exact-Haar beta=0 calibrates it (`~1.3e-3` at 40k, `~2.8e-4` at 200k non-T, `~2.6e-5` at 2M, `~1.5e-5` at 300k_T). The bias depends on basis and autocorrelation, so `beta>0` raw values cannot be compared to unrelated baselines. Matched M/T/basis exact-Haar runs and fresh seeds are mandatory for any `O(1e-3)` claim.
- Near-threshold `q_11/m_0` amplification means an `O(1e-6)` MC-noise coupling gives `O(1)` apparent `C_B` at `m_0 ~ 1e-6`; even at `m_0=0.02` it gives `~5e-5-3e-4`. Finite-M Schur frontier data near `C_A^{min}` are therefore not trustworthy without interval/Eigen-certified Gram matrices or much larger M.
- Finite-basis loop truncation is not a certified lower/upper bound for the full `L^2` constants; `L2` vs `L3` changes `C_A^{min}` and `R_B` by non-universal amounts, and the Gram projections approximate conditional expectations by subspace projections. Keep all such values labeled `NUMERICAL` and restricted to the 2D tiny-torus testbed.
- Provenance: log seed, M, gap, thermalization, translation-averaging flag, acceptance rate and basis hash in raw output headers; fix the 0-byte file and the L2r2 filename/header M mismatch before reuse.

### 4.4 Killed/weakened claims from report (`COUNTEREXAMPLE`)

- Killed: the beta-growing finite-torus `C_A^{min}` (2.005 -> 13.889) and its claimed agreement with weak-coupling fibre obstruction; the L2/L3 beta=0.5 `C_B` excesses (`+1.2e-3`, `+5.8e-3`); the claimed flat Pareto frontier at beta=2; the reported extremizer coefficients/labels (derived from wrong metric); the `table_extremizers.csv` descriptions.
- Surviving/revised: fixed-point L1 floor (`~2` 4x2/4x4, `~3` 4x6); beta-flat `C_A^{min} ~ 2.00-2.01` in L2; genuine beta=2 4x4 `R_B` excess `~2.5e-3-3.1e-3` (L1 and L2); tiny-torus 4x2 excess (`+5e-4` at beta=0.5, `+6.5e-3` at beta=1); exact near-threshold pole diagnostic.

---

## 5. Connections to relevant openings

- **O9 (dressed Schur/capacity, earlier working reports):** the exact finite-basis Schur pair is a concrete small testbed for weighted coherence. Corrected data show `C_A^{min}` does not grow with beta on these tori, and near-threshold `C_B` is controlled by the top-eigenspace compression `q_11` and near-degenerate fibre cluster, not simply by `||Q_B||`. Any capacity/weighted-coherence criterion should track the compressed coupling on the *whole* soft fibre cluster; the pole lemma gives the exact finite-dimensional benchmark.
- **O11 (pinning hidden holonomies, report):** report's claimed beta-growing `C_A^{min}` cannot be cited as evidence that Wilson curvature coupling produces a weak-coupling fibre obstruction. Corrected finite 2D tori stay at `C_A^{min} ~ 2` for beta<=2; pinning hidden holonomies remains `OPEN` and requires 4D/path-line coupling, not these 2D data.
- **O12 (higher-chaos exact truncation, report):** the corrected L1 -> L2 -> L3 changes are much smaller than source claimed at beta=0.5 (`C_A^{min}` +0.002 to +0.036 with noise; L3 `R_B` excess negative). Only at beta=2 does an `O(2.5e-3)` `R_B` excess appear, and it is already present in w-only L1, so `chi_1` is not needed for it. This neither supports nor refutes first-chaos truncation as an upper bound; it warns that truncation claims from tiny 2D MC need matched-seed L1/L2/L3 runs and high M.
- **O14 (direct M2 without `R_coh`) and O17 (seam/weighted Gram):** the near-threshold pole says flat finite-basis Pareto curves cannot be used as evidence against an `M2`/leakage penalty: flatness occurs only when the top fibre eigenspace is orthogonal to `Q_B` (`q_11=0`). Corrected beta=2 data explicitly show the opposite, a sharp near-threshold rise (`C_B=1.07` at 2% CA margin). L3 overlapping-loop products modify the Gram off-diagonals but remain below MC baseline at beta=0.5; a high-M matched L3 beta=2 run would be the next useful test.
- **O16 (intermediate non-Wilson towers) and O22 (gauge compression):** the loop basis is gauge-invariant by construction (no pure-gauge modes), but finite loop truncation is an extra non-Wilson distortion. Corrected 2D Wilson data are compatible with bounded `C_A` on sub-legal tori but say nothing about intermediate tower laws or 4D; the key transferable lesson is solver/metric correctness and noise calibration.
- **O18 (H2 without BL), O10/O13/O15/O19/O21:** no direct advance; report's torus is 2D sub-legal (`L_c >= 2n+4=6` fails on 4x4/4x2) and finite-basis, so no implication to 4D BL/H2/gap. O8 low-D testbeds can reuse the corrected script as an exact small-torus sanity benchmark; O31/Lean can formalize the congruence lemma and pole lemma, but not any 4D Wilson theorem.
- **Downstream contamination:** `research/H2_EXTREMIZER.md` is the source report (still contains the buggy tables/claims), and `research/report.md` line ~265 cites the `2.005 -> 13.889` growth in a public report. The integrator should annotate/correct those citations after this correction lands. Also, the working archive is byte-identical to the buggy report analyzer and its log the working archive quotes buggy values plus an unrelated `corrected_CAmin` rescaling; any report conclusions using it should be re-checked with the corrected congruence.

---

## 6. Files and reproducibility (all in the working archive)

- `reanalyze.py` - independent pure-stdlib parser + corrected Cholesky/whitening/generalized eigen solver + threshold diagnostics; writes `reanalysis.csv` / `reanalysis.log` for all shipped runs.
- `verify_whitening.py` / `verify_whitening.log` - 2x2 analytic counterexample, residual test, permutation-invariance test, jitter sensitivity, fibre-cluster spectrum.
- `extremizers_corrected.py` / `extremizers_corrected.log`, `extremizers_more.log` - corrected vs buggy top eigenvector anatomy.
- `frontier_diagonal.py` / `frontier_diag.log` - corrected Pareto curves and exact near-threshold pole test (`q_11/m_0`).
- `summarize_results.py` / `corrected_summary.log` - corrected summary tables (beta scan, basis, volume, M-convergence, independent runs).
- `su2_h2_mc_ref.c`, `su2_h2_mc_ref` - copied shipped C sampler (unchanged) for fresh-seed confirmation; outputs `indep_*.out`, logs `indep_reanalysis.log`, `indep_4x2.log`, `indep_L1_b2.log`.
- `reanalysis.csv`, `indep_reanalysis.csv`, `indep_4x2.csv`, `indep_L1_b2.csv` - per-run corrected numbers.

Reproduce key checks:

```sh
cd the working archive
python3 verify_whitening.py | tee verify_whitening.log
SRC=../report
python3 reanalyze.py reanalysis.csv $SRC/run_*.out > reanalysis.log
python3 frontier_diagonal.py > frontier_diag.log
python3 summarize_results.py > corrected_summary.log
```

---

## 7. Status and caveats

- `PROVED`: the finite-dimensional congruence correction and the near-threshold pole lemma (Sec. 1.1, 4.1-4.2). These are linear algebra facts, not 4D Yang-Mills theorems.
- `COUNTEREXAMPLE`: the specific report numerical claims listed in Sec. 4.4; the buggy analyzer is explicitly refuted by the 2x2 example, the residual test and the permutation-invariance failure.
- `NUMERICAL`: all corrected finite-basis MC constants; double precision, not interval-certified, on 2D sub-legal small tori, with MC bias calibrated only empirically.
- `OPEN`: every actual-Wilson 4D `(H2)` / `(E)` / mass-gap question. No a Clay-level result or a breakthrough, no Clay-problem claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
