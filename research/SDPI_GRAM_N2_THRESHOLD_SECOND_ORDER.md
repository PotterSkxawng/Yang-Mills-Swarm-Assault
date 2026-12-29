# Threshold polynomials, second-order constants, and fixed-margin monotonicity for the n^{-2} SDPI boundary branch

## Summary

For the `n^{-2}` SDPI Gram leakage branch, the finite-horizon boundary threshold `kappa_k(a)` solves the scalar equation `sum_{j=0}^{k-1} s kappa/(4^j+s kappa) = (1-a)/2`, where `s=(1+a)/(1-a)` and `a>=0` is the fixed-margin parameter. Three exact results are proved, together with reproducible rational-arithmetic certificates.

1. **Real-root interlacing of the threshold polynomial.** For every `k>=1` and every `T in (0,1)`, the numerator polynomial `Q_k(z;T)=N_k(z)-T D_k(z)` of the threshold equation has degree `k` and exactly `k` simple real roots: one positive and one in each pole interval `(-4^j,-4^{j-1})`, `j=1,...,k-1`. They strictly interlace the poles `-4^{k-1}<...<-1`. At `a=0` (`T=1/2`), the associated primitive integer polynomial `P_k=2Q_k(.;1/2)` has leading coefficient `2k-1`, constant term `-4^{k(k-1)/2}`, and is irreducible over `Q` for `k=2,...,10` (mod-`p` Rabin certificates), so the threshold has algebraic degree exactly `k` there. Explicitly `P_1=z-1`, `P_2=3z^2+5z-4`, `P_3=5z^3+63z^2+84z-64`, `P_4=7z^4+425z^3+4284z^2+5440z-4096`.

2. **Exact second-order and all-order asymptotics.** With `q=4^{-k}`, for every fixed margin `a in [0,1)` there are explicit constants `A_r(a)` such that
   `kappa_k(a)-kappa_inf(a) = sum_{r=1}^{M} A_r(a) 4^{-r k} + O(4^{-(M+1)k})` for every `M>=1`.
   The first three coefficients are
   `A_1=C_2(a)=(4/3)s kappa_inf/S_1`,
   `A_2=[(4/3)s A_1-(16/15)s^2 kappa_inf^2-(S_2/2)A_1^2]/S_1`,
   `A_3=[(4/3)s A_2+2(-16/15)s^2 kappa_inf A_1+(64/63)s^3 kappa_inf^3-S_2 A_1 A_2-(S_3/6)A_1^3]/S_1`,
   where `S_m=S_inf^{(m)}(kappa_inf)` and `S_inf(eta)=sum_{l>=0} s eta/(4^l+s eta)`. Moreover `A_1>0` and **`A_2(a)>0` for every `a in [0,1)`**; thus the leading constant `C_2(a)` is a strict lower ceiling asymptotically and the exact correction to the leading-order law is positive:
   `kappa_k(a)-kappa_inf(a) = C_2(a)4^{-k}+C_3(a)16^{-k}+C_4(a)64^{-k}+O(256^{-k})`, with `C_2,C_3>0`. Exact rational brackets verify `kappa_k(0)-kappa_inf(0) > C_2(0)4^{-k}+C_3(0)16^{-k}` for all `k=1..12`.

3. **Strict fixed-margin monotonicity, exact derivative, and endpoint laws.** Both `kappa_k(a)` (finite `k` or `k=infinity`) and `kappa_inf(a)` are strictly decreasing in `a`, with
   `kappa_k'(a) = -[1/2 + s'(a) kappa_k(a) S_1^{(k)}(a)/s(a)] / S_1^{(k)}(a) < 0`, `s'(a)=2/(1-a)^2`.
   As `a->1^-` (`e=1-a`),
   `kappa_inf(a) = 3/16 e^2 + 3/20 e^3 + 993/11200 e^4 + 447/9520 e^5 + O(e^6)`,
   `kappa_k(a)/(1-a)^2 -> (3/16)/(1-4^{-k})` for each finite `k>=1`, and the exact excess over the leading surrogate `3(1-a)^2/(8(1+a))` is `9/160 e^3 + 117/2800 e^4 + O(e^5)`.

At `a=0` (`n_0=2` scale: `K_1^{(k),2}=4 kappa_k(0)`): `kappa_inf(0)=0.520862215998...`, `C_2(0)=0.981971634...`, `C_3(0)=1.893907941...`, `C_4(0)=3.710059440...`. These constants match and sharpen the previously certified leading-order threshold table; every printed decimal is the midpoint of an exact rational bracket.

**Scope.** These are exact scalar-invariant finite-horizon algebra and real-analysis results with certified rational arithmetic. They do not prove or refute any actual 4D SU(2) Wilson estimate: the measure-side inputs `(M1)-(M4)`, all-tori `(H1)`, and the diagonal-limit/regularity package remain open for actual Wilson. No finite-model, scalar-block, or conditional statement is presented as an actual-Wilson theorem.

## Proofs

### 1. Threshold polynomial and interlacing

Let `f_k(z)=sum_{j=0}^{k-1} z/(4^j+z)`, `D_k(z)=prod_{j=0}^{k-1}(z+4^j)`, `N_k(z)=sum_{j=0}^{k-1} z D_k(z)/(z+4^j)`, and `Q_k(z;T)=N_k(z)-T D_k(z)=D_k(z)(f_k(z)-T)`. Since `T in (0,1)` and `k>=1`, the leading coefficient of `Q_k` is `k-T>0` and its constant term is `-T 4^{k(k-1)/2}`. Off the poles `-4^j`, `f_k'(z)=sum 4^j/(4^j+z)^2>0`. At `z->-4^j+`, the `j`-th term of `f_k` tends to `-infinity`; at `z->-4^{j-1}-`, the `(j-1)`-th term tends to `+infinity`. Hence on each bounded interval `(-4^j,-4^{j-1})`, `j=1,...,k-1`, the continuous strictly increasing function `f_k` crosses `T` exactly once. On `(-1,infinity)`, `f_k` increases strictly from `-infinity` to `k>T`, crossing once; since `f_k(0)=0<T`, this root is positive, and for `T<=1/2`, `f_k(1)=sum 1/(4^j+1)>=1/2>=T` with equality only at `k=1,T=1/2`, so the positive root lies in `(0,1]` and equals `1` only for `k=1,T=1/2`. On `(-infinity,-4^{k-1})`, `f_k` increases from `k>T` to `+infinity`, so there is no root. At each root, `Q_k'=D_k f_k'!=0`, so all roots are simple. This gives exactly `k-1+1=k` real roots, exhausting the degree-`k` polynomial; they strictly interlace the poles as claimed. The recurrence `Q_k=(z+4^{k-1})Q_{k-1}+zD_{k-1}` and explicit polynomials follow by expansion. At `T=1/2`, `P_k=2N_k-D_k` is primitive integral (leading coefficient `2k-1` odd, constant term a power of `2`), and mod-`p` irreducibility for `k=2..10` is certified by Rabin tests at primes `5,7,13,11,13,43,23,19,29`; Gauss's lemma yields irreducibility over `Q`. The `k=2` root is `(sqrt(73)-5)/6` because `P_2=3z^2+5z-4`.

### 2. Exact asymptotic expansion

For `R_k(eta)=S_inf(eta)-S_k(eta)=sum_{l>=k} s eta/(4^l+s eta)`, writing `q=4^{-k}`, `l=k+j` and `t=s eta q` gives `R_k(eta)=sum_{j>=0} t/(4^j+t)=sum_{m>=1} c_m s^m eta^m q^m` with `c_m=(-1)^{m+1}/(1-4^{-m})`, absolutely convergent for small `q`. The threshold equation `S_k(eta)=T=S_inf(kappa)` is equivalent to `S_inf(kappa+delta)-S_inf(kappa)=sum_{m>=1} c_m s^m(kappa+delta)^m q^m` with `delta=eta-kappa`. The left minus right is real analytic near `(q,delta)=(0,0)` and has nonzero `delta`-derivative `S_1>0` there, so the analytic implicit function theorem gives a unique analytic `delta(q)=sum_{r>=1} A_r q^r`. Comparing powers of `q` gives `A_1,A_2,A_3` displayed above and the general recursion.

For `A_2>0`, since `S_2<0`, it suffices that `(4/3)s A_1>(16/15)s^2 kappa^2`. Using `A_1=(4/3)s kappa/S_1`, the ratio of the left side to the right side is `(5/3)/(S_1 kappa)`. With `z=s kappa` and `a_l=4^l`,
`S_1 kappa=sum_l z a_l/(a_l+z)^2 <= sum_l z/a_l = (4/3)z`.
Since `z/(1+z)<=S_inf(kappa)=(1-a)/2<1/2`, one has `z<1`, hence `S_1 kappa<4/3<5/3` and the ratio exceeds `5/4>1`; therefore `A_2>0`.

### 3. Fixed-margin monotonicity and endpoints

Let `Phi_k(a,eta)=sum_{j<k} s(a) eta/(4^j+s(a) eta)-(1-a)/2` (`k=infinity` allowed). Termwise differentiation gives `partial_a Phi_k=s'(a) sum_{j<k} eta 4^j/(4^j+s eta)^2+1/2` and `partial_eta Phi_k=S_1^{(k)}>0`; the implicit identity `Phi_k(a,kappa_k(a))=0` yields `kappa_k'=-partial_a Phi_k/S_1^{(k)}<0`. For the endpoint, put `z=s eta`; then the threshold equation becomes `f_k(z)=e/2` with `e=1-a`, and `eta=z e/(2-e)`. As `e->0+`, `f_k(z)=C_k z+O(z^2)` with `C_k=(4/3)(1-4^{-k})` for finite `k` and `C_infinity=4/3`, giving `z=(3/8)e/(1-4^{-k})+O(e^2)` and `kappa_k(a)/(1-a)^2 -> (3/16)/(1-4^{-k})`. For `k=infinity`, `F(z)=sum_{j>=0} z/(4^j+z)=sum_{m>=1}(-1)^{m+1}z^m/(1-4^{-m})`; solving `F(z)=e/2` by exact rational series inversion gives `z=3/8 e+9/80 e^2+153/5600 e^3+999/190400 e^4+O(e^5)`, and `eta=z e/(2-e)` yields the displayed `kappa_inf` expansion. Subtracting `3e^2/(8(2-e))=3/16e^2+3/32e^3+3/64e^4+O(e^5)` gives the exact excess `9/160e^3+117/2800e^4+O(e^5)`.

## Certified constants and finite-horizon table

Grid of infinite-horizon constants (decimal displays of exact rational brackets; `C_2` reproduces the previously certified leading values):

| `a` | `kappa_inf(a)` | `C_2(a)=A_1` | `C_3(a)=A_2` | `C_4(a)=A_3` |
|---:|---:|---:|---:|---:|
| `0` | `0.520862215998` | `0.981971634` | `1.893907941` | `3.710059440` |
| `1/4` | `0.214741537705` | `0.343561067` | `0.557895701` | `0.916287730` |
| `1/2` | `0.073130671107` | `0.099624520` | `0.136751404` | `0.188922221` |
| `3/4` | `0.014461339415` | `0.016841306` | `0.019655245` | `0.022985098` |
| `9/10` | `0.002034360712` | `0.002160985` | `0.002296338` | `0.002441045` |

Derivative values `kappa_inf'(a)` at `a=0,1/4,1/2,3/4,9/10` are `-1.748704803`, `-0.818088674`, `-0.365300241`, `-0.128496896`, `-0.042379639` (all certified strictly negative).

Finite-horizon table at `a=0` (`c_k=kappa_k(0)`; `K_1^{(k),2}=4 c_k` on the `n_0=2` scale; `q=4^{-k}`):

| `k` | `c_k` | `gap/q` | `(gap-C_2 q)/q^2` | cubic residual |
|---:|---:|---:|---:|---:|
| 1 | `1.000000000000` | `1.916551136009` | `3.7383180083` | `7.3776402693` |
| 2 | `0.590667290886` | `1.116881198215` | `2.1585530284` | `4.2343213998` |
| 3 | `0.536682507148` | `1.012498633635` | `1.9537279807` | `3.8284825409` |
| 4 | `0.524727164295` | `0.989426763962` | `1.9085132865` | `3.7389684485` |
| 5 | `0.521822982305` | `0.983824698451` | `1.8975380625` | `3.7172444232` |
| 6 | `0.521102068106` | `0.982434235049` | `1.8948141551` | `3.7118530636` |
| 7 | `0.520922157846` | `0.982087242727` | `1.8941344124` | `3.7105076825` |
| 8 | `0.520877200137` | `0.982000533543` | `1.8939645537` | `3.7101714906` |
| 9 | `0.520865961950` | `0.981978858677` | `1.8939220938` | `3.7100874523` |
| 10 | `0.520863152481` | `0.981973440112` | `1.8939114791` | `3.7100664433` |
| 11 | `0.520862450118` | `0.981972085480` | `1.8939088255` | `3.7100611910` |
| 12 | `0.520862274528` | `0.981971746823` | `1.8939081621` | `3.7100598780` |
| `inf` | `0.520862215998` | `0.981971633937` | `1.893907940955` | `3.710059440315` |

All inequalities and signs are certified in exact rational arithmetic with explicit geometric tail bounds; decimals are display only. The reproducible pure-standard-library checker certifies the polynomial identities and recurrence, root interlacing on the grids `k<=8` and `k<=5` over several margins, all mod-`p` irreducibility witnesses, the inherited finite-horizon threshold brackets, the exact `kappa_inf, C_2, C_3, C_4` brackets, the finite-`k` expansion through `k=12`, derivative and endpoint laws, and corruption tests rejecting a `2^{-k}` threshold law and a dropped second-order term.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
