# Ordered-phase-compatible fibre-margin consumer DAG, corrected feasibility window, and unified minimal-hypothesis cards

**Scope and labels:** `PROVED` (exact finite-dimensional block algebra, exact rational arithmetic, or the finite-torus actual 4D SU(2) Wilson ordered-phase theorem quoted below), `PROVED-CONDITIONAL` (consumer chain; all weak-coupling actual-Wilson inputs `OPEN`), audit/erratum, and `OPEN` (actual finite-coupling 4D SU(2) Wilson fibre margin, weighted coherence, SDPI margin, coarse excess, all-tori coarsest-scale `BP`, Smith `E`, cross-wall gates, existence gates, continuum mass gap). No weak-coupling actual-Wilson theorem or Clay claim is made.

## 1. Summary

For the block decomposition `T=L'=[[A,C],[C*,D]]` on `H_c (+) H_v`, with `D=D_block`, `S_V=D-C^*A^{-1}C`, `alpha_D=1/lambda_min(D)`, `alpha_SDPI=1/lambda_min(S_V)`, `W=n'^2||C^*A^{-1/2}||^2`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `q=c_*=kappa n'^2/W`, and `R=cl range C*`, `rho=1/lambda_min(D|_R)`, one has the exact ordering `q=c_* <= rho <= alpha_D <= alpha_SDPI` and `kappa <= rho W/n'^2` (sharp). The finite-torus ordered-phase theorem for actual 4D SU(2) Wilson gives `lambda_min(D_block^beta) <= R_beta -> (1-1/n')^3`; hence any full-space bound uniform in `beta_W` on a tower with first fine cube `n'_1=2n_0` must satisfy

\[
\boxed{\ a_0 \ge A_{\rm ord}(n_0):=\Bigl(\frac{2n_0}{2n_0-1}\Bigr)^3\ }
\tag{1.1}
\]

for `(F): alpha_D<=a_0`, and, because `alpha_SDPI>=alpha_D`, also

\[
\boxed{\ u-m \ge A_{\rm ord}(n_0)\ }
\tag{1.2}
\]

for `(S): alpha_SDPI<=u-m` in full space uniformly in `beta_W`. The second inequality is the missing compatibility condition in the earlier ordered-phase consumer window: the boundary branch `u=2, m=1-a` has `u-m=1+a`, so actual-Wilson compatibility requires both

\[
\boxed{\ a \in [\max(0,A_{\rm ord}(n_0)-1),\,a_{\max}(n_0)],\qquad
A_{\rm ord}(n_0)K_W \le \frac{n_0^2(1-a)^2}{1+a}\ }
\tag{1.3}
\]

(`a_max` the smaller root of `(1-a)^2=(A_ord/n_0^2)(1+a)`). At `K_W=1`: `n_0=2,3` are infeasible; `n_0=4` is the first feasible start (`a>=169/343=0.492711...`, budget `a<=0.612176...`). All earlier `a=0` boundary-branch samples (`u-m=1`) are algebra-only and not actual-Wilson admissible.

## 2. Unified level-uniform effective Consumer Theorem (`PROVED-CONDITIONAL`)

Fix a dyadic tower `n_j=2^j n_0`, `n'_j=n_j=2n_{j-1}`, `n_{j-1}>=n_0>=2`, and rungs `j=1..k`. Assume `(W) W_j<=K_W`, `(S) alpha_{SDPI,j}<=u-m` with `m>0`, `u>=1/2`, `u>m`, `r:=u/m>1`, and `(B) beta_{0,j}<=1+K_0/n_{j-1}`. Let `(F_eff)` be `rho_j<=R_D`, or raw `(F)` `alpha_{D,j}<=a_0` (take `R_D=a_0` if only raw is known). Set

\[
\boxed{\ K_1:=\frac{\min(R_D,u-m)K_W}{4n_0}\ }
\tag{2.1}
\]

and assume `n_0>K_1`, `n_0>=2K_1`. Then for every rung `j`,

\[
\kappa_j\le\frac{K_1}{n_{j-1}},\qquad
C_{B,j}=C_B^*(n_{j-1}):=\Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),
\]
\[
\Gamma_k:=\prod_{j=1}^k C_{B,j}\le\exp(\Gamma_{\rm bd}),\qquad
\Gamma_{\rm bd}:=\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2},\quad K_\infty:=K_0+rK_1,
\]
\[
BP(n_k,\varpi)\ \text{with}\ \varpi=\frac{\min(1/2,1/u)}{\Gamma_k}\ge\frac{\min(1/2,1/u)}{\exp(\Gamma_{\rm bd})},
\]
and `m_*^{imp}=varpi/(16e^2 ell)`, `m_*^{Cor102}=16varpi/(625e^2 ell)`, `ell=n_0 a_lat` (plus the named existence/regularity inputs below). The constant `/4n_0` is level-uniform sharp; `/8` is its `n_0=2` special case and is conservative for `n_0>2`.

**Minimal hypothesis branches.** (i) `(W)+(S)+(B)` alone suffice; raw `(F)` and `(F_eff)` are redundant, since `(S)=>rho<=alpha_D<=u-m`. Actual-Wilson compatibility requires `u-m>=A_ord(n_0)`. (ii) Alternatively `(F)+(W)+(B)` suffice without assuming `(S)` when `q_max:=a_0K_W/(4n_0^2)<1`: the sharp Schur ceiling gives `alpha_SDPI<=A_S:=a_0/(1-q_max)`, so `(S)` holds with `u-m=A_S`; choosing `u=2A_S, m=A_S` gives `r=2` and `K_1=a_0K_W/(4n_0)`. If `q_max>=1`, `(F)+(W)` alone gives no finite uniform `(S)` bound and `(S)` remains an independent primitive.

## 3. Certified actual-Wilson-compatible points (`PROVED` arithmetic; consumer `PROVED-CONDITIONAL`)

All points use `K_W=1`, `K_0=0`, `(B)` as stated, satisfy the ordered-phase cap and side conditions, and have rigorous rational exponential/`varpi`/gap floors (`ell=2`).

| Point | Branch / parameters | `a_0`, `u`, `m` | `K_1`, `r`, `K_inf` | `Gamma_bd` | Certified floors |
|---|---|---|---|---|---|
| A: `n_0=4` boundary minimal `a` | `(F)+(W)+(S)+(B)`, `a=169/343` | `512/343`, `u=2`, `m=174/343` | `32/343`, `343/87`, `32/87` | `16976/89523` | `Gamma<1.208799`; `varpi>0.413633`; `m_*^{imp}>0.001749350` |
| B: `n_0=2` general `u` | `(F)+(W)+(S)+(B)`, `u=4` | `64/27`, `u=4`, `m=44/27` | `8/27`, `27/11`, `8/11` | `776/891` | `Gamma<2.389136`; `varpi>0.104640`; `m_*^{imp}>0.000442547` |
| C: `n_0=2` F+W-primitive | `(F)+(W)+(B)`, `q_max=4/27`, `A_S=64/23` | `64/27`, `u=128/23`, `m=64/23` | `8/27`, `2`, `16/27` | `1552/2187` | `Gamma<2.033276`; `varpi>0.088373`; `m_*^{imp}>0.000373751` |

Corrected boundary-branch table at `a=A_ord(n_0)-1`, `a_0=A_ord(n_0)`, `u=2`: `n_0=4`: `K_1=32/343`, `r=343/87`, `Gamma_bd=16976/89523`, `varpi>0.413633721`; `n_0=5`: `50/729`, `729/229`, `44540/500823`, `varpi>0.457453153`; `n_0=6`: `72/1331`, `1331/467`, `32328/621577`, `varpi>0.474659854`; `n_0=7`: `98/2197`, `2197/825`, `186116/5437575`, `varpi>0.483175692`; `n_0=8`: `128/3375`, `3375/1327`, `326048/13435875`, `varpi>0.488012551`.

## 4. Consumer DAG and missing hypotheses

Accepted finite-block inputs enter only the block-averaging chain: sandwich/effective transport (`kappa<=rho W/n'^2`) → level-uniform `K_1` → sharp Gram frontier `C_B^*(n)` → dyadic product `Gamma` → `BP(n_k,varpi)` → repaired gap `m_*^{imp}`. A 33-node/41-edge acyclic consumer graph verifies that fibre-side nodes (`F`, `F_eff`, `S`, `W`, `kappa`, `D_block`) reach the `BP`/gap sinks but have no path to the mass-gap route `(B_*)`/`E`, to the independent bridge gates `SC-W` or `FT-W`, or to constructive-existence gates `I1,I2,E,OPE,FT,WARD,WIGHT`. The mass-gap route and constructive existence remain separate; bridge gates are not outputs of the fibre chain.

Named missing gates (all `OPEN` for actual weak-coupling 4D SU(2) Wilson unless noted): `(F)` uniform `alpha_D<=a_0` (full-space uniform-in-`beta_W`: `a_0>=A_ord(n_0)`); `(F_eff)` uniform `rho<=R_D`; `(W)` uniform `W<=K_W` (all-`g` coherence needs `(CM)` common-mode elimination or `(SO)` summable seam Gram; dense reflection-positive Gaussian gives `720/47` and `Theta(n'^4)`); `(S)` uniform `alpha_SDPI<=u-m` (full-space uniform-in-`beta_W`: `u-m>=A_ord(n_0)`); `(B)` uniform `beta_0<=1+K_0/n`; `(M2)` uniform leakage; `(M4)` uniformity over intermediate non-Wilson laws (strong-coupling `C_B=1+18beta_W+...` iterates badly); `(H1)` all-tori base `BP`; Def.-44 diagonal limit, repaired Theorem A' regularity, nontriviality, bounded-`Z`/AC for the gap; `(B_*)`, `FVC`, `R47`, `R_F1` on the mass-gap route; `SC-W`, `FT-W` bridge gates; `I1`, `I2`, `E` existence; `(CM)/(SO)` coherence; `(C)` SU(2)-specific curvature coupling/exterior invisibility of fibre modes (local hidden `SU(2)xZ2` and layered pure-link witnesses show locality+RP+gauge+`BP_loc` alone insufficient).

## 5. Errata carried into the consumer cards

1. The full-space ordered phase constrains both `a_0` and `u-m`: `a_0>=A_ord(n_0)`, `u-m>=A_ord(n_0)`; the earlier boundary-branch `a=0` rows and `n_0=2,3` labels are not actual-Wilson admissible. 2. Earlier effective-margin samples with `u=2,m=1` (`u-m=1`) are algebra-only. 3. The level-uniform transport constant is `K_1=min(R_D,u-m)K_W/(4n_0)`, not `/8` for `n_0>2`. 4. Exact chain `q=c_*=kappa n'^2/W <= rho <= alpha_D <= alpha_SDPI`; strict example `q=9/8<rho=2`. 5. The `(F)+(W)=>S` threshold with `u=max(1,a_0)+2m` is reconciled with the sharp ceiling threshold `q_max<1` by freeing `u=2A_S,m=A_S`. 6. Inherited displays: exact `(1/2)e^{-7/12}=0.2790175728...<0.279018`; `a_0=2<A_ord(2)` excluded for full-range `(F)`; corrected product-Haar `N_hit=n'^3(n'+2)`, `lambda_min=1+2/n'`; hidden-layer schedule index `epsilon_j=2^{-(j+1)}`.

## 6. Reproducibility and scope reminder

All arithmetic, feasibility classifications, ordered-phase cap checks, DAG integrity/reachability/separation, register coverage, finite dyadic products, and tamper/negative controls are reproduced by a deterministic pure-standard-library rational solver: **461 PASS / 0 FAIL**, exit 0. Nothing here proves a weak-coupling actual 4D SU(2) Wilson estimate, a mass gap, or a Clay/Tier claim; ordered-phase statements are finite-torus actual-Wilson theorems in their stated scope only, and all other exact assertions are finite-block algebra, model-class, or conditional consumer statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
