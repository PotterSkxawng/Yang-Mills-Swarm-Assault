# earlier report - Three-function Fricke/Ky-Fan sharpening of the fixed/sub-principal box obstruction (Campaign C01, lane C01-L3)

## Integrator card

- **Ledger item moved:** C01-L3 (Fixed/sub-principal box obstruction `16 T^4 eps <= 3/32` and the asymptotic-freedom window; decide whether actual Wilson tuning survives).
- **Opening exploited -> result:** Re-opened the *proof* of the quoted v4 Theorem 10 (three centre-odd slice Polyakov-loop functions `F1=Tr P1`, `F2=Tr P2`, `F3=Tr(P1P2)`, Fricke identity, orthogonality by centre flips, three Dirichlet bounds) and combined it with earlier report's sharp one-function threshold `V_T`. Result: the exact three-function threshold `V_T^(3) = (3/16) T^2 b_1/(T^2 b_1 + C_T/2)`, with `b_p=1-(delta/p)^(1/T)`, `C_T = 4 + (2 b_2/b_1 -1)^(-1) + (3 b_3/b_1 - 2 b_2/b_1)^(-1)`, which satisfies `V_T^(3) > V_T` strictly for every `T>=3`, `V_T^(3) < 3/16`, and equals the exact boundary of the three-function moment relaxation (sharp ceiling). Certified tables, a new region killed by earlier report but not by earlier report (`T=3, v=1/8`), the E-failure analogue, and `143 PASS / 0 FAIL` exact-rational interval checks.
- **Claims / labels:**
  1. **Three-function threshold theorem `V_T^(3)`** - **PROVED** (elementary algebra + quoted v4 Theorem 10 proof ingredients; same quoted-input status as earlier report/earlier report). If `v:=T^4 eps(beta/2) < V_T^(3)` then `16v<3` and `X_{(2T)^3}(T;beta) > c=1/8192`. Strictly sharper than earlier report `V_T` for every `T>=3`; intermediate simple norm-cap bound `V_T^cap=(3/16)T^2 b_1/(T^2 b_1+3)` also proved.
  2. **Sharpness/optimality of the three-function moment ceiling** - **PROVED**: the failure-set maximum is the exact vertex `M(v)=(8v/(b_1T^2)) C_T`; `M(v)<3-16v` iff `v<V_T^(3)`. No proof using only the three-function Fricke/norm/Dirichlet inequalities can exceed `V_T^(3)`. Asymptotically `C_T -> C_inf=4+1/(1+2 ln2/a_*)+1/(1+(3 ln3-2 ln2)/a_*) = 5.691805676...`, so `V_T^(3)->3/16` from below and the leading AF window constant `(c_1/128)^(1/4)` cannot be improved by any v4-Theorem-10 threshold (domain ceiling `16v<3`); the finite-T `1/T` gap constant improves from `3*6/(32a_*) = 0.0624247...` to `3 C_inf/(32a_*) = 0.0592182...`.
  3. **E-failure ceiling `V_T^(3,E)`** - **PROVED** by replacing `delta` with `delta_E=e^{2/137}-1`: `v<V_T^(3,E)` forces `X>2/137`, hence failure of `E` at that box; at `T=3`, `V_3^(3,E)=0.1318185687...` vs earlier report `V_3^(E)=0.0995752030...` and inherited `3/512`.
  4. **Certified tables** - **PROVED certified rational brackets / exact integers** (`checks.py`, `143 PASS / 0 FAIL`): threshold table, new-region witness, sharpness witness at `v=1392/10000`, `beta_crit(T)` brackets, `T_max(beta)` exact integers, principal-margin samples.
  5. **Decision on actual Wilson tuning** - **PROVED non-implication**: principal tuned boxes `T_N=floor(Ns)` remain far outside the obstruction (`16 T_N^4 eps(beta_N/2) = Theta(N^4 log log N / log N) -> infinity`), so actual Wilson principal tuning survives; the leading AF window `T_max^(3)(N) = [c_1 log N/(128 log log N)]^(1/4)(1+o(1))` is unchanged (strictly larger finite-T threshold only). The residual sub-principal region `T_max^(3)(N) << T_N << N` (e.g. `T_N=N^alpha`, `0<alpha<1`) remains **OPEN** rigorously. Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap remain **OPEN**.
- **Scope:** actual 4D SU(2) Wilson cube `(2T)^3 x T` only through the quoted v4 Theorem 10 proof; no toy/finite-model/adjacent-dimension result is promoted. The sharpness statement is exact inside the three-function moment relaxation, not a claim that an actual SU(2) Wilson measure realises the extremal moment vector.
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=ln(1/delta)=9.010852311502157306...`; `c_1=11/(3 pi^2)=0.371511006688571828...`; `C_inf=5.691805676322...`; `V_3=0.110199189672...` -> `V_3^(3)=0.139095795691...`; `beta_crit(3)=239152.927834...` (old `306225.092544...`, shift `-21.90%`); `beta_crit(4)=720201.975324...` (old `854919.198839...`); `T_max(beta)` at `beta=10^6,10^12,10^20,10^100`: `4, 124, 11137, 759341796013980761886214` (same integers as earlier report sharp at these coarse powers; `T_max^report = <3, 52, 4682, 319263897110236884664603`).
- **Files (workdir `the working archive report/`):** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (143 PASS / 0 FAIL).
- **One-line public summary:** Using all three Polyakov-loop test functions in the proof of the quoted fixed-box gap bound strictly enlarges the certified fixed-box obstruction threshold for the 4D SU(2) Wilson trace (e.g. T=3: 0.1102 -> 0.1391), proves the exact sharpness ceiling of this three-function method, and confirms that the principal tuned box survives while the sub-principal window remains open.

---

## 1. Setup and inherited constants (audited)

Fix `c=1/8192`, `delta=e^c-1`, `a_*=ln(1/delta)`. For `beta>=264` put `c_p=beta/2>=132`, `eps(c_p)=12(ln c_p+5.42)/c_p`, and for integer `T>=3`:

```
v := T^4 eps(beta/2),          lambda := T^2 eps = v/T^2.
b_p(T) := 1 - (delta/p)^(1/T) = 1 - exp(-(a_* + ln p)/T),   p=1,2,3.
```

The quoted v4 Theorem 10 (re-quoted in `research/FIXEDBOX_ASYMPTOTICS.md` Theorem 2.1) states: if `16v<3`, then on the cube `(2T)^3`

```
0 <= 1 - r_1 <= Delta_T := 32 v / (T^2 (1 - 16v/3)) = 32 T^2 eps/(1-16T^4 eps/3).
```

earlier report sharpened the one-function chain `X_T >= ln(1+(1-Delta_T)^T)` to the exact threshold

```
V_T := (3/16) d_T/(d_T + 6/T^2) = (3/16) T^2 b_1/(T^2 b_1 + 6),   d_T=b_1=1-delta^(1/T).
```

Our audit recertifies all earlier working reports constants: `delta` bracket width `<1e-30`; `V_3=0.110199189672...`; report witness A (`T=3,v=1/10, Delta=16/21, (1-Delta)^3=125/9261>delta`); report boundary (`T=3,v=3/512, Delta=2/93, log(60/31)>c`). The v4 proof itself (extracted locators `the working archive` lines 4597-4777) gives more than the stated `1-r_1` bound, and that is what we exploit.

## 2. Three-function Fricke / Ky Fan refinement

### 2.1 Proof ingredients extracted from v4 Theorem 10 (quoted)

On the spatial cube `(2T)^3` at weak coupling `c_p>=132` with measure `mu`, transfer operator `R` (normalized positive self-adjoint, Perron eigenfunction `Omega_0`, eigenvalues `1=r_0>r_1>=r_2>=...`), let `P_1,P_2` be the two ordered Polyakov loops and

```
F_1 = Tr P_1,    F_2 = Tr P_2,    F_3 = Tr(P_1 P_2),    s_k := mu(F_k^2) = ||F_k Omega_0||^2.
```

The proof of v4 Theorem 10 establishes:

1. **Centre oddness / orthogonality.** The centre flips `z_1,z_2` map `(F_1,F_2,F_3)` to `(-F_1,F_2,-F_3)` and `(F_1,-F_2,-F_3)`. Hence `mu(F_k)=0` and `mu(F_i F_j)=0` for `i!=j`; the three vectors `F_k Omega_0` are pairwise orthogonal in `Omega_0^perp`. Also `0<=s_k<=4` (since `|Tr P|<=2`).
2. **Norm-sum bound (Fricke).** With `eta=2-Tr(P_1P_2P_1^{-1}P_2^{-1})`, `mu(eta)<=16v`, and pointwise `F_1^2+F_2^2+F_3^2 >= 3-eta`; hence
   `s_1+s_2+s_3 >= 3-16v`.
3. **Three Dirichlet bounds.** With `m_1=2T, m_2=2T, m_3=4T` (loop lengths around the two directions and their product),
   `mu((F_k - tau_1 F_k)^2)/2 = <(I-R)F_k Omega_0, F_k Omega_0> <= 2 m_k^2 eps =: d_k`,
   i.e. `d_1=d_2=8 lambda = 8v/T^2`, `d_3=32 lambda = 32v/T^2`.

### 2.2 From three trial vectors to a failure-set inequality

Let `A=I-R` on `Omega_0^perp`, with eigenvalues `0<=a_1=1-r_1<=a_2=1-r_2<=...`. For any nonempty subset `S subseteq {1,2,3}` of size `p=|S|` with `s_k>0` for `k in S`, the vectors `e_k=F_k Omega_0/sqrt(s_k)` are orthonormal, so by the Ky Fan / min-max principle

```
a_1 + ... + a_p <= sum_{k in S} <e_k, A e_k> <= D_S := sum_{k in S} d_k/s_k.
```

(The first inequality is the variational lower bound for the sum of the `p` smallest eigenvalues of `A` on `Omega_0^perp`; for `p=1` it is v4 Step 5.)

Suppose `X_T=ln Tr R^T <= c`. Then `sum_{j>=1} r_j^T <= delta`, so `sum_{j=1}^p (1-a_j)^T <= delta`. Convexity of `a -> (1-a)^T` (`T>=1`) gives `p(1 - (a_1+...+a_p)/p)^T <= delta`, i.e. `a_1+...+a_p >= p b_p`. Therefore a necessary condition for failure (`X_T<=c`) is:

```
(F)   for every nonempty S subseteq {1,2,3}:   D_S >= |S| b_{|S|}
      (with D_S=+infinity if some s_k=0, k in S),
together with   s_k>=0,  s_1+s_2+s_3 >= 3-16v.
```

### 2.3 Exact maximisation of the failure set

Let `L_0 := b_1/(8 lambda)`, `q := b_2/(4 lambda)`, `r := 3 b_3/(8 lambda)`. Introduce `y_k := 1/s_k` (`k=1,2`) and `y_3 := 4/s_3`; then `s_1+s_2+s_3 = 1/y_1+1/y_2+4/y_3`, and the failure inequalities (F) are linear:

```
y_1,y_2,y_3 >= L_0,   y_1+y_2 >= q,   y_1+y_3 >= q,   y_2+y_3 >= q,   y_1+y_2+y_3 >= r.
```

(The singles give `y_k>=L_0`; the pairs give the three pair sums `>=q` - note `d_3=4d_1` is absorbed in `y_3`; the triple gives sum `>=r`.) By the elementary inequalities on `b_p` proved below, for every `T>=3` (`alpha=b_2/b_1`, `beta=b_3/b_1`):

```
b_1<b_2<b_3,    3 b_3 > 2 b_2 + b_1,    3 b_3 + b_1 > 4 b_2,
alpha < 3/2,    3 beta < 4.
```

The last two follow from crude bounds: `r=e^{-a_*/T} <= e^{-a_*/3}<0.05`; `b_p/b_1 = 1+(1-p^{-1/T}) r/(1-r) < 1.011` for `p<=3`, giving `alpha<1.011<3/2` and `3 beta<3.051<4`. For `3b_3+b_1>4b_2`, put `u=1/T in (0,1/3]`; the difference divided by `e^{-a_*u}` is `h(u)=4*2^{-u}-3*3^{-u}-1`, with `h(0)=0`, `h'(u)>0` on `[0,1/3]` (its only critical point is at `u=ln((4 ln2)/(3 ln3))/ln(3/2)=0.426...>1/3`), hence `h(u)>0` for `u>0`. The other inequalities are immediate or follow from `3b_3 >= 2b_2+b_1` (which holds because `b_3>=b_2>=b_1`).

Maximise `1/y_1+1/y_2+4/y_3` over this polytope. For fixed `y_3>=L_0`, put `L=max(L_0,q-y_3)`, `K=max(q,r-y_3)`; the maximum of `1/y_1+1/y_2` under `y_1,y_2>=L`, `y_1+y_2>=K` is at the extreme point `(L, max(L,K-L))`, giving `1/L + 1/max(L,K-L)`. Maximising this one-variable function over `y_3>=L_0` gives the vertex (using the inequalities above; `F(y_3)` is nonincreasing on `[L_0,infinity)`):

```
y_3 = L_0,   y_1 = q - L_0,   y_2 = r - q.
```

(All coordinates are positive: `q>2L_0` since `b_2>b_1`; `r-q>L_0` since `3b_3>2b_2+b_1`; and `y_1+y_2=r-L_0>=q` is the same inequality.) Therefore the exact maximum of `s_1+s_2+s_3` over the failure set is

```
M(v) = 1/(q-L_0) + 1/(r-q) + 4/L_0
     = (8v/(b_1 T^2)) * C_T,
C_T := 4 + 1/(2 alpha - 1) + 1/(3 beta - 2 alpha),   alpha=b_2/b_1, beta=b_3/b_1.
```

(Boundary strata with some `s_k=0` give smaller sums: one zero leaves at most two caps `2a` or `a+4a` with reciprocal constraints, all below the interior vertex; likewise the scaled-down boundary `sum s=3-16v<M(v)` is handled by scaling, which only increases `D_S`.)

### 2.4 Theorem 1 (three-function fixed-box threshold; PROVED from quoted v4 Theorem 10 proof)

Let `beta>=264`, `T>=3` integer, `v=T^4 eps(beta/2)`, and define `b_p`, `alpha`, `beta`, `C_T` as above. Put

```
V_T^(3) := (3/16) * (T^2 b_1)/(T^2 b_1 + C_T/2).
```

If `v < V_T^(3)`, then `16v<3` (since `V_T^(3)<3/16`) and `X_{(2T)^3}(T;beta) > c=1/8192`.

**Proof.** Suppose `X_T<=c`. By §2.2 the moment vector `s` lies in the failure set, so `3-16v <= s_1+s_2+s_3 <= M(v) = (8v/(b_1T^2)) C_T`. Rearranging,

```
v * (16 b_1 T^2 + 8 C_T) < 3 b_1 T^2
<=> v < 3 b_1 T^2/(16 b_1 T^2 + 8 C_T) = V_T^(3),
```

contradiction. QED.

**Strict improvement over earlier report and report.** Since `alpha>1`, `2alpha-1>1`; since `3b_3>2b_2+b_1`, `3beta-2alpha>1`; hence both reciprocals in `C_T` are `<1` and `C_T<6`. Therefore

```
V_T^(3) = (3/16) T^2 b_1/(T^2 b_1 + C_T/2) > (3/16) T^2 b_1/(T^2 b_1 + 3)
         =: V_T^cap > (3/16) T^2 b_1/(T^2 b_1 + 6) = V_T
```

(for `V_T^cap`: `C_T<6`; for the last step `3<6`). The inherited `16T^4 eps<=3/32` is `v<=3/512`, far smaller. Explicit new region killed by this theorem but not by earlier report: at `T=3`, `v=1/8` (`eps=1/648`) lies in `(V_3, V_3^(3)) = (0.110199..., 0.139096...)`; the old one-function bound has `Delta_T=4/3>1` and is vacuous, while `M(1/8)=0.695984...<3-16/8=1`, so `X>c`.

### 2.5 Sharpness ceiling of the three-function moment relaxation (PROVED)

At `v=V_T^(3)`, `M(v)=3-16v`, and the vertex

```
s^* = ( 1/(q-L_0), 1/(r-q), 4/L_0 )
```

satisfies all failure inequalities (F) with equality at the active constraints and `s_1^*+s_2^*+s_3^*=3-16v`, `0<s_k^*<4`. For `V_T^(3)<v<3/16`, `M(v)>3-16v`; scaling `s^*` by `(3-16v)/M(v)<1` preserves all `D_S>=p b_p` (since `D_S` is homogeneous of degree `-1` in `s`) and puts the sum exactly at `3-16v`. Hence the failure set is nonempty for every `v in [V_T^(3),3/16)`: **no bound derived solely from the three-function Fricke/norm/Dirichlet inequalities of §2.1-2.2 can produce a threshold larger than `V_T^(3)`.** The certified sharpness witness at `T=3`, `v=1392/10000 > V_3^(3)` is checked by interval arithmetic in `checks.log` (`sum s=3-16v=483/625`, all seven failure inequalities verified).

Asymptotically, `b_p ~ (a_*+ln p)/T`, so `alpha -> 1+ln2/a_*`, `beta -> 1+ln3/a_*`, and

```
C_T -> C_inf = 4 + 1/(1+2 ln2/a_*) + 1/(1+(3 ln3 - 2 ln2)/a_*) = 5.691805676322...
V_T^(3) = (3/16) - 3 C_inf/(32 a_*) * (1/T) + O(1/T^2),
3 C_inf/(32 a_*) = 0.059218236379...   (old report gap constant 3*6/(32a_*) = 0.062424727490...).
```

Thus `V_T^(3) -> 3/16` from below; `3/16` is also the domain boundary `(2T*2T)^2 eps<3` of the quoted v4 Theorem 10. Any threshold obtained from that theorem is bounded by `3/16`, and earlier report's leading AF window constant `(c_1/128)^(1/4)` already corresponds to `v -> 3/16`; hence it is asymptotically sharp for this entire theorem class, while our finite-T `1/T` gap constant improves by factor `1.0541` and the threshold gain is `1.2622x` at `T=3`, `1.0497x` at `T=10`, `1.00035x` at `T=1000`.

### 2.6 E-failure ceiling

Replace `delta=e^{1/8192}-1` by `delta_E=e^{2/137}-1`, `a_*` by `a_E=ln(1/delta_E)`, and `b_p` by `b_p^E=1-(delta_E/p)^(1/T)`; the same proof gives the exact threshold `V_T^(3,E)`. If `v<V_T^(3,E)` then `X_T>2/137`, so using the quoted `E => b_3 <= 2/137 => X<=2/137` (`research/FIXEDBOX_ASYMPTOTICS.md` (1.1)) the box fails `E`. At `T=3`, certified: `V_3^(3,E)=0.131818568744...` vs `V_3^(E)=0.099575203004...` and `3/512=0.005859`; at `T=4`: `0.1473789789...` vs `0.1190204426...`; `T=10`: `0.1735281728...` vs `0.1596696436...`; `T=100`: `0.1862711048...` vs `0.1848161520...`.

## 3. Certified computations (`checks.py` -> `checks.log`, 143 PASS / 0 FAIL)

Pure Python 3 standard library; exact `Fraction` rational interval arithmetic with outward rounding for `exp`, `ln`, `pi` (primitives adapted from earlier report/checks.py, same campaign lineage); all thresholds certified by rational brackets (displayed decimals rounded); deterministic, no third-party packages, no network. Run `python3 checks.py` in `the working archive report/`.

### 3.1 Constants

`delta in [0.000122077763383771076504...]`, `a_* = 9.010852311502157306090797...`; `C_inf in [5.69180567632207...]`, `C_inf/2=2.845902838161... <3`; `c_1=0.371511006688571828...`.

### 3.2 Threshold table (`V_T` vs `V_T^(3)`)

| `T` | `C_T` | `V_T` (earlier report) | `V_T^(3)` | gain `V_T^(3)/V_T` |
|---:|---:|---:|---:|---:|
| 3 | 5.9531206 | 0.110199189672 | 0.139095795691 | 1.26222 |
| 4 | 5.9188494 | 0.132130871635 | 0.155383737783 | 1.17598 |
| 5 | 5.8896570 | 0.145641851594 | 0.164320955460 | 1.12825 |
| 6 | 5.8659598 | 0.154394072481 | 0.169711317783 | 1.09921 |
| 10 | 5.8074703 | 0.170294779945 | 0.178759547912 | 1.04971 |
| 30 | 5.7338961 | 0.182802807058 | 0.185225815831 | 1.01325 |
| 100 | 5.7047765 | 0.186203438936 | 0.186881373272 | 1.00364 |
| 1000 | 5.6931155 | 0.187374671029 | 0.187440519745 | 1.00035 |
| 10000 | 5.6919368 | 0.187487510261 | 0.187494075559 | 1.00004 |

Every row is certified: `V_T` matches earlier report to `<1e-11`, `V_T^(3)>V_T`, `C_T<6`, `3b_3>2b_2+b_1`, `3b_3+b_1>4b_2`, and the boundary identity `M(V_T^(3))=3-16V_T^(3)` overlaps.

### 3.3 Critical coupling `beta_crit(T)` (root of `T^4 eps(beta/2)=V_T^(3)`; obstruction holds for `beta>hi`)

| `T` | new `beta_crit` bracket | earlier report value | shift |
|---:|---:|---:|---:|
| 3 | 239152.927833622 | 306225.092544 | -21.90% |
| 4 | 720201.975324005 | 854919.198839 | -15.76% |
| 5 | 1743373.383491409 | 1980079.941151 | -11.95% |
| 10 | 29435610.669770189 | 30970384.103473 | -4.96% |
| 100 | 403909393670.354064941 | 405428337536.425720 | -0.37% |
| 1000 | 5.2396636428e15 | 5.2415511399e15 | -0.036% |

Each bracket is certified by evaluating the `v(T,beta)` interval on the two rational endpoints: `v(beta_lo)>V_T^(3)` and `v(beta_hi)<V_T^(3)`.

### 3.4 Maximal obstructed box `T_max(beta)` (exact integer, certified)

| `beta` | `T_max^(3)` | `T_max^sharp` (earlier report) | `T_max^report` |
|---:|---:|---:|---:|
| 264 | `<3` | `<3` | `<3` |
| `10^4` | `<3` | `<3` | `<3` |
| `10^6` | 4 | 4 | `<3` |
| `10^12` | 124 | 124 | 52 |
| `10^20` | 11137 | 11137 | 4682 |
| `10^100` | 759341796013980761886214 | 759341796013980761886214 | 319263897110236884664603 |

At these coarse powers of ten the threshold gain does not change the integer `T_max`; the gain is visible in `beta_crit(T)` and in the new killed region `v=1/8,T=3`.

### 3.5 Other certified checks

- New region killed: `T=3, v=1/8` in `(V_3,V_3^(3))`; old `Delta_T=4/3>1`; new condition `16v=2<3`, `v<V_3^(3)`; `M(1/8)=0.695983...<1=3-16v`.
- Sharpness witness `T=3, v=1392/10000`: scaled vertex `s` intervals `[0.12707749,0.12707749]`, `[0.12646543,0.12646543]`, `[0.51925707,0.51925707]`; sum equals `483/625=3-16v`; all seven `D_S>=p b_p` certified on intervals.
- Exact symbolic identity checks (`8VC_T/(b_1T^2)=3-16V`, vertex sum, all seven failure inequalities) for rational sample `b_1<b_2<b_3` at `T=3,10`.
- Principal margin samples (`N=10^6..10^{10^6}`): `16 T_N^4 eps(beta_N/2) ~ 10^{26.7}` to `10^{3999997.9}` at `s=1` (`>3`), while `T_max^(3)` remains polynomially tiny; so principal boxes are far outside the obstruction.

## 4. Decision, scope, consumer bridge, ledger status change

1. **Actual Wilson principal tuning survives (PROVED non-implication).** For every fixed `s>0`, `T_N=floor(Ns)` has `16 T_N^4 eps(beta_N/2) ~ (384/c_1) N^4 s^4 log log N/log N -> infinity`, while `16 V_{T_N}^(3)<3`; the quoted v4 Theorem 10 hypothesis fails by a polynomial factor, so this obstruction does not contradict `(B_tun)`, `(B°)` or `E` at the principal box. Super-principal boxes are likewise outside.
2. **Residual rigorous gap stays OPEN.** Boxes `T_max^(3)(N) << T_N << N` (e.g. `T_N=N^alpha`, `0<alpha<1`, or `T_N=N/log N`) lie beyond both earlier report and the present three-function method (`v -> infinity`); the reduced toron EFT sketch (`research/FIXEDBOX_ASYMPTOTICS.md` §4) is not promoted to a theorem. Leading AF window remains `T_max^(3)(N) = [c_1 log N/(128 log log N)]^{1/4}(1+o(1))`; the new threshold improves only finite-T coefficients (`1/T` gap constant `0.0624247 -> 0.0592182`).
3. **Actual 4D SU(2) Wilson `(B_tun)/(B°)/(P)/E`/mass gap remain OPEN.** Surviving an obstruction is not evidence that any box satisfies `X<=c`; no positive bound is proved here. No toy, finite-slice, finite-group, 2D/3D or free-field model is promoted.
4. **Consumer bridge / ledger status change:** C01-L3 moves from earlier report's one-function sharp threshold `V_T` (denominator `+6`) to the full three-function Fricke/Ky-Fan threshold `V_T^(3)` (denominator `+C_T/2`, `C_T<6`, strict improvement all `T>=3`), with an exact moment-relaxation optimality proof and asymptotic domain ceiling `3/16`; certified `beta_crit`/E-ceiling thresholds sharpen; explicit new box region killed (`T=3,v=1/8`); principal survival and residual sub-principal OPEN status confirmed. Consumers (C01 Chief, earlier report E3 cross-check, red-team, report live ledger G1) should quote `V_T^(3)` for the sharpest finite-T fixed-box obstruction and keep the same scope boundaries.

## 5. Credits / reproduction

`python3 checks.py` in `the working archive report/` (pure Python 3 stdlib, deterministic, ~14 s) writes `checks.log`, **143 PASS / 0 FAIL**. Seeds/credits: earlier report REPORT/checks (`V_T`, AF window, interval-engine lineage), earlier report §3, `research/FIXEDBOX_ASYMPTOTICS.md` §2, quoted v4 Theorem 10 proof (locators `preprints_v4_extracted.txt` 4597-4777), earlier report E3 pending cross-check. No external code copied; no network; only `the working archive report/` written.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
