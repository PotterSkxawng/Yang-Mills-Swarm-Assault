# report - Campaign C11 Chief: fibre margin `alpha_D`, `D`-block spectrum, exact `(W)<->M2`, and a local hidden-layer counterexample

**Slot:** report (Campaign C11 Chief) · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. `PROVED` below means finite-dimensional/finite-lattice exact algebra or an exact theorem for a specified non-Wilson model class; no statement is an unconditional actual 4D SU(2) Wilson theorem.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson uniform fibre margin remains `OPEN`.** No proof and no actual-Wilson counterexample of `lambda_min(D_block) >= lambda_0 > 0` (equivalently `alpha_D <= a_0 < infty`) uniformly in `(n',L,beta_W)` and intermediate dyadic-tower laws is obtained. What is new and decisive below is: the exact fibre-factor equivalence `(W) <-> M2`, a **local** product-Wilson gauge counterexample in which `lambda_min(D_block) -> 0`, exact Gaussian/Z2/hidden-mode spectra, and a sharp consumer bridge with explicit constants.

2. **Exact fibre-factor equivalence (`PROVED`).** With `T=L'=n'^{-4} sum_x(I-P'_x)=[[A,C],[C*,D]]` on `H_c (+) H_v`, `D=D_block=PTP|_{H_v}`, `alpha_D=||D^{-1}||=1/lambda_min(D)`, and weighted coherence
   \[
   W:=n'^2\|C^*A^{-1/2}\|^2=\sup_{g\in H_c}\frac{\|\sum_x w_x(g)\|^2}{n'^6A(g)},\qquad
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
   \]
   one has the exact sandwich
   \[
   \boxed{\ \frac{W}{c_0 n'^2}\ \le\ \kappa\ \le\ \frac{\alpha_D W}{n'^2},\qquad
   c_0:=\frac{|X'|}{n'^4}=\Big(\frac{L}{n}\Big)^4\ }
   \]
   because `lambda_max(D)<=lambda_max(T)<=c0` is automatic, while `lambda_min(D)=1/alpha_D` is not. Equivalently `n'^2 lambda_min(D) kappa <= W <= n'^2 lambda_max(D) kappa`. Consequences along a fixed-aspect dyadic tower:
   - **(M2 => W always):** `kappa_j<=K_1/n_j^2 => W_j<=c0 K_1`, with no fibre-margin hypothesis. So `W` is a necessary consequence of M2.
   - **((W) + fibre margin => M2):** `W_j<=K_W` and `alpha_{D,j}<=a_0 => kappa_j<=a_0K_W/n_j^2`.
   - **(Exact equivalence criterion):** the uniform implication `(W) => M2` for the operator class holds **iff** the fibre margin `sup_j alpha_{D,j}<infty` holds. Sharpness: the scalar S1 family `A=1`, `C=1/n'`, `D=1/n'^2` has `W=1`, `alpha_D=n'^2`, `kappa=1` for every `n'`.
   - **Correction to the report block catalogue:** the abstract S2 family `D=n'^2` (M2 holds while weighted fails) is **not realizable** by `T=L'`, since `0<=T<=c0 I` forces `D<=c0 I`. In the cube-Dirichlet class the only obstruction to `(W)<=>M2` is the lower fibre edge `lambda_min(D)->0`.

3. **A local Wilson-type gauge counterexample to uniform fibre margin (`PROVED`; `COUNTEREXAMPLE` in the local product-Wilson Gibbs class).** Let the fine theory be 4D Wilson lattice gauge theory for the compact product group `G=SU(2) x Z2`,
   \[
   d\mu_{\beta_1,\beta_2}(U,\sigma)\propto \prod_p e^{\beta_1\,s(U_p)}\,e^{\beta_2\sigma_p},\qquad \sigma_p=\prod_{e\in p}\sigma_e\in\{\pm1\},
   \]
   with `s(U)` the standard SU(2) Wilson plaquette action and block map `c` the straight-path `b=2` block map on the SU(2) layer only (the Z2 layer is forgotten). Then `mu` is local, finite-range, reflection-positive, positive, gauge-invariant, and `c_*mu` is the SU(2) Wilson law.
   Let `gamma` be a fixed noncontractible loop in direction 0 at fixed transverse `y`, and `f_gamma(U,\sigma)=\prod_{e\in\gamma}\sigma_e`. Then:
   - `f_gamma` is Z2-gauge invariant, `|f_gamma|=1`, and `E[f_gamma|c]=0` by the temporal-link-slice twist symmetry (`sigma_{x,0}->-sigma_{x,0}` at one time slice; every plaquette is unchanged, `f_gamma` flips sign). Hence `f_gamma in H_v` and `||f_gamma||^2=1`.
   - On any legal torus (`M=2L` fine side, `n'=2n<M`), with `m=tanh beta_2`,
     \[
     E'_{n'}(f_\gamma)\ \le\ 48\,\frac{M}{n'}\,n'^4(1-m)\ \le\ 96\,\frac{L}{n}\,n'^4 e^{-2\beta_2}.
     \]
     Therefore `lambda_min(D_block)<=E'_{n'}(f_gamma)`.
   - **Fixed torus, ordered hidden layer:** for fixed `(L,n,beta_1)` and `beta_2->infty`, `lambda_min(D_block)->0` and `alpha_D->infty`.
   - **Along the dyadic tower:** with fixed aspect `r=L_0/n_0` and `beta_{2,j}` chosen so `96 r n_j'^4 e^{-2 beta_{2,j}}<=epsilon_j->0` (e.g. `beta_{2,j}=1/2 log(96 r n_j'^4/epsilon_j) = O(log n_j')`), one gets `lambda_min(D_block,j)<=epsilon_j->0`, hence no uniform fibre margin.
   Moreover `C^*` of any coarse SU(2) function is orthogonal to the hidden Z2 sector (product law), so this model leaves `W` and `kappa` unchanged while making `alpha_D=infty`. Thus a fibre margin is also **not necessary** for `W` or M2: it is exactly the worst-case factor controlling `(W)=>M2` over arbitrary `C`.

4. **Spectra (`PROVED`/exact rational verification; `NUMERICAL` where quoted).**
   - **Product Gaussian (all chaos `m>=1`, all `n'`):** the exact `D_block` spectrum in chaos `m` is
     \[
     \sigma(D_{\rm block},1)=\{1\},\quad \sigma(D_{\rm block},2)=\{1,1+\tfrac1{2n'}\},
     \]
     \[
     \sigma(D_{\rm block},m)=\{1,\ 1+\tfrac{2^{1-m}}{n'},\ \underbrace{1+\tfrac1{n'},\dots,1+\tfrac1{n'}}_{m-2}\}\quad(m\ge3).
     \]
     Hence `lambda_min(D_block)=1`, `alpha_D=1`, attained by `He_m(phi_0)-He_m(phi_1) in H_v`. Exact rational compression checks for `m=1..4`, `n'=2,4,8`: `checks.log` §B.
   - **Product Haar at `beta_W=0` (legal 4D torus, base-in-cube):** full-space `lambda_min=1` (single-link characters); gauge-invariant fibre `lambda_min(D_block^{gi})=(1+1/n')^2>1`, via unit-plaquette support count `N_hit=(n'+1)^2 n'^2` (checks §B). Thus `alpha_D=(1+1/n')^{-2}<1`.
   - **2D Z2 gauge `4x2->2x1`, `n'=2`:** exact orbit enumeration (report/128/129, reproduced as context) gives `lambda_min(D_block)` increasing from `1` to `4/3` as `m=tanh beta` goes `0->1`, with exact Schur `C_A^{min}=1` and `alpha_D` falling to `0.76078`; hence `lambda_min(D)>0` does not imply a uniform coarse/Schur margin, and `alpha_D < alpha_SDPI` can be strict. Our exact 2D enumeration at `m=1/2` verifies `E[sigma_p]=387/514>1/2` and `P(sigma_p=-1)=127/1028<1/4` (GKS bound; checks §D).
   - **Hidden modes:** (i) the global hidden-mode law (`x_{y,0}=phi_y+sigma`, `x_{y,1}=phi_y-sigma`, coarse map ignores `sigma`) has `T f=0` exactly, `lambda_min(D_block)=0` (`PROVED`; report); (ii) the local hidden Z2 layer above gives the quantitative decay bound and table in `checks.log` §C (`lambda_min(D_block)<=0.0111` at `n'=4,r=4,beta_2=8`; `<=2.03e-4` at `beta_2=10`; tower schedule `epsilon_j=2^{-j}` at `beta_j=6.09,7.83,9.56,11.29` for `n'_j=4,8,16,32`).

5. **Bridge to mass-gap routeI SDPI and consumer constants (`PROVED-CONDITIONAL`).** With `S_V=D-C^*A^{-1}C<=D`, the exact SDPI coefficient satisfies `alpha_SDPI=1/lambda_min(S_V)>=alpha_D`, so a fibre margin is **not** a bound on `alpha_SDPI`; a separate coarse/Schur margin `alpha_{SDPI,j}<=u-m` (`m>0`) is required. Given that, plus:
   - fibre margin `alpha_{D,j}<=a_0` and weighted coherence `W_j<=K_W`, which give `kappa_j<=a_0K_W/(4n_{j-1}^2)<=K_1/n_{j-1}` with `K_1=a_0K_W/8` (coarse `n_{j-1}>=2`);
   - relative coarse excess `beta_{0,j}<=1+K_0/n_{j-1}`;
   the report sharp block lemma `delta^2<=alpha beta kappa` yields the explicit Gram constant
   \[
   C_{B,j}\le \Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),\quad r=\frac{u}{m}>1,\quad n_{j-1}>K_1,
   \]
   dyadic product `Gamma_k<=exp(2K_infty/n_0+8rK_1^2/(3n_0^2))` (`n_0>=2K_1`, `K_infty=K_0+rK_1`), and mass-gap routeI `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma_k`, repaired gap `m_*^{imp}=varpi/(16e^2 ell)`. Sample certified arithmetic (`n_0=2,a=0,u=2,K_0=0,a_0=2,K_W=1`): `K_1=1/4<=K_1^*=1/2`, `log Gamma<=7/12`, `Gamma<=1.79201`, `varpi>=0.279018` (checks §E). All actual-Wilson inputs `(F),(W),(S),(B)` remain `OPEN`.

6. **Exact labels.** Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0`: `OPEN`. Exact `(W)<->M2` sandwich/criterion, local hidden-layer decay theorem, product-Gaussian spectrum, consumer algebra: `PROVED`; consumer chain for Wilson: `PROVED-CONDITIONAL`; local product-Wilson counterexample: `COUNTEREXAMPLE` in that local gauge-Gibbs class (not actual SU(2) Wilson); 2D Z2 table: `NUMERICAL` (exact weights, float eigensolve; report).

---

## 1. Definitions and exact operator dictionary

Let `Lambda_M=(Z/M)^d` (`d=4` unless noted, `M=2L` even), `c` the straight-path `b=2` block map to `Lambda_L`, `Q=E_{mu'}[.|c]`, `P=I-Q`, `H_c=Ran Q`, `H_v=ker Q`, fine cube side `n'=2n` in the base-in-cube convention. Set
\[
T:=L'=\frac1{n'^4}\sum_{x\in\Lambda_M}(I-P'_x),\qquad
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\ \text{on }H_c\oplus H_v ,
\]
with `D=D_block=PTP|_{H_v}`, `C=QTP`, `C*=PTQ`. For `g in H_c`,
\[
w_x(g)=P P'_x(g\circ c),\qquad C^*g=-\frac1{n'^4}\sum_xw_x(g)
\]
(proved in report and rechecked algebraically). Define
\[
\lambda_{\min}(D)=\inf_{0\ne f\in H_v}\frac{\langle f,Tf\rangle}{\|f\|^2},\qquad
\alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)},
\]
\[
W:=n'^2\|C^*A^{-1/2}\|^2=\sup_{g\in H_c}\frac{\|\sum_xw_x(g)\|^2}{n'^6A(g)},\qquad
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|.
\]
Note `A(g)=<g,Ag>`, and `0<=T<=c_0I` with `c_0=|X'|/n'^4=M^4/n'^4=(L/n)^4`, so `0<D<=c_0 I` at every finite torus/finite `beta_W`. On a fixed-aspect dyadic tower `L_j/n_j=L_0/n_0`, so `c_0` is constant.

**Schur/SDPI dictionary.** Let `S_V=D-C^*A^{-1}C`. Since `A>0` on `H_c` at finite torus/beta, `S_V<=D` and
\[
\lambda_{\min}(S_V)\le\lambda_{\min}(D),\qquad \alpha_D\le\alpha_{\rm SDPI}:=\frac1{\lambda_{\min}(S_V)}=\|T^{-1/2}P T^{-1/2}\|.
\]
Restricting the split inequality `C_A^{-1}\Pi_V+C_B^{-1}T_c<=L'` to `f in H_v` kills `T_c=UL_cU^*` (range `H_c`), giving `\lambda_{\min}(D)>=1/C_A`.

---

## 2. Exact fibre-factor equivalence `(W)<->M2` (`PROVED`)

**Theorem 2.1 (sandwich).** With the definitions above, on every finite torus and every positive measure with `D>0`,
\[
\frac{W}{c_0 n'^2}\ \le\ \kappa\ \le\ \frac{\alpha_D W}{n'^2},\qquad
\text{equivalently}\qquad
n'^2\lambda_{\min}(D)\,\kappa\ \le\ W\ \le\ n'^2\lambda_{\max}(D)\,\kappa .
\tag{2.1}
\]
*Proof.* Put `X:=C^*A^{-1/2}:H_c->H_v` and `Y:=D^{-1/2}X`. Then `W=n'^2||X||^2=n'^2||D^{1/2}Y||^2` and `kappa=||Y^*Y||=||Y||^2`. Since `lambda_min(D)I<=D<=lambda_max(D)I`,
\[
n'^2\lambda_{\min}(D)\|Y\|^2\le W\le n'^2\lambda_{\max}(D)\|Y\|^2,
\]
which rearranges to (2.1); `lambda_max(D)<=lambda_max(T)<=c_0` gives the lower bound. ∎

**Corollary 2.2 (equivalence and sharp constants).** (a) `M2` with constant `K_1` (`kappa<=K_1/n'^2`) implies `W<=c_0K_1`, universally. (b) If `W<=K_W` and `alpha_D<=a_0`, then `kappa<=a_0K_W/n'^2`. (c) For any class of block operators, `(W)<=>M2` holds uniformly with finite constants **iff** the fibre margins satisfy `sup alpha_D<infty`; otherwise `(W)` alone cannot imply M2.

*Sharpness.* On the scalar family `A=1`, `C=1/n'`, `D=1/n'^2` (`c_0=1`, valid `D<=c_0`), `W=1`, `alpha_D=n'^2`, `kappa=1`: `(W)` holds with constant 1 while `kappa` stays 1. The upper edge of (2.1) is an equality. The opposite abstract family `D=n'^2` with `W=n'^2`, `kappa=1/n'^2` violates `D<=c_0` for every fixed `c_0`; it is **not realizable** by `T=L'` because `0<=I-P'_x<=I` implies `T<=c_0I`. This corrects the catalogue presentation in report/128, where S2 was listed as an admissible cube-form block.

*Exact fraction checks:* `checks.py` §A verifies (2.1), S1 equalities, an exponential family `A=1`, `C^2=n'^{-3}`, `D=n'^{-2}`, a two-channel strict intermediate case, and the exact identity `(M/n')^4=(L/n)^4` for heaps of torus sizes (`72 PASS / 0 FAIL` total).

---

## 3. Local hidden-layer counterexample (`PROVED`; `COUNTEREXAMPLE` class-level)

**Model.** Fine 4D torus `Lambda_M`, `M=2L`; link variables `g_e=(U_e,sigma_e) in G=SU(2)xZ2`; Wilson-type local weight
\[
d\mu(U,\sigma)=\frac1Z\prod_p e^{\beta_1 s(U_p)+\beta_2\sigma_p}\,dU\, ,
\]
with `s(U_p)` the standard class-function Wilson action and `sigma_p=prod_{e in p}sigma_e`. `mu` is local, finite-range, gauge invariant under `SU(2)xZ2`, reflection positive (product of standard Wilson actions), and positive. Let `c(U,sigma)_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` (straight-path SU(2) block map); `c_*mu` is the SU(2) Wilson measure (the Z2 layer integrates to 1).

**Theorem 3.1 (hidden-loop Dirichlet energy).** Fix a noncontractible loop `gamma` in direction 0 at fixed transverse `y` and put `f_gamma(U,sigma)=prod_{e in gamma}sigma_e`. Assume `n'<M` (legal torus). Then `E[f_gamma|c]=0`, `f_gamma in H_v`, `||f_gamma||^2=1`, and with `m=tanh beta_2`, `r=M/n'=L/n`,
\[
\boxed{\ E'_{n'}(f_\gamma)\ \le\ 48\,r\,n'^4(1-m)\ \le\ 96\,r\,n'^4e^{-2\beta_2}\ }
\tag{3.1}
\]
and therefore `lambda_min(D_block)<=E'_{n'}(f_gamma)`.

*Proof.* (i) Twist symmetry: let `s_{x,0}=-1` for base sites `x` on one fixed time slice `x_0=0` and `s_{x,mu}=+1` otherwise; multiplying `sigma_{x,0}->s_{x,0}sigma_{x,0}` flips exactly one link of `gamma`, hence `f_gamma->-f_gamma`, while every plaquette product `sigma_p` is unchanged (each 0-mu plaquette contains either two flipped dir-0 links or none). Thus `E[f_gamma|U]=0` for every SU(2) configuration; by product independence `E[f_gamma|c]=E_{Z2}[f_gamma]=0`. Since `|f_gamma|=1`, `||f_gamma||^2=1`.

(ii) For each cube `V_x`, let `B_x` be the event that every plaquette touching at least one link whose base site lies in `V_x` has `sigma_p=+1`. On `B_x`, two configurations agreeing on exterior links differ by a Z2 1-cochain `h` zero outside `V_x` whose coboundary vanishes on every plaquette touching `V_x`, hence `dh=0` globally. Since `V_x` is contractible (`n'<M`), `h=d phi` is exact on the torus; hence `sum_{e in gamma} h_e=0` and `f_gamma` is measurable from exterior links. Consequently the conditional variance term vanishes on `B_x` and
\[
E[(f_\gamma-P'_x f_\gamma)^2]\le 4\,\mu(B_x^c)\le 4\cdot 24n'^4\cdot \frac{1-m}{2}=48n'^4(1-m).
\]
Here at most `24 n'^4` plaquettes touch the `4n'^4` links based in `V_x` (each link lies in 6 plaquettes), and we used the Z2 gauge Griffiths bound `mu(sigma_p=-1)<=(1-m)/2` proved below.

(iii) A cube meets `gamma` iff its three transverse intervals contain `y` (`n'` choices each) and its time interval meets the loop (`M` choices of `x_0`); exact count `M n'^3`. Cubes not meeting `gamma` give zero term. Hence
\[
E'_{n'}(f_\gamma)=\frac1{n'^4}\sum_x E[(f_\gamma-P'_x f_\gamma)^2]
\le \frac{1}{n'^4}\cdot M n'^3\cdot 48n'^4(1-m)
=48M n'^3(1-m)=48r n'^4(1-m),
\]
using `M n'^3=(M/n')n'^4=r n'^4`, and `1-m=2/(e^{2beta_2}+1)<=2e^{-2beta_2}`. ∎

**Lemma 3.2 (Z2 Griffiths bound, standard GKS).** For `mu_m(U) proportional prod_p(1+m sigma_p)` on any finite Z2 lattice gauge graph, `mu_m(sigma_p=-1)<=(1-m)/2` for every plaquette `p`. Indeed the action `beta_2 sum_p sigma_p = sum_p atanh(m) sigma_p` (`beta_2=atanh m`) is a ferromagnetic multi-body interaction; by the GKS/Griffiths inequalities (Ginibre-Grossmann-Ruelle), `E[sigma_p]` is nondecreasing in every plaquette coupling, and equals `m` when all other couplings vanish, so `E[sigma_p]>=m` and `P(sigma_p=-1)=(1-E[sigma_p])/2<=(1-m)/2`. The exact 2D `4x2` enumeration at `m=1/2` gives `E[sigma_p]=387/514>1/2` (checks §D).

**Corollary 3.3 (failure of uniform fibre margin).** (a) Fixed legal torus `(L,n,beta_1)`: as `beta_2->infty`, `lambda_min(D_block)<=96r n'^4e^{-2beta_2}->0`, so `alpha_D->infty`. (b) Dyadic tower `L_j=2^jL_0`, `n_j=2^j n_0`, `n'_j=n_j`, fixed `r=L_0/n_0`, and any `beta_{2,j}->infty` with `96r n_j'^4 e^{-2beta_{2,j}}->0` (for example `beta_{2,j}=1/2 log(96r n_j'^4/epsilon_j)` with `epsilon_j->0`, growing only like `2 log n'_j`): `lambda_min(D_block,j)<=epsilon_j->0`. Thus no uniform lower bound holds in the class of local, finite-range, reflection-positive, positive Wilson-type gauge Gibbs measures.

*Scope.* This is **not** a counterexample to actual 4D SU(2) Wilson: the counterexample uses a product group `SU(2)xZ2` and a block map that forgets the Z2 topological layer. It proves that any actual-Wilson proof of `lambda_min(D_block)>=lambda_0` must use SU(2)-specific curvature coupling (absence of a forgotten local topological/defect fibre sector), not merely locality, positivity, reflection positivity, gauge invariance, or standard Wilson plaquette structure.

*Checks:* `checks.py` §C verifies the exact counts (`M n'^3=r n'^4`), the algebra of (3.1), the beta table, and the tower schedule (`epsilon_j=2^{-j}` at `n'=4,8,16,32`: `beta=6.0945,7.8274,9.5602,11.2931`).

---

## 4. Spectra: Gaussian, Z2, hidden modes

### 4.1 Product Gaussian all-chaos exact spectrum (`PROVED`; checks §B)
Fine scalar variables `phi_i ~ N(0,1)` i.i.d. on the pair/bond model, coarse variable `c=(phi_0+phi_1)/sqrt2`; in chaos degree `m>=1` use orthonormal Hermite monomials `e_{a,b}=He_a(phi_0)He_b(phi_1)/sqrt(a!b!)`, `a+b=m`. The cube form is
\[
L'=\Bigl(1+\frac1{n'}\Bigr)I-\frac1{n'}(\Pi_++\Pi_-),
\]
where `Pi_+` projects onto `He_m(phi_1)=e_{0,m}` and `Pi_-` onto `He_m(phi_0)=e_{m,0}`. Let `W=span(e_{0,m},e_{m,0})`; the coarse vector `q=He_m(c)` (normalized) has squared overlap `||P_Wq||^2=2^{1-m}` with `W`. Compressing `L'` to `H_v=q^perp` gives the spectrum
\[
\{1,\ 1+2^{1-m}/n',\ 1+1/n'\ (m-2\ {\rm times})\}
\]
(with the evident `m=1,2` truncations: `{1}` and `{1,1+1/(2n')}`). Hence `lambda_min(D_block)=1`, `alpha_D=1`, attained by `He_m(phi_0)-He_m(phi_1) in H_v`. Our exact rational compression check (`checks.py` §B, `m=1..4`, `n'=2,4,8`) verifies the full spectrum (sum of nullities = `m`) and the Rayleigh quotient 1.

### 4.2 Product Haar gauge-invariant baseline (`PROVED`; report; checks §B)
At `beta_W=0` on a legal 4D torus in the base-in-cube convention (`n'^4` cube translates per fine link), every nonzero gauge-invariant `f` has support containing a closed loop, smallest a unit plaquette. A unit plaquette is hit by `(n'+1)^2 n'^2` cubes, giving
\[
T|_{A'}\succeq(1+1/n')^2I,\qquad
\lambda_{\min}(D_{\rm block}^{gi})=(1+1/n')^2>1,\qquad \alpha_D=(1+1/n')^{-2}<1
\]
(equality by an all-fibre unit plaquette when the torus is legal). Full-space (non-gauge-invariant) single-link characters give the smaller `lambda_min=1`. At finite `beta_W>0`, actual SU(2) Wilson is `OPEN`.

### 4.3 2D Z2 gauge benchmark (exact enumeration, `NUMERICAL`; quoted report/128/129)
Fine `4x2 -> 2x1`, `n'=2`, exact 512 gauge orbits, Wilson weight `prod_p(1+m sigma_p)` (`m=tanh beta`): `lambda_min(D_block)` rises monotonically `1, 1.0016, 1.0586, 1.2597, 1.3144, 1.3287, 1.3332` at `m=0,0.2,0.5,0.8,0.9,0.95,0.99`, while `lambda_min(A)` falls to `0.000538` and exact Schur `C_A^{min}=1`. Thus `lambda_min(D)>0` does not imply a uniform coarse/Schur margin, and `alpha_D=1/lambda_min(D)` falls from `1` to `0.7608` while exact Schur threshold stays `1` (strict separation). The exact 2D `4x2` enumeration at `m=1/2` in checks §D gives `E[sigma_p]=387/514`, `P(sigma_p=-1)=127/1028`, verifying Lemma 3.2.

### 4.4 Hidden-mode spectra (`PROVED`)
- **Global hidden mode** (report): positive scalar law `x_{y,0}=phi_y+sigma`, `x_{y,1}=phi_y-sigma` with `sigma` global; `c_y=(x_{y,0}+x_{y,1})/sqrt2` ignores `sigma`; every legal cube exterior contains a complete coarse pair, hence `P'_x sigma=sigma` for all `x`, `T sigma=0`, `lambda_min(D_block)=0`, `alpha_D=infty`.
- **Local hidden Z2 layer** (Theorem 3.1): quantitative `lambda_min(D_block)<=96r n'^4e^{-2beta_2}`; table in `checks.log` §C (e.g. `n'=4,r=4`: `beta_2=8 -> <=1.106e-2`, `beta_2=10 -> <=2.026e-4`; tower `epsilon_j=2^{-j}` gives `beta=6.09,7.83,9.56,11.29`). This upgrades the nonlocal/global hidden mode to a local reflection-positive product-Wilson Gibbs counterexample.

---

## 5. Consumer bridge: fibre margin to mass-gap routeI SDPI (`PROVED-CONDITIONAL`)

Let dyadic scale `n_j=2^j n_0`, `L_j=2^j L_0`, `n'_j=n_j`, coarse step `n_{j-1}`. At each rung let `alpha_{SDPI,j}=1/lambda_min(S_{V,j})>=alpha_{D,j}`, `kappa_j=||A_j^{-1/2}C_jD_j^{-1}C_j^*A_j^{-1/2}||`, `W_j=n_j^2||C_j^*A_j^{-1/2}||^2`.

**Consumer Theorem 5.1 (`PROVED-CONDITIONAL`).** Assume on every rung `j=1..k`:
1. *(fibre margin)* `alpha_{D,j}<=a_0<infty`, equivalently `lambda_min(D_j)>=1/a_0>0`;
2. *(weighted coherence)* `W_j<=K_W<infty`;
3. *(SDPI coarse margin)* `alpha_{SDPI,j}<=u-m` with `m>0`, `u>alpha_{SDPI,j}` (and `u>=1/2`);
4. *(relative coarse excess)* `beta_{0,j}<=1+K_0/n_{j-1}`, `n_{j-1}>K_1` with `K_1:=a_0K_W/8`.

Then `kappa_j<=K_1/n_{j-1}` and with `r:=u/m>1`,
\[
C_{B,j}\le\Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),\qquad
\Gamma_k:=\prod_{j=1}^kC_{B,j}\le\exp\!\Bigl(\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}\Bigr),\quad K_\infty:=K_0+rK_1,
\]
and Corollary 102 gives `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma_k`, hence the repaired gap `m_*^{imp}=varpi/(16e^2ell)` (`ell=n_0a_0` in the notation of report).

*Proof chain.* `kappa_j<=alpha_{D,j}W_j/n_j^2<=a_0K_W/(4n_{j-1}^2)<=a_0K_W/(8n_{j-1})` since `n_{j-1}>=2`. By report, `beta_j=beta_{0,j}/(1-kappa_j)<= (1+K_0/n_{j-1})/(1-kappa_j)` and `delta_j^2<=alpha_j beta_j kappa_j`; the scalar Gram condition `(u-alpha_j)(C_B-beta_j)>=delta_j^2` with `alpha_j<=u-m` then gives the displayed `C_{B,j}` and dyadic product, and Corollary 102 propagates `BP`. ∎

*Certified sample arithmetic* (`checks.py` §E): `n_0=2,a=0` (`u=2`), `K_0=0`, `a_0=2`, `K_W=1` gives `K_1=1/4<=K_1^*=n_0(1-a)^2/[4(1+a)]=1/2`, `r=2`, `K_infty=1/2`, `logGamma<=7/12`, `Gamma<=1.792002`, `varpi>=0.279018`. (Without fibre margin, S1 shows `W<=1` can leave `kappa=1`; with fibre margin but without SDPI coarse margin `alpha_SDPI` is unbounded above by the 2D Z2 `4x2` strict separation.)

*Missing actual-Wilson inputs:* `(F)` uniform fibre margin `alpha_D<=a_0` for real SU(2) Wilson on every rung and every non-Wilson intermediate law; `(W)` uniform weighted coherence; `(S)` SDPI coarse margin `alpha_{SDPI}<=u-m`; `(B)` relative coarse excess `beta_0<=1+K_0/n`; and the existence-side inputs behind Corollary 102/Theorem A'. All are `OPEN` for actual 4D SU(2) Wilson at weak coupling.

---

## 6. Files, reproducibility, credits

All in `the working archive`; pure Python 3 stdlib, deterministic; no `the public repository` edits.

- `checks.py` -> `checks.log`: **72 PASS / 0 FAIL** (sections A block algebra/sandwich/sharpness; B product-Gaussian exact rational spectra and product-Haar counts; C hidden-layer geometry/tower beta schedule; D exact 2D Z2 `4x2` GKS enumeration; E consumer constants). Run `python3 checks.py`.
- `REPORT.md`: this report.
- `campaigns/report/C11/DOSSIER.md`: campaign claim/errata ledger and synthesis.

**Credits/inputs read (read-only):** internal report/117 (coherence), report/124/125/128/129 (Opening 14 fibre margin and spectra), report (R9 block lemma and Gram closure), report (report synthesis/route map), report/M2_LEAKAGE_PROOF, H2_RP_SPECTRAL, WALLS_EQUIVALENCE, SDPI_GRAM_VERDICT, FIBRE_VARIANCE; report/103/133/135/195/197/204/207 via report reports. Standard external inequality: GKS/Griffiths inequality for ferromagnetic Z2 lattice gauge (Ginibre-Grossmann-Ruelle 1971; Griffiths 1967), used only as a standard comparison lemma. External comparators Piazza-Shen arXiv:2610.35286 and Nissim arXiv:2510.22788 are methodological context only, not inputs. No unlicensed external material copied.

---

## 7. Exact OPEN items and next-wave target

1. Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0` for `beta_W>0` and all intermediate dyadic-tower laws: `OPEN`. The local hidden-Z2 product counterexample shows that SU(2)-specific curvature coupling must be used; next-wave target is a curvature-coupled lower bound (or a direct Wilson-specific exclusion of hidden defect/topological fibre modes) plus exact small-torus/character-truncated spectral tests at `beta_W>0`.
2. Remove `alpha_D` from the consumer or bound `lambda_min(D_block)` in terms of a measurable Wilson estimate (Schur margin `lambda_min(S_V)` vs `D`): `OPEN`.
3. Actual-Wilson weighted coherence `W<=K_W`, SDPI margin `alpha_SDPI<=u-m`, relative coarse excess `beta_0<=1+K_0/n`: `OPEN`.
4. Reconcile base-site (`n'^4` cube translates per link) vs link-interior (`n'^3(n'-1)`) conventions for all Wilson counts; our exact product-Haar `(1+1/n')^2` and hidden-layer counts use base-in-cube.
5. Tier status: no actual 4D SU(2) Wilson/a Clay-level result/a breakthrough claim; Clay problem remains open.
emains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
