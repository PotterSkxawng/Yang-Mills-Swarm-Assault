# Principal-box route `(ALIM-mod-C)+(SCH_p)` at C02-L4: route-collapse and minimal-missing-lemma theorem, fibre/OS analytic-kernel theorem on the `(r-1)`-slice boundary space, clock/volume repairs, and a 4D U(1) gauge-action-class separator

## Integrator card

- **Exact claims / labels:**
  1. **Route-collapse and minimal-missing-lemma theorem (`PROVED`, Theorem A).** On the true blocked fibre/OS sector transfer operators, `(SCH_p)^{fib} <=> (U)_ray` (inherited exact identity, rechecked). Unconditionally, ray `(CTL)_s => (U)_ray`. Under a volume-uniform action convergence hypothesis `(ALIM-mod-C)^{vol}` (named explicitly below so that the pressure step is valid), `ray (CTL)_s <=> (U)_ray`. Formally, for any tail-side condition `H`, `(ALIM-mod-C)^{vol} ∧ H => ray (CTL)_s` iff `(ALIM-mod-C)^{vol} ∧ H => (U)_ray`; hence `(U)_ray` is the weakest possible tail-side missing lemma, and `(SCH_p)^{fib}`, `(ANL)^{fib}`, `C^m` bounds are sufficient strengthenings, not logically necessary.
  2. **Fibre/OS analytic-kernel theorem on the correct boundary space (`PROVED-CONDITIONAL`, Theorem B).** For time-translation-invariant finite-range actions of temporal range `r >= 2`, the `(r-1)`-slice fibre transfer matrix `M_K` has `M_K^{r-1}` with an explicit smooth slab kernel `K_S` on the compact boundary space `Y = X_s^{r-1}` of real dimension `D_fib=(r-1)D_s`, `D_s=72 T_0^3` for SU(2) on spatial torus side `2T_0`. Uniform fixed-tube holomorphy of the slab weight in the `2(r-1)` boundary slices implies `M_K^{r-1} ∈ S_p` for every `p>0`, hence `(SCH_p)^{fib}` and `(U)_ray`, with an explicit `C_p`; uniform `C^m` slab bounds imply `(SCH_p)` for `p > (r-1)^2 D_s / m = 72 (r-1)^2 T_0^3 / m`. Combined with `(ALIM-mod-C)^{vol}`, this gives ray `(CTL)_s+(P)` conditionally on injectivity/infinitely many limit atoms. The delta-overlap defect of the raw fibre kernel is avoided by the `M^{r-1}` slab-kernel construction.
  3. **Clock and volume-uniformity repairs (`PROVED` erratum/repair, E1-E2).** The partition/fibre ray route formula must use coarse time extent `T = M N_0` for integer time `t=M`: `L_{e,N_K}^{(s)}(M) = Z^e_{M N_0}(A_K) exp(-M N_0 p(A_K)) - delta_{e,0}` (not `T=M`). The pressure step needs volume-uniform action convergence `(ALIM-mod-C)^{vol}`; local-cylinder convergence without uniform range does not control pressure (explicit long-range positive-spin counterexample). Under `(ALIM-mod-C)^{vol}`, the repaired partition-level theorem `(ALIM-mod-C)^{vol}+(U)_ray => ray (CTL)_s` is proved, and remains conditional on these open actual-Wilson inputs.
  4. **4D U(1) gauge-action-class separator for every finite regularity order (`PROVED`/`COUNTEREXAMPLE`, Theorem C).** On the 4D lattice with spatial `1^3` torus and positive gauge-invariant single-plaquette action `A_j = sum_{t,mu} V_j(arg plaquette)`, the transfer operator is the exact tensor cube `C_{f_j}^{tensor 3}` of the circle convolution operator. It satisfies `(ALIM-mod-C)^{vol}` with uniform `C^q` convergence for every `q<m`, has an analytic limit action, and has exact Schatten threshold `t_U = 1/(m+1)` (`sup_j ||R_j||_{S_p}<∞` iff `p >= 1/(m+1)`), for every `m>=1`. Thus the obstruction to closing the route by action regularity is not a 2D artifact: it persists in a 4D gauge-action class. **This is a 4D U(1) gauge-action testbed on spatial `1^3`, NOT actual 4D SU(2) Wilson.**
  5. **Actual-Wilson verdict (`OPEN`).** Actual 4D SU(2) Wilson `(ALIM-mod-C)^{vol}` (indeed `(ALIM-mod-C)`), `(U)_ray`/`(SCH_p)^{fib}`, fibre analytic tube/regularity, injectivity, `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. No result here proves or refutes any actual 4D SU(2) Wilson target.
- **Scope:** exact route logic/reductions for positive trace-class spectra and fibre/OS blocked operators; exact analysis of transfer matrices on compact boundary spaces; exact rational 4D U(1) gauge-action-class separator. No actual 4D SU(2) Wilson theorem or counterexample is claimed.
- **Constants:** `c = 1/8192 = 2^{-13}`; `delta = e^c - 1`; `a* = log(1/delta) = 9.010852311502157...`; `D_s = 9(2T_0)^3 = 72 T_0^3`; `D_fib = (r-1)D_s = 72(r-1)T_0^3`; regularity thresholds `p > D_fib/m` for the slab operator `M^{r-1}` and `p > (r-1)^2 D_s/m` for eigenvalues of `M`; separator threshold `t_U = 1/(m+1)` for every `m>=1`; 4D `Z_2` dims `131072` vs `8` (inherited).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library, deterministic, no file reads, no randomness; see `checks.log` for PASS/FAIL count).
- **One-line public summary:** On the repaired fibre/OS route for the principal-box limit, the Schatten/analytic hypothesis is exactly ray-uniform tightness `(U)_ray`; under volume-uniform action convergence `(U)_ray` is both necessary and sufficient for ray trace convergence, a concrete analytic-kernel theorem is proved on the `(r-1)`-slice boundary space, and a 4D U(1) gauge-action tensor-cube family shows no finite regularity order can replace `(U)_ray`; actual 4D SU(2) Wilson inputs remain open.
- **Opening exploited:** the exact Schatten-tightness equivalence and analytic-kernel Taylor argument of the route report; the coarse-operator erratum and fibre/OS repair of the adversarial audit; the regularity-Schatten hierarchy and finite-order barrier families of the sharp hierarchy report; the partition/fibre ray route, sparse-time determination and shortest-chain propagation reports; the principal-box dictionary and floor/clock compatibility.
- **Ledger item moved:** **C02-L4** - route-collapse theorem reducing the repaired route to the single exact missing tail hypothesis `(U)_ray` (equivalent to `(SCH_p)^{fib}` and, under `(ALIM-mod-C)^{vol}`, to ray `(CTL)_s`); new concrete fibre/OS analytic-kernel theorem on the `(r-1)`-slice boundary space `D_fib=72(r-1)T_0^3`; clock/volume-uniformity errata and repairs to the partition-level ray route; and a 4D U(1) gauge-action-class separator realizing `t_U=1/(m+1)` for every finite `m`. Actual-Wilson leaves remain `OPEN`.

---

## 0. Verdict at a glance

1. **The route reduces to one exact tail hypothesis (Theorem A).** The report repairs replaced the naive coarse spatial-link transfer operator by the fibre/OS operator (or torus partition functions) in `d>=2`. On that object the exact identity `||R^{fib}_{K,e}||_p^p = delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0)` gives `(SCH_p)^{fib} <=> (U)_ray`. Conversely, convergence of `L_{e,N_K}(t)` implies boundedness at each fixed `t`, so ray `(CTL)_s => (U)_ray` unconditionally. The partition/fibre route gives `(U)_ray => ray (CTL)_s` once the action-side hypothesis is formulated volume-uniformly as `(ALIM-mod-C)^{vol}` (Theorem E2/Theorem 3 below). Therefore, under `(ALIM-mod-C)^{vol}`, **ray `(CTL)_s`, `(U)_ray`, and `(SCH_p)^{fib}` are equivalent**, and no weaker tail-side hypothesis can work. The analytic/Schatten machinery is a sufficient strengthening; it is not an independent missing ingredient.
2. **The analytic-kernel bound can be proved on the correct fibre space (Theorem B).** For temporal-range-`r` actions, the power `M_K^{r-1}` of the `(r-1)`-slice transfer matrix has an explicit smooth/holomorphic slab kernel on `Y=X_s^{r-1}` of dimension `D_fib=(r-1)D_s`. A fixed-tube bound in all `2(r-1)` boundary slices gives all-`p` Schatten bounds; uniform `C^m` bounds give the explicit sufficient threshold `p>(r-1)^2 D_s/m`. This closes the "wrong-space" analytic-kernel defect conditionally on the stated boundary-space analytic/regularity hypothesis, which remains `OPEN` for actual 4D SU(2) Wilson.
3. **Two route repairs are needed (E1-E2).** The partition-level formula for integer time `t=M` uses coarse torus time extent `M N_0` (not `M`). The pressure convergence step needs a volume-uniform bound `|A_K-A_inf-c_K|=O(vol) epsilon_K`, packaged as `(ALIM-mod-C)^{vol}`; local-cylinder convergence alone without uniform range fails (explicit long-range spin counterexample).
4. **A 4D gauge-action separator defeats every finite regularity order (Theorem C).** The exact 4D U(1) tensor-cube family on spatial `1^3` has positive gauge-invariant single-plaquette actions, `(ALIM-mod-C)^{vol}`, analytic limit, uniform `C^q` convergence for all `q<m`, and exact Schatten threshold `1/(m+1)`. Thus `(ALIM-mod-C)^{vol}` plus any finite `C^m` convergence does not imply `(U)_ray`/`(SCH_p)^{fib}` even in a 4D gauge-action class. Actual 4D SU(2) Wilson remains untouched and `OPEN`.

---

## 1. Setting and precise hypotheses

Fix `s>0`, `N_0>=1`, `L>=2`, `N_K=L^K N_0`, `T_N=floor(Ns)`, and the floor-compatible ray condition `N_0 s in Z` so that `T_{N_K}=L^K T_{N_0}`; write `T_0:=N_0 s in Z_{>=1}` (spatial torus side `2T_0`). The fine Wilson transfer operator `R_{N,s}` is the normalized positive trace-class one-step Wilson operator on gauge-invariant spatial wavefunctions on spatial side `2T_N`, with centre sectors `e in Z_2^3`, `H_{N,s}=-N log R_{N,s}`, ordered excited levels `E_{e,j}^{(N,s)}`, and
\[
L_{e,N}^{(s)}(t)=\sum_{j\ge j_e} e^{-t E_{e,j}^{(N,s)}}\quad(t>0),\qquad
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}.
\]
Predicates:
- `(CTL)_s`: `forall e, t>0`, `L_{e,N}^{(s)}(t) -> L_{e,inf}^{(s)}(t) < infinity` as `N->infinity`.
- `(U)_ray`: `forall e, t>0`, `sup_K L_{e,N_K}^{(s)}(t) < infinity`.
- `(SCH_p)^{fib}`: `forall p>0 exists C_p`: `sup_K ||R^{fib}_{K,e}||_p <= C_p` for every sector, for the normalized fibre/OS blocked sector operators `R^{fib}_{K,e}`.
- `(ANL)^{fib}_r`, `(C^m)^{fib}_r`: the slab-kernel analytic/regularity hypotheses of Theorem B.
- `(ALIM-mod-C)^{vol}`: the volume-uniform action convergence hypothesis of E2 below.

**Inherited facts (`QUOTE`/`PROVED`; not new).** Exact straight-path all-`L>=2` block-spin partition/twist identity; naive coarse spatial-link transfer-spectrum identity refuted in `d>=2` (4D `Z_2` fine `2^3` dimension `131072` vs coarse `1^3` dimension `8`; exact rational 2+1D `Z_2` recurrence order `11` vs `4`); the correct coarse object is the fibre/OS operator `T^{fib}_{A_K}`, with sector eigenvalues `r^{fib}_{K,e,j}=(r^{fine}_{N_K,e,j})^{L^K}=e^{-E_{e,j}^{(N_K,s)}/N_0}`, hence
\[
\|R^{fib}_{K,e}\|_p^p=\delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0),\qquad
(SCH_p)^{fib}\iff (U)_ray. \tag{1.1}
\]
Also inherited: Schatten tail Lemma S; sparse/unbounded time-set determination (under `(U)`, convergence on any unbounded or positive-accumulation time set determines all `t>0`); Muntz-Laplace propagation from integer moments and `(U)`; the exact 2D U(1) `t_U` barrier family `f_j=f_inf+2a_j sum_{d<=M_j} cos(d theta)`, `a_j=2^{-(m+1)j}`, `M_j=2^{j-2}`, threshold `t_U=1/(m+1)`.

---

## 2. Theorem A - route collapse and minimal missing lemma

**Theorem A (`PROVED`, exact reductions).** Fix a floor-compatible ray `N_K=L^K N_0`.
1. Unconditionally, `(SCH_p)^{fib} <=> (U)_ray`, and ray `(CTL)_s => (U)_ray`.
2. Assume `(ALIM-mod-C)^{vol}` (defined in E2). Then
   \[
   \text{ray }(CTL)_s\quad\Longleftrightarrow\quad (U)_ray\quad\Longleftrightarrow\quad (SCH_p)^{fib}. \tag{A.1}
   \]
3. Minimality: let `H` be any property of the ray family. If `(ALIM-mod-C)^{vol} ∧ H` implies ray `(CTL)_s`, then `(ALIM-mod-C)^{vol} ∧ H` implies `(U)_ray`. Hence `(U)_ray` is the weakest possible tail-side hypothesis that closes the ray trace limit under `(ALIM-mod-C)^{vol}`; any sufficient analytic/Schatten/regularity condition implies `(U)_ray`.

*Proof.* (1) is (1.1). If `L_{e,N_K}(t)` converges in `R` for every `t>0`, each convergent sequence is bounded, giving `(U)_ray`; note no uniformity in `t` is needed for this direction beyond each fixed `t`. (2) The nontrivial direction `(U)_ray => ray (CTL)_s` under `(ALIM-mod-C)^{vol}` is proved in §4 (Lemma E2.2 and Muntz-Laplace propagation/Lemma 4.3); the converse is (1). (3) is immediate: if `(ALIM-mod-C)^{vol} ∧ H => ray (CTL)_s`, then by (1) `(ALIM-mod-C)^{vol} ∧ H => (U)_ray`. ∎

**Consequence.** The route `(ALIM-mod-C)+(SCH_p)` is conditionally closed with the tail side reduced to a single hypothesis `(U)_ray`, and cannot be closed by any weaker tail-side statement. The only remaining actual-Wilson question on the tail side is whether `(U)_ray` holds; the action-side question is whether `(ALIM-mod-C)^{vol}` holds.

---

## 3. Theorem B - fibre/OS analytic-kernel theorem on the `(r-1)`-slice boundary space

Let `X_s` be the compact manifold of spatial gauge-link configurations on the fixed coarse spatial torus (spatial side `2T_0`). For `G=SU(2)`, `|X_s|` has real dimension
\[
D_s=\dim X_s=3\cdot 3(2T_0)^3=9(2T_0)^3=72\,T_0^3. \tag{B.0}
\]
(The route report's fixed-spatial-link kernel dimension `D_s=9(2T_0)^3` is correct for a genuine order-one Markov action; the error repaired in the audit was applying it to blocked actions in `d>=2`.)

**Definition (temporal range-`r` transfer matrix).** Let `r>=2`. A time-translation-invariant action `A_K` of temporal range `r` on a torus with `T` time slices has local potentials `w_K` on `r` consecutive slices:
\[
A_K^{(T)}(x_0,\dots,x_{T-1})=\sum_{t\bmod T} w_K(x_t,x_{t+1},\dots,x_{t+r-1}).
\]
Define `M_K` on `L^2(Y)`, `Y:=X_s^{r-1}`, by
\[
(M_K f)(x_0,\dots,x_{r-2})=\int_{X_s} e^{-w_K(x_0,\dots,x_{r-2},y)}\, f(x_1,\dots,x_{r-2},y)\, dy . \tag{B.1}
\]
This is the standard de Bruijn/OS fibre transfer matrix of the range-`r` action; `Tr(M_K^T)=Z_T(A_K)` (for torus time extent `T`, periodic wrap included) and its nonzero spectrum equals the fibre/OS transfer spectrum.

**Lemma B.1 (slab kernel of `M_K^{r-1}`; `PROVED`).** Let `S_K:=M_K^{r-1}`. For `r=2`, `S_K=M_K` has kernel `e^{-w_K(x_0,z_0)}`. For `r>=3`, let `x=(x_0,\dots,x_{r-2})\in Y`, `z=(z_0,\dots,z_{r-2})\in Y`, and let `seq=(x_0,\dots,x_{r-2},z_0,\dots,z_{r-2})` be the concatenated `2(r-1)`-slice sequence. Then the kernel of `S_K` is the smooth slab function
\[
K_{S_K}(x,z)=\exp\Bigl(-\sum_{j=0}^{r-2} w_K(\mathrm{seq}_j,\mathrm{seq}_{j+1},\dots,\mathrm{seq}_{j+r-1})\Bigr), \tag{B.2}
\]
with no residual delta constraints. `S_K` is an integral operator on the compact space `Y` of real dimension
\[
D_{\rm fib}:=\dim Y=(r-1)D_s=72(r-1)T_0^3. \tag{B.3}
\]
The nonzero spectrum of `S_K` is `{lambda_j^{r-1}}`, where `lambda_j` are the nonzero eigenvalues of `M_K`; consequently normalized eigenvalue `p`-summability of `S_K` for all `p>0` is equivalent to `(SCH_p)^{fib}` for the fibre/OS operator; more generally, normalized `S_{p_0}` control of `S_K` implies `(SCH_p)` for all `p>p_0(r-1)`.

*Proof.* Composition of the de Bruijn kernels (B.1) supplies `r-2` delta constraints at each step; after `T` steps the state is the sliding window `(x_T,\dots,x_{T+r-2})`. At `T=r-1` the final window is disjoint from the initial `(x_0,\dots,x_{r-2})`, all constraints have been solved, and the product over intermediate windows equals (B.2). For `r=2` it is directly (B.1). Nonzero spectra: `S_K=M_K^{r-1}`. Eigenvalue summability: if normalized `S_K` has singular values in `ℓ^p`, its eigenvalues `mu_j=lambda_j^{r-1}/lambda_1^{r-1}` lie in `ℓ^p` (Weyl majorization `|mu_j|<=s_j`), so for `q=(r-1)p` the normalized `lambda` satisfy `sum |lambda_j|^q<∞`. ∎

**Theorem B (fibre/OS analytic and regularity bounds; `PROVED-CONDITIONAL`).**
1. **(Analytic tube `(ANL)^{fib}_r`.)** Suppose there are `rho>0`, `M<infinity` such that for every `K` the slab function `W_K(seq)=sum_{j=0}^{r-2} w_K(seq_j,...,seq_{j+r-1})` extends holomorphically to a fixed complex tube of radius `rho` around the compact real space `X_s^{2(r-1)}` with `Re W_K <= M` there (for `r=2`, `w_K(x,z)` on a tube around `X_s^2`). Then `K_{S_K}` is holomorphic on a fixed tube around `Y\times Y` with `|K_{S_K}|<=e^M`, and the Taylor finite-rank argument on the compact `D_{\rm fib}`-manifold gives for every `p>0` an explicit `C_{p,r}<∞` with
   \[
   \sup_K \|S_K\|_{S_p}\le C_{p,r}<\infty,\qquad \text{hence}\qquad
   \sup_K \|R^{fib}_{K,e}\|_p<\infty\ \ \forall p>0,
   \]
   i.e. `(SCH_p)^{fib}` and therefore `(U)_ray`. With `(ALIM-mod-C)^{vol}` and injectivity/infinitely many limit atoms per sector, ray `(CTL)_s+(P)` follows.
2. **(Uniform `C^m` slab regularity `(C^m)^{fib}_r`.)** If `sup_K ||W_K||_{C^m(X_s^{2(r-1)})} <= C_m<∞` for some integer `m>=1`, then `sup_K ||S_K||_{S_p} <= C(D_{\rm fib},m,Y)\,C_m^p` for every `p>D_{\rm fib}/m`, and consequently the fibre eigenvalues satisfy `(SCH_p)` for every
   \[
   p>\frac{(r-1)D_{\rm fib}}{m}=\frac{(r-1)^2 D_s}{m}=\frac{72(r-1)^2 T_0^3}{m}. \tag{B.4}
   \]
   Uniform all-orders `C^m` bounds (`forall m`) give `(SCH_p)` for all `p>0`; a fixed finite `m` gives only the stated partial range, not all `p`.

*Proof.* (1) Holomorphy of `W_K` on the tube gives (B.2) holomorphy of `K_{S_K}` with uniform bound `e^M`; the Taylor finite-rank approximation with degree `ell` on the `D_{\rm fib}`-dimensional compact space `Y` yields rank `<= C_Y(ell+1)^{2D_{\rm fib}}` and operator-norm error `<= M_Y(ell+1)^{2D_{\rm fib}}2^{-ell}`; summing blockwise gives `||S_K||_{S_p}^p <= 1+sum_{ell>=1} r_ell epsilon_{ell-1}^p<∞` uniformly in `K` for every `p>0` (the analytic-kernel theorem). Then Lemma B.1 yields `(SCH_p)^{fib}`. (2) If `W_K in C^m` uniformly, `K_{S_K} in C^m` on `Y\times Y`; the uniform `C^m` Sylvester-Schatten theorem on a `D_{\rm fib}`-manifold gives `S_K in S_p` for `p>D_{\rm fib}/m`; Lemma B.1 converts normalized `S_{p_0}` bounds of `S_K` into `(SCH_p)` for `p>p_0(r-1)`, yielding (B.4). ∎

**Interpretation.** Theorem B is the correct-space version of the analytic-kernel step: the boundary state space has dimension `D_{\rm fib}=(r-1)D_s`, not the spatial-link dimension `D_s`, and the power `M^{r-1}` removes delta overlaps. For `r=2`, `D_{\rm fib}=D_s=72T_0^3` and (B.4) is `p>72T_0^3/m`; for general `r`, (B.4) scales as `(r-1)^2`. Hypothesis `(ANL)^{fib}_r` is not proved for blocked 4D SU(2) Wilson; by Theorem A it is a sufficient strengthening of the exact minimal missing lemma `(U)_ray`.

---

## 4. Errata and repairs to the partition/fibre ray route

**E1 (coarse clock repair; `PROVED` erratum to the partition-level Lemma 4.2).** In the partition-level ray route the integer-time claim was written with coarse time extent `M`. The exact identity is: for fixed integer `M>=1`,
\[
L_{e,N_K}^{(s)}(M)
=Z^e_{M N_0}(A_K)\,e^{-M N_0 p(A_K)}-\delta_{e,0},
\qquad p(A_K)=\log\lambda_1(A_K), \tag{E1.1}
\]
where `Z^e_T(A_K)` is the centre-projected partition function on the coarse torus of spatial side `2T_0` and time extent `T` coarse slices, and `p(A_K)=lim_{T->infinity} T^{-1} log Z_T(A_K)` is the pressure per slice. Derivation: `L_{e,N_K}^{(s)}(M)=Tr_e(R^{fib}_{K,e})^{M N_0}-\delta_{e,0}` because `r^{fib}_{K,e}=e^{-E/N_0}`; the coarse transfer time extent is `T=M N_0`, matching the fine torus of time extent `M N_K` (spatial side `2L^K T_0`, time extent `M L^K N_0`) under `L^K` blocking. Replacing `T=M N_0` by `T=M` gives `L(M/N_0)` instead of `L(M)` and is wrong whenever `N_0>1` (exact rational counterexample in `checks.py` S2). The integer-time theorem survives with (E1.1).

**E2 (volume-uniform action hypothesis `(ALIM-mod-C)^{vol}`; `PROVED` repair/gap witness).** Define `(ALIM-mod-C)^{vol}_{s,L,N_0}`: there exist a continuous gauge-invariant limit action `A_inf` on the fixed coarse lattice, constants `c_K in R`, and `epsilon_K->0` such that for every time extent `T>=1` (and both untwisted and centre-twisted spatial boundary conditions) the finite-torus actions `A_K^{(T)}`, `A_inf^{(T)}` satisfy
\[
\sup_{U\in\Lambda_T}\bigl|A_K^{(T)}(U)-A_\infty^{(T)}(U)-c_K\,T n_s\bigr|\le T n_s\,\epsilon_K, \tag{E2.1}
\]
where `n_s` is a fixed site/plaquette count per slice (for the blocked coarse torus `n_s` is fixed by `T_0`). This holds automatically if `(ALIM-mod-C)` is read as uniform convergence of translation-invariant finite-range local potentials with range uniformly bounded in `K`; it is the explicit form needed for the pressure step.

*Lemma E2.1 (pressure and twisted partition convergence; `PROVED`).* Under (E2.1),
\[
|p(A_K)-p(A_\infty)-c_K n_s|\le n_s\epsilon_K,\qquad
\sup_{U:\text{twist}}\bigl|\log Z^e_T(A_K)-\log Z^e_T(A_\infty)+c_K T n_s\bigr|\le 2T n_s\epsilon_K
\]
for every fixed `T` and centre sector `e`; hence `L_{e,N_K}^{(s)}(M)` in (E1.1) converges to the finite `A_inf` expression for every integer `M>=1`.

*Proof.* On a torus of time extent `T`, summing (E2.1) gives `e^{-T n_s(c_K+epsilon_K)} <= Z_T(A_K)/Z_T(A_inf) <= e^{-T n_s(c_K-epsilon_K)}`; taking `T^{-1}log`, `T->infinity` gives the pressure bound. Subtracting `M` times the pressure bound at fixed `T=M N_0` gives the normalized ratio bound; twist sectors are finite linear combinations with unimodular phases. ∎

*Gap witness without volume/range control (`COUNTEREXAMPLE`, abstract positive spin action; not gauge/Wilson).* On a 1D cycle of `T` spins `sigma_i in {+1,-1}` let `A_K = -sum_i sum_{d=1}^K K^{-1/2} sigma_i sigma_{i+d}`. On every fixed local window of diameter `W`, the local energy difference from `A_inf=0` is bounded by `W^2 K^{-1/2}->0` uniformly in configurations. But on the torus `T=K`, the all-plus configuration has energy per site `-sqrt(K)`, so the Gibbs variational principle gives pressure `p(A_K)>=sqrt(K)->infinity`, whereas `p(0)=log 2`. Thus local-cylinder convergence without uniform range/volume control does not imply pressure convergence; `(ALIM-mod-C)^{vol}` (or summable exponential tails with uniform norm) is the exact hypothesis used. Exact checks of `W^2/sqrt(K)<1/4` and `sqrt(K)>2` are in `checks.py` S2.

**Theorem E2.2 (repaired partition/fibre ray route; `PROVED-CONDITIONAL`).** On a floor-compatible ray `N_K=L^K N_0`, under `(ALIM-mod-C)^{vol}` and `(U)_ray`,
\[
L_{e,N_K}^{(s)}(t)\longrightarrow L_{e,\infty}^{(s)}(t)\in[0,\infty)\quad\forall e,\ t>0,
\]
with a real-analytic limit in `t>0`; if the limiting normalized fibre operator has infinitely many positive eigenvalues in every sector (e.g. is injective), ray `(P)` also holds. No Schatten or analytic-kernel hypothesis is needed. This closes the logic of Theorem A(2).

*Proof.* Lemma E2.1 + (E1.1) give convergence at every positive integer `M`. Under `(U)_ray`, the measures `nu_K=e^{-t_0 E}d rho_K` (or the integer counting measures) are uniformly finite, and Muntz-Laplace with exponents `m-t_0` (`sum 1/(m-t_0)=infinity`) determines every real moment `t>0`, with analyticity from `|y^z|<=1` on `Re z>=0`; equivalently, sparse/unbounded-time determination upgrades integer-time convergence + `(U)_ray` to all `t>0` (quoted). `(P)` follows from the atom dichotomy/subsequence argument under injectivity or infinitely many positive limit eigenvalues. ∎

---

## 5. Theorem C - 4D U(1) gauge-action-class tensor-cube separator

**Theorem C (`PROVED`/`COUNTEREXAMPLE` in the 4D U(1) gauge-action class; NOT actual 4D SU(2) Wilson).** Fix an integer `m>=1`. For integers `j>=6` set `q=1/2`, `K=(m+1)j`, `a_j=2^{-(m+1)j}`, `M_j=2^{j-2}`, `f_inf(theta)=(1-q^2)/(1-2q cos theta+q^2)=1+2 sum_{d>=1} q^d cos(d theta)`, `f_j=f_inf+2a_j sum_{d=1}^{M_j} cos(d theta)`, and `V_j(theta)=-log(f_j(theta)/||f_j||_infinity)`.

Consider 4D lattice U(1) gauge theory on the 4D torus with spatial torus `1^3` (one spatial vertex per time slice, self-loop spatial links `U_x(t),U_y(t),U_z(t) in U(1)`; temporal gauge `U_0=1`) and the positive gauge-invariant single-plaquette action
\[
A_j^{(T)}(\{U_\mu(t)\})=\sum_{t=0}^{T-1}\sum_{\mu=x,y,z} V_j\bigl(\arg U_\mu(t+1)-\arg U_\mu(t)\bigr). \tag{C.1}
\]
(Each temporal-spatial plaquette wraps the spatial circle and has holonomy `U_mu(t+1)U_mu(t)^{-1}`; spatial-spatial plaquettes are trivial on `1^3`; the action is invariant under the residual time-independent gauge transformations up to conjugation.) Then:
1. The one-step transfer operator on `L^2(T^3)` is exactly the third tensor power `T_j=C_{f_j/\|f_j\|_\infty}^{\otimes 3}` of the circle convolution operator `C_{f_j}`; its normalized vacuum is `1` and its excited trace at `t>0` is
   \[
   L_{4D,j}(t)=\bigl(1+L_{1D,j}(t)\bigr)^3-1=3L_{1D,j}(t)+3L_{1D,j}(t)^2+L_{1D,j}(t)^3. \tag{C.2}
   \]
2. The one-dimensional normalized spectrum is `{1} union {q^d+a_j: 1<=d<=M_j, mult 2} union {q^d: d>M_j, mult 2}`; `f_j>=5/24>0`; `||f_j^{(q)}||_infinity <= 2^{-j(m-q)-2q-1}` for `0<=q<=m`, so `V_j,V_inf` are real-analytic, `V_j->V_inf` uniformly in `C^q` for every `q<m`, `A_j->A_inf` satisfies `(ALIM-mod-C)^{vol}` with uniform range 1, and `A_inf` is analytic.
3. Exact 4D Schatten threshold:
   \[
   \sup_{j>=6}\|R_j^{4D}\|_{S_p}<\infty \iff p\ge \frac{1}{m+1}, \tag{C.3}
   \]
   equivalently `sup_{j>=6}L_{4D,j}(t)<infinity` iff `t>=1/(m+1)`. At `t=1/(m+1)` the 1D difference is bounded above by `1/2` and below by a positive constant; below threshold `t=1/(2(m+1))` it diverges exponentially; above threshold it converges to `0`.
4. Consequently, for every finite regularity order `m` there is a positive gauge-invariant 4D U(1) action family satisfying `(ALIM-mod-C)^{vol}` with uniform `C^m` bounds, `C^q` convergence for all `q<m`, and an analytic limit, yet `(SCH_p)` fails for every `p<1/(m+1)` and `(U)_ray` fails for every `t<1/(m+1)`. No fixed finite regularity order can replace `(U)_ray`.

*Proof.* In temporal gauge the Boltzmann kernel in (C.1) factorizes over `mu=x,y,z`: `K(U,U')=prod_mu exp(-V_j(theta'_mu-theta_mu))=prod_mu f_j(theta'_mu-theta_mu)/||f_j||_infinity`; hence `T_j=C_{f_j}^{⊗3}`. Its `p`-power sum is `(sum_d r_d^p)^3=(1+L_{1D,j}(p))^3`, and (C.2) follows. The spectrum of `C_{f_j}` is the normalized Fourier coefficients of `f_j`: constant mode `1` (vacuum) and modes `±d` with coefficient `q^d+a_j` for `d<=M_j` and `q^d` for `d>M_j`. Positivity and derivative bounds are the exact identities `2a_jM_j=2^{-1-mj}<=1/8`, `min f_inf=1/3`, `sum_{d=1}^M d^q<=M^{q+1}`; the rest is the finite-order barrier computation: at `t=1/(m+1)`, subadditivity gives `D_j(t)<=2M_j a_j^t=1/2` and the lower bound `>=2(M_j-K)(2^t-1)a_j^t`; at `t=1/(2(m+1))`, `2(M_j-K)(2^t-1)a_j^t` grows exponentially with a positive rational constant; for `t>1/(m+1)` it tends to zero. Since `3L_{1D,j}<=L_{4D,j}<=3L_{1D,j}+3L_{1D,j}^2+L_{1D,j}^3`, boundedness/divergence in `t` and all-`p` Schatten thresholds are identical for 1D and 4D. `(ALIM-mod-C)^{vol}` holds because the action is a sum of `3T` single-plaquette potentials with range 1 and `V_j-V_inf-c_j=(V_j^{log}-V_inf^{log})` uniformly `C^q` small after the per-plaquette constant `c_j=log(||f_j||_infinity/||f_inf||_infinity)`. ∎

**Scope note.** Theorem C is a 4D U(1) gauge-invariant testbed on the degenerate spatial torus `1^3`, with a positive single-plaquette action depending only on temporal-spatial plaquettes. It is not a 4D SU(2) Wilson action and says nothing about actual-Wilson `(ALIM-mod-C)`/`(U)_ray`. Its role is a separator: it proves the obstruction is not an artifact of 2D kinematics or of non-gauge models, and it rules out any attempted proof of `(U)_ray` from finite-order action regularity alone in the 4D gauge-action class.

---

## 6. Certified computation (`checks.py` → `checks.log`)

Pure Python 3 standard library (`fractions`, `itertools`, `math`, `os`), deterministic, no file reads except the scope token check of `REPORT.md`, no randomness. Reproduce from this directory: `python3 checks.py > checks.log`. See `checks.log` for the final `SUMMARY PASS=... FAIL=0`.

Sections:
- **S0 inherited constants and dimensions:** `c=1/8192`, `2/137>c`, `delta` rational bracket width `<=c^3`, `(1+1/(4(m+1)))^{m+1}<2` for `m=1..6`, floor witness `L=3,N_0=2,s=7/10` (`T_6=4 != 3T_2=3`), exact all-`K` ray criterion on rational grid, `D_s=72T_0^3` for `T_0=1,2,3`, `D_fib=(r-1)D_s` for `r=2..5`, inherited 4D `Z_2` dimensions `131072` vs `8`.
- **S1 route-collapse arithmetic:** exact identity `r_coarse^{M N_0}=r_fine^{M N_K}` and Schatten identity at `p=N_0M` on a rational grid `N_0=1..3,L=2,3,K=1..3,M=1..3`; finite truth-table verification of formal minimality: `((CTL=>U_ray) ∧ (ALIMvol∧U_ray=>CTL)) ⇒ ((ALIMvol∧H=>CTL) ⇒ (ALIMvol∧H=>U_ray))`.
- **S2 clock/volume repairs:** exact clock identity and failure witness for naive `T=M`; rational pressure-bound exponent algebra; exact bounds `W^2/sqrt(K)<1/4`, `sqrt(K)>2` for the long-range local-cylinder counterexample.
- **S3 fibre/OS slab kernel:** exact rational matrix check over alphabet `{0,1}` for `r=2,3,4` that `M^{r-1}` equals the slab product over the `2(r-1)` concatenated boundary slices with no residual delta; exact dimension/threshold `(r-1)^2D_s/m`; Taylor remainder domination samples for `mp>D_Y`.
- **S4 4D U(1) separator:** exact tensor-cube trace identity `(1+L)^3-1=3L+3L^2+L^3`; positivity `2a_jM_j<=1/8`, `f_j>=5/24`, exact `C^q` derivative formula `2^{-j(m-q)-2q-1}` for `m=1..5,j=6..12,0<=q<=m`; exact threshold bound `2M_j a_j^{1/(m+1)}=1/2`; rational witness `(1+1/(8(m+1)))^{2(m+1)}<2` for `m=1..7`; exact integer-time truncated+tail 1D and 4D spectra with `D<=2M tau a` bounds; monotone divergence lower bound for `m=3,n=2..8`.
- **S5 scope lock:** report contains the required actual-Wilson `OPEN` and 4D U(1) scope tokens.

---

## 7. Credits, labels, and report scope

**Internal credits (quoted/proved where cited).** Exact principal-box dictionary, floor compatibility and straight-path all-`L>=2` block-spin/twisted partition identities; the coarse-operator counterexample (`4D Z_2` `131072` vs `8`; exact rational 2+1D `Z_2` order `11`) and fibre/OS repair; the route report's exact Schatten-tightness identity `||R^{fib}_{K,e}||_p^p=delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0)`, `(SCH_p)^{fib}<=>(U)_ray`, and Taylor analytic-kernel method; the adversarial audit's normalization/floor repairs and operator-mismatch erratum; the regularity-Schatten hierarchy (`C^m=>S_p` for `p>D/m`) and finite-order barrier family `t_U=1/(m+1)`; the partition/fibre ray route, sparse/unbounded-time determination, shortest-chain `(CTL)<=>(I)∧(U)` and Muntz-Laplace propagation; inherited constants `c=1/8192`, `delta`, `a*`, `2/137`. External comparators supply no 4D Wilson estimate and are not used as proofs.

**Labels.**
- `PROVED`: Theorem A exact reductions (given `(ALIM-mod-C)^{vol}` for the nontrivial direction); Lemma B.1 slab kernel and dimension; Theorem B under its explicitly stated analytic/`C^m` hypotheses; E1 clock identity; Lemma E2.1 and Theorem E2.2 under `(ALIM-mod-C)^{vol}`; exact arithmetic in S0-S4.
- `PROVED-CONDITIONAL`: Theorem B as applied to blocked Wilson actions (requires unproved `(ANL)^{fib}_r`/`(C^m)^{fib}_r` and `(ALIM-mod-C)^{vol}`); Theorem E2.2 ray `(CTL)_s+(P)` (requires open actual-Wilson action-side convergence and `(U)_ray`/injectivity).
- `COUNTEREXAMPLE`: Theorem C 4D U(1) gauge-action-class family (explicitly NOT actual 4D SU(2) Wilson); E2 long-range positive-spin action for local-cylinder-without-volume pressure failure (not gauge).
- `ERRATUM`/`REPAIR`: E1 coarse clock `T=M N_0`; E2 explicit volume-uniform hypothesis and range caveat.
- `OPEN`: actual 4D SU(2) Wilson `(ALIM-mod-C)^{vol}`/`(ALIM-mod-C)`, `(U)_ray`, `(SCH_p)^{fib}`, `(ANL)^{fib}_r`, `(C^m)^{fib}_r` all orders, `(F4)` injectivity/infinite limit atoms, `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, Clay.

**What this report does not claim.** It does not close C02-L4 for actual 4D SU(2) Wilson. It isolates the exact minimal missing tail lemma (`(U)_ray`) and the explicit action-side convergence hypothesis (`(ALIM-mod-C)^{vol}`), proves the analytic-kernel/Taylor and regularity bounds on the correct fibre boundary space conditionally on the corresponding fibre analyticity/regularity hypothesis, corrects the clock and volume-uniformity steps of the partition-level route, and gives a certified 4D U(1) gauge-action separator showing that no finite regularity order can replace `(U)_ray`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
