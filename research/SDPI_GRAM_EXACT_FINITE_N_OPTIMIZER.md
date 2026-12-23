# report - Exact finite-`n` sharp SDPI Gram optimizer, certified tables, and `C_A^0=1` obstruction

**Slot:** report (Campaign C12, Computation/Certification 4) · **Date:** 2026-12-23 IST

**Labels (stated once):** `PROVED` (exact finite-dimensional algebra, exact product identities, certified interval inequalities), `PROVED-CONDITIONAL` (SDPI/Cor. 102 consumer chain on named open Wilson inputs), `COUNTEREXAMPLE` (abstract scalar-block family at `C_A^0=1`; finite-`n` misclassification by the leading optimizer), `OPEN` (all actual 4D SU(2) Wilson/intermediate-law inputs). No `NUMERICAL`-only value is used for the certified table.

---

## 0. Verdict at a glance

1. **Exact finite-`n` sharp optimizer theorem (`PROVED`).** For the sharp block closure of report (`δ²≤αβκ`, `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, `r=u/m`, `u=1+a+m`) along a dyadic tower `n_j=2^j n_0`, the exact product is
   \[
   \Gamma(t)=\prod_{j\ge0}\Bigl(1+\frac{x}{2^j}\Bigr)\frac{1+\frac{y/t}{2^j}}{1-\frac{y}{2^j}}
   =(-x;\tfrac12)_\infty\frac{(-y/t;\tfrac12)_\infty}{(y;\tfrac12)_\infty},
   \qquad x=\frac{K_0}{n_0},\ y=\frac{K_1}{n_0},\ t=\frac{m}{1+a},
   \]
   and the exact finite-`n` objective is `V(t)=\min(1/2,1/(u_0(1+t)))/\Gamma(t)`, `u_0=1+a`. Its maximizer is characterized by the strictly monotone scalar equation
   \[
   f(t;y):=\sum_{j\ge0}\frac{y}{2^j t+y}-\frac{t}{1+t}=0
   \]
   when `a≥1` or `f(t_b;y)>0` (`t_b=(1-a)/u_0`), and is the boundary `t_b` (`u=2`) otherwise. This removes the leading-exponent approximation used in report and gives the exact switch threshold `z_*(a)` of `H(z)=\sum_{j\ge0}z/(2^j+z)=(1-a)/2`, with explicit bracket
   \[
   \frac{1-a}{4}<z_*(a)\le \frac{3-\sqrt{3+6a}}{4}\quad(0\le a<1),
   \]
   hence `K_1^{*,\mathrm{fin}}=(1-a)n_0z_*(a)/(1+a) > K_1^{*,\mathrm{lead}}=n_0(1-a)^2/[4(1+a)]` strictly. At `(n_0,a)=(2,0)`, `K_1^{*,\mathrm{fin}}\in[0.594173794564,0.594173794564]` (bracket width `1.4×10^{-17}`) versus leading `1/2`.

2. **Certified exact-product computation (`PROVED`).** Pure-stdlib outward-rounded fixed-point interval arithmetic (`fixlib.py`, scale `2^150`) plus exact `Fraction` algebra (`sharp_opt.py`) certifies the table `certified_table.csv` and **44 PASS / 0 FAIL** in `checks.log`. At the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`:
   \[
   t_*=1.400063625031\ldots,\quad m_*=t_*,\quad u_*=2.400063625031\ldots,
   \]
   \[
   \log\Gamma\in[1.8852323865068,1.8852323865068],\quad
   \varpi_{\max}\in[0.06324573187181,0.06324573187181],
   \]
   with interval widths `7.3×10^{-17}` (`t`), `3.0×10^{-17}` (`logΓ`), `3.8×10^{-18}` (`varpi`). This rigorously certifies the value `0.0632457…` quoted numerically by report, improves report's certified benchmark lower bound `0.02575` by `2.456×`, and attains `83.5%` of report's non-certified leading objective `e^{-\varphi}/\varphi^2=0.0757393…`. The exact q-Pochhammer identity is also verified by exact finite `Fraction` products (30 levels, 3 rational parameter sets).

3. **Exact scalar-block obstruction at `C_A^0=1` (`COUNTEREXAMPLE`, abstract blocks).** For `n>K_1>0`, take scalar blocks with `A=B_c=1`, `\alpha_n=n/(n+1)`, `\kappa_n=K_1/n`, `\beta_{0,n}=1` (explicitly `D=1/(\alpha_n(1-\kappa_n))`, `C^2=\kappa_nD`). Equality in the sharp scalar identities forces
   \[
   C_B^{\mathrm{req}}(n)=\beta+\frac{\delta^2}{1-\alpha_n}
   =\frac{n(1+K_1)}{n-K_1}>1+K_1 .
   \]
   Along any dyadic tower the product is at least `(1+K_1)^k\to\infty` exponentially, so **no `C_A^0=1` Gram closure with summable `C_B-1` exists even for this scalar family**. Rational instance `n=3,K_1=9/4`: `(A,C,D,B_c)=(1,2,16/3,1)` has `\alpha=3/4,\kappa=3/4`, exact Gram/Schur threshold `C_B=13=3(1+9/4)/(3-9/4)>13/4`. This is an operator-algebra obstruction to the literal `C_A^0=1` corollary, not a Wilson counterexample.

4. **Audit and errata.** (i) report §0(4) says the product grows "at `pq<1` as a power"; the bound `\exp((K/n_0^p)\sum_{j\le k}j^{-pq})` actually grows as `\exp(\Theta(k^{1-pq})/(1-pq))` (stretched exponential); report states this correctly. (ii) report §2.2 says `c_j/(m+c_j)` is increasing in `m`; it is decreasing (the conclusion that `T` is decreasing still holds). (iii) report `checks.py` contains tautological assertions (`True`, `F(1,100)==F(1,100)`); `sharp_opt.py` replaces them with real checks of every inherited row and the tail bound. (iv) Cor. 102 gap constants: literal `16\varpi/(625e^2\ell)` and repaired `\varpi/(16e^2\ell)` satisfy `m_*^{\rm imp}/m_*^{\rm Cor102}=625/256` exactly (`m_{\rm Cor}/m_{\rm imp}=256/625`), verified.

5. **Consumer status.** All actual-Wilson inputs `(M1)` `\beta_0\le1+K_0/n`, `(M2)` `\kappa\le K_1/n`, `(M3)` `\alpha\le1+a`, `(M4)` tower/tuning uniformity, and coarsest `(H1)` on all tori remain **`OPEN`**. Nothing here proves actual 4D SU(2) Wilson `(H2)`, `BP`, a mass gap, or the Clay problem; the Cor. 102 propagation is `PROVED-CONDITIONAL` on those named inputs plus the consumer regularity hypotheses. No external unlicensed material is used or copied.

---

## 1. Setup and exact finite-`n` sharp optimizer theorem

We use the positive Hilbert-block setup of earlier working reports/report: `T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}>0`, `T_A` the vertical projection, `T_B=\operatorname{diag}(B_c,0)`, and
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,
\]
\[
\beta=\|T^{-1/2}T_BT^{-1/2}\|=\frac{\beta_0}{1-\kappa},\qquad
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2\le\alpha\beta\kappa
\]
(the last is the sharp general-block lemma proved independently in report/166/167 and re-proved in report §3.1). Under the all-`f` inputs at level `n` (`n'=2n`):
\[
\alpha\le u_0:=1+a,\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},\qquad n>K_1,
\]
and for any `m>0`, `u=u_0+m`, `r=u/m=1+u_0/m`, the Gram criterion `(u-\alpha)(C_B-\beta)\ge\delta^2` holds whenever
\[
C_B\ge \beta_0\Bigl(1+\frac{r\kappa}{1-\kappa}\Bigr)
\le \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)=:C_B^*(n).
\tag{1.1}
\]
Equivalently `C_B^*(n)=(1+K_0/n)(1+(r-1)K_1/n)/(1-K_1/n)`, and `n(C_B^*(n)-1)=K_\infty+r(K_0+K_1)K_1/(n-K_1)` with `K_\infty=K_0+rK_1` (report).

Now let `n_j=2^j n_0`, `j\ge0`, with `n_0>K_1`; set
\[
x=\frac{K_0}{n_0},\qquad y=\frac{K_1}{n_0}\in(0,1),\qquad t=\frac{m}{u_0}>0.
\]
For `K_1>0`, the level product is
\[
\Gamma(t)=\prod_{j\ge0}\Bigl(1+\frac{x}{2^j}\Bigr)\Bigl(1+\frac{r y/2^j}{1-y/2^j}\Bigr)
=\prod_{j\ge0}\Bigl(1+\frac{x}{2^j}\Bigr)\frac{1+\frac{y/t}{2^j}}{1-\frac{y}{2^j}},
\tag{1.2}
\]
because `r=1+1/t` gives `1+\frac{ry}{2^j-y}=(2^j+y/t)/(2^j-y)`. In q-Pochhammer notation, with `(z;q)_\infty=\prod_{j\ge0}(1-zq^j)`,
\[
\Gamma(t)=(-x;\tfrac12)_\infty\frac{(-y/t;\tfrac12)_\infty}{(y;\tfrac12)_\infty}.
\tag{1.3}
\]
The Cor. 102 objective is `V(t)=\min(1/2,1/(u_0(1+t)))/\Gamma(t)` (assuming coarsest `(H1)` with `\varpi_0=1/2`; for general `\varpi_0\le1/2`, replace `1/2` by `\varpi_0`, which only clips the boundary branch).

**Theorem 1 (`PROVED`, exact finite-`n` optimizer and switch).**
1. *Stationarity.* For `y>0`, `f(t;y)=\sum_{j\ge0}y/(2^j t+y)-t/(1+t)` is strictly decreasing on `(0,\infty)`, with `\lim_{t\downarrow0}f=+\infty` and `\lim_{t\to\infty}f=-1`. Hence it has a unique zero `t_*(y)>0`, continuous and strictly increasing in `y`.
2. *Global maximizer.* If `a\ge1` or (`a<1` and `f(t_b;y)\ge0`, `t_b=(1-a)/u_0`), the unique maximizer of `V` is `t_*(y)` (interior, `u^*=u_0(1+t_*)>2`). If `a<1` and `f(t_b;y)\le0`, the unique maximizer is `t_b` (boundary, `u^*=2`).
3. *Exact switch threshold.* For `a\in[0,1)`, let `H(z)=\sum_{j\ge0}z/(2^j+z)`, strictly increasing in `z>0`, and let `z_*(a)` be the unique root of `H(z)=(1-a)/2`. Then `f(t_b;y)=H(y/t_b)-(1-a)/2`, so the boundary is optimal iff `y\le t_b z_*(a)`, i.e. `K_1\le K_1^{*,\mathrm{fin}}:=(1-a)n_0z_*(a)/u_0`. Moreover
   \[
   \frac{1-a}{4}<z_*(a)\le\frac{3-\sqrt{3+6a}}4,\qquad a\in[0,1),
   \tag{1.4}
   \]
   so `K_1^{*,\mathrm{fin}}>K_1^{*,\mathrm{lead}}:=n_0(1-a)^2/(4u_0)` strictly.
4. *Value and gap.* At the maximizer, with `\Gamma` from (1.2),
   \[
   \varpi_{\max}=\begin{cases}
   \dfrac{1}{2\Gamma(t_b)},&\text{boundary }(u^*=2),\\[2mm]
   \dfrac{1}{u_0(1+t_*)\Gamma(t_*)},&\text{interior }(u^*=u_0(1+t_*)>2),
   \end{cases}
   \tag{1.5}
   \]
   and Cor. 102 yields, conditionally on `(H1)` and regularity, `BP(n_k,\varpi_{\max})` with repaired gap `m_*^{\rm imp}=\varpi_{\max}/(16e^2\ell)` (literal v7 factor `16\varpi_{\max}/(625e^2\ell)`), `\ell=n_0a_0`.

*Proof.*
- Equation (1.1): `\beta=\beta_0/(1-\kappa)` is exact block Schur inversion. From `\delta^2\le\alpha\beta\kappa` and `\alpha/(u-\alpha)\le u_0/m = r-1`, `\beta+\delta^2/(u-\alpha)\le\beta(1+(r-1)\kappa)\le \beta_0(1+r\kappa)/(1-\kappa)`; use `\beta_0\le1+K_0/n`, and `(1+r\kappa)/(1-\kappa)=1+r\kappa/(1-\kappa)` followed by monotonicity in `\kappa\le K_1/n`. This gives `(1+K_0/n)(1+rK_1/(n-K_1))`.
- Equation (1.2): substitute `n_j=2^j n_0`, `r=1+1/t`; the algebra `1+ry/(2^j-y)=1+\frac{y}{t2^j}` divided by `1-y/2^j` is exact. (1.3) is the definition of `(z;1/2)_\infty`.
- Monotonicity: each `y/(2^j t+y)` is strictly decreasing in `t`, and `t/(1+t)` is strictly increasing; limits follow because for fixed small `t`, `2^{-j}\ll t` for infinitely many `j` gives terms `\to1`, while as `t\to\infty`, `\sum_j y/(2^j t+y)\sim (2y/t)\to0`.
- Derivative: `\frac{d}{dt}\log\Gamma(t)=\sum_j \frac{d}{dt}\log(1+\frac{y}{t2^j}) =-\sum_j \frac{1}{t}\frac{y}{2^j t+y}`. For `u=u_0(1+t)>2`, `\frac{d}{dt}\log V(t)=-1/(1+t)+\frac1t\sum_j\frac{y}{2^j t+y}=\frac1t f(t;y)`. For `u<2`, `V=1/(2\Gamma)`, so `\frac{d}{dt}\log V=\frac1t\sum_j\frac{y}{2^j t+y}>0`; hence `V` is strictly increasing on `(0,t_b]`. If `f(t_b)\le0`, `f<0` on `(t_b,\infty)` and the boundary is the unique global max; if `f(t_b)>0`, the unique root `t_*>t_b` is the unique global max. If `a\ge1`, no `u<2` region exists and the same derivative argument applies on all `t>0`.
- Threshold: `z=y/t_b` gives `y/(2^j t_b+y)=z/(2^j+z)` and `t_b/(1+t_b)=(1-a)/2`. Since `H(z)<\sum_j z/2^j=2z`, at `z=(1-a)/4` we get `H(z)<(1-a)/2`, giving the strict lower bound. For `j\ge0`, `\frac{z}{2^j+z}=\frac{z}{2^j}-\frac{z^2}{2^j(2^j+z)}\ge\frac{z}{2^j}-\frac{z^2}{4^j}`, hence `H(z)\ge2z-\frac43z^2`. At `z_u=(3-\sqrt{3+6a})/4`, `2z_u-\frac43z_u^2=(1-a)/2`, so `H(z_u)\ge(1-a)/2` and the upper bound follows (with `H` strictly increasing). Since `H(z)<2z` strictly for `z>0`, `z_*(a)>(1-a)/4`, giving the strict inequality `K_1^{*,\mathrm{fin}}>K_1^{*,\mathrm{lead}}`.
- (1.5) is definition of `V(t)` at the unique maximizer; Cor. 102 propagation is the quoted conditional theorem of CUBE_AUDIT §2.8 / report §4.2. ∎

**Remark 1.1 (leading vs exact).** The leading-exponent optimization of report maximizes `\min(1/2,1/u)e^{-2K_\infty/n_0}`, which replaces `\sum_j y/(2^jt+y)` by its `t\to\infty` linearization `2y/t`; this is why its switch threshold is the strict lower bound `K_1^{*,\mathrm{lead}}`. At `(n_0,a)=(2,0)` the leading threshold is `1/2` while the exact threshold is `2z_*(0)\approx0.594173794564`; at `K_1=0.55` the leading formula declares interior (`0.55>0.5`) while the exact optimizer is boundary `m=1,u=2` (certified in `checks.log` §B/C). The leading optimizer's value is accurate for large `n_0` but is not the finite-`n` optimum; all finite-`n` certified values here use Theorem 1.

---

## 2. Certified interval algorithm and results

**Algorithm (`fixlib.py`, `sharp_opt.py`).**
- `fixlib.Fx(lo,hi)` represents `[lo/2^{150},hi/2^{150}]` with integer endpoints and outward-rounded `+,-,\times,/,\sqrt{\cdot}`. `ln` uses reduced `\ln r=2\operatorname{atanh}((r-1)/(r+1))` with `r\in[1,2)` and tail `\le 2t^{2N+1}/((2N+1)(1-t^2))`; `exp` uses scaling `r/2^s\in(0,1/2]`, Taylor partial sums, tail `\le2` times the first omitted term, and repeated squaring. All error bounds are explicit in `fixlib.py`.
- `fx_logGamma(x,y,t_{\rm lo},t_{\rm hi})` evaluates (1.2) rigorously: `J=40` explicit terms plus `j\ge40` tail bounded using `\log(1+z)\in[z-z^2/2,z]` and `-\log(1-w)\in[w+w^2/2,w+w^2/(2(1-w_J))]` summed by exact geometric series (`\sum_{j\ge J}2^{-j}=2^{1-J}`, `\sum_{j\ge J}4^{-j}=\frac43 4^{-J}`). The resulting interval widths at the benchmark are `3.0×10^{-17}` for `logΓ` (dominated by the 38-step rational bisection bracketing `t_*`; the `J=40` tail error is `<10^{-30}`).
- Root brackets: `t_*(y)` is enclosed by rational bisection using the rigorous sign of `f` (partial interval sum plus tail upper `\frac{y}{t}2^{1-J}`, `J=64`); `z_*(a)` similarly for `H(z)-(1-a)/2` (tail bounds `\frac{y}{1+y/2^J}2^{1-J}\le\sum_{j\ge J}\frac{y}{2^j+y}\le y2^{1-J}`). All signs are certified by interval inequalities, not floating point.
- Exact algebra (scalar identities, `C_B^*` identities, q-Pochhammer finite-product identity, scalar counterexample, Cor. 102 ratios, summability sums) is done in `fractions.Fraction` with exact equality checks.

**Certified table.** `certified_table.csv` stores outward-rounded endpoints; the selected summary below displays midpoints only (all intervals have width `<10^{-16}`; the exact intervals are in the CSV and checked in `checks.log`). `m_*^{\rm imp}` is for `\ell=n_0` (`a_0=1`); general `\ell` scales by `n_0/\ell`.

| `K_0` | `K_1` | `n_0` | `a` | regime | `m^*` | `u^*` | `\log\Gamma` | `\varpi_{\max}` | `m_*^{\rm imp}` |
|---:|---:|---:|---:|:---|---:|---:|---:|---:|---:|
| 0 | 0 | 2 | 0 | boundary | 1 | 2 | 0 | 0.5 | 2.1146e-3 |
| 0 | 1/4 | 2 | 0 | boundary | 1 | 2 | 0.501500835 | 0.302810520 | 1.28065e-3 |
| 0 | 1/2 | 2 | 0 | boundary | 1 | 2 | 1.012326459 | 0.181686312 | 7.68393e-4 |
| 0 | 1 | 2 | 0 | interior | 1.400063625 | 2.400063625 | 1.885232387 | 0.063245732 | 2.67481e-4 |
| 1 | 1 | 2 | 0 | interior | 1.400063625 | 2.400063625 | 2.754109039 | 0.026526679 | 1.12187e-4 |
| 0 | 1 | 4 | 0 | boundary | 1 | 2 | 1.012326459 | 0.181686312 | 3.84196e-4 |
| 0 | 2 | 4 | 0 | interior | 1.400063625 | 2.400063625 | 1.885232387 | 0.063245732 | 1.33740e-4 |
| 0 | 1/2 | 2 | 1/2 | interior | 1.346858808 | 2.846858808 | 1.060987069 | 0.121577509 | 5.14179e-4 |
| 0 | 1 | 2 | 1/2 | interior | 2.100095438 | 3.600095438 | 1.885232387 | 0.042163821 | 1.78320e-4 |
| 0 | 1 | 2 | 1 | interior | 2.800127250 | 4.800127250 | 1.885232387 | 0.031622866 | 1.33740e-4 |
| 0 | 0.55 | 2 | 0 | boundary | 1 | 2 | 1.116531023 | 0.163706809 | 6.92353e-4 |

For interior rows, `u^*=u_0(1+t_*)`, so the same `t_*=1.400063625031` at `y=1/2` gives `m^*=u_0t_*` and `u^*=u_0(1+t_*)` (which is why `a=1/2,1` rows share the same `t_*`). The an earlier working report rigorous bound `\log\Gamma\le2K_\infty/n_0+8rK_1^2/(3n_0^2)` holds at every table row (checked with interval containment; flagged `old_bound_ok=True`), but the exact-product interval is much sharper: at the benchmark it gives `\varpi\ge0.063245731871` versus the bound-based certified `0.02575` at the leading `m=\varphi` (and versus `0.0287` if the bound is evaluated at the exact optimizer).

**Exact switch thresholds (`checks.log` §B).** Certified brackets:
- `a=0`: `z_*(0)\in[0.297086897281876,0.297086897281876]` (width `7.3×10^{-18}`), explicit bracket `(0.25,0.316987298108]`; `K_1^{*,\mathrm{fin}}=2z_*(0)\in[0.594173794564,0.594173794564]` at `n_0=2`.
- `a=1/2`: `z_*(1/2)\in[0.136064483794997,0.136064483794997]`, explicit bracket `(0.125,0.137627564304]`.
- `a=1/4,3/4`: explicit brackets verified (`0.1875<z_*<0.21966991411`, `0.0625<z_*<0.06534680312`).

---

## 3. Exact `C_A^0=1` obstruction (`COUNTEREXAMPLE`, abstract scalar blocks)

For `n>K_1>0`, define
\[
A=1,\quad B_c=1,\quad \alpha_n=\frac{n}{n+1}=1-\frac1{n+1},\quad
\kappa_n=\frac{K_1}{n},\quad
D=\frac1{\alpha_n(1-\kappa_n)},\quad C=\sqrt{\kappa_nD}>0.
\tag{3.1}
\]
Then `S=A-C^2/D=\alpha_n(1-\kappa_n)` and exact scalar identities give
\[
\alpha=\frac{A}{DS}=\frac{n}{n+1},\quad
\beta_0=\frac{B_c}{A}=1,\quad
\kappa=\frac{C^2}{AD}=\frac{K_1}{n},\quad
\beta=\frac{B_c}{S}=\frac{n}{n-K_1},
\]
\[
\delta^2=\alpha\beta\kappa=\frac{K_1n}{(n+1)(n-K_1)}.
\]
Since `C_A^0=1`, the only possible margin in `\alpha\le1-m` is `m=1-\alpha=1/(n+1)`; the Gram criterion needs
\[
C_B\ge \beta+\frac{\delta^2}{1-\alpha}
=\frac{n}{n-K_1}+\frac{K_1n}{n-K_1}
=\frac{n(1+K_1)}{n-K_1}=1+K_1+\frac{K_1(1+K_1)}{n-K_1}>1+K_1.
\tag{3.2}
\]
For scalar blocks the exact Schur threshold equals the Gram threshold (checked exactly in `checks.log` §A), so (3.2) is not a Gram artifact. Along any tower `n_j\to\infty` the product of required `C_B` is `>\prod(1+K_1)=(1+K_1)^k\to\infty`; hence no `C_A^0=1` closure with `\sum(C_{B,j}-1)<\infty` exists for this admissible scalar family. Exact rational instance: `n=3,K_1=9/4` yields `(\alpha,\kappa,D,C)=(3/4,3/4,16/3,2)` and required `C_B=13>13/4`. (The family is an abstract positive block family; it does not refute actual Wilson `(H2)`, whose `\alpha_n` need not approach `1` in this extremal way.)

---

## 4. Tower summability, Cor. 102 constants, and inherited-constant audit

**Summability.** Exact checks in `checks.log` §E:
- Dyadic `p=1`: for `C_{B,j}\le1+K/n_{j-1}`, `\log\Gamma_k\le K/n_0\sum_{j=0}^{k-1}2^{-j}<2K/n_0`; a 60-level interval product with `K=1,n_0=2` is bounded by `\operatorname{exp}(1)` (verified in `Fx`).
- Polynomial `n_j=n_0(j+1)^q`, `C_{B,j}\le1+K/n_{j-1}^p`: `\log\Gamma_k\le (K/n_0^p)\sum_{j\le k}j^{-pq}`, finite iff `pq>1`; for `s=pq=2`, exact `\sum_{j=1}^{100}j^{-2}\le2-1/100`. At the critical line `pq=1`, the extremal sequence `K=n_0`, `C_{B,j}=1+1/j` has exact product `\prod_{j=1}^{k}(1+1/j)=k+1` (checked `k=100`), so divergence is exact, not only a bound artifact. For `pq<1`, the bound diverges as `\exp(\Theta(k^{1-pq})/(1-pq))` (erratum to report's "as a power"; report correct).
- Cor. 102 constants: literal `m_*=16\varpi/(625e^2\ell)`, repaired `m_*^{\rm imp}=\varpi/(16e^2\ell)`; ratio `m_*^{\rm imp}/m_*^{\rm Cor102}=625/256` and `m_{\rm Cor}/m_{\rm imp}=256/625` exactly. Our certified `mImp` columns use the repaired formula with `\ell=n_0`.

**Audit of inherited table/constants.**
- report row `(K_0,K_1,n_0,a)=(0,0.25,2,0)`: boundary `\log\Gamma=0.501500835`, `\varpi=0.302810520` (matches exact-product sharp value; report robust-2×2 benchmark `0.302811` agrees).
- Row `(0,0.5,2,0)`: boundary `\log\Gamma=1.012326459`, `\varpi=0.181686312`.
- Row `(1,1,2,0)`: interior `t_*=1.400063625`, `\log\Gamma=2.754109039`, `\varpi=0.026526679`; row `(0,1,4,0)`: boundary `\log\Gamma=1.012326459`, `\varpi=0.181686312` (same as `K_1=0.5,n_0=2` because `y=K_1/n_0` and `a=0`; note `n_0=2,K_1=1` has `y=1/2` and is interior).
- Benchmark `(0,1,2,0)`: exact certified `\varpi\in[0.06324573187181,0.06324573187181]`, `\log\Gamma\in[1.8852323865068,1.8852323865068]`, `m_*=1.400063625031`; agrees with report's numerical report `0.06324573`, `\log\Gamma\approx1.885`. At leading `m=\varphi`, exact product value `\varpi=0.062779085747` (matches report's `0.06277909`); report's certified lower bound `0.02575` came from plugging `m=\varphi` into the coarse tail bound (with `\min(1/2,1/\varphi^2)=1/\varphi^2`), not from the exact optimum.
- Tautological checks in report `checks.py` (lines asserting `True` or `F(1,100)==F(1,100)`) are not relied on here; `sharp_opt.py` supplies real exact/interval assertions.

---

## 5. Consumer bridge to C12 / Cor. 102

- Any future proof of the all-`f` Wilson inputs `(M1)` `\beta_0\le1+K_0/n`, `(M2)` `\kappa\le K_1/n` (or `K_1/n^2` with the no-margin form), `(M3)` `\alpha\le1+a` at all tower levels, and `(M4)` uniformity can feed `(K_0,K_1,a,n_0)` directly into Theorem 1; the certified table and `sharp_opt.py` output the exact finite-`n` `\varpi_{\max}`, `\Gamma`, and gap constants with no leading-exponent or coarse-tail loss beyond the declared interval rounding.
- The exact switch threshold `K_1^{*,\mathrm{fin}}` (with explicit bracket (1.4)) is the correct finite-`n` budget target for `(M2)`; the leading threshold `K_1^{*,\mathrm{lead}}` understates it by up to `\sim O(1/n_0)` (`0.59417` vs `0.5` at `n_0=2,a=0`). In the other direction, the `C_A^0=1` obstruction (3.2) shows that a proof route insisting on `C_A^0=1` cannot work with summable `C_B-1` even for the scalar extremizer class; a fixed margin `a>0,m>0` is structurally needed in the literal Gram proof.
- Conditional consumer chain: `(M1)-(M4)+(H1)+(cor:102 regularity)` `\Rightarrow` diagonal `(H2)` with `C_A=u^*`, `C_B=C_B^*(n_{j-1})`, `\Gamma<\infty` `\Rightarrow` `BP(n_k,\varpi_{\max})` `\Rightarrow` gap `m_*=16\varpi_{\max}/(625e^2\ell)` (or repaired `\varpi_{\max}/(16e^2\ell)`). All Wilson inputs and `(H1)` on all tori remain `OPEN`; `(H1)` is available only on the quoted strong-coupling diagonal window Cor. 166, and intermediate non-Wilson laws have no estimates.

---

## 6. Files and reproducibility

All in `the working archive`, pure Python 3 stdlib, deterministic, no shared-file edits, no external downloads:
- `REPORT.md` - this report.
- `fixlib.py` - outward-rounded fixed-point interval arithmetic (`PREC=150`), rigorous `ln`, `exp`, `sqrt`, `fx_logGamma`, scalar sign/root helpers.
- `sharp_opt.py` - exact `Fraction` identities, Theorem 1 certification (root brackets `t_*`, threshold `z_*`), certified optimizer table, scalar-block obstruction, summability/Cor. 102 checks, inherited-table audit; **44 PASS / 0 FAIL**.
- `checks.log` - captured output (`python3 sharp_opt.py > checks.log 2>&1`, exit 0).
- `certified_table.csv` - outward-rounded table endpoints for all rows.

Reproduce: `cd the working archive && python3 sharp_opt.py`.

**Exact labels.** `PROVED`: Theorem 1 finite-`n` optimizer/threshold algebra; q-Pochhammer identity (1.2)-(1.3); certified interval/table claims; exact scalar identities; summability identities; Cor. 102 arithmetic. `PROVED-CONDITIONAL`: propagation `(M1)-(M4)+(H1)+regularity \Rightarrow` Cor. 102 gap via Theorem 1. `COUNTEREXAMPLE`: scalar-block `C_A^0=1` obstruction (3.1)-(3.2); finite-`n` misclassification at `K_1=0.55,n_0=2,a=0` by the leading optimizer. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` on all tori, intermediate non-Wilson laws, actual mass gap/existence. No actual 4D SU(2) Wilson theorem or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
