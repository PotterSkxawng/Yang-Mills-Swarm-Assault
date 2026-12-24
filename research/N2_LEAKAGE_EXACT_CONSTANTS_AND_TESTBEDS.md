# earlier report - Exact constants for the n^{-2} SDPI branch, fixed-margin (M3) thresholds, and finite-group/finite-box testbeds

## Integrator card

- **Claims / labels:** `PROVED` (exact algebra + rational interval certificates): universal boundary constants $y_p(a)$ ($p=1,2$), exact thresholds $K_1^{**}(n_0,a)=\frac{1-a}{1+a}n_0^p y_p(a)$, exact $n_0^p$ scaling, $\theta=K_1/n_0^p$ scaling invariance of the optimizer, exact rational brackets for $m^*,\log\Gamma,\Phi_{\max}$, admissibility window $0<K_1<n_0^p$, exact scalar attainer blocks and the $n^{-2}$ vanishing-margin identity $C_B^{\min}=1+uK_1n^2/(n^2-K_1)$; `NUMERICAL` (certified brackets): decimal tables; `COUNTEREXAMPLE`: vanishing-margin family and finite-box/finite-group splittings with $\kappa\approx0.64$-$0.79$ or $\beta_0=O(1)\gg1$; `PROVED-CONDITIONAL`: Cor. 102 propagation on the named open inputs; `OPEN`: actual 4D SU(2) Wilson $(M1)$-$(M4)$, $(H1)$, diagonal-limit/regularity.
- **Scope:** exact finite-dimensional block algebra, exact infinite-series/product interval certificates, and exact finite Gaussian/Q8 testbeds. No actual 4D SU(2) Wilson estimate, mass gap, continuum existence, or Clay claim is made; no toy-to-Wilson inference is drawn.
- **Constants:** $p=2$ threshold $K_1^{**}(2,0)=2.0834488639913055\ldots$ (certified in $[2.0834,2.0835]$), ratio to leading $1.3889659093\ldots$; $p=1$ threshold $K_1^{**}(2,0)=0.5941737945637519\ldots$; $p=2$ benchmark $(K_0,K_1,n_0,a)=(0,1,2,0)$: $m^*=1$, $\log\Gamma=0.6776580\ldots$, $\Phi_{\max}=0.2539024355\ldots$; $K_1=2.5$ interior $m^*=1.1156424728\ldots$, $\Phi=0.0761577064\ldots$; $\theta^{**}(0)=0.5208622160\ldots$ ($p=2$), $0.2970868973\ldots$ ($p=1$).
- **Files:** `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic; **143 PASS / 0 FAIL**), `checks.log`, `REPORT.md`.
- **One-line public summary:** Certified exact constants and rational brackets for the $n^{-2}$ SDPI leakage branch and its fixed-margin boundary thresholds, with explicit sharp rational attainer/vanishing-margin blocks and exact finite-group/finite-box testbeds separating testbed facts from actual Wilson inputs.
- **Opening exploited:** sharp SDPI Gram chain and exact-product optimizer from the C12 seeds (Gram closure, scalar saturation, $n^{-2}$ branch, vanishing-margin counterexample, Lean formalization/statement audit) plus the C14 intermediate-law/character testbed dossier.
- **Ledger item moved:** C07-L3 (certified exact constants, boundary thresholds, fixed-margin M3 phase law, admissibility window, sharpness/counterexample testbeds); secondary C07-L7 (finite-group/finite-box separators, no toy-to-Wilson leak).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** Every assertion below is exact finite-dimensional linear algebra, exact rational/interval evaluation of explicitly defined series and products, or an exact finite-dimensional testbed. The Wilson inputs $(M1)$ $\beta_0\le1+K_0/n$, $(M2)$ $\kappa\le K_1/n$ (or $K_1/n^2$), $(M3)$ fixed margin $\alpha\le1+a$, $(M4)$ intermediate-law uniformity, and $(H1)$ on all tori are untouched.
2. **Universal exact boundary constant (`PROVED`).** For $p\in\{1,2\}$ and $0\le a<1$, put $S_M(y)=\sum_{l\ge0}(M^l+y)^{-1}$ and $M=2^p$. Boundary ($m^*=1-a$, $u^*=2$) is optimal in the exact dyadic-product optimizer iff
   $$y_p(a)\,S_{2^p}(y_p(a))=\frac{1-a}{2},\qquad K_1\le K_1^{**}(n_0,a):=\frac{1-a}{1+a}\,n_0^p\, y_p(a).$$
   $y_p(a)$ is unique; $K_1^{**}$ scales exactly as $n_0^p$; $y_p(a)> (1-a)/S_{2^p}(0)$ (leading surrogate strictly below exact threshold): ratio $1.388965909\ldots$ at $p=2,a=0$ and $1.188347589\ldots$ at $p=1,a=0$. Certified rational brackets for $y_1,y_2$ on $a\in\{0,0.1,0.25,0.5,0.75,0.9,0.99\}$.
3. **Certified $p=2$ optimizer table (`PROVED` brackets; `NUMERICAL` decimals).** All seed decimals of the $n^{-2}$ branch are confirmed: $K_1^{**}(2,0)=2.08344886399130547$; $n_0=4$ threshold $8.3337954559652219$; $(0,1,2,0)$ boundary $\log\Gamma=0.6776580167$-$0.6776580267$, $\Phi_{\max}=0.2539024355355641$; $(0,2.5,2,0)$ interior $m^*=1.1156424728660563$, $\Phi=0.0761577064159487$; $K_0$ factorization exact (ratio test $G(1,2)=2.38423\ldots$). New rows at $a=0.5,0.25$, $K_1=0.5$, $n_0=4$, $p=1$ comparison.
4. **Fixed-margin $(M3)$ exact phase law (`PROVED` algebra + certified brackets).** Admissibility of the level-uniform $n^{-2}$ closure at the coarsest side $n_0$ requires $K_1<n_0^p$ strictly (at $K_1=n_0^p$ the first factor $(n_0^p-K_1)^{-1}$ diverges). On the admissible window, $m^*(K_1,n_0,a)$ equals $1-a$ for $K_1\le K_1^{**}(n_0,a)$ and is the unique root of $q(m)=1$ above; the whole optimizer depends on $(K_1,n_0)$ only through $\theta=K_1/n_0^p$. Certified minimal-margin curve for $p=2,n_0=2,a=0$: $m^*=1$ up to $K_1=2.08344886\ldots$, then strictly increasing $1.00001462$ at $K_1=2.0835$, $1.04703546$ at $2.25$, $1.11564247$ at $2.5$, $1.24694919$ at $3$, $1.37204316$ at $3.5$, $1.46859019$ at $3.9$; $\theta=0.99$ gives $m^*=1.48283901$. For $p=1,n_0=2,a=0$: boundary up to $0.59417379$, interior $m^*(1)=1.40006363$, $m^*(1.5)=1.84501861$, $m^*(1.9)=2.18083890$.
5. **Sharpness and vanishing-margin counterexamples (`PROVED` exact rational; `COUNTEREXAMPLE`).** Explicit rational $2\times2$ blocks $A=tK_1(N-K_1)$, $C=K_1$, $D=N/[t(N-K_1)]$, $B_c=(1+K_0/n)A$ with $N=n^p$ attain $\alpha=t$, $\kappa=K_1/N$, $\beta_0=1+K_0/n$, $\beta=\beta_0/(1-\kappa)$, $\delta^2=\alpha\beta\kappa$ and saturate $C_B^*(N)$ (resp. $C_B^{**}(N)$) exactly for every admissible rational parameter. With the vanishing margin $m=1/n^2$ ($\alpha=u-1/n^2$), $K_0=0,K_1=1,u=2$, the exact frontier is $C_B^{\min}(n)=1+\frac{2n^2}{n^2-1}$: $11/3$ ($n=2$), $299/99$ ($n=10$), $29999/9999$ ($n=100$), $2999999/999999$ ($n=1000$), tending to $3=1+uK_1>1$. Hence $(M2)$ at $n^{-2}$ scale without a uniform margin or quantitative $\alpha\le u-c/n$ gives no $1+K/n$ closure; fixed margin $(M3)$ is load-bearing.
6. **Finite-group / finite-box testbeds (`PROVED` exact; testbed only).** Exact rational blocks from finite Gaussian boxes and the quaternion group $Q_8$:
   - Block-spin Gaussian splits (coarse = block sums, vertical = intra-block Walsh contrasts): 1D chains $q=8,16$ give $\alpha=5,\beta_0=3,\kappa=1/8,\delta^2=1/2$ ($M=1$) and $\alpha=6,\beta_0=4,\kappa=1/15,\delta^2=1/3$ ($M=2$), independent of box size; 2D $4\times4$ gives $\kappa=0$ ($\alpha=9,\beta_0=5$, $M=1$); 4D side-2 torus gives $\kappa=0$, $\alpha=17,\beta_0=1$ ($M=1$). These toy Gaussian block-spin laws violate $(M1)$ or $(M3)$ with dimension-growing constants ($\alpha=5,9,17$) and cannot serve as Wilson instances.
   - Half-space/parity splits of the same translation-invariant fields: 2D $4\times4$ parity split $\alpha=\beta_0=\beta=5$, $\kappa=16/25$, $\delta^2=16/5$; 4D side-2 parity split $\alpha=\beta_0=\beta=9$, $\kappa=64/81$, $\delta^2=64/9$; $Q_8$ even/odd split $\kappa=0$, while $Q_8$ half-group split gives $\alpha=\beta_0=64/9$, $\kappa=9/25$, $\delta^2=9/10$. These are exact finite separators with $\kappa$ bounded away from $0$ for arbitrary (non-Wilson) symmetric laws, showing that translation invariance/Gaussianity alone cannot give $\kappa\le K_1/n^2$ with $K_1=O(1)$: any such bound must use Wilson-specific coarse/fine structure.
7. **Checks:** `python3 checks.py > checks.log` gives **TOTAL PASS=143 FAIL=0**; all bounds are outward-rounded dyadic interval arithmetic (96-bit mantissa) or exact `Fraction`; decimals in this report are printouts of certified brackets.

---

## 1. Setup and universal exact boundary constants

Use the SDPI block data of the seed chain: positive $T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}$ on $H_c\oplus H_v$, $S=A-CD^{-1}C^*>0$, $D_A=D-C^*A^{-1}C>0$, $T_A=\operatorname{diag}(0,I_v)$, $T_B=\operatorname{diag}(B_c,0)$,
$$\alpha=\|D_A^{-1}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad \kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,$$
$$\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad \delta^2=\|B_c^{1/2}S^{-1}CD^{-1}\|^2,$$
with the sharp scalar frontier $C_B^{\min}=\beta+\delta^2/(u-\alpha)$ for $u>\alpha$. Under $\alpha\le u_0=1+a$, $u=u_0+m$, $r=u/m$, $\beta_0\le1+K_0/n$, $\kappa\le K_1/n^p$ ($N:=n^p>K_1$), the exact per-level closure is
$$C_B^{(p)}(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{N-K_1}\Bigr),\qquad p=1,2,$$
and the dyadic product is $\Gamma(m)=\prod_{l\ge0}C_B^{(p)}(2^l n_0)$ (provided $K_1<n_0^p$; otherwise one must restart/absorb and pay $\ell$). The Cor. 102 objective is $\Phi(m)=\min(1/2,1/u)/\Gamma(m)$; $\log\Gamma$ is strictly decreasing in $m$, and with $q(m)=\frac{u_0K_1(u_0+m)}{m}\sum_{l}\frac{1}{m n_l^p+u_0K_1}$ ($n_l=n_0 2^l$), $q$ is strictly decreasing, with interior optimum $m^*=q^{-1}(1)$ and boundary $m^*=1-a$ optimal iff $q(1-a)\le1$ (equivalently $K_1\le K_1^{**}(n_0,a)$).

**Proposition 1 (exact threshold factorization; `PROVED`).** For $p\in\{1,2\}$, $0\le a<1$, put $M=2^p$, $S_M(y)=\sum_{l\ge0}(M^l+y)^{-1}$, and $y_p(a)$ the unique positive root of $yS_M(y)=(1-a)/2$. Then $q(1-a)=1$ iff
$$K_1=\frac{1-a}{1+a}\,n_0^p\, y_p(a)=K_1^{**}(n_0,a).$$
*Proof.* Set $m=1-a$, $u_0=1+a$ and $y:=\frac{(1+a)K_1}{(1-a)n_0^p}$, so that $K_1=\frac{(1-a)n_0^p}{1+a}y$ and $(1-a)n_l^p+(1+a)K_1=(1-a)n_0^p(M^l+y)$. Substituting into $q$ gives
$$q(1-a)=\frac{2(1+a)K_1}{1-a}\sum_{l\ge0}\frac{1}{(1-a)n_0^p(M^l+y)}=\frac{2y}{1-a}\sum_{l\ge0}\frac{1}{M^l+y}=\frac{2y}{1-a}\,S_M(y).$$
Hence $q(1-a)=1\iff yS_M(y)=(1-a)/2$, which is exactly $K_1=K_1^{**}(n_0,a)$. Since each summand $y/(M^l+y)$ is strictly increasing in $y>0$ with limits $0$ and $\infty$ at $y=0,\infty$ (the sum diverges as $y\to\infty$ because $M$ is fixed), $yS_M(y)$ is strictly increasing from $0$ to $\infty$, and the positive root is unique. ∎

**Proposition 2 (exact $\theta$ scaling; `PROVED`).** Let $\theta=K_1/n_0^p$. Then $q(m;K_1,n_0,a)=\frac{(1+a)\theta(1+a+m)}{m}\sum_{l\ge0}\frac{1}{m 2^{pl}+(1+a)\theta}$, independent of $n_0$; likewise the $K_1$-part of $\Gamma$ is $\prod_l(1+r\theta/(2^{pl}-\theta))$, independent of $n_0$. Hence $m^*(K_1,n_0,a)$ depends on $(K_1,n_0)$ only through $\theta$; the boundary region is $0\le\theta\le\theta_p^{**}(a)=\frac{1-a}{1+a}y_p(a)$.

Table 1 (`S1`, `S2`; exact rational brackets, decimals printed):

| $a$ | $y_1(a)$ | $K_1^{**}(n_0=2)$ $p=1$ | ratio vs lead | $y_2(a)$ | $K_1^{**}(n_0=2)$ $p=2$ | ratio vs lead |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.29708689728187595 | 0.59417379456375190 | 1.188347589 | 0.52086221599782637 | 2.08344886399130547 | 1.388965909 |
| 0.10 | 0.26266573844529877 | 0.42981666291048890 | 1.167403282 | 0.45245012836097972 | 1.48074587463593362 | 1.340592973 |
| 0.25 | 0.21317316682689896 | 0.25580780019227875 | 1.136923556 | 0.35790256284175530 | 0.85896615082021273 | 1.272542446 |
| 0.50 | 0.13606448379499710 | 0.09070965586333140 | 1.088515870 | 0.21939201331973892 | 0.29252268442631856 | 1.170090738 |
| 0.75 | 0.06518337887652745 | 0.01862382253615070 | 1.042934062 | 0.10122937590203723 | 0.05784535765830699 | 1.079780010 |
| 0.90 | 0.02542167025742173 | 0.00267596529025492 | 1.016866810 | 0.03865285353374148 | 0.00813744284920873 | 1.030742761 |
| 0.99 | 0.00250417163128589 | 0.00002516755408328 | 1.001668653 | 0.00376127737397074 | 0.00007560356530594 | 1.003007300 |

Leading-surrogate thresholds: $K_1^*=n_0(1-a)^2/[4(1+a)]$ ($p=1$), $3n_0^2(1-a)^2/[8(1+a)]$ ($p=2$, exact $3/2$ at $n_0=2,a=0$); the old lossy $n^{-2}$ threshold is $3n_0^2(1-a)^2/[32(1+a)]$ (exact $3/8$), $4\times$ below leading and $>5.5\times$ below exact. Certified: $K_1^{**}>K_1^*>K_1^{*,\text{lossy}}$ at all 14 grid points; exact $n_0^p$ scaling $K_1^{**}(4,a)=2^pK_1^{**}(2,a)$; $K_1^{**}(4,0)=8.3337954559652219$ ($p=2$).

$\theta^{**}(a)=y_p(a)(1-a)/(1+a)$: at $a=0$: $0.2970868973$ ($p=1$), $0.5208622160$ ($p=2$); at $a=0.5$: $0.0453548279$, $0.0731306711$; at $a=0.9$: $0.0013379826$, $0.0020343607$; at $a=0.99$: $0.0000125838$, $0.0000189009$.

## 2. Certified exact-product optimizer table and Cor. 102 constants

All brackets are exact rational intervals from `checks.py` (outward-rounded dyadic arithmetic; $\Gamma$ from 26 exact factors plus geometric tails, $\exp$ Taylor with its remainder bound). Decimals are printouts. Cor. 102 gaps use $\ell=n_0$, $a_0=1$: $m_*=16\varpi/(625e^2\ell)$, $m_*^{\rm imp}=\varpi/(16e^2\ell)$.

| $(K_0,K_1,n_0,a)$ | $p$ | regime | $m^*$ bracket | $\log\Gamma$ bracket | $\Phi_{\max}=\varpi$ bracket |
|---|---:|---|---:|---:|---:|
| $(0,1,2,0)$ | 2 | boundary | $1$ | $[0.6776580167,0.6776580267]$ | $[0.25390243553556413,0.25390243553556414]$ |
| $(1,1,2,0)$ | 2 | boundary | $1$ | $[1.5465346688,1.5465346888]$ | $[0.10649237949005120,0.10649237949005121]$ |
| $(0,2.5,2,0)$ | 2 | interior | $[1.1156424728660563,1.1156424728660563]$ | $[1.8255904666,1.8255904966]$ | $[0.07615770641594872,0.07615770641594872]$ |
| $(0,1,4,0)$ | 2 | boundary | $1$ | $[0.1668323935,0.1668323935]$ | $[0.42317072589260688,0.42317072589260688]$ |
| $(0,2.5,4,0)$ | 2 | boundary | $1$ | $[0.4192881164,0.4192881264]$ | $[0.32875736342554561,0.32875736342554561]$ |
| $(0,0.5,2,0)$ | 2 | boundary | $1$ | $[0.3346684415,0.3346684415]$ | $[0.35778765103342607,0.35778765103342607]$ |
| $(0,0.5,2,0.5)$ | 2 | interior | $[0.66755905947794853,0.66755905947794853]$ | $[0.5143786101,0.5143786201]$ | $[0.27582731270052597,0.27582731270052597]$ |
| $(0,0.25,2,0.25)$ | 2 | boundary | $0.75$ | $[0.2189606720,0.2189606720]$ | $[0.40167665590867956,0.40167665590867956]$ |
| $(0,1,2,0)$ | 1 | interior | $[1.4000636250312672,1.4000636250312672]$ | $[1.8852323848,1.8852324148]$ | $[0.06324573187181168,0.06324573187181169]$ |
| $(1,1,2,0)$ | 1 | interior | $[1.4000636250312672,1.4000636250312672]$ | $[2.7541090369,2.7541090769]$ | $[0.02652667929479392,0.02652667929479392]$ |
| $(0,0.5,2,0)$ | 1 | boundary | $1$ | $[1.0123264582,1.0123264682]$ | $[0.18168631200387074,0.18168631200387075]$ |
| $(0,0.5,2,0.5)$ | 1 | interior | $[1.3468588080440628,1.3468588080440628]$ | $[1.0609870680,1.0609870780]$ | $[0.12157750937352535,0.12157750937352536]$ |

- **$(p=2)$ Cor. 102 benchmark constants:** at $(0,1,2,0)$ with $\Phi\in[0.25390243553556413,0.25390243553556414]$, $m_*=4.3983306275\times10^{-4}$ and $m_*^{\rm imp}=1.0738111884\times10^{-3}$ (at $\ell=2$); at $(0,2.5,2,0)$: $m_*=1.3192735704\times10^{-4}$, $m_*^{\rm imp}=3.2208827401\times10^{-4}$. These are conditional consumer constants, not Wilson estimates.
- **Seed confirmation:** every decimal in earlier report Cor. 8 is confirmed to the quoted digits: $K_1^{**}=2.0834488640\ldots$ (certified $2.0834<K_1^{**}<2.0835$), $n_0=4$ scaling $8.3337954\ldots$, $\log\Gamma=0.67765802\ldots$, $\Phi=0.2539024\ldots$ (certified $0.2538<\Phi<0.2540$), $K_1=2.5$ interior $m^*=1.115642\ldots$ (certified $1.1156<m^*<1.1157$), $\Phi=0.0761577\ldots$; $p=1$ values $0.5941737946\ldots$ (certified $0.5941<K_1^{**}<0.5942$), $0.2558078\ldots$ at $a=0.25$, $0.0907097\ldots$ at $a=0.5$; $K_0$ factorization $G_0(1,2)=2.3842310\ldots$ (ratio test passed).
- **Exact boundary classification tests:** $p=2$, $K_1=2.0834$ is boundary and $K_1=2.0835$ interior; $p=1$, $K_1=0.59417$ boundary and $K_1=0.59418$ interior.
- **Scope note on boundary at $K_1=1$, $n_0=2$, $p=2$:** $q(1)=0.5588\ldots<1$; certified. The exact optimizer is not the leading exponential surrogate.

## 3. Fixed-margin $(M3)$ phase law and admissibility

1. **Admissibility window.** The level-uniform hypothesis $\kappa_j\le K_1/n_{j-1}^p$ at the coarsest level $n_0$ forces $\kappa\le K_1/n_0^p<1$ (needed for $S>0$ and finite $\beta$), i.e. $K_1<n_0^p$. At $K_1=n_0^p$ the first factor of $C_B^{(p)}(n_0)$ has a pole. If $K_1\ge n_0^p$, the first levels must be absorbed into $\Gamma_{\rm pre}$ or the dyadic tower restarted at $n_{j_0}=2^{j_0}n_0$ with $n_{j_0}^p>K_1$ (cost $2^{j_0}$ in $\ell$); such restarted values are not level-uniform closures at $n_0$. All rows below respect $K_1<n_0^p$.
2. **Exact $\theta$ scaling.** By Proposition 2, $m^*$ depends only on $\theta=K_1/n_0^p$ and $a$ (K0 enters $\Gamma$ only through $P(K_0/n_0)$, so it does not shift $m^*$). Certified: $m^*(K_1=2.5,n_0=2)=m^*(K_1=10,n_0=4)$ ($\theta=5/8$) indentically at bracket precision; boundary invariance $(K_1,n_0)=(1,2)\leftrightarrow(4,4)$ ($\theta=1/4$); $K_1$-factor of $\Gamma$ identical under $\theta$ scaling ($K_0=0$); with $K_0=1$, $\Gamma(n_0=4,K_0=1)/\Gamma(n_0=2,K_0=1)=P(1/4)/P(1/2)=2/3$ exactly from $P(x)=(1+x)P(x/2)$.
3. **Minimal margin curve (`S4`).** For $p=2,n_0=2,a=0$:

| $K_1$ | 2.0834 | 2.0835 | 2.25 | 2.5 | 3 | 3.5 | 3.9 | 3.96 ($\theta=0.99$) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $m^*(K_1)$ | 1 (bdry) | 1.00001462 | 1.04703546 | 1.11564247 | 1.24694919 | 1.37204316 | 1.46859019 | 1.48283901 |

   Strictly increasing on the interior branch; $m^*<3$ throughout the admissible window ($\theta<1$). For $p=1,n_0=2,a=0$: boundary up to $K_1^{**}=0.59417379$; interior $m^*(0.75)=1.15983285$, $m^*(1)=1.40006363$, $m^*(1.5)=1.84501861$, $m^*(1.8)=2.09809542$, $m^*(1.9)=2.18083890$ (admissible $K_1<2$).
4. **Relation to leading/margin-free heuristics.** The leading exponential surrogate gives a boundary threshold smaller than the exact-product one by $1.188\times$ ($p=1$) or $1.389\times$ ($p=2$) at $a=0$, and declining to $1+O(1-a)$ as $a\uparrow1$ (ratios $1.00167$, $1.00301$ at $a=0.99$). For fixed $a<1$, the correction persists at every $n_0$ because the threshold is a fixed $\theta^{**}(a)$.

## 4. Sharp scalar attainer blocks and the vanishing-margin $n^{-2}$ counterexample

For rational $K_0,K_1\ge0$, $N>K_1$, $t>0$, $n\ge1$, define the rational scalar block
$$A=tK_1(N-K_1),\qquad C=K_1,\qquad D=\frac{N}{t(N-K_1)},\qquad B_c=\Bigl(1+\frac{K_0}{n}\Bigr)A.$$
Then exact `Fraction` algebra gives $S=tK_1(N-K_1)^2/N>0$, $D_A=1/t>0$,
$$\alpha=t,\qquad \beta_0=1+\frac{K_0}{n},\qquad \kappa=\frac{K_1}{N},\qquad \beta=\Bigl(1+\frac{K_0}{n}\Bigr)\frac{N}{N-K_1},\qquad \delta^2=\alpha\beta\kappa.$$
With $N=n^p$ and $u=t+m$, the exact Gram frontier is $\beta+\delta^2/(u-\alpha)=\bigl(1+\frac{K_0}{n}\bigr)\bigl(1+\frac{u}{m}\frac{K_1}{N-K_1}\bigr)=C_B^{(p)}(N)$: the $p=2$ closure $C_B^{**}$ and $p=1$ closure $C_B^*$ are attained exactly, so no constants-only improvement over the scalar hypothesis class exists.

**Vanishing-margin counterexample (`n^{-2}` branch).** Take $u=2$, $t=u-1/n^2$ (margin $m=1/n^2$), $K_0=0$, $K_1=1$, $N=n^2$ in the attainer:
$$C_B^{\min}(n)=1+\frac{2n^2}{n^2-1},\qquad n=2,10,100,1000:\quad \frac{11}{3},\ \frac{299}{99},\ \frac{29999}{9999},\ \frac{2999999}{999999},$$
i.e. $3.6667,3.020202\ldots,3.00020002\ldots,3.000002000002\ldots\to3=1+uK_1>1$ (exact identity verified in `Fraction`; matches earlier report's $p=2$ table). Therefore $\kappa\le K_1/n^2$ with $\alpha\uparrow u$ at rate $1/n^2$ yields no $C_B=1+K/n$ closure with uniform $K$: without a fixed margin $(M3)$ (or quantitative $\alpha\le u-c/n$), the $n^{-2}$ leakage bound alone is insufficient. Conversely the attainer with fixed $m>0$ saturates the sharp closure exactly ($p=2$ examples: $(K_0,K_1,n,m,a)=(0,1,2,1,0)$ gives $\alpha=1,\kappa=1/4,\beta=4/3,\delta^2=1/3,C_B^{**}=5/3$; $(0,2.5,2,1.1156,0)$ gives $\alpha=1,\kappa=5/8,\beta=8/3,\delta^2=5/3,C_B^{**}=4.16063$; $K_0=1$ row gives $C_B^{**}=33/14$).

## 5. Finite-group and finite-box exact testbeds (scope separators)

All matrices are exact rational (`Fraction`); eigenvalues are bracketed by exact rational positive-(semi)definiteness tests $\lambda A-N\succeq0$ guided by float Jacobi approximations; every printed invariant is a certified interval. All testbeds use $B_c=I$ on $H_c$.

| Testbed (exact rational) | $\alpha$ | $\beta_0$ | $\kappa$ | $\beta$ | $\delta^2$ | $\kappa n_{\rm coarse}$ | $\kappa n_{\rm coarse}^2$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Gauss 1D $q=8$, $M=1$, block size 2 | 5 | 3 | 1/8 | 3 | 1/2 | 0.5 | 2 |
| Gauss 1D $q=16$, $M=1$, block size 2 | 5 | 3 | 1/8 | 3 | 1/2 | 1.0 | 8 |
| Gauss 1D $q=16$, $M=2$, block size 2 | 6 | 4 | 1/15 | 4 | 1/3 | 0.5333 | 4.2667 |
| Gauss 2D $4\times4$, $M=1$, $2\times2$ block spin | 9 | 5 | 0 | 5 | 0 | 0 | 0 |
| Gauss 2D $4\times4$, $M=2$, $2\times2$ block spin | 10 | 6 | 0 | 6 | 0 | 0 | 0 |
| Gauss 4D $L=2$, $M=1$, full-torus coarse | 17 | 1 | 0 | 1 | 0 | 0 | 0 |
| Gauss 4D $L=2$, $M=2$, full-torus coarse | 18 | 2 | 0 | 2 | 0 | 0 | 0 |
| $Q_8$ law, even/odd (central) split | 64/9 | 4 | 0 | 4 | 0 | 0 | 0 |
| $Q_8$ law, half-group split | 64/9 | 64/9 | 9/25 | 64/9 | 9/10 | 1.44 | 5.76 |
| Gauss 2D $4\times4$, $M=1$, parity half-split | 5 | 5 | 16/25 | 5 | 16/5 | 5.12 | 40.96 |
| Gauss 4D $L=2$, $M=1$, parity half-split | 9 | 9 | 64/81 | 9 | 64/9 | 6.3210 | 50.5679 |

($n_{\rm coarse}$ is the number of coarse variables in the testbed; $Q_8$ law: $\nu(1)=1/2,\nu(-1)=1/8$, other six elements $1/16$; $T$ is left convolution by $\mu=\nu*\tilde\nu$; $M$ is the Gaussian mass parameter in $K=MI+\Delta$; covariance $T=K^{-1}$.)

Findings (`PROVED` for these finite blocks; **testbed only**):

1. **Inequalities verified exactly:** every row satisfies $\beta\le\beta_0/(1-\kappa)$ and $\delta^2\le\alpha\beta\kappa$ in certified interval arithmetic (22 PASS in S6). Several rows are strict ($\delta^2<\alpha\beta\kappa$): e.g. 1D $M=1$ has $1/2<5\cdot3\cdot1/8=15/8$; 4D parity has $64/9<9\cdot9\cdot64/81=64$; $Q_8$ half-split has $9/10<64/9\cdot64/9\cdot9/25=4096/225$. Scalar attainer rows saturate both identities.
2. **Block-spin Gaussian toy models are not Wilson instances and fail $(M1)/(M3)$:** in symmetric block-spin splits, $\beta_0=1/\lambda_{\min}(A)$ is dimension-dependent $O(1)$ (3 in 1D, 5 in 2D, 1 in the 4D all-ones case) and $\alpha-1$ grows with dimension (4, 8, 16), not $o(1)$ in $n$; the 1D leakage $\kappa=1/8$ is independent of box size $q$ ($n_{\rm coarse}=4,8$), so $\kappa n^2\to\infty$. Thus plain Gaussian block-spin models satisfy neither a level-uniform $n^{-2}$ nor a fixed-margin hypothesis at $K_1=O(1)$.
3. **Fixed translation-invariant halves are sharp finite separators:** parity-half splits of translation-invariant Gaussian fields have $\kappa=16/25$ (2D) and $64/81$ (4D), and the $Q_8$ half-group split has $\kappa=9/25$; all have $\beta_0,\alpha=O(1)\gg1+K_0/n$. Translation invariance/Gaussianity/finite-group convolution alone cannot imply $\kappa\le K_1/n^2$ or $(M1)$-$(M3)$; any proof must use Wilson-specific coarse/fine structure (or a restriction to genuine block-spin observables and their estimates). The symmetric block-spin testbeds where $C=0$ make Gram trivially hold but with $\beta_0$ far exceeding $1+K_0/n$, so they do not support any toy-to-Wilson claim either.
4. **No toy-to-Wilson leak:** none of these matrices is an actual 4D $SU(2)$ Wilson measure/operator; they are exact finite instances of the abstract block hypotheses used to test sharpness, scope, and separators.

## 6. Seed-constant and toy-to-Wilson scope audit

| Seed claim | Verdict | Evidence |
|---|---|---|
| earlier report Cor. 8: $K_1^{**}(2,0)=2.0834488640\ldots$ ($p=2$) | confirmed | exact bracket $[2.0834,2.0835]$; threshold tests |
| $n_0=4$ scaling $8.3337954\ldots$; $n_0^p$ scaling | confirmed; strengthened to exact factorization via $y_p(a)$ | S2.g, S2.h |
| $p=2$ $(0,1,2,0)$: $\log\Gamma=0.67765802\ldots$, $\Phi=0.2539024\ldots$ | confirmed | certified brackets in §2 |
| $p=2$ $K_1=2.5$: $m^*=1.115642\ldots$, $\Phi=0.0761577\ldots$ | confirmed | certified brackets in §2 |
| Leading $n^{-2}$ threshold $3/2$ vs old lossy $3/8$ | confirmed ($4\times$) | exact $3n_0^2(1-a)^2/(8(1+a))$ and $/32$ |
| earlier report Cor. 6 ($p=1$): $0.5941737946$, $a=0.25:0.2558078$, $a=0.5:0.0907097$ | confirmed | certified brackets in §2 |
| earlier report $K_0$ factorization $G_0(1,2)=2.3842310\ldots$ | confirmed | ratio test S3.h |
| earlier report vanishing-margin values $3.0202,3.0002,3.000002$ | confirmed; extended to exact $p=2$ identity | $1+uK_1n^2/(n^2-K_1)$ |
| Fixed-margin (M3) phase curve / boundary | **new certified table** | S4 (admissible window $K_1<n_0^p$, $\theta$-scaling, $m^*(K_1)$) |
| Actual-Wilson $(M1)$-$(M4)$, $(H1)$, diagonal limit, mass gap | `OPEN` (unchanged) | all seeds; zero actual-Wilson proof |
| Toy Gaussian/block-spin or finite-group testbeds as Wilson evidence | **no support; separator** | §5 rows; $\beta_0=O(1)$ or $\kappa\ge9/25$; testbed only |

**Precise scope of Cor. 102 consumer claim (`PROVED-CONDITIONAL`):** if $(H1)$ $BP(n_0,1/2)$ and level-uniform $(M1)$-$(M4)$ hold on every rung with constants $0\le a$, $K_0,K_1\ge0$, $K_1<n_0^p$, then Cor. 102 yields $BP(n_k,\Phi_{\max})$ and gap constants as in §2. The missing Wilson estimates are exactly the same as at seed: no all-$f$ upper bound $\beta_0\le1+K_0/n$; no operator-norm $\kappa\le K_1/n^p$; no uniform fixed margin $\alpha\le1+a$ on intermediate laws; no all-tori $(H1)$/regularity. This report neither closes nor weakens them; it pins the exact constants, the admissibility window $K_1<n_0^p$, the exact fixed-margin cost, and explicit sharpness/counterexample testbeds.

## 7. Files, reproducibility, credit

- `CLAIM.md` - claim/lane/method record (C07-L3 primary, C07-L7 secondary).
- `checks.py` - pure Python 3 stdlib, deterministic, reads no files; outward-rounded dyadic interval arithmetic (`exp`, `log`, series/products) plus exact `Fraction` block identities and exact rational PSD/eigenvalue certificates. Run `python3 checks.py > checks.log`; expected **TOTAL PASS=143 FAIL=0**.
- `checks.log` - captured run.
- `REPORT.md` - this report (Integrator card + full checks).
- Prior seeds read-only: C12/C14 dossiers and reports listed in the Integrator card; all constants re-derived independently here, no files copied. No external papers/repositories used; no unlicensed material reproduced.

## 8. Label ledger

- `PROVED`: threshold factorization $q(1-a)=1\iff yS_M(y)=(1-a)/2$; exact scaling $n_0^p$ and $\theta$ invariance; scalar attainer identities and saturation; exact vanishing-margin identity; exact testbed invariant matrices where identified (e.g. $Q_8$ half-split $64/9,9/25,9/10$; 2D parity $5,16/25,16/5$; 4D parity $9,64/81,64/9$; 1D $5,3,1/8,1/2$ and $6,4,1/15,1/3$).
- `PROVED` + certified rational interval brackets (`NUMERICAL` decimals): $y_p(a)$, $K_1^{**}(n_0,a)$, $m^*$, $\log\Gamma$, $\Phi_{\max}$, testbed invariants.
- `COUNTEREXAMPLE`: vanishing-margin $n^{-2}$ family $C_B^{\min}=1+2n^2/(n^2-1)$; translation-invariant parity/half-group finite testbed splittings violating any uniform small-constant $(M1)$-$(M3)$ reading.
- `PROVED-CONDITIONAL`: Cor. 102 propagation with $\Phi_{\max}$, $m_*$, $m_*^{\rm imp}$ under named $(H1),(M1)$-$(M4)$.
- `OPEN`: actual 4D $SU(2)$ Wilson $(M1)$-$(M4)$, $(H1)$ on all tori, diagonal-limit/regularity, mass gap, continuum existence, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
