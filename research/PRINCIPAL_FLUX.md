# PRINCIPAL_FLUX - Exact principal-box flux splitting, center-vortex/twist-ratio bounds, and no-go for twist-only FVC attacks at \(\beta_{\rm eff}=O(1)\)

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved items marked **OPEN**.

---

## 0. Verdict at a glance

1. **Exact finite-volume principal-box flux-split/all-twist identity (`PROVED` finite \(N\); `PROVED-CONDITIONAL` in the continuum).** For the normalized Wilson transfer operator \(R_{N,s}\) at fixed principal box \(s\), with centre sectors \(e\in K=\mathbb Z_2^3\),
   \[
   X_N(s)=\log Z_N=\log(1+z_N)+\log(1+q_N)
   =\log(1+z_N)+\log\frac{8}{\sum_{k\in K}r_{N,k}},\qquad
   q_N:=\frac{\varphi_N}{1+z_N}=\frac{8}{\sum_k r_{N,k}}-1 .
   \tag{0.1}
   \]
   Hence \((B^\circ)\) at box \(s\), \(X_N(s)\le c:=1/8192\), is **exactly**
   \[
   (1+z_N)(1+q_N)\le 1+\delta,\qquad \delta:=e^{c}-1=1.2207776338\times10^{-4},
   \tag{0.2}
   \]
   equivalently \((1+z_N)\,8/\sum_k r_{N,k}\le e^c\). There is no purity/\(O(\theta^2)\) slack in this one-box formula. Under sector-resolved principal convergence (P\(_{\rm sec}\)) the same identities hold with continuum \(z(s),q(s),r_k(s)\).

2. **Exact twist-budget and center-vortex bounds (`PROVED`; sharp in the uniform-twist class).** Put \(d_k:=1-r_k\ge0\) and \(F_k:=-\log r_k\ge0\) (the vortex-sheet free energy). Exact Fourier identities are
   \[
   \sum_{k\ne0}d_k=\frac{8q}{1+q}=8(1-p_0),\qquad
   \sum_{j=1}^3 d_{k_j}=2\sum_{e\ne0}|e|\,p_e
   \tag{0.3}
   \]
   for the three axial twists. Under \((B^\circ)\):
   \[
   r_k\ge \frac{1-\delta}{1+\delta}=0.999755874276,\qquad
   F_k\le\log\frac{1+\delta}{1-\delta}=2.44155528\times10^{-4},\qquad
   \sum_{k\ne0}d_k\le\frac{8\delta}{1+\delta}=9.76502898\times10^{-4}.
   \tag{0.4}
   \]
   If the zero-flux trace is bounded by \(z(s)\le A\le\delta\), uniform twist bounds are sufficient and sharp in their class:
   \[
   \boxed{\begin{aligned}
   &\text{all seven }k\ne0: &&r_k\ge r_7(A):=\frac{7-\delta+8A}{7(1+\delta)},\\
   &\text{three independent twists}: &&r_{k_j}\ge r_3(A):=\frac{3+\delta+2A}{3(1+\delta)} .
   \end{aligned}}
   \tag{0.5}
   \]
   At \(A=0\): \(r_7=0.9998604996\) (\(F_k\le1.3951\times10^{-4}\)); \(r_3=0.9999186248\) (\(F_k\le8.1379\times10^{-5}\)). In vortex variables \(F_7\le\log[7(1+\delta)/(7+8A-\delta)]\), \(F_3\le\log[3(1+\delta)/(3+2A+\delta)]\). One or two twists never suffice: sectors in the common kernel are invisible.

3. **Exact principal-box thermal/flux FVC certificate (`PROVED`).** Let \(t_*<s\), \(k=s/t_*>1\), zero-flux gap \(m_0\), shorter-time zero-flux trace \(z(t_*)\le\Theta\), \(u:=e^{-t_*m_0}\), \(M:=\lfloor\Theta/u\rfloor\), \(r:=\Theta-Mu\), and
   \[
   A^*:=M u^k+r^k .
   \tag{0.6}
   \]
   Then \(z(s)\le A^*\) (sharp convex LP; \(A^*\le\Theta e^{-(s-t_*)m_0}\)). If in addition the nonzero-flux gap is \(\Delta_f\) and the flux trace at \(t_f<s\) is \(\Phi(t_f)\le\Phi_{\rm ref}\), then \(\Phi(s)\le B:=\Phi_{\rm ref}e^{-(s-t_f)\Delta_f}\), and
   \[
   \boxed{\ A^*+B\le\delta\quad\Longrightarrow\quad (B^\circ)\text{ at }s\ } \tag{0.7}
   \]
   (sharper than the multiplicative form \((1+A^*)(1+B)\le1+\delta\)). If flux control is instead by the twist ratio, use \(q(s)\le q^*\) and the exact split condition
   \[
   (1+A^*)(1+q^*)\le1+\delta . \tag{0.8}
   \]
   In finite \(N\), use \(s=s_N\); under (P\(_{\rm sec}\)) the continuum version follows. Equations (0.3)-(0.8) are the principal-box form of the flux/twist half of FVC.

4. **Four-torus FVC dictionary and correction (`QUOTE`/`PROVED`).** On the four physical transverse tori \(\mathbb T_i(\ell_0)\) the finite-\(N\) FVC identity is \(D_N=\sum_i w_i b_i\), \(w_i=2^{3-i}\), and FVC Thm. 2.2 gives the exact sufficient condition \(\sum_i w_i2\log(1+X_i)\le2/137\), with \(X_i=z_i^*+\phi_i^*\) (flux version) or \(X_i=(1+z_i^*)(1+q_i^*)-1\) (twist version, \(q_i^*=7\delta_i/(8-7\delta_i)\)). Under sector-resolved (P) the same holds for the limiting traces. The factor-7 global flux-gap consequence \(\ell_0\Delta_{\rm flux}\ge\log(7/t_i)\) printed in older notes is **not used**; the valid forms are \(\ell_0\Delta_{i,k}\ge\log(G_{i,k}/t_i)\) (twist-odd minimum with \(G_{i,k}\) states at that energy) and \(\ell_0\Delta_{\rm flux}\ge\log(G_{\rm flux}/t_i)\) (only states at the actual minimum), as in `ZERO_FLUX_TRACE` Rem. 1.3a and `RESULTS.md` errata.

5. **No-go for a purely center-vortex/twist-ratio attack at \(\beta_{\rm eff}=O(1)\) (`PROVED` algebra + `COUNTEREXAMPLE` in the positive-sector finite-volume class; actual Wilson `OPEN`).**
   - Twist data alone, even all seven \(r_k=1\) (\(F_k=0\)), do not imply \((B^\circ)\): add one neutral excitation of weight \(2\delta\) (or multiplicity three at dimensionless gap \(10>9.0109\)): \(X>c\).
   - One or two twists are blind to nonzero flux in their common kernel: flux with multiplicity three at gap \(10>9.0109\) in \(e=(0,1,0)\) keeps \(r_{(1,0,0)}=1\) while \(X>c\). At least three linearly independent twists are required.
   - Neutral gap/trace alone does not imply \((B^\circ)\): flux weight \(3e^{-10}>\delta\) gives \(X>c\) with \(z=0\).
   - Both gaps above the necessary bound \(9.0109/s\) plus perfect twists do not imply \((B^\circ)\): three neutral states at gap \(10/s\) give \(z=3e^{-10}>\delta\), all twists \(=1\), yet \(X>c\). Shorter-time thermal/multiplicity control is independent and indispensable.
   These are exact finite-volume spectral counterexamples (positive centre-sector blocks), **not** counterexamples to actual 4D SU(2) Wilson. They prove that no implication from the listed center-vortex/twist/gap data to \((B^\circ)\) or FVC exists without the missing neutral thermal-trace input.

6. **Solvable checks (`PROVED` formulas / `NUMERICAL`).** In the principal aspect \(2s\times s\), 2D \(\mathbb Z_2\) and 2D SU(2) heat-kernel gauge both cross \(c\) at \(s=2.1225989/\sqrt{\sigma}\) (the two thresholds differ by \(3.5\times10^{-8}\)); for 2D \(\mathbb Z_2\) the exact twist at threshold equals \((1-\delta)/(1+\delta)\). Exact \(2+1\)D \(\mathbb Z_2\) transfer matrices (M=4 analog) verify (0.1)-(0.3) to \(<10^{-11}\); confined \(\beta=0.2\) passes at all \(n\), deconfined \(\beta=1.5\) has \(X(16)=1.23\) (2×2), fails twist control, and is driven by flux degeneracy. All numbers are in `checks.log`.

7. **What is proved for actual Wilson at \(\beta_{\rm eff}=O(1)\): nothing new; status `OPEN`.** The exact finite-\(N\) identities and conditional continuum criterion hold at every \(s\) (in particular at the crossover \(\beta_{\rm eff}=O(1)\)), but no available theorem supplies \(m_0,\Theta,\Delta_f,\Phi_{\rm ref}\) or the twist bounds uniformly along \(\beta_N\to\infty\). The weak-coupling branch is obstructed in the reduced model by free gluons \(X_{\rm free}=2.9541\gg c\); strong-coupling/polymer expansions are at small bare \(\beta_W\), not along the tuning; there is no 4D nonabelian Peierls/domain-wall theorem; the constant-mode rotor EFT is uncontrolled at \(\beta_{\rm eff}=O(1)\). No actual 4D SU(2) principal-box counterexample is claimed, and no a candidate result breakthrough is claimed.

---

## 1. Principal finite-volume data and exact flux-split identity

### 1.1 Normalized principal-box transfer data

Use the principal scaling of `PRINCIPAL_BOX_ATTACK` (`QUOTE`): fix \(s>0\), lattice spacing \(a_N=1/N\), spatial lattice side \(2Ns\) (physical \((2s)^3\)), time \(T_N=\lfloor Ns\rfloor\) (physical \(s_N:=T_N/N=s+O(1/N)\)), and tune \(\beta_N\to\infty\) by \(\ell(\beta_N)=\log N+C(h)+o(1)\). Then
\[
\beta_{\rm eff}(s):=c_1(\ell(\beta_N)-\log(Ns))=c_1(C(h)-\log s)+o(1)=O(1),\qquad c_1=\frac{11}{3\pi^2}.
\tag{1.1}
\]
Let \(T_{(2T_N)^3}(\beta_N)\) be the positive Wilson transfer operator, \(R_{N,s}:=T/\|T\|\), with eigenvalues \(1=r_0>r_1\ge\cdots\ge0\) and physical energies \(E_j^{(N,s)}:=-N\log r_j\ge0\). Exactly (`PROVED`),
\[
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}
=\log\!\Bigl(1+\sum_{j\ge1}e^{-s_NE_j^{(N,s)}}\Bigr).
\tag{1.2}
\]
Let \(C_k\) (\(k\in K=\mathbb Z_2^3\)) be the commuting centre-twist unitaries and \(\Pi_e=8^{-1}\sum_k\chi_e(k)C_k\) the electric-flux projections, \(\chi_e(k)=(-1)^{e\cdot k}\). Put
\[
Z_{e,N}:=\operatorname{Tr}\!\bigl(\Pi_eR_{N,s}^{T_N}\bigr)\ge0,\qquad
Z_N:=\sum_eZ_{e,N},\qquad
z_N:=Z_{0,N}-1\ge0,\qquad
\varphi_N:=\sum_{e\ne0}Z_{e,N}\ge0,
\]
\[
q_N:=\frac{\varphi_N}{Z_{0,N}}\ge0,\qquad
p_{e,N}:=\frac{Z_{e,N}}{Z_N},\qquad
r_{N,k}:=\frac{\operatorname{Tr}(C_kR_{N,s}^{T_N})}{Z_N}=\sum_e\chi_e(k)p_{e,N}.
\tag{1.3}
\]
Positivity \(r_{N,k}>0\) uses reflection positivity/strict positivity of the Wilson transfer kernel (`QUOTE` Smith Lemma 4.39, `ZERO_FLUX_TRACE` Prop. 1.1(b)); \(r_{N,0}=1\).

### 1.2 Exact one-box theorem (`PROVED` finite \(N\))

**Theorem 1.1 (exact flux-split and all-twist form of \((B^\circ)\)).** For every finite \(N\) at the pinned principal box \(s_N\):
\[
X_N(s)=\log Z_N=\log(1+z_N)+\log(1+q_N),\qquad
\Phi_N:=Z_N-1=z_N+(1+z_N)q_N,
\tag{1.4}
\]
\[
p_{0,N}=\frac1{1+q_N}=\frac18\sum_{k\in K}r_{N,k},\qquad
q_N=\frac{8}{\sum_{k\in K}r_{N,k}}-1,\qquad
Z_N=(1+z_N)\frac{8}{\sum_k r_{N,k}}.
\tag{1.5}
\]
Consequently
\[
(B^\circ)\text{ at }s_N
\iff X_N(s)\le c
\iff (1+z_N)(1+q_N)\le e^c=1+\delta
\iff (1+z_N)\frac{8}{\sum_k r_{N,k}}\le e^c.
\tag{1.6}
\]
Equivalently \(z_N+q_N+z_Nq_N\le\delta\).

*Proof.* \(Z_{0,N}=1+z_N\), \(\varphi_N=(1+z_N)q_N\), and \(Z_N=Z_{0,N}+\varphi_N\). Fourier inversion gives \(r_{N,k}=\sum_e\chi_e(k)p_{e,N}\), and \(\sum_k\chi_e(k)=8\mathbf 1_{e=0}\); hence \(\sum_k r_{N,k}=8p_{0,N}=8Z_{0,N}/Z_N\). Rearranging gives (1.5), and (1.6) is \(e^c=1+\delta\). \(\square\)

**Conditional continuum reading (`PROVED-CONDITIONAL` on sector-resolved (P)).** Assume for the fixed box \(s\) that the sector-resolved spectra converge, \(E_{e,j}^{(N,s)}\to E_{e,j}(s)\) for every \(e,j\), with no escaping trace at fixed reference time (the natural sector refinement of (P) in `PRINCIPAL_BOX_ATTACK`; equivalently a sector version of `(FV-LIM)` in report). Then \(Z_{e,N}\to Z_e(s):=\sum_j e^{-sE_{e,j}(s)}\), \(z_N\to z(s):=Z_0(s)-1\), \(q_N\to q(s):=\varphi(s)/Z_0(s)\), \(r_{N,k}\to r_k(s)\), and
\[
X_{\rm cont}(s)=\log Z(s)=\log(1+z(s))+\log(1+q(s)),\qquad
q(s)=\frac{8}{\sum_k r_k(s)}-1.
\tag{1.7}
\]
Thus \((B^\circ)\) at the limiting box is exactly \((1+z(s))(1+q(s))\le1+\delta\). (P\(_{\rm sec}\)) is **OPEN** for actual 4D SU(2) Wilson; see `PRINCIPAL_BOX_ATTACK` §1.2.

**Remark 1.1a (no purity slack).** Smith's defect \(b_i\) and its purity inequality \(b_i\ge-\log R_{2,i}\) concern the two-time four-torus telescoping. In the principal one-box ratio (1.6) only the first moment \(\sum_k r_{N,k}\) enters; the all-seven twists plus \(z_N\) therefore determine \(X_N\) **exactly**, with no \(O(\theta^2)\) loss. What is lost is only the independent neutral input \(z_N\).

---

## 2. Center-vortex free energies and exact twist-budget bounds

Write \(d_{N,k}:=1-r_{N,k}\ge0\), \(S_{N,k}:=\sum_{e:\chi_e(k)=-1}Z_{e,N}\), and \(F_{N,k}:=-\log r_{N,k}\ge0\). In the Euclidean box, \(r_{N,k}\) is Smith's 't Hooft partition ratio \(Z_n(\mathbb T;k)/Z_n(\mathbb T;0)\) (`QUOTE` `ZERO_FLUX_TRACE` Prop. 1.1(c)), so \(F_{N,k}\) is the center-vortex (twist-sheet) free energy.

### 2.1 Exact Fourier identities (`PROVED`)

From \(d_{N,k}=2S_{N,k}/Z_N\):
\[
\sum_{k\ne0}d_{N,k}=\frac{8\varphi_N}{Z_N}=8(1-p_{0,N})=\frac{8q_N}{1+q_N},
\tag{2.1}
\]
\[
\sum_{j=1}^3 d_{N,k_j}=\frac{2}{Z_N}\sum_{e\ne0}|e|\,Z_{e,N}
=2\sum_{e\ne0}|e|\,p_{e,N}\qquad(k_j\ \text{the three axial twists}),
\tag{2.2}
\]
where \(|e|\in\{1,2,3\}\) is Hamming weight. The three-twist sum is exact; a single twist only tests the four odd sectors \(\chi_e(k)=-1\) and is blind to the four even sectors in \(\ker\chi_k\setminus\{0\}\).

### 2.2 Necessary bounds under \((B^\circ)\) (`PROVED`)

Assume (1.6), so \(\varphi_N\le\delta-z_N\) and \(Z_N=1+z_N+\varphi_N\le1+\delta\). Since \(\varphi_N/Z_N\le(\delta-z_N)/(1+\delta)\) and each \(S_{N,k}\le\varphi_N\),
\[
d_{N,k}\le 2(1-p_{0,N})\le\frac{2(\delta-z_N)}{1+\delta}\le\frac{2\delta}{1+\delta},
\tag{2.3}
\]
which gives the first two inequalities of (0.4); summing (2.1) gives the third. In vortex variables these are \(F_{N,k}\le\log[(1+\delta)/(1-\delta)]=2.441555\times10^{-4}\) and \(\sum_{k\ne0}(1-e^{-F_{N,k}})\le8\delta/(1+\delta)\). These are only necessary: the uniform sufficient thresholds in (0.5) are stricter at \(A=0\) (\(r_3>r_7>r_{\rm nec}\)).

### 2.3 Sharp sufficient twist-budget theorem (`PROVED`)

**Theorem 2.1.** Suppose at one finite \(N\) (or in the continuum under (P\(_{\rm sec}\))) that \(z(s)\le A\) with \(0\le A\le\delta\). Let \(q_{\rm allow}:=(\delta-A)/(1+A)\). Then each of the following implies \((B^\circ)\):
1. (all seven twists) \(r_k\ge r_7(A)=\dfrac{7-\delta+8A}{7(1+\delta)}\) for all \(k\ne0\);
2. (three linearly independent twists, in particular the axial triple) \(r_{k_j}\ge r_3(A)=\dfrac{3+\delta+2A}{3(1+\delta)}\) for \(j=1,2,3\).

In vortex-free-energy form the same hypotheses are \(F_k\le\log[7(1+\delta)/(7+8A-\delta)]\) and \(F_{k_j}\le\log[3(1+\delta)/(3+2A+\delta)]\), respectively.

*Proof.* For (1), all-seven bounds give \(\sum_{k\ne0}d_k\le7(1-r_7)\). By (2.1), \(q\le7(1-r_7)/(1+7r_7)\). The inequality \(7(1-r)/(1+7r)\le q_{\rm allow}\) is equivalent to \(r\ge(7-q_{\rm allow})/[7(1+q_{\rm allow})]=r_7(A)\). For (2), by (2.2) and \(|e|\ge1\),
\[
2(1-p_0)=2\sum_{e\ne0}p_e\le\sum_{j=1}^3d_{k_j}\le3(1-r_3),
\]
so \(1-p_0\le\frac32(1-r_3)\) and \(q\le\frac{3(1-r_3)}{3r_3-1}\). Requiring this \(\le q_{\rm allow}\) gives \(r_3\ge(3+q_{\rm allow})/[3(1+q_{\rm allow})]=r_3(A)\). In both cases \(z\le A\) and \(q\le q_{\rm allow}\) imply \((1+z)(1+q)\le(1+A)(1+q_{\rm allow})=1+\delta\). The vortex formulas follow by \(r=e^{-F}\). \(\square\)

**Sharpness (`PROVED` in the uniform-bound class).** (1) Put neutral trace \(z=A\) and equal flux weights \(p_e=(1-p_0)/7\) on all seven \(e\ne0\); then all seven \(r_k\) are equal. Solving \(q=q_{\rm allow}\) gives exactly \(r_k=r_7(A)\), so any smaller uniform bound fails. (2) Put neutral trace \(z=A\) and equal flux weights on the three weight-one sectors \(e=(1,0,0),(0,1,0),(0,0,1)\); then the three axial \(r_{k_j}\) are equal and solving \(q=q_{\rm allow}\) gives \(r_{k_j}=r_3(A)\). Thus both thresholds are exact in their stated data class. For arbitrary three linearly independent twists the same proof holds after a \(\mathrm{GL}(3,\mathbb F_2)\) relabelling (every nonzero \(e\) has \(n_-(e)\in\{1,2,3\}\), and weight-\(1\) elements exist).

**No finite bound from one or two twists (`PROVED`).** If a set \(S\) of twists does not span \(\mathbb Z_2^3\), choose \(0\ne e\in S^\perp\). Putting arbitrary flux weight in sector \(e\) leaves \(r_k=1\) for all \(k\in S\) while \(q\) is arbitrarily large. Thus no implication from \(\le2\) twists to \((B^\circ)\) exists at any neutral trace. Three linearly independent twists are minimal; all seven give the weaker uniform sufficient threshold (larger allowed single-twist deviation) because they use the exact deficit budget (2.1).

**Numerical table (from `checks.log` §1).**

| \(A\) | \(q_{\rm allow}\) | \(r_7(A)\) (all 7) | \(r_3(A)\) (3 axial) | \(F_7\) | \(F_3\) |
|---:|---:|---:|---:|---:|---:|
| \(0\) | \(1.220778\times10^{-4}\) | 0.9998604996 | 0.9999186248 | \(1.3951\times10^{-4}\) | \(8.1379\times10^{-5}\) |
| \(\delta/4\) | \(9.155553\times10^{-5}\) | 0.9998953747 | 0.9999389686 | \(1.0463\times10^{-4}\) | \(6.1033\times10^{-5}\) |
| \(\delta/2\) | \(6.103516\times10^{-5}\) | 0.9999302498 | 0.9999593124 | \(6.9753\times10^{-5}\) | \(4.0688\times10^{-5}\) |
| \(3\delta/4\) | \(3.051665\times10^{-5}\) | 0.9999651249 | 0.9999796562 | \(3.4876\times10^{-5}\) | \(2.0344\times10^{-5}\) |
| \(\delta\) | \(0\) | \(1\) | \(1\) | \(0\) | \(0\) |

The exact necessary single-twist threshold is \(r_{\rm nec}=0.9997558743<r_7(0)<r_3(0)\); the rough \(1-2\delta=0.9997558445\) printed in `PRINCIPAL_BOX_ATTACK` (1.17) is slightly weaker than the exact \((1-\delta)/(1+\delta)\).

---

## 3. Exact principal-box FVC via zero-flux gap + thermal traces + flux/twist control

### 3.1 Sharp zero-flux convex bound (`PROVED`; `ZERO_FLUX_TRACE` Lemma 2.1)

Fix a principal box \(s\) and reference time \(t_*\in(0,s)\); set \(k:=s/t_*>1\). Assume the zero-flux gap is \(m_0>0\), i.e. \(E_{0,j}\ge m_0\) for all \(j\ge1\), and the shorter-time zero-flux trace obeys \(z(t_*)=\sum_{j\ge1}e^{-t_*E_{0,j}}\le\Theta\). Put \(u:=e^{-t_*m_0}\in(0,1)\), \(M:=\lfloor\Theta/u\rfloor\), \(r:=\Theta-Mu\in[0,u)\), and
\[
A^*(\Theta,u,k):=M u^k+r^k .
\tag{3.1}
\]
Then \(z(s)=\sum_{j\ge1}(e^{-t_*E_{0,j}})^k\le A^*\). This is sharp: \(M\) copies of \(u\) and one copy of \(r\) attain equality. Also \(A^*\le\Theta u^{k-1}=\Theta e^{-(s-t_*)m_0}\) (the linearized Smith form), with strict improvement when \(\Theta/u\notin\mathbb Z\) or \(\Theta<u\); at \((s,m_0,t_*)=(1,10,0.5)\), the exact LP threshold \(\Theta_{\max}=0.01906856\) is \(5.25\%\) above the linearized \(\delta/u=0.01811795\) (`checks.log` §3).

### 3.2 Flux-gap/thermal bound (`PROVED`)

Assume all nonzero-flux states have \(E_{e,j}\ge\Delta_f>0\) (\(e\ne0\)), and at a reference time \(t_f\in(0,s)\) the nonzero-flux trace obeys
\[
\Phi(t_f):=\sum_{e\ne0}\sum_j e^{-t_fE_{e,j}}\le\Phi_{\rm ref}.
\tag{3.2}
\]
Then
\[
\Phi(s)=\sum_{e\ne0,j}e^{-(s-t_f)E_{e,j}}e^{-t_fE_{e,j}}
\le e^{-(s-t_f)\Delta_f}\Phi_{\rm ref}=:B.
\tag{3.3}
\]
If instead only a finite multiplicity \(G_{\rm flux}\) at the minimum energy \(\Delta_f\) is available (and no excited-flux thermal bound), (3.3) is **not** available: excited flux states above the gap can carry arbitrarily large trace. The required input is a flux thermal trace at \(t_f<s\) (or an equivalent cumulant/density bound).

### 3.3 Principal-box flux-split/FVC theorem (`PROVED`)

**Theorem 3.1.** At one finite \(N\) (with \(s=s_N\)) and reference times \(t_*,t_f\in(0,s)\), assume:
- (G0) zero-flux gap \(m_0>0\);
- (T0) \(z(t_*)\le\Theta\);
- (F0) either (flux version) nonzero-flux gap \(\Delta_f>0\) and \(\Phi(t_f)\le\Phi_{\rm ref}\), or (twist version) \(q(s)\le q^*\).

Let \(A^*=A^*(\Theta,e^{-t_*m_0},s/t_*)\), \(B=\Phi_{\rm ref}e^{-(s-t_f)\Delta_f}\). Then:
\[
\text{(flux version)}\quad A^*+B\le\delta\ \Longrightarrow\ (B^\circ)\text{ at }s,
\tag{3.4}
\]
\[
\text{(twist version)}\quad (1+A^*)(1+q^*)\le1+\delta\ \Longrightarrow\ (B^\circ)\text{ at }s.
\tag{3.5}
\]
The same implication holds uniformly for all \(N\ge K\) if the same \((s,m_0,\Theta,\Delta_f,t_f,\Phi_{\rm ref})\) (or \(q^*\)) work for all \(N\ge K\). Under (P\(_{\rm sec}\)), taking \(N\to\infty\) at fixed physical quantities gives the continuum condition. For the twist version, \(q^*\) can be taken from (0.3)-(2.3) using all seven or three independent twists at the **full time \(s\)**, with neutral trace bound \(A^*\) (replace \(A\) in (0.5) by \(A^*\)).

*Proof.* \(z(s)\le A^*\) by §3.1 and \(\varphi(s)\le B\) by §3.2, so \(Z_N=1+z(s)+\varphi(s)\le1+A^*+B\); if \(A^*+B\le\delta\), then \(Z_N\le1+\delta=e^c\), which is \((B^\circ)\) by (1.6). In the twist version, \(q(s)\le q^*\) and \(z(s)\le A^*\) give \(Z_N=(1+z)(1+q)\le(1+A^*)(1+q^*)\le1+\delta\). \(\square\)

**Sharpness in the scalar data class (`PROVED`).** The zero-flux extremal spectrum \(M\) copies of \(u\) plus \(r\) saturates \(z(s)=A^*\). Place flux spectral weight at energy exactly \(\Delta_f\) with total reference trace \(\Phi_{\rm ref}\); then \(\Phi(s)=B\). Thus if \(A^*+B>\delta\), this admissible positive-sector spectrum violates \((B^\circ)\). Likewise for the twist version, equal flux weights give \(q=q^*\), so a neutral extremal spectrum with \(z=A^*\) violates \((B^\circ)\) exactly when \((1+A^*)(1+q^*)>1+\delta\). Hence (3.4)-(3.5) cannot be improved from the separate scalar data \((m_0,\Theta,\Delta_f,\Phi_{\rm ref})\) or \((A^*,q^*)\).

**Comparison with `PRINCIPAL_BOX_ATTACK` necessary conditions.** Under \((B^\circ)\) at box \(s\), \(\varphi(s)\le\delta\) gives \(s\Delta_f\ge\log(1/\delta)=9.0108523\) for the universal lightest-flux gap (each flux state weight \(\le\varphi\), so the minimum energy satisfies \(e^{-sE_{\min}}\le\delta\)); with \(G_{\rm flux}\) states at the minimum, \(s\Delta_f\ge\log(G_{\rm flux}/\delta)\). Similarly \(s\Delta_0\ge\log(1/\delta)\) (or \(\log(G_0/\delta)\) with ground multiplicity). Equation (3.4) shows the quantitative converse requires the thermal trace, not only these gaps.

---

## 4. Four-torus FVC dictionary, twist/flux split, and correction ledger

### 4.1 Finite-\(N\) FVC (`QUOTE`/`PROVED`; `FVC_THEOREM` §1-2)

On the four tori \(\mathbb T_i(\ell_0)\) with \(i\) sides \(2\ell_0\) and \(3-i\) sides \(\ell_0\) (\(i=0,1,2,3\), weights \(w_i=2^{3-i}\)), define finite-\(N\) sector traces \(Z_{i,e,N}(t)=\operatorname{Tr}(\Pi_{i,e}T_i^{t/a_N}P_{0,i})\), \(z_{i,N}=Z_{i,0,N}-1\), \(\varphi_{i,N}=\sum_{e\ne0}Z_{i,e,N}\), \(q_{i,N}=\varphi_{i,N}/(1+z_{i,N})\), \(r_{i,N,k}=\sum_e\chi_e(k)p_{i,e,N}\), and
\[
D_N(h;\ell_0)=\sum_{i=0}^3w_i\,b_{i,N},\qquad
b_{i,N}:=2\log(1+\theta_{i,N}(\ell_0))-\log(1+\theta_{i,N}(2\ell_0))\ge0,
\tag{4.1}
\]
with \(\theta_{i,N}=z_{i,N}+\varphi_{i,N}\). Then Smith's \(E\) on \(\ell_0\) is exactly \(D_N(h;\ell_0)\le D_*:=2/137\) for all \(N\ge K\) (`PROVED` finite-\(N\) telescoping identity; `QUOTE` Smith Prop. 4.36).

The exact sufficient FVC criterion (`PROVED`, `FVC_THEOREM` Thm. 2.2) is: if for each \(i\), on all \(N\ge K\), there are reference times \(t_{0,i},t_{f,i}\in[0,\ell_0]\) and numbers \(m_i,\Theta_i,\Delta_i,\Phi_i\ge0\) with
\[
\Delta_{0,i}\ge m_i,\quad z_{i,N}(t_{0,i})\le\Theta_i,\quad
\Delta_{\rm flux,i}\ge\Delta_i,\quad \varphi_{i,N}(t_{f,i})\le\Phi_i,
\]
then set \(z_i^*=\Theta_ie^{-m_i(\ell_0-t_{0,i})}\), \(\phi_i^*=\Phi_ie^{-\Delta_i(\ell_0-t_{f,i})}\), \(X_i=z_i^*+\phi_i^*\); or, in the twist alternative, assume \(r_{i,N,k}\ge1-\delta_i\) for all \(k\ne0\), set \(q_i^*=7\delta_i/(8-7\delta_i)\), \(X_i=(1+z_i^*)(1+q_i^*)-1\). In either case
\[
\sum_{i=0}^3w_i\,2\log(1+X_i)\le\frac{2}{137}\quad\forall N\ge K
\quad\Longrightarrow\quad E\ \text{on }\ell_0.
\tag{4.2}
\]
The sharp LP bound \(A_i^*\) of §3.1 can replace \(z_i^*\) (strictly improving the neutral half; `ZERO_FLUX_TRACE` Thm. 2.3). In the principal scaling, each torus \(\mathbb T_i(\ell_0)\) becomes a fixed physical box with lattice sides \(N\ell_0\) or \(2N\ell_0\); under sector-resolved (P) at those four shapes, \(D_N\to D_\infty=\sum_iw_i[2\log Z_i(\ell_0)-\log Z_i(2\ell_0)]\), and (4.2) is the conditional continuum finite-box FVC criterion. (P\(_{\rm sec}\)) at the four shapes is **OPEN** for actual 4D SU(2).

### 4.2 Valid necessary constants; correction of factor 7

Under \(E\) on \(\ell_0\), `FVC_THEOREM` Thm. 2.4 and `ZERO_FLUX_TRACE` Cor. 1.3 give (`PROVED` finite \(N\), valid):
\[
\theta_{i,N}(\ell_0)\le t_i:=f^{-1}\!\Bigl(\frac{2}{137w_i}\Bigr),\qquad
q_{i,N}\le t_i,\qquad
r_{i,N,k}\ge\frac{1-t_i}{1+t_i}=\sqrt{2e^{-2/(137w_i)}-1},
\tag{4.3}
\]
\[
\ell_0\Delta_{0,i}\ge\log\frac1{t_i},\qquad
\ell_0\Delta_{i,k}\ge\log\frac{G_{i,k}}{t_i},\qquad
\ell_0\Delta_{\rm flux,i}\ge\log\frac{G_{\rm flux,i}}{t_i},
\tag{4.4}
\]
where \(G_{i,k}\) counts states at the \(k\)-twisted minimum energy \(\Delta_{i,k}=\min_{\chi_e(k)=-1,j}E_{e,j}\) and \(G_{\rm flux,i}\) counts states at the global flux minimum \(\Delta_{\rm flux,i}=\min_{e\ne0,j}E_{e,j}\). Numerical values (`checks.log` §7):

| \(i\) | \(w_i\) | \(t_i\) | \(r_{\min}^{(i)}\) | \(\log(1/t_i)\) |
|---:|---:|---:|---:|---:|
| 0 | 8 | \(9.1324251713\times10^{-4}\) | 0.9981751815 | 6.998509 |
| 1 | 4 | \(1.8281576419\times10^{-3}\) | 0.9963503568 | 6.304447 |
| 2 | 2 | \(3.6630364893\times10^{-3}\) | 0.9927006648 | 5.609463 |
| 3 | 1 | \(7.3532071964\times10^{-3}\) | 0.9854009356 | 4.912619 |

**Correction ledger.** Older text in `FVC_THEOREM` §3.1 and `CENTRE_VORTEX_GAP` (4.2) prints \(\ell_0\Delta_{\rm flux}\ge\log(7/t_i)\) or \(8.9435\). That used \(\sum_{e\ne0}\lambda_{e,0}^n\ge7e^{-S\Delta_{\rm flux}}\), whose direction is wrong (the minimum energy bounds all other sectors above, not below). The correction in `ZERO_FLUX_TRACE` Remark 1.3a and `RESULTS.md` errata is binding here: we use only (4.4), with \(G\) the actual degeneracy at the minimum. If hypercubic symmetry forces a 3-element lowest orbit (weight-1/2 \(e\)), \(G\ge3\) may be inserted conditionally; no factor 7 is available. The twist ratios, \(q_i\le t_i\), and the FVC twist threshold \(q_i^*=7\delta_i/(8-7\delta_i)\) are unaffected, because the sum over all seven twists is an exact Fourier identity (2.1).

### 4.3 Relation to principal \((B_{\rm tun})\)

`PRINCIPAL_BOX_ATTACK` proves (`PROVED-CONDITIONAL` on (P) at all \(s\)) that \((B_{\rm tun})\) is equivalent to \(\exists s>0: X_{\rm cont}(s)<1/8192\), while Smith \(E\) at fixed physical \(\ell_0\) is \(D_\infty(\ell_0)\le2/137\). They are different scalar tests on related finite-volume spectra. The flux-split identities (0.1)-(0.8) apply directly to each principal box and supply the per-torus flux/twist input to (4.2); no equivalence between \((B^\circ)\) at one box and \(E\) at the same box is claimed.

---

## 5. No-go for twist/center-vortex-only attacks at \(\beta_{\rm eff}=O(1)\)

### 5.1 Positive-sector finite-volume class

Consider positive self-adjoint transfer data on \(\bigoplus_{e\in\mathbb Z_2^3}\mathcal H_e\) with simple ground state \(1\) in \(e=0\), commuting centre unitaries acting by the characters \(\chi_e\), and spectra \(0<\lambda_{e,j}\le1\). With \(s=1\) (dimensionless energies \(\varepsilon_{e,j}:=-\log\lambda_{e,j}=sE_{e,j}\)), this class satisfies all algebraic identities (0.1)-(0.3), positivity \(Z_e\ge0\), \(r_k\in(0,1]\), and sharpness examples of §2-3. Any implication from \((z,\{r_k\},\{\varepsilon\})\) alone to \(X\le c\) must hold in this class; failure here is a rigorous no-go for proving \((B^\circ)\) from those data without extra Wilson-specific input. It is **not** a counterexample to actual 4D SU(2) Wilson, which is a much smaller class.

### 5.2 Explicit counterexamples (`PROVED` algebra; `COUNTEREXAMPLE` in the positive-sector class)

Let \(c=1/8192\), \(\delta=e^c-1=1.2207776338\times10^{-4}\), and \(\varepsilon_2:=\log[1/(2\delta)]=8.31770513\). All energies below are dimensionless \(sE\) at \(s=1\); spectra are listed by sector, with vacuum energy \(0\) in \(e=0\).

| ID | Sector spectrum | \(z\) | \(\varphi\) | Twists / gaps | \(X\) vs \(c\) | What it refutes |
|---|---|---:|---:|---|---|---|
| C1 | \(e=0:\ [\varepsilon_2]\) | \(2\delta=2.441555\times10^{-4}\) | 0 | all \(r_k=1\), \(F_k=0\) | \(X=2.441257\times10^{-4}>c\) | twist-only / perfect vortex condensation |
| C2 | \(e=(0,1,0):\ [10,10,10]\) | 0 | \(3e^{-10}=1.361998\times10^{-4}\) | \(r_{(1,0,0)}=1\); \(\Delta_{\rm flux}=10>9.0109\) | \(X=1.361905\times10^{-4}>c\) | one twist + both gaps |
| C2b | \(e=(0,0,1):\ [10,10,10]\) | 0 | \(1.361998\times10^{-4}\) | \(r_{(1,0,0)}=r_{(0,1,0)}=1\) | \(X>c\) | two twists + both gaps |
| C3 | \(e=(1,0,0):\ [10,10,10]\) | 0 | \(1.361998\times10^{-4}\) | zero-flux gap \(\infty\), \(\Delta_{\rm flux}=10\) | \(X>c\) | neutral-only control |
| C4 | \(e=0:\ [10,10,10]\); \(e=(1,0,0):[100]\) | \(3e^{-10}=1.361998\times10^{-4}\) | \(3.72\times10^{-44}\) | all \(r_k=1-7.4\times10^{-44}\); both gaps \(10,100>9.0109\) | \(X=1.361905\times10^{-4}>c\) | both gaps + perfect twists without thermal/multiplicity control |

Check values (`checks.log` §4): for C2, \(\Phi=3e^{-10}\), \(Z=1+\Phi\), \(X=\log(1+\Phi)=1.361905\times10^{-4}>1.220703\times10^{-4}=c\), and \(r_{(1,0,0)}=1\) because \((0,1,0)\cdot(1,0,0)=0\). For C4, \(z=3e^{-10}>\delta\) already forces \(X>c\); the tiny flux state at energy 100 does not change that.

**Consequences (`PROVED` implications about the data class).**
1. Even exact vortex-sheet condensation data \(r_k\to1\) (all \(F_k\to0\)) do not imply \((B^\circ)\): neutral trace \(z\) is independent. This is the sharp separation behind `CENTRE_VORTEX_GAP` §4.2-4.4: small \(F_v=-\log r\) supports only the charged/twist half.
2. At least three linearly independent twists are needed to see every nonzero flux sector; one or two twists, even together with both gaps above \(9.0109/s\), fail (C2/C2b).
3. Both gaps alone (no thermal trace or low-lying multiplicity) fail (C4); moreover neutral thermal trace without flux/twist control fails (C3).
4. Therefore the minimal sufficient data package in this finite-volume class is exactly: neutral thermal trace \(z(t_*)\le\Theta\), zero-flux gap \(m_0\), and either a flux thermal trace + flux gap or three independent twist bounds at the full time (Theorem 3.1). This mirrors `ZERO_FLUX_TRACE` Counterexamples B/C and `FVC_THEOREM` Thm. 2.6 in the principal-box normalization.

### 5.3 Why \(\beta_{\rm eff}=O(1)\) does not evade the no-go

At the principal point \(\beta_{\rm eff}(s)=c_1(C(h)-\log s)=O(1)\) (equivalently \(s\Lambda=O(1)\)), none of the four required uniform inputs is known:

- **Weak branch \(\beta_{\rm eff}\gg1\) (\(s\Lambda\ll1\)):** in the reduced free-transverse-gluon + toron-rotor description (`PRINCIPAL_BOX_ATTACK` §2.1), the free-gluon trace alone is \(X_{\rm free}=6\sum_{n\in\mathbb Z^3\setminus0}-\log(1-e^{-\pi|n|})=2.9541078015\gg c\) (24198× threshold), and the rotor trace \(X_{\rm tor}=(3/2)\log\beta_{\rm eff}+3.10339\to+\infty\). Thus any proof restricted to a controlled weak-coupling or free/rotor expansion at large \(\beta_{\rm eff}\) is obstructed in the reduced model; this does not by itself prove failure of interacting Wilson at \(\beta_{\rm eff}=O(1)\) (`PROOF SKETCH WITH GAPS` for Wilson).
- **At \(\beta_{\rm eff}=O(1)\):** no small parameter controls the holonomy potential \(V_{\rm eff}^{(s)}(\phi)\) or the full many-body spectrum; the rotor EFT is outside its domain. Strong-coupling/polymer expansions converge at small bare \(\beta_W\), whereas the principal trajectory has \(\beta_N\sim c_1^{-1}\log N\to\infty\); 3D \(\mathbb Z_2\) Peierls/high-temperature duality has no 4D nonabelian analogue; reflection positivity/chessboard gives no gap or thermal-trace bound (`ZERO_FLUX_TRACE` §4). The necessary \((\beta_{\rm eff}=O(1))\) inputs \(m_0,\Theta,\Delta_f,\Phi_{\rm ref}\) or \(r_k\) are precisely finite-volume nonperturbative continuum data.
- **No actual-SU(2) counterexample:** none of C1-C4 is an actual Wilson transfer spectrum; they show only that the center-vortex/twist/gap package is logically incomplete. Whether actual 4D SU(2) at some \(s\) has small enough \(z(s)+q(s)+z(s)q(s)\) is **OPEN** and is the content of \((B_{\rm tun})\)/FVC. Standard confinement expectations (gapped flux sectors, \(X\to0\) at large \(s\)) predict \((B^\circ)\) eventually true, but that is `CONJECTURE`/open, not proved.

---

## 6. Exact solvable checks

### 6.1 2D gauge testbeds in principal aspect (spatial \(2s\), time \(s\))

For 2D \(\mathbb Z_2\) gauge (`PROVED` exact transfer spectrum; `CENTRE_VORTEX_GAP` §3.1, `PRINCIPAL_BOX_ATTACK` §4.1), with \(x=2\sigma s^2\):
\[
Z_0=1,\quad Z_1=e^{-x},\quad Z=1+e^{-x},\quad q=e^{-x},\quad r=\tanh(x/2),\quad X=\log(1+e^{-x}).
\tag{6.1}
\]
The exact threshold \(X\le c\) is \(x=\log(1/\delta)=9.0108523115\), i.e. \(s=2.1225989154/\sqrt{\sigma}\); at threshold \(q=\delta\) and \(r=(1-\delta)/(1+\delta)=0.999755874276\), exactly the necessary bound (0.4) (for \(M=2\) there is only one nontrivial twist and it sees all nonzero flux). For 2D SU(2) heat-kernel gauge (`PROVED` character sum, `FVC_THEOREM` §4.2.2),
\[
X_{\rm SU(2)}(s)=\log\sum_{m\ge0}\exp\!\Bigl(-\frac{2\kappa s^2}{3}m(m+2)\Bigr),\qquad \kappa=\sigma_{\rm phys},
\tag{6.2}
\]
the exact threshold is \(s=2.1225989508/\sqrt{\kappa}\); the difference from 2D \(\mathbb Z_2\) is \(3.54\times10^{-8}\), arising from the \(m=2\) relative term \(\exp(-5x_{\rm SU2})\approx3.0\times10^{-7}\) at \(x_{\rm SU2}:=2\kappa s^2/3=3.0036175\) (i.e. \(3x_{\rm SU2}=9.010852\)). Both models pass the principal analogue at large box and fail at small box; they are 2D, not 4D bounds.

### 6.2 Exact \(2+1\)D \(\mathbb Z_2\) transfer matrices (M=4 analog, `NUMERICAL` finite matrices)

On \(2\times2\) and \(2\times3\) spatial tori (Hilbert dimensions 32 and 128, exact cycle-basis construction), `checks.py` diagonalizes the four flux blocks and computes \(X=\log\operatorname{Tr}(T/\lambda_0)^n\), \(z=Z_0-1\), \(q=\varphi/Z_0\), and the three twist ratios. The exact \(M=4\) identities \(\sum_{k\ne0}(1-r_k)=4q/(1+q)\), \(q=4/\sum_kr_k-1\) hold to \(<10^{-11}\) on every row. Selected rows (`checks.log` §6):

| spatial | \(\beta\) | \(n\) | \(X\) | \(z\) | \(q\) | \(r_{10}\) | \(r_{01}\) | \(r_{11}\) | \(X\le c\)? |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2×2 | 0.2 | 8 | \(2.67\times10^{-11}\) | 0 | \(2.67\times10^{-11}\) | 1.000000 | 1.000000 | 1.000000 | yes |
| 2×2 | 0.6 | 16 | \(1.0526\times10^{-4}\) | \(2.2\times10^{-16}\) | \(1.0526\times10^{-4}\) | 0.999895 | 0.999895 | 0.999790 | yes (barely) |
| 2×2 | 1.5 | 16 | 1.2321 | 0 | 2.4283 | 0.079979 | 0.079979 | 0.006796 | no |
| 2×3 | 0.2 | 8 | \(1.86\times10^{-11}\) | 0 | \(1.86\times10^{-11}\) | 1.000000 | 1.000000 | 1.000000 | yes |
| 2×3 | 0.6 | 16 | \(7.166\times10^{-4}\) | \(2.6\times10^{-13}\) | \(7.169\times10^{-4}\) | 0.998568 | 1.000000 | 0.998567 | no |
| 2×3 | 1.5 | 16 | 1.2692 | 0 | 2.5588 | 0.004077 | 0.119606 | 0.000549 | no |

Reading: the confined example \(\beta=0.2\) has tiny flux weight, twists exactly \(1\) to displayed precision, and passes; at \(\beta=0.6\) the 2×2 box at \(n=16\) sits just below threshold while the larger 2×3 box still fails; in the deconfined phase \(\beta=1.5\) the zero-flux sector alone is tiny but nearly degenerate flux sectors give \(q\gtrsim2.4\), \(X\to\log4\), and twists collapse-an exact finite-matrix instance of C3-style flux obstruction and of why zero-flux-only data cannot suffice. These are 2+1D finite-matrix tests, not 4D SU(2) Wilson.

### 6.3 Numerical highlights from `checks.py`/`checks.log`

1. Constants: \(\delta=1.220777633838\times10^{-4}\), \(\log(1/\delta)=9.010852311502\); exact \(r_{\rm nec}=0.999755874276\), \(r_7(0)=0.999860499586\), \(r_3(0)=0.999918624759\); \(F_{\rm nec}=2.44156\times10^{-4}\), \(F_7(0)=1.3951\times10^{-4}\), \(F_3(0)=8.1379\times10^{-5}\).
2. 500 random 8-sector probability vectors satisfy (2.1)-(2.2) with max error \(1.78\times10^{-15}\); equal flux over seven sectors and over weight-one sectors attain the two uniform bounds to machine precision.
3. 300 random zero-flux spectra satisfy \(z(s)\le A^*(\Theta,u,k)\); the extremal spectrum attains equality. For \((s,m_0,t_*)=(1,10,0.5)\), \(u=e^{-5}=0.006737947\), exact neutral threshold \(\Theta_{\max}=0.019068559\) vs linearized \(0.018117947\) (+5.25%); if flux budget \(B=\delta/2\), \(\Theta_{\max}=0.010692558\).
4. Counterexamples C1-C6 verify all displayed values and threshold crossings.

---

## 7. Status, limitations, and files

- **`PROVED` (unconditional finite \(N\)):** Theorem 1.1 identities (1.4)-(1.6); Fourier identities (2.1)-(2.2); necessary bounds (2.3)/(0.4); sharp twist-budget Theorem 2.1 and sharpness; the zero-flux convex LP bound and Theorem 3.1 finite-\(N\) implications (3.4)-(3.5); finite-volume algebra of C1-C4; all exact 2D formulas and finite-dimensional transfer-matrix constructions.
- **`PROVED-CONDITIONAL` on sector-resolved (P\(_{\rm sec}\)):** continuum versions (1.7), (3.4)-(3.5), and the continuum four-torus FVC reading (4.2). (P\(_{\rm sec}\)) is **OPEN** for actual 4D SU(2) Wilson.
- **`QUOTE`/`PROVED` from inputs:** principal scaling and threshold equivalence (`PRINCIPAL_BOX_ATTACK`), FVC telescoping and Thm. 2.2 (`FVC_THEOREM`), twist dictionary and two meanings of vortex proliferation (`CENTRE_VORTEX_GAP`), sharp LP (`ZERO_FLUX_TRACE` Lemma 2.1 and Thm. 2.3), factor-7 correction (`ZERO_FLUX_TRACE` Rem. 1.3a, `RESULTS.md` errata).
- **`COUNTEREXAMPLE` (positive-sector finite-volume class only):** C1-C4. They are not actual 4D SU(2) Wilson counterexamples; they prove that twist ratios/center-vortex free energies/gaps alone cannot imply \((B^\circ)\) or FVC without neutral thermal-trace control.
- **`PROOF SKETCH WITH GAPS`:** identification of actual Wilson at weak box coupling with free gluons + toron rotor; the free-gluon obstruction is exact in the reduced model but not a theorem for interacting Wilson at \(\beta_{\rm eff}=O(1)\); confinement expectations at large \(s\).
- **`NUMERICAL`:** all decimal thresholds, LP tables, 2D thresholds, 2+1D finite-matrix eigenvalues (double precision), 500/300 random identity checks.
- **OPEN:** actual 4D SU(2) \((B_{\rm tun})\) and FVC at principal \(\beta_{\rm eff}=O(1)\); uniform-in-\(N\) zero-flux gap \(m_0\), thermal trace \(\Theta\), flux gap/thermal trace or twist ratios; existence and sector-resolved convergence of the renormalized Hamiltonian; nonperturbative holonomy potential; a 4D nonabelian Peierls/domain-wall theorem. No unconditional advance claimed.

**Files and reproducibility.** `checks.py` (this directory; pure Python stdlib, deterministic, no file I/O) reproduces every decimal in this note; `checks.log` is its captured output. Sections: constants/thresholds; exact algebra on 500 random states and sharpness profiles; zero-flux LP on 300 random spectra and thresholds; counterexamples C1-C6; exact 2D Z₂/SU(2); exact 2+1D Z₂ matrices; four-torus FVC constants. `checks.log` ends with `ALL CHECKS PASSED`.

**Final one-line status.** Principal-box \((B^\circ)\) is exactly a flux-split/all-twist inequality \((1+z)(8/\sum_k r_k)\le e^c\), with sharp flux-split certificates and exact no-gos showing that center-vortex/twist ratios or gaps alone cannot imply it; actual 4D SU(2) inputs at \(\beta_{\rm eff}=O(1)\) remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
