# Actual-Wilson two-sided-range ceiling: certified beta windows at T=1,2 and sharp no-go at T>=3

## Integrator card

| Field | Entry |
|---|---|
| **Claims / labels** | **Theorem 1 (`PROVED`, exact operator algebra):** for the actual 4D SU(2) Wilson transfer operator on any finite spatial torus, `T_D=D^{1/2}KD^{1/2}`, `mI<=K<=MI`, `m=e^{-3 beta L^3}`, `M=e^{3 beta L^3}` (three spatial plaquettes per site), and every integer time `T>=1`, `X_T=log(Tr T_D^T/lambda_max(T_D)^T) >= log(1+(m/M)^T sum_{i>=1}(d_i/d_0)^T)`. **Theorem 2 (`PROVED`, actual 4D SU(2) Wilson, one-site spatial torus `(1,1,1)`, `T=1`):** for every coupling `beta in [1/5000, 8/5]`, including `beta=1`, `X_1>c=1/8192`; the certified rational lower bound exceeds `1.17 c` at the endpoints and is `>408 c` at `beta=1/6`. **Theorem 3 (`PROVED`, actual 4D SU(2) Wilson, `(1,1,1)`, `T=2`):** for every `beta in [1/30, 12/25]`, `X_2>c` (certified endpoint lower bounds `>1.12 c`; `>5.78 c` at `beta=1/6`). **Theorem 4 (`PROVED`, sharp method no-go):** on `(1,1,1)` for every `T>=3` and every `beta>0`, the two-sided-range lower bound for `X_T` is strictly `< c`; it can never certify a ceiling there. **Theorem 5 (`PROVED`, principal-geometry no-go):** for every spatial torus side `L>=2`, every `T>=3`, and every `beta>0`, the two-sided-range lower bound is strictly `< c`. **Corollary (`PROVED`):** for every fixed box, the two-sided-range bound tends to `0` as `beta->infinity`. |
| **Scope** | Theorems 2-3 are actual 4D SU(2) Wilson finite-box statements on the non-principal one-site spatial geometry `(1,1,1)` with time `T=1,2`; they are not the moving principal geometry `(2T)^3 x T` and do not prove or refute `(B_tun)`, `(FL_princ)`, or any continuum/Wall statement. Theorems 4-5 are statements about the exact two-sided-range lower bound (the only exact actual-Wilson lower-bound mechanism inherited from the `beta=1` slab theorem); they do **not** assert the actual Wilson `X_T<c` on those boxes, where actual Wilson remains `OPEN`. The weak-coupling corollary is asymptotic about the method, not an actual-Wilson upper bound. |
| **Exact constants** | `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157306...`; `delta>c` (`delta in (c,2c)`). At `beta=1`: `r=I_2(1)/I_1(1)=c_1/c_0 in (0.24019,0.24020)`, `Q=1+3r+6r^2+5r^3 in (2.13602683409403,2.13602683409405)`, `x=e^{-6}(Q-1)>0.00281592898776`, `X_1>=x-x^2/2>0.00281196425972=23.0356...c`. Certified intervals: `T=1` on `[1/5000,8/5]`; `T=2` on `[1/30,12/25]`. No-go bounds: one-site `T=3` three-region upper bounds `<0.852 delta`, `<0.529 delta`, `<0.0044 delta`; principal `L>=2,T>=3` bounds `<0.109 delta` (`x<=1`) and `<e^{-230}` (`x>=1`). |
| **Files** | `REPORT.md`, `CLAIM.md`, `checks.py` (pure Python 3 stdlib, exact `fractions.Fraction` intervals, deterministic, reads no files), `checks.log` (**25 PASS / 0 FAIL**). |
| **Public one-line summary** | Exact rational proof that the actual 4D SU(2) Wilson transfer trace exceeds `1/8192` on certified coupling windows of the one-site `T=1` and `T=2` finite boxes, plus a sharp theorem that the two-sided range bound cannot certify any ceiling for `T>=3` or on any spatial torus of side `>=2` at `T>=3`, and decays at weak coupling. |
| **Opening exploited** | Exact two-sided sharp bound and actual-Wilson `beta=1,T=1` slab ceiling (`e^{-3 beta}<=K<=e^{3 beta}`, `mI<=K<=MI`, `T_D=D^{1/2}KD^{1/2}`); exact Bessel character diagonal `D_n=prod_i c_{n_i}`, `c_n=2I_{n+1}/beta`, and multiplicities `1,3,6,5` on `(1,1,1)`; tuned-box strict-margin equivalence `(FL)` and fixed/slow-box scope audit. |
| **Ledger item moved** | C01-L1 ("Actual 4D SU(2) Wilson `X_N(s)<=1/8192` at one pinned tuned box, or an exact unavoidable ceiling `>c`"). Fixed-slice actual-Wilson sub-status is advanced from the single point `(beta=1,T=1)` to certified `beta`-intervals at `T=1` and `T=2`, and the inherited two-sided mechanism is proved unable to decide any `T>=3` or moving-principal box. The moving principal tuned-box statement `(B_tun)`/`(FL_princ)` remains `OPEN`, with its precise missing Wilson-specific lemma isolated in §5. |

---

## 1. Setup and the general two-sided range bound (`PROVED`)

Consider the finite 4D SU(2) Wilson box with spatial three-torus `Lambda_L=(Z/LZ)^3` (side `L>=1`), time extent `T>=1` (integer), inverse coupling `beta>0`. The gauge-invariant Hilbert space on one time slice is the subspace of `tensor_{e spatial} L^2(SU(2))` invariant under site gauge transformations. The actual normalized transfer operator is

\[
T_D=D^{1/2}KD^{1/2},\qquad
D=\bigotimes_{e} D_e,\quad D_e=\sum_{n\ge0} (2n+1)c_n(\beta)\,\chi_n,\quad
c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta}>0,
\]
\[
K=\prod_{p\subset\Lambda_L}\omega(U_p),\qquad \omega(g)=e^{\beta\cos\theta_g},\quad \cos\theta_g=\tfrac12\operatorname{tr}g.
\]

Here the product runs over the `P=3L^3` spatial plaquettes, `D` is diagonal in the link representation basis with eigenvalues `d_n=prod_e c_{n_e}(\beta)` and trace-class since `c_n` decays super-exponentially, and

\[
e^{-3\beta L^3}I\le K\le e^{3\beta L^3}I. \tag{1.1}
\]

Let `d_0>=d_1>=...` be the decreasing eigenvalues of `D` on the gauge-invariant subspace and `lambda_0>=lambda_1>=...` those of `T_D`. Since `I_nu(beta)` is decreasing in the order `nu>=0`, `c_0>c_1>...>0`, so `d_0=c_0^{3L^3}>0` (all links trivial is gauge invariant). From (1.1) and min-max monotonicity, `mD<=T_D<=MD` with `m=e^{-3 beta L^3}=e^{-beta P}`, `M=e^{3 beta L^3}=e^{beta P}`, hence

\[
m d_i\le \lambda_i(T_D)\le M d_i\qquad(i\ge0). \tag{1.2}
\]

**Theorem 1 (`PROVED`).** For every `beta>0`, every `L>=1`, every integer `T>=1`,

\[
\boxed{\;
X_T:=\log\frac{\operatorname{Tr}(T_D^T)}{\lambda_{\max}(T_D)^T}
\ge
\log\!\left(1+e^{-2\beta P T}\sum_{i\ge1}\Big(\frac{d_i}{d_0}\Big)^T\right),
\qquad P=3L^3.
\;} \tag{1.3}
\]

*Proof.* From (1.2), `lambda_0(T_D)^T <= (M d_0)^T` and, term by term for `i>=1`, `lambda_i(T_D)^T >= (m d_i)^T`. Summing gives `Tr(T_D^T)-lambda_0^T >= sum_{i>=1}(m d_i)^T`; divide by `lambda_0^T` and use `(m/M)^T=e^{-2 beta P T}`. `square`

This is the earlier report theorem in the exact generality needed below; on `L=1,T=1` it is their Theorem 1 with `P=3`. The equality witness for the two-sided class is `K_*=mI+(M-m)P_0` (which is not the actual multiplication `K`), so (1.3) is sharp for the class `mI<=K<=MI`; whether actual Wilson `K` improves it is the Wilson-specific question left open in §5.

---

## 2. Actual-Wilson ceilings on certified `beta` windows (`PROVED`)

Work on the one-site spatial torus `L=1` (`P=3`), where the gauge-invariant space decomposes by triples `(n_1,n_2,n_3)` of link representations. The eigenvalues of `D` are `d(n_1,n_2,n_3)=c_{n_1}c_{n_2}c_{n_3}`, with `d_0=c_0^3` and `r:=c_1/c_0=I_2(\beta)/I_1(\beta)\in(0,1)`. For `n_i<=1`, the exact gauge-invariant multiplicities are

\[
(0,0,0):1,\qquad (1,0,0)\text{ permutations}:3,\qquad
(1,1,0)\text{ permutations}:6,\qquad (1,1,1):5,\qquad 1+3+6+5=15. \tag{2.1}
\]

(These follow from `End(V_1)=1\oplus 3`, i.e. `Inv(End(V_1)^{\otimes k})` dimensions `1,1,2,5` for `k=0,1,2,3`.) Since all `c_n>0`, restricting the sum in (1.3) to these states gives for every `beta>0`:

\[
T=1:\quad X_1\ge \log\!\left(1+e^{-6\beta}\big(3r+6r^2+5r^3\big)\right), \tag{2.2}
\]
\[
T=2:\quad X_2\ge \log\!\left(1+e^{-12\beta}\big(3r^2+6r^4+5r^6\big)\right). \tag{2.3}
\]

The exponents are exactly `(d_i/d_0)^1`: `r,r,r^2,r^3`; and `(d_i/d_0)^2`: `r^2,r^4,r^6`.

**Theorem 2 (`PROVED`, actual 4D SU(2) Wilson, `L=1`, `T=1`).** For every real `beta in [1/5000, 8/5]`,

\[
X_1>\frac1{8192}.
\]

*Proof.* The function `r(beta)=I_2(beta)/I_1(beta)` is strictly increasing in `beta` because both Bessel functions have positive power series in `beta`. On a rational subinterval `[a,b]`, writing `I_k(x)=sum_{m>=0}(x/2)^{k+2m}/(m!(k+m)!)` gives outward-rounded rational enclosures `I_k(x) in [I_k^-(x),I_k^+(x)]`, so `r(beta)>=I_2^-(a)/I_1^+(b)`. Then `e^{-6 beta}>=e^{-6b}` and the polynomial `P_1(r)=3r+6r^2+5r^3` is increasing for `r>0`, giving a rational lower bound on `e^{-6 beta}P_1(r(beta))` on `[a,b]`. Adaptive exact bisection of `[1/5000,8/5]` verifies this lower bound exceeds `delta=e^c-1` on every subinterval (41 leaves; `checks.py`), hence `e^{-6 beta}(Tr D/d_0-1)>delta` and `X_1>log(1+delta)=c`. `square`

Certified endpoint/peak values: at `beta=1/5000` the lower bound is `>1.227 c`; at `beta=8/5` it is `>1.176 c`; at `beta=1/6` it is `>408.6 c` (rational lower bound `>0.049` on the exponent). The point `beta=1` gives `X_1>=0.00281196425972>23c`, recovering the earlier report slab ceiling as a special case.

**Theorem 3 (`PROVED`, actual 4D SU(2) Wilson, `L=1`, `T=2`).** For every real `beta in [1/30, 12/25]`,

\[
X_2>\frac1{8192}.
\]

*Proof.* Same argument with the increasing polynomial `P_2(r)=3r^2+6r^4+5r^6` and exponent `e^{-12 beta}`. Exact bisection (39 leaves; `checks.py`) certifies `e^{-12 beta}P_2(r(beta))>delta` on the whole interval. Certified endpoint lower bounds are `>1.144 c` at `beta=1/30` and `>1.125 c` at `beta=12/25`; at `beta=1/6` the lower bound exceeds `5.78 c`. `square`

These two theorems enlarge the actual-Wilson region where the exact unavoidable ceiling `X_T>c` is proved from the single point `(beta,T)=(1,1)` to two certified two-dimensional parameter regions. They are still fixed-geometry finite-box statements (one-site spatial torus); the spatial side `(1,1,1)` does not grow with `T`, so neither theorem addresses the principal moving box `(2T_N)^3 x T_N`.

---

## 3. Sharp no-go for the two-sided mechanism at `T>=3` and on `L>=2` (`PROVED`)

The bound (1.3) uses only `mI<=K<=MI` and the exact spectrum of `D`. We now show it is **strictly below `c`** for every `beta>0` once `T>=3` on the one-site slice, and once `L>=2,T>=3` on any spatial torus. Thus no sharper computation of the `D` spectrum can make this mechanism certify a ceiling on the moving principal box, where `T_N=Ns->infinity` and `L_N=2T_N>=6`.

### 3.1 A Bessel comparison lemma

For `x:=beta/2>0` and `r_n:=c_n/c_0=I_{n+1}(\beta)/I_1(\beta)`:

\[
r_n\le 1 \quad(n\ge0),\qquad
r_n\le e^{x^2/(n+2)}\,\frac{x^n}{(n+1)!}\quad(n\ge1). \tag{3.1}
\]

*Proof.* The bound `r_n<=1` is the standard monotonicity of `I_\nu(\beta)` in `\nu>=0`. For the second inequality factor the positive series:

\[
I_{n+1}(\beta)=\frac{x^{n+1}}{(n+1)!}\sum_{k\ge0}\frac{x^{2k}}{k!(n+2)\cdots(n+1+k)}
\le \frac{x^{n+1}}{(n+1)!}\sum_{k\ge0}\frac{(x^2/(n+2))^k}{k!}
=\frac{x^{n+1}}{(n+1)!}e^{x^2/(n+2)},
\]
and `I_1(\beta)=x\sum_{k\ge0}x^{2k}/(k!(k+1)!)>=x`. Divide. `square`

Define `S_T(x):=sum_{n>=0}(2n+1)^2 r_n^T`. Since `0<r_n<=1`, `S_T<=S_3` for all `T>=3`. For `T=3`, using `e^{3x^2/(n+2)}<=e^{x^2}` and `(2n+1)^2/((n+1)!)^3 <=(9/8)/8^{n-1}` (equality at `n=1`; ratio test for `n>=2`), we get for `0<x<=1`:

\[
S_3(x)\le 1+e^{x^2}\,\frac{(9/8)x^3}{1-x^3/8}. \tag{3.2}
\]

For `x>=1`, put `M=ceil(4x)`. Split `n<=M` (use `r_n<=1`) and `n>M` (use (3.1)); then `x^2/(n+2)<=x/4`, `x/(n+2)<1/4`, and the geometric polynomial sum is bounded by `2`, giving the elementary bound

\[
S_3(x)\le 286x^3+2e^{3x/4}(10x+3)^2\le 624\,e^{3x/4}x^3. \tag{3.3}
\]

(At `x>=1`, `M<=5x`, `sum_{n=0}^M(2n+1)^2=(M+1)(2M+1)(2M+3)/3<=286x^3`; the tail factorial factor is `<=1`.)

### 3.2 One-site slice `L=1`, all `T>=3`

For `L=1`, `P=3`, `d_i/d_0` are products of three `r_n`'s; full-space domination gives

\[
\sum_{i\ge1}(d_i/d_0)^T\le S_T(x)^3-1\le S_3(x)^3-1,
\]
because the gauge-invariant subspace is a subspace of the full three-link tensor product and all weights are positive. By (1.3), the two-sided-range exponent is at most

\[
A_3(x):=e^{-36x}\big(S_3(x)^3-1\big). \tag{3.4}
\]

**Theorem 4 (`PROVED`, one-site no-go).** For every `x>0` (`beta=2x>0`), `A_3(x)<delta`, hence the right side of (1.3) for `T=3` is `<c`, and for every `T>=3` it is `<c` a fortiori.

*Proof.* Three regions.

(i) `0<x<=1/5`. By (3.2), `S_3<=1+1.2x^3` (checked: `e^{1/25}*(9/8)/(1-1/1000)<1.2`). Then `S_3^3-1<=3(1.2x^3)+3(1.2x^3)^2+(1.2x^3)^3`. On `(0,1/5]`, `x^k e^{-36x}` is maximized at `x=k/36` if this lies in the interval, otherwise at the right endpoint. This yields

\[
A_3(x)\le 3.6\frac1{12^3}e^{-3}+4.32\frac1{6^6}e^{-6}+1.728\frac1{5^9}e^{-7.2}<0.852\,\delta. \tag{3.5}
\]

(ii) `1/5<=x<=1`. By (3.2) and `e^{x^2}<=e`, `1/(1-x^3/8)<=8/7`, `S_3<=1+3.5x^3`. Hence

\[
A_3(x)\le 10.5x^3e^{-36x}+36.75x^6e^{-36x}+42.875x^9e^{-36x}.
\]
On `[1/5,1]`, the first two terms are maximized at `x=1/5` (their unconstrained maxima `1/12,1/6` lie below `1/5`), and the third at `x=1/4`:

\[
A_3(x)\le \big(10.5\,5^{-3}+36.75\,5^{-6}\big)e^{-7.2}+42.875\,4^{-9}e^{-9}<0.529\,\delta. \tag{3.6}
\]

(iii) `x>=1`. By (3.3), `S_3^3 e^{-36x}<=624^3 e^{-33.75 x}x^9`. Since `x^9 e^{-33.75(x-1)}` is decreasing for `x>=1` (derivative `9/x-33.75<0`), this is `<=624^3 e^{-33.75}<0.0044\,\delta`.

In all cases `A_3(x)<delta`, so `log(1+A_3)<log(1+delta)=c`. For `T>3`, `r_n^T<=r_n^3` and `e^{-6 beta T}<=e^{-18 beta}`, so the exponent is even smaller. `square`

### 3.3 Spatial torus `L>=2`, all `T>=3`

Now `P=3L^3=3z` with `z=L^3>=8`, `m/M=e^{-6 beta z}`, and (1.3) has exponent `e^{-6 beta z T}(S_T^{3z}-1)`, `x=beta/2`, so `e^{-12xTz}=e^{-4xTN}` with `N=3z>=24`.

**Theorem 5 (`PROVED`, principal-geometry no-go).** For every `L>=2`, `T>=3`, `beta>0`, the two-sided-range exponent in (1.3) is `<delta`; hence (1.3) is `<c`.

*Proof.* Since `S_T<=S_3` and `S_3>=1`, set `s=S_3-1`. For `0<x<=1`, (3.2) gives `S_3<=1+3.5x^3` (as in (ii)). Then

\[
e^{-4xTN}(S_3^N-1)\le e^{-4xTN}N s\,e^{Ns}
=Ns\,e^{-N(4xT-s)}
\le 84x^3 e^{-204x},
\]
using `N>=24`, `T>=3`, `4xT-s>=12x-3.5x^3>=8.5x`. The maximum of `84x^3e^{-204x}` on `(0,1]` is at `x=3/204=1/68`, giving `84(1/68)^3e^{-3}<0.109\,\delta<delta`.

For `x>=1`, (3.3) gives `ln S_3<=ln624+0.75x+3ln x`. Using `ln624<6.44` and `ln x<=x-1`,

\[
12xT-\ln S_3\ge 36x-(6.44+0.75x+3x-3)=32.25x-3.44\ge 28.81.
\]
Then `e^{-12xTz}(S_3^{3z}-1)<=exp(-z(12xT-lnS_3))<=e^{-8\cdot28.81}<e^{-230}<delta`. `square`

**Corollary (`PROVED`, weak-coupling decay of the mechanism).** For every fixed finite box (`L,T` fixed), the two-sided-range bound (1.3) tends to `0` as `beta->infinity`. Indeed for `x>=1`, `S_T<=S_1<=687e^{x/4}x^3` (same `M=ceil(4x)` cutoff with `T=1`; geometric sum `sum(j+1)^2 4^{-j}`), so the exponent is at most `(687x^3)^P e^{-4xPT+3Px/4}=(687x^3)^P e^{-xP(4T-3/4)}->0` since `T>=1,P>=3`.

**Scope warning.** Theorems 4-5 do **not** say actual Wilson `X_T<=c` on those boxes. They prove that the two-sided range class `mI<=K<=MI`, even with the exact `D` spectrum, is too weak to certify a ceiling there; actual Wilson `X_T` may still exceed `c` because the actual multiplication `K` can beat its pointwise lower bound on excited states. The weak-coupling corollary is a statement about the method only.

---

## 4. Shortest proof chain and inherited-claim audit

1. **Finite-box trace identity (`PROVED`, exact algebra).** With normalized positive eigenvalues `1=r_0>=r_1>=...`, `X_T=log(1+theta_T)`, `theta_T=sum_{j>=1}r_j^T`, `delta=e^c-1`, `a_*=log(1/delta)`: `X_T<=c <=> theta_T<=delta <=> q_T-log M_eff>=a_*`, where `q_T=-T log r_1`, `M_eff=sum_{j>=1}(r_j/r_1)^T`. This is independent of the two-sided bound and remains the exact reduction to `(FL)`.
2. **Actual Wilson range (`PROVED`, exact).** `K=prod_{p}omega(U_p)`, `omega=e^{beta cos theta} in [e^{-beta},e^{beta}]`; with `P=3L^3` spatial plaquettes, `e^{-3 beta L^3}<=K<=e^{3 beta L^3}`. On `L=1` this is `e^{-3 beta}<=K<=e^{3 beta}`, m/M=`e^{-6 beta}`, exactly the earlier report input.
3. **Theorem 1 two-sided bound (`PROVED`, this report).** Min-max monotonicity and termwise sum; valid all `beta,L,T`.
4. **Multiplicity/spectrum facts (`CHECKED`).** `c_0>c_1>...>0`; `d_0=c_0^{3L^3}`; `(1,1,1)` multiplicities `1,3,6,5`, total 15; `r=I_2/I_1 in (0,1)`. `checks.py` prints exact Bessel enclosures at `beta=1`: `r in (0.24019,0.24020)`, `Q in (2.13602683409403,2.13602683409405)`, `x=e^{-6}(Q-1)>0.00281592898776`, `X_1>=x-x^2/2>0.00281196425972=23.0356...c`.
5. **Certified actual-Wilson windows (`PROVED`, Theorems 2-3).** Exact rational interval arithmetic on Bessel power series with positive tails; adaptive bisection logs in `checks.log`. No floating-point input enters any assertion.
6. **Sharp method no-go (`PROVED`, Theorems 4-5).** Bessel comparison lemma (3.1), exact `S_3` upper bounds (3.2)-(3.3), and elementary one-variable maxima; rational `exp` enclosures for the constants checked in `checks.py`.
7. **Factor audit inherited from the `beta=1` slab chain (`CHECKED`).** `u=32/63`; `u^8/64=2^34/63^8=6.9230179...e-5<c`; `u^{15/2}/64<c` (via `u^15/4096<c^2`); `u^7/64>c`; and `u^{17/2}/64<u^8/64` (factor 17 gives exponent `17/2>8`). These match the corrected earlier report Theorem 2 constants; no erratum found.
8. **Quoted inputs not used.** The strict-margin equivalence `(FL)` and the quoted contraction inequality (v4 Theorem 13(a)) are not used in Theorems 1-5; they remain quoted inputs of the inherited consumer chain only. No new claim is made about them.

---

## 5. Ledger status change and precise remaining failing lemma

**C01-L1 status move.** The actual-Wilson fixed-box ceiling `X_T>c` is promoted from the isolated slab point `(beta=1,T=1)` on `(1,1,1)` to:

- `T=1`, every `beta in [1/5000, 8/5]` (actual 4D SU(2) Wilson, Theorem 2);
- `T=2`, every `beta in [1/30, 12/25]` (actual 4D SU(2) Wilson, Theorem 3);
- sharp no-go: the two-sided range mechanism proves no ceiling at any `beta` for `T>=3` on `(1,1,1)` and for `L>=2,T>=3` on any spatial torus (Theorems 4-5), and decays to `0` at weak coupling on every fixed box.

**What remains `OPEN`.** The moving principal box `(2T_N)^3 x T_N`, `T_N=floor(Ns)`, `beta_N->infinity` along an asymptotic-freedom tuning, is untouched: `(B_tun)`/`(FL_princ)` remain `OPEN`. The exact failing lemma is unchanged in form:

\[
(FL_{princ})\qquad \exists s>0\ \exists N_0\ \forall N\ge N_0:\quad
q_{T,N}(s)-\log M_{\mathrm{eff},N}(s)\ge a_*,
\]
equivalently a uniform upper bound on `theta_N(s)=sum_{j>=1}r_j(N,s)^{T_N}` at one unscaled `s`. What the present results add is a precise structural obstruction for the shortest inherited proof route: any proof that bounds `K` only by its pointwise range `e^{-3 beta L^3}<=K<=e^{3 beta L^3}` and uses the exact `D` spectrum **cannot** establish `(FL_princ)` on principal boxes with `T_N>=3`, because the resulting lower bound is strictly `<c` for every coupling. A proof of `(B_tun)` must therefore add a genuine Wilson-specific input beyond the two-sided range-e.g. a lower bound on `K` on the excited (mean-zero/character) subspace, or a direct lower bound on `Tr(T_D^{T_N})/lambda_max^{T_N}` exploiting the product/Fourier structure of `K=prod_p omega(U_p)`. No such bound is proved here or inherited from the seeds.

---

## 6. Reproduction and files

- `checks.py`: pure Python 3 standard library (`fractions.Fraction` only), deterministic, reads no files; exits `0` only on `0 FAIL`.
- `checks.log`: captured run, **25 PASS / 0 FAIL**.
- Files: `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.

**Final labels.** Theorem 1: `PROVED` (exact finite-dimensional operator algebra, all finite spatial boxes). Theorems 2-3: `PROVED` actual 4D SU(2) Wilson finite-box statements on the one-site spatial torus, certified exact rational arithmetic; non-principal geometry, not continuum, not `(B_tun)`. Theorems 4-5 and Corollary: `PROVED` sharp no-go/decay for the two-sided-range class bound; not actual-Wilson upper bounds. Actual 4D SU(2) Wilson `(B_tun)`, `(FL_princ)`, `(P)`, Smith `E`, mass gap, and Wall-II remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
