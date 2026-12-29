# Canonical weighted-ray classification and exact signed defect criteria for dilation defects

## Integrator card

- **Exact claims and labels.**
  1. **Theorem A (canonical weighted-ray classification; `PROVED`).** Let `q >= 2`, `w_j = q^(4j) a_j > 0` with `R(w) = sup_j a_(j+1)/a_j < infinity`, `X_w = {f : sup_j |f_j|/w_j < infinity}`, and let `K_w = {f in X_w : f_j/q^(4j) -> 0}` be the canonical `o(S^4)` subspace. Then `T f_j = q^4 f_j - f_(j+1)` maps `K_w` boundedly into itself and is **injective for every weight**; it is **bijective onto `K_w` if and only if `K(w) < infinity`**, with exact inverse norm `K(w) = q^(-4) sup_j a_j^(-1) sum_(l>=j) a_l`; when `K(w) = infinity`, `T|K_w` is injective non-surjective and its inverse on its range is **unbounded**, and the range is exactly `{g in K_w : b_j = g_j/q^(4j), sum_n b_n converges and sup_j |sum_(m>=0) b_(j+m)|/a_j < infinity}`. In particular the ambient-space "surjective non-injective" branch does not survive on canonical residuals.
  2. **Corollary A1 (full doubling-closed class; `PROVED`).** On the raywise direct product canonical space over a doubling-closed side class with ray weights `w_theta`, `T` is injective always and surjective if and only if `sup_theta K(w_theta) < infinity`; the inverse norm is then `sup_theta K(w_theta)`.
  3. **Theorem B (exact signed canonical-solvability criterion; `PROVED`).** On a ray with `delta_j = e_j S_j^4`, a canonical solution `T_q rho = delta` (`rho_j/S_j^4 -> 0`) exists if and only if the series `sum_n e_n` converges and `sup_j |sum_(m>=0) e_(j+m)| < infinity`. It is then unique and `rho_j/S_j^4 = q^(-4) sum_(m>=0) e_(j+m)` with exact norm `q^(-4) sup_j |sum_(m>=0) e_(j+m)|`. If the series diverges, no canonical solution exists.
  4. **Theorem B1 (sharp unsigned envelope ceiling; `PROVED`).** For nonnegative `epsilon` on a ray, `H(epsilon) = sup_j sum_(m>=0) epsilon_(j+m) = sum_m epsilon_m`. If `sum_m epsilon_m < infinity`, every real defect with `|e_j| <= epsilon_j` has a canonical solution and the sharp uniform constant over all signs is `(1/q^4) sum_m epsilon_m` (attained by the sign-aligned defect `e = epsilon`). If `sum_m epsilon_m = infinity`, the class `{|e_j| <= epsilon_j}` is not uniformly boundedly solvable: finite-horizon sign-aligned defects have residual ratio `(1/q^4) sum_(m=0)^J epsilon_m`, unbounded in `J`, and the infinite sign-aligned sequence has no canonical solution. Thus the unsigned envelope criterion is the sharp **worst-case** ceiling, not a necessary condition for a given signed defect.
  5. **Counterexample B2 (non-necessity of the unsigned envelope; `PROVED` algebra / `COUNTEREXAMPLE` in the abstract positive-partition class).** The signed alternating-harmonic defect `e_j = (-1)^j/(j+1)` has `|e_j| = 1/(j+1)`, `H(|e|) = infinity`, yet its unique canonical residual is `rho_j/S_j^4 = (-1)^j alpha_(j+1)/16` with `alpha_n = integral_0^1 x^(n-1)/(1+x) dx in (0, 1/n]`, norm exactly `ln 2 / 16 = 0.04332169878...`. It is realized by positive canonical partition functions `Z_0 = 1`, `Z_1(S_j) = exp(r_j S_j^4)` on the ray `S_j = 2^j` with `r_j = (-1)^j alpha_(j+1)/16` and zero pressure.
  6. **Theorem B3 (signed tower dichotomy; `PROVED`).** For a family of canonical residuals `rho^(r)` on a doubling-closed side class with defect ratios `e^(r)(S) = (T rho^(r))(S)/S^4`, the uniform bound `sup_(r,S) |rho^(r)(S)|/S^4 <= M` holds if and only if all ray tail series `sum_(m>=0) e^(r)(q^(j+m) theta)` converge and their absolute sums are bounded by `q^4 M`; the sharp value is `q^(-4) sup_(r,theta,j) |sum_(m>=0) e^(r)(q^(j+m) theta)|`. This can be finite when `sup_(r,theta) sum_m |e^(r)| = infinity` (for example `e^(r)_j = (-1)^j/(j+1)` independently of `r`), while the unsigned envelope bound `|e^(r)| <= epsilon^(r)` with `sup_(r,theta) H(epsilon^(r)) < infinity` implies the signed bound with the same constant.
- **Scope:** exact operator/sequence algebra on weighted dyadic rays and doubling-closed side classes, and explicit positive-partition-function witnesses in the abstract positive-partition class. **No actual 4D SU(2) Wilson estimate is proved**; actual-Wilson `(R_p)` for `p < 4`, log-defect `b > 1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, and the mass gap remain `OPEN`.
- **Constants:** `q^4` (`16` for `q = 2`, `81` for `q = 3`); inverse power constants `1/(q^4 - q^p)` (`1/15, 1/14, 1/12, 1/8` at `q = 2`; `1/80, 1/78, 1/72, 1/54` at `q = 3`); round trip `17/15`; `Q(a) = 1/(2^(p-4) - 1)` for `p > 4`; `p = 4` block residual norm `N/16`; `ln 2/16` certified in `(0.0433216987787, 0.0433216987851)`; `2/137 < ln 2/16 < 1/16`.
- **Files:** `REPORT.md`; `checks.py`; `checks.log`. `checks.py` is pure standard-library Python, deterministic, reads no files, and reports `SUMMARY: PASS=3265 FAIL=0`.
- **One-line public summary:** exact classification of the dilation-defect operator on the canonical `o(S^4)` subspace (where the ambient surjective non-injective branch disappears and the inverse is unbounded for `K(w) = infinity`), plus the exact signed tail-sum criterion showing the unsigned defect envelope is the sharp worst-case ceiling but not necessary for a given signed defect or tower.
- **Opening exploited:** the inherited weighted-ray classification of `T` on the ambient weighted `ell-infinity` space `X_w`, which left the physical canonical subspace `K_w = {rho/S^4 -> 0}` unclassified and whose `K = infinity, sup_j P_j/a_j < infinity` surjectivity proof uses a non-canonical section; the inherited envelope inversion / tower dichotomy using `H(epsilon)`, together with the recorded precision erratum that an `H = infinity` converse cannot hold for a single canonical residual; and the parallel little-weighted-space refinement `c_0(w) = {f_j/w_j -> 0}`, which is a different subspace from `K_w` except at `p = 4` or bounded weights.
- **Ledger item moved:** `C15-L3` (defect envelope, weighted-ray classification, inverse-weight `K(w)`, and tower dichotomy): canonical `K_w` classification and range theorem added; ambient "surjective non-injective" branch removed for canonical data; exact signed defect criterion, sharp envelope worst-case ceiling, alternating-harmonic counterexample to necessity, and signed tower dichotomy added. Actual-Wilson leaves remain `OPEN`.

---

## 1. Setting and inherited facts

Fix `q >= 2` (block doubling `q = 2`). On a one-sided dyadic ray `S_j = q^j S_0` (`j >= 0`), put `w_j = q^(4j) a_j` with `a_j > 0`, and define

```
X_w = {f : ||f||_w := sup_j |f_j|/w_j < infinity},
R(w) = sup_j a_(j+1)/a_j,     K(w) = q^(-4) sup_j a_j^(-1) sum_(l>=j) a_l,
(T f)_j = q^4 f_j - f_(j+1),   P_j = sum_(l<j) a_l,   Q(a) = sup_j P_j/a_j.
```

When `R(w) < infinity`, `T` is bounded on `X_w` with `||T|| = q^4 + R(w)`; when `K(w) < infinity`, `T` is bijective on `X_w` with `(T^(-1) g)_j = sum_(m>=0) q^(-4(m+1)) g_(j+m)` and `||T^(-1)|| = K(w)`. The inherited classification of `T` on the ambient space `X_w` is:

- `T` is injective iff `inf_j a_j = 0`;
- `T` is surjective iff `K(w) < infinity` or `Q(a) < infinity`;
- `T` is bijective iff `K(w) < infinity`;
- hence the four ambient cases: bijective (`K < infinity`); injective non-surjective (`K = infinity, inf a = 0`); surjective non-injective (`K = infinity, inf a > 0, Q < infinity`); neither.

Write `f_j = q^(4j) u_j` and `g_j = q^(4j) b_j`. Then

```
||f||_w = sup_j |u_j|/a_j,    ||g||_w = sup_j |b_j|/a_j,
(T f)_j = q^(4j) q^4 (u_j - u_(j+1)),    so    T f = g  <=>  u_j - u_(j+1) = b_j / q^4.     (1.1)
```

The physical canonical condition in the dilation-defect setting is `rho = o(S^4)`, i.e. `rho_j/S_j^4 -> 0`, which is `u_j -> 0`. Define the **canonical space**

```
K_w := { f in X_w : u_j = f_j/q^(4j) -> 0 as j -> infinity }.
```

This is the space of canonical residuals. It must be distinguished from the **little weighted space**

```
c_0(w) := { f in X_w : f_j/w_j -> 0 } = { u : |u_j|/a_j -> 0 }.
```

Both spaces are closed subspaces of `X_w` only when `a` is bounded above (in particular when `a_j -> 0` or `a_j` is bounded), but in general `K_w` and `c_0(w)` are different: `K_w` requires `u_j -> 0`, while `c_0(w)` requires `|u_j|/a_j -> 0`. Neither contains the other without an assumption on `a`:

- if `a_j -> 0`, then `c_0(w) subset K_w` strictly (take `u_j = a_j`: `u_j -> 0` but `u_j/a_j = 1` not `-> 0`);
- if `a_j -> infinity`, then `K_w subset c_0(w)` strictly (take `u_j = 1`: `u_j/a_j = 1/a_j -> 0` but `u_j = 1` not `-> 0`);
- at `a_j = 1` (`p = 4`), `K_w = c_0(w) = c_0`.

Since `T f = g` implies `b_j = q^4 (u_j - u_(j+1))`, if `u_j -> 0` then `b_j -> 0`; therefore `T` maps `K_w` boundedly into itself. Also `ker T = span{q^(4j)}` on `X_w` (solve `u_j = u_(j+1)`), and `q^(4j) notin K_w` because `u_j = 1` does not tend to `0`.

---

## 2. Theorem A: canonical weighted-ray classification (`PROVED`)

> **Theorem A.** Let `w_j = q^(4j) a_j > 0` with `R(w) < infinity`.
> 1. `T : K_w -> K_w` is bounded and injective for every weight `w`.
> 2. `T : K_w -> K_w` is surjective (hence bijective) if and only if `K(w) < infinity`. In that case `|| (T|K_w)^(-1) || = K(w)`.
> 3. If `K(w) = infinity`, then `T : K_w -> K_w` is injective non-surjective, its inverse on its range is unbounded, and
>    `T(K_w) = { g in K_w : b_j = g_j/q^(4j), sum_n b_n converges and sup_j a_j^(-1) |sum_(m>=0) b_(j+m)| < infinity }`,     (2.1)
>    with the unique canonical solution `u_j = q^(-4) sum_(m>=0) b_(j+m)`.
> 4. On a doubling-closed side class with orbit representatives `theta` and ray weights `w_theta`, let `K_w` be the raywise direct-product canonical space `{f in X_w : u^theta_j -> 0 for every theta}`. Then `T` is injective always and surjective iff `sup_theta K(w_theta) < infinity`; the inverse norm is then `sup_theta K(w_theta)`.

**Proof.**

*(1)* Boundedness follows from `T : X_w -> X_w` bounded; `T f in K_w` since `(T f)_j/q^(4j) = q^4(u_j - u_(j+1)) -> 0` when `u_j -> 0`. If `T f = 0` with `f in K_w`, then `u_j = u_(j+1)` for all `j`, so `u_j = c` is constant; `u_j -> 0` forces `c = 0`, hence `f = 0`. Injectivity holds for every `w`.

*(2), sufficiency.* Assume `K(w) < infinity`. Then `sum_l a_l = q^4 a_0 K_0 <= q^4 a_0 K(w) < infinity`, so `a_j -> 0`. Let `g in K_w` with `M = ||g||_w < infinity`; thus `b_j -> 0` and `|b_j| <= M a_j`. Define

```
u_j := q^(-4) sum_(l>=j) b_l .
```

The series converges absolutely since `sum_l a_l < infinity`. Then

```
|u_j| <= M q^(-4) sum_(l>=j) a_l <= M K(w) a_j,
```

so `f_j = q^(4j) u_j` lies in `X_w` with `||f||_w <= M K(w)`. Moreover `|u_j| <= M q^(-4) sum_(l>=j) a_l -> 0` because the tail of a convergent series tends to `0`; hence `f in K_w`. Finally `q^4(u_j - u_(j+1)) = b_j`, so `T f = g`. Thus `T : K_w -> K_w` is surjective and `||(T|K_w)^(-1)|| <= K(w)`. Sharpness: take `b_l = a_l` (so `g_j = w_j`). Since `sum a_l < infinity`, `b_l -> 0`, so `g in K_w` with `||g||_w = 1`; the formula gives `u_j = q^(-4) sum_(l>=j) a_l` and `|u_j|/a_j = q^(-4) a_j^(-1) sum_(l>=j) a_l`, whose supremum over `j` is exactly `K(w)`. Hence `||(T|K_w)^(-1)|| = K(w)`.

*(3), non-surjectivity for `K(w) = infinity`.* We construct a canonical defect `g in K_w` with no canonical preimage. Two exhaustive cases.

- **Case sum_l a_l < infinity.** Then `a_l -> 0` and `K(w) = infinity` means `sup_j q^(-4) a_j^(-1) sum_(l>=j) a_l = infinity`. Put `b_l := a_l`. Then `b_l -> 0`, `|b_l| <= a_l`, so `g_j := q^(4j) b_j` lies in `K_w` with `||g||_w = 1`. Any solution of `T f = g` has `u_j = c - q^(-4) sum_(l<j) a_l` by (1.1). Canonical requires `u_j -> 0`; since `sum_(l<j) a_l -> sum_l a_l < infinity`, this forces `c = q^(-4) sum_l a_l`, hence `u_j = q^(-4) sum_(l>=j) a_l`. But `sup_j |u_j|/a_j = K(w) = infinity`, so `f notin X_w`. Therefore `g` has no canonical preimage.

- **Case sum_l a_l = infinity.** Construct pairwise disjoint finite blocks `B_k = [j_k, L_k]` with `j_1 < L_1 < j_2 < L_2 < ...` and `sum_(l in B_k) a_l >= 1` for every `k` (possible because every tail of `sum a_l` diverges). Define `b_l := min(a_l, 1/k)` for `l in B_k`, and `b_l := 0` otherwise. Then `0 <= b_l <= a_l`, and `b_l <= 1/k` on `B_k` with `k -> infinity`, so `b_l -> 0`; hence `g_j := q^(4j) b_j` lies in `K_w` with `||g||_w <= 1`. On each block, `sum_(l in B_k) min(a_l, 1/k) >= min(sum_(l in B_k) a_l, 1/k) = 1/k` (if some term is at least `1/k` the left side is at least `1/k`; otherwise all terms are below `1/k` and the sum equals `sum a_l >= 1 >= 1/k`). Hence `sum_l b_l >= sum_k 1/k = infinity`. Because `b_l >= 0`, any solution `u_j = c - q^(-4) sum_(l<j) b_l` tends to `-infinity` as `j -> infinity`, so it cannot tend to `0` (and is not in `X_w`). Thus `g` has no canonical preimage.

In both cases `T : K_w -> K_w` is not surjective; together with (1) it is injective non-surjective.

*Unbounded inverse on the range when `K(w) = infinity`.* Fix `n >= 1`. Since `sup_j q^(-4) a_j^(-1) sum_(l>=j) a_l = infinity`, choose `j` with `sum_(l>=j) a_l > 2 n q^4 a_j`, and then choose a finite `L >= j` with `sum_(l=j)^L a_l > n q^4 a_j`. Let `b_l := a_l` for `j <= l <= L` and `b_l := 0` otherwise. Then `g_j = q^(4j) b_j` is compactly supported, hence lies in `K_w`, with `||g||_w = 1`. By (2.1) its unique canonical preimage is `u_m = q^(-4) sum_(l>=m) b_l`, and at `m = j`, `|u_j|/a_j > n`. Hence `|| (T|K_w)^(-1) g ||_w > n`; as `n` is arbitrary, the inverse on the range is unbounded.

*Range formula (2.1).* If `g = T f` with `f in K_w`, then by (1.1) and `u_(j+M) -> 0` as `M -> infinity` for fixed `j`,

```
u_j = lim_(M->infinity) q^(-4) sum_(m=0)^(M-1) b_(j+m).
```

Thus the series `sum_n b_n` converges for every starting index, `u_j = q^(-4) sum_(m>=0) b_(j+m)`, and `sup_j a_j^(-1)|u_j| <= ||f||_w < infinity`. Also `g in K_w` because `T(K_w) subset K_w`. Conversely, if `g in K_w` and the two conditions in (2.1) hold, define `u_j := q^(-4) sum_(m>=0) b_(j+m)`. Since the series converges, its tail tends to `0`, so `u_j -> 0`; the bound says `f_j = q^(4j) u_j` lies in `X_w`; hence `f in K_w`, and `q^4(u_j - u_(j+1)) = b_j`, so `T f = g`. This proves (2.1).

*(4)* On each ray `theta`, `T` is injective with range characterized ray-by-ray. If `M := sup_theta K(w_theta) < infinity`, then for `g in K_w` with `||g||_w <= 1`, the raywise formula `u^theta_j = q^(-4) sum_(l>=j) b^theta_l` gives `|u^theta_j| <= K(w_theta) a^theta_j <= M a^theta_j` and `u^theta_j -> 0` on every ray, so `f in K_w` and `||f||_w <= M`. If `sup_theta K(w_theta) = infinity`, choose rays `theta_n` with `K(w_(theta_n)) > 2 n` (if some ray has `K = infinity`, use the unbounded-block construction on that ray; otherwise use the sharpness defect `b = a` on each chosen ray). On each `theta_n` take a canonical defect `g_n` with `||g_n||_w <= 1` and every preimage of norm `> n`. The defect `g` equal to `g_n` on the ray `theta_n` and `0` elsewhere lies in `K_w` with `||g||_w <= 1`, but every preimage restricts to a preimage on each `theta_n`, so `||f||_w > n` for all `n`, impossible. Hence `T` is not surjective. Combined with (1) this proves (4). QED.

### 2.1 Explicit sharp witnesses and the collapse of the four-way table

The canonical classification has only two cases: **bijective (`K(w) < infinity`)** or **injective non-surjective with unbounded inverse on the range (`K(w) = infinity`)**. In particular the ambient third case (`K = infinity, inf a > 0, Q < infinity`, "surjective non-injective") is absent on `K_w`.

**Witness 1 (`p = 4`, `a_j = 1`, `w_j = q^(4j)`).** On `X_w`, `T` is neither injective nor surjective, with kernel `f_j = q^(4j)`. The kernel element has `u_j = 1`, so it is not in `K_w`. On `K_w = c_0`:

- the block defect `b^(N)_j = 1` for `0 <= j <= N-1` and `0` for `j >= N` is compactly supported, hence in `K_w`, with `||g^(N)||_w = 1`; its unique canonical preimage is `u_j = (N-j)/q^4` for `j < N` and `0` otherwise, with `||u||_w = N/q^4 -> infinity`;
- the defect `b_j = 1/(j+1)` is canonical (`b_j -> 0`, `|b_j| <= 1 = a_j`), but any solution is `u_j = c - H_j/q^4` with `H_j = sum_(l=1)^j 1/l -> infinity`, so `u_j -> -infinity` for every finite `c`; no canonical preimage exists.

This is the exact analytic content of the `p = 4` one-log loss: the finite-horizon amplification is `(J+1)/q^4`, the inverse on canonical data is unbounded, and a non-summable canonical defect in `K_w` cannot be inverted inside `K_w`.

**Witness 2 (`p > 4`, `q = 2`, `p = 5`, `a_j = 2^j`, `w_j = 32^j`).** Here `K(w) = infinity`, `inf_j a_j = 1 > 0`, `Q(a) = sup_j (2^j - 1)/(2^j) = 1 < infinity`, so the inherited ambient classification puts `T : X_w -> X_w` in the surjective non-injective branch. On canonical data:

- the defect `b_j = 1/(j+1)` satisfies `b_j -> 0` and `|b_j| <= 2^j = a_j`, so `g_j = 2^(4j)/(j+1)` lies in `K_w` with `||g||_w = 1` (attained at `j = 0`);
- on `X_w` the canonical equation has the explicit solution `u_j = -(1/q^4) H_j = -H_j/16`; its weighted ratio is bounded (`H_j/(16 * 2^j) <= 1/32` for all `j >= 1`), so `g` does have a non-canonical `X_w` preimage;
- however `u_j = -H_j/16 -> -infinity`, so this preimage is not in `K_w`, and the general solution `u_j = c - H_j/16` cannot tend to `0` for any finite `c`; hence `g` has **no canonical preimage**;
- the kernel element `u_j = 1` (i.e. `f_j = q^(4j)`) satisfies `f_j/w_j = 1/a_j = 2^(-j) -> 0`, so it lies in `c_0(w)`, but it does not lie in `K_w`. Thus `c_0(w)` retains a kernel and is strictly larger than `K_w` at `p = 5`.

**Witness 3 (`sum a_l < infinity`, `K(w) = infinity`; e.g. `a_j = 1/(j+1)^2`).** Here `a_j -> 0` is summable, and the telescoping bound `1/(l+1)^2 >= 1/((l+1)(l+2)) = 1/(l+1) - 1/(l+2)` gives `sum_(l>=j) a_l >= 1/(j+1)`, so `sum_(l>=j) a_l/a_j >= j+1 -> infinity` and `K(w) = infinity`. The canonical defect `b_j = a_j` (`g_j = q^(4j) a_j`) lies in `K_w` with norm `1`, but the only canonical solution satisfies `|u_j|/a_j = q^(-4) sum_(l>=j) a_l/a_j >= q^(-4)(j+1) -> infinity`; hence `g` is not in the canonical range, consistent with Theorem A(3).

**Witness 4 (`p < 4`, `a_j = 4^(-j)`, `q = 2`).** Here `K(w) = (1/16)/(1 - 1/4) = 1/12 < infinity`, and both spaces are covered by the bijective case. Nevertheless `c_0(w)` and `K_w` differ: the function `u_j = a_j = 4^(-j)` satisfies `|u_j|/a_j = 1` and `u_j -> 0`, so `f_j = q^(4j) u_j = 4^j` lies in `K_w` with `||f||_w = 1`, while `f_j/w_j = u_j/a_j = 1` does not tend to `0`, so `f notin c_0(w)`.

**Table (power weights at `q = 2`).**

| weight | `a_j` | `K(w)` | ambient `X_w` | canonical `K_w` | little `c_0(w)` |
|---|---:|---:|---|---|---|
| `p < 4` | `2^((p-4)j) -> 0` | `1/(16-2^p) < infinity` | bijective | bijective, norm `K(w)` | bijective; `c_0(w) subset K_w` strictly |
| `p = 4` | `1` | `infinity` | neither (kernel `span{16^j}`) | injective non-surjective, unbounded inverse | `= K_w = c_0` |
| `p > 4` | `2^((p-4)j) -> infinity` | `infinity`, `Q = 1/(2^(p-4)-1)` | surjective non-injective | injective non-surjective, unbounded inverse | surjective non-injective (kernel `span{16^j}`); `K_w subset c_0(w)` strictly |
| log `a_j = (j+1)^(-b)` | `-> 0` | `infinity` | injective non-surjective | injective non-surjective | subset of `K_w` when `a -> 0`; no kernel |

**Scope note on the parallel little-weighted-space refinement.** A parallel computation lane studies `c_0(w) = {f_j/w_j -> 0}`. That space is not the canonical space `K_w = {f_j/q^(4j) -> 0} cap X_w`: at `p = 4` they coincide, at `p < 4` `c_0(w)` is strictly smaller than `K_w`, and at `p > 4` `c_0(w)` is strictly larger than `K_w` and keeps the kernel `span{q^(4j)}`. Consequently (i) the phrase "canonical residuals lie in `c_0(w)`" is valid only when `a` is bounded (in particular at `p = 4`), and (ii) the ambient surjective non-injective branch, even when it survives on `c_0(w)` at `p > 4`, does not supply canonical preimages for canonical defects. Theorem A is stated and proved for `K_w`; it neither uses nor assumes any `c_0(w)` classification.

---

## 3. Theorem B: exact signed canonical-solvability criterion and envelope/tower dichotomy (`PROVED`)

### 3.1 Exact criterion for a given signed defect

Let `delta_j := e_j S_j^4` with real `e_j`, and let `T_q rho = delta` mean `(T_q rho)_j = q^4 rho_j - rho_(j+1) = delta_j`. Write `rho_j = S_j^4 r_j`; then

```
q^4 (r_j - r_(j+1)) = e_j,     i.e.   r_j - r_(j+1) = e_j/q^4.      (3.1)
```

> **Theorem B.** A canonical solution `rho` (`rho_j/S_j^4 = r_j -> 0`) of `T_q rho = delta` exists if and only if:
> (i) the series `sum_(n>=0) e_n` converges, and
> (ii) `sup_j |sum_(m>=0) e_(j+m)| < infinity`.
> In that case the canonical solution is unique and
> `rho_j/S_j^4 = q^(-4) sum_(m>=0) e_(j+m)`,     `sup_j |rho_j|/S_j^4 = q^(-4) sup_j |sum_(m>=0) e_(j+m)|`.     (3.2)
> If `sum_n e_n` diverges, no canonical solution exists.

**Proof.** *Necessity.* From (3.1), for integers `M >= 1`, `r_j - r_(j+M) = q^(-4) sum_(m=0)^(M-1) e_(j+m)`. Since `r -> 0` along the ray, letting `M -> infinity` gives `r_j = q^(-4) lim_(M->infinity) sum_(m=0)^(M-1) e_(j+m)`. Hence the partial sums converge for every `j` (equivalently `sum_n e_n` converges), and `|r_j| <= q^(-4) sup_m |partial sums|`, giving (ii). Uniqueness: the difference of two canonical solutions satisfies `r_j = r_(j+1)`, so it is a constant tending to `0`, hence `0`.

*Sufficiency.* Assume (i) and (ii). Set `r_j := q^(-4) sum_(m>=0) e_(j+m)`. Because the series converges, its tail tends to `0`: `r_j -> 0`. By (ii), `sup_j |r_j| < infinity`. Hence `rho_j := S_j^4 r_j` is canonical and bounded in normalized ratio. Moreover `q^4(r_j - r_(j+1)) = sum_(m>=0) e_(j+m) - sum_(m>=0) e_(j+1+m) = e_j`, so `T_q rho = delta`. Formula (3.2) is immediate. If `sum_n e_n` diverges, the necessity argument shows that no canonical solution can exist. QED.

**Contrast with the unsigned envelope.** For nonnegative `epsilon_j` on a ray,

```
H(epsilon) = sup_(j>=0) sum_(m>=0) epsilon_(j+m) = sum_(m>=0) epsilon_m,     (3.3)
```

because the tails of a nonnegative series are decreasing in `j` and the supremum is the `j = 0` term. The inherited envelope theorem proves that `|e_j| <= epsilon_j` and `sum_m epsilon_m < infinity` imply (i), (ii) and the bound `sup_j |r_j| <= q^(-4) sum_m epsilon_m`. Theorem B identifies the exact object `sum_(m>=0) e_(j+m)` behind this bound: the unsigned envelope dominates the absolute tail sums term by term, and is sharp for the worst sign pattern, but can be strictly larger than the actual tail sum when signs cancel.

### 3.2 Sharp unsigned envelope ceiling

> **Theorem B1.** Let `epsilon_j >= 0`, `H(epsilon) = sum_m epsilon_m`.
> 1. If `H(epsilon) < infinity`, every real sequence `e` with `|e_j| <= epsilon_j` satisfies Theorem B, and
>    `sup_{|e_j| <= epsilon_j} sup_j |rho_j|/S_j^4 = q^(-4) H(epsilon)`,
>    attained by the sign-aligned defect `e_j = epsilon_j`.
> 2. If `H(epsilon) = infinity`, the class `{|e_j| <= epsilon_j}` is not uniformly boundedly solvable: the finite-horizon defects `e^(J)_j = epsilon_j` for `j <= J` and `0` for `j > J` have canonical residual ratio `q^(-4) sum_(m=0)^J epsilon_m` at `j = 0`, which is unbounded in `J`; the infinite sign-aligned defect `e = epsilon` has no canonical solution at all.

**Proof.** (1) Absolute convergence `sum_m |e_(j+m)| <= sum_m epsilon_m <= H(epsilon)` gives Theorem B and the bound; `e = epsilon >= 0` gives `r_0 = q^(-4) sum_m epsilon_m`, while for every `j`, `sum_(m>=0) epsilon_(j+m) <= sum_m epsilon_m = H(epsilon)`, so the supremum is `q^(-4) H(epsilon)`. (2) For `e^(J)` with nonnegative entries, `r_0 = q^(-4) sum_(m=0)^J epsilon_m` by (3.1); for `e = epsilon`, `r_j - r_(j+1) = epsilon_j/q^4 >= 0` with `sum_j e_j = infinity` forces `r_j -> -infinity`, so no `r_j -> 0` solution exists. QED.

Thus the unsigned envelope criterion is exactly the sharp **universal worst-case ceiling** over all sign patterns compatible with `epsilon`. It is not a necessary condition for a given signed defect, as the next counterexample shows.

### 3.3 Counterexample B2: signed cancellation with `H(|e|) = infinity` (`COUNTEREXAMPLE`, abstract positive-partition class)

Take

```
e_j := (-1)^j / (j+1),     epsilon_j := 1/(j+1).
```

Then `|e_j| = epsilon_j` and `H(epsilon) = sum_(j>=0) 1/(j+1) = infinity` (harmonic; the exact lower bound `H_(2^n) >= 1 + n/2` suffices). Nevertheless:

1. The series `sum_j e_j` converges by the alternating-series test, and for every `j >= 0`,

```
sum_(m>=0) e_(j+m) = (-1)^j alpha_(j+1),     alpha_n := sum_(m>=0) (-1)^m/(n+m) = integral_0^1 x^(n-1)/(1+x) dx in (0, 1/n].
```

The integral identity follows by expanding `1/(1+x) = sum_(m>=0) (-1)^m x^m` on `[0,1)` and integrating term by term; the bound `0 < alpha_n <= 1/n` is the alternating-series estimate (the terms `1/(n+m)` are decreasing). In particular `alpha_1 = ln 2` and `alpha_n` decreases to `0`.

2. By Theorem B the unique canonical residual is

```
rho_j/S_j^4 = r_j = (-1)^j alpha_(j+1) / 16,     sup_j |r_j| = (ln 2)/16 = 0.04332169878... < 1/16.
```

The certified rational bracket `0.0433216987787 < ln 2/16 < 0.0433216987851` is checked below. Thus `H(|e|) = infinity` while the canonical residual is uniformly bounded and tends to `0`; the envelope hypothesis `H(epsilon) < infinity` is not necessary for a specific signed defect.

3. **Positive canonical realization.** Let `S_j = 2^j` (`q = 2`, `S_0 = 1`) be the ray and set `F_0 = F_1 = 0`, `log Z_0(S) = 0` for all `S`, and

```
log Z_1(S_j) := r_j S_j^4 = (-1)^j alpha_(j+1) S_j^4 / 16,      log Z_1(S) := 0 off the ray.
```

Then `Z_r(S) > 0` everywhere, `G_0 = 0`, `G_1(S_j) = r_j S_j^4 = o(S_j^4)` since `r_j -> 0`, so both partition functions are canonical with zero pressure. The canonical residual is `rho_(1,0) = G_1 - G_0 = G_1`, and the defect difference is

```
(D_1 - D_0)(S_j) / S_j^4 = (T rho_(1,0))_j / S_j^4 = 16(r_j - r_(j+1)) = e_j = (-1)^j/(j+1).
```

So a positive canonical partition pair can have a non-summable unsigned defect envelope `epsilon_j = 1/(j+1)` while its residual is bounded by `ln 2/16`. This is an abstract positive-partition statement, not a 4D SU(2) Wilson measure.

**Corollary B2a (alternating monotone envelopes).** If `epsilon_j > 0` is nonincreasing with `epsilon_j -> 0` and `e_j = (-1)^j epsilon_j`, then the tail sums converge and `|sum_(m>=0) e_(j+m)| <= epsilon_j` (Leibniz), so the canonical residual exists with `sup_j |rho_j|/S_j^4 <= epsilon_0/q^4`, bounded uniformly even when `sum_j epsilon_j = infinity` (for example `epsilon_j = 1/(j+1)`). The constant `1` in `|tail_j| <= epsilon_j` is sharp over alternating nonincreasing sequences: for `epsilon_0 = 1`, `epsilon_j = delta^j` (`j >= 1`, `0 < delta < 1`), one has `sum_(m>=0) e_m = 1 - delta + delta^2 - ... = 1/(1+delta) -> 1` as `delta -> 0`.

### 3.4 Signed tower dichotomy

Let `S` be a doubling-closed side class with orbit representatives `theta` and rays `S = q^j theta`. Let `(rho^(r))_r` be a family of canonical residuals with ray ratio `r^(r)(q^j theta) := rho^(r)(q^j theta)/(q^j theta)^4 -> 0` as `j -> infinity` for every `(r, theta)`, and define the signed defect ratios

```
e^(r)(q^j theta) := (T rho^(r))(q^j theta) / (q^j theta)^4 = q^4 (r^(r)(q^j theta) - r^(r)(q^(j+1) theta)).
```

> **Theorem B3 (signed tower dichotomy).** A uniform bound `sup_(r,theta,j) |r^(r)(q^j theta)| <= M` holds if and only if every tail series `sum_(m>=0) e^(r)(q^(j+m) theta)` converges and
> `sup_(r,theta,j) |sum_(m>=0) e^(r)(q^(j+m) theta)| <= q^4 M`.
> The sharp constant is `M = q^(-4) sup_(r,theta,j) |sum_(m>=0) e^(r)(q^(j+m) theta)|`.

**Proof.** Apply Theorem B ray-by-ray to `rho^(r)` and `e^(r)`: convergence of the tail series and the identity `r^(r)(q^j theta) = q^(-4) sum_(m>=0) e^(r)(q^(j+m) theta)` are necessary and sufficient for a canonical residual with those defect ratios, and the norm is the displayed supremum. Taking the supremum over `(r, theta, j)` gives the claim. QED.

**Consequences.**

- If `|e^(r)(S)| <= epsilon^(r)(S)` and `H_* := sup_(r,theta) H_theta(epsilon^(r)) < infinity`, then `sup_(r,theta,j) |sum_(m>=0) e^(r)(q^(j+m) theta)| <= H_*`, which is the inherited uniform tower dichotomy with exact constant `H_*/q^4`; Theorem B3 supplies the matching necessity for the given signed family and the exact signed constant.
- The signed criterion can be finite while `H_* = infinity`. Take one ray and `e^(r)_j := (-1)^j/(j+1)` for every `r`; then `sup_(r,theta) H_theta(|e^(r)|) = infinity`, while Theorem B3 gives `sup_(r,j)|r^(r)_j| = (ln 2)/16 < infinity` (and the same positive canonical realization as in B2, independently of `r`, realizes the tower).
- Theorem B3 is sharp: the sign-aligned finite-horizon tower `e^(r)_j = epsilon_j 1_(j <= J_r)` reaches the envelope ceiling `H_*/q^4` when the finite-horizon sums approach `H_*`.

**Relation to the inherited precision erratum.** The previously recorded erratum states that an `H(epsilon) = infinity` converse cannot produce a single canonical residual with unbounded normalized ratio, because a canonical sequence satisfies `rho_j/S_j^4 -> 0`. Theorem B makes the correct statement exact: for a single defect sequence a canonical solution exists precisely when the signed tail series converges and is bounded, and is then automatically canonical with the norm in (3.2); for the sign-aligned infinite sequence with `sum epsilon = infinity` no canonical solution exists, while its finite-horizon truncations are canonical and have unbounded normalized ratio. The unsigned envelope criterion is sharp as a worst-case class statement (Theorem B1), not as a pointwise necessity (B2).

---

## 4. Ledger move and consumer consequences

**Ledger item moved: `C15-L3` (defect envelope, weighted-ray classification, inverse-weight `K(w)`, tower dichotomy).**

1. **Weighted-ray classification completed on canonical data.** The inherited four-way classification of `T` on `X_w` is correct for the ambient space. Consumers working with canonical residuals `rho = o(S^4)` need the restriction `T : K_w -> K_w`, which has only two cases: bijective iff `K(w) < infinity` (inverse norm `K(w)`), otherwise injective non-surjective with unbounded inverse on its range and the exact range formula (2.1). The ambient "surjective non-injective" branch at `p > 4` is a non-canonical phenomenon: an explicit canonical defect `g_j = q^(4j)/(j+1)` has a bounded `X_w` preimage `u_j = -H_j/q^4` that fails `u_j -> 0`, and no canonical preimage at all. At `p = 4` the canonical inverse is unbounded (`N/q^4` block norms), and a non-summable canonical defect in `K_w` has no canonical preimage.
2. **Full-class corollary.** For a doubling-closed side class, `T` on the raywise canonical direct product is injective always and surjective iff `sup_theta K(w_theta) < infinity`, with inverse norm `sup_theta K(w_theta)`. This is the canonical counterpart of the ambient phase-ray surjectivity criterion; it shows that the canonical version has no `p > 4`-type surjective branch and fails uniformly whenever the ray inverse norms are unbounded.
3. **Defect envelope and tower dichotomy sharpened.** For a given signed defect the exact criterion is convergence and boundedness of the tail sums `sum_(m>=0) e_(j+m)` with exact norm `q^(-4) sup_j |sum_(m>=0) e_(j+m)|`. The unsigned envelope `H(epsilon) = sum_m epsilon_m` is the sharp worst-case ceiling over signs (`q^(-4) H(epsilon)` when finite; not uniformly solvable when infinite), but it is not necessary for a given signed defect: the alternating-harmonic defect has `H(|e|) = infinity` and bounded canonical residual of exact norm `ln 2/16`, realized by positive canonical partition pairs. The signed tower dichotomy replaces `sup H_theta(epsilon^(r)) < infinity` by convergence and boundedness of the signed tail sums for a given family, retaining the envelope condition as the sharp universal sufficient condition.
4. **Consumer guidance.** Any defect-to-residual transfer that works on canonical residuals must book the `K_w` restriction: at `p < 4` the canonical bijection and exact constants `1/(q^4 - q^p)` (`1/15, 1/14, 1/12, 1/8` at `q = 2`) are unchanged and sharp; at `p = 4` or any `K(w) = infinity` weight there is no bounded canonical inverse, so a `p = 4` defect bound in a `K(w) = infinity` class cannot be inverted to an `O(S^4)` residual; at `p > 4` ambient surjectivity does not supply canonical preimages. The unsigned log threshold `b > 1` remains the exact worst-case envelope threshold; a specific signed defect can converge conditionally below it (alternating-harmonic example).
5. **Scope discipline.** All theorems are exact weighted-sequence/operator algebra; the positive realization in B2 is an abstract positive-partition-function witness. No actual 4D SU(2) Wilson input is constructed; `(R_p)` for `p < 4`, logarithmic defect bounds `b > 1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, and the mass gap remain `OPEN`.

---

## 5. Certified computation

`checks.py` is pure Python 3 standard library (`fractions.Fraction` only), deterministic, reads no files, and writes `checks.log` with **3265 PASS / 0 FAIL**:

- `S0`: certified rational bracket `0.693147 < ln 2 < 0.693148` from the fast atanh series `ln 2 = 2 sum_k 1/((2k+1) 3^(2k+1))` with geometric remainder bound; `2/137 < ln 2/16 < 1/16 < 1/15`; exact power constants `1/15, 1/14, 1/12, 1/8` (`q = 2`), `1/80, 1/78, 1/72, 1/54` (`q = 3`), and `17/15`.
- `S1`: finite-horizon `T_q` matrices (`q = 2, 3`, `J = 0..4`), exact inverse entries `q^(-4(l-j+1))`, horizon amplification `(J+1)/q^4`, geometric `K(w)` constants and exact rational canonical inverse tests for `p = 0, 1, 2, 3`.
- `S2`: `p = 4` canonical obstruction: kernel non-canonical; block defects `b = 1` on `[0, N-1]` (`N = 1..8`) with exact residual norms `N/16`; harmonic bounds `H_(2^n) >= 1 + n/2` (`n = 1..8`); no canonical solution for `b_j = 1/(j+1)` tested across rational `c` values.
- `S3`: `p = 5` (`a_j = 2^j`) ambient vs canonical: weighted defect norm `1`, non-canonical `X_w` preimage `u_j = -H_j/16` with bounded ratio, absence of canonical preimage, kernel `u = 1` in `c_0(w)` but not in `K_w`, plus the bounded oscillating weight `a_j = 1 + (-1)^j/2`.
- `S4`: summable `a_j = 1/(j+1)^2` with `K = infinity`: exact telescoping comparison, `K_j >= (j+1)/16`, canonical defect `b = a` with unbounded normalized solution ratio.
- `S5`: `p < 4` separation `c_0(w) subset K_w` strictly at `a_j = 4^(-j)` (`K = 1/12`).
- `S6`: alternating-harmonic partial sums and Leibniz bound `|sum_(m=0)^M e_(j+m)| <= 1/(j+1)`, truncated-horizon identity `16(r_j - r_(j+1)) = e_j` and residual bound `<= 1/(16(j+1))`, bracket for `r_0`, positive canonical realization identities, harmonic divergence `H_64 > 2`, `H_256 > 5`, envelope worst-case horizon `(J+1)/16`, summable-envelope ceiling with `zeta(2)` rational bracket `(1.59, 1.65)`, and signed tower checks.
- `S7`: alternating-monotone Leibniz bounds for harmonic, square, geometric envelopes; sharpness of the constant `1` for `epsilon_0 = 1, epsilon_j = delta^j` with `delta = 1/2, 1/10, 1/100, 1/1000` (limits `1/(1+delta) >= 99/100, 999/1000`).
- `S8`: full-class raywise direct-product checks: `r_n = 1 - 1/n`, exact `K_n = n/16` (`n = 2..12`), geometric partial sums and remainders, two-ray sup norm `3/16`, unbounded family growth.
- `S9`: negative and corruption controls: reversed inequalities, tampered harmonic bounds, wrong inverse constant `1/16 != 1/15`, wrong sign in the residual identity, constant defect divergence, nonnegative envelope maximum at `j = 0`, and kernel non-canonicity.

Run from the report's directory:

```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=3265 FAIL=0
```

The finite rational checks certify the stated exact algebra and finite-window inequalities; the analytic claims (limits, series convergence, supremum identities, `ln 2/16`, `K(w) = infinity` arguments) are proved in Sections 2 and 3.

---

## 6. Qualifications and errata

1. **Ambient vs canonical classification.** The four-way classification of `T` on `X_w` remains valid on `X_w`. Applying the "surjective non-injective" case to canonical residuals is invalid: on `K_w` that case is empty (Theorem A). At `p = 4` the ambient "neither" case becomes injective non-surjective on `K_w`, with unbounded inverse on the range.
2. **Little weighted space vs canonical space.** `c_0(w) = {f_j/w_j -> 0}` and `K_w = {f_j/q^(4j) -> 0}` are distinct subspaces for `p != 4` (and for general unbounded/bounded weights). In particular, the statement that "actual canonical residuals lie in `c_0(w)`" is valid only when `a` is bounded; at `p < 4`, `u_j = a_j` gives a canonical residual outside `c_0(w)`, and at `p > 4` the kernel lies in `c_0(w)` but not in `K_w`. The two classifications must be quoted with their space labels.
3. **Unsigned envelope non-necessity.** The inherited envelope/tower criterion `H(epsilon) < infinity` is the sharp worst-case criterion but is not necessary for a specific signed defect or signed tower: the alternating-harmonic counterexample has `H(|e|) = infinity`, `rho_j/S_j^4 = (-1)^j alpha_(j+1)/16`, exact norm `ln 2/16`, and a positive canonical partition realization. Conversely, the recorded precision erratum on the single-residual `H = infinity` statement is respected: no canonical sequence has unbounded normalized ratio; divergence of the tail series means no canonical solution, and finite-horizon truncations carry the unbounded ratio.
4. **Nonnegative-ray identity.** For nonnegative `epsilon` on a one-sided ray, `sup_j sum_(m>=0) epsilon_(j+m) = sum_m epsilon_m`; the `sup` over `j` is the `j = 0` term. This simplification does not change any inherited constant; it clarifies that `H(epsilon)` is the `ell^1` mass of the envelope on a ray.
5. **Actual-Wilson scope.** No actual 4D SU(2) Wilson estimate is proved or refuted here; all actual-Wilson targets remain `OPEN`. The positive partition pair in B2 is an abstract canonical witness, not a Wilson measure.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
