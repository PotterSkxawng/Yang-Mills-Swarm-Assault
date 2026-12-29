# Exact algebraic value of `U_3(1)`, a lower barrier for the minimax floor-loss sequence, and a finite-volume density-floor audit

## Summary card

- **Main results:**
  1. **Minimax recursion and two-point reduction (proved, abstract):** for `C=1`, `w∈[0,1]`, `U_0(w)=w`, `U_{n+1}(w)=inf_{EX=1}E[U_n(min(w,1/X))]` satisfies `U_{n+1}=T U_n` with `T f(w)=min_{0≤y≤w}[(1-y)f(w)+y f(y)]` for concave increasing `f`. `U_n` is concave increasing, `0≤U_n(w)≤w`, and `U_1(w)=V(w)=w-w²/4`.
  2. **Exact `U_2(w)` (proved, exact algebra):** `U_2(w)=(20+3u-4u^{3/2})/27`, `u=4-3w+3w²/4`, unique minimiser `y_2(w)=(4-2√u)/3`; `U_2(1)=(101-14√7)/108` and `9/16<U_2(1)<39/64=V²(1)`.
  3. **Exact algebraic `U_3(1)` (proved, certified computation):** `U_3(1)=min_{0≤y≤1}F(y)`, `F(y)=(1-y)U_2(1)+yU_2(y)`, `108F'(y)=H(y)=A(y)+B(y)√u(y)+14√7` with `A=27-72y+27y²`, `B=-64+120y-48y²`, `u=4-3y+3y²/4`. Every critical point is a root of the explicit squarefree degree-12 integer polynomial `P` below. Sturm isolation gives exactly two roots `r_1∈(0.40863431282424123,0.40863431282424124)` and `r_2∈(0.4294917998262531,0.4294917998262532)` in `(0,1)`; exact rational interval signs certify `H(r_1)=0`, `H(r_2)>0`, `F'<0` on `[0,r_1)` and `F'>0` on `(r_1,1]`. Thus `r_1` is the unique global minimiser and `U_3(1)=F(r_1)` with certified rational bracket
     `0.48568269046206107416033719435648488585252976171990 < U_3(1) < 0.48568269046206107416033719435648488585252976197208` (width `<2.6×10^{-46}`).
  4. **Lower barrier theorem (proved, abstract):** with `c_0=0` and `c_{n+1}=F_*(c_n):=1+c_n-2/(2+√(1+c_n))`, every `n≥0` and `w∈[0,1]` satisfy `U_n(w)≥h_{c_n}(w):=w/(1+c_n w)`; in particular `U_n(1)≥1/(1+c_n)`. Since `c_{n+1}-c_n∈(0,1)` and `c_{n+1}-c_n→1`, one has `c_n/n→1` and `liminf_{n→∞} n U_n(1)≥1`. Combined with the inherited upper bound `U_n(1)≤V^n(1)≤4/(n+4)`:
     `1 ≤ liminf_{n→∞} n U_n(1) ≤ limsup_{n→∞} n U_n(1) ≤ 4`.
  5. **Certified enclosures and numerical table:** exact `U_1(1)=3/4`, `U_2(1)=(101-14√7)/108`, `U_3(1)` exact bracket above; certified barrier lower bounds for `n≤60`; high-precision directed-rounding Decimal bisection gives `U_4(1)≈0.4098428408060919882711902326378` and `U_5(1)≈0.35353991456950792277` (numerical, not proof certificates); grid dynamic programming gives numerical values up to `n=40`. Observed `nU_n(1)` increases slowly toward about `2.40`; existence of the limit is open.
  6. **Finite-volume SU(2) Wilson block-density audit (proved finite-volume arithmetic; erratum/counterexample to a claimed implication):** the exact number of plaquettes touching an `n^4` block is `N_P(n)=6n²(n+1)²`, with `N_P≤24n^4` and equality iff `n=1`; the valid positivity lower bound is `rho_B≥exp(-2βN_P)=exp(-12βn²(n+1)²)≥exp(-48βn^4)`. The inference of `rho_B≥exp(-6βn²(n+1)²)` from Jensen's `Z_B≥e^{-βN_P}` reverses the direction: Jensen bounds `Z_B` from below, hence `rho_B=e^{-S_B}/Z_B` from above (`rho_B≤e^{βN_P}`). The general implication `(0≤S≤2βN_P, Z≥e^{-βN_P}) ⇒ rho≥e^{-βN_P}` is disproved by the exact one-plaquette conditional-density system (`N_P=1`): at `U=-I`, `S=2β` and `rho=e^{-2β}/Z_1(β)<e^{-β}` because `Z_1(β)=e^{-β}2I_1(β)/β>e^{-β}` for every `β>0`. The block-specific stronger bound is not settled here; the valid constant from the stated inputs is `exp(-2βN_P)`.
- **Scope:** abstract finite-horizon minimax recursion for `C=1` on `[0,1]`, exact algebra/real-algebraic certification, and finite-volume SU(2) Wilson block combinatorics. No actual 4D SU(2) Wilson renormalization-group density floor, OPE subtraction, Ward/F3, reconstruction, or mass-gap theorem is asserted; those remain open.
- **Constants:** `P(y)=12288y^12-221184y^11+1826688y^10-9122688y^9+30599019y^8-72446368y^7+123880428y^6-153797600y^5+137134458y^4-85142880y^3+34580060y^2-8122272y+823059`; `U_3(1)` bracket as above; `c_1=1/3`, `c_2≈0.699358737118`, `c_3≈1.093957567905`, `c_10≈4.432668453179`, `c_60≈38.457015919581`; `V²(1)=39/64`, `V³(1)=8463/16384`; `N_P(n)=6n²(n+1)²`; density exponents `12n²(n+1)²` (cubical block, `2N_P`), `48n^4` (arbitrary block), old `768n^4`, ratio `64n²/(n+1)²∈[16,64)`.
- **Companion files:** `research/checks/minimax_floor_checks.py` (pure Python 3 stdlib, deterministic, reads no files), `research/checks/minimax_floor_checks.log` (`TOTAL PASS=60 FAIL=0`, runtime ≈3.5 s).

---

## 1. Recursion and two-point reduction

Let `w∈[0,1]` and define
```
U_0(w)=w,   U_{n+1}(w)=inf_{X≥0, E X=1} E[U_n(min(w,1/X))].
```
This is the value function of the finite-horizon absolute-budget game: at each step the adversary chooses a law with `E X=1`, and the retained weight is `min(w,1/X)` (subject to `0≤w'≤w`, `w'X≤1`).

**Lemma 1 (two-point reduction).** If `f:[0,1]→R` is concave, increasing, `f(0)=0`, then for `w∈[0,1]`
```
inf_{EX=1} E[f(min(w,1/X))] = min_{0≤y≤w} [(1-y)f(w)+y f(y)].
```
*Proof.* Let `Y=min(w,1/X)∈(0,w]`. On `{Y<w}`, `X=1/Y`; on `{Y=w}`, `0≤X≤1/w`. The law of `Y` is feasible iff `E[1/Y;Y<w]≤1` (the remaining mean is supplied on `{Y=w}` since `P(Y=w)/w ≥ 1-E[1/Y;Y<w]`). Writing the interior atoms as `y_i<w` with masses `p_i`, set `m_i=p_i/y_i`, `M=Σm_i≤1`. Then
`E[f(Y)]=f(w)+Σ_i m_i y_i(f(y_i)-f(w))`.
All coefficients `y_i(f(y_i)-f(w))` are `≤0`; with `Σm_i=M≤1`, the sum is minimized by putting `M=1` on one `y` minimizing the coefficient. The resulting law `P(Y=y)=y`, `P(Y=w)=1-y` is realized by `X=1/y` with probability `y` and `X=0` with probability `1-y`. `∎`

**Lemma 2.** `U_n` is concave increasing with `U_n(0)=0`, `0≤U_n(w)≤w`, and `U_{n+1}=T U_n`; `T` is monotone. Hence `U_1(w)=min_{0≤y≤w}[(1-y)w+y²]=w-w²/4=:V(w)`.

## 2. Exact `U_2(w)`

Here `U_2(w)=V(w)+min_{0≤y≤w}y(V(y)-V(w))`. The derivative of `φ(y)=y(V(y)-V(w))` is `2y-3y²/4-w+w²/4`; the unique minimiser solves `3y²-8y+4w-w²=0`:
`y_2(w)=(4-√(16-12w+3w²))/3=(4-2s)/3`, `s=√u`, `u=4-3w+3w²/4`. Substitution yields
```
U_2(w)=(20+3u-4u^{3/2})/27.
```
At `w=1`: `u=7/4`, `s=√7/2`, `U_2(1)=(101-14√7)/108≈0.59221742263977529382`. Exact inequalities: `U_2(1)>9/16` (`161²=25921>56²·7=21952`) and `U_2(1)<39/64=V²(1)` (`896²·7=5619712>2252²=5071504`). All identities are checked symbolically in the ring `Q(w,s)/(s²-u)`.

## 3. Exact algebraic `U_3(1)`

By the recursion, `U_3(1)=F(y_*)=min_{0≤y≤1}F(y)`, `F(y)=(1-y)U_2(1)+yU_2(y)`. With `u=4-3y+3y²/4`, `s=√u`, `U_2'(y)=u'(3-6s)/27` (`u'=-3+3y/2`), one has
```
108 F'(y) = H(y) := A(y)+B(y)s+14√7,
A(y)=27-72y+27y²,   B(y)=-64+120y-48y².
```
Eliminating `s` and `√7`: `H=0 ⇒ A+B s=-14√7 ⇒ (A²+B²u-1372)+2AB s=0 ⇒ P(y):=(A²+B²u-1372)²-4A²B²u=0`. After clearing denominators and content, `P` is the primitive integer polynomial displayed in the summary card. Exact arithmetic gives:

- `gcd(P,P')=1` (squarefree).
- The Sturm sequence has exactly one root in `(0,21/50)` and one in `(21/50,1)`; `P(0),P(1)≠0`. Exact rational bisection gives isolating intervals of width `<10^{-53}` around `r_1≈0.408634312824241237955…` and `r_2≈0.429491799826253166…`.
- Rational interval arithmetic for `√u`, `√7` (absolute precision `10^{-45}`) certifies: `H<0` at `a_0=40863431282424/10^{14}`, `H>0` at `b_0=40863431282425/10^{14}` (so `H` has a zero in `(a_0,b_0)`, necessarily `r_1`), `H>0` on the isolating interval of `r_2`, and `H(0)<0`, `H((b_1+a_2)/2)>0`, `H(1)>0`.
- Hence `F'<0` on `(0,r_1)` and `F'>0` on `(r_1,1)`, so `r_1` is the unique global minimiser. Evaluating `F` in interval arithmetic over the isolating interval gives
```
0.48568269046206107416033719435648488585252976171990
  < U_3(1) <
0.48568269046206107416033719435648488585252976197208.
```
A high-precision bisection (numerical only) gives `0.48568269046206107416033719435648488585252976183785…`.

## 4. Lower barrier theorem for `U_n(1)`

For `a≥0` put `h_a(w)=w/(1+aw)` on `[0,1]`. It is increasing and concave, and `h_0(w)=w`.

**One-step estimate.** For `a>0` and `t=√(1+aw)∈[1,√(1+a)]`, the derivative of `y(h_a(y)-h_a(w))` has the sign of `a y²+2y-w`, so the minimum in `T h_a(w)` is at `y_*=(t-1)/a`, giving
```
T h_a(w) = [w-(t-1)²/a²]/t² = w/(1+a'(w)w),
a'(w) = [a(t+1)²+1]/[(t+1)²-(t²-1)/a] = a[a(t+1)²+1]/[a(t+1)²-(t²-1)].
```
With `N=a[a(t+1)²+1]` and `D=a(t+1)²-(t²-1)`, exact expansion gives `N'D-ND'=2at(1+a+at)≥0`, so `a'(w)` is nondecreasing in `w`. Hence `a'(w)≤F_*(a):=a'(1)`. With `u=√(1+a)` (`a=u²-1`),
```
F_*(a)=[a(u+1)²+1]/[u(u+2)] = 1+a-2/(u+2),
```
using the polynomial identities `a(u+1)²+1=u(u³+2u²-2)` and `(1+a)(u+2)-2=u³+2u²-2`. Since `h_a` decreases with `a`,
`T h_a(w)=h_{a'(w)}(w)≥h_{F_*(a)}(w)` for all `w∈[0,1]`. For `a=0`, `T h_0=V` and `V(w)-h_{1/3}(w)=w²(1-w)/(4(3+w))≥0`.

**Theorem (lower barrier).** Set `c_0=0`, `c_{n+1}=F_*(c_n)=1+c_n-2/(2+√(1+c_n))`. Then `U_n(w)≥h_{c_n}(w)` for all `n≥0`, `w∈[0,1]`; in particular `U_n(1)≥1/(1+c_n)`.

*Proof.* Base `U_0=w=h_0`. If `U_n≥h_{c_n}`, monotonicity of `T` and the one-step estimate give `U_{n+1}=T U_n≥T h_{c_n}≥h_{F_*(c_n)}=h_{c_{n+1}}`. `∎`

**Corollaries.** `c_{n+1}-c_n=√(1+c_n)/(2+√(1+c_n))∈(0,1)`; `c_n` is strictly increasing and unbounded (otherwise increments would be `≥1/3`), so `c_{n+1}-c_n→1`, `c_n/n→1`, and `liminf nU_n(1)≥1`. Since `U_n(1)≤V^n(1)≤4/(n+4)` (exact inductive inequality `V(4/(n+4))=4(n+3)/(n+4)²<4/(n+5)`), `1≤liminf nU_n(1)≤limsup nU_n(1)≤4`.

| `n` | barrier `c_n` | lower `1/(1+c_n)` | `U_n(1)` (exact or numerical) | upper `4/(n+4)` |
|---:|---:|---:|---:|---:|
| 1 | 0.333333 | 0.750000 | 0.750000 (exact) | 0.800000 |
| 2 | 0.6993587371 | 0.588457268 | 0.592217422640 (exact `Q(√7)`) | 0.666667 |
| 3 | 1.0939575679 | 0.477564596 | 0.485682690462 (exact bracket) | 0.571429 |
| 4 | 1.5137515 | 0.3978118 | 0.409842840806 (numerical) | 0.500000 |
| 5 | 1.9559464 | 0.3383011 | 0.353539914570 (numerical) | 0.444444 |
| 10 | 4.4326684532 | 0.1840716 | 0.2069792416 (numerical) | 0.285714 |
| 20 | 10.2579431 | 0.0888262 | 0.1118810523 (numerical) | 0.166667 |
| 40 | 23.7244323 | 0.0404458 | 0.0580418459 (numerical) | 0.090909 |
| 60 | 38.45701592 | 0.0253441 | 0.0391535932 (numerical, grid) | 0.062500 |

Rational interval arithmetic certifies `c_n`, `1/(1+c_n)` for `n≤60`; exact `V^n(1)` iterates are `3/4, 39/64, 8463/16384, 483008799/1073741824, 1841209495473815103/4611686018427387904, 30574267942866411492610617989187955839/85070591730234615865843651857942052864`.

## 5. Numerical values (not proof certificates)

Decimal bisection (precision 60) on the envelope recursion gives `U_4(1)≈0.409842840806091988271190232637815712926359`, `U_5(1)≈0.35353991456950792277`. Grid DP (`M=20000`) gives `U_6≈0.3103059513`, `U_8≈0.2486252235`, `U_10≈0.2069792416`, `U_20≈0.1118810523`, `U_40≈0.0580418459`, `U_60≈0.0391535932`, and `nU_n(1)≈1.1844, 1.4570, 1.6394, 1.7677, 1.8618, 1.9890, 2.0698, 2.2376, 2.3217, 2.3492` at `n=2,3,4,5,6,8,10,20,40,60`. The apparent limit near `2.40` is observed, not proved; existence of `lim nU_n(1)` is open.

## 6. Finite-volume SU(2) Wilson block-density audit

Let `S(U)=βΣ_p s_p`, `s_p=1-½Tr U_p∈[0,2]`; `B` a block of `n^4` sites; `U_B` the links touching `B`; `N_P` the plaquettes touching `U_B`; `S_B` their action; `Z_B=∫e^{-S_B}dU_B`; `ρ_B=e^{-S_B}/Z_B`.

1. A plaquette meets `U_B` iff a vertex lies in `B`. For each of six orientation pairs, the transverse coordinates have `n²` choices and the plane anchor `(n+1)²` choices; hence `N_P=6n²(n+1)²`, with `N_P≤24n^4` (equality iff `n=1`) and `2N_P≤48n^4` (equality iff `n=1`).
2. `0≤S_B≤2βN_P` and `Z_B≤1` give `ρ_B≥e^{-2βN_P}=exp(-12βn²(n+1)²)≥exp(-48βn^4)`. The older `exp(-768βn^4)` bound is valid but loose; the ratio of exponents is `768n^4/(12n²(n+1)²)=64n²/(n+1)²∈[16,64)`.
3. **Jensen direction.** Every touching plaquette contains a Haar-integrated link and `∫Tr(AUB)dU=0`, so `E[S_B]=βN_P` and Jensen gives `Z_B=E[e^{-S_B}]≥e^{-βN_P}`. This is a lower bound on `Z_B`; it yields the upper bound `ρ_B≤e^{-S_B}e^{βN_P}≤e^{βN_P}`, not a lower bound. The implication `ρ_B≥e^{-2βN_P}/e^{-βN_P}=e^{-βN_P}` reverses division and is invalid. In the exact one-plaquette system (`N_P=1`, three links fixed to `I`, one free link `U`), at `U=-I` we have `S=2β` and `ρ=e^{-2β}/Z_1(β)<e^{-β}` for all `β>0`, because `Z_1(β)=e^{-β}·2I_1(β)/β>e^{-β}`. The block-specific `exp(-6βn²(n+1)²)` lower bound is therefore not established by this argument and remains open; the valid constant from these inputs is `exp(-12βn²(n+1)²)≥exp(-48βn^4)`.
4. On `SU(2)`, with `x=½Tr U`, Weyl's formula gives `E[x^{2m}]=Catalan_m/4^m` and
`Z_1(β)=e^{-β}(2/π)∫_{-1}^{1}e^{βx}√(1-x²)dx=e^{-β}·2I_1(β)/β=e^{-β}Σ_{k≥0}β^{2k}/(4^k k!(k+1)!)>e^{-β}`; the exact one-plaquette worst-case density is `e^{-2β}/Z_1(β)=e^{-β}β/(2I_1(β))<e^{-β}`.

## 7. Reproducibility

```
python3 research/checks/minimax_floor_checks.py > research/checks/minimax_floor_checks.log 2>&1
```
Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `sys`, `time`), deterministic, reads no files; exit 0 iff `FAIL=0`; log `TOTAL PASS=60 FAIL=0`. Sections: exact `U_1,U_2(1),V^n` and symbolic `U_2(w)` (A); degree-12 polynomial, Sturm isolation, sign certificates and `U_3(1)` bracket (B); symbolic barrier identities, interval `c_n`, lower/upper bounds (C); Decimal bisection `U_3,U_4,U_5` and numerical table (D); finite-volume density constants, Jensen direction, single-plaquette series, Catalan moments (E).

## 8. Status of claims

- **Proved:** Lemma 1-2, exact `U_1(w)`, `U_2(w)`, `U_2(1)∈Q(√7)`, exact algebraic certificate for `U_3(1)` (degree-12 squarefree `P`, Sturm root isolation, sign certificate, 45-digit rational bracket), barrier theorem `U_n(1)≥1/(1+c_n)` with `c_n/n→1`, `1≤liminf nU_n(1)≤limsup nU_n(1)≤4`, finite-volume counts and the density bound `exp(-2βN_P)=exp(-12βn²(n+1)²)≥exp(-48βn^4)`, Jensen-direction erratum and one-plaquette counterexample, single-plaquette series and Catalan moments.
- **Numerical:** `U_4(1),U_5(1)` Decimal values; grid-DP values for `n≥6`; apparent growth of `nU_n(1)` toward about `2.40` (existence of the limit open).
- **Counterexample/erratum:** the claimed lower bound obtained by dividing by `Z_B≥e^{-βN_P}` is invalid; the one-plaquette system gives `ρ<e^{-β}` at `U=-I`. The block-specific `exp(-6βn²(n+1)²)` bound is open.
- **Open:** actual 4D SU(2) Wilson renormalization-group density/operator-representative floor, OPE coincident subtraction, Ward/F3, scalar/frame reconstruction, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
