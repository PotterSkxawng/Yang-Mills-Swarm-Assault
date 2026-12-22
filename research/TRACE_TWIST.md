# TRACE_TWIST - Cubic-constrained principal trace/twist/multiplicity inequalities, the sharp one-axial-twist Wilson bound, and the constrained extremal no-go

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved dynamics marked **OPEN**.

---

## 0. Verdict at a glance

1. **Honest actual-Wilson status (`OPEN`, no fabricated proof).** Nothing here proves that actual 4D SU(2) Wilson along the principal tuning \(\beta_N\to\infty\) satisfies any of the sharp \(\delta\)-threshold inequalities (\(X_N(s)\le c\), \(\theta_N(s)\le\delta\), \(r_k\ge r_{\rm all}\), a uniform gap/multiplicity/thermal-trace bound). Any such proof at one fixed principal box would close \((B_{\rm tun})\)/\(E\) (`QUOTE` `PRINCIPAL_BOX_ATTACK.md`) and remains **OPEN**. What is proved below is (i) a new sharp *unconditional structural inequality actually satisfied by finite-\(N\) Wilson on every cubic principal box*, and (ii) an exact **cubic-constrained extremal classification and no-go** showing that all sharp thresholds/infeasibilities survive the exact cubic symmetry and positivity constraints, so the remaining gap is genuinely dynamical.

2. **Cubic isospectrality is exact for actual principal-box Wilson (`PROVED` finite \(N\); `PROVED-CONDITIONAL` in the continuum under (P)).** On the cubic spatial torus of side \(2Ns\), spatial coordinate permutations map flux/twist labels by permuting the three \(\mathbb Z_2\) cycles. Hence the eight centre sectors reduce to three Hamming-weight orbits:
   \[
   Z_e=Z_{|e|}:\quad Z_{|e|=1}=a\ (3\text{ sectors}),\quad Z_{|e|=2}=b\ (3),\quad Z_{|e|=3}=c\ (1),
   \]
   and likewise the seven twists reduce to three values \(r_1,r_2,r_3\) (classes of \(3,3,1\) twists). All other exact lattice symmetries (translations, parity, time reflection, charge conjugation) act within these classes and do not split them further.

3. **New unconditional sharp inequalities satisfied by actual Wilson (`PROVED`).** Put \(d_i:=1-r_i\) and \(A:=3a/Z,\ B:=3b/Z,\ C:=c/Z\) (orbit probabilities, \(Z=1+z+3a+3b+c\)). Then for every finite \(N\), every \(\beta\), every principal aspect:
   \[
   d_1=\frac23A+\frac43B+2C,\quad d_2=\frac43(A+B),\quad d_3=2(A+C),\qquad
   p_{\rm flux}:=\frac{\varphi}{Z}=1-p_0=\frac{3d_1+3d_2+d_3}{8},
   \]
   \[
   1-p_0\le\frac32\,d_1=\frac32\bigl(1-r_{(1,0,0)}\bigr),\qquad
   d_1\le d_2+d_3,\quad d_3\le d_1+d_2,\quad 3d_2\le3d_1+d_3. \tag{0.1}
   \]
   In particular **one axial twist controls all flux** on a cubic box: \(r_{(1,0,0)}=1\iff\varphi=0\), and \(r_{(1,0,0)}\ge r\) gives a sharp flux bound (no "three independent twists" are needed once cubic symmetry is imposed; this refines `PRINCIPAL_FLUX.md` in the cubic class). All inequalities in (0.1) are sharp over cubic-symmetric positive data (attained by the pure weight-1 orbit kernel below).

4. **Sharp cubic-constrained extremals (`PROVED`; explicit strictly positive kernels).** With \(c:=1/8192\), \(\delta=e^c-1\), \(P:=\delta/(1+\delta)\), \(L=\log(1/\delta)=9.0108523115\ldots\):
   \[
   r_{\min}:=\frac{1-\delta}{1+\delta}=1-2P,\quad
   r_c:=\frac{3-\delta}{3(1+\delta)}=1-\frac43P,\quad
   r_{13}:=\frac1{1+\delta}=1-P,\quad
   r_{23}:=\frac{5+\delta}{5(1+\delta)}=1-\frac45P,\quad
   r_{1c}:=\frac{3+\delta}{3(1+\delta)}=1-\frac23P,\quad
   r_{\rm all}:=\frac{7-\delta}{7(1+\delta)}=1-\frac87P.
   \]
   Numerically \(r_{\min}=0.999755874276<r_c=0.999837249517<r_{\rm all}=0.999860499586<r_{13}=0.999877937138<r_{23}=0.999902349710<r_{1c}=0.999918624759<1\). Under \(X_N(s)\le c\) and actual neutral trace \(z\):
   \[
   d_1,d_3\le\frac{2(\delta-z)}{1+\delta},\qquad d_2\le\frac{4(\delta-z)}{3(1+\delta)} \tag{0.2}
   \]
   i.e. \(r_1,r_3\ge(1-\delta+2z)/(1+\delta)\), \(r_2\ge(3-\delta+4z)/(3(1+\delta))\); at \(z=0\): \(r_1,r_3\ge r_{\min}\), \(r_2\ge r_c\). All sharp (pure singlet \(C\) gives \(r_1=r_3=r_{\min}\); pure weight-1/2 orbit gives \(r_2=r_c\)).

5. **Sharp sufficient twist-subset certificates under cubic symmetry (`PROVED`).** If \(z_N(s)\le A\le\delta\) and the twists in subset \(S\) satisfy \(r_i\ge r\) for \(i\in S\), then \(X_N(s)\le c\) for every \(r\ge r_{\rm req}(S;A):=1-\frac{\delta-A}{K_S(1+\delta)}\), with exact sharp constants
   \[
   \begin{array}{c|ccccc}
   S & \{1\}\ (\text{one axial}) & \{1,2\} & \{1,3\} & \{2,3\} & \{1,2,3\}\text{ or all }7\\ \hline
   K_S & 3/2 & 1 & 1 & 5/4 & 7/8
   \end{array}
   \]
   Single weight-2 or weight-3 twists are **blind**: \(r_2=1\) with arbitrary singlet flux and \(r_3=1\) with arbitrary weight-2 flux both allow \(X>c\). For \(S=\{1\}\), \(r_{\rm req}= (3+\delta+2A)/(3(1+\delta))\), numerically identical to `PRINCIPAL_FLUX.md`'s three-axial \(r_3(A)\); for \(S=\)all, \(r_{\rm req}=(7-\delta+8A)/(7(1+\delta))\) is earlier working reports's \(r_7(A)\), **unchanged** by cubic symmetry. Every threshold is attained at \(X=c\) by a strictly positive cubic-symmetric kernel tensor a neutral \(2\times2\) block.

6. **Constrained extremal no-go (`PROVED` for the constrained class; `COUNTEREXAMPLE` in that class).** Let \(\mathcal C_{\rm cub}^+\) be positive centre-graded transfer data with cubic isospectrality, realised at physical time \(s\) by finite-dimensional symmetric strictly positive row-stochastic matrices with simple Perron eigenvalue \(1\), closed under tensor products and positive powers. Then:
   - The sharp bad endpoint of `TRACE_POSITIVITY.md` survives: \(K_7(w)\) with \(w=\delta/(4-3\delta)\) is cubic-invariant, strictly positive with simple Perron \(1\), has **all seven twists equal to \(r_{\min}\)**, and \(X=\log(1+7w)=2.136328\times10^{-4}>c=1.220703\times10^{-4}\). At \(w=\delta/7\), \(K_7\) has all twists \(=r_{\rm all}\) and \(X=c\). Hence the strict window \([r_{\min},r_{\rm all})\) is **not** narrowed by cubic symmetry.
   - \(K_7\), pure weight-2 and pure weight-3 kernels are powers of strictly positive one-step kernels for every depth \(T\); all are genuine positive semigroups satisfying time-reflection positivity and log-convexity. So positivity, cubic symmetry, simple Perron, and two-time positivity arguments cannot close the window.
   - Cubic symmetry does sharpen necessary data (\(r_2\ge r_c\); orbit sector traces \(a,b\le\delta/3\), \(c\le\delta\); orbit gaps below) and collapses the minimal twist measurement to **one axial twist** (or any pair), with the table above.
   - No \(\delta\)-threshold implication follows from these algebraic constraints; any proof of \((B^\circ)\) still needs the dynamical input \(z_N(s)\le A\) plus a twist/thermal/gap bound for actual Wilson along \(\beta_N\to\infty\). The extremals are **not** actual Wilson transfer matrices and are not claimed as counterexamples to 4D SU(2) Wilson.

7. **Multiplicity/orbit-gap refinements (`PROVED`, sharp).** Under \(X_N(s)\le c\), for the three nonzero flux orbits:
   \[
   sE_{e,0}\ge L+\log 3\ (|e|=1,2),\qquad sE_{(1,1,1),0}\ge L, \tag{0.3}
   \]
   and with bottom multiplicity \(m_e\): \(L+\log(3m_e)\) on the orbit, \(L+\log m_{111}\) in the singlet. At \(z=0\) these are the sharp bounds \(a,b\le\delta/3\), \(c\le\delta\). Pure weight-1/2 orbit kernels attain \(L+\log3\) with multiplicity \(3\); the pure singlet kernel attains \(L\) with multiplicity \(1\). Thus under cubic symmetry the old universal factor \(7\) is still absent; the correct orbit alternative is factor \(3\) (non-singlet) or \(1\) (singlet). The neutral-sector, counting, time-power, convex-LP and two-time thresholds of earlier working reports are unchanged (their extremals live in the neutral sector or in rank-1/3 flux orbits and remain admissible).

8. **Bottom line.** For actual 4D SU(2) Wilson on principal cubic boxes we prove the new sharp unconditional inequality (0.1)-(0.2) and exact cubic identities, plus conditional sharp certificates and gap/multiplicity refinements under \(X\le c\). We do **not** prove any unconditional \(\delta\)-threshold for actual Wilson; the constrained extremal no-go shows none can come from positivity, centre grading, cubic symmetry, simple Perron, or semigroup/two-time positivity alone. `OPEN`: actual Wilson \(z_N(s)\), \(r_{1,N}(s)\), flux/neutral thermal traces and gaps at one fixed principal box along the tuning; continuum (P); \((B_{\rm tun})\)/\(E\); no a breakthrough claimed.

---

## 1. Principal box, cubic symmetry, and exact cubic Walsh dictionary

### 1.1 Setup and cubic isospectrality

Use the principal fixed-physical-box setting of `PRINCIPAL_BOX_ATTACK` (`QUOTE`/`PROVED-CONDITIONAL` on (P)): lattice spacing \(a_N=1/N\), cubic spatial lattice torus of side \(2Ns\) (physical \((2s)^3\)), time extent \(T_N=\lfloor Ns\rfloor\), \(s_N=T_N/N=s+O(1/N)\), tuned \(\beta_N\to\infty\). Let \(R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T\|\) with eigenvalues \(1=r_0>r_1\ge\cdots\ge0\); \(X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log(1+\theta_N(s))\), \(X_N\le c\iff\theta_N\le\delta\). Let \(\Pi_e=8^{-1}\sum_{k\in K}\chi_e(k)C_k\) be the centre-flux projections (\(K=\mathbb Z_2^3\), \(\chi_e(k)=(-1)^{e\cdot k}\)), and
\[
Z_{e,N}:=\operatorname{Tr}\bigl(\Pi_eR_{N,s}^{T_N}\bigr)\ge0,\quad
Z_N=\sum_eZ_{e,N},\quad z_N:=Z_{0,N}-1,\quad
\varphi_N:=\sum_{e\ne0}Z_{e,N},
\]
\[
p_{e,N}:=\frac{Z_{e,N}}{Z_N},\quad
r_{N,k}:=\frac{\operatorname{Tr}(C_kR_{N,s}^{T_N})}{Z_N}=\sum_e\chi_e(k)p_{e,N},\quad
q_N:=\frac{\varphi_N}{1+z_N}.
\]
All finite-\(N\) algebra below is exactly the `PRINCIPAL_BOX_ATTACK.md` dictionary; no approximation is used.

**Lemma 1.1 (cubic orbit isospectrality; `PROVED` finite \(N\), `PROVED-CONDITIONAL` under (P)).**
The cubic spatial lattice torus is invariant under permutations of the three coordinate axes (and the full octahedral group). The permutation \(\pi\in S_3\) of coordinates conjugates the centre-twist unitaries and flux projections by \(\pi\):
\[
\pi C_{(k_1,k_2,k_3)}\pi^{-1}=C_{(k_{\pi(1)},k_{\pi(2)},k_{\pi(3)})},\qquad
\pi\Pi_e\pi^{-1}=\Pi_{\pi(e)},
\]
and commutes with the Wilson transfer operator. Consequently for every finite \(N,\beta\) and every \(e,e'\) with \(|e|=|e'|\) (Hamming weight):
\[
Z_{e,N}=Z_{e',N},\qquad r_{N,k}=r_{N,k'}\quad\text{if }|k|=|k'|,
\]
and the orbit spectra \(\{E_{e,j}^{(N,s)}\}_j\) are identical within each Hamming-weight orbit. Under sector-resolved (P) the same holds in the continuum limit.

*Proof.* The Wilson action, the transfer matrix, the spatial lattice torus and the gauge-invariant inner product are invariant under lattice automorphisms permuting the three torus cycles; the centre flux label \(e\in(\mathbb Z_2)^3\) and twist label \(k\) transform in the defining representation of \(S_3\), whose orbits on nonzero vectors are the Hamming-weight classes \(\{|e|=1\},\{|e|=2\},\{|e|=3\}\). Taking traces on \(\Pi_e\mathcal H\) gives equality. \(\square\)

Write, per sector,
\[
a:=Z_{|e|=1,N}\ (\text{each of }3),\quad b:=Z_{|e|=2,N}\ (\text{each of }3),\quad c:=Z_{|e|=3,N}\ (\text{one}),
\]
so \(Z_N=1+z+3a+3b+c\), \(\varphi_N=3a+3b+c\). Define orbit probabilities
\[
A:=\frac{3a}{Z_N},\quad B:=\frac{3b}{Z_N},\quad C:=\frac{c}{Z_N},\quad
p:=A+B+C=1-p_{0,N}=\frac{\varphi_N}{Z_N},\quad p_{0,N}=\frac{1+z_N}{Z_N}.
\]
By cubic symmetry define \(r_1:=r_{N,(1,0,0)}\), \(r_2:=r_{N,(1,1,0)}\), \(r_3:=r_{N,(1,1,1)}\), and \(d_i:=1-r_i\).

### 1.2 Exact cubic Fourier dictionary (`PROVED`)

Counting, for fixed \(k\) of each weight, how many sectors of each orbit satisfy \(k\cdot e=1\) mod 2 gives:
\[
\begin{array}{c|ccc}
|k| & \#\{|e|=1:k\cdot e=1\} & \#\{|e|=2:\cdot=1\} & \#\{|e|=3:\cdot=1\}\\ \hline
1 & 1 & 2 & 1\\
2 & 2 & 2 & 0\\
3 & 3 & 0 & 1
\end{array}
\]
and hence
\[
d_1=\frac23A+\frac43B+2C,\qquad
d_2=\frac43(A+B),\qquad
d_3=2(A+C). \tag{1.1}
\]
Equivalently, in terms of traces \(a,b,c\):
\[
r_1=1-\frac{2a+4b+2c}{Z_N},\quad
r_2=1-\frac{4a+4b}{Z_N},\quad
r_3=1-\frac{6a+2c}{Z_N}. \tag{1.2}
\]
The exact Walsh/Fourier identities reduce to
\[
p_{0,N}=\frac1{1+q_N}=\frac18\sum_{k\in K}r_{N,k}=\frac{1+3r_1+3r_2+r_3}{8},
\qquad
p:=\frac{\varphi_N}{Z_N}=\frac{3d_1+3d_2+d_3}{8}, \tag{1.3}
\]
\[
1+\theta_N=(1+z_N)(1+q_N),\quad q_N=\frac{p}{1-p}=\frac{\varphi_N}{1+z_N},\quad
X_N=\log(1+z_N)+\log(1+q_N). \tag{1.4}
\]
The inversion of (1.1) is
\[
A=\frac38(d_2+d_3-d_1),\qquad
B=\frac38(d_1+d_2-d_3),\qquad
C=\frac18(3d_1-3d_2+d_3). \tag{1.5}
\]
Therefore \(A,B,C\ge0\) is **exactly** the cubic twist polytope
\[
d_i\ge0,\qquad d_1\le d_2+d_3,\qquad d_3\le d_1+d_2,\qquad 3d_2\le3d_1+d_3, \tag{1.6}
\]
equivalently
\[
r_i\le1,\qquad r_1\ge r_2+r_3-1,\qquad r_3\ge r_1+r_2-1,\qquad 3r_2\ge3r_1+r_3-1. \tag{1.7}
\]
Directly from \(A,B,C\ge0\):
\[
p\le\frac32 d_1,\qquad p\le\frac{3d_1+d_3}{4},\qquad p\le\frac34d_2+\frac12d_3, \tag{1.8}
\]
because the right sides equal \(A+2B+3C\), \(A+B+2C\), \(2A+B+C\), respectively. In particular \(p\le\frac32d_1\), and \(d_1=0\iff p=0\): \(r_1=1\iff\varphi_N=0\).

**Theorem 1.1 (unconditional cubic Wilson inequality; `PROVED`).** For actual finite-\(N\) SU(2) Wilson transfer data on every cubic principal box, the identities (1.1)-(1.5) and the inequalities (1.6)-(1.8) hold, in particular
\[
\boxed{\ \frac{\varphi_N}{Z_N}=1-p_{0,N}\le\frac32\bigl(1-r_{N,(1,0,0)}\bigr).\ }
\]
Furthermore \(r_{(1,0,0)}=r_{(0,1,0)}=r_{(0,0,1)}\) and \(r_{(1,1,0)}=r_{(1,0,1)}=r_{(0,1,1)}\). All bounds are sharp in the cubic-symmetric positive-transfer spectral class (proved in §5). In particular \(r_1=1\iff\varphi_N=0\): a unit axial twist forces all nonzero-flux traces to vanish.

*Proof.* Lemma 1.1, the Walsh identities quoted in §1.1, and \(A,B,C\ge0\). Sharpness is explicit in §5. \(\square\)

**Remark 1.1a (what this does and does not give).** Theorem 1.1 is an actual unconditional Wilson result but gives no \(\delta\)-scale control: it relates \(r_1\) to the unknown \(\varphi_N\) without bounding either. It is the strongest exact algebraic consequence of cubic symmetry in the twist sector. No sharp \(\delta\)-threshold for actual Wilson is implied. Note also that (1.8) already shows `TRACE_POSITIVITY.md`'s "one or two twists never suffice" is an artifact of the unrestricted class: cubic symmetry makes every orbit visible to a single weight-1 twist.

---

## 2. Cubic simplex and sharp necessary bounds under \(X_N(s)\le c\)

Assume now \(X_N(s)\le c\), i.e. \(\theta_N=z_N+\varphi_N\le\delta\), so \(Z_N\le1+\delta\) and \(p=\varphi_N/Z_N\le\delta/(1+\delta)=:P\). At fixed actual neutral \(z\ge0\), \(p\le P(z):=(\delta-z)/(1+\delta)\).

### 2.1 Theorem 2.1 (sharp necessary bounds; `PROVED`)

Under \(X_N(s)\le c\) and cubic symmetry:
\[
0\le A+B+C\le P(z)\le P, \tag{2.1}
\]
\[
d_1\le2P(z),\qquad d_2\le\frac43P(z),\qquad d_3\le2P(z), \tag{2.2}
\]
equivalently
\[
r_1\ge\frac{1-\delta+2z}{1+\delta},\qquad
r_2\ge\frac{3-\delta+4z}{3(1+\delta)},\qquad
r_3\ge\frac{1-\delta+2z}{1+\delta}. \tag{2.3}
\]
At \(z=0\):
\[
\boxed{\ r_1,r_3\ge r_{\min}=\frac{1-\delta}{1+\delta},\qquad r_2\ge r_c=\frac{3-\delta}{3(1+\delta)}.\ } \tag{2.4}
\]
Moreover per-sector traces obey
\[
Z_{e,N}=a\le\frac{\delta-z}{3}\ \ (|e|=1),\qquad
b\le\frac{\delta-z}{3}\ \ (|e|=2),\qquad
c\le\delta-z\ \ (|e|=3), \tag{2.5}
\]
and at \(z=0\), \(a,b\le\delta/3\), \(c\le\delta\). All are sharp at fixed actual \(z\) in the cubic-symmetric positive class: pure orbit \(C\) attains \(d_1=d_3=2P(z)\); pure orbit \(A\) or \(B\) attains \(d_2=\frac43P(z)\); at \(z=0\) the three extremal kernels below attain \(a=b=\delta/3\) and \(c=\delta\) with \(X=c\).

*Proof.* Since \(Z_N=1+z+\varphi_N\) and \(X_N\le c\iff z+\varphi_N\le\delta\), we have \(Z_N\le1+\delta\) and \(\varphi_N\le\delta-z\), hence \(p=\varphi_N/Z_N\le(\delta-z)/(1+\delta)=P(z)\). From (1.1), using \(A,B,C\ge0\) and \(A+B+C=p\le P(z)\):
\[
d_1=\frac23A+\frac43B+2C\le2(A+B+C)\le2P(z),\qquad
d_2=\frac43(A+B)\le\frac43P(z),\qquad
d_3=2(A+C)\le2P(z).
\]
For sector traces, \(A=3a/Z_N\le p\le P(z)\) and \(Z_N\le1+\delta\) give \(3a\le P(z)(1+\delta)=\delta-z\); similarly for \(b\), and \(C=c/Z_N\le p\le P(z)\) gives \(c\le\delta-z\). Sharpness is checked by the explicit kernels of §5 and tensor neutral blocks. \(\square\)

**Remark 2.1a.** Compare the unrestricted necessary bounds of `TRACE_POSITIVITY.md`: \(r_k\ge r_{\min}\) for all seven \(k\). Cubic symmetry strengthens the weight-2 class to \(r_2\ge r_c>r_{\min}\) (numerically \(r_c-r_{\min}=8.1375\times10^{-5}\)), leaves \(r_1,r_3\) at \(r_{\min}\) (attained simultaneously by the pure singlet orbit), and strengthens the per-sector trace from \(Z_e\le\delta\) to \(Z_e\le\delta/3\) for the two triply degenerate orbits. Note \(r_c<r_{\rm all}\), so these necessary bounds do **not** collapse the all-twist window.

### 2.2 Exact cubic simplex at \(X=c\) (`PROVED`)

At \(z=0\) and \(X=c\) (\(p=P\)), the feasible twist triplets \((d_1,d_2,d_3)\) form the triangle with vertices (from pure orbits \(A,B,C\)):
\[
\begin{array}{c|ccc}
\text{pure orbit} & d_1 & d_2 & d_3\\ \hline
A\ (|e|=1,\ 3\text{ sectors}) & \frac23P & \frac43P & 2P\\
B\ (|e|=2,\ 3\text{ sectors}) & \frac43P & \frac43P & 0\\
C\ (|e|=3,\ 1\text{ sector}) & 2P & 0 & 2P
\end{array}
\]
or, in \(r\)'s,
\[
(r_1,r_2,r_3)=
(r_{1c},r_c,r_{\min}),\quad (r_c,r_c,1),\quad (r_{\min},1,r_{\min}).
\]
Every feasible point with \(z=0\) is a convex combination \(A(2/3,4/3,2)+B(4/3,4/3,0)+C(2,0,2)\) with \(A,B,C\ge0\), \(A+B+C=P\). At fixed nonzero neutral \(z\) and \(X=c\), the same triangle is scaled by \(P(z)=(\delta-z)/(1+\delta)\) and realised by tensoring the corresponding flux kernel with a neutral block. The three vertices are realised by strictly positive cubic-symmetric kernels (§5), so the simplex description is exact in the cubic-symmetric positive class (as the image of the orbit-weight simplex under the affine-linear map (1.1)).

---

## 3. Sharp cubic twist-subset thresholds

Assume \(z_N(s)\le A\le\delta\) and that for a nonempty subset \(S\subseteq\{1,2,3\}\) of twist classes we know \(r_i\ge1-\varepsilon\) for \(i\in S\), i.e. \(d_i\le\varepsilon\). We want the largest \(\varepsilon\) (or smallest \(r\)) that guarantees \(X_N(s)\le c\), uniformly over cubic-symmetric data with \(z\le A\).

Given \(z\le A\le\delta\) and flux probability \(p=1-p_0=f_flux\), the trace criterion is
\[
\theta=z+(1+z)q\le\delta,\quad q=\frac{p}{1-p}
\iff z+(1+z)\frac{p}{1-p}\le\delta
\iff p\le\frac{\delta-z}{1+\delta}\le\frac{\delta-A}{1+\delta}=:p_{\rm allow}. \tag{3.1}
\]
So for fixed bound \(d_i\le\varepsilon\) on \(i\in S\), the sharp constant is the LP
\[
K_S:=\max\Bigl\{A+B+C:\ A,B,C\ge0,\ d_i(A,B,C)\le1\ \forall i\in S\Bigr\}, \tag{3.2}
\]
with \(p_{\max}=K_S\varepsilon\); the sufficient condition is \(K_S\varepsilon\le p_{\rm allow}\), i.e.
\[
r_i\ge1-\varepsilon,\quad \varepsilon\le\frac{\delta-A}{K_S(1+\delta)}\quad\forall i\in S
\quad\Longrightarrow\quad X_N(s)\le c. \tag{3.3}
\]

### 3.1 Theorem 3.1 (exact LP table; `PROVED`)

The values of \(K_S\) and the vertex \((A,B,C)/\varepsilon\) of the LP are:
\[
\begin{array}{c|c|c|c|c}
S & \text{meaning} & K_S & \text{vertex }(A,B,C)/\varepsilon & r_{\rm req}(S;0)=1-\frac{\delta}{K_S(1+\delta)}\\ \hline
\{1\} & \text{one axial twist} & \frac32 & (\frac32,0,0) & r_{1c}=\frac{3+\delta}{3(1+\delta)}\\
\{1,2\} & \text{axial + face-diagonal} & 1 & (\frac34,0,\frac14) & r_{13}=\frac1{1+\delta}\\
\{1,3\} & \text{axial + body-diagonal} & 1 & (\frac12,\frac12,0) & r_{13}=\frac1{1+\delta}\\
\{2,3\} & \text{face- + body-diagonal} & \frac54 & (0,\frac34,\frac12) & r_{23}=\frac{5+\delta}{5(1+\delta)}\\
\{1,2,3\}\text{ or all }7 & \text{all three classes} & \frac78 & (\frac38,\frac38,\frac18) & r_{\rm all}=\frac{7-\delta}{7(1+\delta)}
\end{array}
\]
For general neutral bound \(A\in[0,\delta]\), the sharp threshold is
\[
r_{\rm req}(S;A)=1-\frac{\delta-A}{K_S(1+\delta)}
=\begin{cases}
\dfrac{3+\delta+2A}{3(1+\delta)}, & S=\{1\}\quad(\text{equals }r_3(A)\text{ of PRINCIPAL_FLUX.md}),\\[4pt]
\dfrac{1+A}{1+\delta}, & S=\{1,2\}\text{ or }\{1,3\},\\[4pt]
\dfrac{5+\delta+4A}{5(1+\delta)}, & S=\{2,3\},\\[4pt]
\dfrac{7-\delta+8A}{7(1+\delta)}, & S=\{1,2,3\}\text{ or all }7\quad(\text{equals }r_7(A)\text{ of TRACE_POSITIVITY.md}).
\end{cases} \tag{3.4}
\]
Numeric table (`NUMERICAL`):
\[
\begin{array}{c|ccccc}
A/\delta & \{1\} & \{1,2\} & \{1,3\} & \{2,3\} & \text{all}\\ \hline
0 & 0.9999186248 & 0.9998779371 & 0.9998779371 & 0.9999023497 & 0.9998604996\\
0.25 & 0.9999389686 & 0.9999084529 & 0.9999084529 & 0.9999267623 & 0.9998953747\\
0.50 & 0.9999593124 & 0.9999389686 & 0.9999389686 & 0.9999511749 & 0.9999302498\\
0.90 & 0.9999918625 & 0.9999877937 & 0.9999877937 & 0.9999902350 & 0.9999860500
\end{array}
\]

*Proof of LP table.* The objective and constraints are homogeneous, so set \(\varepsilon=1\). In \((A,B,C)\):
\[
d_1=\tfrac23A+\tfrac43B+2C,\quad d_2=\tfrac43(A+B),\quad d_3=2(A+C).
\]
For \(S=\{1\}\), \(d_1\le1\) has positive coefficients, cheapest flux per unit \(d_1\) is \(A\) (coeff \(2/3\)); \(A=3/2\) gives \(p=3/2\).
For \(S=\{1,2\}\), constraints \(d_1\le1,d_2\le1\); dual multipliers \(\lambda_1=\lambda_2=1/2\) give \(\frac12d_1+\frac12d_2=A+\frac43B+C\ge A+B+C\); the multiplier sum is \(1\), attained at \(A=3/4,B=0,C=1/4\) (where \(d_1=d_2=1\)).
For \(S=\{1,3\}\), dual \(\lambda_1=3/4,\lambda_3=1/4\): \(\frac34d_1+\frac14d_3=\frac12A+B+\frac32C+\frac12A+\frac12C=A+B+2C\ge p\), sum \(=1\), attained at \(A=B=1/2,C=0\).
For \(S=\{2,3\}\), dual \(\lambda_2=3/4,\lambda_3=1/2\): \(\frac34d_2+\frac12d_3=A+B+A+C=2A+B+C\ge p\), sum \(5/4\), attained at \(A=0,B=3/4,C=1/2\).
For all three, dual \(\lambda_1=\lambda_2=3/8,\lambda_3=1/8\): \(\frac38d_1+\frac38d_2+\frac18d_3=A+B+C=p\), sum \(7/8\), attained at \(A=B=3/8,C=1/8\). In each case the dual value equals the primal at the stated vertex, proving optimality. Sharpness with neutral bound \(A\): tensor the corresponding flux kernel at \(p=p_{\rm allow}\) with a positive neutral block of excited weight \(A\); details §5. \(\square\)

**Corollary 3.1a (one-axial-twist Wilson certificate; `PROVED`).** For actual finite-\(N\) Wilson on a cubic principal box, if
\[
z_N(s)\le A,\qquad r_{N,(1,0,0)}(s)\ge\frac{3+\delta+2A}{3(1+\delta)},\qquad 0\le A\le\delta, \tag{3.5}
\]
then \(X_N(s)\le c\). The threshold is sharp in the cubic-symmetric positive class (pure weight-1 orbit with neutral trace \(A\)). This is the exact one-twist improvement of `PRINCIPAL_FLUX.md`'s three-axial certificate \(r_3(A)\); no three independent twists are needed on the cubic box.

**Corollary 3.1b (blind single twists; `PROVED`/`COUNTEREXAMPLE` in the cubic class).** A single weight-2 twist \(r_2=1\) does not bound flux: the pure singlet kernel with \(c>\delta\) has \(r_2=1\) and \(X>c\). A single weight-3 twist \(r_3=1\) does not bound flux: the pure weight-2 orbit kernel with \(b>\delta/3\) has \(r_3=1\) and \(X>c\). Any pair of classes and any single weight-1 twist see all orbits and do bound flux as in Theorem 3.1.

**Remark 3.1a (relation to `TRACE_POSITIVITY.md`).** Without cubic symmetry `TRACE_POSITIVITY.md` shows no set of \(\le2\) twists suffices and the first sufficient uniform set is the three axial twists with threshold \(r_3(A)\); all seven give \(r_7(A)\). Under cubic symmetry all three axial twists coincide, so the same threshold \(r_3(A)\) is reached by **one** axial twist; all seven still give \(r_7(A)\) unchanged because the worst equal-twist configuration \(A:B:C=3:3:1\) is itself cubic-symmetric (it is the orbit-weight pattern of the seven-equal \(K_7\) kernel, one equal weight per sector). Pairs give the new intermediate thresholds \(r_{13}\) (one axial + one body-diagonal, or axial + face-diagonal) and \(r_{23}\).

---

## 4. Multiplicity, orbit gaps, and time-power inequalities under cubic symmetry

### 4.1 Theorem 4.1 (cubic flux-orbit gap thresholds; `PROVED`, sharp)

Assume \(X_N(s)\le c\). For each nonzero flux sector \(e\) let \(E_{e,0}=\min_jE_{e,j}\) with multiplicity \(m_e\). Then:
\[
sE_{e,0}\ge L+\log(3m_e)\quad\text{for }|e|=1,2,\qquad
sE_{(1,1,1),0}\ge L+\log m_{111}, \tag{4.1}
\]
where \(L=\log(1/\delta)=9.0108523\ldots\). In particular:
\[
sE_{e,0}\ge L+\log3=10.1094646\ldots\quad(|e|=1,2),\qquad
sE_{(1,1,1),0}\ge L=9.0108523\ldots . \tag{4.2}
\]
These are sharp: the pure weight-1 or weight-2 orbit kernel at \(X=c\) has three degenerate states at \(sE=L+\log3\) (one in each of the three orbit sectors), and the pure singlet kernel at \(X=c\) has one state at \(sE=L\). With internal multiplicity \(m_e\) at the bottom, the bounds \(L+\log(3m_e)\) and \(L+\log m_{111}\) are sharp in the same way.

*Proof.* By Lemma 1.1 the three orbit sectors have identical spectra, so for \(|e|=1\) (or \(2\))
\[
\varphi_N=\sum_{e'\ne0}Z_{e',N}\ge Z_{e,N}+Z_{e',N}+Z_{e'',N}=3Z_{e,N}\ge3m_e e^{-sE_{e,0}}.
\]
Since \(\varphi_N\le\theta_N\le\delta\), \(3m_e e^{-sE_{e,0}}\le\delta\), giving (4.1); for the singlet \(c\ge m_{111}e^{-sE_{111,0}}\) gives \(L+\log m_{111}\). Sharpness is by the explicit kernels. \(\square\)

**Remark 4.1a (factor 7 vs factor 3).** `TRACE_POSITIVITY.md` Theorem 3.1(5) showed no universal factor \(7\) follows from the flux gap alone; the singlet kernel with one state at \(sE=L\) attains equality. Cubic symmetry narrows the possibilities: the global flux minimum is either a cubic singlet (multiplicity \(m\ge1\), bound \(L+\log m\)) or a non-singlet orbit (multiplicity \(3m\), bound \(L+\log(3m)\)). No factor \(7\) follows; factor \(3\) holds for non-singlet orbit bottoms, factor \(1\) for the singlet. Both are attained by cubic-symmetric strictly positive kernels.

### 4.2 Other multiplicity/time inequalities (`PROVED`; unchanged from `TRACE_POSITIVITY.md`)

- **Neutral sector / counting / ordered levels.** The zero-flux sector has no cubic orbit multiplicity constraint beyond what positivity gives: any finite-rank spectral data can be placed in the neutral sector (the cubic group has irreps of dimensions \(1,1,2,3,3\), and any positive integer is a sum of \(1\)'s and \(2\)'s; accidental degeneracies are not symmetry-forbidden). Hence the sharp neutral gap/multiplicity thresholds \(s\Delta_0\ge L+\log m_0\), ordered-level bounds \(sE_{(j)}\ge L+\log j\), staircase/profile bounds, the convex LP \(A^*(\Theta,u,k)\), and the two-time purity/effective-rank inequalities of `TRACE_POSITIVITY.md` are unchanged. Their sharp extremals can be taken neutral (all twists \(=1\)), so they lie inside the cubic-symmetric positive class.
- **Time-power interpolation/effective rank.** \(\theta(s)^\alpha\le\theta(\alpha s)\), \(\theta(\alpha s)\le R^{1-\alpha}\theta(s)^\alpha\) (\(\alpha\le1\)), \(R^{1-p}\theta(s)^p\le\theta(ps)\le\theta(s)^p\) (\(p\ge1\)), \(R_{\rm eff}(s)=\theta(s)^2/\theta(2s)\in[1,R]\), and log-convexity of \(\log\theta(t)\) hold for every positive transfer spectrum, hence for actual Wilson at every finite \(N\) and every principal box (`PROVED` unconditionally). Cubic symmetry does not improve their constants: the rank-\(j\) neutral constructions remain allowed, and the flux rank minimum 3 only gives the factor-3 orbit bound above.
- **Flux-only rank-one sharpness.** `PRINCIPAL_FLUX.md`'s single flux mode boundary \(m_{\rm flux}=1\), \(s\Delta_{\rm flux}=L\) is attained under cubic symmetry only in the singlet sector (\(K_{\rm single}\) with \(e=(1,1,1)\) is cubic-invariant); non-singlet flux cores carry multiplicity 3. This is consistent with, and sharpens, (4.1)-(4.2).
- **Two-time / four-torus purity.** The two-time identities \(\theta(2s)=\sum_j a_j^2\le\theta(s)^2\), \(b=2\log(1+\theta(s))-\log(1+\theta(2s))\ge0\), and the convex LP \(A^*(\Theta,u,k)\) depend only on the positive spectrum; the extremal spectra (rank-one/equal weights) are neutral and hence admissible under cubic symmetry. The sharp thresholds \(s_5^\sharp\), \(\eta_*\), \(H_*\), etc. of `THRESHOLDS.md` are unchanged (`QUOTE`/`PROVED`).

---

## 5. Explicit positive cubic-symmetric kernels and the constrained extremal no-go

### 5.1 The cubic kernel family (`PROVED` finite matrices)

For \(\alpha,\beta,\gamma\in(0,1)\) let \(K(\alpha,\beta,\gamma)\) be the \(8\times8\) convolution matrix on the group \(\{0,1\}^3\) (written as \(K_{x,y}=k(x\oplus y)\)) with real Fourier eigenvalues
\[
\lambda_0=1,\qquad \lambda_e=\alpha\ (|e|=1),\quad \lambda_e=\beta\ (|e|=2),\quad \lambda_e=\gamma\ (|e|=3).
\]
Explicitly, with \(z=x\oplus y\),
\[
k(0)=\frac{1+3\alpha+3\beta+\gamma}{8},\quad
k(|z|=1)=\frac{1+\alpha-\beta-\gamma}{8},
\]
\[
k(|z|=2)=\frac{1-\alpha-\beta+\gamma}{8},\quad
k(|z|=3)=\frac{1-3\alpha+3\beta-\gamma}{8}. \tag{5.1}
\]
Whenever all four entries are positive, \(K\) is symmetric, entrywise strictly positive, row-stochastic, commutes with all coordinate permutations (cubic invariance), has simple Perron eigenvalue \(1\) (because \(\alpha,\beta,\gamma<1\)), and realises
\[
Z=1+3\alpha+3\beta+\gamma,\quad z=0,\quad a=\alpha,\ b=\beta,\ c=\gamma,
\]
\[
p=\frac{3\alpha+3\beta+\gamma}{Z},\qquad
r_1=1-\frac{2\alpha+4\beta+2\gamma}{Z},\quad
r_2=1-\frac{4\alpha+4\beta}{Z},\quad
r_3=1-\frac{6\alpha+2\gamma}{Z}. \tag{5.2}
\]
At physical time \(s\) one may take \(K\) directly as the time-\(s\) positive kernel (the `TRACE_POSITIVITY.md` convention), or for \(K_7\)/pure \(B\)/pure \(C\) take a strictly positive one-step root: replacing \((\alpha,\beta,\gamma)\) by their \(1/T\)-th powers leaves all four entries positive for every \(T\). For neutral trace \(Z_{\rm neut}=A_n\), tensor with the strictly positive \(2\times2\) matrix \(T_{A_n}=\frac12\begin{pmatrix}1+A_n&1-A_n\\1-A_n&1+A_n\end{pmatrix}\) (eigenvalues \(1,A_n\)); the tensor product is strictly positive, symmetric, row-stochastic, cubic-invariant (neutral factor trivial), with simple Perron \(1\), realising \(z=A_n\), \(q=p/(1-p)\), and the same twists as the flux factor.

The four extremal kernels at the boundary \(X=c\) (\(Z=1+\delta\)) are:
\[
\begin{array}{c|c|c|c}
\text{name} & (\alpha,\beta,\gamma) & \text{condition} & \text{twist triple }(r_1,r_2,r_3)\\ \hline
\text{pure }A & (\delta/3,0,0) & \alpha<\tfrac13 & (r_{1c},r_c,r_{\min})\\
\text{pure }B & (0,\delta/3,0) & \beta<1 & (r_c,r_c,1)\\
\text{pure }C & (0,0,\delta) & \gamma<1 & (r_{\min},1,r_{\min})\\
K_7(\delta/7) & (\delta/7,\delta/7,\delta/7) & w<1 & (r_{\rm all},r_{\rm all},r_{\rm all})
\end{array}
\]
and the bad endpoint
\[
K_7(w_{\rm bad}),\qquad w_{\rm bad}=\frac{\delta}{4-3\delta}=3.052224\times10^{-5},\qquad
(\alpha,\beta,\gamma)=(w_{\rm bad},w_{\rm bad},w_{\rm bad}), \tag{5.3}
\]
has \(Z=1+7w_{\rm bad}=4(1+\delta)/(4-3\delta)\), \(X=\log Z=2.136328\times10^{-4}>c\), and all seven twists equal to \(r_{\min}\). All entries of these matrices are at least \(0.1249>0\), so they lie strictly inside the positive orthant.

### 5.2 Theorem 5.1 (constrained extremal no-go; `PROVED` in \(\mathcal C_{\rm cub}^+\); `COUNTEREXAMPLE` in that class)

Let \(\mathcal C_{\rm cub}^+\) be the class of finite-dimensional symmetric strictly positive row-stochastic matrices with simple Perron eigenvalue \(1\), commuting with the \(\mathbb Z_2^3\) centre action and the cubic coordinate permutations, closed under positive powers and tensor products with trivial-cubic neutral positive blocks. Then:
1. **All-twist window persists.** For every \(r\in[r_{\min},r_{\rm all})\), \(K_7(w)\) with \(w=(1-r)/(1+7r)\) lies in \(\mathcal C_{\rm cub}^+\), has all seven twists equal to \(r\), and \(X>c\); at \(r=r_{\rm all}\), \(K_7(\delta/7)\) has \(X=c\) and all twists \(=r_{\rm all}\). In particular \(r_{\min}\) is necessary but not sufficient even with cubic symmetry, and \(r_{\rm all}\) is the exact sharp sufficient all-twist threshold in the cubic class.
2. **Single-twist obstructions and sharpness.**
   - \(r_2=1\) and \(r_3=1\) separately allow arbitrary flux (pure \(C\) above threshold has \(r_2=1\), \(X>c\); pure \(B\) above threshold has \(r_3=1\), \(X>c\)).
   - \(r_1\ge r_{1c}\) with \(z=0\) implies \(X\le c\), and pure \(A\) at \(X=c\) attains \(r_1=r_{1c}\); \(r_1<r_{1c}\) violates \(X\le c\) in pure \(A\) (with \(z=0\)). With neutral \(z\le A\), the sharp threshold is \(r_1\ge r_{\rm req}(\{1\};A)\); pure \(A\otimes T_A\) attains \(X=c\).
3. **Pair/triple thresholds sharp.** For each subset \(S\) in the LP table, the vertex kernel \(K(\alpha,\beta,\gamma)\) built from \((A,B,C)=\varepsilon\times\)vertex (with \(\varepsilon=(\delta-A)/(K_S(1+\delta))\), \(Z_{\rm cub}=(1+\delta)/(1+A)\)) tensor \(T_A\) lies in \(\mathcal C_{\rm cub}^+\), has \(X=c\), satisfies \(r_i=r_{\rm req}(S;A)\) for all \(i\in S\); if the common threshold \(r\) for the subset is lowered below \(r_{\rm req}(S;A)\), the rescaled vertex kernel gives \(X>c\) while all active twists are at that lower value (for the two pairs with \(K_S=1\), the inactive twist can be below the active ones, so the implication is constrained to the subset \(S\)).
4. **Necessary bounds sharp.** Pure \(C\), \(A/B\) kernels at \(X=c\) attain all bounds of Theorem 2.1 and the orbit-gap thresholds of Theorem 4.1.
5. **Full positive semigroup and two-time positivity survive.** \(K_7(w)\), pure \(B\), pure \(C\) are \(T\)-th powers of strictly positive kernels in the same cubic convolution family for every \(T\) (appropriately root-scaled eigenvalues); hence they are compatible with arbitrary time depth \(T_N\), time-reflection positivity, log-convexity of \(\theta(t)\), \(\theta(2s)\le\theta(s)^2\), and all two-time purity inequalities. Positive neutral blocks can carry arbitrary rank/time data. Thus no argument using only positivity, cubic symmetry, centre grading, simple Perron, log-convexity, or two-time positivity can narrow the window or prove a \(\delta\)-threshold.
6. **What changes with cubic symmetry.** Only the twist-observability and multiplicities change, exactly as classified: one axial twist suffices with threshold \(r_3(A)\); pairs give \(r_{13}\) or \(r_{23}\); all seven still give \(r_7(A)\); \(r_2\ge r_c\), orbit traces \(a,b\le\delta/3\), \(c\le\delta\), orbit gaps \(L+\log3\) vs singlet \(L\). These are genuine improvements over earlier working reports in the cubic class but do not produce a new unconditional \(\delta\)-bound for actual Wilson.

*Proof.* Explicit kernels in §5.1; LP dual calculations in §3.1; root positivity is immediate from (5.1) after replacing \((\alpha,\beta,\gamma)\) by \((\alpha^{1/T},\beta^{1/T},\gamma^{1/T})\) for \(K_7\) (all three equal), pure \(B\) (\(\beta\in(0,1)\)) and pure \(C\) (\(\gamma\in(0,1)\)). \(\square\)

**Remark 5.1a (root-positivity caveat for pure \(A\)).** The pure-\(A\) time-\(s\) kernel \(K(\delta/3,0,0)\) is strictly positive (entries \(\ge0.1249\)) and sharpens Theorem 3.1 for \(S=\{1\}\) as a time-\(s\) positive-transfer kernel. Its \(T\)-th root inside the 8-dimensional convolution family requires \(\alpha^{1/T}<1/3\), so for large depth \(T\) it ceases to be entrywise positive inside that toy family; consequently the \(S=\{1\}\) threshold is stated sharp as a bound over positive time-\(s\) centre-graded spectral data (the `TRACE_POSITIVITY.md` convention). This root artifact is specific to the one-state-per-sector 8-dim ansatz and is not a constraint on actual Wilson transfer matrices (which act on the full gauge-invariant Hilbert space); we make no claim about the exact rooted-8-dim constrained optimum. The no-go items 1-5 that carry the main window/bad endpoint use only \(K_7\), pure \(B\), pure \(C\), all of which have strictly positive roots for every \(T\).

### 5.3 Counterexample / sharpness ledger (`COUNTEREXAMPLE` in \(\mathcal C_{\rm cub}^+\), not actual Wilson)

\[
\begin{array}{p{0.27\linewidth}|p{0.32\linewidth}|p{0.37\linewidth}}
\text{statement} & \text{cubic-symmetric witness} & \text{values / what is refuted}\\ \hline
X\le c\Rightarrow r_2\ge r_c & \text{pure }A\text{ or }B\text{ at }X=c & r_2=r_c=0.9998372495,\ X=c;\ r_2<r_c\Rightarrow X>c\\
r_1,r_3\ge r_{\min}\text{ sharp} & \text{pure }C\text{ at }X=c & r_1=r_3=r_{\min}=0.9997558743,\ X=c\\
r_{\min}\le r_k\ \forall k\not\Rightarrow X\le c & K_7(w_{\rm bad}) & \text{all }r_k=r_{\min},\ X=2.13633\times10^{-4}>c\\
\text{all }r_k\ge r_{\rm all}\text{ sharp} & K_7(\delta/7) & \text{all }r_k=r_{\rm all},\ X=c\\
\text{window }(r_{\min},r_{\rm all}) & K_7((1-r)/(1+7r)) & \text{all }r_k=r,\ X>c\\
\text{one axial twist suffices} & \text{pure }A\text{ at }X=c & r_1=r_{1c}=\frac{3+\delta}{3(1+\delta)},\ X=c\\
\text{weight-2 twist=1 blind} & \text{pure }C,\ \gamma=1.001\delta & r_2=1,\ X>c\\
\text{weight-3 twist=1 blind} & \text{pure }B,\ \beta=1.001\delta/3 & r_3=1,\ X>c\\
\text{pair }\{1,3\}\text{ sharp} & \alpha=\beta=\delta/6,\ \gamma=0 & r_1=r_3=r_{13},\ X=c\\
\text{orbit gap }L+\log3 & \text{pure }A\text{ or }B\text{ at }X=c & 3\text{ states at }sE=L+\log3=10.109465\\
\text{singlet gap }L\text{ (no factor 7)} & \text{pure }C\text{ at }X=c & 1\text{ state at }sE=L=9.010852<L+\log7
\end{array}
\]

**Not claimed.** None of these kernels is the actual 4D SU(2) Wilson transfer operator at Smith's tuning; they are extremal points of the cubic-symmetric positive centre-graded class. They prove implications/no-gos in that class only.

---

## 6. What is proved for actual Wilson, what is conditional, what is open

### 6.1 Unconditional (`PROVED` finite \(N\))

1. Exact cubic Walsh dictionary (1.1)-(1.5), equal twists within Hamming-weight classes, equal flux traces/sector spectra within Hamming-weight orbits (Lemma 1.1), for every principal cubic box, every \(N,\beta\).
2. The sharp unconditional Wilson inequality
   \[
   1-p_{0,N}\le\frac32\bigl(1-r_{N,(1,0,0)}\bigr)
   \]
   and the cubic twist polytope (1.6)-(1.8), with sharpness in the cubic positive class (Theorem 1.1).
3. All universal positivity/multiplicity inequalities: time-power interpolation, log-convexity, \(R_{\rm eff}\ge1\), Fourier positivity, and the finite-rank/convex-LP inequalities of `TRACE_POSITIVITY.md` (with finite rank \(R_N\)); these are satisfied by actual Wilson at every finite \(N\) but are independent of any \(\delta\)-threshold.

### 6.2 Conditional on \(X_N(s)\le c\) at one principal box (`PROVED` conditional; conditional statements are exact)

1. Sharper necessary cubic bounds: \(r_2\ge r_c\) (and fixed-\(z\) (2.3)); orbit sector traces \(a,b\le\delta/3\), \(c\le\delta\); orbit gaps \(sE_{e,0}\ge L+\log3\) for \(|e|=1,2\), \(sE_{111,0}\ge L\) (Theorem 2.1, Theorem 4.1).
2. Sharp sufficient twist-subset certificates (Theorem 3.1), in particular the one-axial-twist certificate (3.5) and all pair/triple thresholds.
3. All necessary bounds of `TRACE_POSITIVITY.md` and two-time/four-torus consequences remain valid; none is improved to a proof of \(X\le c\).

### 6.3 OPEN for actual 4D SU(2) Wilson

- Any unconditional proof of \(X_N(s)\le c\) at a fixed principal box along \(\beta_N\to\infty\), or of any sharp sufficient input: \(z_N(s)\le A\), \(r_{1,N}(s)\ge r\), orbit/neutral gaps with thermal traces, staircase profile, or \((B^\circ)\). Via `QUOTE` `PRINCIPAL_BOX_ATTACK.md` these remain equivalent to or imply \((B_{\rm tun})\)/\(E\); they require a genuine dynamical finite-volume heat-trace bound at one fixed \(s\) (the nonperturbative IR input), not further algebra from positivity, centre symmetry, or cubic invariance.
- Continuum principal limit (P)/sector-resolved (P\(_{\rm sec}\)) and the renormalized Hamiltonian spectrum; actual values \(z(s),r_1(s),r_2(s),r_3(s),E_{e,0}(s)\); nonperturbative holonomy/flux dynamics.
- No a breakthrough claim is made. The extremal no-go shows that every purely algebraic/symmetry route to \((B^\circ)\) is blocked by explicit cubic-symmetric strictly positive extremals; the sharp cubic-constrained thresholds are exact in their data classes and can serve as the cleanest targets/certificates once a dynamical bound on \(z_N\) and one axial twist (or pair) becomes available.

---

## 7. Reproducibility and files

- `TRACE_TWIST.md` - this note.
- `checks.py` - pure Python 3 stdlib, deterministic (`random.seed(20261222)`), checks:
  1. constants \(c,\delta,L,P,r_{\min},r_c,r_{\rm all},r_{1c},r_{13},r_{23}\) and exact threshold formulas;
  2. 4,000 random cubic orbit/Walsh samples: equal twists within classes, identities (1.1)-(1.5), polytope (1.6), sharp single-twist bound \(p\le\frac32d_1\), \(r_1=1\Leftrightarrow p=0\);
  3. 20,000 conditional \(X\le c\) samples: bounds (2.2), sector traces \(a,b\le\delta/3\), \(c\le\delta\);
  4. exact vertex enumeration/LP for all five twist subsets giving \(K_S=\frac32,1,1,\frac54,\frac78\) and vertices \((3/2,0,0),(\frac34,0,\frac14),(\frac12,\frac12,0),(0,\frac34,\frac12),(\frac38,\frac38,\frac18)\);
  5. explicit \(8\times8\) strictly positive cubic-symmetric kernels \(K(\alpha,\beta,\gamma)\): symmetry, row sums, strict positivity, cubic invariance, character eigenvalues, \(T\)-th power traces/twists, boundary kernels pure \(A,B,C\), \(K_7(\delta/7)\), bad endpoint \(K_7(\delta/(4-3\delta))\), window kernels, blind-twist kernels;
  6. neutral tensor trade-off at \(A/\delta=0,\frac14,\frac12,\frac9{10}\) for all five subsets: \(X=c\), sharp active twists; slight violation gives \(X>c\);
  7. orbit multiplicity/gap values \(L\), \(L+\log3\), \(L+\log7\);
  8. summary no-go ledger.
- `checks.out` - output of `python3 checks.py` (all lines `PASS`, ends `ALL CHECKS PASSED`).

Run:
```
cd the working archive
python3 checks.py > checks.out
```

**Labels / limitations.**
- `PROVED`: Lemma 1.1 (finite-\(N\) cubic isospectrality), cubic identities (1.1)-(1.5), unconditional polytope/bound (1.6)-(1.8) and Theorem 1.1; necessary bounds (2.1)-(2.5); LP table/Theorem 3.1 and sharpness with neutral tensors; orbit-gap Theorem 4.1; explicit strictly positive kernels and root positivity for \(K_7\)/\(B\)/\(C\); constrained no-go Theorem 5.1 in \(\mathcal C_{\rm cub}^+\); unchanged earlier working reports positivity/multiplicity inequalities.
- `PROVED-CONDITIONAL` on (P)/(P\(_{\rm sec}\)): continuum cubic identities/isospectrality and transfer of finite-\(N\) conditional bounds to \(X_{\rm cont}(s)\).
- `QUOTE`/`PROVED` from inputs: principal-box setup, exact \(X\leftrightarrow\theta\) criterion, `TRACE_POSITIVITY.md` identities and thresholds, `THRESHOLDS.md` equivalence \(E\iff(B_{\rm tun})\) and OPEN status.
- `NUMERICAL`: decimal constants, tables, kernel entries, counterexample values; analytic formulas are the proofs.
- `COUNTEREXAMPLE`: finite strictly positive cubic-symmetric kernels in §5 (ledger §5.3); they refute implications in the cubic-symmetric positive class, not actual 4D SU(2) Wilson.
- **OPEN:** actual 4D SU(2) Wilson values \(z_N(s),r_{1,N}(s),r_{2,N}(s),r_{3,N}(s)\), gaps/flux thermal traces at fixed principal box along \(\beta_N\to\infty\); (P)/(P\(_{\rm sec}\)); \((B_{\rm tun})\)/\(E\); a breakthrough.

*End of TRACE_TWIST.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
