# ZERO_FLUX_TRACE - Exact all-twist trace identities, the sharp zero-flux gap + thermal-trace certificate, and solvable gauge/Ising tests

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact all-twist identities (`PROVED`).** On each of Smith's four transverse tori \(T_i\) (\(i=0,1,2,3\), with \(i\) sides \(2S\) and \(3-i\) sides \(S\)) the centre twists \(C_{i,k}\), \(k\in\mathbb Z_2^3\), give the Walsh-Hadamard Fourier pair between twisted traces \(T_{i,k}(n)=\Tr(C_{i,k}T_i^nP_{0,i})\) and zero/electric-flux sector traces \(Z_{i,e}(n)=\Tr(\Pi_{i,e}T_i^nP_{0,i})=\Tr(A_{i,e})\). The exact second-moment identity is
   \[
   \frac18\sum_{k\in\mathbb Z_2^3} T_{i,k}(n)^2-\Tr A_i(2n)
   =\sum_{e\in\mathbb Z_2^3}\Bigl[Z_{i,e}(n)^2-\Tr(A_{i,e}^2)\Bigr]\ \ge 0 .
   \tag{0.1}
   \]
   Twist data see only the sector **means** \(Z_{i,e}(n)\); the nonnegative within-sector variances are invisible. Consequently \(b_i(n)\ge-\log\bigl(8^{-1}\sum_k r_{i,n}(k)^2\bigr)\), with equality iff every flux sector is rank one. This is the exact refinement behind Smith's Prop. 4.36 and Cor. 4.38 (`PROVED`; verifies 2000 random block operators to \(10^{-14}\)).

2. **Sharp all-twist weight/gap constants (`PROVED`).** Put \(f(q)=2\log(1+q)-\log(1+q^2)\), \(\delta_i=2/(137w_i)\), \(w_i=2^{3-i}\), and \(q_i=f^{-1}(\delta_i)\). Under \(E\) (`D_N\le2/137`), on the all-\(S\) torus \(i=0\):
   \[
   q_*=q_0=0.0009132425171\ldots,\quad
   p_{i,0}\ge\frac1{1+q_i},\quad
   1-p_{i,0}\le\frac{q_i}{1+q_i},\quad
   r_{i,n}(k)\ge\frac{1-q_i}{1+q_i}.
   \]
   For \(i=0\): \(p_0\ge0.9990875907\), total flux weight \(\le0.0009124093\), \(r_n(k)\ge0.9981751815\), \(S\Delta_0\ge6.998509\), and (corrected, see Remark 1.3a) the universal lightest-flux bound \(S\Delta_{\rm flux}\ge6.998509\) (a factor 3 holds conditionally if the lightest flux orbit is one of the 3-element hypercubic orbits; the factor 7 quoted in `E_WILSON_LOOPS` Thm. 2.2 is not implied). Full table in §1.4. The flux-weight and \(Q\)-bounds are a factor two sharper than the crude \(D\ge8\log Q\) route of `E_ROUTES` §2.2 (they use sector purity, as in `E_WILSON_LOOPS` Lemma 2.1).

3. **Sharp zero-flux gap + thermal-trace certificate (`PROVED`, Theorem 2.3).** Fix \(t_*=ma<S\), \(k=S/t_*>1\). On each \(T_i\) suppose the zero-flux gap is \(\gamma_{0,i}\), the zero-flux shorter-time trace is \(\Theta_i:=\vartheta_{0,i}(m)\le\Theta_i^{\max}\), and the nonzero-flux weight at time \(S\) is bounded by \(B_i\) (from a flux gap \(\Delta_{f,i}\) and multiplicity \(M_{f,i}\): \(B_i=M_{f,i}e^{-S\Delta_{f,i}}\)). Define
   \[
   u_i:=e^{-t_*\gamma_{0,i}},\qquad M_i:=\Bigl\lfloor\frac{\Theta_i^{\max}}{u_i}\Bigr\rfloor,\qquad
   r_i:=\Theta_i^{\max}-M_i u_i,\qquad
   A_i^*:=M_i u_i^k+r_i^k .
   \tag{0.2}
   \]
   Then
   \[
   D_N\le\sum_{i=0}^3 w_i\Bigl[2\log(1+A_i^*)+2\log(1+B_i)\Bigr].
   \tag{0.3}
   \]
   Hence the explicit sufficient condition
   \[
   \boxed{\ \sum_{i=0}^3 2^{3-i}\Bigl[\log(1+A_i^*)+\log(1+B_i)\Bigr]\le\frac1{137}\ }
   \tag{0.4}
   \]
   for every cutoff \(N\ge K\) implies \(E\). This is the sharpest condition in the stated data class: \(A_i^*\) is the exact maximum of \(\vartheta_{0,i}(S/a)\) over all spectra with gap \(\gamma_{0,i}\) and shorter-time trace \(\le\Theta_i^{\max}\) (convex-extreme-point lemma), and every step saturates on an explicit extremal spectrum (§2.5). Smith's \(30\Theta e^{-(S-t_*)\gamma}\) bound is the convex, non-rounded corollary \(A_i^*\le\Theta_i^{\max}u_i^{k-1}=\Theta_i^{\max}e^{-(S-t_*)\gamma_{0,i}}\); our integer rounding \(M_i u_i^k+r_i^k\) is strictly sharper whenever \(\Theta_i^{\max}/u_i\notin\mathbb Z\) or \(\Theta_i^{\max}<u_i\).

4. **Low-lying multiplicity enters explicitly (`PROVED`, Cor. 2.5).** If at time \(t_*\) there are \(M_i\) zero-flux eigenvalues at the gap \(u_i\) and the remaining trace is \(\Theta_i'\), then
   \[
   \vartheta_{0,i}(n)\le M_i u_i^k+\min\{(\Theta_i')^k,\ \Theta_i'u_i^{k-1}\}.
   \]
   Thus: gap \(\gamma_{0,i}\) alone is insufficient; **both** low-lying multiplicity and the high-energy/thermal trace (or one total shortest-time trace \(\Theta_i^{\max}\)) are needed.

5. **Solvable gauge model (`PROVED` exact; `NUMERICAL` enumeration).** 2D \(\mathbb Z_2\) gauge on a spatial circle of length \(L\) (equivalently the solvable 1D Ising/transfer chain) has exact twisted traces \(\Tr(C T^M)=A^M(1-t^{LM})\), \(t=\tanh\beta\), \(A=2^{2L}\cosh^L\beta\); sector weights \(p_0=1/(1+e^{-x})\), \(p_1=e^{-x}/(1+e^{-x})\), \(x=LM\sigma\), \(\sigma=-\log t\). Its zero-flux sector is rank one (\(\vartheta_0(m)=0\), gap \(=\infty\)) for all couplings, yet \(b=2\log(1+e^{-x})-\log(1+e^{-2x})\) exceeds \(2/137\) whenever \(x<4.912619\). This is an explicit solvable gauge **counterexample** to “zero-flux gap + zero thermal trace \(\Rightarrow E\)” when flux is not suppressed (Counterexample A, §3.1).

6. **Solvable Ising model (`PROVED` identities; `NUMERICAL` exact diagonalization).** The 2D Ising row transfer matrix (all four spin structures \(Z_{s_x,s_t}\), \(s_x,s_t=\pm1\)) realizes the centre twist as spin-flip parity \(P=\prod\sigma^x\): \(\Tr(P T^M)=Z_{+,-}\). Exact enumeration at \(L=M=3\) matches transfer traces to \(<3\times10^{-15}\). For \(L=3,4\) the zero-parity block has a genuine gap and \(\vartheta_0(m)>0\); the sharp certificate holds with \(A_{\rm actual}\le A^*\) (table §3.2). A product of three Ising factors gives a solvable \(\mathbb Z_2^3\) model with all eight twists, verifying (0.1) and the neutral/flux split to machine precision.

7. **Counterexamples showing each hypothesis is needed (`COUNTEREXAMPLE`).**
   - **A (flux failure):** the 2D \(\mathbb Z_2\) gauge model at \(L=2,\beta=3,M=3\): zero-flux gap \(=\infty\), \(\vartheta_0(m)=0\), all twists correct, but \(x=0.029745\), \(r_M=0.014871\), \(b=0.6929\gg2/137\).
   - **B (neutral multiplicity at an E-allowed gap):** on four tori with gap \(\gamma=3\), \(S=5\) (\(S\gamma=15>6.9985\), so E's necessary gap bound holds) and all twists \(=1\) (no flux), take \(M=1600\) degenerate zero-flux states at the gap on each torus. Then \(D=15[2\log(1+Me^{-15})-\log(1+Me^{-30})]=0.0146797>2/137\). Exact threshold \(M^*=1591.1501\). The half-time trace is \(\Theta=1600e^{-7.5}=0.88494>0.88017\), so certificate (0.4) correctly fails.
   - **C (density just above the gap):** one state at the gap plus \(10^5\) states at energy \(3.2\) (\(S=5\)) gives \(D=0.3357\gg2/137\). Multiplicity at the gap alone (M=1) plus the gap does not control \(E\); the thermal trace at \(t_*<S\) (or total low-energy multiplicity) is essential.

8. **Sharpness and threshold numbers (`PROVED`/`NUMERICAL`).** For uniform \(\gamma=3,S=5,t_*=S/2\) and no flux, (0.4) is \(30\log(1+A^*)\le2/137\); its exact threshold is \(\Theta^{\max}=0.8801713\), giving a \(1.156\%\) margin for Smith's illustrative \(B=0.87\) (\(D\le0.014432<0.014599\)) and \(D=0.0145978\) at \(B=0.8801\). The bound is asymptotically tight as \(u^k\to0\) because the bracket lies in \([2\log(1+A^*)-\log(1+A^*(2k)),\,2\log(1+A^*)]\). No condition using only the scalars \((\gamma_{0,i},\Theta_i^{\max},B_i)\) can improve it in the extremal spectrum class.

9. **Strong-coupling SU(2) cannot supply the terms at weak coupling (`PROOF SKETCH WITH GAPS` for landing; `PROVED` obstruction).** At fixed small bare coupling (Wilson windows e.g. SU(2) \(\beta_W\le0.348\), SZZ \(\beta_W<1/12\)), strong-coupling/polymer/LSI theorems can supply a lattice-unit gap, clustering, area law in lattice units, and (with a large enough lattice box) an E-type defect; this is a strong-coupling landing zone. But Smith's trajectory has \(\beta_N(h)\ge e^{20}/2=2.4258\times10^8\), about \(7\times10^8\) times the SU(2) strong-coupling edge; strong-coupling expansions have finite radius and cannot be continued to weak coupling without the missing RG crossover. Moreover a spacing-uniform lattice-unit gap \(O(1)\) along \(a_N\to0\) would force a trivial continuum; the needed lattice gap for a physical box is \(O(a_N/S)\to0\).

10. **Reflection positivity / chessboard estimates cannot supply the gap or thermal trace (`PROVED` no-go for the method; weak-coupling SU(2) open).** RP gives finite-\(N\) positivity, \(T_i\ge0\), simple Perron vacuum, trace-class \(T_i^nP_0\) for \(n\ge2\), positivity of \(r_{i,n}(k)\), and hence all identities above; it gives **no** uniform-in-\(N\) lower bound on \(\gamma_{0,i}\) or upper bound on \(\Theta_i\). Massless free Gaussian fields and the 4D compact \(U(1)\) Coulomb phase are RP with no mass gap. Chessboard estimates are separation-independent for two insertions; obtaining exponential decay needs a Peierls/contour decomposition with uniformly suppressed periodized bad configurations, unavailable at weak coupling where long-range correlations are carried by typical small-curvature fluctuations, not rare large-field blocks (`H1_RP_CHESSBOARD`; Smith Lemma 5.39 is UV localization, not a gap tool). Any RP/chessboard-only proof would also prove a gap for the massless Gaussian counterexample.

11. **Bottom line for the lead.** The zero-flux gap + thermal trace route to E is now reduced to an explicit, sharp, all-twist inequality (0.4). It does **not** prove E: all three inputs (\(\gamma_{0,i}\), \(\Theta_i^{\max}\), \(B_i\)) must hold uniformly in \(N\) at a fixed physical box along the weak-coupling trajectory, and none is supplied by strong-coupling expansions, RP/chessboard, or Balaban's UV estimates. The exact identities and sharpness/counterexamples show precisely why: zero-flux gap and twists alone fail under neutral/flux multiplicities, and the thermal trace at a shorter time is an independent dynamical input.

---

## 1. Setting and exact all-twist trace identities

### 1.1 Notation and four transverse tori

Fix SU(2) (\(Z(G)=\mathbb Z_2\), \(D=2\)), admissible box side \(S=\ell_0\in2M_{\rm B}\mathbb N\), cutoff depth \(N\), spacing \(a=a_N\), \(n=S/a\ge3\), and coupling \(\beta=\beta_N(h)\). Let \(T_i\) be the normalized positive transfer operator on the spatial 3-torus \(T_i\) with sides \((2S,\dots,2S,S,\dots,S)\) having \(i\) doubled sides and \(3-i\) sides \(S\), \(i=0,1,2,3\); \(T_0=(S,S,S)\), \(T_3=(2S,2S,2S)\). Let \(P_{0,i}\) project onto gauge-invariant functions, \(T_i\Omega_i=\Omega_i\), and
\[
A_i:=T_i^nP_{0,i}\quad(\ge0,\ \text{trace class, } \Tr A_i\ge1).
\]
(In Smith's telescoping, the bracket \(i\) compares the 4-torus with \(i\) doubled sides and the one with \(i+1\) doubled sides, taking direction \(4-i\) as time; its spatial torus is \(T_i\), time period \(S\); see `QUOTE` Smith Prop. 4.36 proof in `SMITH_AUDIT`/`E_GAP_TRACE`.)

For each spatial direction \(j\in\{1,2,3\}\) and \(z=-1\in Z(G)\), let \(C_{i,j}\) be multiplication of spatial links \((x,j)\) with \(x_j=c\) by \(z\); \(C_{i,j}\) is a unitary involution commuting with \(T_i\) and \(P_{0,i}\) (`QUOTE` Smith §4.8 before Prop. 4.36). For \(k=(k_1,k_2,k_3)\in\mathbb Z_2^3\) put \(C_{i,k}=C_{i,1}^{k_1}C_{i,2}^{k_2}C_{i,3}^{k_3}\). Then
\[
C_{i,k}C_{i,k'}=C_{i,k+k'},\qquad C_{i,k}^2=1,\qquad C_{i,k}\ \text{commutes with }T_i,P_{0,i}.
\]
Let \(\chi_e(k)=(-1)^{e\cdot k}\) and
\[
\Pi_{i,e}:=\frac18\sum_{k\in\mathbb Z_2^3}\chi_e(k)\,C_{i,k},\qquad e\in\mathbb Z_2^3,
\]
orthogonal projections with \(\sum_e\Pi_{i,e}=1\), \(\Pi_{i,0}=:\Pi_c\) the zero-electric-centre-flux projection. Define the positive block operators
\[
A_{i,e}:=\Pi_{i,e}A_i=A_i\Pi_{i,e}\ge0,\qquad
Z_{i,e}(n):=\Tr A_{i,e}\ge0,\qquad
T_{i,k}(n):=\Tr(C_{i,k}A_i).
\]
Also write \(A_i(2n):=T_i^{2n}P_{0,i}\) and \(A_{i,e}(2n):=\Pi_{i,e}A_i(2n)\). The quantities of `E_ROUTES` are \(Z_{i,0}(n)=1+\vartheta_{0,i}(n)\), \(\sum_e Z_{i,e}(n)=\Tr A_i=1+\vartheta_i(n)\), and
\[
Q_i(n):=\frac{\Tr A_i}{Z_{i,0}(n)}=1+\frac{\vartheta_{{\rm flux},i}(n)}{1+\vartheta_{0,i}(n)}\ge1,\qquad
r_{i,n}(k):=\frac{T_{i,k}(n)}{\Tr A_i}.
\]

### 1.2 Proposition 1.1 (exact per-torus all-twist identities; `PROVED`)

For every \(i\in\{0,1,2,3\}\) and \(n=S/a\ge3\):

**(a) Fourier pair / inversion.**
\[
T_{i,k}(n)=\sum_{e\in\mathbb Z_2^3}\chi_e(k)\,Z_{i,e}(n),\qquad
Z_{i,e}(n)=\frac18\sum_{k\in\mathbb Z_2^3}\chi_e(k)\,T_{i,k}(n).
\tag{1.1}
\]
Thus the normalized sector weights
\[
p_{i,e}:=\frac{Z_{i,e}(n)}{\Tr A_i}=\frac18\sum_k\chi_e(k)\,r_{i,n}(k)\ge0,\qquad \sum_e p_{i,e}=1,
\tag{1.2}
\]
form a probability vector; positivity \(p_{i,e}\ge0\) for all eight \(e\) is exactly the polygon constraint on the twist vector \(r_{i,n}(\cdot)\). In particular \(p_{i,0}=8^{-1}\sum_k r_{i,n}(k)=1/(1+Q_i(n)-1)\) and \(\sum_{e\ne0}p_{i,e}=1-p_{i,0}\).

**(b) Positivity of twisted traces (`QUOTE` Smith Lemma 4.39/Prop. 4.36).** \(0<T_{i,k}(n)\le\Tr A_i\), so \(0<r_{i,n}(k)\le1\) and \(r_{i,n}(0)=1\). For \(k\ne0\) this uses reflection positivity/strict positivity of the transfer kernels, not just block positivity.

**(c) Twisted traces are 't Hooft partition ratios (`QUOTE` Smith Lemma 4.40(d)).** For \(n\ge3\),
\[
T_{i,k}(n)=\frac{Z_n(T_i;k)}{c_\beta^{\,n|E(T_i)|}\lambda_{1,i}^{\,n}},\qquad
r_{i,n}(k)=\frac{Z_n(T_i;k)}{Z_n(T_i;0)},
\tag{1.3}
\]
where \(Z_n(T_i;k)\) is the Wilson integral on \(T_i\times(\mathbb Z/n\mathbb Z)\) with 't Hooft twists \(k_1,k_2,k_3\) in one layer of \((1,4)\)-, \((2,4)\)- and \((3,4)\)-plaquettes; the scalar prefactors cancel in ratios.

**(d) Exact second moment and sector variance.**
\[
A_{i,e}^2=\Pi_{i,e}T_i^{2n}P_{0,i}=A_{i,e}(2n),\qquad
Z_{i,e}(2n)=\Tr(A_{i,e}^2),\qquad
\Tr A_i(2n)=\sum_e Z_{i,e}(2n).
\tag{1.4}
\]
Consequently, using (1.1) and orthogonality of the characters,
\[
\frac18\sum_{k\in\mathbb Z_2^3}T_{i,k}(n)^2=\sum_e Z_{i,e}(n)^2=\Tr A_i(2n)+V_i(n),
\tag{1.5}
\]
where
\[
V_i(n):=\sum_{e\in\mathbb Z_2^3}\Bigl[Z_{i,e}(n)^2-\Tr(A_{i,e}^2)\Bigr]\ge0
\tag{1.6}
\]
is the sum of within-sector variances (nonnegative because \(A_{i,e}\ge0\) implies \(\Tr A_{i,e}^2\le(\Tr A_{i,e})^2\)).

**(e) Exact defect identity.** With \(b_i(n):=2\log\Tr A_i(n)-\log\Tr A_i(2n)\ge0\),
\[
\frac{\Tr A_i(2n)}{(\Tr A_i(n))^2}
=\frac18\sum_{k\in\mathbb Z_2^3}r_{i,n}(k)^2-\frac{V_i(n)}{(\Tr A_i(n))^2},
\tag{1.7}
\]
hence
\[
b_i(n)=-\log\!\left(\frac18\sum_k r_{i,n}(k)^2-\frac{V_i(n)}{(\Tr A_i(n))^2}\right)
\ \ge\ -\log\!\left(\frac18\sum_k r_{i,n}(k)^2\right),
\tag{1.8}
\]
with equality iff \(V_i(n)=0\), i.e. every centre-flux sector is rank one. This exact identity is Smith's \(D_N\ge8\log(8/\sum_k r_n(k)^2)\) with its error term identified.

**(f) Exact neutral/flux split.** Put \(b_{i,0}(n):=2\log Z_{i,0}(n)-\log Z_{i,0}(2n)\ge0\) and \(F_i(n):=2\log Q_i(n)-\log Q_i(2n)\). Then identically
\[
b_i(n)=b_{i,0}(n)+F_i(n),\qquad
F_i(n)=\log\frac{Q_i(n)^2}{Q_i(2n)},
\tag{1.9}
\]
and, from \(Z_{i,e}(2n)\le Z_{i,e}(n)^2\) and \(Z_{i,0}(2n)\ge1\),
\[
Q_i(2n)-1=\frac{\sum_{e\ne0}Z_{i,e}(2n)}{Z_{i,0}(2n)}
\le\sum_{e\ne0}Z_{i,e}(n)^2\le (Q_i(n)-1)^2(1+\vartheta_{0,i}(n))^2.
\tag{1.10}
\]
Under \(D_N\le2/137<1/4\), \(F_i(n)\ge0\) for every \(i\) (Smith Cor. 4.41; proof: \(q=Q_i(n)-1\le e^\delta-1\), (1.10) gives \(Q_i(2n)\le1+q^2(1+\theta_0)^2\), and \(2\log(1+q)-\log(1+q^2(1+\theta_0)^2)\ge0\)). Thus
\[
D_0:=\sum_i w_i b_{i,0}(n)\ge0,\qquad F:=\sum_i w_i F_i(n)\ge0,\qquad
D_N=D_0+F
\tag{1.11}
\]
with \(w_i=2^{3-i}\), whenever \(D_N\le1/4\). Also \(\Sigma_0+\Sigma_Q\le D_N\le2(\Sigma_0+\Sigma_Q)\) with \(\Sigma_0=\sum_iw_i\log(1+\vartheta_{0,i}(n))\), \(\Sigma_Q=\sum_iw_i\log Q_i(n)\) (`QUOTE`/`PROVED` Smith Cor. 4.41; `ESTIMATE_RELATIONS` Prop. S2).

**Proof.** (a) Expand \(C_{i,k}=\sum_e\chi_e(k)\Pi_{i,e}\) and take trace against \(A_i\), using \(\chi_e(k)\in\{\pm1\}\) and \(1/8\sum_k\chi_e(k)\chi_{e'}(k)=\delta_{e,e'}\). (b) Quoted positivity as in Smith; direct for \(k=0\) obvious. (c) Quoted from Smith Lemma 4.40(d). (d) Since \(\Pi_{i,e}\) commutes with \(T_i,P_{0,i}\) and \(\Pi_{i,e}^2=\Pi_{i,e}\), \((\Pi_{i,e}T_i^nP_{0,i})^2=\Pi_{i,e}T_i^{2n}P_{0,i}\). Parseval follows from (a). (e) Substitute (1.5) divided by \((\Tr A_i)^2\). (f) Substitute \(Z_{i,0}Q_i=\Tr A_i\) into \(b_i\); inequality (1.10) is Smith's algebra quoted above. \(\square\)

### 1.3 Proposition 1.2 (four-torus telescoping, untwisted and all-twist; `PROVED`)

Let \(\Lambda^{(j)}\) be the 4D torus of side \(S\) with \(j\) coordinate directions doubled to \(2S\) (\(j=0,\dots,4\)), so \(\Lambda^{(0)}=(S)^4\), \(\Lambda^{(4)}=(2S)^4\), and \(Z^{(j)}:=\log Z_{\Lambda^{(j)},\beta}\). Then
\[
D_N(h;S)=16Z^{(0)}-Z^{(4)}=\sum_{i=0}^3 w_i\,b_i(n),\qquad w_i=2^{3-i},
\tag{1.12}
\]
where \(b_i(n)\) is the bracket of Prop. 1.1 on \(T_i\). For a fixed twist class \(k\in\mathbb Z_2^3\) in the 4D coordinates, let \(k_i\) be its coordinate-permuted three-vector relative to the three spatial directions of \(T_i\) (the directions transverse to time direction \(4-i\)), and let \(Z^{(j)}(k)\) denote the twisted 4D partition function on \(\Lambda^{(j)}\) with 't Hooft twist \(k\) in one layer. Then, exactly,
\[
16Z^{(0)}(k)-Z^{(4)}(k)=\sum_{i=0}^3 w_i\,b_{i,k_i}(n),
\qquad
b_{i,k}(n):=2\log T_{i,k}(n)-\log T_{i,k}(2n),
\tag{1.13}
\]
where the scalar prefactors \(c_\beta^{n|E(T_i)|}\lambda_{1,i}^n\) cancel in each bracket. For \(k=0\), \(b_{i,0}(n)=b_i(n)\); for the diagonal twist \(k=(1,1,1)\), \(k_i=k\) in every bracket. Summing (1.13) over \(k\) and using (1.1) (or \((1/8)\sum_k\) and orthogonality) recovers the untwisted identity (1.12) term-by-term from the sector decomposition.

**Proof.** Telescope \(16Z^{(0)}-Z^{(4)}=\sum_{i=0}^3 2^{3-i}(2Z^{(i)}-Z^{(i+1)})\) since \(8(2Z^{(0)}-Z^{(1)})+4(2Z^{(1)}-Z^{(2)})+2(2Z^{(2)}-Z^{(3)})+(2Z^{(3)}-Z^{(4)})=16Z^{(0)}-Z^{(4)}\). For bracket \(i\), relabel direction \(4-i\) as time; \(\Lambda^{(i)}\) has time period \(S\) and spatial torus \(T_i\), \(\Lambda^{(i+1)}\) has time period \(2S\) on the same \(T_i\). By Smith's prefactor formula (`QUOTE` proof of Prop. 3.5(v)/Prop. 4.36; Lemma 4.40(d) for twists), \(Z^{(i)}=c_\beta^{n|E(T_i)|}\lambda_{1,i}^n\Tr A_i(n)\) and \(Z^{(i+1)}=c_\beta^{2n|E(T_i)|}\lambda_{1,i}^{2n}\Tr A_i(2n)\), and similarly with \(\Tr(C_{i,k_i}A_i(\cdot))\) for twists. Taking \(2\log Z^{(i)}-\log Z^{(i+1)}\) cancels both scalar factors and gives \(b_i\) or \(b_{i,k_i}\). \(\square\)

**Remark 1.2a (what is and is not constrained).** Equation (1.13) couples the twist ratios of the four different tori through their common 4D twisted partition functions; it is an exact consistency relation, not an inequality between \(r_{i,n}\)'s. The polygon constraint (1.2) holds separately on each torus. Both are automatic for Wilson transfer matrices and were verified numerically in the solvable models of §3.

### 1.4 Corollary 1.3 (sharp all-twist constants under \(E\); `PROVED`)

Let \(D_N\le2/137\), so \(b_i(n)\le\delta_i:=2/(137w_i)\) for every \(i\). Define \(q_i:=f^{-1}(\delta_i)\), \(f(q)=2\log(1+q)-\log(1+q^2)\), and \(\vartheta_i(n):=\Tr A_i(n)-1\), \(\vartheta_{0,i}(n):=Z_{i,0}(n)-1\), \(Q_i(n)=1+q_i^{\rm act}\) (write \(q_i^{\rm act}=Q_i(n)-1\)). Then on torus \(T_i\):

1. \(q_i^{\rm act}\le q_i\), \(\vartheta_i(n)\le q_i\), \(\vartheta_{0,i}(n)\le q_i\).
2. \(p_{i,0}\ge(1+q_i)^{-1}\), \(\sum_{e\ne0}p_{i,e}\le q_i/(1+q_i)=:\varepsilon_i\).
3. For every \(k\ne0\), \(r_{i,n}(k)\ge(1-q_i)/(1+q_i)\).
4. If the lightest nonzero-flux physical energy is \(\Delta_{{\rm flux},i}:=\min_{e\ne0}(-a^{-1}\log\lambda_{i,e,0})\) and it has degeneracy \(m_i\ge1\), then
   \[
   S\Delta_{{\rm flux},i}\ge \log\frac{m_i}{q_i}\ \ge\ \log\frac1{q_i}.
   \tag{1.14}
   \]
   Universally \(m_i\ge1\) gives \(S\Delta_{{\rm flux},i}\ge\log(1/q_i)\); hypercubic symmetry forces \(m_i\ge3\) when the lightest orbit has weight \(1\) or \(2\) in \(\mathbb Z_2^3\), but not for weight \(3\). If the zero-flux gap is \(\Delta_{0,i}\) (largest zero-flux excited eigenvalue \(\lambda_{i,0,1}=e^{-a\Delta_{0,i}}\)), then \(S\Delta_{0,i}\ge\log(1/q_i)\).

**Proof.** By (1.8), \(b_i\ge-\log\sum_e p_{i,e}^2\). For fixed \(q=q_i^{\rm act}=(1-p_0)/p_0\), \(p_0=1/(1+q)\) and the sum of the other seven probabilities is \(q/(1+q)\); the sum of squares is maximized when all flux weight is in a single sector, giving \(\sum_ep_e^2\le p_0^2+(1-p_0)^2=(1+q^2)/(1+q)^2\). Hence \(b_i\ge2\log(1+q)-\log(1+q^2)=f(q)\), so \(q\le q_i\). For \(\vartheta_i:=\Tr A_i-1=\sum_{j\ge1}a_j\) with \(a_j\in(0,1]\), \(\Tr A_i^2=1+\sum_ja_j^2\le1+\vartheta_i^2\); this gives \(b_i\ge2\log(1+\vartheta_i)-\log(1+\vartheta_i^2)\). If \(\vartheta_i>1\), the sharper \(\sum a_j^2\le\sum a_j=\vartheta_i\) gives \(b_i\ge2\log(1+\vartheta_i)-\log(1+\vartheta_i)>\log2>\delta_i\), impossible; hence \(\vartheta_i\le1\), and \(f\) is strictly increasing on \([0,1]\), so \(\vartheta_i\le q_i\). Also \(\vartheta_{0,i}\le\vartheta_i\). By definition of \(\Delta_{{\rm flux},i}\) as the minimum energy, the lightest flux eigenvalue is \(\lambda_{i,e_*,0}=e^{-a\Delta_{{\rm flux},i}}\) for some \(e_*\ne0\), with degeneracy \(m_i\) in the full flux sector; hence \(\vartheta_{{\rm flux},i}(n)\ge m_i e^{-S\Delta_{{\rm flux},i}}\). Since \(\vartheta_{{\rm flux},i}(n)\le\vartheta_i(n)\le q_i\), (1.14) follows. The zero-flux bound uses \(\vartheta_{0,i}(n)\ge e^{-S\Delta_{0,i}}\le q_i\). Twists: \(r_{i,n}(k)=1-2\sum_{e:k\cdot e=1}p_e\ge1-2\sum_{e\ne0}p_e\ge(1-q_i)/(1+q_i)\), since \(k\cdot e=1\) selects four of the eight sectors. \(\square\)

**Remark 1.3a (correction to the factor 7 in `E_WILSON_LOOPS` Thm. 2.2; `PROVED`).** In `E_WILSON_LOOPS` §2.2 the inequality
\(\vartheta_{\rm flux}(n)\ge\sum_{e\ne0}\lambda_{e,0}^n\ge7e^{-S\Delta_{\rm flux}}\)
was written for \(\Delta_{\rm flux}=\min_e(-a^{-1}\log\lambda_{e,0})\). The last inequality has the wrong direction: by definition of the minimum, \(\lambda_{e,0}\le e^{-a\Delta_{\rm flux}}\) for every \(e\), so \(\sum_{e\ne0}\lambda_{e,0}^n\le7e^{-S\Delta_{\rm flux}}\). Only the lightest sector(s) contribute the lower bound \(m_i e^{-S\Delta_{\rm flux}}\). Consequently the universal sharp consequence is \(S\Delta_{\rm flux}\ge\log(1/q_i)\) (or \(\log(m_i/q_i)\) with degeneracy), not \(\log(7/[q_i(1+q_i)])\). The corrected value at \(i=0\) is \(6.998509\) (or \(8.097120\) under the conditional 3-fold orbit), versus \(8.943506\) from the invalid factor 7. The same correction applies to the table entry of `E_WILSON_LOOPS` §2.1 and to the flux-gap constant \(8.9435\) quoted there; the zero-flux numbers and the twist/Q/trace constants are unaffected. This is a correction of a necessary consequence; Theorem 2.3 below does not rely on any degeneracy assumption and uses the flux weight \(B_i\) directly.

Numerical table (weights \(w_i=2^{3-i}\), \(q_i=f^{-1}(2/(137w_i))\)); the last two columns are the universal generic bounds (with degeneracy \(m_i=1\)); multiply inside the log by the actual lightest-orbit degeneracy \(m_i\):

| \(i\) | torus \(T_i\) | \(w_i\) | \(q_i\) | \(p_{i,0}\ge\) | flux weight \(\le\) | \(r_{i,n}(k)\ge\) | \(S\Delta_{0,i}\ge\) | \(S\Delta_{{\rm flux},i}\ge\) |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | \((S,S,S)\) | 8 | \(9.1324251713\times10^{-4}\) | 0.9990875907 | \(9.1240926620\times10^{-4}\) | 0.9981751815 | 6.998509 | 6.998509 |
| 1 | \((2S,S,S)\) | 4 | \(1.8281576419\times10^{-3}\) | 0.9981751784 | \(1.8248215804\times10^{-3}\) | 0.9963503568 | 6.304447 | 6.304447 |
| 2 | \((2S,2S,S)\) | 2 | \(3.6630364893\times10^{-3}\) | 0.9963503324 | \(3.6496676237\times10^{-3}\) | 0.9927006648 | 5.609463 | 5.609463 |
| 3 | \((2S,2S,2S)\) | 1 | \(7.3532071964\times10^{-3}\) | 0.9927004678 | \(7.2995322235\times10^{-3}\) | 0.9854009356 | 4.912619 | 4.912619 |

For \(i=0\): \(q_*=0.0009132425171\ldots\), the crude bound \(e^{1/548}-1=0.0018264835\ldots\) is almost exactly \(2q_*\), \(\varepsilon_*=0.0009124093\ldots\), and \(r_{\min}=0.9981751815=\sqrt{2e^{-1/548}-1}\) (`PROVED` numbers, `checks.out` §1). This matches `E_WILSON_LOOPS` Lemma 2.1/Thm. 2.2 and sharpens `E_ROUTES` §2.2.

---

## 2. Sharp zero-flux gap + thermal trace + multiplicity certificate

### 2.1 Zero-flux spectral data

Fix \(i\) and drop the subscript \(i\) in this subsection. Let \(\{\lambda_{0,j}\}_{j\ge0}\) be the spectrum of \(T\) restricted to the zero-flux sector \(\Pi_c\mathcal H\), with \(\lambda_{0,0}=1\) simple and \(0<\lambda_{0,1}\le\cdots<1\). (Perron-Frobenius/RP gives \(\lambda_{0,1}<1\) at finite \(n\) and \(\lambda_{0,1}>0\).) Put
\[
\gamma_{0,i}:=-\frac1a\log\lambda_{0,1}>0,\qquad
\vartheta_{0,i}(t):=\sum_{j\ge1}\lambda_{0,j}^{t}\quad(t\in\mathbb N_{\ge1}),
\]
where \(t\) is a number of time steps (time \(t a\)), and \(\vartheta_{0,i}(n)=\sum_j\lambda_{0,j}^{S/a}\). Fix a shorter reference time \(t_*:=m a<S\) with \(m\in\mathbb N\), \(1\le m<n=S/a\), and set
\[
k:=\frac{n}{m}=\frac{S}{t_*}>1,\qquad
u:=u_i:=e^{-t_*\gamma_{0,i}}=\lambda_{0,1}^{\,m},\qquad
z_j:=\lambda_{0,j}^{\,m}\in[0,u].
\]
The shorter-time zero-flux thermal trace is
\[
\Theta:=\vartheta_{0,i}(m)=\sum_{j\ge1}z_j.
\]
At full time \(n\) and \(2n\):
\[
\vartheta_{0,i}(n)=\sum_{j\ge1}z_j^k,\qquad
\vartheta_{0,i}(2n)=\sum_{j\ge1}z_j^{2k}.
\]

### 2.2 Lemma 2.1 (convex extremal bound; `PROVED`)

For every \(u\in(0,1]\), \(k>1\), \(\Theta\ge0\), and every sequence \(z_j\in[0,u]\) with \(\sum_j z_j\le\Theta\),
\[
\sum_j z_j^k\le A^*(\Theta,u,k):=M u^k+r^k,
\qquad M:=\Bigl\lfloor\frac{\Theta}{u}\Bigr\rfloor,\quad r:=\Theta-Mu\in[0,u).
\tag{2.1}
\]
The bound is attained by \(M\) entries equal to \(u\) and one equal to \(r\) (plus zeros).

**Proof.** The set \(K=\{z\in\ell^1:0\le z_j\le u,\ \sum_jz_j\le\Theta\}\) is compact and convex; \(z\mapsto\sum_jz_j^k\) is convex (each \(z\mapsto z^k\) is convex on \([0,\infty)\) since \(k>1\)). A convex function on a compact convex set attains its maximum at an extreme point. The extreme points of \(K\) have all coordinates in \(\{0,u\}\) except at most one coordinate in \((0,u)\), and (since the objective is strictly increasing in each coordinate away from 0) the nonzero entries consist of a maximal number \(M\) of entries equal to \(u\) and one residual \(r=\Theta-Mu\) (or \(M=0,r=\Theta\) if \(\Theta<u\)). This gives (2.1). \(\square\)

### 2.3 Lemma 2.2 (zero-flux bracket bound; `PROVED`)

With the notation of §2.1, if \(\gamma_{0,i}\ge\gamma_i>0\) and \(\vartheta_{0,i}(m)\le\Theta_i\) (so \(u_i=e^{-t_*\gamma_i}\), \(\Theta:=\Theta_i\)), then
\[
\vartheta_{0,i}(n)\le A_i^*:=A^*(\Theta_i,u_i,k),
\tag{2.2}
\]
and, since \(\vartheta_{0,i}(2n)\ge0\),
\[
b_{i,0}(n)=2\log(1+\vartheta_{0,i}(n))-\log(1+\vartheta_{0,i}(2n))
\le2\log(1+A_i^*).
\tag{2.3}
\]
More precisely,
\[
2\log(1+A_i^*)-\log\bigl(1+A^*(\Theta_i,u_i,2k)\bigr)
\le\sup b_{i,0}(n)\le2\log(1+A_i^*).
\tag{2.4}
\]
The upper bound is approached within \(O(u_i^k A_i^*)\) as \(u_i^k\to0\) by the extremal spectrum of Lemma 2.1, so (2.3) is asymptotically sharp.

**Proof.** (2.1) applied to \(z_j=\lambda_{0,j}^m\) gives (2.2). Since \(-\log(1+\vartheta_{0,i}(2n))\le0\), (2.3) follows. For the lower bound in (2.4), the extremal distribution has \(\vartheta_{0,i}(n)=A_i^*\) and \(\vartheta_{0,i}(2n)=\sum_jz_j^{2k}\le A^*(\Theta_i,u_i,2k)\); thus its bracket is at least \(2\log(1+A_i^*)-\log(1+A^*(\Theta_i,u_i,2k))\), while the upper bound is \(2\log(1+A_i^*)\) for every admissible spectrum. \(\square\)

**Corollary 2.2a (Smith/`E_GAP_TRACE` linearized form; `PROVED`).** Since \(z^k\le u^{k-1}z\) for \(0\le z\le u\),
\[
A_i^*\le\Theta_i u_i^{k-1}=\Theta_i e^{-t_*\gamma_i(S/t_*-1)}=\Theta_i e^{-(S-t_*)\gamma_i},
\]
so (2.3) implies \(b_{i,0}(n)\le2\log(1+\Theta_i e^{-(S-t_*)\gamma_i})\). This is the zero-flux version of `E_GAP_TRACE` Theorem B / Smith Lemma 10.80(b) (whose linearized constant \(30\) follows after summing the four weights: \(D_0\le30\Theta e^{-(S-t_*)\gamma}\) for uniform \(\Theta,\gamma\)). The integer/multiplicity formula (2.1) is strictly sharper: if \(\Theta_i<u_i\) then \(M=0\) and \(A_i^*=\Theta_i^k\) instead of \(\Theta_i u_i^{k-1}\), and if \(r_i>0\) then \(r_i^k<r_i u_i^{k-1}\).

### 2.4 Theorem 2.3 (sharp neutral-flux sufficient certificate; `PROVED`)

Fix one cutoff \(N\) (and admissible \(S,a,N\)) and \(t_*=ma<S\), \(k=S/t_*>1\). For each \(i=0,1,2,3\) assume:

- **(Z-gap)** zero-flux gap \(\gamma_{0,i}>0\);
- **(Z-trace)** shorter-time zero-flux trace \(\vartheta_{0,i}(m)\le\Theta_i<\infty\);
- **(F-bound)** at full time \(n\), the nonzero-flux excited trace satisfies
  \[
  \vartheta_{{\rm flux},i}(n):=\sum_{e\ne0}\Tr A_{i,e}(n)\le B_i(1+\vartheta_{0,i}(n)),
  \qquad B_i\ge0,
  \]
  equivalently \(Q_i(n)-1\le B_i\). For instance, if every nonzero-flux state has energy \(\ge\Delta_{f,i}>0\) and the total nonzero-flux multiplicity at time \(n\) is \(\le M_{f,i}\), then \(B_i=M_{f,i}e^{-S\Delta_{f,i}}\) works.

Define \(u_i:=e^{-t_*\gamma_{0,i}}\), \(A_i^*:=A^*(\Theta_i,u_i,k)\) as in (2.1). Then
\[
b_i(n)=b_{i,0}(n)+F_i(n)\le2\log(1+A_i^*)+2\log(1+B_i),
\tag{2.5}
\]
and hence
\[
D_N(h;S)\le\sum_{i=0}^3 2^{3-i}\Bigl[2\log(1+A_i^*)+2\log(1+B_i)\Bigr].
\tag{2.6}
\]
Therefore the explicit sufficient condition
\[
\sum_{i=0}^3 2^{3-i}\Bigl[\log(1+A_i^*)+\log(1+B_i)\Bigr]\le\frac1{137}
\tag{2.7}
\]
implies \(D_N(h;S)\le2/137\). If the hypotheses (Z-gap), (Z-trace), (F-bound) hold uniformly for all \(N\ge K\) with the same \(S,t_*,K,\gamma_{0,i},\Theta_i,B_i\), then \(E\) holds.

**Proof.** By Lemma 2.2, \(b_{i,0}(n)\le2\log(1+A_i^*)\). For the flux part,
\[
F_i(n)=2\log Q_i(n)-\log Q_i(2n)\le2\log Q_i(n)\quad(\text{since }Q_i(2n)\ge1)
=2\log\bigl(1+(Q_i(n)-1)\bigr)\le2\log(1+B_i).
\]
(If \(D_N\le1/4\) this is a split of nonnegative pieces by Prop. 1.1(f); the inequality does not require \(F_i\ge0\).) Summing with weights \(w_i=2^{3-i}\) gives (2.6), and (2.7) gives \(D_N\le2\sum_iw_i[\log(1+A_i^*)+\log(1+B_i)]\le2/137\). \(\square\)

**Corollary 2.4 (uniform two-scalar form; `PROVED`).** If on all four tori \(\gamma_{0,i}\ge\gamma>0\), \(\Theta_i\le\Theta<\infty\), and \(B_i\le B<\infty\), then \(u=e^{-t_*\gamma}\), \(A^*=A^*(\Theta,u,k)\), and the sufficient condition is
\[
15\Bigl[\log(1+A^*(\Theta,e^{-t_*\gamma},S/t_*))+\log(1+B)\Bigr]\le\frac1{137}.
\tag{2.8}
\]
In the dilute regime \(A^*,B\ll1\), (2.8) is approximately \(15[A^*+B]\le1/137\), equivalently \(D\lesssim30[A^*+B]\). For \(t_*=S/2\) (\(\gamma=3,S=5\)), \(A^*\le\Theta e^{-7.5}\) and the linearized Smith form is \(30\Theta e^{-7.5}\le2/137\), i.e. \(\Theta\le0.88017\) (the sharp rounded threshold from (2.8); see §2.5).

**Corollary 2.5 (explicit low-lying multiplicities; `PROVED`).** Suppose at time \(t_*\) the zero-flux spectrum has \(M_i\) eigenvalues equal to the gap value \(u_i\), and the remaining eigenvalues satisfy \(\sum_{\rm rest}z_j\le\Theta_i'\). Then
\[
\vartheta_{0,i}(n)\le M_i u_i^k+\min\Bigl\{(\Theta_i')^k,\ \Theta_i'u_i^{k-1}\Bigr\}
\tag{2.9}
\]
(proof: apply Lemma 2.1 to the remainder with budget \(\Theta_i'\); also \(\sum_{\rm rest}z_j^k\le(\sum_{\rm rest}z_j)^k\le(\Theta_i')^k\) and \(z^k\le u^{k-1}z\)). If the remaining trace is instead only known as \(\le\Theta_i-M_i u_i\), then (2.9) reads \(M_i u_i^k+A^*(\Theta_i-M_i u_i,u_i,k)\). Thus the three physical quantities - gap \(\gamma_{0,i}\), low-lying multiplicity \(M_i\), and high-energy/thermal trace \(\Theta_i'\) (or total trace \(\Theta_i\)) - enter explicitly and quantitatively.

### 2.5 Sharpness, Smith illustration, and exact thresholds (`PROVED`/`NUMERICAL`)

**Proposition 2.6 (sharpness in the scalar data class; `PROVED`).** Fix \(u,\Theta,k\) and a target \(A\in(0,A^*(\Theta,u,k))\). There exists a spectrum of positive trace-class transfer data with gap \(\ge\gamma=-\log(u)/t_*\), shorter-time trace \(\le\Theta\), and full-time trace equal to \(A^*(\Theta,u,k)\), and no spectrum with the same \((\gamma,\Theta)\) data has larger full-time trace. Moreover, the supremum of the zero-flux bracket \(b_0\) over that class lies in the interval in (2.4), whose width is \(\log(1+A^*(\Theta,u,2k))\). Hence:
- no upper bound on \(\vartheta_0(n)\) from \((\gamma,\Theta)\) can be smaller than (2.1);
- the sufficient condition (2.7)/(2.8) cannot be improved by more than the explicit term \(\log(1+\vartheta_0(2n))\) (which is \(O(u^kA^*)\), negligible in the small-\(u^k\) regime);
- if one attempts to replace \(A^*\) by the linearized \(\Theta e^{-(S-t_*)\gamma}\), the resulting condition is strictly more conservative (by the rounded multiplicity/remainder term), and is not sharp when \(\Theta/u\) is small or fractional.

**Smith illustration numbers (`NUMERICAL`, `checks.out` §5).** Take \(S=5\), \(t_*=2.5\), \(\gamma=3\), \(u=e^{-7.5}=5.5308437\times10^{-4}\), \(k=2\), \(\Theta=0.87\). Then \(M=\lfloor\Theta/u\rfloor=1572\), \(r=5.5137\times10^{-4}\), \(A^*=4.8118246\times10^{-4}\), \(D\le30\log(1+A^*)=1.4432002\times10^{-2}<2/137=1.4598540\times10^{-2}\) (1.15% margin). Solving \(30\log(1+A^*(\Theta,u,2))=2/137\) gives \(\Theta^{\max}=0.8801713\); at \(\Theta=0.8801\), \(D=0.0145978\) just below \(0.0145990\). The sharp target in \(A^*\) is \(e^{1/2055}-1=4.8673642\times10^{-4}\). This reproduces, with the exact integer LP rounding, the Smith/`E_GAP_TRACE` half-time threshold \(B_{\max}\approx0.880\) (the tiny difference from `E_GAP_TRACE`'s \(0.88004\) is due to using uniform \(S\gamma=15\) and the exact rounded LP instead of the linearized expression).

---

## 3. Solvable gauge/Ising models, exact checks, counterexamples

### 3.1 Solvable 2D \(\mathbb Z_2\) gauge (and 1D Ising transfer matrix)

Consider 2D \(\mathbb Z_2\) lattice gauge on a spatial circle of \(L\) sites and time period \(M\) sites, action \(\beta\sum_p U_p\) with \(U_p=\pm1\). By high-temperature expansion (only the empty and full-torus closed surfaces contribute for \(L,M\ge3\)),
\[
Z_{L,M}(\beta)=\sum_{\{U_\ell\}}e^{\beta\sum_pU_p}
=2^{2LM}\cosh^{LM}\beta\,\bigl[1+t^{LM}\bigr],\qquad t:=\tanh\beta>0.
\tag{3.1}
\]
This can be written as \(A^M+(At^L)^M\) with \(A:=2^{2L}\cosh^L\beta\), so the normalized transfer matrix on the two electric-flux sectors \(h\in\{0,1\}\) has eigenvalues \(1\) and \(t^L\). The centre twist \(C\) is \(+1\) on \(h=0\) and \(-1\) on \(h=1\), so for every time \(M\ge2\):
\[
\Tr(CT^M)=A^M(At^L)^0-A^0(At^L)^M=A^M(1-t^{LM}),\qquad
r_M=\frac{1-t^{LM}}{1+t^{LM}}=\frac{1-e^{-x}}{1+e^{-x}}=\tanh\frac{x}{2},
\tag{3.2}
\]
where \(x:=LM\sigma\), \(\sigma:=-\log t=-\log\tanh\beta>0\). The exact sector traces are \(Z_0(M)=A^M\), \(Z_1(M)=A^Mt^{LM}=A^Me^{-x}\), so
\[
\vartheta_0(m)=0\quad\text{for all }m,\qquad
\Delta_0=\infty,\qquad
\Delta_{\rm flux}=L\sigma=\frac{x}{M a}\quad(\text{with }a=1,\ S=M),
\tag{3.3}
\]
\[
\vartheta_{\rm flux}(M)=e^{-x},\qquad
Q_M=1+e^{-x},\qquad
b(M)=2\log(1+e^{-x})-\log(1+e^{-2x}).
\tag{3.4}
\]
Formula (3.1) and transfer traces were checked against direct enumeration of all \(2^{2LM}\) link configurations for \((L,M)=(3,2),(3,3)\) at \(\beta=0.3,0.5,0.7\), relative error \(\le2.2\times10^{-12}\) (`NUMERICAL`, exact formulas `PROVED`).

**`COUNTEREXAMPLE` A (zero-flux gap + zero thermal trace do not imply E).** Here \(\vartheta_0(m)=0\) and \(\Delta_0=\infty\) for every coupling; all twists are exactly known. Yet at \(L=2,\beta=3,M=3\): \(t=\tanh 3=0.9950548\), \(\sigma=0.0049575\), \(x=LM\sigma=0.029745\), \(r_M=0.014871\), and
\[
b=0.692926\gg\frac2{137}=0.0145985.
\tag{3.5}
\]
The model satisfies the zero-flux portion of any gap/trace hypothesis perfectly, but the nonzero flux sector is nearly degenerate (\(e^{-x}=0.9707\)); flux suppression is indispensable. For comparison, the exact bracket threshold \(b\le2/137\) is \(x\ge4.9126187\), while the sufficient condition \(2\log(1+B)\le2/137\) with \(B=e^{-x}\) gives \(x\ge4.9163291\), a loss of only \(3.7\times10^{-3}\) in \(x\) (because the neglected \(-\log(1+\vartheta_{\rm flux}(2M))\) term is small). At \(L=4,\beta=1,M=5\): \(x=5.4468\), \(b=0.008583<2/137\), so the same model does satisfy the E-analogue once the flux gap \(x/M\) is large enough.

**What this proves for the solvable gauge model.** In 2D \(\mathbb Z_2\) gauge, all quantities in Theorem 2.3 are exact functions of \(x\): \(A^*=0\), \(B=e^{-x}\), and condition (2.7) reduces exactly to \(2\log(1+e^{-x})\le2/137\), which is equivalent (up to \(3.7\times10^{-3}\) in \(x\)) to the true bracket bound. Thus the sharp certificate is **verified** on a solvable reflection-positive gauge model, and the model simultaneously supplies Counterexample A showing zero-flux data alone cannot replace the flux term \(B_i\).

### 3.2 Solvable 2D Ising transfer matrix and all spin structures

Let \(L\) spins per row, \(K=\beta J\), and
\[
T_{s,s'}=\exp\!\left[K\sum_{i=1}^Ls_is'_i+\frac K2\sum_{i=1}^L\bigl(s_is_{i+1}+s'_is'_{i+1}\bigr)\right]
\tag{3.6}
\]
with spatial seam sign \(s_x=\pm1\) on the \(i=L\) bond (periodic \(s_x=+1\), antiperiodic \(s_x=-1\)). Let \(P\) be the spin-flip involution \((Ps)_i=-s_i\) on row configurations; \(P\) commutes with \(T\). Then for any \(M\ge1\),
\[
Z_{s_x,+}(L,M)=\Tr(T_{s_x}^M),\qquad
Z_{s_x,-}(L,M)=\Tr(P\,T_{s_x}^M),
\tag{3.7}
\]
where \(Z_{s_x,s_t}\) is the 2D Ising torus partition function with spatial/temporal boundary signs \((s_x,s_t)\). Exact enumeration of the \(2^{LM}\) spins at \(L=M=3,K=0.4\) gives, for \((s_x,s_t)=(+,+),(+,-),(-,+),(-,-)\):
\[
4705.3544016,\quad2325.6940148,\quad2325.6940148,\quad1538.4946559,
\]
matching the corresponding transfer traces to relative error \(<3\times10^{-15}\) (`NUMERICAL`; verifies (3.7)). The transfer matrices \(T_{s_x=+1}\) have strictly positive spectra for all cases checked, as required by reflection positivity.

Because \(P^2=1\) and \(P\) commutes with \(T\), the zero-twist sector is the \(P=+1\) subspace (contains the Perron vacuum), and the nonzero twist sector is \(P=-1\). The eigenvalues in each sector are computed exactly by diagonalizing the symmetric matrices \(T|_{P=\pm1}\) via Jacobi rotations (`checks.py`); they are genuine nontrivial spectra with a finite zero-flux gap and nonzero thermal trace. Results (`NUMERICAL`; certificate inequality `PROVED`):

| \(K\) | \(L\) | \(n\) | \(m\) | \(k=n/m\) | \(\gamma_0\) | \(\Theta=\vartheta_0(m)\) | \(\vartheta_0(n)\) actual | \(A^*(\Theta,u,k)\) | actual/\(A^*\) | \(b_{0,\rm actual}\) | \(2\log(1+A^*)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.40 | 3 | 2 | 1 | 2 | 1.949856 | 0.271094 | 0.0285424 | 0.0368371 | 0.7748 | 0.055841 | 0.072350 |
| 0.40 | 3 | 4 | 2 | 2 | 1.949856 | 0.0285424 | 0.00044437 | 0.00047877 | 0.9281 | 0.00088838 | 0.00095732 |
| 0.50 | 4 | 2 | 1 | 2 | 1.557847 | 0.601915 | 0.0759448 | 0.1213615 | 0.6258 | 0.144204 | 0.229087 |
| 0.50 | 4 | 4 | 2 | 2 | 1.557847 | 0.0759448 | 0.00219716 | 0.00296510 | 0.7410 | 0.00438561 | 0.00592142 |
| 0.30 | 4 | 2 | 1 | 2 | 1.925312 | 0.451958 | 0.0405272 | 0.0640087 | 0.6332 | 0.0789186 | 0.124087 |
| 0.30 | 4 | 4 | 2 | 2 | 1.925312 | 0.0405272 | 0.000536580 | 0.000823239 | 0.6518 | 0.00107267 | 0.00164580 |

Every row satisfies \(\vartheta_0(n)_{\rm actual}\le A^*\) and \(b_{0,\rm actual}\le2\log(1+A^*)\), with ratios \(0.63\)-\(0.93\); the fact that the ratios are \(<1\) reflects the real spectra being less degenerate than the LP extremal (and the exact second-time logarithm), not slackness of the inequality proof. (In particular the upper bound is attained only by pushing all allowed eigenvalue mass to the gap; the Ising spectrum has a spread of higher eigenvalues.)

**Solvable \(\mathbb Z_2^3\) product (all eight twists).** Take the tensor product of three Ising transfer matrices with \((K,L)=(0.4,3),(0.5,4),(0.45,3)\); the group \(Z_2^3\) acts by the three commuting spin-flip parities \(P_1,P_2,P_3\). At \(n=2\) the exact sector traces factor as \(Z_e(n)=\prod_{j=1}^3Z_{j,e_j}(n)\) and the eight twisted traces as \(T_k(n)=\prod_j(Z_{j,+}(n)+(-1)^{k_j}Z_{j,-}(n))\). `checks.py` verifies at machine precision:
\[
\tfrac18\sum_kT_k(n)^2=\sum_eZ_e(n)^2=4.03887584\times10^{17},\quad
\Tr A(2n)=2.85624535\times10^{17},\quad
\sum_eZ_e(n)^2-\Tr A(2n)=1.182630\times10^{17}>0,
\]
and the exact split \(b_{\rm full}=b_0+F\) with \(b_{\rm full}=2.271428\), \(b_0=0.258304\), \(F=2.013124\). This is an exact nontrivial all-twist test of Prop. 1.1/1.3 (including a large within-sector variance).

### 3.3 Counterexamples B and C: neutral multiplicity and density near the gap

**`COUNTEREXAMPLE` B (gap + all twists near 1 but E fails).** Take four identical positive transfer operators in the centre-trivial sector with \(S=5\), spectrum \(1\) and \(M\) degenerate excited eigenvalues \(e^{-a\gamma}=e^{-3a}\) (physical gap \(\gamma=3\)), no flux states (so \(r_{i,n}(k)=1\) for all \(k\), \(Q_i=1\)), and \(M\) identical on all four tori. Then
- zero-flux gap \(\gamma=3>S^{-1}\cdot6.9985=1.3997\), so E's necessary zero-flux gap bound holds;
- all 8 twist ratios \(=1\), so E's necessary twist bounds hold trivially;
- at full time \(S=5\), each excited eigenvalue contributes \(e^{-15}=3.0590\times10^{-7}\), so
  \[
  b=2\log(1+Me^{-15})-\log(1+Me^{-30}),\qquad D=15b.
  \tag{3.8}
  \]
  At \(M=1600\): \(b=9.786478\times10^{-4}\), \(D=0.014679717>2/137=0.014598540\). At \(M=1591\): \(D=0.014597164<2/137\); the exact threshold is \(M^*=1591.1501\). For \(M=10^5\), \(D=0.90395\). The half-time trace is \(\Theta=1600e^{-7.5}=0.884935>\Theta^{\max}=0.880171\), so the sharp certificate (2.7) correctly diagnoses the failure. This shows no combination of a uniform gap bound (even stronger than E's necessary bound) and all twist ratios near 1 can replace control of neutral multiplicity/thermal trace.

**`COUNTEREXAMPLE` C (multiplicity at the gap alone is not enough).** With \(S=5,\gamma=3\), take one zero-flux state at the gap and \(N_{\rm hi}\) states at energy \(3.2\) (also centre-trivial, all twists \(=1\)). Then the density at the gap is \(M=1\), but at full time
\[
D=15\Bigl[2\log\bigl(1+e^{-15}+N_{\rm hi}e^{-16}\bigr)-\log\bigl(1+e^{-30}+N_{\rm hi}e^{-32}\bigr)\Bigr].
\tag{3.9}
\]
For \(N_{\rm hi}=10^5\), \(D=0.335729\gg2/137\) (and \(N_{\rm hi}=10^7\) gives \(D=22.62\)); for \(N_{\rm hi}=1\), \(D=1.255\times10^{-5}\). The shorter-time trace at \(t_*=S/2\) is \(\Theta\approx e^{-7.5}+N_{\rm hi}e^{-8}\): for \(N_{\rm hi}=10^5\), \(\Theta\approx33.55\gg\Theta^{\max}\). Thus the thermal trace (or a complete low-energy multiplicity bound) is essential; knowing the gap and the number of states exactly at the gap is not enough.

**Remark 3.3a (status of B/C).** B and C are abstract positive transfer operators with spectra, not claimed to be the Wilson transfer matrix of 4D SU(2). They are valid counterexamples to *logical implications from the listed spectral data*: any proof using only gap + twists (B) or gap + multiplicity-at-gap (C) fails in these models. They can be embedded as a neutral factor tensored with any gauge theory, keeping all Wilson loops unchanged (the product counterexample of `E_WILSON_LOOPS` §4.1.3, specialized here to a zero-flux sector). In the actual Wilson theory the absence of such neutral sectors is a dynamical IR statement, not a consequence of the exact identities.

### 3.4 Counterexample to insufficiency of “zero-flux trace alone” and summary of logical status

The 2D gauge Counterexample A gives an exact solvable model where the zero-flux sector is the purest possible (\(\vartheta_0=0\), gap \(\infty\)) yet E fails through flux degeneracy. B gives an exact spectral model where twists are all 1 and the gap exceeds E's necessary bound, yet E fails through neutral multiplicity. C shows how states just above the gap can evade a gap+multiplicity-at-gap check, emphasizing the thermal trace at a shorter time. Together:

| Proposed condition | Status | Witness |
|---|---|---|
| zero-flux gap + zero thermal trace \(\Rightarrow E\) | false | Counterexample A (2D \(\mathbb Z_2\) gauge) |
| zero-flux gap (above E's threshold) + all twists \(\Rightarrow E\) | false | Counterexample B (\(M=1600\), gap 3, twists 1) |
| gap + multiplicity exactly at gap \(\Rightarrow E\) | false | Counterexample C (dense states at \(3.2\)) |
| zero-flux gap + shorter-time trace incl. all states + flux bound \(\Rightarrow E\) | **true** (sharp) | Theorem 2.3, sharpness Prop. 2.6 |

---

## 4. Can strong-coupling SU(2) or reflection-positivity/chessboard supply the terms at weak coupling?

### 4.1 What must be supplied

Theorem 2.3 needs, uniformly in the cutoff \(N\ge K\) and on all four transverse tori of one **fixed physical** box \(S=\ell_0\):

1. a zero-flux gap \(\gamma_{0,i}\ge\gamma>0\) (physical units; equivalently \(\lambda_{0,1}\le e^{-a\gamma}\));
2. a shorter-time zero-flux thermal trace \(\vartheta_{0,i}(m)\le\Theta<\infty\) at fixed \(t_*=ma<S\);
3. a flux weight \(B_i\le B\) small enough that (2.7) holds (e.g. flux gap \(\Delta_{f,i}\) and multiplicity bound \(M_{f,i}\) with \(B=M_{f,i}e^{-S\Delta_{f,i}}\)).

The sharp necessary/converse direction is different: E implies the zero-flux gap \(\gamma_{0,i}\ge S^{-1}\log(1/q_i)\) and the full trace bounds, but E does **not** imply any shorter-time trace bound at \(t_*<S\) (a Wilson measure could satisfy E with larger \(\Theta_i\) and correspondingly larger actual gaps; `E_GAP_TRACE` §6.2). Thus Theorem 2.3 is a genuine **sufficient** replacement for E, not equivalent to it without extra monotonicity.

### 4.2 Strong-coupling SU(2)

**What strong-coupling theorems actually give (`QUOTE`/`PROVED` in the literature; `PROOF SKETCH WITH GAPS` for explicit thermal terms).** At sufficiently small bare Wilson coupling \(\beta_W\) (fixed lattice spacing), convergent character/high-temperature/polymer expansions and reflection positivity give:

- a positive transfer gap \(\gamma_{\rm lat}(\beta)>0\) in **lattice units**, uniform in volume/torus size, and exponential clustering/area law;
- at fixed \(\beta\) one can take a lattice box with many correlation lengths, so that \(S\gamma=S\gamma_{\rm lat}/a\) is large in lattice units and an E-type defect bound can be obtained. Explicit windows cited in the dossier: SU(2) \(\beta_W\le0.348\) (forest-gauge/plaquette-block expansions), SZZ stochastic/LSI window \(\beta_W<1/12\approx0.0833\), with similar SU(3) values (SZZ \(<3/16=0.1875\)); see `CROSSOVER_DOSSIER` §1.2-1.3, `CUBE_AUDIT` §3.1, `E_GAP_TRACE` §7.
- At fixed strong coupling the zero-flux sector is controlled by twisted partition function cluster expansions; the flux gap is linear in the spatial wrapping length (area law), \(Q_n-1\sim e^{-c n}\), and a large lattice time/box makes all three terms small. Thus strong coupling supplies a **nonempty landing zone** (and would verify Theorem 2.3 there). Explicit quantitative thermal-trace bounds at the required \(t_*=S/2\) are not fully derived in the cited theorems; we label the landing as `PROOF SKETCH WITH GAPS`, not a proved quantitative certificate.

**Why it cannot reach Smith's regime (`PROVED` obstruction).** Along Smith's exact-shooting trajectory, \(\beta_N(h)\ge\frac12h_1\ge e^{20}/2=2.425826\times10^8\) (Wilson convention), whereas the SU(2) strong-coupling windows end around \(\beta_W\le0.348\), a ratio \(\approx7.0\times10^8\) (`checks.out` §6). Strong-coupling expansions are convergent Taylor/polymer expansions about \(\beta=0\) with finite radius (the physical mass gap is nonperturbative \(\sim e^{-c/g_0^2}\), whose series at \(g_0^2=0\) is identically zero). There is no analytic continuation theorem beyond the crossover. Moreover, a **spacing-uniform** lattice-unit gap \(\gamma_{\rm lat}\ge c>0\) along \(a_N\to0\) would force the continuum two-point function to vanish (trivial continuum; `CUBE_AUDIT` Prop. 191/192, `CROSSOVER_DOSSIER` §1.5(1)). The E-required gap at a fixed physical box \(S=n a_N\) is \(a_N\gamma\ge c_i/n\) in lattice units, which tends to \(0\) as \(N\to\infty\); strong-coupling lattice-unit bounds at fixed \(\beta\) give the opposite behavior and cannot be uniform along the continuum tuning. Hence strong-coupling SU(2) verifies the certificate at the wrong coupling regime; it does not prove E.

### 4.3 Reflection positivity and chessboard estimates

**What RP gives (`PROVED`/`QUOTE`).** Wilson lattice measures are reflection positive (Osterwalder-Seiler 1978; Lüscher 1977), so each \(T_i\) is positive self-adjoint compact, positivity improving, with simple Perron vacuum eigenvalue \(1\) and \(1=\lambda_{i,0}>\lambda_{i,1}\ge\cdots>0\); \(T_i^nP_0\) is positive trace class for \(n\ge2\); the twist ratios \(r_{i,n}(k)\) are positive; and all exact identities of §1 hold. RP is the structural foundation of the algebra. It does **not** give uniform-in-\(N\) bounds: RP is satisfied by the massless free Gaussian field on a torus and by the 4D compact \(U(1)\) Coulomb phase (Guth 1980; Fröhlich-Spencer 1982), both with no mass gap, and by critical 2D Ising. A positivity-only proof of (Z-gap)/(Z-trace) would prove a gap for these counterexamples.

**What chessboard/reflection estimates give and why they fail at weak coupling (`PROVED` no-go for method; assessment).** The chessboard estimate (Fröhlich-Israel-Lieb-Simon; Biskup Thm. 5.8; Borgs-Seiler eqs. (2.6)-(2.7)) bounds a product of local block functions by a product of periodized block expectations. For two insertions, the bound is independent of their separation (confirmed in the exact 2D Ising check in `H1_RP_CHESSBOARD` §5.3), so it does not imply exponential decay by itself. Obtaining decay requires a Peierls/contour decomposition into a surface of “bad” blocks and a bound \(\mu(\text{periodized bad config})\le e^{-cN}\); at weak coupling the relevant long-distance correlations are carried by typical small-curvature/smooth fluctuations, not by rare bad blocks, so no such contour input exists. Smith's own chessboard lemma (Lemma 5.39) is used for UV source localization in the existence proof, not for spectral gaps (`E_ROUTES` §3.4(b), B5). Therefore RP + chessboard cannot supply the missing zero-flux gap or short-time thermal trace at weak coupling (nor for SU(2) along \(\beta_N(h)\to\infty\)); they are compatible with a gapless phase.

**Summary table.**

| Tool | Supplies for (0.4) | Cannot supply at weak coupling | Label |
|---|---|---|---|
| Exact all-twist algebra / RP | identities (1.1)-(1.13), positivity, trace class, \(T_i\) structure | no uniform lower bound on \(\gamma_{0,i}\), no uniform \(\Theta_i\) | `PROVED` |
| Strong-coupling SU(2) (OS/SZZ/plaquette) | lattice-unit gap, area law, clustering; landing-zone E-type bound on a large lattice box | fixed small \(\beta_W\le0.348\)/\(<1/12\) vs \(\beta_N(h)\ge e^{20}/2\); no crossover; spacing-uniform gap trivial | `PROOF SKETCH WITH GAPS` / `PROVED` obstruction |
| Reflection positivity alone | positivity & identities, finite-\(N\) gap existence | no uniform gap (massless Gaussian, 4D U(1) Coulomb are RP) | `PROVED` no-go for the method |
| Chessboard estimates | product bounds for local blocks | separation-independent; no Peierls suppression of typical weak-coupling fluctuations; no gap/thermal bound | `PROVED` no-go / assessment |
| Balaban/Smith RG | UV existence, shooting trajectory, Cauchy propagation of a seed | no terminal IR gap/thermal trace; block Dobrushin fails; free block operator spectral radius 1 | `QUOTE` / `PROVED` in references |

---

## 5. Relation to \(E\), sharp gaps, and what remains open

### 5.1 Logical map

```
Exact all-twist identities (Prop. 1.1-1.2)
        |
        +-- D_N <= 2/137  ==>  q_i <= q_i=f^{-1}(2/(137 w_i))  ==>  sharp flux weight, twists, gaps, theta0 (Cor. 1.3)
        |
        +-- Neutral/flux split D_N = D_0 + F  (Prop. 1.1(f))
                 ^
                 |
(Z-gap gamma0,i) + (Z-trace Theta_i at t_*<S) + (F-bound B_i)
                 |
                 v  Theorem 2.3 (sharp convex LP A_i^*)
        sum_i w_i [log(1+A_i^*) + log(1+B_i)] <= 1/137  ==>  E   [uniform in N]
                 |
                 v  Smith Lemma 10.75/Prop. 10.76
        dyadic uniform gap + thermal condition ==> Hypothesis 10.16 ==> mass gap (conditional on continuum/existence)
```

### 5.2 What this note settles vs. leaves open

**Settled (`PROVED`):**
- Exact all-twist Walsh/Parseval/variance/telescoping identities on the four tori; exact defect identity (1.7)-(1.8) with variance term.
- Sharp all-twist constants (Cor. 1.3) and the exact sufficient zero-flux gap + low-lying multiplicity + thermal trace + flux certificate (Theorem 2.3), including low-lying multiplicity form (Cor. 2.5) and sharpness (Prop. 2.6).
- Verification on solvable 2D \(\mathbb Z_2\) gauge and 2D Ising transfer matrices (exact enumeration + Jacobi spectra); solvable \(\mathbb Z_2^3\) product all-eight-twist check.
- Solvable counterexample A (zero-flux perfect, flux fails) and explicit spectral counterexamples B/C (gap + twists without multiplicity, and gap + gap-only multiplicity without thermal trace).
- Assessment: strong-coupling SU(2) and RP/chessboard cannot supply the required weak-coupling terms; the exact obstruction (coupling-window ratio, massless Gaussian/U(1) RP counterexamples, separation-independent chessboard) is recalled and tested.

**Open (`CONJECTURE`/`OPEN`):**
- Proving (Z-gap), (Z-trace), (F-bound) uniformly in \(N\ge K\) at one fixed physical box along \(\beta_N(h)\to\infty\) for SU(2) Wilson theory. This is the crossover/IR problem; it is essentially the missing input of Smith's seed (Remark 10.83) in the precise variables of this note.
- Whether any alternative spectral certificate not using a shorter-time trace (e.g. direct purity control at time \(S\), or a different monotonicity/transfer argument) can imply E; nothing here rules that out, but E alone does not control shorter-time traces, and gap+twists alone fail (B).
- Extending the solvable Ising/gauge checks from 2D toy transfer matrices to a 4D model with nonabelian centre; the exact identities are dimension-independent, but the gauge dynamics in §4 remains open.

---

## 6. Reproduction and checks (`checks.py` → `checks.out`)

Run in this directory:
```bash
python3 checks.py > checks.out
```
The script uses only the Python standard library (`math`, `random`; no third-party packages), completes in ~1.5 s, and performs:

1. **Sharp constants** (`§1`): solves \(f(q_i)=2/(137w_i)\) by bisection, prints \(q_i,\varepsilon_i,p_{i,0},r_{\min},S\Delta_0\), and the corrected \(S\Delta_{\rm flux}\) (universal \(m=1\) bound \(\log(1/q_i)\) and conditional 3-fold orbit bound \(\log(3/q_i)\)); asserts \(f(q_*)=1/548\), \(p_0=1/(1+q_*)\), and \(r_{\min}=\sqrt{2e^{-1/548}-1}\). Values match `E_WILSON_LOOPS` except for the corrected factor-7 flux gap (Remark 1.3a), and improve the crude \(Q\)-bound by factor 2.
2. **Random positive block operators on \(\mathbb Z_2^3\)** (`§2`): 2000 trials; checks Walsh inversion (max error \(6.7\times10^{-16}\)), Parseval \(\frac18\sum_kT_k^2=\sum_eZ_e^2\) (max error \(1.1\times10^{-14}\)), exact variance identity \((1/8)\sum_kT_k^2-\Tr A^2=\sum_e[(Z_e)^2-\Tr A_e^2]\ge0\), \(b_{\rm full}\ge b_{\rm twist}\), and \(b_{\rm full}\ge f(q)\).
3. **Solvable 2D \(\mathbb Z_2\) gauge** (`§3`): direct enumeration of all link configurations for \((L,M)=(3,2),(3,3)\) vs exact formula (3.1)/(transfer trace), relative errors \(\le2.2\times10^{-12}\); exact all-twist ratios; Counterexample A table; exact vs sufficient \(x\)-thresholds (\(4.912619\) vs \(4.916329\), loss \(3.7\times10^{-3}\)).
4. **Solvable 2D Ising** (`§4`): exact enumeration of \(2^{LM}\) spins vs transfer traces for all four boundary signs \((s_x,s_t)\) at \(L=M=3,K=0.4\) (rel. errors \(<3\times10^{-15}\)); Jacobi spectra of \(T|_{P=\pm1}\) for \(L=3,4\), \(K=0.3,0.4,0.5\), verifying actual \(\vartheta_0(n)\le A^*\) and \(b_{0,\rm actual}\le2\log(1+A^*)\); product of three Ising factors at \(n=2\) verifying all eight twists and the exact neutral/flux split to machine precision.
5. **Sharp LP bound** (`§5`): 5000 random spectra with cap \(u\) and budget \(\Theta\) verifying \(\sum z_j^k\le A^*(\Theta,u,k)\) (max excess \(0.0\)); exact saturation construction; Smith illustration \(S=5,t_*=2.5,\gamma=3,\Theta=0.87\) gives \(A^*=4.8118246\times10^{-4}\), \(D\le0.0144320<2/137\), \(\Theta_{\rm threshold}=0.8801713\); Counterexample B table and exact threshold \(M^*=1591.1501\) (at \(M=1600\), \(D=0.01467972>2/137\), half-time trace \(0.884935\)); Counterexample C table (\(N_{\rm hi}=10^5\) gives \(D=0.335729\)).
6. **Strong-coupling constants** (`§6`): prints \(\beta_N(h)\ge e^{20}/2=2.425826\times10^8\), SU(2) edge \(0.348\), ratio \(6.97\times10^8\), and the four E-required gap coefficients \(6.9985,\ 6.3044,\ 5.6095,\ 4.9126\).

All assertions in `checks.py` passed (`EXIT:0`); see `checks.out` for the full transcript.

---

*End of ZERO_FLUX_TRACE.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
