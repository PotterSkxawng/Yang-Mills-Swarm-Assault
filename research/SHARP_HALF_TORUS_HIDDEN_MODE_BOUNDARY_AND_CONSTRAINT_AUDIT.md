# Sharp hidden-mode boundary at floor(L/2), non-Abelian constraint obstruction, and Wilson-mixture/flat-sector audit

## Integrator card

- **Ledger item moved:** `C16-L5` primary (parity boundary, hidden modes, Wilson-mixture witness, tensor-network/random-environment observables); neighboring-assumption audit at the `C16-L1`/`C16-L7` model-class interfaces. Actual pure 4D SU(2) Wilson remains `OPEN`.
- **Opening exploited -> result -> ledger change:** (i) earlier report Theorems A/B place separated-parity hidden triples collinearly at toroidal spacing `L/3`, giving smooth scalar-covariance and singular witnesses only for `n<L/3` on `L=3m`; a two-coordinate corner placement `p1=(0,0,0,0)`, `p2=(m,0,0,0)`, `p3=(0,m,0,0)`, `m=floor(L/2)`, gives three sites pairwise cube-separated for every `n<=floor(L/2)` and every `L>=2`, and `floor(L/2)` is the exact packing limit for any pair of sites. This yields smooth full-support scalar-covariance bounded-witness and singular hidden-mode measures for every `n<=floor(L/2)`, plus a translation-invariant 4-site corner-block product measure on even `L` (covering the exact UV-wing tori `L_k=2^{3k/2}`, even `k`) at the same boundary. (ii) earlier report/earlier report non-Abelian hidden modes: the matrix-equality constraint `W_{C1}=W_{C2}` is gauge-variant for disjoint loops at distinct basepoints (explicit `Q8` lattice gauge-transform counterexample), while at a shared basepoint it violates the cube-separation hypothesis of the hidden-mode lemma (explicit 4-link `Q8` enumeration gives `E_n(f)=Var(f)=1`, not `E_n=0`). The trace-equality constraint `Tr W_{C1}=Tr W_{C2}` is gauge-invariant and its exact variances `4/5` (SU(2)), `4/19` (`Q8`), `68/83` (`2T`) are independently reproduced. (iii) Independent exact audit of earlier report's finite-group flat-sector `GF(2)` ranks on 4D `Z2` tori `L=2,3,4` and boundary `n=L`, and of the uncertain-plaquette count `a_x=6n^2(n+1)^2` underlying the sharpened Wilson-mixture constant `E_n/Var<=4n(n+1)^3/L^4`; normalization mismatch with earlier report's site-cube `E'_n` is flagged.
- **Exact claims / labels:**
  1. **Theorem 1 (sharp separated-parity hidden-mode boundary):** exact moment/variance/conditional-variance identities and packing proof `PROVED`; the families are `COUNTEREXAMPLE` (abstract probability models only, not 4D SU(2) Wilson). Bounded clipped witness repaired explicitly.
  2. **Theorem 2 (non-Abelian constraint obstruction and trace-equality audit):** `COUNTEREXAMPLE` (exact finite `Q8` lattice gauge transform and 4-link shared-basepoint enumeration; model class only) and `PROVED` exact finite/Haar moments. Erratum to any matrix-equality hidden-mode reading; trace-equality results of earlier report independently confirmed.
  3. **Theorem 3 (flat-sector and Wilson-mixture boundary/constant audit):** `PROVED` exact finite `GF(2)`/integer certificates; confirms earlier report's abelian flat-sector ranks and sharp `n<L` boundary, confirms earlier report's exact count and sharpened bound, flags a non-load-bearing earlier report fixed-`beta` wording slip and the normalization distinction between link-neighbourhood and internal-link `E_n` functionals.
  4. **Actual 4D SU(2) Wilson** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: `OPEN` (unchanged; no Wilson witness or Wilson no-go here).
- **Scope:** abstract probability models on `R^{Lambda_L}` (Theorem 1); finite `Q8`/`2T` subgroups and SU(2) Haar constrained lattice-gauge testbeds plus explicit finite `Q8` lattice counterexamples (Theorem 2); finite-group flat-sector/abelian `Z2` torus and Wilson-mixture combinatorics (Theorem 3). None is a pure finite-`beta` 4D SU(2) Wilson Gibbs measure or a UV-wing Wilson theorem. No mass-gap or Clay claim.
- **Constants:** `m=floor(L/2)`; three-site residual `3*eps^2+eps^4`, variance `1+eps^2`, ratio bound `(3*eps^2+eps^4)/(1+eps^2)`; clipped variance lower bound `1-2*eps`; four-site block residual `4*eps^2+3*eps^4+eps^6`; trace-equality variances `4/5` (SU(2) Haar), `4/19` (`Q8`), `68/83` (`2T`); matrix-equality variance `1`; shared-basepoint `Q8` `E=Var=1`; `a_x=6n^2(n+1)^2`, link-anchor multiplicity `n^3(n+1)`, `|V_x|=4n^3(n+1)`; `E_n(f)<=n(n+1)^3/L^4` (`R=2`), `E_n/Var<=4n(n+1)^3/L^4`; improvement ratio vs `128(n/L)^4` is `(1+1/n)^3/32 -> 1/32`; earlier report functional bound `E'_n<=16n^4/L^4`, mixture `64n0^4*Delta^{-2}*2^{-2k}`; `GF(2)` dimensions `dim Z^1=L^4+3`, `dim B^1=L^4-1`, `dim H^1=4`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=159 FAIL=0`; pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic).
- **One-line public summary:** Two-coordinate corner placement pushes smooth and singular parity hidden-mode counterexamples from one-third to the sharp half-torus cube bound, non-Abelian matrix-equality constraints are shown not to support hidden modes while trace equality survives with exact rational moments, and the flat-sector/Wilson-mixture constants are independently certified.
- **Opening exploited:** earlier report Theorems A/B collinear `L/3` separation and unbounded witness display; earlier report matrix-equality moments and sharpened count; earlier report flat-sector theorem; earlier report random-environment mixture normalization.
- **Ledger status change:** `C16-L5` gains a sharp geometric boundary theorem (`n<=floor(L/2)`, all `L>=2`, translation-invariant block version on even `L`), an explicit erratum/obstruction separating gauge-invariant trace-equality hidden modes from non-gauge-invariant or non-separated matrix-equality constraints, and independent constant/boundary certification for the report flat-sector and Wilson-mixture claims. `C16-L1`/`C16-L7` model-class interfaces inherit the sharpened counterexamples; actual-Wilson `OPEN` unchanged.

---

## 0. Setting and notation

Work on the 4D torus `Lambda_L=(Z/LZ)^4`, `L>=2`, with site set of size `L^4`. For a cube side `1<=n<=L` and anchor `x`, `V_x=x+{0,...,n-1}^4` is the site cube; for abstract site observables,

\[
E_n^\mu(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_x^c})\right],
\qquad
\lambda_n(\mu)=\inf_{f\ \mathrm{bounded,\ nonconstant}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)} .
\tag{0.1}
\]

Every site lies in exactly `n^4` anchored site cubes, so `n^{-4}` is the earlier report/earlier report/earlier report normalization. For link observables two normalizations occur in the corpus, and we keep them separate (Section 3.3): the **link-neighbourhood** normalization with `V_x={links with at least one endpoint in B_x}` and weight `1/m`, `m=n^3(n+1)` (earlier report/earlier report/earlier report), and the **internal-link site-cube** normalization with `V_x={links with both endpoints in B_x}` and weight `1/n^4` (earlier report). All our abstract hidden-mode theorems use the site-cube form (0.1).

---

## 1. Theorem 1 - Sharp separated-parity hidden-mode boundary at `n<=floor(L/2)`

### 1.1 Three-site corner placement and geometric lemma

Let `m:=floor(L/2)` and `p_1=(0,0,0,0)`, `p_2=(m,0,0,0)`, `p_3=(0,m,0,0)` in `Lambda_L`. For two sites `p,q`, let `d_inf(p,q):=max_i min((p_i-q_i) mod L,(q_i-p_i) mod L)` be the cyclic `L^infty` distance. A pair `p,q` is contained together in some anchored `n`-cube iff `d_inf(p,q)<=n-1`: in each coordinate, if the cyclic distance `d_i<=n-1`, the shorter arc has `d_i+1<=n` vertices and extends to an interval of `n` consecutive residues; conversely an `n`-cube spans arcs of `n` consecutive residues, whose pairwise cyclic distances are at most `n-1`.

**Lemma 1.1 (`PROVED`, cube-separation geometry).**
1. *Achievability:* For every `L>=2` and every `1<=n<=floor(L/2)`, each anchored `n`-cube contains at most one of `p_1,p_2,p_3`.
2. *Sharpness:* For every `L>=2` and every `n>=floor(L/2)+1`, **every** pair of sites of `Lambda_L` is contained in some anchored `n`-cube; in particular no set of two or more sites is cube-separated.

*Proof.* (1) The pairwise cyclic `L^infty` distances of `{p_1,p_2,p_3}` are all `m=floor(L/2)`. Since `n<=m`, we have `n-1<m`, so by the preceding equivalence no pair is co-contained in an `n`-cube. (2) Any two residues on `Z_L` have cyclic distance at most `floor(L/2)<=n-1`, so the equivalence gives an `n`-cube containing the pair. ∎

The sharpness statement is stronger than failure of this particular triple: beyond `n=floor(L/2)` the separated-site parity/tensor-code architecture itself is impossible. At `n=L` every `n`-cube is the whole torus and `E_L(f)=Var(f)`, so `lambda_L=1` for every non-degenerate measure; the interesting range is `1<=n<=floor(L/2)`.

*Exact checks:* `checks.py` S1.1-S1.5 verify by exhaustive anchored-cube scans for `L=2..10` that each `n<=m` contains at most one corner site, pairwise distances equal `m`, at `n=m+1` some cube contains at least two corner sites, and for `L=2..5` every site pair is co-contained at `n=m+1`. Negative control: at `n=m` the distance-`m` pair is **not** co-contained (`S1.5`).

### 1.2 Smooth full-support scalar-covariance witness (`COUNTEREXAMPLE`, identities `PROVED`)

Fix `L>=2`, `1<=n<=m=floor(L/2)`, and `eps>0`. Let `T={p_1,p_2,p_3}`. Define random variables on `Lambda_L`:

- `Y_T=(Y_{p_1},Y_{p_2},Y_{p_3})` uniform on the even-parity code `E_3={y in {+1,-1}^3: y_1 y_2 y_3=1}`;
- for every site `s notin T`, `Y_s` an independent uniform `{+1,-1}` variable;
- `Z_s ~ N(0,eps^2)` i.i.d. over all sites, independent of all `Y`;
- `X_s=Y_s+Z_s`.

**Theorem 1.2 (`PROVED` identities; `COUNTEREXAMPLE` abstract model).** For every `L>=2`, `1<=n<=floor(L/2)`, and `eps in (0,1/2)`:
1. The law `mu_eps` of `X` has a strictly positive `C^infty` density on `R^{Lambda_L}`.
2. `E_mu X=0` and `Cov_mu(X)=(1+eps^2) I_{Lambda_L}`; the covariance condition number is exactly `1`.
3. For the bounded `1`-Lipschitz witness `f(x)=clip(x_{p_1},-2,2)`,
   \[
   E_n^{\mu_\varepsilon}(f)\le 3\varepsilon^2+\varepsilon^4,\qquad
   \operatorname{Var}_{\mu_\varepsilon}(f)\ge 1-2\varepsilon>0,
   \]
   hence
   \[
   \frac{E_n^{\mu_\varepsilon}(f)}{\operatorname{Var}_{\mu_\varepsilon}(f)}
   \le \frac{3\varepsilon^2+\varepsilon^4}{1-2\varepsilon}\xrightarrow[\varepsilon\to0]{}0 .
   \tag{1.1}
   \]
   For the unbounded coordinate `f_0(x)=x_{p_1}`, `E_n(f_0)/Var(f_0)<=(3eps^2+eps^4)/(1+eps^2)` as in earlier report/earlier report; the clipped version is the admissible bounded witness.
4. For every sequence `L_k>=2`, `1<=n_k<=floor(L_k/2)`, `eps_k->0`, `lambda_{n_k}(mu_{eps_k})<=E_{n_k}(f)/Var(f)->0`. In particular this holds along the exact UV-wing sequence `L_k=2^{3k/2}`, `n_k=2^k n_0` for all sufficiently large even `k` (where `n_k<=floor(L_k/2)`), with any `eps_k->0`.

*Proof.* (1) `Y_T` is a finite mixture of four sign vectors and the noise is non-degenerate Gaussian, so `X_T` has density `4^{-1}(2pi eps^2)^{-3/2} sum_{y in E_3} exp(-|x-y|^2/(2eps^2))`, strictly positive and `C^infty`; independent coordinates outside `T` have positive smooth two-Gaussian densities. (2) On `E_3`, `E Y_i=0`, `E Y_i Y_j=0` for `i!=j`, and `Y_i^2=1` (exact enumeration of 4 states); the singleton `Y_s` are independent with the same first two moments. Independence of `Z` gives `Cov(X)=I+eps^2 I`. (3) Let `f=clip(X_{p_1},-2,2)`. Fix an anchor cube `V_x`.

- If `p_1 notin V_x`, then `X_{p_1}` is measurable with respect to `sigma(X_s:s in V_x^c)` (which contains site `p_1`), so the conditional variance is `0`.
- If `p_1 in V_x`, Lemma 1.1(1) implies `p_2,p_3 notin V_x`, hence `X_{p_2},X_{p_3}` are measurable from `V_x^c`. Set `g=clip(X_{p_2}X_{p_3},-2,2)`, a measurable function of `V_x^c`. By minimality of conditional variance and `1`-Lipschitzness of `clip`,
  \[
  \mathbb E\operatorname{Var}(f\mid\mathcal F_{V_x^c})
  \le \mathbb E[(f-g)^2]
  \le \mathbb E[(X_{p_1}-X_{p_2}X_{p_3})^2].
  \]
  On `E_3`, `Y_{p_1}=Y_{p_2}Y_{p_3}`. Since the `Z`'s are centered and independent of `Y`, all cross terms vanish in
  `E[(X_{p_1}-X_{p_2}X_{p_3})^2]=E[X_{p_1}^2]-2E[X_{p_1}X_{p_2}X_{p_3}]+E[X_{p_2}^2X_{p_3}^2]`
  `=(1+eps^2)-2·1+(1+eps^2)^2=3eps^2+eps^4`.
  Exactly `n^4` anchored cubes contain the site `p_1`; using the normalization (0.1), the `0` anchors and the remaining `n^4` anchors give `E_n(f)<=n^{-4}·n^4·(3eps^2+eps^4)`.

For the variance lower bound, write `Y=Y_{p_1} in {+1,-1}`; `clip(Y)=Y` and `clip` is `1`-Lipschitz, so `|f-Y|<=|Z_{p_1}|` and `E|f-Y|<=eps`. Since `E Y=0`, `|E f|<=eps`; also `E[fY]>=1-E|f-Y|>=1-eps`, and Cauchy-Schwarz gives `E[f^2]>=E[fY]^2>=(1-eps)^2`. Hence `Var(f)=E[f^2]-(Ef)^2>=(1-eps)^2-eps^2=1-2eps`. This proves (1.1). (4) Immediate from (3); `lambda_{n_k}` is the infimum over bounded nonconstant functions. ∎

### 1.3 Singular hidden-mode boundary (`COUNTEREXAMPLE`, abstract model)

Drop the noise (`eps=0`): `mu_0` is the product of the uniform even-parity law on `T` and independent uniform Rademacher variables elsewhere.

**Theorem 1.3 (`PROVED`/`COUNTEREXAMPLE`).** For every `L>=2` and every `1<=n<=floor(L/2)`:
- all distinct sites are independent (`Cov(Y)=I`, in fact pairwise and beyond-block independent), each marginal is uniform on `{+1,-1}`;
- for `f(y)=y_{p_1} in {+1,-1}` (so `f=clip(f,-2,2)` and `Var(f)=1`), if `p_1 notin V_x` then `f` is exterior-measurable, while if `p_1 in V_x` then `p_2,p_3 in V_x^c` and parity gives `Y_{p_1}=Y_{p_2}Y_{p_3}`, so all conditional variances vanish; hence `E_n(f)=0` and `lambda_n(mu_0)=0`.

This extends earlier report Theorem B from `L=3m, n<L/3` to every `L>=2`, every `n<=floor(L/2)` (at `n=floor(L/2)` included, sharp by Lemma 1.1(2)). The proof is exact algebra; `checks.py` S2.1-S2.6 verifies both parity codes, means, pairwise covariance `I`, and parity identities.

### 1.4 Translation-invariant four-site corner-block version for even `L`

For even `L=2m`, partition `Lambda_L` into the cosets of the order-4 translation subgroup
`H={0, m e_1}+{0,m e_2}` (coordinates 3,4 fixed):
\[
B_{a,b,c,d}=\{(a,b,c,d),(a+m,b,c,d),(a,b+m,c,d),(a+m,b+m,c,d)\} pmod L,
\]
with `a,b in {0,...,m-1}`, `c,d in Z_L`. These `L^4/4` blocks partition `Lambda_L` and are permuted transitively-consistently by every torus translation, so any product measure over blocks with an identical block law is translation-invariant. Each block is a square of four corners with pairwise cyclic `L^infty` distance `m=L/2`, so for every `n<=m`, every anchored `n`-cube meets each block in at most one site (verified exhaustively for `L=2,4,6` in `checks.py` S1.6-S1.9).

**Theorem 1.4 (`PROVED` identities; `COUNTEREXAMPLE` abstract translation-invariant model).** Let `L=2m`, `1<=n<=m`. On every block `B` let `Y_B` be uniform on the even-parity code `E_4={y in {+1,-1}^4: prod_i y_i=1}` (8 states), independently across blocks; let `Z_s~N(0,eps^2)` i.i.d. and `X=Y+Z`.
1. `mu_eps` is translation-invariant, has a strictly positive `C^infty` density on `R^{Lambda_L}`, and `Cov(X)=(1+eps^2)I` (condition number `1`).
2. For `f=clip(X_{p_1},-2,2)` and `eps in (0,1/2)`,
   \[
   E_n(f)\le B_4(\varepsilon):=4\varepsilon^2+3\varepsilon^4+\varepsilon^6,\qquad
   \operatorname{Var}(f)\ge1-2\varepsilon,
   \qquad
   \frac{E_n(f)}{\operatorname{Var}(f)}\le\frac{4\varepsilon^2+3\varepsilon^4+\varepsilon^6}{1-2\varepsilon}\to0 .
   \tag{1.2}
   \]
3. At `eps=0`, `E_n(f)=0`, `Var(f)=1`, so `lambda_n=0` for every `n<=m`.

*Proof.* `E_4` is a single parity check on `4` coordinates, so any proper subset of coordinates is uniform (exact enumeration S2.2, S2.5-S2.6): means `0`, covariance `I_4`. Across blocks independent, so `Cov(X)=(1+eps^2)I`. Partition invariance gives translation invariance. For a cube `V_x` containing `p_1`, no other block partner lies in `V_x`; all three partners are in `V_x^c`. With `g=clip(X_{p_2}X_{p_3}X_{p_4},-2,2)`, minimality and `1`-Lipschitzness give
`E Var(f|F_{V_x^c})<=E[(X_{p_1}-X_{p_2}X_{p_3}X_{p_4})^2]`
`=(1+eps^2)-2·1+(1+eps^2)^3 = 4eps^2+3eps^4+eps^6`.
Anchors not containing `p_1` contribute `0`; `n^4` anchors contain `p_1`, so `E_n(f)<=B_4(eps)`. The variance bound is the same `|f-Y_{p_1}|<=|Z_{p_1}|` argument. At `eps=0`, `p_1` is determined as the product of the other three block signs. ∎

**UV-wing relevance.** The exact earlier report UV-wing tori are `L_k=2^{3k/2}` (integer, even, in fact a power of two for even `k`), so Theorem 1.4 supplies a **translation-invariant** smooth full-support scalar-covariance hidden-mode family for every `n_k<=L_k/2`; along `n_k=2^k n_0`, `L_k=2^{3k/2}` this holds for all even `k>=12` (indeed `n_k/L_k=n_0 2^{-k/2}<=1/2`). This sharpens earlier report Theorem A (which required `L=3m` and `n<L/3`) to `n<=L/2` and removes the divisibility-by-3 requirement in the non-translation-invariant version.

---

## 2. Theorem 2 - Non-Abelian hidden-mode constraints: matrix equality vs trace equality

### 2.1 Trace equality survives and reproduces earlier report moments (`PROVED`)

Let `G` be `SU(2)` or a finite subgroup, and let `C_1,C_2` be disjoint closed loops separated so no cube of side `n` meets both. Under the constraint
`tr W_{C_1}=tr W_{C_2}` (real trace `ReTr` for SU(2)), the event is gauge-invariant because `tr(g W_C g^{-1})=tr W_C` at each basepoint, and `f=ReTr W_{C_1}` is a bounded gauge-invariant loop-product observable. The hidden-mode proof of earlier report Lemma 3.1 applies verbatim: if `V_x` misses `C_1`, `f` is exterior-measurable; if `V_x` meets `C_1`, separation puts `C_2` in the exterior, so `tr W_{C_2}` is exterior-measurable and the constraint determines `f=ReTr W_{C_2}`; thus `E_n(f)=0`. If `Var(f)>0`, `lambda_n=0`.

**Exact moments independently reproduced (`checks.py` S3.1-S3.8):**
- `Q_8={+-1,+-i,+-j,+-k}`: trace distribution `{2:1,0:6,-2:1}`. Conditioning independent uniform `g_1,g_2` on equal trace weights trace values by `p(t)^2`; the conditional variance of `tr` is `4/19` (mean `0`).
- `2T=Q_8 union {1/2(+-1+-i+-j+-k)}` (24 elements): trace distribution `{2:1,1:8,0:6,-1:8,-2:1}`; conditioned equal-trace variance `68/83` (mean `0`).
- `SU(2)` Haar: the fundamental trace density on `(-2,2)` is `p(t)=sqrt(4-t^2)/(2pi)`. Conditioning on equality gives density proportional to `p(t)^2`, i.e. `(4-t^2)`; exact rational integrals over `[-2,2]` give `E[t^2 | equal] = int t^2(4-t^2)dt / int(4-t^2)dt = (128/15)/(32/3)=4/5`. Unconditioned `E[tr^2]=1`, `E[tr^4]=2` agree with character orthogonality.
- Matrix equality `g_1=g_2` (common Haar/uniform) gives `Var(tr g)=E[tr^2]=1` for SU(2), Q8, 2T, as recorded by earlier report.

Thus the **trace-equality** variances `4/5, 4/19, 68/83` and the two-variance table are confirmed exactly.

### 2.2 Matrix equality on separated disjoint loops is not gauge-invariant (`COUNTEREXAMPLE`, explicit `Q8` lattice)

For a non-Abelian group, a loop holonomy based at `z` transforms as `W_C -> g(z) W_C g(z)^{-1}`. For two disjoint loops with distinct basepoints, the event `{W_{C_1}=W_{C_2}}` is not preserved by gauge transformations. Exact finite `Q8` counterexample (`checks.py` S3.9-S3.14): on `Lambda_4`, let `C_1` be the plaquette in directions `(0,1)` based at `(0,0,0,0)` and `C_2` its translate by `(2,2,0,0)` (disjoint). Assign link variables identity everywhere except `U=i` on one positively oriented link of each loop, so `W_{C_1}=W_{C_2}=i` and matrix equality holds. Gauge-transform with `g=j in Q8` supported at the single vertex `(0,0,0,0)`: `U_{vw}->g_v U_{vw} g_w^{-1}` maps `W_{C_1}->j i j^{-1}=-i` while `W_{C_2}=i` stays fixed. Matrix equality **fails**, `Tr(-i)=Tr(i)=0` still holds, and `ReTr W_{C_1}=0` is unchanged. Control `g=1` preserves equality. Therefore any measure conditioned on `W_{C_1}=W_{C_2}` at distinct basepoints is not a gauge-invariant link measure, and its `Var=1` moment is not a gauge-invariant hidden-mode witness.

### 2.3 Matrix equality at a shared basepoint violates cube separation (`COUNTEREXAMPLE`, explicit `Q8` 4-link enumeration)

earlier report Section 3.2 defines matrix equality as `U=V` at a shared basepoint, where simultaneous conjugation preserves equality. But loops sharing a basepoint cannot be disjointly cube-separated: every anchored cube containing the shared basepoint (site) meets links of both loops, so the key separation step of Lemma 3.1 fails. Exact 4-link `Q8` counterexample (`checks.py` S3.15-S3.17): take loops `C_1=U_1U_2` and `C_2=V_1V_2` sharing a basepoint, with a cube containing `U_1,V_1` and exterior revealing `U_2,V_2`. Under product-uniform `Q8` links conditioned on matrix equality `U_1U_2=V_1V_2` (512 of 4096 configurations), for each exterior key `(U_2,V_2)` (64 keys) the conditional law of `f=ReTr(U_1U_2)` is uniform over `Q8`; hence every conditional variance equals `1`, `E_n(f)=1`, `Var(f)=1`, and the ratio is `1`, not `0`.

**Erratum E-314-1 (scope correction to earlier report's matrix-equality rows).** The values `Var=1` for matrix equality (SU(2), `Q8`, `2T`) are correct as distributional moments of independent `g_1,g_2` conditioned on `g_1=g_2`. They do **not** support the hidden-mode conclusion `E_n=0, lambda_n=0`: at distinct basepoints the event is not gauge-invariant (Section 2.2); at a shared basepoint the cube-separation hypothesis fails and `E_n=1` in the explicit 4-link `Q8` model (Section 2.3). Only the trace-equality constrained models (variances `4/5,4/19,68/83`) have gauge-invariant hidden-mode scope. This does not affect the exact `Q8` 2D enumeration in earlier report, which uses trace equality.

---

## 3. Theorem 3 - Exact boundary and constant audit of flat-sector and Wilson-mixture claims

### 3.1 Finite-group flat-sector `GF(2)` rank certificate (`PROVED` finite checks; supports earlier report)

On `Lambda_L` define link coordinates `U_{v,i}` for positive directions `i=0..3` at sites `v`, `|E|=4L^4`; plaquette constraints `d_1 U=0` over `F_2`; coboundaries `B^1=im(d_0)` from vertex gauge transformations. `checks.py` S4 computes exact `GF(2)` ranks for `L=2,3,4`:

| `L` | `dim Z^1 = L^4+3` | `dim B^1 = L^4-1` | `dim H^1` | `rank d_1 = 3L^4-3` | `|E|=4L^4` | 4 exterior winding-loop rank addition |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 19 | 15 | 4 | 45 | 64 | +4 |
| 3 | 84 | 80 | 4 | 240 | 324 | +4 |
| 4 | 259 | 255 | 4 | 765 | 1024 | +4 |

For every `L in {2,3,4}`, every `1<=n<L`, anchor `x=0` (translation reduces all anchors), the common basepoint `z=(n,n,n,n) mod L` lies outside the cube `B_0={0,...,n-1}^4` in every coordinate (since `n<L`), and the four straight winding loops in directions `0..3` through `z` lie entirely in the exterior of `B_0`; their four holonomy functionals are linearly independent modulo the plaquette constraint row space (rank increases by exactly `4` upon adjoining all four loop vectors). Since `dim Z^1 - dim B^1=4`, these four exterior-measurable loop functionals separate gauge orbits of flat `Z2` connections, so every gauge-invariant function of flat `Z2` connections is exterior-measurable. This independently confirms earlier report's flat-sector dimensions (`19/84` flat, `15/80` pure gauge, holonomy rank `4`, `rank d_1=45/240`) and extends the same certificate to `L=4`. At the boundary `n=L` the exterior is empty and the four winding loops leave the cube, so `lambda_L>0`.

### 3.2 Uncertain-plaquette count and sharpened Wilson-mixture constants (`PROVED` finite checks)

For `1<=n<L`, let `V_x` be links with at least one endpoint in the site cube `B_x`, and let `U_x` be plaquettes touching `V_x` (equivalently plaquettes with at least one vertex in `B_x`). Exact enumeration (`checks.py` S5.1-S5.3) for all `1<=n<L` and `L=2,3,4,5` confirms
\[
a_x=|U_x|=6n^2(n+1)^2,\qquad |V_x|=4n^3(n+1),\qquad m:=\#\{x:e\in V_x\}=n^3(n+1),
\tag{3.1}
\]
independently for every anchor. **Boundary:** at `n=L` every plaquette is uncertain (`a_x=6L^4`), while the formula gives `6L^2(L+1)^2>6L^4`; hence `n<L` is sharp for (3.1) (checked `L=2,3`).

With `R=2` (SU(2) plaquette action `P_p=1-1/2 ReTr U_p in [0,2]`), Popoviciu gives
`E_n(f)<=n(n+1)^3/L^4` and, for the `1/2`-`1/2` Haar/flat mixture `Var_mu(f)>=1/4`,
`E_n^mu(f)/Var_mu(f)<=4n(n+1)^3/L^4`. `checks.py` S5.4-S5.7 confirms:
- the new bound is strictly below earlier report's `128(n/L)^4` for every `n>=1`, with exact ratio `(1+1/n)^3/32 <=1/4` (asymptotic `1/32`);
- on the UV wing `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0=2`), exact values at `k=12,14,20` match the sharpened closed form (e.g. `k=12`: `3.816e-6` vs old `1.221e-4`), and the refined `Var_0(f)=1/(24L^4)` decomposition is consistent.

### 3.3 Normalization reconciliation and minor wording corrections

1. **Two `E_n` functionals.** earlier report's `E'_n` uses `V_x={links with both endpoints in B_x}` and weight `n^{-4}`, giving `E'_n(f_L)<=16n^4/L^4` and mixture ratio bound `64n_0^4 Delta^{-2} 2^{-2k}`; earlier report/earlier report/earlier report use link-neighbourhood `V_x` and weight `1/m`. These are distinct quadratic forms for link observables (different uncertain plaquette sets and weights). Both are valid in their own definitions and both tend to zero along the UV wing; their constants must not be compared or substituted across normalizations. `checks.py` S5.8-S5.9 verifies earlier report's internal-link counts `4(n-1)n^3` and the bound `24(n-1)n^3` on uncertain plaquettes, and S5.11-S5.12 verifies the mixture variance identity and earlier report Proposition D's `a/b` table.
2. **Minor wording (earlier report §2.4).** The statement that for a fixed coupling "the same `f_L` has both `Var` and `E'_n` of order `L^{-4}`" is not what its displayed bound proves: along the UV wing `16n^4/L^4=16n_0^4 2^{-2k}=16n_0^4 L_k^{-4/3}`, not `O(L^{-4})`. The true conditional variance may well be smaller under finite correlation length; this is a non-load-bearing phrasing slip, not a theorem error.
3. **Boundary and unbounded witness in earlier report.** The displayed witness `f=x_a` in earlier report Theorem A is unbounded; Theorem 1.2 supplies the explicit bounded `clip` repair with a defensible variance lower bound `1-2eps` for all `n<=floor(L/2)`. The stated range `n<L/3` is not sharp; Theorem 1 extends it to `n<=floor(L/2)` and removes `L=3m`.
4. **earlier report wording.** Line 54 says `mu_infinity` is "uniform over gauge orbits"; `mu_infinity` is uniform over flat connections (gauge orbits have unequal sizes in general). The proof of nonconstancy only needs a gauge-invariant characteristic function of `h_1` taking distinct values; the theorem and ranks are unaffected.

---

## 4. Exact checks and reproducibility

`checks.py` is pure Python 3 stdlib (`fractions.Fraction`, integer bitmask `GF(2)` linear algebra), deterministic, reads no files. Run `python3 checks.py > checks.log 2>&1`; exit code `0`, `checks.log` ends `TOTAL PASS=159 FAIL=0`.

| Section | Checks | Result |
|---|---|---|
| S1 (geometry) | 3-site corner separation `L=2..10`, `n<=m`; pairwise distances; `n=m+1` failure; sharpness every pair co-contained `L=2..5`; negative controls; 4-site block partition, pairwise distance, cube meet ≤1 for `L=2,4,6` | PASS |
| S2 (identities) | `E3`/`E4` enumeration, means `0`, covariance `I`, parity identities; residual polynomials `(1+t)^{m-1}-1+t`; brute moments `3t+t^2`, `4t+3t^2+t^3`; independent-Y negative control; clipped variance lower bound; ratio tables at `eps=1/2,1/10,1/100,1/1000` | PASS |
| S3 (non-Abelian) | `Q8`,`2T` group closure; trace distributions; trace-equality variances `4/19`,`68/83`; matrix-equality `1`; SU(2) exact integrals `4/5`; explicit 4D `Q8` loop config and gauge transform `i -> -i`; identity control; shared-basepoint 4-link `Q8` enumeration `512/4096` with conditional variance `1`, `E=Var=1` | PASS |
| S4 (`GF(2)` flat sector) | `L=2,3,4`: dims `Z^1,B^1,H^1`, ranks; common exterior basepoint `(n,n,n,n)`; four straight winding loops in exterior; rank `+4` independence for all `1<=n<L`; boundary `n=L` | PASS |
| S5 (mixture/constants) | exact `a_x=6n^2(n+1)^2`, `m=n^3(n+1)` for `L=2..5`, `n<L`; `n=L` failure; internal-link count bounds; new/old bound ratio; UV-wing exact values `k=12,14,20`; mixture variance identity; Proposition D `a/b` table | PASS |

**Credits (read-only seeds):** earlier report (random-environment Wilson mixture, site-cube `E'_n`), earlier report/earlier report (smooth/parity boundary and bounded-density barriers), earlier report (Wilson-mixture hidden-component bound and 2D `Z2` tables), earlier report (separated-parity Theorems A/B/C and Proposition D), earlier report (bounded repair/scope), earlier report (hidden-mode extensions/gauge compression), earlier report and earlier report (current-wave reports audited here). No seed code imported; no external material copied.

---

## 5. Verdict and true scope

- **Theorem 1:** `PROVED` exact identities/geometric lemma; the smooth and singular families are `COUNTEREXAMPLE` to covariance/smoothness/fixed-order-independence-only resampling barriers in the abstract probability-model class, with sharp geometric boundary `n<=floor(L/2)` and a translation-invariant even-`L` block version covering the exact UV-wing tori. Not 4D SU(2) Wilson.
- **Theorem 2:** trace-equality hidden-mode moments `4/5, 4/19, 68/83` `PROVED`/independently reproduced in finite/Haar model classes; matrix-equality hidden-mode reading is `COUNTEREXAMPLE` (distinct-basepoint gauge non-invariance and shared-basepoint cube-separation failure; explicit `Q8` certificates). Not actual Wilson.
- **Theorem 3:** `PROVED` exact finite `GF(2)`/integer verification/audit; confirms earlier report abelian flat-sector ranks and sharp `n<L` boundary, confirms earlier report exact uncertain-plaquette count and sharpened Wilson-mixture constant, and records normalization/wording clarifications.
- **Actual 4D SU(2) Wilson** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass gap, and Clay remain `OPEN`. No claim above transfers to a single finite-`beta` pure 4D SU(2) Wilson Gibbs measure or to the UV wing.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
