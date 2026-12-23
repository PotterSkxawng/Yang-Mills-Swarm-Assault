# report REPORT - R9 optimized Gram margin and tower summability

**Slot:** report (Opening 20, B1 Breach-Direct) · **Date:** 2026-12-23
**Scope:** conditional Gram/block-averaging closure and exact arithmetic; no actual 4D SU(2) Wilson estimate is proved. Labels: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `OPEN`, `QUOTE`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **Sharp cross/leakage inequality (`PROVED`, new operator lemma).** For every positive Hilbert-space block operator `T=[[A,C],[C*,D]]`, with `S=A-CD^{-1}C*`, `T_A` the vertical projection, `T_B>=0` supported on the coarse block, and
   \[
   \alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
   \beta=\|T^{-1/2}T_BT^{-1/2}\|,\quad
   \kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,\quad
   \delta^2=\|T_AT^{-1}T_B^{1/2}\|^2,
   \]
   one has
   \[
   \boxed{\ \delta^2\le \alpha\beta\kappa\ } \qquad\text{(not only }\delta^2\le \tfrac{\alpha\beta\kappa}{1-\kappa}\text{).}
   \]
   The `1/(1-\kappa)` loss in report `SDPI_GRAM_CLOSE` Lemma 2 is an artifact of its `D^{-1}\le\alpha I` estimate and is removable for arbitrary blocks (not just scalar 2x2 blocks). Equality is attained on scalar 2x2 blocks (the report extremizer).

2. **Sharp conditional Gram closure (`PROVED`).** Under `alpha<=u-m` (`m>0`), `beta_0<=1+K_0/n`, `kappa<=K_1/n`, and only `n>K_1` (no `K_0+2K_1<=n` needed for this form), the Gram inequality `S(n',n;u,C_B)` holds with
   \[
   C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\qquad r:=\frac{u}{m}>1.
   \]
   Exactly `n(C_B^*(n)-1)=K_\infty + r(K_0+K_1)K_1/(n-K_1)` with `K_\infty:=K_0+rK_1`. This extends report's scalar `C_B^*` to general Hilbert blocks and is strictly sharper than the Lean/old constant `1+(K_0+2K_1+4uK_1/m)/n`.

3. **Exact optimized margin (`PROVED` algebra).** With `u=1+a+m`, `u_0=1+a`, `r=u/m=1+u_0/m`, optimizing the leading exponent `min(1/2,1/u) exp(-2K_\infty/n_0)` gives
   \[
   \boxed{\ K_1^*=\frac{n_0(1-a)^2}{4(1+a)}\quad(0\le a<1)\ }
   \]
   (4x the report value `n_0(1-a)^2/[16(1+a)]`; no boundary regime for `a>=1`). If `K_1<=K_1^*`: `m_opt=1-a`, `u=2`, `K_\infty=K_0+2K_1/(1-a)`, `varpi_max=1/2 exp[-(2/n_0)(K_0+2K_1/(1-a))]`. Otherwise (or `a>=1`), with `c'=2K_1(1+a)/n_0`,
   \[
   m^*=\frac{c'+\sqrt{c'^2+4c'(1+a)}}{2},\quad u^*=1+a+m^*,\quad
   \frac{2K_\infty}{n_0}=\frac{2K_0}{n_0}+\frac{m^*}{1+a},\quad
   \varpi_{\max}=\frac1{u^*}e^{-2K_0/n_0-m^*/(1+a)}.
   \]
   Examples (`n_0=2,a=0,K_0=0`): `K_1^*=1/2` with exact `varpi_max=e^{-1}/2=0.1839397`; at `K_1=1`, `m^*=\varphi=(1+\sqrt5)/2`, `u^*=\varphi^2`, `K_\infty=\varphi`, `varpi_max=e^{-\varphi}/\varphi^2=0.0757393` (407.8x larger than the corrected report value `1.8574e-4`).

4. **Tower summability and Cor. 102 (`PROVED` algebra; `PROVED-CONDITIONAL` for Wilson).** For `n_j=n_0(j+1)^q` and `C_{B,j}<=1+K n_{j-1}^{-p}`, the product is uniformly bounded iff `pq>1`; at `pq=1` it diverges as a power (`log Gamma_k ~ (K/n_0^p) log k`), at `pq<1` as a power. For dyadic towers every `p>0` is summable, `Gamma<=exp(K n_0^{-p}/(1-2^{-p}))`. For the sharp closure with `n_0>=2K_1`,
   \[
   \log\Gamma_k\le \frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}
   \]
   (rigorous; exact finite product computed numerically). Cor. 102 gives `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma`, standard gap `m_*=16varpi/(625e^2 ell)`, repaired `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0a_0`. **All actual Wilson inputs `(M1)-(M4)` remain `OPEN`.**

5. **Errata to report / report (`ERRATUM`).** report's boundary-regime display `K=K_0+2K_1+4K_1(1+a)/(1-a)` is wrong; from `K(m)=K_0+2K_1+4uK_1/m` at `u=2,m=1-a` it is `K_0+2K_1+8K_1/(1-a)` (at `a=0`: `K_0+10K_1`, not `K_0+6K_1`). The `K_1=0.125,n_0=2,K_0=0` row value is `0.5 e^{-1.25}=0.1432525`, not the displayed placeholder `1.836e-01`. The old proof statement omitted `K_0+2K_1<=n` though Lean `SDPIGram.conditional_gram_closure` has it; our sharpened closure needs only `n>K_1`. report had already flagged the two display errors.

6. **No top-tier/Clay claim.** External strong-coupling area-law theorems (e.g. bharathsrivats' Lean window `4n|beta_W|<1`) do not bound `(M1)/(M2)` at weak coupling; our exact rational certificates are algebraic/conditional only.

---

## 1. Sharp block inequality (`PROVED`)

### 1.1 Setup and identities

Let `T=[[A,C],[C*,D]]` be positive on `H_c oplus H_v`, with `A,D>0`, Schur complements
\[
S=A-CD^{-1}C^*>0,\qquad D_A=D-C^*A^{-1}C>0,
\]
and `K_A:=C^*A^{-1}C=D-D_A`. Let `T_A=P_v` and `T_B` supported on `H_c` with block `B_c>=0`. Define `alpha,beta,kappa,delta^2` as in §0 and `beta_0:=||A^{-1/2}B_cA^{-1/2}||`.

Standard block-inversion identities:
\[
S^{-1}=A^{-1}+A^{-1}CD_A^{-1}C^*A^{-1},\qquad
T^{-1}=\begin{pmatrix}S^{-1}&-S^{-1}CD^{-1}\\-D^{-1}C^*S^{-1}&D^{-1}+D^{-1}C^*S^{-1}CD^{-1}\end{pmatrix}.
\]
Consequently:
- `alpha=||(T^{-1})_{vv}||=||D_A^{-1}||=lambda_max(D_A^{-1})`;
- `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`;
- `kappa=lambda_max(M)` where `M:=D^{-1/2}K_A D^{-1/2}` (the nonzero spectra of `A^{-1/2}CD^{-1}C^*A^{-1/2}` and `D^{-1/2}C^*A^{-1}CD^{-1/2}=M` coincide); in particular `0<=M< I`;
- `delta^2=||D^{-1}C^*S^{-1}B_c^{1/2}||^2`.

### 1.2 Proof of `delta^2<=alpha*beta*kappa`

Factor
\[
D^{-1}C^*S^{-1}B_c^{1/2}=\bigl(D^{-1}C^*S^{-1/2}\bigr)\bigl(S^{-1/2}B_c^{1/2}\bigr).
\]
Thus
\[
\delta^2\le \|D^{-1}C^*S^{-1/2}\|^2\,\|S^{-1/2}B_c^{1/2}\|^2=\rho_2\,\beta,
\quad \rho_2:=\lambda_{\max}\!\bigl(D^{-1}C^*S^{-1}CD^{-1}\bigr).
\]
Using Woodbury and `K_A=D^{1/2}MD^{1/2}`, `D_A=D^{1/2}(I-M)D^{1/2}`,
\[
D^{-1}C^*S^{-1}CD^{-1}
=D^{-1}\bigl(K_A+K_AD_A^{-1}K_A\bigr)D^{-1}
=D^{-1/2}\bigl(M+M(I-M)^{-1}M\bigr)D^{-1/2}
=D^{-1/2}M(I-M)^{-1}D^{-1/2}.
\]
Since `0<=M<=kappa I` and `M` commutes with `(I-M)^{-1}>0`,
`M(I-M)^{-1}<=\kappa(I-M)^{-1}` in operator order. Sandwiching with `D^{-1/2}` gives
\[
D^{-1}C^*S^{-1}CD^{-1}\le \kappa\,D^{-1/2}(I-M)^{-1}D^{-1/2}
=\kappa\,D_A^{-1}\le \kappa\alpha\,I.
\]
Hence `rho_2<=alpha*kappa` and `delta^2<=alpha*beta*kappa`. QED.

**Sharpness.** For scalar 2x2 blocks `delta^2=alpha*beta*kappa` is an exact algebraic identity (`D*S` cancels), and report's rational extremizer
`(A,C,D,B_c)=(9/100,1/10,10/9,99/1000)` with `CA=3,m=2` gives `alpha=1, beta_0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`, and exact Gram frontier `C_B^*=77/60` attained at equality. `checks.py §A` verifies all identities exactly in `Fraction` arithmetic for 8 deterministic random rational 4x4 blocks and the extremizer.

---

## 2. Sharp conditional Gram closure (`PROVED`)

Assume at one dyadic step `n'=2n`:
\[
\alpha\le u-m\quad(m>0),\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},
\tag{2.1}
\]
with `n>K_1` (so `kappa<=K_1/n<1`). Put `r=u/m`; since `alpha>0` and `u-m>=alpha>0`, necessarily `u>m`, so `r>1`.

From Lemma 2's `beta=beta_0/(1-kappa)` (exact Schur identity) and §1:
\[
\beta=\frac{\beta_0}{1-\kappa}\le\frac{1+K_0/n}{1-\kappa},\qquad
\frac{\delta^2}{u-\alpha}\le\frac{\alpha\beta\kappa}{u-\alpha}
\le\frac{u-m}{m}\beta\kappa=(r-1)\beta\kappa.
\]
Therefore the scalar Gram frontier satisfies
\[
\beta+\frac{\delta^2}{u-\alpha}
\le\beta\bigl(1+(r-1)\kappa\bigr)
\le\frac{1+K_0/n}{1-\kappa}\bigl(1+(r-1)\kappa\bigr)
=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{r\kappa}{1-\kappa}\Bigr)
\]
and, since the last expression increases in `\kappa`,
\[
\boxed{\ C_B^*(n):=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)\ }
\tag{2.2}
\]
suffices for `S(n',n;u,C_B^*(n))`. Equivalently
\[
C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\frac{1+(r-1)K_1/n}{1-K_1/n},
\qquad
n(C_B^*(n)-1)=K_\infty+\frac{r(K_0+K_1)K_1}{n-K_1},
\quad K_\infty:=K_0+rK_1.
\tag{2.3}
\]
Thus `K_\infty` is the exact first-order constant; `C_B^*(n)` is decreasing in `n` and `n(C_B^*(n)-1) downarrow K_\infty`.

**Comparison with Lean/old constants.** `SDPIGram.conditional_gram_closure` (verified in report) uses
\[
C_B^{\rm lean}(n)=1+\frac{K_0+2K_1+4uK_1/m}{n}=1+\frac{K_0+(2+4r)K_1}{n},
\]
valid with `2K_1<=n` and `K_0+2K_1<=n`. `checks.py §B` verifies exact `C_B^*(n)<=C_B^{lean}(n)` for 200 random rational admissible parameter sets with `n>=K_0+2K_1`; the gap is `O(n^{-2})` and the first-order leakage coefficient improves from `(2+4r)K_1` to `rK_1`. report proved (2.2) for scalar `Block2`; §1 upgrades it to arbitrary Hilbert blocks.

**Sharpness.** For scalar blocks the report extremizer attains equality in (2.1) and needs `C_B=C_B^*(n)` exactly (`checks.py §A` checks `gramPSD` at `77/60` and failure below it).

---

## 3. Exact optimized margin (`PROVED` algebra)

Write `u_0=1+a` (`a>=0`), `u=u_0+m`, `r=u/m=1+u_0/m`, and assume `\alpha<=1+a` so the margin condition of (2.1) holds with `u=1+a+m`. The leading exponent objective from (2.3) and Cor. 102 is
\[
\Phi(m)=\min\!\Bigl(\frac12,\frac1u\Bigr)\exp\!\Bigl(-\frac{2K_\infty(m)}{n_0}\Bigr),
\qquad
K_\infty(m)=K_0+rK_1=K_0+K_1+\frac{K_1u_0}{m}.
\tag{3.1}
\]
(The finite-`n` correction is treated in §4; (3.1) is the exact leading exponent `lim_{n_0\to\infty}` at fixed scaled budgets and the exact objective of the uniform-in-`n` asymptotic closure.)

**Boundary branch.** For `m<=1-a` (only possible if `a<1`), `u<=2`, so `min(1/2,1/u)=1/2` and `K_\infty` is strictly decreasing in `m`; the objective increases up to `m=1-a`. For `u>=2`, `min=1/u` and
\[
\frac{d}{dm}\log\Phi(m)=-\frac1u+\frac{2K_1u_0}{n_0m^2}.
\]
The unique stationary point solves
\[
m^2=c'(u_0+m),\qquad c':=\frac{2K_1u_0}{n_0},
\qquad
m^*=\frac{c'+\sqrt{c'^2+4c'u_0}}{2}.
\tag{3.2}
\]
The boundary-vs-interior switch `m^*=1-a` is equivalent to `c'=(1-a)^2/2`, i.e.
\[
\boxed{\ K_1^*=\frac{n_0(1-a)^2}{4(1+a)}\quad(0\le a<1)\ }
\tag{3.3}
\]
with no boundary regime when `a>=1` (there `u_0>=2` so `u>=2` always).

**Closed-form values.**
- If `0<=a<1` and `K_1<=K_1^*`:
  \[
  m_{\rm opt}=1-a,\quad u=2,\quad K_\infty=K_0+\frac{2K_1}{1-a},\quad
  \varpi_{\max}=\frac12\exp\!\Bigl[-\frac{2}{n_0}\Bigl(K_0+\frac{2K_1}{1-a}\Bigr)\Bigr].
  \tag{3.4}
  \]
  At `K_1=K_1^*` this equals `1/2 exp[-2K_0/n_0-(1-a)/(1+a)]` (independent of `n_0` at `K_0=0,a=0`: `e^{-1}/2`).
- Otherwise (interior, `K_1>K_1^*` or `a>=1`): with `m^*` from (3.2) and `u^*=u_0+m^*`,
  \[
  K_\infty=K_0+K_1+\frac{K_1u_0}{m^*},\qquad
  \frac{2K_\infty}{n_0}=\frac{2K_0}{n_0}+\frac{m^*}{u_0}
  \quad\text{(using }m^2=c'(u_0+m)\text{)},
  \tag{3.5}
  \]
  \[
  \boxed{\ \varpi_{\max}=\frac{1}{u^*}\exp\!\Bigl(-\frac{2K_0}{n_0}-\frac{m^*}{u_0}\Bigr).\ }
  \tag{3.6}
  \]
  As `K_1->infinity`, `m^*~2K_1u_0/n_0`, `log varpi_max ~ -log(2K_1u_0/n_0)-2K_0/n_0-2K_1/n_0` (double-exponential only in the sense `exp(-cK_1/n_0)`; report's slogan should not be read as log-log).

**Exact sample values (`n_0=2,a=0,K_0=0`).**
- `K_1^*=1/2`: `m=1,u=2,K_\infty=1`, exact `varpi_max=e^{-1}/2=0.183939720585721`.
- `K_1=1`: `c'=1`, `m^*=\varphi` (`\varphi^2=\varphi+1`), `u^*=\varphi^2`, `K_\infty=\varphi`, `varpi_max=e^{-\varphi}/\varphi^2=0.075739334826928`.
- Exact old/new table: `tables/old_vs_new.csv`. At `K_1=1,n_0=2` the old value is `1.8574e-4`, a ratio `407.78x`; at `K_1=1,n_0=4`, old `6.4157e-3` vs new `0.18394` (`28.67x`); at `K_1=4,n_0=2`, old `8.183e-13` vs new `1.3724e-3` (`1.68e9 x`). `checks.py §C` verifies algebraic closed forms, rational threshold identities and compares an independent golden-section maximization on 9 parameter sets (max relative error `4.8e-22`).

**Gap constants.** `m_*^{Cor102}=16varpi/(625e^2 ell)`, `m_*^{imp}=varpi/(16e^2 ell)` (`ell=n_0a_0`), ratio `m_*^{imp}/m_*^{Cor102}=625/256=2.44140625` exactly. With `ell=n_0=2`, `K_1=1`, leading `m_*^{Cor102}=1.312e-4`, `m_*^{imp}=3.203e-4` (vs old `7.86e-7`, ~407.8x).

**n_0 tradeoff and start level.** `K_1^*` grows linearly in `n_0`: larger `n_0` cheapens the Gram budget but costs `1/ell` in the gap. In the boundary branch (`a<1`) the leading `m_*^{imp}` factor is proportional to `n_0^{-1}exp[-(2/n_0)(K_0+2K_1/(1-a))]`; its unconstrained maximizer is `n_0^*=2K_0+4K_1/(1-a)`, which lies at or below the boundary-validity threshold `n_0^{bd}=4K_1(1+a)/(1-a)^2`; at `K_0=0` the optimum is the boundary point `n_0^{bd}` (e.g. `K_1=1,a=0 -> n_0=4`, giving `varpi=0.18394, ell=4, m_*^{imp}=3.89e-4`, about `1.21x` the `n_0=2` value `3.20e-4`). In the sharp closure validity needs only `n>K_1` (`j_start=min{j:2^j n_0>K_1}`); the simple closed-form product bound below needs `n_0>=2K_1`. Earlier finite levels can be absorbed into `C_A,\Gamma` at finite cost, or one starts at `n_start=2^{j_start}n_0`, which multiplies `ell` by `2^{j_start}`.

---

## 4. Tower summability and Cor. 102 propagation

### 4.1 Summability frontier (`PROVED`)

Let `C_{B,j}>=1`, `j=1,...,k`, `Gamma_k:=prod_{j=1}^k C_{B,j}`.

**(a) Dyadic towers.** If `n_j=2^j n_0` and `C_{B,j}<=1+K_j n_{j-1}^{-p_j}` with `p_j>=p>0`, `K_j<=K`, then using `log(1+x)<=x`,
\[
\log\Gamma_k\le\sum_{j=1}^kK_jn_{j-1}^{-p_j}
\le K n_0^{-p}\sum_{m=0}^{k-1}2^{-mp}
<\frac{K n_0^{-p}}{1-2^{-p}},
\qquad
\Gamma_k\le\exp\!\Bigl(\frac{K n_0^{-p}}{1-2^{-p}}\Bigr).
\tag{4.1}
\]
For `p=1`: `Gamma_k<=exp(2K/n_0)` (the earlier working reports dyadic bound). `p=1,n_0=2,K=1` has exact infinite product `2.384231029...` vs `exp(1)=2.718282` (`checks.py §E`).

**(b) Polynomial towers (sharp threshold).** If `n_j=n_0(j+1)^q` (`q>0`) and `C_{B,j}<=1+K n_{j-1}^{-p}` (`p>0`), then
\[
\log\Gamma_k\le \frac{K}{n_0^p}\sum_{j=1}^k j^{-pq}.
\tag{4.2}
\]
By the integral test / Cauchy condensation, `sum j^{-pq}` converges iff `pq>1`. At `pq=1` it is `H_k=log k+O(1)`, so `Gamma_k>=prod(1+c/j)>=c' k^{K/n_0^p}` diverges as a power (and `log Gamma_k~ (K/n_0^p) log k`); at `pq<1` it diverges as `k^{1-pq}/(1-pq)`. Hence
\[
\boxed{\ \sup_k\Gamma_k<\infty\iff pq>1\ }
\tag{4.3}
\]
for this exact class of bounds, so the critical decay exponent on a `j^q` tower is `p_*=1/q`. For `pq>1`, the exact finite sum is bounded by `1+int_1^k x^{-pq}dx <=1+1/(pq-1)`; `checks.py §E` verifies partial sums and the integral bound at `(p,q)=(0.6,2)` (`s=1.2`: sum to `10^4` is `4.79914`, partial integral bound `1+(1-10^{-4·0.2})/0.2=5.210`), and the ratios `sum(2N)/sum(N)` at critical/below-critical values (`s=1`: `1.0708`, `s=0.8`: `1.1730`).

**(c) Log-corrected and variable coefficients.** At the critical line `p=1/q`, replacing `n_j^{-p}` by `n_j^{-p}(log(j+2))^{-r}` changes the series to `sum j^{-1}(log j)^{-r}`, which converges iff `r>1`. More generally `K_j=O(n_j^{1-e})` (`e>0`) is summable along any geometric tower; `K_j=n_j/j` gives harmonic divergence; `1/(j(log j)^p)` converges iff `p>1` (`PROVED` integral test).

### 4.2 Propagation to Cor. 102 (`PROVED` algebra; `PROVED-CONDITIONAL` on Wilson inputs)

Recall Cor. 102 (One Cube v7, `QUOTE` via `CUBE_AUDIT.md` §2.8): for `n_j=2^j n_0`, `ell=n_0a_0`, if (H1) `BP(n_0,varpi_0)` holds on the coarsest block-variable law and (H2) `S(n_j,n_{j-1};C_{A,j},C_{B,j})` holds with `C_{A,j}<=C_A` and `prod_{i=j}^k C_{B,i}<=Gamma`, then `BP(n_k,varpi)` holds on the fine Wilson law with
\[
\varpi=\frac{\min(\varpi_0,1/C_A)}{\Gamma},
\tag{4.4}
\]
and every continuum limit satisfies `sigma(H) subset {0} union [m_*,infinity)`, `m_*=16varpi/(625e^2 ell)`. The repaired Theorem A'/B2 (`QUOTE` `H2_PINNING_BRIDGE`, `THEOREM_A_TO_SMITH`) strengthens to `m_*^{imp}=varpi/(16e^2 ell)= (625/256)m_*`.

Take `C_A:=u=u_{\rm opt}` (from §3) at every level and suppose for every tower level `j` (at least for `j>=j_start`, `n_{j-1}>K_1`; early levels absorbed):
\[
\alpha_j\le u-m,\qquad \beta_{0,j}\le1+\frac{K_0}{n_{j-1}},\qquad \kappa_j\le\frac{K_1}{n_{j-1}}.
\tag{4.5}
\]
Then §2 gives (H2) with `C_{B,j}=C_B^*(n_{j-1})` and exact product bound `prod_{j=1}^k C_B^*(n_{j-1})`. If all levels start at `n_0>=2K_1`, then using `log(1+K_0/n)<=K_0/n`, `log(1+rK_1/(n-K_1))<=rK_1/(n-K_1)` and `1/(n-K_1)<=1/n+2K_1/n^2` for `n>=2K_1`:
\[
\log\Gamma_k\le\sum_{m=0}^{k-1}\Bigl(\frac{K_\infty}{2^m n_0}+\frac{2rK_1^2}{2^{2m}n_0^2}\Bigr)
<\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}=:\Gamma_{\rm bd}.
\tag{4.6}
\]
Hence one may take `Gamma=exp(Gamma_bd)` (or the sharper exact infinite product; see table). With coarsest `(H1)` `varpi_0=1/2` (available on the diagonal SU(2) tori in Cor. 166's window; full all-tori `(H1)` remains open), Cor. 102 yields
\[
\varpi=\min\!\Bigl(\frac12,\frac1u\Bigr)\frac1{\Gamma}\ge
\min\!\Bigl(\frac12,\frac1u\Bigr)\exp(-\Gamma_{\rm bd}),
\quad
\frac{m_*^{imp}}{\rm leading}=\frac{\varpi}{16e^2n_0a_0},
\quad
\frac{m_*^{Cor102}}{\rm leading}=\frac{16\varpi}{625e^2n_0a_0}.
\tag{4.7}
\]
Note `min(1/2,1/u)=1/2` in the boundary branch, and `=1/u` in the interior branch.

**Finite-`n` certified table (`tables/finite_n.csv`, `checks.py §D`).** `G_exact_approx` is the product of the exact `C_B^*` over 180 dyadic levels (`n=2^j n_0`); `logG_rigorous_bound` and `varpi_certified_bound` use (4.6) with the closed-form optimizer `m_opt,u`. (The last two gap columns are leading-objective values from §3.)

| `K_0` | `K_1` | `n_0` | `a` | `m_opt` | `K_inf` | `log G` numeric | rigorous bound | `G` approx | certified `varpi` lower | leading `m_*^Cor102` | leading `m_*^imp` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 2 | 0 | 1 | 0 | 0.000000 | 0.000000 | 1.00000 | 5.000e-01 | 8.661e-4 | 2.115e-3 |
| 0 | 0.25 | 2 | 0 | 1 | 0.50 | 0.501501 | 0.583333 | 1.65120 | 2.790e-01 | 5.253e-4 | 1.283e-3 |
| 0 | 0.5 | 2 | 0 | 1 | 1.00 | 1.012326 | 1.333333 | 2.75200 | 1.318e-01 | 3.186e-4 | 7.779e-4 |
| 0 | 1 | 2 | 0 | 1.618034 | 1.618034 | 1.805710 | 2.696723 | 6.08429 | 2.575e-02 | 1.312e-4 | 3.203e-4 |
| 1 | 1 | 2 | 0 | 1.618034 | 2.618034 | 2.674586 | 3.696723 | 14.5063 | 9.475e-03 | 4.827e-5 | 1.178e-4 |
| 0 | 1 | 4 | 0 | 1 | 2.00 | 1.012326 | 1.333333 | 2.75200 | 1.318e-01 | 1.593e-4 | 3.890e-4 |
| 0 | 2 | 4 | 0 | 1.618034 | 3.236068 | 1.805710 | 2.696723 | 6.08429 | 2.575e-02 | 6.560e-5 | 1.602e-4 |
| 0 | 0.5 | 2 | 0.5 | 1.50 | 1.00 | 1.012326 | 1.333333 | 2.75200 | 8.787e-02 | 2.124e-4 | 5.186e-4 |

For example the `K_1=1,n_0=2` row has rigorous certified `varpi>=0.02575`, yielding certified `m_*^{imp}>=1.089e-4` and `m_*^{Cor102}>=4.46e-5` (leading values `3.20e-4` / `1.31e-4`). All inequality checks `logG_numeric<=logG_bound` pass in `checks.py §D`.

### 4.3 Status of the Wilson inputs (`OPEN`)

Actual 4D SU(2) Wilson along the continuum tuning requires (from `SDPI_GRAM_CLOSE` §4):
- `(M1)` all-`f` `beta_0<=1+K_0/n` (`K_0` uniform in level, torus, `beta_W`);
- `(M2)` all-`f` `kappa<=K_1/n` (or `/n^2` for the no-margin form);
- `(M3)` fixed-margin upper bound `alpha<=1+a` (available at the top Wilson step in strong coupling; at weak coupling / intermediate laws open);
- `(M4)` uniformity of all constants along every intermediate block law `mu^{(j)}_{k,L}` and tuning `beta_k->infinity`.
All four remain **`OPEN`** for actual Wilson/intermediate laws. report's survey found no external theorem supplying them. Our work changes none of these statuses; it only optimizes the algebraic consumer and sharpens the constants/absorbs fewer losses.

---

## 5. Margin targets and weak-coupling comparison

**Target budgets (leading objective, `n_0=2,a=0,K_0=0`).** From (3.6), for a target `varpi_req`, the allowed `K_1` budget improves by a factor `5.0-5.7` over report's corrected objective (`tables/targets_leading.csv`, `checks.py §F`):

| target `varpi` | `K_1` max new | `K_1` max old | ratio | `K_0` max at `K_1=0` |
|---:|---:|---:|---:|---:|
| 0.5 | 0 | 0 | n/a | 0 |
| 0.4 | 0.11157 | 0.02231 | 5.00 | 0.22314 |
| 0.25 | 0.34657 | 0.06931 | 5.00 | 0.69315 |
| 0.18394 | 0.50000 | 0.10000 | 5.00 | 1.00000 |
| 0.1 | 0.83253 | 0.16223 | 5.13 | 1.60944 |
| 0.01 | 2.41532 | 0.44111 | 5.48 | 3.91202 |
| 0.001 | 4.26349 | 0.75704 | 5.63 | 6.21461 |
| 0.0001 | 6.23965 | 1.09108 | 5.72 | 8.51719 |

For boundary targets `T>=e^{-1}/2`, `K_1max=0.5 ln(0.5/T)`; for interior targets `m` solves `(1+m)e^m=1/T` and `K_1max=m^2/(1+m)`. At `K_1=0`, `K_0max=ln(0.5/T)`. To get `varpi>=0.01` one needs `K_0+rK_1<=3.912`; the optimum allocation between `K_0` and `K_1` is governed by the same convex tradeoff (at fixed `varpi`, set `m` by `2K_0/n_0+m/u_0=log(u/T)`).

**Weak-coupling estimates.** No all-`f` `(M1)` or `(M2)` upper bounds exist; only trial lower bounds are known (`SDPI_GRAM_CLOSE` §3-4, `M1_ALLF`, `INTERMEDIATE_LAWS`):
- single-coarse-plaquette / dense-cover trials give positive `beta_0-1=O(beta_W^2/n^2)` (not an upper bound; dense-cover leading `(5n+4)/(64n^2(n+2)) beta_W^2`), i.e. trial `K_0` would scale better than `1/n`;
- `delta_trial^2=(7/256)beta_W^2/n^4+(1/256)beta_W^4/n^2+...` (lower bound on `delta^2`; `n^2 delta_trial^2->beta_W^4/256`), so the single-plaquette trial alone would allow `K_1=O(beta_W^4)` if it were an operator upper bound, which it is not;
- v7's proved top-step Wilson strong-coupling bound is scale-independent `C_B<=1.39` at `beta_W=0.01,n'>=8`, which compounds as `1.39^k` and cannot prove tower summability; intermediate non-Wilson laws have no estimates (`QUOTE` Remark 123).
Thus our `K_1^*` and target budgets are generous relative to trial leading order, but the obstruction is structural (all-`f` operator bounds uniform on intermediate laws), not a marginal constant threshold.

**Gap target.** At `ell=n_0=2`, the Cor. 102 ceiling `varpi<=1/2` gives `m_*^{Cor102}<=8.66e-4`. Reaching the Smith direct-chain constant `0.0026312/ell` through Cor. 102 at `ell=2` would require `varpi>=1.52>1/2` (impossible for this consumer); this quantifies that the two gap certificates are different objects, as noted in report, and is not a contradiction.

---

## 6. Errata ledger for prior reports

| Item | As written | Correction | Status |
|---|---|---|---|
| report §0(3), eq. (3.8) | boundary `K=K_0+2K_1+4K_1(1+a)/(1-a)`, at `a=0` `K_0+6K_1` | from `K(m)=K_0+2K_1+4uK_1/m` at `u=2,m=1-a`: `K=K_0+2K_1+8K_1/(1-a)`; at `a=0` `K_0+10K_1` | `ERRATUM` (confirmed independently by report; `checks.py §C`) |
| report §3.2 threshold row | `K_1=0.125,n_0=2`: `varpi~1.836e-01` placeholder | exact `0.5e^{-5/4}=0.1432525` | `ERRATUM` |
| report §3.1 validity | `n>=max(4,2K_1)` | old proof requires `n>=K_0+2K_1` as in Lean `SDPIGram.conditional_gram_closure`; our sharp closure needs only `n>K_1` | `ERRATUM` / improvement |
| report `SDPI_GRAM_CLOSE` Lemma 2 | `delta^2<=alpha*beta*kappa/(1-kappa)` | sharp `delta^2<=alpha*beta*kappa` for all Hilbert blocks (§1) | `ERRATUM` (sharpening) |
| report §2 | sharp `C_B^*` stated for scalar `Block2` using exact `delta^2=alpha*beta*kappa` | same formula valid for arbitrary Hilbert blocks via §1 inequality | extension `PROVED` |
| report leading optimum | `K_1^*=n_0(1-a)^2/[16(1+a)]`, `K_lean`/`K(m)` first-order `K_0+6K_1+...` | sharp `K_1^*=n_0(1-a)^2/[4(1+a)]`, `K_inf=K_0+rK_1`; exact values in §3 | supersedes old `PROVED` algebra (old was valid but lossy proof-bound optimization) |

report's old algebra for its own `K(m)` was internally correct; the new result optimizes the φ-sharp closure and removes proof losses. We credit report (report wave, Opening 32 E3) and report (Certified computation 2) and earlier working reports for Lean `SDPIGram`.

---

## 7. External comparison (bharathsrivats area-law Lean and exact rational certificates)

**Bharath G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; README snapshot via report lead list).** Machine-checked Lean 4 theorems (664 theorems at the commit, zero `sorry`, only standard axioms `propext, Classical.choice, Quot.sound`):
- `Confinement.area_law_SU_exp`: for `SU(N)`, `N>=2`, torus `(Z/L)^n x Z/L_t`, `L>=3`, rectangle `R x T` with `R<=L/2`, and `0<4n|beta_W|<1`,
  \[
  \|\langle \mathrm{normTr}(\text{rectangle})\rangle\|\le
  \exp\bigl(\log(4n|\beta_W|)\,RT-\log(1-4n|\beta_W|)\,T\bigr),
  \]
  i.e. string tension `sigma>=-log(4n|beta_W|)` and perimeter term `kappa>=-log(1-4n|beta_W|)`. In 4D (`n=3` spatial) this is `|beta_W|<1/12`.
- `mass_gap_plaquette_SU`: for `q=16(2n-1)|beta_W|<1` (`1/80` in 4D) plaquette connected correlations decay as `C exp(-m(D-2))`, `m=-log q`, uniformly in volume; clustering is a statement about correlations; transfer-matrix spectral gap/reflection positivity is not formalized.
- README scope: strong-coupling fixed lattice spacing, finite tori, volume-uniform; explicitly says nothing about the continuum limit, a physical mass gap, or the Clay problem; `YMStatement/YMReview` is a formulation, not the Clay problem.

**Comparison.** (i) Statement scope is disjoint: their results are unconditional fixed-`beta` strong-coupling area law/clustering; our R9 work is conditional block-averaging (`(H1)+(H2)`) at weak coupling/tuning and proves no Wilson estimate. Neither implies the other. (ii) Their window `|beta_W|<1/12` (area law) / `1/80` (plaquette clustering) is far below the weak-coupling continuum tuning `beta_k->infinity`; the scale-independent strong-coupling constants `1+O(beta_W)` cannot supply `C_B-1=O(1/n)` summability (report §C). (iii) Both use exact rational-arithmetic certificates: our `checks.py` verifies `Fraction` block identities, `C_B^*` formulas, thresholds and rational extremizers with zero floating-point input; this is analogous in verification style to their axiom-gated Lean rational arithmetic, though our work is not Lean-formalized here. We also note the exact-rational-certificate plus independent-checker packaging style of Yi Yu, Zenodo 25530047 (4D SU(3) plaquette bounds at `beta=6`; no licence; cite only, not used as a mathematical input) as a model for finite certificates; our checks are pure stdlib Fractions.

**Credit/context.** Prior internal sources read as data: an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, `SDPI_GRAM_CLOSE`/`SDPI_GRAM_VERDICT`, `SDPI_H2`, `WALLS_EQUIVALENCE`, `CUBE_AUDIT`, `CORE_REDERIVATION`, `H2_PINNING_BRIDGE`/`THEOREM_A_TO_SMITH`, `report/REPORT.md`, `external_research/HANDOFF.md`. External credits: Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim Yang-Mills package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed; no files copied); bharathsrivats/fisher-lorentz-formalization (Apache-2.0, README snapshot credit); Yi Yu Zenodo 25530047 (no licence, cite only). One Cube v7 (`hexagon:2610.00341v7`) quoted only through internal audits (`CUBE_AUDIT`/`CORE_REDERIVATION`), not re-fetched.

---

## 8. Files, checks, reproducibility

All files are in `the working archive`; pure Python 3 stdlib, deterministic:
- `REPORT.md` - this report.
- `checks.py` → `checks.log` - **42 PASS / 0 FAIL**, covering:
  - §A exact `Fraction` identities for 8 random rational 4x4 blocks (`D^{-1}C^*S^{-1}CD^{-1}=D^{-1}K_AD_A^{-1}`, Woodbury, block inverses), report extremizer exact invariants and failure below `C_B^*`;
  - §B 200 random rational closure parameter sets (`C_B^*` forms, `n(C_B^*-1)` identity, `C_B^*<=C_B^{lean}` under Lean validity), sample values;
  - §C report errata (boundary `K_0+10K_1` at `a=0`, threshold `0.14325`), old-vs-new table, exact `varphi` row, threshold identity, golden-section optimizer agreement (`<1e-9` rel, actual `<1e-21`);
  - §D exact finite product partial Fractions, 180-level product vs rigorous tail bound, Cor.102 / repaired gap factors `625/256`;
  - §E dyadic/polynomial/log-corrected summability numeric and exact rational integral bounds;
  - §F target budgets `K_1` max new vs old, bisection checks;
  - §G bharathsrivats 4D thresholds (`1/12`, `1/80`) and sample string tensions.
- `tables/old_vs_new.csv`, `tables/finite_n.csv`, `tables/targets_leading.csv`.

Run: `cd [redacted]/yang-mills/the working archive && python3 checks.py`. The exact identities/formulas are `PROVED` in text and checked exactly; the products/optimizers/log sums are decimal `NUMERICAL`-verified against the algebraic formulas (all relevant inequalities are exact algebraic or analytic with explicit constants).

---

## 9. Limitations and non-claims

1. **No actual 4D SU(2) Wilson theorem.** `(M1)-(M4)` remain `OPEN`; no statement about `E`, `(B_*)`, `(H2)`, `(BP)`, or the continuum mass gap is proved. All propagation statements are conditional on the listed hypotheses.
2. **Leading objective vs finite-`n` product.** The closed-form `K_1^*,m^*,varpi_max` optimize the leading exponent `K_inf` closure; at finite `n_0` the exact product `prod C_B^*(n_j)` is larger by a controlled factor (explied bound (4.6), certified table). The `C_B^*` closure itself is exact per level for all `n>K_1`.
3. **No counterexample to Wilson `(H2)`.** The sharp closure/optimization is sufficient-side algebra; `C_B` sharpness is for the abstract Gram inequality, attained by scalar blocks, not asserted as optimal for actual Wilson.
4. **External comparison only.** bharathsrivats area-law Lean results are strong-coupling fixed-spacing statements, not inputs to `(M1)-(M4)`; Yi Yu's certificates are a format analogy only.
5. **Open next steps.** Prove `(M1)` all-`f` (`beta_0<=1+K_0/n`), `(M2)` all-`f` `kappa<=K_1/n` (or `/n^2`), and intermediate-law `(M4)` uniform constants; or find a Wilson/Gibbs counterexample. Lean formalization of §1-§3 rational algebra in `SDPIGram` style is straightforward and not done here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
