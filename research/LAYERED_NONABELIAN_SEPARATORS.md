# report (C22 P2) - Nonabelian layered flat-constraint separators: layer-dimension defect law, sharp commuting-tuple bound, and H1 obstruction

**Slot:** report · **Campaign C22 (P2, independent second method)** · **Wave:** report · **Work area:** `working archive/report/`

---

## 0. Main results at a glance

1. **Layer-dimension defect law for nonabelian pure-link layered constraints (new theorem, complete proof below).** For any finite group `G` of order `q>=2`, any dimension `1<=d<=4`, and any translation-covariant family of parallel `d`-dimensional layers of a 4-torus of coarse side `L` with constrained-layer density `theta in (0,1]` (so `|T|=theta L^{4-d}` constrained layers), impose on each constrained layer flatness of the coarse `G`-connection and take the exact straight-path Haar refinement to fine side `bL`. Then at every dyadic refinement step the split inequality `(H2)` holds with `(C_A,C_B,Gamma)=(1,1,1)`, and the Wall-I defect is exactly
   \[
   D=(16-2^{4-d})\,|T|\,\log\frac{N_d(G)}{|G|},
   \qquad N_d(G):=|\mathrm{Hom}(\mathbb Z^d,G)|.
   \tag{0.1}
   \]
   For every nontrivial `G` and every `d>=2`, `N_d(G)>|G|`, so `D>0`; with all layers constrained (`theta=1`),
   \[
   D_{d=2}=12L^2\log k(G),\qquad
   D_{d=3}=14L\log\frac{N_3(G)}{|G|}\ge 14L\log 4,\qquad
   D_{d=4}=15\log\frac{N_4(G)}{|G|}\ \ge\ 45\log 2.
   \tag{0.2}
   \]
   At `d=4` this recovers the report flat-constraint reverse separator; at `d=3,2` it yields genuine nonabelian layered pure-link separators (one constrained spatial slice `d=3` already gives `D=14 log(N_3/|G|)>=14 log 4=19.408... >> 2/137`). In particular `(H2)_diag + BP_loc => E` fails in a strictly larger class of layered nonabelian pure-link models; actual finite-`beta` Wilson is untouched.

2. **Sharp universal commuting-four-tuple bound (new independent proof).** For every nontrivial finite group `G`,
   \[
   \frac{N_4(G)}{|G|}\ge 8,\qquad \text{equality iff }G\cong \mathbb Z_2,
   \tag{0.3}
   \]
   hence the full `d=4` flat separator defect universally satisfies `D=15 log(N_4/|G|)>=45 log 2=31.191623...`. The proof uses only the centralizer-recursion formula and the center/class equation. This settles the inherited constant conflict: the bounds `15 log 2=10.397` (report) and `15 log(3/2)=6.082` (report/389) are valid but non-sharp; the sharp `45 log 2` stated in report is independently proved here (its report gave the statement without a proof section).

3. **H1 obstruction for the whole flat-layer family (new).** In the parallel flat-layer family of Theorem 2 (arbitrary constrained-layer subset/weights supported on flat layer connections), coarse `(H1)` `BP(n_0,varpi_0)` for some `varpi_0>0` forces the holonomy conjugacy-class label of every constrained layer to be almost surely constant; then each constrained layer is supported on at most one simultaneous-conjugacy orbit of `Hom(Z^d,G)`, of size `<=|G|`, and the exact defect is nonpositive:
   \[
   D=(16-2^{4-d})\sum_{y\in T}\log\frac{|O_y|}{|G|}\le 0.
   \tag{0.4}
   \]
   Equivalently, in this entire family `(H1)+(H2)_diag+BP_loc` cannot produce an `E`-failing (`D>2/137`) witness: any counterexample to `(H1)+(H2)_diag+BP_loc => E` must leave the flat-layer class. (`(H1)+(H2)_diag+BP_loc => E` itself remains OPEN.)

4. **Certified exact arithmetic.** `checks.py` verifies all group counts (centralizer recursion matched to brute-force commuting tuples for `Z_2,Z_3,Z_4,S_3,D_8,Q_8,A_4`), table `N_2,N_3,N_4` for ten finite groups including `2T,S_4,A_5`, the exact coefficient/bulk-cancellation identity behind (0.1), brute-force flat counts on 2D `L=2` tori (`Z_2:32`, `Z_3:243`), the `d=4` report reproductions, and all margins above `D_*=2/137`. Result: **120 PASS / 0 FAIL**.

---

## 1. Pinned setting and model

We use the exact conventions of `research/WALLS_EQUIVALENCE.md` and report:

- **Wall-I defect:** `D(S)=16 log Z(S)-log Z(2S)` with `Z(S)=E_Haar[W_S(U)]` the unnormalized Boltzmann weight integral on the fine 4-torus of coarse side `S` and block factor `b=2^k` (the constrained-model convention of earlier working reports). `E` is the predicate `D<=D_*:=2/137` on large boxes.
- **Wall-II split and `(H2)`:** `S(n',n;C_A,C_B)` is the conditional-variance/second-moment split inequality on `Lambda_L^4`; `(H2)_diag` requires uniform `C_A` and summable products of `C_B` over dyadic levels `n_j=2^j n_0`, `L_j=2^j L_0`. `(H1)` is coarse `BP(n_0,varpi_0)`; `BP_loc(n_k,varpi)` is the local cube-resampling contraction of Def. 83.
- **Haar refinement (`QUOTE`, v7 Thm. 110 / report Lemma C):** for any compact gauge group `G` and any gauge-invariant probability law `rho` on coarse links on `Lambda_L^4`, its straight-path Haar refinement `R(rho)` to `Lambda_{bL}^4` satisfies `S(n',n;1,(n'/(bn))^4)` for all real `f`. In dyadic geometry `n'=b_step n` (`b_step=2`) this is `(C_A,C_B)=(1,1)`. Dyadic composition of straight-path refinements is again a straight-path refinement.

**Parallel `d`-layer constraint.** Fix `1<=d<=4`, a coordinate subset `I` of size `d`, and a subset `T` of the `L^{4-d}` parallel `d`-tori obtained by fixing the complementary coordinates. Let `W_T(V)=prod_{y in T} 1{V restricted to layer y is a flat G-connection}` on coarse 4-torus links (links in directions `I` partition into the layers; links in the remaining directions are unconstrained). Let
\[
d\mu_T(U)=\frac{W_T(c_b(U))\,d\mathrm{Haar}(U)}{Z(S)},\qquad Z(S):=E_{\mathrm{Haar}}[W_T(c_b(U))].
\]
The measure is pure-link `G`-valued, gauge invariant, normalized probability; `Z(S)` is the associated Boltzmann weight integral in the Wall-I convention. For `d=4`, `T` is the single 4-torus and `mu_T` is the report flat-constraint Haar refinement. For `d=3`, a constrained layer is a spatial 3-torus time slice; for `d=2`, a 2-plane layer. Under box doubling `S->2S`, take the same fixed density `theta` (`|T'|=theta(2L)^{4-d}=2^{4-d}|T|`); `theta=1` means all parallel layers are constrained.

---

## 2. Theorem 1 - sharp universal bound `N_4(G)/|G|>=8`

**Theorem 1.** Let `G` be a finite group, `|G|=q`, `k=k(G)` the number of conjugacy classes, `z=|Z(G)|`, and `N_d(G)=|Hom(Z^d,G)|`. For `G` nontrivial, `N_4(G)/q>=8`, with equality iff `G` is cyclic of order 2.

**Proof.** For any finite group `H`, a commuting pair in `H` is a choice of conjugacy class and an element of its centralizer up to ... equivalently the number of commuting pairs is
\[
N_2(H)=\sum_{h\in H}|C_H(h)|=q\,k(H).
\]
More generally, splitting the first coordinate gives
\[
N_3(H)=\sum_{h\in H}N_2(C_H(h))
      =|H|\sum_{[h]\in H}k(C_H(h)),
\tag{2.1}
\]
and splitting the first coordinate again,
\[
N_4(G)=\sum_{g\in G}N_3(C_G(g))
     =q\sum_{[g]\in G}\frac{N_3(C_G(g))}{|C_G(g)|}.
\tag{2.2}
\]
(Here `C_G(g)` carries its induced group structure.)

*Case `z>=2`.* Central elements have `C_G(g)=G`. In (2.1), the trivial class contributes `k(G)=k`, each of the `z-1` other central classes contributes `k(C_G(g))=k`, and every noncentral class contributes at least `1` (indeed `>=2`). Hence `N_3(G)/q>=zk`. Every noncentral class contributes at least `1` to the sum in (2.2), and each central class contributes `N_3(G)/q`. Therefore
\[
\frac{N_4(G)}{q}
=z\,\frac{N_3(G)}{q}+\sum_{\substack{[g]\in G\\ g\notin Z(G)}}\frac{N_3(C_G(g))}{|C_G(g)|}
\ge z^2k.
\]
Since `z>=2` and `k>=2` for nontrivial `G`, `z^2k>=8`. Equality forces `z=2,k=2` and no noncentral term. A group with `k=2` has either `G` abelian (then `|G|=k=2`, so `G=Z_2`) or nonabelian with the nonidentity elements forming one conjugacy class of size `q-1`; a class size divides `q` and is at most `q-1`, impossible since `q-1|q` only for `q=2` (abelian). Thus equality forces `G=Z_2`, where `N_4(2)=16=8*2`.

*Case `z=1`.* Then `k>=3` (a nonabelian group has at least three classes; a group with `k=2` is `Z_2`, which has `z=2`). Every nonidentity centralizer `C_G(g)` is a proper nontrivial subgroup, so `k(C_G(g))>=2`. Therefore (2.1) gives `N_3(G)/q >= k+2(k-1)=3k-2`, and every nonidentity class term in (2.2) is at least `2`:
\[
\frac{N_4(G)}{q}
=\frac{N_3(G)}{q}+\sum_{[g]\ne[e]}\frac{N_3(C_G(g))}{|C_G(g)|}
\ge (3k-2)+2(k-1)=5k-4\ge 11>8.
\]
This proves (0.3). ∎

**Corollary.** The full `d=4` flat-constraint separator satisfies `D=15 log(N_4(G)/|G|)>=45 log 2=31.191623...>2/137` for every nontrivial finite group `G`; equality `45 log 2` is attained at `G=Z_2`.

---

## 3. Theorem 2 - layer-dimension defect law and layered nonabelian separators

**Theorem 2.** Fix `G` finite, `q=|G|>=2`, `1<=d<=4`, coarse torus side `L` satisfying `L>=2n_0+4` (even), block factor `b=2^k`, and a fixed-density family `T` of parallel `d`-layers with `|T|=theta L^{4-d}` (for `d=4`, `|T|=1`). Let `mu_T` be the Haar refinement defined in §1. Then:

1. **Exact defect.** With `N_d=N_d(G)=|Hom(Z^d,G)|`,
   \[
   D(S)=16\log Z(S)-\log Z(2S)
       =(16-2^{4-d})\,|T|\,\log\frac{N_d(G)}{|G|}.
   \tag{3.1}
   \]
2. **`(H2)` exact.** At every dyadic step along the tower the Haar-refinement split inequality holds with `(C_A,C_B,Gamma)=(1,1,1)`, hence `(H2)_diag` holds.
3. **`(H1)` fails whenever `D>0`.** If some constrained layer has nonconstant holonomy conjugacy class, then coarse `(H1)` `BP(n_0,varpi_0)` fails for every `varpi_0>0`.
4. **`BP_loc` at `d=4`.** For `d=4` the flat-constraint model satisfies `BP_loc(n_k,1)` with `varepsilon=(n_0/L_0)^4` by the report Lemma D measurability argument (which is valid verbatim for arbitrary finite nonabelian `G`).
5. **Explicit consequences.** For all layers constrained (`theta=1`): `D_{d=2}=12L^2 log k(G)`, `D_{d=3}=14L log(N_3(G)/|G|)>=14L log 4`, `D_{d=4}=15 log(N_4(G)/|G|)>=45 log 2`. In particular, for every nontrivial finite `G` and every `d in {2,3,4}` with `theta>0, L>=8`, `D>2/137`; the model is an `E`-failing separator. For `d=2,3` it is a nonabelian layered pure-link separator (pure-link `G`-valued, gauge invariant, full support on the constraint set); **`BP_loc` for `d=2,3` is not asserted here** and remains OPEN for these layered models.

**Proof.**

*Part 1 (counting and defect).* On a `d`-torus `Lambda_L^d` (`V_d=L^d` sites), flat `G`-connections are in bijection, after fixing a spanning tree to the identity, with `G`-valued holonomies on the `d` coordinate cycles with pairwise commuting images, i.e. with `Hom(Z^d,G)`. Each flat connection has exactly `q` tree-fixing gauge preimages, hence
\[
|\mathcal F_d(L)|=q^{V_d-1}N_d(G).
\tag{3.2}
\]
(For `d=2, L=2`, `q=2,3`, this is checked by brute force in `checks.py` §D: `32` and `243`.) Constraints on distinct parallel layers use disjoint link sets, so the number of coarse configurations satisfying `W_T=1` is
\[
|\mathcal S_T|
=q^{4V-d|T|L^d}\,\bigl(q^{L^d-1}N_d\bigr)^{|T|},
\qquad V=L^4.
\]
Since block products under product Haar on the fine torus are independent uniform coarse links,
\[
Z(S)=E_{\mathrm{Haar}}[W_T(c_b(U))]
=\frac{|\mathcal S_T|}{q^{4V}}
=\left(N_d\,q^{-(d-1)L^d-1}\right)^{|T|}.
\tag{3.3}
\]
At doubled box, `L->2L`, `|T'|=2^{4-d}|T|`, and the same formula gives `Z(2S)=(N_d q^{-(d-1)(2L)^d-1})^{|T'|}`. Therefore
\[
\begin{aligned}
D(S)&=16|T|\bigl(\log N_d-((d-1)L^d+1)\log q\bigr)\\
&\quad-|T'|\bigl(\log N_d-((d-1)(2L)^d+1)\log q\bigr)\\
&=(16-2^{4-d})|T|\log N_d
  +\Bigl[-16|T|((d-1)L^d+1)+|T'|((d-1)(2L)^d+1)\Bigr]\log q\\
&=(16-2^{4-d})|T|\log N_d-(16-2^{4-d})|T|\log q,
\end{aligned}
\]
because `|T'|=2^{4-d}|T|` makes the `L^d` bulk terms cancel (`-16+2^{4-d}2^d=0`) and the constant `log q` coefficient equal to `-(16-2^{4-d})|T|`. This is (3.1).

*Part 2 (`(H2)`).* The coarse constrained law `rho_T propto W_T` is a gauge-invariant probability law on `Lambda_L^4`. Its straight-path Haar refinement is exactly `mu_T`, and along the dyadic tower each level is the straight-path Haar refinement of the previous one. The quoted v7 Thm. 110 / report Lemma C gives `S(n_j,n_{j-1};1,1)` at every step, i.e. `(C_A,C_B,Gamma)=(1,1,1)`.

*Part 3 (`(H1)` failure).* For each constrained layer `y in T`, let `[h_y]` be the simultaneous-conjugacy class of its based holonomy tuple in `Hom(Z^d,G)`. On a flat layer, all based loops give conjugate tuples, so `[h_y]` is a well-defined gauge-invariant label. Fix a coarse cube `V_x` of side `n_0`. Its projection to a layer meets at most `n_0+1` consecutive coordinate values in each coordinate in `I`. Since `L>=2n_0+4`, for every direction `mu in I` there is a value of the other `I`-coordinates outside this window; the coordinate loop in direction `mu` through those values lies entirely outside `V_x` and inside layer `y`. Because the layer is flat, this loop's holonomy determines the class `[h_y]`; hence `[h_y]` is measurable from links outside `V_x` for every translate `x`. If `[h_y]` is nonconstant, any nonconstant function `f` of `[h_y]` is gauge-invariant with `Var_mu(f)>0` but `E^{coarse}_{n_0}(f)=0` (every coarse cube complement determines `f`), so coarse `BP(n_0,varpi_0)` fails for every `varpi_0>0`. This proves Part 3.

*Part 4 (`BP_loc`, `d=4`).* This is report Lemma D repeated verbatim with arbitrary finite `G` (its proof uses only: flatness, `Z` measurable outside every fine cube, local gauge-invariant functions have constant conditional Haar mean on flat connections, and the exact split `S(n_k,n_0;1,1)`). It yields `BP_loc(n_k,1)` with `varepsilon=(n_0/L_0)^4`. (At `n_0=2,L_0=8`, `varepsilon=1/256`.)

*Part 5 (explicit values and positivity).* `N_2(G)=q k(G)`; `k(G)>=2` for `q>=2`, so `N_2/q>=2`. From (2.1), `N_3/q=sum_{[h]}k(C(h))>=k+2(k-1)=3k-2>=4` (since nontrivial centralizers have `k>=2`; for the trivial class `k(C)=k>=2`), with equality at `G=Z_2`. Theorem 1 gives `N_4/q>=8`. Substituting `theta=1` (`|T|=L^{4-d}`) gives (0.2); all `D` exceed `D_*=2/137` with wide margin. ∎

**Certified samples (`L=8`, `theta=1`, all layers constrained):**

| `G` | `|G|` | `N_2` | `N_3` | `N_4` | `D(d=2)` | `D(d=3)` | `D(d=4)` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `S_3` | 6 | 18 | 48 | 126 | 843.734 | 232.898 | 45.668 |
| `Q_8` | 8 | 40 | 176 | 736 | 1236.048 | 346.197 | 67.827 |
| `A_4` | 12 | 48 | 168 | 576 | 1064.674 | 295.574 | 58.068 |
| `2T` | 24 | 168 | 1008 | 5856 | 1494.459 | 418.619 | 82.458 |

All entries are computed exactly by `checks.py` (centralizer formula, matched to brute force for small groups); the `d=4` values reproduce report (`15 log 92=67.826829`, `15 log 244=82.457523`).

---

## 4. Theorem 3 - H1 obstruction in the full flat-layer family

**Theorem 3.** Consider the parallel flat-layer family on the coarse 4-torus where each constrained layer `y` is supported on a gauge-invariant subset `Omega_y` of flat `G`-connections (possibly a union of holonomy conjugacy orbits) and all other links are Haar; let `mu` be the straight-path Haar refinement. If coarse `(H1)` `BP(n_0,varpi_0)` holds for some `varpi_0>0`, then every constrained layer is supported on a single simultaneous-conjugacy orbit `O_y` of `Hom(Z^d,G)` (|O_y|<=|G|), and
\[
D=(16-2^{4-d})\sum_{y\in T}\log\frac{|O_y|}{|G|}\le 0.
\tag{4.1}
\]
If `T` is empty (pure Haar refinement), `D=0`. Hence no model in this flat-layer family satisfies `(H1)+(H2)_diag+BP_loc` together with `D>2/137`; a counterexample to `(H1)+(H2)_diag+BP_loc => E` (if one exists) must be non-flat.

**Proof.** On a flat layer, gauge-invariant functions of the layer's links depend only on the simultaneous conjugacy class of the holonomy tuple (contractible loops are pure gauge). If the support on layer `y` contains two distinct conjugacy orbits, any function distinguishing them is gauge invariant, nonconstant under `mu`, and measurable from links outside every coarse cube by the loop-avoidance argument of Theorem 2 Part 3. Thus its coarse cube error is `E^{coarse}_{n_0}(f)=0` while `Var(f)>0`, contradicting `BP(n_0,varpi_0)`. Hence each `Omega_y` lies in one orbit `O_y`. The number of flat connections on layer `y` with holonomy in `O_y` is `|G|^{L^d-1}|O_y|` (same gauge-fixing count as (3.2), restricted to the orbit), so replacing `N_d` by `|O_y|` in (3.3) gives `Z(S)=prod_y(|O_y||G|^{-(d-1)L^d-1})`; the same bulk cancellation as in Theorem 2 yields `D=(16-2^{4-d}) sum_y log(|O_y|/|G|)`. Since a simultaneous-conjugacy orbit has size `|G|/|C|<=|G|`, each summand is `<=0`. ∎

**Scope note.** Theorem 3 is a sharp structural obstruction for the flat-layer class; it does not prove or refute `(H1)+(H2)_diag+BP_loc => E` in non-flat classes, and does not touch actual finite-`beta` 4D SU(2) Wilson.

---

## 5. Independent verification, inherited constants, and red-team audit

1. **Group counts.** `checks.py` computes `k`, `C_G(g)`, `N_2,N_3,N_4` by the centralizer recursion for `Z_2,Z_3,Z_4,S_3,D_4(ord8),Q_8,A_4,2T,S_4,A_5`; brute-force commuting-tuple enumeration agrees on all seven groups of order `<=12` (and `N_4,Q8=736`, `N_4,2T=5856`, `N_3,S3=48`, `N_4,A5=5820` match prior tables). The sharp minimum `N_4/|G|=8` is attained only at `Z_2`.
2. **Inherited constants audit.** (i) report §2.1 proved `D>=15 log k(G)>=15 log 2=10.397`; report A3 proved `D>=15 log(3/2)=6.082`; both are valid lower bounds but neither is sharp. (ii) report §0.5 states the sharp bound `N_G/|G|>=8`, `D>=45 log 2=31.1916`, but its `REPORT.md` has no proof section; Theorem 1 above supplies a self-contained proof, confirming the constant. (iii) report route-map quoting only `D>=15 log(3/2)` should use `45 log 2` as the sharp universal value; no prior computation is contradicted.
3. **Red-team checks.** (a) `(H2)` for the layered models is *not* inferred from flatness of the coarse torus; it relies only on the quoted Haar-refinement split (v7 Thm. 110) applied to the coarse constrained law; therefore it holds for `d=2,3,4` and any finite `G`, including nonabelian. (b) At `d=4` the mixed `(C_A,C_B)=(1,1)` is exact; no hidden `O(1/n)` constant is needed. (c) The `d=2,3` layered models have *not* been shown to satisfy `BP_loc`; only `(H2)_diag`, `E`-failure and `(H1)`-failure are proved. (d) The defect formula uses the unnormalized constrained Boltzmann weight `W_T` exactly as in earlier working reports; multiplying a weight by an arbitrary constant changes `D` by `15 log c`, so the canonical 0/1 constraint weight is used (the flat constraint is the `beta=infinity` action). (e) All layered witnesses are constrained/singular pure-link measures with no temporal plaquette weights, not finite-`beta` isotropic Wilson Gibbs measures.

---

## 6. Consumer bridge and exact status

- **Consumer use.** (0.1) gives a closed-form class of `E`-failing `(H2)_diag` separators for every nontrivial finite group (nonabelian included) and every layer dimension `d=2,3,4`; (0.3) fixes the sharp universal lower bound `45 log 2` for the standard `d=4` reverse separator; (4.1) proves that no flat-layer model can refute `(H1)+(H2)_diag+BP_loc => E`, directing any remaining search to non-flat coarse laws. For actual finite-`beta` 4D SU(2) Wilson, every cross-wall bridge target (`SC-W*`, `FT-W*`, `(H1)+(H2)_diag+BP_loc => E`, `E`, `BP_loc`) remains untouched and OPEN.

**Exact labels.**
- `PROVED`: Theorem 1 (sharp `N_4(G)/|G|>=8`, equality iff `Z_2`); Theorem 2 (layer-dimension defect law (3.1), exact `(H2)` Haar-refinement constants `(1,1,1)`, `(H1)` failure, `BP_loc` at `d=4`); Theorem 3 (flat-layer `(H1)` obstruction `D<=0`); certified finite-group and flat-count arithmetic in `checks.py`.
- `COUNTEREXAMPLE` (constrained pure-link layered classes only): `(H2)_diag + BP_loc => E` at `d=4` and `(H2)_diag => E` with `(H1)` failing at `d=2,3`; not actual 4D SU(2) Wilson.
- `QUOTE`/`PROVED-CONDITIONAL`: v7 Thm. 110 Haar-refinement split and report Lemmas C-D inputs; actual-Wilson bridges are conditional on their own open Wilson estimates.
- `OPEN`: actual finite-`beta` 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `(H1)+(H2)_diag+BP_loc => E`, `BP_loc` for `d=2,3` layered models, Clay mass gap.

---

## 7. Reproducibility and public submission

`python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic) yields `TOTAL: 120 PASS / 0 FAIL`, exit 0. Public candidate submitted via `release-process/submit_public.py --wave report --slot report` (the integrator owns review/commit/push); no edit to `public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
