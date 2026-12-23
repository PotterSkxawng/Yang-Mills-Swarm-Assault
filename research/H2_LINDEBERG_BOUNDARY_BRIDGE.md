# report - E2 Exploit-Bridge, Opening 24 (Lindeberg/cumulant boundary budget)

**Slot:** report · **Role:** E2 Exploit-Bridge · **Wave:** report · **Date:** 2026-12-23
**Status:** COMPLETE (exact toy/algebra/arithmetic results + public submission prepared; actual 4D SU(2) Wilson inputs remain `OPEN`).

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: mass-gap routeI/H2 remains `OPEN`.** No unconditional Wilson theorem, no breakthrough result is claimed, and no Wilson counterexample is produced. The open analytic inputs are still `(G0)` (all-chaos Gaussian/Maxwell baseline), `(BC)` (normalized bulk-cancelled boundary source), `(XS)` (relative form bounds), `(P)` (uniform spectral gap), plus control of non-Wilson intermediate laws. report's verified survey adds **no** external estimate for `E/H1/H2/P` (all external 4D claims are fixed-spacing/strong-coupling or unrefereed conditional reductions; rStation #10 Dobrushin `β<1/9` is `CLAIMED`, unrefereed, no licence - cite only; no new input).

2. **New exact transferable theorem 1 - d-dimensional product-spin diagonalization (`PROVED`).** The report exact rational diagonalization is extended from 1D two-state blocks to **every dimension `d≥1`**, block size `B=2^d`, arbitrary product bias `t`, and arbitrary torus/cube geometry. In the orthonormal product basis `ψ_S`, all three split forms are simultaneously diagonal with
   \[
   a_S=1-\lambda_S^2,\quad b_S=\lambda_S^2\rho_{T(S)},\quad c_S=\gamma_S,\quad
   \lambda_S^2=\prod_{y:k_y\ge1} r_{k_y}(t),\quad
   r_k(t)=\frac{t^{2(B-k)}(1-t^2)^k}{1-t^{2B}} .
   \tag{0.1}
   \]
   Exact checks: 45 full d=1 triples (all subsets, `N=4`, `p=2/3,3/4`, `n=1,2`), 24 diverse d=2 subsets (`m=(2,1), n=(1,1)`, `p=2/3`), an exhaustive d=2 `m=(2,2), n=1` scan (65,535 modes, `heavy_d2.py`), and an exact d=4 `m=2^4, n=1` global-max proof. At `t²=1/9` the per-block factor is simply `r_k=8^k/(9^B-1)`.

3. **New exact transferable theorem 2 - 4D exact transfer ratio and global density-ratio comparison (`PROVED`/exact arithmetic + `COUNTEREXAMPLE` to sharpness of global `κ` transfer in the toy).** On the 4D product-spin torus `m=2^4, n=1` (`N=256` fine spins, 16 blocks of `2^4` sites), the single-site mode is the **global** maximizer of `C_A^{min}` (proof: any nonempty `S` hits `≥16` of 256 fine cubes; `hit=16` iff `S` is one site; any multi-site `S` has `a/c≤256/17<16(1-r_1)`). Hence
   \[
   C_A^{\min}(t)=\frac{16}{1}\bigl(1-r_1(t)\bigr),\qquad
   \frac{C_A^{\min}(t)}{C_A^{\min}(0)}=1-r_1(t)=1-\frac{t^{30}(1-t^2)}{1-t^{32}},
   \tag{0.2}
   \]
   volume-independent in the torus, whereas the global `L∞` density-ratio factor is `κ=(p/q)^{256}` and report's `κ³=(p/q)^{768}` (`=2^{768}` at `p=2/3`). For every tested `t∈(0,1)`, the true optimum ratio is `≤1` while `κ³` is astronomically larger (`COUNTEREXAMPLE` to any claim that the global density-ratio factor is sharp or its volume growth reflects genuine H2 drift; exact finite-measure statement, not a Wilson counterexample). D=1 reproduces report exactly; d=2 exhaustive `m=(2,2)` gives `C_A^{min}=104832/26240=3.995121951…` (single-site) and `C_B^{min}(1.1 C_A^{min})=59904/183065=0.327228…` (exact rational, `heavy_d2.log`).

4. **New exact transferable theorem 3 - boundary-only vs global density-ratio budget under finite cumulant matching (`PROVED` arithmetic + exact two-point factor identities; `COUNTEREXAMPLE` to finite-order matching routes).** For the product local factor `r=1+εσ` (`σ=±1` mean zero, `0<ε<1`) on `k` sites:
   \[
   \log\kappa=k\log\frac{1+\varepsilon}{1-\varepsilon}=2k(\varepsilon+\varepsilon^3/3+\cdots),\qquad
   \mathrm{KL}=k\sum_{m\ge1}\frac{\varepsilon^{2m}}{(2m-1)(2m)}
   =\frac{k\varepsilon^2}{2}+O(k\varepsilon^4).
   \tag{0.3}
   \]
   A perturbation that matches all lower orders and first departs at amplitude `a^M` is exactly `ε=a^M` above. Along the two-loop tuning `β_j=c_tune j`, `a_j=g_j²/4=c0/(4j)`, `n_j=2^{j+1}` (`c0=12π²/(11 log 2)`):
   - **Global `L∞` budget:** `P_touch=6n²(n+1)²=Θ(n^4)`, so `log κ_j=Θ(16^j/j^M)→∞` for **every fixed `M≥1`**.
   - **4D boundary-only `L∞` budget:** exact 4D plaquette counts (`PROVED`, quoted/checked) `P_bdry=24n³`, `P_touch=6n²(n+1)²`, boundary fraction `4n/(n+1)²=4/n-8/n²+…`; hence `log κ_bdry,j=Θ(8^j/j^M)→∞` for **every fixed `M≥1`**. Even the boundary KL `Θ(8^j/j^{2M})→∞` in 4D.
   - **1D boundary contrast:** `O(1)` boundary sites make DR `Θ(j^{-M})` summable iff `M>1`, while KL `Θ(j^{-2M})` is summable for all `M≥1`. Thus `L∞` DR loses one full matching order vs KL in 1D, and in 4D no finite cumulant matching order makes either boundary route summable.
   This sharpens report/178/181 from finite-order examples to an all-`M`, dimension-separated threshold. Only the **normalized form-level source** `(BC)` (`q>0`, or `q=0,p<0` in the `g²`-weighted channel) remains summable in 4D.

5. **New exact transferable theorem 4 - degree-weighted operator boundary coherence `(BC)` on product ANOVA (`PROVED`).** In the product-Haar block ANOVA on fine cubes of side `n'=2n` in `d` dimensions, let `Q_x` be the boundary-layer projection and expand `F=Σ_A c_A χ_A`. Then exactly `Σ_x||Q_xF||²=Σ_A m(A)|c_A|²`, and for every block set `A`:
   \[
   m(A)\le |A|\,C_{\rm cut}(d,n),\qquad C_{\rm cut}(d,n)=(2n+1)^d-(2n-1)^d,
   \tag{0.4}
   \]
   with equality for separated sparse bundles. In d=4, `C_cut=(2n+1)^4-(2n-1)^4=8(2n)^3+16n=8(n')^3+16n`, so `(BC)` holds on every fixed ANOVA/chaos degree `k` with **L-independent** constant `K=k(8+2/n²)`, while unbounded degree fails (sharp report sparse bundle). This identifies precisely what survives of the failed `(BC_K)`: a degree-resolved operator estimate, not a raw incidence count; actual Wilson all-chaos remains `OPEN`.

6. **Exact constant budget bridge (`PROVED` arithmetic; `PROVED-CONDITIONAL` theorem quote/repair).** `Σ_{j≥1} g_j²/n_j = c0 log 2/2 = 6π²/11 = 5.383420582…` exactly; with the exact 4D boundary fraction `b_4(n)=4n/(n+1)²`, `Σ_j g_j² b_4(n_{j-1}) = 22.328495174…` (convergent; see table/log). Under `(G0)+(P)+(XS)+(X)` and a `g²`-weighted boundary source `(BC)` with `L(n)=O(1/log n)` or `O(n^{-q})`, `q>0` (correcting `H2_NONGAUSSIAN_RG` O2 as in report), `C_A` is uniformly bounded and `∏_j C_{B,j}≤Γ<∞`; any uniform bulk term `d_∞>0` or boundary `L(n)=O(1)` diverges (`PROVED` arithmetic). Actual Wilson `(BC)`/`(G0)` remain `OPEN`.

7. **Bottom line.** The bridge moves the consumer chain (Opening 20/24 → mass-gap routeI H2, adjacent opening 19 `(BL)/X_avg`) by **closing off dead budget routes rigorously** (global `L∞`, boundary-only `L∞`, and any finite cumulant-matching order in 4D), by supplying an **exact 1D/4D product-spin testbed** with rational constants and local extremizers, and by giving the **degree-resolved operator BC lemma** that explains the report failure and states what a Wilson proof must replace it by. It does not supply the missing actual-Wilson `(G0)/(BC)/(XS)/(P)`.

---

## 1. d-dimensional product-spin diagonalization (`PROVED`)

### 1.1 Setting and theorem

Let `d≥1`, coarse torus `Λ_m=∏_{i=1}^d Z_{m_i}`, fine torus `Λ_{2m}=∏ Z_{2m_i}`, block size `B=2^d`; block `y∈Λ_m` contains fine sites `2y+{0,1}^d`. Coarse variable `c_y=∏_{i∈block y} X_i`. Fine torus product law `μ=⊗ ν_p`, `ν_p(+1)=p`, `ν_p(-1)=q`, `t=p-q=2p-1`, `s²=1-t²`. Coarse/Fine cubes: coarse side `n_i` blocks (`Y_y=∏{y_i,…,y_i+n_i-1}`), fine side `2n_i` sites (`W_x=∏{x_i,…,x_i+2n_i-1}`), periodic windows in `Λ_m`/`Λ_{2m}`. Forms:
\[
A(f)=\mu\operatorname{Var}(f\mid c),\quad
B(f)=\frac1{m^d}\sum_y \mu^c\big((Qf-R_yQf)^2\big),\quad
C(f)=\frac1{(2m)^d}\sum_x \mu\big((f-P_xf)^2\big),
\]
where `Qf=E[f|c]`, `R_y` conditions on coarse links outside the coarse cube `Y_y`, `P_x` on fine sites outside the fine cube `W_x`.

Define the orthonormal product basis `ψ_S(X)=∏_{i∈S}(X_i-t)/s` for `S⊆` fine sites. For a block `y`, let `k_y=|S∩block y|` and `T(S)={y:k_y>0}`; let `γ_S=#{x:W_x∩S≠∅}/(2m)^d`, `ρ_T=#{y:Y_y∩T≠∅}/m^d`.

> **Theorem 1.1 (`PROVED`).** All three forms `A,B,C` are diagonal in `{ψ_S}` with eigenvalues (0.1). `a_S=1-λ_S²`, `b_S=λ_S²ρ_{T(S)}`, `c_S=γ_S`, where `r_k(t)=t^{2(B-k)}(1-t²)^k/(1-t^{2B})` and blocks with `k_y=0` contribute factor 1 to `λ_S²`.

**Proof.** On one block `span{1,c_y}` has orthonormal basis `{1,e_c}`, `e_c=(c_y-t^B)/√(1-t^{2B})`; expanding `c_y=∏_{i∈block}(t+sψ_i)` in the product basis gives `⟨ψ_{S_y},e_c⟩=t^{B-k}s^k/√(1-t^{2B})`, squared `r_k(t)`; tensoring over blocks gives `λ_S²=||Qψ_S||²` and `a_S=1-λ_S²`. `P_x`/`R_y` are conditional expectations onto coordinate subsets of a product measure, hence in the centered product basis `(I-P_x)ψ_S` has squared norm `1` iff `W_x∩S≠∅`, and `(I-R_y)Qψ_S` has squared norm `λ_S²` iff `Y_y∩T(S)≠∅`; averaging yields `b_S,c_S`. ∎

At `t²=1/9` (i.e. `p=2/3`) and `B=2^d`: `r_k=8^k/(9^B-1)`; in particular d=1 gives `r_1=1/10,r_2=4/5` (`τ=(1-t²)/(1+t²)=4/5`), matching report's `((1-τ)/2)^{k1}τ^{k2}`.

### 1.2 Exact checks and d=4 extremality

- **d=1 exhaustive brute (`checks.py` §1):** `m=2, n=1,2, p=2/3` and `m=2,n=1,p=3/4`: all `15` nonempty subsets each, 45 exact triples `(A,B,C)=(a_S,b_S,c_S)` in `Fraction` arithmetic - **PASS**.
- **d=2 diverse exact check:** `m=(2,1), n=(1,1), p=2/3` (8 fine spins, 2 blocks): 24 deterministic diverse subsets (single sites, blocks, unions, complements) - exact equality - **PASS**. The exhaustive 2-block 255-subset frontier is also in `checks.py` §2.
- **d=2 heavy exhaustive (`heavy_d2.py`):** `m=(2,2), n=(1,1), p=2/3` (16 fine spins, 4 blocks): all 65,535 nonempty modes scanned in exact integer arithmetic; `C_A^{min}=4(1-8/6560)=104832/26240=819/205=3.995121951…`, attained at a single site (`hit=4` of 16 fine cubes, `c=1/4`); `C_B^{min}(1.1,1.25,2)=59904/183065, 59904/187001, 59904/197825`. (In this toy `C_B^{min}<1` is allowed; `C_B≥1` is not a general product-spin fact.)
- **d=4 exact single-block/global proof:** `m=(2,2,2,2), n=(1,1,1,1)` (fine side 4, `N=256` sites, 16 blocks of 16). For a single site `γ=ρ=1/16`, `k=1`, `a=1-r_1`, `r_1=8/(9^16-1)`. Any nonempty `S` has `γ≥16/256=1/16`, with equality iff `S` is a single site (distinct sites have distinct sets of 16 fine cubes containing them). Any multi-site `S` has `γ≥17/256` and `a≤1`, so `a/c≤256/17=15.0588…<16(1-r_1)=16-6.907×10^{-14}`. For `γ=1/16`, `S` is a single site and `a=1-r_1`. Hence the single site is the **global** maximizer of `C_A^{min}` (`PROVED` combinatorially; no enumeration needed).

### 1.3 Exact 4D table (`checks.py` §2, exact `Fraction` ratios)

`C_A^{min}(t)/C_A^{min}(0)=1-r_1(t)`, `r_1(t)=t^{30}(1-t²)/(1-t^{32})`; `p=(1+t)/2`, `q=(1-t)/2`, `N=256`, report global factor `κ³=(p/q)^{3N}`.

| `t` | `1-r_1(t)` exact / decimal | `log10 κ³` (global) |
|---:|---:|---:|
| `1/3` | `231627523606479/231627523606480 = 0.999999999999996` | `231.19` |
| `1/2` | `1431655764/1431655765 = 0.999999999302` | `366.43` |
| `3/5` | `1455191201131791282775/1455191407022923377424 = 0.999999858513` | `462.38` |
| `2/3` | `370602105035085/370603178776909 = 0.999997102718` | `536.81` |
| `4/5` | `2583804591974643524025/2584957513479250371001 = 0.999553988219` | `732.86` |
| `9/10` | `5040046535393598928872134562100/5082437693668815132386428995301 = 0.991659286187` | `982.08` |
| `19/20` | `8648976472849279845687081852246838016400/8879443090746475060732591371652771309801 = 0.974044924266` | `1221.94` |

The exact `t=1/3` optimum `C_A^{min}(t)=231627523606479/14476720225405=16(1-8/(9^{16}-1))` (from `checks.log`), with `C_A^{min}(0)=16`. Because of the `t^{30}` factor (block size 16), `r_1` is tiny until `t` is very close to 1; the exact optimal transfer ratio stays `≤1` and volume-independent, while `κ³` grows as `10^{231}-10^{1222}`. This is an exact finite-measure counterexample to sharpness of global `κ`-transfer in the product class (not a statement about actual Wilson).

---

## 2. Boundary-only vs global density-ratio budget and finite cumulant matching (`PROVED`)

### 2.1 Exact two-point factor identities

Let `σ∈{±1}` with `ν_0(σ=+1)=ν_0(σ=-1)=1/2`; local density `r_ε(σ)=1+εσ`, `0<ε<1`; product over `k` sites. Then `E_0 r=1`, `log r_ε(±1)=log(1±ε)`, and:
\[
\log\kappa=\log\frac{\max r}{\min r}\bigg|_{\text{product}} = k\log\frac{1+\varepsilon}{1-\varepsilon}
=2k\sum_{m\ge0}\frac{\varepsilon^{2m+1}}{2m+1},
\tag{2.1}
\]
\[
\mathrm{KL}(\mu_\varepsilon\|\mu_0)=k\Big[\frac{1+\varepsilon}{2}\log(1+\varepsilon)+\frac{1-\varepsilon}{2}\log(1-\varepsilon)\Big]
=k\sum_{m\ge1}\frac{\varepsilon^{2m}}{(2m-1)(2m)}.
\tag{2.2}
\]
For small `ε`, `log κ/site ~ 2ε` while `KL/site ~ ε²/2`, so `log κ/site ~ 2√(2 KL/site)`: the `L∞` density-ratio budget is quadratically worse than KL at small amplitude. (A literal global bounded density ratio for compact Wilson vs full-support Gaussian fails even more strongly: `m≤r≤M` has `m=0` because compact support lies in a null set of the Gaussian - prior report/179; here we use exact product factors where `r` is bounded.)

### 2.2 "Matching through order `M−1`": first unmatched amplitude `a^M`

In a cumulant/Edgeworth expansion of a local perturbation with small parameter `a` (here `a_j=g_j²/4`), matching all lower-order cumulant terms and retaining the first unmatched local density component is represented by `r=1+a^M h` with `E_0h=0`, `h` nonconstant. Our `h=σ` gives exact `ε=a^M`. At scale `j` along the two-loop tuning (`β_j=c_tune j`, `c_tune=11 log2/(3π²)=0.257511807`, `g_j²=4/β_j=c0/j`, `c0=12π²/(11 log2)=15.5332683545`, `n_j=2^{j+1}` with `n_0=2`), set `a_j=g_j²/4=c0/(4j)`, `ε_j=a_j^M` (`M≥1` integer), and support the perturbation either globally (`P_touch=6n²(n+1)²` plaquettes/terms touching a cube) or on the cube boundary (`P_bdry=24n³` plaquettes):
\[
\log\kappa_j^{\rm global}=P_{\rm touch}(n_j)\log\frac{1+\varepsilon_j}{1-\varepsilon_j}
=\Theta\!\left(\frac{16^j}{j^M}\right)\to\infty\quad(\forall M\ge1),
\tag{2.3}
\]
\[
\log\kappa_j^{\rm bdry}=24n_j^3\log\frac{1+\varepsilon_j}{1-\varepsilon_j}
=\Theta\!\left(\frac{8^j}{j^M}\right)\to\infty\quad(\forall M\ge1),
\tag{2.4}
\]
\[
\mathrm{KL}_j^{\rm bdry}=24n_j^3\cdot\frac{\varepsilon_j^2}{2}(1+O(\varepsilon_j^2))
=\Theta\!\left(\frac{8^j}{j^{2M}}\right)\to\infty\quad(\forall M\ge1).
\tag{2.5}
\]
The exact plaquette counts (`PROVED`, report §4.2; checked in `checks.py` §3):
\[
P_{\rm touch}=6n^2(n+1)^2,\quad P_{\rm int}=6n^2(n-1)^2,\quad
P_{\rm bdry}=24n^3,\quad \frac{P_{\rm bdry}}{P_{\rm touch}}=\frac{4n}{(n+1)^2}=\frac4n-\frac8{n^2}+\cdots.
\tag{2.6}
\]
In `d=1` the boundary has `O(1)` sites, so `log κ_j^{bdry}=O(j^{-M})`, summable iff `M>1`, while `KL_j^{bdry}=O(j^{-2M})` is summable for every `M≥1` and diverges for `M=0`; the four-dimensional boundary volume factor `8^j` defeats every fixed power `j^{-M}`.

Numerical tables (`checks.py` §3, double precision from exact formulas; `NUMERICAL` evaluation of the proved asymptotics): for every fixed `M≥1` and all sufficiently large `j` (so `ε_j<1`), the table shows the blow-up - e.g. at `j=20` (`n=2097152`, `ε_j<1` for `M≥1` with `ε=0.194,0.0377,0.00142,2.02e-6` for `M=1,2,4,8`): `log κ_global=4.57e25, 8.76e24, 3.30e23, 4.69e20` and `log κ_bdry=8.71e19, 1.67e19, 6.29e17, 8.94e14`, respectively; `KL_bdry` follows the same `8^j/j^{2M}` growth (`4.20e18,…,4.52e8` for `M=1,…,8`; see `checks.log`). Exact partial sums for 1D boundary DR confirm `S_200=22.83→S_2000=31.76` divergence at `M=1` and convergence at `M=2,3` (`24.73→24.80`, `70.39→70.39`).

**Consequence (`PROVED` arithmetic/`COUNTEREXAMPLE` to routes, not to Wilson H2).** No fixed finite cumulant-matching order `M` makes either the global `L∞` density-ratio budget or the 4D boundary-only `L∞` budget summable along the two-loop tower; in 4D even a boundary `KL` budget at fixed `M` diverges. report's global density-ratio transfer mechanism therefore cannot be rescued by boundary localization or by matching any finite number of cumulants; only normalized form-level cancellation (`R_{1,1}`, `(BC)`) has the `1/n` normalization needed in 4D (an earlier working report, an earlier working report, an earlier working report).

---

## 3. Degree-weighted operator boundary coherence (`PROVED`)

Fix product Haar on coarse block variables (`t=0`, independent coarse bits) and the block ANOVA basis `χ_A=∏_{y∈A}c_y` over block subsets `A`. For fine cube anchor `x` (side `n'=2n` in 4D, coarse cube side `n`), let `T(x)` be the set of blocks touched by the fine cube, `D(x)⊂T(x)` the blocks wholly inside it, `B(x)=T(x)\D(x)` the cut blocks, and `Q_x=P_{O∪B(x)}-P_O` the boundary-layer projection (`O=Λ_m\T(x)`). Then for product Haar:
\[
Q_x\chi_A=\chi_A\iff A\cap B(x)\neq\emptyset\ \text{and}\ A\cap D(x)=\emptyset,
\qquad
\sum_x\|Q_xF\|^2=\sum_{A\neq\emptyset}m(A)|c_A|^2,
\tag{3.1}
\]
where `m(A)=#{x:A∩B(x)≠∅, A∩D(x)=∅}`. For a single block `e`, `m({e})` is the number of cube anchors cutting `e`:
\[
C_{\rm cut}(d,n)=(2n+1)^d-(2n-1)^d,
\tag{3.2}
\]
since per coordinate `2n+1` start positions hit the block and `2n-1` contain it wholly. In 4D `C_cut=(2n+1)^4-(2n-1)^4=8(2n)^3+16n=8(n')^3+16n`.

> **Lemma 3.1 (`PROVED`).** For every `A`, `m(A)≤|A| C_cut(d,n)`. Hence for every `F` of ANOVA degree `≤k`, `Σ_x||Q_xF||²≤k C_cut ||F||²`. In 4D, `C_cut/(n')^3=8+2/n²`, so the L-uniform boundary coherence `(BC_K)` holds on fixed degree `≤k` with `K=k(8+2/n²)` (independent of torus side `L,n` at fixed `n` up to the term `2/n²`).
> *Proof.* For every counted `x`, choose `e∈A∩B(x)`. For fixed `e`, `#{x:e∈B(x), A∩D(x)=∅}≤#{x:e∈B(x)}=C_cut`; sum over `e∈A`. ∎

**Sharpness (`PROVED`/`COUNTEREXAMPLE`):** choose `A` as `k` blocks separated by more than `2n` blocks in one coordinate, on a torus large enough. No fine cube anchor meets two paths of `A`, and cut-anchor sets are disjoint, so every `x` cutting some `e∈A` has `A∩B(x)≠∅`, `A∩D(x)=∅`; hence `m(A)=k C_cut` exactly. Thus `K` must grow linearly with degree `k`; with unbounded degree and growing `L` (report `(BC_K)` sparse bundle), no `L`-independent `K` exists even at `β_W=0`. Our 1D brute checks (`checks.py` §4, `m=4,5,6`, `n=2`) confirm `m(A)≤2|A|` for all `A` and exact `m({0,4})=4=2|A|` for separated blocks.

**Bridge meaning.** The report refutation of unweighted `(BC_K)` for actual Wilson at `0≤β_W≤1/300` (and product Haar) is not an obstruction to a degree-/chaos-weighted boundary theorem: on product Haar the exact L-uniform constant exists on every fixed chaos degree `k` and equals `k(8+2/n²)` in 4D; all-chaos requires a degree-weighted summable budget. This is the operator `(BC)` version of the boundary budget; for actual Wilson at `β_W>0` (where product Haar fails) it is `OPEN`/`PROOF SKETCH WITH GAPS`.

---

## 4. G0 / conditional constant budget and consumer bridge

### 4.1 Exact dyadic budget constants

With the earlier working reports conventions `n_j=2^j n_0`, `n_0=2`, `g_j²=c0/j`:
\[
\sum_{j\ge1}\frac{g_j^2}{n_j}=\frac{c_0}{2}\log 2=\frac{6\pi^2}{11}=5.383420582\ldots
\quad(\text{exact, checked to }10^{-12}),
\tag{4.1}
\]
\[
\sum_{j\ge1}g_j^2\,\frac{4n_{j-1}}{(n_{j-1}+1)^2}=22.328495174271\ldots\quad(\text{convergent; checks.log §5}),
\qquad
\sum_{j\ge1}g_j^2\,\Big(\frac{4n_{j-1}}{(n_{j-1}+1)^2}\Big)^2=16.508095736668\ldots
\tag{4.2}
\]
(`n_{j-1}=2^j`; exact values in `checks.log` §5; the leading `4/n` approximation gives `4c0 log2 = 43.06…`, while the exact boundary fraction `4n/(n+1)²` and index `n_{j-1}=2^j` give `22.328…`). Under `(G0)+(P)+(XS)+(X)` and the normalized boundary-source hypothesis
\[
|R_{1,1}^0(f_0)|\le K_R\,L(n_{j-1})\,B_0(f_0)
\tag{BC-L}
\]
with `Σ_j δ_{n_{j-1}}<∞` and `Σ_j g_j²L(n_{j-1})<∞`, the H2_NONGAUSSIAN_RG Theorem 4.1 conclusion holds (`PROVED-CONDITIONAL`): `C_A` uniformly bounded, `C_{B,j}≤1+(K_0+K_Bg_*²)δ_{n_{j-1}}`, `∏_{i=j_0}^kC_{B,i}≤Γ<∞`, hence v7 Cor. 102 `(H2)` along the tower. The exact summability boundaries (report (5.1)-(5.2), corrected relative to `H2_NONGAUSSIAN_RG` O2): for `δ_n=K(1+log n)^p n^{-q}`, `Σδ_n<∞ ⇔ q>0` or (`q=0,p<-1`); for the `g²`-weighted channel `Σ g_j²L(n_j)<∞ ⇔ q>0` any `p`, or `q=0,p<0`, or `L=K/(log n)^r` all `r>0`, or `L=K/(log log n)^r` with `r>1`; constant `L=K` diverges. Any positive bulk term `d_∞>0` in `C_{B,j}-1` diverges as `Σ g_j²=∞` (`PROVED` arithmetic). Our 4D boundary fraction `b_4(n)=4n/(n+1)²~4/n` sits in the summable class with explicit total `22.328495174… (Eq. 4.2)`, giving an explicit constant-budget slot for downstream conditional statements.

### 4.2 What is not proved / `(G0)` status

- `(G0)` all-chaos Gaussian baseline is proved only for **product Gaussian** all chaos (an earlier working report Theorem 2.1: `C_B≤(1-1/(2n))^{-4}≤1+5/n` in d=4; exact quote/PROVED there) and has exact first-chaos alias formulas for transverse Maxwell, but for the 4D massless Maxwell **correlated** all-chaos field and for non-Wilson intermediate block laws it remains `OPEN`/`PROOF SKETCH WITH GAPS`. Our exact d-dimensional product-spin spectrum reproduces `q=1` boundary behavior and exact local extremizers in the product toy but is **not** a Wilson measure (no gauge zero modes, holonomies, torons, or long-range photon correlations).
- `(BC)`, `(XS)`, `(P)`, and nonperturbative compact-SU(2)/holonomy control are `OPEN` for actual Wilson. `(Loc)` is false for general finite-range positive Gibbs (report exact 1D Ising), `(BC_K)` with L-independent `K` is false for actual Wilson `0≤β_W≤1/300` (report), and global/boundary `L∞` density-ratio routes and finite cumulant matching fail in 4D (this report). No breakthrough claim is made.

### 4.3 Consumer-chain / opening bridges (what this moves)

| Downstream target | What moves | Status |
|---|---|---|
| Opening 20/24 → mass-gap routeI `(H2)` diagonal tower | Rules out global `L∞`, 4D boundary-only `L∞`, and every finite cumulant matching order `M` as closing mechanisms (`PROVED` arithmetic); leaves only normalized form-level `(BC-L)` with `q>0` or `p<0` (or `1/log n`) and the exact budget constants (4.1)-(4.2) | Actual Wilson `(H2)` `OPEN` |
| Opening 19 `(BL)` / `X_avg` operator boundary budget | Degree-weighted operator BC lemma: exact `m(A)≤|A|C_cut`, d=4 `K=k(8+2/n²)` on fixed ANOVA/chaos degree; sparse-bundle sharpness explains report; replaces unweighted `(BC_K)` by a degree-/aspect-aware target | Wilson `(BL)`/`(X_avg)` `OPEN` |
| Exact testbed for any proposed boundary budget | d-dimensional product-spin diagonalization (0.1) with exact rational frontiers, d=4 global single-site extremality and exact transfer ratio (0.2), exhaustive d=2 65,535-mode scan | `PROVED` toy/testbed; not Wilson |
| Opening 24 cumulant matching / operator BC/G0 | New exact two-point factor identities (2.1)-(2.2), 4D boundary fraction `4n/(n+1)²`, all-`M` blow-up; 1D vs 4D threshold; G0 unchanged (product Gaussian all-chaos quoted) | Toy/arithmetic `PROVED`; `(G0)` Wilson `OPEN` |
| External cross-check | rStation #10 Dobrushin `β<1/9` `CLAIMED` unrefereed no-licence (cite only); report verified survey adds no verified `E/H1/H2/P` input; an external public claim Oct package no gap; Alpöge-Sussman cite only | No external shortcut |

---

## 5. Labels summary

| Item | Label |
|---|---|
| Theorem 1.1 d-dim product-spin diagonalization (0.1); brute checks d=1 45 triples, d=2 24 subsets; d=4 single-site global maximizer proof | `PROVED` |
| d=2 exhaustive `m=(2,2)` values (`heavy_d2.py`) `C_A^min=104832/26240`, `C_B^min` exact rationals | `PROVED` exact arithmetic |
| 4D transfer ratio `1-r_1(t)`, exact `C_A^min(t)` and global `κ³` comparison (0.2) | `PROVED` toy; `COUNTEREXAMPLE` to sharpness of global κ-transfer in product class |
| Two-point factor series (2.1)-(2.2), exact plaquette counts (2.6), 4D/1D boundary-vs-global all-`M` divergence/summability, dyadic sums (4.1)-(4.2) | `PROVED` arithmetic; numerical table `NUMERICAL` |
| Degree-weighted operator BC (3.1)-(3.2), `m(A)≤|A|C_cut`, sparse-bundle equality | `PROVED` product ANOVA; sharpens/explains `COUNTEREXAMPLE` report |
| `(G0)+(P)+(XS)+(X)+(BC-L) ⇒` uniform `C_A`, bounded `∏C_B`, `(H2)` along tower | `PROVED-CONDITIONAL` (quotes earlier working reports) |
| Actual 4D SU(2) Wilson `(G0)`, `(BC)`, `(XS)`, `(P)`, `(H2)`, `(BL)`, `(X_avg)` | `OPEN` |
| Any Clay/top-tier/a breakthrough claim | None; not claimed |

---

## 6. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `checks.py` - pure stdlib exact checks: `python3 checks.py 1 2 3 4 5` (light; ~1-2 min under load; sections: [1] diagonalization/Brute, [2] frontiers/d=4 table, [3] density-ratio/cumulant matching, [4] degree-weighted BC, [5] constant budget). Optional `heavy` runs the 65,535-mode d=2 scan.
- `checks.log` - recorded light-run output (sections 1-5, `ALL CHECKS PASSED`).
- `heavy_d2.py` - heavy exhaustive d=2 `m=(2,2)` scan; `heavy_d2.log` recorded output (`EXIT:0`).

**Limits.** Every exact theorem above is for product-spin/product-Haar finite tori or finite-measure algebra/arithmetic; the `NUMERICAL` tower tables evaluate proved asymptotics. None is a statement about actual 4D SU(2) Wilson along the continuum tuning. The transfer ratio/global κ comparison is a finite-measure `COUNTEREXAMPLE` to sharpness of global density-ratio transfer in the product/toy class, not a counterexample to Wilson `(H2)`. The degree-weighted operator BC lemma is product ANOVA; its Wilson all-chaos version remains `OPEN`.

---

## 7. Credits (external)

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5) - verification protocol/statement record (no gap input).
- an external public claim 2026 YM Lean packages, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), and `an external public claim-YM-20261028` commit `3456e5e`; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence; do not copy).
- report global external survey (`the working archive`) and handoff (`external_research/HANDOFF.md`): no verified new input to `E/H1/H2/P`; rStation #10 Dobrushin estimate `β<1/9` (AI-generated, unrefereed, no explicit licence; cite only, not used as input).
- Prior internal reports quoted/cross-checked: report (exact 1D product-spin diagonalization/density-ratio comparison), report `BULK_CANCELLATION` (exact identity, boundary exponent, summability), earlier working reports/report/174/175/179/180 (density-ratio budgets, boundary fraction/tuning thresholds), report `BL_BCK` (sparse-bundle `(BC_K)` counterexample, `(Loc)` Ising counterexample), report `BOUNDARY_CLUSTER`, report `H2_NONGAUSSIAN_RG` (conditional theorem/source decomposition), report (product Gaussian all-chaos `G0` bound). All induced/quoted results remain labeled as in those reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
