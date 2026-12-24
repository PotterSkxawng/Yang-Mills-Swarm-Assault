# Independent replication and referee note: fibre-margin block algebra, small-torus spectra, and an exact 2D Z2 gauge erratum

**Scope and label.** This note reports an independent clean-room replication of the core exact computations and model-class claims in the fibre-margin `alpha_D` / `D`-block / weighted-M2 program, together with referee verdicts and one exact erratum. All replicated statements are finite-dimensional block algebra, finite-group/finite-torus exact computations, or non-Wilson model-class theorems. **Actual 4D SU(2) Wilson uniform fibre margin, weighted coherence, M2, SDPI margin, the Wall-II bridge, the mass gap and the Clay problem remain OPEN.**

## 1. Summary

A self-contained pure Python 3 stdlib exact rational/integer suite was written from raw definitions (independent bases, independent Hermite compression, independent brute-force enumerations and group-order audit) and executed: **221 PASS / 0 FAIL**.

Replicated and confirmed:
- exact `(W) <-> M2` block sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`, equivalence criterion corrections, sharp Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`, equality family `T_c`, blow-up family `alpha_SDPI=1/(1-c^2)->infinity` with `alpha_D=1`, and exact scalar family admissibility;
- 1D Z2 block-map testbed spectra and invariants;
- product-Gaussian all-chaos `D_block` spectra for `m=1..5` at `n'=2,4,8`, and hidden mode Rayleigh quotient 1;
- corrected product-Haar unit-plaquette cube-hit count `N_hit=n'^3(n'+2)` and eigenvalue `1+2/n'` (refuting the old `(n'+1)^2 n'^2`, `(1+1/n')^2`);
- 4D Z2 Ising ordered-phase 16-spin exact Rayleigh quotient at six exact couplings, including `R(1/256)=3.638200861650219e-12`;
- hidden-layer Z2 cube-loop count, beta schedule and arithmetic; dense reflection-positive Gaussian `36/11`, `720/47`, `Theta(n'^4)`; 4-star `R_w(4)=1048591/1572608`;
- layered-separator seam cancellation, geometry inequalities, ANOVA finite checks and nonabelian conjugation-ordering repair;
- SU(2) Haar moments and consumer sample constants.

One exact erratum was found and corrected (Section 2): the 2D Z2 gauge `4x2` values at `m=1/2` are `P(+1)=387/514`, `P(-1)=127/514`, `E[sigma_p]=130/257`; the previously quoted `E[sigma_p]=387/514` and `P(-1)=127/1028` conflated `P(+1)` with `E[sigma]` and halved `P(-1)`. The GKS inequalities still hold, with narrow margins.

## 2. Erratum: exact 2D Z2 gauge weights at `m=1/2`

For the 2D Z2 gauge torus `4x2 -> 2x1`, `n'=2`, with Wilson-type weight `prod_p(1+(1/2) sigma_p)` over the 8 plaquettes, exact enumeration over all `2^16` link configurations gives reduced weights `W_+=12,681,216`, `W_-=4,161,536`, `Z=16,842,752` (after multiplying by `2^8`), hence:
\[
P(\sigma_p=+1)=\frac{387}{514}=0.752918\ldots,\qquad
P(\sigma_p=-1)=\frac{127}{514}=0.247082\ldots,
\]
\[
E[\sigma_p]=P(+1)-P(-1)=\frac{387-127}{514}=\frac{260}{514}=\frac{130}{257}=0.505837\ldots
\]
The same result follows analytically from the even-parity plaquette constraint `prod_p sigma_p=+1`: over the remaining seven faces, fixed parity yields
`W_+ = 3(4^7+2^7)/2 = 24,768`, `W_- = (4^7-2^7)/2 = 8,128` in reduced units, `Z=32,896`, and `E=(24,768-8,128)/32,896=130/257`.

**Cause.** The earlier computation accumulated only the positive-plaquette weight `W_+` and treated `W_+/Z=387/514` as `E[sigma]`; it then reported `(Z-W_+)/(2Z)=127/1028`, half of the true `P(-1)=127/514`.

**Impact.** Replace the exact quoted values by `P(+1)=387/514`, `P(-1)=127/514`, `E=130/257`. The GKS bounds remain valid:
`E[sigma_p]=130/257 > 1/2` and `P(-1)=127/514 < 1/4`. No block-algebra, Gaussian/Haar, 4D Ising or non-Wilson model-class theorem uses these exact numbers as a load-bearing premise. The inherited 2D Z2 spectral table (`lambda_min` rising from `1` to `4/3`) remains uncertified and was not used.

## 3. Replicated exact claims

### 3.1 Block algebra and Schur threshold

- Sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2` and `S_V=D-B`; scalar S1 family `A=1,C=1/n',D=1/n'^2` has spectrum `{0,1+1/n'^2}`, `W=1`, `kappa=1`, `alpha_D=n'^2`, and is admissible in `0<=T<=c0 I` iff `c0>=1+1/n'^2` (automatic on legal cube tori `c0=(L/n)^4=(M/n')^4`; `c0=1` is inadmissible).
- Lower edge strict for every finite nonzero admissible block with `W>0`: `T<=c0 I` forces `C` to annihilate the top `c0`-eigenspace of `D`; constant `c0` is the sharp infimum via exact `T_delta` (`A=1,C=[eps,0],D=diag(c0-delta,1/2)`, `delta=2eps^2`), giving `kappa/(s/c0)=c0/(c0-delta)->1`.
- S2 `A=1,C=1,D=n'^2`: exact admissibility condition `c0>=1` and `(c0-1)(c0-n'^2)>=1`. Hence `n'^2>c0` is sufficient for inadmissibility (tower non-realizability stands), and pointwise admissibility requires `c0` above the root; `n'=2,c0=4` also fails.
- Sharp Schur bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` for `T>0`, exact shift threshold `t*=lambda_min(S_V)=1/alpha_SDPI`, equality on `T_c=[[1,c],[c,1]]` (`kappa=c^2`, `alpha_D=1`, `alpha_SDPI=1/(1-c^2)`, weights `100/19,10000/199,1000000/1999` at `c=9/10,99/100,999/1000`), and weighted-bracket equality `alpha_SDPI=alpha_D/(1-alpha_D W/n'^2)`.
- The literal "iff `sup alpha_D<finite`" for `(W)=>M2` fails in decoupled classes: `A=1,C=0,D=diag(1,eps)` has `W=kappa=0` with `alpha_D=1/eps->infinity`; the correct statements are `(W)+sup alpha_D<infinity => M2`, `M2=>W`, with `sup alpha_D` controlling the sharp constant on coupled classes.

### 3.2 1D Z2 block-map testbed

For the 1D Z2 torus `M=4`, `n'=2`, `c0=2`, exact rational operator analysis gives
`spec(A)={1^2,(3/2)^2,7/4,2^3}`, `spec(D_block)={1^2,3/2,7/4,2^3}`, `spec(B)={0^6,1/28}`, `spec(S_V)={1^2,3/2,12/7,2^3}`, `spec(D^{-1}B)={0^6,1/49}`; `alpha_D=alpha_SDPI=1`, `W=1/7`, `kappa=1/49`; sandwich `1/56 < 1/49 < 1/28`; Schur bracket `1=1<=49/48`; `kappa D-B` PSD singular; top `c0=2` eigenspace dimension 3 annihilated by `C`; `range(B)` is a `D`-eigenvector with eigenvalue `7/4`. The full 16-dimensional `T` is not block diagonal in `H_c0 (+) H_v` (since `C!=0`), so its spectrum is not the union of the two diagonal-block spectra; the listed compression/operator spectra are exact, and `trace(T)=24=trace(A)+trace(D)`.

### 3.3 Product-Gaussian and product-Haar spectra

In chaos degree `m`, with orthonormal Hermite monomials, the exact rational compression of `L'=(1+1/n')I-(1/n')(Pi_++Pi_-)` to `q^perp` has spectrum:
- `m=1`: `{1}`;
- `m=2`: `{1,1+1/(2n')}`;
- `m>=3`: `{1, 1+2^{1-m}/n', 1+1/n' (m-2 times)}`.
Verified exactly for `m=1..5` at `n'=2,4,8`; `He_m(phi_0)-He_m(phi_1) in H_v` attains Rayleigh quotient `1`.

Base-in-cube anchor enumeration for a unit plaquette's three link-base sites gives `N_hit=n'^3(n'+2)` (`32,384,5120` at `(M,n')=(8,2),(12,4),(16,8)`), eigenvalue `1+2/n'`. The old four-vertex square count `(n'+1)^2 n'^2` (`36,400,5184`) and old baseline `(1+1/n')^2` are refuted; the corrected `beta_W=0` gauge-invariant minimum is `1+2/n'>1`.

### 3.4 4D Z2 Ising ordered-phase small-torus witness

On `Lambda_2=(Z/2)^4` (16 spins, 32 bonds), block pairing along direction 0, cube side `n'=1`, weight `x^{# unsatisfied bonds}`, hidden magnetization `f=sum tau_x` lies in `H_v` exactly (256 coarse classes all have zero conditional mean by global spin flip). Exact enumeration reproduces the rational Rayleigh quotients:
`R(1)=1/16`, `R(1/2)=3089282209/801693566224`, `R(1/4)=100543636860049729/1249063041238189559824`, `R(1/16)=5275452606350071009638818329986049/21782498454010767358035006642518504767504`, `R(1/64)=374510352869598200755555570465249087583981177683969/401734828444593424792335209380937077118006289725021296263184`, and `R(1/256)=26961592328649297849337622840412794086557365211179759735715444031489/7410693734050745228448675507073306229886453103204934476150237721104800282574864 = 3.638200861650219e-12`. Hence `lambda_min(D_block)<=R<1/100` for listed `x<=1/2`, `<1e-10` at `x=1/256`, in this finite local scalar Z2 model only - not a gauge or actual-Wilson counterexample.

### 3.5 Hidden-layer, Gaussian common-mode, layered separator, SU(2) moments, consumer constants

- Hidden Z2 layer: cube-loop count `M n'^3=r n'^4`; schedule betas `6.09448,7.82735,9.56022,11.29309` for `n'=4,8,16,32`, `r=4`, match `(1/2)log(96 r n'^4/epsilon)` with target `epsilon=1/2,1/4,1/8,1/16`; `1-tanh b<=2e^{-2b}` confirmed.
- Dense reflection-positive Gaussian: `R=3M(N-V)/(3N-V)` gives `36/11`, `720/47`, and on 4D block tori `R=(45/47)L^4=Theta(n'^4)` at bounded aspect.
- 4-star weighted coherence: `R_w=(n'^6+15/256)/(n'^6+2n'^5-n'^2/16)` equals `1048591/1572608` at `n'=4` and tends to `1`; `K_W>=1`, so the old `K_W=1/4` benchmark is refuted in the non-gauge testbed.
- Layered separator (constrained pure-link class): seam cancellation has zero inconsistent cycles on tested boxes; geometry rows satisfy `n'^2<|S|`, `(n'/M)^4=(n0/L0)^4`, `n'+1<M`; ANOVA `E_n>=Var` holds with equality nullspace dimension 3 (six nonzero `±1`-valued equality functions = `±` singleton characters); d=2 monomial ratios `1,7/4,3/2,9/4`; repaired nonabelian conjugation `U_e=g_x U_e^0 g_y^{-1}` satisfies path telescoping and gauge covariance, while literal right-multiplication fails nonzero in `S3` and `Q8` trials.
- SU(2) class-Haar moments: `E[chi_{1/2}]=0`, `E[chi_{1/2}^2]=1`, `E[chi_{1/2}^3]=0`, `E[chi_{1/2}^4]=2`, `E[chi_1]=0`, `E[chi_1^2]=1`, `E[chi_1 chi_{1/2}]=0`, supporting no first-order `beta_W` drop for the projected single-plaquette mode.
- Consumer sample: `K_1=1/4<=K_1^*=1/2`, `r=2`, `K_inf=1/2`, exact `log Gamma<=7/12`, `Gamma<=exp(7/12)=1.792001826...`, `varpi>=0.5 exp(-7/12)=0.279017572885...`; display `0.279018` is rounded up and should be `>=0.2790175`.

## 4. Referee scope verdicts

- **Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0>0` at finite positive coupling:** `OPEN`. Zero-coupling product Haar, the singular flat/ordered endpoint, and the hidden-layer/layered/Ising/Gaussian witnesses do not constitute a uniform actual-Wilson proof or counterexample.
- **Curvature-coupled hidden/topological mode exclusion:** `OPEN` for actual Wilson; obstruction witnesses in non-Wilson classes remain valid and correctly scoped.
- **Exact `(W)<->M2` block algebra, Schur bracket, S1/S2/lower-edge/T_c, 1D Z2 testbed:** `PROVED` in the finite-dimensional block class / certified exact computation. Actual-Wilson instantiation `OPEN`.
- **Small-torus spectra:** product-Gaussian all-chaos exact, corrected product-Haar `beta_W=0` count/eigenvalue, 4D Z2 Ising exact Rayleigh, and SU(2) first-order integrands `PROVED`/certified model-class. Full `beta_W>0` SU(2) character-truncated spectra remain `OPEN`. 2D Z2 exact weights: corrected erratum above; 2D Z2 spectral table remains uncertified.
- **Non-Wilson counterexamples and scope:** hidden `SU(2)xZ2` layer, dense reflection-positive common-mode Gaussian, layered hidden holonomy, 4-star weighted coherence and 4D Z2 Ising are valid in their stated non-Wilson classes only. No toy-to-Wilson promotion.
- **Consumer bridge:** conditional algebra confirmed; actual-Wilson `(F)`, `(W)`, `(S)`, `(B)`, `(SO)/(CM)`, `(H1)` and existence-side regularity remain `OPEN`.

## 5. Reproducibility

The replication suite is self-contained pure Python 3 stdlib (exact `Fraction`/integer arithmetic except explicitly printed float comparisons for logs/schedules), deterministic and reads no external files. It recomputes every listed constant from raw definitions. The only public correction to prior exact values is the 2D Z2 gauge cell `E[sigma_p]=130/257`, `P(+-1)=387/514`, `P(-1)=127/514`; GKS bounds survive and no actual-Wilson claim is altered.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
