# earlier report - Repairing the full-space `lambda_min_perp` floor: K_g-restored weak-coupling and small-coupling bounds

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | C08-L4 - Gauge compression physical kernels, full vs invariant H2, and universal `lambda_min_perp` bounds. |
| **Exact claims / labels** | Theorem 1 (`PROVED`, actual 4D SU(2) Wilson, straight-path `b=2` block map): every single-link mean-zero class function lies in `K_g = A'^perp cap ker U^*`; hence `C_A^{min,full}(beta) >= 1/lambda_min(L_{KK})` and `C_A^{min,full} >= 1/rho_e(beta)`. Corollary 1 (`PROVED`, restores weak-coupling floors): `limsup_{beta->inf} lambda_min(L_{KK}) <= ((n'-1)/n')^3`, so the four-block full-space floor satisfies `liminf_{beta->inf} C_A^{min,full}(n',beta) >= (n'/(n'-1))^3 > 1` for `n'>=2` (`>= 8` at `n'=2`) and diverges for `n'=1`. Theorem 2 (`PROVED`, given the inherited earlier report second-order expansion): `lambda_min(L_{KK}(beta)) = 1 - 3 beta_W^2/(8n') + O(beta_W^4)`, so `C_A^{min,full}(beta) >= 1 + 3 beta_W^2/(8n') + O(beta_W^4)` for every legal `b=2` torus. The elementary unoptimized single-link floor is `1 + 3 beta_W^2/(16n') + O(beta_W^4)` (earlier report). |
| **Errata** | `ERRATUM` to earlier report Theorem 2 / earlier report Theorem 2 proofs: their `C_A^{min,full} >= 1/lambda_min^perp` step uses the refuted two-block identity. The true thresholds satisfy `1/lambda_min(S) <= 1/lambda_min(L_{KK}) <= 1/lambda_min^perp` with `S = L_{KK} - L_{KW} L_{WW}^{-1} L_{WK}`; `1/lambda_min^perp` is an upper, not a lower, estimate of the exact pure-fibre floor. The numeric floor constants `3/(8n')` (small coupling) and `(n'/(n'-1))^3` (weak coupling) are nevertheless true lower bounds and are restored here by a `K_g` trial. Also notes stale `3/(4n'^4)` single-link coefficient in earlier report/earlier report, superseded by earlier report's `3/(16n')`. |
| **Scope** | Actual 4D SU(2) Wilson Gibbs measure on a finite even periodic torus, straight-path `b=2` block map, cube side `n'=2n>=2`, `beta_W>0`; small-coupling fixed-torus asymptotics and weak-coupling fixed-torus limits only. No uniformity in torus/cube size, no continuum, no mass gap, no Clay claim. `lambda_min(L_{KK})` is the compression of `L'` to the gauge-variant `K_g` block; `C_A` floors are for the full-space extension, not the physical gauge-invariant H2 problem on `A'`. |
| **Constants** | `c2 = 3/(8n')` (`3/32, 1/16, 3/64, 1/32, 3/128` for the legal rows `n'=4,6,8,12,16`); elementary trial `3/(16n')`; pair-star `(1 + 1/(2n'-1))/(64 n'^2)`; bad-cube fraction `((n'-1)/n')^3`; weak-coupling floors `(n'/(n'-1))^3` = `8, 27/8, 64/27, ...` for `n'=2,3,4,...`. |
| **Files** | `REPORT.md`, `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer), `checks.log`. |
| **One-line public summary:** | The exact full-space `C_A` floor is governed by the `K_g` block, not by the full `A'^perp` bottom eigenvalue; single-link functions lie in `K_g`, which restores the weak-coupling floor `>= (n'/(n'-1))^3` (8 at `n'=2`) and the small-coupling floor `1 + 3 beta^2/(8n') + O(beta^4)` without the refuted two-block formula. |
| **Opening exploited** | earlier report exact small-coupling `lambda_min^perp` expansion (`1 - 3 beta_W^2/(8n') + O(beta_W^4)`); earlier report weak-coupling single-link bound (`limsup <= ((n'-1)/n')^3`); earlier report/152/earlier report four-block `A'^perp = W (+) K_g` repair and `K_g` single-link lemma; earlier report E-report-C08-2 withdrawal of the two-block floor corollaries. |
| **Ledger status change** | C08-L4 moves from "four-block repair with weak-coupling floor corollaries withdrawn and `lambda_min` uniformity OPEN" to: `PROVED` `K_g`-block floor with restored quantitative weak-coupling limit `>= (n'/(n'-1))^3` and restored small-coupling coefficient `3/(8n')` for `lambda_min(L_{KK})` and `C_A^{min,full}`; invalid `1/lambda_min^perp` floor step isolated as `ERRATUM`; uniform-in-`beta` positive lower bound on `lambda_min(L_{KK})` along tori/towers and actual-Wilson all-`beta` H2 remain `OPEN`. |

---

## 1. Setting, four-block inputs, and the exact floor

Let `mu_beta` be the actual 4D SU(2) Wilson measure on the even periodic torus `Lambda_M^4` with `d mu_beta(U) ∝ exp((beta_W/2) sum_p chi_{1/2}(U_p)) dU` (Haar prior; `chi_{1/2} = tr`), `b=2` straight-path block map `c_{y,mu}(U)=U_{2y,mu}U_{2y+e_mu,mu}`, `U F=F o c`, `Q=U U^*`, `P=I-Q`, `T_c=U L_c U^*`, `P'_x f=E[f | links outside V_x]`, `L'=n'^{-4} sum_x (I-P'_x)`. Recall the four-block decomposition (`PROVED`, earlier report/earlier report/earlier report):

```
L^2(mu') = U A'^c (+) H_perp (+) W (+) K_g,
A' = U A'^c (+) H_perp,   A'^perp = W (+) K_g,
W := U((A'^c)^perp),   K_g := A'^perp cap ker U^* = A'^perp cap ker Q.
```

On `W`: `Q=I`, `P=0`, `T_c = U L_c U^* != 0` in general. On `K_g`: `Q=0`, `P=I`, `T_c=0`. `L'` preserves `A' (+) A'^perp` but does not preserve `W` or `K_g` separately in general; write on `W (+) K_g`

```
L' = [[A_WW, B], [B^T, C]],   C := L_{KK} = compression of L' to K_g.
```

The full-space H2 inequality on mean-zero `L^2(mu')` is `L' >= C_A^{-1} P + C_B^{-1} T_c`. On `W (+) K_g` it is the exact four-block condition (earlier report, earlier report)

```
[[A_WW - C_B^{-1} T_W, B], [B^T, C - C_A^{-1} I]] >= 0.                (1.1)
```

Testing (1.1) on vectors `(0,k)`, `k in K_g`, immediately gives the **exact necessary `K_g` floor**

```
C_A >= 1 / lambda_min(C) =: 1 / lambda_min(L_{KK}),    lambda_min(L_{KK}) := inf_{0 != k in K_g} <k,L'k>/||k||^2.   (1.2)
```

Solving (1.1) (Schur complement in the `W` block, `C_A -> lambda` or `C_B -> infinity`) gives the sharper exact threshold (earlier report)

```
C_A >= 1 / lambda_min(S),    S := C - B^T A_WW^{-1} B,                (1.3)
```

in the sense of infimum over feasible `(C_A,C_B)`. Since `S <= C` in Loewner order and the bottom eigenvalue of the full `A'^perp` operator satisfies `lambda_min^perp <= lambda_min(S)` (earlier report Proposition), we have the ordering

```
lambda_min^perp  <=  lambda_min(S)  <=  lambda_min(L_{KK}).             (1.4)
```

Equivalently `1/lambda_min(S) <= 1/lambda_min(L_{KK}) <= 1/lambda_min^perp`. Thus:

* the true floor is `1/lambda_min(S)`;
* `1/lambda_min(L_{KK})` is a valid, elementary lower bound on the true floor (equality when `B=0` or on the decoupled sector);
* `1/lambda_min^perp` is an **upper** estimate of the pure-fibre floor, not a lower bound; earlier report's displayed `C_A^{min,full} >= 1/lambda_min^perp` is false whenever the inequality in (1.4) is strict, and its proof (which invokes `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)`) uses the refuted two-block identity E-report-C08-2.

All three reductions (1.1)-(1.3) are `PROVED` finite algebra; the only new content below is identifying actual-Wilson trial vectors inside `K_g` and computing/limiting `lambda_min(L_{KK})` on them.

---

## 2. Theorem 1 - actual-Wilson single-link vectors lie in `K_g`

**Theorem 1 (`PROVED`, actual 4D SU(2) Wilson, straight-path `b=2` block map, every finite even torus, every `beta_W>0`).** Let `e` be any fine link and let `f_e(U) = psi(U_e)` be any mean-zero class function of `U_e` (e.g. `f_e = Re Tr U_e`, `a_0(U_e) = (1/2) Re Tr U_e`, or `chi_{1/2}(U_e) - E chi_{1/2}`). Then

```
f_e in A'^perp  cap  ker U^*  =  K_g.
```

Equivalently `E_{mu_beta}[f_e | c] = 0` and `f_e` is orthogonal to all gauge-invariant functions.

**Proof.** Let `E_even := {2y : y in (Z/(M/2)Z)^4}` be the all-even fine vertices and `V_ke := {v not in E_even}` the complementary set ("non-even" vertices). Every fine link `e=(v,mu)` has at least one endpoint in `V_ke`: if both `v` and `v+e_mu` were all-even their coordinate vectors would both be even, impossible since they differ by `e_mu`.

The straight-path `b=2` coarse links are `c_{y,mu}(U) = U_{2y,mu} U_{2y+e_mu,mu}` with both endpoints `2y, 2y+2e_mu in E_even` and internal midpoint `w=2y+e_mu in V_ke`. Consider gauge transformations `g` supported on `V_ke` (i.e. `g_x = I` for every `x in E_even`; these form the kernel of `rho(g)_y = g_{2y}`). They fix `c`:

* at an internal midpoint `w=2y+e_mu` the transformation acts as `U_{2y,mu} -> U_{2y,mu} g_w^{-1}` and `U_{w,mu} -> g_w U_{w,mu}`, so the product `c_{y,mu}` is unchanged;
* every other non-all-even vertex is incident to no skeleton link (see the combinatorial Lemma 2.1 below), hence acts trivially on all fine links entering `c`;
* therefore `c(g.U)=c(U)` for every `g` supported on `V_ke`.

Because `mu_beta` is gauge invariant, for any bounded `c`-measurable `F` and any `g` supported on `V_ke` we have `E[F(c) f_e] = E[F(c) f_e(g.U)]`. Averaging over the gauge transformation at the non-even endpoint of `e` (the endpoint in `V_ke`) gives, for fixed `U`,

```
int dg psi(g U_e) = 0,   or   int dg psi(U_e g^{-1}) = 0,
```

by the Haar identity `int_{SU(2)} g dg = 0` (or the class-function mean-zero assumption). Hence `E[F(c) f_e]=0` for all `F`, i.e. `U^* f_e = E[f_e | c] = 0`.

For `A'^perp`: averaging over the gauge group at all fine vertices, first average at one non-even endpoint of `e`; `psi(U_e)` transforms linearly through the fundamental representation (or by a nontrivial class function with zero Haar integral), so the pointwise gauge average over that endpoint is `0` for every configuration of the remaining links. Therefore `Pi f_e = 0`, i.e. `f_e in ker Pi = A'^perp`. Combining, `f_e in K_g`. QED.

**Lemma 2.1 (skeleton incidence; `PROVED` exact enumeration in `checks.py` section B).** For `d=2,3,4`, `M=4`, `b=2`:

1. the fine links appearing in coarse products are exactly the skeleton links `(x,mu)` with `x_nu` even for every `nu != mu`; their number is `2|paths|` (`1/8` of all fine links in `d=4`);
2. every coarse path is `all-even -> non-all-even midpoint -> all-even`; gauge transformations at its midpoint cancel, and all other non-all-even vertices touch no skeleton link;
3. every fine link has at least one non-all-even endpoint.

In particular the proof of Theorem 1 does not depend on the link being a skeleton link: for the `7/8` non-skeleton links the non-even endpoint still acts transitively while `c` is literally independent of the link.

**Remark (comparison with earlier report).** earlier report's `K_g` single-link lemma argued via a centre element `-I` at an internal vertex. Theorem 1 uses the full non-even gauge subgroup `ker rho` and Haar averaging `int g dg=0`, which works for every link and every finite `beta_W>0` and every mean-zero class function, without special parity cases.

---

## 3. Corollary 1 - restored weak-coupling full-space floor

**Theorem 3 (`PROVED`, actual 4D SU(2) Wilson, straight-path `b=2`, fixed torus, `beta_W -> infinity`).** For every fixed even torus and `1 <= n' < M/2`, let `lambda_min(L_{KK})(n',beta_W)` be the bottom eigenvalue of the compression `C=P_{K_g} L' P_{K_g}`. Then

```
limsup_{beta_W -> infinity} lambda_min(L_{KK})(n',beta_W) <= ((n'-1)/n')^3.       (3.1)
```

Consequently every full-space H2 pair at finite `beta_W` satisfies `C_A >= 1/lambda_min(L_{KK})` and

```
liminf_{beta_W -> infinity} C_A^{min,full}(n',beta_W) >= (n'/(n'-1))^3   (n' >= 2),
```

with values `8` (`n'=2`), `27/8` (`n'=3`), `64/27` (`n'=4`); for `n'=1` the right side is `0` and the floor diverges: `C_A^{min,full}(1,beta_W) -> +infinity`.

**Proof.** Take `f_e(U) = Re Tr U_e` for a fixed link `e`. By Theorem 1, `f_e in K_g` for every `beta_W>0`, so

```
lambda_min(L_{KK}) <= <f_e, L' f_e>_beta / <f_e, f_e>_beta.           (3.2)
```

earlier report Theorem 1 proves for the actual Wilson measure, on every fixed torus with `n'<M/2`, that the right-hand side satisfies `limsup_{beta_W -> infinity} <= |Bad|/n'^4 = ((n'-1)/n')^3`, where the bad-anchor count is `|Bad| = n'(n'-1)^3` (exact formula checked for `n'=2..7` in `checks.py` section C). Taking `limsup` in (3.2) gives (3.1). Combining with the `K_g` necessary condition (1.2) gives

```
C_A^{min,full}(n',beta_W) >= 1/lambda_min(L_{KK})(n',beta_W) >= 1 / (<f_e,L'f_e>/<f_e,f_e>) -> >= (n'/(n'-1))^3.
```

At `n'=1`, `|Bad|=0`, so the single-link quotient tends to `0` and `1/lambda_min(L_{KK}) >= 1/rho_e -> +infinity`. QED.

**Ledger note (repair of earlier report Theorem 2 and report withdrawal).** earlier report Theorem 2's limit statement is correct but its proof restricted the full-space inequality to all of `A'^perp` and asserted `Q=0, T_c=0` there; this is false on `W` (earlier report/earlier report E-report-C08-2). The proof above restricts only to `K_g`, where `Q=0,P=I,T_c=0` is true, and uses the actual-Wilson membership Theorem 1. Hence the report withdrawal of the weak-coupling floor corollaries was over-broad: the limits `liminf C_A^{min,full}(n',beta) >= (n'/(n'-1))^3` are `PROVED` and restored. This is an actual-Wilson finite-torus asymptotic statement; it makes no uniformity claim in the torus size and no statement on physical `(H2)` on `A'`.

---

## 4. Theorem 2 - small-coupling `lambda_min(L_{KK})` expansion and restored `3/(8n')` floor

**Theorem 4 (`PROVED`, actual 4D SU(2) Wilson on every fixed legal `b=2` torus, `x -> 0`).** Write `x = beta_W`. Then

```
lambda_min(L_{KK})(x) = 1 - (3/(8n')) x^2 + O(x^4),                     (4.1)
1/lambda_min(L_{KK})(x) = 1 + (3/(8n')) x^2 + O(x^4),                   (4.2)
C_A^{min,full}(x) >= 1 + (3/(8n')) x^2 + O(x^4).                       (4.3)
```

The elementary unoptimized single-link trial gives the weaker explicit inequality `C_A^{min,full}(x) >= 1 + 3 x^2/(16n') + O(x^4)`.

**Proof.** We combine earlier report's second-order variational calculation (whose direct spectral conclusion for `lambda_min^perp` is retained) with the `K_g` membership of the maximizing channel.

**(a) Lower bound.** Since `K_g subset A'^perp`,

```
lambda_min(L_{KK}) >= lambda_min^perp = inf sigma(L'|_{A'^perp}).      (4.4)
```

By earlier report Theorem 2 (accepted in earlier report as a direct spectral statement), on the legal torus

```
lambda_min^perp(x) = 1 - (3/(8n')) x^2 + O(x^4).                      (4.5)
```

Hence `lambda_min(L_{KK})(x) >= 1 - (3/(8n')) x^2 + O(x^4)`.

**(b) Upper bound inside `K_g`.** Let `f_0(U) = a_0(U_{e_0})` be a single-link coordinate at an all-even base vertex `v_0 = 0`, `e_0=(v_0,mu)`. By Theorem 1, `f_0 in K_g^x := K_g(beta_W=x)` for every `x` (the all-even base is a special case of the non-even-endpoint proof: the endpoint `v_0+e_mu` is non-even and fixes `c`).

At `beta=0`, `f_0 in E_1 = (+)_{v} L^2_0(G^4_{star(v)})`, the top spectral cluster of `L'_0` on `A'^perp` (eigenvalue `1`). earlier report's variational expansion gives, for `f=f_0 + x g`, `g in E_1^perp`,

```
<f,L'_x f>_x / <f,f>_x = 1 + x^2/||f_0||^2 [ -R_0(f_0) + <g,(L'_0-I)g> - 2 <H_{v_0},g> ] + O(x^3),
```

with `H_{v_0}` the sum over visible plaquettes of the first-order conditional-expectation derivatives `L_p(f_0)`, and the unconstrained minimizer is `g = (L'_0-I)^{-1} H_{v_0}`. For the single-link channel earlier report computes

```
R_0(f_0) = 3/(16n'),   <H_{v_0},(L'_0-I)^{-1}H_{v_0}> = 3/(16n'),
c2 = R_0 + <H,(L'_0-I)^{-1}H> = 3/(8n'),                                   (4.6)
```

per unit norm; the pair-star channel has the smaller coefficient `(1+1/(2n'-1))/(64n'^2)`, and the single-star channel dominates for all `n'>=2` (checked exactly in `checks.py` section C).

We must check that the minimizer is allowed in `K_g^x`, not merely in `A'^perp`:

1. Every visible single-star plaquette `p_{mu|nu}` at the all-even star `v_0` has three outside links `(b,nu),(b,mu),(b+mu,nu)` with `b=v_0-e_nu`. Exactly one of them, `(b,nu)`, is a skeleton link (it is the second half of the coarse link from `v_0-2e_nu` to `v_0`); the other two have an odd transverse coordinate (resp. `nu` and `mu`) and lie on no coarse path. Thus `L_p(f_0)` depends linearly on at least one non-skeleton link, which is independent of `c` under product Haar with zero mean: `U_0^* L_p(f_0) = E_0[L_p(f_0)|c] = 0`. The same holds for each pair-star `L_q(f_0)`: both of its outside links are non-skeleton (checked for all 12 + 6 plaquettes in `checks.py` section C).
2. Each `L_p(f_0)` is a function of links forming a tree (a 3-edge path for single-star, a 2-edge V for pair-star) and is linear/mean-zero in each leaf link. Gauge averaging over a leaf vertex kills it: `Pi L_p(f_0)=0`, `Pi L_q(f_0)=0`, so `H_{v_0} in A'^perp`.
3. Each `L_p(f_0)` has ANOVA support on all three outside links (products of fundamental matrix coefficients on each link), with base vertices `b` and `b+mu` (adjacent, distinct). Hence `L'_0 L_p = (1+1/n') L_p`, i.e. `L'_0` acts as the scalar `1+1/n'` on each single-star channel. Pair-star `L_q` has base vertices `v_0+e_mu` and `v_0+e_nu` (shift `e_mu-e_nu`, union anchors `n'^4(1+2/n'-1/n'^2)`), so `L'_0 L_q = (1+2/n'-1/n'^2) L_q`. Consequently `g=(L'_0-I)^{-1}H_{v_0}` is a linear combination of the `L_p,L_q` themselves, and by (1)-(2)

```
U_0^* g = 0 and Pi g = 0, i.e. g in K_g^0 = A'^perp cap ker U_0^*.       (4.7)
```

4. The spaces `K_g^x = ker Pi cap ker U_x^*` form a smooth family in `x` near `0` (conditional expectation with respect to the analytic positive density `mu_x`); the orthogonal projection `P_x` onto `K_g^x` satisfies `P_x = P_0 + O(x)` on bounded sets. Since `f_0 in K_g^x` for all `x` and `g in K_g^0`, the vector

```
g_x := P_x g = g + O(x)      satisfies      f_x := f_0 + x g_x in K_g^x.   (4.8)
```

The Rayleigh quotient expansion at order `x^2` depends only on `f_0` and the order-`x` direction `g`; replacing `g` by `g_x = g+O(x)` changes the order-`x^2` coefficient only by `O(x^3)` (the order-`x` term of the quotient is stationary at `f_0` on `E_1^perp`). Therefore the trial sequence `f_x in K_g^x` in (4.8) attains the same second-order coefficient:

```
lambda_min(L_{KK})(x) <= <f_x,L'_x f_x>_x / <f_x,f_x>_x
                        = 1 - (3/(8n')) x^2 + O(x^3).                  (4.9)
```

**(c) Matching and parity.** Combining (4.4)-(4.5) with (4.9) yields `lambda_min(L_{KK})(x) = 1 - (3/(8n')) x^2 + O(x^3)`. On an even torus the sign field `s_{x,mu}=(-1)^{sum_{nu<mu} x_nu}` multiplies generic links by `+-1`; for the `b=2` straight path both fine links of a coarse pair carry the same sign (`s_{x+e_mu,mu}=s_{x,mu}`), so the coarse product `c` is unchanged. The sign unitary therefore maps `K_g^x` to `K_g^{-x}`, commutes with gauge averaging, and intertwines `L'_x` with `L'_{-x}`; hence `lambda_min(L_{KK})` is even in `x`, improving `O(x^3)` to `O(x^4)`. This proves (4.1)-(4.2). (If one does not invoke evenness, (4.1) holds with `O(x^3)` and (4.3) with `O(x^3)`.)

Finally (1.2) gives `C_A^{min,full}(x) >= 1/lambda_min(L_{KK})(x)`, yielding (4.3). The elementary trial `f_0` alone (`g_x=0` in (4.9)) gives `lambda_min(L_{KK}) <= 1 - (3/(16n'))x^2+O(x^4)`, i.e. the unconditional floor `C_A^{min,full} >= 1 + 3x^2/(16n') + O(x^4)`, matching earlier report's corrected single-link coefficient. QED.

**Remark (audit of earlier report's proof of `c2=3/(8n')`).** earlier report minimized over all of `E_1^perp` and did not state that the minimizer lies in `A'^perp` or `K_g`. Steps (1)-(3) above prove that for the maximizing single-star channel at an all-even vertex the minimizer `g` lies in `K_g^0 subset A'^perp`, and (4) shows the constrained `K_g^x` minimum has the same order-`x^2` coefficient. Thus earlier report's expansion of `lambda_min^perp` is consistent and its value is also attained by `K_g` vectors; no gauge-projection loss occurs in the bottom channel. (The pair-star channel cannot lower the min since its coefficient is strictly smaller, and any other `E_1` function decomposes orthogonally into these sectors.)

---

## 5. Errata and adjudications

1. **E-earlier report (`ERRATUM`, earlier report Theorem 2 and Corollary; earlier report Theorem 2 proof).** Both reports use `C_A^{min,full} >= 1/lambda_min^perp`. By the four-block identity (earlier report, earlier report/152, E-report-C08-2) the true thresholds obey (1.3)-(1.4); `1/lambda_min^perp` is the reciprocal of a min over the larger space `A'^perp = W (+) K_g`, hence is `>= 1/lambda_min(S) =` true pure-fibre threshold. On `W`, `Q=I,P=0,T_c!=0` (exact 1D Z2 witnesses `2/3,6/7`), so restricting the full-space inequality to `A'^perp` and asserting `T_c=0` is false. The proof step is withdrawn; the numeric constants are restored separately by Theorems 3-4 via the valid `K_g` floor (1.2).
2. **E-earlier report (`ERRATUM`, stale single-link coefficient in earlier report and earlier report).** earlier report line 36/84 and earlier report Theorem 2(3) display the single-link Rayleigh quotient as `1 - 3 beta^2/(4n'^4)+O(beta^3)`. earlier report section 5 proves the sharp expansion is `1 - 3 beta^2/(16n')+O(beta^3)` (the old expression is only a non-sharp upper bound; at `n'=2` it is `3/64 vs 3/32`). All constants in this report use the corrected `3/(16n')`; the numerical floors in earlier report/earlier report are superseded (the qualitative separation survives).
3. **E-earlier report (`ADJUDICATION`, earlier report C08-L4 statement).** earlier report correctly withdrew "`C_A^{min,full} >= 1/lambda_min^perp`" and the `liminf >=8` corollary as consequences of the two-block identity. However, the quantitative weak-coupling limits and the `3/(8n')` small-coupling lower bound are nevertheless true under the repaired four-block/K_g proof (Theorems 3-4); only the two-block route and the `lambda_min^perp` statement are withdrawn. The exact pure-fibre threshold remains `1/lambda_min(S)`; whether `S` has the same `O(x^2)` coefficient as `C` (i.e. whether `B=O(x)` contributes at order `x^2` to `lambda_min(S)`) is `OPEN` and does not affect the lower bounds (4.2)-(4.3).
4. **Audit of earlier report constants.** Single-star `R_0=3/(16n')`, added inverse term `3/(16n')`, total `3/(8n')`; pair-star `(1+1/(2n'-1))/(64n'^2)`; dominance check exact for `n'>=2`; 4D anchor counts `n'^3` (single) and `n'^2` (pair) verified (`checks.py` section C). All inherited constants are correct; the only defect is the scope of the optimization versus `A'^perp`/`K_g`, repaired in Theorem 4.

---

## 6. What is closed and the minimal missing lemma

**Closed on C08-L4 (`actual-Wilson finite torus`):**

* exact four-block `K_g` floor `C_A >= 1/lambda_min(L_{KK})` and its relation to the exact Schur threshold `1/lambda_min(S)`;
* all mean-zero single-link class functions lie in `K_g` for all `beta>0` (`Theorem 1`);
* weak-coupling limit `limsup lambda_min(L_{KK}) <= ((n'-1)/n')^3` and restored floor `liminf C_A^{min,full} >= (n'/(n'-1))^3 > 1` (`>=8` at `n'=2`; divergence at `n'=1`), `Theorem 3`;
* small-coupling expansion `lambda_min(L_{KK}) = 1 - 3 beta_W^2/(8n') + O(beta_W^4)` and floor `C_A^{min,full} >= 1 + 3 beta_W^2/(8n') + O(beta_W^4)`; elementary floor `1 + 3 beta_W^2/(16n') + O(beta_W^4)`, `Theorem 4`.

**Remaining `OPEN` leaves (minimal missing lemmas):**

1. **Uniform-in-`beta` positive lower bound on `lambda_min(L_{KK})` (equivalently on `lambda_min(S)`) along tori/towers.** At `beta=0` it is `1`; small `beta` gives `1 - 3 beta^2/(8n') + O(beta^4)` (decreasing), while weak coupling only gives the `n'`-dependent upper bound `((n'-1)/n')^3 -> 1` as `n' -> infinity`; at `n'=1` it tends to `0` on every fixed torus. Whether `lambda_min(L_{KK})(n',beta) -> 0` for each fixed `n'>=2` as `beta -> infinity`, and the sharp value of `lim_{beta -> infinity} lambda_min(L_{KK})` in `(0, ((n'-1)/n')^3]`, are `OPEN`. For the weak-coupling single-link bound the bad fraction `((n'-1)/n')^3` is `1/8` at `n'=2`; no better actual-Wilson trial vector is known.
2. **Exact pure-fibre threshold `1/lambda_min(S)` and small-coupling expansion of `S = C - B^T A_WW^{-1} B`.** The order of `B = L_{WK}` in `beta` at `beta=0` (it vanishes at `beta=0` by ANOVA support orthogonality) determines whether `lambda_min(S)` differs from `lambda_min(C)` at order `beta^2` or `beta^4`; both cases preserve the lower bounds above but determine the exact full-space `C_A` frontier.
3. **Uniform actual-Wilson full-space and gauge-invariant `(H2)` for all `beta>0`/all tori**, `(H2)_diag`, and the compact-`A'` low-`K` `(GI-LM)` and flux-sector `sup_w` constants remain `OPEN`. Nothing in this report proves or refutes physical `(H2)` on `A'`; the `C_A` floors are properties of the gauge-variant full-space extension.

---

## 7. Reproducible exact checks (`checks.py` -> `checks.log`)

`python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib; exact `Fraction`/integer arithmetic; deterministic; exit 0). Summary in `checks.log`: `PASS=88 FAIL=0`.

| Section | What is certified | Result |
|---|---|---|
| A | 1D Z2 `4 -> 2` four-block model, weights `(1,1)` and `(3,1)`: exact dimensions `A'^perp=14, W=2, K_g=12`; `[Pi,L']=[Pi,Q]=[Pi,T_c]=0`; weighted self-adjointness; `Q f=f, P f=0, T_c f != 0` on `W`; `L'-I` PSD on `K_g` and `C_A=99/100` fails; single-link `(-1)^{U_0}` in `K_g` with quotient exactly `1`; exact `W` floors `2/3` (Haar) and `6/7` (`(3,1)`); exact full frontier `(C_A,C_B)=(1,1)` PSD, `C_A=1/2` and `C_B=1/2` infeasible | PASS |
| B | Straight-path `b=2` skeleton combinatorics for `d=2,3,4` (`M=4`): all-even vertices = coarse vertices; every coarse path `all-even -> non-all-even -> all-even`; every fine link has a non-all-even endpoint; skeleton count `2|paths|`; only internal midpoints among non-even vertices touch skeleton | PASS |
| C | 4D constants: `R_0` single-star `3/(16n')`, total `c2=3/(8n')`, pair-star formula, dominance `3/(8n') > (1+1/(2n'-1))/(64n'^2)` for `n'>=2`; bad-cube count `n'(n'-1)^3` and fraction `((n'-1)/n')^3` for `n'=2..7`; visibility counts `n'^3` (single) and `n'^2` (pair); all-even star outside links: exactly one skeleton link for each of 12 single-star plaquettes and both non-skeleton for each of 6 pair-star plaquettes | PASS |
| D | Weak-coupling constants `((n'-1)/n')^3` and reciprocal floors `(n'/(n'-1))^3` for `n'=1..8`; `n'=2` value `8`; `n'=1` bound `0` | PASS |
| E | Scope ceiling assertions (uniform all-`beta` lower bound and actual-Wilson all-`beta`/all-tori H2 not claimed) | PASS |

Reproduce from this directory: `python3 checks.py > checks.log 2>&1`; exit code `0`.

---

## 8. Credits and scope statement

Read-only internal inputs: earlier report (weak-coupling single-link bound and exact bad-cube count), earlier report (exact small-coupling `lambda_min^perp` variational calculation and pair-star constants), earlier report/earlier report (four-block repair, `K_g` single-link lemma, corrected `3/(16n')` single-link coefficient, exact 1D/2D Z2 checks), earlier report (exact four-block frontier, `lambda_min^perp <= lambda_min(S)`, Schur threshold), earlier report (E-report-C08-1/2 adjudications). No external files or unlicensed material copied; all new computations are self-contained pure Python stdlib.

**Labels in this report:** Theorem 1/3/4 and Corollary 1: `PROVED` for actual finite-torus 4D SU(2) Wilson in the stated small-coupling/weak-coupling or finite-algebra scope. Errata E-earlier report/2: `ERRATUM` (proof step and stale constant). Uniform-in-`beta` `lambda_min(L_{KK})` lower bounds, exact Schur threshold expansion, and actual-Wilson all-`beta`/all-tori `(H2)/(H2)_diag`: `OPEN`. No continuum, mass-gap, or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
