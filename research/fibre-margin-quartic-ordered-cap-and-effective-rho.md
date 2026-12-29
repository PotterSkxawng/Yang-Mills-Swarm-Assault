# Quartic ordered-phase fibre-margin cap, effective-range margin, and corrected consumer constants for 4D SU(2) Wilson block averaging

**Scope and labels:** `PROVED` (exact finite block algebra, exact rational/Decimal arithmetic, or the finite-torus ordered/flat-limit actual 4D SU(2) Wilson theorem stated below), `PROVED-CONDITIONAL` (consumer chain with every actual-Wilson input `OPEN`), `COUNTEREXAMPLE` (stated non-Wilson/model classes only), `OPEN` (actual finite-coupling 4D SU(2) Wilson uniform fibre margin, curvature-coupled hidden-mode exclusion, actual `(W),(S),(B),(H1),(SO)/(CM),(C)`, full `beta_W>0` SU(2) character-truncated spectra, continuum mass gap). No weak-coupling uniform tower theorem, mass gap, or Clay claim is made. Ordered-phase positivity is not refuted.

## 1. Effective-range fibre margin and sharp Schur ceiling (`PROVED`, block class)

Let `T=[[A,C],[C*,D]]>0` on `H_c (+) H_v`, `0<=T<=c0I`, with
`B=C*A^{-1}C`, `s=lambda_max(B)=W/n'^2`, `kappa=lambda_max(D^{-1}B)`, `alpha_D=1/lambda_min(D)`, `S_V=D-B`, `alpha_SDPI=1/lambda_min(S_V)`, and `R=range C*=range B`. Define
\[
\rho := \|(P_R D^{-1}P_R)|_R\| = \frac{1}{\lambda_{\min}(D|_R)}
\]
(`rho=0` if `C=0`). Then:

1. **Sharp effective transport:** `kappa <= rho W/n'^2`, and the constant is attained for every `0<s<1/rho`; moreover `rho<=alpha_D`, with equality iff `R` meets the bottom eigenspace of `D`.
2. **Corrected uniform equivalence:** on a class of admissible blocks with `W<=K_W`, uniform `(W)=>M2` (i.e. `kappa<=K_W rho/n'^2`) holds iff `sup rho<infty`. The full fibre margin `sup alpha_D<infty` is sufficient but not necessary: `D=diag(1,eps)`, `C=(1/2,0)`, `A=1` has `rho=1`, `W=1`, `kappa=1/4`, while `alpha_D=alpha_SDPI=1/eps->infinity`.
3. **Schur-bracket equality:** `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`; upper equality iff a bottom eigenvector `v` of `D` satisfies `Bv=kappa lambda_min(D)v`; lower equality iff a bottom eigenvector lies in `ker B`.
4. **Sharp Schur ceiling:** under `alpha_D<=a0`, `W<=K_W`, `0<=T<=c0I` (`a0>1/c0`), put `q=a0K_W/n'^2`. If `q<1`, `sup alpha_SDPI=a0/(1-q)` and it is attained; if `q>=1`, `alpha_SDPI` is unbounded under the same two ceilings. Fibre margin plus weighted coherence therefore bound the Schur threshold only when `a0K_W<n'^2`, and never imply a uniform SDPI margin in the complementary regime.
5. **Literal `sup q` counterexample:** `A=1`, `C=D=delta=1/n'^2` gives `W=kappa=delta=1/n'^2`, `c_*=q=n'^2->infinity`, while `(W)` holds with `K_W=1` and M2 holds with `K_1=1`; hence `sup q<infinity` alone is not the uniform `(W)=>M2` criterion. The strict hierarchy is `(F_eff): rho<=R_D` < `(F): alpha_D<=A_D` < `(S): alpha_SDPI<=u-m`, with certified admissible witnesses for both strict arrows.

## 2. Quartic flat/ordered-limit SU(2) block spectrum (`PROVED`, finite-torus actual Wilson)

On a legal 4D torus `Lambda_M=(Z/M)^4`, `M=2L`, `n'=2n<M` (`n<L`, hence `M>=n'+2`), let `T=n'^{-4}\sum_{x\in\Lambda_M}(I-P'_x)` and `D_block=PTP|_{H_v}`. In the flat/ordered limit `beta_W->infinity`, flat connections are `U_e=g_x U^0_e(h)g_y^{-1}` modulo the diagonal redundancy. For any vertex `v` not in the coarse vertex set `B={2y}` and torus direction `mu`, let `W_gamma(U)=g_v h_\mu g_v^{-1}` and
\[
f_{v,\mu}(U)=W_\gamma(U)-\tfrac12\operatorname{tr}(W_\gamma(U))\,I_2 .
\]
Then `f_{v,\mu}` is nonzero, invariant under the redundancy, and lies in `H_v` (`E[f_{v,\mu}|c]=0`). For a cube anchor `x`, `P'_x f=0` iff `v in I_x=x+{1,\ldots,n'-1}^4`; otherwise the exterior links determine `W_gamma`, so `P'_x f=f`. Exactly `(n'-1)^4` anchors contain `v`, hence
\[
T f_{v,\mu}=\frac{(n'-1)^4}{n'^4}f_{v,\mu}=\Bigl(1-\frac1{n'}\Bigr)^4 f_{v,\mu}.
\]
Support decomposition gives `T f_S=\lambda(S)f_S` with `\lambda(S)=|\cup_{v\in S}A(v)|/n'^4`, `A(v)=v-\{1,\ldots,n'-1\}^4`. Since `|A(v)|=(n'-1)^4` and a singleton `v\notin B` is admissible for SU(2), the minimum is a singleton:
\[
\boxed{\ \lambda_{\min}(D_{\rm block}^{\rm flat,SU(2)})=\Bigl(1-\frac1{n'}\Bigr)^4,\qquad \inf_{n'\ge2}=\frac1{16}\ \text{at }n'=2.\ }
\]
This refutes the earlier cubic `(1-1/n')^3` and infimum `1/8` for SU(2). The cubic value remains correct for abelian `Z2`/`U(1)` gauge, where singleton modes are removed by redundancy and adjacent-pair supports give `(n'-1)^3n'/n'^4=(1-1/n')^3`. At finite large `beta_W`, projecting `f_{v,\mu}` gives a Rayleigh quotient tending to `(1-1/n')^4<1`, so `lambda_min(D_block^{beta_W})<1`. The mode is full-space and gauge-dependent; the flat gauge-invariant fibre sector is trivial (`H_v^{gi}=0`). It does not refute positive uniform bounds: the flat minimum is `>=1/16`.

**Audit caveat:** the pair-union equality "iff adjacent" holds only for `n'>=3`; at `n'=2` every pair of distinct vertices attains the minimum union `2`. A non-load-bearing S3 norm check in an early audit used a non-orthonormal basis (entrywise mean squared norm `13/6`, not `3/2`); zero-mean, conjugation-average and nonzero properties survive in invariant norm. The quartic theorem, positivity `>=1/16`, and ordered cap are unaffected.

## 3. Quartic ordered-phase cap and corrected consumer window (`PROVED` algebra; `PROVED-CONDITIONAL` chain)

If a full-space lower bound `lambda_min(D_block^{beta_W})>=lambda_0>0` holds uniformly in `beta_W` on a legal torus with cube side `n'`, then `lambda_0<=(1-1/n')^4`. On a dyadic tower with coarse start `n_0` (first rung cube `n'_1=2n_0`), the strongest rung gives
\[
\lambda_0\le \Bigl(1-\frac{1}{2n_0}\Bigr)^4,\qquad
a_0:=\frac1{\lambda_0}\ge A_{\mathrm{ord}}(n_0):=\Bigl(\frac{2n_0}{2n_0-1}\Bigr)^4 .
\]
Earlier cubic values `(2n_0/(2n_0-1))^3`, `a_0(2)=64/27`, `a_0(4)=512/343`, and the cubic feasibility numbers are superseded.

In the boundary-branch Gram consumer, `K_1=a_0K_W/(4n_0)<=K_1^*=n_0(1-a)^2/[4(1+a)]` is equivalent to `a_0K_W<=n_0^2(1-a)^2/(1+a)`. Intersecting with the cap yields
\[
A_{\mathrm{ord}}(n_0)\,K_W\le n_0^2\frac{(1-a)^2}{1+a}.
\]
For `K_W=1,a=0,u=2,m=1,r=2,K_0=0`, set `x=A_{\mathrm{ord}}(n_0)/n_0^2=16n_0^2/(2n_0-1)^4`. Feasibility is `x<=1`, and the maximum allowed `a` solves `a^2-(2+x)a+(1-x)=0`:
\[
a_{\max}(n_0)=\frac{2+x-\sqrt{x^2+8x}}{2},\qquad
\Gamma_{\mathrm{bd}}=x+\frac{x^2}{3},\qquad
\varpi=\frac{1/2}{\Gamma_k}\ge \frac{0.5}{e^{\Gamma_{\mathrm{bd}}}},\qquad
m_*^{\mathrm{imp}}=\frac{\varpi}{16e^2\ell}.
\]

| `n_0` | `A_ord(n_0)` | `lambda_0` cap | `K_W` cap at `a=0` | `a_max` quartic (cubic stale) | `K_1` at minimal `a_0` | `Gamma_bd` | closed `varpi` / `m_*^{imp}` (`ell=2`) | exact product `varpi` / `m_*^{imp}` |
|---:|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 16 | 1/16 | 1/16 | infeasible at `K_W=1` | 4 (>1/4) | - | - | - |
| 2 | 256/81 | 81/256 | 81/64 | `(113-8√178)/81=0.077366512` (0.168033614) | 32/81 | `19648/19683=0.998221816` | `>0.184267 / >0.00077930` | `>0.225537 / >0.00095384` |
| 3 | 1296/625 | 625/1296 | 625/144 | 0.426671831 (0.468930626) | 108/625 | `96912/390625=0.248094720` | `>0.390143 / >0.00165000` | `>0.397050 / >0.00167921` |
| 4 | 4096/2401 | 2401/4096 | 2401/256 | 0.588460008 (0.612176420) | 256/2401 | `1909504/17294403=0.110411675` | `>0.447732 / >0.00189356` | `>0.449426 / >0.00190072` |
| 5 | 10000/6561 | 6561/10000 | 16.4025 | 0.679966603 (0.695031413) | 500/6561 | `8033200/129140163=0.062205280` | `>0.469844 / >0.00198708` | `>0.470426 / >0.00198953` |
| 8 | 65536/50625 | 50625/65536 | 49.438477 | 0.808726874 (0.814505010) | 2048/50625 | `156568576/7688671875=0.020363540` | `>0.489921 / >0.00207198` | `>0.489987 / >0.00207227` |

At `n_0=2`, the allowed fibre-margin window is `a_0 in [256/81,4]` (`lambda_0 in [1/4,81/256]`) at `a=0`, with `K_1=32/81<=K_1^*=1/2`, `Gamma_k<e^{19648/19683}<2.713453`; the earlier `a_0=2` sample is excluded. At `n_0=4`, `a_0 in [4096/2401,16]`, `K_1=256/2401<=1`. Using the exact 120-level dyadic product `prod_{j=1}^{120}(1+2K_1/(n_0 2^{j-1}-K_1))` sharpens the closed-form floors (last two columns). All consumer statements are conditional; actual-Wilson `(F_eff),(F),(W),(S),(B),(H1),(SO)/(CM),(C)`, diagonal limit/regularity, and mass gap remain `OPEN`.

## 4. Non-Wilson counterexamples and scope wall (`COUNTEREXAMPLE` in stated classes)

- Local hidden `SU(2)xZ2` layer: `lambda_min(D_block)<=48 r n'^4(1-\tanh\beta_2)<=96 r n'^4 e^{-2\beta_2}`, `alpha_D->infinity` while `W,kappa` stay unchanged; not actual SU(2) Wilson.
- Layered hidden holonomy constrained pure-link measure: `E'=0`, `Var>0`, `E[f|c]=0`, `C_A=infinity`; not actual Wilson.
- Dense reflection-positive Gaussian common mode: `R_coh/n'^3=Theta(n')` (`720/47` at `N=16,V=1,M=16`); nonlocal non-Wilson Gaussian.
- 4D Z2 Ising ordered-phase spin model: 16 spins, `n'=1`, `R(1/256)=3.6382e-12`; scalar Z2 Gibbs spin model, not gauge/Wilson.
- The actual-Wilson quartic flat mode is full-space, gauge-dependent, and has positive limiting eigenvalue `>=1/16`; it is not a gauge-invariant/topological hidden mode and not a positivity counterexample.

These witnesses show locality, reflection positivity, gauge invariance, Wilson-form plaquette weights, coarse `BP_loc`, or bounded covariance alone do not exclude hidden/common modes without a SU(2)-specific curvature-coupled estimate and a gauge-invariant-sector scope check.

## 5. Missing-estimate DAG and consumer constants (`PROVED-CONDITIONAL`; actual Wilson inputs `OPEN`)

At rung `j`, `alpha_D=1/lambda_min(D)`, `W=n_j'^2||C^*A^{-1/2}||^2`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `rho=1/lambda_min(D|_R)<=alpha_D`, `alpha_SDPI=1/lambda_min(S_V)>=alpha_D`. The conditional chain is: `(C)+(F_eff)` -> `(W)`; with `(S)+(B)`, `K_1` (effective `min(R_D,u-m)K_W/8` at scale `n_{j-1}`, or level-uniform `a_0K_W/(4n_0)`), `n_{j-1}>K_1`, `n_0>=2K_1`, gives `C_{B,j}<=(1+K_0/n_{j-1})(1+rK_1/(n_{j-1}-K_1))`, `Gamma_k<=exp(2K_inf/n_0+8rK_1^2/(3n_0^2))`, `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma_k`, and repaired gap `m_*^{imp}=varpi/(16e^2\ell)`. Full-space uniform `(F)` also requires `a_0>=A_ord(n_0)` and the boundary budget above. None of `(C),(F_eff),(F),(W),(S),(B),(SO)/(CM),(H1)`, diagonal limit/regularity, or actual-Wilson full-`beta_W` SU(2) spectra is proved; Smith `E`/mass-gap wall bridges have no fibre-margin edge.

## 6. Reproducibility and verified constants

Pure-stdlib exact `Fraction`/`Decimal` checks (102 PASS / 0 FAIL) independently verify: product-Haar count `N_hit=n'^3(n'+2)`, `lambda_min^{gi}=1+2/n'`; top-rung actual-Wilson constant `2211937/3056000>100/139`; `varpi=0.5e^{-7/12}=0.279017572885...`; `c_*=q=n'^2` counterexample for `n'=4,8,16`; GKS pair `P(+)=387/514`, `P(-1)=127/514`, `E=130/257`; hidden schedule `eps_j=2^{-(j+1)}`; block witnesses `rho=17/25,s=25/289,kappa=17/289`, hidden `rho=1,W=1,kappa=1/4,alpha_D=1/eps`, coupled-bottom `rho=alpha_D=k^2/2,W=4/k^2,kappa=1/2`, Schur attainment `alpha_D=2,W=1,kappa=1/2,alpha_SDPI=4`; anchor counts `(n'-1)^4`, exterior geometry, quartic `<` cubic for `n'=2..199`, infimum `1/16`, pair-union offsets `255/1295` at `n'=2` vs `8` at `n'=4`, S3 basis norm `13/6`; quartic window table and exact surd `a_max`, cubic-to-quartic constants replacement, and tamper controls rejecting stale cubic values. Independent replays of the five inherited late reports gave 70/0, 800/0, 229/0, 42/0, and 88/3 (the three failures being the two `n'=2` offset-count harness assertions and the non-orthonormal S3 norm assertion documented above).

**Bottom line.** The ordered/flat limit of actual 4D SU(2) Wilson block averaging has quartic minimum `(1-1/n')^4>=1/16` attained by gauge-dependent one-vertex loop-holonomy modes, correcting the cubic value that survives only for abelian gauge. This tightens the conditional consumer window (`a_0>=256/81` and `a_max=0.0773665...` at `n_0=2`) and lowers certified closed-form/product floors while keeping `m_*^{imp}>0`; the effective-range margin `rho` and sharp Schur ceiling are exact in the block class. Actual 4D SU(2) Wilson uniform tower fibre margin, curvature-coupled hidden-mode exclusion, full `beta_W>0` character-truncated spectra, and the continuum mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
