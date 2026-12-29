# Sharp lower-level boundary of the finite-torus `(H1)` corridor and exact product-Haar obstruction to a nontrivial diagonal limit

## Integrator card

- **Exact claims / labels:**
  1. **Sharp lower-level boundary and exact coupling ceilings of the finite-torus `(H1)` entrywise corridor - `PROVED` (exact rational/integer certificates, conditional only on the quoted Cor. 165/166 / Thm. 160/164 route).** At the quoted tuning `beta_W=k+2`, the entrywise route works on the minimum legal torus `L=8` (and all even `L` up to the exact ceiling) for `k>=11`, not only `k>=12`: the quoted `k>=12` is off by one. Exact failure certificates: `k=8,9` have `eta>=1`; `k=10,beta_W=12` has `eta<1` and `h<1` but exact `L^4_max=5.7028...<8^4`, so `c>1/3` on every legal even `L>=8`. At `k=11,beta_W=13` the exact even ceiling is `L_max_even=31654` (and `c(31656)>1/3`); at `k=12,beta_W=14` it is `531223100504`. Exact `beta_max(L=8)` for `k=8..12` is `3,6,11,21,38` (at `k=10` the last feasible coupling is `beta_W=11`, with `L_max_even=12`).
  2. **Exact product-Haar diagonal-limit obstruction - `COUNTEREXAMPLE` in the model class (zero-coupling Wilson/product Haar; not tuned Wilson) to deriving a nontrivial regular `A'` diagonal limit from `(H1)+(H2)+BP`.** For the bounded gauge-invariant plaquette field `Phi_x = Re Tr U_p(x)`, product Haar gives exactly `E[Phi_x]=0`, `Var(Phi_x)=1`, `Cov(Phi_x,Phi_y)=0` for `x!=y`. The canonical smeared two-point kernel is therefore the temporal autocorrelation `K_f(tau)=(Z_k a_k^2)^2 int f(t,x) f(t-tau,x) dx dt (1+o(1))` (exact finite-torus identity with `R(z)=delta_{z,0}` before the limit). **Trichotomy:** `Z_k a_k^2 -> 0` gives the trivial Def.-44 limit; `Z_k a_k^2 -> c in (0,inf)` gives `K_f(0)>0`, `K_f'(0+)=0`, nonconstant, contradicting complete monotonicity/convexity of a Def.-44 spectral kernel; `Z_k a_k^2 -> infinity` diverges. Since product Haar satisfies `(H1)` with `varpi_0=1/2` on all tori, exact `(H2)` with `C_A=1`, `Gamma=1`, and Cor. 102 `BP(n_k,1/2)` on every torus, nontriviality and `Z`-regularity are logically independent of the conditional chain. In particular `sup_k Z_k<inf` forces `Z_k a_k^2 -> 0`, hence a trivial limit.
  3. **Exact diagonal volume-growth boundary - `PROVED`.** On the diagonal family `L_k=2^k L_{0,k}`, `a_k=2^{-k}a_0`, so `L_k a_k = L_{0,k}a_0`. The legal minimum `L_{0,k}=2n_0+4` (at `n_0=2`, `L_0=8`) has `L_k=8*2^k -> infinity` while its physical side stays `8a_0` (volume `4096 a_0^4`), violating `L_k a_k -> infinity`; the Cor. 166 ceiling admits even `L_{0,k} -> infinity` (e.g. for `k=11,12` exact `31654, 531223100504`; for larger `k` the ceiling `e^{2^k/(17k)}` grows), so volume growth is an extra quantifier, not a consequence of the corridor.
- **Scope:** exact SU(2) straight-path finite-torus algebra and zero-coupling/product-Haar measure class only. Actual tuned 4D SU(2) Wilson all-tori `(H1)`, diagonal `(H2)`, Def.-44 existence/nontriviality/regularity, and `(M1)-(M4)` remain `OPEN`. No actual Wilson mass-gap, existence, or Clay claim is made.
- **Constants:** `b=2^k`, `m=b-4`, `B_W=6 beta_W`, `q=4 beta_W/(4 beta_W+1)`, `eta=48(1+B_W)^2 q^m`, `K_b=B_W eta/(1-eta)`, `h=B_W(B_W+1) eta/(1-eta)+K_b^2`, exact ceiling `L^4_max=(1-h)/(12 K_b^2)+1/4`; `Phi_x=Re Tr U_p(x)` with `Var=1`; `L_k a_k=L_{0,k}a_0`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**87 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no network; exact integer/Fraction comparisons in every certificate; printed decimals are readability logs only).
- **One-line public summary:** Exact integer certificates sharpen the finite-torus `(H1)` corridor from `k>=12` to `k>=11`, extend the coupling ceiling table to `k=8..12`, and show that zero-coupling product Haar satisfies the full `(H1)+(H2)+BP` chain yet admits no nontrivial reflection-positive diagonal continuum limit.
- **Opening exploited -> result -> ledger status change:** Prior exact corridor certificate (`k=12..16` only), the stalled adversarial exploration plan for the coarse-`(H1)`/`A'` ledger row, and the qualitative zero-coupling trivial-limit remark -> exact lower-`k` boundary (`k=11`), exact `beta_max(L=8)` table `k=8..12`, complete product-Haar kernel/trichotomy obstruction, and exact diagonal volume-growth boundary -> the coarse `(H1)`/`A'` ledger row moves from a qualitative remark to certified sharp finite-torus boundaries plus a model obstruction separating nontriviality/volume-growth/regularity from `(H1)+(H2)+BP`; the actual-Wilson core of the row remains `OPEN`.

---

## 1. Exact lower-level boundary of the finite-torus `(H1)` corridor

### 1.1 Exact invariants and certificates

For integer `k>=2`, `b=2^k`, `m=b-4` and integer `beta_W>=0`, put `B=6 beta_W` and
`q=4 beta_W/(4 beta_W+1)`. The quoted Theorem 160/164/165/166 route uses
```
eta = 48 (1+B)^2 q^m,     K_b = B eta/(1-eta),
h   = B(B+1) eta/(1-eta) + K_b^2,
c_L = (4 L^4 - 1) K_b^2/(1-h),
```
and Corollary 165 requires `c_L <= 1/3`, equivalently (for `h<1`)
`L^4 <= L^4_max := (1-h)/(12 K_b^2) + 1/4`. With `enum=48(1+B)^2(4 beta)^m`,
`eden=(4 beta+1)^m`, `D=eden-enum`, `Hnum=B(B+1)enum D + B^2 enum^2`,
the code certifies exactly (all integers, no floating point in certificates):
```
eta = enum/eden,  K_b = B enum/D,  h = Hnum/D^2,
L^4_max = P/Q,    P = D^2 - Hnum + 3 B^2 enum^2,   Q = 12 B^2 enum^2,
c_L <= 1/3  <=>  3(4 L^4 - 1) B^2 enum^2 <= D^2 - Hnum.
```
`eta` is strictly increasing in `beta_W>=0`; for `eta<1`, `K_b`, `h` and `c_L` are strictly increasing in `eta`; hence feasibility at fixed `(k,L)` is a downward-closed set of integer `beta_W`, so certifying the last feasible and first infeasible values is an exact maximum certificate.

### 1.2 Exact lower boundary at the quoted tuning `beta_W=k+2`

| `k` | `beta_W` | exact status | `L^4_max` floor | `L_max_even` | first failing even `L` |
|---:|---:|---|---:|---:|---:|
| 8 | 10 | `eta>=1` (exact) | - | - | all |
| 9 | 11 | `eta>=1` (exact) | - | - | all |
| 10 | 12 | `eta<1`, `h<1`, but `L^4_max=5.7028...<8^4` | 1 | 0 | 8 |
| 11 | 13 | `L^4_max>=8^4`, `c(31654)<=1/3<c(31656)` | 31654 | 31654 | 31656 |
| 12 | 14 | `c(531223100504)<=1/3<c(531223100506)` | 531223100505 | 531223100504 | 531223100506 |

**Conclusion (`PROVED` exact arithmetic conditional on the quoted route):** the minimal `k` such that `beta_W=k+2` and every legal even torus `L>=8` (`n>=2`) satisfies the Cor. 165 entrywise criterion is **`k=11`**, not `k=12`. At `k=10,beta_W=12` the exact rational ceiling is `L^4_max = 5.702801...`, so the route fails already on the smallest legal torus `L=8`. At `k=8,9` the failure is stronger: `eta>=1`, so the quoted Theorem 160/164 hypothesis itself fails.

### 1.3 Exact coupling ceilings at the minimal torus `L=8` (`n=2`)

| `k` | exact `beta_max(L=8)` | next integer infeasible | `beta_W=k+2` feasible? |
|---:|---:|---:|:---:|
| 8 | 3 | 4 | no |
| 9 | 6 | 7 | no |
| 10 | 11 | 12 | no |
| 11 | 21 | 22 | yes |
| 12 | 38 | 39 | yes |

The `k=12` value `38` matches the prior wave's `k=12..16` table (`38,72,133,247,460`). At `k=10,beta_W=11` (the last feasible coupling on `L=8`) the exact ceiling is `L^4_max in [12^4,14^4)`, with `c(12)<=1/3<c(14)`: the full legal range there is the single even torus `L=8,10,12`.

---

## 2. Exact product-Haar kernel and diagonal-limit obstruction

### 2.1 Exact SU(2) Haar moments and product-Haar plaquette covariance

Parameterize `SU(2)` by unit quaternions `U=a_0 I+i(a_1 sigma_1+a_2 sigma_2+a_3 sigma_3)`, `a in S^3`, with Haar = normalized surface measure. For `p_i>=0`,
```
E[a_0^{2p_0} a_1^{2p_1} a_2^{2p_2} a_3^{2p_3}]
  = prod_i (2 p_i - 1)!! / (2^{sum p_i} (sum p_i + 1)!),
```
exact rational. Hence `E[a_0^2]=1/4`, `E[a_0^4]=1/8`, `E[Re Tr U]=2 E[a_0]=0`, and `Var(Re Tr U)=4 E[a_0^2]=1`. (`checks.py` S3 verifies all exactly.)

Let `Phi_x = Re Tr P_x` be the trace of the oriented unit plaquette in the `(0,1)` plane at `x` on `Z^4` or on a large torus. Under product Haar on all links:
- `E[Phi_x]=0` and `Var(Phi_x)=E[(Re Tr U_Haar)^2]=1`.
- If `x!=y`, the same-orientation translated plaquettes have different link sets; the only translations sharing any link are `y-x=+-e_0,+-e_1` (4 of them), and each still has a link in the symmetric difference. Pick such a link `l`: it appears in exactly one of the two trace words. Fixing all other links, the expectation of the trace word over the Haar link `U_l` (or `U_l^{-1}`) is zero because `E[U]=E[U^{-1}]=0`. Hence `Cov(Phi_x,Phi_y)=E[Phi_x Phi_y]=0`.

Therefore under product Haar the exact covariance kernel is `R(z)=delta_{z,0}` (on any torus where the stencil does not wrap, in particular the diagonal tori `L_k=2^k L_{0,k}` with `L_{0,k}>=8`).

### 2.2 Exact two-point kernel of canonical smeared fields

Take `a_k=2^{-k}a_0`, `L_k=2^k L_{0,k}` with `L_{0,k}->infinity`, and the canonical smeared field (`T=C_c^infinity({t>0} x R^3)`)
```
O_k(f) = Z_k sum_{x in Lambda_{L_k}} a_k^4 f(a_k x) Phi_x .
```
For `f,g in T`, let `t=tau/a_k`. Under product Haar, by `R(z)=delta_{z,0}` the finite-torus covariance is exactly
```
Cov_{mu_k}( O_k(f), O_k(g)(tau) )
  = Z_k^2 a_k^8 sum_{x in Lambda_{L_k}} f(a_k x) g(a_k(x - t e_0)) .
```
As `k->infinity`, for smooth compactly supported `f,g` and `t a_k -> tau` (no wrapping because `tau` fixed and the support of `f` lies in a fixed physical time window), the Riemann sum satisfies
```
a_k^4 sum_{x in Lambda_{L_k}} f(a_k x) g(a_k(x-t e_0))
  -> integral f(t,x) g(t-tau,x) dt dx .
```
Thus, whenever `Z_k a_k^2 -> c in [0,infinity]`,
```
Cov -> K_{f,g}(tau) = c^2 integral f(t,x) g(t-tau,x) dt dx .
```
For `g=f` write `K_f(tau)=c^2 integral f(t,x) f(t-tau,x) dt dx`.

### 2.3 Trichotomy in `Z_k a_k^2` and obstruction to a nontrivial Def.-44 limit

Any diagonal continuum limit from canonical fields requires the `tau=0` covariance `Cov(O_k(f),O_k(f))` to converge finite for every `f`, so along any convergent diagonal sequence `Z_k a_k^2` has a limit in `[0,infinity]` (at least for a nonzero observable family and a sequence; a divergent or nonconvergent scaling cannot give finite two-point functions). There are three cases.

1. **`Z_k a_k^2 -> 0` (includes every uniformly bounded renormalization `sup_k Z_k<infinity`, which gives `|Z_k| a_k^2 <= M a_0^2 4^{-k}->0`).** Then `K_{f,g}->0` for all `f,g,tau`. Every canonical smeared field has zero limiting norm and zero two-point functions: the limit is **trivial** (`H = C Omega`), so the Def.-44 nontriviality hypothesis fails.
2. **`Z_k a_k^2 -> c in (0,infinity)`.** Then `K_f(0)=c^2 ||f||_2^2>0`. Since `f in C_c^infinity((0,infinity) x R^3)` has compact support in time,
```
K_f'(0+) = -c^2 integral f(t,x) partial_t f(t,x) dt dx
         = -c^2/2 integral partial_t(f(t,x)^2) dt dx = 0,
```
because `f` vanishes at the ends of its time support. But `K_f(tau)=0` for `tau` larger than the time diameter of the support, while `K_f(0)>0`; so `K_f` is nonconstant. On the other hand, a diagonal limit of reflection-positive finite-torus measures has two-point functions of the form `integral e^{-tau E} dnu_f(E)` with `nu_f` a positive finite measure on `[0,infinity)` (the diagonal finite-torus transfer-matrix spectral representation; equivalently `K_f` is completely monotone). A completely monotone function on `[0,infinity)` is nonincreasing and convex, with derivative nondecreasing and `<=0`; if its right derivative at `0` is `0`, then its derivative vanishes for all `tau>=0`, so it is constant. This contradicts `K_f` nonconstant. Hence this limit cannot be a reflection-positive Def.-44 continuum limit.
3. **`Z_k a_k^2 -> infinity`.** Then `Cov(O_k(f),O_k(f)) -> infinity` for every nonzero `f`; no finite Def.-44 diagonal limit exists.

**Conclusion (`COUNTEREXAMPLE`, model class):** for zero-coupling Wilson/product Haar on the diagonal dyadic tower, **no choice of field renormalization `Z_k` produces a nontrivial Def.-44 diagonal continuum limit** built from the canonical bounded plaquette field. The only convergent case is the trivial zero limit; any nonzero finite rescaling produces a non-reflection-positive temporal autocorrelation; any faster rescaling diverges. In particular uniform boundedness `sup_k Z_k<infinity` (the standard Theorem A′ regularity hypothesis) forces the trivial limit.

### 2.4 The model satisfies the full `(H1)+(H2)+BP` chain

Product Haar is the Wilson measure at `beta_W=0`. At `beta_W=0`, `q=0`, so `eta=K_b=h=0`, `c_L=0` for every `k,L`, and the exact Cor. 165/166 criterion holds on **all** even tori of every size for every `n>=2`: `(H1)` `BP(n,1/2)` holds on all tori with uniform `varpi_0=1/2`. For the dyadic straight-path maps, product Haar is the Haar refinement of product Haar: each block link is the product of independently Haar-distributed fine links, and disjoint blocks use disjoint fine links. Theorem 110 gives the exact split inequality with `C_{A,j}=1` and `C_{B,j}=(n_j/(2 n_{j-1}))^4=1` (since `n_j=2 n_{j-1}`), hence `Gamma=1` uniformly. Corollary 102 then gives `BP(n_k, varpi)` with `varpi=min(1/2,1/1)/1=1/2` on every diagonal fine torus, and the bootstrap includes all intermediate product-Haar block laws. Yet the diagonal limit has no nontrivial canonical field limit.

Thus nontriviality of the `A'` diagonal limit is not a consequence of all-tori `(H1)`, exact `(H2)`, or the Cor. 102 `BP` conclusion even for reflection-positive gauge-invariant Wilson-family measures at zero coupling. It is a genuinely separate hypothesis (requiring the actual tuned weak-coupling Wilson dynamics), and uniform `Z_k` regularity cannot manufacture it.

---

## 3. Exact diagonal volume-growth boundary

On the diagonal family `L_k=2^k L_{0,k}` and lattice spacing `a_k=2^{-k}a_0`,
```
L_k a_k = (2^k L_{0,k})(2^{-k}a_0) = L_{0,k} a_0 .
```
The Cor. 166 range requires `L_{0,k}` even and `2n_0+4 <= L_{0,k} <= L_max_even(k,beta_k)`. At `n_0=2` the legal minimum is `L_{0,k}=8`:

- The fine side diverges: `L_k=8*2^k -> infinity`, so `L_k -> infinity` alone holds.
- The physical side is constant: `L_k a_k = 8 a_0`, and the physical 4-volume is fixed at `8^4 a_0^4=4096 a_0^4`. This violates the diagonal continuum requirement `L_k a_k -> infinity`.

Conversely, the corridor does admit volume-growing diagonals: exact certified ceilings for `beta_W=k+2` are `L_max_even=31654` at `k=11` and `531223100504` at `k=12` (strictly increasing), and for `k>=12` the quoted ceiling `e^{2^k/(17k)}` satisfies `2^k/(17k) >= 4096/204 > 20` and increases, so an even integer `L_{0,k}` with `e^{2^k/(17k)}/4 < L_{0,k} <= e^{2^k/(17k)}` exists and tends to infinity, inside the legal range. Thus `L_{0,k}->infinity` is a genuine extra condition not enforced by `L_k->infinity` or by the Cor. 166 upper range; any diagonal-limit theorem must state it explicitly.

---

## 4. Ledger status change

- **Moved (coarse `(H1)`/`A'` row):** exact lower-`k` boundary of the finite-torus entrywise corridor (`k>=11` instead of quoted `k>=12`; exact failure at `k=8,9,10`), extended exact coupling ceilings `beta_max(L=8)` for `k=8..12`, complete exact product-Haar kernel and `Z_k a_k^2` trichotomy with full `(H1)+(H2)+BP` verification, and exact diagonal volume-growth boundary (`L_k a_k=L_{0,k}a_0`).
- **Labels:** exact rational/integer certificates and algebra: `PROVED`; product-Haar obstruction: `COUNTEREXAMPLE` in the model class (zero-coupling product Haar), not actual tuned Wilson; all-tori `(H1)`, diagonal `(H2)`, Def.-44 existence/nontriviality/regularity, `(M1)-(M4)` for actual tuned 4D SU(2) Wilson: remain `OPEN`.
- **Scope lock:** no toy, finite-model, or zero-coupling result is presented as an actual 4D SU(2) Wilson proof; no continuum mass gap or Clay claim.

## 5. Reproduction and credits

- `python3 checks.py` -> `checks.log`: **TOTAL PASS=87 FAIL=0**, pure Python 3 stdlib (`fractions`, `math`, `os`), deterministic, no network; only exact integer/Fraction comparisons are certificates; decimal logs are readability only.
- Internal inputs (read-only, credited): prior-wave exact finite-torus corridor certificate and the `(H1)` survey (`research/H1_PROBE.md`, quoted Cor. 165/166, Prop. 168 and §3.1 re-optimization), the repaired diagonal-limit consumer analysis (`research/THEOREM_A_TO_SMITH.md`, `research/M3_PROBE.md`, Def.-44 / Theorem A′ canonical smeared field class), and the stalled adversarial exploration plan for this ledger row. No external files or unlicensed material copied; no network used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
