# MAXWELL_ALIAS_TWOLOOP - exact 4D lattice-Maxwell alias blocks, Green sums, large-volume obstruction, and all-chaos status

**Working dir (all writes):** `[internal archive]`
**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact 4D gauge-invariant Maxwell alias-block reduction (`PROVED`, §1).** For a fine torus `Λ_M^4`, coarse `Λ_L^4`, `M=2L`, `b=2`, `n'=2n`, the first-chaos gauge-invariant block at coarse momentum `K` has `m≤48` dimensions (16 aliases × 3 transverse polarisations). The exact inequality is
   \[
   tV_K+u\Psi_K\preceq \Phi_K,\qquad t=1/C_A,\quad u=1/C_B ,
   \tag{0.1}
   \]
   with `Φ_K=⊕_ν q_{n'}(k_ν)\hat k_ν^{-2}` (`=q_{n'}(k_ν)\hat k_ν^2` in coefficient coordinates), `V_K=I-M_K^*C_{c,\mathrm{tr}}(K)^{-1}M_K`, `Ψ_K=M_K^*C_{c,\mathrm{tr}}^{-1}B_c^*q_n^{A_c}B_cC_{c,\mathrm{tr}}^{-1}M_K`. The fine cube form `q_m(k)` is an exact finite cycle-space Green sum on the cube graph; the coarse precision is the pseudoinverse of the **gauge-invariant projected** coarse covariance. All formulas and gauge projections are specified in §1 and implemented in `maxwell_alias.py`.
2. **Exact 4D constants at `n=2,L=8` (`NUMERICAL`, double precision, §2).** First-chaos gauge-invariant Maxwell gives:
   - **straight-path map (`path`, v7 linearised):** `C_A^min=47.18606535` and `C_B^inf=1.68935405`, both at `K=(0,0,0,1)`; Pareto values `C_B^min(48)=94.9955`, `(50)=28.6784`, `(55)=11.4086`, `(60)=7.6162`, `(80)=4.0038`, `(100)=3.1274`, `(200)=2.1864`, `(500)=1.8571`.
   - **gauge-covariant cube-average map (`cube`):** `C_A^min=3.72628219` at `K=(0,0,0,4)`; `C_B^inf=1.38584575` at `K=(0,0,4,4)`; `C_B^min(C_A)=1.38585` for `C_A≥3.8` among the tested worst blocks.
   All 70 hypercubic orbit representatives were evaluated exactly (rows in `rows_4d_path_L8_n2.json`, `rows_4d_cube_L8_n2.json`; summary CSV `alias_4d_summary.csv`).
3. **Massless straight-path large-volume obstruction (`PROVED` leading asymptotic, §3).** For fixed `n`, at the lowest nonzero axial momentum `K_L=(0,0,0,2π/L)`, the straight-path Maxwell block has
   \[
   C_A^{\min}(K_L)=\frac{29}{24\pi^2 C_n}\,L^2+o(L^2),
   \qquad
   C_n:=\lim_{q\to0}\frac{q_n(qe_4)_{11}}{q^2}>0 .
   \tag{0.2}
   \]
   Here `29/96` is the exact high-alias coarse covariance `B_high` in `d=4,b=2` (`29/6` summed over `ν_4∈{0,1}`, divided by `16`). Exact finite-`L` data confirm the `L²` law: 4D `n=2` gives `47.1861, 75.3267, 109.906` at `L=8,10,12` (`0.79L²+O(1)`); 2D `C_A: 9.5186, 18.5641, 31.2351, 67.4461` at `L=8,12,16,24` (`0.1132L²+O(1)`); 3D `C_A: 23.4301, 51.0468, 89.7079` at `L=8,12,16`. Hence **no `L`-uniform first-chaos `C_A` exists for massless straight-path Maxwell** on all tori.
4. **Consequence for all-chaos uniform bounds (`PROVED` no-go / conditional positive, §3.3-3.4).** Gauge-invariant linear field-strength functionals are part of first chaos, so the unbounded first-chaos `C_A^min(L)` already forbids any all-chaos constants `(C_A,C_B)` uniform in `L` for massless straight-path Maxwell on all tori. For the cube-average map the high-alias multiplier vanishes (`∏cos(k_i/2)=0` on aliases with a `π` component), removing the `O(k²)` leakage: `C_A` is `L`-independent in exact 2D (`2.74801`) and 3D (`3.23602`) and equals `3.72628` at one 4D legal torus; all-chaos uniformity for the cube-average map remains `PROOF SKETCH WITH GAPS` (reduced to the canonical-correlation sums `(AC1)-(AC2)` of `GAUSSIAN_ALLCHAOS_SPRINT`, not proved here).
5. **Massless zero mode and tuning resolved (`PROVED` block algebra + `NUMERICAL`, §4).** The `k=0` harmonic alias has `q_f(0)=0`; whether removed or retained with a mass regulator it decouples (`Φ_0=0,V_0=0,Ψ_0=0`) and can change only the `K=0` block (never the global worst mode). A naive mass only in the covariance denominator does **not** cure the straight-path `L²` defect if the local cube precision stays massless (`m²=1` still gives `C_A=6.35,20.82,78.76` at `L=8,16,32` in 2D). Tuning must act on the precision/coarse map (genuine mass term or gauge-covariant coarse map), or restrict the volume to `L=O(n)`; the latter is not certified uniformly in `n` here.
6. **"Two-loop" status: no fabricated coefficients (§5).** The present exact computation supplies the missing **Gaussian vector Maxwell alias-block baseline** left open by report. It is tree-level/zeroth order in `g_s²=4/β_W`. The literal weak-coupling one-loop correction is `O(g_s²)` and two-loop is `O(g_s⁴)`; neither can be extracted without the SU(2) `V_3,V_4` matrix elements and a gauge-invariant all-chaos extremiser (report order-mismatch and report `d_∞=0` caveats). No numerical two-loop constant is claimed.

---

## 1. Exact gauge-invariant alias-block matrices and Green sums (`PROVED`)

### 1.1 Fine Maxwell covariance and cube Green sum

On `Λ_M^d` (`M=2L`, `d=4` unless stated), define the forward-difference symbol
`s_μ(k)=e^{ik_μ}-1`, `\hat k^2=Σ_μ|s_μ(k)|^2=4Σ_μ\sin^2(k_μ/2)`, and the transverse projector
`P(k)=I-s(k)s(k)^*/|s(k)|^2` (`P(0)=I`). The massless free-Maxwell covariance symbol is
\[
\widehat C(k)=\frac{P(k)}{\hat k^2}\quad(k\neq0),\qquad k=0\ \text{removed (harmonic zero mode).}
\tag{1.1}
\]
The gauge-invariant first-chaos linear observables are `f_h=h^*A` with `h⊥s(k)` (equivalently linear functionals of the gauge-invariant field strength `F=dA`; every nonzero coexact `h` is `d^*` of a 2-form).

Let `V` be the set of links with tail in `[0,m)^d` (all `d` directions, including boundary heads). Let `Q=ker R_0` be the divergence-free cycle space of this cube graph (`R_0` is the vertex-edge incidence on all touched vertices) and `A_0=curl^Tcurl` the local plaquette precision. The exact conditional covariance of the links in the cube given all exterior links is
\[
L_{\rm cube}=Q\,(Q^T A_0 Q)^{-1}Q^T ,
\tag{1.2}
\]
where `(Q^T A_0 Q)` is positive definite on the cycle space. The cube form is the Fourier transform of its diagonal displacement sums (`Green sums`):
\[
q_m(k)_{\mu\nu}=\frac1{m^d}\sum_{x,y\in[0,m)^d}e^{-ik\cdot(x-y)}L_{\rm cube}((x,\mu),(y,\nu))
=\sum_{\delta\in[-(m-1),m-1]^d}e^{-ik\cdot\delta}\,G_m^{\mu\nu}(\delta),
\tag{1.3}
\]
\[
G_m^{\mu\nu}(\delta)=\frac1{m^d}\sum_{\substack{x,x-\delta\in[0,m)^d}}L_{\rm cube}((x,\mu),(x-\delta,\nu)).
\tag{1.4}
\]
`LocalCube` builds a fundamental-cycle basis of `Q` from a spanning tree of the cube graph, assembles `A_0` from plaquettes touching the cube, and evaluates (1.3) either by four Cholesky solves per `k` or from the precomputed table `G_m` (`green_cube_d4_n4.csv`, 28028 nonzero component/displacement entries for `m=n'=4,d=4`). Validation: `LocalCube` matches the dense report local-cube routine to `7.8e-18` (2D `n=2`) and `5.6e-17` (2D `n=4`, `validation_localcube.log`); direct Gaussian conditional covariance in 2D matches `q_m(k)` to `<1e-15` (script check in `validate_gauge_2d.py` uses the same cube).

### 1.2 Coarse covariance and gauge-invariant coarse cube form

Let `T(k)` be the coarse sampling multiplier before the density factor `b^{-d/2}`:
\[
T^{\rm path}(k)=\operatorname{diag}\!\left(\sum_{r=0}^{b-1}e^{ir k_\mu}\right),\qquad
T^{\rm cube}(k)=\left(\prod_\mu \frac1b\sum_{r=0}^{b-1}e^{ir k_\mu}\right)I_d .
\tag{1.5}
\]
The coarse covariance is exactly
\[
C_c(K)=b^{-d}\sum_{\nu\in\{0,1\}^d}T(k_\nu)\widehat C(k_\nu)T(k_\nu)^*,\qquad k_\nu=\frac{K+2\pi\nu}{b}.
\tag{1.6}
\]
For `K≠0`, gauge-invariant coarse linear variables are `u_c(K)=B_c(K)^*\tilde c(K)` with `B_c(K)` an orthonormal basis of `ker s_c(K)^*` (`s_c(K)_μ=e^{iK_μ}-1`); at `K=0`, periodic gauge transformations vanish, so all `d` constant coarse link components are gauge invariant. Put `C_{c,\rm tr}(K)=B_c^*C_c(K)B_c` (`B_c=I` at `K=0`) and embed its precision back to `d` components:
\[
A_c(K)=B_c\,C_{c,\rm tr}(K)^{-1}B_c^*\quad(K\ne0),\qquad A_c(0)=C_c(0)^{-1}.
\tag{1.7}
\]
Build its real-space kernel `A_c(δ)=L^{-d}Σ_K e^{iK·δ}A_c(K)` and the coarse cube cycle Green form
\[
L_{c,\rm cube}=Q_c(Q_c^T A_{c,V}Q_c)^{-1}Q_c^T,\qquad
q_n^{A_c}(K)_{\mu\nu}=\frac1{n^d}\sum_{x,y\in[0,n)^d}e^{-iK·(x-y)}L_{c,\rm cube}((x,\mu),(y,\nu)).
\tag{1.8}
\]
This is the exact coarse cube form for gauge-invariant linear coarse fields. It is **not** the principal block inverse of the unprojected coarse precision (that includes gauge-artifact longitudinal modes), and it is **not** the projection of the ambient pseudoinverse onto cycles after the fact; (1.7)-(1.8) first restrict to transverse coarse variables and then form the cycle Green sum. Direct real-space check (2D `L=4,n=2`): `q_n^{A_c}(K)` matches the Gaussian conditional covariance of the gauge-projected coarse field to `9.2e-16` for every `K` (`validation_gauge_2d.log`).

### 1.3 Exact first-chaos block `(Φ_K,V_K,Ψ_K)`

On alias `k_ν≠0`, let `B_f(k_ν)` be an orthonormal basis of `ker s(k_ν)^*` (`d×3` in 4D) and write the fine field as `\tilde A(k_ν)=B_f(k_ν)y_ν`, `E[y_νy_ν^*]=\hat k_ν^{-2}I_3`. In whitened coefficient coordinates `z_ν=\hat k_ν y_ν` (so residual variance is identity), define the coarse map columns (an `r_c×m` matrix, `r_c=3` for `K≠0` and `4` for `K=0`)
\[
M_K=\Big[b^{-d/2}\,\frac1{\hat k_\nu}\,B_c(K)^*T(k_\nu)B_f(k_\nu)\Big]_\nu,\qquad
C_{c,\rm tr}(K)=M_KM_K^* .
\tag{1.9}
\]
Then (using `B_c=I_4` at `K=0`)
\[
\Phi_K=\bigoplus_\nu \hat k_\nu^2\,B_f(k_\nu)^*q_{n'}(k_\nu)B_f(k_\nu),\qquad
V_K=I-M_K^*C_{c,\rm tr}(K)^+M_K,
\tag{1.10}
\]
\[
\Psi_K=M_K^*C_{c,\rm tr}(K)^+\,q_n^{A_c,\rm g}(K)\,C_{c,\rm tr}(K)^+\,M_K,
\qquad
q_n^{A_c,\rm g}(K)=B_c(K)^*q_n^{A_c}(K)B_c(K).
\tag{1.11}
\]
For `K≠0`, `C_{c,\rm tr}` in (1.9) is full rank on the tested legal tori; pseudoinverse handles rank drops at special momenta (e.g. `K=(π,π)` in 2D). At `K=0`, the `k=0` alias is omitted; all remaining 15 aliases contribute.

**First-chaos constants (`PROVED` finite-dimensional formulas).** For each `K`,
\[
C_{A,\min}(K)=\lambda_{\max}\big(\Phi_K^{-1/2}V_K\Phi_K^{-1/2}\big),\qquad
C_{B}^{\inf}(K)=\lambda_{\max}\big(\Phi_K^{-1/2}\Psi_K\Phi_K^{-1/2}\big),
\tag{1.12}
\]
\[
C_B^{\min}(K;C_A)=\lambda_{\max}\!\left((\Phi_K-C_A^{-1}V_K)^{-1/2}\Psi_K(\Phi_K-C_A^{-1}V_K)^{-1/2}\right)
\quad(C_A>C_{A,\min}(K)).
\tag{1.13}
\]
The global constants are the suprema over all coarse momenta `K` (hypercubic orbits suffice by lattice rotations/reflections and reality `K↔−K`). Equations (1.10)-(1.13) are finite-dimensional linear algebra; no Hilbert-Schmidt or norm loss.

**Validation of the block formulas.** Equivalence of (1.10)-(1.11) with the physical-coordinate block inequality was checked algebraically and numerically: `q_f` matches direct conditional covariance; `q_c` matches direct gauge-projected coarse conditional covariance; `M_K M_K^*=C_{c,\rm tr}` to `3e-16`; `V_K` has eigenvalues `1` (multiplicity `m-r_c`) and `0` (multiplicity `r_c`) to `1e-15`.

**Norm bounds (`PROVED`).** For any unit vector `a`,
`a^*V_Ka≤1`, so `C_{A,min}(K)≤λ_{\max}(\Phi_K)^{-1}`; similarly `C_B^{inf}(K)≤λ_{\max}(\Phi_K^{-1/2}\Psi_K\Phi_K^{-1/2})` is bounded by the explicit matrix. These give certified upper bounds once `Φ_K` is bounded below; they are not uniform in `L` because `λ_{\min}(\Phi_{K_L})\asymp L^{-4}` at the lowest massless momentum (§3).

---

## 2. Exact 4D lattice-Maxwell tables (`NUMERICAL`, double precision, not interval-certified)

The exact computation used pure Python stdlib. For `d=4,n=2,L=8` (`n'=4,M=16`) all `70` hypercubic orbit representatives of `K∈(Z/8Z)^4` were evaluated (the `K=0` block has `m=45`, all others `m=48`). Files `rows_4d_path_L8_n2.json`, `rows_4d_cube_L8_n2.json`, `alias_4d_summary.csv`, `alias_4d_rows_L8.csv`.

### 2.1 Global worst modes (`L=8,n=2,d=4`)

| coarse map | `C_A^min` | worst `K` | `C_B^inf` | worst `K` | `C_B^min(C_A)` on tested worst blocks |
|---|---:|---|---:|---|---|
| straight path (`path`) | `47.18606535` | `(0,0,0,1)` | `1.68935405` | `(0,0,0,1)` | `94.996` (`C_A=48`), `28.678` (`50`), `11.409` (`55`), `7.616` (`60`), `4.004` (`80`), `3.127` (`100`), `2.186` (`200`), `1.857` (`500`) |
| cube average (`cube`) | `3.72628219` | `(0,0,0,4)` | `1.38584575` | `(0,0,4,4)` | `1.38585` for `C_A=3.8,4,4.5,5,6,8,10,20` |

Top straight-path `C_A` blocks: `(0,0,0,1): 47.1861`; `(0,0,1,1): 22.6810`; `(0,1,1,1): 14.7127`; `(0,0,0,2): 10.8291`; `(1,1,1,1): 10.6248`; `(0,0,1,2): 8.5911`. Top cube-average `C_A`: `(0,0,0,4): 3.7263`; `(0,0,0,3): 3.4855`; `(0,0,1,4): 3.4733`; `(0,0,1,3): 3.2695`; `(0,1,1,4): 3.2590`. Top cube-average `C_B^inf`: `(0,0,4,4): 1.38585`; `(0,1,4,4): 1.3633`; `(1,1,4,4): 1.3425`; `(0,0,3,4): 1.2541`.

**Reading.** The straight-path `C_A^min` is huge at the lowest axial momentum and is not a valid all-torus constant; the cube-average vector Maxwell block has a mild `C_A>1` and `C_B^inf≈1.386`. The report scalarised straight-path  (`C_A≈1.586,R_B≈1.231`) is not a Maxwell reduction; it loses the vector transverse projection and misses this `L²` mode.

### 2.2 Large-volume scaling of the lowest axial momentum (`path` vs `cube`)

| `d` | `L` | `path` `C_A(K_low)` | `path` `C_B^inf(K_low)` | `cube` `C_A(K_low or worst)` | `cube` `C_B^inf(K_low or worst)` |
|---|---:|---:|---:|---:|---:|
| 2 | 8 | `9.51860` | `0.84410` | `2.12054` (low) | `0.44523` |
| 2 | 16 | `31.23509` | `0.88098` | `2.04294` | `0.42717` |
| 2 | 32 | `118.14478` | `0.89040` | `2.02230` | `0.42253` |
| 2 | global worst `L=8,16` | `9.5186,31.2351` | `1.15150` (corner) both | `2.74801` both | `1.44666,1.44667` (corner) |
| 3 | 8 | `23.43005` | `1.18990` | global `3.23602` | global `1.41441` |
| 3 | 16 | `89.70794` | `1.34235` | global `3.23602` | global `1.41441` |
| 4 | 8 | `47.18607` | `1.68935` | global `3.72628` | global `1.38585` |
| 4 | 10 | `75.3267` | `1.87922` | - | - |
| 4 | 12 | `109.906` | `1.99834` | - | - |

Fit of 2D straight-path `C_A` to `aL²+b+c/L²`: `a=0.1131563` (matches the analytic leading coefficient below); 4D fit gives `a≈0.789` (analytic coefficient `0.79002` using exact `C_4=0.15498105` and `B_high=29/96`). The 4D straight-path `C_B^inf(K_low)` is increasing concavely (`1.689→1.879→1.998`); the block limit as `k→0` is finite (`PROVED` analytic limit exists; its numerical value is not needed for the `C_A` no-go). Cube-average `C_A` is `L`-independent in 2D/3D to displayed digits; 4D cube-average was evaluated at `L=8` (`CAmin=3.72628, CBinf=1.38585`).

---

## 3. Uniform estimates, all-chaos consequences, and the massless large-volume limit

### 3.1 Exact low-momentum asymptotics (`PROVED`)

Fix `n≥2`, `K_L=(0,0,0,2π/L)`, `k=K_L/2=(0,0,0,π/L)`, and `b=2,d=4`. For the `3`-dimensional transverse plane `P_\perp` orthogonal to `e_4`:

1. **Fine low alias.** `q_{n'}(k)` projected to `P_\perp` is analytic and `=C_n k^2 I_3+O(k^3)` (with `k^2=π^2/L^2`), where `C_n>0` because the cycle-space Green form is positive definite and first variation of the transverse plane wave is a nonzero curvature mode (no zero mode in the cycle space). For `n=2` (`n'=4`), `C_2=0.1549810484` from `LocalCube(4,4)`.
2. **High-alias coarse covariance.** At `K→0`, `T_μ(k_ν)=0` if `ν_μ=1` and `=2` if `ν_μ=0`; `P(k_ν)_{ii}=1` when `ν_i=0`. Therefore for each transverse component `i=1,2,3`,
   \[
   (B_{\rm high})_{ii}=b^{-d}\sum_{\substack{\nu\in\{0,1\}^4,\ \nu\ne0\\ \nu_i=0}}\frac{|T_i|^2|P_{ii}|}{\hat k_\nu^2}
   =\frac1{16}\sum_{w=1}^{3}\binom{3}{w}\frac{4}{4w}
   =\frac1{16}\left(3+\frac32+\frac13\right)=\frac{29}{96},
   \tag{3.1}
   \]
   and off-diagonal entries vanish. (The `ν_4=0,1` choices both contribute; `w` counts ones among the other three coordinates plus `ν_4`, giving the three binomial weights as above.)
3. **Projection defect.** `M_0=(1/(2k))I_3+O(k)`, `C_{c,\rm tr}=M_0M_0^*+B_{\rm high}+O(k)=(4k^2)^{-1}I_3+B_{\rm high}+O(k)`. Woodbury gives
   \[
   V_{\rm low}=I_3-M_0^*C_{c,\rm tr}^{-1}M_0=4k^2 B_{\rm high}+O(k^3)=\frac{29}{24}k^2 I_3+O(k^3).
   \tag{3.2}
   \]
   Meanwhile `Φ_{\rm low}=\hat k^2 q_{n'}(k)|_{P_\perp}=C_n k^4 I_3+O(k^5)`. Hence
   \[
   C_A^{\min}(K_L)\ge \lambda_{\max}\big(\Phi_{\rm low}^{-1/2}V_{\rm low}\Phi_{\rm low}^{-1/2}\big)
   =\frac{29}{24 C_n k^2}+O(k^{-1})
   =\frac{29}{24\pi^2 C_n}L^2+O(L),
   \tag{3.3}
   \]
   proving (0.2). Equivalently, any uniform bound `C_A≤C_A^0` forces `L≤L_{\max}(C_A^0,n)`.
4. **No `L`-uniform first-chaos `C_A`.** Taking `L→∞` at fixed `n` makes `C_A^min→∞`; the argument uses only finite-dimensional analytic perturbation of the exact matrices in §1, not a continuum approximation. At `n=2` exact data match the coefficient `29/(24π²·0.154981)=0.79002` within the `O(1/L)` correction (`0.737,0.753,0.763` for `L=8,10,12`).

### 3.2 Why the cube-average map avoids the fixed-`n` obstruction (`PROVED` for axis; `NUMERICAL` globally)

For `T^{\rm cube}(k)=m_{\rm cube}(k)I`, `m_{\rm cube}(k)=\prod_\mu e^{ik_\mu/2}\cos(k_\mu/2)`. On every high alias with a transverse component `π`, `m_{\rm cube}=0`; on the remaining high alias `k≈(0,0,0,π)`, `|m_{\rm cube}|\asymp k`. Consequently `B_{\rm high}^{\rm cube}=O(k^2)I_3` instead of `29/96 I_3`, so `V_{\rm low}^{\rm cube}=O(k^4)`, the same order as `Φ_{\rm low}=C_n k^4`, and the ratio has a finite `k→0` limit. Exact 2D/3D orbit data confirm `L`-independence (`C_A=2.74801` in 2D, `3.23602` in 3D), and 4D `L=8` gives `C_A=3.72628`. **Global `L`-independence of all 4D cube-average blocks is `CONJECTURE`** (checked at one 4D `L` and two lower-dimensional families).

### 3.3 All-chaos uniform bounds: proved no-go and conditional positive route

**No-go (`PROVED`).** On the `m`-th Wiener chaos, the fine/coarse/fibre quadratic forms are `(n')^{-d}Σ_x(I-P_x^{⊗m})`, `(I-Π^{⊗m})`, and `n^{-d}Σ_y(Π^{⊗m}-Q_y^{⊗m})`. First chaos (`m=1`) is contained in the all-chaos demand. Linear gauge-invariant field-strength functionals `F=dA` span the transverse fine modes used in §1. Therefore any `(C_A,C_B)` satisfying the all-chaos split inequality on all tori also satisfies the first-chaos block inequality (0.1), and must obey `C_A≥C_A^min(L)`. By (3.3), **massless straight-path Maxwell has no all-chaos `(C_A,C_B)` uniform in `L`.** This is a theorem about the linearised free-Maxwell Gaussian testbed, not a counterexample to actual SU(2) Wilson `(H2)` (whose photon is not a free massless mode and whose coarse map acts on compact links).

**Conditional all-chaos route (`PROOF SKETCH WITH GAPS`).** For a massive/gapped or cube-average Gaussian with `L`-uniform first-chaos constants `(C_0,K_0)`, the canonical-correlation tensor-power lemma of `GAUSSIAN_ALLCHAOS_SPRINT` §3.3 would lift first-chaos bounds to all chaos if the aligned canonical correlations `ρ_y^2` and their averaged sum satisfy `(AC1)-(AC2)` there. For 4D Maxwell the first-chaos covariance decays as `|x-y|^{-2}` (4D massless Green function; field-strength covariance `|x-y|^{-4}`); the naive boundary-layer power count gives exponent `γ=4`, hence summable `O(1/n)` loss (report §0.4), but the actual all-chaos operator estimate is not proved. We do **not** claim an unconditional correlated-Maxwell all-chaos theorem. The product-Gaussian all-chaos theorem and the 1D/2D exact checks quoted in the input docs remain the only unconditional all-chaos results.

### 3.4 Uniform-in-`n` first-chaos estimates

The cycle-space formulas give the exact constants for every `n`; numerical evaluation here is `n=2` (`n'=4`) in 4D, with exact `n=2,4` (2D) and `n=2` (3D) cube Green coefficients. The low-momentum fine coefficient scales approximately as `C_n∝n^4` (`C_4/C_2=17.36` in 4D versus `16`, `C_4/C_2=17.9`, `C_8/C_4=12.4` in 2D), reflecting the six-order Green scaling truncated by the cube; no proof of a uniform `n`-bound for straight-path massless Maxwell is claimed (and fixed-`n` `L→∞` already fails). For the cube-average map the observed `n=2` 4D constants (`3.726,1.386`) are within the `O(1/n)` pattern of the scalar , but `n=3,4` exact 4D vector data would require sparse `n'=6,8` cycle solves (open computational task).

---

## 4. Massless zero mode, tuning, and the large-volume limit

1. **Zero-mode removal is well posed (`PROVED` block algebra).** At `k=0`, the exact local cube Green form vanishes: `q_m(0)=0` (identically in `d=2,4`; constant link coefficients are orthogonal to the cycle space). If one keeps the `k=0` alias with a gauge-invariant mass regulator `C_f(0)=m^{-2}I_d`, then `Φ_0=m^2q_f(0)=0`, `M_0\sim m^{-1}I_d` spans all coarse `K=0` directions, and the zero-alias block contributes `V_0=0,Ψ_0=0`; it decouples from the inequality. Its only effect is to remove the coarse projection of the other 15 aliases in the `K=0` block, replacing `V_K` there by `I` on the nonzero aliases and `Ψ_K` by `0`. Thus the limit exists; the global worst mode is at `K≠0` in all computed tables, so the massless constants are unaffected by this choice. (For 2D `L=8`, `K=0` changes `C_A` from `1.215` to `1.736=1/\min\Phi`; in 4D `L=8` path, `K=0` already has `C_A=1/\min\Phi=2.1407`.)
2. **Naive mass in the covariance denominator does not resolve the straight-path defect (`NUMERICAL`).** Keeping the massless cube Green form `q_f` and replacing `\hat k^{-2}` by `(\hat k^2+m^2)^{-1}` changes the coefficient of the `L^2` divergence but not its presence: 2D low-`K` `C_A(L=8,16,32)=[9.519,31.235,118.145]` for `m²=0`, `[9.065,29.748,112.519]` for `m²=0.1`, and `[6.346,20.823,78.763]` for `m²=1`. A genuine mass must enter the local precision/Hessian (changing `q_f(0)` from `0` to `(1/m^2)`-scale) or the coarse map must be gauge-covariant (cube average/projected map). This is why "massless zero-mode/tuning" cannot be solved by simply deleting `k=0` or adding a mass to the covariance symbol.
3. **Large-volume summary.** Fixed-`n`, `L→∞` massless straight-path Maxwell fails uniform `C_A` as `L²`; the cube-average map has bounded first-chaos constants in the tested dimensions; along the actual SU(2) continuum tuning the lattice torus side and `n` grow together and the physical mass gap enters through the non-Gaussian/compact measure, not through a free-Maxwell `L`-uniform estimate. No SU(2) `(H2)` conclusion is drawn from this Gaussian testbed.

---

## 5. "Two-loop" constants: order clarification and what is actually computed

- **`QUOTE`/`PROVED` order counting (report / H2_TWOLOOP):** at weak coupling `β_W→∞`, `g_s²=4/β_W`, the split constants expand as `C_{A,B}=C_{A,B}^{(0)}(n)+g_s²δC_{A,B}^{(1)}(n)+O(g_s⁴)`. The first non-Gaussian correction is one-loop `O(g_s²)`, built from `V_4` and `V_3²`; the two-loop object is `O(g_s⁴)`. The block-map BCH `κ_4=O(g_s⁴)` is subleading to `O(g_s²)` Wilson `κ_4`. At strong coupling `β_W→0`, the first local coarse-law deviation is `O(β_W⁴)` with exact coefficient `+1/128`, which is not a weak-coupling loop order.
- **What this work supplies:** the exact Gaussian vector Maxwell alias-block matrices `(Φ_K,V_K,Ψ_K)` and their exact constants (zeroth order in `g_s²`). This fills the baseline missing in report §5/§7. It does **not** compute a literal `O(g_s⁴)` two-loop constant: that requires the SU(2) `V_3,V_4` matrix elements at every tower scale, the gauge-invariant all-chaos extremiser, and a uniform non-Wilson expansion, none of which exists in the archive. Reporting a number as "two-loop" from the free Maxwell block would be fabricated; we do not do so.
- **First-variation kernel (exact algebra for future work).** If the block matrices depend differentiably on a coupling parameter `λ`, at fixed `C_A` (`t=1/C_A`, `S=Φ-tV` positive definite) and a simple top generalised eigenpair `Ψw=C_B Sw`, `w^*Sw=1`, the exact one-loop derivative is
  \[
  \frac{dC_B^{\min}}{d\lambda}
  =w^*\big(\dot\Psi-C_B\dot S\big)w
  =w^*\big(\dot\Psi-C_B(\dot\Phi-t\dot V)\big)w ,
  \tag{5.1}
  \]
  with an analogous formula for `C_A^{min}` using `(V,Φ)`. Inserting the exact 4D Maxwell Green sums above and the SU(2) vertex variations would be the next bounded computation; the sign is not universal (report §4).

---

## 6. Files in this directory and reproducibility

- `maxwell_alias.py` - core exact machinery: `LocalCube` (cycle-space Green sums, kernel table), `coarse_covariances`, `coarse_gauge_invariant_form`, `FineCache`, `first_chaos_block`, `block_fixed_CA`.
- `linalg_herm.py` - pure-stdlib Hermitian Cholesky, Jacobi eigendecomposition (`7e-15` residual), pseudoinverse, generalised eigenvalues.
- `run_4d_alias.py` - exact 4D orbit computation; outputs `rows_4d_path_L8_n2.json`, `rows_4d_cube_L8_n2.json`, logs `run_4d_path_L8_n2.log`, `run_4d_cube_L8_n2.log`.
- `run_orbit_analysis.py` - 2D/3D orbit driver (validated against direct dense conditional covariance and report `LocalCube`).
- `run_scaling_spots.py`, `run_scaling_spots.log` - 4D `L=8,10,12` spot scaling at low/other momenta.
- `run_frontier_4d.py`, `run_frontier_4d.log`, `frontier_4d_L8.json` - Pareto values `C_B^min(C_A)` for path/cube 4D `L=8`.
- `export_green_table.py`, `green_cube_d4_n4.csv` - exact 28028-entry displacement Green sum table `G_4^{μν}(δ)` for `n'=4,d=4`; `export_green_table.log`.
- `validate_gauge_2d.py`, `validation_gauge_2d.log` - direct real-space check of gauge-invariant coarse `q_c`, maxdiff `9.2e-16`.
- `test_validate.py`, `validation_localcube.log` - `LocalCube` vs dense report routine (`<6e-17`) and Jacobi/Cholesky checks.
- `make_tables.py`, `alias_4d_summary.csv`, `alias_4d_rows_L8.csv` - compact CSV tables from the JSON outputs.
- `MAXWELL_ALIAS_TWOLOOP.md` - this report.

**Reproduce the main 4D tables:**
```
python3 run_4d_alias.py --L 8 --n 2 --mode path --use-table --out rows_4d_path_L8_n2.json
python3 run_4d_alias.py --L 8 --n 2 --mode cube --use-table --out rows_4d_cube_L8_n2.json
python3 make_tables.py
```
Each full 4D orbit run takes about 2 minutes on the current machine (kernel table 20 s, 70 blocks).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
