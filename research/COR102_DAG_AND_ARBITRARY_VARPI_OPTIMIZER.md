# Corrected Corollary 102 dependency DAG and exact arbitrary-coarse-rate optimizer for the SDPI Gram chain

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: corrected acyclic 18-node dependency DAG with machine-checked rank, Kahn, sink, open-leaf and open-ancestor certificates; exact witness removing the spurious edge `SHARP_CLOSURE -> NMINUS2_CLOSURE` (`n=21/20`, `K1=11/10`). `PROVED` algebra/analysis: exact optimizer theorem for the literal Corollary 102 rate `min(varpi0, 1/(u0+m))/Gamma_h(m)` at every coarse accuracy `varpi0>0`, finite horizon `h` and infinite horizon, for both leakage powers `p=1,2`, with exact saturation threshold `varpi0_* = 1/(u0+m_root)`, exact boundary/interior closed form, monotonicity, and the degenerate `K1=0` case. `PROVED-CONDITIONAL`: upgraded Corollary 102 consumer chain with exact constants for every `varpi0>0`; open leaves are `(H1)`, `(M1)-(M4)`, and the A' diagonal-limit/regularity/nontriviality package. `NUMERICAL`/certified brackets: benchmark `m_root in (1.400063625,1.400063626)`, `varpi0_* in (0.4166556207,0.4166556209)`, sharpened universal rate bracket `0.06324573184 < Phi < 0.06324573190`; exact finite-horizon `h=1` rate law `R_1(beta)=beta(1-beta)/(2-beta)` on `(0,2-sqrt2]` and `3-2sqrt2` above `2-sqrt2`. `OPEN`: actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, and A' side conditions. |
| Scope | Exact Hilbert-block algebra, exact scalar-frontier optimizer analysis, exact rational/interval certificates, and conditional Corollary 102 propagation. No actual 4D SU(2) Wilson estimate, continuum mass-gap theorem, or existence claim is proved. No toy or finite-model result is promoted to Wilson. |
| Constants | Benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `p=1`, infinite horizon: `m_root in (1.400063625,1.400063626)`, `u_root=1+m_root in (2.400063625,2.400063626)`, `varpi0_* in (0.4166556207,0.4166556209) < 1/2`; universal rate `in (0.06324573184,0.06324573190)`. Boundary-branch rates: `varpi0=1/4` gives `0.052615077912...` in `(0.0525,0.0527)`; `varpi0=2/5` gives `0.063138093494...` in `(0.0630,0.0632)`; `varpi0=0.4166 < varpi0_*` gives `0.06324573067... < Phi`. Finite `h=1`: `m_root=1/sqrt(2)` exactly, `varpi0_*=2-sqrt2 in (0.585786437,0.585786438)`, rate at `varpi0=1/2` is `1/6`, at `1/4` is `3/28`, at `11/20` is `99/580`, and the universal value is `3-2sqrt2 in (0.171572875,0.171572876)`. Finite `h=2`: `m_root in (1.05454,1.05455)`, `varpi0_* in (0.4867245868,0.4867269559) < 1/2`, universal rate in `(0.10008785,0.10008883)`. Inherited: `K_1^{*,ex} in (0.59417,0.59418)`, `K_1^{**} in (2.0834,2.0835)`, ratio in `(3.506,3.507)`, ceiling `8/(625e^2) < 61407/23338112 < log(3425/3416)`, `m_*^{Cor102}` in `(1.0956e-4,1.0957e-4)`, `m_*^{imp}` in `(2.6748e-4,2.6749e-4)` at `ell=2`, ratio `625/256`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=73 FAIL=0`). |
| One-line public summary | Corrected non-circular Corollary 102 dependency DAG and exact closed-form optimizer for every coarse BP accuracy, sharpening the SDPI Gram conditional rate to `0.06324573184..0.06324573190`; actual Wilson inputs remain open. |
| Opening exploited | Prior conditional Corollary 102 chain and 11-node DAG (`the working archive report`), hostile audit with quantifier erratum X1-E1 and sharp-constant class separation (`the working archive report`), finite-level exact product optimizer (`the working archive report`), exact margin envelope and `n^{-2}` critical-margin/optimizer theory (`the working archive report`), clean-room replication (`the working archive report`), consumer contract (`the working archive report`), and the prior sharp block algebra (`earlier report/191/195/376/388`). |
| Result / ledger item moved | Campaign C07 ledger item L4 (full Corollary 102 chain with sharp constants and a non-circular dependency DAG) moves from `PROVED-CONDITIONAL` with an unresolved "re-optimize in `m`" quantifier-repair gap to `PROVED-CONDITIONAL` with: (i) a corrected and larger certified 18-node DAG that drops a non-logical inherited edge and splits the measure leaf `(M)` into `(M1)-(M4)`; (ii) a complete `PROVED` exact optimizer theorem for arbitrary coarse rate at finite and infinite horizon; (iii) a sharpened certified universal-rate bracket; and (iv) exact identification of the remaining open actual-Wilson leaves. No algebraic leaf remains. |

---

## 1. Verdict at a glance

1. **The literal Corollary 102 chain is now closed for every coarse input rate, not only `varpi0 = 1/2` (`PROVED` algebra + `PROVED-CONDITIONAL` consumer).** The hostile audit showed that the earlier step reducing `min(varpi0,1/C_A)` to `min(1/2,1/u)` fails outside `varpi0 >= 1/2` and left "re-optimize in `m`" as a residual task. Theorem 1 below solves that optimization exactly for every `varpi0>0`, at every finite horizon `h` and at infinite horizon, and for both leakage powers `p=1` (leakage `K1/n`) and `p=2` (`K1/n^2`). At `varpi0=1/2` it specializes exactly to the known boundary/interior dichotomy.
2. **The dependency DAG is corrected and certified.** The inherited 11-node DAG contained the non-logical edge `SHARP_CLOSURE -> NMINUS2_CLOSURE`: the `n^{-2}` closure does not use the `n^{-1}` closure, and we give an exact witness (`n=21/20`, `K1=11/10`) where the `n^{-2}` constant is finite (`661`) while the `n^{-1}` closure denominator `n-K1` is negative. The corrected 18-node DAG introduces the margin-envelope unification, the critical-margin branch, the finite-horizon product, the arbitrary-rate optimizer, and splits `(M)` into `(M1)-(M4)`. `checks.log` certifies strict rank increase on every edge, Kahn visits all 18 nodes, `TARGET_4D_SU2` is a sink, every conditional node and every open leaf reaches the target, no conditional node produces an open leaf, the open leaves form an antichain, and every consumer node has an open measure leaf among its ancestors.
3. **The benchmark constant is sharpened.** For `(K0,K1,n0,a)=(0,1,2,0)`, `p=1`, infinite horizon, the certified universal rate is
   `0.06324573184 < Phi_max < 0.06324573190`,
   with `m_root in (1.400063625,1.400063626)` and saturation threshold `varpi0_* in (0.4166556207,0.4166556209) < 1/2`. Thus for the literal Corollary 102 level-uniform single-`Gamma` class, every coarse rate `varpi0 >= varpi0_*` (in particular the Corollary 166 value `1/2`) gives the same optimal rate `Phi_max`; for `varpi0 < varpi0_*` the exact optimum is the boundary branch `m = 1/varpi0 - u0`, `u = 1/varpi0`, with rate `varpi0 / Gamma_h(1/varpi0-u0)`.
4. **Exact finite-horizon law.** At `h=1`, `(K0,K1,n0,a)=(0,1,2,0)`, the exact optimizer is `m_root = 1/sqrt(2)` with threshold `varpi0_* = 2-sqrt2`. For `0<varpi0 <= 2-sqrt2` the exact rate is the rational function `varpi0(1-varpi0)/(2-varpi0)`; for `varpi0 >= 2-sqrt2` it is the constant `3-2sqrt2`. In particular `varpi0=1/2` gives exactly `1/6`, recovering the finite-horizon result; `varpi0=1/4` gives `3/28`; `varpi0=11/20` gives `99/580`.
5. **Sharp-constant classes are not conflated.** `Phi_max = 0.06324573187...` is the sharp constant of the **literal Corollary 102** single-`Gamma`, level-uniform-`C_A` class at `varpi0=1/2` (and, by Theorem 1, for every `varpi0 >= varpi0_*`). The scale-resolved Theorem 101 class has the larger level-dependent value `1/U = 0.1166251783...`; finite `k=1` literal Corollary 102 has `1/6` at `varpi0=1/2`. The arbitrary-`varpi0` theorem optimizes only the literal Corollary 102 formula; it does not claim sharpness for Theorem 101 or for level-dependent `C_{A,j}`.
6. **Actual 4D SU(2) Wilson remains `OPEN`.** The upgraded chain is conditional on `(H1)` coarse `BP`, the all-`f` level-uniform estimates `(M1)-(M4)` on every intermediate tower law, and the A' diagonal-limit/nontriviality/regularity package. No algebraic leaf remains; the precise missing Wilson conjunction is listed in Section 6.

---

## 2. Corrected dependency DAG and non-circularity certificate

### 2.1 Nodes, ranks, and edges

The corrected DAG has 18 nodes: 11 conditional/algebraic nodes and 7 open leaves/target.

| Node | Rank | Meaning | Status |
|---|---:|---|---|
| `BLOCK_LEMMA` | 0 | `delta^2 <= alpha*beta*kappa` and exact Gram frontier | `PROVED` algebra |
| `SCHUR_GRAM` | 0 | `beta <= beta0/(1-kappa)`; exact scalar frontier | `PROVED` algebra |
| `OPEN_M1` | 0 | `(M1)`: `beta0 <= 1+K0/n` | `OPEN` |
| `OPEN_M2` | 0 | `(M2)`: `kappa <= K1/n` or `K1/n^2` | `OPEN` |
| `OPEN_M3` | 0 | `(M3)`: fixed or critical margin `alpha` bound | `OPEN` |
| `OPEN_M4` | 0 | `(M4)`: uniformity on intermediate non-Wilson laws | `OPEN` |
| `OPEN_H1` | 0 | `(H1)`: coarse `BP(n0,varpi0)` (restricted Cor. 166 window gives `varpi0=1/2`) | `OPEN` for all tori |
| `OPEN_A_PRIME` | 0 | Def. 44 diagonal limit, nontriviality, uniform `Z`/AC regularity | `OPEN` |
| `MARGIN_ENVELOPE` | 1 | exact `C_B^env(n,delta)` unifying fixed/critical margins | `PROVED` algebra |
| `SHARP_CLOSURE` | 2 | `C_B*(n)` for `kappa <= K1/n`, fixed margin | `PROVED` algebra |
| `NMINUS2_CLOSURE` | 2 | `C_B**(n)` for `kappa <= K1/n^2`, fixed margin | `PROVED` algebra |
| `CRITICAL_CLOSURE` | 2 | `C_B^crit(n)` for `kappa <= K1/n^2`, `delta=c/n` | `PROVED` algebra |
| `EXACT_PRODUCT_INF` | 3 | infinite-horizon `Gamma_inf`, root `q=1`, thresholds | `PROVED` algebra |
| `EXACT_PRODUCT_FINITE` | 3 | finite-horizon `Gamma_k`, root `q_k=1`, thresholds `K_1^{(k)}` | `PROVED` algebra |
| `ARBITRARY_VARPI_OPT` | 4 | exact optimizer for every `varpi0>0` (Theorem 1 here) | `PROVED` algebra |
| `COR102_BOOTSTRAP_REPAIRED` | 5 | v7 Cor. 102 with exact rate `min(varpi0,1/C_A)/Gamma` | `PROVED-CONDITIONAL` |
| `TOWER_GAP` | 6 | literal `m_*^{Cor102}` and repaired A'/B2 `m_*^{imp}` | `PROVED-CONDITIONAL` |
| `TARGET_4D_SU2` | 7 | actual 4D SU(2) Wilson mass gap / continuum | `OPEN` |

Edges (producer -> consumers):

- `BLOCK_LEMMA, SCHUR_GRAM -> MARGIN_ENVELOPE`;
- `MARGIN_ENVELOPE -> SHARP_CLOSURE, NMINUS2_CLOSURE, CRITICAL_CLOSURE`;
- `SHARP_CLOSURE -> EXACT_PRODUCT_INF, EXACT_PRODUCT_FINITE`;
- `NMINUS2_CLOSURE -> EXACT_PRODUCT_INF`;
- `CRITICAL_CLOSURE -> COR102_BOOTSTRAP_REPAIRED`;
- `EXACT_PRODUCT_INF, EXACT_PRODUCT_FINITE -> ARBITRARY_VARPI_OPT, COR102_BOOTSTRAP_REPAIRED`;
- `ARBITRARY_VARPI_OPT -> COR102_BOOTSTRAP_REPAIRED`;
- `COR102_BOOTSTRAP_REPAIRED -> TOWER_GAP -> TARGET_4D_SU2`;
- `OPEN_M1, OPEN_M2, OPEN_M3 -> SHARP_CLOSURE, NMINUS2_CLOSURE, CRITICAL_CLOSURE, TARGET_4D_SU2`;
- `OPEN_H1, OPEN_M4 -> COR102_BOOTSTRAP_REPAIRED, TARGET_4D_SU2`;
- `OPEN_A_PRIME -> TOWER_GAP, TARGET_4D_SU2`.

### 2.2 Certified graph properties (`checks.py` S0)

`checks.log` lines 1-13 certify:

1. node set = rank set = edge set (18 nodes);
2. every edge strictly increases rank (rank certificate);
3. Kahn's algorithm visits all 18 nodes (acyclic);
4. `TARGET_4D_SU2` reaches only itself (sink; no consumer output feeds a producer);
5. every conditional node reaches `TARGET_4D_SU2`;
6. every open leaf reaches `TARGET_4D_SU2`;
7. no conditional node produces an open leaf;
8. open leaves form an antichain;
9. every consumer node downstream of a closure has at least one open leaf among its ancestors (stronger than the single-node open-production check: no downstream node is algebra-only);
10. pure algebra sources `BLOCK_LEMMA, SCHUR_GRAM, MARGIN_ENVELOPE` have no open ancestor.

### 2.3 Correction: the inherited `SHARP_CLOSURE -> NMINUS2_CLOSURE` edge

The earlier 11-node DAG listed `SHARP_CLOSURE` as a producer of `NMINUS2_CLOSURE`. This is not a logical dependency: the `n^{-2}` closure follows from `BLOCK_LEMMA + SCHUR_GRAM` with `kappa <= K1/n^2` directly, and it is defined in regimes where the `n^{-1}` closure `C_B*(n)` is not even defined. Exact rational witness (`checks.log` lines 11-13):

`n=21/20`, `K1=11/10`: `n^2 = 441/400 > 11/10 = K1`, but `n-K1 = -1/20 < 0`, so `C_B*(n)` has a negative denominator, while `n^2-K1 = 1/400` and with `r=3/2`
`C_B**(n) = 1 + (3/2)(11/10)/(1/400) = 661`.

In the corrected DAG both closures are siblings fed by `MARGIN_ENVELOPE` (whose Theorem 1 of earlier report has the fixed-margin closure as the specialization `delta=m` and the critical closure as `delta=c/n`). The removal does not change any constant; it removes an inaccurate dependency claim and makes the DAG match the proofs.

---

## 3. Exact optimizer for arbitrary coarse rate `varpi0` (`PROVED` algebra/analysis)

### 3.1 Setup and theorem

Fix `p in {1,2}`, horizon `h in {1,2,...,infinity}`, `K0>=0`, `K1>0`, `n0>0` with `n_j^p > K1` for `j<h` (`n_j=2^j n0`), `a>=0`, `u0=1+a>=1`, `m>0`, `u=u0+m`, `r=u/m`. Define

```
C_{B,j}^{(p)}(m) = (1 + K0/n_j) (1 + r K1/(n_j^p - K1)),
Gamma_h^{(p)}(m) = prod_{j=0}^{h-1} C_{B,j}^{(p)}(m),
q_h^{(p)}(m) = ((u0+m)/m) * sum_{j=0}^{h-1} (u0 K1)/(m n_j^p + u0 K1).
```

For finite `h` the sum/produces have `h` factors; for `h=infinity` the series converges absolutely since each term is `O(n_j^{-p})`, and the product converges since its factors are `1+O(n_j^{-p})`.

**Theorem 1 (`PROVED`).** For every `K0>=0`, `K1>0`, `n0>0` as above and every `u0>=1`:

1. `q_h^{(p)}` is continuous and strictly decreasing on `(0,infinity)`, with `q_h^{(p)}(0+)=+infinity` and `q_h^{(p)}(infinity)=0`; it has a unique root `m_root = m_{h,p}^{root}>0`.
2. Put `u_root = u0 + m_root` and `varpi0_* = 1/u_root`. For every coarse rate `varpi0 = beta > 0`, the exact maximum of the literal Corollary 102 objective is

```
R_{h,p}(beta) := max_{m>0} min(beta, 1/(u0+m)) / Gamma_h^{(p)}(m)
= beta / Gamma_h^{(p)}(1/beta - u0)        if 0 < beta <= varpi0_*,
= 1 / (u_root * Gamma_h^{(p)}(m_root))      if beta >= varpi0_*.
```

The maximizer is `m* = 1/beta - u0` (boundary `u*=1/beta`) for `beta < varpi0_*`, and `m* = m_root` (`u*=u_root`) for `beta > varpi0_*`; at `beta = varpi0_*` both coincide. The value `R_{h,p}` is continuous and nondecreasing in `beta`, strictly increasing on `(0,varpi0_*)` with `d/dbeta log R = (1-q_h^{(p)}(m*))/beta > 0`, and constant on `[varpi0_*,infinity)`.

3. If `K1=0`, then `Gamma_h^{(p)}(m)=P_h(K0/n0):=prod_{j=0}^{h-1}(1+K0/n_j)` is independent of `m`, and
```
sup_{m>0} min(beta,1/(u0+m))/Gamma_h = min(beta, 1/u0) / P_h(K0/n0),
```
attained for `beta<1/u0` on any `0<m<=1/beta-u0`, and a non-attained supremum `1/(u0 P_h)` for `beta>=1/u0`.

### 3.2 Proof

For each factor (when `K1>0`), write

```
1 + r K1/(n_j^p - K1) = (m n_j^p + u0 K1) / (m (n_j^p - K1)).
```

Its logarithmic derivative in `m` is

```
d/dm log C_{B,j}^{(p)} = n_j^p/(m n_j^p + u0 K1) - 1/m
                       = - u0 K1 / [m (m n_j^p + u0 K1)] < 0.
```

Hence `Gamma_h^{(p)}` is strictly decreasing in `m`, and with
`D(m) := (u0 K1/m) sum_j 1/(m n_j^p + u0 K1) > 0` we have
`d/dm log Gamma_h^{(p)} = -D(m)` and `q_h^{(p)}(m) = (u0+m) D(m)`.

Each summand of `q_h^{(p)}` is the product of the positive strictly decreasing functions `(u0+m)/m` and `u0 K1/(m n_j^p + u0 K1)`, so `q_h^{(p)}` is strictly decreasing; the limits follow from `m->0+` (sum tends to `h`, finite, or `infinity` for infinite horizon with `h>=1`; in both cases `(u0+m)/m -> infinity` dominates) and `m->infinity` (terms `O(m^{-1})` times prefactor `O(1)`). This proves (1).

For the objective `Phi(m) = min(beta, 1/(u0+m))/Gamma_h(m)`:

- On the region `0 < m <= m_c := 1/beta - u0` (only nonempty when `beta < 1/u0`), the numerator is the constant `beta`, and `Gamma_h` strictly decreases, so `Phi = beta/Gamma_h` is strictly increasing.
- On the region `m > m_c` (or all `m>0` if `m_c <= 0`), the numerator is `1/(u0+m)` and
```
d/dm log Phi = -1/(u0+m) + D(m) = (q_h^{(p)}(m)-1)/(u0+m).
```
Since `q_h^{(p)}` is strictly decreasing, `Phi` increases up to `m_root` and decreases after `m_root`.

Thus:
- if `m_c <= 0`, `Phi` on all `(0,infinity)` is maximized uniquely at `m_root`;
- if `m_c > 0` and `m_c <= m_root`, then at `m_c` we have `q_h(m_c) >= q_h(m_root)=1`, so `Phi` is still increasing on `(0,m_root)` and maximized at `m_root`;
- if `m_c > m_root`, then `q_h(m_c) < 1`, so `Phi` decreases on `(m_c,infinity)` and, being strictly increasing on `(0,m_c]`, is maximized at `m_c`.

The condition `m_c <= m_root` is equivalent to `1/beta - u0 <= m_root`, i.e. `1/beta <= u_root`, i.e. `beta >= 1/u_root = varpi0_*`. This gives the closed form and maximizer classification. At `m*=m_c` the numerator equals `beta=1/u*`; at `m_root` it equals `1/u_root`. Continuity at `beta=varpi0_*` is immediate.

For monotonicity on `(0,varpi0_*)`: along the boundary branch `m=1/beta-u0`, `dm/dbeta = -1/beta^2`, so
```
d/dbeta log R = 1/beta - (d/dm log Gamma)(dm/dbeta)
              = 1/beta - (-D)(-1/beta^2)
              = 1/beta - D/beta^2.
```
Since `D(m)=q_h(m)/(u0+m)` and `u0+m = 1/beta` on this branch, `D/beta^2 = q_h(m)/((1/beta) beta^2) = q_h(m)/beta`, giving `d/dbeta log R = (1-q_h(m))/beta > 0` because `m > m_root` implies `q_h(m)<1`. Hence `R` increases strictly to `R(varpi0_*)` and is constant above. This proves (2). The `K1=0` statement (3) is immediate by maximizing `min(beta,1/(u0+m))` over `m>0`, whose supremum is `min(beta,1/u0)`. `square`

### 3.3 Specialization to `varpi0=1/2` and consistency with prior results

At `beta=1/2`, `m_c = 2-u0 = 1-a`. The criterion `m_c >= m_root` is `u_root <= 2`, which is exactly the boundary-branch criterion `q_h(1-a) <= 1` of the finite-level optimizer theorem, and for `h=infinity` the exact-product optimizer theorem. Thus:

- if `u_root <= 2` (boundary regime at `beta=1/2`), `R = (1/2)/Gamma_h(1-a)`;
- if `u_root > 2` (interior regime), `R = 1/(u_root Gamma_h(m_root))`, which equals `Phi_max = min(1/2,1/u_root)/Gamma_h(m_root)` because `u_root>2` makes the minimum `1/u_root`.

The threshold is therefore not an extra hypothesis: `beta=1/2` lies above `varpi0_*` precisely in the interior regime and below it in the boundary regime. In particular at the infinite-horizon benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `varpi0_* in (0.4166556207,0.4166556209) < 1/2`, so the `varpi0=1/2` optimum is the interior root and `R_{inf,1}(1/2)=Phi_max`; at the finite `h=1` benchmark, `varpi0_* = 2-sqrt2 ≈ 0.58578644 > 1/2`, so the `varpi0=1/2` optimum is the boundary `m=1` and `R_{1,1}(1/2)=1/6`. Both are exactly the prior values.

### 3.4 Exact finite-horizon `h=1` closed form

At `(K0,K1,n0,a)=(0,1,2,0)` and `h=1`, `Gamma_1(m)=1+r=(1+2m)/m` and
`q_1(m)=((1+m)/m)/(2m+1)`. Solving `q_1(m)=1` gives `2m^2=1`, so `m_root=1/sqrt(2)`, `u_root=1+1/sqrt(2)`, and `varpi0_*=(1+1/sqrt(2))^{-1}=2-sqrt(2)`. For `0<beta<=2-sqrt(2)`, `m=1/beta-1` and
`Gamma_1(m) = (1+2(1/beta-1))/(1/beta-1) = (2/beta-1)/((1-beta)/beta) = (2-beta)/(1-beta)`,
so `R_1(beta) = beta(1-beta)/(2-beta)`. At `beta=2-sqrt(2)` this equals `3-2sqrt(2)`; for `beta>=2-sqrt(2)` the rate is the constant `3-2sqrt(2)=1/(3+2sqrt(2))`. The derivative of `beta(1-beta)/(2-beta)` has numerator `beta^2-4beta+2`, whose smaller root is `2-sqrt(2)`, matching the threshold exactly. Exact rational checks: `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`; for `beta=3/5>2-sqrt(2)`, the boundary candidate `m=2/3` has `q_1(2/3)=15/14>1`, confirming that the optimizer has moved to `m_root`.

---

## 4. Certified benchmark constants (`checks.py` S2-S3)

All brackets are exact rational interval enclosures; decimals are displays only (`NUMERICAL`).

| Quantity | Certified bracket / exact value | Check |
|---|---|---|
| `m_root` (`p=1`, `h=inf`, benchmark) | `(1.400063625, 1.400063626)` via `q(a)>1>q(b)` | S2 |
| `u_root = 1+m_root` | `(2.400063625, 2.400063626)` | S2 |
| `varpi0_* = 1/u_root` | `(0.4166556207, 0.4166556209)` and `<1/2` | S2 |
| `Phi_max = R_{inf,1}(1/2)` | `0.06324573184 < Phi < 0.06324573190` | S2 |
| `R_{inf,1}(1/4)` | `(0.0525, 0.0527)`; value `0.05261507791205...` | S2 |
| `R_{inf,1}(2/5)` | `(0.0630, 0.0632)`; value `0.06313809349446...` | S2 |
| `R_{inf,1}(0.4166)` | below universal rate; `0.06324573067115...`; `q(m)<1` | S2 |
| `beta=0.41666 > varpi0_*` | boundary candidate has `q>1`; optimizer stays `m_root` | S2 |
| `m_root` (`h=1`) | `1/sqrt(2)` in `(0.707106781, 0.707106782)`; `q_1(a)>1>q_1(b)` | S2 |
| `varpi0_*` (`h=1`) | `2-sqrt(2)` in `(0.585786437, 0.585786438)` | S2 |
| `R_{1,1}(beta>=varpi0_*)` | `3-2sqrt(2)` in `(0.171572875, 0.171572876)` | S2 |
| `R_{1,1}(1/2)`, `R_{1,1}(1/4)`, `R_{1,1}(11/20)` | `1/6`, `3/28`, `99/580` exactly | S2 |
| `m_root` (`h=2`) | `(1.05454, 1.05455)` via exact `q_2` signs | S2 |
| `varpi0_*` (`h=2`) | `(0.4867245868, 0.4867269559)` and `<1/2` | S2 |
| `R_{2,1}(beta>=varpi0_*)` | `(0.10008785, 0.10008883)` | S2 |
| `K1=0`, `K0=1,n0=2,h=1` | `beta=1/4 -> 1/6`; `beta=3/4 -> 1/2`; `beta=1` sup `2/3` not attained | S2 |
| Inherited `K_1^{*,ex}`, `K_1^{**}`, ratio | `(0.59417,0.59418)`, `(2.0834,2.0835)`, `(3.506,3.507)` | S3 |
| Inherited scalar extremizer / strict gaps | `77/60`, `beta=2<8/3`, `beta(2)=6/5<60/49`, gap `6/245` | S3 |
| Cor. 102 gaps at `ell=2` | `m_*^{Cor102} in (1.0956e-4,1.0957e-4)`, `m_*^{imp} in (2.6748e-4,2.6749e-4)`, ratio `625/256` | S4 |
| Ceiling | `8/(625e^2) < 61407/23338112 < log(3425/3416)` | S4 |

The sharpened rate bracket follows from exact product bracketing at the two rational root endpoints: `q(1.400063625)>1>q(1.400063626)` with exact partial sums plus geometric tails at `L=60` and exact product brackets with tail at `L=45`; the interior-rate enclosure uses `u* in (1+a,1+b)` and `Gamma(b) <= Gamma(m*) <= Gamma(a)`. Width is about `5.3e-11`, compared with the prior certified width `2e-9`.

---

## 5. Sharp-constant classes and the upgraded Corollary 102 consumer

The corrected chain separates three propagation formulas that share the same split data:

| Class | Exact constant at benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `ell=2` | Status |
|---|---|---|
| Literal Cor. 102 single-`Gamma`, level-uniform `C_A`, infinite horizon, coarse rate `beta` | `R_{inf,1}(beta)`; for `beta=1/2` (and any `beta>=varpi0_*`), `0.06324573184 < Phi_max < 0.06324573190` | `PROVED` algebra + certified bracket (this report) |
| Literal Cor. 102 finite horizon `h=1` | `R_{1,1}(beta)`; `beta=1/2` gives `1/6` exactly; universal `3-2sqrt(2)` above `2-sqrt2` | `PROVED` exact (this report) |
| Scale-resolved Theorem 101 with level-dependent `C_{A,j}` | `1/U = 0.1166251783...` | `PROVED` recurrence (prior audit); not re-optimized here |

**Upgraded consumer theorem (`PROVED-CONDITIONAL`).** Assume on a dyadic tower `n_j=2^j n0` up to horizon `k` (or all `j>=0`):

- `(H1)` at the coarsest law with some `beta>0`: `BP(n0,beta)`;
- `(M1)-(M3)` uniformly at every split level and on every intermediate non-Wilson law: `alpha_j <= u0-m`, `beta0_j <= 1+K0/n`, `kappa_j <= K1/n^p` with `u0=1+a`, `m>0`, and `n_j^p>K1`;
- `(M4)` the same constants `(K0,K1,a,m)` on all intermediate laws;
- for the continuum gap: the separate A' diagonal-limit existence, nontriviality `H != C Omega`, and uniform `Z`/AC regularity package.

Then for every finite horizon `k` and every `beta>0`, Cor. 102 with `C_A=u0+m*` and `C_{B,j}=C_{B,j}^{(p)}(m*)`, where `m*` is the optimizer of Theorem 1 for `(k,h=k,beta)`, yields

```
BP(n_k, R_{k,p}(beta)),   R_{k,p}(beta) = max_m min(beta,1/(u0+m))/Gamma_k^{(p)}(m),
```

with the explicit closed form of Theorem 1. If the infinite-horizon optimizer `m_{inf,p}^{root}` is used, every suffix product is bounded by `Gamma_inf^{(p)}(m*)`, so a single rate `R_{inf,p}(beta)` holds uniformly for all `k`. The conditional gap constants are

```
m_*^{Cor102} = 16 varpi / (625 e^2 ell),   m_*^{imp} = varpi / (16 e^2 ell) = (625/256) m_*^{Cor102},
```

with `varpi = R_{k,p}(beta)` (literal Cor. 102 gives the first constant; the repaired Theorem A'/B2 gives the second). At the benchmark, `beta=1/2`, `ell=2`, these are certified in the brackets of Section 4.

This theorem strictly generalizes the prior `varpi0=1/2` consumer and closes the X1-E1 quantifier repair quantitatively: there is no longer a residual "re-optimize in `m`" gap.

---

## 6. Exact minimal missing lemma: open actual-Wilson leaves

No algebraic or conditional-consumer leaf remains open. The remaining open inputs are the following analytic measure statements; they are not implied by any algebra in this report and none is proved here.

| Open leaf | Required statement (uniform in level `j`, torus `L`, tuning) | Status |
|---|---|---|
| `OPEN_M1` | For all coarse gauge-invariant `g`, all intermediate laws: `beta0_j <= 1+K0/n_{j-1}` with `K0` independent of level/torus/tuning | `OPEN` |
| `OPEN_M2` | For all vertical `h`, `g`: `kappa_j <= K1/n_{j-1}` (or stronger `K1/n_{j-1}^2`) | `OPEN` |
| `OPEN_M3` | Fixed margin `alpha_j <= u0` or critical margin `alpha_j <= u-c/n_{j-1}` with exact constants; `C_A^0=1` and vanishing-margin routes are obstructed as recorded | `OPEN` |
| `OPEN_M4` | Uniformity of `(M1)-(M3)` on every intermediate non-Wilson law along tuning | `OPEN` |
| `OPEN_H1` | Coarse `BP(n0,varpi0)` on all tori; restricted Cor. 166 supplies only the stated diagonal window with `varpi0=1/2` | `OPEN` for all tori |
| `OPEN_A_PRIME` | Def. 44 diagonal limit existence, nontriviality, uniform `Z`/AC regularity | `OPEN` |

**Minimality statement.** The conditional chain's assumption set is the conjunction
`[(H1) at beta] AND (M1) AND (M2) AND (M3) AND (M4) AND (A')`.
It is minimal in the scalar-frontier class: by the sharpness parts of the margin-envelope and exact-product theorems, failure of `(M1)` (larger `beta0`), `(M2)` (larger `kappa`, especially `kappa -> 1`), or `(M3)` (vanishing `u-alpha` margin) is realized by scalar `2x2` blocks with strictly larger `C_B` (or divergence), and `(M4)` is an independent quantification over intermediate laws; omitting any one breaks the uniform product bound. No single algebraic lemma can replace these measure estimates; the exact missing lemma is the conjunction above, with the scalar counterexamples isolating each analytic component.

---

## 7. Reproducibility and files

`checks.py` is pure Python 3 standard library (`fractions`, `math`), deterministic, reads no files, writes only stdout. It uses exact `Fraction` arithmetic for every comparison; infinite sums/products are bracketed by exact partial sums plus geometric tail bounds. Run:

```sh
python3 checks.py > checks.log 2>&1
```

`checks.log` records `SUMMARY PASS=73 FAIL=0` (after the final check added for the tightened rate bracket). Sections:

- **S0** corrected 18-node DAG rank/Kahn/sink/reachability/open-leaf/open-ancestor certificates and the exact spurious-edge witness (`n=21/20`, `K1=11/10`, `C_B**=661`);
- **S1/S2/S3** exact optimizer theorem checks at `h=infinity`, `h=1`, `h=2`, and `K1=0`, including derivative identities, threshold brackets and exact `h=1` rational closed forms;
- **S3** inherited scalar extremizer, strict general-block examples, threshold brackets and ratio;
- **S4** Cor. 102 gap and ceiling brackets, and the boundary-rate check.

Exploratory `debug.py` was used only to locate the displayed decimal brackets; it is removed and no certified claim depends on it.

---

## 8. Credit, labels, and scope

Internal mathematical inputs credited through the campaign ledger and prior reports: sharp block algebra and extremizer, exact Gram frontier, sharp closure `C_B*`, `n^{-2}` closure `C_B**`, exact-product optimizer and thresholds, general-block strict examples, margin envelope and critical-margin phase transition, finite-level optimizer and `(K0,K1)` frontier, hostile audit and Theorem 101 recurrence, consumer contract. External context/credit as recorded in prior reports: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law only); Yi Yu Zenodo 25530047 cite-only. No external files or unlicensed material were copied; all proofs and checks here are original pure-stdlib work.

Labels: `PROVED` for exact algebra, exact optimizer analysis, and exact rational/interval certificates; `PROVED-CONDITIONAL` for the upgraded Cor. 102 consumer chain on named open inputs; `NUMERICAL` for decimal displays of certified brackets; `COUNTEREXAMPLE`/`ERRATUM` for the removed spurious DAG edge and existing scalar obstructions; `OPEN` for all actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, mass gap, and continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
