# report - Red-Team 2 (X2): Fibre margin `α_D`, block-Gibbs dictionary, Gaussian convention erratum, and local finite-range zero-mode counterexample

**Slot:** report (Campaign C11, Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23
**Status labels (used once in the ledger §6):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

**Scope.** Actual 4D SU(2) Wilson uniform fibre margin `λ_min(D_block)≥λ_0>0` (equivalently `α_D=‖D_block^{-1}‖≤α_0`) remains **`OPEN`**. The positive statements below are exact operator/measure algebra, exact rational finite-dimensional Gaussian spectra, and one exact local finite-range reflection-positive model-class counterexample. They do not prove or refute an actual-Wilson rung. Independent re-derivation of Campaign C11 inputs found two concrete defects in report (exterior/interior Gaussian operator mismatch; unsound rational PSD routine), both repaired below; report, report and the remaining report claims replicate.

---

## 0. Verdict at a glance

1. **Erratum E181-01 (`PROVED` scope correction).** report §2 / `gauss_chaos.py` used the *interior* cube conditional expectation `P'_x=E[·|φ_x,φ_{x+1}]`, giving `T_in` eigenvalues `Lc − cover(α)/2 ∈ [Lc−1,Lc]` and compressed minima `λ_min(D_in)=1` (`Lc=2`), `2` (`Lc=3`). The M2/v7 operator uses the *exterior* conditional expectation `P'_x=E[·| links outside V'_x]`, giving, on Hermite monomials of support `S`,
   \[
   T_{\rm out} f_\alpha=\frac{w(S)}{n'^d}f_\alpha,\qquad w(S)=\#\{\text{cube anchors meeting }S\},
   \]
   hence `t_out = w(S)/2 ≥ 1` in the 1D `n'=2` model and exact compressed `λ_min(D_out)=1` for every tested `(Lc,m)` - matching report's all-chaos theorem `λ_min(D_block)=1`. At `Lc=3,m=1`, `T_out=I` has eigenvalue `1`, so report's claimed operator bound `(Lc−1)I ≤ T ≤ LcI` is **false** for M2's `T` (it holds for `T_in` only). Their qualitative product-Gaussian uniform-gap conclusion survives and is in fact sharper: `α_D=1` exactly, not merely `≤1/(Lc−1)`. report's 2D Z2 table uses report's exterior convention and is unaffected.
2. **Erratum E181-02 (`PROVED` algorithm defect; repaired).** report `checks.py`/`gauss_chaos.py` `rational_ldl_psd` sets `A[i][k]=A[k][i]=0` *inside* the `i`-elimination loop, corrupting the pivot row `A[k][j]` needed for subsequent `i`. It falsely rejects valid PSD matrices (verified exact: rank-one all-ones `4×4`; the `8×8` rank-2 Gram matrix of §5), so its printed exact PSD brackets are not certified by that routine. Removing `A[k][i]=0` (retaining only `A[i][k]=0`) fixes it; the corrected routine passes all our brackets and reproduces the report interior eigenvalues.
3. **Exact independent spectra.** Exact rational compressed matrices in the non-orthonormal Hermite basis (Gram diagonal `G_α=∏α_i!`) for `Lc=2, m=1..4`; `Lc=3, m=1..3`; `Lc=4, m=1..2`: exterior `λ_min(D_out)=1` in all cases (certified by rational PSD at `1`, non-PSD at `1.001` for `dim_v≤16`), with `λ_max(D_out)` and interior `λ_min(D_in)` tables in §2. This independently reproduces report's interior numbers `λ_min=1,2` (`Lc=2,3`) and report's exterior `λ_min=1`.
4. **New exact structure - block-Gibbs-fibre dictionary (`PROVED`).** With `Λ` the fine anchor set, `|Λ|/n'^d=c_0=(L/n)^d`, and
   \[
   G:=\frac1{|\Lambda|}\sum_{x\in\Lambda}P'_x\quad(\text{uniform random-scan cube heat-bath}),
   \]
   one has exactly `T=c_0(I−G)`, `<f,Tf>=(c_0/|Λ|)∑_x‖(I−P'_x)f‖²` (the scaled Dirichlet form of `G`), and on mean-zero functions `λ_min(T)=c_0(1−λ_2(G))`. Since `D_block` is the compression of `T` to `H_v⊂1^⊥`,
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block})\ge c_0\,(1-\lambda_2(G)).\ }
   \]
   Thus any uniform Poincaré/LSI gap `γ_0≤1−λ_2(G)` for the cube block Gibbs sampler on a tower transfers to uniform fibre margin `λ_0=c_0γ_0` (fixed aspect `c_0≈16` in 4D). Conversely a soft fibre mode is an approximate eigenvalue-`(1−λ/c_0)` eigenfunction of `G` in `H_v`. Product-Gaussian exterior saturates this: `1−λ_2(G)=1/Lc=ρ`, `c_0=Lc`, giving `λ_min=1`.
5. **New counterexample - local finite-range reflection-positive hidden fibre zero mode (`COUNTEREXAMPLE`, model class).** On `N=L^d` coarse blocks with cube volume `V=n^d<N`, let fine block variables be `(c_y,d_y)`, `c_y` iid Rademacher/Gaussian, and constrain the fibre spins `d_y∈{±1}` by the nearest-neighbour hard equality `d_y=d_z` on every block-lattice edge (the `β=∞` ferromagnetic Ising Gibbs measure `μ_d=½(δ_+ +δ_-)`), independent of `c`. The measure is positive, finite-range (nearest-neighbour at fixed block spacing `b=2`), and reflection-positive (for `f` supported on half `A`, `E[f θf]=½∑_{σ=±1}(E_{c_A}f(c_A,σ))²≥0`). Let `f=d_{y_0}=σ`. Then `E[f|c]=0`, so `f∈H_v`; and every cube `S_x` with `V<N` has nonempty exterior containing some `d_z=σ=f`, so `P'_x f=f` for every `x`. Hence
   \[
   (I-P'_x)f=0\ \forall x,\qquad T f=0,\qquad D_{\rm block}f=0,\qquad \lambda_{\min}(D_{\rm block})=0,\quad \alpha_D=\infty
   \]
   on every torus and every legal tower (`d=1,2,4` finite checks in `checks.py`). This upgrades report's nonlocal hidden-global-mode law to a local finite-range RP Gibbs specification, answers their open item 4 affirmatively, and refutes any proof of uniform fibre margin using only positivity, reflection positivity, gauge invariance (tensor with any gauge-invariant fine law / spectator gauge sector) and finite-range locality. It is **not** pure-gauge Wilson: actual Wilson has positive coupling between coarse and fibre sectors; uniform Wilson `α_D` stays `OPEN`.
6. **Consumer constants replicated and sharp (`PROVED`).** report's sandwich `W/τ ≤ κ ≤ α_D W` (`W=‖A^{-1/2}C^*CA^{-1/2}‖`, `τ=‖D‖`, `α_D=1/λ_min(D)`, `c_0=|Λ|/n'^4`, `α=‖T^{-1/2}PT^{-1/2}‖`) and report's Schur sandwich `(1−κ)D⪯S_V⪯D`, `α_D≤α≤α_D/(1−κ)` are exact and sharp on scalar blocks; S1/S2 show both fibre factors are necessary. For the mass-gap routeI SDPI consumer: `(W)_K` plus `α_D≤α_0` and `κ≤κ_0<1` gives
   \[
   \kappa\le\alpha_0K/n'^2,\qquad
   \delta^2\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
   \le\frac{\alpha_0^2\beta_0K}{(1-\kappa_0)^2\,n'^2},
   \]
   and in coarse-side units `K_1=α_0K/4` for the fixed-margin dyadic Gram closure (`n'=2n_{j-1}`). Conversely `M2_{K'}` gives `(W)_{τK'}⇒(W)_{c_0K'}`; exact equivalence loss is `cond(D)=τ/λ_min(D)≤c_0α_D`.

---

## 1. Setup and replication of exact algebra

Fine torus `Λ_fine` side `M=2L`, cube side `n'=2n`, cube conditional expectation `P'_x=E[·|ext_x]` given links outside cube `V'_x`, `Q=E[·|c]`, `P=I−Q`, `H_v=ran P`, `H_c=ran Q`,
\[
T=\frac1{n'^d}\sum_{x\in\Lambda_{\rm fine}}(I-P'_x)=\begin{pmatrix}A&C^*\\C&D_{\rm block}\end{pmatrix},\qquad
T=\frac{c_0}{|\Lambda_{\rm fine}|}\sum_x(I-P'_x)\ \text{with }c_0=\frac{|\Lambda_{\rm fine}|}{n'^d}=\Big(\frac{L}{n}\Big)^d.
\]
`D_block=PTP|_{H_v}`; `W(g)=‖C^*g‖²/A(g)`, `W=sup_g W(g)`, `κ=‖A^{-1/2}C^*D^{-1}CA^{-1/2}‖`, `τ=‖D‖`, `α_D=‖D^{-1}‖`, `S_V=D−CA^{-1}C^*`, `α=‖T^{-1/2}PT^{-1/2}‖=1/λ_min(S_V)`.

The independent scalar checks in `checks.py` §B verify:
- `W/τ=κ=α_D W` and `α_D≤α≤α_D/(1−κ)` on several rational scalar blocks; non-scalar `A=2, C=(1,1), D=diag(1,4)` gives `W=1, τ=4, α_D=1, κ=5/8` (`1/4<5/8<1`).
- S1 `T=[[1,1/n'],[1/n',2/n'^2]]`: `W=1/n'^2` so `(W)_1` holds, `κ=1/2`, `α_D=n'^2/2`, `α=n'^2`; M2 fails for `K'<n'^2/2`.
- S2 `T=[[1,1],[1,n'^2]]`: `κ=1/n'^2` so `M2_1` holds, `W=1`, `τ=n'^2`; `(W)_K` fails for `K<n'^2`.
- Scaling `T↦λT`: `W/τ` and `α_DW` invariant; every quoted `(W)` constant must state `T=n'^{-4}∑R_x` normalization.
- Exact Schur bound `(1−κ)D⪯S_V⪯D` adds nothing new to the scalar tests but confirms `D_block` margin equivalent to Schur margin once `κ≤κ_0<1`, with sharp factor `1/(1−κ_0)`.

These replicate report and report §1 without change.

---

## 2. Product-Gaussian exact rational spectra and convention erratum

Model: `Lf=2Lc` iid standard Gaussians `φ_i`; coarse variables `c_j=(φ_{2j}+φ_{2j+1})/√2`; cube side `n'=2`; `T=(1/2)∑_{x∈Z_{Lf}}(I−P'_x)`. Hermite monomials `H_α` are orthogonal with Gram `G_α=∏α_i!`. Coarse subspace columns `B`; vertical nullspace `V` of `B^T G`; compressed `(D,G_v)=(V^T G T V,V^T G V)`. Two conventions were compared:
- **Exterior (M2/v7):** `P'_x=E[·|outside cube]`; `P'_x H_α=H_α` iff cube disjoint from `supp α`, else `0`. Thus `(I−P'_x)H_α=H_α` iff cube meets support, and `t_out(α)=w(supp)/2`, `w=# cubes meeting supp`, range `[1,Lc]`.
- **Interior (report §2):** `P'_x=E[·|φ_x,φ_{x+1}]`; `P'_x H_α=H_α` iff `supp α⊆{x,x+1}`, else `0`. Thus `t_in(α)=Lc−cover(α)/2`, `cover=# cubes containing supp`, range `[Lc−1,Lc]`.

Exact output (`checks.py` §A; rational matrices, float display, exact rational PSD brackets for `dim_v≤16`; `None` bracket means not rational-bracketed in this run, only exact-matrix Jacobi display):

| `Lc` | `m` | `dim`/`dim_v` | exterior `λ(D_out)` | exterior `λ_min` bracket | interior `λ(D_in)` | interior `λ_min` bracket | `t_out` | `t_in` |
|---:|---:|---:|---|---|---|---|---|---|
| 2 | 1 | 4/2 | `[1,1]` | `[0.999,1.001)` | `[1,1]` | `[0.999,1.001)` | `{1}` | `{1}` |
| 2 | 2 | 10/7 | `[1,2]` | `[0.999,1.001)` | `[1,2]` | `[0.999,1.001)` | `{1,3/2,2}` | `{1,3/2,2}` |
| 2 | 3 | 20/16 | `[1,2]` | `[0.999,1.001)` | `[1,2]` | `[0.999,1.001)` | same | same |
| 2 | 4 | 35/30 | `[1,2]` | (float only) | `[1,2]` | (float only) | same | same |
| 3 | 1 | 6/3 | `[1,1]` | `[0.999,1.001)` | `[2,2]` | `[1.999,2.001)` | `{1}` | `{2}` |
| 3 | 2 | 21/15 | `[1,2]` | `[0.999,1.001)` | `[2,3]` | `[2,2.001)` | `{1,3/2,2}` | `{2,5/2,3}` |
| 3 | 3 | 56/46 | `[1,3]` | (float only) | `[2,3]` | (float only) | `{1,3/2,2,5/2,3}` | `{2,5/2,3}` |
| 4 | 1 | 8/4 | `[1,1]` | `[0.999,1.001)` | `[3,3]` | `[2.999,3.001)` | `{1}` | `{3}` |
| 4 | 2 | 36/26 | `[1,2]` | (float only) | `[3,4]` | (float only) | `{1,3/2,2}` | `{3,7/2,4}` |

Exact PSD certificates for `Lc=2,m=1,2,3`, `Lc=3,m=1,2`, `Lc=4,m=1`: `Bd−Gv` PSD and `Bd−(1001/1000)Gv` non-PSD, so `λ_min(D_out)=1` exactly. report interior maxima/minima (`Lc=2`: `1,2`; `Lc=3`: `2,3`) and coarse spectra `A` (`Lc=2,m=2: [1.25,1.75]`, etc.) reproduce in the table (`checks.py` prints coarse `A_out` too).

**Erratum E181-01 details.** At `Lc=3,m=1`: `t_out={1}` so `T_out=I`, `D_out=I`, while `t_in={2}` so report's `λ_min(D)=2` is the interior operator. At `Lc=3,m=2`: `max t_out=2` vs `max t_in=3`; at `Lc=4,m=2`: `max t_out=2` vs `max t_in=4`. Hence report's `(Lc−1)I≤T≤LcI`, table `λ_min=2`, `α_D=1/2` at `Lc=3`, and PSD brackets describe `T_in`, not M2's `T_out`. The repaired statement for M2 is report's theorem: `λ_min(D_out)=1` for all chaos `m≥1` and all finite legal models; the uniform-gap conclusion is not endangered.

**Erratum E181-02 details (`checks.py` §E).** Run `rational_ldl_psd_buggy` of report pattern on the `4×4` rank-one all-ones matrix: it returns `False`; the corrected routine returns `True`. On the `8×8` exact PSD rank-2 Gram of the reflection pairing: buggy `False`, corrected `True`. Cause: after first elimination `i`, `A[k][i]=0` deletes entries of pivot row `A[k][j]` used by later `i`; in exact arithmetic this changes the Schur complement. Numerical Jacobi eigenvalues in report appear correct (we match their values), but their exact-certificate claim must be re-run with the one-line repair. report `checks.log` 161 PASS does not detect this because their tested matrices either had no triggering zero-pivot/rank structure or the corrupted elimination still left positive diagonals.

---

## 3. Block-Gibbs dictionary theorem

**Theorem 3.1 (`PROVED`).** Let `|Λ|=M^d` be the set of fine cube anchors (`M=2L`), `P'_x` exterior conditional expectations, `G=(1/|Λ|)∑_{x∈Λ}P'_x`, and `c_0=|Λ|/n'^d=(L/n)^d`. Then:
1. `T=c_0(I−G)`; for all `f`, `<f,Tf>=c_0(1/|Λ|)∑_x‖(I−P'_x)f‖²`.
2. On mean-zero functions, `λ_min(T)=c_0(1−λ_2(G))`. Since `D_block=PTP|_{H_v}` and `H_v⊂1^⊥`,
   `λ_min(D_block) ≥ c_0(1−λ_2(G))`.
3. Consequently a uniform gap `1−λ_2(G)≥γ_0>0` for the uniform random-scan cube heat-bath on a tower with `c_0≥c_{0,\min}` (automatic at fixed aspect; grows in 4D if aspect grows) implies uniform fibre margin `λ_min(D_block)≥c_{0,\min}γ_0`. Conversely a vector `f∈H_v` with Rayleigh quotient `λ` is an approximate eigenfunction of `G` at `1−λ/c_0`.

*Proof.* `P'_x` are self-adjoint idempotents (`L²(μ')` orthogonal projections) and `G` is self-adjoint; `T=n'^{-d}∑(I−P'_x)=(|Λ|/n'^d)(I−G)=c_0(I−G)`. Dirichlet form identity immediate; spectral inf on `1^⊥` gives (2); compression inequality `inf_{H_v}<f,Tf>/‖f‖² ≥ inf_{1^⊥}<f,Tf>/‖f‖²`. ∎

Checks for product Gaussian exterior (`checks.py` §C): for every monomial `α` in `Lc=2..4, m≤3`, `t_out=c_0(1−g)` with `c_0=Lc` and `g=#disjoint cubes/Lf`; the single-site chaos gives `t_out=1`, so `1−λ_2(G)=1/Lc=ρ`, gap `=ρ`. This is a clean consumer bridge: known uniform LSI/Poincaré bounds for a cube block Gibbs sampler transfer directly to `α_D`, and the local Ising zero mode of §4 is precisely a failure of its cube Gibbs gap in the fibre sector.

---

## 4. Local finite-range reflection-positive hidden fibre zero mode

**Proposition 4.1 (`PROVED`; `COUNTEREXAMPLE` in positive finite-range block/fibre Gibbs class).** Let `L>n≥1`, `d≥1`, coarse torus `Λ=Z_L^d` (`N=L^d` blocks), cube `V=n^d<N`. On each block `y` take fine/block variables `(c_y,d_y)` with `c_y` iid symmetric `{±1}` (or `N(0,1)`) and `d_y∈{±1}` constrained by `d_y=d_z` for every nearest-neighbour block edge (equivalently `μ_d=½(δ_+ +δ_-)`, the `β=∞` nearest-neighbour ferromagnetic Ising Gibbs measure; product independent of `c`). Then:
1. `μ` is positive, finite-range (nearest-neighbour in blocks, fixed range `b=2` fine sites), and reflection-positive: for `f` supported on one half `A`, with `θf` reflected to `θA`,
   `∫ f θf dμ=½∑_{σ=±1}(E_{c_A}f(c_A,σ))²≥0`.
2. `f:=d_{y_0}` satisfies `E[f|c]=0`, so `f∈H_v`.
3. For every `x`, the exterior `Λ\S_x` is nonempty and contains some `d_z=σ`; hence `P'_x f=f`, `(I−P'_x)f=0`, `Tf=0`, `D_block f=0`, `λ_min(D_block)=0`, `α_D=∞` on every torus and every legal tower. In the fine pair coordinates `x_{y,0}=(c_y+d_y)/√2`, `x_{y,1}=(c_y−d_y)/√2`, this is the `b=2` straight-path block/fibre geometry; the constraint is local in fine pair differences `d_y=(x_{y,0}−x_{y,1})/√2`.
4. Tensor with any independent gauge-invariant fine gauge law (gauge acts trivially on the scalar block variables, or add an independent gauge sector) gives a gauge-invariant local finite-range RP measure with the same fibre zero mode. It is `COUNTEREXAMPLE` to any theorem deriving uniform `λ_min(D_block)>0` from positivity + RP + gauge invariance + finite-range locality alone. It is not pure-gauge 4D SU(2) Wilson: Wilson couples coarse and fibre fields at every link/plaquette with strictly positive density, so this does not refute actual Wilson `α_D`.

**Zero-temperature caveat and finite-temperature remark.** The measure has hard constraint (zero density outside the two ground-state configurations) but is a legitimate finite-range Gibbs measure at `β=∞`. For every fixed finite torus `(L,n)`, strictly positive ferromagnetic Ising `μ_β` converges to `μ` as `β→∞`; continuity of the finite-dimensional compressed spectrum gives `λ_min(D_block(μ_β))→0` as `β→∞` (e.g. for each `ε>0` some finite `β` gives `<ε`). Whether there is a fixed finite `β>β_c` with uniform-in-tower decay (expected `~exp(−cβ n^{d−1})` by Peierls/domain-wall droplets) is left `PROOF SKETCH WITH GAPS`; the exact finite-range `β=∞` counterexample suffices for the model-class obstruction.

Combinatorial finite checks (`checks.py` §D): nonempty exterior `V<N` for `d=1,2,4`, `L=2..6`, `n=1..L−1`; explicit `3×3`, cube `2×2` exterior determinacy; reflection-pairing Gram PSD (corrected rational test).

---

## 5. Red-team verdict card on C11

| Item | Source | Verdict after independent replication |
|---|---|---|
| Product-Gaussian exterior `λ_min(D_block)=1` all chaos; exact rational matrices; product Haar `≥1` | report | `PROVED` (replicated; table §2; correction E181-01 repairs report §2) |
| Schur sandwich `(1−κ)D⪯S_V⪯D`, `α_D≤α≤α_D/(1−κ)`; sharp scalar equality | report §1 | `PROVED` (replicated exact Fraction checks) |
| `(W)↔M2` sandwich `W/τ≤κ≤α_DW`; S1/S2 sharp; equivalence loss `cond(D)≤c_0α_D` | report | `PROVED` (replicated exact Fraction checks) |
| RP-Gaussian scaling `ρ=6K/n'^2`: `(W)_K`, `α_D~n'^2/(5K)→∞`, `κ→1/5`; legal embedding | report §4 | `PROVED` model-class `COUNTEREXAMPLE` (exact algebra; unaffected by E181-01/02) |
| Product-Gaussian interior spectrum/brackets `λ_min=2` (`Lc=3`), `(Lc−1)I≤T≤LcI` as M2 | report §2/checks | `COUNTEREXAMPLE`/erratum E181-01: wrong conditional-expectation convention; valid only for `T_in` |
| `rational_ldl_psd` exact PSD certificates | report checks/gauss_chaos | `COUNTEREXAMPLE`/erratum E181-02: false-negative bug on PSD matrices; repaired one-line proof/checker |
| 2D Z2 `4×2` table `λ_min(D)` 1→1.31444, `α_D` 1→0.76078; `λ_min(S_V)=1` | report §3; report log | `NUMERICAL` finite toy on exterior convention; earlier working reports overlapping values agree (`m=0,1/2,4/5`); unchanged |
| Hidden global mode nonlocal | report §5 | `COUNTEREXAMPLE`; superseded/strengthened by local finite-range RP Prop. 4.1 |
| vMF moments `Var_tan~1/B`; compression neutral | report §4 | `PROVED`/`QUOTE`; no uniform bound from vMF or compression alone |
| Block-Gibbs dictionary `T=c_0(I−G)`, `λ_min(D_block)≥c_0(1−λ_2(G))` | new §3 | `PROVED` |
| Local finite-range RP zero fibre mode (`β=∞` Ising fibre, exact) | new §4 | `PROVED` algebra/finite checks; `COUNTEREXAMPLE` model class |
| Actual 4D SU(2) Wilson uniform fibre margin along tower | campaign target | `OPEN` (no a Clay-level result/a breakthrough claim) |

---

## 6. Consumer bridge / explicit constants

1. **mass-gap routeI SDPI.** On a tower with `(W)_K` (`W≤K/n'^2`), uniform `α_D≤α_0`, `κ≤κ_0<1`, `β_0` bounded:
   `κ≤α_0K/n'^2`, and `δ²≤α_Dβ_0κ/(1−κ)²≤α_0²β_0K/[(1−κ_0)²n'^2]`. In coarse-side units `n'=2n_{j-1}`, `K_1=α_0K/4` feeds the fixed-margin dyadic Gram closure (`κ_j≤K_1/n_{j-1}`); summability follows from `1/n_{j-1}^2≤1/n_{j-1}` for fixed margin, and the stronger `1/n^2` rate matches the flat-face Wilson `1/64` benchmark (report).
2. **Reverse transfer.** `M2_{K'}` implies `(W)_{τK'}≤(W)_{c_0K'}`; with Schur `α_D≤α≤α_D/(1−κ)` and `κ≤κ_0`, uniform Schur margin and uniform fibre margin are equivalent with loss `1/(1−κ_0)`.
3. **Poincaré/LSI transfer.** If a cube block-Gibbs Poincaré constant `C_P` is uniform (`γ_0=1/C_P`), then `λ_min(D_block)≥c_0/C_P` and `α_D≤C_P/c_0`; for 2D gauge models where 2D LSI/block Gibbs estimates exist this supplies an explicit route to `α_D` on those testbeds (not actual 4D Wilson).
4. **Obstruction calibration.** Any proof of uniform Wilson `α_D` must use a Wilson-specific mechanism that fails in Prop. 4.1: either coupling between coarse and fibre sectors (no fibre-only hard phase), a uniform cube-Gibbs gap, or a separate lower bound on `λ_min(D_block)` beyond positivity/RP/locality/compression. The local zero mode gives a sharp necessity witness; the block-Gibbs dictionary gives the exact spectral quantity to estimate.

---

## 7. Reproducibility

From `the working archive`:
```sh
python3 w38_181_checks.py       # 138 PASS / 0 FAIL -> w38_181_checks.log
```
Pure Python 3 stdlib; deterministic; no reads outside the slot (inputs from report reports were read for audit only; no external source; no unlicensed material copied; credits: report, report, report internal statements re-derived). All actual-Wilson claims remain `OPEN`. Public submission via `submit_public.py --wave report --slot report`; `the public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
