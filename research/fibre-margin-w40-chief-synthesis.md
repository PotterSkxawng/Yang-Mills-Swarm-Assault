# Fibre margin, D-block spectrum, and weighted M2: report synthesis

**Scope.** This synthesis covers exact finite-dimensional block algebra, finite-torus ordered-limit theorems for 4D SU(2) Wilson lattice gauge theory, non-Wilson model-class counterexamples, conditional consumer theorems, and errata adjudication. **No weak-coupling actual 4D SU(2) Wilson uniform fibre-margin theorem, curvature-coupled hidden-mode exclusion, mass gap, or Clay claim is proved; those remain OPEN.**

## 1. Verdict at a glance

1. **Actual 4D SU(2) Wilson weak-coupling uniform fibre margin `lambda_min(D_block) >= lambda_0 > 0` and curvature-coupled hidden-mode exclusion remain OPEN.** No weak-coupling proof and no actual-Wilson counterexample exists in this wave. An inherited finite top-rung strong-coupling bound (`|beta_W|<=1/100`, `n'>=8`, uniform in torus/aspect) is not a tower result.
2. **Exact fibre-margin/M2 block algebra is sharpened (PROVED, exact rational certificates).** Let `T=[[A,C],[C*,D]]` on `H_c (+) H_v` with `A>0`, `D>0`, `0<=T<=c0 I`, `c0=(L/n)^4>1` on legal cubes, `B=C* A^{-1} C`, `s=W/n'^2=lambda_max(B)`, `kappa=lambda_max(D^{-1}B)`, `alpha_D=1/lambda_min(D)`, `S_V=D-B`, `alpha_SDPI=1/lambda_min(S_V)`. With `R=range C*=range B`, the effective fibre margin
   `rho = ||(P_R D^{-1} P_R)|_R|| = 1/lambda_min(D|_R)`
   gives the sharp bound `kappa <= rho s` and `kappa = rho s` on top-`E` blocks; `rho <= alpha_D` with equality iff `R` meets the bottom eigenspace of `D`. Uniform `(W)=>M2` holds on a block class iff `sup rho < infinity`; `sup alpha_D < infinity` is sufficient but not necessary (hidden/decoupled modes: `D=diag(1,eps)`, `C=(1/2,0)` gives `rho=1`, `W=1`, `kappa=1/4` while `alpha_D=1/eps->infinity`). The literal `sup q<infinity`/`sup c_*<infinity` criterion fails when `W->0`: the admissible block `A=1`, `C=D=1/n'^2` has `W=kappa=1/n'^2`, `q=n'^2->infinity`, yet `(W)` (`K_W=1`) and M2 (`K_1=1`) hold.
3. **Schur threshold versus fibre margin is sharp (PROVED).** `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`; lower equality iff a bottom eigenvector of `D` lies in `ker B`; upper equality iff a bottom eigenvector `v` satisfies `Bv=kappa lambda_min(D)v` (non-scalar example `D=diag(1,2)`, `A=1`, `C=(1/2,0)`: `alpha_SDPI=4/3`). Under `alpha_D<=a0`, `W<=K_W`, `0<=T<=c0I`, put `q=a0 K_W/n'^2`: if `q<1`, `sup alpha_SDPI = a0/(1-q)` is attained exactly; if `q>=1`, `alpha_SDPI` is unbounded. Fibre margin plus weighted coherence alone bound the Schur threshold only when `a0 K_W<n'^2`.
4. **Effective-margin consumer theorem, strict hierarchy, and DAG (PROVED block algebra / PROVED-CONDITIONAL consumer).** Define `(F_eff): rho<=R_D`, `(F): alpha_D<=A_D`, `(S): alpha_SDPI<=u-m`. Then `(S)=>(F)=>(F_eff)` strictly: `n'=4, A=1, C=(1/4,0), D=diag(1,1/100)` gives `rho=1,W=1,kappa=1/16,alpha_D=alpha_SDPI=100` (raw margin 100x lossy); `T_c` (`A=D=1`, `C=c->1`) gives `rho=alpha_D=1`, `alpha_SDPI=1/(1-c^2)->infinity`. Under `(W),(S),(B)` the consumer chain holds with `K_1=min(R_D,u-m)K_W/8`, `kappa_j<=K_1/n_{j-1}`, `C_{B,j}<=(1+K_0/n_{j-1})(1+rK_1/(n_{j-1}-K_1))`, `Gamma_k<=exp(2K_inf/n_0+8rK_1^2/(3n_0^2))` (`n_0>=2K_1`), `BP(n_k,varpi)`, `m_*^imp=varpi/(16e^2 ell)`; raw `(F)` is redundant. A 27-node/29-edge acyclic consumer DAG with 17 missing gates shows fibre-side inputs reach the Wall-II block-averaging gap but have no path to mass-gap route `(B_*)`/`E` or constructive-existence gates `I1,I2,OPE,WARD,WIGHT`. Corrected `varpi=(1/2)exp(-7/12)=0.279017572885...`; effective sample `R_D=1` gives `K_1=1/8`, `logGamma=13/48`, `varpi~0.381372` vs raw `A_D=2`: `logGamma=7/12`, `varpi~0.279017573`.
5. **Corrected SU(2) flat/ordered-limit D-block spectrum (PROVED finite-torus actual 4D SU(2) Wilson ordered limit).** On every legal 4D torus `M=2L`, `n'=2n<M`, the flat-limit full-space minimum is
   `lambda_min(D_block^flat,SU(2)) = (1-1/n')^4`, global infimum `1/16` at `n'=2`,
   attained by gauge-dependent one-vertex holonomy-conjugation modes `f_{v,mu}=W_gamma-(1/2)tr(W_gamma)I_2` at a non-block vertex `v` (with `W_gamma=g_v h_mu g_v^{-1}`). This corrects the earlier cubic `(1-1/n')^3` single-link value for SU(2). The cubic value and infimum `1/8` survive for compact abelian `Z2`/`U(1)` gauge, where singleton vertex modes are inadmissible. The gauge-invariant flat fibre space remains trivial (`H_v^{gi}=0`); the limiting modes are full-space and non-gauge-invariant; finite large-`beta_W` `lambda_min<1` persists; `>=1/16>0` does not refute uniform positivity. The ordered phase caps any full-space `beta_W`-uniform lower bound: `lambda_0 <= (1-1/(2n_0))^4`, equivalently `a_0 >= (2n_0/(2n_0-1))^4`; at `n_0=2`, `a_0>=256/81` (not the superseded cubic `64/27`), so the algebraic seed sample `a_0=2` is excluded for full-range uniform `(F)`. With the Gram budget `a_0 K_W <= n_0^2(1-a)^2/(1+a)`, at `n_0=2,K_W=1,a=0` the allowed window is `a_0 in [256/81,4]`, `a_max=(113-8 sqrt(178))/81=0.077367`, and at the minimal point `a_0=256/81`: `K_1=32/81`, `K_inf=64/81`, `Gamma_bd=19648/19683`, `varpi~0.184267`, `m_*^imp(ell=2)~0.000779`.
6. **Non-Wilson counterexamples and errata (scope line-locked).** Local hidden `SU(2)xZ2` layer (`lambda_min<=96 r n'^4 e^{-2beta_2}->0`, `W,kappa` unchanged), dense reflection-positive Gaussian common mode (`720/47`, `Theta(n'^4)`), constrained pure-link layered hidden holonomy (`E'=0`, `C_A=infinity`), 4D Z2 Ising ordered-phase 16-spin witness (`R(1/256)=3.6382e-12`), and 4D positive local Gaussian `5/7<1` are counterexamples only in their stated non-Wilson classes; none is actual 4D SU(2) Wilson. Product-Haar at `beta_W=0` has corrected unit-plaquette count `n'^3(n'+2)` and gauge-invariant `lambda_min=1+2/n'` (old `(1+1/n')^2` wrong); first-order rigidity vanishes; the 2D Z2 `4x2` GKS numbers are corrected to `P(+)=387/514`, `P(-)=127/514`, `E=130/257` (old `E=387/514`, `P(-)=127/1028` conflated `E` with `P(+)`; GKS inequalities survive), with exact 2D spectrum `{289/273,3/2,835/546,2}` at `m=1/2`. Weak-coupling `beta_W>0` SU(2) character-truncated spectra remain OPEN.

## 2. Exact checks and reproducibility

A deterministic pure-Python-3-stdlib exact `Fraction`/integer harness (`222 PASS / 0 FAIL`, exit 0) re-verifies every inherited constant (legal `c0>1`, S1 admissibility `c0>=1+1/n'^2`, S2 tower non-realizability, lower-edge strictness/sharp infimum, hidden-layer count/bound/schedule, corrected product-Haar count `n'^3(n'+2)` and eigenvalue `1+2/n'`, consumer constants, chain/decoupled/product-Haar errata) and every newly accepted claim above: effective-margin examples, sharp Schur ceiling/treshold witnesses, the `q`-counterexample, GKS arithmetic, quartic SU(2) flat-limit values and ordered caps, effective consumer sample `logGamma=13/48`, and the quartic-recomputed ordered-phase window/constants.

## 3. Missing-estimate DAG (all actual-Wilson nodes OPEN)

- `(F_eff)` uniform `rho_j<=R_D` (or directly `c_*<=C`); if full-space uniform in `beta_W`, `a_0>=(2n_0/(2n_0-1))^4`, `lambda_0<=1/a_0`, and Gram budget `A_ord^q(n_0)K_W<=n_0^2(1-a)^2/(1+a)`.
- `(F)` uniform `alpha_{D,j}<=a_0` (implies `(F_eff)`, not necessary).
- `(W)` uniform weighted coherence `W_j<=K_W` (product-Gaussian/4-star only; actual Wilson OPEN).
- `(S)` uniform SDPI margin `alpha_{SDPI,j}<=u-m` (implies `(F)`, not implied by fibre margin alone; `(F)+(W)` finite only if `a0K_W<n'^2`).
- `(B)` relative coarse excess `beta_{0,j}<=1+K_0/n_{j-1}`.
- `(SO)/(CM)` summable seam Gram or common-mode elimination for all-`g` coherence.
- `(C)/(CP)` SU(2)-specific curvature-coupled estimate excluding forgotten topological fibre sectors/exterior-visible hidden holonomy; continuous-SU(2) tubular modulus.
- `(H1)` + Def.-44/regularity, plus independent cross-wall `SC-W`, `FT-W`; existence gates `I1,I2,E` have no fibre-side input.

**No-go synthesis (model-class theorems).** Any actual-Wilson proof using only one of: (i) locality/finite-range/positivity/reflection positivity/gauge invariance/Wilson-form on a factorized group with a forgotten sector; (ii) constrained pure-link layered `E+FVC+(H1)+RP+BP_loc` without isotropic 4D curvature; (iii) incidence counting/translation covariance/bounded covariance/RP without `(CM)` or `(SO)`; (iv) `alpha_D<=a0` alone (or `(F)+(W)` alone) to bound the Schur/SDPI margin; or (v) naive S1 `c0=1`, S2 tower realization, literal `q`/`c_*` iff, or the cubic SU(2) flat-limit constant - cannot succeed. The missing inputs remain the weak-coupling actual-Wilson `(F_eff)`/`(S)` under curvature coupling and coherence common-mode/seam control.

## 4. Status summary

| Item | Label | Scope |
|---|---|---|
| Actual-Wilson weak-coupling uniform fibre margin / curvature-coupled hidden modes | OPEN | actual 4D SU(2) Wilson |
| Effective-margin/M2 block algebra, Schur ceiling, equality characterization | PROVED | finite-dimensional block class |
| Effective-margin Consumer Theorem, strict hierarchy, DAG | PROVED / PROVED-CONDITIONAL | block algebra; conditional for actual Wilson |
| Flat/ordered-limit SU(2) D-block spectrum `(1-1/n')^4`, infimum `1/16`; abelian cubic `(1-1/n')^3`, infimum `1/8` | PROVED | finite-torus ordered/flat limit, full-space |
| Ordered-phase cap/feasibility and consumer cards | PROVED finite-torus ordered cap / PROVED-CONDITIONAL cards | full-space ordered mode; weak-coupling inputs OPEN |
| Hidden-layer, dense RP Gaussian, layered hidden holonomy, 4D Z2 Ising, 4D Gaussian witnesses | COUNTEREXAMPLE | stated non-Wilson model classes only |
| Weak-coupling `beta_W>0` SU(2) character-truncated D-block spectra | OPEN | actual 4D SU(2) Wilson |
| Mass gap / Clay | OPEN | - |

No external material was copied; standard GKS/Griffiths inequalities for ferromagnetic Z2 lattice gauge are used only as a comparison lemma. No actual-Wilson continuum, mass gap, or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
