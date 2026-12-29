# Boundary-accumulation time-set determination for `(CTL)_s`: resolution of the bounded-at-zero boundary and an explicit finite-counting counterexample

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | **Theorem A (`PROVED`, abstract positive finite-counting/trace-class spectra).** Let `mu_N=sum_{j=1}^{M_N} delta_{E_{N,j}}` be finite integer counting measures on `[0,infty)`, `L_N(t)=int e^{-tE} d mu_N(E)`, and assume uniform exponential tightness `(U)`: `sup_N L_N(t)<infty` for every `t>0`. If `Z subset (0,infty)` satisfies the half-plane Blaschke divergence condition `sum_{z in Z} z/(1+z^2)=infty` and `L_N(z)` converges for every `z in Z`, then `L_N(t)` converges for every `t>0` (full `(CTL)` in the abstract positive-spectrum sense). In particular every bounded `Z` accumulating only at `0` with `sum_{z in Z} z=infty` (e.g. `Z={1/k}`, `Z={1/k^p}` for `0<p<=1`) is determining under `(U)`. **Corollary A' (shifted boundary `a>0`, `PROVED`):** if `Z subset (a,infty)` accumulates at `a>0` with `sum_{z in Z}(z-a)/(1+(z-a)^2)=infty`, then under `(U)` at all `t>0`, `Z` determines full `(CTL)`; for targets `t<=a` mere accumulation at `a` already suffices. **Theorem B (`COUNTEREXAMPLE`, finite-counting class).** There is an explicit bounded `Z subset (0,1/16)` with unique accumulation point `0` and `sum_{z in Z} z/(1+z^2)<0.063<infty`, and an explicit sequence of finite integer counting measures (finite `M_N`, distinct atoms, finite Laplace transform for all `t>0`, satisfying `(U)`) such that `L_N(z)` converges for every `z in Z` but `L_N(1/2)` oscillates between two distinct limits; hence `(CTL)` fails. **Combined (`PROVED` + `COUNTEREXAMPLE`):** the bounded-accumulation-at-`0` boundary left `OPEN` by the prior-wave time-set determination report is resolved: boundary sets with divergent Blaschke sum determine, while the Blaschke-convergent boundary regime genuinely contains non-determining sets even in the finite-counting class, so the divergence condition is sharp as a universal sufficient condition. |
| **Scope** | Abstract finite-multiplicity positive counting spectra / positive trace-class spectral families with finite local mass; exact analysis and exact arithmetic. **Not actual 4D SU(2) Wilson theory.** Actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **`OPEN`**; no finite-model, abstract or 2D result below is promoted to a Wilson theorem or counterexample. |
| **Constants** | Campaign constants re-certified: `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `2/137>c`; pinning `(32/63)^8/64=6.923017938764e-5<c`; `C_*D_*=(1708/25)(2/137)=3416/3425`. Boundary arithmetic: `1/k` terms `k/(k^2+1)>=1/(2k)` (harmonic divergence; exact partial lower bound `3.754588` at `M=1024`); shifted half-plane sum for `Z={1/k}` at `a=1/10` has exactly `k=1..9` and equals `1.454304<20` (the printed half-plane hypothesis is finite); `Z={1/k^2}` shifted Blaschke partial `1.123540403892` at `M=200`, tail `<1/200`, total `<2.01<infty`. Counterexample: `N_k=2^{k^2}` (`N_1=2,N_2=16,N_3=512,N_4=65536,N_5=33554432,N_6=68719476736,...`), signs `a_k=+1,-1,-1,+1` periodic, error bound `|E_k|<1/8` (`k=2`: `1-e^{-1/8}=0.117503<0.118`; `k>=3`: `(k-1)2^{-(2k-1)}+2e^{-2^{2k+1}}<=3/32`); zeros `t_0=5.2060673447386927e-3 in (2^{-9},2^{-4})`, `t_1=1.2537016106698319e-14 in (2^{-49},2^{-36})`, `t_2=4.5386219252225363e-36 in (2^{-121},2^{-100})`; sum bound `sum_m t_m<=sum_m 1/N_{4m+2}<0.062500000015<0.063`; separation `L_plus(1/2)-L_minus(1/2)=H(1/2)=0.36754397854353981>0.36`. |
| **Files** | `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, reads no files, no network); `checks.log` (`SUMMARY PASS=56 FAIL=0`, `ALL CHECKS PASSED`). |
| **One-line public summary** | For positive finite-counting spectra under uniform exponential tightness, convergence on a boundary time set accumulating at zero with divergent Blaschke sum (such as `{1/k}`) forces the full trace limit, while an explicit integer-atom lacunary Laplace series produces a bounded Blaschke-convergent zero set accumulating at zero on which convergence holds but the full limit fails, closing the bounded-accumulation-at-zero boundary sharply. |
| **Opening exploited** | The prior-wave time-set determination report's explicit erratum/open boundary (bounded `Z` accumulating only at `0`; half-plane Blaschke sum finite for `Z={1/k}` for every `a>0`; the statement that the bounded at `0` case is not decided and no claim is made about `Z={1/k}` beyond the proof gap), together with its determinate unbounded/positive-accumulation theorem and weighted-class Gamma counterexample; the prior-wave unbounded-time propagation report and the finite-counting sparse-time sharpness report (half-plane Blaschke/Montel criterion; finite-time PTE/Thue-Morse sharpness). |
| **Ledger item moved** | Principal-box trace-limit ledger item `(CTL)_s` (`C02-L1` abstract time-set determination boundary): the bounded-accumulation-at-`0` `OPEN` leaf is resolved positively for all Blaschke-divergent boundary sets (including `Z={1/k}`) and negatively in general for the Blaschke-convergent boundary regime by an explicit finite-counting counterexample; the arbitrary individual sparse-case classification (e.g. `{2^{-k}}`) and actual-Wilson `(CTL)_s` remain `OPEN`. The corrected general-`Z` proof gap at boundary `0` is repaired via bounded analyticity on the full right half-plane plus `C_0` density rather than shifted half-plane Blaschke. |

---

## 0. Verdict at a glance

1. **The bounded-accumulation-at-zero boundary is resolved (`PROVED` + `COUNTEREXAMPLE`).** Under `(U)`, in the finite-counting class a bounded time set `Z` with unique accumulation point `0` is determining for `(CTL)` whenever `sum_{z in Z} z=infty` (equivalently `sum_{z in Z} z/(1+z^2)=infty` for bounded `Z`), in particular for `Z={1/k}`. Conversely, an explicit bounded Blaschke-convergent `Z` with `sum z<0.063` and an explicit sequence of finite counting measures show that mere accumulation at `0` does not imply determination. Thus the Blaschke-sum divergence condition is the sharp universal dividing line at the boundary point `0`.
2. **Why the earlier proof did not reach `Z={1/k}`.** The inherited half-plane Blaschke/Montel argument fixes `a>0` and needs `sum_{z>a}(z-a)/(1+(z-a)^2)=infty`; for `Z={1/k}` this sum has only finitely many terms for every `a>0`, even though `sum 1/z=infty` and `sum z/(1+z^2)=infty`. The proof below instead works with the moment function `h(w)=int y^w d sigma(y)`, which is bounded and holomorphic on the whole right half-plane `Re w>0`; zeros `Z` accumulating at the boundary `0` with divergent Blaschke sum then force `h=0` by Blaschke uniqueness on the half-plane, and `span{y^z:z in Z}` is dense in `C_0([0,1])`. A uniform `(U)` truncation near `y=0` (at a smaller time `t_0<t`) transfers convergence of `L_N(z)` to `L_N(t)`.
3. **Sharpness is atomic and finite (`COUNTEREXAMPLE`).** Take `N_k=2^{k^2}`, period-4 signs `a_k=+1,-1,-1,+1`, and `H(t)=sum_{k>=1} a_k e^{-N_k t}`. At `t=1/N_k`, `H(1/N_k)=S_{k-1}+a_k e^{-1}+E_k` with `|E_k|<1/8`, giving signs `+,+,-,-,+,+,-,-,...` and hence a zero `t_m in (1/N_{4m+3},1/N_{4m+2})` for every `m>=0`. The zero set `Z={t_m}` is bounded by `1/16`, accumulates at `0`, and has `sum t_m<0.063`, so it is Blaschke-convergent. Alternating finite truncations of the two integer-atom measures `mu=sum_{a_k=+1}delta_{N_k}` and `nu=sum_{a_k=-1}delta_{N_k}` give a finite-counting family with `(U)`, converging on every `z in Z`, yet `L_N(1/2)` alternates between two limits separated by `H(1/2)=0.3675439785...`.
4. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Everything here is exact analysis/arithmetic in the abstract positive counting class. No actual-Wilson theorem, estimate, or counterexample is claimed.
5. **Certified checks:** 56 PASS / 0 FAIL in `checks.log`, covering exact rational Blaschke/time-set arithmetic, rational exponential bounds, the uniform error bound, the signs, bisection brackets for `t_0,t_1,t_2`, the Blaschke-sum bound, agreement on `Z`, separation at `1/2`, finite atom counts and `(U)` sanity checks.

---

## 1. Setting and the prior boundary

For each `N`, let
\[
\mu_N=\sum_{j=1}^{M_N}\delta_{E_{N,j}},\qquad 0\le E_{N,1}\le\cdots\le E_{N,M_N}<\infty,
\]
be a finite integer counting measure (repeated levels allowed), and put
\[
L_N(t)=\int_{[0,\infty)} e^{-tE}\,d\mu_N(E)=\sum_{j=1}^{M_N}e^{-tE_{N,j}},\qquad t>0.
\]
Uniform exponential tightness is
\[
\text{(U):}\qquad \forall t>0,\quad \sup_{N\ge1}L_N(t)<\infty.
\tag{1.1}
\]
A set `Z subset (0,infty)` is *determining under (U)* in this class if, for every family satisfying `(U)`, convergence of `L_N(z)` for all `z in Z` implies convergence of `L_N(t)` for all `t>0` (abstract `(CTL)`). The inherited classification (prior-wave time-set determination report) proves determination for every unbounded `Z` and every `Z` with an accumulation point in `(0,infty)`, and gives an explicit weighted-class Gamma-density counterexample on the sparse unbounded set `{2^k-1}`. It explicitly leaves open the bounded `Z` whose only accumulation point is the boundary `0`: the printed general-`Z` proof needs `sum_{z>a}(z-a)/(1+(z-a)^2)=infty` for every `a>0`, which fails for `Z={1/k}` because only `k<1/a` satisfy `1/k>a`. The following two theorems settle this boundary.

---

## 2. Theorem A: divergent Blaschke sum at the boundary forces full `(CTL)`

### Lemma 2.1 (density of boundary monomials; `PROVED`)

Let `Z subset (0,infty)` satisfy
\[
\sum_{z\in Z}\frac{z}{1+z^2}=\infty.
\tag{2.1}
\]
Then `span{y^z : z in Z}` is dense in `C_0([0,1]) = {f in C[0,1] : f(0)=0}`.

*Proof.* Identify `C_0([0,1])^*` with finite signed measures `sigma` on `[0,1]`. Suppose `int y^z d sigma(y)=0` for all `z in Z`. For `w` with `Re w>0` set
\[
h(w)=\int_{[0,1]} y^w\,d\sigma(y),
\]
with `0^w:=0`. Then `|h(w)|<=|sigma|([0,1])`, and `h` is holomorphic on the right half-plane `H={Re w>0}` by dominated convergence (with `y^w=e^{w\log y}` continuous in `y` on `[0,1]` for `Re w>0`). By (2.1), `h(z)=0` for every `z in Z`, and `sum_{z in Z} Re z/(1+|z|^2)=sum z/(1+z^2)=infty`. A bounded holomorphic function on `H` which is not identically zero has zeros `{w_k}` satisfying the Blaschke condition `sum_k Re w_k/(1+|w_k|^2)<infty` (map `H` to the unit disc by `w -> (w-1)/(w+1)` and use `1-|(w_k-1)/(w_k+1)| = 2 Re w_k/|1+w_k|^2`). Hence `h=0`.

Therefore `int y^t d sigma=0` for every `t>0`, in particular `int y^n d sigma=0` for all integers `n>=1`, so `int p(y)d sigma(y)=0` for every polynomial `p` with `p(0)=0`. Such polynomials are uniformly dense in `C_0([0,1])` (Weierstrass), so `int f d sigma=0` for every `f in C_0([0,1])`. Thus `sigma` is the zero functional on `C_0([0,1])`. By Hahn-Banach, `span{y^z:z in Z}` is dense in `C_0([0,1])`. `square`

### Lemma 2.2 (uniform truncation transfer; `PROVED`)

Assume `(U)`. Fix `t>0` and choose `t_0 in (0,t)`. Put `C:=sup_N L_N(t_0)<infty`. Suppose `P_m(y)=sum_i c_{m,i}y^{z_i}` are finite linear combinations of monomials with exponents in a set `Z subset (0,infty)` such that `P_m -> y^t` uniformly on `[0,1]`. If `L_N(z_i)` converges as `N->infty` for each exponent `z_i` occurring in any `P_m`, then `L_N(t)` converges as `N->infty`.

*Proof.* Let `rho_N` be the pushforward of `mu_N` under `E -> y=e^{-E}`. For `0<delta<1`, the Markov bound gives
\[
\rho_N((0,\delta])=\mu_N([\log(1/\delta),\infty))
\le e^{t_0\log(1/\delta)}L_N(t_0)=C\delta^{-t_0},
\tag{2.2}
\]
and
\[
\int_{(0,\delta]} y^t\,d\rho_N(y)\le \delta^{t-t_0}\int y^{t_0}d\rho_N\le C\delta^{t-t_0}.
\tag{2.3}
\]
Given `epsilon>0`, choose `P=P_m` with `sup_{[0,1]}|y^t-P(y)|<=epsilon`. On `(0,delta]` we have `|P(y)|<=y^t+epsilon<=delta^t+epsilon`, so using (2.2),
\[
\int_{(0,\delta]}|y^t-P|\,d\rho_N
\le C\delta^{t-t_0}+(\delta^t+\epsilon)C\delta^{-t_0}.
\]
On `[delta,1]`,
\[
\int_{[\delta,1]}|y^t-P|\,d\rho_N\le \epsilon\,\rho_N([\delta,1])\le \epsilon C\delta^{-t_0}.
\]
Hence, uniformly in `N`,
\[
\bigl|L_N(t)-\int P\,d\rho_N\bigr|
=\Bigl|\int (y^t-P)d\rho_N\Bigr|
\le 2C\delta^{t-t_0}+2C\epsilon\,\delta^{-t_0}.
\tag{2.4}
\]
Choose `delta` small so that `2C delta^{t-t_0}<eta/3`, then `epsilon` small so that `2C epsilon delta^{-t_0}<eta/3`. Then `|L_N(t)-int P d rho_N|<eta` for all `N`. But `int P d rho_N=sum_i c_i L_N(z_i)` converges as `N->infty` by hypothesis. Hence `(L_N(t))` is Cauchy and converges. `square`

### Theorem A (`PROVED`)

Let `mu_N` be finite integer counting measures on `[0,infty)` satisfying `(U)`. Let `Z subset (0,infty)` satisfy (2.1), and suppose `L_N(z)` converges in `R` for every `z in Z`. Then `L_N(t)` converges in `[0,infty)` for every `t>0`.

*Proof.* Fix `t>0`; choose `t_0 in (0,t)`. By Lemma 2.1 and `y^t in C_0([0,1])` (`t>0`), there exist finite combinations `P_m` of `{y^z:z in Z}` with `P_m -> y^t` uniformly on `[0,1]`. Every coefficient-monomial integral `L_N(z)` converges by hypothesis. Lemma 2.2 applies and gives convergence of `L_N(t)`. Since `t>0` was arbitrary, full `(CTL)` follows. `square`

**Corollary A.1 (`PROVED`).** If `Z subset (0,infty)` is bounded with unique accumulation point `0`, then `z/(1+z^2) >= z/2` for `0<z<=1` and only finitely many `z in Z` exceed `1`; hence `sum_{z in Z} z/(1+z^2)=infty` iff `sum_{z in Z} z=infty`. In particular `Z={1/k}` (`sum z=infty`) and `Z={1/k^p}` for `0<p<=1` are determining under `(U)`, and `L_N(z)` convergence at the single sequence `{1/k}` already forces full `(CTL)`. This closes the explicit `Z={1/k}` proof gap: the argument uses bounded analyticity on all of `H={Re w>0}` and `C_0` density, not the shifted half-plane Blaschke condition at `a>0`.

**Corollary A.2 (shifted boundary at `a>0`; `PROVED`, sketch).** Suppose `(U)` holds at every `t>0`, `Z subset (a,infty)` accumulates at `a>0`, and `sum_{z in Z}(z-a)/(1+(z-a)^2)=infty`. For target `t>a`, repeat Lemma 2.2 with the finite measures `nu_N=y^a mu_N` (mass bounded by `C_a=sup_N L_N(a)`), target monomial `y^{t-a}`, and boundary monomials `y^{z-a}`: Lemma 2.1 with the shifted condition `sum (z-a)/(1+(z-a)^2)=infty` gives density in `C_0`, and the same `(2.2)-(2.4)` truncation applies. For `t<=a`, choose `t_0 in (0,t)`; then `{z-t_0}` accumulates at `a-t_0>0`, a point inside `H`, so the annihilating moment function of Lemma 2.1 has zeros accumulating in `H` and vanishes identically; Lemma 2.2 then gives convergence at `t`. Thus divergent shifted Blaschke sum at a boundary `a>0` is also determining under full `(U)`.

---

## 3. Theorem B: an explicit finite-counting counterexample on a Blaschke-convergent boundary set

### 3.1 The lacunary Laplace series

Put `N_k=2^{k^2}` (`k>=1`: `2,16,512,65536,33554432,68719476736,...`) and define period-4 signs
\[
a_k=\begin{cases}+1,&k\equiv 0,1\pmod 4,\\ -1,&k\equiv 2,3\pmod 4,\end{cases}
\]
so `(a_1,a_2,a_3,a_4,...)=(+1,-1,-1,+1,...)`. For `t>0` set
\[
H(t):=\sum_{k=1}^{\infty} a_k e^{-N_k t}.
\tag{3.1}
\]
The series converges absolutely for every `t>0` because `sum e^{-2^{k^2}t}<infty`, and defines a holomorphic function on `{Re t>0}`. Note that `H` is not bounded near the boundary point `0` (as `Re t downarrow 0` the number of terms with `N_k Re t<1` grows like `sqrt(log(1/Re t))`), so it does not contradict Blaschke uniqueness for bounded functions on `H`; unboundedness at the boundary is exactly what permits zeros accumulating at `0` with finite Blaschke sum.

### 3.2 Uniform error bound at `t=1/N_k` (`PROVED`)

Let `S_k=sum_{j=1}^k a_j`; then
\[
S_{4m}=0,\qquad S_{4m+1}=1,\qquad S_{4m+2}=0,\qquad S_{4m+3}=-1\quad(m\ge0).
\tag{3.2}
\]
At `t=1/N_k` split `H(1/N_k)=sum_{j<k} a_j e^{-N_j/N_k}+a_k e^{-1}+sum_{j>k} a_j e^{-N_j/N_k}` and write
\[
H(1/N_k)=S_{k-1}+a_k e^{-1}+E_k,
\tag{3.3}
\]
where
\[
E_k=\sum_{j<k}a_j\bigl(e^{-N_j/N_k}-1\bigr)-\sum_{j>k}a_j e^{-N_j/N_k}.
\]
Then
\[
|E_k|\le A_k+B_k,\qquad A_k:=\sum_{j<k}\bigl(1-e^{-N_j/N_k}\bigr)\le\sum_{j<k}\frac{N_j}{N_k},\qquad B_k:=\sum_{j>k}e^{-N_j/N_k}.
\tag{3.4}
\]
We claim
\[
|E_k|<\frac18\qquad\text{for every }k\ge1.
\tag{3.5}
\]
- `k=1`: `A_1=0`; for `j>=2`, `N_j/N_1=2^{j^2-1}>=2^{2j-1}`, so `B_1<=sum_{j>=2}e^{-2^{2j-1}}<e^{-8}+2e^{-32}<1/16`.
- `k=2`: `A_2=1-e^{-1/8}<0.118`; for `j>=3`, `N_j/N_2=2^{j^2-4}>=2^{5(j-2)}`, so `B_2<=sum_{r>=1}e^{-32^r}<2e^{-32}<10^{-9}`; hence `A_2+B_2<1/8`.
- `k>=3`: `sum_{j<k}2^{j^2-k^2} <= (k-1)2^{(k-1)^2-k^2}=(k-1)2^{-(2k-1)}<=2/32=1/16` (the bound decreases with `k`). For `j=k+r`, `N_j/N_k=2^{r(2k+r)}>=2^{(2k+1)r}`, so `B_k<=sum_{r>=1}e^{-2^{(2k+1)r}}<=2e^{-2^{2k+1}}<=2e^{-128}<1/32`. Hence `A_k+B_k<1/16+1/32<1/8`.

This proves (3.5). The numerical checks in `checks.log` certify the rational exponential bounds and the sign margins.

### 3.3 Existence and summability of zeros (`PROVED`)

Using `e^{-1} in (0.367,0.368)` and `|E_k|<1/8`, formula (3.3) and (3.2) give:
- `k=4m+1` (`m>=0`): `S_{k-1}=0`, `a_k=+1`: `H(1/N_k)>=0.367-0.125>0`.
- `k=4m+2` (`m>=0`): `S_{k-1}=1`, `a_k=-1`: `H(1/N_k)>=1-0.368-0.125>0`.
- `k=4m+3` (`m>=0`): `S_{k-1}=0`, `a_k=-1`: `H(1/N_k)<=-0.367+0.125<0`.
- `k=4m+4` (`m>=0`): `S_{k-1}=-1`, `a_k=+1`: `H(1/N_k)<=-1+0.368+0.125<0`.

Thus along `t=1/N_k` the signs are `+,+,-,-,+,+,-,-,...`. Since `1/N_{4m+3}<1/N_{4m+2}` and `H(1/N_{4m+3})<0<H(1/N_{4m+2})`, the intermediate value theorem yields
\[
t_m\in\left(\frac1{N_{4m+3}},\frac1{N_{4m+2}}\right),\qquad H(t_m)=0,\qquad m=0,1,2,\ldots
\tag{3.6}
\]
The intervals `I_m=(1/N_{4m+3},1/N_{4m+2})` are pairwise disjoint because `1/N_{4m+6}<1/N_{4m+3}`, so the `t_m` are distinct; `t_m<=1/N_{4m+2}->0`. Put `Z:={t_m:m>=0}`. It is bounded (`0<t_m<=1/16`), has unique accumulation point `0`, and
\[
\sum_{m\ge0}t_m\le\sum_{m\ge0}\frac1{N_{4m+2}}
=\frac1{16}+\frac1{2^{36}}+\frac1{2^{100}}+\cdots<0.062500000015<0.063.
\tag{3.7}
\]
Consequently
\[
\sum_{z\in Z}\frac{z}{1+z^2}\le\sum_{z\in Z}z<0.063<\infty:
\tag{3.8}
\]
`Z` is a bounded Blaschke-convergent set accumulating at `0`. Numerically `t_0=0.005206067344738693...`, `t_1=1.253701610669832e-14`, `t_2=4.538621925222536e-36`; bisection reproduces `H(t_m)=0` to better than `10^{-25}` in `checks.log`.

### 3.4 The alternating finite-counting family (`COUNTEREXAMPLE`)

Define two infinite locally finite integer counting measures on `[0,infty)`:
\[
\mu=\sum_{k:\,a_k=+1}\delta_{N_k},\qquad \nu=\sum_{k:\,a_k=-1}\delta_{N_k}.
\tag{3.9}
\]
Both are supported on distinct integers `N_k->infty` (local finiteness), and for every `t>0`
\[
L_\mu(t)+L_\nu(t)=\sum_{k\ge1}e^{-N_k t}\le\sum_{k\ge1}e^{-2^kt}<\infty,
\]
so `L_mu(t),L_nu(t)` are finite for every `t>0`; moreover `L_mu(t)-L_nu(t)=H(t)`. In particular `L_mu(z)=L_nu(z)` for every `z in Z`.

For `m>=0` let `K_m=m+4` and define finite counting measures with exactly `K_m` atoms:
\[
\mu_{2m}:=\sum_{\substack{k\le K_m\\ a_k=+1}}\delta_{N_k},\qquad
\mu_{2m+1}:=\sum_{\substack{k\le K_m\\ a_k=-1}}\delta_{N_k},
\tag{3.10}
\]
and let `L_n(t)=int e^{-tE}d mu_n(E)` for `n=0,1,2,...`. Then:

1. **Finite counting measures:** each `mu_n` has `M_n=K_m=m+4<infty` atoms, unit integer weights, atoms in `[0,infty)`.
2. **Pointwise limits and `(U)`:** as `m->infty`,
   `L_{2m}(t)=sum_{k<=m+4,a_k=+1}e^{-N_k t} -> L_mu(t)` and `L_{2m+1}(t)->L_nu(t)` for every `t>0` (tails vanish). Hence for every `t>0`,
   \[
   \sup_{n\ge0}L_n(t)\le\max\{L_\mu(t),L_\nu(t)\}<\infty,
   \]
   so `(U)` holds.
3. **Convergence on every `z in Z`:** for `z in Z`, `L_mu(z)=L_nu(z)`, so both subsequences `(L_{2m}(z))` and `(L_{2m+1}(z))` converge to the same value; therefore the full sequence `L_n(z)` converges for every `z in Z`.
4. **Failure of `(CTL)`:** at `t=1/2`, using the sign bound at `k=1` (or direct summation),
   \[
   L_\mu(1/2)-L_\nu(1/2)=H(1/2)\ge e^{-1}-\frac18=0.2428...>0
   \]
   (numerically `H(1/2)=0.36754397854353981...`). Thus the even and odd subsequences of `L_n(1/2)` converge to distinct limits `L_mu(1/2)` and `L_nu(1/2)`, so `L_n(1/2)` diverges. Full `(CTL)` fails.

This is a counterexample in the literal finite-`M_N` counting class of the prior-wave theorem, not only in an infinite-atom or diffuse class. Notice that the truncations are finite at every index `n`; no infinite measure appears in the sequence `(mu_n)`.

### 3.5 Sharpness statement

Theorem A proves that `sum_{z in Z} z/(1+z^2)=infty` is sufficient for determination of a bounded boundary set `Z` accumulating at `0`. Theorem B exhibits a bounded `Z` with `sum_{z in Z} z/(1+z^2)` convergent (indeed `sum z<0.063<infty`) and a finite-counting sequence satisfying `(U)` that converges on `Z` but fails `(CTL)`. Therefore the divergence condition in Theorem A is sharp as a universal sufficient condition: mere accumulation at `0` cannot replace it. The exact determination status of each individual sparse boundary set (for example `Z={2^{-k}}`, which is not the zero set constructed here) remains `OPEN`; what is settled is the borderline class at `0`, with the Blaschke sum as the exact dividing threshold.

---

## 4. Relation to the inherited ledger and remaining open leaves

- **Closed positively (`PROVED`):** the `Z={1/k}` case and every bounded `Z` accumulating at `0` with `sum z=infty` is determining under `(U)` (Theorem A); the corrected general-`Z` criterion at boundary `0` uses bounded analyticity on the full right half-plane and `C_0` density rather than shifted half-plane Blaschke.
- **Closed negatively (`COUNTEREXAMPLE`):** the claim that any bounded `Z` accumulating at `0` would be determining is false in the finite-counting class (Theorem B), so the prior `OPEN` leaf is not a homogeneous positive class.
- **Still `OPEN`:** (i) individual sparse boundary sets `Z` with `sum z<infty` (such as `{2^{-k}}`) that are not the constructed zero set; (ii) the analogous sparse boundary `a>0` regime in the one-time-tightness setting `(U)_a` (e.g. shifted `{1+1/k^2}` for targets `t>a`); (iii) all actual 4D SU(2) Wilson inputs: `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`.
- **Consumer interfaces unchanged:** the finite-`N` principal-box dictionary, Laplace reconstruction, strict-margin and floor-criterion constants are untouched; no consumer constant changes. Theorem A gives only a new abstract sufficient time-set condition on the assumed convergence of `L_N(z)`; it does not supply the missing actual-Wilson convergence or tightness input.

---

## 5. Certified checks and reproducibility

From this directory:
```
python3 checks.py > checks.log
```
`checks.py` uses only the Python 3 standard library (`decimal`, `fractions`, `math`, `sys`), is deterministic, reads no files and uses no network. `checks.log` contains `SUMMARY PASS=56 FAIL=0` and `ALL CHECKS PASSED`.

Coverage:

- **S0 constants:** exact `c=1/8192`, `2c=1/4096`, `log2>c` via `1/2>c`, `2/137>c`, `(32/63)^8/64<c`, `C_*D_*=3416/3425`, and a bracket for `delta=e^c-1` (`1.2207776338377107e-4<delta<1.2207776338377108e-4`).
- **S1 time-set arithmetic:** exact rational inequality `k/(k^2+1)>=1/(2k)` for `k=1..499`; exact partial sum lower bound for `{1/k}` at `M=1024` is `3.754588>3`; the finite shifted half-plane count at `a=1/10` is exactly `9` and its exact sum is `1.454304<20`; for `{1/k^2}` the exact inequality `k^2/(k^4+1)<=1/k^2` holds and the partial sum through `200` is `1.123540403892<2` with tail `<1/200`; the shifted `{1+1/k^2}` partial through `50` is `1.108726592106<2`; Cayley/Blaschke comparability checked on rational samples.
- **S2 truncation sanity:** exact rational evaluation of the truncation inequality factor at `t_0=1/2,t=1,delta=1/4` equals `1`; the Markov/local-mass inequality `mu([0,R])<=e^{t_0R}L(t_0)` is verified on an explicit five-atom spectrum for `R=1,3,10`.
- **S3 counterexample:** exact partial-sum pattern for `S_k` through `k=400`; rational alternating-series brackets `e^{-1} in (0.367,0.368)`, `e^{-1/8} in (0.882,0.883)` giving `1-e^{-1/8}<0.118`; rational upper bounds `e^{-8}<=2.404e-3`, `e^{-32}<=1.732e-11`, `e^{-128}<=1.747e-24`; exact monotonicity of `(k-1)2^{-(2k-1)}`; uniform error bound `|E_k|<1/8` for all `k`; signs of `H(1/N_k)` verified numerically for `k=1..12` and pattern `+,+,-,-`; bisection zeros `t_0=5.206067344738693e-3` in `(2^{-9},2^{-4})`, `t_1=1.253701610669832e-14` in `(2^{-49},2^{-36})`, `t_2=4.538621925222536e-36` in `(2^{-121},2^{-100})` with `|H(t_m)|<10^{-25}` and disjoint intervals; sum bound `sum t_m<0.062500000015<0.063` and Blaschke sum `<=sum t_m<1/2`; `L_plus(1/2)-L_minus(1/2)=0.367543978544>0.36`; truncation agreement on `t_0,t_1` and eventual separation at `1/2` for `m=0..59`; finite atom counts `K_m=m+4`; `(U)` bound checks at `t=0.01,0.1,0.5,1,2`; summability of the full Laplace transforms.

---

## 6. Label ledger and credits

| Claim | Label | Location |
|---|---|---|
| Density of boundary monomials `span{y^z:z in Z}` in `C_0([0,1])` under `sum z/(1+z^2)=infty` | `PROVED` | Lemma 2.1 |
| Uniform `(U)` truncation transfer of convergence from boundary exponents to any `t>0` | `PROVED` | Lemma 2.2 |
| Determination of bounded `Z` accumulating at `0` with `sum z=infty` (incl. `Z={1/k}`, `{1/k^p}`, `0<p<=1`); shifted-boundary extension | `PROVED` (abstract finite-counting class) | Theorem A, Corollaries A.1-A.2 |
| Explicit bounded Blaschke-convergent `Z` (`sum z<0.063`) and finite-counting family satisfying `(U)`, converging on `Z`, failing `(CTL)` at `t=1/2` | `COUNTEREXAMPLE` (finite-counting class) | Theorem B, §3 |
| Sharpness of the Blaschke divergence condition at the boundary `0`; individual sparse sets and sparse boundary `a>0` regime | `PROVED` sharpness / `OPEN` remaining | §3.5, §4 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, Clay | **`OPEN`** | throughout |

**Credits (internal lineage).** The finite-`N` principal-box dictionary, Laplace reconstruction, `(U)` and time-set propagation originate in the principal-box and continuum-Hamiltonian program reports; the half-plane Blaschke/Montel criterion and finite-time PTE/Thue-Morse sharpness come from the finite-counting sparse-time report; the unbounded-time propagation theorem and sparse-set classification come from the unbounded-time propagation report; the explicit erratum at `Z={1/k}` (half-plane sum finite while `sum 1/z=infty`) and the bounded-accumulation-at-`0` open boundary come from the time-set determination report, whose Theorem 2 weighted-class Gamma counterexample contrasts with the atomic finite-counting counterexample here; consumer constants `c, delta, a_*, 2/137, C_*D_*` are inherited unchanged. Standard textbook tools used: Blaschke uniqueness for bounded analytic functions on a half-plane, Hahn-Banach, Weierstrass approximation, Markov's inequality, intermediate value theorem. No external data, code, or unlicensed material was used or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
