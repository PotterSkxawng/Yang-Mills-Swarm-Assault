# Exact finite-coupling floor for full-space block-spin H2 in 4D SU(2) Wilson theory

**One-line public summary:** The gauge-variant compression floor `1/lambda_min^perp` of the full-space H2 constant for actual 4D SU(2) Wilson theory is strictly larger than `1` at every `beta_W > 0`, and its exact small-coupling expansion is `1 + (3/(8 n')) beta_W^2 + O(beta_W^4)`.

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | C08-L1 (actual-Wilson `(H2)_diag` and `(H2)` on gauge-invariant/full space at `beta_W > 0`), specifically the finite-`beta_W` full-space compression floor `1/lambda_min^perp`. |
| **Exact claims / labels** | Theorem 1 (`PROVED`, actual 4D SU(2) Wilson): for every finite periodic torus of even side `M` with cube side `2 <= n' < M` and every `beta_W > 0`, `lambda_min^perp(beta_W) < 1`, hence `1/lambda_min^perp > 1` and `C_A^{min,full} > 1`. Theorem 2 (`PROVED`, actual 4D SU(2) Wilson small coupling): `lambda_min^perp(beta_W) = 1 - (3/(8 n')) beta_W^2 + O(beta_W^4)` and `1/lambda_min^perp(beta_W) = 1 + (3/(8 n')) beta_W^2 + O(beta_W^4)`. Exact arithmetic/geometry checks (`PROVED` rational identities and finite enumeration). |
| **Scope** | Actual 4D SU(2) Wilson Gibbs measure on a finite even periodic torus, convention `w_{beta_W}(U)=exp(sum_p beta_W cos theta_p)`, `cos theta_p = (1/2) Re Tr U_p` (matching the inherited character-expansion convention). The results determine only the gauge-variant complement floor `lambda_min^perp` (hence the full-space `C_A` floor); they do not prove or refute actual-Wilson `(H2)` or `(H2)_diag`, do not determine `C_A^{min,gi}(beta_W)`, and make no continuum or Clay claim. |
| **Constants** | `c2 = 3/(8 n')`; subleading two-star channel `(1 + 1/(2n'-1))/(64 n'^2)`; single-star `L^*L` eigenvalue `1/16`; two-star `L^*L` eigenvalue `1/64`; `beta_W=0` baselines `lambda_min^perp=1`, `C_A^{min,gi}=n'/(n'+2)`, `C_A^{min,full}=1`. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, deterministic exact `Fraction`/integer checks), `checks.log` (full run log), `CLAIM.md`. |
| **Opening exploited** | The inherited exact compression identity `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)` from the prior full-space/invariant decomposition theorem and the product-Haar value `lambda_min^perp(0)=1`. The finite-`beta_W > 0` value/behaviour of `lambda_min^perp` was explicitly left `OPEN`; this report computes its exact `beta_W^2` coefficient and proves strict `lambda_min^perp < 1` for every `beta_W > 0`. |
| **Ledger status change** | Moves the full-space floor side of C08-L1 from the point value `lambda_min^perp(0)=1` (finite-`beta_W` behaviour open) to: exact strictly-positive all-`beta_W` inflation and exact small-`beta_W` rational coefficient `3/(8n')` for actual 4D SU(2) Wilson. Actual-Wilson `(H2)` and `(H2)_diag` remain `OPEN`. |

---

## 1. Setting and inherited reduction

Let `Lambda_M^4` be the 4D periodic torus of even side `M` (legal geometries have `M=bL_0`, `n'=bn_0`, `b=2^k`, `n_0>=2`, even `L_0>=2n_0+4`, hence `n'<M/2`). Links are `U_e in SU(2)`; cubes `V_x` of side `n'` contain the links whose base points lie in `x+[0,n')^4`. Put

```
P_x^beta f = E_beta[f | links outside V_x],
L'_beta = n'^{-4} sum_x (I - P_x^beta),
E'_{n'}(f) = n'^{-4} sum_x E_beta[(f - P_x^beta f)^2],
```

where `mu_beta` is the actual 4D SU(2) Wilson measure with plaquette weight `exp(beta_W cos theta_p)`, `cos theta_p = (1/2) Re Tr U_p`. Write `A'` for the subspace of gauge-invariant functions, `Pi` for the gauge average, and `A'^perp = {f: Pi f = 0}`. Define

```
lambda_min^perp(beta_W) = inf sigma(L'_beta restricted to A'^perp) > 0.
```

We use the inherited exact compression theorem (the full-space/invariant decomposition and compression-budget identities): for every gauge-invariant probability law on a finite torus,

```
S^{full}(n',n; C_A, C_B)  <=>  S^{gi}(n',n; C_A, C_B) and C_A >= 1/lambda_min^perp,
C_A^{min,full}(beta_W) = max(C_A^{min,gi}(beta_W), 1/lambda_min^perp(beta_W)),
```

with `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A >= 1/lambda_min^perp`. At `beta_W=0` product Haar gives `lambda_min^perp=1`, `C_A^{min,gi}=n'/(n'+2)`, `C_A^{min,full}=1` (exact rational identities checked in `checks.py` section 1).

## 2. Theorem 1 - strict inequality at every `beta_W > 0` (`PROVED`)

**Theorem 1.** For every finite periodic torus of even side `M`, every cube side `n'` with `2 <= n' < M`, and every `beta_W > 0`,

```
lambda_min^perp(beta_W) < 1,    hence    1/lambda_min^perp(beta_W) > 1    and    C_A^{min,full}(beta_W) > 1.
```

**Proof.** Fix a link `e` and the real single-link function `f(U_e) = a_0(U_e) = (1/2) Re Tr U_e`. Gauge averaging over the two endpoint transformations makes `Pi f = 0`, so `f in A'^perp`; gauge invariance of `mu_beta` also gives `E_beta[f] = 0`.

For a cube `V_x` not containing `e`, `f` is measurable with respect to the links outside `V_x`, so `P_x^beta f = f` and `(f-P_x^beta f)^2=0`. For a cube `V_x` containing `e`, `P_x^beta f` is the orthogonal projection of `f` onto the outside sigma-algebra, so `E_beta[(f-P_x^beta f)^2] = E_beta[f^2] - E_beta[(P_x^beta f)^2]`. There are exactly `n'^4` cubes containing `e` (anchors in a translate of `[0,n'-1]^4`), and `E'_{n'}(f) = n'^{-4} sum_x E_beta[(f-P_x^beta f)^2]`. Therefore

```
E'_{n'}(f) = E_beta[f^2] - n'^{-4} sum_{x: e in V_x} E_beta[(P_x^beta f)^2]  <=  E_beta[f^2].
```

We show the inequality is strict. Let `g = E_beta[f | all links except e]`. Fix an outside configuration in which every link except `e` equals the identity. In 4D a link lies in `2(d-1)=6` unit plaquettes; at this configuration each plaquette containing `e` contributes `cos theta = a_0(U_e)`, so the conditional density of `U_e` is proportional to `exp(6 beta_W a_0(U_e))`. Its mean is

```
m(beta_W) = E[a_0] = Z'(beta_W)/(6 Z(beta_W)),  Z(beta_W)=int exp(6 beta_W a_0) dHaar,
Z(beta_W) = I_1(6 beta_W)/(3 beta_W) = sum_{n>=0} 9^n beta_W^{2n}/(n!(n+1)!) > 0.
```

For `beta_W>0`, `Z'>0` (all coefficients positive), hence `m(beta_W)>0`; explicitly `m(beta_W) = (3/2) beta_W + O(beta_W^3)`. Continuity of `g` in the remaining link variables implies `g>0` on a nonempty open set, and `mu_beta` gives positive measure to every nonempty open set (positive continuous density on a compact group). Hence `E_beta[g^2]>0`.

Suppose for contradiction that `P_x^beta f = 0` a.e. for every cube `x` containing `e`. For such an `x`, the sigma-algebra of links outside `V_x` is contained in the sigma-algebra of all links except `e`, so by the tower property

```
g = E_beta[f | all links except e] = E_beta[E_beta[f | outside V_x] | all links except e] = 0  a.e.,
```

contradicting `E_beta[g^2]>0`. Thus `E_beta[(P_x^beta f)^2]>0` for at least one `x` containing `e`, so `E'_{n'}(f) < E_beta[f^2]`. Consequently

```
lambda_min^perp(beta_W) <= E'_{n'}(f)/E_beta[f^2] < 1.
```

Since `lambda_min^perp>0` at finite `beta_W`, `1/lambda_min^perp>1`, and `C_A^{min,full} >= 1/lambda_min^perp > 1`. QED.

## 3. Theorem 2 - exact small-coupling coefficient (`PROVED`)

**Theorem 2.** For every legal 4D torus geometry (even side `M`, cube side `n'`, `2<=n'<M/2`) and actual 4D SU(2) Wilson measure,

```
lambda_min^perp(beta_W) = 1 - (3/(8 n')) beta_W^2 + O(beta_W^4),
1/lambda_min^perp(beta_W) = 1 + (3/(8 n')) beta_W^2 + O(beta_W^4),
C_A^{min,full}(beta_W) >= 1 + (3/(8 n')) beta_W^2 + O(beta_W^4).
```

**Proof.**

### 3.1 The `beta_W=0` minimum eigenspace and evenness

At `beta_W=0` the measure is product Haar and `L'_0` is diagonal in the product Peter-Weyl basis: for a function whose Fourier support is a set `S` of links, `L'_0 f = lambda_S f` with

```
lambda_S = | union_{e in S} An(e) | / n'^4,
An(e) = {cube anchors x : e in V_x}.
```

`An(e)` depends only on the base vertex of `e` and has size `n'^4`. If all links in `S` issue from one vertex `v`, then `lambda_S=1`; if `S` meets at least two distinct vertices, the union of two `n'`-cubes of anchors has size at least `n'^4+n'^3` (adjacent vertices), so `lambda_S >= 1+1/n'`. Constants have eigenvalue `0` and lie in `A'`. Hence on `A'^perp` the spectral cluster at `1` is

```
E_1 = direct_sum_v L^2_0(G^4_{star(v)}),
```

the mean-zero functions of the four outgoing links at a single vertex; the next eigenvalue is at least `1+1/n'` (gap `>=1/n'`). Indeed for any nonconstant function `F` of the star at `v`, gauge averaging over the four independent right multiplications at the neighbours kills every nontrivial right-isotypic component of every link, leaving only the constant `E_0 F=0`; so `F in A'^perp`, and every cube either contains all four star links (`n'^4` anchors) or none, giving `L'_0 F=F`.

On an even torus define `s_{x,mu}=(-1)^{sum_{nu<mu} x_nu}`; then `s` is periodic, the product of the four `s`-signs around every plaquette is `-1`, and `s` commutes with gauge transformations and preserves every cube. The map `U -> sU` pushes `mu_{beta_W}` to `mu_{-beta_W}` and intertwines `L'_{beta_W}` with `L'_{-beta_W}`, so `lambda_min^perp` is even in `beta_W` (exactly checked for `M=4,6` in `checks.py` section 6). Near `beta_W=0`, `L'_beta` is analytic in operator norm on the finite lattice (conditional expectations are ratios of analytic partition functions with positive denominator), so with the gap above,

```
lambda_min^perp(beta_W) = 1 - c2 beta_W^2 + O(beta_W^4)
```

for an exact rational constant `c2` to be computed.

### 3.2 Variational expansion on `E_1`

Fix `f0 in E_1` supported on the star at `v0` and put `f = f0 + beta_W g` with `g in E_1^perp` (the `E_1` part of the correction is absorbed in `f0`). Put `Q_beta(f)=E'_{n'}(f)`, `N_beta(f)=E_beta[f^2]`, and `S = sum_p cos theta_p`. Since `E_0[S f0^2]=0` (each plaquette has at least two links outside the star, and `S_p` is linear in each), the first-order terms vanish and

```
N_beta(f0 + beta_W g) = ||f0||^2 + beta_W^2 ( C(f0) + ||g||^2 + 2 E_0[S f0 g] ) + O(beta_W^3),
```

where `C(f0)` is independent of `g`.

For `x` containing `v0`, `P_x^beta f0 = beta_W A_x f0 + O(beta_W^2)` with

```
A_x f0 = E_0[f0 S | links outside V_x] = sum_{p visible at x} L_p(f0),
L_p(f0)(outside) = int f0(star) cos theta_p dHaar(star),
```

where a plaquette `p` is **visible at `x`** when every non-star link of `p` lies outside `V_x`. For `x` not containing `v0`, `P_x^beta f0=f0` identically. Expanding the bilinear form `B_beta(f0,g)=n'^{-4}sum_x E_beta[(f0-P_x f0)(g-P_x g)]` gives `B_0(f0,g)=0` and

```
partial_beta B_beta(f0,g)|_0 = E_0[S f0 g] - <H_{v0}, g>,
H_{v0} = n'^{-4} sum_{x: v0 in V_x} A_x f0.
```

(The other cross terms vanish because `A_x f0` and the derivative of `P_x^beta g` are outside-measurable while `g-P_x^0 g` is a conditional deviation, and because `E_star f0=0`.) Substituting into `Q_beta(f)=Q_beta(f0)+2 beta_W B_beta(f0,g)+beta_W^2 Q_beta(g)` and subtracting `N_beta(f)`, all `E_0[S f0 g]` and `C(f0)` terms cancel, leaving

```
Q_beta(f)/N_beta(f) = 1 + beta_W^2/||f0||^2 [ -R0(f0) + <g,(L'_0-I)g> - 2 <H_{v0},g> ] + O(beta_W^4),
R0(f0) = n'^{-4} sum_{x: v0 in V_x} E_0[(A_x f0)^2].
```

`H_{v0}` lies in `E_1^perp` (every `L_p(f0)` has Fourier support on at least two distinct base vertices). Minimizing over `g in E_1^perp` gives `g = (L'_0-I)^{-1} H_{v0}` and

```
c2 = max_{f0 in E_1} [ R0(f0) + <H_{v0}, (L'_0-I)^{-1} H_{v0}> ] / ||f0||^2.
```

### 3.3 Visible plaquettes and the exact rational operators

For the star at `v0`, there are 24 plaquettes incident to `v0`. Exactly 18 contain at least one outgoing star link:

* **12 single-star plaquettes** `p_{mu|nu}` (`mu != nu`): the plaquette based at `v0-e_nu` in the plane `(mu,nu)`, containing the single star link in direction `mu`. It is visible at anchor `a` (with `v0 in V_a`) iff `a_nu = 0`; hence it has exactly `n'^3` visible anchors, contributing `n'^3/n'^4 = 1/n'` to `R0` and to `H_{v0}`.
* **6 pair-star plaquettes** `q_{mu,nu}` (`mu<nu`): the plaquette based at `v0` in the plane `(mu,nu)`, containing the two star links in directions `mu,nu`. It is visible iff `a_mu=a_nu=-(n'-1)`; hence it has exactly `n'^2` visible anchors, contributing `n'^2/n'^4=1/n'^2`.
* The remaining 6 plaquettes based at `v0-e_mu-e_nu` contain no star link and do not contribute at first order.

The 18 non-star link-sets are pairwise distinct (exhaustively verified for legal rows `(n',M)=(2,8),(3,10),(4,16),(6,20),(8,32)` in `checks.py` section 3; visibility conditions and multiplicities `n'^3`, `n'^2` match enumeration). Because `S_p` is linear in every outside link and every outside link of `p` carries a zero-mean nontrivial fundamental factor, `E_0[L_p L_q]=0` for `p != q`; therefore no cross terms appear in `R0` or in `<H,(L'_0-I)^{-1}H>`, and the quadratic forms split into orthogonal single-star and pair-star channels:

**Single-star channel.** `L_{p_{mu|nu}}(f0)` depends only on the fundamental (quaternion-coordinate) projection `f_{0,mu}(U)=v·u` of the marginal of `f0` on the star link `mu`. With `U_{mu}` a unit quaternion and `Q` a Haar SU(2) product of the three outside links, `L = int (v·u) (1/2) Re Tr(U_mu^eps Q) dHaar(U) = (1/4) v·(eta Q)`, so

```
E_Q[L^2] = (1/16) ||v||^2 E[Q_j^2] = ||v||^2/64 = (1/16) ||f_{0,mu}||^2
```

(`||u_j||^2=1/4`). Thus `L_p^*L_p = (1/16) I` on the 4-dimensional fundamental space. Summing over the three faces `nu != mu` and four star links gives `R0` eigenvalue

```
lambda_R0,1 = 3 * (1/n') * (1/16) = 3/(16 n')
```

per unit norm. Each `L_p(f0)` is a function of three outside links whose Fourier support consists of the fundamental representation on all three links, based at two adjacent vertices (`v0-e_nu` and `v0-e_nu+e_mu`). Its `L'_0` eigenvalue is `(|An| union)/n'^4 = 1+1/n'`, so `(L'_0-I)` acts as `1/n'` and its inverse as `n'`. Since `H_{v0}` has coefficient `(1/n') L_p` on each single-star plaquette, the added term is `(1/n')^2 * n' * ||L_p f0||^2 = (1/n')||L_p f0||^2`, equal to the `R0` contribution. Therefore the total single-star channel eigenvalue is

```
c2_single = 2 * 3/(16 n') = 3/(8 n').
```

**Pair-star channel.** `L_{q_{mu,nu}}(f0)` depends only on the bilinear fundamental projection of the two-link marginal, a 16-dimensional real space spanned by `u_j w_k` (quaternion coordinates of the two star links). With outside links `a,b` Haar on SU(2), `L(a,b) = int u_j w_k scalar(u a w^{-1} b) dHaar(u) dHaar(w)` is bilinear in `a,b`; exact contraction of the quaternion structure constants (`checks.py` section 4) gives

```
G_{((j,k),(m,n))} = E_{a,b}[L_{jk}(a,b) L_{mn}(a,b)] = (1/1024) delta_{jm} delta_{kn},
H_{((j,k),(m,n))} = E[u_j u_m] E[w_k w_n] = (1/16) delta_{jm} delta_{kn},
```

hence `L_q^* L_q = (1/64) I` on the 16-dimensional pair space. Its `R0` eigenvalue is `(1/n'^2)(1/64)=1/(64 n'^2)`. The outside function has Fourier support on fundamental representations of two links based at `v0+e_mu` and `v0+e_nu`; the two anchor cubes are shifted by `e_mu-e_nu`, giving union size `n'^4(1+2/n'-1/n'^2)`, so `(L'_0-I)` eigenvalue is `2/n'-1/n'^2=(2n'-1)/n'^2` and inverse `n'^2/(2n'-1)`. With `H_{v0}` coefficient `1/n'^2`, the added term is `R0_pair/(2n'-1)`, and the total pair-star eigenvalue is

```
c2_pair = (1 + 1/(2n'-1)) / (64 n'^2).
```

**Dominance.** For every `n' >= 2`,

```
3/(8 n')  >  (1 + 1/(2n'-1))/(64 n'^2),
```

so the single-star channel attains the maximum and `c2 = 3/(8 n')`. This also shows all multi-link and multi-vertex functions in `E_1` are bounded by the same value: the quadratic form is the orthogonal direct sum of the four single-link fundamental sectors (all with eigenvalue `3/(8n')`) and the six pair sectors (all with the smaller value `c2_pair`). Since the remainder is even in `beta_W`, `O(beta_W^3)` improves to `O(beta_W^4)`. QED.

**Remark (general dimension).** In spatial dimension `d`, the same proof gives single-star channel `c2(d) = (d-1)/(8 n')` (one term per transverse direction; the pair channel is subleading for `d<=4`); `d=4` is `3/(8n')`. For `d=1` the plaquette action is absent and `c2=0`, consistent with trivial 1D Wilson theory.

## 4. Certified exact table and checks

`checks.py` (pure Python 3 stdlib, deterministic `Fraction`/integer arithmetic) logs every identity and enumeration; `checks.log` records `PASS=139 FAIL=0` on the final run. Sections:

1. **Beta=0 baselines:** `C_A^{min,gi}=n'/(n'+2)`, `C_A^{min,full}=1`, ratio `(n'+2)/n'` exact for `n'=4,6,8,12,16,32`.
2. **SU(2) quaternion Haar moments:** quaternion multiplication table, unit norms/inverse, `E[a0^{2n}]=(2n)!/(4^n n!(n+1)!)` (`1,1/4,1/8,5/64,7/128,21/512,33/1024`), `E[a0^2]=1/4`.
3. **Visible-plaquette geometry:** 18 relevant plaquettes (`12` single-star, `6` pair-star), pairwise-distinct non-star edge sets, exhaustive anchor enumeration for `(n',M)=(2,8),(3,10),(4,16),(6,20),(8,32)` confirming counts `n'^3` and `n'^2` and condition formulas; exact anchor-union eigenvalues `1+1/n'` (single) and `1+2/n'-1/n'^2` (pair) verified from base-vertex support sets at `(4,16)`.
4. **Two-star exact operator:** 16×16 rational contraction gives `G=(1/1024) I`, `H=(1/16) I`, generalized eigenvalue `1/64`.
5. **Spectral coefficients:** inverse eigenvalues `1/n'` (single outside support) and `n'^2/(2n'-1)` (pair outside support); total single channel `2 * 3/(16n') = 3/(8n')`; dominance over the pair channel for all `n'>=2`.
6. **Even-torus sign symmetry:** periodic sign field and plaquette product `-1` verified for `M=4,6`.
7. **All-`beta_W` conditional-mean series:** `Z(beta_W)=sum 9^n beta_W^{2n}/(n!(n+1)!)`, all coefficients positive, `Z'>0` for `beta_W>0`, `m(beta_W)=3/2 beta_W+O(beta_W^3)`.

Legal-geometry table (exact rational constants):

| `n_0` | `L_0` | `b` | `n'=b n_0` | `M=b L_0` | `C_A^{min,gi}(0)=n'/(n'+2)` | `c2=3/(8 n')` | floor `1/lambda_min^perp = 1 + c2 beta_W^2 + O(beta_W^4)` |
|---:|---:|---:|---:|---:|---:|---:|---|
| 2 | 8 | 2 | 4 | 16 | 2/3 | 3/32 | `1 + (3/32) beta_W^2 + O(beta_W^4)` |
| 3 | 10 | 2 | 6 | 20 | 3/4 | 1/16 | `1 + (1/16) beta_W^2 + O(beta_W^4)` |
| 2 | 8 | 4 | 8 | 32 | 4/5 | 3/64 | `1 + (3/64) beta_W^2 + O(beta_W^4)` |
| 3 | 10 | 4 | 12 | 40 | 6/7 | 1/32 | `1 + (1/32) beta_W^2 + O(beta_W^4)` |
| 2 | 8 | 8 | 16 | 64 | 8/9 | 3/128 | `1 + (3/128) beta_W^2 + O(beta_W^4)` |
| 2 | 16 | 2 | 4 | 32 | 2/3 | 3/32 | `1 + (3/32) beta_W^2 + O(beta_W^4)` |

**Reproduce:** from this directory run `python3 checks.py > checks.log 2>&1`; exit code `0`.

## 5. Ledger consequence and scope statement

* **Moved on C08-L1:** the full-space compression floor at actual finite `beta_W > 0` is no longer open at leading small-coupling order and is strictly nontrivial at every `beta_W>0`: `lambda_min^perp(beta_W) = 1 - (3/(8n')) beta_W^2 + O(beta_W^4) < 1`, so `1/lambda_min^perp > 1` and any full-space `(H2)` pair at `beta_W>0` must satisfy `C_A > 1` strictly (at `beta_W=0` the sharp value is `C_A=1`). This refines the inherited `beta_W=0` point value `lambda_min^perp(0)=1`.
* **Not moved / still `OPEN`:** actual-Wilson gauge-invariant `C_A^{min,gi}(beta_W)`, `C_B^{min,gi}`, actual-Wilson `(H2)` and `(H2)_diag` at finite `beta_W > 0`, uniform-in-`(L,n')` bounds, continuum limit, mass gap, Clay. The strict floor `>1` is not an obstruction to `(H2)` (the constants are allowed to depend on `beta_W`); it fixes the exact full-space-versus-invariant `C_A` budget.
* **Relation to sibling lanes:** a separate proof/breach lane owns the direct proof-chain attack on C08-L1; this report is the distinct exact rational/certified-computation lane and does not duplicate that proof chain. No toy/finite-group result is used.
* **Credits:** inherited internal inputs only: the compression/Theorems T1-T2 reduction, product-Haar gauge-invariant testbeds, the full-space/invariant decomposition and `lambda_min^perp` formulation, and the inherited Wilson character-convention and evenness sign trick. No external material copied; all computations are self-contained pure-stdlib.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
