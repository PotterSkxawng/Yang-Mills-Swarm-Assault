# Literal L10/CFN consumer bridge: moving-coboundary erratum, sharp heterogeneity hierarchy, dyadic-lag criterion, and mass-gap and block-averaging routes orthogonality

**Role:** Bridge/Consumer 1 (B1), Campaign C17 (Literal L10, (E1), (SI+), transient control, CFN).
**Scope:** exact model-class theorems, erratum to the the prior campaign moving-CFN definition, certified arithmetic/logs, consumer-ready statements/constants, and dependency DAG. No actual 4D SU(2) Wilson estimate is proved here; all actual-Wilson implications are `PROVED-CONDITIONAL` on named open inputs and every actual-Wilson target remains `OPEN`. Clay problem `OPEN`; no breakthrough claim.

## 0. Bottom line

1. **Erratum (`ERRATUM`, `PROVED`).** A prior report's moving-coboundary CFN theorem assumes `a_k(0)=0`; its own period-2 rescue of the alternating `theta_k` model has `a_odd(0)=-1/4`, so it lies outside that definition. If one normalizes `a_k(0)=0`, the defect is `theta_k=+/-1/4` (order one), violating the required `O(u_k^{-1}(1+log u_k)^M)`. The theorem is correct after deleting `a_k(0)=0` (bounded `sup_k |a_k(0)|` already follows from `sup_k ||a_k||_infty <= C_a`); uniqueness of the coefficient `B` is then proved by averaging and needs `Psi_k(0)=0` (or an invariant bounded base orbit), not `a_k(0)=0`.
2. **New sharp heterogeneity theorem (`PROVED` in the scalar CFN model; `PROVED-CONDITIONAL` for the reduced Wilson tube).** For the scalar tuned normal-form map `v_{k+1}=v_k-A-(B+eps_k)/v_k+r_k`, `|r_k|<=C_r v_k^{-2}(1+log v_k)^M`, the exact weighted drift `T_N:=sum_{k<N} eps_k/v_k` controls containment and pinning: if `sup_N|T_N|<=C_S`, the tuned orbit stays in the tube with `|Phi_B(v_N)-Phi_B(h)|<=Delta(h):=C_S/A+S_B(h)`; if `eps_k>=0` and `T_N->+infty`, the tube exits for all sufficiently large `N`. This generalizes a prior report's log-power example with exact constants.
3. **Sharp dyadic-lag criterion (`PROVED`).** For nonnegative nonincreasing `eps_k`, containment/pinning at `B=B_L` holds iff `L_N:=sum_{j: 2^j<=N} eps_{N-2^j}` is bounded. In particular the log-power family `eps_k=(1+log(k+e))^{-alpha}` is bounded iff `alpha>=1`, with explicit upper constant `T_N <= (1/U_*+2/A) L_N` and matching lower comparison under a bounded terminal orbit. At `alpha=1` the terminal shift is a finite `O_h(1)` constant; at `alpha>1` it tends to zero; at `0<=alpha<1` `T_N=Theta((log N)^{1-alpha})` and containment fails for all sufficiently large depth.
4. **Strict hierarchy and counterexamples (`PROVED`/`COUNTEREXAMPLE`, model class only).** exact `(SI+)` (`eps=0`) `=>` bounded moving coboundary (`E_k=sum_{j<k}eps_j` has bounded deviation from a linear trend) `=>` weighted summability `sup_N|T_N|<infty` `=>` containment/pinning when `B=B_L`. Both arrows are strict:
   - `eps_k=1/(k+1)`: `L_N ~ log N/N -> 0`, so containment/pinning holds, but `H_N~log N` has no bounded linear-trend fit, so no bounded moving coboundary and no uniform fixed-`B` per-step normal form (coordinate shift `H_N` eventually exceeds any fixed `C log^M h` at late steps; explicit violation scale `N~exp(exp(10^{20}))`).
   - `eps_k=(1+log(k+e))^{-1}` (critical): `T_N` bounded (limit `1/A_L`), `E_k` unbounded, and fixed-step `(E1)` residual ratio `eps_k u_k/(1+log u_k)^M -> infty` for every fixed `k,M`.
   - alternating `eps_k=(-1)^k`: bounded primitive `w_k in {0,1}`, moving-coboundary CFN holds, but physical-coordinate fixed-`B` `(E1)` fails at every nonzero step.
   - `eps_k=(1+log(k+e))^{-alpha}`, `0<=alpha<1`: `eps_k->0` yet `T_N->infty` and the tuned tube exits.
5. **Consumer bridge / orthogonality (`PROVED` graph audit; DAG 25 nodes, 22 edges, acyclic).** C17 consumes C16-style inputs `{O4c/LOC2 readings, c2 functional, B_eff identity, SI+/moving coboundary, heterogeneity theorem}` and produces `Lmin+ -> CFN -> {T1 containment (B_eff<=B_L), T2 two-sided normal-form window (B_eff=B_L), T3 literal physical E1 (adds transient centering)}`. There is **no path** from `L10/CFN/T1/T2/T3/Lmin+` to `UV-OS/transfer` (C18), `(I1)/OPE/Ward` (C19), dilation defect (C20), seed `E`, mass gap/Clay, block-averaging route `(H2)/SDPI`, principal-box (C01-C05), fixed-box trace (C02), or series/Borel (C09). The only positive transfer is the **averaged coboundary lemma** `|sum_{k<N}(c2(R_k)-B_eff)/u_k| <= C_avg/U_*`, `C_avg=3C_a+(2/A_L)Lip(a)C_psi`, returned to C16's history-independence sub-target. All actual-Wilson roots remain `OPEN`: `(SI+)`/bounded moving coboundary, `(L1)` localized order-`g^4` expansion, `B_eff<=B_L`/`=B_L`, transient identity.

## 1. Moving-coboundary CFN: corrected definition and erratum (`PROVED`)

Let `E` be a real Banach space, `B_r={||delta||<=r}`, and for admitted steps `k` with `u_k>=U_*`:
```
(M1) beta^B_{k+1}=A+c_k(delta_k)/u_k+r_k,  c_k(delta)=c_k(0)+ell_k(delta)+Q_k(delta,delta),
     |r_k|<=C_r u_k^{-2}(1+log u_k)^M,  sup_k ||ell_k||<=L1, sup_k||Q_k||<=L2,  C_c:=sup_{k,delta in B_r}|c_k(delta)|<infty;
(M2) delta_0 in B_r, delta_{k+1}=F_k(delta_k)+Psi_k(delta_k), F_k(0)=0, Lip(F_k)<=rho<1,
     sup_{B_r}||Psi_k||<=C_psi/u_k, rho r+C_psi/U_*<=r.
```
**Corrected definition (bounded moving coboundary).** There exist `B in R`, functions `a_k:B_r->R`, and errors `theta_k` such that
```
sup_k sup_{B_r}|a_k|<=C_a<infty,  sup_k Lip(a_k)<=L_a<infty,
a_{k+1}(F_k(delta)+Psi_k(delta))-a_k(delta)=c_k(delta)-B+theta_k(delta),
|theta_k(delta)|<=C_theta u_k^{-1}(1+log u_k)^M.
```
No normalization `a_k(0)=0` is imposed.

**Theorem 1 (corrected moving-CFN).** Under `(M1)-(M2)` and the corrected definition, with `v_k:=u_k+a_k(delta_k)/u_k`, if `U_*>=max(4,3A,4C_a)` and the step-size margin `(|B|+C_c+C_a)/U_*+C_v U_*^{-2}(1+log U_*)^M<=A/2`, then along every tube orbit
```
|v_k-u_k|<=C_a/u_k,  u_k/2<=v_k<=2u_k,
v_{k+1}=v_k-A-B/v_k+e_k,   |e_k|<=C_v v_k^{-2}(1+log v_k)^M,
C_v:=4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)].
```
The proof is verbatim a prior report Theorem 1 and never uses `a_k(0)=0`. If `F_k(0)=0`, `Psi_k(0)=0` (or there is an invariant bounded base orbit), and two corrected coboundaries have coefficients `B,B'`, then at `delta=0`, `alpha_{k+1}-alpha_k=(B'-B)+(theta_k-theta'_k)` with bounded `alpha_k=a_k(0)-a'_k(0)`; averaging `k<N` gives
```
|B'-B| <= 2C_a/N + (C_theta+C'_theta)/N * sum_{k<N} u_k^{-1}(1+log u_k)^M -> 0,
```
since along a tube `u_k>=U_*+(A/2)(N-k)` and `N^{-1} sum_{m<N} (log m)^M/m = O(log^{M+1}N/N) -> 0`. Hence `B=B'`.

**Erratum witness (`COUNTEREXAMPLE` to the literal normalization).** A prior report §5.1 uses `N=1/4,s=1/20,R_*=1,q=1/2`, `theta_even=0, theta_odd=1/2`, `c_k(delta)=theta_k+3/10+delta/4`, and `a_k(delta)=alpha_k+beta delta` with `beta=-1/2`, `alpha_even=0`, `alpha_odd=-1/4`, `B=11/20`. Exact checks: `a_{k+1}(q delta)-a_k(delta)=c_k(delta)-B` for both parities, but `a_odd(0)=-1/4 !=0`. After subtracting `alpha_k`, the normalized `b_k(delta)=-delta/2` satisfies `b_k(0)=0` but has defect `theta_k=+/-1/4`; at `u=10^{100}, M=32` the ratio `|theta_k|/[u^{-1}(1+log u)^{32}]=5.58x10^{23}`, so the required bound fails. The same holds for the symmetric `B_L +/- 0.2` period-2 family (`a_odd(0)=-0.2`). A prior report §3.5 already noted the state-space versus time-dependent distinction; this report locates and corrects the exact theorem statement.

## 2. Drift identity and sharp scalar containment/pinning theorem (`PROVED`)

Let `A>0`, `B in R`, `M>=0`, `C_r,C_eps<infty`, `U_0>=max(2,4|B|/A,e^M)` so `Phi_B(u):=u/A-(B/A^2)log u` is strictly increasing with derivative in `[1/(2A),2/A]` on `[U_0,infty)`. Consider the scalar normal-form model on a tube `v_k>=U_0`:
```
(H_eps)  v_{k+1}=v_k-A-(B+eps_k)/v_k+r_k,   |r_k|<=C_r v_k^{-2}(1+log v_k)^M,  |eps_k|<=C_eps,
```
with decrement `v_k-v_{k+1} in [A/2,3A/2]`. For `U_0` large, the elementary expansion of `Phi_B(v)-Phi_B(v')` gives an explicit `C_Phi=C_Phi(A,B,M,C_r,C_eps)` such that
```
Phi_B(v_k)-Phi_B(v_{k+1}) = 1 + eps_k/(A v_k) - q_B/v_k^2 + O(C_Phi v_k^{-2}(1+log v_k)^M),
q_B:=B^2/A^2+B/2.
```
(One valid choice is `C_Phi=|q_B|+|B|C_eps/A^2+C_r/A+8(1+|B|/A^2)(A+|B|+C_eps+C_r+1)`; `C_B:=|q_B|+C_Phi`.) Hence along any tube orbit
```
(star)  Phi_B(v_N) = Phi_B(v_0) - N - (1/A) T_N + E_N,   T_N:=sum_{k<N} eps_k/v_k,
        |E_N| <= C_B sum_{k<N} v_k^{-2}(1+log v_k)^M.
```
For the two-loop-tuned initial value `v_0=Phi_B^{-1}(Phi_B(h)+N)` (so `Phi_B(v_0)=Phi_B(h)+N`), `Phi_B(v_N)-Phi_B(h) = -(1/A)T_N+E_N`.

Define the explicit barrier sum
```
S_B(h):=C_B [ (h/2)^{-2}(1+log(h/2))^M + sum_{m>=1} (h+(A/4)m)^{-2}(1+log(h+(A/4)m))^M ] < infty
```
(same structure as L10_LITERAL Lemma 3.4, with the explicit `C_B`). Take `h>=h_0(data)` so `h/2>=U_0`, `Delta(h):=C_S/A+S_B(h)<=1/2`, and `K(v):=C_B v^{-2}(1+log v)^M` is decreasing on `[h/2,infty)`.

**Theorem 2 (weighted drift criterion).**
1. **Bounded drift (`PROVED`).** If `C_S:=sup_N |T_N|<infty`, then for every `N>=1` the tuned orbit satisfies `v_j in [L_j,U_j]` for all `0<=j<=N`, where `L_j=Phi_B^{-1}(Phi_B(h)+(N-j)-Delta(h))`, `U_j=Phi_B^{-1}(Phi_B(h)+(N-j)+Delta(h))`. In particular `v_j>=h/2>=U_0`, `v_N>=h-2A Delta(h)`, `|Phi_B(v_N)-Phi_B(h)|<=Delta(h)`, and `|v_N-h|<=2A Delta(h)`, uniformly in `N`.
2. **Unbounded positive drift (`PROVED`).** If `eps_k>=0` and `T_N->+infty`, then for any fixed `h,U_*` and all sufficiently large `N`, no tuned orbit remains in `{v>=U_*}` through step `N`: if it did, `|E_N|<=C_B sum_{m>=0}(U_*+(A/2)m)^{-2}(1+log(...))^M=:S_B(U_*)<infty`, so `(star)` gives `Phi_B(v_N)<=Phi_B(h)-T_N/A+S_B(U_*)`, contradicting `Phi_B(v_N)>=Phi_B(U_*)` for large `N`.
3. **Finite drift limit (`PROVED`).** If `eps_k>=0` and `T_N->T_infty<infty`, containment and pinning hold for large `h` and `|Phi_B(v_N)-Phi_B(h)+T_infty/A|<=S_B(h)+o(1)`; the terminal shift is `-2T_infty+O_h(1)` in `v`. At `eps_k=0`, `T_infty=0` and this recovers the two-sided window of L10_LITERAL Theorem 3.5. For signed `eps`, only `sup_N|T_N|<infty` is needed in (1).

*Proof of (1).* Mirror L10_LITERAL Lemma 3.4. `v_0` lies inside `(L_0,U_0)`. If `k` is the first exit, then for `j<k`, `v_j>=L_j>=h+(A/4)(N-j)` (using `m=N-j>=1`, `m-Delta>=m/2` and `Phi'_B<=2/A`). Thus `|E_k|<=S_B(h)<=Delta` and `|T_k|/A<=C_S/A<=Delta`, so `(star)` puts `v_k` within `Delta` of `Phi_B^{-1}(Phi_B(h)+N-k)`, contradiction. ∎

## 3. Sharp dyadic-lag criterion (`PROVED`)

Let `eps_k>=0` be nonincreasing and let the tube bound `v_k-v_{k+1} in [A/2,3A/2]` hold. Define `L_N:=sum_{j>=0: 2^j<=N} eps_{N-2^j}` (`L_N>=eps_{N-1}` for `N>=1`).

**Theorem 3 (dyadic-lag criterion).**
1. **Upper comparison (`PROVED`, no orbit assumptions beyond tube).** For all `N>=1`,
```
T_N = sum_{k<N} eps_k/v_k <= (1/U_*+2/A) L_N.
```
*Proof.* Put `m=N-k>=1`, so `v_{N-m}>=U_*+(A/2)m`. The `m=1` term is `<=eps_{N-1}/U_*`. Group `m in [2^j,2^{j+1})` for `j>=1`: the block has at most `2^j` terms, denominator `>=(A/2)2^j`, and numerator `eps_{N-m}<=eps_{N-2^{j+1}+1}<=eps_{N-2^{j+1}}` (monotonicity). Hence block sum `<=2^j eps_{N-2^{j+1}}/((A/2)2^j)=(2/A)eps_{N-2^{j+1}}`. Sum over `j`, noting `eps_{N-1}` accounts for the `j=0` term of `L_N`. ∎
2. **Lower comparison (`PROVED`, under bounded terminal orbit).** Suppose the tuned orbit stays in the tube through `N`; since `eps_k>=0`, `(star)` gives `Phi_B(v_N)<=Phi_B(h)+S_B(h)`, so `v_N<=h+C_h^+` with `C_h^+:=2A S_B(h)` (for large `h`). For `m=N-k>=1`, `v_k<=v_N+(3A/2)m<=C_0+(3A/2)m`, `C_0:=h+C_h^++1`. For `m>=max(1,C_0)`, `v_k<=C_1 m` with `C_1:=3A/2+1`. Hence, discarding only finitely many early dyadic blocks `2^{j+1}<max(1,C_0)`,
```
T_N >= (1/(2C_1)) sum_{j: 2^{j+1}<=N, 2^{j+1}>=max(1,C_0)} eps_{N-2^{j+1}+1} >= (1/(2C_1)) sum_{j: ...} eps_{N-2^{j+1}}.
```
Consequently, for fixed data and large `h`, `sup_N L_N<infty` iff `sup_N T_N<infty`, and (combining with Theorem 2) the tuned orbit is contained and pinned iff `sup_N L_N<infty`.
3. **Log-power boundary (`PROVED` corollary).** For `eps_k=(1+log(k+e))^{-alpha}`, `alpha>=0`, one has `L_N=Theta((log N)^{1-alpha})` (with `L_N~ (1/ln 2)(log N)^{1-alpha}` for slowly varying ranges; at `alpha=1`, `L_N in [c_-,c_+]`). Thus:
   - `alpha>1`: `T_N->T_infty<infty`, containment/pinning with vanishing limit shift;
   - `alpha=1`: `T_N` bounded and increasing to a finite nonzero constant (asymptotically `1/A`), containment/pinning with finite `O_h(1)` terminal shift; fixed-step `(E1)` fails for every fixed `k` since `eps_k u_k/(1+log u_k)^M->infty`;
   - `0<=alpha<1`: `T_N>=c_alpha (log N)^{1-alpha}->infty` (by Theorem 3 lower comparison or direct integral comparison), so short of astronomical depth `N~exp(c^{1/(1-alpha)})` every fixed tube exits. Numerical orbits at `A_L(3),B_L(3),h=50` confirm `T_N=1.0205,1.4340,1.8836,2.3414` at `N=200,400,800,1600` for `alpha=1/2`; `0.4395,0.5761,0.7108,0.8359` for `alpha=1`; `0.0853,0.0967,0.1047,0.1097` for `alpha=2` (all tube-contained at these depths, as expected from the huge exit scale).

## 4. Strict hierarchy and witness math (`PROVED`/`COUNTEREXAMPLE` in scalar CFN class)

For state-independent `eps_k` in `c_k(delta)=c_2(delta)+eps_k` with fixed contraction `F` and no `Psi` (`delta=0` invariant), a **stationary** coboundary requires `eps_k=0`; a **time-dependent bounded** moving coboundary is `a_k(delta)=a(delta)+w_k` with `w_{k+1}-w_k=eps_k` and `sup_k|w_k|<infty`, i.e. there exists `B` with `sup_k|sum_{j<k}(eps_j+B_eff-B)|<infty` (equivalently partial sums of `eps_j` have bounded deviation from a linear trend). Thus:

| condition | strength | witness separating from previous/next |
|---|---|---|
| exact `(SI+)`: `eps_k=0` | strongest | `eps_k=(-1)^k` is bounded-coboundary but not stationary |
| bounded moving coboundary | `=>` weighted summability | `eps_k=1/(k+1)`: `T_N` bounded/→0, but `H_N~log N` has unbounded linear-trend deviation (`4.476` at `N=1000` to `6.507` at `N=10000` for optimal `c=H_N/N`), so no bounded primitive |
| weighted summability `sup_N|T_N|<infty` | `=>` containment/pinning | `eps_k=(1+log(k+e))^{-1/2}`: `eps_k->0`, yet `T_N~2(log N)^{1/2}->infty`, tube exits for large `N` |
| pointwise `eps_k->0` | weakest | `eps_k=1` constant fails fixed-step `(E1)` and has `T_N~ (1/A)log N` |

Additional exact checks:
- `eps_k=1/(k+1)`: tuned orbit at `h=20,A=A_L(3),B=B_L(3),N=1600` has `T_N=0.01700`, `|v_N-h|=0.0144`, so containment/pinning holds; fixed-step `eps_0=1` residual ratio at `u=10^{100}` has `log10=24.3`, so literal `(E1)` fails. Lack of a uniform fixed-`B` normal form in any near-identity coordinate: a shift `w_k` solving `w_{k+1}-w_k=eps_k+O(u_k^{-1}log^M)` must have `w_N~H_N~log N`, while late steps have `u_k~h` and the coefficient `w_k/v_k^2` is only allowed to be `O(v_k^{-2}log^M v_k)`, i.e. `|w_k|=O(log^M h)`; `log N` eventually exceeds every fixed `C log^M h` (log-log scale `N~10^{10^{20}}` at `h=20,M=32`).
- Alternating `eps_k=(-1)^k`: bounded primitive `w in {0,1}`; `T_N=0.02505` at `N=1000,h=20`; physical fixed-`B` residual still diverges like `u/(1+log u)^M`.
- The alternating `theta_k` model's exact period-2 coboundary (`B=11/20`) is valid only with the corrected normalization-free definition of §1; this report removes the contradiction used to exclude it.

## 5. Consumer-ready statements, transfer constants, DAG, and campaign connections

### 5.1 Minimal local lemma `Lmin+` (consumer form; `PROVED-CONDITIONAL`, `OPEN` actual Wilson)

For the actual straight-path SU(2) Wilson block step (odd `L>=13`, `u_k=g_k^{-2}`, `A_L=11 log L/(3pi^2)`, `B_L=17 log L/(3pi^4)`, `B_L/A_L=17/(11pi^2)`), assume one localized Banach tail chart `(E,||.||)`, `R_*`, `r,U_*`, `rho in [0,1)`, `C_psi,C_r,C_eps<infty`, bounded `ell,Q`, fixed `B_eff=c_2(R_*)`, and along any admitted tube history `delta_k=R_k-R_* in B_r`:
- `(L0)` step homogeneity or a proved replacement: either exact `(SI+)` (`c_{2,k}=c_2`, fixed `F`), or a bounded moving coboundary `(a_k,theta_k,B)` as in §1, or the weak weighted/dyadic condition for containment only (`B=B_eff in {B_L}` and `sup_N |T_N|<infty`, e.g. `sup_N L_N<infty` for monotone nonnegative `eps`).
- `(L1)` one-step quadratic expansion `beta^B_{k+1}=A_L+[c_{2,k}(delta_k)]/u_k+r_k`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^{32}`.
- `(L2)` tail dynamics `delta_{k+1}=F(delta_k)+Psi_k(delta_k)`, `Lip(F)<=rho<1`, `||Psi_k||<=C_psi/u_k` (or `C_psi u_k^{-1}(1+log u_k)^{K<=32}`), `delta_0 in B_r`, closure `(NF3)`, margin `(NF4)`.
- `(L3)` coefficient `B_eff<=B_L` (T1 containment) or `B_eff=B_L` (T2 two-sided normal-form window); `(T)` transient centering `c_2(R_*-F^kR_*)=B_L` for all `k` (T3 literal physical `(E1)`).

Conclusions: `CFN` `v_k=u_k+a(delta_k)/u_k` gives `v_{k+1}=v_k-A_L-B_eff/v_k+e_k`, `|e_k|<=C v_k^{-2}(1+log v_k)^{32}`, transient layer `k_*>=max(0,ceil([log(Lip(a)r u_0)-32log(1+log U_*)]/|log rho|))` (replace `r` by `||delta_0||`). Transfer constants: `C_a=||ell||r/(1-rho)+||Q||r^2/(1-rho^2)`, `Lip(a)=||ell||/(1-rho)+2||Q||r/(1-rho^2)`; explicit moving-CFN `C_v` as in §1; inhomogeneity criterion `T_N` and `L_N` with `C_upper=1/U_*+2/A_L`, `C_lower=1/(2(3A_L/2+1))`; averaged coboundary `C_avg=3C_a+(2/A_L)Lip(a)C_psi`.

### 5.2 mass-gap and block-averaging routes / C01-C25 mapping (`PROVED` graph; DAG in `consumer_map.json/csv`, 25 nodes/22 edges, acyclic)

| Campaign / target | Relation to C17 (`this report`) | Needed missing lemma / status |
|---|---|---|
| C16 (O4c/LOC2, c2, B_eff, history) | **upstream producer**, and receives `AVG_COBOUND_LEMMA -> AVG_HISTORY` (`PROVED-CONDITIONAL`) | O4c/LOC2 readings; `(SI+)`; `B_eff<=B_L/=B_L`; `L1` localized order-`g^4`; all `OPEN` |
| C17 internal `L10_LITERAL` | **T1/T2/T3 outputs only**, with roots `{O4AC_LOC2_READINGS, C2_FUNCTIONAL, SI_PLUS, HETEROGENEITY_HIERARCHY, B_EFF_IDENT}` | T1 `B_eff<=B_L`; T2 `B_eff=B_L`; T3 transient; `L10_LITERAL` `OPEN` |
| C01-C05 mass-gap route principal box/toron/flux/zero-free/box criteria | **orthogonal**: no path from C17 nodes | separate spectral/box inputs; actual Wilson `OPEN` |
| C18 UV-OS/constructive continuum | **orthogonal**: no edge from `L10/CFN/T1/T2/T3/Lmin+` to `UV_OS_TRANSFER_C18` | Smith exact shooting + UV stability + Balaban print locks; independent of L10 (a prior report M1) |
| C19 OPE/(I1)/(I2)/Ward | **orthogonal**: no path | `(I1)`, `(I2)`, `d_C<=5` subtraction, extended OPE; `OPEN` |
| C20 dilation defect/(UPT)/(CB0)/(CB1) | **orthogonal**: no path to or from dilation node | independent residual/volume route; `OPEN` |
| C21 UV-wing `(GC*)` | **orthogonal** (no path) | fine/fibre witness or no-go; `OPEN` |
| C22 Wall bridges SC-W/FT-W | **orthogonal** to block-averaging route; no C17 bridge | repaired FT-W* and finite-group separators only; actual bridges `OPEN` |
| C23 Lean/statement fidelity | **downstream public DAG only**: L10 statement is non-root descendant; `Lmin+`/hierarchy statements are candidate formal targets | statement lock, no `sorry`; actual theorem remains conditional |
| C24 certified computation | checks reproducible here: 67 PASS/0 FAIL (`checks.py -> checks.log`) | independent replay welcome |
| C25 moonshots | no positive edge; C17 provides a sharp testbed/obstruction library | no Clay input |

**block-averaging route:** `WALL2_H2_SDPI` has no incoming path from C17 (`D2_*` checks); L10/CFN does not control `(H2)`, `BP_loc`, `SDPI`, `alpha_D`, seam orthogonality, or common-mode. **mass-gap route:** C17 feeds only the tuned-flow containment/pinning branch (`T1/T2`), not `E`, `(I1)/(I2)`, OS, Ward, or mass gap. The DAG is acyclic and no node is its own ancestor.

## 6. Reproducibility, labels, limits, credits

- **Code:** `checks.py` (pure Python 3 stdlib, deterministic, writes `checks.log`, `consumer_map.json`, `consumer_map.csv`); observed **`TOTAL PASS=67 FAIL=0`**, sections A constants/thresholds, B moving-coboundary erratum, C drift/dyadic/hierarchy witnesses, D consumer DAG acyclicity/root sets/orthogonality. Log includes only finite exact rational identities and float illustrations; float orbit values are `NUMERICAL`, not interval certificates and never gauge evidence.
- **Exact labels.** `PROVED`: corrected moving-CFN theorem (normalization-free) and coefficient uniqueness averaging; drift identity `(star)` with explicit `C_Phi,C_B`; Theorem 2 weighted drift criterion; Theorem 3 dyadic-lag two-sided comparison and log-power corollary; strict hierarchy implications/witness algebra; DAG acyclicity/orthogonality/root sets; erratum arithmetic. `PROVED-CONDITIONAL`: all actual-Wilson statements under `Lmin+`/named Smith/Balaban readings and `(SI+)`-replacement. `COUNTEREXAMPLE` (model class only): normalized alternating `theta_k` model; `eps=1/k` no bounded primitive/uniform fixed-`B` normal form; `eps=(log)^{-alpha}, alpha<1` exit; `alpha=1` fixed-step `(E1)` failure; alternating physical `(E1)` failure. `NUMERICAL`: finite orbit values and threshold roots (`log10 U_*=30.032/29.793`). `OPEN` (actual 4D SU(2) Wilson): `(SI+)`/moving coboundary, `(L1)` localized expansion, `(L2)` tail contraction print readings, `B_eff<=B_L`/`=B_L`, transient identity, `L10/CFN/E2/E1`, `UV-OS`, `(I1)/(I2)`, `E`, mass gap, Clay.
- **Limits / red flags.** No actual-Wilson estimate or counterexample is claimed; all toy models are scalar/local-Gaussian/model-class. The moving-coboundary theorem remains conditional for Wilson; the corrected definition does not prove a moving coboundary exists. The graph orthogonality is an audit of the documented dependency map, not an impossibility theorem about novel routes. `B_eff` actual Wilson value and `(SI+)` remain uncomputed.
- **Internal inputs (credit):** A prior report L10_E1 Theorem T; a prior report CFN/L_min; prior reports (quantifiers/red-team/(SI+)/scale); prior reports (Theorem T+, heterogeneity log-log threshold, moving-CFN, Lmin+, asymptotic homogeneity); prior reports (consumer DAG/errata/synthesis); a prior report external survey. External credits per a prior report: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/no mass gap); Alpoge-Sussman (cite only, no licence); KITP statements 3/4; Smith Zenodo 24094979 (CC-BY-4.0); Balaban 1982/1984-88; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Piazza-Shen arXiv:2610.35286; Misumi arXiv:2612.00849; rStation/arhancanli/Yi Yu cite-only; `hairer/humanise-yang-mills` CC-BY-4.0 and `scottnarmstrong/yang-mills-informalization`/`balaban-lean` Apache-2.0; no external input closes L10, `(SI+)`, `B_eff`, `E`, `(H2)`, or `P`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
