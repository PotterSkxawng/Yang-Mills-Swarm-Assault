# Finite-horizon fixed-margin `n^{-2}` boundary thresholds, an erratum adjudication, and exact finite-state Markov-kernel testbeds

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact rational algebra): finite-horizon `p=2` fixed-margin boundary-threshold factorization `K_1^{(k,2)}(a,n_0)=n_0^2((1-a)/(1+a))b_k(a)` with `b_k(a)` the unique positive root of `sum_{j=0}^{k-1} b/(4^j+b)=(1-a)/2`; exact closed forms `b_1=(1-a)/(1+a)` and `b_2(a)=(-(5+5a)+\sqrt{73+18a+9a^2})/(2(3+a))`; strict decrease in `a` and `k`, exact `n_0^2` scaling, convergence `b_k(a) downarrow y_2(a)`, strict dominance over the leading surrogate `K_1^*=3n_0^2(1-a)^2/(8(1+a))`, and margin-cost ratio strictly below the leading ratio `(1-a)^2/(1+a)`. `NUMERICAL` with certified rational brackets: finite-horizon fixed-margin table `K_1^{(k,2)}(a,2)` on `a in {0,1/10,1/4,1/2,3/4,9/10}`, `k=1..12` (bracket width `<=1e-14` in `b_k`), and independent infinite-horizon brackets for `y_2(a)`, `K_1^{**}(a,2)` matching earlier report printed decimals and containing earlier report finite `a=0` rows. `REFUTED CLAIM` (erratum adjudication): the stalled earlier report draft's alleged "dropped `(1-a)` factor" erratum to earlier report Theorem 3(5) is a misquote; earlier report's displayed bound includes `(1-a)` and is valid. `PROVED` (finite-state exact testbeds) / `COUNTEREXAMPLE` (finite non-Wilson models only): exact `Z_8` doubly stochastic circulant Markov kernels with exact rational Gram invariants; M1 has a certified bracket containing `alpha=4`, exact `beta_0=8/5`, `kappa=1/15`, `beta=12/7`, `delta^2=4/21` (`delta^2<alpha beta kappa=16/35`, strict non-scalar gap `4/15`), and normalized `B_c=A` variant `beta_0=1, beta=15/14, delta^2=10/49`; M2 has `alpha in (58.284271247,58.284271248)`, `beta_0=2`, `kappa=4/5`, `beta=10`, `delta^2=40`, and is an exact `n^{-2}`/M1/M3 separator. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity. |
| Scope | Exact scalar-frontier finite-horizon product algebra under the fixed-margin hypothesis `(M3)` (`alpha<=1+a`, `a>=0` fixed), certified rational enclosures, line-locked source adjudication, and exact finite-state Markov-kernel testbeds. No actual 4D SU(2) Wilson estimate or mass-gap/continuum claim is made; no toy-to-Wilson inference is drawn. |
| Constants | `K_1^{(2,2)}(a,n_0)=n_0^2((1-a)/(1+a))(-(5+5a)+\sqrt{73+18a+9a^2})/(2(3+a))`; at `a=0,n_0=2`: `K_1^{(2,2)}=2(\sqrt{73}-5)/3=2.362669163545...`; `a=1/2,k=2`: `0.319767595303...` (vs infinite `K_1^{**}(1/2,2)=0.292522684425...`); `a=3/4,k=2`: `0.062387017485...` (vs infinite `0.057845357658...`); finite-horizon thresholds at `a=1/2`: `k=2:0.3197675953`, `k=4:0.2940877095`, `k=8:0.2925287652`, `k=12:0.2925227082`, limit `0.2925226844`; Markov testbeds as in the claim row; `checks.py` summary `PASS=556 FAIL=0`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, deterministic, exact `Fraction` + rational eigen/PD certificates), `checks.log` (`SUMMARY PASS=556 FAIL=0`), `CLAIM.md`. |
| One-line public summary | Exact finite-horizon fixed-margin boundary thresholds for the `n^{-2}` SDPI branch with closed forms and certified tables, a correction to a misquoted strict-dominance proof, and exact finite-state Markov-kernel testbeds separating model facts from open actual-Wilson inputs. |
| Opening exploited | earlier report finite-horizon `p=2` optimizer/threshold table at `a=0` only (general `a` only `k=1`); earlier report infinite-horizon fixed-margin factorization `K_1^{**}(n_0,a)=n_0^2((1-a)/(1+a))y_2(a)` and Gaussian/Q8 testbeds; earlier report Theorem 3(5) strict-dominance proof; stalled earlier report draft (no `REPORT.md`, `checks.log` stops in S2, unsubmitted "dropped `(1-a)`" erratum claim and unfinished testbed plans). |
| Ledger item moved | C07-L3 primary: finite-horizon `n^{-2}` fixed-margin `(M3)` phase law, exact closed forms, certified threshold table on an `a`-grid for `k=1..12`, convergence/margin-cost laws, and independent certification of infinite thresholds; C07-L7 secondary: new exact finite-state Markov-kernel testbeds/separators and toy-to-Wilson scope lock; C07-L3 erratum state corrected (false earlier report erratum refuted, earlier report survives). |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** earlier report (Theorem 1 and its `a=0` table) closed the finite-horizon `n^{-2}` optimizer for `a=0`, with general fixed margin only at `k=1` (`K_1^{(1,2)}=n_0^2(1-a)^2/(1+a)^2`). earlier report certified the infinite-horizon fixed-margin threshold via `y_p(a)` and gave finite Gaussian/Q8 separators. The prior-wave E3 thread earlier report stalled without a `REPORT.md`: its `checks.log` stops inside S2 and its draft makes an unverified erratum claim against earlier report Theorem 3(5). No finite-horizon fixed-margin table, general-`a` `k=2` closed form, or genuine finite-state Markov-kernel realization existed in the accepted record.

**Result.**
1. **Finite-horizon fixed-margin threshold theorem (`PROVED`).** Under `(M3)` `alpha<=1+a` with `0<=a<1`, `a` fixed, the boundary threshold at finite horizon `k` is
   \[
   K_1^{(k,2)}(a,n_0)=n_0^2\,\frac{1-a}{1+a}\,b_k(a),\qquad
   \sum_{j=0}^{k-1}\frac{b_k(a)}{4^j+b_k(a)}=\frac{1-a}{2},
   \]
   with `b_k(a)` unique positive. Closed forms: `b_1=(1-a)/(1+a)`, `b_2(a)=(-(5+5a)+\sqrt{73+18a+9a^2})/(2(3+a))`. `b_k(a)` strictly decreases in `a` and `k`, scales exactly with `n_0^2`, and decreases to `y_2(a)` as `k->infinity`. For `a>=1` no boundary regime exists (all `K_1>0` are interior).
2. **Certified table and margin cost.** Exact rational bisection certificates for `k=1..12` on six rational margins, independent infinite-horizon brackets matching earlier report to 12 decimals and containing earlier report's `a=0` rows; finite-horizon thresholds strictly exceed the leading surrogate at every grid point; finite margin-cost ratios `K_1^{(k,2)}(a,2)/K_1^{(k,2)}(0,2)` are strictly below the leading ratio `(1-a)^2/(1+a)` and increase in `k` toward the (still lower) infinite-horizon ratio.
3. **Erratum adjudication.** earlier report's unsubmitted "dropped `(1-a)`" claim is refuted by line-lock and exact algebra: earlier report wrote `term=(1-a)3/(8*4^l+3(1-a)) < (1-a)3/(8*4^l)` and summed to `(1-a)/2`. earlier report misquoted the middle as `3/(8*4^l)`. earlier report Theorem 3(5) survives unchanged.
4. **Exact finite-state Markov-kernel testbeds.** Rational doubly stochastic positive-definite convolution kernels on `Z_8` with a non-subgroup coarse partition `{0,1,2,3}|{4,5,6,7}` give exact rational Gram invariants: non-scalar strict cross-leakage (`M1`: `delta^2=4/21<16/35=alpha beta kappa`) and a high-leakage separator (`M2`: `kappa=4/5`, so `kappa*2^2=16/5>K_1^{**}(0,2)=2.08344886...`, violating the `n^{-2}` bound at `K_1=1`, with `beta_0=2` and `alpha>58` also violating level-uniform `(M1)`/`(M3)`).

**Ledger change.** C07-L3 moves from "finite-horizon `p=2` optimizer only at `a=0`, infinite fixed-margin thresholds only at `k=infinity`, no finite-horizon `(M3)` table" to "complete finite-horizon fixed-margin threshold law with exact `k=2` closed form, certified `a`-grid table `k=1..12`, convergence/margin-cost laws, and an adjudicated false-erratum record"; C07-L7 gains two genuine finite-state Markov-kernel testbeds with exact invariants and explicit non-Wilson scope. Actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, and the A' package remain `OPEN`.

---

## 1. Setup and the finite-horizon fixed-margin theorem

Use the finite-horizon `n^{-2}` setup of earlier report: `n_j=2^j n_0`, `u_0=1+a`, `m>0`, `u=u_0+m`, `r=u/m`, `K_0>=0`, `K_1>0`, `n_0^2>K_1`, `x_j=K_1/(4^j n_0^2)=c/4^j` with `c=K_1/n_0^2`; the finite-horizon product and objective are
\[
\Gamma_k^{(2)}(m)=\prod_{j=0}^{k-1}\Big(1+\frac{K_0}{n_j}\Big)\frac{m+u_0 x_j}{m(1-x_j)},\qquad
\Phi_k^{(2)}(m)=\frac{\min(1/2,1/(u_0+m))}{\Gamma_k^{(2)}(m)},
\]
and earlier report Theorem 1 states that for `a<1`, boundary `m_k^*=m_b:=1-a` (`u=2`) is optimal iff `q_k^{(2)}(m_b)<=1`, where `q_k^{(2)}(m)=((u_0+m)/m)\sum_{j<k} u_0 x_j/(m+u_0 x_j)`.

**Theorem A (fixed-margin factorization; `PROVED`).** Fix `k>=1`, `n_0>0`, `0<=a<1`, and put `b:=(1+a)c/(1-a)` (so `c=(1-a)b/(1+a)`). Then
\[
q_k^{(2)}(m_b)=\frac{2}{1-a}\sum_{j=0}^{k-1}\frac{b}{4^j+b},
\]
and the boundary threshold `K_1^{(k,2)}(a,n_0)` is
\[
\boxed{\ K_1^{(k,2)}(a,n_0)=n_0^2\,\frac{1-a}{1+a}\,b_k(a),\qquad S_k(b_k(a)):=\sum_{j=0}^{k-1}\frac{b_k(a)}{4^j+b_k(a)}=\frac{1-a}{2}.\ }
\]
`b_k(a)>0` is unique; `b_k(a)` strictly decreases in `a` on `[0,1)` and strictly decreases to `y_2(a)` as `k->infinity`, where `y_2(a)` solves `sum_{j>=0} y/(4^j+y)=(1-a)/2` (the earlier report constant); `K_1^{(k,2)}(a,n_0)=n_0^2 K_1^{(k,2)}(a,1)`. For `a>=1` (`m_b<=0`) there is no boundary regime: for every `K_1>0` the unique maximizer is the interior root of `q_k^{(2)}(m)=1`.

*Proof.* Substituting `x_j=c/4^j` and `u_0=1+a`, `m_b=1-a` gives `u_0x_j/(m_b+u_0x_j)=b/(4^j+b)`; also `(u_0+m_b)/m_b=2/(1-a)`, so `q_k^{(2)}(m_b)=1` is `S_k(b)=(1-a)/2`. For `b>0` each summand `b/(4^j+b)` is strictly increasing in `b` (derivative `4^j/(4^j+b)^2>0`), with limits `0` at `b->0+` and `1` at `b->infinity`; hence `S_k` increases strictly from `0` to `k>(1-a)/2`, proving existence and uniqueness. As `a` increases, the right side `(1-a)/2` decreases, so the root `b_k(a)` decreases strictly; termwise `S_k<S_{k+1}` gives `b_{k+1}(a)<b_k(a)` and `S_inf(b_k(a))>(1-a)/2=S_inf(y_2(a))` gives `y_2(a)<b_k(a)`, with convergence by uniform tail bounds. At `a>=1`, `m_b<=0` lies outside `m>0`; on `m>0` one has `u>2` and `q_k(m)` strictly decreases from `+infinity` to `0`, so its unique root is the interior maximizer. ∎

**Closed forms (`PROVED`).**
- `k=1`: `b_1(a)=b/(1+b)=(1-a)/2` gives `b_1(a)=(1-a)/(1+a)`, hence `K_1^{(1,2)}(a,n_0)=n_0^2(1-a)^2/(1+a)^2` (recovers earlier report).
- `k=2`: `S_2(b)=b/(1+b)+b/(4+b)=(1-a)/2` is equivalent to
  \[
  (3+a)b^2+(5+5a)b-4(1-a)=0,
  \]
  whose unique positive root is
  \[
  \boxed{\ b_2(a)=\frac{-(5+5a)+\sqrt{73+18a+9a^2}}{2(3+a)},\qquad
  K_1^{(2,2)}(a,n_0)=n_0^2\,\frac{1-a}{1+a}\,b_2(a).\ }
  \]
  At `a=0` this is `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6`, matching earlier report. The exact rational identity
  \[
  S_2(b)-\frac{1-a}{2}=\frac{(3+a)b^2+(5+5a)b-4(1-a)}{2(1+b)(4+b)}
  \]
  is certified in `checks.py` at five distinct rational `b` values for every rational grid `a` (degree-2 numerator equality), together with exact integer-square-root brackets separating the root.

**Strict dominance over the leading surrogate (`PROVED`).** Put `K_1^*(a,n_0):=3n_0^2(1-a)^2/[8(1+a)]`. At `K_1=K_1^*` one has `b=3(1-a)/8`, and the `j`-th summand equals
\[
\frac{b}{4^j+b}=\frac{3(1-a)}{8\cdot 4^j+3(1-a)}<(1-a)\frac{3}{8\cdot 4^j}.
\]
Summing `j=0,...,k-1` gives `S_k(b)<(1-a)/2`, so by strict increase of `S_k`, `b_k(a)>b` and `K_1^{(k,2)}(a,n_0)>K_1^*(a,n_0)` for every finite `k>=1` and `0<=a<1`. (The `k->infinity` statement is earlier report Theorem 3(5), re-certified below.)

**Margin-cost ratio (`PROVED` + certified).** Since `K_1^{(k,2)}(a,n_0)` decreases strictly in `a`, define `R_k(a):=K_1^{(k,2)}(a,2)/K_1^{(k,2)}(0,2)`. On the certified grid, `R_k(a)<(1-a)^2/(1+a)` for every `k=1..12`; for fixed `a`, `R_k(a)` strictly increases with `k` and approaches (from below) the infinite-horizon ratio `K_1^{**}(a,2)/K_1^{**}(0,2)`, which is also strictly below `(1-a)^2/(1+a)`. This is a genuine sharpening of the fixed-margin `(M3)` cost accounting at finite horizon.

---

## 2. Certified table and inherited-constant recheck

All entries below are exact rational bracket certificates produced by `checks.py`; displayed decimals are `NUMERICAL` roundings of the certified brackets (full 14-decimal endpoint certificates are in `checks.log`). Every `b_k(a)` bracket `[lo,hi]` satisfies `S_k(lo)<(1-a)/2<S_k(hi)` in exact `Fraction` arithmetic.

**Table 1. `K_1^{(k,2)}(a,n_0=2)` (certified brackets; decimals printed to 12 places).**

| `a` | `k=1` | `k=2` | `k=3` | `k=4` | `k=6` | `k=8` | `k=12` | `k=infinity` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `0` | `4.000000000000` | `2.362669163545` | `2.146730028593` | `2.098908657178` | `2.084408272423` | `2.083508800547` | `2.083449098111` | `2.083448863991..992` |
| `1/10` | `2.677685950413` | `1.664815700337` | `1.522760069028` | `1.491026211426` | `1.481384158564` | `1.480785750947` | `1.480746030398` | `1.480745874632..636` |
| `1/4` | `1.439999999999..1.44` | `0.954571762536` | `0.880997890479` | `0.864368563621` | `0.859301792740` | `0.858987120643` | `0.858966232731` | `0.858966150818..820` |
| `1/2` | `0.444444444444` | `0.319767595303` | `0.298885709876` | `0.294087709477` | `0.292620006611` | `0.292528765151` | `0.292522708178` | `0.292522684425..426` |
| `3/4` | `0.081632653061` | `0.062387017485` | `0.058917491135` | `0.058109708233` | `0.057861808933` | `0.057846385588` | `0.057845361673` | `0.057845357658` |
| `9/10` | `0.011080332409` | `0.008716122872` | `0.008274784791` | `0.008171348977` | `0.008139553733` | `0.008137574747` | `0.008137443364` | `0.008137442849` |

Intermediate `k` values (`k=5,7,9,10,11`) are certified in `checks.log`. Certified limit values (`y_2(a)`, `K_1^{**}(a,2)`):

| `a` | `0` | `1/10` | `1/4` | `1/2` | `3/4` | `9/10` |
|---|---:|---:|---:|---:|---:|---:|
| `y_2(a)` certified 12-digit bracket | `(0.520862215997,0.520862215998)` | `(0.452450128360,0.452450128361)` | `(0.357902562841,0.357902562842)` | `(0.219392013319,0.219392013320)` | `(0.101229375902,0.101229375903)` | `(0.038652853533,0.038652853534)` |
| `K_1^{**}(a,2)=4(1-a)/(1+a)y_2(a)` | `(2.083448863988,2.083448863992)` | `(1.480745874632,1.480745874636)` | `(0.858966150818,0.858966150820)` | `(0.292522684425,0.292522684426)` | `(0.057845357658,0.057845357658)` | `(0.008137442849,0.008137442849)` |
| ratio `K_1^{**}/K_1^*` | `1.388965909` | `1.340592972` | `1.272542445` | `1.170090...` | `1.079780...` | `1.030742...` |

**Independent checks of inherited constants (all PASS).**
- earlier report's printed `y_2(a)` and `K_1^{**}(a,2)` decimals for all six grid points lie inside our independent 12-digit certified brackets; the exact `n_0^2` scaling and the strict dominance `K_1^{**}>K_1^*` are re-certified (no erratum in earlier report on these items).
- earlier report's finite-horizon `a=0` table `k=1..10` brackets contain our independent certified `K_1^{(k,2)}(0,2)` brackets; the exact `k=2` closed form lies in `(2.362669,2.362670)`.
- Our `k=2` closed-form bracket at every grid `a` `0,1/10,1/4,1/2,3/4,9/10` overlaps the independent bisection bracket (`b2lo<=bhi  and  blo<=b2hi`), and the rational polynomial identity is verified at 5 points per `a`.
- Strict monotonicity in `k` (all six `a`, `k=1..12`), in `a` (all twelve `k`), convergence `y_2(a)<b_12(a)<...<b_1(a)`, finite-vs-infinite gap shrinking from `k=2` to `k=12`, and `k=12` threshold strictly above `K_1^{**}` are certified on the full grid.
- Finite-horizon threshold exceeds `K_1^*` for all 6 margins and `k in {1,2,3,5,12}` (30 exact checks).
- Margin-cost ratios: `R_k(a)<(1-a)^2/(1+a)` for all 5 positive margins x `k=1..12` (60 checks), strictly increasing in `k` for every `a!=0` (5 checks), and below the infinite-horizon ratio at `k=12` (5 checks). Sample values of `R_12(a)`: `a=1/10: 0.710718602`, `a=1/4: 0.412280882`, `a=1/2: 0.140403098` vs leading ratios `0.736363636`, `0.45`, `0.166666666`.

---

## 3. Adjudication: earlier report's unsubmitted erratum claim is refuted

**Claim in stalled draft.** earlier report `checks.py` lines 659-661 state: "earlier report line writes term `< 3/(8*4^l)`, sums to `<1/2`, then asserts multiplying by `(1-a)` ... That intermediate bound dropped `(1-a)`; for `a=1/2` the claimed implication is false." earlier report has no `REPORT.md`; its `checks.log` contains only S1 and part of S2 (116 lines) and never reached its S4 "erratum" block. The claim is therefore not an accepted erratum; we adjudicate it line-locked. (The accepted earlier report result itself is re-certified independently by exact brackets in Section 2.)

**Line-locked source (earlier report `REPORT.md`, Theorem 3(5) proof, lines 230-235).** The displayed chain is
\[
\frac{u_0K_1^*}{(1-a)n_0^2 4^l+u_0K_1^*}
=\frac{3(1-a)}{8\cdot 4^l+3(1-a)}
=(1-a)\,\frac{3}{8\cdot 4^l+3(1-a)}
<(1-a)\,\frac{3}{8\cdot 4^l},
\]
"so the sum is strictly less than `(1-a)(3/8) sum_l 4^{-l}=(1-a)/2`". The factor `(1-a)` is present in the displayed intermediate bound and in the final sum. earlier report misquotes the middle expression as `3/(8*4^l)` (without `(1-a)`), making its "witness" compare against a bound earlier report never wrote.

**Exact certification.** For every grid `a in {0,1/10,1/4,1/2,3/4,9/10}` and `l=0..6` in exact `Fraction` arithmetic (with `n_0=2`, `K_1^*=3n_0^2(1-a)^2/(8(1+a))`):
\[
\frac{(1+a)K_1^*}{(1-a)4^l n_0^2+(1+a)K_1^*}=\frac{3(1-a)}{8\cdot 4^l+3(1-a)}<(1-a)\frac{3}{8\cdot 4^l},
\]
and for `L in {1,4,10,30}` the prefix of the majorant is `< (1-a)/2` with exact geometric tail `(1-a)/(2*4^L)` summing to `(1-a)/2`. For `a>0` the misquoted quantity `3/(8*4^l)` is strictly larger than earlier report's bound; at `a=0` it coincides.

**Verdict.** `REFUTED CLAIM` / no erratum: earlier report Theorem 3(5) strict-dominance proof is correct as written; its conclusion `K_1^{**}>K_1^*` remains `PROVED` (re-certified independently by exact brackets in Section 2). Stalled earlier report's draft erratum must not enter the ledger as an erratum.

---

## 4. Exact finite-state Markov-kernel testbeds (`Z_8`)

**Construction (exact rational).** Let `G=Z_8` with uniform measure. For a symmetric probability `mu(g)=mu(-g)` (rational), let `T_{x,y}=mu(x-y)` be the transition matrix of the random walk on `Z_8` with increment law `mu`. Then `T` is symmetric, nonnegative, row-stochastic with row sums 1: a genuine finite-state Markov kernel; `T` is self-adjoint on `L^2(uniform)`. We take **lazy/symmetric positive-definite** kernels (`T` positive definite; exact Sylvester leading-minor check on the rational orthogonal transform). Let `Q` be the exact orthogonal basis with equal norm: two coarse indicators `1_A,1_B` for the non-subgroup partition `A={0,1,2,3}`, `B={4,5,6,7}`, and three Hadamard mean-zero vectors of norm 2 on each block (`Q^T Q=4I_8`). Then `T_orth=(1/4)Q^T T Q` is an exact rational symmetric matrix in an orthonormal basis, with block decomposition `H_c` (dim 2, coarse) and `H_v` (dim 6, vertical). `B_c` is either `I_2` on `H_c` or `B_c=A`. All Gram invariants use the exact definitions of earlier report/earlier report: `alpha=||D_A^{-1}||`, `beta_0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `delta^2=||D^{-1}C^*S^{-1}B_c^{1/2}||^2`, with `S=A-CD^{-1}C^*`, `D_A=D-C^*A^{-1}C`. All brackets come from exact rational PD/eigenvalue certificates (Rayleigh witnesses for lower bounds, exact rational Sylvester `t A - M > 0` bisection for upper bounds); no floating-point value is trusted as a certificate.

**Table 2. Exact Markov-kernel testbeds (`n_coarse=2`, the two coarse block indicators).**

| Model | law `mu` on `Z_8` | `B_c` | `alpha` | `beta_0` | `kappa` | `beta` | `delta^2` | `alpha beta kappa` |
|---|---|---|---:|---:|---:|---:|---:|---:|
| M1 | `(1/2,1/8,1/8,0,0,0,1/8,1/8)` | `I_2` | `4` (cert bracket) | `8/5` | `1/15` | `12/7` | `4/21` | `16/35` |
| M1 | same | `A` | `4` (cert bracket) | `1` | `1/15` | `15/14` | `10/49` | `2/7=14/49` |
| M2 | `(7/20,1/5,1/10,0,1/20,0,1/10,1/5)` | `I_2` | `(58.284271247,58.284271248)` | `2` | `4/5` | `10` | `40` | `(466.274169...,466.274170...)` |

**Exact findings (finite testbed only; no Wilson implication).**
1. **M1 (`B_c=I_2`):** `T` is symmetric, row-stochastic, positive definite (all 8 eigenvalues positive; exact Sylvester on `T_orth`). Exact eigenvector checks give `A` eigenvalues `1,5/8` (`beta_0=8/5`), `S` eigenvalues `1,7/12` (`beta=12/7`), `K=A^{-1}C D^{-1}C^T` eigenvalues `1/15,0` (`kappa=1/15`), and `Z=D^{-1}C^T S^{-1}C D^{-1}` has largest eigenvalue `4/21`. Thus the scalar identity `beta=beta_0/(1-kappa)=12/7` holds, while the **non-scalar strict cross-leakage gap** is exact: `delta^2=4/21=20/105 < 48/105=16/35=alpha beta kappa`, gap `4/15`. Hence this is a genuine Markov-kernel finite block with strict `delta^2<alpha beta kappa` (not a scalar block).
2. **M1 with normalized coarse operator `B_c=A`:** `beta_0=1` exactly (so `(M1)` with `K_0=0` holds at the coarse level), `beta=15/14=beta_0/(1-kappa)`, `kappa=1/15`, `delta^2=10/49 < 2/7=alpha beta kappa` with exact gap `4/49`. `alpha=4` (certified bracket) still violates fixed-margin `(M3)` at `a=0` (`alpha<=1`); it can satisfy `(M3)` only for `a>=3` (borderline at `a=3` if `alpha=4`).
3. **M2 (high-leakage separator):** exact invariants `beta_0=2`, `beta=10=beta_0/(1-kappa)`, `kappa=4/5`, `delta^2=40`, `alpha in (58.284271247,58.284271248)`; `delta^2=40<alpha beta kappa=8*alpha in (466.274169976,466.274169984)`, a large non-scalar gap. With `n_coarse=2`, `kappa n_coarse^2=4*(4/5)=16/5=3.2 > K_1^{**}(0,2) in (2.083448863988,2.083448863992)`; equivalently for `K_1<=K_1^{**}` the `n^{-2}` bound `kappa<=K_1/n_coarse^2` fails. At `K_1=1` this is a direct finite-state Markov-kernel counterexample to any inference from `n^{-2}` alone; moreover `beta_0=2` violates level-uniform `(M1)` for every fixed `K_0` (at level `n_j=2^j n_0`, `1+K_0/n_j ->1<2`), and `alpha>58` violates every fixed-margin `(M3)` with `a<57`.
4. **No toy-to-Wilson leak:** M1 and M2 are finite-state rational kernels, not actual 4D SU(2) Wilson measures/operators. They certify sharpness, strictness, and separator facts inside the abstract finite-dimensional block class only. No actual-Wilson bound, mass-gap, continuum, or `(H1)` claim follows. Conversely, a Markov kernel on `Z_8` is not a lattice Yang-Mills Gibbs measure; its invariants cannot be cited as Wilson estimates.

---

## 5. Scope audit and labels

| Item | Label | Evidence / scope |
|---|---|---|
| Finite-horizon fixed-margin threshold factorization Theorem A; `k=1` and general-`a` `k=2` closed forms; monotonicity/scaling/convergence; strict dominance over `K_1^*`; margin-cost ordering | `PROVED` algebra / exact rational | Sections 1-2; `checks.py` S1; exact `Fraction` identities and polynomial/sqrt certificates |
| Finite-horizon table `K_1^{(k,2)}(a,2)`, `k=1..12`, six grid margins; infinite `y_2(a)`, `K_1^{**}(a,2)` brackets; comparisons with earlier report and earlier report | certified rational brackets (`NUMERICAL` decimals) | Sections 2; `checks.py` S0/S1; exact signs at decimal endpoints, 556 PASS/0 FAIL |
| earlier report draft "dropped `(1-a)`" erratum to earlier report Theorem 3(5) | `REFUTED CLAIM` / no erratum | Section 3; line-lock earlier report lines 230-235 vs earlier report `checks.py` lines 659-661; exact algebra on grid `l=0..6`; earlier report has no REPORT and log stops in S2 |
| Finite-state Markov-kernel testbeds M1, M1[Bc=A], M2: exact Gram invariants, strict non-scalar cross-leakage, high-leakage separator | `PROVED` finite testbed identities / `COUNTEREXAMPLE` finite non-Wilson separator | Section 4; `checks.py` S3; exact rational matrices, eigenvectors and PD/eigen brackets |
| Actual 4D SU(2) Wilson `(M1)` `beta_0<=1+K_0/n`, `(M2)` `kappa<=K_1/n^2`, `(M3)` `alpha<=1+a` uniform, `(M4)` intermediate-law uniformity, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, mass gap | `OPEN` | Unchanged; no result here supplies any actual-Wilson estimate. Our finite kernels fail level-uniform `(M1)/(M3)` or are finite non-Wilson models; they must not be promoted to Wilson evidence. |

**Explicit toy-to-Wilson flags.** (i) `Z_8` Markov-kernel testbeds: finite non-Wilson models - they verify algebraic strictness/separators, never actual-Wilson bounds. (ii) The `K_1=1/16` calibration and all Cor. 102 consumer constants remain conditional on the still-open Wilson `(M1)-(M4)+(H1)`; this report produces no new actual-Wilson instantiation. (iii) The earlier report draft's unsubmitted erratum is refuted; no accepted result is changed by it.

---

## 6. Reproducibility, files, credit

- `CLAIM.md` - pre-computation claim (ledger item C07-L3 primary, C07-L7 secondary; method distinct from earlier report E2 Sturm optimizer certificates, earlier report P4 DAG, earlier report X1 audit).
- `checks.py` - pure Python 3 standard library only, deterministic, no network; exact `Fraction` arithmetic, exact Sylvester PD certificates, rational Rayleigh/eigen brackets, exact line-lock reads of seed reports. Run `python3 checks.py > checks.log`; expected `SUMMARY PASS=556 FAIL=0`.
- `checks.log` - captured run, 556 PASS / 0 FAIL; contains full 14-decimal bracket matrices, certified tables, and all PASS lines.
- `REPORT.md` - this report.
- Credit: earlier report/191/195 (SDPI block setup, sharp `delta^2<=alpha beta kappa`, scalar extremizer, Cor. 102 consumer scope); earlier report (Theorem 3(5) strict-dominance proof and infinite-horizon `q_2` setup, audited/confirmed); earlier report (infinite fixed-margin `y_p(a)` factorization and finite Gaussian/Q8 testbed convention; independent re-certification here); earlier report (finite-horizon `p=2` optimizer Theorem 1, `a=0` table and `k=1` general-`a` closed form); earlier report (stalled prior E3 draft; its unfinished erratum claim refuted, no accepted result relied upon). All code and derivations in this work are original pure-stdlib work; no external unlicensed material copied.
- Labels: `PROVED` - Theorem A, closed forms, monotonicity/scaling/convergence, strict dominance over `K_1^*`, exact finite testbed eigen/invariant identities; `NUMERICAL` - displayed decimals of certified rational brackets; `REFUTED CLAIM` - earlier report "dropped `(1-a)`" erratum; `COUNTEREXAMPLE` (finite non-Wilson scope) - M2 separator and non-scalar strict gaps; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, A', mass gap/continuum.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
