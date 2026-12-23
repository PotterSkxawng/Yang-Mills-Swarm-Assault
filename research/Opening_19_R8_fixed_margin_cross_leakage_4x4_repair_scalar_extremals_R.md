# report - E2 Exploit-Bridge: Opening 19 (R8 fixed-margin cross/leakage and interpolation delta)

**Slot:** report (E2 Exploit-Bridge) · **Wave:** report · **Date:** 2026-12-23
**Opening 19:** R8 fixed-margin cross/leakage and interpolation delta
**Integrator:** permanent repo integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.
**Status:** final. **Verdict:** actual 4D SU(2) Wilson target `delta_j^2 <= m K_2 / n_{j-1}` with fixed `C_A^0 > 1` margin remains `OPEN` (no actual-Wilson proof and no actual-Wilson counterexample). All unconditional statements below are exact finite-dimensional block algebra, rational certificates, or abstract scalar/block counterexamples; closure statements are `PROVED-CONDITIONAL` on the named open Wilson inputs. No top-tier/a candidate result actual-Wilson claim.

**Labels:** `PROVED` (exact algebra/certificate under displayed hypotheses), `PROVED-CONDITIONAL` (conditional on named open inputs), `COUNTEREXAMPLE` (abstract/scalar/block class, never actual Wilson unless explicitly said), `NUMERICAL`, `OPEN`.

---

## 0. Bottom line / deliverables

1. **Master Cross Lemma (`PROVED`, exact finite-dimensional block algebra).** For `T = [[A,C],[C*,D]] > 0`, `S = A - C D^{-1} C*`, `T_c = [[B_c,0],[0,0]] >= 0`, `0 < T <= a I`, put `Q_op := S^{-1/2} C D^{-1}`. Then
   \[
   \delta^2 \le \beta\,\|Q_{\rm op}\|^2,
   \qquad
   \|Q_{\rm op}\|^2
   =\|D^{-1}C^*S^{-1}CD^{-1}\|
   =\|D^{-1/2}M(I-M)^{-1}D^{-1/2}\|,
   \]
   where `M := D^{-1/2} C* A^{-1} C D^{-1/2}` and `kappa = ||M||`; and
   \[
   \boxed{\ \delta^2\ \le\ \beta\,\min\!\Big\{\frac{\alpha_D\,\kappa}{1-\kappa},\ \alpha-\frac1a\Big\}\ }
   \tag{0.1}
   \]
   with the sandwich `alpha - alpha_D <= ||Q_op||^2 <= min{alpha_D kappa/(1-kappa), alpha - 1/a}`. (0.1) unifies and sharpens the two prior cross bounds of report and report in one transferable lemma. An exact rational multirank example (`0<T<=I`, `B_c<=I`) has `delta^2 = 30/19 = beta||Q_op||^2 < alpha-1 = 201/49 < alpha_D beta kappa/(1-kappa) = 15/2` (old/new ratio `19/4`), and 24 deterministic random rational blocks pass exact certified checks.

2. **Repaired 4x4 strict-gap certificate (`PROVED`, short exact rational certificate).** For the `T_4, B_c` of `H2_CROSS_BOUND` (2.1):
   \[
   C_B^{\min}(2) < 2 < \frac{301}{150} = \frac32 + \frac{19/100}{3/8} \le \beta + \frac{\delta^2}{2-\alpha}.
   \]
   Exact certificates: `2 S_a - B_c > 0` with `a=1/2` gives `C_B^min(2)<2`; `alpha >= 13/8` via `u=(1,1)` (Rayleigh `691160/421219`) and `alpha <= 5/3` via `(5/3)I - T_vv > 0`; `beta >= 3/2` via `v=(1,-1)` (Rayleigh `5174/3421`); `delta^2 >= 19/100` via `w=(1,-1)` (Rayleigh `453682205760/2306530797493`). We independently verified the tight report brackets `beta + delta^2/(2-alpha) in [2.064206250730, 2.064206250734] > 2` and `C_B^min(2) in [1.835546043943, 1.835546043944] < 2`, and authenticated the `report / H2_CROSS_BOUND` erratum: the printed value `412794956616986/199636223159659 = 2.067735755` is **above** the true value and is not a lower bound (`alpha <= alpha_max` gives the opposite direction in `beta + delta^2/(2-alpha)`).

3. **Scalar extremal classification (`PROVED`).** In the scalar block `T=[[A,C],[C,D]]>0`, `T_c=diag(B,0)`, with `q=C^2/(AD) in [0,1)`:
   \[
   \alpha=\frac1{D(1-q)},\quad \beta=\frac{B}{A(1-q)},\quad \kappa=q,\quad
   \delta^2=q\alpha\beta=\alpha(\beta-\beta_0),
   \]
   and `T <= tau I` iff `q < 1 - 1/(alpha tau)` (strictly; boundary value gives `det(tau I-T)<0`). Consequently the sharp supremum over `0<T<=tau I`, `0<=T_c<=I`, `alpha<=A_0`, `beta<=B_0` is
   \[
   \sup \delta^2 = A_0 B_0\Big(1-\frac{1}{A_0\tau}\Big)\quad(A_0\tau>1),
   \]
   approached as `T` degenerates (`A -> 0`, `q -> 1-1/(A_0 tau)`), not attained. At `(A_0,tau,B_0)=(3/2,1,1)` this is the sharp `1/2` of report. At `tau=3, alpha=9/10, beta=1` the supremum is `17/30`; the new exact rational block `T=[[1/15,1/3],[1/3,25/9]]`, `T_c=diag(2/75,0)` has `delta^2=27/50=0.54`, beating report's `2/5=0.4`.

4. **Quantifier audit of fixed `C_A^0` (`PROVED` audit).** The public target must read: fixed `C_A^0>1`, fixed margin `m=C_A^0-alpha_j>0`, constants `K_1,K_2` uniform in step `j`, torus `L`, coarse side `n` and tower depth, with `K_2` allowed to depend on `m` like `1/m`; variable `m_j -> 0` is a strictly stronger statement. Exact checks: report pair has `K_2*(n)=n/2` at fixed `m=1/2` and fails `m_n=1/n, K_2=1` at `n=8` (`1/4>1/64`); report shrinking-margin family has `K_{2,min}=4n^2/9`, dyadic product `16536325/59049 > 200` for 5 steps. Also corrected: Prop. 3 of `SDPI_GRAM_CLOSE` needs `n >= max(4, 2K_1, K_0+2K_1)` for the `beta<=2` step (not merely `max(4,2K_1)` when `K_0>0`). Audit of 18 relevant docs in `audit_fixed_margin.log` records the `H2_CROSS_BOUND` direction erratum, stale `~2.0677` citations in report/132, and the report boundary-`K` display typo.

5. **Bridge to Opening 20 (R9 optimized Gram margin) and Cor. 102 / Theorem A' (`PROVED-CONDITIONAL`).** Under the quoted Gram-closure hypotheses with `alpha <= 1+a`, `alpha_D <= u_0 := 1+a`, `beta_0 <= 1+K_0/n`, `kappa <= K_1/n`, fixed margin `m>0`, `C_A^0 = u_0+m`, and `n >= N_min := max(4, 2K_1, K_0+2K_1)`, the sharpened cross bound gives:
   \[
   C_B \le \beta+\frac{\delta^2}{m}
   \le C_B^{\sharp}(n)
   :=\frac{1+K_0/n}{1-x}\Big(1+\frac{u_0 x}{m(1-x)}\Big),\qquad x=\frac{K_1}{n},
   \tag{0.2}
   \]
   and the uniform constant shape
   \[
   C_{B,j}\le 1+\frac{K_{\rm new}}{n_{j-1}},\qquad
   K_{\rm new}=K_0+2K_1+\frac{4u_0K_1}{m}
   =K_{\rm old}-4K_1,
   \tag{0.3}
   \]
   where `K_old = K_0+2K_1+4C_A^0 K_1/m` is the report/SDPI_GRAM_CLOSE Lean constant. The identity `K_old-K_new=4K_1` holds for every `m>0` because `C_A^0=u_0+m` and `alpha_D <= u_0` is **margin-free**. Therefore at the same optimal `m_opt` (the quadratic root `m^2=c(m+u_0)`, `c=8u0K1/n0`, unchanged) the Cor. 102 BP constant and Theorem A' gap lower bound multiply by
   \[
   \boxed{\ e^{8K_1/n_0}\ }
   \tag{0.4}
   \]
   under exactly the same hypotheses and the same optimizer: e.g. `n_0=2,K_1=1,a=0` improves `varpi` from `1.857e-4` to `1.014e-2` (`54.60x`) and `m_*^{imp}` from `7.86e-7` to `4.29e-5`; `K_1=4,n_0=2` gains `e^{16}=8.89e6x`. The rational per-step `C_B^sharp` is even smaller (first-order excess `K_0+(1+u_0/m)K_1`, vs `K_0+(6+4u_0/m)K_1` in the old Lean form). Downstream target moved: Cor. 102 (`BP(n_k,varpi)`) and the quantitative gap constant `m_*^{imp}=varpi/(16e^2 ell)`. The actual-Wilson inputs `(M1),(M2)` remain `OPEN`.

6. **Checks.** `python3 checks.py` -> `checks.log`: **98 PASS / 0 FAIL** (pure stdlib `fractions`; every PASS is an exact rational comparison except explicitly labelled float table rows). `python3 audit_docs.py` -> `audit_fixed_margin.log` (393 lines, 18 files scanned). Table `table_bridge_optimization.csv` records old vs new constant budgets.

---

## 1. Pinned setup and notation

Let `H = H_parallel oplus H_perp` be finite-dimensional (bounded-operator versions identical), `T > 0` with blocks
`T = [[A,C],[C*,D]]`, `T_c = [[B_c,0],[0,0]] >= 0`, `S := A - C D^{-1} C* > 0`, and `0 < T <= a I`. Use the standard H2/SDPI parameters:

```
alpha   = ||(T^{-1})_{perp perp}|| = ||D^{-1} + D^{-1}C*S^{-1}CD^{-1}||
alpha_D = ||D^{-1}||
beta    = ||B_c^{1/2} S^{-1} B_c^{1/2}||
beta_0  = ||A^{-1/2} B_c A^{-1/2}||
kappa   = ||A^{-1/2} C D^{-1} C* A^{-1/2}|| = ||A^{-1/2} C D^{-1/2}||^2 < 1
delta^2 = ||P_perp T^{-1} T_c^{1/2}||^2 = ||D^{-1} C* S^{-1} B_c^{1/2}||^2
Q_op    = S^{-1/2} C D^{-1}
```

These are exactly earlier working reports/earlier working reports/report. For the actual dyadic tower, `n' = 2n`, `n = n_{j-1}`; the consumer Gram criterion (report Lemma B) is `(C_A - alpha)(C_B - beta) >= delta^2`.

---

## 2. Master Cross Lemma (`PROVED`)

**Theorem 2.1.** Assume `T>0`, `0<T<=aI`, `B_c>=0` and set `Q_op = S^{-1/2}CD^{-1}`. Then:
1. `delta^2 = ||Q_op^* Z||^2 <= ||Q_op||^2 * beta` with `Z=S^{-1/2}B_c^{1/2}`, `||Z||^2=beta`.
2. `alpha = ||D^{-1}+Q_op^*Q_op||`, hence
   `alpha - alpha_D <= ||Q_op||^2 <= alpha - 1/a`.
3. With `R=A^{-1/2}CD^{-1/2}`, `M=R^*R`, `kappa=||M||=||RR^*||`:
   \[
   \|Q_{\rm op}\|^2 = \|D^{-1}C^*S^{-1}CD^{-1}\|
   = \|D^{-1/2} M(I-M)^{-1} D^{-1/2}\|
   \le \alpha_D\,\frac{\kappa}{1-\kappa},
   \]
   so
   \[
   \delta^2\le \beta\|Q_{\rm op}\|^2\le \beta\min\Big\{\frac{\alpha_D\kappa}{1-\kappa},\ \alpha-\frac1a\Big\}.
   \]

**Proof.** (1) `D^{-1}C^*S^{-1}B_c^{1/2}=Q_op^*Z`. (2) block inverse gives `(T^{-1})_{vv}=D^{-1}+D^{-1}C^*S^{-1}CD^{-1}=D^{-1}+Q_op^*Q_op`; `D^{-1}>=a^{-1}I` and `D^{-1}<=alpha_D I` in Loewner order give the sandwich. (3) `S=A^{1/2}(I-K)A^{1/2}` with `K=RR^*`; `R^*(I-RR^*)^{-1}=(I-R^*R)^{-1}R^*`, so `Q_op^*Q_op=D^{-1/2}(I-M)^{-1}M D^{-1/2}`; `||M(I-M)^{-1}||=kappa/(1-kappa)` and `||D^{-1/2}||^2=alpha_D`. ∎

**Sharpness / strict improvement exact example (`PROVED`).** Two scalar channels block-diagonal in `A=diag(A_1,A_2)`, `D=diag(D_1,D_2)`, `C=diag(C_1,C_2)`, `B_c=diag(B_1,B_2)`:
- channel 1: `A_1=1/40, D_1=1/5, C_1=1/100, B_1=49/2000`: `alpha_1=250/49, alpha_D1=5, beta_1=1, kappa_1=1/50, delta_1^2=Q_1^2=5/49`;
- channel 2: `A_2=1/57, D_2=19/20, C_2=1/10, B_2=2/285`: `alpha_2=50/19, alpha_D2=20/19, beta_2=1, kappa_2=3/5, delta_2^2=Q_2^2=30/19`.

Global values: `0<T<=I`, `0<B_c<=I`, `alpha=250/49`, `alpha_D=5`, `beta=1`, `kappa=3/5`, `delta^2=30/19`, `||Q_op||^2=30/19`. Chain:
\[
\delta^2=\frac{30}{19}\approx1.5789
<\min\Big\{\alpha_D\frac{\kappa}{1-\kappa}=\frac{15}{2},\ \alpha-1=\frac{201}{49}\approx4.102\Big\}
=\frac{201}{49}
<\frac{15}{2}.
\]
The `Q_op` bound is **exact** here (`delta^2=beta||Q_op||^2`), the fibre-excess bound is strictly weaker, and the report bound `alpha_D beta kappa/(1-kappa)=15/2` is looser by `19/4`. Twenty-four deterministic random rational blocks (`p,q in {1,2,3}`, `0<T<=I`, `0<=B_c<=I`) are certified in `checks.py §B`: identity `(T^{-1})_vv=D^{-1}+Q*Q` 24/24, `delta^2<=beta||Q||^2` 24/24, `||Q||^2<=alpha_D kappa/(1-kappa)` 24/24, `||Q||^2<=alpha-1` 24/24.

**Transferable per-step corollary (`PROVED-CONDITIONAL`).** If at a tower step with coarse side `n` one has `alpha_D<=a_0<inf`, `beta<=b_1<inf`, `kappa<=kappa_0<1` and `kappa<=K_0/n`, then
\[
\delta^2\le \frac{a_0b_1K_0}{(1-\kappa_0)n},
\qquad\text{so with fixed margin }m:\quad
\delta^2\le\frac{mK_2}{n},\quad K_2=\frac{a_0b_1K_0}{m(1-\kappa_0)}.
\tag{2.1}
\]
Alternatively, if `beta_j<=1+K_1/n` and `delta_j^2<=mK_2/n` directly, then `C_{B,j}<=1+(K_1+K_2)/n` and the dyadic product is `<= exp(2(K_1+K_2)/n_0)` (report). Every all-`f` hypothesis in (2.1) for actual 4D SU(2) Wilson/intermediate laws is `OPEN`.

---

## 3. Repaired 4x4 certificate (`PROVED`)

Use `T_4` and `B_c=diag(3/5,7/10)` of `H2_CROSS_BOUND` (2.1), with blocks `A,C,D` (all exact rationals). Exact certificates in `checks.py §A` (A1-A26):

- Positivity/norm: `T_4>0`, `I-T_4>0`, `B_c>0`, `S_0>0`, `D-I/2>0`, `S_a=A-C(D-I/2)^{-1}C^*>0`, and `2S_a-B_c>0`. The last implies `B_c^{1/2}S_a^{-1}B_c^{1/2}<2`, i.e. **`C_B^min(2)<2`**.
- Lower bounds at `u=(1,1)`, `v=(1,-1)`, `w=(1,-1)`:
  - `alpha = lambda_max((T^{-1})_vv) >= u^T(T^{-1})_vv u/u^T u = 691160/421219 = 1.640856... >= 13/8`;
  - `(5/3)I - (T^{-1})_vv > 0` gives `alpha <= 5/3 < 2`;
  - `beta = lambda_max(S_0^{-1}B_c) >= v^T B_c v/v^T S_0 v = 5174/3421 = 1.512423... >= 3/2`;
  - `delta^2 = lambda_max(B_c S_0^{-1} C D^{-2}C^* S_0^{-1}) >= w^T M_delta w/(w^T B_c^{-1}w) = 453682205760/2306530797493 = 0.196695... >= 19/100`.
- Since `alpha >= 13/8` and `alpha <= 5/3` give `0 < 1/3 <= 2-alpha <= 3/8`,
  \[
  \beta+\frac{\delta^2}{2-\alpha}\ \ge\ \frac32+\frac{19/100}{3/8}
  =\frac32+\frac{38}{75}=\frac{301}{150}=2.006666\ldots>2.
  \]
  Hence `C_B^min(2)<2<301/150<=beta+delta^2/(2-alpha)`: the scalar Gram bound is strictly above the exact threshold (because `dim H_perp=2`), and the strict-gap conclusion survives.

**Independent verification of report brackets and erratum.** We verified the long rational endpoints of report by exact PD tests `alpha_hi I - T_vv > 0`, `beta_hi S_0-B_c>0`, `d2_hi B_c^{-1}-M_delta>0` and exact rational Rayleigh lower bounds (`A14-A19`). The certified interval is
`beta+delta^2/(2-alpha) in [635906980912029763319345138475606361/308063683407140223628203029721776128, 3312015525583380068048526384749493/1604498351076167075256982407479296] = [2.064206250730, 2.064206250734] > 2`. The older `report / H2_CROSS_BOUND` §2 inference used `alpha <= 693240/421219` in the increasing function `beta+delta^2/(2-alpha)`; the resulting displayed bound `412794956616986/199636223159659 = 2.067735755` is **larger** than the true value (`A26`), so it is not a lower bound. `H2_CROSS_BOUND` and any stale citations (`~2.0677`) should use the repaired value/bracket.

---

## 4. Scalar extremal classification (`PROVED`)

Let `T=[[A,C],[C,D]]>0`, `T_c=diag(B,0)`, `B>=0`, `Delta=AD-C^2>0`, `q=C^2/(AD) in [0,1)`. Exact block inversion gives
\[
\alpha=\frac{A}{\Delta}=\frac1{D(1-q)},\quad \alpha_D=\frac1D,\quad
\beta_0=\frac BA,\quad \beta=\frac{BD}{\Delta}=\frac{B}{A(1-q)},\quad
\kappa=q,\quad
\delta^2=\frac{BC^2}{\Delta^2}=q\alpha\beta=\alpha(\beta-\beta_0).
\]
The parametrization `A=alpha Delta`, `D=1/[alpha(1-q)]`, `C^2=q Delta/(1-q)`, `B=alpha beta(1-q)Delta` is bijective on positive scalar blocks for free `Delta>0`, `alpha>0`, `beta>0`, `q in [0,1)`. Then `B<=1` holds for small `Delta`, and `T<=tau I` is equivalent to `D<=tau` plus `(tau-A)(tau-D)-C^2 >= 0`; equivalently **there exists a feasible pair iff `q < 1 - 1/(alpha tau)`** (at equality `D=tau` and `det(tau I-T)=Delta(1-tau alpha)<0` for every `Delta>0`, checked in C11).

**Theorem 4.1 (sharp supremum).** Fix `tau>0`, `A_0,B_0>0` with `A_0 tau>1`. Over all scalar pairs with `0<T<=tau I`, `0<=T_c<=I`, `alpha<=A_0`, `beta<=B_0`,
\[
\sup \delta^2 = q\alpha\beta\big|_{q=1-1/(A_0\tau),\ \alpha=A_0,\ \beta=B_0}
= A_0B_0\Big(1-\frac1{A_0\tau}\Big).
\]
The supremum is approached as `Delta -> 0` (`A=alpha Delta -> 0`) and is not attained for `A>0`. *Proof:* `delta^2=q alpha beta < (1-1/(alpha tau)) alpha beta = beta(alpha-1/tau)`, increasing in `alpha,beta`; take `Delta->0`. ∎

**Checks/examples.** (i) `(A_0,tau,B_0)=(3/2,1,1)`: sup `=1/2`, sharpening report's `1/4`; report boundary examples `d=5/6`: `delta^2=3/10`, `d=19/20`: `17/38`, both `<1/2`. (ii) `(A_0,tau,B_0)=(9/10,3,1)`: sup `=17/30=0.566667`; the exact rational block
\[
T=\begin{pmatrix}1/15&1/3\\[2pt]1/3&25/9\end{pmatrix},\quad T_c=\begin{pmatrix}2/75&0\\0&0\end{pmatrix}
\]
has `T>0`, `T<=3I`, `T_c<=I`, `alpha=9/10`, `beta=1`, `kappa=3/5`, `delta^2=27/50=0.54`, strictly beating the report example `2/5=0.4` (`C3-C12`). (iii) Shrinking margin (an earlier working report): `T_n=[[5n/(4(n+1)),1],[1,9(n+1)/(5n)]]`, `T_{c,n}=diag(25n/(36(n+1)),0)` has `alpha=n/(n+1)`, `beta=1`, `delta_n^2=4n/[9(n+1)]`, `K_{2,min}=4n^2/9` at `C_A^0=1` (`m_n=1/(n+1)`), verified exactly `n=1..12`; dyadic 5-step product `16536325/59049>200` (`C13-C14`).

**Classification consequence.** In scalar blocks `delta^2=q alpha beta` with `alpha>=1/tau` and `q<=1-1/(alpha tau)`. With `alpha` bounded above and `beta` bounded below (e.g. `beta=1`), `delta^2=O(m/n)` can only arise from `q=kappa -> 0` at rate `O(1/n)` (the scalar version of M2) or from the fibre floor `alpha-1/tau=O(1/n)`; `beta-0` terms do not help since `beta_0<=beta`. Endpoint/fractional/weighted Stein interpolation and scalar norm bounds cannot see `q` (report/140/141).

---

## 5. Quantifier audit of fixed `C_A^0` (`PROVED` audit)

**Correct target statement.** At a dyadic step with coarse side `n=n_{j-1}` and `n'=2n`, the consumer theorem needs constants `C_A^0>1`, `m>0`, `K_1,K_2<inf` independent of `j,k,L_0,n` (uniform over all legal tori and all intermediate laws) such that at **every** step
\[
\alpha_j\le C_A^0-m,\qquad \beta_j\le 1+\frac{K_1}{n},\qquad
\delta_j^2\le \frac{mK_2}{n}. \tag{T*}
\]
`K_2` may depend on `m` (typically `K_2=A/m`); `m` may not shrink with `n`. If `m_j=m(n_j)->0`, then `delta_j^2<=m_jK_2/n_j` is strictly stronger: at the natural strong-coupling margin `m_j~1/n` it asks for `O(1/n^2)`, not `O(1/n)`. If `C_A^0=1` is desired, `(T*)` must be replaced by the stronger pair `alpha_j<=1-c/n` and `delta_j^2<=(1-alpha_j)K_2/n` (or `kappa_j<=K_1/n^2`; report Prop. 4, report).

**Exact checks (`checks.py §D`).**
- report pair `T=[[3/10,1/5],[1/5,4/5]]`, `B_c=1/4`: `alpha=3/2`, `beta=1`, `delta^2=1/4`. Fixed `C_A^0=2`, `m=1/2`: `C_B^min(2)=3/2`, `K_2*(n)=n/2`; `K_2=1` passes at `n=2` and fails at `n=3` and all larger `n` (`D1-D3`).
- Same pair with `C_A^0(n)=alpha+1/n` (`m_n=1/n`): `delta^2=1/4 > m_n K_2/n = K_2/n^2`; exact failure at `n=8, K_2=1`: `1/4>1/64` (`D4`). Halving `m` doubles `K_2` (`D5`).
- report shrinking-margin family: `K_{2,min}=4n^2/9` for `n=2,4,8,16` (`D6`), dyadic product diverges (`C14`).
- Prop. 3 finite-`n` hypothesis: with `K_0=2,K_1=1`, `(1+K_0/n)/(1-K_1/n)<=1+(K_0+2K_1)/n` holds for `n>=K_0+2K_1=4`, touches `2` at `n=4`, exceeds `2` at `n=3.5` (`D7-D9`). State `n>=max(4,2K_1,K_0+2K_1)` when using `beta<=2`.
- `K_2~A/m` scaling verified in all bridge samples (`E1-E3`).

**Document audit (read-only, `audit_fixed_margin.log`, 18 files, 393 lines).** Verified:
- `research/H2_INTERPOLATION.md` (0.12)-(0.13): correct fixed `m`, `C_A^0>1`, uniform constants and product `exp(2(K_1+K_2)/n_0)`.
- `research/SDPI_GRAM_CLOSE.md` Prop. 3: correct fixed-margin shape; finite-`n` threshold note above; Prop. 4 correctly requires stronger `alpha<=1-c/n`, `kappa<=K_1/n^2` for `C_A^0=1`.
- `research/H2_CROSS_BOUND.md` §2: direction erratum (Section 3 here); `report/132` quote stale `~2.0677`; repair with `2.064206`/bracket or short `301/150` certificate.
- `research/report.md` §0(3)/eq (3.8): boundary-`K` display typo (`K_0+2K_1+4K_1(1+a)/(1-a)` instead of exact `K_0+2K_1+8K_1/(1-a)`, `=K_0+10K_1` at `a=0`); already flagged by report; table/log use exact `K`. report replaces the interior term further by `4u_0K_1/m` (Section 6).
- `research/report.md`: scalar sharp `C_B^*` is exact for 2x2 `Block2` (uses `delta^2=alpha beta kappa`), not a general-block closure; report's `C_B^sharp` is the general-block rational closure.
- `research/report.md`: correctly records report as sharper universal bound and notes stale `~2.0677`.
- Public edits are **not** made by this slot; the integrator owns any patch to `research/`/the public repository.

---

## 6. Bridge to Opening 20 (R9) / Cor. 102 / Theorem A' (`PROVED-CONDITIONAL`)

**Setup (`QUOTE` report/SDPI_GRAM_CLOSE).** Along a dyadic tower `n_j=2^j n_0`, suppose at every level `n=n_{j-1}`:
`alpha_j <= 1+a =: u_0` (so also `alpha_D,j <= alpha_j <= u_0`, since `D^{-1}<=D^{-1}+Q_op^*Q_op`), `beta_{0,j} <= 1+K_0/n`, `kappa_j <= K_1/n`, with `K_0,K_1,a` independent of `n`. Fix `C_A^0 = u_0+m` with fixed margin `m>0`, and require `n>=N_min:=max(4,2K_1,K_0+2K_1)`. Write `x=K_1/n<=1/2`. Then
\[
\beta_j\le\frac{1+K_0/n}{1-x},\qquad
\delta_j^2\le \alpha_D\,\beta_j\frac{x}{1-x}
\le u_0\,\beta_j\frac{x}{1-x}.
\]
The Gram criterion with margin `C_A^0-alpha_j>=m` gives `C_B,j <= beta_j + delta_j^2/m`, hence **exact per-step rational closure**
\[
\boxed{\ C_{B,j}\ \le\ C_B^{\sharp}(n)
:=\frac{1+K_0/n}{1-x}\Big(1+\frac{u_0 x}{m(1-x)}\Big)\ }
\tag{6.1}
\]
(`PROVED-CONDITIONAL`). Since `x<=1/2`, `beta_j<=2`, `x/(1-x)<=2x`, this implies the uniform constant shape
\[
C_{B,j}\le 1+\frac{K_{\rm new}}{n},\qquad
K_{\rm new}:=K_0+2K_1+\frac{4u_0K_1}{m}.
\tag{6.2}
\]
The report/Lean constant is `K_old=K_0+2K_1+4C_A^0K_1/m=K_0+2K_1+4(u_0+m)K_1/m`; because `C_A^0=u_0+m`,
\[
\boxed{\ K_{\rm old}-K_{\rm new}=4K_1\quad\text{for every }m>0\ }
\tag{6.3}
\]
(`E1` checks three exact rational parameter sets). Note the gain uses only `alpha_D<=u_0` (margin-free) instead of `alpha<=C_A^0=u_0+m`; it is the transferable improvement from Opening 19 to Opening 20.

**Tower product and gap constant.** By Theorem 1 of report (`p=1` dyadic summable),
\[
\Gamma_k:=\prod_{j=1}^k C_{B,j}\le \exp\!\Big(\frac{2K_{\rm new}}{n_0}\Big)
\quad(\forall k),
\]
so Cor. 102 yields `BP(n_k,varpi)` with
\[
\varpi=\min\!\Big(\frac12,\frac1{C_A^0}\Big)\exp\!\Big(-\frac{2K_{\rm new}}{n_0}\Big),
\]
and Theorem A' gives `m_*^{imp}=\varpi/(16e^2 ell)`. (If the direct target `beta_j<=1+K_1/n`, `delta_j^2<=mK_2/n` is assumed instead, `C_{B,j}<=1+(K_1+K_2)/n` and `Gamma_k<=exp(2(K_1+K_2)/n_0)`, report; identical consumer.)

**Exact optimizer comparison.** report optimizes `varpi(m)=min(1/2,1/u) exp(-2K(m)/n_0)` with `u=u_0+m`. Since `K_new(m)=K_old(m)-4K_1` for every `m`, both objectives have the same derivative and the same optimum `m_opt`/`u_opt`:
- boundary regime `u=2`, `m=1-a` when `a<1` and `K_1<=K_1^*=n_0(1-a)^2/[16(1+a)]`;
- otherwise `m_opt=m^*=(c+sqrt(c^2+4c u_0))/2`, `c=8u_0K_1/n_0`, `u_opt=u_0+m^*`.

At the same `m_opt`,
\[
\varpi_{\rm new}(m)=\exp\!\Big(\frac{8K_1}{n_0}\Big)\varpi_{\rm old}(m)
\quad\Longrightarrow\quad
\boxed{\ \varpi_{\max,\rm new}=e^{8K_1/n_0}\,\varpi_{\max,\rm old},\quad
m_{*,\rm new}^{imp}=e^{8K_1/n_0}\,m_{*,\rm old}^{imp}.\ }
\tag{6.4}
\]
Selected exact comparison (`table_bridge_optimization.csv`; old = report values):

| `K_0` | `K_1` | `n_0` | `a` | regime | `m_opt` | `u_opt` | `K_old` | `K_new` | `varpi_old` | `varpi_new` | gain `e^{8K_1/n_0}` | `m_*^{imp}` new |
|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.1 | 2 | 0 | boundary | 1.000 | 2.000 | 1.000 | 0.600 | 1.839e-1 | 2.744e-1 | 1.49 | 1.161e-3 |
| 0 | 0.125 | 2 | 0 | boundary | 1.000 | 2.000 | 1.250 | 0.750 | 1.433e-1 | 2.362e-1 | 1.65 | 9.989e-4 |
| 0 | 0.25 | 2 | 0 | interior | 1.618 | 2.618 | 2.118 | 1.118 | 4.594e-2 | 1.249e-1 | 2.72 | 5.281e-4 |
| 0 | 1 | 2 | 0 | interior | 4.828 | 5.828 | 6.828 | 2.828 | 1.857e-4 | 1.014e-2 | 54.60 | 4.289e-5 |
| 0 | 1 | 4 | 0 | interior | 2.732 | 3.732 | 7.464 | 3.464 | 6.416e-3 | 4.741e-2 | 7.39 | 1.002e-4 |
| 0 | 4 | 2 | 0 | interior | 16.944 | 17.944 | 24.944 | 8.944 | 8.183e-13 | 7.272e-6 | 8.89e6 | 3.075e-8 |
| 1 | 1 | 2 | 0 | interior | 4.828 | 5.828 | 7.828 | 3.828 | 6.833e-5 | 3.731e-3 | 54.60 | 1.578e-5 |

Rows are `NUMERICAL`/algebraic optimization values from the `PROVED` formulas (6.2)-(6.4); `E3` verifies `K_old-K_new=4K_1` and the `varpi_new/varpi_old=e^{8K_1/n_0}` identity to `<1e-10` for every row. At `K_1=0`, gain is `1`. Validity starts at `j_start=min{j: 2^j n_0>=N_min}` (finite early levels absorbed as in report).

**Further per-step improvement (`PROVED-CONDITIONAL`).** `C_B^sharp` in (6.1) is strictly sharper than `1+K_new/n` (e.g. sample `K_0=0,K_1=1,n=4,u_0=1,m=1`: `C_B^sharp=16/9=1.7778` vs `1+K_new/n=5/2=2.5`, `E5`), with first-order excess `K_0+(1+u_0/m)K_1` instead of `K_0+(6+4u_0/m)K_1` (old Lean). For a rigorous tower product with `C_B^sharp` one must absorb its `O(1/n^2)` terms at a finite `n_start` (or keep the exact sum); we state only the uniform `K_new` optimizer theorem (6.4) as the rigorous constant-budget gain and leave the sharper finite-`n` optimization `OPEN`/routine.

**What downstream targets move.**
- **Opening 20 (R9 optimized Gram margin and tower summability):** the entire `varpi(m)` curve is multiplied by `e^{8K_1/n_0}` at fixed `m`; the optimizer `m_opt`, `u_opt` and `K_1^*` are unchanged, while `K_1`-dependent losses are reduced by the factor `4K_1` in `K(m)`. This directly raises Cor. 102's `varpi` and Theorem A''s `m_*^{imp}` by (6.4) under unchanged hypotheses.
- **Opening 14 (R2 fibre margin `alpha_D`):** any R2 uniform bound `a_0=sup alpha_D<inf` can replace `u_0` in (6.2); if `a_0<u_0`, re-optimize with `c=8a_0K_1/n_0` (same formula) for an additional gain over (6.4). If only `u_0<=1+a` is known, (6.4) already holds.
- **Opening 15 (weighted coherence / compressed Schur `kappa`):** a direct all-`g` bound `kappa<=K_1/n` (or `R_coh<=C n'^3` with `(X)` contraction, report/137) feeds (6.2) with explicit `K_new`; `R_coh<=C n'^2` stays dead.
- **Opening 16 (direct `X_avg` / `(LD)+(SC)`):** `(T*)` is the exact target in `H2_INTERPOLATION`; the bridge identifies the sharpest current general-block cross bound and its audited constants.

---

## 7. External adaptation and credit

an earlier working report verified survey (`the working archive`) was integrated: **no external result supplies a 4D weak-coupling estimate for `E`, `(H1)`, `(H2)`, or `P`; all remain OPEN**, and Clay remains "Unsolved" (survey snapshot 2026-12-23 04:20Z). External context used here is credit/format only, not mathematical input:

- **rStation** (`<https://rstation.ai/problems/yang_mills/papers>`, AI-generated, unrefereed, no explicit licence; cite only): papers #2 (corner inequality `|Hess sum Re Tr U_p|<=4d`, claimed 4D SU(2) `beta_W<1/8`), #11 (gauge-orbit forced Hessian, claimed `beta_W<9/56`), #4 (total-purity recursion, `1-Q<=1/69`, gap at `1/450`), #10 (`beta<1/9`), #19 (one-site Kogut-Susskind gap). These are **strong-coupling comparators only** and are not used in any proof here.
- **Yi Yu**, *Certified bounds on the plaquette of 4D SU(3) lattice YM at beta=6*, Zenodo 25530047 (created 2026-12-22T19:17:53Z; no licence; cite only; AI agents; no human peer review; fixed spacing, no continuum/gap): inspiration for the exact rational certificate + independent checker format. Our rational certificates are independently constructed pure-stdlib code; no code or data copied.
- **Shoal** (`shoal/yang-mills-mass-gap`, issues #8/#11): verification/statement-fidelity context (no mass gap; Alpoge-Sussman subsequent, one observable; no licence for Alpoge-Sussman, cite only). **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence/Wightman package; no unique infinite-volume limit and no mass gap; not used as an estimate. **KITP** 3rd/4th statements; **Goldstein-Guevara** `qed3-mass-gap` (3D abelian Higgs, Apache-2.0, not pure 4D YM); **Francescato** Hexagon `2612.00919v3`/`2612.03348v2` (3D SU(2) strong coupling, CLAIMED); **Piazza-Shen** arXiv:2610.35286, **Shen** arXiv:2611.39042, **Nissim** arXiv:2510.22788, **Misumi** arXiv:2612.00849; **Cohen** one-phase equivalences; **Alpoge-Sussman** (no licence, do not copy) - all context only, as curated in `the working archive` and `external_research/HANDOFF.md`.
- Internal inputs: report (`H2_INTERPOLATION`), report (`H2_CROSS`), report (`H2_CROSS_BOUND`), report/138/139/140/141/142/143/144/145, report (`R9`), report (`SDPI_BLOCK_EXACT`), report/291 referee audits. The opening's "fixed-margin interpolation inequality" target is answered by the exact algebra: homogeneous/fractional Stein interpolation cannot see the cross term (report fractional profile); the additive defect-excess bound of report plus the Master Cross Lemma (0.1) is the sharp crossing.

---

## 8. OPEN items / blockers

1. **Actual 4D SU(2) Wilson + intermediate non-Wilson tower laws:** prove all-`f` bounds `alpha_D<=a_0`, `beta_0<=1+K_0/n` (or `beta<=1+K_1/n`), and `kappa<=K_1/n` (or directly the weighted leakage/`delta` bound) uniformly in volume, scale and tuning; `OPEN`. No actual-Wilson counterexample is constructed here.
2. **`C_A^0=1` branch:** requires `alpha_j<=1-c/n` and `kappa_j<=K_1/n^2` (or equivalent); unproved; the report shrinking-margin family shows scalar endpoints alone cannot remove the stronger rate requirement (`OPEN`/`COUNTEREXAMPLE` abstract).
3. **Rigorous optimization for `C_B^sharp`** including `O(1/n^2)` terms (beyond the uniform `K_new` theorem (6.4)): routine finite-`n` bookkeeping, left `OPEN` here.
4. **4x4 example:** abstract `Hilbert-space block` (`dim H_perp=2`) strict-gap certificate only; it is not an actual-Wilson counterexample and is not needed for the sufficient Gram closure.
5. **Public-doc errata:** `H2_CROSS_BOUND` §2 direction/2.0677; stale `report/132` citations; an earlier working report boundary-`K` display; `SDPI_GRAM_CLOSE` Prop. 3 finite-`n` threshold note. Integrator review/patch required; this slot did not edit shared files/the public repository.

---

## 9. Files and reproducibility (all in `the working archive`)

| File | Contents |
|---|---|
| `REPORT.md` | This report. |
| `checks.py` | Pure-stdlib exact checks, sections A-E; **98 PASS / 0 FAIL**. Run `python3 checks.py`. |
| `w37_170_lib.py` | Exact rational matrix/eigen-bracket library (Fraction only; `is_pd`, `is_psd`, generalized eigen brackets). |
| `checks.log` | Captured output (98 PASS / 0 FAIL). |
| `audit_docs.py`, `audit_fixed_margin.log`, `audit_fixed_margin.json` | Read-only document audit (18 files, 393 log lines) and curated verdicts. |
| `table_bridge_optimization.csv` | Old vs new bridge constants and `varpi`/`m_*^{imp}` table. |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
