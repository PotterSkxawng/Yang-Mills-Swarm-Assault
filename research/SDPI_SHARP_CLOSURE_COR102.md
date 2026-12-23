# report - Campaign C12 (SDPI Gram, cross-leakage, optimized margins, full Cor. 102)

**Role:** S1 Scout/Literature, with theorem + certified computation · **Date:** 2026-12-23

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** The sharp Gram closure, exact finite-`n` optimizer, rational certificates and Cor. 102 consumer below are conditional on the named all-`f` level-uniform hypotheses `(M1)-(M4)` (and the quoted `(H1)`/Cor. 166 input); no Wilson estimate is proved. No a Clay-level result/a candidate result or Clay claim.
2. **E37-05 reconciled (`PROVED` algebra + exact counterexample to a conflation).** The two boundary constants are both correct for **different closures**, not competing values for one theorem:
   - `K_1^{*,\mathrm{lean}} = n_0(1-a)^2/[16(1+a)]` is exact for the old/report/Lean closure `C_B^{\mathrm{lean}}(n)=1+[K_0+(2+4r)K_1]/n` (`r=u/m`), valid under `n≥max(4,K_0+2K_1)`.
   - `K_1^{*,\mathrm{sharp}} = n_0(1-a)^2/[4(1+a)]` is exact for the strictly sharper closure `C_B^*(n)=(1+K_0/n)/(1-K_1/n)\,(1+u_0K_1/(mn))`, valid for all `n>K_1` (report; re-proved here).
   Since `C_B^*(n)≤C_B^{\mathrm{lean}}(n)` (strict when `K_1>0`), the Lean theorem is not refuted, but the route-map sentence “canonical … `/16`, not `/4`” (report `PUBLIC_ROUTE_MAP.md` line 119 / `REPORT.md` line 112) is an erratum: `/4` is not superseded; it belongs to the sharp closure. Canonical naming: `K_1^{*,\mathrm{lean}}` and `K_1^{*,\mathrm{sharp}}`.
3. **New Theorem B (exact finite-`n` optimizer, `PROVED`).** For the sharp closure the exact infinite-product objective is
   `Gamma_inf(m)=A_inf * prod_{j>=0}(1+c_j/m)`, `A_inf=prod (1+K_0/n_j)/(1-K_1/n_j)`, `c_j=u_0K_1/n_j`, `n_j=2^j n_0`. Its exact maximizer is `m^*=1-a` when `a<1` and `T(1-a)<=(1-a)/2`, and otherwise the unique root of `T(m)=m/(u_0+m)`, where `T(m)=sum_j c_j/(m+c_j)` is strictly decreasing. This replaces the leading-exponent `m_opt` in report's finite-`n` table by the true finite-`n` optimizer; the exact boundary threshold for `a=0` is the unique `K_1^{**}` solving `sum_j K_1/(n_0 2^j+K_1)=1/2` (`0.594173795` at `n_0=2`, vs leading `0.5`; `1.188347589` at `n_0=4`; for `a=1/2`: `0.090709656` at `n_0=2`, `0.181419312` at `n_0=4`).
4. **New certified rational lower bounds (`PROVED` exact `Fraction` certificates).** For every rational test margin `m`, `P_J in Q` times the rational tail `T_tail` (with `e^{T_tail}<=1/(1-T_tail)`, `T_tail<1`) gives an exact rational lower bound on `varpi_inf(m)`. This sharpens report's finite-`n` certified `varpi` row-wise by factors up to `2.46x`: e.g. `K_1=1,n_0=2` gives `varpi>=0.063245731824` (report: `0.02575`), `K_1=1/2,n_0=2` gives `0.181686312004` (`0.1318`), `K_1=1/4,n_0=2` gives `0.302810520006` (`0.2790`), `K_0=1,K_1=1,n_0=2` gives `0.026526679275` (`0.009475`), `K_1=1/2,n_0=2,a=1/2` gives `0.121577293619` (`0.08787`). At `K_1=1,n_0=2` the certified gap constants become `m_*^{Cor102}>=1.0956e-4` and `m_*^{imp}>=2.6748e-4` (vs report certified `4.46e-5` / `1.089e-4`).
5. **Sharpness of the closure from `(alpha,beta_0,kappa)` alone (`PROVED` attainment family; `COUNTEREXAMPLE` to any universal improvement using only these three bounds).** For every rational `u_0>0`, `0<q=K_1/n<1`, the scalar block family `a=u_0 q(1-q)`, `c=q`, `d=1/[u_0(1-q)]`, `e=(1+K_0/n)a` attains `alpha=u_0`, `beta_0=1+K_0/n`, `kappa=q`, `delta^2=alpha*beta*kappa` and Gram frontier `C_B^*(n)` **exactly**. Thus no closure theorem using only `(B1),(B2),(alpha<=u_0)` can beat `C_B^*`; any improvement must use extra Wilson structure or replace the hypotheses.
6. **Cor. 102 consumer with all hypotheses exposed (`PROVED-CONDITIONAL`).** Under level-uniform sharp-closure hypotheses (all `j`, `n_{j-1}>K_1`) and `(H1) BP(n_0,varpi_0)`, Cor. 102 yields `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma_inf(m^*)`, `m_*^{Cor102}=16varpi/(625e^2 ell)`, `m_*^{imp}=varpi/(16e^2 ell)=(625/256)m_*^{Cor102}`, `ell=n_0a_0`. Literal Cor. 102 cannot reach the Smith direct-chain constant `log(3425/3416)/ell` even at ideal `varpi=1/2,Gamma=1` (needs `varpi=0.759455`); improved `m_*^{imp}` reaches it only for `varpi>=0.311073` (certified checks E). All actual-Wilson inputs remain `OPEN`.

---

## 1. State map (scouting update, only usable items)

| Item | Exact content | Status | Source / use |
|---|---|---|---|
| Sharp cross-leakage | `delta^2 <= alpha*beta*kappa` for arbitrary positive Hilbert blocks; old `/(1-kappa)` loss removable and strict for scalar `kappa>0` | `PROVED` | report §1; re-proved §2.1 here; checks A |
| Sharp Gram closure | `C_B^*(n)=(1+K_0/n)/(1-K_1/n)(1+u_0K_1/(mn))`, valid `n>K_1`; beats report robust `B` (strict `K_1>0`) and old Lean `C_B^{lean}` under old validity | `PROVED-CONDITIONAL` on `(alpha,beta_0,kappa)` | report/176/183; Theorem 1 here |
| Old/report/Lean closure | `C_B^{lean}=1+[K_0+(2+4r)K_1]/n`; `K_1^{*,\mathrm{lean}}=n_0(1-a)^2/[16(1+a)]`; Lean `SDPIGram` kernel-checked | `PROVED` for that closure | report/340/377; not superseded, just different bound |
| Exact finite-`n` sharp optimizer | boundary condition `T(1-a)<=(1-a)/2`; else unique root `T(m)=m/(u_0+m)`, `T(m)=sum u_0K_1/[m n_j+u_0K_1]`; boundary threshold `sum u_0K_1/[(1-a)n_j+u_0K_1]=(1-a)/2` | `PROVED` (new); numerics `NUMERICAL` | Theorem 2, checks C/D |
| Tower summability | dyadic any `p>0`; polynomial `pq>1` iff at comparison-bound level, critical exact asymptotics; generalized leading thresh `K_1^*=n_0(1-a)^2/[2 sigma(1+a)]`, `sigma=n_0 sum 1/n_j` (dyadic `sigma=2` gives `/4`) | `PROVED` algebra; literal Cor.102 dyadic only | §4, quoted report/183 |
| Cor. 102 consumer | `(H1)` + `(H2)` product `Gamma` ⇒ `BP`, gaps literal/improved; exact start-level condition | `PROVED-CONDITIONAL` | §5, checks E |
| Wilson `(M1)-(M4)` | all-`f` `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `alpha<=1+a`, uniformity on intermediate laws/tuning | `OPEN` | report/183; no external supply (report; report) |
| External | no 4D weak-coupling LSI/SDPI input; strong-coupling area-law Lean (`bharathsrivats`, Apache-2.0) not summable; an external public claim package existence-only (Apache-2.0, pin `319ecd5…`); Shoal #8/#11 verification | `QUOTE` / comparator only | report/340; credit §8 |

---

## 2. Theorem 1 - sharp cross-leakage and Gram frontier (`PROVED`)

### 2.1 Notation and sharp block inequality

Let `T=[[A,C],[C*,D]]>0` on `H_c oplus H_v`, `S=A-CD^{-1}C*>0`, `D_A=D-C^*A^{-1}C>0`, `K_A=C^*A^{-1}C`, `B_c>=0` on `H_c`. Define
`alpha=||(T^{-1})_{vv}||=||D_A^{-1}||`, `beta_0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `delta^2=||T_A T^{-1}T_B^{1/2}||^2=||D^{-1}C^*S^{-1}B_c^{1/2}||^2`.

**Lemma 1 (`PROVED`).** `delta^2 <= alpha*beta*kappa`.

*Proof.* Factor `D^{-1}C^*S^{-1}B_c^{1/2}=(D^{-1}C^*S^{-1/2})(S^{-1/2}B_c^{1/2})`, so `delta^2<=rho_2*beta` with `rho_2=||D^{-1}C^*S^{-1/2}||^2=lambda_max(D^{-1}C^*S^{-1}CD^{-1})`. Put `M=D^{-1/2}K_AD^{-1/2}`; `0<=M<=kappa I` and `D_A=D^{1/2}(I-M)D^{1/2}`. Woodbury gives
`D^{-1}C^*S^{-1}CD^{-1}=D^{-1/2}(M+M(I-M)^{-1}M)D^{-1/2}=D^{-1/2}M(I-M)^{-1}D^{-1/2}`
(since `I+(I-M)^{-1}M=(I-M)^{-1}`). Because `M<=kappa I` and both commute with `(I-M)^{-1}>0`, `kappa(I-M)^{-1}-M(I-M)^{-1}=(kappa I-M)(I-M)^{-1}>=0` gives `M(I-M)^{-1}<=kappa(I-M)^{-1}`. Hence `rho_2<=kappa*||D^{-1/2}(I-M)^{-1}D^{-1/2}||=kappa||D_A^{-1}||=alpha kappa`; the product bound gives Lemma 1. ∎

Equality is attained on scalar blocks (below), and the old `delta^2<=alpha*beta*kappa/(1-kappa)` (report Lemma 2) is strict for every scalar block with `kappa>0`; checks A verifies exact rational strictness on five families.

### 2.2 Sharp Gram closure and attainment

The Gram criterion is `C_B >= beta + delta^2/(u-alpha)` (`u=C_A^0>alpha`).

**Theorem 1 (`PROVED-CONDITIONAL` on `(alpha,beta_0,kappa)` bounds).** Let `u_0=1+a>=alpha`, `m=u-u_0>0`, `u=u_0+m`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, and `n>K_1`. Then `S(n',n;u,C_B)` holds with
\[
\boxed{\ C_B^*(n;m)=\Bigl(1+\frac{K_0}{n}\Bigr)\frac{1+\frac{u_0K_1}{mn}}{1-\frac{K_1}{n}}
=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u K_1}{m(n-K_1)}\Bigr).\ }
\]
Moreover this frontier is exact for scalar blocks: no `C_B<C_B^*` can hold under the displayed three bounds alone.

*Proof.* `beta<=beta_0/(1-kappa)` (from `S>= (1-kappa)A`). By Lemma 1 and `u-alpha>=m`, `alpha/(u-alpha)<= (u-m)/m =:r-1` (since `u-m=u_0>=alpha`), so
We must show the required lower bound is at most
`beta[1+(r-1)kappa] <= beta_0[1+(r-1)kappa]/(1-kappa) = beta_0[1+r kappa/(1-kappa)] = beta_0[1+rK_1/(n-K_1)]`.
Since `r=u/m`, and `[1+u_0K_1/(mn)]/(1-K_1/n)=1+ (1+u_0/m)K_1/(n-K_1)=1+rK_1/(n-K_1)`, this is `C_B^*(n;m)`. ∎

*Sharpness/attainment.* For rational `u_0>0`, `q=K_1/n in (0,1)`, set `a_s=u_0 q(1-q)`, `c=q`, `d=1/[u_0(1-q)]`, `e=(1+K_0/n)a_s`, `T=[[a_s,c],[c,d]]`, `B_c=e`. Exact scalar algebra gives `alpha=u_0`, `beta_0=1+K_0/n`, `kappa=q`, `beta=beta_0/(1-q)`, `delta^2=alpha beta q`, and `beta+delta^2/(u-alpha)=C_B^*(n;m)`. Thus the scalar class attains every constraint simultaneously; the closure cannot be improved from these three data. Checks A verifies the rational family and the ordering `C_B^*<=B_{\rm robust}`: explicitly `B_{\rm robust}-C_B^*=(1+K_0/n)u_0K_1^2/[mn^2(1-K_1/n)^2]>=0` (strict `K_1>0`), and `C_B^*<=C_B^{lean}` for `n>=K_0+2K_1` (checked algebraically and on random admissible rationals).

*Threshold reconciliation.* Optimizing the leading Cor. 102 exponent over `m` in `Phi(m)=min(1/2,1/(u_0+m)) exp(-2K_\infty(m)/n_0)`, `K_\infty=K_0+rK_1=K_0+K_1+K_1u_0/m`, gives (i) boundary `m^*=1-a,u=2` iff `a<1` and `K_1<=K_1^{*,\mathrm{sharp}}=n_0(1-a)^2/[4(1+a)]`; (ii) interior root `m^*=(c'+sqrt(c'^2+4c'u_0))/2`, `c'=2K_1u_0/n_0`, else. For the old Lean closure `K(m)=K_0+2K_1+4uK_1/m`, the same computation (with `4` in place of `2` in `c`) gives `K_1^{*,\mathrm{lean}}=n_0(1-a)^2/[16(1+a)]`. Both thresholds are exact identities for their respective `C_B`; `/16` is not a universal constant and `/4` does not contradict Lean `SDPIGram` (same `C_B^{lean}`).

---

## 3. Theorem 2 - exact finite-`n` optimizer for the sharp closure (`PROVED`)

Fix `u_0>0`, `K_0,K_1>=0` with `n_0>K_1` (if `n_0<=K_1`, start at `j_start=min{j:2^j n_0>K_1}` and absorb finitely many earlier factors in `Gamma_pre`). Put `n_j=2^j n_0`, `c_j=u_0K_1/n_j=C2^{-j}`, `A_inf=prod_{j>=0}(1+K_0/n_j)/(1-K_1/n_j)`.

**Theorem 2 (`PROVED`; numerical values `NUMERICAL`).** For `m>0`,
\[
\Gamma_\infty(m)=\prod_{j\ge0} C_B^*(n_j;m)=A_\infty\prod_{j\ge0}\Bigl(1+\frac{c_j}{m}\Bigr),
\qquad
\varpi_\infty(m)=\min\!\Bigl(\frac12,\frac{1}{u_0+m}\Bigr)\frac{1}{\Gamma_\infty(m)}.
\]
Both products converge. Define `T(m)=sum_{j>=0} c_j/(m+c_j)`.
1. `T` is strictly decreasing from `infinity` to `0`; `m/(u_0+m)` is strictly increasing from `0` to `1`. Hence there is a unique interior critical point `m_int` solving `T(m)=m/(u_0+m)`.
2. If `a<1` and `T(1-a)<=(1-a)/2`, the global maximizer over `u=u_0+m>=max(2,u_0)` is the boundary `m^*=1-a` (`u=2`); otherwise it is `m^*=m_int` (and for `a>=1` always interior). At `K_1=0` the limit is `m^*=0^+` boundary with `varpi=e^{-2K_0/n_0}/u_0` (`a>=1`).
3. At `a=0`, the exact boundary/interior switch is the unique `K_1^{**}=K_1^{**}(n_0)` solving `sum_{j>=0} K_1/(n_0 2^j+K_1)=1/2`, and `K_1^{**}>n_0/4`. For general `a<1`, solve `sum_{j>=0} u_0K_1/[(1-a)n_0 2^j+u_0K_1]=(1-a)/2`.
4. For depth `k`, `Gamma_k(m)=prod_{j=0}^{k-1}C_B^*(n_j;m)<=Gamma_inf(m)`; using `m^*` from (2) is a valid Cor. 102 consumer.

*Proof.* Convergence: `c_j=C2^{-j}` and `K_1/n_j→0`, so `sum K_1/n_j<infinity`, `sum log(1+c_j/m)<infinity`. For `u>=2`, `d/dm log varpi=-1/(u_0+m)+(1/m)T(m)=(1/m)[T(m)-m/(u_0+m)]`. Strict monotonicity of `T` (each summand `c/(m+c)` is decreasing) and of `m/(u_0+m)` gives exactly one zero and a sign change `+` to `-`, hence a unique global maximum. On `u<2` (`a<1`, `m<1-a`), `min=1/2` and `Gamma_inf` decreases in `m` (each factor decreases), so `varpi` increases up to `m=1-a`; boundary optimality is the derivative sign `T(1-a)<=(1-a)/2`. ∎

**Checks C exact values (output `checks.log`).** (`m_lead` is report's leading closed form; `obj@lead` evaluates the exact product at `m_lead`.)

| `K_0` | `K_1` | `n_0` | `a` | `m_lead` | `m^*` exact | `obj(m_lead)` | `obj(m^*)` | `G(m^*)` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1/4 | 2 | 0 | 1.000000 | 1.000000 (bdy) | 0.30281052 | 0.30281052 | 1.651198 |
| 0 | 1/2 | 2 | 0 | 1.000000 | 1.000000 (bdy) | 0.18168631 | 0.18168631 | 2.751996 |
| 0 | 1 | 2 | 0 | 1.618034 | 1.400063625 | 0.06277909 | **0.063245732** | 6.587885 |
| 1 | 1 | 2 | 0 | 1.618034 | 1.400063625 | 0.02633096 | **0.026526679** | 15.707040 |
| 0 | 1 | 4 | 0 | 1.000000 | 1.000000 (bdy) | 0.18168631 | 0.18168631 | 2.751996 |
| 0 | 2 | 4 | 0 | 1.618034 | 1.400063625 | 0.06277909 | **0.063245732** | 6.587885 |
| 0 | 1/2 | 2 | 1/2 | 1.500000 | 1.346858808 | 0.12112421 | **0.121577509** | 2.889221 |

Boundary thresholds (checks C): `K_1^{**}(2,0)=0.594173795` (leading `0.5`), `K_1^{**}(4,0)=1.188347589` (leading `1`), `K_1^{**}(2,1/2)=0.0907096559` (leading `1/12=0.0833333`), `K_1^{**}(4,1/2)=0.181419312` (leading `1/6`). The exact threshold exceeds the leading threshold because `K_1/(n_j+K_1)<K_1/n_j`; report's robust closure happens to give exact `K_1=n_0/4` at `a=0` (its `c_j/(1+c_j)=K_1/n_j`), while the sharp closure gives the larger `0.59417`.

---

## 4. Certified rational lower bounds (`PROVED` exact certificates)

For rational `m>0` and any `J>=1` with `x_J=K_1/(n_0 2^J)<1`, define
`P_J(m)=prod_{j=0}^{J-1}(1+K_0/n_j)/(1-K_1/n_j)\,(1+c_j/m) in Q`, and
\[
T_{\rm tail}(J)=\frac{2}{2^J n_0}\Bigl[K_0+\frac{K_1}{1-x_J}+\frac{u_0K_1}{m}\Bigr]\in\mathbb Q_{>0}.
\]
Using `log(1+K_0/n_j)<=K_0/n_j`, `-log(1-K_1/n_j)<= (K_1/n_j)/(1-x_J)`, `log(1+c_j/m)<=c_j/m`, and summing geometric tails gives `Gamma_inf(m)<=P_J(m) exp(T_tail)`. If `T_tail<1`, then `exp(T_tail)<=1/(1-T_tail)`, so
\[
\boxed{\ \varpi_\infty(m)\ \ge\ \min\!\Bigl(\frac12,\frac{1}{u_0+m}\Bigr)\frac{1-T_{\rm tail}}{P_J}\ =:\ L_{J}(m)\in\mathbb Q_{>0}.\ }
\]
`checks.py` D computes `P_J` and `T_tail` in exact `Fraction` arithmetic (`J=40`, `T_tail<=2.5e-12`) and asserts the bounds:

| case | certified `varpi` lower | report cited lower | `m_*^{Cor102}` (`ell=n_0`) | `m_*^{imp}` |
|---|---:|---:|---:|---:|
| `K_1=1/4,n_0=2,a=0,m=1` | `0.302810520006` | `0.2790` | `5.2456e-4` | `1.2807e-3` |
| `K_1=1/2,n_0=2,a=0,m=1` | `0.181686312004` | `0.1318` | `3.1473e-4` | `7.6839e-4` |
| `K_1=1/8,n_0=2,a=0,m=1` | `0.389327811437` | - | `6.7443e-4` | `1.6466e-3` |
| `K_1=1,n_0=2,a=0,m=7/5` | `0.063245731824` | `0.02575` | `1.0956e-4` | `2.6748e-4` |
| `K_0=1,K_1=1,n_0=2,a=0,m=7/5` | `0.026526679275` | `0.009475` | `4.5952e-5` | `1.1219e-4` |
| `K_1=1,n_0=4,a=0,m=1` | `0.181686312004` | `0.1318` | `1.5737e-4` | `3.8420e-4` |
| `K_1=2,n_0=4,a=0,m=7/5` | `0.063245731824` | `0.02575` | `1.0956e-4` | `2.6748e-4` |
| `K_1=1/2,n_0=2,a=1/2,m=27/20` | `0.121577293619` | `0.08787` | `2.1061e-4` | `5.1418e-4` |

These are rigorous rational lower bounds (not floating-point claims); decimals are displays of exact `Fraction` endpoints. They strictly dominate report's `(4.6)`-based certified column (up to `2.46x` at `K_1=1,n_0=2`). Note report's `G` column is the exact product at `m_lead`, while the true finite-`n` optimizer at `K_1=1,n_0=2` has `G(m^*)=6.587885` and objective `0.0632457` vs `0.0627791` at `m_lead` (gain `0.74%`; leading-exponent `0.0757393` is not an achievable finite-product value).

---

## 5. Tower summability and full Cor. 102 propagation

### 5.1 Summability (`PROVED`)

With `C_{B,j}>=1`, `Gamma_k=prod_{j=1}^k C_{B,j}`: dyadic `n_j=2^j n_0`, `C_{B,j}<=1+K n_{j-1}^{-p}` gives `log Gamma_k<=K n_0^{-p}/(1-2^{-p})` for every `p>0`; polynomial `n_j=n_0(j+1)^q` gives `sum j^{-pq}`, finite iff `pq>1` (critical `pq=1` grows as `k^{K/n_0^p}`; below critical exponential/power), exact comparison-series frontier (report/183; rechecked identities in checks B/D context). For the sharp closure `C_B^*=1+O(1/n)` so polynomial towers require `q>1` (dyadic always summable). General leading optimizer for any tower with `sigma=n_0 sum_{j>=0}1/n_j<infinity`: `K_1^{*,\mathrm{sharp}}=n_0(1-a)^2/[2 sigma(1+a)]`, interior `c_sigma=sigma K_1u_0/n_0`; dyadic `sigma=2` recovers `/4(1+a)`, polynomial `q` uses `sigma=zeta(q)` (abstract/conditional; literal Cor. 102 is dyadic).

### 5.2 Cor. 102 consumer theorem (`PROVED-CONDITIONAL` on quoted Cor. 102 + named inputs)

Let `n_j=2^j n_0`, `ell=n_0a_0`. Suppose for every `j>=1` the split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})` holds with `C_{A,j}<=u^*=u_0+m^*` and `prod_{i=j}^k C_{B,i}<=Gamma<=Gamma_inf(m^*)` (sufficient: `C_{B,j}<=C_B^*(n_{j-1};m^*)` at every level, with `n_{j-1}>K_1`), and suppose `(H1) BP(n_0,varpi_0)` holds. Then Cor. 102 (`QUOTE` v7 Thm 101/Cor. 102 as audited in `CUBE_AUDIT`/`CORE_REDERIVATION`) gives
\[
BP(n_k,\varpi),\qquad \varpi=\min\!\Bigl(\frac12,\frac1{u^*}\Bigr)\frac1{\Gamma}\ge \varpi_\infty(m^*),
\]
and, with the separate diagonal-limit/nontriviality and uniform regularity inputs, every continuum limit has spectral gap at least
\[
m_*^{\rm Cor102}=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*^{\rm Cor102}.
\]
Using the certified lower bounds above gives exact sufficient constants; e.g. `K_1=1,n_0=2,K_0=0,a=0` (`ell=2`) yields `m_*^{Cor102}>=1.0956e-4` and `m_*^{imp}>=2.6748e-4` (strictly conditional). Target audit (`checks.py` E, exact Decimal): literal Cor. 102 has ideal maximum `8/(625e^2 ell)`, below Smith `log(3425/3416)/ell=0.0026311958/ell` by `1.519x`; matching Smith under literal Cor. 102 needs `varpi=0.759455>1/2`, impossible for `Gamma>=1`. Improved `m_*^{imp}` has ideal max `1/(32e^2 ell)` (`1.607x` above Smith) and needs `varpi>=0.311073`, feasible in principle for very small `(K_0,K_1)` (e.g. `K_1=0,n_0=2` gives `0.5`) but not at `K_1=1,n_0=2` (`varpi<=0.06325`).

### 5.3 Hypotheses left `OPEN` for actual Wilson

At every tower rung on actual 4D SU(2) Wilson and all intermediate non-Wilson laws `mu^{(j)}_{k,L}`:
- `(M1)` all-`f`, level-uniform `beta_0<=1+K_0/n`;
- `(M2)` all-`f`, level-uniform `kappa<=K_1/n` (or `K_1/n^2` for the direct-M2 branch);
- `(M3)` uniform `alpha<=1+a` (top Wilson strong-coupling step gives only `+O(beta_W)`; weak-coupling/intermediate open);
- `(M4)` uniformity in level, torus, tuning `beta_k->infinity`, cutoff (intermediate laws non-Wilson; no bounds);
- plus `(H1)` all-tori/Cor.166 diagonal hypothesis and separate diagonal-limit/regularity.

No external result (report/340 survey) supplies these. Strong-coupling fixed-spacing area-law Lean bounds (`bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; `4n|beta_W|<1`) give `C_A,C_B=1+O(beta_W)` per step (non-summable `(1+c beta_W)^k`) and no `(M1)/(M2)` `1/n` decay; trial single-plaquette/dense-cover terms are lower/compatibility quantities, not operator upper bounds.

---

## 6. Red-team audit and errata

| ID | Target | Finding | Label |
|---|---|---|---|
| A1 | report `PUBLIC_ROUTE_MAP.md` line 119, `REPORT.md` line 112 | “Canonical `K_1^*=/16`, not `/4`” / “treat `/4` as superseded” conflates old `C_B^{lean}` with sharp `C_B^*`. `/16` exact for Lean closure; `/4` exact for sharp closure; `C_B^*<=C_B^{lean}`, Lean theorem intact. Patch both docs. | `ERRATUM` / reconciliation |
| A2 | report §0(4)/§3 | “Exact optimized margin” optimizes leading exponent `Phi(m)`, not finite-`n` product; table `m_opt` is `m_lead`, finite products evaluated there; exact finite-`n` maximizer is Theorem 2 (`m^*=1.4000636` vs `m_lead=1.618034` at `K_1=1,n_0=2`). Keep leading formulas labelled asymptotic. | `ERRATUM` (clarification) |
| A3 | report §2 eq. (2.1) | Writes `beta=beta_0/(1-kappa)` as “exact Schur identity”; general blocks only `beta<=beta_0/(1-kappa)` (equality scalar). Proof needs only `<=`; no result change. | minor `ERRATUM` |
| A4 | report finite-`n` table certified `varpi` | Valid `(4.6)`-based lower bounds are loose; exact rational `P_J,T_tail` certificate gives up to `2.46x` sharper exact lower bounds (§4). | `PROVED` improvement |
| A5 | report robust `B` vs sharp `C_B^*` | Same first-order `K_inf=K_0+rK_1` but `B-C_B^*=(1+K_0/n)u_0K_1^2/[mn^2(1-K_1/n)^2]>=0`; report sharper for general blocks, not only 2x2. | `PROVED` comparison |
| A6 | report boundary threshold `K_1^*` | Leading `/4` threshold cannot be applied at finite `n`; exact finite threshold is `K_1^{**}` solving the displayed series equation (`0.59417` vs `0.5` at `n_0=2`), so boundary regime extends beyond leading threshold. | `PROVED` correction |
| A7 | earlier working reports closure comparison | Old boundary formula `K_0+10K_1` at `a=0`, validity `n>=max(4,K_0+2K_1)`, Lean `/16`, remain correct for old closure; sharp closure needs only `n>K_1` and has no `beta<=2` condition. | `PROVED` |
| A8 | report route-map stale coherence line `C=2` | Outside C12 but flagged: report README/report/360 adjudicate product-Gaussian `C=1`; do not export route-map lines 13/57/94 with stale `C=2`. | `ERRATUM` |

Proof audit of Lemma 1: block inversion, Woodbury identity, ordering `(kappa I-M)(I-M)^{-1}>=0`, and `||S^{-1/2}B_c^{1/2}||^2=beta` all hold for arbitrary positive Hilbert blocks; no gap found. Scalar attainment family checks exact in `Fraction` (5 parameter sets × 3 margins). No hidden circularity: Cor. 102 is one-way sufficient; `m_*` are constants of a conditional chain.

---

## 7. Top three concrete attacks

1. **P1 - close or refute level-uniform `(M1)/(M2)` on actual Wilson/intermediate laws.** Target: prove `beta_0<=1+K_0/n`, `kappa<=K_1/n` (or `K_1/n^2`) uniformly on every rung, or produce a Wilson/realistic-family counterexample. Use the scalar attainment family as the sharp bench: any proposed numerical `(K_0,K_1)` plugs into `C_B^*`; a value above the certified budget table loses exponentially. Test first with exact rational local-Gaussian/2D Z2/gauge-compressed blocks; actual Wilson all-`f` remains the decisive gap.
2. **P2 - reconcile Lean `/16` and sharp `/4` in public/Lean artifacts.** Formalize Theorem 1/2 sharp closure (`C_B^*`, attainment family, exact boundary threshold) alongside `SDPIGram` old closure, with renamed constants `K_1^{*,\mathrm{lean}}` vs `K_1^{*,\mathrm{sharp}}`; update report route-map lines A1/A8. This removes a false conflict without changing any kernel-checked statement.
3. **P3 - improve beyond the scalar frontier or generalize Cor. 102.** Since `C_B^*` is exact from `(alpha,beta_0,kappa)`, any further gain needs extra structure (e.g. a quantitative lower bound on `beta_0` slack, a relation between `beta_0-1` and `kappa`, or gauge-invariant support restrictions) and must be tested against the rational attainment family. In parallel, prove generalized Cor. 102 for polynomial towers (`sigma=zeta(q)`) and exact finite-`k` products; if literal dyadic Cor. 102 is the only consumer, record the Smith-target constant deficit (`0.759455>1/2`) as a fixed consumer limitation.

---

## 8. Reproducibility, credits, labels

- `checks.py` → `checks.log`: `SUMMARY: PASS=162 FAIL=0`; sections A exact rational attainment/ordering, B threshold/continuity identities, C exact finite-`n` optimizer numerics, D exact `P_J/T_tail` rational lower bounds, E Cor. 102 constants/targets. Run: `python3 the working archive`.
- Internal inputs (read-only, treated as data): `research/SDPI_GRAM_CLOSE.md`; report (sharp closure/optimizer; finite table), report (independent robust closure), report/340 (old closure/errata/seat), report (Lean `/16`), report/376 (coherence/route-map errata), report (route-map conflict), report/340 external survey snapshots, `external_research/HANDOFF.md`; report/306 lineage.
- External credit: `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law, comparator only); an external public claim October 2026 Yang-Mills package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence-only); Alpöge-Sussman (cite only, unlicensed); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); no external files copied.

**Labels.** Lemma 1, Theorem 1 (closure, attainment, ordering, threshold identities), Theorem 2 (exact finite-`n` optimizer characterization), rational certificate bound, and summability algebra: `PROVED`. Cor. 102 consumer and all numerical gap/varpi consequences for actual Wilson: `PROVED-CONDITIONAL` on `(M1)-(M4)+(H1)` and quoted Cor. 102/Def.44 regularity. Algorithmic exact optimizer/table displays: `NUMERICAL` backed by `PROVED` algebra and exact rational certificates. Conflation “`/16` not `/4`” and finite-`n` “optimizer” wording: `ERRATUM`. Actual 4D SU(2) Wilson estimates, `(M1)-(M4)`, `(H1)` all-tori, `(H2)_diag`, and the Clay mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
