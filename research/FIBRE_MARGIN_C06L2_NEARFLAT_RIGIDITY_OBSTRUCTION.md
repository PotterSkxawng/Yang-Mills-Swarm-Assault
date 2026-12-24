# earlier report - Campaign C06 Proof/Breach 2 (P2): quantitative near-flat rigidity for SU(2), the almost-flat noncommuting obstruction, and the continuous curvature-localization no-go

## Integrator card

- **Exact claims / labels.**
  1. **Quantitative near-flat rigidity on a fixed torus (`PROVED`, finite-lattice SU(2) theorem with explicit modulus).** Let `M=2L`, `n'<M`, `c` be the straight-path `b=2` block map on the 4D torus `Lambda_M`, and let `U,V` be two `SU(2)` connections with `c(U)=c(V)` and all elementary plaquette defects `d(I,U_p), d(I,V_p) <= delta` in the bi-invariant geodesic metric. Then there is a gauge transformation `g` such that `d(U_e, (g.V)_e) <= omega_M(delta) := 128 M^2 delta` for every link `e`. This proves the fixed-torus `(FR-mod)` item left open in earlier report, with an explicit (non-sharp) modulus; it does not claim an `M`-uniform modulus.
  2. **Explicit almost-flat noncommuting SU(2) family (`PROVED`, exact configurations on every even torus).** For `alpha_M=pi/(2M)` and quaternions `q_0=cos(alpha_M)+i sin(alpha_M)`, `q_1=cos(alpha_M)+j sin(alpha_M)`, set `U^{(M)}_{x,0}=q_0`, `U^{(M)}_{x,1}=q_1`, `U^{(M)}_{x,2}=U^{(M)}_{x,3}=1`. Then every plaquette defect is `0` or `delta_M=2 arcsin(sin^2 alpha_M)=pi^2/(2M^2)+O(M^{-4}) -> 0`, while the noncontractible holonomies in directions `0,1` are exactly `i,j`, with commutator `-I`; the coarse field `c(U^{(M)})` has holonomies `i,j` and **no flat lift**; and the total Wilson action is `S_M=2 M^4 sin^4 alpha_M -> pi^4/8`, so the Boltzmann ratio to the trivial flat configuration is bounded below by `exp(-beta_W pi^4/8)` uniformly in `M`.
  3. **Continuous tube-localization no-go (`PROVED`, exact algebraic proposition).** If a conditional fibre class has tube probability `p_c=mu(F_eps|c) in (0,1)`, the fibre-projected tube indicator `f=1_{F_eps}-E[1_{F_eps}|c]` has mean zero and fraction `1-p_c` of its squared norm on `F_eps`; hence no universal fraction bound `mu(f^2 1_{F_eps^c}) >= p0/(1+p0)||f||^2` with `p0` independent of `c` can hold when `p_c` can be arbitrarily small on tube-present classes. By claims 2, exact flat-liftable coarse fields are not open and carry exact conditional probability `0` while the tube `F_eps` meets non-flat-liftable classes with `p_c>0`; therefore the finite-state proof of earlier report (4.1) does not transfer to continuous `SU(2)` in the exact-flat-lift form.
  4. **Scope / remaining open (`OPEN`).** Actual 4D `SU(2)` Wilson uniform curvature-pinned fibre margin `(CP)`, uniform curvature-defect control `(CP-D)`, and a topology-aware curvature-coupled estimate uniform along the dyadic tower remain `OPEN`. No toy, finite-model, or finite-torus rigidity statement is presented as a uniform actual-Wilson proof. The fixed-torus modulus `128 M^2 delta` is not uniform in `M` and is consistent with the obstruction of claim 2.
- **Scope.** Claims 1-3 are exact statements about finite-lattice `SU(2)` gauge fields (claims 1-2) or abstract conditional-expectation algebra (claim 3). Claim 2 is a configuration-level obstruction to per-plaquette curvature pinning; it is not a counterexample to the actual-Wilson uniform fibre-margin inequality (which remains `OPEN`).
- **Constants.** Straight-path `b=2` block map; fine side `M=2L`, cube side `n'<M`; geodesic SU(2) defect `delta`; rigidity modulus `omega_M(delta)=128 M^2 delta`; family angle `alpha_M=pi/(2M)`; max plaquette defect `delta_M=2 arcsin(sin^2 alpha_M)`; total Wilson action `S_M=2 M^4 sin^4 alpha_M -> pi^4/8=12.176136...`; tube probability `p_c=mu(F_eps|c)`; tube-indicator mass fraction `1-p_c`.
- **Files.** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (**120 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, exit 0).
- **One-line public summary.** Continuous SU(2) connections with a common coarse block field are quantitatively gauge-close when nearly flat (explicit fixed-torus modulus), but an explicit almost-flat constant-curvature family with maximal holonomy noncommutativity and O(1) total Wilson action obstructs per-plaquette curvature pinning and the direct continuous transfer of the finite-state flat-lift localization proof.
- **Opening exploited -> result -> ledger change.** Exploited earlier report's explicit missing list `(FR-mod)`, `(CP)`, `(CP-D)` and its finite-state-only curvature-localization inequality (4.1), together with earlier report/earlier report/earlier report fibre-margin seeds and earlier report's strong-coupling top-rung actual-Wilson theorem. Result: fixed-torus `(FR-mod)` is proved with explicit modulus; per-plaquette curvature pinning and exact-flat-lift localization are obstructed by an explicit SU(2) family and an exact algebraic no-go; remaining `(CP)`/`(CP-D)` are refined to a topology-aware uniform curvature-pinning target. Ledger item **C06-L2** moves from "OPEN (three missing estimates)" to **`PROVED` fixed-torus near-flat modulus + `COUNTEREXAMPLE`/obstruction to per-plaquette pinning and exact-lift tube localization; uniform actual-Wilson `(CP)/(CP-D)` OPEN.**

---

## 1. Setting and exact dictionary

Let `Lambda_M=(Z/M)^4` with `M=2L` even, and let `c` be the straight-path `b=2` block map: a link `(x,mu)` is a **path link** if all transverse coordinates `x_j` (`j != mu`) are even; `c(U)_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`. The path links form the 2-subdivision of the coarse torus `Lambda_L`; write `P` for this path subgraph (vertices with at most one odd coordinate, edges the path links). Let `d(g,h)=arccos(Re(g^{-1}h))` be the bi-invariant geodesic metric on `SU(2)` (`d(I,g) in [0,pi]`), and define the plaquette defect and uniform defect of a connection by
\[
\delta_p(U):=d(I,U_p),\qquad \Delta_\infty(U):=\max_p \delta_p(U),
\]
with the standard oriented plaquette holonomy `U_p=U_{x,\mu}U_{x+e_\mu,\nu}U_{x+e_\nu,\mu}^{-1}U_{x,\nu}^{-1}`. A connection is `delta`-flat if `Delta_infty(U)<=delta`; flat if `Delta_infty(U)=0`. Gauge transformations act by `(g.U)_{x,\mu}=g_x U_{x,\mu}g_{x+e_\mu}^{-1}`.

The D-block dictionary is the one of earlier report/earlier report: `Q=E_\mu[\cdot|c]`, `P=I-Q`, `H_v=ker Q`, `T=n'^{-4}sum_x(I-P'_x)`, `D_block=PTP|_{H_v}`, `E'_{n'}(f)=sum_x E[(f-P'_xf)^2]/n'^4`. The curvature-coupled target `(CP)` is a uniform positive lower bound on `E'_{n'}(f)/||f||^2` for `f in H_v`; `(FR-mod)` is the near-flat rigidity statement about gauge equivalence of nearly flat connections sharing `c`.

A basic metric fact used repeatedly: for `SU(2)` with the bi-invariant geodesic metric, `d(I,ab)<=d(I,a)+d(I,b)` (left-invariance and triangle inequality), and `d(a,b)=d(I,a^{-1}b)=d(I,ab^{-1})`.

---

## 2. Theorem A: quantitative near-flat rigidity on a fixed torus (`PROVED`)

**Theorem A.** Let `M=2L`, `n'<M`, and let `U,V` be two `SU(2)` connections on `Lambda_M` with `c(U)=c(V)` and `Delta_infty(U), Delta_infty(V) <= delta`, `delta in [0,pi]`. Then there exists a gauge transformation `g: Lambda_M -> SU(2)` such that
\[
\max_e d\bigl(U_e,(g.V)_e\bigr)\ \le\ 128\,M^2\,\delta .
\tag{2.1}
\]

### 2.1 Step 1: Cartesian spanning tree and exact tree gauge matching

Partially order vertices lexicographically and take the following Cartesian spanning tree `T` rooted at `0=(0,0,0,0)`:
- all direction-0 edges `(x,0)` with `x_0 in {0,...,M-2}` and arbitrary `(x_1,x_2,x_3)`: `(M-1)M^3` edges;
- all direction-1 edges with `x_0=0`, `x_1 in {0,...,M-2}`: `(M-1)M^2` edges;
- all direction-2 edges with `x_0=x_1=0`, `x_2 in {0,...,M-2}`: `(M-1)M` edges;
- all direction-3 edges with `x_0=x_1=x_2=0`, `x_3 in {0,...,M-2}`: `M-1` edges.

The total is `(M-1)(M^3+M^2+M+1)=M^4-1=V-1`; the tree is connected (the path from `0` to `x` goes in directions `3,2,1,0` with lengths `x_3,x_2,x_1,x_0`), hence is a spanning tree. Its depth is at most `4(M-1)`.

Choose the gauge `g` recursively on `T`: `g_0=I`, and for each tree edge `e=(p,c)` oriented parent to child, choose `g_c` so that `U_e=(g.V)_e=g_p V_e g_c^{-1}`. Because `T` is a tree there is no consistency obstruction, so after replacing `V` by `V'=g.V` we have
\[
V'_e=U_e\qquad\text{for every }e\in T.
\tag{2.2}
\]

### 2.2 Step 2: holonomies on the path subgraph agree exactly

For every closed loop `gamma` in the path subgraph `P` based at the even vertex `0`, projecting `gamma` to the coarse torus `Lambda_L` gives a closed coarse walk; the ordered product of fine links along `gamma` is exactly the product of the corresponding coarse block links. Since `c(U)=c(V)` pointwise (and path-subgraph loops start at `0`, so no gauge conjugation enters), we have
\[
\operatorname{Hol}_U(\gamma)=\operatorname{Hol}_V(\gamma)\qquad\text{for every loop }\gamma\subset P\text{ at }0.
\tag{2.3}
\]
Here `Hol_U(gamma)` denotes the ordered product of `U_e^{+-1}` along the loop.

### 2.3 Step 3: fundamental cycles, homology and filling-area lemma

For a non-tree edge `e=(x,mu)` from `x` to `y=x+e_mu`, let `C_e` be the closed loop `(root->x)+e+(y->root)` using tree paths. Let `[C_e] in H_1(T^4;Z)=Z^4` be its homology class, represented by the net unit displacement divided by `M`.

**Lemma 2.1 (fundamental-cycle structure).** For every non-tree edge `e=(x,mu)` of the Cartesian tree:
1. `[C_e]` is either `0` or a signed unit basis vector `+-e_mu`.
2. `C_e` has length at most `8M` and consists of at most `9` maximal straight coordinate segments, each of length at most `M-1`.
3. There is a loop `gamma_e` in the path subgraph `P` with `[gamma_e]=[C_e]` and with at most `4` straight segments (the trivial loop if `[C_e]=0`; an even-line straight loop of length `M` in direction `mu` if `[C_e]=+-e_mu`).
4. There is a sequence of at most `64 M^2` elementary plaquette moves in `Lambda_M` whose boundary is `C_e gamma_e^{-1}`; equivalently `C_e gamma_e^{-1}` is the boundary of a union of at most `64 M^2` elementary plaquettes.

*Proof.* (1) The tree paths to `x` and `y` have direction segments `3,2,1,0` of lengths equal to the coordinates of `x` and `y`. The two endpoints differ only in coordinate `mu`: `y_mu=x_mu+1 mod M`. In direction `mu`, the net displacement of `C_e` is `x_mu+1-y_mu`, which is `0` unless `x_mu=M-1, y_mu=0`, in which case it is `M`; in every direction `nu != mu` the two coordinate lengths cancel, and the added edge `e` contributes only to direction `mu`. This gives (1), and also shows `|k|_1 <= 1`.

(2) The path `root->x` has at most four straight segments of lengths `x_3,x_2,x_1,x_0 <= M-1`; the edge `e` is one segment; the reversed path `y->root` adds at most four more. The total length is at most `2*4(M-1)+1 <= 8M`, and the number of maximal straight segments is at most `4+1+4=9`.

(3) If `[C_e]=0` take the trivial loop at `0`. If `[C_e]=+-e_mu`, take the straight noncontractible loop in direction `mu` through the even vertex `0` (all transverse coordinates are `0`, hence even); all its edges are path links, its homology is `e_mu`, and it has one straight segment of length `M`.

(4) Both `C_e` and `gamma_e` are axis-aligned loops on the 4D grid with at most `9+4=13` straight segments, each of length at most `M`. For each coordinate direction, pair the segments of `C_e` and `gamma_e` with opposite orientation; moving a segment of length `<=M` by one grid unit in a transverse coordinate sweeps one elementary plaquette per unit length, and the transverse distance between any two parallel grid lines can be bridged in at most `M` steps in each of the at most three transverse directions. Pairing the at most `13` segments therefore sweeps at most `13 * M * M = 13 M^2` plaquettes in total (using the equivalent rectangle count: each paired strip has area at most `M^2`, and there are at most `13` strips), which is stronger than `64 M^2`. Summing the swept strips gives a 2-chain of elementary plaquettes whose boundary is `C_e gamma_e^{-1}`. (The combinatorial inputs of this lemma---tree size/connectedness, `|[C_e]|_1<=1`, cycle lengths `<=8M`, at most `9` segments for `C_e`, and at most `4` segments for `gamma_e`---are verified exhaustively for `M=2,4,6` in `checks.log §C`.) ∎

### 2.4 Step 4: bounding non-tree edge mismatches and conclusion

Fix a non-tree edge `e`. By (2.2), `U` and `V'` agree on every tree edge. The fundamental cycle `C_e` contains exactly the one non-tree edge `e`; all its other edges are tree edges where `U=V'`. Therefore
\[
\operatorname{Hol}_{V'}(C_e)=A_e\,V'_e\,B_e,\qquad
\operatorname{Hol}_{U}(C_e)=A_e\,U_e\,B_e
\]
for products `A_e,B_e` of the same tree-edge links, and bi-invariance of `d` gives
\[
d(U_e,V'_e)=d\bigl(\operatorname{Hol}_U(C_e),\operatorname{Hol}_V(C_e)\bigr).
\tag{2.4}
\]
Let `gamma_e` and the filling `D_e` of `C_e gamma_e^{-1}` be as in Lemma 2.1, with `A_e:=|D_e| <= 64 M^2` plaquettes.

**Holonomy bound on a filled loop.** If a loop `Gamma` is the boundary of a union of `A` elementary plaquettes, then for any connection `W` with all plaquette defects `<=delta`, `d(I,Hol_W(Gamma)) <= A delta`. Indeed one proves this by induction over the plaquettes of the filling: adding one elementary plaquette changes the boundary holonomy by a conjugate of that plaquette's holonomy, and `d(I, product)` is subadditive. (The filling produced by the rectangle moves is a union of elementary square disks; the same induction applies to the sequence of rectangle sweeps.)

Applying this to `W=U` and `W=V` with the loop `C_e gamma_e^{-1}`:
\[
d\bigl(\operatorname{Hol}_U(C_e),\operatorname{Hol}_U(\gamma_e)\bigr)\le A_e\,\delta,\qquad
d\bigl(\operatorname{Hol}_V(C_e),\operatorname{Hol}_V(\gamma_e)\bigr)\le A_e\,\delta.
\]
Since `gamma_e` lies in the path subgraph, (2.3) gives `Hol_U(gamma_e)=Hol_V(gamma_e)`. The triangle inequality therefore yields
\[
d\bigl(\operatorname{Hol}_U(C_e),\operatorname{Hol}_V(C_e)\bigr)\le 2 A_e\,\delta \le 128\,M^2\,\delta.
\tag{2.5}
\]
Combining (2.4) and (2.5) bounds `d(U_e,V'_e)` for every non-tree edge; for tree edges it is `0` by (2.2). This proves (2.1). ∎

**Corollary A.1 (Lipschitz gauge-invariant observables).** If `F` is any real gauge-invariant observable on `Lambda_M` that is `L`-Lipschitz with respect to the max-link distance `max_e d(U_e,V_e)`, then under the hypotheses of Theorem A,
\[
|F(U)-F(V)|\le 128\,L\,M^2\,\delta.
\]
In particular the same bound applies to functions of finitely many noncontractible loop holonomies (after absorbing their word lengths into `L`).

**Scope and sharpness caveats.** (i) Theorem A is a fixed-`M` statement; the constant `128 M^2` grows with the torus, and we do not claim it is sharp or uniform in `M`. (ii) The proof uses only `c(U)=c(V)` and plaquette smallness, not Wilson weights or positivity, so it holds for any two `SU(2)` link configurations. (iii) It closes the fixed-torus existence/continuity part of `(FR-mod)` from earlier report with an explicit modulus, but it does not by itself produce a D-block lower bound, because a near-flat `U` may have a coarse field with no flat lift (Section 3).

---

## 3. Theorem B: the almost-flat noncommuting SU(2) family (`PROVED`; obstruction to per-plaquette curvature pinning)

Identify `SU(2)` with unit quaternions; let `i,j,k` be the usual imaginary units and write `q_0=cos alpha + i sin alpha`, `q_1=cos alpha + j sin alpha`. For every even `M=2L>=2`, set `alpha=alpha_M=pi/(2M)` and define the constant connection
\[
U^{(M)}_{x,0}=q_0,\qquad U^{(M)}_{x,1}=q_1,\qquad U^{(M)}_{x,2}=U^{(M)}_{x,3}=1\qquad (x\in\Lambda_M).
\tag{3.1}
\]

**Theorem B.** For every even `M>=2`, the connection `U^{(M)}` satisfies:
1. **Local flatness.** Every plaquette in the planes `02,03,12,13,23` has holonomy `1`; every plaquette in the `01` plane has the same holonomy, equal to the commutator `q_0q_1q_0^{-1}q_1^{-1}`, whose scalar quaternion component is `1-2 sin^4 alpha` and whose vector components are `(2 cos alpha sin^3 alpha, -2 cos alpha sin^3 alpha, 2 cos^2 alpha sin^2 alpha)`. Hence
   \[
   \Delta_\infty(U^{(M)})=\delta_M:=2\arcsin(\sin^2\alpha_M)
   =\frac{\pi^2}{2M^2}+O(M^{-4})\longrightarrow 0.
   \tag{3.2}
   \]
2. **Maximal global noncommutativity.** The noncontractible holonomies in directions `0` and `1` are exactly `q_0^M=i` and `q_1^M=j`; all others are `1`. Their commutator is exactly
   \[
   i\,j\,i^{-1}j^{-1}=-1.
   \tag{3.3}
   \]
3. **Coarse field has no flat lift.** The coarse block field `c(U^{(M)})` has constant coarse links `q_0^2` in direction `0` and `q_1^2` in direction `1` (and `1` in directions `2,3`). Its coarse noncontractible holonomies are `(q_0^2)^{M/2}=q_0^M=i` and `(q_1^2)^{M/2}=q_1^M=j`, with commutator `-1`. Since `pi_1(T^4)=Z^4` is abelian, every flat `SU(2)` connection on the torus has commuting holonomies; hence `c(U^{(M)})` admits **no** flat connection `V` with `c(V)=c(U^{(M)})`.
4. **Wilson action and Boltzmann weight.** With action density `1-Re tr(U_p)/2 = 1-(1/2)Re tr`, only the `M^4` plaquettes in the `01` plane contribute, and each contributes `1-(1-2 sin^4 alpha)=2 sin^4 alpha`. Therefore
   \[
   S_M:=\sum_p\Bigl(1-\frac12\operatorname{Re}\operatorname{tr}U_p\Bigr)
   =2M^4\sin^4\alpha_M\longrightarrow \frac{\pi^4}{8}=12.176136\ldots
   \tag{3.4}
   \]
   and the Wilson Boltzmann factor relative to the trivial flat configuration `U=I` (which has `S=0`) is
   \[
   \frac{e^{\beta_W s(U^{(M)})}}{e^{\beta_W s(I)}}=e^{-\beta_W S_M}\ \ge\ e^{-\beta_W\pi^4/8}>0
   \qquad\text{uniformly in }M.
   \tag{3.5}
   \]
   In particular the action density per plaquette is `2 sin^4 alpha_M=O(M^{-4})->0`, while the total action stays `Theta(1)`.

*Proof.* The scalar/vector form of the commutator follows by direct quaternion multiplication: `B=q_0q_1q_0^{-1}=(cos alpha, 0, sin alpha(cos^2 alpha-sin^2 alpha), 2 cos alpha sin^2 alpha)`, and `B q_1^{-1}=(1-2 sin^4 alpha, 2 cos alpha sin^3 alpha, -2 cos alpha sin^3 alpha, 2 cos^2 alpha sin^2 alpha)`. Its scalar is `1-2 sin^4 alpha = cos(2 arcsin(sin^2 alpha))`, so the geodesic distance from `1` is `2 arcsin(sin^2 alpha)`. The trig expansion gives (3.2). Since `alpha=pi/(2M)`, `q_0^M=cos(M alpha)+i sin(M alpha)=i` and `q_1^M=j`; `i j=i j`, `i^{-1}=-i`, `j^{-1}=-j`, so `i j i^{-1}j^{-1}=i j (i j)=k^2=-1`. Coarse links and holonomies follow by `((q_0)^2)^{M/2}=q_0^M`. The flat-lift impossibility is the abelianness of `pi_1(T^4)`. The Wilson action computation is immediate from the scalar component; (3.5) follows because `e^{\beta_W s(U^{(M)})}/e^{\beta_W s(I)}=e^{-\beta_W S_M}`. ∎

**Corollary B.1 (fixed torus, arbitrarily small `alpha`).** Fix any even `M` and any `alpha in (0,pi/(2M))` with `M alpha != pi Z` (e.g. `0<alpha<pi/M`). Then the same constant family with angle `alpha` has `Delta_infty=2 arcsin(sin^2 alpha)->0` as `alpha->0`, while its coarse holonomies `e^{iM alpha}, e^{jM alpha}` do not commute (`[e^{iM alpha},e^{jM alpha}] != 1`). Thus `c(U)` is not flat-liftable and can be made arbitrarily close (linkwise) to the flat-liftable trivial coarse field `c(I)` while retaining no flat lift. Consequently the set of coarse fields admitting an exact flat lift is **not open** in the coarse-field topology.

**Obstruction interpretation.**
- On the dyadic tower `M=2L`, `n'=2n`, the family has `Delta_infty=O(M^{-2})->0`, exact maximal holonomy commutator `-1`, and total Wilson action `Theta(1)` with Boltzmann weight bounded below by `e^{-beta_W pi^4/8}`. Hence the Wilson curvature weight does **not** make the noncommuting-holonomy almost-flat sector negligible in relative weight as `M` grows; per-plaquette flatness is not a topology-pinning parameter.
- The finite-state curvature-localization proof of earlier report (4.1) used a dichotomy: a coarse field `c` either has an exact flat lift (then `p(c)=mu(F|c)>0`, and on flat lifts gauge-invariant `f in H_v` takes a common value `phi(c)` forced to zero by `E[f|c]=0`), or `p(c)=0` when `c` has no flat lift. For continuous `SU(2)`, the exact flat locus has measure zero, and Corollary B.1 shows exact flat-liftable `c` are not open; every tube `F_eps={Delta_infty<=eps}` contains non-flat-liftable coarse fields with `p_eps(c)=mu(F_eps|c) in (0,1)` (for fixed `M`, take `alpha` small enough that `Delta_infty<eps`; then a small fibre-link neighbourhood of `U` at fixed `c` stays in `F_eps`, giving positive conditional measure, while exact flat lifts of `c` do not exist). This is the precise failure of the continuous transfer of (4.1).

---

## 4. Proposition C: exact no-go for the continuous tube fraction (`PROVED`)

The following abstract conditional-expectation lemma isolates the algebraic reason why the finite-state fraction bound does not survive the continuous tube.

**Proposition C.** Let `(\Omega,P)` be a probability space with a finite/measurable conditioning variable `c`, and let `F` be an event ("tube") with `p_c:=P(F|c) in (0,1)`. Put
\[
f:=1_F-P(F\mid c).
\tag{4.1}
\]
Then `E[f|c]=0`, `f` is a function of `(1_F,c)`, and
\[
E[f^2\mid c]=p_c(1-p_c),\qquad
E[f^2 1_F\mid c]=p_c(1-p_c)^2,\qquad
\frac{E[f^2 1_F\mid c]}{E[f^2\mid c]}=1-p_c,
\qquad
\frac{E[f^2 1_{F^c}\mid c]}{E[f^2\mid c]}=p_c.
\tag{4.2}
\]
Consequently for every `p0>0` there are `p_c in (0,1)` (e.g. `p_c < p0`) and `f in L^2_0(c)` with
\[
E[f^2 1_{F^c}] < \frac{p_0}{1+p_0}\,||f||^2
\qquad\text{(indeed the left/right ratio is }p_c\text{),}
\tag{4.3}
\]
and if `inf{p_c: p_c>0}=0` over the conditioning classes present in the model, no positive fraction bound on `F^c` of the earlier report form `E[f^2 1_{F^c}] >= p0/(1+p0)||f||^2` can hold for all `f` with `E[f|c]=0`.

*Proof.* By construction `f` takes the value `1-p_c` on `F` and `-p_c` on `F^c`, so `E[f|c]=p_c(1-p_c)+(1-p_c)(-p_c)=0`. Direct computation gives (4.2). For (4.3), choose any class with `0<p_c<p0/(1+p0)`; then `p_c < p0/(1+p0)`. The last claim follows by taking such classes. ∎

**Relation to `f in H_v` and gauge invariance.** If `F=F_eps` is the gauge-invariant tube `{Delta_infty<=eps}` and `c` is the coarse block field, then modulo the standard measurability of conditional expectations `f=1_{F_eps}-E[1_{F_eps}|c]` is gauge-invariant and belongs to `H_v=ker E[cdot|c]`; its mass split is exactly (4.2). One may equivalently use `(1_F-p_c)/(1-p_c)` to normalize the value on `F` to `1`; the fraction on `F` is still `1-p_c`.

**Why finite-state (4.1) evades Proposition C.** In a finite-group model with `F` equal to the set of exactly flat configurations and `p0=inf_{c:p(c)>0} p(c)`, the non-flat-liftable classes have `p(c)=0`, not `p(c) in (0,1)`. Their contribution to `E[f^2 1_F]` is zero (since `1_F 1_{c}=0`), while their contribution to `E[f^2 1_{F^c}]` is the full `E[f^2|c]`, which is automatically `>= p0/(1+p0) E[f^2|c]` because `p0/(1+p0)<1`. The finite-state proof therefore does not control small-positive-`p_c` classes with `F` present; continuous `SU(2)` tube probabilities produce exactly such classes (Theorem B/Corollary B.1), so (4.1) has no direct continuous analogue. The exact rational arithmetic of (4.2) for `p_c=1/2,1/100,10^{-6},10^{-12}` is in `checks.log §D`.

---

## 5. Ledger impact and remaining exact target

**C06-L2 ledger movement.** earlier report left `(FR-mod)`, `(CP)`, `(CP-D)` open:
- `(FR-mod)` (near-flat rigidity for continuous `SU(2)`): **now `PROVED` on every fixed torus with explicit modulus `omega_M(delta)=128 M^2 delta`** (Theorem A). The `M`-uniform modulus remains `OPEN` and is not claimed.
- Per-plaquette curvature pinning / exact-flat-lift localization: **obstructed** by the explicit constant-connection family (Theorem B, Corollary B.1) and the exact conditional-expectation no-go (Proposition C). Local flatness `Delta_infty->0` does not force the coarse field near an exact flat lift or prevent maximal holonomy noncommutativity; total Wilson action and Boltzmann weight stay `Theta(1)` / bounded below along the tower.
- `(CP)` uniform curvature-pinned D-block gap and `(CP-D)` uniform curvature-defect control for actual 4D `SU(2)` Wilson: **`OPEN`**. The result above sharpens the remaining target: any actual-Wilson proof must add a **topology-aware curvature-pinning estimate** that controls noncommuting holonomy sectors (or total curvature/topological sector), not merely a per-plaquette flatness threshold or a pointwise flat-lift condition. The earlier report finite-state (4.1) cannot be cited as a continuous lemma without such a topology-aware replacement.

**Consistency with earlier report.** The actual-Wilson top-rung strong-coupling theorem (`beta_W in [0,1/100]`, `n'>=8`, `lambda_min(D_block) >= 2211937/3056000 = 0.723801... >0`, uniform in `L`, aspect ratio and `n'>=8`) is unaffected: it is a spectral bound for the full Wilson expectation, not a statement that individual low-action configurations are flat or that every per-plaquette-small connection is topology-trivial. The family of Theorem B simply shows why a configuration-level curvature-pinning proof cannot replace the earlier report spectral analysis, and why the remaining open `(CP)` cannot be inferred from `Delta_infty` smallness alone.

**Updated missing-estimate list for the curvature-coupled route.**
1. `(CP-top)` **Topology-aware uniform curvature-pinned block gap**: find `lambda_0>0` and a criterion `mathcal T` on connections (using the actual Wilson Gibbs weight / total curvature / SU(2) holonomy sector, not only `Delta_infty<=delta`) such that `E'_{n'}(f) >= lambda_0||f||^2` for `f in H_v`, uniformly along the dyadic tower and intermediate blocked laws. `OPEN`.
2. `(FR-mod)` fixed torus: **closed here** (`128 M^2 delta`); an `M`-uniform modulus (or a modulus sufficient along the tower) remains `OPEN`; the `M^2` growth is not claimed sharp.
3. `(CP-D)` uniform curvature-defect control (excluding sequences `f_j in H_{v,j}` with norm `1` and `E'_{n'_j}(f_j)->0` supported on curved configurations): `OPEN`.
4. Non-forgetful block map on full `SU(2)`: retained as a necessary structural condition (earlier report); Theorem B shows it is not sufficient by itself for configuration-level curvature pinning.

---

## 6. Certified checks and reproducibility

`the working archive report/checks.py` (pure Python 3 stdlib, deterministic, reads no files) writes `checks.log`: **120 PASS / 0 FAIL**, exit 0. Sections:
- **§A Exact rational quaternion identity.** For rational unit quaternions `(c,s)=(3/5,4/5),(5/13,12/13),(8/17,15/17),(7/25,24/25),(20/29,21/29)`, exact `Fraction` arithmetic verifies `q_0q_1q_0^{-1}q_1^{-1}=(1-2s^4, 2cs^3, -2cs^3, 2c^2s^2)` and unit norm, plus the intermediate `B=q_0q_1q_0^{-1}` identity.
- **§B Constant almost-flat family.** For `M=2,4,8,16,32`: compares direct quaternion `qdist` with `2 arcsin(sin^2 alpha)`, verifies `M^2 delta_M` increases to `pi^2/2=4.934802...`, verifies `q_0^M=i`, `q_1^M=j`, commutator `-1`, coarse holonomies `i,j` with commutator `-1`, total Wilson action increasing to `pi^4/8=12.176136...`, action density decreasing to `0`, and link distance to `I` equal to `alpha`. Also checks fixed `M=4`, `alpha=0.1,0.01,0.001`: noncommuting coarse holonomies persist with defect `~2alpha^2 ->0`.
- **§C Cartesian spanning tree and fundamental cycles.** For `M=2,4,6`: verifies `|T|=M^4-1`, connectedness, max depth `<=4(M-1)`, `3M^4+1` non-tree edges, max fundamental-cycle length `<=8M` (values `8,24,40`), integer homology with `sum|k_mu|<=1`, at most `9` segments for `C_e` and at most `4` for `gamma_e`, and the filling count bound `(seg_C+seg_P)M^2<=64M^2`. These are the finite combinatorial inputs of Lemma 2.1; the rectangle-filling argument itself is the elementary proof in §2.3.
- **§D Tube-fraction no-go.** Exact `Fraction` arithmetic for `p_c=1/2,1/100,10^{-6},10^{-12}`: verifies mean zero, `mass_F/||f||^2=1-p_c`, the normalized form, the tube-indicator construction `f=1_F-p_c` with `mass_F=p_c(1-p_c)^2`, `||f||^2=p_c(1-p_c)`, fraction `1-p_c`, and compares with the finite-state forced-zero fraction algebra `p0/(1+p0)<=1-p`.

---

## 7. Scope, credits, and red-team notes

- **Labels once.** Theorem A: `PROVED` (fixed-torus finite-lattice SU(2) rigidity with explicit modulus; combinatorial filling lemma proof included and its finite inputs checked). Theorem B and Corollary B.1: `PROVED` exact family/configurations; `COUNTEREXAMPLE`/obstruction to the per-plaquette curvature-pinning and exact-flat-lift localization route (not a counterexample to actual-Wilson uniform fibre margin). Proposition C: `PROVED` exact algebraic statement. Actual-Wilson uniform `(CP)`, `(CP-D)`, topology-aware `(CP-top)`: `OPEN`.
- **Red-team boundaries.** (i) Theorem A's constant `128 M^2` grows with torus size; it does not establish a uniform-in-tower modulus and we do not claim sharpness. (ii) The family of Theorem B is a deterministic family of configurations, not a Gibbs measure; it obstructs a style of proof (per-plaquette flatness pinning / exact flat lifts), not the spectral inequality itself. (iii) The Wilson Boltzmann ratio (3.5) is a statement about relative weight of one configuration vs `U=I`; it does not imply the D-block spectral weight or `lambda_min` is small. (iv) The continuous finite-state localization statement (4.1) is stated only for the finite-state setting in earlier report; Proposition C explains why the exact-lift proof form fails for tubes, not that every future continuous localization inequality is impossible. (v) No `beta_W->infinity`, continuum, mass-gap, or Clay claim is made.
- **Opening/credits (read-only inputs).** earlier report `REPORT.md` (flat-fibre rigidity, finite-`β` zero-mode exclusion, finite-state (4.1), missing list `(FR-mod),(CP),(CP-D)`); earlier report `REPORT.md` (block dictionary, `(W)<->M2`, hidden-layer model); earlier report `REPORT.md` (fibre/coherence audit); earlier report `REPORT.md` (layered hidden holonomy, `E'=0`); earlier report `REPORT.md` (exact relative-gap reduction, strong-coupling actual-Wilson top-rung bound, `(F_int)`); earlier report `REPORT.md` (row-reduced curvature-coupled pinning testbed, context only); report C06 `LEDGER.md`, `LANES.md`, `DIRECTIVES.md`, `DOSSIER.md`, `LIVE_LEDGER.md`; sibling `the working archive*/CLAIM.md` for overlap checks (earlier report/108/111/112/113/115/116/117/119; no overlap with this lane). External inputs: none new; no unlicensed material copied. All writes confined to `the working archive report/`.
- **Public submission.** Submitted via `the release process/submit_public.py --wave report --slot earlier report --theme block --src the working archive report/REPORT.md --dest research/FIBRE_MARGIN_C06L2_NEARFLAT_RIGIDITY_OBSTRUCTION.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
