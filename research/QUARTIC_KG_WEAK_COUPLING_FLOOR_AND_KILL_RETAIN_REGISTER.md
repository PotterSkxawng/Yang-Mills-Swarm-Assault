# Sharp quartic weak-coupling floor for the gauge-compression fibre block

## Summary card

- **Main results (all `PROVED`):** Let `mu_beta` be the actual 4D SU(2) Wilson Gibbs measure on a finite even periodic 4D torus with the straight-path `b=2` block map and legal cube side `n'=2n`. Let `K_g = A'^perp cap ker U^*` be the gauge-covariant fibre block in the four-block decomposition `A'^perp = W (+) K_g`, and `L' = n'^{-4} sum_x (I - P'_x)`. Then:
  1. For every non-block vertex `v` and every direction `mu`, the centered holonomy-conjugation mode `f_{v,mu}(U) = W_gamma(U) - (1/2) tr(W_gamma(U)) I_2` belongs to `K_g` at every finite `beta_W>0` and at the flat ordered endpoint.
  2. `limsup_{beta_W -> infinity} lambda_min(L'|_{K_g}) <= (1 - 1/n')^4`, and at the flat ordered endpoint `lambda_min(L'|_{K_g}) = (1 - 1/n')^4` exactly.
  3. Consequently every full-space `(H2)` pair satisfies the weak-coupling floor
     `liminf_{beta_W -> infinity} C_A^{min,full}(n', beta_W) >= (n'/(n'-1))^4` for `n' >= 2`; values `16, 256/81, 1296/625, 4096/2401` at `n'=2,4,6,8`.
  4. This is strictly sharper than the previous cubic `K_g` ceiling `((n'-1)/n')^3` and floor `(n'/(n'-1))^3` (e.g. `16` vs `8` at `n'=2`). The previous cubic statements remain true but non-sharp and are superseded as sharp constants; the statement that no better trial vector was known is refuted by the explicit mode `f_{v,mu}`. At rung 1 of a dyadic tower (`n'=2n0`), `(n'/(n'-1))^4 = (2n0/(2n0-1))^4`, exactly the quartic ordered-phase fibre-margin cap.
- **Scope.** Actual 4D SU(2) Wilson measure on a finite even periodic torus, straight-path `b=2` block map, `beta_W -> infinity` weak-coupling limit and flat ordered endpoint only; `C_A` is the gauge-variant full-space `(H2)` constant, not the physical gauge-invariant `(H2)` constant. No all-`beta`, all-tori, uniform-in-torus, mass-gap or continuum claim is made.
- **Constants.** `(1-1/n')^4`: `1/16, 81/256, 625/1296, 2401/4096` at `n'=2,4,6,8`; quartic floor `(n'/(n'-1))^4`: `16, 256/81, 1296/625, 4096/2401`; old cubic floor `8, 64/27, 216/125, 512/343`; ordered-phase cap `(2n0/(2n0-1))^4`: `16, 256/81, 1296/625, 4096/2401, 10000/6561` for `n0=1..5`.
- **Certification.** A pure-stdlib exact-rational check suite (`129 PASS / 0 FAIL`) certifies the quartic/cubic identities, ordered-phase agreement, skeleton/gauge combinatorics on finite 4D tori, nonabelian conjugation averages and the arithmetic witnesses in the kill/retain register below.
- **One-line summary.** The explicit one-vertex holonomy-conjugation mode lies in the gauge-compression `K_g` block and sharpens the weak-coupling full-space `C_A` floor from cubic `(n'/(n'-1))^3` to quartic `(n'/(n'-1))^4` (`16` at `n'=2`), matching the quartic ordered-phase constant.

## 1. Setting and inherited facts

On a finite even periodic torus `Lambda_M`, let `c` be the straight-path `b=2` block map, `Q=E[.|c]=U U^*`, `P=I-Q`, `T_c=U L_c U^*`, `P'_x=E[.| links outside the cube V_x]`, and `L'=n'^{-4} sum_x (I-P'_x)`. The exact four-block decomposition is
`L^2 = U A'^c (+) H_perp (+) W (+) K_g`, with `A'=U A'^c (+) H_perp` the gauge-invariant subspace, `A'^perp = W (+) K_g`, and `K_g = A'^perp cap ker U^*`. Writing `L' = [[L_WW, L_WK],[L_KW, L_KK]]` on `W (+) K_g`, full-space `(H2)` implies the exact necessary `K_g` floor
`C_A >= 1/lambda_min(L_KK)`, where `L_KK = P_{K_g} L' P_{K_g}` and `lambda_min(L_KK)=inf_{0 != k in K_g} <k,L' k>/||k||^2`.
This follows by testing the four-block form `[[L_WW - C_B^{-1} T_c|_W, L_WK],[L_KW, L_KK - C_A^{-1} I]] >= 0` on vectors `(0,k)`, `k in K_g`.

For a non-block vertex `v notin B = {2y}` and a noncontractible loop `gamma` based at `v` in coordinate direction `mu`, let `W_gamma(U)` be its holonomy and
`f_{v,mu}(U) = W_gamma(U) - (1/2) tr(W_gamma(U)) I_2`.
Take any nonzero real matrix entry of `f_{v,mu}` as a scalar function. At the flat/ordered endpoint `beta_W -> infinity`, the Wilson measure concentrates on flat connections. There `W_gamma = g_v h_mu g_v^{-1}`, the mode satisfies `E[f_{v,mu}|c]=0`, and its exact `L'`-eigenvalue is
`P'_x f = 0` if `v in I_x = x+{1,...,n'-1}^4` and `P'_x f = f` otherwise, hence
`L' f_{v,mu} = ((n'-1)^4/n'^4) f_{v,mu} = (1 - 1/n')^4 f_{v,mu}`.
The flat/ordered full-space fibre minimum is therefore `(1-1/n')^4`, with global infimum `1/16` at `n'=2` (one-vertex modes are admissible for SU(2) because conjugation is nontrivial; for abelian groups the cubic value `(1-1/n')^3` survives). At finite large `beta_W`, the bounded mode's Rayleigh quotient converges to `(1-1/n')^4` as `beta_W -> infinity`.

## 2. Lemma 1: the mode lies in `K_g`

**Lemma 1 (`PROVED`, every finite `beta_W>0` and the flat endpoint).** For every `v notin B={2y}` and every nonzero real matrix entry `f` of `f_{v,mu}`,
`f in A'^perp cap ker U_beta^* = K_g^beta`.

**Proof.** Every fine edge has at least one non-all-even endpoint. Consider the local gauge transformation `g` supported at `v` (identity elsewhere), with `v` non-all-even.

1. `c(g.U)=c(U)`: the coarse field is built from the two-link skeleton paths `(2y,mu),(2y+e_mu,mu)`. A non-even vertex `v` is either the midpoint `2y+e_mu` of exactly one skeleton path, where the two link factors transform by `g_v^{-1}` and `g_v` and cancel, or it meets no skeleton link at all. Hence every coarse link product, and therefore `c`, is unchanged.
2. `f in ker U_beta^*`: for every `c`-measurable bounded `F`, `F(g.U)=F(U)`. Gauge invariance of the Wilson measure gives `E[F(c) f] = E[F(c) f(g.U)]`. Averaging `g_v` over Haar `SU(2)` sends the traceless matrix `f` to `0` (Schur orthogonality, `int k A k^{-1} dk = (tr A/2) I`); exact `S3` finite-group certification of the same identity is in the check suite). Hence `E[F(c)f]=0` for all such `F`, so `U_beta^* f=0`.
3. `f in A'^perp`: `A'` is the gauge-invariant subspace. For any gauge-invariant bounded `phi`, averaging the same identity `E[phi f]=E[phi f(g.U)]` over `g_v` gives `0`; thus `f` is orthogonal to `A'`.

The same argument applies to the flat endpoint measure. Therefore `f in K_g` at every finite coupling and at the flat endpoint. `f` is nonzero: `E|f|_F^2 = 3/2 > 0`. ∎

## 3. Theorem 2: sharp quartic ceiling and exact flat `K_g` value

**Theorem 2 (`PROVED`, actual finite-torus 4D SU(2) Wilson).** For every legal even torus and `n' >= 2`:
1. For every `0<beta_W<infty`, `lambda_min(L_KK(beta_W)) <= R_beta(f) := <f,L'_beta f>_{mu_beta}/||f||_{mu_beta}^2`, where `f` is any nonzero real entry of `f_{v,mu}`.
2. `limsup_{beta_W -> infinity} lambda_min(L_KK(beta_W)) <= (1 - 1/n')^4`.
3. At the flat ordered endpoint, `lambda_min(L_KK^{flat}) = (1 - 1/n')^4` exactly.
4. `liminf_{beta_W -> infinity} C_A^{min,full}(n',beta_W) >= (n'/(n'-1))^4` for `n' >= 2`.

**Proof.** (1) By Lemma 1, `f in K_g^beta`; the minimum over all nonzero `K_g` vectors is bounded above by the Rayleigh quotient of `f`.

(2) The bounded mode's Rayleigh quotient satisfies `R_beta(f) -> (1-1/n')^4` as `beta_W -> infinity` (weak-coupling concentration on flat connections; continuous finite ratio of expectations; the mode is already in `ker U_beta^*`). Taking `limsup` in (1) gives (2).

(3) At the flat endpoint `K_g^flat subset H_v^flat = ker U_infty^*`. The flat full-space minimum over `H_v^flat` is `(1-1/n')^4` (attained by the singleton-support mode `f_{v,mu}`). Hence the minimum over the subspace `K_g^flat` is at least `(1-1/n')^4`; Lemma 1 gives the trial in `K_g^flat` attaining `(1-1/n')^4`, so equality.

(4) The necessary `K_g` floor gives, for every `beta_W>0`,
`C_A^{min,full}(n',beta_W) >= 1/lambda_min(L_KK(beta_W)) >= 1/R_beta(f)`. Since `R_beta(f) -> (1-1/n')^4 > 0`, taking `liminf` yields `>= (n'/(n'-1))^4`. ∎

| `n'` | old cubic ceiling `(1-1/n')^3` | new quartic ceiling `(1-1/n')^4` | old cubic floor `(n'/(n'-1))^3` | new quartic floor `(n'/(n'-1))^4` |
|---:|---:|---:|---:|---:|
| 2 | `1/8` | `1/16` | `8` | `16` |
| 4 | `27/64` | `81/256` | `64/27` | `256/81` |
| 6 | `125/216` | `625/1296` | `216/125` | `1296/625` |
| 8 | `343/512` | `2401/4096` | `512/343` | `4096/2401` |

**Corollary 3 (ordered-phase agreement).** At rung 1 of a dyadic tower, `n'=2n0`, so
`(n'/(n'-1))^4 = (2n0/(2n0-1))^4`, exactly the quartic ordered-phase fibre-margin cap. Thus the weak-coupling full-space `C_A` floor is locked to the ordered-phase cap and cannot be improved without violating the quartic ordered-phase theorem.

**Residual open status.** Whether `lambda_min(L_KK)(n',beta_W) -> 0` for fixed legal `n'>=2` as `beta_W -> infinity`, and the exact limit if it exists, remain open; any such limit is now bounded above by `(1-1/n')^4`. Uniform-in-`beta_W` positive lower bounds on `lambda_min(L_KK)`/`lambda_min(S)`, the exact Schur threshold, all-`beta`/all-tori `(H2)`/`(H2)_diag`/`(H1)`/`BP_loc`, uniform tower fibre margins, mass gap and continuum limits remain open.

## 4. Kill/retain decisions from coherence, fibre, SDPI and separator findings

These are exact source/arithmetic decisions, scoped as stated; finite-group, layered and conditional results are never promoted to actual 4D SU(2) Wilson theorems.

- **Coherence:** signed and unsigned cut-channel factorization is killed for actual Wilson at small nonzero `beta_W` (`<W_{x_*},W_{y_*}>_beta = beta_W^2/16 + O(beta_W^3) != 0` with disjoint cut tags). The first-order theorem `R_coh^(1) <= 3n'^2` BASE / `5n'^2` SITE is retained only for the direction-staggered dimer S-map; canonical even-site C-map first-order all-`g` coherence is open. The leading coarse-plaquette trial law is `R_coh^(1)(g_P) = n'(7n'^2+8)/(5n'+8)` (`120/7` at `n'=4`, not `15/11`). Corrected BASE weighted constants are `N_touch = n'^2(n'+1)(n'+3)`, `L/beta^2 = (5n'+8)/[16n'(n'+1)(n'+3)]`, `W/beta^2 = (7n'^2+8)/[16n'^2(n'+1)(n'+3)]` (`n'=4: 1/80, 3/224`, not `7/576, 5/384`). The sharp-family operator identity is `W_op = kappa/(1+sqrt(kappa)) = kappa/alpha_D` (not `kappa`), and the universal `L<=1` p=2 feed is `3 alpha_D/(4n^2)` BASE / `5 alpha_D/(4n^2)` SITE (not `3/8, 5/8`). Product-Gaussian testbed `K_W^*=2` via the repaired L-chain remains a testbed theorem only; all-order actual-Wilson coherence remains open.
- **Fibre margin:** the cubic SU(2) flat-limit spectrum `(1-1/n')^3` is killed; the quartic `(1-1/n')^4` with infimum `1/16` replaces it. Cubic ordered-phase consumer points are killed: `a0=512/343 < 4096/2401` and `64/27 < 256/81`, and quartic+SDPI boundary feasibility `(n0+1)A4(n0)<=2n0` fails at `n0=1..4`, first holding at `n0=5` (`A4=10000/6561`). The printed lower Schur equality criterion is refuted by `A=I2,C=diag(0,1),D=diag(1,3/2)` (`alpha_D=1, alpha_SDPI=2`) and `A=I2,C=diag(0,1/4),D=diag(1/2,1/2)` (`alpha_D=2, alpha_SDPI=16/7`); the corrected criterion is `B <= D - lambda_min(D) I`. The cubic weak-coupling `K_g` ceiling/floor is superseded by the quartic theorem above. Hidden-layer, dense-RP, layered-holonomy and Ising counterexamples remain non-Wilson scope-walled; the flat full-space soft mode is gauge-dependent, while the gauge-invariant flat fibre is trivial.
- **SDPI Gram:** the conditional SDPI Gram bootstrap chain survives as proved-conditional on a 27-node acyclic non-circular DAG with open leaves `(M1)-(M4)`, all-tori `(H1)`, `A'` and summability; every algebraic leaf closes conditionally. Killed corrections: the margin-envelope-to-sharp-closure DAG edge (`C_B**=5/3` vs `C_B*=3` at the benchmark); the printed general-`p` `k=1` threshold must be `n0^p m_M^2/u0^2` (`p=2` witness `K1=2/9` gives `q1=4/7`, repaired `K1=4/9` gives `q1=1`); the fine infinite-threshold bracket is `(0.5208622159978,0.5208622159979)`; the finite `h=2` threshold is `0.4867253744...` in `(0.486725374,0.486725375)` and the previously quoted `0.486726955912...` is the reciprocal of a bracket endpoint; the canonical margin wording is `alpha<=u0=1+a` with `a>=0`, product Haar obstructing only a fixed gap `1-m`. Genuine finite conditional-expectation realization and exact four-state reversible Dirichlet-form realization of the scalar extremizer are retained as finite-model theorems only.
- **Separators:** the two-block identity `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min_perp)` and its floor corollaries are killed; the four-block `W (+) K_g` coupled Schur criterion replaces them (`W` floors `2/3` Haar, `6/7` weights `(3,1)`). The operator norm is `Lambda(g)=max |c_rho|/d_rho` (`n'`-independent), not `beta_{n'}(g)`: the D8 `chi_2` witness gives `m^2 Lambda^2 rho_240 > 1/512 = m^2 beta_4^2`; rates `127/128` and `511/512` are killed and the corrected SU(2) fundamental values are `63/64` at legal `m=1/4` and `15/16` at the boundary, with adjoint `323/324`. The zero-coupling sharp margin is `1+2/n` (anchor count `n^3(n+2)`), not `(1+1/n)^2`; at every positive `beta_W` it is strictly `<1+2/n`. The nonabelian layered separator capacity `[(b^2-1)^2/b^4] m^2 v L0/n0` and ceiling `(1-b^-2)^2` (`9/16` at `b=2`, capacity `9/64`) survive in the constrained pure-link layered class; weak isotropic reweighting shows qualitative temporal/isotropic positivity is insufficient, leaving quantitative plane-(1,4) curvature coupling open for actual Wilson. Finite-model exact `W`-floor `273/269 > 5963867/5900463` and the coupled Schur failure witness are retained at their finite-model scope.
- **Open firewall:** all actual-Wilson all-`beta`/all-tori `(H2)`/`(H2)_diag`, `(H1)`, positive-coupling `BP_loc`, SDPI `(M1)-(M4)`, uniform fibre margin, constructive existence inputs, mass gap and Clay remain open.

## 5. Reproduction and credits

The exact-rational check suite (`129 PASS / 0 FAIL`) covers: quartic vs cubic values, difference identity and reciprocal floors for `n'=2..12`; `A_ord(n0)` agreement for `n0=1..8`; exhaustive straight-path skeleton/gauge-fixing combinatorics on 4D tori `M=4,8`; exact `S3` conjugation-average testbed; and every arithmetic witness in §4, plus negative/tamper controls. All arithmetic is exact `Fraction`, deterministic and uses only the Python standard library.

Read-only internal results built on: the quartic flat-limit spectrum theorem for 4D SU(2) Wilson; the four-block gauge-compression `K_g` floor; the quartic ordered-phase cap and its correction of cubic consumer constants; the corrected class-layer `BP_loc` rate and separator constants; the conditional Corollary 102 DAG and its errata; and the exact nonabelian class-function testbeds. No external material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
