# BL_LOC - Exact failure of finite-layer locality, shell-line ratio coherence, and sharp obstructions to unnormalised `(BC_K)` / volume-uniform `(BL)`

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact finite-layer `(Loc)` is FALSE for finite-range Gibbs measures; the `XAVG_RP` justification is invalid - `COUNTEREXAMPLE` (exact rational arithmetic).**
   In a 1D nearest-neighbour Z2 Gibbs model (`N=10` fine spins, coarse block products `c_y=σ_{2y}σ_{2y+1}`, fine cube `n'=6` aligned at `x=0`), `D_x≠0` while the cut-boundary layer is empty (`B_cut=∅`, so `Q_cut=0` and `D_x=Q_cut D_x Q_cut` fails by the full norm of `D_x`), and the one-adjacent-interior-layer version fails as well:
   \[
   \|D_x\|=\frac{33434856}{237355384871}>0,\qquad
   \|D_x-Q_{\rm cut}D_xQ_{\rm cut}\|=\frac{9552816}{237355384871}>0,
   \]
   \[
   \|D_x-Q_{\rm layer}D_xQ_{\rm layer}\|=\frac{421898544}{9637815040975}>0
   \qquad(B_{\rm layer}=\{0,2\},\ \text{deep block }1\notin B_{\rm layer}).
   \]
   This refutes the statement in `XAVG_RP` §1.2(5) that finite-width coarse boundary support of `D_x` is `PROVED` for finite-range Gibbs measures, and shows report's `(Loc)` must be treated as an extra false/restricted assumption; only the exponential-tail replacement (report (3.3′)/(2.5)) is generally valid. Exact `(Loc)` for actual SU(2) Wilson at `β_W>0` is not proved; it is expected to fail for the same structural reason (open here).

2. **Exact shell-line ratio theorem for product coarse laws - `PROVED`.**
   Let `B(x)` be the cut coarse paths and `Δ_{B(x)}=P_{W∪B}-P_W`. On any product coarse law on links (in particular product Haar at `β_W=0`), for all real `F` and all dimensions `d`, fine cube side `n'`, on tori with fine side `>n'+1`,
   \[
   \sum_x\langle F,\Delta_{B(x)}F\rangle
   \le \frac{2d}{n'-1+2d}\sum_x\|(I-P_{T(x)})F\|^2
   =\frac{2d}{n'-1+2d}\langle F,AF\rangle .
   \tag{0.1}
   \]
   In `d=4` the constant is `8/(n'+7)≤8/n'`. Equivalently, on each product-ANOVA component `S`,
   \[
   N(S):=\#\{x:S\cap T(x)\neq\varnothing,\ S\cap T(x)\subset B(x)\}\ \le\ \frac{2d}{n'-1+2d}\,M(S),
   \qquad M(S):=\#\{x:S\cap T(x)\neq\varnothing\}.
   \tag{0.2}
   \]
   Proof is purely shell/line geometry: along each coordinate line, boundary points not covered by interiors are at most `2/(n'-1)` of the interior points. This is the volume-uniform **ratio** form of report's `(SLAB)`; it supplies the correct p=1 `(X_avg)`-type coherence at product measure, where the unnormalised form fails.

3. **Sharp obstruction to unnormalised `(SLAB_0)` and `(BC_K)`: no `L`-independent constant - `COUNTEREXAMPLE` + `PROVED` geometry.**
   For `k` pairwise `T`-disjoint coarse links `S`, on the product-ANOVA component supported on `S`,
   \[
   N(S)=2k\,n'^3,\qquad M(S)=k(n'+1)n'^3,\qquad \frac{N(S)}{M(S)}=\frac{2}{n'+1},
   \tag{0.3}
   \]
   so `N(S)/n'^3=2k\to∞` with torus side `L` (`k=⌊L/(n/2+1)⌋^4`). On the standard torus `L=n'+4`, `k=16` gives `N/n'^3=32`; on `L=4(n/2+1)`, `k=256` gives `512`. Consequently:
   - report's `(SLAB_0)` (uniform `sup_S N(S)≤C n'^3`) is **false** for `L`-independent `C`;
   - report's product-Haar proof of `(BC)` with `K=2` is **invalid**: for the skeleton `B=B_cut` the eigenvalue of `Σ_x Q_x` on that ANOVA component is exactly `2k n'^3`, so `(BC_K)` requires `K≥2k` (`≥32` on the standard torus; unbounded with `L`), and any enlarged boundary layer only increases it. The correct `β=0` statement is the ratio bound (0.1), not an unnormalised `K`.

4. **Literal volume-uniform `(BL)` is FALSE for actual SU(2) Wilson at strong coupling - `PROVED-CONDITIONAL` (on uniform positivity of single-link leakage).**
   For `β_W>0`, let `f_e=χ_{1/2}(c_e)=Tr(c_e)` and
   \[
   a(\beta_W,n'):=\langle f_e,Sf_e\rangle_{\mu^c}
   =\frac34\beta_W^2 n'^2+O(\beta_W^4)>0
   \tag{0.4}
   \]
   (`QUOTE` report (3.1) leading coefficient + uniform KP remainder for small `β_W`). Take `k` pairwise vertex-disjoint and `T`-disjoint coarse links and `F_k=\prod_{i=1}^k f_{e_i}`. Using exact coarse gauge invariance one proves (`PROVED` algebra/gauge):
   \[
   \|F_k\|^2_{\mu^c}=1,\qquad
   \langle F_k,SF_k\rangle_{\mu^c}=k\,a(\beta_W,n')
   \quad\Longrightarrow\quad
   \|S\|\ge k\,a(\beta_W,n').
   \tag{0.5}
   \]
   Since `k` is unbounded with `L`, `\|S\|/n'^3≥k a(\beta_W,n')/n'^3\to∞`; no `L`-independent `C_∂` can satisfy the literal all-tori `(BL)`. This upgrades report §4.2's product-Gaussian warning / Wilson conjecture to a conditional theorem for actual Wilson at sufficiently small `β_W>0`. It does **not** contradict the ratio `(X_avg)` with p=1: on the same `F_k`, `Σ_x\|g_x\|²~k n'^4`, so the ratio is `~a/n'^4=O(β_W^2/n'^2)\ll1/n'`. The right all-tori target is ratio/`(X_avg)`, not unnormalised `(BL)`.

5. **No a breakthrough claim.** No proof of actual Wilson `(BL)`, `(X_avg)`, `(BC_K)` or `(Loc)` is obtained. New unconditional results are exact geometry/gauge algebra and the finite-range Z2 counterexample; the Wilson `(BL)` obstruction is conditional only on the standard strong-coupling uniform positivity (0.4) (KP remainder not re-proved here).

---

## 1. Pinned setup and objects (`QUOTE`/`PROVED`)

Let `Λ_{bL}` be the fine torus (`b=2`), `Λ_L` the coarse torus, `c` the straight-path map with paths `π(e)` of two fine links, `μ^c=c_*μ'`, `n'=2n≥4` the fine cube side, and `X'=Λ_{bL}` the cube-start set. For a fine cube `V'_x` (base points in `x+[0,n'-1]^4`):
\[
T(x)=\{e\in E:\pi(e)\cap V'_x\neq\varnothing\},\quad
W=E\setminus T(x),\quad
P_T=P^{\mu^c}_W,\quad
P'_x=\Pi_{\mathcal F'_x},
\]
\[
U F=F\circ c,\quad M_x=U^*P'_xU,\quad
D_x=M_x-P_T=(I-P_T)M_x(I-P_T)\ge0,\quad
S=\sum_xD_x,\quad
A=\sum_x(I-P_T).
\]
For fixed coarse link `e`, let `T_e={x:e∈T(x)}`, `B_e={x:π(e) is cut by ∂V'_x}`, `D_e=T_e\setminus B_e`. Exact 4D counts (`QUOTE` earlier working reports, re-enumerated here):
\[
|T_e|=(n'+1)n'^3,\qquad |B_e|=2n'^3,\qquad |D_e|=(n'-1)n'^3.
\tag{1.1}
\]
For a set `S` of coarse links, write `T_S=∪_{e∈S}T_e` and `D_S=∪_{e∈S}D_e`; then
\[
M(S)=|T_S|,\qquad N(S)=|T_S\setminus D_S|
=\#\{x:S\cap T(x)\neq\varnothing,\ S\cap T(x)\subset B(x)\}.
\tag{1.2}
\]
The two extra conditions appearing in the follow-up literature are:
- `(Loc)` (report (Loc), asserted in `XAVG_RP` §1.2(5)):
  \[
  D_x=Q_xD_xQ_x,\qquad Q_x=P^{\mu^c}_{W\cup B(x)}-P_W,
  \]
  for a coarse boundary layer `B(x)` of size `O(n'^3)` (cut paths plus one adjacent interior layer). Equivalently `D_xF` is measurable with respect to `(W,B(x))` for every `F`.
- `(BC_K)`: `Σ_x\|Q_xF\|²≤K n'^3\|F\|²` for all real `F`, with `K` independent of `n',L`; `(SLAB)`/`(SLAB_0)` of report is the unnormalised `Σ_xΔ_{B(x)}` bound, with the product-Haar ANOVA version `(SLAB_0)`: `sup_{S≠∅}N(S)≤C n'^3`.

---

## 2. Exact finite-range counterexample to `(Loc)` and `(BC_K)` - `COUNTEREXAMPLE` (exact Fractions)

### 2.1 Z2 finite-range Gibbs toy

Take the 1D periodic Ising chain: fine spins `σ_i∈{±1}`, `i∈Z_N`, weight
\[
w(\sigma)\propto \prod_{i=0}^{N-1}w_{\rm bond}(\sigma_i,\sigma_{i+1}),\qquad
w_{\rm bond}(s,t)=q^{\mathbf 1_{s=t}},
\]
with `q∈(0,∞)` rational (nearest-neighbour finite range; `q=1` is product Haar). Coarse variables are the block products `c_y=σ_{2y}σ_{2y+1}` (`y∈Z_{N/2}`), exactly the 1D analogue of a straight two-link coarse path. Fine cube `V'_{x_0}` is the `n'` consecutive sites `{x_0,…,x_0+n'-1}`; define `T(x_0)`, `B_cut(x_0)` and `B_layer(x_0)` (cut blocks plus blocks having a fine site adjacent to the exterior) as in the 4D definitions.

### 2.2 Exact failure table (`src/bl_loc_checks.py`, Part C; `logs/bl_loc_checks.log`)

For `N=10`, `n'=6`, `x0=0`: `T={0,1,2}`, `W={3,4}`, `B_cut=∅`, and `B_layer={0,2}` (block `1` is the deep layer not adjacent to the boundary). The coarse state space has `2^5=32` states; all computations are exact `Fraction`s.

| `q` | model | `‖D_x‖` | `‖D_x-Q_cut D_x Q_cut‖` | `‖D_x-Q_layer D_x Q_layer‖` |
|---:|---|---:|---:|---:|
| 1 | product | `0` | `0` | `0` |
| 2 | finite-range Gibbs | `33434856/237355384871 > 0` | `9552816/237355384871 > 0` | `421898544/9637815040975 > 0` |

The `N=8`, `n'=4`, `x0=0` check likewise has `B_cut=∅`, `D_x≠0`, `‖D_x-Q_cut D_x Q_cut‖=1458/2694065>0`. At `q=2`, the factorization identity `D_x(Gf)=G D_x f` for `W`-measurable `G` was also checked exactly (error `0`), confirming the algebra used in §4.

**Conclusions (`COUNTEREXAMPLE`):**
1. The assertion in `XAVG_RP` §1.2(5) that finite-width coarse boundary support of `D_x` is `PROVED` for finite-range Gibbs measures is false. A finite-range *fine* action does not make the hidden-fibre-averaged coarse law Markov with finite boundary layer; in the toy the coarse law is a hidden Markov model with infinite-range correlations, and changing a deep coarse block changes the conditional expectation of the boundary fibre information in `D_x`.
2. report's `(Loc)` cannot be used as an automatic finite-range fact. The exponential tail statement (report (3.3′)/(2.5)) is the valid replacement; for actual SU(2) Wilson `(Loc)` at `β_W>0` is neither proved nor disproved here (`OPEN`; structurally expected false), while at `β_W=0` `D_x=0` so it holds trivially.
3. The same infinite-range mechanism invalidates unnormalised `(BC_K)` on product Haar at `β=0` (next section), despite `D_x=0` there; the ratio bound below is the correct volume-uniform statement.

---

## 3. Shell-line ratio theorem for product coarse laws - `PROVED`

### 3.1 Product-ANOVA eigenvalue reduction

Suppose `μ^0=\bigotimes_{e∈E}\mu_e` is any product coarse law on links (e.g. product Haar, `β_W=0`). Let `H_S` be the ANOVA component supported on a finite nonempty link set `S` (tensor product of centred single-link functions on `S`). On `H_S`:
- `P_T` acts as `1` iff `S∩T(x)=∅`, else `0`;
- `P_{W∪B}` acts as `1` iff `S∩(T(x)\setminus B(x))=∅`, else `0`;
- hence `Δ_{B(x)}=P_{W∪B}-P_T` acts as `1` iff `S∩T(x)≠∅` and `S∩T(x)⊂B(x)`.

Therefore
\[
\Sigma_x\Delta_{B(x)}\big|_{H_S}=N(S),\qquad
A\big|_{H_S}=M(S),\qquad
(I-P_T)\big|_{H_S}=\mathbf 1_{\{S\cap T(x)\neq\varnothing\}},
\tag{3.1}
\]
with `N(S),M(S)` as in (1.2). It remains to bound `N(S)/M(S)` uniformly in `S`.

### 3.2 Line decomposition - `PROVED`

For each orientation `μ∈{1,…,d}`, let `S_μ⊂S` be the links whose straight path has direction `μ`. Fix a coordinate line of cube starts varying `x_μ` with transverse coordinates `x_{\perp}` fixed. For a link `e=(z,μ)∈S_μ` (so its path is along `μ`), as `x_μ` varies with `x_{\perp}` fixed:
- `T_e` meets the line in a cyclic interval of length `n'+1` (or is empty on this line),
- `B_e` is its two endpoint points,
- `D_e` is the interior interval of length `n'-1`.
Links of other orientations do not belong to `S_μ` and are not used in this directional count.

Globally, let
- `I_μ`: the set of points lying in `D_e` for some `e∈S_μ` (on each `μ`-line a union of intervals of length `n'-1`);
- `N_μ`: the set of points lying in `B_e` for some `e∈S_μ` and **not** in `I_μ`.

On each `μ`-line, every point of `N_μ` is an endpoint of some `μ`-interval `T_e` not covered by a `μ`-interior, hence is adjacent (one step along the line) to a connected component of `I_μ`. A component of `I_μ` has at least `n'-1` points, and has at most two adjacent points outside `I_μ`; therefore on each line
\[
|N_\mu|\le \frac{2}{n'-1}|I_\mu|.
\tag{3.2}
\]
Let `I=\bigcup_\mu I_\mu` be the set of points lying in `D_e` for some `e∈S` (any orientation), and let `N_*:=T_S\setminus I` be the points that touch some link of `S` but lie in no interior `D_e`. Every `x∈N_*` lies in `B_e` for at least one witness link `e∈S`; choosing one witness of orientation `μ`, we have `x∈N_\mu` because `x∉I` implies `x∉I_\mu`. Hence `N_*⊂\bigcup_\mu N_\mu`, and `M(S)=|T_S|=|I|+|N_*|`. Since each point of `I` lies in `I_\mu` for at most `d` orientations,
\[
|N_*|\le \sum_\mu |N_\mu|
\le \frac{2}{n'-1}\sum_\mu |I_\mu|
\le \frac{2d}{n'-1}\,|I|
=\frac{2d}{n'-1}\big(M(S)-|N_*|\big),
\tag{3.3}
\]
which rearranges to
\[
N(S)=|N_*|\le \frac{2d}{n'\,-1+2d}\,M(S).
\tag{3.4}
\]
For every `S`, `(3.4)` extends by orthogonal decomposition to all `F∈L²(μ^0)`:
\[
\sum_x\langle F,\Delta_{B(x)}F\rangle
\le \frac{2d}{n'-1+2d}\sum_x\|(I-P_{T(x)})F\|^2
=\frac{2d}{n'-1+2d}\langle F,AF\rangle.
\tag{3.5}
\]
In `d=4`, `2d/(n'-1+2d)=8/(n'+7)≤8/n'`; the proof requires the cyclic intervals to be non-wrapping (`2L>n'+1`, true for standard `L≥n'+4`).

### 3.3 Exact checks (`src/bl_loc_checks.py`, Part B)

- `d=1`, exhaustive all link subsets, `n'=4,L=8`: max `N/M=2/5=2/(n'+1)`; `n'=6,L=10`: max `2/7`.
- `d=2`, exhaustive all `2^{18}-1` subsets, `n'=4,L=3`: max `N/M=2/5` (single link), bound `4/7`; 3000 random subsets at `L=4`: max `2/5≤4/7`.
- `d=4`, structured + 120 random subsets, `n'=4,L=4`: max `2/5`, bound `8/11≈0.727`.
No tested set exceeds the single-link ratio `2/(n'+1)`; the proved universal bound is `2d/(n'-1+2d)`, exact in `d=1`.

**Interpretation.** `(3.5)` is a p=1 `(X_avg)`-type ratio statement for the boundary-slab projection at product measure, uniform in torus side `L` and volume. It is the correct replacement for report `(SLAB_0)`/report product-Haar `(BC)`: the unnormalised norm of `Σ_xΔ_B` grows with volume, while the ratio to `A` stays `≤8/n'`. It does not prove actual Wilson coherence because `Δ_B` and `D_x` differ for `β_W>0` and `(B-dom)` is not established.

---

## 4. Sharp unnormalised obstruction for product Haar - `COUNTEREXAMPLE`/`PROVED`

### 4.1 Separated links saturate the volume growth

Take `k` coarse links `e_i` of orientation `μ=0`, with coarse bases `z_i` spaced by at least `R=n+1=n'/2+1` in each coordinate (cyclically on `Z_L`). Their fine base differences are `2R=n'+2`, while each `T_e` is a product box of extent `n'+1` along `0` and `n'` along the transverse directions; hence the sets `T_{e_i}` are pairwise disjoint. Choose the grid on a torus `L=mR`:
\[
S_k=\{e_i\}:\quad k=m^4,\qquad R=n'/2+1.
\]
Because the `T_e` are disjoint, for each `x∈T_S` exactly one link is touched, and `x` contributes to `N(S)` iff it lies in `B_e` for that link. Therefore
\[
M(S_k)=k(n'+1)n'^3,\qquad N(S_k)=k\cdot2n'^3,\qquad
N(S_k)/M(S_k)=2/(n'+1),\qquad N(S_k)/n'^3=2k=2m^4.
\tag{4.1}
\]
On the standard torus `L=n'+4` (i.e. `m=2`, `k=16`) this gives `N/n'^3=32`; on `L=4R` (`m=4,k=256`) it gives `512`. Direct exact enumeration in `d=4` (`src/bl_loc_checks.py`, Part A) verifies `(4.1)` for `n'=4,6,8` (standard torus) and `n'=4,L=12`.

### 4.2 Consequences

1. **`(SLAB_0)` is false as a volume-uniform statement.** report (4.6) asks for `sup_{S≠∅}N(S)≤C_slab^(0)n'^3`; `(4.1)` gives `N(S_k)/n'^3=2k~2(L/R)^4\to∞`, so any valid `C_slab^(0)` must grow like `2(L/(n'+2))^4`. Only a bounded-aspect-ratio version can hold.
2. **Product-Haar `(BC_K)` with `K=2` (report §3.3) is false.** For `Q_x` built from the cut boundary `B_cut`, `Σ_xQ_x` has eigenvalue `N(S_k)=2k n'^3` on the ANOVA component `H_{S_k}` (take `F=∏_{e∈S_k}Tr(c_e)`, which lies in `H_{S_k}`); the inequality `Σ_x\|Q_xF\|²≤K n'^3\|F\|²` requires `K≥2k`. On the standard torus `K≥32>2`; with `L` growing, no `L`-independent `K` exists. Enlarging `B_cut` to `B_layer` only decreases the required `K`? It increases the range of `Q_x` (`P_{W∪B}` larger), so the same test gives `K≥2k` as well (in fact larger).
3. **No contradiction with `β_W=0` triviality:** at `β_W=0`, `D_x=0` and `S=0`; the failure is of the auxiliary unnormalised coherence `(BC_K)`/`(SLAB_0)` on product Haar, not of the true `(BL)` at `β=0`. The ratio theorem `(3.5)` survives because `A` also grows with the number of separated links / volume.

**Remark.** The wrong step in the `K=2` argument is the claim that every ANOVA subset is counted at most `max_{e∈A}#\{x:e∈B(x)\}=2n'^3` times: for `A` consisting of several separated links, different cubes cut different links, so the count is the sum over links, `2k n'^3`, not the max.

---

## 5. Actual SU(2) Wilson: literal volume-uniform `(BL)` fails at strong coupling - `PROVED-CONDITIONAL`

### 5.1 Exact gauge-algebra identity (`PROVED`)

Let `f_e:=χ_{1/2}(c_e)=Tr(c_e)∈L²(μ^c)` for a coarse link `e`. We use only exact symmetries of the Wilson measure:

1. **Coarse gauge invariance.** Fine gauge transformations supported at even fine sites `2y` are symmetries of `μ'`. They induce on coarse links the gauge transformation `G_y(h)`: `c_{y,μ}→h c_{y,μ}` and `c_{y-e_μ,μ}→c_{y-e_μ,μ}h^{-1}`. Hence `μ^c` is invariant under every `G_y(h)`, and `P_T`, `M_x`, `D_x` commute with `G_y(h)` (the algebra `σ(T(x))` and `σ(W)` are invariant, and `M_x` is a compression of the fine gauge-equivariant `P'_x`).
2. **Single-link marginal is exactly Haar.** Applying `G_y(h)` at one endpoint of `e` left-multiplies `c_e` by Haar `h`; applying it at the other endpoint right-multiplies it. Thus the marginal law of `c_e` under `μ^c` is Haar for every `β_W` and every torus, so `∥f_e∥²_{μ^c}=∫Tr(U)²dU=1`.
3. **Squares.** `f_e²=1+χ_1(c_e)`, where `χ_1(U)=Tr(U)²-1` is the spin-1 character. For any link `e` and any vertex `y` incident to it, `∫_{SU(2)}χ_1(hc_e)dh=∫χ_1(U)dU=0`.
4. **Pairwise vertex-disjoint links.** Let `e_1,…,e_k` be pairwise vertex-disjoint. For any nonempty subset `A⊂{1,…,k}`, choose `e_j∈A` and one endpoint `y` of it (not incident to any other `e_i`). Gauge averaging at `y` gives
   \[
   \mu^c\Big(\prod_{j\in A}\chi_1(c_{e_j})\Big)=0.
   \tag{5.1}
   \]
   Expanding `∏_{i=1}^k f_{e_i}²=∏_{i=1}^k(1+χ_1(c_{e_i}))` yields
   \[
   \Big\|\prod_{i=1}^k f_{e_i}\Big\|^2_{\mu^c}=1.
   \tag{5.2}
   \]
5. **Factorization (`PROVED`).** If `G` is measurable with respect to `W=E\setminus T(x)`, then `M_x(Gh)=G M_xh` (because `G∘c` is `F'_x`-measurable), `P_T(Gh)=G P_Th`, and hence
   \[
   D_x(Gf)=G\,D_xf\qquad(G\in L^\infty(\sigma(W)),\ f\in L^2(\mu^c)).
   \tag{5.3}
   \]
6. **Exact product quadratic form.** Fix `x` and suppose `T(x)` contains at most one of the links `e_i`, say `e_i`. Write `G_i=∏_{j≠i}f_{e_j}`, which is `W`-measurable. Then `F_k=G_if_{e_i}`, and by `(5.3)` and self-adjointness,
   \[
   \langle F_k,D_xF_k\rangle
   =\mathbb E_{\mu^c}\big[G_i^2\,f_{e_i}\,D_xf_{e_i}\big].
   \]
   Let `q_{i,x}(W):=E[f_{e_i}D_xf_{e_i}\mid W]\ge0` (nonnegative because `D_x` commutes with `W`-multipliers and is positive; or by the hidden-mixture identity of report). For any vertex `y` not incident to `e_i`, `D_xf_{e_i}` and `f_{e_i}` are invariant under `G_y(h)`, so `q_{i,x}(W)` is invariant under `G_y(h)`. Now expand `G_i²=∏_{j≠i}(1+χ_1(c_{e_j}))`. For every nonempty subset `A⊂{j≠i}`, choose `j∈A` and an endpoint `y` of `e_j`; pairwise vertex-disjointness makes `y` not incident to `e_i` or any `e_l(l∈A\setminus\{j\})`. Gauge averaging at `y` gives
   \[
   \mathbb E\big[q_{i,x}(W)\prod_{j\in A}\chi_1(c_{e_j})\big]=0.
   \]
   Hence
   \[
   \mathbb E\big[G_i^2q_{i,x}(W)\big]=\mathbb E[q_{i,x}(W)].
   \tag{5.4}
   \]
   Summing over the `x` with `e_i∈T(x)` gives `a(β_W,n'):=⟨f_{e_i},Sf_{e_i}⟩` (independent of `i` by translation).

### 5.2 Product test function and volume-uniform obstruction

> **Proposition 5.1 (`PROVED-CONDITIONAL` on (5.5); algebra `PROVED`).** Assume that for some `β_W>0` and some `n'≥4` there is `a_0=a_0(\beta_W,n')>0` such that for all sufficiently large tori
> \[
> a(\beta_W,n'):=\langle \chi_{1/2}(c_e),\,S\,\chi_{1/2}(c_e)\rangle_{\mu^c}\ \ge\ a_0 .
> \tag{5.5}
> \]
> Then for every proposed constant `C_∂<∞` independent of the torus side `L`, there exist a torus and a real `F∈L²(\mu^c)` with
> \[
> \langle F,SF\rangle > C_∂\,n'^3\,\|F\|² .
> \tag{5.6}
> \]
> In particular the literal all-tori `(BL)` bound `\|S\|≤C_∂ n'^3` fails for such `β_W,n'`.

**Proof.** Choose `k` pairwise vertex-disjoint, `T`-disjoint coarse links `e_1,…,e_k` (possible for every `k` by taking `L` large, e.g. the grid of §4.1). Set `F_k=∏_{i=1}^k f_{e_i}`. By `(5.2)`, `\|F_k\|²=1`. For a cube `x` with `T(x)∩S` empty, `F_k` is `W`-measurable, so `D_xF_k=0`. For `x` with `T(x)∩S={e_i}`, `(5.3)-(5.4)` give `⟨F_k,D_xF_k⟩=E[q_{i,x}(W)]`. Summing over all `x` and `i`,
\[
\langle F_k,SF_k\rangle=\sum_{i=1}^k\sum_{x:e_i∈T(x)}\mathbb E[q_{i,x}(W)]
=\sum_{i=1}^k a(\beta_W,n')=k\,a(\beta_W,n').
\]
Take `k> C_∂ n'^3/a_0`; `(5.6)` follows. ∎

**Status of (5.5).** At `β_W=0`, `a=0`, so `(5.5)` is false there; the obstruction concerns `β_W>0`. For small `β_W`, report's exact series gives `a=(3/4)β_W² n'^2+O(β_W^4)`; the leading coefficient is positive and the standard KP polymer expansion (`QUOTE` report §2) gives a remainder uniform in torus side for `0<β_W<β_{KP}` (fixed `n'`). Hence there exist explicit (small) `β_0(n')>0` and `a_0=cβ_W² n'^2` for `0<β_W<β_0`; we do not re-derive the uniform remainder here and label the resulting obstruction `PROVED-CONDITIONAL` on this standard KP corollary. Without that corollary it is a `PROOF SKETCH WITH GAPS` whose only analytic input is the uniform positivity `(5.5)` (a single-link energy, not multi-point clustering; the multi-point cancellation was exact).

**Not a gauge-invariant test function.** `F_k` is a product of open-link traces, hence charged under coarse gauge transformations; the operator bound `(BL)` is on all of `L²(\mu^c)` (`QUOTE` XAVG_RP/report), so this is a valid operator-norm test. A gauge-invariant variant (product of small plaquette loops at separated locations) would require an additional gauge-averaged denominator computation and is not claimed (`CONJECTURE`); it is unnecessary to refute the literal full-`L²` operator inequality.

**Why this does not refute `(X_avg)` p=1.** For the same `F_k`, `g_x=(I-P_T)F_k` is supported on cubes `x` touching one of the `e_i`; for such `x`, `D_xF_k` as above and `\|g_x\|²~1` (more precisely `O(1)` per touched cube), and each link has `|T_e|=n'^4` cube starts, so
\[
\sum_x\|g_x\|² \sim k\,n'^4,
\qquad
\frac{\langle F_k,SF_k\rangle}{\sum_x\|g_x\|²}
\sim\frac{k\,a}{k\,n'^4}
=\frac{a}{n'^4}
\sim\frac34\frac{\beta_W^2}{n'^2}\ll\frac1{n'}.
\]
Thus `(X_avg)` with p=1 is perfectly compatible with the growth of `\|S\|`: the denominator `A` grows with volume as well. report's warning is here made quantitative: any all-tori proof must target the ratio/`(X_avg)` form (or bounded aspect ratio), not an unnormalised `L`-independent `C_∂`. In particular report's statement that an `L`-independent `(BC_K)` would give a genuine volume-uniform `(BL)` is vacuous not only because `(BC_K)` fails on product Haar (§4), but because the literal `(BL)` itself fails for Wilson at small `β_W` by Proposition 5.1.

Numerical illustration (`NUMERICAL`, leading term only; `src/bl_loc_checks.py` Part D): `β_W=0.005`, `n'=4`, leading `a=3×10^{-4}`; `L=8` (`k=16`) gives `k a/n'^3=7.5×10^{-5}`, `L=12` (`k=256`) `1.20×10^{-3}`, `L=20` (`k=1296`) `6.075×10^{-3}`. The leading term is tiny at small `β_W`, but for every fixed `β_W>0` it is a positive constant and `k` is unbounded in `L`.

---

## 6. Relation to the remaining inputs `(Loc)`, `(BC_K)`, depth/square-function bounds

1. **`(Loc)`:** Exact finite-layer version is false generically (`COUNTEREXAMPLE` §2) and not proved/disproved for actual Wilson; only the exponential tail (report (2.5)/(3.3′)) is valid. Any proof using `(Loc)` as an exact identity must either add it as a genuine assumption or replace it by the tail/ratio route.
2. **`(BC_K)`:** False with `L`-independent `K` even on product Haar for the cut/layer projections (§4). The valid product-measure coherence is the ratio theorem `(3.5)` with constant `8/(n'+7)` in `d=4`. For actual Wilson, `(BC_K)` uniform in `L` is not proved and is inconsistent with the product-Haar obstruction at `β=0`; a ratio `(X_avg)`-type statement is the only plausible volume-uniform form. (`OPEN` for actual Wilson.)
3. **Depth/square-function inputs `(UFD)_ξ,(LSF),(WLE)_ξ` (report) and `(D2-op)+(GΣ)` (report):** no new proof of these is obtained. The exact separated-link construction of §4 is the product-Haar/operator analogue of the failure of the unnormalised `(GΣ)`/`(WLE)` covering bound at `L→∞`: for `F_k` supported on `k` well-separated links, unweighted layer energy accumulates `k` copies of a positive local defect. report's full-`L^2` product-Gaussian lower bound `\|S\|≥⌊L/(n+1)⌋` (`QUOTE`) is the scalar analogue; our Proposition 5.1 is the Wilson strong-coupling analogue. The ratio/`(X_avg)` version of the weighted covering (replace `\|S\|≤C n'^3` by `S≤(C/n')A`) is not obstructed and remains the correct target.
4. **Reflection positivity:** RP/coarse-law-only obstructions of `BL_BOUND` (`COUNTEREXAMPLE`, `QUOTE` in `RESULTS.md` and report) remain; our results show additionally that even exact product Haar has an unnormalised `(BC_K)` obstruction, so no positivity/ANOVA-only argument can give `(BC_K)` or unnormalised `(SLAB_0)` uniformly in `L`.

---

## 7. Status table

| Item | Label / status |
|---|---|
| Finite-range Z2 Gibbs toy: `D_x≠0`, `(Loc)` with `B_cut` and with one-layer `B_layer` both fail (exact Fractions, `N=10,n'=6,q=2`) | `COUNTEREXAMPLE` (`PROVED` exact arithmetic) |
| `XAVG_RP` §1.2(5) "finite-width coarse boundary support for finite-range Gibbs is `PROVED`" | **false** as a general statement; corrected to exponential tail only |
| Product coarse law ANOVA reduction `N(S),M(S)` and line-counting ratio `N(S)/M(S)≤2d/(n'-1+2d)` | `PROVED` |
| Product-Haar/coarse ratio `Σ_xΔ_{B(x)}≤[2d/(n'-1+2d)]A` (`d=4: 8/(n'+7)≤8/n'`) | `PROVED` |
| Exhaustive `d=1,2` and random/structured `d=4` ratio checks | `NUMERICAL`/exact checks all pass |
| Separated-link `S_k`: `N(S_k)=2k n'^3`, `N/M=2/(n'+1)`, `k=⌊L/(n/2+1)⌋^4` | `PROVED` geometry (+ exact enumeration) |
| report `(SLAB_0)` / report product-Haar `(BC)` `K=2` | **false** (`COUNTEREXAMPLE`); requires `K≥2k` growing with `L` |
| `(Loc)` for actual SU(2) Wilson at `β_W>0` | `OPEN` (expected false); at `β_W=0` trivial `D_x=0` |
| Actual Wilson single-link leakage `a(β_W,n')=(3/4)β_W² n'^2+O(β_W^4)` | `QUOTE` report formal leading term; uniform KP remainder `PROVED-CONDITIONAL`/not re-proved |
| Exact gauge identities: Haar single-link marginal, `E∏f_i²=1`, `D_x(Gf)=G D_x f`, `E[G_i²q_i]=E[q_i]` | `PROVED` |
| Proposition 5.1: literal all-tori `(BL)` fails for Wilson at small `β_W>0` (`\|S\|≥k a`, unbounded `k`) | `PROVED-CONDITIONAL` on uniform positivity (5.5); algebra `PROVED` |
| Gauge-invariant version of the Wilson obstruction | not proved; `CONJECTURE` (not needed for full-`L²` `(BL)`) |
| Ratio `(X_avg)` p=1 compatibility (`a/n'^4=O(β_W²/n'^2)`) | `PROVED` algebra |
| `(BC_K)` / `(X_avg)` / `(BL)` for actual Wilson at weak coupling and along tuning | `OPEN`; no a breakthrough claim |

---

## 8. Files, reproducibility, checks

All files are in `the working archive`; pure Python stdlib; shared files untouched.

- `src/bl_loc_checks.py` - complete checks:
  - **Part A:** exact 4D `T,B,D` counts (`(n'+1)n'^3`, `2n'^3`, `(n'-1)n'^3`) for `n'=4,6,8`; separated-link grids `k=16,256` with `N(S)=k·2n'^3`, `M(S)=k(n'+1)n'^3`, `N/n'^3=2k≥32`.
  - **Part B:** exhaustive `d=1` (`n'=4,6`) and `d=2` (`n'=4,L=3`, all `2^18` subsets), 3000 `d=2` random + `d=4` structured/random ratio tests; all assert `N/M≤2d/(n'-1+2d)`.
  - **Part C:** exact `Fraction` Z2 toy for `N=10,n'=6,x0=0,q=1,2`; asserts `D_x=0` at `q=1`, `D_x≠0` and both `(Loc)` residuals `>0` at `q=2`; factorization error `0`; `N=8,n'=4` aligned case with `B_cut=∅` and error `>0`.
  - **Part D:** leading-term Wilson obstruction illustration.
- `logs/bl_loc_checks.log` - full output; all assertions pass (run time ~20 s).
- Run:
  ```
  cd the working archive
  python3 src/bl_loc_checks.py
  ```

---

## 9. Bottom line

- **Proved unconditionally here:** exact finite-range Z2 counterexample to `(Loc)` (both cut and one-layer versions) and to the `XAVG_RP` finite-range claim; the shell-line product-ANOVA ratio theorem `Σ_xΔ_{B(x)}≤[2d/(n'-1+2d)]A`; the separated-link counterexamples `N(S_k)=2k n'^3` defeating volume-uniform `(SLAB_0)` and product-Haar `(BC_K)` with `K=2`; exact gauge-algebra identities for Wilson product test functions.
- **Conditional on uniform KP positivity `(5.5)`:** literal volume-uniform `(BL)` fails for actual SU(2) Wilson at sufficiently small `β_W>0` (`\|S\|≥k a`, unbounded in `L`), while ratio `(X_avg)` p=1 remains compatible.
- **Open:** actual Wilson `(Loc)`, `(BC_K)`, `(X_avg)`, `(BL)` (true ratio form), weak-coupling and along-tuning behavior; no a breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
