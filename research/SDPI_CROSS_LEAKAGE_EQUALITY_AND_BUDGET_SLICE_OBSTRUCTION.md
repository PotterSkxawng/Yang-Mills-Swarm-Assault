# Equality structure of SDPI cross-leakage and failure of general-k (K0,K1) budget-slice endpoint optimality

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: independent Loewner/Schur proof of `delta^2 <= alpha*beta*kappa` and `delta^2 <= alpha*beta0*kappa/(1-kappa)`, together with a complete three-link equality characterization (support/eigenspace conditions for equality in `delta^2 <= rho2*beta`, `rho2 <= alpha*kappa`, and `beta <= beta0/(1-kappa)`). `COUNTEREXAMPLE`: the `k=1` boundary-branch endpoint optimality theorem for the linear `(K0,K1)` budget slice `K0+lambda*K1=B` does **not** extend to all finite horizons `k`: at `k=18`, `a=0`, `m=1` there is an exact rational boundary-branch slice with `K0=10^8` (times `n0`), `K1/n0=29/100`, on which the interior point `K1/n0=29/100` gives strictly smaller `Gamma_k` (strictly larger `Phi_k=1/(2 Gamma_k)`) than both endpoints `K1=0` and `K1=K1^{(k)}`. `PROVED` algebra: exact curvature criterion at critical points, `sign g_k''(t_c)=sign(D_k'(t_c)-D_k(t_c)^2 R_k(x_c))`, explaining the failure; `k=1` endpoint optimality re-proved cleanly via `D_1'/D_1^2=t<1=R_1(x)`. `OPEN`: actual 4D SU(2) Wilson all-`f` level-uniform `(M1)-(M4)`, `(H1)`, A' package; no Wilson instantiation claim is made. |
| Scope | Finite-dimensional positive Hilbert blocks, exact rational scalar-frontier product optimization, exact rational certificates. The budget-slice result is an algebraic statement about the boundary-branch scalar relaxation and does not contradict any infinite-product or fixed-pair optimizer theorem; no toy, scalar-block, or conditional result is presented as an actual 4D SU(2) Wilson theorem. |
| Constants | Equality witnesses: scalar `(A,C,D,Bc)=(1,1/3,10/9,11/10)` gives `alpha=1, beta0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`; non-scalar rational block `A=diag(2,1), C=(1,0)^T, D=1, Bc=diag(2,1)` gives `alpha=2, beta0=1, kappa=1/2, beta=2, delta^2=2=alpha*beta0*kappa/(1-kappa)`. Strict block `A=D=I2, C=diag(1/2,0), Bc=diag(1,2)` gives `alpha=4/3, beta0=2, kappa=1/4, beta=2, delta^2=4/9 < 2/3 =alpha*beta*kappa < 8/9=alpha*beta0*kappa/(1-kappa)`; link (I) and link (III) fail while link (II) holds. Slice counterexample (`k=18`, normalized `n0=1`, `a=0`, `m=1`): `x0=K0/n0=10^8`, `t0=K1/n0=29/100`, `y_18 in (0.297088484294861..., 0.297088484294862...)`, `lambda=D_18(t0)/A_18(x0)=23381867.206718...`, `beta=B/n0=x0+lambda*t0=106780741.489948...`; exact rational `Gamma_18(t0) < Gamma_18(0)` with `Gamma(0)/Gamma(t0)-1 = 0.0012900032...`, and `Gamma_18(t0) < P_18(beta-lambda*hi)H_18(lo) < Gamma_18(y_18)` with lower-bound ratio `1.4751062e-5`. Scaled to `n0=2`: `K0=2*10^8`, `K1=29/50`, `B=K0+lambda*K1=2*beta`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=47 FAIL=0`). |
| One-line public summary | Exact equality classification for SDPI cross-leakage and an exact rational counterexample showing that the k=1 optimal-budget-slice endpoint theorem fails at finite horizon k=18. |
| Opening exploited | The prior finite-horizon optimizer report and its explicitly open question whether the `k=1` linear-slice endpoint theorem persists for `k>=2`; a prior stalled opening (equality characterization of cross-leakage plus joint `(K0,K1)` budget slices at `k>=2`); prior cross-leakage and sharp-closure algebra; prior optimizer, audit, and certification state. |
| Ledger item moved | Campaign C07 item C07-L2: cross-leakage sharpness is sharpened from "scalar equality" to a complete eigenspace/support equality characterization (`PROVED` algebra); "optimized K0,K1" gains an exact correction/obstruction: finite-`k` endpoint optimality is a `k=1` phenomenon only, refuted at `k=18` by an exact rational counterexample (`COUNTEREXAMPLE`), with an exact curvature criterion; Wilson instantiation remains `OPEN` at the named measure leaves `(M1)-(M4)+(H1)+A'`. |

---

## 0. Opening exploited -> result -> ledger change

**Opening.** A prior finite-level optimizer report proved that at fixed `(K0,K1)` the finite-horizon objective `Phi_k(m)=min(1/2,1/(u0+m))/Gamma_k(m)` has the exact boundary/interior optimizer, with `Gamma_k(m)=P_k(K0/n0)H_k(m;K1)` and `m_k*` independent of `K0`. For the joint `(K0,K1)` allocation it proved only a `k=1` linear-slice theorem: on the boundary branch `K0+lambda*K1=B` (`a=0,m=1,u=2`), the minimum of `Gamma_1` is at an endpoint, with crossover `B=2*lambda-4` in the `n0=2` normalization. That report explicitly states: "this is not a general-`k` endpoint claim (for larger `k` the log-product need not be concave along slices, and we make no such claim)." Separately, the cross-leakage bound `delta^2<=alpha*beta*kappa` had scalar equality examples and general-block strict examples, but no complete equality classification.

**Result.** This report supplies:

1. An independent factorization/Schur proof of both cross-leakage inequalities and an exact three-link equality characterization (Theorem 2), with rational equality and strictness witnesses (Section 2).
2. The exact second-derivative structure of the boundary-branch slice objective, proving `k=1` endpoint optimality by curvature and identifying the exact critical-point criterion `g_k''(t_c)=D_k'(t_c)-D_k(t_c)^2 R_k(x_c)` (Section 3).
3. An exact rational counterexample at `k=18` on a legitimate boundary-branch slice (`a=0,m=1`, `t0=29/100<y_18`) where the interior point `t0` strictly beats both endpoints (Section 4). This refutes the naive extension of the `k=1` endpoint theorem to all finite horizons, while leaving the prior `k=1` theorem and fixed-`(K0,K1)` theorems intact.
4. An explicit Wilson-scope statement: the equality classification shows the worst-case Gram closure `C_B*` is attained only under non-generic alignment/support conditions; actual 4D SU(2) Wilson instantiation still requires `(M1)-(M4)+(H1)+A'` and remains `OPEN` (Section 5).

**Ledger change.** C07-L2 moves from "cross-leakage equality only witnessed on scalar blocks; joint `(K0,K1)` budget-slice structure open for `k>=2`" to: equality characterized by exact eigenspace/support conditions (`PROVED` algebra) and general-`k` endpoint optimality refuted at `k=18` by an exact rational counterexample with a curvature criterion (`COUNTEREXAMPLE`); actual Wilson instantiation is unchanged and `OPEN` at the named leaves.

---

## 1. Setup and independent cross-leakage proof

Let `H=H_c + H_v` be finite-dimensional complex Hilbert spaces and let

```
T = [[ A, C ],
     [ C*, D ]]
```

be positive definite, with `A>0` on `H_c`, `D>0` on `H_v`, and `C: H_v -> H_c`. Put

```
S := A - C D^{-1} C*   (>0),      D_A := D - C* A^{-1} C  (>0),
T_A := diag(0, I_{H_v}),          T_B := diag(B_c, 0),     B_c >= 0 on H_c,
alpha := ||D_A^{-1}||,
beta0 := ||A^{-1/2} B_c A^{-1/2}||,
beta  := ||S^{-1/2} B_c S^{-1/2}|| = ||B_c^{1/2} S^{-1} B_c^{1/2}||,
kappa := ||A^{-1/2} C D^{-1} C* A^{-1/2}||,
delta^2 := ||T_A T^{-1} T_B^{1/2}||^2 = ||D^{-1} C* S^{-1} B_c^{1/2}||^2.
```

(The identities `(T^{-1})_{vv}=D_A^{-1}`, `(T^{-1})_{vc}=-S^{-1}CD^{-1}`, and the inner-factor definition of `beta` are standard block-inversion identities; the first two are checked on the rational examples in `checks.py`.)

Set

```
X := A^{-1/2} C D^{-1/2} : H_v -> H_c,
M := X* X = D^{-1/2} C* A^{-1} C D^{-1/2} : H_v -> H_v,
K := C* A^{-1} C = D_A -?  (K = D - D_A = C* A^{-1} C) : H_v -> H_v,
```

so `kappa = ||M|| = ||X||^2` and `S = A^{1/2}(I - X X*) A^{1/2}`, `D_A = D^{1/2}(I - M) D^{1/2}`.

**Theorem 1 (`PROVED`; independent route).** For every such positive block with `kappa<1`,

`delta^2 <= alpha*beta*kappa` and `delta^2 <= alpha*beta0*kappa/(1-kappa)`.

*Proof.* Factor

`delta^2 = ||L R||^2`, `L := D^{-1} C* S^{-1/2} : H_c -> H_v`, `R := S^{-1/2} B_c^{1/2} : H_c -> H_c`.

Then `||R||^2 = beta` and `||L||^2 = rho2`, where

`rho2 := ||D^{-1} C* S^{-1} C D^{-1}||`.

Submultiplicativity gives `delta^2 <= rho2*beta`. To bound `rho2`, use the Woodbury identity

`S^{-1} = A^{-1} + A^{-1} C D_A^{-1} C* A^{-1}`

(verified by direct multiplication using `S A^{-1} C = C D^{-1} D_A`). Hence

`C* S^{-1} C = K + K D_A^{-1} K`,

and therefore, with `M = D^{-1/2} K D^{-1/2}` and `D_A^{-1} = D^{-1/2}(I-M)^{-1} D^{-1/2}`,

`D^{-1} C* S^{-1} C D^{-1} = D^{-1/2} [M + M(I-M)^{-1}M] D^{-1/2} = D^{-1/2} M(I-M)^{-1} D^{-1/2}`.

Since `0 <= M <= kappa I` and `M` commutes with `(I-M)^{-1}`,

`M(I-M)^{-1} <= kappa (I-M)^{-1}`,

so

`D^{-1} C* S^{-1} C D^{-1} <= kappa D^{-1/2}(I-M)^{-1}D^{-1/2} = kappa D_A^{-1} <= kappa alpha I`.

Thus `rho2 <= kappa alpha` and `delta^2 <= alpha*beta*kappa`. Finally `S = A^{1/2}(I-XX*)A^{1/2} >= (1-kappa)A` because `||XX*||=kappa`; hence `S^{-1} <= (1-kappa)^{-1} A^{-1}`, and sandwiching by `B_c^{1/2}` gives `beta <= beta0/(1-kappa)`. Therefore `delta^2 <= alpha*beta0*kappa/(1-kappa)`. QED.

---

## 2. Exact equality characterization

Assume `0<kappa<1` and `B_c != 0` (so `beta,beta0>0`; the edge cases are treated after the theorem). Define the three operators

`L := D^{-1} C* S^{-1/2}`,  `R := S^{-1/2} B_c^{1/2}`,  `rho2 := ||L||^2 = ||D^{-1} C* S^{-1} C D^{-1}||`,

and the top eigenspaces

`E_R := ker(R* R - beta I)  subset H_c`,   `E_L := ker(L* L - rho2 I)  subset H_c`.

Also put `d := 1 / [alpha (1 - kappa)]`.

**Theorem 2 (`PROVED`; three-link equality characterization).**

1. **(Submultiplicativity link)** `delta^2 = rho2*beta` if and only if there exists a nonzero `u in E_R` such that `R u in E_L`. Equivalently, the top singular space of `R` maps under `R` into a top singular vector of `L`.
2. **(Second link)** `rho2 = alpha*kappa` if and only if there exists a nonzero `z in H_v` such that

   `D z = d z` and `K z = kappa d z`, with `d = 1/[alpha(1-kappa)]`.

   Equivalently, `z` is a simultaneous eigenvector of `D` and `M = D^{-1/2}KD^{-1/2}` with eigenvalues `d` and `kappa`, and `d` is tied to `alpha` by `d=1/[alpha(1-kappa)]`.
3. **(Third link)** `beta = beta0/(1-kappa)` if and only if there exists a nonzero `u in H_c` such that

   `A^{-1/2} B_c A^{-1/2} u = beta0 u` and `X X* u = kappa u`

   (the two top eigenspaces intersect nontrivially). Equivalently, with `v=A^{-1/2}u != 0`,

   `B_c v = beta0 A v` and `C D^{-1} C* v = kappa A v`.
4. **Full equalities.**
   - `delta^2 = alpha*beta*kappa` iff (1) and (2) hold.
   - `delta^2 = alpha*beta0*kappa/(1-kappa)` iff (1), (2), and (3) hold.
5. **Edge cases.** If `kappa=0` (equivalently `C=0`) or `beta=0` (equivalently `B_c=0`), then `delta^2=0`, so both inequalities are equalities for every block.

*Proof.*

**(1)** If `delta^2=rho2*beta`, take a unit vector `u` maximizing `u |-> ||L R u||^2` on `H_c` (finite dimension). Then `rho2*beta = delta^2 = ||L R u||^2 <= rho2 ||R u||^2 <= rho2*beta`, so both inequalities are equalities: `||R u||^2=beta` (that is `u in E_R`) and `||L(Ru)||^2=rho2||Ru||^2`, which forces `Ru in E_L` because `L* L <= rho2 I`. Conversely, if `0 != u in E_R` and `Ru in E_L`, then `delta^2 >= ||L R u||^2/||u||^2 = rho2 ||Ru||^2/||u||^2 = rho2*beta`; combined with `delta^2 <= rho2*beta` gives equality.

**(2)** Write `LL* = D^{-1} C* S^{-1} C D^{-1} = D^{-1/2} M(I-M)^{-1} D^{-1/2}` and `D_A^{-1} = D^{-1/2}(I-M)^{-1}D^{-1/2}`. The proof of Theorem 1 gives the PSD decomposition

`kappa alpha I - L L* = kappa(alpha I - D_A^{-1}) + kappa D_A^{-1} - L L*`

with

`kappa D_A^{-1} - L L* = D^{-1/2}(I-M)^{-1/2} (kappa I - M) (I-M)^{-1/2} D^{-1/2} >= 0`,

and `alpha I - D_A^{-1} >= 0`. Hence `||L||^2 = kappa alpha` iff there is a unit vector `v in H_v` annihilated by both PSD terms:

`D_A^{-1} v = alpha v`,   `(kappa I - M)(I-M)^{-1/2}D^{-1/2} v = 0`.

Put `z := (I-M)^{-1/2} D^{-1/2} v`. Then `M z = kappa z`. Also `v = D^{1/2}(I-M)^{1/2}z`; the first condition becomes

`D^{-1/2}(I-M)^{-1/2} z = alpha D^{1/2}(I-M)^{1/2} z`.

Using `Mz=kappa z` gives `(1-kappa)^{-1/2} D^{-1/2}z = alpha (1-kappa)^{1/2} D^{1/2}z`, i.e. `z = alpha(1-kappa) D z`, so `D z = d z` with `d=1/[alpha(1-kappa)]`. Then `M z = kappa z` is equivalent to `K z = kappa d z` because `D^{-1/2}z = d^{-1/2}z`. Conversely, if `Dz=d z` and `Kz=kappa d z`, then `Mz=kappa z` and `D_A^{-1}z = d^{-1}(1-kappa)^{-1}z = alpha z`; also `LL* z = alpha kappa z`, so `rho2=alpha kappa`.

**(3)** Recall `beta = ||S^{-1/2}B_c^{1/2}||^2 = sup_{v != 0} ||B_c^{1/2}v||^2 / <v,Sv>` and `beta0 = sup_{v != 0} ||B_c^{1/2}v||^2 / <v,Av>`. Since `S = A^{1/2}(I-XX*)A^{1/2} >= (1-kappa)A` and `XX* <= kappa I`,

`||B_c^{1/2}v||^2 / <v,Sv> <= (1-kappa)^{-1} ||B_c^{1/2}v||^2 / <v,Av> <= beta0/(1-kappa)`.

Equality `beta=beta0/(1-kappa)` iff some nonzero `v` attains both inequalities: `v` is a maximizer of the `beta0` Rayleigh quotient, i.e. `B_c v = beta0 A v` (equivalently `u=A^{1/2}v` satisfies `A^{-1/2}B_cA^{-1/2}u=beta0 u`), and `<v,(S-(1-kappa)A)v>=0`. But `S-(1-kappa)A = A^{1/2}(kappa I-XX*)A^{1/2}`, so the second condition is `XX*u=kappa u` with `u=A^{1/2}v`. Translating back gives `C D^{-1}C* v = kappa A v`.

**(4)** The chains `delta^2 <= rho2*beta <= alpha*kappa*beta` and `beta <= beta0/(1-kappa)` show that equality in either displayed bound holds iff the corresponding links are equalities. **(5)** Immediate from `delta^2 = ||D^{-1}C*S^{-1}B_c^{1/2}||^2`. QED.

**Corollary 2.1 (scalar blocks, `PROVED`).** On scalar `2 x 2` blocks all three links hold automatically: `beta=beta0/(1-kappa)`, `delta^2=alpha*beta*kappa=alpha*beta0*kappa/(1-kappa)`.

**Corollary 2.2 (non-scalar equality exists, `PROVED`).** Equality in the full three-norm bound does not force scalar data. Let `H_c=C^2`, `H_v=C`,

`A=diag(2,1)`, `C=(1,0)^T`, `D=1`, `B_c=diag(2,1)`.

Then `S=I`, `K=1/2`, `D_A=1/2`, and

`alpha=2`, `beta0=1`, `kappa=1/2`, `beta=2`, `delta^2=2 = alpha*beta0*kappa/(1-kappa)`.

All three equality links hold: `d=1=D`; `z=1` satisfies `Kz=1/2=kappa d`; `u=e_1` (or `v=e_1`) satisfies `B_c v=beta0 A v` and `C D^{-1}C*v=kappa A v`; `R*R=B_c=diag(2,1)` and `L*L=diag(1,0)` have the common top direction `e_1` (with `S=I`). This rational block shows equality is not restricted to scalar `2 x 2` blocks, but the conditions of Theorem 2 are exact alignment conditions.

**Corollary 2.3 (strict non-scalar witness, `PROVED`/`COUNTEREXAMPLE` to universal equality).** Let `A=D=I_2`, `C=diag(1/2,0)`, `B_c=diag(1,2)`. Then

`alpha=4/3`, `beta0=2`, `kappa=1/4`, `beta=2`, `delta^2=4/9`,

so `delta^2=4/9 < 2/3 = alpha*beta*kappa < 8/9 = alpha*beta0*kappa/(1-kappa)`. Here link (2) **holds** (`d=1`, `Dz=z`, `K e_1=(1/4)e_1=kappa d e_1`), while link (1) fails (`E_R=span(e_2)`, `E_L=span(e_1)`, and `R` preserves the coordinate axes) and link (3) fails (`beta=2<8/3`, top spaces of `B_c` and `C D^{-1}C*` are `span(e_2)` and `span(e_1)`). This isolates that the strictness can come from the range-alignment and Schur links independently of the scalar-vs-non-scalar structure.

---

## 3. Joint `(K0,K1)` optimization on boundary-branch budget slices

### 3.1 Normalized slice objective

Fix `a=0`, so `u0=1`. On the boundary branch `m=1`, `u=2`, `r=2`, the sharp per-level closure is `C_B*(n_j)=(1+K0/n_j)(1+2K1/(n_j-K1))` and the finite-horizon rate is `Phi_k=1/(2 Gamma_k)`. Normalize `x=K0/n0`, `t=K1/n0`, `beta=B/n0` (for a budget line `K0+lambda K1=B`, `lambda>0`), so the slice is

`x = beta - lambda t`,   `t in [0, t_max]`,   `t_max := min(beta/lambda, y_k)`,

where `y_k` is the finite-level boundary threshold satisfying `q_k(1)=1`, i.e.

`2 sum_{j=0}^{k-1} t/(2^j + t) = 1`   at `t=y_k`.

For `0 <= t <= y_k` the boundary `m=1` is indeed the optimizer at `(x,t)`. Here

`P_k(x) = prod_{j<k} (1+x/2^j)`, `H_k(t)=prod_{j<k}(1+t/2^j)/(1-t/2^j)`, `Gamma_k(t)=P_k(beta-lambda t)H_k(t)`.

Define

`A_k(x) := sum_{j<k} 1/(2^j+x)`, `D_k(t) := sum_{j<k} [1/(2^j+t)+1/(2^j-t)]`,

`R_k(x) := -A_k'(x)/A_k(x)^2 = [sum_{j<k}(2^j+x)^{-2}] / A_k(x)^2 in [1/k, 1]` (Cauchy-Schwarz gives the lower bound).

Then

`g_k(t) := log Gamma_k(t)`,   `g_k'(t) = D_k(t) - lambda A_k(beta-lambda t)`,

`g_k''(t) = D_k'(t) + lambda^2 A_k'(beta-lambda t)`.

At any critical point `t_c` with `x_c=beta-lambda t_c>0`, `lambda=D_k(t_c)/A_k(x_c)`, so

`g_k''(t_c) = D_k'(t_c) - D_k(t_c)^2 R_k(x_c)`.   (3.1)

### 3.2 The `k=1` endpoint theorem persists (`PROVED`)

For `k=1`, `D_1(t)=2/(1-t^2)`, `D_1'(t)=4t/(1-t^2)^2`, so `D_1'(t)/D_1(t)^2=t`; and `R_1(x)=1`. Thus at every critical point with `t_c<1`,

`g_1''(t_c) = D_1(t_c)^2(t_c-1) < 0`.

Hence every critical point is a strict local maximum of `Gamma_1`, so the minimum of `Gamma_1` is at an endpoint (`t=0` or `t=t_max`), recovering the prior `k=1` theorem (in the original `n0=2` normalization the crossover is `B=2*lambda-4`). The clean curvature proof also shows why `k=1` is special: `R_1` is identically at its maximum `1`, while `D_1'/D_1^2=t<1`.

### 3.3 General-`k` curvature criterion and why it can fail (`PROVED`)

By (3.1), a critical point is a local minimum of `Gamma_k` (hence a possible interior maximizer of `Phi_k`) as soon as `D_k'(t_c)/D_k(t_c)^2 > R_k(x_c)`. Since `R_k(x) -> 1/k` as `x -> infinity`, while `D_k'(t)/D_k(t)^2` can exceed `1/k` for `k>=12` on the admissible boundary range `t<=y_k` (for example `max_{t<=y_12} D_12'/D_12^2` is about `0.0902 > 1/12 = 0.0833`), the curvature test can change sign at large `x` and large `k`. The next section gives an exact rational instance at `k=18`.

Note that for fixed `(x,t)` the fixed-pair optimizer theorems (boundary iff `2 sum t/(2^j+t)<=1`, unique interior `m>1` otherwise) are untouched; the issue is only the minimization of `Gamma_k` along the slice.

---

## 4. Exact rational counterexample at `k=18` (`COUNTEREXAMPLE`)

Choose normalized parameters (`n0=1`; scale by any `n0>0`):

`k=18`,   `a=0`,   `m=1`,   `x0=10^8`,   `t0=29/100`.

Define the rational numbers

`A18 := sum_{j=0}^{17} 1/(2^j+x0)`,   `D18 := sum_{j=0}^{17} [1/(2^j+t0)+1/(2^j-t0)]`,

`lambda := D18/A18 > 0`,   `beta := x0 + lambda*t0`.

Take the budget slice `K0 + lambda K1 = B` with normalized `beta=B/n0` (so in `n0=2` units, `K0=2*10^8`, `K1=29/50`, `B=2*beta`). Let `(lo,hi)` be the exact rational bracket of the finite boundary threshold `y_18` obtained by bisection on the strictly increasing rational function `q(t)=2 sum_{j=0}^{17} t/(2^j+t)`; `checks.py S2.2` certifies

`q_18(lo) < 1 < q_18(hi)`,   `t0 = 29/100 < lo < y_18 < hi`,

and `q_18(t0)<1` (so `(x0,t0)` lies in the boundary branch). Exact rational checks in `checks.py S2.3-S2.7` certify:

1. **Criticality:** `D_18(t0) - lambda A_18(x0) = 0` exactly by construction of `lambda`; `x(hi)=beta-lambda hi > 0`.
2. **Strict local minimum:** with `D_18'(t0)=sum_{j<18}[(2^j-t0)^{-2}-(2^j+t0)^{-2}]` and `R_18(x0)=sum_{j<18}(2^j+x0)^{-2}/A_18(x0)^2`, one has exactly `D_18'(t0) - D_18(t0)^2 R_18(x0) > 0`. Since `g_18'(t0)=0`, `t0` is a strict local minimum of `g_18`, hence a strict local maximizer of `Phi_18=1/(2 Gamma_18)`.
3. **Interior beats the `K0`-endpoint `t=0`:** exact `Fraction` comparison of

   `Gamma_18(t0) = P_18(x0) H_18(t0)` vs `Gamma_18(0) = P_18(beta)`

   gives `Gamma_18(t0) < Gamma_18(0)`, with `Gamma(0)/Gamma(t0)-1 = 0.0012900032...` (i.e. `Phi(t0)` is about `0.129%` larger than at the `K0`-only endpoint).
4. **Interior beats the `K1`-endpoint `t=y_18`:** for `t in [lo,y_18]`, `P_18(beta-lambda t) >= P_18(beta-lambda*hi)` (as `beta-lambda y_18 > beta-lambda*hi>0` and `P_18` is increasing) and `H_18(t) >= H_18(lo)` (as `H_18` is increasing on `[0,1)`). Hence `Gamma_18(y_18) > P_18(beta-lambda*hi) H_18(lo)`. Exact `Fraction` comparison certifies

   `Gamma_18(t0) < P_18(beta-lambda*hi) H_18(lo)`,

   with `[P_18(beta-lambda*hi) H_18(lo)]/Gamma_18(t0)-1 = 1.4751062e-5...`. Therefore `Gamma_18(t0) < Gamma_18(y_18)` strictly.

At the endpoint `t=y_18` the fixed-pair optimizer has `q_18(1)=1`, so the boundary `m=1` value coincides with the true fixed-pair optimum there; at `t=0`, `K1=0` and boundary `m=1` is also exact. Hence the interior boundary-branch point `t0=29/100` strictly beats both endpoints of the full optimized objective restricted to this slice. This is an exact rational `COUNTEREXAMPLE` to extending the prior `k=1` linear-slice endpoint theorem to all finite horizons `k`; it does not assert anything about the minimal failing `k` (we verified `k=18` exactly, and numerically observed failure already at `k=17` with larger `x`, `k<=16` not analyzed here), nor about non-linear slices, nor about the fixed-`(K0,K1)` optimizer theorem.

---

## 5. Wilson instantiation status (explicitly `OPEN`; no toy-to-Wilson promotion)

Nothing in Sections 2-4 proves an actual 4D SU(2) Wilson statement. The Wilson-side bookkeeping is:

1. **Any level-uniform `alpha<=1+a` forces `a>=0`.** The quoted product-Haar/single-fine-plaquette trial lower bound gives `alpha >= n/(n+1)+beta_W^2/[16(n+1)^2] > 1-1/n`; if `alpha<=1+a` holds with a single `a` independent of the level `n`, then `a >= -1/(n+1)` for all `n` (at fixed `beta_W`), hence `a>=0`. (`checks.py S3.1` certifies the rational inequality `n/(n+1)>1-1/n` and that any fixed rational `a<0` fails at large `n`.)
2. **Equality is non-generic.** Theorem 2 shows the worst-case per-level closure `C_B*(n)` is attained only when all three links align: a top right singular vector of `R` lands in the top eigenspace of `L`, a simultaneous eigenvector of `D` and `M` attains `alpha`, and the top eigenspaces of `A^{-1/2}B_cA^{-1/2}` and `XX*` intersect. Generic non-scalar blocks are strict (Corollary 2.3). Any future Wilson measure estimate exploiting block structure could in principle beat `C_B*`; conversely, absent all-`f` measure bounds, the worst-case optimizer constants of this report remain the correct universal constants for the stated three-norm hypothesis class.
3. **Exact open leaves for C07-L2 Wilson instantiation (unchanged):** all-`f` level-uniform `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` (or `K1/n^2`), `(M3)` fixed margin `alpha<=1+a` (`a>=0`), `(M4)` uniformity of `(K0,K1,a)` on all intermediate non-Wilson tower laws, `(H1)` coarse `BP` on all tori, and the A' diagonal-limit/nontriviality/regularity package. No actual Wilson `(M1)-(M4)+(H1)` proof or counterexample is supplied here.
4. **Scope caveat on the slice counterexample.** The `k=18` counterexample uses `K0/n0=10^8` and `K1/n0=0.29`; it is an exact algebraic illustration of the failure of a general-`k` optimization principle, not a claim that these constants are realized by (or admissible for) actual Wilson. On the Wilson side, the finite-level optimizer/consumer theorems remain `PROVED-CONDITIONAL` exactly as in the prior optimizer and conditional-chain reports.

---

## 6. Reproducibility and check inventory

`checks.py` is pure Python 3 standard library (`fractions.Fraction` only), deterministic, reads no files, and writes only stdout. Run:

```sh
python3 checks.py > checks.log 2>&1
```

`checks.log` records `SUMMARY PASS=47 FAIL=0`. Sections:

- **S1** (`15` checks): scalar extremizer identities and links; non-scalar full-equality rational block `A=diag(2,1), C=(1,0)^T, D=1, Bc=diag(2,1)`; strict rational block `A=D=I2, C=diag(1/2,0), Bc=diag(1,2)` isolating links (I)/(III); edge cases.
- **S2** (`27` checks): `k=1` curvature identity; exact `y_18` rational bracket and boundary-branch membership of `t0=29/100`; exact criticality and strict local-minimum sign at `t0`; exact rational comparisons `Gamma_18(t0)<Gamma_18(0)` and `Gamma_18(t0)<P_18(beta-lambda hi)H_18(lo)`; `n0=2` scaling; `Phi` reversal.
- **S3** (5 checks): rational Wilson-side necessary-condition bookkeeping `n/(n+1)>1-1/n` and failure of any fixed negative `a`.

All decimals in this report are displays of exact rational brackets/comparisons; the certified content is the exact `Fraction` comparison logged in `checks.log`.

---

## 7. Ledger adjudication, credit, labels, scope

| Item | Status after this report | Reason |
|---|---|---|
| C07-L2 cross-leakage | `PROVED` algebra (Theorems 1-2) + exact rational equality/strictness witnesses | Independent factorization proof and complete three-link equality characterization; non-scalar equality and strict blocks certified. |
| C07-L2 optimized `K0,K1` / joint budget slices | `PROVED` for `k=1` (curvature proof); `COUNTEREXAMPLE` for general `k` at `k=18`; exact curvature criterion | Exact rational boundary-branch slice with interior `t0=29/100` strictly beating both endpoints; explains failure via `g_k''(t_c)` sign. |
| C07-L2 finite-`n` exact product optimizer | Inherited `PROVED` algebra (prior finite-horizon and arbitrary-rate reports); untouched | Fixed-`(K0,K1)` optimizer theorems remain valid; our counterexample only refutes a general-`k` joint endpoint heuristic. |
| C07-L2 Wilson instantiation | `OPEN` | No actual all-`f` `(M1)-(M4)`, `(H1)`, or A' theorem; equality alignment shows worst-case closure is non-generic; finite-scale consumer results remain conditional. |

**Credit.** Internal mathematical inputs credited through the campaign ledger: prior cross-leakage reports (cross-leakage inequality, sharp closure, exact product optimizer), scalar saturation and threshold reports, chain-constant and hostile-audit reports, the finite-horizon optimizer report (`k=1` linear-slice endpoint theorem and its explicit open question), finite-`p=2` optimizer, arbitrary-coarse-rate optimizer, corrected conditional-chain reports, and the prior stalled opening (equality characterization and `k>=2` slices). External context as in prior reports (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; Yi Yu Zenodo 25530047 cite-only). No external material was copied; all proofs and exact checks here are original pure-stdlib work.

**Labels.** `PROVED`: Theorems 1-2, corollaries, `k=1` curvature proof, curvature criterion (3.1); exact rational identities and comparisons in `checks.py`. `COUNTEREXAMPLE`: the `k=18` rational boundary-branch slice refuting general-`k` endpoint optimality; the strict non-scalar block as a counterexample to universal equality. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, mass gap, continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
