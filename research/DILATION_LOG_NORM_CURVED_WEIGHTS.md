# E2 Computation/Certification, Campaign C20: all-exponent log-loss norms, curved-log index-4 boundary, and tower audit

**Role:** C20, E2 Computation/Certification · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. The new theorems below are exact operator theory, exact weighted-sequence calculus, and exact abstract positive-partition tower algebra; **no actual 4D SU(2) Wilson estimate, no breakthrough closure, and no Clay claim is made.** Actual-Wilson `(R_p)` (`p<4`), `(UPT)`, `(CB0)/(CB1)`, `(R_0)`, seed `E`, and mass gap remain `OPEN`.

---

## 0. Verdict at a glance

1. **All-exponent cross-weight norm theorem (`PROVED`, new; closes the `numerical monotonicity in general α` gap of a prior report Thm 3).** For `w_α(S)=S^4(1+\log_2 S)^{-α}` (`α>0`), `(Tf)(S)=16f(S)-f(2S)` and cross-weight norm `K(w_α,w_β)=\sup_j w_α(2^j)^{-1}\sum_{m≥0}16^{-(m+1)}w_β(2^{j+m})`, one has exactly
   \[
   K(w_\alpha,w_\beta)=\frac1{16}\sup_{N\ge1}N^\alpha\sum_{n\ge N}n^{-\beta}
   =\begin{cases}
   \infty,&\beta<\alpha+1,\\[2pt]
   \zeta(\beta)/16,&\beta\ge\alpha+1.
   \end{cases}
   \tag{0.1}
   \]
   Thus for **every** real pair `α>0, β≥α+1`, the sharp norm is `ζ(β)/16`, attained at `N=1` (row `j=0`). For `β<α+1` (including all `β≤1` and the diagonal `β=α`), no bounded forward inverse into `X_{w_α}` exists. The proof is a short integral-representation argument using only concavity of `1-e^{-x}` (§1); it replaces the previously `NUMERICAL` general-`α` monotonicity and extends the five listed pairs of a prior report to all real exponents.
2. **Exact curved-log index-4 phase boundary (`PROVED`, new; repairs the sketch and fills all `a,c` in a prior report §2).** For `w_{a,c}(S)=S^4 2^{-c(\log_2 S)^a}` (`a,c>0`):
   - `0<a<1`: `K(w_{a,c})=\infty` (no bounded residual inversion; moving-peak divergence);
   - `a=1`: `K=1/[16(1-2^{-c})]`, exact;
   - `a>1`: `K(w_{a,c})=\frac1{16}\sum_{i=0}^\infty 2^{-c i^a}`, exact, finite, with all rows maximized at `\ell=0` because `(\ell+i)^a-\ell^a\ge i^a`.
   Hence the true `p=4` boundary is exponential-in-`\ell` (`a=1` sharp for `2^{-c\ell^a}`), not slow/log variation; the earlier a prior report "convexity lower bound + geometric series" proof for `a>1` is insufficient (its geometric parameter vanishes as `\ell→∞`) and is replaced here.
3. **Certified intervals and exact tables.** `checks.py` produces exact rational brackets for `π, ζ(2), ζ(3), ζ(4), ζ(6), ζ(8), log 2, e^{-2}, R=1-\log\cosh 1` (e.g. `ζ(2)/16∈[0.102808379178014,0.102808379178014]`, `ζ(3)/16∈[0.075128556446843,0.075128556449268]`, `R∈[0.56621916951697282…]`) and the certified bracket `K(w_{2,1})∈(0.0977,0.0979)` with rational tail width `2.35×10^{-38}` (exact value `\frac1{16}\sum_{i≥0}2^{-i^2}`). It also certifies the exact tower table `C_p^{\min}(K)=3^{(4-p)K}` for `p=0,1,2,3`, `K=1..4`.
4. **Tower red-team audit and erratum (`PROVED` algebra; erratum to a prior report's parenthetical V3 claim).** In a prior report's coexistence tower (`L=9,a=2,\upsilon=1/10,s=3/2`, `S_K=3^K`, `x_K=R S_K^{-4}`), the actual product is `S_K^4 x_K=R` (constant), **not** `R3^{K/5}→∞` as stated in its V3 parenthesis. In fact `σ=L^{-a}=3^{-4}=1/81` and `x_K=Rσ^K` satisfy `(V1)` with `a_0=0, X_0=R`, and choosing rational `ρ'=1/70∈(3^{-4},3^{-3.8})` gives `x_K/ρ'^K=R(70/81)^K→0`, so `(V3)` **holds** with strict contraction `ε<1`. The tower therefore satisfies `H_vol^pure(a,\upsilon;4)` (it does not violate it) at the supercritical `s=3/2>s_max(4)=59/40`. This is consistent with a prior report's endpoint closure (which applies only for `s≤s_max(4)`) and does not affect `(R_4)` with `C_4=1`, failure of every `p<4`, or the `(UPT)` ratio `3^{4K}`. The "allowed" maximum `S_K^4\rho^K` with `\rho=L^{-(a-\upsilon)}` is `L^{(4(s-1)-\gamma)K}=9^{K/10}=3^{K/5}`; the error is only identifying it with the actual `S_K^4x_K`.
5. **Corruption tests.** Ten intentional mutations of the constants/thresholds (wrong `β<α+1` finiteness, wrong `1/8` vs `1/16` normalization, `a=1/2` finite claim, diagonal log bounded claim, tower `3^{K/5}` product claim, wrong `s_max`, wrong `p=0` inverse constant, wrong `(R_0)⇒E` threshold, wrong `(UPT)` ratio exponent, wrong `ζ(4)` denominator) are all rejected by exact rational certificates (§5).

---

## 1. All-exponent cross-weight norm theorem

### 1.1 Setting and row reduction

Let `S=2^j`, `j\ge0`, and `w_α(2^j)=16^j(j+1)^{-α}`. From `(T^{-1}g)(2^j)=\sum_{m\ge0}16^{-(m+1)}g(2^{j+m})` (a prior report Thm 1; finite-window exact Fractions verified in `checks.py`/siblings),
\[
K(w_\alpha,w_\beta)
=\sup_{j\ge0}\frac1{w_\alpha(2^j)}\sum_{m\ge0}16^{-(m+1)}w_\beta(2^{j+m})
=\frac1{16}\sup_{j\ge0}\sum_{m\ge0}\Bigl(\frac{j+1}{j+m+1}\Bigr)^\alpha\frac1{(j+m+1)^\beta}
=\frac1{16}\sup_{N\ge1}N^\alpha\sum_{n\ge N}n^{-\beta},
\tag{1.1}
\]
under the substitution `N=j+1`, `n=j+m+1`. This is a prior report eq. (2.2), exact for all real `α,β>0`.

### 1.2 Theorem A (`PROVED`)

> **Theorem A.** For every real `α>0` and `β>0`, (0.1) holds. In particular:
> 1. `K(w_α,w_β)=∞` if `β<α+1` (this includes `β≤1` and the diagonal `α=β`).
> 2. If `β≥α+1`, then `f_{α,β}(N):=N^\alpha\sum_{n≥N}n^{-\beta}` is nonincreasing in `N`, so
>    \[
>    \sup_{N\ge1}f_{\alpha,\beta}(N)=f_{\alpha,\beta}(1)=\zeta(\beta),\qquad
>    K(w_\alpha,w_\beta)=\frac{\zeta(\beta)}{16}.
>    \tag{1.2}
>    \]
>    The norm is attained at `N=1` (the `j=0` row); for `β=α+1` this gives `ζ(α+1)/16` for every `α>0`, with no integer restriction.

**Proof.** Part 1: if `β≤1`, `\sum_{n≥N}n^{-\beta}=\infty` for every `N`. If `1<β<α+1`, monotonicity gives `\sum_{n≥N}n^{-\beta}≥\int_N^\infty x^{-\beta}dx=N^{1-\beta}/(\beta-1)`, so
`f_{α,β}(N)≥N^{α+1-\beta}/(\beta-1)→∞` because `α+1-\beta>0`.

Part 2: Write `β=α+1+γ` with `γ≥0`, and set `g(N):=N^{β-1}\sum_{n≥N}n^{-\beta}=N^{β-1}S_N(β)`. Then `f_{α,β}(N)=N^{-\gamma}g(N)≤g(N)`, and `g(1)=ζ(β)`. It remains to prove `g(N)≤ζ(β)` for every integer `N≥1` (equivalently nonincreasing `f`). Use the integral representation for `β>1`:
\[
n^{-\beta}=\frac1{\Gamma(\beta)}\int_0^\infty t^{\beta-1}e^{-nt}\,dt,\qquad
\zeta(\beta)=\frac1{\Gamma(\beta)}\int_0^\infty\frac{u^{\beta-1}}{e^u-1}\,du.
\]
Then
\[
g(N)=\frac{N^{\beta-1}}{\Gamma(\beta)}\int_0^\infty\frac{t^{\beta-1}e^{-Nt}}{1-e^{-t}}dt
=\frac1{N\,\Gamma(\beta)}\int_0^\infty\frac{u^{\beta-1}e^{-u}}{1-e^{-u/N}}\,du,
\tag{1.3}
\]
on substituting `u=Nt`. Compare integrands in (1.3) and `ζ(β)`:
\[
\frac1N\,\frac{e^{-u}}{1-e^{-u/N}}\le\frac1{e^u-1}
\iff \frac1N(1-e^{-u})\le 1-e^{-u/N}.
\tag{1.4}
\]
Put `v=u/N`; (1.4) is `\frac1N(1-e^{-Nv})\le1-e^{-v}`. Since `h(x):=1-e^{-x}` is concave on `[0,\infty)` with `h(0)=0`, `h(Nv)\le N h(v)` for all integers `N≥1` and `v≥0`. Hence (1.4) holds pointwise, the integrands are nonnegative, and `g(N)≤ζ(β)=g(1)`. Therefore `N^{-\gamma}≤1` gives `f_{α,β}(N)≤ζ(β)=f_{α,β}(1)`, with equality at `N=1`. ∎

**Remarks (`PROVED`).**
- The proof gives a stronger statement than the theorem: for every real `β>1`, `g_β(N):=N^{β-1}\sum_{n≥N}n^{-\beta}` is nonincreasing in integer `N`, with limit `1/(\beta-1)` (indeed the concavity comparison is strict for `N>1` and integrates to `g(∞)=\lim_{N\to\infty}\int_0^\infty N^{-1}u^{\beta-1}e^{-u}/(1-e^{-u/N})du/\Gamma=1/\Gamma\int u^{\beta-2}e^{-u}du=1/(\beta-1)`). This is the exact monotone-tail inequality behind a prior report Thm 3 and a prior report §5, proved here for all real `β`.
- The extremal for `K(w_α,w_β)` when `β≥α+1` is `g=w_β` (`j=0` row); for `β<α+1` the positive sequence `g=w_β` has no image in `X_{w_α}` (unbounded forward series), so `T^{-1}` is not bounded.
- At `β=α+1`, `K=ζ(α+1)/16`; this includes non-integer `α`, e.g. `α=1/2` gives `ζ(3/2)/16`, not previously certified in a prior report (which left general-`α` monotonicity `NUMERICAL`).

---

## 2. Curved-log index-4 phase boundary

Let `a,c>0`, `\ell=\log_2 S\ge0`, `\varphi_{a,c}(\ell)=2^{-c\ell^a}`, `w_{a,c}(S)=S^4\varphi_{a,c}(\ell)`. By the exact index-4 criterion (a prior report eq. (2.1), a prior report),
\[
K(w_{a,c})=\frac1{16}\sup_{\ell\ge0}\sum_{i\ge0}2^{-c[(\ell+i)^a-\ell^a]}.
\tag{2.1}
\]

> **Theorem B (`PROVED`).**
> 1. If `0<a<1`, then `K(w_{a,c})=\infty` for every `c>0`.
> 2. If `a=1`, then `K(w_{1,c})=\frac1{16(1-2^{-c})}` exactly, the right side being attained at `\ell=0`.
> 3. If `a>1`, then `K(w_{a,c})=\frac1{16}\sum_{i=0}^\infty2^{-c i^a}<\infty` exactly, again maximized at `\ell=0`.

**Proof.**
(1) Fix `\ell` large, set `m=\lfloor \kappa\ell^{1-a}\rfloor` with `\kappa=(2ac)^{-1}`, and consider `0≤i≤m`. By the mean value theorem, `(\ell+i)^a-\ell^a≤a\ell^{a-1}i≤a\ell^{a-1}m≤1/(2c)`. Hence each summand in (2.1) is `≥2^{-1/2}`, so the row sum is `≥(m+1)2^{-1/2}→∞` as `\ell→∞`, giving `K=∞`.
(2) For `a=1`, `(\ell+i)-\ell=i`, so every row sum is `\sum_{i≥0}2^{-ci}=1/(1-2^{-c})`, independent of `\ell`; multiply by `1/16`.
(3) For `a≥1`, `(\ell+i)^a≥\ell^a+i^a` (superadditivity of `x↦x^a` on `[0,\infty)` for `a≥1`; proved by convexity/`(1+t)^a≥1+t^a`). Thus `(\ell+i)^a-\ell^a≥i^a`, so every row sum is `≤\sum_{i≥0}2^{-c i^a}`, with equality at `\ell=0`; the series converges since `c i^a` grows polynomially in `i`. Multiply by `1/16`. ∎

**Certified values.** `checks.py` certifies:
- `a=1,c=1`: `K=1/8` exactly (geometric 80-term partial and tail `<10^{-20}`);
- `a=2,c=1`: `K=(1/16)\sum_{i≥0}2^{-i^2}`, exact rational lower `\sum_{i=0}^{10}16^{-1}2^{-i^2}` and tail `≤(1/16)2^{-121}/(1-2^{-11})`, yielding `K∈(0.0977,0.0979)`, midpoint `0.097779275850` and bracket width `2.35×10^{-38}`;
- `a=3,c=1`: `K` enclosed `<1/8` using `i^3≥6i` for `i≥6`;
- `a=1/2,c=1`: exact rational witness at `\ell=m^2`: `\sqrt{m^2+i}-m≤1/2` for `i≤m` (equivalently `4(m^2+m)≤(2m+1)^2`), so row `≥(m+1)/(16\sqrt2)>m/23→∞`.

**Red-team note vs a prior report.** A prior report §2 states the `a>1` finiteness is "proven by convexity lower bound `(\ell+i)^a-\ell^a\ge c\beta i\ell^{a-1}` and summing the geometric series." That lower bound yields an upper bound `2^{-c'a i\ell^{a-1}}` whose geometric sum is `1/(1-2^{-c'a\ell^{a-1}})→\infty` as `\ell→∞`; it does not prove `K<\infty`. The correct superadditivity bound `≥i^a` is independent of `\ell`, proving (3). The result `K<\infty` for `a>1` survives; only the displayed proof is repaired.

---

## 3. Exact tower audit and erratum

A prior report §3.1 takes `L=9, a=2, \upsilon=1/10` (`\gamma=19/10`), `s=3/2`, `S_K=3^K`, `R=1-\log\cosh1`, `u_k(2^jS_k)=R\,16^j` for `j≤0`, `0` for `j≥1`, and `\log I_N=\sum_{k<N}u_k`. Our exact Fraction/interval checks confirm:
- `S_K^4 x_K=R` at `x_K=R S_K^{-4}` (coefficient `1` in `R`), and `\rho_{N,K}(S_K)=R`, defect difference `16R`, `(R_4)` with `C_4=1` exactly, `(R_4^D)` with `C_D=16`;
- `C_p^{\min}(K)=3^{(4-p)K}` for `p=0,1,2,3`, e.g. `K=2` row `[6561,729,81,9]`, `K=4` row `[43046721,531441,6561,81]`, all exact integers;
- `(UPT)` ratio `|ρ(S_K)|/x_K=S_K^4=3^{4K}`; at `K=3` equals `3^{12}=531441>3^8`.

**Erratum to a prior report §3.1 (`PROVED` algebra).** A prior report writes: "violates the strict `V3` contraction rate `x_K≤A_0(ρ')^K` (indeed `S_K^4x_K=R3^{K/5}→∞`)." This is inconsistent with its own definition `x_K=R S_K^{-4}`:
- With `x_K=R S_K^{-4}`, `S_K^4x_K=R` is **constant**, not `R3^{K/5}`. The number `3^{K/5}` is the allowed maximum `S_K^4\rho^K` with `\rho=L^{-\gamma}=3^{-19/5}`: indeed `4(s-1)=2`, `4(s-1)-\gamma=1/10`, and `L^{(4(s-1)-\gamma)K}=9^{K/10}=3^{K/5}`.
- `σ=L^{-a}=9^{-2}=81^{-1}`; `x_K=Rσ^K` satisfies `(V1)` with `a_0=0, X_0=R` exactly (checked `K=1..8`).
- Take rational `ρ'=1/70`. Exact integer checks `81>70` and `3^{19}<70^5` give `3^{-4}<1/70<3^{-19/5}=3^{-3.8}`, so `ρ'∈(σ,ρ)`. Then `x_K≤R(ρ')^K` and `x_K/(ρ')^K=R(70/81)^K→0` (e.g. `<10^{-3}` at `K=50`), which is strict contraction `ε<1`.
Hence the tower **satisfies** `H_vol^pure(a,\upsilon;4)`-not violates `(V3)`-at the supercritical `s=3/2>s_max(4)=59/40`. This is fully compatible with a prior report Lemma 2.1: endpoint closure only applies for `s≤s_max(4)`; here `S_K^4\rho^K=3^{K/5}` grows, and the standing `(R_4)`-with `C_4=1` saturation still forces every `p<4` constant to diverge. The correction is textual (remove the false V3 parenthesis and distinguish actual `x_K` from the allowance); no theorem conclusion is overturned.

---

## 4. Certified computation summary (`checks.py` → `checks.log`)

Command from `the working archive`: `python3 checks.py > checks.log`. Result: **SUMMARY: PASS=423 FAIL=0** (exit 0, pure stdlib, deterministic, no file reads). Sections:
- `S0` exact rational intervals: Machin `π` inside 24-digit rational bracket, `ζ(2),ζ(3),ζ(4),ζ(6),ζ(8)` via exact `π` powers and Euler-transformed `η(3)` with `35` Euler terms and proven `2^{-M}` tail; `e^{-2}, log 2, R=1-\log\cosh1`.
- `S1` exact certificate of `g_β(N)≤ζ(β)` for integer `β∈{2,3,4,6,8}`, integer `N=2..10`, rational exact `lhs_hi≤rhs`; boundary divergence witness `α=2,β=5/2` (`f(100)≥20/3>2>ζ(5/2)`); `β=1` harmonic divergence `H_{1000}>7`; diagonal partial row `H_{257}/16>3/8`; exact `N^{α+1-β}≤1` damping for `1≤α<β`.
- `S2` curved-log superadditivity exact checks (`a=2,3`), exact geometric bracket `1/8`, certified `K(w_{2,1})` rational bracket width `2.35×10^{-38}`, `a=3` tail bound, and exact `a=1/2` moving-peak witness.
- `S3` certified `log2, e^{-2}, R` intervals; tower identities `S_K=3^K`, `s_max(4)=59/40<3/2`, `S_K^4x_K=R` coefficient `1`, allowed `9^{K/10}=3^{K/5}`, explicit `V3` subrate `1/70`, `V1` recursion, `C_p^{\min}` exact table; erratum coefficient test `1≠9=3^2` at `K=10`.
- `S4` ten corruption tests (all mutations rejected).
- `S5` printed rational intervals/tables.

Certified intervals (20-decimal display from exact rational bounds):
| quantity | certified bracket / value |
|---|---|
| `π` | inside `3.141592653589793238462643 < π < 3.141592653589793238462644` |
| `ζ(2)` | `1.64493406684822640607 …` (`=π²/6`) |
| `ζ(3)` | `[1.20205690314948276942, 1.20205690318828795071]` |
| `ζ(4)` | `1.08232323371113814403 …` (`=π⁴/90`) |
| `ζ(6), ζ(8)` | `1.01734306198444923730 …`, `1.00407735619794435955 …` |
| `log 2`, `e^{-2}` | `0.69314718055994528623 …`, `0.13533528323661270232 …` |
| `R=1-\log\cosh1` | `[0.56621916951697282006…]` (width `<10^{-16}`) |
| `K(w_{2,1})` | `0.097779275850…`, exact rational bracket width `2.35×10^{-38}` |
| `K_{αβ}=ζ(β)/16` (`β=2,3,4,6,8`) | `0.102808379178014…`, `0.075128556446843…`, `0.067645202106946…`, `0.063583941374028…`, `0.062754834762372…` |

---

## 5. Corruption tests (all rejected by exact certificates)

| # | mutated false claim | rejection certificate |
|---:|---|---|
| 1 | `f_{2,5/2}(100)≤ζ(5/2)` finite | integral bound `20/3>2>ζ(5/2)` |
| 2 | cross-norm factor `1/8` instead of `q^{-4}=1/16` | `ζ(2)/16<ζ(2)/8` exact intervals |
| 3 | curved-log `a=1/2` bounded by `1` | row at `\ell=m^2` `>m/23`; exceeds `1` at `m=24` |
| 4 | diagonal log weight `α=β` has `K≤1/8` | partial row `H_{257}/16>3/8>1/8` |
| 5 | tower `S_K^4x_K=R3^{K/5}` | at `K=10`, coefficient `1≠9=3^2` |
| 6 | tower `s=3/2≤s_max(4)=59/40` | `3/2-59/40=1/40>0` |
| 7 | `p=0` inverse constant `1/14` vs `1/15` | `1/14≠1/15` |
| 8 | `(R_0)⇒E` at threshold `D=2/137` | `log 2>533/840>2/137` |
| 9 | `(UPT)` ratio `S_3^4≤3^8` | `3^{12}>3^8` |
| 10 | `ζ(4)=π^4/96` | `1/90>1/96` and exact `π`-power bracket |

---

## 6. Consumer bridge and status

- **`p=4` log-loss bridge.** Theorem A supplies the exact constant `K_{αβ}=ζ(β)/16` for all real `β≥α+1` and proves the sharp one-log loss threshold `β=α+1` for all `α>0`; hence a defect bound in `X_{w_β}` implies a canonical residual bound in `X_{w_α}` iff `β≥α+1`, with sharp constant `ζ(β)/16` (attained at `j=0`). For `β<α+1`, no bounded residual bound exists in this weight scale. This closes the remaining `NUMERICAL` general-`α` row of a prior report's table and is independent of a prior report's specific `a=2,c=1` check, a prior report's finite-horizon amplification, and a prior report's moving-peak/DAG certificates.
- **Beyond power/log weights.** Theorem B proves the exact phase boundary `a=1` (exponential in `\ell`) for the curved-log family, so the "no slowly varying rescue at `p=4`" statement sharpens quantitatively: `2^{-c\ell^a}` is invertible iff `a≥1`, with exact norm formula at `\ell=0`; no power of `\ell` or fixed log-power can rescue, while superlinear `a>1` can.
- **Tower/H_vol/UPT bridge.** The corrected tower (§3) satisfies `H_vol^pure(a,\upsilon;4)` with strict `ε<1` at `s=3/2>s_max(4)`, and still saturates `(R_4)` with `C_4=1`, fails every `p<4` with exact `C_p^{\min}=3^{(4-p)K}`, and realizes `(UPT)` ratio `3^{4K}`. Thus the `(UPT)⇒(R_0)⇒E` chain's obstruction is not removed by uniform `H_vol` at supercritical growth; conversely `(R_0)` alone gives no seed (`D=\log 2>2/137` certified) and two-box `(CB0)` does not imply `(R_0)` (sides `3^K` disjoint from dyadic `{1,2}`). All actual-Wilson targets remain `OPEN`.

---

## 7. Reproducibility and limits

From `the working archive`:
```sh
python3 checks.py > checks.log
# SUMMARY: PASS=423 FAIL=0
```
`checks.py` is pure Python 3 stdlib (`fractions.Fraction`, `decimal.Decimal`, `math.comb`), deterministic, reads no files, uses no auxiliary workers, no broad filesystem scans, no shared-file edits; `the public repository` untouched.

**Scope.** Theorems A and B are exact statements about weighted sequence operators `T` on `j∈Z_{≥0}` and abstract positive-partition towers; they are not statements about the actual 4D SU(2) Wilson measure. The tower erratum is a textual/algebraic correction within the abstract positive-partition class. All actual-Wilson `(R_p)`, `(R_p^D)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `(R_0)`, seed `E`, and the mass gap remain `OPEN`; no breakthrough claim.

*End of this report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
