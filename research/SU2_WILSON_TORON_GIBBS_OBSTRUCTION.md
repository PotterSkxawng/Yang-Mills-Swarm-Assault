# Toron Zero-Mode Collapse of the Gauge-Invariant Single-Link Gibbs/Poincare Route for Actual 4D SU(2) Wilson

## Result card

- **Main claim (`PROVED`, actual 4D SU(2) Wilson, finite periodic torus, gauge-invariant single-link heat-bath sector).** Let `mu_{L,beta}` be the actual Wilson Gibbs measure on `Lambda_L=(Z/LZ)^4`, `L>=2`, let `D_ct(f)=sum_e E_mu Var_mu(f|U_{-e})`, and let
  \[
  gap^{\rm gi}_{\rm ct}(L,\beta)=\inf_{\substack{f\ \text{gauge-invariant}\\ \operatorname{Var}_\mu(f)>0}}\frac{D_{\rm ct}(f)}{\operatorname{Var}_\mu(f)} .
  \]
  Then for every fixed `L>=2`,
  \[
  \lim_{\beta\to\infty} gap^{\rm gi}_{\rm ct}(L,\beta)=0,\qquad
  \limsup_{\beta\to\infty}\beta\,gap^{\rm gi}_{\rm ct}(L,\beta)\le \frac{L}{6\,\sigma_L^2},
  \]
  where `sigma_L^2 = lim_{beta->infinity} Var_mu(f_cycle) > 0` for the gauge-invariant wrapping fundamental Wilson loop `f_cycle(U)=(1/2) Re Tr prod_{k=0}^{L-1} U_{(x+ke_1),1}`. The random-scan gauge-invariant gap satisfies `gap^{gi}_rs=gap^{gi}_ct/(4L^4)` and collapses too. Equivalently the gauge-invariant variance-conservation constant `C^{gi}_var=1/gap^{gi}_ct` obeys `liminf_{beta->infinity} C^{gi}_var/beta >= 6 sigma_L^2/L > 0`.
- **Supporting exact results (`PROVED`).** On `X=SU(2)^{4L^4}` (`dim X=12L^4`), the regular flat stratum `M_reg` (flat connections with noncentral holonomy) is a smooth submanifold of dimension `3L^4+3` and codimension `9L^4-3`; central flat strata have codimension `+6` and are lower order in Laplace asymptotics. The hyperplane center involution `tau: U_{x,1}->-U_{x,1}` for `x_1=0` preserves the Wilson action and Haar measure and flips `f_cycle -> -f_cycle`. Laplace localization on `M_reg` gives positive limiting mass in fixed tubes around regular flat connections and hence `sigma_L^2>0`.
- **Finite exact certificate (`PROVED`).** `checks.py -> checks.log`: **PASS=2296 FAIL=0**, exit code 0, pure Python 3 stdlib, exact rational arithmetic, deterministic, no file reads/network. It certifies rational toron flatness and wrapping holonomies (`L=2,3`), exact `tau` invariance/flip on random non-flat `L=2,3` configurations, `S_e=6U_e^{-1}` and `x_eff=3 beta` at flat links, exact rational Bessel enclosures of `V(3 beta)` (widths `<=3e-41`, `beta V(3 beta)<=1/6`), and corruption controls.
- **Scope.** Actual 4D SU(2) Wilson lattice gauge theory on a finite periodic `L^4` torus, `L>=2`, all finite `beta`, weak-coupling limit `beta->infinity` at fixed `L`, restricted to gauge-invariant functions and single-link heat-bath updates. This closes the gauge-invariant single-link Gibbs/Poincare/spectral-independence branch left open after the raw-link gap collapse. **Not claimed:** continuum construction, infinite-volume limit, mass gap, Clay problem, volume-uniform lower bounds, or any obstruction for block heat-bath/stochastic-localization kernels, cluster/coarse dynamics, or multi-link global moves; all of these remain `OPEN`.
- **Constants.** `V(x)=I_2(2x)/(2x I_1(2x)) <= min(1/4,1/(2x))`; conditional concentration `x_eff=(beta/2)|s_e| <= 3 beta`, with equality `x_eff=3 beta` at flat connections; `limsup_beta beta E[V(x_eff)] <= 1/6`; `limsup_beta beta gap^{gi}_ct <= L/(6 sigma_L^2)`; regular toron dimension `3L^4+3`, codimension `9L^4-3`.
- **One-line summary.** Toron (flat-connection) zero modes make the gauge-invariant single-link heat-bath spectral gap of the actual 4D SU(2) Wilson measure vanish as `1/beta` at weak coupling on every finite periodic torus, closing the gauge-invariant Gibbs-Poincare/spectral-independence branch left open by the raw-link collapse.

---

## 0. Verdict and context

The prior raw-link single-link heat-bath gap collapse used the test function `Re Tr U_e/2`, which is not gauge-invariant: gauge invariance keeps each link marginal Haar with order-one variance while a heat-bath update resamples the link within `O(beta^{-1/2})`. That mode disappears on gauge-invariant observables or after gauge fixing, so the gauge-invariant sector was left open.

Here a second, gauge-invariant slow mode is shown to collapse: the **toron moduli**, i.e. flat connections on the periodic 4-torus with noncentral holonomy. Flat connections have zero Wilson action, so the Gibbs measure retains an `O(1)` density along the 4-dimensional torus of flat moduli. A wrapping fundamental Wilson loop `f_cycle` is gauge-invariant and separates different torons by `O(1)`, hence `Var_mu(f_cycle) -> sigma_L^2>0` as `beta->infinity` at fixed `L`. Yet `f_cycle` depends on each of its `L` links only linearly, and conditional on the other links each link is pinned by six staples with concentration `x_eff<=3 beta`; single-link heat-bath updates therefore change `f_cycle` by conditional standard deviation `O(beta^{-1/2})`. Hence `D_ct(f_cycle)=O_L(beta^{-1})` and `gap^{gi}_ct(L,beta)=O_L(beta^{-1}) -> 0`.

The slow variable is gauge-invariant (a noncontractible cycle holonomy), so gauge fixing does not remove it. The theorem does not prove a mass gap or continuum limit and does not obstruct block/coarse stochastic-localization or spectral-independence schemes using multi-link updates.

---

## 1. Setting

Let `Lambda_L=(Z/LZ)^4`, `L>=2`; links are `e=(x,mu)`, `mu in {0,1,2,3}`, `N=4L^4`. Plaquette holonomy based at `x` in directions `mu<nu` is
\[
U_p=U_{x,\mu}U_{x+e_\mu,\nu}U_{x+e_\nu,\mu}^{-1}U_{x,\nu}^{-1}.
\]
The Wilson action and Gibbs measure are
\[
E(U)=\sum_p\Bigl(1-\frac12\operatorname{Re}\operatorname{Tr}U_p\Bigr)\ge 0,
\qquad
d\mu_{L,\beta}(U)=Z_{L,\beta}^{-1}e^{-\beta E(U)}\prod_e dU_e .
\tag{1.1}
\]
Identify `SU(2)` with unit quaternions `u=(u_0,u_1,u_2,u_3) in S^3`: `U=u_0 I+i(u_1 sigma_1+u_2 sigma_2+u_3 sigma_3)`, so `(1/2)Re Tr U=u_0`; Haar is normalized surface measure on `S^3`. Thus `dim X=3N=12L^4`. A function is gauge-invariant if `f(U^g)=f(U)` for all `g:Lambda_L->SU(2)`, `U^g_{x,\mu}=g(x)U_{x,\mu}g(x+\mu)^{-1}`.

The continuous-time single-link heat-bath generator is `L_ct=sum_e(P_e-I)`, `P_e f=E_mu[f|U_{-e}]`, with Dirichlet form
\[
\mathcal D_{\rm ct}(f)=\sum_e\mathbb E_\mu\operatorname{Var}_\mu(f\mid U_{-e}).
\tag{1.2}
\]
The random-scan kernel `P_rs=N^{-1}sum_e P_e` obeys `I-P_rs=N^{-1}(I-P_ct)`, so its gap on the gauge-invariant subspace `H_inv` is `gap_rs=gap_ct/(4L^4)`.

---

## 2. Exact toron geometry, center symmetry, Laplace localization

### Lemma 1 (flat torons and separating wrapping loop) - `PROVED`

Let `U_* = exp(i theta sigma_3/2) in SU(2)` with `theta=2 pi/(3L)`, and set `U^{(*)}_e=U_*` for every link. Then:
1. Every plaquette holonomy is `I`; `E(U^{(*)})=0`, so `U^{(*)} in M:={E=0}`.
2. The wrapping cycle holonomy around direction 1 is `U_*^L=exp(i pi sigma_3/3)`, hence `f_cycle(U^{(*)})=cos(pi/3)=1/2`.
3. `U^{(*)}` has noncentral holonomy group, i.e. lies in the regular flat stratum `M_reg` below.
4. Rational constant torons are exactly flat: for `q=(3/5,4/5,0,0)`, `f_cycle=q^L` scalar part is `-7/25` at `L=2`, `-117/125` at `L=3`; the identity toron gives `1`.

**Proof.** All four links of a plaquette equal `U_*`, so its holonomy is `U_*U_*U_*^{-1}U_*^{-1}=I`. The cycle product is `U_*^L=exp(i L theta sigma_3/2)=exp(i pi sigma_3/3)`, whose trace is `2 cos(pi/3)=1`; half the trace is `1/2`. Its eigenvalues `e^{+-i pi/3}` are not in `{+-I}`, so its centralizer is a maximal torus `U(1)` and the holonomy group is noncentral. The rational statements are direct quaternion multiplication. `square`

Define the wrapping loop observable (at base `x`, direction 1)
\[
W_1(x)(U)=\prod_{k=0}^{L-1}U_{(x+ke_1),1},\qquad
f(U)=\frac12\operatorname{Re}\operatorname{Tr}W_1(x)(U).
\tag{2.1}
\]
Under periodic gauge transformations, `W_1(x)->g(x)W_1(x)g(x)^{-1}`, so `f` is gauge-invariant.

### Lemma 2 (exact hyperplane center symmetry) - `PROVED`

Define `tau:X->X` by multiplying by the central element `-I` every direction-1 link with `x_1=0`:
\[
(\tau U)_{x,1}=-U_{x,1}\quad(x_1=0),\qquad (\tau U)_{x,\mu}=U_{x,\mu}\quad\text{otherwise}.
\tag{2.2}
\]
Then `tau` is an involution preserving `dU` and `E`; it leaves every plaquette holonomy exactly unchanged and commutes with all gauge transformations. Hence `mu_{L,beta}` is `tau`-invariant and `f(tau U)=-f(U)`. In particular `E_mu[f]=0`, and `tau U^{(*)}` is a regular flat connection with `f=-1/2`.

**Proof.** `-I` is central in `SU(2)`, so `(-U)^{-1}=-U^{-1}`; left multiplication by `-I` preserves Haar measure. A plaquette with no direction-1 edge is unchanged. A plaquette in directions `(1,nu)` based at `y` has its two direction-1 edges both starting with the same coordinate `y_1`. If `y_1=0`, both are replaced by `-U` and `-U^{-1}`; the central factors cancel in the holonomy product. If `y_1!=0`, neither edge changes. Hence every plaquette holonomy and action term is identical. Gauge covariance commutes because `-I` is central. A cycle in direction 1 contains exactly one link with base coordinate `x_1=0`; that link changes sign and the others do not, so `W_1->-W_1` and `f->-f`. Since `E>=0` and `E(tau U^{(*)})=0`, `tau U^{(*)}` is flat; its holonomy is negative of a noncentral element, hence noncentral. `square`

### Lemma 3 (regular flat stratum and Laplace localization) - `PROVED`

Let `M={E=0}` and `M_reg={U in M: H_U not subset {+-I}}`, where `H_U` is the holonomy group. Then:
1. `M_reg` is a smooth submanifold of `X` of dimension `m_L=3L^4+3` and codimension `c_L=12L^4-m_L=9L^4-3`; at every `U in M_reg` the Hessian of `E` restricted to a normal complement of `T_U M_reg` is strictly positive definite.
2. `M_cent=M\\M_reg` is a finite union of smooth strata of dimension `3L^4-3` (codimension `c_L+6`).
3. There exist constants `C<infty` (depending on `L`, not on `beta>=1`) and, for every open `O` with compact closure in `M_reg` and sufficiently small fixed radius `r>0`, constants `c_O,C_O>0` such that
   \[
   c_O\beta^{-c_L/2}\le \int_{N_r(O)}e^{-\beta E(U)}dU\le C_O\beta^{-c_L/2},
   \qquad Z_{L,\beta}\le C\beta^{-c_L/2},
   \tag{2.3}
   \]
   and hence `liminf_{beta->infinity} mu_{L,beta}(N_r(O)) >= c_O/C >0`.

**Proof.**

*Geometry.* The Wilson action is nonnegative real analytic on the compact manifold `X`. Its zero set is exactly the flat connections. A flat connection gives a homomorphism `rho_U:Z^4=pi_1(T^4)->SU(2)` via the four cycle holonomies; since `Z^4` is abelian, its image is abelian, hence contained in a maximal torus `T` or in the center `{+-I}`. Let `G=Map(Lambda_L,SU(2))` be the gauge group (`dim G=3L^4`). For `U in M_reg`, the stabilizer in `G` is the space of covariantly constant gauge transformations, identified with the centralizer `Z_{SU(2)}(H_U)=T` (dimension 1), so gauge orbits have dimension `3L^4-1`. The moduli space `Hom(Z^4,SU(2))/SU(2)` away from central classes is `T^4/W` with `W=Z_2` inversion, an orbifold of dimension 4. Hence `dim M_reg=(3L^4-1)+4=3L^4+3`. For `U in M_cent`, the stabilizer is all of `SU(2)` (dimension 3), gauge orbit dimension `3L^4-3`, and there are finitely many sectors `Hom(Z^4,{+-I})=(Z_2)^4`; thus `dim M_cent=3L^4-3`.

*Hessian.* In exponential coordinates `U_{x,\mu}=U^*_{x,\mu}exp(X_{x,\mu})`, `X_{x,\mu} in su(2)` (`dim X=12L^4`), the second variation of `E` at a flat connection `U^*` is a positive multiple of `sum_p |d_{A^*}X|^2`, with `d_A` the covariant exterior derivative on adjoint-valued 1-cochains. Its kernel consists of covariant harmonic 1-forms on `T^4` in the adjoint bundle. At `U^* in M_reg`, the adjoint bundle splits under the holonomy torus into the trivial real Cartan line and two charged line bundles with nontrivial monodromy along at least one cycle. By Kunneth, the charged line bundles are acyclic (the de Rham complex of `S^1` with a nontrivial flat character is acyclic), while the trivial line contributes `H^1(T^4;R)` of dimension 4. Thus the kernel has dimension `(3L^4-1)+4=3L^4+3=dim M_reg`, exactly the tangent space to `M_reg`, and the Hessian is strictly positive on a normal complement.

*Laplace integral.* Fix `O` compactly in `M_reg` and small fixed `r>0` so exponential coordinates are a diffeomorphism on a tubular neighborhood and the transverse quadratic form is bounded between positive multiples of `||y||^2`. Writing `(s,y)` for tangential coordinate `s in M_reg` and normal coordinate `y in R^{c_L}`, Taylor expansion gives `c_1||y||^2 <= E <= C_1||y||^2` on `N_r(O)`, with Jacobian bounded above and below independently of `beta`. Integrating `y` gives the first two bounds in (2.3) and `Z >= c_O beta^{-c_L/2}`.

For the upper bound on `Z`, cover the regular region by finitely many such tubes. Near a central flat connection `U^*`, the adjoint bundle is trivial: the linear curvature kernel consists of the gauge orbit (`3L^4-3` directions) plus `4*3=12` harmonic adjoint modes. Four Cartan-valued harmonic modes are flat toron directions; the remaining eight charged harmonic modes have zero linear curvature but quadratic curvature, giving quartic action `O(beta |z|^4)` and a volume factor `beta^{-8/4}=beta^{-2}`. The remaining `12L^4-(3L^4-3)-12=9L^4-9` modes are quadratic and contribute `beta^{-(9L^4-9)/2}`. The total central contribution is `O(beta^{-(9L^4-9)/2-2})=O(beta^{-(9L^4-5)/2})=O(beta^{-c_L/2-1})=o(beta^{-c_L/2})`. Outside a fixed tubular neighborhood of `M`, compactness gives `E>=delta>0` and integral `O(e^{-beta delta})`. Hence `Z<=C beta^{-c_L/2}` for all `beta>=1` after enlarging `C`. Dividing the lower bound on `int_{N_r(O)}` by this upper bound gives (2.5). `square`

### Lemma 4 (positive weak-coupling variance of the wrapping loop) - `PROVED`

Fix `L>=2` and `f=f_cycle` from (2.1). Then
\[
\sigma_L^2:=\lim_{\beta\to\infty}\operatorname{Var}_{\mu_{L,\beta}}(f)
\tag{2.4}
\]
exists and is strictly positive. There exist `beta_0(L)<infty` and `c_L'>0` such that `Var_mu(f)>=c_L'>0` for all `beta>=beta_0(L)`.

**Proof.** Standard Laplace asymptotics on the smooth stratum `M_reg` (leading scale proved in Lemma 3; tubular integration gives a smooth positive limiting density on `M_reg`) plus `mu_{L,beta}(X\\setminus N_rho(M))->0` for every fixed `rho>0` (as `E>=delta(rho)>0` outside and `Z>=c beta^{-c_L/2}`) implies that any weak limit `nu_L` on `M_reg` has full support there; the central stratum has relative mass `O(beta^{-1})`. Choose a small open neighborhood `O` of `U^{(*)}` with compact closure in `M_reg` on which `|f-1/2|<1/8`, and let `O'=tau(O)`. By Lemma 2, `mu_{L,beta}(N_r(O'))=mu_{L,beta}(N_r(O))`; Lemma 3 gives `liminf mu(N_r(O)) >= c_O/C >0`. For small `r` the tubes are disjoint and `f^2>=9/64` on both. Since `E_mu[f]=0` by Lemma 2,
\[
\operatorname{Var}_{\mu_{L,\beta}}(f)=\mathbb E_\mu[f^2]
\ge \frac{9}{64}\bigl(\mu(N_r(O))+\mu(N_r(O'))\bigr)
\ge \frac{9}{32}\frac{c_O}{C}>0
\tag{2.5}
\]
for all large `beta`, and the Laplace limit gives `sigma_L^2=Var_{\nu_L}(f)>=9 c_O/(32 C)>0`. `square`

---

## 3. Conditional variance and gap collapse

### Lemma 5 (single-link conditional law and coordinate variance) - `PROVED`

Fix a link `e` and `U_{-e}`. Write the six staples as `W_{p,e} in SU(2)` (products of the other three links of each plaquette containing `e`), so every plaquette term containing `e` is `Re Tr(U_e W_{p,e})`. Let `S_e=sum_{p ni e}W_{p,e}` with quaternion coefficients `s_e in R^4`, and `x_eff=(beta/2)|s_e|`. Then:
1. `mu_e(dU_e|U_{-e})` is proportional to `exp((beta/2)Re Tr(U_e S_e))dU_e`; in quaternions it is a rotation of the central measure `mu_x` on `S^3` with density `Z_x^{-1}exp(2x u_0)du`, `x=x_eff`.
2. `0<=x_eff<=3 beta`, with equality `x_eff=3 beta` whenever `U` is flat.
3. For every unit vector `w in R^4` and `x>=0`,
   \[
   \operatorname{Var}_{\mu_x}(u\cdot w)\le V(x):=\begin{cases}\frac14,&x=0,\\[2pt]\frac{I_2(2x)}{2x I_1(2x)},&x>0,\end{cases}
   \qquad V(x)\le\min\Bigl(\frac14,\frac{1}{2x}\Bigr).
   \tag{3.1}
   \]

**Proof.** Each plaquette term containing `U_e` can be written `(beta/2)Re Tr(U_e W_{p,e})`; their sum is `(beta/2)Re Tr(U_e S_e)`. In quaternions `Re Tr(U_e S_e)=2 u_e.conj(s_e)=|s_e| u_e.v_e` for a unit vector `v_e`; rotations of `S^3` are realized by left/right quaternion multiplication, preserving Haar, giving the rotated `mu_{x_eff}` with `x_eff=(beta/4)*2|s_e|=(beta/2)|s_e|`. Each staple is a unit quaternion and there are six plaquettes containing `e`, so `|s_e|<=6` and `x_eff<=3 beta`; at a flat connection every `W_{p,e}=U_e^{-1}`, so `s_e=6U_e^{-1}`, `|s_e|=6`, `x_eff=3 beta`.

For part 3, Peter-Weyl expansion of `exp(x chi_{1/2})` on `SU(2)` gives, with `r=I_3(2x)/I_1(2x)` and `m=I_2(2x)/I_1(2x)`, `E_{mu_x}[u_0]=m`, `E[u_0^2]=(1+3r)/4`, `E[u_i^2]=(1-r)/4=V(x)` for `i=1,2,3`, using the Bessel recurrence `I_1-I_3=(2/x)I_2`. Turan's inequality `I_2^2>I_1I_3` gives `m^2>r`, so `Var(u_0)=(1+3r)/4-m^2<(1-r)/4=E[u_1^2]=V(x)` for `x>0`. The sign-flip symmetry makes radial and tangential components uncorrelated, so `Var(u.w)=w_0^2 Var(u_0)+|w'|^2 V(x)<=V(x)`. Finally `V(x)=(I_2/I_1)/(2x)<=1/(2x)` because `I_2/I_1<=1`, and `I_2(2x)<=(x/2)I_1(2x)` termwise gives `V(x)<=1/4`. `square`

### Lemma 6 (weak-coupling decay of expected conditional variance) - `PROVED`

For every fixed `L>=2` and any link `e`,
\[
\limsup_{\beta\to\infty}\ \beta\,\mathbb E_{\mu_{L,\beta}}\bigl[V(x_{\rm eff}(U_{-e}))\bigr]\ \le\ \frac16.
\tag{3.2}
\]

**Proof.** For `eta in (0,1)` let `M_eta={U: |s_e(U_{-e})|>=6-eta for every link e}`. At every flat connection `s_e=6U_e^{-1}`, so `M subset M_eta`; `M_eta` contains a fixed open neighborhood of compact `M`, hence `delta_eta:=inf_{U not in M_eta}E(U)>0`. Fix `U^{(0)} in M` and write `U=U^{(0)}exp(beta^{-1/2}Y)` in a fixed ball `|Y|<=r_0`. Since `E` is smooth, nonnegative and vanishes at `U^{(0)}`, `E(U)<=C_0|Y|^2` there and Haar Jacobian is bounded below by `c_0>0`, so
\[
Z_{L,\beta}\ge c_1\beta^{-3N/2}.
\tag{3.3}
\]
Outside `M_eta`, `e^{-beta E}<=e^{-beta delta_eta}`, hence
\[
\mu_{L,\beta}(M_\eta^c)\le C_2\beta^{3N/2}e^{-\beta\delta_\eta}\longrightarrow 0.
\tag{3.4}
\]
On `M_eta`, `x_eff>=beta(6-eta)/2`, so `V(x_eff)<=1/[beta(6-eta)]`; on `M_eta^c`, `V<=1/4`. Therefore
\[
\mathbb E[V(x_{\rm eff})]\le\frac{1}{\beta(6-\eta)}+\frac14\mu_{L,\beta}(M_\eta^c).
\]
Multiply by `beta`, take `beta->infinity` using (3.4), then let `eta->0`. `square`

### Theorem 1 (gauge-invariant single-link Gibbs gap collapse) - `PROVED`

Let `L>=2` and `mu_{L,beta}` be the actual 4D SU(2) Wilson Gibbs measure (1.1). Then `gap^{gi}_ct(L,beta)>0` for each finite `beta`, and for every fixed `L>=2`,
\[
\lim_{\beta\to\infty}gap^{\rm gi}_{\rm ct}(L,\beta)=0,
\qquad
\limsup_{\beta\to\infty}\beta\,gap^{\rm gi}_{\rm ct}(L,\beta)\le\frac{L}{6\,\sigma_L^2},
\tag{3.5}
\]
with `sigma_L^2>0` from Lemma 4. For random-scan updates,
\[
gap^{\rm gi}_{\rm rs}(L,\beta)=\frac{gap^{\rm gi}_{\rm ct}(L,\beta)}{4L^4}\longrightarrow 0,
\qquad
\limsup_{\beta\to\infty}\beta\,gap^{\rm gi}_{\rm rs}(L,\beta)\le\frac{1}{24L^3\sigma_L^2}.
\tag{3.6}
\]
Equivalently `C^{gi}_var(L,beta)=1/gap^{gi}_ct(L,beta)` diverges as `beta->infinity` at every fixed `L>=2` with `liminf_beta C^{gi}_var/beta >= 6 sigma_L^2/L >0`.

**Proof.** Fix `L>=2` and let `f=f_cycle` from (2.1). By Lemma 2 `E_mu[f]=0`, and by Lemma 4 `Var_mu(f)>=c_L'>0` for `beta>=beta_0(L)`. In the Dirichlet form (1.2), a link `e` not on the cycle gives `Var_mu(f|U_{-e})=0`. If `e` is a cycle link, cyclically write `W_1(x)=U_e M_e` with `M_e` depending only on other links; then `f(U)=(1/2)Re Tr(U_e M_e)=<u_e,m_e>` for a unit vector `m_e` determined by `U_{-e}`. By Lemma 5, conditional on `U_{-e}`, `Var_mu(f|U_{-e})<=V(x_eff)`. There are `L` cycle links, so
\[
\mathcal D_{\rm ct}(f)=\sum_{e\in\text{cycle}}\mathbb E_\mu\operatorname{Var}_\mu(f\mid U_{-e})
\le L\,\mathbb E_{\mu_{L,\beta}}[V(x_{\rm eff})].
\tag{3.7}
\]
By the variational definition of the gap on `H_inv`, (3.7), (3.2) and Lemma 4,
\[
gap^{\rm gi}_{\rm ct}(L,\beta)\le\frac{\mathcal D_{\rm ct}(f)}{\operatorname{Var}_\mu(f)}
\le\frac{L\,\mathbb E[V(x_{\rm eff})]}{c_L'}
\]
for `beta>=beta_0(L)`, and `Var_mu(f)->sigma_L^2>0`; taking `beta->infinity` gives (3.5). The random-scan identity gives (3.6). `square`

### Corollary 2 (exact obstruction to the gauge-invariant single-link Gibbs/spectral-independence route) - `PROVED`

On the actual 4D SU(2) Wilson measure on every periodic `L^4` torus (`L>=2`):
1. **No `beta`-uniform gauge-invariant variance-conservation inequality.** No `epsilon>0`, `beta_0<infty` can satisfy `sum_e E_mu Var_mu(f|U_{-e}) >= epsilon Var_mu(f)` for all gauge-invariant `f` and all `beta>=beta_0`; this would mean `gap^{gi}_ct>=epsilon`, contradicting Theorem 1.
2. **No `beta`-uniform gauge-invariant single-link Poincare/LSI constant.** A gauge-invariant Poincare inequality `Var_mu(f)<=C D_ct(f)` with `beta`-uniform `C<infty` would imply `gap^{gi}_ct>=1/C>0`, contradicted by Theorem 1; the same holds for any gauge-invariant log-Sobolev inequality uniform in `beta` (which implies Poincare).
3. **Gauge fixing does not remove the slow mode.** `f_cycle` is gauge-invariant, and the toron flat directions are gauge-invariant moduli of the zero set of the gauge-invariant action, separated by the gauge-invariant trace `f_cycle`. Hence the collapse is not a gauge-orbit artifact and survives any gauge fixing that represents gauge-invariant observables.

---

## 4. Certified computation

`checks.py` is pure Python 3 stdlib, deterministic (fixed seeds), exact `fractions.Fraction` arithmetic in every assertion, reads no files and uses no network. `checks.log` ends `SUMMARY PASS=2296 FAIL=0`, `rc=0`.

| Section | Checked | Result |
|---|---|---|
| A | Rational unit quaternions, associativity/inverse samples | all PASS |
| B | `L=2,3`: `6L^4` plaquettes, each link in 6 plaquettes, action 0 and every plaquette `I` for constant `q=(3/5,4/5,0,0)` and identity; cycle holonomy `q^L`; `f(q^L)=-7/25` (`L=2`), `-117/125` (`L=3`); `tau`-flipped toron flat with `f->-f`; gauge invariance on 4 gauged trials each `L` | all PASS |
| C | `L=2,3` random non-flat rational configs: `tau` preserves action exactly, fixes every plaquette holonomy exactly, flips cycle trace exactly, is an involution, flips shifted cycles | all PASS |
| D | At flat `q`-toron: every link has 6 incident staples, `S_e=6U_e^{-1}`, `|s_e|^2=36`, `x_eff/beta=3` | all PASS |
| E | Exact rational Bessel enclosures for `I_1,I_2,I_3` at `x=3 beta` (`beta=1/4,1/2,1,2,4,10`): recurrence overlap, Turan, variance ordering, `V<=1/(2x)`, `V<=1/4`, `beta V<=1/6`, width `<10^-30` | all PASS |
| F | Corruption controls: wrong `1/(4x)` bound rejected; dropped positive Bessel term breaks lower enclosure; wrong `x_eff=2beta` detected; corrupted toron non-flat | all PASS |

Certified `V(3 beta)` table (decimals from exact rational brackets):

| `beta` | `x=3 beta` | `V_low` | `V_high` | width | `1/(6 beta)` | `beta*V_high` |
|---:|---:|---:|---:|---:|---:|---:|
| `1/4` | `3/4` | 0.2294293380458406 | 0.2294293380458406 | `1.17e-41` | 0.6666666666666667 | 0.05735733451146016 |
| `1/2` | `3/2` | 0.1893078831024221 | 0.1893078831024221 | `2.34e-42` | 0.3333333333333333 | 0.09465394155121107 |
| `1` | `3` | 0.1271210126248653 | 0.1271210126248653 | `1.41e-43` | 0.1666666666666667 | 0.1271210126248653 |
| `2` | `6` | 0.07315409404739476 | 0.07315409404739476 | `2.18e-46` | 0.0833333333333333 | 0.1463081880947895 |
| `4` | `12` | 0.03909082370200248 | 0.03909082370200248 | `2.00e-51` | 0.0416666666666667 | 0.1563632948080099 |
| `10` | `30` | 0.01625176569803233 | 0.01625176569803233 | `2.68e-67` | 0.0166666666666667 | 0.1625176569803233 |

Rational toron holonomies (`q=3/5+4i/5` scalar parts): `L=2: -7/25`, `L=3: -117/125`, `L=4: -527/625`, `L=5: -237/3125`, `L=6: 11753/15625`. Dimensions logged for `L=2,3`: `(dim X,dim M_reg,codim)=(192,51,141)` and `(972,246,726)`.

---

## 5. What remains `OPEN`

1. **Actual 4D SU(2) Wilson existence, mass gap, continuum and Clay problem:** `OPEN`; this report is a finite-volume weak-coupling obstruction for one dynamics class.
2. **Block/coarse stochastic-localization, spectral-independence, cluster/Poincare kernels:** `OPEN`; the theorem uses single-link heat-bath updates and says nothing about multi-link, block, or global resampling kernels or localization tilts.
3. **Volume-uniform (`L`-uniform) lower bounds and thermodynamic/continuum limits:** `OPEN`; the bound is at fixed `L>=2` with constant `L/(6 sigma_L^2)`.
4. **Gauge-fixed formulations with non-single-link kernels:** `OPEN`; for single-link heat bath and gauge-invariant observables the toron slow mode is unaffected by gauge fixing.
5. **Matching weak-coupling lower bounds, exact `sigma_L^2`, and multi-plaquette local heat-bath spectra:** `OPEN`.

---

**Final status line.** Gauge-invariant single-link Gibbs/Poincare route on actual 4D SU(2) Wilson `L^4` torus (`L>=2`): `PROVED` sharp weak-coupling obstruction via toron zero modes, `gap^{gi}_ct(L,beta)->0`, `limsup beta*gap^{gi}_ct<=L/(6 sigma_L^2)`, `sigma_L^2>0`, certificate 2296 PASS / 0 FAIL. Non-single-link kernels, volume-uniform/continuum bounds, actual 4D Wilson existence, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
