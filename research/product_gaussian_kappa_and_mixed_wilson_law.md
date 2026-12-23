# All-chaos product-Gaussian compressed SDPI bound and a mixed-law Wilson-rigidity counterexample

**Role:** Campaign C14, E3 Computation/Certification 3 · **Date:** 2026-12-23
**Scope:** exact model-class theorems/certificates: (A) 1D product-Gaussian block sectors (all chaos); (B) single-plaquette SU(2) central measures (Wilson-rigidity invariants). No actual 4D SU(2) Wilson lattice/continuum statement is made.
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN` (stated once at end). All arithmetic below is exact `Fraction`/integer unless explicitly marked.

---

## 0. Results at a glance

1. **Theorem A (`PROVED`; closes the prior report OPEN item).** In the 1D product-Gaussian block model of a prior report (fine torus `M=2L`, blocks `{2y,2y+1}`, cube side `n'=2n`, legal window `L=2n+4`, `n>=2`, any chaos degree `m>=1`), every block-degree sector `beta=(beta_0,...,beta_{L-1})`, `sum beta_y=m`, has compressed SDPI coefficient
   \[
   \kappa_\beta := 1-\frac{1}{(v^T F v)(v^T F^{-1}v)} = 1-\frac{1}{\mathbb E[C]\,\mathbb E[1/C]},
   \]
   where `C=C(k)` is the number of fine cubes meeting the support of the occupation vector `k` (`k_y ~ Binomial(beta_y,1/2)` independently), and satisfies
   \[
   \boxed{\ \kappa_\beta \le \frac{1}{2\,n'^2}\ }\qquad\text{for every sector }\beta\text{ and every }m\ge1.
   \]
   **The constant `1/2` is sharp and is attained asymptotically already at `m=2`:** the adjacent two-block sector `beta=(...,1,1,0,...)` with `(1,1)` at sites `(y,y+1)` has
   \[
   \kappa_{(1,1)} = \frac{1}{2n'^2+8n'+7}=\frac{1}{8n^2+16n+7},\qquad n'^2\kappa_{(1,1)}\longrightarrow\frac12 .
   \]
   Thus the all-chaos product-Gaussian compressed-`kappa` decay is `Theta(1/n'^2)` with exact sharp constant `1/2`, while `alpha=1` for all chaos (a prior report). This is the exact all-chaos SDPI behavior in the Gaussian model.
2. **Proposition B (`PROVED` + `COUNTEREXAMPLE`; settles the prior report arbitrary-zero-pattern OPEN branch).** For every real `lambda>=2` put `D=1+6 lambda^2` and
   \[
   r_0=1,\qquad r_1=\frac{3\lambda}{D},\qquad r_{2k}=\frac1D\ (k\ge1),\qquad r_{2k+1}=0\ (k\ge1).
   \]
   Then the positive single-plaquette central SU(2) probability measure
   \[
   \mu_\lambda=\frac{1}{2D}\bigl(\delta_I+\delta_{-I}\bigr)+f_\lambda\,dU,\qquad
   f_\lambda=\frac{6\lambda^2}{D}\Bigl(1+\frac{\chi_1}{\lambda}\Bigr)\ge0
   \]
   has character moments `a_n=\int\chi_n\,d\mu_\lambda=(n+1)r_n` and satisfies the eliminated Wilson-Bessel identities
   \[
   W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})=0\qquad\text{for every }n\ge1.
   \]
   It is **non-Wilson** (`r_{2k}=1/D\not\to0`) and **not center-supported** (its absolutely continuous part is nonzero; for `lambda>2` the density is strictly positive; for `lambda=2` it is `f=(24/25)(1+\chi_1/2)>=0`). Exact rational example (`lambda=2, D=25`): `r_1=6/25`, `r_{2k}=1/25`, `r_{2k+1}=0` (`k>=1`), atoms `1/50` each at `\pm I`, density `(24/25)(1+\cos\theta)`. This refutes any rigidity claim for `W_n\equiv0` allowing zeros or allowing a nonzero absolutely continuous component; the hypotheses "`r_n\ne0` for all `n`" and absolute continuity/no atoms (or `r_n\to0`) in a prior report are both load-bearing.
3. **Certified computation.** `src/theorem_verify.py` (pure Python 3 stdlib, `Fraction`) gives **3411 PASS / 0 FAIL**: analytic gap-polynomial `C` matches direct enumeration on small sectors; exhaustive legal-window scans (`n=2, m=2..5`; `n=3, m=2..4`; `n=4, m=2..3`; 2750 sectors) all obey Theorem A; 120 random larger sectors (`n<=11`, `m<=30`) obey Theorem A and all variance/lower-bound lemmas; exact `W_1..W_50=0` and density nonnegativity checks for `lambda=2,5/2,3,10`. Log: `logs/theorem_verify.log`.

---

## 1. Model and inherited exact sector formula

Fine torus sites `x in Z_M`, `M=2L`; blocks `{2y,2y+1}`, `y in Z_L`; fine cube side `n'=2n`; legal window `L=2n+4` (`n>=2`). On the `m`-th Wiener chaos with product Gaussian fine law, decompose by block degrees `beta_y` (`sum_y beta_y=m`). In sector `beta`, the occupation vector `k=(k_y)` with `0<=k_y<=beta_y` has product weights
\[
w(k)=\prod_y \binom{\beta_y}{k_y}2^{-\beta_y},\qquad \sum_k w(k)=1,
\]
so `k_y~Binomial(beta_y,1/2)` independently. The occupied fine sites are: site `2y` iff `k_y>0`, site `2y+1` iff `k_y<beta_y`. Let `S(k)` be this support and
\[
C(k)=\#\{x\in\mathbb Z_M:\ \{x,x+1,\dots,x+n'-1\}\cap S(k)\ne\varnothing\}.
\]
A prior report (`rational_blocks.py`) proves the sector reduction: `F(k)=C(k)/M`, `v(k)^2=w(k)`, `T_0=diag(F)`, `T_A=I-vv^T`, `T_B=lambda_\beta vv^T`, giving
\[
\kappa_\beta = 1-\frac{1}{(v^TFv)(v^TF^{-1}v)}
 =1-\frac{1}{\mathbb E[C]\,\mathbb E[1/C]}.
\tag{1.1}
\]
(Independently re-derived and matched to direct enumeration in `theorem_verify.py` A1.)

---

## 2. Theorem A: proof

Let `B={y: beta_y>0}` be the active blocks (`|B|=r>=1` because `m>=1`), listed cyclically `y_1,...,y_r`; let `d_i\in\{1,\dots,L\}` be the cyclic block distance from `y_i` to `y_{i+1}` (so `sum_i d_i=L`). Call a gap **long** if `d_i>=n`, and let `g` be the number of long gaps.

For an active block `y` with `b=beta_y>=1`, define the binary site indicators
\[
L_y=\mathbf 1_{\{k_y>0\}},\qquad R_y=\mathbf 1_{\{k_y< b\}}.
\]
For `b=1`, `(L,R)=(1,0)` or `(0,1)` with probability `1/2` each; for `b>=2`, `(1,0)` and `(0,1)` each have probability `2^{-b}` and `(1,1)` probability `1-2^{1-b}`; `(0,0)` has probability `0` (every active block contains at least one occupied site). Hence
\[
\mathbb E L_y=\mathbb E R_y=1-2^{-b},\qquad
\mathrm{Var}(L_y)=\mathrm{Var}(R_y)=2^{-b}-4^{-b}\le\frac14,\qquad
\mathrm{Cov}(L_y,R_y)=-4^{-b}\le0.
\tag{2.1}
\]
Moreover, for any nondecreasing `f,g:{0,1}->R`,
\[
\mathrm{Cov}(f(L_y),g(R_y))=(f(1)-f(0))(g(1)-g(0))\,\mathrm{Cov}(L_y,R_y)\le0.
\tag{2.2}
\]

### Lemma 1 (gap formula and locality of randomness)

With the above notation, deterministically,
\[
C(k)=M-\sum_{\text{long gaps }i} T_i,\qquad
T_i=\begin{cases}
1-R_{y_i}-L_{y_{i+1}}+R_{y_i}L_{y_{i+1}},& d_i=n,\\[2mm]
2(d_i-n)+1-R_{y_i}-L_{y_{i+1}},& d_i\ge n+1,
\end{cases}
\tag{2.3}
\]
and `T_i=0` for short gaps. Consequently the random part of `C` is a sum over long gaps; each gap contributes either one binary `OR` term `R_u\vee L_v` (if `d=n`) or the two terms `R_u`, `L_v` (if `d>=n+1`), where `u,v` are its two boundary active blocks (possibly `u=v` for the unique gap around a single active block). No other quantities are random.

*Proof.* Write the occupied sites cyclically `s_1,\dots,s_Q` and let `g_j` be the number of empty sites between `s_j` and `s_{j+1}`; then `C=M-\sum_j (g_j-n'+1)_+`: a cube avoids `S` iff it is contained in an empty gap. For consecutive occupied blocks `y_i,y_{i+1}` at block distance `d_i`, the gap between the rightmost occupied site `2y_i+R_{y_i}` of block `y_i` and the leftmost occupied site `2y_{i+1}+1-L_{y_{i+1}}` of block `y_{i+1}` has `\Delta=2d_i+1-R_{y_i}-L_{y_{i+1}}` site steps, i.e. `g=\Delta-1` empty sites, so `g-n'+1=\Delta-n'=2(d_i-n)+1-R_{y_i}-L_{y_{i+1}}`. Within a block with both sites occupied the internal step is `1<=n'`, contributing so no term; for an active block `L_y+R_y>=1` so there is always at least one site. The positive part is nonzero only when `d_i>=n`: for `d_i=n` it is `(1-R-L)_+=1-R-L+RL`; for `d_i>=n+1` it is `2(d_i-n)+1-R-L>=1`. Gaps with `d_i<=n-1` contribute `0`. Summing over the cyclic gaps gives (2.3). ∎

### Lemma 2 (variance bound)

If `g=0` then `C=M` deterministically and `\kappa_\beta=0`. If `g>=1`, then
\[
\mathrm{Var}(C)\le \frac g2.
\tag{2.4}
\]

*Proof.* For `g=0`, every block gap has `d_i<n`; no summand in (2.3) exists, so `C=M`. For `g>=1`, use (2.3).
- A gap with `d=n` contributes one `0/1` term, variance `<=1/4`.
- A gap with `d>=n+1` and distinct boundary blocks `u\ne v` contributes independent `R_u,L_v`, variance `\mathrm{Var}(R_u)+\mathrm{Var}(L_v)\le1/4+1/4=1/2`.
- A gap with `d>=n+1` and `u=v` (only when there is a single active block) contributes `R_y+L_y`; by (2.1), `\mathrm{Var}(R_y+L_y)=\mathrm{Var}(R_y)+\mathrm{Var}(L_y)+2\mathrm{Cov}(R_y,L_y)\le1/4+1/4=1/2`.
Thus every long gap contributes variance at most `1/2`. Two distinct gaps can share a random block only when they are the two gaps adjacent to an isolated active block `y`: the earlier gap is a nondecreasing function of `L_y` (linear or an `OR`) and the later gap is a nondecreasing function of `R_y`, so by (2.2) their covariance is `<=0`. All other pairs of gaps use independent blocks. Hence
\[
\mathrm{Var}(C)
=\sum_{\text{gaps}}\mathrm{Var}(\text{gap})+\sum_{\text{adjacent gaps}}2\,\mathrm{Cov}(\text{gap},\text{gap}')
\le g\cdot\frac12+0.
\]
∎

### Lemma 3 (deterministic lower bounds)

For every `k`,
\[
C(k)\ge n'=2n,\qquad\text{and if }g\ge1,\quad C(k)\ge g(2n-1).
\tag{2.5}
\]

*Proof.* First, any occupied site lies in exactly `n'` fine cubes, so `C(k)>=n'`. Second, from (2.3), `T_i\le 2(d_i-n)+1` for every long gap (both cases: for `d=n` this is `1`, and `T_i<=1`). Using `\sum_{\text{long gaps}} d_i\le\sum_i d_i=L` and `M=2L`,
\[
C(k)\ge 2L-\sum_{\text{long }i}\bigl(2(d_i-n)+1\bigr)
\ge 2L-2L+2ng-g=g(2n-1).
\]
∎

### Proof of Theorem A

Let `\mu=\mathbb E[C]`, `\sigma^2=\mathrm{Var}(C)`, `c=C_{\min}:=\min_k C(k)>0`. Since `c>0`, and using `C-\mu` with `C>=c`,
\[
\mathbb E\!\left[\frac1C\right]
=\frac1\mu+\mathbb E\!\left[\frac{(C-\mu)^2}{C\mu^2}\right]
\le \frac1\mu+\frac{\sigma^2}{c\,\mu^2}.
\]
Therefore from (1.1)
\[
\kappa_\beta=1-\frac{1}{\mu\,\mathbb E[1/C]}
\le 1-\frac{1}{1+\sigma^2/(c\mu)}
=\frac{\sigma^2}{c\mu+\sigma^2}
\le \frac{\sigma^2}{c\mu}.
\tag{2.6}
\]
If `g=0`, `\kappa_\beta=0`. Assume `g>=1`. By Lemma 3, `c>=\max(n',\,g(2n-1))`, and `\mu>=\ c`; hence `c\mu\ge n'^2` and `c\mu\ge g^2(2n-1)^2`. Also `\sigma^2\le g/2` by Lemma 2.
- If `g=1`: `\sigma^2/(c\mu)\le (1/2)/n'^2 = 1/(2n'^2) < 1/(2n'^2-1)`.
- If `g>=2`: `\sigma^2/(c\mu)\le (g/2)/(g^2(2n-1)^2)=1/[2g(2n-1)^2]\le1/[4(2n-1)^2]`. For `n>=2`, `4(2n-1)^2=16n^2-16n+4\ge8n^2-1` (`8n^2-16n+5\ge0` at `n>=2`), so this is `\le1/(2n'^2-1)`.

In all cases `\sigma^2\le c\mu/(2n'^2-1)`, so `\sigma^2/(c\mu+\sigma^2)\le1/(2n'^2)`; by (2.6), `\kappa_\beta\le1/(2n'^2)`. ∎

### Sharpness of the constant `1/2`

Take `m=2`, adjacent active blocks `y,y+1` each with `beta_y=beta_{y+1}=1` (all other `beta=0`). Then `r=2`, gaps are `d=1` (short) and `d=L-1` (long, `d>=n+1` for `L=2n+4`). The long gap contributes `R_y+L_{y+1}`; both are independent fair bits (`b=1`). `C` takes values `n'+r` with `r=span\in\{1,2,3\}` distribution `(1/4,1/2,1/4)`; thus `\mathbb E[C]=n'+2`, `\mathrm{Var}(C)=1/2`. Direct rational evaluation of (1.1) gives
\[
\kappa_{(1,1)}
=1-\frac{1}{(n'+2)\,\mathbb E[1/(n'+\mathrm{span})]}
=\frac{1}{2n'^2+8n'+7}
=\frac{1}{8n^2+16n+7}.
\tag{2.7}
\]
Exact check for `n=2,3,4,6,10,50` in `theorem_verify.py` (values `1/71,1/127,1/199,1/391,1/967,1/20807`). Since `n'^2\kappa_{(1,1)}=n'^2/(2n'^2+8n'+7)\to1/2`, no constant smaller than `1/2` can hold for all sectors and all `n`. ∎

---

## 3. Proposition B: mixed-law Wilson-rigidity counterexample

Let `\chi_n` be the SU(2) characters (`\chi_n(1)=n+1`, orthonormal in Haar; `\chi_1=2\cos\theta` on the class angle `\theta`, `|\chi_1|\le2`), and set `a_n=\int\chi_n\,d\mu`, `r_n=a_n/(n+1)`. The eliminated Bessel-Wilson invariants are
\[
W_n(r)=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1.
\]
A prior report proved: if `r_n\ne0` for all `n\ge1` and `W_n=0` for all `n`, then `r` is a Wilson curve `I_{n+1}(\beta)/I_1(\beta)` or the center-tail `r_{2k}=1,r_{2k+1}=a` (pure center mixture); if moreover the law has an `L^1` density (or `r_n\to0`), it is Wilson/Haar. It left arbitrary zero patterns `OPEN`.

**Proposition B.** For every `\lambda\ge2`, with `D=1+6\lambda^2`, the sequence
\[
r_0=1,\quad r_1=\frac{3\lambda}{D},\quad r_n=\frac1D\ (n\ge2\text{ even}),\quad r_n=0\ (n\ge3\text{ odd})
\tag{3.1}
\]
satisfies `W_n(r)=0` for every `n\ge1`, is realized by the probability measure
\[
\mu_\lambda=\frac{1}{2D}\bigl(\delta_I+\delta_{-I}\bigr)+f_\lambda\,dU,
\qquad f_\lambda=\frac{6\lambda^2}{D}\Bigl(1+\frac{\chi_1}{\lambda}\Bigr)\ge0,
\tag{3.2}
\]
and is neither Wilson nor center-supported.

*Proof.* **Positivity/normalization.** `|\chi_1|\le2`, so `f_\lambda\ge(6\lambda^2/D)(1-2/\lambda)\ge0` for `\lambda\ge2`; `\int f_\lambda\,dU=6\lambda^2/D` (since `\int\chi_1\,dU=0`), and the atoms have total mass `2/(2D)=1/D`; sum `=(6\lambda^2+1)/D=1`. At `\lambda=2`, `D=25`, `f=(24/25)(1+\chi_1/2)=(24/25)(1+\cos\theta)\ge0`.
**Moments.** The symmetric atoms contribute only to even `n`: `(1/(2D))(1+(-1)^n)(n+1)`, i.e. `(n+1)/D` for even `n` (including `0`: `1/D`), `0` for odd `n`. The density `f=c_0+c_1\chi_1` with `c_0=6\lambda^2/D`, `c_1=6\lambda/D` has `\int f\chi_0=c_0`, `\int f\chi_1=c_1` (since `\int\chi_1^2=1`), and `\int f\chi_n=0` for `n\ge2` (orthogonality of distinct characters and degree-1 density). Hence `a_0=(6\lambda^2+1)/D=1`, `a_1=6\lambda/D=2r_1`, `a_{2k}=(2k+1)/D=(2k+1)r_{2k}` for `k\ge1`, `a_{2k+1}=0` for `k\ge1`. (All exact in `theorem_verify.py` Part B.)
**Invariants.** For `n=1`: `W_1=2r_1(r_1-r_3)-3r_2(1-r_2)=2(3\lambda/D)^2-3(1/D)(1-1/D)=(18\lambda^2-3(D-1))/D^2=0`. For `n=2`: `r_3=0,r_2=r_4`, so `W_2=0`. For odd `n\ge3`: `r_n=r_{n+2}=0` and `r_{n-1}=r_{n+1}=r_2`, so `W_n=0`. For even `n\ge4`: `r_n=r_{n+2}=r_2` and `r_{n+1}=0`, so `W_n=0`. All `n\ge1`. ∎
**Not Wilson / not center.** `r_{2k}=1/D>0` for all `k\ge1` does not tend to `0`, while Wilson ratios `I_{n+1}(\beta)/I_1(\beta)\to0`; and `\mu_\lambda` has ac mass `6\lambda^2/D>0`, so it is not a pure center measure. Hence (3.1)-(3.2) is a positive non-Wilson solution of `W_n\equiv0`. It has infinitely many zeros (`r_{2k+1}=0`, `k\ge1`), so it escapes a prior report's nonzero-ratio theorem; it also shows that merely having a strictly positive ac density component (for `\lambda>2`) does not force Wilson-the theorem's absolute-continuity/no-atom (or `r_n\to0`) hypothesis is essential. ∎

---

## 4. Certified computation and tables

`src/theorem_verify.py` pure stdlib (`fractions.Fraction`), deterministic, **3411 PASS / 0 FAIL**, log `logs/theorem_verify.log`.

**Exhaustive legal-window scans** (`L=2n+4`, all sectors `beta` of chaos `m`):

| `n` | `L` | `m` | sectors | `max kappa` | witness sector | `n'^2 max kappa` | `<=1/2` |
|---:|---:|---:|---:|---:|---|---:|---|
| 2 | 8 | 2 | 36 | `1/71` | `(...,1,1)` adjacent | 0.225352 | yes |
| 2 | 8 | 3 | 120 | `1/85` | `(...,1,2)` adjacent | 0.188235 | yes |
| 2 | 8 | 4 | 330 | `11/1131` | `(...,2,2)` adjacent | 0.155615 | yes |
| 2 | 8 | 5 | 792 | `1/127` | `(...,1,3,1)` | 0.125984 | yes |
| 3 | 10 | 2 | 55 | `1/127` | `(...,1,1)` adjacent | 0.283465 | yes |
| 3 | 10 | 3 | 220 | `3/451` | `(...,1,2)` adjacent | 0.239468 | yes |
| 3 | 10 | 4 | 715 | `5/901` | `(...,2,2)` adjacent | 0.199778 | yes |
| 4 | 12 | 2 | 78 | `1/199` | `(...,1,1)` adjacent | 0.321608 | yes |
| 4 | 12 | 3 | 364 | `17/3977` | `(...,1,2)` adjacent | 0.273573 | yes |

For every enumerated sector the script also verifies the exact polynomial identity `C=M-\sum T_i` against direct occupation enumeration, `Var(C)<=g/2`, `C_min>=n'`, `C_min>=g(2n-1)`, and `kappa<=1/(2n'^2)`. Note `max Var(C)` reaches `1` (`n=2,m=4, beta=(0,0,1,1,0,0,1,1)`) and `15/16` (`n=2,m=5`), confirming that the crude `Var<=1/2` is false for `g>=2` and the factor `g` in Lemma 2 is necessary. **Random larger sectors:** 120 exact random `(n,L,m,beta)` with `n<=11`, `m<=30`, `L<=2n+10` all pass Theorem A and the lemmas (distribution computed by enumerating only the at most `2g` boundary-block indicators). **Sharpness:** (2.7) verified exactly for `n=2,3,4,6,10,50` (`n'^2 kappa` = `0.225352,0.283465,0.321608,0.368286,0.413650,0.480607`). **SU(2) family:** exact `W_1..W_50=0` and density/positivity checks for `\lambda=2,5/2,3,10` (e.g. `lambda=2`: `r_1=6/25,r_2=1/25`; `lambda=5/2`: `15/77,2/77`; `lambda=3`: `9/55,1/55`).

Red-team notes: (i) the prior report sector formula `\kappa=1-1/(v^TFv\,v^TF^{-1}v)` was checked against direct enumeration in A1; no inherited numeric constant is used in the proof. (ii) The boundary case `n=2,g=2` satisfies `4(2n-1)^2=36>=8n^2-1=31`; the `g=1` branch uses `C_min>=n'` separately because `(2n-1)^2<n'^2`. (iii) Proposition B does not contradict a prior report: `r_n\ne0` all `n` fails, and `\mu_\lambda` is not absolutely continuous (it has center atoms); it sharpens the boundary. (iv) All results are finite model-class statements; actual 4D SU(2) Wilson `(H2)`/`kappa<=K/n'^2`, all-chaos Wilson, and the Clay problem remain untouched.

---

## 5. Reproduction and credits

```sh
python3 a prior report file > a prior report file
```
(Source distributed with this report as `a prior report file`; log summary: `SUMMARY PASS=3411 FAIL=0`.)

Internal credit: A prior report (Opening 21 exact product-Hermite block reduction, defined `\kappa_\beta` and listed the all-`m` `\kappa<=K/n'^2` problem as `OPEN`; `rational_blocks.py` conventions), prior reports (higher-chaos Gaussian/SU(2) character testbeds), a prior report (Bessel recurrence `W_n`, Wilson-rigidity classification with nonzero ratios and density/tail hypotheses), prior reports (cross-wave synthesis and errata). External credit: A prior report verified survey ledger (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; KITP statements; cite-only unlicensed items) - external context only, none used as a 4D input and no external files copied.

**Labels:** Theorem A (`PROVED`, sharp constant `1/2` in the product-Gaussian model class); Proposition B (`PROVED` positivity/invariants + `COUNTEREXAMPLE` to zero-pattern and mixed-law rigidity for `W_n\equiv0`); 3411-check exact certification (`PROVED` finite rational); actual 4D SU(2) Wilson all-chaos/SDPI and Clay (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
