# Coupled-channel transport closure, actual-Wilson disjoint-seam breach, and the minimal missing Wilson input

## Summary card

- **Exact claims / labels**
  1. **Coupled-channel transport closure (`PROVED` block algebra; `PROVED-CONDITIONAL` for actual 4D SU(2) Wilson).** On the straight-path `b=2` block decomposition `T=n'^{-4} sum_x R_x = [[A,C],[C*,D]]`, let `W_op=||A^{-1/2} C C* A^{-1/2}||`, `kappa=||A^{-1/2} C D^{-1} C* A^{-1/2}||`, and `c_* := ||D^{-1/2}C*A^{-1/2}||^2 / ||C*A^{-1/2}||^2` (zero if `C*A^{-1/2}=0`). Then
     ```
     kappa = c_* R_coh L / n'^4 = c_* R_w / n'^2,      1/lambda_max(D) <= c_* <= alpha_D = ||D^{-1}||,
     ```
     and `c_*` is the exact smallest constant in `kappa <= c_* W_op`. Hence, with `n'=2n_{j-1}`:
     - if `R_coh(g) <= C n'^3` for all mean-zero coarse `g` and `sup_j c_*^{(j)} <= c_0`, then `kappa <= c_0 C/n' = (c_0 C/2)/n_{j-1}`;
     - if `R_w(g) <= K` for all mean-zero coarse `g` and `sup_j c_*^{(j)} <= c_0`, then `kappa <= c_0 K/n'^2 = (c_0 K/4)/n_{j-1}^2 <= (c_0 K/8)/n_{j-1}` for `n_{j-1}>=2`.
     For the M2 transport target the conservative fibre margin `alpha_D<=a_0` is replaced by the strictly weaker `c_*<=c_0`. `alpha_D<=a_0` is still required for the SDPI/Cor.102 margin (`alpha_D <= alpha_SDPI`), since decoupled hidden modes make `alpha_D` diverge while `c_*=1`, `W_sc=1`, `kappa=1/n'^2` stay uniformly M2.
  2. **Weighted testbed transport (`PROVED` algebra; testbed only).** For symmetric iid two-half product laws with single-edge top eigenvalue `mu_* in [0,1/2]`, the sharp weighted constant is `K_W = 8 mu_*(1-mu_*)`, with `R_w(g) <= 8mu_*(1-mu_*) n'/(n'+7-8mu_*) < 8mu_*(1-mu_*)`. Conditional on `c_*<=c_0`, `kappa <= 8 c_0 mu_*(1-mu_*)/[n'(n'+7-8mu_*)] <= 8 c_0 mu_*(1-mu_*)/n'^2`. For product-Gaussian (`mu_*=1/2`, `alpha_D=1`, `c_*<=1`), unconditionally `kappa <= 2/[n'(n'+3)] < 2/n'^2`, which dominates the diagonal `1/n'` branch; star8 attains `R_w=2n'/(n'+8)->2`.
  3. **Actual-Wilson disjoint-seam breach (`PROVED` leading-order actual Wilson; `COUNTEREXAMPLE` to the clean seam-orthogonality route).** For the gauge-invariant coarse-plaquette trial `g_P=chi_{1/2}(V_{[0,2]^2})` at sufficiently small `beta_W>0`, the explicit anchors `x_*=(1,2,-n'+1,-n'+1)` and `y_*=(2,1,-n'+1,-n'+1)` have disjoint cut sets (`{top}` vs `{right}`), equal norms `1/16`, and cross inner product `1/16` at leading order:
     ```
     <Q_{1,x_*},Q_{1,y_*}>_0 = ||Q_{1,x_*}||_0^2 = ||Q_{1,y_*}||_0^2 = 1/16,
     <w_{x_*},w_{y_*}>_beta = beta_W^2/16 + O(beta_W^3) != 0.
     ```
     The 2-anchor principal Gram is `(beta_W^2/16)(1+O(beta_W))[[1,1],[1,1]]`, giving coherence ratio `R_2=2+O(beta_W)` against indicator-kernel row-sum `1`. Disjoint-cut orthogonality (DCO) and offset-diagonal Gram are therefore FALSE for actual 4D SU(2) Wilson at `O(beta_W^2)`. The cut-overlap indicator kernel `1[A(x) cap A(y) != empty]` cannot dominate the Gram (any valid weight must have `omega_{x_*y_*}>=1`), so the SITE/BASE seam-offset row-sum route cannot close all-`g` coherence or transport; only a dense/decaying-kernel row-sum bound or a direct coherence proof remains. The all-`n'` seam arithmetic itself stays exact: `T_SITE=64n'^3-216n'^2+248n'-97`, `D_BASE=96n'^3-312n'^2+344n'-129`, `D_BASE-T_SITE=32(n'-1)^3`, `T_SITE<64n'^3`, `D_BASE<96n'^3`.
  4. **Actual-Wilson leading-order trial transport datum (cross-thread exact input, `PROVED` leading order).** With `N_touch=n'^2(n'+2)^2`, the exact trial laws are `R_coh^(1)=n'(7n'^2+8)/(5n'+8)`, `L(g_P;beta_W)=beta_W^2(5n'+8)/[16n'(n'+2)^2]+O(beta_W^3)`, `W(g_P;beta_W)=R_w(g_P;beta_W)=beta_W^2(7n'^2+8)/[16n'^2(n'+2)^2]+O(beta_W^3)`. Therefore `W_op(g_P;beta_W)=R_w/n'^2=beta_W^2(7n'^2+8)/[16n'^4(n'+2)^2]+O(beta_W^3)=O(beta_W^2/n'^4)` as `beta_W->0` at fixed `n'`; and `R_coh^(1) ~ (7/5)n'^2 <= 3n'^2` (all-`g` first-order Wilson coherence bound `3n'^2` BASE / `5n'^2` SITE). This explicit actual-Wilson trial is far from saturating the `C n'^3` coherence budget and does not violate the transport bound.
  5. **Minimal missing actual-Wilson lemma.** For the M2 transport target: (`(WC)_C`: all-`g` coherence `R_coh<=C n'^3` on the full mean-zero coarse space, or the explicitly compressed gauge-invariant statement) together with uniform coupled-channel margin `sup_j c_*^{(j)}<=c_0`, or alternatively `(W)_K: R_w<=K` with `sup_j c_*<=c_0`. Add `sup_j alpha_D<=a_0` only for the SDPI/Gram consumer. If coherence is to be proved by a seam-Gram route, the needed lemma is a **dense-kernel row-sum bound**: a symmetric nonnegative weight `omega` with disjoint-cut entries allowed (`omega_{x_*y_*}>=1`), `|G_xy|<=omega_xy sqrt(G_xx G_yy)` for all mean-zero `g`, and `max_x sum_y omega_xy <= C n'^3`. All these actual-Wilson inputs remain `OPEN`.
- **Scope:** straight-path `b=2` block map, cube side `n'=2n` even, finite no-wrap torus. Actual-Wilson positive statements are at `beta_W=0` or leading nonzero order `beta_W^2` for one gauge-invariant coarse-plaquette trial; the first-order all-`g` bound is not uniform in `beta_W`. Product-law/Gaussian results are non-gauge testbed theorems. No finite-`beta_W` all-`g` Wilson coherence, weighted constant, mass-gap, or Clay claim.
- **Constants:** `kappa = c_* R_coh L/n'^4 = c_* R_w/n'^2`; `1/lambda_max(D) <= c_* <= alpha_D`; `c_0 C/n'=(c_0 C/2)/n_{j-1}`; `c_0 K/n'^2=(c_0 K/4)/n_{j-1}^2<=(c_0 K/8)/n_{j-1}`; `K_W=8mu_*(1-mu_*)` (`2` Gaussian); Gaussian `kappa<=2/[n'(n'+3)]<2/n'^2`; disjoint-cut `1/16`; principal `R_2=2` vs indicator row-sum `1`; aggregate `T_0/R_1` correlation `n'^2/(n'^2+2)`, two-state ratio `1+n'^2/(n'^2+2)->2`; `N_touch=n'^2(n'+2)^2`; trial `R_coh^(1)=n'(7n'^2+8)/(5n'+8)`, `L=beta_W^2(5n'+8)/[16n'(n'+2)^2]+O(beta_W^3)`, `W=beta_W^2(7n'^2+8)/[16n'^2(n'+2)^2]+O(beta_W^3)`; `W_op=W/n'^2`; `T_SITE`, `D_BASE`, difference `32(n'-1)^3`; dense RP `720/47`.
- **Reproducibility:** exact rational arithmetic, deterministic, pure Python 3 standard library; companion script `research/w51_coupled_channel_transport_checks.py` (log `research/w51_coupled_channel_transport_checks.log`) reports **164 PASS / 0 FAIL**.
- **One-line public summary:** The coherence-to-M2 transport bound closes conditionally with the sharp coupled-channel margin `c_*` instead of the conservative fibre margin `alpha_D`, while the clean disjoint-seam orthogonality route is explicitly false for actual 4D SU(2) Wilson at leading coupling and the minimal missing Wilson input is isolated.

---

## 1. Setup and notation

Let `mu'` be a fine gauge-invariant law, `mu^c=c_*mu'`, `Q=E_{mu'}[.|c]`, `P=I-Q`, `Jg=g circ c`, `P'_x=E_{mu'}[.|ext(x)]`, `R_x=I-P'_x`, and for mean-zero coarse `g`
```
w_x(g)=P P'_x Jg,  D_coh(g)=sum_x||w_x(g)||^2,  N(g)=||sum_x w_x(g)||^2,  R_coh(g)=N(g)/D_coh(g),
A(g)=n'^{-4}sum_x||R_x Jg||^2,  L(g)=D_coh(g)/(n'^4 A(g)),  R_w(g)=N(g)/(n'^6 A(g))=R_coh(g)L(g)/n'^2.
```
The block operator is `T=[[A,C],[C*,D]]` on mean-zero coarse `H_c` plus vertical `H_v`, with `alpha_D=||D^{-1}||`, `tau=||D||`, `W_op=||A^{-1/2}CC*A^{-1/2}||=R_coh L/n'^4`, and `kappa=||A^{-1/2}CD^{-1}C*A^{-1/2}||`. All identities hold on the full mean-zero coarse space; if coherence is proved only on gauge-invariant coarse functions, `kappa` must be read as its compression to that subspace or coherence extended.

## 2. Coupled-channel transport closure

Let `X=C*A^{-1/2}` and `c_* := ||D^{-1/2}X||^2/||X||^2` when `X != 0`. Then `kappa=c_* W_op=c_* R_coh L/n'^4=c_* R_w/n'^2`, with `1/lambda_max(D)=1/tau <= c_* <= alpha_D`; both edges are attained on scalar blocks, and `c_*` is the smallest constant in `kappa<=c_*W_op`. Since `L<=1` (exact slack identity `n'^4 A-D_coh=sum_x||(I-M_x)g||^2>=0`, `M_x=U*P'_xU`), a uniform coherence bound `R_coh<=C n'^3` gives `W_op<=C/n'` and hence `kappa<=c_0 C/n'`; a uniform weighted bound `R_w<=K` gives `W_op<=K/n'^2` and `kappa<=c_0 K/n'^2`. Substituting `n'=2n_{j-1}` and using `1/(4n_{j-1}^2)<=1/(8n_{j-1})` for `n_{j-1}>=2` gives the constants stated above.

**Sharpness and role of `alpha_D`.** The hidden-channel block `A=I_2`, `C=(1/n')E_{11}`, `D=diag(1,2^{-j})` has `W_op=1/n'^2`, `W_sc=n'^2W_op=1`, `kappa=1/n'^2`, `c_*=1`, and `alpha_D=2^j->infinity`: uniform `alpha_D` is sufficient but not necessary for M2. Conversely the scalar block `T=[[1,1/n'],[1/n',2/n'^2]]` has `W_sc=1`, `kappa=1/2`, `c_*=alpha_D=n'^2/2`, so the fibre factor cannot be dropped from the weighted branch. For the SDPI margin, `alpha_D<=alpha_SDPI` and the decoupled hidden mode drives both to infinity, so `alpha_D<=a_0` (or a direct `S_V` lower bound) is still needed for that consumer. At `n'=2`, `A=1`, `C=D=1/2`, `C_coh=1/2`, `alpha_D=c_*=2` attains `kappa=1/2=alpha_D C/n'`, so the coefficient `1` in the linear bound cannot be improved from these hypotheses alone. If only `R_coh<=C n'^{3+delta}` holds with `delta>0`, then `kappa<=c_0 C n'^{delta-1}` loses uniformity; if `R_w<=K n'^a` with `a>0`, then `kappa<=c_0 K n'^{a-2}` loses the `n'^{-2}` M2 rate. The thresholds `p=3` and `a=0` are exact within the abstract block class.

## 3. Weighted testbed transport

For symmetric iid two-half product laws, the sharp weighted product-law theorem gives `R_w(g)<=8mu_*(1-mu_*)n'/(n'+7-8mu_*)<8mu_*(1-mu_*)` with sharp class constant `K_W=8mu_*(1-mu_*)`, `mu_* in [0,1/2]` the top single-edge canonical eigenvalue. Conditional on `c_*<=c_0`, `kappa<=8c_0mu_*(1-mu_*)/[n'(n'+7-8mu_*)]<=8c_0mu_*(1-mu_*)/n'^2`. For product-Gaussian `mu_*=1/2`, `alpha_D=1`, `c_*<=1`, so unconditionally `kappa<=2/[n'(n'+3)]<2/n'^2`, with chaos modes `c_*=1/(1+2^{1-m}/n')<1` (`m=2,n'=4`: `W_sc=2/9`, `kappa=1/81`). Star8 gives `R_w=2n'/(n'+8)->2`, matching the upper bound `2n'/(n'+3)->2`. This supersedes a provisional `K_W in [2,12/5]` bracket for the symmetric product-law/Gaussian testbed and restores the sharp weighted transport constants `c_0K_W/4` and `c_0K_W/8` in dyadic variables. No actual-Wilson weighted constant follows.

## 4. Actual-Wilson disjoint-seam breach

For the gauge-invariant coarse-plaquette trial `g_P=Tr_fund(V_{[0,2]^2})` at sufficiently small `beta_W>0` on a finite no-wrap torus with even `n'>=4`, the exact leading-order leakage is `w_x(beta_W)=beta_W Q_{1,x}+O(beta_W^2)` in `L^2(mu_beta)`, with `Q_{1,x}` nonzero on `5n'^2` anchors in five cut states. The explicit anchors `x_*=(1,2,-n'+1,-n'+1)` (cut state `{top}`) and `y_*=(2,1,-n'+1,-n'+1)` (cut state `{right}`) have disjoint cut sets and exact Haar Gram values `||Q_{1,x_*}||_0^2=||Q_{1,y_*}||_0^2=<Q_{1,x_*},Q_{1,y_*}>_0=1/16`. Hence
```
<w_{x_*},w_{y_*}>_beta = beta_W^2/16+O(beta_W^3) != 0,   ||w_{x_*}||_beta^2=||w_{y_*}||_beta^2=beta_W^2/16+O(beta_W^3),
```
so the normalized 2-anchor principal Gram is `[[1,1],[1,1]]+O(beta_W)` and its ratio is `R_2=2+O(beta_W)`. The cut-overlap indicator kernel gives row-sum `1` on this pair and cannot satisfy `|G_xy|<=omega_xy sqrt(G_xx G_yy)` because `omega_{x_*y_*}=0` while `|G_{x_*y_*}|/sqrt(G_{x_*x_*}G_{y_*y_*})=1+O(beta_W)`. At the cut-state aggregate level, `||S_{T_0}||^2=||S_{R_1}||^2=n'^2(n'^2+2)/16`, `<S_{T_0},S_{R_1}>=n'^4/16`, giving correlation `n'^2/(n'^2+2)` and two-state ratio `1+n'^2/(n'^2+2)->2`. Thus disjoint-cut orthogonality (DCO) and offset-diagonal Gram are false for actual 4D SU(2) Wilson at `O(beta_W^2)`, and the clean indicator-kernel seam-offset route to coherence/transport is refuted. The all-`n'` SITE/BASE seam row sums remain exact (`T_SITE=64n'^3-216n'^2+248n'-97`, `D_BASE=96n'^3-312n'^2+344n'-129`, `D_BASE-T_SITE=32(n'-1)^3`), but a valid actual-Wilson seam proof needs a dense/decaying kernel allowing disjoint-cut entries or a direct coherence proof; even with a valid indicator weight, the constants are `<64` or `<96`, never sharp `C=1`. There is no contradiction with coherence: the exact leading-order trial coherence is `R_coh^(1)=n'(7n'^2+8)/(5n'+8)~7n'^2/5`, far below `3n'^2<=C n'^3`.

## 5. Actual-Wilson leading-order trial transport datum

The exact leading-order weighted trial laws are
```
R_coh^(1)(g_P)=n'(7n'^2+8)/(5n'+8),
L(g_P;beta_W)=beta_W^2(5n'+8)/[16n'(n'+2)^2]+O(beta_W^3),
R_w(g_P;beta_W)=beta_W^2(7n'^2+8)/[16n'^2(n'+2)^2]+O(beta_W^3),
W_op(g_P;beta_W)=R_w/n'^2=beta_W^2(7n'^2+8)/[16n'^4(n'+2)^2]+O(beta_W^3).
```
At fixed `n'>=4` as `beta_W->0`: `R_coh^(1)=O(n'^2)` (compatible with the all-`g` first-order Wilson bound `R_coh^(1)<=3n'^2` BASE / `5n'^2` SITE), `L=O(beta_W^2/n')`, `R_w=O(beta_W^2/n'^2)`, and `W_op=O(beta_W^2/n'^4)`. Since `kappa=c_*W_op>=W_op/tau`, this gives a nonzero actual-Wilson lower datum `kappa>=W_op(g_P)/tau` and shows the explicit trial does not violate the transport bound; no uniform upper bound on `alpha_D` or `c_*` follows.

## 6. Minimal missing lemma and verdict

The transport conclusion follows for actual 4D SU(2) Wilson from either:
- `(WC)_C` (`R_coh<=C n'^3` for all mean-zero coarse `g`, or compressed gauge-invariant version) plus uniform coupled-channel margin `sup_j c_*^{(j)}<=c_0`, giving `kappa<=c_0C/n'=(c_0C/2)/n_{j-1}`; or
- `(W)_K` (`R_w<=K` for all mean-zero coarse `g`) plus `sup_j c_*<=c_0`, giving `kappa<=c_0K/n'^2=(c_0K/4)/n_{j-1}^2`.
Add `sup_j alpha_D<=a_0` only for the SDPI/Gram margin. For a seam-based proof of coherence, the minimal missing lemma is the dense-kernel row-sum bound above (disjoint-cut entries allowed, `omega_{x_*y_*}>=1`); its clean DCO/offset-diagonal/indicator-kernel version is refuted at `O(beta_W^2)`. Positivity, reflection positivity, bounded covariance and exact 16-offset seam incidence alone do not suffice: the dense reflection-positive Gaussian has `R_coh=Theta(n'^4)` (`720/47` at `N=M=16,V=1`) and weighted `W=Theta(n'^2)`, and the asymmetric-fibre family violates `R_coh<=C n'^3` at the power level. All actual-Wilson all-order coherence, weighted coherence, uniform `c_*`, uniform `alpha_D`, dense-kernel seam bound, M2, mass gap and Clay remain **`OPEN`**.

## 7. Reproducibility and credits

Companion `research/w51_coupled_channel_transport_checks.py` (log `research/w51_coupled_channel_transport_checks.log`) is pure Python 3 standard library with exact `Fraction` arithmetic, deterministic, reads no files: **164 PASS / 0 FAIL**. Sections cover coupled-channel identities/brackets/S1/S2/hidden channel/rate frontier (38 checks); product-law/Gaussian constants, star8 and chaos table (84 checks); actual-Wilson disjoint-cut geometry and Gram/row-sum breach (19 checks); dense-RP `720/47`, first-order threshold, trial consistency, SITE/BASE seam polynomials and witnesses (23 checks). Credits (internal, read-only): the actual-Wilson leading-order cross-A Gram computation (17-type Gram, disjoint-cut `1/16` and aggregates), the companion actual-Wilson leading-order weighted-coherence calculation, the coupled-channel fibre-margin theorem, the sharp weighted product-law theorem, the transport/seam quantifier and all-`n'` seam-offset audit, the consumer constant/rate-frontier notes, the first-order actual-Wilson coherence theorem, and the abstract/RP obstructions. No external material copied.

## 8. Final labels

- Coupled-channel identities/chains, product-law/Gaussian testbed bounds, seam arithmetic, trial consistency and exact checks: **`PROVED`**.
- Actual-Wilson transport implication: **`PROVED-CONDITIONAL`** on `(WC)_C+c_*<=c_0` (or `(W)_K+c_*<=c_0`), with `alpha_D<=a_0` additionally for SDPI.
- Actual 4D SU(2) Wilson disjoint-cut orthogonality/DCO and indicator-kernel seam route: **`COUNTEREXAMPLE`** at leading order `beta_W^2` (coarse-plaquette trial).
- All-order actual-Wilson `(WC)`, `(W)`, uniform `c_*`, uniform `alpha_D`, dense-kernel seam bound, M2, mass gap and Clay: **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
