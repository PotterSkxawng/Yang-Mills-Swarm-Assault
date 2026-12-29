# Sharp global BP_loc constant for the sign-character latent-tau layered model: `varpi = 1 + 2/n'`

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class, sign character; all legal geometries `b=2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M=b L0`, `n'=b n0 >= 4`, `0 < m < 1`): for every real gauge-invariant local function `f` supported in a box of side `<= M/2` in the latent-`tau` layered sign-character measure,
     \[
     E_{n'}(f) \;\ge\; \Bigl(1+\frac{2}{n'}\Bigr)\operatorname{Var}_\mu(f),
     \]
     i.e. `BP_loc(n', 1+2/n')` holds with contraction exponent `(1+2/n')(n0/L0)^4`. In particular `BP_loc(n',1)` holds; the previously OPEN statement `BP_loc(n',1-m^4)` is true but not sharp, and the valid uniform rate `1-m^2 Lambda^2` (`Lambda=1`) is also not sharp.
  2. `PROVED` (same class, sharpness): the constant `1+2/n'` is attained by the single-plaquette character `f = chi_p` (any coordinate plane, support inside a box of side `<= M/2`), which has `Var_mu(f)=1`, `E_{n'}(f)/Var_mu(f) = (n+2)/n = 1+2/n'`, and `P_x f = 0` for every cube anchor `x` meeting the plaquette. Hence no `varpi > 1+2/n'` holds in the gauge-invariant class. At `m=1/2, n'=4`: sharp `varpi = 3/2`, versus the true-but-weak `15/16` (`1-m^4`) and `3/4` (`1-m^2`).
  3. `PROVED` (combinatorial core): for every nonempty gauge-invariant monomial `chi_A` (Eulerian link set `A`) in a box of side `<= M/2`, the cube-neighborhood excess satisfies `|X(A)| - R(A) >= (n'+2)(n')^3` where `R(A) = sum_x ||P_x chi_A||^2` over matched cubes; equality holds exactly for a single plaquette (`|X|=(n+2)n^3`, `R=0`). A companion exact identity gives `|X(A)| - |M(A)| >= n^4` for arbitrary product-Haar modes and `|X(A)|-|M(A)| >= (n+2)n^3` for cycles with `n >= 4`.
  4. `COUNTEREXAMPLE / ERRATUM` (exact arithmetic, numerical side note): the thin-rectangle support in the earlier phase-constants report (two parallel direction-1 segments of length `n'` separated by one transverse link) is not gauge invariant (it omits the two transverse connector links). Its quotient `549/256 = 2.14453125` is the quotient of that non-gauge monomial (`|X|=560`, matched cubes `80`). The closed thin-rectangle gauge loop has `|X|=624`, matched cubes `16`, and quotient `(156-rho_240)/64 > 155/64 = 2.421875 > 3/2`. The earlier conclusion that this loop does not refute `BP_loc` survives; its stated support/Var identification is corrected.
  5. `OPEN`: actual finite-`beta` 4D SU(2) Wilson `(H1)`, `BP`, `BP_loc`, `(H2)` and the exact general-class-function sharp constant remain outside this theorem; no actual-Wilson statement is claimed.
- **Scope.** Full-support latent-`tau` layered pure-link measures on `Lambda_M^4` with a sign character and independent time layers (no temporal plaquettes); arbitrary real gauge-invariant local `f` supported in a box of side `<= M/2`; exact finite-dimensional operator/combinatorial proof plus exact rational verification. Not actual finite-`beta` 4D SU(2) Wilson.
- **Constants.** Sharp global rate `varpi = 1+2/n'` (`3/2` at `n'=4`); sharp `E/Var` for a single plaquette `(n+2)/n`; single-plaquette neighborhood `(n+2)n^3`; thin closed rectangle `N=624`, matched `16`, `Q(1)=155/64`, `Q(2/5)=389/160`; non-gauge two-segment monomial `N=560`, matched `80`, `Q=549/256`; legal minimum `n'=4`, `K=240`.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, standalone), `checks.log` (`281048 PASS / 0 FAIL`, exit 0), `explore.py` (combinatorial helper used in development).
- **One-line public summary.** The sign-character latent-`tau` layered separator model has the sharp global `BP_loc` constant `1+2/n'` (attained by a single plaquette), closing the open global sharpness/`1-m^4` leaf and improving the valid `1-m^2` rate; the thin-rectangle arithmetic in the earlier phase-constants report is corrected to a closed-loop calculation.
- **Opening exploited.** The exact latent-posterior phase formula and valid `BP_loc(n',1-m^2)` theorem of the layered phase-selection/separator work, together with its explicitly OPEN leaf: whether the global `BP_loc` rate `1-m^4` survives and what the sharp global spectral constant is (the per-cube bound `m^2` did not use cube-multiplicity counting).
- **Ledger item moved.** Class-layer global `BP_loc` rate/sharp constant, sub-item of the ledger item "Actual-Wilson `(H1)` all tori, `BP(n0,varpi)`, and `BP_loc` margins": global sharp constant changed from `OPEN` to `PROVED` with exact value `1+2/n'`; `BP_loc(n',1-m^4)` and `BP_loc(n',1-m^2)` become true non-sharp corollaries; actual-Wilson targets remain `OPEN`.

---

## 1. Setting and inherited exact cube formula

Fix a finite group (or `G=Z2`) with a nontrivial sign character `chi: G -> {+1,-1}` and set `g=chi` (`Gmax=1`, `v=1`). Fix legal geometry `b=2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M=b L0`, `n'=b n0`; then `n' >= 4`, `n' < M/2`, and `K = M^2 - n'^2 >= 16^2 - 4^2 = 240`. Fix `0 < m < 1`. On the 4D torus `Lambda_M^4` with coordinates `(t,x_1,x_2,x_3)` (time `t`, direction-1 line coordinate `x_1`, transverse `x_2,x_3`):

- direction-1 lines are indexed by `y=(t,x_2,x_3)`; each carries `M` links with holonomy `sigma_y = chi(product of links on the line)`.
- each time slice `t` is independent: draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw `sigma_{y,t}` for its `M^2` lines independently with `P(sigma|tau_t) = (1+tau_t m sigma)/2`; conditional on `sigma_{y,t}`, draw the `M` links on that line i.i.d. Haar subject to product `sigma_{y,t}`.
- all other spatial links and all temporal links are i.i.d. Haar; there are no temporal plaquettes.

This is the full-support sign-character latent-`tau` layered measure `mu` of the phase-selection/separator work. Every real `f` supported in a box `B` of side `<= M/2` has `mu|_B =` product Haar: each direction-1 line meets `B` in at most `side(B) <= M/2 < M` links, a proper subset independent of the full line product, and lines are conditionally independent given `tau_t`, whose mixture keeps proper subsets product Haar. In particular the product-Haar monomials `chi_A = prod_{ell in A} chi(ell)`, indexed by link subsets `A` of `B`, are orthonormal under `mu`, and for `f = sum_A c_A chi_A` we have `Var_mu(f) = ||f||^2_mu = sum_{A != empty} |c_A|^2` for mean-zero `f` (and adding the constant term does not change `Var` or `E_{n'}`).

For a cube anchor `x in Z_M^4`, let `V_x` be the set of links whose tail lies in `[x_j, x_j+n-1]` for all four coordinates (`n'^4` links per cube; every fixed link lies in exactly `n'^4` cubes). Let `P_x` be the conditional expectation `E_mu[. | links outside V_x]`; it is an orthogonal projection in `L^2(mu)`.

Let `H_t(x)` be the `n'^2` direction-1 lines hit by `V_x` in time slice `t` (`n'` such slices), and `K_t` the `K=M^2-n'^2` non-hit lines of that slice. Write `sigma_ell = P_ell D_ell` for a hit line `ell`, with `P_ell` the product of its `n'` inside links and `D_ell` the product of its `M-n'` exterior links, and define
\[
Z_{t,\pm} = \prod_{\ell \in K_t}\bigl(1 \pm m\,\chi(\sigma_\ell)\bigr),\qquad
\delta_t = \frac{Z_{t,+}-Z_{t,-}}{Z_{t,+}+Z_{t,-}} \in [-1,1],\qquad
\rho_K := E_\mu[\delta_t^2] \in [m^2,1].
\]
Here `0 < rho_K <= 1`; `delta_t` is the exterior posterior bias `E[tau_t | exterior non-hit lines]`.

**Cube formula (inherited; exact posterior-parity computation).** For a product-Haar monomial `chi_A` supported in `B`:

- If `A cap V_x = empty`, then `P_x chi_A = chi_A`.
- If `A cap V_x != empty`, then `P_x chi_A = 0` unless, for each touched time slice `t`, the inside links `A cap V_x` consist exactly of the full `n'`-link inside segments on a subset `S_t subset H_t(x)` of hit lines, with no other links inside `V_x`. In that case, with `S = union_t S_t != empty`,
  \[
  P_x\chi_A = m^{|S|}\Bigl(\prod_{t:\,|S_t|\ {\rm odd}} \delta_t\Bigr)
  \Bigl(\prod_{\ell\in S}\chi(D_\ell)\Bigr)\,\chi_{A\setminus V_x},
  \tag{1.1}
  \]
  and
  \[
  \|P_x\chi_A\|_\mu^2 = q_x(A) := m^{2|S|}\,\rho_K^{\,o(A,x)},
  \qquad o(A,x):=\#\{t: |S_t|\ {\rm odd}\}.
  \tag{1.2}
  \]

*Proof of norm formula (1.2).* The link pairs on different time slices are independent; on each touched slice `E[delta_t^2]=rho_K` and `|delta_t|<=1`; on the exterior segments `D_ell` of hit lines and on proper subsets of non-hit lines lying in `B\setminus V_x`, the signs are i.i.d. fair and independent of the full line products entering `delta_t` (because `B` meets every line in a proper subset, as `side(B) <= M/2 < M`). `chi_{A\setminus V_x}` is `+-1`, so its square is 1, and `delta_t` factors are independent across time slices; hence (1.2). This is the exact phase posterior computation of the earlier report, with the formula specialized to sign characters. In particular, since `|S| >= 1` and `rho_K <= 1`,
\[
0 < q_x(A) \le m^2 < 1
\tag{1.3}
\]
whenever `P_x chi_A != 0` and `A cap V_x != empty`.

**Orthogonality of images.** If `chi_A, chi_{A'}` are distinct product-Haar monomials supported in `B`, both meet `V_x`, and `P_x chi_A, P_x chi_{A'}` are nonzero with inside full-line sets `S, S'`, then
\[
\langle P_x\chi_A, P_x\chi_{A'}\rangle_\mu = 0.
\tag{1.4}
\]
*Proof.* If `S != S'`, choose a hit line `ell in S triangle S'`; the product `P_x chi_A P_x chi_{A'}` contains the factor `chi(D_ell)` (and possibly a proper-subset monomial on `D_ell` from `A triangle A' outside`). Since `B` intersects every direction-1 line in at most `M/2 < M-n' = |D_ell|` links, the resulting monomial on the exterior segment `D_ell` is a nonempty proper subset (the `chi(D_ell)` factor toggles the full exterior segment, while the symmetric difference from `A, A'` is confined to a proper subset of `D_ell` that cannot cover it); its expectation over i.i.d. fair exterior signs is zero, and these exterior links are independent of all other factors. If `S = S'`, all `chi(D_ell)` and `delta_t` factors are common, and the remaining product is `chi_{(A triangle A')\setminus V_x}` on `B\setminus V_x`, which is a nonempty product-Haar monomial if `A != A'`; since `mu|_B` is product Haar and the non-hit line full products entering `delta_t` are independent of every proper subset of a line lying in `B`, its expectation is `E[delta^2 * chi_{...}] = E[delta^2] E[chi_{...}] = 0`. qed

---

## 2. Exact diagonal energy identity

Write
\[
E_{n'}(f) := \frac{1}{n'^4}\sum_{x\in \mathbb Z_M^4} \|f - P_x f\|_{L^2(\mu)}^2,
\qquad
\langle f,(I-K)f\rangle = \frac{n'^4}{M^4}E_{n'}(f),\quad K=\frac1{M^4}\sum_x P_x,
\]
which is the local spectral energy in `BP_loc` (equivalently `E_n(f)` in the phase-selection papers). For a cube `x` split `f = f_{\rm out}^x + f_{\rm in}^x` into modes with `A cap V_x = empty` and `A cap V_x != empty`. Since `P_x f_{\rm out}^x = f_{\rm out}^x`,
\[
\|f-P_x f\|^2 = \|f_{\rm in}^x - P_x f_{\rm in}^x\|^2
= \|f_{\rm in}^x\|^2 - \|P_x f_{\rm in}^x\|^2,
\]
using that `P_x` is an orthogonal projection. Because `mu|_B` is product Haar and `f_{\rm in}^x = sum_{A: A cap V_x != empty} c_A chi_A`, we have `\|f_{\rm in}^x\|^2 = sum_{A: A cap V_x != empty}|c_A|^2`; by orthogonality (1.4) and (1.1)-(1.2),
\[
\|P_x f_{\rm in}^x\|^2 = \sum_{A: A cap V_x != empty} |c_A|^2 q_x(A),
\]
where `q_x(A)=0` if `P_x chi_A=0`. Therefore
\[
E_{n'}(f) = \sum_{A\neq\emptyset} |c_A|^2 Q(A),
\tag{2.1}
\]
with the **exact per-mode global quotient**
\[
Q(A) := \frac{1}{n'^4}\Bigl( |X(A)| - R(A)\Bigr),
\quad
X(A):=\{x: V_x\cap A\neq\emptyset\},
\quad
R(A):=\sum_{x\in X(A),\,P_x\chi_A\neq0} q_x(A).
\tag{2.2}
\]
Let `M(A)` be the set of **matched anchors** `x in X(A)` for which `P_x chi_A != 0` (i.e. `A cap V_x` is a nonempty union of full inside segments on hit lines). By (1.3),
\[
0 \le R(A) \le m^{2}|M(A)| < |M(A)| \quad \text{if } M(A)\neq\emptyset.
\tag{2.3}
\]
Equation (2.1) is the key improvement over the crude per-cube bound: the global `BP_loc` constant is the infimum of `Q(A)` over gauge-invariant modes, not `1 - ||P_x||^2`.

---

## 3. Combinatorial core

For a link `ell=(d,v)` with tail vertex `v in Z_M^4`, let `C(ell)=C(v)` be the set of cube anchors whose cube contains `ell`; it is the axis-aligned `n`-cube `{a: a_j in [v_j-n+1,v_j]}` of size `n^4` (`n=n'`). For a link set `A`, `X(A)= union_{ell in A} C(ell)`. A link set `A` is **Eulerian** (a cycle mod 2) if every vertex is incident to an even number of links in `A`; these are exactly the gauge-invariant nontrivial monomials `chi_A` supported in a ball/box of side `< M` (no wrapping cycles in `B` of side `<= M/2`).

### Lemma 1 (cyclic interval count)

Let `M > 2n >= 4`, `S subset Z_M` nonempty proper. Let `I_a={a,a+1,...,a+n-1}` be cyclic length-`n` intervals. Define
\[
f(S)=\#\{a: I_a\cap S\neq\emptyset\},\qquad
g(S)=\#\{a: I_a\subseteq S\},\qquad
p(S):=f(S)-g(S)
=\#\{a: I_a\cap S\neq\emptyset,\ I_a\not\subseteq S\}.
\]
Then `p(S) >= n`. If in addition `S` contains a run of `n` consecutive points, `|S| <= M/2`, and `n < M/2`, then `p(S) >= 2n-2`.

*Proof.* Choose a maximal cyclic run (component) of `S` of length `L >= 1`. Since `L <= |S| <= M/2` in the second case (and in general `L <= M-1`), the number of length-`n` intervals meeting this run is `f_L = min(L+n-1,M)`. Intervals contained in `S` and meeting this run are exactly those contained in this component, of number `g_L = max(L-n+1,0)`. Every interval counted by `f_L-g_L` meets both `S` and `S^c`, so `p(S) >= f_L-g_L`.

- If `L <= n-1`: `g_L=0` and `f_L >= n`, so `p(S) >= n`.
- If `L >= n` and `L+n-1 <= M`: `f_L=L+n-1`, `g_L=L-n+1`, so `f_L-g_L=2n-2 >= n` (as `n >= 2`).
- If `L >= n` and `L+n-1 > M`: `f_L=M`, so `f_L-g_L=M-L+n-1 >= n` because `M-L>=1`.

In the second hypothesis choose a run of length `L >= n`; since `L <= |S| <= M/2` and `n < M/2`, we have `L+n-1 < M`, so the middle case gives `p(S) >= 2n-2`. qed (The lemma was also exhaustively checked for `M=8,10,12`, all `n`, all nonempty proper `S`; see checks section A.)

### Lemma 2 (three-point container union)

For any three distinct vertices `v_1,v_2,v_3 in Z^4` and `n >= 2`, the union of their anchor cubes has size
\[
|C(v_1)\cup C(v_2)\cup C(v_3)| \ge (n+2)n^3.
\]
The minimum is attained by the straight triomino `{(0,0,0,0),(1,0,0,0),(2,0,0,0)}` and by the L-triomino `{(0,0,0,0),(1,0,0,0),(0,1,0,0)}`, both giving exactly `(n+2)n^3`.

*Proof.* With boxes translated so `C(v)=prod_j [v_j-n+1,v_j]` (box side `n` integer points), inclusion-exclusion gives `|C(v_1) cup C(v_2) cup C(v_3)| = 3n^4 - sum_{i<j} prod_k (n-|v_i^k-v_j^k|)_+ + prod_k (n - (\max_i v_i^k-\min_i v_i^k))_+`. If two centers differ by at least `n` in some coordinate their boxes are disjoint, giving at least `2n^4 >= (n+2)n^3` for `n >= 2` (and the third adds `>=0`). Otherwise coordinatewise compression (moving centers closer along a coordinate cannot increase the union) reduces the minimum to consecutive paths of length two, i.e. the straight and L triominoes; direct evaluation gives `n^3(n+2)` for both. qed (Exhaustively checked for all triples in `{0,1,2}^4` and `n=2,3,4`; minimum equals `(n+2)n^3` in each case, checks section B.)

**Corollary (cube-neighborhood of a cycle).** If `A` is a nonempty Eulerian link set supported in a box of side `<= M/2`, then
\[
|X(A)| \ge (n+2)n^3.
\tag{3.1}
\]
Indeed a nonempty cycle in a simple hypercubic lattice contains at least three distinct tail vertices (`A` even degree, nonempty; no loops or parallel edges, and the four edges of a minimal plaquette have three distinct tails), and `X(A)` contains the union of the three containers; apply Lemma 2 and monotonicity.

### Lemma 3 (pure direction-1 decomposition)

Let `A_1` be any nonempty set of direction-1 links supported in a box of side `<= M/2`. For each line `y=(t,x_2,x_3)`, let `S_y = {x_1: (1,(t,x_1,x_2,x_3)) in A_1}`, and for each length-`n` cyclic interval `I=[a_1,a_1+n-1]` in coordinate `x_1`, define the set of **partial lines**
\[
P_I := \{ y : I\cap S_y \neq\emptyset \text{ and } I\not\subseteq S_y \}.
\]
For a cube anchor `x=(a_1,W)` with `W=(a_0,a_2,a_3) in Z_M^3` (a `3D` window of `n^3` lines `y in W`), let `C_I` be the number of `W` whose window meets `P_I` (`W\cap P_I != empty`). Then
\[
|X(A_1)| - |M(A_1)| = \sum_{I} C_I
= \#\{(I,W): W\cap P_I\neq\emptyset\}.
\tag{3.2}
\]
*Proof.* Fix `I` (`a_1`). For each `W`, the anchor `(a_1,W)` meets `A_1` iff its hit-line window `W` meets the set `H_I := {y: I cap S_y != empty} = P_I union F_I`, where `F_I := {y: I subseteq S_y}`. It is matched iff no hit line is partial and at least one is full, i.e. `W cap P_I = empty` and `W cap F_I != empty`. Thus for fixed `I`,
\[
\#\{W: W\cap H_I\neq\emptyset\}
= \#\{W: W\cap P_I\neq\emptyset\} + \#\{W: W\cap P_I=\emptyset,\ W\cap F_I\neq\emptyset\},
\]
because any window meeting `H_I=P_I union F_I` either meets `P_I` or avoids `P_I` and meets `F_I`. Summing over `I` gives `|X(A_1)| = sum_I(C_I + B_I)` and `|M(A_1)| = sum_I B_I`, hence (3.2). qed

### Theorem 4 (combinatorial sharp cycle bound)

Let `n=n' >= 4`, `M > 2n`, and let `A` be a nonempty Eulerian link set supported in a box of side `<= M/2`. Then
\[
|X(A)| - |M(A)| \ge (n+2)n^3,
\tag{3.3}
\]
with equality for a single plaquette (which has `M(A)=empty`, `|X(A)|=(n+2)n^3`).

*Proof.* Let `A_1` be the direction-1 part of `A` and `A_0=A\setminus A_1` the non-direction-1 links.

- *Case `M(A)=empty`.* Then `|X(A)|-|M(A)|=|X(A)| >= (n+2)n^3` by (3.1), and a single plaquette gives equality.
- *Case `M(A) != empty`.* Pick `a in M(A)`; for at least one hit line `y` in slice `t`, `A cap V_a` contains a full `n`-link inside segment on `y`. Hence `A_1 != empty` and `S_y` contains `n` consecutive points. Since `A` is supported in a box of side `<= M/2`, `|S_y| <= M/2` and `n < M/2`; Lemma 1 gives `p(S_y) >= 2n-2`. By Lemma 3,
  \[
  |X(A_1)|-|M(A_1)| = \sum_I C_I \ge p(S_y)\,n^3 \ge (2n-2)n^3,
  \]
  because for each of the `p(S_y)` intervals `I` partial at `y` (so `y in P_I`), there are exactly `n^3` 3D windows `W` containing `y`, each counted in `C_I`, and distinct `I` give distinct pairs `(I,W)`. Also `X(A) supseteq X(A_1)` and `M(A) subseteq M(A_1)` (an anchor matched for `A` has no links of `A_0` inside its cube and has the same full direction-1 segments, so it is matched for `A_1`). Therefore
  \[
  |X(A)|-|M(A)| \ge |X(A_1)|-|M(A_1)| \ge (2n-2)n^3 \ge (n+2)n^3
  \]
  for `n >= 4` (since `2n-2 >= n+2` iff `n >= 4`). qed

---

## 4. Main theorem and sharpness

**Theorem 5 (`PROVED`, sharp global `BP_loc`, sign-character latent-`tau` layered model).** Let `b=2^k >= 2`, `n0 >= 2`, even `L0 >= 2n0+4`, `M=b L0`, `n=b n0 >= 4`, and `0 < m < 1`. For every real gauge-invariant local function `f` supported in a box `B` of side `<= M/2`,
\[
E_{n'}(f) \ge \Bigl(1+\frac{2}{n'}\Bigr)\operatorname{Var}_\mu(f).
\tag{4.1}
\]
Equivalently `BP_loc(n', 1+2/n')` holds with contraction exponent
\[
\varepsilon = \Bigl(1+\frac{2}{n'}\Bigr)\frac{n'^4}{M^4} = \Bigl(1+\frac{2}{n'}\Bigr)\Bigl(\frac{n_0}{L_0}\Bigr)^4,
\]
i.e. `||K^t(f-\mu(f))||_2 <= (1-\varepsilon)^t ||f-\mu(f)||_2` for all `t >= 0`. The constant `1+2/n'` is optimal: for a single plaquette `f=chi_p`, supported in a box of side `<= M/2`,
\[
\operatorname{Var}_\mu(f)=1,\qquad E_{n'}(f)=\frac{(n'+2)(n')^3}{(n')^4}=1+\frac{2}{n'}.
\tag{4.2}
\]

*Proof.* Let `f=\sum_A c_A chi_A` be the product-Haar expansion on `B`; if `f` is gauge invariant and mean zero, only nonempty Eulerian `A` occur. By (2.1), `E_{n'}(f)=\sum_{A\neq\emptyset}|c_A|^2 Q(A)`. For any nonempty Eulerian `A`, (2.2) and (2.3) give:
- if `M(A)=empty`, then `R(A)=0` and `Q(A)=|X(A)|/n^4 >= (n+2)/n = 1+2/n` by (3.1);
- if `M(A) != empty`, then `R(A) < |M(A)|` by (2.3), so using (3.3),
  \[
  Q(A) > \frac{|X(A)|-|M(A)|}{n^4} \ge \frac{(n+2)n^3}{n^4} = 1+\frac{2}{n}.
  \]
Thus `Q(A) >= 1+2/n` for every nontrivial gauge-invariant mode. Since `Var_mu(f)=\sum_{A\neq\emptyset}|c_A|^2` (product-Haar orthonormality on `B`), summing gives (4.1). Adding a constant to `f` leaves `Var` and `E_{n'}` unchanged. The spectral contraction statement follows from `0 <= P_x <= I`, `K=M^{-4}\sum_x P_x`, `K1=1`, and `<f,(I-K)f>=(n^4/M^4)E_{n'}(f)` as in the earlier theorem.

For sharpness, take `f=chi_p` for the boundary links `p` of a single unit plaquette in any coordinate plane (four links, three distinct tail vertices forming a straight/L triomino of containers). Since `n >= 4`, any cube `V_x` meeting the plaquette intersects each direction-1 line in at most one of the plaquette's direction-1 links (a proper, non-full segment), and any non-direction-1 link inside `V_x` is free Haar; hence `P_x chi_p=0` for every cube meeting `p` (cube formula: `A cap V_x` cannot be a nonempty union of full `n`-link inside segments). Therefore `X(p)` has size `(n+2)n^3` by Lemma 2 (or direct count), `R(p)=0`, `M(p)=empty`, and `Q(p)=(n+2)/n=1+2/n`, while `Var_mu(chi_p)=1` and `chi_p` is gauge invariant and mean zero. So (4.2) holds and `BP_loc(n', varpi)` fails for every `varpi>1+2/n'`. qed

### Immediate corollaries and status changes

1. **Closes the OPEN leaf.** The earlier report left open both `BP_loc(n', 1-m^4)` and the sharp global `BP_loc` spectral constant. Theorem 5 proves the stronger `BP_loc(n', 1+2/n')`; hence `BP_loc(n',1-m^4)` is `PROVED` (not merely unrefuted) and is strictly non-sharp, as is `1-m^2 Lambda^2` (`Lambda=1`). At `m=1/2, n'=4`:
   \[
   1+\frac{2}{n'}=\frac32 \;>\; 1 \;>\; 1-m^4=\frac{15}{16} \;>\; 1-m^2=\frac34 .
   \]
2. **Recovers the zero-coupling sharp margin at positive `m`.** The zero-coupling sharp `BP`/`BP_loc` quotient `1+2/n` (single plaquette) is now the exact global constant for every `0<m<1` in the sign-character layered model; the matched-cube projections on cycles never lower the quotient below it.
3. **Scope.** The statement is a constrained pure-link layered-class theorem, not a finite-`beta` 4D SU(2) Wilson theorem; actual-Wilson `(H1)`, `BP`, `BP_loc`, `(H2)` remain `OPEN`. For general real class functions/SU(2) classes the same cube-counting gain should improve the valid `1-m^2 Lambda^2 rho_K` rate whenever the Peter-Weyl image decomposition is used diagonally; we do not claim the general-class sharp constant here.

---

## 5. Numerical erratum: the thin-rectangle loop in the phase-constants report

The phase-constants report section 5 evaluates at `n'=4, M=16, m=1/2` a "gauge-invariant Z2 thin-rectangle loop (support: two parallel direction-1 segments of length `n'` separated by one transverse link, so in the abelian group the loop character is the product of the two segment characters)" with `N_B=560`, single-side matched cubes `32`, both-side matched cubes `48`, and quotient `549/256 = 2.14453125`.

Exact recomputation with the combinatorial evaluator gives:

- The support consisting of **only the two open parallel segments** (no connector links) is **not gauge invariant** (it has four odd-degree endpoints). It has `N=560`, matched cubes `80` (`32` with `(S,o)=(1,1)` and `48` with `(2,0)`), and exact quotient
  \[
  Q_{\rm two\ seg} = \frac{560 - 32(1/4)\rho_K - 48(1/16)}{256}
  = \frac{557-8\rho_K}{256}\Big|_{\rho=1}=\frac{549}{256}.
  \]
  This matches the reported number.
- Adding the two direction-2 connector links at the segment endpoints gives the genuine closed thin-rectangle loop (four directions/tails; Eulerian). It has `N=624`, matched cubes `16` (only cubes seeing one long side and no connector), and exact quotient
  \[
  Q_{\rm loop} = \frac{624 - 16(1/4)\rho_K}{256}
  = \frac{156-\rho_K}{64}.
  \]
  With `rho_K=1` this is `155/64 = 2.421875`; with `rho_2=2/5` it is `389/160 = 2.43125`; with `rho_240` slightly below 1 it lies in `(155/64, 389/160)`. Both exceed `3/2 > 1`.

Thus the earlier report's conclusion that this loop does not refute `BP_loc(n',1-m^4)` is unchanged (indeed it also satisfies the sharp bound `3/2`), but its support/Var description omitted the connector links and reported the non-gauge monomial's quotient. This is an exact arithmetic erratum (`COUNTEREXAMPLE` to the stated gauge-invariant support identity), not a change to the separator theorem or to the valid phase formula.

---

## 6. Reproducible exact checks

`checks.py` is pure Python 3 standard library (exact `Fraction` arithmetic, deterministic). Run from the report directory:
```
python3 checks.py > checks.log 2>&1
```
Final log: **`TOTAL PASS=281048 FAIL=0`**, exit code 0. Sections:

- **A (cyclic interval lemma):** exhaustive over all nonempty proper subsets of `Z_M`, `M=8,10,12`, all `2 <= n < M/2`: verifies `p(S) >= n`, and `p(S) >= 2n-2` whenever `|S|<=M/2` and `S` has a run of `n` consecutive points.
- **B (container-union lemma):** all `C(81,3)` triples of distinct vertices in `{0,1,2}^4` for `n=2,3,4`: minimum union size equals `(n+2)n^3` (`32,135,384` respectively), `972` equality triples in each case, never below.
- **C (single plaquettes):** `n=4..10`, all 6 coordinate planes, `M=4n`, `m=1/2`: `N=(n+2)n^3`, matched cubes `0`, `Q=(n+2)/n` exactly (`3/2,7/5,4/3,9/7,5/4,11/9,6/5`).
- **D (gauge cycles):** `n=4, M=16, m=1/2`, `rho in {1,2/5,7990648/9820033}`: rectangles in the `(1,2)` and `(0,1)` planes and 25 random mod-2 sums of elementary plaquettes (each independently verified Eulerian) all satisfy `Q >= 3/2`.
- **E (thin-rectangle erratum):** two open segments `N=560`, matched `80`, `Q=549/256`; closed loop with connectors `N=624`, matched `16`, `Q(1)=155/64`, `Q(2/5)=389/160`.
- **F (exhaustive monomials):** all `255` nonempty pure-direction-1 monomials on an 8-link box at `n=2, M=8, m=1/2, rho=1`: every `Q >= 1` (minimum `1` at a single link).

No external code or unlicensed material was used; inputs are the inherited latent-posterior phase formula and the open global-sharpness leaf of the layered phase-selection work, credited as opening/seed and independently extended here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
