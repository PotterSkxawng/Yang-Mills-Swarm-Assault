# earlier report - Exact-RG No-Go: All-Order Nonvanishing of the `_0F_3(;2,2,2;·)` Cumulants and the All-`N` Single-Plaquette Exponential Closure Obstruction

**Slot:** earlier report (Campaign C25, Proof/Breach 3 / P3) · **Wave:** report
**Method:** independent exact-RG/formal-series attack via entire-function zero isolation and certified rational computation.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Main analytic theorem (`PROVED`, unconditional).** Let
   \[
   C(z)={}_0F_3(;2,2,2;z)=\sum_{k\ge0}\frac{z^k}{k!\,((k+1)!)^3},
   \qquad \log C(z)=\sum_{n\ge1}\mu_n z^n .
   \]
   Then \(\mu_n\ne0\) for **every** \(n\ge1\). In fact
   \[
   \operatorname{sign}(\mu_n)=(-1)^{n+1}\quad(n\ge1),
   \qquad
   \mu_n=-\frac{1}{n}\sum_{\alpha}\frac{1}{z_\alpha^{\,n}},
   \]
   where \(z_\alpha\) runs over the zeros of \(C\). The first values are
   \[
   \mu_1=\frac18,\quad
   \mu_2=-\frac{19}{3456},\quad
   \mu_3=\frac{31}{82944},\quad
   \mu_4=-\frac{43339}{1492992000},
   \]
   \[
   \mu_5=\frac{215857}{89579520000},\quad
   \mu_6=-\frac{1106586611}{5309413982208000}.
   \]
   The proof isolates the unique zero \(z_0\in(-9.6343,-9.6342)\) of \(C\) in \(|z|\le 50\) (simple, real negative), proves an explicit zero-count tail bound \(N(t)\le A t^{1/4}\), and proves the other-zero tail is \(<|z_0|^{-n}\) for all \(n\ge3\).
2. **Exact-RG closure no-go (`PROVED`, all \(N\)).** Combining the theorem with the earlier report leading-weight reduction (whose planar amplitude identity \(A_k=(k+1)^{-3}\) is proved for all \(k\) in §2.1 below) gives:
   > For every finite \(N\ge1\), no positive single-plaquette exponential law
   > \(q\propto\exp(\sum_{k=1}^N\lambda_k\chi_k)\) can reproduce the exact one-step blocked 4D SU(2) Wilson marginal through order \(t^{4(N+1)}\).
   > At leading weight the closure fails at order \(t^{4(N+1)}\) by the exact mismatch
   > \(-\mu_{N+1}\ne0\), with alternating sign.
   This upgrades the exact `N<=29` result of earlier report to a complete all-`N` obstruction. The first mismatches are
   `19/3456`, `-31/82944`, `43339/1492992000`, `-215857/89579520000`, `1106586611/5309413982208000` for `N=1..5`.
3. **Certified computation (`PROVED` exact rational certificate; `checks.py`, 24 PASS / 0 FAIL).**
   - Routh-table exact root count on the degree-10 Taylor polynomial `P_10(50z)` after the Cayley transform: exactly one zero in `|z|<50`; all Routh pivots nonzero.
   - Exact rational Rouché certificate on `|z|=50`: `|C-P_10| <= 2.2261e-15 < 0.596270 <= |P_10|`.
   - Exact rational sign enclosure using the alternating series: `C(-9.6343) in [-2.5098e-6,-2.5097e-6]`, `C(-9.6342) in [5.8571e-6,5.8572e-6]`; hence the unique zero in `|z|<50` is simple and lies in `(-9.6343,-9.6342)`.
   - Exact `Fraction` recurrence gives alternating nonzero `mu_n` for `n=1..40`; the all-`n` tail ratio bound is `0.363413 < 1` at `n=3` and decreases with `n`.
4. **Scope and actual Wilson status (`OPEN`).** The theorem rules out a specific finite-`N` local single-plaquette exponential class in exact RG at leading weight. It does **not** rule out nonlocal/growing-cutoff/non-Wilson coarse laws, does not prove or refute `(UCM)`/terminal landing at the crossover, and is not an actual 4D SU(2) Wilson mass-gap or continuum theorem. Actual 4D SU(2) Wilson `(UCM)`, `(H2)`, `E`, `P`, and the Clay problem remain **`OPEN`**.

---

## 1. Setting and inherited reduction

This is the exact-RG/formal-series thread of C25. Fix the normalized single-plaquette character expansion from earlier report,
\[
w=\sum_{r\ge0}t_r\chi_r,\qquad t_0=1,\qquad t_n=\frac{t^n}{n!}+O(t^{n+2}),
\]
with characters normalized by \(\chi_n(I)=n+1\). The one-step blocked coarse marginal has expansion
\[
m_n(t):=\mathbb E[\chi_n(V_P)] = c_n\,t^{4n}+O(t^{4n+2}),
\qquad
c_n=\frac{1}{(n!)^4(n+1)^3}=\frac{1}{n!\,((n+1)!)^3}.
\]
The **leading-support uniqueness** (earlier report §2.1) shows that the unique minimal `t`-weight configuration for boundary representation `n` is the flat `2x2` block with four faces in representation `n`. The remaining factor is the planar `2x2` amplitude `A_n=c_n(n!)^4`. We need `A_n=(n+1)^{-3}` for all `n`; the next lemma supplies a clean self-contained proof (special cases `n=1,2,3,4` were already checked as `1/8,1/27,1/64,1/125` in earlier report/028/earlier report).

### Lemma 1 (2D SU(2) surface identity; `PROVED`)

Let `Sigma` be a closed oriented 2-complex cell decomposition of a surface with `V` vertices, `E` edges, `F` faces, and assign the same spin-`j` character `chi_j` to every face, with `d_j=2j+1`. Then
\[
\int\prod_{e\in E}dU_e\ \prod_{f\in F}\chi_j(U_{\partial f})=d_j^{\,V-E}.
\]
*Proof.* Expand each face trace \(\chi_j(U_{\partial f})=\operatorname{Tr}\prod_{e\in\partial f}D^j(U_e^{\pm1})\) in matrix elements. Each oriented edge is traversed once by each of its two incident faces with opposite orientation, so Schur orthogonality gives
\[
\int_{SU(2)}dU\ D^j(U)_{ab}D^j(U^{-1})_{cd}=\frac{\delta_{ad}\delta_{bc}}{d_j}.
\]
After all `E` integrations, one factor `d_j^{-E}` remains and the remaining index contractions run along the cyclic corner order at each vertex of the cell decomposition; there is one closed index loop per vertex, contributing `d_j^V`. Hence the integral is `d_j^{V-E}`. (The same computation is the standard 2D Yang-Mills surface formula.) \(\square\)

Apply Lemma 1 on the sphere obtained by capping the outer boundary loop of a `2x2` plane block with a fifth face carrying representation `n`: the complex has `F=5` faces (four inner plaquettes plus the capping face), `E=12` edges, `V=9` vertices, so
\[
A_n=d_n^{V-E}=(n+1)^{9-12}=(n+1)^{-3}.
\]
Thus `c_n=A_n/(n!)^4=1/[n!((n+1)!)^3]` for all `n`.

For a normalized finite-`N` single-plaquette exponential `q_lambda ∝ exp(sum_{k=1}^N lambda_k chi_k)`, write `lambda_k=mu_k t^{4k}+O(t^{4k+2})`. earlier report §2.2 (exact SU(2) fusion, highest-weight channels at leading `t`-weight) gives:
\[
c_k=[z^k]\exp\Big(\sum_{j=1}^N\mu_j z^j\Big)\quad(k\le N),
\qquad
[t^{4(N+1)}]m_{N+1}^{\rm pred}=[z^{N+1}]\exp\Big(\sum_{j=1}^N\mu_j z^j\Big).
\]
Because `c_k` are the Taylor coefficients of `C(z)=exp(sum_{n>=1} mu_n z^n)` with `mu_n=[z^n]log C`, matching `k<=N` forces `mu_k=[z^k]log C` for `k<=N`, and the `N+1` coefficient of the truncated exponential equals `c_{N+1}-mu_{N+1}`. The exact marginal coefficient is `c_{N+1}`; hence the leading mismatch (predicted minus exact) is `-mu_{N+1}`. Denominator normalization enters at weight `>=4(N+1)+8` and does not affect this order. Also `q_lambda>0` for all real `lambda_k`, so positivity is automatic. Therefore proving `mu_n != 0` for all `n` proves the all-`N` closure obstruction.

---

## 2. Proof of the main theorem (`PROVED`)

### 2.1 Order and Hadamard product

Write `c_k=1/[k!((k+1)!)^3] <= 1/(k!)^4`. We use the elementary bound `k! >= (k/4)^k` for all `k>=1` (induction: `4(k/(k+1))^k >= 4/e > 1`). Put `s>0` and `u=4s^{1/4}`. Then
\[
M(s):=\max_{|z|=s}|C(z)|\le \sum_{k\ge0}c_k s^k
\le 1+\sum_{k\ge1}\Big(\frac{u}{k}\Big)^{4k}.
\]
For every real `k>0`, `4k log(u/k) <= 4u/e`. Splitting at `k >= ue` (where the terms are `<= e^{-4k}`) gives, for all `s>=1` (so `u>=4`), the elementary bound
\[
M(s)\le 1+(ue+1)e^{4u/e}+\frac{e^{-4ue}}{1-e^{-4}}\le e^{10 s^{1/4}},
\]
equivalently `log M(s) <= 10 s^{1/4}` for `s>=1`. Thus `C` is entire of order `<=1/4<1`, `C(0)=1`, and its Hadamard factorization is
\[
C(z)=\prod_{\alpha}\Big(1-\frac{z}{z_\alpha}\Big),
\qquad
\log C(z)=-\sum_{n\ge1}\frac{z^n}{n}\sum_{\alpha}z_\alpha^{-n},
\]
with absolute convergence of the zero sum for every `n>=1` (order `<1`). Hence
\[
\mu_n=-\frac{1}{n}\sum_{\alpha}z_\alpha^{-n}.
\]

### 2.2 Zero isolation on `|z| <= 50` (`PROVED` by exact rational certificate)

Let `P_10(z)=sum_{k=0}^{10} c_k z^k` be the degree-10 Taylor section.

**(a) Exact tail bound on `|z|=50`.** For `k>=11`,
\[
\frac{c_{k+1}50^{k+1}}{c_k50^k}=\frac{50}{(k+1)(k+2)^3}\le\frac{50}{12\cdot13^3}<0.00191<\frac12.
\]
Therefore for `|z|=50`, `|C(z)-P_10(z)| <= sum_{k>=11}c_k50^k <= 2 c_11 50^{11} < 2.2261e-15`.

**(b) Uniform lower bound for `|P_10|` on `|z|=50`.** Use the rational circle parametrization `w(t)=((1-t^2)+2it)/(1+t^2)`, `t in [0,1]`, together with `-conj(w(t))`; conjugation supplies the lower half. Grid step `1/S`, `S=200`, gives angular gaps at most `2/S`. With `b_k=c_k50^k`, `P_10(50w)=sum b_k w^k`, and
\[
D:=\max_{|z|=50}\Big|\frac{d}{d\theta}P_{10}(50e^{i\theta})\Big|
\le\sum_{k=1}^{10}k\,c_k50^k = 22.983932\ldots
\]
Hence on the whole circle,
\[
|P_{10}(50e^{i\theta})|\ge \min_{\text{grid}}|P_{10}|-\frac{2D}{S}
\ge 0.826109644-0.229839322=0.596270323>2.2261\times10^{-15}.
\]
Combining (a) with the triangle inequality, `|C-P_10|<|P_10|` on `|z|=50`. By Rouché, `C` and `P_10` have the same number of zeros in `|z|<50`, counted with multiplicity.

**(c) Exact zero count of `P_10` in `|z|<50`.** With `z=(1+u)/(1-u)`, `|z|<1` iff `Re u<0`, and `Q(u)=(1-u)^{10}P_10(50(1+u)/(1-u))` is a degree-10 rational polynomial. The exact Routh table of `Q` (all entries `Fraction`) has 9 roots in `Re u>0`, all 10 first-column entries nonzero. Therefore `P_10(50z)` has exactly `10-9=1` root in `|z|<1`, i.e. `P_10` has exactly one zero in `|z|<50`. No boundary root exists by (b), so `C` has exactly one zero `z_0` in `|z|<=50` (in fact in `|z|<50`).

**(d) Location and simplicity.** Since `c_k x^k` decreases strictly from `k=1` for `x=9.6343` (ratio `x/[(k+1)(k+2)^3]<=9.6343/54<1`), the alternating series gives rigorous rational enclosures:
\[
C(-9.6343)\in[-2.5098\times10^{-6},-2.5097\times10^{-6}]<0,\qquad
C(-9.6342)\in[5.8571\times10^{-6},5.8572\times10^{-6}]>0.
\]
So `z_0 in (-9.6343,-9.6342)` is real negative. A sign change gives odd multiplicity; the total zero count in `|z|<50` is one, so `z_0` is simple and is the unique zero there. All other zeros satisfy `|z_alpha|>50`.

### 2.3 Tail of all other zeros (`PROVED`)

Jensen's formula with `C(0)=1` and `N(t)=#{\alpha:|z_\alpha|<=t}` gives, for every `t>0`,
\[
N(t)\log2 \le \frac1{2\pi}\int_0^{2\pi}\log|C(2t e^{i\theta})|\,d\theta
\le \log M(2t)\le 10(2t)^{1/4}.
\]
Hence `N(t)<=A t^{1/4}` with `A=10*2^{1/4}/log2 < 10*1.19/0.69 =1190/69 <17.25`.

Let `r=|z_0|<9.6343`. For `n>=3`, using `|z_alpha|>50` for every `alpha != 0`,
\[
\sum_{\alpha\ne0}|z_\alpha|^{-n}
=\int_{50}^{\infty} n t^{-n-1} N_{\rm rest}(t)\,dt
\le nA\int_{50}^{\infty}t^{1/4-n-1}dt
=A\,50^{1/4}\frac{n}{n-1/4}\,50^{-n}.
\]
Using `50^{1/4}<27/10`, the ratio to `r^{-n}` is at most
\[
\frac{1190}{69}\cdot\frac{27}{10}\cdot\frac{n}{n-1/4}\cdot\Big(\frac{9.6343}{50}\Big)^n.
\]
At `n=3` this is `0.363413<1`; the factor `n/(n-1/4)` and `(r/50)^n` both decrease with `n`, so it stays `<1` for all `n>=3`. Consequently
\[
\Big|\sum_{\alpha\ne0}z_\alpha^{-n}\Big| \le \sum_{\alpha\ne0}|z_\alpha|^{-n} < |z_0|^{-n}\qquad(n\ge3).
\]
Therefore
\[
\mu_n=-\frac{1}{n}\Big(\frac{1}{z_0^{\,n}}+\sum_{\alpha\ne0}\frac{1}{z_\alpha^{\,n}}\Big)
\]
has the sign of `-z_0^{-n}` and is nonzero for every `n>=3`. Since `z_0=-r`, that sign is `-(-1)^n r^{-n}=(-1)^{n+1}r^{-n}`. For `n=1,2`, exact rational arithmetic gives `mu_1=1/8>0`, `mu_2=-19/3456<0`, which matches the same sign law. This proves the main theorem and the all-`N` closure obstruction.

---

## 3. Certified computation (`checks.py` -> `checks.log`, 24 PASS / 0 FAIL)

Run from `the working archive report`:
```
python3 checks.py > checks.log
```
Key verified items (all `Fraction` assertions):
- exact `mu_n` for `n=1..40` via the recurrence `mu_n=c_n-(1/n)sum_{k=1}^{n-1} k mu_k c_{n-k}`; all nonzero and alternating (`+-...+-`);
- exact `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`;
- Routh table on `Q(u)`: degree 10, 9 right-half-plane roots, 1 inside `|z|<50`, all pivots nonzero;
- rational grid min lower bound `0.826109644` at `z=50i`, derivative bound `D=22.983932`, uniform Rouché lower bound `L=0.596270323`, tail upper bound `2.2261e-15`, `tail<L`;
- tail ratio at `k=11`: `50/(12*13^3)=0.001896<1/2`; exact alternating enclosures `C(-9.6343)<0<C(-9.6342)`;
- all-`n` tail ratio bounds: `n=3..10 = 0.363413, 0.068469, 0.013019, 0.002487, 0.000476, 0.000091, 0.000018, 0.000003` (all `<1`);
- elementary constants `(27/10)^4>50`, `(119/100)^4>2`, `69/100<ln 2`.

Independent numerical sanity (not used in proof; exploratory scripts under `src/`): the real zero is `z_0=-9.6342700037794497...`, derivative `C'(z_0)≈0.0836687785`, and numerical winding of `C` gives one zero for radii `R<~70` and no further zero through `|z|<=50`; the next zero appears only between `R=70` and `R=100`. This is consistent with the certified isolation radius 50 and explains the very small tail ratio.

---

## 4. Red-team audit

1. **Does the theorem rely on an unproved analytic input?** No for the cumulant theorem: `C` is explicit, the Hadamard order bound is proved, zero isolation/Rouché/Routh are exact rational certificates, and the zero-tail domination uses Jensen plus elementary inequalities. The surface identity `A_n=(n+1)^{-3}` used in the exact-RG corollary is proved in Lemma 1. earlier report's leading-weight reduction is cited and its algebra was already independently checked there; the only new input supplied here is `mu_n != 0` for all `n`.
2. **Sign/convention check.** The partial-fraction/Hadamard formula has a minus sign: `log C = -sum_{n>=1}(1/n)(sum z_alpha^{-n})z^n`. With `z_0<0`, this predicts `mu_1>0`, `mu_2<0`, `mu_3>0`, etc., matching exact `mu_1..mu_6` and earlier report's exact signs through `n=30`. The leading mismatch is `predicted-exact = -mu_{N+1}`, matching earlier report's `N=1: +19/3456`, `N=2: -31/82944`, `N=3: +43339/1492992000`.
3. **Rouché constant check.** The exact grid uses points on the circle, not the disk; `2D/S` is a valid upper bound on `|dP/dtheta| * Δtheta` because the maximum angular gap is `<=2/S`. `L=0.596` has a margin of over 14 orders of magnitude above the tail `2.226e-15`; no floating-point comparison is used (sqrt lower bound is obtained by integer `isqrt`, and comparisons are `Fraction`).
4. **Routh boundary check.** All ten first-column entries are nonzero; `P_10` has no pure-imaginary `u` roots (equivalently no unit-circle `z` roots), and the independent Rouché lower bound also excludes `|z|=50` roots. The Cayley transform is degree-preserving because `Q(1)=2^{10}b_{10} !=0`.
5. **Quantifier/scope check.** This is a no-go for the **finite-`N` single-plaquette exponential class** at leading `t`-weight. It does not address: infinite-dimensional/growing-cutoff coarse laws, non-single-plaquette or nonlocal trial actions, finite-`beta` positivity/landing beyond leading formal weight, or actual 4D SU(2) Wilson `(UCM)` at the crossover. No actual Wilson result is claimed.

---

## 5. Consumer bridge and route-map update

- **Opening 9 / exact-RG closure ledger:** upgrade "general all-`N` closure `OPEN`; exact `N<=29`" to **`PROVED` all-`N` obstruction at leading `t`-weight**, with explicit mismatch `-mu_{N+1}` for every `N`. The remaining surviving class is the nonlocal/growing-cutoff/non-Wilson coarse-action class (`(UCM)`/terminal landing at crossover), still `OPEN`.
- **Downstream consumers:** any exact-RG trial action using `exp(sum_{k=1}^N lambda_k chi_k)` with fixed `N` cannot match the one-step blocked 4D SU(2) Wilson marginal beyond order `t^{4N}`; 'adding one more coupling' only pushes the unavoidable mismatch to the next order `t^{4(N+1)}`, never eliminates it. This kills finite-`N` rescue attempts uniformly in `N` and prevents repeated N-by-N closure searches from being classified as new routes.
- **What remains live:** nonlocal pair/cube couplings (the `beta^10` covariance obstruction already requires pair data), infinite-dimensional character tails, and actual Wilson crossover analysis. The theorem does **not** repair mass-gap route or mass-gap routeI.

---

## 6. Files and reproduction

- `REPORT.md` - this report.
- `checks.py` - pure-stdlib exact `Fraction` certificate (24 assertions, deterministic, no file reads).
- `checks.log` - run output: `TOTAL PASS=24 FAIL=0`.
- `src/` - exploratory probes (`find_root.py`, `probe_zeros*.py`, `mu_exact.py`, etc.) and credit-copied internal helper files; not used for the certificate.
- Credit: earlier report (Opening 9 reduction, leading-weight closure formula and initial `N<=29` computation), earlier report/028/084 (planar amplitude special cases), and the report synthesis ledger. No external unlicensed material used.

**Final labels:** main analytic theorem `PROVED`; all-`N` single-plaquette exponential closure obstruction `PROVED` (given Lemma 1 and earlier report reduction); exact certificate `PROVED` by check; actual 4D SU(2) Wilson `(UCM)`, `(H2)`, `E`, `P`, continuum limit, and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
