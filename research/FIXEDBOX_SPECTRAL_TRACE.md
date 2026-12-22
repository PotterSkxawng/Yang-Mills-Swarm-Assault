# Fixed-box spectral trace at the crossover

**Labels:** `PROVED`, `EXACT` (exact finite construction / exact identity), `NUMERICAL`, `TOY` (fixed lattice slice or finite torus, not the principal continuum box), `QUOTE`, `OPEN`. **No claim about actual 4D Wilson `(B_tun)`, `(E)`, or a continuum mass gap is made.**

---

## 0. Verdict at a glance

1. **One-sided spectral certification lemma (`PROVED`).** The character-truncated transfer matrix `T^{(Nmax)}=P_{Nmax} T P_{Nmax}` is a Rayleigh-Ritz compression of the positive compact Wilson transfer operator on the spatial `(1,1,1)` torus. Its **raw** eigenvalues satisfy `μ_k^{(Nmax)} ↑ λ_k` (nondecreasing in `nmax`, bounded above by the full operator). Verified numerically: `nmax 1→2→3` raw interlacement to `1.9×10⁻⁶` relative on 244 resolved eigenvalues; `nmax 3→4` at `β=1` (quadrature `8,8,16,8`) satisfies `μ_k^{(3)} ≤ μ_k^{(4)}` for all 421 matched eigenvalues (`max excess = 0`). Normalized ratios `r_k=λ_k/λ_0` are **not** monotone under compression (counterexample class; empirically `nmax=1` has larger `r_1` than `nmax=4` at `β=1`), so finite-`nmax` normalized traces `X_T` are `NUMERICAL`, not certified lower bounds.

2. **New full-spectrum data at the crossover (`NUMERICAL`/`TOY`).** We generated and diagonalized new full spectra on the 4D `1^3` slice: `nmax=4` (1359 states, 8 flux sectors) at 11 new couplings `β=0.6,0.7,0.8,0.9,1.0,1.1,1.2,1.4,1.6,1.8,2.0` (plus supplied production points `β≤0.5`), `nmax=3` at `β=0.6..2.0`, and `nmax=2` at `β=2.5,3,4,5`. `T_min(β)` (minimum time extent with `X_T≤1/8192`) is nondecreasing: `T_min=3,3,4,5,6,7,7,8,9,10,11,12,15,16,18,21,26` for `nmax=4` at `β=0.05,0.1,0.2,0.3,0.5,0.6,0.7,0.8,0.9,1.0,1.1,1.2,1.4,1.5,1.6,1.8,2.0`. At `β=2`, `nmax=3` and `4` both give `T_min=26` (`nmax=2` gives 25).

3. **Exact triplet threshold law on the slice (`NUMERICAL` identity, `TOY` reading).** Across all 75 spectra with finite `T_min` at `nmax=2,3,4`, and all valid Perron-sector spectra at `nmax=1`,
   \[
   T_{\min}(\beta)=\left\lceil \frac{\log(3/\delta)}{\Delta_{\rm flux}(\beta)}\right\rceil,\qquad \Delta_{\rm flux}=-\log r_{\rm flux,1},\quad \log(3/\delta)=10.109464600,
   \]
   **exactly** (0 mismatches). The threshold functional is reproduced exactly by the vacuum plus the three lowest flux states (rank 3 excited); truncating to rank 1 lowers `T_min` by 0-3, rank 2 by 0-1. Higher neutral/intra-sector towers only affect the rounding boundary (the next distinct flux level sits at `2.02-2.08×Δ_flux` for `nmax=4`, `β∈[0.5,2]`).

4. **Tower growth at fixed trace.** Carrying 50%/90%/99% of the `T=1` excited trace requires `rank 2/3/9` at `β=0.05`, `3/10/34` at `β=0.5`, `4/24/96` at `β=1.0`, and `11/74/284` at `β=2.0` (`nmax=4`, 1358 excited states at `β=2`). This is the quantitative tower-size increase behind the fixed-box crossover.

5. **Character-rank uniformity threshold (`NUMERICAL`, exact Bessel ratios).** The first omitted link character `n_max+1` has weight `c_{nmax+1}/c_0=I_{nmax+2}(β)/I_1(β)`. It reaches 1% at `β=0.494` (`nmax=1`), `1.293` (`nmax=2`), `2.305` (`nmax=3`), `3.515` (`nmax=4`); it reaches 0.1% at `β=0.155, 0.582, 1.212, 1.997`. Thus `nmax=4` is controlled to 0.1% omitted weight through `β=2`, while `nmax=2` is only 1%-controlled to `β=1.29` and its `β=3-5` saturation (`T_min=49,69,72` with `Δ_flux→0.142`) is a truncation artifact, not weak-coupling physics.

6. **Quadrature error separated from rank truncation (`NUMERICAL`).** At `β=1, nmax=4`: `X_1=1.13405 (q5), 1.13659 (q6), 1.13708 (q8)` (`q5` error −0.27%, `q6` error −0.043%); `T_min=10` for all. At `β=2`: `X_1=2.24549 (q5)` vs `2.25834 (q6)` (`−0.57%`); `T_min=26` both; `Δ_flux=0.39738` vs `0.39481` (`0.65%`). Rank-`≥5` eigenvalues are much more quadrature-sensitive (e.g. 8% at `β=1, q5`), which is why the raw-interlacing test was run at `q8`.

7. **Exact 2+1D Z₂ testbed: no L-uniform threshold (`EXACT` construction / `NUMERICAL` traces).** Extending report: `T_min` at `β=0.8` is `46 (2×2), 88 (3×3), 124 (2×3), 311 (2×4)`; at `β=0.9` it is `75, 221, 293, 1096`; at `β=0.85, 3×3` `T_min=143`, and new `3×3` points give `143,186,221,261,332,486` at `β=0.85,0.88,0.90,0.92,0.95,1.0`. In the confined phase the behavior is opposite (`β=0.5`: `T_min(3×3)=6 < T_min(2×2)=10`). The exact principal aspect boxes fail at criticality: `N=1 (2×2,T=1)` never passes for `β≥0.05` (`X≥0.0101`); `N=2 (4×4,T=2)` passes only at strong coupling (`X=9.3×10⁻¹⁰` at `β=0.05`, `5.38×10⁻⁵` at `β=0.2`) and fails at `β=0.3` (`X=1.26×10⁻³`) and above (plateau `≈log 4` in the deconfined phase).

8. **Exact free-rotor and 1+1D SU(2) ring obstructions (`EXACT` formulas / `NUMERICAL` thresholds).** For the 0+1D SU(2) rotor (`L²(SU(2))`, multiplicities `(n+1)²`), `X_T` grows as `(3/2)\log β+0.24` and the threshold `β_*(T)` (where `X_T=1/8192`) grows linearly in `T`: `β_*(8)=1.149, 16→2.614, 32→5.065, 48→7.398, 64→9.715` (`β_*/T≈0.15`). For the exact 1+1D SU(2) Wilson ring of spatial length `L_x`, `X_T=\log\sum_{n\ge0}(c_n/c_0)^{L_xT}` depends only on `A=L_xT`; the threshold `β_*(A)` satisfies `β_*/A≈0.17-0.19` for `A=16..100` (`β_*(16)=3.013, β_*(36)=6.459, β_*(64)=11.139, β_*(100)=17.138`). Minimum time extent grows as `T_min(β,L_x)=⌈A_{\min}(β)/L_x⌉`, with `A_{\min}(5)=28, A_{\min}(10)=58, A_{\min}(20)=118` (`A_{\min}/β≈5.5-5.9`). Quoted continuum free-gluon benchmark `X_free=2.9541078015>c` reproduced to `10⁻⁷`.

9. **Net status (`OPEN` for actual Wilson).** All 4D results are finite-rank, finite-slice `1^3` spectra (`TOY` for the principal `(2s)^3×s` sequence), and the exact low-dimensional results show the obstructions rather than supplying 4D bounds. No a breakthrough claim; actual 4D `(B_tun)`/FVC/E remain open.

---

## 1. Setup and exact finite-box criterion

On a spatial lattice torus with temporal gauge, the Wilson transfer operator is
\[
T_\beta = M_{w_\beta^{1/2}}\,V_\beta\,M_{w_\beta^{1/2}},\qquad w_\beta(g)=e^{\beta x_0(g)},
\]
where `V_β` is the temporal-link convolution with representation eigenvalues `c_n(β)=2I_{n+1}(β)/β` and `w_β` is the product over spatial plaquettes. `T_β` is positive, self-adjoint and trace class (`PROVED`; `QUOTE` earlier working reports). Let `R_β=T_β/\|T_β\|`, eigenvalues `1=r_0≥r_1≥r_2≥…≥0`, and for integer `T≥1`
\[
X_T(\beta):=\log\operatorname{Tr}R_\beta^T=\log\Bigl(1+\sum_{k\ge1}r_k^T\Bigr),\qquad
X_T\le c:=\frac1{8192}=\frac12^{13}
\iff \theta_T:=\sum_{k\ge1}r_k^T\le\delta:=e^c-1.
\]
Numerically `c=1.220703125×10⁻⁴`, `δ=1.220777633836878×10⁻⁴`, `log(1/δ)=9.010852311503`, `log(3/δ)=10.109464600203`. All three are checked in `code/checks.py`.

**Rayleigh-Ritz certification lemma (`PROVED`).** Let `H_{nmax}` be the span of spin-network states with all link labels `≤nmax`, nested in `H`, and `P_{nmax}` the orthogonal projection. Then `T^{(nmax)}=P_{nmax}TP_{nmax}` satisfies, for every `k≥0`,
\[
\mu_k^{(nmax)}\le \mu_k^{(nmax+1)}\le\lambda_k(T),
\]
by the min-max formula (restricting to subspaces of `H_{nmax}` can only lower the max-min value). Hence every raw truncated eigenvalue is a **certified lower bound** for the corresponding full Wilson transfer eigenvalue. What is *not* certified is the normalized ratio inequality `μ_k^{(n)}/μ_0^{(n)}≤λ_k/λ_0`: a compression can shrink `μ_0` relative to `λ_0`, and we observed this numerically (`r_1` at `β=1`: `nmax=1` 0.34386, `nmax=2` 0.33965, `nmax=4` 0.34008). Therefore the trace values below are `NUMERICAL` finite-rank values with quadrature error controlled separately; only raw eigenvalues carry the one-sided `PROVED` bound.

**Exact identities checked on every collected spectrum (`PROVED` algebra; `code/checks.py`):** `X_T` strictly decreases in `T`; purity/convexity `X_{2T}≤2X_T` (i.e. `θ_{2T}≤θ_T²`); rank-`R` truncations satisfy `T_min(rank R)≤T_min(full)` (992 comparisons, 0 failures).

---

## 2. 4D SU(2) `1^3` slice: full spectra and crossover thresholds

### 2.1 Data generated in this work

All generators are the supplied deterministic quadrature codes: `report/src/su2_transfer_n4` for `nmax=4`, `report/src/su2_transfer_opt3` for `nmax=3`, `report/src/su2_transfer_opt` for `nmax=2`; spectra by `report/src/fullspec` (and a copy `code/fullspec_raw.c` that additionally emits raw eigenvalues, used only for the interlacing check). Production files:
- `data/raw_n4_q55105_scan.txt` → `data/n4_q55105_scan_spec.csv`, `data/n4_q55105_scan_raw.csv`: `nmax=4`, order `(5,5,10,5)`, `β=0.6,0.7,0.8,0.9,1.1,1.2,1.4,1.6,1.8,2.0`;
- `data/n4_b1_q55105_spec.csv`, `data/n4_b1_q66126_spec.csv`, `data/n4_b1_q88168_spec.csv`: quadrature ladder at `β=1`;
- `data/n4_q66126_b15_b20_spec.csv`: `nmax=4`, order `(6,6,12,6)` at `β=1.5,2.0` (used as production for those two points; `(5,5,10,5)` retained for the `β=2` comparison);
- `data/n4_q66126_b15_b20_spec.csv` also supplies `nmax=4, β=1.5` (not in the `q5` scan);
- `data/n3_extra_spec.csv`, `data/n3_extra_raw.csv`: `nmax=3` at `β=0.6,0.7,0.8,0.9,1.0,1.2,1.5,2.0`;
- `data/n2_highbeta_spec.csv`: `nmax=2` at `β=2.5,3,4,5`.

Shared earlier working reports full spectra are loaded read-only (`code/analyze_4d.py`).

### 2.2 `nmax=4` full-spectrum summary at the crossover (`NUMERICAL`, `TOY`)

Selected rows of `tables/su2_4d_slice_spectra.csv` (`X_T=log Tr R^T`; `rank p/q/r` = number of excited states carrying 50/90/99% of `θ_1`; `Δ₀` neutral gap; `Δ_flux` lowest flux gap, 3-fold degenerate):

| β | X₁ | X₂ | X₄ | X₈ | T_min | Δ_flux | Δ₀ | rank 50/90/99 |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.05 | 0.03897 | 4.924e-4 | 8.079e-8 | 2.00e-15 | 3 | 4.3575 | 9.141 | 2/3/9 |
| 0.10 | 0.08082 | 2.065e-3 | 1.421e-6 | 6.73e-13 | 3 | 3.6408 | 7.728 | 2/3/11 |
| 0.20 | 0.1726 | 9.037e-3 | 2.713e-5 | 2.45e-10 | 4 | 2.9033 | 6.292 | 2/5/14 |
| 0.30 | 0.2743 | 2.207e-2 | 1.614e-4 | 8.69e-9 | 5 | 2.4575 | 5.438 | 2/7/23 |
| 0.50 | 0.5013 | 7.042e-2 | 1.642e-3 | 8.99e-7 | 6 | 1.8776 | 4.349 | 3/10/34 |
| 0.60 | 0.6234 | 0.1073 | 3.816e-3 | 4.86e-6 | 7 | 1.667 | 3.959 | 3/12/46 |
| 0.70 | 0.7492 | 0.1530 | 7.803e-3 | 2.03e-5 | 7 | 1.488 | 3.632 | 3/14/57 |
| 0.80 | 0.8771 | 0.2077 | 1.446e-2 | 7.01e-5 | 8 | 1.333 | 3.351 | 3/18/67 |
| 0.90 | 1.0060 | 0.2708 | 2.479e-2 | 2.07e-4 | 9 | 1.198 | 3.107 | 3/21/81 |
| 1.00 | 1.1340 | 0.3416 | 3.982e-2 | 5.37e-4 | 10 | 1.0786 | 2.894 | 4/24/96 |
| 1.10 | 1.2609 | 0.4190 | 6.057e-2 | 1.25e-3 | 11 | 0.9727 | 2.704 | 4/27/112 |
| 1.20 | 1.3856 | 0.5020 | 8.787e-2 | 2.66e-3 | 12 | 0.8783 | 2.536 | 5/31/129 |
| 1.40 | 1.6255 | 0.6797 | 0.1643 | 9.57e-3 | 15 | 0.7180 | 2.252 | 6/40/167 |
| 1.50 | 1.7475 | 0.7763 | 0.2160 | 1.686e-2 | 16 | 0.6471 | 2.101 | 7/46/186 |
| 1.60 | 1.8499 | 0.8650 | 0.2701 | 2.683e-2 | 18 | 0.5885 | 2.024 | 7/50/204 |
| 1.80 | 2.0569 | 1.0496 | 0.4014 | 6.167e-2 | 21 | 0.4833 | 1.838 | 9/62/245 |
| 2.00 | 2.2583 | 1.2352 | 0.5562 | 0.12360 | 26 | 0.3948 | 1.640 | 11/74/284 |

(`β=1.5,2.0` use `q6`; the other rows use `q5`. `T_min` is unchanged if `q5` is used at `β=2`.)

### 2.3 `nmax` truncation ladder (`NUMERICAL`; `tables/su2_4d_slice_spectra.csv`)

`T_min(nmax)` is stable within `±1` across `nmax=2,3,4` through `β=2`, and even `nmax=1` agrees through `β=1` before its Perron/sector structure breaks down at `β≥3`. `X₁` itself changes more:

| β | nmax=1: X₁ / T_min | nmax=2: X₁ / T_min | nmax=3: X₁ / T_min | nmax=4: X₁ / T_min |
|---:|---|---|---|---|
| 0.05 | 0.03864 / 3 | 0.03897 / 3 | 0.03897 / 3 | 0.03897 / 3 |
| 0.50 | 0.4606 / 6 | 0.4988 / 6 | 0.5014 / 6 | 0.5013 / 6 |
| 0.70 | 0.6677 / 7 | 0.7422 / 7 | 0.7495 / 7 | 0.7492 / 7 |
| 1.00 | 0.9725 / 10 | 1.1136 / 10 | 1.1349 / 10 | 1.1340 / 10 |
| 1.50 | 1.4272 / 17 | 1.6749 / 16 | 1.7401 / 16 | 1.7475 / 16 |
| 2.00 | 1.7974 / 33 | 2.1083 / 25 | 2.2388 / 26 | 2.2583 / 26 |

- At `β=2`, `|X₁(nmax=3)−X₁(nmax=4)|/X₁=0.86%`, while `T_min` differs from `nmax=2` by one (`25→26`).
- `nmax=1` has no neutral sector and loses positivity (`r_min(1)<0` for twist ratios, vacuum not the global top from `β≥3`; visible in `tables/su2_4d_slice_spectra.csv` where `Δ_flux≤0` appears only in the invalid `nmax=1` rows).
- `nmax=2` at `β=3,4,5` gives `T_min=49,69,72`, `Δ_flux=0.207,0.148,0.142`, `X₁=2.60,2.78,2.81`: the finite rank saturates (`Δ_flux` stalls), so these `β≥3` points are retained only as a truncation diagnostic and **not** extrapolated.

### 2.4 Triplet law and tower truncation (`NUMERICAL`; `tables/su2_4d_slice_spectra.csv`)

For all 75 rows with finite `T_min` at `nmax=2,3,4` (and all valid `nmax=1` rows),
\[
T_{\min}=\Big\lceil \frac{\log(3/\delta)}{\Delta_{\rm flux}}\Big\rceil
\]
exactly; `T_min(rank 3 excited = vacuum + lowest flux triplet) = T_min(full)` on every row. Rank-1 and rank-2 truncated `T_min` lower bounds (selected from `code/analyze_4d.py` output):

| nmax=4 | T_min full | rank 1 | rank 2 | rank 3 | rank 4 | rank 8 |
|---|---:|---:|---:|---:|---:|---:|
| β=0.5 | 6 | 5 | 6 | 6 | 6 | 6 |
| β=1.0 | 10 | 9 | 9 | 10 | 10 | 10 |
| β=1.5 | 16 | 14 | 16 | 16 | 16 | 16 |
| β=2.0 | 26 | 23 | 25 | 26 | 26 | 26 |

The next distinct flux level after the triplet lies at `Δ_flux_next/Δ_flux = 2.018 (β=.5), 2.043 (β=1), 2.069 (β=1.5), 2.084 (β=2)`; the neutral gap `Δ₀` falls from `4.35` at `β=.5` to `1.64` at `β=2`, still about `4.15Δ_flux` at `β=2`. Tower occupation (rank 50/90/99) grows as shown in §2.2; by `β=2`, 50% of the `T=1` excited trace is in the top 11 states and 99% needs 284 of 1358.

### 2.5 Quadrature error and character-rank thresholds

| β=1, nmax=4 | order (Nt,Nu,Nφ,Nc) | X₁ | X₂ | X₄ | X₈ | T_min | Δ_flux | Δ₀ |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| q5 | (5,5,10,5) | 1.13405 | 0.34155 | 0.03982 | 5.365e-4 | 10 | 1.07857 | 2.8935 |
| q6 | (6,6,12,6) | 1.13659 | 0.34253 | 0.04005 | 5.427e-4 | 10 | 1.07717 | 2.8789 |
| q8 | (8,8,16,8) | 1.13708 | 0.34269 | 0.04009 | 5.437e-4 | 10 | 1.07694 | 2.8762 |

At `β=2`: `q5` `X₁=2.24549, Δ_flux=0.39738, T_min=26`; `q6` `X₁=2.25834, Δ_flux=0.39481, T_min=26` (`0.57%` / `0.65%` shifts). Low-lying gaps (`Δ_flux`) are stable to `<0.7%`; high-rank eigenvalues (`rank≥5`) are quadrature-sensitive up to `~8%` at `β=1,q5` and must not be used for pointwise certification.

Character-rank uniformity thresholds (`tables/character_weight_thresholds.csv`; `r=c_{nmax+1}/c_0=I_{nmax+2}/I_1`):

| nmax | omitted label | β(r≤0.1) | β(r≤0.01) | β(r≤10⁻³) | r at β=2 |
|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 6.143 | 0.4936 | 0.1550 | 0.1337 |
| 2 | 3 | 3.292 | 1.2933 | 0.5817 | 3.19e-2 |
| 3 | 4 | 5.281 | 2.3051 | 1.2122 | 6.18e-3 |
| 4 | 5 | 7.686 | 3.5149 | 1.9973 | 1.01e-3 |

Thus `nmax=4` is the first truncation that keeps the omitted character weight at/below `10⁻³` through `β≈2.0`; `nmax=3` reaches that only at `β≤1.21`. This is a sharp uniformity threshold in `n` for fixed-box character methods.

---

## 3. Exact 2+1D Z₂ gauge testbed

Using the attributed report `z2t.c` transfer code (`code/z2t_W32_32.c`, compiled to `code/z2t`), we extended the exact 2+1D Z₂ traces: `2×2` and `2×3` to `T=1024`, `3×3` to `T=1536` at `β=0.85,0.88,0.90,0.92,0.95,1.0`, and `2×4` to `T=2048` at `β=0.74..1.0`. `code/analyze_z2.py` merges these with the shared report tables (`tables/z2_tmin_extended.csv`). Trace construction is exact finite-dimensional (dimension `2^{LxLy+1}`); eigenvalue/trace values are double-precision (`NUMERICAL`); the `2×2,β=0.2` check reproduces report `X(2)=6.21921×10⁻³, X(4)=9.83253×10⁻⁶` (`code/checks.py`).

**`T_min(β; box)` (minimum `T` with `X_T≤1/8192`; `>` means no crossing within available `T`):**

| box | .1 | .2 | .3 | .5 | .6 | .7 | .76 | .8 | .85 | .9 | 1.0 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2×2 | 3 | 4 | 5 | 10 | 16 | 27 | 38 | 46 | 59 | 75 | 118 |
| 2×3 | 3 | 4 | 5 | 10 | 20 | 49 | 86 | 124 | 193 | 293 | 639 |
| 2×4 | 3 | 4 | 5 | 11 | 24 | 80 | 182 | 311 | 594 | 1096 | >2048 |
| 3×3 | 2 | 3 | 3 | 6 | 12 | 31 | 59 | 88 | 143 | 221 | 486 |

Additional points: `2×2` at `β=1.2, 1.5`: `T_min=281, 965`; `2×3` at `β=1.2`: `>1024`; `2×4` at `β=0.82`: `405`; `3×3` at `β=0.88, 0.92, 0.95`: `186, 261, 332`. Near-critical finite-size crossing quoted from report: `β_c≈0.7557` (`L=3,4` gaps); in the confined phase `T_min` at fixed `β` can *decrease* with square `L` (`β=.5`: `2×2→10, 3×3→6`), while at critical/deconfined couplings it grows with area (`β=.8`: `46,88,124,311`; `β=.9`: `75,221,293,1096`). There is **no monotone-in-`L` fixed-box threshold**.

**Principal aspect `N=1 (2×2,T=1)` vs `N=2 (4×4,T=2)` (`QUOTE`/exact report table):** `N=1` has `X=0.01007` at `β=0.05`, `0.1732` at `0.2`, `1.409` at `1.0` - never passes (`X≫c`). `N=2` passes only at strong coupling: `X=9.29×10⁻¹⁰` (`β=.05`), `2.31×10⁻⁷` (`.1`), `5.38×10⁻⁵` (`.2`); fails at `.3` (`1.259×10⁻³`), `.5` (`0.0912`), `.8` (`1.518`), and approaches `log 4=1.386` at `β≥1.2` (topological degeneracy). At the critical point a fixed-aspect principal sequence cannot satisfy `(B°)`.

**Uniformity threshold reading:** for each box and `T`, `β_max(T;L)` grows roughly linearly with `T` at fixed box in the deconfined regime (`2×2`: `T=64→β≤0.85`, `T=128→β≤1.0`, `T=512→β≤1.2`), while larger/thinner boxes can be worse (`2×4`: `T=64→β≤0.6`, `T=512→β≤0.82`); this is the exact 2+1D analogue of the rotor/ring linear-time threshold and a concrete no-extrapolation warning for 4D fixed-box spectra.

---

## 4. Exact rotor and 1+1D SU(2) ring obstructions

`code/exact_testbeds.py` (pure stdlib, logs in `logs/exact_testbeds.log`).

### 4.1 0+1D SU(2) rotor / free group heat kernel

On `L²(SU(2))` the single-link temporal convolution has eigenvalues `c_n(β)` with Peter-Weyl multiplicity `(n+1)²`. Setting `r_n=c_n/c_0=I_{n+1}(β)/I_1(β)` (`r_0=1`),
\[
X_T^{\rm rotor}(\beta)=\log\sum_{n\ge0}(n+1)^2 r_n(\beta)^T .
\]
`X_T` grows without bound as `β→∞` for every fixed `T`; `X_1−(3/2)\log β = 0.265,0.245,0.235` at `β=10,20,40` (towards a constant `≈0.20`). Threshold `β_*(T)` where `X_T=c` (`tables/rotor_su2_thresholds.csv`):

| T | 1 | 2 | 3 | 4 | 6 | 8 | 12 | 16 | 24 | 32 | 48 | 64 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| β_* | 1.221e-4 | 0.02210 | 0.12508 | 0.29841 | 0.72232 | 1.14891 | 1.92318 | 2.61398 | 3.87215 | 5.06453 | 7.39813 | 9.71527 |

For `T≥8`, `β_*/T≈0.144-0.163`: a fixed box can satisfy `X_T≤c` only for `β≲0.15T`; as `β→∞`, required `T` grows linearly. This is the exact reduced-model version of the toron-rotor obstruction (`QUOTE` BTUN_SUFFICIENT/PRINCIPAL_BOX_ATTACK rotor formula).

### 4.2 1+1D SU(2) Wilson ring (exact finite-area formula)

For a spatial ring of length `L_x` and time extent `T`, the exact Wilson partition function is `Z_{L_x,T}=\sum_{n\ge0}(c_n/c_0)^{L_xT}` (report exact character transfer; `QUOTE`/validated to `10⁻¹⁴` against shared 2D data). Hence
\[
X_{L_x,T}(\beta)=\log\sum_{n\ge0} r_n(\beta)^{A},\qquad A=L_xT.
\]
The threshold area `A_*(β)` where `X_A=c` (`tables/su2_1p1d_area_thresholds.csv`) gives `β_*(A)/A≈0.1059 (A=4), 0.1803 (A=9), 0.1883 (A=16), 0.1794 (A=36), 0.1740 (A=64), 0.1714 (A=100)`. Equivalently `A_min(β)=3,3,4,4,5,6,7,9,11,16,28,58,118` at `β=0.05,0.1,0.2,0.3,0.5,0.7,1.0,1.5,2.0,3.0,5.0,10,20`; for large `β`, `A_min/β=5.50,5.60,5.80,5.90` at `β=2,5,10,20` (near `5.8-5.9`). Minimum time extent `T_min(β,L_x)=⌈A_min(β)/L_x⌉` (`tables/su2_1p1d_tmin.csv`): e.g. at `β=2` `(L_x=1,2,4,8) → (11,6,3,2)`; at `β=10 → (58,29,15,8)`; at `β=20 → (118,59,30,15)`. Thus the exact 1+1D Wilson theory already exhibits the same linear-in-`β` time/area requirement at weak coupling, with no continuity issue: for any fixed `(L_x,T)`, `X` crosses `c` at finite `β_*(L_xT)` and fails above it.

### 4.3 Free-gluon continuum benchmark

The quoted massless transverse-gluon value (`QUOTE` PRINCIPAL_BOX_ATTACK) is reproduced by direct summation:
\[
X_{\rm free}=6\sum_{n\in\mathbb Z^3\setminus\{0\}}-\log(1-e^{-\pi|n|})=2.9541078015>c=1.2207\times10^{-4},
\]
independent of coupling. Combined with the rotor/ring formulas this shows the weak-coupling/free end can never satisfy `(B°)` without a nonperturbative gap; at fixed finite lattice box the exact rotor and ring traces both grow with `β`, and their required `T` diverges linearly.

---

## 5. Uniformity-threshold ledger

| Sector / variable | Threshold identified | Evidence |
|---|---|---|
| 4D `1^3`, time extent | `T_min=3,4,5,6,7,8,9,10,12,16,21,26` at `β=0.05,0.2,0.3,0.5,0.6,0.8,0.9,1.0,1.2,1.5,1.8,2.0` (`nmax=4`) | §2.2, `tables/su2_4d_slice_spectra.csv` |
| 4D `1^3`, flux/tower | `T_min=⌈log(3/δ)/Δ_flux⌉` exactly on 75/75 spectra; rank-3 (vacuum+triplet) gives exact `T_min`; next flux level `2.02-2.08 Δ_flux` | §2.4, checks |
| 4D `1^3`, character rank | omitted weight `r=c_{nmax+1}/c_0`: ≤1% needs `nmax≥2,3,4` for `β≤1.29,2.31,3.51`; ≤0.1% needs `nmax≥2,3,4` for `β≤0.58,1.21,2.00` | §2.5, `tables/character_weight_thresholds.csv` |
| 4D `1^3`, rank truncation | `T_min` shift ≤1 across `nmax=2..4` up to `β=2`; rank 1 underestimates by 0-3, rank 3 exact | §2.3-2.4 |
| 4D `1^3`, tower size | rank 50/90/99% of `θ₁`: `2/3/9` (`β=.05`) → `4/24/96` (`β=1`) → `11/74/284` (`β=2`) | §2.2 |
| 4D `1^3`, quadrature | `q5` `X₁` error −0.27% (`β=1`), −0.57% (`β=2`); `T_min` unchanged at `β=1,2`; rank≥5 eigenvalues up to 8% at `q5,β=1` | §2.5, `tables/su2_4d_quadrature_b*.csv` |
| 2+1D Z₂, `L` | confined `β=.5`: `T_min(3×3)=6<10=T_min(2×2)`; deconfined `β=.8`: `46,88,124,311`; `β=.9`: `75,221,293,1096` - no `L`-monotonicity | §3, `tables/z2_tmin_extended.csv` |
| 2+1D Z₂, principal boxes | `N=1 (2×2,T=1)` never passes (`X≥0.0101`); `N=2 (4×4,T=2)` passes only `β≤0.2`, fails at `β=0.3` and above; deconfined plateau `log 4` | §3, report table |
| exact 0+1D rotor | `β_*(T)/T≈0.15` for `T≥8`; `X_T(β)→(3/2)\log β+0.24`; fixed `T` fails above `β_*≈0.15T` | §4.1, `tables/rotor_su2_*.csv` |
| exact 1+1D SU(2) ring | `β_*(A)/A≈0.17-0.19` for `A≥16`; `A_min(β)/β≈5.5-5.9`; `T_min=⌈A_min/L_x⌉` | §4.2, `tables/su2_1p1d_*.csv` |
| free-gluon end | `X_free=2.9541>c` independent of coupling; free-rotor/ring weak-coupling growth forces nonperturbative gap | §4.3 |

**No-extrapolation conclusion (`PROVED`/`NUMERICAL` observations):** (i) fixed-`T` boxes fail above a finite `β` in every computable testbed (4D slice, 2+1D Z₂, 1+1D SU(2), rotor); (ii) `L`-dependence is non-monotone across phases; (iii) finite `nmax` normalized traces can shift either way and saturate at high `β` (`nmax=2, β≥3`); (iv) the 4D `1^3` slice is not the principal spatial `(2Ns)^3` torus. Any actual-Wilson `(B_tun)`/FVC proof must therefore supply a box moving with `β` plus a uniform-in-`N` nonperturbative gap/tower bound (OPEN).

---

## 6. Connections to openings and next steps

- Directly extends **earlier working reports** (`FULL_SPECTRUM`, `TN_TRANSFER`) from `β≤0.5` to the crossover `β≤2` at `nmax=4`, with quadrature error control and the exact triplet/rank-3 law.
- Connects to **report / report toron potential**: the rotor/ring linear-`β` obstruction quantifies the weak-coupling `X→+∞` statement at finite volume and shows why the good box must be at `β_eff=O(1)` with a nonperturbative holonomy potential.
- Connects to **report / LOWDIM_SCALING** exact 2+1D Z₂: no `L`-uniform threshold; the confined/deconfined crossover is explicit; 2+1D SU(2) remains truncated/truncation-limited as in report.
- Next steps (OPEN): rigorous interval tail bound for character truncation beyond Rayleigh-Ritz (`T^{(n)}` upper bound or certified Perron eigenvalue); `2×1×1` spatial tori / twisted sectors at `nmax=3-4`; larger 4D Z₂/SU(2) testbeds; coupling the exact 2+1D Z₂ thresholds to a 4D finite-size scaling ansatz; quantifying the FVC vs `(B°)` gap on the same `nmax=4` data.

---

## 7. Reproduction, files, checks

From the working archive:

```sh
python3 code/exact_testbeds.py > logs/exact_testbeds.log
python3 code/analyze_4d.py     > logs/analyze_4d.log
python3 code/analyze_z2.py     > logs/analyze_z2.log
python3 code/checks.py         > logs/checks.log     # 20 checks, 0 failures
```

Generators used for the new raw files (already saved; logs in `logs/`):
```sh
../report/src/su2_transfer_n4 1x1x1 4 5 5 10 5 0.6 0.7 0.8 0.9 1.1 1.2 1.4 1.6 1.8 2.0 > data/raw_n4_q55105_scan.txt
../report/src/su2_transfer_n4 1x1x1 4 6 6 12 6 1.5 2.0 > data/raw_n4_q66126_b15_b20.txt
../report/src/su2_transfer_opt3 1x1x1 3 8 8 16 8 0.6 0.7 0.8 0.9 1.0 1.2 1.5 2.0 > data/raw_n3_extra.txt
../report/src/su2_transfer_opt 1x1x1 2 10 10 20 10 2.5 3.0 4.0 5.0 > data/raw_n2_highbeta.txt
../report/src/fullspec <raw> <spec.csv>   # code/fullspec_raw emits eig_raw too
```

Key files: `REPORT.md`; `code/{exact_testbeds.py,analyze_4d.py,analyze_z2.py,checks.py,z2t_W32_32.c,fullspec_raw.c}`; `tables/{su2_4d_slice_spectra.csv,su2_4d_quadrature_b1.csv,su2_4d_quadrature_b2.csv,character_weight_thresholds.csv,z2_tmin_extended.csv,rotor_su2_table.csv,rotor_su2_thresholds.csv,su2_1p1d_area_thresholds.csv,su2_1p1d_tmin.csv}`; `data/` (new raw/spectra); `logs/` (generation, analysis, checks logs: **20 checks, 0 failures**).

**Labels final:** the Rayleigh-Ritz lemma, exact finite-matrix identities, exact 0+1D rotor / 1+1D SU(2) / 2+1D Z₂ constructions are `PROVED`/`EXACT`; the 4D `1^3` spectra, 2+1D Z₂ trace values, exact-model threshold roots and all scaling tables are `NUMERICAL`; the 4D slice readings are `TOY` for the principal continuum box; actual 4D Wilson `(B_tun)`/FVC/E remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
