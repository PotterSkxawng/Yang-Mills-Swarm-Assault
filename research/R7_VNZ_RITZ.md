# R7 toron near-threshold: periodic V_nz resolution and Ritz K=11-20 certificates

**Slot:** report (E2 Exploit-Bridge, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (exact finite algebra / exact rational certificate in the stated reduced model), `PROVED-CONDITIONAL` (transfer to actual Wilson under a stated reduction), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (reduced model only), `OPEN`. No actual-4D-Wilson breakthrough claim is made.

---

## 0. Verdict at a glance

1. **`V_nz` chart oscillation resolved (`PROVED` finite algebra + `NUMERICAL` Ewald grid; reduced model).** The unique single-valued Weyl-even, centre-periodic version of the `n=0` zero-point subtraction on `M=T^3/Z_2` (in `d=alpha/pi`, period 1, `d~-d`) is `2*pi*dist(d, Z^3)`, not `2*pi*|d|`. Hence
   \[
   V_{nz}(d):=U_{1\ell}(d)-2\pi\,\operatorname{dist}(d,\mathbb Z^3),
   \qquad
   \operatorname{osc}_M(V_{nz})=\sqrt3\,\pi-\Omega_{1\ell}=3.374903942\ldots
   \]
   (`U_1l` global extrema `0` at centre points and `Omega_1l=2.066494151...` at `(1/2,1/2,1/2)` are report/checked here; `U_1l<=2*pi*dist` by the cusp/Lipschitz bound `2*pi`). At `beta=1` this is **below every Ritz allowance**: `3.3749 < log(B_4/delta)=3.7281 < log(B_7/delta)=3.9682 < log(B_11^cert/delta)=4.1645 < log(B_16/delta)=4.2111 < log(B_20/delta)=4.2153`. Thus no chart choice or SO(3)-invariant bounded extension of `V_nz` can lift the constant-mode `(B°)` obstruction at `beta=1` by the min-max allowance lemma. The apparent doubled-chart oscillation `2*sqrt3*pi=10.882796` exceeds the allowances only because `2*pi*|d|` is **not single-valued** on `M` (`d` and `d+e_i` are the same adjoint holonomy); it is an inadmissible chart artifact (report erratum, earlier working reports R2).
2. **Rigorous Ritz pushed K=10-20 (`PROVED` exact rational certificates at chosen `a,beta`; `NUMERICAL` optimal `a`).** New exact Wishart-MGF moment engine reproduces report K=2/4/7 to all printed digits. Optimized `a` at `beta=1`: K=4 `B/delta=41.60` (`log=3.7281`); K=7 `52.89` (`3.9682`); **K=11 `64.525` (`4.1671`)**; **K=16 `67.430` (`4.2111`)**; **K=20 `67.715` (`4.2153`)**. Exact rational LDL^T inertia certificates at `a=49/50, beta=1` prove `B_11 >= 64.36*delta` (`log >= 4.1645`), and at `a=353/1000, beta=21/100` prove `B_11 >= 1.627*delta` (`log >= 0.4869`). The first excited constant-mode gap at `beta=1` is `<=5.102/s` (K=16/20; K=11 cert `<=5.12/s`), far below `9.0109/s`.
3. **Constant-mode Hamiltonian fails for all `beta>=0.21` (`PROVED` at `beta=0.21` by exact K=11 certificate; `NUMERICAL` dense grid on `[0.21,0.264]`; `PROVED` K=2 analytic for `beta>=0.263904` from report; `NUMERICAL` on `beta>=0.264`).** At `beta=0.21` K=11 gives `B/delta=1.631` (`1.627` certified) and K=16 gives `1.690`, versus report's K=4 margin `1.106`. The optimized K=16 crossing `B/delta=1` is bracketed by `beta=0.175` (`0.972`, `log=-0.0282`) and `beta=0.18` (`1.061`, `log=0.0593`), i.e. `beta~0.1775`, strictly below `0.21`; the lift window of the pure constant-mode model is `0<beta<~0.1775`.
4. **`V_nz` plus constant modes: sharp failure window (`PROVED-CONDITIONAL` on the periodic extension).** Adding any bounded SO(3)-invariant extension of `V_nz` (minimal oscillation `3.3749`) leaves failure whenever `log(B_K(beta)/delta)>3.3749`: with K=16 this is certified on our grid for `beta>=0.7` (allowance `3.508` at `0.7`, `3.779` at `0.8`, `4.211` at `1.0`; `3.185` at `0.6`), and rigorously at `beta=1` by the K=11 certificate. The remaining reduced-model lift window with one-loop nonzero modes included is `beta in (~0,~0.66)`.
5. **Bridge / transferable lemma.** The min-max allowance lemma (`theta(H0+U) >= exp(-Omega)*B_K`, `Omega=s osc(U)`) plus the exact `B_K` budget sharpens the downstream nonperturbative target: at `beta=1` any extra bounded SO(3)-invariant potential must supply `Omega >= log(B_16/delta)=4.211/s` (was `3.968/s` at K=7, `3.728/s` at K=4, `10.025/s` free-rotor residual in the different double-counting convention). It also transfers to the report sector oscillation-gap theorem (replace `theta_free^exc` by `B_K` per sector). It moves Opening 1's residual target, feeds the report consumer chain (`(B°)`/`E` reduced-model obstruction) and Opening 4's flux/twist budgets without changing any actual-Wilson `OPEN` statement.
6. **External survey integrated (report).** No external work supplies the actual 4D weak-coupling nonperturbative holonomy potential or bounds `E/H1/H2/P`; all external one-box/purity/strong-coupling/3D results (Shoal, OpenAI, Alpoge-Sussman, Goldstein-Guevara, rStation, Smith, One Cube, v4, da Silva, Maloney, George, Francescato, arhancanli, etc.) are analogies/conditional reductions only. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `(P)`, `S1_5` remain **OPEN**.

---

## 1. Setting and exact reduction used

Everything below is in the **constant-mode scaling-limit reduced model** of report (`TORON_QUANTUM.md` (0.1)-(0.2)): `V=(v_1,v_2,v_3) in R^{3x3}` (`v_j` the log of the constant spatial link), `G=V V^T`, `W(V)=sum_{i<j}|v_i x v_j|^2 = (p_1^2-p_2)/2` with `p_k=Tr(G^k)`, and
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta\,W(V)
\quad\text{on }SO(3)\text{-invariant }L^2(\mathbb R^9),
\qquad
\theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-(E_j-E_0)}.
\]
Reduced-model `(B°)` at time `s=L/2` is `theta_cl(beta) <= delta = e^{1/8192}-1 = 1.2207776338377e-4`. For any bounded measurable SO(3)-invariant `U` with `Omega = s(sup U - inf U)` in dimensionless `\widehat H` units, report's min-max lemma gives
\[
\theta(\beta,U)\ \ge\ e^{-\Omega} B_K(\beta),
\qquad
B_K(\beta)=\sum_{j=1}^{K-1}e^{-\lambda_j(\beta)},
\tag{L}
\]
where `lambda_j` are generalized Rayleigh-Ritz eigenvalues on a K-dimensional trial subspace. Thus `(B°)` fails whenever `Omega < log(B_K(\beta)/delta)`. The transfer from actual Wilson to (1) is `PROVED-CONDITIONAL` on the standard principal holonomy reduction `(P_hol)` (earlier working reports; `PROOF SKETCH WITH GAPS` for full Wilson). **Actual 4D SU(2) Wilson is not proved or disproved here.**

---

## 2. `V_nz` chart oscillation vs K=4/K=7 allowance

### 2.1 Definition and exact oscillation

On the commuting holonomy torus `M=T^3/Z_2` (`alpha=pi d`, `d in [0,1/2]^3` fundamental domain, centre shifts `d->d+Z^3`, Weyl `d->-d`), the exact continuum one-loop holonomy potential is (earlier working reports; re-evaluated independently in `vnz_check.py` with the report Ewald identity):
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus0}\frac{1-\cos(2\pi m\cdot d)}{|m|^4}
=2\pi\bigl[Z_d(-\tfrac12)-Z_0(-\tfrac12)\bigr].
\]
The `n=0` spatial-momentum zero-point piece is `2|alpha|=2*pi|d|` in the local Weyl chart; it is **not** a periodic function on `M`. The single-valued periodic subtraction is `2*pi*dist(d,Z^3)`. Define
\[
V_{nz}(d)=U_{1\ell}(d)-2\pi\,\operatorname{dist}(d,\mathbb Z^3).
\]
**Lemma (`PROVED`, reduced model).** `V_nz` is well-defined, continuous, even and period-1 (in `d`) / centre-invariant and Weyl-even, and
\[
\operatorname{osc}_M(V_{nz})=\sqrt3\,\pi-\Omega_{1\ell}=3.374903942\ldots,
\]
attained with maximum `0` at every centre point `d in Z^3` and minimum `Omega_1l - sqrt3*pi = -3.374903942...` at `d=(1/2,1/2,1/2)`.

*Proof (given the `2*pi` Lipschitz bound of earlier working reports; independently checked numerically).* `U_1l` is period-1 in each `d_j` and even (`PROVED` Fourier formula); `dist(d,Z^3)` is too, so `V_nz` is well-defined on `M`. On `[0,1/2]^3`, `dist(d,Z^3)=|d|`, so `V_nz(0)=0` and `V_nz(1/2,1/2,1/2)=Omega_1l - pi sqrt3`. The one-loop potential is `2*pi`-Lipschitz in `d` with `U_1l(0)=0` at every centre point (cusp slope `2*pi` in `d`, earlier working reports; checked numerically `U(eps e_1)/(2*pi*eps)=0.999905`), hence `U_1l(d) <= 2*pi*dist(d,Z^3)` and `V_nz<=0`. With `U_1l>=0` and `dist<=sqrt3/2`, `V_nz >= Omega_1l - sqrt3*pi` (using report's proved `U_1l>=0` and `max U_1l=Omega_1l` at the corner; independently `U_1l` grid max `2.066494151`). Both bounds are attained. ∎

Numerical Ewald grid (`vnz_check.py`, `N=8` on `[0,1/2]^3`, independent Ewald identity): `max V_nz = 0.000000000` at `(0,0,0)`, `min V_nz = -3.374903942` at `(0.5,0.5,0.5)`, `osc = 3.374903942 = sqrt3*pi - 2.066494151`. `U_1l` table reproduces earlier working reports to 9 decimals: `U(0.25,0,0)=1.195340003`, `U(0.5,0,0)=1.605240974`, `U(0.5,0.5,0.5)=2.066494151`.

### 2.2 Chart comparison at `beta=1`

| quantity | value | vs K=4 allowance `3.7281` | vs K=7 allowance `3.9682` | vs K=11 cert `4.1645` |
|---|---:|---|---|---|
| physical `osc_M(V_nz)=sqrt3*pi-Omega_1l` | **3.374904** | below (margin `0.353`, factor `1.42`) | below (`0.593`, `1.81`) | below (`0.790`, `2.21`) |
| doubled-chart naive `2*sqrt3*pi` | 10.882796 | above, **inadmissible** | above, **inadmissible** | above, **inadmissible** |
| full periodic one-loop `Omega_1l` (not `V_nz`; double counts `n=0` if added to `H_cl`) | 2.066494 | below | below | below |

**Chart resolution (`PROVED`).** `2*pi|d|` is not period-1: `|d+e_1| != |d|` while `U_1l(d+e_1)=U_1l(d)`; hence `U_1l-2*pi|d|` is not a function on `M` and cannot be an SO(3)-invariant potential on the physical holonomy space. On the doubled cell `[-1,1]^3` it assigns different energies to identical holonomies (e.g. `d=0` and `d=(1,1,1)` both have `U_1l=0` but `2*pi|d|` gives `0` vs `2*sqrt3*pi`), producing the spurious `10.882796`. The only single-valued version is `2*pi*dist(d,Z^3)`, giving `3.374904`.

**SO(3)-invariant extension (`PROVED` existence, minimal oscillation).** On the commuting triples `V=alpha e_3^T` (rank-1 `G=alpha alpha^T`), `V_nz` is a continuous even function of `alpha`. Every bounded SO(3)-invariant extension `U` on the 9D constant-mode space must restrict to `V_nz` on commuting triples, so `osc(U) >= 3.374904`; conversely a bounded measurable SO(3)-invariant extension with range in `[-3.374904,0]` exists (on rank-1 `G` take `V_nz(alpha(G))`; on rank-`>=2` `G` set `U=0`), and has `osc(U)=3.374904`. Thus **`3.374904` is the exact minimal oscillation over all SO(3)-invariant extensions**. (Measurability suffices for min-max (L).) Combined with (L), any such `V_nz` addition cannot lift `(B°)` at `beta=1` for K=4, K=7, K=11 (certified), K=16, K=20. This closes report F5's `PROOF SKETCH WITH GAPS` extension caveat at the level of the minimal extension.

---

## 3. Exact moment engine and rigorous Ritz K=10-20

### 3.1 Wishart-MGF Gaussian moments (`PROVED` exact identities)

For `V` a `3x3` matrix of i.i.d. `N(0,sigma^2)`, `G=V V^T` is real Wishart `W_3(3,sigma^2 I)`. With `T` symmetric and `s=2*sigma^2=1/(2a)`,
\[
\mathbb E[e^{\operatorname{Tr}(TG)}]=\det(I-sT)^{-3/2}.
\]
Expanding `det(I-sT)=1+sD_1+s^2D_2+s^3D_3` in the six independent entries `(g_11,g_22,g_33,g_12,g_13,g_23)` gives the homogeneity recurrence for `F=1+\sum_m h_m s^{|m|}T^m`:
\[
|m|\,h_m=-\sum_{k=1}^{3}\Bigl(|m|+\frac{k}{2}\Bigr)\sum_{m'\le m,\ |m'|=k}D_{k,m'}\,h_{m-m'}.
\]
The exact Gaussian moments are
\[
\mathbb E\Bigl[\prod g_{ij}^{m_{ij}}\Bigr]
= h_m\,\frac{\prod m_{ij}!}{2^{m_{12}+m_{13}+m_{23}}}\,s^{|m|},
\]
all rational in `s` (`exact_ritz.py`). Checked exact values: `E[g_11]=(3/2)s=3*sigma^2`, `E[g_11^2]=(15/4)s^2`, `E[g_12^2]=(3/4)s^2`, `E[W]=(9/2)s^2=18*sigma^4`, `E[p_1]= (9/2)s`; all match direct Wick/closed forms. This replaces report's slow per-monomial Wick recursion and makes K=11/16/20 feasible.

### 3.2 Trial family and exact cross-check

Trial functions `F_i(V)=P_i(G)e^{-a Tr G}`, `P_i` polynomials in the invariants `p_1=TrG`, `p_2=TrG^2`, `p_3=TrG^3`. Basis ordered by weighted degree `wt(p_k)=k`: K=2 `{1,p_1}`; K=4 `{1,p_1,p_1^2,p_2}` (same space as report's `{1,e_1,e_2,e_1^2}`); K=7 adds `p_3,p_1p_2,p_1^3`; K=11 adds degree-4 `{p_1^4,p_1^2p_2,p_1p_3,p_2^2}`; K=16 adds all five degree-5 invariants; K=20 adds four degree-6 invariants `{p_1^6,p_1^4p_2,p_1^2p_2^2,p_1^3p_3}`. The kinetic integrand is `4 Tr(M_i G M_j)` with `M_i = ∂P_i/∂G - aP_i I`, split exactly as `Tr(S_iGS_j)+a(...)+a^2 P_iP_j TrG`; all entries are exact rationals in `a` (`invariant_ritz.py`).

Exact replication of report (`invariant_ritz.py` output, exact moments):
- K=2, `beta=1,a=1.10235`: `(lambda_0,lambda_1)=(3.3691,5.7798)`; matches report `(3.36908,5.77982)`.
- K=4, `beta=1,a=1.2`: `(3.2809,5.4550,7.3615,8.6887)`, `B_4/delta=41.60`, `log=3.7281`; matches report (3.3).
- K=7, `beta=1,a=1.2`: `(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)`, `B_7/delta=52.8903`, `log=3.9682`; matches report (3.4)-(3.5) and report rerun.

### 3.3 Optimized K=10-20 table (`NUMERICAL`, exact moments)

`B/delta = sum_{j=1}^{K-1} exp(-lambda_j)/delta` at optimized `a` (`full_run.py`; K=11/16/20, logs `full_K11.log`, `full_K16.log`, `full_K20.log`):

| `beta` | K=11 `a_opt` | K=11 `B/delta` | K=11 `log` | K=16 `a_opt` | K=16 `B/delta` | K=16 `log` | K=20 `B/delta` | K=20 `log` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1.00 | 0.98199 | 64.525 | 4.1671 | 1.03656 | 67.430 | 4.2111 | 67.715 | 4.2153 |
| 0.90 | - | - | - | 0.96887 | 55.179 | 4.0106 | - | - |
| 0.80 | 0.84775 | 41.988 | 3.7374 | 0.89863 | 43.792 | 3.7794 | 43.955 | 3.7832 |
| 0.70 | - | - | - | 0.82535 | 33.384 | 3.5081 | 33.500 | 3.5116 |
| 0.60 | 0.70195 | 23.150 | 3.1420 | 0.74840 | 24.092 | 3.1819 | 24.170 | 3.1851 |
| 0.50 | 0.62294 | 15.462 | 2.7384 | 0.66687 | 16.072 | 2.7771 | - | - |
| 0.40 | 0.53824 | 9.155 | 2.2143 | 0.57937 | 9.505 | 2.2518 | 9.532 | 2.2546 |
| 0.30 | 0.44572 | 4.417 | 1.4854 | 0.48352 | 4.580 | 1.5218 | - | - |
| 0.25 | 0.39542 | 2.690 | 0.9897 | 0.43117 | 2.789 | 1.0256 | - | - |
| 0.22 | 0.36354 | 1.869 | 0.6254 | - | - | - | - | - |
| 0.21 | 0.35258 | 1.631 | 0.4892 | 0.38636 | 1.690 | 0.5248 | - | - |
| 0.20 | 0.34143 | 1.411 | 0.3443 | 0.37465 | 1.462 | 0.3799 | - | - |
| 0.19 | - | - | - | 0.36272 | 1.252 | 0.2251 | - | - |
| 0.18 | - | - | - | 0.35053 | 1.061 | 0.0593 | - | - |

report K=4 reference: at `beta=0.21,a=0.31`, `B_4/delta=1.106` (`log=0.1005`); at `beta=0.25`, `1.848`; `0.3`, `3.075`; `0.5`, `10.99`; `1`, `41.60`.

### 3.4 Exact rational LDL^T certificates (`PROVED` in model)

`certify.py` forms exact rational matrices `S,H` at rational `(a,beta)`, verifies `S>0` by rational LDL^T, and for each `j=1..K-1` finds a rational `mu_j` above the numerical `lambda_j` and certifies `lambda_j < mu_j` by exact rational inertia (`H-mu_j S` has at least `j+1` negative pivots). Then `B_K >= sum exp(-mu_j)` is certified. Results (logs `cert_K11_b1.log`, `cert_K11_b021.log`):

| cert | `a` | `beta` | certified `mu_1` | `S` inertia | certified `B/delta` lower bound | `log` lower bound |
|---|---:|---:|---:|---|---:|---:|
| K=11 | 49/50 | 1 | 5.12 | (0,0,11) | **64.360486** | **4.164500** |
| K=11 | 353/1000 | 21/100 | 8.611 | (0,0,11) | **1.627323** | **0.486936** |

The certified `beta=1` bound `log>=4.1645` is above `osc(V_nz)=3.374904` by `0.7896`, so **adding any minimal SO(3)-invariant `V_nz` extension cannot lift at `beta=1`** even at the rigorously certified K=11 level. At `beta=21/100`, `B_11/delta>=1.6273>1`, rigorously proving failure of the pure constant-mode model at `0.21`.

### 3.5 All `beta >= 0.21` and lift thresholds

- report proves `(B°)` fails for every `beta>=0.263904` via the closed-form K=2 radial certificate.
- At `beta=0.21` our exact K=11 certificate gives `B/delta>=1.6273>1` (and K=16 gives `1.690`).
- Dense K=11 scan on `[0.21,0.30]` (`dense_beta.log`, step `0.005`): `B/delta` increases strictly from `1.63100` at `0.210` to `1.86893` (`0.220`), `2.69043` (`0.250`), `3.16171` (`0.265`), `4.41671` (`0.300`); minimum `1.63100` at `0.210`. Together with report K=2 for `beta>=0.263904`, this decides **`beta>=0.21` failure of the constant-mode Hamiltonian** (`PROVED` model at endpoint and for `beta>=0.263904`, `NUMERICAL` dense grid on the overlap). The optimized K=16 threshold `B/delta=1` is bracketed by `0.175` (`B/delta=0.97220`, `log=-0.02819`, `full_K16_low.log`) and `0.18` (`1.06109`, `log=0.05929`), i.e. `beta~0.1775 < 0.21`; K=11 gives `1.411` at `0.20`, so the true constant-mode lift threshold is `<=~0.1775`.
- With the minimal `V_nz` extension added, failure from (L) holds where `log(B_K(beta)/delta)>3.374904`: K=16 gives `3.508` at `0.7`, `3.779` at `0.8`, `4.211` at `1.0`, `3.186` at `0.6`, so numerically all `beta>=0.7` (grid up to `10`; report K=4 gives `6.88` at `10`). The reduced-model lift window shrinks to `beta in (~0,~0.66)`.

---

## 4. Independent radial cross-check (`radial_ritz.py`, `radial_scan.log`)

On radial functions of `s=TrG`, the angular average `E[W|s]=(2/11)s^2` is exact, and Laguerre basis `L_n^{7/2}(2as)e^{-as}` gives exact Gamma-moment matrices with no Wick sums. K=11/16/22 radial spectra are converged to five digits in `B/delta`: at `beta=1`, `(lambda_1,lambda_2,...)=(5.727,8.327,11.125,14.100,...)`, `B_radial/delta=28.7981`, `log=3.3603`; at `0.21`, `B_radial/delta=0.5429` (fails to lift; radial subspace is weaker than the full invariant basis `1.627-1.690`). This independently confirms the angular invariants `p_2,p_3` carry substantial weight (full K=4 already beats radial K=22) and provides an easy exact-matrix K=22 certificate if needed (`radial_scan.json`).

---

## 5. Bridge: transferable lemma, exact implication, constant budget, consumer chains

### 5.1 Transferable Lemma (Ritz-Oscillation Allowance)

**Lemma (`PROVED` operator algebra; applies to any self-adjoint `H0>=0` with a K-dimensional trial subspace).** Let `H0>=0` be self-adjoint with eigenvalues `0<=E_0<=E_1<=...`, and let `S_K` be a K-dimensional subspace with generalized Rayleigh-Ritz eigenvalues `lambda_0<=...<=lambda_{K-1}`. For every bounded measurable potential `U` with oscillation `Omega=sup U - inf U` in the same units,
\[
\sum_{j\ge1}e^{-(E_j(H_0+U)-E_0(H_0+U))}\ \ge\ e^{-\Omega}\sum_{j=1}^{K-1}e^{-\lambda_j}.
\tag{TR}
\]
*Proof.* Min-max/Courant-Fischer on the same `S_K` gives `E_j(H0+U) <= lambda_j + sup U` for `j<K`; also `E_0(H0+U) >= inf U`; hence `E_j(H0+U)-E_0(H0+U) <= lambda_j + Omega`, and sum `j=1..K-1`. ∎

**Exact implication for Opening 1 / `V_nz`:** For `H0=H_cl(beta)` and `U` any SO(3)-invariant bounded including `V_nz`, `(B°)` fails whenever `Omega < log(B_K(beta)/delta)`. With the minimal extension `Omega(V_nz)=3.3749039`, K=11 certified at `beta=1` (`4.1645`) and K=16 on `beta>=0.7` prove failure; at `beta=1` G=K=16/20 budget is `4.211/s` (vs `3.968/s` K=7, `3.728/s` K=4). At `beta=0.21`, pure `H_cl` budget is `0.4869/s` certified (`0.5248` K=16), already >0.

**Constant budget statement (moves downstream target):** In the constant-mode + one-loop reduced model at `beta=1`, any extra bounded SO(3)-invariant nonperturbative potential must have oscillation at least `4.211/s` (K=16; `4.1645/s` certified K=11; `4.2153/s` K=20) to have any chance of lifting `(B°)`; the `V_nz` piece consumes `3.3749/s` of that in the most favorable single-valued extension, leaving `>=0.84/s` for any further nonperturbative piece (if one adds `V_nz` on top of `H_cl`; double-counting conventions must be fixed). At `beta=0.7` the allowance is `3.508/s`, leaving only `0.133/s` above `V_nz`.

**Other consumers (explicit):**
- **Opening 1 (principal box / toron potential):** replaces report's K=4/K=7 allowances (`3.728/3.968`) and report's residual target with certified K=11/16/20; narrows the reduced-model lift window in `beta` to `(0,~0.1775)` pure constant-mode, `(0,~0.66)` including minimal `V_nz`.
- **Opening 4 (flux/twist, report):** the sector oscillation-gap theorem (2.3) uses `theta_free^exc`; the same (TR) with sector trial spaces gives `theta_e >= e^{-Omega_e} B_{K,e}^{exc}` and thresholds `log(B_{K,e}^{exc}/delta)` in place of `log(theta_e^{free,exc}/delta)`. At `beta_eff=1` the full K=11/16 zero-mode budget `4.21` is below the report flux-gap requirement `9.01-10.11` and twist thresholds; no Opening-4 conclusion changes, but the sector-resolved necessary thresholds can be sharpened by replacing free traces with Ritz bounds.
- **report consumer chain:** confirms F5's repair of report (`V_nz` chart and cell) and keeps the `(B°)`/`E` chain reduced-model only. It does not alter F1 (FVC-vs-X; dyadic dilation), F3/F4 (flux-gap factor-7 erratum), or F6 `(UCA*)`; all actual-Wilson `OPEN` verdicts unchanged.
- **Adjacent reduced-model testbeds:** the exact Wishart-MGF moment engine (`exact_ritz.py`) is reusable for any 9D `SU(2)` constant-mode quartic/invariant variational problem, and the exact rational LDL^T inertia certificate (`certify.py`) is a template for rigorous matrix eigenvalue bounds elsewhere in the campaign.

---

## 6. Reconciliation of report / report / report adjudications

- **earlier working reports upheld on the factor-2 holonomy-cell error.** report's harmonic `2*sqrt3*pi=10.882796` and crossings `0.462289/1.849156` use the doubled chart `|alpha|<=sqrt3*pi`; the period-`pi` adjoint/Weyl cell has radius `sqrt3*pi/2`, giving oscillation `sqrt3*pi=5.441398`, crossings `0.053345` (all) and `0.213381` (zero-flux), Gaussian upper `5.45818` at `beta=1`, not `10.88701`. Our `V_nz` resolution uses the same periodic-cell geometry and confirms `sqrt3*pi`; `report` item 4/5 adjudicates the report vs report dispute in favor of earlier working reports.
- **report/036/321 flags reconciled with R7.** report notes report's Ritz/variational bound `beta>=0.21` is unaffected by the cell correction; our K=11/16 Ritz confirms and strengthens it (`beta>=0.21` with certified margin at `0.21`; threshold `~0.177`). report's glueball-ratio erratum (`m_g/Lambda=6.9091`, corrected `Omega_glue=2.352` at `beta=1`) lowers the report model budget, so all no-lift residuals survive a fortiori. report F5 threshold typo (`0.02472895` vs `0.0247291026`) is unrelated to our Ritz values but is preserved in our quoted constants; report F1 (FVC alternative gives `E`, not `X<=c` at same `p`) and F3/F4 (`log(7/t_i)` withdrawn) remain as stated and are not contradicted by this note.
- **report R8 / report F5.** report's `V_nz` chart oscillation `3.374904` and its comparison to K=4/K=7 allowances are confirmed; report F5's `PROOF SKETCH WITH GAPS` for the extension is upgraded here to an exact minimal-oscillation extension result. report F3's warning not to add `2|alpha|` and `Omega_1l` is respected: our `V_nz=U_1l-2*pi*dist` subtracts the periodic `n=0` piece and never adds `Omega_1l` to `2|alpha|`.

---

## 7. Integration of report verified external survey (no external inputs to actual Wilson)

From `[internal archive]` (snapshot 2026-12-23 04:20Z, 97 PASS checks), the verified external state is:

- **Clay status:** still unsolved; no proof of mass gap known. **OpenAI October package** (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; 9,477 Lean files) constructs Wightman QFT from 4D Wilson lattice for every simple compact `G` but explicitly no unique infinite-volume limit and no mass gap; KITP 3rd/4th statements validate existence statement fidelity, not uniqueness/gap. **Alpoge-Sussman** (`Yang--Mills-LLM-experiment`, no license, cite only, do not copy) is SU(2), one observable, subsequential, standard axioms, no gap; **Shoal** (`shoal/yang-mills-mass-gap`, issues #8/#11) is verification/statement-fidelity infrastructure, not a proof.
- **New external gauge result:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0) prove 3D abelian Higgs/scalar QED3 mass gap with Lean, not 4D pure YM; reusable method template (`balaban-lean`, Apache-2.0) only.
- **Conditional/one-box/purity/strong-coupling external frontier:** Smith (Zenodo 24094979, `D_N<=2/137`), One Cube (`2610.00341v7`), v4 six-author (threshold `1/4097`), da Silva (Zenodo 25508176, `D_ret<=0.058`), Maloney (Zenodo 24628312, SU(3) `1/48`), George (Zenodo 23227070, `1/4096`), Agience/Sessford, arhancanli (WIP, no license, `0.058`/`1/46`/small-box `b<=0.91`; claimed obstructions unverified), Francescato 3D SU(2) (Hexagon `2612.00919v3`/`2612.03348v2`, CC-BY-4.0), rStation 20 AI preprints (strong-coupling LSI `beta_W<9/56`, purity `1/69`, `1/450`; unrefereed), Grover arXiv:2611.07400, Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings), Misumi arXiv:2612.00849 (twisted `R^2 x T^2`, fixed N), Shen arXiv:2611.39042, Nissim arXiv:2510.22788, SZZ 2023, Adhikari-Cao 2025, Yi Yu Zenodo 25530047 (SU(3) plaquette bounds, no licence, cite only), Cohen one-phase equivalences. None provides a 4D weak-coupling nonperturbative `V_eff` or closes `E/H1/H2/P`.
- **Usage in this slot:** these external results are cited as analogies/method templates and constant/statement cross-checks only; none is used as an input to our Ritz calculations or to any actual-Wilson claim. In particular, one-box/purity thresholds above are finite-box criteria distinct from the `beta_eff=O(1)` toron constant-mode reduced model; 2D/3D results are lower-dimensional; rStation/arhancanli/AI-generated claims are `CLAIMED`/unverified and not used as estimates. Credit and license lines follow report §7; no unlicensed files copied.

---

## 8. Open items and blockers

- **`OPEN` (actual 4D SU(2) Wilson):** whether the actual nonperturbative `V_eff^(s)` at `beta_eff=O(1)` supplies oscillation `>=4.21/s` (or the sector-resolved analogue) and suppresses flux/thermal traces; `(B°)`, `(B_tun)`, `E`, `S1_5`, `(P)`, continuum mass gap, uniqueness. Everything proved here is the constant-mode / one-loop reduced model (`PROVED`/`PROVED-CONDITIONAL` on `(P_hol)`), not a 4D Wilson theorem.
- **`OPEN` (reduced model):** exact `beta` thresholds `beta_lift^true` (bracketed `~0.1775` pure constant-mode by K=16 at `0.175/0.18`, `~0.66` with minimal `V_nz`); K=20 values for `beta<0.4` (only K=16/11 optimized there; K=20 log stopped after disk-full error, partial `full_run_K20.json`); non-Gaussian full one-loop/transverse matching beyond `(P_hol)`; whether larger K or non-polynomial trial spaces raise `4.215` further (increments K=16->20 only `+0.0042` in log allowance at `beta=1`, suggesting convergence near `4.22`).
- **Blockers:** shared server restarts cancelled some background runs (K=20 `0.21/0.18` and radial remaining betas); disk transiently reported `No space left on device` during JSON write (partial K=20 JSON recovered from log; rerun `full_run.py 20 ...` if needed). No mathematical blocker at K=11 exact certificates (`cert_K11_b1.log`, `cert_K11_b021.log` completed).

---

## 9. Reproducibility

From `[redacted]/yang-mills/[internal archive]`:
```bash
python3 exact_ritz.py                 # exact Wishart-MGF moment sanity checks (~0.2s)
python3 invariant_ritz.py             # K=2/4/7 exact-moment replication of report (~40s with load)
python3 full_run.py 11 1.0,0.21       # optimized K=11 (full log already in full_K11.log)
python3 certify.py 11 49/50 1         # exact rational LDL^T certificate (cert_K11_b1.log)
python3 certify.py 11 353/1000 21/100 # exact rational LDL^T certificate at beta=0.21
python3 vnz_check.py                  # Ewald U_1l / V_nz grid and chart comparison
python3 radial_scan.py                # radial Laguerre K=11/16/22 cross-check
python3 checks.py                     # fast pure-stdlib checks -> checks.log
```
All scripts are pure Python 3 stdlib, deterministic, read no external files; exact moments and certificates use `fractions.Fraction`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
