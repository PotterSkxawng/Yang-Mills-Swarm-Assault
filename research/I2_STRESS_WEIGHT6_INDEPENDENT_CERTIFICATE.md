# Independent Exact Weight-6 Channel Certificate and Boundary Adjudication for the I2 Stress-Tensor Leaf

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory in the curvature-frame / Ward-source setting. This note gives an independent exact recomputation, from the defining invariant tensors, of the weight-6 gauge-invariant dictionary and its first-order frame-channel multiplicity, explicit nonzero channel witnesses, and the exact channel-exponent algebra controlling the increment-birth input. All results here are exact finite representation theory, exact rational jet calculus, and exact rational channel algebra. They do not prove or refute the actual-Wilson increment-birth bound, Ward identity, reconstruction, mass gap, or the Clay problem; the actual-Wilson stress-tensor input remains open.

## 1. Exact weight-6 dictionary and channel multiplicity

Let `B4` be the 384 signed permutation matrices of `R^4`. Write `L2 = Lambda^2 R^4` (dimension 6), `V4 = Sym^2(L2)` (dimension 21), `DF = (R^4 x L2)/Lambda^3 R^4` (dimension 20, Bianchi quotient), and `J4 = S_(3,1) R^4 = Sym^3 R^4 x R^4 - Sym^4 R^4` (dimension 45). The actual weight-6 dictionary of gauge-invariant local polynomials in the curvature letter `F` (weight 2), its covariant derivative `DF` (weight 3), and `D^2 F` (weight 4), modulo antisymmetry, Bianchi, differentiated Bianchi, and Ricci identities, is

    V6 = Lambda^3(L2) (+) (L2 x J4) (+) Sym^2(DF),    dim V6 = 20 + 270 + 210 = 500.

We build each summand as an explicit signed monomial representation of B4, evaluate its trace on all 384 group elements in exact integer arithmetic, and verify class-function and inverse-symmetry identities. The B4 character of V6 has value 500 at the identity and at -I (weight 6 is parity-even) and histogram

    {-20: 12, 0: 208, 2: 64, 8: 24, 12: 32, 20: 42, 500: 2}.

For the first-order channel source `S_m = Sym^m R^4 (x) R^4 (x) V4` (so `dim S_1 = 336`), exact character inner products `(1/384) sum_g chi_X(g) chi_Y(g)` give:

| Quantity | Exact value |
|---|---:|
| `dim V6` | 500 |
| `Hom_{B4}(S1, V6)` (actual first-order multiplicity) | **889 = 36 + 473 + 380** |
| `Hom_{B4}(S1, V6big)`, `V6big` dim 780 | 1373 = 36 + 632 + 705 (ambient, not actual) |
| `Hom_{B4}(S1, V6bos)`, `V6bos` dim 590 | 1048 = 36 + 632 + 380 (relaxed, not actual) |
| `Hom_{B4}(S0, V6)` (order zero) | 0 |
| `Hom_{B4}(R4 x V4, V5)`, `dim V5 = 120` | 53 |
| `Hom_{B4}(S0, V6big)` | 0 |
| `Hom_{B4}(S1, V4)` | 40 |
| `Hom_{B4}(S1, 1)` | 3 |
| `Hom_{B4}(S1, L2)` | 11 |
| `Hom_{B4}(S1, V5)` | 0 |
| `Hom_{B4}(1, V6)`, `Hom_{B4}(R4, V6)` | 6, 0 |
| `Hom_{B4}(S_m, V6)`, `m = 0..8` | `(0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` |

The sector split of `889` is `36` (`Lambda^3(L2)`) + `473` (`L2 x J4`) + `380` (`Sym^2(DF)`). Because `V6` is a quotient of both `V6big` and `V6bos`, `889 <= 1048 <= 1373`; the exact character computations show that `1373` and `1048` are not actual multiplicities.

## 2. Explicit nonzero channel witnesses

### 2.1 Constant-curvature weight-4 and weight-6 invariants

For `F01 = (1,0,0)`, `F12 = (0,1,0)`, `F02 = (0,0,-1)` (other components zero, antisymmetric, su(2) bracket the cross product), direct exact computation gives

    A4 = sum_{mu<nu} <F_{mu nu}, F_{mu nu}> = 3,
    C6 = sum_{i,j,k} <F_{ij} x F_{jk}, F_{ki}> = 6,
    B  = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}> = 6.

Both `A4` (weight 4) and `C6` (weight 6) are B4-invariant scalars in the actual dictionary. The products `A4^k` (weight `4k`) and `C6 A4^b` (weight `6+4b`) are nonzero at every even weight `d >= 4`. Composing with the three-dimensional `Hom_{B4}(S1,1) = 3` gives `dim Hom_{B4}(S1, V_d) >= 3` for every even `d >= 6`. Hence deleting any single even first-order channel leaves nonzero first-order channels at all other even dimensions.

### 2.2 Explicit first-order dimension-6 map

Let `A` be an su(2) connection with curvature `F` and covariant derivative `D`. Define the gauge-invariant weight-6 tensor

    O_{mu nu}(A) = sum_{rho,sigma} <F_{mu rho}(0), (D_nu D_sigma F_{rho sigma})(0)>,
    A_{mu nu}(A) = O_{mu nu}(A) - O_{nu mu}(A).

On the integer linear connection `A_mu(x) = sum_i M[mu][i] x_i` with matrix

    M = [[(-1, 3, 0), (-2, -3, -2), (-3, 0, -2), (-3, -2, 1)],
         [(-3, -2, 2), (1, -2, -3), (2, 2, -3), (1, 1, 1)],
         [(-2, 0, -1), (3, -2, 1), (-1, -1, 1), (-2, -3, -2)],
         [(2, 1, -1), (-3, -2, -1), (-3, 3, 3), (0, 1, 0)]],

an exact rational polynomial jet computation gives

    (A_{01}, A_{02}, A_{03}, A_{12}, A_{13}, A_{23}) = (40, -399, -251, -61, 106, 124).

With `V4 = Sym^2(L2)` spanned by `e_A e_B` and `Tr(phi) = sum_A phi_{AA}`, the explicit B4-equivariant map

    Phi(T (x) phi) = Tr(phi) * sum_{a<n} (T_{an} - T_{na}) A_{an}

is nonzero in the actual dictionary: on the witness connection, `Phi(T_{01} (x) g) = 6 * A_{01} = 240 != 0` where `T_{01} = 1` and `g = sum_A e_A (x) e_A` (`Tr(g) = 6`). Thus the first-order `m = 1, w = 6, d_C = 6` channel cannot be removed by B4 symmetry, Bianchi/Ricci identities, or letter identities.

### 2.3 Nonzero order-zero vector word of weight 7

For the connection jet `A_0(x) = (-x_1 + x_0 x_1) e_1 - x_2 e_3`, `A_1(x) = x_2 e_2`, `A_2 = A_3 = 0`, exact jet calculus gives `C6(0) = 6` and

    d_0 C6(0) = -6 != 0.

Hence `nu -> d_nu C6` is a nonzero O(4)-equivariant (hence B4-equivariant) map `R^4 -> V7`, realizing the `(m = 0, w = 7, d = 7)` channel as a genuine nonzero word.

## 3. Exact channel exponent and the corrected boundary

Let `L >= 2`, `N >= 1`, `a = L^{-N}`, `s_j = a L^j = L^{j-N}` for `0 <= j < N`. For Taylor order `m`, residual weighted order `w`, channel dimension `d`, floor exponent `kappa`, and damping `theta`, set `p = m + d - w - kappa`. The normalized raw channel term is

    Raw_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^p.

For `p != 0`, the exact finite sum is `(1 - a^p)/(L^p - 1)`, and for `p = 0` it is `N`. Consequently the exact exponent is

    sigma_m(w, d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta),

with a critical logarithm iff `m + d = w + kappa`. Dividing the channel bound by the per-step increment-birth right side gives the exact ratio

    Q_j = L^{m + (j-N) A - j (w-6+theta)},    A = m + d - 5 + theta - kappa - eta.

For `w >= 6`, `theta >= 0`, `q_j >= 1`: if `A < 0`, `Q_0 = L^{m + N(-A)}` diverges; if `A >= 0`, `Q_j <= L^m` uniformly. Hence `sup_{N,j} Q_j < infinity` iff

    kappa + eta <= m + d - 5 + theta.

Because the increment-birth bound requires `eta in (0,1)`, some positive `eta` exists iff `kappa < m + d - 5 + theta`.

After exact subtraction of the low channels `{0, 4, 5}`, the parity-truncated Ward source consists of

    m = 0, w = 7, d odd >= 7;   m = 1, w = 6, d even >= 6;   m = 2, w = 7, d odd >= 7.

Taking the maximum of `sigma_m` over these retained channels yields

    sigma_fixed(kappa, theta) = max(1, kappa) - theta.

At `theta = 0` this is `sigma_fixed(kappa) = max(1, kappa)`, so the exact threshold is **`kappa < 2`**, with feasible window `(0, 1)` for `0 <= kappa <= 1` and `(0, 2 - kappa]` (or open when the net logarithmic power is positive) for `1 < kappa < 2`, equivalently `eta_max = min(1, 2 - max(1, kappa))`.

### 3.1 Sharp boundary at kappa = 2

- Every fixed `eta in (0, 1)` fails at `kappa = 2`: `Q_0(1,6,6) = L a^{-eta} = L^{1 + N eta}` diverges.
- An `N`-dependent `eta_N > 0` succeeds at `kappa = 2` iff `sup_N N eta_N < infinity`. For `eta_N = 1/N`, the exact supremum over all retained channels and `0 <= j < N` is `L^2`, uniquely attained at `(m, d, j) = (1, 6, 0)`.
- For every `delta > 0` and every positive sequence `eta_N`, `kappa = 2 + delta` fails: `Q_0(1,6,6) >= L^{1 + N delta}`.

### 3.2 Stale kappa < 1 boundary refuted

The older card used the Taylor-order-dropped formula `sigma_old = max(7 - w, 7 - d + kappa)` (the `m = 0` specialization), which for `(m, w, d) = (1, 6, 6)` gives `sigma_old = 1 + kappa` and the false threshold `kappa < 1`. The exact counterexample is `kappa = 3/2`, `eta = 1/4`, `theta = 0`, `L = 16`:

- true exponent `sigma_1(6, 6; 3/2, 0) = max(1, 3/2) = 3/2 < 2`;
- exact `Q_j = 16 s_j^{1/4}`, so `sup_{N,j} Q_j = 16 * (1/16)^{1/4} = 8 = L^{3/4}` for every `N`, attained at `j = N - 1`;
- exact raw sum `Raw_1 = (64/3)(a^{-3/2} - a^{-1})`, so `a^{3/2} Raw_1 = (64/3)(1 - a^{1/2}) -> 64/3` while `a^{5/2} Raw_1 -> 0`;
- the stale criterion `sigma_old = 5/2 >= 2` rejects a channel for which the increment-birth bound holds.

Thus `kappa < 1` (and `sigma = 1 + kappa`) is only a sufficient subrange, not the exact boundary. The corrected width-2 staircase is: for `kappa in [2j, 2j+2)`, the unique inclusion-minimal subtraction prefix is `{0, 4, 5, ..., 5 + 2j}`, with worst surviving channels `(m=0, d=7+2j)` and `(m=1, d=6+2j)`, `sigma_worst = max(1, kappa - 2j)`, ceiling `kappa < 2j + 2`.

### 3.3 Power neutrality of removing d_C = 6 and of removing the whole first order

- Removing `d_C = 6` alone leaves retained families `(m=0, d odd >= 7)`, `(m=1, d even >= 8)`, `(m=2, d odd >= 7)`. The maximum exponent is unchanged: `sigma_fixed(kappa, theta) = max(1, kappa) - theta`, because `(m=0, d=7)` supplies `kappa - theta` and `(m=1, d=8)` supplies `1 - theta`. The tolerance minimum `T = m + d - 5 = 2` persists from `(m=0, d=7)`, so the threshold remains `kappa < 2`.
- Removing the entire first-order `m = 1` order lowers the raw exponent at `theta = 0` to `kappa` (from `(m=0, d=7)`; critical log at `kappa = 0`), but still leaves `T_min = 2` and threshold `kappa < 2`.

### 3.4 Minimal subtraction, adaptive cutoff, and threshold ladder

- For every `kappa < 2`, exhaustive subset enumeration over `{0, 4, 5}` gives the unique inclusion-minimal passing subtraction `{0, 4, 5}`; if connectedness removes the scalar `d_C = 0` channel, the unique minimal set is `{4, 5}`. No subset passes at `kappa = 2`. The subtraction spaces have dimensions `1 + 21 + 120 = 142` and `21 + 120 = 141` (connected).
- Removing all allowed channels `d <= M` (`M >= 5`) leaves per-step tolerance `q_min(M) = M - 4` for even `M` and `M - 3` for odd `M`; the ceiling is `kappa < q_min(M)`.
- Threshold ladder: `T = m + d - 5` has exactly two families at `T = 2`, namely `(m=0, d=7)` and `(m=1, d=6)`, and exactly three families for every even `T = 2r >= 4`, namely `(m, d) = (0, T+5), (1, T+4), (2, T+3)`. Deleting all families with `T < 2r` deletes `0` families for `r = 1` and `2 + 3(r - 2)` for `r >= 2`; the surviving worst exponent is `sigma = max(1, kappa - 2r + 2)` and the threshold is `kappa < 2r`.

## 4. Adjudication and kill-test verdict

| Item | Stale or conflicting statement | Corrected exact statement |
|---|---|---|
| Stress-leaf card boundary | `sigma = 1`, `kappa < 1`, `eta in (0, 1 - kappa)` | `sigma_fixed = max(1, kappa) - theta`; at `theta = 0`, `sigma = max(1, kappa)`, threshold `kappa < 2`, `eta_max = min(1, 2 - max(1, kappa))` |
| Floor/subtraction staircase | unit-step windows, ceiling `kappa < 1`; removing `d_C = 6` shifts ceiling to `kappa < 2` | width-2 windows, ceiling `kappa < 2j + 2`; removing `d_C = 6` is power-neutral and does not change the threshold |
| First-order multiplicity | ambient `1373`; early lower bound `1` | actual `Hom_{B4}(S1, V6) = 889 = 36 + 473 + 380`; `1048` and `1373` are not actual |
| "First-order stress coefficient from invariant tensors" | treated as an invariant-tensor coefficient | invariant tensors give the 889-dimensional kinematic channel space and explicit nonzero maps (`Phi = 240`, `Hom(S1, V4) = 40`); the dynamical Wilson OPE coefficient and the stress-tensor coefficients `x, y, z` are not invariant-tensor quantities |
| Actual-Wilson stress-tensor input | open | open; exact minimal missing lemma: residual-frame OPE with exact coincident subtraction of `{0, 4, 5}` and floor exponent `kappa_eff < 2` |

**Kill-test verdict.** The frozen kill condition contains a branch "exact weight-6 computation in which the first-order `d_C = 6` coefficient vanishes (or the Hom obstruction is mis-multiplied), removing the `d_C = 6` requirement". This branch is void: the exact weight-6 computation gives `Hom_{B4}(S1, V6) = 889 > 0`, the explicit map attains `240 != 0`, and even a dynamical removal of the single `d_C = 6` channel is power-neutral (the exponent and the threshold `kappa < 2` are unchanged). The spurious `d_C = 6` requirement is therefore deleted, not claimed as closure. Any statement retaining `sigma = 1, kappa < 1` as the exact boundary is refuted by the `kappa = 3/2` witness above and is marked stale. The only live branch is a proof of the actual-Wilson increment-birth identity (or its residual-OPE/subtraction/floor form), which is a closure condition, not a kill, and remains open.

## 5. Reproduction and scope

All assertions are checked by a self-contained deterministic exact-arithmetic script (integer and rational arithmetic only; no floating-point identities, no file or network reads) over all 384 signed permutations, the explicit rational polynomial jets above, and exact rational channel sums. The final check log reports `SUMMARY PASS=83 FAIL=0 TOTAL=83`, including twelve deliberate corruption controls (tampered dimensions, multiplicities, stale exponent, stale threshold, witness value, and invariant value) all rejected.

All positive results are finite representation theory and exact rational algebra. No actual 4D SU(2) Wilson OPE coefficient, coincident subtraction, density floor, Ward identity, Wightman reconstruction, mass gap, or Clay statement is proved or refuted. The actual-Wilson stress-tensor leaf remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
