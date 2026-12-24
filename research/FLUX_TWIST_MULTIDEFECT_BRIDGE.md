# Multi-defect flux/twist bridge and exact four-torus FVC slack allocation

## Integrator card

- **Claims / labels.**
  1. **Multi-defect consumer bridge (`PROVED`, finite-\(N\) exact algebra; `PROVED-CONDITIONAL` continuum).** For any finite rectangular spatial 3-torus, any \(x>0\), neutral bound \(A\in[0,e^x-1]\), spanning twist set \(S\subseteq\mathbb Z_2^3\setminus\{0\}\) and defect bounds \(d_k\le\varepsilon_k\), \(z\le A\) implies \(X=\log Z\le x\) whenever
     \[
     \tau_S(\varepsilon):=\min_{w\in W_S}\sum_{k\in S}w_k\varepsilon_k\le \frac{e^x-1-A}{e^x}=1-(1+A)e^{-x},
     \]
     where \(W_S\) is the fractional Fano cover polytope. The minimum is over the exact 64-vertex fractional Fano cover catalogue (1 uniform, 7 four-caps, 28 line-plus-point, 28 bases). The condition is sharp in the positive centre-graded transfer class at every \(x\) and every \(A\): above threshold there is a strictly positive symmetric group-circulant kernel tensored with a neutral block with \(z=A\), \(d_k\le\varepsilon_k\) and \(X>x\). Uniform-defect slice: \(r_k\ge 1-[1-(1+A)e^{-x}]/K_S\), \(K_S\in\{3/2,5/4,1,7/8\}\); values at \(x=c,1/2055,x_*\) reproduce all inherited threshold tables exactly.
  2. **Exact FVC four-torus slack functional (`PROVED`, finite-\(N\) algebra; `PROVED-CONDITIONAL` continuum).** On the four FVC tori with side shapes \((T_0,T_1,T_2,T_3)\) = (cubic, \(S_2\), \(S_2\), cubic) and weights \(w=(8,4,2,1)\), per-torus neutral bounds \(z_i^*\) and multi-defect bounds \(\varepsilon_{i,k}\) on spanning \(S_i\), define
     \[
     \Lambda_i:=2\log\frac{1+z_i^*}{1-\tau_{S_i}(\varepsilon_i)},\qquad \tau_{S_i}(\varepsilon_i)=\min_{v\ \mathrm{supp}\subseteq S_i}w^{(v)}\!\cdot\!\varepsilon_i .
     \]
     Then the FVC twist alternative holds if \(\sum_{i=0}^3 w_i\Lambda_i\le 2/137\); equivalently \(\max_{(v_0,\ldots,v_3)}\sum_i w_i\,2\log\frac{1+z_i^*}{1-w^{(v_i)}\cdot\varepsilon_i}\le 2/137\) over supported catalogue vertices. This functional is exact for the per-torus bound package: at equality the independent positive-kernel boundary witnesses attain weighted slack exactly \(2/137\), and above it no choice of per-torus trace bounds certifying the data can satisfy the FVC weighted slack budget.
  3. **Calibrated allocations (`PROVED` finite-\(N\) algebra; `NUMERICAL` decimals).** The unique maximin uniform trace allocation is \(x_i=1/2055\), with \(30/2055=2/137\) exactly. At this allocation and \(A=0\) the exact shape-adapted defect maxima are \(\varepsilon_{K}=(1-e^{-1/2055})/K\): all-seven \(K=7/8\) gives \(\varepsilon_{\rm all7}=5.5599957203\times10^{-4}\) (\(r_{\rm all}=0.999444000428\)), cubic axial class or \(S_2\) minimal cover \(K=3/2\) gives \(\varepsilon_{3/2}=3.2433308368\times10^{-4}\) (\(r=0.999675666916\)), \(K=5/4\) and \(K=1\) scale accordingly; at \(x=c\) the four thresholds are \(r_{1c}=0.999918624759\), \(r_{23}=0.999902349710\), \(r_{13}=0.999877937138\), \(r_{\rm all}=0.999860499586\); at the sharp single-cubic Wall-I threshold \(x_*=2.7115718183\times10^{-3}\) they are \(0.998194734115,0.997833680938,0.997292101172,0.996905258482\). The per-torus linear allocation \(x_i=1/(548w_i)\) saturates the budget and has \(X_i=e^{1/(548w_i)}-1\) equal to \(2.28128207\times10^{-4},4.56308457\times10^{-4},9.12825131\times10^{-4},1.82648351\times10^{-3}\).
  4. **Strict multi-defect FVC gain (`PROVED` exact rational / `COUNTEREXAMPLE` in positive-kernel class).** On each of the four tori take six tight twist defects \(\varepsilon_k=10^{-5}\) and one loose twist \(\varepsilon=1\). The catalogue minimum is exactly \(\tau_S(\varepsilon)=10^{-5}\) (cap cover supported on the six tight twists; exact primal optimizer \(p_e=\tau/4\) on the four sectors \(e\in\{1,2,4,7\}\), \(p_0=1-\tau\)), so the weighted slack functional is \(30\log(1/(1-10^{-5}))\approx 3.000015\times10^{-4}<2/137\) with rational crude bound \(30/99999<2/137\). The uniform all-seven rule at the same max defect 1 gives \(30\log 8\approx 62.38>2/137\) and its uniform permissible defect is only \(5.56\times10^{-4}\). Thus the exact vertex frontier strictly enlarges the FVC-consumer admissible region (a loose single twist is harmless when a tight supported cover exists).
- **Scope.** Finite-\(N\) exact transfer/Walsh algebra, positive centre-graded kernels and exact rational/80-digit Decimal constants. Consumer arrows to mass-gap route are `PROVED-CONDITIONAL` on the named actual-Wilson inputs M1-M6; mass-gap routeI and constructive existence have explicit non-arrows. No actual 4D SU(2) Wilson \(z_N,r_{k,N},E_{e,0}\), \((P)/(P_{\rm sec})\), \((B_{\rm tun})\), FVC_Wilson, \((H2)_{\rm diag}\), Def.-44 existence/nontriviality, L10/UV input, or Clay mass gap is proved. Toy/reduced-model flux/twist tables have no actual-Wilson consumer edge.
- **Constants.** \(c=1/8192=1.220703125\times10^{-4}\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(L=\log(1/\delta)=9.010852311502157\); \(L+\log2=9.7039994921\); \(L+\log3=10.1094646002\); \(D_*=2/137=0.0145985401459854\); \(w=(8,4,2,1)\), \(\sum w_i=15\); \(x_{\rm FVC}=1/2055=4.86618004866\times10^{-4}\); \(\eta_*=e^{1/2055}-1=4.867364226148006\times10^{-4}\); \(C_{\rm opt}=1/\eta_*=2054.50004055\); \(P_{\rm FVC}=1-e^{-1/2055}=4.864996255274679\times10^{-4}\); \(x_*=2.711571818314235\times10^{-3}\); \(\delta_*=e^{x_*}-1=2.71525145429\times10^{-3}\); \(P_*=1-e^{-x_*}=2.707898828060285\times10^{-3}\); \(30c=15/4096=0.003662109375<D_*\), exact ratio \(30c/D_*=2055/8192=4110/16384=0.2508544922\); necessary \(t_i=f^{-1}(D_*/w_i)=(9.132425171340\times10^{-4},1.828157641943\times10^{-3},3.663036489346\times10^{-3},7.353207196357\times10^{-3})\), \(r_i^{\rm nec}=(0.998175181468,0.996350356839,0.992700664753,0.985400935553)\).
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, no seed imports or file reads).
- **One-line public summary.** An exact multi-defect flux/twist consumer bridge and calibrated four-torus FVC slack functional, upgrading uniform twist thresholds to the sharp 64-vertex fractional-cover frontier with every missing Wilson dynamical input named.
- **Opening exploited -> result -> ledger change.** Accepted multi-defect fractional Fano cover frontier + calibrated flux/twist bridge and theorem-card packaging -> sharp multi-defect consumer bridge at general \(x\), exact four-torus weighted-slack functional with finite max-over-vertex form, exact calibrated/shape allocations and strict multi-defect FVC witness, updated consumer DAG and missing-input ledger M1-M8 -> **C04-L8 moves from OPEN to bridge-v2 supplied** (`PROVED` finite-\(N\) algebra / `PROVED-CONDITIONAL` continuum / exact missing inputs named), with secondary consumer consequence for **C04-L6** (exact weighted slack functional and allocations); actual-Wilson C04-L1..L7 stay OPEN.

---

## 1. Notation and finite-\(N\) dictionary

Let \(K=\mathbb F_2^3\) act as centre flux sectors \(e\in\{0,\ldots,7\}\), with characters \(\chi_e(k)=(-1)^{e\cdot k}\). For any finite rectangular spatial 3-torus, \(N,\beta>0\), Euclidean time \(T\), let \(R\) be the normalized positive Wilson transfer operator, \(\Pi_e\) the flux projections, \(C_k\) the commuting centre twists, and
\[
Z_e=\operatorname{Tr}(\Pi_e R^T)\ge0,\quad Z=\sum_e Z_e,\quad p_e=Z_e/Z,\quad X=\log Z,\quad
z:=Z_0-1,\quad \varphi:=Z-Z_0,\quad p_{\rm flux}:=\frac{\varphi}{Z}.
\]
Then \(Z=1+z+\varphi\), \(q:=\varphi/(1+z)=p_{\rm flux}/(1-p_{\rm flux})\) and
\[
p_e=\frac18\sum_{k\in K}\chi_e(k)r_k,\qquad
d_k:=1-r_k=2\sum_{e:k\cdot e=1}p_e,\qquad
p_{\rm flux}=\frac18\sum_{k\ne0}d_k,\qquad
X=\log(1+z)+\log(1+q)=\log\frac{1+z}{1-p_{\rm flux}}.
\]
These identities hold for every finite \(N,\beta,T\) with no cubic or shape assumption. Reflection positivity gives \(r_k>0\) and zero-flux strict dominance \(p_0>p_e\); all other quantitative values are dynamical.

For nonempty \(S\subseteq K\setminus\{0\}\) and \(\varepsilon=(\varepsilon_k)_{k\in S}\ge0\), define the dual-cover polytope and frontier
\[
W_S:=\Bigl\{w\ge0\ \mathrm{on}\ S:\ 2\sum_{k\in S:\,k\cdot e=1}w_k\ge1\quad\forall e\ne0\Bigr\},\qquad
\tau_S(\varepsilon):=\min_{w\in W_S}\sum_{k\in S}w_k\varepsilon_k,
\]
with minimum \(+\infty\) if \(W_S=\varnothing\) (equivalently \(S\) is non-spanning). The exact primal-dual theorem of the accepted multi-defect frontier gives \(W_S\ne\varnothing\) iff \(\operatorname{rank}_{\mathbb F_2}S=3\), and strong duality
\[
\tau_S(\varepsilon)=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0,\ d_k(p)\le\varepsilon_k\ \forall k\in S\Bigr\}.
\]
The polytope \(W_{\rm all}\) has exactly 64 vertices in four \(GL(3,2)\) orbits: (i) 1 uniform all-seven vector \(w=(1/8,\ldots,1/8)\) (sum \(7/8\)); (ii) 7 four-cap vectors \(w=1/4\) on a 4-cap (sum \(1\)); (iii) 28 line-plus-point vectors \(1/4\) on a Fano line and \(1/2\) on a point outside it (sum \(5/4\)); (iv) 28 basis vectors \(1/2\) on three independent twists (sum \(3/2\)). Every \(\tau_S(\varepsilon)\) equals the minimum of \(w\cdot\varepsilon\) over catalogue vertices supported in \(S\). Setting \(\varepsilon_k=\varepsilon\) on \(S\) gives the uniform slice \(\tau_S=K_S\varepsilon\), with the 9-orbit table \(K_S=\infty\) for rank \(<3\), and \(K_S=3/2,5/4,1,1,1,7/8\) on the six spanning orbit types; on a cubic box \(S_3\)-symmetric slices give five cover vertices, and on an \(S_2\) box 14 cover vertices (31 orbit-unions: 20 finite + 11 blind).

---

## 2. Multi-defect consumer bridge theorem

**Theorem 1 (multi-defect twist-to-trace bridge; `PROVED` finite-\(N\) algebra).** Fix \(x>0\), \(A\in[0,e^x-1]\), a nonempty spanning \(S\subseteq K\setminus\{0\}\), and defect bounds \(\varepsilon_k\ge0\). For every finite-\(N,\beta,T\) positive transfer datum,
\[
z\le A,\quad d_k\le\varepsilon_k\ (k\in S),\quad
\tau_S(\varepsilon)\le\frac{e^x-1-A}{e^x}=1-(1+A)e^{-x}
\quad\Longrightarrow\quad X\le x.
\tag{2.1}
\]
Conversely, if \(\tau_S(\varepsilon)>1-(1+A)e^{-x}\) (and \(\tau_S(\varepsilon)<1/2\)), there is a strictly positive symmetric group-circulant kernel on \(K\) tensored with a neutral \(2\times2\) block with \(z=A\), \(d_k\le\varepsilon_k\) on \(S\) and \(X>x\). Hence (2.1) is sharp in the positive centre-graded transfer class and, by restriction to \(G\)-invariant kernels, on every \(G\)-symmetric class for \(G\)-invariant defect patterns.

*Proof.* For every \(w\in W_S\), multiply the inequalities \(d_k=2\sum_{e:k\cdot e=1}p_e\) by \(w_k\) and sum:
\[
p_{\rm flux}=\sum_{e\ne0}p_e\le\sum_{e\ne0}p_e\Bigl(2\sum_{k:e\cdot k=1}w_k\Bigr)
=\sum_{k\in S}w_k d_k\le\sum_{k\in S}w_k\varepsilon_k.
\]
Taking the minimum over \(W_S\) gives \(p_{\rm flux}\le\tau_S(\varepsilon)\). Then \(1+z\le1+A\) and \(1-p_{\rm flux}\ge1-\tau_S(\varepsilon)\), so
\[
e^X=Z=\frac{1+z}{1-p_{\rm flux}}\le\frac{1+A}{1-\tau_S(\varepsilon)}
\le\frac{1+A}{1-(e^x-1-A)/e^x}=e^x,
\]
using \(\tau_S\le(e^x-1-A)/e^x\iff 1-\tau_S\ge(1+A)e^{-x}\). This proves (2.1).

For sharpness, let \(p^*\) be a primal optimizer of \(\tau:=\tau_S(\varepsilon)\) (attained by the accepted primal-dual theorem; \(\tau<1/2\) keeps the kernel strictly positive). Put \(p_0=1-\tau\) and
\[
\kappa(g):=\frac{1}{8p_0}\Bigl(p_0+\sum_{e\ne0}p_e^*\chi_e(g)\Bigr),\qquad K_{x,y}:=\kappa(x\oplus y).
\]
The 8-state symmetric group-circulant kernel \(K\) is strictly positive because \(\min_g\kappa(g)\ge(1-2\tau)/(8(1-\tau))>0\); it has Perron eigenvalue \(\lambda_0=1\), block eigenvalues \(\lambda_e=p_e^*/p_0\), trace \(1/p_0=\operatorname{Tr}K\), twist ratios \(\operatorname{Tr}(C_kK)/\operatorname{Tr}K=\kappa(k)/\kappa(0)=\sum_e p_e^*\chi_e(k)=1-d_k(p^*)\ge1-\varepsilon_k\), hence defects \(d_k\le\varepsilon_k\). Tensoring with the positive neutral block \(N=\frac12\bigl(\begin{smallmatrix}1+A&1-A\\1-A&1+A\end{smallmatrix}\bigr)\) (eigenvalues \(1,A\); trace \(1+A\)) leaves twist ratios unchanged, gives zero-flux trace \(1+A\) (so \(z=A\)) and total trace
\[
Z=\frac{1+A}{1-\tau}.
\]
At equality \(\tau=(e^x-1-A)/e^x\) this equals \(e^x\) (\(X=x\)); if \(\tau>(e^x-1-A)/e^x\) then \(Z>e^x\) and \(X>x\). If some \(\varepsilon_k=0\), either use the nonnegative kernel limit or a nearby positive pattern; the statement is unaffected. \(\square\)

**Corollary 1 (exact per-torus minimal trace bound).** Given only the per-torus data \(z\le A\) and \(d_k\le\varepsilon_k\) on spanning \(S\), the sharp bound is
\[
X\le x_S(A,\varepsilon):=\log\frac{1+A}{1-\tau_S(\varepsilon)}
\]
(with \(x_S=+\infty\) if \(\tau_S\ge1\)). No smaller \(x\) follows from these data alone, by the boundary kernel of Theorem 1. In particular \(X\le x\) iff \(\tau_S(\varepsilon)\le1-(1+A)e^{-x}\); the prefix "sufficient" is only because actual Wilson data need not attain the bound.

**Corollary 2 (uniform slice and calibrated threshold tables).** If \(d_k\le\varepsilon\) for all \(k\in S\), then \(\tau_S(\varepsilon)=K_S\varepsilon\), so (2.1) reads
\[
\varepsilon\le\frac{1-(1+A)e^{-x}}{K_S},\qquad\text{i.e.}\qquad
r_k\ge r_{K_S}(A;x):=1-\frac{1-(1+A)e^{-x}}{K_S}.
\tag{2.2}
\]
At \(A=0\), \(\varepsilon\le(1-e^{-x})/K_S\). The exact values at the three calibrated Wall-I targets are:

| target \(x\) | \(P=1-e^{-x}\) | \(r_{3/2}\) | \(r_{5/4}\) | \(r_1\) | \(r_{7/8}\) | status |
|---|---:|---:|---:|---:|---:|---|
| \(c=1/8192\) | \(1.220628622226\times10^{-4}\) | 0.999918624759 | 0.999902349710 | 0.999877937138 | 0.999860499586 | principal baseline |
| \(x_{\rm FVC}=1/2055\) | \(4.864996255275\times10^{-4}\) | 0.999675666916 | 0.999610800300 | 0.999513500374 | 0.999444000428 | \(30x_{\rm FVC}=2/137\) exact |
| \(x_*=2.711571818314\times10^{-3}\) | \(2.707898828060\times10^{-3}\) | 0.998194734115 | 0.997833680938 | 0.997292101172 | 0.996905258482 | sharp single-cubic mass-gap route |

The uniform slice of the multi-defect condition (2.1) is a polyhedral region in \(\varepsilon\)-space with facets indexed by the 64 cover vertices: it is not necessary to replace all defects by their maximum. Data requirement for a spanning \(S\): generic boxes need a basis of three twists (\(K=3/2\)); cubic boxes may use the single axial symmetry class (all three axial twists equal; \(K=3/2\)); \(S_2\) boxes need one of the four minimal size-3 saturated class unions (\(K=3/2\)); all-seven gives \(K=7/8\). Non-spanning \(S\) is blind (\(W_S=\varnothing\)) and a single axial twist on \(S_2\) or a generic box is blind.

---

## 3. Exact four-torus FVC weighted-slack functional

Adopt the FVC convention: \(T_i\) has \(i\) doubled sides and \(3-i\) short sides \(\ell_0\), with weights \(w_i=2^{3-i}\):
\[
T_0=(\ell_0,\ell_0,\ell_0)\ \text{cubic},\quad
T_1=(2\ell_0,\ell_0,\ell_0)\ S_2,\quad
T_2=(2\ell_0,2\ell_0,\ell_0)\ S_2,\quad
T_3=(2\ell_0,2\ell_0,2\ell_0)\ \text{cubic},
\]
so \((w_0,w_1,w_2,w_3)=(8,4,2,1)\), \(\sum_i w_i=15\). The accepted FVC twist alternative says that if on each torus the zero-flux gap is \(m_i>0\), neutral trace at shorter time is \(z_i(t_{0,i})\le\Theta_i\), \(z_i^*=\Theta_i e^{-m_i(\ell_0-t_{0,i})}\), and the trace bound \(X_i\le e^{x_i}-1\) holds with
\[
\sum_{i=0}^3 w_i\,2x_i\le\frac{2}{137}=D_*,
\tag{3.1}
\]
then Smith \(E\) follows (with the remaining Smith quantifiers and \(O(\theta^2)\) single-time slack).

**Theorem 2 (multi-defect FVC functional; `PROVED` finite-\(N\) algebra; `PROVED-CONDITIONAL` continuum).** For each torus \(i\), suppose \(0\le z_i^*<1\), a spanning \(S_i\) (on the torus shape; e.g. all seven or a shape-adapted class set) and defect bounds \(d_{i,k}\le\varepsilon_{i,k}\). Define
\[
\tau_i:=\tau_{S_i}(\varepsilon_i)=\min_{v:\,\mathrm{supp}(v)\subseteq S_i}w^{(v)}\!\cdot\!\varepsilon_i,
\qquad
\Lambda_i:=2\log\frac{1+z_i^*}{1-\tau_i}\quad(\tau_i<1).
\tag{3.2}
\]
Then the FVC weighted-slack condition
\[
\sum_{i=0}^3 w_i\Lambda_i\le\frac{2}{137}
\tag{3.3}
\]
implies \(X_i\le x_i^*:=\frac12\Lambda_i\) on each torus with \(\sum_i w_i2x_i^*=\sum_i w_i\Lambda_i\le D_*\); hence the FVC twist route yields \(E\). Equivalently, since \(\tau_i\) is the minimum over supported catalogue vertices and \(x\mapsto2\log((1+z_i^*)/(1-x))\) is increasing,
\[
\sum_{i=0}^3 w_i\max_{v_i:\,\mathrm{supp}(v_i)\subseteq S_i}2\log\frac{1+z_i^*}{1-w^{(v_i)}\!\cdot\!\varepsilon_i}\le\frac{2}{137}.
\tag{3.4}
\]
This is the finite maximum over the \(64^4\) catalogue-vertex tuples (decoupled per torus: compute \(\tau_i\) by at most 64 linear forms, then one sum of four logs).

*Proof.* By Theorem 1 (or Corollary 1) on each torus with \(x_i=x_i^*\), \(A=z_i^*\), the condition \(\tau_i\le1-(1+z_i^*)e^{-x_i^*}\) is exactly \(x_i^*\ge\log((1+z_i^*)/(1-\tau_i))=\frac12\Lambda_i\). Setting \(x_i=x_i^*\) gives \(X_i\le x_i^*\) on every torus, and (3.3) is precisely (3.1). The max form follows from \(\tau_i=\min_v w^{(v)}\cdot\varepsilon_i\) and monotonicity of \(\log\frac{1+z}{1-x}\) in \(x\). \(\square\)

**Sharpness for the bound package.** If \(\sum_i w_i\Lambda_i>2/137\), apply the boundary/above-threshold kernel construction of Theorem 1 independently on each torus (using its own primal optimizer \(p_i^*\) and neutral block of trace \(1+z_i^*\)); this yields strictly positive centre-graded transfer data on the four tori with \(z_i=z_i^*\), \(d_{i,k}\le\varepsilon_{i,k}\), and \(X_i\ge\frac12\Lambda_i\), with strict inequality on the weighted slack. Therefore any set of per-torus trace bounds \(x_i\) certifying \(X_i\le x_i\) from this data must satisfy \(x_i\ge\frac12\Lambda_i\) and cannot satisfy (3.1). This is sharpness of the FVC sufficient criterion for the given per-torus bounds, not a claim that actual Wilson \(E\) fails; additional dynamical control would be needed to certify \(E\) in that regime.

### 3.1 Calibrated allocations and exact constants

1. **Uniform maximin allocation is unique.** If \(x_i\ge0\) satisfy (3.1), then with \(\sum w_i=15\),
   \[
   \min_i x_i\le\frac{\sum_i w_i x_i}{15}\le\frac{D_*}{30}=\frac1{2055}.
   \]
   Equality \(\min_i x_i=1/2055\) occurs iff \(x_0=x_1=x_2=x_3=1/2055\). This is the exact FVC-optimal uniform trace threshold \(X_i\le\eta_*=e^{1/2055}-1=4.867364226148006\times10^{-4}\), with \(30/2055=2/137\) exactly. The principal uniform allocation \(x_i=c\) gives \(30c=15/4096=0.003662109375<D_*\), ratio \(30c/D_*=2055/8192=0.2508544922\) (slack \(0.01093643\)).
2. **Shape-adapted defect maxima at \(x_{\rm FVC}\).** At \(A=0\), \(\varepsilon_K=(1-e^{-1/2055})/K=P_{\rm FVC}/K\) with \(P_{\rm FVC}=4.864996255274679\times10^{-4}\). Thus:
   - all-seven \(K=7/8\): \(\varepsilon_{\rm all7}=(8/7)P_{\rm FVC}=5.559995720313919\times10^{-4}\), \(r=1-\varepsilon=0.999444000428\), and \(q^*=7\varepsilon/(8-7\varepsilon)=\eta_*\);
   - cubic axial class or \(S_2\) minimal size-3 class union \(K=3/2\): \(\varepsilon_{3/2}=(2/3)P_{\rm FVC}=3.243330836849786\times10^{-4}\), \(r=0.999675666916\), \(q^*=(3/2)\varepsilon/(1-(3/2)\varepsilon)=\eta_*\);
   - \(K=5/4\): \(\varepsilon=3.891997004219743\times10^{-4}\) (\(r=0.999610800300\)); \(K=1\): \(\varepsilon=4.864996255274679\times10^{-4}\) (\(r=0.999513500374\)).
   At \(x=c\) the same formula \(\varepsilon_K=(1-e^{-c})/K\) gives the principal thresholds in row 1 of the table. For the cubic tori \(T_0,T_3\) the axial class gives \(K=3/2\); for \(S_2\) tori \(T_1,T_2\) the four minimal class unions give \(K=3/2\); no single twist orbit works on \(S_2\).
3. **Per-torus linear allocation.** Put \(x_i=1/(548w_i)\), i.e. \(2x_i=D_*/(4w_i)\). Then \(\sum_iw_i2x_i=4\cdot D_*/4=D_*\) exactly, and
   \[
   X_i=e^{1/(548w_i)}-1=(2.28128207\times10^{-4},4.56308457\times10^{-4},9.12825131\times10^{-4},1.82648351\times10^{-3}),
   \]
   with ratios \(X_i/c=(1.868826,3.738079,7.477863,14.962553)\). At this allocation, the uniform all-seven exact defect maxima are \(\varepsilon_i=(8/7)(1-e^{-1/(548w_i)})=(2.606584874\times10^{-4},5.212575248\times10^{-4},1.042277304\times10^{-3},2.083604058\times10^{-3})\), and the cubic/\(S_2\) \(K=3/2\) maxima are \(\varepsilon_i=(2/3)(1-e^{-1/(548w_i)})=(1.520507843\times10^{-4},3.040668894\times10^{-4},6.079950939\times10^{-4},1.215435701\times10^{-3})\).
4. **Necessary FVC constants (accepted, independently rechecked).** \(t_i=f^{-1}(D_*/w_i)\) with \(f(t)=2\log(1+t)-\log(1+t^2)\):
   \[
   (t_i)=(9.132425171340\times10^{-4},1.828157641943\times10^{-3},3.663036489346\times10^{-3},7.353207196357\times10^{-3}),
   \]
   \(r_i^{\rm nec}=(1-t_i)/(1+t_i)=(0.998175181468,0.996350356839,0.992700664753,0.985400935553)\). The torus-0 necessary twist bound is strictly weaker than the C04 all-seven sufficient threshold \(r_{\rm all}=0.999860499586\) at \(x=c\); Smith \(E\) does not imply the C04 sufficient threshold.

### 3.2 Strict multi-defect gain on the four FVC tori

**Proposition 3 (`PROVED` exact rational finite-\(N\) algebra; `COUNTEREXAMPLE` in positive-kernel class).** On each of the four tori \(T_i\), let \(S_i=\{1,\ldots,7\}\) and defect bounds
\[
\varepsilon_k=10^{-5}\quad(k=1,\ldots,6),\qquad \varepsilon_7=1.
\]
Then:
1. \(\tau_S(\varepsilon)=10^{-5}\) exactly. The cap cover supported on the six tight twists gives the upper bound \(10^{-5}\); the primal vector \(p_0=1-10^{-5}\), \(p_e=10^{-5}/4\) for \(e\in\{1,2,4,7\}\), \(p_e=0\) otherwise, satisfies \(d_k=10^{-5}\) for \(k=1,\ldots,6\) and \(d_7=2\times10^{-5}\le1\), so \(p_{\rm flux}=10^{-5}\) attains the dual bound.
2. With \(z_i^*=0\) on all four tori, the multi-defect FVC functional gives
   \[
   \sum_{i=0}^3w_i\Lambda_i=30\log\frac1{1-10^{-5}}=3.0000150001\times10^{-4}<\frac{2}{137}=0.014598540146,
   \]
   with the purely rational bound \(30\cdot10^{-5}/(1-10^{-5})=30/99999<2/137\); the slack factor is \(D_*/(3.000015\times10^{-4})\approx48.66\).
3. The uniform all-seven rule with the same maximum defect \(1\) gives \(\tau_{\rm unif}=\frac78\cdot1=\frac78\), weighted slack \(30\log8\approx62.38>2/137\) (and the uniform all-seven allowable defect at \(x_{\rm FVC}\) is only \(5.56\times10^{-4}\), 1799 times smaller than 1). Thus replacing the uniform max-defect threshold by the exact 64-vertex frontier converts a failing profile into a certified one.

*Sharp boundary kernel (exact rational stand-in).* With \(\delta_q=122077763383771/10^{18}\), \(A_q=\delta_q/3\), \(\tau_q=(\delta_q-A_q)/(1+\delta_q)\) and \(p_q\) the scaled primal optimizer, the group-circulant kernel \(\kappa(g)=\frac1{8p_0}(p_0+\sum_{e\ne0}p_e\chi_e(g))\) is strictly positive (\(\min\kappa=(1-2\tau_q)/(8(1-\tau_q))>0\)), has trace \(1/p_0\), twist ratios \(1-d_k(p_q)\), and tensored with the neutral block of trace \(1+A_q\) gives total trace \((1+A_q)/(1-\tau_q)=1+\delta_q\) exactly; scaling \(\varepsilon\) by \(1001/1000\) gives trace \(>1+\delta_q\). The independent check script verifies this rational construction and its exact kernel identities.

---

## 4. Consumer DAG: accepted C04 results -> mass-gap route / mass-gap routeI / constructive existence

```
finite-N C04 algebra (PROVED)                                consumer target
----------------------------------------------------------------------------------
Walsh dictionary + exact 64-vertex frontier (Thm 1)  --> FVC twist route / Smith E (mass-gap route)
  multi-defect per-torus bound Lambda_i (Thm 2)      --> FVC four-torus weighted slack <= 2/137
  uniform slice thresholds r_K(A;x)                  --> single-cubic (B_*(x_*)) / principal (B^o)
shape-orbit trace/gap bounds (Z_O <= (delta-z)/g,    --> C02/C01 sector budgets, (B_tun), flux gaps
  sE_e0 >= L + log(g m_e), g in {1,2,3})                 conditional on actual X<=c, sector data
partial-twist blindness / twist-only obstruction     --> required spanning S + neutral z_i* (no twist-only route)
shape-saturated FVC weights & z_i*                   --> exact four-torus budget; no per-torus delta_i=D*/w_i
finite-N C04 data / single-box traces                -X-> mass-gap routeI (H2)_diag / BP_loc (S1,S2 separations)
reduced/toy anisotropic/Z2/free-rotor tables         -X-> actual Wilson anisotropy or any Wilson consumer
----------------------------------------------------------------------------------
```

| Edge | Accepted C04 result | Consumer target | Exact constants | Missing actual-Wilson hypothesis / obstruction | Label |
|---|---|---|---|---|---|
| report | Theorem 1 multi-defect bridge | single-box trace \(X\le x\), then mass-gap route | \(\tau_S(\varepsilon)\le1-(1+A)e^{-x}\); \(r_K=1-[1-(1+A)e^{-x}]/K\); 64 vertices; \(K\in\{3/2,5/4,1,7/8\}\) | actual Wilson \(z_N\le A\) and defect bounds on a spanning \(S\) at one fixed principal box (M1); \((P_{\rm sec})\) for continuum transfer (M2) | `PROVED` finite-\(N\) algebra; `PROVED-CONDITIONAL`; actual inputs `OPEN` |
| report | Theorem 2 FVC functional | FVC twist alternative \(\Rightarrow\) Smith \(E\) | \(\Lambda_i=2\log((1+z_i^*)/(1-\tau_i))\), \(\sum w_i\Lambda_i\le2/137\); \(w=(8,4,2,1)\); \(D_*=2/137\) | actual FVC_Wilson on four tori: \(m_i>0\), \(\Theta_i\), \(z_i^*\), multi-defect bounds \(\varepsilon_{i,k}\) on spanning \(S_i\) satisfying (3.3) uniformly in \(N\) (M3,M6) | `PROVED` finite-\(N\) algebra; `PROVED-CONDITIONAL`; actual inputs `OPEN` |
| report | Uniform calibrated allocations | principal-box / FVC trace criteria | \(x_i=1/2055\) unique maximin, \(30/2055=2/137\); \(30c=15/4096<D_*\), ratio \(2055/8192\); shape defect maxima \(5.5599957203\times10^{-4}\) (all-seven) and \(3.2433308368\times10^{-4}\) (\(K=3/2\)) | actual \((C04\text{-Witness})\), moving-box quantifier/trajectory alignment, \((B^o)/(B_{\rm tun})\), \(z_i^*\ge0\) actual values | `PROVED-CONDITIONAL`; actual inputs `OPEN` |
| report | Shape-orbit trace/gap bounds | C01/C02 sector budgets, \((B_{\rm tun})\), flux-gap floors | \(Z_O\le(\delta-z)/g\); \(sE_{e,0}\ge L+\log(g m_e)\); \(L=9.0108523115\), \(L+\log2=9.7039994921\), \(L+\log3=10.1094646002\); \(g\in\{1,2,3\}\), no factor 7 | actual \(X\le c\) or sector-resolved tail/zero-free input, actual sector multiplicities \(m_e\), all-sector convergence \((P_{\rm sec})\); actual \(z_N,r_{k,N}\) at principal box OPEN | `PROVED` conditional on \(X\le c\); `OPEN` actual |
| report | Partial-twist blindness + twist-only neutral-block obstruction | minimum consumer data requirement | non-spanning \(S\) blind; proper spanning \(S\) leaves dominant-sector order ambiguous; neutral block \(M=10,\rho=e^{-7}\) has \(b_0=0.0181466733>1/548\), \(D\ge8b_0=0.145173386>2/137\) with all \(r_k=1\) | twists alone cannot bound \(E\); neutral trace \(z_i^*\) or neutral spectral/second-time input is indispensable; reflection positivity gives only \(r_k>0\) | `PROVED` finite-\(N\) blindness; `COUNTEREXAMPLE` positive-kernel class |
| report | Single-box finite-\(N\) C04 data | mass-gap routeI One Cube \((H2)_{\rm diag}\), \(BP_{\rm loc}\), \(BP\) | **No arrow.** S1 pure-link flat refinement: \((H2)\) with \(C_A=C_B=\Gamma=1\) and \(BP_{\rm loc}(n_k,1)\) yet \(X=3\log2=2.0794415\), \(D=45\log2=31.19\); S2 i.i.d. time-slice scalar: \(X_T=0\) yet \(BP_{\rm loc}\) fails | mass-gap routeI needs \((H2)_{\rm diag}\) for all intermediate non-Wilson dyadic laws with uniform \(C_A<\infty,\prod C_B\le\Gamma\), Def.-44 diagonal existence/nontriviality, and AC regularity; cube chain does not commute with time transfer; geometry mismatch | `PROVED` separations; `OPEN` actual |
| report | Any finite-\(N\) C04 algebra | constructive existence / Def.-44 / UV stability / L10 | **No edge** | existence engine needs Balaban (B1)-(B3), (I1) joining-scale OPE, (I2) increment-birth/stress, (SP)/bridge, literal L10/`BR-L10∞`, OS reconstruction; C04 supplies none | `OPEN` |
| report | reduced/toy anisotropic 2+1D Z2, free-rotor, finite-group 4D Z2 tables | none to actual Wilson | toy/reduced tables only | no actual-Wilson value, switching theorem, or continuum transfer; scope tags enforced | `NUMERICAL`/`COUNTEREXAMPLE` toy/model only |

**mass-gap routeI non-arrow (detail).** mass-gap routeI requires \((\mathrm{H1})+(\mathrm{H2})_{\rm diag}\) over the straight-path dyadic tower including intermediate non-Wilson laws plus a separate Def.-44 diagonal limit. C04 data are single-box traces/twist ratios on rectangular spatial 3-tori; they do not bound the cube Dirichlet form or off-diagonal blocks. The S1 separation satisfies \((H2)\) with unit constants and \(BP_{\rm loc}(n_k,1)\) while every compatible box has \(X=3\log2\gg x_*>c\) and \(D=45\log2\gg2/137\); S2 has \(X_T=0\) for all \(T\) yet \(BP_{\rm loc}\) fails on large boxes. Both are model-class separations, not actual Wilson statements.

**Constructive existence non-arrow.** Balaban (B1)-(B3), (I1) OPE joining-scale local norm, (I2) increment-birth/stress, (SP)/bridge, and literal L10/`BR-L10∞` are independent UV/continuum inputs. Even a complete C04 Wall-I bridge supplies only the conditional mass-gap side once existence is established; it gives no Clay existence claim.

---

## 5. Exact missing dynamical input ledger (what C04-L8 closes and what stays OPEN)

- **M1 - Actual principal-box Wilson data.** Values/bounds for \(z_N(s)\), the multi-defect vector \(d_{k,N}(s)\) on a spanning set \(S\) (or shape-adapted class set) at one fixed principal box along \(\beta_N\to\infty\). Finite-\(N\) identities do not evaluate them; reflection positivity gives only \(r_k>0\) and \(p_0>p_e\).
- **M2 - Sector-resolved convergence.** `(P_sec)` (sector traces \(Z_e\) and twists \(r_k\), not trace-only `(P)`), `(CTL)_s`, `(FV-LIM)/(RG-LIM)`, no-escape/tightness, trajectory/admissibility match to attach finite-\(N\) criteria to continuum \(X_{\rm cont}(s)\), `(B^o)`, `(B_tun)`. All OPEN for actual Wilson.
- **M3 - FVC_Wilson multi-defect input.** On one admissible \(\ell_0\) and all \(N\ge K\), on all four tori \(T_i(\ell_0)\): zero-flux gap \(m_i>0\), neutral shorter-time thermal trace \(\Theta_i\), neutral bounds \(z_i^*=\Theta_i e^{-m_i(\ell_0-t_{0,i})}\), and defect bounds \(\varepsilon_{i,k}\) on spanning \(S_i\) satisfying the exact weighted condition (3.3). Equivalent to \(E\) up to dyadic dilation \(j\ge12\) and \(O(\theta^2)\) single-time slack. OPEN.
- **M4 - Effective multiplicity / thermal control.** Fine effective multiplicities \(m_{i,0}\le M_{i,0}\), \(m_{i,f}\le M_{i,f}\), or direct two-time traces; even at exact twists \(M\le e^{2/2055}=1.000973710\) is required in the rank-one route, and \(M=1.0005\) cuts the rank-one budget to \(2.3666\times10^{-4}\). OPEN.
- **M5 - RG transport input.** Actual `C-RG` centre-1-form equivariance, `D-RG` inequalities with explicit \(\eta_i\), and normalized budgets \(\eta_i\le\eta_{\rm rank1}\approx4.86517\times10^{-4}\) / conservative \(\approx2.43258\times10^{-4}\) / trace \(\approx4.864996\times10^{-4}\); existing strong-coupling/Balaban/referee estimates do not supply a positive weak-coupling \(\eta\). OPEN.
- **M6 - Shape-adapted allocation inputs.** Actual per-torus \(z_i^*\ge0\) (not assumed zero), per-torus defect bounds on the cubic tori \(T_0,T_3\) and \(S_2\) tori \(T_1,T_2\), and shape-consistent class means. Do not set \(\delta_i=D_*/w_i\); allocate through the exact \(\Lambda_i\) or \(x_i\). OPEN.
- **M7 - mass-gap routeI inputs.** `(H2)_diag` split inequality for all \(j=1,\ldots,k\) including intermediate non-Wilson laws, uniform \(C_{A,j}\le C_A<\infty\), \(\prod C_{B,i}\le\Gamma<\infty\); Cor.-166 `(H1)`; Def.-44 diagonal limit existence + nontriviality \(H\ne\mathbb C\Omega\); uniform observable AC renormalization; or all-tori variant. OPEN.
- **M8 - Existence/UV inputs.** Balaban (B1)-(B3), `(I1)` OPE joining-scale local norm, `(I2)` increment-birth/stress, `(SP)`/bridge, literal L10/`BR-L10∞`, full OS reconstruction/Wightman/stress-tensor inputs. Independent of C04; OPEN.

**Ledger movement.** C04-L8 moves from OPEN at wave launch to **bridge-v2 supplied**: sharp multi-defect consumer theorem, exact four-torus FVC weighted-slack functional, exact calibrated/shape allocations, strict multi-defect witness, edge-by-edge consumer DAG, and named missing inputs M1-M8 (`PROVED` finite-\(N\) algebra / `PROVED-CONDITIONAL` continuum). C04-L6 receives the exact weighted-slack functional and calibrated allocations as a supporting consumer result; actual \((P_{\rm sec})/(B_{\rm tun})\), FVC_Wilson, and all actual-Wilson values of C04-L1-L7 remain OPEN.

---

## 6. Errata, adjudications, and audit notes

1. **Reaffirmed inherited corrections (all rechecked).** FVC torus-index/weight pairing: \(T_i\) has \(i\) doubled sides and weight \(w_i=2^{3-i}\), so cubic tori carry weights \(8,1\) and \(S_2\) tori carry \(4,2\); do not pair weight 8 with the all-doubled cubic torus. Factor-7 flux-gap withdrawal: use orbit size \(g\in\{1,2,3\}\) and true bottom multiplicity \(m_e\) in \(L+\log(g m_e)\); no universal factor 7. Weighted slack must include \(z_i^*\): use (3.3); the pure \(q\)-only inequality is the \(z_i^*=0\) slice. Cubic axial twist is a class-level statement (all three axial twists equal); a single axial twist on \(S_2\) or generic boxes is blind. Scope labels separate toy/reduced/model classes from actual Wilson.
2. **FVC sharpness wording.** In Theorem 2, "sharp" means exactness of the weighted-slack functional for the per-torus bound package in the positive centre-graded class; exceeding \(2/137\) does not prove actual Wilson \(E\) fails, only that the FVC sufficient criterion cannot be certified from those bounds without additional dynamical input.
3. **Constant audit.** All calibrated constants, threshold tables at \(c,1/2055,x_*\), the \(x_*\) ratio \(22.213196\), the linear-allocation values and ratios \(X_i/c\), necessary \(t_i,r_i^{\rm nec}\), and the 64-vertex/127-subset/\(S_3\)/\(S_2\) slice distributions pass exact checks in `checks.py`/`checks.log` (`SUMMARY PASS=90 FAIL=0`, `ALL CHECKS PASSED`). The ratio list in the prior bridge is \(X_i/c\), not \(x_i/c\): \(x_i/c=(1.868613,3.737226,7.474453,14.948905)\), while \(X_i/c=(1.868826,3.738079,7.477863,14.962553)\); both are consistent with \(X_i=e^{x_i}-1\) and no constant is changed. The exact 64-vertex catalogue, its GL(3,2) orbit sizes \((1,7,28,28)\), its double-cover constraints, and its uniform-slice \(K_S\) distributions are independently regenerated by `checks.py` without imports from seed code.
4. **Scope avoidance.** The 64-vertex catalogue and primal-dual equality are accepted finite-\(N\) algebra from the multi-defect frontier; the present report adds the general-\(x\) consumer theorem, the four-torus FVC functional/allocations, the strict gain witness, and the independent checks. No toy/finite-group/reduced-model table is used as an actual-Wilson consumer edge.

---

## 7. Reproducibility

`checks.py` (pure Python 3 stdlib; exact `Fraction` for all finite algebra/catalogue/allocations/witness, 80-digit `Decimal` for transcendental constants and calibrated decimal tables; deterministic; reads no files and imports no seed code) runs six sections:

- **S0.** Exact constants and calibrated allocations: \(\delta,\eta_*,C_{\rm opt},L,L+\log2,L+\log3\); \(30c\) and its exact ratio to \(D_*\); \(30x_{\rm FVC}=D_*\); unique maximin identity \(D_*/30=x_{\rm FVC}\); linear-allocation budget identity and printed \(X_i\), \(X_i/c\); necessary \(t_i,r_i^{\rm nec}\) by 260-step bisection.
- **S1.** Exact rational Walsh dictionary: \(d_k\), \(p_e\), \(p_0\), \(p_0-p_e\), \(p_{\rm flux}=\frac18\sum d_k\), \(q=\varphi/(1+z)\), \(X=\log Z\) decomposition.
- **S2.** Exact 64-vertex catalogue: Fano lines/pairs, seven 4-caps, 28 line-plus-point, 28 bases, 1 uniform; all 64 satisfy every double-cover inequality; all 64 sums; 168-element \(GL(3,2)\) closure and orbit sizes; \(K_S\) distribution over all 127 nonempty subsets; \(S_3\) (5 finite vertices) and \(S_2\) (14 finite vertices, 31 orbit-unions = 20 finite + 11 blind) slice distributions.
- **S3.** Threshold tables at \(c,1/2055,x_*\) against every printed value; exact relation \(\varepsilon_{\rm all7}=\frac87(1-e^{-1/2055})=8\eta_*/[7(1+\eta_*)]\) and \(q^*=\eta_*\) for all-seven and \(K=3/2\); linear-allocation defect maxima.
- **S4.** Sharp multi-defect witness: exact catalogue minimum \(\tau=10^{-5}\), exact primal optimizer \(d_1=\cdots=d_6=10^{-5}\), \(d_7=2\times10^{-5}\le1\), weak-cover inequalities, FVC budget \(30/99999<2/137\), uniform failure, exact rational stand-in boundary kernel (positivity, trace, twist ratios, block eigenvalues, total trace \(1+\delta_q\), just-outside scaling).
- **S5.** Consumer DAG arithmetic: S1 \(X=3\log2\), \(D=45\log2\); \(\log(63/32)\in(0.67,0.68)\); Smith \(q=3416/3425<1\); \(30c<D_*\); \(E\Rightarrow TW\) necessary \(r_{\rm nec,0}<\sqrt{2e^{-1/548}-1}<r_{\rm all}(c)\).

Run `python3 checks.py > checks.log`. The script prints `SUMMARY PASS=90 FAIL=0` and `ALL CHECKS PASSED` (see `checks.log` in the work directory). All checks are pure arithmetic/linear algebra; no floating point enters the certified finite-\(N\) inequalities.

---

## 8. Credits and labels

Inputs: multi-defect twist-frontier report (64-vertex fractional Fano cover catalogue, exact rational primal-dual certificates, shape-saturated slices); prior calibrated bridge/consumer report (parametric dual-cover bridge, FVC constants and errata); theorem-card and scope-enforcement report; shape-resolved LP/orbit/FVC seeds; accepted FVC/MAC estimate-relation corpus. No unlicensed external material is used.

**Labels.** `PROVED`: finite-\(N\) Walsh dictionary, multi-defect consumer bridge Theorem 1 with sharp positive-centre-graded boundary witnesses, exact per-torus minimal trace bound, uniform slice threshold formula and all exact tables, exact 64-vertex catalogue regenerated and \(K_S\)/shape-slice distributions, four-torus FVC functional Theorem 2, calibrated/maximin/linear allocations, exact rational multi-defect witness and boundary kernel identities. `PROVED-CONDITIONAL`: continuum Wall-I arrows from actual-Wilson data M1-M6; any mass-gap conclusion additionally conditional on existence/OS interface M8. `COUNTEREXAMPLE`: positive-centre-graded twist-blind/neutral-block/bad-endpoint witnesses; uniform-all-seven failure versus multi-defect success in the abstract positive transfer class; mass-gap routeI S1/S2 separations in their stated model classes; reduced/toy anisotropy only within those models. `NUMERICAL`: decimal constants, \(x_*\) threshold values and necessary \(t_i\) (80-digit Decimal/bisection). `OPEN`: actual 4D SU(2) Wilson \(z_N,r_{k,N},E_{e,0}\), multi-defect bounds at a fixed principal box, flux-vacuum ordering/gaps, \((P)/(P_{\rm sec})\), \((B_{\rm tun})\), FVC_Wilson, \((H2)_{\rm diag}\), Def.-44 existence/nontriviality, L10/UV inputs, and the Clay mass gap.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
