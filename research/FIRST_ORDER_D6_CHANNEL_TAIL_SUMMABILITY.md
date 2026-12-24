# Integrator card

- **Exact claims/labels.**
  1. `PROVED` (explicit exact tensor calculus in the *actual* weight-6 local-polynomial dictionary `V_6`): the first-order `m=1,w=6,d_C=6` channel is realized by a nonzero `B_4`-equivariant map `Phi: Sym^1 R^4 (x) R^4 (x) V_4 -> V_6`, built from the explicit gauge-invariant weight-6 word `A_{mu nu}=O_{mu nu}-O_{nu mu}`, `O_{mu nu}=sum_{rho,sigma}<F_{mu rho},D_nu D_sigma F_{rho sigma}>`, and the invariant frame metric `g in V_4^{B_4}`. Witness: on the integer linear `su(2)` connection `M` below, `A` has anti-vector `(40,-399,-251,-61,106,124)` and `Phi(T_{01}=1,g)=6*A_{01}=240 != 0`. Hence `1 <= dim Hom_{B_4}(Sym^1 R^4 (x) R^4 (x) V_4,V_6) <= 1373`; the ambient multiplicity `1373` is an upper bound, and the nonzero decision is made in the actual dictionary, not merely in the ambient `V_{6,big}`.
  2. `PROVED` (exact infinite-tail summability criterion): for fixed Taylor order `m`, weighted order `w`, and channel coefficient bounds `|C_d| <= c_d` on the physical dimensions `D={0} U {d>=4}`, the infinite post-subtraction channel tail is bounded uniformly in truncation at order `O(a^{w-7})` iff `sum_{d>=d0, d in D} c_d L^{-d} < infinity`. Exact two-sided bounds are `a^{w-7} c_d L^{w-d}(1-a^p) <= Raw_{m,w,d} <= a^{w-7} c_d L^{w-d}/(1-L^{-1})` for `p=m+d-w>=1`. Sharp regular-variation classification: `c_d=L^{alpha d} d^{-r}(log d)^{-s}` converges iff `alpha<1`, or `alpha=1` and (`r>1` or (`r=1` and `s>1`)); thus `L^d`, `L^d/d`, `L^d/(d log d)` diverge and `L^d/d^2`, `L^d/(d(log d)^2)` converge. The previous `c_d=L^d` obstruction is exactly the critical exponential rate; the sufficient `c_d=O(L^{epsilon d})` condition can be relaxed to `sum c_d L^{-d}<infinity`.
  3. `PROVED` (channel/subtraction theorem, sharp ceiling, inherited-constant audit): with damping `a^theta`, floor loss `s^{-kappa}`, and Taylor order `m`, the exact raw factor is `a^{w-7+theta} L^m c_d sum_{j=0}^{N-1} s_j^{m+d-w-kappa}` with `s_j=aL^j`, `a=L^{-N}`, and exponent `sigma_m(w,d;kappa,theta)=max(7-w-theta, 7-m-d+kappa-theta)`; at `m=0` this is `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)`, with critical logarithm iff `m+d=w+kappa`. For any subtracted set, the worst remaining exponent is attained at the smallest surviving dimension `d0`: `max(7-w-theta,7-m-d0+kappa-theta)`, so the exponent ceiling is sharp. For `w=7`, `m in {0,1,2}`, subtraction of `d<=5` (`d0=6`) gives worst `sigma=1+kappa` at `theta=0` (order `m=0` dominates `m=1,2` for `kappa,theta>=0`); threshold `kappa<1`. Removing `d<=6` as well (`d0=7`) gives threshold `kappa<2` but still ceiling `sigma>=1` from the first-order `7-w=1` term, even if all channels vanish; `sigma<1` requires `w>=7` and `d0>=7`. Dictionary-aware minimal subtraction table for `D={0} U {d>=4}` and `D_conn={d>=4}` is verified: at `kappa=theta=0` the unique inclusion-minimal set is `{0,4,5}` (dimension `142`; `141` connected). Endpoint `eta_max=m_sub-4+theta-kappa`; minor display erratum: the per-step term `B_j` in the weighted-norm report must carry `a^{w-5+theta}` (not `a^{w-5-theta}`) to agree with `Raw=a^{w-7+theta}` and the final `eta_max`; no downstream formula changes.
- **Scope.** Exact finite-dimensional tensor/representation calculus for the actual local-polynomial dictionary of functions on smooth connections (all Bianchi, Ricci, antisymmetry and invariant-polynomial identities already quotient out), plus exact real/rational algebra for channel sums and tails. No actual 4D SU(2) Wilson OPE coefficient vanishing is proved or refuted; the dynamical vanishing of the first-order `d_C=6` Wilson coefficient remains `OPEN`, as do the actual-Wilson `(I1)`, `(H-OPE-ext)`, exact subtraction map, density floor, `(I2)`, `E`, mass gap, and Clay problem. No toy, finite-model, conditional or kinematic result is presented as an actual-Wilson theorem.
- **Constants.** Witness `A` anti-vector `(40,-399,-251,-61,106,124)`; witness channel value `240=6*40`; ambient Hom table at `m=0,1,2`: `(0,1373,0)`; actual Hom lower bound `1`; tail factor `1/(1-L^{-1})` and critical sequences; `sigma(w,d;kappa,theta)`; minimal set `{0,4,5}` costs `142`/`141`; `eta_max=m_sub-4+theta-kappa`.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`TOTAL PASS` / `FAIL` recorded there).
- **One-line public summary.** An explicit gauge-invariant weight-6 local polynomial realizes the first-order dimension-6 channel in the actual dictionary, the infinite-channel tail has an exact `sum c_d L^{-d}<infinity` summability boundary at the critical rate `c_d ~ L^d`, and the subtraction exponent ceiling is sharp.
- **Opening exploited.** Campaign synthesis: explicit `Lambda^2 R^4` tensor word in `V_6` and first-order ambient Hom multiplicity `1373`; Taylor-order channel-sum theorem, fixed-truncation obstruction `c_d=L^d`, and tail bound; weighted channel-margin, damped-endpoint and dictionary-aware subtraction theorems; Smith `sec05` dictionary definition.
- **Ledger item moved.** Channel/subtraction theorem `sigma(w,d;kappa,theta)`, minimal subtraction, and first-order `d_C=6` decision: the first-order decision is moved from an ambient count to a certified nonzero map in the actual dictionary `V_6`; the infinite-tail uniformity hypothesis is replaced by an exact iff criterion with sharp boundary sequences; the subtraction ceiling, minimal set and endpoint constants are audited with one minor display erratum.

---

## 1. Setting: actual dictionary versus ambient overcount

Let `A` be a smooth `g=su(2)`-valued connection on `R^4`, `F_{mu nu}` its curvature and `D_mu` the covariant derivative on adjoint-valued fields. A covariant letter is `D_{mu_1}...D_{mu_k}F_{nu rho}` of weight `k+2`. The weight-`d` dictionary `V_d` is the real vector space of gauge-invariant local polynomials `O(A)(0)` built from covariant letters of total weight `d` (Smith, Zenodo 24094979, `s05:def:dictionary`). Because elements of `V_d` are functions on connections, all identities among letters - antisymmetry, Bianchi, Ricci `[D_mu,D_nu]X=[F_{mu nu},X]`, and invariant-theoretic relations - are already taken into account. In particular, `V_6` is a quotient of the ambient tensor space

```
V_{6,big} = Lambda^3(Lambda^2 R^4) (+) [Lambda^2 R^4 (x) Sym^2 R^4 (x) Lambda^2 R^4] (+) [DF (x) DF],
dim V_{6,big} = 20 + 6*60 + 400 = 780,
```

where `DF = (R^4 (x) Lambda^2 R^4)/Lambda^3 R^4` (`dim 20`), `V_4 = Sym^2(Lambda^2 R^4)` (`dim 21`). Any `B_4`-equivariant channel map into `V_6` is a map into `V_{6,big}`, so the ambient character multiplicity is an upper bound. The converse fails in general because `V_{6,big}` retains tensor components killed by the differential identities; the point of §2 is to build a witness directly in `V_6`.

---

## 2. Theorem 1: nonzero first-order `d_C=6` channel in the actual dictionary `V_6`

**Definitions.** For a connection `A`, put

```
O_{mu nu}(A) := sum_{rho,sigma=0}^3 <F_{mu rho}(0), (D_nu D_sigma F_{rho sigma})(0)>,
A_{mu nu}(A) := O_{mu nu}(A) - O_{nu mu}(A),
```

where `<.,.>` is the `Ad`-invariant positive inner product on `su(2)` (Euclidean dot product in the basis with `[e_a,e_b]=epsilon_{abc}e_c`).

**Proposition 2.1 (`PROVED`, finite exact).** `A_{mu nu} in V_6` for every `mu,nu`, is antisymmetric, and defines a `B_4`-equivariant linear map `A: Lambda^2 R^4 -> V_6`. It is nonzero; on the integer linear `su(2)` connection `A_mu(x)=sum_i M_{mu i} x_i` with

```
M = [[(-1, 3, 0), (-2, -3, -2), (-3, 0, -2), (-3, -2, 1)],
     [(-3, -2, 2), (1, -2, -3), (2, 2, -3), (1, 1, 1)],
     [(-2, 0, -1), (3, -2, 1), (-1, -1, 1), (-2, -3, -2)],
     [(2, 1, -1), (-3, -2, -1), (-3, 3, 3), (0, 1, 0)]]
```

(A_mu(x) = sum_i M[mu][i] x_i, each triple an `su(2)` vector), the six independent components are

```
(A_{01},A_{02},A_{03},A_{12},A_{13},A_{23}) = (40, -399, -251, -61, 106, 124) != 0.
```

*Proof.* Weight: `F` has weight `2`, `D^2 F` has weight `4`, total `6`. Gauge invariance follows from `Ad`-invariance of `<.,.>`. Under a signed permutation `R in B_4` of the four spacetime axes, `F`, `D` and the contraction transform covariantly, so `A_{mu nu}` is a 2-tensor and `A: Lambda^2 R^4 -> V_6` is `B_4`-equivariant. The displayed value is obtained by exact integer polynomial jet calculus: represent each `A_mu(x)` as a degree-1 polynomial in `x`, compute `F_{mu nu}=partial_mu A_nu - partial_nu A_mu + [A_mu,A_nu]`, apply `D_lambda X = partial_lambda X + [A_lambda,X]` twice, evaluate at `x=0`, and contract with `F_{mu rho}(0)`. The script checks `F_{mu nu}(0)=M_{nu mu}-M_{mu nu}` for all `mu,nu`, verifies `A` transforms correctly under all 384 signed permutation matrices, and reproduces the six values exactly. `q.e.d.`

**Remark 2.2 (independent verification of the inherited witness).** The same computation reproduces the six values recorded in the campaign synthesis witness (with an independently written polynomial engine rather than the closed formula for `D_nu D_sigma F_{rho sigma}(0)`), and verifies `B_4`-equivariance over the full 384-element group, not only on the witness connection.

**Theorem 2.3 (`PROVED`, explicit channel map in `V_6`).** Let `V_4 = Sym^2(Lambda^2 R^4)` with basis `e_A e_B` for the six coordinate 2-forms `A in {01,02,03,12,13,23}`, and let `ell: V_4 -> R`, `ell(phi) = sum_{A} phi_{AA} = Tr(phi)` be the `B_4`-invariant (indeed `O(6)`-invariant) trace functional; its metric tensor `g = sum_A e_A (x) e_A` spans `V_4^{B_4}` (`dim=1`). Define

```
Phi: Sym^1 R^4 (x) R^4 (x) V_4 -> V_6,
Phi(T (x) phi) := ell(phi) * sum_{0<=alpha<nu<=3} (T_{alpha nu}-T_{nu alpha}) A_{alpha nu}.
```

Then `Phi` is `B_4`-equivariant and nonzero. In particular

```
1 <= dim Hom_{B_4}(Sym^1 R^4 (x) R^4 (x) V_4, V_6) <= dim Hom_{B_4}(Sym^1 R^4 (x) R^4 (x) V_4, V_{6,big}) = 1373.
```

*Proof.* The antisymmetric contraction `sum_{alpha<nu}(T_{alpha nu}-T_{nu alpha})A_{alpha nu}` is the invariant pairing of the 2-tensor `T` with the 2-tensor `A` (for a general `T`, only its antisymmetric part contributes); `ell` is invariant under the `B_4`-image in `O(6)`, which is a group of signed permutation matrices on the six 2-forms. Hence `Phi` is equivariant. For `T=T_w` with `(T_w)_{01}=1` and all other entries zero, and `phi=g=diag(1,...,1)` (`ell(g)=6`), the value on the witness connection is `Phi(T_w (x) g)=6 * A_{01}=6*40=240 != 0`. The upper bound is the ambient `B_4` character count (independently recomputed in `checks.py` A0: `(0,1373,0)` at `m=0,1,2`; `Hom_{B_4}(R^4 (x) V_4,V_{6,big})=0`). `q.e.d.`

**Corollary 2.4 (first-order `d_C=6` decision; `PROVED` for the dictionary, `OPEN` for the Wilson coefficient).**

1. At order zero (`m=0`), `Hom_{B_4}(R^4 (x) V_4,V_6)=0` (ambient vanishing, confirmed in A0), so the order-zero `d_C=6` channel is excluded by `B_4` symmetry.
2. At first Taylor order (`m=1`, parity-allowed weight `w=6`), `Phi` is a nonzero `B_4`-equivariant channel map into the actual `V_6`. Therefore the `m=1,w=6,d_C=6` channel is **not** removed by `B_4` symmetry, Bianchi/Ricci identities, total-derivative bookkeeping within the dictionary, or invariant-polynomial relations. Its ambient multiplicity `1373` is only an upper bound; the actual multiplicity is at least `1`.
3. Consequently, absent a proof of dynamical vanishing of the Wilson OPE coefficient of this channel (`OPEN`), the full Ward-source chain retains raw exponent `sigma=1+kappa` at `theta=0` after `{0,4,5}` subtraction, with weight-loss threshold `kappa<1` (not `kappa<2`). The `kappa<2` tolerance requires removing the `d_C=6` channel as well (or proving its Wilson coefficient vanishes). Even then the first-order term has `7-w=1`, so the ceiling remains `sigma>=1`; only a residual order `w>=7` with `d_C<=6` subtracted can give `sigma<1`.

---

## 3. Theorem 2: exact infinite-tail summability boundary

**Setting.** Fix `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=aL^j=L^{-(N-j)}`, `j=0,...,N-1`. For Taylor order `m in {0,1,2}`, weighted order `w`, channel dimension `d`, and coefficient bound `|C_d| <= c_d` (`c_d>=0`), the raw normalized channel term (after dividing by the Ward prefactor) is

```
Raw_{m,w,d}(a) = a^{w-7} L^m c_d sum_{j=0}^{N-1} s_j^{m+d-w}.
```

Put `p := m+d-w`. The exact sum is `N` for `p=0`, `(1-a^p)/(L^p-1)` for `p != 0`.

**Lemma 3.1 (two-sided high-channel bounds; `PROVED`).** For `p>=1` (i.e. `m+d>=w+1`),

```
a^{w-7} L^{w-d} c_d (1-a^p)
   <= Raw_{m,w,d}(a)
   <= a^{w-7} L^{w-d} c_d / (1-L^{-1}).
```

*Proof.* For `p>=1`, `L^m/(L^p-1) = L^{w-d}/(1-L^{-p})` (because `p=m+d-w`, so `L^m L^{-p}=L^{w-d}`). Since `1-L^{-1} <= 1-L^{-p} <= 1` and `1-a <= 1-a^p <= 1` for `0<a<=1`, the claimed bounds follow. `q.e.d.`

**Theorem 3.2 (tail summability iff; `PROVED`, exact real algebra).** Let `D={0} U {d>=4}` be the physical channel-dimension set, let `d0` be the smallest surviving dimension after a finite subtraction, and let `c_d>=0` be coefficient bounds. Consider the infinite-channel sum over surviving `d in D`, `d>=d0`. Its high-channel part (`m+d>=w+1`) is bounded uniformly in the channel truncation `D_max` by `C a^{w-7}` for all `a<=a0` if and only if

```
sum_{d in D, d>=d0} c_d L^{-d} < infinity.                         (3.1)
```

More precisely:

- If (3.1) holds, then for every `N>=1` the high-channel tail is at most `a^{w-7} L^w/(1-L^{-1}) * sum_{d>=d0} c_d L^{-d}`.
- If (3.1) fails, then for every fixed `a in (0,1)` the partial sums over `d` diverge to `+infinity`; indeed every high-channel term obeys `Raw_{m,w,d}(a) >= a^{w-7}(1-a) c_d L^{w-d}` and `sum c_d L^{-d}=infinity`.

The finitely many low/critical channels `m+d<=w` are not part of the tail criterion; each contributes its own exact single-channel exponent `sigma_m(w,d;kappa,theta)`.

*Proof.* Immediate from Lemma 3.1: the lower bound is `a^{w-7}(1-a)L^w c_d L^{-d}` and the upper bound is `a^{w-7}L^w/(1-L^{-1}) c_d L^{-d}`. `q.e.d.`

**Corollary 3.3 (sharp regular-variation boundary; `PROVED`).** For `c_d = L^{alpha d} d^{-r} (log d)^{-s}` (`d>=8`), the series (3.1) converges iff

```
alpha < 1,   or   alpha = 1 and (r > 1 or (r = 1 and s > 1)).
```

In particular: `c_d=L^d` (linear divergence of the tail), `c_d=L^d/d` (logarithmic divergence), `c_d=L^d/(d log d)` (diverges), while `c_d=L^d/d^2`, `c_d=L^d/(d(log d)^2)` converge; `c_d=L^{alpha d}` converges for every `alpha<1` and diverges for every `alpha>1`. The earlier uniform-tail counterexample `c_d=L^d` sits exactly on the critical exponential rate; the sufficient condition `c_d=O(L^{epsilon d})` can be replaced by the exact criterion (3.1), which also allows critical-rate sequences with summable polynomial decay.

*Proof.* For `alpha=1`, `c_d L^{-d}=d^{-r}(log d)^{-s}`; the integral test gives convergence exactly for `r>1`, or `r=1` with `s>1`. For `alpha<1` the terms decay geometrically; for `alpha>1` they grow. `q.e.d.`

**Remark 3.4 (checks).** `checks.py` §B verifies exact high-channel closed forms and both inequalities on grids (`L in {2,3,5,7}`, `N in {1,2,3,5}`, `m in {0,1,2}`, `w in {6,7,8}`, `d<=12`); exact term identities for `c_d=L^d`, `c_d=L^d/d`, `c_d=L^d/d^2`; the linear lower envelope for `L^d`; the exact geometric upper bound `L/(L-1)^2` for `c_d=1`; and the convergent/divergent half-integer-rate families at `L=4`.

---

## 4. Theorem 3: channel/subtraction theorem, sharp ceiling, minimal set, and endpoint audit

### 4.1 Exact weighted channel sum and exponent

With a floor `w_min(s_j) >= c s_j^{kappa}` (so the inverse weight carries `s_j^{-kappa}`), optional channel damping `a^theta`, Taylor order `m`, residual weight `w`, and channel dimension `d`, the normalized raw channel term is

```
Raw_m(w,d;kappa,theta,P)(a)
  = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa} (1+log(1/s_j))^P C_d.
```

Putting `q := m+d-w-kappa`, the exact sum is

```
sum_{j=0}^{N-1} s_j^q = N (q=0),   (1-a^q)/(L^q-1) (q != 0).
```

Therefore the exact growth exponent is

```
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta),        (4.1)
```

with a critical logarithm `N` (beyond `(1+log)^P`) exactly when `m+d=w+kappa` (independent of `theta`). For `m=0` this is the channel theorem `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)`. At `kappa=theta=0,w=7`: `d=0,4,5,6,7` give `sigma=7,3,2,1,0` (the last with a logarithm); `d>=8` give `sigma=0`.

### 4.2 Sharp ceiling and dictionary-aware minimal subtraction

For any subtracted set `S`, write `d0 = min(D_phys \ S)` for the smallest surviving allowed dimension. Since `sigma_m` is nonincreasing in `d`, the worst surviving exponent is exactly

```
Sigma_max(w;kappa,theta;m;S) = max(sigma_m(w,d0;kappa,theta), max_{d in D, d>d0} sigma_m(w,d;kappa,theta))
                              = max(7-w-theta, 7-m-d0+kappa-theta).               (4.2)
```

For `m=0` this is `max(7-w-theta, 7-d0+kappa-theta)`, and it is attained by a positive-coefficient single-channel kinematic model concentrated on `d0`; hence no improvement of the exponent is possible from the channel-singularity bounds and the floor alone. For the parity-truncated Taylor source (`m=0,1,2`; minimal weights `w=7` for `m=0,2` and `w=6` for `m=1`), at `theta=0` and `d0=6` the `m=0,w=7` term gives `sigma=1+kappa`, which dominates the `m=1,w=6` value `max(1,kappa)` for `kappa>=0`; the full-chain ceiling is `sigma=1+kappa`, weight-loss threshold `kappa<1`. If `d<=6` is also subtracted (`d0=7`), the `m=0` term gives `kappa` and the `m=1,w=6` term gives `sigma=max(1,kappa-1)` from its `7-w=1` floor, so `Sigma_max=max(1,kappa)`: threshold `kappa<2`, ceiling `sigma>=1` regardless of channel subtraction. To reach `sigma<1` one needs residual weight `w>=7` (so `7-w<=0`) and all allowed `d<=6` subtracted (`d0>=7`).

**Dictionary-aware minimal subtraction (`PROVED` exact enumeration, inherited theorem verified).** With `D={0} U {d>=4}`, subtracting all allowed `d<=m` leaves

```
d_min(m) = 0 (m<0), 4 (0<=m<=3), m+1 (m>=4);
d_min^conn(m) = 4 (m<4), m+1 (m>=4)   (d=0 killed by connectedness).
```

`Sigma_max(w;kappa,theta;m)=max(7-w-theta,7-d_min(m)+kappa-theta)` is `<2` iff `w+theta>5` and `d_min(m)>5+kappa-theta`. The exact minimal cutoff table is:

| Regime (`theta,kappa`) | `m_min` | minimal subtracted `D` | connected |
|---|---:|---|---|
| `theta > 5+kappa` | `-1` | none | none |
| `1+kappa < theta <= 5+kappa` | `0` | `{0}` | none |
| `kappa < theta <= 1+kappa` | `4` | `{0,4}` | `{4}` |
| `kappa-1 < theta <= kappa` | `5` | `{0,4,5}` | `{4,5}` |
| `theta <= kappa-1` | `floor(4+kappa-theta)+1` | `{0,4,5,...,m_min}` | `{4,5,...,m_min}` |

At `m=m_min-1>= -1` the unsubtracted channel `d=d_min(m)` has `Sigma_max>=2`, so each row is sharp. At `kappa=theta=0`: `m_min=5`, unique inclusion-minimal set `{0,4,5}` of dimension `1+21+120=142` (`{4,5}`, dimension `141`, if connectedness kills `d=0`); the surviving worst channel is `d=6` with `sigma=1`. The script enumerates the full grid (`kappa` by quarters `0..3`, `theta` by quarters `0..6`, both `D` and `D_conn`) and checks both the table and boundary sharpness.

### 4.3 Endpoint `(IB_eta)` and display erratum

With `B_j = C beta_N a^{w-5+theta} s_j^{d-w-kappa}(1+log(1/s_j))^P` and `RHS_j = C' q_j beta_N a s_j^{eta-1}` (`q_j>=1`), for the worst channel `d=m_sub+1` of the `m=0,w=7` chain,

```
R_j(eta) / (C'/q_j) = a^{1+theta} s_j^{m_sub-5-kappa-eta} (1+log(1/s_j))^P,
```

so at `j=0` the `a`-exponent is `m_sub-4+theta-kappa-eta := eta_max-eta`, with

```
eta_max = m_sub - 4 + theta - kappa.
```

Thus `(IB_eta)` holds for `0<eta<eta_max`, fails for `eta>eta_max`, and at `eta=eta_max` holds iff the total log power `P<=K` (damped-endpoint theorem; verified in the checks by the exact exponent identity). **Minor erratum:** the per-step display in the weighted-norm report wrote `B_j = beta_N a^{w-5-theta} s_j^{d-w-kappa}`; the sign must be `a^{w-5+theta}` to match its own `Raw=a^{w-7+theta} sum_j ...` and its own final `eta_max=m-4+theta-kappa`. The final formulas and downstream conclusions there are correct. `checks.py` §C5 certifies that the corrected sign gives the stated `eta_max` and that the wrong sign would give `m-4-theta-kappa`.

---

## 5. What is proved, what remains open

**Proved (exact finite/real algebra).**
- `A_{mu nu}=O_{mu nu}-O_{nu mu}` is a nonzero `B_4`-equivariant map `Lambda^2 R^4 -> V_6` in the actual dictionary; the induced channel map `Phi: Sym^1 R^4 (x) R^4 (x) V_4 -> V_6` is nonzero (`Phi(T_{01}=1,g)=240`), so the first-order `m=1,w=6,d_C=6` channel survives `B_4`, Bianchi/Ricci, antisymmetry and invariant-polynomial identities; `1 <= dim Hom <= 1373`.
- Infinite-channel tail summability iff `sum c_d L^{-d}<infinity`, with exact two-sided bounds and sharp regular-variation boundary `c_d=L^{alpha d}d^{-r}(log d)^{-s}`; critical exponential rate `L^d` needs `r>1` (or `r=1,s>1`).
- Exact `sigma_m(w,d;kappa,theta)`, sharp ceiling at `d0`, dictionary-aware minimal-subtraction table for `D` and `D_conn`, `{0,4,5}` cost `142`/`141`, and endpoint `eta_max=m_sub-4+theta-kappa`; corrected `B_j` sign erratum.

**Open (actual 4D SU(2) Wilson).**
- Whether the Wilson OPE coefficient of the `m=1,w=6,d_C=6` channel vanishes dynamically (or can be removed by an exact coincident subtraction through `d_C=6` in the actual residual-frame OPE). The present result proves that no symmetry or local-polynomial identity forces this vanishing; it does not prove the coefficient is nonzero.
- Actual-Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, the exact subtraction map, the atom/density or operator-representative floor, `(I2)`, `E`, scalar Ward/F3/reconstruction, the mass gap, and Clay prize status.

**Consequence for the chain.** If the first-order `d_C=6` coefficient is not dynamically killed, the chain must either subtract it (adding a `d_C=6` contact subtraction beyond `{0,4,5}`) or use the full-source margin `sigma=1+kappa` at `theta=0` with `kappa<1`; the order-zero `B_4` vanishing alone cannot be propagated to `sigma=0`, `kappa<2`.

---

## 6. Files, checks, and credits

- `checks.py`: pure Python 3 standard library (`fractions`, `itertools`), deterministic, reads no files. Run `python3 checks.py > checks.log`. Sections: A explicit polynomial-jet witness, `B_4` equivariance over 384 matrices, frame trace invariance, nonzero channel map, inherited ambient Hom `(0,1373,0)`; B exact tail summability identities, bounds and boundary sequences; C weighted `sigma_m`, dictionary-aware minimal-subtraction table and boundary sharpness, sharp ceiling, endpoint sign audit.
- `checks.log`: full PASS/FAIL log; **TOTAL PASS 27 FAIL 0** (all checks pass).
- Credits: Smith, "Yang-Mills mass gap" manuscript, Zenodo `24094979` (CC-BY-4.0; dictionary definition `s05:def:dictionary` and low-grade lemma); prior campaign synthesis reports on the `B_4` weight-6 channels, Taylor-order channel margin and uniform-tail obstruction, weighted conditional-expectation/channel-margin theorem, damped endpoint/aggregate bound, adaptive subtraction window, and dictionary-aware subtraction theorem; these are internal derivations, no external code or unlicensed material was copied. External context only: Clay problem remains unsolved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
