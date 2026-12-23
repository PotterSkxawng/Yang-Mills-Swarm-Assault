# Weighted dilation-defect inverse and p4 logarithmic endpoint

**Slot:** report (E2 Exploit-Bridge, Opening 31) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. Every theorem below is exact algebra/calculus about the dilation operator and abstract positive partition-function classes unless an actual-Wilson hypothesis is explicitly named. **No claim below proves `(R_p)`, a logarithmic defect bound, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, or a mass gap for actual 4D SU(2) Wilson.** Actual-Wilson targets remain **OPEN**.

---

## 0. Verdict at a glance

1. **Exact weighted inverse theorem (`PROVED`, Theorem 1).** On a one-sided dyadic ray with positive weight `w=(w_j)_{j>=0}`, `X_w={f: ||f||_w=sup_j |f_j|/w_j<inf}`, define
   \[
   q(w):=\sup_j \frac{w_{j+1}}{w_j},\qquad
   K(w):=\sup_j\frac1{w_j}\sum_{m\ge0}16^{-(m+1)}w_{j+m}.
   \tag{0.1}
   \]
   Then `T f_j:=16 f_j-f_{j+1}` is bounded on `X_w` iff `q(w)<inf`, with exact norm `||T||=16+q(w)` (attained by `f_j=(-1)^j w_j`); and **`T` is a bounded bijection with bounded inverse iff `K(w)<inf`**, with exact norm `||T^{-1}||=K(w)` (attained by `g=w`). Thus `K(w)<inf` is the exact weight criterion replacing the power exponent condition `p<4`.
2. **Exact canonical equivalence for arbitrary weights (`PROVED`, Theorem 2).** For canonical residuals (`rho_j/16^j -> 0`), the defect bound `||T rho||_w <= C_D x_K` is equivalent to the residual bound `||rho||_w <= C x_K` **iff `K(w)<inf`**, with exact constants `K(w)` (defect -> residual) and `16+q(w)` (residual -> defect). This generalizes the power-weight constants `1/(16-2^p)` and `16+2^p` and gives the exact sharpness criterion when `K(w)=infinity` (finite-support canonical pairs with unbounded norm).
3. **Endpoint log-loss theorem at p=4 (`PROVED`, Theorem 3).** For `w^{(b)}_j:=16^j/(j+1)^b` (`b>0`, i.e. `S_j^4/(log_2(2S_j/S_0))^b`):
   - `K(w^{(b)})=+infinity` for **every** `b>0`; `T` on `X_{w^{(b)}}` is bounded, injective (kernel trivial) but **not surjective**, and the same-weight inverse is unbounded.
   - For **`b>1` only**, `T^{-1}:X_{w^{(b)}} -> X_{w^{(b-1)}}` is bounded with **exact norm `zeta(b)/16`**, attained by `g=w^{(b)}`. Pointwise the amplification factor is `h(j+1)/16`, `h(n):=n^{b-1}\sum_{k>=n}k^{-b}`, decreasing from `zeta(b)` to `1/(b-1)`. Hence **one logarithmic power is lost**: `R_b => D_b => R_{b-1}` with constants `32` and `zeta(b)/16`, and both inclusions are strict.
   - At `b<=1` no useful logarithmic saving survives: `D_b` holds for compact-support canonical pairs while even `R_0` (`S^4` residual bound) fails; `b=1` is the harmonic endpoint line.
   This is the exact "p=4 log loss": to gain a residual bound of order `S^4/(log S)^{b-1}` one needs a defect saving `S^4/(log S)^b` with `b>1`; saving `b<=1` is not convertible.
4. **Positive logarithmic resonance tower (`PROVED` algebra; `COUNTEREXAMPLE` abstract positive-partition class, Proposition 4).** For every `b>0` there is a positive partition-function tower (`Z_N(S)=exp(f_N(S))>0`, zero bulk pressure `F_N=0`, exact canonical subtraction) on the side class `{2^j 3^k: j>=0, k>=1}` such that the defect difference satisfies the `w^{(b)}` bound with constant `1`, while the canonical residual violates the same `w^{(b)}` bound with lower bound `(K+1)/(16*2^b)` at the peak of level `K`. For `b>1` it satisfies the sharp `w^{(b-1)}` bound with constant `zeta(b)/16`. This extends the report `p=4` tent tower to every logarithmic weight and makes the endpoint threshold exact in a positive class.
5. **Slowly varying weights (`PROVED`, Proposition 5).** For `w_j=2^{pj}L_j` with `p<4`, if `L_{j+m}/L_j <= C(m+1)^A` then `K(w)<inf` (so slowly varying polynomial/log factors are harmless below the endpoint). At `p=4`, any `L_j` with `L_{j+m}/L_j <= 1/c` for `m<=epsilon j` has `K(w)=infinity` (because `K_j >= c epsilon j/16 -> infinity`); in particular polynomial/log slowly varying `L_j` never restore a bounded inverse at `p=4`. The log-slope family `L_j=(j+1)^b` is the exact quantitative model with blow-up rate linear in `j`.
6. **Exact-orbit cancellation (`PROVED`, Corollary 6).** On each dyadic ray, exact defect equality `D_N=D_K` for all `j>=0`, together with the canonical condition `rho_j/16^j -> 0`, forces `rho_can=0` on that ray. This is **weight-free** (holds at `p=4` and for all log weights) and does not require `K(w)<inf`; conversely `rho_can=0` on all sides gives the exact-orbit identity `Z_N(S)=exp((F_N-F_K)S^4)Z_K(S)` for all `S`. It supplies no seed bound on `D_K` itself.
7. **Bridge constants and consumer chain (`PROVED-CONDITIONAL`/`QUOTE`).** Under the report uniform all-torus polymer-tail hypothesis `(UPT)`, the residual bound `C_poly x_K <= C_poly A_0 L^{-(a-upsilon)K}` converts via the `w=1` (`p=0`) theorem to a defect bound with exact factor `17` (`||T||=17`, `||T^{-1}||=1/15`), and back to a residual bound with the exact round-trip factor `17/15`. `(UPT)` still implies `(R_0)` and `E` directly; it is strictly stronger than `(CB0)` and `(UCA)` and remains **OPEN** for actual Wilson. Coexistence towers show locality+gauge invariance+reflection positivity+positivity+bounded action+exact RG do not imply any `p<4` bound; the log tower sharpens this to all logarithmic endpoint weights.
8. **External calibration (via report; no new external input).** The rStation forced-Hessian/Bakry-Emery claims (#2 `beta_W<1/8`, #11 `beta_W<9/56`; AI-generated, unrefereed, no explicit licence) and classical Balaban/strong-coupling controls are fixed-spacing/small-coupling statements in lattice side `M`; they do not provide a `p<4` or `b>1` logarithmic defect bound along the tuned weak-coupling trajectory (`beta_N(h)>=e^{20}/2`; internal small-coupling window `beta_c=0.00183687...`, ratio `~1.32e11` from report). They leave all actual-Wilson targets **OPEN**.

---

## 1. Setting, notation, and exact operator algebra

Fix a dyadic ray `O={S_j=2^j S_0: j>=0}` (`S_0>0`; equivalently set `S_0=1`, `S_j=2^j`). Write `f_j:=f(S_j)`. The dilation-defect operator is
\[
(\mathcal T f)(S):=16f(S)-f(2S)\qquad\Longleftrightarrow\qquad (\mathcal T f)_j=16f_j-f_{j+1}.
\tag{1.1}
\]
For cutoffs `N>=K`, with `D_r(S)=16 log Z_r(S)-log Z_r(2S)` and canonical residual `rho_can_{N,K}(S):=G_N(S)-G_K(S)`, `G_r(S)=log Z_r(S)-F_r S^4` (`F_r:=lim_{S->inf}S^{-4}log Z_r(S)`), one has the exact identity (report/248/249)
\[
D_N(S)-D_K(S)=(\mathcal T\rho_{\rm can})(S),
\qquad \rho_{\rm can}(S)=o(S^4)\ \text{i.e.}\ \rho_j/16^j\to0.
\tag{1.2}
\]
The general solution of `T rho=0` on the ray is `rho_j=c 16^j`; the canonical condition kills it. More generally, for ANY canonical sequence (meaning `rho_j/16^j ->0`), iteration gives
\[
\rho_j=\sum_{m=0}^{\infty}16^{-(m+1)}\delta_{j+m}
\tag{1.3}
\]
as a limit of partial sums (the boundary term `16^{-J}rho_{j+J}=16^j(rho_{j+J}/16^{j+J})->0`), where `delta:=T rho`. Series (1.3) may converge conditionally if `delta` has no summability.

### 1.1 Matrices and finite-window identities (`PROVED`; checks §1-2)

On `j=0,...,J` with Dirichlet boundary `f_{J+1}=0`, `T_J` is upper bidiagonal with diagonal `16`, determinant `16^{J+1}`, and inverse entries `(T_J^{-1})_{j,l}=16^{-(l-j+1)}` for `l>=j` (`0` otherwise). The `j`-th weighted row sum is `K_j^{(J)}(w):=w_j^{-1}\sum_{m=0}^{J-j}16^{-(m+1)}w_{j+m}`. For power weights `w_j=2^{pj}`, `K_0^{(J)}` equals `(1-(2^p/16)^{J+1})/(16-2^p)` for `p<4` and `(J+1)/16` at `p=4`. All these identities are checked as exact `Fraction` matrices in `checks.py` §1-3.

At `p=4`, `T(S^4)=0`, `ker T|X_4=span{S^4}`, `T` is neither injective nor surjective on `X_4`, and the canonical sequence `rho_j=16^j/j` has `T rho_j=16^{j+1}/(j(j+1))=O(S_j^4)` while `rho_j/2^{pj}->infinity` for every `p<4` (checked §3, reproducing report §2.2/§4.4).

---

## 2. Weighted inverse theorem and canonical equivalence

Let `w=(w_j)_{j>=0}` be any positive weight sequence and set `q(w)`, `K(w)` as in (0.1), with values in `[0,infinity]`.

### Theorem 1 (weighted inverse; `PROVED`)

1. `T in B(X_w)` iff `q(w)<infinity`, and then `||T||_{X_w->X_w}=16+q(w)` (attained by `f_j=(-1)^j w_j`).
2. `T:X_w->X_w` is a bijection with bounded inverse iff `K(w)<infinity`. In that case
   \[
   (T^{-1}g)_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m},\qquad
   ||T^{-1}||_{X_w->X_w}=K(w),
   \tag{2.1}
   \]
   the series converges absolutely, and the norm is attained by `g_j=w_j`.

**Proof.**

(1) `|16f_j-f_{j+1}|/w_j <= (16+q(w))||f||_w`; sharpness is immediate from `f_j=(-1)^j w_j` (which has `||f||_w=1` and `Tf_j=(-1)^j(16w_j+w_{j+1})`).

(2) If `K(w)<infinity`, then `K(w)>=1/16+(1/256)w_{j+1}/w_j` for every `j`, so `q(w)<=256(K(w)-1/16)<infinity` and `T` is bounded. The series in (2.1) is bounded by `||g||_w w_j K_j(w)<=K(w)||g||_w w_j`, and telescoping gives `16(T^{-1}g)_j-(T^{-1}g)_{j+1}=g_j`. If `Tf=0`, then `f_j=16^j f_0`; membership in `X_w` would require `sup_j 16^j/w_j<infinity`, which would force `K(w)>= (1/16)*sum_{m>=0}1=+infinity`. Hence `T` is injective, and (2.1) proves bijectivity with norm at most `K(w)`. Testing `g=w` gives `(T^{-1}w)_j/w_j=K_j(w)`, so the norm equals `K(w)` and is attained.

Conversely, assume `T` is bijective with bounded inverse of norm `C`. Kernel zero implies `sup_j 16^j/w_j=+infinity`. For each `k>=0`, let `e^{(k)}` be supported at `k` with value `w_k` (`||e^{(k)}||_w=1`). The unique solution of `Tf=e^{(k)}` in `X_w` cannot contain the homogeneous mode `c16^j` with nonzero tail coefficient (the tail sup `sup_{j>=k+1}16^j/w_j=+infinity`), so it must be
\[
f^{(k)}_j=w_k16^{\,j-k-1}\quad(j\le k),\qquad f^{(k)}_j=0\quad(j\ge k+1).
\]
For `g^{(N)}_j=w_j` (`j<=N`), `0` (`j>N`), linearity gives `(T^{-1}g^{(N)})_j=w_jK_j^{(N)}(w)`. Since `||g^{(N)}||_w=1`, boundedness gives `K_j^{(N)}<=C`; letting `N->infinity` for each fixed `j` yields `K(w)<=C`. Thus `K(w)<infinity`. ∎

### Theorem 2 (canonical weighted equivalence; `PROVED`)

For positive `w`, the following are equivalent:

(i) `K(w)<infinity`;

(ii) for every canonical pair `(rho,delta=T rho)` with `delta in X_w`, one has `rho in X_w` and `||rho||_w <= K(w)||delta||_w`;

(iii) there exists `C<infinity` such that every canonical pair `(rho,delta=T rho)` with `delta in X_w` satisfies `rho in X_w` and `||rho||_w <= C||delta||_w`.

Moreover, in case (i), the converse residual->defect bound holds with exact constant `16+q(w)`: `||T rho||_w <= (16+q(w))||rho||_w`, sharp at `f_j=(-1)^j w_j`. The constants `K(w)` and `16+q(w)` are both sharp (the first by finite-support canonical truncations of `w`, the second by `(-1)^j w_j`).

**Proof.** (i)=>(ii) is (1.3) and Theorem 1: `|rho_j|<=||delta||_w sum_m16^{-(m+1)}w_{j+m}=||delta||_w w_j K_j(w)`. (ii)=>(iii) tautological. (iii)=>(i): for the compactly supported `delta^{(N)}_j=w_j` (`j<=N`) and `0` after, the canonical solution is `rho^{(N)}_j=w_jK_j^{(N)}(w)` (`j<=N`); hence `sup_{j<=N}K_j^{(N)}(w)<=C`, and letting `N->infinity` gives `K(w)<=C`. The converse and sharpness of `16+q(w)` are the triangle inequality and Theorem 1(1). ∎

When `K(w)=infinity`, condition (iii) fails: the finite-support canonical pairs `delta^{(N)}` have `||delta^{(N)}||_w=1` and `||rho^{(N)}||_w=sup_{j<=N}K_j^{(N)} -> K(w)=infinity`. Thus `K(w)<infinity` is not merely sufficient; it is the exact weight criterion for residual-level/defect-level equivalence.

### Corollary 2.1 (power weights; recovers report/248 constants)

For `w_j=2^{pj}`: `q(w)=2^p`, `K(w)=sum_{m>=0}2^{pm}/16^{m+1}=1/(16-2^p)` for `p<4`; `K=+infinity` for `p=4`; `16+q=16+2^p`. Table:

| `p` | `||T||=16+2^p` | `||T^{-1}||=1/(16-2^p)` | product |
|---:|---:|---:|---:|
| 0 | 17 | 1/15 | 17/15 |
| 1 | 18 | 1/14 | 9/7 |
| 2 | 20 | 1/12 | 5/3 |
| 3 | 24 | 1/8 | 3 |
| 4 | 32 | `infinity` (`K=infinity`) | - |

This independently re-derives the report Theorem 1/2 and report Theorem 1 constants and shows they are the `p<4` members of a single exact weighted-operator theorem. `PROVED`.

---

## 3. Endpoint log-loss theorem (`p=4` logarithmic weights)

Set (for `S_0=1`; equivalently replace `j+1` by `log_2(2S_j/S_0)`)
\[
w^{(b)}_j:=\frac{16^j}{(j+1)^b}\qquad(b>0).
\tag{3.1}
\]
Then `q(w^{(b)})=16` (supremum as `j->infinity`, not attained), so `||T||_{X_{w^{(b)}}}=32` for every `b>0`.

### Theorem 3 (endpoint log loss; `PROVED`)

1. **Same-weight criterion fails for every `b>0`.** `K(w^{(b)})=+infinity`. For `b<=1`, `K_j=+infinity` already at `j=0` (harmonic/power divergence); for `b>1`, `K_j>=(j+1)/(16(b-1))->infinity`. The kernel of `T` on `X_{w^{(b)}}` is trivial (`16^j/w^{(b)}_j=(j+1)^b->infinity`), but `T` is not surjective: `g=w^{(b)}` has no solution in `X_{w^{(b)}}` (see proof). The same-weight inverse norm is unbounded: for `delta^{(J)}_j=w^{(b)}_j` (`j<=J`), `0` (`j>J`), the canonical solution has
   \[
   \rho^{(J)}_j=w^{(b)}_j\,\frac1{16}(j+1)^b\sum_{m=0}^{J-j}(j+1+m)^{-b},
   \tag{3.2}
   \]
   and at `j=floor(J/2)` one has `rho^{(J)}_j/w^{(b)}_j >= (j+1)/(16*2^b) -> infinity` for every `b>0`.
2. **Cross-weight bound for `b>1`.** For `delta in X_{w^{(b)}}` and its canonical solution `rho`,
   \[
   ||\rho||_{w^{(b-1)}}\le \frac{\zeta(b)}{16}||\delta||_{w^{(b)}},
   \qquad \zeta(b)=\sum_{k=1}^{\infty}k^{-b}.
   \tag{3.3}
   \]
   The constant `zeta(b)/16` is exact and attained by `delta=w^{(b)}`. Pointwise,
   \[
   \frac{\rho_j}{w^{(b-1)}_j}\le\frac{h(j+1)}{16}||\delta||_{w^{(b)}},
   \qquad h(n):=n^{b-1}\sum_{k=n}^{\infty}k^{-b},
   \tag{3.4}
   \]
   with `1/(b-1) < h(n) <= zeta(b)` strictly decreasing from `h(1)=zeta(b)` to the limit `1/(b-1)`. Numerical values: `zeta(2)/16=pi^2/96=0.102808379...`, `zeta(3)/16=0.07512856...`, `zeta(4)/16=0.06764520...`; `zeta(b)/16 -> 1/16` as `b->infinity` (discontinuous from the pure `p=4` value `infinity`).
3. **Endpoint ladder and strictness (`b>1`).** Let `R_b` denote `|rho_j|<=C w^{(b)}_j x_K` and `D_b` denote `|delta_j|<=C_D w^{(b)}_j x_K`. Then
   \[
   R_b\ \Longrightarrow\ D_b\ \text{(constant 32)}\ \Longrightarrow\ R_{b-1}\ \text{(constant }\zeta(b)/16\text{)},
   \tag{3.5}
   \]
   and both inclusions are strict in the class of canonical pairs:
   - `D_b` does not imply `R_b`: compactly supported `delta^{(J)}` in (3.2);
   - `R_{b-1}` does not imply `D_b`: take `rho_j=(-1)^j w^{(b-1)}_j` (canonical since `w^{(b-1)}_j/16^j=(j+1)^{-(b-1)}->0`); then `|(T rho)_j|/w^{(b)}_j >=16(j+1)->infinity`.
4. **Sharp endpoint at `b=1`.** For every `0<b<=1`, `D_b` holds for the compact-support canonical pairs `delta^{(J)}`, while even `R_0` (`w^{(0)}_j=16^j`, i.e. `|rho_j|<=C S_j^4 x_K`) fails: at `j=0`,
   \[
   \rho^{(J)}_0/w^{(0)}_0=\frac1{16}\sum_{m=0}^{J}(1+m)^{-b}\ \longrightarrow+\infty
   \tag{3.6}
   \]
   (harmonic divergence at `b=1`, power divergence for `b<1`). Thus `b=1` is the exact threshold: defect saving `b>1` yields a residual logarithmic saving `b-1>0`; defect saving `b<=1` yields no residual bound of order `S^4` or better.

**Proof of Theorem 3.**

*Part 1.* `K_j(w^{(b)})= (1/16)\sum_{m>=0}((j+1)/(j+1+m))^b`. For `b<=1` this diverges for every `j`; for `b>1`, `sum_{m>=0}(n+m)^{-b} >= integral_n^infty x^{-b}dx = n^{1-b}/(b-1)` with `n=j+1`, so `K_j >= n/(16(b-1))->infinity`. Kernel: `Tf=0` gives `f_j=c16^j`; `f in X_{w^{(b)}}` requires `|c|(j+1)^b` bounded, impossible for `c!=0`. For non-surjectivity, if `Tf=w^{(b)}` and `a_j:=f_j/16^j`, then `a_j-a_{j+1}=1/[16(j+1)^b]` and `a_j=o((j+1)^{-b})` (membership in `X_{w^{(b)}}`). For `b<=1` partial sums diverge so `a_j` cannot tend to `0`; for `b>1` the only choice avoiding a nonzero constant limit is `a_j=(1/16)\sum_{l=j}^infty(l+1)^{-b}~(j+1)^{1-b}/(16(b-1))`, whose product with `(j+1)^b` grows linearly, contradicting `f in X_{w^{(b)}}`. The compact-support formula (3.2) is (1.3) termwise; at `J=2j` (or `j=floor(J/2)` with the obvious floor adjustment) the `m=0,...,j` terms are each at least `(2j+2)^{-b}`, giving `(j+1)^b/16 * (j+1)(2j+2)^{-b}=(j+1)/(16*2^b)`.

*Part 2.* For `delta in X_{w^{(b)}}`, (1.3) and absolute convergence (since `b>1`) give
\[
\frac{|\rho_j|}{w^{(b-1)}_j}\le ||\delta||_{w^{(b)}}\frac1{16}(j+1)^{b-1}\sum_{m=0}^{\infty}(j+1+m)^{-b}
=||\delta||_{w^{(b)}}\frac{h(j+1)}{16}.
\]
To prove `h(n)<=zeta(b)` and the monotonicity, use `k^{-b}=Gamma(b)^{-1}\int_0^\infty t^{b-1}e^{-kt}dt`:
\[
h(n)=\frac{n^{b-1}}{\Gamma(b)}\int_0^\infty\frac{t^{b-1}e^{-nt}}{1-e^{-t}}dt
=\frac1{\Gamma(b)}\int_0^\infty u^{b-2}e^{-u}\,\varphi(u/n)\,du,
\qquad \varphi(x):=\frac{x}{1-e^{-x}}.
\]
`varphi` is increasing on `(0,infinity)` with `varphi(0+)=1` (since `e^x-1-x>0` for `x>0`), so `h(n)` strictly decreases in `n`, `h(n)>1/(b-1)` (the `varphi>=1` integral), and `h(n)<=h(1)=zeta(b)`. Equality in the operator norm is attained by `delta=w^{(b)}`: the factor is exactly `h(j+1)/16`, whose supremum is `h(1)/16=zeta(b)/16` at `j=0`; the resulting `rho_j=(1/16)16^j\sum_{k=j+1}^infty k^{-b}` is canonical because `rho_j/16^j=(1/16)\sum_{k=j+1}^infty k^{-b}->0`.

*Part 3.* `||T rho||_w <= (16+q)||rho||_w=32||rho||_w` (Theorem 1). `D_b=>R_{b-1}` is Part 2. Strictness examples are verified above. *Part 4.* Equation (3.6) is the `j=0`, `m=0,...,J` term of (3.2); divergence for `b<=1` is immediate. ∎

**Representative exact checks (`checks.py` §4; 209 PASS overall).** `w^{(1)}_0` row sum `=H_{J+1}/16` increasing past `1/4` at `J=64`; `K_j >= (j+1)/(16(b-1))` checked for `b=2,3,4`, `j=0..20` using exact fractional partial sums plus integral tail lower bounds; compact-support ratio lower bounds `(j+1)/(16*2^b)` checked for `b=1..4`, `J=4,8,12,16,24`; rational intervals for `zeta(b)` (`b=2,3,4`) and the decreasing `h(n)` values checked through `n=8`; `zeta(2)` interval overlaps `pi^2/6` using `333/106<pi<355/113`; cross-weight bound `h(n)/16<=zeta(b)/16` verified.

---

## 4. Positive logarithmic resonance tower (abstract partition functions)

The report `p=4` positive tower uses tent profiles on disjoint orbits `{2^j3^k}` and gets a defect bound `C_D=16` with residual ratio `K` at the peak. The following logarithmic refinement shows that positivity, zero pressure, exact canonical subtraction and the defect `w^{(b)}` bound still do not give a same-weight residual bound for any `b>0`, and saturates the one-log loss for `b>1`.

### Proposition 4 (positive logarithmic tower; `PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition class)

Fix `b>0`. Work on the side class `mathcal S:={2^j3^k: j>=0, k>=1}` (closed under doubling; disjoint `2`-adic rays indexed by `k`, unique factorization). For each `k>=1`, let `J_k:=2k`, let `delta^{(J_k)}_j:=16^j/(j+1)^b` for `0<=j<=J_k` (`0` otherwise), and let `rho^{(J_k)}:=T^{-1}delta^{(J_k)}` be the compact-support canonical solution (3.2). Define
\[
f_N(2^j3^k):=3^{4k}\rho^{(J_k)}_j\mathbf 1_{\{k<N\}},\qquad
\log Z_N(S):=f_N(S)>0\quad(S\in\mathcal S).
\tag{4.1}
\]
Then:

1. **Positivity and pressure.** `Z_N(S)=exp(f_N(S))>0`, and for each fixed `N`, `f_N(2^j3^k)=0` for `j>2k`; hence `F_N:=lim_{S->infinity} S^{-4}log Z_N(S)=0` on every dyadic ray, and canonical subtraction is exact (`G_N=f_N`, `c_{N,K}=0`).
2. **Defect bound with constant 1.** For all `N>=K>=1` and all `S in mathcal S`, `|D_N(S)-D_K(S)|/(S^4/(j+1)^b) <=1` when `S=2^j3^k` (the difference vanishes unless `K<=k<N`, in which case it equals `3^{4k}delta^{(J_k)}_j`, whose ratio to `w^{(b)}(S)=16^j3^{4k}/(j+1)^b` is `0` or `1`).
3. **Same-weight residual failure in one tower.** For pair `(N,K)=(K+1,K)` at the peak `S=2^K3^K` (`j=K=J_K/2`), the canonical residual equals `f_{K+1}(S)-f_K(S)=3^{4K}\rho^{(J_K)}_K`, and
   \[
   \frac{\rho_{\rm can}(S)}{S^4/(K+1)^b}
   =\frac1{16}(K+1)^b\sum_{m=0}^{K}(K+1+m)^{-b}
   \ge \frac{K+1}{16\cdot 2^b}\ \longrightarrow+\infty.
   \tag{4.2}
   \]
   Thus no finite `C_b` makes `|rho_can|<=C_b w^{(b)}` hold uniformly over this positive tower.
4. **One-log-loss residual bound for `b>1`.** For `b>1`, the same tower satisfies `|rho_can(S)|<=(\zeta(b)/16) S^4/(j+1)^{b-1}` uniformly over `N,K,S` (since (3.4) applies to every compact-support `rho^{(J_k)}`), matching the sharp cross-weight constant of Theorem 3(2).
5. **For `0<b<=1`.** Even `R_0` fails at `j=0` (`S=3^K` for pair `(K+1,K)`): `rho_can(3^K)/S^4=(1/16)\sum_{m=0}^{2K}(1+m)^{-b}->infinity`.

**Scope and labels.** This is a family of positive torus partition functions in the abstract positive-partition class, not a local lattice gauge model and not the 4D SU(2) Wilson measure. It is `PROVED` algebra (all identities are exact `Fraction` identities in `checks.py` §5 for `b=1,2,3`, `K<=3`; 209 checks total) and a `COUNTEREXAMPLE` only in that abstract class. It shows that the log threshold `b>1` and the one-log loss are not artifacts of linearity or signed functions: positivity and zero pressure do not improve them.

The report tent tower is independently replicated in `checks.py` §6: on `O_k={2^j3^k}`, `h^{(k)}(2^j3^k)=3^{-k}min(j,2k-j)` on `0<=j<=2k`; `|D_N|<=16 S^4 3^{-k}` with maximum ratio `1`; at `S=2^K3^K` the canonical residual is exactly `S^4 K 3^{-K}` and the defect difference is `16 S^4 3^{-K}` (ratio `1` to the `(R_4^D)` budget), so the residual-to-`S^4 3^{-K}` ratio is `K`. The tent tower also satisfies every `w^{(b)}` defect bound with a coefficient tending to `0` (`max_{j<=2k}(j+1)^b3^{-k}` decays exponentially in `k` for every fixed `b`), consistent with Theorem 3 and showing that the log tower of Proposition 4 is strictly sharper at logarithmic scale.

---

## 5. Slowly varying weights

### Proposition 5 (slowly varying sufficient and obstruction conditions; `PROVED`)

1. **Below the endpoint (`p<4`).** Let `w_j=2^{pj}L_j` with `L_j>0` and suppose there are `C,A<infinity` with `L_{j+m}/L_j <= C(m+1)^A` for all `j,m>=0`. Then
   \[
   K(w)\le \frac{C}{16}\sum_{m=0}^{\infty}\left(\frac{2^p}{16}\right)^m(m+1)^A<\infty.
   \tag{5.1}
   \]
   This covers polynomial and logarithmic slowly varying factors `L_j=(j+1)^alpha(log(j+2))^beta` (bounded ratios) and bounded oscillatory factors; the inverse theorem holds with finite `K(w)`.
2. **At the endpoint (`p=4`).** Let `w_j=16^j/L_j` with `L_j>0`. If there exist `epsilon>0`, `0<epsilon<1`, and `c>0` such that `L_{j+m}/L_j <= 1/c` for all `j>=0` and all `0<=m<=epsilon j`, then
   \[
   K_j=\frac1{16}\sum_{m\ge0}\frac{L_j}{L_{j+m}}
   \ge\frac1{16}\sum_{m=0}^{\lfloor\epsilon j\rfloor}c
   \ge\frac{c\epsilon j}{16}\longrightarrow\infty,
   \tag{5.2}
   \]
   so `K(w)=+infinity`. In particular every regular-variation family `L_j=(j+1)^b(log(j+2))^c` with `b>0` (and `b=0,c>0`) has `K(w)=infinity`; the log-slope weights of Theorem 3 are the exact quantitative model with `h(n)/16` and `zeta(b)/16`.
3. **Sharpness of the `p<4` window.** At `p=4`, `L_j=1` gives `w_j=16^j` (`K=infinity`, `u=0` kernel `16^j`), while `L_j=(j+1)^b` gives `K=infinity` for every `b>0`; at any `p<4` with bounded-ratio `L`, `K<infinity`. There is no slowly varying weight with `K(w)<infinity` whose exponential rate equals `16` uniformly in the window sense above.

**Proof.** (1) is immediate by summing (0.1). (2) uses positivity and the ratio hypothesis for the first `floor(epsilon j)+1` terms. (3) collects Theorem 3 and Corollary 2.1. ∎

`PROVED` algebra; `checks.py` §8 verifies explicit finite-`J` bounds for `p=1,2,3,0` with polynomial factors `L_j=(j+1)^a`, and divergence of row sums for `w_j=16^j(j+1)^2`.

---

## 6. Exact-orbit cancellation

### Corollary 6 (orbitwise exact cancellation; `PROVED`)

Fix `N>=K` and a dyadic ray `O`. Suppose the canonical residual `rho_can_{N,K}` exists on `O` (i.e. `G_r(2^jS_0)/16^j ->0` for `r=N,K`, standard once the pressure along the ray exists) and `D_N(2^jS_0)=D_K(2^jS_0)` for all `j>=0`. Then `rho_can_{N,K}(2^jS_0)=0` for all `j>=0`. Conversely, `rho_can_{N,K}=0` on all sides implies `D_N=D_K` on all sides and the exact-orbit identity
\[
Z_N(S)=\exp\bigl((F_N-F_K)S^4\bigr)Z_K(S)\qquad(S>0).
\tag{6.1}
\]
On a single ray this statement is weight-free: it holds at `p=4`, for all logarithmic weights, and without `K(w)<infinity`. If one drops the canonical condition, defect equality leaves the kernel ambiguity `rho_j=c16^j`, which lies in `X_w` iff `sup_j16^j/w_j<infinity` (e.g. `w=16^j`, `w_j=16^j L_j` with `L_j` bounded below, or `w_j=2^{pj}` with `p>4`), but is excluded by `rho=o(S^4)`. For `w^{(b)}` (`b>0`) the kernel is trivial (`16^j/w^{(b)}_j=(j+1)^b->infinity`), yet `K(w)=infinity` and `T` is not surjective; this is the clean counterexample to "zero kernel implies invertible with bounded inverse".

**Proof.** `T rho_can=0` gives `rho_j=c16^j` by iteration; `rho_j/16^j=c->0` forces `c=0`. Conversely `rho_can=0` gives `D_N-D_K=T rho_can=0`; then `log Z_N-F_NS^4=log Z_K-F_KS^4` gives (6.1) whenever canonical subtraction is defined by the pressures `F_r`. No quantitative bound on `D_K` (or seed `E`) is supplied. ∎

The report exact-orbit equivalence (`rho_can=0 <=> D_N=D_K <=> Z_N=exp((F_N-F_K)S^4)Z_K`) is recovered. `checks.py` §7 verifies the kernel identities and exact-orbit cancellation at finite `J`, including the kernel-vs-invertibility distinction for `w^{(1)},w^{(2)}`.

---

## 7. Bridge to consumer chains, `(UPT)`, and constant budgets

### 7.1 Transferable lemma and `(UPT)` bridge (`PROVED-CONDITIONAL`; `(UPT)` OPEN)

The weighted theorem is a **weight-flexible residual/defect converter** for every downstream consumer of `D_N-D_K=T rho_can`:

| Hypothesis on defect difference `delta=T rho` | Weight | Conclusion on canonical residual `rho` | Exact constant | Downstream target moved |
|---|---|---|---|---|
| `delta in X_w`, `K(w)<inf` | arbitrary `w` | `rho in X_w` | `K(w)` | any residual consumer (finite-size excess, transfer, `E` seed chain) |
| `delta` bound `C_D x_K` at `w=1` (`p=0`) | `1` | `|rho|<=C_D x_K/15` | `1/15` | `(R_0)`, all `s` transfer |
| `rho` bound at `w=1` | `1` | `|delta|<=17 C x_K` | `17` | direct defect transfer; round trip `17/15` |
| power `p<4` | `2^{pj}` | same weight | `1/(16-2^p)`, reverse `16+2^p` | endpoint window `s<=s_max(p)`; sharpness at `p=4` |
| log `b>1` | `w^{(b)}` | `w^{(b-1)}` | `zeta(b)/16` | new intermediate endpoint class; one-log loss |
| log `b<=1` | `w^{(b)}` | none of order `S^4`; `R_0` fails | `infinity` | shows `b=1` line; no free log improvement |
| exact defect equality `delta=0` | any (canonical) | `rho=0` | `0` | exact-orbit cancellation; no seed |

**Exact `(UPT)` budget.** Recall report's hypothesis `(UPT)`: uniform Kotecky-Preiss representation, with constants independent of `K,N,S,h`, for both exact coarse actions `A_K^W` and `A_K^W+W_{N,K}` on all admissible coarse tori `M=S L^K`, with `||W_{N,K}||_*<=x_K<=A_0 L^{-(a-upsilon)K}` in the same domain. Wrapping-polymer differentiation gives a residual bound
\[
|G_{K,W_{N,K}}(S)-G_K(S)|\le C_{\rm poly}\,x_K\le C_{\rm poly}A_0 L^{-(a-\upsilon)K}=:C_{\rm res}L^{-\gamma K}
\quad(\gamma:=a-\upsilon>0).
\tag{7.1}
\]
Applying Theorem 2 with `w=1`: `||T||=17`, `||T^{-1}||=1/15`. Hence `(UPT)` implies the defect bound
\[
|D_N(S)-D_K(S)|\le 17\,C_{\rm poly}A_0\,L^{-\gamma K}
\tag{7.2}
\]
uniformly in `S`; conversely any defect bound `C_D L^{-\gamma K}` at `p=0` gives `(R_0)` with constant `C_D/15`, and `(UPT)`-style residual constant is recovered with the round-trip factor `(17/15)`. At the growing box `S_K=L^{(s-1)K}`, `p=0` gives transfer error `O(L^{-\gamma K})` for every `s in R` (no box-growth restriction), and `(UPT)` already gives `E` directly without `(R_0)` transfer. The numerical round-trip loss `17/15` is exact and sharp in the abstract class (attained by alternating `rho_j=(-1)^j`). `(UPT)` remains `OPEN` for actual Wilson; `(CB0)` and `(UCA)` do not imply it (report quantifier audit and abstract separations).

**Endpoint `s=s_max(4)` log-saving target (`PROVED-CONDITIONAL` observation).** If a future Wilson estimate produced a defect bound
\[
|D_N(S)-D_K(S)|\le C_D\,\frac{S^4}{(\log_2(2S/S_0))^b}\,L^{-\gamma K}
\quad\text{with }b>1,
\tag{7.3}
\]
then at the critical box `S_K=L^{(1+\gamma/4)K}` (`s=s_max(4)`) the defect itself decays like `K^{-b}` and the canonical residual obeys `|rho_can|<=C_D\zeta(b)/16\,S^4K^{-(b-1)}L^{-\gamma K}`, i.e. `K^{-(b-1)}` at the endpoint. Thus `b>1` is a strictly weaker endpoint hypothesis than any `p<4` bound yet still closes the endpoint saturation line and gives `o(S^4)`; `b<=1` does not. No actual-Wilson estimate of the form (7.3) is known: Smith Prop. 4.32(d) has a volume-exponential constant `C_B(S,h)>=C(1+16S^4)e^{32E_*S^4}` (report §4), far above any power/log weight. This is a transferable target, not a proved estimate. `OPEN` for Wilson.

### 7.2 Consumer-chain and adjacent-opening implications

- **Opening 28 / report/248/249/250 (prior art):** The power-weight inverse theorem, exact canonical equivalence, `p=4` resonance, positive tower, gauge-coexistence saturation, `(UPT)` quantifier audit and endpoint closure are all re-derived/integrated. New content here is the general weight criterion `K(w)<inf` (Theorem 1), exact canonical equivalence for arbitrary weights (Theorem 2), the complete log-weight theorem with sharp `zeta(b)/16` and one-log loss (Theorem 3), the positive log tower (Proposition 4) and the slowly varying classification (Proposition 5). The earlier `p=4` impossibility is not overturned: `b>1` is strictly stronger than `(R_4^D)` and no `p<4` theorem is obtained.
- **Opening 30 (literal L10 / E1 / L10-NF) and existence-side consumer chain:** Any future defect estimate from the RG tail can now be tested against `K(w)<inf` or the log ladder `b>1` without redoing inversion algebra. The exact constants `17`, `1/15`, `17/15`, `16+2^p`, `1/(16-2^p)`, `zeta(b)/16` are the complete constant budget. None of these supplies the missing analytic input (uniform terminal response `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, or seed `E`): all actual-Wilson `(R_p)` for `p<4`, logarithmic defect bounds `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and the mass gap remain `OPEN`.
- **Opening 32 (weighted `(I1')_varpi`) / Opening 34 (UV-OS/Balaban print locks) / Opening 39 (formalization):** The operator lemma is a general one-sided `16`-adic resolvent criterion for any consumer with recursion `16 f_j - f_{j+1}=g_j` and positive weight; it is finite/algebraic and directly formalizable (pure rational identities, `K(w)` sup condition, `zeta(b)` appears only for the log family). No claim is made that it closes those openings' own analytic inputs.
- **Opening 40 (synthesis):** Add the weighted criterion and log ladder to the route map; keep `p<4`, log `b>1`, `(UPT)`, `(CB0)/(CB1)` all marked `OPEN` for actual 4D SU(2) Wilson. The endpoint log threshold `b=1` and the exact blow-up `(j+1)/(16*2^b)` / `zeta(b)/16` are reusable red-team benchmarks against any proposed "logarithmic improvement" of Smith's volume-exponential defect bound or of a Balaban/RG-tail estimate.

### 7.3 External calibration (`QUOTE`/`ASSESSMENT`; no new external input)

Via report's verified survey (do not duplicate its fetches):

- **rStation** (<https://rstation.ai/problems/yang_mills/papers>, papers #2 and #11; AI-generated by `u/claude_ospina_2`/`u/whitelok`/`u/zobrist_bot`, unrefereed, no explicit licence, cite only): #2 claims a sharpened Bakry-Emery corner inequality giving 4D SU(2) LSI/uniqueness/clustering/transfer gap for `beta_W<1/8`; #11 claims a gauge-orbit linkwise forced Hessian `Gamma_2>=K_inv Gamma`, `K_inv=N/2+N/(2d-1)-4dN|beta|`, giving `beta_W<9/56≈0.161` and LSI/unique vacuum/gap for gauge-invariant functions. These are fixed-spacing strong-coupling statements: they can at most give uniform constants in lattice side `M` inside a small-`beta` window, not a finite-size dilation-defect estimate of weight `S^p` with `p<4` or `S^4/(\log S)^b` with `b>1`, and they do not reach the tuned weak-coupling trajectory `beta_N(h)>=e^{20}/2`. Their `verify.py` claims were not replayed here (report §4-5 records them as `CLAIMED`, unrefereed).
- **Classical constructive RG / strong coupling** (Balaban 1984-88, DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; Balaban-Imbrie-Jaffe 1985; Osterwalder-Seiler 1978; via report and report): gives exponential finite-size/strong-coupling control in lattice side `M` at small bare coupling. The internal SU(2) small-`beta` defect bound `0<=D_n<=224n^4(s/21)e^{-tn}` at `beta<beta_c=0.00183687...` is `p=0` in `n=M` (hence `p=0` in `S` with a `K`-uniform constant), but the tuned coupling reaches `beta_N(h)>=e^{20}/2≈2.43e8`, ratio `~1.32e11`, so it cannot be applied along the actual Wilson shooting trajectory; and first-order coexistence shows that per-phase gaps alone do not imply any `p<4` or log bound (report §2-3). Neither source closes `(UPT)`, `(CB0)/(CB1)`, or `E`.
- **Bottom line:** no external result in the report survey supplies an actual 4D SU(2) Wilson defect bound of any weight with `K(w)<inf`, or of log class `b>1`. All external claims remain calibration/context only.

---

## 8. Status ledger

| Item | Status | Locator |
|---|---|---|
| Weighted operator algebra: `||T||=16+q(w)`, `K(w)` series inverse, `T^{-1}` norm and attainment | `PROVED` | Theorem 1; checks §1-2 |
| Exact criterion: `T` bounded bijection with bounded inverse `<=> K(w)<inf`; canonical `X_w` equivalence `<=> K(w)<inf`; sharpness via finite-support canonical pairs | `PROVED` | Theorems 1-2; checks §2 |
| Power weights: `K=1/(16-2^p)` (`p<4`), `16+2^p`, `p=4` resonance `ker=span{S^4}`, `K=infinity` | `PROVED` (recovers report/248) | Corollary 2.1; checks §1, §3 |
| Log weights: `K(w^{(b)})=infinity` all `b>0`; kernel trivial; not surjective; same-weight inverse unbounded with lower bound `(j+1)/(16*2^b)` | `PROVED` | Theorem 3(1); checks §4 |
| Log cross-weight exact norm `zeta(b)/16` for `b>1`; pointwise `h(n)/16` decreasing `zeta(b)` to `1/(b-1)`; sharp attainment | `PROVED` | Theorem 3(2); checks §4 |
| Endpoint ladder `R_b=>D_b=>R_{b-1}` (`b>1`), both strict; `b=1` harmonic/sharp threshold; `b<=1` no `R_0` | `PROVED` | Theorem 3(3-4); checks §4 |
| Positive logarithmic resonance tower: zero pressure, positivity, defect `w^{(b)}` constant `1`, same-weight residual failure `>= (K+1)/(16*2^b)`, `w^{(b-1)}` constant `zeta(b)/16` for `b>1` | `PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition class | Proposition 4; checks §5 |
| report tent tower replication: defect bound `16S^4 3^{-k}`, residual `S^4K3^{-K}`, ratio `K`; two-state constant `log cosh1-1` | `PROVED` algebra / `NUMERICAL` decimal check | §4; checks §6 |
| Slowly varying weights: `K<inf` sufficient bound below `p=4`; `K=inf` obstruction at `p=4` for bounded-ratio `L` over proportional windows | `PROVED` | Proposition 5; checks §8 |
| Exact-orbit cancellation weight-free on canonical rays; kernel ambiguity `c16^j`; zero kernel does not imply bounded inverse (`w^{(b)}`) | `PROVED` | Corollary 6; checks §7 |
| `(UPT)` bridge constants `17`, `1/15`, round trip `17/15`; endpoint log-saving `b>1` conditional target | `PROVED-CONDITIONAL`/`QUOTE`; `(UPT)` actual `OPEN` | §7.1 |
| External rStation/forced-Hessian and Balaban/strong-coupling comparison | `QUOTE`/`ASSESSMENT` via report | §7.3 |
| Actual 4D SU(2) Wilson `(R_p)` for `p<4`, log defect bound `b>1`, `(R_0)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, terminal landing, mass gap | **`OPEN`** | throughout; no Wilson claim |
| breakthrough breakthrough | none | exact algebra/abstract positive-class results only |

---

## 9. Reproducibility and files

From `[redacted]/yang-mills/[internal archive]`:
```sh
python3 checks.py
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`, `os`), deterministic, reads no input files, writes `checks_output.txt` (and prints to stdout). It runs **209 checks, 0 FAIL**:
- §1-3: monomial defects, finite-window `T_J` inverses, arbitrary-weight certificates, power-weight sharp constants and `p=4` resonance;
- §4: logarithmic weights (`b=1..4`): harmonic/power divergence, linear lower bound `(j+1)/(16(b-1))`, compact-support same-weight blow-up, rational `zeta(b)` intervals and cross-weight `h(n)/16<=zeta(b)/16` checks, `pi^2/6` overlap;
- §5: positive logarithmic tower (`b=1,2,3`, `K<=3`): exact `T rho=delta`, defect ratio `<=1`, peak residual lower bounds, `w^{(b-1)}` residual bound for `b>1`, pressure-zero check;
- §6: report tent tower replication and two-state constant (Decimal high-precision check; `NUMERICAL`);
- §7: exact-orbit cancellation, kernel-vs-invertibility;
- §8: constant tables, polynomial slowly varying weights below `p=4`, endpoint divergence for `w_j=16^j(j+1)^2`.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
