# Shape-resolved flux-twist polytope, exact LP classification, and anisotropic sector switching

**Slot:** report · **Campaign C04 (P4 proof/synthesis)** · **Date:** 2026-12-23
**Scope:** Flux/twist sector theory at the principal box: exact Walsh dictionaries for all rectangular shapes (cubic, prism, generic), the complete sharp twisted-ratio LP classification over all 127 subsets of \(\mathbb F_2^3\setminus\{0\}\), exact prism invariants, sharp gap/sector budgets across the four Smith shapes, and exact anisotropy-induced vacuum-sector switching thresholds in the tractable free-holonomy rotor.

**Labels (once):** `PROVED` = exact finite algebra/proof; `PROVED-CONDITIONAL` = under a named open input; `NUMERICAL` = deterministic finite evaluation; `COUNTEREXAMPLE` = model/positive-sector class only; `OPEN` = actual 4D SU(2) Wilson dynamical inputs. **No new actual-Wilson dynamical theorem is claimed:** all actual-Wilson statements below are exact finite-\(N\) algebraic identities/inequalities valid at every \(\beta,N\); the sharp thresholds and switching roots are exact/ numerical in the stated model classes.

---

## 0. Verdict at a glance

1. **Exact shape-resolved Walsh dictionary (`PROVED`, finite \(N\) and continuum under sector-resolved (P)).** For every rectangular spatial torus with side lengths \(L_1,L_2,L_3\), the residual permutation symmetry \(\Gamma(L)\le S_3\) (the permutations preserving equal side lengths) acts isospectrally on flux sectors and twists. On the four Smith tori \(T_i=(\underbrace{2\ell_0,\ldots,2\ell_0}_{i},\underbrace{\ell_0,\ldots,\ell_0}_{3-i})\) the classes are: \(T_0,T_3\) cubic (\(\Gamma=S_3\)), **\(T_1,T_2\) prism** (\(\Gamma=\mathbb Z_2\), five flux/twist orbits). The cubic dictionary of earlier working reports is recovered; the new prism dictionary is an exact invertible \(5\times5\) rational map (Theorem 2.1).

2. **Complete sharp LP classification of all twist subsets (`PROVED`).** For any nonempty \(S\subseteq\mathbb F_2^3\setminus\{0\}\), define
   \[
   K_S:=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0,\ 2\sum_{e:k\cdot e=1}p_e\le1\ \ \forall k\in S\Bigr\}.
   \]
   If \(\operatorname{rank}S<3\) (all subsets of sizes \(1,2\) and the 7 lines of size \(3\)), \(S\) is **blind** (no small-\(\epsilon\) bound: a hidden sector \(e\in S^\perp\setminus\{0\}\) can carry flux with \(d_S=0\)). For spanning \(S\), the exact values over all 127 subsets fall into **six GL\((3,\mathbb F_2)\) classes**: \(|S|=3\) basis \(\Rightarrow K=3/2\) (28 subsets); \(|S|=4\) non-hyperplane \(\Rightarrow K=5/4\) (28); \(|S|=4\) affine hyperplane \(\Rightarrow K=1\) (7); \(|S|=5\Rightarrow K=1\) (21); \(|S|=6\Rightarrow K=1\) (7); \(S=\)all \(\Rightarrow K=7/8\) (1). Dual certificates are verified in `checks.py`; uniform-bound threshold is \(r\ge r_{\rm req}(K;A)=1-\frac{\delta-A}{K(1+\delta)}\) when \(z\le A\).

3. **Unconditional actual-Wilson consequences (`PROVED` finite \(N\)).** For every finite-\(N\) SU(2) Wilson transfer matrix at any \(\beta\) and shape: \(p_{\rm flux}=\frac18\sum_{k\ne0}d_k\) exactly; \(p_{\rm flux}\le K_S\max_{k\in S}d_k\) for every spanning \(S\); \(p_e\le\frac12\min_{k:e\cdot k=1}d_k\); and the feasible twist polytopes are exact rational images of the probability simplex. On cubic Smith tori one axial twist orbit controls all flux, \(p_{\rm flux}\le\frac32 d_1\) (report); on the prism tori **no single twist orbit spans** - the minimal spanning pairs are \(A+B,A+E,B+D,D+E\) (three twists), giving e.g. \(p_{\rm flux}\le d_A+\frac12 d_B\), while the pair \(A+D\) spans at \(K=1\).

4. **Sharp sector/gap budgets across shapes (`PROVED` under \((B^\circ)\)).** Under \(X_N(s)\le c\) and any orbit \(O\) of size \(r_O\), each sector trace obeys \(Z_e\le(\delta-z)/r_O\), hence \(sE_{e,0}\ge L+\log(r_O m_e)\), \(L=\log(1/\delta)=9.010852311503\). New prism factors: \(r_A=r_D=2\), \(r_B=r_C=r_E=1\) (cubic: \(r_{w=1}=r_{w=2}=3\), \(r_{w=3}=1\)). At \(m_e=1\): cubic gaps \(L+\log3=10.109465\) (weights 1,2), \(L=9.010852\) (weight 3); prism gaps \(L+\log2=9.703999\) (orbits \(A,D\)), \(L\) (\(B,C,E\)). All sharp in the positive-sector class.

5. **Anisotropic flux-vacuum switching, exact reduced-model thresholds (`NUMERICAL` + exact identities).** In the free holonomy rotor at \(\beta_{\rm eff}=1\) (\(x=1/4\)) with \(Z_e=\frac12(\prod_i S_{e_i}(xr_i^2)+\delta_{e,0})\), \(S_0=\theta_3(4u)\), \(S_1=\theta_2(4u)\), \(\tau_e=\log((e^{\mu_e}Z_e-1)/\delta)\), the isotropic cheapest vacuum is zero flux (\(\tau_0=9.837231\)). Under the volume-one pancake \(r=(t,t,t^{-2})\), sector \((0,0,1)\) becomes cheaper at
   \[
   t_{\rm pan}=1.109524818024\ldots
   \]
   (zero flux cheaper for \(1\le t<t_{\rm pan}\)); under the volume-one needle \(r=(t,t^{-1/2},t^{-1/2})\), sector \((0,1,0)\) becomes cheaper at
   \[
   t_{\rm need}=1.562649290733\ldots .
   \]
   These reproduce report's \(t=1.5\) and \(t=4\) points and sharpen them to exact crossing brackets. Asymptotically \(\tau_{(001)}-\tau_0\to-\infty\) (pancake) and \(\to0^-\) (needle); no re-entry is observed. These are reduced-rotor statements (`NUMERICAL`), **not** actual 4D Wilson thresholds.

6. **Synthesis end-to-end (`PROVED` algebra + `OPEN` dynamics).** Combining the exact finite-\(N\) flux split, shape isospectrality, the LP/dictionary tables, and the moment/FVC inequalities gives the shortest rigorous algebraic reduction of principal-box \((B^\circ)\) and Smith \(E\) to finite dynamical inputs; the classification shows exactly which twist measurements suffice on each Smith shape (3 twists/1 orbit cubic; \(\ge3\) twists spanning on prism). No dynamical input beyond the known open walls is supplied; actual 4D SU(2) \((B^\circ)\), \((P_{\rm sec})\), \(E\) remain **OPEN**.

---

## 1. Finite-\(N\) setup and exact Walsh dictionary

Let \(R_{N,s}\) be the normalized finite-\(N\) SU(2) Wilson transfer operator on a rectangular periodic spatial torus of side lengths \((L_1,L_2,L_3)\) at fixed physical box and time extent \(s\), with centre \(K=\mathbb Z_2^3\), characters \(\chi_e(k)=(-1)^{e\cdot k}\), twist unitaries \(C_k\), flux projectors \(\Pi_e=8^{-1}\sum_k\chi_e(k)C_k\). Define as in report:
\[
Z_{e,N}=\operatorname{Tr}(\Pi_e R_{N,s}^{T_N})\ge0,\quad Z_N=\sum_e Z_{e,N},\quad
p_e=\frac{Z_{e,N}}{Z_N},\quad z_N=Z_{0,N}-1,\quad
r_k=\sum_e\chi_e(k)p_e,\quad d_k:=1-r_k\ge0.
\]

**Theorem 1.1 (exact Walsh dictionary; `PROVED` finite \(N\), no assumption on shape or \(\beta\)).**
\[
p_e=\frac18\sum_{k\in K}\chi_e(k)r_k,\qquad
d_k=2\sum_{e:\,k\cdot e=1}p_e,
\]
\[
p_{\rm flux}:=1-p_0=\sum_{e\ne0}p_e=\frac18\sum_{k\ne0}d_k,
\qquad
p_e=\frac18\Bigl(\sum_{k:e\cdot k=1}d_k-\sum_{k\ne0:\,e\cdot k=0}d_k\Bigr)\quad(e\ne0).
\]
The set of feasible twist deficit vectors \(d=(d_k)_{k\ne0}\in\mathbb R^7\) is exactly the convex polytope
\[
\mathcal P=\Bigl\{d:\ F_e(d):=\sum_{k:e\cdot k=1}d_k-\sum_{k\ne0:\,e\cdot k=0}d_k\ge0\quad\forall e\ne0,
\quad \sum_{k\ne0}d_k\le8\Bigr\};
\]
actual-Wilson Perron positivity (\(r_k>0\)) adds \(0\le d_k<1\). If \(X_N(s)=\log Z_N=\log(1+z_N)+\log(1+q_N)\) with \(q_N=\varphi_N/(1+z_N)\) and \((B^\circ)\) is \(X_N(s)\le c:=1/8192\), \(\delta:=e^c-1=1.220777633836878\times10^{-4}\), then
\[
(B^\circ)\iff z_N+\varphi_N\le\delta
\iff p_{\rm flux}\le\frac{\delta-z_N}{1+\delta}\iff q_N\le\frac{\delta-z_N}{1+z_N}.
\]
In particular, given neutral trace bound \(z_N\le A\le\delta\), the sharp sufficient criterion in the data class is \(p_{\rm flux}\le(\delta-A)/(1+\delta)\).

*Proof.* Fourier inversion on the finite abelian group \(K\) gives \(r_k=\sum_e\chi_e(k)p_e\) and \(p_e=8^{-1}\sum_k\chi_e(k)r_k\). Since \(r_0=1\),
\[
p_e=\frac18\Bigl(1+\sum_{k\ne0}\chi_e(k)(1-d_k)\Bigr).
\]
For \(e\ne0\), \(\sum_{k\ne0}\chi_e(k)=-1\), so \(p_e=-\frac18\sum_{k\ne0}\chi_e(k)d_k=\frac18(\sum_{\chi=-1}d_k-\sum_{\chi=+1}d_k)\). Summing \(d_k=2\sum_{e:k\cdot e=1}p_e\) over \(k\ne0\): each fixed \(e\ne0\) is counted by exactly four nonzero \(k\), and \(e=0\) by none, hence \(\sum_{k\ne0}d_k=2\cdot4\sum_{e\ne0}p_e=8p_{\rm flux}\). Conversely, given \(d\) satisfying \(F_e(d)\ge0\) and \(\sum d\le8\), define \(p_e\) by the displayed formulas; then \(p_e\ge0\) for \(e\ne0\), \(p_0:=1-\sum_{k\ne0}d_k/8=(1+\sum_{k\ne0}r_k)/8\ge0\), \(\sum_ep_e=1\), and the Walsh transform reproduces \(r_k=1-d_k\); hence \(d\in\mathcal P\) is realized. Finally \(Z_N=1+z_N+\varphi_N=1+\theta_N\), \(X_N=\log Z_N\), so \(X_N\le c\iff z_N+\varphi_N\le\delta\). Since \(p_{\rm flux}=\varphi_N/Z_N\) and \(Z_N=1+z_N+\varphi_N\),
\[
p_{\rm flux}\le\frac{\delta-z_N}{1+\delta}
\iff \frac{\varphi_N}{1+z_N+\varphi_N}\le\frac{\delta-z_N}{1+\delta}
\iff (1+\delta)\varphi_N\le(\delta-z_N)(1+z_N+\varphi_N)
\]
\[
\iff (1+z_N)\varphi_N\le(\delta-z_N)(1+z_N)\iff\varphi_N\le\delta-z_N.
\]
The \(q_N\) form follows from \(q_N=p_{\rm flux}/(1-p_{\rm flux})\). \(\square\)

---

## 2. Shape symmetry: cubic and prism dictionaries

**Lemma 2.1 (shape isospectrality; `PROVED` finite \(N\)).** Let \(\Gamma(L)=\{\pi\in S_3: L_{\pi(i)}=L_i\ \forall i\}\). Lattice automorphisms permuting coordinates by \(\pi\in\Gamma(L)\) commute with \(R_{N,s}\) and conjugate \(C_k,\Pi_e\) by \(\pi\). Hence \(Z_{e,N}=Z_{\pi(e),N}\) and \(r_{k,N}=r_{\pi(k),N}\). For the four Smith transverse tori \(T_i(\ell_0)\) with \(i\) sides \(2\ell_0\) and \(3-i\) sides \(\ell_0\):
\[
T_0=(1,1,1)\ell_0:\ S_3,\qquad T_1=(2,1,1)\ell_0:\ \mathbb Z_2,\qquad
T_2=(2,2,1)\ell_0:\ \mathbb Z_2,\qquad T_3=(2,2,2)\ell_0:\ S_3
\]
(up to coordinate permutation). Thus \(T_0,T_3\) use the cubic dictionary; \(T_1,T_2\) use the prism dictionary below.

### 2.1 Cubic dictionary (`PROVED`; S3 orbits \(w=1,2,3\))

Label nonzero flux sectors by Hamming weight \(w(e)\in\{1,2,3\}\); let \(P_1,P_2,P_3\) be the total flux probabilities in the three orbits (sizes \(3,3,1\)) and \(d_1,d_2,d_3\) the twist deficits in the corresponding twist orbits (sizes \(3,3,1\)). Then
\[
d_1=\frac23P_1+\frac43P_2+2P_3,\qquad d_2=\frac43P_1+\frac43P_2,\qquad d_3=2P_1+2P_3,
\]
\[
P_1=\frac{3(d_2+d_3-d_1)}8,\qquad P_2=\frac{3(d_1+d_2-d_3)}8,\qquad
P_3=\frac{3d_1-3d_2+d_3}{8}.
\]
This reproduces report's cubic simplex exactly (`checks.log` lines 30-42). In particular \(P_i\ge0\) gives the cubic twist polytope \(d_1\le d_2+d_3\), \(d_3\le d_1+d_2\), \(3d_2\le3d_1+d_3\), and \(p_{\rm flux}=P_1+P_2+P_3=\frac{3d_1+3d_2+d_3}{8}\le\frac32d_1\).

### 2.2 Prism dictionary (`PROVED`; new)

Let axes \(1,2\) have equal length (the \(\mathbb Z_2\) swap) and axis 3 be distinct. The five nonzero flux/twist orbit labels are
\[
A=\{100,010\}\ (|A|=2),\quad B=\{001\}\ (1),\quad C=\{110\}\ (1),\quad
D=\{101,011\}\ (2),\quad E=\{111\}\ (1).
\]
Let \(P_A,\dots,P_E\) be the orbit flux probabilities and \(d_A,\dots,d_E\) the (common) twist deficits per representative twist orbit. Then
\[
\begin{aligned}
d_A&=P_A+2P_C+P_D+2P_E, & d_B&=2P_B+2P_D+2P_E,\\
d_C&=2P_A+2P_D, & d_D&=P_A+2P_B+2P_C+P_D,\\
d_E&=2P_A+2P_B+2P_E,
\end{aligned}
\]
with exact inverse
\[
\begin{aligned}
P_A&=\frac{-d_B+d_C+d_E}{4},\\
P_B&=\frac{-2d_A+d_B-d_C+2d_D+d_E}{8},\\
P_C&=\frac{2d_A-d_B-d_C+2d_D-d_E}{8},\\
P_D&=\frac{d_B+d_C-d_E}{4},\\
P_E&=\frac{2d_A+d_B-d_C-2d_D+d_E}{8}.
\end{aligned}
\]
The feasible prism twist polytope is therefore
\[
P_A,P_B,P_C,P_D,P_E\ge0,\qquad P_A+P_B+P_C+P_D+P_E\le1,
\]
or, in \(d\) variables, the five inequalities \(P_O(d)\ge0\) above plus \(2d_A+2d_B+d_C+2d_D+d_E\le8\) (equivalently \(8p_{\rm flux}=\sum_kd_k\le8\)); actual Wilson adds \(0\le d_O<1\) from \(r_k>0\). The exact identity \(p_{\rm flux}=P_A+\cdots+P_E=(2d_A+2d_B+d_C+2d_D+d_E)/8\) holds.

*Proof.* Fourier counts: for a fixed representative \(k\) of each twist orbit, \(d_k=2\sum_{e:k\cdot e=1}p_e\). Counting how many sectors of each flux orbit are hit by \(k\) gives the \(5\times5\) matrix displayed; exact Gauss-Jordan inversion over \(\mathbb Q\) gives the inverse (`checks.py` verifies the inverse on the simplex and against random data; `checks.log` lines 44-61). The polytope is the nonnegative orthant image of the probability simplex under this invertible map, with \(P_O\ge0\) as cone facets and \(\sum P_O\le1\) from \(p_0\ge0\). \(\square\)

**Consequence (`PROVED`, unconditional actual Wilson).** The prism has **no single twist orbit spanning**: \(A^\perp=\{001\}\ne0\), \(B^\perp\) is 2-dimensional, \(D^\perp=\{111\}\ne0\), etc. The minimal spanning unions of twist orbits are exactly
\[
A+B,\quad A+E,\quad B+D,\quad D+E
\]
(all of size 3 twists, all spanning triples, each with \(K=3/2\)); the pair \(A+D\) spans with four twists at \(K=1\). For example, summing \(d_{100}+d_{010}+d_{001}=2d_A+d_B\) gives the sharp unconditional inequality
\[
p_{\rm flux}\le d_A+\frac12d_B
\]
(and similarly \(p_{\rm flux}\le d_A+\frac12d_E\), \(p_{\rm flux}\le \frac12d_B+d_D\), \(p_{\rm flux}\le d_D+\frac12d_E\)); these are sharp at \(P_A,P_B\) etc. (pure \(A+B\) flux gives equality). This replaces the cubic single-axial bound \((3/2)d_1\) on the prism shapes \(T_1,T_2\).

---

## 3. Complete sharp LP classification of twist subsets

**Theorem 3.1 (`PROVED`).** Let \(S\subseteq\mathbb F_2^3\setminus\{0\}\) be nonempty and
\[
K_S:=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0,\ 2\sum_{e:k\cdot e=1}p_e\le1\ \forall k\in S\Bigr\}.
\]
1. If \(\operatorname{rank}_{\mathbb F_2}S<3\), then there exists \(0\ne e\in S^\perp\); putting probability on \(e\) gives \(d_k=0\) for all \(k\in S\) and arbitrary flux \(p_e\) up to \(1\). Thus \(S\) is **blind**: no bound \(p_{\rm flux}\le K\max_{k\in S}d_k\) exists that is nontrivial as \(\max d_k\to0\).
2. If \(\operatorname{rank}S=3\), the LP is bounded and attained. Its dual is
   \[
   K_S=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\ 2\sum_{k:e\cdot k=1}y_k\ge1\ \ \forall e\ne0\Bigr\}.
   \]
3. Under GL\((3,\mathbb F_2)\) acting on twist labels (which preserves the incidence and hence \(K_S\)), the 127 nonempty subsets split into 9 orbits, with values:

| \(|S|\) | rank | number of subsets | representative (encoding below) | \(K_S\) |
|---:|---:|---:|---|---:|
| 1 | 1 | 7 | \(\{1\}\) | blind |
| 2 | 2 | 21 | \(\{1,2\}\) | blind |
| 3 | 2 | 7 | \(\{1,2,3\}\) (a line) | blind |
| 3 | 3 | 28 | \(\{1,2,4\}\) (a basis) | \(3/2\) |
| 4 | 3 | 28 | \(\{1,2,3,4\}\) (non-hyperplane) | \(5/4\) |
| 4 | 3 | 7 | \(\{1,2,4,7\}=\{k:k\cdot6=1\}\) (affine hyperplane \(H_6\)) | \(1\) |
| 5 | 3 | 21 | \(\{1,2,3,4,5\}\) | \(1\) |
| 6 | 3 | 7 | \(\{1,2,3,4,5,6\}\) | \(1\) |
| 7 | 3 | 1 | all seven | \(7/8\) |

Here integer labels encode \(1=(1,0,0)\), \(2=(0,1,0)\), \(3=(1,1,0)\), \(4=(0,0,1)\), \(5=(1,0,1)\), \(6=(0,1,1)\), \(7=(1,1,1)\); \(H_e=\{k\ne0:k\cdot e=1\}\).

**Corollary 3.2 (uniform threshold; `PROVED`).** Suppose \(z_N(s)\le A\le\delta\) and \(d_k\le\epsilon\) for all \(k\in S\), where \(S\) spans. Then \((B^\circ)\) holds whenever
\[
K_S\,\epsilon\le\frac{\delta-A}{1+\delta}
\quad\Longleftrightarrow\quad
r_k\ge r_{\rm req}(K_S;A):=1-\frac{\delta-A}{K_S(1+\delta)}\quad\forall k\in S.
\]
Equivalently in twist form \(F_k:=-\log r_k\le\log[K_S(1+\delta)/(K_S(1+\delta)-(\delta-A))]\). The constant is sharp in the positive-sector class for \(A=0\): scale a primal optimizer \(x^*\) of the LP to \(p_e=\epsilon x_e^*\), \(p_0=1-K_S\epsilon\), and realize it with neutral trace \(z=0\) and \(Z_N=(1-p_0)^{-1}\); then \(X=\log Z_N\), and \(X\le c\) fails exactly when \(K_S\epsilon>\delta/(1+\delta)\).

*Proof.* For \(p_{\rm flux}\le K_S\epsilon\), scale variables \(q_e=p_e/\epsilon\) in the LP; Theorem 1.1 gives the threshold. Dual formula is standard strong duality; boundedness for rank 3 follows because every nonzero \(e\) is hit by some \(k\in S\), so \(p_e\le1/2\). Classification: exact rational simplex (Bland's rule) in `checks.py` computes primal and dual optima and verifies primal feasibility, dual feasibility, equality of objectives, and invariance on all 127 subsets in the 9 orbits (`checks.log` lines 11-28). Primal witnesses are also printed in the cubic and prism tables (lines 63-94). \(\square\)

**Numerical threshold table (`NUMERICAL` decimals of exact formula), \(A=0,\delta/4,\delta/2,3\delta/4\):**

| \(K_S\) | \(r_{\rm req}(0)\) | \(r_{\rm req}(\delta/4)\) | \(r_{\rm req}(\delta/2)\) | \(r_{\rm req}(3\delta/4)\) |
|---:|---:|---:|---:|---:|
| \(3/2\) | 0.999918624759 | 0.999938968569 | 0.999959312379 | 0.999979656190 |
| \(5/4\) | 0.999902349710 | 0.999926762283 | 0.999951174855 | 0.999975587428 |
| \(1\) | 0.999877937138 | 0.999908452853 | 0.999938968569 | 0.999969484284 |
| \(7/8\) | 0.999860499586 | 0.999895374690 | 0.999930249793 | 0.999965124897 |

The \(K=7/8\) row is the shape-independent all-seven-twist threshold \(r_7(A)=(7-\delta+8A)/(7(1+\delta))\) of earlier working reports; the \(K=3/2\) row equals \(r_3(A)=(3+\delta+2A)/(3(1+\delta))\).

### 3.1 Shape-invariant orbit LP tables (`PROVED`)

For a shape with symmetry \(\Gamma\), measurable twist subsets are unions of twist orbits; the LP of Theorem 3.1 restricted to orbit probabilities gives the shape-resolved constants. Exact results (`checks.log` lines 63-94):

- **Cubic (7 nonempty orbit subsets):** blind: \(\{w_2\},\{w_3\}\); \(K=3/2\): \(\{w_1\}\); \(K=5/4\): \(\{w_2,w_3\}\); \(K=1\): \(\{w_1,w_3\}\), \(\{w_1,w_2\}\); \(K=7/8\): all. This matches report's `K_S` table (`3/2,1,1,5/4,7/8`).
- **Prism (31 subsets, 20 spanning):** \(K=3/2\): \(A+B,A+E,B+D,D+E\) (4 minimal spanning pairs); \(K=5/4\): \(C+D+E,B+C+D,A+C+E,A+B+C\) (4); \(K=1\): 11 spanning subsets \(B+D+E,B+C+D+E,A+D,A+D+E,A+C+D,A+C+D+E,A+B+E,A+B+D,A+B+D+E,A+B+C+E,A+B+C+D\); \(K=7/8\): all five orbits (1). All other orbit subsets are blind. In particular, **a single orbit suffices on cubic \(T_0,T_3\), but at least two orbit classes are required on prism \(T_1,T_2\)**; the cheapest uniform threshold uses \(K=3/2\) (three spanning twists), while all-seven \((K=7/8)\) uses the exact average identity.

**Consumer bridge to C02/C03.** For Smith's four tori \((w_i)=(8,4,2,1)\) use: cubic dictionary on \(i=0,3\); prism dictionary on \(i=1,2\); exact all-seven identity on any torus. The sharp per-torus sufficient input is either (i) all seven twist ratios with nonuniform budget \(\sum_{k\ne0}d_k\le8(\delta_i-z_i)/(1+\delta_i)\) (exact, no LP loss), or (ii) a spanning subset \(S\) with \(K_S\max_{k\in S}d_k\le(\delta_i-z_i)/(1+\delta_i)\) using the table above. Prism \(T_1,T_2\) cannot be controlled by one axial twist class alone; need a spanning pair from \(\{A+B,A+E,B+D,D+E\}\) (or another spanning orbit union), whereas \(T_0,T_3\) need only the axial class \(\{w_1\}\).

---

## 4. Sector and gap budgets across shapes

**Corollary 4.1 (`PROVED` under \((B^\circ)\) and shape isospectrality).** Assume \(X_N(s)\le c\) (so \(z+\varphi\le\delta\)) and let \(O\) be a flux orbit under \(\Gamma(L)\) of size \(r_O\) with common single-sector trace \(Z_O\) and bottom energy \(E_{O,0}\) of multiplicity \(m_O\ge1\) in each sector. Then
\[
r_O Z_O\le\varphi\le\delta-z\le\delta,\qquad
Z_O\ge m_O e^{-sE_{O,0}},
\]
hence
\[
Z_O\le\frac{\delta-z}{r_O},\qquad
sE_{O,0}\ge\log\frac{r_O m_O}{\delta-z}\ge L+\log(r_O m_O),\qquad L=\log(1/\delta)=9.010852311503.
\]
At \(z=0,m_O=1\) the bound is attained in the positive-sector class by one state per sector at energy \(L+\log r_O\) (neutral trace \(z=0\), total flux trace \(\delta\), vacuum \(1\)), so it is sharp. The orbit-size table is:

| shape class | orbit | size \(r_O\) | \(sE_{O,0}\ge L+\log r_O\) (at \(m_O=1\)) |
|---|---|---:|---:|
| cubic \(T_0,T_3\) | weight 1, weight 2 | 3 | \(L+\log3=10.10946460\) |
| cubic \(T_0,T_3\) | weight 3 | 1 | \(L=9.01085231\) |
| prism \(T_1,T_2\) | \(A,D\) | 2 | \(L+\log2=9.70399949\) |
| prism \(T_1,T_2\) | \(B,C,E\) | 1 | \(L=9.01085231\) |

Under a twist-subset bound instead of \((B^\circ)\), the LP of §3 gives per-orbit probability bounds; e.g. on prism with \(d_A,d_B\le\epsilon\) and \(z\le A\), \(p_{\rm flux}\le\frac32\epsilon\), and the exact simplex representation \(P_O(d)\) lets C02/C03 convert any measured twist tuple into per-orbit flux and gap budgets. All these are exact finite-\(N\) consequences of actual Wilson; no dynamical lower bound on \(r_O\) or \(E_{O,0}\) is proved.

---

## 5. Anisotropy/flux-vacuum switching in the tractable free-rotor model

This section is `PROVED` for the exact reduced free-holonomy rotor formulas and `NUMERICAL` for decimal roots; it is **not** an actual-Wilson statement.

Take the reduced holonomy rotor on the centre torus at inverse coupling \(\beta_{\rm eff}\), \(x=1/(4\beta_{\rm eff})\), spatial shape \(r=(r_1,r_2,r_3)\). The exact free traces and lowest energy in centre sector \(e\in\{0,1\}^3\) (report, report) are
\[
Z_e(x;r)=\frac12\Bigl(\prod_{i=1}^3 S_{e_i}(xr_i^2)+\delta_{e,0}\Bigr),\qquad
\mu_e=x\sum_{i:e_i=1}r_i^2,
\]
\[
S_0(u)=\theta_3(4u)=\sum_{n\in\mathbb Z}e^{-4un^2},\qquad
S_1(u)=\theta_2(4u)=\sum_{n\in\mathbb Z}e^{-u(2n+1)^2},
\]
\[
Z_{\rm all}=\sum_eZ_e=\frac12\bigl(\theta_3(xr_1^2)\theta_3(xr_2^2)\theta_3(xr_3^2)+1\bigr).
\]
(Here \(\theta_3(u)=\sum_ne^{-un^2}\), so \(S_0+S_1=\theta_3\).) Relative to the lowest level \(\mu_e\) in sector \(e\), the sector threshold at coupling \(x\) is
\[
\tau_e(x;r)=\log\frac{e^{\mu_e}Z_e(x;r)-1}{\delta}.
\]
At isotropic \(r=(1,1,1)\), \(x=1/4\) (\(\beta_{\rm eff}=1\)), this reproduces report: \(\tau_0=9.837230643\), \(\tau_{w=1}=9.956821106\), \(\tau_{w=2}=10.288958693\), \(\tau_{w=3}=10.598503867\); zero flux is the cheapest vacuum sector.

**Switching under volume-one anisotropy (`NUMERICAL` roots, exact formulas).**
- **Pancake** \(r_+(t)=(t,t,t^{-2})\), \(t>1\), short axis 3. Define \(\Delta_{\rm pan}(t)=\tau_{(0,0,1)}(1/4;r_+(t))-\tau_0(1/4;r_+(t))\). At \(t=1\), \(\Delta=+0.119590>0\); at \(t=1.2\), \(-0.063729\); at \(t=1.5\), \(-0.156850\) (reproducing report's \(\tau_0=9.896468\), \(\tau_{001}=9.739618\)). Bisection gives the unique crossing in \([1.05,1.5]\):
  \[
  t_{\rm pan}=1.109524818024\ldots,\qquad \Delta_{\rm pan}(t_{\rm pan})=0.
  \]
  For \(t>t_{\rm pan}\) the nonzero-flux sector \((0,0,1)\) is the cheaper vacuum. Asymptotically, with \(u=xt^{-4}\to0\), \(Z_0\sim\pi t^4/2\) and \(Z_{(001)}\sim\sqrt{\pi}t^2/2\), so \(\tau_0=L+\log(\pi t^4/(2\delta))+o(1)\), \(\tau_{(001)}=L+\log(\sqrt{\pi}t^2/(2\delta))+o(1)\), and \(\Delta_{\rm pan}(t)=-2\log t+O(1)\to-\infty\).
- **Needle** \(r_-(t)=(t,t^{-1/2},t^{-1/2})\), \(t>1\), short axes 2,3. Define \(\Delta_{\rm need}(t)=\tau_{(0,1,0)}(1/4;r_-(t))-\tau_0(1/4;r_-(t))\). At \(t=1\), \(+0.119590\); at \(t=1.5\), \(+0.007408\); at \(t=2\), \(-0.024374\); at \(t=4\), \(-0.016523\) (reproducing report's \(\tau_0=10.765807\), \(\tau_{010}=10.749284\)). Bisection gives the unique crossing in \((1.05,4)\):
  \[
  t_{\rm need}=1.562649290733\ldots,\qquad \Delta_{\rm need}(t_{\rm need})=0.
  \]
  For \(t>t_{\rm need}\) the nonzero-flux sector \((0,1,0)\) is cheaper. Asymptotically, with \(u=x/t\to0\), \(S_0(u)\sim S_1(u)\sim\sqrt{\pi}/(2\sqrt u)\), \(Z_0\sim S_0^2/2\), \(Z_e\sim S_0^2/2\), and
  \[
  \Delta_{\rm need}(t)=u-\frac{1}{S_0(u)^2}+o(u)
  =u\Bigl(1-\frac4\pi\Bigr)+o(u)\longrightarrow0^-
  \]
  so there is no re-entrant crossing to leading order; numerical scan confirms \(\Delta_{\rm need}<0\) through \(t=100\).

At the crossing both sector thresholds tie; the zero-flux vacuum is guaranteed cheapest in an open neighborhood of isotropy, and switches to a nonzero-flux sector beyond finite critical anisotropy. This is a sharp tractable-model realization of "flux-vacuum switching" required by the campaign; it does not prove a corresponding transition for actual Wilson \(V_{\rm eff}\).

---

## 6. Shortest rigorous synthesis chain and what is still open

**Finite-\(N\) algebraic chain (`PROVED`, all shapes, all \(\beta\)) - end-to-end for the flux/twist data layer.**
1. Exact Walsh dictionary (Thm. 1.1): \(p_{\rm flux}=\frac18\sum_kd_k\), \(p_e=\frac18(\sum_{e\cdot k=1}d_k-\sum_{e\cdot k=0}d_k)\), feasible polytope \(\mathcal P\), exact criterion \((B^\circ)\iff z+\varphi\le\delta\iff p_{\rm flux}\le(\delta-z)/(1+\delta)\).
2. Shape isospectrality (Lemma 2.1) + cubic/prism dictionaries (Thm. 2.1): reduce the 7 twist variables to 3 (cubic \(T_0,T_3\)) or 5 (prism \(T_1,T_2\)); exact rational inverse and facet lists.
3. Sharp subset LP (Thm. 3.1): for any measured \(S\), \(p_{\rm flux}\le K_S\max_{S}d_k\); 9 GL orbits complete values; shape-invariant orbit tables give \(K_S\) for every measurable S.
4. Neutral-trace sector budgets (Cor. 4.1): under \((B^\circ)\), for each orbit \(O\), \(Z_O\le(\delta-z)/|O|\) and \(sE_{O,0}\ge L+\log(|O|m_O)\), sharp in the positive-sector class.
5. Synthesis with moment/FVC layer (quoted, unchallenged): Theorem 3.1 of report combines \(z(t_*)\le\Theta\) and flux/twist bounds into \((B^\circ)\); Smith's four-torus FVC \(D_N=\sum_iw_ib_i\le2/137\) uses the per-torus \(b_i=2\log Z_i(\ell_0)-\log Z_i(2\ell_0)\); the per-torus thresholds above plug directly into the twist/moment options of report, report, report. No equivalence between one-box \((B^\circ)\) and Smith \(E\) is claimed.

**What is genuinely open (`OPEN`, unchanged).** For actual 4D SU(2) Wilson along the principal tuning \(\beta_N\to\infty\), the algebraic identities are unconditional but no uniform-in-\(N\) dynamical input is supplied: neither the neutral trace bound \(z_N(s)\le A\), nor a twist-ratio lower bound \(d_k\le\epsilon\) on any spanning subset, nor the flux/neutral gaps \(m_0,\Delta_f\) and thermal traces at a fixed principal box are proved. Sector-resolved convergence (P\(_{\rm sec}\)), the four-torus FVC criterion, Smith \(E\), and the continuum mass gap remain **OPEN**. The positive-sector class sharpness examples (pure orbit / LP vertices) are `COUNTEREXAMPLE` only against implications from the listed twist/neutral data alone; they are not actual Wilson counterexamples.

---

## 7. Red-team audit and inherited constants

- **Checked exact constants:** \(\delta=1.220777633836878\times10^{-4}\), \(L=\log(1/\delta)=9.010852311503\), \(r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\), \(r_7=0.999860499586\), \(r_3=0.999918624759\); all match earlier working reports/report to displayed precision (`checks.py`; PASS=23, FAIL=0).
- **Checked inherited tables:** cubic dictionary/inverse equals report exactly; cubic orbit LP values \(\{3/2,1,1,5/4,7/8\}\) and blind singletons equal report's table; prism dictionary verified on 50 random simplex vectors and by exact matrix inverse; LP primal/dual certificates verified for every GL orbit and every cubic/prism invariant subset.
- **Checked report numbers:** isotropic \(\tau_w=(9.8372306,9.9568211,10.2889587,10.5985039)\) and anisotropy examples \((\text{pancake }t=1.5: \tau_{001}=9.739618<\tau_0=9.896468)\) and \((\text{needle }t=4: \tau_{010}=10.749284<\tau_0=10.765807)\) reproduce to \(<10^{-6}\). The new roots \(t_{\rm pan},t_{\rm need}\) extend those examples and satisfy residuals \(<10^{-9}\).
- **Corrections/limits found:** (i) report's statement "single weight-2 or weight-3 twist is blind" is correct under cubic symmetry, and the full LP clarifies all 127 subsets; no discrepancy. (ii) The earlier draft line in report that the needle crossing asymptotically favors a nonzero sector indefinitely is refined: \(\Delta_{\rm need}\to0^-\) with leading \(u(1-4/\pi)<0\), so the nonzero sector stays cheaper for all tested \(t>t_{\rm need}\) but the margin vanishes asymptotically; no re-entry. (iii) In the free-rotor trace, \(\theta_2(4u)\) here denotes the odd-lattice sum \(\sum_ne^{-u(2n+1)^2}\) (i.e. \(S_1\)), not the \(\pi\)-convention theta; this matches report's \(S_1\) and avoids a factor-2 convention error. (iv) No actual-Wilson dynamical claim is made from model-class sharpness examples.

---

## 8. Files, reproducibility, and final labels

- `the working archive` (pure Python 3 stdlib, deterministic, no file reads): constants/Walsh/GL classification/cubic+prism dictionaries/orbit LP/threshold table/theta switching roots. Output: `checks.log`, **PASS=23 FAIL=0**, exit 0.
- `the working archive`, `prism_dictionary.py`: earlier exact exploratory scripts; `theta_check.py`, `theta_large.py` and logs: switching root and asymptotic checks.
- `the working archive`: this report.

**Final label table.** `PROVED` (exact finite-\(N\) actually-Wilson identities/inequalities): Theorem 1.1; Lemma 2.1; cubic and prism dictionaries/facets; Theorem 3.1 (LP classification and dual certificates) and Corollary 3.2 (sharp thresholds in positive-sector class); Corollary 4.1 (orbit gap/sector budgets under \((B^\circ)\)); cubic/prism orbit LP tables. `PROVED-CONDITIONAL`: continuum versions under sector-resolved (P\(_{\rm sec}\)); FVC/Smith translation using quoted earlier working reports inputs. `NUMERICAL`: switching roots \(t_{\rm pan},t_{\rm need}\), asymptotics/check values, decimal threshold table. `COUNTEREXAMPLE` (model class only): LP sharpness witnesses showing no proof from twist ratios/budgets alone beyond the LP; positive-sector pure-orbit spectra; not actual Wilson. `OPEN`: actual 4D SU(2) Wilson dynamical inputs at \(\beta_{\rm eff}=O(1)\) - uniform \(z_N\), twist bounds, gaps, thermal traces, (P\(_{\rm sec}\)), \((B^\circ)\), \(E\), continuum mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
