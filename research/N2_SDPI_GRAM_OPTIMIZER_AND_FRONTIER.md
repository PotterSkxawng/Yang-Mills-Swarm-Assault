# Exact `n^{-2}` SDPI Gram optimizer, certified boundary thresholds, and the constrained `(K_0,K_1)` frontier

**Labels:** `PROVED` (exact Hilbert-block/Gram algebra and exact rational sign certificates), `NUMERICAL` (high-precision decimal values beyond certified brackets), `PROVED-CONDITIONAL` (conditional Cor. 102 consumer propagation), `OPEN` (actual 4D SU(2) Wilson estimates and all existence/mass-gap targets).

## Summary

For the finite-level SDPI Gram closure with leakage exponent `p>0` (`κ_l≤K_1/n_l^p`, coarse sides `n_l=2^l n_0`), this report proves the exact finite-`n` product optimizer, the exact boundary/interior criterion and boundary threshold equation, the `K_0` factorization, and the scaling law `K_1^{**}(a,n_0,p)=n_0^p k_p(a)`. Specializing to the `n^{-2}` branch, it gives exact rational-certified brackets for thresholds and benchmark rates that confirm and tighten earlier finite-product constants, supplies the constrained `(K_0,K_1)` rate frontier, and records the conditional Cor. 102 numbers. All statements are exact finite-dimensional/scalar-block algebra or conditional consumer arithmetic; actual 4D SU(2) Wilson inputs `(M1)-(M4)`, `(H1)`, and the repaired diagonal-limit/regularity package remain `OPEN`.

## 1. Exact-product optimizer theorem (`PROVED`)

Fix `p>0`, dyadic coarse sides `n_l=2^l n_0`, `K_0≥0`, `K_1>0`, `a≥0`, `u_0:=1+a`, `m>0`, `u:=u_0+m`, `s:=u_0/m`, `r:=u/m=1+s`, and `x_l:=K_1/n_l^p∈(0,1)` (assume `K_1<n_0^p`; otherwise restart at the first level with `n_l^p>K_1`). Under the one-level scalar Gram hypotheses
\[
\alpha_l\le u_0,\qquad \beta_{0,l}\le 1+\frac{K_0}{n_l},\qquad \kappa_l\le\frac{K_1}{n_l^p},
\]
the sharp closure is
\[
C_B^{*(p)}(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n^p-K_1}\Bigr)
=\Bigl(1+\frac{K_0}{n}\Bigr)\frac{1+s x}{1-x},\qquad x=\frac{K_1}{n^p}.
\tag{1}
\]
The exact dyadic product and Cor. 102 objective are
\[
\Gamma_p(m)=\prod_{l\ge0}C_B^{*(p)}(n_l)=G_0(K_0,n_0)\prod_{l\ge0}\frac{1+s x_l}{1-x_l},\qquad
G_0(K_0,n_0):=\prod_{l\ge0}\Bigl(1+\frac{K_0}{n_l}\Bigr),
\tag{2}
\]
\[
\Phi_p(m):=\frac{\min(1/2,1/(u_0+m))}{\Gamma_p(m)}.
\tag{3}
\]

**Theorem.**
1. *(K_0 factorization)* `Γ_p(m)=G_0(K_0,n_0)Γ_p^{(0)}(m)`; the optimizer `m^*` is independent of `K_0`, and `Φ_{p,\max}(K_0)=Φ_{p,\max}(0)/G_0(K_0,n_0)`.
2. *(Boundary/interior dichotomy)* For `a<1`, put `m_b:=1-a` and `c:=(1+a)/(1-a)`. The boundary `m^*=m_b` (`u^*=2`) is the unique global maximizer iff
   \[
   F_{p,a}(K_1):=\sum_{l\ge0}\frac{c x_l}{1+c x_l}\le\frac{1-a}{2}.
   \tag{4}
   \]
   Otherwise, and always when `a≥1`, the unique global maximizer is the unique root `m^*∈(m_b,∞)` (or `(0,∞)` if `a≥1`) of
   \[
   \sum_{l\ge0}\frac{s x_l}{1+s x_l}=\frac{1}{1+s},\qquad s=\frac{1+a}{m},\qquad x_l=\frac{K_1}{2^{pl}n_0^p}.
   \tag{5}
   \]
3. *(Exact boundary threshold)* For `0≤a<1`, `F_{p,a}(K_1)` is continuous and strictly increasing from `0` to `∞` on `(0,∞)`; hence there is a unique threshold `K_1^{**}(a,n_0,p)` solving `F_{p,a}(K_1)=(1-a)/2`, and
   \[
   K_1^{**}(a,n_0,p)=n_0^p\,k_p(a),\qquad K_1^{**}(a,2n_0,p)=2^p K_1^{**}(a,n_0,p).
   \tag{6}
   \]
4. *(Interior root)* `B(m):=Σ_l s x_l/(1+s x_l)-1/(1+s)` is continuous and strictly decreasing on `(0,∞)`, with `B(0+)=+∞` and `B(∞)=-1`; its unique root is the interior global maximizer.
5. *(Edge `K_1=0`)* `Γ_p=G_0` and `Φ_p=min(1/2,1/(u_0+m))/G_0`; for `a<1` the boundary `m=1-a` gives `1/(2G_0)`, while for `a≥1` the supremum is `1/(u_0G_0)` as `m↓0`.

**Proof sketch (complete).** For `u>2`, differentiating each exact factor gives
\[
\frac{d}{dm}\log\frac{1+s x_l}{1-x_l}=-\frac1m\frac{s x_l}{1+s x_l},
\qquad
\frac{d}{dm}\log\Phi_p(m)=\frac1m\Bigl(T_s(m)-\frac{m}{u_0+m}\Bigr),
\]
where `T_s(m)=Σ_l s x_l/(1+s x_l)` (summation justified by uniform convergence of `Σx_l` on compact `m`-intervals). Since `s=u_0/m` strictly decreases in `m`, each summand strictly decreases in `m`, while `m/(u_0+m)` strictly increases; hence `B(m)=T_s(m)-1/(1+s)` is strictly decreasing, continuous, with limits `+∞` at `0+` and `-1` at `∞`. For `a<1` and `m≤m_b=1-a`, `u≤2`, so `Φ_p=(2Γ_p)^{-1}` is strictly increasing because `d/dm log Γ_p=-(1/m)T_s<0`. Thus the global maximizer is `m_b` iff the right derivative at `m_b` is `≤0`, i.e. `F_{p,a}(K_1)≤(1-a)/2`, and the unique interior root otherwise. Scaling (6) is exact termwise because `x_l` depends on `n_0` only through `n_0^p`. ∎

*Specialization `p=2` (`n^{-2}` branch):* `C_B^{**}(n)=(1+K_0/n)(1+rK_1/(n^2-K_1))`, `x_l=K_1/(4^l n_0^2)`, and (4) becomes
\[
\sum_{l\ge0}\frac{\frac{1+a}{1-a}\,\frac{K_1}{4^l n_0^2}}{1+\frac{1+a}{1-a}\,\frac{K_1}{4^l n_0^2}}=\frac{1-a}{2}.
\tag{7}
\]
The leading-exponent surrogate threshold on this branch is `K_1^{*}=3n_0^2(1-a)^2/[8(1+a)]` (`3/2` at `a=0,n_0=2`), strictly below the exact finite-`n` threshold.

## 2. Certified `n^{-2}` boundary thresholds

All brackets below are exact rational sign certificates of (7) using rigorous geometric tail bounds; longer decimals are `NUMERICAL` values for orientation.

| `a` | `n_0` | certified rational bracket for `K_1^{**}` | decimal value |
|---:|---:|---|---:|
| `0` | `2` | `2.0834 < K_1^{**} < 2.0835`; tighter `2.0834488 < … < 2.0834489` | `2.083448863991305…` |
| `0` | `4` | `8.333795 < K_1^{**} < 8.333796` | `8.333795455965222…` |
| `1/4` | `2` | `0.858966 < K_1^{**} < 0.858967` | `0.858966150820213…` |
| `1/2` | `2` | `0.292522 < K_1^{**} < 0.292523` | `0.292522684426319…` |
| `9/10` | `2` | `0.008137 < K_1^{**} < 0.008138` | `0.008137442849209…` |

The `n_0=4` bracket confirms the exact `4×` scaling `K_1^{**}(0,2n_0,2)=4K_1^{**}(0,n_0,2)`. For comparison, the `p=1` (`n^{-1}`) branch has `K_1^{**}(0,2,1)∈(0.59417379,0.59417380)` (`0.594173794563752…`) and `K_1^{**}(1/2,2,1)∈(0.0907096,0.0907097)` (`0.090709655863331…`).

## 3. Certified benchmarks and optimizer table

Boundary `B` means `m^*=1-a`, `u^*=2`; interior `I` means the unique root of (5). Values are 50-70-digit decimal evaluations; certified rational brackets are exact.

| `K_0` | `K_1` | `n_0` | `a` | regime | `m^*` | `log Γ_p` | `Φ_{p,max}` |
|---:|---:|---:|---:|---|---:|---:|---:|
| 0 | 0.25 | 2 | 0 | B | 1 | 0.166832393 | 0.423170725892 |
| 0 | 0.5 | 2 | 0 | B | 1 | 0.334668441 | 0.357787651033 |
| 0 | 1 | 2 | 0 | B | 1 | 0.677658017 | **0.253902435535** |
| 0 | 2 | 2 | 0 | B | 1 | 1.433280730 | 0.119262550344 |
| 0 | 2.5 | 2 | 0 | I | 1.115642472866 | 1.825590468 | **0.076157706415** |
| 0 | 1 | 2 | 0.5 | I | 0.980345196076 | 0.819997546 | 0.177569128518 |
| 0 | 1 | 2 | 1 | I | 1.307126928101 | 0.819997546 | 0.133176846388 |
| 1 | 1 | 2 | 0 | B | 1 | 1.546534669 | 0.106492379490 |
| 0 | 1 | 4 | 0 | B | 1 | 0.166832393 | 0.423170725892 |
| 0 | 4 | 4 | 0 | B | 1 | 0.677658017 | 0.253902435535 |
| 0 | 0.1 | 2 | 0.5 | B | 0.5 | 0.130807420 | 0.438693362248 |

Exact rational certificates (pure `fractions.Fraction` sign comparisons):
- `K_1=1,n_0=2,a=0,K_0=0`: derivative at `m=1` is `<0` (boundary optimal), `0.253902<Φ<0.253903` (sharpens the earlier certified bracket `0.2538<Φ<0.2540`), `Φ>0.2539`, `1.969<Γ<1.971`.
- `K_1=5/2`: `1.1156<m^*<1.1157` from exact sign change of `m∂_m logΦ`, derivative `>0` at `m=1`, and `0.07615<Φ<0.07616` near `m^*`.
- `K_0=1,K_1=1`: `0.1064<Φ<0.1066` and `Φ(K_0=1)<Φ(K_0=0)`, confirming the exact `K_0` factorization.
- `p=1` independent check at `(K_1,n_0,a)=(1,2,0)`: `1.4<m^*<1.4001` and `0.063245<Φ<0.063246` (`0.063245731872…`).

## 4. Conditional Cor. 102 constants and the constrained `(K_0,K_1)` frontier

For the `p=2` benchmark `(0,1,2,0)` and `ℓ=n_0a_0=2` (`a_0=1`), the certified bound `Φ>0.2539` yields
\[
\varpi=\Phi_{2,\max}>0.2539,\qquad
m_*^{imp}=\frac{\varpi}{16e^2\ell}>0.001073,\qquad
m_*^{Cor102}=\frac{16\varpi}{625e^2\ell}>0.000439,
\tag{8}
\]
with exact ratio `m_*^{imp}/m_*^{Cor102}=625/256=2.44140625`. At the same `(K_1,n_0,a)`, the `p=1` certified rate is `Φ_{1,\max}∈(0.063245,0.063246)`, so the `n^{-2}` branch improves `Φ` by a factor `>4.01`. These are conditional on `(H1)`, level-uniform `(M1)-(M4)`, and the repaired diagonal-limit/regularity package; none is a Wilson estimate.

Independent exact rational bounds also confirm
\[
\frac{8}{625e^2}<\frac{61407}{23338112}<\log\frac{3425}{3416},\qquad
\frac{1}{32e^2}>\log\frac{3425}{3416}.
\tag{9}
\]
Thus literal Cor. 102 (`ϖ_0≤1/2`) cannot reach the Smith direct-chain rate `log(3425/3416)/ℓ`; the repaired ideal maximum exceeds it, requiring `ϖ≥16e²log(3425/3416)∈(0.31107,0.31108)`, whereas the literal matching threshold `625e²log(3425/3416)/16>3/4>1/2` is impossible. (A prior notation slip equating `1/(16e^2)` with `4.22923×10^{-3}` is corrected: `4.22923×10^{-3}` is the ideal maximum `1/(32e^2)`, while `1/(16e^2)>8.4×10^{-3}`; no inequality or threshold changes.)

### Constrained `(K_0,K_1)` rate frontier

For a fixed rational target `ϖ_t=311/1000` (slightly below `16e²log(3425/3416)≈0.31107285`), in the boundary regime (`m=1,u=2`) the exact feasibility condition is
\[
\Phi_p(K_0,K_1)=\frac{1}{2G_0(K_0,n_0)\prod_l(1+x_l)/(1-x_l)}\ge\frac{311}{1000}
\iff K_1\le K_{1,\max}^{(p)}(K_0),
\tag{10}
\]
with `K_{1,\max}^{(p)}` strictly decreasing in `K_0`. Exact rational sign certificates and numerical values:

| `K_0` | `p=1` certified bracket for `K_{1,\max}` | `p=1` value | `p=2` certified bracket for `K_{1,\max}` | `p=2` value |
|---:|---|---:|---|---:|
| 0 | `(0.2367, 0.2368)` | 0.236771 | `(0.7065, 0.7066)` | 0.706519 |
| 0.1 | `(0.1879, 0.1880)` | 0.187900 | `(0.5618, 0.5619)` | 0.561806 |
| 0.2 | `(0.1404, 0.1405)` | 0.140431 | `(0.4205, 0.4206)` | 0.420501 |
| 0.3 | `(0.0942, 0.0943)` | 0.094285 | `(0.2826, 0.2827)` | 0.282616 |
| 0.4 | `(0.0493, 0.0494)` | 0.049396 | `(0.1481, 0.1482)` | 0.148154 |

At `K_1=0`, the certified `K_0` ceiling for the same target lies in `(0.51,0.53)` (both branches; numerically `0.5132473235…`). The `n^{-2}` branch therefore permits about `2.98-3.00×` larger `K_1` than `n^{-1}` at fixed `K_0` and target rate (about `3×` throughout the table): a stronger leakage estimate relaxes the required `K_1` budget by roughly a factor `3`, without closing any actual-Wilson estimate.

## 5. Certificate method and reproducibility

A pure Python 3 standard-library certificate suite, deterministic and reading no files or network, verifies every certified bracket above with exact `fractions.Fraction` arithmetic (`45 PASS / 0 FAIL`):
- **Boundary sum `F_{p,a}`:** partial sum for `l<L` exact; for the tail, `A_l=cK_1/(n_0^p2^{pl})≤A_L` gives `Σ_{l≥L}A_l/(1+A_L)≤tail≤Σ_{l≥L}A_l=A_L/(1-2^{-p})`.
- **Infinite product `Γ_p(m)`:** partial product for `l<L` exact; tail log bounds from `y-y^2/2≤log(1+y)≤y` (`y≥0`) and `x≤-log(1-x)≤x/(1-x)`, using `Σ_{l≥L}x_l=x_L/(1-2^{-p})`, `Σx_l²=x_L²/(1-2^{-2p})`, `Σ_{l≥L}1/n_l=2/n_L`, `Σ1/n_l²=(4/3)/n_L²`; the tiny tail exponential is bracketed by positive Taylor series with explicit geometric remainder.
- **Interior derivative `D(m)`:** partial sum exact; tail bounded by `y_l/(1+y_L)` and `y_l`.
- **Elementary functions:** `exp(x)` positive Taylor with explicit remainder; `log(1+y)=2Σ_{k≥0} z^{2k+1}/(2k+1)` with `z=y/(2+y)∈[0,1)` and positive tail `2z^{2N+3}/((2N+3)(1-z²))`; `-log(1-x)=Σ_{k≥1}x^k/k` with positive tail.
- Every “certified” bracket is a sign decision between two explicit rational endpoints, not a floating-point rounding; decimal table entries outside those brackets are `NUMERICAL`.

All algebra is exact under the displayed scalar hypotheses. No external papers, code, or unlicensed material were used or copied; the work re-derives the finite-product chain clean-room from its definitions.

## 6. Scope and open leaves

This report proves finite-dimensional Hilbert-block/Gram algebra, exact finite-product optimization, and exact rational certificates. The following remain `OPEN` for actual 4D SU(2) Wilson theory: all-`f` `(M1)` `β_0≤1+K_0/n`; all-`f` `(M2)` `κ≤K_1/n^2` (or `κ≤K_1/n`); uniform fixed-margin `(M3)` `α≤1+a`; uniformity `(M4)` on intermediate non-Wilson tower laws and along tuning; all-tori coarse `(H1)`; the repaired diagonal-limit existence/nontriviality/regularity package; mass gap, continuum existence, and the Clay problem. No finite-model or conditional result here is an actual-Wilson theorem or theorem about 4D SU(2) Yang-Mills.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
