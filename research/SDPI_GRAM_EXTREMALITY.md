# Sharp SDPI Gram extremality, exact-product Cor. 102 constants, and the mass-gap routeI consumer bridge

**Slot:** report (Campaign C12, B1 Bridge/Consumer 1) · **Wave:** report · **Date:** 2026-12-23
**Scope:** analytic SDPI/Gram chain on the mass-gap routeI side, exact Hilbert-space algebra, certified rational arithmetic for its consumer constants, and explicit conditional bridge to Cor. 102. No actual 4D SU(2) Wilson estimate is claimed; labels are stated once at the end.

---

## 0. Verdict at a glance

1. **Sharp block extremality (`PROVED`).** For every positive block operator `T=[[A,C],[C*,D]]` and `T_B=diag(B_c,0)`, with the SDPI invariants
   \[
   \alpha=\|(T^{-1})_{vv}\|,\quad
   \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
   \kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,
   \]
   the exact Schur frontier `C_B^{\mathrm{exact}}(u)=\lambda_{\max}(T_B,T-T_A/u)` satisfies, for every `u>\bar\alpha`,
   \[
   \sup_{\alpha\le\bar\alpha,\ \beta_0\le\bar\beta_0,\ \kappa\le\bar\kappa}
   C_B^{\mathrm{exact}}(u)
   =\bar\beta_0\left(1+\frac{r\bar\kappa}{1-\bar\kappa}\right),\qquad
   r=\frac{u}{u-\bar\alpha}>1.
   \tag{A}
   \]
   The maximum is attained, not only approached, by an explicit scalar `2x2` block. Taking `\bar\alpha=1+a`, `u=1+a+m`, `\bar\beta_0=1+K_0/n`, `\bar\kappa=K_1/n` recovers the sharp closure
   \[
   C_B^*(n)=\left(1+\frac{K_0}{n}\right)\left(1+\frac{rK_1}{n-K_1}\right),\qquad n>K_1,
   \tag{0.1}
   \]
   of report and proves it is the **exact optimal scalar closure obtainable from the three invariants `(\alpha,\beta_0,\kappa)` alone** (Gram is lossless in this invariant class). Any further improvement for actual Wilson must use Wilson-specific relations beyond these invariants, or improve the analytic bounds on `K_0,K_1,a`.

2. **Exact-product optimizer for the sharp closure (`PROVED` + certified computation).** On the dyadic tower `n_j=2^j n_0`, the exact tower product for (0.1) is
   \[
   \Gamma_\infty(m)=\prod_{j\ge0}\left(1+\frac{K_0}{n_j}\right)
   \left(1+\frac{rK_1}{n_j-K_1}\right),\qquad r=1+\frac{u_0}{m},\ u_0=1+a,\ m=u-u_0>0.
   \tag{0.2}
   \]
   - `\log\Gamma_\infty(m)` is strictly decreasing in `m` (for fixed `a,K_0,K_1`); the interior objective `\varpi(m)=\min(1/2,1/(u_0+m))e^{-\Gamma_\infty(m)}` is strictly unimodal with unique stationary point solving
     \[
     \sum_{j\ge0}\frac{u_0K_1}{m(mn_j+u_0K_1)}=\frac{1}{u_0+m},
     \qquad
     m^*=u_0 s_*(K_1/n_0)\quad\text{in the interior},
     \tag{0.3}
     \]
     so `m^*` is independent of `K_0` and, in the interior regime, `m^*/u_0` depends only on `K_1/n_0`.
   - Exact boundary threshold at `a=0`: `u=2` (`m=1`) is optimal iff
     \[
     \sum_{j\ge0}\frac{x}{2^j+x}\le\frac12,\qquad x=K_1/n_0,
     \tag{0.4}
     \]
     whose unique root is `x_*=0.297086897281876…` (certified rational bracket in `checks.py`). This is strictly above the leading-exponent threshold `1/4` of report (`18.8%` larger in `x`).
   - Exact q-Pochhammer form:
     \[
     \Gamma_\infty(m)
     =\left(-\frac{K_0}{n_0};\frac12\right)_\infty
      \frac{\left(-\frac{u_0K_1}{mn_0};\frac12\right)_\infty}
           {\left(\frac{K_1}{n_0};\frac12\right)_\infty}.
     \tag{0.5}
     \]
   - At the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)` the certified exact-product optimum is
     \[
     m^*\in[1.4000636,1.4000637],\quad
     u^*\in[2.4000636,2.4000637],\quad
     \Gamma_\infty\in[6.587885,6.587886],
     \]
     \[
     \varpi^*\in[0.0632457,0.0632458],\qquad
     m_*^{\mathrm{Cor}102}(\ell=2)\in[1.0955\times10^{-4},1.0957\times10^{-4}],\quad
     m_*^{\mathrm{imp}}(\ell=2)\in[2.6747\times10^{-4},2.6749\times10^{-4}].
     \]
     This is `2.456×` the rigorous `0.02575` lower bound obtained in report from the leading-exponent optimizer `m=\varphi` (and remains below the uncertified leading objective `0.0757393`, as it must). Full certified intervals are in `checks.log`.

3. **Sharp `n^{-2}` leakage branch (`PROVED` + certified).** If the cross-leakage hypothesis is `\kappa\le L/n^2` (the direct-M2/fibre-margin scale `L=\alpha_DK_W/4`), the same sharp block algebra gives
   \[
   C_B^*(n)=\left(1+\frac{K_0}{n}\right)\left(1+\frac{rL}{n^2-L}\right),
   \qquad
   \Gamma_\infty^{(2)}(m)=\left(-\frac{K_0}{n_0};\frac12\right)_\infty
      \frac{\left(-\frac{u_0L}{mn_0^2};\frac14\right)_\infty}
           {\left(\frac{L}{n_0^2};\frac14\right)_\infty}.
   \tag{0.6}
   \]
   Stationarity is (0.3) with `n_j^2` replacing `n_j`; the `a=0` boundary threshold solves
   `\sum_{j\ge0} y/(4^j+y)=1/2`, `y=L/n_0^2`, with certified root `y_*=0.520862215997826…`, compared with the sharp leading value `3/8=0.375` and the older lossy report leading value `3/32` (a factor `5.56×` in `y`). Certified row values: at `(K_0,L,n_0,a)=(0,1,2,0)`, boundary `m=1,u=2`, `\varpi\in[0.25390,0.25391]`; at `(0,3,2,0)` interior `m\in[1.2469,1.2470]`, `\varpi\in[0.04382,0.04383]`.

4. **Cor. 102 consumer obstruction and bridge (`PROVED` arithmetic; `PROVED-CONDITIONAL` for Wilson).** With `(H1)` coarse `BP(n_0,\varpi_0)` and `(H2)` split constants `C_{A,j}\le u`, `\prod_{i=j}^kC_{B,i}\le\Gamma`, Cor. 102 yields `BP(n_k,\varpi)`, `\varpi=\min(1/2,1/u)/\Gamma`, and the literal/repaired continuum gap constants
   \[
   m_*^{\mathrm{Cor}102}=\frac{16\varpi}{625e^2\ell},\qquad
   m_*^{\mathrm{imp}}=\frac{\varpi}{16e^2\ell},\qquad
   \frac{m_*^{\mathrm{imp}}}{m_*^{\mathrm{Cor}102}}=\frac{625}{256}=2.44140625.
   \tag{0.7}
   \]
   Since `\varpi\le1/2` always, literal Cor. 102 can never reach the Smith direct-chain constant `\log(3425/3416)/\ell`:
   \[
   \frac{8}{625e^2}=0.0017322916\ldots<\log\frac{3425}{3416}=0.0026311958\ldots
   \tag{0.8}
   \]
   (certified exact rational bracket in `checks.py`; ratio `1.5189`). The repaired constant can: `1/(32e^2)=0.0042292276\ldots>\log(3425/3416)` (`1.607×`). At the benchmark `(0,1,2,0)`, `\ell m_*^{\mathrm{imp}}=5.3496\times10^{-4}` is `4.918×` below Smith’s direct-chain constant; this is a comparison of distinct consumer bounds, not a proof of `E`. This isolates the exact consumer-level constant gap: literal Cor. 102 loses a scale-independent factor even at ideal product-Haar inputs.

---

## 1. Theorem A: exact sharpness of the SDPI Gram closure

### 1.1 Block identities

Let `H=H_c\oplus H_v`, `T=[[A,C],[C^*,D]]\succ0`, `S=A-CD^{-1}C^*\succ0`, `T_A=\mathrm{diag}(0,I_v)`, `T_B=\mathrm{diag}(B_c,0)`. Put
`K_A=C^*A^{-1}C`, `M=D^{-1/2}K_AD^{-1/2}`. Then (`report/175`, exact)
\[
\alpha=\|D^{-1/2}(I-M)^{-1}D^{-1/2}\|,\quad
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|=\frac{\beta_0}{1-\kappa},\quad
\kappa=\|M\|,
\]
and for the cross block (`T_AT^{-1}T_B^{1/2}`)
\[
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2
=\lambda_{\max}(B_c^{1/2}S^{-1}CD^{-2}C^*S^{-1}B_c^{1/2})
\le\alpha\beta\kappa.
\tag{1.1}
\]
The exact Schur criterion (an earlier working report Theorem 1(a)) is
\[
S(u,C_B)\iff u>\alpha\ \text{ and }\ C_B\ge C_B^{\mathrm{exact}}(u):=\lambda_{\max}(B_c,S-u^{-1}T_A).
\tag{1.2}
\]
The Gram sufficient frontier is `C_B\ge\beta+\delta^2/(u-\alpha)`.

### 1.2 Proof of (A)

For any admissible block with `\alpha\le\bar\alpha<u`, `\beta_0\le\bar\beta_0`, `\kappa\le\bar\kappa<1`, put `m=u-\bar\alpha>0`, `r=u/m`. Since `C_B^{\mathrm{exact}}(u)\le\beta+\delta^2/(u-\alpha)` (the Gram criterion follows from the exact one, or directly from `T-T_A/u\succeq0` and the rank-one comparison), (1.1) gives
\[
C_B^{\mathrm{exact}}(u)\le
\beta_0\left(1+\frac{\alpha}{u-\alpha}\kappa\right)\frac{1}{1-\kappa}
=:F(\alpha,\beta_0,\kappa).
\]
For fixed `\alpha,\kappa`, `F` is increasing in `\beta_0`; `\partial_\alpha(\alpha/(u-\alpha))>0`; and
\[
\partial_\kappa\left(\frac{1+(r-1)\kappa}{1-\kappa}\right)
=\frac{r}{(1-\kappa)^2}>0.
\]
Hence the supremum over the box is at `(\bar\alpha,\bar\beta_0,\bar\kappa)` and equals `\bar\beta_0(1+r\bar\kappa/(1-\bar\kappa))`, proving the upper bound in (A).

For attainment, take any rational `\bar\alpha>0,\bar\beta_0>0,\bar\kappa\in[0,1)` and set
\[
A=\bar\alpha\,\bar\kappa(1-\bar\kappa),\quad C=\bar\kappa,\quad
D=\frac{1}{\bar\alpha(1-\bar\kappa)},\quad B_c=\bar\beta_0 A.
\tag{1.3}
\]
Then `AD-C^2=\bar\kappa(1-\bar\kappa)>0`, `\alpha=A/\Delta=\bar\alpha`, `\beta_0=B_c/A=\bar\beta_0`, `\kappa=C^2/(AD)=\bar\kappa`, `\delta^2=\alpha\beta\kappa`, and the scalar Schur frontier equals the Gram frontier `\beta+\delta^2/(u-\alpha)=F(\bar\alpha,\bar\beta_0,\bar\kappa)`. Thus the bound is exact and attained for every rational admissible triple (`checks.py` §A verifies all identities in exact `Fraction` arithmetic, including the report clean `4x4` strict-gap example). ∎

**Consequence for the analytic chain.** The closure (0.1) cannot be improved by any sharper Hilbert-space inequality that uses only `(\alpha,\beta_0,\kappa)`; scalar blocks saturate every step. Conversely, for any actual measure whose Gram invariants satisfy `(M1)-(M3)` below, (0.1) is the best possible consumer-level closure from those data.

---

## 2. Theorem B: exact-product optimizer on the dyadic tower

### 2.1 Exact product and unimodality

Let `n_j=2^j n_0`, `n_0>K_1`, `u_0=1+a`, `u=u_0+m`, `r=1+u_0/m`. Define
\[
\Gamma_\infty(m)=\prod_{j\ge0}\left(1+\frac{K_0}{n_j}\right)
\left(1+\frac{rK_1}{n_j-K_1}\right)<\infty,\qquad
\varpi(m)=\frac{\min(1/2,1/(u_0+m))}{\Gamma_\infty(m)}.
\tag{2.1}
\]
Convergence follows since each factor is `1+O(2^{-j})`. For `u<2` (`a<1`, `m<1-a`), the multiplier `1/2` is constant and `\Gamma_\infty` is strictly increasing? No: `r=1+u_0/m` decreases, so `\Gamma_\infty` decreases and `\varpi` increases; hence the maximum never lies in `m<1-a`. For `u\ge2`,
\[
\frac{d}{dm}\log\varpi(m)=-\frac{1}{u_0+m}
+\sum_{j\ge0}\frac{u_0K_1}{m(mn_j+u_0K_1)}=:F(m).
\tag{2.2}
\]
Every term of the sum is strictly decreasing in `m`, while `-1/(u_0+m)` is increasing; therefore `F` is strictly decreasing, with `F(m)\to+\infty` as `m\downarrow0` and `F(m)\to-1/m<0` as `m\to\infty`. Hence there is a unique root `m_*`, and `\varpi` is strictly increasing before `m_*` and strictly decreasing after it. If `a<1` and `F(1-a)\le0`, the maximum is at the boundary `m=1-a,u=2`; otherwise it is at `m_*\in(1-a,\infty)` and `u_*=u_0+m_*>2`. This proves (0.3). Writing `m=u_0s` shows `F` depends only on `s` and `K_1/n_0` in the interior, hence the scaling law `m^*=u_0s_*(K_1/n_0)` and `K_0`-independence. The q-Pochhammer identity (0.5) is immediate from `\prod_{j\ge0}(1+xq^j)=(-x;q)_\infty` with `q=1/2`. ∎

### 2.2 Exact boundary threshold

At `a=0`, `u_0=1`, `1-a=1`, `u=2`; the boundary is optimal iff `F(1)\le0`, i.e.
`\sum_j K_1/(n_j+K_1)\le1/2`. Setting `x=K_1/n_0` gives (0.4). The function `S(x)=\sum_j x/(2^j+x)` is continuous and strictly increasing from `0` to `\infty`, so the root `x_*` is unique; exact rational condensation gives `x_*\in[0.29708689,0.29708690]` (`checks.py`). For `a>0`, the boundary condition is
\[
\sum_{j\ge0}\frac{(1+a)K_1}{(1-a)\bigl((1-a)n_j+(1+a)K_1\bigr)}\le\frac12,
\tag{2.3}
\]
which reduces to (0.4) at `a=0`. For `a\ge1` there is no boundary regime (`u_0\ge2`).

### 2.3 Certified rational intervals

`checks.py` evaluates `\log\Gamma_\infty(m)` using exact rational `\operatorname{artanh}` series bounds for every finite factor and explicit rational geometric tail bounds for `j\ge J=50`; the derivative sign, the optimizer bracket (20 exact bisections), and the objective interval (including a rigorous second-derivative maximum correction `M(hi-lo)^2/2`) are all rational. Selected certified rows (exact endpoints and full output in `checks.log`; `\ell=n_0` in the gap columns):

| `(K_0,K_1,n_0,a)` | regime | `m^*` | `u^*` | `\Gamma_\infty` | `\varpi^*` | `\ell m_*^{\mathrm{imp}}` | `\ell m_*^{\mathrm{Cor}102}` |
|---|---|---:|---:|---:|---:|---:|---:|
| `(0,1,2,0)` | interior | `1.4000636-1.4000637` | `2.4000636-2.4000637` | `6.587885-6.587886` | `0.0632457-0.0632458` | `5.3494e-4-5.3498e-4` | `2.1909e-4-2.1912e-4` |
| `(1,1,2,0)` | interior | same | same | `15.70703-15.70705` | `0.0265266-0.0265268` | `2.2437e-4-2.2439e-4` | `9.190e-5-9.191e-5` |
| `(0,1/2,2,0)` | boundary | `1` | `2` | `2.75199-2.75200` | `0.181686-0.181687` | `1.5367e-3-1.5369e-3` | `6.2945e-4-6.2949e-4` |
| `(0,1/4,2,0)` | boundary | `1` | `2` | `1.65119-1.65120` | `0.302810-0.302811` | `2.5613e-3-2.5614e-3` | `1.0490e-3-1.0492e-3` |
| `(0,2,4,0)` | interior (scaled) | `1.4000636-1.4000637` | same | `6.587885-6.587886` | `0.0632457-0.0632458` | `5.3494e-4-5.3498e-4` | `2.1909e-4-2.1912e-4` |
| `(0,1,2,1/2)` | interior | `2.1000954-2.1000955` | `3.6000954-3.6000955` | `6.587885-6.587886` | `0.0421638-0.0421639` | `3.5663e-4-3.5667e-4` | `1.4607e-4-1.4609e-4` |
| `(0,1,2,1)` | interior | `2.8001272-2.8001273` | `4.8001272-4.8001273` | `6.587885-6.587886` | `0.0316228-0.0316229` | `2.6747e-4-2.6749e-4` | `1.0955e-4-1.0957e-4` |

(Certified intervals are rounded outward to the displayed digits; columns give the dimensionless `\ell m` values, and `checks.py` certifies all membership assertions in exact rational arithmetic.)

**Leading vs exact product.** At `(0,1,2,0)`, report’s leading optimizer gives `m=\varphi=1.618034`, `u=\varphi^2=2.618034`, leading objective `e^{-\varphi}/\varphi^2=0.0757393`, and a rigorous tail lower bound `0.02575`. The exact-product optimum is `m^*=1.4000636`, `u^*=2.4000636`, `\Gamma_\infty=6.587885`, `\varpi^*=0.06324573`, giving certified gap rates `3.23×` larger than the old rigorous lower bound on `\varpi` (and `2.456×` in `\varpi`). The leading optimizer overstates the true optimum by `19.8%` in `\varpi` because it drops the `O(K_1^2/n^2)` product correction; both objects must be kept distinct.

---

## 3. Corollary 102 propagation and the consumer obstruction

### 3.1 Exact conditional chain

Assume along a legal dyadic tower `n_j=2^j n_0` (`j=0,\dots,k`), for every `j`:
\[
\text{(M1)}\ \beta_{0,j}\le1+\frac{K_0}{n_{j-1}},\qquad
\text{(M2)}\ \kappa_j\le\frac{K_1}{n_{j-1}}\ \ (\text{or }\le\frac{L}{n_{j-1}^2}),\qquad
\text{(M3)}\ \alpha_j\le1+a,\qquad
\text{(M4)}\ \text{all }K_0,K_1,a\text{ uniform on all intermediate laws }\mu^{(j)}_{k,L}.
\tag{3.1}
\]
Assume also `(H1)` `BP(n_0,\varpi_0)` at the coarsest scale and `n_{j-1}>K_1` (or restart at `n_s` / absorb finitely many initial levels). Choose `u=u_0+m` with `m` realizing the Theorem B optimum for `(K_0,K_1,n_0,a)` (or boundary `u=2`). Theorem A plus (0.1) gives, for every `j`, the split inequality `S(n_j,n_{j-1};u,C_B^*(n_{j-1}))`. Hence
\[
C_{A,j}=u,\qquad \Gamma=\prod_{j\ge0}C_B^*(2^j n_0)=\Gamma_\infty(m),
\]
and Cor. 102 (`One Cube v7`, quoted via `CORE_REDERIVATION`/`CUBE_AUDIT`) gives
\[
BP(n_k,\varpi^*),\qquad \varpi^*=\frac{\min(1/2,1/u^*)}{\Gamma_\infty(m^*)}
=\frac{\min(1/2,1/u^*)}{\Gamma_\infty(m^*)}.
\tag{3.2}
\]
With the separate `v7` diagonal-limit, nontriviality and AC/`Z`-regularity inputs, repaired Theorem A′/B2 gives the continuum spectral gap rates (0.7). For the `n^{-2}` branch use Theorem C (`L` in place of `K_1/n`) and multiply the `K_0` factor by the same q-Pochhammer `(-K_0/n_0;1/2)_\infty`.

### 3.2 Consumer obstruction theorem (`PROVED` arithmetic)

For every legal tower and every choice of `(C_A,\Gamma)`, `\varpi\le1/2`, so literal Cor. 102 obeys
\[
\ell\,m_*^{\mathrm{Cor}102}\le\frac{16}{625e^2}\cdot\frac12
=\frac{8}{625e^2}=0.0017322916\ldots
<\log\frac{3425}{3416}=0.0026311958\ldots.
\tag{3.3}
\]
The first inequality is exact (`\min(1/2,1/C_A)/\Gamma\le1/2`, `\Gamma\ge1`), and the strict second inequality is certified by rational bounds for `e^2` and `\log(3425/3416)` in `checks.py` §D. Thus **no improvement of the Gram/Cor.102 inputs can make the literal `16/625` consumer reach the Smith direct-chain constant at the same `\ell`**. The repaired constant `1/16` has maximum `\varpi=1/2` value `1/(32e^2)=0.0042292276\ldots`, which exceeds Smith’s constant by `1.607×`; at the benchmark the exact-product optimum gives `4.918×` below Smith’s constant. This is an exact consumer-level obstruction (and a warning against comparing distinct gap certificates), not an obstruction to `(H2)` or to the existence-side route.

### 3.3 Budget / frontier arithmetic

For fixed `K_1,n_0,a` in the interior, `K_0` enters only through `G_0(K_0)=\prod_{j\ge0}(1+K_0/n_j)`, independent of `m`. Hence the exact frontier for a target `\varpi_t` is the unique solution of `G_0(K_0)=\varpi^*(K_0=0)/\varpi_t` (strictly increasing in `K_0`). At the benchmark `(K_1,n_0,a)=(1,2,0)` this gives `K_0^{\max}` `=0.24431` for `\varpi_t=0.05`, `=1.38462` for `0.02`, `=1.85019` for `2/137`, and `=2.46340` for `0.01` (bisection on the exact product; compare report’s robust exact frontier `1.4477` at `2/137`). Negative values are unreachable at `K_0\ge0`. No analytic Wilson result currently bounds `(K_0,K_1)` from above with these `1/n` rates.

---

## 4. Consumer bridge: mass-gap route, mass-gap routeI, and C01-C25

### 4.1 Exact implication map (all algebra `PROVED`; Wilson inputs `OPEN`)

| Node | Statement | Role / status |
|---|---|---|
| B0 | `\alpha=\|(T^{-1})_{vv}\|`, `\beta_0,\kappa` as above | SDPI invariants; all-f operator norms `OPEN` for Wilson |
| B1 | **Theorem A:** exact Schur worst case over `(\alpha,\beta_0,\kappa)` equals `\bar\beta_0(1+r\bar\kappa/(1-\bar\kappa))`; scalar `2x2` attains | `PROVED`; upgrades report sharp closure from sufficient to exact in invariant class |
| B2 | **Theorem B/C:** exact-product `\Gamma_\infty`; strict unimodality; q-Pochhammer; boundary thresholds `x_*=0.2970869`, `y_*=0.5208622`; certified `\varpi^*` | `PROVED` + exact-rational certified computation |
| B3 | `(M1)-(M4)` + `(H1)` + `u^*,m^*` ⇒ split `S(n_j,n_{j-1};u^*,C_B^*)` and product `\Gamma_\infty` ⇒ `BP(n_k,\varpi^*)` (Cor. 102) | `PROVED-CONDITIONAL`; actual Wilson inputs `OPEN` |
| B4 | `BP(n_k,\varpi)\Rightarrow BP_loc`; repaired Thm A′/B2 + Def.-44 diagonal limit/nontriviality/regularity ⇒ `m_*^{\mathrm{imp}}=\varpi/(16e^2\ell)`, literal `16\varpi/(625e^2\ell)` | `PROVED-CONDITIONAL` (consumer theorem `QUOTE`); separate inputs `OPEN` |
| B5 | **Consumer obstruction:** `8/(625e^2)<\log(3425/3416)`; literal `16/625` cannot match Smith direct `E`; repaired `1/16` can in principle | `PROVED` arithmetic; scale comparison only, no `E↔(H2)` implication |

### 4.2 Connections to C01-C25

- **C10 (coherence/weighted Gram):** `R_{\rm coh}\le C n'^3` plus uniform fibre margin `\alpha_D\le\alpha_0` gives `\kappa\le\alpha_DC/n'=\alpha_0C/(2n_{j-1})` (report N3). This supplies the `n^{-1}` hypothesis `(M2)` with `K_1=\alpha_0C/2`; feeding Theorem B yields exact Cor.102 constants. If only weighted `(W)` holds, `\kappa\le\alpha_DK_W/(4n_{j-1}^2)` supplies the `n^{-2}` branch of Theorem C with `L=\alpha_DK_0^W/4`.
- **C11 (fibre margin `\alpha_D`, weighted M2):** `\alpha_D` bounds the fibre inverse and upper-bounds `\kappa` via the sharp sandwich `W/\tau\le\kappa\le\alpha_DW`; C11’s uniform `\lambda_{\min}(D_{\rm block})\ge\lambda_0` together with C10’s `(W)` feeds Theorem C. Exact `\alpha_{\rm SDPI}` vs `\alpha_D` distinction (`\alpha_D\le\alpha_{\rm SDPI}\le\alpha_D/(1-\kappa)`, report §2.1) remains load-bearing: a fibre margin alone does not bound `\alpha_{\rm SDPI}` without `\kappa`.
- **C13 (`X_{\rm avg}`/H2/BL):** an independent wall-II route to `(H2)`; `(BL)+(BP_f)` gives `p=1` `\sqrt n` summability fallback (report N8-N9), whereas the SDPI Gram route can reach literal `1/n` summability if `(M1)/(M2)` hold. Neither implies the other; C13’s product-Gaussian and 1D-Ising separators show soft/local arguments alone cannot supply `(M1)/(M2)`.
- **C14 (higher-chaos SDPI):** exact Gaussian/character chaos blocks show truncations are lower bounds; any proof of `(M1)/(M2)` must be an all-chaos/operator-norm upper bound. The sharp cross bound (A) applies to each full block; finite-chaos rational certificates alone do not bound the full operator norm.
- **C22 (SC-W / FT-W wall bridges):** report’s `SC-W*` uses level-uniform `\alpha_j\le u-m`, `\beta_j-1\le K_\beta/n`, `\delta_j^2\le K_\delta/n`; replacing `\delta^2` by the sharp `\alpha\beta\kappa` and the closure (0.1) improves its budget to `K_\infty=K_0+rK_1` and exact product `\Gamma_\infty`, while the finite-group separators and literal `FT-W` counterexamples are unaffected. Actual Wilson `SC-W*/FT-W*` bridges remain `OPEN`.
- **mass-gap route campaigns (C01-C09, C15-C25):** C01-C06 supply alternative mass-gap route inputs (`B°`, principal-box limits, `E`, fixed-box trace, adaptive truncation); C16-C19 supply the existence-side `(O4c)`, `(SI+)`/L10, `c_2^\infty=B_L`, OPE/Ward inputs. Cor. 102’s gap rate is a consumer of `(H2)_diag` and `(H1)`; no result here transfers `E` to `(H2)_diag` or conversely (earlier working reports). C24 can independently replicate the rational certificates; C23 should update the rational SDPI Lean core from the old `/16` closure to Theorem A/B constants.

### 4.3 Missing lemmas and exact obstructions (stated once, no filler)

For actual 4D SU(2) Wilson and its intermediate non-Wilson laws `\mu^{(j)}_{k,L}`:
- `(M1)` all-`f` `\beta_0\le1+K_0/n_{j-1}` with `K_0` uniform in level, torus/aspect, tuning and `j` - `OPEN`.
- `(M2)` all-`f` `\kappa\le K_1/n_{j-1}` (or `L/n_{j-1}^2`) - `OPEN`. No positivity/reflection/locality-only proof can give it: the RP all-to-all Gaussian has persistent `\kappa=675/3619` on legal tori (class counterexample), and v7 Prop. 132(iv) forces `\max(C_A,C_B)\ge(49/64)(bL)^2/n'^2` for local-covariance-decaying coarse-Haar measures.
- `(M3)` fixed margin `\alpha_j\le1+a` (or `C_A^0-m`) uniformly - `OPEN`; at `C_A^0=1` it fails already at `\beta_W=0` since `\alpha(0)\ge n/(n+1)\to1`, and at strong coupling v7 provides only scale-independent `O(\beta_W)`.
- `(M4)` intermediate-law uniformity - `OPEN`; top Wilson estimates do not apply (`Remark 123`). The U(1) Villain tower (`\beta_k=50k`, `L_{0,k}\sim2^{k/2}`) is an exact separator: coarse `BP` holds and fine `BP` fails for all tori, so Cor. 102 forces failure of uniform `(H2)` along that abelian tower; it does not decide SU(2).
- Consumer-side inputs: all-tori `(H1)`, Def.-44 diagonal limit existence/nontriviality, uniform `Z`/AC regularity - `OPEN`; Cor. 166 supplies only the quoted diagonal-window `(H1)`.
- The only actual-Wilson exact window is `\beta_W=0` product Haar (`K_0=K_1=a=0`, `\alpha=1`, `\Gamma_\infty=1`, maximum `\varpi=1/2`, repaired gap `1/(32e^2\ell)`); at small nonzero `\beta_W`, v7 Thm 120 gives a single-top-step `C_A,C_B=1+O(\beta_W)` bound whose naive iteration is non-summable (route obstruction, not a counterexample to `(H2)`).

---

## 5. Red-team audit, examples, and reproducibility

- **No conflict with prior wave:** report’s leading optimizer (`K_1^*=n_0(1-a)^2/[4(1+a)]`, `m=\varphi` at `K_1=1,n_0=2`) is confirmed as the leading-exponent optimum; Theorem B replaces it by the exact-product optimum for finite `n` and proves the boundary threshold strictly larger (`x_*=0.29709` vs `1/4`). report’s robust exact product used the weaker `B`; replacing it by the sharp `C_B^*` (which equals report’s 2×2 sharp branch) is justified for all blocks by Theorem A.
- **Exact rational certificates:** `checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, no external data. It verifies:
  - §A: exact scalar block parametrization (1.3), all invariants, exact Schur=Gram frontier, monotonicity of `F`, and the report clean 4×4 strict-gap block (`1.6<2<573/280`).
  - §B/C: rational artanh bounds/tails for `\log\Gamma_\infty`; derivative sign bracketing; second-derivative maximum correction; certified intervals for all rows of the table; exact rational intervals for `x_*`, `y_*`; boundary/interior assertions.
  - §D: rational bounds proving `8/(625e^2)<\log(3425/3416)` and `1/(32e^2)>\log(3425/3416)`, `625/256`, and target/benchmark arithmetic.
  - `checks.log` records `SUMMARY PASS=79 FAIL=0` (pure stdlib; deterministic; no external data). Run: `python3 checks.py`.
- **Credits / licences:** internal inputs read and credited: report `SDPI_H2`, report `SDPI_GRAM_CLOSE`, report/306/353, report/166/167/175/176/177/183/360/369/398/417, `CORE_REDERIVATION`/`CUBE_AUDIT`/`THEOREM_A_TO_SMITH`, `WALLS_EQUIVALENCE`. External context only, no files copied and no external mathematical input used: One Cube v7 (`2610.00341v7`, CC-BY-4.0, quoted through internal audits), and the report verified survey’s credit baseline (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only/no licence; KITP/Clay statements; adjacent 3D/2D and strong-coupling works as listed there). No unlicensed material copied.
- **Public status:** this report is the public candidate submitted via the release pipeline (`--wave report --slot report`); `the public repository` was not edited by this slot.

---

## 6. Exact labels (once)

- **`PROVED`:** Theorem A (sharp block extremum and scalar attainment); Theorem B/C algebra (exact product `\Gamma_\infty`, strict unimodality, stationarity, q-Pochhammer form, exact boundary thresholds); exact `Fraction`/rational inequalities (3.3), `625/256`, and all finite identities in `checks.py`.
- **`PROVED-CONDITIONAL`:** SDPI Gram ⇒ `(H2)_diag` ⇒ Cor. 102 `BP(n_k,\varpi^*)` ⇒ repaired continuum gap rates (0.7), conditional on `(M1)-(M4)`, `(H1)`, diagonal-limit/nontriviality/regularity, and quoted Cor. 102/Theorem A′ statements; the Wilson top-step `O(\beta_W)` window is quoted from v7.
- **`NUMERICAL` / certified computation:** all displayed rational interval table entries and boundary roots are certified by exact rational enclosures in `checks.py` (no floating-point positivity claims).
- **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity inputs, `E`, `(H2)_diag`, `BP`/`BP_loc` for actual Wilson, continuum mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
