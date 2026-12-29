# Adjacent-Step Summability Thresholds and a Sharpened Direct Cutoff for the Repaired Uniform-Polymer-Tail Bridge

**Label policy:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. Every positive statement below is exact positive-partition algebra or a conditional implication on explicitly named Kotecky-Preiss polymer hypotheses. Actual four-dimensional `SU(2)` Wilson lattice gauge theory inputs - `(R_p)` for `p<4`, logarithmic defect bounds, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap - remain **`OPEN`**. No Clay or breakthrough claim is made.

## 0. Summary

1. **Exact adjacent-tail criterion (`PROVED`, abstract positive-partition class).** For positive partition functions `Z_r(S)` with canonical excess `G_r(S)=log Z_r(S)-F_rS^4=o(S^4)`, adjacent residual increments `u_j:=sup_S|G_{j+1}(S)-G_j(S)|`, tail sums `U_K:=sum_{j>=K}u_j`, and `q:=L^{-gamma} in (0,1)`, the bounded-response target `(R_0)` (`|G_N(S)-G_K(S)|<=C_0 q^K` for all `N>=K,S`) holds iff `C_T:=sup_{K>=1}q^{-K}U_K<inf`. The optimal constant obeys `(1-q)C_T<=C_0^{opt}<=C_T`; the pointwise geometric hypothesis `u_j<=C_adj q^j` is the special case `C_T<=C_adj/(1-q)`.
2. **Sharp log-phase boundary and counterexample (`PROVED` boundary; `COUNTEREXAMPLE`, abstract positive-partition class).** For adjacent bounds `u_j=c q^j(log(j+2))^alpha` (`c>0`, `q in (0,1)`), `(R_0)` holds iff `alpha<=0`. At `alpha=1`, an explicit positive canonical partition family satisfies `E` at `l0=1`, has `u_j->0` and summable `u_j` (`sum u_j<=31/22500<inf`), yet violates `(R_0)` for every finite constant. Thus `E` plus pointwise-vanishing summable adjacent decay does not supply `(R_0)`; the weighted `q^K` tail rate is load-bearing.
3. **Sharp adjacent-tail budget for `E` (`PROVED`, abstract; sharpness `PROVED`).** With `v^{(1)}_j=|G_{j+1}(l0)-G_j(l0)|`, `v^{(2)}_j=|G_{j+1}(2l0)-G_j(2l0)|`, `V_i(K0)=sum_{j>=K0}v^{(i)}_j`, the region `|D_{K0}(l0)|+16V_1(K0)+V_2(K0)<=2/137` is the exact universal sufficient region for `E` at `l0`; for every strict violation an aligned-sign extremal positive canonical family with exact `d,V_1,V_2` reaches `D_N(l0)=d+16V_1+V_2>2/137` at finite `N`.
4. **Sharpened direct `(UPT)=>E` cutoff (`PROVED-CONDITIONAL` on diagonal reference admission).** With `x_N=aM_N/4` and `g(x)=x^4e^{-x}(1+e^{-x})`, the diagonal two-torus polymer bound is `|D_N|<=16K(a,theta)(4/a)^4g(x_N)`. `g` has a unique critical point `x_m in (3.9,4)` and is strictly decreasing on `(x_m,inf)`. With `tau:=a^4/(280576\,K(a,theta))`, the exact threshold is `x_*:=x_m` if `tau>=g(x_m)`, else the unique `r>x_m` with `g(r)=tau`; all large `N` with `x_N>=x_*` satisfy `|D_N|<=2/137`. This threshold is never worse than the inherited safe cutoff and is strictly smaller for a sample case (`r in (22,23)` versus safe threshold in `(26,30)`).
5. **Adjacent-route constants under `(UPT_act)` (`PROVED-CONDITIONAL` on the named uniform polymer-tail hypothesis).** With `C_0:=C_resp C_act A_0`, adjacent perturbations give `u_j<=C_0 q^j`, hence `(R_0)` with constant `C_0/(1-q)` (losing exactly `1/(1-q)` versus the direct response constant `C_0`) and `E` under `|D_{K0}(l0)|+17C_0q^{K0}/(1-q)<=2/137`.

## 1. Setting and inherited identities

Fix a block factor `L>=2`, `a>0`, `0<=upsilon<a`, `gamma:=a-upsilon>0`, and `q:=L^{-gamma} in (0,1)`. Let `Z_r(S)>0` be positive partition functions on a doubling-closed side class `D`, with pressure `F_r=lim_{S->inf}S^{-4}log Z_r(S)` existing. Put

\[
G_r(S):=\log Z_r(S)-F_rS^4=o(S^4),\qquad
\rho_{N,K}:=G_N-G_K,\qquad
D_r(S):=16\log Z_r(S)-\log Z_r(2S)=16G_r(S)-G_r(2S).
\tag{1.1}
\]

Then the exact dilation identity is `D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S)`. The fixed-box terminal law is `E`: `exists l0, K0` such that `|D_N^{(2)}(l0)|<=2/137` for all `N>=K0`. The bounded-response target is `(R_0)`: `exists C_0<inf` with `|\rho_{N,K}(S)|<=C_0 L^{-gamma K}=C_0q^K` for all `N>=K>=1`, `S in D`.

On the polymer side, the Kotecky-Preiss (KP) Cluster Lemma gives a finite `K(a,theta)` such that translation-invariant compatible activities with `||w||_a<=theta<=a/2` on a four-torus of side `M>=2` satisfy `|G_M(w)|<=K(a,theta)M^4e^{-aM/4}`. The uniform polymer response theorem gives, for two such activities with `||w_1-w_0||_a<=eta`,

\[
|G_M(w_1)-G_M(w_0)|\le C_{\rm resp}(a,\theta)\,\eta,\qquad
C_{\rm resp}(a,\theta):=K(a,\theta)\sup_{M\ge2}M^4e^{-aM/4},
\tag{1.2}
\]

with `sup_{M>=2}M^4e^{-aM/4}=(16/a)^4e^{-4}` for `0<a<=8` and `16e^{-a/2}` for `a>=8`. These are inherited facts, used conditionally only in the final two results.

## 2. Results and proofs

### 2.1 Theorem 1 - exact adjacent-tail criterion for `(R_0)` (`PROVED`, abstract)

Define `u_j:=sup_{S in D}|G_{j+1}(S)-G_j(S)|`, `U_K:=sum_{j>=K}u_j`, and `C_T:=sup_{K>=1}q^{-K}U_K`.

**Theorem 1.** `(R_0)` holds iff `C_T<inf`. If `C_T<inf`, `(R_0)` holds with `C_0=C_T`; every `(R_0)` constant satisfies `C_0>=(1-q)C_T`. Hence `(1-q)C_T<=C_0^{opt}<=C_T`.

*Proof.* For `N>=K`, `rho_{N,K}=sum_{j=K}^{N-1}(G_{j+1}-G_j)`, so `sup_S|rho_{N,K}(S)|<=sum_{j=K}^{N-1}u_j<=U_K=C_T q^K q^{-K}<=C_T q^K`. Conversely, `(R_0)` with `C_0` applied to `(N,K)=(j+1,j)` gives `u_j<=C_0q^j`; hence `U_K<=C_0q^K/(1-q)` and `C_T<=C_0/(1-q)`. ∎

**Corollary 1.1.** If `u_j<=C_adj q^j` for all `j>=1`, then `C_T<=C_adj/(1-q)` and `(R_0)` holds with `C_0=C_adj/(1-q)`. The tail formula is sharper when increments are not geometric: `u_1=C_adj q` and `u_j=0` for `j>=2` gives `C_T=C_adj` versus the pointwise bound `C_adj/(1-q)`.

### 2.2 Theorem 2 - sharp log-phase boundary and positive canonical counterexample (`PROVED` / `COUNTEREXAMPLE`, abstract)

**Theorem 2.** For `c>0`, `q in (0,1)`, `alpha in R`, and `u_j=cq^j(log(j+2))^alpha` (`j>=1`), one has `C_T<inf` iff `alpha<=0`. For every `alpha`, `u_j->0` and `sum_j u_j<inf`.

*Proof.* `q^{-K}U_K=cR_K` with `R_K=sum_{m>=0}q^m(log(K+2+m))^alpha`. For `alpha=0`, `R_K=1/(1-q)`. For `alpha<0`, `log(K+2+m)>=log 3>1` gives `R_K<=1/(1-q)`. For `alpha>0`, `R_K>=(log(K+2))^alpha/(1-q)->inf`. The last assertions follow from `q^j` dominating any power of `log(j+2)`. ∎

Thus the exponent `gamma` is critical up to logarithmic corrections: `u_j=cq^jL^{-delta j}` works for every `delta>0`, while `u_j=cq^jlog j` fails for every finite `C_0`.

**Theorem 2' (explicit counterexample).** Take `L=2`, `gamma=4`, `q=1/16`, `c=1/100`, `D={2^n:n>=0}`, and for `N>=1` define

\[
G_N(2):=c\sum_{j=1}^{N-1}q^j\log(j+2),\qquad
G_N(S):=0\ (S\in D\setminus\{2\}),\qquad
Z_N(S):=e^{G_N(S)}>0.
\tag{2.1}
\]

1. For each fixed `N`, `G_N(S)=0` for `S>=4`, so `F_N=0`, `G_N=o(S^4)`, and (2.1) is a positive canonical partition family.
2. `D_N(4)=0`; at `l0=1`, `D_N(1)=-G_N(2)`. Using `log(j+2)<=j+1` and `sum_{j>=1}q^j(j+1)=q(2-q)/(1-q)^2=31/225`,

\[
|D_N(1)|=G_N(2)\le \frac{1}{100}\cdot\frac{31}{225}=\frac{31}{22500}<\frac{2}{137}\quad\text{for all }N\ge1,
\tag{2.2}
\]

so `E` holds at `l0=1` with `K0=1` (and trivially at `l0=4`).
3. Adjacent increments equal `cq^jlog(j+2)` at `S=2` and `0` elsewhere, so `u_j=cq^jlog(j+2)`, `u_j->0`, and `sum_{j>=1}u_j<=31/22500<inf`.
4. Yet `(R_0)` fails for every finite `C_0`: at `S=2`, `sup_{N>=K}rho_{N,K}(2)=U_K>=cq^Klog(K+2)/(1-q)`, so `q^{-K}U_K>=c log(K+2)/(1-q)->inf` and Theorem 1 applies.

This separates `E` plus vanishing summable adjacent decay from `(R_0)` in the abstract class. It is not an actual-Wilson measure and does not refute Wilson `E`.

### 2.3 Theorem 3 - sharp adjacent-tail budget for `E` (`PROVED`, abstract)

Fix `l0` and `K0>=1`. Put `r_j(S):=G_{j+1}(S)-G_j(S)`, `v^{(1)}_j:=|r_j(l0)|`, `v^{(2)}_j:=|r_j(2l0)|`, and `V_i(K0):=sum_{j>=K0}v^{(i)}_j`.

**Theorem 3.** (a) For all `N>=K0`,

\[
|D_N(l0)|\le |D_{K0}(l0)|+16\sum_{j=K0}^{N-1}v^{(1)}_j+\sum_{j=K0}^{N-1}v^{(2)}_j
\le |D_{K0}(l0)|+16V_1(K0)+V_2(K0).
\tag{2.3}
\]

Hence `|D_{K0}(l0)|+16V_1(K0)+V_2(K0)<=2/137` implies `E` at `l0` (with threshold `K0`).
(b) The region is sharp: for any `K0,d>=0` and nonnegative sequences with `d+16V_1+V_2>2/137`, there is a positive canonical partition family with `|D_{K0}(l0)|=d`, `|r_j(li)|=v^{(i)}_j` (`l1=l0,l2=2l0`) and `D_N(l0)=d+16sum_{j<K0}^{N-1}v^{(1)}_j+sum v^{(2)}_j>2/137` at some finite `N`; so `E` fails.

*Proof.* (a) Sum `D_{j+1}-D_j=16r_j(l0)-r_j(2l0)` (the dilation identity) and apply the triangle inequality. (b) Set `G_r(S)=0` for `r<K0` or `S not in {l0,2l0}`; for `r>=K0` set `G_r(l0):=sum_{j=K0}^{r-1}v^{(1)}_j`, `G_r(2l0):=-d-sum_{j=K0}^{r-1}v^{(2)}_j`, `Z_r:=e^{G_r}>0`. Each fixed `r` has support in two sides, so `F_r=0` and `G_r=o(S^4)`. Then `D_{K0}(l0)=0-(-d)=d`, `r_j(l0)=v^{(1)}_j`, `r_j(2l0)=-v^{(2)}_j`, and `D_N(l0)=d+16sum v^{(1)}+sum v^{(2)}`, exceeding `2/137` at finite `N`. ∎

**Corollary 3.1 (conditional on the uniform polymer-tail hypothesis).** Under the activity form `(UPT_act)` of the uniform all-torus KP tail with `x_j<=A_0q^j` and `C_0:=C_{\rm resp}C_{\rm act}A_0`, adjacent perturbations give `|G_{j+1}(S)-G_j(S)|<=C_0q^j` uniformly in `S`. Hence `(R_0)` holds with `C_0/(1-q)` and `E` holds at `l0` whenever `|D_{K0}(l0)|+17C_0q^{K0}/(1-q)<=2/137` (for example if `|D_{K0}(l0)|<=1/137` and `17C_0q^{K0}/(1-q)<=1/137`). The direct-response route keeps constant `C_0`; the adjacent telescope loses exactly `1/(1-q)`, sharply (geometric increments attain `U_K=C_0q^K/(1-q)`).

### 2.4 Theorem 4 - sharpened direct `(UPT)=>E` cutoff (`PROVED-CONDITIONAL` on diagonal reference admission)

Recall diagonal reference admission: there exist `l0,N0,a>0`, `0<theta<=a/2`, and for each `N>=N0` translation-invariant KP activities `u_N` on `Lambda_{M_N}` and `v_N` on `Lambda_{2M_N}` (`M_N=l0L^N`) with `||u_N||_a,||v_N||_a<=theta`, representing the depth-`N` coarse action on those two tori. Put `x_N:=aM_N/4` and `g(x):=x^4e^{-x}(1+e^{-x})`. The KP finite-size bound gives

\[
|D_N|\le 16K(a,\theta)M_N^4e^{-x_N}+K(a,\theta)(2M_N)^4e^{-2x_N}
=16K(a,\theta)\Bigl(\frac4a\Bigr)^4g(x_N).
\tag{2.4}
\]

**Theorem 4.** Let `K=K(a,theta)` and `tau:=a^4/(280576K)` (`137*2048=280576`).
1. `g'(x)=x^3e^{-x}h(x)` with `h(x):=(4-x)+e^{-x}(4-2x)`. There is a unique `x_m in (3.9,4)` with `h>0` on `(0,x_m)` and `h<0` on `(x_m,inf)`; hence `g` strictly increases then strictly decreases.
2. Set `x_*:=x_m` if `tau>=g(x_m)`, else let `x_*=r` be the unique solution in `(x_m,inf)` of `g(r)=tau`. Then every `N>=N0` with `x_N>=x_*` satisfies `|D_N|<=16K(4/a)^4g(x_*)=2/137` (automatic for all `N>=N0` when `tau>=g(x_m)`). Thus `E` holds with `K0=N0` if `tau>=g(x_m)`, and otherwise with `K0=max(N0, ceil((1/ln L)ln(4r/(a l0))))`.
3. `x_*` is never worse than the inherited safe cutoff `x_safe=max(8, 2ln(137*2^{24}K/(54a^4)))`, and is strictly smaller in the sample `a=2,K=1`, where `tau=1/17536` and certified rational bounds give `r in (22,23)` while `x_safe in (26,30)`.

*Proof.* (1) `g'(x)=x^3e^{-x}[(4-x)+e^{-x}(4-2x)]`. For `0<x<=2`, `h>=0`. For `2<x<=3`, `h'=-1+e^{-x}(2x-6)<=-1<0` and `h(3)=1-2e^{-3}>0`, so `h>0`. For `3<=x<=4`, `h'<=-1+2e^{-3}<0`, `h(3)>0`, `h(4)=-4e^{-4}<0`, and `h(3.9)=1/10-3.8e^{-3.9}>0`, giving unique `x_m in (3.9,4)`. For `x>=4`, both `4-x<=0` and `4-2x<0`, so `h<0`. (2) If `tau<g(x_m)`, `g` decreases continuously from `g(x_m)>tau` to `0`, giving unique `r>x_m` with `g(r)=tau`; for `x_N>=r`, `g(x_N)<=tau`, and `16K(4/a)^4tau=16*4^4/280576=4096/280576=2/137`. (3) For `x>=8`, `16K(4/a)^4g(x)<=32K(4/a)^4x^4e^{-x}=2^{13}K/a^4(x^4e^{-x/2})e^{-x/2}<=2^{25}K/a^4e^{-4}e^{-x/2}`, which the inherited choice of `x_safe` makes `<=2/137` (using `e^4>54` by a finite rational Taylor sum and, in the `x_safe=8` branch, `A:=137*2^{24}K/(54a^4)<=e^4`). Hence `g(x_safe)<=tau`, so `x_*<=x_safe`. Sample brackets follow from exact rational bounds for `e^{-22},e^{-23},e^{13},e^{15}`. ∎

## 3. Reproducible checks

A single pure-Python-3 standard-library script (`fractions.Fraction` only, deterministic, no file reads, no floating-point inequality decisions) checks all identities and bounds: **227 PASS / 0 FAIL**, including five deliberately false/corrupted assertions verified to be rejected. It certifies `e^x` and `log n` by rational series with explicit positive-tail remainder bounds. Coverage: geometric and finite tail identities; telescoping and converse; counterexample bounds `31/22500<2/137` and `log3>1`; `alpha=1` lower bounds defeating sample constants; exact extremal-budget construction and boundary cases; exact coefficient/threshold identities for the direct bound; certified signs of `h` at `0.5,2,3,3.9,4,5,10`; sample root bracket `g(22)>1/17536>g(23)`; `256g(23)<2/137<256g(22)`; and inherited constants `17/15`, `17*(2/2329)=2/137`, `16/15`, and `2/137` threshold arithmetic.

## 4. Scope

Theorems 1-3 and the counterexample are exact statements in the abstract positive-partition class. Theorem 4 and Corollary 3.1 are conditional on the named KP polymer hypotheses. None is an actual four-dimensional `SU(2)` Wilson estimate; the positive canonical counterexample is not a Wilson measure and does not refute Wilson `E`. All actual-Wilson targets `(R_p)` (`p<4`), logarithmic defect bounds, `(UPT)`, `(CB0)/(CB1)`, `(R_0)`, `E`, and the mass gap remain **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
