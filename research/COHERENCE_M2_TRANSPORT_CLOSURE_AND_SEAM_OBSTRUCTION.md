# Coherence-to-M2 Transport in the Product-Gaussian Testbed and Seam-Kernel Obstruction for Actual SU(2) Wilson

**Scope.** The transport algebra and exponent thresholds below are exact Hilbert/positive-block algebra. The testbed closure is a theorem for the 4D straight-path `b=2` product-Gaussian block-average testbed. The seam-offset enumeration is exact finite geometry. The leading-order Wilson counterexample is a statement about actual 4D SU(2) Wilson lattice gauge theory on a finite no-wrap torus at sufficiently small inverse coupling `beta_W > 0` (first nonvanishing order of the convergent character expansion) for one gauge-invariant coarse plaquette observable. Nothing here proves or refutes the all-`g`/all-order actual-Wilson coherence bound `R_coh <= C n'^3`, weighted coherence, uniform fibre margin, SDPI/Gram closure, mass gap, or Clay; all actual-Wilson roots remain `OPEN`.

## 0. Results at a glance

1. **Unconditional transport algebra (`PROVED`).** With `T=n'^{-4}sum_x R_x=[[A,C],[C^*,D]]`, `w_x(g)=P P'_x Jg`, `D_coh=sum_x||w_x||^2`, `A(g)=n'^{-4}sum_x||R_x Jg||^2`, `L=D_coh/(n'^4 A)`, `W_op=R_coh L/n'^4`, `R_w=n'^2 W_op`, `kappa=||A^{-1/2}C D^{-1}C^*A^{-1/2}||`, `alpha_D=||D^{-1}||`:
   `L in [0,1]`, `W_op/tau <= kappa <= alpha_D W_op`, and exactly `kappa=c_* W_op` where `c_*=||D^{-1/2}X||^2/||X||^2` with `X=C^*A^{-1/2}`, satisfying `1/lambda_max(D)<=c_*<=alpha_D`.
2. **Conditional actual-Wilson branches (`PROVED-CONDITIONAL`).** `R_coh<=C n'^3` plus `alpha_D<=a0` gives `kappa<=a0 C/n'=(a0 C/2)/n_{j-1}`. Weighted coherence `R_w<=K` plus `alpha_D<=a0` gives `kappa<=a0 K/n'^2=(a0 K/4)/n_{j-1}^2`, with tight linear conversion `a0 K/8` over `n_{j-1}` for `n_{j-1}>=2`. Seam offsets are not an input to this algebra; they only feed one possible proof of coherence.
3. **Product-Gaussian testbed closure (`PROVED`, testbed only).** Combining the repaired sharp weighted bound `R_w<=2n'/(n'+3)<2` (`K_W^*=2`), `alpha_D=1` in the testbed, and `kappa=c_* W_op`, `c_*<=1`, gives for every mean-zero coarse `g`, all chaos orders, even `n'>=2`:
   `kappa(g) <= R_w(g)/n'^2 <= 2/[n'(n'+3)] < 2/n'^2 <= 1/n'`.
   Weighted transport dominates diagonal transport for `n'>=4` (equality at `n'=2`). Testbed consumer constants: `C=1`, `K_W^*=2`, `alpha_D=1`, `K_1=k_kappa=1/2`, `K_1^(2)=k_quad=1/2`, tight linear coefficient `1/4`.
4. **Exact seam-offset arithmetic (`PROVED`, finite/exact).** SITE closed-link row sum `T_full=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`); BASE base-in-cube row sum `D_BASE=96n'^3-312n'^2+344n'-129` (`79,2399,11439,31807` at `n'=2,4,6,8`); `D_BASE-T_full=32(n'-1)^3`; both `< 64n'^3` or `<96n'^3`. Even granting seam support orthogonality, the cut-overlap indicator row-sum route gives at best `C=64` (SITE) or `C=96` (BASE), never sharp `C=1`.
5. **Cut-overlap seam support fails for actual Wilson at leading order (`COUNTEREXAMPLE`).** For the actual 4D SU(2) Wilson coarse-plaquette trial at small `beta_W`, explicit cube anchors with **disjoint** cut sets have nonzero leading-order seam Gram: `<Q_{1,x_*},Q_{1,y_*}>=1/16`, hence `<W_{x_*}(beta),W_{y_*}(beta)>_beta = beta_W^2/16 + O(beta_W^3) != 0`, with aggregate cross inner product `n'^4/16` (`81` at `n'=6`, `16` at `n'=4`). The SITE/BASE polynomials are therefore not actual-Wilson seam offsets; the valid seam substitute is the full-kernel row-sum bound `(W-SK_C)` below, which remains `OPEN`.
6. **Minimal missing lemma (`OPEN`).** Actual-Wilson transport reduces to exactly two analytic inputs: a uniform coherence/transport-numerator bound `(M-W)` (sufficient: `R_coh<=C n'^3`, or `R_w<=K`, or the seam-kernel row-sum bound) and the fibre input `alpha_D<=a0` (or `c_*<=a0` for the M2-only target). Generic positivity, reflection positivity and bounded covariance do not suffice: a non-Wilson dense RP Gaussian has `R_coh=Theta(n'^4)` (`720/47` at `(16,1,16)`; ratio to `n'^3` equals `20.08,24.95,69.67` at `n'=4,16,64`).

## 1. Transport algebra and branch constants

Let `T=n'^{-4}sum_x R_x=[[A,C],[C^*,D]]>0` on the orthogonal coarse/fibre decomposition, `Jg=g circ c`, `w_x(g)=P P'_x Jg`, `L(g)=sum_x||w_x||^2/(n'^4 A(g))` with `A(g)=n'^{-4}sum_x||R_x Jg||^2`. Since `P Jg=0`, `P R_x Jg = P(I-P'_x)Jg = -w_x(g)`; contractivity of `P` gives `||w_x||<=||R_x Jg||`, hence `L in [0,1]`.

With `W_op=||A^{-1/2}CC^*A^{-1/2}||`, `R_w=n'^2 W_op`, `kappa=||A^{-1/2}C D^{-1}C^*A^{-1/2}||`:
- `W_op(g)=||sum_x w_x||^2/(n'^8 A)=R_coh(g)L(g)/n'^4`; `R_w(g)=||sum_x w_x||^2/(n'^6 A)=R_coh(g)L(g)/n'^2`.
- `W_op/tau <= kappa <= alpha_D W_op` (`tau=||D||`, `alpha_D=||D^{-1}||`), both edges sharp on scalar blocks.
- Writing `X=C^*A^{-1/2}`, `kappa=||D^{-1/2}X||^2= c_* W_op` with `c_*=||D^{-1/2}X||^2/||X||^2`, so `1/lambda_max(D)<=c_*<=alpha_D=1/lambda_min(D)`.

Implications (`n'=2n_{j-1}`):
- `(WC)_C` + `alpha_D<=a0` => `W_op<=C/n'` => `kappa<=a0 C/n'=(a0 C/2)/n_{j-1}`, `K_1=k_kappa=a0 C/2`.
- `(W)_K` + `alpha_D<=a0` => `W_op<=K/n'^2` => `kappa<=a0 K/n'^2=(a0 K/4)/n_{j-1}^2`, `K_1^(2)=k_quad=a0 K/4`; tight linear for `n_{j-1}>=2`: `kappa<=(a0 K/8)/n_{j-1}`.
- M2-only: `alpha_D<=a0` may be replaced by `c_*<=a0`. SDPI/Schur consumers still need `alpha_D` (or direct `S_V` control).
- Exponent frontier: `R_coh<=C n'^p` implies `kappa<=alpha_D C n'^{p-4}` (testbed `L<=1/2` improves the coefficient by factor `1/2`); `R_w<=K n'^a` implies `kappa<=alpha_D K n'^{a-2}`. Exact thresholds: `p=3` for a uniform `1/n` Gram-closure coefficient; `a=0` for the `n^{-2}` rate.

## 2. Product-Gaussian testbed closure

In the 4D straight-path `b=2` product-Gaussian testbed, every mean-zero coarse `g` and every chaos order satisfies `R_coh(g)<=n'^3` (sharp `C=1`) and `alpha_D=1`. Let `p_A=prod_{e in A}2^{-m_e} <= 1/2`, `D=alpha! sum_A p_A(1-p_A)N_A`, `T_0=N_I+sum_A(1-p_A)N_A`, `C=sum_{A != empty}N_A`. Then:
1. `p_A(1-p_A)<=1/4` gives `D/(alpha!)<=C/4`.
2. `1-p_A>=1/2` gives `T_0>=N_I+C/2`.
3. Geometric incidence `C(n'-1)<=8N_I`: for each cut anchor choose a cut edge and move the cube anchor inward `n'-1` steps; each inside anchor is charged at most once per signed axis direction (8 total).

Hence `L=D/(alpha! T_0)<= C/(4N_I+2C) <= 2/(n'+3)` and
`R_w=R_coh L/n'^2 <= n'^3 * 2/(n'+3)/n'^2 = 2n'/(n'+3) < 2`.
The 8-edge two-shell star attains `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)->2` (`2/3,6/7,1,10/9,6/5` at `n'=4,6,8,10,12`), so the sharp supremum is `K_W^*=2`, not attained at finite `n'`.

With `kappa=c_* W_op`, `c_*<=alpha_D=1`:
\[
\kappa(g)\le \frac{R_w(g)}{n'^2}\le\frac{2}{n'(n'+3)}<\frac{2}{n'^2}\le\frac{1}{n'}.
\]
This closes the weighted transport branch in the testbed with exact constants `K_1=1/2`, `K_1^(2)=1/2`, tight linear `1/4`. The diagonal branch `kappa<=1/n'` is strictly weaker for `n'>=4`. A conservative bracket `K_W<=12/5` (if the sharper repaired constant is not used) still gives `kappa<=12/(5n'^2)=3/(5n_{j-1}^2)`.

The repaired proof above is independent of the earlier diagonal-only-numerator argument that had been shown invalid; it bounds the denominator and uses the geometric incidence, never bounding the full cross-`A` numerator.

## 3. Seam offsets: SITE vs BASE

Definitions: `C(x)` is the set of coarse paths with exactly one fine link in the cube `V'_x`; the fixed-cube overlap row sum is `D(x)=#{x': C(x) cap C(x') != empty}`. SITE: both link endpoints lie in `V'_x`; BASE: the link base lies in `V'_x`.

| convention | reference `x` | `|C(x)|` | row sum `n'=2,4,6` | polynomial | `n'=8,10` |
|---|---|---|---|---|---|
| SITE | `(0,0,0,0)` | `4(n'/2)^3` | `47,1535,7439` | `T_full=64n'^3-216n'^2+248n'-97` | `20831,44783` |
| BASE | `(1,1,1,1)` | `8(n'/2)^3` | `79,2399,11439` | `D_BASE=96n'^3-312n'^2+344n'-129` | `31807` |

Further exact identities: `D_BASE-T_full=32(n'-1)^3`, `T_full<64n'^3`, `D_BASE<96n'^3`; BASE per-offset Hamming counts `a0=12n'^3-42n'^2+52n'-23`, `a1=9n'^3-30n'^2+34n'-13`, `a2=6n'^3-19n'^2+20n'-7`, `a3=3(n'-1)^3`, with `a0+4a1+6a2+4a3=D_BASE`; SITE diagonal `R_w^{SITE}=4n'^3-18n'^2+28n'-15` and `T_full-16R_w^{SITE}=72n'^2-200n'+143>0`.

Row-sum criterion: with `G_xy(g)=<w_x(g),w_y(g)>`,
`R_coh(g) <= max_{x:G_xx>0} sum_y max(G_xy(g),0)/G_xx(g)`.
Using the indicator kernel `1[C(x) cap C(y) != empty]` requires support orthogonality `G_xy=0` when `C(x) cap C(y)=empty`; even if granted, it gives only `R_coh<=T_full<64n'^3` (SITE) or `<=D_BASE<96n'^3` (BASE), not sharp `C=1`.

## 4. Actual-Wilson seam-kernel obstruction at leading order

Setup: finite no-wrap 4D torus, fine links `U in SU(2)`, Haar measure, `b=2` straight-path block map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`, normalized Wilson measure with plaquette expansion `1+(beta_W/2)chi_{1/2}(U_p)+O(beta_W^2)`. For cube anchor `x` of even side `n'>=4`, `P'_{x,beta}=E_{mu_beta}[ . | U_{ext(x)}]`, `P_beta=I-Q_beta`, `W_x(beta)=P_beta P'_{x,beta} Jg_P`, where `g_P=Tr_fund(V_{partial[0,2]^2})` is the gauge-invariant coarse `2x2` plaquette trace. Then `W_x(beta)=beta_W Q_{1,x}+O(beta_W^2)` with `Q_{1,x}` the explicit order-`beta_W` leakage function.

Exact leading-order evaluation (clean-room SU(2) 120-element binary-icosahedral 11-design word algebra; 17 function types; `5n'^2` nonzero anchors) gives at `n'=6` (`n=3`):
- anchors `x_*=(1,2,-n'+1,-n'+1)`, `y_*=(2,1,-n'+1,-n'+1)` have disjoint singleton cut sets (`{top}` and `{right}`);
- `||Q_{1,x_*}||^2=||Q_{1,y_*}||^2=1/16`, `<Q_{1,x_*},Q_{1,y_*}>_0=1/16`;
- by analyticity near `beta_W=0`, `<W_{x_*}(beta),W_{y_*}(beta)>_beta = beta_W^2/16 + O(beta_W^3) != 0`.

At the aggregate level `<S_{top},S_{right}>_0=n'^4/16>0` (`81` at `n'=6`, `16` at `n'=4`). The 17-type Gram also shows each single-edge aggregate has norm `n'^2(n'^2+2)/16` and only this off-diagonal aggregate entry is nonzero. Independent reconstruction of the coarse-edge cut state of the `2x2` loop at these anchors confirms disjoint singletons `((2,0),)` vs `((1,1),)` at both `n'=6` and `n'=4`.

Consequently the cut-overlap indicator kernel is zero on this pair, while the true Wilson seam Gram is nonzero at order `beta_W^2`. A 2x2 Gram `[[1,1/16],[1/16,1]]` has `R_coh=17/16>1`, equal to the indicator row sum (diagonal only), showing why the support premise is essential. The SITE/BASE polynomials are not actual-Wilson seam offsets; for Wilson at `beta_W>0` the justified seam substitute is the full-kernel row-sum lemma `(W-SK_C): max_x sum_y max(G_xy(g),0)/G_xx(g) <= C n'^3` for all mean-zero coarse `g` and uniform `C`. `(W-SK_C)` implies coherence `(WC)_C` and then transport with `alpha_D<=a0`; it is `OPEN`.

Generic positivity/RP/bounded covariance cannot yield `(W-SK_C)` or coherence: the dense RP all-to-all Gaussian (`N` blocks, covariance `I+N^{-1}J`, cube touching `V` blocks, `M` cubes) has exact `R_coh=3M(N-V)/(3N-V)`, equal to `720/47` at `(16,1,16)`, and with `N=M=L^4`, `V=n^4`, `L=n'+2` gives `R_coh/n'^3=20.08,24.95,69.67` at `n'=4,16,64` (`Theta(n'^4)` total; non-Wilson).

## 5. Minimal missing lemma for actual Wilson

The actual-Wilson transport target `kappa<=alpha_D C/n'` is equivalent (via the unconditional algebra of §1) to two missing analytic inputs:

- **(M-W) Uniform coherence/transport-numerator bound:** `W_op(g)<=K_1/n'` for all mean-zero coarse `g` uniformly on rungs and intermediate laws. Sufficient forms: `(WC)_C` (`R_coh<=C n'^3`, `K_1=C`), `(W)_K` (`R_w<=K`, giving the stronger `n^{-2}` rate), or the seam-kernel row-sum lemma `(W-SK_C)`, which implies `(WC)_C`. If coherence is assumed only on gauge-invariant coarse `g`, then `kappa` must be read as the compressed operator on that subspace, or coherence extended to all mean-zero coarse `g`.
- **(A2) Fibre input:** uniform `alpha_D=||D^{-1}||<=a0` (or `c_*<=a0` for the M2-only target; SDPI/Schur consumers still need `alpha_D` or direct `S_V` control).

Given `(M-W)` and `(A2)`, the diagonal/weighted implications of §1 follow with exact constants. Neither input is proved or refuted for actual 4D SU(2) Wilson: the Wilson `V_2` channel gives only lower bounds `C>=1` and `K_W>=1/64` coefficientwise; there is no all-`g`/all-order Wilson coherence theorem or counterexample, and uniform `alpha_D` is open. Seam offsets are not a third independent missing lemma: the only seam route is `(W-SK_C)`, a sufficient substitute for `(M-W)`, and its cut-overlap special case is refuted in §4.

## 6. Exact checks and labels

All checks are pure Python 3 standard library, deterministic `Fraction` arithmetic, reading no files: `COHERENCE_M2_TRANSPORT_CHECKS.py` reproduces **77 PASS / 0 FAIL** in `COHERENCE_M2_TRANSPORT_CHECKS.log`:
- SITE/BASE exact enumeration `n'=2,4,6`, Hamming counts, polynomials, `D_BASE-T_full=32(n'-1)^3`, SITE diagonal slack; witness cut states disjoint at `n'=6` and `n'=4`.
- Transport scalar-block sandwich and `c_*` identity; S1/S2 blocks; product-Gaussian chaos-`m` table (`m=2,3,4`; `n'=2,4,8`) exact eigenvalues, `W`, `c_*`, `kappa`; repaired `K_W=2` dominance scan `n'=2..24`; star8 values and bounds; testbed constants; conservative `12/5` fallback; exponent-frontier samples.
- Row-sum criterion on rational PSD Gram matrices; dense RP `720/47` and growth ratios; diagonal/weighted implication arithmetic; normalization identities.

**Labels.** Transport algebra, coupled-channel identity, exponent thresholds: `PROVED` (general positive-block/Hilbert algebra). Product-Gaussian closure `kappa<=2/[n'(n'+3)]<2/n'^2` and constants: `PROVED` (product-Gaussian testbed only). SITE/BASE seam arithmetic: `PROVED` finite/exact geometry. Cut-overlap seam support for actual Wilson: `COUNTEREXAMPLE` at leading order `beta_W^2` (coarse-plaquette trial, small `beta_W`). Actual-Wilson diagonal/weighted transport implications: `PROVED-CONDITIONAL` on `(M-W)` and `(A2)`. Actual 4D SU(2) Wilson coherence, weighted coherence, seam-kernel row sum, fibre margin, SDPI/Gram, mass gap and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
