# Cross-parameter interpolation constants for gauge-invariant alias blocks on small tori

**Labels used:** `NUMERICAL`, `CONJECTURE` only.

---

## 0. Verdict at a glance

1. **Model and scope (`NUMERICAL`).** I evaluate the exact finite-dimensional first-chaos (linearized weak-coupling SU(2) = gauge-invariant lattice Maxwell) alias blocks for the straight-path block map `c_{y,μ}=1/2(A_{2y,μ}+A_{2y+2e_μ,μ})` and the gauge-covariant cube-average comparator. This is the archived exact tree-level SU(2) block-average ; it is **not** the nonlinear SU(2) Wilson optimum. Smallest 4D legal torus is `L=8` (`M=16`, `n=2`, `n'=4`); `d=2,3` families and a fixed-`L=20` 2D family supply the `n`-scaling data.
2. **Exact block invariants used (`NUMERICAL` finite algebra).** For each coarse momentum `K`, the alias block is `tV+uΨ≼Φ`, `t=1/C_A`, `u=1/C_B`. Put
   \[
   A=\Phi^{-1/2}V\Phi^{-1/2},\quad B=\Phi^{-1/2}\Psi\Phi^{-1/2},\quad
   \alpha_K=\|A\|,\quad \beta_K=\|B\|,\quad \delta_K^2=\|B^{1/2}AB^{1/2}\|.
   \]
   These are exactly `α=||J_A||²`, `β=||J_B||²`, `δ²=||J_AJ_B^*||²` of `H2_INTERPOLATION`. The exact Pareto constant is `C_B^min(K;C_A)=λ_max(Ψ,Φ−C_A^{-1}V)`; the scalar cross-parameter and triangle bounds are `C_B^G=β+δ²/(C_A−α)` and `C_B^T=β/(1−α/C_A)`.
3. **4D `L=8,n=2` results (`NUMERICAL`).**

   | map | `α` (orbit) | `β` (orbit) | `δ` (orbit) | `ρ_glob=δ/√(αβ)` |
   |---|---:|---:|---:|---:|
   | straight path | `47.18606535` `(0,0,0,1)` | `1.689354047` `(0,0,0,1)` | `8.714914277` `(0,0,0,1)` | `0.9761036` |
   | cube average | `3.726282189` `(0,0,0,4)` | `1.385845745` `(0,0,4,4)` | `0.539515747` `(0,0,0,2)` | `0.2374154` |

   Straight-path frontier at `C_A=48,50,100`: exact `C_B^min = 94.995544, 28.678372, 3.1273755`; scalar-Gram `95.001183, 28.679935, 3.1274164`; triangle `99.625927, 30.017649, 3.1986900`. Thus the Gram bound is within `0.004-0.006%` of exact here. Cube frontier at `C_A=4,10`: exact `1.3858457` (flat at the corner `β` block), Gram `2.44927, 1.43224`, triangle `20.2522, 2.20897`; Gram removes 94-97% of the triangle excess but is not sharp.
4. **Extremal families (`NUMERICAL`).**
   - **Straight path:** the low-axial family `K_j=(0,…,0,j)` dominates; `j=1` simultaneously maximizes `α,β,δ,ρ`. In 4D the top four `α` modes are `(0,0,0,1) 47.19`, `(0,0,1,1) 22.68`, `(0,1,1,1) 14.71`, `(0,0,0,2) 10.83`; `δ` follows the same order. In `d=3` the same axial `j=1` orbit dominates; in `d=2` small `n=2,3` split `β` to the corner `(L/2,L/2)` while `α,δ` remain at `(0,1)`; for `n≥4` all three are at `(0,1)`.
   - **Cube average:** extrema split into three distinct orbits: `α` at axial Nyquist `(0,…,0,L/2)`, `β` at full corner `(L/2,…,L/2)`, `δ` in a low/intermediate axial band (`(0,0,0,2)` in 4D, broad low-momentum band at larger `d=2`). The global Gram bound mixes three different oscillatory modes; this is why its cone ratio is much tighter than the local `δ/√(αβ)` (local max `0.4202` in 4D at `(0,0,0,2)` but global `ρ=0.2374`).
   - **Abstract sharp family:** for two rank-one aligned forms the scalar-Gram inequality is exact (`34/25` rational check); for multirank commuting forms strictness occurs (`exact 4/3 < Gram 3/2 < triangle 2`). The 4D straight-path block behaves nearly rank-one aligned; cube blocks do not.
5. **Fractional interpolation (`NUMERICAL`).** For `θ∈{1/4,1/2,3/4}`, `C_θ=||Ψ^{θ/2}Φ^{-θ/2}||² ≤ β^θ` (Stein/Löwner-Heinz) holds on every tested block. The ratio `C_θ/β^θ` is `0.893-0.998` on 4D path representatives and `0.990-1.000` on 4D cube representatives: the fractional bound is nearly sharp and, as `H2_INTERPOLATION` states, provides no additive `C_B` control by itself.
6. **Scaling `δ∼n^{-p}` (`NUMERICAL`; extrapolation `CONJECTURE`).** Log-log fits (OLS `±` standard error; bracket is range of adjacent secant slopes):

   | protocol | `d` | map | `n` range | `p` in `δ∼n^{-p}` | `2p` in `δ²∼n^{-2p}` | local slope range |
   |---|---:|---|---:|---:|---:|---|
   | moving `L=2n+4` | 2 | path | 2-8 | `1.010 ± 0.021` | `2.021` | `0.861-1.091` |
   | moving `L=2n+4` | 2 | cube | 2-8 | `1.552 ± 0.036` | `3.104` | `1.292-1.737` |
   | moving `L=2n+4` | 3 | path | 2-4 | `0.946 ± 0.041` | `1.892` | `0.889-1.037` |
   | moving `L=2n+4` | 3 | cube | 2-4 | `1.378 ± 0.068` | `2.755` | `1.283-1.528` |
   | fixed `L=20` | 2 | path | 2-8 | `1.677 ± 0.035` | `3.353` | `1.443-1.832` |
   | fixed `L=20` | 2 | cube | 2-8 | `1.547 ± 0.034` | `3.095` | `1.292-1.773` |

   Every measured exponent is well above the conservative conditional input `δ∼n^{-1/2}` (`δ²∼n^{-1}`) of `H2_INTERPOLATION`; in these first-chaos small-torus ranges `δ²` decays at least roughly as `n^{-1.9}` (path, moving) and `n^{-2.8}`-`n^{-3.4}` (cube/fixed-L). Extrapolating a uniform `p≥1/2` (or `p≳0.9` for path) to all `n` and nonlinear SU(2) is **`CONJECTURE`**, not proved.
7. **Error and limits (`NUMERICAL`).** All block algebra is double precision, not interval-certified. Exact `Fraction` checks give the rational examples above; 2D eigenvector residuals are `≤1.8×10^{-15}`, projection residuals `≤4.2×10^{-16}`, and all stored Gram/triangle values satisfy `≥` exact (`0` violations over 34 scaling rows and 15 4D `C_A` entries). 4D `δ` is the maximum over 10 path / 14 cube candidate orbits selected from all 70 report `α,β` rows (top `α,β` plus low-axial/corner modes); 2D/3D `δ` scans all momentum orbits. No claim is made on nonlinear SU(2) Wilson or a uniform all-chaos proof.

---

## 1. Finite-dimensional definitions

The block conventions are those of `MAXWELL_ALIAS_TWOLOOP.md`:
\[
\Phi_K=\bigoplus_\nu \hat k_\nu^2 B_f(k_\nu)^*q_{n'}(k_\nu)B_f(k_\nu),\quad
V_K=I-M_K^*C_{c,\mathrm{tr}}(K)^+M_K,\quad
\Psi_K=M_K^*C_{c,\mathrm{tr}}^+q_n^{A_c,g}(K)C_{c,\mathrm{tr}}^+M_K .
\]
With `A=Φ^{-1/2}VΦ^{-1/2}`, `B=Φ^{-1/2}ΨΦ^{-1/2}`,
- `α_K=λ_max(A)=C_A^{min}(K)`,
- `β_K=λ_max(B)=C_B^{inf}(K)`,
- `δ_K²=λ_max(B^{1/2}AB^{1/2})`,
- exact `C_B^{min}(K;C_A)=λ_max(Ψ,Φ−C_A^{-1}V)` for `C_A>α_K`.

The two scalar interpolation estimators are
\[
C_B^{G}(C_A)=\beta_K+\frac{\delta_K^2}{C_A-\alpha_K},\qquad
C_B^{T}(C_A)=\frac{\beta_K}{1-\alpha_K/C_A}\qquad (C_A>\alpha_K),
\]
and globally one takes the corresponding maxima over `K` (`α=max_K α_K`, `β=max_K β_K`, `δ=max_K δ_K`); the exact global constant is `max_K C_B^{min}(K;C_A)`. Because `δ²≤αβ`, `C_B^G≤C_B^T`. In every numerical row the ordering observed is
`exact ≤ global Gram ≤ triangle`,
with equality of exact and Gram on aligned rank-one-dominated blocks. The scalar-Gram bound is therefore a usable improvement over the triangle bound, but it is not an identity for multirank blocks; the rational diagonal example `A=diag(1,1/2),B=diag(1/2,1)` at `C_A=2` gives `exact 4/3 < Gram 3/2 < triangle 2`.

Fractional Stein/Löwner-Heinz interpolation was checked directly via
\[
C_\theta(K)=\|\Psi_K^{\theta/2}\Phi_K^{-\theta/2}\|^2,\qquad
C_\theta(K)\le \beta_K^\theta .
\]

---

## 2. Smallest 4D torus (`d=4,L=8,M=16,n=2,n'=4`)

All 70 coarse-momentum hypercubic orbits have `α,β` in the report table. I recomputed `δ` and fractional constants on candidate sets containing the top `α`, top `β`, and forced low-axial/corner orbits (`10` path candidates, `14` cube candidates).

### 2.1 Global cross-parameter constants (`NUMERICAL`)

| map | `α` (`K`) | `β` (`K`) | `δ` (`K`) | `ρ_glob` | local max `δ/√(α_Kβ_K)` |
|---|---:|---:|---:|---:|---:|
| path | `47.18606535` `(0,0,0,1)` | `1.689354047` `(0,0,0,1)` | `8.714914277` `(0,0,0,1)` | `0.9761036` | `0.9761036` at same |
| cube | `3.726282189` `(0,0,0,4)` | `1.385845745` `(0,0,4,4)` | `0.539515747` `(0,0,0,2)` | `0.2374154` | `0.4202019` at `(0,0,0,2)` |

Top path `α`: `47.186 (0,0,0,1)`, `22.681 (0,0,1,1)`, `14.713 (0,1,1,1)`, `10.829 (0,0,0,2)`, `10.625 (1,1,1,1)`. Top path `δ`: `8.715, 5.262, 3.643, 2.714, 2.645` in the same order.
Top cube `α`: `3.726 (0,0,0,4)`, `3.485 (0,0,0,3)`, `3.473 (0,0,1,4)`, `3.270 (0,0,1,3)`, `3.259 (0,1,1,4)`. Top cube `δ`: `0.5395 (0,0,0,2)`, `0.4678 (0,0,0,1)`, `0.4603 (0,0,0,3)`, `0.4255 (0,0,1,3)`, `0.3958 (0,1,1,3)`.

### 2.2 Exact frontier vs Gram vs triangle (`NUMERICAL`)

```
path:
 C_A      exact C_B^min      Gram C_B^G      triangle C_B^T     worst K
 48       94.9955443          95.0011830      99.6259273         (0,0,0,1)
 50       28.6783715          28.6799350      30.0176489         (0,0,0,1)
 55       11.4086245          11.4091347      11.8908689         (0,0,0,1)
 60        7.6161898           7.6164742       7.9102357         (0,0,0,1)
 80        4.0038286           4.0039113       4.1186260         (0,0,0,1)
 100       3.1273755           3.1274164       3.1986900         (0,0,0,1)
 200       2.1863549           2.1863619       2.2109948         (0,0,0,1)
 500       1.8570814           1.8570824       1.8653954         (0,0,0,1)

cube:
 C_A      exact C_B^min      Gram C_B^G      triangle C_B^T     worst K
 3.8       1.3858457           5.3343792      71.4374687         (0,0,4,4)
 4         1.3858457           2.4492666      20.2521822         (0,0,4,4)
 5         1.3858457           1.6143714       5.4401600         (0,0,4,4)
 6         1.3858457           1.5138639       3.6570389         (0,0,4,4)
 8         1.3858457           1.4539544       2.5941736         (0,0,4,4)
 10        1.3858457           1.4322420       2.2089705         (0,0,4,4)
 20        1.3858457           1.4037321       1.7031704         (0,0,4,4)
```

The cube exact constant is flat at the corner `(0,0,4,4)` value `β`; its `C_A`-extremizer at `(0,0,0,4)` has `δ≈6.9×10^{-9}` (coarse/fibre orthogonal at the soft mode), so it does not force a large finite-`C_A` partner. This is why the worst exact `C_B` stays at the corner while the scalar Gram mixes in the `(0,0,0,2)` leakage.

### 2.3 Fractional interpolation (`NUMERICAL`)

`table_4d_frac.csv`: on the 4D path `C_θ/β^θ` ranges `0.8934-0.9980` (extremal block `(0,0,0,1)`: `0.9267, 0.9322, 0.9619` at `θ=1/4,1/2,3/4`); on the cube it ranges `0.9898-1.0000`. The fractional-power/Löwner-Heinz bound is nearly sharp on these blocks.

---

## 3. Extremal families and interpolation quality across small tori

### 3.1 Straight-path map

- `d=4`: low-axial orbit `(0,0,0,1)` is the unique extremizer of `α,β,δ,ρ`; the next modes are axial-to-diagonal mixed orbits. Global `ρ=0.976`, so scalar-Gram is tight.
- `d=3`, moving `L=2n+4`: `(0,0,1)` dominates all metrics at `n=2,3,4`; `ρ_glob` runs `0.956,0.919,0.876`.
- `d=2`: at `n=2`, `α,δ` at `(0,1)` and `β` at corner `(4,4)`; from `n=3` onward one axial orbit dominates (`n=3` `(0,1)` for `α,δ`, `(1,1)` for `β`); for `n≥4` all at `(0,1)`. Exact and Gram agree to displayed precision (`n≥4` moving, `n≥3` fixed-L `L=20`), while triangle is 1.6-2.6× larger.
- Fixed `L=20`, `d=2`: `δ` decreases from `6.366` (`n=2`) to `0.6346` (`n=8`), and `α` from `47.53` to `1.418`; the exact/Gram agreement starts at `n=4` (at `n=2,3` the global Gram is only `6-0.3%` above exact).

### 3.2 Gauge-covariant cube average

Three separate extremal orbits appear throughout `d=2,3,4`:
- `α` at `K=(0,…,0,L/2)` (axial Nyquist): `2.748` (`d=2,n=2`), `3.236` (`d=3,n=2`), `3.726` (`d=4,n=2`);
- `β` at full corner `K=(L/2,…,L/2)`: `1.447` (`d=2`), `1.414` (`d=3`), `1.386` (`d=4`);
- `δ` at low shifted momentum: `(0,2)` in `d=2,3,4` at small `n`; for large `L/n` (`d=2,L=20,n=8`) the `δ` maximum moves to a broad low-momentum band `j≈2-6` (`δ(0,5)=0.05223` vs `0.04865` at `(0,2)`).

Consequently the global cone ratio `ρ_glob` is much smaller than the local one (4D: `0.237` global vs `0.420` local; `d=2,n=2`: `0.215` vs `0.393`). Scalar Gram reduces the triangle gap substantially: at `C_A=1.25α_global`, the Gram fraction `(Gram−exact)/(triangle−exact)` is `0.0023-0.052` across all 17 cube rows, while for the path it is `0` to `0.182` (mostly `~10^{-15}` once one axial orbit dominates).

---

## 4. Scaling `δ∼n^{-p}` (`NUMERICAL`)

Full series are in `table_scaling_series.csv`; fits in `table_scaling_fits.csv`.

```
moving L=2n+4, d=2 path:  delta = 2.540,1.792,1.340,1.058,0.8684,0.7341,0.6346  (n=2..8)
                          p=1.0104 +/- 0.0214; local slopes 0.861..1.091
moving L=2n+4, d=2 cube:  delta = 0.4292,0.2541,0.1624,0.1119,0.08149,0.06323,0.05223
                          p=1.5518 +/- 0.0358; local slopes 1.292..1.737
moving L=2n+4, d=3 path:  delta = 5.047,3.520,2.612
                          p=0.9461 +/- 0.0411; local slopes 0.889..1.037
moving L=2n+4, d=3 cube:  delta = 0.4871,0.2896,0.1866
                          p=1.3777 +/- 0.0680; local slopes 1.283..1.528
fixed L=20, d=2 path:     delta = 6.366,3.547,2.200,1.488,1.073,0.8105,0.6346
                          p=1.6767 +/- 0.0351; local slopes 1.443..1.832
fixed L=20, d=2 cube:     delta = 0.4292,0.2541,0.1618,0.1119,0.08100,0.06435,0.05223
                          p=1.5473 +/- 0.0341; local slopes 1.292..1.773
```

All fits have `R²>0.997` but the local slope drifts are non-negligible, so these are finite-range effective exponents, not asymptotic theorems. In every series `p>0.86`, hence `δ²` decays faster than `n^{-1}` (indeed `2p>1.9`). The conservative conditional assumption in `H2_INTERPOLATION` (`δ²=O(1/n)`) is thus comfortably satisfied numerically on these small first-chaos tori. Whether a uniform `δ²≤K/n` (or stronger) holds for the actual nonlinear SU(2) block tower remains **`CONJECTURE`/OPEN**.

---

## 5. Checks, error control, and reproducibility

- `interp_lib.py`: `A,B,α,β,δ`, exact frontier, Gram/triangle, fractional `C_θ`.
- `maxwell_alias.py`, `linalg_herm.py`: exact alias-block/Green-sum implementation inherited from report (read-only source copied here).
- `run_4d_invariants.py`, `postprocess_4d.py`: 4D `L=8,n=2` path/cube candidate scans, checkpointed; outputs `rows_4d_invariants.json`, `table_4d_{global,invariants,frac}.csv`.
- `explore_scaling.py`, `run_fixedL_scaling.py`, `analyze_results.py`: 2D/3D and fixed-`L` full-orbit scans and log-log fits; outputs `table_scaling_{series,fits}.csv`, `table_interp_comparison.csv`, JSON data.
- `checks.py`: exact `Fraction` rank-one/diagonal checks, 2D eigen/projection residuals, Gram/triangle ordering and fractional-ratio checks; output `checks.log`, `checks_summary.json`.
- Numerical accuracy: 2D residuals `≤1.8×10^{-15}` (eigen), `≤4.2×10^{-16}` (projection), Hermiticity `0` to displayed; exact rational checks confirm `rank-one exact=Gram=34/25` and `multirank exact=4/3<Gram=3/2<triangle=2`. Double precision only; no interval certificate. 4D `δ` is a candidate-set maximum (not an all-70-orbit proof); all 2D/3D scans are exhaustive over momentum orbits.

**Bottom line.** For linearized SU(2) block-average on small tori, the cross parameter `δ` is large and nearly maximally aligned for the straight-path map (`ρ≈0.98` in 4D), so the scalar-Gram interpolation bound is nearly exact and much better than the triangle bound. The cube-average comparator splits `α,β,δ` across three different momentum orbits (`ρ_glob≈0.24` in 4D), making the Gram bound noticeably loose there. Across tested `d=2,3` small-torus families `δ` decays with effective exponent `p≈0.95-1.68`, safely faster than the `p=1/2` conditional H2 input. This is finite-dimensional **`NUMERICAL`** evidence plus a **`CONJECTURE`** for uniform/nonlinear SU(2); it does not prove `(H2)` for the actual Wilson tower.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
