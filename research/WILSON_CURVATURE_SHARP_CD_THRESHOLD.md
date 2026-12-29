# Sharp per-plaquette curvature envelope and exact Bakry-Emery critical coupling for finite-volume 4D SU(2) Wilson theory

## Integrator card

- **One-line public summary:** The sharp per-plaquette Wilson Hessian envelope is 4 (not 5), giving the sharp global bound `Hess V_beta >= -24 beta g` and the exact canonical-metric Bakry-Emery critical coupling `beta_CD = 1/12` for finite-volume 4D SU(2) Wilson theory.
- **Exact claims and labels:**
  1. **Sharp per-plaquette Hessian envelope (`PROVED`).** For the actual SU(2) Wilson plaquette term `V_p = beta(1 - (1/2) tr_f U_p)` and all `P in SU(2)`, `A_1,...,A_4 in su(2)`, with `S = sum_i A_i`, `K = sum_{i<j} A_i x A_j`, `r^2 = sum_i |A_i|^2`, and `P = p_0 I + p.T`:
     `Hess V_p(A) = beta ( p_0 |S|^2 - 2 p.K ) >= -4 beta r^2`.
     The constant `4` is exact: equality holds iff `r>0`, `A_1=A_2=A_3=A_4`, and `P=-I`. Equivalently `|S|^4 + 4|K|^2 <= 16 r^4`, sharp.
  2. **Erratum / counterexample to exactness of the inherited constant 5 (`COUNTEREXAMPLE` / `ERRATUM`).** The inherited finite-volume curvature report printed `Hess V_p >= -5 beta r^2` and called `5 = sqrt(4^2+3^2)` "exact at the abstract extremal corner". `5` is a valid upper envelope constant but a strict overestimate; the sharp constant is `4`. Equality in `|S|^2 <= 4r^2` forces all `A_i` equal and `K=0`, so the two separate maxima `|S|^2=4r^2` and `|K|=(3/2)r^2` are not simultaneously attainable.
  3. **Sharp global Hessian bound (`PROVED`).** On every finite 4D hypercubic box with at most 6 plaquettes per link (and exactly 6 on a periodic `L^4` torus with `L>=2`), `Hess V_beta(X,X) >= -24 beta g(X,X)`. This is sharp: on the actual `L=2` periodic torus the explicit Z2 link configuration `U_{(x,mu)} = (-1)^{sum_{nu>mu} x_nu} I` (`x in {0,1}^4`, `mu=0,1,2,3`) makes all 96 plaquette holonomies equal `-I`, and the constant tangent field `X_e=A` attains `Hess V_beta(X,X) = -24 beta g(X,X)` exactly. The inherited `-30 beta` bound is valid but non-sharp.
  4. **Exact canonical-metric Bakry-Emery critical coupling (`PROVED`).** Since `Ric = 2 g` on `SU(2)^E` with the product bi-invariant round metric, `Ric + Hess V_beta >= (2 - 24 beta) g`. Hence `CD(rho,infty)` holds for some `rho>0` iff `0 <= beta < 1/12`, with `rho_beta = 2 - 24 beta > 0`; at `beta=1/12`, `CD(0,infty)` holds but `CD(rho,infty)` fails for every `rho>0`; for every `beta>1/12`, the explicit `L=2` witness has `(Ric+Hess V_beta)(X,X) = (2-24 beta)g(X,X) < 0` and `CD(rho,infty)` fails for every `rho>0`. Therefore the exact full-CD critical coupling is `beta_CD = 1/12`, closing the inherited bracket `[1/15,1/3]`. The old sufficient threshold `1/15` and failure threshold `1/3` remain valid but non-sharp.
  5. **Geodesic-action textual erratum (`ERRATUM`).** At the configuration with one link `L=-I` and all other links `I`, the link-restricted Wilson action is `V(t) = 6 beta (1 + cos t)` in geodesic angle `t` from `-I` (not `6 beta (1 - cos t)` as printed); its second derivative is `-6 beta`, matching the inherited conclusion.
- **Scope:** actual finite-volume 4D SU(2) Wilson action on finite hypercubic boxes and periodic finite tori, canonical product bi-invariant metric. These exact finite-volume curvature statements and the canonical-metric Bakry-Emery obstruction are not a proof or refutation of a continuum limit, thermodynamic mass gap, transfer-matrix gap, or any Clay-level statement. Quotient or gauge-fixed metrics are untouched. No toy or model-class claim is promoted to actual 4D SU(2) Wilson theory.
- **Constants:** sharp per-plaquette envelope `4`; inherited envelope `5` (valid, not exact); sharp global Hessian coefficient `24` (`-24 beta g`); inherited coefficient `30` (`-30 beta g`); exact CD threshold `1/12`; inherited sufficient threshold `1/15`; inherited single-link/local threshold `1/3` (still exact for the linkwise formula); `rho_beta = 2 - 24 beta`; witness on the `L=2` torus: 64 links, 96 plaquettes, incidence 6 per link, 24 minus links, all 96 plaquettes `-I`, Hessian `-1536 beta |A|^2 = -24 beta g`, `g(X,X)=64|A|^2`, `Ric=128|A|^2`; curvature at `beta=1/13,1/12,1/11` is `+128/13,0,-128/11` in units `|A|^2`.
- **Files:** this public report; companion deterministic exact-arithmetic check script and log submitted with this package (pure Python 3 standard library, 337 checks PASS / 0 FAIL, 4 corruption tests detected, reads no files, no network).
- **Opening exploited:** the inherited finite-volume curvature-ceiling report for actual 4D SU(2) Wilson theory, whose per-plaquette envelope constant `5`, global Hessian `-30 beta`, sufficient `CD` threshold `1/15`, bracket `1/15 <= beta_CD <= 1/3`, and link-restricted geodesic formula are audited here.
- **Result -> ledger change:** sharp constants `4`, `-24 beta`, and exact critical coupling `1/12` proved; inherited exactness of `5` and two printed formulas corrected; the previously open bracket for the exact full-CD threshold is closed at `1/12`. Actual-Wilson continuum and mass-gap questions remain open.

---

## 1. Setup and inherited single-plaquette geometry

Let `G = SU(2)` with fundamental trace `tr_f U = tr U = 2 cos(theta)`, normalized Haar measure, and the canonical product bi-invariant metric induced by `g(X,Y) = -(1/2) tr(XY)` on `su(2)`; each link copy is the unit round `S^3`. The actual finite-volume Wilson action is

```
V_beta(U) = beta * sum_{p in P} (1 - (1/2) tr_f U_p),    U_p = product of links around p.
```

On a finite hypercubic 4D box each link belongs to at most `2(d-1)=6` plaquettes, with equality on every periodic torus `L^4`, `L>=2` (independently verified for `L=2`: 64 links, 96 plaquettes, every link incidence 6).

We recall the inherited single-plaquette Hessian formula. Fix a plaquette `p`. Parallel transport the four link tangent variations to the holonomy and denote the resulting vectors by `A_1,...,A_4 in su(2) ~ R^3` (parallel transport is an isometry, so `r^2 := sum_i |A_i|^2 = sum_{e in p} |X_e|^2`). With

```
P = p_0 I + p . T,    p_0^2 + |p|^2 = 1,    S = sum_{i=1}^4 A_i,    K = sum_{1<=i<j<=4} A_i x A_j,
```

the right-trivialized geodesic variation `P(t) = P exp(tA_1) exp(tA_2) exp(tA_3) exp(tA_4)` gives

```
Hess V_p(A) = beta * ( p_0 |S|^2 - 2 p . K ).          (1)
```

The scalar curvature of the round `S^3` factor is `Ric = 2 g` (sectional curvature `1` in every orthonormal 2-plane, dimension 3). On `SU(2)^E`, `Ric = 2g`.

---

## 2. Exact sharp per-plaquette envelope: constant 4

**Theorem A (sharp per-plaquette envelope; `PROVED`).** For every `P in SU(2)` and all `A_i in su(2)`, with `S`, `K`, `r^2` as above,

```
p_0 |S|^2 - 2 p . K  >=  -4 r^2,        i.e.        Hess V_p(A) >= -4 beta r^2.         (2)
```

Equivalently,

```
|S|^4 + 4 |K|^2  <=  16 r^4.                                                             (3)
```

The constant `4` is sharp and is attained iff `r>0`, `A_1=A_2=A_3=A_4`, and `P=-I`.

**Proof.** Cauchy-Schwarz in `R^4` for the unit vector `(p_0,p)` and the vector `(|S|^2, -2K)` gives

```
p_0 |S|^2 - 2 p.K  >=  - sqrt( |S|^4 + 4 |K|^2 ).                                       (4)
```

It remains to prove (3). Put `m = S/4`, `b_i = A_i - m`; then `sum_i b_i = 0` and

```
B := sum_i |b_i|^2 = sum_i |A_i|^2 - |S|^2/4 = r^2 - |S|^2/4 >= 0.                       (5)
```

Expand `K = sum_{i<j} (m+b_i) x (m+b_j)`. The `m x m` terms vanish and the `m x b` terms give

```
K = K_b + m x T,     K_b := sum_{i<j} b_i x b_j,     T := sum_{k=1}^4 (2k-3) b_k = -3b_1 - b_2 + b_3 + 3b_4.
```

Indeed, the coefficient of `b_k` in `sum_{i<j}(m x b_j - m x b_i)` is `(k-1) - (4-k) = 2k-3`.

*Bound on `K_b`.* Since `b_4 = -(b_1+b_2+b_3)`, terms containing `b_4` cancel in `K_b`, and direct expansion gives the exact identity

```
K_b = b_1 x b_2 + b_1 x b_3 + b_2 x b_3 = (1/2)(b_1-b_3) x (b_2-b_4).                    (6)
```

The centroid identity, using `sum_i b_i=0`, is

```
sum_{i<j} |b_i-b_j|^2 = 4 sum_i |b_i|^2 = 4B.                                             (7)
```

Hence `|b_1-b_3|^2 + |b_2-b_4|^2 <= 4B`, and AM-GM yields

```
|K_b| <= (1/2)|b_1-b_3||b_2-b_4| <= (1/4)( |b_1-b_3|^2 + |b_2-b_4|^2 ) <= B.            (8)
```

*Bound on `T`.* By Cauchy-Schwarz on the coefficients `(-3,-1,1,3)` with squared norm `20`,

```
|T| <= sqrt(20 B) = 2 sqrt(5) sqrt(B).                                                    (9)
```

Combining (8), (9), and `|m|=|S|/4`,

```
|K| <= |K_b| + |m||T| <= B + (sqrt(5)/2) |S| sqrt(B).                                     (10)
```

If `B=0`, then all `b_i=0`, `K=0`, and `|S|^2 = 4r^2`, so (3) is an equality. If `B>0`, put `u = |S|/sqrt(B) >= 0`. We claim

```
1 + (sqrt(5)/2) u  <=  sqrt(2u^2 + 4).                                                     (11)
```

Indeed both sides are positive and the difference of their squares is

```
(2u^2+4) - (1 + sqrt(5)u + (5/4)u^2) = (3/4)u^2 - sqrt(5)u + 3 = (3/4)(u - 2sqrt(5)/3)^2 + 4/3 > 0.
```

Thus (10)-(11) give `|K| <= sqrt(B) sqrt(2u^2+4) = sqrt(2B|S|^2 + 4B^2)`, hence

```
|K|^2 <= 2B|S|^2 + 4B^2.                                                                   (12)
```

Using `|S|^2 = 4(r^2-B)` and (12),

```
|S|^4 + 4|K|^2 <= |S|^4 + 8B|S|^2 + 16B^2 = (|S|^2 + 4B)^2 = (4r^2)^2 = 16r^4,
```

which proves (3). (Alternatively, `|S|^2+4B = |S|^2+4(r^2-|S|^2/4)=4r^2`.) For `B>0` the inequality (11) is strict, so equality in (3) forces `B=0`, i.e. `A_1=A_2=A_3=A_4`. Then `K=0`, `|S|^2=4r^2`; equality in (4) holds iff `(p_0,p)=(-1,0)`, i.e. `P=-I`. This also proves sharpness: take `A_i=A` for all four links (any nonzero `A in su(2)`) and `P=-I`; then `S=4A`, `K=0`, `r^2=4|A|^2`, and `p_0|S|^2-2p.K = -16|A|^2 = -4r^2`. `square`

**Erratum to the inherited envelope (`COUNTEREXAMPLE` to exactness of 5).** The inherited argument applied `|S|^2 <= 4r^2` and `|K| <= (3/2)r^2` separately to obtain `sqrt(|S|^4+4|K|^2) <= sqrt(16+9) r^2 = 5 r^2`. Both inequalities are valid, but the resulting constant `5` is not exact: equality in `|S|^2 <= 4r^2` requires `A_1=A_2=A_3=A_4`, which forces `K=0`, while equality in `|K| <= (3/2)r^2` requires the four `A_i` to be pairwise orthogonal in `R^3`. Theorem A proves the sharp constant is `4`. The inherited check only verified `A2max + 4 K2max = 25 r^4` for the two separately maximized quantities; it did not produce a configuration attaining `25 r^4`.

---

## 3. Sharp global Hessian bound and the L=2 torus witness

**Theorem B (sharp global Hessian; `PROVED`).** On every finite 4D hypercubic box with at most six plaquettes per link,

```
Hess V_beta(X,X) >= -24 beta g(X,X).                                                       (13)
```

On the periodic `L=2` torus this constant is exact.

**Proof.** Sum (2) over plaquettes: `Hess V_beta(X,X) = sum_p Hess V_p(X|_p) >= -4 beta sum_p sum_{e in p} |X_e|^2`. Interchanging sums, `sum_p sum_{e in p}|X_e|^2 = sum_e n_e |X_e|^2 <= 6 sum_e |X_e|^2 = 6 g(X,X)`, giving (13). `square`

**Sharpness witness on the actual L=2 torus.** Let `L=2`, vertices `x in {0,1}^4`, links `e=(x,mu)` with `mu in {0,1,2,3}`. Define link signs

```
a(x,mu) := sum_{nu > mu} x_nu  (mod 2),        U_{(x,mu)} := (-1)^{a(x,mu)} I in SU(2).    (14)
```

There are 64 links (24 with sign `-1`, 40 with sign `+1`). For a coordinate plaquette with `mu<nu` at `x`, its four links include two `mu`-links and two `nu`-links; modulo 2 the sum of their `a`-values is

```
[a(x,mu)] + [a(x+e_nu,mu)=a(x,mu)+1] + [a(x,nu)] + [a(x+e_mu,nu)=a(x,nu)] = 1  (mod 2),
```

because `nu>mu` contributes `x_nu` to `a(x,mu)` and `a(x,nu)` is unchanged by adding `e_mu` (as `mu<nu`). Hence every one of the 96 plaquettes has holonomy `-I` (exhaustively verified in the companion check script: `neg=96`).

Now take the constant tangent field `X_e = A` for one nonzero `A in su(2)` on all 64 links (`|X_e|^2=|A|^2`). On every plaquette all four transported tangent vectors equal `A` (links are `±I`, so adjoint parallel transport is trivial), and `P=-I` (`p_0=-1`, `p=0`). Thus by (1), with `S=4A`, `K=0`,

```
Hess V_p(X|_p) = beta * (-1) * |4A|^2 = -16 beta |A|^2 = -4 beta r_p^2,    r_p^2 = 4|A|^2.
```

Summing over the 96 plaquettes gives `sum_p Hess V_p = 96 * (-16 beta|A|^2) = -1536 beta |A|^2`. On the other hand `g(X,X)=64|A|^2`, so `Hess V_beta(X,X) = -24 beta g(X,X)`. Since `Ric=2g=128|A|^2`,

```
(Ric + Hess V_beta)(X,X) = (128 - 1536 beta)|A|^2 = (2 - 24 beta) g(X,X).                 (15)
```

At `beta=1/13, 1/12, 1/11` this equals `+128/13 |A|^2`, `0`, and `-128/11 |A|^2` respectively. `square`

The inherited global bound `-30 beta g` is valid (it only needs the weaker `-5 beta r_p^2`), but (13) strictly improves it and (15) shows `24` cannot be lowered.

---

## 4. Exact canonical-metric Bakry-Emery critical coupling

**Theorem C (exact full-CD critical coupling; `PROVED`).** For the actual finite-volume 4D SU(2) Wilson Gibbs measure with the canonical product bi-invariant metric:

```
Ric + Hess V_beta >= (2 - 24 beta) g.                                                       (16)
```

Consequently:

1. For `0 <= beta < 1/12`, `rho_beta := 2 - 24 beta > 0` and `CD(rho_beta, infty)` holds. The Langevin generator `L = Delta - grad V_beta . grad` has spectral gap at least `rho_beta` on mean-zero functions and log-Sobolev constant at most `2/rho_beta` (on the finite-dimensional link space `SU(2)^E`).
2. At `beta = 1/12`, `Ric + Hess V_beta >= 0` (`CD(0,infty)` holds), and the witness (14)-(15) attains zero, so `CD(rho,infty)` fails for every `rho > 0`.
3. For every `beta > 1/12`, the witness (14)-(15) gives a negative eigenvalue `2 - 24 beta < 0`, so `CD(rho,infty)` fails for every `rho > 0`.
4. Therefore the exact full-CD critical coupling is

```
beta_CD := sup { beta >= 0 : CD(rho,infty) holds for some rho > 0 } = 1/12.                (17)
```

This supersedes the inherited bracket `1/15 <= beta_CD <= 1/3` and sufficient threshold `1/15`; the inherited failure statement for `beta > 1/3` remains true but non-sharp (improved to `beta > 1/12`).

**Proof.** `Ric = 2g` on `SU(2)^E` and Theorem B gives (16). For `beta < 1/12`, the Bakry-Emery criterion `Ric + Hess V >= rho g` with `rho = 2 - 24 beta > 0` yields `CD(rho, infty)`, hence the Poincare/gap and log-Sobolev bounds. For `beta >= 1/12`, the witness configuration (14) and constant tangent field give (15), which is `<= 0` at `beta=1/12` and `<0` for `beta>1/12`; a pointwise negative (or zero when testing `rho>0`) curvature eigenvalue makes `CD(rho,infty)` with positive `rho` impossible. At `beta=1/12`, the lower bound in (16) is nonnegative, so `CD(0,infty)` holds, but no `rho>0` does. `square`

**Remark (what remains of the inherited linkwise threshold).** The inherited exact linkwise formula `(Ric+Hess V_beta)(X,X) = [2 + beta sum_{p containing e}(1/2)tr_f U_p]|X|^2` for tangent vectors supported on a single link remains correct, and its exact minimum `2 - 6 beta` at the one-link `-I` configuration still gives the exact single-link threshold `beta=1/3`. What changes is the full-CD threshold: spreading the tangent field over all links and using the all-`-I` plaquette configuration (14) detects negative curvature for every `beta>1/12`.

---

## 5. Errata, audit and scope

1. **Inherited envelope constant 5 exact (`ERRATUM`/`COUNTEREXAMPLE` to exactness).** `5` is a valid upper envelope constant but not exact; the sharp constant is `4` (Theorem A). Equality in `|S|^2 <= 4r^2` forces `K=0`, so the separately maximized `|S|^2=4r^2` and `|K|=(3/2)r^2` are not simultaneously attainable. The inherited check tested only the sum of the two separate maxima (algebra `16+9=25`), not joint attainability.
2. **Inherited global bound and threshold (`ERRATUM` sharpening).** `Hess V_beta >= -30 beta g` and `CD(2-30 beta,infty)` for `beta<1/15` remain valid; the sharp statements are `-24 beta g` and `beta<1/12` with `rho_beta=2-24 beta` (Theorems B-C). The exact value of the full-CD threshold is no longer open.
3. **Inherited geodesic action (`ERRATUM`, text only).** At the one-link `-I` configuration, `U_p(t)=-exp(tX)` gives `tr_f U_p(t)=-2 cos t`, so `V_p(t)=beta(1+cos t)` and over six incident plaquettes `V(t)=6 beta(1+cos t)`, with `V(0)=12 beta`, `V'(0)=0`, `V''(0)=-6 beta`. The printed `6 beta(1-cos t)` has the wrong sign inside the cosine and would have second derivative `+6 beta`. The inherited numeric check already used the correct `t^2` coefficient `-3`, so this erratum is confined to the report text.
4. **No overclaim.** The inherited qualitative conclusion (canonical-metric Bakry-Emery fails at weak coupling) survives and is strengthened: positive-`rho` `CD(rho,infty)` holds only for `beta < 1/12` and fails for every `beta >= 1/12`. This remains a finite-volume Euclidean link-space curvature statement, not a transfer-matrix mass gap, not a continuum limit, and not a Clay claim. Quotient/gauge-fixed metrics and non-curvature stochastic-localization schemes remain outside this obstruction. The exact scope of the `1/3` linkwise threshold in the inherited linkwise theorem is unaffected.

---

## 6. Exact certificate and reproducibility

The companion script is deterministic pure Python 3 standard library (`fractions`, `itertools`), uses exact `Fraction`/integer arithmetic, reads no files and uses no network (~9 s). Its log reports `SUMMARY PASS=337 FAIL=0`, `ALL SHARP CURVATURE CHECKS PASSED`, and 4 corruption tests detected. Sections:

- **A (envelope constant 4).** Exact verification of `K_b = (1/2)(b_1-b_3)x(b_2-b_4)` and `sum_{i<j}|b_i-b_j|^2=4B` on rational samples; exact decomposition `K = K_b + m x T`; `|T|^2 <= 20B`; `|K_b|<=B`; the key bound `|K|^2 <= 2B|S|^2+4B^2`; `G=|S|^4+4|K|^2 <= 16r^4` on deterministic rational samples; equality witness `A_i` all equal `P=-I` gives `G=16r^4`, Hessian `-4r^2`; exhaustive grid `A_i in {-1,0,1}^3` (`531440` nonzero quadruples): zero violations of `G <= 16r^4`, maximum ratio `16` attained only at the `26` all-equal nonzero quadruples.
- **B (independent dual-quaternion Hessian).** Exact dual-quaternion second derivative of `1-(1/2)tr P(t)` matches `p_0|S|^2-2p.K` on deterministic configurations with trivial parallel transport (`U_i in {±I}`), including `P=±I` aligned extremes; exact Cauchy bound and `G<=16r^4` on 40 rational samples with rational quaternion holonomies.
- **C (L=2 torus witness).** 64 links, 96 plaquettes, every link incidence 6; explicit configuration (14) yields all 96 plaquettes `-I` (24 minus links); constant tangent field gives per-plaquette Hessian `-16` (`=-4 r_p^2`), total `-1536 = -24*64`, `Ric=128`, exact curvature `0` at `beta=1/12`, `-128/11` at `beta=1/11`, `+128/13` at `beta=1/13`; geodesic sign check (`wrong V''=+6`, `correct V''=-6`).
- **D (comparison and corruption).** `4<5`, `24<30`, `1/15<1/12<1/3`, `2-24/12=0`, `2-30/15=0`; four mutated constants/witness checks are rejected (corrupted envelope 3, claimed witness value 25, wrong zero 1/15, flipped plaquette link sign).

---

## 7. Scope and credits

- **Internal and external credits:** the single-plaquette Hessian formula, `Ric=2`, torus incidence structure, the Bakry-Emery `CD` framing, and the inherited constants `5`, `-30 beta`, `1/15`, `1/3`, `[1/15,1/3]` are inherited from the earlier finite-volume Wilson curvature-ceiling report and are credited read-only. No external material was copied; the proof and check script here are self-contained.
- **New here:** sharp per-plaquette constant `4` and exact proof; counterexample/erratum to exactness of `5`; sharp global Hessian `-24 beta`; explicit `L=2` torus all-`-I` configuration (14); exact CD critical coupling `1/12`; geodesic-action textual erratum; exact check certificate `337 PASS / 0 FAIL`.
- **Scope lock:** actual finite-volume 4D SU(2) Wilson action and canonical product metric only; no continuum, thermodynamic-limit, mass-gap, or Clay-level assertion is made. All actual-Wilson existence, continuum and mass-gap questions remain open; no finite-volume or model-class result in this report is presented as a solution of them.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
