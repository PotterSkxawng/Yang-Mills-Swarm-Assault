# report - B1 Breach-Direct, Opening 14: R2 fibre margin `alpha_D` and `lambda_min(D_block)`

**Slot:** report (Opening 14 / R2, B1 Breach-Direct) · **Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive`
**Scope:** exact operator definitions; `lambda_min(D_block)` and `alpha_D` on the Gaussian chaos `m<=4` model, exact 2D `Z2` gauge tori, and Wilson/vMF tests; proof/refutation of uniform lower bounds by vMF/compression; block-counterexample catalogue.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. `QUOTE` marks a statement imported from a cited internal report and not re-proved; finite-arithmetic checks are `PROVED` only for the stated finite objects.

---

## 0. Verdict at a glance

1. **Two distinct fibre constants - `PROVED` algebra, and a correction of terminology.** Let `L' = n'^{-d} Σ_x (I-P'_x) = a B'`, `P = I-Q` the fibre projection, `V = Ran P`.
   - **Compression / R2 fibre margin:** `D_block := P L' P|_V`, `alpha_D := ||D_block^{-1}|| = 1/lambda_min(D_block)`. This is the object in report/089 and the one required by the weighted bound `κ ≤ alpha_D C_wc/n'^2`, the capacity denominator `D-αI`, and the dyadic step `lambda_min(D_block) ≥ λ_0`.
   - **Schur-optimal separate (A) constant:** `S_V := L'_{VV} - L'_{VH}(L'_{HH})†L'_{HV}`, `C_A^{(A)} := ||P L'^{-1/2}||² = 1/lambda_min(S_V)`. This is the exact optimal constant in `(A)` and the earlier working reports `alpha` column; it is **not** `alpha_D`.
   - Since `0 ⪯ S_V ⪯ D_block`, we have `lambda_min(D_block) ≥ lambda_min(S_V) > 0` and
     \[
     \boxed{\ 0\le \alpha_D \le C_A^{(A)}\ }
     \]
     (`PROVED`, equality iff the softest fibre mode is orthogonal to the coarse-fibre coupling / Schur term vanishes on it). report's `alpha_D` is the compression quantity; earlier working reports `alpha` and the exact C-solver `CAmin` of earlier working reports are the Schur quantity `C_A^{(A)}`. Any statement of the form “`(H2)` requires `C_A ≥ 1/λ_⊥`” in H2_SECOND_MOMENT is only a necessary bound; the sharp separate constant is `C_A^{(A)}`.

2. **Gaussian chaos `m ≤ 4` (`PROVED` exact m=1,2 product and m=1 massive; `NUMERICAL` m=2..4 massive, residuals `≤1.4e-13`).** On the report / report 1D Gaussian block-averaging torus `M=8, L=4, n'=4, a=2`, both product and massive `m²=1` measures give strictly positive fibre margins through chaos 4:
   - Product: `lambda_min(D_block)=1`, `alpha_D=1`, `C_A^{(A)}=1` for all `m=1..4` (exact rational PSD + kernel certificates at `m=1,2`; float residual `≤5e-15` at `m=3,4`).
   - Massive `m²=1`: `lambda_min(D_block) = 1.06363636, 1.04877009, 1.03482315, 1.02772022` and `alpha_D = 0.94017094, 0.95349782, 0.96634869, 0.97302747` at `m=1,2,3,4`; Schur `C_A^{(A)} = 0.94017094, 0.96186287, 0.97445436, 0.98046415`. The exact rational values `lambda_min(D_block)=117/110` (`alpha_D=110/117`) at massive `m=1` and `lambda_min(D_block)=1` at product `m=1,2` are certified by exact rational kernel vectors plus exact PSD pivoting.
   - Higher chaos moves both constants toward the product value 1 from below (`alpha_D`) / above (`lambda_min`); no counterexample or trend to zero appears through `m=4`. The compression margin is strictly smaller than the Schur constant in massive `m≥2` (by up to `0.87%`), confirming the two-constant separation numerically.

3. **Exact 2D `Z2` gauge tori (`NUMERICAL` exact orbit enumeration + floating Lanczos; 24 rows).** On the sub-legal exact testbeds of earlier working reports (4×4 `n'=2`, 8×2 `n'=4`, 4×2 `n'=2`; site-cube and base-link conventions; `m=tanh β ∈ {0,0.1,0.2,0.5,0.8}`):
   - 4×4 base-link: `lambda_min(D_block) = 2, 1.99986, 1.99769, 1.92443, 1.85065` for `m=0,0.1,0.2,0.5,0.8`; `alpha_D = 0.5, 0.500034, 0.500577, 0.519634, 0.540351`. The matching Schur `C_A^{(A)}` (report) is `0.5, …, 0.607978` at `m=0.8`, so `alpha_D=0.540351 < C_A^{(A)}=0.607978` - a concrete nontrivial gap between compression and Schur.
   - 4×4 site-cube (`n=1` toy; coarse cube has `Q_B≡0` in this convention): `lambda_min(D_block) = 1.25, 1.25, 1.24999, 1.24201, 1.04336`; `alpha_D = 0.8, …, 0.958442` (matches report `C_A^min=0.80000425` at `m=0.2`).
   - 8×2 `n'=4` (degenerate coarse y-length 1; site and base conventions numerically identical): `lambda_min(D_block) = 0.5, 0.500025, 0.500399, 0.514706, 0.571423`; `alpha_D = 2, 1.99990, 1.99840, 1.94286, 1.75002`; at `m=0.2` matches report's `1.9985` site spot and is consistent with report's base `C_A^{(A)}` (`1.97193` at `m=0.5` is slightly larger than our `alpha_D=1.94286`, as required).
   - 4×2 `n'=2`: `lambda_min(D_block) = 1, 1.00160, 1.05861, 1.25967`; `alpha_D = 1, 0.998405, 0.944637, 0.793857`.
   - Across all 24 toy rows `0.5 ≤ lambda_min(D_block) ≤ 2`, `0.5 ≤ alpha_D ≤ 2`. All gaps are strictly positive; no sign of a uniform failure in 2D. These tori are `TOY`/sub-legal (no asymptotic `n,L` claim); the exact orbit tables are exact, the eigenvalues floating.

4. **Wilson / vMF / compression (`PROVED` strong-coupling bound; `QUOTE`/`NUMERICAL` vMF no-go; `OPEN` weak coupling).**
   - **Proved strong-coupling lower bound.** v7 Thm. 118 (`QUOTE` via H2_LINKED_CLUSTER) gives the fibre Poincaré inequality `(F)` with `C_F=1/(1-alpha_{n'})`, `alpha_{n'}=c(18n'-3)/((1-18c)n'^2)`, `c=|β_W|/4`, for `xi=18c<1` and `alpha_{n'}<1` (for `n'≥4`, `0≤|β_W|<64/357=0.17927`). Since `(F)` implies `L'_{VV} ⪰ C_F^{-1} I_V` (H2_RP_COND Lemma 1.1(3)), this proves
     \[
     \boxed{\ \lambda_{\min}(D_{\rm block}) = \lambda_{\min}(L'_{VV}) \ge 1-\alpha_{n'} > 0\ }\qquad(n'\ge4,\ 0\le|\beta_W|<64/357).
     \]
     Exact arithmetic: at `n'=4`, `β_W=64/357`, `c=16/357` and `alpha_4=1` exactly (endpoint bound 0); at e.g. `β=0.1`, `n'=4`: `1-alpha=0.803977`; `n'=8`: `0.899858`; `n'=16`: `0.949397`. At `β_W=0` the exact gauge-invariant product baseline is `C_A^{(A)}=n/(n+1)` (`QUOTE` report via report), hence `lambda_min(D_block) ≥ (n+1)/n > 1`.
   - **vMF route cannot give a uniform bound via local heat-bath tensorization (`PROVED` exact kernel + `NUMERICAL` loss table; method no-go).** The exact SU(2) single-link conditional law is von Mises-Fisher on `S³`, with heat-bath multipliers `lambda_d(B)=I_d(B)/I_1(B)`, maximal field `B=6β_W`, and gap `gamma_HB(B)=1-I_2(B)/I_1(B)`; `1/gamma_HB(6β_W) ~ 4β_W` (`1/gap = 4.2145` at `β=1`, `80.17` at `β=20`, exact Bessel series). A cube of side `n'` has `N=n'^4` links; even the optimistic additive random-scan tensorization incurs inverse-gap loss at least `N/gamma_HB` (or product `(1-gamma)^{-N}`), which at `n'=8,16,32` and `β=1..14` is `1.7×10^4` to `5.9×10^7` (table) and diverges along weak-coupling tuning `β~log n'` (`QUOTE` H2_TENSORIZE §3: `2.53×10^17` at `k=12` in its schedule). Thus local vMF heat-bath tensorization cannot yield a uniform positive lower bound.
   - **Compression alone is an exact identity, not a bound.** Gauge-orbit averaging/projection preserves `L', Q, T_c, P'_x` (`PROVED`, H2_GAUGEPROJ Lemma 1); restricting to gauge-invariant functions is unitarily exact/no-loss. It does not improve `lambda_min(D_block)`, and the flat-fibre gauge-invariant counterexample below is already gauge invariant. Naive tree-gauge coordinate conditioning is not the true compression (report exact 4×2 toy: `E'_true=1.5` vs `E'_coord=1.0`). For actual 4D SU(2) Wilson at weak coupling / along non-Wilson intermediate tower laws, a uniform `lambda_min(D_block) ≥ λ_0 > 0` remains **`OPEN`**; no external result in `the working archive` supplies it.

5. **Block counterexamples (`PROVED`/`COUNTEREXAMPLE`; full catalogue §5).**
   - **Uniform lower bound false in general gauge-invariant class:** the flat-fibre SU(2) measure of H2_TENSORIZE §5 (Haar on path links × non-path marginal of a flat connection) is gauge invariant, positive, has coarse law product Haar, yet the trace `f` of a non-path noncontractible fibre line satisfies `E'_{n'}(f)=0`, `E[f|c]=0`, `Var(f|c)=2`; hence `f∈V`, `L'f=0`, and `lambda_min(D_block)=0` (`alpha_D=∞`). This is a SU(2) counterexample to any purely gauge-invariance/compression lower bound (not a counterexample for actual Wilson).
   - **Abstract scalar blocks (report S1/S2, exact Fractions):** S1 `A=1,C=1/n',D=1/n'^2` has `lambda_min(D_block)=1/n'^2→0`, `alpha_D=n'^2→∞`, `κ=1`, while the weighted quotient `n'^2 C^2/A=1` holds; S2 `A=1,C=1,D=n'^2` has `lambda_min(D_block)=n'^2→∞`, `alpha_D→0`, `κ=1/n'^2`, while the weighted quotient `=n'^2→∞`. Thus fibre margin and the weighted/leakage condition are logically independent without extra upper/lower two-sided bounds.
   - **Fibre margin alone does not imply M2:** the reflection-positive all-to-all Gaussian block/fibre law has `A=47/1472`, `D_block=77/1472` (so `lambda_min(D_block)=77/1472>0`, `alpha_D=1472/77≈19.12` finite) yet `κ=675/3619` and `κ_A=675/69184` are `n'`-independent, so M2 and weighted `(W)` fail at large `n'`.

---

## 1. Definitions and exact operator algebra (`PROVED`)

Let `c:Ω'→Ω_c` be the block map, `μ'` a gauge-invariant probability measure, `Q=UU^*=E[·|c]`, `P=I-Q`, `V=Ran P`, `L'=n'^{-d}Σ_x(I-P'_x)` (fine Dirichlet operator), and `a=|X'|/n'^d=(bL/n')^d`, so `L'=aB'` in the notation of H2_SECOND_MOMENT.

- **R2 object:** `D_block := P L' P|_V`, `alpha_D := ||D_block^{-1}|| = 1/lambda_min(D_block)`.
- **Schur object:** with block decomposition `L'=[[L'_{HH},L'_{HV}],[L'_{VH},L'_{VV}]]`,
  `S_V := L'_{VV} - L'_{VH}(L'_{HH})†L'_{HV}`.
  `(A)` (`Var(f|c) ≤ C_A E'_{n'}(f)` for all `f`) is equivalent to `C_A ≥ C_A^{(A)} := ||P L'^{-1/2}||² = 1/lambda_min(S_V)` (H2_RP_SPECTRAL Thm. 1; projection/block algebra, `PROVED`).
  Since `S_V ⪯ L'_{VV}=D_block` as quadratic forms on `V`, `lambda_min(S_V) ≤ lambda_min(D_block)` and
  `alpha_D = 1/lambda_min(D_block) ≤ 1/lambda_min(S_V) = C_A^{(A)}` (`PROVED`).
  Equality holds when the cross term `L'_{HV}` has no component on the softest fibre eigenvector (or `L'_{HV}=0`).
- **Leakage / weighted bound:** `κ = ||A^{-1/2} C^* D_block^{-1} C A^{-1/2}|| ≤ alpha_D ||A^{-1/2} C^* C A^{-1/2}|| = alpha_D κ_A` (`PROVED`, report/089). For the dyadic capacity criterion one needs an `α < lambda_min(D_block)` (`C_A = 1/α`) and the exact Schur frontier uses `S_V`; the compression margin controls `D_block^{-1}` directly. This explains why both constants must be tracked: `alpha_D` is the conservative bound in `(W)⇒M2`, while `C_A^{(A)}` is the sharp separate `(A)` constant.
- **Joint H2 consequence:** if joint `S(n',n;C_A,C_B)` holds then `C_A ≥ C_A^{(A)} ≥ alpha_D` (taking `f∈V` gives `C_A ≥ 1/lambda_min(P L'P)=alpha_D`; taking `C_B→∞` gives `C_A ≥ C_A^{(A)}`). The bound `C_A ≥ 1/λ_⊥` with `λ_⊥=lambda_min(P B' P)` in H2_SECOND_MOMENT is therefore the weaker compression statement; see §0 item 1.

---

## 2. Gaussian `m ≤ 4` eigenvalues (`PROVED` exact m=1 and product m≤2; `NUMERICAL` m≤4)

**Model (`QUOTE` report / report):** 1D periodic torus of `M=2L=8` fine sites, `L=4` blocks `{2y,2y+1}`, coarse side `n=2`, fine cube side `n'=4`, `a=L/n=2`; product Gaussian `C=I` or massive `C=(I+Δ)^{-1}` (`m²=1`); chaos `m=1..4` (`dim 8,36,120,330`, coarse rank `4,10,20,35`, fibre dim `4,26,100,295`). All computations use the cached report projector operators; `lambda_min(D_block)` is the smallest generalized eigenvalue of `W^T G (aT) W` against `W^T G W` on a rational basis `W` of `V=ker(Q_parallel)` (full Lanczos with full reorthogonalisation; residual `≤1.4e-13`; cross-checked `C_A^{(A)}` reproduces the earlier working reports `alpha` to all printed digits).

| model | chaos m | dim / fibre | `lambda_min(T0 on V)` | `lambda_min(D_block)` | `alpha_D` | Schur `C_A^{(A)}` | α_D/C_A |
|---|---:|---:|---:|---:|---:|---:|---:|
| product | 1 | 8 / 4 | 0.5 | **1** (exact) | **1** (exact) | **1** (exact) | 1 |
| product | 2 | 36 / 26 | 0.5 | **1** (exact) | **1** (exact) | **1** (exact) | 1 |
| product | 3 | 120 / 100 | 0.5 | 1 (num.) | 1 (num.) | 1 (num.) | 1 |
| product | 4 | 330 / 295 | 0.5 | 1 (num.) | 1 (num.) | 1 (num.) | 1 |
| massive `m²=1` | 1 | 8 / 4 | 0.531818181818 | **117/110 = 1.06363636** (exact) | **110/117 = 0.94017094** (exact) | **110/117** (exact) | 1 |
| massive `m²=1` | 2 | 36 / 26 | 0.524385046093 | 1.04877009 (num.) | 0.95349782 (num.) | 0.96186287 (num.) | 0.99130 |
| massive `m²=1` | 3 | 120 / 100 | 0.517411576701 | 1.03482315 (num.) | 0.96634869 (num.) | 0.97445436 (num.) | 0.99168 |
| massive `m²=1` | 4 | 330 / 295 | 0.513860108317 | 1.02772022 (num.) | 0.97302747 (num.) | 0.98046415 (num.) | 0.99242 |

**Exact rational certificates (`src/fibre_margin_exact.py`, `logs/fibre_margin_exact.log`, exact `Fraction`):**
- product `m=1` (fibre dim 4) and `m=2` (fibre dim 26): `lambda_min(D_block)=1`; exact rational kernel vector (`Rayleigh quotient = 1`, kernel dim 4) and exact PSD certificate of `A - 1·G` PASS.
- massive `m=1` (fibre dim 4): `lambda_min(D_block)=117/110`; exact kernel vector has Rayleigh quotient `117/110`, PSD certificate of `A - (117/110)G` PASS.
- massive `m=2`: float value `1.048770092185378`; attempted small-denominator rational PSD certificate did not close (`kernel_found=False`), so recorded `NUMERICAL` only; no exact rational claim is made.
- product `m=3,4`, massive `m=3,4` numerical Lanczos values with residuals `≤7.9e-16` and small two-Ritz gap documented in `tables/gaussian_fibre_margin.json` / log. (No exact rational PSD certificate at `m=3,4`.)

**Reading (`NUMERICAL` for m≥3/4; `PROVED` exact rows):** On this family `lambda_min(D_block) ≥ 1` at every computed `m≤4` (product exactly 1; massive starts at `1.0636` and decreases toward 1). Higher chaos does **not** erode the fibre margin below 1 through `m=4`; unlike `delta²,ell,alpha` (report), `alpha_D` increases monotonically toward 1 with `m` while `C_A^{(A)}` also increases. The compression/Schur gap is tiny for `m=1` and grows to `0.87%` at `m=4`; hence any bound stated with `alpha_D` is strictly weaker than the sharp `(A)` bound, as expected. This is a 1D toy Gaussian model, not a 4D SU(2) Wilson theorem.

---

## 3. Exact 2D `Z2` gauge tori (`NUMERICAL` exact enumeration + float Lanczos)

**Method (`src/z2_compression.c`, compiled with `gcc -O2 ... -lm`, driver `src/run_z2.py`):** start from the exact-orbit enumerator of earlier working reports (all `2^{LxLy+1}` gauge orbits; exact `Z2` weights `p_a∝∏_p(1+m U_p)` with `m=tanh β`; exact conditional-expectation orbit tables `P'_x`, coarse `P_c`, coarse exterior `Q_y`). The original code solves the Schur `C_A^{(A)}` (`CAmin`); we added an operator `x↦QA (QF (QA x))` (`QA` = fibre projection `x-P_c x`, `QF=L'=coef_f(I-K_f)`) and a full-reorthogonalised Lanczos for its smallest eigenvalue on `V` (`lambda_min(D_block)`), projecting every Krylov residual back to `V` to avoid drift. `coef_f=|X'|/n'^2=LxLy/nf²`. Site-cube and base-link cube conventions are selected by `Z2_BASE=1`. `lambda_min(D_block)` is directly `QF` on `V`; `alpha_D=1/lambda_min`.

**Validation:** `C_A^{(A)}` from the unmodified part matches earlier working reports tables (checked: 4×4 site m=0.2 `0.80000425`; 4×2 m=0.2 `0.9999999997`; base 4×2 m=0.2 same; 8×2 `n'=4` m=0.2 site/base `1.9984` agrees with report `1.9985`). Compression run at 4×4 base m=0.2 gives `alpha_D=0.5005772` versus report Schur `0.5005806` (difference `3×10^{-6}`, within bisection tolerance); at stronger coupling `m=0.8`, 4×4 base gives `alpha_D=0.5403515` versus `C_A^{(A)}=0.607978` - the compression constant is strictly below the Schur constant as proved.

| geometry (fine → coarse) | conv. | `n'` | `m=0` | `0.1` | `0.2` | `0.5` | `0.8` |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4×4 → 2×2 (toy `n=1`) | site | 2 | 1.25 | 1.24999997 | 1.24999336 | 1.24201147 | 1.04336049 |
| 4×4 → 2×2 (toy `n=1`) | base | 2 | 2.0 | 1.99986354 | 1.99769381 | 1.92443316 | 1.85064729 |
| 8×2 → 4×1 (toy `n=2`) | site | 4 | 0.5 | 0.500024997 | 0.50039936 | 0.51470567 | 0.57142341 |
| 8×2 → 4×1 (toy `n=2`) | base | 4 | 0.5 | 0.500024997 | 0.50039936 | 0.51470567 | 0.57142341 |
| 4×2 → 2×1 (toy `n=1`) | site | 2 | 1.0 | - | 1.00159744 | 1.05860806 | 1.25967239 |

`lambda_min(D_block)` (full CSV including `alpha_D`, Ritz two-value gap, `coef_f`: `tables/z2_fibre_margin.csv`, log `logs/z2_fibre_margin.log`). Corresponding `alpha_D=1/lambda`:
- 4×4 site: `0.8, 0.80000002, 0.80000425, 0.80514555, 0.95844151`;
- 4×4 base: `0.5, 0.50003412, 0.50057721, 0.51963353, 0.54035148`;
- 8×2 `n'=4` (both): `2, 1.99990002, 1.99840383, 1.94285794, 1.75001581`;
- 4×2 site: `1, -, 0.99840511, 0.94463668, 0.79385720`.

**Interpretation (`TOY`/`NUMERICAL`):** On all exact 2D `Z2` tori tested, `lambda_min(D_block)` stays `≥0.5` and `alpha_D≤2`; increasing `m` can either raise or lower `lambda_min` (4×4 site rises then falls; base falls; 8×2 rises). All gaps remain strictly bounded away from zero on these finite tori; there is no 2D analogue of the flat-fibre zero mode. These tori are below v7 legality (`n=1`/degenerate coarse direction), so no uniform-in-`(n,L,β)` theorem is claimed; they are exact finite-dimensional benchmarks for `alpha_D` vs `C_A^{(A)}` and confirm the `alpha_D≤C_A^{(A)}` inequality numerically (at 4×4 base `m=0.8`: `0.54035<0.60798`). Exact 2D `Z2` weights/orbit tables are exact; eigensolves are floating point (`NUMERICAL`), not interval-certified.

---

## 4. Wilson trial, vMF, and compression analysis

### 4.1 vMF single-link kernel and its weak-coupling gap (`PROVED` exact kernel; `NUMERICAL` Bessel table)

From H2_TENSORIZE §1 (`PROVED`): for a Wilson link with six staples `Σ`, the conditional law on `SU(2)≃S³` is von Mises-Fisher with parameter `B_e=β_W|Σ| ∈ [0,6β_W]` and density `f_B(u) ∝ e^{B⟨u,1⟩}`; the heat-bath convolution multiplier on spin-`j` (`dim d=2j+1`) is `λ_d(B)=I_d(B)/I_1(B)` and the local gap is `γ_HB(B)=1-I_2(B)/I_1(B)`. Our `src/vmf_wilson_checks.py` (pure stdlib power series, `logs/vmf_wilson_checks.log`) verifies:
- `λ_2(6β)` and `1/γ_HB`: at `β_W=0.1` gap `0.85220`, `1/gap=1.1734`; `β=0.5`: `0.43208`, `2.3144`; `β=1`: `0.23727`, `4.2145`; `β=5`: `0.049569`, `20.174`; `β=20`: `0.01247374`, `80.168` (matches H2_TENSORIZE's `0.01247374`, `0.9979/(4β)`).
- The asymptotic `1/γ_HB(6β_W) ~ 4β_W` is exact (`PROVED` standard Bessel asymptotics quoted from H2_TENSORIZE; numerically ratio `1/gap/(4β)` `=1.0536,1.0233,1.0087,1.0021` at `β=1,2,5,20`).

### 4.2 What vMF heat-bath tensorization can and cannot give

A single-link heat-bath random scan over a cube of `N=n'^4` links, or a `b=2` path block where the conditional product kernel has multiplier `Λ_2=λ_2(B_1)λ_2(B_2)` and gap `~1/(2β_W)` (H2_TENSORIZE §1.3), has optimistic inverse-gap loss `N/γ_HB` (additive) or `(1-γ_HB)^{-N}` (product). Our table (`logs/vmf_wilson_checks.log` §4) gives `N/γ_HB`:
`n'=8, β=1: 1.73×10^4`; `n'=16, β=5: 1.32×10^6`; `n'=32, β=14: 5.89×10^7`, growing like `4β n'^4`. Along weak-coupling tuning `β~log n'` this diverges; H2_TENSORIZE quotes `2.53×10^17` at `k=12` and `1.71×10^27` at `k=20` for its schedule. Hence **vMF heat-bath tensorization cannot yield a uniform positive lower bound on `lambda_min(D_block)`** (`PROVED` kernel arithmetic + `QUOTE` method no-go; this is not a counterexample to actual Wilson, only a no-go for this proof route).

What vMF does give unconditionally is the strong-coupling `(F)` lower bound `lambda_min(D_block)≥1-alpha_{n'}` via v7 Thm. 118 (not via ad hoc heat-bath tensorization); see §4.4.

### 4.3 Compression/gauge invariance (`PROVED` identities)

- Gauge-orbit projection commutes with `L'`, `Q`, `T_c`, `P'_x`; `A'=L²(μ')^G` reduces all four and the fibre margin on gauge-invariant functions equals the full-space one (H2_GAUGEPROJ Lemma 1; `QUOTE`/`PROVED` there, re-read). This is an exact no-loss/no-gain identity; it cannot raise `lambda_min(D_block)`.
- Tree-gauge coordinate conditioning is **not** the compression: exact 4×2 2D `Z2` toy has true `E'=1.5` vs coordinate `E'=1.0` for a single-plaquette loop (H2_GAUGEPROJ §2.2; `QUOTE`). Gribov copies make covariant Landau-slice averaging fail (exact `Q8`/`S3` toys, `QUOTE`).
- Pure-gauge modes cancel under compression, but physical soft fibre modes (topological/Polyakov/flat-fibre modes) remain; see flat-fibre counterexample in §5.

### 4.4 Wilson strong-coupling lower bound and Wilson trials

- **Unconditional strong-coupling bound (`PROVED` via quoted v7 Thm. 118).** `(F)` with `C_F=1/(1-alpha_{n'})` gives `L'_{VV}⪰(1-alpha_{n'})I_V`, hence
  `lambda_min(D_block)≥1-alpha_{n'}>0` for `n'≥4, |β_W|<64/357`; exact table in `tables/vmf_wilson_checks.json` (`§2`). At `β_W=0` product Haar (gauge-invariant) has `C_A^{(A)}=n/(n+1)` (report `QUOTE` via report), so `lambda_min(D_block)≥(n+1)/n>1`.
- **Wilson single-plaquette trials (`NUMERICAL`, exact counts report / EXACT_GAUGE_SPECTRA).** In `d=4`, the single-plaquette trial gives `R_A = n/(n+1) + β_W²/[16(n+1)²]` (our exact rational coefficients: `n=1: 1/2+β²/64`; `n=2: 2/3+β²/144`; `n=4: 4/5+β²/400`; `n=8: 8/9+β²/1296`), a lower bound on `C_A^{(A)}`, with `R_A<1` for `β_W≤1` (`R_A` values `0.5002..0.5000`, `0.6667..0.6736`, `0.8000..0.8025`, `0.8889..0.8897` at `β=0.1..1`). Equivalently trial upper bounds on `1/C_A^{(A)}` are `1/R_A ≥1.124` at `n=8` etc; because compression `alpha_D≤C_A^{(A)}`, these trial ratios do **not** by themselves upper-bound `lambda_min(D_block)`; they are consistent with and do not force fibre-margin loss. They also show no growth above 1 in the strong-coupling trial window (report/EXACT_GAUGE_SPECTRA scaling verdict, `QUOTE`).
- **Actual Wilson weak coupling / tuning:** no uniform lower bound `lambda_min(D_block)≥λ_0>0` is known. The strong-coupling window ends at `β_W=64/357` for `n'=4` (`α_4=1` exact) and at `2/9` asymptotically; intermediate tower laws are non-Wilson (v7 Remark 123); H2_TENSORIZE §3 no-go kills local heat-bath tensorization; H2_GAUGEPROJ says compression is identity; no external result in report supplies it. Status: **`OPEN`** (conditional dyadic tower needs it for all scales/laws).

### 4.5 External findings integration (report)

`the working archive` (snapshot 2026-12-23 04:20Z) finds **no** external theorem or data supplying a 4D weak-coupling `lambda_min(D_block)` or `(H2)` estimate: external 4D claims are fixed-spacing/strong-coupling or unrefereed conditional reductions; Piazza-Shen arXiv:2610.35286 is a 2D SU(N) all-β LSI theorem via two-scale disintegration (method analogy only, not 4D); Nissim arXiv:2510.22788 is U(N) large-N 't Hooft regime; rStation #2/#11/#4/#10 are AI-generated self-published strong-coupling/LSI/purity statements (`CLAIMED`, not re-audited); Goldstein-Guevara `qed3-mass-gap` is 3D abelian Higgs; `balaban-lean` is reusable Lean RG infrastructure. None changes the 4D fibre-margin status; our work is consistent with report's §5.2/§7 assessment that no external 4D weak-coupling H2/LSI/SDPI estimate exists.

---

## 5. Block-counterexample catalogue

All entries are exact algebra/arithmetic checked in `src/block_counterexamples.py` → `logs/block_counterexamples.log`, `tables/block_counterexamples.json` (except the flat-fibre measure, imported `PROVED` from H2_TENSORIZE §5 and re-stated here).

| # | Model / block | `lambda_min(D_block)` | `alpha_D` | What it refutes / shows | Label |
|---|---|---:|---:|---|---|
| C1 | **Flat-fibre SU(2) gauge-invariant measure** (Haar on straight-path links × non-path marginal of flat connection; H2_TENSORIZE §5): `f=2cos(Mθ)` trace of noncontractible non-path fibre line | `0` | `∞` | Uniform `lambda_min(D_block)≥λ_0` false in the general positive gauge-invariant class; gauge compression cannot exclude physical fibre zero modes. Coarse law is product Haar, `E'_{n'}(f)=0`, `E[f|c]=0`, `Var(f|c)=2`. Not actual Wilson. | `COUNTEREXAMPLE` (`PROVED` in quoted source) |
| C2 | **Abstract S1**: `A=1, C=1/n', D_block=1/n'^2` (2×2 scalar block) | `1/n'^2→0` | `n'^2→∞` | Weighted quotient `n'^2 C^2/A=1` holds, `κ=C²/(AD)=1` fails M2; no fibre margin from weighted condition alone. `det=0`. | `COUNTEREXAMPLE` (`PROVED` exact) |
| C3 | **Abstract S2**: `A=1, C=1, D_block=n'^2` | `n'^2→∞` | `1/n'^2→0` | `κ=1/n'^2` holds, weighted quotient `n'^2 C^2/A=n'^2→∞`; weighted is strictly stronger than M2 without upper bound on `D_block`. `det=n'^2-1`. | `COUNTEREXAMPLE` (`PROVED` exact) |
| C4 | **RP all-to-all Gaussian block/fibre** (earlier working reports §3.2): `A=47/1472`, `D_block=77/1472`, `C²=675/1472²` | `77/1472≈0.05231` (positive) | `1472/77≈19.1169` | Even with `lambda_min(D_block)>0` (bounded fibre margin), `κ=675/3619`, `κ_A=675/69184` are `n'`-independent; M2 and `(W)` fail at large `n'`. Fibre margin alone is not sufficient. | `COUNTEREXAMPLE` (`PROVED` exact) |
| C5 | **1D Ising RP ring** (an earlier working report exact, `C_F=e^{4β}+1` diverges) | not computed here | `C_F` (fibre Poincaré) diverges | Reflection positivity + conditioning on exterior does not give uniform fibre Poincaré `(F)`; only a fibre-Poincaré obstruction (not a computation of `lambda_min(D_block)` here). | `QUOTE`/`PROVED` in report |
| C6 | **2D Z2 exact tori** (this report, 24 rows) | `0.5..2` positive | `0.5..2` | No zero mode on the exact toys; finite-size/geometry/convention sensitive (4×4 base vs site; 8×2 degeneracy). | `NUMERICAL`/`TOY` |
| C7 | **1D Gaussian chaos m≤4** (this report) | `≥1` (product 1; massive `1.0277..1.0636`) | `≤1` (`1` product; `0.9402..0.9730` massive) | No fibre-margin loss in this Gaussian family through m=4; higher chaos moves toward 1; confirms `alpha_D≤C_A^{(A)}` strictly for massive m≥2. | `PROVED` exact m=1, product m≤2; `NUMERICAL` rest |

Additional algebraic fact (`PROVED`, exact): for any block `0⪯S_V⪯D_block`, `alpha_D≤C_A^{(A)}`; equality in the diagonal/no-leakage case. The RP Gaussian C4 and 4×4 base 2D Z2 row (`alpha_D=0.54035 < C_A^{(A)}=0.60798` at `m=0.8`) exhibit the strict gap.

---

## 6. Bottom line, consumer implications, and what is open

1. **What is proved/unconditional here.**
   - Exact operator relation `alpha_D = 1/lambda_min(P L' P|_V) ≤ C_A^{(A)} = 1/lambda_min(S_V)` (`PROVED`).
   - Exact rational fibre margins on the 1D Gaussian `M=8` projector model: product `m=1,2` `lambda_min(D_block)=1`; massive `m=1` `lambda_min(D_block)=117/110` (`alpha_D=110/117`), with rational kernel + PSD certificates (`PROVED`).
   - Numerical `m=3,4` Gaussian values (residuals `≤1.4e-13`), 24 exact-orbit 2D `Z2` toy rows, Wilson strong-coupling `(F)` lower bound `lambda_min(D_block)≥1-alpha_{n'}>0` (`n'≥4, |β_W|<64/357`; exact endpoint `α_4=1`), β=0 gauge-invariant baseline `C_A^{(A)}=n/(n+1)` (`QUOTE`), and vMF Bessel/gap table.
   - Counterexample catalogue C1-C4 (flat-fibre `λ_min=0`; S1/S2; RP Gaussian finite margin but `κ` persistent).

2. **What is refuted as a general statement.**
   - A uniform `lambda_min(D_block)≥λ_0>0` is **false** for general positive gauge-invariant probability laws on the fine torus (C1; `λ_min=0`) and for arbitrary Hilbert-space blocks (S1; `λ_min=1/n'^2→0`).
   - A finite fibre margin alone does **not** imply M2 or weighted coherence (C4: `λ_min=77/1472>0` yet `κ=675/3619` for all `n'`).
   - The vMF/local heat-bath tensorization route cannot prove a uniform fibre margin at weak coupling (loss `N/γ_HB` diverges; no-go).
   - Gauge averaging/compression is an exact identity and cannot repair a zero physical fibre mode (C1).

3. **What remains open for actual 4D SU(2) Wilson.**
   - Uniform `lambda_min(D_block) ≥ λ_0 > 0` and uniform `C_A^{(A)}` for all scales `n'`, torus sizes `L`, and all intermediate non-Wilson tower laws `μ^{(j)}`: **`OPEN`**; proved only in the strong-coupling window `|β_W|<64/357` (`n'≥4`) and at `β_W=0` (via report). No external result in report closes it.
   - Consumer note: dyadic capacity/Schur uses the compression denominator `alpha < lambda_min(D_block)` and the `(W)⇒M2` bound `κ ≤ alpha_D C_wc/n'^2`; report's `alpha` alone is `C_A^{(A)}` and is **not** a substitute for `alpha_D` in these places (though `C_A^{(A)} ≤ C` does imply `alpha_D ≤ C`, so any proved upper bound on `C_A^{(A)}` also bounds `alpha_D`). Report both in future tables.

---

## 7. Reproducibility, files, and labels

All writes confined to `[redacted]/yang-mills/the working archive`.

- `REPORT.md` - this report.
- `src/fibre_margin_gaussian.py` → `logs/fibre_margin_gaussian.log`, `tables/gaussian_fibre_margin.json`: compression `lambda_min(P T P|_V)` and Schur `C_A^{(A)}` for product/massive Gaussian `m=1..4` using cached report operators; pure stdlib; residual diagnostic.
- `src/fibre_margin_exact.py` → `logs/fibre_margin_exact.log`, `tables/gaussian_fibre_margin_exact.json`: exact `Fraction` kernel + PSD certificates (`m=1` product/massive; product `m=2`; massive `m=2` rational search did not close, labelled numerical).
- `src/model.py`, `src/linalg.py`, `src/exact_ops.py`, `src/fastops.py`, `src/reduced_constants.py` - attributed copies of earlier working reports pure-stdlib projector/chaos code (internal campaign code), used read-only as imported modules.
- `src/z2_compression.c` (compiled `src/z2_comp_fast`; C99 stdlib only) - adapted from report `z2_gauge_h2_sitecube.c` with added fibre-compression operator + Lanczos + base-link/site modes; exact orbit enumeration, floating eigensolves.
- `src/run_z2.py` → `logs/z2_fibre_margin.log`, `tables/z2_fibre_margin.csv`: 24 exact-orbit 2D `Z2` rows (4×4 site/base, 8×2 `n'=4` site/base, 4×2 site).
- `src/vmf_wilson_checks.py` → `logs/vmf_wilson_checks.log`, `tables/vmf_wilson_checks.json`: vMF Bessel gap, strong-coupling `1-alpha_{n'}` table, Wilson single-plaquette trial `R_A` table, `N/gap` estimates.
- `src/block_counterexamples.py` → `logs/block_counterexamples.log`, `tables/block_counterexamples.json`: exact rational S1/S2, RP Gaussian, endpoint `α_4=1`, Wilson trial rationals.
- `cache/ops_*.pkl` - read-only copies of report cached float operator matrices (provenance: earlier working reports).

**Label summary.** `PROVED`: operator algebra (`α_D≤C_A^{(A)}`), exact Gaussian rational m=1 and product m≤2 values, strong-coupling `(F)` implication `λ_min(D_block)≥1-α_{n'}>0` (from quoted v7 Thm 118), exact block arithmetic C1-C4, exact endpoint `α_4=1`, β=0 baseline `C_A^{(A)}=n/(n+1)` (`QUOTE`). `PROVED-CONDITIONAL`/`QUOTE`: strong-coupling window validity from v7/H2_LINKED_CLUSTER. `NUMERICAL`: Gaussian m=2..4 massive and m=3,4 product, all 2D `Z2` eigenvalues, vMF/trial tables. `COUNTEREXAMPLE`: C1 (general gauge-invariant uniform bound), C2/C3 (block algebra), C4 (fibre margin alone insufficient). `OPEN`: actual 4D SU(2) Wilson weak-coupling/tuning uniform fibre margin and `C_A^{(A)}`; exact rational massive m=2 certificate; legal-torus 2D scaling; 4D all-chaos Gaussian.

**Credits (external/internal).** Internal campaign inputs: earlier working reports (Gaussian projector code and constants), earlier working reports (2D `Z2` exact-orbit code/tables), report/H2_TENSORIZE (vMF kernel/no-go/flat-fibre counterexample), report/H2_GAUGEPROJ (compression/gauge-orbit identities), report/087/089 (weighted/compression vs Schur algebra and block counterexamples S1/S2/RP Gaussian), report/118 (Gaussian/GM constants), One Cube v7 (quoted strong-coupling `(F)` theorem via H2_LINKED_CLUSTER), report (β=0 baseline via report). External credit as required by report README: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed); KITP statements; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + `balaban-lean`; rStation AI preprints (cite URLs, unrefereed, no explicit licence); `the working archive` survey for external status. No external 4D weak-coupling result is claimed as proved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
