# Weight-6 Channel Multiplicity, First-Order Stress Coefficient, and Exact Boundary for the Yang-Mills Increment-Birth Input

## Abstract

We give an exact rational recomputation, from the defining invariant tensors of the local gauge-invariant weight-6 dictionary in four dimensions, of the first-order dimension-6 channel and its stress-channel coefficient. The actual dictionary has dimension `500 = 20 + 270 + 210`; its `B_4` first-order multiplicity is **`889 = 36 + 473 + 380`** (with continuous-symmetry refinements `234` for `SO(4)` and `120` for `O(4)`), and the explicit gauge-invariant weight-6 word realizes the channel with exact coefficient `240`. We also prove the exact channel exponent law and adjudicate the boundary for the increment-birth estimate: after exact subtraction of channels of dimension `<= 5` (`{0,4,5}`), the full parity-truncated source has `sigma_fixed(kappa, theta) = max(1, kappa) - theta`, so at `theta = 0` the exact threshold is **`kappa < 2`**, with `eta_max = min(1, 2 - max(1, kappa))`. The older statement `sigma = 1, kappa < 1` is the formula obtained by dropping the Taylor order and applying it to the parity-forbidden `(m=0,d=6)` channel; it is void. Removing the first-order `d_C=6` channel alone is power-neutral. The actual four-dimensional `SU(2)` Wilson increment-birth estimate itself remains open; the exact missing analytic input is the residual-frame operator product expansion with exact dimension-`<=5` subtraction and exponent `sigma<2`.

**Scope.** All positive results below are exact finite representation theory, exact tensor-jet calculus, exact rational channel algebra, and finite rational probability testbeds. None is an actual four-dimensional `SU(2)` Wilson theorem or counterexample. The actual-Wilson increment-birth bound remains open.

---

## 1. Actual weight-6 dictionary and first-order multiplicity

Let `R^4` be the fundamental of the hyperoctahedral group `B_4` of all `384` signed permutation matrices, `L^2 = Lambda^2 R^4` (dimension `6`), and
`DF = (R^4 (x) L^2) / Lambda^3 R^4` (dimension `20`). The differentiated Bianchi relations in `Sym^2 R^4 (x) L^2` (dimension `60`) are
`R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab}` for `d in {0,1,2,3}` and `a<b<c`.
Exact rational row reduction of the `16` relation vectors gives rank **`15`**; the relation subspace is `B_4`-invariant over all `384` group elements, and the quotient character equals the Schur `(3,1)` character `h_3 h_1 - h_4` at every group element. Hence `J_4 = (Sym^2 R^4 (x) L^2)/R` has dimension `45`, and the actual weight-6 dictionary is

```
V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF),    dim V_6 = 20 + 270 + 210 = 500.
```

With `V_4 = Sym^2(L^2)` (dimension `21`) and `S_m = Sym^m R^4 (x) R^4 (x) V_4`, exact traces on explicit monomial bases over all `384` signed permutations give:

| Quantity | Exact value |
|---|---:|
| `Hom_{B_4}(S_0, V_6)` | `0` |
| `Hom_{B_4}(S_1, V_6)` | **`889`** |
| `Hom_{B_4}(S_2, V_6)` | `0` |
| `Hom_{B_4}(S_3, V_6)` | `4413` |
| `Hom_{B_4}(S_4, V_6)` | `0` |
| First-order split across `Lambda^3 L^2`, `L^2 (x) J_4`, `Sym^2 DF` | **`36 + 473 + 380 = 889`** |
| Ambient over-space `V_6,big` (dim `780`) | `1373 = 36 + 632 + 705` |
| Bosonic intermediate quotient `V_6,bos` (dim `590`) | `1048 = 36 + 632 + 380` |
| Kernel `V_6,big -> V_6` contribution | `484 = 1373 - 889` |
| Controls `Hom(S_1,V_5)`, `Hom(S_1,V_4)`, `Hom(S_1,L^2)`, `Hom(S_1,1)` | `0, 40, 11, 3` |
| Order-zero controls `Hom(S_0,V_6)`, `Hom(S_0,V_5)` | `0, 53` |

The `V_6` character histogram is `{-20:12, 0:208, 2:64, 8:24, 12:32, 20:42, 500:2}`, and central inversion acts by `+500 = (-1)^6 500`. Continuous-symmetry refinements: exact `SO(4)` Weyl integration on the maximal torus gives `Hom_{SO(4)}(S_1,V_6) = 234`; exact `O(4)` reflection-twisted characters (twisted deltas `(delta_0,delta_2,delta_4) = (1,2,1)` for `V_6`) give `Hom_{O(4)}(S_1,V_6) = 120`. Thus the first-order `(m=1,w=6,d_C=6)` channel is nonzero at every level: `120 <= 234 <= 889`. It is not removed by `B_4`, `SO(4)` or `O(4)` symmetry, parity, central inversion, Bianchi/Ricci identities, or differentiated-Bianchi relations.

## 2. Explicit first-order stress-channel coefficient

For a smooth `su(2)`-valued connection `A`, curvature `F_{mu nu} = partial_mu A_nu - partial_nu A_mu + [A_mu,A_nu]`, and covariant derivative `D_lambda X = partial_lambda X + [A_lambda,X]`, define the gauge-invariant weight-6 scalar 2-tensor words

```
O_{mu nu}(A) = sum_{rho,sigma} <F_{mu rho}(0), (D_nu D_sigma F_{rho sigma})(0)>,
A_{mu nu}(A) = O_{mu nu}(A) - O_{nu mu}(A),
```

with the `Ad`-invariant inner product on `su(2)`. Exact sparse multivariate polynomial jet calculus at `0` on the integer linear connection `A_mu(x) = sum_i M[mu][i] x_i` with

```
M = [[(-1, 3, 0), (-2, -3, -2), (-3, 0, -2), (-3, -2, 1)],
     [(-3, -2, 2), (1, -2, -3), (2, 2, -3), (1, 1, 1)],
     [(-2, 0, -1), (3, -2, 1), (-1, -1, 1), (-2, -3, -2)],
     [(2, 1, -1), (-3, -2, -1), (-3, 3, 3), (0, 1, 0)]]
```

gives the six independent components

```
(A_{01}, A_{02}, A_{03}, A_{12}, A_{13}, A_{23}) = (40, -399, -251, -61, 106, 124),
||A||^2 = 254135 > 0.
```

With the invariant trace functional `ell: V_4 -> R`, `ell(e_A e_B) = delta_{AB}`, `ell(g) = 6` for `g = sum_A e_A (x) e_A`, the induced `B_4`-equivariant channel map `Phi: Sym^1 R^4 (x) R^4 (x) V_4 -> V_6`,
`Phi(T (x) phi) = ell(phi) sum_{alpha<nu} (T_{alpha nu}-T_{nu alpha}) A_{alpha nu}`, is nonzero with exact first-order stress-channel coefficient

```
Phi(T_{01} = 1, g) = 6 * A_{01} = 6 * 40 = 240 != 0.
```

Exact `B_4` equivariance of `A` was verified on all `384` signed permutation matrices. On the constant-curvature quaternion witness `F_{01}=(1,0,0)`, `F_{12}=(0,1,0)`, `F_{02}=(0,0,-1)` one finds exact `C_6 = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}> = 6`, `A_4 = sum_{mu<nu}|F_{mu nu}|^2 = 3`, `sum_{mu,nu} F_{mu nu}F_{mu nu} = (-6,0,0,0)` and `sum_{mu,nu,rho} F_{mu nu}F_{nu rho}F_{rho mu} = (-6,0,0,0)` in quaternion arithmetic. Since `W_8 = A_4^2 = 9 != 0` is a nonzero `B_4`-invariant weight-8 scalar and `Hom_{B_4}(S_1,1)=3`, there are also explicit nonzero first-order `d_C=8` channels (e.g. `A_4^2 * Phi` has value `9*240 = 2160 != 0` on the witness).

## 3. Exact channel exponent and boundary

Let `L >= 2`, `N >= 1`, `a = L^{-N}`, `s_j = a L^j = L^{j-N}` for `j = 0,...,N-1`. For Taylor order `m`, residual weight `w`, channel dimension `d`, floor exponent `kappa >= 0`, damping `theta >= 0`, the raw normalized channel factor is

```
Raw_m(w,d;kappa,theta)(a) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa}.
```

With `p = m+d-w-kappa`, the exact sum is `(1-a^p)/(L^p-1)` if `p != 0`, and `N` if `p = 0`. The exact asymptotic exponent is

```
sigma_m(w,d;kappa,theta) = max(7 - w - theta, 7 - m - d + kappa - theta),
```

with a critical logarithm exactly when `m+d = w+kappa`. The per-step ratio to the increment-birth right-hand side (whose weight is `s_j^{1+eta}`) is

```
Q_j = L^m a^{w-6+theta} s_j^{m+d-w+1-kappa-eta},
```

uniformly bounded in `j` and `N` iff `kappa + eta <= m + d - 5 + theta` (with the standard endpoint logarithm rule).

Central inversion `(-I)` acts on the weight-`d` dictionary by `(-1)^d` and on `Sym^m R^4 (x) R^4` by `(-1)^{m+1}`, so nonzero channels require `w == m+1 (mod 2)` and `d == m+1 (mod 2)`. In particular the `(m=0,d=6)` channel is forbidden (`Hom(S_0,V_6)=0`); the allowed channels of the full parity-truncated Ward source (`m=0,1,2`, minimal weights `w=7,6,7`) after exact `{0,4,5}` subtraction (connected variant `{4,5}`) are

| `(m,w,d)` | tolerance `m+d-5` | `sigma_m(kappa,0)` | status |
|---|---:|---|---|
| `(0,7,7)` | `2` | `max(0,kappa)` | retained |
| `(1,6,6)` | `2` | `max(1,kappa)` | retained (actual multiplicity `889>0`) |
| `(1,6,8)` | `4` | `max(1,kappa-2)` | retained |
| `(2,7,7)` | `4` | `max(0,kappa-2)` | retained |
| higher allowed `d` | `>= 2` | no larger | retained |

Therefore

```
sigma_fixed(kappa,theta) = max(1,kappa) - theta,
threshold at theta=0:  kappa < 2,
eta_max = min(1, 2 - max(1,kappa)),
```

with window `(0,1)` for `0 <= kappa <= 1`, `(0,2-kappa]` (closed iff net logarithmic power `<= 0`) for `1 < kappa < 2`, and empty for `kappa >= 2`.

### 3.1 The stale `kappa < 1` boundary is void

Dropping the Taylor order `m` gives `sigma_old = max(7-w, 7-d+kappa)`. Applying it to the non-existent `(m=0,d=6)` channel gives `max(0,1+kappa) = 1+kappa`, hence the incorrect threshold `kappa < 1`. The corrected `m`-aware formula with the actual retained channels gives `max(1,kappa)` and threshold `kappa < 2`. An exact counterexample witness to the necessity of `kappa<1` is `L=16, kappa=3/2, eta=1/2` on the allowed channel `(m=1,w=6,d=6)`: then `Q_j = 16` for every `j` and `N`, and the total channel ratio is exactly `16` for `N=1,2,3,4` (so this kinematic channel satisfies the increment-birth ratio with `kappa=3/2>1`). At `L=16` and `kappa=3/2`, the exact raw factor is `(64/3)(a^{-3/2}-a^{-1})`, giving true exponent `3/2` (the stale formula says `5/2`). Hence `sigma=1, kappa<1` and `sigma=1+kappa` are void as exact boundaries; `kappa<1` is only a sufficient subrange.

### 3.2 Power-neutrality of removing `d_C=6`; whole-`m=1` removal; `kappa=2` wall

- Deleting the `(m=1,w=6,d=6)` channel alone leaves `sigma_fixed(kappa,theta)=max(1,kappa)-theta` unchanged for every `kappa >= 0`: the `(m=1,w=6,d>=8)` first-order channels retain the `1-theta` baseline, and `(m=0,w=7,d=7)` retains `kappa-theta`. (Explicit first-order `d=8` channels exist via `W_8=A_4^2` and `Hom_{B_4}(S_1,1)=3`, and higher even channels via the weight-6/weight-4 tower.)
- Deleting the entire `m=1` Taylor order lowers the raw exponent to `kappa-theta` (critical logarithm at `kappa=0, theta=0`), but the full-source threshold remains `kappa<2` because `(m=0,w=7,d=7)` has tolerance `m+d-5=2`.
- At `kappa=2`: for every fixed `eta>0`, `Q_0 = L a^{-eta} -> infinity` as `N -> infinity`; with the cutoff-dependent choice `eta_N = 1/N`, one gets `Q_j = L^2 L^{-j/N}`, so `sup_{N,j} Q_j = Q_0 = L^2` (`= 256` at `L=16`). For `kappa = 2 + delta` with `delta>0` and any positive `eta_N`, `Q_0 = L a^{-(delta+eta_N)} -> infinity` (at `delta=1/4, L=16, eta_N=1/N`: `Q_0 = 256 * 2^N`).

## 4. Increment-birth identity, finite testbeds, and the open lemma

The exact finite-probability Ward-increment / conditional-covariance identity is

```
Cov(F, D_j) = E[A_j D_j] = E[Q_j(B_j H_j) - (Q_j B_j)(Q_j H_j)]
            = E[Cov_{Q_j}(B_j, H_j)] = E[A_j H_j],
```

with `Q_j A_j = 0` and diagonal cross-orthogonality `E[A_j D_k] = 0` for `j != k`. It was verified exactly on a tilted `4`-state rational probability space (`Cov = -1/30`), together with the quotient-derivative identity `R_j'(0) = Q_j(B_jH_j)-(Q_jB_j)(Q_jH_j)`. This identity is exact algebra and does not by itself yield the uniform analytic bound.

Indeed, an `L^2`-only Ward-increment derivation using the one-step fluctuation bound and producer norm is exactly five powers short: the ratio to the desired increment-birth weight is `s_j^{-5-eta}`. An explicit finite uniform-bit model at `L=16`, `N=1,2`, `eta=1/2,3/4` attains exactly this ratio `s_j^{-5-eta}` (`2^{N(20+4eta)}` at `j=0`), proving that no rearrangement of the two `L^2` norm budgets can close the bound; an additional analytic input is required.

The actual four-dimensional `SU(2)` Wilson increment-birth bound remains **open**. The exact missing analytic input is the residual-frame operator product expansion for the residual `R_nu` with uniform remainder together with exact coincident subtraction of all dimension-`<=5` channels (`{0,4,5}`, dimension `142`/`141` connected) and a post-subtraction bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma < 2` (equivalently density-floor exponent `kappa < 2`, net-log endpoint rule). No actual-Wilson counterexample is known or claimed.

## 5. Adjudication of the kill test

The falsifiable condition for this line was: an exact weight-6 computation with a vanishing first-order `d_C=6` coefficient (or a mis-multiplied Hom obstruction) removing the `d_C=6` requirement, or a proof of the Ward/increment-birth identity.

- **Vanishing / mis-multiplied Hom branch - refuted and void.** The actual multiplicity is `889 = 36 + 473 + 380 > 0` (`SO(4)` `234`, `O(4)` `120`), the explicit stress-channel coefficient is `240 != 0`, and the Hom obstruction is not mis-multiplied: the ambient `1373` and bosonic `1048` values are not the actual dictionary multiplicity. The spurious clause is deleted; no closure is claimed.
- **Ward/increment-birth branch - live, not achieved for actual Wilson.** The finite covariance identity is proved, but the actual-Wilson uniform bound is not; the leaf remains open with the residual-OPE-subtraction lemma above.
- **Anti-stale clause.** Every occurrence of `sigma = 1, kappa < 1` or `sigma = 1 + kappa` as an exact boundary is marked void and replaced by `sigma_fixed(kappa,theta) = max(1,kappa) - theta`, exact threshold `kappa < 2`.

## 6. Verification

A self-contained pure standard-library exact-arithmetic verifier (no floating point, no network, no external file reads) reproduces every assertion above: `38` checks pass, `0` fail, including `18/18` deliberate semantic mutations rejected. The certified semantic digest is `fd889c5120391d94400c54711e691cc544ed78b081136d92de219561e84f6b21`.

**Labels.** Exact finite representation theory, tensor-jet calculus, rational channel algebra, and finite-probability identities: proved exact. The conditional chain from the residual-OPE-subtraction lemma to the Ward/stress identity: proved conditional from the cited source. Actual four-dimensional `SU(2)` Wilson Yang-Mills increment-birth input: **open**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
