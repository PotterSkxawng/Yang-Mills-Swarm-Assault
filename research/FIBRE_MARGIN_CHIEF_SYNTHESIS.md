# Fibre margin `alpha_D`, D-block spectrum, and weighted M2: exact constants, obstructions, and the missing-estimate map

## Summary

We synthesize the fibre-margin campaign for actual 4D SU(2) Wilson block averaging. The uniform lower bound `lambda_min(D_block) >= lambda0 > 0` along the dyadic tower remains **open** for actual 4D SU(2) Wilson: no proof and no actual-Wilson counterexample are obtained. What is settled, with exact rational arithmetic, is: (i) the sharp `(W) <-> M2` block sandwich and its edge admissibility/attainability, including the repair of an inadmissible `c0=1` sharpness witness; (ii) the sharp Schur-threshold-vs-fibre-margin bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)` with an exact family where `alpha_D=1` stays bounded while `alpha_SDPI` blows up; (iii) a hypothesis no-go map showing that locality, reflection positivity, gauge invariance, Wilson-form product structure, local cube-chain gaps plus coarse block-averaging, or incidence counting alone cannot prove the actual-Wilson bound, with explicit non-Wilson witnesses; and (iv) the exact missing-estimate dependency graph for the block-averaging consumer.

## 1. Exact block algebra and admissibility repairs

Let `T = [[A, C], [C*, D]]` on `H_c (+) H_v` with `A > 0`, `D > 0`, and `0 <= T <= c0 I`, where in the base-in-cube block convention `c0 = (M/n')^4 = (L/n)^4 > 1` on every legal torus (`n' < M`). Put `B = C* A^{-1} C`, `alpha_D = 1/lambda_min(D)`, `W = n'^2 ||C* A^{-1/2}||^2`, and `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`. Then:

- **Exact sandwich (`PROVED`, block algebra; exact rational checks).**
  `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`, equivalently `n'^2 lambda_min(D) kappa <= W <= n'^2 lambda_max(D) kappa`.
  Consequently `M2 => W` with `W <= c0 K1`; `(W)` plus fibre margin `alpha_D <= a0` implies `kappa <= a0 K_W/n'^2`; on an operator class, uniform `(W) => M2` holds with finite constants iff `sup alpha_D < infinity`.
- **S1 boundary case.** `A=1, C=1/n', D=1/n'^2` has `W=1`, `alpha_D=n'^2`, `kappa=1`, `lambda_max(T)=1+1/n'^2`. It is admissible in `0 <= T <= c0 I` iff `c0 >= 1 + 1/n'^2`. The old `c0=1` instance is inadmissible; every legal integer cube-Dirichlet torus (`n'=2n`, `L>n`, `c0=(L/n)^4`) satisfies the condition automatically.
- **Lower edge strict, sharp infimum.** For every finite nonzero admissible block with `W>0`, `T <= c0 I` forces `C` to annihilate the top `c0`-eigenspace of `D`, so `kappa > W/(c0 n'^2)`: the lower edge is strict. The constant `c0` is the sharp infimum, approached by `A=1`, `C=delta(c0-1)/2`, `D=c0-delta`, which satisfies `0<T<=c0I` and has `kappa/(W/(c0 n'^2))=c0/(c0-delta) -> 1`. The alternative chain with `tau=lambda_max(D)` has equality for S1 at `tau=1/n'^2`; the two chains must not be conflated.
- **S2 tower scope.** `A=1, C=1, D=n'^2` is inadmissible whenever `n'^2 > c0`; along any fixed-`c0` dyadic tower it eventually fails. It is not excluded pointwise at small `n'` if `c0` is large enough.
- **Sharp Schur bracket (`PROVED`).** With `S_V = D - B`, `alpha_SDPI = 1/lambda_min(S_V)`, and `kappa = lambda_max(D^{-1}B) < 1` for positive `T`: `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`. The upper bound is attained exactly when `D` is scalar; for `T_c=[[1,c],[c,1]]`, `alpha_D=1`, `kappa=c^2`, `alpha_SDPI=1/(1-c^2) -> infinity` as `c -> 1`. Thus fibre margin alone does not bound the exact Schur/SDPI threshold; an independent margin is required. With weighted coherence, `alpha_D W/n'^2 < 1` gives `alpha_SDPI <= alpha_D/(1-alpha_D W/n'^2)`, sharp on `T_c`.
- **Exact 1D Z2 block testbed (model-class).** On a 4-site fine Z2 spin torus with two length-2 blocks (`n'=2, c0=2`), exact rational spectra are `spec(A)={1^2,(3/2)^2,7/4,2^3}`, `spec(D_block)={1^2,3/2,7/4,2^3}`, `spec(B)={0^6,1/28}`, `spec(S_V)={1^2,3/2,12/7,2^3}`, `spec(D^{-1}B)={0^6,1/49}`; hence `alpha_D=1, alpha_SDPI=1, W=1/7, kappa=1/49`, and the lower sandwich edge `1/56 < 1/49 < 1/28` is strict.

## 2. Spectra and tower arithmetic

- **Product Gaussian, all chaos `m>=1` (`PROVED` exact):** `sigma(D_block,1)={1}`, `sigma(D_block,2)={1,1+1/(2n')}`, and for `m>=3`, `sigma(D_block,m)={1, 1+2^{1-m}/n', 1+1/n' (m-2 times)}`; `lambda_min=1`, `alpha_D=1`.
- **Product Haar at `beta_W=0` (`PROVED`, legal torus, base-in-cube; corrected):** a unit plaquette's four links have three distinct base sites (`x` twice, `x+e0`, `x+e1`), so the cube-hit union is `N_hit=3n'^4-2(n'-1)n'^3=n'^3(n'+2)` (an older `(n'+1)^2 n'^2` was the four-vertex square union and overcounts by `n'^2`). Hence `lambda_min(D_block^{gi}, beta_W=0)=1+2/n'>1` (`2, 3/2, 5/4` at `n'=2,4,8`), `alpha_D=(1+2/n')^{-1}`; the full (non-gauge-invariant) space has `lambda_min=1`. First-order perturbation in `beta_W` is rigid: `R(beta_W)=1+2/n'+O(beta_W^2)` with vanishing `O(beta_W)` term.
- **4D Z2 Ising ordered phase (`PROVED` finite computation; local scalar spin model, non-gauge/non-Wilson):** on the 16-spin torus `(Z/2)^4`, `n'=1`, the hidden magnetization `f=sum tau_x` lies in `H_v` and has exact rational Rayleigh quotient `R(1/256)=3.638200861650219e-12`, `R(1/2)=3.8534e-3<1/100`; so `lambda_min(D_block)<=R<1/100` for listed `x<=1/2`. This witnesses hidden-phase behaviour in a scalar Gibbs model, not actual Wilson gauge theory.
- **2D Z2 `4x2 -> 2x1`, `n'=2` (`UNCERTIFIED` here):** an inherited numerical table (`lambda_min(D_block)` rising `1->4/3`, `alpha_D` falling `1->0.76078`, exact Schur `C_A^{min}=1`) is flagged for a rectangular index bug (`k//Ly` vs `k//Lx`) and convention mask mismatch; only exact weights at `m=1/2` (`E[sigma_p]=387/514>1/2`, `P(sigma_p=-1)=127/1028<1/4`) are quoted context. Do not cite the table as certified until a clean-room rerun.
- **Hidden global mode (`PROVED`, finite geometry):** `T sigma=0`, hence `lambda_min(D_block)=0`.
- **Tower counts:** legal `n'<M` gives `c0=(M/n')^4>1`; a hidden-loop cube hits `M n'^3 = (M/n') n'^4 = r n'^4` cubes. In the quantitative hidden-layer schedule, listed beta values `6.09448, 7.82735, 9.56022, 11.29309` at `n'=4,8,16,32`, `r=4` correspond to targets `epsilon_j=2^{-(j+1)}` via `beta_j=(1/2)log(96 r n_j'^4/epsilon_j)`; an earlier text displaying `epsilon_j=2^{-j}` is off by `(1/2)log 2` relative to the table, while the bound and formula stand.

## 3. Non-Wilson obstruction witnesses and hypothesis no-go map

**Theorem (model-class obstruction synthesis).** A proposed proof of actual 4D SU(2) Wilson `lambda_min(D_block)>=lambda0>0` or of uniform `(W)=>M2` cannot succeed using only any one of the following hypothesis sets:

1. **Locality + finite range + positivity + gauge invariance + reflection positivity + Wilson-form plaquette Gibbs weight on a factorized gauge group with a forgotten sector.** The local product `SU(2) x Z2` hidden-layer measure is local, finite-range, reflection-positive, gauge-invariant, and pushes forward to SU(2) Wilson; its hidden-loop Dirichlet energy satisfies `E'_{n'}(f_gamma) <= 48 r n'^4(1 - tanh beta_2) <= 96 r n'^4 e^{-2beta_2}`, so `lambda_min(D_block) <= E' -> 0` and `alpha_D -> infinity` on a fixed torus and along the dyadic tower with `beta_{2,j} ~ (1/2)log(96 r n_j'^4/epsilon_j)`. The hidden Z2 sector is orthogonal to coarse SU(2) functions, leaving `W` and `kappa` unchanged; hence fibre margin is not necessary for `W/M2`. Any actual-Wilson proof must use SU(2)-specific curvature coupling and rule out forgotten local topological/defect fibre sectors.
2. **Constrained pure-link layered law satisfying `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',1)` without finite-beta isotropic 4D plaquette curvature.** The layered separator on any compact group with a nontrivial character (including `SU(2)`) satisfies `BP_loc(n',1)` with `epsilon=(n_0/L_0)^4`, coarse product-Haar pushforward, `D=0`, and reflection positivity, yet a global hidden holonomy `f_4` has `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `E[f_4|c]=0`, so `C_A=+infinity` and the diagonal block-spin split fails. Local cube-chain decay plus coarse block-averaging plus reflection positivity cannot replace finite-beta plaquette curvature coupling; an exterior-invisibility estimate is needed.
3. **Incidence counting + translation covariance + bounded positive-definite covariance + reflection positivity for coherence/seam Gram without common-mode elimination or summable seam Gram.** The dense reflection-positive Gaussian common-mode model gives `R_coh = M*3(N-V)/(3N-V) = 3MO/(2N+O)`, equal to `720/47 = 15.319...` at `N=16,V=1,M=16`, and `R_coh/n'^3 = Theta(n') -> infinity` on bounded-aspect 4D block tori. Common-mode elimination or a summable seam Gram is essential.
4. **Fibre margin alone to bound the Schur/SDPI threshold.** `T_c` above keeps `alpha_D=1` fixed while `alpha_SDPI=1/(1-c^2)->infinity`.

All witnesses are non-Wilson model-class counterexamples; none is an actual 4D SU(2) Wilson counterexample. They constrain what any actual-Wilson proof must use and show why the actual-Wilson target stays open.

## 4. Consumer bridge and exact missing-estimate dependency graph

For each rung `j` of a fixed-aspect dyadic tower: `alpha_D=1/lambda_min(D)`, `W=n'^2||C*A^{-1/2}||^2`, `kappa=||A^{-1/2}CD^{-1}C*A^{-1/2}||`, `S_V=D-C*A^{-1}C`, `alpha_SDPI=1/lambda_min(S_V)>=alpha_D`. The conditional consumer theorem assumes uniformly on rungs `j=1..k`:
- `(F)` fibre margin `alpha_{D,j} <= a0 < infinity`;
- `(W)` weighted coherence `W_j <= K_W < infinity` (or direct `(M2)` `kappa_j <= K1/n_j'^2`);
- `(S)` SDPI coarse margin `alpha_{SDPI,j} <= u-m`, `m>0`, `u>=1/2`;
- `(B)` relative coarse excess `beta_{0,j} <= 1+K_0/n_{j-1}`, `n_{j-1}>K1`.

Then `K1 = a0 K_W/8`, `r = u/m > 1`, `K_inf = K_0 + r K1`, the Gram product obeys `C_{B,j} <= (1+K_0/n_{j-1})(1+r K1/(n_{j-1}-K1))`, `Gamma_k <= exp(2 K_inf/n_0 + 8 r K1^2/(3 n_0^2))`, the coarse block-averaging estimate holds with `varpi = min(1/2,1/u)/Gamma_k`, and the repaired gap is `m_*^{imp} = varpi/(16 e^2 ell)` with `ell = n_0 a0`. Sample certified arithmetic (`n_0=2, a=0, u=2, K_0=0, a0=2, K_W=1`): `K1=1/4 <= K1*=1/2`, `r=2`, `K_inf=1/2`, `log Gamma <= 7/12`, `Gamma <= 1.792002`, `varpi >= 0.279017573` (a displayed `0.279018` is rounded up).

| Missing estimate | Exact statement | Current status | If it fails |
|---|---|---|---|
| `(F)` fibre margin | `exists a0<infty` uniform in rung/tower/intermediate laws: `alpha_{D,j}<=a0` (`lambda_min(D_block)>=1/a0`) | OPEN for actual 4D SU(2) Wilson | consumer cannot start; hidden Z2 witness shows non-Wilson failure |
| `(W)` or direct `(M2)` | `W_j<=K_W` or `kappa_j<=K1/n_j'^2` uniformly | OPEN actual Wilson; product-Gaussian `K_W=1` conditional on residual parallel-slice lemma | no M2 transport, no Schur bound |
| `(S)` Schur/SDPI margin | `alpha_{SDPI,j}<=u-m` uniformly, `m>0` | OPEN actual Wilson; not implied by `(F)` (`T_c` blow-up) | Gram/block-averaging proof fails despite `(F)+(W)` |
| `(B)` relative coarse excess | `beta_{0,j}<=1+K_0/n_{j-1}` | OPEN actual Wilson | Gram product diverges |
| `(SO)/(CM)` | summable seam Gram or common-mode elimination for all-gauge coherence | OPEN actual Wilson; dense RP Gaussian shows incidence+RP insufficient | coherence can blow up as `Theta(n'^4)` |
| `(C)` curvature coupling | SU(2)-specific 4D plaquette estimate excluding forgotten topological fibre sectors and exterior-visible hidden holonomy | OPEN actual Wilson; hidden Z2 and layered witnesses show locality+RP+gauge+`BP_loc` insufficient | fibre margin/lower bound unproved |
| `(H1)` coarse BP + intermediate laws + regularity | actual-Wilson coarse `BP(n_0,1)`, all intermediate non-Wilson tower laws, existence-side regularity for the gap | OPEN actual Wilson | final block-averaging/gap conclusion unproved |

Dependency DAG: `(C)+(F)` -> `(W)` -> with `(S)+(B)` -> `kappa<=K1/n'` -> `C_B, Gamma, BP` -> repaired gap; `(SO)/(CM)` supplies the actual-Wilson all-gauge coherence input; all nodes are conditional/open for actual 4D SU(2) Wilson. No toy, finite-model, product-Gaussian, 2D, or layered result promotes any node to an actual-Wilson theorem. The Clay mass-gap problem remains open.

## 5. Reproducibility and credits

All exact checks are deterministic pure-stdlib rational arithmetic: legal admissibility boundary `c0=(L/n)^4>1`, S1 `lambda_max=1+1/n'^2` and admissibility iff `c0>=1+1/n'^2`, lower-edge strictness and `T_delta` ratio `c0/(c0-delta)`, S2 tower non-realizability, hidden-layer counts and schedule values, corrected product-Haar hit count `n'^3(n'+2)` and eigenvalue `1+2/n'` (old `(n'+1)^2 n'^2` overcounts by `n'^2`), chain-direction and decoupled-block errata witnesses, and consumer arithmetic `K1=1/4`, `log Gamma<=7/12`, `varpi>=0.279017573`.

Inputs are the prior fibre-margin campaign dossier and reports (exact `(W)<->M2` sandwich, local hidden-layer counterexample, product-Gaussian/Haar spectra, conditional consumer constants, coherence audit with dense common-mode `720/47`, and the layered `BP_loc` separator with hidden-holonomy obstruction), plus the independent certified exact-rational block-class report. Standard comparison lemma: GKS/Griffiths inequality for ferromagnetic Z2 lattice gauge (Ginibre-Grossmann-Ruelle 1971; Griffiths 1967), used only as a comparison lemma. No unlicensed external material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
