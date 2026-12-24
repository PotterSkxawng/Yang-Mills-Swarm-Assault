# Sharp two-sided compression tail bound: exact optimum, boundary cases, and Wilson-slice application

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` Theorem 1 (exact two-sided-class optimum): for a self-adjoint compression model with `m I <= K <= M I`, `0 < m < M`, block norms `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b <= a`, setting `s = b/a` and `mu = m/M`,
     ```
     ||T - P T P|| <= M a^2 C(s, mu),
     C(s,mu) = s[(1+mu)s + 2 sqrt((1-mu)^2 + s^2 mu)]/(4 - s^2)   if s^2 <= 1-mu,
     C(s,mu) = s^2                                                  if s^2 >= 1-mu.
     ```
     Both branches are sharp, attained by an explicit two-state model whose `K` has spectrum exactly `{m, M}`. The interior maximizer for `s^2 < 1-mu` is `T* = [2(1+mu) + s sqrt((1-mu)^2+s^2 mu)]/(4-s^2)`, with value `C = 2 T* - (1+mu)`.
  2. `PROVED` Theorem 2 (strict domination of prior bounds): let `Phi` be the earlier `s<=t`/`s^2` two-sided compression bound (`t=sqrt(1-mu)`) and let `S(s,mu) = [s/(2-s)][1 - mu(1-s)^2]` be the positivity-shift bound. Then `C <= Phi` with equality iff `s^2 >= 1-mu` (strict iff `s^2 < 1-mu`, including equality at `mu=0`); and `C < S` for every `0<s<1`, `0<mu<1`; hence `C < s/(2-s)` strictly for all `0<mu<1`.
  3. `COUNTEREXAMPLE` (non-optimality of inherited bounds): exact rational branch-1 witness `s=2/11`, `mu=3/4` gives `C=1/24 < S=241/4840 < Phi=1/18 < orig=1/10`, with rational `T*=43/48` and explicit `K/M` eigenvalues `{3/4,1}`. Exact branch-2 witness `s=99/100`, `mu=1/10` gives `C=Phi=s^2=9801/10000<S<orig`. Thus the earlier two-sided bound is non-optimal in the `s<t` branch and the positivity-shift bound is non-optimal everywhere; the exact two-sided-class optimum left open previously is settled.
  4. `PROVED` (sharpness classification and non-improvability): the norm-only ceiling `delta_N^sharp = M c_0^3 s/(2-s)` is sharp in the class `0 <= K <= M I` (and for nonnegative multiplication operators), while the two-sided optimum `C` is sharp in the full class `m I <= K <= M I` and is attained by a two-valued multiplication weight `W in {m,M}`; hence no constant-factor improvement is possible from multiplicativity plus the range `[m,M]` alone. The relative gain of `C` over the norm-only bound vanishes as `mu -> 0` (`beta -> infinity`), quantitatively `rel_gain ~ mu(1-s)`.
  5. `NUMERICAL` (certified exact-rational interval application to the actual finite-slice 4D SU(2) Wilson `(1,1,1)` transfer operator): for every tested `beta in {1/2, 1, 3/2, 2, 3}`, `N in {2,3,4}`, `s<t` is certified and
     ```
     U_C < U_Shift < U_Phi < delta_N^sharp,    U_X := e^{3 beta} c_0^3 X(s, e^{-6 beta}).
     ```
     At `beta=2, N=4`: `delta_N^sharp in [26.1631821712, 26.1631821712]`, `U_Phi in [26.1631030902, 26.1631030902]`, `U_Shift in [26.1630314546, 26.1630314546]`, `U_C in [26.1630265177, 26.1630265177]`; gaps `U_Phi-U_C ~ 7.657e-5`, `U_Shift-U_C ~ 4.937e-6`, `delta_N^sharp-U_C ~ 1.557e-4`, relative gain `5.949e-6`. The gain is real but numerically negligible for cutoff certification and does not change any reported `T_cert`.
  6. `COUNTEREXAMPLE`/audit (`O(864)`): the label `O(864)` is not a proved ceiling; exact outward-rounded scan over `beta in {1/2,1,2}`, `N=1..9` has no interval containing 864 (nearest is `869.994572` at `beta=2,N=9`). The exact norm-only constant replaces it, and it is not sharp for the actual Wilson slice at any finite `(beta,N)` (strict non-attainment and strict quantitative improvement `U_C<delta_N^sharp`).
- **Scope.** Theorems 1-2 and all sharpness/counterexample statements are exact finite-dimensional/spectral-algebra or abstract bounded-operator statements. The application is to the finite-spatial-volume `(1,1,1)` lattice Wilson transfer slice at finite coupling `beta>0` and finite character cutoff `N`. It is not a thermodynamic or continuum-limit theorem. The actual 4D SU(2) Wilson tuned-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, and the mass gap remain `OPEN`; the exact Wilson-specific sharp constant using the full commutator/Fourier structure remains `OPEN`.
- **Constants.** `c=1/8192`; `delta=exp(c)-1=1.220777633837710765...e-4`; `M=e^{3 beta}`; `m=e^{-3 beta}`; `mu=e^{-6 beta}`; `t=sqrt(1-mu)`; `r_N=I_{N+2}(beta)/I_1(beta)`; `s=sqrt(r_N)`; `a=c_0^{3/2}`, `b=sqrt(c_{N+1}c_0^2)=a s`, `c_n=2I_{n+1}(beta)/beta`; `delta_N^sharp=e^{3 beta}c_0^3 s/(2-s)`; `C,Phi,S` as above.
- **Files.** `REPORT.md` (this report), `checks.py` (deterministic pure-stdlib exact-rational interval checker), `checks.log` (complete run, **413 PASS / 0 FAIL**, `PASS_CHECKS True`, exit 0).
- **One-line public summary.** The exact optimum of the two-sided compression tail bound is a sharp explicit piecewise constant that strictly improves both the earlier two-sided bound and the positivity-shift bound, is attained by a two-valued multiplication weight, and lowers the finite Wilson-slice truncation tail by a certified though numerically tiny amount.
- **Opening exploited -> result -> ledger change.** Opening exploited: the sharp two-block compression theorem and its two-state extremizer, the earlier two-sided compression bound with its exact two-sided-class optimum explicitly left open, and the positivity-shift Wilson-specific bound. Result: exact sharp two-sided optimum `C(s,mu)` with explicit attaining witness, strict domination of both inherited bounds, boundary-case and non-improvability classification, and certified sharper Wilson-slice ceiling `U_C` on the canonical grid. Ledger change: the "sharp norm-only tails vs Wilson-specific tail improvement" item moves from partially decided with the two-sided-class optimum open to **two-sided-class optimum PROVED and sharp**, both inherited Wilson-specific bounds strictly superseded, norm-only sharpness classification complete, exact Wilson sharp constant and actual tuned-box criterion remaining `OPEN`.
- **Relation to prior erratum.** This report confirms the prior erratum that `O(864)` is unsourced and replaces it by exact certified constants; it adds the exact two-sided optimum and the strict comparison of all three explicit ceilings (`C < S < Phi < delta_N^sharp` on the actual Wilson grid).

---

## 1. Setup and target dictionary

Let `H` be a complex Hilbert space with orthogonal decomposition `H = H_P + H_Q`, `P` the orthogonal projection onto `H_P`, and `D = D_P + D_Q >= 0` a bounded self-adjoint operator block-diagonal with respect to `P` such that

```
||D_P^{1/2}|| <= a,    ||D_Q^{1/2}|| <= b,    0 < b <= a.
```

Let `K` be bounded self-adjoint with two-sided spectral bounds

```
m I <= K <= M I,    0 < m < M.
```

Put

```
T = D^{1/2} K D^{1/2},    B = P T P,    s = b/a in (0,1],    mu = m/M in (0,1).
```

The compression error `T - B` has the block form

```
T - B = [[ 0,                          D_P^{1/2} K_{PQ} D_Q^{1/2} ],
         [ D_Q^{1/2} K_{QP} D_P^{1/2}, D_Q^{1/2} K_{QQ} D_Q^{1/2} ]].
```

For the 4D SU(2) Wilson `(1,1,1)` spatial slice,
`T = D^{1/2} K D^{1/2}` with `K` the multiplication operator given by
`K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`.
Because `e^{-beta} <= omega <= e^{beta}`, one has `m I <= K <= M I` with
`m=e^{-3 beta}`, `M=e^{3 beta}`, so `mu=e^{-6 beta}`. In the link-representation
basis `D` is diagonal with `c_n(beta)=2 I_{n+1}(beta)/beta`, the cutoff `P_N`
retains `n_i <= N`, and `a=c_0^{3/2}`, `b=sqrt(c_{N+1}c_0^2)=a sqrt(r_N)`
with `r_N=c_{N+1}/c_0=I_{N+2}(beta)/I_1(beta)`, hence `s=sqrt(r_N)`.

The sharp norm-only compression theorem for `0 <= K <= M I` gives

```
||T - B|| <= M a^2 s/(2-s) =: M a^2 F0(s),    F0(s)=s/(2-s),
```

and in the Wilson slice `delta_N^sharp = e^{3 beta} c_0^3 F0(s)`.

The earlier two-sided compression bound for `m I <= K <= M I` is

```
||T - B|| <= M a^2 Phi(s,mu),
Phi(s,mu) = s(1-mu)/(2t - s)   if s <= t,      Phi(s,mu) = s^2   if s >= t,
t = sqrt(1-mu).
```

The earlier positivity-shift bound is

```
||T - B|| <= M a^2 S(s,mu),    S(s,mu) = F0(s)[1 - mu(1-s)^2].
```

The present report determines the exact optimum of `||T-B||/(M a^2)` over the
full two-sided class `m I <= K <= M I`; that optimum is denoted `C(s,mu)`.

---

## 2. Theorem 1: exact two-sided optimum

**Theorem 1 (`PROVED`).** In the setting of Section 1, with `s=b/a in (0,1]` and
`mu=m/M in (0,1)`, define

```
C(s,mu) = s[(1+mu)s + 2 sqrt((1-mu)^2 + s^2 mu)]/(4 - s^2),   if s^2 <= 1-mu,
C(s,mu) = s^2,                                                  if s^2 >= 1-mu.
```

Then

```
||T - P T P|| <= M a^2 C(s,mu).
```

The constant is sharp: there exist a two-dimensional Hilbert space, a rank-one
projection `P`, a positive block operator `D`, and a bounded self-adjoint `K`
with `m I <= K <= M I` (spectrum exactly `{m,M}`) for which equality holds.
Moreover:

- if `s^2 <= 1-mu`, equality is attained with interior parameter
  ```
  T* = [2(1+mu) + s sqrt((1-mu)^2 + s^2 mu)]/(4 - s^2) in [mu,1]
  ```
  and `C(s,mu)=2T*-(1+mu)`;
- if `s^2 >= 1-mu`, equality is attained with `T*=1`, `K=diag(m,M)` and
  `D=diag(a^2,b^2)`, giving `||T-B||=M b^2 = M a^2 s^2`.

### Proof

**Step 1: scalar reduction.** Let `x=(u,v)` be a unit vector with `u in H_P`,
`v in H_Q`. Since `T-B` is self-adjoint, it suffices to bound
`|<x,(T-B)x>|`. If `v=0` the quadratic form vanishes. Otherwise put
`w = D_Q^{1/2} v`, `r=||w||`. If `r=0` the quadratic form again vanishes, so
assume `r>0`. Define `w_hat=w/r in H_Q` and
`d = <w_hat, K w_hat> in [m,M]`.

For any unit `y in H_P`, the compression
`A = [[<y,Ky>, <y,K w_hat>],[<w_hat,Ky>, d]]` of `K` to
`span{y,w_hat}` satisfies `m I <= A <= M I`. Applying the same
positive-semidefinite conditions to `A-mI >= 0` and `MI-A >= 0` gives

```
|<y, K w_hat>|^2 <= min{(<y,Ky>-m)(d-m), (M-<y,Ky>)(M-d)}.
```

Maximising the right side over `<y,Ky> in [m,M]` yields

```
|<y,K w_hat>|^2 <= (d-m)(M-d)
```

(the two factors are equal when `<y,Ky> = m+M-d`). Taking the supremum over unit
`y in H_P` gives

```
||P K w_hat|| <= sqrt((d-m)(M-d)).
```

Set `zeta = r/b`. Since `r = ||D_Q^{1/2}v|| <= b||v||`, we have
`0 < zeta <= ||v|| <= 1` and `||u|| <= sqrt(1-||v||^2) <= sqrt(1-zeta^2)`.
Also `||D_P^{1/2}u|| <= a||u||`. Therefore

```
|<x,(T-B)x>|
  = |2 Re <D_P^{1/2}u, K D_Q^{1/2} v> + <w, K w>|
  <= 2 ||D_P^{1/2}u|| r ||P K w_hat|| + r^2 d
  <= 2 a b zeta sqrt(1-zeta^2) sqrt((d-m)(M-d)) + b^2 zeta^2 d.
```

Write `d = M T'` with `T' in [mu,1]` and `b = a s`. Then

```
|<x,(T-B)x>| / (M a^2) <= 2 s zeta sqrt(1-zeta^2) sqrt((T'-mu)(1-T'))
                            + s^2 zeta^2 T' =: G(zeta,T').
```

**Step 2: optimisation over `zeta`.** For fixed `T' in [mu,1]`, put
`A = s sqrt((T'-mu)(1-T'))` and `B = s^2 T'`. The maximum of
`2A zeta sqrt(1-zeta^2) + B zeta^2` over `zeta in [0,1]` equals the largest
eigenvalue of `[[0,A],[A,B]]`, namely

```
lambda(T') = [s^2 T' + sqrt(s^4 T'^2 + 4 s^2 (T'-mu)(1-T'))]/2
           = (s/2)[ s T' + sqrt(h(T')) ],
h(T') = s^2 T'^2 + 4(T'-mu)(1-T')
      = (s^2-4)T'^2 + 4(1+mu)T' - 4 mu.
```

Equivalently, `lambda(T')` is the maximum eigenvalue of `[[0,A],[A,B]]`; the
maximising `zeta` is `sqrt((1+B/sqrt(B^2+4A^2))/2)`.

**Step 3: optimisation over `T'`.** Differentiating
`g(T') = s T' + sqrt(h(T'))` gives the interior critical-point equation

```
s + h'(T')/(2 sqrt(h(T'))) = 0,    h'(T') = 2(s^2-4)T' + 4(1+mu).
```

Squaring and simplifying yields the quadratic

```
(4-s^2)T'^2 - 4(1+mu)T' + [(1+mu)^2 + s^2 mu] = 0,
```

whose roots are

```
T'_{+-} = [2(1+mu) +/- s sqrt((1-mu)^2 + s^2 mu)]/(4-s^2).
```

The sign condition `h'(T')<0` selects the plus root

```
T* = [2(1+mu) + s sqrt((1-mu)^2 + s^2 mu)]/(4-s^2).
```

One checks `T* <= 1` iff `s^2 <= 1-mu` (with equality at `s^2=1-mu`) and
`T* >= mu` throughout `[0,1]^2`. Hence:

- If `s^2 <= 1-mu`, `lambda` attains its global maximum at `T* in [mu,1]`.
  Using `h'(T*) = -2s sqrt(h(T*))` gives `sqrt(h(T*)) = [2(4-s^2)T* - 4(1+mu)]/(2s)`
  and therefore `lambda(T*) = 2T* - (1+mu)`. Substituting `T*` yields
  ```
  lambda(T*) = [(1+mu)s^2 + 2s sqrt((1-mu)^2+s^2 mu)]/(4-s^2)
             = s[(1+mu)s + 2 sqrt((1-mu)^2+s^2 mu)]/(4-s^2) = C(s,mu).
  ```
  Concavity/sign analysis of `g` gives that this interior point is the global
  maximum on `[mu,1]`; endpoints give `lambda(1)=s^2` and `lambda(mu)=s^2 mu`.
- If `s^2 >= 1-mu`, the critical point `T*` lies at or above 1, and `lambda`
  is increasing on `[mu,1]`; the maximum is at `T'=1`, with value `lambda(1)=s^2`.
  This is `C(s,mu)` in the second branch.

This proves the upper bound.

**Step 4: sharpness.** Let `H=C^2`, `P=diag(1,0)`, `D=diag(a^2,b^2)`
(so `D_P=a^2`, `D_Q=b^2`), and choose `T = T*` according to the branch above.
Set

```
d = M T,    alpha = M(1+mu-T),    c = M sqrt((T-mu)(1-T)),
K = [[alpha, c],[c, d]].
```

Then `tr(K) = M(1+mu) = M+m` and
`det(K) = M^2[(1+mu-T)T - (T-mu)(1-T)] = M^2 mu = mM`, so the eigenvalues of
`K` are exactly `m` and `M`; hence `m I <= K <= M I`. The compression error is

```
T_model - B = [[0, a b c],[a b c, b^2 d]],
```

whose norm is the largest eigenvalue

```
(b^2 d + sqrt(b^4 d^2 + 4 a^2 b^2 c^2))/2
  = M a^2 [s^2 T + sqrt(s^4 T^2 + 4 s^2(T-mu)(1-T))]/2
  = M a^2 lambda(T) = M a^2 C(s,mu).
```

Thus equality holds. For `s^2 >= 1-mu`, `T=1` gives `c=0`, `alpha=m`, `d=M`,
`K=diag(m,M)`, and norm `M b^2=M a^2 s^2`. QED.

**Remark (multiplicativity).** For `T=T*`, `K` has eigenvalues `m` and `M`.
Hence, after an orthonormal change of basis, `K` is multiplication by a
two-valued function `W in {m,M}` on a two-point probability space; in that
basis `P` is a rank-one projection and `D` remains block-diagonal with block
norms `a` and `b`. Thus the sharp constant `C(s,mu)` is already optimal within
the class of multiplication weights with range `[m,M]`; multiplicativity alone
cannot lower it.

---

## 3. Exact rational witnesses and sharpness boundary

### 3.1 Branch-1 exact witness (`s^2 < 1-mu`)

Choose `s=2/11`, `mu=3/4`, so `1-mu=1/4`, `t=1/2`, and
`D0 := (1-mu)^2+s^2 mu = 1/16 + (4/121)(3/4) = 169/1936 = (13/44)^2`.
Then

```
T* = [2(7/4) + (2/11)(13/44)]/(4-4/121) = 43/48 in (3/4,1),
C = s[(7/4)(2/11)+2(13/44)]/(480/121) = 1/24.
```

The exact optimiser formula gives `2T*-(1+mu)=43/24-7/4=1/24`. The normalised
matrix `K/M = [[41/48, sqrt(35)/48],[sqrt(35)/48, 43/48]]` has trace `7/4` and
determinant `3/4`, hence eigenvalues `1` and `3/4` (i.e. `K` has eigenvalues
`M` and `m`). The matrix `T_model-B` has trace `43/1452` and determinant
`-35/69696`; `lambda=1/24` satisfies its characteristic polynomial exactly,
with the other eigenvalue negative. Meanwhile

```
Phi(2/11,3/4) = 1/18,    S(2/11,3/4) = 241/4840,    F0(2/11) = 1/10,
```

and

```
C = 1/24 < S = 241/4840 < Phi = 1/18 < F0 = 1/10
```

exactly. The gaps are `59/7260`, `251/43560`, `2/45`.

### 3.2 Branch-2 exact witness (`s^2 > 1-mu`)

Choose `s=99/100`, `mu=1/10`, so `s^2=9801/10000 > 9/10=1-mu`. Then
`C=Phi=s^2=9801/10000`, while

```
S - s^2 = s(1-mu)(1-s)^2/(2-s) = 891/10100000 > 0,
```

and `S < F0`; for `K=diag(m,M)` the model has `T-B=diag(0,M b^2)` and attains
`M a^2 s^2`.

### 3.3 Boundary `s^2=1-mu`

At `s=t=sqrt(1-mu)`, the two branches of `C` coincide (`C=s^2=Phi`), the
interior maximiser hits `T*=1`, and the off-diagonal `c` vanishes in the
attaining model. For example `t=s=1/2`, `mu=3/4` gives `C=Phi=1/4<S<F0`.
Below the boundary `C` is strictly below `Phi`; continuity holds because
`lambda(T')` depends continuously on `(s,mu)` and the maximiser converges to 1.

---

## 4. Theorem 2: strict domination of the inherited bounds

**Theorem 2 (`PROVED`).** Let `0<s<1`, `0<mu<1`, `t=sqrt(1-mu)`.

1. `C(s,mu) <= Phi(s,mu)`, with equality if `s^2 >= 1-mu`, and strict
   inequality if `s^2 < 1-mu`.
2. `C(s,mu) < S(s,mu) = [s/(2-s)][1-mu(1-s)^2]`.
3. Consequently `C(s,mu) < F0(s)=s/(2-s)`.

### Proof

**(1)** In Section 2 we proved that `Phi(s,mu)` is an upper bound for the same
class and `C(s,mu)` is its exact supremum; hence `C<=Phi`. For `s^2 >= 1-mu`,
both equal `s^2`, so equality holds. For `s^2 < 1-mu`, equality in the
derivation of `Phi` would require, in addition to equality in the scalar
reduction, both `(1-zeta^2)(1-T')=(1-eta)^2` (with `eta=zeta sqrt(T')`) and
`1-mu/T'=1-mu`. For `0<mu<1`, the second forces `T'=1`; then the first forces
`zeta=1` and `eta=1`, giving `G= s^2`, whereas the interior maximum is
`lambda(T*)=Phi>s^2` when `t>s` (since `Phi-s^2 = s(t-s)^2/(2t-s)>0`).
Contradiction. Hence `C<Phi`.

**(2)** The inequality `C<S` can also be checked directly. For `s^2>=1-mu`,
`C=s^2` and

```
S - s^2 = [s/(2-s)][1-mu(1-s)^2 - s(2-s)]
        = [s/(2-s)](1-s)^2(1-mu) > 0.
```

For `s^2<1-mu`, put `D=(1-mu)^2+s^2 mu`. Then

```
S - C = [s/((2-s)(2+s))] * { (2+s)(1-mu(1-s)^2) - (1+mu)s - 2 sqrt(D) }.
```

The bracket equals `2 - mu(2-2s+s^3) - 2 sqrt(D) = 2(1 - mu f - sqrt(D))` with
`f=1-s+s^3/2`. Since `s^2<1-mu`, we have `mu f < mu <1`; moreover, putting
`E=(1-mu f)^2 - D`, direct expansion gives

```
E = mu [ (1-f)(2 - mu(1+f)) - s^2 ].
```

The bracket is decreasing in `mu` (as `1-f>0` and `1+f>0`), so for
`mu < 1-s^2` it is at least its value at `mu=1-s^2`:

```
(1-f)[2-(1-s^2)(1+f)] - s^2
  = [s^3/4](1-s)(s^4+s^3-4s^2+8) > 0
```

for `0<s<1` (the quartic factor `Q(s)=s^4+s^3-4s^2+8` has `Q(1)=6>0` and
`Q'(s)=s(4s^2+3s-8)<0` on `(0,1)`, so `Q(s)>=Q(1)=6>0`). Thus `E>0`, so
`1-mu f > sqrt(D)` and the bracket is positive; hence `S-C>0`.

**(3)** Follows from (2) and `S<F0` for `0<mu<1`, `0<s<1` (since
`1-mu(1-s)^2<1`).

---

## 5. Application to the actual Wilson slice and certified numerics

For the 4D SU(2) Wilson `(1,1,1)` slice, the Theorem 1 bound reads

```
||T - P_N T P_N|| <= U_C(beta,N) := e^{3 beta} c_0(beta)^3 C(s_N(beta), e^{-6 beta}),
```

with `s_N = sqrt(I_{N+2}(beta)/I_1(beta))`. On the canonical grid
`beta in {1/2, 1, 3/2, 2, 3}`, `N in {2,3,4}`, all 15 rows certify
`s^2 < 1 - mu = 1 - e^{-6 beta}` and the strict chain

```
U_C < U_Shift < U_Phi < delta_N^sharp.
```

Selected certified intervals (all are outward-rounded rational enclosures; decimals shown for readability):

| `beta` | `N` | `s` | `delta_N^sharp` | `U_Phi` | `U_Shift` | `U_C` |
|---:|---:|---:|---:|---:|---:|---:|
| 1/2 | 4 | 1.151783e-3 | 2.834900e-3 | 2.763470e-3 | 2.694084e-3 | 2.693921e-3 |
| 1 | 4 | 6.308069e-3 | 9.177492e-2 | 9.166146e-2 | 9.155029e-2 | 9.154887e-2 |
| 3/2 | 4 | 1.651575e-2 | 1.680749e+0 | 1.680646e+0 | 1.680548e+0 | 1.680545e+0 |
| 2 | 4 | 3.171743e-2 | 2.616318e+1 | 2.616310e+1 | 2.616303e+1 | 2.616303e+1 |
| 3 | 4 | 7.405968e-2 | 5.704506e+3 | 5.704506e+3 | 5.704506e+3 | 5.704506e+3 |

Full precision at `beta=2, N=4`:

```
r_N  in [0.00100599540295, 0.00100599540295]
s    in [0.0317174305855, 0.0317174305855]
mu   in [6.14421235333e-6, 6.14421235333e-6]
C    in [0.0161141709939, 0.0161141709939]
Phi  in [0.0161142181560, 0.0161142181560]
Shift in [0.0161141740347, 0.0161141740347]
orig in [0.0161142668631, 0.0161142668631]
delta_N^sharp in [26.1631821712, 26.1631821712]
U_C    in [26.1630265177, 26.1630265177]
U_Phi  in [26.1631030902, 26.1631030902]
U_Shift in [26.1630314546, 26.1630314546]
```

Gaps: `U_Phi - U_C ~ 7.657250808e-5`, `U_Shift - U_C ~ 4.936928657e-6`,
`delta_N^sharp - U_C ~ 1.556535015e-4`, relative gain of `U_C` over
`delta_N^sharp` is `5.9493337e-6`. Thus the sharp two-sided bound improves on
the inherited two-sided bound by roughly a factor `2` in relative gain and on
the positivity-shift bound by a factor `~1/(1-s)` in the leading small-`mu`
term, but the absolute gain is still `O(10^{-4})` at the crossover coupling and
does not change any certified cutoff threshold (`T_cert`). A numerically
decisive Wilson-specific tail bound must use the full commutator/Fourier
structure of `K`, not only its spectral range `[m,M]`.

---

## 6. Boundary cases, counterexamples, and neighbouring assumptions

1. **Sharpness of the norm-only ceiling is confined to `m=0` / `0<=K<=MI`.**
   The exact norm-only constant `M a^2 s/(2-s)` is attained by the two-state
   model with `K` having spectrum `{0,M}` (a rank-one projection, or
   multiplication by an indicator function), as certified previously. For the
   actual Wilson slice `m=e^{-3 beta}>0`, Theorem 1 gives the strictly smaller
   constant `M a^2 C(s,mu)<M a^2 s/(2-s)`. Hence the norm-only ceiling is not
   sharp for Wilson at any finite `(beta,N)`; the correct Wilson-slice upper
   bound from the two-sided range is `U_C`, and the `O(864)` label is an
   unsourced placeholder (no exact 864 ratio occurs in the scan; nearest is
   `869.994572` at `beta=2,N=9`).
2. **Sharpness in the two-sided/multiplication class.** The constant `C(s,mu)`
   is attained by an admissible `K` with spectrum `{m,M}` (Section 2). By
   diagonalising `K`, this witness is multiplication by a two-valued function
   `W in {m,M}`; hence no sharper bound follows from multiplicativity or
   positivity of the weight once only the range `[m,M]` is retained. The strict
   improvement `C<Phi` and `C<S` is therefore genuinely the optimal use of
   two-sided boundedness, not a lossy estimate.
3. **Non-uniformity as `mu -> 0` (`beta -> infinity`).** For fixed `s in (0,1)`
   and `mu -> 0`, expanding `C` and `Phi` gives
   ```
   C(s,mu)  = F0(s)[1 - mu(1-s) + O(mu^2)],
   Phi(s,mu)= F0(s)[1 - mu(1-s)/(2-s) + O(mu^2)],
   S(s,mu)  = F0(s)[1 - mu(1-s)^2 + O(mu^2)].
   ```
   All relative gains vanish linearly in `mu=e^{-6 beta}`; the sharp gain of
   `C` is `mu(1-s)`, larger than `Phi`'s by factor `2-s` and larger than `S`'s
   by factor `1/(1-s)`. Thus no constant-factor Wilson-specific improvement
   exists from `[m,M]` alone along weak-coupling tuning. The certified run
   checks this numerically: at `s=1/10`, relative gain drops from
   `8.9995e-3` at `mu=1/100` to `9.0e-5` at `mu=1/10000`.
4. **Small-`s` and small-`mu` asymptotics.** As `s -> 0` at fixed `mu`,
   `C ~ s(1-mu)/2`, `Phi ~ s sqrt(1-mu)/2`, and `S ~ s(1-mu)/2`; thus
   `C/Phi -> sqrt(1-mu) < 1` while `C` and `S` share the same leading term
   (their difference is higher order). This explains why the two inherited
   bounds are loosest relative to `C` when `mu` is O(1) and `s` is small.
5. **Branch `s^2 >= 1-mu`.** Here `Phi` is already sharp (`Phi=C=s^2`,
   attained at `T'=1`, `K=diag(m,M)`), whereas `S` remains strictly larger:
   `S-C = [s/(2-s)](1-s)^2(1-mu)>0`. Thus the exact optimum `C` is the unique
   bound among the three that is sharp across the whole `(s,mu)` square, while
   the positivity-shift bound `S` is never optimal in the interior.
6. **Boundary `mu -> 1` (`beta -> 0`) and `s^2=1-mu`.** At `mu=1`,
   `C=Phi=S=s^2`, which is the exact norm of `M(D-PDP)` when `K=MI`; indeed if
   `m=M` then `K=MI` and `||T-B||=M b^2`. At the branch boundary `s=t`, both
   formulas for `C` equal `s^2`; the maximiser hits `T*=1` and `c=0`.
7. **What remains OPEN.** The exact sharp constant for the actual Wilson `K`
   (not merely using `mI<=K<=MI`) is not determined here. It requires the
   Fourier/representation-shift structure of the product
   `omega([U,V]) omega([V,W]) omega([W,U])` beyond its spectral range. Also
   open: actual 4D SU(2) Wilson tuned-box `X_N(s)<=1/8192`, `(B_tun)`, `(P)`,
   Smith `E`, and the mass gap. No finite-slice or abstract-class result here is
   upgraded to those targets.

---

## 7. Ledger change and open items

- **Opening exploited.** Sharp two-block compression theorem and its two-state
  extremizer; the earlier two-sided compression bound leaving the exact
  two-sided-class optimum open; the positivity-shift bound for the Wilson
  slice.
- **Result.** Exact sharp two-sided optimum `C(s,mu)` with explicit attaining
  witness; strict domination `C<Phi` for `s<t`, `C<=Phi` with equality iff
  `s>=t`, and `C<S` everywhere; exact rational non-optimality witnesses for
  both inherited bounds; sharpness classification showing no improvement from
  multiplicativity/range alone; certified sharper Wilson-slice ceiling `U_C`
  on the canonical grid and numerical non-impact at the crossover coupling;
  boundary/counterexample classification and `O(864)` audit.
- **Ledger change.** The sharp norm-only tails vs Wilson-specific tail
  improvement item moves from partially decided with the exact two-sided-class
  optimum open to: two-sided-class optimum **PROVED and sharp**, both prior
  explicit Wilson-specific ceilings strictly superseded by `C`, norm-only
  sharpness classification complete (`sharp for 0<=K<=MI` and nonnegative
  multiplication; not sharp for Wilson), `O(864)` unsupported/retired. Exact
  Wilson sharp constant and actual tuned-box targets remain `OPEN`.
- **Next steps.** (i) Use the commutator/Fourier structure of the Wilson weight
  to beat `C` (and hence `U_C`) by a numerically meaningful factor; (ii)
  determine the sharp constant in the section-resolved/centre-symmetry classes
  using the same two-sided feasibility reduction; (iii) feed `U_C` to finite-box
  cutoff tables where only range data were previously used.

---

## 8. Reproducibility and credits

Run `python3 checks.py`; it uses only the Python 3 standard library, reads no
external files, is deterministic, and exits 0 with `PASS_CHECKS True`. The
complete log is `checks.log` (**413 PASS / 0 FAIL**), covering: exact constants
and interval self-tests; exact rational branch-1 and branch-2 witnesses;
rational-grid orderings and exact positivity factor; certified actual-slice
intervals at all 15 canonical `(beta,N)` points; selected `beta=2,N=4` values
and gaps; boundary/continuity checks; `O(864)` scan and non-uniformity check.

Credit and lineage: the sharp two-block compression inequality and its
two-state extremizer, the `(1,1,1)` Wilson slice operator and character-cutoff
convention, the earlier two-sided compression bound `Phi`, and the
positivity-shift bound `S` are prior internal campaign results (used read-only
and audited here). All new proofs, sharpness witnesses, comparison theorems,
counterexamples, tables, and interval code in this report are original for this
work. No external files, third-party packages, network resources, or
unlicensed material were used; no public repository files were modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
