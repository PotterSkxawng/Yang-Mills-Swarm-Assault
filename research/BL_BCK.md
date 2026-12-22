# Sharp counterexamples to boundary-layer locality, coherence, and weighted layer energy

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No proof of `(Loc)`, `(BC_K)`, `(UFD)`, `(LSF)`, or `(WLE)` for actual SU(2) Wilson at `β_W>0` is obtained. Instead this squad proves three sharp counterexamples that close the proposed proof routes as stated.**
   - **`(BC_K)` with `K` independent of the torus side `L` is FALSE for actual 4D SU(2) Wilson for every `0≤β_W≤1/300` (`COUNTEREXAMPLE`, `PROVED`).** An explicit sparse bundle `A` of `k=(L/D_0)^4` cut coarse links (`D_0=⌊n'/2⌋+1`) and the high-degree product observable `F_A=∏_{e∈A} ReTr(c_e)` give
     \[
     \sum_x\|Q_xF_A\|^2\;\ge\; 2k\,n'^3\,c_0(\beta_W)\,\|F_A\|^2,
     \quad
     c_0(0)=\tfrac12\ \text{(exact)},\quad c_0(\beta_W)\ge\tfrac{c_1(\beta_W)}4\ \ (\beta_W\le 1/300),
     \]
     with `c_1(1/300)=0.888966…>0` (§2.3). Hence `(BC_K)` requires `K≥(c_1/2)k`, which diverges as `L→∞` at fixed `n',β_W`. This is an actual-Wilson counterexample, not only a toy.
   - **The product-Haar `K=2` check in `BOUNDARY_CLUSTER.md` §3.3 is wrong even at `β_W=0` (`COUNTEREXAMPLE`/`PROVED`).** In product ANOVA basis, `Q_xχ_A=χ_A` iff `A∩B(x)≠∅` and `A∩(T(x)\setminus B(x))=∅`; the number `m(A)` of such `x` is a union over `e∈A`, not `max_{e∈A}`. Exact 1D brute force gives `max_A m(A)=9,12,15,18,21` for `L=6,8,10,12,14` at `n'=4`, and a 64×64 product matrix check at `L=6` gives `λ_max(∑_xQ_x)=9.000000=m(A)` (§2.4, §4).
   - **`(Loc)` is FALSE for a strictly positive finite-range Gibbs measure (`COUNTEREXAMPLE`, exact rational `PROVED`).** In a periodic 1D nearest-neighbour Ising chain (`L=5` coarse blocks, weight `2^{∑σ_iσ_{i+1}}`, `n'=6`, cube anchor `x=1`) one has `T={0,1,2,3}`, `B={0,3}`, deep `{1,2}` and
     \[
     \max_{c,c'}|D_x-Q_xD_xQ_x|(c,c')=\frac{1477815}{3945616}>0,
     \qquad
     F=(I-Q_x)e_0:\ Q_xF=0,\quad \langle F,D_xF\rangle=\frac{46407405}{2984264376848}>0 .
     \]
     This satisfies all hypotheses stated for the `PROVED` claim in `XAVG_RP.md` §1.2(5) (finite-range Gibbs, strictly positive density). Thus `(Loc)` cannot be cited as a general finite-range fact; only the tail decomposition of `BOUNDARY_CLUSTER.md` (3.3′) is safe unless Wilson-specific support is separately proved. Wilson `(Loc)` at `β_W>0` remains `OPEN` (structurally expected false at order `β_W^{depth}`, §3.3).
   - **`(WLE)_ξ` is FALSE for product Haar (`β_W=0` actual Wilson) with `L`-independent `C_E` (`COUNTEREXAMPLE`, `PROVED`).** For the same sparse `F_A`, every cut cube contributes `‖Δ_{x,0}^W‖²=‖F_A‖²` with weight `ξ^0=1`, so `(WLE)_ξ` requires `C_E≥2k`, unbounded in `L`. This refutes the `BL_COVARIANCE.md` §5 statement that WLE holds in the product/independent testbed by the exact geometry count.
   - **`(UFD)_ξ` and `(LSF)` are not refuted at `β_W=0`** (both are trivially `0` because `γ_b=μ_W` and `P'_x(g_x∘c)=0`); they remain `OPEN` at `β_W>0`.

2. **What survives.** The conditional algebra `(Loc)+(BC_K)⇒(BL)` with `C_∂=q²K` (`BOUNDARY_CLUSTER` Thm. 3.1) remains a valid `PROVED-CONDITIONAL` implication, but both hypotheses are false/unproved: `(Loc)` fails in the finite-range class, and `(BC_K)` fails for Wilson with `L`-independent `K` in `[0,1/300]`. It does not prove `(BL)` false; in particular at `β_W=0`, `D_x=0` and `(BL)` holds with `C_∂=0` while `(BC_K)` fails with `L`-independent `K`. For bounded aspect ratio `L≤Λ_0 n'`, the sparse lower bound is finite (`K≥(c_1/2)(2L/n')^4`), so an aspect-ratio-dependent `(BC_K)` is not excluded; no Wilson proof is obtained.

3. **Sharp structural correction to the failed proof architecture.** The error in the product and WLE checks is treating an ANOVA/product monomial supported on a sparse set `A` as if it were counted only through `max_{e∈A}` (or as additive single-link energy). A cube `x` sees the whole monomial `χ_A` as soon as one factor `e∈A` lies in `B(x)` and all other factors lie outside `T(x)`; there are `|A|` disjoint families of `2n'^3` cut cubes. Any valid `(BC)`/`(WLE)` proof must be degree-weighted or restrict the aspect ratio/observable class; single-link incidence counts alone cannot suffice.

4. **No a breakthrough claim.** All new unconditional results are exact counterexamples and exact algebra/geometry for the actual Wilson law and a finite-range positive Gibbs toy; actual Wilson `(BL)`/`(X_avg)` at `β_W>0` and along tuning remain `OPEN`.

---

## 1. Pinned setup and statements tested

Use the v7 base-in-cube convention shared by `BOUNDARY_CLUSTER.md`, `BL_COVARIANCE.md`, `BL_WILSON.md`, `XAVG_RP.md`:

- Fine torus `Λ_{2L}` (side `2L`), coarse torus `Λ_L`, `b=2` straight-path block map `c`, coarse links `E`; coarse path `π(e)` is two collinear fine links (paths are disjoint; `QUOTE` BL_WILSON §1-2).
- Fine cube `V'_x` with base links `x+[0,n'-1]^4`; `T(x)={e: π(e)∩V'_x≠∅}`, `O=E\setminus T(x)`, and `B(x)\subset T(x)` the boundary layer of `BOUNDARY_CLUSTER.md` §3.1: cut paths plus the one-interior-layer coarse links with a fine link adjacent to `∂V'_x`.
- `D(x):=T(x)\setminus B(x)`. For a fixed coarse path, `#\{x:e∈T(x)\}=(n'+1)n'^3`, `#\{\text{cut }x\}=2n'^3`, `#\{\text{both path links in }V'_x\}=(n'-1)n'^3` (`QUOTE` BL_COVARIANCE (0.5); exact enumeration for `n'=4,5,6,8` there).
- Conditional expectations under `μ^c=c_*μ'`: `P_T=P^{\mu^c}_{O}`, `P_{B,O}=P^{\mu^c}_{O\cup B}`, and
  \[
  Q_x:=P^{\mu^c}_{O\cup B(x)}-P^{\mu^c}_{O}
  \quad\text{(orthogonal projection)},\qquad
  M_x=U^*P'_xU,\quad D_x=M_x-P_T=(I-P_T)M_x(I-P_T)\ge0 .
  \]
- Statements tested:
  - **(Loc):** `D_x=Q_xD_xQ_x` (exact boundary-layer support; asserted in `XAVG_RP` §1.2(5) and used in `BOUNDARY_CLUSTER` §3.2).
  - **(BC_K):** `∑_x‖Q_xF‖²≤K (n')^3‖F‖²` for all real `F`, with `K` independent of `n',L`.
  - **(UFD)_ξ, (LSF), (WLE)_ξ:** the three residual estimates of `BL_COVARIANCE.md` §3.2, eqs. (3.4)-(3.6).

`(BC_K)` and `(WLE)_ξ` counterexamples use `n'≥4`, `L=mD_0` with `D_0=⌊n'/2⌋+1` and `m` large enough that `L≥n'+4` (fine side `2L≥2n'+8`); the torus is legal under either v7 side convention used in `XAVG_RP`/`BOUNDARY_CLUSTER`.

---

## 2. Sharp counterexample to `(BC_K)` for actual Wilson

### 2.1 Sparse bundle `A` and disjoint cut-cube families

Fix `n'≥4`, set
\[
D_0:=\Big\lfloor\frac{n'}2\Big\rfloor+1,\qquad 2D_0>n',
\]
and choose `L=mD_0` with integer `m≥2` large enough that `L≥n'+4`. Let
\[
A:=\big\{\text{coarse links }e_y\text{ in direction }0\text{ based at }
y\in(D_0\mathbb Z)^4\bmod L\big\},\qquad |A|=m^4=:\;k .
\]

Because coarse sites are spaced `D_0` coarse units, fine path bases of distinct `e,e'∈A` are separated by at least `2D_0-1≥n'` in some coordinate. A fine cube `V'_x` has coordinate diameter `n'-1`, so:

1. **No cube meets two distinct paths of `A`.** Hence if `x` cuts `e∈A` (one fine path link inside `V'_x`, one outside), then `e'∉T(x)` for all `e'∈A\setminus\{e\}`; equivalently `A\setminus\{e\}\subset O=E\setminus T(x)` and `e∈B(x)` (cut paths are in `B`).
2. **Disjoint cut-cube sets.** If `x` cut both `e` and `e'`, `V'_x` would contain path fine links of both, contradicting separation `≥n'>n'-1`. Therefore the cut-cube anchor sets `X_e:=\{x: x\text{ cuts }e\}` are pairwise disjoint, each of exact size `|X_e|=2n'^3` (`QUOTE` BL_COVARIANCE (0.5)). Total qualifying anchors:
   \[
   |\cup_{e∈A}X_e|=2k\,n'^3 .
   \]

Let `f:SU(2)→[-2,2]` be the real fundamental character `f(g)=Re\,Tr(g)`; under Haar,
\[
\int f\,dU=0,\qquad \int f^2\,dU=1,\qquad |f|\le 2.
\]
Define the real coarse observable
\[
F_A(c):=\prod_{e∈A}f(c_e),\qquad \|F_A\|^2_{L^2(\mu^c)}=\mathbb E_{\mu^c}[F_A^2].
\]
For `x∈X_e`, `F_A` depends on `c_e∈σ(B)` and on `{c_{e'}:e'≠e}\subset\sigma(O)`, hence is `σ(B∪O)`-measurable:
\[
P_{B∪O}F_A=F_A,\qquad
Q_xF_A=F_A-P_OF_A
=\Big(f(c_e)-\mathbb E_{\mu^c}[f(c_e)\mid O]\Big)\prod_{e'∈A\setminus\{e\}}f(c_{e'}), \tag{2.1}
\]
because the second product is `O`-measurable and bounded.

### 2.2 Exact product-Haar (`β_W=0`) lower bound

At `β_W=0`, fine links are independent Haar, so the disjoint path products `c_e` are independent Haar on `SU(2)` and `O` is independent of `c_e`. Thus `E[f(c_e)|O]=0` and for `x∈X_e`:
\[
Q_xF_A=F_A,\qquad \|Q_xF_A\|^2=\|F_A\|^2=1.
\]
Summing over the `2k n'^3` disjoint cut anchors,
\[
\sum_x\|Q_xF_A\|^2\ge 2k\,n'^3\|F_A\|^2 .
\tag{2.2}
\]
Therefore `(BC_K)` would require `K≥2k=2(L/D_0)^4`, which is unbounded as `L→∞` at fixed `n'`. Since `L→∞` with `n'=4` is a family of legal tori, **no `K` independent of `L` exists even at `β_W=0`.** `(COUNTEREXAMPLE, PROVED)`

### 2.3 Actual Wilson small-`β_W>0` lower bound

**Theorem 2.1 (`PROVED`).** For actual SU(2) Wilson at `0≤β_W≤1/300`, for every `n'≥4` and `L=mD_0≥n'+2`,
\[
\sum_x\|Q_xF_A\|^2\ge \frac{c_1(\beta_W)}2\,k\,n'^3\|F_A\|^2,
\qquad
c_1(\beta):=(1-\delta)-4\delta^2,\quad \delta:=e^{24\beta}-1,
\tag{2.3}
\]
and `c_1(1/300)=0.888966…>0`. Hence `(BC_K)` with `L`-independent `K` fails at every `0≤β_W≤1/300`, requiring `K≥(c_1/2)(L/D_0)^4→∞`.

*Proof.* Let `e∈A` and let `ℓ_1,ℓ_2` be the two fine path links of `π(e)`. Let `H=σ(\text{all fine links except }ℓ_1,ℓ_2)`. Conditional on `H`, the two links have Wilson density
\[
w(U_1,U_2)=\prod_{p:\,\pi(e)\text{ link}\in p}e^{\beta_W\cos\theta(U_p)}
\]
over at most `12` plaquettes: each fine link lies in `6` plaquettes in 4D and two consecutive collinear links share no plaquette. Each factor lies in `[e^{-β_W},e^{β_W}]`, so
\[
e^{-12\beta_W}\le w(U_1,U_2)\le e^{12\beta_W},
\qquad
\rho_H(U_1,U_2):=\frac{w}{\int w\,dU_1dU_2}\in[e^{-24\beta_W},e^{24\beta_W}].
\]
Thus `|ρ_H-1|≤δ=e^{24β_W}-1` uniformly over `H` and boundary data. For `f=ReTr`, Haar mean `0`, Haar second moment `1`, `|f|≤2`:
\[
|E_{\rho_H}f|\le 2\delta,\qquad
E_{\rho_H}f^2\ge 1-\delta,\qquad
\operatorname{Var}_{\rho_H}(f)\ge (1-\delta)-4\delta^2=c_1(\beta_W).
\tag{2.4}
\]
The coarse exterior `O` consists of coarse links whose paths meet no point of `V'_x`; since paths are disjoint and `e∈T(x)`, all paths of `O` avoid `π(e)`. Hence `σ(O)\subset H` and the law of total variance for `μ'` (which descends to `μ^c` on coarse functions) yields
\[
\operatorname{Var}_{\mu^c}\big(f(c_e)\mid O\big)
\ge \mathbb E_{\mu'}\!\left[\operatorname{Var}_{\mu'}(f(c_e)\mid H)\mid O\right]
\ge c_1(\beta_W)\qquad \mu^c\text{-a.s.}
\tag{2.5}
\]
For `x∈X_e`, (2.1) gives
\[
\|Q_xF_A\|^2
=\mathbb E_{\mu^c}\!\left[\operatorname{Var}_{\mu^c}(f(c_e)\mid O)
\prod_{e'≠e} f(c_{e'})^2\right]
\ge c_1(\beta_W)\,\mathbb E\!\left[\prod_{e'≠e}f(c_{e'})^2\right].
\]
Because `f^2≤4`, `\|F_A\|^2=E[f(c_e)^2\prod_{e'≠e}f^2]\le 4E[\prod_{e'≠e}f^2]`, so
\[
\|Q_xF_A\|^2\ge \frac{c_1(\beta_W)}4\|F_A\|^2 .
\tag{2.6}
\]
Summing over the `2k n'^3` disjoint cut anchors proves (2.3). ∎

Numerical values (`logs/bl_bck_checks.log` §[3]; last column illustrative arithmetic at `k=16`, legal tori start at `k=81` for `n'=4`):

| `β_W` | `δ=e^{24β_W}-1` | `c_1(β_W)` | `c_1/4` | lower bound `(c_1/2)k` at `k=16` |
|---:|---:|---:|---:|---:|
| `0` | `0` | `1` | `0.25` | `8.0000` (exact product: `2k=32`) |
| `0.001` | `0.024290` | `0.973350` | `0.243337` | `7.7868` |
| `0.002` | `0.049171` | `0.941158` | `0.235290` | `7.5293` |
| `1/400` | `0.061837` | `0.922868` | `0.230717` | `7.3829` |
| `1/300` | `0.083287` | `0.888966` | `0.222241` | `7.1117` |

**Scope.** This contradicts `(BC_K)` as a statement with `K` independent of `n',L`; it does not contradict `(BL)` at `β_W=0` (where `D_x=0`, `C_∂=0`), nor the conditional algebra `(Loc)+(BC_K)⇒(BL)` (whose hypothesis is false/unproved), nor bounded-aspect-ratio `L≤Λ_0n'` where `k≤(Λ_0/D_0)^4n'^4` is `O(1)` at fixed `Λ_0` (so `K` of order `Λ_0^4` is not excluded). For `β_W>1/300` the small-density proof is not claimed; the product lower bound persists at `β_W=0` and large-`L` failure of unweighted `(BC_K)` is expected for all strong coupling, but not asserted as proved here.

### 2.4 Why the product-Haar `K=2` claim in `BOUNDARY_CLUSTER` §3.3 is wrong

At `β_W=0`, `μ^c` is product Haar on coarse links. Expand `F∈L^2(μ^c)` in the orthonormal ANOVA/Walsh-character basis `{χ_A}` over subsets `A` of coarse links:
\[
F=\sum_A c_A\chi_A,\qquad \|F\|^2=\sum_A |c_A|^2,\qquad
Q_x\chi_A=\chi_A\ \Longleftrightarrow\ A∩B(x)\neq\emptyset\ \text{ and }\ A∩D(x)=\emptyset,
\tag{2.7}
\]
otherwise `Q_xχ_A=0`. Hence
\[
\sum_x\|Q_xF\|^2=\sum_{A\neq\emptyset} m(A)|c_A|^2,
\qquad
m(A):=\#\{x: A∩B(x)\neq\emptyset,\ A∩D(x)=\emptyset\}.
\tag{2.8}
\]
The claim in `BOUNDARY_CLUSTER` §3.3 that `A` is counted at most `max_{e∈A}\#\{x:e∈B(x)\}=2(n')^3` confuses a union with a maximum: for `x` cutting one `e∈A` with all other `A`-elements outside `T(x)`, `A∩D(x)=∅` and `A∩B(x)≠∅`, so `A` is counted. Our sparse bundle gives `m(A)≥2k n'^3`, already exceeding `2(n')^3` for `k≥2`; exact 1D product computation (section 4) gives `max_A m(A)=9,12,15,18,21` for `L=6,8,10,12,14` at `n'=4` (`∼1.5L`), cross-checked by dense matrix `λ_max(∑_xQ_x)=9` at `L=6`. Thus the `K=2` product assertion is `COUNTEREXAMPLE` for `L`-independent `K`; any corrected product bound must grow with `(L/n')^4` (at least).

---

## 3. Exact counterexample to `(Loc)` for finite-range positive Gibbs

### 3.1 Exact rational 1D Ising model

Let `L=5` coarse blocks on a periodic fine chain of `M=2L=10` spins `σ_0,…,σ_9∈{±1}` with nearest-neighbour Gibbs weight
\[
w(\sigma)=\prod_{j=0}^{9} 2^{\,\sigma_j\sigma_{j+1}}=2^{\sum_j\sigma_j\sigma_{j+1}}>0
\]
(finite range `1`, strictly positive density; arbitrary overall normalisation cancels). Coarse map `c_y:=σ_{2y}σ_{2y+1}`, `y∈\mathbb Z/5\mathbb Z`; cube `V'_x` of `n'=6` fine sites with `x=1`, i.e. fine sites `{1,2,3,4,5,6}`. Then
\[
T=\{0,1,2,3\},\qquad B=\{0,3\},\qquad O=\{4\},\qquad D=T\setminus B=\{1,2\}.
\]
Here `B` consists of the two cut blocks (a strict one-layer boundary; the two deep blocks `1,2` are full interior). All conditional-expectation matrices `P_T`, `P_{B∪O}`, `Q=P_{B∪O}-P_T`, `M_x=U^*P'_xU`, `D=M_x-P_T` are computed in exact `Fraction` arithmetic over the `2^5=32` coarse states (`logs/bl_bck_checks.log` §[1]).

Results (both exact):
\[
Q^2=Q,\qquad
\max_{c,c'}|D-QDQ|(c,c')=\frac{1477815}{3945616}\approx 0.374546>0
\qquad(\text{weight }2^{\text{energy}}),
\]
\[
F:=(I-Q)e_0\quad(e_0=\mathbf 1_{c=0}):\qquad
QF=0,\qquad
\langle F,DF\rangle_{\mu^c}=\frac{46407405}{2984264376848}\approx 1.5551\times10^{-5}>0
\qquad(\|F\|^2=\frac{50963988242497}{180309440165679713}).
\]
For weight `3^{energy}` the same cube gives `max|D-QDQ|=19295/27349≈0.705510` and `⟨F,DF⟩=15662955/42731493372224>0`. Since `QF=0`, `⟨F,(D-QDQ)F⟩=⟨F,DF⟩>0`, so `D≠QDQ`; indeed the range of `D` is not contained in the boundary-layer subspace `range(Q)`. `(COUNTEREXAMPLE, PROVED)`

### 3.2 Why this refutes `XAVG_RP` §1.2(5)

`XAVG_RP.md` §1.2(5) states: “Because the Wilson interaction has finite range, for `h∈L^2(F'_x)` the conditional expectation `E[h|c]` depends only on coarse links within a finite boundary shell of `V'_x` and outside `T(x)`; hence `A_xh`, and therefore the range of `D_x`, is supported on a finite-width coarse boundary layer … (`PROVED` for finite-range Gibbs measures with strictly positive density).” The 1D Ising example satisfies finite range and strictly positive density (and is a finite-range Gibbs measure with a block product coarse map), yet `D≠QDQ` for the one-layer `B`. The mechanism is the one noted in `BOUNDARY_CLUSTER` §3.2: conditioning on coarse exterior `O` leaves fibre degrees in `O`; the fibre density `r_{b,W}` of `BL_COVARIANCE` Prop. 1.1 depends on deep coarse links, so `r_{b,W}-1` is not measurable w.r.t. `c_B` alone. Therefore `(Loc)` is an extra assumption, not a theorem for finite-range positive Gibbs measures; the safe replacement is the tail decomposition `D_x=Q_{x,d}D_xQ_{x,d}+E_{x,d}`, `‖E_{x,d}‖≤ε(d)` of `BOUNDARY_CLUSTER` (3.3′).

### 3.3 Actual Wilson `(Loc)` status

For actual SU(2) Wilson at `β_W=0`, `D_x=0`, so `(Loc)` holds trivially. For `β_W>0`, a rigorous counterexample is not produced here; we label it `OPEN` with the following `PROOF SKETCH WITH GAPS`: at order `β_W^L` a connected chain of plaquettes from `∂V'_x` to a deep coarse link `e∈D` makes `E_{γ_b}[f(c_e)]` depend on the fine boundary data `b` beyond `c_B`, so the density `r_{b,W}` varies on deep `c_T\setminus c_B` and `D_x` acquires matrix elements between `D` and `B`. At first order only boundary-crossing plaquettes contribute (supported in the one-step layer `B`), so any failure is invisible at finite low orders smaller than the interior depth; it is expected at order `β_W^{\mathrm{depth}}` for every `β_W>0` with nonzero coefficient, but no all-order sign/nonvanishing proof is written here. This does not affect the rigorous Wilson `(BC_K)` counterexample of §2.

---

## 4. Sharp counterexample to `(WLE)_ξ` at `β_W=0`

Recall `(WLE)_ξ` (`BL_COVARIANCE.md` eq. (3.6)): for `ξ∈(0,1)` and all real `F∈L^2(μ^c)`,
\[
\sum_{x}\sum_{d\ge0}\xi^{2d}\,\|\Delta_{x,d}^W\|^2_{\mu^c}
\;\le\; C_E\,n'^3\,\|F\|^2_{\mu^c},
\qquad
\Delta_{x,d}^W:=(Q_d^W-Q_{d+1}^W)g_x,
\tag{4.1}
\]
with `S_d(x)=\{e∈T(x):\operatorname{dep}_x(e)\ge d\}`, `S_0=T`, cut paths assigned `dep=0`, `Q_d^W=E_{\mu_W}[\cdot\mid σ(c_{S_d})]`, `g_x=F-P_TF`.

Take `β_W=0` (actual Wilson coarse law is product Haar), the sparse bundle `A` and `F_A` of §2.1, and any `x` in a cut-cube set `X_e` (`e∈A`). Then:
- `A\setminus\{e\}\subset O=W`, `e∈T(x)` is a cut path hence `dep_x(e)=0`, so `e∈S_0(x)\setminus S_1(x)`;
- in the product fiber `μ_W`, `P_TF_A=E[f(c_e)]\prod_{e'≠e}f(c_{e'})=0`, so `g_x=F_A`;
- `Q_1^W` conditions on `S_1` (depth `≥1`), which excludes the depth-0 variable `c_e`; product averaging over `c_e` gives `Q_1^Wg_x=0`, while `Q_0^W=I`; hence
  \[
  \Delta_{x,0}^W=(I-Q_1^W)F_A=F_A,\qquad
  \xi^{2\cdot0}\|\Delta_{x,0}^W\|^2=\|F_A\|^2,\qquad \Delta_{x,d}^W=0\ (d\ge1).
  \]
Summing over the `2k n'^3` disjoint cut anchors,
\[
\text{LHS of (4.1)}\ \ge\ 2k\,n'^3\,\|F_A\|^2
\quad\Longrightarrow\quad
C_E\ge 2k=2\Big(\frac{L}{D_0}\Big)^4 .
\tag{4.2}
\]
As `L→∞` at fixed `n'`, `C_E` is unbounded. Therefore **`(WLE)_ξ` is false for the product/independent testbed even at `β_W=0`, for every `ξ∈(0,1)`**, contradicting the claim in `BL_COVARIANCE` §5 (and `BL_COVARIANCE` §3.2's remark) that `(WLE)_ξ` holds by the single-link geometry count (3.1). The exact product ANOVA formula (2.8) shows the same phenomenon: high-degree monomials `χ_A` are counted by the union of cut-cube families of all `e∈A`, not by a per-link additive energy.

At `β_W=0`, `(UFD)_ξ` and `(LSF)` are both trivially `0≤0` (`γ_b=μ_W`, `r_{b,W}=1`, and `P'_x(g_x∘c)=0` by Haar independence / v7 Lemma 108(ii)); they are not refuted by this construction and remain `OPEN` for `β_W>0`. We do not claim whether WLE fails at `β_W>0`, though the same high-degree mechanism is expected to persist in a neighborhood of `β_W=0` once fibre laws vary; this is `CONJECTURE`/`PROOF SKETCH WITH GAPS` only.

---

## 5. Consequences for the BL route

1. **Conditional reduction unchanged.** `BOUNDARY_CLUSTER` Thm. 3.1 (`(Loc)+(BC_K)⇒(BL)` with `C_∂=q²K`) is algebraically correct (`PROVED-CONDITIONAL`). The counterexamples show that `(Loc)` cannot be imported from the finite-range Gibbs class, and `(BC_K)` is false with `L`-independent `K` for Wilson in `0≤β_W≤1/300` (and at `β_W=0` even for product measure).
2. **No contradiction to `(BL)` itself.** At `β_W=0`, `(BL)` holds with `C_∂=0` despite `(BC_K)` failing; at small `β_W>0`, our result only rules out the proposed sufficient `(BC_K)` with `L`-independent `K`. Actual Wilson `(BL)` for `β_W>0` remains `OPEN`, as does `(X_avg)` (strong-coupling and tuning).
3. **Bounded aspect ratio is the honest surviving regime for this route.** For `L≤Λ_0 n'`, the sparse lower bound gives `K≥(c_1/2)(2L/n')^4`, finite at fixed `Λ_0`; so `(BC_K)` with `K=K(Λ_0,β_W)` is not refuted (and for product measure can plausibly fail only via `Λ_0^4` growth). Any future proof of `(BC_K)` must either fix aspect ratio and account for high-degree sparse modes, or replace `Q_x` by a degree-/cluster-weighted boundary operator. This matches the uniform-in-`L` warning for `(GΣ)` in `BL_WILSON` §4.2.
4. **Corrected safe locality statement.** Only the tail decomposition `D_x=Q_{x,d}D_xQ_{x,d}+E_{x,d}` with `‖E_{x,d}‖≤ε_β(d)` (or an operator-valued cluster theorem) is available from the boundary-influence expansion. WLE as written cannot be used as a black box because its asserted product-testbed verification is false; any proof of `(UFD)+(LSF)+(WLE)⇒BL` needs a corrected, degree-weighted WLE with an explicit control of high-degree ANOVA components (or a restriction on `F`), not the single-link count.
5. **No a breakthrough claim.** The counterexamples sharpen and correct the earlier working reports conditional programme; they do not close any Clay-level or on-path a candidate result step for actual Yang-Mills.

---

## 6. Status table

| Item | Result | Label |
|---|---|---|
| `(BC_K)` for actual Wilson, `K` independent of `L`, `0≤β_W≤1/300` | sparse `A`, `F_A`: `K≥(c_1/2)(L/D_0)^4→∞` | **`COUNTEREXAMPLE`/`PROVED`** |
| Product-Haar `(BC)` `K=2` (`BOUNDARY_CLUSTER` §3.3) | false for `L`-independent `K`; exact 1D `max_A m(A)` grows, 4D sparse lower bound | **`COUNTEREXAMPLE`/`PROVED`** |
| `(Loc)` for finite-range positive Gibbs | exact rational 1D Ising: `D≠QDQ`, `QF=0`, `<F,DF>>0` | **`COUNTEREXAMPLE`/`PROVED`** |
| `(Loc)` for actual Wilson `β_W>0` | no proof; fibre-density structural sketch | `OPEN` / `PROOF SKETCH WITH GAPS` |
| `(WLE)_ξ` for product Haar (`β_W=0` actual Wilson) | `C_E≥2(L/D_0)^4` unbounded | **`COUNTEREXAMPLE`/`PROVED`** |
| `(UFD)_ξ`, `(LSF)` at `β_W=0` | both `0` (trivial) | `PROVED` (trivial) |
| `(UFD)_ξ`, `(LSF)` for actual Wilson `β_W>0` | not proved/not refuted | `OPEN` |
| `(Loc)+(BC_K)⇒(BL)` (`C_∂=q²K`) algebra | valid conditional implication; hypotheses false/unproved | `PROVED-CONDITIONAL` |
| Wilson small-`β` density/12-plaquette bound (2.4) | `ρ∈[e^{-24β},e^{24β}]`, `Var≥c_1` | `PROVED` |
| Cut-pattern counts `2n'^3`, fixed-path `T`/both counts | quoted/checked in earlier working reports; used here | `QUOTE`/`PROVED` |
| Actual Wilson `(BL)`, `(X_avg)` at `β_W>0` / tuning | not proved | `OPEN` |

---

## 7. Reproducibility

The checks use pure Python 3 standard library only and read no external data.

- `src/bl_bck_checks.py` - computes:
  - §[1]: exact `Fraction` 1D periodic Ising (`L=5`, weights `2^energy`, `3^energy`, `M=10`, `n'=6`, `x=1`): `T/B/D`, `Q^2=Q`, `max|D-QDQ|`, witness `F=(I-Q)e_0`, `QF=0`, `<F,DF>>0`.
  - §[2]: 4D sparse-bundle counts `D_0=⌊n'/2⌋+1`, `k=m^4`, `L=mD_0`, legal/distinct checks, lower bounds `K_BC≥2k`, `C_WLE≥2k` for `n'=4,6,8`, `m=2,3,4,6`.
  - §[3]: small-`β_W` constants `δ=e^{24β}-1`, `c_1=1-δ-4δ^2`, `c_1/4`, lower bound `(c_1/2)k` for `β=0,0.001,0.002,1/400,1/300`.
  - §[4]: exact 1D product-Haar brute force `max_A m(A)` for `n'=4,6`, `L=6,8,10,12,14`; dense 64×64 product-matrix top eigenvalue cross-check at `L=6,n'=4`.
- `logs/bl_bck_checks.log` - full output; all assertions pass (run time ~8 s).
- Run:
  ```
  cd the working archive
  python3 src/bl_bck_checks.py
  ```

---

## 8. Bottom line

- **Proved sharp negative results:** (i) `(BC_K)` with `L`-independent `K` is false for actual 4D SU(2) Wilson at every `0≤β_W≤1/300`, via explicit sparse cut-link monomials (`K≥(c_1/2)(L/D_0)^4→∞`), and at `β_W=0` the product-Haar `K=2` check fails even in 1D exact ANOVA (`max_A m(A)∼1.5L`); (ii) `(Loc)` is false for a strictly positive finite-range Gibbs model (exact rational 1D Ising `D-QDQ≠0` with explicit `F∈ker Q`, `<F,DF>>0`), invalidating the general finite-range proof claim in `XAVG_RP` §1.2(5); (iii) `(WLE)_ξ` is false in the product-Haar `β_W=0` testbed (`C_E≥2(L/D_0)^4` unbounded).
- **Not proved / still open:** actual Wilson `(Loc)` at `β_W>0` (expected false at order `β_W^{depth}`, proof sketch only), `(UFD)_ξ`, `(LSF)`, corrected degree-weighted `(WLE)`, actual Wilson `(BL)`/`(X_avg)` at `β_W>0` and along tuning. The conditional algebra `(Loc)+(BC_K)⇒(BL)` remains valid, but its hypotheses cannot be supplied by the claimed product finite-range/geometry arguments; any positive route must fix aspect ratio and handle sparse high-degree boundary modes or use the tail/operator-cluster replacement.
- **No a breakthrough claim.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
