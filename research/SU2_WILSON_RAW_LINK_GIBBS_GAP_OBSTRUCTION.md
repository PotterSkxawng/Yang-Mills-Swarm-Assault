# Raw-Link Gibbs Spectral-Gap Collapse for Actual 4D SU(2) Wilson: A Weak-Coupling Obstruction to Spectral Independence and Stochastic-Localization Proofs

## Integrator card

- **Exact claim / label:** `PROVED` - for the actual 4D SU(2) Wilson Gibbs measure on every periodic `L^4` torus (`L>=2`, standard Wilson action), the continuous-time single-link heat-bath Glauber chain has spectral gap `gap_ct(L,beta) <= 1` for all `beta>=0` (equality at `beta=0`), and at fixed `L` it collapses at weak coupling: `gap_ct(L,beta) -> 0` as `beta -> infinity`, with the quantitative bound `limsup_{beta->infinity} beta * gap_ct(L,beta) <= 2/3`. Equivalently the raw-link Poincare / coordinate variance-conservation constant `C_var = 1/gap_ct` diverges at least linearly in `beta` and has no weak-coupling-uniform bound. The random-scan chain gap satisfies `gap_rs = gap_ct/(4L^4)`, equals `1/(4L^4)` exactly at `beta=0`, and also collapses.
- **Supporting exact theorem / label:** `PROVED` - every single-link conditional law is a von Mises-Fisher law on `SU(2)=S^3` with effective central parameter `x_eff = beta*|S_e|/2 <= 3 beta` (six staples, `|S_e|<=6`), and the conditional variance of every linear coordinate is bounded by the exact function `V(x)=I_2(2x)/(2x I_1(2x)) <= min(1/4, 1/(2x))`, using SU(2) character fusion and Turan's inequality `I_2^2>I_1 I_3`.
- **Scope:** Actual 4D SU(2) Wilson lattice gauge theory on a finite periodic torus in the raw-link (gauge-unfixed) configuration space, all `L>=2`, all finite `beta`; the weak-coupling statement is a finite-volume asymptotic theorem. **Not claimed:** gauge-fixed or gauge-invariant-sector gap bounds, infinite-volume limits, continuum existence, mass gap, or any resolution of the Clay problem; these remain `OPEN`.
- **Constants:** `V(x)=I_2(2x)/(2x I_1(2x))`, `V(0)=1/4`, `V(x)<=min(1/4,1/(2x))`; `x_eff<=3 beta`; `gap_ct<=4 E[V(x_eff)]<=1`; `limsup beta*gap_ct<=2/3`; `gap_rs=gap_ct/(4L^4)<=1/(4L^4)`, exact `=1/(4L^4)` at `beta=0`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `CLAIM.md` (checks published alongside as `research/SU2_Wilson_Gibbs_gap_checks.py` and `.log`).
- **One-line public summary:** Exact weak-coupling obstruction: the raw-link heat-bath Gibbs sampler for 4D SU(2) Wilson has spectral gap vanishing at least as `1/beta` at fixed finite torus volume, so no raw-link spectral-independence or Gibbs-Poincare proof can be uniform through weak coupling; gauge fixing or gauge-invariant dynamics is structurally required.
- **Opening exploited:** the prior stochastic-localization/Hessian obstacle map (O3 gauge zero modes, O7 pinning-vs-cube chain), the single-plaquette Peter-Weyl/Bessel heat-bath kernel (C25-04), the variance-conservation/spectral-independence mechanism, and the weak-coupling Dobrushin row-sum analysis.
- **Ledger item moved:** C19-L2 (Stochastic localization/spectral independence/Gibbs dynamics route) moves from `OPEN` to `PROVED` sharp obstruction for the raw-link Gibbs/Poincare/spectral-independence formulation; gauge-invariant/continuum sub-targets remain `OPEN` with an explicit reduced target.

---

## 0. Verdict and relation to the campaign ledger

The stochastic-localization / spectral-independence / Gibbs-dynamics route to actual 4D SU(2) Wilson needs a dynamics or variance-conservation inequality uniform through the weak-coupling regime where the continuum limit is taken. This report proves an exact obstruction on the actual Wilson measure itself, not merely on a toy model:

> On every finite periodic `L^4` torus (`L>=2`), the continuous-time single-link heat-bath Glauber chain on raw link variables has spectral gap `gap_ct(L,beta)` tending to `0` as `beta -> infinity` at fixed `L`, with `beta*gap_ct(L,beta) <= 2/3 + o(1)`. At `beta=0` the gap equals `1` exactly. Consequently the coordinate variance-conservation constant `C_var=1/gap_ct` is at least `(3/2)beta` asymptotically and cannot be bounded uniformly in `beta` on raw links.

The mechanism is exact and gauge-theoretic: gauge invariance makes every single link marginally Haar (`Var(Re Tr U_e/2)=1/4` for all `beta`), so the gauge-orbit orientation mode has order-one variance even at arbitrarily weak coupling, while its single-link heat-bath conditional law concentrates on `S^3` with parameter of order `beta`. The Gibbs sampler therefore relaxes that mode only on the `beta` time scale. This is the quantitative raw-link form of obstacle O3 in the prior localization-obstacle audit (gauge zero modes and failure of quadratic localization controls on `S^3`), and it rules out any version of the spectral-independence/Poincare implication that is required to hold uniformly in `beta` before gauge fixing.

The result is not a no-go for the full Clay problem and is not presented as one. It identifies the exact point at which the route must change: after gauge fixing, or on gauge-invariant observables only, and with a new argument replacing raw-link variance conservation. The remaining input is stated in Section 6.

---

## 1. Setting and conventions

Let `Lambda_L = (Z/LZ)^4` with `L>=2`, oriented links `e=(x,mu)`, link variables `U_e in SU(2)` with normalized Haar measure `dU`, and plaquette holonomy `U_p` (oriented product of its four links). There are `N=4L^4` links. The Wilson action and Gibbs measure are

\[
E(U)=\sum_{p}\Bigl(1-\frac12\operatorname{Re}\operatorname{Tr}U_p\Bigr)\ge 0,
\qquad
d\mu_{L,\beta}(U)=Z_{L,\beta}^{-1}e^{-\beta E(U)}\prod_e dU_e ,
\tag{1.1}
\]

so a single plaquette has weight `exp((beta/2) Re Tr U_p)`. At `beta=0`, `mu_{L,0}` is product Haar on `SU(2)^N`. We identify `SU(2)` with unit quaternions `u=(u_0,u_1,u_2,u_3) in S^3` via `U=u_0 I+i(u_1 sigma_1+u_2 sigma_2+u_3 sigma_3)`; then `Re Tr U = 2u_0`. For two unit quaternions, `Re Tr(UW)=2(u_0w_0-u.w)`. Haar on `SU(2)` is normalized surface measure on `S^3`, so `E_haar[u_0^2]=1/4`.

**Dynamics.** The continuous-time single-link heat-bath Glauber dynamics has independent rate-1 Poisson clocks on each link; when the clock of `e` rings, `U_e` is replaced by an independent sample from its conditional law given `U_{-e}`. Its generator is `L = sum_e (P_e - I)` where `P_e f(U)=E_mu[f | U_{-e}]`. With Dirichlet form

\[
\mathcal D_{\rm ct}(f)=\sum_{e}\mathbb E_\mu\operatorname{Var}_\mu(f\mid U_{-e}),
\tag{1.2}
\]

the spectral gap is `gap_ct = inf_{Var(f)>0} D_ct(f)/Var(f)`, the best constant in the Poincare inequality `Var(f) <= gap_ct^{-1} D_ct(f)`. The random-scan discrete-time chain `P_rs = N^{-1} sum_e P_e` satisfies `I-P_rs = N^{-1}(I-P_ct)` at the generator level, hence

\[
gap_{rs} = gap_{ct}/N = gap_{ct}/(4L^4).
\tag{1.3}
\]

We define the coordinate variance-conservation constant `C_var := 1/gap_ct` (provided `gap_ct>0`, which holds on compact `SU(2)^N` with continuous positive density).

---

## 2. Single-link geometry and conditional law

### Lemma 1 (exact Haar marginal) - `PROVED`

For every `L>=2` and `beta>=0`, the marginal law of any fixed link `U_e` under `mu_{L,beta}` is normalized Haar measure on `SU(2)`. Consequently `E_mu[u_0(U_e)]=0`, `E_mu[u_0(U_e)^2]=1/4`, and `Var_mu(u_0(U_e))=1/4`.

**Proof.** Fix link `e=(x,mu)` and let `g in SU(2)` act as the local gauge transformation at vertex `x` only: `U_{x,mu} -> g U_{x,mu}` and `U_{x-mu,mu} -> U_{x-mu,mu} g^{-1}`, all other links unchanged (for `L>=2` the two endpoints of `e` are distinct). Every plaquette holonomy is either unchanged or conjugated by `g`, so `Re Tr U_p` and `E` are invariant. Under this transformation the marginal of `U_e` is averaged over left multiplication by independent Haar `g`, which is exactly Haar on `SU(2)`; invariance of the measure makes this the actual marginal. The `S^3` coordinate moments follow from `Re Tr U=2u_0` and Haar rotation invariance (`E_haar[u_i^2]=1/4`). `square`

### Lemma 2 (exact conditional normal form) - `PROVED`

Fix a link `e` and its complement `U_{-e}`. Put

\[
S_e(U_{-e})=\sum_{p\ni e} W_{p,e}\in M_2(\mathbb C),
\tag{2.1}
\]

where `W_{p,e} in SU(2)` is the product of the other three links of plaquette `p` (with inverse where orientation requires), so that `Re Tr U_p = Re Tr(U_e W_{p,e})`. There are exactly `6` plaquettes containing `e` in `4` dimensions. Then

\[
\mu_e(dU_e\mid U_{-e}) \propto \exp\Bigl(\frac{\beta}{2}\operatorname{Re}\operatorname{Tr}(U_e S_e)\Bigr)dU_e .
\tag{2.2}
\]

Let `s_e=(s_0,s_1,s_2,s_3) in R^4` be the quaternion coordinate vector of the complex matrix `S_e` (writing `S_e=s_0 I+i s.sigma`), and put `rho_e=2|s_e|`. Then `rho_e<=12`, the exponent equals `(beta/4) rho_e * <u_e,v_e>` for a unit vector `v_e in S^3`, and the conditional law is the rotated central law `mu_{x_eff}` with

\[
x_{\rm eff}=\frac{\beta}{4}\rho_e=\frac{\beta}{2}|s_e|\in[0,3\beta].
\tag{2.3}
\]

**Proof.** For any `SU(2)` matrix `U_e^{-1}=U_e^*`, `Re Tr(U_e^{-1}A)=Re Tr(U_e A^{-1})`, so every plaquette term containing `e` can be written `Re Tr(U_e W_{p,e})` with `W_{p,e} in SU(2)`. Hence the conditional density is `exp((beta/2) Re Tr(U_e S_e))`. In quaternion coordinates, `Re Tr(U_e W)=2(u_0 w_0-u.w)`, so for `S_e` with quaternion coefficients `s`, `Re Tr(U_e S_e)=2 u.(s_0,-s vec)=2 u . conj(s)`. Therefore `(beta/2) Re Tr(U_e S_e)= beta u.conj(s) = (beta/2)|s| u.v` with `v=conj(s)/|s|` when `s!=0` (and Haar when `s=0`). Since each of the six `W_{p,e}` is a unit quaternion, `|s_e|<=6` by the triangle inequality, so `rho_e=2|s_e|<=12` and `x_eff=(beta/2)|s_e|<=3 beta`. Finally, `SO(4)` is transitive on `S^3` and every rotation is realized by left/right quaternion multiplication (the adjoint action of `SU(2) x SU(2)`), which preserves Haar; after rotation the density is proportional to `exp(2 x_eff u_0)=exp(x_eff chi_{1/2}(U))`, by definition `mu_{x_eff}`. `square`

---

## 3. Exact conditional covariance bound

For `x>=0`, let `mu_x` be the central probability measure on `SU(2)` with density `Z_x^{-1} exp(x chi_{1/2}(U)) dU`; equivalently on quaternions `dmu_x(u) proportional to exp(2x u_0) du`. Write `I_n` for the modified Bessel function `I_n(2x)` with argument suppressed in subscripts below.

### Lemma 3 (coordinate variance and Turan bound) - `PROVED`

For `u~mu_x` and any unit vector `w in S^3`,

\[
\operatorname{Var}_{\mu_x}(\langle u,w\rangle)\le V(x):=
\begin{cases}
\dfrac14, & x=0,\\[4pt]
\dfrac{I_2(2x)}{2x\,I_1(2x)}, & x>0.
\end{cases}
\tag{3.1}
\]

Moreover, for all `x>=0`,

\[
V(x)\le \min\Bigl(\frac14,\frac{1}{2x}\Bigr)\quad(x>0),\qquad V(0)=\frac14,\qquad V(x)<\frac14\quad(x>0),
\tag{3.2}
\]

and `V(x)->0` as `x->infinity`.

**Proof.** Let `m=E_mu_x[u_0]`, `r=E_mu_x[u_0^2]`. The SU(2) character expansion `exp(x chi_{1/2})=sum_j c_j(x) chi_j` has `c_j(x)=(2j+1)I_{2j+1}(2x)/x` and `c_0(x)=I_1(2x)/x`, so Peter-Weyl orthogonality (single-plaquette heat-bath result C25-04, independently re-derived from the Bessel series here) gives `E_mu_x[chi_j]=c_j/c_0=(2j+1)I_{2j+1}(2x)/I_1(2x)`. Hence, with `chi_{1/2}(U)=2u_0`,

\[
m=\frac{I_2(2x)}{I_1(2x)}>0,
\qquad
\mathbb E_{\mu_x}[u_0^2]=\frac14\Bigl(1+3\frac{I_3(2x)}{I_1(2x)}\Bigr),
\qquad
\mathbb E_{\mu_x}[u_i^2]=\frac14\Bigl(1-\frac{I_3(2x)}{I_1(2x)}\Bigr)\quad(i=1,2,3).
\tag{3.3}
\]

Here the first equality uses `chi_{1/2}(U)=2u_0` and `E[chi_{1/2}]=2 I_2/I_1`; the second uses `chi_{1/2}^2=chi_0+chi_1` (checked exactly in `checks.py` section A) and `E[chi_1]=3 I_3/I_1`; the third uses `u_0^2+u_1^2+u_2^2+u_3^2=1` and rotation invariance. The Bessel recurrence `I_1(z)-I_3(z)=(4/z)I_2(z)` at `z=2x` gives `1-I_3/I_1=(2/x)I_2/I_1=2m/x`, hence

\[
\mathbb E_{\mu_x}[u_1^2]=\frac{m}{2x}=\frac{I_2(2x)}{2x I_1(2x)}=V(x).
\tag{3.4}
\]

Turan's inequality `I_2(2x)^2>I_1(2x)I_3(2x)` for `x>0` gives `m^2>I_3/I_1`. Therefore

\[
\operatorname{Var}_{\mu_x}(u_0)=\mathbb E[u_0^2]-m^2
=\frac{1-I_3/I_1}{4}-m^2
<\frac{1-I_3/I_1}{4}=\mathbb E_{\mu_x}[u_1^2],
\tag{3.5}
\]

so the radial variance is strictly smaller than the tangential variance for `x>0` (equal to `1/4` at `x=0`). By the sign-flip symmetry `(u_0,u_1,u_2,u_3)->(u_0,-u_1,-u_2,-u_3)` of `mu_x`, `E[(u_0-m)u_i]=0`; hence for `w=(w_0,w_1,w_2,w_3)`,

\[
\operatorname{Var}_{\mu_x}(\langle u,w\rangle)
=w_0^2\operatorname{Var}(u_0)+(1-w_0^2)\mathbb E[u_1^2]
\le \mathbb E[u_1^2]=V(x).
\tag{3.6}
\]

For the bounds: `m=E[u_0]<=1` gives `V=m/(2x)<=1/(2x)`. Termwise comparison of positive Bessel series,

\[
I_2(2x)=\sum_{k\ge0}\frac{x^{2k+2}}{k!(k+2)!}
\le \sum_{k\ge0}\frac{x^{2k+2}}{2\,k!(k+1)!}
=\frac{x}{2}I_1(2x),
\tag{3.7}
\]

because `1/(k+2)! <= 1/(2(k+1)!)` for all `k>=0`, with strict inequality for `k>=1`; thus `m<=x/2` and `V=m/(2x)<=1/4`, strictly for `x>0`. Finally `V(x)<=1/(2x)->0`. `square`

(At `x=0`, `mu_0` is Haar and `E[u_1^2]=1/4`; `m/(2x)->1/4` as `x->0` by the series limits.)

---

## 4. Main theorem: raw-link Gibbs spectral-gap collapse

### Theorem 1 (gap upper bound and weak-coupling collapse) - `PROVED`

Let `mu_{L,beta}` be the actual 4D SU(2) Wilson Gibbs measure (1.1) on the periodic `L^4` torus with `L>=2`. Let `gap_ct(L,beta)` and `gap_rs(L,beta)` be the spectral gaps of the continuous-time and random-scan single-link heat-bath chains. Then for all `beta>=0`,

\[
0\le gap_{\rm ct}(L,\beta)\le 4\,\mathbb E_{\mu_{L,\beta}}\bigl[V(x_{\rm eff}(U_{-e_0}))\bigr]\le 1,
\tag{4.1}
\]

with equality `gap_ct(L,0)=1` at `beta=0`, and at fixed `L`,

\[
\lim_{\beta\to\infty}gap_{\rm ct}(L,\beta)=0,
\qquad
\limsup_{\beta\to\infty}\beta\,gap_{\rm ct}(L,\beta)\le\frac23.
\tag{4.2}
\]

For the random-scan chain, `gap_rs(L,beta)=gap_ct(L,beta)/(4L^4)`, so `gap_rs(L,0)=1/(4L^4)` exactly and

\[
\lim_{\beta\to\infty}gap_{\rm rs}(L,\beta)=0,
\qquad
\limsup_{\beta\to\infty}\beta\,gap_{\rm rs}(L,\beta)\le\frac{1}{6L^4}.
\tag{4.3}
\]

In particular the coordinate variance-conservation constant `C_var(L,beta)=1/gap_ct(L,beta)` is unbounded as `beta->infinity` at every fixed `L>=2`; quantitatively `liminf_{beta->infinity} C_var(L,beta)/beta >= 3/2`.

**Proof.** Fix a link `e_0` and take `f(U)=u_0(U_{e_0})=Re Tr(U_{e_0})/2`. By Lemma 1, `Var_mu(f)=1/4` for every `beta,L`. By (1.2), `D_ct(f)=sum_e E Var_mu(f|U_{-e})`. For `e!=e_0`, `f` does not depend on `U_e`, so `Var_mu(f|U_{-e})=0` identically. For `e=e_0`, Lemma 2 identifies the conditional law as a rotated `mu_{x_eff}` with `x_eff=(beta/2)|s_{e_0}| in [0,3 beta]`, and Lemma 3 gives `Var_mu(f|U_{-e_0})<=V(x_eff)` for every neighbor configuration. Therefore

\[
gap_{\rm ct}=\inf_{g}\frac{\mathcal D_{\rm ct}(g)}{\operatorname{Var}(g)}
\le \frac{\mathcal D_{\rm ct}(f)}{\operatorname{Var}(f)}
\le\frac{\mathbb E[V(x_{\rm eff})]}{1/4}
=4\,\mathbb E[V(x_{\rm eff})]\le 4\cdot\frac14=1.
\tag{4.4}
\]

At `beta=0`, the measure is product Haar and the generator is the sum of `N` independent coordinate resampling operators, so `gap_ct(L,0)=1` (for product Haar, `P_e` has eigenvalue `0` on every nonconstant single-coordinate function and `D_ct(f)=N Var(f)` on linear single-link functions; more generally the generator decomposes as a sum of `N` commuting `L^2` orthogonal projections with common kernel constants, giving gap `1`). This also matches `4V(0)=1`.

For the weak-coupling limit, fix `L>=2`. The compact configuration space `X=SU(2)^N` is finite-dimensional and `E>=0` is smooth with zero set

\[
M=\{U\in X: U_p=I\text{ for every plaquette }p\}
\]

(the flat connections). On `M`, for every link `e`, all six staples `W_{p,e}` equal `U_e^{-1}`; hence `S_e=6U_e^{-1}`, `|s_e|=6`, `rho_e=12`, and `x_eff(U_{-e})=3 beta`. For `eta in (0,1)`, define the open neighborhood condition

\[
M_\eta=\{U\in X: |s_e(U_{-e})|\ge 6-\eta\quad\text{for all links }e\}.
\]

Since `E` is continuous and `M` is compact, `M_\eta` contains a neighborhood of `M`; by compactness, `delta:=inf_{U\notin M_\eta}E(U)>0`. (If `M_\eta` is not closed, apply the argument to `M_{eta}` with an interior tube; more explicitly choose `eta'>eta` and use compactness of `{U: |s_e|<=6-eta' ...}`.) On `M_\eta`, `x_eff>=beta(6-\eta)/2>0` for `beta>0`, so Lemma 3 gives

\[
V(x_{\rm eff})\le\frac{1}{2x_{\rm eff}}
\le\frac{1}{\beta(6-\eta)}.
\tag{4.5}
\]

Outside `M_\eta`, `V<=1/4`. To bound the bad probability, choose a coordinate ball around any flat connection `U^{(0)} in M`: write `U_e=U^{(0)}_e exp(β^{-1/2}Y_e)` with `Y_e` in the Lie algebra `su(2)` (`3N` real coordinates) restricted to a fixed small ball `|Y|<=r_0`. For small `r_0`, `beta E(U)<=C |Y|^2` uniformly (since the curvature is linear in `Y/√β` and `1-ReTr` is quadratic near identity), and the Haar Jacobian of the exponential map is bounded below and above on this ball. Hence

\[
Z_{L,\beta}=\int_X e^{-\beta E(U)}dU
\ge e^{-C r_0^2}\,\operatorname{vol}(\{|Y|\le r_0\})\,\beta^{-3N/2}
\ge c_1\beta^{-3N/2}
\tag{4.6}
\]

for constants `c_1>0` independent of `beta>=1`. On the bad set, `e^{-beta E}<=e^{-beta delta}`, so

\[
\mu_{L,\beta}(M_\eta^c)
\le \frac{e^{-\beta\delta}\operatorname{vol}(X)}{Z_{L,\beta}}
\le c_2\beta^{3N/2}e^{-\beta\delta}\longrightarrow 0
\quad(\beta\to\infty).
\tag{4.7}
\]

Consequently,

\[
\mathbb E[V(x_{\rm eff})]
\le \frac{1}{\beta(6-\eta)}+\frac14\mu_{L,\beta}(M_\eta^c),
\tag{4.8}
\]

and (4.4) gives `limsup_{beta->infty} beta*gap_ct <= 4/(6-eta)` for every `eta>0`; letting `eta->0` yields (4.2). Together with (1.3) this gives (4.3) and the divergence of `C_var`. `square`

### Remark 1 (equality and strictness at `beta=0`)

At `beta=0` the bound `gap_ct<=1` is an equality, as verified algebraically in `checks.py` section D and by the product-Haar spectrum. For every finite `beta>0`, `s_e=0` has probability zero and `V(x)<1/4` for `x>0`, so the inequality `gap_ct<1` is strict; however strictness alone is not uniform in `beta`, and Theorem 1 supplies the quantitative collapse.

### Remark 2 (why the random-scan factor `1/N` is not the main point)

The exact `1/N` factor in `gap_rs=gap_ct/N` is the standard random-scan normalization also present for product measures; the obstruction in Theorem 1 is the collapse of the continuous-time/spectral-independence quantity `gap_ct` itself as `beta->infinity`, not merely the `1/(4L^4)` volume factor. At `beta=0`, `gap_ct=1` and `gap_rs=1/N`; at fixed `L` and `beta->infinity`, `gap_ct` goes to zero.

---

## 5. Consequences for spectral independence and stochastic localization

1. **Variance-conservation formulation.** For a probability measure on a product space, the coordinate pinning/variance-conservation inequality `sum_e E Var(f|X_{-e}) >= epsilon Var(f)` for all `f` is equivalent to `gap_ct >= epsilon`, i.e. `epsilon <= 1/C_var`. Theorem 1 proves `1/C_var <= 4E[V] <= 2/(3 beta)(1+o(1))` on the actual 4D SU(2) Wilson measure at every fixed `L>=2`. Hence any spectral-independence bound whose proof implies a `beta`-uniform variance-conservation constant on raw links is impossible already at finite volume. This is an exact obstruction, not a gap in a proof attempt.

2. **Raw-link Poincare/Gibbs-dynamics formulation.** Any route that obtains a mass-gap or continuum estimate via a raw-link Gibbs Poincare/LSI inequality with constant uniform in `beta` and `L` cannot succeed at weak coupling: `gap_ct(L,beta)->0` as `beta->infinity` for each fixed `L`. The failure is caused by the exact gauge-orbit zero mode: single-link marginals are fixed Haar and do not concentrate as `beta->infinity`, while local heat-bath updates move each link only by `O(beta^{-1/2})`.

3. **Relation to the prior localization obstacles.** The prior obstacle audit records that Euclidean stochastic localization on compact `SU(2)^E` has no `t`-curvature floor (O1), no log-concavity (O2), gauge zero modes (O3), and that a localization scheme on links does not compare to the cube-resampling chain (O7). Theorem 1 makes O3 quantitative on the actual Wilson Gibbs sampler: the raw-link Gibbs gap itself collapses at weak coupling, so the pinning/variance-conservation hypothesis of the Chen-Eldan framework cannot hold uniformly on raw links. The exact mixed-Hessian invariance (O4, Lemma 3.1 of that audit) remains an independent obstruction to the direct Eldan tilt on coarse block laws.

4. **What is *not* obstructed.** The slow mode is gauge-orbit orientation. After fixing the gauge (for example a maximal tree or Landau-type gauge), `U_e` is no longer Haar-marginal and the mode disappears; on gauge-invariant observables alone `f` must be constant on gauge orbits, and no collapse follows from the present test function. Thus the theorem does not rule out a gauge-fixed or gauge-invariant Gibbs/localization proof. It forces any such proof to pay for gauge fixing: the prior obstacle audit (O3) notes that forest gauge destroys translation invariance and that the quadratic approximation in that gauge fails the cube condition. The gauge-invariant/continuum target remains `OPEN`.

---

## 6. Remaining reduced target and consumer statement

**Reduced target (C19-L2 after this report).** Construct a gauge-fixed or gauge-invariant dynamics/localization certificate: either (i) a gauge-invariant observable-sector spectral gap or log-Sobolev inequality uniform in `beta,L` for the 4D SU(2) Wilson measure, or (ii) a localization/pinning scheme on gauge-invariant coarse block variables with a proved variance-conservation constant uniform in the weak-coupling regime, together with the bridge to the cube-resampling/Poincare chain (prior audit targets SL-C, SL-D; O7). The raw-link version is now closed as false (Theorem 1).

**Consumer bridge.** The theorem feeds ledger item C19-L2, the campaign verdict card, and the global live ledger G19 as a `PROVED` sharp obstruction on the actual 4D SU(2) Wilson finite-torus Gibbs measure. It also reinforces the prior localization-obstacle map with an exact constant (`limsup beta*gap_ct <= 2/3`, `V(x)<=min(1/4,1/(2x))`) and a certified table. It does not alter the `OPEN` status of actual 4D SU(2) Wilson existence/mass gap/continuum or any principal-box/Clay input.

---

## 7. Certified computation

`checks.py` (published as `research/SU2_Wilson_Gibbs_gap_checks.py` with its log `research/SU2_Wilson_Gibbs_gap_checks.log`) is pure Python 3 stdlib, deterministic, reads no files, uses `fractions.Fraction` throughout for all assertions. Sections:

- **A (exact SU(2) quaternion algebra):** unit rational quaternions, `Re Tr(UW)=2(u0w0-u.w)`, linear functional `c.u` for six-staple sums, `|c|<=12`, aligned `|c|=12` and `x_eff=3 beta`, exact character fusion `chi_{1/2}^2=chi_0+chi_1`.
- **B (certified Bessel intervals and Turan):** exact rational upper/lower bounds for `I_1(2x), I_2(2x), I_3(2x)` with geometric tail; exact recurrence coefficient identity `I_1-I_3=(2/x)I_2` for `k=0..30`; interval overlap check; certified `I_2^2>I_1 I_3`; `V` bounds `V<=min(1/4,1/(2x))`, width `<10^-20`, `gap_ct<=1`, `beta*gap_ct<=2/3`.
- **C (table):** certified brackets for `V(3 beta)`, `4V`, `beta*4V` at `beta=1/4,1/2,1,2,4`.
- **D (exact finite checks):** `beta=0` gap equalities `gap_rs=1/(4L^4)`, `gap_ct=1`, `V(0)/L^4=1/(4L^4)` for `L=2,3,4,5,8`; random-scan bounds for `L=2,4,8`.
- **NEG (corruption controls):** deliberate wrong `1/(4x)` bound, dropped positive Bessel term, and reversed Turan direction are detected as false.

The certified table (decimals rounded from exact rational brackets; `x=3 beta` is the aligned/flat conditional parameter):

| `beta` | `x=3 beta` | `V_low` | `V_high` | `min(1/4,1/(2x))` | `4 V_high` | `beta*4 V_high` |
|---:|---:|---:|---:|---:|---:|---:|
| 1/4 | 3/4 | 0.229429338046 | 0.229429338046 | 0.25 | 0.9177173522 | 0.2294293380 |
| 1/2 | 3/2 | 0.189307883102 | 0.189307883102 | 0.25 | 0.7572315324 | 0.3786157662 |
| 1 | 3 | 0.127121012625 | 0.127121012625 | 0.166666666667 | 0.5084840505 | 0.5084840505 |
| 2 | 6 | 0.073154094047 | 0.073154094047 | 0.083333333333 | 0.2926163762 | 0.5852327524 |
| 4 | 12 | 0.039090823702 | 0.039090823702 | 0.041666666667 | 0.1563632948 | 0.6254531792 |

(Exact bracket values and widths are printed in `checks.log`; the sample values above are from the certified run and all upper bounds satisfy `beta*4V_high < 2/3`. Exact widths are between `1.5e-41` and `1.5e-31` on this table.)

**Summary line:** `checks.log` ends with `SUMMARY PASS=189 FAIL=0` (after the final checks.py cleanup; see the log).

---

## 8. Red-team audit and scope guards

- **Is the conditional law really central?** For arbitrary staple sum `S_e`, `Re Tr(U_e S_e)` is a real linear functional `c.u` on the unit quaternion `u in S^3`; every linear functional is rotationally equivalent to a central one, and every `SO(4)` rotation is realized by left/right quaternion multiplication preserving Haar. Thus the normal form is exact, not an approximation around aligned staples. `checks.py` verifies the linear functional identity exactly on rational quaternions.
- **Is `x_eff<=3 beta` sharp?** Yes on flat connections: `S_e=6 U_e^{-1}` has `|s_e|=6`, `x_eff=3 beta`. No configuration can exceed it by the triangle inequality (`|s_e|<=6`).
- **Does the gap bound accidentally assume an external measure or gauge choice?** No; `mu_{L,beta}` is the actual Wilson Gibbs measure (1.1) on all links, and the dynamics resamples each raw link from its exact conditional law. No tree gauge, no product approximation, no model testbed.
- **Is the weak-coupling limit rigorous?** The compactness/Laplace argument gives explicit polynomial denominator lower bound (4.6) and exponential bad-set decay (4.7); the only use of `E` is nonnegativity and compact zero set `M`, plus the quadratic small-expansion around a flat point. All constants are independent of `L` for fixed `L`, which is all that is needed for the fixed-torus statement.
- **Scope guard:** the theorem is a statement about the raw-link Gibbs sampler on a finite torus at weak coupling. It does not prove that every conceivable gauge-fixed/localization method fails, does not prove a mass gap, and says nothing about the continuum limit of SU(2) Wilson. Those remain `OPEN`. It also does not contradict any prior seed constant; `V(x)` agrees with the single-plaquette Bessel kernel (C25-04) and re-derives its character coefficients independently.
- **Credit:** single-plaquette Bessel heat-bath spectrum (C25-04); prior localization/Hessian obstacle audit; prior variance/spectral-independence and Dobrushin analyses. No external downloads or unlicensed material were used.

---

**Final status line:** C19-L2 raw-link Gibbs/Poincare/spectral-independence route: `PROVED` sharp weak-coupling obstruction (`gap_ct->0`, `limsup beta*gap_ct<=2/3`, `V(x)<=min(1/4,1/(2x))`, certified table). Gauge-fixed / gauge-invariant dynamics and actual 4D SU(2) Wilson existence, mass gap, and continuum: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
