# SMALLTORUS_GAPS - all-flux-sector SU(2) transfer spectra on the 1³ spatial torus, all center twists, certified truncation, and FVC threshold/gap comparison

**Agent report (a candidate result swarm) · Date 2026-12-22 10:05 IST**
**Labels:** `EXACT` = finite algebra/identities and operator inequalities; `NUMERICAL` = quadrature/eigensolver values; `TOY` = finite small-torus truncated Wilson transfer model. **No claim is made about Smith's actual 4D continuum Wilson measure, FVC/E, or weak-coupling tuning.**

---

## 0. Verdict at a glance (`NUMERICAL`/`TOY`, unless marked `EXACT`)

1. **Spectral extension to all flux sectors, all center twists and nmax=4.** On the smallest 4D Wilson slice, spatial torus `1³` (three holonomies `U,V,W`), we extend the truncated gauge-invariant tensor-operator transfer matrix of report to `nmax=4`: basis dimensions `15, 99, 421, 1359` for `nmax=1,2,3,4` (sector dimensions at nmax=4: `285,192,192,192,134,134,134,96`). We compute eigenvalues in **all eight** `Z₂³` center-flux sectors and traces for **all seven** non-trivial center twists at temporal powers `n=1,2,4`.
2. **All exact identities hold to machine precision.** Max residual of the twist/Fourier identity `∑_{k≠0}(1-r_k)=8q/(1+q)` is `3.8e-15`; max residual of the twist-multiplicity identity is `5.6e-16`; all eigenvalues are nonnegative in nmax=2,3,4 through β=2. The `nmax=1` truncation fails globally at β=3,5 (vacuum no longer global top: `Δ_flux=-0.0378,-0.932`, `r_min=-0.130,-0.277`), confirming report.
3. **Sector structure.** Gaps organize by cubic Hamming weight `w=1,2,3`: at β=0.3 (nmax=4, N6) `Δ_w=(2.457450, 4.937249, 7.439633)` with intra-class spreads `≤1.5e-6` (N6; N5 spreads up to `~1e-6-1e-3` at β≥1). The lowest flux level is the 3-fold `w=1` triplet `(100),(010),(001)`; `w=2` double-wraps and `w=3` triple-wraps are non-degenerate and lie below `2Δ_w1`, `3Δ_w1` (mild finite-volume binding), e.g. at β=0.5: `1.877433, 3.788520, 5.734255` vs `2,3×Δ_w1=3.7549,5.6323`.
4. **All seven center twists are resolved.** Cubic classes have distinct twist ratios and distinct FVC twist thresholds:
   `r_111 < r_110 = r_101 = r_011 < r_100 = r_010 = r_001`.
   At small β the deficits are `3:2:1` (β=0.00121545: `1-r = (1.82262,1.21582,0.60828)e-3`). Threshold crossings `r_k=r_min*=(1-q*)/(1+q*)`:
   `β=0.0012169167` (`k=111`), `0.0018239647` (`k=110` class), `0.0036380752` (`k=100` class).
5. **Certified truncation (`EXACT` algebra + `NUMERICAL` evaluation).** Using `T=Dc^{1/2}KDc^{1/2}`, `‖K‖≤e^{3β}`, and the complement `Q` with at least one link label `>nmax`, we bound `μ_e=‖Q T_e Q‖≤e^{3β}max_i c_{n_i^next(e_i)}∏_{j≠i}c_{e_j}`. Then every full top eigenvalue satisfies `λ_P≤λ_F≤(√λ_P+√μ_e)²`, giving rigorous two-sided gap brackets (assuming the exact truncated matrix; quadrature error is separately checked at `~10^{-6}` or better). nmax=4 nmax=3→4 relative shifts are `<6e-5` for `b₁,θ₁` at β≤0.3 and `<3e-4` at β=0.5; nmax=4 certifies `Δ_flux∈[0.134,0.482]`, `Δ₀∈[1.496,1.771]` still positive at β=2. nmax=3→4 shifts of small-β threshold β's are `<10^{-9}`; the zero-flux gap threshold moves only `+5.5e-6` in β.
6. **FVC thresholds vs gap boundary (nmax=4, per-torus `i=0` constants).** Sharp necessary values: `1/548=0.00182482`, `q*=0.0009132425`, `r_min*=0.99817518`, `log(1/q*)=6.998509`, `log(3/q*)=8.097121`, `log(7/q*)=8.944419`, `η*=4.86736e-4`. Crossings:
   - `b₁=1/548`: **β=0.00121556** (first failure of the sharp per-torus package);
   - `θ₁=q*`: **0.00121593**; `θ₁=η*` (uniform sufficient): **0.000648491**;
   - `r_min=r_min*` / `k=111`: **0.00121692**; `Δ_flux=log(3/q*)` (effective 3-fold lowest level): **0.001216916**; the conservative 7-sector bound `Δ_flux=log(7/q*)` crosses much earlier at **0.00052429**;
   - zero-flux gap `Δ₀=log(1/q*)`: **0.14246** (certified bracket `[0.14,0.1425]`); all-sector flux gaps cross `log(3/q*)` at `w=1,2,3`: `0.0012169, 0.067717, 0.24533` (nmax=3/4 agree where brackets resolved) and `log(1/q*)` at `0.003966, 0.114947, 0.3433-0.3462`;
   - two-time trace/twist thresholds in the slice: `θ₂=q*` at **0.0674979**, `θ₄=q*` at **≈0.4383**, `θ₁=1` at **0.6539**.
   Thus with the sharp effective-degeneracy flux-gap bound, the **gap boundary is not earlier than the trace/twist FVC boundary**: `b₁`, `θ₁`, then `r_min`/`Δ_flux(3-fold)` all fail within `1.4e-6` in β, while the neutral gap survives to β=0.1425 (≈117× larger). Using the 7-sector necessary flux bound instead would fail earlier (`5.24e-4`), before the uniform sufficient θ bound.
7. **Agreement/refinement over report and comparison with report.** Our nmax=2 observables match shared report `table_fvc_diagnostics_nmax2.csv` to `≤4.9e-12`; our nmax=4 run reproduces all report threshold crossings and refines the zero-gap crossing from report's coarse linear `0.14263` to `0.142461` (bracket `[0.14,0.1425]`), and resolves all twists/sectors. report's 4D `2⁴/4⁴` strong-coupling crossing is at `β*=0.315279` with flux/twist bounds failing `≈0.3755` and flux-gap `≈0.4309`; its flux/neutral gaps are ≈`2.0-2.2×` ours at common β (length-2 vs length-1 wrapping), and its threshold β's are `~259×` larger (flux gap `~354×` larger) than the `1³` slice. Both finite-volume data show strong ordering and no weak-coupling E/FVC conclusion: the `1³` slice is a `TOY` strong-coupling window where all per-torus necessary bounds hold only for β≲1.2e-3.

---

## 1. Construction and data (`NUMERICAL`/`TOY`)

Spatial torus `1³` (three free link holonomies `U,V,W`; one site; three commutator plaquettes). Temporal gauge transfer operator
\[
T=D_c^{1/2} K D_c^{1/2},\quad (D_c)_{aa}=\prod_{l=1}^3 c_{n_l}(\beta),\quad
c_n=\frac{2I_{n+1}(\beta)}{\beta},\quad
K=\prod_{p}w_\beta(U_p)\ \text{(multiplication)},\quad
w_\beta(g)=e^{\beta x_0(g)}.
\]
Basis: gauge-invariant trivalent tensor-operator singlets with link representation labels `n_i≤nmax` (spin `n_i/2`) and adjoint tensor labels `x_i∈{0,2,…,2n_i}`; the one singlet in each triangle triple `(x₁,x₂,x₃)` is used. Verified `T`-map orthonormality error `4.4e-16` for `n≤4`. Dimensions: `15,99,421,1359` for nmax=1..4 (nmax=4 new here; `su2_transfer_opt4.c` + `build_tables4.py`/`tables4.h`). `T` is block diagonal in `e=(n₁ mod 2,n₂ mod 2,n₃ mod 2)∈Z₂³`; all 8 sectors have positive top eigenvalues.

Deterministic product quadrature over `SU(2)` class/torus angles; grids (`Nt,Nu,Nphi,Nc`): nmax=2 N10 (shared/refit), nmax=3 N8 at β=.05,.1,.2,.3,.5 and β=1, N6 at added β grid (0.001-2.0, 40+ points), nmax=4 N6 at β=.1,.3,.5 and N5 at 30+ other β from .0005 to 2. Eigenvalues: per-sector complex Hermitian blocks realified and diagonalized (cyclic Jacobi in C; validated against report `analyze_transfer.py` to `≤5e-12`).

**Quadrature checks (`NUMERICAL`).** nmax=3 N5 vs N6 at β=0.00121696: `b₁`/`θ`/`r_min` agree to 12 printed digits and `Δ_flux` to `1.9e-13`; at β=0.143605 relative differences are `4.5e-6` (`b₁`), `1.2e-5` (`Δ₀`), `1.9e-6` absolute (`Δ_flux`). N6 is preferred at β=.1,.3,.5 for nmax=4; N5 at other points. N8 vs N6 nmax=3 values are in `data/table_truncation.csv`.

---

## 2. Certified truncation (`EXACT` algebra, `NUMERICAL` numbers)

Let `P` project onto gauge-invariant states with all `n_i≤nmax`, `Q=1-P`, and fix sector `e∈Z₂³`. Since `T=B*B` with `B=K^{1/2}D_c^{1/2}` and `K` is multiplication by `0<W≤e^{3β}`, for the compressed/full pieces:
\[
\|Q T_e Q\|\le \mu_e:=e^{3\beta}\max_{i=1,2,3}\Big[c_{n_i^{\rm next}(e_i)}\prod_{j\ne i}c_{e_j}\Big],
\]
where `n_i^{next}(e_i)` is the smallest integer `>nmax` with parity `e_i`, and the other links sit at their minimal allowed labels `e_j∈{0,1}` (because `c_n` is strictly decreasing and `D_c` is diagonal). For any `k`-th eigenvalues, `λ_k^P≤λ_k^F≤(√λ_k^P+√μ_e)²` for top eigenvalues and `λ_{0,2}^F≤(√λ_{0,2}^P+√μ_0)²` by min-max on `P⊖span(top_P)⊕Q`. Hence for every sector
\[
-\log(U_e/\lambda_0^P)\ \le\ \Delta_e^F\ \le\ -\log(\lambda_e^P/U_0),\qquad U_e=(\sqrt{\lambda_e^P}+\sqrt{\mu_e})^2,
\]
and similarly for `Δ₀` (second vacuum eigenvalue). This is a rigorous truncation bracket for the exact truncated toy matrix; it does not bound quadrature error or the continuum/thermodynamic limit.

Representative nmax=4 certificates (`data/table_certified_gaps.csv`; all-sector table `data/table_sector_certified.csv`):

| β | Δ₀ [lo,hi] rel.width | Δ_flux [lo,hi] rel.width | cert. status vs log(1/q*), log(3/q*), log(7/q*) |
|---:|---|---|---|
| 0.0005 | 18.37957 [18.37957,18.37957] 2.4e-10 | 8.98695 [8.98695,8.98695] 7.3e-10 | pass, pass, pass |
| 0.000649 | 17.85783 [17.85783,17.85783] 4.1e-10 | 8.72605 [8.72605,8.72605] 1.3e-9 | pass, pass, **fail** |
| 0.00121545 | 16.60263 [16.60263,16.60263] 1.5e-9 | 8.09833 [8.09833,8.09833] 4.8e-9 | pass, pass, fail |
| 0.00121696 | 16.60014 [16.60014,16.60014] 1.5e-9 | 8.09709 [8.09709,8.09709] 4.8e-9 | pass, **fail**, fail |
| 0.1 | 7.72790 [7.72771,7.72790] 2.5e-5 | 3.64077 [3.64048,3.64077] 8.0e-5 | pass, fail, fail |
| 0.143605 | 6.98194 [6.98154,6.98195] 5.9e-5 | 3.25909 [3.25848,3.25910] 1.9e-4 | **fail**, fail, fail |
| 0.3 | 5.43780 [5.43584,5.43793] 3.8e-4 | 2.45745 [2.45443,2.45758] 1.3e-3 | fail, fail, fail |
| 0.5 | 4.34630 [4.34006,4.34701] 1.6e-3 | 1.87743 [1.86783,1.87814] 5.5e-3 | fail, fail, fail |
| 1 | 2.89350 [2.86014,2.90140] 1.4e-2 | 1.07857 [1.02829,1.08647] 5.4e-2 | fail, fail, fail |
| 2 | 1.68681 [1.49553,1.77135] 1.6e-1 | 0.39738 [0.13432,0.48193] 8.8e-1 | fail, fail, fail (still positive gaps) |

The tiny-β pass/fail statuses at the bracketing points certify the gap crossings `[0.00121545,0.00121696]` (log 3/q*) and `[0.0005,0.000649]` (log 7/q*), and `[0.14,0.1425]` (zero gap) without relying on the quadrature-sensitive interpolation.

**Trace observables are not covered by the operator-norm bracket**; we report the empirical nmax ladder (`data/table_truncation.csv`). Preferred-grid relative shifts nmax=3→4:

| β | rel b₁ | rel θ₁ | abs r_min | abs Δ_flux | abs Δ₀ | rel z₁ |
|---:|---:|---:|---:|---:|---:|---:|
| 0.1 | 2.1e-6 | 2.1e-6 | 4.8e-9 | 7.1e-9 | 2.1e-7 | 1.25e-4 |
| 0.3 | 5.4e-5 | 5.9e-5 | 3.2e-7 | 1.4e-6 | 1.5e-5 | 1.1e-3 |
| 0.5 | 2.4e-4 | 2.8e-4 | 1.4e-7 | 1.4e-5 | 9.6e-5 | 3.0e-3 |
| 1.0 | 3.5e-4 | 1.3e-3 | 4.5e-4 | 1.6e-3 | 1.6e-2 | 3.0e-3 |
| 2.0 | 8.8e-3 | 1.2e-2 | 3.0e-4 | 3.5e-3 | 3.5e-2 | 3.5e-2 |

Successive-shift ratios nmax2→3 vs nmax3→4 are `~0.01-0.04` at β≤0.5 (`b₁`, `θ₁`), giving an empirical nmax=4 residual estimate `≲10^{-5}` at β≤0.5; neutral-trace `z₁` converges more slowly (new even `n=4` states) but remains `≲0.3%` at β=0.5. Threshold crossings are unaffected at the `10^{-9}` level in small-β; the nmax=2→3 zero-gap crossing shift is `-1.7e-4` in β and nmax=3→4 is `+5.5e-6`.

---

## 3. All-sector gaps and all center twists (`NUMERICAL`/`TOY`, nmax=4 preferred grid)

Selected nmax=4 values (`data/report_tables.md`, full `data/table_all_sectors.csv`, `data/table_twists_n1.csv`):

| β | Δ₀ | Δ_w1 / Δ_w2 / Δ_w3 | b₁ | θ₁ | r_111 | r_110 | r_100 | q/q* | b/b* | Δ₀/log(1/q*) | Δ_flux/log(3/q*) | Δ_flux/log(7/q*) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.0005 | 18.3796 | 8.98695/17.9739/26.961 | 7.5025e-4 | 3.7522e-4 | 0.999250 | 0.999500 | 0.999750 | 0.411 | 0.411 | 2.626 | 1.110 | 1.005 |
| 0.000649 | 17.8578 | 8.72605/17.4521/26.178 | 9.7392e-4 | 4.8712e-4 | 0.999027 | 0.999351 | 0.999675 | 0.533 | 0.534 | 2.552 | 1.078 | 0.9756 |
| 0.00121545 | 16.6026 | 8.09833/16.1968/24.295 | 1.82465e-3 | 9.12881e-4 | 0.99817738 | 0.99878418 | 0.99939172 | 0.9994 | 0.9999 | 2.372 | 1.0001 | 0.9054 |
| 0.00121696 | 16.6001 | 8.09709/16.1943/24.292 | 1.82692e-3 | 9.14017e-4 | 0.99817512 | 0.99878267 | 0.99939097 | 1.001 | 1.001 | 2.372 | 0.9999 | 0.9053 |
| 0.01 | 12.3826 | 5.98648/11.9738/17.962 | 0.0150996 | 0.0075879 | 0.985038 | 0.989976 | 0.994963 | 8.295 | 8.275 | 1.769 | 0.7393 | 0.6693 |
| 0.05 | 9.14111 | 4.35750/8.71910/13.085 | 0.077448 | 0.0397395 | 0.926021 | 0.949463 | 0.974097 | 43.15 | 42.44 | 1.306 | 0.5382 | 0.4872 |
| 0.1 | 7.72790 | 3.64077/7.28961/10.947 | 0.159566 | 0.0841713 | 0.854401 | 0.898198 | 0.946531 | 90.61 | 87.44 | 1.104 | 0.4496 | 0.4070 |
| 0.143605 | 6.98194 | 3.25909/6.52959/9.812 | 0.234700 | 0.127008 | 0.794201 | 0.853294 | 0.921315 | 135.7 | 128.6 | 0.9976 | 0.4025 | 0.3644 |
| 0.3 | 5.43780 | 2.45745/4.93725/7.440 | 0.526603 | 0.315657 | 0.598928 | 0.695555 | 0.824443 | 327.3 | 288.6 | 0.7770 | 0.3035 | 0.2747 |
| 0.5 | 4.34630 | 1.87743/3.78852/5.734 | 0.932542 | 0.651188 | 0.402021 | 0.514850 | 0.695113 | 645.9 | 511.0 | 0.6210 | 0.2319 | 0.2099 |
| 1 | 2.89350 | 1.07861/2.20335/3.381 | 1.92654 | 2.10821 | 0.136324 | 0.217456 | 0.412860 | 1799 | 1056 | 0.4134 | 0.1332 | 0.1206 |
| 2 | 1.68681 | 0.39797/0.82505/1.294 | 3.26368 | 8.44507 | 0.020475 | 0.040243 | 0.128586 | 4641 | 1788 | 0.2410 | 0.0491 | 0.0444 |

All 7 individual sectors and all 7 twists at n=1,2,4 are in the CSV tables; at small β the flux gaps satisfy `Δ_w2≈2Δ_w1`, `Δ_w3≈3Δ_w1`; the `w=1` 3-fold degeneracy is equality to `≤1.4e-6` (nmax4 N6) for β≤0.5, while N5 at β=1,2 shows quadrature-induced cubic spread up to `≈8.8e-4` (reported in `data/table_all_sectors.csv`).

---

## 4. FVC thresholds vs gap boundary

**Per-torus `i=0` sharp necessary numbers** (`FVC_THEOREM.md`, weight `w₀=8`, `D*=2/137`):
`t₀=q*=f^{-1}(1/548)=0.000913242517`, `1/548=0.0018248175`, `r_min*=(1-q*)/(1+q*)=0.9981751815`, `log(1/q*)=6.99850909`, `log(3/q*)=8.09712137`, `log(7/q*)=8.94441923`, `η*=e^{1/2055}-1=4.867364e-4`.

Final nmax=4 crossings (`data/table_thresholds.csv`; brackets are adjacent evaluated β values; linear-in-β interpolation inside bracket):

| criterion | nmax=4 β_cross | bracket | note |
|---|---:|---|---|
| `b₁=1/548` | 0.0012155604 | [0.00121545, 0.00121696] | first sharp per-torus failure |
| `θ₁=q*` | 0.0012159308 | same | |
| `θ₁=η*` (uniform sufficient) | 0.0006484910 | [0.0005,0.000649] | earlier than all sharp bounds |
| `r_min=r_min*` (`k=111`) | 0.0012169167 | [0.00121545,0.00121696] | |
| `r_110=r_min*` / `r_100=r_min*` | 0.0018239647 / 0.0036380752 | [0.00121696,0.002] / [0.002,0.005] | all twist classes |
| `Δ_flux=log(3/q*)` | 0.0012169164 | [0.00121545,0.00121696] | effective 3-fold lowest flux level; coincides with `k=111` |
| `Δ_flux=log(7/q*)` | 0.0005242876 | [0.0005,0.000649] | conservative 7-sector bound; fails earliest |
| `Δ₀=log(1/q*)` | 0.1424607 | [0.14,0.1425] | zero-flux gap boundary |
| `Δ_w1=log(3/q*)` | 0.0012169164 | same | single-wrap |
| `Δ_w2=log(3/q*)` | 0.0677174 | [0.065,0.068] | double-wrap |
| `Δ_w3=log(3/q*)` | 0.24532-0.24574 | [0.2,0.25] | triple-wrap (nmax3 refined 0.24533) |
| `Δ_w1/w2/w3=log(1/q*)` | 0.0039658 / 0.114947 / 0.3433-0.3462 | see table | all-sector gap boundary |
| `θ₂=q*` / `θ₄=q*` / `θ₁=1` | 0.0674979 / ≈0.4383 / 0.6539 | [0.065,0.068] / [0.4,0.45] / [0.6,0.7] | longer-time traces |

**Reading of the boundary order.** With the sharp effective flux-level degeneracy (three single-wrapping sectors; `log(m_f^gap/q*)` with `m_f^gap=3`, matching report/report, not the withdrawn factor-7-only rule), the per-torus FVC boundary is
\[
\beta(b_1)=0.00121556\;<\;\beta(\theta_1)=0.00121593\;<\;\beta(r_{111})=\beta(\Delta_{\rm flux},\text{3-fold})=0.00121692\;\ll\;\beta(\Delta_0)=0.142461.
\]
The flux-gap boundary sits between the `θ₁` and `r_min` crossings and nearly coincides with `r_{111}` because at small β the `k=111` character sees essentially the entire flux trace (all three single-wrap sectors are odd under `k=111`); the conservative 7-sector necessary bound (`log(7/q*)`) instead fails at `0.000524`, before the uniform sufficient trace threshold `0.0006485`. Sector-resolved gap boundaries are wider: `w=2,w=3` flux gaps stay above `log(3/q*)` until `0.0677` and `~0.245`, and the neutral gap until `0.1425`. Thus **no tiny-torus gap boundary precedes the trace/twist boundary in the controlled regime; gap-alone conditions are much weaker and the one sharp coincidence is structural (`k=111` single-wrap dominance)**. This is the `1³` analogue of report's ordering (where the defect/D crossing at `0.3153` is followed by twist/flux `0.3755`, flux-gap `0.4309`, neutral `1.90`).

---

## 5. Comparison with shared results and limitations

- **vs report `TRANSFER_SPECTRUM.md`:** same operator/basis; we add nmax=4, all 8 sectors at nmax=3/4 (report reported sector degeneracy only at nmax=2 and `b₁/Δ_flux` truncation at 5 β points), all 7 twists individually with their distinct thresholds, 40+ β points including small-β and gap-root regions, and rigorous tail brackets. Our nmax=2 diagnostics match shared CSV to `≤4.9e-12`; our small-β thresholds reproduce report's `0.00121556, 0.00121593, 0.00121692, 0.0006485` and refine `Δ₀` crossing from `0.14263` (coarse `[0.1,0.143605]` linear interpolation in report) to `0.142461` (bracket `[0.14,0.1425]`); nmax=3→4 shifts are at the `10^{-9}` level for small-β crossings and `+5.5e-6` for `Δ₀`. report's conclusion (finite-rank truncation and length-1 wrapping obstructions; no path to rigorous FVC from these spectra alone) stands.
- **vs report `SMALL_4D_SPECTRUM.md`:** report treats the `2⁴/4⁴` strong-coupling partition series with leading wrapping loop length 2; its corrected series gives `D₄=2/137` at `β*=0.315279`, flux/twist bounds failing `≈0.3755`, flux-gap `≈0.4309`, neutral `≈1.90`. At common β our nmax=4 `1³` gaps are smaller by factors `2.03-2.23` (flux) and `1.90-1.92` (neutral) because the wrap length is 1 not 2 (e.g. β=0.3: report `Δflux=5.188, Δ₀=10.376` vs our `2.457, 5.438`). The direction of ordering is compatible (loss of flux/twist/gap control as β grows before neutral/zero-flux gap loss), but report's `D` crossing has no direct analogue in the `1³` per-torus package; the `1³` slice fails all per-torus necessary bounds already at β≈1.2e-3 vs report's `0.315-0.431` (≈260-350× larger β), the expected length-squared/volume shift.
- **Limits.** All data are fixed `1³` spatial torus at β∈[5e-4,2], a strong-coupling `TOY` slice; `nmax` truncation is certified only for the exact truncated toy transfer matrix via the operator-norm bracket (quadrature error is checked numerically, not theorem), traces are empirically converged, and `β≥1` is only semi-quantitative (nmax=3→4 b₁ shift `0.9%` at β=2; N5 quadrature cubic spread up to `8.8e-4`). No continuum limit, thermodynamic limit, actual 4D Wilson measure, or Smith `E`/FVC claim is made. Strong-coupling windows/finite-radius caveats of `FLUX_GAP_STRING_TENSION.md`/`TRANSFER_GAP_NUM.md` apply verbatim.

---

## 6. Files and reproduction

**Source (`src/`)**
- `su2_transfer_opt4.c`, `build_tables4.py`, `tables4.h` - nmax≤4 tensor-operator transfer K builder (nmax=3 version copied read-only from report as `su2_transfer_opt3.c`/`tables3.h`).
- `diag_transfer.c` - parse raw K (file or stdin), build `T=Dc^{1/2}KDc^{1/2}`, sector blocks, complex-realified Jacobi eigenvalues, trace sums `n=1,2,4`.
- `analyze_eig.py`, `build_all.py` - all-sector/twist/traces/FVC diagnostics, rigorous tail certificate, threshold crossings.
- `checks.py` - report nmax2 comparison, identities, cubic spreads, T-map orthonormality, quadrature checks.
- `report_tables.py` - compact report tables; `dims.py`, `su2_common.py`.

**Data (`data/`)** - `eig_n{1,2,3,4}*.txt` (processed sector eigenvalue summaries), `table_all_sectors.csv` (all 8 sectors/topratios/gaps + d0/dflux bounds), `table_sector_certified.csv` (all-sector gap brackets), `table_twists_n1.csv` (all 7 twists at n=1,2,4), `table_fvc_full.csv` (b,θ,z,φ,q,r,m identities, pass flags), `table_truncation.csv` (nmax2/3/4 matched β shifts + certificates), `table_certified_gaps.csv`, `table_thresholds.csv`, `report_tables.md`.

**Logs (`logs/`)** - `build_all.log`, `checks.log`.

**Reproduce (bounded):**
```bash
clang -O3 -std=c99 -o src/su2_n3 src/su2_transfer_opt3.c -lm      # nmax≤3 (shared file)
clang -O3 -std=c99 -o src/su2_n4 src/su2_transfer_opt4.c -lm      # nmax≤4
clang -O3 -std=c99 -o src/diag_transfer src/diag_transfer.c -lm
# example nmax=4 N6 point (β=0.1) and nmax=3 N6 (β=0.00121696):
./src/su2_n4 1x1x1 4 6 6 12 6 0.1 | ./src/diag_transfer - > data/eig_n4_N6.txt
./src/su2_n3 1x1x1 3 6 6 12 6 0.00121696 | ./src/diag_transfer - > data/eig_n3_extra_B1.txt
python3 src/build_all.py > logs/build_all.log
python3 src/checks.py > logs/checks.log
python3 src/report_tables.py > data/report_tables.md
```
(Existing shared report raw files were read-only-processed with `diag_transfer` into `data/eig_n1_grid.txt`, `eig_n2_*.txt`, `eig_n3_grid_N8.txt`, `eig_n3_b1_N8.txt`, `eig_n3_convN10_b05.txt`; new nmax=3/4 raw files were streamed through `diag_transfer -` and only eigenvalue summaries retained.)

**Structured summary (`NUMERICAL`/`TOY`).** On the 4D `1³` SU(2) Wilson transfer slice, nmax=1..4 (dims 15,99,421,1359) gives all 8 `Z₂³` flux sectors and all 7 center twists; exact twist/multiplicity identities hold to `≤3.8e-15`, T-maps are orthonormal to `4.4e-16`; nmax=4 reproduces report thresholds and refines `Δ₀=log(1/q*)` to β=0.142461 (`[0.14,0.1425]`). A rigorous operator-norm tail certificate brackets `Δ₀`/`Δ_flux`/all sector gaps (e.g. nmax=4 at β=0.3 `Δ_flux∈[2.45443,2.45758]`, `Δ₀∈[5.43584,5.43793]`), certifies both sides of the `log(3/q*)`, `log(7/q*)`, `log(1/q*)` flux/zero-gap boundaries, and keeps both gaps positive at β=2. All sharp per-torus FVC necessary conditions hold only for β≤0.00121556 (`b₁` first), then `θ₁` (0.00121593), then all `k=111` twist and effective 3-fold `Δ_flux` bounds (0.00121692); conservative 7-sector flux bound fails earlier at 0.0005243; zero-flux gap fails only at 0.14246 (117× later); all twist classes fail at `r_110` 0.001824, `r_100` 0.003638. No actual-Wilson/continuum/FVC proof claim is made; finite-volume toy data confirm the wrapping/truncation obstructions.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
