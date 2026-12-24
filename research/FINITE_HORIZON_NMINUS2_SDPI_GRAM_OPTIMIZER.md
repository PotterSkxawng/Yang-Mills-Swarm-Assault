# Finite-horizon n^{-2} SDPI Gram optimizer, exact thresholds, and Wilson-side trial-budget arithmetic

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: finite-horizon `p=2` (`n^{-2}`) Gram optimizer `Phi_k^{[2]}(m)`: strict monotonicity/unimodality via `q_k^{[2]}(m)`, unique interior root and boundary criterion, exact finite-level threshold `K_1^{(k),2}(n_0,a)`, closed forms `K_1^{(1),2}=n_0^2((1-a)/(1+a))^2` and `K_1^{(2),2}` at `(a,n_0)=(0,2)` and `(1/2,2)`, strict descent `K_1^{(1),2}>K_1^{(2),2}>\cdots\downarrow K_1^{**}` to the exact infinite threshold, exact `n_0^2` scaling, exact benchmark recursion at `(K_0,K_1,n_0,a)=(0,1,2,0)` with boundary `m^*=1` at every finite horizon. `NUMERICAL` with exact rational brackets: threshold brackets `k=1..10` (`a=0`) and `k=2..8` (`a=1/2`), interior optimizer/objective brackets at `K_1=5/2` and `K_1=9/4`, exact rational benchmark values `Phi_k`, gap constants at `k=1`. `PROVED` conditional arithmetic: wall-clock-free necessary trial-budget `B_{K_1}(n,\beta)` from quoted Wilson trial lower bounds and `(M1)-(M3)` at `a=K_0=0`; labelled trial/necessary only, not Wilson upper bounds. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' side conditions, mass gap. |
| Scope | Exact Hilbert-space/scalar-block algebra under displayed hypotheses, exact rational/interval certificates, and conditional Cor. 102 consumer constants. The `p=2` branch concerns the hypothesis class `kappa<=K_1/n^2`; no actual Wilson measure, all-`f` operator bound, continuum limit, or mass-gap theorem is proved. |
| Constants | `K_1^{(1),2}=n_0^2 ((1-a)/(1+a))^2` (`4` at `a=0,n_0=2`; `4/9` at `a=1/2,n_0=2`); `K_1^{(2),2}(2,0)=(-10+2 sqrt(73))/3=2.3626691635...`; `K_1^{(2),2}(2,1/2)=(-30+2 sqrt(337))/21=0.3197675953...`; `K_1^{(10),2}(2,0) in (2.083452,2.083453)`; `K_1^{**} in (2.083448,2.083449)`; benchmark exact `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, `Phi_4=1701/6682`, `Phi_{10}=0.253902596962...`, `Phi_inf in (0.253902435,0.253902436)`; `k=1` gap constants at `ell=2`: `m_*^{Cor102}=12/(3125 e^2) in (5.1968e-4,5.1969e-4)`, `m_*^{imp}=3/(320 e^2) in (1.2687e-3,1.2688e-3)`; interior `K_1=5/2`: `m_2^* in (1.033395,1.033396)`, `Phi_2^*=0.084226867829...`; `K_1=9/4`: `Phi_1=7/50`, `Phi_2=77/730`, `m_3^* in (1.028267,1.028268)`, `Phi_3^*=0.098338418673...`; Wilson trial-budget threshold `beta^4/256` crosses `K_1^{**}` between `beta=24/5` and `481/100`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=68 FAIL=0`). |
| One-line public summary | Exact finite-horizon `n^{-2}` SDPI Gram optimizer and threshold phase diagram with certified rational brackets, exact benchmark constants, and a Wilson-side necessary trial-budget table; actual Wilson inputs remain open. |
| Opening exploited | Prior finite-horizon `p=1` optimizer (`q_k(m)=1`, thresholds `K_1^{(k)}`, exact `k=1,2` values); sharp infinite `p=2` branch `C_B^{**}(n)=(1+K_0/n)(1+rK_1/(n^2-K_1))` and exact threshold `K_1^{**}=2.0834488640...`; certified scalar-block extremizer and general-block Gram frontier; hostile audits of constant brackets; the exact Wilson trial scales `R_A`, tiled-cover `c_2=(n+1)/(32n^2(n+2))`, and `delta_trial^2=7 beta_W^2/(256n^4)+beta_W^4/(256n^2)+...`. |
| Result / ledger item moved | Campaign C07 ledger item **C07-L3** moves from `OPEN` to `PROVED` algebra plus certified finite-horizon `n^{-2}` thresholds/constants (Wilson instantiation remains `OPEN`). **C07-L2** finite-level optimizer is extended from the `p=1` branch to the sharp `p=2` branch with closed forms, monotone descent, and exact rational brackets. **C07-L1** remains `OPEN` at actual Wilson with the same exact failing leaves `(M1)-(M4),(H1),A'`, now accompanied by a certified necessary trial-budget arithmetic table showing where trial lower bounds force `K_1>K_1^{**}`; no toy-to-Wilson upgrade. |

---

## 1. Verdict at a glance

1. **Finite-horizon `n^{-2}` optimizer is closed algebraically (`PROVED`).** For `n_j=2^j n_0`, `n_0^2>K_1>0`, `u_0=1+a`, `m>0`, `u=u_0+m`, `r=u/m=1+u_0/m`, the finite-level sharp closure is `C_B^{**}(n_j;m)=(1+K_0/n_j)(1+rK_1/(n_j^2-K_1))`. With `Gamma_k^{[2]}(m)=prod_{j=0}^{k-1}C_B^{**}(n_j;m)` and `Phi_k^{[2]}(m)=min(1/2,1/(u_0+m))/Gamma_k^{[2]}(m)`, the stationarity function
   `q_k^{[2]}(m)=((u_0+m)/m) sum_{j=0}^{k-1} u_0 K_1/(m n_j^2+u_0 K_1)`
   is strictly decreasing from `+infinity` to `0`; `d/dm log Phi_k^{[2]}=(q_k^{[2]}-1)/(u_0+m)` for `u>2`. For `a<1`, boundary `m_b=1-a` is optimal iff `q_k^{[2]}(m_b)<=1`; otherwise the unique root `m_k^*` of `q_k^{[2]}=1` is the global maximizer.
2. **Exact finite-horizon thresholds with closed forms (`PROVED`).** For `0<=a<1`, `K_1^{(k),2}(n_0,a)` is the unique positive root of
   `sum_{j=0}^{k-1} (1+a)K_1/((1-a)n_j^2+(1+a)K_1) = (1-a)/2`.
   Closed forms: `K_1^{(1),2}=n_0^2((1-a)/(1+a))^2`; at `a=0`, `K_1^{(2),2}(n_0,0)=n_0^2(-5+sqrt(73))/6` (at `n_0=2`: `(-10+2sqrt(73))/3=2.3626691635...`); at `a=1/2,n_0=2`: `(-30+2sqrt(337))/21=0.3197675953...`. The thresholds satisfy the exact `n_0^2` homogeneity `K_1^{(k),2}(n_0,a)=n_0^2 K_1^{(k),2}(1,a)` and strictly decrease in `k` to the exact infinite threshold `K_1^{**}` solving `sum_{j>=0} K_1/(4 n_0^2 4^j+K_1)=1/2` at `a=0` (for `n_0=2`, `2.083448<K_1^{**}<2.083449`, refining the seed bracket).
3. **Exact benchmark and phase diagram (`PROVED` + certified brackets).** At `(K_0,K_1,n_0,a)=(0,1,2,0)`, `K_1=1` lies below every finite threshold, so the boundary `m_k^*=1` is optimal at every horizon and `Phi_k^*=Phi_k(1)` is an exact rational sequence `3/10, 9/34, 567/2210, 1701/6682, ...` decreasing to `Phi_inf in (0.253902435,0.253902436)`. At `K_1=5/2` the phase switches at `k=2`: `k=1` boundary `Phi_1=3/26`, `k>=2` interior (`256m^3-225m-50=0` at `k=2`, `m_2^* in (1.033395,1.033396)`, `Phi_2^*=0.084226867829...`, decreasing to the infinite value `0.0761577...`). At `K_1=9/4`, `k=1,2` are boundary (`Phi_1=7/50`, `Phi_2=77/730`) and `k>=3` interior (`m_3^* in (1.028267,1.028268)`, `Phi_3^*=0.098338418673...`). All brackets are exact rational comparisons with explicit derivative envelopes.
4. **Certified exact `k=1` gap constants (`PROVED` arithmetic).** At benchmark `k=1,ell=2`, `Phi_1=3/10` gives `m_*^{Cor102}=12/(3125e^2) in (5.1968e-4,5.1969e-4)` and `m_*^{imp}=3/(320e^2) in (1.2687e-3,1.2688e-3)`, using exact rational `e` bounds; ratio `625/256`.
5. **Wilson-side trial-budget table (`PROVED` arithmetic consequence, conditional on quoted trial lower bounds; necessary only).** Under `(M1)` with `K_0=0` and `(M3)` with `a=0`, `alpha beta_0<=1`; together with `(M2)` `kappa<=K_1/n^2`, the scalar Gram inequality gives `K_1 >= B_{K_1}(n,beta_W):=n^2 delta_trial^2/(1+delta_trial^2)`. Here `n*c_2(n)=(n+1)/(32n(n+2))` has maximum `3/256` at `n=2`, and `B_{K_1}(n,beta_W)->beta_W^4/256` as `n->infinity`. At `beta_W=24/5`, `beta_W^4/256=1296/625=2.0736<K_1^{**}`; at `beta_W=481/100`, `beta_W^4/256>2.0909>2.0835`. Hence, conditional on the quoted trial lower bound and `(M1),(M3)` at `a=K_0=0`, any `(M2)` bound with `K_1<=K_1^{**}` cannot hold at arbitrarily large `n` once `beta_W>=481/100`; this is a necessary-budget obstruction to the boundary-optimal range only, not a refutation of the interior `(M2)` range or an actual-Wilson theorem.
6. **Actual 4D SU(2) Wilson remains `OPEN`.** No all-`f` level-uniform `(M1)-(M4)`, all-tori `(H1)`, or A' theorem is proved; the finite-horizon `n^{-2}` constants are conditional consumer constants in the scalar-frontier hypothesis class.

---

## 2. Finite-horizon `n^{-2}` optimizer

Use the sharp `n^{-2}` closure (prior sharp-closure report): assuming at level `j` (`n=n_j`, coarse side) `alpha<=u_0=1+a`, `beta_0<=1+K_0/n`, `kappa<=K_1/n^2` with `n^2>K_1`, `m>0`, `u=u_0+m`, `r=u/m`,
\[
C_B^{**}(n;m)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n^2-K_1}\Bigr).
\tag{2.1}
\]
For scalar `2x2` blocks the frontier `beta+delta^2/(u-alpha)` equals (2.1) exactly at `alpha=u_0`, `beta_0=1+K_0/n`, `kappa=K_1/n^2`; `checks.py` S1 verifies the rational extremizer and the Loewner determinant at `C_B^{**}=121/90` (level `n=2`, `K_0=1/5`, `K_1=2/5`, `m=1`, `a=0`; strictly sharper than the `p=1` closure `33/20` for the same data).

Along a dyadic tower `n_j=2^j n_0`, `j=0,...,k-1`, with `n_0^2>K_1>0`, define
\[
\Gamma_k^{[2]}(m)=\prod_{j=0}^{k-1}C_B^{**}(n_j;m)
=P_k(K_0/n_0)\,H_k^{[2]}(m;K_1),\qquad
\Phi_k^{[2]}(m)=\frac{\min(1/2,1/(u_0+m))}{\Gamma_k^{[2]}(m)},
\tag{2.2}
\]
where `P_k(x)=prod_{j<k}(1+x/2^j)` is independent of `m`. Put `x_j=K_1/n_j^2` and
\[
q_k^{[2]}(m):=\frac{u_0+m}{m}\sum_{j=0}^{k-1}\frac{u_0x_j}{m+u_0x_j}
=\frac{u_0+m}{m}\sum_{j=0}^{k-1}\frac{u_0K_1}{m n_j^2+u_0K_1}.
\tag{2.3}
\]
Each factor in `H_k^{[2]}` is `(m+u_0x_j)/(m(1-x_j))`, so its log derivative in `m` is
`1/(m+u_0x_j)-1/m = -u_0x_j/[m(m+u_0x_j)]`, and therefore
\[
\frac{d}{dm}\log\Gamma_k^{[2]}=-\frac{u_0}{m}\sum_{j<k}\frac{x_j}{m+u_0x_j},
\qquad
\frac{d}{dm}\log\Phi_k^{[2]}(m)=\frac{q_k^{[2]}(m)-1}{u_0+m}\quad (u_0+m>2).
\tag{2.4}
\]
Every summand `u_0x_j/(m+u_0x_j)` is strictly decreasing in `m>0`, and `(u_0+m)/m=1+u_0/m` is strictly decreasing and positive; hence `q_k^{[2]}` is strictly decreasing. As `m->0+`, `((u_0+m)/m)u_0x_j/(m+u_0x_j) ~ u_0/m`, so `q_k^{[2]}->+infinity`; as `m->infinity`, `q_k^{[2]}->0`. Thus there is a unique root `m_k^{root}>0` of `q_k^{[2]}=1`.

**Theorem 1 (finite-horizon `n^{-2}` optimizer; `PROVED`).**
1. `Phi_k^{[2]}` is strictly increasing on `(0,m_k^{root})` and strictly decreasing on `(m_k^{root},infinity)` in the interior branch `u_0+m>2`.
2. If `a<1` and `m<=m_b:=1-a` (so `u_0+m<=2`), then `Phi_k^{[2]}(m)=1/(2\Gamma_k^{[2]}(m))` is strictly increasing in `m` because every factor of `Gamma_k^{[2]}` is strictly decreasing. Hence:
   - if `a<1` and `q_k^{[2]}(m_b)<=1`, the unique global maximizer is the boundary `m_k^*=m_b=1-a` (`u_k^*=2`);
   - otherwise (`a>=1`, or `a<1` and `q_k^{[2]}(m_b)>1`), the unique global maximizer is `m_k^*=m_k^{root}`, `u_k^*=u_0+m_k^{root}`.
3. `m_k^*` and the boundary threshold are independent of `K_0`, and `Phi_k^{[2]}(m;K_0)=Phi_k^{[2]}(m;0)/P_k(K_0/n_0)`.

*Proof.* (1)-(2) follow from (2.4), the endpoint limits of `q_k^{[2]}`, and strict monotonicity on the `u<=2` piece; continuity at `m_b` matches the two pieces. (3) is immediate from (2.2). ∎

**Theorem 2 (finite-horizon boundary thresholds; `PROVED`).**
For `k>=1`, `0<=a<1`, `n_0^2>K_1`, the boundary is optimal iff `K_1<=K_1^{(k),2}(n_0,a)`, where `K_1^{(k),2}` is the unique positive solution of
\[
\sum_{j=0}^{k-1}\frac{(1+a)K_1}{(1-a)n_0^2 4^j+(1+a)K_1}=\frac{1-a}{2}.
\tag{2.5}
\]
Moreover:
- `K_1^{(1),2}(n_0,a)=n_0^2\bigl((1-a)/(1+a)\bigr)^2`;
- at `a=0`: `K_1^{(2),2}(n_0,0)=n_0^2(-5+\sqrt{73})/6`;
- at `a=1/2`: `K_1^{(2),2}(n_0,1/2)=n_0^2(-15+\sqrt{337})/42` (at `n_0=2`: `(-30+2\sqrt{337})/21`);
- `K_1^{(k),2}(n_0,a)=n_0^2 K_1^{(k),2}(a)` (exact scaling), and `K_1^{(k),2}` is strictly decreasing in `k` with limit `K_1^{**,2}` the unique solution of the infinite version of (2.5).

*Proof.* At `m_b=1-a`, `u_0+m_b=2`, so (2.3) gives `q_k^{[2]}(m_b)=[2/(1-a)] sum (1+a)K_1/[(1-a)n_j^2+(1+a)K_1]`; setting `q_k=1` yields (2.5). The left side is continuous and strictly increasing in `K_1` from `0` to `k>1`, so the root is unique. For `k=1`, (2.5) is `(1+a)K_1/[(1-a)n_0^2+(1+a)K_1]=(1-a)/2`, which rearranges to `K_1(1+a)^2=(1-a)^2n_0^2`. For `k=2,a=0`, put `x=K_1/n_0^2`; then `x/(1+x)+x/(4+x)=1/2`, i.e. `3x^2+5x-4=0`, giving `x=(-5+\sqrt{73})/6`. For `k=2,a=1/2,n_0=2`, putting `y=3K_1` gives `y/(4+y)+y/(16+y)=1/4`, i.e. `7y^2+60y-64=0`, so `y=(-30+2\sqrt{337})/7` and `K_1=y/3`. Replacing `n_j^2=n_0^2 4^j` shows (2.5) depends on `(n_0,K_1)` only through `K_1/n_0^2`, proving exact `n_0^2` scaling. For fixed `K_1`, the terms of (2.5)'s left side are positive and increasing in `k`, so the unique root `K_1^{(k),2}` strictly decreases; as `k->infinity` the left side increases to the convergent infinite series, so the roots decrease to its root `K_1^{**,2}`. ∎

*Admissibility edge.* The closure (2.1) needs `n_0^2>K_1`; at `k=1`, the threshold `K_1^{(1),2}=n_0^2` is the boundary of the admissible interval (the boundary regime is `K_1<n_0^2`). For `k>=2`, `K_1^{(k),2}<n_0^2`, so the threshold is attained inside the admissible range.

---

## 3. Certified exact tables

### 3.1 Finite-horizon thresholds (`a=0` and `a=1/2`, `n_0=2`)

Each bracket `(lo,hi)` below is certified by exact `Fraction` sign checks of (2.5): lhs `-` rhs `<0` at `lo` and `>0` at `hi` (`checks.py` S2.7, S2.9). The `k=1,2` values are exact algebraic numbers verified symbolically in the quadratic field (`S2.3-S2.6`).

| `k` | `K_1^{(k),2}(2,0)` | certified bracket | `K_1^{(k),2}(2,1/2)` | certified bracket |
|---:|---:|---|---:|---|
| 1 | `4` exact | - | `4/9` exact | - |
| 2 | `(-10+2sqrt73)/3 = 2.3626691635...` | `(2.362669, 2.362670)` | `(-30+2sqrt337)/21 = 0.3197675953...` | `(0.319767, 0.319768)` |
| 3 | `2.1467300286...` | `(2.146730, 2.146731)` | `0.2988857099...` | `(0.298885, 0.298886)` |
| 4 | `2.0989086572...` | `(2.098908, 2.098909)` | `0.2940877095...` | `(0.294087, 0.294088)` |
| 5 | `2.0872919292...` | `(2.087291, 2.087292)` | `0.2929123651...` | `(0.292912, 0.292913)` |
| 6 | `2.0844082724...` | `(2.084408, 2.084409)` | `0.2926200066...` | `(0.292620, 0.292621)` |
| 7 | `2.0836886314...` | `(2.083688, 2.083689)` | `0.2925470089...` | `(0.292547, 0.292548)` |
| 8 | `2.0835088005...` | `(2.083508, 2.083509)` | `0.2925287652...` | `(0.292528, 0.292529)` |
| 9 | `2.0834638478...` | `(2.083463, 2.083464)` | - | - |
| 10 | `2.0834526099...` | `(2.083452, 2.083453)` | - | - |
| `infinity` | `2.0834488639...` | `(2.083448, 2.083449)` | - | - |

Exact `Fraction` sums with geometric tails certify `K_1^{**} in (2.083448,2.083449)` (`checks.py` S2.13-S2.15), refining the earlier `(2.0834,2.0835)` bracket; exact `n_0^2` scaling gives the `n_0=4` threshold bracket `(4*2.083448,4*2.083449)` and the exact `k=1` value `16` (`S2.12,S2.17`). The finite thresholds satisfy `K_1^{(1)}>K_1^{(2)}>\cdots>K_1^{(10)}>K_1^{**}` by exact bracket comparisons (`S2.8,S2.16`).

### 3.2 Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`: boundary at every horizon

Since `1<K_1^{**}` and `K_1^{(k)}>=K_1^{**}` for every finite `k`, `q_k^{[2]}(1;1)=2 sum_{j<k}1/(4^{j+1}+1)<1`, so the boundary `m_k^*=1` is optimal at every horizon (`checks.py` S3.1). The product is exact:
`Gamma_k = prod_{i=1}^k (4^i+1)/(4^i-1)`, `Phi_k^* = (1/2) prod_{i=1}^k (4^i-1)/(4^i+1)`, with recursion `Phi_{k+1}=Phi_k(4^{k+1}-1)/(4^{k+1}+1)`.

| `k` | exact `Phi_k^*` | decimal | `m_*^{Cor102}` (`ell=2`) | `m_*^{imp}` (`ell=2`) |
|---:|---|---:|---:|---:|
| 1 | `3/10` | `0.3` | `5.1969e-4` (`12/(3125e^2)`) | `1.2688e-3` (`3/(320e^2)`) |
| 2 | `9/34` | `0.2647058824` | `4.5855e-4` | `1.1195e-3` |
| 3 | `567/2210` | `0.2565610860` | `4.4444e-4` | `1.0851e-3` |
| 4 | `1701/6682` | `0.2545645016` | `4.4098e-4` | `1.0766e-3` |
| 5 | `1740123/6849050` | `0.2540677904` | - | - |
| 6 | `109627749/431700890` | `0.2539437642` | - | - |
| 7 | `1796031411867/7073419082650` | `0.2539127671` | - | - |
| 8 | `5388094235601/21220904848690` | `0.2539050184` | - | - |
| 9 | `1412451187203152943/5562954101559840050` | `0.2539030812` | - | - |
| 10 | `1444937564508825460689/5690912900440304780594` | `0.2539025970` | - | - |
| `infinity` | `0.2539024355...` | bracket `(0.253902435,0.253902436)` | `4.3983e-4` | `1.0738e-3` |

Exact rational comparisons certify `Phi_1>Phi_2>\cdots>Phi_{10}>Phi_inf` (`checks.py` S3.7,S3.10); the infinite bracket uses the explicit tail bound `log(Gamma_inf/Gamma_k) <= (32/9) 4^{-(k+1)}` at `k=20` (`S3.9`). The `k=1` exact gap brackets use rational `e` bounds from the partial sum `sum_{j=0}^{30}1/j!` (`S3.12-S3.15`); the `Phi_2..Phi_10` decimal constants in the last two columns are numerical displays of the exact rational values (`NUMERICAL`).

### 3.3 Interior phase-switch examples

For rational brackets `[a,b]` with `q_k^{[2]}(a)>1>q_k^{[2]}(b)` (exact `Fraction` signs), the unique root `m_k^*` lies in `(a,b)`. With `mid=(a+b)/2`, exact `Phi_k(mid)`, and
\[
\varepsilon=\max\{q_k(a)-1,\;1-q_k(b)\}\cdot\frac{b-a}{2(1+a)}<\frac12,
\]
unimodality and (2.4) give the certified envelope `Phi_k(mid)(1-eps) <= Phi_k^* <= Phi_k(mid)(1+eps+eps^2)` (`checks.py` `bracket_phi_interior`). At the brackets below `eps<3e-13`, so the `Phi_k^*` brackets are of width `<1e-12`.

**`K_1=5/2`, `n_0=2,a=0,K_0=0`.** Since `K_1^{(1)}=4>5/2>K_1^{(2)}=2.362669...`, `k=1` is boundary and `k>=2` interior.

| `k` | regime | `m_k^*` bracket | `Phi_k^*` (certified) |
|---:|---|---|---:|
| 1 | boundary | `1` exact | `3/26 = 0.1153846154` exact |
| 2 | interior | `(1.033395, 1.033396)` | `0.084226867829` |
| 3 | interior | `(1.095033, 1.095034)` | `0.078070866294` |
| 4 | interior | `(1.110487, 1.110488)` | `0.076629847210` |
| 5 | interior | `(1.114353, 1.114354)` | `0.076275362601` |
| 6 | interior | `(1.115320, 1.115321)` | `0.076187096856` |
| 7 | interior | `(1.115561, 1.115562)` | `0.076165052552` |
| 8 | interior | `(1.115622, 1.115623)` | `0.076159542858` |
| `infinity` | interior | `1.1156418...` | `0.0761577...` |

At `k=2`, clearing denominators gives the exact cubic `256m^3-225m-50=0` (`checks.py` S4.3), with sign bracket `P(1.033395)<0<P(1.033396)` (`S4.4`). Strict decrease `Phi_1>Phi_2>\cdots>Phi_8` and `Phi_2<Phi_1` are certified by exact comparisons between rational bracket endpoints (`S4.5-S4.8`).

**`K_1=9/4`, `n_0=2,a=0,K_0=0`.** Since `K_1^{(2)}=2.362669...>9/4>K_1^{(3)}=2.146730...`, `k=1,2` are boundary and `k>=3` interior.

| `k` | regime | `m_k^*` bracket | `Phi_k^*` (certified) |
|---:|---|---|---:|
| 1 | boundary | `1` exact | `7/50 = 0.14` exact |
| 2 | boundary | `1` exact | `77/730 = 0.1054794521` exact |
| 3 | interior | `(1.028267, 1.028268)` | `0.098338418673` |
| 4 | interior | `(1.042341, 1.042342)` | `0.096653586248` |
| 5 | interior | `(1.045861, 1.045862)` | `0.096238682565` |
| 6 | interior | `(1.046742, 1.046743)` | `0.096135345298` |
| 7 | interior | `(1.046962, 1.046963)` | `0.096109535189` |
| 8 | interior | `(1.047017, 1.047018)` | `0.096103084172` |

The sharp drop from `Phi_2=77/730=0.10548` to `Phi_3=0.09834` is the finite-horizon boundary/interior phase switch; within the interior branch `Phi_k` continues strictly decreasing (`checks.py` S4.9-S4.13).

### 3.4 Finite-horizon `n^{-2}` consumer constants

Under the same hypotheses as the conditional Cor. 102 chain but with `kappa_j<=K_1/n_{j-1}^2`, `C_B=C_B^{**}(n_{j-1};m_k^*)`, and `ell=n_0 a_0`, the finite-horizon consumer rate is `Phi_k^*` and the gap constants are
\[
m_*^{Cor102}=\frac{16\Phi_k^*}{625e^2\ell},\qquad
m_*^{imp}=\frac{\Phi_k^*}{16e^2\ell}=\frac{625}{256}m_*^{Cor102}.
\tag{3.1}
\]
At the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `a_0=1`, `ell=2`, `k=1`: `Phi_1=3/10` gives the exact values and certified brackets in row `k=1` of §3.2. The finite-horizon rate exceeds the infinite-optimizer limit `0.2539024355...` for every finite `k` (at `k=1` by `1.1815x`; at `k=2` by `1.04256x`), while the infinite `p=2` threshold `K_1^{**}=2.08345` is enlarged to `2.36267` at `k=2` and `4` at `k=1`. These are constants of the scalar-frontier conditional class, not Wilson estimates.

---

## 4. Wilson-side trial-budget arithmetic (C07-L1 scope; necessary only)

The actual-Wilson inputs remain `OPEN`; this section records exact rational arithmetic consequences of the quoted trial lower bounds and the closure hypotheses, with all caveats retained.

1. **Tiled-cover coefficient (`PROVED` arithmetic).** With `c_2(n)=(n+1)/(32n^2(n+2))`, exact checks give `c_2(2)=3/512`, `c_2(3)=1/360`, `c_2(4)=5/3072`; `n c_2(n)=(n+1)/(32n(n+2))` is maximized at `n=2` with value `3/256` and decreases to `0` (`checks.py` S5.1-S5.3). This agrees with the audited correction `7/512 -> 3/512` at `n=2`.
2. **Necessary `K_1` budget (`PROVED` implication, conditional on quoted trial bound).** The quoted trial lower bound is `delta^2 >= delta_trial^2(n,beta_W):=7 beta_W^2/(256n^4)+beta_W^4/(256n^2)+...` modulo the stated `1+O(1/n)` prefactor. Under `(M1)` with `K_0=0` (`beta_0<=1`) and `(M3)` with `a=0` (`alpha<=1`), one has `alpha beta_0<=1`; together with `kappa<=K_1/n^2` and the scalar frontier `delta^2<=alpha beta_0 kappa/(1-kappa)<=K_1/(n^2-K_1)`, this yields
   \[
   \delta_{\rm trial}^2\le\frac{K_1}{n^2-K_1}
   \iff K_1\ge B_{K_1}(n,\beta_W):=\frac{n^2\delta_{\rm trial}^2}{1+\delta_{\rm trial}^2}
   \xrightarrow[n\to\infty]{}\frac{\beta_W^4}{256}.
   \tag{4.1}
   \]
   `checks.py` S5.5 verifies the algebra and S5.4/S5.8-S5.12 the exact rational values below.
3. **Table of `B_{K_1}(n,beta_W)` (exact rationals, decimals shown; necessary lower bounds only).**

| `beta_W` | `n=2` | `n=4` | `n=8` | `n=64` | `n=1000` | limit `beta_W^4/256` |
|---:|---:|---:|---:|---:|---:|---:|
| `1/10` | `6.875e-5` | `1.748e-5` | `4.663e-6` | `4.574e-7` | `3.909e-7` | `3.906e-7` |
| `1/4` | `4.425e-4` | `1.221e-4` | `4.196e-5` | `1.568e-5` | `1.526e-5` | `1.526e-5` |
| `1/2` | `1.952e-3` | `6.714e-4` | `3.510e-4` | `2.458e-4` | `2.441e-4` | `2.441e-4` |
| `24/5 = 4.8` | `1.4322` | `1.8665` | `2.0178` | `2.0727` | `2.0736` | `1296/625 = 2.0736` |
| `481/100 = 4.81` | `1.4396` | `1.8801` | `2.0341` | `2.0900` | `2.0909` | `>2.0909` |

4. **Where trial budgets cross the sharp thresholds.** At `beta_W=24/5`, the asymptotic necessary budget `1296/625=2.0736<2.0834<K_1^{**}` lies below the infinite boundary-optimal threshold; at `beta_W=481/100`, `beta_W^4/256>2.0909>2.0835>K_1^{**}` and all listed finite-`n` values remain `<K_1^{(1),2}=4` (`checks.py` S5.6-S5.10). Consequently, conditional on the quoted trial bound and `(M1),(M3)` with `a=K_0=0`, any level-uniform `(M2)` constant `K_1<=K_1^{**}` is impossible at sufficiently large `n` once `beta_W>=481/100` (for the tuning window `beta_k<=k+2`, this is reached for `k>=3`). This obstructs only the boundary-optimal `K_1<=K_1^{**}` range; the interior branch `K_1>K_1^{**}` and the actual all-`f` upper bounds for `(M1),(M2)` remain `OPEN`.

---

## 5. Ledger adjudication (Campaign C07)

| Ledger item | Status after this report | Reason / exact open leaf |
|---|---|---|
| C07-L1: actual-Wilson all-`f` level-uniform Gram inequality and `(M1)-(M4)` | `OPEN` (actual Wilson); algebra unchanged | Actual all-`f` `(M1) beta_0<=1+K_0/n`, `(M2) kappa<=K_1/n` or `K_1/n^2`, `(M3)` fixed margin, `(M4)` intermediate-law uniformity remain unproved. New certified necessary trial-budget table §4: under `(M1),(M3)` at `a=K_0=0`, the quoted trial lower bound forces `K_1>=beta_W^4/256` asymptotically and excludes `K_1<=K_1^{**}` for `beta_W>=481/100`. Not a Wilson theorem. |
| C07-L2: cross-leakage and optimized `(K_0,K_1)`; finite-`n` exact product optimizer and Wilson instantiation | `PROVED` algebra extended to `p=2` finite horizon; Wilson `OPEN` | Finite-horizon optimizer Theorem 1, thresholds Theorem 2, exact tables §3; `K_0` factorization exact; Wilson instantiation still needs `(M1)-(M4),(H1),A'`. |
| C07-L3: `n^{-2}` branch, fixed margin `(M3)`, boundary thresholds with exact constants | `PROVED` algebra + certified finite-horizon thresholds/constants; Wilson `OPEN` | New `K_1^{(k),2}` closed forms and certified brackets, exact `n_0^2` scaling, monotone descent to `K_1^{**} in (2.083448,2.083449)`, benchmark exact rational `Phi_k` and gap constants; actual Wilson all-`f` `kappa<=K_1/n^2` remains `OPEN`. |
| C07-L4/C07-L5/C07-L6/C07-L7/C07-L8 | unchanged (`L4 PROVED-CONDITIONAL`; `L7` testbeds; others `OPEN`) | No new claim on the DAG, all-tori `(H1)`, intermediate-law SDPI, testbeds, or consumer bridges beyond the finite-horizon constants above. |

---

## 6. Reproducibility, files, and credit

- `checks.py` - pure Python 3 standard library (`fractions` only), deterministic, reads no files, writes only stdout. Run `python3 checks.py`; `checks.log` records **`SUMMARY PASS=68 FAIL=0`**. Sections: S1 exact `p=2` scalar-block equality and Loewner determinant; S2 finite-horizon thresholds closed forms, quadratic-field identities, exact bracket signs, monotone descent, scale identity, tail-bounded `K_1^{**}` bracket, `q_k` monotonicity samples; S3 benchmark exact rational recursion, strict decrease, infinite-product bracket, rational `e` bounds and `k=1` gap brackets; S4 interior `K_1=5/2` cubic, certified optimizer/objective brackets for `K_1=5/2` and `9/4`, phase-switch ordering; S5 tiled-cover arithmetic, trial-budget implication, exact budget table checks and threshold crossings.
- `REPORT.md` - this report.
- `checks.log` - captured output of `checks.py`.
- Credit (internal prior algebra quoted through the campaign ledger; no files copied): sharp SDPI block algebra and scalar extremizer, exact general-block Gram frontier, infinite `p=2` closure/threshold/benchmark, finite-horizon `p=1` optimizer and thresholds, certified bracket/audit reports, and the quoted Wilson trial scales. External context as in prior reports (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; Yi Yu Zenodo 25530047 cite-only). No external code or unlicensed material was copied.

## 7. Label ledger

- `PROVED`: finite-horizon `p=2` optimizer Theorem 1 and boundary-threshold Theorem 2, closed forms `k=1,2`, exact `n_0^2` scaling, monotone convergence, exact benchmark recursion and gap-constant algebra, all exact rational identity/bracket/strict-comparison certificates in `checks.log`; trial-budget implication (4.1) and tiled-cover arithmetic.
- `NUMERICAL`: decimal displays of bracketed thresholds, optimizer values, `Phi_k^*`, and gap constants; every displayed decimal is tied to an exact rational bracket in `checks.py`.
- `PROVED-CONDITIONAL`: finite-horizon Cor. 102 consumer rate `Phi_k^*` and gap constants (3.1) under the named `(M1)-(M4)/(H1)/A'` inputs.
- `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)` all-`f` upper bounds, `(H1)` all tori, A' diagonal-limit/nontriviality/regularity, `(H2)_diag`, mass gap and continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
