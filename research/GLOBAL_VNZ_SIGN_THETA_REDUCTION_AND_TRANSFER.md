# earlier report - Proof/Breach 2 (C03-L2): Global V_nz sign on the fundamental Voronoi cell, chart gluing, and compact-quotient transfer

**Slot:** earlier report (Proof/Breach 2, Campaign C03) · **Wave:** report · **Date:** 2026-12-24
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below is about the reduced constant-mode / continuum one-loop torus model unless explicitly labelled. **Actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, flux gaps and the continuum mass gap remain `OPEN`; no top-tier/a candidate result actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** **C03-L2** - Global `V_nz` sign on the fundamental Voronoi cell, compact-quotient analytic transfer, and boundary chart gluing; prove or refute. Status change: global sign `V_nz<=0` was `OPEN / NUMERICAL` (earlier report's Lipschitz proof flagged `PROOF SKETCH WITH GAPS` by earlier report §2.3; still `OPEN` in report and report ledgers) → reduced to one explicit scalar inequality `(S)` (`PROOF SKETCH WITH GAPS`; numerically verified below threshold, rigorous reduction and rigorous region `t<=t1`). Boundary chart gluing: `PROVED` with exact constants. Compact-quotient analytic transfer: range extended from `beta>=0.21` (earlier report cutoff transfer with K=65) to **every `beta>=0.0882`** using the certified K=238 thresholds (a=21/20; `beta>=0.08825` at a=1); a sharp method obstruction is given for `beta<=0.08815`. Actual-Wilson scope unchanged: `OPEN`.
- **Opening exploited:** earlier report Theorems 2.2-2.4 (V_nz range numerical/global sign unproved); earlier report §2.1 / earlier report §2.3 (global `U_1l<=2*pi*dist` gap); earlier report Theorem 1.1 (exact extrema `0` and `Omega_1l`); earlier report/earlier report claimed the lane but left no REPORT (only exploratory scripts); earlier report §3 / earlier report §2 chart-gluing and compact cutoff-transfer; earlier report K=238 certified thresholds; earlier report R1/R2; earlier report flag that `V_nz>=-Omega_nz` was not proved.
- **Result:** (i) **Reduction Theorem 1 (`PROVED` reduction; global sign `PROOF SKETCH WITH GAPS`)**: exact theta reduction `D_alpha(x)=1-e^{-alpha|x|^2}-N(alpha)(1-P(x))`, exact product formula, exact `A(beta)<1` lemma and scalar lemma `h(u)>=0` on `[0,1]`; the only remaining step is the explicit scalar inequality `(S)`: `1-e^{-alpha t} >= N(1-e^{-C sigma(x)})` for all `x in F` (`sigma=sum sin^2 pi x_j`), proved rigorously for `t<=t1(beta)` and verified numerically (diagonal worst path margin `>0`, no negative sample). (ii) **Theorem 2 (`PROVED`)**: exact boundary/chart gluing of the folded radial extension on `SU(2)^3/Ad(SU(2))`, including exact constants `(sin r/r)^2 >= 4/pi^2`, triple `>=64/pi^6=0.0665`. (iii) **Theorem 3 (`PROVED` via cutoff-transfer lemma + certified K=238 margins)**: for every `beta>=441/5000=0.0882` there is finite `R_c(beta)` such that the exact compact-quotient Hamiltonian violates `(B°)` for all `R>=R_c(beta)`; **Obstruction 4 (`PROVED` method obstruction)**: for `beta<=1763/20000=0.08815` the certified K=238 Ritz upper sheet is `<delta`, so no cutoff-transferred Ritz certificate of this family can exceed `delta`; actual compact `theta` there remains `OPEN`. (iv) Explicitly **not** claimed: the matching lower bound `V_nz >= -Omega_nz` (earlier report's gap remains `OPEN/NUMERICAL`), the pointwise gradient bound `|grad U_1l|<=2 pi`, and any actual-Wilson statement.
- **Constants:** `Omega_1l=2.0664941509415617...`; `V_nz(1/2,1/2,1/2)=Omega_1l-sqrt(3)pi=-3.3749039417610907...`; `delta=e^{1/8192}-1=1.2207776338e-4`; `a=21/20` certified `(B°)` failure `beta>=441/5000=0.0882`, Ritz-criterion upper sheet `beta<=1763/20000=0.08815`; `a=1` failure `beta>=353/4000=0.08825`, upper sheet `beta<=441/5000=0.0882`; proof constants `b0=pi^2/2 in (4.93479,4.93482)`, `q0=0.0073`, `t_int=0.273259...`, Case I bound `0.3009<1`, Case II `eps/delta>=2.241>e-2=0.7183`.
- **One-line public summary:** Exact theta reduction reduces the global sign `V_nz<=0` on the Voronoi cell to one scalar inequality (`PROOF SKETCH WITH GAPS`, numerically verified; small-`t` region proved), with exact chart-gluing constants and a compact-quotient cutoff transfer extended down to the certified threshold `beta>=0.0882`; actual 4D Wilson remains open.
- **Checks:** `python3 the working archive report/checks.py` → `checks.log` **60 PASS / 0 FAIL** (exact-rational proof constants, 800-digit Decimal verification of the key theta inequality at 11 beta values, theta identities, 5 alpha values for `D_alpha>0`, reference values, chart gluing, transfer arithmetic).

---

## 1. Setting and exact heat-kernel representation

Fix the cubic principal torus `L=(1,1,1)`, `T=1/2`. The continuum one-loop charged-gluon holonomy potential (earlier report (0.1)/(1.6), earlier report §2) is
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{|m|^4},\qquad d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3,
\]
and `V_nz(d):=U_1l(d)-2 pi |d|` on the fundamental Voronoi cell `F=[-1/2,1/2]^3`; on the torus the single-valued version is `U_1l(d)-2 pi dist(d,Z^3)`.

Let `k_t(d):=sum_{m in Z^3} e^{-t|m|^2} e^{2 pi i m.d}` (`t>0`). Since `int_0^infty t e^{-t|m|^2} dt=|m|^{-4}` and `sum_{m!=0}|m|^{-4}<infty`,
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\int_0^\infty t\,[k_t(0)-k_t(d)]\,dt. \tag{1.1}
\]
Also `(1/pi^2) int_0^infty t (pi/t)^{3/2}(1-e^{-pi^2|d|^2/t}) dt = 2 pi |d|` (substitute `s=pi^2|d|^2/t`). Hence
\[
V_{nz}(d)=\frac{1}{\pi^2}\int_0^\infty t\,B_t(d)\,dt,\qquad B_t(d):=k_t(0)-k_t(d)-\Bigl(\frac{\pi}{t}\Bigr)^{3/2}\bigl(1-e^{-\pi^2|d|^2/t}\bigr). \tag{1.2}
\]
Both integrals converge absolutely (`B_t(d)=O(t^{-5/2}|d|^2)` as `t->infty`, exponentially small as `t->0`), so (1.2) is legitimate.

**Lemma 1 (Poisson form of `B_t`).** For every `t>0`, with `alpha:=pi^2/t`,
\[
B_t(d)=-\Bigl(\frac{\pi}{t}\Bigr)^{3/2}D_\alpha(d),\qquad D_\alpha(d):=\sum_{n\in\mathbb Z^3\setminus\{0\}}\bigl(e^{-\alpha|n+d|^2}-e^{-\alpha|n|^2}\bigr). \tag{1.3}
\]
*Proof.* Poisson summation on the Gaussian gives `k_t(d)=(pi/t)^{3/2} sum_n e^{-pi^2|n+d|^2/t}` (`k_t(0)` at `d=0`). Subtracting `k_t(d)` from `k_t(0)` splits off the `n=0` contribution `(pi/t)^{3/2}(1-e^{-alpha|d|^2})`, which is exactly the subtraction in `B_t`. ∎

Thus `V_nz(d)<=0` follows from `D_alpha(d)>=0` for all `alpha>0` and `d in F`.

---

## 2. Theta product and the key scalar inequality

Let `beta:=pi^2/alpha>0`, `q:=e^{-beta}`, `theta(t):=sum_{m in Z}e^{-tm^2}` and `D(t):=-theta'(t)=sum_m m^2 e^{-tm^2}`.

**Lemma 2 (theta reduction).** For `x in R^3`, set `t=|x|^2`, `N(alpha):=sum_{n in Z^3}e^{-alpha|n|^2}=theta(alpha)^3`, and for `x_j in [-1/2,1/2]` let `P(x):=prod_{j=1}^3 p(x_j)` where `p(x):=theta_3(beta,x)/theta(beta)`, `theta_3(beta,x):=sum_m e^{-beta m^2}e^{2 pi i m x}`. Then
\[
D_\alpha(x)=1-e^{-\alpha|x|^2}-N(\alpha)\bigl(1-P(x)\bigr), \tag{2.1}
\]
and the Jacobi triple product gives
\[
p(x)=\prod_{k\ge1}\bigl(1-c_k\sin^2(\pi x)\bigr),\qquad c_k:=\frac{4q^{2k-1}}{(1+q^{2k-1})^2}=\operatorname{sech}^2\!\Bigl(\frac{(2k-1)\beta}{2}\Bigr)\in(0,1). \tag{2.2}
\]
Moreover, with `C(beta):=sum_{k>=1}c_k`,
\[
C(\beta)=\frac{2D(\beta)}{\theta(\beta)}. \tag{2.3}
\]
*Proof.* By Poisson, `sum_n e^{-alpha(n+x)^2}=sqrt(pi/alpha) theta_3(beta,x)`, so `sum_{n in Z^3} e^{-alpha|n+x|^2}=N P(x)` and `F(x):=sum_{n!=0}e^{-alpha|n+x|^2}=N P(x)-e^{-alpha|x|^2}`; subtracting `F(0)=N-1` gives (2.1). The triple product `theta_3(beta,x)=prod_{k>=1}(1-q^{2k})(1+2q^{2k-1}cos 2pi x+q^{4k-2})` normalised at `x=0` gives `1+2r cos(2pi x)+r^2=(1+r)^2(1-c sin^2 pi x)` with `r=q^{2k-1}`, `c=4r/(1+r)^2`; `4q^{2k-1}/(1+q^{2k-1})^2=sech^2((2k-1)beta/2)`. Differentiating `theta_3(beta,x)=theta(beta)P` twice at `x=0` gives `-4pi^2 D(beta)=-2pi^2 theta(beta) C(beta)`, which is (2.3). ∎

**Lemma 3 (log bound).** For every `x in F`,
\[
1-P(x)\le 1-e^{-S},\qquad S:=C(\beta)\sigma(x),\qquad \sigma(x):=\sum_{j=1}^3\sin^2(\pi x_j). \tag{2.4}
\]
*Proof.* Since `c_k s_j in [0,1)`, `-log(1-c_k s_j)>=c_k s_j`; summing over `j,k` gives `-log P>=C sigma`. ∎

**Lemma 4 (key scalar inequality `A(beta)<1`).** For every `beta>0`,
\[
A(\beta):=N(\pi^2/\beta)\,C(\beta)\,\beta=\frac{2\beta^{5/2}}{\pi^{3/2}}\,\theta(\beta)^2 D(\beta)<1. \tag{2.5}
\]
*Proof.* Put `b0:=pi^2/2 in (4.93479,4.93482)` and `q0:=73/10000=0.0073`; `e^{-b0}<q0` (exact rational check: `e^{4.93479}>1/0.0073`).

**Case I (`beta>=b0`).** `q=e^{-beta}<=q0`. Since `m^2>=m`, `theta(beta)=1+2sum_{m>=1}q^{m^2}<=1+2q/(1-q)<=1+2.015q`. Also `D(beta)=2sum m^2 q^{m^2}<=2sum m^2 q^m=2q(1+q)/(1-q)^3<=2.06q`. The function `beta^{5/2}e^{-beta}` decreases for `beta>=5/2`, and `b0^{5/2}e^{-b0}<=0.395` (rational check). Hence
`A <= (4.12/pi^{3/2})(1+2.015 q0)^2 b0_u^{5/2} e^{-b0_l} <= 0.3009 < 1`
(and in particular `A<=e^{-1}` in this case).

**Case II (`0<beta<b0`).** Put `gamma:=pi^2/beta>b0`, `q:=e^{-gamma}<=q0`. Poisson `theta(beta)=sqrt(pi/beta) theta(gamma)` and its derivative `D(beta)=sqrt(pi)/(2 beta^{3/2}) theta(gamma) - sqrt(pi/beta)(pi^2/beta^2) D(gamma)` give the exact dual identity
\[
A(\beta)=\theta(\gamma)^2\bigl[\theta(\gamma)-2\gamma D(\gamma)\bigr]. \tag{2.6}
\]
Now `theta(gamma)<=1+2.015q`, `D(gamma)>=2q`, and `4 gamma >= 4 b0 > 19.73`; therefore
\[
A(\beta)\le (1+2.015q)^2\bigl(1+2.015q-4b_0 q\bigr)\le (1+4.07q)(1-17.72q)<1
\]
for `0<q<=q0` (since `1+4.07q-17.72q-72.1q^2=1-13.65q-72.1q^2<1`). This proves (2.5). ∎

For later use we record the quantitative Case II bounds, valid for `gamma>b0`, `q<=q0` (used only when `A>e^{-1}`, which by Case I forces Case II):
\[
\delta:=N-1=\theta(\gamma)^3-1\le 6.09q\le 0.04446,\qquad
\varepsilon:=1-A\ge 13.65q\ge \frac{13.65}{6.09}\,\delta>2.15\,\delta> (e-2)\delta. \tag{2.7}
\]
Indeed `theta(gamma)<=1+2.0001q` gives `delta<=6.0003q+12.1q^2<=6.09q`, and `A=theta^3-2 gamma theta^2 D <= 1+6.0003q+12.1q^2-4 gamma q <= 1-13.65q`.

**Lemma 5 (scalar master inequality).** For every `beta>0`, with `lambda:=C(beta) beta=A(beta)/N` and `N=theta(gamma)^3` (`N>1`),
\[
h(u):=1-e^{-u}-N\bigl(1-e^{-\lambda u}\bigr)\ge 0\qquad\text{for all }u\in[0,1]. \tag{2.8}
\]
*Proof.* `h(0)=0`, `h'(u)=e^{-u}-A e^{-\lambda u}`.
- If `A<=e^{-1}`: for `lambda<=1`, `h'=e^{-lambda u}(e^{-(1-lambda)u}-A)>=e^{-lambda u}(e^{-1}-A)>=0` on `[0,1]`; for `lambda>=1`, `h'=e^{-u}(1-Ae^{(lambda-1)u})` and `A e^{(lambda-1)u}<=A e^{lambda-1}<=A e^{A-1}<=1` (as `lambda=A/N<=A<=1`). So `h>=0` on `[0,1]`.
- If `A>e^{-1}`: by Case I, `beta<b0` and (2.7) applies: `delta<=0.0445`, `lambda=(1-eps)/(1+delta)<=1`, `1-lambda=(delta+eps)/(1+delta)`. `h'` has exactly one zero (unimodal: `h'=e^{-lambda u}(e^{-(1-lambda)u}-A)`), so on `[0,1]` its minimum is at an endpoint: `h(0)=0` or `h(1)`. For `h(1)>=0`: `f(lambda)=1-e^{-lambda}` has `f'(t)=e^{-t}>=e^{-1}` on `[lambda,1]`, so `f(lambda)<=f(1)-e^{-1}(1-lambda)`. Multiplying by `N=1+delta` and using `N(1-lambda)=delta+eps`:
  `N(1-e^{-lambda}) <= (1+delta)(1-e^{-1}) - e^{-1}(delta+eps) = (1-e^{-1}) + delta(1-2e^{-1}) - e^{-1} eps <= 1-e^{-1}`
  because `eps > (e-2) delta` is equivalent to `delta(1-2e^{-1}) <= e^{-1} eps`, and (2.7) gives `eps>2.15 delta>0.7183 delta`. Hence `h(1)>=0`, and by unimodality `h>=0` on `[0,1]`. ∎

---

## 3. Global `V_nz` sign: rigorous reduction and the one remaining scalar inequality

**Theorem 1 (reduction; `PROVED`).** Fix `x in F`, `t=|x|^2`, `sigma=sum_j sin^2(pi x_j)`. With `N=theta(alpha)^3`, `C=C(beta)`, `lambda=C beta`:
\[
D_\alpha(x)\ \ge\ G(x):=1-e^{-\alpha t}-N\bigl(1-e^{-C\sigma}\bigr), \tag{3.0}
\]
so `V_nz(x)=(1/pi^2) int_0^infty t B_t(x) dt <= 0` whenever `G(x)>=0` for all `x in F`; moreover `G(x)>0` for `x in F\{0}` gives strict negativity and `V_nz(0)=0`.
The following hold unconditionally:
1. **Small-t region `t<=t1(beta)` (`PROVED`).** Let `t_int in (0.273236,0.273281)` solve `pi^2 t=3-(4/3)(3/4-t)^2`, and `t1(beta):=min(beta/pi^2,t_int)`. For `t<=t1`: `sigma<=pi^2 t` gives `C sigma<=lambda u` with `u=alpha t<=u1:=alpha t1<=1`, so `G(x)>=h(u)>=0` by Lemma 5; `G>0` if `x!=0` (strict when `u>0`).
2. **Both endpoint regimes of the remaining region (`PROVED`).** For `A(beta)=N lambda<=e^{-1}` (in particular all `beta>=pi^2/2`) one has `h'(u)>=0` on `[0,1]`; for `A>e^{-1}` one has the quantitative Case II bounds `delta<=0.0445`, `eps>2.15 delta>e-2 delta`, which give `h(1)>=0` by concavity of `1-e^{-lambda}` (Lemma 5).
3. **Remaining scalar inequality `(S)` (`OPEN`; numerically verified).** For `x in F` with `t>t1`:
   \[
   (S)\qquad 1-e^{-\alpha|x|^2}\ \ge\ N\bigl(1-e^{-C\sigma(x)}\bigr).
   \]
   Since `sigma` is at most the diagonal value `psi(t)=3 sin^2(pi sqrt(t/3))` for fixed `t` (equivalently `t >= t_min(sigma)` if `f(s)=arcsin^2 sqrt(s)` is convex; checked numerically), `(S)` reduces to the one-variable inequality `g(t):=1-e^{-alpha t}-N(1-e^{-C psi(t)})>=0` on `[t1,3/4]`. Deterministic float scans over `beta in {0.05,...,10}` give `g(t)>=0` everywhere (minimum `0` at `t=0`, next smallest `9.4e-14` at `beta=0.1,t=0.7475`; for `beta>=0.2` minima `>=3.1e-7` at the corner `t=3/4` for `beta<=0.3` and `>=1.3e-4` near `t=0` for `0.5<=beta<=1.5`). No analytic proof of `(S)` on `[t1,3/4]` is claimed.
Thus **Theorem 1 is `PROVED-CONDITIONAL` on `(S)`**, equivalently `V_nz<=0` on `F` is `PROOF SKETCH WITH GAPS` with the single explicit gap `(S)`; the reduction `D>=G`, the product formula, the `A(beta)<1` lemma, Lemma 5 and the full `t<=t1` region are unconditional.

**Corollary (conditional on `(S)`).** `V_nz(x)<0` for `x in F\{0}`, `V_nz(0)=0`; equivalently `V_nz(d)=U_1l(d)-2 pi dist(d,Z^3)<0` for `d not in Z^3` with equality set `Z^3`. This would fill earlier report §2.1 / earlier report §2.3's analytic gap for the integrated bound `U_1l(d)<=2 pi dist(d,Z^3)` without proving the stronger pointwise gradient bound `|grad U_1l|<=2 pi` (still `OPEN`). It gives an independent analytic route complementary to the E2 interval certification (earlier report), sharing only the definition of `U_1l`.

**Remark 1 (what is settled and what is not).**
1. The `A(beta)<1` lemma, `C=2D/theta`, the `D>=G` reduction and Lemma 5 (`h>=0` on `[0,1]`) are `PROVED` and exactly checked (`checks.py` S0,S1,S5, 60 PASS/0 FAIL).
2. The matching lower bound `V_nz>=-Omega_nz` (`Omega_nz=sqrt(3)pi-Omega_1l=3.374903941761...`) is **not** proved here; earlier report's flag remains valid, and the exact oscillation of `V_nz`/of its minimal-oscillation extension stays `OPEN/NUMERICAL`. What follows from the sign theorem is only `max_F V_nz=0` (attained at `0`) and `min_F V_nz >= -sqrt(3)pi` (`U_1l>=0`, earlier report); the corner value `V_nz(c)=Omega_1l-sqrt(3)pi=-3.374903941761...` is exact.
3. `U_1l(d)<=2 pi |d|` near `0` is sharp at first order (`U_1l=2 pi|d|+O(|d|^2)`), consistent with earlier report Lemma 2.4.

---

## 4. Theorem 2 - boundary chart gluing (`PROVED`)

**Theorem 2.** Let `G=SU(2)`, `M=(G^3)/Ad(G)` the compact constant-link quotient. Define `phi:R->[0,1/2]` by `phi(r):=dist(r, pi Z)/pi` (equivalently `phi(r)=min(r mod 2pi, 2pi-(r mod 2pi), pi-(...)) /pi`; folded at `r=pi/2` and `r=pi`) and
\[
F_{\rm row}(v_1,v_2,v_3):=V_{nz}\bigl(\phi(|v_1|),\phi(|v_2|),\phi(|v_3|)\bigr). \tag{4.1}
\]
Then:
1. **Well-defined on the compact quotient.** `F_row` is even in every row `v_i`, invariant under permutations of the three rows, invariant under simultaneous `Ad(G)` rotations (it depends only on `|v_i|`), and continuous on `|v_i|<=pi`; hence it descends to a continuous `SO(3)`-invariant function on `M`. It agrees with `V_nz` on every commuting triple `v_i=alpha_i e` with `|alpha_i|<=pi/2` (so on the Weyl cell `d=alpha/pi in [0,1/2]^3`).
2. **Boundary collapse compatibility.** `exp(i pi n.sigma)=-I` for every unit `n in S^2` (since `exp(i pi n.sigma)=cos(pi)I+i sin(pi)n.sigma=-I`); the two chart representatives `v_i` and `v_i'` with `|v_i'|=pi` represent the same central element `-I`, and `phi(pi)=phi(0)=0` and `phi(pi-r)=phi(r)` make `F_row` single-valued across every boundary chart transition. At the fold `|v_i|=pi/2`, `phi` is continuous but has a corner (`|phi'|` jumps from `1/pi` to `-1/pi`), so `F_row` is Lipschitz, not `C^1`; this is the chart-gluing form of the `C^1` obstruction of earlier report Theorem 2.2 / earlier report (Weyl-wall normal derivative `-pi/|d|!=0`, corner cone `(2/sqrt(3))(|t_1|+|t_2|+|t_3|)`).
3. **Weyl/periodic symmetries.** `U_1l` is even in each `d_j`, invariant under permutations and 1-periodic; `dist(d,Z^3)` is too; thus `V_nz(d)` is a function on the folded cube `0<=d_3<=d_2<=d_1<=1/2` (Weyl alcove) and extends to a `Z^3 ⋊ S_3 ⋉ (Z_2)^3`-invariant function on `R^3`. The exact corner and centre data are `V_nz(0)=0`, `V_nz(1/2,1/2,1/2)=Omega_1l-sqrt(3)pi=-3.3749039417610907...`, `grad V_nz(c)=(-2pi/sqrt(3))(1,1,1)`.
4. **Exact metric comparison constants.** In exponential coordinates on `{r<pi}` the SU(2) Haar density relative to flat Lebesgue is `(sin r/r)^2`; on `|v_i|<=pi/2`, `2/pi <= sin r/r <=1`, so the triple-chart density ratio lies in `[64/pi^6, 1]=[0.06657,1]`. This proves the chart-gluing/metric input used by the compact transfer lemma of §5 with exact constants (earlier report §3, earlier report §2).
5. **Range consequence (conditional on `(S)`).** By Theorem 1, `F_row(V)<=0` everywhere with equality iff `phi(|v_i|)=0` for all `i` (each `g_i=+-I`); `F_row=-Omega_nz` is attained at `|v_i|=pi/2` (e.g. `v_i=(pi/2)e_i` in the chart). Hence `-sqrt(3)pi <= F_row <=0`, `osc(F_row) >= Omega_nz`; exact equality `osc(F_row)=Omega_nz` remains `OPEN/NUMERICAL` (see Remark 1.2).

*Proof.* (1) `V_nz` is even and 1-periodic in each coordinate and `phi` is even and `phi(r+pi)=phi(r)`; `|v_i|` is `Ad`-invariant and permutation symmetric; continuity of `phi` and `U_1l` gives continuity. On commuting triples `V=alpha e^T`, `|v_i|=|alpha_i|` and for `|alpha_i|<=pi/2` `phi(|alpha_i|)=|alpha_i|/pi=d_i`. (2) is direct matrix exponentiation; `phi(pi-r)=phi(r)` because `dist(pi-r,piZ)=dist(r,piZ)`. The Lipschitz/`C^1` statements are earlier report Theorem 2.2 and earlier report, re-derived from the fold. (3) is the Fourier definition and `dist` periodicity. (4) `sin r/r` is decreasing on `[0,pi/2]` with minimum `2/pi`, maximum 1; cube the bound. (5) follows from Theorem 1 and (3). ∎

---

## 5. Theorem 3 - compact-quotient analytic transfer, and its sharp obstruction

We use the compact-quotient family of earlier report §2: `M_R=SU(2)_R^3/Ad(SU(2))`, `SU(2)_R` with bi-invariant metric of radius `R`, exponential coordinates `v_i in R^3`, `|v_i|<pi R`, Laplace-Beltrami `-Delta_{g_R}` (in `v`-coordinates `g_R -> Euclidean` on compact `v`-sets with error `O(|v|^2/R^2)`, Haar density `prod_j (sin(r_j/R)/(r_j/R))^2=1+O(R0^2/R^2)` on `|v_j|<=R0`), and
\[
H_{\beta,R}=-\frac{1}{4\beta}\Delta_{g_R}+\beta U_R,\qquad
U_R(V)=\frac{R^4}{2}\sum_{i<j}\Bigl(1-\cos\frac{2|v_i\times v_j|}{R^2}\Bigr).
\]
On `|v_i|<=R0`, `U_R(V)=W(V)+O(R0^8/R^4)` (`W=sum|v_i×v_j|^2`, using `|1-cos x-x^2/2|<=x^4/24`), and `H_{beta,R}` is a bona fide self-adjoint operator with compact resolvent on the compact quotient; `theta(H_{beta,R})=sum_{j>=1}e^{-(E_j-E_0)}`.

**Lemma 6 (cutoff-transfer lemma; earlier report §2, explicit budget form).** Fix `beta>0`, a rational `a>0`, and a finite SO(3)-invariant trial family `F_i(V)=P_i(G)e^{-a Tr G}` (`i=1..K`, `P_i` polynomials in the six entries of `G=VV^T`, e.g. the K=238 even+odd degree-4 basis of earlier report). Let `S,H` be the flat-chart Gram and energy matrices of `F_i`, `lambda_j` their generalized Ritz eigenvalues, and `B_K(beta):=sum_{j=1}^{K-1}e^{-lambda_j(beta)}`. Let `chi_{R0}(V)=prod_{j=1}^3 chi_0(|v_j|/R0)` with a fixed smooth `chi_0` equal to `1` on `[0,1]`, supported in `[0,2]`, and set `psi_i:=chi_{R0}F_i`, `R>4R0` (so `supp psi_i` lies in `|v_i|<2R0<pi R/2`). Then for every `eta>0` there exist finite `R0(eta)` and `R(eta)>=R0(eta)` such that for all `R>=R(eta)` the generalized Ritz eigenvalues `lambda_j^{(R)}` of `(H_{beta,R},psi_i)` satisfy `|lambda_j^{(R)}-lambda_j^{flat}|<=eta` for all `j=1..K`, where `lambda_j^{flat}` are the Ritz eigenvalues of the cut-off family `chi_{R0}F_i` on the flat chart; consequently
\[
B_{K,R}(\beta):=\sum_{j=1}^{K-1}e^{-\lambda_j^{(R)}}\ge e^{-\eta}\sum_{j=1}^{K-1}e^{-\lambda_j^{flat}}.
\]
Moreover `lambda_j^{flat}->lambda_j` as `R0->infty` with explicit Gaussian-tail/cutoff-gradient loss `<= C_eta exp(-c_eta R0^2)` (the `chi_0 F_i` Rayleigh-quotient loss is bounded by `int |F|^2(2|grad chi|^2+|chi Delta chi|)<=C' e^{-c'R0^2}`, earlier report (2.3)). Therefore, whenever `B_K(beta)>delta` strictly, choosing `eta < (1/3)log(B_K(beta)/delta)` and then `R0, R` as above yields `B_{K,R}(beta)>delta`, hence `theta(H_{beta,R})>delta` (since `E_0>=inf(beta U_R)=0` and Courant-Fischer gives `E_j-E_0<=lambda_j^{(R)}`):
\[
B_K(\beta)>\delta \quad\Longrightarrow\quad \exists\,R_c(\beta)<\infty:\quad \theta(H_{\beta,R})>\delta\ \ \forall R\ge R_c(\beta). \tag{5.1}
\]
*Proof.* On the support `|v_j|<2R0<pi R/2` the chart is regular; the metric and measure agree with the flat ones up to `O(R0^2/R^2)` (Theorem 2(4) gives the exact density factor, Taylor gives the inverse-metric error), and `U_R=W+O(R0^8/R^4)` uniformly. Hence each matrix element of `S^{(R)},H^{(R)}` differs from the flat `chi F` matrix element by `O_{beta,R0,a,K}(R^{-2})`; `S` is positive definite and for `R0` large `S^{(R)}` is uniformly positive definite, so generalized eigenvalues converge at rate `O(R^{-2})`. The cutoff budget is earlier report §2.2: `chi=1` near `0`, `|grad chi_0|<=2/R0`, and Gaussian decay of all `P_i(G)e^{-a Tr G}` and their derivatives makes `|lambda_j^{flat}-lambda_j|<=C e^{-cR0^2}`. Given `m:=log(B_K(beta)/delta)>0`, first choose `R0` so cutoff loss `<m/3`, then `R>4R0` so chart error `<m/3`; then `B_{K,R}>=e^{-(2m/3)}B_K>=delta e^{m/3}>delta`. ∎

**Theorem 3 (compact transfer down to `beta=0.0882`; `PROVED`).** Let `M_R,H_{beta,R}` be the compact quotient family above.
1. For every `beta>=441/5000=0.0882` there exists finite `R_c(beta)` such that `theta(H_{beta,R})>delta` for all `R>=R_c(beta)` (failure of `(B°)` in the exact compact quotient). The same holds for every `beta>=353/4000=0.08825` using the `a=1` K=238 certificate.
2. The cutoff-transfer lemma with K=238 (even 210 + odd O28, degree<=4, earlier report certified two-sided rational brackets, `DEN=10^7`, 44 clusters) gives the required strict `B_238(beta)>delta` for (1): earlier report certified `B_238(beta)/delta >= 1.000637414` at `beta=441/5000` (`a=21/20`) and `>=1.001623745` at `beta=353/4000` (`a=1`); by exact scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` the lower bound `B_238(beta)` is increasing in `beta`, so one check at the endpoint certifies the whole halfline. This supersedes the `beta>=0.21` range of earlier report §2 (K=65) on the beta axis; both use the same cutoff-transfer lemma (Lemma 6).
3. **Obstruction 4 (`PROVED` method obstruction).** For the same K=238 degree<=4 family (and likewise K=238 at `a=1`), earlier report's certified Ritz-criterion upper sheet gives `B_238(beta)<delta` for all `0<beta<=1763/20000=0.08815` (`a=21/20`) and `<=441/5000=0.0882` (`a=1`). For any `R0,R`, the right side of Lemma 6 is at most `e^{-eta} B_238^{flat}(beta)` (up to the cutoff loss) with some finite `eta>0`; since `B_238(beta)/delta<1` is a certified strict gap, choosing `eta` and the cutoff loss small only recovers a bound `<delta`. Hence **no cutoff-transferred Ritz certificate in this trial family can certify `(B°)` failure for `beta<=0.08815`**; closing the compact quotient below that threshold requires either a genuinely compact (non-cutoff) analytic input or a true small-beta upper bound on `theta(H_{beta,R})`/`theta_cl(beta)` (the `OPEN` item "true small-beta theta_cl upper bound"). No claim is made here whether the actual compact `theta(H_{beta,R})` is `>delta` or `<=delta` for `beta<=0.08815`.

*Proof.* Part 1-2: apply Lemma 6 with the K=238 family at rational `a=21/20` (or `a=1`) and the certified margins of earlier report (cross-checked in earlier working reports dossiers and in `checks.py` S4). Part 3: the Ritz bound is a lower bound on `theta`, via `E_j<=lambda_j`; the cutoff-transfer comparison is two-sided with error that can only be made arbitrarily small, never negative; a strict `B_238(beta)/delta<1` at the flat level therefore cannot be turned into `theta>delta` by decreasing `eta`. ∎

---

## 6. Scope, consumer bridge, and honest limits

- **What changed for C03-L2:** the global sign `V_nz<=0` on `F` is reduced to one explicit scalar inequality `(S)` (`PROOF SKETCH WITH GAPS`), with the product formulas, `A(beta)<1`, the scalar lemma `h>=0` on `[0,1]` and the region `t<=t1` proved unconditionally and `(S)` numerically verified; boundary chart gluing is `PROVED` with exact constants; compact-quotient transfer now covers every `beta>=0.0882` (a=21/20) / `>=0.08825` (a=1), with a sharp cutoff-method obstruction for `beta<=0.08815`.
- **What did not change:** the lower bound `V_nz>=-Omega_nz` (exact oscillation `3.374903941761...`) is still `OPEN/NUMERICAL`; the true small-beta threshold `beta_c` between `(0.08815,0.0882)` is still open; pointwise `|grad U_1l|<=2pi` is unproved; actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, principal holonomy reduction, nonzero-mode potentials, flux/twist sectors and the continuum mass gap remain `OPEN`. No toy, finite-model or reduced-model statement here is an actual 4D Wilson theorem.
- **Consumer:** feeds the C03-L2 verdict card (earlier report/042), the minimal-oscillation extension theorem of earlier report (upper side now analytic, lower side still numerical), the compact-quotient transfer budget of earlier report/earlier report, and the C03-L4/L8 consumer bridges earlier report/055/056; does not by itself alter the earlier report/056 consumer DAG (no C03 edge to mass-gap route/mass-gap routeI/existence/mass gap).

---

## 7. Reproducibility

```sh
cd [redacted]/yang-mills
python3 the working archive report/checks.py > the working archive report/checks.log   # 60 PASS / 0 FAIL, pure stdlib, ~2 s
```
Sections of `checks.py`: **S0** exact-rational bounds for `pi`, `b0=pi^2/2`, `q0=0.0073`, `4 b0>19.73`, Case I bound `C1=0.300856<1`, Case II linear coefficient `<0` and endpoints; **S1** 800-digit Decimal verification that `0<A(beta)<1` for `beta in {0.01,0.05,0.1,0.2,0.5,1,2,4.9348,5,10,50}`, Poisson theta identity, Jacobi product formula, `C=2D/theta`; **S2** reference `U_1l`/`V_nz` values (match earlier report/earlier report), `D_alpha(d)>0` for `alpha in {0.5,1,3,10,50}` and a random Weyl-alcove sample, evenness/permutation symmetry; **S3** exact boundary collapse `exp(i pi n.sigma)=-I`, Haar/flat density `(sin r/r)^2>=4/pi^2` and `(2/pi)^6=0.06657`, folded-clip continuity, period-1/even gluing of `U_1l`; **S4** K=238 threshold arithmetic `1763/20000<441/5000`, `441/5000<353/4000`, certified ratios `>1`; **S5** the patched scalar lemma: `t_int in (0.273236,0.273281)`, monotonicity of `B` branches, `13.65/6.09=2.241>2.15>e-2=0.7183`, `delta_max=0.04446<0.0445`, `h(1)` concavity check, and `h(u)>=0` on a `(beta,u)` grid (min `~-1.1e-16`, float roundoff).

Exploratory scripts `explore*.py` record the route (Phi-representation, ray concavity scan, gradient/ratio scans, `B_t` scan); no result of this report depends on them beyond cross-checks quoted in the text.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
