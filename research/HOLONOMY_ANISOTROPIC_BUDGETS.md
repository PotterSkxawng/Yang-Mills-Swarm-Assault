# Anisotropic one-loop holonomy extrema and sharpened flux/vacuum budgets (revised)

**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `DISPUTE-ADJUDICATED`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status remains `OPEN`.** Every new theorem below is in the reduced principal-box holonomy/toron model (`PROVED` model algebra and exact inequalities), or transfers conditionally on the standard principal holonomy reduction (P_hol) (`PROVED-CONDITIONAL`). No new actual-Wilson theorem, no actual-Wilson counterexample, no breakthrough claim is made. External survey (report) supplies no competing new 4D weak-coupling input.

2. **Anisotropic one-loop global extrema (`PROVED`, sharpens/extends report).** For an arbitrary rectangular spatial torus `L1 x L2 x L3` and Euclidean time `T`, put `ell_j = L_j/T > 0`, `d = alpha/pi in R^3/Z^3`. The complete one-loop Casimir potential is
   \[
   U_{1\ell}(d;\ell)=\frac{2\ell_1\ell_2\ell_3}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
   \frac{1-\cos(2\pi m\cdot d)}{(\sum_j\ell_j^2m_j^2)^2}
   =\frac{2\ell}{\pi^2}\int_0^\infty t\big[K_t^{\ell}(0)-K_t^{\ell}(d)\big]\,dt,
   \qquad K_t^\ell(d)=\prod_{j=1}^3k_{t,\ell_j}(d_j).
   \tag{0.1}
   \]
   For **every** `ell_j>0` (arbitrary spatial anisotropy), `0=U(0) <= U(d) <= U(1/2,1/2,1/2)`, with the minimum attained only at `d in Z^3` and the maximum only at `d in (1/2+Z)^3`; hence
   \[
   \Omega_{1\ell}(\ell):=U(\tfrac12,\tfrac12,\tfrac12;\ell)
   =\frac{4\ell_1\ell_2\ell_3}{\pi^2}\sum_{m_1+m_2+m_3\ {\rm odd}}
   \frac{1}{(\sum_j\ell_j^2m_j^2)^2}.
   \tag{0.2}
   \]
   Proof: each 1D factor is a Jacobi triple product
   \(k_{t,\ell}(x)=\prod_{n\ge1}(1-q^{2n})(1+2q^{2n-1}\cos2\pi x+q^{4n-2})\), `q=e^{-t\ell^2}`, every factor is positive and strictly decreasing on `[0,1/2]`; hence `K_t(0) >= K_t(d) >= K_t(c)` pointwise for all `t>0`, and integration preserves the inequalities. The isotropic theorem of report is the special case `ell_1=ell_2=ell_3=2`; its certified interval `Omega_1l in [2.0664941509415617423521, 2.0664941509415617423523]` (report) is confirmed within integrator accuracy (`2.066494079` at `n=70`, `2.066494147` at `n=140`; `checks.log` §2). At the other half-lattice points `d in {0,1/2}^3` the gradient vanishes termwise, so they are finite smooth critical points (not global extrema; e.g. `U(1/2,0,0)=1.605241` in report); their saddle classification is not needed here.

3. **Anisotropic shape scaling (`PROVED` laws; `NUMERICAL` shape tables).** Homogeneity `Omega_1l(lambda ell)=lambda^{-1}Omega_1l(ell)`; uniform spatial aspect `rho=L/T`: `Omega_1l(rho)=2 Omega_1l(2)/rho`. Writing `ell_j=rho r_j` with `r1 r2 r3=1`, `x_j=x r_j^2` with `x=1/(2 beta_eff rho)`, and
   \[
   S(r)=\sum_{m_1+m_2+m_3\ {\rm odd}}\frac{1}{(r_1^2m_1^2+r_2^2m_2^2+r_3^2m_3^2)^2},\qquad
   \Omega_{1\ell}(r;\rho)=\frac{4}{\pi^2\rho}S(r),
   \]
   the cube `r=1` is a strict local (and numerically global) minimizer of `S(r)` at fixed product: `S(e^{eps},e^{-eps},1)/S(1)=1+3.1548 eps^2+O(eps^4)` (`Hessian(log S)` on `sum v_j=0` has eigenvalue `~3.15`), and `S/S(1)=1.00791,1.03197` at `eps=0.05,0.10`. The pointwise heat-kernel summand is also numerically cube-minimized: with the accurate theta-product evaluation `H_t(shape)/H_t(cube)-1 = +4.100e-3` at `t=1, eps=0.2`, `+1.0946` at `t=5, eps=0.2`, and `1+O(1e-15)` at `t=0.05` (Poisson dual exponential flatness `e^{-pi^2/(t max u)}`); no small-`t` sign change occurs, so `S=\int t H_t dt` cube-minimization is plausible termwise, but a proof of `H_t(shape)>=H_t(cube)` for all `t` or of the integrated inequality remains `OPEN`. Exact asymptotic (`PROVED`): along `r=(e^{b/2},e^{b/2},e^{-b})`, `S(r)=(pi^4/48)e^{4b}(1+O(e^{-9b/2}))`, so
   \[
   \Omega_{1\ell}(r;\rho)=\frac{\pi^2}{12\rho}e^{4b}\big(1+O(e^{-9b/2})\big),
   \qquad
   \Omega_{\rm crit}^{\rm shape}(b)=b+O(1),
   \]
   while `theta_free ~ (1/2)sqrt(pi/x) r_3^{-1}`. Thus `Omega_1l/Omega_crit^shape -> infinity`: for every fixed `beta_eff,rho`, sufficiently anisotropic boxes have `Omega_1l > Omega_crit` (`PROVED`). At `beta_eff=1, rho=2` the crossing is at `b*=0.8247718`, `r=(1.51042,1.51042,0.43834)`, `Omega_1l=Omega_crit=12.091537` (`NUMERICAL`, with `U(0.80)<Omega_crit<U(0.85)`). This corrects the scope of report §5.3: the cube minimizes the free-trace threshold, but anisotropy can (and in extreme anisotropy does) make the one-loop oscillation exceed it, flipping the one-loop budget obstruction; whether the full one-loop Hamiltonian passes `(B°)` there is `OPEN`.

4. **Sharpened vacuum/flux-sector budget (`PROVED`).** Let `H=-x Delta+U` on the centre-invariant holonomy model, `Omega=osc U`, and suppose the global ground state lies in centre-flux sector `e*`. Then, with `Z_all=Tr e^{-x Delta}=(theta_3(x)^3+1)/2=1+theta_free` and `eps_{e*,0}=x|e*|^2=xw` (isotropic; `sum_j x_j e*_j` in general),
   \[
   \boxed{\ \theta=\sum_{k\ge1}e^{-(E_k-E_0)}\ \ge\ e^{-\Omega}\big[e^{xw}Z_{\rm all}-1\big].\ }
   \tag{0.3}
   \]
   Hence: (i) for zero-flux vacuum `w=0`, `Omega>=Omega_crit=log(theta_free/delta)` (reproduces report); (ii) for any nonzero-flux vacuum `w>=1`, `Omega>=tilde tau_w:=log((e^{xw}Z_all-1)/delta) > Omega_crit` strictly (`PROVED`), with penalty `tilde tau_w-Omega_crit = log(1+(e^{xw}-1)Z_all/(Z_all-1)) >= log(1+xw)` (`PROVED`). Thus zero-flux is the **unique** cheapest vacuum sector for every `beta_eff>0` and every shape (`eps_{e*,0}>=0`, minimized at `e*=0`). At `beta_eff=1`: `Omega_crit^0=9.837231`, `Omega_crit=12.091537`, and `tilde tau_1=12.351645`, `tilde tau_2=12.609447`, `tilde tau_3=12.865481` (penalties `+0.260108,+0.517910,+0.773944`). This strictly sharpens report's sector-only thresholds `tau_w=(9.956821,10.288959,10.598504)` at `beta=1`, which counted only the vacuum sector's own excitations and omitted the global trace comparison; any nonzero-flux vacuum now lies strictly **above the top** of the corrected `9.84-12.09` window. The bound is sharp in the abstract two-block scalar class (constant potential per sector; exact equality in `checks.log` §1) but sharpness for local multiplication potentials is `OPEN`.

5. **Corrected threshold window and flux-gap budget (`PROVED` arithmetic; `NUMERICAL` roots).** At `beta_eff=1` the certified pair is
   \[
   \Omega_{\rm crit}^0(1)\in[9.83723064334269472442,\,9.83723064334269472443],\qquad
   \Omega_{\rm crit}(1)\in[12.09153731056198721328,\,12.09153731056198721329],
   \]
   i.e. the corrected window **9.84-12.09** (not 9.84-12.12). `12.12` is `Omega_crit` at `beta=1.0187282522`; `9.84` is `Omega_crit^0` at `beta=1.0015193886`; this fixes the residual "9.84-12.12" wording in report §0 item 6. The sharp cubic flux-gap ceiling of report at `beta=1` is `Omega >= L+log3-x = 9.8594646002`, exceeding `Omega_crit^0` by `0.0222339568`; it dominates `Omega_crit^0` for `beta<beta_f=1.0142415725` (`NUMERICAL` root) and is strictly below `Omega_crit` for all `beta>0` (`PROVED` in §3.1). Effective zero-flux-centre bound at `beta=1`: `max(Omega_crit^0,Omega_F)=9.8594646002`, still below `Omega_crit=12.0915373106`. For anisotropic shape the ordered-level flux-gap ceiling becomes `Omega >= max_{j=1,2,3}(log(j/delta)-x_{(j)})` with `x_{(j)}` the sorted `x_j` (`PROVED` min-max + ordering); at the crossing shape `b*=0.82477` it weakens to `9.5391 < 9.8595`, while `Omega_crit` stays `~12.0915`.

6. **Corrected periodic Weyl cell (`DISPUTE-ADJUDICATED`, verified).** The adjoint/Weyl holonomy cell of period `pi` has Voronoi radius `sqrt(3)pi/2` around `pi Z^3`; the harmonic zero-point function `2|alpha|` therefore has oscillation `2*(sqrt(3)pi/2)=sqrt(3)pi=5.4413980927`, not the chart value `2*sqrt(3)pi=10.8827961854` on the doubled non-periodic chart `[-pi,pi]^3`. Corrected crossings: `Omega_crit=sqrt(3)pi` at `beta=0.053345290`, `Omega_crit^0=sqrt(3)pi` at `0.213381159` (chart artifacts `0.462289009`, `1.849156035` for `2sqrt(3)pi`). report's full non-adiabatic variational obstruction (`K=4` for `beta>=0.21`, `K=7` at `beta=1`) is independent and survives; its harmonic lift-window language must cite the corrected roots (consistent with report/036/321).

---

## 1. Setup, reduced model, and scope (`QUOTE`/`PROOF SKETCH WITH GAPS`)

For fixed `s>0`, the principal box of earlier working reports/report has spatial sides `L=2s`, Euclidean time `T=s`, spacing `a_N=1/N`, and running coupling `beta_eff(s)=c_1(C(h)-log s)+o(1)`, `c_1=11/(3 pi^2)`. The reduced constant-holonomy Hamiltonian is
\[
\widehat H=-x\Delta_M+U_{\rm eff},\qquad x=\frac{1}{4\beta_{\rm eff}}=\frac{1}{2\beta_{\rm eff}\rho}\ (\rho=L/T=2),\qquad M=T^3/\mathbb Z_2,
\]
where `U_eff=s V_eff` is `pi`-periodic in the adjoint holonomy coordinate `alpha_j` (equivalently `d=alpha/pi` has period 1 and Weyl-evenness `d~-d`) and centre-invariant under `alpha->alpha+pi k`. The free Weyl-even spectrum on `M` is `x|m|^2`, one state per orbit `{+m,-m}`, `m in Z^3`, trace `Z_all=(theta_3(x)^3+1)/2=1+theta_free`, `theta_free=(theta_3(x)^3-1)/2`; zero-flux keeps even momenta, `theta_free^0(x)=theta_free(4x)`. Min-max gives the oscillation theorem `theta(s)>=e^{-Omega}theta_free(x)` and necessary failure threshold `Omega_crit=max(0,log(theta_free/delta))`, `delta=e^{1/8192}-1=1.2207776338377108e-4` (`QUOTE` earlier working reports; re-derived in `checks.py` §0). The transfer from actual 4D SU(2) Wilson to this Hamiltonian is (P_hol) (`PROOF SKETCH WITH GAPS`; conditional statements below are `PROVED-CONDITIONAL` on it). No actual-Wilson computation is performed.

For anisotropic boxes `L_j=T ell_j` (`V=T^3 ell_1 ell_2 ell_3`), multiplying the Hamiltonian by `T` gives
\[
x_j=\frac{T L_j^2}{2\beta_{\rm eff}V}=\frac{\ell_j^2}{2\beta_{\rm eff}\ell_1\ell_2\ell_3},\qquad
\varepsilon_m=\sum_j x_j m_j^2,\qquad
\theta_{\rm free}(x_1,x_2,x_3)=\frac{\prod_{j=1}^3\theta_3(x_j)-1}{2},
\tag{1.1}
\]
with `Omega_crit=log(theta_free/delta)` and zero-flux trace `theta_free^0=theta_free(4x_1,4x_2,4x_3)` (`QUOTE` report; re-derived). The spatial cube at fixed `(V,T,beta_eff)` fixes product `x_1x_2x_3` and minimizes `theta_free` by log-convexity of `u->log theta_3(e^u)` (report Lemma 2.2, re-checked numerically here).

---

## 2. Anisotropic one-loop potential and exact extrema

### 2.1 Poisson derivation (`PROVED` continuum one-loop algebra)

With constant Cartan holonomy `A_j=alpha_j/L_j`, `d_j=alpha_j/pi`, the 4 real charged modes give `E_1l=4 pi sum_{n in Z^3} sqrt(sum_j (n_j+d_j)^2/L_j^2)`, and `\widehat U_1l=T E_1l`. Poisson summation on `f(x)=(x^T A x)^{1/2}`, `A=diag(1/L_j^2)`, uses the 3D Fourier transform `\hat f(xi)=-(det A)^{-1/2}/(2\pi^3)(xi^T A^{-1}xi)^{-2}`; subtracting `d=0` yields
\[
\widehat U_{1\ell}(d;L,T)
=\frac{2T L_1L_2L_3}{\pi^2}\sum_{m\ne0}\frac{1-\cos(2\pi m\cdot d)}{(\sum_jL_j^2m_j^2)^2}
=\frac{2\ell}{\pi^2}\sum_{m\ne0}\frac{1-\cos(2\pi m\cdot d)}{(\sum_j\ell_j^2m_j^2)^2},
\tag{2.1}
\]
where `ell=ell_1 ell_2 ell_3`, `ell_j=L_j/T`. This is the anisotropic generalization of report (0.1). For `ell_j=2` it reduces to the certified isotropic potential (`U1l(1/2,1/2,1/2)=2.0664941509...`, report). The same expression equals the heat-kernel integral in (0.1): `\int_0^\infty t e^{-t\sum\ell_j^2m_j^2}dt=1/(\sum\ell_j^2m_j^2)^2`.

### 2.2 Theorem 2.1 (global extrema for arbitrary anisotropy; `PROVED`)

Let `ell_j>0` and `U(d)` be given by (0.1)/(2.1). Define `k_{t,\ell}(x)=\sum_{n\in Z}e^{-t\ell^2n^2}e^{2\pi i n x}`. By Poisson summation and the Jacobi triple product (`q=e^{-t\ell^2}\in(0,1)`),
\[
k_{t,\ell}(x)=\sqrt{\frac{\pi}{t\ell^2}}\sum_{n\in\mathbb Z}e^{-\pi^2(n+x)^2/(t\ell^2)}
=\prod_{n=1}^{\infty}(1-q^{2n})\big(1+2q^{2n-1}\cos(2\pi x)+q^{4n-2}\big).
\tag{2.2}
\]
Each factor is `>= (1-q^{2n-1})^2>0` and has derivative `-4\pi q^{2n-1}\sin(2\pi x) <0` on `(0,1/2)`; thus `k_{t,\ell}` is even, 1-periodic, positive, and strictly decreasing on `[0,1/2]`. Hence for every `t>0` and all `d`, after reducing each coordinate to `[0,1/2]`, `K_t(0)=\prod_j k_{t,\ell_j}(0) >= K_t(d)=\prod_j k_{t,\ell_j}(d_j) >= K_t(1/2,1/2,1/2)`. The integral `\int_0^\infty t[K_t(0)-K_t(d)]dt` converges absolutely (small `t`: `t K_t(0)=O(t^{-1/2})`; large `t`: `O(e^{-t\min\ell^2})` for `d\notin Z^3`, zero for `d=0`), so integrating preserves the inequalities: `0<=U(d)<=U(c)`. Equality in the lower bound requires all `k_{t,\ell_j}(d_j)=k_{t,\ell_j}(0)` for a.e. `t`, i.e. all `d_j in Z`; equality in the upper bound requires all `d_j in 1/2+Z`. `\square`

**Corollary 2.2 (`PROVED`).** For all `ell_j>0`, the exact one-loop oscillation is (0.2):
\[
\Omega_{1\ell}(\ell)=\frac{4\ell}{\pi^2}\sum_{m_1+m_2+m_3\ {\rm odd}}\frac{1}{(\sum_j\ell_j^2m_j^2)^2}
=\frac{2\ell}{\pi^2}\int_0^\infty t\Big[\prod_j\theta_3(e^{-t\ell_j^2})-\prod_j\theta_4(e^{-t\ell_j^2})\Big]dt.
\]
At `ell=(2,2,2)`: `\Omega_{1\ell}\in[2.0664941509415617423521,2.0664941509415617423523]` (certified by report; our independent heat-kernel integrator gives `2.066494079` at `n=70` and `2.066494147` at `n=140`, converging to the interval). Also `Z_3(2)=\sum_{m\ne0}|m|^{-4}=16.5323159597616696428669...`, and `S(1,1,1)=(\pi^2/4)\Omega_{1\ell}=10.1977398587...`.

### 2.3 Shape scaling and anisotropy tables (`PROVED` scalings; `NUMERICAL` table)

1. **Homogeneity.** `U(d;\lambda\ell)=\lambda^{-1}U(d;\ell)` and `\Omega_{1\ell}(\lambda\ell)=\lambda^{-1}\Omega_{1\ell}(\ell)` for `\lambda>0` (immediate from (0.1): `K_{\lambda^2 t}^{\lambda\ell}(d)=K_t^\ell(d)`; substitute `u=\lambda^2t`).
2. **Uniform spatial aspect** `L_j=L=\rho T`: `\ell_j=\rho`, so `\Omega_{1\ell}(\rho)=(\rho^3/\rho^4)*4/\pi^2 \sum_{odd}|m|^{-4}=(2/\rho)\Omega_{1\ell}(2)`; and `x=1/(2\beta_{\rm eff}\rho)` depends only on `\tilde\beta=\rho\beta_{\rm eff}/2`. Thus all isotropic thresholds scale by `\beta_{\rm eff}^{\rm crit}(\rho)=(2/\rho)\beta_{\rm eff}^{\rm crit}(2)` (reproducing and extending report §4.3 to the full one-loop).
3. **Spatial shape at fixed `rho`:** `L_j=\rho T r_j`, `r_1r_2r_3=1`, `\ell_j=\rho r_j`, `x_j=x r_j^2`, `x=1/(2\beta_{\rm eff}\rho)`, and `\Omega_{1\ell}(r;\rho)=(4/(\pi^2\rho))S(r)` with `S(r)=\sum_{m\ \rm odd}(\sum_j r_j^2m_j^2)^{-2}`. Principal isotropic values: `\rho=2,r=1`; `S(1)=10.1977398587`, `\Omega_{1\ell}(2)=2.0664941509`.
4. **Local shape curvature (`NUMERICAL`).** Along `r=(e^{eps},e^{-eps},1)`:
   `S/S(1)=1.0012619, 1.0079101, 1.0319730` at `eps=0.02,0.05,0.10`; `(S/S(1)-1)/eps^2 -> 3.1548` as `eps->0`. Along `r=(e^a,e^a,e^{-2a})`: `S/S(1)=1.025544` at `a=0.05`. `Hessian(log S)` at `v=0` (with `v_j=log r_j`) is `[[2.102,-1.051,-1.051],[-1.051,2.102,-1.051],[-1.051,-1.051,2.102]]` (NUMERICAL, finite difference), whose constrained eigenvalue on `\sum v_j=0` is `3.153>0`; the radial direction is flat (homogeneity). So the cube is a strict local minimum of `S` on the fixed-product surface; the global inequality `S(r)>=S(1)` for all `r_1r_2r_3=1` is strongly supported by all scanned shapes (including generic `(e^a,e^b,e^{-a-b})`) but its proof is `OPEN`.
5. **Pointwise heat-kernel evidence (`NUMERICAL`, corrected exploratory error).** `H_t(u)=\sum_{m\ \rm odd}e^{-t\sum u_jm_j^2}=\frac12[\prod_j\theta_3(e^{-tu_j})-\prod_j\theta_4(e^{-tu_j})]` (with `u_j=r_j^2`) is numerically **minimized at `u=(1,1,1)`** for every tested `t`: at `eps=0.2` (`u=(e^{0.4},e^{-0.4},1)`) the relative excess is `O(1e-15)` at `t=0.05` (Poisson dual saddle gives exponential flatness `e^{-\pi^2/(t\max u_j)}`), `+5.21e-6` at `t=0.5`, `+4.100e-3` at `t=1`, and `+1.0946` at `t=5`. An earlier exploratory direct lattice sum truncated at `|m_i|<=10` gave a spurious negative sign at `t=0.05`; the theta-product/Poisson evaluation corrects it (the direct sum is not uniformly dominated by small `|m|` when `t u_j` is small). Thus pointwise `H_t(shape)>=H_t(cube)` is supported numerically and would imply `S(r)>=S(1)` by integration, but a proof of either pointwise or integrated inequality is `OPEN`.
6. **Extreme anisotropy asymptotics (`PROVED`).** Let `r=(e^{b/2},e^{b/2},e^{-b})` (`b->\infty`), so `r_3=e^{-b}->0`, `r_1=r_2=r_3^{-1/2}`. In `S(r)`, the terms with `m_1=m_2=0`, `m_3` odd contribute exactly
   \[
   r_3^{-4}\sum_{\substack{m_3\in\mathbb Z\\m_3\ {\rm odd}}}\frac1{m_3^4}
   =\frac{\pi^4}{48}\,r_3^{-4}=\frac{\pi^4}{48}e^{4b}.
   \]
   All remaining terms have `(m_1,m_2)\ne(0,0)` or `m_3` even with odd parity; writing `A_j=r_j^2m_j^2` and using `(A_1+A_2+r_3^2m_3^2)^{-2}<=...` plus `\sum_{m_3}(B+r_3^2m_3^2)^{-2}<=C B^{-3/2}/r_3`, their total is `O(r_3^{1/2})=O(e^{-b/2})` because `r_1^2=r_2^2=r_3^{-1}`. Hence
   \[
   S(r)=\frac{\pi^4}{48}e^{4b}\big(1+O(e^{-9b/2})\big),\qquad
   \Omega_{1\ell}(r;\rho)=\frac{\pi^2}{12\rho}e^{4b}\big(1+O(e^{-9b/2})\big).
   \tag{2.3}
   \]
   At `\rho=2,b=1.5`: leading `(\pi^2/24)e^6=165.9034`, numerical `U_{\max}=166.58` (`ratio 1.0039`, consistent with `O(e^{-6.75})`); at `b=0.8,0.82477,0.85`: `11.0526,12.09154,13.2623`.
7. **Free trace along the same ray (`PROVED` asymptotic).** `x_1=x_2=x e^b\to\infty` gives `\theta_3(x e^b)->1`; `x_3=x e^{-2b}\to0` gives `\theta_3(x_3)\sim\sqrt{\pi/x_3}=\sqrt{\pi/x}\,e^b`. Hence
   \[
   \theta_{\rm free}\sim\frac12\sqrt{\frac{\pi}{x}}\,e^b(1+o(1)),\qquad
   \Omega_{\rm crit}^{\rm shape}(b)=b+\log\frac{\sqrt{\pi/x}}{2\delta}+o(1)=b+9.583+o(1)\ (\beta=1),
   \]
   and `\Omega_{1\ell}/\Omega_{\rm crit}^{\rm shape}\sim \mathrm{const}\,e^{4b}/b\to\infty`. Consequently for every fixed `(\beta_{\rm eff},\rho)` there is a finite threshold `b_0(\beta_{\rm eff},\rho)` with `\Omega_{1\ell}>\Omega_{\rm crit}` for `b>b_0`: **extreme anisotropy evades the one-loop oscillation obstruction in the reduced model** (it does not prove `(B°)`; the actual trace of the one-loop Hamiltonian is not estimated).
8. **Crossing at the principal coupling (`NUMERICAL`).** At `\beta=1,\rho=2`, `U_{\max}(b)-\Omega_{\rm crit}^{\rm shape}(b)` is `-1.0389` at `b=0.80` and `+1.1708` at `b=0.85`; bisection at `n=240,T=60` gives crossing `b*=0.82477182`, `r_1=r_2=e^{b*/2}=1.51042`, `r_3=e^{-b*}=0.43834`, `U_{\max}=12.0915367`, `\Omega_{\rm crit}^{\rm shape}=12.0915374` (both equal to the cube threshold within `1e-6` because the free trace is nearly shape-independent; `\theta_{\rm free}` changes by `<1e-6` from cube to `b*`). At `b*`, `x_j` are `x_1=x_2=0.5703`, `x_3=0.0480`.
9. **Anisotropic ordered flux-gap ceiling (`PROVED` model).** Let `x_{(1)}<=x_{(2)}<=x_{(3)}` sort the axial free gaps `x_j`. The three axial flux sectors `e_j` have free ground energies `x_j`; ordered min-max (`E_{e_{(j)},0}-E_0 <= x_{(j)}+\Omega`) plus the `(B°)` ordered spectral bound `\varepsilon_j^{H}>=log(j/\delta)` (`j`-th eigenvalue with multiplicity) gives
   \[
   \Omega\ \ge\ \max_{j=1,2,3}\Big(\log\frac{j}{\delta}-x_{(j)}\Big)
   \]
   (so the cubic case `x_{(j)}=x` recovers `\log(3/\delta)-x=9.8594646` at `\beta=1`, report). At the crossing shape `b*` (`x_{(1)}=0.0480,x_{(2)}=x_{(3)}=0.5703`) this ceiling weakens to `\max(8.9628,9.1314,9.5392)=9.5392<9.8595`. Hence shape anisotropy weakens the flux-gap ceiling while leaving `\Omega_{\rm crit}` at `~12.0915`; the all-sector trace bound remains the dominant necessary threshold there.
10. **What shape is "best" (`NUMERICAL`/`PROVED` partial).** At fixed `(V,T,\beta_{\rm eff})`, the cube minimizes `\theta_{\rm free}` and hence `\Omega_{\rm crit}` (report Lemma 2.2; re-checked). It also locally minimizes `\Omega_{1\ell}` at fixed `\rho` (`S` local curvature positive). It does **not** minimize the ratio `\Omega_{1\ell}/\Omega_{\rm crit}` at fixed volume; that ratio diverges in extreme anisotropy. Therefore "cube is the most favourable shape for a lift" holds only for the free-trace threshold: any public statement should not extend it to the full one-loop budget.

---

## 3. Corrected threshold window and sharpened flux/vacuum sector budgets

### 3.1 Certified window and threshold table (`PROVED` intervals quoted from earlier working reports; independent float checks)

Constants: `c=1/8192`, `\delta=e^c-1=1.2207776338377107650e-4`, `L=\log(1/\delta)=9.010852311502157306`, `\log3=1.098612288668109691`. Certified at `\beta_{\rm eff}=1`:
\[
\Omega_{\rm crit}(1)\in[12.09153731056198721328,\ 12.09153731056198721329],\quad
\Omega_{\rm crit}^0(1)\in[9.83723064334269472442,\ 9.83723064334269472443],
\]
`\Omega_{1\ell}\in[2.0664941509415617423521,2.0664941509415617423523]`; residual `\Omega_{\rm crit}-\Omega_{1\ell}=10.0250431596...`, `\Omega_{\rm crit}^0-\Omega_{1\ell}=7.7707364924...` (report). `checks.py` §0 reproduces all to `1e-11` (float).

\[
\begin{array}{c|c|c|c|c|c|c|c}
\beta_{\rm eff}&x&\Omega_{\rm crit}^0&\Omega_F:=L+\log3-x&\Omega_{\rm crit}
&\tilde\tau_1&\tilde\tau_2&\tilde\tau_3\\ \hline
0.10&2.500&0.109555&7.609465&7.769799&11.698986&14.259540&16.764352\\
0.20&1.250&5.122911&8.859465&9.414075&11.053906&12.392367&13.666334\\
0.40&0.625&7.769799&9.484465&10.646885&11.358529&12.026995&12.674507\\
0.50&0.500&8.371133&9.609465&11.008922&11.560900&12.091159&12.609076\\
\mathbf{1.00}&\mathbf{0.250}&\mathbf{9.837231}&\mathbf{9.859465}&\mathbf{12.091537}&\mathbf{12.351645}&\mathbf{12.609447}&\mathbf{12.865481}\\
2.00&0.125&11.008922&9.984465&13.145994&13.272872&13.399527&13.525985\\
10.0&0.025&13.482982&10.084465&15.567409&15.592444&15.617478&15.642512
\end{array}
\tag{3.1}
\]
`Omega_F` (report flux-gap ceiling) dominates `Omega_crit^0` on `\beta<beta_f=1.0142415725` (`NUMERICAL` root; at `\beta=1`, `Omega_F-Omega_crit^0=0.0222339568`). `Omega_F` is **strictly below** `Omega_crit` for every `\beta>0` (`PROVED`): writing `\theta_3(x)=1+a` with `a>=2e^{-x}>0`, `(1+a)^3-1=3a+3a^2+a^3>6e^{-x}`, so `\theta_{\rm free}=( \theta_3(x)^3-1)/2>3e^{-x}` and `\Omega_{\rm crit}-\Omega_F=\log(\theta_{\rm free}/(3e^{-x}))>0`; hence `max(0,\Omega_{\rm crit})>=Omega_F` when `\Omega_{\rm crit}>0`, and `\Omega_F<=0` when `\Omega_{\rm crit}=0` (`x>=x^*=10.10955`). The all-sector trace bound is therefore always the binding all-sector ceiling. New nonzero-flux vacuum thresholds `\tilde\tau_w` (3.2) dominate both `Omega_crit` and the old report values at every `\beta`:

\[
\begin{array}{c|ccc|ccc}
\beta&\tau_1^{\rm old}&\tau_2^{\rm old}&\tau_3^{\rm old}
&\tilde\tau_1&\tilde\tau_2&\tilde\tau_3\\ \hline
0.40&8.001999&9.318343&10.136238&11.358529&12.026995&12.674507\\
1.00&9.956821&10.288959&10.598504&12.351645&12.609447&12.865481\\
2.00&11.080663&11.220384&11.358198&13.272872&13.399527&13.525985\\
10.0&13.502538&13.527815&13.553084&15.592444&15.617478&15.642512
\end{array}
\]
(old `\tau_w` = report sector-only thresholds `log(theta_w^{exc}/\delta)`; reproduced to `1e-6` in `checks.py` §1; old `\tau_1-\Omega_{\rm crit}=-2.1347` at `\beta=1`, whereas new `\tilde\tau_1-\Omega_{\rm crit}=+0.2601`).

**Erratum / rounding audit (`ERRATUM`).** report §0 item 6 and some downstream text write the window as `9.84-12.12`; the certified `\beta=1` pair is `(9.8372306433, 12.0915373106)` = **9.84-12.09** (report already records the corrected window). `12.12` solves `\Omega_{\rm crit}(\beta)=12.12` at `\beta=1.0187282522`; `9.84` solves `\Omega_{\rm crit}^0(\beta)=9.84` at `\beta=1.0015193886`. report's wrong free-rotor roots (`0.02472895,0.09891581`) and report's glueball ratio typo (`m_g/\Lambda=2.09` vs `3.8/0.55=6.90909`) were already adjudicated by report/321; `checks.py` re-verifies the ratio. No other numerical discrepancy in the replicated earlier working reports/report tables was found.

### 3.2 Theorem 3.1 (sector-resolved vacuum budget; `PROVED` reduced model)

Let `H=-x\Delta+U` on the centre-invariant holonomy model with `\Omega={\rm osc}\,U`, eigenvalues `E_0<=E_1<=...`, ground state in flux sector `e*` (weight `w=|e*|`; anisotropic: `\varepsilon_{e*,0}=\sum_j x_j e*_j`), and free sector spectra `\varepsilon_{e,k}`. Write `Z_{\rm all}=\sum_{e,k}e^{-\varepsilon_{e,k}}=(theta_3(x)^3+1)/2=1+theta_free`.

**Proof.** For every `(e,k)`, min-max gives `E_{e,k}>=\varepsilon_{e,k}+\inf U`. Testing the free ground state of `e*` in `H_{e*}` gives `E_0=E_{e*,0}<=\varepsilon_{e*,0}+\inf U+\Omega`. Hence for every `(e,k)\ne(e*,0)`,
\[
E_{e,k}-E_0\ \ge\ \varepsilon_{e,k}-\varepsilon_{e*,0}-\Omega .
\]
Summing `e^{-(E_{e,k}-E_0)}` over all `(e,k)\ne(e*,0)`:
\[
\theta=\sum_{(e,k)\ne(e*,0)}e^{-(E_{e,k}-E_0)}
\ge e^{-\Omega}e^{\varepsilon_{e*,0}}\sum_{(e,k)\ne(e*,0)}e^{-\varepsilon_{e,k}}
=e^{-\Omega}\big[e^{\varepsilon_{e*,0}}Z_{\rm all}-1\big].
\]
`\square`

**Corollaries (`PROVED`).**
1. `e*=0` (`w=0`, `\varepsilon_{e*,0}=0`): `\theta>=e^{-\Omega}(Z_{\rm all}-1)=e^{-\Omega}\theta_{\rm free}`, hence `\Omega>=\Omega_{\rm crit}` (exactly earlier working reports).
2. `e*\ne0` (`w>=1`): `\theta<=\delta` requires
   \[
   \Omega\ \ge\ \tilde\tau_{e*}:=\log\frac{e^{\varepsilon_{e*,0}}Z_{\rm all}-1}{\delta}
   \ =\Omega_{\rm crit}+\log\Big(1+\frac{(e^{\varepsilon_{e*,0}}-1)Z_{\rm all}}{Z_{\rm all}-1}\Big)
   \ >\ \Omega_{\rm crit}
   \]
   because `e^{\varepsilon_{e*,0}}-1>0` and `Z_{\rm all}/(Z_{\rm all}-1)>1`. Since `\varepsilon_{e*,0}=\sum_jx_je_j^*` is minimized uniquely at `e*=0` for all `x_j>0`, **zero-flux is the unique cheapest vacuum sector for every coupling and every shape**. In the isotropic case `\tilde\tau_w` is strictly increasing in `w=1,2,3`; the penalty obeys the elementary bound `\tilde\tau_{e*}-\Omega_{\rm crit}>=\log(1+\varepsilon_{e*,0})` (`PROVED`, since `e^\varepsilon-1>=\varepsilon`). For anisotropic shape with `x_j\to0` along a narrow direction, the penalty for flux along that direction vanishes like `x_j` (`\tilde\tau_{e_j}-\Omega_{\rm crit}=O(x_j)`), but remains strictly positive.
3. **Sharpness (`PROVED` abstract class).** In the two-block scalar class (free energies `0` and `x`, potential constant `U_0=Omega`, `U_1=0` on the two blocks), vacuum is in block 1 and `\theta=e^{-(\Omega-x)}=e^{-\Omega}(e^x\cdot(1+e^{-x})-1)`; equality holds in (0.3). Whether a local multiplication potential `U(\alpha)` on `T^3/\mathbb Z_2` attains equality for `e*\ne0` is `OPEN` (the bound uses only sector decomposition and oscillation).
4. **Comparison with report.** report eq. (2.3) gives `\theta>=e^{-\Omega_{e*}}\theta_w^{\rm exc}` (vacuum sector's own excitations only) and defines `\tau_w=\log(\theta_w^{\rm exc}/\delta)`. That inequality is valid but is weaker than (0.3), which keeps all eight sectors in the sum against the global `E_0`. At `\beta=1`, report's conclusion "nonzero-flux vacuum costs at least `9.9568` instead of `9.8372`" becomes the much sharper "costs at least `12.3516`, above the *all-sector* threshold `12.0915`". Any public use of the report sector table should replace `\tau_w` by `\tilde\tau_w` (or cite both with the distinction); report's flux-gap tradeoff `\Delta_e+\Omega_e>=\log(\theta_e^{\rm free,exc}/\delta)` remains valid as a separate sector statement.
5. **Consequence for the corrected window.** At `\beta=1`, the zero-flux-vacuum window pair `(9.8372,12.0915)` and the sharpened zero-flux lower bound `9.8595` lie strictly below `12.0915`; any nonzero-flux vacuum threshold is `>=12.3516`. Thus a nonzero-flux vacuum cannot be used to bring the required oscillation inside the corrected `9.84-12.09` window: it moves the requirement above the window's top.

---

## 4. Periodic Weyl cell vs chart error (`DISPUTE-ADJUDICATED`; verified here)

The adjoint holonomy `g~ -g` is a `\pi`-translation in `\alpha`; with Weyl inversion `\alpha->-\alpha` the physical coordinate is `d=\alpha/\pi` on the unit torus modulo `d~-d`, fundamental cell `[0,1/2]^3` (equivalently centres at `\pi\mathbb Z^3` with Voronoi radius `\sqrt3\pi/2`). The harmonic zero-point function of report (if interpreted on this periodic cell) is `2|\alpha|`, so its oscillation is `2(\sqrt3\pi/2)=\sqrt3\pi=5.4413980927...`. The value `2\sqrt3\pi=10.8827961854...` is the diameter of the non-periodic chart function `2|\alpha|` on the doubled cube `[-\pi,\pi]^3`, where the endpoints `\alpha=(\pi,\pi,\pi)` and `0` are the same centre point. Corrected crossings (`NUMERICAL`, bisection in `checks.py` §3):
\[
\Omega_{\rm crit}(\beta)=\sqrt3\pi\ \text{at}\ \beta=0.053345290,\qquad
\Omega_{\rm crit}^0(\beta)=\sqrt3\pi\ \text{at}\ \beta=0.213381159,
\]
\[
\Omega_{\rm crit}(\beta)=2\sqrt3\pi\ \text{at}\ \beta=0.462289009,\qquad
\Omega_{\rm crit}^0(\beta)=2\sqrt3\pi\ \text{at}\ \beta=1.849156035.
\]
The first pair replaces the second for any periodic holonomy potential. report's exact non-adiabatic Ritz obstruction (explicit `K=4` certificate for `\beta>=0.21`, `K=7` at `\beta=1`, `B_7/\delta=52.89`, `\lambda_1=5.2525<L`) does not use the cell oscillation value and survives unchanged (earlier working reports/report); only its harmonic lift-window/discussion and claimed `\beta_{\rm lift}<=0.21` interpretation need the corrected cell. report's full one-loop `2.0664941509` is smooth at the centre point and independent of this geometry error.

---

## 5. What is proved, conditional, numerical, open

- **`PROVED` (reduced holonomy model):** anisotropic one-loop Poisson formula (2.1); **Theorem 2.1** global extrema `0=U(0)<=U(d)<=U(c)` for all `ell_j>0`, with equality cases; Corollary 2.2 exact oscillation `\Omega_{1\ell}(\ell)`; exact homogeneity and uniform-aspect scaling; extreme-anisotropy asymptotics `S(r)=(pi^4/48)e^{4b}(1+O(e^{-9b/2}))` and `\Omega_{\rm crit}^{\rm shape}=b+O(1)` (hence `\Omega_{1\ell}>\Omega_{\rm crit}` at large `b`); anisotropic ordered flux-gap ceiling; **Theorem 3.1** sector-vacuum bound `\theta>=e^{-\Omega}[e^{\varepsilon_{e*,0}}Z_{\rm all}-1]`; zero-flux is unique cheapest vacuum; nonzero-flux thresholds `\tilde\tau_{e*}>\Omega_{\rm crit}` and penalty bound `\log(1+\varepsilon)`; exact two-block sharpness; corrected Weyl-cell geometry (`\sqrt3\pi` vs chart `2\sqrt3\pi`); `(U_1l)` certified isotropic interval quoted from earlier working reports.
- **`PROVED-CONDITIONAL` (actual 4D SU(2) Wilson):** all of the above transferred along the principal tuning conditional on the standard principal holonomy reduction `(P_hol)` (common running coupling, centre-invariant bounded `U_{\rm eff}`, scalar sector potentials). No claim about actual Wilson is unconditional.
- **`NUMERICAL`:** `checks.py` 100 PASS/0 FAIL: independent float reproduction of `\Omega_{\rm crit}(1),\Omega_{\rm crit}^0(1)`, table (3.1), roots, old report table, new `\tilde\tau_w` table, shape scan `S/S(1)`, local curvature `3.1548`, accurate theta-product pointwise `H_t` test (`+4.100e-3` at `t=1`, `+1.095` at `t=5`, `1+O(1e-15)` at `t=0.05`), analytic `theta_free>3e^{-x}`, asymptotic ratio `1.0039` at `b=1.5`, crossing `b*=0.82477182`, anisotropic flux ceiling `9.5391`, harmonic crossings; high-precision runs `numbers_fast.py`/`shapecheck2.py`.
- **`OPEN`:** actual 4D SU(2) Wilson `(B^\circ)`, `(B_{\rm tun})`, `E`, `V_{\rm eff}^{(s)}`, `(P_hol)`; global proof of `S(r)>=S(1)` at fixed product (equivalent to a pointwise/integrated theta inequality; numerically supported, no proof); classification/uniqueness of other critical points of `U_{1\ell}`; whether the one-loop Hamiltonian's actual trace at extreme anisotropic boxes satisfies `(B^\circ)`; sharpness of Theorem 3.1 for local multiplication potentials; full nonperturbative flux-sector budgets and non-Gaussian toron measure.

---

## 6. Files and reproducibility

```
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log     # deterministic pure stdlib, 100 PASS / 0 FAIL
```
Files: `REPORT.md` (this note); `checks.py` (sections 0-4: constants/window/roots; budgets; anisotropic extrema/scaling/shape/crossing; Weyl-cell geometry; misc audits); `checks.log`; exploratory scripts `explore.py`, `explore2.py` (heat-kernel integrator), `explore3.py`, `explore4.py` (shape Hessian), `explore5.py`, `explore6.py`, `explore7.py`, `explore8.py` (b-scan), `numbers.py`, `numbers_fast.py`, `shapecheck.py`, `shapecheck2.py`, `halfpoints.py`. No shared files or `the public repository` were modified; public submission (if any) is via `the release process/submit_public.py --wave report --slot report` only.

**Label summary.** `PROVED` = anisotropic extrema theorem, exact shape scaling/asymptotics, sector-vacuum theorem, ordered flux-gap ceiling, geometry; `PROVED-CONDITIONAL` = Wilson transfer on `(P_hol)`; `NUMERICAL` = all tables, roots, scans, crossing, pointwise heat-kernel theta-product test, certified-constant reproduction; `COUNTEREXAMPLE` = none; the spurious truncated-sum small-`t` sign recorded in exploration is corrected and documented; `ERRATUM` = report "9.84-12.12" wording, report sector-only thresholds superseded by sharper global ones, report cell crossings; `OPEN` = actual Wilson and items listed in §5. No breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
