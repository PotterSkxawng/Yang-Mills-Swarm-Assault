# Exact two-sided-class kill test for the tuned-box trace-ratio ceiling `X_T > 1/8192`

## Summary card

- **Claims.**
  1. For the finite-box SU(2) Wilson transfer data (`L>=1`, `P=3L^3`, `beta>0`, integer `T>=1`, positive diagonal `D` with simple top `d_0>d_1>=...>0`, `m=e^{-beta P}`, `M=e^{beta P}`), for every positive self-adjoint `K` with `mI<=K<=MI`,
     `X_T(D,K) := log(Tr(T_{D,K}^T)/lambda_max(T_{D,K})^T) >= log(1+e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)`, `T_{D,K}=D^{1/2}KD^{1/2}`.
     Equality holds uniquely at the rank-one operator `K_*=mI+(M-m)P_0` (`P_0` projects onto the top eigenvector of `D`). Hence `K_*` is an exact admissible witness whenever the class infimum is `<=c`.
  2. At `beta=1, L=1`, evaluating the exact gauge-invariant spectrum gives the class infimum `X_T^inf` in units of `c=1/8192`: `X_2^inf in (0.010061541,0.010061543)c` and `X_3^inf in (0.000005356,0.000005356)c`, both strictly below `c`; `X_1^inf in (29.94,32.05)c`. The old full-link `(2n+1)^2` overcount `A_T=e^{-6T}(S_T^3-1)` gives `A_2/delta in (0.140329818,0.140329821)`, `A_3/delta in (5.34594333e-5,5.34594334e-5)` with `delta=e^c-1`; the corrected E10 ordering is exact gauge `0.0100609331 delta` (`T=2`), `5.3557528e-6 delta` (`T=3`); tight product upper `0.0203985015 delta`/`1.0734776e-5 delta`; corrected full-space upper `0.0467963399 delta`/`2.2144255e-5 delta`; all are `<delta<c` and the old values are superseded.
  3. The admissible scalar operators `K=mI` and `K=MI` give `X_T=log(1+sum_{i>=1}(d_i/d_0)^T)` without any `e^{-6T}` factor. At `beta=1, L=1`: `X_2(mI)=1492.883c`, `X_3(mI)=344.341c`, already exceeding `c` via the low-sector bound `log(1+3r_1^T+6r_1^{2T}+5r_1^{3T}) = 1452.585c` (`T=2`), `342.835c` (`T=3`). Thus the class straddles `c`: `X_T(K_*)<c<X_T(mI)` at `T=2,3`.
  4. For every `L>=2`, `T=2`, every `beta>0`, and every `L>=1`, `T>=3`, every `beta>0`, the class infimum is strictly below `c`. Every moving principal box `(2T)^3 x T` with `T>=2` is therefore class-infimum-dead at every coupling. The `T=2,L>=2` case requires a gauge-invariant refinement (on `L>=2` every nonzero gauge-invariant state has at least two nontrivial links); the full-space bound alone fails near `beta=1/25` (certified negative control `>=4.69e-4>delta`).
- **Scope.** Statements concern the relaxed two-sided operator class `mI<=K<=MI` and the trace-ratio `X_T`. They refute any class-only proof of `X_T>1/8192` at the named boxes and refute class-only `X_T<=1/8192` at `T=2,3`, but neither `K_*` nor `K=mI` is the actual Wilson multiplication `K=prod_p omega(U_p)`. Actual-Wilson `X_T` at `T>=2`/principal box, the one-sided Wilson defect statement `D_N(h;ell_0)<=2/137`, and continuum/mass-gap/Clay targets remain open. No fixed-slice result is promoted to the Wilson defect statement.
- **Constants.** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710763e-4`; `r_1=I_2(1)/I_1(1)=0.240193723870...`; `r_2=0.039225104520...`; `r_3=0.004843096752...`; gauge-invariant multiplicities for `(000),(100),(110),(111)` are `1,1,2,5` (total 15); `S_2=1.55887065...`; `A_2=1.71311504e-5`; `S_3=1.12623190...`; `A_3=6.52620806e-9`; `G_2^GI=0.199898074...`; `G_3^GI=0.0429296906...`; `E_2^GI=1.22821622e-6`; `E_3^GI=6.53818319e-10`; `Q_2=0.194010138...`; `Q_3=0.042737995...`; principal-box constants `C_small<2.26`, `C_A<6.35`, `h_small=7.887`, `h_mid=0.384125`, `h_large=1.53`.
- **Verification.** A pure standard-library exact rational checker (`fractions.Fraction`, outward dyadic interval endpoints, exact Bessel/exp/log series with rational tails) reproduces all assertions and corruption controls: 58 PASS / 0 FAIL, exit 0. All interval bounds are exact rational implications; no floating point decides an inequality.
- **One-line summary.** The two-sided class `mI<=K<=MI` cannot decide the tuned-box trace-ratio ceiling `X_T>1/8192`: an explicit rank-one admissible `K_*` attains the exact class infimum below `1/8192` at `beta=1, T=2,3` and on every principal box with `T>=2`, while the admissible scalar `K=mI` gives `X_T>1/8192` at `T=2,3`; actual Wilson remains open.

---

## 1. Setup and class extremum

On a finite spatial torus `Lambda_L=(Z/LZ)^3` (`P=3L^3` plaquettes), the normalized Wilson transfer operator is `T_D=D^{1/2}KD^{1/2}` with `D` diagonal in link representation labels, `c_n(beta)=2 I_{n+1}(beta)/beta>0`, eigenvalues `d_n=prod_e c_{n_e}(beta)`, `d_0=c_0^{3L^3}>0` simple, and `K` multiplication by `prod_p omega(U_p)`, `omega(g)=e^{beta cos theta_g}`. Pointwise `e^{-beta P}<=K<=e^{beta P}`, so the actual Wilson multiplication lies in the class `C(m,M)={K: mI<=K<=MI}`, `m=e^{-beta P}`, `M=e^{beta P}`.

**Theorem A (exact class extremum).** For every finite spatial box, `beta>0`, integer `T>=1`, and positive diagonal `D` with simple top `d_0` and eigenvalues `d_0>d_1>=...>0`:

```
min_{K in C(m,M)} X_T(D,K) = log( 1 + (m/M)^T sum_{i>=1} (d_i/d_0)^T )
                          = log( 1 + e^{-2 beta P T} sum_{i>=1} (d_i/d_0)^T ),
```

attained uniquely at `K_*=mI+(M-m)P_0`.

*Proof.* Since `K<=MI`, `lambda_max(T_D)<=M d_0`. Since `K>=mI`, min-max monotonicity gives `lambda_i(T_D)>=m d_i` for every `i>=1`. Summing eigenvalues termwise yields `X_T(D,K)>=log(1+sum_{i>=1}(m d_i/(M d_0))^T)`. For `K_*` (eigenvalues `M` on the top `D`-eigenvector and `m` on its orthogonal complement), `T_D` is diagonal in the `D`-eigenbasis with eigenvalues `M d_0` and `m d_i` (`i>=1`), giving equality. Uniqueness: equality forces `lambda_max(T_D)=M d_0`, hence `K e_0=M e_0`; then `T_D-mD=D^{1/2}(K-mI)D^{1/2}>=0` has trace zero on `e_0^perp`, so it vanishes there and `K=mI` on `e_0^perp`.

**Consequence.** A class-only proof of `X_T>c` (using only `mI<=K<=MI` and the spectrum of `D`) can succeed only if the class infimum exceeds `c`; when the infimum is `<=c`, the explicit admissible `K_*` refutes the claim. Conversely, `K=mI` and `K=MI` give `X_T=log(sum_{i>=0}(d_i/d_0)^T)`, so a class-only claim `X_T<=c` is refuted whenever this exceeds `c`. Neither `K_*` (rank-one in representation space, not a multiplication operator) nor `K=mI` (constant scalar, not the plaquette-product multiplication) is the actual Wilson `K`; the class infimum `<c` is compatible with actual `X_T>c` (indeed actual fixed-slice Wilson certificates at `beta=1` reach `X_T>c` for `T=3..7`), and `X_T(mI)>c` is compatible with actual `X_T<=c`.

## 2. Exact gauge-invariant class infimum at `beta=1, L=1`

At `L=1`, `D` has eigenvalues `c_{n_1}c_{n_2}c_{n_3}`, and the gauge-invariant multiplicity of a triple `(n_1,n_2,n_3)` is `mu=dim End_G(V_{n_1} tensor V_{n_2} tensor V_{n_3})`. Using `V_a tensor V_b = direct_sum_{|a-b|, step 2}^{a+b} V_c`, the low triples have `mu(000)=1`, `mu(100)=1`, `mu(110)=2`, `mu(111)=5` (with permutations: total `1+3+6+5=15`). With `r_n=c_n/c_0=I_{n+1}(1)/I_1(1)` (`r_0=1`),

```
G_T^GI = sum_{n != 0} mu(n_1,n_2,n_3) (r_{n_1}r_{n_2}r_{n_3})^T,
X_T^inf = log(1+e^{-6T}G_T^GI).
```

For the tail, `r_n <= e^{1/(4(n+2))} 2^{-n}/(n+1)! <= (57/50)2^{-n}/(n+1)!`, and triples above a cutoff are bounded by the full-space tail `S_T=sum_n(2n+1)^2 r_n^T`. Certified exact rational intervals:

| `T` | old `(2n+1)^2` overcount `A_T/delta` | exact gauge `E_T^GI/delta` | exact class infimum `X_T^inf/c` |
|---:|---|---|---|
| 1 | `(1737.08, 1739.19)` | `(29.9965, 32.1067)` | `(29.9436, 32.0459)` |
| 2 | `(0.1403298182, 0.1403298205)` | `(1.0060933e-2, 1.0060935e-2)` | **`(0.010061541, 0.010061543)`** |
| 3 | `(5.345943337e-5, 5.345943339e-5)` | `(5.3557528e-6, 5.3557528e-6)` | **`(0.000005356, 0.000005356)`** |

Canonical corrected upper bounds (E10): at `T=2`, exact gauge `e^{-12}G_2/delta=0.0100609331`, tight product upper `0.0203985015 delta`, corrected full-space upper `0.0467963399 delta`; at `T=3`, exact `5.3557528e-6 delta`, tight `1.0734776e-5 delta`, full `2.2144255e-5 delta`; all `<delta`.

Thus `X_2^inf=0.0100615c<c` and `X_3^inf=5.35608e-6c<c`; at `T=1` the infimum is `X_1^inf in (29.94,32.05)c>c`, so there is no class-only kill at `T=1` (as expected, since `K_*` is far above `c` there). Note `A_T=e^{-6T}(S_T^3-1)` is a full-space upper bound, strictly above the exact gauge-invariant exponent at `T=1,2,3`; the exact infimum is `log(1+E_T^GI)`.

## 3. Scalar witness and straddle at `beta=1, L=1`

The low gauge-invariant sector gives `G_T^GI>=Q_T:=3r_1^T+6r_1^{2T}+5r_1^{3T}` and `X_T(mI)=log(1+G_T^GI)>=log(1+Q_T)`. Certified:

- `Q_2 in (0.194010138, 0.194010138)`, `log(1+Q_2)/c=1452.585c`, `X_2(mI)/c in (1492.882, 1492.883)`;
- `Q_3 in (0.042737995, 0.042737995)`, `log(1+Q_3)/c=342.835c`, `X_3(mI)/c in (344.341, 344.341)`.

Hence `X_T(K_*)<c<X_T(mI)=X_T(MI)` at `(L,beta,T)=(1,1,2)` and `(1,1,3)`. The `e^{-6T}` factor enters only the class infimum at `K_*`, not the scalar witness (`T=mD`, so ratios are `d_i/d_0`). Multiplying `Q_T` by `e^{-6T}` would give `1.192e-6` (`T=2`) and `6.509e-10` (`T=3`), both below `delta`; the checker includes this as a corruption control. The class is mixed: neither universal class inequality holds.

## 4. Principal-box no-go for `T>=2, L>=2`, all `beta>0`

Let `x=beta/2`, `P=3L^3>=24`, `r_n=I_{n+1}(beta)/I_1(beta)`, `A_2=S_2-1=sum_{n>=1}(2n+1)^2 r_n^2`. Then `X_2^inf<=log(1+e^{-8xP}((1+A_2)^P-1))`. Using `r_n<=e^{x^2/(n+2)}x^n/(n+1)!`, one has `A_2(x)<=C_A x^2` on `0<x<=1` with `C_A<6.35`.

- **`0<x<=1/20` (gauge-invariant refinement).** Every nonzero gauge-invariant state on `L>=2` has at least two nontrivial links (a single nontrivial link gives a nontrivial half-edge at two distinct vertices, with nothing to couple to). The weighted full-space sum over link-label support of size `k` is `C(P,k)A_2^k`, so `G_2^GI<=sum_{k>=2}C(P,k)A_2^k<=(PA_2)^2 e^{PA_2}/2`. With `u=Px`, `A_2<=C_small x^2` (`C_small<2.26`), `8x-A_2>=7.887x`, and `max_u u^2 e^{-hu}=4/(h^2e^2)`, this gives `X_2` exponent `<=5.563e-5<delta`.
- **`1/20<=x<=1`.** `e^{-8xP}((1+A_2)^P-1)<=e^{-P(8x-A_2)}<=exp(-24(0.4-6.35/400))=exp(-9.219)=9.914e-5<delta`.
- **`x>=1`.** Since `S_2<=S_1` and `S_1(x)<=500e^{x/4}x^3` (cutoff `M=ceil(4x)`), `8x-lnS_2>=4.75x-3.22>=1.53`, so exponent `<=exp(-24*1.53)=1.13e-16<delta`.

The full-space bound alone fails near `x=1/50` (`P=24`): it gives `>=4.69e-4>delta`, so the gauge-invariant refinement is load-bearing. Together with the prior class no-go for `T>=3` (all `L`, all `beta>0`), this proves `X_T^inf<c` on every box with `T>=3` and on every box with `T=2,L>=2`, hence on every moving principal box `(2T)^3 x T` with `T>=2` at every coupling.

## 5. Verdict and scope

- Class-only proof of `X_T>1/8192` at `beta=1,L=1,T=2,3` or at any moving principal box with `T>=2`: **refuted** by the explicit admissible `K_*=mI+(M-m)P_0` with `X_T(K_*)<1/8192`.
- Opposite class-only inequality `X_T<=1/8192` at `T=2,3`: **refuted** by the explicit admissible `K=mI` with `X_T(mI)>1/8192`.
- Actual-Wilson `X_T` at `T>=2`/moving principal box: **open**; neither witness is the actual Wilson multiplication `K=prod_p omega(U_p)`.
- The one-sided Wilson finite-box defect statement `D_N(h;ell_0)<=2/137` and continuum/mass-gap/Clay targets: **open**, untouched by this class-only kill test.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
