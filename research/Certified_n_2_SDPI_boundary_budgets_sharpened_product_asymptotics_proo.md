# Sharpened product asymptotics, certified boundary budgets, a strict-dominance proof erratum, and finite-group testbeds for the n^{-2} SDPI branch

## Integrator card

| Field | Content |
|---|---|
| **Claims and labels** | `PROVED` (exact algebra + rational interval certificates): independent clean-room certification of the rational attainer blocks and `C_B^{env}`/`C_B^{**}` identities; 14-point certified `p=2` boundary-threshold table `K_1^{**}(a,2)` (width `5e-12`), strict monotonicity in `a`, `n_0^2` scaling, and strict dominance over the leading surrogate; new target-budget brackets `K_1^{tau}` for `tau=1/5,1/8,1/16`; exact second-, third-, and fourth-order asymptotic coefficients for both `log Gamma_crit(c)` and fixed-margin `log Gamma(m)` with certified residual bounds; repaired strict-dominance proof for the prior-wave optimizer theorem (`ERRATUM` for one intermediate displayed inequality, conclusion survives); exact invariants of two `Z/4` finite-group convolution testbeds. `NUMERICAL`: all printed decimals are printouts of certified rational brackets. `COUNTEREXAMPLE`/separator: `Z/4` testbed with `alpha=100/39>1`, `kappa=361/400>9/10`, and product-Haar obstruction to `c>=1` in `alpha<=1-c/n`. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity packages. |
| **Scope** | Exact finite-dimensional Hilbert-block algebra, exact rational/interval evaluation of explicit dyadic series and products, and finite `Z/4` convolution testbeds only. Nothing here is an actual 4D SU(2) Wilson estimate, mass-gap theorem, continuum-existence theorem, or Clay claim; no toy-to-Wilson inference is made. |
| **Key constants** | Exact envelope `C_B^{env}(n,delta)=(1+K_0/n)(1+(u/delta)K_1/(n^2-K_1))`; boundary threshold `K_1^{**}(a,n_0)=(1-a)n_0^2 y_2(a)/(1+a)` with `y_2(a)` the unique root of `y sum_l 1/(4^l+y)=(1-a)/2`; `K_1^{**}(0,2) in (2.08344886399,2.08344886399)` (width `5e-12`); budget brackets `K_1^{1/5} in (1.334054,1.334059)`, `K_1^{1/8} in (1.943328,1.943333)`, `K_1^{1/16} in (2.694618,2.694622)`; critical product with `A=uK_1/c`: `log Gamma_crit(c)=2(K_0+A)/n_0 - 2(K_0^2+A^2)/(3n_0^2) + 8/(7n_0^3)(K_0^3/3+A^3/3+A K_1) - 4/(15n_0^4)(K_0^4+A^4+4A^2K_1)+O(n_0^{-5})`; fixed-margin product with `s=(1+a)/m`, `r=s+1`: `log Gamma(m)=2K_0/n_0 + [(4/3)rK_1-(2/3)K_0^2]/n_0^2 + 8K_0^3/(21n_0^3) + [-4K_0^4/15+(8/15)(1-s^2)K_1^2]/n_0^4 + O(n_0^{-5})`; `Z/4` testbeds: `(alpha,beta_0,kappa,beta,delta^2)=(1/2,1/2,1/4,1/2,1/36)` and `(100/39,1/2,361/400,100/39,9025/1521)`. |
| **Files** | `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic, reads no files; exact `Fraction` arithmetic), `checks.log` (captured run: **247 PASS / 0 FAIL**), `REPORT.md`. |
| **One-line public summary** | Exact certified `n^{-2}` boundary thresholds, target-budget constants, sharp second-order product asymptotics, a repaired strict-dominance proof, and exact finite-group `Z/4` testbeds separating algebra from actual Wilson inputs. |
| **Opening exploited** | Prior-wave sharp SDPI Gram chain and certified threshold reports: the exact `n^{-2}` margin envelope, the exact-product optimizer boundary criterion `q_2(1-a)<=1`, the certified `p=2` threshold and benchmark constants, the critical-margin `c/n` phase transition, and the `n^{-2}` scalar attainer/vanishing-margin families. The prior report left `log Gamma_crit(c)=2(K_0+A)/n_0+O(n_0^{-2})` at first order, contained a dropped factor in the displayed proof of strict dominance `K_1^{**}>K_1^*`, and did not supply a cyclic finite-group convolution testbed. |
| **Ledger item moved** | `n^{-2}` branch, fixed margin `(M3)`, and boundary thresholds with exact constants (primary: new certified constants, second-order theorem, and proof erratum); finite-n/Gram/Gaussian/character testbeds and separators (secondary: exact `Z/4` finite-group testbeds with strict Schur/leakage and separator checks). Actual-Wilson `(M1)-(M4)+(H1)` remain `OPEN`. |

---

## 1. Setup and inherited exact facts

Let `T=[[A,C],[C^*,D]]>0` be a positive block operator on `H_c⊕H_v`, `S=A-CD^{-1}C^*>0`, `D_A=D-C^*A^{-1}C>0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, and
\[
\alpha=\|D_A^{-1}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
\]
\[
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2.
\]
The sharp Gram frontier is `C_B >= beta + delta^2/(u-alpha)` for `u>alpha`; for scalar blocks `beta=beta_0/(1-kappa)` and `delta^2=alpha beta kappa` exactly. Under
\[
\alpha\le u-\delta,\quad \beta_0\le1+\frac{K_0}{n},\quad
\kappa\le\frac{K_1}{n^2},\quad n^2>K_1,
\]
the exact least scalar-invariant closure is
\[
C_B^{\rm env}(n,\delta)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u}{\delta}\frac{K_1}{n^2-K_1}\Bigr).
\tag{1.1}
\]
It is attained with equality by the explicit rational block (`N=n^2`, `t=u-delta`)
\[
A=tK_1(N-K_1),\qquad C=K_1,\qquad D=\frac{N}{t(N-K_1)},\qquad
B_c=\Bigl(1+\frac{K_0}{n}\Bigr)A.
\tag{1.2}
\]
For fixed margin `delta=m`, `u=(1+a)+m`, (1.1) is the `n^{-2}` closure `C_B^{**}(n)`. Along the dyadic tower `n_l=n_0 2^l`, the exact product and Cor. 102 objective are
\[
\Gamma(m)=\prod_{l\ge0}\Bigl(1+\frac{K_0}{n_l}\Bigr)\frac{1+s x_l}{1-x_l},
\quad s=\frac{1+a}{m},\quad x_l=\frac{K_1}{n_l^2},
\quad \Phi(m)=\frac{\min(1/2,1/(1+a+m))}{\Gamma(m)}.
\tag{1.3}
\]
The exact optimizer is characterized by `q_2(m)=(1+a+m)T(m)/m` with `T(m)=sum_l s x_l/(1+s x_l)`; `Phi` increases then decreases with `m`, and boundary `m=1-a` (`u^*=2`) is optimal iff `q_2(1-a)<=1`, equivalently
\[
\sum_{l\ge0}\frac{(1+a)K_1}{(1-a)n_0^2 4^l+(1+a)K_1}\le\frac{1-a}{2}.
\tag{1.4}
\]
For `0<=a<1`, equality in (1.4) defines the unique exact boundary threshold `K_1^{**}(a,n_0)`; the leading-exponent surrogate is `K_1^*(a,n_0)=3n_0^2(1-a)^2/[8(1+a)]`.

---

## 2. Independent certified boundary-threshold table

All brackets below are exact `Fraction` endpoints certified by sign evaluation of the monotone series (1.4) with explicit geometric tail bounds; printed decimals are truncated printouts. The threshold was located by an exploratory float bisection and only the final rational endpoints were certified by exact arithmetic (`sign_boundary(lo)='neg'`, `sign_boundary(hi)='pos'`). The prior-wave value `K_1^{**}(0,2)=2.08344886...` and the grid values at `a=0.1,0.25,0.5,0.75,0.9,0.99` are independently confirmed at all quoted digits.

| `a` | certified bracket for `K_1^{**}(a,2)` (width `<=5e-12`) | certified ratio bracket `K_1^{**}/K_1^*` |
|---:|---|---|
| `0` | `(2.08344886399, 2.08344886399)` | `(1.38896591, 1.38896591)` |
| `1/20` | `(1.75918868374, 1.75918868374)` | `(1.36446768, 1.36446768)` |
| `1/10` | `(1.48074587463, 1.48074587464)` | `(1.34059297, 1.34059297)` |
| `1/5` | `(1.03571736812, 1.03571736813)` | `(1.29464671, 1.29464671)` |
| `1/4` | `(0.858966150818, 0.858966150823)` | `(1.27254245, 1.27254245)` |
| `2/5` | `(0.466528034674, 0.466528034679)` | `(1.20951713, 1.20951713)` |
| `1/2` | `(0.292522684424, 0.292522684429)` | `(1.17009074, 1.17009074)` |
| `3/5` | `(0.169890665807, 0.169890665812)` | `(1.13260444, 1.13260444)` |
| `3/4` | `(0.057845357656, 0.057845357661)` | `(1.07978001, 1.07978001)` |
| `4/5` | `(0.035434313633, 0.035434313638)` | `(1.06302941, 1.06302941)` |
| `9/10` | `(0.008137442847, 0.008137442852)` | `(1.03074276, 1.03074276)` |
| `19/20` | `(0.001952276736, 0.001952276741)` | `(1.0151839, 1.01518391)` |
| `99/100` | `(7.5603563e-05, 7.5603568e-05)` | `(1.00300727, 1.00300734)` |
| `999/1000` | `(7.50598e-07, 7.50603e-07)` | `(1.00029693, 1.0003036)` |

Certified additional properties (`checks.py` S2):

- **Strict monotonicity in `a`:** for every consecutive pair in the table, `hi(a_{i+1}) < lo(a_i)`, so `K_1^{**}(a,2)` is strictly decreasing on the grid (and the sign criterion `sign_boundary(K_1^*)='neg'` proves strict dominance `K_1^{**}>K_1^*` at every row).
- **Exact `n_0^2` scaling:** `4 * bracket(a=0,n_0=2)` is certified as a bracket for `n_0=4`; `4*lo > 8.3337`, `4*hi < 8.3339`. For `a=1/2`, `(9/4)*bracket(n_0=2)` is certified as a bracket for `n_0=3`.
- **Seed coarse brackets:** `a=0` bracket lies in `(2.0834,2.0835)`, `a=1/4` in `(0.8589,0.8590)`, `a=1/2` in `(0.2925,0.2926)`.

---

## 3. Certified target-budget thresholds and benchmarks

`Phi_max(K_1):=sup_{m>0}Phi(m;K_1)` is continuous and strictly decreasing in `K_1`; for each target `tau` there is a unique `K_1^{tau}` with `Phi_max(K_1)>=tau` iff `K_1<=K_1^{tau}`. New exact rational brackets (`checks.py` S3):

| target `tau` | regime | certified bracket for `K_1^{tau}` (n0=2,a=0,K0=0) | certificate |
|---:|---|---|---|
| `1/5 = 0.2` | boundary `m*=1` | `(1.334054, 1.334059)` | exact log-domain sign of `Phi(1;K1)-1/5` at endpoints |
| `1/8 = 0.125` | boundary `m*=1` | `(1.943328, 1.943333)` | exact log-domain sign of `Phi(1;K1)-1/8` at endpoints |
| `1/16 = 0.0625` | interior `m*=1.16760...` | `(2.694618, 2.694622)` | lower bound at rational `m` near root; global upper bound via unimodality and certified root bracket `(1.167605,1.167606)` giving `log Phi_max < -2.772590876 < -log 16 = -2.772588722` |

The boundary certificates use exact `log(1+t)` interval arithmetic on `log Gamma(1)` and `log(1/(2tau))`; the interior upper bound uses that `Gamma(m)` is strictly decreasing in `m` and that the unique root of `q_2(m)=1` lies in the certified rational bracket, so `Phi(m) <= 1/[(1+m_a)Gamma(m_b)]` everywhere. This is a rigorous global upper bound, not merely an evaluation at a grid point.

Benchmarks independently confirmed in the same exact arithmetic:

- `K_1=1` (boundary): `log Gamma in (0.677658015,0.677658025)` (rounds to `0.67765802`), `Phi in (0.2538,0.2540)`.
- `K_1=5/2` (interior): `m*` lies in the rounding cell `[1.1156415,1.1156425]` (`sign_F` certified at both endpoints); at rational `m=1.115642`, `Phi` rounds to `0.0761577`.

No inherited constant was changed by these checks; they provide an independent exact recomputation of the `p=2` boundary and budget calibrations.

---

## 4. Proof erratum: dropped factor in the prior strict-dominance proof

In the prior-wave optimizer report, the proof of strict dominance `K_1^{**}(a,n_0)>K_1^*(a,n_0)` displays at `K_1=K_1^*` the `l`-th term
\[
\frac{u_0K_1^*}{(1-a)n_0^2 4^l+u_0K_1^*}
=\frac{3(1-a)}{8\cdot4^l+3(1-a)}
<\frac{3}{8\cdot4^l},
\]
then writes `sum_l ... < (3/8) sum_l 4^{-l} = 1/2`, and finally says "multiplying by `(1-a)` gives a left side strictly below `(1-a)/2`". The step `< 3/(8·4^l)` drops the factor `(1-a)` from the numerator; from it one can only conclude the sum is `<1/2`, not `<(1-a)/2`.

**Exact witness (`a=1/2`, so `(1-a)/2=1/4`).** The displayed upper bound is `3/(8·4^l)`, whose sum is `1/2 > 1/4`. Numerically `l=0`: `3/8 > 3/16 = (1-a)·3/8`. Thus the displayed chain is invalid as written.

**Repaired proof (`PROVED`).** Retain `(1-a)` in the numerator:
\[
\frac{u_0K_1^*}{(1-a)n_0^2 4^l+u_0K_1^*}
=\frac{3(1-a)}{8\cdot4^l+3(1-a)}
<\frac{3(1-a)}{8\cdot4^l}
\quad(0\le a<1).
\]
Summing the geometric series gives
\[
\sum_{l\ge0}\frac{3(1-a)}{8\cdot4^l}
=(1-a)\frac{3}{8}\cdot\frac{1}{1-1/4}
=\frac{1-a}{2}.
\]
Every finite prefix is strictly below `(1-a)/2`, and the tail is a positive geometric remainder; hence the left side of (1.4) is `< (1-a)/2` at `K_1=K_1^*`. Because the left side of (1.4) is continuous and strictly increasing in `K_1`, the exact threshold satisfies `K_1^{**}>K_1^*`. `checks.py` S4 certifies the term identity and repaired bound at `a=1/2,l=0..3`, verifies prefix/tail sums, and certifies `q_2(K_1^*)<1` by exact rational interval arithmetic at all 14 grid values of `a`.

**Verdict:** the conclusion `K_1^{**}(a,n_0)>K_1^*(a,n_0)` of the prior report is correct and remains `PROVED`; only the displayed intermediate inequality chain needs this one-factor correction. All constants and downstream consumer bounds are unaffected.

---

## 5. Sharp second-order product asymptotics (new)

The prior critical-margin report gave only `log Gamma_crit(c)=2(K_0+A)/n_0+O(n_0^{-2})`. We sharpen this to four exact terms plus `O(n_0^{-5})`.

**Theorem (`PROVED`, formal power series with convergent geometric sums).** Fix `K_0,K_1>=0`, `u,c>0`, `n_0^2>K_1`, put `A=uK_1/c`. Then as `n_0` increases along the dyadic tower `n_l=n_0 2^l`:
\[
\boxed{\begin{aligned}
\log\Gamma_{\rm crit}(c)
&=\frac{2(K_0+A)}{n_0}
-\frac{2(K_0^2+A^2)}{3n_0^2}\\
&\quad+\frac{8}{7n_0^3}\Bigl(\frac{K_0^3}{3}+\frac{A^3}{3}+AK_1\Bigr)
-\frac{4}{15n_0^4}\Bigl(K_0^4+A^4+4A^2K_1\Bigr)
+O(n_0^{-5}).
\end{aligned}}
\tag{5.1}
\]
For the fixed-margin product (1.3), with `s=(1+a)/m`, `r=s+1=u/m`:
\[
\boxed{\begin{aligned}
\log\Gamma(m)
&=\frac{2K_0}{n_0}
+\frac{\frac43 rK_1-\frac23K_0^2}{n_0^2}
+\frac{8K_0^3}{21n_0^3}\\
&\quad+\frac{-\frac4{15}K_0^4+\frac8{15}(1-s^2)K_1^2}{n_0^4}
+O(n_0^{-5}).
\end{aligned}}
\tag{5.2}
\]

*Derivation.* Write `x=1/n_l`. For (5.1),
\[
\log\Gamma_{\rm crit}=\sum_{l\ge0}\Bigl[\log(1+K_0x)+\log\Bigl(1+\frac{Ax}{1-K_1x^2}\Bigr)\Bigr].
\]
Using `log(1+t)=t-t^2/2+t^3/3-t^4/4+O(t^5)` and `Ax/(1-K_1x^2)=Ax+AK_1x^3+O(x^5)`:
\[
\log(1+K_0x)=K_0x-\frac{K_0^2}{2}x^2+\frac{K_0^3}{3}x^3-\frac{K_0^4}{4}x^4+O(x^5),
\]
\[
\log\Bigl(1+\frac{Ax}{1-K_1x^2}\Bigr)
=Ax-\frac{A^2}{2}x^2+\Bigl(AK_1+\frac{A^3}{3}\Bigr)x^3
-\Bigl(A^2K_1+\frac{A^4}{4}\Bigr)x^4+O(x^5).
\]
Summing over `l` with `sum_l x^k=(1/n_0^k)/(1-2^{-k})` gives `sum x=2/n_0`, `sum x^2=4/(3n_0^2)`, `sum x^3=8/(7n_0^3)`, `sum x^4=16/(15n_0^4)`, yielding (5.1). Equation (5.2) follows similarly: `log P(K_0/n_0)` contributes the `K_0` terms, and
\[
\sum_{l\ge0}\bigl[\log(1+s x_l^2)-\log(1-x_l^2)\bigr]
=(s+1)\sum_l x_l^2+\frac{1-s^2}{2}\sum_l x_l^4+O(n_0^{-6})
=\frac{4rK_1}{3n_0^2}+\frac{8(1-s^2)K_1^2}{15n_0^4}+O(n_0^{-6}),
\]
where `x_l=K_1/n_l^2` and `sum_l (K_1/n_l^2)^k = (K_1/n_0^2)^k/(1-2^{-2k})`. ∎

**Important structural point.** In (5.1) the second-order coefficient is `-2(K_0^2+A^2)/(3n_0^2)`, **not** `-2(K_0+A)^2/(3n_0^2)`: the `log P(K_0/n_0)` and `A/(n_l(1-K_1/n_l^2))` factors are separate products, so there is no `K_0A` cross term at order `n_0^{-2}`. `checks.py` S5 explicitly checks that the naive cross-term expression differs from the certified log product. For fixed margin, the `n^{-2}` leakage enters the product only at order `n_0^{-2}` through the exact coefficient `(4/3)rK_1 = (4/3)(u/m)K_1`; the first-order `1/n_0` coefficient is `2K_0/n_0` independent of `m`, explaining why the optimizer is driven entirely by the second-order balance with `min(1/2,1/u)`.

**Certified residual verification (`checks.py` S5).** Exact rational interval enclosures of the infinite products at `n_0=4,8,16,32` verify:
- for three critical rows (`(K_0,K_1,u,c)=(1,1,2,1),(0,1,1,1),(1/2,2,3/2,3/4)`) the four-term predictor (5.1) has residual within `±400/n_0^5`, and the three-term predictor within `±200/n_0^4`;
- for three fixed-margin rows (`(K_0,K_1,a,m)=(0,1,0,1),(1,1,0,1),(0,2,1/2,1/2)`) the four-term predictor (5.2) has residual within `±20/n_0^5`, and the three-term predictor within `±20/n_0^4`.

Example printouts: at `n_0=16`, critical row `(1,1,2,1)` residual vs (5.1) is `[1.458e-05,1.458e-05]`; fixed-margin row `(0,1,0,1)` residual is `[4.037e-08,4.037e-08]`, matching the predicted `O(n_0^{-5})` remainder. These are sharpened asymptotic constants, not new numerical field-theory inputs.

---

## 6. Exact `Z/4` finite-group convolution testbeds

Take the cyclic group `G=Z/4`, a symmetric nonnegative kernel `mu(0)=a`, `mu(2)=c`, `mu(1)=mu(3)=b`, and the regular-representation convolution operator `T=sum_g mu(g)L_g` (`4x4` circulant, rational). Split coarse coordinates `H_c=span{e_0,e_2}` (the index-2 subgroup) and vertical `H_v=span{e_1,e_3}`, with `B_c=I_2`. Then exactly
\[
A=D=\begin{pmatrix}a&c\\c&a\end{pmatrix},\qquad
C=\begin{pmatrix}b&b\\b&b\end{pmatrix}.
\]
`T>0` iff Fourier eigenvalues `a+c+2b`, `a+c-2b`, `a-c` are positive. `checks.py` S6 computes exact rational interval invariants (`block2_invariants` uses exact rational characteristic polynomials and rational square-root brackets) for two laws:

| testbed | `(a,b,c)` | `alpha` | `beta_0` | `kappa` | `beta` | `delta^2` | certified facts |
|---|---|---:|---:|---:|---:|---:|---|
| `Z4-A` | `(3,1,1)` | `1/2` | `1/2` | `1/4` | `1/2` | `1/36` | `beta<=beta0/(1-kappa)`; strict leakage `1/36 < 1/16 = alpha*beta*kappa`; `4*kappa=1<2.0834` at `n=2` |
| `Z4-B` | `(3,19/10,1)` | `100/39` | `1/2` | `361/400` | `100/39` | `9025/1521` | `beta<=beta0/(1-kappa)` strict (`beta(1-kappa)=1/4<1/2=beta0`); leakage `delta^2=alpha*beta*kappa=9025/1521` saturates; `alpha>1` and `kappa>9/10` |

**Scope verdict (testbed only).**

1. `Z4-A` is an exact non-scalar finite-group convolution block with rational entries satisfying the cross-leakage and Schur inequalities, and strict cross-leakage `delta^2<alpha*beta*kappa` (unlike scalar blocks, which saturate both). It shows the abstract scalar-invariant closure is not saturated by every finite-group convolution, but it is a 4-dimensional toy law, not a Wilson measure.
2. `Z4-B` is a sharp finite separator: it has `alpha=100/39>1` (so it fails any fixed-margin hypothesis `alpha<=1+a` with `a=0`), `kappa=361/400>9/10` (far above any small `K_1/n^2` budget), while still satisfying the exact block inequalities. In particular, `beta` is strictly below `beta_0/(1-kappa)`, showing the Schur inequality can be strict while cross-leakage saturates.
3. No inference from these `Z/4` testbeds to actual 4D SU(2) Wilson is valid; they only verify the algebra and provide exact scope separators.

---

## 7. Scope audit: toy-to-Wilson flags

| Item | Verdict | Reason |
|---|---|---|
| `C_B^{env}`, attainer block, `q_2` boundary criterion, `K_1^{**}` table, budget thresholds | `PROVED` / `NUMERICAL` algebra and certified rational computations | Exact finite-dimensional Hilbert-block identities and exact series signs; no Wilson measure input. |
| Second-order expansions (5.1)-(5.2) | `PROVED` asymptotic algebra with certified residual checks | Formal convergent series of the exact dyadic products; improves inherited `O(n_0^{-2})` remainder; no Wilson estimate. |
| Prior strict-dominance proof | `ERRATUM` of one displayed inequality; conclusion `PROVED` by repaired chain | Exact witness at `a=1/2`; repaired identity certified on 14-point grid; constants unchanged. |
| `Z4-A` / `Z4-B` finite-group testbeds | `PROVED` finite-dimensional testbed facts; `COUNTEREXAMPLE`/separator only | `Z4-B` violates `(M3)` at `a=0` and has large `kappa`; neither is a 4D SU(2) Wilson measure. |
| `c>=1` in `alpha<=1-c/n` | `COUNTEREXAMPLE` to feasibility at product Haar `beta_W=0` | Product-Haar lower bound `alpha=n/(n+1)>1-1/n` checked exactly at `n=2,3,5,10,100`; therefore any feasible `c` must satisfy `c<1`. This is an obstruction to a sufficient hypothesis, not a Wilson proof. |
| Actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity, mass gap | `OPEN` | No all-f level-uniform `beta_0`, `kappa`, `alpha` bounds or intermediate-law uniformity are proved; the certified constants only quantify what such bounds would yield. |

**Explicit toy-to-Wilson warning.** None of the rational attainer blocks, the `Z/4` convolution testbeds, or the certified decimal tables is an actual SU(2) Wilson lattice measure or a proof of any continuum/mass-gap statement. Reading `K_1^{**}(0,2)=2.08344886...` or `Phi` values as Wilson estimates would be an overclaim: the actual Wilson hypotheses remain exactly the open leaves listed above.

---

## 8. Reproducibility and verification inventory

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact `fractions.Fraction` throughout; no float enters any inequality (floats only locate provisional brackets and print decimals). Run:

```sh
python3 checks.py > checks.log 2>&1
```

Sections: S1 (independent exact attainer/envelope/Gram checks; 8 rational rows plus 3 fixed-margin slices; rational weighted Gram realization); S2 (14-point certified threshold table, monotonicity, `n_0^2` scaling, seed brackets); S3 (budgets `1/5,1/8,1/16`, benchmark `K_1=1` and `K_1=5/2`); S4 (erratum witness, repaired proof, grid dominance); S5 (critical/fixed product asymptotics residuals at `n_0=4,8,16,32`); S6 (`Z/4` exact testbeds); S7 (product-Haar/`c>=1` scope checks and corruption tests).

Result: **247 PASS / 0 FAIL** (`SUMMARY PASS=247 FAIL=0`). All new proofs, computations, certificates, and code in this report are original and self-contained; internal mathematical inputs are the prior-wave sharp SDPI Gram results cited in the Integrator card, and no external unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
