# Sharp Product-Law Weighted Coherence: L <= 2/n' and K_W = 2

## Integrator card

- **Exact claims / labels:**
  1. **Sharp geometric bound (PROVED, exact finite-dimensional/combinatorial theorem on the product-law class).** In the 4D straight-path no-wrap product-law weighted-coherence testbed, let each coarse edge `e` carry iid halves from a symmetric two-half product law with pure-point single-edge half-conditional operator `A_e = T_e^* T_e`, spectrum in `[0, 1/2]`, and let `v = tensor_e v_e` be a tensor-product eigenfunction with eigenvalues `mu_e in (0, 1/2]`. For every finite straight-path support `S` and every cube side `n' >= 2` (even, legal no-wrap torus),
     ```
     L(v) := D/T_0 <= 2/n' .
     ```
     Equivalently `n' D <= 2 T_0`. This improves the inherited charging bound `L <= 2/(n'-1)` to `L <= 2/n'`; the slack in the inside-anchor load inequality is exactly `2/n' - 2(n'-4)/(n'(n'-1)) = 6/(n'(n'-1)) > 0` for `n' >= 4`.
  2. **Sharp weighted-coherence constant (PROVED, product-law testbed).** Consequently, using the inherited product-law coherence theorem `R_coh(g) <= n'^3` and `R_w = R_coh L/n'^2`,
     ```
     R_w(g) <= 2     for every mean-zero coarse g
     ```
     in the product-Gaussian all-`g` testbed and, via the eigenbasis orthogonality / weighted-average decomposition, in the symmetric pure-point product-law class. Combined with the eight-edge vertex-star lower bound `R_w(star8) = 2n'/(n'+8) -> 2`, the sharp constant is
     ```
     K_W^{prod} = 2  exactly  (supremum; not attained at finite n').
     ```
     This closes the open step left by the report weighted-coherence report (`2 <= K_W <= 12/5`, Remark (ii) "closing the factor `n'/(n'-1)` gap to prove `K_W=2` is the remaining open step") and by the report general-product-law report (sharp `K_W^{prod} in [2,12/5]` OPEN). Labels: `PROVED` for the product-law identity/bounds and the exact value `2`; `PROVED` for the star8 lower bound; sharpness is a supremum limit.
  3. **Actual 4D SU(2) Wilson coherence / weighted `(W)` - `OPEN`.** Every new statement is a product-law testbed theorem. Actual Wilson at `beta_W > 0` correlates fine halves across coarse paths and is non-Gaussian; no actual-Wilson theorem or counterexample is claimed.
- **Scope:** 4D straight-path no-wrap product-law weighted-coherence testbed (symmetric iid two-half pure-point product laws, cube side `n' >= 2`, finite support); exact finite-dimensional algebra and exact rational computation. Not actual 4D SU(2) Wilson, not a Wall-bridge result, not a mass-gap or Clay claim.
- **Constants:** `c = 2/n'`; residual maximum `r_max = (1/2 - c)/2 = (n'-4)/(4n')`; per-inside-anchor load `8 r_max/(n'-1) = 2(n'-4)/(n'(n'-1))`; exact slack `c - load = 6/(n'(n'-1))`; star8 `L = 2/(n'+8)`, `R_coh = n'^3`, `R_w = 2n'/(n'+8)` (`n'=4: 2/3`, `6: 6/7`, `8: 1`, `10: 10/9`, `20: 10/7`, `n'=2000: 500/251 > 199/100`), gap `2 - R_w = 16/(n'+8)`; star8 `L(10)=1/9>1/10` (inherited Lemma-L counterexample preserved) and `<= 2/10`; 2-star non-Gaussian witnesses `R_w(4, mu=2/5)=1061/3225`, `R_w(6, mu=2/5)=2481/6725`; inherited upper-bound endpoint `2n'/(n'-1) <= 12/5` for `n' >= 6` (and `8/3` at `n'=4`) superseded by `2`.
- **Files:** `REPORT.md` (this report), `checks.py` (pure-stdlib deterministic exact `Fraction` certification), `checks.log` (`SUMMARY PASS=2243 FAIL=0 TOTAL=2243`), `explore.py` (exploratory structured/rational exact scan, 381 candidate configurations, no `L > 2/n'` or `R_w > 2` instance found), `CLAIM.md`.
- **One-line public summary:** A sharpened charging argument proves `L <= 2/n'` for every symmetric product-law weighted-coherence eigenmode, closing the open weighted constant at `K_W^{prod} = 2` exactly (matching the eight-edge star supremum), with 2243 exact rational checks and actual 4D SU(2) Wilson coherence left open.
- **Opening exploited:** The earlier working reports weighted-coherence product-law opening: exact full-Gram weighted-coherence formulas for symmetric iid two-half product laws (`p_e = mu_e in (0,1/2]`), the charging bound `L <= 2/(n'-1)` yielding `R_w <= 2n'/(n'-1)` and the bracket `2 <= K_W <= 12/5`, and the explicit report OPEN status of the sharp product-law constant `K_W^{prod} in [2,12/5]`.
- **Ledger item moved:** Weighted-coherence sharp-constant target `C18-L3` (primary; supporting harvest `C18-L1`): status changes from `OPEN` sharp constant in `[2, 12/5]` to **`PROVED` exact sharp value `K_W^{prod} = 2`** and sharpened `L <= 2/n'` on the product-law testbed (product-Gaussian and symmetric pure-point product-law class), with actual 4D SU(2) Wilson `(W)`/coherence remaining `OPEN`.

---

## 1. Setting and exact weighted-coherence dictionary

This report uses the product-law weighted-coherence testbed of the earlier working reports coherence harvest. Fix the 4D straight-path geometry: coarse cube side `n' >= 2` even on a no-wrap legal torus, finite set `S` of coarse straight paths `e = (mu_e, z_e)` with fine endpoints `p_0(e) = 2 z_e` and `p_1(e) = p_0(e) + \hat e_{\mu_e}`. Each edge `e` carries iid halves `\Phi_{e,0}, \Phi_{e,1}` from a probability law with symmetric coarse map `c_e = m_e(\Phi_{e,0}, \Phi_{e,1}) = m_e(\Phi_{e,1}, \Phi_{e,0})`. Let `A_e = (T_e^+)^* T_e^+` on mean-zero coarse functions, with `0 <= A_e <= (1/2) I` (product-law single-edge contraction lemma), and let `v_e` be an eigenfunction with eigenvalue `mu_e in (0, 1/2]`, normalized `||v_e|| = 1`; put `v = tensor_e v_e`.

For a cube anchor `x`, `A_x` is the set of paths cut by cube `x` (exactly one endpoint inside), `sigma_x(e) in {0,1}` records the exterior half, `p_A := prod_{e in A} mu_e`, and `N(A,sigma)` is the number of admissible anchors (no path fully inside cube `x`) cutting exactly edge set `A` with sign vector `sigma`; `N_A := sum_sigma N(A,sigma)` and `N_I` is the number of anchors containing at least one path fully inside. With `p_x := p_{A_x} in (0, 1/2]` (a product of numbers at most `1/2`), the exact full-Gram weighted dictionary is

```
D    = sum_{cut anchors x} p_x (1 - p_x),
T_0  = N_I + sum_{cut anchors x} (1 - p_x) = n'^4 A(v),
N    = sum_{x,y} ( p_{A_x u A_y} 1[agree on A_x cap A_y] - p_x p_y ),
R_coh = N/D,     L = D/T_0,     R_w = N/(n'^2 T_0) = R_coh L/n'^2.
```

The identities hold for every tensor-product eigenfunction of every symmetric iid two-half pure-point product law (no Gaussianity is used); the Gaussian Hermite testbed is the specialization `mu_e = 2^{-m_e}`. Inherited from the product-law coherence theorem: `R_coh(g) <= n'^3` for every mean-zero coarse `g` (all chaos orders) in the product-law class. Also inherited: distinct tensor multi-indices are orthogonal in fine `L^2`, so `w_x(v^k)` is orthogonal to `w_y(v^{k'})` for `k != k'`, and likewise the segments `R_x J v^k` lie in mutually orthogonal tensor sectors; expanding a general mean-zero `g = sum_k c_k v^k` makes `D(g)`, `T_0(g)` and `N(g)` additive over `k` with weights `|c_k|^2`, hence `L(g)` and `R_w(g)` are weighted averages of their eigenfunction values. Thus an eigenfunction bound `L <= 2/n'` and `R_w <= 2` extends to every mean-zero coarse `g`.

## 2. Main theorem: the sharp bound `L <= 2/n'`

**Theorem 1 (sharp weighted geometric bound; `PROVED`, product-law testbed).** For every finite straight-path support `S`, every cube side `n' >= 2` on a no-wrap legal torus, every symmetric iid two-half pure-point product law and every tensor-product eigenfunction `v` with `mu_e in (0,1/2]`,

```
L(v) = D/T_0 <= 2/n' .
```

**Proof.** For `n' = 2`, `2/n' = 1`; since `p_x <= 1/2`, `p_x(1-p_x) <= (1/2)(1-p_x) <= (1-p_x)` and immediately `D <= sum_x (1-p_x) <= T_0`. Assume henceforth `n' >= 4` and put

```
c := 2/n' <= 1/2,
X_- := { cut anchors x : p_x <= c },    X_+ := { cut anchors x : p_x > c }.
```

**(i) Local part on `X_-`.** For `x in X_-`, `p_x(1-p_x) <= c(1-p_x)`. Hence

```
D_- := sum_{x in X_-} p_x(1-p_x) <= c sum_{x in X_-} (1-p_x).
```

**(ii) Residual weights on `X_+`.** For `x in X_+`, write

```
p_x(1-p_x) = c(1-p_x) + w_x,     w_x := (p_x - c)(1-p_x) > 0.
```

On `p_x in [c, 1/2]`, the function `q |-> (q-c)(1-q)` has derivative `1+c-2q >= c > 0`, hence is increasing and

```
w_x <= r_max := (1/2 - c)(1/2) = (1/2 - c)/2 = (n' - 4)/(4 n').
```

(Exact identity: `r_max - (q-c)(1-q) = (1/2 - q)(1/2 + c - q) >= 0`.)

**(iii) Ray charging and ray-uniqueness.** For each `x in X_+` choose one cut edge `e = e(x) in A_x` and let `mu` be its axis, `sigma` its cut sign (say `+`: the cube contains `p_0(e)` and not `p_1(e)`; the `-` case is symmetric). In this convention the longitudinal anchor coordinate is forced: `x_mu = p_0(e)_mu + 1 - n'`. Shifting the anchor by `s` steps along `+\hat e_\mu` for `s = 1, ..., n'-1` produces `n'-1` distinct anchors `y` (same transverse coordinates as `x`) whose cubes contain both endpoints of `e`, i.e. `y in N_I`. Charge weight

```
w_x / (n'-1)
```

to each of these `n'-1` inside anchors `y`. The total charged weight of `x` is exactly `w_x`.

*Ray-uniqueness lemma (inherited geometry, restated).* Fix an inside anchor `y in N_I` and one of the eight oriented axis rays `(mu, sign)` (four axes times two directions). At most one admissible cut anchor `x in X_+` can charge `y` along this ray.

*Proof.* Suppose two distinct admissible cut anchors `x_s = y - s \hat e_\mu` and `x_t = y - t \hat e_\mu` on the same positive ray, `1 <= s < t <= n'-1`, both charge `y`, choosing cut edges `e_s, e_t` in direction `mu` with matching cut sign `+`. Since `x_t` cuts `e_t` at its lower endpoint, the inside interval of cubes containing `e_t` fully along `mu` is `{x_t + 1, ..., x_t + n'-1}`; its transverse coordinates equal those of `y`. As `1 <= s < t <= n'-1`, the anchor `x_s = x_t + (t-s)` lies strictly between `x_t` and `y`, hence inside this inside interval. Thus the cube at `x_s` contains `e_t` fully inside, contradicting admissibility of the cut anchor `x_s` (no edge fully inside). The negative-sign ray is identical with orientation reversed. ∎

**(iv) Load bound.** At any `y in N_I`, each of the eight oriented rays carries at most one charged anchor, each contributing at most `r_max/(n'-1)`. Therefore

```
load(y) <= 8 r_max/(n'-1) = 8 * ((1/2 - 2/n')/2) / (n'-1)
         = 2(n'-4)/(n'(n'-1)).
```

The exact slack identity gives

```
c - load(y) = 2/n' - 2(n'-4)/(n'(n'-1)) = 6/(n'(n'-1)) > 0,
```

so `load(y) <= c` for every `y in N_I`. Summing over all inside anchors,

```
sum_{x in X_+} w_x <= c N_I.
```

**(v) Assembly.** Combining (i), (ii) and (iv),

```
D = D_- + sum_{x in X_+} p_x(1-p_x)
  <= c sum_{x in X_-} (1-p_x) + c sum_{x in X_+} (1-p_x) + sum_{x in X_+} w_x
  <= c sum_{cut x} (1-p_x) + c N_I
  =  c T_0.
```

Hence `L = D/T_0 <= c = 2/n'`. ∎

**Remarks.** (1) The proof uses only `p_x <= 1/2`, the ray-uniqueness geometry and the dictionary; no Gaussian Wick input. (2) At `n'=4`, `c=1/2`, `X_+` is empty (`p_x <= 1/2`), and the bound reduces to `D <= (1/2) sum(1-p_x) <= (1/2) T_0`, which is tight only at `p_x=1/2` for all cut states and `N_I=0` (not realizable geometrically), so the slack `6/(n'(n'-1)) = 1/2` is not exhausted by actual cut-state geometries. (3) The inherited bound `L <= 2/(n'-1)` follows immediately since `2/n' < 2/(n'-1)`; the new bound removes the factor `n'/(n'-1)`.

## 3. Corollary: `R_w <= 2` and the exact sharp constant `K_W^{prod} = 2`

**Corollary 1 (`PROVED`, product-law testbed).** For every mean-zero coarse `g`,

```
R_w(g) = R_coh(g) L(g) / n'^2 <= n'^3 * (2/n') / n'^2 = 2.
```

In particular `K_W^{prod} <= 2`. Combined with the eight-edge vertex-star lower bound, `K_W^{prod} = 2` exactly.

**Sharpness via the eight-edge vertex star.** Take the eight coarse paths consisting of the four positive-direction paths and the four incoming paths at a chosen vertex, all with eigenvalue `mu_e = 1/2`. Exact cut-state enumeration gives eight pairwise disjoint singleton cut states (one per path, count `n'^3` each), `N_I = n'^3(n'+4)`, `D = 2 n'^3`, `T_0 = n'^3(n'+8)`, hence

```
R_coh = n'^3,   L = 2/(n'+8) <= 2/n',   R_w = 2n'/(n'+8) < 2,
```

with `2 - R_w = 16/(n'+8) -> 0`. Values: `n'=4: 2/3`; `6: 6/7`; `8: 1`; `10: 10/9`; `12: 6/5`; `20: 10/7`; `n'=2000: 500/251 = 1.99203... > 199/100`. For every `K < 2` choosing `n' > 16/(2-K) - 8` gives `R_w(star8) > K`; and `R_w < 2` for every finite `n'`. Therefore

```
sup_{n', S, mu, v} R_w = 2 = K_W^{prod},
```

a supremum not attained at any finite `n'`. ∎

**Corollary 2 (inherited constants reconciled).** The inherited bound `R_w <= 2n'/(n'-1)` (`= 12/5` at `n'=6`, `8/3` at `n'=4`) is superseded by the uniform `R_w <= 2` for every even `n' >= 2`; the inherited `L <= 2/(n'-1)` is superseded by `L <= 2/n'`. The inherited Lemma-L counterexample at `n'=10` (`L=1/9>1/10`) survives because `1/9 < 2/10 = 1/5`; the geometric bound is `2/n'`, not `1/n'`.

## 4. Exact certification and checks

`checks.py` is pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, reads no files. `checks.py -> checks.log`: `SUMMARY PASS=2243 FAIL=0 TOTAL=2243`; sections:

- **S1 proof algebra (exact):** for `n'=4..100`, verifies `load = 8 r_max/(n'-1) <= 2/n'` and the exact identity `2/n' - load = 6/(n'(n'-1))`; verifies the residual maximum factorization `r_max - (q-c)(1-q) = (1/2-q)(1/2+c-q) >= 0` on rational samples in `[c,1/2]`; checks `n'=2` trivial branch and `p_A <= 1/2`.
- **S2 exact cut-state engine (structured supports and rational eigenvalues):** enumerates all cube anchors for positive/negative 2-, 3-, 4-stars, the eight-edge star, collinear pair, and a mixed 5-edge support at `n'=2,4,6,8` with uniform `mu = 1/2, 2/5, 1/3` and mixed rational patterns `(2/5,1/2)`, `(1/3,2/5)`. For every row independently checks `L <= 2/n'`, `L <= 2/(n'-1)`, `R_w <= 2`, `R_coh <= n'^3`, and cross-checks the Gram numerator `N` against an independent three-state `T`-sum (`T_e in {+,-,M}`, probabilities `(mu_e, mu_e, 1-2 mu_e)`) with exact equality. Also reproduces star8 spots (`n'=4: 1/6, 2/3`; `n'=6: 1/7, 6/7`; `n'=8: 1/8, 1`; `n'=10: 1/9, 10/9`) and 2-star non-Gaussian values `1061/3225`, `2481/6725`.
- **S3 sharpness:** verifies the closed star8 laws for `n'=4,6,8,10,12,20,100,2000`, strict `< 2` with exact gap `16/(n'+8)`, monotonicity for `n'=6..38`, and `R_w(n'=2000)=500/251 > 199/100` (refuting every universal constant `K <= 1.99`).
- **S4 inherited bounds:** checks `2/n' < 2/(n'-1)` and `2n'/(n'-1) <= 12/5` for `n' >= 6` with endpoint `8/3` at `n'=4`.
- **S5 corruption controls:** artificial state with `N_I=0`, `p=1/2` at `n'=8` gives `L=1/2 > 1/4` (must be rejected); zeroing `N_I` on the exact star8 `n'=8` states gives `L > 1/4` (rejected); `q=3/5 > 1/2` exceeds the residual maximum (rejected); weakened constant `199/100` is violated by star8 `n'=2000` (rejected); quadrupling one star8 state count breaks both `R_coh <= n'^3` and `R_w <= 2` (rejected). All controls trigger as expected.

`explore.py` is an exploratory exact scan over 381 candidate configurations (positive/negative stars of sizes 2-4, eight-edge star, collinear pairs, and 20 random supports per selected size 4,6,8,10,12,16 across rational eigenvalues) at `n'=2,4,6`; no configuration exceeded `L <= 2/n'` or `R_w <= 2`. This is search evidence only; the proof is Theorems 1 and Corollary 1.

## 5. Scope wall and what changes

| Statement | Scope | Label |
|---|---|---|
| `L(v) <= 2/n'` | symmetric iid two-half pure-point product laws, straight-path no-wrap testbed, `n' >= 2`, tensor eigenfunctions (and mean-zero `g` by weighted-average decomposition) | `PROVED` |
| `R_w(g) <= 2`, `K_W^{prod} = 2` | same product-law testbed (product-Gaussian all-`g`; general product-law eigenbasis class) | `PROVED` exact sharp constant |
| star8 `R_w = 2n'/(n'+8) -> 2` | explicit product-law testbed configuration (`mu_e = 1/2`) | `PROVED` sharp lower bound (supremum, not attained) |
| Actual 4D SU(2) Wilson coherence `R_coh <= C n'^3`, weighted `(W)`, `(SO)/(CM)`, uniform `alpha_D`, M2, mass gap | actual Wilson at `beta_W > 0` | `OPEN` (no actual-Wilson theorem or counterexample claimed) |

**Opening -> result -> ledger change:** earlier working reports product-law weighted-coherence opening (`2 <= K_W <= 12/5`, `L <= 2/(n'-1)`, sharp `K_W^{prod}` OPEN) -> Theorems 1 and Corollary 1 (`L <= 2/n'`, `R_w <= 2`, `K_W^{prod}=2` exactly, 2243 exact checks) -> ledger `C18-L3` sharp weighted-constant target moves from OPEN bracket `[2,12/5]` to `PROVED` exact value `2` on the product-law testbed; actual 4D SU(2) Wilson coherence remains `OPEN`.

**Credits / inherited inputs (read-only):** the product-law coherence theorem `R_coh <= n'^3` and eigenfunction orthogonality (earlier report and its report Gaussian predecessors), the full-Gram weighted formulas and `L <= 2/(n'-1)` charging bound with ray-uniqueness lemma (earlier report), and the general product-law weighted extension with non-Gaussian witnesses (earlier report). The new contribution here is the threshold shift `1/n' -> 2/n'` in the local/residual split, the residual maximum computation for `q in [c,1/2]`, and the resulting exact sharp constant `K_W^{prod}=2`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
