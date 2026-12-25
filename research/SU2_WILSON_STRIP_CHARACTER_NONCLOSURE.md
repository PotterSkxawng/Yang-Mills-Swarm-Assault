# Exact Character Series, All-Spin Effective-Action Tower, and Finite-Coupling Nonclosure for 2D SU(2) Wilson Strips

## Integrator card

- **Claims / labels:** `PROVED` (exact finite model-class theorems and exact rational algebra/computer-assisted series): (i) exact fusion transfer operator `K_x` on SU(2) class functions, diagonal in the character basis with eigenvalues `lambda_k=c_k/(k+1)=I_{k+1}(2x)/x`, and exact strip character law `W_n=K_x^{n-1}w_x=sum_k c_k^n/(k+1)^{n-1} chi_{k/2}`; (ii) exact all-spin effective-action tower `S_n=-log(W_n/b_0^{(n)})=sum_{j>=1} a_j^{(n)}(x) chi_{j/2}` with certified nonzero leading rational coefficient at order `x^{n j}` for every listed `(n,j)` (table below; `n=2, j=1..12`, `n=3, j=1..8`, `n=4, j=1..6`); (iii) **all-J finite-coupling nonclosure theorem**: for every `n>=2` and every fixed `x>0`, no finite character coupling set `{chi_1/2,...,chi_{J/2}}` (any `J`, any real/complex couplings and overall normalisation) represents `W_n`; (iv) explicit exact multi-coupling matching for `J=1..4`: matching spins `1..J` leaves a nonzero exact residual at spin `J+1` equal at leading order to minus the effective-action coefficient `a_{J+1}^{(2)}`. `OPEN`: actual 4D SU(2) Wilson theory, its mass gap, `(H2)`/`(BL)` and 4D RG closure; all results here are 2D SU(2) model-class statements.
- **Scope:** 2D SU(2) Wilson lattice strips in the class-function (character) sector, exact for fixed real `x>0` in the analytic-growth theorem and as exact formal power series in `x` for the rational tables. This is a lower-dimensional exact decimation/tensor-network testbed, not a 4D Wilson theorem.
- **Constants:** single-coupling leading mismatch `D_n=2^{-(2n-1)}((2/3)^{n-1}-1)` and spin-`3/2` residual `2^{-(3n-2)}(3^{-n}-1/3)` reproduced for `n=2..6`; `n=2` effective-action series `a_1=-x^2/2+x^4/6-7x^6/72+x^8/15-143x^10/2880+1573x^12/40320+...`, `a_2=x^4/24-x^6/24+3x^8/80-143x^10/4320+1573x^12/53760+...`, `a_3=-x^6/144+x^8/90-143x^10/10800+143x^12/10080+...`, `a_4=x^8/720-13x^10/4320+143x^12/32256+...`; leading `n=2` coefficients through `j=12`: `-1/2, 1/24, -1/144, 1/720, -13/43200, 11/161280, -647/40642560, 1133/298598400, -43213/47029248000, 777013/3448811520000, -2540291/45524312064000, 31489807/2259661307904000`; two-coupling `y(x)=x^2/2-x^4/6+7x^6/72-x^8/15+419x^10/8640+...`, `z(x)=-x^4/24+x^6/24-49x^8/1440+19x^10/720+...`; residuals `J=1: -x^4/24`, `J=2: +x^6/144`, `J=3: -x^8/720`, `J=4: +13x^10/43200`.
- **Files:** `checks.py` -> `checks.log` (70 PASS / 0 FAIL, pure Python 3 stdlib, exact `Fraction`), `tables/transfer_characters.csv`, `tables/effective_action_n2.csv`, `tables/leading_coefficients.csv`, `certificate.json`.
- **One-line public summary:** We solve the 2D SU(2) Wilson-strip character/transfer series, show its effective action generates a nonzero higher-spin coupling at every spin, and prove that no finite multi-coupling exponential closure can reproduce a decimated strip.
- **Opening exploited -> result -> ledger change:** Earlier two-plaquette and `n`-plaquette strip analyses left open the full character/effective-action tower and whether a finite multi-coupling family restores Wilson closure. Result: exact transfer/character series, exact leading tower table, explicit multi-coupling matching and residuals, and an all-`J` nonclosure proof via entire growth order. The strip transfer/character, nonclosure, and multi-loop-coupling ledger item moves from `OPEN` to `PROVED` in the 2D SU(2) model class; the actual 4D SU(2) Wilson target remains `OPEN`.

---

## 1. Exact strip character series and fusion transfer operator (PROVED)

Let `x>0` and `w_x(g)=exp(x chi_{1/2}(g))` with normalised Haar measure on `SU(2)`. The character expansion is

```
w_x(g) = sum_{k>=0} c_k(x) chi_{k/2}(g),
c_k(x) = (k+1) I_{k+1}(2x)/x = (k+1) sum_{m>=0} x^{k+2m}/(m! (k+1+m)!),
```

with every coefficient positive for `x>0`. Exact initial series:

```
c_0 = 1 + x^2/2 + x^4/12 + x^6/144 + ...
c_1 = x + x^3/3 + x^5/24 + ...
c_2 = x^2/2 + x^4/8 + x^6/80 + ...
```

The fusion convolution `(K_x f)(V)=int w_x(U) f(U^{-1}V) dU` is diagonal on class functions `chi_{k/2}` with eigenvalues

```
lambda_k(x) = c_k(x)/(k+1) = I_{k+1}(2x)/x,
lambda_0=c_0=1+x^2/2+x^4/12+...,
lambda_1=x/2+x^3/6+x^5/48+...
```

and `W_n=K_x^{n-1}w_x` is the exact `n`-plaquette 2D SU(2) Wilson-strip weight:

```
W_n(V;x) = sum_{k>=0} b_k^{(n)}(x) chi_{k/2}(V),
b_k^{(n)}(x) = c_k(x)^n/(k+1)^{n-1} = c_k(x) lambda_k(x)^{n-1} > 0.
```

The open-strip partition function is `int W_n dV = b_0^{(n)}=c_0(x)^n`. All checks (Peter-Weyl `sum_k c_k^2=c_0(2x)`, transfer powers `W_n=K_x^{n-1}w_x`, positivity, and partition normalisation) pass in exact rational arithmetic through degree 24.

---

## 2. Exact effective-action tower and leading non-Wilson couplings (PROVED)

Define the normalised strip weight and its exact effective action

```
W_n(V;x)/b_0^{(n)}(x) = 1 + sum_{k>=1} q_k^{(n)}(x) chi_{k/2}(V),
q_k^{(n)} = (c_k/c_0)^n/(k+1)^{n-1},
S_n = -log(W_n/b_0^{(n)}) = s_0^{(n)}(x) + sum_{j>=1} a_j^{(n)}(x) chi_{j/2}(V).
```

The scalar `s_0^{(n)}` is the holonomy-independent normalisation term; the nonconstant part is the effective action modulo constants. Using the exact SU(2) character product `chi_{a/2} chi_{b/2} = sum_{r=|a-b|/2}^{(a+b)/2} chi_{r/2}`, expansion of `-log(1+A)` in exact `Fraction` arithmetic certifies `exp(-S_n)=W_n/b_0^{(n)}` through degree 24 and yields:

**Theorem 1 (all-spin tower).** For every `n>=2` and every `j>=1`, the coefficient `a_j^{(n)}(x)` of `chi_{j/2}` in `S_n` has first nonzero term at order `x^{n j}`; in particular it is nonzero for every `j`, so exact strip decimation generates a nonzero coupling for every higher spin. For `n=2`, the exact leading coefficients `a_j^{(2)}=A_j x^{2j}+O(x^{2j+2})` for `j=1..12` are:

| `j` | spin `j/2` | `A_j` | order |
|---:|---:|---:|---:|
| 1 | 1/2 | `-1/2` | `x^2` |
| 2 | 1 | `1/24` | `x^4` |
| 3 | 3/2 | `-1/144` | `x^6` |
| 4 | 2 | `1/720` | `x^8` |
| 5 | 5/2 | `-13/43200` | `x^10` |
| 6 | 3 | `11/161280` | `x^12` |
| 7 | 7/2 | `-647/40642560` | `x^14` |
| 8 | 4 | `1133/298598400` | `x^16` |
| 9 | 9/2 | `-43213/47029248000` | `x^18` |
| 10 | 5 | `777013/3448811520000` | `x^20` |
| 11 | 11/2 | `-2540291/45524312064000` | `x^22` |
| 12 | 6 | `31489807/2259661307904000` | `x^24` |

The signs alternate `(-1)^j` through `j=12`. For `n=3`, the first leading coefficients are `-1/4, 5/288, -7/3456, 569/2073600, -827/20736000, 21227/3511517184, -1544693/1638708019200, 569089951/3792438558720000` at orders `x^{3j}` (`j=1..8`); for `n=4`: `-1/8, 19/3456, -31/82944, 43339/1492992000, -215857/89579520000, 1106586611/5309413982208000` at orders `x^{4j}` (`j=1..6`). Full exact tables are in `tables/leading_coefficients.csv` and `tables/effective_action_n2.csv`.

For `n=2`, the exact effective-action series begin

```
a_1 = -x^2/2 + x^4/6 - 7x^6/72 + x^8/15 - 143x^10/2880 + 1573x^12/40320 + ...
a_2 = x^4/24 - x^6/24 + 3x^8/80 - 143x^10/4320 + 1573x^12/53760 + ...
a_3 = -x^6/144 + x^8/90 - 143x^10/10800 + 143x^12/10080 + ...
a_4 = x^8/720 - 13x^10/4320 + 143x^12/32256 + ...
```

which reproduce the earlier two-plaquette effective-action coefficients exactly and extend them to higher spins.

**Replication of inherited strip mismatch constants.** For `n=2..6`, solving `q_1^{(n)}=c_1(y)/c_0(y)` for the would-be single coupling `y_n(x)` reproduces both earlier leading residuals exactly:

```
q_2^{(n)} - c_2(y_n)/c_0(y_n) = D_n x^{2n} + O(x^{2n+2}),
D_n = (2^{n-1}-3^{n-1})/(2^{2n-1}3^{n-1}) = 1/2^n 3^{n-1} - 1/2^{2n-1} < 0,
```

with `D_2=-1/24, D_3=-5/288, D_4=-19/3456, D_5=-65/41472, D_6=-211/497664`, and the spin-`3/2` residual

```
q_3^{(n)} - c_3(y_n)/c_0(y_n) = 2^{-(3n-2)}(3^{-n}-1/3)x^{3n}+O(x^{3n+2}),
```

with values `-1/72, -1/432, -13/41472, -5/124416, -121/23887872` for `n=2..6`. For `n=2`, `y_2=x^2/2-x^4/6+11x^6/144-7x^8/180+241x^10/11520-2809x^12/241920+...`.

---

## 3. All-J finite-coupling nonclosure theorem (PROVED)

**Theorem 2.** Fix `n>=2` and any real `x>0`. Let `t=chi_{1/2}(V)`. There do not exist a finite integer `J>=1`, complex numbers `A` and `z_1,...,z_J` such that

```
W_n(V;x) = A exp( sum_{j=1}^J z_j chi_{j/2}(V) )   for all V in SU(2).
```

Equivalently, exact decimation of an `n`-plaquette 2D SU(2) Wilson strip never closes in any finite-dimensional space of character couplings, for any spin cutoff `J`.

**Proof.** For `SU(2)`, `chi_{j/2}(t)=U_j(t/2)` is a polynomial of degree `j` in `t` (Chebyshev second kind), so `sum_{j=1}^J z_j chi_{j/2}(t)=P(t)` is a polynomial of degree `J`. Thus the right-hand side is `A exp(P(t))`.

For fixed `x>0`, every `b_k^{(n)}` decays super-exponentially. Elementary Bessel bounds give `c_k(x) <= x^k e^{x^2}/k!` (coefficientwise: the `m`-th term ratio is `k!(k+1)/(k+1+m)! <= 1/m!`). Since `|U_k(t/2)| <= C(R+1)^k` on `|t|=R`, for `n>=2`,

```
|W_n(t;x)| <= C sum_k (x^n(R+1))^k e^{n x^2}/(k!)^n <= C' exp(C'' (R+1)^{1/n}).
```

Using `k! >= (k/e)^k`, the summand is at most `(e^n x^n(R+1)/k^n)^k=(e x (R+1)^{1/n}/k)^{nk}`, whose maximum over `k` is `exp(O((R+1)^{1/n}))`; hence `W_n(t;x)` is entire in `t` of growth order at most `1/n < 1`.

If `W_n=A exp(P(t))` with nonconstant polynomial `P` of degree `J`, then `W_n` is an entire function of growth order `J >= 1`, since `max_{|t|=R} Re(-P(t)) = |lead(P)| R^J + O(R^{J-1})` along a ray where the leading term is positive real. This contradicts order `<=1/n<1`. If `P=0`, `W_n` is constant in `t`, contradicting `b_1^{(n)}=c_1(x)^n/2^{n-1}>0` for `x>0`. Therefore no such finite representation exists. ∎

The theorem does not rely on a small-`x` expansion and covers arbitrary fixed real couplings `z_j` and arbitrary finite spin cutoff `J`; the exact rational leading tower of Theorem 1 identifies the order at which each new spin first appears near `x=0`.

---

## 4. Explicit multi-coupling matching and exact residuals (PROVED)

To test whether closing a finite multi-coupling family restores closure, consider

```
E_{y,z}(V) = exp(y chi_{1/2}(V) + z chi_1(V)).
```

Matching its normalised character coefficients `r_k/r_0` to the two-plaquette weight `q_k^{(2)}` for `k=1,2` by exact degree-by-degree formal inversion gives:

```
y(x) = x^2/2 - x^4/6 + 7x^6/72 - x^8/15 + 419x^10/8640 - 439x^12/12096 + ...
z(x) = -x^4/24 + x^6/24 - 49x^8/1440 + 19x^10/720 - 18329x^12/907200 + ...
```

(the spin-1 coupling `z` is exactly the leading non-Wilson coefficient `-x^4/24` plus higher terms). The first unmatched spin is `chi_{3/2}`:

```
q_3^{(2)} - r_3/r_0 = +x^6/144 + O(x^8).
```

More generally, matching `exp(sum_{j=1}^J z_j chi_{j/2})` to `q_1^{(2)},...,q_J^{(2)}` leaves the spin-`(J+1)/2` residual equal at leading order to minus the effective-action coefficient:

| matched spins `J` | residual spin `(J+1)/2` | leading residual |
|---:|---:|---:|
| 1 | 1 | `-x^4/24` |
| 2 | 3/2 | `+x^6/144` |
| 3 | 2 | `-x^8/720` |
| 4 | 5/2 | `+13x^10/43200` |

All four matching systems are solved and verified exactly through degree 24; every matched coefficient agrees identically and every residual is nonzero. This makes the failure of single-coupling Wilson closure explicit at the next coupling level and is consistent with Theorem 2.

---

## 5. Checks, reproducibility and scope

`checks.py` is deterministic pure Python 3 standard library using exact `fractions.Fraction`; `checks.log` records **70 PASS / 0 FAIL**. The suite verifies: canonical Bessel/character series; positivity of all `c_k` coefficients; Peter-Weyl `sum c_k^2=c_0(2x)`; transfer eigenvalues and `W_n=K_x^{n-1}w_x`; strip normalisation; reproduction of all `D_n` and spin-`3/2` residual constants for `n=2..6`; `exp(-S_n)=W_n/b_0^{(n)}` for `n=2,3,4`; every listed leading coefficient and order; exact effective-action series; exact `J=1..4` multi-coupling matching and residuals; the elementary bound underlying the growth proof; and deterministic corruption tests (0 escapes). `certificate.json` records the summary and claim labels.

**Scope guard.** Every statement above concerns 2D SU(2) Wilson strips (a solvable lower-dimensional model class). No statement here proves or refutes actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `(BL)`, O4c, or 4D RG closure; those remain `OPEN`. The 4D multi-plaquette analogue is not asserted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
